import { useState } from 'react';
import { useNavigate } from 'react-router-dom';
import './Home.css';

const StudentPanel = () => {
    const navigate = useNavigate();
    const [joinId, setJoinId] = useState('');
    const user = JSON.parse(localStorage.getItem('user'));

    const handleLogout = () => {
        localStorage.removeItem('user');
        navigate('/');
    }

    const handleJoin = (e) => {
        e.preventDefault();
        if (joinId) navigate(`/quiz/${joinId}`);
    };

    return (
        <div className="home-container" style={{ display: 'flex', justifyContent: 'center' }}>
            <div className="action-card" style={{ width: '400px', textAlign: 'center' }}>
                <h2>🎓 Student Dashboard</h2>
                <p>Welcome, {user?.username}!</p>
                <form onSubmit={handleJoin}>
                    <input type="number" placeholder="Enter Quiz ID" value={joinId} onChange={e => setJoinId(e.target.value)} required />
                    <button type="submit" className="btn-primary">Start Quiz</button>
                </form>
                <button onClick={handleLogout} className="btn-secondary" style={{marginTop: '1.5rem', background: '#e74c3c'}}>Logout</button>
            </div>
        </div>
    );
};

export default StudentPanel;