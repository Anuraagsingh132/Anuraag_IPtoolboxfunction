Function: im2bw

Description:
im2bw converts a grayscale or RGB image to a binary image using a threshold. Values strictly greater than the threshold are returned as true (%t); all other values are returned as false (%f). RGB inputs are first converted to grayscale using the luminance weights 0.298936, 0.587043, and 0.114021.

Calling sequence:
out = im2bw(img)
out = im2bw(img, threshold)

Parameters:
- img: Input image. Supported inputs are 2-D grayscale images and MxNx3 RGB images of type double, uint8, uint16, or boolean.
- threshold: Optional numeric scalar in the range [0, 1]. If omitted, the default threshold is 0.5. uint8 and uint16 images are normalized to [0, 1] before thresholding.
- out: Binary boolean image with the same height and width as the grayscale image, or the same first two dimensions as the RGB image.

Scope note:
This screening implementation covers the common Octave-style grayscale and RGB image use cases. Indexed images with colormaps and automatic threshold-method inputs are not included because they require extra image toolbox support.

Test cases in im2bw.sce:
- Test 1: im2bw([0.1 0.4; 0.6 0.9], 0.5) returns [%f %f; %t %t].
- Test 2: im2bw([0.5 0.5001; 0 1]) returns [%f %t; %f %t], confirming the default threshold is 0.5 and comparison is strict greater-than.
- Test 3: im2bw(uint8([0 127; 128 255]), 0.5) returns [%f %f; %t %t], confirming uint8 normalization.
- Test 4: A 1x2x3 RGB image with one red pixel and one white pixel returns [%f %t] at threshold 0.5.
- Test 5: im2bw([], 0.5) returns [].

How to run:
Open Scilab in this folder and run:
exec("im2bw.sce", -1)
