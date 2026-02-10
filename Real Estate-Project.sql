-- CREATING DATABASE AND TABLES

create table newworld_realestate_table (
		CustomerID varchar(20),
        FullName varchar (100),
        Phone varchar (10),
        Email varchar (50),
        Gender char (6),
        DateRegistered varchar(10),
        AgentID varchar (15),
        AgentName char (100),
        AgencyName varchar (150),
        AgentPhone varchar (15),
        AgentEmail varchar (50),
        OfficeLocation varchar (150),
        PropertyID varchar (20),
        PropertyTitle varchar (50),
        PropertyType char (25),
        Category char (25),
        Price float,
        Size int,
        City char (20),
        State char (25),
        LatitudeCordinate varchar (20),
        LongitudeCordinate varchar (20),
        ListedDate varchar(10),
        Status char (20),
        TransactionID varchar (10),
        TransactionDate varchar(10),
        AmountPaid float,
        PaymentMode char (20),
        Bedrooms int
        );
        
        select*
        from newworld_realestate_table;
        
        -- NOTE The data were imported
        
        
        -- create customers table
        create table customers (
			CustomerID varchar(20) primary key not null ,
            FullName varchar(100),
            Phone varchar(10),
            Email varchar(50) unique,
            Gender char(6),
            DateRegistered varchar(10)
            
            );
            -- populate the table from main table
            
            INSERT INTO Customers( CustomerID, FullName, Phone, Email, Gender, DateRegistered)
            select  CustomerID, FullName, Phone, Email, Gender, DateRegistered
            from newworld_realestate_table as nwr;
            
            select* from customers;
            
            -- create Agents table
	create table agents (
		AgentID varchar (15) primary key not null,
        AgentName char (100),
        AgencyName varchar (150),
        AgentPhone varchar (15),
        AgentEmail varchar (50) unique,
        OfficeLocation varchar (150)
        
        );
        
        -- populate agents table
        INSERT INTO agents (AgentID ,AgentName, AgencyName, AgentPhone, AgentEmail, OfficeLocation)
        select AgentID ,AgentName, AgencyName, AgentPhone, AgentEmail, OfficeLocation
        from newworld_realestate_table;
        
        select* from agents;
        
        -- create properties table
        
        create table properties(
			PropertyID varchar (20) primary key not null,
			PropertyTitle varchar (50),
			PropertyType char (25),
			Category char (25),
			Price float,
			Size int,
			City char (20),
			State char (25),
			LatitudeCordinate varchar (20),
			LongitudeCordinate varchar (20),
			ListedDate varchar(10),
			Status char (20)
            
            );
            
            
            truncate table properties;
            
            INSERT INTO properties (PropertyID , PropertyTitle, PropertyType, Category,
					Price, Size,City ,State,LatitudeCordinate, LongitudeCordinate , ListedDate,Status, Bedrooms)
			select PropertyID , PropertyTitle, PropertyType, Category,Price, Size,City ,State,
					LatitudeCordinate, LongitudeCordinate , ListedDate, Status, Bedrooms
			from newworld_realestate_table as nwr;
            
            select * from properties;
            
            -- create Transaction table
            
            create table transactions (
				TransactionID varchar (10) primary key not null,
				TransactionDate varchar(10),
				AmountPaid float,
				PaymentMode char (20),
                CustomerID varchar(20),
                AgentID varchar(20),
                PropertyID varchar (20),
                
                
                Foreign key (CustomerID) references customers (CustomerID),
                Foreign key (AgentID) references agents (AgentID),
                Foreign key (PropertyID) references properties (PropertyID)
                
                );
                
                
                
                
                ALTER table properties
                ADD column Bedrooms int;
                
                select Bedrooms
                from properties;
                
                Alter table properties
                ADD column Bedrooms int;
			
		
        INSERT INTO transactions (TransactionID, TransactionDate, AmountPaid, PaymentMode,
                CustomerID , AgentID , PropertyID)
		select TransactionID, TransactionDate, AmountPaid, PaymentMode,
                CustomerID , AgentID , PropertyID
               # Foreign key (CustomerID) references customers (CustomerID),
                #Foreign key (AgentID) references agents (AgentID),
                #Foreign key (PropertyID) references properties (PropertyID)
		from newworld_realestate_table as nwr;
        
        select *
        from transactions;
        
        
        -- SOME SQL QUERIES
        SELECT * from properties;
        
        
	 
        select a.AgentName, p.PropertyTitle, p.Category
        from agents as a
        join transactions as t on a.AgentID = t.AgentID
        join properties as p on t.PropertyID = p.PropertyID
        where Category = 'sale'
        order by PropertyTitle;
        
        -- counts of transactions
        select a.AgentName, a.AgencyName, count(TransactionID) as agt_trans
        from transactions as t
        join agents as a on t.AgentID =a.AgentID
        group by AgentName, AgencyName
        order by count(TransactionID) desc;
        
        -- Total Amount Paid by each customer
        
        select c.CustomerID, c.FullName,sum(AmountPaid) as Total_Amt
        from transactions as t
        join customers as c ON t.CustomerID = c.CustomerID
        group by c.CustomerID
        order by sum(AmountPaid) desc;
        
        -- Most active cities or state
        
        select *
        from properties;
        
        select City, State, PropertyType, count(Status) as active_city
        from properties
        where status = 'sold'
        group by City, State,PropertyType
        order by count(Status) desc;
        
        -- highest Average property price
        select State , Category, avg(Price) as avg_price,
				rank() over(order by avg(Price) desc) as highest_avg_price_st
        from properties
        group by State, Category;
        
        -- To return highest avg in the category
        
        with Avg_tab as(
				select State, Category, avg(Price) as avg_price
                from properties
                group by State, Category)
                
                select State, Category,
					avg(avg_Price)over( partition by  Category) as Avg_rank
                from Avg_tab;
        
        
        
        
        
	
        
        
                