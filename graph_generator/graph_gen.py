import subprocess
import re

import networkx as nx

from argparse import ArgumentParser
import matplotlib.pyplot as plt

from graph_toRDF import main as parse_graph

parser = ArgumentParser()

parser.add_argument('-n', action='store', default=10, metavar='', help='Number of nodes in your graph')
parser.add_argument('-c', action='store', default=5, metavar='', help='Number of cycles in cycles')
parser.add_argument('-k', action='store', default=5, metavar='', help='Size of the clique')
parser.add_argument('-cl', action='store', default=9, metavar='', help='Minimum class number')
parser.add_argument('-p', action='store', default=5, metavar='', help='Number of adults (num of childen is n - p)')
parser.add_argument('-d', action='store', default=4, metavar='', help='Average degree of nodes in the graph')
parser.add_argument('-ans', action='store', default=1, metavar='', help='How many graphs to generate?')
parser.add_argument('-show', action='store_true', default=False, help='Should the generated graph be visualized?')
parser.add_argument('-upload', action='store_true', default=False, help='Should the generated graph be uploaded to graphDB?')

args = parser.parse_args()

asp_out = str(subprocess.check_output(f'python -m clingo kggen.lp --const cl={args.cl} --const c={args.c} --const k={args.k} --const n={args.n} --const p={args.p} --const d={args.d} {args.ans}', shell=True))

if 'UNSATISFIABLE' in asp_out:
    print('UNSATISFIABLE')
    exit()
elif 'UNKNOWN' in asp_out:
    exit()

edges = re.findall(r'edge\(\w+,\w+,\w+\)', asp_out)
classes = re.findall(r'hasClass\(\w+,\w+\)', asp_out)

if args.show:
    G = nx.Graph()
    for edge in edges:
        f = edge.split(',')[0].split('(')[-1]
        s = edge.split(',')[1]
        G.add_edge(f, s)
    nx.draw_networkx(G)
    plt.show()

with open('./generated_graph.txt', 'w') as fp:
    edges.extend(classes)
    fp.write('\n'.join(edges))

if args.upload:
    parse_graph()
