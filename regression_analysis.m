
clc;
clear;
close all;

% Membaca dataset bersih
data = readtable('surabaya_temperature_clean.csv');

X = data.X;
Y = data.Temperature;

% Regresi linear
p1 = polyfit(X, Y, 1);
Y1 = polyval(p1, X);

% Regresi polinomial orde 2
p2 = polyfit(X, Y, 2);
Y2 = polyval(p2, X);

% Regresi polinomial orde 3
p3 = polyfit(X, Y, 3);
Y3 = polyval(p3, X);

% Menghitung RMSE
RMSE1 = sqrt(mean((Y - Y1).^2));
RMSE2 = sqrt(mean((Y - Y2).^2));
RMSE3 = sqrt(mean((Y - Y3).^2));

% Menampilkan hasil
fprintf('RMSE Linear       : %.6f\n', RMSE1);
fprintf('RMSE Polinomial 2 : %.6f\n', RMSE2);
fprintf('RMSE Polinomial 3 : %.6f\n', RMSE3);

% Visualisasi
figure;

plot(X, Y, 'ko', 'MarkerSize', 5);
hold on;

plot(X, Y1, 'b-', 'LineWidth', 1.5);
plot(X, Y2, 'r-', 'LineWidth', 1.5);
plot(X, Y3, 'g-', 'LineWidth', 1.5);

xlabel('Urutan Bulan');
ylabel('Temperatur (C)');
title('Perbandingan Model Regresi Temperatur Surabaya');

legend('Data Aktual', 'Linear', ...
    'Polinomial Orde 2', 'Polinomial Orde 3', ...
    'Location', 'best');

grid on;
hold off;

fprintf('\nKOEFISIEN REGRESI\n');

disp('Regresi Linear:');
disp(p1);

disp('Regresi Polinomial Orde 2:');
disp(p2);

disp('Regresi Polinomial Orde 3:');
disp(p3);

fprintf('\nPersamaan Polinomial Orde 3:\n');
fprintf('f(x) = %.10f x^3 + %.10f x^2 + %.10f x + %.10f\n', ...
    p3(1), p3(2), p3(3), p3(4));
