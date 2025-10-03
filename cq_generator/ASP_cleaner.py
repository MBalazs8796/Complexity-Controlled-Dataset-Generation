import subprocess
import os
import re
from argparse import ArgumentParser

parser = ArgumentParser()


def parse_asp_answs(asp_out):
    asp_answers = asp_out.split('Answer: ')[1:]
    try:
        asp_answers[-1] = asp_answers[-1].split('\\nSATISFIABLE')[0]
    except IndexError:
        print(asp_out)
        raise InterruptedError()

    return [x.split('\\n')[1].strip() for x in asp_answers]


def main():
    # n = 6 and k = 5 also terminates
    parser.add_argument('-k', action='store', default=15 ,metavar='', help='Number of dreivation steps to take')
    parser.add_argument('-n', action='store', default=10 ,metavar='', help='Maximum number of nodes (should be desired TW * k)')
    parser.add_argument('-ans', action='store', default=1 ,metavar='', help='How many graphs to generate?')

    args = parser.parse_args()

    asp_out = str(subprocess.check_output(f'python -m clingo util.lp prods.lp deriv.lp --const k={args.k} --const n={args.n} {args.ans}', shell=True))

    asp_answers = parse_asp_answs(asp_out)

    for i, ans in enumerate(asp_answers):
        print(f'Answer {i+1}')
        useful = list()
        for rule in ans.split():
            if 'connected' in rule or 'occ' in rule or 'replace' in rule or 'shares' in rule:
                useful.append(rule)
        useful.sort()

        occ = [u for u in useful if re.fullmatch(r'occ\(.+,.+\)', u)]
        connected = [u for u in useful if re.fullmatch(r'connected\(.+,.+,.+,.+,.+\)', u)]
        replaced = [u for u in useful if re.fullmatch(r'replace\(.+,.+,.+,.+,.+\)', u)]
        share = [u for u in useful if re.fullmatch(r'shares_node\(.+,.+,.+\)', u)]
        
        for occ in reversed(sorted(occ, key=lambda x: int(x.split(',')[-1][:-1]))):
            print(occ)
            occ_index = occ.split(',')[-1][:-1]
            for connection in connected:
                if connection.split(',')[3] == occ_index:
                    print(connection)
            for repl in replaced:
                if repl.split(',')[3] == occ_index:
                    print(repl)
            print('-'*50)
        print('#'*50)

if __name__ == '__main__':
    main()