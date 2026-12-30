# Review: Kunstrückgabegesetz (§ 1 Abs 1, § 3 Abs 7, § 4 Abs 1), 30. 12. 2026

## Umfang

`AustrianLawLean/KunstRG/Rueckgabe.lean` und `AustrianLawLean/Fragen/KunstRG.lean` gegen den RIS-Text (Stand 30. 12. 2026). Die eigene Lesung des Textes entstand vor dem Blick in das Modell. Nicht geprüft: Build, Vorfassung, Materialien, Dokumentnummer zu § 1, Rechtsprechungssuche.

Ohne Befund: 8./9. Mai 1945 in `ziffer1`; Zeitraum von `ziffer2a`; Stimmengleichheit und Richtung des Quorums in `beschlossen`; Tag vor, am und nach dem Jahrestag in `befreiungFrist`; 29. Februar (Klemmung auf den 28.).

## Befunde

### Klasse 1 (falsches Ergebnis)

1. `Rueckgabe.ziffer2a`: An den Endtagen kommt `.offen` vor der Prüfung der übrigen Merkmale. Die Z 2a verlangt „zwar rechtmäßig … übergegangen“, „außerhalb des Gebietes der heutigen Republik Österreich“ und „vergleichbar“. `ziffer2a ⟨1933,1,30⟩ .ja .nein .ja` (Geschäft im heutigen Österreich) gibt `.offen`, richtig ist `.nein`, wie auch immer man „zwischen“ liest (feststehend schlägt offen). Abhilfe: an den Endtagen `Wertung.und .offen (…)`.
2. `Rueckgabe.befreiung` (`erfasst := .nein`, Docstring „greift die Befreiung nicht“): § 4 Abs 2 gibt für Gut, das eine Gebietskörperschaft unter gleichzuhaltenden Voraussetzungen übereignet, „die Ausnahmen vom Denkmalschutzgesetz gemäß Abs. 1“ (Anzeige, keine Verweigerung binnen sechs Wochen). Ein Landesmuseum übereignet 2015, zeigt an, das Bundesdenkmalamt schweigt: `erfasst` ist `.nein`, die Antwort für 2026 ein sicheres `.nein`, das Gesetz befreit. Der Kopf sagt nur, Abs 2 werde nicht gerechnet. Abhilfe: in diesem Zweig `.offen`, oder Abs 2 als eigene Eingabe.
3. `Rueckgabe.beschlossen`: Die Vertretung der Finanzprokuratur ist Mitglied „mit beratender Stimme“ (§ 3 Abs 2 Z 2); ihre Stimme zählt nicht zur Mehrheit. Das Modell hat dafür weder Eingabe noch Annahme. 8 Mitglieder, 5 anwesend samt Finanzprokuratur, diese stimmt mit zwei anderen dafür, zwei dagegen: `beschlossen … 8 5 3 2 = .ja`; richtig 2 zu 2, kein Beschluss. Mindestens: `ja`/`nein` als Stimmen der Stimmberechtigten ausweisen, mit Beispiel; ob die beratende Person beim Anwesenheitsquorum mitzählt, als Lesart nennen.

### Klasse 2 (falsche Lesart oder Grenze)

4. `Rueckgabe.rueckgabefaehig`: Der Einleitungssatz von § 1 Abs 1 verlangt „Kunstgegenstände und sonstiges bewegliches Kulturgut“ aus „Bundesmuseen und Sammlungen“ (samt Bundesmobilienverwaltung) oder „aus dem sonstigen unmittelbaren Bundeseigentum“. Weder Eingabe noch Annahme; `imBundeseigentum` deckt nur das Eigentum. Ein Gebäude oder ein Gegenstand im Eigentum eines ausgegliederten Rechtsträgers mit Z 3 ergibt nach den Eingaben `.ja`.
5. `Fragen.KunstRG.frage_beirat_beschlussfaehig` (ebenso die Beispiele zu `beschlossen`): „Der Beirat … hat sieben Mitglieder.“ Nach § 3 Abs 2 sind es fünf Ressortvertretungen, eine der Finanzprokuratur und zwei Fachleute, also acht, mit Z 4 neun. Sieben sind höchstens die Stimmberechtigten. Das Ergebnis `.nein` bei drei Anwesenden bleibt.

### Klasse 3 (Wortlaut, Überbehauptung)

6. Modulkopf: „antworten alle Funktionen mit einem Datum vor dem 24. November 2009 mit `offen`“ stimmt nicht: `ziffer1 ⟨1945,5,9⟩ .ja .ja = .ja`, `ziffer2a` rechnet mit Daten von 1933 bis 1945, `befreiung .nein` gibt auch vor dem Stichtag `.nein`. Gemeint sind Stichtag bzw. Tag der Übereignung in `rueckgabefaehig`, `befreiungFrist` und `beschlossen`.
7. `## Befunde`, zweiter Punkt: „Die Befreiung endet mit dem Jahrestag“ widerspricht dem `.offen` am Jahrestag. „gilt das Denkmalschutzgesetz wieder“ sagt zu viel: § 4 Abs 1 setzt nur die Bestimmungen „über die freiwillige Veräußerung und die Verbringung ins Ausland“ aus.
8. `## Annahmen`: „`offen` ist die Voreinstellung“. Keine Funktion hat eine Voreinstellung.

### Klasse 4 (Prosa und Beispiele)

9. Docstrings: `befreiungFrist` beschreibt eine Eingabe `erfasst`, die nur `befreiung` hat. `befreiung_nach_jahrestag` („ist kein Tautologie … ohne den Jahrestag“) und `lt_asymm_bool` („Kein Datum liegt ‚vor‘ dem Tag, an dem es ‚nach‘ ihm liegt“) sind unverständlich.
10. Beispiele fehlen für `ziffer2` (keines), `ziffer2a` (keines, auch nicht 29. 1./30. 1. 1933 und 8./9. 5. 1945), für `befreiungFrist` mit Tag vor der Übereignung und für die Lesart „Enthaltung ist keine abgegebene Stimme“ (etwa 4 anwesend, 1 Ja, 0 Nein).

## Erledigung

| Fund | Erledigung |
| --- | --- |
| 1 (`ziffer2a`, Endtage) | behoben: ein sicheres `nein` eines Merkmals bleibt auch an den Endtagen `nein`; Beispiel ergänzt |
| 2 (`befreiung`, `erfasst = nein`) | behoben: nach dem Jahrestag `nein` (Abs 2 verweist auf dieselben Ausnahmen); innerhalb der Frist nur `ja` bei `erfasst = ja`, sonst `offen`; Beispiele ergänzt |
| 3 (`beschlossen`, Finanzprokuratur) | Lesart benannt: die Finanzprokuratur mit beratender Stimme zählt als Mitglied, nicht als abgegebene Stimme; im Kopf und in der Funktion vermerkt, Beispiel bei 4 von 8 |
| 4 (`rueckgabefaehig`, Kulturgut) | behoben: neue Eingabe `kulturgutAusBundesbesitz`, Beispiel für fehlendes Kulturgut ergänzt |
| 5 (Beirat, sieben Mitglieder) | behoben: Beirat hat acht Mitglieder ohne Z 4 (Frage und Beispiele angepasst) |
| 6 (Kopf, Stichtag) | behoben: Stichtag ist der Tag der Übereignung bzw. des Beschlusses |
| 7 (Befunde, Jahrestag) | behoben: Ausnahme gilt nach dem Jahrestag nicht mehr; am Jahrestag offen; Formulierung ohne „Denkmalschutzgesetz gilt wieder“ |
| 8 (Annahmen, „Voreinstellung“) | behoben: Satz gestrichen |
| 9 (Docstrings) | behoben: `befreiungFrist` ohne `erfasst`; Sätze umformuliert |
| 10 (fehlende Beispiele) | ergänzt: `ziffer2`, `ziffer2a` (vier Fälle), Tag vor der Übereignung, Enthaltung |
