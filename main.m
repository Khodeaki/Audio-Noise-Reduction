function main(input_file, play_sound)
% Run from the repository root. Default input is a synthetic test signal.
% main('path/to/your/audio.wav', true) enables playback.
root = fileparts(mfilename('fullpath'));
addpath(fullfile(root, 'src'));
if nargin < 1 || isempty(input_file)
    input_file = fullfile(root, 'audio', 'synthetic_input.wav');
end
if nargin < 2, play_sound = false; end
[x, Fs] = audioread(input_file);
x = x(:,1);
y = voice_siren_separator(x, Fs);
output_dir = fullfile(root, 'generated');
if ~exist(output_dir, 'dir'), mkdir(output_dir); end
audiowrite(fullfile(output_dir, 'processed.wav'), y, Fs);
fmax = min(10000, Fs/2);
f = linspace(-fmax, fmax, 1001);
show_spectrum(f, Fourier_Samples(f,x,Fs), 'Input spectrum', output_dir, 'input');
show_spectrum(f, Fourier_Samples(f,y,Fs), 'Filtered spectrum', output_dir, 'filtered');
if play_sound
    sound(x, Fs); pause(length(x)/Fs + 0.25); sound(y, Fs);
end
end

function show_spectrum(f, X, name, out, stem)
fig = figure;
subplot(2,1,1); plot(f, abs(X)); grid on; ylabel('|X(f)|'); title(name);
subplot(2,1,2); plot(f, unwrap(angle(X))); grid on;
ylabel('Phase (rad)'); xlabel('Frequency (Hz)');
print(fig, fullfile(out, [stem '_spectrum.png']), '-dpng', '-r150');
savefig(fig, fullfile(out, [stem '_spectrum.fig']));
end
