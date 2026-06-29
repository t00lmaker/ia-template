import { createBrowserRouter } from 'react-router-dom'
import Layout from './components/Layout'
import Catalog from './pages/Catalog'
import CarDetail from './pages/CarDetail'
import NotFound from './pages/NotFound'

export const router = createBrowserRouter([
  {
    path: '/',
    element: <Layout />,
    children: [
      { index: true, element: <Catalog /> },
      { path: 'carro/:id', element: <CarDetail /> },
      { path: '*', element: <NotFound /> },
    ],
  },
])
