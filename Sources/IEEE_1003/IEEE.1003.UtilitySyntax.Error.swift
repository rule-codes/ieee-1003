extension IEEE.`1003`.UtilitySyntax {

    @frozen public enum Error: Swift::Error, Sendable, Hashable, Equatable {

        case invalidShortFlagCharacter(
            found: Swift::Character,
            argvIndex: Swift::Int,
            byteOffset: Swift::Int
        )

        case leadingDashWithoutFlag(argvIndex: Swift::Int)

        case emptyArgvElement(argvIndex: Swift::Int)
    }
}
