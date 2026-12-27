public import IEC_80000
import ISO_80000_1

extension IEC.`80000`.`13` {

    @frozen public struct Prefix {

        public let name: String

        public let symbol: String

        public let base: Int

        public let exponent: Int
    }
}

extension IEC.`80000`.`13`.Prefix {

    public init?<Integer: BinaryInteger>(name: String, symbol: String, base: Integer, exponent: Integer) {
        guard let prefix = ISO.`80000`.`1`.Prefix(name: name, symbol: symbol, base: base, exponent: exponent) else { return nil }
        self.init(name: prefix.name, symbol: prefix.symbol, base: prefix.base, exponent: prefix.exponent)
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

    public static let kibi = Self(name: "kibi", symbol: "Ki", base: 2, exponent: 10)

    public static let mebi = Self(name: "mebi", symbol: "Mi", base: 2, exponent: 20)

    public static let gibi = Self(name: "gibi", symbol: "Gi", base: 2, exponent: 30)

    public static let tebi = Self(name: "tebi", symbol: "Ti", base: 2, exponent: 40)

    public static let pebi = Self(name: "pebi", symbol: "Pi", base: 2, exponent: 50)

    public static let exbi = Self(name: "exbi", symbol: "Ei", base: 2, exponent: 60)

    public static let zebi = Self(name: "zebi", symbol: "Zi", base: 2, exponent: 70)

    public static let yobi = Self(name: "yobi", symbol: "Yi", base: 2, exponent: 80)

    public static let all: [Self] = [kibi, mebi, gibi, tebi, pebi, exbi, zebi, yobi]
}
