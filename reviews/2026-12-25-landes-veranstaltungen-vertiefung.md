# Semantische Prüfung: Landes-Veranstaltungsgesetze, Vertiefung (Teil A)

Umfang: `KtnVAG/Geltung.lean`, `KtnVAG/Verfahren.lean`, `NOeVAG/Geltung.lean` und die zugehörigen Fragen in
`Fragen/LandesVeranstaltungen.lean` (Pfade unter `AustrianLawLean/`). Gegen die RIS-Texte vom 25. 12. 2026 gelesen. Gebaut mit
`--wfail`, `tools/zitate.py` ist grün, die drei »…«-Zitate (LVwG NÖ) stehen wörtlich in den Quellen. Die Funde 1 bis 5 sind mit
`#eval` nachgestellt. Keine Rechtsauskunft.

## Klasse 1: falsche Antwort

1. **`KtnVAG.Verfahren.genehmigungsfiktion`, Verlängerung.** Eine rechtzeitig mitgeteilte Verlängerung (`zugestellt`) ergibt für
   immer `nein`: Zugang 5. 3. 2027, `tag` 1. 1. 2028 gibt `some .nein`. § 16 Abs 4 erlaubt nur eine einmalige, angemessene
   Verlängerung; was nach deren Ablauf gilt, darf nicht `nein` sein. Annahme 3 behauptet, die neue Dauer sei Eingabe, eine solche
   Eingabe gibt es nicht. Vorschlag: Versagung und Verlängerung trennen, neue Frist als Eingabe, ohne sie `offen`.
2. **Ebenda und `fristbeginn`, § 16 Abs 4.** Die Fristen beginnen erst mit dem „rechtzeitigen“ Einlangen. Das Wort steht im
   zitierten Wortlaut, fehlt aber im Modell: Ein verspäteter, trotzdem behandelter Antrag bekommt die Fiktion (`ja`). Zudem
   bedeutet `unterlagenVorgelegt = none` sowohl „nichts angeordnet“ als auch „angeordnet, noch nicht vorgelegt“; im zweiten Fall
   läuft die Frist im Modell ab dem Antrag, nach dem Gesetz noch gar nicht. `frage_ktn_fiktion` und
   `frage_ktn_versagung_sechs_wochen` nennen die Rechtzeitigkeit ebenfalls nicht.
3. **`NOeVAG.Geltung.ausnahme (.jugendorganisation false)`.** § 1 Abs 4 Z 10 nimmt nur „Kulturelle und sportliche Veranstaltungen
   sowie Veranstaltungen zum Zweck der Jugendbildung“ aus. Diese Voraussetzung fehlt: Jede Nicht-Tanzveranstaltung einer
   Jugendorganisation (etwa ein Vergnügungspark oder Flohmarkt) ist im Modell ausgenommen (`ja`). `jugendorganisation_tanz` und
   der Befund stützen das.
4. **`KtnVAG.Geltung.imFreiZeitraum`, nach Mitternacht.** Saal, Beginn 00.30, Ende 01.30 (`true 30 90`) gibt `some false`, obwohl
   das im Zeitraum 6.00 bis 2.00 Uhr liegt und nicht in 2.00 bis 6.00 (§ 6 Abs 1 lit j). Annahme 1 zählt ab dem Beginntag und
   verlangt `360 ≤ beginnMin`. Vorschlag: `endeMin ≤ 120` im Saal zulassen oder die Eingabe ausdrücklich auf den Vortag beziehen.
5. **`KtnVAG.Verfahren.pruefintervall true (some 8)` = 8.** § 12 Abs 3 gilt „Abweichend von Abs. 2“, also auch von dessen
   Vorbehalt für die Genehmigung, und sagt „alle fünf Jahre“. Ein längeres Intervall aus der Genehmigung darf bei gefährlichen
   Einrichtungen nicht vorgehen (mindestens `offen` bzw. als Lesart nennen). Kein Satz deckt diesen Fall ab.

## Klasse 2: Widerspruch zum Text

6. **`frage_ktn_heiligabend`** nennt „§ 8 Abs 1 lit c“ als Verbot am 24. Dezember. Abs 1 lit c betrifft Alkoholspiele; richtig ist
   § 8 Abs 3 Satz 1.

## Klasse 3: überzogen oder unvollständig

7. **`KtnVAG.Geltung.verbot`** kennt nur den Beginntag. Beginn 23. 12. um 22 Uhr mit Ende nach Mitternacht gibt
   `keinTagesverbot`, obwohl am 24. 12. Veranstaltungen verboten sind (ebenso in den Karfreitag hinein). Ende als Eingabe oder
   Annahme ausweisen.
8. **Befunde `KtnVAG/Geltung.lean`.** „Eine Betriebsfeier ist nur öffentlich, wenn die Gäste nicht persönlich geladen sind“ ist
   falsch: Mit Mitgliedschaft zur Teilnahme ist sie trotz Ladung öffentlich (Satz hat `hv`). „jede Veranstaltung“ am 24. 12.
   gilt nur für öffentliche, nicht nach § 1 Abs 2 ausgenommene; `verbot` prüft beides nicht.

## Klasse 4: kleinere Unschärfen

9. „Davor lautete § 8 Abs 3 anders“: Vom 1. 1. bis 10. 3. 2026 (`LKT40020002`) war Abs 3 wortgleich mit heute, neu ist nur Abs 4.
   `verbot_vor_novelle` und das `none` bleiben vertretbar.
10. `ueber5vH 439 2018` antwortet, obwohl § 3 erst seit 1. 12. 2018 so gilt (Prüfung nur gegen den 31. 12.).
11. § 1 Abs 2 lit b: Dass „sofern … Bildungszwecken dienen“ auch Schulen und Horte erfasst (nicht nur Volksbildungseinrichtungen),
    ist eine Lesart und sollte so genannt werden (`.schule false` = `nein`).
12. Der Doc-Kommentar „Vollendetes Alter … in Jahren“ steht am Feld `Kinobesuch.geburt` (ein Datum).

## PRUEFBLATT

- Selbst gelesen: Ktn § 5, § 17, NÖ § 15. Für die modellierten Antworten ändern § 5 und NÖ § 15 nichts. § 17 ist nicht wirkungslos:
  Er regelt, wann eine (auch fingierte) Berechtigung erlischt, und enthält eine Dreiwochenfrist für die Ruhensanzeige (Abs 6).
  Ktn § 5 und § 17 fehlen außerdem in beiden Abschnitten „Nicht modelliert“.
- Abfrage wiederholt: „VeranstaltungsG Krnt 2010“, Lvwg: 0 Treffer, stimmt. Zusätzlich Vfgh: 2 Rechtssätze (G110/2024,
  E3608/2023); sie bestätigen die Aufhebung zum 31. 12. 2025, fehlen aber im PRUEFBLATT und in der Abfrageangabe des Moduls.

---

# Teil B: NÖ Verfahren, Steiermark

## Klasse 1: falsche Antwort

1. `StmkVAG.Verfahren.wesentlicheAenderung`: § 18 Abs 2 sagt „insbesondere dann“. Drei fremde Tage ohne Nachteil geben `nein`
   (`drei_tage_grenze`), richtig ist `offen`. Außerdem löscht `gleichartigerErsatz` auch Z 1: 30 fremde Tage und ein Ersatz geben
   `nein`; Abs 3 nimmt nur den Ersatz selbst aus, nicht die daneben liegenden Veranstaltungstage.
2. `staetteBewilligungsbeduerftig`: § 15 Abs 1 Z 1 erfasst „regelmäßig oder dauernd“ bestimmte Stätten; die Zehn-Tage-Regel
   definiert nur „regelmäßig“. Eine dauernd bestimmte Halle mit 5 Tagen gibt `some false`. Es fehlt die Eingabe „dauernd“.
3. `behoerde (.mobil false)`: § 23 Abs 1 Z 1 lit d gibt die Gemeinde, „wenn sie eigenständig oder im Zusammenhang mit“ lit b oder c
   durchgeführt werden. Die eigenständige mobile Veranstaltung fehlt; `false` („nicht im Zusammenhang“) gibt die BVB.
4. `NOeVAG.Verfahren.verlaesslich7`: § 7 Abs 4 sagt, wann die Verlässlichkeit „jedenfalls“ fehlt. Ohne diese Gründe folgt nicht
   `ja`: `⟨0,0,0,.nein⟩` gibt `some .ja`. Es braucht eine Wertung (wie `StmkVAG.Geltung.Person.verlaesslich`); auch
   `verlaesslich_grenzen` und der Befund „noch erlaubt“ sind anzupassen.
5. `anpassungslehrgangZulaessig`: § 8a Abs 7 erlaubt den Lehrgang nur bei Z 1 (wesentlich andere Fächer) oder Z 2 (Tätigkeiten
   nicht umfasst). Beide fehlen; 6 Monate geben ohne jeden Unterschied `true`.
6. `StmkVAG.Geltung.Ausnahme.schule`: § 1 Abs 2 Z 4 verlangt Durchführung durch die Leitung oder, mit ihrem Einverständnis, durch
   Schüler, Kinder oder Erziehungsberechtigte. `mitEinverstaendnis` nennt nicht, wer durchführt; ein fremder Veranstalter mit
   Einverständnis wäre ausgenommen.
7. `StmkVAG.Verfahren.fristende`: Die Mitteilung wird gegen `(grundEnde …).frueh` geprüft, obwohl das Ende offen sein kann. Antrag
   5. 3. 2027 (Ende Samstag 5. 6. oder Montag 7. 6.), Verlängerung am 7. 6. mitgeteilt, Stichtag 1. 7.: `some .ja` (Fiktion),
   richtig `offen`.
## Klasse 2: fehlende Voraussetzung oder still entschiedene Lesart
8. `ohneAnzeige .anhaengig`: § 29 Abs 1 Z 5 verlangt eine „vorherige“ Anzeige. Der Zeitpunkt fehlt; eine nach der Veranstaltung
   eingebrachte, nicht zurückgewiesene Anzeige gibt `false`. Ebenso `frage_stmk_verspaetet` (Annahme „vor Beginn“ fehlt).
9. `StmkVAG.Verfahren.fristende`: Ein `neu` vor dem Grundende verkürzt die Frist (Antrag 1. 3., „Verlängerung“ auf 1. 4.: Fiktion
   am 2. 4.). § 11 Abs 3 erlaubt nur zu verlängern.
10. `StmkVAG.Geltung.klein` in `ausnahme` (Z 15, Z 16): 250 gesamt, 350 gleichzeitig gibt `nein`. Die „oder“-Frage des § 2 Z 9 ist
    laut `StmkVAG/Anzeige.lean` ungeklärt; der Dateikopf von Geltung nennt sie nicht, kein Satz zeigt den Unterschied.
11. `allgemeinZugaenglich`: `(a && !b) || c || d` liest lit a und b kumulativ, obwohl die Aufzählung mit „oder“ als Alternativen
    lesbar ist. Nicht unter „Annahmen und Lesarten“, kein Satz zur Gegenlesart.
12. `NOeVAG.Verfahren.staetteBewilligungsfrei`: § 10 Abs 2 Z 3 lässt die Bestätigung eines Fachkundigen (und nur eine „aktuelle“)
    bloß für Zelte und mobile Einrichtungen statt des Zertifikats zu, nicht für technische Geräte. `zertifiziertOderBestaetigt`
    fasst beides zusammen: ein Gerät mit bloßer Bestätigung wäre bewilligungsfrei.
13. `NOeVAG.Verfahren.z1`: „vollständig nachgereicht“ bezieht sich im Satzbau auf die Angaben. Ob eine ganz fehlende Anmeldung
    zwei bzw. vier Wochen vorher geheilt werden kann, ist mindestens offen; das Modell sagt `nein` (kein Grund).
## Klasse 4: Unschärfen
14. Kopf `StmkVAG/Verfahren`: „Fristfunktionen mit Anknüpfungstag vor dem 1. Mai 2020 geben `none`“ gilt nicht für `berichtBis`
    (31. 1. 2020 gibt 31. 5. 2020).
15. `empfangsbestaetigungBis`, `pruefungBis`, `berichtBis`: nacktes `plusMonate`; `anerkennung_fristen` legt Sonntag 28. 2. und
    Samstag 31. 7. 2027 ohne offene Verschiebung fest.
16. Kopf `StmkVAG/Verfahren`, Rechtsprechung: LVwG 43.19-6636/2022 hat neben dem Rechtssatz zu § 15 Abs 7 (…-12) einen zu § 18
    Abs 2 Z 2 (…-21, „kein Untersagungstatbestand“ für unbewilligte Änderungen); er fehlt.
17. `klein_gastgewerbezeit` rechnet mit 100 Personen gesamt und 301 gleichzeitig (unmöglich). `preisregel` nimmt `mengeMl = 0` an.
18. `frage_stmk_gluehwein` sagt nicht, dass die zwei Sorten kalt und gekennzeichnet sind; sonst wäre die Antwort „nein“.
19. `untersagung_nur_befugnis` beweist nicht „nur Befugnis“, sondern dass einzelne Gründe genügen. § 16 Abs 2 Z 4: „am Tag“ als
    Bezugszeitraum steht nicht im Text (Lesart genannt, Feld `ueber99Tags` entsprechend).
## PRUEFBLATT
- Stichproben „–“: NÖ §§ 5/6 und 11, Stmk §§ 12 und 17 gelesen. Stmk 12 und 17, NÖ 11 ändern keine modellierte Antwort; NÖ § 6
  Abs 4 (Auflagen) ist als nicht modelliert genannt.
- Nicht „–“ sein sollte NÖ § 17 Abs 2: Die Landesregierung kann die Zuständigkeit für Veranstaltungen über 500 Personen auf eine
  staatliche Behörde übertragen. Das berührt `NOeVAG.Anzeige.zustaendigkeit`; `Anzeige.lean` nennt § 17 nicht.
- Wiederholte Abfrage „VeranstaltungsG Stmk 2012“ (Vwgh): 7 Treffer wie angegeben; das Zitat aus Ra 2022/02/0217 stimmt.
- Inkrafttreten Z 15 (§ 32a Abs 8 nennt Z 15 und 16): `LST40022621` enthält Z 15 wortgleich, kein Fund.

## Erledigung

| Fund | Was geschehen ist |
|---|---|
| A1 Verlängerung | `genehmigungsfiktion` hat die Eingabe `verlaengert`; danach `offen` (`fiktion_bei_verlaengerung`) |
| A2 Rechtzeitigkeit, Unterlagen | Eingabe `antragRechtzeitig`; `fristbeginn` gibt ohne vorgelegte Unterlagen `none`; Fragen ergänzt |
| A3 Jugendorganisation | Merkmal „kulturell, sportlich, jugendbildend“ als Wertung |
| A4 Uhrzeit nach Mitternacht | im Saal zum Vortag gezählt (`frei_nach_mitternacht`) |
| A5 Prüfintervall | abweichendes Intervall bei gefährlichen Einrichtungen: `none` |
| A6 Zitatstelle Heiligabend | § 8 Abs 3 |
| A7 Veranstaltung über Mitternacht | unter „Nicht modelliert“ genannt |
| A8, A9, A11, A12 | Befunde, Geltungsbeginn, Lesart zu § 1 Abs 2 lit b und Doc-Kommentar berichtigt |
| A10 5 vH 2018 | erst für Kalenderjahre ab 2019 |
| A PRUEFBLATT | §§ 5 und 17 unter „Nicht modelliert“, VfGH bei der Rechtsprechung |
| B1, B2, B3 | „insbesondere“ ist offen, Ersatz nimmt nur sich aus; Eingabe „dauernd“; eigenständige mobile Veranstaltung bei der Gemeinde |
| B4, B5, B6 | Wertung „im Übrigen verlässlich“; Voraussetzung nach § 8a Abs 7; wer die Schulveranstaltung durchführt |
| B7, B9 | offenes Fristende bei der Mitteilung berücksichtigt; Verlängerung kann nicht verkürzen (`verlaengerung_grenzfaelle`) |
| B8 | Eingabe „vor Beginn eingebracht“ |
| B10, B11 | „oder“ in § 2 Z 9 und das Verhältnis von lit a und b in § 2 Z 6 als `offen` |
| B12, B13 | Bestätigung des Fachkundigen getrennt vom Zertifikat; fehlende Anmeldung nachgeholt: `offen` |
| B14, B16 bis B19 | Unterbrechung 2020 auch bei `berichtBis`; Rechtssatz ergänzt; Beispiele, Frage und Satzname berichtigt |
| B15 | nicht geändert: die Funktionen sind als rechnerisches Ende bezeichnet, eine Verschiebung wird dort nicht behauptet |
| B PRUEFBLATT | NÖ § 17 Abs 2 in `NOeVAG.Anzeige` unter „Nicht modelliert“ |
