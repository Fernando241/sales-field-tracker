class MigrationV1 {
  static List<String> get queries => [
    '''
    CREATE TABLE daily_sessions (
        id INTEGER PRIMARY KEY AUTOINCREMENT,

        session_date TEXT NOT NULL UNIQUE,

        sales_goal INTEGER NOT NULL,

        attempts_goal INTEGER NOT NULL,

        status TEXT NOT NULL DEFAULT 'open',

        created_at TEXT NOT NULL,
        updated_at TEXT NOT NULL,

        CHECK(status IN ('open','closed'))
    )
    ''',
    '''
    CREATE TABLE products (
        id INTEGER PRIMARY KEY AUTOINCREMENT,

        name TEXT NOT NULL UNIQUE,

        current_purchase_price INTEGER NOT NULL,

        current_sale_price INTEGER NOT NULL,

        is_active INTEGER NOT NULL DEFAULT 1,

        created_at TEXT NOT NULL,
        updated_at TEXT NOT NULL
    )
    ''',
    '''
    CREATE TABLE routes (
        id INTEGER PRIMARY KEY AUTOINCREMENT,

        name TEXT NOT NULL UNIQUE,

        is_active INTEGER NOT NULL DEFAULT 1,

        created_at TEXT NOT NULL,
        updated_at TEXT NOT NULL
    )
    ''',
    '''
    CREATE TABLE strategies (
        id INTEGER PRIMARY KEY AUTOINCREMENT,

        name TEXT NOT NULL UNIQUE,

        is_active INTEGER NOT NULL DEFAULT 1,

        created_at TEXT NOT NULL,
        updated_at TEXT NOT NULL
    )
    ''',
    '''
  CREATE TABLE sales_attempts (
      id INTEGER PRIMARY KEY AUTOINCREMENT,

      daily_session_id INTEGER NOT NULL,

      attempt_datetime TEXT NOT NULL,

      route_id INTEGER NOT NULL,

      strategy_id INTEGER NOT NULL,

      total_sale_amount INTEGER NOT NULL,

      total_cost_amount INTEGER NOT NULL,

      total_profit_amount INTEGER NOT NULL,

      created_at TEXT NOT NULL,

      FOREIGN KEY (daily_session_id)
        REFERENCES daily_sessions(id),

      FOREIGN KEY (route_id)
        REFERENCES routes(id),

      FOREIGN KEY (strategy_id)
        REFERENCES strategies(id)
  )
    ''',
    '''
  CREATE TABLE attempt_products (
      id INTEGER PRIMARY KEY AUTOINCREMENT,

      sales_attempt_id INTEGER NOT NULL,

      product_name_snapshot TEXT NOT NULL,

      purchase_price_snapshot INTEGER NOT NULL,

      sale_price_snapshot INTEGER NOT NULL,

      quantity INTEGER NOT NULL,

      subtotal_sale INTEGER NOT NULL,

      subtotal_cost INTEGER NOT NULL,

      subtotal_profit INTEGER NOT NULL,

      created_at TEXT NOT NULL,

      FOREIGN KEY (sales_attempt_id)
        REFERENCES sales_attempts(id)
  )
    ''',
    '''
  CREATE TABLE expenses (
      id INTEGER PRIMARY KEY AUTOINCREMENT,

      daily_session_id INTEGER NOT NULL,

      item TEXT NOT NULL,

      description TEXT,

      amount INTEGER NOT NULL,

      created_at TEXT NOT NULL,

      FOREIGN KEY (daily_session_id)
        REFERENCES daily_sessions(id)
  )
    ''',
    '''
  CREATE INDEX idx_daily_sessions_date
  ON daily_sessions (session_date)
    ''',
    '''
  CREATE INDEX idx_sales_attempts_session
  ON sales_attempts(daily_session_id)
    ''',
    '''
  CREATE INDEX idx_sales_attempts_datetime
  ON sales_attempts(attempt_datetime)
    ''',
    '''
  CREATE INDEX idx_sales_attempts_route
  ON sales_attempts(route_id)
    ''',
    '''
  CREATE INDEX idx_sales_attempts_strategy
  ON sales_attempts(strategy_id)
    ''',
    '''
  CREATE INDEX idx_attempt_products_attempt
  ON attempt_products(sales_attempt_id)
    ''',
    '''
  CREATE INDEX idx_expenses_session
  ON expenses(daily_session_id)
    '''
  ];
}