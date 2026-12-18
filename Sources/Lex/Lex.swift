public struct Token {
    let lexeme: String
}

public class Lexer {
    var sourceCode: String
    var iter: String.Iterator
    var result: [Token] = []
    var lastWord = String()

    public init(sourceCode: String) {
        self.sourceCode = sourceCode
        iter = self.sourceCode.makeIterator()
    }

    public func lex() -> [Token] {
        while let char: Character = iter.next() {
            switch char {
            case " ":
                flush()
            default:
                lastWord.append(char)
            }
        }

        flush()

        return result
    }

    func flush() {
        result.append(Token(lexeme: lastWord))
        lastWord = String()
    }
}
