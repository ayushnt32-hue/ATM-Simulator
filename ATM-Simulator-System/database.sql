CREATE DATABASE IF NOT EXISTS bankmanagementsystem;
USE bankmanagementsystem;

CREATE TABLE IF NOT EXISTS signup (
  formno VARCHAR(20),
  name VARCHAR(100),
  fname VARCHAR(100),
  dob VARCHAR(50),
  gender VARCHAR(20),
  email VARCHAR(100),
  marital VARCHAR(20),
  address VARCHAR(255),
  city VARCHAR(100),
  pincode VARCHAR(20),
  state VARCHAR(100)
);

CREATE TABLE IF NOT EXISTS signup2 (
  formno VARCHAR(20),
  religion VARCHAR(50),
  category VARCHAR(50),
  income VARCHAR(50),
  education VARCHAR(50),
  occupation VARCHAR(50),
  pan VARCHAR(30),
  aadhar VARCHAR(30),
  scitizen VARCHAR(10),
  eaccount VARCHAR(10)
);

CREATE TABLE IF NOT EXISTS signup3 (
  formno VARCHAR(20),
  atype VARCHAR(100),
  cardno VARCHAR(30),
  pin VARCHAR(10),
  facility VARCHAR(255)
);

CREATE TABLE IF NOT EXISTS login (
  formno VARCHAR(20),
  cardno VARCHAR(30),
  pin VARCHAR(10)
);

CREATE TABLE IF NOT EXISTS bank (
  pin VARCHAR(10),
  date VARCHAR(100),
  type VARCHAR(50),
  amount VARCHAR(50)
);
