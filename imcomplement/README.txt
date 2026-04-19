Function: imcomplement

Description:
imcomplement computes the complement of an image while preserving the input size and type. For double images it returns 1 - img, for unsigned integer images it subtracts from the maximum value of that integer class, and for boolean images it performs logical negation.

Calling sequence:
out = imcomplement(img)

Parameters:
- img: Input image. Supported inputs are boolean, double, uint8, uint16, int8, and int16 matrices. The image may be 2-D or multidimensional.
- out: Complemented output image with the same dimensions and type as img.

Behavior by type:
- boolean: out = ~img.
- double: out = 1 - img.
- uint8: out = 255 - img.
- uint16: out = 65535 - img.
- int8 and int16: out = -1 - img, matching two's-complement bit inversion behavior.

Test cases in imcomplement.sce:
- Test 1: imcomplement([0 0.25; 0.75 1]) returns [1 0.75; 0.25 0].
- Test 2: imcomplement(uint8([0 128; 255 10])) returns uint8([255 127; 0 245]).
- Test 3: imcomplement([%t %f; %f %t]) returns [%f %t; %t %f].
- Test 4: imcomplement(uint16([0 65535])) returns uint16([65535 0]).
- Test 5: imcomplement([]) returns [].

How to run:
Open Scilab in this folder and run:
exec("imcomplement.sce", -1)
