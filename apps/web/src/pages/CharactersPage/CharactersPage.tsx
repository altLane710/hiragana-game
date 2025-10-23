import React, { useState, useEffect } from "react";
import {
  Typography,
  Box,
  ToggleButton,
  ToggleButtonGroup,
  Container,
} from "@mui/material";
import { CharacterType, CharacterCategory } from "@hiragana-game/shared";
import {
  HIRAGANA_CATEGORIES,
  KATAKANA_CATEGORIES,
} from "@hiragana-game/shared";
// import { CharacterGrid } from "@/widgets/CharacterGrid";
import { characterService } from "@/services/characterService";

const CharactersPage: React.FC = () => {
  const [selectedType, setSelectedType] = useState<CharacterType>(
    CharacterType.HIRAGANA
  );
  const [selectedCategory, setSelectedCategory] = useState<CharacterCategory>(
    CharacterCategory.BASIC
  );
  const [characters, setCharacters] = useState<any[]>([]);
  const [loading, setLoading] = useState(false);
  const [error, setError] = useState<string | null>(null);

  // Загрузка символов при изменении типа или категории
  useEffect(() => {
    const loadCharacters = async () => {
      setLoading(true);
      setError(null);

      try {
        let data: any[] = [];

        if (selectedCategory === CharacterCategory.BASIC) {
          // Загружаем все символы выбранного типа
          data = await characterService.getCharactersByType(selectedType);
        } else {
          // Загружаем символы выбранной категории
          data = await characterService.getCharactersByCategory(
            selectedCategory
          );
        }

        setCharacters(data);
      } catch (err) {
        console.error("Error loading characters:", err);
        setError("Ошибка при загрузке символов");
      } finally {
        setLoading(false);
      }
    };

    loadCharacters();
  }, [selectedType, selectedCategory]);

  const handleTypeChange = (
    event: React.MouseEvent<HTMLElement>,
    newType: CharacterType | null
  ) => {
    if (newType !== null) {
      setSelectedType(newType);
      // Сбрасываем категорию при смене типа
      setSelectedCategory(CharacterCategory.BASIC);
    }
  };

  const handleCategoryChange = (
    event: React.MouseEvent<HTMLElement>,
    newCategory: CharacterCategory | null
  ) => {
    if (newCategory !== null) {
      setSelectedCategory(newCategory);
    }
  };

  const getCategories = () => {
    return selectedType === CharacterType.HIRAGANA
      ? HIRAGANA_CATEGORIES
      : KATAKANA_CATEGORIES;
  };

  const getCurrentCategoryInfo = () => {
    const categories = getCategories();
    return categories[selectedCategory];
  };

  const handleCharacterClick = (character: any) => {
    console.log("Clicked character:", character);
    // Здесь можно добавить логику для перехода к изучению символа
  };

  return (
    <Container maxWidth="lg">
      <Box sx={{ mb: 4 }}>
        <Typography variant="h4" component="h1" gutterBottom>
          Символы японского языка
        </Typography>

        <Typography variant="body1" color="text.secondary" sx={{ mb: 3 }}>
          Изучите хирагану и катакану - основные слоговые азбуки японского языка
        </Typography>

        {/* Переключатель типа символов */}
        <Box sx={{ mb: 3 }}>
          <ToggleButtonGroup
            value={selectedType}
            exclusive
            onChange={handleTypeChange}
            aria-label="character type"
          >
            <ToggleButton value={CharacterType.HIRAGANA} aria-label="hiragana">
              ひらがな (Хирагана)
            </ToggleButton>
            <ToggleButton value={CharacterType.KATAKANA} aria-label="katakana">
              カタカナ (Катакана)
            </ToggleButton>
          </ToggleButtonGroup>
        </Box>

        {/* Переключатель категорий */}
        <Box sx={{ mb: 3 }}>
          <ToggleButtonGroup
            value={selectedCategory}
            exclusive
            onChange={handleCategoryChange}
            aria-label="character category"
          >
            {Object.entries(getCategories()).map(([key, category]) => (
              <ToggleButton key={key} value={key} aria-label={key}>
                {category.name}
              </ToggleButton>
            ))}
          </ToggleButtonGroup>
        </Box>

        {/* Информация о текущей категории */}
        <Box sx={{ mb: 3 }}>
          <Typography variant="h6" gutterBottom>
            {getCurrentCategoryInfo()?.name}
          </Typography>
          <Typography variant="body2" color="text.secondary">
            {getCurrentCategoryInfo()?.description}
          </Typography>
        </Box>

        {/* Сетка символов */}
        {/* <CharacterGrid
          characters={characters}
          loading={loading}
          error={error}
          onCharacterClick={handleCharacterClick}
          showProgress={false}
        /> */}
      </Box>
    </Container>
  );
};

export default CharactersPage;
