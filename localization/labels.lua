local ru=require("localization.ru")
local extra={
 ["Unofficial PC port of Diamond Rush"]="Неофициальный порт Diamond Rush для ПК",
 ["Based on the original Java mobile game."]="В основе порта лежит Java-версия для телефонов.",
 ["Free to play. Not for sale."]="Игра бесплатна и не предназначена для продажи.",
 ["Engine"]="Движок",["Language used"]="Язык",
 ["We recommend downloading the game"]="Рекомендуем скачивать игру",
 ["and its source code from GitHub."]="и исходный код порта с GitHub.",
 ["Open GitHub"]="Открыть GitHub",
 ["Could not open the browser."]="Не удалось открыть браузер.",
 ["Restart stage?"]="Начать уровень заново?",["Return to map?"]="Вернуться к карте?",
 ["Return to main menu?"]="В главное меню?",
 ["Move"]="Движение",["Controls"]="Управление",["Rebind keys"]="Назначить клавиши",
 ["Mouse"]="Мышь",["LMB select / RMB back"]="ЛКМ выбор / ПКМ назад",
 ["Music"]="Музыка",["Sound effects"]="Звуки",["Language"]="Язык",["Display"]="Режим экрана",
 ["Resolution"]="Разрешение",["Enemy range"]="Дистанция врагов",["Fullscreen"]="Полный экран",
 ["Windowed"]="В окне",["English"]="Английский",["Settings"]="Настройки",["Saved"]="Сохранено",
 ["Save failed"]="Ошибка записи",["Enemy simulation in tiles"]="Радиус симуляции врагов в клетках",
 ["Move or use arrow keys"]="Движение или стрелки",["Use weapon or interact"]="Оружие или действие",
 ["Reset room at checkpoint"]="Сброс комнаты на круге",["Reset and lose a life"]="Сброс с потерей жизни",
 ["Pause or skip scene"]="Пауза или пропуск сцены",["Indicators"]="Индикаторы",
 ["Lives"]="Жизни",["Play"]="Играть",["Select"]="Выбрать",["Select a stage"]="Выбрать уровень",
 ["Enter the store"]="Войти в магазин",["You have unlocked a secret path!"]="Открыт секретный путь!",
 ["WASD or arrow keys"]="WASD или стрелки",["X or R to reset"]="X или R для возврата",
 ["E on a magic circle"]="E на магическом круге",["ESC on the map"]="Esc на карте",
 ["You unleashed the secret of the"]="Тайна печати раскрыта!",
 ["Seal! Diamonds are everywhere"]="Алмазы теперь повсюду...",
 ["now... But the adventure is never"]="Но приключения не кончаются!",
 ["over! To be continued..."]="Продолжение следует...",
 ["Use arrow keys to navigate"]="Выбор стрелками",["Language viewer"]="Просмотр текста",
 ["Pass levels"]="Пропуск уровней",["Magic padlock unlocked!"]="Замок открыт!",["Exit open!"]="Выход открыт!",
 ["Click or use arrows"]="Выбор мышью или стрелками",["Drag to adjust"]="Перетащите ползунок",
 ["Changes saved automatically"]="Настройки сохраняются автоматически",
 ["Render resolution"]="Разрешение отрисовки",["Window size"]="Размер окна"
}
local M={}
function M.get(P,value)
    local text=type(value)=="number" and P.i.a_AString[value] or value
    if not text then return "" end
    text=P.toString(text)
    if P.settings.language~="ru" then return text end
    if type(value)=="number" then return ru[value] or text end
    if not P.dictionary then
        P.dictionary={}
        for k=0,114 do P.dictionary[P.toString(P.i.a_AString[k])]=ru[k] end
    end
    local match=extra[text] or P.dictionary[text]
    if match then return match end
    local digits=text:match("%d+")
    if digits then
        if text:find("^Need ") then return "Нужно красных алмазов "..digits end
        if text:find("^You have ") then return "Алмазов у вас "..digits end
        if text:find("^You lost ") then return "Потеряно алмазов "..digits end
        if text:find("^Cost") then return "Цена "..digits end
        if text:upper():find("STAGE") then return (text:upper():find("SECRET") and "Тайник " or "Уровень ")..digits end
    end
    return text
end
return M
