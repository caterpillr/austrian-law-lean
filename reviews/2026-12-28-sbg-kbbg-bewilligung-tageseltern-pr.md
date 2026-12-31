# Zweites Review: S. KBBG 2019 (Salzburg), Bewilligung, Dienstzeit, Tageseltern, Fragen, Übersichtszeilen

Stand 28. 12. 2026. Geprüft gegen den gespeicherten Gesamttext des RIS, ohne RIS-Abruf und ohne `lake build`. Keine Rechtsauskunft.
Klassen: 1 falsches Ergebnis, 2 irreführende Aussage, 3 klein. Die nachgerechneten Schwellen, Stundenwerte, Fristen und Übergangsfälle
(§§ 7, 9 bis 11, 32, 37d, 38c, 42, 80) stimmen sonst mit dem Text.

## Funde

1. **Klasse 1 (Randfall).** `AustrianLawLean/SbgKBBG/Tageseltern.lean:359-360`. § 42 Abs 1 Z 2: „wenn diese nicht ganztägig betreut werden“.
   Ohne jüngere Kinder entscheidet trotzdem `juengereGanztags`: `zahlZulaessig ⟨0,6,0,true,true,0,0⟩` ist `nein`,
   `⟨0,6,0,false,true,0,0⟩` ist `offen`, obwohl beide Male dieselben sechs ganztägigen Schulkinder da sind.
   Vorschlag: Die Ganztagsangabe einer leeren Gruppe nicht lesen.

2. **Klasse 2.** `site/fristen.md:492`. Die Zeile nennt nur die 5 Jahre des § 37d. § 38c Z 1: Die Genehmigung der Räume erlischt „nach Ablauf
   von einem Jahr“ ohne aufgenommene Betreuung, und ohne sie darf nicht betreut werden (§ 36 Z 2). Beispiel: beide Genehmigungen am
   4. 1. 2027, Beginn 2029: nach der Zeile rechtzeitig, die Raumgenehmigung ist erloschen. Außerdem steht als Beginn nur „Erteilung der
   Genehmigung“; nach § 37d Z 2 lit b läuft die zweite Frist „ab der Einstellung der letzten … Betreuungsaufnahme“.

3. **Klasse 2.** `site/meldepflichten.md:65`. „an einen weiteren Standort oder in andere Räume wechseln“: § 39 Abs 1 Z 2 ist „die zusätzliche
   Aufnahme“ an einem weiteren Standort, kein Wechsel. Z 5 fehlt ganz: „eine jede Änderung von für die Erteilung einer Genehmigung gemäß
   § 37 maßgeblichen Umständen“ ist im Vorhinein anzuzeigen (etwa eine gesundheitliche Änderung).

4. **Klasse 2.** `Tageseltern.lean:50-51, 64-65, 470-472` und `site/befunde.md` (letzte Zeile). Der Befund „ein ganzes Jahr auseinander“ liest
   § 4 Z 3 lit a nicht: Kinder sind Personen, „die zu Beginn des jeweiligen Kinderbetreuungsjahres das 14. Lebensjahr noch nicht vollendet
   haben“; Tageskind ist ein Kind (Z 10). Für den 1. 9. 2014 ist das 14. Lebensjahr zu Beginn von 2028/29 nach der Vortagslesart sicher
   und nach der Geburtstagslesart wohl (mit Tagesbeginn) vollendet. `alterZulaessig … ⟨2014,9,1⟩ ⟨2029,8,31⟩ = some .offen` und der Befund
   sind damit mindestens ohne diese Gegenstelle. Vorschlag: § 4 Z 3 in Lesarten und Befund nennen oder den Befund streichen.

5. **Klasse 2.** `AustrianLawLean/Fragen/KinderbetreuungSalzburg.lean:33-37`. „Stehen ihr wöchentlich mindestens 7 Stunden … zu? Ja.“
   § 32 Abs 1 gibt die Stunden „pro Gruppe“, Abs 3: Der Rechtsträger hat sie „dem pädagogischen Personal zuzuteilen“ und kann ein
   Jahreskontingent festlegen. Beispiel: Jahreskontingent, in einzelnen Wochen weniger als 7 Stunden. Der Modulkopf hält die Zuteilung
   selbst offen (`Dienstzeit.lean:33-34`). Vorschlag: „sieht das Gesetz für ihren Einsatz … vor; Zuteilung nach Abs 3“.

6. **Klasse 3.** `Bewilligung.lean:318-321, 68-74`. § 9 Abs 6 zweiter Satz (die Prüfung nach § 7 „kann entfallen“, wenn schon eine
   Organisationsform genehmigt ist) ist weder modelliert noch als nicht modelliert genannt. Beispiel: bestehender privater Träger,
   `voraussetzungen (.privat .nein .nein) .ja .ja = .nein`, `entscheidung` dann `nachAbs8`. Ebenso fehlt in der Liste § 10 Abs 2 zweiter
   Satz (Untersagung binnen fünf Monaten bei Unzuverlässigkeit).

7. **Klasse 3.** `Tageseltern.lean:324-326` (`darfUntersagen`). § 39 Abs 1: „hat … zu untersagen“ und „§ 37c Abs 5 ist sinngemäß anzuwenden“.
   Die Funktion sagt `ja`, ohne die Alternative (Bedingungen, Auflagen, Ausnahmen bei sicherer Betreuung) und ohne die Pflicht zu nennen.
   Beispiel: fehlende Voraussetzung, durch Auflage heilbar: `darfUntersagen ⟨2027,3,1⟩ ⟨2027,4,1⟩ .nein = .ja`.

8. **Klasse 3.** `Bewilligung.lean:56-59, 77`. `finanzkonzept_immer` und `oeffentlich_ohne_paragraph7` sind `rfl`, stehen aber als Befund bzw.
   Schlüsselsatz der Modultabelle (AGENTS: nicht für entfaltete Definitionen).

9. **Klasse 3.** `Dienstzeit.lean:51-52`. „Bei … gleichem Einsatz gibt ein größeres Ausmaß nie eine kleinere Grundzahl“:
   `mehr_ausmass_nie_weniger` spricht nur über `paedagogisch`; für die sonderpädagogische Kraft ist das dort konstant 0, die Grundzahl
   des Abs 2a (`sonderKindergartenGrund`) ist nicht bewiesen. Vorschlag: Befund auf die pädagogischen Fachkräfte einschränken.

10. **Klasse 3.** `AustrianLawLean/Alltagsfristen/Uebersicht.lean:2214-2218`. Nur der erste Teil liest `dauer`, der zweite hat den 5. 1. 2032
    fest eingetragen; mit `.jahre 4` ginge `dauer_passt_sbg_tageseltern` weiter durch. Vorschlag: den Folgetag aus `dauer` rechnen.

## Erledigung

1 behoben (`alterRegel`: ohne jüngere Kinder offen, Beispiel). 2 behoben (Fristenzeile auf § 38c, 1 Jahr, Frist der Betreuungsgenehmigung in der Zeile genannt).
3 behoben (Zeile der Meldepflichten). 4 behoben (§ 4 Z 3 im Dateikopf und im Befund; Ergebnis bleibt offen). 5 behoben (Frage und Antwort).
6 behoben („Nicht modelliert“). 7 beantwortet (Docstring nennt § 37c Abs 5 und den Wortlaut; Auflagen sind Ermessen). 8 behoben (Befund und Modultabelle ohne die `rfl`-Sätze).
9 behoben (Befund eingeschränkt). 10 behoben (Folgetag aus der Dauer gerechnet).

## Nachtrag der Schlussdurchsicht

`ie_nie_mehr_als_zwei` sagte ‚nie‘, § 42 Abs 6 nimmt aber nach einer nachträglichen Feststellung des Bedarfs die Z 2 (und damit die Grenze von
zwei Kindern) bis zum Ende des Kinderbetreuungsjahres aus. Der Satz heißt jetzt `mehr_als_zwei_ie_unzulaessig` und nennt die Ausnahme;
`zahlNachFeststellung` rechnet sie, mit `offen`, wo der Text schweigt. Rechtssätze von OGH und VfGH zur Norm ‚S.KBBG‘ abgefragt: keine.
