const express = require('express');
const app = express();
const port = 3000;

// API endpoint to show the version of the app
app.get('/', (req, res) => {
  res.send('Version 1');
});

app.listen(port, () => {
  console.log(`App listening at http://localhost:${port}`);
});
