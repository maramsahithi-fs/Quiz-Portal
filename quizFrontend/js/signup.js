const form = document.getElementById("signupForm");

form.addEventListener("submit" , async function(e) {
    e.preventDefault();
    const user = {
        username: document.getElementById("username").value,
        email: document.getElementById("email").value,
        password: document.getElementById("password").value
    };
    const response = await fetch(
        " http://localhost:8765/auth-service/auth/signup", 
        {
            method: "POST",
            headers: {
                "Content-Type" : "application/json"
            } , 
            body: JSON.stringify(user)
        }
    );

    const message = await response.text();
    if(response.ok) {
        alert("Registration successful!");
        window.location.href = "login.html";
    }
     else {
        alert("An error occurred : " + message);
     }
});