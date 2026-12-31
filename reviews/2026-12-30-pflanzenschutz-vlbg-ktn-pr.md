# Semantische Gegenprüfung: Pflanzenschutz Vorarlberg (20001630) und Kärnten K-LPG (10000134)

Gelesen: Normtexte §§ 15, 16, 32–34 VlbgPflSchG und §§ 2, 3, 5, 6, 13, Anlage 1 K-LPG; die vier Module und Fragen/Pflanzenschutz.lean. Kein Build, kein zitate.py (Zitate grob per Teilstring geprüft, ohne Treffer daneben).

## Klasse 1 (falsches Rechtsergebnis)
1. `KrntLPMG/Ausbildung.lean`, `verlaengerungAbs9`: verlangt Verlässlichkeit (`.nein` → `nein`, `.offen` → `offen`). § 6 Abs 9 Satz 2 nennt nur den Kurs (mindestens 5 Stunden, höchstens 4 Jahre vor Ablauf, nachgewiesen): „verlängert sich“ kraft Gesetzes. Fehlende Verlässlichkeit führt nach Abs 10 erst durch Entziehungsbescheid zum Verlust.
   Gegenbeispiel: `verlaengerungAbs9 ⟨2030,6,1⟩ ⟨2027,6,1⟩ 6 .nein = .nein`, richtig `ja` (Entziehung gesondert). Betrifft auch das Beispiel dazu, den Docstring und im Kopf „Verlängerung und Neuausstellung setzen sie voraus“.
   Bei `neuausstellung` (Abs 9a, „neu auszustellen“) ist die Bedingung vertretbar, sollte aber als Lesart bezeichnet sein (Klasse 3).

## Klasse 2 (irreführende Aussage)
2. `Fragen`, `frage_kaernten_strafe`: Antwort sagt „Die Zuständigkeit des Landes muss gegeben sein“. Das ist der Schlussteil, den das Modul zu Recht nur auf lit e bezieht (`Tat1.ausgang`). Für lit b gilt er nicht. Satz streichen.
3. `KrntLPMG/Strafen.lean`, Feld `Tat1.landesgesetzgebung`: Docstring „(Schlussteil für alle Punkte)“ widerspricht dem Modell (nur lit e).
4. `VlbgPflSchG/Bewilligung.lean`, Befund „Ein Ergebnis bei drei oder mehr Bestrafungen“: „Liegt die mittlere innerhalb der Frist, die älteste und die jüngste nicht“ ist unmöglich (mittlere ≤ jüngste ≤ heute).
   Und `Strafregister.litB` gibt bei 3 Bestrafungen (2000, Jan. 2026, Juni 2026; heute Dez. 2026) `offen`, obwohl zwei innerhalb der fünf Jahre liegen (nach beiden vernünftigen Lesarten `ja`). Als „offene Stelle des Textes“ ausgegeben, ist es aber eine fehlende Eingabe.
   Abhilfe: statt `aelteste` die zweitjüngste Bestrafung eingeben (innerhalb → `ja`; nur jüngste innerhalb → `offen`).
5. `VlbgPflSchG/Bewilligung.lean`, Kopf: „§ 34 Abs 1 nennt nur die §§ 13, 14, 28 und 29“. § 34 Abs 1 nennt nur Art. LIII der Sammelnovelle; die Paragraphen stehen (für Veröffentlichungen) in Abs 2. Besser auf die Fassungsdaten der Dokumente stützen.
6. `Fragen`, `frage_kaernten_verlaengerung`: das „Ja“ beruht auf der Eingabe `.ja` für Verlässlichkeit, die Antwort nennt sie nicht und auch nicht den Nachweis der Teilnahme. Erledigt sich für die Verlässlichkeit mit Fund 1.

## Klasse 3 (kleiner)
7. Anwendungsbereich fehlt unter „Nicht modelliert“: K-LPG § 2 (gewerbsmäßige Anwendung außer Nebengewerbe der Landwirte, Forschung/Versuche, Jagdwild, Forst) und Vlbg § 1 Abs 2–4 (Forstflächen, jagdbare Tiere, invasive Arten). Ein `verboten` oder ein Strafrahmen gilt außerhalb davon nicht.
8. `VlbgPflSchG/Strafen.lean`: Versuch (§ 32 Abs 5) und Verfall (Abs 3, 4) weder modelliert noch genannt. Kopf: „§ 33 Abs 2 bis 8 lassen anhängige Verfahren weiterlaufen“, das sagt nur Abs 8.
9. Sätze `strafe_vor_geltungsbeginn`, `strafe_kaernten_vor_geltungsbeginn`, `neuausstellung_vor_geltungsbeginn`: Docstring „vor dem …“, bewiesen nur für den Vortag. Als `∀ tag, Datum.lt tag beginn` fassen oder „am Vortag“ schreiben.
10. `Fragen`: `frage_strafe_ausweis` und `frage_kaernten_strafe` beginnen nicht mit Ja/Nein/Offen; `frage_zwei_bestrafungen` mit „Das ist offen“ statt „Offen“.
11. `frage_garten_nur_landwirtschaft`: „nicht ohne Ausweis“ lässt die gleichgestellte Bescheinigung eines anderen Landes oder Mitgliedstaats (§ 16 Abs 1) und die Ausnahmen lit a, b weg.
12. `Strafregister.litB`: anders als in Kärnten kein Schutz gegen Bestrafungstage nach `heute` (ergibt `ja`). `unzuverlaessig` gibt bei unmöglichen Daten auch dann `none`, wenn lit a allein schon `ja` ergibt.
13. `KrntLPMG/Strafen.lean`, Befund: „Die Gliederungsmarke des Textes nennt alle Punkte davor“. Im RIS-Text steht keine solche Marke (sie stammt aus der Textaufbereitung). Tippfehler „strafft“ (Docstring `Tat1.ausgang`).

## Geprüft ohne Fund
§ 15 Abs 1 und 4 samt § 2 Abs 2 lit b; § 16 Abs 1 lit a (Anleitung und Aufsicht) und lit b (nur Anleitung), Abs 8; § 32 Abs 2 Gruppen, Beträge, Wiederholung; K-LPG § 13 Abs 2, 2b, Schlussteil nur lit e, lit e erst ab 14.12.2019; § 6 Abs 4 (fünf Jahre, Verhältnismäßigkeit), Abs 9a Grenztage.

## Erledigung

| Befund | Was geschah |
| --- | --- |
| 1 | behoben: `verlaengerungAbs9` ohne Verlässlichkeit; Abs 10 als nicht modelliert genannt, Verlässlichkeit bei Abs 9a als Lesart |
| 2, 3, 5, 6 | behoben: Frage, Feld-Docstring, Fundstelle § 34 Abs 2 |
| 4 | behoben: das Modell liest die zweitjüngste Bestrafung |
| 7 bis 11 | behoben: Anwendungsbereich, Versuch und Verfall unter „Nicht modelliert“, Docstrings, Antworten |
| 12, 13 | behoben: unmögliche Tage, lit a allein genügt; der Satz zur Gliederungsmarke ist ersetzt |
