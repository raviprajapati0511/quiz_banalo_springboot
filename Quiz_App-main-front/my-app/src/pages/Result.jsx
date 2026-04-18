import { useLocation, useNavigate } from 'react-router-dom';
import './Result.css';

const Result = () => {
    const location = useLocation();
    const navigate = useNavigate();
    const { score, total } = location.state || { score: 0, total: 0 };

    const percentage = total === 0 ? 0 : Math.round((score / total) * 100);

    return (
        <div className="result-container">
            <div className="result-card">
                <h2>🎯 Quiz Completed!</h2>
                <div className="score-circle">
                    <span>{score}</span>
                    <small>out of {total}</small>
                </div>
                <h3>{percentage}% Score</h3>
                <button onClick={() => navigate('/')} className="home-btn">Return to Home</button>
            </div>
        </div>
    );
};

export default Result;