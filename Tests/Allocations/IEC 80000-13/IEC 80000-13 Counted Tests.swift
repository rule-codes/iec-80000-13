#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import IEC_80000_13
    import Testing

    extension Allocations {
        @Test
        func `Prefix.init(name:symbol:base:exponent:) of two UInt8`() {
            let (base, exponent) = (UInt8(2), UInt8(10))
            Self.record("IEC.`80000`.`13`.Prefix.init(name:symbol:base:exponent:)", expected: 0) {
                Benchmark.consume(IEC.`80000`.`13`.Prefix(name: "kibi", symbol: "Ki", base: base, exponent: exponent))
            }
        }

        @Test
        func `Unit.init(name:symbol:bits:) of a Cardinal`() {
            let bits = Cardinal(UInt(8))
            Self.record("IEC.`80000`.`13`.Unit.init(name:symbol:bits:)", expected: 0) {
                Benchmark.consume(IEC.`80000`.`13`.Unit(name: "byte", symbol: "B", bits: bits))
            }
        }
    }
#endif
