%% =========================================================
% PUNTO 1 - Aproximación por Series de Taylor
% Modelo: Disminución de contaminante en tanque de agua
% Función: C(t) = C0 * exp(-k t)
% Análisis Numérico - Universidad del Quindío - 2026-I
%% =========================================================
function taylor_contaminante()
    clc;
    close all;
    % Parámetros del modelo (ajustables)
    C0 = 100;      % Concentración inicial (mg/L)
    k  = 0.4;      % Constante de depuración (1/hora)

    % Dominio temporal
    t = linspace(0, 5, 500);   % 500 puntos en [0, 5] horas
    C_exacta = C0 * exp(-k * t);

    % Grados de truncamiento a evaluar
    N_vals = [1, 2, 4, 6, 8];

    %% Gráfica de aproximaciones
    figure('Color', 'w');
    hold on; grid on;
    plot(t, C_exacta, 'k-', 'LineWidth', 2.5, 'DisplayName', 'C(t) exacta');
    for N = N_vals
        Pn = zeros(size(t));
        for n = 0:N
            % Serie de Maclaurin de e^(-k t) multiplicada por C0
            Pn = Pn + C0 * ((-k)^n * t.^n) / factorial(n);
        end
        plot(t, Pn, 'LineWidth', 1.5, 'DisplayName', ['N = ', num2str(N)]);
    end
    hold off;
    xlabel('Tiempo t (h)');
    ylabel('Concentración C(t) (mg/L)');
    title('Figura 1. Aproximación de C(t) = C_0 e^{-k t} por Serie de Taylor');
    legend('Location', 'northeast');
    xlim([0, 5]);
    ylim([-5, C0*1.1]);

    %% Tabla de errores absolutos en puntos específicos
    t_eval = [0.5, 1, 2, 3, 4, 5]; % horas
    fprintf('\n--- Error absoluto |C_{exacta} - P_N(t)| ---\n');
    fprintf('%-6s', 'N');
    for te = t_eval
        fprintf(' t=%-5.1f', te);
    end
    fprintf('\n');
    for N = N_vals
        fprintf('%-6d', N);
        for te = t_eval
            Pn_pt = sum(C0 * ((-k).^(0:N) .* te.^(0:N)) ./ factorial(0:N));
            err = abs(C0 * exp(-k * te) - Pn_pt);
            fprintf(' %-9.6f', err);
        end
        fprintf('\n');
    end

    %% Gráfica de error absoluto (escala semilog)
    figure('Color', 'w');
    hold on; grid on;
    for N = N_vals
        Pn = zeros(size(t));
        for n = 0:N
            Pn = Pn + C0 * ((-k)^n * t.^n) / factorial(n);
        end
        err_abs = abs(C_exacta - Pn);
        semilogy(t, err_abs + 1e-15, 'LineWidth', 1.5, ...
                 'DisplayName', ['N = ', num2str(N)]);
    end
    hold off;
    xlabel('Tiempo t (h)');
    ylabel('|Error absoluto| (mg/L)');
    title('Figura 2. Error de truncamiento - Serie de Taylor de C(t)');
    legend('Location', 'northwest');
    xlim([0, 5]);
end
