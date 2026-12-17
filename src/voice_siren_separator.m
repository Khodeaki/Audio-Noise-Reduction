function output_samples = voice_siren_separator(vector_of_samples, Fs)
    vector_of_samples = vector_of_samples(:);
    
    N = length(vector_of_samples);
    
    audio_fft = fft(vector_of_samples);
    
    freqs = (0:N-1) * (Fs / N);
    
    freqs_shifted = freqs;
    freqs_shifted(freqs_shifted >= Fs/2) = freqs_shifted(freqs_shifted >= Fs/2) - Fs;
    
    filter_mask = ones(N, 1);
    
    siren_indices = find(abs(freqs_shifted) >= 700 & abs(freqs_shifted) <= 2000);
    filter_mask(siren_indices) = 0;
    
    filtered_fft = audio_fft .* filter_mask;
    
    output_samples = real(ifft(filtered_fft));
    
    peak = max(abs(output_samples));
    if peak > 0
        output_samples = 0.999 * output_samples / peak;
    end
end
