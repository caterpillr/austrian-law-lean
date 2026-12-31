# Zweitreview HDG 2014 (Strafen, Rechtsmittel, Führungsblatt)

**Funde: K1: 2 · K2: 3 · K3: 3.** Zuerst aus Gesetzestext und Fragen gerechnet, dann mit Modell und Erstreview verglichen. Nur gelesen, nichts gebaut; Beispiele unten aus dem Code abgeleitet. Inoffiziell, keine Rechtsauskunft.

## K1: falsches Ergebnis

**1. `HDG/Disziplinarstrafen.lean`, `einsatzpraesenzdienstBeginnt`: Zeitsoldaten fehlen für Taten vor 2027.**
§ 80 Abs 2 Z 2 lit d alt (`NOR40160903`): „für Bestrafte nach lit. a bis c“ (lit c = Zeitsoldaten), Beginn mit Ende „des Dienstverhältnisses oder des Wehrdienstes als Zeitsoldat“. § 90 Abs 4 wendet das auf Taten vor dem 1. 1. 2027 an.
`einsatzpraesenzdienstBeginnt true true .zeitsoldat = false`; richtig `true` (so auch in `beispiel_sonstiges` festgeschrieben). Ab 2027 ist `false` richtig (lit d neu: nur lit a und b).
Fix: Parameter `tatAm`; `.zeitsoldat` bei `Datum.lt tatAm wdrgAb` einschließen; Docstring und Beispiele (vor und ab 2027) anpassen.

**2. `HDG/Rechtsmittel.lean`, `aufhebungVerfuegungFristgerecht`: Tag vor Eintritt der Rechtskraft gibt `offen`.** (Nachbesserung zu K3-1 des Erstreviews.)
§ 67 Abs 1: „unabhängig von deren Rechtskraft … aufzuheben“, „binnen drei Jahren nach Eintritt der Rechtskraft“ begrenzt nur das Ende.
`aufhebungVerfuegungFristgerecht ⟨2024,2,1⟩ (some ⟨2024,2,29⟩) ⟨2024,2,5⟩ = .offen` (über `hoechstfrist r …`, `tag < beginn`), mit `none` dagegen `.ja`. Richtig `.ja`.
Fix: im Zweig `some r`: `if Datum.lt tag r then .ja else hoechstfrist …`; Beispiel ergänzen.

## K2: irreführend oder Bedingung fehlt

**3. `HDG/Fuehrungsblatt.lean`, Befund „Die strengere Strafe ist nicht ausdrücklich geordnet“: widerspricht dem Code.** (Nachbesserung zu K3-4.)
Der Befund sagt, Ausgangsverbot, Haft und Arrest seien `offen`. `strengerAlsGeldbusse` gibt dafür `.ja`, und `beispiel_fuehrungsblatt` zeigt für sie nach einem Jahr `.nein`.
Fix: Befund neu fassen (Lesart: Reihung der §§ 46, 51, 58, 80 auch für Ausgangsverbot, Haft, Arrest; für sie gilt die Dreijahresfrist). Der tote Zweig `| .offen => .offen` in `zuVernichten` kann bleiben.

**4. `Disziplinarstrafen.lean`, `Dienstart` / `zusatzfolge`: Ausbildungsdienst vor 2027 im 7. bis 9. Monat.**
Der Konstruktor heißt „ab dem zehnten Monat“, sein Doc-Kommentar sagt, vor 2027 gälten ab dem siebenten Monat die Regeln für Zeitsoldaten. Wer deshalb `.zeitsoldat` wählt, bekommt im Einsatz `vorzeitigeEntlassung` (und nach Fund 1 den Einsatzpräsenzdienst); § 83 Abs 3 alt schließt lit c aus.
Fix: Doc-Kommentar: vor 2027 ist für den Ausbildungsdienst ab dem siebenten Monat dieser Konstruktor zu wählen, nie `.zeitsoldat` (oder Konstruktor `ausbildungsdienst` mit Monat und `tatAm`).

**5. `Rechtsmittel.lean`, `einspruchRechtzeitig`: verspäteter Einspruch wird `offen`.** (Nachbesserung zu K1-3.)
Ist die Frist abgelaufen (`frist = .nein`) und wurde am selben Tag verzichtet, oder liegt ein Verzicht vor dem 1. 12. 2019 davor, gibt die Funktion `.offen`. Beispiel: `⟨2027,1,4⟩ ⟨2027,1,4⟩ ⟨2027,1,20⟩ false (some ⟨2027,1,20⟩) = .offen`; richtig `.nein` (feststehend schlägt offen).
Fix: in beiden `offen`-Zweigen `if frist = .nein then .nein else .offen`; Beispiel ergänzen.

## K3: kleiner

**6. §§ 65 und 72 haben ab 1. 1. 2027 neue Fassungen (`NOR40282404`, `NOR40282405`), § 23 ebenso (`NOR40282399`).** § 89 Abs 10 nennt § 65 Abs 3 und § 72 Abs 2: Die Sechswochenfrist des BVwG gilt nach § 65 Abs 3 nur noch für Grundwehrdiener, Zeitsoldaten und Aufschubpräsenzdienst, in § 72 Abs 2 entfällt sie. Die Rechenergebnisse ändern sich nicht.
`stand/` führt für §§ 65 und 72 kein `bekannt`; die Zeilen „@nicht-modelliert p65/abs3“ und „p72/abs2“ beschreiben nur die alte Fassung.
Fix: `bekannt` nachtragen, beide Zeilen und den Kopf (auch § 23 neu) ergänzen.

**7. `site/beitraege/fristen/HDG.md`: Die Beschwerde-Zeile verlinkt `NOR40160888`, gültig nur bis 31. 12. 2026.** Die Beispiele liegen 2027. Fix: `NOR40282404` verlinken (§ 65 Abs 1 wortgleich).

**8. `Fragen/HeerDisziplin2.lean`, Kopf:** „Fassung am 31. Dezember 2026“, alle Fragen rechnen aber mit Daten 2027 unter der neuen Rechtslage. Fix: „abgerufen am 31. Dezember 2026, einschließlich BGBl. I Nr. 127/2026“.

## Ohne Befund

- Die acht Fragen stimmen mit der eigenen Rechnung: 11./12. 1. 2027; Verzicht; 26. 3. (Karfreitag) bis 30. 3. 2027; 25 gegen 15 vH; kein Kostenbeitrag vor dem Kommandanten; 500 Euro bei 8.000 Euro Strafe; Entlassung; Vernichtung ab 3. 3. 2027.
- Fristen §§ 65, 66 (25./26. 3., 30./31. 3., 18./19. 1., 7. 1. 2027), § 67 Abs 2 und 3, § 72 Abs 5 (14. Tag `offen`), § 38 (360/500), §§ 50 und 80 Abs 8 (Sätze), § 52 Abs 1 und 3, §§ 5 und 8, beide Fristenzeilen.
- WDRG sonst: `geldbusse52`, `geldstrafe52` und `zusatzfolge` nehmen den Tag der Pflichtverletzung richtig; die übrigen Nachbesserungen des Erstreviews (K1-2, K1-4, K2-1 bis K2-4, K3-2, K3-6) sind umgesetzt.
- Randnotiz ohne Fund: § 50 Abs 1 nennt Zeitsoldaten nicht, obwohl sie ab 2027 ein Ausgangsverbot bekommen können (§ 46); `ersatzfall` fragt die Gruppe nicht ab. Ein Satz unter „Nicht modelliert“ würde das offenlegen.

## Erledigung

* Klasse 1: `einsatzpraesenzdienstBeginnt` nimmt den Tag der Pflichtverletzung (Zeitsoldaten vor 2027, § 80 Abs 2 Z 2 lit c und d, § 90 Abs 4); `aufhebungVerfuegungFristgerecht` sagt vor Eintritt der Rechtskraft `ja`.
* Klasse 2: Befund zu § 8 an den Code angeglichen; Doc-Kommentar zu `Dienstart`; verspäteter Einspruch bleibt trotz Verzicht `nein`.
* Klasse 3: neue Dokumentnummern der §§ 65 und 72 in `stand/`, Kopf, Fristenzeile und Kopf der Fragen.
