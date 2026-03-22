%% =========================================================
% PUNTO 4 - Métodos de Búsqueda de Raíces
% Modelo: Tiempo para alcanzar concentración segura
% Función: f(t) = 100*exp(-0.4*t) - 10
% Análisis Numérico - Universidad del Quindío - 2026-I
%% =========================================================
function busqueda_raices_contaminante()
    clc;
    clear;
    close all;

    %% --- 1. Parámetros del problema ---
    C0 = 100;         % Concentración inicial (mg/L)
    k  = 0.4;         % Constante de depuración (1/h)
    C_segura = 10;    % Concentración segura (mg/L)

    % Función y derivada
    f  = @(t) C0*exp(-k*t) - C_segura;
    df = @(t) -k*C0*exp(-k*t);

    %% --- 2. Gráfica de la función ---
    t = linspace(0,10,500);
    figure('Color','w');
    plot(t, f(t), 'b-', 'LineWidth', 2);
    hold on; grid on;
    yline(0, 'k--', 'LineWidth', 1.5);
    xlabel('Tiempo t (h)');
    ylabel('f(t)');
    title('Figura 1. Función f(t) = 100e^(-0.4t) - 10');
    legend('f(t)', 'y = 0', 'Location', 'northeast');
    hold off;

    %% --- 3. Método de Bisección ---
    a = 5;
    b = 6;
    tol = 1e-6;
    max_iter = 100;

    fprintf('\n================ MÉTODO DE BISECCIÓN ================\n');
    fprintf('Iter\t a\t\t b\t\t c\t\t f(c)\t\t Error\n');

    for i = 1:max_iter
        c = (a + b)/2;
        fc = f(c);
        error_bis = abs(b - a)/2;

        fprintf('%d\t %.6f\t %.6f\t %.6f\t %.6f\t %.6f\n', ...
                i, a, b, c, fc, error_bis);

        if abs(fc) < tol || error_bis < tol
            break;
        end

        if f(a)*fc < 0
            b = c;
        else
            a = c;
        end
    end

    raiz_biseccion = c;

    %% --- 4. Método de Newton-Raphson ---
    x0 = 5;   % valor inicial
    fprintf('\n============= MÉTODO DE NEWTON-RAPHSON =============\n');
    fprintf('Iter\t x_n\t\t f(x_n)\t\t Error\n');

    for i = 1:max_iter
        x1 = x0 - f(x0)/df(x0);
        error_newton = abs(x1 - x0);

        fprintf('%d\t %.6f\t %.6f\t %.6f\n', i, x0, f(x0), error_newton);

        if abs(f(x1)) < tol || error_newton < tol
            break;
        end

        x0 = x1;
    end

    raiz_newton = x1;

    %% --- 5. Solución exacta para validar ---
    raiz_exacta = log(C0/C_segura)/k;

    %% --- 6. Resultados finales ---
    fprintf('\n================ RESULTADOS FINALES ================\n');
    fprintf('Raíz por bisección       = %.8f horas\n', raiz_biseccion);
    fprintf('Raíz por Newton-Raphson  = %.8f horas\n', raiz_newton);
    fprintf('Raíz exacta              = %.8f horas\n', raiz_exacta);

    fprintf('Error bisección          = %.8e\n', abs(raiz_exacta - raiz_biseccion));
    fprintf('Error Newton-Raphson     = %.8e\n', abs(raiz_exacta - raiz_newton));

    %% --- 7. Gráfica con la raíz encontrada ---
    figure('Color','w');
    plot(t, f(t), 'b-', 'LineWidth', 2);
    hold on; grid on;
    yline(0, 'k--', 'LineWidth', 1.2);
    plot(raiz_biseccion, f(raiz_biseccion), 'ro', 'MarkerSize', 8, ...
         'MarkerFaceColor', 'r');
    plot(raiz_newton, f(raiz_newton), 'ms', 'MarkerSize', 8, ...
         'MarkerFaceColor', 'm');
    xlabel('Tiempo t (h)');
    ylabel('f(t)');
    title('Figura 2. Raíz de f(t) = 100e^(-0.4t) - 10');
    legend('f(t)', 'y = 0', 'Raíz por bisección', 'Raíz por Newton', ...
           'Location', 'northeast');
    hold off;
end

