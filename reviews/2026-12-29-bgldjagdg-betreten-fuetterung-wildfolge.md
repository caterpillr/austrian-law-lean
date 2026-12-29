# Review: Bgld. JagdG 2017, Betreten, Fütterung, Wildfolge, Jagdprüfung (§§ 63, 88, 91, 96, 100, 101, 104, 162)

Gegenprüfung: zuerst Gesetzestext, Fragen und Signaturen (eigene Antworten und Grenztage), dann die Modelle. Nur gelesen, Lean nicht gebaut. Ergebnis: ein
falsches Ergebnis, ein fehlender Vorbehalt bei Kirrungen und mehrere irreführende Antworten. Vor dem Push beheben: F1 bis F6.
## Klasse 1 (falsches Ergebnis)
**F1. `Fuetterung.kirrungZulaessig`: Wiederkäuer-Schutz nur im Jungbestand.** § 88 Abs 7 Satz 3 gilt für jede Kirrung: „Die Vorlage auf Kirrungen hat derart zu
erfolgen, dass eine Aufnahme des Futters durch Wildwiederkäuer nicht möglich ist.“ Das Modell verlangt `wiederkaeuerSicher` nur bei `jungbestand`;
`musterKirrung` (`wiederkaeuerSicher := false`) ergibt `ja`. Vorschlag: `wiederkaeuerSicher` immer verlangen, `jungbestand` entfällt dafür (Satz 2 nimmt
Kirrungen vom Verbot aus); Muster und Beispiele anpassen, Gegenbeispiel außerhalb des Jungbestands ergänzen.

**F2. `Fuetterung.kirrungZulaessig`: Zustimmung nach § 89 Abs 1 fehlt.** Kirrungen und Futterstellen sind „nur mit Zustimmung der Grundeigentümerin oder des
Grundeigentümers gestattet“, sonst braucht es eine Bewilligung der Bezirksverwaltungsbehörde. `ja` kommt ohne beides, und „Nicht modelliert“ nennt § 89 nicht.
Vorschlag: Eingabe aufnehmen (oder klar ausweisen und das Ergebnis so benennen). Das Prüfblatt führt § 89 als „keine Wirkung auf die neuen Ergebnisse“:
unrichtig, Zeile ändern.
## Klasse 2 (irreführend)
**F3. `Fuetterung`, Befund „Sommerverbot“ und `Fragen.frage_heu_im_juli`: die Ablenkungsfütterung fehlt.** § 88 Abs 8 lässt sie von 1. März bis 31. Oktober im
Wald zu (≤ 1 kg, kein Hochstand im Umkreis von 200 m usw.), also auch im Juli; Notzeit (Abs 4, ganzes Jagdjahr) und Abs 9 kommen dazu. Der Befund sagt,
außerhalb der Kirrung dürfe „nicht gefüttert werden“; die Antwort sagt „Nein“ und nennt nur Notzeit und Gehege. Das widerspricht `ablenkungNachAbs8 = ja` und
dem eigenen Befund, das Verhältnis zu Abs 1 sei nicht genannt. Vorschlag: Antwort „Nicht als gewöhnliche Fütterung“ mit der Ablenkungsfütterung als zweiter
Regel (oder offen); Befund ebenso. Der Name `sommer_kein_schalenwildfutter` sagt mehr als der Satz (nur `≠ zugelassen`), etwa `sommer_nie_zugelassen`.

**F4. `Wildfolge.Pflicht.kennzeichnenUndVerstaendigen` / `pflicht`: Verständigung der falschen Person zugeschrieben.** § 91 Abs 2: Die Schützin oder der Schütze
macht Anschuss, Fluchtrichtung und Übertritt kenntlich; für die Verständigung sorgen und sich zur Nachsuche bereitstellen muss „die oder der
Jagdausübungsberechtigte (§ 60 Abs. 3)“. Das Modell nennt beides „Pflichten der Schützin oder des Schützen“. Ein Jagdgast ist nicht jagdausübungsberechtigt.
Auch `frage_wildfolge` („sorgen Sie dafür“) so berichtigen.

**F5. `Fragen.frage_spazieren_abseits`: § 101 Abs 1 fehlt.** „jede Verfolgung oder Beunruhigung des Wildes“ ist Jagdfremden verboten (Lärmen, Fotografieren,
Aufstöbern). Das „Nein“ gilt nur für das Gehen an sich. Vorschlag: einen Satz ergänzen, auch im Befund „Spazieren ist nicht verboten“.

**F6. `Betreten`: Strafrahmen für § 100 Abs 1 fehlt.** Unbefugtes Durchstreifen mit Gewehr oder Falle fällt unter § 162 Abs 1 Z 13 (360 bis 3 600 Euro). Kopf
und `strafeBisEuro` nennen nur 1 100 Euro (Abs 3); auch „Nicht modelliert“ sagt nichts. Vorschlag: zweiten Rahmen und Zitat ergänzen.
## Klasse 3 (kleiner)
**F7. § 88 Abs 9 nur bei `schalenwildFuettern`.** `kirrungZulaessig`, `imWaldVerboten` und `ablenkungNachAbs8` liefern auch für umfriedete Eigenjagdgebiete und
Wildgehege ein Verbot, obwohl Abs 1 bis 8 dort nicht gelten. Eingabe ergänzen oder im Docstring als Annahme nennen.

**F8. `ablenkungNachAbs8` und Jungbestand.** § 88 Abs 7 verbietet Futter im jungen Bestand auch als Ablenkungsfütterung (ausgenommen nur Kirrung und Salz). `ja`
prüft das nicht; „Nicht modelliert“ oder Docstring ergänzen.

**F9. `Betreten.fremdVerboten`: § 104 Abs 4.** § 101 Abs 1 gilt „unbeschadet des § 104 Abs. 4“. Wer vom eigenen Grund mit Klappern vertreibt, bekommt bei
`stoerhandlung ja` das Ergebnis `ja`. Der Verweis auf `Fuetterung` im Docstring ändert das Ergebnis nicht; Eingabe ergänzen.

**F10. Fragen zu Treibjagd und Spazieren: „Straßen und Wege“.** Gemeint sind nach Abs 1 nur öffentliche und allgemein als Verbindung benützte Wege; ein
beliebiger Forst- oder Wanderpfad zählt nicht. In `frage_treibjagd` sagen. Ebenfalls nicht gerechnet und nicht ausgewiesen: § 100 Abs 3, „die Ausübung der Jagd
nicht stören oder beeinträchtigen“.
## Klasse 4 (Prosa)
**F11. `Jagdpruefung.wiederholung`:** `nein` am Tag genau drei Monate nach der Prüfung (15. 6.) ist eine Zählweise („nach“ Ablauf der Frist); als Annahme im
Kopf nennen.
## Hinweis außerhalb des Diffs
§ 105 Abs 3 verweist auf „Kirrungen ohne schriftliche Zustimmung gemäß § 88 Abs. 1“; die Zustimmung steht in § 88 Abs 3. Kandidat für die Seite „Fehler“
(AGENTS.md 8a), nach Prüfung der Fassungsgeschichte. Zitiert in `BgldJagdG/Wildschaden.lean`.
## Ohne Befund
* Zitate der vier Köpfe: `tools/zitate.py` OK.
* Grenzen: 48 Stunden (2880 nein, 2881 ja), April bis September, März bis Oktober, 1 kg, 200 m (Kirrung; Hochstand genau 200 m offen), 100 ha, Bestandsalter
  10/30, Zustimmung 16 bis 18, ein Jahr Schießteil.
* Geltungsbeginn: § 88 seit 27. 2. 2021, § 63 seit 4. 7. 2024; Textvergleich alt/neu für §§ 63, 96, 101 bestätigt die Angaben.
* Prüfblatt: §§ 20, 97, 103 nachgelesen, ohne Wirkung; § 89 siehe F2. Rechtsprechung aus den gespeicherten Seiten nachvollzogen (LVwG Norm § 88: ein Treffer, E
  025/15/2023.020/012, gibt Abs 1 wieder; LVwG Norm § 100: 0 Treffer).

## Erledigung

| Fund | Erledigung |
|---|---|
| F1 | behoben: Wiederkäuer-Schutz gilt für jede Kirrung (als Lesart ausgewiesen), Muster angepasst, Gegenbeispiel ergänzt |
| F2 | behoben: Zustimmung oder behördliche Bewilligung nach § 89 Abs 1 als Eingaben, Zitat und Beispiele ergänzt; offen bleibt § 89 für die Ablenkungsfütterung (unter „Nicht modelliert“) |
| F3 | behoben: Befund und Frage nennen die Ablenkungsfütterung; Satz heißt `sommer_nie_zugelassen` |
| F4 | behoben: Konstruktor `kennzeichnen`; Verständigung der jagdausübungsberechtigten Person zugeschrieben, auch in der Frage |
| F5 | behoben: Frage und Befund nennen § 101 Abs 1 |
| F6 | behoben: Zitat § 162 Abs 1 und `strafrahmenDurchstreifen` |
| F7 | behoben: Umfriedung als Eingabe bei Kirrung, Futterverbot im Bestand und Ablenkungsfütterung |
| F8 | behoben: junger Waldbestand als Eingabe der Ablenkungsfütterung |
| F9 | behoben: Vertreiben vom eigenen Grund (§ 104 Abs 4) als Handlung |
| F10 | behoben: Fragen sprechen von öffentlichen oder allgemein als Verbindung benützten Wegen; § 100 Abs 3 in Frage und „Nicht modelliert“ |
| F11 | behoben: Zählweise unter „Lesarten“ |
| Hinweis § 105 Abs 3 | nicht Teil dieses Pakets; Fassungsgeschichte noch zu prüfen |
