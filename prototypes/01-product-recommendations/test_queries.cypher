// Removes all nodes and their relationships -> SQL equivalent-> TRUNCATE every single table in your database. 
// Because we didn't put a :Label after n, MATCH (n) literally grabs every node of every type in the entire database.
MATCH (n)
DETACH DELETE n

// show all the node types currently stored.
CALL db.labels()

// To see data visually
MATCH p = (n)-[r]-(m)
RETURN p
LIMIT 50 // optional if want to see all nodes and relationships

// see just one part of the model— for example, only customer purchases
MATCH p = (c:Customer)-[r:PURCHASED]-(m:Product)
RETURN p

// view all products with their names and prices in a table.
MATCH (p:Product)
RETURN p.id, p.name, p.price
LIMIT 10

// Exploring customer behavior
// 1. Which customers have purchased products, and what did they buy?
MATCH p = (c:Customer)-[r:PURCHASED]->(prod:Product)
RETURN p

// 2. Which products are the most popular — which ones have been purchased by the most customers.
MATCH (c:Customer)-[:PURCHASED]->(p:Product)
RETURN p.name, count(c) AS customerCount
ORDER BY customerCount DESC

// 3. Which products have customers viewed but not yet purchased?

// Which supplier countries are providing the most products to your catalog?
MATCH (p:Product)-[:SUPPLIED_BY]->(s:Supplier)
RETURN s.country, count(p) AS productsSupplied
ORDER BY productsSupplied DESC

// NOTE: Cypher keywords like MATCH, RETURN, and ORDER BY are not case-sensitive—you can write them in lowercase, uppercase, or mixed case. 
// So match, Match, or MATCH all work the same. However, node labels, relationship types, and property names ARE case-sensitive. 
// So :Product is different from :product, and p.name is different from p.NAME
