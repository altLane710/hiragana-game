import React from "react";
import {
  Typography,
  Button,
  Grid,
  Card,
  CardContent,
  CardActions,
  Box,
} from "@mui/material";
import { Link } from "react-router-dom";

const HomePage: React.FC = () => {
  return (
    <Box>
      <Typography variant="h3" component="h1" gutterBottom align="center">
        Изучение хираганы и катаканы
      </Typography>

      <Typography
        variant="h6"
        color="text.secondary"
        align="center"
        sx={{ mb: 4 }}
      >
        Начните изучение японских слоговых азбук
      </Typography>

      <Grid container spacing={3} sx={{ mt: 2 }}>
        <Grid item xs={12} sm={6} md={3}>
          <Card>
            <CardContent>
              <Typography variant="h5" component="div">
                Хирагана
              </Typography>
              <Typography variant="body2" color="text.secondary">
                Изучите базовую японскую слоговую азбуку
              </Typography>
            </CardContent>
            <CardActions>
              <Button
                size="small"
                component={Link}
                to="/characters"
                fullWidth
                variant="contained"
              >
                Начать изучение
              </Button>
            </CardActions>
          </Card>
        </Grid>

        <Grid item xs={12} sm={6} md={3}>
          <Card>
            <CardContent>
              <Typography variant="h5" component="div">
                Катакана
              </Typography>
              <Typography variant="body2" color="text.secondary">
                Освойте азбуку для иностранных слов
              </Typography>
            </CardContent>
            <CardActions>
              <Button
                size="small"
                component={Link}
                to="/characters"
                fullWidth
                variant="outlined"
              >
                Начать изучение
              </Button>
            </CardActions>
          </Card>
        </Grid>

        <Grid item xs={12} sm={6} md={3}>
          <Card>
            <CardContent>
              <Typography variant="h5" component="div">
                Прогресс
              </Typography>
              <Typography variant="body2" color="text.secondary">
                Отслеживайте свой прогресс изучения
              </Typography>
            </CardContent>
            <CardActions>
              <Button
                size="small"
                component={Link}
                to="/progress"
                fullWidth
                variant="outlined"
              >
                Посмотреть
              </Button>
            </CardActions>
          </Card>
        </Grid>

        <Grid item xs={12} sm={6} md={3}>
          <Card>
            <CardContent>
              <Typography variant="h5" component="div">
                Настройки
              </Typography>
              <Typography variant="body2" color="text.secondary">
                Настройте параметры обучения
              </Typography>
            </CardContent>
            <CardActions>
              <Button
                size="small"
                component={Link}
                to="/settings"
                fullWidth
                variant="outlined"
              >
                Открыть
              </Button>
            </CardActions>
          </Card>
        </Grid>
      </Grid>
    </Box>
  );
};

export default HomePage;
