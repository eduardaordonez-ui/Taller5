% Parámetros del circuito
R = 5;
L = 0.1;
Cap = 220e-6;

% Ganancias
Kp = 10;
Ki = 1000;
Kd = 0.01;

% Funcion de transferencia
num = [1/(L*Cap)];
den = [1 R/L 1/(L*Cap)];
Gs = tf(num, den);

% Funcion escalón
t = linspace(0, 0.25, 1000);
u = zeros(size(t));  

u(t >= 0.01) = 5;

% Respuesta del sistema
Respuesta_sis = lsim(Gs, u, t);


% Graficas
figure
hold on

h1 = plot(t, u, 'Color', [0, 0.50, 0.55]);
h2 = plot(t, Respuesta_sis, 'Color', [1, 0.25, 0.8]);

xlabel('Time [s]');
%ylabel('Vc [V]');
%title('Respuesta a la señal aleatoria')

legend([h1 h2], {'Señal Entrada', 'Respuesta del Sistema'}, ...
       'Location', 'best');
   
grid on;