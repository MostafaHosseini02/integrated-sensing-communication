# Integrated Sensing and Communication (ISAC) Simulator

Elderly individuals living alone are at significant risk of injury from falls during daily activities, 
and delayed detection of such events can lead to serious health consequences. Existing monitoring 
approaches, including marker-based systems and indoor cameras, raise considerable privacy 
concerns among the people they are intended to help, which has limited their practical adoption in 
home environments. \


This report presents the design and simulation of an Integrated Sensing and Communication 
(ISAC) system that addresses this problem using radar waveforms to detect and monitor human 
motion indoors, with no cameras or physical markers required. The system uses a joint radar
communication design based on OFDM waveforms with QPSK modulation, so that target 
detection and data communication for indoor devices are handled simultaneously from the same 
transmitted signal, improving spectral efficiency and removing the need for separate hardware for 
each function. \

The joint system is evaluated through simulation. Multi-user communication is supported through 
code-division techniques that allow several users to share the same bandwidth, while the radar 
processing chain uses detection and Doppler-processing methods for tracking human motion. The 
performance is compared against conventional separate radar and communication system designs. 
The results show a 33.33% bandwidth saving compared with separate radar and communication 
systems. For the 20-user case, the proposed communication system achieves a total throughput of 
156.25 Mbps and approximately four times higher spectral efficiency than the communication
only FDMA system which is used as a reference model. The radar outputs are supplied to a support 
vector machine classifier that identifies the motion patterns and determines whether a fall has 
occurred. In the simulated dataset, the fall-detection model achieves an accuracy of 97.9%. 
Overall, the proposed ISAC system provides a privacy-preserving approach that supports reliable 
communication and human motion detection simultaneously within a shared waveform. 

## Main results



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



## Author

**Mostafa Hosseini**
