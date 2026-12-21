#!/usr/bin/env python3
"""Hinweise für Review und Gate: Muster, die ein Review sonst von Hand sucht.

Aufruf (aus dem Repo-Wurzelverzeichnis):

    python3 tools/hinweise.py                         # alle Module unter AustrianLawLean/
    python3 tools/hinweise.py AustrianLawLean/ABGB/X.lean …
    python3 tools/hinweise.py --nur-fehler            # nur die sicheren Kategorien (für das Gate)

Kategorien (Ausgabe `Datei:Zeile: [Kategorie] Text`):

* **Fehler** (Exit-Code 1):
  * `modulverweis` (c): Name in Code-Schrift in einem Kommentar, der wie ein Modul- oder Typname aussieht
    (`PfandErwerbTitel`, `ABGB.Xyz`), es aber unter `AustrianLawLean/` weder als Modul noch als Deklaration gibt
    (`verify/check_links.sh` meldet solche Namen nicht, weil sie nicht die Form eines Deklarationsnamens haben).
  * `rechtssatz` (e): Ein Zitat in »…« steht nicht im gespeicherten Text des Rechtssatzes, dem es zugeordnet ist (die
    letzte RS-Nummer oder ECLI davor in derselben Zeile). Geprüft wird nur, was im Zwischenspeicher liegt
    (`tools/rechtsprechung.py`); nicht Prüfbares wird gezählt, nicht gemeldet.
  * `ungelesen`: Marker `UNGELESEN` (Rechtssatz) oder `ZUORDNEN` (Stelle) aus der Paket-Vorbereitung steht noch in
    einem Modul.
* **Hinweise** (nur Information):
  * `umkehrschluss` (a): Satz oder Zweig legt `false`/`some false`/`.nein` fest, wo Docstring oder Kommentar sagt, dass
    der Text nichts sagt („nach dem Wortlaut nicht“, „schweigt“, „nicht geregelt“ …); ehrlich wäre oft `none`/`.offen`.
  * `tautologie` (b): Parameter mit `let _ :=` verworfen, Sätze `f … true = f … false` über eine solche Funktion,
    Sätze der Form `x = x`.
  * `name` (d): Satzname verneint (`_nicht_`, `kein`, `nie`), Aussage endet aber auf `= true`/`= some true`/`= .ja`.
"""

from __future__ import annotations

import argparse
import functools
import re
import sys
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent))
import rechtsprechung  # noqa: E402
import zitate  # noqa: E402

ROOT = Path(__file__).resolve().parent.parent
LEAN = ROOT / "AustrianLawLean"

FEHLER_KAT = {"modulverweis", "rechtssatz", "ungelesen"}
SCHWEIGEN = re.compile(r"nach dem Wortlaut nicht|sagt (?:der Wortlaut |der Text |das Gesetz )?nichts|schweigt|"
                       r"nicht geregelt|nicht genannt|nennt (?:nur|nicht)|keine Aussage|Umkehrschluss|"
                       r"sonst nicht|regelt nur|ungeregelt", re.I)
KERN = {"Bool", "Nat", "Int", "Rat", "String", "Option", "List", "Array", "Prop", "Type", "Decidable", "DecidableEq",
        "Repr", "Inhabited", "BEq", "Hashable", "Ord", "Fin", "Char", "Unit", "True", "False", "Iff", "And", "Or", "Not",
        "Eq", "Ne", "Exists", "Subtype", "Sum", "Prod", "Sigma", "IO", "Std", "Lean", "Except", "Id", "Float", "UInt8",
        "UInt32", "UInt64", "Nonempty", "Function", "HashMap", "Classical", "Quot", "Setoid", "Thunk", "Task", "Empty",
        "PUnit", "Sort", "LawfulBEq", "ToString", "Max", "Min", "LE", "LT", "Add", "Mul", "Sub", "Div", "Mod", "Neg",
        "Zero", "One", "OfNat", "Coe", "CoeSort", "Functor", "Monad", "Pure", "Bind", "Std.HashMap", "Grundlagen"}


def _kommentare(src: str) -> list[tuple[int, str]]:
    """(Startoffset, Inhalt) aller Kommentare `/- … -/` (auch `/-- -/`, `/-! -/`) und Zeilenkommentare."""
    aus = [(m.start(), m.group(0)) for m in re.finditer(r"/-.*?-/", src, re.S)]
    aus += [(m.start(), m.group(0)) for m in re.finditer(r"--[^\n]*", src)]
    return aus


def _zeile(src: str, pos: int) -> int:
    return src.count("\n", 0, pos) + 1


class Index:
    """Module und Deklarationsnamen unter AustrianLawLean/ (für `modulverweis`)."""

    def __init__(self) -> None:
        self.module: set[str] = set()      # alle Punkt-Suffixe der Modulnamen (ABGB.Vormerkung, Vormerkung)
        self.namen: set[str] = set()       # Deklarationen, Namensräume, Konstruktoren, Felder (letzte Komponente)
        for f in LEAN.rglob("*.lean"):
            teile = f.relative_to(ROOT).with_suffix("").parts
            for i in range(len(teile)):
                self.module.add(".".join(teile[i:]))
            src = f.read_text(encoding="utf-8")
            for m in re.finditer(r"^\s*(?:@\[[^\]]*\]\s*)?(?:(?:private|protected|noncomputable|partial|unsafe)\s+)*"
                                 r"(?:def|theorem|lemma|abbrev|inductive|structure|class|instance|opaque)\s+([^\s(:{\[]+)",
                                 src, re.M):
                for t in m.group(1).split("."):
                    self.namen.add(t)
            for m in re.finditer(r"^\s*namespace\s+(\S+)", src, re.M):
                self.namen |= set(m.group(1).split("."))
            self.namen |= set(re.findall(r"^\s*\|\s*([A-Za-z_][\w']*)", src, re.M))
            self.namen |= set(re.findall(r"^\s+([A-Za-z_][\w']*)\s*:", src, re.M))
        datei = ROOT / "site" / "code-ohne-api.txt"
        self.ausnahmen = {z.split("#")[0].strip() for z in datei.read_text(encoding="utf-8").splitlines()} \
            if datei.exists() else set()

    def bekannt(self, name: str) -> bool:
        if name in self.module or name in self.ausnahmen or name in KERN:
            return True
        teile = name.split(".")
        if name.removeprefix("AustrianLawLean.") in self.module:
            return True
        # Modul.Deklaration oder Typ.Konstruktor
        return teile[-1] in self.namen and (len(teile) == 1 or ".".join(teile[:-1]) in self.module
                                             or teile[-2] in self.namen)


# Namen aus dem RIS (Applikationen, Felder), die in Kommentaren in Code-Schrift stehen dürfen
RIS_NAMEN = {"Justiz", "Vwgh", "Vfgh", "Lvwg", "Bvwg", "Dsk", "Normenliste", "BgblAuth", "LgblAuth", "BgblAlt", "Bundesnormen",
             "Landesnormen", "Judikatur", "Erlaesse", "Gemeinderecht", "Begut", "RegV"}
MODULARTIG = re.compile(r"`((?:AustrianLawLean\.)?[A-Z][A-Za-z0-9]*(?:\.[A-Z][A-Za-z0-9]*)*)`")


MODULKONTEXT_VOR = re.compile(r"(?:Modul|Moduls|Modulen|Module|siehe|steht in|stehen in|stehen im|steht im)\W{0,12}$")
MODULKONTEXT_NACH = re.compile(r"^\W{0,3}(?:desselben Pakets|\(nur im Text|des Pakets)")


@functools.cache
def _verzeichnisse() -> set[str]:
    """Namen der Verzeichnisse unter AustrianLawLean/ (einmal je Lauf, nicht je Datei)."""
    return {p.name for p in LEAN.iterdir() if p.is_dir()}


def modulverweise(src: str, idx: Index) -> tuple[list[tuple[int, str]], list[tuple[int, str]]]:
    """(sichere Fehler, Hinweise): unbekannte Namen in Code-Schrift, die wie Modul- oder Typnamen aussehen. Sicher ist
    ein Treffer, wenn der Name als Modul gemeint ist (`ABGB.Xyz` mit vorhandenem Verzeichnis `ABGB`, oder „Modul“,
    „siehe“, „steht in“ davor, „desselben Pakets“ danach); sonst nur ein Hinweis (Gesetzeskürzel, Feldnamen des RIS …)."""
    sicher, hinweis = [], []
    verzeichnisse = _verzeichnisse()
    for start, k in _kommentare(src):
        for m in MODULARTIG.finditer(k):
            n = m.group(1)
            if re.fullmatch(r"(?:NOR|L[A-Z]{2}|RS|JJR|JJT|JWR|JWT|ECLI|BGBl)\w*", n) or not re.search(r"[a-z]", n):
                continue  # Dokumentnummern, Abkürzungen in Großbuchstaben
            if n in RIS_NAMEN or idx.bekannt(n):
                continue
            teile = n.removeprefix("AustrianLawLean.").split(".")
            als_modul = (len(teile) > 1 and teile[0] in verzeichnisse) or MODULKONTEXT_VOR.search(k[:m.start()]) \
                or MODULKONTEXT_NACH.search(k[m.end():])
            text = f"`{n}` ist weder Modul noch Deklaration unter AustrianLawLean/"
            (sicher if als_modul else hinweis).append((_zeile(src, start + m.start()), text))
    return sicher, hinweis


DEKL = re.compile(r"(?:/--(?P<doc>.*?)-/\s*)?(?:@\[[^\]]*\]\s*)?(?:private\s+)?(?P<art>theorem|lemma|def|abbrev)\s+"
                  r"(?P<name>[^\s(:{\[]+)(?P<sig>.*?):=(?P<rumpf>.*?)(?=\n(?:/--|/-!|theorem|lemma|def|abbrev|@\[|"
                  r"inductive|structure|instance|end|namespace|open|section|example|#)|\Z)", re.S)


def _schluss(sig: str) -> str:
    return re.sub(r"\s+", " ", sig).strip()


def umkehrschluss_tautologie_name(src: str) -> list[tuple[int, str, str]]:
    aus: list[tuple[int, str, str]] = []
    verworfen: dict[str, list[str]] = {}
    for m in DEKL.finditer(src):
        doc, art, name, sig, rumpf = m.group("doc") or "", m.group("art"), m.group("name"), m.group("sig"), m.group("rumpf")
        z = _zeile(src, m.start("art"))
        s = _schluss(sig)
        if art in ("def", "abbrev"):
            lets = re.findall(r"let\s+_\s*:=\s*([A-Za-z_][\w']*)", rumpf)
            if lets:
                verworfen[name.split(".")[-1]] = lets
                aus.append((z, "tautologie", f"`{name}` verwirft {', '.join(lets)} mit `let _ :=`; Sätze über diese "
                                             "Parameter sind wirkungslos (Parameter weglassen oder im Kopf begründen)"))
            for zm in re.finditer(r"=>\s*(false|some false|\.nein|nein)\b[^\n]*?--\s*([^\n]*)", rumpf):
                if SCHWEIGEN.search(zm.group(2)):
                    aus.append((_zeile(src, m.start("rumpf") + zm.start()), "umkehrschluss",
                                f"`{name}`: Zweig `{zm.group(1)}` mit Kommentar „{zm.group(2).strip()[:80]}“ (none/.offen?)"))
            continue
        ziel = s.rsplit(":", 1)[-1] if ":" in s else s
        endet_false = re.search(r"=\s*(false|some false|\.nein|nein|Wertung\.nein)\s*$", ziel)
        endet_true = re.search(r"=\s*(true|some true|\.ja|ja|Wertung\.ja)\s*$", ziel)
        if endet_false and SCHWEIGEN.search(doc):
            treffer = SCHWEIGEN.search(doc).group(0)
            aus.append((z, "umkehrschluss", f"`{name}` legt `{endet_false.group(1)}` fest, der Docstring sagt „{treffer}“; "
                                            "ungeregelter Fall als `none`/`.offen`?"))
        elif endet_false and re.search(r"_nicht_|^nicht_|_nicht$", name) and re.search(r"Annahme|Wortlaut", doc):
            aus.append((z, "umkehrschluss", f"`{name}` legt `{endet_false.group(1)}` fest (Annahme/Wortlaut im Docstring); "
                                            "sagt der Text das ausdrücklich?"))
        kurz = name.split(".")[-1]
        if endet_true and (re.search(r"(?:^|_)(nicht|kein|keine|nie|niemals)(?:_|$)", kurz) and endet_true.group(1) != "true"
                           or re.search(r"_nicht$|^(kein|keine|nicht)_", kurz)):
            aus.append((z, "name", f"`{name}` klingt verneinend, die Aussage endet auf `{endet_true.group(1)}`"))
        # x = x und f … true = f … false
        gl = re.fullmatch(r"(.*\S)\s+=\s+(\S.*)", ziel.strip())
        if gl:
            l, r = gl.group(1).strip(), gl.group(2).strip()
            if l == r:
                aus.append((z, "tautologie", f"`{name}`: beide Seiten gleich ({l[:60]})"))
            else:
                fl, fr = l.split()[0].lstrip("("), r.split()[0].lstrip("(")
                if fl == fr and fl.split(".")[-1] in verworfen and \
                        re.sub(r"\b(true|false)\b", "B", l) == re.sub(r"\b(true|false)\b", "B", r):
                    aus.append((z, "tautologie", f"`{name}` vergleicht `{fl}` mit true/false für einen verworfenen "
                                                 f"Parameter ({', '.join(verworfen[fl.split('.')[-1]])}): gilt per Definition"))
    return aus


# Rechtssatz- und Entscheidungsnummern im RIS: ECLI, RS/RFE/RG/RGZ/RW…-Rechtssatznummern,
# Dokumentnummern (JJR/JJT/JWR/JWT/JFR/JFT…) sowie die 7-stellige RS-Form ohne „RS“ (0xxxxxx).
ID = re.compile(
    r"(ECLI:AT:[A-Z0-9]+:\d{4}:[A-Z0-9.]+|"
    r"\bR[A-Z]{1,3}\d{6,8}\b|"
    r"\b(?:JJR|JJT|JWR|JWT|JFR|JFT)_[A-Z0-9_]+\b|"   # RIS-Dokumentnummern wie in zitate._JUDIKATUR_ID_RE
    r"(?<![\d.,])\b0\d{6}\b)"                    # RS-Nummer ohne Präfix, nicht Ziffern eines Faktors „0,0849998“
)


_ENTSCHEIDUNG: dict[tuple[str, int], tuple[dict, object]] = {}


def _je_entscheidung(art: str, e: dict, berechne) -> object:
    """Pro gespeicherter Entscheidung und Art einmal je Lauf berechnet (die Rechtssätze kommen in vielen Modulen vor). Der Eintrag
    bleibt im Wörterbuch, damit seine `id()` nicht neu vergeben wird."""
    z = _ENTSCHEIDUNG.get((art, id(e)))
    if z is None:
        z = _ENTSCHEIDUNG[(art, id(e))] = (e, berechne(e))
    return z[1]


def _text_norm(e: dict) -> str:
    return _je_entscheidung("norm", e, lambda x: zitate.norm(rechtsprechung.volltext(x)))  # type: ignore[return-value]


def _text_dicht(e: dict) -> str:
    return _je_entscheidung("dicht", e, lambda x: rechtsprechung.volltext(x).replace(" ", "").lower())  # type: ignore[return-value]


def _kette(e: dict) -> set[str]:
    """Kette der Geschäftszahlen (auch „11Os62/92 (11Os63/92)“)."""
    return _je_entscheidung("kette", e, lambda x: {_gz(g) for g in GZ.findall(" ; ".join(x.get("geschaeftszahl", [])))})  # type: ignore[return-value]


def rechtssatz_zitate(src: str) -> tuple[list[tuple[int, str]], int, int]:
    """(Meldungen, geprüft, nicht prüfbar) für Zitate in »…«."""
    idx = rechtsprechung.index()
    aus = []
    geprueft = nicht = 0
    for m in re.finditer(r"»(.+?)«", src, re.S):
        zitat = re.sub(r"(?:^|\s+)(?:--|///|/--|-/)(?=\s|$)\s*", " ", m.group(1))  # Kommentarzeichen nur frei stehend, nicht „2.000,--“
        zitat = re.sub(r"\s*\[sic\]", "", zitat)  # Hinweis auf einen Fehler im Original, kein Wortlaut
        if len(zitat) < 20:
            continue
        zeile_start = src.rfind("\n", 0, m.start()) + 1
        davor = src[zeile_start:m.start()]
        ids = ID.findall(davor)
        if not ids:
            nicht += 1
            continue
        k = ids[-1]
        rs = re.search(r"R[A-Z]{1,3}\d{6,8}", k)
        e = (idx.get(k)
             or (idx.get(rs.group(0)) if rs else None)
             or (idx.get("RS" + k) if re.fullmatch(r"0\d{6}", k) else None))
        if e and k.startswith("ECLI:") and e.get("ecli") and e["ecli"] != k:
            # Die Endung einer ECLI ist nicht immer die Rechtssatznummer (LG Krems: ECLI …:2005:RKR0000015 gehört zum
            # Rechtssatz RKR0000210, die Nummer RKR0000015 zu einem anderen von 1999). Ein Treffer über die Endung mit
            # anderer ECLI ist ein anderes Dokument: nicht prüfbar statt Fehlalarm.
            e = None
        if not e:
            nicht += 1
            continue
        geprueft += 1
        text = _text_norm(e)
        stuecke = [x for x in re.split(r"\[…\]|\[\.\.\.\]|…|\.\.\.|(?<!\w)\w*\[[^\[\]…]{1,30}\]", zitat)
                   if len(x.strip()) > 12]  # `[ist]`: Einfügung des Moduls wie `[…]
        schlecht = [x for x in stuecke if zitate.norm(x).strip(" .,;") not in text]
        if schlecht:
            aus.append((_zeile(src, m.start()), f"Zitat steht nicht im Text von {k}: »{zitat[:100]}«"))
    return aus, geprueft, nicht


# Registerbuchstaben in beliebiger Schreibung (das RIS schreibt „10Obs51/26m“, die Module „10 ObS 51/26m“).
GZ = re.compile(r"\b\d+\s?(?:Ob[AaSs]?|Os|Fsc|Fss|Nc|Nd|Ns|Bkd|Ds|Präs)\s?\d+/\d+[a-z]?\d*")
# Satzende vor einer neuen Entscheidung: Geschäftszahlen danach gehören nicht mehr zur RS-Nummer davor.
SATZENDE = re.compile(r"\.\s+(?=(?:OGH|VwGH|VfGH|EuGH|OLG|LG|BVwG)\b)")
LISTE = re.compile(r"\s*(?:,|;|und|sowie)\s*(?:OGH\s+)?")
RS_NUMMER = re.compile(r"(?<!:)\bRS\d{7}\b")
DATUM_TEXT = re.compile(r"\b(\d{1,2})\.\s?(\d{1,2})\.\s?(\d{4})\b|\b(\d{4})-(\d\d)-(\d\d)\b")


def _gz(s: str) -> str:
    return re.sub(r"[a-z]\d*$", "", re.sub(r"\s+", "", s.split("(")[0])).lower()


def rechtssatz_angaben(src: str) -> tuple[list[tuple[int, str]], list[tuple[int, str]]]:
    """(Fehler, Hinweise): ECLI und Geschäftszahlen hinter einer RS-Nummer gegen den gespeicherten Rechtssatz (Index von
    `tools/rechtsprechung.py`); ein Datum, das zu keiner Geschäftszahl der Kette passt, ist ein Hinweis. Nur, was im
    Zwischenspeicher liegt; Angaben bis zum Zitat („»“, „„“) oder zur nächsten RS-Nummer derselben Zeile."""
    idx = rechtsprechung.index()
    fehler, hinw = [], []
    for zeile_nr, zeile in enumerate(src.split("\n"), 1):
        if "RS" not in zeile:
            continue
        treffer = list(RS_NUMMER.finditer(zeile))   # nicht die RS-Nummer in der ECLI
        for i, m in enumerate(treffer):
            e = idx.get(m.group(0))
            if not e or e.get("dokumenttyp") != "Rechtssatz":
                continue
            ende = treffer[i + 1].start() if i + 1 < len(treffer) else len(zeile)
            seg = zeile[m.end():ende]
            seg = re.split(r"[»„“]", seg)[0]
            seg = SATZENDE.split(seg)[0]
            for ecli in re.findall(r"ECLI:AT:[A-Z0-9]+:\d{4}:(?:RS\d{7})", seg):
                if ecli.endswith(m.group(0)) and e.get("ecli") and ecli != e["ecli"]:
                    fehler.append((zeile_nr, f"{m.group(0)}: {ecli} angegeben, gespeichert ist {e['ecli']}"))
            kette = _kette(e)
            text = _text_dicht(e)
            # „RS1, RS2, 10 ObS 1/20a“: Geschäftszahlen nach einer Liste von RS-Nummern gehören nicht zur letzten
            liste = i > 0 and LISTE.fullmatch(zeile[treffer[i - 1].end():m.start()]) and re.match(r"\s*[,;]", seg)
            for gz in ([] if liste else GZ.findall(seg)):
                if gz.replace(" ", "").lower() in text:   # der Rechtssatz nennt die Entscheidung selbst („8 ObA 250/95 ist vereinzelt geblieben“)
                    continue
                if kette and _gz(gz) not in kette:
                    fehler.append((zeile_nr, f"{m.group(0)}: Geschäftszahl {gz} gehört nicht zur Kette dieses Rechtssatzes "
                                             f"({', '.join(e.get('geschaeftszahl', [])[:6])}{' …' if len(kette) > 6 else ''})"))
            jahre = {int(g.split("/")[-1][:2]) for g in kette if re.match(r"\d{2}", g.split("/")[-1])}
            for d in DATUM_TEXT.finditer(seg):
                jahr = int(d.group(3) or d.group(4))
                if jahre and (jahr % 100) not in jahre and ((jahr - 1) % 100) not in jahre and e.get("datum", "")[:4] != str(jahr):
                    hinw.append((zeile_nr, f"{m.group(0)}: Datum {d.group(0)} passt zu keiner Geschäftszahl der Kette"))
    return fehler, hinw


def pruefen(dateien: list[Path], nur_fehler: bool = False) -> tuple[list[str], list[str], dict]:
    idx = Index()
    fehler: list[str] = []
    hinweise: list[str] = []
    zahl = {"geprueft": 0, "nicht_pruefbar": 0}
    for d in dateien:
        src = d.read_text(encoding="utf-8")
        try:
            rel = d.resolve().relative_to(ROOT).as_posix()
        except ValueError:
            rel = d.as_posix()
        sicher, unsicher = modulverweise(src, idx)
        for z, t in sicher:
            fehler.append(f"{rel}:{z}: [modulverweis] {t}")
        if not nur_fehler:
            for z, t in unsicher:
                hinweise.append(f"{rel}:{z}: [name-unbekannt] {t} (Modul gemeint?)")
        for m in re.finditer(r"UNGELESEN|ZUORDNEN", src):
            was = "Rechtssatz noch nicht eingeordnet" if m.group(0) == "UNGELESEN" else "Stelle noch nicht zugeordnet"
            fehler.append(f"{rel}:{_zeile(src, m.start())}: [ungelesen] {was} (Marker {m.group(0)})")
        r, g, n = rechtssatz_zitate(src)
        zahl["geprueft"] += g
        zahl["nicht_pruefbar"] += n
        for z, t in r:
            fehler.append(f"{rel}:{z}: [rechtssatz] {t}")
        f_, h_ = rechtssatz_angaben(src)
        fehler += [f"{rel}:{z}: [rechtssatz-angaben] {t}" for z, t in f_]
        if not nur_fehler:
            hinweise += [f"{rel}:{z}: [rechtssatz-datum] {t}" for z, t in h_]
        if not nur_fehler:
            for z, kat, t in umkehrschluss_tautologie_name(src):
                hinweise.append(f"{rel}:{z}: [{kat}] {t}")
    return fehler, hinweise, zahl


def main(argv: list[str]) -> int:
    ap = argparse.ArgumentParser(description=__doc__.split("\n")[0])
    ap.add_argument("dateien", nargs="*")
    ap.add_argument("--nur-fehler", action="store_true", help="nur die sicheren Kategorien (Gate)")
    a = ap.parse_args(argv)
    dateien = [Path(x) for x in a.dateien] or sorted(LEAN.rglob("*.lean"))
    fehler, hinweise, zahl = pruefen(dateien, a.nur_fehler)
    for f in fehler:
        print(f)
    for h in hinweise:
        print(h)
    print(f"hinweise: {len(fehler)} Fehler, {len(hinweise)} Hinweise; Rechtssatz-Zitate {zahl['geprueft']} geprüft, "
          f"{zahl['nicht_pruefbar']} nicht prüfbar (kein Text im Zwischenspeicher oder keine Rechtssatz-/Entscheidungsnummer davor)")
    return 1 if fehler else 0


if __name__ == "__main__":
    sys.exit(main(sys.argv[1:]))
