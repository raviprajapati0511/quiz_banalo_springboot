import { BrowserRouter as Router, Routes, Route, Navigate } from 'react-router-dom';
import Navbar from './components/Navbar';
import Login from './pages/Login';
import AdminPanel from './pages/AdminPanel';
import StudentPanel from './pages/StudentPanel';
import QuizPage from './pages/QuizPage';
import Result from './pages/Result';
import './App.css';

function App() {
  const user = JSON.parse(localStorage.getItem('user'));

  return (
    <Router>
      <Navbar />
      <div className="main-container">
        <Routes>
          <Route path="/" element={<Login />} />
          {/* Protect routes based on user role */}
          <Route path="/admin" element={user?.role === 'ADMIN' ? <AdminPanel /> : <Navigate to="/" />} />
          <Route path="/student" element={user?.role === 'STUDENT' ? <StudentPanel /> : <Navigate to="/" />} />
          <Route path="/quiz/:id" element={<QuizPage />} />
          <Route path="/result" element={<Result />} />
        </Routes>
      </div>
    </Router>
  );
}

export default App;