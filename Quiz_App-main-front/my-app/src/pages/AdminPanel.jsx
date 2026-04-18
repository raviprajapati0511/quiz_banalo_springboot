import { useState } from 'react';
import { createQuiz, addQuestion } from '../api/api';
import { useNavigate } from 'react-router-dom';
import './Home.css';

const AdminPanel = () => {
    const navigate = useNavigate();
    
    // State for creating a quiz
    const [quizData, setQuizData] = useState({ category: '', numQ: 5, title: '' });
    
    // State for adding a new question
    const [newQuestion, setNewQuestion] = useState({
        questionTitle: '',
        option1: '', option2: '', option3: '', option4: '',
        rightAnswer: '',
        difficultylevel: 'Easy',
        category: ''
    });

    const handleLogout = () => {
        localStorage.removeItem('user');
        navigate('/');
    }

    const handleCreateQuiz = async (e) => {
        e.preventDefault();
        try {
            const response = await createQuiz(quizData.category, quizData.numQ, quizData.title);
            alert(`Quiz Created Successfully! Give Quiz ID #${response.data} to your students.`);
            setQuizData({ ...quizData, title: '' }); // Reset title
        } catch (error) {
            alert("Failed to create quiz. Check if you have enough questions in that category.");
        }
    };

    const handleAddQuestion = async (e) => {
        e.preventDefault();
        try {
            await addQuestion(newQuestion);
            alert("Question successfully added to the database!");
            // Reset the form but keep the category and difficulty to make adding multiple questions faster
            setNewQuestion({
                ...newQuestion,
                questionTitle: '', option1: '', option2: '', option3: '', option4: '', rightAnswer: ''
            });
        } catch (error) {
            console.error(error);
            alert("Failed to add question.");
        }
    };

    return (
        <div className="home-container" style={{ display: 'grid', gridTemplateColumns: '1fr 1fr', gap: '2rem' }}>
            
            {/* LEFT COLUMN: Create Quiz */}
            <div className="action-card">
                <h2>🛠 Create a Quiz</h2>
                <p>Generate a test from your database.</p>
                <form onSubmit={handleCreateQuiz} style={{ display: 'flex', flexDirection: 'column', gap: '10px' }}>
                    <input type="text" placeholder="Quiz Title" value={quizData.title} onChange={e => setQuizData({...quizData, title: e.target.value})} required />
                    <input type="text" placeholder="Category (e.g. Java)" value={quizData.category} onChange={e => setQuizData({...quizData, category: e.target.value})} required />
                    <input type="number" min="1" placeholder="Number of Questions" value={quizData.numQ} onChange={e => setQuizData({...quizData, numQ: e.target.value})} required />
                    <button type="submit" className="btn-primary">Create Quiz</button>
                </form>
                
                <button onClick={handleLogout} className="btn-secondary" style={{marginTop: '2rem', background: '#e74c3c', width: '100%'}}>Logout</button>
            </div>

            {/* RIGHT COLUMN: Add New Question */}
            <div className="action-card">
                <h2>📝 Add New Question</h2>
                <p>Insert a new question into the database.</p>
                <form onSubmit={handleAddQuestion} style={{ display: 'flex', flexDirection: 'column', gap: '8px' }}>
                    <textarea 
                        placeholder="Type your question here..." 
                        value={newQuestion.questionTitle} 
                        onChange={e => setNewQuestion({...newQuestion, questionTitle: e.target.value})} 
                        required 
                        style={{ padding: '10px', borderRadius: '5px', border: '1px solid #ccc', resize: 'vertical' }}
                    />
                    
                    <div style={{ display: 'grid', gridTemplateColumns: '1fr 1fr', gap: '8px' }}>
                        <input type="text" placeholder="Option 1" value={newQuestion.option1} onChange={e => setNewQuestion({...newQuestion, option1: e.target.value})} required />
                        <input type="text" placeholder="Option 2" value={newQuestion.option2} onChange={e => setNewQuestion({...newQuestion, option2: e.target.value})} required />
                        <input type="text" placeholder="Option 3" value={newQuestion.option3} onChange={e => setNewQuestion({...newQuestion, option3: e.target.value})} required />
                        <input type="text" placeholder="Option 4" value={newQuestion.option4} onChange={e => setNewQuestion({...newQuestion, option4: e.target.value})} required />
                    </div>

                    <input type="text" placeholder="Right Answer (Must exactly match one option)" value={newQuestion.rightAnswer} onChange={e => setNewQuestion({...newQuestion, rightAnswer: e.target.value})} required style={{ border: '2px solid #2ecc71' }}/>
                    
                    <div style={{ display: 'grid', gridTemplateColumns: '1fr 1fr', gap: '8px' }}>
                        <select value={newQuestion.difficultylevel} onChange={e => setNewQuestion({...newQuestion, difficultylevel: e.target.value})} style={{ padding: '8px' }}>
                            <option value="Easy">Easy</option>
                            <option value="Medium">Medium</option>
                            <option value="Hard">Hard</option>
                        </select>
                        <input type="text" placeholder="Category (e.g. Java)" value={newQuestion.category} onChange={e => setNewQuestion({...newQuestion, category: e.target.value})} required />
                    </div>

                    <button type="submit" className="btn-secondary" style={{ background: '#2ecc71' }}>Add Question to Database</button>
                </form>
            </div>

        </div>
    );
};

export default AdminPanel;