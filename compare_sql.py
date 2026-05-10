import re

def get_tables(sql_file):
    with open(sql_file, 'r') as f:
        content = f.read()
    
    tables = {}
    # Find all CREATE TABLE blocks
    matches = re.finditer(rf'CREATE TABLE `(\w+)` \((.*?)\) ENGINE=', content, re.DOTALL)
    for match in matches:
        table_name = match.group(1)
        columns_block = match.group(2)
        columns = []
        for line in columns_block.split('\n'):
            line = line.strip()
            if line.startswith('`'):
                col_match = re.match(r'`(\w+)`', line)
                if col_match:
                    columns.append(col_match.group(1))
        tables[table_name] = columns
    return tables

tables_hash = get_tables('hashirama.sql')
tables_nro = get_tables('Hashirama/Sql/nrofree2025_11thang3.sql')

for table, cols in tables_hash.items():
    if table in tables_nro:
        missing = [c for c in cols if c not in tables_nro[table]]
        if missing:
            print(f"Table {table} missing columns: {missing}")
    else:
        print(f"Table {table} missing entirely")
