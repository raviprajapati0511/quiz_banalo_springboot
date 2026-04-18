import "./QuizCard.css";
import { useNavigate } from "react-router-dom";

export default function QuizCard({ quiz }) {
  const navigate = useNavigate();

  return (
    <div className="quiz-card">
      <h2>{quiz.title}</h2>
      <p>{quiz.description}</p>

      <button onClick={() => navigate(`/quiz/${quiz.id}`)}>
        Start Quiz
      </button>
    </div>
  );
}