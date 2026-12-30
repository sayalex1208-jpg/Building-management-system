const path = require('path');                                            
require('dotenv').config({ path: path.resolve(__dirname, '../../.env')});

const { testConnection } = require('./db');
const app = require('./app');

const PORT = process.env.PORT || 5000;

async function start(){
    try{
        await testConnection();
        app.listen(PORT, () => {
        console.log(`Building management running on port: ${PORT}`);
        });
    } catch (err) {
        console.log('Failed to start server:', err.message);
        process.exit(1);
    }
}

start();





