// import dotenv from "dotenv"
// import app from "./app.js";
// dotenv.config({ path: "./config/config.env" });
// app.listen(process.env.PORT, ()=>{
//     console.log(`SERVER HAS STARTED AT PORT ${process.env.PORT}`);
// })

import dotenv from "dotenv";
import path from "path";
import { fileURLToPath } from "url";

// recreate __dirname for ES modules
const __filename = fileURLToPath(import.meta.url);
const __dirname = path.dirname(__filename);

// load env FIRST
dotenv.config({ path: path.join(__dirname, "config", "config.env") });

// now import app AFTER env is loaded
const { default: app } = await import("./app.js");

const PORT = process.env.PORT || 3000;

app.listen(PORT, () => {
  console.log(`SERVER HAS STARTED AT PORT ${PORT}`);
});
