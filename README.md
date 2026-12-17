# Audio Noise Reduction Using Fourier-Domain Filtering

**Amirali Akbari** · Signals and Systems · Sharif University of Technology  
Course instructor: Dr. Arash Amini · Spring 2026

An undergraduate MATLAB project exploring frequency-selective suppression of siren interference in a speech recording. The two core implementations approximate the continuous-time Fourier transform (CTFT) from sampled data and implement an ideal, symmetric band-stop mask using FFT/IFFT.

## Method

The mixture is modeled as $x(t)=s(t)+n(t)$, where $s(t)$ is speech and $n(t)$ is interference. For sampling period $T_s=1/F_s$,

$$X(f)\approx T_s\sum_{n=0}^{N-1}x[n]e^{-j2\pi fnT_s}.$$

The input spectrum motivated a stopband of **700–2000 Hz** on both positive and negative frequencies. The discrete mask is zero inside this band and one elsewhere. The inverse FFT reconstructs a real-valued waveform; peak normalization limits its amplitude to 0.999.

```mermaid
flowchart LR
 A[Audio input] --> B[FFT]
 B --> C[Symmetric band-stop mask]
 C --> D[IFFT]
 D --> E[Peak normalization]
 E --> F[Processed audio]
```

## Original experiment

The original course recording was 14.55 s long, sampled at 44.1 kHz. The supplied output was independently checked with NumPy against a direct reimplementation of the MATLAB filter.

| Metric | Value |
|---|---:|
| Input energy in rejected band | 99.403% |
| Saved output energy fraction in rejected band | 1.73 × 10⁻¹⁰ |
| Normalized stopband fraction reduction | 97.59 dB |
| RMSE vs. original saved output | 1.76 × 10⁻⁵ |

These figures quantify spectral suppression, not speech intelligibility or speech-to-noise ratio. Without a clean reference, neither can be objectively established. The wide stopband also removes speech harmonics and formants; the ideal FFT mask is an offline block operation, not a causal streaming filter.

### Original input and filtered spectra

![Input spectrum](results/original_input_spectrum.png)

![Filtered spectrum](results/original_filtered_spectrum.png)

## Reproducible demo

Run in MATLAB from the repository root (no additional toolbox intended):

```matlab
main
% Or supply your own authorized recording:
main('path/to/audio.wav', true)
addpath('tests'); test_filters
```

The default audio is a generated mixture of sinusoidal tones, not speech. It verifies that the filter suppresses tones inside the rejected band while preserving tones outside it, up to normalization.

![Synthetic spectrum](results/synthetic_spectrum.png)

New outputs are written to `generated/`. The MATLAB tests have not been executed in the packaging environment because MATLAB/Octave was unavailable; numerical checks of the equivalent algorithm were performed with NumPy.

## Repository structure

```text
main.m                      Reproducible entry point
src/Fourier_Samples.m        CTFT approximation
src/voice_siren_separator.m FFT band-stop filtering
tests/test_filters.m         MATLAB regression checks
audio/                      Synthetic input and output
results/                    Original spectra and verification results
docs/original_report_en.pdf  English adaptation of the original report
```

## Attribution and scope

The original assignment supplied the driver script, utility functions, and a speech/siren recording. The student's principal contributions were `Fourier_Samples.m`, `voice_siren_separator.m`, filter selection and the written analysis. For this portfolio edition, the entry point has been rewritten, the core functions received minor robustness adjustments (column-vector input and silent-input normalization), and a synthetic demo and tests were added. The original course audio, assignment handout, provided utility files and student ID are not redistributed. The original figures are retained as evidence of the course experiment. No license for the course assets is asserted.
