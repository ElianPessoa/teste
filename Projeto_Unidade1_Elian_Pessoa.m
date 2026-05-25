clc; clear; close all;

%% 1. CARREGAR O ARQUIVO

nome_do_arquivo = '20230028458.mat';

if exist(nome_do_arquivo,"file")
    load(nome_do_arquivo);
else
    error("Arquivo não encontrado");
end   

%% 2. PLOT NO TEMPO

figure;
plot(t_sample, x);
title('Sinal no Tempo');
xlabel('Tempo (s)');
ylabel('Amplitude');
grid on;

%% 3. FFT

L = length(x);       
Nfft = 4096;         

yfft = fft(x, Nfft)/L;   % normalização 

%% 4. CONSTRUÇÃO DO ESPECTRO 

freq1 = [0 : fs/Nfft : fs/2 - fs/Nfft];   % eixo de frequência
yfftuni = yfft(1:Nfft/2);                % espectro unilateral
mag = 2*abs(yfftuni);                   % magnitude do espectro

figure;
subplot(2,1,1);
stem(freq1, mag);          
title('Espectro unilateral');
xlabel('Frequência (Hz)');
ylabel('|X(f)|');
grid on;
axis([0 max(freq1) 0 max(2*abs(yfftuni))*1.2]);

%% 5. DETECÇÃO DE PICOS


[picos, locs] = findpeaks(mag, ...
    'MinPeakHeight', max(mag)*0.1);

frequencias = freq1(locs);

%% 6. FASE

fases = angle(yfftuni(locs));

%% 7. RESULTADOS

disp('==============================');
disp('RESULTADO FINAL:');
disp('==============================');

for i = 1:length(frequencias)
    fprintf('Componente %d:\n', i);
    fprintf('Frequência = %.4f Hz\n', frequencias(i));
    fprintf('Fase = %.4f rad\n\n', fases(i));
end

%% 8. MARCAR PICOS NO GRÁFICO

hold on;
stem(frequencias, picos, 'r');
legend('Espectro','Picos');