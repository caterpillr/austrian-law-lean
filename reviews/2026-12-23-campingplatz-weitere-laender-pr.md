# Semantische Prüfung (PR): Campingplatzgesetze Tirol, Vorarlberg, Burgenland

Vorgehen: Zuerst zwölf Fragen nur aus den gespeicherten Gesetzestexten (Tirol, Vorarlberg, Burgenland heute und ab 2027) beantwortet, danach Diff und Modulköpfe verglichen. Kein RIS-Abruf, kein Code geändert, kein Lean-Build. Klassen: 1 falsches Rechtsergebnis, 2 unehrlicher Ergebnistyp oder Widerspruch, 3 fehlende Prüfung, 4 Prosa.

Übereinstimmung ohne Fund: 42/43 Tage (Tirol), 20/21 m² bei neuem Platz, 400 m² in Vorarlberg, 6 Mobilheime auf 10 Standplätzen, 6 Standplätze ab 2027 (Burgenland), Erlöschen am 1. 3. 2027, Höchststrafen. Die Zitate in „…“ und »…« ab 25 Zeichen stehen wörtlich in den gespeicherten Texten.

## Klasse 1

1. **`TirCampG/Begriff.lean`: `unterbrechungZaehlt`, `unterbrechung_grenze`, Befund „Eine Unterbrechung bis zu zwei Wochen zählt nicht mit“.** „Eine längere zählt“ und „15 Tage zählen“ heißt nach Docstring und Annahme (1), dass die Abwesenheitstage in die „Summe der gezählten Tage“ eingehen. Wer 30 Tage kampiert, 20 Tage fort ist und wieder 30 Tage kampiert, kommt so auf 80 (oder auch nur addiert auf 60) Tage. Nach § 2 lit f ist Abwesenheit kein Kampieren; eine Unterbrechung über zwei Wochen wird nicht übergangen, naheliegend beginnt ein neuer Aufenthalt (je 30 Tage, also wechselnd). Was eine lange Unterbrechung bewirkt, ist offen und gehört nicht als Regel in einen Satz. Die Funktion ist zudem mit `wechselnderGast` nicht verbunden.

## Klasse 2

2. **`beispiel_unterbrechung`, Befund `unterbrechung_grenze` gegen `frage_tirol_wechselnd`.** Die Frage sagt „Offen“ (Abzug oder Durchlaufen), Befund und Beispiel geben den Abzug als Ergebnis („Gezählt werden 36 Tage … also ist er wechselnd“). Die offene Lesart ist damit im Beispiel entschieden.
3. **`VbgCampG.Bewilligung.gueltigFrist`, `gueltig_grenze`.** Das Beispiel legt `⟨2020,1,1⟩ ⟨2023,1,2⟩ = false` fest. Der 1. 1. 2023 war Sonntag und Feiertag; mit Verschiebung (§ 903 ABGB, § 33 Abs 2 AVG) wäre der 2. 1. 2023 noch rechtzeitig. Docstring und Kopf nennen die Frage offen, der Satz entscheidet sie. AGENTS.md: kein Beispiel legt ein offenes Ergebnis fest; Fristende über `Grundlagen/Fristende.lean`, beide Enden, dazwischen `none`. Dasselbe Muster (ohne betroffenes Beispiel) hat `BgldCampG.Bewilligung.erloeschtNicht`.
4. **`TirCampG.Bewilligung.mobilheimFlaecheOk` mit `altbestandUeberGrenze`.** § 17 Abs 4 antwortet klar: 20 Jahre ab Inkrafttreten der Novelle 48/2021 dürfen alle rechtmäßig bestehenden Mobilheime bleiben, weitere dürfen nicht errichtet werden, danach gilt 20 v. H. Das Modell gibt für jeden Stand `none`: auch für den erlaubten Bestand im Jahr 2026, für neu dazugestellte Mobilheime (sicher unzulässig) und für die Zeit nach Fristablauf. Kein Parameter für Datum oder Neuaufstellung. „Feststehend schlägt offen“ ist in beide Richtungen verletzt.
5. **`BgldCampG.Bewilligung`, Befund `mobilheimplatz_grenze`.** „Für fünf oder weniger Mobilheime sagen `abstandOk`, `hoeheOk` und `ueberdachtOk` nichts.“ Keine der drei Funktionen liest die Zahl der Mobilheime; `hoeheOk false 401 70 = some false` gilt für jeden Platz. `mobilheimplatz` ist mit ihnen nicht verbunden.
6. **`abstandOk .beide`, `frage_bgld_abstand`.** § 23 Abs 2 sagt „entweder zur Grenze … mindestens einen Meter oder bis zum nächsten Mobilheim mindestens zwei Meter“. Aus dem Text allein ist 50 cm / 300 cm zulässig. Für die Lesart „beide“ nennt das Modul weder Wortlaut noch Rechtssatz, die Frage antwortet trotzdem „Offen“. Entweder die Antwort „Ja (vorbehaltlich Aufstellplan und Überragen der Parzelle)“ oder ein Grund für die Gegenlesart.
7. **`site/befunde.md`: „In allen drei Ländern … dort gibt das Modell eine Grenzverletzung als offen aus“.** Falsch für `mobilheimGroesseOk` (Tirol und Vorarlberg), `kurzzeitFlaecheOk`, `halbFreigehalten` und `mobilheimAnteilOk`: keine Altbestands-Eingabe, `false`. In Tirol ist gerade bei den 45/60 m² offen, ob große Altbestände bleiben dürfen (§ 17 Abs 2 und 4).

## Klasse 3

8. **`site/module.md` ist veraltet.** `python3 tools/module_erzeugen.py --pruefen` schlägt fehl (Zeilen für `BgldCampG/Bewilligung` und `TirCampG/Bewilligung` ohne die neuen Sätze). Das Gate ist damit rot.
9. **Burgenland 2027: § 1 Abs 2 und § 20 Abs 4 fehlen ganz**, auch in „Nicht modelliert“ (dort nur Abs 3 und 4). § 1 Abs 2 begrenzt die Aufstellung durch den Inhaber auf höchstens 35 % der Standplatzfläche und vier Wochen Verweildauer, und erstreckt die §§ 23 bis 26 auf Mobilheime auf Campingplätzen. Damit ist auch „§§ 23 und 24 gelten auf Mobilheimplätzen“ ab 2027 unvollständig, obwohl der Kopf die Fassung 2027 für diese Kernsätze mitbeansprucht. In `site/befunde.md` heißt es „Mobilheime sind in Tirol und Vorarlberg auf einen Anteil begrenzt“ ohne die 35 % ab 2027.
10. **`abstandOk`: § 23 Abs 2 Satz 3 fehlt** („keine … Bauteile über die Pachtparzelle“). `abstandOk false .wortlaut 0 200 = some true` gilt auch bei Überragen. Nur die Gerätehütten-Regel ist als nicht gerechnet genannt; auch dass untergeordnete Bauteile bis 15 cm vorher abzuziehen sind, steht nicht bei der Eingabe.
11. **Übergang als Eingabe unvollständig.** `dauerAnteilOk`: Anzeige bis 31. 12. 2026 und Stichtag sind berechenbar, aber keine Eingaben (nach Fristablauf ohne Anzeige weiter `none`; neu geschaffene Dauerstandplätze ebenfalls `none`). `hoeheOk`, `ueberdachtOk`: „Brandschutzgründe“ (§ 31 Abs 3) ist keine Wertung-Eingabe; auch bei feststehend fehlenden Gründen bleibt es offen.
12. **`zulaessigerAnteil` mit unzulässiger Verordnung.** `dauerAnteilOk false 1 10 (some 81) = none`, obwohl 1 von 10 unter jeder Lesart zulässig ist (auch ohne wirksame Verordnung 50 %).
13. **`TirCampG.Begriff.mobilheim`** gibt `true`, ohne „freistehend“, Tourismus und Bauweise zu prüfen; `beispiel_mobilheim` nennt das Ergebnis „ist ein Mobilheim“. Als Vorprüfung ausgewiesen, der Name sagt aber mehr.
14. **`neu_weiter_als_alt`** gilt für § 1 Abs 1. Ein Platz für genau zehn Personen mit höchstens fünf Standplätzen, wechselnden Gästen und höchstens einer Woche Verweildauer erfüllt ab 2027 auch den Mikrocampingplatz (§ 1 Abs 4, Anzeige statt Bewilligung). Das Verhältnis der Begriffe ist offen und nicht genannt.
15. **`stand/`** führt für Burgenland § 20 nicht, obwohl `mobilheimplatz` ihn modelliert; § 31 (Burgenland) und § 17 (Tirol), auf denen `none`-Ausgänge beruhen, fehlen ebenfalls. Die Änderungen in `stand/` (Hashes) sind zudem noch nicht committet.
16. **Flächen in ganzen m²** (`Nat`): 400,5 m² („über 400 m²“) oder 60,4 m² sind nicht eingebbar. Annahme (3) in `TirCampG/Bewilligung` („Bruchteile … rundet das Modell nicht“) sagt nicht, was der Nutzer eingeben soll.

## Klasse 4

17. `TirCampG/Begriff`, „Nicht modelliert“: § 1 Abs 2 Tirol kennt keine „Einsätze“ (das ist Vorarlberg § 1 Abs 3); die Ausnahmen gelten nur für das Kampieren außerhalb von Plätzen. `beispiel_mobilheim`: `transportabel = false` ist nicht „dauerhaft bewohnt“.
18. `TirCampG/Begriff`, Rechtsprechung: „113 Treffer, davon 50 für Tirol“: 50 zählt nur auf der gespeicherten ersten Seite (100 von 113). „Darüber hinaus Ra 2025/06/0226 und zwei Entscheidungen 2008 und 2007“ ist unvollständig: die Liste hat für Tirol auch Ro 2016/06/0008, 95/06/0091 und ältere.
19. `beispiel_platz`: „alle vier Grenzen“, der Satz prüft drei (Kurzzeit, Mobilheimfläche, Hälfte). „Keine Rundung (`kurzzeit_monoton`)“: der Satz zeigt Monotonie, nicht Rundungsfreiheit.
20. `frage_vbg_flaeche`: „Bei 401 m² und drei Wochen wäre es einer (`flaeche_grenze`)“: der Satz rechnet mit 30 Tagen.
21. `VbgCampG/Bewilligung`: Geltungsbeginn und „Nicht modelliert“ sagen, § 24 Abs 2 sei „nicht gerechnet“, derselbe Abschnitt und `dauerAnteilOk` rechnen ihn als offenen Ausgang.
22. `VbgCampG/Begriff`, `nachbar`: im Docstring fehlt „ist“ und der Satz bricht.
23. `BgldCampG/Begriff`: „pro Stay“; „die Fassung von 1994“ (1994 ist das Entscheidungsjahr); die §§ 31 und 32 Abs 5 „bestimmen, welche Fassung auf bereits bestehende Plätze anzuwenden ist“: § 32 Abs 5 regelt nur das Inkrafttreten, § 31 Abs 4 Anzeigepflicht und Bewilligungsfiktion.

## Prüfblatt und Rechtsprechung

- Nachgelesen: Tirol § 4 (kein Einfluss auf die Funktionen, bestätigt). Vorarlberg § 9: Abs 2 (acht Wochen nur auf Dauerstandplätzen, kurze Unterbrechungen unbeachtlich) ist mehr als eine Wiederholung von § 1 lit c und fehlt in „Nicht modelliert“. Burgenland § 28 (Verweis auf den 1. Abschnitt, bestätigt).
- Das Prüfblatt ordnet für Burgenland nur die Fassung 2026 ein; dadurch fehlen Fund 9 und 14.
- Wiederholte Abfrage: „wechselnd“ und „Unterbrechung“ in den gespeicherten Trefferlisten (Campingplatz, Mobilheim, Kurzzeitstandplatz, Dauerstandplatz): kein Treffer. Die Listen enthalten nur Kopfdaten und Indizes; das belegt nicht, dass es zu § 2 lit f nichts gibt.

## Urteil

Vor der Abgabe zu beheben: 1 bis 8, 9 (mindestens als „Nicht modelliert“ und in der Prosa).

## Erledigung

Dazu eine zweite Durchsicht (Nachrechnung nur aus den Gesetzestexten und Prüfung der Sätze).

| Fund | Erledigung |
|---|---|
| Unterbrechung Tirol (K1, K2) | `unterbrechungUnberuecksichtigt` sagt nur, ob die Unterbrechung höchstens 14 Tage dauert; beide Zählweisen stehen in `lesarten_unterbrechung`; über längere sagt das Modul nichts. |
| Fristenden Vorarlberg, Burgenland (K2) | `gueltigFrist` und `erloeschtNicht` geben eine `Wertung`: nach dem rechnerischen Ende bis zum verschobenen Ende `offen` (`gueltig_verschiebung_offen`). |
| Altbestand Tirol (K2) | `mobilheimFlaecheOk` entscheidet § 17 Abs 4: Bestand darf bleiben, weitere nicht. Ablauf der 20 Jahre nicht gerechnet. |
| Mobilheimplatz (K2) | Befund berichtigt: die Funktionen prüfen die Zahl nicht. |
| Abstand Burgenland (K2) | Gegenlesart gestrichen; `abstandOk` rechnet „entweder … oder“, die Frage antwortet Ja. |
| Befund auf der Webseite (K2) | nennt nur die gerechneten Übergangsregeln. |
| Dauerstandplätze bei unzulässiger Verordnung (K3) | bis 50 v. H. zulässig, über 80 v. H. unzulässig, dazwischen `none`. |
| Mobilheim-Merkmale Tirol, Zeltlager Burgenland (K3) | alle Merkmale des § 2 lit g und die Ausnahme des § 18 Abs 1 sind Eingaben. |
| Fassung 2027, § 23 Sätze 2 und 3, 15 cm, § 9 Abs 2 Vbg (K3) | unter „Nicht modelliert“ bzw. im Docstring genannt. |
| Modultabelle (K3) | neu erzeugt. |
| Sätze, die nur Definitionen entfalten | je Modul als ausgewiesen gekennzeichnet. |
| Prosa (K4) | berichtigt. |
| Nicht geändert | `stand/` führt nur die Paragraphen mit Rechenregel und Dokumentnummer (Burgenland §§ 20 und 31, Tirol § 17 sind nur im Text zitiert); Flächen bleiben ganze Quadratmeter (ausgewiesene Annahme); Anzeige nach § 24 Abs 2 Vbg und Brandschutz bleiben offene Ausgänge statt Eingaben. |

## Letzte Durchsicht vor dem PR

Alle Sätze gegen ihre Docstrings, alle Zitate und die Übergangsbestimmungen (Tirol § 17, Vorarlberg §§ 20 bis 24, Burgenland §§ 31 und 32 in beiden Fassungen) noch einmal gegen die Gesetzestexte gelesen. Berichtigt:

| Fund | Änderung |
|---|---|
| `BgldCampG/Bewilligung`: „nur auf Mobilheimplätzen“ stimmt ab 2027 nicht mehr (K2, Rest von Fund 9) | Befund und Docstring nennen § 1 Abs 2 der Fassung 2027 (§§ 23 bis 26 auch für Mobilheime des Inhabers auf Campingplätzen). |
| `BgldCampG/Begriff`, Frage zu sechs Standplätzen: Überschneidung mit Mikrocamping- und Wohnmobilstellplatz zu eng beschrieben (K3) | „Nicht modelliert“ und die Antwort nennen sie. |
| `TirCampG/Bewilligung`: 45 m² und 60 m² bei Mobilheimen aus der Zeit vor LGBl. Nr. 48/2021 (K3) | als nicht geprüft genannt; § 17 Abs 5 regelt nur anhängige Verfahren. |
| `VbgCampG/Bewilligung`: Beispiele zu § 5 Abs 1 mit Fristen, die über das Frühjahr 2020 liefen (K3) | Beispiele mit Rechtskraft 2022 und 2023, damit keine Sonderregel aus dieser Zeit hineinspielt. |
| Widersprüchliche Vermerke „nicht gelesen“ (K4) | gestrichen oder durch den Inhalt ersetzt. |
