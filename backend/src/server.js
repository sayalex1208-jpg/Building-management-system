const express = require('express');
const app = express();

const PORT = process.env.PORT || 5000;

app.get('/api/health', (req, res ) => {
    res.json({ success: true, data: { status: 'ok'} });
});

app.listen(PORT, ()=> {
    console.log(`Building management running on port:${PORT}`);
});