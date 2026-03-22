function gui_metodos()
% GUI para ingresar parámetros y ejecutar métodos numéricos básicos.

    fig = uifigure('Name', 'Métodos numéricos', 'Position', [100 100 680 520]);
    tg = uitabgroup(fig, 'Position', [10 10 660 500]);

    crearTabTaylor(tg);
    crearTabBiseccion(tg);
    crearTabNewton(tg);
end

function crearTabTaylor(tg)
    tab = uitab(tg, 'Title', 'Taylor');
    uilabel(tab, 'Text', 'Valor de x', 'Position', [20 430 120 22]);
    xField = uieditfield(tab, 'numeric', 'Value', 1, 'Position', [150 430 120 22]);

    uilabel(tab, 'Text', 'Términos (n)', 'Position', [20 390 120 22]);
    nField = uieditfield(tab, 'numeric', 'Value', 10, 'Limits', [1 Inf], 'RoundFractionalValues', true, 'Position', [150 390 120 22]);

    btn = uibutton(tab, 'Text', 'Calcular', 'Position', [300 410 120 30], ...
        'ButtonPushedFcn', @(~,~) ejecutarTaylor(xField, nField, tableTaylor, resumenLabel));

    resumenLabel = uitextarea(tab, 'Editable', 'off', 'Position', [20 330 630 50], ...
        'Value', 'Ingrese los parámetros y presione Calcular.');

    tableTaylor = uitable(tab, 'Position', [20 20 630 300], ...
        'ColumnName', {'n', 'Aprox', 'Error Abs', 'Error Rel (%)'});
end

function ejecutarTaylor(xField, nField, tableTaylor, resumenLabel)
    try
        x = xField.Value;
        n = round(max(1, nField.Value));
        [aprox, resultados, valor_real] = taylor(x, n, false);
        tableTaylor.Data = resultados;
        resumenLabel.Value = {sprintf('Aprox final: %.8f | Valor real: %.8f | Error abs: %.3e', ...
            aprox, valor_real, abs(valor_real - aprox))};
    catch ME
        resumenLabel.Value = {['Error: ', ME.message]};
    end
end

function crearTabBiseccion(tg)
    tab = uitab(tg, 'Title', 'Bisección');

    uilabel(tab, 'Text', 'f(x) =', 'Position', [20 430 60 22]);
    fxField = uieditfield(tab, 'text', 'Value', 'x.^2 - 4', 'Position', [80 430 200 22]);

    uilabel(tab, 'Text', 'a', 'Position', [300 430 20 22]);
    aField = uieditfield(tab, 'numeric', 'Value', 0, 'Position', [320 430 80 22]);

    uilabel(tab, 'Text', 'b', 'Position', [420 430 20 22]);
    bField = uieditfield(tab, 'numeric', 'Value', 3, 'Position', [440 430 80 22]);

    uilabel(tab, 'Text', 'Tol', 'Position', [540 430 30 22]);
    tolField = uieditfield(tab, 'numeric', 'Value', 1e-6, 'Limits', [eps Inf], 'Position', [570 430 80 22]);

    uilabel(tab, 'Text', 'Iter máx', 'Position', [20 390 70 22]);
    iterField = uieditfield(tab, 'numeric', 'Value', 50, 'Limits', [1 Inf], 'RoundFractionalValues', true, 'Position', [100 390 80 22]);

    resumenLabel = uitextarea(tab, 'Editable', 'off', 'Position', [20 330 630 50], ...
        'Value', 'Ingrese los parámetros y presione Calcular.');

    tableBis = uitable(tab, 'Position', [20 20 630 300], ...
        'ColumnName', {'a', 'b', 'c', 'f(c)', 'Error'});

    btn = uibutton(tab, 'Text', 'Calcular', 'Position', [210 390 120 30], ...
        'ButtonPushedFcn', @(~,~) ejecutarBiseccion(fxField, aField, bField, tolField, iterField, tableBis, resumenLabel));
end

function ejecutarBiseccion(fxField, aField, bField, tolField, iterField, tableBis, resumenLabel)
    try
        fxExpr = fxField.Value;
        f = str2func(['@(x)', fxExpr]);
        a = aField.Value; b = bField.Value;
        tol = tolField.Value; max_iter = round(max(1, iterField.Value));
        [c, iter, historial] = biseccion(f, a, b, tol, max_iter, false);
        tableBis.Data = historial;
        resumenLabel.Value = {sprintf('Raíz: %.8f | f(raíz): %.3e | Iteraciones: %d', c, f(c), iter)};
    catch ME
        resumenLabel.Value = {['Error: ', ME.message]};
    end
end

function crearTabNewton(tg)
    tab = uitab(tg, 'Title', 'Newton-Raphson');

    uilabel(tab, 'Text', 'f(x) =', 'Position', [20 430 60 22]);
    fxField = uieditfield(tab, 'text', 'Value', 'x.^2 - 4', 'Position', [80 430 200 22]);

    uilabel(tab, 'Text', 'f''(x) =', 'Position', [300 430 60 22]);
    dfxField = uieditfield(tab, 'text', 'Value', '2*x', 'Position', [360 430 200 22]);

    uilabel(tab, 'Text', 'x0', 'Position', [20 390 30 22]);
    x0Field = uieditfield(tab, 'numeric', 'Value', 3, 'Position', [60 390 80 22]);

    uilabel(tab, 'Text', 'Tol', 'Position', [160 390 30 22]);
    tolField = uieditfield(tab, 'numeric', 'Value', 1e-6, 'Limits', [eps Inf], 'Position', [190 390 80 22]);

    uilabel(tab, 'Text', 'Iter máx', 'Position', [290 390 70 22]);
    iterField = uieditfield(tab, 'numeric', 'Value', 50, 'Limits', [1 Inf], 'RoundFractionalValues', true, 'Position', [360 390 80 22]);

    resumenLabel = uitextarea(tab, 'Editable', 'off', 'Position', [20 330 630 50], ...
        'Value', 'Ingrese los parámetros y presione Calcular.');

    tableNr = uitable(tab, 'Position', [20 20 630 300], ...
        'ColumnName', {'x', 'f(x)'});

    btn = uibutton(tab, 'Text', 'Calcular', 'Position', [470 390 120 30], ...
        'ButtonPushedFcn', @(~,~) ejecutarNewton(fxField, dfxField, x0Field, tolField, iterField, tableNr, resumenLabel));
end

function ejecutarNewton(fxField, dfxField, x0Field, tolField, iterField, tableNr, resumenLabel)
    try
        f = str2func(['@(x)', fxField.Value]);
        df = str2func(['@(x)', dfxField.Value]);
        x0 = x0Field.Value;
        tol = tolField.Value;
        max_iter = round(max(1, iterField.Value));
        [raiz, iter, historial] = newton_raphson(f, df, x0, tol, max_iter, false);
        tableNr.Data = historial;
        resumenLabel.Value = {sprintf('Raíz: %.8f | f(raíz): %.3e | Iteraciones: %d', raiz, f(raiz), iter)};
    catch ME
        resumenLabel.Value = {['Error: ', ME.message]};
    end
end
