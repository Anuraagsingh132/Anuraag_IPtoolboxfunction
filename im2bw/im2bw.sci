function out = im2bw(img, threshold)
    [lhs, rhs] = argn(0);

    if rhs < 1 | rhs > 2 then
        error("im2bw: expected im2bw(img) or im2bw(img, threshold).");
    end

    if rhs == 1 then
        threshold = 0.5;
    end

    if isempty(img) then
        out = [];
        return;
    end

    if typeof(threshold) <> "constant" | size(threshold, "*") <> 1 then
        error("im2bw: threshold must be a numeric scalar.");
    end

    if threshold < 0 | threshold > 1 then
        error("im2bw: threshold must be in the range [0, 1].");
    end

    img_type = typeof(img);

    select img_type
    case "boolean" then
        out = img;
        return;
    case "uint8" then
        calc_img = double(img) / 255;
    case "uint16" then
        calc_img = double(img) / 65535;
    case "constant" then
        calc_img = img;
    else
        error("im2bw: unsupported input type. Use boolean, uint8, uint16, or double.");
    end

    dims = size(calc_img);
    nd = length(dims);

    if nd == 2 then
        gray = calc_img;
    elseif nd == 3 & dims(3) == 3 then
        gray = 0.298936 * calc_img(:, :, 1) + ..
               0.587043 * calc_img(:, :, 2) + ..
               0.114021 * calc_img(:, :, 3);
    else
        error("im2bw: input must be a 2-D grayscale image or an MxNx3 RGB image.");
    end

    out = gray > threshold;
endfunction
