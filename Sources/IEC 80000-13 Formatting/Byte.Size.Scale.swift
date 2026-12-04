#if Formatter
    public import Formatter
    internal import IEC_80000_13
    internal import ISO_80000_1

    extension Byte.Size.Scale {

        /// Steps of 1024 through the binary prefixes of IEC 80000-13: `KiB`, `MiB`, `GiB`.
        public static let binary = Self(
            base: 1024,
            unitSymbol: IEC.`80000`.`13`.Unit.byte.symbol,
            tiers: IEC.`80000`.`13`.Prefix.all.map { prefix in
                Tier(exponent: prefix.exponent / 10, symbol: prefix.symbol)
            }
        )

        /// Steps of 1000 through the SI prefixes of ISO 80000-1: `kB`, `MB`, `GB`.
        public static let decimal = Self(
            base: 1000,
            unitSymbol: IEC.`80000`.`13`.Unit.byte.symbol,
            tiers: ISO.`80000`.`1`.Prefix.multiples
                .filter { $0.exponent % 3 == 0 }
                .map { Tier(exponent: $0.exponent / 3, symbol: $0.symbol) }
        )
    }
#endif
