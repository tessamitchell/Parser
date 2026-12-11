# Parser
    
Code developed by Gina Hua, Tessa Mitchell, and Jenaya Monroe

## Project Description

In this project, we implemented a parser for the Python programming Language using ANTLR. Included in this repo is both the ANTLR code we put together and the Python code that we used to test its efficacy. This is not a complete Python parser, but there are specific features which can be found in the .py files that our code can handle. The output for this is a parse tree for the parser showing how everything is processed and it is intended to work for Python 3.x. 
    
## How To Use Provided Code Files

### Method 1: Terminal
If running in the terminal (cmd prompt), make sure you have ANTLR4 and the latest version of Python installed. 
Instructions on ANTLR installation can be found [here](https://github.com/antlr/antlr4/blob/master/doc/getting-started.md).
Then, run the following commands to compile, print the parse tree as text, and display and export the parse tree as PNG:
```
    # Compiles g4 file and generates Lexer and Parser code

    antlr4 -Dlanguage=Python3 d3.g4

    # Prints Parse tree in the terminal

    python driver.py project_deliverable_3.py

    # Opens a pop-up window with the parse tree

    antlr4-parse d3.g4 start -gui project_deliverable_3.py
```
### Method 2: Browser


1. Navigate to the web-based ANTLR Lab website [http://lab.antlr.org/](http://lab.antlr.org/)
2. Once the website is loaded go to the Lexer tab and clear all the code. The result should be a blank section.
3. From here, go to the Parser tab, clear the example parser code and paste in the .g4 file desired from the parser repo (d3.g4 is completed project). 
4. Moving over to the right side of the page, clear the example python code and paste in take a corresponding project deliverable file that goes with the .g4 file (project_deliverable_3.py goes with d3.g4).
5. From here make sure to change the start rule from "program" to "start" and you are good to run the code.
6. If you want to see how it each stage (or .g4 file) handles other deliverables feel free to mix and match which files are put in their respective sections. 

### Libraries and Tool Versions

    For Python:
    
        python 3.x is the base version needed to run.
        
        We used python 3.13.5, python 3.12.6, and python 3.12.0 in our testing
    
    For ANTLR:
    
        antlr4-tools 0.2.2 
    
        antlr4-python3-runtime 4.13.2


# Link to video demo below:
https://youtu.be/0rFBYh-Re4A
