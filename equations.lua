
app = true

function f_exit()
    app = false
end

-- Определяет есть ли элемент в массиве
function f_in(obj, list)
    for _, el in pairs(list) do 
        if el == obj then
            return true
        end
    end
    return false
end

-- Делится или нет
function f_share(a, b)
    if  a % b == 0 then
        return true
    end
    return false
end

-- Есть ли целый корень
function f_squareRoot(n)
    local sqrt = math.sqrt(n)
    return sqrt == math.floor(sqrt) and n % sqrt == 0
end

-- Выводит справку
function f_support()
    for cmd, func in pairs(commands) do
        print(cmd)
    end
end

--Делим до конца дробь a/b
function f_share_end(a, b)
    local protection = 0    
    if a == 0 or b == 0 then
        error('Обнаружен ноль при входе')
    end
    --! НЕ РАБОТАЕТ С ДРОБЯМИ
    -- алгоритм Евклида
    local x, y = math.abs(a), math.abs(b)
    while y ~= 0 do
        x, y = y, x % y
    end

    return {a / x, b / x}
end


--Красиво делит a на b, если деление не целое, то выводит в виде (a/b)/1, передаёт строку
function f_division_we_need(a, b)
    if f_share(a, b) then
        return a/b
    else
        local k =  f_share_end(a, b)
        return k[1]..'/'..k[2]
    end
end

function sign(x)
    if x < 0 then
        return '- ' ..math.abs(x)
    end
    return '+ ' ..x
end

--Красивое написание уравнений
function f_beautiful_spelling(...)
    local list = {...}
    local len = #list
    local equ = '' -- собственно наше уравнение
    local c = 0
    for k=2,len do -- ставим знаки
        list[k] = sign(list[k])
    end
    for k=1, len-2 do --расставляем x со 2-й степени
        local c = list[k]
        if c == 1 then
            list[k] = 'x^'..len - k 
        elseif c == -1 then list[k] = '- x^'..len - k 
        elseif c == 0 then list[k] = '0'
        else
            list[k] = c..'x^'..len-k
        end
    end

    c = list[len-1] --Работаем с 1й степенью
    if c == 1 then
        c = 'x'
    elseif c == -1 then c = '- x'
    elseif c == 0 then c = '0'
    else
        c = c..'x'
    end
    list[len-1] = c

    for _, obj in ipairs(list) do -- Полируем
        if obj ~= '0' then
            equ = equ.. ' ' ..obj
        end
    end
    -- Обрезаем первый символ, т.к. это простой пробел из цикла
    return string.sub(equ.. ' = 0', 2)
end

--Уравнение 1-й степени
function f_equations_1()
    print('Вводите уравнение типа ax + b = 0')
    io.write('Введите к-т a:')
    local a = tonumber(io.read())
    if a == 0 then 
        print('0 не может быть к-м a')
        return
    end
    io.write('Введите к-т b:')
    local b = tonumber(io.read()) 
    print('Уравнение: ' ..f_beautiful_spelling(a, b))
    b = b * (-1)
    if f_share(b, a) then
        print('x = '..b/a)
    else  -- Красиво выводим
        local answer = f_share_end(b, a)
        print('x = '..answer[1]..'/'..answer[2])
    end
end

--Уравнение 2-й степени
function f_equations_2()
    print('Дроби могут быть просчитаны с ошибкой, программа не может гарантировать точность с любыми дробными к-ми')
    print('Вводите уравнение типа ax^2 + bx + c = 0')
    io.write('Введите к-т a:')
    local a = tonumber(io.read())
    io.write('Введите к-т b:')
    local b = tonumber(io.read())
    io.write('Введите к-т c:')
    local c = tonumber(io.read())
    print('Уравнение: ' ..f_beautiful_spelling(a, b, c))
    
    local discriminant = b^2-4*a*c

    if discriminant < 0 then
        print('Корней нет')
    elseif discriminant == 0 then
        print('x_1 = x_2 = '.. f_division_we_need(-b, (2*a)))
    elseif f_squareRoot(discriminant) then
        local sqrt_disc = math.sqrt(discriminant)
        print('x_1 =',  f_division_we_need((-b - sqrt_disc), 2*a))
        print('x_2 =',  f_division_we_need((-b + sqrt_disc), 2*a))
    else
        print('x_1 = ('..-b..' - sqrt('..discriminant..'))/'..2*a)
        print('x_2 = ('..-b..' + sqrt('..discriminant..'))/'..2*a)
    end
end

-- Вводим тип уравнения
function f_equations()
    io.write("Напиши степень уравнения(1, 2)")
    local degree = tonumber(io.read())
    if degree == 1 then
        f_equations_1()
    elseif degree  == 2 then
        f_equations_2()
    else print('не верные данные')
    end
end

commands = { exit = f_exit, help = f_support, equ=f_equations }

while app do
    io.write("Напиши то, что ты хочешь: ")
    local a = io.read()
    local cmd = commands[a]
    if cmd then
        cmd()
    else
        print("Неизвестная команда, попробуй 'help'")
    end
end

print("Выход")