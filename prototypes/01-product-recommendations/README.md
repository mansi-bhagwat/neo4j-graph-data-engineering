# 01 - Product Recommendations (Retail Graph Prototype)

A lightweight Neo4j graph prototype modeling an IKEA-inspired retail catalog to practice graph data modeling, multi-hop Cypher traversals, and collaborative filtering queries.

## Graph Schema & Stats
* **Graph Size:** 29 nodes, 56 relationships, 130 properties
* **Node Labels:** `Customer`, `Product`, `Category`, `Material`, `Country` (or `SupplierCountry`)
* **Core Entities:**
  * **Customers:** Amy, Ron, Sunny, Mary
  * **Categories & Products:** 
    * *Furniture:* Chairs, Beds, Bedframes, Sofa, Sleeper Sofa
    * *Linen:* Bedsheet, Pillowcover, Comforter
  * **Attributes:** Materials (*Wood, Plastic, Oak, Cotton, Polyester*) and Supplier Countries (*Sweden, Germany, Italy, Poland, China*)

## Key Relationships Tested
* `(:Customer)-[:PURCHASED]->(:Product)` — Collaborative filtering ("Customers who bought X also bought Y")
* `(:Product)-[:BELONGS_TO]->(:Category)` — Cross-category product discovery
* `(:Product)-[:MADE_OF]->(:Material)` — Attribute-based similarity recommendations
* `(:Product)-[:SUPPLIED_FROM]->(:Country)` — Supply-chain origin filtering

## Sample Queries Explored
* **Co-Purchase Recommendations:** Finding products bought by other customers who share purchase history with a target user (e.g., Amy).
* **Attribute Similarity:** Recommending alternative products sharing the same material (e.g., *Oak* or *Cotton*) or supplier country.
* **Cross-Category Bundling:** Identifying customers who bought from *Furniture* (e.g., *Bedframes*) to recommend complementary *Linen* items (e.g., *Bedsheet*, *Comforter*).

## Prototype Takeaways
* **What Worked:** Validated multi-hop path traversals (`Customer -> Product <- Customer -> Product`) and attribute-based filtering on a small, human-readable graph.
* **Next Step / Limitation:** Moving from manual Cypher seed scripts (`CREATE`) to an automated Python ETL pipeline using `MERGE`, uniqueness constraints, and indexes on a larger dataset.

## Data model (Graph view)

<img width="980" height="618" alt="image" src="https://github.com/user-attachments/assets/63eb74ef-8a53-4bb7-967e-f5cb712bc60d" />

## View all nodes and relationships in Query Panel
<img width="935" height="392" alt="image" src="https://github.com/user-attachments/assets/5c9186de-d1f7-46c1-a865-8b525bd2fec9" />


