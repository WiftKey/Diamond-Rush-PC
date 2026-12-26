# Модули

В проекте 225 файлов Lua. Пути указаны от корня проекта. Последняя колонка перечисляет прямые require и распознанные вызовы через таблицы сессии. Собственный файл опущен. Для связей через P в перенесённых модулях общий поставщик — core/link. Описание динамических полей находится в ARCHITECTURE.md.

Вызовы между обработчиками возможны в обе стороны. Регистрация этих функций завершается до старта игры. Циклических require нет.


## Корень

| Файл | Назначение | Зависимости |
|---|---|---|
| [conf.lua](conf.lua) | Параметры движка и окна | LÖVE |
| [main.lua](main.lua) | События LÖVE, накопитель времени и ввод | LÖVE, P, audio/mixer, core/config, core/engine, graphics/layout, input/desktop, tests/runner, graphics/cursor, graphics/display, input/mouse, save/settings, ui/hit, input/keymap, input/rebind, playtest/start, tests/integration/playtest |

## audio

| Файл | Назначение | Зависимости |
|---|---|---|
| [audio/events.lua](audio/events.lua) | Сигналы игры | P, audio/mixer |
| [audio/mixer.lua](audio/mixer.lua) | Приоритет и воспроизведение звуков LÖVE | LÖVE, P, assets/sounds |

## bosses

| Файл | Назначение | Зависимости |
|---|---|---|
| [bosses/anaconda.lua](bosses/anaconda.lua) | Атаки и уязвимость анаконды | P, audio/events, bosses/base, graphics/animations, mechanics/activation, mechanics/impacts, player/health |
| [bosses/base.lua](bosses/base.lua) | Проверки попаданий и границ арены | P, graphics/scene, mechanics/impacts, player/actions, player/health |
| [bosses/knight.lua](bosses/knight.lua) | Фазы и удары рыцаря | P, audio/events, audio/mixer, bosses/anaconda, graphics/animations, graphics/scene, mechanics/traps, player/health |
| [bosses/update.lua](bosses/update.lua) | Выбор активного босса | P, bosses/anaconda, bosses/knight, bosses/yeti, graphics/palettes, graphics/particles, graphics/resources, mechanics/hazards, player/health, save/profile, ui/navigation, world/viewport |
| [bosses/yeti.lua](bosses/yeti.lua) | Бой с йети | P, audio/events, audio/mixer, bosses/yeti_start, core/random, graphics/animations, graphics/scene, mechanics/icicles, mechanics/traps, player/health |
| [bosses/yeti_start.lua](bosses/yeti_start.lua) | Начальное состояние йети | P |

## core

| Файл | Назначение | Зависимости |
|---|---|---|
| [core/bytes.lua](core/bytes.lua) | Размеры текста, служебные операции и чтение чисел | P, audio/mixer, graphics/font, graphics/resources, save/profile, ui/gallery |
| [core/clock.lua](core/clock.lua) | Обнуление счётчиков | P |
| [core/config.lua](core/config.lua) | Шаг времени, масштаб и базовые параметры героя | — |
| [core/constants.lua](core/constants.lua) | Константы доступа и смещений | P, core/data |
| [core/data.lua](core/data.lua) | Знаковые типы, массивы, строки и чтение потоков | LÖVE, ffi |
| [core/engine.lua](core/engine.lua) | Создание сессии и один такт | LÖVE, audio/mixer, core/clock, core/config, core/data, core/gamestate, core/link, graphics/interpolation, graphics/renderer, graphics/surface, player/player, save/profile, save/save_manager, world/reset, save/settings |
| [core/gamestate.lua](core/gamestate.lua) | Первый кадр меню и диспетчер игровых состояний | LÖVE, P, graphics/variants, audio/events, audio/mixer, core/clock, core/states, graphics/animations, graphics/loader, graphics/palettes, graphics/resources, input/states, localization/text, mechanics/events, save/profile, story/triggers, ui/main_menu, ui/menu_actions, ui/menu_states, ui/menus, ui/navigation, ui/nodes, ui/transitions, world/loading, world/preload, world/progression, world/results, world/simulation |
| [core/initial.lua](core/initial.lua) | Начальные таблицы и флаги | P, core/data |
| [core/link.lua](core/link.lua) | Регистрация систем и полей сессии | все регистрации из списка require в этом файле, audio/events, bosses/anaconda, bosses/base, bosses/knight, bosses/update, bosses/yeti, bosses/yeti_start, core/bytes, core/clock, core/constants, core/gamestate, core/initial, core/pause, core/random, core/states, enemies/behaviour, enemies/guard, enemies/movement, enemies/path, enemies/patrol, enemies/pursuit, graphics/actors, graphics/animations, graphics/atlas, graphics/background, graphics/camera, graphics/decoder, graphics/details, graphics/effects, graphics/entity_layer, graphics/font, graphics/foreground, graphics/frames, graphics/loader, graphics/objects, graphics/palettes, graphics/particles, graphics/renderer, graphics/resources, graphics/scene, graphics/sprites, graphics/stones, graphics/terrain, graphics/texture_cache, graphics/unload, graphics/variants, input/bindings, input/keyboard, input/menu, input/menus, input/states, items/compass, items/gems, items/hammer, items/ice_hammer, items/pickups, localization/text, mechanics/activation, mechanics/brazier, mechanics/checkpoints, mechanics/collisions, mechanics/contact, mechanics/events, mechanics/explosions, mechanics/fire, mechanics/flood, mechanics/flow, mechanics/gravity, mechanics/hazards, mechanics/icicles, mechanics/impacts, mechanics/interactions, mechanics/liquid, mechanics/objects, mechanics/obstacles, mechanics/reactions, mechanics/spike_damage, mechanics/spikes, mechanics/traps, mechanics/triggers, mechanics/water, player/actions, player/animation, player/combat, player/controls, player/health, player/movement, player/player, player/respawn, save/profile, story/commands, story/cutscenes, story/dialogues, story/scenes, story/timeline, story/triggers, ui/counters, ui/credits, ui/details, ui/dialogues, ui/gallery, ui/hud, ui/level_select, ui/main_menu, ui/map, ui/map_controls, ui/menu_actions, ui/menu_states, ui/menus, ui/navigation, ui/nodes, ui/overlay, ui/panels, ui/results, ui/selection, ui/text, ui/tips, ui/transitions, ui/world_map, world/cells, world/grid, world/level_loader, world/loading, world/nodes, world/preload, world/progression, world/reset, world/results, world/simulation, world/tiles, world/viewport |
| [core/pause.lua](core/pause.lua) | Пауза и выход | P, audio/mixer, core/states, graphics/loader, graphics/resources, world/reset |
| [core/random.lua](core/random.lua) | Случайные числа в пределах диапазона | P |
| [core/states.lua](core/states.lua) | Переключение меню | P, ui/menus |

## enemies

| Файл | Назначение | Зависимости |
|---|---|---|
| [enemies/behaviour.lua](enemies/behaviour.lua) | Длительность анимаций и выбор следующего состояния | P, graphics/scene, graphics/texture_cache, mechanics/impacts, mechanics/reactions, world/viewport |
| [enemies/guard.lua](enemies/guard.lua) | Двухклеточный страж T16 | P, audio/events, mechanics/impacts, mechanics/traps, player/health, world/viewport |
| [enemies/movement.lua](enemies/movement.lua) | Движение и падение T46 | P, enemies/behaviour, enemies/path, graphics/details, mechanics/collisions, mechanics/impacts, mechanics/traps, player/health, world/viewport |
| [enemies/path.lua](enemies/path.lua) | Направление к цели | P, items/pickups, mechanics/objects |
| [enemies/patrol.lua](enemies/patrol.lua) | Обработка T10 и T32 | P, audio/events, mechanics/flood, mechanics/impacts |
| [enemies/pursuit.lua](enemies/pursuit.lua) | Преследование и оглушение T19, T43, T49 | P, enemies/path, mechanics/collisions, mechanics/impacts, mechanics/objects, mechanics/traps, player/health |

## graphics

| Файл | Назначение | Зависимости |
|---|---|---|
| [graphics/actors.lua](graphics/actors.lua) | Состояния крупных спрайтов | P, enemies/path, graphics/texture_cache, mechanics/impacts, mechanics/traps, player/health, world/viewport |
| [graphics/animations.lua](graphics/animations.lua) | Последовательности кадров и родительские смещения | P, graphics/frames, graphics/texture_cache |
| [graphics/atlas.lua](graphics/atlas.lua) | Структуры DF03 и палитры | P |
| [graphics/background.lua](graphics/background.lua) | Проход отрисовки уровня, таблички и затемнение при гибели | P, graphics/details, graphics/entity_layer, graphics/foreground, graphics/frames, graphics/scene, graphics/terrain, player/animation, story/scenes, ui/hud, ui/panels, ui/text, world/progression, ui/key_prompt |
| [graphics/camera.lua](graphics/camera.lua) | Смещение камеры | P, graphics/scene, mechanics/impacts |
| [graphics/cursor.lua](graphics/cursor.lua) | Пиксельный указатель и подсветка активной области | LÖVE, ui/hit |
| [graphics/decoder.lua](graphics/decoder.lua) | Распаковка индексов цветов | P |
| [graphics/details.lua](graphics/details.lua) | Вспомогательные объекты сцены | P, graphics/foreground, graphics/frames, graphics/texture_cache |
| [graphics/display.lua](graphics/display.lua) | Полноэкранный буфер, список разрешений, восстановление слоёв при изменении окна | LÖVE, P |
| [graphics/effects.lua](graphics/effects.lua) | Экранные эффекты | P, graphics/animations, graphics/frames |
| [graphics/entity_layer.lua](graphics/entity_layer.lua) | Отрисовка активных клеток | P, graphics/background, graphics/details, graphics/effects, graphics/foreground, graphics/frames, graphics/objects, graphics/stones, graphics/terrain, ui/menus, ui/panels |
| [graphics/font.lua](graphics/font.lua) | Метрики и вывод шрифта игры | P, graphics/frames, graphics/texture_cache |
| [graphics/foreground.lua](graphics/foreground.lua) | Передний план уровня и три линии синего луча | P, enemies/behaviour, graphics/details, graphics/frames, graphics/texture_cache, ui/panels |
| [graphics/frames.lua](graphics/frames.lua) | Сборка кадра из частей | P, graphics/decoder |
| [graphics/interpolation.lua](graphics/interpolation.lua) | Проекция камеры, высота вида на арене рыцаря, координаты арены анаконды, интерполяция и слои названий | LÖVE, P, core/config, graphics/scene, graphics/surface |
| [graphics/layout.lua](graphics/layout.lua) | Широкое поле, траектории названий, индикаторы и пауза | LÖVE, P, graphics/interpolation, graphics/shaders/pixel.glsl, ui/skin, ui/desktop_menu, ui/widescreen, ui/hit, ui/hud_bar |
| [graphics/letters.lua](graphics/letters.lua) | Растровые буквы кириллицы и латиницы, кэш строк | LÖVE, P, utf8 |
| [graphics/loader.lua](graphics/loader.lua) | Извлечение графики из пакетов | P, graphics/atlas, graphics/resources, graphics/texture_cache, mechanics/interactions |
| [graphics/objects.lua](graphics/objects.lua) | Отрисовка движущихся предметов | P, graphics/foreground, graphics/texture_cache, mechanics/impacts, world/viewport |
| [graphics/palettes.lua](graphics/palettes.lua) | Варианты палитр и обработчики настроек | LÖVE, P, audio/events, audio/mixer, core/states, graphics/animations, graphics/atlas, graphics/resources, graphics/texture_cache, graphics/variants, mechanics/interactions, mechanics/triggers, ui/credits, ui/navigation |
| [graphics/particles.lua](graphics/particles.lua) | Запрос эффекта в клетке | P |
| [graphics/renderer.lua](graphics/renderer.lua) | Выбор экрана по состоянию | P, core/bytes, graphics/background, graphics/effects, graphics/font, graphics/frames, graphics/scene, localization/text, mechanics/interactions, story/triggers, ui/credits, ui/dialogues, ui/hud, ui/map_controls, ui/navigation, ui/overlay, ui/text, ui/tips, ui/transitions, ui/world_map |
| [graphics/resources.lua](graphics/resources.lua) | Освобождение и смена ресурсов | P, graphics/atlas, graphics/font, graphics/texture_cache, graphics/unload, mechanics/interactions, ui/menus |
| [graphics/scene.lua](graphics/scene.lua) | Отсечения и участки экранного буфера | P, graphics/font, graphics/terrain, mechanics/interactions, player/animation, ui/dialogues |
| [graphics/sprites.lua](graphics/sprites.lua) | Привязка наборов мира к слотам | P, graphics/animations, graphics/atlas, graphics/texture_cache, mechanics/interactions |
| [graphics/stones.lua](graphics/stones.lua) | Смещение камней и выбор кадра вращения | P, enemies/behaviour, graphics/details, graphics/foreground, graphics/objects, mechanics/impacts |
| [graphics/surface.lua](graphics/surface.lua) | Изображения, области вывода, отрезки в координатах мира и команды love.graphics | LÖVE, core/data, ffi |
| [graphics/terrain.lua](graphics/terrain.lua) | Рисование статических тайлов | P, graphics/frames, graphics/stones, ui/hud |
| [graphics/texture_cache.lua](graphics/texture_cache.lua) | Подготовка текстур палитры | P, graphics/decoder |
| [graphics/unload.lua](graphics/unload.lua) | Очистка ненужных текстур | P |
| [graphics/variants.lua](graphics/variants.lua) | Переключение вариантов ресурсов | P, audio/mixer, core/states, graphics/palettes, input/states, save/profile, ui/credits, ui/navigation, world/progression |

## input

| Файл | Назначение | Зависимости |
|---|---|---|
| [input/about.lua](input/about.lua) | Внешняя ссылка и возврат из «Об игре» | LÖVE, P |
| [input/bindings.lua](input/bindings.lua) | Исходные коды и маски клавиш | P |
| [input/desktop.lua](input/desktop.lua) | События и длительность нажатий клавиатуры и геймпада | LÖVE, P, core/config, input/bindings, input/keyboard, input/settings, input/keymap, input/rebind |
| [input/keyboard.lua](input/keyboard.lua) | Запись и сброс масок | P, input/bindings |
| [input/keymap.lua](input/keymap.lua) | Таблица команд и физических клавиш, проверка и сериализация назначений | P |
| [input/map_pointer.lua](input/map_pointer.lua) | Переходы по доступным узлам, выбор символа печати | P, ui/navigation, ui/menu_states |
| [input/menu.lua](input/menu.lua) | Навигация в меню и паузе | P, input/about, audio/events, core/states, graphics/resources, input/keyboard, input/settings |
| [input/menus.lua](input/menus.lua) | Специальные экраны ввода | P, graphics/palettes, graphics/resources, input/keyboard, mechanics/interactions, save/profile, ui/navigation, world/progression |
| [input/mouse.lua](input/mouse.lua) | Щелчки, наведение, колесо и захват ползунков | P, input/desktop, ui/results, input/map_pointer, input/settings, save/settings, ui/hit, input/rebind |
| [input/rebind.lua](input/rebind.lua) | Выбор клавиши, отмена, обработка конфликтов и сброс назначений | P, input/keymap, save/settings |
| [input/settings.lua](input/settings.lua) | Изменение параметров мышью, клавиатурой и геймпадом | P, audio/mixer, input/menu, core/config, graphics/display, save/settings, input/rebind |
| [input/states.lua](input/states.lua) | Передача ввода активному состоянию | P, audio/mixer, core/states, graphics/resources, input/keyboard, input/menu, input/menus, player/controls, story/triggers, ui/map, ui/results, world/results, player/turn |

## items

| Файл | Назначение | Зависимости |
|---|---|---|
| [items/compass.lua](items/compass.lua) | Направление к целевой точке | P |
| [items/gems.lua](items/gems.lua) | Подбор алмаза и открытие выхода | P, graphics/particles, graphics/resources, graphics/scene |
| [items/hammer.lua](items/hammer.lua) | Контакт молота с объектом | P, audio/events, graphics/scene, items/ice_hammer, mechanics/collisions, mechanics/interactions, mechanics/traps, mechanics/triggers, player/actions, ui/results |
| [items/ice_hammer.lua](items/ice_hammer.lua) | Реакции замороженного объекта | P, graphics/scene, mechanics/impacts, mechanics/interactions, player/actions, world/viewport |
| [items/pickups.lua](items/pickups.lua) | Подбор по типу и состоянию скрытого слоя | P, graphics/resources, world/viewport |

## localization

| Файл | Назначение | Зависимости |
|---|---|---|
| [localization/captions.lua](localization/captions.lua) | Диалоги, клавиши и игровые сообщения на русском и английском | P, graphics/surface, graphics/letters, localization/labels, localization/story, input/keymap |
| [localization/labels.lua](localization/labels.lua) | Выбор языка и подстановка значений в надписи | P, localization/ru |
| [localization/ru.lua](localization/ru.lua) | Русские строки по идентификаторам lang.f | — |
| [localization/story.lua](localization/story.lua) | Перевод по страницам demo.f | — |
| [localization/text.lua](localization/text.lua) | Подготовка строк, переносы, загрузка шрифта | P, graphics/atlas, graphics/loader, graphics/texture_cache |

## mechanics

| Файл | Назначение | Зависимости |
|---|---|---|
| [mechanics/activation.lua](mechanics/activation.lua) | Способности и цепочки T30, T37 | P, audio/events, graphics/texture_cache, mechanics/flood, mechanics/impacts, world/progression, world/viewport |
| [mechanics/brazier.lua](mechanics/brazier.lua) | Жаровня T36 и триггер подбора | P, audio/events, mechanics/activation, mechanics/reactions, player/health, world/viewport |
| [mechanics/checkpoints.lua](mechanics/checkpoints.lua) | Снимок и восстановление поля | P, graphics/animations, graphics/resources, mechanics/impacts, mechanics/objects, mechanics/water, world/progression |
| [mechanics/collisions.lua](mechanics/collisions.lua) | Контакт двух квадратов с учётом смещений | P, core/config |
| [mechanics/contact.lua](mechanics/contact.lua) | Зона горизонтального огня и результат подбора | P, core/clock, graphics/particles, graphics/resources, player/health, save/profile, ui/results, world/progression, world/reset |
| [mechanics/events.lua](mechanics/events.lua) | Флаги прохождения и события уровня | P, core/clock, graphics/loader, mechanics/interactions, save/profile, world/progression, world/results |
| [mechanics/explosions.lua](mechanics/explosions.lua) | Распространение взрыва | P, audio/events, enemies/behaviour, mechanics/impacts, mechanics/traps, player/health, world/viewport |
| [mechanics/fire.lua](mechanics/fire.lua) | Огонь T11 | P, mechanics/impacts, mechanics/objects, player/health, world/viewport |
| [mechanics/flood.lua](mechanics/flood.lua) | Заполнение смежных клеток и выбор кадра воды, включая чтение без очистки | P, audio/events, mechanics/flow, mechanics/liquid, mechanics/water |
| [mechanics/flow.lua](mechanics/flow.lua) | Диспетчер жидкости | P, mechanics/flood, mechanics/liquid, mechanics/water, ui/tips |
| [mechanics/gravity.lua](mechanics/gravity.lua) | Падение, перекат, всплытие и удар | P, audio/events, core/config, graphics/resources, graphics/scene, items/gems, mechanics/collisions, mechanics/impacts, mechanics/objects, mechanics/traps, mechanics/triggers, player/health, world/viewport |
| [mechanics/hazards.lua](mechanics/hazards.lua) | Поднимающаяся граница и опасности сцены | P, graphics/animations, graphics/effects, player/health, world/viewport |
| [mechanics/icicles.lua](mechanics/icicles.lua) | Задержка и падение сосульки | P, audio/events, graphics/scene, graphics/texture_cache, mechanics/impacts, mechanics/traps, player/actions, player/health, world/viewport |
| [mechanics/impacts.lua](mechanics/impacts.lua) | Контакт и смена состояния клетки | P, audio/events, graphics/texture_cache, ui/results, world/viewport |
| [mechanics/interactions.lua](mechanics/interactions.lua) | Правила взаимодействий и вспомогательные расчёты | P, graphics/font, graphics/frames, graphics/particles, graphics/terrain, graphics/texture_cache, mechanics/impacts, player/health, world/progression, world/viewport |
| [mechanics/liquid.lua](mechanics/liquid.lua) | Перенос и выбор направления жидкости | P, mechanics/flood, mechanics/water |
| [mechanics/objects.lua](mechanics/objects.lua) | Парные объекты и доступность клетки | P, graphics/scene, mechanics/impacts, mechanics/reactions, player/health, world/viewport |
| [mechanics/locks.lua](mechanics/locks.lua) | Сторона анимации, проверка ключа, замка и связи с воротами до списания | P, mechanics/reactions через i.mr_V_I |
| [mechanics/obstacles.lua](mechanics/obstacles.lua) | Замки, ворота и активируемые препятствия | P, ui/results, world/viewport |
| [mechanics/reactions.lua](mechanics/reactions.lua) | Реакция соседей на изменение клетки | P, mechanics/locks, audio/events, graphics/scene, mechanics/traps, player/health, world/viewport |
| [mechanics/spike_damage.lua](mechanics/spike_damage.lua) | Контакт с вертикальной ловушкой | P, graphics/scene, mechanics/impacts, mechanics/traps, player/health, world/viewport |
| [mechanics/spikes.lua](mechanics/spikes.lua) | Фазы и длина шипов | P |
| [mechanics/traps.lua](mechanics/traps.lua) | Движущаяся ловушка T14 и T21 | P, enemies/behaviour, mechanics/activation, mechanics/impacts, mechanics/objects, player/health, world/viewport |
| [mechanics/triggers.lua](mechanics/triggers.lua) | Реакция на урон и таймеры | P, audio/events, graphics/scene, mechanics/impacts, ui/results |
| [mechanics/water.lua](mechanics/water.lua) | Записи жидкости, битовые поля и снимки | P, world/reset |

## playtest

| Модуль | Назначение | Зависимости |
|---|---|---|
| [playtest/start.lua](playtest/start.lua) | Отдельный профиль, начальная запись из tests/fixtures/tibet3.bin, продолжение через печать | LÖVE, core/engine, save/settings, playtest/recorder |
| [playtest/recorder.lua](playtest/recorder.lua) | Игровые команды по тактам, показатели игры, события, отметки и время кадра | LÖVE, P |

## player

| Файл | Назначение | Зависимости |
|---|---|---|
| [player/actions.lua](player/actions.lua) | Дополнительные действия и перемещение объектов | P, audio/events, mechanics/traps |
| [player/animation.lua](player/animation.lua) | Рисование героя и предмета в руках | P, graphics/animations, graphics/effects, graphics/frames, graphics/terrain, mechanics/impacts, graphics/stones |
| [player/combat.lua](player/combat.lua) | Отработка атаки и действия по фазе | P, mechanics/locks, audio/events, graphics/animations, graphics/particles, items/hammer, mechanics/contact, mechanics/reactions, mechanics/triggers, player/health, player/respawn, ui/results |
| [player/controls.lua](player/controls.lua) | Разбор команд, выбор инструмента и цели | P, mechanics/locks, audio/events, core/pause, graphics/camera, input/keyboard, input/states, mechanics/checkpoints, mechanics/triggers, mechanics/water, story/scenes, ui/results, player/turn |
| [player/health.lua](player/health.lua) | Урон и ограничение здоровья | P, audio/events, core/config, graphics/resources, ui/results |
| [player/movement.lua](player/movement.lua) | Проба шага, толкание и фиксация позиции | P, bosses/base, core/config, graphics/camera, mechanics/impacts, mechanics/objects, mechanics/water, ui/results, ui/tips |
| [player/player.lua](player/player.lua) | Начальное состояние игровой сессии | P, core/config, graphics/loader, graphics/resources |
| [player/turn.lua](player/turn.lua) | Выбор направления, поворот на месте, отложенный поворот после шага | P, input/desktop, ui/results |
| [player/respawn.lua](player/respawn.lua) | Расход жизни и возврат | P, graphics/resources, mechanics/checkpoints |

## save

| Файл | Назначение | Зависимости |
|---|---|---|
| [save/profile.lua](save/profile.lua) | Поля профиля и загрузка прогресса | P, world/progression |
| [save/save_manager.lua](save/save_manager.lua) | Хранение записи и резервной копии | LÖVE, P, core/data |
| [save/settings.lua](save/settings.lua) | Хранение параметров ПК, проверка границ и импорт sound.txt | P, LÖVE, core/config, input/keymap |

## story

| Файл | Назначение | Зависимости |
|---|---|---|
| [story/commands.lua](story/commands.lua) | Обработка команд сцены | P, graphics/camera, mechanics/checkpoints, mechanics/interactions, story/dialogues |
| [story/cutscenes.lua](story/cutscenes.lua) | Инициализация и графика вставок | P, core/bytes, graphics/font, graphics/frames, mechanics/interactions, story/dialogues, ui/overlay, graphics/letters, ui/key_prompt |
| [story/dialogues.lua](story/dialogues.lua) | Форматирование реплик | P, graphics/font, localization/captions |
| [story/scenes.lua](story/scenes.lua) | Данные сцен и переходы | P, graphics/font, graphics/frames, graphics/texture_cache, mechanics/interactions, story/commands, story/cutscenes, story/dialogues |
| [story/timeline.lua](story/timeline.lua) | Применение сценарных событий | P, graphics/atlas, graphics/loader, graphics/texture_cache, mechanics/interactions, story/dialogues |
| [story/triggers.lua](story/triggers.lua) | Временные сообщения | P, graphics/font, localization/text, ui/overlay |

## tests

| Файл | Назначение | Зависимости |
|---|---|---|
| [tests/runner.lua](tests/runner.lua) | Запуск наборов, снимок и измерение FPS | LÖVE, core/engine, tests/integration/boot, tests/integration/compass, tests/integration/dialogues, tests/integration/screens, tests/integration/pages, tests/integration/profile, tests/integration/resources, tests/integration/story, tests/integration/widescreen, tests/integration/worldmap, tests/levels/data, tests/levels/play, tests/mechanics/specs, core/config, graphics/display, tests/enemies/radius, tests/integration/settings, tests/integration/controls, tests/integration/display, tests/integration/death, tests/integration/walking, tests/integration/fluids, tests/levels/audit, tests/integration/prompts, tests/integration/campaign, tests/integration/titles, tests/enemies/anaconda, tests/enemies/knight, tests/mechanics/locks, tests/integration/beam, tests/integration/logo, tests/integration/hud, tests/integration/about |

## tests/enemies

| Файл | Назначение | Зависимости |
|---|---|---|
| [tests/enemies/bosses.lua](tests/enemies/bosses.lua) | Проверка трёх боссов при загрузке арены | P |
| [tests/enemies/radius.lua](tests/enemies/radius.lua) | Радиусы 8–20, таймеры стражников и камень за пределами исходной зоны | P, world/cells, core/engine, tests/integration/boot |

## tests/integration

| Файл | Назначение | Зависимости |
|---|---|---|
| [tests/integration/angkor.lua](tests/integration/angkor.lua) | Маршрут Ангкора 3–6 и проверка входа на следующий уровень | P, функции ввода и снимков из tests/integration/campaign, tests/integration/angkor_late |
| [tests/integration/angkor_late.lua](tests/integration/angkor_late.lua) | Оба выхода Ангкора 7, Ангкор 8 и 9, сбор 10 красных алмазов и вход в Баварию | P, функции из tests/integration/angkor и tests/integration/campaign, tests/enemies/anaconda, tests/integration/treasure, tests/integration/bavaria |
| [tests/enemies/knight.lua](tests/enemies/knight.lua) | Положение рыцаря при тряске, проверка кладки по пикселям и сохранности триггера | LÖVE, core/engine, core/config, tests/integration/boot, graphics/layout, graphics/interpolation |
| [tests/enemies/anaconda.lua](tests/enemies/anaconda.lua) | Промах, бой до победы и возврат к печати | LÖVE, P, core/engine, tests/integration/boot |
| [tests/integration/treasure.lua](tests/integration/treasure.lua) | Секретный уровень 1 Ангкора до результатов и карты | P, функции ввода и снимков из кампании |
| [tests/integration/bavaria.lua](tests/integration/bavaria.lua) | Бавария 1–4, сундук с двумя валунами, крюк и оба выхода Баварии 4 | P, функции ввода и снимков из кампании, tests/integration/bavaria5 |
| [tests/integration/bavaria5.lua](tests/integration/bavaria5.lua) | Бавария 5, ключи, переключатели, факелы, красные алмазы, вход в Баварию 6 | P, функции ввода и снимков из кампании, tests/integration/bavaria6 |
| [tests/integration/bavaria6.lua](tests/integration/bavaria6.lua) | Бавария 6, взрывы, платформы, четыре красных алмаза, вход в Баварию 7 | P, функции ввода и снимков из кампании, tests/integration/bavaria7 |
| [tests/integration/bavaria7.lua](tests/integration/bavaria7.lua) | Бавария 7, пауки, заряды, основной выход и вход в Баварию 8 | P, функции ввода и снимков из кампании, tests/integration/bavaria8 |
| [tests/integration/bavaria8.lua](tests/integration/bavaria8.lua) | Бавария 8, зелье, вода, три красных алмаза, вход в Баварию 9 | P, функции ввода и снимков из кампании, tests/integration/bavaria9 |
| [tests/integration/bavaria9.lua](tests/integration/bavaria9.lua) | Бавария 9, переключатели, вода, заряды, ключ и выход к рыцарю | P, функции ввода и снимков из кампании, tests/integration/bavaria10 |
| [tests/integration/bavaria10.lua](tests/integration/bavaria10.lua) | Четыре попадания по рыцарю, серебряный алмаз, печать и вход в Тибет 1 | P, функции ввода и снимков из кампании, tests/integration/tibet |
| [tests/integration/tibet.lua](tests/integration/tibet.lua) | Тибет 1, два красных алмаза, золотой ключ, результаты и карта | P, функции ввода и снимков из кампании, tests/integration/tibet2 |
| [tests/integration/tibet2.lua](tests/integration/tibet2.lua) | Тибет 2, сосульки, ключи, переключатель, обычный выход и вход в Тибет 3 | P, функции ввода и снимков из кампании |
| [tests/integration/titles.lua](tests/integration/titles.lua) | Пиксели табличек при движении на трёх форматах экрана в RU и EN | LÖVE, core/engine, graphics/layout, tests/integration/boot |
| [tests/integration/campaign.lua](tests/integration/campaign.lua) | Вступление, Ангкор 1–2, гибель под камнем и выбор основной или секретной ветки | LÖVE, core/engine, graphics/layout, input/rebind, tests/integration/boot, tests/integration/angkor, graphics/stones |
| [tests/integration/prompts.lua](tests/integration/prompts.lua) | Проверки клавиш RU/EN и индексов вращения | core/engine, graphics/letters, ui/key_prompt, tests/integration/dialogues, graphics/stones |
| [tests/integration/playtest.lua](tests/integration/playtest.lua) | Проверка входа, движения, записи, снимка и производительности в режиме --playtest-check | LÖVE, playtest/recorder, input/desktop |
| [tests/integration/beam.lua](tests/integration/beam.lua) | Цвет и положение трёх полос луча в Тибете 6 между тактами камеры | LÖVE, core/engine, graphics/interpolation, tests/integration/boot |
| [tests/integration/about.lua](tests/integration/about.lua) | Проверки перехода, мыши, клавиатуры и адреса GitHub | LÖVE, core/engine, graphics/layout, tests/integration/boot, ui/hit, input/mouse |
| [tests/integration/boot.lua](tests/integration/boot.lua) | Сценарий запуска и выбор записи | P, core/engine, input/desktop |
| [tests/integration/compass.lua](tests/integration/compass.lua) | Сундук T42 и 16 направлений компаса на экране | LÖVE, P, core/engine, graphics/layout, tests/integration/boot, ui/hud_bar |
| [tests/integration/controls.lua](tests/integration/controls.lua) | Ввод новых клавиш, совместимость настроек, нажатия, справка, пауза | LÖVE, P, core/engine, graphics/layout, input/keymap, input/mouse, save/settings, tests/integration/boot, ui/hit |
| [tests/integration/death.lua](tests/integration/death.lua) | Смертельный контакт с врагом, ширина затемнения, возврат к контрольной точке | LÖVE, P, core/engine, graphics/layout, tests/integration/boot |
| [tests/integration/dialogues.lua](tests/integration/dialogues.lua) | Разбор demo.f и проверка границ страниц диалогов | LÖVE, P, core/engine, graphics/font, story/timeline, story/cutscenes, story/dialogues, localization/story |
| [tests/integration/display.lua](tests/integration/display.lua) | Сравнение пикселей при смене режима, подсветка Esc и клики по краям | LÖVE, P, core/engine, graphics/cursor, graphics/display, graphics/layout, input/mouse, tests/integration/boot, ui/hit |
| [tests/integration/fluids.lua](tests/integration/fluids.lua) | Рамка при подъёме лавы, видимость и состояние воды при отходе | LÖVE, core/engine, graphics/interpolation, graphics/layout, tests/integration/boot |
| [tests/integration/hud.lua](tests/integration/hud.lua) | Геометрия панелей, края, F1 и счётчики | LÖVE, core/engine, ui/hud_bar, graphics/layout, tests/integration/boot |
| [tests/integration/logo.lua](tests/integration/logo.lua) | Сравнение логотипа на чёрном и белом фоне | LÖVE, ui/logo |
| [tests/integration/pages.lua](tests/integration/pages.lua) | Навигация, края страниц, возврат к паузе | LÖVE, P, core/engine, input/desktop, ui/widescreen |
| [tests/integration/profile.lua](tests/integration/profile.lua) | Цикл чтения и записи профиля | P, save/profile |
| [tests/integration/resources.lua](tests/integration/resources.lua) | Проверка PNG, WAV и необязательного архива для сверки | LÖVE |
| [tests/integration/screens.lua](tests/integration/screens.lua) | Переходы, размеры страниц и экспорт контрольных кадров | LÖVE, P, core/engine, tests/integration/boot, ui/widescreen, graphics/layout, ui/tips |
| [tests/integration/settings.lua](tests/integration/settings.lua) | Клики по печати и магазину, ввод мышью, каналы звука, режимы, переходы и совместимость настроек | P, LÖVE, audio/mixer, core/engine, graphics/cursor, graphics/display, graphics/layout, input/mouse, localization/ru, save/settings, tests/integration/boot, ui/hit |
| [tests/integration/story.lua](tests/integration/story.lua) | Вступление, пропуск, пауза и продолжение | P, core/engine |
| [tests/integration/walking.lua](tests/integration/walking.lua) | Повороты, удержание, движение вверх и вниз, границы камеры | LÖVE, P, core/config, core/engine, graphics/interpolation, graphics/layout, tests/integration/boot |
| [tests/integration/widescreen.lua](tests/integration/widescreen.lua) | Границы кадра и соотношение сторон | LÖVE, P, core/engine, graphics/interpolation, graphics/layout, input/desktop, tests/integration/boot |
| [tests/integration/worldmap.lua](tests/integration/worldmap.lua) | Карта мира, подпись и счётчик красных алмазов, повторный вход и печать | P, LÖVE, core/engine, tests/integration/boot, tests/integration/pages, ui/skin, ui/widescreen |

## tests/levels

| Файл | Назначение | Зависимости |
|---|---|---|
| [tests/levels/audit.lua](tests/levels/audit.lua) | Координаты, инвентарь, пауза, края кадра и время такта в трёх форматах окна | LÖVE, core/engine, graphics/layout, tests/integration/boot, tests/levels/hashes |
| [tests/levels/data.lua](tests/levels/data.lua) | Сверка слоёв T, B, M | LÖVE, tests/levels/hashes, world/maps |
| [tests/levels/hashes.lua](tests/levels/hashes.lua) | Эталонные SHA-256 по Maps.zip | — |
| [tests/levels/play.lua](tests/levels/play.lua) | Прогон 41 карты с вводом | LÖVE, P, core/engine, graphics/interpolation, tests/enemies/bosses, tests/integration/boot, tests/levels/hashes, tests/mechanics/locks |

## tests/mechanics

| Файл | Назначение | Зависимости |
|---|---|---|
| [tests/mechanics/locks.lua](tests/mechanics/locks.lua) | Действие при открытии, расход ключа и проверка связей на картах | core/engine, tests/integration/boot, mechanics/locks |
| [tests/mechanics/objects.lua](tests/mechanics/objects.lua) | Проверки объектов, замков и предметов | enemies/patrol, items/pickups, mechanics/activation, mechanics/contact, mechanics/icicles, mechanics/obstacles, mechanics/traps, player/movement |
| [tests/mechanics/specs.lua](tests/mechanics/specs.lua) | Изолированные проверки физики и событий | P, core/data, core/engine, enemies/guard, items/gems, mechanics/brazier, mechanics/checkpoints, mechanics/collisions, mechanics/gravity, mechanics/spikes, mechanics/water, player/health, player/movement, tests/integration/boot, tests/mechanics/objects |

## ui

| Файл | Назначение | Зависимости |
|---|---|---|
| [ui/about.lua](ui/about.lua) | Страница «Об игре», кнопка GitHub и сообщение об ошибке | LÖVE, ui/skin, ui/hit, graphics/letters, localization/labels, input/about, assets/ui/github.png |
| [ui/atlas.lua](ui/atlas.lua) | Карты регионов, печать, магазин и концовка | LÖVE, P, ui/skin, graphics/frames, graphics/shaders/map.glsl, ui/hit |
| [ui/controls.lua](ui/controls.lua) | Экран двух назначений для каждой команды и окна подтверждения | LÖVE, P, input/keymap, ui/hit, ui/skin |
| [ui/counters.lua](ui/counters.lua) | Счётчики интерфейса | P, graphics/animations, graphics/frames, ui/key_prompt |
| [ui/credits.lua](ui/credits.lua) | Титры | P, graphics/font, graphics/frames, graphics/renderer, localization/text, ui/hud, ui/overlay |
| [ui/desktop_menu.lua](ui/desktop_menu.lua) | Меню, пауза, справка, подтверждения и повтор игры | LÖVE, P, ui/skin, ui/hit, ui/settings, input/keymap |
| [ui/details.lua](ui/details.lua) | Сведения об узле карты | P, graphics/font, graphics/frames, mechanics/interactions, ui/hud, ui/level_select, ui/navigation, world/progression |
| [ui/dialogues.lua](ui/dialogues.lua) | Окна выбора и подтверждения | P, graphics/background, graphics/font, graphics/frames, graphics/palettes, graphics/scene, ui/hud, ui/menus |
| [ui/gallery.lua](ui/gallery.lua) | Локальные страницы More Games | P, core/bytes, core/states, graphics/animations, graphics/font, graphics/frames, graphics/loader, graphics/texture_cache, input/keyboard, localization/text, ui/hud, world/preload |
| [ui/key_prompt.lua](ui/key_prompt.lua) | Знак действия, сброс и продолжение диалога | P, graphics/letters, input/keymap |
| [ui/hit.lua](ui/hit.lua) | Области нажатия, привязка краёв кнопок к пикселям с учётом масштаба | LÖVE, P |
| [ui/hud.lua](ui/hud.lua) | Индикаторы и полоса загрузки | P, bosses/base, bosses/update, graphics/animations, graphics/font, graphics/frames, graphics/loader, graphics/texture_cache, ui/counters, world/viewport |
| [ui/level_select.lua](ui/level_select.lua) | Вывод выбора уровня | P, graphics/frames, ui/navigation |
| [ui/hud_bar.lua](ui/hud_bar.lua) | Две панели по три секции, значки и счётчики | LÖVE, слой HUD из ui/panels |
| [ui/logo.lua](ui/logo.lua) | Отделение логотипа от лучей по внешней обводке и отрисовка | LÖVE, P, core/data, graphics/loader |
| [ui/main_menu.lua](ui/main_menu.lua) | Этапы главного меню | P, audio/mixer, core/clock, core/states, graphics/resources, world/grid |
| [ui/map.lua](ui/map.lua) | Управление на карте | P, graphics/palettes, graphics/resources, input/keyboard, ui/navigation |
| [ui/map_controls.lua](ui/map_controls.lua) | Проверки перехода между экранами | P, graphics/font, graphics/frames, ui/hud, ui/tips |
| [ui/menu_actions.lua](ui/menu_actions.lua) | Подготовка ресурсов меню | P, enemies/behaviour, graphics/loader, graphics/resources, graphics/texture_cache, mechanics/interactions, save/profile, ui/menu_states, ui/navigation, ui/tips, world/progression |
| [ui/menu_states.lua](ui/menu_states.lua) | Этапы смены меню | P, audio/mixer, mechanics/interactions, save/profile, story/triggers, ui/navigation, world/progression |
| [ui/menus.lua](ui/menus.lua) | Списки и подписи | P, core/bytes, graphics/animations, graphics/frames, graphics/loader, graphics/scene, graphics/texture_cache, localization/text, save/profile |
| [ui/navigation.lua](ui/navigation.lua) | Состояния навигации и упакованные поля | P, core/clock, graphics/font, graphics/frames, graphics/resources, ui/details, ui/overlay, ui/selection, world/progression |
| [ui/nodes.lua](ui/nodes.lua) | Переходы по узлам | P, graphics/loader, graphics/resources, save/profile, ui/main_menu, ui/navigation, ui/overlay, ui/tips, world/nodes |
| [ui/overlay.lua](ui/overlay.lua) | Всплывающие элементы | P, graphics/loader, ui/navigation, ui/results, world/progression |
| [ui/panels.lua](ui/panels.lua) | Подготовка значков, цифр и деталей панелей, отрисовка воды | P, graphics/background, graphics/effects, graphics/frames, mechanics/flood, mechanics/water, ui/text |
| [ui/results.lua](ui/results.lua) | Подсчёт результатов | P, core/states, graphics/animations, graphics/effects, input/keyboard, mechanics/interactions, mechanics/water, save/profile, story/triggers |
| [ui/selection.lua](ui/selection.lua) | Условия выбора | P, graphics/frames, graphics/texture_cache, ui/navigation, world/progression |
| [ui/settings.lua](ui/settings.lua) | Страница параметров, шкалы и стрелки | P, core/config, graphics/display, ui/hit, ui/skin, input/keymap, ui/controls |
| [ui/skin.lua](ui/skin.lua) | Рамки, кнопки, фрагменты спрайтов и кэш надписей | LÖVE, P, graphics/font, graphics/frames, graphics/surface, graphics/letters, localization/labels, ui/hit |
| [ui/summary.lua](ui/summary.lua) | Анимированные результаты и сообщение о тайнике | LÖVE, P, ui/skin, graphics/frames |
| [ui/text.lua](ui/text.lua) | Форматирование подсказок | P, core/bytes, graphics/font, graphics/frames, graphics/texture_cache, localization/text, ui/tips, localization/captions |
| [ui/tips.lua](ui/tips.lua) | Содержимое помощи | P, graphics/frames, graphics/loader, mechanics/flood, mechanics/interactions, mechanics/water, ui/text, localization/captions |
| [ui/transitions.lua](ui/transitions.lua) | Экранные переходы | P, audio/mixer, core/states, graphics/loader, input/keyboard, ui/hud, ui/text |
| [ui/widescreen.lua](ui/widescreen.lua) | Диспетчер страниц, логотип, загрузка, подсказки и титры | LÖVE, P, ui/logo, ui/about, graphics/shaders/title.glsl, ui/skin, ui/atlas, ui/desktop_menu, ui/summary, input/keymap |
| [ui/world_map.lua](ui/world_map.lua) | Экраны выбора мира | P, core/clock, graphics/font, graphics/frames, graphics/renderer, localization/text, ui/hud, ui/map_controls, ui/menu_states, ui/overlay, world/grid |

## world

| Файл | Назначение | Зависимости |
|---|---|---|
| [world/cells.lua](world/cells.lua) | Обход активной области и вызов обработчиков | P, enemies/behaviour, enemies/guard, enemies/movement, enemies/patrol, enemies/pursuit, graphics/actors, graphics/camera, items/pickups, mechanics/activation, mechanics/brazier, mechanics/contact, mechanics/explosions, mechanics/fire, mechanics/gravity, mechanics/icicles, mechanics/impacts, mechanics/objects, mechanics/obstacles, mechanics/spike_damage, mechanics/traps, player/actions, player/health, world/viewport, core/config |
| [world/grid.lua](world/grid.lua) | Сдвиги вспомогательных сеток | P, core/random, graphics/frames, graphics/terrain |
| [world/group_init.lua](world/group_init.lua) | Связи групп, маски и позиции сценариев | P, mechanics/interactions |
| [world/layer_init.lua](world/layer_init.lua) | Инициализация слоя M | P, world/progression, world/reset |
| [world/level_loader.lua](world/level_loader.lua) | Особые условия карты и следующий узел | P, bosses/yeti_start, graphics/camera, ui/navigation, world/maps, world/progression |
| [world/loading.lua](world/loading.lua) | Пошаговая загрузка | P, audio/mixer, graphics/animations, graphics/loader, graphics/palettes, graphics/resources, graphics/scene, graphics/sprites, graphics/texture_cache, mechanics/checkpoints, mechanics/water, save/profile, story/cutscenes, story/timeline, ui/navigation, ui/tips, world/level_loader, world/progression, world/tiles |
| [world/maps.lua](world/maps.lua) | Чтение слоёв из w0–w2 | LÖVE, P, core/data |
| [world/nodes.lua](world/nodes.lua) | Декодирование файлов .out | P, ui/navigation |
| [world/object_init.lua](world/object_init.lua) | Инициализация объектов T | P, mechanics/impacts, world/reset |
| [world/preload.lua](world/preload.lua) | Загрузка интерфейса и строк | P, audio/mixer, core/states, graphics/loader |
| [world/progression.lua](world/progression.lua) | Старт профиля и флаги прогресса | P, core/bytes, core/config, mechanics/interactions, ui/navigation, world/nodes |
| [world/reset.lua](world/reset.lua) | Восстановление активного экрана | P, audio/mixer, core/pause, graphics/resources, mechanics/water, ui/navigation |
| [world/results.lua](world/results.lua) | Счётчики итогов | P, core/clock, ui/navigation, world/progression |
| [world/simulation.lua](world/simulation.lua) | Порядок одного игрового шага | P, audio/events, bosses/update, core/clock, core/config, enemies/behaviour, graphics/animations, graphics/camera, graphics/effects, graphics/particles, graphics/resources, graphics/scene, graphics/texture_cache, items/compass, mechanics/checkpoints, mechanics/flood, mechanics/flow, mechanics/impacts, mechanics/interactions, mechanics/reactions, mechanics/spikes, mechanics/triggers, mechanics/water, player/actions, player/combat, player/health, player/movement, player/respawn, save/profile, story/commands, story/scenes, ui/results, ui/tips, world/cells, world/level_loader, world/viewport |
| [world/tiles.lua](world/tiles.lua) | Организация двух проходов инициализации | P, world/group_init, world/layer_init, world/object_init |
| [world/viewport.lua](world/viewport.lua) | Активная область и операции над клеткой | P, audio/events, graphics/texture_cache, mechanics/reactions, story/scenes |

## Остальные файлы исполнения

- graphics/shaders/map.glsl повторяет фон печати и магазина. Его подключает ui/atlas.lua. Панорама карты отражается в ui/atlas.lua.
- graphics/shaders/pixel.glsl фиксирует координаты в центрах текселей. Его подключает graphics/layout.lua. Шейдер graphics/shaders/title.glsl рисует лучи главного меню для ui/widescreen.lua.
- Playtest.cmd запускает DiamondRush.exe с параметром --playtest.
- tests/fixtures/tibet3.bin содержит начальный тестовый профиль Тибета 3.
- build.ps1 собирает EXE и копирует DLL из дистрибутива LÖVE 11.5 x64.
- assets/original содержит пакеты из JAR, assets/sounds содержит звуки WAV.
- packaging/release.ps1 запускает build.ps1, создаёт ZIP и компилирует packaging/DiamondRush.iss через Inno Setup.
