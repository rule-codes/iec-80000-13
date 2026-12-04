#if Formatter
    public import Formatter

    extension Byte.Size.Formatter {

        public static func bytes(_ scale: Byte.Size.Scale) -> Byte.Size.Formatter<Count> {
            Byte.Size.Formatter<Count>(scale: scale)
        }
    }
#endif
