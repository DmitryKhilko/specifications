---
priority: "must"
status: "анализ"
icon: lucide/file-pen-line
order: 10
version: "0.00.00"
version_datetime: ""
editor: "Dmitry Khilko"
task_id:
release_id: 
release_date: 
---

# ДЕТАЛЬНАЯ ФУНКЦИОНАЛЬНОСТЬ {#sf}

## Журнал изменений {#change-history .collapsed}

- Записей пока нет.

## SF-PT-LIST. Список видов изделий {#sf-pt-list .collapsed}

- **Вид**: LIST ([вид][classifier])
- **Статус**: анализ
- **Приоритет**: must
- **Стабильность**: высокая — открыто допущение `FR-PT-LIST-006.H01` (подпись фильтра); поведение экрана задают
  глобальные функциональности
- **Использует**: [F-PT][], [SF-G-DICT][], [SF-G-CATALOG][], [SF-G-TABLE][], [SF-G-PAG][], [SF-G-SORT][],
[SF-G-SEARCH][], [SF-G-FILTER][], [SF-G-COLUMNS][], [SF-G-TOAST][],
[Дизайн-система][design-system]
- **Описание**: Пользователь просматривает справочник видов изделий постранично, ищет записи по наименованию,
фильтрует, сортирует и настраивает состав столбцов, чтобы оценить актуальность справочника и найти нужную запись.
Права на просмотр — по [матрице прав][access] справочника.
- **Границы**:
    - **Входит**: Получение страницы записей и общего количества с поиском, фильтрами и сортировкой (API); экран
      списка, настройка столбцов.
    - **Не входит**: Открытие записи, выделение записей, создание, изменение, смена статуса и удаление записей —
      описываются вместе с соответствующими детальными функциональностями.

### Как работает список {#sf-pt-list-flow .collapsed}

На стрелках — требования, которые задают каждый шаг. Подробности, тексты и эталоны — в самих требованиях.

```plantuml
@startuml
hide footbox
actor "Пользователь\n(любая роль справочника)" as User
participant "Экран\nFR-PT-LIST-005" as Screen
participant "API" as Api
database "База данных" as DB

User -> Screen : пункт каталога «Виды изделий»\nFR-PT-LIST-005
Screen -> Api : «Список» GET /api/v1/product-types\nAR-PT-LIST-001
activate Api
alt не аутентифицирован
    Api --> Screen : 401 (AR-001)
else нет ни одной роли справочника
    Api --> Screen : 403 (FR-PT-LIST-004)
    Screen -> User : состояние «Нет доступа»\nUI-G-TABLE-002
else ошибки в параметрах
    Api --> Screen : 400 со всеми ошибками\n(FR-PT-LIST-004)
else параметры корректны
    Api -> DB : отбор по поиску и фильтрам,\nсортировка, страница и total\n(FR-PT-LIST-001, DR-PT-LIST-001)
    DB --> Api : записи
    Api --> Screen : 200, страница
    Screen -> User : таблица и пагинация\nFR-PT-LIST-005
end
deactivate Api

User -> Screen : поиск и фильтры — FR-PT-LIST-006
User -> Screen : сортировка и столбцы — FR-PT-LIST-007
note right of Screen
Каждое изменение поиска, фильтров,
сортировки или страницы —
новый запрос «Список»
end note
@enduml
```


[classifier]: <../../../../methodology/kinds/list.md>
[access]: <../index.md#f-pt-access>
[F-PT]: <../index.md#f-pt>
[design-system]: <../../global/design-system/index.md>
[SF-G-DICT]: <../../global/sf-g-dict/index.md#sf-g-dict>
[SF-G-CATALOG]: <../../global/sf-g-catalog/index.md#sf-g-catalog>
[SF-G-TABLE]: <../../global/sf-g-table/index.md#sf-g-table>
[SF-G-PAG]: <../../global/sf-g-pag/index.md#sf-g-pag>
[SF-G-SORT]: <../../global/sf-g-sort/index.md#sf-g-sort>
[SF-G-SEARCH]: <../../global/sf-g-search/index.md#sf-g-search>
[SF-G-FILTER]: <../../global/sf-g-filter/index.md#sf-g-filter>
[SF-G-COLUMNS]: <../../global/sf-g-columns/index.md#sf-g-columns>
[SF-G-TOAST]: <../../global/sf-g-toast/index.md#sf-g-toast>
