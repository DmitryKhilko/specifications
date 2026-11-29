# Требования к программному продукту {#registry}

<!-- BEGIN GENERATED DASHBOARD — не редактируйте вручную -->

<details class="info dash-info" markdown>
<summary>Статусы функциональностей</summary>

- :lucide-file: бэклог: зафиксированное сырое требование или идея
- :lucide-file-pen-line: анализ: детализация и согласование требования
- :lucide-file-check: готово к разработке: утверждённое требование, готовое к реализации
- :lucide-file-braces: разработка: требование в работе у команды разработки и тестирования
- :lucide-file-text: реализовано: код, связанный с требованием, успешно развёрнут на проде
- :lucide-file-archive: архив: отклонённое или устаревшее требование
- :lucide-file-clock: в работе: только у F: часть её SF уже в работе, но реализованы ещё не все

</details>

## Прогресс по F {#dash-progress .collapsed}

Доля SF, включенных в F, в каждом статусе; SF в архиве не учитываются.

<div class="dash-progress" markdown="block"><div class="dash-progress__row" markdown="block"><div class="dash-progress__title" markdown="span">[Справочник видов изделий](dict-product-type/index.md#f-pt)<small>в работе · 1 SF</small></div><div class="dash-bar"><span class="dash-analysis" style="width:100%" title="анализ: 1"></span></div><div class="dash-progress__done">реализовано <b>0 из 1</b></div></div></div>

<div class="dash-legend"><span class="dash-backlog"><i></i>бэклог</span><span class="dash-analysis"><i></i>анализ</span><span class="dash-ready"><i></i>готово к разработке</span><span class="dash-development"><i></i>разработка</span><span class="dash-released"><i></i>реализовано</span></div>

## Приоритет × статус SF {#dash-priority .collapsed}

Число SF каждого приоритета в каждом статусе.

<table class="dash-matrix"><thead><tr><th>Приоритет</th><th class="dash-backlog"><i></i>бэклог</th><th class="dash-analysis"><i></i>анализ</th><th class="dash-ready"><i></i>готово к разработке</th><th class="dash-development"><i></i>разработка</th><th class="dash-released"><i></i>реализовано</th><th class="dash-archived"><i></i>архив</th><th>Всего</th></tr></thead><tbody><tr><th>must</th><td class="is-empty">—</td><td class="dash-analysis is-value">1</td><td class="is-empty">—</td><td class="is-empty">—</td><td class="is-empty">—</td><td class="is-empty">—</td><td><b>1</b></td></tr><tr><th>should</th><td class="is-empty">—</td><td class="is-empty">—</td><td class="is-empty">—</td><td class="is-empty">—</td><td class="is-empty">—</td><td class="is-empty">—</td><td><b>0</b></td></tr><tr><th>could</th><td class="is-empty">—</td><td class="is-empty">—</td><td class="is-empty">—</td><td class="is-empty">—</td><td class="is-empty">—</td><td class="is-empty">—</td><td><b>0</b></td></tr><tr><th>won&#x27;t</th><td class="is-empty">—</td><td class="is-empty">—</td><td class="is-empty">—</td><td class="is-empty">—</td><td class="is-empty">—</td><td class="is-empty">—</td><td><b>0</b></td></tr><tr class="dash-sum"><th>Всего</th><td>0</td><td>1</td><td>0</td><td>0</td><td>0</td><td>0</td><td>1</td></tr></tbody></table>

## Требует внимания {#dash-attention .collapsed}

Групп с замечаниями: 2, замечаний: 25.

<details class="success dash-check"><summary>SF без функциональных требований (FR)<span class="dash-ok">Замечаний нет</span></summary></details>

<details class="success dash-check"><summary>FR без критериев приёмки<span class="dash-ok">Замечаний нет</span></summary></details>

<details class="success dash-check"><summary>SF без приоритета<span class="dash-ok">Замечаний нет</span></summary></details>

<details class="success dash-check"><summary>Повторяющиеся коды<span class="dash-ok">Замечаний нет</span></summary></details>

<details class="warning dash-check" open markdown>
<summary>Неподтверждённые вопросы и допущения<span class="dash-count">23</span></summary>

- [`DR-PT-001.Q01`](dict-product-type/dr.md#dr-pt-001-questions-assumptions) — вопрос, статус «открыт», решает: владелец справочника (Справочник видов изделий (dr.md))
- [`DR-PT-001.H02`](dict-product-type/dr.md#dr-pt-001-questions-assumptions) — допущение, статус «требует подтверждения», подтверждает: архитектор (Справочник видов изделий (dr.md))
- [`FR-PT-LIST-006.H01`](dict-product-type/sf-list/fr.md#fr-pt-list-006-assumptions) — допущение, статус «требует подтверждения», подтверждает: владелец справочника (Справочник видов изделий → Список (fr.md))
- [`NFR-001.Q01`](global/nfr/nfr.md#nfr-001-questions) — вопрос, статус «открыт», решает: архитектор (Глобальные требования → NFR (nfr.md))
- [`NFR-003.Q01`](global/nfr/nfr.md#nfr-003-questions) — вопрос, статус «открыт», решает: заказчик (Глобальные требования → NFR (nfr.md))
- [`NFR-004.H01`](global/nfr/nfr.md#nfr-004-assumptions) — допущение, статус «требует подтверждения», подтверждает: владелец продукта (Глобальные требования → NFR (nfr.md))
- [`NFR-005.H01`](global/nfr/nfr.md#nfr-005-assumptions) — допущение, статус «требует подтверждения», подтверждает: аналитик (Глобальные требования → NFR (nfr.md))
- [`UI-G-CATALOG-001.H01`](global/sf-g-catalog/ui.md#ui-g-catalog-001-assumptions) — допущение, статус «требует подтверждения», подтверждает: архитектор (Глобальные требования → Каталог справочников (ui.md))
- [`UI-G-CATALOG-001.H02`](global/sf-g-catalog/ui.md#ui-g-catalog-001-assumptions) — допущение, статус «требует подтверждения», подтверждает: владелец продукта (Глобальные требования → Каталог справочников (ui.md))
- [`UI-G-CATALOG-001.H03`](global/sf-g-catalog/ui.md#ui-g-catalog-001-assumptions) — допущение, статус «требует подтверждения», подтверждает: владелец продукта (Глобальные требования → Каталог справочников (ui.md))
- [`UI-G-COLUMNS-001.H01`](global/sf-g-columns/ui.md#ui-g-columns-001-assumptions) — допущение, статус «требует подтверждения», подтверждает: владелец продукта (Глобальные требования → Настройка столбцов таблицы (ui.md))
- [`UI-G-COLUMNS-001.H02`](global/sf-g-columns/ui.md#ui-g-columns-001-assumptions) — допущение, статус «требует подтверждения», подтверждает: архитектор (Глобальные требования → Настройка столбцов таблицы (ui.md))
- [`UI-G-DICT-001.H01`](global/sf-g-dict/ui.md#ui-g-dict-001-assumptions) — допущение, статус «требует подтверждения», подтверждает: архитектор (Глобальные требования → Типовой экран справочника (ui.md))
- [`UI-G-FILTER-001.H01`](global/sf-g-filter/ui.md#ui-g-filter-001-assumptions) — допущение, статус «требует подтверждения», подтверждает: владелец продукта (Глобальные требования → Фильтрация (ui.md))
- [`UI-G-FILTER-001.H02`](global/sf-g-filter/ui.md#ui-g-filter-001-assumptions) — допущение, статус «требует подтверждения», подтверждает: владелец продукта (Глобальные требования → Фильтрация (ui.md))
- [`FR-G-PAG-001.H01`](global/sf-g-pag/fr.md#fr-g-pag-001-assumptions) — допущение, статус «требует подтверждения», подтверждает: владелец продукта (Глобальные требования → Пагинация (fr.md))
- [`UI-G-PAG-001.H01`](global/sf-g-pag/ui.md#ui-g-pag-001-assumptions) — допущение, статус «требует подтверждения», подтверждает: владелец продукта (Глобальные требования → Пагинация (ui.md))
- [`UI-G-TABLE-002.H01`](global/sf-g-table/ui.md#ui-g-table-002-assumptions) — допущение, статус «требует подтверждения», подтверждает: владелец продукта (Глобальные требования → Таблица списка и её состояния (ui.md))
- [`UI-G-TOAST-001.H01`](global/sf-g-toast/ui.md#ui-g-toast-001-assumptions) — допущение, статус «требует подтверждения», подтверждает: владелец продукта (Глобальные требования → Всплывающие уведомления (ui.md))
- [`SR-001.H01`](global/sr/sr.md#sr-001-assumptions) — допущение, статус «требует подтверждения», подтверждает: заказчик (Глобальные требования → SR (sr.md))
- [`SR-002.Q01`](global/sr/sr.md#sr-002-questions) — вопрос, статус «открыт», решает: архитектор (Глобальные требования → SR (sr.md))
- [`SR-002.H01`](global/sr/sr.md#sr-002-assumptions) — допущение, статус «требует подтверждения», подтверждает: архитектор (Глобальные требования → SR (sr.md))
- [`SR-002.H02`](global/sr/sr.md#sr-002-assumptions) — допущение, статус «требует подтверждения», подтверждает: архитектор (Глобальные требования → SR (sr.md))

</details>

<details class="warning dash-check" open markdown>
<summary>Битые ссылки (ведут на несуществующий файл или раздел)<span class="dash-count">2</span></summary>

- [Справочник видов изделий](dict-product-type/index.md#f-pt-deviations): `roles` → `../../business-context/glossary.md#roles`
- [Глобальные требования → SR (sr.md)](global/sr/sr.md#sr-002-assumptions): `roles` → `../../../business-context/glossary.md#roles`

</details>

## Последние изменения {#dash-changes .collapsed}

Записи журналов изменений требований к продукту за последние 10 календарных дней.

<table class="dash-changes"><thead><tr><th>Когда</th><th>Раздел</th><th>Версия</th><th>Файлы</th><th>Редактор</th></tr></thead><tbody><tr><td class="dash-when">29.11.2026 12:57</td><td>Справочник видов изделий</td><td><a href="https://github.com/DmitryKhilko/specifications/commit/ea4f9b2c65687e6e30ac7119e68bd6ee6a5a01a6" target="_blank" rel="noopener">0.00.04</a></td><td>dr.md</td><td>Dmitry Khilko</td></tr><tr><td class="dash-when">29.11.2026 12:54</td><td>Справочник видов изделий</td><td><a href="https://github.com/DmitryKhilko/specifications/commit/caedac19419995964a8a27fabf1274bb24fb173e" target="_blank" rel="noopener">0.00.03</a></td><td>dr.md</td><td>Dmitry Khilko</td></tr><tr><td class="dash-when">29.11.2026 12:39</td><td>Справочник видов изделий</td><td><a href="https://github.com/DmitryKhilko/specifications/commit/cb5dcdd236a765bbf10fc65c05578720367a2fc5" target="_blank" rel="noopener">0.00.02</a></td><td>dr.md</td><td>Dmitry Khilko</td></tr><tr><td class="dash-when">29.11.2026 12:34</td><td>Справочник видов изделий</td><td><a href="https://github.com/DmitryKhilko/specifications/commit/a7724545913e77b9c155cb29ea4c5c17fde2c08c" target="_blank" rel="noopener">0.00.01</a></td><td>dr.md</td><td>Dmitry Khilko</td></tr></tbody></table>

<!-- END GENERATED DASHBOARD -->
