# Semantische Gegenprüfung: RPflG, Zulassung, Ausbildung, Prüfung (§§ 23 bis 43, 46 Abs 2) und Exekutionssachen (§ 17)

Geprüft: `AustrianLawLean/RPflG/{Zulassung,Pruefung,Exekution}.lean`, `AustrianLawLean/Fragen/RechtspflegerAusbildung.lean`.
Methode: erst Gesetzestext und Fragen, dann der Code. Keine RIS-Abfrage (Sitzung vor 20:00); Rechtsprechung nur gegen die
vorhandenen Trefferlisten geprüft. Kein Lean-Lauf; alle Funde sind am Quelltext belegt.

Die wörtlichen Zitate der Modulköpfe stimmen mit dem Gesetzestext überein. Die Fragen zu Zulassung, weiterem Arbeitsgebiet,
Abwesenheit, Versäumnis, Abstimmung und Pfändung gehen mit der eigenen Antwort überein. `ergebnis_ist_mitte`,
`nicht_bestanden_gdw`, die Viertelgrenze und die 30 Monate passen zum Text.

## Klasse 1

1. **§ 42 Abs 1 Z 2 EO gilt als Z 2a.** `Exekution.Aufschiebungsgrund.genannt` kodiert Z 2a als `.eo42 2`; der Docstring sagt, eine
   Ziffer 2 ohne a komme nicht vor. Das ist falsch: § 42 Abs 1 Z 2 EO (Wiederaufnahme, Wiedereinsetzung, Aufhebung eines
   Schiedsspruchs) steht neben Z 2a (Zitat im Repo, `EO/Aufschiebung42.lean`). § 17 Abs 2 Z 4 nennt nur Z 2a, 3, 4 und 6.
   Gegenbeispiel: Antrag nach Z 2 zur Hereinbringung, eingegeben als `.eo42 2`, ergibt `.rechtspfleger` statt `.richter`.
   Abhilfe: eigener Konstruktor für Z 2a, `.eo42 2` nicht genannt.

## Klasse 2

2. **Gemeinsame Geschäfte in Exekutionssachen.** § 16 Abs 1 („Jeder Wirkungskreis (§§ 17 bis 22) umfaßt“) gilt auch für
   Exekutionssachen (Ordnungsstrafe, Bestätigung der Rechtskraft, Verfahrenshilfe, Rechtshilfe). `Exekution.Geschaeft` hat dafür
   keinen Fall; der Befund „Was § 17 nicht nennt, ordnet das Modell dem Richter zu“ und `.anderesGeschaeft` ergeben `.richter`.
   § 17 nennt diese Geschäfte in Abs 2 nicht, sie gehören trotzdem zum Wirkungskreis. Weder Befund noch „Nicht modelliert“ sagen das.
3. **Vorbehalt „Beschwerde“ gegen § 17 Abs 2 Z 5.** `zustaendig` mit `.vollzugsbeschwerde .hereinbringung` und
   `vorbehalte.beschwerde = true` ergibt `.richter`. Wer eine Vollzugsbeschwerde eingibt, setzt das Feld naheliegend. Z 5 weist sie
   dem Rechtspfleger zu. Dass § 16 Abs 2 Z 3 diese Beschwerden nicht meint, sollte im Feld oder Modulkopf stehen (als Lesart), oder
   das Feld wird bei Z 5 nicht angewandt.
4. **Befund verkehrt herum.** `Zulassung`, „Befunde“: „Mindestens 30 Arbeitstage Abwesenheit je Ausbildungsjahr zählen mit.“
   Richtig ist „höchstens 30“ bzw. „bis zu 30“ (so auch `frage_abwesenheit`). Bei 10 Fehltagen zählen 10.
5. **Zwei Befreiungen vermengt.** Docstring `beispiel_vorpraxis`: „Wer sechs Monate Vorpraxis hat, muss weder in die
   Geschäftsstelle noch in den Gerichtsvollzieherdienst“. § 27 Abs 2 verlangt sechs Monate in der Geschäftsstelle des
   Arbeitsgebiets, Abs 4 sechs Monate im Gerichtsvollzieherdienst; das eine befreit nicht vom anderen. Auch der Docstring von
   `vorpraxisBefreit` und der Parametername sollten sagen, dass die Monate je Dienst gezählt werden.
6. **Prüfungsurlaub ohne Prüfung.** `pruefungsurlaubTage .weiteresArbeitsgebiet .grund = some 5`. Nach § 26 gibt es dort keine
   Grundlehrgangsprüfung; für `.mahnsachenAltbestellung .grund` gibt das Modell richtig `none`.
7. **Richterausbildung ohne Grundlehrgang.** § 25a Abs 2 knüpft an „Nach Absolvierung des Grundlehrganges“.
   `richterUndVorsteherInOrdnung` kennt die Ausbildungsart nicht und gibt auch für § 26 und § 46 Abs 2 (kein Grundlehrgang; bei
   Mahnsachen drei Monate Gesamtdauer) `some false` ohne drei Richtermonate. Das ist eine offene Lesart, nicht markiert.
8. **70 Prozent gegen § 27 Abs 4.** `verteilungInOrdnung` gibt für die vorgeschriebenen drei Monate im Gerichtsvollzieherdienst
   (mindestens halbe Wochendienstzeit, Vorbereitung also höchstens 50 Prozent) `some false`. Der Zeitraum, auf den sich die
   Anteile beziehen, und das Verhältnis zu § 27 Abs 4 und § 25a Abs 2 (Richter, Vorsteher) stehen nirgends.
9. **Geltungsbeginn behauptet, nicht eingebaut.** `Zulassung`, „Geltungsbeginn“: „die Funktionen dazu setzen denselben Beginn“
   (§ 25 Abs 2, § 26). `dauerMonate`, `grundlehrgangNoetig` und `nachfristGewahrt` haben keinen Datumsparameter. Der Docstring von
   `beginn2009` schreibt außerdem § 45 Abs 5 die §§ 25 bis 28 ganz zu; Abs 5 nennt § 25 Abs 1 Z 1, § 25a, § 27 Abs 3, § 27a, § 28,
   § 30 (und § 24 Abs 2 und 3), nicht § 25 Abs 2, § 26, § 27 Abs 2 und 4.

## Klasse 3

10. **Zweimal durchgefallen, welche Prüfung?** `antrittZulaessig` zählt je Prüfung („dieser Prüfung“, Lesart nicht als solche
    markiert). `frage_rechtspflegerausbildung_dritter_antritt` fragt nach „der Rechtspflegerprüfung“: Je ein Fehlschlag bei
    Grundlehrgangs- und Arbeitsgebietsprüfung wäre auch „zweimal“, ein weiterer Antritt aber offen. Frage auf „dieselbe Prüfung“
    stellen. Ob der Zähler nach neuerlicher Zulassung (§ 28 Abs 1 Satz 3) neu beginnt, ist nicht erwähnt.
11. **Monatsfrist des § 34 Abs 1.** Der Text verlangt „zwischen dem jeweiligen Lehrgangsende und der Prüfung ein Zeitraum von
    längstens einem Monat“. Ende 8. März, Prüfung 9. April: dazwischen liegen 9. März bis 8. April, also ein Monat. Das Modell sagt
    `.nein`. Diese Zählweise ist vertretbar, sollte aber als Lesart mit Gegenlesart stehen.
12. **Rechtsprechung nicht gelesen.** VwGH Ro 2023/12/0058 (§ 23 alte Fassung) steht nur in der Trefferliste; ein gespeicherter
    Text wurde nicht gefunden. Der Kopf sagt „nicht übernommen“, nicht „nicht gelesen“; er kann den Befund „§ 23 gibt einen Anspruch“
    berühren. Ebenso hat die Justiz-Fundstelle 3Ob82/86 (RS0072259) in der Trefferliste keine Normangabe und kein Text liegt vor;
    „keine Rechtssätze zu § 17 / §§ 31 bis 43“ ist damit nicht gesichert. Vor dem Abschluss beide lesen.

## Klasse 4

13. Der Docstring von `musterRichter` beschreibt drei Personen, definiert ist eine.
14. `senatRichtig` prüft die Bestellung nach § 36 nicht; „richtig besetzt“ ist nur nach § 37 gemeint.
15. `@key p25/abs1/z2` und `z3` an `grundlehrgangNoetig` decken Arbeitsgebietslehrgang und Arbeitsgebietsprüfung nicht ab.
16. `nichtBeruecksichtigt_hoechstens` ist eine Umformung der Definition und nicht als ausgewiesen gekennzeichnet.
17. § 25a Abs 2 sagt „dreimonatige“; das Modell nimmt jede Zahl ab 3 an.
18. `antragsausgang` setzt „Gerichtsbedienstete“ (§ 23) voraus, ohne Eingabe und ohne ausgewiesene Annahme.
19. Befund zur Abstimmung: Die Aussage über die zweite Zuzählweise (nächste abgegebene Note) ist richtig, aber nicht bewiesen.

## Erledigung

| Nr. | Erledigung |
| --- | --- |
| 1 | Behoben: eigener Konstruktor `Aufschiebungsgrund.eo42z2a`; `.eo42 2` geht an den Richter. |
| 2 | Behoben: `Geschaeft.gemeinsam` übernimmt die Geschäfte des § 16 Abs 1; fehlt deren Bedingung, `offen`. |
| 3 | Behoben als ausgewiesene Lesart: `vorbehaltGreift` wendet den Beschwerdevorbehalt nicht auf Vollzugsbeschwerden an. |
| 4 | Befundtitel: „bis zu 30“. |
| 5 | Docstring zu `beispiel_vorpraxis` trennt die beiden Befreiungen. |
| 6 | `pruefungsurlaubTage .weiteresArbeitsgebiet .grund = none`. |
| 7 | `richterUndVorsteherInOrdnung` nimmt die Ausbildungsart; ohne Grundlehrgang `none`. |
| 8 | Docstring: Anteile beziehen sich auf die übrige Ausbildungszeit. |
| 9 | Kopf und Docstring zu den Stichtagen berichtigt; frühere Fassungen gelesen und im Kopf beschrieben (BGBl. I Nr. 147/2008 enthält keine Übergangsregel). |
| 10 | Frage sagt „dieselbe Prüfung“; Zählung je Prüfung als Lesart. |
| 11 | Der Tag nach dem Monatstag ist `offen`. |
| 12 | VwGH Ro 2023/12/0058 gelesen und zitiert; Aussagen zur Rechtsprechung auf die tatsächlichen Suchen beschränkt. |
| 13 bis 19 | Docstrings berichtigt, Umformung als ausgewiesen markiert, Annahme „Gerichtsbedienstete“ genannt, `@key` zu § 25 Abs 1 Z 2 und 3 durch Vermerk ersetzt. |
