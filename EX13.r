# Load the igraph package
library(igraph)

# 1. Construct a basic undirected graph
g <- graph_from_literal(A-B, A-C, B-C, B-D, C-E, D-E)

# 2. Display the graph summary
cat("Graph structure:\n")
print(g)

# 3. Display the number of vertices and edges
cat("\nNumber of vertices:", vcount(g), "\n")
cat("Number of edges:", ecount(g), "\n")

# 4. Display the degree of each vertex
cat("\nDegree of each vertex:\n")
print(degree(g))

# 5. Visualize the graph
plot(g,
     vertex.color = "skyblue",
     vertex.size = 35,
     vertex.label.color = "black",
     vertex.label.cex = 1.2,
     edge.color = "gray40",
     main = "Basic Undirected Graph")











------
OUTPUT
Graph structure:
IGRAPH 3f9a1c2 UN-- 5 6 --
+ attr: name (v/c)
+ edges from 3f9a1c2 (vertex names):
[1] A--B A--C B--C B--D C--E D--E

Number of vertices: 5
Number of edges: 6

Degree of each vertex:
A B C D E
2 3 3 2 2
