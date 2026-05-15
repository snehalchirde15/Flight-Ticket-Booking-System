package com.model;

public class Flight {

    private String flightName;
    private String fromCity;
    private String toCity;
    private String departureTime;
    private String arrivalTime;
    private String seatType;
    private int seatsAvailable;

    // setter methods
    public void setFlightName(String flightName) {
        this.flightName = flightName;
    }

    public void setFromCity(String fromCity) {
        this.fromCity = fromCity;
    }

    public void setToCity(String toCity) {
        this.toCity = toCity;
    }

    public void setDepartureTime(String departureTime) {
        this.departureTime = departureTime;
    }

    public void setArrivalTime(String arrivalTime) {
        this.arrivalTime = arrivalTime;
    }

    public void setSeatType(String seatType) {
        this.seatType = seatType;
    }

    public void setSeatsAvailable(int seatsAvailable) {
        this.seatsAvailable = seatsAvailable;
    }

    // getter methods (VERY IMPORTANT for JSP)
    public String getFlightName() {
        return flightName;
    }

    public String getFromCity() {
        return fromCity;
    }

    public String getToCity() {
        return toCity;
    }

    public String getDepartureTime() {
        return departureTime;
    }

    public String getArrivalTime() {
        return arrivalTime;
    }

    public String getSeatType() {
        return seatType;
    }

    public int getSeatsAvailable() {
        return seatsAvailable;
    }
}
