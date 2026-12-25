# Semantische Prüfung: Rettungsdienst Tirol, Kärnten, NÖ, Steiermark, Vertiefung, zweite Durchsicht (25. 12. 2026)

Geprüft: `TRDG/Finanzierung`, `TRDG/Kosten`, `KtnRDG/Beitraege`, `NoeRDG/Beitrag`, `StmkRDG/Verfahren`, `Fragen/RettungsdienstVertiefung` und die
geänderten Abschnitte „Nicht modelliert“. Die Fragen wurden zuerst allein nach dem Gesetzestext beantwortet und erst dann mit dem Modell
verglichen.

Zusätzlich im RIS gelesen: StRDG §§ 7 und 10 (`LST40006992`, `LST40006995`), § 12 (`LST40035700`), K-RDG § 8 (`LKT40016693`), NÖ RDG § 9
(`LNO40049798`), NÖ KAG § 70 (`LNO40074816`), Tiroler Straßengesetz § 65 (`LTI40019118`). Die Abfragen ‚RettungsdienstG Krnt‘ und
‚RettungsdienstG Tir‘ (Vwgh, Rechtssätze) ergaben wie in den Modulköpfen keine bzw. zwei Treffer (Ro 2021/08/0011, § 3).

Ohne Befund: die drei als wirkungslos geführten Stellen (K-RDG § 8, NÖ RDG § 9, StRDG § 12) wirken nicht auf die gerechneten Regeln; § 65
Tiroler Straßengesetz ändert die Antwort zur Vergütung nicht. Die Grenztage (Tiroler Raten, Kärntner 30. Juni, NÖ vier Wochen, Steiermark
sechs Wochen) und die Korrekturen der ersten Durchsicht an `covidBeruehrt`, `nachweisRechtzeitig` und `bescheidFaellig` stimmen. Keine
verdrehte Ungleichung und keine falsche Rundungsrichtung.

Zeilenformat: Klasse · Datei:Zeile · Deklaration · Stelle · Begründung und Vorschlag.

## Klasse 1

Keine.

## Klasse 2

- 2 · Fragen/RettungsdienstVertiefung:74 · `frage_stmk_anerkennung` (dazu `anerkennung`, StmkRDG/Verfahren:143-148) · § 6 Abs 2 · Die
  Frage lautet, ob mit Sitz und Gewinnverbot „schon fest“ steht, dass anzuerkennen ist. Die Antwort „Offen … die weiteren sind Wertungen“
  trifft nicht zu: § 6 Abs 2 nennt ausdrücklich weitere Voraussetzungen, darunter „die Erfüllung der im § 5 Abs. 1 und § 2 Abs. 1 a
  genannten Aufgaben als satzungsmäßiger Zweck“ (Z 2) und „eine Einsatzstelle in jedem politischen Bezirk, die mittels Funk oder Telefon
  ständig erreichbar ist“ (Z 7). Es steht also nicht fest. Vorschlag: Antwort „Nein. § 6 Abs 2 des Steiermärkischen
  Rettungsdienstgesetzes verlangt außerdem etwa den passenden Vereinszweck und eine Einsatzstelle in jedem Bezirk.“ Der Satz darunter
  kann bleiben (das Ergebnis der Funktion ist die Anerkennung, nicht die Frage „steht fest“), sein Zusammenhang gehört in den Docstring.
  Im Docstring von `anerkennung` sagen, dass `uebrige` Z 2, 3, 5 bis 7 (§ 9: Z 2, 3, 5 bis 7 mit anderem Inhalt) und Ungenanntes
  zusammenfasst.

## Klasse 3

- 3 · Fragen/RettungsdienstVertiefung:60 · `frage_noe_unterhalt` · § 11 Abs 3 und 4 · „Ja“ ohne Einschränkung. Abs 4: „Kostenersatzpflicht
  besteht nur insoweit, als nicht durch Dritte, so insbesondere von Trägern der Sozialversicherung … Ersatz … geleistet wird“, und keiner,
  „wenn der Patient auf dem Weg zum Krankenhaus verstorben ist“. Gerade beim Kind zahlt oft die Sozialversicherung. Vorschlag: „Ja, …
  soweit nicht Dritte wie die Sozialversicherung dafür zahlen.“
- 3 · Fragen/RettungsdienstVertiefung:45 · `frage_ktn_notarzt_zahlerin` · § 7 Abs 1 und 2 · „Muss das Land die Entschädigung leisten? Ja“
  setzt voraus, dass der Einsatz ordnungsgemäß war und die Maßnahme weder im eigenen Interesse lag noch mit Zustimmung gesetzt wurde
  (Abs 2 lit a und b). Die Frage nennt nichts davon. Vorschlag: in die Frage „bei einem ordnungsgemäßen Einsatz zur Rettung eines Fremden,
  ohne seine Zustimmung“ aufnehmen (im Sinn des `musterfall`).
- 3 · NoeRDG/Beitrag:43-44 · Befund „Zwölftel lassen einen Rest offen“ (`raten_rest`) · § 10 Abs 2 · Bewiesen ist nur
  `12 * (j / 12) ≤ j < 12 * (j / 12) + 12`; ein Rest entsteht allein durch das Abrunden, das das Modell selbst wählt (bei teilbarem Betrag
  keiner), und der Text ordnet keine Rundung an. Vorschlag: Befund streichen oder „Bei abgerundeten Monatsraten (Lesart) fehlen höchstens
  11 Cent“ und nicht als Befund am Gesetz führen.
- 3 · KtnRDG/Beitraege:163 · `regress` · § 7 Abs 4 · Ein „Regreßanspruch“ der Gemeinde oder des Landes setzt voraus, dass sie etwas
  geleistet haben; die Funktion antwortet auch ohne Entschädigung mit `ja`. Vorschlag: Eingabe `entschaedigungGeleistet : Bool` oder die
  Annahme im Docstring nennen.

## Klasse 4

- 4 · site/befunde.md:609 und TRDG/Kosten:27 · Text · § 11 Abs 2 und 4 · Veraltet: „der zweite Beitrag nach Abs 2 und die Wertsicherung
  nach Abs 4 sind nicht gerechnet“ bzw. „Die Anpassung ist nicht gerechnet“. Beides steht jetzt in `TRDG.Finanzierung` (`anteilCent`,
  `wertgesichertCent` mit den Indexzahlen als Eingabe).
- 4 · StmkRDG/Verfahren:5 · Modultitel · § 11 Abs 1 · „Beitrag 2016 bis 2024“, Kopf und Funktion sagen 2016 bis 2025.
- 4 · KtnRDG/Beitraege:55-58 · Befunde · § 9 Abs 4 · „Die Biennalsprünge heben auch ohne Lohnabschluss“ ist allgemein formuliert, bewiesen
  ist ein Zahlenbeispiel (bei sehr kleinen Beträgen hebt die abgerundete Rechnung nichts). `anteile_nicht_vollstaendig` addiert nur zwei
  Konstanten. Vorschlag: „zum Beispiel“ ergänzen; den zweiten Satz als ausgewiesen kennzeichnen.
- 4 · TRDG/Finanzierung:52-53 · Befund zu `mutwillig_neben_beguenstigtem` · § 10 Abs 1 und 2 · Der Befund sagt, ob die begünstigte Person
  daneben haftet, sage der Text nicht; das Modell antwortet dennoch `true`. Vorschlag: als Lesart benennen („das Modell wendet Abs 1 nach
  seinem Wortlaut auch dann an“).
- 4 · NoeRDG/Beitrag:32 und 50-51 · Kopf · § 10 Abs 1 · „Nicht gelesen: §§ 70 … NÖ KAG“: § 70 Abs 3 (`LNO40074816`) nennt den „Faktor, um
  den der Beitrag … erhöht wird“ (2006 bis 2008 je 5 %, seit 2009 durch Verordnung). Das stützt die Eingabe als Erhöhung; als Fundstelle
  aufnehmen.
- 4 · Fragen/RettungsdienstVertiefung:67 und 74 · Antworten · Für Laien: Das Gesetz wird in der Antwort nicht genannt („§ 11 Abs 4“,
  „§ 6 Abs 2“); „Steiermärkisches Rettungsdienstgesetz“ ergänzen.
- 4 · TRDG/Finanzierung:111 und 214, NoeRDG/Beitrag:92 und 150 · Satznamen · `verguetung_gdw`, `anteil_monoton`, `beitrag_beispiel`,
  `bescheid_grenze` gibt es schon in anderen Namensräumen der Bibliothek. Vorschlag: eindeutige Namen.

Gesamt: 12 Befunde (Klasse 1: 0, Klasse 2: 1, Klasse 3: 4, Klasse 4: 7)

## Erledigung

| Befund | erledigt |
|---|---|
| 1 | `frage_stmk_anerkennung` antwortet „Nein“ mit den weiteren Voraussetzungen des § 6 Abs 2; Docstring von `anerkennung` ergänzt |
| 2, 3 | Bedingungen in `frage_noe_unterhalt` und `frage_ktn_notarzt_zahlerin` genannt |
| 4 | Befund als Folge der Rundungs-Lesart formuliert |
| 5 | `regress` hat die Eingabe `geleistet` |
| 6 bis 9 | `site/befunde.md`, Kopf von `TRDG/Kosten.lean`, Titel „2016 bis 2025“, „zum Beispiel“, „ausgewiesen“, Lesart zu § 10 Abs 1 und 2 nachgezogen |
| 10 | unverändert: NÖ KAG bleibt „nicht gelesen und nicht zitiert“, die Lesart ist ausgewiesen |
| 11, 12 | Gesetzesname in den Antworten; Satznamen `trdg_verguetung_gdw`, `finanzkraft_anteil_monoton`, `noe_beitrag_beispiel`, `noe_bescheid_grenze` |
