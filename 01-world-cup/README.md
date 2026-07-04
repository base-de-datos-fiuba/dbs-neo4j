# World Cup Neo4j

Levanta Neo4j y carga el dataset de mundiales masculinos usando el script de `01-world-cup/init.cypher`.

```bash
cd 01-world-cup
docker compose up
```

Neo4j queda disponible en:

- Browser: http://localhost:7474
- Bolt: `bolt://localhost:7687`
- Usuario: `neo4j`
- Password: `worldcup123`

La carga se ejecuta una sola vez por volumen de datos. Para recrear la base desde cero:

```bash
cd 01-world-cup
docker compose down -v
docker compose up
```