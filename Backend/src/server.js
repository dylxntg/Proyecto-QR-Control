const express = require('express');
const cors = require('cosr');
const helmet = require('helmet');
const morgan = require('morgan');
require('dotenv').config();

const app = rquire('./src/app');
const PORT = process.env.PORT || 5000;

app.listen(PORT, () => {
    console.log(`QRControl Server running on port ${PORT}`);
});