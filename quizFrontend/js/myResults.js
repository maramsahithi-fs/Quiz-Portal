const token = localStorage.getItem("token");
const username = localStorage.getItem("username");

if (!token) {
  alert("Session Expired");
  window.location.href = "login.html";
}

fetch(`http://localhost:8765/resultservice/result/user/${username}`, {
  method: "GET",
  headers: {
    Authorization: "Bearer " + token,
  }
})
  .then((response) => response.json())
  .then((results) => {
    const container = document.getElementById("resultContainer");
    container.innerHTML = "";
    if (results.length === 0) {
      container.innerHTML = `
         <div class = "empty">
                <i class= "bi bi-clock-history"></i>
                <h3>No Quizzes Found</h3>
                <p>Create your first quiz from the dashboard.</p>
            </div>
        `;
      return;
    }

    results.reverse();

    results.forEach(result => {

    const percentage = Math.round((result.score / result.totalQuestions) * 100);

    let message = "";
    let color = "";

    if (percentage >= 90) {
      message = "Excellent!";
      color = "success";
    } else if (percentage >= 70) {
      message = "Great Job!";
      color = "primary";
    } else if (percentage >= 50) {
      message = "Good Effort!";
      color = "warning";
    } else {
      message = "Keep Practicing";
      color = "danger";
    }

    const date = new Date(result.submittedAt);
    const card = `
    <div class="card result-card shadow mb-4">
    <div class="card-body">
    <div class="row align-items-center">
    <div class="col-md-2 text-center">
    <div class="score-circle">
    ${result.score}/${result.totalQuestions}
    </div>
    </div>

    <div class="col-md-7">
    
    <h4>${result.quizTitle}</h4>
    <p class = "mb-1>Percentage : 
    <strong>${percentage}%</strong>
    </p>
     <p class="date mb-0">
     ${date.toLocaleString()}
     </p>
     </div>
        <div class="col-md-3 text-end">
            <span class="badge bg-${color} badge-score p-3">
                 ${message}
             </span>

         </div>

       </div>

        </div>
    </div>
    `;

    container.innerHTML += card;
  });
})
.catch(err => {
    console.log(err);

    document.getElementById("resultContainer").innerHTML = 
     `
     <div class = "alert alert-danger text-center">
     Unable to Load Results.
     </div>
    `;
});