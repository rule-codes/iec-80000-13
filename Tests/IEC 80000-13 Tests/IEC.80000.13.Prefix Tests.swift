import IEC_80000_13
import Testing

@Suite struct `IEC.80000.13.Prefix Tests` {

    @Test func `symbols and exponents`() {
        #expect(IEC.`80000`.`13`.Prefix.kibi.symbol == "Ki")
        #expect(IEC.`80000`.`13`.Prefix.kibi.exponent == 10)
        #expect(IEC.`80000`.`13`.Prefix.mebi.symbol == "Mi")
        #expect(IEC.`80000`.`13`.Prefix.gibi.symbol == "Gi")
        #expect(IEC.`80000`.`13`.Prefix.tebi.symbol == "Ti")
        #expect(IEC.`80000`.`13`.Prefix.pebi.symbol == "Pi")
        #expect(IEC.`80000`.`13`.Prefix.exbi.symbol == "Ei")
        #expect(IEC.`80000`.`13`.Prefix.zebi.symbol == "Zi")
        #expect(IEC.`80000`.`13`.Prefix.yobi.symbol == "Yi")
        #expect(IEC.`80000`.`13`.Prefix.yobi.exponent == 80)
    }

    @Test func `base is always two`() {
        for prefix in IEC.`80000`.`13`.Prefix.all {
            #expect(prefix.base == 2)
        }
    }

    @Test func `factor is the exact power of two`() {
        #expect(IEC.`80000`.`13`.Prefix.kibi.factor == 1024)
        #expect(IEC.`80000`.`13`.Prefix.mebi.factor == 1024 * 1024)
        #expect(IEC.`80000`.`13`.Prefix.gibi.factor == 1_073_741_824)

        #expect(IEC.`80000`.`13`.Prefix.yobi.factor == 1_208_925_819_614_629_174_706_176.0)
    }

    @Test func `exponents ascend by ten`() {
        let exponents = IEC.`80000`.`13`.Prefix.all.map(\.exponent)
        #expect(exponents == [10, 20, 30, 40, 50, 60, 70, 80])
    }

    @Test func `eight defined prefixes`() {
        #expect(IEC.`80000`.`13`.Prefix.all.count == 8)
    }

    @Test func `description is the symbol`() {
        #expect(String(describing: IEC.`80000`.`13`.Prefix.tebi) == "Ti")
    }

    @Test func `a base or an exponent that no Int holds gives no prefix`() {
        #expect(IEC.`80000`.`13`.Prefix(name: "", symbol: "", base: UInt.max, exponent: 1) == nil)
        #expect(IEC.`80000`.`13`.Prefix(name: "", symbol: "", base: 2, exponent: UInt.max) == nil)
        let robi = IEC.`80000`.`13`.Prefix(name: "robi", symbol: "Ri", base: 2 as UInt8, exponent: 90)
        #expect(robi?.name == "robi")
        #expect(robi?.symbol == "Ri")
        #expect(robi?.base == 2)
        #expect(robi?.exponent == 90)
    }

    @Test func `factor of base two is exact from the smallest Double to infinity`() throws {
        for exponent in -1080...1080 {
            let prefix = try #require(IEC.`80000`.`13`.Prefix(name: "", symbol: "", base: 2, exponent: exponent))
            #expect(prefix.factor == Double(sign: .plus, exponent: exponent, significand: 1))
        }
    }

    @Test(arguments: [(2, Int.max, Double.infinity), (2, .min, 0), (-1, .max, -1), (-1, .min, 1), (1, .max, 1), (0, .max, 0)])
    func `factor of the largest exponents is given at once`(base: Int, exponent: Int, factor: Double) throws {
        let prefix = try #require(IEC.`80000`.`13`.Prefix(name: "", symbol: "", base: base, exponent: exponent))
        #expect(prefix.factor == factor)
    }
}
