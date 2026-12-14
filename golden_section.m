
function [optX,optY,iter,T] = ...
    goldenSection(f,a,b,tol,minIter,mode)

    R = 0.6180339887;

    x1 = b-R*(b-a);
    x2 = a+R*(b-a);

    f1 = f(x1);
    f2 = f(x2);

    iter = 0;
    rows = [];

    while abs(b-a) >= tol || iter < minIter

        iter = iter+1;

        oldA = a;
        oldB = b;

        if strcmp(mode,'min')

            if f1 > f2
                a = x1;
                x1 = x2;
                f1 = f2;
                x2 = a+R*(b-a);
                f2 = f(x2);
            else
                b = x2;
                x2 = x1;
                f2 = f1;
                x1 = b-R*(b-a);
                f1 = f(x1);
            end

        elseif strcmp(mode,'max')

            if f1 < f2
                a = x1;
                x1 = x2;
                f1 = f2;
                x2 = a+R*(b-a);
                f2 = f(x2);
            else
                b = x2;
                x2 = x1;
                f2 = f1;
                x1 = b-R*(b-a);
                f1 = f(x1);
            end

        end

        rows(iter,:) = [iter,oldA,oldB,...
            x1,x2,f1,f2,a,b,abs(b-a)];

    end

    optX = (a+b)/2;
    optY = f(optX);

    T = array2table(rows,...
        'VariableNames',...
        {'Iterasi','aLama','bLama','x1','x2',...
        'fx1','fx2','aBaru','bBaru','PanjangInterval'});

end

clc;
clear;
close all;

% ==========================================
% GOLDEN SECTION SEARCH
% WEATHER DATA ANALYSIS - SURABAYA
% ==========================================

% Koefisien regresi polinomial orde 3
p = [-0.0000361126, ...
      0.0027220866, ...
     -0.0287123495, ...
      27.8148971669];

% Fungsi regresi
f = @(x) polyval(p,x);

% Parameter Golden Section
R = 0.6180339887;
tol = 0.001;
minIter = 10;

% ==========================================
% A. PENCARIAN NILAI MINIMUM
% Interval [1,12]
% ==========================================

a = 1;
b = 12;

x1 = b - R*(b-a);
x2 = a + R*(b-a);

f1 = f(x1);
f2 = f(x2);

iterMin = 0;
hasilMin = [];

while abs(b-a) >= tol || iterMin < minIter

    iterMin = iterMin + 1;

    aLama = a;
    bLama = b;

    if f1 > f2

        a = x1;
        x1 = x2;
        f1 = f2;

        x2 = a + R*(b-a);
        f2 = f(x2);

    else

        b = x2;
        x2 = x1;
        f2 = f1;

        x1 = b - R*(b-a);
        f1 = f(x1);

    end

    hasilMin(iterMin,:) = ...
        [iterMin,aLama,bLama,x1,x2,...
        f1,f2,a,b,abs(b-a)];

end

xmin = (a+b)/2;
ymin = f(xmin);

Tmin = array2table(hasilMin,...
    'VariableNames',...
    {'Iterasi','aLama','bLama','x1','x2',...
    'fx1','fx2','aBaru','bBaru','PanjangInterval'});

disp('========================================');
disp('HASIL GOLDEN SECTION - MINIMUM');
disp('========================================');

disp(Tmin);

fprintf('X Minimum = %.8f\n',xmin);
fprintf('Y Minimum = %.8f C\n',ymin);
fprintf('Jumlah Iterasi = %d\n',iterMin);
fprintf('Interval Akhir = %.8f\n',abs(b-a));


% ==========================================
% B. PENCARIAN NILAI MAKSIMUM
% Interval [30,60]
% ==========================================

a = 30;
b = 60;

x1 = b - R*(b-a);
x2 = a + R*(b-a);

f1 = f(x1);
f2 = f(x2);

iterMax = 0;
hasilMax = [];

while abs(b-a) >= tol || iterMax < minIter

    iterMax = iterMax + 1;

    aLama = a;
    bLama = b;

    if f1 < f2

        a = x1;
        x1 = x2;
        f1 = f2;

        x2 = a + R*(b-a);
        f2 = f(x2);

    else

        b = x2;
        x2 = x1;
        f2 = f1;

        x1 = b - R*(b-a);
        f1 = f(x1);

    end

    hasilMax(iterMax,:) = ...
        [iterMax,aLama,bLama,x1,x2,...
        f1,f2,a,b,abs(b-a)];

end

xmax = (a+b)/2;
ymax = f(xmax);

Tmax = array2table(hasilMax,...
    'VariableNames',...
    {'Iterasi','aLama','bLama','x1','x2',...
    'fx1','fx2','aBaru','bBaru','PanjangInterval'});

disp('========================================');
disp('HASIL GOLDEN SECTION - MAKSIMUM');
disp('========================================');

disp(Tmax);

fprintf('X Maksimum = %.8f\n',xmax);
fprintf('Y Maksimum = %.8f C\n',ymax);
fprintf('Jumlah Iterasi = %d\n',iterMax);
fprintf('Interval Akhir = %.8f\n',abs(b-a));


% ==========================================
% C. PERBANDINGAN DENGAN FMINBND
% ==========================================

xmin_fmin = fminbnd(f,1,12);

xmax_fmin = fminbnd(@(x)-f(x),30,60);

ymin_fmin = f(xmin_fmin);
ymax_fmin = f(xmax_fmin);

disp('========================================');
disp('PERBANDINGAN METODE');
disp('========================================');

fprintf('\nMINIMUM:\n');

fprintf('Golden Section X = %.8f\n',xmin);
fprintf('fminbnd X        = %.8f\n',xmin_fmin);

fprintf('Golden Section Y = %.8f\n',ymin);
fprintf('fminbnd Y        = %.8f\n',ymin_fmin);

fprintf('\nMAKSIMUM:\n');

fprintf('Golden Section X = %.8f\n',xmax);
fprintf('fminbnd X        = %.8f\n',xmax_fmin);

fprintf('Golden Section Y = %.8f\n',ymax);
fprintf('fminbnd Y        = %.8f\n',ymax_fmin);


% ==========================================
% D. VISUALISASI
% ==========================================

x = linspace(1,60,500);

figure;

plot(x,f(x),'b-','LineWidth',2);
hold on;

plot(xmin,ymin,'ro','MarkerSize',9,...
    'MarkerFaceColor','r');

plot(xmax,ymax,'go','MarkerSize',9,...
    'MarkerFaceColor','g');

xlabel('Urutan Bulan Pengamatan');
ylabel('Temperatur (C)');

title('Golden Section Search - Temperature Surabaya');

legend('Regresi Polinomial Orde 3',...
    'Minimum Lokal','Maksimum Lokal');

grid on;
hold off;

disp('ANALISIS SELESAI');


% ==========================================
% E. EXPORT HASIL KE EXCEL
% ==========================================

filename = 'Hasil_Golden_Section_Surabaya.xlsx';

% Sheet pertama: Iterasi Minimum
writetable(Tmin, filename, ...
    'Sheet', 'Minimum');

% Sheet kedua: Iterasi Maksimum
writetable(Tmax, filename, ...
    'Sheet', 'Maksimum');

% Sheet ketiga: Ringkasan
Metode = {
    'Golden Section Minimum';
    'fminbnd Minimum';
    'Golden Section Maksimum';
    'fminbnd Maksimum'
};

Titik_X = [
    xmin;
    xmin_fmin;
    xmax;
    xmax_fmin
];

Temperatur = [
    ymin;
    ymin_fmin;
    ymax;
    ymax_fmin
];

Ringkasan = table(Metode, Titik_X, Temperatur);

writetable(Ringkasan, filename, ...
    'Sheet', 'Ringkasan');

fprintf('\nFile Excel berhasil disimpan: %s\n', filename);
