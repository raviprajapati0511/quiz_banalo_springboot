import { Link } from 'react-router-dom';
import './Navbar.css';

const Navbar = () => {
    return (
        <nav className="navbar">
            <div className="navbar-brand">
                <Link to="/">🧠 QuizMaster Pro</Link>
            </div>
        </nav>
    );
};

export default Navbar;