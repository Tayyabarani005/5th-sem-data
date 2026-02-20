fs = 100; % Sampling Frequency
fc = 10;  % Carrier Frequency
t = (0:1/fs:100);
x = sin(2*pi*t);  %Message Signal
yc = sin(2*pi*fc*t); %Carrier Signal
ydouble = ammod(x,fc,fs);
lowerSidebandSignal = ssbmod(x,fc,fs);
upperSidebandSignal = ssbmod(x,fc,fs,0,'upper');
spectrum = dsp.SpectrumAnalyzer( ...
    'SampleRate', fs, ...
    'PlotAsTwoSidedSpectrum', true, ...
    'ShowLegend', true, ...
    'Title', 'Spectrum of Double Sideband Signal', ...
    'ChannelNames', {'DSB-AM'});

% Display spectrum
spectrum(ydouble(:));
