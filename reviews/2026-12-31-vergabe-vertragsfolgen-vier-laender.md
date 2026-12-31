# Semantische Gegenprüfung: Vertrag, Geldbuße und Widerruf in Wien, Oberösterreich, Tirol, Niederösterreich (31. 12. 2026)

Keine Rechtsauskunft.

Geprüft: `LandesVergabe/Vertragskern.lean`, je `Rechtsfolgen.lean` in `WienVergaberechtsschutz`, `OoeVergaberechtsschutz`,
`TirVergabenachpruefung`, `NoeVergNG` (alle unter `AustrianLawLean/`), `Fragen/VergabeRechtsfolgenLaender.lean`,
`site/beitraege/befunde/Vergaberechtsschutz-Laender.md`, Änderungen an den `Fristen`-Modulen und an `stand/`.
Zuerst wurden nur Gesetzestexte und Fragen gelesen und eigene Antworten notiert, dann das Modell.

## 1. Eigene Antworten vor Lektüre des Modells

| Frage | Antwort aus dem Gesetzestext | Modell |
|---|---|---|
| Wien, Unterschwelle, nicht offenkundig, rechtzeitig | keine Nichtigerklärung, keine Geldbuße (§ 31 Abs 8 nur Oberschwelle); Aufhebung zum Zeitpunkt nach Abs 4 bleibt möglich | gleich |
| Wien, rechtswidriger, aber mitgeteilter Widerruf | keine Unwirksamerklärung | gleich |
| OÖ, Oberschwelle ohne Bekanntmachung, Leistung offen | nichtig, vorbehaltlich § 16 Abs 2, 4, 5, 10 | gleich |
| OÖ, verspäteter Antrag | keine Geldbuße | gleich |
| Tirol, Direktzuschlag, Unterschwelle | keine Nichtigerklärung nach § 21 Abs 3 Satz 2, Geldbuße nach Abs 9 Z 3; Abs 4 und 5 bleiben | Vertrag gleich, Geldbuße siehe F1 |
| NÖ, Leistung teils nicht rückstellbar | nur teilweise Aufhebung und Geldbuße | gleich |
| NÖ, 30 000 bei 200 000, Unterschwelle | unzulässig, höchstens 20 000 | gleich |

Erster Tag der modellierten Fassung: Wien 12. 8. 2020, OÖ 5. 10. 2018, Tirol 22. 8. 2018, NÖ 9. 7. 2019. Stimmt mit den
gespeicherten RIS-Dokumenten und dem Modell überein. Anteile (20 % bzw. 10 %, genau die Grenze zulässig), Bezugsgröße bei
Teilaufhebung, Reichweite des Absehens (`absehen…DecktZeitpunkt`), Feststellungsklausel und Widerruf je Land wurden Zweig für
Zweig gegen den Text geprüft und stimmen, soweit unten nichts steht.

## 2. Befunde

Die Gegenbeispiele zu F1 bis F4 wurden mit `lake env lean` ausgewertet (Datum 2. 3. 2026).

### Klasse 2: Widerspruch zum Gesetzestext

**F1. Tirol: Die Geldbuße nach § 21 Abs 9 Z 3 wird aus der Vertragsfolge abgeleitet und ist deshalb oft `offen`.**
`LandesVergabe/Vertragskern.lean` Z. 178–190 (`geldbusse`), `TirVergabenachpruefung/Rechtsfolgen.lean` (`geldbusseFolge`).
Z 3 knüpft die Geldbuße an den Fall des Abs 3 Satz 2 selbst, nicht daran, was danach mit dem Vertrag geschieht. Das Modell
verhängt sie nur, wenn `folge` `.direktErteilt`, `.teilweise` oder `.aufrecht` ist. Mit
`direkt := { musterfall with oberschwelle := false, direktOhneAndere := true }`:

* `{ direkt with zeitpunktBeantragt := true }` ergibt `some .offen` (Folge `.ermessen`),
* `{ direkt with nichtRueckstellbar := .offen }` ergibt `some .offen`,
* `{ direkt with rechtzeitig := .offen }` ergibt `some .offen` (verspätet: Z 2, rechtzeitig: Z 3).

Richtig wäre jeweils `.zuVerhaengen` (bei feststehend nicht freiwillig bekannt gemachter Entscheidung). Ebenso betroffen:
beantragtes Absehen mit offener Interessenabwägung.

### Klasse 3: fehlende oder überschießende Fälle

**F2. Die Geldbuße ist `offen`, obwohl jeder mögliche Ausgang sie auslöst** (AGENTS.md: feststehend schlägt offen).
`Vertragskern.lean` Z. 137–138 und Z. 185–190.

* Tirol, NÖ: Absehen `.ja`, `zeitpunktBeantragt`, Absehen deckt den Zeitpunkt nicht. Vertrag bleibt oder wird zum Zeitpunkt
  aufgehoben; in beiden Fällen ist die Geldbuße zu verhängen (Tirol § 21 Abs 9, NÖ § 17 Abs 9). Beispiel Tirol
  `{ musterfall with absehenBeantragt := true, zwingendeGruende := .ja, zeitpunktBeantragt := true }`, NÖ Unterschwelle mit
  `offenkundig := .ja`, `interesseAuftraggeber := .ja`: beide `some .offen`.
* NÖ (ebenso Tirol): Absehen `.offen` bei `nichtRueckstellbar := .ja` (Vertrag bleibt oder teilweise aufgehoben, beides mit
  Geldbuße): `some .offen`.
* NÖ, Tirol, Wien Oberschwelle: `rechtzeitig := .offen` bei `nichtRueckstellbar := .ja` (verspätet und rechtzeitig mit
  Geldbuße): `some .offen`.

**F3. Offene freiwillige Bekanntmachung wird bei verspätetem Antrag wie `nein` behandelt.** `Vertragskern.lean` Z. 181–183.
Wien `{ musterfall with rechtzeitig := .nein, freiwilligBekanntgemacht := .offen }` ergibt `.zuVerhaengen`; mit `.ja` sagt
dasselbe Modell `.offen`. Wenn eine Verfeinerung von `.offen` zu `.offen` führt, darf das offene Ergebnis nicht
`.zuVerhaengen` sein. Betrifft Wien, Tirol, NÖ.

**F4. Ein Absehensantrag erzeugt eine Geldbuße, wo es nichts abzusehen gibt.** `Vertragskern.lean` Z. 136–137 und 186.
Unterschwelle, `offenkundig := .nein` (auch `.offen`), Leistung rückstellbar: Ohne Antrag ist die Folge `.nichtOffenkundig`
und die Geldbuße `.offen`; mit `absehenBeantragt := true`, `interesseAuftraggeber := .ja` wird die Folge `.aufrecht` und die
Geldbuße `.zuVerhaengen` (OÖ ausgewertet). Die Geldbußenbestimmung setzt ein Absehen nach der Absehensregel voraus; die setzt
eine sonst auszusprechende Nichtigerklärung oder Aufhebung voraus. Der Vertrag bleibt zwar in beiden Fällen, die sichere
Geldbuße folgt aber nicht. Betrifft OÖ, Tirol, NÖ. Für `offenkundig := .nein` die Folge vor dem Absehen prüfen, für `.offen`
die Geldbuße offen lassen.

**F5. NÖ: falsche Fundstellen im Dateikopf.** `NoeVergNG/Rechtsfolgen.lean` Z. 28 f. (Lesart zur freiwilligen
Bekanntmachung). § 17 Abs 9 NÖ hat keine Ziffern („Abs 9 Z 4“ gibt es nicht, offenbar aus der Tiroler Gliederung), und
Abs 8 nimmt die Abs 2 bis 7 aus, nicht „Abs 2 bis 6“. Zu nennen wäre Abs 9 (Satz über den verspäteten Antrag).

### Gate

**F6. Das Gate ist rot.**

* `python3 verify/hash_gate.py` schlägt fehl: 20 Normen ohne Hash in `ohne_grund`, erlaubt sind 13. Die sieben neuen Einträge
  in `stand/` ohne Hash: Wien §§ 8 und 33, OÖ §§ 2 und 16a, Tirol §§ 3 und 22, NÖ § 18.
* `python3 tools/stellen.py` auf die vier `Rechtsfolgen.lean`: 40/40 Absätze und 126/126 Sätze zugeordnet, aber 8 Fehler, weil
  für Wien § 33, OÖ § 16a, Tirol § 22 und NÖ § 18 kein Text im Zwischenspeicher liegt.

Behebung: `python3 tools/ris.py stand --hash-nachtragen` im erlaubten Zeitfenster (über `ris_gate.py`).

### Klasse 4: Kleinigkeiten

* **F7.** `widerrufUnwirksam` Tirol: `.widerrufOhneMitteilung` mit `konzession := true` gibt die Wertung weiter, § 3 Abs 4
  Z 3 spricht aber nur von Vergabeverfahren; die Konzession ist dort zu klären oder als Lesart zu nennen. `konzession` wird für
  Wien, OÖ und NÖ nicht gelesen, `nichtAufgehoben`/`teilweiseAufgehoben` für OÖ und NÖ nicht (Scheinparameter; ein Satz
  „unerheblich“ würde genügen).
* **F8.** `frage_oo_nichtig`: Die Antwort nennt als Ausnahme nur das Absehen, nicht § 16 Abs 4, 5 und 10. Der Befundeintrag
  sagt, im Unterschwellenbereich werde ein Vertrag nur bei offenkundig unzulässiger Vorgangsweise für nichtig erklärt; das
  trifft die Nichtigerklärung, der Leser sollte aber nicht schließen, dass sonst jede Aufhebung ausscheidet.
* **F9.** Wien: Der erste Geltungstag 12. 8. 2020 hat kein Beispiel (nur 11. 8. 2020 mit `none`). Für die
  Höchstmaß-Funktionen und den Widerruf (Tirol, NÖ) fehlen Stichtagsbeispiele.
* **F10.** Docstring von `nichtig_keine_geldbusse` (Z. 241) ist zirkulär formuliert.
* **F11.** `Vertragskern` bildet neben `LandesVergabe/Rechtsfolgen.lean` einen zweiten Kern für dasselbe Thema. Kein
  inhaltlicher Fehler, aber spätere Korrekturen (F1 bis F4) sind dann an zwei Stellen zu prüfen; das andere Modul wurde hier
  nicht darauf geprüft.

## 3. Rechtsprechung und Zitate

* `tools/zitate.py` auf die vier `Rechtsfolgen.lean`: OK.
* VwGH Ra 2017/04/0005, Ra 2015/04/0073 und Ra 2021/04/0012: ECLI und wiedergegebene Aussagen gegen die gespeicherten Volltexte
  geprüft, kein Fund.
* VwGH 2013/04/0046 (Zitat zur Höchstgrenze bei aufrecht erhaltenem Vertragsteil): Der vollständige Satz liegt nicht in den
  gespeicherten Quellen dieses Pakets (nur abgeschnitten in einem Protokoll); er steht wortgleich schon in
  `LandesVergabe/Rechtsfolgen.lean`. Nicht neu gegen das RIS geprüft.

## 4. Prüfblatt

* Als „ohne Wirkung“ bzw. „nein“ nachgelesen: OÖ § 16 Abs 8 (Bemessungsumstände), Tirol § 21 Abs 11 (Verwendung), NÖ § 17
  Abs 10 (Bemessungsumstände), Wien § 31 Abs 8 Satz 3 (Zahlungspflichtiger). Die Einstufung trägt.
* Die Zeile zu OÖ § 16 Abs 7 („Geldbuße nur beim Absehen, sonst offen“) passt nicht mehr zum Code, der auch bei teilweiser
  Aufhebung `.zuVerhaengen` liefert.
* Trefferzahlen der Rechtsprechungsabfragen an den gespeicherten Listen nachgezählt (Wien § 31: 4; Geldbuße Wien 0, Tirol 0,
  OÖ 1, NÖ 4; OÖ § 16: 0; TVNG 2018: 25; VwGH: 14): stimmen.

## 5. Nicht geprüft

Kein RIS-Zugriff (das Zeitfenster war geschlossen). Kein voller Build und nicht das ganze Gate; gelaufen sind `hash_gate.py`,
`stellen.py`, `zitate.py`, `stand_daten.py pruefen` (OK) und `hinweise.py` (keine Treffer in den neuen Dateien).

## Erledigung

| Befund | Was geschah |
|---|---|
| F1 | Behoben. `busseEntschieden` verhängt beim Tiroler Direktzuschlag die Geldbuße unmittelbar (§ 21 Abs 9 Z 3), unabhängig davon, was mit dem Vertrag geschieht. Die vier Gegenbeispiele ergeben `zuVerhaengen`, Beispiele im Tiroler Modul. |
| F2 | Behoben. `geldbusse` rechnet alle Ausgänge der offenen Wertungen und der beantragten Aufhebung für die Zukunft durch (`ausgaenge`, `einig`); `offen` nur, wenn sie sich unterscheiden oder der Text den Fall nicht regelt. |
| F3 | Behoben durch dieselbe Rechnung: Bei offener freiwilliger Bekanntmachung und verspätetem Antrag ist das Ergebnis `offen`. |
| F4 | Behoben. Ist die Vorgangsweise im Unterschwellenbereich nicht offenkundig unzulässig, macht ein Absehensantrag die Geldbuße nicht sicher (`offen`); die Folge für den Vertrag ist dann `nichtOffenkundig` statt `aufrecht`. |
| F5 | Behoben: Der Kopf des NÖ-Moduls nennt Abs 9 zweiter Satz und die Ausnahme der Abs 2 bis 7. |
| F6 | Die sieben Hashes sind nachgetragen und die fehlenden Texte für `tools/stellen.py` geholt; die Prüfung läuft ohne Fehler. |
| F7 | Tirol: Widerruf ohne Mitteilung bei einer Konzession ist `offen` (§ 3 Abs 4 Z 3 nennt nur Vergabeverfahren), als Lesart im Kopf. Unerheblichkeit ungelesener Parameter als Sätze: `widerruf_konzession_unerheblich`, `basis_ohne_rest`. |
| F8 | Antwort zu `frage_oo_nichtig` nennt die weiteren Ausnahmen; der Befundeintrag erwähnt die Aufhebung für die Zukunft. |
| F9 | Stichtagsbeispiele ergänzt: Wien erster Geltungstag, Tirol und NÖ für Widerruf und Höchstmaß. |
| F10 | Docstring neu gefasst. |
| F11 | Nicht geändert: Der bestehende Kern in `LandesVergabe/Rechtsfolgen.lean` gehört zu anderen Ländern und wurde in diesem Paket nicht geprüft. Offener Punkt. |
