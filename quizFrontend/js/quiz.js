const token = localStorage.getItem("token");

if(!token) {
    window.location.href = "login.html";
} 
const params = new URLSearchParams(window.location.search);
const quizId = params.get("id");
localStorage.setItem("quizId" , quizId);
async function loadQuiz(){
    const response = await fetch(
        `http://localhost:8765/quizservice/quiz/get/${quizId}`,
        {
            headers : {
                Authorization : "Bearer " + token 
            }
        }
    );
    if(response.status === 401) {
       alert("Session Expired.");
       localStorage.removeItem("token");
       location.href = "login.html";
       return ;
    }

    const questions = await response.json();
    localStorage.setItem("totalQuestions" , questions.length);
    const container = document.getElementById("questionContainer");
    questions.forEach((q , index) => {
        container.innerHTML += 
        `
         <div class="card question-card shadow">

            <div class="card-body">

                <h5> ${index + 1}.${q.questionTitle} </h5>

            <div class="option">

                    <input type="radio" name = "q${q.id}" value = "${q.option1}">${q.option1}</div>
         <div class="option">

                    <input type="radio"
                    name="q${q.id}"
                    value="${q.option2}">

                    ${q.option2}

                </div>

                <div class="option">

                    <input type="radio"
                    name="q${q.id}"
                    value="${q.option3}">

                    ${q.option3}

                </div>

                <div class="option">

                    <input type="radio"
                    name="q${q.id}"
                    value="${q.option4}">

                    ${q.option4}

                </div>

            </div>

        </div>

        `;
    }); 
}

loadQuiz();

document.getElementById("quizForm").addEventListener("submit" , submitQuiz);
async function submitQuiz(e) {
    e.preventDefault();

    let responses = [];

    document.querySelectorAll(".question-card").forEach(card => {
        const radio = card.querySelector("input[type=radio]:checked");

        if(radio) {
            responses.push({
                id:Number(radio.name.substring(1)),
                response:radio.value
            });
        }
    });

    const username = localStorage.getItem("username");
    const response = await fetch(
        `http://localhost:8765/quizservice/quiz/submit/${quizId}`,
        {
            method : "POST",
            headers : {
                "Content-Type" : "application/json",
                Authorization : "Bearer " + token,
                "Username" : username
            },
            body : JSON.stringify(responses)
        }
    );

    const score = await response.text();
    localStorage.setItem("score" , score);
     
    
    window.location.href = "result.html";
 
}