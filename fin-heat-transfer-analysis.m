
clc;
clear;
close all;

%% KANATCIKLI ISI TRANSFERI ANALIZI

% 1. KULLANICI GIRISLERI

k = input('Isil iletkenlik k (W/mK): ');
h = input('Tasanim katsayisi h (W/m2K): ');
L = input('Kanatcik uzunlugu L (mm): ') / 1000;
W = input('Kanatcik genisligi W (mm): ') / 1000;
t = input('Kanatcik kalinligi t (mm): ') / 1000;

Tb = input('Taban sicakligi Tb (C): ');
Tinf = input('Ortam sicakligi Tinf (C): ');

N = input('Kanatcik sayisi: ');

% 2. KONTROLLER

if k <= 0 || h <= 0 || L <= 0 || W <= 0 || t <= 0 || N < 1
    error('Boyutlar, k ve h pozitif olmali; N en az 1 olmali.');
end

if Tb <= Tinf
    error('Bu programda taban sicakligi ortamdan buyuk olmali.');
end

% 3. GEOMETRIK HESAPLAMALAR

Ac = W * t;
P = 2 * (W + t);

Lc = L + Ac / P;

Af = P * Lc;

% 4. KANATCIK PARAMETRESI

m = sqrt((h * P) / (k * Ac));

% 5. KANATCIK VERIMLILIGI

eta = tanh(m * Lc) / (m * Lc);

% 6. ISI TRANSFERI

Q_single = eta * h * Af * (Tb - Tinf);

Q_total = N * Q_single;

% 7. KANATCIK ETKINLIGI

epsilon = Q_single / (h * Ac * (Tb - Tinf));

% 8. SICAKLIK DAGILIMI

x = linspace(0, Lc, 100);

theta = (Tb - Tinf) .* ...
    cosh(m .* (Lc - x)) ./ cosh(m * Lc);

T = Tinf + theta;

% 9. SONUCLARI YAZDIR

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

% 10. SICAKLIK GRAFIGI

figure;

plot(x*1000, T, 'LineWidth', 2);

grid on;

xlabel('Kanatcik boyunca mesafe (mm)');
ylabel('Sicaklik (C)');

title('Kanatcik Boyunca Sicaklik Dagilimi');

% 11. TABAN VE ORTAM SICAKLIGI

legend('Kanatcik sicakligi', 'Location', 'best');
