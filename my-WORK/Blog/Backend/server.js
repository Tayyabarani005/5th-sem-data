import express from "express";
import dotenv from 'dotenv';
import connectDB from "./database/db.js";
import userRoute from "./routes/user.route.js";
import blogRoute from "./routes/blog.route.js";
import commentRoute from "./routes/comment.route.js";
import cors from "cors";
import cookieParser from 'cookie-parser';

dotenv.config();
const app = express();
const PORT =process.env.PORT || 3000;
//middleware
app.use(express.json());
app.use(cookieParser());
app.use(express.urlencoded({ extended: true }));
app.use(cors({
    origin: "http://localhost:5173", // Frontend URL
    credentials: true,
}));

app.use("/api/v1/user",userRoute) // Use the user routes
app.use("/api/v1/blog",blogRoute) // Use the user routes
app.use("/api/v1/comment",commentRoute) // Use the user routes

app.listen(PORT, () => {
connectDB();
  console.log(`Server is running on port ${PORT}`);
});
