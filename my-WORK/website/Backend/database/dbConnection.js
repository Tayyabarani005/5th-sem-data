import mongoose from "mongoose";

export const dbConnection = () => {

     if (!process.env.MONGO_URI) {
    console.error("MONGO_URI is not defined in .env!");
    return;
  }
  mongoose
    .connect(process.env.MONGO_URI, {
      dbName: "resturant",
    })
    .then(() => {
      console.log("Connected to database!");
    })
    .catch((err) => {
      console.log(`Some error occured while connecing to database: ${err}`);
    });
};