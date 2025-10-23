import React from "react";
import { Routes, Route } from "react-router-dom";
import { Container, Box } from "@mui/material";
import Layout from "@/widgets/Navigation/Layout";
import HomePage from "@/pages/HomePage/HomePage";
import CharactersPage from "@/pages/CharactersPage/CharactersPage";

function App() {
  return (
    <Layout>
      <Box sx={{ minHeight: "100vh", bgcolor: "background.default" }}>
        <Container maxWidth="lg" sx={{ py: 4 }}>
          <Routes>
            <Route path="/" element={<HomePage />} />
            <Route
              path="/study"
              element={<div>Study Page (Coming Soon)</div>}
            />
            <Route path="/characters" element={<CharactersPage />} />
            <Route
              path="/progress"
              element={<div>Progress Page (Coming Soon)</div>}
            />
            <Route
              path="/settings"
              element={<div>Settings Page (Coming Soon)</div>}
            />
          </Routes>
        </Container>
      </Box>
    </Layout>
  );
}

export default App;
