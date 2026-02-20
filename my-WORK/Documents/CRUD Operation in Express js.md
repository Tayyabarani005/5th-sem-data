CRUD Operation in Express js



#### \- Used **Multer** as a middleware for uploading images.



By default:



* Express cannot read files sent from HTML forms
* When you upload an image using a <form>, the request type becomes
* multipart/form-data
* req.body cannot parse files



Multer solves this problem by:



* Reading multipart/form-data
* Extracting files from the request
* Storing them in memory or on disk
* Making them available in req.file or req.files



How Multer works internally



* When a client uploads an image:
* Browser sends request as multipart/form-data



Multer:



* Parses the request stream
* Separates text fields \& files
* Applies validation (file type, size)
* Saves file (disk/memory)



Multer adds:



* req.file → single file
* req.files → multiple files



Your controller uses the uploaded image







#### **Body-parser**



**body-parser is used to read and convert the incoming request body into a usable JavaScript object in a Node.js + Express application.**



**What body-parser does**



* **body-parser is a middleware that:**
* **Reads the request body**
* **Parses it based on its Content-Type**
* **Converts it into a JavaScript object**
* **Attaches it to req.body**





