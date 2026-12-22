import IEC_80000_13
import Testing

enum `IEC.8000013.Unit Tests` {}

extension `IEC.8000013.Unit Tests` {
    @Suite struct Test {
        @Suite struct Unit {}
    }
}

extension `IEC.8000013.Unit Tests`.Test.Unit {

    @Test func `bit is one bit`() {
        #expect(IEC.`8000013`.Unit.bit.symbol == "bit")
        #expect(IEC.`8000013`.Unit.bit.bits == 1)
    }

    @Test func `byte is eight bits`() {
        #expect(IEC.`8000013`.Unit.byte.symbol == "B")
        #expect(IEC.`8000013`.Unit.byte.bits == 8)
    }

    @Test func `octet equals a byte`() {
        #expect(IEC.`8000013`.Unit.octet.symbol == "o")
        #expect(IEC.`8000013`.Unit.octet.bits == IEC.`8000013`.Unit.byte.bits)
    }

    @Test func `shannon is numerically one bit`() {
        #expect(IEC.`8000013`.Unit.shannon.symbol == "Sh")
        #expect(IEC.`8000013`.Unit.shannon.bits == 1)
    }

    @Test func `four defined units`() {
        #expect(IEC.`8000013`.Unit.all.count == 4)
    }

    @Test func `description is the symbol`() {
        #expect(String(describing: IEC.`8000013`.Unit.byte) == "B")
    }
}
