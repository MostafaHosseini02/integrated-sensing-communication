# Integrated Sensing and Communication (ISAC) Simulator

MATLAB simulation of a shared waveform used for communication and radar sensing.

The communication side uses QPSK, Hadamard CDMA, IFFT modulation, and a cyclic prefix. The radar side uses delayed and Doppler-shifted echoes, FFT matched filtering, Range-Doppler processing, and OS-CFAR detection.

## Main results

| File | Description |
|---|---|
| `01_cdma_qpsk_recovery.png` | Hadamard code correlation, QPSK recovery, and per-user decoding accuracy |
| `02_matched_filter_range_response.png` | Matched-filter range response and range response over slow time |
| `03_range_doppler_map.png` | Range-Doppler map with true targets and estimated detections |
| `04_os_cfar_detection.png` | OS-CFAR threshold, detections, false alarms, and misses |

<p align="center">
  <img src="results/01_cdma_qpsk_recovery.png" width="760">
</p>

<p align="center">
  <img src="results/02_matched_filter_range_response.png" width="760">
</p>

<p align="center">
  <img src="results/03_range_doppler_map.png" width="760">
</p>

<p align="center">
  <img src="results/04_os_cfar_detection.png" width="760">
</p>

## Run

Open the project folder in MATLAB and run:

```matlab
run_isac
```

The figures are saved in the `results` folder.

## Files

```text
config/       Simulation settings
src/communication/  CDMA transmission and communication metrics
src/radar/    Range-Doppler processing and OS-CFAR
src/plots/    Figure generation
results/      Saved figures
run_isac.m    Main script
```

## Author

**Mostafa Hosseini**
