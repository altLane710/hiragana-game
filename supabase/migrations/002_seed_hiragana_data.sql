-- Заполнение таблицы characters данными хираганы

-- Вставка базовых символов хираганы
INSERT INTO hiragana_app.characters (id, character, romaji, category, difficulty, type) VALUES
-- Гласные (あ-お)
('hiragana_a', 'あ', 'a', 'basic', 1, 'hiragana'),
('hiragana_i', 'い', 'i', 'basic', 1, 'hiragana'),
('hiragana_u', 'う', 'u', 'basic', 1, 'hiragana'),
('hiragana_e', 'え', 'e', 'basic', 1, 'hiragana'),
('hiragana_o', 'お', 'o', 'basic', 1, 'hiragana'),

-- К (か-こ)
('hiragana_ka', 'か', 'ka', 'basic', 1, 'hiragana'),
('hiragana_ki', 'き', 'ki', 'basic', 1, 'hiragana'),
('hiragana_ku', 'く', 'ku', 'basic', 1, 'hiragana'),
('hiragana_ke', 'け', 'ke', 'basic', 1, 'hiragana'),
('hiragana_ko', 'こ', 'ko', 'basic', 1, 'hiragana'),

-- С (さ-そ)
('hiragana_sa', 'さ', 'sa', 'basic', 1, 'hiragana'),
('hiragana_shi', 'し', 'shi', 'basic', 1, 'hiragana'),
('hiragana_su', 'す', 'su', 'basic', 1, 'hiragana'),
('hiragana_se', 'せ', 'se', 'basic', 1, 'hiragana'),
('hiragana_so', 'そ', 'so', 'basic', 1, 'hiragana'),

-- Т (た-と)
('hiragana_ta', 'た', 'ta', 'basic', 1, 'hiragana'),
('hiragana_chi', 'ち', 'chi', 'basic', 1, 'hiragana'),
('hiragana_tsu', 'つ', 'tsu', 'basic', 1, 'hiragana'),
('hiragana_te', 'て', 'te', 'basic', 1, 'hiragana'),
('hiragana_to', 'と', 'to', 'basic', 1, 'hiragana'),

-- Н (な-の)
('hiragana_na', 'な', 'na', 'basic', 1, 'hiragana'),
('hiragana_ni', 'に', 'ni', 'basic', 1, 'hiragana'),
('hiragana_nu', 'ぬ', 'nu', 'basic', 1, 'hiragana'),
('hiragana_ne', 'ね', 'ne', 'basic', 1, 'hiragana'),
('hiragana_no', 'の', 'no', 'basic', 1, 'hiragana'),

-- Х (は-ほ)
('hiragana_ha', 'は', 'ha', 'basic', 1, 'hiragana'),
('hiragana_hi', 'ひ', 'hi', 'basic', 1, 'hiragana'),
('hiragana_fu', 'ふ', 'fu', 'basic', 1, 'hiragana'),
('hiragana_he', 'へ', 'he', 'basic', 1, 'hiragana'),
('hiragana_ho', 'ほ', 'ho', 'basic', 1, 'hiragana'),

-- М (ま-も)
('hiragana_ma', 'ま', 'ma', 'basic', 1, 'hiragana'),
('hiragana_mi', 'み', 'mi', 'basic', 1, 'hiragana'),
('hiragana_mu', 'む', 'mu', 'basic', 1, 'hiragana'),
('hiragana_me', 'め', 'me', 'basic', 1, 'hiragana'),
('hiragana_mo', 'も', 'mo', 'basic', 1, 'hiragana'),

-- Я (や-よ)
('hiragana_ya', 'や', 'ya', 'basic', 1, 'hiragana'),
('hiragana_yu', 'ゆ', 'yu', 'basic', 1, 'hiragana'),
('hiragana_yo', 'よ', 'yo', 'basic', 1, 'hiragana'),

-- Р (ら-ろ)
('hiragana_ra', 'ら', 'ra', 'basic', 1, 'hiragana'),
('hiragana_ri', 'り', 'ri', 'basic', 1, 'hiragana'),
('hiragana_ru', 'る', 'ru', 'basic', 1, 'hiragana'),
('hiragana_re', 'れ', 're', 'basic', 1, 'hiragana'),
('hiragana_ro', 'ろ', 'ro', 'basic', 1, 'hiragana'),

-- В (わ-ん)
('hiragana_wa', 'わ', 'wa', 'basic', 1, 'hiragana'),
('hiragana_wo', 'を', 'wo', 'basic', 1, 'hiragana'),
('hiragana_n', 'ん', 'n', 'basic', 1, 'hiragana')

ON CONFLICT (id) DO NOTHING;

-- Проверка вставленных данных
SELECT
    COUNT(*) as total_characters,
    COUNT(CASE WHEN type = 'hiragana' THEN 1 END) as hiragana_count,
    COUNT(CASE WHEN type = 'katakana' THEN 1 END) as katakana_count
FROM hiragana_app.characters;

-- Показать распределение по категориям
SELECT
    category,
    COUNT(*) as count
FROM hiragana_app.characters
GROUP BY category
ORDER BY category;
