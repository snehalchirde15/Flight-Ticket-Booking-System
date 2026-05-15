
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>


<style>
.login_form {
    width: 350px;
    margin: 60px auto;
    padding: 25px;
    border-radius: 8px;
    background-color: #f4f6f7;
    box-shadow: 0 6px 15px rgba(0,0,0,0.1);
}

.login_form label {
    font-weight: bold;
    display: block;
    margin-top: 12px;
}

.login_form input {
    width: 100%;
    padding: 10px;
    margin-top: 6px;
    border: 1px solid #ccc;
    border-radius: 5px;
}

.login_form button {
    width: 100%;
    margin-top: 18px;
    padding: 10px;
    background-color: #0a3d62;
    color: white;
    border: none;
    font-size: 16px;
    cursor: pointer;
    border-radius: 5px;
}

.login_form button:hover {
    background-color: #07426a;
}

.signup-link {
    text-align: center;
    margin-top: 15px;
    font-size: 14px;
}

.signup-link a {
    color: #0a3d62;
    text-decoration: none;
    font-weight: bold;
}

.signup-link a:hover {
    text-decoration: underline;
}

</style>


</head>
<body>

        <jsp:include page="/components/header.jsp"/>
     <form class="login_form" onsubmit="return register()"
     action="${pageContext.request.contextPath}/RegisterServlet"
      method="post">
       <label>Enter First Name</label>
       <input type="text" id="f_name" name="FirstName"><br>
       <label>Enter Last Name</label>
       <input type="text" id="l_name" name="LastName"><br>
      
       <label>Enter Phone number</label>
       <input type="number" id="no" name="PhoneNumber"><br>
       
        <label>Enter User Name</label>
       <input type="text" id="user_name" name="UserName"><br>
       
       <label>Enter Password</label>
       <input type="text" id="password" name="Password">
       
       <button type="submit">Register</button>
     </form>
     
     
     <script>
      function register(){
    	  
    	 let f= document.getElementById("f_name").value.trim();
    	 let l = document.getElementById("l_name").value.trim();
    	 let n = document.getElementById("no").value.trim();
    	 let u = document.getElementById("user_name").value.trim();
    	 let p = document.getElementById("password").value.trim();
    	 
    	 
    	 if(f==""){
    		 alert("Enter First Name");
    		 return false;
    	 }
    	 
    	 if(l==""){
    		 alert("Enter Last Name");
    		 return false;
    	 }
    	 
    	 if(n==""){
    		 alert("Enter Phone Number");
    		 return false;
    	 }
    	 
    	 if(u==""){
    		 alert("Enter User Name");
    		 return false;
    	 }
    	 
    	 if(p==""){
    		 alert("Enter Password");
    		 return false;
    	 }
    	 
    	 let regex_n = /^[a-zA-Z0-9._]{4,20}$/;
    	 let regex_p = .*[!@#$%^&*(),.?":{}|<>].*;

    	 
    	 if( !regex_n.test(u)){
    		 alert("Username must be 4–20 characters");
    	        return false;
    	 }
    	 
    	 if(!regex_p.test(p)){
    		 alert("Password must contain uppercase, lowercase, number & special character");
    	        return false;
    	 }
    	 
    	 alert("Register Succcesfull");
    	 return true;
    	 
      }
       
</script>
</body>


</html>