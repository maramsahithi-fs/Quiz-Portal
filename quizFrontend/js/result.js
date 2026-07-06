const token = localStorage.getItem("token");
if(!token) {
    alert("Session Expired.");
    localStorage.removeItem("token");
    window.location.href = "login.html";
}

const score = parseInt(localStorage.getItem("score"));
const total = parseInt(localStorage.getItem("totalQuestions"));

document.getElementById("score").innerHTML = score + " / " + total ;

const percentage = Math.round((score / total) * 100) ;

document.getElementById("percentage").innerHTML = percentage + " % ";

const msg = document.getElementById("message");

if(percentage >= 90) {
    msg.innerHTML = "Excellent!";
    msg.className = "text-success";
} 
else if(percentage >= 70) {
    msg.innerHTML = "Great Job!";
    msg.className = "text-primary";
}
else if(percentage >= 50) {
    msg.innerHTML = "Good Effort!";
    msg.className = "text-warning";
}
else {
    msg.innerHTML = "Keep Practicing!";
    msg.className = "text-danger";
}

function goHome() {
    window.location.href = "dashboard.html";
}

function retakeQuiz() {
    const id = localStorage.getItem("quizId");
    window.location.href = "quiz.html?id=" + id;
}