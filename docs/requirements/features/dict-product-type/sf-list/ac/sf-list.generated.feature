# Сформировано движком rms-engine (generate.py) по требованиям: вручную не редактировать.
# language: ru
@SF-PT-LIST @AR-PT-LIST-001
Функционал: Типовые сценарии SF-PT-LIST (вид LIST)

  @api @TD-ACCESS @FR-PT-LIST-001
  Структура сценария: Роль с правом просмотра получает список
    Дано в справочнике записи из файла "PT.fixture.json"
    И аутентифицированный пользователь с ролью "<роль>"
    Когда он вызывает операцию "Список"
    Тогда код ответа равен 200

    Примеры:
      | роль  |
      | ais   |
      | pgipn |
      | sgipn |
      | igipn |
      | pko   |
      | psh   |

  @api @TD-ACCESS @FR-PT-LIST-004
  Сценарий: Пользователь без ролей подсистемы получает отказ
    Дано аутентифицированный пользователь без ролей подсистемы
    Когда он вызывает операцию "Список"
    Тогда код ответа равен 403
    И тело ответа равно содержимому файла "error.403.json"

  @api @TD-ORDER @FR-PT-LIST-004
  Сценарий: Аутентификация проверяется раньше параметров
    Дано пользователь без аутентификации
    Когда он вызывает операцию "Список" с параметрами из файла "AR-PT-LIST-001.request.invalid.json"
    Тогда код ответа равен 401
    И тело ответа равно содержимому файла "error.401.json"

  @api @TD-ORDER @FR-PT-LIST-004
  Сценарий: Право просмотра проверяется раньше параметров
    Дано аутентифицированный пользователь без ролей подсистемы
    Когда он вызывает операцию "Список" с параметрами из файла "AR-PT-LIST-001.request.invalid.json"
    Тогда код ответа равен 403
    И тело ответа равно содержимому файла "error.403.json"

  @api @FR-PT-LIST-001
  Структура сценария: Допустимое значение параметра
    Дано в справочнике записи из файла "PT.fixture.json"
    И аутентифицированный пользователь с ролью "ais"
    Когда он вызывает операцию "Список" с параметром "<параметр>" = <значение>
    Тогда код ответа равен 200
    И каждая запись в ответе удовлетворяет параметрам запроса

    @TD-BVA-NUM
    Примеры:
      | параметр                    | значение   |
      | page                        | 1          |
      | default_streak_count        | 0.01       |
      | default_streak_count        | 500        |
      | default_streak_count        | 999.99     |
      | wholesale_gold_streak_count | 0.01       |
      | wholesale_gold_streak_count | 500        |
      | wholesale_gold_streak_count | 999.99     |
      | stamp_impressions_count     | 1          |
      | stamp_impressions_count     | 1073741824 |
      | stamp_impressions_count     | 2147483647 |

    @TD-EP-ENUM
    Примеры:
      | параметр      | значение                      |
      | page_size     | 10                            |
      | page_size     | 25                            |
      | page_size     | 50                            |
      | page_size     | 100                           |
      | sort_by       | "name_nominative"             |
      | sort_by       | "product_group"               |
      | sort_by       | "default_streak_count"        |
      | sort_by       | "wholesale_gold_streak_count" |
      | sort_by       | "stamp_impressions_count"     |
      | sort_by       | "is_active"                   |
      | sort_by       | "created_at"                  |
      | sort_by       | "updated_at"                  |
      | product_group | "JEWELRY"                     |
      | product_group | "WEIGHT_PRODUCTS"             |
      | product_group | "WATCH_CASES"                 |

    @TD-BVA-STR
    Примеры:
      | параметр | значение    |
      | search   | строка(1)   |
      | search   | строка(75)  |
      | search   | строка(150) |

    @TD-EP-TYPE
    Примеры:
      | параметр        | значение               |
      | is_active       | false                  |
      | is_active       | true                   |
      | created_at_from | "2026-01-01T00:00:00Z" |
      | created_at_to   | "2026-01-01T00:00:00Z" |
      | updated_at_from | "2026-01-01T00:00:00Z" |
      | updated_at_to   | "2026-01-01T00:00:00Z" |

  @api @FR-PT-LIST-004
  Структура сценария: Недопустимое значение параметра
    Дано аутентифицированный пользователь с ролью "ais"
    Когда он вызывает операцию "Список" с параметром "<параметр>" = <значение>
    Тогда код ответа равен 400
    И тело ответа содержит только ошибку с полем "<параметр>" и кодом "<код>"

    @TD-BVA-NUM
    Примеры:
      | параметр                    | значение   | код           |
      | page                        | 0          | OUT_OF_RANGE  |
      | page                        | 1.5        | INVALID_TYPE  |
      | default_streak_count        | 0          | OUT_OF_RANGE  |
      | default_streak_count        | 1000       | OUT_OF_RANGE  |
      | default_streak_count        | 500.005    | INVALID_SCALE |
      | wholesale_gold_streak_count | 0          | OUT_OF_RANGE  |
      | wholesale_gold_streak_count | 1000       | OUT_OF_RANGE  |
      | wholesale_gold_streak_count | 500.005    | INVALID_SCALE |
      | stamp_impressions_count     | 0          | OUT_OF_RANGE  |
      | stamp_impressions_count     | 2147483648 | OUT_OF_RANGE  |
      | stamp_impressions_count     | 1.5        | INVALID_TYPE  |

    @TD-EP-TYPE
    Примеры:
      | параметр                    | значение     | код            |
      | page                        | "abc"        | INVALID_TYPE   |
      | default_streak_count        | "abc"        | INVALID_TYPE   |
      | wholesale_gold_streak_count | "abc"        | INVALID_TYPE   |
      | stamp_impressions_count     | "abc"        | INVALID_TYPE   |
      | is_active                   | "yes"        | INVALID_TYPE   |
      | created_at_from             | "23.11.2026" | INVALID_FORMAT |
      | created_at_to               | "23.11.2026" | INVALID_FORMAT |
      | updated_at_from             | "23.11.2026" | INVALID_FORMAT |
      | updated_at_to               | "23.11.2026" | INVALID_FORMAT |

    @TD-EP-ENUM
    Примеры:
      | параметр      | значение  | код           |
      | page_size     | 101       | INVALID_VALUE |
      | sort_by       | "INVALID" | INVALID_VALUE |
      | product_group | "INVALID" | INVALID_VALUE |

    @TD-BVA-STR
    Примеры:
      | параметр | значение    | код      |
      | search   | строка(151) | TOO_LONG |

    @TD-EP-EXTRA
    Примеры:
      | параметр          | значение | код                 |
      | unknown_parameter | 1        | UNKNOWN_PARAMETER   |
      | sort_order        | "asc"    | INVALID_COMBINATION |

  @api @TD-EP-ENUM @FR-PT-LIST-001
  Структура сценария: Допустимое значение sort_order
    Дано в справочнике записи из файла "PT.fixture.json"
    И аутентифицированный пользователь с ролью "ais"
    Когда он вызывает операцию "Список" с параметрами:
      | sort_by    | "name_nominative" |
      | sort_order | <значение>        |
    Тогда код ответа равен 200

    Примеры:
      | значение |
      | "asc"    |
      | "desc"   |

  @api @TD-EP-ENUM @FR-PT-LIST-004
  Сценарий: Недопустимое значение sort_order
    Дано аутентифицированный пользователь с ролью "ais"
    Когда он вызывает операцию "Список" с параметрами:
      | sort_by    | "name_nominative" |
      | sort_order | "INVALID"         |
    Тогда код ответа равен 400
    И тело ответа содержит только ошибку с полем "sort_order" и кодом "INVALID_VALUE"

  @api @TD-EP-TYPE @FR-PT-LIST-001
  Сценарий: Значение page по умолчанию
    Дано в справочнике записи из файла "PT.fixture.json"
    И аутентифицированный пользователь с ролью "ais"
    Когда он вызывает операцию "Список"
    Тогда код ответа равен 200
    И в теле ответа "page" равно 1

  @api @TD-EP-TYPE @FR-PT-LIST-001
  Сценарий: Значение page_size по умолчанию
    Дано в справочнике записи из файла "PT.fixture.json"
    И аутентифицированный пользователь с ролью "ais"
    Когда он вызывает операцию "Список"
    Тогда код ответа равен 200
    И в теле ответа "page_size" равно 10

  # Сочетаний всего: 3456; @each — 8, @pairwise — 31; остальные (@full) строятся ключом --full
  @api @TD-PAIRWISE @FR-PT-LIST-001
  Структура сценария: Сочетания параметров
    Дано в справочнике записи из файла "PT.fixture.json"
    И аутентифицированный пользователь с ролью "ais"
    Когда он вызывает операцию "Список" с параметрами:
      | search               | <search>               |
      | product_group        | <product_group>        |
      | default_streak_count | <default_streak_count> |
      | is_active            | <is_active>            |
      | created_at_from      | <created_at_from>      |
      | sort_by              | <sort_by>              |
      | sort_order           | <sort_order>           |
      | page_size            | <page_size>            |
    Тогда код ответа равен 200
    И каждая запись в ответе удовлетворяет параметрам запроса
    И в теле ответа записи "items" упорядочены по <sort_by> <порядок>

    @each
    Примеры:
      | search      | product_group     | default_streak_count | is_active | created_at_from        | sort_by                       | sort_order | page_size | порядок        |
      | строка(1)   | "JEWELRY"         | 0.01                 | false     | "2026-01-01T00:00:00Z" | "name_nominative"             | "asc"      | 10        | по возрастанию |
      | строка(1)   | "JEWELRY"         | 0.01                 | false     | "2026-01-01T00:00:00Z" | "wholesale_gold_streak_count" | "asc"      | 100       | по возрастанию |
      | строка(1)   | "JEWELRY"         | 0.01                 | false     | "2026-01-01T00:00:00Z" | "stamp_impressions_count"     | "asc"      | 10        | по возрастанию |
      | строка(1)   | "JEWELRY"         | 0.01                 | false     | "2026-01-01T00:00:00Z" | "is_active"                   | "asc"      | 10        | по возрастанию |
      | строка(1)   | "JEWELRY"         | 0.01                 | false     | "2026-01-01T00:00:00Z" | "created_at"                  | "asc"      | 10        | по возрастанию |
      | строка(1)   | "JEWELRY"         | 0.01                 | false     | "2026-01-01T00:00:00Z" | "updated_at"                  | "asc"      | 10        | по возрастанию |
      | строка(75)  | "WEIGHT_PRODUCTS" | 500                  | true      | "2026-01-01T00:00:00Z" | "product_group"               | "desc"     | 25        | по убыванию    |
      | строка(150) | "WATCH_CASES"     | 999.99               | false     | "2026-01-01T00:00:00Z" | "default_streak_count"        | "asc"      | 50        | по возрастанию |

    @pairwise
    Примеры:
      | search      | product_group     | default_streak_count | is_active | created_at_from        | sort_by                       | sort_order | page_size | порядок        |
      | строка(1)   | "JEWELRY"         | 0.01                 | false     | "2026-01-01T00:00:00Z" | "name_nominative"             | "asc"      | 100       | по возрастанию |
      | строка(1)   | "JEWELRY"         | 0.01                 | false     | "2026-01-01T00:00:00Z" | "product_group"               | "asc"      | 50        | по возрастанию |
      | строка(1)   | "JEWELRY"         | 0.01                 | false     | "2026-01-01T00:00:00Z" | "default_streak_count"        | "asc"      | 100       | по возрастанию |
      | строка(1)   | "JEWELRY"         | 0.01                 | false     | "2026-01-01T00:00:00Z" | "wholesale_gold_streak_count" | "asc"      | 50        | по возрастанию |
      | строка(1)   | "JEWELRY"         | 0.01                 | false     | "2026-01-01T00:00:00Z" | "stamp_impressions_count"     | "asc"      | 25        | по возрастанию |
      | строка(1)   | "JEWELRY"         | 0.01                 | false     | "2026-01-01T00:00:00Z" | "is_active"                   | "asc"      | 100       | по возрастанию |
      | строка(1)   | "JEWELRY"         | 0.01                 | false     | "2026-01-01T00:00:00Z" | "created_at"                  | "asc"      | 50        | по возрастанию |
      | строка(1)   | "JEWELRY"         | 0.01                 | false     | "2026-01-01T00:00:00Z" | "updated_at"                  | "asc"      | 50        | по возрастанию |
      | строка(1)   | "JEWELRY"         | 0.01                 | true      | "2026-01-01T00:00:00Z" | "default_streak_count"        | "asc"      | 25        | по возрастанию |
      | строка(1)   | "JEWELRY"         | 0.01                 | true      | "2026-01-01T00:00:00Z" | "is_active"                   | "desc"     | 50        | по убыванию    |
      | строка(1)   | "JEWELRY"         | 500                  | false     | "2026-01-01T00:00:00Z" | "stamp_impressions_count"     | "desc"     | 100       | по убыванию    |
      | строка(1)   | "WEIGHT_PRODUCTS" | 0.01                 | false     | "2026-01-01T00:00:00Z" | "wholesale_gold_streak_count" | "desc"     | 10        | по убыванию    |
      | строка(1)   | "WEIGHT_PRODUCTS" | 500                  | true      | "2026-01-01T00:00:00Z" | "product_group"               | "desc"     | 25        | по убыванию    |
      | строка(1)   | "WATCH_CASES"     | 0.01                 | false     | "2026-01-01T00:00:00Z" | "updated_at"                  | "asc"      | 100       | по возрастанию |
      | строка(1)   | "WATCH_CASES"     | 999.99               | true      | "2026-01-01T00:00:00Z" | "created_at"                  | "asc"      | 10        | по возрастанию |
      | строка(75)  | "JEWELRY"         | 0.01                 | false     | "2026-01-01T00:00:00Z" | "product_group"               | "asc"      | 100       | по возрастанию |
      | строка(75)  | "JEWELRY"         | 500                  | false     | "2026-01-01T00:00:00Z" | "created_at"                  | "asc"      | 25        | по возрастанию |
      | строка(75)  | "JEWELRY"         | 500                  | true      | "2026-01-01T00:00:00Z" | "updated_at"                  | "desc"     | 10        | по убыванию    |
      | строка(75)  | "WEIGHT_PRODUCTS" | 0.01                 | true      | "2026-01-01T00:00:00Z" | "stamp_impressions_count"     | "asc"      | 50        | по возрастанию |
      | строка(75)  | "WEIGHT_PRODUCTS" | 999.99               | false     | "2026-01-01T00:00:00Z" | "is_active"                   | "asc"      | 10        | по возрастанию |
      | строка(75)  | "WEIGHT_PRODUCTS" | 999.99               | true      | "2026-01-01T00:00:00Z" | "name_nominative"             | "desc"     | 25        | по убыванию    |
      | строка(75)  | "WATCH_CASES"     | 500                  | false     | "2026-01-01T00:00:00Z" | "wholesale_gold_streak_count" | "asc"      | 25        | по возрастанию |
      | строка(75)  | "WATCH_CASES"     | 999.99               | false     | "2026-01-01T00:00:00Z" | "default_streak_count"        | "desc"     | 50        | по убыванию    |
      | строка(150) | "JEWELRY"         | 999.99               | true      | "2026-01-01T00:00:00Z" | "wholesale_gold_streak_count" | "asc"      | 100       | по возрастанию |
      | строка(150) | "WEIGHT_PRODUCTS" | 0.01                 | false     | "2026-01-01T00:00:00Z" | "created_at"                  | "desc"     | 100       | по убыванию    |
      | строка(150) | "WEIGHT_PRODUCTS" | 500                  | false     | "2026-01-01T00:00:00Z" | "default_streak_count"        | "asc"      | 10        | по возрастанию |
      | строка(150) | "WEIGHT_PRODUCTS" | 999.99               | false     | "2026-01-01T00:00:00Z" | "updated_at"                  | "asc"      | 25        | по возрастанию |
      | строка(150) | "WATCH_CASES"     | 500                  | false     | "2026-01-01T00:00:00Z" | "name_nominative"             | "asc"      | 50        | по возрастанию |
      | строка(150) | "WATCH_CASES"     | 500                  | false     | "2026-01-01T00:00:00Z" | "is_active"                   | "asc"      | 25        | по возрастанию |
      | строка(150) | "WATCH_CASES"     | 999.99               | false     | "2026-01-01T00:00:00Z" | "product_group"               | "asc"      | 10        | по возрастанию |
      | строка(150) | "WATCH_CASES"     | 999.99               | false     | "2026-01-01T00:00:00Z" | "stamp_impressions_count"     | "asc"      | 10        | по возрастанию |
