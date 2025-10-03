import json
import random
import requests

from rdflib import Graph, Namespace, RDF, RDFS, OWL, URIRef, Literal

def parseStatement(string: str) -> list[str]:
    return string.split('(')[-1].split(')')[0].split(',')


def pick_name(index: str, names: list[str], name_usage: dict[str,str]) -> None:
    pick = random.choice(names)
    name_usage[index] = pick
    names.remove(pick)


def main():
    EX = Namespace('http://example.org/#/')
    g = Graph()

    g.bind("ex", EX)
    g.bind("rdf", RDF)
    g.bind("rdfs", RDFS)
    g.bind("owl", OWL)

    g.add((EX.Child, RDF.type, OWL.Class))
    g.add((EX.Adult, RDF.type, OWL.Class))
    g.add((EX.GrandParent, RDF.type, OWL.Class))

    g.add((EX.GrandParent, RDFS.subClassOf, EX.Adult))

    used_names = set()
    with open('names.json', 'r', encoding='utf8') as fp:
        names = json.load(fp)
        names['girls'].extend(names['boys'])
        names = names['girls']

    name_num = dict()

    with open('generated_graph.txt', 'r', encoding='utf8') as fp:
        for graph_line in fp.readlines():
            if 'edge' in graph_line:
                source, target, rel_type = parseStatement(graph_line)
                if source not in name_num:
                    pick_name(source, names, name_num)
                
                if target not in name_num:
                    pick_name(target, names, name_num)

                g.add((
                    EX[name_num[source]],
                    EX[rel_type],
                    EX[name_num[target]]
                ))
            else:
                source, class_name = parseStatement(graph_line)
                if source not in name_num:
                    pick_name(source, names, name_num)
                g.add((
                    EX[name_num[source]],
                    RDF.type,
                    EX[class_name]
                ))

    g.serialize(destination="inner.ttl", format="turtle")

    graphdb_url = "http://localhost:7200"
    repository = "CQ_test"
    rdf_file_path = "your_graph.rdf"
    rdf_format = "text/turtle"

    # Load RDF data
    with open("inner.ttl", "rb") as f:
        data = f.read()

    # Send to GraphDB via REST API
    url = f"{graphdb_url}/repositories/{repository}/statements"


    clear_query = "CLEAR ALL"

    headers = {
        "Content-Type": "application/sparql-update"
    }

    response = requests.post(url, data=clear_query, headers=headers)

    if response.status_code == 204:
        print("Repository cleared successfully.")
    else:
        print(f"Error clearing repository: {response.status_code} - {response.text}")
        exit()

    headers = {
        "Content-Type": rdf_format
    }
    response = requests.post(url, data=data, headers=headers)

    if response.status_code == 204:
        print("RDF data successfully loaded into GraphDB.")
    else:
        print(f"Error: {response.status_code} - {response.text}")


if __name__ == '__main__':
    main()