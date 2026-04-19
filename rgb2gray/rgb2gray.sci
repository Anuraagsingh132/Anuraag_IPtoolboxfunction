function out = rgb2gray(rgb)
    [lhs, rhs] = argn(0);

    if rhs <> 1 then
        error("rgb2gray: exactly one input argument is required.");
    end

    if isempty(rgb) then
        out = [];
        return;
    end

    dims = size(rgb);
    nd = length(dims);
    is_colormap = %f;
    is_rgb_image = %f;

    if nd == 2 then
        is_colormap = (size(rgb, 2) == 3);
    elseif nd == 3 then
        is_rgb_image = (dims(3) == 3);
    end

    if ~is_colormap & ~is_rgb_image then
        error("rgb2gray: input must be an Nx3 colormap or an MxNx3 RGB image.");
    end

    rgb_type = typeof(rgb);

    select rgb_type
    case "uint8" then
        calc_rgb = double(rgb);
    case "uint16" then
        calc_rgb = double(rgb);
    case "int8" then
        calc_rgb = double(rgb);
    case "int16" then
        calc_rgb = double(rgb);
    case "constant" then
        calc_rgb = rgb;
    else
        error("rgb2gray: unsupported input type. Use integer or double RGB data.");
    end

    if is_colormap then
        gray = 0.298936 * calc_rgb(:, 1) + ..
               0.587043 * calc_rgb(:, 2) + ..
               0.114021 * calc_rgb(:, 3);
    else
        gray = 0.298936 * calc_rgb(:, :, 1) + ..
               0.587043 * calc_rgb(:, :, 2) + ..
               0.114021 * calc_rgb(:, :, 3);
    end

    select rgb_type
    case "uint8" then
        out = uint8(gray);
    case "uint16" then
        out = uint16(gray);
    case "int8" then
        out = int8(gray);
    case "int16" then
        out = int16(gray);
    else
        out = gray;
    end
endfunction
