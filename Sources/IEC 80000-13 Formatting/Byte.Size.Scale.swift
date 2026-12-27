#if Formatter
    public import Formatter
    internal import IEC_80000_13
    internal import ISO_80000_1

    extension Byte.Size.Scale {

        public static let binary = Self(
            base: .binary,
            unitSymbol: IEC.`80000`.`13`.Unit.byte.symbol,
            tiers: IEC.`80000`.`13`.Prefix.all.map { prefix in
                Tier(exponent: Cardinal(UInt(clamping: prefix.exponent / 10)), symbol: prefix.symbol)
            }
        )

        public static let decimal = Self(
            base: .decimal,
            unitSymbol: IEC.`80000`.`13`.Unit.byte.symbol,
            tiers: ISO.`80000`.`1`.Prefix.multiples
                .filter { $0.exponent % 3 == 0 }
                .map { Tier(exponent: Cardinal(UInt(clamping: $0.exponent / 3)), symbol: $0.symbol) }
        )
    }
#endif
