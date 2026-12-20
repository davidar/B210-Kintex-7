"""Two unrelated clocks, random flow control, reset behaviour, order and FWFT semantics."""
import os, random, sys
import pytest
from amaranth.sim import Simulator, Tick
sys.path.insert(0, os.path.dirname(__file__))
from fifo2clk import Fifo2Clk, WIDTH


@pytest.mark.parametrize("depth,wr_mhz,rd_mhz", [(32, 100.0, 61.44), (32, 61.44, 100.0), (512, 122.88, 100.0), (512, 50.0, 122.88)])
def test_fifo(depth, wr_mhz, rd_mhz):
    rng = random.Random(depth * 1000 + int(wr_mhz))
    f = Fifo2Clk(depth, pins=False)
    N = 1500 if depth == 32 else 2500
    data = [rng.getrandbits(WIDTH) for _ in range(N)]
    got = []
    seen_full = []
    full_in_reset = []

    def writer():
        yield f.rst.eq(1)
        for _ in range(5):
            yield Tick("write")
            full_in_reset.append((yield f.full))
        yield f.rst.eq(0)
        i = 0; cycles = 0
        while i < N:
            cycles += 1; assert cycles < 20 * N, "writer starved: full stuck"
            en = rng.random() < 0.8
            yield f.wr_en.eq(en); yield f.din.eq(data[i])
            full = yield f.full                      # the value that applies to this clock edge
            seen_full.append(full)
            yield Tick("write")
            if en and not full:
                i += 1
        yield f.wr_en.eq(0)
        for _ in range(4000): yield Tick("write")

    def reader():
        for _ in range(40): yield Tick("read")          # let the reset settle
        empties = 0
        while len(got) < N and empties < 3000:
            en = rng.random() < 0.7
            yield f.rd_en.eq(en)
            empty = yield f.empty; dout = yield f.dout   # FWFT: dout is valid before the read edge
            yield Tick("read")
            if not empty:
                empties = 0
                if en:
                    got.append(dout)
            else:
                empties += 1
        yield f.rd_en.eq(0)

    sim = Simulator(f)
    sim.add_clock(1e-6 / wr_mhz, domain="write")
    sim.add_clock(1e-6 / rd_mhz, domain="read", phase=0.37e-6 / rd_mhz)
    sim.add_testbench(writer); sim.add_testbench(reader)
    sim.run()
    assert all(full_in_reset), full_in_reset
    assert got == data, (len(got), next((i for i, (a, b) in enumerate(zip(got, data)) if a != b), None))
    if wr_mhz > rd_mhz:
        assert any(seen_full), "a faster writer should have filled the FIFO at least once"
