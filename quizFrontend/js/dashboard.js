const token = localStorage.getItem("token");
if(token === null) {
    window.location.href = "login.html";
}
if(!token) {
alert("Please log in to access");
window.location.href = "login.html";
}

const createQuizBtn = document.getElementById("createQuizBtn");
const startQuizBtn = document.getElementById("startQuizBtn");
const viewResultBtn = document.getElementById("viewResultsBtn");

const username = localStorage.getItem("username");
if(username) {
    document.getElementById("username").innerText = username;
}

document.querySelector("#username").innerHTML =  username;

function logout() {
    const logoutModal = new bootstrap.Modal(document.getElementById("logoutModal"));
    logoutModal.show();
}

// createQuiz
createQuizBtn.addEventListener("click" , function () {
    window.location.href = "createQuiz.html";
});

// StartQuiz
startQuizBtn.addEventListener("click" , function () {
    window.location.href = "viewQuizzes.html";
});

//viewResult
viewResultBtn.addEventListener("click" , function() {
    window.location.href = "result.html";
})

function logout() {
    const modal = new bootstrap.Modal(document.getElementById("logoutModal"));
    modal.show();
}
  
function confirmLogout() {
    localStorage.removeItem("token");
    localStorage.removeItem("username");
    window.location.href = "login.html";
}

function openResults() {
    window.location.href = "myResults.html";
}

function viewMyQuizzes() {
    window.location.href = "myQuizzes.html";
}