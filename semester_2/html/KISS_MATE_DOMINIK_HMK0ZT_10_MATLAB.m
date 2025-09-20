N = input('Adja meg a tekercs menetszámát (N): ');
I = input('Adja meg az áramerősséget (I) amperben: ');
l = input('Adja meg a tekercs hosszát (l) méterben: ');
A = input('Adja meg a felületet (A) négyzetméterben: ');

mu = 4*pi*10^-7;
F = N * I;
H = F / l;
B = mu * H;
Phi = B * A;

disp("Eredmény")
disp("Gerjesztés: " + F);
disp("Térerősség: " + H);
disp("Indukció: " + B);
disp("Fluxus: " + Phi);