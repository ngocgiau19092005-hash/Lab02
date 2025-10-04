-- Guests
CREATE TABLE Guest (
  GuestID      BIGINT AUTO_INCREMENT PRIMARY KEY,
  Name         VARCHAR(200) NOT NULL,
  Phone        VARCHAR(20),
  Email        VARCHAR(200),
  Address      TEXT,
  CreatedAt    TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- RoomTypes
CREATE TABLE RoomType (
  TypeID       BIGINT AUTO_INCREMENT PRIMARY KEY,
  Name         VARCHAR(100) NOT NULL,
  Price        DECIMAL(12,2) NOT NULL,
  Capacity     INT NOT NULL,
  Description  TEXT
);

-- Rooms
CREATE TABLE Room (
  RoomID       BIGINT AUTO_INCREMENT PRIMARY KEY,
  TypeID       BIGINT NOT NULL,
  Status       VARCHAR(20) NOT NULL DEFAULT 'AVAILABLE', -- AVAILABLE, OCCUPIED, MAINTENANCE, HOLD
  Floor        INT,
  RoomNumber   VARCHAR(50),
  FOREIGN KEY (TypeID) REFERENCES RoomType(TypeID)
);

-- Staff
CREATE TABLE Staff (
  StaffID      BIGINT AUTO_INCREMENT PRIMARY KEY,
  Name         VARCHAR(200) NOT NULL,
  Role         VARCHAR(50), -- Receptionist, Manager, Housekeeping
  Username     VARCHAR(100) UNIQUE,
  PasswordHash VARCHAR(255) NOT NULL,
  CreatedAt    TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Reservations
CREATE TABLE Reservation (
  ResvID       BIGINT AUTO_INCREMENT PRIMARY KEY,
  GuestID      BIGINT NOT NULL,
  RoomID       BIGINT, -- assigned room (nullable until check-in)
  StaffID      BIGINT, -- receptionist who handled it (nullable)
  CheckInDate  DATE NOT NULL,
  CheckOutDate DATE NOT NULL,
  Status       VARCHAR(30) NOT NULL DEFAULT 'PENDING', -- PENDING, CONFIRMED, CHECKED_IN, CHECKED_OUT, CANCELLED
  TotalAmount  DECIMAL(12,2) DEFAULT 0,
  CreatedAt    TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  FOREIGN KEY (GuestID) REFERENCES Guest(GuestID),
  FOREIGN KEY (RoomID) REFERENCES Room(RoomID),
  FOREIGN KEY (StaffID) REFERENCES Staff(StaffID)
);

-- Payments
CREATE TABLE Payment (
  PaymentID    BIGINT AUTO_INCREMENT PRIMARY KEY,
  ResvID       BIGINT NOT NULL,
  Amount       DECIMAL(12,2) NOT NULL,
  Method       VARCHAR(50), -- card, paypal, cash, etc.
  Status       VARCHAR(30) NOT NULL, -- PENDING, COMPLETED, FAILED, REFUNDED
  PaidAt       TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  TransactionRef VARCHAR(200),
  FOREIGN KEY (ResvID) REFERENCES Reservation(ResvID)
);

-- Indexes for performance
CREATE INDEX idx_resv_guest ON Reservation(GuestID);
CREATE INDEX idx_resv_status ON Reservation(Status);
CREATE INDEX idx_room_status ON Room(Status);
