

local op = {}

--Перекрашивает текст для терминала
function op.print_color(text, color_fg)
    --...мы может ввести несколько текстов()
    local colors_fg = { --текст текста
        red={'31'},
        green={'32'},
        yellow={'33'},
        blue={'34'},
        purple={'35'},
        cyan={'36'},
        white={'37'},
    }
    if not do_color then print(text)
    elseif op.f_in_dict(color_fg, colors_fg) then
        print('\27['..colors_fg[color_fg][1]..'m'..text..'\27[0m')
    else
        error('Такого цвета не существует')
    end
end



-- Определяет есть ли элемент в массиве
function op.f_in(obj, list)
    for _, el in pairs(list) do 
        if el == obj then
            return true
        end
    end
    return false
end

-- есть ли такой ключ
function op.f_in_dict(obj, dict)
    return dict[obj] ~= nil
end


return op
