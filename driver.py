# Reads deliverable 3 input file, runs it through lexer and parser, and prints the parse tree.
import sys
from antlr4 import *
from d3Lexer import d3Lexer
from d3Parser import d3Parser

def main(argv):
    if len(sys.argv) > 1:
        input = FileStream(sys.argv[1])
    else:
        input = InputStream(sys.stdin.readline())

    lexer = d3Lexer(input)
    tokens = CommonTokenStream(lexer)
    parser = d3Parser(tokens)
    tree = parser.start() # start rule
    print(tree.toStringTree(recog=parser)) # prints as one line for now

if __name__ == '__main__':
    main(sys.argv)
