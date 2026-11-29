// Create Suppliers
CREATE (s1:Supplier {id: "SUP001", name: "IKEA Sweden AB", country: "Sweden"})
CREATE (s2:Supplier {id: "SUP002", name: "Möbel Deutschland", country: "Germany"})
CREATE (s3:Supplier {id: "SUP003", name: "Nordic Fabrics Italy", country: "Italy"})
CREATE (s4:Supplier {id: "SUP004", name: "Textile Poland Ltd", country: "Poland"})
CREATE (s5:Supplier {id: "SUP005", name: "HomeGoods China", country: "China"})

// Create Categories
CREATE (cat1:Category {id: "CAT001", name: "Furniture"})
CREATE (cat2:Category {id: "CAT002", name: "Linen"})

// Create Products - Furniture
CREATE (p1:Product {id: "PROD001", name: "MARKUS Chair", description: "Comfortable oak wood chair", price: 79.99})
CREATE (p2:Product {id: "PROD002", name: "MALM Bed Frame", description: "Wooden bed frame with storage", price: 199.99})
CREATE (p3:Product {id: "PROD003", name: "TIDAFORS Sofa", description: "Three-seater plastic frame sofa", price: 349.99})
CREATE (p4:Product {id: "PROD004", name: "HAUGA Sleeper Sofa", description: "Wood and fabric sleeper sofa", price: 499.99})
CREATE (p5:Product {id: "PROD005", name: "BILLY Bookcase", description: "White wooden shelving unit", price: 59.99})

// Create Products - Linen
CREATE (p6:Product {id: "PROD006", name: "ULLVIDE Bedsheet", description: "100% cotton white bedsheet", price: 29.99})
CREATE (p7:Product {id: "PROD007", name: "DVALA Pillowcover", description: "Polyester pillowcover set", price: 19.99})
CREATE (p8:Product {id: "PROD008", name: "TÅRNBY Comforter", description: "Cotton-polyester blend comforter", price: 89.99})
CREATE (p9:Product {id: "PROD009", name: "ÄNGSLILJA Bedsheet", description: "Organic cotton premium bedsheet", price: 49.99})

// Create Customers
CREATE (c1:Customer {id: "CUST001", name: "Amy", email: "amy@email.com", joinedAt: date("2023-01-15")})
CREATE (c2:Customer {id: "CUST002", name: "Ron", email: "ron@email.com", joinedAt: date("2023-03-22")})
CREATE (c3:Customer {id: "CUST003", name: "Sunny", email: "sunny@email.com", joinedAt: date("2023-05-10")})
CREATE (c4:Customer {id: "CUST004", name: "Mary", email: "mary@email.com", joinedAt: date("2023-02-28")})

// Create Orders
CREATE (o1:Order {id: 1001, orderDate: date("2024-01-10"), orderlocation: "New York"})
CREATE (o2:Order {id: 1002, orderDate: date("2024-01-15"), orderlocation: "Los Angeles"})
CREATE (o3:Order {id: 1003, orderDate: date("2024-01-20"), orderlocation: "Chicago"})
CREATE (o4:Order {id: 1004, orderDate: date("2024-01-25"), orderlocation: "Boston"})

// Create Reviews
CREATE (r1:Review {id: 1, stars: "5", text: "Excellent chair, very comfortable!"})
CREATE (r2:Review {id: 2, stars: "4", text: "Good bed frame, solid construction"})
CREATE (r3:Review {id: 3, stars: "5", text: "Love this sofa, perfect for my living room"})
CREATE (r4:Review {id: 4, stars: "4", text: "Great bedsheet, soft and durable"})
CREATE (r5:Review {id: 5, stars: "3", text: "Acceptable pillowcover, could be softer"})

// Link Products to Categories
CREATE (p1)-[:IN_CATEGORY]->(cat1)
CREATE (p2)-[:IN_CATEGORY]->(cat1)
CREATE (p3)-[:IN_CATEGORY]->(cat1)
CREATE (p4)-[:IN_CATEGORY]->(cat1)
CREATE (p5)-[:IN_CATEGORY]->(cat1)
CREATE (p6)-[:IN_CATEGORY]->(cat2)
CREATE (p7)-[:IN_CATEGORY]->(cat2)
CREATE (p8)-[:IN_CATEGORY]->(cat2)
CREATE (p9)-[:IN_CATEGORY]->(cat2)

// Link Products to Suppliers
CREATE (p1)-[:SUPPLIED_BY]->(s1)
CREATE (p2)-[:SUPPLIED_BY]->(s2)
CREATE (p3)-[:SUPPLIED_BY]->(s3)
CREATE (p4)-[:SUPPLIED_BY]->(s1)
CREATE (p5)-[:SUPPLIED_BY]->(s2)
CREATE (p6)-[:SUPPLIED_BY]->(s3)
CREATE (p7)-[:SUPPLIED_BY]->(s4)
CREATE (p8)-[:SUPPLIED_BY]->(s5)
CREATE (p9)-[:SUPPLIED_BY]->(s1)
// Link Customers to Orders
CREATE (c1)-[:PLACED]->(o1)
CREATE (c2)-[:PLACED]->(o2)
CREATE (c3)-[:PLACED]->(o3)
CREATE (c4)-[:PLACED]->(o4)

// Link Orders to Products
CREATE (o1)-[:CONTAINS]->(p1)
CREATE (o1)-[:CONTAINS]->(p6)
CREATE (o2)-[:CONTAINS]->(p2)
CREATE (o2)-[:CONTAINS]->(p7)
CREATE (o3)-[:CONTAINS]->(p3)
CREATE (o3)-[:CONTAINS]->(p8)
CREATE (o4)-[:CONTAINS]->(p4)
CREATE (o4)-[:CONTAINS]->(p9)

// Link Customers to Products they Viewed
CREATE (c1)-[:VIEWED {viewedAt: datetime("2024-01-08T10:30:00"), durationSeconds: 120}]->(p1)
CREATE (c2)-[:VIEWED {viewedAt: datetime("2024-01-12T14:15:00"), durationSeconds: 180}]->(p2)
CREATE (c3)-[:VIEWED {viewedAt: datetime("2024-01-18T09:45:00"), durationSeconds: 90}]->(p3)
CREATE (c1)-[:VIEWED {viewedAt: datetime("2024-01-09T16:20:00"), durationSeconds: 60}]->(p6)

// Link Customers to Products they Saved
CREATE (c1)-[:SAVED]->(p3)
CREATE (c2)-[:SAVED]->(p6)
CREATE (c3)-[:SAVED]->(p9)
CREATE (c4)-[:SAVED]->(p4)

// Link Customers to Products they Purchased
CREATE (c1)-[:PURCHASED {purchasedAt: datetime("2024-01-10T11:00:00"), quantity: 1, totalAmount: 79.99}]->(p1)
CREATE (c1)-[:PURCHASED {purchasedAt: datetime("2024-01-10T11:00:00"), quantity: 2, totalAmount: 59.98}]->(p6)
CREATE (c2)-[:PURCHASED {purchasedAt: datetime("2024-01-15T13:30:00"), quantity: 1, totalAmount: 199.99}]->(p2)
CREATE (c2)-[:PURCHASED {purchasedAt: datetime("2024-01-15T13:30:00"), quantity: 1, totalAmount: 19.99}]->(p7)
CREATE (c3)-[:PURCHASED {purchasedAt: datetime("2024-01-20T10:15:00"), quantity: 1, totalAmount: 349.99}]->(p3)
CREATE (c3)-[:PURCHASED {purchasedAt: datetime("2024-01-20T10:15:00"), quantity: 1, totalAmount: 89.99}]->(p8)
CREATE (c4)-[:PURCHASED {purchasedAt: datetime("2024-01-25T15:45:00"), quantity: 1, totalAmount: 499.99}]->(p4)
CREATE (c4)-[:PURCHASED {purchasedAt: datetime("2024-01-25T15:45:00"), quantity: 1, totalAmount: 49.99}]->(p9)

// Link Customers to Reviews
CREATE (c1)-[:WROTE]->(r1)
CREATE (c2)-[:WROTE]->(r2)
CREATE (c3)-[:WROTE]->(r3)
CREATE (c1)-[:WROTE]->(r4)
CREATE (c2)-[:WROTE]->(r5)

// Link Reviews to Products
CREATE (r1)-[:ABOUT]->(p1)
CREATE (r2)-[:ABOUT]->(p2)
CREATE (r3)-[:ABOUT]->(p3)
CREATE (r4)-[:ABOUT]->(p6)
CREATE (r5)-[:ABOUT]->(p7)
