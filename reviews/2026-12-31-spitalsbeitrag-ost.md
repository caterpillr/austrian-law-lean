# Kostenbeitrag im Spital: Burgenland, Niederösterreich, Wien

Inoffiziell, keine Rechtsauskunft.

## Gelesen (RIS, 31. Dezember 2026)

- Burgenland: § 57 Bgld. KAG 2000 (nicht 2017), § 75 (private Spitäler), LGBl. Nr. 81/2025 (ändert § 57 nicht), Kundmachungen
  LGBl. Nr. 94/2025 (2026: 10,60 €) und Nr. 83/2026 (2027: 11,00 €).
- Niederösterreich: §§ 45a, 45b, 47, 48 NÖ KAG, § 79 Abs 1 lit c, LGBl. Nr. 104/2025 (Art. 26 fügt nur § 87 an).
- Wien: § 46a Wr. KAG, § 62 (private Spitäler), § 51, LGBl. Nr. 30/2025 (kein Treffer zu § 46a), Kostenbeitragsverordnung
  LGBl. Nr. 71/2025 (2026: 13,41 und 9,90 €) und Nr. 52/2026 (2027: 13,89 und 10,25 €).
- § 27a KAKuG: Die Zuschläge 1,45 und 0,73 € stimmen mit den drei Ländern überein.

## Niederösterreich: kein Betrag

Im Landesgesetzblatt wurde keine Kundmachung mit dem Betrag 2026 oder 2027 gefunden (Suche ‚Kostenbeitrag‘ seit 2000 und in
den Titeln der Krankenanstalten-Kundmachungen), in zwei Websuchen und auf gesundheit.gv.at auch keine amtliche Zahl. § 45a
Abs 7 ändert den Betrag mit dem Index und verlangt keine Kundmachung. Die Seite der Beträge sagt das offen, das Modul nimmt
den Betrag als Eingabe. Offen: eine amtliche Quelle außerhalb des Landesgesetzblatts.

## Lesarten

- Gründe, die nur § 27a KAKuG nennt (Kostenbeitrag nach Bundesrecht; in NÖ auch soziale Schutzbedürftigkeit): `offen`.
- Wien: Befreiung nur mit Nachweis oder Bekanntgabe (§ 46a Abs 3); ohne wird gezahlt.
- Wien: Die Einkommensgrenzen des § 46a Abs 2a sind nicht valorisiert. Rezeptgebührenbefreiung ist nicht genannt (Wertung).
- Wien: Der Fondsbeitrag kommt auch zum ermäßigten Beitrag.
- NÖ: Entschädigungsbeitrag in der Sonderklasse `offen` (§ 45b Abs 1 knüpft an Tage mit Kostenbeitrag).
- NÖ: Der 1,45-Euro-Beitrag bei Selbstbehalt oder ambulant `offen` (Abs 1 Satz 2 spricht nur von ‚dieser Regelung‘).
- NÖ: Antragsfrist des § 47 Abs 4 nach § 33 Abs 2 AVG; die Zahlungsfrist zwischen AVG und Art 5 EuFrÜb.
- Private Spitäler ohne Gemeinnützigkeit: Burgenland und Wien `offen`, NÖ kein Beitrag (§ 79 Abs 1 lit c: ‚nur‘).

## Wortvergleich

| Funktion | Stelle | tragende Worte |
|---|---|---|
| `BgldKAG.Kostenbeitrag.Pflicht.pflichtig` | § 57 Abs 1, § 60 Abs 1 | „sozialversicherten“, „allgemeinen Gebührenklasse“, „oder“ |
| `BgldKAG.Kostenbeitrag.Ausnahmen.befreit` | § 57 Abs 2 | „jedenfalls ausgenommen“ |
| `BgldKAG.Kostenbeitrag.verpflegstage` | § 57 Abs 1 Satz 3 | „auch für den Aufnahme- und Entlassungstag“ |
| `BgldKAG.Kostenbeitrag.tageBeiTransferierung` | § 57 Abs 1 Satz 4 | „in welche der Patient transferiert wird“ |
| `WrKAG.Kostenbeitrag.Ausnahmen.befreit` | § 46a Abs 2 und 3 | „nachgewiesen oder … bekanntgegeben“ |
| `WrKAG.Kostenbeitrag.nettoeinkommen` | § 46a Abs 2b | „in Abzug zu bringen“ |
| `NOeKAG.Kostenbeitrag.Pflicht.pflichtig` | § 45a Abs 1 | „keinen Selbstbehalt“, „nicht für ambulante Fälle“ |
| `NOeKAG.Kostenbeitrag.antragBis` | § 45a Abs 5, § 47 Abs 4 | „binnen zwei Wochen nach Zustellung“ |

## Nicht modelliert

Einbringung, Verzugszinsen und Rechtsmittel nach den Paragrafen außerhalb von § 57 Bgld. KAG und § 46a Wr. KAG (Wien
§§ 52 bis 54; Burgenland die Vorschreibung und Einbringung); § 447f Abs 7 ASVG (Eingabe); Valorisierung; in NÖ Verlängerung der
Zahlungsfrist (Ermessen), anonyme Geburt, Vorauszahlung.

## Schreibfehler im Gesetz (keine Seite angelegt)

§ 45a Abs 7 NÖ KAG begrenzt die Summe der Beiträge mit „€ 10 pro Kalenderjahr“; gemeint ist offenbar der Kalendertag (so
§ 46a Abs 4 Wr. KAG). Nicht am Landesgesetzblatt nachgeprüft.

## Übersichtsseiten und Änderungen

- Beträge: Zeilen Burgenland, Wien (zwei), Niederösterreich; Absatz über den Kostenbeitrag angepasst, Prüfsumme in
  `verify/test_uebersicht_betraege.py` nachgezogen.
- Fristen: Niederösterreich, Antrag bei der Bezirksverwaltungsbehörde binnen zwei Wochen.
- Fragen: `Fragen/SpitalBeitragOst.lean`; die Wiener Frage in `Fragen/Patientenrechte.lean` um Ermäßigung und Befreiungen
  ergänzt; im Kopf von `KAKuG/Kostenbeitrag.lean` die überholten Sätze zu 2027 und den anderen Ländern ersetzt.
- Befunde: kein neuer; der Vergleich der vier Länder bleibt auf diese beschränkt.

## Prüfungen und nicht Geprüftes

Geänderte Module mit `--wfail`, `stellen.py --streng` (95/95 Sätze, 0 Warnungen), `hinweise.py`, `kernlogik.py`,
`zitate_gate.py`, `check_sources.sh`, alle Übersichtstests, `test_ris.py`, `test_gesetze.py`, `hash_gate.py`,
`test_rechtsprechung.py`: grün. Mutation: Burgenland 53 von 54, Niederösterreich 75 von 76, Wien 50 von 62 getötet, die
übrigen begründet in den Modulen. Nicht gelaufen: Gate, Vollbau, Linkprüfung der Seite. Rechtsprechung nicht abgefragt.
Kein eigener Review.

## Gate

Volles Gate am 31. Dezember 2026 auf `e0cd5fc6d` (gemeinsam mit Solaranlagen und Erdwärme ab 2027 in allen Ländern (EABG)): alle Spalten 0, auch die Negativkontrollen (gelaufen und grün).
