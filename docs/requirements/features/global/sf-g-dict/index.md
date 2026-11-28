---
priority: "must"
status: "анализ"
icon: lucide/file-pen-line
order: 10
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

## SF-G-DICT. Типовой экран справочника {#sf-g-dict .collapsed}

- **Уровень**: шаблон вида ([уровни][levels])
- **Статус**: анализ
- **Приоритет**: must
- **Стабильность**: средняя — собирается из глобальных функциональностей; адрес экрана не подтверждён
  (`UI-G-DICT-001.H01`)
- **Использует**: [SF-G-CATALOG][], [SF-G-TABLE][], [SF-G-PAG][], [SF-G-SORT][], [SF-G-SEARCH][], [SF-G-FILTER][],
[SF-G-COLUMNS][], [SF-G-TOAST][], [дизайн-система][design-system] (PageHeader, Toolbar)
- **Описание**: Шаблон вида «Справочник»: раскладка экрана, заголовок, панель инструментов и анкета — что
справочник задаёт сам и где это записывает. Новый справочник заполняет анкету и описывает только отклонения, а
поведение экрана берёт из шаблона и подключённых глобальных функциональностей.
- **Границы**:
    - **Входит**: Адрес и раскладка экрана, заголовок страницы, панель инструментов, порядок блоков, анкета
      справочника.
    - **Не входит**: Поведение отдельных блоков — оно в подключаемых глобальных функциональностях; справочники
      с иерархией и вложенными записями.

### Как подключить {#sf-g-dict-usage .collapsed}

Справочник указывает вид детальных функциональностей по [видам][classifier] (сейчас описан вид LIST), добавляет
[SF-G-DICT][] в поле «Использует» своей SF списка и заполняет анкету
[UI-G-DICT-001][] в указанных в ней местах. Отклонения от шаблона записываются в `index.md` фичи разделом
«Отклонения от шаблона» с обоснованием. Эталон — справочник видов изделий ([F-PT][]).

Сценарии [UI-G-DICT-001][] движок разворачивает для каждого справочника из шаблона ([правила][templates]).


[levels]: <../../../../methodology/index.md#levels>
[templates]: <../../../../methodology/test-design.md#templates>
[classifier]: <../../../../methodology/kinds/index.md>
[design-system]: <../design-system/index.md>
[SF-G-DICT]: <#sf-g-dict>
[SF-G-CATALOG]: <../sf-g-catalog/index.md#sf-g-catalog>
[SF-G-TABLE]: <../sf-g-table/index.md#sf-g-table>
[SF-G-PAG]: <../sf-g-pag/index.md#sf-g-pag>
[SF-G-SORT]: <../sf-g-sort/index.md#sf-g-sort>
[SF-G-SEARCH]: <../sf-g-search/index.md#sf-g-search>
[SF-G-FILTER]: <../sf-g-filter/index.md#sf-g-filter>
[SF-G-COLUMNS]: <../sf-g-columns/index.md#sf-g-columns>
[SF-G-TOAST]: <../sf-g-toast/index.md#sf-g-toast>
[F-PT]: <../../dict-product-type/index.md#f-pt>
[UI-G-DICT-001]: <ui.md#ui-g-dict-001>
