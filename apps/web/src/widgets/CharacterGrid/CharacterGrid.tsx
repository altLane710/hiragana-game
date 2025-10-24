import React from "react";
import {
  Box,
  Card,
  CardContent,
  Typography,
  Grid,
  Chip,
  Tooltip,
} from "@mui/material";
import { Character, CharacterCategory } from "@hiragana-game/shared";
import { DIFFICULTY_LEVELS } from "@hiragana-game/shared";

interface CharacterGridProps {
  characters: Character[];
  loading?: boolean;
  error?: string | null;
  onCharacterClick?: (character: Character) => void;
  showProgress?: boolean;
}

const CharacterGrid: React.FC<CharacterGridProps> = ({
  characters,
  loading = false,
  error = null,
  onCharacterClick,
  showProgress = false,
}) => {
  if (loading) {
    return (
      <Box sx={{ display: "flex", justifyContent: "center", p: 4 }}>
        <Typography>Загрузка символов...</Typography>
      </Box>
    );
  }

  if (error) {
    return (
      <Box sx={{ display: "flex", justifyContent: "center", p: 4 }}>
        <Typography color="error">{error}</Typography>
      </Box>
    );
  }

  if (characters.length === 0) {
    return (
      <Box sx={{ display: "flex", justifyContent: "center", p: 4 }}>
        <Typography color="text.secondary">Символы не найдены</Typography>
      </Box>
    );
  }

  // Группировка символов по категориям
  const groupedCharacters = characters.reduce((groups, character) => {
    const category = character.category;
    if (!groups[category]) {
      groups[category] = [];
    }
    groups[category].push(character);
    return groups;
  }, {} as Record<CharacterCategory, Character[]>);

  const getCategoryName = (category: CharacterCategory) => {
    const categoryNames = {
      [CharacterCategory.BASIC]: "Базовые символы",
      [CharacterCategory.DAKUON]: "Дакуон",
      [CharacterCategory.HANDAKUON]: "Хандакуон",
      [CharacterCategory.YOON]: "Ёон",
    };
    return categoryNames[category] || category;
  };

  const getDifficultyColor = (difficulty: number) => {
    switch (difficulty) {
      case 1:
        return "#4caf50"; // green
      case 2:
        return "#ff9800"; // orange
      case 3:
        return "#f44336"; // red
      default:
        return "#9e9e9e"; // grey
    }
  };

  return (
    <Box>
      {Object.entries(groupedCharacters).map(([category, chars]) => (
        <Box key={category} sx={{ mb: 4 }}>
          <Typography variant="h5" gutterBottom>
            {getCategoryName(category as CharacterCategory)}
          </Typography>

          <Grid container spacing={2}>
            {chars.map((character) => (
              <Grid item xs={6} sm={4} md={3} lg={2} key={character.id}>
                <Card
                  sx={{
                    cursor: onCharacterClick ? "pointer" : "default",
                    transition: "transform 0.2s",
                    "&:hover": {
                      transform: onCharacterClick ? "scale(1.05)" : "none",
                    },
                    height: "100%",
                    display: "flex",
                    flexDirection: "column",
                  }}
                  onClick={() => onCharacterClick?.(character)}
                >
                  <CardContent sx={{ flexGrow: 1, textAlign: "center" }}>
                    <Typography
                      variant="h3"
                      component="div"
                      sx={{ mb: 1, fontFamily: "serif" }}
                    >
                      {character.character}
                    </Typography>

                    <Typography variant="body1" color="text.secondary">
                      {character.romaji}
                    </Typography>

                    <Box
                      sx={{
                        mt: 1,
                        display: "flex",
                        justifyContent: "center",
                        gap: 1,
                      }}
                    >
                      <Chip
                        label={getCategoryName(character.category)}
                        size="small"
                        variant="outlined"
                        sx={{ fontSize: "0.7rem" }}
                      />
                      <Tooltip
                        title={DIFFICULTY_LEVELS[character.difficulty]?.name}
                      >
                        <Chip
                          label={DIFFICULTY_LEVELS[character.difficulty]?.name}
                          size="small"
                          sx={{
                            fontSize: "0.7rem",
                            backgroundColor: getDifficultyColor(
                              character.difficulty
                            ),
                            color: "white",
                          }}
                        />
                      </Tooltip>
                    </Box>
                  </CardContent>
                </Card>
              </Grid>
            ))}
          </Grid>
        </Box>
      ))}
    </Box>
  );
};

export default CharacterGrid;
