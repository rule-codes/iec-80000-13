#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import IEC_80000_13_Formatting
    import Testing

    extension Allocations {
        @Test
        func `Byte.Size.Formatter.bytes(_:) of the binary scale`() {
            Self.record("Byte.Size.Formatter.bytes(_:)", expected: 0) {
                Benchmark.consume(Byte.Size.Formatter<Int>.bytes(.binary))
            }
        }
    }
#endif
