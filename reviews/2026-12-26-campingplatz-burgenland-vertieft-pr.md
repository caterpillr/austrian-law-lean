# Review: Burgenländisches Camping- und Mobilheimplatzgesetz, vertieft (26. Dezember 2026)

Gegenstand: `AustrianLawLean/BgldCampG/*` und `AustrianLawLean/Fragen/CampingplatzBgld.lean`, Fassung 2026 und ab 1.1.2027.
Geprüft gegen die Gesamttexte im Zwischenspeicher (kein RIS-Abruf, kein Lean-Bau). Die Fragen wurden zuerst aus dem Gesetz beantwortet:
nur die Zeltlager-Frage weicht ab; die übrigen sechs stimmen im Ergebnis. Inoffiziell, keine Rechtsauskunft.

## Klasse 1 (falsche Aussage oder falsches Ergebnis)

**1.1 Zeltlager-Frage: sicheres „Ja“ bei offenem Wortlaut.** `AustrianLawLean/Fragen/CampingplatzBgld.lean:44-50`: „Ja, in der Regel. […] mit ihr sind es elf Personen“.
§ 18 Abs 3 sagt „für mehr als zehn Personen oder für länger als drei Tage“ und verlangt in der Anmeldung „die Anzahl der Lagerteilnehmer“. Ob die
Begleit- bzw. Aufsichtsperson mitzählt, steht dort nicht. Zehn Kinder und drei Tage liegen genau an beiden Grenzen. Der Satz setzt die Zahl 11 ein.
Außerdem ist das Argument `10` in `begleitpersonNoetig .jugendorganisation 10` das Alter der jüngsten Person, nicht die Zahl der Kinder; ein Alter nennt die Frage nicht.
Vorschlag: Antwort „Offen: Zählt die Begleitperson mit, ja (elf), sonst nein. Das Gesetz sagt das nicht.“ Satz:
`anmeldungNoetig … 10 3 false = some false ∧ anmeldungNoetig … 11 3 false = some true`; das Alter in der Frage nennen (etwa „der Jüngste ist zehn“).

## Klasse 2 (fehlende Regel, die ein Ergebnis ändert)

Keine gefunden.

## Klasse 3 (überzogen)

**3.1 `wechselndeAufstellungZulaessig` sagt `some true` ohne alle Voraussetzungen.** `AustrianLawLean/BgldCampG/Anzeige.lean:131-136`. § 1 Abs 2 erlaubt die Aufstellung
„zur Unterbringung von ständig wechselnden Gästen“, bei Mobilheimen „in Verbindung mit §§ 23 bis 26“. Die wechselnden Gäste sind keine Eingabe: Für einen
Dauergast mit 28 Tagen und 35 % liefert die Funktion „zulässig“. Vorschlag: Eingabe `staendigWechselndeGaeste` (false ergibt `none`), mit Beispiel; im Docstring
sagen, dass die §§ 23 bis 26 nicht geprüft sind.

## Klasse 4 (Text)

* `BgldCampG/Bewilligung.lean:6,39,51,156`: „Die Fassung ab 1. Jänner 2027 lautet in den Kernsätzen gleich“ und „730 Euro […] für den Benützer eines Mobilheimplatzes“ stimmen für
  § 29 Abs 2 ab 2027 nicht (Z 1 nur „Benützer“, Z 2 und 3 neu). `strafeAbs2Benuetzer` wird für die Parkplatz-Frage verwendet. Sätze auf „bis 31. Dezember 2026“ begrenzen.
* `BgldCampG/Bewilligung.lean:29` sagt „92/06/0188 ist nicht gelesen“, `BgldCampG/Verfahren.lean:26` beschreibt seinen Inhalt. Eine Angabe berichtigen; in Verfahren auch den verrutschten Satz („…92/06/0188, Von den beiden…“).
* `BgldCampG/Anzeige.lean:230`: Das Feld `widmungPasstOderMikro` steht laut Docstring (Z. 237) für den ganzen § 2 Abs 2 bzw. Abs 3 (Ausstattung, nicht nur Widmung). Der Name lädt dazu ein, beim
  Mikrocampingplatz `true` zu setzen. Umbenennen in `platzartVoraussetzungen`.
* `BgldCampG/Anzeige.lean:35`: Der zweite Teil des Befunds („gelten als bewilligt“) hat keine Definition und keinen Satz; `bestand_anzeigepflicht` deckt nur die Anzeige. Als „nicht gerechnet“ kennzeichnen.
* `BgldCampG/Betrieb.lean:40`: „über die Eingabe hinaus“: Zur Geschlechtertrennung gibt es keine Eingabe. `BgldCampG/Mobilheimplatz.lean:40`: Der Satz zum Verbot von Bauteilen über die Parzelle ist
  verrutscht, und es gibt keine solche Eingabe. § 27 Abs 1 bis 3 (Zustimmung des Betreibers, Abs 3) fehlt unter „Nicht modelliert“.
* `BgldCampG/Betrieb.lean:20` und `Mobilheimplatz.lean:19`: „Vorher `none`“, aber `mangelBildetKeineUebertretung`, `abstellenAufVerkehrswegErlaubt` und `abstellplaetzeNoetig` haben keinen Stichtag. Docstrings ergänzen.
* `BgldCampG/Mobilheimplatz.lean:19`: § 28 Abs 4 und 5 (COVID, 2020 und 2021, § 32 Abs 3 und 4) wurden laut Kopf nicht gelesen. Ob sie Fristen (§ 8 Abs 3, § 27 Abs 4) berührten, als „nicht gelesen“ nennen.
* `Fragen/CampingplatzBgld.lean:52`: Die Hecken-Frage nennt das Burgenland nicht.
* `Fragen/CampingplatzBgld.lean:31-32`: Die Antwort setzt wechselnde Gäste mit höchstens einer Woche Aufenthalt voraus; das in der Frage sagen. Die Merkmale des Campingplatzes sind schon mit zehn Gästen erfüllt, nicht erst „ab sechs Standplätzen“.

## Erledigung

* 1.1 behoben: Antwort „Offen“ mit beiden Zahlen im Satz, Alter in der Frage.
* 3.1 behoben: Eingabe `staendigWechselndeGaeste`, §§ 23 bis 26 als ungeprüft genannt.
* Klasse 4: Texte berichtigt. Nicht geändert: der Feldname `widmungPasstOderMikro` (der Docstring sagt, was er umfasst).
