const form = document.getElementById("loginForm");
form.addEventListener("submit" , async function(e) {
	e.preventDefault();
	const user = {
		usernameOrEmail: document.getElementById("usernameOrEmail").value , 
		password: document.getElementById("password").value
	};
	
	const response = await fetch("http://localhost:8765/auth-service/auth/login" , {
		method : "POST",
		headers : {
			"Content-Type" : "application/json"
		},
		body : JSON.stringify(user)
	});
	
	if(response.ok) {
		const token = await response.text();
		localStorage.setItem("token" , token);
		localStorage.setItem("username" , user.usernameOrEmail);
		alert("Login Successfull"); 
		window.location.href = "dashboard.html" ;
	}
	else {
		alert("Invalid Credentials");
	}
});
