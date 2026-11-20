function status = classifySampling(f, fs)

nyquist = fs/2;
tol = 1e-10*max([1, f, fs]);

if abs(f - nyquist) <= tol
    status = 'At Nyquist boundary';
else if f < nyquist
        status = 'Below Nyquist limit';
else 
    status = 'Above Nyquist limit: Aliasing';
end

end