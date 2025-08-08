namespace  com.sap.learning;

using {
    cuid, //ID
    managed, //createdAt, createdBy, modifiedAt, modifiedBy
    sap.common.CodeList,
    Currency,
    Country
} from '@sap/cds/common'; //ctrl+click for more info

/**
 * 
 * Annotations
 * @mandatory = Marks a field as required.
 * @assert.target = Ensures that the associated target entity exists
 * @assert.range = Defines a valid numeric range
 * 
 */

entity Books : cuid, managed
{
    // key ID          : UUID; //change to cuid
        title       : localized String(225) @mandatory;
        author      : Association to Authors @mandatory @assert.integrity; //Connect to entity Authors
        genre       : Genre @assert.range: true;
        // publCountry : String(3); //changed to Country
        publCountry : Country;
        stock       : NoOfBooks default 0;
        price       : Price;
        isHardCover : Boolean;
}

entity Authors : cuid, managed
{
    // key ID          : UUID; //change to cuid
        name        : String(100) @mandatory;
        dateOfBirth : Date;
        dateOfDeath : Date;
        epoch       : Association to Epochs @assert.integrity; //Connect to entity Epochs
        books       : Association to many Books on books.author = $self; //Connect to entity Books
}

entity Epochs : CodeList
{
    key ID: Integer;
}

/**
 * 
 * Custome-Defined Types
 * 1. Simple Types
 * 2. Structure Types = groupings of fields
 * 3. Enumerations = fixed set of allowed values for a field
 * 
 */

// Simple Type
type NoOfBooks : Integer;

// Structured Type
type Price
{
    amount   : Decimal;
    // currency : String(3); //changed to Currency
    currency : Currency;
}

// Enumerations
type Genre : Integer enum
{
    fiction = 1;
    non_fiction = 2;
}

/**
 * 
 * Compiling Models
 * 
 * Generating DDL Files
 * Syntax: cds compile <models> [<options>]
 * 
 * In the terminal run:
 * "cds compile?" = detailed description
 * "cds compile db/schema.cds --to sql" = to generate an SQL DDL (Data Definition Language)
 * 
 */

 /*
 Output of Termanial after running "cds compile db/schema.cds --to sql"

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

 */


 annotate Books with 
 {
    modifiedAt @odata.etag;
 };
 
 annotate Authors with 
 {
    modifiedAt @odata.etag;
 };
 