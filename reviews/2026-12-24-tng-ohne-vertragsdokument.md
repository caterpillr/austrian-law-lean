# Review: TNG 2011, Rücktrittsfrist ohne Vertragsdokument (§ 8 Abs 2, #833)

Gegenstand: `TNG/OhneDokument.lean`, `Fragen/TimesharingDokument.lean` und die Ergänzung im Kopf von `TNG/Ruecktritt.lean`. Zuerst eigene
Antworten aus §§ 6, 8, 9, 19 TNG 2011, Art 6 RL 2008/122/EG und ErläutRV 1028 BlgNR XXIV. GP (zu §§ 8, 9), dann Vergleich mit dem Code.
Geprüft wurde der Änderungstext; Lean nicht gebaut.

## Eigene Antworten (vor dem Vergleich)

* Abschluss 10. 7. 2027, Informationen erhalten, nie Vertragsdokument und Formblatt. Zählt die Kappe des § 9 Abs 2 ab dem Abschluss: am
  20. 7. 2027 und 24. 7. 2028 (Montag) ist der Rücktritt möglich, am 25. 7. 2028 und 15. 1. 2030 erloschen. Wartet der Zeitpunkt des § 8
  Abs 2 auf das Dokument: an allen vier Tagen möglich. Zusammen: ja, ja, offen, offen.
* Vertrag vom 22. 2. 2011: TNG 2011 nicht anwendbar (§ 19).
* Dokument erst am 1. 9. 2029: nach § 8 Abs 2 Z 2 beginnt die Frist an diesem Tag (Ende frühestens 15. 9. 2029, Samstag). Wer ab dem Abschluss
  zählt, muss aber entscheiden, ob das am 25. 7. 2028 erloschene Recht wieder auflebt; § 9 Abs 2 Satz 2 („kann … nicht mehr ausgeübt werden“)
  spricht dagegen.

Das Modell stimmt bei den ersten beiden Punkten überein (`ohneDokument_beispiel`). Beim dritten siehe Fund 1.

**Ergebnis:** Kein Fund der Klasse 1. Ein Fund der Klasse 2, drei der Klasse 3, zwei der Klasse 4.

## Funde

1. **Klasse 2, Wiederaufleben behauptet und zugleich offen gelassen (Kopf, `spaetere_aushaendigung_oeffnet`, Modultabelle).** Der Kopf sagt: „In
   beiden Lesarten gilt: Wird das Dokument später ausgehändigt, … die Frist endet frühestens 14 Tage danach“, ein erreichtes Ende der Lesart
   `abschluss` sei „nur endgültig, wenn das Dokument nie kommt“. Der Docstring sagt „gleich wie viel Zeit seit dem Abschluss vergangen ist“, der
   Satzname sagt „öffnet“. Zwei Sätze weiter und unter „Nicht modelliert“ steht dagegen, ob das erloschene Recht wieder auflebt, sei offen und
   nicht modelliert. Modelliert ist genau die eine Antwort (Wiederaufleben). Außerdem kommt `DokumentLesart` im Satz nicht vor: Er vergleicht
   `endeGetrennt` und `endeKumulativ` (die Lesarten zu § 9) für eine Fristlage mit ersetztem `dokument`. „In beiden Lesarten“ ist für die beiden
   Dokument-Lesarten nicht bewiesen. Fall: Abschluss 10. 7. 2027, Kappe am 24. 7. 2028 abgelaufen, Dokument am 1. 9. 2029: Nach § 9 Abs 2 Satz 2
   kann das Recht nicht mehr ausgeübt werden, der Satz gibt Ende ab 15. 9. 2029. Vorschlag: Im Kopf, im Docstring und im Namen sagen, dass der Satz
   nur § 8 Abs 2 Z 2 wörtlich rechnet (Lesart mit Wiederaufleben, Gegenlesart § 9 Abs 2 Satz 2), „In beiden Lesarten gilt“ und „daher nur
   endgültig“ streichen, und den Satz nicht als Schlüsselsatz der Modultabelle führen. Das Verhalten stammt aus `Fristlage.beginnDatum`; die neue
   Prosa macht daraus eine Aussage.
2. **Klasse 3, Tauschvertrag nach § 8 Abs 3 übergangen (`standOhneDokument`, `ohneDokument_laeuft_bis_14`, „Nicht modelliert“).** Für einen
   gleichzeitig angebotenen Tauschsystemvertrag ist allein der Teilzeitnutzungsvertrag maßgeblich (in `TNG/Ruecktritt.lean`:
   `tausch_folgt_teilzeit`). Das neue Modul rechnet ab `l.abschluss` und sagt nirgends, dass `abschluss` dann der des Teilzeitvertrags ist.
   Fall: Teilzeitvertrag am 10. 7. 2027 samt Informationen, Formblatt und Dokument; der gleichzeitig angebotene Tauschvertrag wird am 1. 8. 2027
   unterschrieben, sein eigenes Dokument fehlt. `standOhneDokument .tauschsystem` mit `abschluss := ⟨2027, 8, 1⟩` gibt am 10. 8. 2027
   `some .laeuft`; nach § 8 Abs 3 ist die einheitliche Frist seit Ende Juli 2027 vorbei. „Für jeden Vertrag unter dem TNG 2011“ sagt also zu
   viel. Vorschlag: Docstring von `Lage833.abschluss` und Kopf („Nicht modelliert“) ergänzen.
3. **Klasse 3, Lesarten einseitig belegt (Kopf `## Materialien und Richtlinie`, `## Was daraus folgt`).** Aus den Erläuterungen zu § 9 fehlt der
   stärkste Anhalt für die Lesart `abschluss`: die Verlängerung ist mit einer Obergrenze verbunden, ‚ab der das Rücktrittsrecht dann trotz
   Vorliegens des jeweiligen Mangels erlischt‘, und die Frist wird bei fehlendem Formblatt ‚um maximal ein Jahr verlängert‘. Zitiert ist aus
   diesem Absatz vor allem ‚dass die Rücktrittsfrist nicht zu laufen beginnt‘, was nach der Gegenlesart klingt. Auch Art 6 Abs 3 der Richtlinie
   (die Kappen selbst, gezählt ab dem ‚in Absatz 2 dieses Artikels genannten Tag‘) fehlt. Vorschlag: beides ergänzen und je Lesart sagen, was
   für sie spricht. Eine weitere Lesart neben den zweien und dem im Kopf genannten Nicht-Wiederaufleben wurde nicht gefunden.
4. **Klasse 3, Definitionsentfaltung als Befund (`ohneDokument_nie_abgelaufen`).** `standOhneDokument` kann nach seiner Definition nur `laeuft`
   oder `offen` liefern, und `standNach .wartetAufDokument` ist konstant `laeuft`. Der Satz (ebenso `ohneDokument_laeuft_gdw`) entfaltet nur diese
   Wahl, steht aber unter „Befunde“ und in der Modultabelle und ist nicht als ausgewiesen gekennzeichnet (AGENTS.md, Kernlogik-Regeln). Vorschlag:
   kennzeichnen, aus der Modultabelle nehmen; im Befund sagen, dass „nie abgelaufen“ eine Modellentscheidung ist.
5. **Klasse 4, „läuft noch nicht“ gegen `Stand.laeuft`.** Kopf und `frage_ohne_dokument_spaet` sagen, in der Lesart `wartetAufDokument` laufe die
   Frist noch gar nicht; das Modell gibt `.laeuft` („Die Frist läuft noch“). Gemeint ist: Ein Rücktritt ist möglich. Das beruht auf der in
   `TNG/Ruecktritt.lean` als nicht belegt ausgewiesenen Lesart, dass auch ein Absenden vor Fristbeginn zählt. Vorschlag: im Docstring von
   `DokumentLesart.wartetAufDokument` sagen.
6. **Klasse 4, Antworttext der zweiten Frage.** „Gericht oder Materialien, die das ausdrücklich entscheiden, sind nicht bekannt“: Der Kopf sagt,
   dass Unionsrechtsprechung zu Art 6 nicht gesucht wurde. Die Frage sollte das nicht weiter fassen („österreichisches Gericht“).

## Nachgelesen

* Zitate in ‚…‘ aus den Erläuterungen (zu §§ 8, 9) und aus Art 6 Abs 2 der Richtlinie sowie das Zitat von § 8 Abs 2 stimmen im Wortlaut.
* Prüfblatt: §§ 10, 12, 16 und 17 (`NOR40126623`, `…625`, `…629`, `…630`) gelesen; „ohne Wirkung“ auf den Stand der Frist trifft zu. § 12 Abs 1
  knüpft die Fälligkeit an das Ende der Frist (Rechtsfolge, kein Fristlauf); § 16 hat eine eigene Frist für die Kündigung, nicht für den Rücktritt.
  Die Grenztage stimmen (10. 7. 2027 Samstag, 24. 7. 2028 Montag).
* „Keine Entscheidung gefunden“: gedeckt durch die im Kopf von `TNG/Begriffe.lean` aufgezählten Abfragen vom 11. 12. 2026 (§§ 8 bis 12,
  Suchwörter, VwGH). Die eigene Wiederholung („TNG §8“, Justiz) war nicht möglich: Das RIS-Fenster war geschlossen, nichts abgerufen.

## Erledigung

| Befund | Was geschah |
|---|---|
| 1 Wiederaufleben | Satz in `spaetere_aushaendigung_wortlaut` umbenannt, als Rechnung nach dem Wortlaut der Z 2 bezeichnet, Gegenlesart im Kopf von `TNG/OhneDokument.lean` genannt, aus der Modultabelle genommen. |
| 2 § 8 Abs 3 | `Lage833.gleichzeitigAngeboten` ergänzt (ohne Voreinstellung); `standOhneDokument` gibt für gleichzeitig angebotene Tauschsystemverträge `none`, Beispiel in `ohneDokument_beispiel`. |
| 3 Belege einseitig | Erläuterungen zu § 9 (Obergrenze erlischt, um maximal ein Jahr) und Art 6 Abs 3 der Richtlinie im Kopf ergänzt. |
| 4 Definitionssätze | `ohneDokument_nie_abgelaufen` und `ohneDokument_laeuft_gdw` als ausgewiesen gekennzeichnet, aus der Modultabelle genommen. |
| 5 Absenden vor Fristbeginn | Lesart im Kopf und in der Antwort der Frage genannt. |
| 6 „nicht bekannt“ | Antwort nennt die österreichischen Gerichte und die nicht gesuchte Unionsrechtsprechung. |
