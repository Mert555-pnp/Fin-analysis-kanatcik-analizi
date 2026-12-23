
clc;
clear;
close all;

%% KANATCIKLI ISI TRANSFERI ANALIZI

k = input('Isil iletkenlik k (W/mK): ');
h = input('Tasanim katsayisi h (W/m2K): ');
L = input('Kanatcik uzunlugu L (mm): ') / 1000;
W = input('Kanatcik genisligi W (mm): ') / 1000;
t = input('Kanatcik kalinligi t (mm): ') / 1000;

Tb = input('Taban sicakligi Tb (C): ');
Tinf = input('Ortam sicakligi Tinf (C): ');

N = input('Kanatcik sayisi: ');

if k <= 0 || h <= 0 || L <= 0 || W <= 0 || t <= 0 || N < 1
    error('Boyutlar, k ve h pozitif olmali; N en az 1 olmali.');
end

if Tb <= Tinf
    error('Bu programda taban sicakligi ortamdan buyuk olmali.');
end

Ac = W * t;
P = 2 * (W + t);

Lc = L + Ac / P;

Af = P * Lc;

m = sqrt((h * P) / (k * Ac));

eta = tanh(m * Lc) / (m * Lc);


Q_single = eta * h * Af * (Tb - Tinf);

Q_total = N * Q_single;


epsilon = Q_single / (h * Ac * (Tb - Tinf));

x = linspace(0, Lc, 100);

theta = (Tb - Tinf) .* ...
    cosh(m .* (Lc - x)) ./ cosh(m * Lc);

T = Tinf + theta;

fprintf('\n--- KANATCIK ANALIZ SONUCLARI ---\n');

fprintf('Kesit alani: %.8f m2\n', Ac);
fprintf('Cevre: %.6f m\n', P);
fprintf('Duzeltilmis uzunluk: %.6f m\n', Lc);
fprintf('Kanatcik parametresi m: %.4f 1/m\n', m);

fprintf('Kanatcik verimliligi: %.4f\n', eta);
fprintf('Kanatcik verimliligi: %.2f %%\n', eta*100);

fprintf('Kanatcik etkinligi: %.4f\n', epsilon);

fprintf('Tek kanatcik isi transferi: %.4f W\n', Q_single);
fprintf('Toplam isi transferi: %.4f W\n', Q_total);

figure;

plot(x*1000, T, 'LineWidth', 2);

grid on;

xlabel('Kanatcik boyunca mesafe (mm)');
ylabel('Sicaklik (C)');

title('Kanatcik Boyunca Sicaklik Dagilimi');

legend('Kanatcik sicakligi', 'Location', 'best');
