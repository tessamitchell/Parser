# Parser
    
Code developed by Gina Hua, Tessa Mitchell, and Jenaya Monroe

## Project Description

In this project, we implemented a parser for the Python programming Language using ANTLR. Included in this repo is both the ANTLR code we put together and the Python code that we used to test its efficacy. This is not a complete Python parser, but there are specific features which can be found in the .py files that our code can handle. The output for this is a parse tree for the parser showing how everything is processed and it is intended to work for Python 3.x. 
    
## Setup Steps

If running in the terminal (cmd prompt), download ANTLR4 and the latest version of Python. Then, run the following commands to compile, print the parse tree as text, and display and export the parse tree as PNG:
```
    antlr4 -Dlanguage=Python3 d3.g4

    # Prints Parse tree in the terminal

    python driver.py project_deliverable_3.py

    # Opens a pop-up window with the parse tree

    antlr4-parse d3.g4 start -gui project_deliverable_3.py
```

  If you are using the web-based ANTLR Lab website (http://lab.antlr.org/), follow the instructions below:
  
    1. Once the website is loaded go to the lexer tab and clear all the code. The result should be a blank section.
    2. From here clear the example parser code and paste in the .g4 file desired from the parser repo. 
    3. Moving over to the right side of the page, clear the example python code and paste in take a corresponding project deliverable file that goes with the .g4 file.
    4. From here make sure to change the start rule from "program" to "start" and you are good to run the code.
    5. If you want to see how it each stage (or .g4 file) handles other deliverables feel free to mix and match which files are put in their respective sections. 


  # if you are using an antlr set up through a terminal or IDE set up (specifically VSCode) use the following instructions:
      # libraries required
      # what environment is needed
      

#How to use:


# Link to video demo below:
