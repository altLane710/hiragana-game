-- Заполнение таблицы characters данными хираганы

-- Вставка базовых символов хираганы
INSERT INTO characters (id, character, romaji, category, difficulty, type) VALUES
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
('hiragana_n', 'ん', 'n', 'basic', 1, 'hiragana'),

-- Дакуон (звонкие согласные)
('hiragana_ga', 'が', 'ga', 'dakuon', 2, 'hiragana'),
('hiragana_gi', 'ぎ', 'gi', 'dakuon', 2, 'hiragana'),
('hiragana_gu', 'ぐ', 'gu', 'dakuon', 2, 'hiragana'),
('hiragana_ge', 'げ', 'ge', 'dakuon', 2, 'hiragana'),
('hiragana_go', 'ご', 'go', 'dakuon', 2, 'hiragana'),
('hiragana_za', 'ざ', 'za', 'dakuon', 2, 'hiragana'),
('hiragana_ji', 'じ', 'ji', 'dakuon', 2, 'hiragana'),
('hiragana_zu', 'ず', 'zu', 'dakuon', 2, 'hiragana'),
('hiragana_ze', 'ぜ', 'ze', 'dakuon', 2, 'hiragana'),
('hiragana_zo', 'ぞ', 'zo', 'dakuon', 2, 'hiragana'),
('hiragana_da', 'だ', 'da', 'dakuon', 2, 'hiragana'),
('hiragana_dji', 'ぢ', 'ji', 'dakuon', 2, 'hiragana'),
('hiragana_dzu', 'づ', 'zu', 'dakuon', 2, 'hiragana'),
('hiragana_de', 'で', 'de', 'dakuon', 2, 'hiragana'),
('hiragana_do', 'ど', 'do', 'dakuon', 2, 'hiragana'),
('hiragana_ba', 'ば', 'ba', 'dakuon', 2, 'hiragana'),
('hiragana_bi', 'び', 'bi', 'dakuon', 2, 'hiragana'),
('hiragana_bu', 'ぶ', 'bu', 'dakuon', 2, 'hiragana'),
('hiragana_be', 'べ', 'be', 'dakuon', 2, 'hiragana'),
('hiragana_bo', 'ぼ', 'bo', 'dakuon', 2, 'hiragana'),

-- Хандакуон (полузвонкие согласные)
('hiragana_pa', 'ぱ', 'pa', 'handakuon', 3, 'hiragana'),
('hiragana_pi', 'ぴ', 'pi', 'handakuon', 3, 'hiragana'),
('hiragana_pu', 'ぷ', 'pu', 'handakuon', 3, 'hiragana'),
('hiragana_pe', 'ぺ', 'pe', 'handakuon', 3, 'hiragana'),
('hiragana_po', 'ぽ', 'po', 'handakuon', 3, 'hiragana'),

-- Ёон (сочетания)
('hiragana_kya', 'きゃ', 'kya', 'yoon', 2, 'hiragana'),
('hiragana_kyu', 'きゅ', 'kyu', 'yoon', 2, 'hiragana'),
('hiragana_kyo', 'きょ', 'kyo', 'yoon', 2, 'hiragana'),
('hiragana_sha', 'しゃ', 'sha', 'yoon', 2, 'hiragana'),
('hiragana_shu', 'しゅ', 'shu', 'yoon', 2, 'hiragana'),
('hiragana_sho', 'しょ', 'sho', 'yoon', 2, 'hiragana'),
('hiragana_cha', 'ちゃ', 'cha', 'yoon', 2, 'hiragana'),
('hiragana_chu', 'ちゅ', 'chu', 'yoon', 2, 'hiragana'),
('hiragana_cho', 'ちょ', 'cho', 'yoon', 2, 'hiragana'),
('hiragana_nya', 'にゃ', 'nya', 'yoon', 2, 'hiragana'),
('hiragana_nyu', 'にゅ', 'nyu', 'yoon', 2, 'hiragana'),
('hiragana_nyo', 'にょ', 'nyo', 'yoon', 2, 'hiragana'),
('hiragana_hya', 'ひゃ', 'hya', 'yoon', 2, 'hiragana'),
('hiragana_hyu', 'ひゅ', 'hyu', 'yoon', 2, 'hiragana'),
('hiragana_hyo', 'ひょ', 'hyo', 'yoon', 2, 'hiragana'),
('hiragana_mya', 'みゃ', 'mya', 'yoon', 2, 'hiragana'),
('hiragana_myu', 'みゅ', 'myu', 'yoon', 2, 'hiragana'),
('hiragana_myo', 'みょ', 'myo', 'yoon', 2, 'hiragana'),
('hiragana_rya', 'りゃ', 'rya', 'yoon', 2, 'hiragana'),
('hiragana_ryu', 'りゅ', 'ryu', 'yoon', 2, 'hiragana'),
('hiragana_ryo', 'りょ', 'ryo', 'yoon', 2, 'hiragana'),

-- Базовые символы катаканы
-- Гласные (ア-オ)
('katakana_a', 'ア', 'a', 'basic', 1, 'katakana'),
('katakana_i', 'イ', 'i', 'basic', 1, 'katakana'),
('katakana_u', 'ウ', 'u', 'basic', 1, 'katakana'),
('katakana_e', 'エ', 'e', 'basic', 1, 'katakana'),
('katakana_o', 'オ', 'o', 'basic', 1, 'katakana'),

-- К (カ-コ)
('katakana_ka', 'カ', 'ka', 'basic', 1, 'katakana'),
('katakana_ki', 'キ', 'ki', 'basic', 1, 'katakana'),
('katakana_ku', 'ク', 'ku', 'basic', 1, 'katakana'),
('katakana_ke', 'ケ', 'ke', 'basic', 1, 'katakana'),
('katakana_ko', 'コ', 'ko', 'basic', 1, 'katakana'),

-- С (サ-ソ)
('katakana_sa', 'サ', 'sa', 'basic', 1, 'katakana'),
('katakana_shi', 'シ', 'shi', 'basic', 1, 'katakana'),
('katakana_su', 'ス', 'su', 'basic', 1, 'katakana'),
('katakana_se', 'セ', 'se', 'basic', 1, 'katakana'),
('katakana_so', 'ソ', 'so', 'basic', 1, 'katakana'),

-- Т (タ-ト)
('katakana_ta', 'タ', 'ta', 'basic', 1, 'katakana'),
('katakana_chi', 'チ', 'chi', 'basic', 1, 'katakana'),
('katakana_tsu', 'ツ', 'tsu', 'basic', 1, 'katakana'),
('katakana_te', 'テ', 'te', 'basic', 1, 'katakana'),
('katakana_to', 'ト', 'to', 'basic', 1, 'katakana'),

-- Н (ナ-ノ)
('katakana_na', 'ナ', 'na', 'basic', 1, 'katakana'),
('katakana_ni', 'ニ', 'ni', 'basic', 1, 'katakana'),
('katakana_nu', 'ヌ', 'nu', 'basic', 1, 'katakana'),
('katakana_ne', 'ネ', 'ne', 'basic', 1, 'katakana'),
('katakana_no', 'ノ', 'no', 'basic', 1, 'katakana'),

-- Х (ハ-ホ)
('katakana_ha', 'ハ', 'ha', 'basic', 1, 'katakana'),
('katakana_hi', 'ヒ', 'hi', 'basic', 1, 'katakana'),
('katakana_fu', 'フ', 'fu', 'basic', 1, 'katakana'),
('katakana_he', 'ヘ', 'he', 'basic', 1, 'katakana'),
('katakana_ho', 'ホ', 'ho', 'basic', 1, 'katakana'),

-- М (マ-モ)
('katakana_ma', 'マ', 'ma', 'basic', 1, 'katakana'),
('katakana_mi', 'ミ', 'mi', 'basic', 1, 'katakana'),
('katakana_mu', 'ム', 'mu', 'basic', 1, 'katakana'),
('katakana_me', 'メ', 'me', 'basic', 1, 'katakana'),
('katakana_mo', 'モ', 'mo', 'basic', 1, 'katakana'),

-- Я (ヤ-ヨ)
('katakana_ya', 'ヤ', 'ya', 'basic', 1, 'katakana'),
('katakana_yu', 'ユ', 'yu', 'basic', 1, 'katakana'),
('katakana_yo', 'ヨ', 'yo', 'basic', 1, 'katakana'),

-- Р (ラ-ロ)
('katakana_ra', 'ラ', 'ra', 'basic', 1, 'katakana'),
('katakana_ri', 'リ', 'ri', 'basic', 1, 'katakana'),
('katakana_ru', 'ル', 'ru', 'basic', 1, 'katakana'),
('katakana_re', 'レ', 're', 'basic', 1, 'katakana'),
('katakana_ro', 'ロ', 'ro', 'basic', 1, 'katakana'),

-- В (ワ-ン)
('katakana_wa', 'ワ', 'wa', 'basic', 1, 'katakana'),
('katakana_wo', 'ヲ', 'wo', 'basic', 1, 'katakana'),
('katakana_n', 'ン', 'n', 'basic', 1, 'katakana'),

-- Дакуон катаканы (звонкие согласные)
('katakana_ga', 'ガ', 'ga', 'dakuon', 2, 'katakana'),
('katakana_gi', 'ギ', 'gi', 'dakuon', 2, 'katakana'),
('katakana_gu', 'グ', 'gu', 'dakuon', 2, 'katakana'),
('katakana_ge', 'ゲ', 'ge', 'dakuon', 2, 'katakana'),
('katakana_go', 'ゴ', 'go', 'dakuon', 2, 'katakana'),
('katakana_za', 'ザ', 'za', 'dakuon', 2, 'katakana'),
('katakana_ji', 'ジ', 'ji', 'dakuon', 2, 'katakana'),
('katakana_zu', 'ズ', 'zu', 'dakuon', 2, 'katakana'),
('katakana_ze', 'ゼ', 'ze', 'dakuon', 2, 'katakana'),
('katakana_zo', 'ゾ', 'zo', 'dakuon', 2, 'katakana'),
('katakana_da', 'ダ', 'da', 'dakuon', 2, 'katakana'),
('katakana_dji', 'ヂ', 'ji', 'dakuon', 2, 'katakana'),
('katakana_dzu', 'ヅ', 'zu', 'dakuon', 2, 'katakana'),
('katakana_de', 'デ', 'de', 'dakuon', 2, 'katakana'),
('katakana_do', 'ド', 'do', 'dakuon', 2, 'katakana'),
('katakana_ba', 'バ', 'ba', 'dakuon', 2, 'katakana'),
('katakana_bi', 'ビ', 'bi', 'dakuon', 2, 'katakana'),
('katakana_bu', 'ブ', 'bu', 'dakuon', 2, 'katakana'),
('katakana_be', 'ベ', 'be', 'dakuon', 2, 'katakana'),
('katakana_bo', 'ボ', 'bo', 'dakuon', 2, 'katakana'),

-- Хандакуон катаканы (полузвонкие согласные)
('katakana_pa', 'パ', 'pa', 'handakuon', 3, 'katakana'),
('katakana_pi', 'ピ', 'pi', 'handakuon', 3, 'katakana'),
('katakana_pu', 'プ', 'pu', 'handakuon', 3, 'katakana'),
('katakana_pe', 'ペ', 'pe', 'handakuon', 3, 'katakana'),
('katakana_po', 'ポ', 'po', 'handakuon', 3, 'katakana'),

-- Ёон катаканы (сочетания)
('katakana_kya', 'キャ', 'kya', 'yoon', 2, 'katakana'),
('katakana_kyu', 'キュ', 'kyu', 'yoon', 2, 'katakana'),
('katakana_kyo', 'キョ', 'kyo', 'yoon', 2, 'katakana'),
('katakana_sha', 'シャ', 'sha', 'yoon', 2, 'katakana'),
('katakana_shu', 'シュ', 'shu', 'yoon', 2, 'katakana'),
('katakana_sho', 'ショ', 'sho', 'yoon', 2, 'katakana'),
('katakana_cha', 'チャ', 'cha', 'yoon', 2, 'katakana'),
('katakana_chu', 'チュ', 'chu', 'yoon', 2, 'katakana'),
('katakana_cho', 'チョ', 'cho', 'yoon', 2, 'katakana'),
('katakana_nya', 'ニャ', 'nya', 'yoon', 2, 'katakana'),
('katakana_nyu', 'ニュ', 'nyu', 'yoon', 2, 'katakana'),
('katakana_nyo', 'ニョ', 'nyo', 'yoon', 2, 'katakana'),
('katakana_hya', 'ヒャ', 'hya', 'yoon', 2, 'katakana'),
('katakana_hyu', 'ヒュ', 'hyu', 'yoon', 2, 'katakana'),
('katakana_hyo', 'ヒョ', 'hyo', 'yoon', 2, 'katakana'),
('katakana_mya', 'ミャ', 'mya', 'yoon', 2, 'katakana'),
('katakana_myu', 'ミュ', 'myu', 'yoon', 2, 'katakana'),
('katakana_myo', 'ミョ', 'myo', 'yoon', 2, 'katakana'),
('katakana_rya', 'リャ', 'rya', 'yoon', 2, 'katakana'),
('katakana_ryu', 'リュ', 'ryu', 'yoon', 2, 'katakana'),
('katakana_ryo', 'リョ', 'ryo', 'yoon', 2, 'katakana')

ON CONFLICT (id) DO NOTHING;

-- Проверка вставленных данных
SELECT
    COUNT(*) as total_characters,
    COUNT(CASE WHEN type = 'hiragana' THEN 1 END) as hiragana_count,
    COUNT(CASE WHEN type = 'katakana' THEN 1 END) as katakana_count
FROM characters;

-- Показать распределение по категориям
SELECT
    category,
    COUNT(*) as count
FROM characters
GROUP BY category
ORDER BY category;
