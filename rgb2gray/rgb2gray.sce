exec("rgb2gray.sci", -1);

function assert_close(actual, expected, tol, test_name)
    if or(size(actual) <> size(expected)) then
        error(test_name + ": size mismatch.");
    end

    if or(abs(actual - expected) > tol) then
        error(test_name + ": value mismatch.");
    end

    disp(test_name + " passed.");
endfunction

function assert_equal(actual, expected, test_name)
    if or(size(actual) <> size(expected)) then
        error(test_name + ": size mismatch.");
    end

    if typeof(actual) <> typeof(expected) then
        error(test_name + ": type mismatch.");
    end

    if or(actual <> expected) then
        error(test_name + ": value mismatch.");
    end

    disp(test_name + " passed.");
endfunction

disp("Running rgb2gray tests...");

rgb = zeros(2, 2, 3);
rgb(1, 1, 1) = 1;
rgb(1, 2, 2) = 1;
rgb(2, 1, 3) = 1;
rgb(2, 2, 1) = 1;
rgb(2, 2, 2) = 1;
rgb(2, 2, 3) = 1;
actual = rgb2gray(rgb);
expected = [0.298936 0.587043; 0.114021 1];
assert_close(actual, expected, 0.000001, "Test 1 - double RGB image");

actual = rgb2gray(uint8(zeros(1, 2, 3)));
expected = uint8([0 0]);
assert_equal(actual, expected, "Test 2 - uint8 black image keeps uint8 output");

actual = rgb2gray(uint8(255 * ones(1, 2, 3)));
expected = uint8([255 255]);
assert_equal(actual, expected, "Test 3 - uint8 white image keeps uint8 output");

actual = rgb2gray([1 0 0; 0 1 0; 0 0 1]);
expected = [0.298936; 0.587043; 0.114021];
assert_close(actual, expected, 0.000001, "Test 4 - Nx3 colormap input");

ierr = execstr("rgb2gray([1 2; 3 4]);", "errcatch");
if ierr == 0 then
    error("Test 5 - invalid 2-D non-colormap input should fail.");
end
disp("Test 5 - invalid 2-D non-colormap input fails passed.");

actual = rgb2gray([]);
expected = [];
assert_equal(actual, expected, "Test 6 - empty input returns empty output");

disp("All rgb2gray tests passed.");
