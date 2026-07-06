const token = localStorage.getItem("token");
if(!token) {
    alert("Please log in to access");
    window.location.href = "login.html";
}

const form = document.getElementById("quizForm");
 
form.addEventListener("submit" , async function(e) {
    e.preventDefault();

    const quiz = {
        title: document.getElementById("title").value,
        categoryName: document.getElementById("category").value,
        numQuestions: parseInt(document.getElementById("numQuestions").value)
    };

    const token = localStorage.getItem("token");
    console.log("Token =" , token);
    const response = await fetch("http://localhost:8765/quizservice/quiz/create", {
        method: "POST",
        headers: {
            "Content-Type" : "application/json",
            "Authorization" : "Bearer " + token
            },
            body: JSON.stringify(quiz)
        }
    );

    const message = await response.text();

    if(response.ok) {
        alert("Quiz created successfully!");
        form.reset();
    }
    else {
        alert(message);
    }
});