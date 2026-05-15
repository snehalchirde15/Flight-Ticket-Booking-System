<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Airline Ticket Booking | Home</title>
<style>


.search {
    background: rgba(255, 255, 255, 0.97);
    padding: 25px;
    border-radius: 14px;

   
    margin: 40px auto;

    
    border: 2px solid #003366;

   
    display: grid;
    grid-template-columns: repeat(auto-fit, minmax(160px, 1fr));
    gap: 20px;

    max-width: 1000px;
    box-shadow: 0 12px 35px rgba(0,0,0,0.25);
}


.search select,
.search input[type="date"] {
    padding: 14px;
    font-size: 14px;
    border-radius: 10px;

    
    border: 1px solid #bbb;
    width: 100%;
}


.search input[type="date"],
.search select[name="travellars"] {
    margin-right: 10px;
}


.search select:focus,
.search input:focus {
    border-color: #003366;
    box-shadow: 0 0 5px rgba(0,51,102,0.3);
    outline: none;
}


.search button {
    background: #003366;
    color: white;
    border: none;
    border-radius: 10px;
    padding: 14px;
    font-size: 15px;
    cursor: pointer;
}

.search button:hover {
    background: #0055aa;
}


@media (max-width: 600px) {
    .search {
        grid-template-columns: 1fr;
    }
}
.date-traveller {
    display: flex;
    gap: 30px;              
}

.date-traveller input,
.date-traveller select {
    flex: 1;
}

.best-routes {
    padding: 50px 40px;
    text-align: center;
}

.best-routes h2 {
    margin-bottom: 30px;
    color: #003366;
}


.routes-grid {
    display: grid;
    grid-template-columns: repeat(auto-fit, minmax(250px, 1fr));
    gap: 25px;
}


.route-card {
    position: relative;
    border-radius: 18px;
    overflow: hidden;
    text-decoration: none;
    box-shadow: 0 10px 25px rgba(0,0,0,0.2);
    transition: transform 0.3s ease;
}

.route-card:hover {
    transform: scale(1.03);
}


.route-card img {
    width: 100%;
    height: 220px;
    object-fit: cover;
}


.route-info {
    position: absolute;
    bottom: 0;
    width: 100%;
    padding: 15px;
    background: linear-gradient(transparent, rgba(0,0,0,0.8));
    color: white;
    text-align: left;
}

.route-info h3 {
    margin: 0;
    font-size: 18px;
}

.route-info p {
    margin: 5px 0 0;
    font-size: 14px;
}

     
</style>

</head>
<body>

<jsp:include page="/components/header.jsp"/>

<form action="${pageContext.request.contextPath}/SearchServlet" method="post" class="search">

		<select name="from" required>
		   <option value="">from</option>
		   <option>Pune</option>
		   <option>Mumbai</option>
		   <option>Delhi</option>
		   <option>Hydrabad</option>
		</select>
		
		<select name="to" required>
		  <option value="">to</option>
		  <option>Mumbai</option>
		  <option>Delhi</option>
		  <option>Hydrabad</option>
		  <option>Pune</option>	
		</select>
		
		
    <input type="date" name="departureDate" required>
  
  
  
    <select name="travellars" required >
        <option value="">Traveller</option>
        <option value="1">1</option>
        <option value="2">2</option>
        <option value="3">3</option>
    </select>


		
		 <select name="classType">
        <option value="Economy">Economy</option>
        <option value="Business">Business</option>
    </select>

    <button type="submit">Search Flights</button>
</form>

<section class="best-routes">
   <h2>Best Routes & Destinations</h2>
   
   <div class="routes-grid">
       <a href="search.jsp?from=Pune&to=Mumbai" class="route-card">
         <img src="http://3.bp.blogspot.com/-7YiTuTMAwwE/UGw4bDIOb4I/AAAAAAAAADI/T8R78H50rgM/s1600/India-Gate-New-Delhi.jpg" alt="Mumbai">
         <div class="route-info">
              <h3>Pune -> Mumbai</h3>
              <p>Gateway of India * Marine Drive</p>
         </div>
       
       </a>
   
     <a href="search.jsp"from=Delhi&to=Agra" class="route-card">
     		<img src="https://i.natgeofe.com/n/8eba070d-14e5-4d07-8bab-9db774029063/93080_4x3.jpg" alt="Agra">
     		<div class="route-info">
     		  <h3>Delhi -> Agra</h3>
     		  <p>Taj Mahal * Heritage City</p>
     		</div>
     </a>
     
       <a href="search.jsp?from=Mumbai&to=Goa" class="route-card">
            <img src="https://tse4.mm.bing.net/th/id/OIP.Po2sXyaDZC94tPBjJE21wgHaEo?pid=Api&P=0&h=180" alt="Goa">
            <div class="route-info">
                <h3>Mumbai → Goa</h3>
                <p>Beaches • Nightlife</p>
            </div>
        </a>

        <a href="search.jsp?from=Delhi&to=Bangalore" class="route-card">
            <img src="https://2.bp.blogspot.com/-cUuz9LcSixc/Wq1Gnq7ShvI/AAAAAAAAABY/0bwqU4l2NRYOR4SHFp99d65_m6tN3DRwgCLcBGAs/s1600/Bangalore_At_Night-640x360.jpg" alt="Bangalore">
            <div class="route-info">
                <h3>Delhi → Bangalore</h3>
                <p>IT Hub • Startup City</p>
            </div>
        </a>
        
   </div>


</section>



</body>
</html>
