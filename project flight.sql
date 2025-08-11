create database project2
use project2
CREATE TABLE Flights (
    flight_id INT PRIMARY KEY,
    airline VARCHAR(50),
    source VARCHAR(50),
    destination VARCHAR(50),
    departure_time TIME,
    arrival_time TIME
);
INSERT INTO Flights VALUES
(125, 'Air India', 'Delhi', 'Chennai', '07:00', '09:45'),
(126, 'Indigo', 'Mumbai', 'Goa', '11:30', '13:15'),
(127, 'SpiceJet', 'Bangalore', 'Kolkata', '16:45', '19:00'),
(128, 'Vistara', 'Ahmedabad', 'Delhi', '12:00', '14:00'),
(129, 'AirAsia', 'Chennai', 'Hyderabad', '10:00', '11:30'),
(130, 'Go First', 'Delhi', 'Patna', '09:00', '11:15'),
(131, 'Indigo', 'Kolkata', 'Mumbai', '06:30', '08:45'),
(132, 'SpiceJet', 'Pune', 'Delhi', '14:15', '16:30'),
(133, 'Air India', 'Hyderabad', 'Bangalore', '13:00', '14:00'),
(134, 'Vistara', 'Goa', 'Chennai', '17:45', '20:00'),
(135, 'AirAsia', 'Mumbai', 'Indore', '06:15', '08:00'),
(136, 'Indigo', 'Delhi', 'Jaipur', '09:30', '10:30'),
(137, 'SpiceJet', 'Lucknow', 'Delhi', '08:00', '09:30'),
(138, 'Go First', 'Delhi', 'Bangalore', '19:00', '21:30'),
(139, 'Air India', 'Nagpur', 'Hyderabad', '10:45', '12:00'),
(140, 'Vistara', 'Ahmedabad', 'Pune', '06:50', '08:30'),
(141, 'Indigo', 'Chennai', 'Delhi', '13:30', '16:15'),
(142, 'AirAsia', 'Bangalore', 'Kochi', '18:00', '19:30'),
(143, 'SpiceJet', 'Kolkata', 'Guwahati', '07:45', '09:15'),
(144, 'Go First', 'Mumbai', 'Bhopal', '11:20', '13:10'),
(145, 'Air India', 'Delhi', 'Varanasi', '08:25', '09:40'),
(146, 'Vistara', 'Pune', 'Chandigarh', '12:10', '14:30'),
(147, 'Indigo', 'Chennai', 'Coimbatore', '16:30', '17:30'),
(148, 'AirAsia', 'Hyderabad', 'Nagpur', '20:00', '21:15'),
(149, 'SpiceJet', 'Bangalore', 'Delhi', '05:00', '07:30'),
(150, 'Go First', 'Mumbai', 'Ahmedabad', '09:50', '11:15');


CREATE TABLE Passengers (
    passenger_id INT PRIMARY KEY,
    name VARCHAR(50),
    gender CHAR(1),
    age INT
);
INSERT INTO Passengers VALUES
(25, 'Akash', 'M', 24),
(26, 'Divya', 'F', 22),
(27, 'Rohit', 'M', 33),
(28, 'Sneha', 'F', 29),
(29, 'Vivek', 'M', 36),
(30, 'Kiran', 'M', 27),
(31, 'Neha', 'F', 26),
(32, 'Aravind', 'M', 25),
(33, 'Swetha', 'F', 30),
(34, 'Sathish', 'M', 32),
(35, 'Riya', 'F', 24),
(36, 'Rahul', 'M', 28),
(37, 'Pooja', 'F', 23),
(38, 'Vinoth', 'M', 34),
(39, 'Bhavya', 'F', 31),
(40, 'Ajay', 'M', 27),
(41, 'Kavitha', 'F', 28),
(42, 'Manish', 'M', 29),
(43, 'Lavanya', 'F', 25),
(44, 'Naveen', 'M', 30),
(45, 'Shruthi', 'F', 26),
(46, 'Yogesh', 'M', 24),
(47, 'Keerthi', 'F', 27),
(48, 'Santhosh', 'M', 31),
(49, 'Rekha', 'F', 33),
(50, 'Jeeva', 'M', 28);



CREATE TABLE Bookings (
    booking_id INT PRIMARY KEY,
    passenger_id INT,
    flight_id INT,
    booking_date DATE,
    seat_number VARCHAR(5),
    FOREIGN KEY (passenger_id) REFERENCES Passengers(passenger_id),
    FOREIGN KEY (flight_id) REFERENCES Flights(flight_id)
);




INSERT INTO Bookings VALUES
(225, 25, 125, '2025-08-03', '18A'),
(226, 26, 126, '2025-08-04', '19B'),
(227, 27, 127, '2025-08-05', '20C'),
(228, 28, 128, '2025-08-06', '21A'),
(229, 29, 129, '2025-08-07', '22D'),
(230, 30, 130, '2025-08-08', '23C'),
(231, 31, 131, '2025-08-03', '24B'),
(232, 32, 132, '2025-08-04', '25A'),
(233, 33, 133, '2025-08-05', '26C'),
(234, 34, 134, '2025-08-06', '27A'),
(235, 35, 135, '2025-08-07', '28B'),
(236, 36, 136, '2025-08-08', '29A'),
(237, 37, 137, '2025-08-09', '30D'),
(238, 38, 138, '2025-08-10', '31C'),
(239, 39, 139, '2025-08-11', '32B'),
(240, 40, 140, '2025-08-12', '33A'),
(241, 41, 141, '2025-08-13', '34C'),
(242, 42, 142, '2025-08-14', '35B'),
(243, 43, 143, '2025-08-15', '36A'),
(244, 44, 144, '2025-08-16', '37D'),
(245, 45, 145, '2025-08-17', '38C'),
(246, 46, 146, '2025-08-18', '39A'),
(247, 47, 147, '2025-08-19', '40B'),
(248, 48, 148, '2025-08-20', '41C'),
(249, 49, 149, '2025-08-21', '42A'),
(250, 50, 150, '2025-08-22', '43D');


CREATE TABLE Payments (
    payment_id INT PRIMARY KEY,
    booking_id INT,
    amount DECIMAL(10,2),
    payment_method VARCHAR(20),
    payment_date DATE,
    FOREIGN KEY (booking_id) REFERENCES Bookings(booking_id)
);


INSERT INTO Payments VALUES
(325, 225, 4200.00, 'UPI', '2025-08-03'),
(326, 226, 4100.00, 'Credit Card', '2025-08-04'),
(327, 227, 3900.00, 'Cash', '2025-08-05'),
(328, 228, 3700.00, 'UPI', '2025-08-06'),
(329, 229, 3500.00, 'Net Banking', '2025-08-07'),
(330, 230, 4400.00, 'UPI', '2025-08-08'),
(331, 231, 4600.00, 'Credit Card', '2025-08-03'),
(332, 232, 4700.00, 'Cash', '2025-08-04'),
(333, 233, 4000.00, 'UPI', '2025-08-05'),
(334, 234, 3900.00, 'Net Banking', '2025-08-06'),
(335, 235, 4200.00, 'Cash', '2025-08-07'),
(336, 236, 4300.00, 'UPI', '2025-08-08'),
(337, 237, 3900.00, 'Credit Card', '2025-08-09'),
(338, 238, 4100.00, 'UPI', '2025-08-10'),
(339, 239, 4000.00, 'Net Banking', '2025-08-11'),
(340, 240, 4500.00, 'Cash', '2025-08-12'),
(341, 241, 4600.00, 'UPI', '2025-08-13'),
(342, 242, 4700.00, 'Credit Card', '2025-08-14'),
(343, 243, 4200.00, 'Cash', '2025-08-15'),
(344, 244, 4300.00, 'UPI', '2025-08-16'),
(345, 245, 4100.00, 'Credit Card', '2025-08-17'),
(346, 246, 4000.00, 'UPI', '2025-08-18'),
(347, 247, 4400.00, 'Cash', '2025-08-19'),
(348, 248, 4500.00, 'UPI', '2025-08-20'),
(349, 249, 4600.00, 'Net Banking', '2025-08-21'),
(350, 250, 4700.00, 'UPI', '2025-08-22');


