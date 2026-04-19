exec("imcomplement.sci", -1);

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

disp("Running imcomplement tests...");

actual = imcomplement([0 0.25; 0.75 1]);
expected = [1 0.75; 0.25 0];
assert_equal(actual, expected, "Test 1 - double image complement");

actual = imcomplement(uint8([0 128; 255 10]));
expected = uint8([255 127; 0 245]);
assert_equal(actual, expected, "Test 2 - uint8 image complement");

actual = imcomplement([%t %f; %f %t]);
expected = [%f %t; %t %f];
assert_equal(actual, expected, "Test 3 - boolean image complement");

actual = imcomplement(uint16([0 65535]));
expected = uint16([65535 0]);
assert_equal(actual, expected, "Test 4 - uint16 image complement");

actual = imcomplement([]);
expected = [];
assert_equal(actual, expected, "Test 5 - empty input returns empty output");

disp("All imcomplement tests passed.");
