clc; clear; close all;

girdi_x = input('x icin bir deger girin: ');
adim = input('Kac adim hesaplansin (terim sayisi): ');

toplam_deger = 0;

for j = 1:adim
    us = j - 1;
    toplam_deger = toplam_deger + (girdi_x^us) / factorial(us);
end

matlab_gercek = exp(girdi_x);

disp('Hesaplama tamamlandi, sonuclar soyle:')
fprintf('Bizim formulle buldugumuz sonuc -> %f\n', toplam_deger)
fprintf('Matlabin kendi gercek degeri    -> %f\n', matlab_gercek)

aralik = linspace(-2, girdi_x + 2, 150);
orijinal_fonk = exp(aralik);
yaklasim_fonk = zeros(1, length(aralik));

for j = 1:adim
    derece = j - 1;
    yaklasim_fonk = yaklasim_fonk + (aralik.^derece) / factorial(derece);
end

figure;
plot(aralik, orijinal_fonk, 'k-', 'LineWidth', 1.5);
hold on;
plot(aralik, yaklasim_fonk, 'g-.', 'LineWidth', 2);

xlabel('X Ekseni');
ylabel('Y Ekseni');
title('Taylor Serisi ile e^x Cizimi');
legend('Gercek Fonksiyon', 'Bizim Taylor Yaklasimi');
grid on;