const express = require('express');
const errorHandler = require('./middleware/errorhandler');
const dotenv = require("dotenv").config();
const connectDb = require('./config/dbConnection');
const app = express();
connectDb();

const port = process.env.PORT || 5000;

app.use(express.json()); // -> this is express middleware to accept json data in body,without this we cant accept json data in body
app.use('/api/contacts',require('./routes/contactRoute'))
app.use(errorHandler); // -> this is custom error handling middleware which is used to handle errors globally and send response to client

app.listen(port,()=>{
    console.log(`Server is running on port ${port}`);
}) 





