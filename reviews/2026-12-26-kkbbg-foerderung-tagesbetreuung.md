# Review: K-KBBG Förderung, Tagesbetreuung, Kleingruppen, Personal (26. 12. 2026)

Gegenstand: `AustrianLawLean/KKBBG/{Foerderung,Tagesbetreuung,Personal}.lean`, `AustrianLawLean/Fragen/KKBBGFoerderung.lean`,
Prüfblatt. Vorgehen: zuerst Gesetzestext, Fragen ohne Antworten und Signaturen mit eigenen Antworten, danach der Code.
Nichts gebaut.

## Ergebnis

**Klasse 1: 4, Klasse 2: 6, Klasse 3: 5.**
Klasse 1: falsches Ergebnis oder falsche Antwort. Klasse 2: fehlende Voraussetzung oder Aussage, die der Code bzw. der Text nicht trägt.
Klasse 3: Unschärfe.

## Klasse 1

**1.1 Öffnungszeitenbonus ohne § 40 Abs 3.** `Foerderung.lean`, `bonus`, `bonusWochen`, `bonus_grenzen`.
§ 40 Abs 3 (`LKT40021373`, ab 1. 9. 2027): „§ 39 Abs. 3 ist sinngemäß anzuwenden.“ Der Kopf nennt das Inkrafttreten, `bonus`
hat aber weder Stichtag noch Kinderzahl, und „Nicht modelliert“ schweigt. Gegenbeispiel: Kindertagesstätten-Gruppe mit zehn Kindern,
45 Wochen, 40 Stunden, Faktor 58 Euro, im Kindergartenjahr 2027/28: Modell 6 960 Euro, nach dem Gesetz um ein Drittel weniger
(4 640 Euro); mit neun Kindern kein Bonus. Wie „sinngemäß“ für Kindergartengruppen wirkt, ist als offene Lesart zu führen.

**1.2 25 Kinder 2027/28: „Nein“ gilt nicht allgemein.** `Fragen`, `frage_zwei_fachkraefte_25`; `Personal.lean`, `fachkraefte_grenzen`.
§ 10 Abs 2 lit a Z 2 (`LKT40020077`): im Kindergartenjahr 2027/28 höchstens **23** Kinder. 25 Kinder sind nur möglich mit
Überziehung nach § 10 Abs 4 (23 + 2) oder mit Genehmigung nach § 10 Abs 5 (bis 27). Bei Überziehung bleiben die zwei nach § 11 Abs 6
außer Betracht: `fachkraefte 2027 .kindergarten 25 2 false = some 2`, die Antwort ist dann „Ja“. Nur im Fall des Abs 5 (oder bei
Kindern, die aus anderem Grund voll zählen) braucht es drei. Frage auf eine genehmigte Gruppengröße nach Abs 5 stellen oder 24 bzw. 23 Kinder
verwenden.

**1.3 Förderkindergarten ist ein Kindergarten.** `Foerderung.lean`, `mittelbareMinuten`, `mittelbare_beispiele`.
§ 1 Abs 2 lit b (`LKT40021367`): „Kindergärten: allgemeine und Förderkindergärten sowie alterserweiterte Kindergruppen“. § 36 Abs 2
lit g Z 1 („im Kindergarten“) gilt daher auch dort: 300 bzw. 150 Minuten, nicht `none`. Der Satz schreibt `none` fest.

**1.4 Ausbildung der Tagesmütter ohne Übergangsrecht.** `Tagesbetreuung.lean`, `ausbildungErfuellt`.
Art II Abs 6 LGBl. Nr. 63/2019 (in § 59 / `LKT40021380`): Wer die Ausbildung bei Inkrafttreten abgeschlossen hatte und drei Monate
Praxis nachweist, braucht das neue Praktikum nicht; ohne diese Praxis ist es „binnen zehn Jahren“ zu erbringen (also noch heute
offen). Gegenbeispiel: Bestandstagesmutter mit 320 Einheiten ohne Praktikum, `ausbildungErfuellt ⟨2027,1,1⟩ 320 0 .nein = some .nein`.
Weder Eingabe noch Kopf noch „Nicht modelliert“ nennen das (auch § 59 Abs 9 nicht).

## Klasse 2

**2.1 `entzugWegenSperre` prüft nicht, ob die Sperre noch besteht.** § 45 Abs 5 lit a: „mehr als sechs Monate **nicht aufgehoben**“.
Die Funktion rechnet nur Zeit: Eine nach zwei Monaten aufgehobene Sperre gibt im achten Monat `true`. Der Docstring („Die Sperre ist
mehr als sechs Monate nicht aufgehoben“) sagt mehr. Eingabe für die Aufhebung (Datum) ergänzen.

**2.2 Docstring von `fachkraefte` widerspricht dem Code.** `Personal.lean` Z. 85: „`kinder` ist die Zahl **ohne** die Überziehung“.
Der Code zieht `ueberzogen` von `kinder` ab, und `ueberziehung_ohne_personal` (`k + u`) bestätigt: `kinder` ist die Gesamtzahl **mit**
Überziehung. Wer dem Docstring folgt, zieht doppelt ab und bekommt zu wenige Fachkräfte.

**2.3 Freistellung ohne ihre Voraussetzung.** `freistellungMinuten`, `vertretungMinuten`. § 36 Abs 2 lit h gilt für die Leiterin,
„der auch Aufgaben nach § 11 Abs. 1 zweiter und dritter Satz obliegen“. Diese Voraussetzung fehlt als Eingabe und als Annahme.
§ 13 Abs 1 Satz 3 weist die Aufgaben nur „bis zu fünf Gruppen“ zu; die Stufe „sechs oder mehr Gruppen: zehn Stunden“ steht dazu in
Spannung (bei 6 Gruppen antwortet das Modell ohne Vorbehalt `some 600`).

**2.4 § 36 Abs 1 (nur öffentliche Einrichtungen) kommt nirgends vor.** `elternbeitragsersatz`, `zuschuss…`, `bonus`, die Fragen.
Gefördert werden „öffentliche Kindergärten oder öffentliche Kindertagesstätten“ (private nur herangezogen, § 1 Abs 2 lit l, § 36 Abs 3).
Ein privater Kindergarten ohne Heranziehung bekommt nach dem Modell `some 11900`. Weder Kopf noch „Nicht modelliert“ noch Frage nennen
die Voraussetzung (Abs 1 fehlt in der Liste).

**2.5 Übergangsrecht der Förderung.** `Foerderung.lean`, „Geltungsbeginn“. Art II Abs 13 LGBl. Nr. 13/2023: Ohne Antrag nach Abs 11 läuft
die alte Förderung „bis längstens 31. Dezember 2026“ weiter; das Modell gibt 2025 und 2026 für jede Trägerin die neuen Beträge. Dazu:
Der Satz „Vor dem jeweiligen Beginn antwortet das Modell mit `none`“ (Z. 42) ist falsch: `bonus`, `grundbetrag`, `kindergartensatzAb`,
`oeffnungGenuegt`, `mittelbareMinuten`, `freistellungMinuten`, `nachsichtErlaubt`, alle Hortfunktionen und beide Fristfunktionen kennen
keinen Beginn.

**2.6 Rundungsrichtung falsch beschrieben.** `Foerderung.lean` Z. 62: „das Modell rundet den verbleibenden Betrag ab“.
In `hortTeilbetraege` wird der **Abzug** abgerundet, der Rest also aufgerundet: 2 752 204 − ⌊917 401,33⌋ = 1 834 803, exakt sind es
1 834 802,67. Ebenso `nachRuhen` (101 ergibt 51). Nur `nachKinderzahl` rundet den Rest ab.

## Klasse 3

**3.1** `beitragZulaessig` gibt `true`, ohne § 36 Abs 5 bzw. §§ 50 Abs 3 lit c, 51 Abs 3 lit c, 51d Abs 3 lit c (Verordnung bestimmt die
zulässigen Zusatzleistungen und Höchstbeträge). Der Name sagt „zulässig“. „Nicht modelliert“ nennt nur „Förderhöhen“.

**3.2** Stillschweigend nicht modelliert: § 50 Abs 2 lit a, b, d (u. a. selbständige Tätigkeit), § 51d Abs 2 lit a, b, d (Entlohnung),
§ 51a Abs 1 Satz 2 (vier Monate auch für Kleingruppen), § 41 Abs 5 (Bonusantrag bis 30. Juni, Auszahlung September),
§ 57 Abs 1 lit h mit Abs 2 (Meldung nach § 45 Abs 4, bis 300 Euro).

**3.3** `nachKinderzahl` wendet § 39 Abs 3 ab Stichtag 1. 9. 2027 an. Der Zuschuss steht „pro Gruppe und Kalenderjahr“; wie die Kürzung
im Kalenderjahr 2027 wirkt, ist eine nicht gekennzeichnete Lesart. `frage_zehn_kinder` lässt „zu Beginn des Kindergartenjahres“ weg.

**3.4** Fristen §§ 41 Abs 1, 42d Abs 6: Förderung in Privatwirtschaftsverwaltung; das AVG und das EuFrÜb als Alternativen sind nicht die
naheliegende Regel (§ 903 ABGB). Für die gezeigten Tage ändert sich nichts; die Lesart im Kopf nennt § 903 nicht.

**3.5** Befund „Eine Entscheidungsfrist ohne Folge“ (`Tagesbetreuung.lean` Z. 53): Die Überschrift sagt mehr als der Text darunter; die
allgemeine Säumnisregel wurde nicht geprüft. `entzugWegenUntaetigkeit` zählt ganze Monate: zwei Jahre und ein Tag gelten als „nicht mehr
als zwei Jahre“ (Lesart genannt, Grenze aber nach dem Text überschritten).

## Eigene Antworten (vor dem Lesen des Codes)

| Frage | eigene Antwort | Vergleich |
|---|---|---|
| Anmeldung 20. 2. | Nein, halb (59,50); der 15. selbst kürzt nicht | gleich (2.4) |
| 19 Stunden | Nein, immer Hälfte des kurzen Betrags | gleich |
| § 42b neben § 37 | Nein | gleich |
| 65 Stunden | Nein | gleich |
| 51./52. Woche | Nein | gleich (1.1) |
| zehn Kinder ab 9/2027 | gekürzt um ein Drittel, gemessen zu Beginn des Jahres | gleich (3.3) |
| Antrag 1. 7. 2027 | zu spät | gleich |
| Hort, 14 Meldungen | offen | gleich |
| 30 Monate Karenzgeld | kein Entzug nach lit b | gleich |
| sieben Kinder | nicht zu bewilligen | gleich |
| Sperre ohne Bewilligung | Abs 2 nennt nichts | gleich |
| Sexualdelikt | verneinen | gleich |
| 25 Kinder 2027/28 | hängt davon ab (23er-Grenze, Überziehung) | **abweichend (1.2)** |
| zwei unter Dreijährige | wie Kindergarten | gleich |

Grenzfälle 15./16., 19/20 Stunden, 31. 8./1. 9. 2027, dritter Geburtstag am 1. eines Monats (Kindergartensatz ab dem nächsten
Monatsersten): wie im Modell.

## Prüfblatt

* **§ 13 „no effect“ ist falsch:** Abs 1 Satz 3 bestimmt, wem die Aufgaben nach § 11 Abs 1 obliegen, und damit die Voraussetzung von
  § 36 Abs 2 lit h (2.3).
* **§ 42 „no effect“** bestätigt (Ermessen, Abs 3: kein Anspruch).
* **§ 57 „no effect hier“** für die modellierten Ergebnisse vertretbar; lit h knüpft aber eine Strafe an § 45 Abs 4 (3.2).
* §§ 51b und 51c fehlen in Tabelle 1.
* Wiederholte Abfragen: `K-KBBG §36` (LVwG) 0, `K-KBBG §42d` (VwGH) 0, Suchwort `K-KBBG` in Entscheidungstexten (LVwG, VwGH) 0.
  Zusätzlich der alte Kurztitel `K-KBG` (LVwG, VwGH): 0. Das Prüfblatt nennt diese Suche unter dem alten Namen nicht.

## Erledigung

Jeder Fund wurde gegen den Gesetzestext geprüft; alle treffen zu.

| Fund | Erledigung |
|---|---|
| 1.1 § 40 Abs 3 | `Foerderung.bonusNachKinderzahl` mit Satz `bonusNachKinderzahl_grenzen`; Kindergartengruppen unter elf Kindern `none`; Lesart im Kopf. |
| 1.2 25 Kinder | Frage ersetzt durch `frage_eine_fachkraft_13`; der Docstring von `fachkraefte` sagt, dass § 10 nicht geprüft wird. |
| 1.3 Förderkindergarten | `mittelbareMinuten` wie Kindergarten; `mittelbare_beispiele` berichtigt. |
| 1.4 Übergang Tagesmütter | `ausbildungErfuellt` mit `altausbildung` und `praxisMonate` (Art. II Abs. 6 LGBl. Nr. 63/2019); 2029 `offen`; § 59 Abs 9 als nicht modelliert genannt. |
| 2.1 Aufhebung der Sperre | `entzugWegenSperre` nimmt den Tag der Aufhebung. |
| 2.2 Docstring `fachkraefte` | berichtigt: `kinder` ist die Gesamtzahl. |
| 2.3 Leiterin | `freistellungMinuten` und `vertretungMinuten` mit `mitGruppenaufgaben`; Spannung zu § 13 Abs 1 im Docstring genannt. |
| 2.4 nur öffentliche Einrichtungen | Lesart im Kopf und Hinweis im Fragenmodul. |
| 2.5 Geltungsbeginn | Satz eingeschränkt; Art. II Abs. 13 LGBl. Nr. 13/2023 genannt. |
| 2.6 Rundung | Kopf berichtigt. |
| 3.1 `beitragZulaessig` | Docstring: prüft nur die Obergrenze der Kosten. |
| 3.2 nicht Modelliertes | §§ 41 Abs 5, 50, 51a, 51d, 57 lit h in den Köpfen genannt. |
| 3.3 Kalenderjahr | Lesart im Kopf; `frage_zehn_kinder` nennt den Beginn des Kindergartenjahres. |
| 3.4 Fristen | zivilrechtliche Voreinstellung (`Fristfunktion.zivilrecht`) in `antragRechtzeitig` und `hortAntragRechtzeitig`. |
| 3.5 Überschrift, zwei Jahre | Überschrift „Entscheidungsfrist“; `entzugWegenUntaetigkeit` rechnet mit Daten nach dem Jahrestag. |

Zur Fundstelle: `LKT40021380` ist Anlage 1 zum K-KBBG (nicht § 59, `LKT40015292`); im Kopf von `Personal.lean` berichtigt.

Das Prüfblatt wurde zu § 13 und §§ 51b, 51c ergänzt.
