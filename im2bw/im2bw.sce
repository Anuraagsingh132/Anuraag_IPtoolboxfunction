exec("im2bw.sci", -1);

function assert_equal(actual, expected, test_name)
    if or(size(actual) <> size(expected)) then
        error(test_name + ": size mismatch.");
    end

    if or(actual <> expected) then
        error(test_name + ": value mismatch.");
    end

    disp(test_name + " passed.");
endfunction

disp("Running im2bw tests...");

actual = im2bw([0.1 0.4; 0.6 0.9], 0.5);
expected = [%f %f; %t %t];
assert_equal(actual, expected, "Test 1 - double grayscale with explicit threshold");

actual = im2bw([0.5 0.5001; 0 1]);
expected = [%f %t; %f %t];
assert_equal(actual, expected, "Test 2 - default threshold is 0.5");

actual = im2bw(uint8([0 127; 128 255]), 0.5);
expected = [%f %f; %t %t];
assert_equal(actual, expected, "Test 3 - uint8 image is normalized before thresholding");

rgb = zeros(1, 2, 3);
rgb(1, 1, 1) = 1;
rgb(1, 2, 1) = 1;
rgb(1, 2, 2) = 1;
rgb(1, 2, 3) = 1;
actual = im2bw(rgb, 0.5);
expected = [%f %t];
assert_equal(actual, expected, "Test 4 - RGB image is converted to grayscale first");

actual = im2bw([], 0.5);
expected = [];
assert_equal(actual, expected, "Test 5 - empty input returns empty output");

disp("All im2bw tests passed.");
