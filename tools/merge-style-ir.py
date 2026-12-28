#!/usr/bin/env python3
"""Merge standalone NSL Style-IR v2 files into one document for NML."""
from __future__ import annotations
import argparse
from pathlib import Path
import sys

SPECIAL = {"C", "D", "T", "R", "L", "Y", "A", "B", "S", "F", "M", "Q"}

def parse(path: Path):
    lines = [line for line in path.read_text(encoding="utf-8").splitlines() if line]
    if not lines or not lines[0].startswith("NSL-STYLE-IR|2|"):
        raise ValueError(f"{path}: esperado cabeçalho NSL-STYLE-IR v2")
    head = lines[0].split("|")
    if len(head) != 4:
        raise ValueError(f"{path}: cabeçalho inválido")
    nodes, props, special = [], [], []
    ended = False
    footer_special_count = None
    for line in lines[1:]:
        fields = line.split("|")
        tag = fields[0]
        if ended:
            raise ValueError(f"{path}: registros após o rodapé")
        if tag == "X":
            if len(fields) != 3 or fields[1] != "END":
                raise ValueError(f"{path}: rodapé inválido")
            try:
                footer_special_count = int(fields[2])
            except ValueError as exc:
                raise ValueError(f"{path}: contagem do rodapé inválida") from exc
            if footer_special_count < 0:
                raise ValueError(f"{path}: contagem do rodapé negativa")
            ended = True
            continue
        if tag == "N":
            if len(fields) != 7:
                raise ValueError(f"{path}: registro N inválido")
            nodes.append(fields)
        elif tag == "P":
            if len(fields) != 8:
                raise ValueError(f"{path}: registro P inválido")
            props.append(fields)
        elif tag in SPECIAL:
            special.append(fields)
        else:
            raise ValueError(f"{path}: tag desconhecida {tag!r}")
    if not ended:
        raise ValueError(f"{path}: rodapé ausente")
    if len(nodes) != int(head[2]) or len(props) != int(head[3]):
        raise ValueError(f"{path}: contagens do cabeçalho não correspondem aos registros")
    if len(special) != footer_special_count:
        raise ValueError(f"{path}: contagem do rodapé não corresponde aos registros especializados")
    return nodes, props, special

def merge(paths):
    out_nodes, out_props, out_special = [], [], []
    global_seen = set()
    next_node = 1
    property_offset = 0
    for path in paths:
        nodes, props, special = parse(path)
        node_map = {}
        for node in nodes:
            old_id = int(node[1])
            if old_id == 0 or old_id in node_map:
                raise ValueError(f"{path}: node_id inválido ou duplicado")
            new_id = next_node
            next_node += 1
            node_map[old_id] = new_id
            node[1] = str(new_id)
            node[5] = str(int(node[5]) + property_offset)
            out_nodes.append("|".join(node))
        for prop in props:
            old_id = int(prop[1])
            if old_id not in node_map:
                raise ValueError(f"{path}: propriedade aponta para nó inexistente")
            prop[1] = str(node_map[old_id])
            out_props.append("|".join(prop))
        for record in special:
            if len(record) < 3:
                raise ValueError(f"{path}: registro especializado incompleto")
            old_id = int(record[1])
            if old_id:
                if old_id not in node_map:
                    raise ValueError(f"{path}: tabela especializada aponta para nó inexistente")
                record[1] = str(node_map[old_id])
                record[2] = str(int(record[2]) + property_offset)
            encoded = "|".join(record)
            if old_id == 0:
                if encoded in global_seen:
                    continue
                global_seen.add(encoded)
            out_special.append(encoded)
        property_offset += len(props)
    result = [f"NSL-STYLE-IR|2|{len(out_nodes)}|{len(out_props)}"]
    result.extend(out_nodes)
    result.extend(out_props)
    result.extend(out_special)
    result.append(f"X|END|{len(out_special)}")
    return "\n".join(result) + "\n"

def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("-o", "--output", required=True, type=Path)
    parser.add_argument("inputs", nargs="+", type=Path)
    args = parser.parse_args()
    try:
        text = merge(args.inputs)
        args.output.parent.mkdir(parents=True, exist_ok=True)
        args.output.write_text(text, encoding="utf-8")
    except (OSError, ValueError) as exc:
        print(f"nsl-ir-merge: {exc}", file=sys.stderr)
        return 1
    return 0

if __name__ == "__main__":
    raise SystemExit(main())
