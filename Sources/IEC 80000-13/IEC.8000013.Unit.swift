public import IEC

extension IEC.`8000013` {

    @frozen public struct Unit {

        public let name: String

        public let symbol: String

        public let bits: Int

        public init(name: String, symbol: String, bits: Cardinal) {
            self.name = name
            self.symbol = symbol
            self.bits = Int(bitPattern: bits)
        }
    }
}

extension IEC.`8000013`.Unit: Sendable {}
extension IEC.`8000013`.Unit: Hashable {}

extension IEC.`8000013`.Unit: CustomStringConvertible {
    public var description: String { symbol }
}

extension IEC.`8000013`.Unit {

    public static let bit = Self(name: "bit", symbol: "bit", bits: 1)

    public static let byte = Self(name: "byte", symbol: "B", bits: 8)

    public static let octet = Self(name: "octet", symbol: "o", bits: 8)

    public static let shannon = Self(name: "shannon", symbol: "Sh", bits: 1)

    public static let all: [Self] = [bit, byte, octet, shannon]
}
