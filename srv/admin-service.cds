using com.sap.learning as db from '../db/schema';

/**
 * Serves administrators managing everything
 */

service AdminService @(path: '/admin')
{
    entity Books as projection on db.Books;
    entity Authors as projection on db.Authors;
}

/**
 * 
 * Service Models = Views in MS SQL
 * 
 * In the terminal run
 * "cds compile srv/admin-service.cds --to sql" =  to generate SQL DDL (Data Definition Language)
 * 
 */

 /*
 Output of Termanial after running "cds compile srv/admin-service.cds --to sql"

 CREATE TABLE com_sap_learning_Books (
  ID NVARCHAR(36) NOT NULL,
  title NVARCHAR(225),
  genre INTEGER,
  publCountry NVARCHAR(3),
  stock INTEGER,
  price_amount DECIMAL,
  price_currency NVARCHAR(3),
  isHardCover BOOLEAN,
  PRIMARY KEY(ID)
);

CREATE TABLE com_sap_learning_Authors (
  ID NVARCHAR(36) NOT NULL,
  name NVARCHAR(100),
  dateOfBirth DATE_TEXT,
  dateOfDeath DATE_TEXT,
  PRIMARY KEY(ID)
);

CREATE VIEW AdminService_Books AS SELECT
  Books_0.ID,
  Books_0.title,
  Books_0.genre,
  Books_0.publCountry,
  Books_0.stock,
  Books_0.price_amount,
  Books_0.price_currency,
  Books_0.isHardCover
FROM com_sap_learning_Books AS Books_0;

CREATE VIEW AdminService_Authors AS SELECT
  Authors_0.ID,
  Authors_0.name,
  Authors_0.dateOfBirth,
  Authors_0.dateOfDeath
FROM com_sap_learning_Authors AS Authors_0;

 */