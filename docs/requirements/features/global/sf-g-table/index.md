---
priority: "must"
status: "анализ"
icon: lucide/file-pen-line
order: 30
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

## SF-G-TABLE. Таблица списка и её состояния {#sf-g-table .collapsed}

- **Уровень**: паттерн ([уровни][levels])
- **Статус**: анализ
- **Приоритет**: must
- **Стабильность**: средняя — тексты ошибки загрузки и отсутствия прав достроены по дизайн-системе
  (`UI-G-TABLE-002.H01`)
- **Использует**: [NFR-002][], [NFR-004][], [NFR-005][], [SF-G-TOAST][],
[дизайн-система][design-system] (DataTable, Badge, EmptyState, Skeleton)
- **Описание**: Единые правила таблицы записей на экране списка: шапка, строки, форматы значений и состояния таблицы
(загрузка, пусто, ошибка, нет доступа).
- **Границы**:
    - **Входит**: Вид таблицы, форматы чисел, дат и статуса, состояния таблицы и повтор загрузки.
    - **Не входит**: Состав и заголовки столбцов (задаёт функциональность), открытие записи (задаёт функциональность,
      которая её открывает), сортировка ([SF-G-SORT][]), настройка столбцов ([SF-G-COLUMNS][]), пагинация
      ([SF-G-PAG][]), «Ничего не найдено» ([SF-G-SEARCH][]).

### Как подключить {#sf-g-table-usage .collapsed}

Детальная функциональность добавляет [SF-G-TABLE][] в поле «Использует» и задаёт в FR экрана:

- таблицу столбцов: №, Заголовок, `data-field`, Формат (по таблице форматов [UI-G-TABLE-001][]);
- пункты «Приставка `data-testid`», «Название» и «Объект в тексте «Нет доступа»» («справочника», «реестра»).

Сценарии [UI-G-TABLE-001][] и [UI-G-TABLE-002][] движок разворачивает для неё из шаблонов ([правила][templates]);
форматы значений проверяют сценарии самой функциональности на её данных.


[levels]: <../../../../methodology/index.md#levels>
[templates]: <../../../../methodology/test-design.md#templates>
[design-system]: <../design-system/index.md>
[NFR-002]: <../nfr/nfr.md#nfr-002>
[NFR-004]: <../nfr/nfr.md#nfr-004>
[NFR-005]: <../nfr/nfr.md#nfr-005>
[SF-G-TABLE]: <#sf-g-table>
[SF-G-TOAST]: <../sf-g-toast/index.md#sf-g-toast>
[SF-G-SORT]: <../sf-g-sort/index.md#sf-g-sort>
[SF-G-COLUMNS]: <../sf-g-columns/index.md#sf-g-columns>
[SF-G-PAG]: <../sf-g-pag/index.md#sf-g-pag>
[SF-G-SEARCH]: <../sf-g-search/index.md#sf-g-search>
[UI-G-TABLE-001]: <ui.md#ui-g-table-001>
[UI-G-TABLE-002]: <ui.md#ui-g-table-002>
