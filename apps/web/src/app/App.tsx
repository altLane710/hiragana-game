import React from "react";
import { Routes, Route } from "react-router-dom";
import { Container, Box } from "@mui/material";
import HomePage from "@/pages/HomePage/HomePage";

function App() {
  return (
    <Box sx={{ minHeight: "100vh", bgcolor: "background.default" }}>
      <Container maxWidth="lg" sx={{ py: 4 }}>
        <Routes>
          <Route path="/" element={<HomePage />} />
          <Route path="/study" element={<div>Study Page (Coming Soon)</div>} />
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
  );
}

export default App;
