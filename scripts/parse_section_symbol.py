import re
import logging

SECTION_START = re.compile(r"^\s*Section\s*\{\s*")
SECTION_NAME = re.compile(r"^\s*Name:\s*([^()\s]+)\s*")
SECTION_SIZE = re.compile(r"^\s*Size:\s*(\S+)\s*")
SECTION_END = re.compile(r"^\s*\}")

SYMBOL_START = re.compile(r"^\s*Symbol\s*\{\s*")
SYMBOL_NAME = re.compile(r"^\s*Name:\s*([^()\s]+)\s*")
SYMBOL_OFFSET = re.compile(r"^\s*Value:\s*(\S+)\s*")
SYMBOL_SIZE = re.compile(r"^\s*Size:\s*(\S+)\s*")
SYMBOL_SEC = re.compile(r"^\s*Section:\s*([^()\s]+)\s*")
SYMBOL_END = re.compile(r"^\s*\}")

TARGET_SECTION = re.compile(r"(\.secsep|\S*rodata\S*)")


def panic(message: str):
    logging.error(message)
    raise RuntimeError(message)


class Symbol:
    def __init__(self, name: str, offset: int, size: int, section: str):
        self.name = name
        self.offset = offset
        self.size = size
        self.section = section

    def __repr__(self):
        return f"Symbol(name={self.name}, offset={self.offset}, size={self.size}, section={self.section})"


class Section:
    def __init__(self, name: str, size: int, symbols=[]):
        self.name = name
        self.size = size
        self.symbols = symbols

    def sort_symbols(self):
        self.symbols.sort(key=lambda x: (x.offset, x.size))

    def fill_size(self):
        if logging.getLogger().isEnabledFor(logging.DEBUG):
            logging.debug(
                f"Printing symbols in section {self.name} (size = {self.size}):"
            )
            for symbol in self.symbols:
                logging.debug(f"  {symbol}")
        for i, symbol in enumerate(self.symbols):
            expected_size = (
                self.symbols[i + 1].offset - symbol.offset
                if i + 1 < len(self.symbols)
                else self.size - symbol.offset
            )
            if symbol.size == 0:
                if expected_size > 0:
                    logging.debug(
                        f"Filling missing size {expected_size} for symbol '{symbol.name}' in section {self.name}."
                    )
                    symbol.size = expected_size
            else:
                if symbol.size > expected_size:
                    panic(
                        f"Symbol '{symbol.name}' in section {self.name} has too large size: expected {expected_size}, got {symbol.size}."
                    )


def parse_sections(rawlines) -> dict:
    sections = {}
    name = None
    size = None
    for line in rawlines:
        if SECTION_START.match(line):
            name = None
            size = None
        elif SECTION_NAME.match(line):
            name = SECTION_NAME.match(line).group(1)
        elif SECTION_SIZE.match(line):
            size = int(SECTION_SIZE.match(line).group(1), 0)
        elif SECTION_END.match(line):
            if name is None:
                continue
            if size is None:
                panic(f"Section {name}: size is missing.")
            sections[name] = Section(name, size, [])
    return sections


def parse_symbols(rawlines) -> dict:
    symbols = []
    name = None
    offset = None
    size = None
    section = None
    for line in rawlines:
        if SYMBOL_START.match(line):
            name = None
            offset = None
            size = None
            section = None
        elif SYMBOL_NAME.match(line):
            name = SYMBOL_NAME.match(line).group(1)
        elif SYMBOL_OFFSET.match(line):
            offset = int(SYMBOL_OFFSET.match(line).group(1), 0)
        elif SYMBOL_SIZE.match(line):
            size = int(SYMBOL_SIZE.match(line).group(1), 0)
        elif SYMBOL_SEC.match(line):
            section = SYMBOL_SEC.match(line).group(1)
        elif SYMBOL_END.match(line):
            if name is None:
                continue
            if offset is None or size is None or section is None:
                panic(f"Symbol {name}: name, offset, size, or section is missing.")
            symbols.append(Symbol(name, offset, size, section))
    return symbols


def output_sexp(output_file: str, symbols: list[Symbol]):
    with open(output_file, "w") as f:
        f.write("(\n")
        for symbol in symbols:
            if symbol.size == 0:
                logging.info(
                    f"Symbol '{symbol.name}' in section '{symbol.section}' has size 0, skipping."
                )
                continue
            taint = "true" if symbol.section.find(".secsep.secret") != -1 else "false"
            f.write(
                f"""  ({symbol.name}
    ((((SingleConst 0) (SingleConst {symbol.size}))
      (RangeConst (((SingleConst 0) (SingleConst {symbol.size}))))
      (SingleTop ({taint})))))\n"""
            )
        f.write(")\n")


def parse(section_file: str, symbol_file: str, output_file: str):
    with open(section_file, "r") as f:
        sections_rawlines = f.readlines()
    with open(symbol_file, "r") as f:
        symbols_rawlines = f.readlines()
    sections = parse_sections(sections_rawlines)
    symbols = parse_symbols(symbols_rawlines)

    for symbol in symbols:
        if symbol.section not in sections:
            continue
        sections[symbol.section].symbols.append(symbol)

    gsymbols = []
    for section in sections.values():
        if TARGET_SECTION.match(section.name):
            section.sort_symbols()
            section.fill_size()
            gsymbols.extend(section.symbols)
    output_sexp(output_file, gsymbols)
