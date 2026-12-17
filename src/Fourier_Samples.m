function samples = Fourier_Samples(Freq_vector, audio_vector, Fs)
    audio_vector = audio_vector(:);
    Ts = 1 / Fs;
    N = length(audio_vector);
    n = (0:N-1)';
    
    samples = zeros(size(Freq_vector));
    
    for k = 1:length(Freq_vector)
        f = Freq_vector(k);
        kernel = exp(-1j * 2 * pi * f * n * Ts);
        samples(k) = Ts * sum(audio_vector .* kernel);
    end
end
