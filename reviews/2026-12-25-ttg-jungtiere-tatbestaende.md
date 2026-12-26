# Review: TTG 2007, Jungtiere, Tatbestände, Pflichten (25. 12. 2026)

Keine Rechtsauskunft. Siehe README.

## Schritt 1: Eigene Antworten nur aus dem Normtext (vor dem Lesen des Codes)

Fragen:

1. Zehn Tage altes Kalb zur Alm 2026: Nach TTG ja (§ 20a Abs 2 Satz 1, Alm und Weide, bis drei Wochen). Daneben gilt das Unionsrecht (Nabel verheilt; Kälber unter zehn Tagen nur unter 100 km, aus dem Gedächtnis, VO (EG) 1/2005 Anh I Kap I Nr 2).
2. Zwei Wochen altes Ferkel, 120 km, davon 90 km im anderen Land: § 20a Abs 2 Z 2 ist doppeldeutig (100 km außerhalb des Landes oder Gesamtfahrt), also offen. Unabhängig davon verbietet nach meiner Erinnerung VO (EG) 1/2005 Anh I Kap I Nr 2 lit e Ferkel unter drei Wochen ab 100 km: Antwort insgesamt nein.
3. 30 Tage altes Lamm, Ruhezeit nach sieben Stunden: weiter ja (420 < 480 Minuten), danach ohne weitere Ruhezeit (§ 20a Abs 3). Gemeint ist die Ruhezeit nach Anh I Kap V Nr 1.5, nicht die einstündige Tränkepause.
4. Lkw-Fahrer ohne Unternehmen, zu kleiner Laderaum: ja (§ 21 Abs 1 Z 4 "Wer", Art 3 lit g; VwGH Ra 2020/02/0268).
5. Polizei, fehlendes Wasser: ja, auf der Straße (§ 4 Abs 4 nennt Z 7), Organe des öffentlichen Sicherheitsdienstes als Straßenaufsicht.
6. Ablauf 30. 9. 2027, Meldung 1. 7. 2027: nein, spätestens 30. 6. 2027 (Mittwoch).
7. Ende 2. 3. 2026, Daten fehlen, 3. 4. 2026: Frist endet 2. 4. 2026 (Donnerstag), Abfertigung nein.
8. Hund unbegleitet im Flugzeug, verletzt, Empfänger unerreichbar: ja, das Transportunternehmen (§ 16 Abs 6 Z 1).

Grenztage:

- Kalb 21 Tage, September 2022: § 20a Abs 2 (bis drei Wochen) erfasst 21 Tage; 22 Tage: Abs 3 (älter als drei Wochen). Ob 21 Tage samt Stunden schon "älter" ist, ist eine Zählfrage. August 2022: § 20a in dieser Fassung gilt erst ab 1. 9. 2022 (§ 24 Abs 10), also nicht geregelt bzw. nicht modelliert, nie "nein".
- 479 Minuten: Fortsetzung zulässig; 480: nicht (nicht "weniger als acht Stunden").
- Transportende 3. 3. 2026: Monatsfrist 3. 4. 2026 ist Karfreitag; nach § 33 Abs 2 AVG Ende 7. 4. 2026 (nach § 903 ABGB 3. 4.). Am 3. 4. keine Sperre.
- Ablauf 30. 9. 2027: Fenster 30./31. 3. (bzw. 1. 4.) bis 30. 6. 2027; die frühe Grenze ist je nach Zählweise offen. Ablauf 3. 7. 2027: spätestens 3. 4. 2027 (Samstag; Verschiebung bei Rückwärtsfrist offen, bis 5. 4.), frühestens 3. 1. 2027 (Sonntag).
- Sofort einhebbar: 31. 8. 2022 bis 100 Euro, 1. 9. 2022 bis 500 Euro (§ 21 Abs 4).

Gegenfälle: Z 22 nennt "§ 5 Abs 2 und 6", die Tathandlungen (nicht dulden, nicht unterstützen, Einsicht oder Auskunft verweigern) passen aber kaum auf das Nichtübermitteln nach Abs 6 (offen). § 20a Abs 2 Satz 1 ist nicht auf Österreich beschränkt, Satz 2 schon; Abs 1 und "Unbeschadet" bei grenzüberschreitender Alm. § 16 Abs 7: nur wenn nicht schon eine Untersuchung anderweitig nötig ist. § 20: "kann" und "wiederholt oder ernsthaft".

## Schritt 2: Vergleich mit dem Code

Nur gelesen, Lean nicht ausgeführt (die Aussagen stützen sich auf Definitionen und vorhandene `example`/`theorem`). Die Zitate in den drei Modulköpfen stimmen bei Sichtvergleich mit dem Normtext; die Antworten zu den Grenztagen aus Schritt 1 (21/22 Tage, 479/480 Minuten, 2. 4. 2026, 30. 6. 2027, 3. 4. 2027, 100/500 Euro) deckt der Code, außer wie unten.

### Klasse 1: falsches Rechtsergebnis

**F1. Unionsrechtliche 100-km-Grenze für ganz junge Tiere fehlt** (`Fragen/Tiertransport.lean`, `frage_ferkel_nachbarland`; `TTG/Jungtiere.lean`, `abs2`, `im_bundesland_ohne_grenze` samt Beispiel 250 km, `## Befunde`; `site/befunde.md`, "Jungtiere und die 100 Kilometer").
Die Frage lautet "Ist das erlaubt?" und antwortet "Offen"; dazu "Innerhalb des eigenen Bundeslandes gibt es keine Kilometergrenze". Nach VO (EG) 1/2005 Anh I Kap I Nr 2 lit e sind Ferkel unter drei Wochen, Lämmer unter einer Woche und Kälber unter zehn Tagen nicht transportfähig, außer bei Beförderung unter 100 km. Das 14 Tage alte Ferkel darf also die 120 km nicht fahren, gleich wie § 20a Abs 2 gelesen wird. **Vorbehalt:** Wortlaut aus dem Gedächtnis (Netzzugriff in diesem Review nur auf das RIS); vor der Korrektur mit `tools/cellar.py 32005R0001` nachlesen.
Vorschlag: In Frage und Befund "nach dem TTG" sagen und die Antwort zum Ferkel auf "Nein (Unionsrecht); auch nach dem TTG nur unsicher" ändern oder ein Beispiel unter 100 km mit einem anderen Land wählen; in Kopf und Docstring von `Ergebnis.erlaubt` neben Abs 1 die Verordnung nennen. Bei der Frage zum Kalb auf den verheilten Nabel (lit d) hinweisen.

**F2. § 21 Abs 1 Z 22: jede Verletzung des § 5 Abs 6 gilt als erfüllt** (`TTG/Tatbestaende.lean`, `z22Erfuellt`, Beispiel `z22Erfuellt ⟨2022, 9, 1⟩ false true = some true`).
Z 22 nennt "entgegen § 5 Abs. 2 und 6" vier Verhaltensweisen: Kontrollen nicht dulden, Organe nicht unterstützen, Einsichtnahme oder Auskünfte verweigern. § 5 Abs 6 verlangt die Übermittlung von Daten binnen eines Monats; ob das bloße Versäumen darunter fällt, sagt der Wortlaut nicht. Vorschlag: Ergebnis `Wertung`, bei reinem Fristversäumnis nach Abs 6 `.offen` (oder die Eingabe auf die vier Tathandlungen beziehen).

### Klasse 2: Aussage passt nicht zu Satz oder Quelle

**F3. Z 4 weiter als der Rechtssatz** (`uebertretungenZ4`). L04 sagt nur etwas zu Abweichungen "von den Anforderungen an die Größe des Transportmittels". Der Docstring ("Mehrere Abweichungen desselben Transportmittels") erfasst auch Lüftung, Verladerampen usw. Vorschlag: auf Größe (Bodenfläche, Standhöhe) einschränken, sonst als Analogie kennzeichnen.

**F4. "Die Polizei wirkt nur an neun Ziffern mit"** (`Tatbestaende.lean`, `## Befunde`). § 4 Abs 5: Die Organe des öffentlichen Sicherheitsdienstes haben der Behörde auf Ersuchen Hilfe zu leisten, ohne Beschränkung auf Ziffern oder Straße (im Kopf als nicht modelliert geführt). Vorschlag: "Von sich aus mitzuwirken (§ 4 Abs 4) hat sie nur bei neun Ziffern; Hilfe auf Ersuchen (Abs 5) bleibt."

### Klasse 3: fehlende Grenze oder Einschränkung

**F5. Verschiebung der Monatsfrist fest verdrahtet** (`Pflichten.lean`, `datenFristende`, `gesperrt`). Die Übermittlungspflicht eines Auftraggebers ist kaum sicher eine Verfahrensfrist; `Grundlagen/Fristende.lean` führt selbst an, dass § 33 Abs 2 AVG nach VwGH 95/18/0786 nur für verfahrensrechtliche Fristen gilt. Für den Abschluss am 3. 3. 2026 antwortet das Modell vom 4. bis 7. 4. sicher "nicht gesperrt", nach der Gegenlesart ist gesperrt. AGENTS.md verlangt den Rahmen als Parameter. Vorschlag: Ende zwischen rechnerischem Tag und AVG-Tag (`offen`), `gesperrt` liefert dort `none` oder eine `Wertung`.

**F6. Frühe Grenze bei Ablauf am Monatsende** (`meldefenster`, `fenster_beispiel`, `monateZurueck`). Läuft die Zulassung mit Ende des 30. 9. ab, liegen sechs Monate davor je nach Zählweise der 30. 3. oder erst der 1. 4.; das Modell sagt für den 30. 3. sicher `ja`. Spiegelbildlich beim Ablauf 28. 2. (drei Monate: 28. oder 30. 11.). Vorschlag: Zählweise als Lesart in den Kopf, strittige Tage `offen` und kein Satz, der sie festlegt.

**F7. Unmögliche Entfernungen** (`abs2`). `kmAusserhalb > kmGesamt` wird nicht abgefangen (etwa 50/101 ergibt `offen`), ebenso `imBundesland = true` mit beliebigem `kmAusserhalb`. Vorschlag: `kmAus > km` ausdrücklich abfangen und mit einem Beispiel belegen.

### Klasse 4: Prosa

**F8.** `frage_lamm_ruhezeit`: "muss nach sieben Stunden rasten" liest ein Laie als Tränkepause. Gemeint ist die Ruhezeit nach Anh I Kap V Nr 1.5 (nach meiner Erinnerung 24 Stunden an einer Kontrollstelle, für nicht entwöhnte Lämmer erst nach 9 + 9 Stunden). So benennen; "darf die Fahrt nicht so geplant sein, dass eine Ruhezeit nötig ist" einfacher: "muss die Fahrt ohne diese Ruhezeit auskommen".
**F9.** `Pflichten.lean`, `## Befunde`: "Vor Ablauf von sechs Monaten zu früh" ist unverständlich; gemeint "Mehr als sechs Monate vor Ablauf ist zu früh, weniger als drei Monate davor zu spät".
**F10.** `Tatbestaende.lean`, `## Befunde`: "Von jedem Strafgeld, das durch Sicherheitsorgane wahrgenommen wurde" (wahrgenommen wird die Übertretung). Beim Z-29-Befund ergänzen, dass andere Ziffern (etwa Z 3 bei zu jungen Tieren in der Ausfuhr, § 20a Abs 1) auch andere Personen treffen können.
**F11.** `Transport.lean`, `## Nicht modelliert`: nennt "Befähigungsnachweise (§ 12)", § 12 Abs 4 ist aber in `TTG.Pflichten` modelliert.
**F12.** `frage_flug_tierarzt`: Beim Hund ist nicht gesagt, dass es ein Transport im Rahmen einer wirtschaftlichen Tätigkeit ist (§ 1); ergänzen.

## Prüfblatt und Stichproben

§ 2a, § 13 und § 14 erneut gelesen: "no effect" trifft zu (§ 2a stand als "not read" mit "no effect" im Blatt, jetzt gelesen). Abfrage `judikatur "TTG 2007 §10" --gericht Lvwg` am 25. 12. 2026: 0 Treffer, kein Widerspruch zum Modul.

## Erledigung

| Fund | Erledigung |
|---|---|
| F1 | Anhang I Kapitel I Nr. 2 lit. e der VO (EG) Nr. 1/2005 über CELLAR nachgelesen, bestätigt. Neue Funktion `euZuJung`, Satz `ferkel_ttg_und_eu`, Abschnitt „Unionsrecht daneben“ in `TTG/Jungtiere.lean`; Frage auf ein Lamm umgestellt (`frage_lamm_nachbarland`) und um die EU-Regel ergänzt; Befund auf der Befundseite ergänzt. Nabelwunde (lit. c) als nicht modelliert genannt. |
| F2 | `z22Erfuellt` liefert `Wertung`: Abs 2 `ja`, nur Abs 6 `offen`. |
| F3 | `uebertretungenZ4` auf Größenanforderungen beschränkt. |
| F4 | Befund auf § 4 Abs 4 beschränkt, Abs 5 genannt. |
| F5 | `gesperrt` liefert `Wertung`; zwischen rechnerischem und verschobenem Ende `offen`, Beispiele für den 3. März. |
| F6 | `meldefenster` rechnet bei Ablauf am Monatsletzten beide Zählweisen, Abweichung `offen`; Beispiele für 30. September und 28. Februar. |
| F7 | Neues Ergebnis `eingabeWiderspruechlich`, mit Beispiel. |
| F8 | Frage nennt die Ruhezeit (24 Stunden mit Abladen) und endet einfacher. |
| F9, F10 | Befunde umformuliert; Hinweis auf andere Ziffern bei Z 29. |
| F11 | `TTG/Transport.lean`, „Nicht modelliert“ berichtigt. |
| F12 | Frage nennt den Verkauf durch einen Züchter (wirtschaftliche Tätigkeit). |
