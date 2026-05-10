import re

def fix_sql(source_file, target_file):
    with open(source_file, 'r') as f:
        source_content = f.read()
    
    with open(target_file, 'r') as f:
        target_content = f.read()
    
    # Extract all CREATE TABLE blocks from source
    source_tables = {}
    pattern = r'(CREATE TABLE `(\w+)` \(.*?\)\s*ENGINE=.*?;)'
    for match in re.finditer(pattern, source_content, re.DOTALL):
        table_name = match.group(2)
        source_tables[table_name] = match.group(1)
    
    # Replace in target
    for table_name, create_stmt in source_tables.items():
        # Match target's CREATE TABLE block for this table
        target_pattern = rf'CREATE TABLE `{table_name}` \(.*?\)\s*ENGINE=.*?;'
        if re.search(target_pattern, target_content, re.DOTALL):
            target_content = re.sub(target_pattern, create_stmt, target_content, flags=re.DOTALL)
        else:
            # If not found, append it at the end (though it might be better to append it after some marker)
            print(f"Table {table_name} not found in target, appending.")
            target_content += "\n\n" + create_stmt
    
    with open(target_file, 'w') as f:
        f.write(target_content)

fix_sql('hashirama.sql', 'Hashirama/Sql/nrofree2025_11thang3.sql')
