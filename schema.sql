CREATE TABLE Users (
    user_id VARCHAR(10) PRIMARY KEY,
    name VARCHAR(50),
    user_type VARCHAR(20),
    reg_date DATE
);

CREATE TABLE Accounts (
    account_id VARCHAR(10) PRIMARY KEY,
    user_id VARCHAR(10),
    account_type VARCHAR(20),
    balance DECIMAL(15, 2),
    FOREIGN KEY (user_id) REFERENCES Users(user_id)
);

CREATE TABLE Merchants (
    merchant_id VARCHAR(10) PRIMARY KEY,
    category VARCHAR(20)
);

CREATE TABLE Transactions (
    txn_id VARCHAR(10) PRIMARY KEY,
    account_id VARCHAR(10),
    merchant_id VARCHAR(10),
    amount DECIMAL(15, 2),
    txn_time DATETIME,
    status VARCHAR(20),
    FOREIGN KEY (account_id) REFERENCES Accounts(account_id),
    FOREIGN KEY (merchant_id) REFERENCES Merchants(merchant_id)
);
