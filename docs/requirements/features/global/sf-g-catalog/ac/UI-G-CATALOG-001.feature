# language: ru
@UI-G-CATALOG-001 @SF-G-CATALOG
Функционал: Экран каталога справочников

  Предыстория:
    Дано пользователь с ролью "ais" открыл экран "Справочники"

  @ui
  Сценарий: Ничего не найдено и очистка поиска
    Когда пользователь вводит "Диадема" в "dict-catalog-search"
    Тогда виден "dict-catalog-not-found"
    И "dict-catalog-not-found" содержит текст "Ничего не найдено"
    Когда пользователь нажимает клавишу "Escape"
    Тогда не виден "dict-catalog-not-found"
    И "dict-catalog-search" имеет значение ""

  @ui
  Сценарий: Навигация по группам
    Когда пользователь нажимает "dict-catalog-nav-item" с data-group "metals"
    Тогда "dict-catalog-nav-item" с data-group "metals" имеет атрибут "aria-current" = "true"

  @ui @NFR @a11y
  Сценарий: Доступность экрана каталога
    Тогда проверка axe-core не находит нарушений уровней A и AA
