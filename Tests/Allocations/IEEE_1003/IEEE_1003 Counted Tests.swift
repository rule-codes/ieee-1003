#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import IEEE_1003
    import Testing

    extension Allocations {
        @Test
        func `Utility syntax token`() throws {
            let start: Text.Position = 0
            let end: Text.Position = 2
            let range = try Text.Range(start: start, end: end)
            Self.record("IEEE.`1003`.UtilitySyntax.Token.init(kind:range:)", expected: 0) {
                Benchmark.consume(IEEE.`1003`.UtilitySyntax.Token(kind: .endOfOptions, range: range))
            }
        }
    }
#endif
