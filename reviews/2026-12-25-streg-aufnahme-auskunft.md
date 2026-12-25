# Semantisches Review vom 25. Dezember 2026: StRegG Aufnahme, Auskunft, Löschung

Reviewer: ein KI-Modell, unabhängig vom Autor. Geprüft nach `.agents/skills/semantische-pruefung/SKILL.md`. Inoffiziell, keine Rechtsauskunft.

## Gegenstand

`AustrianLawLean/StRegG/Aufnahme.lean`, `Auskunft.lean`, `Loeschung.lean`, `AustrianLawLean/Fragen/StrafregisterAuskunft.lean`.

## Prüfumfang

* Zuerst Gesetzestext (StRegG, geltende und frühere Fassungen), Fragentexte und Signaturen gelesen und Antworten und Grenztage notiert, dann
  mit dem Modell verglichen.
* `tools/zitate.py` für die drei Module: ohne Fehler. Kein Bau, keine Lean-Gegenproben; die Gegenbeispiele sind aus den Definitionen von Hand
  gerechnet.
* Prüfblatt, Stichprobe: §§ 3, 4 und 5 neu gelesen. Die Einordnung ‚ohne Wirkung‘ trägt (§ 3 Abs 2a, die Meldeabfrage, ist als nicht
  modelliert ausgewiesen).
* Rechtsprechung: Abfrage „StRegG §2“ (Justiz) wiederholt, 4 Treffer wie angegeben; RS0087208 und RS0087204 stimmen wörtlich. Die zitierten
  VwGH-Rechtssätze wurden nicht nachgelesen.
* § 2 in der Fassung vom 1. November 2025 ist die neue (`NOR40270695`); der Stichtag in `aufnahme` passt.

**Funde: Klasse 1 (falsches Ergebnis): 3, Klasse 2: 5, Klasse 3: 2, Klasse 4: 6.**

## Klasse 1: Falsche Ergebnisse

**1.1 § 13b Abs 1: Resttage werden nie zum Jahr gezählt**
`Loeschung.lean`, `Dauer.plus`, `Dauer.hoechstensEinJahr`, `alsNachgesehen`.
Bei weniger als 12 Monaten ist das Ergebnis immer `true`, gleich wie viele Tage dazukommen. `freiheit := ⟨0, 0⟩`,
`ersatzfreiheit := ⟨0, 400⟩` (400 Tage) gilt als nachgesehen, ebenso `⟨11, 0⟩` plus `⟨0, 90⟩`. Beides übersteigt ein Jahr.
Ersatzfreiheitsstrafen stehen regelmäßig in Tagen. Der Kommentar „Bis zu 30 Resttage“ wird nirgends erzwungen.
Vorschlag: Bei `monate < 12` und Tagen, die mit den Monaten über ein Jahr reichen können, nicht `true` liefern (`Wertung` oder `Option`,
Umrechnung als Lesart); mindestens `12 * 30`-Grenze ablehnen und Gegenbeispiele ergänzen.

**1.2 § 9 Abs 1: Gekennzeichnete Verurteilungen fehlen angeblich in der allgemeinen Auskunft**
`Auskunft.lean`, `Daten`, `umfasst9`, `auskunft9_ohne_sonderdaten`.
`umfasst9 .gekennzeichnet1a = false` und `umfasst9 .gekennzeichnet1b = false`. Nach § 2 Abs 1a und 1b sind das Verurteilungen, „die nach
Abs. 1 Z 1 bis 3 in das Strafregister aufgenommen wurden“; § 9 Abs 1 gibt Auskunft über Z 1 bis 6, also auch über sie (Tilgung,
§ 6 TilgG und § 11 vorbehalten). Die Kennzeichnung nimmt nichts aus § 9 heraus. Der Docstring („noch die Kennzeichnung“) legt das Gegenteil
nahe, der Satz selbst nennt nur Z 7, 7a und 8.
Vorschlag: `umfasst9 d = (d == .z1bis6 || d == .gekennzeichnet1a || d == .gekennzeichnet1b)`, Docstring auf ‚die Kennzeichnung selbst wird
hier nicht behandelt‘ kürzen.

**1.3 § 11 Abs 1: Am Tag vor dem 90. Geburtstag „offen“**
`Auskunft.lean`, `gesperrt`, Abschnitt „Lesarten“, Beispiel `⟨2026, 3, 9⟩`.
Geburt 10. 3. 1936, Stichtag 9. 3. 2026: `offen`. Nach keiner der genannten Entscheidungen ist das Lebensjahr an diesem Tag schon vollendet.
VwGH 95/08/0240 sagt ‚mit Ablauf des Vortags‘, das ist der Beginn des 10. 3. (so auch `Grundlagen/Lebensalter.lean`). 84/03/0354 sagt
‚erst mit Ende des Geburtstags‘. Strittig ist also der Geburtstag (10. 3.), den das Modell ohne Vorbehalt mit `ja` beantwortet.
`vollendetBisAblauf` ist für Fristen ‚bis zum Tag d‘ gedacht. Der Zweig für Verstorbene hat denselben Fehler.
Vorschlag: Vortag `nein`; am Geburtstag entweder `offen` (`vollendetAmAnfang` und nicht `vollendetNachAblauf`) oder `ja` mit ausdrücklicher
Lesart nach § 903 ABGB; Lesart und Beispiele nachziehen.

## Klasse 2: Sachliche Widersprüche

**2.1 § 2 Abs 1 Z 8 fehlt: „Kommt das ins Strafregister? Nein.“**
`Fragen/StrafregisterAuskunft.lean`, `frage_auslandsurteil_ohne_bezug`; `Aufnahme.lean`, `Eintrag.keiner`, `aufnahmeNachWortlaut`,
`ausland_ohne_bezug_nicht_aufgenommen`, „Nicht modelliert“.
Z 8 nimmt Tätigkeitsverbote auf, die „gemäß vergleichbarer Bestimmungen anderer Mitgliedstaaten der Europäischen Union oder des
Vereinigten Königreichs ausgesprochen“ wurden, ohne Staatsbürgerschaft oder Wohnsitz zu verlangen. Ein Urteil aus einem EU-Staat mit
solchem Verbot kommt also auch ohne Österreichbezug ins Register. „Nicht modelliert“ nennt nur „Z 4 bis 7a“; Z 8 steht nirgends.
Vorschlag: Frage auf ‚Urteil ohne Tätigkeitsverbot‘ einschränken, Satz und `keiner` als ‚keine der Z 1 bis 3 und 9‘ fassen, Z 8 unter
„Nicht modelliert“ nennen.

**2.2 § 9d: Vereinigtes Königreich bekommt ein festes Nein**
`Auskunft.lean`, `auskunft9d`, `sonderauskunft_trennung`.
`auskunft9d … (.auslandStrafverfahren true) = some false`. Z 6 nennt nur EU-Staaten, aber Z 7 erfasst „anderen ausländischen Gerichten,
Staatsanwaltschaften und Sicherheitsbehörden in Strafverfahren“ nach Kapitel V DSGVO, also auch britische. Das steht nur im Docstring
(„als Eingabe `drittlandStrafverfahren`“); der Konstruktor für das Vereinigte Königreich selbst antwortet falsch, und der Satz sagt, es stehe
„nur in 9a“.
Vorschlag: `auslandStrafverfahren` um `kapitelV` ergänzen (bei UK entscheidet es für 9d) oder für `vk = true` `none` liefern.

**2.3 § 13b Abs 1: teilweise vollstreckte Strafen**
`Loeschung.lean`, `Altstrafe.zumStichzeitpunktUnvollstreckt`, `alsNachgesehen`.
Der Text sagt „soweit sie … nicht vollstreckt sind“: Auch der unvollstreckte Rest gilt als nachgesehen. Ein `Bool` kennt nur ganz oder gar
nicht; acht Monate, davon drei verbüßt, ergeben mit `false` „nicht nachgesehen“. Unter „Lesarten“ und „Nicht modelliert“ steht dazu nichts.
Vorschlag: Eingabe als ‚zumindest teilweise unvollstreckt‘ fassen und `alsNachgesehen` als ‚der unvollstreckte Teil‘ benennen.

**2.4 § 9b Abs 2: Rückfrage zur Identität**
`Auskunft.lean`, `rechtzeitig`, `Ersuchen.anhang9b`.
Braucht die Landespolizeidirektion weitere Informationen, ist die Auskunft „innerhalb von zehn Arbeitstagen nach Erhalt der weiteren
Informationen“ zu erteilen. `rechtzeitig … .anhang9b 15 = some false`, auch wenn die Informationen erst vor fünf Arbeitstagen kamen. Der Fall
fehlt unter „Nicht modelliert“.
Vorschlag: Eingabe ‚Arbeitstage seit Eingang der weiteren Informationen‘ (`Option Nat`) oder die Annahme ‚ohne Rückfrage‘ im Docstring und
unter „Nicht modelliert“.

**2.5 § 10a Abs 2: Verspätete Antwort**
`Auskunft.lean`, `keineAntwortMitzuteilen`, `reaktion_keine_mitteilung`.
Die Pflicht entsteht, wenn „innerhalb von zwei Monaten“ keine Reaktion erfolgt. Der Parameter `reaktion` sagt nicht, wann. Kommt die Antwort
nach drei Monaten, liefert `reaktion = true` `some false`, obwohl die Frist ohne Reaktion verstrichen ist. Der Satz „Mit einer Reaktion … ist
nie mitzuteilen“ ist zu weit.
Vorschlag: `reaktionInnerhalbDerFrist` oder `Option Datum` als Reaktionstag, Satz und Beispiele anpassen.

## Klasse 3: Überzogene Behauptungen

**3.1 `frage_aufforderung_noetig`: „Kann ich … beantragen? Nein.“**
Der Text sagt nur, dass die Aufforderung anzuschließen ist; eine Rechtsfolge nennt er nicht (so auch die Antwort und „Lesarten“). Ein „Nein“
auf die Frage nach dem Beantragen ist nicht bewiesen; der Satz zeigt nur `aufforderungNoetig … = some true`.
Vorschlag: Frage ‚Muss ich dem Antrag ein Schreiben des Vereins beilegen?‘, Antwort „Ja“.

**3.2 § 2 Abs 1a und 1b: offen wird zu „nicht gekennzeichnet“**
`Aufnahme.lean`, `kennzeichnung1a`, `kennzeichnung1b`. `kennzeichnung1a .offen .sexualdelikt = false`: Eine offene Art-6-Wertung erscheint als
festes Nein.
Vorschlag: `Option Bool` oder `Wertung` als Ergebnis.

## Klasse 4: Kleinere Unschärfen

* 4.1 `ausland_mitteilung_loescht`: „ab dem Geltungstag der Regel“, bewiesen erst ab 1. 11. 2025 (für die EU gilt die Regel seit
  27. 4. 2012); die Hypothese `h2` folgt aus `h`.
* 4.2 `beschraenkungDesParagraphen10Abs3Gilt`: § 10b Abs 1 verweist nur auf den Ablehnungsgrund in „§ 10 Abs. 3 zweiter Satz“ (Fahndung), nicht
  auf den ganzen Abs 3. Der Docstring verspricht zudem Inhaltsbeschränkungen, die die Funktion nicht liefert.
* 4.3 `frage_eid_zustaendigkeit`: Die Frage nennt nur „E-ID online“; § 10 Abs 2a verlangt auch die vom Verantwortlichen eingerichtete
  Infrastruktur (im Satz mit `true` angenommen). In die Frage aufnehmen.
* 4.4 `litB`: Eine Geldstrafe (0 Monate) gilt als „zu nicht mehr als fünf Jahren Freiheitsstrafe“. Vertretbar, aber als Lesart zu nennen.
* 4.5 `aufforderungGenuegt .normal` prüft Schriftform und Tätigkeit, obwohl keine Aufforderung verlangt ist; ein Ergebnis `false` hat dort keine
  Bedeutung.
* 4.6 `Auskunft.inland_immer`: „erhält … immer Auskunft“ gilt für den Anspruch dem Grunde nach; den Inhalt begrenzen § 6 TilgG und § 11.

## Erledigung

| Fund | Erledigung |
|---|---|
| 1.1 | `Dauer.hoechstensEinJahr` ist jetzt eine `Wertung` (ja, nein, offen bei Resttagen, die je nach Monatslänge darüber oder darunter liegen); Beispiele für 11 Monate 28, 31, 32 Tage und 400 Tage. |
| 1.2 | `umfasst9` enthält die nach Abs 1a und 1b gekennzeichneten Verurteilungen. |
| 1.3 | `gesperrt`: am 90. Geburtstag `offen`, am Vortag `nein`, ab dem Tag danach `ja`; Verstorbene ebenso; Lesart und Beispiele nachgezogen. |
| 2.1 | Neu `verbotAufnahme` (§ 2 Abs 1 Z 8) mit Zitat; Antwort der Frage zum Auslandsurteil auf die Verurteilung eingeschränkt und Z 8 genannt. |
| 2.2 | `auskunft9d` führt das Vereinigte Königreich über Z 7 (Kapitel V als Eingabe). |
| 2.3 | `Vollzug` (nicht, teilweise, ganz); `alsNachgesehen` gibt bei teilweisem Vollzug den nicht vollstreckten Teil. |
| 2.4 | `rechtzeitig` zählt beim Anhang nach Rückfrage ab Erhalt der weiteren Informationen. |
| 2.5 | `keineAntwortMitzuteilen` nimmt den Tag der Reaktion; eine verspätete ändert nichts. Satz auf Reaktion innerhalb der Frist eingeschränkt. |
| 3.1 | Frage lautet jetzt, ob das Schreiben beizulegen ist. |
| 3.2 | `kennzeichnung1a`/`1b` geben bei offenem Eintrag `none`. |
| 4.1 | `ausland_mitteilung_loescht` mit dem Geltungstag je Staat, überflüssige Voraussetzung entfällt. |
| 4.2 | Funktion heißt `fahndungsAblehnungGilt`, Docstring auf den zweiten Satz beschränkt. |
| 4.3 | Frage nennt die eingerichtete Infrastruktur. |
| 4.4 | Lesart (Geldstrafe) im Docstring von `litB`. |
| 4.5 | `aufforderungGenuegt .normal` ist `none`. |
| 4.6 | Docstring von `inland_immer` (Auskunft) begrenzt auf den Anspruch dem Grunde nach. |
| Befund auf der Startseite | Über die Übergabedatei eingetragen. |
