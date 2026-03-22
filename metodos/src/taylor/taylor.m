% Aproximación por Series de Taylor
% Aproxima e^x usando series de Taylor en x=0
% Firma flexible para usar en consola y GUI:
% [aprox, resultados, valor_real] = taylor(x, n_max, mostrar)

function [aprox, resultados, valor_real] = taylor(x, n_max, mostrar)
    if nargin < 1 || isempty(x), x = 1; end
    if nargin < 2 || isempty(n_max), n_max = 10; end
    if nargin < 3 || isempty(mostrar), mostrar = true; end

    if n_max <= 0 || floor(n_max) ~= n_max
        error('n_max debe ser un entero positivo');
    end

    % Valor real de e^x
    valor_real = exp(x);

    % Calcular aproximación de Taylor
    aprox = 0;
    resultados = zeros(n_max, 4);

    if mostrar
        fprintf('Aproximación de e^%.2f usando Series de Taylor\n\n', x);
        fprintf('n\tAproximación\tError Abs\tError Rel (%%)\n');
        fprintf('------------------------------------------------\n');
    end

    for n = 0:n_max-1
        % Término de Taylor: x^n / n!
        termino = x^n / factorial(n);
        aprox = aprox + termino;

        % Calcular errores
        error_abs = abs(valor_real - aprox);
        error_rel = (error_abs / valor_real) * 100;

        % Guardar resultados
        resultados(n+1, :) = [n, aprox, error_abs, error_rel];

        if mostrar
            fprintf('%d\t%.8f\t%.8f\t%.6f\n', n, aprox, error_abs, error_rel);
        end
    end

    if mostrar
        fprintf('\nValor real de e^%.2f = %.8f\n', x, valor_real);

        % Graficar convergencia
        figure;
        subplot(2,1,1);
        plot(0:n_max-1, resultados(:,2), 'b-o', 'LineWidth', 2);
        hold on;
        yline(valor_real, 'r--', 'LineWidth', 2);
        xlabel('Número de términos');
        ylabel('Aproximación');
        title(['Convergencia de Serie de Taylor para e^', num2str(x)]);
        legend('Aproximación', 'Valor real');
        grid on;

        subplot(2,1,2);
        semilogy(0:n_max-1, resultados(:,4), 'r-s', 'LineWidth', 2);
        xlabel('Número de términos');
        ylabel('Error Relativo (%)');
        title('Error Relativo vs Número de Términos');
        grid on;
    end
end
