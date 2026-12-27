public import IEC_80000

extension IEC.`80000`.`13` {

    @frozen public struct Prefix {

        public let name: String

        public let symbol: String

        public let base: Int

        public let exponent: Int

        internal init(name: String, symbol: String, base: Int = 2, exponent: Int) {
            self.name = name
            self.symbol = symbol
            self.base = base
            self.exponent = exponent
        }
    }
}

extension IEC.`80000`.`13`.Prefix {

    public init?<Integer: BinaryInteger>(name: String, symbol: String, base: Integer, exponent: Integer) {
        guard let base = Int(exactly: base), let exponent = Int(exactly: exponent) else { return nil }
        self.init(name: name, symbol: symbol, base: base, exponent: exponent)
    }
}

extension IEC.`80000`.`13`.Prefix: Hashable {}

extension IEC.`80000`.`13`.Prefix {

    public var factor: Double {
        let magnitude = exponent.magnitude
        let steps = min(magnitude, 1076 + magnitude % 2)
        return (0..<steps).reduce(1.0) { product, _ in
            exponent < 0 ? product / Double(base) : product * Double(base)
        }
    }
}

extension IEC.`80000`.`13`.Prefix: CustomStringConvertible {
    public var description: String { symbol }
}

extension IEC.`80000`.`13`.Prefix {

    public static let kibi = Self(name: "kibi", symbol: "Ki", exponent: 10)

    public static let mebi = Self(name: "mebi", symbol: "Mi", exponent: 20)

    public static let gibi = Self(name: "gibi", symbol: "Gi", exponent: 30)

    public static let tebi = Self(name: "tebi", symbol: "Ti", exponent: 40)

    public static let pebi = Self(name: "pebi", symbol: "Pi", exponent: 50)

    public static let exbi = Self(name: "exbi", symbol: "Ei", exponent: 60)

    public static let zebi = Self(name: "zebi", symbol: "Zi", exponent: 70)

    public static let yobi = Self(name: "yobi", symbol: "Yi", exponent: 80)

    public static let all: [Self] = [kibi, mebi, gibi, tebi, pebi, exbi, zebi, yobi]
}
