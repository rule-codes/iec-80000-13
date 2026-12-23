import IEC_80000_13
import Testing

@Suite
struct `IEC.80000-13 Tests` {
    @Test
    func `the old path names the same type as the part under its family`() {
        #expect(IEC.`80000-13`.self == IEC.`80000`.`13`.self)
    }
}
