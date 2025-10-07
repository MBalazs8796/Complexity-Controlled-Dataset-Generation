## Installation

    pipenv install


## Usage

### CQ generator

CQ generation may be started using the cleaning script (still has some issues with output formatting) via:

    python ASP_cleaner.py -k K -ans A -n N

Or by using clingo directly

    python -m clingo util.lp prods.lp deriv7.lp --const k=K --const n=N A

In both cases K is the number of derivation steps, N is the maximum number of nodes and A is the number of answers to be generated.

Note that due to the number of helper terms using clingo directly leads to a lot of noise.

## Output guide

Here the output of ASP_cleaner is explained.
Using clingo directly will ouput additional terms that are used during generation, but are not relevant to understanding the output.

Each derivation step is shown in blocks separated by dashed lines.

The occured derivation step is shown via:

    occ(A, D)

Where A is the label of the step that occured and D is the serial number of the step.

Nodes and edges are represented via:

    connected(T, N, N', D, S)

Where T is a helper variable keeping track of which connections were added during a given step.
u means the connection was added previously and may be replaced, while other values will represent the rule index currently being executed, these may not be replaced.

N and N' are nodes represented by numbers. Note that the value of the numbers serves as the identifier of each node.

D is the given derivation step.

S is the label of the connection or edge.

The edge replaced by the application of the production is denoted via:

    replace(A, N, N', D, S)

Where A is the label of the step that occured and D is the serial number of the step.

N and N' are nodes represented by numbers. Note that the value of the numbers serves as the identifier of each node.

S is the label of the replaced edge.


### KG generator

The graph generation method may be run using the graph_gen.py script with the following parameters:

    -n Number of nodes in the graph
    
    -c Number of cycles in the graph
    
    -kSize of the forced clique (treewidth will be this value minus 1)
    
    -cl Minimum number of classes
    
    -p Number of adults (num of childen is n - p)
    
    -d Average degree of nodes in the graph

    -ans How many graphs to generate?

    -show Should the generated graph be visualized? (requires networkx)

    -upload Should the generated graph be uploaded to graphDB? (requires a running graphDB instance and specifying the target url in the code)
