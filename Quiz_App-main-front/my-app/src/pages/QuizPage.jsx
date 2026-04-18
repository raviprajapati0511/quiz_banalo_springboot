import { useEffect, useState } from 'react';
import { useParams, useNavigate } from 'react-router-dom';
import { getQuizQuestions, submitQuiz } from '../api/api';
import QuestionCard from '../components/QuestionCard';
import './QuizPage.css';

const QuizPage = () => {
    const { id } = useParams();
    const navigate = useNavigate();
    const [questions, setQuestions] = useState([]);
    const [answers, setAnswers] = useState({});
    const [loading, setLoading] = useState(true);
    
    // TIMER SETTING: 300 seconds = 5 minutes
    const [timeLeft, setTimeLeft] = useState(300);

    // Get current user to send their ID when submitting
    const user = JSON.parse(localStorage.getItem('user'));

    useEffect(() => {
        const fetchQuestions = async () => {
            try {
                const response = await getQuizQuestions(id);
                setQuestions(response.data);
                setLoading(false);
            } catch (error) {
                console.error("Error fetching questions", error);
                setLoading(false);
            }
        };
        fetchQuestions();
    }, [id]);

    // Timer Logic
    useEffect(() => {
        if (loading) return;
        if (timeLeft <= 0) {
            alert("⏱ Time is up! Submitting automatically.");
            handleSubmit();
            return;
        }
        const timerId = setInterval(() => setTimeLeft(prev => prev - 1), 1000);
        return () => clearInterval(timerId);
    }, [timeLeft, loading]);

    const formatTime = () => {
        const minutes = Math.floor(timeLeft / 60);
        const seconds = ('0' + (timeLeft % 60)).slice(-2);
        return `${minutes}:${seconds}`;
    };

    const handleSelectOption = (questionId, optionValue) => {
        setAnswers({ ...answers, [questionId]: optionValue });
    };

    const handleSubmit = async () => {
        const formattedResponses = questions.map(q => ({
            id: q.id,
            response: answers[q.id] || "" 
        }));

        try {
            // Passing the ID, the userId, and the responses
            const result = await submitQuiz(id, user.id, formattedResponses);
            navigate('/result', { state: { score: result.data, total: questions.length } });
        } catch (error) {
            console.error("Error submitting", error);
            alert("Failed to submit quiz.");
        }
    };

    if (loading) return <div className="loader">Loading Quiz...</div>;
    if (!questions.length) return <div className="loader">Quiz not found or empty.</div>;

    return (
        <div className="quiz-page">
            <div className="quiz-header" style={{ position: 'sticky', top: 0, background: '#f4f7f6', padding: '10px 0', borderBottom: '2px solid #e0e6ed', zIndex: 100 }}>
                <h2>Quiz #{id}</h2>
                <h2 style={{ color: timeLeft < 60 ? 'red' : '#e67e22', margin: 0 }}>⏱ {formatTime()}</h2>
                <span className="progress">Answered: {Object.keys(answers).length} / {questions.length}</span>
            </div>
            
            <div style={{ marginTop: '20px' }}>
                {questions.map((q) => (
                    <QuestionCard key={q.id} question={q} selectedOption={answers[q.id]} onSelectOption={handleSelectOption} />
                ))}
            </div>

            <button className="submit-btn" onClick={handleSubmit}>Submit Quiz</button>
        </div>
    );
};

export default QuizPage;