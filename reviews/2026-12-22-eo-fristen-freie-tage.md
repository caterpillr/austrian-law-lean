# Bericht: EO-Fristen mit Ende an einem freien Tag, Teil (a), 22. 12. 2026

Branch `eo-fristen-a`. Bisher war bei fast allen Fristen der EO `offen`, ob ein Ende am Samstag, Sonntag, Feiertag oder Karfreitag rückt. Teil (a) legt den gemeinsamen Baustein an und rechnet die Verfahrensfristen fest. Materielle Fristen (b), Zeitabläufe (c) und die ZPO (d, #1176) folgen in eigenen PRs. Kein Mensch hat die rechtliche Richtigkeit geprüft.

## Baustein `EO.Fristart78`

`ende78` macht aus Art, Kalender und rechnerischem Ende das Fristende.

| Art | Wann | Rechnung |
|---|---|---|
| `verfahren` | Handlung gegenüber dem Gericht im laufenden Verfahren | § 126 Abs 2 ZPO über § 78 Abs 1 EO: fest, auch am Karfreitag |
| `materiell` | Handlung gegenüber anderen, Zahlung an andere als das Gericht, Abholung, streitige Einordnung (so das Meistbot, § 201) | § 903 Satz 3 ABGB mit Art 5 EuFrÜb: fest, nur am Karfreitag offen |
| `zeitablauf` | bloßer Zeitablauf (Sperre, Mindestabstand) | keine Verschiebung (Lesart, Gegenlesart im Kopf) |
| `ungeklaert` | weder Text noch Rechtsprechung entscheiden | offen zwischen keiner Verschiebung und § 126 Abs 2 ZPO |

Sätze: Ohne Karfreitag dazwischen ergeben `verfahren` und `materiell` denselben Tag (`verfahren_wie_materiell`); `zeitablauf` ist immer das rechnerische Ende (`zeitablauf_rechnerisch`); `ungeklaert` reicht genau vom Zeitablauf bis zur Verfahrensfrist (`ungeklaert_zwischen`).

`Saeumnis55a.fristEnde56` und `fristVersaeumt56` haben die Art als Eingabe ohne Voreinstellung. Jeder Aufrufer nennt sie.

## Rechtsprechung

Im Volltext gelesen.

| Entscheidung | Aussage | Trägt |
|---|---|---|
| OGH 3 Ob 37/91 (24. 4. 1991) | Überbot (§ 196 EO), Ende am 1. 1. 1991, angebracht am 2. 1.: rechtzeitig nach § 126 Abs 2 ZPO mit § 78 EO | § 126 Abs 2 ZPO gilt auch für Fristen, die die EO selbst bestimmt |
| OGH 3 Ob 60/84 (13. 6. 1984) | Rekurs gegen die zwangsweise Pfandrechtsbegründung: nach der EO zu berechnen, nicht nach dem GBG; den freien Endtag nennt der OGH dabei mit, der Fall hatte keinen | Berechnung der Frist des § 89 Abs 2 EO |
| LG 6 R 254/08g (23. 9. 2008) | Rekursfrist im Exekutionsverfahren, auch Samstag | bestätigt die Linie (zweite Instanz) |
| OGH 7 Ob 157/07z (26. 9. 2007) | materielle Fristen rücken nach § 903 Satz 3 ABGB und Art 5 EuFrÜb, auch am Samstag | Art `materiell` |
| OGH 3 Ob 179/07f (27. 2. 2008) | §§ 123 bis 129 ZPO gelten nicht für die Frist des § 575 ZPO | Gegenargument, als Spannung im Baustein |

**Annahme:** Den freien Endtag selbst hat der OGH nur für § 196 Abs 1 Satz 1 entschieden, für § 89 Abs 2 nur, dass nach der EO zu rechnen ist. Für die übrigen Verfahrensfristen ist die Verschiebung eine Folgerung aus dem Wortlaut des § 78 Abs 1 EO und diesen Entscheidungen.

**Annahme zum Erlag:** Der Erlag bei Gericht im laufenden Verfahren gilt als Verfahrenshandlung (§§ 44 Abs 2 Z 3, 79 Abs 2, 196 Abs 1 Satz 2, 352b Z 4). Das Meistbot (§ 201 Abs 1, mit §§ 202 und 205) ist der Kaufpreis; § 201 Abs 3 knüpft an dieselbe Zahlung Zinsen, die Einordnung kann streitig sein. Es ist darum materiell gerechnet.

**Suche:** RIS-Volltext der Justiz, etwa 55 Abfragen. Keine Treffer zum freien Endtag bei §§ 54c, 68, 74 Abs 2, 201, 301, 391 Abs 2 und 396. Das heißt nicht, dass es keine Entscheidung gibt; Kommentare sind nicht eingesehen.

## Umgestellte Fristen

| § | Modul |
|---|---|
| 26a Abs 2 | `Vollzugsort25b` |
| 44 Abs 2 Z 2 und 3 | `Aufschiebung42` |
| 45a Abs 1 Satz 3, Abs 2 Satz 3 | `Zahlungsvereinbarung45a` |
| 54b Abs 2 Z 3, 54c, 54d (damit §§ 68, 70, 71a Abs 1, 74a, 249 Abs 3 zweite Lesart) | `Bewilligungsverfahren54b` |
| 56 Abs 3 | `Saeumnis55a` |
| 74 Abs 2 (damit § 288) | `Kosten74`, `Erloes282b` |
| 79 Abs 2, 80c | `Verwalter79` |
| 82c | `Taetigkeit81` |
| 83, 83a | `Rechnungslegung83` |
| 89 Abs 2 | `Pfandrecht88` |
| 101 (damit § 137 Abs 3) | `Bestellung99` |
| 128 Abs 4, 231 Abs 2 | `Einstellung128` |
| 144, 145, 146 | `Schaetzung140` |
| 156 | `Aufschiebung153` |
| 167 Abs 1, 168 Z 10, 169 Z 4 | `Edikt167` |
| 187, 187a | `Zuschlag182` |
| 188 Abs 4 | `Verwaltung188` |
| 196, 197 (damit § 215 Z 1) | `Ueberbot195` |
| 230 | `Verteilungsbeschluss229` |
| 286a Abs 3 | `Erloes282b` |
| 335 Abs 3 | `Freihandverkauf335` |
| 352a, 352b | `Gemeinschaftsversteigerung352a` |

Materiell gerechnet (am Karfreitag offen):

| § | Modul | Grund |
|---|---|---|
| 201 Abs 1, 202 Abs 1 (damit § 205) | `Lasten200` | Zahlung des Kaufpreises, streitig |
| 251a Abs 3 | `Unpfaendbar250` | kein Adressat im Text, Folge ist das Erlöschen des Pfandrechts |

Am freien Endtag und bis zum nächsten Werktag wird aus `offen` ein festes Ergebnis. An allen anderen Tagen ändert sich nichts. Im GBG-Vergleichsfall von `rekursfristEnde89` (30 Tage, § 123 GBG) gilt Art 5 EuFrÜb nach RS0060996.

## Im Review ansehen

* **Gegenüber dem Vorschlag dazugekommen:** §§ 101, 144, 145, 167 Abs 1 und 286a Abs 3 rechnen über `fristVersaeumt56`. Der Vorschlag nannte sie nicht. Es sind Erklärungen oder Äußerungen an das Gericht, also Verfahrensfristen.
* **Bewusst offen geblieben:** § 292j Abs 2 (Quittung an den Verpflichteten, keine Handlung gegenüber dem Gericht; gehört zu (b)) und § 286a Abs 5 (die Frist trifft das Gericht).
* **§ 335:** Die Antragsfrist (Abs 3) ist fest, die Verkaufsfrist des Verwalters (Abs 2) bleibt offen. Der Satz, dass beide gleich rechnen, ist ersetzt: `antragsfrist335_spaetestes_verkaufsende`.
* **§ 89 Abs 2:** Mit einem Antrag auf Beigebung eines Rechtsanwalts bleibt das Ergebnis `offen`; darüber hat 3 Ob 60/84 nicht entschieden.

## Prüfungen

Beim Schreiben kein Gate, kein Vollbau; das Gate steht am Ende.

* `lake build` aller Module unter `EO/` mit `--wfail`: OK (724 Jobs). Außerhalb der EO importieren 12 Module etwas aus `EO/`, sie bauen ebenfalls. Danach ist `main` mit WGG Paket 7 eingemischt; das ändert nichts unter `EO/`.
* `stellen.py --streng` über alle geänderten Module, `hinweise.py`, `zitate.py`, `check_sources.sh --ohne-tests`, `module_erzeugen.py --pruefen`: OK
* Handmutanten: `ende78` 8 von 8 getötet; in jeder umgestellten Definition die Art `verfahren` gegen `ungeklaert`, 48 von 48 getötet (erster Stand, §§ 201 und 251a damals noch `verfahren`).
* Nach dem Review: 58 von 58 Handmutanten getötet. 43 Mal `verfahren` gegen `materiell`, 42 davon durch ein Beispiel mit Ende am Karfreitag; bei § 101 Satz 3 mit offener Beseitigbarkeit ist das Ergebnis in beiden Arten gleich, dort bricht nur ein Beweis. 10 Mal `materiell` gegen `verfahren` und `ungeklaert` (§§ 201, 251a), 5 Mal die Länge der Fristen der §§ 54b, 54d und 288. `mutiere.py` für die fünf geänderten oder neu gebundenen Definitionen: 41 Mutanten, 32 gültig, alle getötet.
* Nach dem Review nur die geänderten Module mit ihren Abhängigkeiten gebaut (`--wfail`), nicht alle EO-Module.
* `mutiere.py -j 1` für die umgestellten Definitionen (24 Module): 257 Mutanten, 180 gültig, 171 getötet, 9 überlebt, 77 ungültig. Die Überlebenden sind im Kopf von `Fristart78` erklärt.
* Link-Prüfung: nicht vollständig gelaufen, sie braucht den Vollbau. Umbenannte Sätze kommen außerhalb älterer Berichte nicht mehr vor.

Der erste Lauf zeigte eine Lücke: Seit das Ende vom Feiertag 8. 12. auf den 9. 12. rückt, unterschieden manche Beispiele 14 nicht mehr von 15 Tagen. Dafür gibt es jetzt Sätze mit einem Ende an einem Werktag (`…_werktag`, `…_grenze`), seit dem Review auch für §§ 54b, 54d und 288. Einen eigenen Satz hat nicht jede Frist: Bei §§ 54c, 89 und 168 Z 10 bindet ein allgemeiner Abgleich mit einer anderen Frist die Länge; bei Fristen in Monaten und Jahren bindet das Feiertagsbeispiel nur die Zahl der Monate oder Jahre. Ein Ende am Karfreitag, das `verfahren` von `materiell` trennt, hat jedes umgestellte Modul.

## Gate

Volles Gate am 22. 12. 2026 auf 69511122 (main bis f04644fd eingemischt): 17 Prüfungen grün, Negativkontrollen übersprungen (kein Prüfcode geändert).

# Teil (b): materielle Fristen

Branch `eo-fristen-b`. Fristen für eine Handlung gegenüber dem Gegner oder einem Dritten, für eine Zahlung oder eine Abholung und einige Fristen mit streitiger Einordnung rechnen jetzt mit der Art `materiell`. Kein Mensch hat die rechtliche Richtigkeit geprüft.

## Umgestellte Fristen

| § | Modul | Handlung |
|---|---|---|
| 7 Abs 2 | `Bewilligung7` | Leistung nach dem Titel; Frist in Tagen, Wochen oder Monaten |
| 27a Abs 4 | `Mitwirkung27a` | Nachholung der Mitwirkung |
| 136 Abs 2 | `Versteigerung133` | Ausübung des Wiederkaufsrechts |
| 151, 152 | `Einstellung148` | Antrag; Präklusivfrist, maßgebend ist das Einlangen (OGH RS0002985) |
| 201 Abs 3 | `Lasten200` | Zahlung, Ende der Zinspflicht |
| 228 | `Dienstbarkeit224` | Einleitung des Rechtfertigungsverfahrens; Frist des Grundbuchsrechts (OGH RS0060996) |
| 235 | `Ausfolgung235` | Erlag des Meistbotsrests, wie § 201 |
| 278 Abs 2 | `Abbruch277b` | Übernehmen und Wegbringen |
| 281, 281a | `Verwertungsversuch280` | Abholung und Zahlung |
| 282b | `Erloes282b` | Überweisung des Erlöses |
| 292j Abs 2 | `Kontenschutz292i` | Quittung an den Verpflichteten |
| 301 Abs 1 und 4 (damit §§ 328 Abs 5, 385 Abs 4) | `Drittschuldnererklaerung300a` | Erklärung und Verständigung des Drittschuldners |
| 303 Abs 2, 304 | `Ueberweisung303` | Zahlung und Zuwarten des Drittschuldners |
| 340 | `Gesellschaftsanteil339` | Übernahme des Anteils gegen Bezahlung |
| 354 | `Handlung353` | Vornahme der geschuldeten Handlung |
| 382f Abs 4 | `Gewaltschutz`, `Gewaltschutzverfahren382f` | Kontakt und erste Beratung bei der Beratungsstelle |
| 434 Abs 2 Z 3 | `Lagerzins434` | Abholung |
| 444 (damit §§ 439, 440, 446) | `Anfechtungsfrist444` | Anfechtungsklage |

## Rechtsprechung

| Entscheidung | Aussage | Trägt |
|---|---|---|
| OGH 7 Ob 718/87 (26. 11. 1987), im Volltext gelesen | Zweijährige Anfechtungsfrist der AnfO, Ende am Sonntag, 17. 11. 1985: Ablauf erst am 18. 11. in analoger Anwendung des § 903 Satz 3 ABGB. Hilfsbegründung: In erster Linie stellt der OGH auf die spätere Eintragung im Grundbuch ab | § 444 als einzige direkte Stelle; sie betrifft die AnfO und nur den Sonntag, Samstag und Feiertag sind eine Folgerung |
| OGH 7 Ob 157/07z (26. 9. 2007) | materielle Fristen des Privatrechts rücken | die übrigen Fristen, als Folgerung |

## Im Review ansehen

* **§ 382f Abs 4, zwei Fristen:** Beauftragt war die Kontaktfrist (Satz 1). Die 14 Tage bis zur ersten Beratung (Satz 2) sind aus demselben Grund mitgeändert. Am Karfreitag wird hier ein festes Ergebnis zu `offen`.
* **§ 444:** Die Auswahl zwischen zwei Lesarten (`Lesart444`) ist entfallen, `innerhalb444` und die Definitionen in `Anfechtungsgruende439` und `Anfechtungsfolgen447` haben einen Parameter weniger. Die Gegenlesart nach dem Wortlaut (Rückrechnung) steht als Spannung im Kopf; `rueckgerechnet444` rechnet sie zum Vergleich.
* **§ 434 Abs 2 Z 3:** Der fünfzehnte Tag steht im Gesetz und rückt nicht. Ist an einem Tag nach dem vierzehnten die verschobene Frist noch nicht abgelaufen und nicht abgeholt, ist der Lagerzins für diesen Tag `offen`, weil er vom späteren Abholtag abhängt.
* **Drittschuldner (§§ 301, 328, 385):** materiell nach der Entscheidung zum Vorschlag; die Gegenlesart (Erklärung an das Gericht) steht als Annahme im Baustein.
* **Offen geblieben:** § 286a Abs 5, § 280 Abs 1, § 281 Abs 3 und die Zeitabläufe (Teil c). § 409 ZPO in `Bewilligung7` folgt mit Teil (d).

## Prüfungen

Beim Schreiben kein Gate, kein Vollbau; `LEAN_NUM_THREADS=2`, Mutation `-j 1`.

* `lake build` aller Module unter `EO/` und der Module außerhalb, die etwas aus `EO/` importieren, mit `--wfail`: OK (778 Jobs). Danach haben sich nur Kopftexte geändert; die betroffenen Module sind nachgebaut.
* `stellen.py --streng` über alle geänderten Module, `hinweise.py`, `check_sources.sh --ohne-tests`, `module_erzeugen.py --pruefen`: OK. `zitate.py` findet zwei Zitate in `Gewaltschutz` nicht; beide stehen unverändert schon in `main`.
* Handmutanten: 90, alle getötet. 54 tauschen die Art: jede der 27 Stellen einmal gegen die Verfahrensfrist und einmal gegen `ungeklaert` (wo das Modul die Regel direkt nennt: gegen keine Verschiebung). Den Tausch gegen die Verfahrensfrist bricht überall ein Beispiel mit Ende am Karfreitag. 36 ändern die Länge der Frist um einen Tag oder Monat.
* `mutiere.py --def` für die umgestellten Definitionen und die geänderten in `Anfechtungsfrist444` (19 Module): 230 Mutanten, 173 gültig, 173 getötet, 57 ungültig. Für `fristEnde228` und `kontaktfristVerschoben` erzeugt das Werkzeug keinen gültigen Mutanten; dort zählen nur die Handmutanten. Dazu `frist439` in `Anfechtungsgruende439`: 3 Mutanten, 2 gültig, beide getötet.
* Nicht eigens mutiert: die Längen in §§ 7 Abs 2, 228 und 354 (Eingaben) und in § 382f Abs 4 Satz 1 in `Gewaltschutz` (`kontaktfristEnde`, unverändert).
* Link-Prüfung: nicht gelaufen, sie braucht den Vollbau.

## Nach dem Review

Neun Befunde (K2 2, K3 1, K4 6), kein falsches Rechtsergebnis. Kein bisheriges Ergebnis hat sich dadurch geändert.

| Befund | Behebung |
|---|---|
| K2-1 | OGH 7 Ob 718/87 ist an den vier genannten Stellen als Hilfsbegründung zur AnfO gekennzeichnet, die nur den Sonntag betrifft. |
| K2-2 | § 282b bleibt `materiell`; Begründung und Gegenlesart stehen im Baustein, die Beschreibung von `Art78.materiell` nennt die streitigen Zahlungen an das Gericht (§§ 201, 235, 282b). |
| K3-1 | `rueckgerechnet444` rechnet die Gegenlesart zu § 439, `rueckgerechnet_anders_444` zeigt den Unterschied (Handlung 8. 12. 2025, Anfechtung 9. 12. 2026: `ja` gegen `nein`). |
| K4-1 | Der Widerspruch zwischen § 7 Abs 2 EO und § 409 ZPO steht als bekannter Stand mit Verweis auf #1176; 7 Ob 157/07z ist als offen gelassene Frage wiedergegeben. |
| K4-2 | § 27a Abs 4 ist als streitig gekennzeichnet, mit Gegenlesart § 126 Abs 2 ZPO. |
| K4-3 | Der Baustein erklärt, warum die acht Wochen des § 304 Satz 3 eine Leistungsfrist sind und kein bloßer Zeitablauf. |
| K4-4 | § 446 (`klageWahrt446`) steht in `CORRECTIONS.md`. |
| K4-5 | § 78 steht in der Fassungsangabe von `Gewaltschutz`; `zitate.py` meldet dort nichts mehr. |
| K4-6 | Das Materialienzitat steht in ‚…‘ und mit [sic]. Den Schreibfehler des Originals gab das Modul schon vorher richtig wieder, still berichtigt war nichts (am Original geprüft). |

Dazu berichtigt: `Gewaltschutz` sagte noch, § 903 ABGB sei nicht geprüft; das war seit der Umstellung überholt.

Prüfungen: Die sechs geänderten Module und ihre direkten Aufrufer (44 Module) bauen mit `--wfail`. `mutiere.py -j 1` für `rueckgerechnet444`: 11 Mutanten, alle gültig und getötet. `stellen.py --streng`, `hinweise.py`, `zitate.py --offline` (für die geänderten Module), `check_sources.sh --ohne-tests` und `module_erzeugen.py --pruefen`: OK. Kein Gate, kein Vollbau, keine Link-Prüfung.

## Gate

Volles Gate am 22. 12. 2026 auf 2d075973 (main bis ddee7386, zusammen mit PR #1252 und der Prüfung Wohnungseigentumsvertrag): alle 18 Prüfungen grün, samt Negativkontrollen.

# Teil (c): Zeitabläufe der EO, § 95 EheG und § 38 EPG

Branch `eo-fristen-c`. Zeiten, bis zu deren Ende niemand handeln muss, rücken an einem freien Tag nicht mehr. Die Jahresfrist für den Aufteilungsantrag nach Scheidung oder Auflösung rückt jetzt. Kein Mensch hat die rechtliche Richtigkeit geprüft.

## Zeitabläufe: Ende am rechnerischen Tag

| § | Wirkung | Modell |
|---|---|---|
| 18 Abs 3 | Fortsetzung nach sechs Monaten Ruhen | `Vollzug16.ruhensfristEnde18` |
| 45a Abs 1 Satz 2 | Fortsetzung nach drei Monaten | `Zahlungsvereinbarung45a.wartefristEnde45a` |
| 71a Abs 2b Z 1, Abs 3 | Löschung aus der Ediktsdatei | `Ediktsdatei71.vergangen71a` |
| 148 Z 2 (damit §§ 243, 282 Abs 1) | Sperre für eine neue Versteigerung | `Einstellung148.sperrEnde148` |
| 158 Abs 2 | Fortsetzung nach einem Jahr | `Aufschiebung153.jahresEnde158` |
| 252e | Sperre nach ergebnislosem Vollzug | `Vollzug252a.sechsMonate252e` |
| 273 Abs 1 | Mindestabstand zum Termin | `Verwertung269.eingehaltenNach273` |
| 336 Abs 3 | Sperre für den Rücktritt des Verkäufers | `Eigentumsvorbehalt336.ende336` |
| 476 Abs 1 | Dauer der Auflage | `Vollzugsgebiete474.auflageende476` |

Das ist eine Lesart (Art 5 EuFrÜb verlangt eine Handlung vor Ablauf der Frist). Die Gegenlesart nach § 126 Abs 2 ZPO und der Umfang der Suche stehen im Kopf von `Fristart78`. Eine Entscheidung zur EO ist nicht gefunden.

## Offen geblieben

* **§§ 377 Abs 4, 400:** OGH 6 Ob 594/92 lässt zu § 400 offen, ob die Frist materiell oder verfahrensrechtlich ist, und sagt zum freien Endtag nichts. Der Wortlaut und RS0005689 sprechen für eine reine Sperre. Beide Seiten stehen im Kopf, die Ergebnisse sind unverändert.
* **§ 261 Abs 5:** ebenso, als eigene Annahme gekennzeichnet.
* **§§ 264a, 275a Abs 2, 277 Abs 3 Z 4 (Höchstdauern):** Nach oder in der Zeit wird gehandelt; die Gründe für beide Seiten stehen im Kopf von `Fristart78`. Zuerst fest gerechnet, nach dem Review wieder offen.
* **§ 476 Abs 2 (Stellungnahme):** eigene Definition `stellungnahmeEnde476`. Eine Stellungnahme am letzten Tag der Auflage ist jedenfalls rechtzeitig (`stellungnahme476_bis_auflageende`).
* **§ 382i Abs 1 Z 2:** Die zwei Tage treffen das Vollstreckungsorgan. Bisher rückten sie fest, jetzt ist das wie bei §§ 25 Abs 3, 25d und 252d offen.
* **§ 71a:** Der Monatstag selbst bleibt offen. `uebrige71a_wie_119ZPO` gilt nur noch, wenn der Monatstag nicht rückt; `uebrige71a_anders_als_119ZPO` zeigt den Unterschied am Feiertag. Mit Teil (d) neu ansehen.

## § 444 vor 2000

Die Tageszählung beginnt am 1. 1. 2000. Endet die Anfechtungsfrist rechnerisch vorher, sind jetzt die vier Tage danach `offen` und jeder spätere verspätet. Weiter als vier Tage reicht keine Verschiebung: Eine Rechnung über alle Tage der Jahre 2000 bis 2399 ergab höchstens vier (Karfreitag bis Ostermontag; 25. und 26. 12. mit Wochenende; Christi Himmelfahrt am 30. 4. mit 1. 5. und Wochenende). § 444 und § 95 EheG verwenden dafür den neuen Baustein `Grundlagen.MaterielleFrist`. Bisher war das nächste Kalenderjahr fest verspätet, falsch etwa bei Ende am Sonntag, 31. 12. 1995, und Klage am 2. 1. 1996.

## § 95 EheG und § 38 EPG

Im Volltext gelesen:

| Entscheidung | Aussage | Trägt |
|---|---|---|
| OGH 2 Ob 636/90 (30. 1. 1991) | Präklusivfrist, nach §§ 902, 903 ABGB zu berechnen; Ende am Sonntag, 22. 1. 1989, Ablauf erst am 23. 1. 1989 | `EheG.Aufteilung.inJahresfrist95`; nur den Sonntag |
| OGH 4 Ob 285/04x (14. 3. 2005) | materiellrechtlich; gewahrt durch Antragstellung bei Gericht, die Postaufgabe reicht nicht (nicht tragend) | Eingabe `tag` ist der Tag des Einlangens |
| OGH 1 Ob 536/92 (19. 2. 1992) | materiellrechtliche Ausschlussfrist; Vergleichsverhandlungen hemmten sie | Eingabe `hemmungBehauptet` |
| OGH RS0034613 | § 1497 ABGB gilt für die Frist des § 95 EheG analog | Eingabe `hemmungBehauptet`: nach dem Jahr `offen` |
| OGH 1 Ob 46/13s (11. 4. 2013) | Ausgleichszahlung kann im laufenden Verfahren auch nach dem Jahr verlangt werden | nicht modelliert, im Kopf genannt |

* `EheG.Aufteilung` rechnete in ganzen Monaten und gibt jetzt eine Wertung aus Rechtskraft, Tag und Kalender. `EPG.Aufteilung` und § 382j Abs 4 EO verwenden dieselbe Rechnung; `monateSeit382j` ist entfallen.
* **Nachgebildeter Fall:** `jahresfrist_sonntag_nachgebildet` rechnet mit 2016/2017, weil die Tageszählung 1989 nicht abdeckt. Name und Beschreibung sagen zuerst, dass die Daten übertragen sind, dann die echten.
* Endet das Jahr vor 2000, sind die vier Tage danach `offen`, spätere `nein` (`jahresfrist_vor_2000`).
* **§ 38 EPG** ist eine Folgerung aus dem gleichen Wortlaut. Suche in der Justiz am 22. 12. 2026 (Rechtssätze und Entscheidungstexte): nichts gefunden. Die Folgerung steht im Modul und in der Antwort von `frage_aufteilung_frist`.

## Im Review ansehen

* **§ 95 EheG, Samstag und Feiertag:** Entschieden ist nur der Sonntag.
* **§ 382j Abs 4:** Am Werktag nach einem freien Tag jetzt ‚nicht geregelt‘ statt `offen`; am Karfreitag weiter `offen`.
* **§ 282 Abs 1:** Das Beispiel zu den zwei Sichten (Antrag oder Beschluss maßgebend) liegt jetzt auf dem 8. und 9. 12., weil am 9. 12. beide Sichten frei geben.

## Weitere Fristen außerhalb der EO (nur Liste, nicht geändert)

Fristen für eine Handlung, deren Ende im Modell an einem freien Tag nicht rückt. Gefunden mit einer Textsuche im Code; nicht vollständig und rechtlich nicht geprüft.

| Norm | Modell | Rechnet mit |
|---|---|---|
| § 57 EheG (sechs Monate, zehn Jahre) | `EheG.Scheidung.verschuldensklageZulaessig` | Monatszahl |
| § 14 Abs 4 EPG (ein Jahr) | `EPG.Aufloesung.klagefristEnde` | Tag gleicher Benennung |
| § 16 Abs 2 EPG (sechs Monate, zehn Jahre) | `EPG.Aufloesung.verschuldensklageRechtzeitig` | Tag gleicher Benennung |
| § 201 Abs 1 Z 1 ABGB (ein Jahr) | `ABGB.AdoptionEnde` | Monatszahl |
| § 412 ABGB (ein Jahr) | `ABGB.ZuwachsNatuerlich.fristEnde412` | Tag gleicher Benennung |
| § 936 Satz 2 ABGB (ein Jahr) | `ABGB.Vorvertrag.recht936` | Tag gleicher Benennung |
| § 1097 Satz 2, § 1111 Satz 2 ABGB (sechs Monate, ein Jahr) | `ABGB.BestandGebrauch.fristende1097`, `fristende1111` | Tag gleicher Benennung |
| Art. 4 § 11 Z 1 BGBl. I Nr. 58/2004 (ein Jahr) | `ABGB.UebergangAbstammung2005.rechtzeitig` | Tag gleicher Benennung |
| § 10 Abs 5, § 12a Abs 2 und 8 MRG (sechs Monate, ein Jahr) | `MRG.VeraenderungErsatz` | Tag gleicher Benennung |
| § 16 Abs 8 MRG (drei Jahre, sechs Monate) | `MRG.Mietzins.ueberpruefungRechtzeitig` | Monatszahl |
| § 13 PHG (zehn Jahre) | `PHG.Haftung.erloschen` | Monatszahl |
| § 22 Abs 7 KMG (zehn Jahre) | `KMG.Prospektverfahren.rechtzeitigGeltendGemacht` | Tag gleicher Benennung |
| § 25 Abs 3 GSpG (drei Jahre) | `GSpG.Spielbank.klagefristGewahrt` | Monatszahl |
| § 38 Abs 1 Satz 2 VersVG (drei Monate) | `VersVG.Praemienverzug.ruecktrittFiktion` | Tag gleicher Benennung |

## Prüfungen

Beim Schreiben kein Gate, kein Vollbau; `LEAN_NUM_THREADS=2`, Mutation `-j 1`.

* `lake build --wfail` für die geänderten Module und alle, die direkt oder mittelbar von ihnen abhängen (138 Module): OK.
* Handmutanten: 102, alle getötet. 72 zu den Zeitabläufen und den Fristen der §§ 377, 400 und 476 (Art getauscht, Länge um eins geändert), 5 zu § 382i, 4 zu § 444, 4 zu § 382j, 15 zu § 95 EheG, 2 zu § 38 EPG.
* `mutiere.py --def` für die geänderten Definitionen (19 Module): 104 Mutanten, 80 gültig, 80 getötet, 24 ungültig.
* `stellen.py --streng`, `hinweise.py`, `zitate.py --offline` für die geänderten Module, `check_sources.sh --ohne-tests` und `module_erzeugen.py --pruefen`: OK. `zitate.py` prüft offline nur Dokumente im Zwischenspeicher.
* Link-Prüfung: nicht gelaufen, sie braucht den Vollbau.

## Nach dem Review

Acht Befunde (K1 0, K2 3, K4 5). Die Zeitabläufe sind bestätigt.

| Befund | Behebung |
|---|---|
| K2-1 | Neue Eingabe `hemmungBehauptet` in `inJahresfrist95`, `anspruchBleibt` (EheG und EPG), `grenzeAnspruch382j` und `dauer382j`: Nach dem Jahr `offen` statt `nein`. Satz für alle Eingaben: `hemmung_behauptet_nie_erloschen`. Frage, Antwort und Fall zum EPG nennen den Vorbehalt. |
| K2-2 | Vor 2000 nur die vier Tage nach dem Ende `offen`, danach `nein`; ein gemeinsamer Baustein `Grundlagen.MaterielleFrist` für § 444 EO, § 95 EheG und § 38 EPG. Kein neuer Kalender. |
| K2-3 | Entscheidung der Betreuung: §§ 264a, 275a Abs 2 und 277 Abs 3 Z 4 sind `ungeklaert`; ihre Ergebnisse sind damit wieder wie vor dem PR. Die übrigen Zeitabläufe bleiben fest, ‚Lesart‘ steht in jeder Beschreibung. |
| K4-1 | 4 Ob 285/04x als nicht tragend gekennzeichnet. |
| K4-2 | Die Antwort zum EPG ordnet jede Regel ihrer Quelle zu. |
| K4-3 | Gegenargumente zu den drei Höchstdauern im Kopf von `Fristart78`, mit § 304 Satz 3 verglichen. |
| K4-4 | `CORRECTIONS.md` ergänzt (EPG vor 2000, `uebrige71a_wie_119ZPO`). |
| K4-5 | Lokale Pfade in allen Modulköpfen gestrichen, die der PR ändert. |

Prüfungen nach dem Review:

* `lake build --wfail` für die geänderten Module und alle, die direkt oder mittelbar von ihnen abhängen (139 Module): OK.
* Handmutanten: 41, alle getötet. 10 zu `Grundlagen.MaterielleFrist`, 2 zu § 444, 8 zu § 95 EheG, 2 zu § 38 EPG, 4 zu § 382j, 15 zu den drei wieder offenen Höchstdauern.
* `mutiere.py -j 1 --def` für die geänderten Definitionen (7 Module): 54 Mutanten, 42 gültig, 42 getötet, 12 ungültig.
* `stellen.py --streng`, `hinweise.py`, `zitate.py --offline` für die geänderten Module, `check_sources.sh --ohne-tests` und `module_erzeugen.py --pruefen`: OK.
* Kein Gate, kein Vollbau, keine Link-Prüfung.

## Gate

Volles Gate am 22. 12. 2026 auf 6316b8b3 (main bis 251e71c6 eingemischt): 17 Prüfungen grün, Negativkontrollen übersprungen (kein Prüfcode geändert).
