program Lab3;

uses
  Crt;

var
  a, b, area, error: double;
  n: integer;
  limits_set, area_calculated: boolean;
  menu_pos: integer;
  ch: char;

const
  ROOT = -1.2569819;  


function f(x: double): double;
begin
  f := 2 * x * x * x + 4 * x + 9;
end;

// Процедура для вывода меню с выделением текущего пункта
procedure PrintMenu(selected: integer);
begin
  ClrScr;
  writeln('                                         ');
  writeln('    ВЫЧИСЛЕНИЕ ПЛОЩАДИ ПОД КРИВОЙ');
  writeln('                                         ');
  
  // Пункт 1
  if selected = 1 then
    writeln('  -> 1. ВВЕСТИ ПРЕДЕЛЫ ИНТЕГРИРОВАНИЯ')
  else
    writeln('     1. Ввести пределы интегрирования');
    
  // Пункт 2
  if selected = 2 then
  begin
    if limits_set then
      writeln('  -> 2. ВЫЧИСЛИТЬ ПЛОЩАДЬ')
    else
      writeln('  -> 2. ВЫЧИСЛИТЬ ПЛОЩАДЬ [пределы не заданы]');
  end
  else
  begin
    if limits_set then
      writeln('     2. Вычислить площадь')
    else
      writeln('     2. Вычислить площадь [пределы не заданы]');
  end;
  
  // Пункт 3
  if selected = 3 then
  begin
    if not limits_set then
      writeln('  -> 3. ОЦЕНИТЬ ПОГРЕШНОСТЬ [пределы не заданы]')
    else if not area_calculated then
      writeln('  -> 3. ОЦЕНИТЬ ПОГРЕШНОСТЬ [площадь не вычислена]')
    else
      writeln('  -> 3. ОЦЕНИТЬ ПОГРЕШНОСТЬ');
  end
  else
  begin
    if not limits_set then
      writeln('     3. Оценить погрешность [пределы не заданы]')
    else if not area_calculated then
      writeln('     3. Оценить погрешность [площадь не вычислена]')
    else
      writeln('     3. Оценить погрешность');
  end;
  
  // Пункт 4
  if selected = 4 then
    writeln('  -> 4. ВЫХОД')
  else
    writeln('     4. Выход');
    
  writeln('=========================================');
  writeln('Управление: W/S - вверх/вниз, Enter - выбор');
  writeln('=========================================');
  
 
end;

// Функция вычисления интеграла методом средних прямоугольников
function CalculateIntegral(a, b: double; n: integer): double;
var
  h, sum, x_mid: double;
  i: integer;
begin
  if a >= b then
  begin
    CalculateIntegral := 0;
    exit;
  end;
  
  h := (b - a) / n;
  sum := 0.0;
  
  for i := 0 to n - 1 do
  begin
    x_mid := a + h * (i + 0.5);
    sum := sum + f(x_mid);
  end;
  
  CalculateIntegral := sum * h;
end;

// Функция оценки погрешности 
function EstimateError(a, b: double; n: integer): double;
var
  integral_n, integral_2n: double;
begin
  if a >= b then
  begin
    EstimateError := 0;
    exit;
  end;
  
  integral_n := CalculateIntegral(a, b, n);
  integral_2n := CalculateIntegral(a, b, 2 * n);
  

  EstimateError := abs(integral_2n - integral_n) / 3;
end;

// Процедура для ввода пределов интегрирования
procedure InputLimits;
var
  input_n_str: string;
  input_n, code: integer;
  valid_input: boolean;
  original_a, original_b: double;
begin
  ClrScr;
  writeln('=========================================');
  writeln('          ВВОД ПРЕДЕЛОВ ИНТЕГРИРОВАНИЯ');
  writeln('=========================================');
  writeln('Функция: f(x) = 2*x^3 + 4*x + 9');
  writeln('Корень функции (f(x) = 0): x ≈ ', ROOT:0:7);
  writeln('Примечание: интегрируем только где f(x) > 0 (x > ', ROOT:0:7, ')');
  writeln('=========================================');
  
  // Ввод нижнего предела
  writeln('Введите нижний предел интегрирования (a):');
  write('a = ');
  readln(original_a);
  a := original_a;
  
  // Корректируем нижний предел, если он меньше корня
  if a < ROOT then
  begin
    writeln('  Примечание: f(', a:0:4, ') < 0');
    writeln('  Нижний предел установлен в корень функции: a = ', ROOT:0:7);
    a := ROOT;
  end;
  
  // Ввод верхнего предела с проверкой
  repeat
    writeln;
    writeln('Введите верхний предел интегрирования (b):');
    writeln('(b должен быть больше a)');
    write('b = ');
    readln(original_b);
    b := original_b;
    
    // Корректируем верхний предел, если он меньше корня
    if b < ROOT then
    begin
      writeln('  Примечание: f(', b:0:4, ') < 0');
      writeln('  Верхний предел установлен в корень функции: b = ', ROOT:0:7);
      b := ROOT;
    end;
    
    if b <= a then
    begin
      writeln('ОШИБКА: b должен быть больше a!');
      writeln('a = ', a:0:4, ', b = ', b:0:4);
      writeln('Попробуйте еще раз.');
    end;
  until b > a;
  
  // Ввод количества разбиений
  writeln;
  writeln('Введите количество разбиений (n):');
  writeln('(по умолчанию 1000)');
  write('n = ');
  readln(input_n_str);
  
  if length(input_n_str) > 0 then
  begin
    val(input_n_str, input_n, code);
    valid_input := (code = 0) and (input_n > 0);
    
    if valid_input then
    begin
      n := input_n;
      writeln('Установлено n = ', n);
    end
    else
    begin
      writeln('Некорректный ввод! Используется n = ', n);
    end;
  end
  else
  begin
    writeln('Используется n = ', n);
  end;
  
  limits_set := true;
  area_calculated := false;
  
  writeln;
  writeln('=========================================');
  writeln('Пределы интегрирования:');
  writeln('  a = ', a:0:7);
  writeln('  b = ', b:0:7);

  
  if (original_a < ROOT) or (original_b < ROOT) then
  begin
    writeln('-----------------------------------------');
    writeln('Важно: площадь вычисляется только там,');
    writeln('где функция положительна (f(x) > 0)');
  end;
  
  writeln('=========================================');
  writeln('Нажмите любую клавишу для возврата в меню...');
  ch := ReadKey;
end;

// Процедура вычисления площади
procedure CalculateArea;
begin
  ClrScr;
  writeln('=========================================');
  writeln('          ВЫЧИСЛЕНИЕ ПЛОЩАДИ');
  writeln('=========================================');
  writeln('Функция: f(x) = 2*x^3 + 4*x + 9');
  writeln('=========================================');
  
  writeln('Параметры вычисления:');
  writeln('  Нижний предел (a): ', a:0:7);
  writeln('  Верхний предел (b): ', b:0:7);
  writeln('  Количество разбиений (n): ', n);
  writeln('  Шаг (h): ', (b - a)/n:0:6);
  writeln('-----------------------------------------');
  
  if a = b then
  begin
    writeln('Внимание: пределы интегрирования равны!');
    writeln('Площадь равна 0.');
    area := 0;
  end
  else
  begin
    
    area := CalculateIntegral(a, b, n);
  end;
  
  area_calculated := true;
  
  writeln('-----------------------------------------');
  writeln('РЕЗУЛЬТАТ:');
  writeln('  Площадь под кривой: ', area:0:8);
  writeln('=========================================');
  
  writeln;
  writeln('Нажмите любую клавишу для возврата в меню...');
  ch := ReadKey;
end;

// Процедура оценки погрешности
procedure EstimateErrorProc;
var
  relative_error: double;
begin
  ClrScr;
  writeln('=========================================');
  writeln('          ОЦЕНКА ПОГРЕШНОСТИ');
  writeln('=========================================');
  writeln('Функция: f(x) = 2*x^3 + 4*x + 9');
  writeln('=========================================');
  
  writeln('Вычисленная площадь: ', area:0:8);
  writeln('-----------------------------------------');
  
  if a = b then
  begin
    writeln('Пределы интегрирования равны: a = b = ', a:0:7);
    writeln('Погрешность равна 0.');
    error := 0;
  end
  else
  begin
    error := EstimateError(a, b, n);
  end;
  
  writeln('-----------------------------------------');
  writeln('РЕЗУЛЬТАТ ОЦЕНКИ:');
  writeln('  Абсолютная погрешность: ±', error:0:8);
  
  if (area <> 0) and (error <> 0) then
  begin
    relative_error := (error / abs(area)) * 100;
    writeln('  Относительная погрешность: ', relative_error:0:4, '%');
  end;

  
  writeln;
  writeln('Нажмите любую клавишу для возврата в меню...');
  ch := ReadKey;
end;


// Основная программа
begin
  // Инициализация переменных
  a := 0.0;
  b := 0.0;
  area := 0.0;
  error := 0.0;
  n := 1000;
  limits_set := false;
  area_calculated := false;
  menu_pos := 1;
  
  repeat
    PrintMenu(menu_pos);
    
    ch := ReadKey;
    ch := UpCase(ch); // Преобразуем в верхний регистр для удобства
    
    case ch of
      'W': // Клавиша W - вверх
        begin
          menu_pos := menu_pos - 1;
          if menu_pos < 1 then menu_pos := 4;
        end;
        
      'S': // Клавиша S - вниз
        begin
          menu_pos := menu_pos + 1;
          if menu_pos > 4 then menu_pos := 1;
        end;
        
      #13: // Enter - подтверждение выбора
        case menu_pos of
          1: // Ввод пределов интегрирования
            InputLimits;
            
          2: // Вычисление площади
            begin
              if limits_set then
                CalculateArea
              else
              begin
                ClrScr;
                writeln('=========================================');
                writeln('               ОШИБКА');
                writeln('=========================================');
                writeln('Нельзя вычислить площадь!');
                writeln('Сначала установите пределы интегрирования.');
                writeln('=========================================');
                writeln;
                writeln('Нажмите любую клавишу для продолжения...');
                ch := ReadKey;
              end;
            end;
            
          3: // Оценка погрешности
            begin
              if not limits_set then
              begin
                ClrScr;
                writeln('=========================================');
                writeln('               ОШИБКА');
                writeln('=========================================');
                writeln('Нельзя оценить погрешность!');
                writeln('Сначала установите пределы интегрирования.');
                writeln('=========================================');
                writeln;
                writeln('Нажмите любую клавишу для продолжения...');
                ch := ReadKey;
              end
              else if not area_calculated then
              begin
                ClrScr;
                writeln('=========================================');
                writeln('               ОШИБКА');
                writeln('=========================================');
                writeln('Нельзя оценить погрешность!');
                writeln('Сначала вычислите площадь.');
                writeln('=========================================');
                writeln;
                writeln('Нажмите любую клавишу для продолжения...');
                ch := ReadKey;
              end
              else
                EstimateErrorProc;
            end;
            
          4: // Выход
            begin
              ClrScr;
              writeln('=========================================');
              writeln('         ЗАВЕРШЕНИЕ РАБОТЫ');
              writeln('=========================================');
              writeln('Спасибо за использование программы!');
              writeln;
              
              break;
            end;
        end;
        
      #27: // Escape - альтернативный выход
        begin
          ClrScr;
          writeln('Выход из программы...');
          break;
        end;
    end;
    
  until false;
end.