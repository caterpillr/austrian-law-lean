# Review: GebAG, Tarife der Sachverständigen (§§ 43 bis 49 und 51) (31. 12. 2026)
Gesamturteil: Die Eurobeträge ab 2024 stimmen mit den Anmerkungen des RIS überein. Ein falsches Ergebnis (§ 49 Abs 2 wirkt im Modell auch auf § 51), dazu offene Punkte bei Wertungen, Belegen und Gate; vor dem Merge zu korrigieren.
Pfade relativ zu `AustrianLawLean/`. Klasse 1 = falsches Ergebnis, 2 = Prosa widerspricht Text oder Code, 3 = überzogen oder unvollständig, 4 = Kleines.

1. GebAG/TarifUntersuchung.lean `bemessung`, `tarif_nur_ohne_wissenschaft`, Konstruktor `Bemessung.tarif` · 1 · § 49 Abs 2 sagt „Die §§ 43 bis 48 und der Abs. 1 gelten nicht“. § 51 ist nicht genannt. `Bemessung.tarif` umfasst laut Doc-Kommentar aber auch § 51, und `bemessung … .ja` liefert immer `.freieBemessung`, `.offen` immer `.offen`. Gegenbeispiel: Hausschätzung im Strafverfahren, als wissenschaftlich gewertet, ergibt im Modell freie Bemessung; nach dem Text bleibt § 51. Der Satz `tarif_nur_ohne_wissenschaft` behauptet damit für § 51 das Falsche. Abhilfe: Eingabe, welcher Tarif (§§ 43 bis 48 oder § 51), oder die Funktion ausdrücklich auf §§ 43 bis 48 beschränken.
2. Fragen/SachverstaendigenTarife.lean `frage_nur_befund` · 3 · „Nein, drei Viertel“ ohne Voraussetzung. § 49 Abs 3 gilt nur „in den Fällen der §§ 43 bis 48“, nicht für § 51 und nicht für die freie Bemessung. Die Frage nennt nur „Sachverständigen“. Zudem entfaltet der Satz nur die Definition (`befundViertelcent 5760 = 3 * 5760`), ohne das auszuweisen.
3. GebAG/TarifAerzte.lean `untersuchungsraum` · 3 · RL0000221 (OLG Linz) ist als harte Regel verdrahtet (`Bool`, Ergebnis `some 0`), ohne als Lesart gekennzeichnet zu sein; § 43 Abs 1 Z 2 lit e nennt keine Ausnahme. Kein Satz stellt Wortlaut und Rechtssatz gegenüber (AGENTS.md, „Offene Lesarten nicht im Code entscheiden“, „Rechtssätze auf Fassung, Instanz und Reichweite prüfen“). Den Rechtssatz selbst konnte ich nicht nachlesen (nicht im Zwischenspeicher).
4. GebAG/TarifAerzte.lean `nachZeit`, `leichenoeffnung`; GebAG/TarifTier.lean `leichenoeffnung`; GebAG/TarifKfz.lean `unfall`; GebAG/TarifUntersuchung.lean `chemie`, `gutachtenViertelcent` · 3 · `none` heißt zugleich „offen“, „nicht wählbar“ bzw. „nicht dieser Posten“ und „vor 2024“. Beispiel: `nachZeit … .nein false` und `… .offen false` sind gleich, obwohl der Text im ersten Fall sicher „nicht nach Stunden“ sagt. AGENTS.md verlangt einen eigenen Offen-Ausgang (und für neue Typen mit `offen` wie `Bemessung`, `Aehnlich` die Schnittstelle `Verfeinerbar`/`Monoton`).
5. GebAG/TarifUntersuchung.lean, Abschnitt `## Rechtsprechung` · 2 · „Justiz und VwGH: zu § 47 kein Rechtssatz“. Das Prüfblatt der Sitzung führt für §§ 46 und 47 beim VwGH „nicht abgefragt“. Entweder abfragen oder den Satz auf die Justiz beschränken. Für §§ 44 und 45 ist laut Prüfblatt nichts abgefragt; `TarifAerzte.lean` sagt das nicht.
6. GebAG/TarifUntersuchung.lean:19 ff. (Zitat § 66) · 3 · `tools/zitate.py` findet das Zitat nicht („1 Zitat(e) nicht gefunden“), weil die Fassungszeile keine Dokumentnummer zu § 66 nennt. Der Wortlaut stimmt mit der Gesamtfassung überein. Nummer ergänzen.
7. Gate · 3 · Die neuen Module stehen nicht in `AustrianLawLean.lean` und `site/module.md` (`tools/module_erzeugen.py --pruefen` meldet „fehlt“), und die Dokumentnummern von §§ 43 bis 49 und 51 stehen nicht in `stand/` (`tools/stellen.py` warnt; die Stellen werden deshalb noch nicht geprüft). Vor dem Commit `tools/integrieren.py --eintraege`, `tools/module_erzeugen.py`, danach `tools/stellen.py` erneut.
8. GebAG/TarifKfz.lean, `## Befunde` · 4 · „Die Wertstufen … sind Sprünge … (`wert_monoton`)“: Der Satz beweist nur `≤`. Die Sprünge zeigt nur das `example` darunter.
9. GebAG/TarifTier.lean `schweine_monoton`, `gefluegel_monoton` · 4 · „die Pauschale steigt mit dem Bestand“: bewiesen ist schwache Monotonie (50 und 100 Schweine kosten gleich).
10. GebAG/TarifTier.lean `gefluegelPauschale`; GebAG/TarifUntersuchung.lean `chemie` (Zuschlag je Gift aus der einfachen Gebühr) · 4 · Beide Stellen sind als **Lesart** gekennzeichnet, aber kein Satz zeigt den Unterschied zur anderen Lesart an einem Beispiel.
11. GebAG/TarifAerzte.lean `ab2024_verordnung` · 4 · Der dritte Teil (`11000 * 110 / 100 = 12100`) ist reine Arithmetik und an `nachZeit` nicht gebunden. Als Schlüsselsatz der Modultabelle trägt er wenig.
12. GebAG/TarifUntersuchung.lean `chemie` · 4 · § 47 Abs 1 gilt nur, „soweit sie nicht von anderen Tarifposten erfaßt sind“; weder Eingabe noch unter „Nicht modelliert“. Bei § 66 fehlt das Merkmal „schriftlich“ in der Eingabe `behoerdeAnStrafgericht` (nur der Doc-Kommentar von `bemessung` nennt es).
13. GebAG/TarifKfz.lean `schaden` · 4 · `@key 10002337/p48/t1` ist der Einleitungssatz; die Funktion bildet Z 2 ab. `tools/saetze.py` führt den Text der Z 2 unter `p48/z1`.
14. Fragen/SachverstaendigenTarife.lean (Auto, Anteile, Haus, Blutabnahme) · 4 · „für ein Gericht“: Im Zivilverfahren ohne Verfahrenshilfe gilt der Tarif nach § 34 Abs 2 nicht, wenn auf die Zahlung aus Amtsgeldern verzichtet wird. Die Annahme ‚Tarifverfahren‘ steht in keiner Antwort.
15. GebAG/TarifUntersuchung.lean, `## Rechtsprechung` · 4 · RS0122913: dass meist nur befragt wird, ist laut Rechtssatz Vorbringen des Beschwerdeführers, der Kopf stellt es als Tatsache hin. RL0000089: „die Aufteilung braucht Befund und Gutachten von verschiedenen Sachverständigen“ steht nicht im Rechtssatz (er steht im Gesetz). Von den sechs Treffern zu § 49 fehlen RS0059385 (besonders ausführliche Begründung) und RW0000335 (OLG Wien: nur Befund, drei Viertel) ohne Vermerk.

## Geprüft ohne Fund
| Gegenstand | Wie | Ergebnis |
| --- | --- | --- |
| Alle Beträge ab 2024 in §§ 43 bis 48 und 51, Zuordnung Anm. zu Buchstabe | Skript gegen die Anmerkungen der Gesamtfassung, dazu Sichtvergleich mit den Lean-Tabellen | kein Fehler |
| Beträge 2007 (`grund`), wo die Anmerkungen sie nennen (§§ 44 bis 48, 51) | ebenso | 45 vH, auf 10 Cent gerundet, ergibt den Wert 2024; § 43 nennt keine Werte 2007 |
| § 43 Abs 1a: 121 Euro, 60/61/120/121 Minuten, Ausnahme ASGG | eigene Rechnung vor dem Lesen des Codes | stimmt |
| § 46 Z 2: 49/50/100/101/250/251/1000/1001/2001 Schweine; 99/100/200/201/1000/1001/10000/10001/11001 Geflügel | ebenso | stimmt |
| § 48 Z 3 Wertstufen (730 bis 72 670 Euro, je ein Cent darüber), Z 2 Zuschlag, Z 5 lit d | ebenso | stimmt |
| § 51 Haus 36 340 / 72 670 / 109 010; Grund 5 090 / 7 270 / 10 900; Anteile und Deckel | ebenso | stimmt |
| Stichtag 31. 12. 2023 / 1. 1. 2024 (§ 2 der Verordnung) | ebenso | stimmt |
| Acht Fragen | zuerst selbst beantwortet, dann verglichen | gleiche Antworten; Voraussetzungen siehe Funde 2 und 14 |
| Fixe Beträge und Rechenregeln der §§ 43 bis 49, 51 auf Auslassungen | Text Posten für Posten | keine Auslassung gefunden |
| Wörtliche Gesetzeszitate | `tools/zitate.py` | nur § 66 (Fund 6) |
| Prüfblatt, drei mit „nein“ geführte Zeilen: § 24, § 52, §§ 65/68/69/70 | im Gesetzestext nachgelesen | Einordnung trägt |
| Rechtsprechungsabfrage „GebAG §49“ wiederholt | über `ris_gate.py` | 6 Treffer Justiz wie im Prüfblatt; Zitate aus RS0125844 und RSA0000048 wortgleich |

Nicht geprüft: Rechtssätze zu §§ 43, 46, 48 und 51 (nicht im Zwischenspeicher, weitere Abfragen nicht erlaubt), kein eigener Lean-Build und kein Mutationstest.

## Erledigung

| Fund | Was geschehen ist |
| --- | --- |
| 1 | `bemessung` hat die Eingabe `schaetzung`; § 49 Abs 2 wirkt nur auf die §§ 43 bis 48, `tarif_nur_ohne_wissenschaft` ist darauf beschränkt. |
| 2 | Voraussetzung (§§ 43 bis 48) in der Frage; als Entfaltung der Definition ausgewiesen. |
| 3 | Als Lesart eines Oberlandesgerichts gekennzeichnet, `untersuchungsraum_universitaet` zeigt den Unterschied. |
| 4 | Ergebnistyp `Gebuehr` (`betrag`, `offen`, `nichtErfasst`, `keinPosten`), `Verfeinerbar` für `Gebuehr`, `Bemessung`, `Aehnlich`, `Monoton`-Sätze; Datum und feststehende Ausschlüsse gehen der Wertung vor. |
| 5 | Auf die Justiz beschränkt; „nicht abgefragt“ für VwGH zu § 47 und für §§ 44 und 45. |
| 6 | `NOR12030152` in der Fassungszeile; `tools/zitate.py`: OK. |
| 7 | Mit dem Integrations-Commit (Stand, Importe, Modultabelle). |
| 8 | Befund verweist auf den neuen Satz `wert_sprung`. |
| 9 | „sinkt mit wachsendem Bestand nie“. |
| 10 | `gefluegel_zuschlaege_summiert`, `gift_zuschlag_einfach`. |
| 11 | Reine Arithmetik gestrichen; die 110 € + 10 vH sind an `nachZeit` gebunden (Beispiel). |
| 12 | § 47 Abs 1 Subsidiarität unter „Nicht modelliert“; Eingabe heißt `schriftlichVonBehoerdeAnStrafgericht`. |
| 13 | `@key 10002337/p48/z1`. |
| 14 | Die Fragen nennen das Strafverfahren bzw. Strafgericht. |
| 15 | RS0122913 und RL0000089 auf den Inhalt der Rechtssätze zurückgenommen; RS0059385 und RW0000335 vermerkt. |
