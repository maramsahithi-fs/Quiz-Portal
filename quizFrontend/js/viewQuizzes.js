const token = localStorage.getItem("token");
if (!token) {
  window.location.href = "login.html";
}

async function loadQuizzes() {
  const response = await fetch("http://localhost:8765/quizservice/quiz/all", {
    headers: {
      Authorization: "Bearer " + token,
    },
  });

  if(!response.ok) {
    console.log(await response.text());
    alert("Failed to load quizzes");
    return ;
  }

  if(response.status === 401){
    localStorage.removeItem("token");
    alert("Session expired. Please login again.");
    window.location.href = "login.html";
  }

  const quizzes = await response.json();
//   console.log(quizzes);

  const container = document.getElementById("quizContainer");

  quizzes.forEach((quiz) => {
    container.innerHTML += `
        <div class = "col-md-4">
        <div class = "card shadow h-100">
        <div class = "card-body text-center">
          <i class="bi bi-journal-text display-3 text-primary"></i>
          <h4 class ="mt-3">${quiz.title}</h4>
          <p>
          Quiz ID : <b>${quiz.id} </b>
          </p>
           <button
                        class="btn btn-success start-btn"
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
loadQuizzes();

function startQuiz(id) {
  window.location.href = `quiz.html?id=${id}`;
}
