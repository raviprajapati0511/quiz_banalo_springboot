import axios from 'axios';

const API_URL = 'http://localhost:8080';

export const loginUser = async (credentials) => {
    return await axios.post(`${API_URL}/auth/login`, credentials);
};

// Add this new function!
export const registerUser = async (userData) => {
    return await axios.post(`${API_URL}/auth/signup`, userData);
};
export const addQuestion = async (questionData) => {
    return await axios.post(`${API_URL}/question/add`, questionData);
};

export const createQuiz = async (category, numQ, title) => {
    return await axios.post(`${API_URL}/quiz/create`, null, {
        params: { category, numQ, title }
    });
};

export const getQuizQuestions = async (id) => {
    return await axios.get(`${API_URL}/quiz/get/${id}`);
};

export const submitQuiz = async (id, userId, responses) => {
    return await axios.post(`${API_URL}/quiz/submit/${id}`, responses, {
        params: { userId }
    });
};