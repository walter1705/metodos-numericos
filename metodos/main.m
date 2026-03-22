% Script principal - Ejecuta todos los métodos numéricos
% Proyecto Final - Análisis Numérico

function main()
    clc;
    clear;

    % Asegurar acceso a funciones organizadas en src/
    proyecto = fileparts(mfilename('fullpath'));
    addpath(genpath(fullfile(proyecto, 'src')));

    fprintf('========================================\n');
    fprintf('  PROYECTO FINAL - ANÁLISIS NUMÉRICO\n');
    fprintf('========================================\n\n');

    fprintf('Seleccione el método a ejecutar:\n');
    fprintf('1. Serie de Taylor\n');
    fprintf('2. Método de Bisección\n');
    fprintf('3. Método de Newton-Raphson\n');
    fprintf('4. Comparación de métodos de raíces\n');
    fprintf('5. Ejecutar todos\n');
    fprintf('6. Abrir GUI (ingreso de datos)\n');
    fprintf('7. Taylor: contaminante (demo)\n');
    fprintf('0. Salir\n\n');

    opcion = input('Opción: ');

    switch opcion
        case 1
            fprintf('\n--- SERIE DE TAYLOR ---\n\n');
            taylor();

        case 2
            fprintf('\n--- MÉTODO DE BISECCIÓN ---\n\n');
            biseccion();

        case 3
            fprintf('\n--- MÉTODO DE NEWTON-RAPHSON ---\n\n');
            newton_raphson();

        case 4
            fprintf('\n--- COMPARACIÓN DE MÉTODOS ---\n\n');
            comparacion_raices();

        case 5
            fprintf('\n--- EJECUTANDO TODOS LOS MÉTODOS ---\n\n');

            fprintf('\n>>> 1. Serie de Taylor <<<\n');
            pause(1);
            taylor();

            fprintf('\n\nPresione Enter para continuar...\n');
            pause;

            fprintf('\n>>> 2. Método de Bisección <<<\n');
            biseccion();

            fprintf('\n\nPresione Enter para continuar...\n');
            pause;

            fprintf('\n>>> 3. Método de Newton-Raphson <<<\n');
            newton_raphson();

            fprintf('\n\nPresione Enter para continuar...\n');
            pause;

            fprintf('\n>>> 4. Comparación de métodos <<<\n');
            comparacion_raices();

        case 6
            fprintf('\n--- GUI DE MÉTODOS ---\n\n');
            gui_metodos();

        case 7
            fprintf('\n--- TAYLOR (DECAIMIENTO DE CONTAMINANTE) ---\n\n');
            taylor_contaminante();

        case 0
            fprintf('\nSaliendo...\n');
            return;

        otherwise
            fprintf('\nOpción no válida\n');
    end

    fprintf('\n\nEjecución completada.\n');
end
