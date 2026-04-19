FOSSEE Summer Fellowship 2026 - Image Processing Toolbox Screening Task

Student folder: Anurag_IPtoolboxfunction

Selected functions:
- im2bw
- imcomplement
- rgb2gray

Project structure:
- im2bw/
  - im2bw.sci: Function implementation.
  - im2bw.sce: Test script with assert-style checks.
  - README.txt: Function description, calling sequence, parameters, and test cases.
  - dependencies.txt: Dependency note.
- imcomplement/
  - imcomplement.sci: Function implementation.
  - imcomplement.sce: Test script with assert-style checks.
  - README.txt: Function description, calling sequence, parameters, and test cases.
  - dependencies.txt: Dependency note.
- rgb2gray/
  - rgb2gray.sci: Function implementation.
  - rgb2gray.sce: Test script with assert-style checks.
  - README.txt: Function description, calling sequence, parameters, and test cases.
  - dependencies.txt: Dependency note.

How to test in Scilab:
1. Open Scilab.
2. Change the working directory to one function folder.
3. Run the corresponding .sce file, for example:
   exec("im2bw.sce", -1)
4. Repeat for imcomplement.sce and rgb2gray.sce in their respective folders.

Implementation notes:
- The code uses only built-in Scilab functionality.
- The .sci files contain reusable function implementations.
- The .sce files are kept as executable screening-task test scripts.
- The tests use deterministic input values and expected outputs instead of random examples.
- Unsupported or invalid input shapes raise clear errors instead of silently returning unchanged input.
