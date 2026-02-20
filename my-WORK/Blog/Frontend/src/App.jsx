import React from 'react'
import {createBrowserRouter, RouterProvider} from "react-router-dom"
import Home from './pages/Home.jsx'
import About from './pages/About.jsx'
import Blog from './pages/Blog.jsx'
import Login from './pages/Login.jsx'
import Signup from './pages/Signup.jsx'
import Navbar from './components/Navbar.jsx'
import Dashboard from './pages/Dashboard.jsx'
import Profile from './pages/Profile.jsx'
import YourBlog from './pages/YourBlog.jsx'
import Comments from './pages/Comments.jsx'
import CreateBlog from './pages/CreateBlog.jsx'
import UpdateBlog from './pages/UpdateBlog.jsx'

const router = createBrowserRouter([
  {
    path:"/",
    element:<><Navbar/><Home/></>
  },
  {
    path:"/about",
    element:<><Navbar/><About/></>
  },
  {
    path:"/blog",
    element:<><Navbar/><Blog/></>
  },
  {
    path:"/login",
    element:<><Navbar/><Login/></>
  },
  {
    path:"/signup",
    element:<><Navbar/><Signup/></>
  }, {
    path:"/dashboard",
    element:<><Navbar/><Dashboard/></>,
    children:[
       {
        path: "profile",
        element:<Profile/>
      },
         {
        path: "write-blog",
        element:<><CreateBlog/></>
      },
      {
        path: "write-blog/:blogId",
        element: <><UpdateBlog /></>
      },
      {
        path: "your-blog",
        element:<YourBlog/>
      },
      {
        path: "comments",
        element:<Comments/>
      },
    ]
  }
]) 

function App() {
  return (
   <>
    <RouterProvider router={router}/>
   </>
  )
}

export default App