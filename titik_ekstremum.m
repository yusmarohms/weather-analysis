
clc;
clear;

% Koefisien regresi polinomial orde 3
p = [-0.0000361126, ...
      0.0027220866, ...
     -0.0287123495, ...
      27.8148971669];

% Fungsi regresi
f = @(x) polyval(p,x);

% Turunan pertama
dp = polyder(p);

% Mencari akar turunan pertama
critical_points = roots(dp);

% Menampilkan titik stasioner
disp('Titik Stasioner:');

for i = 1:length(critical_points)

    x = critical_points(i);

    if isreal(x) && x >= 1 && x <= 60

        fprintf('X = %.6f\n', x);
        fprintf('Temperatur = %.6f C\n\n', f(x));

    end
end

% Optimasi menggunakan fminbnd
xmin = fminbnd(f,1,12);
xmax = fminbnd(@(x)-f(x),30,60);

fprintf('Minimum lokal:\n');
fprintf('X = %.6f\n', xmin);
fprintf('Y = %.6f C\n\n', f(xmin));

fprintf('Maksimum lokal:\n');
fprintf('X = %.6f\n', xmax);
fprintf('Y = %.6f C\n', f(xmax));
