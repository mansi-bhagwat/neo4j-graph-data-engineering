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
MATCH (c:Customer)-[:VIEWED]->(p:Product)
WHERE NOT (c)-[:PURCHASED]->(p)
RETURN c.name, p.name

// 4. Find items are on your customers' wishlists (products saved for later)
match (c:Customer)-[:SAVED]->(p:Product)
return c.name, p.name, p.price
order by p.price desc

// 5. Which customers have interacted with the most products—either by viewing, purchasing, or saving them.
// show your most engaged customers.
match (c:Customer)-[r:VIEWED|PURCHASED|SAVED]->(p:Product)
RETURN c.name, count(p) as productsInteracted
order by productsInteracted desc

// 6. See most engaged customer Amy's interactions with all products as a graph
MATCH p = (c:Customer)-[r:VIEWED|PURCHASED|SAVED]->(prod:Product)
WHERE c.name = "Amy"
RETURN p

// 7.  See most engaged customer Amy's interactions with all products as a table
match (c:Customer)-[r:VIEWED|PURCHASED|SAVED]->(p:Product)
where c.name = "Amy"
return c.name, type(r) as interactionType, p.name

// 8.1 See which products are in each order
// 8 records returned in table, graph is same
MATCH p = (prod1:Product)<-[:CONTAINS]-(o:Order)
RETURN p

// 8.2 See which products were bought together as part of same order.
// 4 records returned in table, graph is same
MATCH p = (prod1:Product)<-[:CONTAINS]-(o:Order)-[:CONTAINS]->(prod2:Product)
WHERE prod1.id < prod2.id
RETURN p

// 9. See which products customers love most.
MATCH (p:Product)<-[:ABOUT]-(r:Review)
RETURN p.name, avg(toFloat(r.stars)) AS averageRating, count(r) AS reviewCount
ORDER BY averageRating DESC

// 10.1 Identify loyal customers or supplier-based marketing opportunities.
MATCH (c:Customer)-[:PURCHASED]->(p:Product)-[:SUPPLIED_BY]->(s:Supplier)
RETURN c.name, s.country, count(p) AS productsBoughtFromSupplier
ORDER BY productsBoughtFromSupplier DESC

// 10.2 Visualize in graph, which suppliers are serving which customers through their purchases
// to see 10.1 as graph, return the paths connecting customers to suppliers through products
MATCH p = (c:Customer)-[:PURCHASED]->(prod:Product)-[:SUPPLIED_BY]->(s:Supplier)
RETURN p

// Which supplier countries are providing the most products to your catalog?
MATCH (p:Product)-[:SUPPLIED_BY]->(s:Supplier)
RETURN s.country, count(p) AS productsSupplied
ORDER BY productsSupplied DESC

// NOTE: Cypher keywords like MATCH, RETURN, and ORDER BY are not case-sensitive—you can write them in lowercase, uppercase, or mixed case. 
// So match, Match, or MATCH all work the same. However, node labels, relationship types, and property names ARE case-sensitive. 
// So :Product is different from :product, and p.name is different from p.NAME

// Which products are in the same category, so you could suggest them together?
// This shows pairs of products in the same category—for example, two furniture items or two linen items that could be bundled or recommended together.
// find two different products in the same category and show them as a recommendation pair.
/* example  you'd see-
MARKUS Chair + Furniture + MALM Bed Frame
MARKUS Chair + Furniture + TIDAFORS Sofa
ULLVIDE Bedsheet + Linen + DVALA Pillowcover
*/

// SQL equivalent
/*
SELECT p1.name AS product1, c.name AS category, p2.name AS product2
FROM Product p1
JOIN Category c ON p1.category_id = c.id
JOIN Product p2 ON p2.category_id = c.id
WHERE p1.id < p2.id
*/

// cypher equivalent
// WHERE prod1.id < prod2.id prevents duplicate pairs. Without it, you'd get the same recommendation twice—once as "Chair + Bed" and again as "Bed + Chair". 
// The < comparison ensures each pair appears only once.
// prod1 = Chair (PROD001), prod2 = Bed (PROD002) → PROD001 < PROD002? Yes! → returns "Chair + Bed"
// prod1 = Bed (PROD002), prod2 = Chair (PROD001) → PROD002 < PROD001? No! → skipped
MATCH p = (prod1:Product)-[:IN_CATEGORY]->(cat:Category)<-[:IN_CATEGORY]-(prod2:Product)
WHERE prod1.id < prod2.id
RETURN p
LIMIT 20
