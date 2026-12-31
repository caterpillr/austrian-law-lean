# Review: DVG-Dienstrechtsmandat und EU-VollstrAHG (29. 12. 2026)

Geprüft gegen die Nachtabrufe (DVG, EU-VollstrAHG, DVG-Rechtssätze). Kein Build, kein RIS. Schritt 1 war nicht blind: Modulköpfe und Satz-Docstrings waren mit sichtbar. Pfade unter `AustrianLawLean/`.

## Klasse 1 (falsches Ergebnis oder fehlende Bedingung)
1. `DVG.nichtigkeitRechtzeitig`: § 13 Abs 4 „längstens jedoch innerhalb von zehn Jahren seit der Erlassung“. Der Code nimmt früheres Ende = `ja`, dazwischen `offen`, `nein` erst nach dem SPÄTEREN. Endet „Kenntnis + 1 Jahr“ nach „Erlassung + 10 Jahre“, ist das Ergebnis nach zehn Jahren `offen` statt `nein`. Beispiel: Erlassung 2. 3. 2010, Kenntnis 3. 3. 2025, Tag 2. 6. 2025 → `offen`. Fix: nach Erlassung+10 immer `nein`; `offen` höchstens zwischen Kenntnis+1 und Erlassung+10. Kein Satz deckt den Fall.
2. `Fragen.frage_aufhebung` („Die Dienstbehörde … Darf sie ihn … aufheben“ → „Ja“): § 13 Abs 2 gibt die Zuständigkeit der obersten Dienstbehörde; die nachgeordnete darf nur nach § 68 Abs 2 AVG, „ausgenommen in den Fällen des Abs. 1“. Gerade in diesem Fall darf eine nachgeordnete Dienstbehörde nicht. Antwort und Modultext nennen das nicht.
3. `EUVollstrAHG.nichtVerpflichtetZehnJahre`: § 15 Abs 2 „In diesen Fällen ist die ersuchte Behörde allerdings nicht verpflichtet …“. Der Plural steht nach Anfechtung UND Aufschub. Der Code verlangt `aufschub`; bei angefochtenem, über zehn Jahre altem Anspruch ohne Aufschub liefert er `nein` (= verpflichtet). Entweder Anfechtung als Eingabe oder `offen`; die enge Lesart ist nicht belegt.
4. `DVG.vorstellungRechtzeitig`, `frage_vorstellung` („Am 17. März ist es zu spät“): § 6 „Auch die Tage des Laufes des Dienstweges werden in den Fristenlauf nicht eingerechnet.“ Weder Eingabe noch Annahme; bei Einbringung im Dienstweg wird `nein` falsch. Auch der Postlauf (§ 33 Abs 3 AVG, hier nicht nachgelesen) ist nicht als Annahme genannt; `eingang` sagt nicht, was zählt.
5. `DVG.mandatAusserKraft`, `frage_mandat_ausser_kraft`: § 9 Abs 4 setzt eine Vorstellung nach Abs 3 („binnen zwei Wochen“) voraus. Die Funktion prüft Rechtzeitigkeit und Zulässigkeit nicht und gibt auch bei verspäteter Vorstellung `ja` (außer Kraft). Als Eingabe führen oder als Annahme in Docstring und Frage nennen.

## Klasse 2 (irreführend oder unbezeichnete Lesart)
6. `EUVollstrAHG`, Kopf und Docstrings: Satznummern falsch. § 15 Abs 2 hat vier Sätze: 2 = Anfechtung, 3 = Zahlungsaufschub, 4 = zehn Jahre. Der Kopf zitiert Satz 3 als „Satz 2“ und Satz 4 als „Satz 3“ (auch `nichtVerpflichtetZehnJahre`).
7. `frage_alter`: unbedingtes „Nein“, nennt nur den Aufschub. Nach Satz 2 läuft die Frist bei Anfechtung erst ab Unanfechtbarkeit; dann kann die Antwort „Ja“ sein.
8. `betragAblehnung`/`fuenfJahresAblehnung`: Anwendungsbereich fehlt. Abs 3 gilt nur für §§ 10–13, Abs 2 für § 5 und §§ 7–13. § 21 Abs 1 (weitergehende Übereinkünfte bleiben unberührt) fehlt; `frage_amtshilfe_betrag` sagt trotzdem unbedingt „Nein“.
9. `euv_zehn_jahre_grenze` („Ohne Aufschub bleibt es bei nein“) und Docstring: Ein über zehn Jahre alter Anspruch ohne Aufschub/Anfechtung wird schon nach Satz 1 gar nicht vollstreckt. `nein` liest sich als „Behörde muss helfen“.
10. `DVG.nichtigkeitRechtzeitig` und `wiederaufnahmeEnde` behandeln Höchstfristen still: die erste verschiebt beide Enden nach § 33 Abs 2 AVG (`ja` am Montag nach Ablauf), die zweite verschiebt gar nicht. Hausregel: beide Enden, dazwischen `offen`, und im Kopf unter Lesarten.
11. `aufhebungTrotzKenntnis`: `.nein` heißt nur „§ 13 Abs 1 trägt nicht“; § 68 Abs 2 bis 4 AVG bleiben möglich. Die Voraussetzungen „rechtskräftig“ und „von Amts wegen“ sind weder Eingabe noch ausgewiesene Annahme.
12. `obersteBehoerdeZustaendig`: „Ein Zeitpunkt genügt“ ist eine unbezeichnete Lesart (das „oder“ in Z 1/Z 2 kann bei Ressortwechsel zwei zuständige Behörden ergeben oder Z 2 nur für Ausgeschiedene meinen). § 13 Abs 3 (Pensionssachen: andere Stelle) fehlt im Docstring als Ausnahme.
13. DVG-Kopf, „Nicht modelliert“: § 5 ist Zustellung/Hinterlegung, nicht „Zuständigkeit bei Dienststellen“; § 6 fehlt inhaltlich; § 9 Abs 1, 2 und Abs 4 Satz 3 (Rückwirkung) fehlen in der Liste. „§ 32 Abs 2 AVG, über § 2 DVG“: das AVG gilt über § 1 Abs 1.
14. DVG-Kopf, Rechtsprechung: „Ra 2023/12/0115 (RS 10)“: im Abruf ist es L03 von 0115; „RS 10“ ist der Stammrechtssatz zu Ra 2023/12/0116.

## Klasse 3 (Stil)
15. DVG-Kopf nennt einen internen Pfad (`state/topics/vollstreckung-verfahren-1/…`, zudem ohne `-rest`); gehört nicht ins öffentliche Modul.
16. DVG-Befunde Punkt 1 („nur mit einem Fristende am 14. Tag … rechtzeitig“) und EU-Lesart „Fristbeginn“ sind sprachlich verunglückt.
17. `vorstellungRechtzeitig` gibt auch für `eingang` vor der Zustellung `ja`.

## Nachgerechnet, ohne Befund
- Vorstellung: Zustellung So 1. 3. 2026 → Mo 16. 3. `ja`, 17. 3. `nein`. Einlangen 2. 3. → 16. 3. letzter Tag.
- `zuerkennungPflicht` entspricht § 9 Abs 3 Satz 3. `ermittlungRechtzeitig` führt das freie Ende offen.
- 1 500 Euro genau: keine Ablehnung. Fünf Jahre genau: keine Ablehnung; 29. 2. wird auf 28. 2. geklemmt. Geltung ab 1. 1. 2012 stimmt mit § 22 Abs 1.

## Lesarten
- In Ordnung: Fristbeginn mit Zustellung (aber mündlich/Akteneinsicht nach § 9 Abs 2 nennen); Verschiebung bei der Vorstellung; „insgesamt“ als Summe; „nicht verpflichtet“ statt „verboten“; „wissen mußte“ aus dem Bescheid (VwGH); Beginn nach § 69 AVG als Eingabe.
- Nicht in Ordnung: Zehnjahresgrenze nur bei Aufschub (Nr. 3); „dazwischen offen“ bei § 13 Abs 4 in der gebauten Form (Nr. 1); „Ein Zeitpunkt genügt“ unbezeichnet (Nr. 12).

## Erledigung

| Nr | Erledigung |
| --- | --- |
| 1 | behoben: `nichtigkeitRechtzeitig` gibt nach der Zehnjahresgrenze (absolut) `nein`; Satz `nichtigkeit_zehnjahresgrenze` |
| 2 | behoben: Frage nennt die oberste Dienstbehörde; Antwort nennt § 13 Abs 2 und § 68 Abs 2 AVG |
| 3 | behoben: `nichtVerpflichtetZehnJahre` nimmt die Anfechtung als Eingabe und gibt sonst `offen`; Satz `euv_zehn_jahre_grenze` |
| 4 | behoben: `vorstellungRechtzeitig` nimmt die Tage des Dienstweges (§ 6) als Eingabe `dienstwegTage` auf; Satz `vorstellung_dienstweg` |
| 5 | behoben: `mandatAusserKraft` verlangt die rechtzeitige Vorstellung als Eingabe; ohne sie `nein` |
| 6 | behoben: Satzzählung des § 15 Abs 2 (vier Sätze) im Kopf und in den Docstrings |
| 7 | behoben: Frage und Antwort nennen die Anfechtung und den Aufschub als Ausnahmen des Fristbeginns |
| 8 | behoben: Anwendungsbereich (Abs 2, Abs 3) und § 21 Abs 1 im Kopf; die Frage nennt den Vorbehalt |
| 9 | behoben: Docstring erklärt `nein` als „Ausnahme greift nicht“ |
| 10 | teilweise: Die Zehnjahresgrenze wird nicht verschoben, die Ein-Jahres-Grenze schon (Lesart, im Docstring). `wiederaufnahmeEnde` verschiebt nicht; im Docstring genannt, keine Verschiebung als offen geführt |
| 11 | behoben: Docstring und Kopf zu `nein` bei § 13 Abs 1; „rechtskräftig“ und „von Amts wegen“ als Voraussetzungen |
| 12 | behoben: Docstring nennt „oder“ als Lesart und § 13 Abs 3 als nicht erfasst |
| 13 | behoben: Kopf, „Nicht modelliert“ nach § 1 bis § 6, § 9 Abs 1, 2, 5; AVG über § 1 Abs 1 |
| 14 | behoben: Ra 2023/12/0115 als Stammrechtssatz, RS 10 als Hinweis auf Ra 2023/12/0116 |
| 15 | behoben: interner Pfad aus dem Kopf entfernt |
| 16 | teilweise: Befund 1 und die Lesart „Fristbeginn“ umformuliert |
| 17 | behoben: Eingang vor der Zustellung ergibt `offen`; Satz mit Eingabe nicht gerechnet |
