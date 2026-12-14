
local op = require("modules.op")
local mathplus = {}

--Делим до конца дробь a/b
function mathplus.reduce_fraction(a, b)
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

-- Делится или нет
function mathplus.is_divisible(a, b)
    if  a % b == 0 then
        return true
    end
    return false
end

-- Есть ли целый корень
function mathplus.f_squareRoot(n)
    local sqrt = math.sqrt(n)
    return sqrt == math.floor(sqrt) and n % sqrt == 0
end

--Красиво делит a на b, если деление не целое, то выводит в виде (a/b)/1, передаёт строку
function mathplus.f_division_we_need(a, b)
    if mathplus.is_divisible(a, b) then
        return a/b
    else
        local k =  mathplus.reduce_fraction(a, b)
        return k[1]..'/'..k[2]
    end
end

-- ставит знак перед числом, возвращает строку
function mathplus.sign(x)
    if x < 0 then
        return '- ' ..math.abs(x)
    end
    return '+ ' ..x
end

--Красивое написание уравнений
function mathplus.f_beautiful_spelling(...)
    local list = {...}
    local len = #list
    local equ = '' -- собственно наше уравнение
    local c = 0
    for k=2,len do -- ставим знаки
        list[k] = mathplus.sign(list[k])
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
function mathplus.f_equations_1()
    print('Вводите уравнение типа ax + b = 0')
    io.write('Введите к-т a:')
    local a = tonumber(io.read())
    if a == 0 then 
        print('0 не может быть к-м a')
        return
    end
    io.write('Введите к-т b:')
    local b = tonumber(io.read()) 
    op.print_color('Уравнение: ' ..mathplus.f_beautiful_spelling(a, b), 'blue')
    b = b * (-1)
    if mathplus.is_divisible(b, a) then
        print('x = '..b/a)
    else  -- Красиво выводим
        local answer = mathplus.reduce_fraction(b, a)
        op.print_color('x = '..answer[1]..'/'..answer[2], 'purple')
    end
end

--Уравнение 2-й степени
function mathplus.f_equations_2()
    print('Дроби могут быть просчитаны с ошибкой, программа не может гарантировать точность с любыми дробными к-ми')
    print('Вводите уравнение типа ax^2 + bx + c = 0')
    io.write('Введите к-т a:')
    local a = tonumber(io.read())
    io.write('Введите к-т b:')
    local b = tonumber(io.read())
    io.write('Введите к-т c:')
    local c = tonumber(io.read())
    op.print_color('Уравнение: ' ..mathplus.f_beautiful_spelling(a, b, c), 'blue')
    
    local discriminant = b^2-4*a*c

    if discriminant < 0 then
        op.print_color('Корней нет', 'purple')
    elseif discriminant == 0 then
        op.print_color('x_1 = x_2 = '.. mathplus.f_division_we_need(-b, (2*a)), 'purple')
    elseif mathplus.f_squareRoot(discriminant) then
        local sqrt_disc = math.sqrt(discriminant)
        op.print_color('x_1 =',  mathplus.f_division_we_need((-b - sqrt_disc), 2*a), 'purple')
        op.print_color('x_2 =',  mathplus.f_division_we_need((-b + sqrt_disc), 2*a), 'purple')
    else
        op.print_color('x_1 = ('..-b..' - sqrt('..discriminant..'))/'..2*a, 'purple')
        op.print_color('x_2 = ('..-b..' + sqrt('..discriminant..'))/'..2*a, 'purple')
    end
end

function mathplus.f_matrix() -- решение СЛАУ

end


return mathplus
