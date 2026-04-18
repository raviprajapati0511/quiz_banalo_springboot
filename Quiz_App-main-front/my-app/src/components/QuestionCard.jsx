import './QuestionCard.css';

const QuestionCard = ({ question, selectedOption, onSelectOption }) => {
    const options = [question.option1, question.option2, question.option3, question.option4];

    return (
        <div className="question-card">
            <h3>{question.questionTitle}</h3>
            <div className="options-grid">
                {options.map((opt, index) => (
                    opt && (
                        <div 
                            key={index} 
                            className={`option-item ${selectedOption === opt ? 'selected' : ''}`}
                            onClick={() => onSelectOption(question.id, opt)}
                        >
                            {opt}
                        </div>
                    )
                ))}
            </div>
        </div>
    );
};

export default QuestionCard;