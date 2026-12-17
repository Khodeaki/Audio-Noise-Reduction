function test_filters
% Deterministic regression checks for the two project functions.
root = fileparts(fileparts(mfilename('fullpath')));
addpath(fullfile(root,'src'));
Fs = 8000; t = (0:Fs-1)'/Fs;
s = sin(2*pi*200*t) + 0.5*sin(2*pi*3000*t);
x = s + 2*sin(2*pi*1200*t);
y = voice_siren_separator(x, Fs);
expected = 0.999*s/max(abs(s));
assert(max(abs(y-expected)) < 1e-10, 'Band-stop test failed');
assert(all(voice_siren_separator(zeros(Fs,1),Fs)==0), 'Silence test failed');
F = Fourier_Samples([200 -200 1200], sin(2*pi*200*t), Fs);
assert(max(abs(F-[-0.5j 0.5j 0])) < 1e-10, 'CTFT test failed');
fprintf('All three regression checks passed.\n');
end
