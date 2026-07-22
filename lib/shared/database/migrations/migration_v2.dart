class MigrationV2 {
  MigrationV2._();

  static const List<String> queries = [
    '''
    ALTER TABLE sales_attempts
    ADD COLUMN result TEXT NOT NULL DEFAULT 'no_sale'
    '''
  ];
}