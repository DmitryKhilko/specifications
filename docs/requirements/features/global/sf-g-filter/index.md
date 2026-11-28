---
priority: "must"
status: "анализ"
icon: lucide/file-pen-line
order: 70
version: "0.00.00"
version_datetime: ""
editor: 
task_id:
release_id: 
release_date: 
---

# ГЛОБАЛЬНАЯ ДЕТАЛЬНАЯ ФУНКЦИОНАЛЬНОСТЬ {#sf}

## Журнал изменений {#change-history .collapsed}

- Записей пока нет.

## SF-G-FILTER. Фильтрация {#sf-g-filter .collapsed}

- **Уровень**: паттерн ([уровни][levels])
- **Статус**: анализ
- **Приоритет**: must
- **Стабильность**: средняя — не подтверждены поведение «Сбросить все» в панели (`UI-G-FILTER-001.H01`) и время
  конца периода по умолчанию (`UI-G-FILTER-001.H02`)
- **Использует**: [AR-001][], [SF-G-PAG][], [SF-G-SEARCH][], [NFR-004][], [дизайн-система][design-system] (IconButton,
Tooltip, Popover, TextInput, Select, NumberInput, DateRangeInput, FilterChips)
- **Описание**: Единые правила отбора записей списка по условиям на отдельные поля: соглашения о параметрах API,
кнопка и панель фильтров, чипы применённых фильтров.
- **Границы**:
    - **Входит**: Виды условий (вхождение, равенство, период), имена параметров, объединение условий, кнопка со
      счётчиком, панель с полями по видам условий, проверка значений, чипы и сброс.
    - **Не входит**: Перечень полей фильтра, их подписи и виды условий — их задаёт функциональность; сохранённые
      наборы фильтров не используются.

### Как подключить {#sf-g-filter-usage .collapsed}

Детальная функциональность добавляет [SF-G-FILTER][] в поле «Использует» и задаёт:

- в DR списка — столбцы «Фильтр» и «Вид условия» таблицы «Поиск, фильтры и сортировка»;
- в схеме запроса — параметры фильтров с допустимыми значениями (ссылками на схему записи);
- в FR экрана — таблицу «Поля фильтра» (Подпись, `data-testid`, `data-field`, Компонент, Шаг стрелок), тексты
  ошибок и формат значения в чипе, если он отличается от общего.

Сценарии [FR-G-FILTER-001][], [UI-G-FILTER-001][] и [UI-G-FILTER-002][] движок разворачивает для неё из шаблонов
([правила][templates]).


[levels]: <../../../../methodology/index.md#levels>
[templates]: <../../../../methodology/test-design.md#templates>
[design-system]: <../design-system/index.md>
[AR-001]: <../ar/ar.md#ar-001>
[NFR-004]: <../nfr/nfr.md#nfr-004>
[SF-G-PAG]: <../sf-g-pag/index.md#sf-g-pag>
[SF-G-SEARCH]: <../sf-g-search/index.md#sf-g-search>
[SF-G-FILTER]: <#sf-g-filter>
[FR-G-FILTER-001]: <fr.md#fr-g-filter-001>
[UI-G-FILTER-001]: <ui.md#ui-g-filter-001>
[UI-G-FILTER-002]: <ui.md#ui-g-filter-002>
