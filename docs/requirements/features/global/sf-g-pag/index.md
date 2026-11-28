---
priority: "must"
status: "анализ"
icon: lucide/file-pen-line
order: 40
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

## SF-G-PAG. Пагинация {#sf-g-pag .collapsed}

- **Уровень**: паттерн ([уровни][levels])
- **Статус**: анализ
- **Приоритет**: must
- **Стабильность**: высокая — поведение снято со скриншотов и совпадает с дизайн-системой; открыты размеры страницы
  (`FR-G-PAG-001.H01`) и правило сокращения длинного ряда страниц (`UI-G-PAG-001.H01`)
- **Использует**: [AR-001][], [дизайн-система][design-system] (Pagination, Select, IconButton)
- **Описание**: Единые правила постраничного просмотра списков: параметры запроса и ответ API, панель пагинации в
футере таблицы и сохранение условий списка при переходе между страницами.
- **Границы**:
    - **Входит**: Параметры `page` и `page_size`, конверт ответа со счётчиком `total`, страница за пределами списка,
      панель пагинации, состояние списка в адресе экрана.
    - **Не входит**: Порядок записей ([SF-G-SORT][]), поиск ([SF-G-SEARCH][]), фильтры ([SF-G-FILTER][]); курсорная
      и бесконечная прокрутка не используются.

### Как подключить {#sf-g-pag-usage .collapsed}

Детальная функциональность добавляет [SF-G-PAG][] в поле «Использует» и задаёт:

- в схеме запроса — параметры `page` и `page_size` ссылками на `global/api/list.schema.json`, в схеме ответа —
  конверт `page_envelope`;
- в FR экрана — пункт «Приставка `data-testid`» и пункт «Название»;
- показатель времени ответа для своего объёма данных.

Сценарии [FR-G-PAG-001][] и [UI-G-PAG-001][] движок разворачивает для неё из шаблонов ([правила][templates]).


[levels]: <../../../../methodology/index.md#levels>
[templates]: <../../../../methodology/test-design.md#templates>
[design-system]: <../design-system/index.md>
[AR-001]: <../ar/ar.md#ar-001>
[SF-G-PAG]: <#sf-g-pag>
[SF-G-SORT]: <../sf-g-sort/index.md#sf-g-sort>
[SF-G-SEARCH]: <../sf-g-search/index.md#sf-g-search>
[SF-G-FILTER]: <../sf-g-filter/index.md#sf-g-filter>
[FR-G-PAG-001]: <fr.md#fr-g-pag-001>
[UI-G-PAG-001]: <ui.md#ui-g-pag-001>
