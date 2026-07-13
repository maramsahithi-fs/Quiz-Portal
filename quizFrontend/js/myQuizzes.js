const token = localStorage.getItem("token");
if(!token) {
    alert("Session Expired! please login again.");
    window.location.href = "login.html";
}

const container = document.getElementById("quizContainer");
container.innerHTML = `
<div class = "spinner" >
    <div class = "spinner-border text-primary"></div>
<div>
`;

loadQuizzes();

async function loadQuizzes() {
    try {
        const response = await fetch("http://localhost:8765/quizservice/quiz/user" , 
            {
                headers: {
                    Authorization: "Bearer " + token 
                }
            }
        );

        if(!response.ok) {
            throw new Error("Unable to load quizzes");
        }

        const quizzes = await response.json();
        container.innerHTML = "";

        if(quizzes.length === 0) {
            container.innerHTML = `
            <div class = "empty">
                <i class= "bi bi-journal-x"></i>
                <h3>No Quizzes Found</h3>
                <p>Create your first quiz from the dashboard.</p>
            </div>
            `;
            return ;
        }

        quizzes.reverse().forEach(quiz => {
            container.innerHTML += `
            <div class="col-md-6 col-lg-4">

                <div class="card quiz-card shadow">

                    <div class="card-header">
                        ${quiz.title}
                    </div>

                    <div class="card-body">

                        <p>
                            <strong>Quiz ID :</strong>
                            ${quiz.id}
                        </p>

                        <p>
                            <strong>Questions :</strong>
                            ${quiz.questionIds.length}
                        </p>

                        <p>
                            <strong>Created By :</strong>
                            ${quiz.createdBy}
                        </p>

                        <button
                            class="btn btn-success btn-play"
                            onclick="startQuiz(${quiz.id})">

                            <i class="bi bi-play-fill"></i>

                            Start Quiz

                        </button>

                    </div>

                </div>

            </div>
            `;
        });
    }

    catch(err) {
        console.error(err);

        container.innerHTML = `
        <div class = "alert alert-danger text-center">
            Failed to load quizzes. Please try again later.
        </div>
        `;
    } 
}


function startQuiz(id) {
    window.location.href = "quiz.html?id=" + id;
}