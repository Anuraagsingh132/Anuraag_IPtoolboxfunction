function out = imcomplement(img)
    [lhs, rhs] = argn(0);

    if rhs <> 1 then
        error("imcomplement: exactly one input argument is required.");
    end

    if isempty(img) then
        out = [];
        return;
    end

    select typeof(img)
    case "boolean" then
        out = ~img;
    case "uint8" then
        out = uint8(255) - img;
    case "uint16" then
        out = uint16(65535) - img;
    case "int8" then
        out = int8(-1) - img;
    case "int16" then
        out = int16(-1) - img;
    case "constant" then
        out = 1 - img;
    else
        error("imcomplement: unsupported input type. Use boolean, integer, or double.");
    end
endfunction
