# Review: Nacharbeit Verwaltungsvollstreckung (VVG, VEG, KraftlG)

Geprüft wurden die Gesetzestexte, die Änderung, die drei Module und die Fragen. Keine RIS-Abfrage, kein Lean-Bau;
`tools/module_erzeugen.py --pruefen` ist in Ordnung.

## Eigene Antworten aus dem Text, mit dem Modell verglichen
* (a) § 5 VVG: am 31. 12. 2021 726 € und Haft vier Wochen je Fall, ohne Gesamtdauer; ab 1. 1. 2022 2 000 €, vier Wochen, Gesamtdauer ein
  Jahr, Verhältnismäßigkeit. Keine Haft nach § 5 bei vertretbarer Handlung. Geldstrafe gegen eingetragene Personengesellschaft ja, gegen
  Körperschaft öffentlichen Rechts nein (Umkehrschluss aus der Ausnahme). Stimmt überein.
* (b) Vorschuss: ab 10. 12. 2026 bis 24. 12.; vierzehn Tage mit Ende Samstag, 20. 6., bis 22. 6. (ab 20. 6.: Ende 4. 7., also 6. 7.);
  ab 16. 3. 2020 alt 30. 3., neu 15. 5. Stimmt überein. Mein erster Ansatz hatte den 24. 12. als frei behandelt; § 126 ZPO liegt nicht in
  den vorgegebenen Texten.
* (c) Sechsmonatsfrist ab 1. 2. 2020: ohne Unterbrechung 3. 8., mit Unterbrechung 2. 11. 2020. Stimmt überein (dazwischen `offen`).
* (d) § 13 VEG bei erstinstanzlicher Entscheidung vor dem 1. 5. 2011: altes Gesetz (§ 18 Abs 4), aus dem VEG keine Antwort. Stimmt überein.

## Klasse 1 (falsches Ergebnis)
1. `VVG.Zwangsmittel.haftGesamtZulaessig` (bestand schon): „bis zur Gesamtdauer von einem Jahr“ ist eine Summe der Haftzeiten; gerechnet wird
   die Kalenderspanne von `beginn` bis `ende`. Zwei Haften zu je zwei Wochen, Beginn der ersten 1. 1. 2026, Ende der zweiten 14. 2. 2027:
   Aufruf mit diesen Tagen → `.nein`, obwohl vier Wochen verbüßt sind. Wegen der Grenze von vier Wochen je Fall ist gerade der
   zusammengesetzte Fall der übliche. Abhilfe: Summe der Tage als Eingabe, oder ununterbrochene Haft als Annahme nennen und sonst `offen`.

## Klasse 2 (irreführend)
2. `VEG.Einziehung`, Befund „Ein Wert unter der Grenze nach einem Jahr“, Docstring `wertNachFristSofort`, Lesart „danach zulässig“: Alle
   nennen die Einziehung zulässig; § 11 Abs 4 (drei Monate ab Edikt) bleibt. Wert 9 999,99 €, Edikt von gestern → `.ja`, Einziehung heute
   unzulässig. Bei `vorzeitigerEinziehungsgrund` ist das berichtigt, hier nicht.
3. `VVG.Zwangsmittel`, Befund „Juristische Personen und eingetragene Personengesellschaften können mit Geldstrafen angehalten werden“: Die
   Ausnahme der Körperschaften öffentlichen Rechts fehlt, `geldstrafeZulaessig` gibt für sie `.nein`.
4. `VVG.Zwangsmittel.unmittelbarerZwangZulaessig` (bestand schon): `.ja` → `.nein` ohne den Vorbehalt „Sofern die Gesetze nicht anderes
   bestimmen“ (§ 7), weder Eingabe noch ausgewiesene Annahme. Sondergesetz erlaubt Zwang trotz anderen Wegs → Modell `.nein`.
5. `VVG.Zwangsmittel.ueberpruefungFaellig`: Haft seit 1. 3. 2026, Tag 2. 7. → sicher `.ja`. § 10a Abs 4: „nach dem Tag, an dem das vierte
   Monat überschritten wurde“. Zählt der 2. 7. als Tag der Überschreitung, ist erst ab 3. 7. zu prüfen. Am Grenztag `offen` oder Lesart nennen.
6. Prüfblatt (Arbeitspapier außerhalb des Repositorys), Spalte „no effect“, drei Stichproben gegen den Text, alle drei unzutreffend:
   KraftlG § 17 Abs 1 (bei Wechsel und Scheck findet die Zahlungssperre nicht statt; `zahlungssperreWirkt ⟨2026,3,10⟩ ⟨2026,3,11⟩` ist auch
   dafür `true`, nur im Docstring ausgenommen); § 16 (Talon unwirksam während des Verfahrens, mit der Haupturkunde kraftlos); § 3 Abs 1 (wer
   antragsberechtigt ist). Richtig wäre „ändert ein Ergebnis, nicht modelliert“.

## Klasse 3 (kleiner)
7. `zwangsgeldBetragZulaessig`: Die Fassung bis 2021 hat keinen Vorbehalt der Verwaltungsvorschriften; 2021, 1 000 €, `.ja` → `.offen`.
   Bei der Haft ist das als Lesart genannt, beim Geld nicht (Kopf: „seit 2022 … nur bei `nein` wendet das Modell die Höchstwerte an“).
8. `VEG.sachverwahrnisRechtzeitig`: Die Aufforderung nach § 15 Abs 1 erlässt der Vorsteher (Präsident); dass dafür § 23 AußStrG gilt, ist
   eine Lesart, keine Folge aus § 1 Abs 1. Außerdem keine Eingabe zum Übergangsrecht (§ 18 Abs 4: Ausfolgung vor dem 1. 5. 2011 entschieden).
9. `Fragen.frage_einziehung_ein_jahr`: Antwort „Offen“, nennt aber nur erfüllte Bedingungen; es fehlt, warum (§ 11 Abs 1 bis 3, 5 nicht
   geprüft). „sofern keine Hemmung nach § 8 besteht“ hängt an den drei Monaten statt an der Jahresfrist.
10. `zwangsgeldHoechstCent`: Docstring zerbrochen („(200 000 Cent). vom 5. Jänner …“). Befund „Haft“: seit 2022 fehlt „soweit nichts anderes
    bestimmt ist“ bei den vier Wochen.
11. Begleittexte der ersten Fassung (außerhalb des Repositorys) sind veraltet: Die Übergabe sagt „Haft erst seit 2022“, die PR-Beschreibung
    lässt Personengesellschaften und das Fristregime offen. Vor Verwendung nachziehen; `site/befunde.md` ist richtig.

Sonst nichts gefunden: Beträge, Fristlängen, Stichtage, Frühjahr 2020, die übrigen Fragen passen zu Text und Sätzen.

## Erledigung

| Nr. | Ergebnis | Änderung |
|---|---|---|
| 1 | behoben | `haftGesamtZulaessig` hat die Eingabe `ununterbrochen`; bei unterbrochener Haft `offen`. Lesart im Kopf, Satz `haft_jahr_grenze` erweitert. |
| 2 | behoben | Befund, Lesart und Docstring von `wertNachFristSofort` nennen § 11 Abs 4. |
| 3 | behoben | Der Befund nennt die Ausnahme der Körperschaften des öffentlichen Rechts. |
| 4 | behoben | `unmittelbarerZwangZulaessig` hat die Eingabe `gesetzeAndersBestimmt`; `nein` nur, wenn auch sie `nein` ist. |
| 5 | behoben | `ueberpruefungFaellig` gibt am Folgetag der vier Monate `offen`; Lesart im Kopf. |
| 6 | behoben | `zahlungssperreWirkt` hat die Eingabe `wechselrechtlich` (§ 17 Abs 1, mit Zitat und Stand-Eintrag). § 16 und § 3 Abs 1 stehen mit ihrer Wirkung unter „Nicht modelliert“. Prüfblatt berichtigt. |
| 7 | behoben | Als Lesart „Betrag vor 2022“ im Kopf genannt. |
| 8 | behoben | Docstring: § 23 AußStrG ist eine Lesart; § 18 Abs 4 ist keine Eingabe, als Grenze genannt. |
| 9 | behoben | Die Antwort nennt, warum sie offen ist; die Hemmung steht bei der Jahresfrist. |
| 10 | behoben | Docstring neu geschrieben; Befund „Haft“ mit dem Vorbehalt. |
| 11 | behoben | Übergabe und PR-Beschreibung der ersten Fassung werden nicht verwendet; die PR-Beschreibung ist neu geschrieben. |
