import IEC_80000_13
import Testing

enum `IEC.8000013.Prefix Tests` {}

extension `IEC.8000013.Prefix Tests` {
    @Suite struct Test {
        @Suite struct Unit {}
    }
}

extension `IEC.8000013.Prefix Tests`.Test.Unit {

    @Test func `symbols and exponents`() {
        #expect(IEC.`8000013`.Prefix.kibi.symbol == "Ki")
        #expect(IEC.`8000013`.Prefix.kibi.exponent == 10)
        #expect(IEC.`8000013`.Prefix.mebi.symbol == "Mi")
        #expect(IEC.`8000013`.Prefix.gibi.symbol == "Gi")
        #expect(IEC.`8000013`.Prefix.tebi.symbol == "Ti")
        #expect(IEC.`8000013`.Prefix.pebi.symbol == "Pi")
        #expect(IEC.`8000013`.Prefix.exbi.symbol == "Ei")
        #expect(IEC.`8000013`.Prefix.zebi.symbol == "Zi")
        #expect(IEC.`8000013`.Prefix.yobi.symbol == "Yi")
        #expect(IEC.`8000013`.Prefix.yobi.exponent == 80)
    }

    @Test func `base is always two`() {
        for prefix in IEC.`8000013`.Prefix.all {
            #expect(prefix.base == 2)
        }
    }

    @Test func `factor is the exact power of two`() {
        #expect(IEC.`8000013`.Prefix.kibi.factor == 1024)
        #expect(IEC.`8000013`.Prefix.mebi.factor == 1024 * 1024)
        #expect(IEC.`8000013`.Prefix.gibi.factor == 1_073_741_824)

        #expect(IEC.`8000013`.Prefix.yobi.factor == 1_208_925_819_614_629_174_706_176.0)
    }

    @Test func `exponents ascend by ten`() {
        let exponents = IEC.`8000013`.Prefix.all.map(\.exponent)
        #expect(exponents == [10, 20, 30, 40, 50, 60, 70, 80])
    }

    @Test func `eight defined prefixes`() {
        #expect(IEC.`8000013`.Prefix.all.count == 8)
    }

    @Test func `description is the symbol`() {
        #expect(String(describing: IEC.`8000013`.Prefix.tebi) == "Ti")
    }
}
