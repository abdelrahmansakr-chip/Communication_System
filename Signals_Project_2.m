%% 1) Transmitter Part (Sound):
[y, Fs] = audioread('Signals_Sound.m4a'); 
y = y(:, 1); 
y = y / max(abs(y));
t = (0:length(y)-1)/Fs; 
% Playing the sound:
fprintf('Playing original sound...\n');
sound(y, Fs);
% Plotting it in time domain:
figure('Name', 'Transmitter - Original Signal');
subplot(2,1,1); plot(t, y);
title('Original Signal (Time Domain)');
xlabel('Time (sec)'); ylabel('Amplitude');
% Converting it to Freq. domain:
Y_freq = abs(fftshift(fft(y)));
f = linspace(-Fs/2, Fs/2, length(y));
% Plotting it in Freq. domain:
subplot(2,1,2); plot(f, Y_freq);
title('Original Signal (Frequency Domain)');
xlabel('Frequency (Hz)'); ylabel('Magnitude');

%% 2) Channel Part (Sound):
fprintf('\nSelect Channel Impulse Response (1-4):\n');
choice = input('Enter choice: ');

switch choice
    case 1
        h = 1; 
    case 2
        t_h = 0:1/Fs:0.005; 
        h = exp(-2*pi*5000*t_h);
    case 3
        t_h = 0:1/Fs:0.02; 
        h = exp(-2*pi*1000*t_h);
    case 4
        h = zeros(1, Fs + 1); 
        h(1) = 2;          
        h(Fs + 1) = 0.5;   
end

x = conv(y, h, 'same');
% Plotting Output of the chosen channel:
figure('Name', ['Channel Output - Case ', num2str(choice)]);
subplot(2,1,1); plot(t, x); title('Channel Output (Time Domain)');
subplot(2,1,2); plot(f, abs(fftshift(fft(x)))); title('Channel Output (Frequency Domain)');

%% 3) Noise part (Sound):
sigma = input('Enter the value of sigma for noise: ');
z = sigma * randn(size(x)); 
noisy_signal = x + z; 
% Playing the output of channel with noise:
fprintf('Playing the noisy signal...\n');
sound(noisy_signal, Fs);
% Plotting it in time and Freq. domain:
figure(2);
subplot(2,1,1); plot(t, noisy_signal);
title(['Noisy Signal (Time Domain) with \sigma = ', num2str(sigma)]);
subplot(2,1,2); plot(f, abs(fftshift(fft(noisy_signal))));
title('Noisy Signal (Frequency Domain)');
pause(length(y)/Fs + 1);

%% 4) Receiver Part (Sound):
H_lpf = (abs(f) <= 3400); 
Noisy_FFT = fftshift(fft(noisy_signal));

Filtered_FFT = Noisy_FFT .* H_lpf(:); 
filtered_signal = real(ifft(ifftshift(Filtered_FFT)));
% Playing filtered sound:
fprintf('Playing the filtered (recovered) signal...\n');
sound(filtered_signal, Fs);
% Playing it in Time & Freq. domain:
figure(3);
subplot(2,1,1); plot(t, filtered_signal);
title('Receiver: Filtered Signal (Time Domain)');
subplot(2,1,2); plot(f, abs(Filtered_FFT));
title('Receiver: Filtered Signal (Frequency Domain)');
pause(length(filtered_signal)/Fs + 1);


%% 1) Transmitter Part (Music):
[y, Fs] = audioread('Signals_Music.mp3'); 
y = y(:, 1); 
y = y / max(abs(y));
t = (0:length(y)-1)/Fs; 
% Playing the music:
fprintf('Playing original music...\n');
sound(y, Fs);
% Plotting it in time domain:
figure('Name', 'Transmitter - Original Signal');
subplot(2,1,1); plot(t, y);
title('Original Signal (Time Domain)');
xlabel('Time (sec)'); ylabel('Amplitude');
% Converting it to Freq. domain:
Y_freq = abs(fftshift(fft(y)));
f = linspace(-Fs/2, Fs/2, length(y));
% Plotting it in Freq. domain:
subplot(2,1,2); plot(f, Y_freq);
title('Original Signal (Frequency Domain)');
xlabel('Frequency (Hz)'); ylabel('Magnitude');

%% 2) Channel Part (Music):
fprintf('\nSelect Channel Impulse Response (1-4):\n');
choice = input('Enter choice: ');

switch choice
    case 1
        h = 1; 
    case 2
        t_h = 0:1/Fs:0.005; 
        h = exp(-2*pi*5000*t_h);
    case 3
        t_h = 0:1/Fs:0.02; 
        h = exp(-2*pi*1000*t_h);
    case 4
        h = zeros(1, Fs + 1); 
        h(1) = 2;          
        h(Fs + 1) = 0.5;   
end

x = conv(y, h, 'same');
% Plotting Output of the chosen channel:
figure('Name', ['Channel Output - Case ', num2str(choice)]);
subplot(2,1,1); plot(t, x); title('Channel Output (Time Domain)');
subplot(2,1,2); plot(f, abs(fftshift(fft(x)))); title('Channel Output (Frequency Domain)');

%% 3) Noise part (Music):
sigma = input('Enter the value of sigma for noise: ');
z = sigma * randn(size(x)); 
noisy_signal = x + z; 
% Playing the output of channel with noise:
fprintf('Playing the noisy signal...\n');
sound(noisy_signal, Fs);
% Plotting it in time and Freq. domain:
figure(2);
subplot(2,1,1); plot(t, noisy_signal);
title(['Noisy Signal (Time Domain) with \sigma = ', num2str(sigma)]);
subplot(2,1,2); plot(f, abs(fftshift(fft(noisy_signal))));
title('Noisy Signal (Frequency Domain)');
pause(length(y)/Fs + 1);

%% 4) Receiver Part (Music):
H_lpf = (abs(f) <= 3400); 
Noisy_FFT = fftshift(fft(noisy_signal));

Filtered_FFT = Noisy_FFT .* H_lpf(:); 
filtered_signal = real(ifft(ifftshift(Filtered_FFT)));
% Playing filtered sound:
fprintf('Playing the filtered (recovered) signal...\n');
sound(filtered_signal, Fs);
% Playing it in Time & Freq. domain:
figure(3);
subplot(2,1,1); plot(t, filtered_signal);
title('Receiver: Filtered Signal (Time Domain)');
subplot(2,1,2); plot(f, abs(Filtered_FFT));
title('Receiver: Filtered Signal (Frequency Domain)');