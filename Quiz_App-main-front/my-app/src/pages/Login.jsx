import { useState } from 'react';
import { useNavigate } from 'react-router-dom';
import { loginUser, registerUser } from '../api/api';
import './Home.css';

const Login = () => {
    const navigate = useNavigate();
    // State to toggle between Login and Signup modes
    const [isLoginMode, setIsLoginMode] = useState(true);
    
    // State for the form data
    const [formData, setFormData] = useState({ 
        username: '', 
        password: '',
        role: 'STUDENT' // Default role for new signups
    });

   const handleSubmit = async (e) => {
        e.preventDefault();
        
        console.log("1. Button clicked! Mode:", isLoginMode ? "LOGIN" : "SIGNUP");
        console.log("2. Data being sent:", formData);

        if (isLoginMode) {
            // LOGIN LOGIC
            try {
                console.log("3. Sending login request to backend...");
                const res = await loginUser({ username: formData.username, password: formData.password });
                
                console.log("4. Backend responded with:", res.data);
                const user = res.data;
                
                // Save to local storage
                localStorage.setItem('user', JSON.stringify(user));
                console.log("5. Saved to LocalStorage. Redirecting...");
                
                if (user.role.toUpperCase() === 'ADMIN') {
                    window.location.href = '/admin';
                } else {
                    window.location.href = '/student';
                }
            } catch (error) {
                console.error("🚨 LOGIN ERROR DETECTED:", error);
                if (error.response && error.response.status === 401) {
                    alert("Incorrect username or password!");
                } else {
                    alert("Cannot reach the server. Is Spring Boot running?");
                }
            }
        } else {
            // SIGNUP LOGIC
            try {
                console.log("3. Sending signup request...");
                await registerUser(formData);
                console.log("4. Signup successful!");
                alert("Account created successfully! You can now log in.");
                setIsLoginMode(true); 
                setFormData({ ...formData, password: '' }); 
            } catch (error) {
                console.error("🚨 SIGNUP ERROR DETECTED:", error);
                alert("Username is already taken or registration failed.");
            }
        }
    };

    return (
        <div className="home-container" style={{ display: 'flex', justifyContent: 'center' }}>
            <div className="action-card" style={{ width: '400px', textAlign: 'center' }}>
                <h2>{isLoginMode ? '🔑 System Login' : '📝 Create Account'}</h2>
                
                <form onSubmit={handleSubmit}>
                    <input 
                        type="text" 
                        placeholder="Username" 
                        value={formData.username}
                        required
                        onChange={e => setFormData({...formData, username: e.target.value})} 
                    />
                    
                    <input 
                        type="password" 
                        placeholder="Password" 
                        value={formData.password}
                        required
                        onChange={e => setFormData({...formData, password: e.target.value})} 
                    />

                    {/* Only show the Role dropdown if we are in Signup mode */}
                    {!isLoginMode && (
                        <select 
                            value={formData.role} 
                            onChange={e => setFormData({...formData, role: e.target.value})}
                            style={{ width: '100%', padding: '0.8rem', marginBottom: '1rem', borderRadius: '6px', border: '1px solid #ccc' }}
                        >
                            <option value="STUDENT">Student</option>
                            <option value="ADMIN">Admin</option>
                        </select>
                    )}

                    <button type="submit" className="btn-primary">
                        {isLoginMode ? 'Login' : 'Sign Up'}
                    </button>
                </form>

                {/* Toggle Button */}
                <p style={{ marginTop: '1.5rem', fontSize: '0.9rem', color: '#7f8c8d' }}>
                    {isLoginMode ? "Don't have an account?" : "Already have an account?"}
                    <button 
                        type="button" 
                        onClick={() => setIsLoginMode(!isLoginMode)}
                        style={{ background: 'none', border: 'none', color: '#3498db', cursor: 'pointer', textDecoration: 'underline', padding: '0 5px' }}
                    >
                        {isLoginMode ? "Sign Up Here" : "Log In Here"}
                    </button>
                </p>
            </div>
        </div>
    );
};

export default Login;