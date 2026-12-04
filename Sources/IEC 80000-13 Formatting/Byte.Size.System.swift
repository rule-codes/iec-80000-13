#if Formatter
    public import Formatter

    extension Byte.Size {

        @available(*, deprecated, renamed: "Byte.Size.Scale")
        public typealias System = Byte.Size.Scale
    }
#endif
