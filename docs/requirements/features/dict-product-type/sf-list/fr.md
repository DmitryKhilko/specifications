# ФУНКЦИОНАЛЬНЫЕ ТРЕБОВАНИЯ {#fr}

`FR-PT-LIST-001` и `004` описывают операцию «Список» (API), `005`–`007` — экран списка. Общие правила пагинации,
поиска, сортировки и фильтрации заданы в глобальных функциональностях [SF-G-PAG][], [SF-G-SEARCH][], [SF-G-SORT][],
[SF-G-FILTER][] и здесь не повторяются. Критерии приёмки опираются на [тестовый набор][fixture] справочника.

Типовой текст `FR-PT-LIST-001`, `004` и `AR-PT-LIST-001` (между маркерами) и типовые сценарии формирует движок по
[описанию вида LIST][kind]: права, порядок проверок, границы и типы параметров, сочетания — по
[правилам тест-дизайна][td], поведение подключённых глобальных функциональностей — из их шаблонов
([правила][templates]). Вручную здесь — только то, что задаёт справочник.
Требования `FR-PT-LIST-002`, `003` и `009` объединены в `FR-PT-LIST-001`; их ID повторно не используются.
Выделение записей (`FR-PT-LIST-008`) вернётся вместе с удалением записей; ID зарезервирован.

## FR-PT-LIST-001. Получение страницы списка видов изделий {#fr-pt-list-001 .collapsed}

<!-- BEGIN GENERATED LIST FR-001 — типовой текст вида, вручную не редактируйте -->

- **Использует**: [DR-PT-LIST-001][], [AR-PT-LIST-001][], [FR-G-PAG-001][], [FR-G-SEARCH-001][], [FR-G-FILTER-001][],
[FR-G-SORT-001][]
- **Описание**: Система возвращает страницу записей и общее количество записей, которые удовлетворяют условиям запроса:
поиску, фильтрам и сортировке.
- **Условие**: Пользователь аутентифицирован и имеет право просмотра по [матрице прав][access], параметры запроса
проходят проверки [FR-PT-LIST-004][].
- **Результат**:
    - Система отбирает записи по поиску и фильтрам из [DR-PT-LIST-001][]; все условия объединяются по «и».
    - Система упорядочивает записи по полю сортировки по правилам сравнения [DR-PT-LIST-001][], без сортировки — в
      порядке по умолчанию.
    - Система возвращает страницу и `total` по [FR-G-PAG-001][]; каждая запись — в общем представлении [AR-PT-001][].
    - Система не меняет данные; чтение в журнал аудита не записывается ([NFR-003][]).

<!-- END GENERATED LIST FR-001 -->

- **Показатели (NFR)**: Время ответа: 95-й процентиль — не более 500 мс, максимум — не более 1000 мс при 10 000
записях, любой допустимой комбинации параметров и 1000 последовательных запросов по условиям [NFR-001][].
- **Особенности**:
    - Записи со статусом «Не действует» входят в список, если не задан фильтр `is_active`.

### Эталоны {#fr-pt-list-001-examples .collapsed}

Ювелирные изделия, созданные 18–19.11.2026 по UTC+3, по возрастанию даты создания. Параметры запроса:

```json
--8<-- "requirements/features/dict-product-type/sf-list/api/AR-PT-LIST-001.request.json"
```

Ответ `200 OK`:

```json
--8<-- "requirements/features/dict-product-type/sf-list/api/AR-PT-LIST-001.response.200.json"
```

Ничего не найдено — параметры:

```json
--8<-- "requirements/features/dict-product-type/sf-list/api/AR-PT-LIST-001.request.not-found.json"
```

Ответ `200 OK` — пустая страница:

```json
--8<-- "requirements/features/dict-product-type/sf-list/api/AR-PT-LIST-001.response.200.empty.json"
```

### Параметры сочетаний {#fr-pt-list-001-combinations .collapsed}

- **Параметры**: search, product_group, default_streak_count, is_active, created_at_from, sort_by, sort_order,
  page_size
- **Ядро**: sort_by

### Критерии приёмки (AC) {#fr-pt-list-001-ac .collapsed}

```gherkin
--8<-- "requirements/features/dict-product-type/sf-list/ac/FR-PT-LIST-001.feature"
```

## FR-PT-LIST-004. Отказ в получении списка видов изделий {#fr-pt-list-004 .collapsed}

<!-- BEGIN GENERATED LIST FR-004 — типовой текст вида, вручную не редактируйте -->

- **Использует**: [AR-001][], [AR-PT-LIST-001][], [DR-PT-LIST-001][]
- **Описание**: Система отклоняет запрос списка, если пользователь не аутентифицирован, не имеет права просмотра или
параметры запроса некорректны. При отказе страница не возвращается.
- **Порядок проверок**: по [AR-001][]; ответ — по первой непройденной проверке:
    1. Аутентификация — `401`.
    2. Право просмотра по [матрице прав][access] — `403`.
    3. Параметры по схеме `AR-PT-LIST-001.request.schema.json` и правилам подключённых глобальных функциональностей —
       `400` со всеми найденными ошибками в порядке параметров схемы. `sort_by` принимает только поля с «Да» в столбце
       «Сортировка» [DR-PT-LIST-001][]; параметр вне схемы — `UNKNOWN_PARAMETER`.
- Коды ответов и эталоны отказов — в [AR-PT-LIST-001][]; ответы `401`, `403` и `500` общие для всех операций.

<!-- END GENERATED LIST FR-004 -->

### Эталоны {#fr-pt-list-004-examples .collapsed}

Параметры нарушают сразу несколько проверок: номер страницы меньше 1, недопустимый размер страницы, неизвестные поле
и направление сортировки, недопустимый тип изделия, нецелое количество оттисков, перевёрнутый период и лишний
параметр.

```json
--8<-- "requirements/features/dict-product-type/sf-list/api/AR-PT-LIST-001.request.invalid.json"
```

Ответ `400 Bad Request`:

```json
--8<-- "requirements/features/dict-product-type/sf-list/api/AR-PT-LIST-001.response.400.json"
```

### Критерии приёмки (AC) {#fr-pt-list-004-ac .collapsed}

```gherkin
--8<-- "requirements/features/dict-product-type/sf-list/ac/FR-PT-LIST-004.feature"
```

## FR-PT-LIST-005. Экран списка видов изделий {#fr-pt-list-005 .collapsed}

- **Использует**: [FR-PT-LIST-001][], [FR-PT-LIST-004][], [AR-PT-LIST-001][], [UI-G-DICT-001][], [UI-G-CATALOG-001][],
[UI-G-TABLE-001][], [UI-G-TABLE-002][], [UI-G-PAG-001][], [NFR-005][]
- **Описание**: Система показывает экран «Виды изделий» по шаблону экрана справочника [UI-G-DICT-001][]: таблица
записей с пагинацией и состояниями. Здесь — только значения справочника; поведение блоков — в глобальных
требованиях.
- **Условие**: Пользователь аутентифицирован и имеет право просмотра по [матрице прав][access].
- **Результат**: Пользователь видит первую страницу из 10 записей в порядке по умолчанию без поиска, фильтров и
сортировки, если адрес экрана не содержит условий.
- **Показатели (NFR)**: По [UI-G-DICT-001][] при 10 000 записях и ответе API в пределах показателя
[FR-PT-LIST-001][].

### Экран {#fr-pt-list-005-screen .collapsed}

- **Название**: «Виды изделий» (хлебные крошки, заголовок `pt-list-title`).
- **Описание в каталоге**: «Типы изделий, количество натиров и наложенных оттисков.» (каталог и экран,
  `pt-list-description`).
- **Пункт каталога**: `dict-catalog-item-product-type` в группе «Металлы и изделия» ([UI-G-CATALOG-001][]).
- **Адрес экрана**: `/dictionaries/product-types` (`UI-G-DICT-001.H01`).
- **Приставка `data-testid`**: `pt` ([NFR-005][]).
- **Объект в тексте «Нет доступа»**: «справочника» ([UI-G-TABLE-002][]).

### Таблица {#fr-pt-list-005-table .collapsed}

Таблица `pt-list-table` — по [UI-G-TABLE-001][]. Столбцы слева направо, все видимы по умолчанию:

| № | Заголовок | `data-field` | Формат |
| :--- | :--- | :--- | :--- |
| 1 | Наименование | `name_nominative` | Текст |
| 2 | Тип изделия | `product_group` | Название типа из [DR-PT-001][] |
| 3 | Базовое кол-во натиров | `default_streak_count` | Десятичное число |
| 4 | Кол-во натиров для золотых изделий оптовой торговли | `wholesale_gold_streak_count` | Десятичное число |
| 5 | Кол-во наложенных оттисков | `stamp_impressions_count` | Целое число |
| 6 | Статус | `is_active` | Бейдж «ДЕЙСТВУЕТ» (`true`) или «НЕ ДЕЙСТВУЕТ» (`false`) |
| 7 | Создано | `created_at` | Дата и время |
| 8 | Изменено | `updated_at` | Дата и время |

- **Десятичное число**: разделитель — запятая, незначащие нули не показываются: `2`, `0,5`, `1,25`.
- **Дата и время**: `ДД.ММ.ГГГГ ЧЧ:ММ:СС` в часовом поясе браузера ([NFR-004][]).
- Все поля обязательны, поэтому пустых ячеек нет.

Панель пагинации — по [UI-G-PAG-001][], размер страницы по умолчанию — 10. Состояния таблицы (загрузка, пусто,
ничего не найдено, ошибка, нет доступа) — по [UI-G-TABLE-002][]; ответ `401` — по [AR-001][].

### Критерии приёмки (AC) {#fr-pt-list-005-ac .collapsed}

```gherkin
--8<-- "requirements/features/dict-product-type/sf-list/ac/FR-PT-LIST-005.feature"
```

## FR-PT-LIST-006. Поиск и фильтры на экране списка {#fr-pt-list-006 .collapsed}

- **Использует**: [FR-PT-LIST-001][], [DR-PT-LIST-001][], [UI-G-SEARCH-001][], [UI-G-FILTER-001][],
[UI-G-FILTER-002][]
- **Описание**: Экран подключает поле поиска [UI-G-SEARCH-001][], кнопку и панель фильтров [UI-G-FILTER-001][] и
чипы [UI-G-FILTER-002][]; здесь — поля, подписи и тексты справочника.
- **Условие**: Открыт экран списка ([FR-PT-LIST-005][]).
- **Результат**: Таблица показывает только записи, у которых наименование содержит строку поиска и которые
удовлетворяют всем применённым фильтрам.
- **Показатели (NFR)**: По [UI-G-SEARCH-001][] и [UI-G-FILTER-001][] при ответе API в пределах показателя
[FR-PT-LIST-001][].

### Поиск {#fr-pt-list-006-search .collapsed}

- **Поле поиска**: `pt-list-search`, плейсхолдер и `aria-label` «Поиск по наименованию».
- Длина строки, очистка, «Ничего не найдено» и сброс — по [UI-G-SEARCH-001][].

### Поля фильтра {#fr-pt-list-006-fields .collapsed}

Поля панели `pt-filter-popover` в порядке вывода. Вид условия и допустимые значения — по [DR-PT-LIST-001][] и схеме
запроса; подпись поля — заголовок столбца таблицы [FR-PT-LIST-005][].

| Подпись | `data-testid` | `data-field` | Компонент | Шаг стрелок |
| :--- | :--- | :--- | :--- | :--- |
| Тип изделия | `pt-filter-product-group` | `product_group` | Select | — |
| Базовое кол-во натиров | `pt-filter-default-streak-count` | `default_streak_count` | NumberInput | 0,5 |
| Кол-во натиров для золотых изделий оптовой торговли | `pt-filter-wholesale-gold-streak-count` | `wholesale_gold_streak_count` | NumberInput | 0,5 |
| Кол-во наложенных оттисков | `pt-filter-stamp-impressions-count` | `stamp_impressions_count` | NumberInput | 1 |
| Статус | `pt-filter-is-active` | `is_active` | Select | — |
| Создано | `pt-filter-created-at` | `created_at` | DateRangeInput | — |
| Изменено | `pt-filter-updated-at` | `updated_at` | DateRangeInput | — |

- **Пункты выбора** `pt-filter-option`: для типа — `data-value` `JEWELRY`, `WEIGHT_PRODUCTS`, `WATCH_CASES` с
  названиями типов в порядке номеров [DR-PT-001][]; для статуса — `true` «Действует», `false` «Не действует».
- **Текст ошибки верхней границы числа**: «Значение должно быть не больше 999,99».
- **Значение в чипе**: в формате таблицы экрана, например «Тип изделия: Ювелирные изделия», «Базовое кол-во натиров:
  0,5», «Статус: Действует», «Создано: 18.11.2026 00:00:00 — 19.11.2026 23:59:59».

### Критерии приёмки (AC) {#fr-pt-list-006-ac .collapsed}

```gherkin
--8<-- "requirements/features/dict-product-type/sf-list/ac/FR-PT-LIST-006.feature"
```

### Допущения {#fr-pt-list-006-assumptions .collapsed}

- **FR-PT-LIST-006.H01**
    - **Статус**: требует подтверждения
    - **Подтверждает**: владелец справочника
    - **Допущение**: Подпись фильтра «Натиры для золотых изделий» со скриншота заменена полной подписью столбца
      «Кол-во натиров для золотых изделий оптовой торговли», как рекомендует дизайн-система.

## FR-PT-LIST-007. Сортировка и настройка столбцов на экране списка {#fr-pt-list-007 .collapsed}

- **Использует**: [FR-PT-LIST-001][], [DR-PT-LIST-001][], [UI-G-SORT-001][], [UI-G-COLUMNS-001][]
- **Описание**: Экран подключает сортировку по заголовку столбца [UI-G-SORT-001][] и настройку видимости столбцов
[UI-G-COLUMNS-001][].
- **Условие**: Открыт экран списка ([FR-PT-LIST-005][]).
- **Результат**: Список упорядочен по одному столбцу или в порядке по умолчанию; таблица показывает выбранные
столбцы.
- **Показатели (NFR)**: По [UI-G-SORT-001][] и [UI-G-COLUMNS-001][].

### Сортировка и столбцы {#fr-pt-list-007-settings .collapsed}

- **Сортировка**: кнопка `pt-list-sort` с `data-field` — в заголовке каждого столбца данных, у которого в
  [DR-PT-LIST-001][] в столбце «Сортировка» стоит «Да».
- **Столбцы**: скрыть можно любой из восьми столбцов данных таблицы [FR-PT-LIST-005][]; столбец флажков в перечень
  не входит. Ключ хранения выбора — `pt-list-columns`.

### Критерии приёмки (AC) {#fr-pt-list-007-ac .collapsed}

```gherkin
--8<-- "requirements/features/dict-product-type/sf-list/ac/FR-PT-LIST-007.feature"
```

## AR-PT-LIST-001. Получение списка видов изделий (API) {#ar-pt-list-001 .collapsed}

<!-- BEGIN GENERATED LIST AR-001 — типовой текст вида, вручную не редактируйте -->

- **Использует**: [AR-001][], [AR-PT-001][], [DR-PT-LIST-001][]
- **Операция**: «Список» — `GET /api/v1/product-types`. Общие правила форматов, аутентификации и ошибок — в [AR-001][].
- **Параметры**: только в строке запроса, все необязательны; схема `AR-PT-LIST-001.request.schema.json` (ниже). Общие
определения `page`, `page_size`, `search`, `sort_order` и конверта ответа — в `global/api/list.schema.json`.

### Ответы {#ar-pt-list-001-responses .collapsed}

| Код ответа | Когда | Эталон |
| :--- | :--- | :--- |
| `200` | Страница получена ([FR-PT-LIST-001][]) | [файл](api/AR-PT-LIST-001.response.200.json) |
| `400` | Ошибки в параметрах ([FR-PT-LIST-004][]) | [файл](api/AR-PT-LIST-001.response.400.json) |
| `401` | Пользователь не аутентифицирован ([AR-001][]) | [файл](../../global/api/error.401.json) |
| `403` | Нет права просмотра ([FR-PT-LIST-004][]) | [файл](../../global/api/error.403.json) |
| `500` | Внутренняя ошибка ([AR-001][]) | [файл](../../global/api/error.500.json) |

Тело ответа `200` — по схеме `AR-PT-LIST-001.response.200.schema.json`: конверт страницы, записи — по общей схеме записи
([AR-PT-001][]). Тела ответов с ошибками — по схеме `error.response.schema.json` ([AR-001][]); в `details[].field` — имя
параметра.

### Схема параметров запроса {#ar-pt-list-001-request-schema .collapsed}

```json
--8<-- "requirements/features/dict-product-type/sf-list/api/AR-PT-LIST-001.request.schema.json"
```

### Схема ответа 200 {#ar-pt-list-001-response-200-schema .collapsed}

```json
--8<-- "requirements/features/dict-product-type/sf-list/api/AR-PT-LIST-001.response.200.schema.json"
```

<!-- END GENERATED LIST AR-001 -->

Пример строки запроса для эталона `AR-PT-LIST-001.request.json`:

```text
GET /api/v1/product-types?page=1&page_size=10&product_group=JEWELRY
    &created_at_from=2026-11-17T21%3A00%3A00Z&created_at_to=2026-11-19T20%3A59%3A00Z
    &sort_by=created_at&sort_order=asc
```

## Типовые сценарии {#typical-scenarios .collapsed}

Сценарии сформированы движком по требованиям и вручную не правятся.

Сценарии API по правилам тест-дизайна вида LIST:

```gherkin
--8<-- "requirements/features/dict-product-type/sf-list/ac/sf-list.generated.feature"
```

Сценарии подключённых глобальных функциональностей:

```gherkin
--8<-- "requirements/features/dict-product-type/sf-list/ac/sf-list.global.generated.feature"
```


[fixture]: <../dr.md#dr-pt-001-fixture>
[td]: <../../../../methodology/test-design.md#by-sf-type>
[kind]: <../../../../methodology/kinds/list.md>
[templates]: <../../../../methodology/test-design.md#templates>
[access]: <../index.md#f-pt-access>
[DR-PT-LIST-001]: <dr.md#dr-pt-list-001>
[FR-PT-LIST-001]: <#fr-pt-list-001>
[FR-PT-LIST-004]: <#fr-pt-list-004>
[FR-PT-LIST-005]: <#fr-pt-list-005>
[AR-PT-LIST-001]: <#ar-pt-list-001>
[DR-PT-001]: <../dr.md#dr-pt-001>
[AR-PT-001]: <../ar.md#ar-pt-001>
[AR-001]: <../../global/ar/ar.md#ar-001>
[NFR-001]: <../../global/nfr/nfr.md#nfr-001>
[NFR-004]: <../../global/nfr/nfr.md#nfr-004>
[NFR-005]: <../../global/nfr/nfr.md#nfr-005>
[SF-G-PAG]: <../../global/sf-g-pag/index.md#sf-g-pag>
[SF-G-SORT]: <../../global/sf-g-sort/index.md#sf-g-sort>
[SF-G-SEARCH]: <../../global/sf-g-search/index.md#sf-g-search>
[SF-G-FILTER]: <../../global/sf-g-filter/index.md#sf-g-filter>
[FR-G-PAG-001]: <../../global/sf-g-pag/fr.md#fr-g-pag-001>
[FR-G-SORT-001]: <../../global/sf-g-sort/fr.md#fr-g-sort-001>
[FR-G-SEARCH-001]: <../../global/sf-g-search/fr.md#fr-g-search-001>
[FR-G-FILTER-001]: <../../global/sf-g-filter/fr.md#fr-g-filter-001>
[UI-G-PAG-001]: <../../global/sf-g-pag/ui.md#ui-g-pag-001>
[UI-G-SORT-001]: <../../global/sf-g-sort/ui.md#ui-g-sort-001>
[UI-G-SEARCH-001]: <../../global/sf-g-search/ui.md#ui-g-search-001>
[UI-G-FILTER-001]: <../../global/sf-g-filter/ui.md#ui-g-filter-001>
[UI-G-FILTER-002]: <../../global/sf-g-filter/ui.md#ui-g-filter-002>
[UI-G-COLUMNS-001]: <../../global/sf-g-columns/ui.md#ui-g-columns-001>
[UI-G-DICT-001]: <../../global/sf-g-dict/ui.md#ui-g-dict-001>
[UI-G-CATALOG-001]: <../../global/sf-g-catalog/ui.md#ui-g-catalog-001>
[UI-G-TABLE-001]: <../../global/sf-g-table/ui.md#ui-g-table-001>
[UI-G-TABLE-002]: <../../global/sf-g-table/ui.md#ui-g-table-002>
[NFR-003]: <../../global/nfr/nfr.md#nfr-003>
