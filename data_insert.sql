INSERT INTO RoomType (Name, Price, Capacity, Description) VALUES
('Standard', 50.00, 2, 'Standard double bed'),
('Deluxe', 80.00, 3, 'Deluxe with sea view');

INSERT INTO Room (TypeID, Status, Floor, RoomNumber) VALUES
(1, 'AVAILABLE', 1, '101'),
(2, 'AVAILABLE', 3, '301');

INSERT INTO Guest (Name, Phone, Email, Address) VALUES
('Nguyen Van A','0909123456','a@example.com','Hanoi, VN');
