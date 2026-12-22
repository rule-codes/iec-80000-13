#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import IEC_80000_13
    import Testing

    extension Allocations {
        @Test
        func `Unit.init(name:symbol:bits:) of a Cardinal`() {
            let bits = Cardinal(UInt(8))
            Self.record("IEC.`8000013`.Unit.init(name:symbol:bits:)", expected: 0) {
                Benchmark.consume(IEC.`8000013`.Unit(name: "byte", symbol: "B", bits: bits))
            }
        }
    }
#endif
