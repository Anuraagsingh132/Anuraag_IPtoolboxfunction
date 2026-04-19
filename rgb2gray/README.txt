Function: rgb2gray

Description:
rgb2gray converts RGB data to grayscale intensity values. It supports both MxNx3 RGB images and Nx3 RGB colormaps. The grayscale value is calculated using the Octave image package luminance formula:
gray = 0.298936 * R + 0.587043 * G + 0.114021 * B

Calling sequence:
out = rgb2gray(rgb)

Parameters:
- rgb: Input RGB image or colormap. Supported inputs are MxNx3 images or Nx3 colormaps of type double, uint8, uint16, int8, or int16.
- out: Grayscale image or grayscale colormap. The output preserves the input type. MxNx3 image input returns an MxN output. Nx3 colormap input returns an Nx1 output.

Error handling:
- Non-empty input must be either an MxNx3 RGB image or an Nx3 colormap.
- Unsupported data types raise an error instead of silently returning an unchanged matrix.
- Empty input returns [].

Test cases in rgb2gray.sce:
- Test 1: A 2x2x3 double RGB image containing red, green, blue, and white pixels returns [0.298936 0.587043; 0.114021 1].
- Test 2: rgb2gray(uint8(zeros(1, 2, 3))) returns uint8([0 0]).
- Test 3: rgb2gray(uint8(255 * ones(1, 2, 3))) returns uint8([255 255]).
- Test 4: rgb2gray([1 0 0; 0 1 0; 0 0 1]) returns [0.298936; 0.587043; 0.114021].
- Test 5: rgb2gray([1 2; 3 4]) raises an error because the input is not an Nx3 colormap or MxNx3 RGB image.
- Test 6: rgb2gray([]) returns [].

How to run:
Open Scilab in this folder and run:
exec("rgb2gray.sce", -1)
