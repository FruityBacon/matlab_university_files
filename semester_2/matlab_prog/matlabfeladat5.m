A = input('Adja meg az amplitúdót: ');
f = input('Adja meg a frekvenciát (Hz): ');
phi = input('Adja meg a fázisszöget (fokban): ');
type = input('Válassza ki a függvényt (sin/cos): ', 's');

T = 1 / f; 
w = 2 * pi * f;
phi_rad = deg2rad(phi);
t = linspace(0, 2*T, 1000);

if strcmp(type, 'sin')
    y = A * sin(w * t + phi_rad);
elseif strcmp(type, 'cos')
    y = A * cos(w * t + phi_rad);
else
    error('Érvénytelen függvénytípus! Válasszon sin vagy cos lehetőséget.');
end

figure;
plot(t, y, 'b', 'LineWidth', 2);
hold on;
grid on;
plot(t, zeros(size(t)), 'k--');
xlabel('Idő (s)');
ylabel('Amplitúdó');
title(['Jelalak: ', type, '(t)']);
legend([type, '(t)']);


fprintf('Periódusidő (T): %.4f s\n', T);
fprintf('Szögfrekvencia (ω): %.4f rad/s\n', w);
fprintf('Fázisszög (φ): %.4f fok (%.4f rad)\n', phi, phi_rad);
fprintf('Effektív érték: %.4f\n', A / sqrt(2));