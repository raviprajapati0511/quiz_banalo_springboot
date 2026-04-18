import { useState } from 'react';
import { useNavigate } from 'react-router-dom';
import { createQuiz } from '../api/api';
import './Home.css';

const Home = () => {
    const navigate = useNavigate();
    const [quizData, setQuizData] = useState({ category: 'Java', numQ: 5, title: '' });
    const [joinId, setJoinId] = useState('');

    const handleCreate = async (e) => {
        e.preventDefault();
        try {
            await createQuiz(quizData.category, quizData.numQ, quizData.title);
            alert("Quiz Created Successfully! Check your DB for the ID to join.");
            setQuizData({ ...quizData, title: '' });
        } catch (error) {
            console.error(error);
            alert("Failed to create quiz.");
        }
    };

    const handleJoin = (e) => {
        e.preventDefault();
        if (joinId) navigate(`/quiz/${joinId}`);
    };

    return (
        <div className="home-container">
            <div className="action-card">
                <h2>🛠 Create a New Quiz</h2>
                <form onSubmit={handleCreate}>
                    <input 
                        type="text" placeholder="Quiz Title (e.g. Core Java Basics)" 
                        value={quizData.title} onChange={e => setQuizData({...quizData, title: e.target.value})} required 
                    />
                    <input 
                        type="text" placeholder="Category (e.g. Java, Python)" 
                        value={quizData.category} onChange={e => setQuizData({...quizData, category: e.target.value})} required 
                    />
                    <input 
                        type="number" min="1" placeholder="Number of Questions" 
                        value={quizData.numQ} onChange={e => setQuizData({...quizData, numQ: e.target.value})} required 
                    />
                    <button type="submit" className="btn-primary">Create Quiz</button>
                </form>
            </div>

            <div className="action-card">
                <h2>🚀 Join a Quiz</h2>
                <form onSubmit={handleJoin}>
                    <input 
                        type="number" placeholder="Enter Quiz ID (e.g., 1)" 
                        value={joinId} onChange={e => setJoinId(e.target.value)} required 
                    />
                    <button type="submit" className="btn-secondary">Start Quiz</button>
                </form>
            </div>
        </div>
    );
};

export default Home;