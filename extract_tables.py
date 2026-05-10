import re

tables_to_extract = [
    'bang_tin',
    'history_tambao',
    'kham_ngoc',
    'moc_vong_quay',
    'phong_thi_nghiem',
    'qua_dang_nhap',
    'qua_dang_nhap_history',
    'ruong_suu_tam',
    'tambao_items'
]

with open('hashirama.sql', 'r') as f:
    content = f.read()

extracted = []
for table in tables_to_extract:
    # Match CREATE TABLE `table` (...) ENGINE=...;
    # Using a simple regex to find the block
    pattern = rf'CREATE TABLE `{table}`.*?;'
    match = re.search(pattern, content, re.DOTALL)
    if match:
        extracted.append(match.group(0))
        # Also try to find INSERT INTO `table`
        insert_pattern = rf'INSERT INTO `{table}`.*?;'
        inserts = re.findall(insert_pattern, content, re.DOTALL)
        extracted.extend(inserts)

with open('missing_tables.sql', 'w') as f:
    f.write('\n\n'.join(extracted))
