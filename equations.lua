


local mathplus = require("modules.mathplus")
local op = require("modules.op")
local mat = require("modules.matrix")
app = true      -- Работает ли приложение или пора выходить
do_color = true  -- включены ли цвета

function f_exit()
    app = false
end

function f_do_color()
    if do_color then
        do_color = false
        print('Цвета выключены')
    else
        do_color = true
        print('Цвета включены')
    end
end


-- Выводит справку
function f_support()
    for cmd, func in pairs(commands) do
        print(cmd, func[2])
    end
end


-- Вводим тип уравнения
function f_equations()
    io.write("Напиши степень уравнения(1, 2)")
    local degree = tonumber(io.read())
    if degree == 1 then
        mathplus.f_equations_1()
    elseif degree  == 2 then
        mathplus.f_equations_2()
    else print('не верные данные')
    end
end


commands = { 
    exit = {f_exit, 'Выход'},
    help = {f_support, 'Справка'},
    equ = {f_equations, 'Решение уравнений 1й и 2й степени'},
    color = {f_do_color, 'Включение/отключение цветов'}
}

while app do
    io.write("Напиши то, что ты хочешь: ")
    local a = io.read()
    local cmd = commands[a]
    if cmd then
        cmd[1]()
    else
        print("Неизвестная команда, попробуй 'help'")
    end
end

op.print_color("Выход", 'red')