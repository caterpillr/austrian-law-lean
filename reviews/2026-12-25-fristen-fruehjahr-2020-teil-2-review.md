# Review: Fristen im Frühjahr 2020, zweiter Teil (Zweig covid-fristen-2)

Inoffiziell, keine Rechtsauskunft. Bericht eines KI-Agenten der Maintainer.

Geprüft: `git diff main...covid-fristen-2`. Nichts gebaut, keine Mutation, kein Gate, im Arbeitsbaum nichts geändert. Keine Rechtsauskunft.

## Befunde

1. **Klasse 2 (unehrlicher Ergebnistyp), § 534 Abs 3 ZPO mit § 611 Abs 2 ZPO (Z 6), `10001699/p534/abs3`** — `ZPO/Wiederaufnahmsklage532.lean` (`zehnJahresEnde534`, `zehnJahresgrenze534`).
   Für Rechtskraft 1. März 2016 sagt das Modell sicher, die Grenze laufe bis 10. April 2026. OGH 4 Ob 199/22a lässt Rz 22 aber ausdrücklich offen, ob § 2 eine Zehnjahresfrist hemmt: »lässt sich den Materialien nicht ausdrücklich entnehmen (aA offenbar Kolmasch, …). Diese Frage braucht hier jedoch nicht abschließend geklärt werden«.
   Richtig: Ergebnis `offen` zwischen dem Ende ohne und mit den 40 Tagen; die Stelle im Modulkopf, in den Annahmen des Bausteins und im Paketbericht nennen (dort steht nur die richtlinienkonforme Reduktion zum PHG). Die 40 Tage für kurze Verjährungsfristen sind dagegen gedeckt (4 Ob 210/23w; 8 Ob 99/25d zu § 44 AktG).

2. **Klasse 1, § 63 Abs 1 und § 64 GBG** — `GBG/Loeschungsklage.lean` (`klagerecht63`, Aufrufer `GBG/Loeschungsverfahren.lean:232` und `Fragen/Wohnungskauf.lean`).
   Zwei Antworten auf dieselbe Frage: `klagerecht63 true false r none ⟨2017,6,1⟩ ⟨2020,7,13⟩ .ja` rechnet 1. Juni 2020 (Pfingstmontag, also 2. Juni) und ergibt `erloschen`; `klagerecht63MitZustellung` ergibt für dieselben Daten `nichtVerfristet`. Auch die 60 Tage rechnet `klagerecht63` ohne § 2; ein Vorbehalt fehlt im Doc-Text und im Modulkopf.
   Richtig: § 2 auch in `klagerecht63` (bzw. `offen`), oder ein ausdrücklicher Vorbehalt und `offen` für Fristen, die in den Zeitraum reichen.

3. **Klasse 1, § 227 Abs 3 AktG, `10002070/p227/abs3`** — `AktG/Glaeubiger226.lean` (`rechtzeitig227`, Beispiele um Zeile 427).
   Eintragung bekannt gemacht am 10. März 2020, fünf Jahre: Das Beispiel behauptet, am 11. März 2025 sei es zu spät. Nach der Regel dieses Pakets (wie bei § 44 und § 56 AktG) kommen 40 Tage dazu: 19. April 2025 (Samstag vor Ostern), also 22. April 2025.
   Richtig: über `HemmungFruehjahr2020.endeMonate` rechnen und das Beispiel berichtigen.

4. **Klasse 2, weitere Klage-, Antrags- und Verjährungsfristen ohne § 2 und ohne Vorbehalt.**
   Der Paketbericht nennt als offen nur EPG, JN § 87a, EO § 44, ZPO §§ 610/611, LandesVergabe, GSpG (und im IO-Teil Anfechtungs- und Nichtigkeitsklage). Außerdem rechnen ohne Hemmung und ohne Hinweis u. a.: `GBG/Streitanmerkung.klage67InFrist` (60 Tage, Klage), `WEG/Vorzugspfandrecht.wahrung27` (§ 27 WEG, Klage), `AktG/Ersatzansprueche134.geltendmachungRechtzeitig135` (sechs Monate, Klage), `AktG/SchaedlicherEinfluss.verjaehrungRechtzeitig101`, `AktG/VorstandPflichten.verjaehrung79`, `AktG/Sonderpruefung130.verjaehrtSonderpruefer132`, `AktG/VerschmelzungGmbH234a.verjaehrungEnde234b`, IO-Antragsfristen (`AbschoepfungObliegenheiten`, `AbschoepfungGlaeubiger`, ein bzw. drei Jahre, „setzt Recht seit 2021 voraus“ je Funktion nicht geprüft) und die allgemeinen Verjährungsfristen über `Grundlagen.MaterielleFrist` (ABGB).
   Von den im Bericht selbst genannten offenen Modulen hat nur LandesVergabe einen Vorbehalt im Kopf; EPG, JN (`Wahlgerichtsstand`), EO (`Aufschiebung42`), ZPO § 611 und GSpG haben keinen.
   Richtig: Vorbehalt in jeden dieser Köpfe und die Liste im Bericht als unvollständig kennzeichnen; die kurzen Klagefristen (§ 67 GBG, § 27 WEG, § 135 AktG, EO § 44) sind mit `ende`/`endeMonate` einfach nachzuziehen.

5. **Klasse 1, § 12 2. COVID-19-JuBG mit § 55 GBG** — `GBG/RangordnungWirkung.lean` (`abgelaufenVorKundmachung`).
   Die Prüfung, ob die Frist vor dem 5. April abgelaufen war, nimmt das unverschobene Ende. Bewilligung 4. April 2019: rechnerisches Ende Samstag, 4. April 2020, die Frist lief also bis Montag, 6. April, und war beim Inkrafttreten des § 12 noch offen. Das Modell (und das Beispiel `⟨2019,4,4⟩ ⟨2020,5,14⟩`) sagt trotzdem `offen`.
   Richtig: das nach `fristGB` verschobene Ende mit dem 5. April vergleichen; dann `ja` bis 14. Mai 2020.

6. **Klasse 1 (Grenztag), § 7 Abs 4 und § 17 Abs 8 2. COVID-19-JuBG** — `IO/Eigenverwaltung.lean` (`annahmefrist170`).
   § 7 tritt „mit 30. Juni 2021 außer Kraft“ (nicht „mit Ablauf“); das RIS führt die Fassung von § 7 (`NOR40222511`) bis 29. Juni 2021. Das Modell behandelt den 30. Juni als letzten Geltungstag (auch Beispiel und Doc-Text „dem letzten Tag des § 7“).
   Richtig: 29. Juni als letzten Tag, oder den 30. Juni als `offen`.

7. **Klasse 4, Bericht und CORRECTIONS.md: veröffentlichte Ergebnisse fehlen.**
   Über `Beschlussanfechtung41.fristendeNach41`, `Haftung25.fuenfJahreAbNach25` und `Anmeldung9` ändern sich auch `AktG/Anfechtung195.klageRechtzeitig197` (§ 197 Abs 2 AktG, auch in `Fragen/Gesellschaften` verwendet), §§ 30f, 33, 52, 64, 83 GmbHG (`Aufsichtsrat30a`, `Aufsichtsrat30k`, `Kapitalerhoehung52`, `Stammeinlagen61`, `Kapitalerhaltung82`). Im Bericht steht davon nur § 33; CORRECTIONS.md verweist auf diese „Einzelliste“. Außerdem heißt es im Bericht „SchiedsspruchsG § 611“ statt ZPO § 611.
   Richtig: Module nachtragen, § 197 AktG in CORRECTIONS.md nennen, Gesetzesname berichtigen.

8. **Klasse 3, § 95 EheG und EPG: Satz schwächer, Begründung falsch** — `EheG/Aufteilung.lean` (`aufteilung_nach_einem_jahr_erloschen`), `EPG/Aufteilung.lean`.
   Die neue Voraussetzung `covidBis ≤ rechtskraft` schließt auch alle Rechtskrafttage vor dem 22. März 2019 aus, für die der Satz weiter gilt (das Jahr endete vor dem Zeitraum). Der Doc-Text („davor zählt die Hemmung … mit“) ist für diese Fälle falsch; der EPG-Doc-Text nennt die neue Voraussetzung gar nicht.
   Richtig: Voraussetzung „Rechtskraft ab 30. April 2020 oder Ende des Jahres mit Verschiebung vor dem 22. März 2020“, Doc-Texte anpassen.

9. **Klasse 3, Grenztests fehlen.** Für `klageRechtzeitig56`, `klagemonatEnde225`, `fristendeNach48`, `fuenfJahreAbEintragungNach10` und `klageRechtzeitig197` gibt es im jeweiligen Modul keinen Fall aus dem Frühjahr 2020 (`klageRechtzeitig44` nur mittelbar über § 145). `klagerecht63MitZustellung_ende` hat vier starke Voraussetzungen und kein Beispiel, dass sie erfüllbar sind.

10. **Klasse 4, Zitat verändert** — `Grundlagen/HemmungFruehjahr2020.lean`, Rechtsprechung.
    Das zweite Zitat aus 4 Ob 210/23w lautet dort im Original »… die während des oder nach dem hier von 22. 3. 2020 bis einschließlich 30. 4. 2023 laufenden Hemmungszeitraum enden …«; im Modul fehlen die Worte ohne Auslassungszeichen. (Die Jahreszahl 2023 ist ein Schreibfehler der Entscheidung.) Richtig: Auslassung mit […] kennzeichnen.

11. **Klasse 4, Modulköpfe.** `IO/FristenFruehjahr2020` hat keinen **Befund**. `HemmungFruehjahr2020` sagt „§ 2 bis 30. Dezember 2020 unverändert“; die Fassung `NOR40221458` galt unverändert bis zum Außerkrafttreten am 30. Juni 2023.

## Wortvergleich

| Funktion | Stelle | Ergebnis |
|---|---|---|
| `tageMit`, `ende`, `endeMonate` | § 2 1. JuBG „wird in die Zeit … nicht eingerechnet“ | stimmt (22. März bis 30. April, 40 Tage); Lesarten bei freien Endtagen und Monatsfristen als `offen` |
| `AHG.covidVon/covidBis/covidTage`, `ABGB.endeMitCovid` | § 2 1. JuBG | stimmt, Rumpf gleichbedeutend mit main |
| `IO.tagesfristEnde` | § 7 Abs 1 2. JuBG | stimmt: unterbrochene Fristen neu, Tag der Ausgabe des BGBl (4. April) nicht mitgerechnet |
| `annahmefrist170` | § 7 Abs 4, § 17 Abs 8 | 120 Tage stimmt; Ende Befund 6; Lesart zu laufenden Fristen benannt |
| `besitzstoerungsklageFristEnde` | § 454 ZPO mit § 2 | stimmt |
| `erneuerungsfristEndeNach569` | § 569 ZPO mit § 2 | stimmt |
| `klagefristEnde534`, `…Eng`, `klageRechtzeitigNachAbs1und2` | § 534 Abs 1 und 2 ZPO mit § 2 | stimmt (Klage, daher § 2; 10 ObS 141/20p) |
| `zehnJahresEnde534` | § 534 Abs 3 ZPO | Befund 1 |
| `fristendeNach41`, `fristendeNach48` | § 41 Abs 4, § 48 Abs 2 GmbHG | stimmt |
| `fuenfJahreAbNach25`, `fuenfJahreAbEintragungNach10` | § 25 Abs 6, § 10 Abs 5 GmbHG | stimmt; Reichweite Befund 7 |
| `klagefristEnde216`, `klagemonatEnde225`, `rechtzeitig225e` | §§ 216 Abs 3, 225 Abs 2, 225e Abs 2 AktG | stimmt (Antrag bei Gericht, § 2) |
| `klageRechtzeitig44`, `klageRechtzeitig56` | §§ 44, 56 Abs 4 AktG | stimmt (§ 44: 8 Ob 99/25d) |
| `festsetzungAenderbar145` | § 145 Abs 3 AktG „erst nach Ablauf der Verjährungsfrist“ | stimmt: Die gehemmte Verjährungsfrist läuft später ab |
| `anfechtungsfristEnde` | § 7 VerG | stimmt |
| `antragsfristEnde` | §§ 24 Abs 6, 29, 30, 52 WEG | stimmt |
| `inJahresfrist95` | § 95 EheG | stimmt (auch Anerkennung läuft in derselben Frist) |
| `klageRechtzeitig`, `klageNachVersaeumnis` (EheG) | §§ 40, 41 EheG | stimmt |
| `klagerecht63MitZustellung`, `klagerecht63Ab`, `mitHemmung2020` | §§ 63, 64 GBG, §§ 1, 2 | stimmt |
| `klagerecht63MitFristen`, `klagerecht63` | §§ 63, 64 GBG | außerhalb 2020 unverändert; Befund 2 |
| `gesuchInFrist55` | § 12 2. JuBG „gelten auch für die Frist für ein Gesuch um Eintragung“ | Befund 5, sonst stimmt |
| `antrag57a` | § 57a Abs 2 GBG „innerhalb eines Jahres … gestellt werden“ | stimmt (unmittelbar § 2; § 12 2. JuBG braucht es dafür nicht) |
| `einspruchRechtzeitig` | § 7 LiegTeilG, §§ 1, 2 | stimmt, § 1 oder § 2 offen |
| `fristEnde158`, `…Gehemmt`, `fristAbgelaufen158` | § 158 AußStrG, §§ 1, 2 | stimmt |
| Parteienfristen in neun IO-Modulen | § 7 Abs 1 2. JuBG | stimmt |

## Zusatzfragen

1. **Rechtslage.** Gelesen: 1. JuBG § 1 (`NOR40221457`, `NOR40222702`), § 2, § 5, § 8 (bis 4. April und ab 5. April), § 12 (Stammfassung und `NOR40222706`); 2. JuBG §§ 7, 12, 17 (`NOR40222521`, `NOR40231656`, `NOR40235191`); Fassungsliste beider Gesetze. § 7 Abs 1 ist richtig verstanden: Fristen, die am 22. März noch offen waren oder zwischen 22. März und 4. April ausgelöst wurden, waren nach § 1 unterbrochen und beginnen neu; Ereignistag 4. April, erster Tag 5. April; 14 Tage enden am 18. April (Samstag), also 20. April. Gilt auch für den Rekurs nach § 260 IO (`rekursRechtzeitig` ruft den neuen Baustein; kein IO-Modul nutzt die Rechnung mit dem 1. Mai). § 7 1. JuBG betrifft wirklich nicht die Insolvenz. § 1 1. JuBG § 8 erlaubt Verordnungen; eine eigene Suche danach nicht gemacht.
2. **Baustein.** Von Hand: Beginn 20. Februar, 30 Tage: 21. März (Sa), eng 23. März, weit 30. April. Beginn 23. Februar: 24. März + 40 = 3. Mai (So), 4. Mai. 10 ObS 141/20p: Zustellung 11. März, vier Wochen 8. April + 40 = 18. Mai, wie in der Entscheidung. Beginn im Zeitraum: 30. April 2020 + 30 = 30. Mai (Sa vor Pfingsten), 2. Juni. Monatsfrist ab 24. März: beide Lesarten 2. Juni; ab 2. März: 12. Mai. Jahresfrist: Beschluss 25. März 2019, 4. Mai 2020; § 44 AktG nach 8 Ob 99/25d: 30. Dezember 2016 + 5 Jahre + 40 = 8. Februar 2022, Klage am 13. Jänner 2022 rechtzeitig, wie das Modell. 4 Ob 210/23w: drei Jahre und 40 Tage. AHG und ABGB: gleiche Rechnung wie auf main.
3. **Absolute Fristen und Verjährung.** Fünfjährige und dreijährige Verjährung: gedeckt (4 Ob 210/23w, 6 Ob 81/24s, 8 Ob 99/25d, 8 Ob 120/25t), auch wenn das Ende Jahre später liegt. Zehnjahresgrenze: Befund 1. Für § 611 Abs 2 (drei Monate) stellt sich die Frage nicht (offen). § 145 AktG: richtig mittelbar verschoben.
4. **§ 1 gegen § 2.** Klage- und verfahrenseinleitende Antragsfristen nach § 2 passen zu 10 ObS 141/20p (auch für prozessuale Klagefristen nur Hemmung). LiegTeilG, § 158 AußStrG und die Rekursfrist mit Anmerkung halten beides offen. Kein Widerspruch zum ersten Teil gefunden; dort hält der Abänderungsantrag (§ 74 AußStrG) § 1 oder § 2 offen, was vertretbar ist.
5. **§ 170 IO.** Alle Verfahren, in denen die Frist des § 170 Abs 1 Z 3 läuft; die Anwendung auf am 5. April laufende Fristen ist als Lesart benannt. Ende: Befund 6.
6. **Aufrufer.** Befunde 2, 3, 4, 7.
7. **Neue Voraussetzungen.** Befunde 8 und 9. Der Stichtag 30. April ist in der Richtung richtig, aber zu eng. Geänderte Beispiele (§ 611 Z 6, § 534, § 33 GmbHG, § 145 AktG, Kredithaftung) sind auf andere Jahre verlegt oder nachgerechnet, keines ersatzlos gestrichen.
8. **`offen`-Fenster.** Grenztage von Hand geprüft für Besitzstörung (20. März / 4. Mai), § 569 (20. März / 4. Mai), § 534 (11. Mai; 23. März bis 30. April), §§ 216, 225e, VerG, WEG, § 158 (12. Oktober / 2. November), LiegTeilG (15. Mai / 2. Juni), § 170 (31. Mai / 2. Juni), Klage nach § 63 GBG. Zu weit: Befund 5. Zu eng: Befund 1.
9. **CORRECTIONS.md.** Zahlen richtig; unvollständig (Befund 7); Zeile zu § 170 übernimmt Befund 6.
10. **Rechtsprechung.** Im Volltext gelesen: OGH 4 Ob 210/23w, 4 Ob 199/22a, 10 ObS 141/20p, 6 Ob 81/24s, 8 Ob 99/25d, 8 Ob 120/25t, 17 Ob 5/23v, 8 Ob 9/22i; OLG Wien 10 R 43/25d, 4 R 145/24h, 4 R 68/25m, 2 R 141/24f, 15 R 203/24v; OLG Innsbruck 2 R 50/25g; OLG Linz 4 R 127/25m (teils nur die Stellen zu COVID-19). Die Zitate im Bericht stimmen. Nicht genannt, aber einschlägig: 8 Ob 99/25d (§ 44 AktG), 17 Ob 5/23v (Hemmung auch bei der Anfechtungsklage nach § 43 Abs 2 IO, wo der Bericht „nicht geprüft“ sagt). Zu Wiederaufnahme, Aufteilung, Wohnrecht und § 7 2. JuBG keine tragende Entscheidung gefunden (Suchen mit 0 oder unergiebigen Treffern).
11. **Kopftexte.** In den neuen Texten keine lokalen Pfade. Befunde 10, 11. In `Fragen` keine Antwort gefunden, die sich für 2020 ändern müsste.
12. **Rechenprobe.** Alle Zeilen nachgerechnet: 1. März 2016 → 10. April 2026; 6. April 2018 → 16. Mai 2023; Eintragung 15. März 2019 → Änderung ab 25. April 2024; Rechtskraft 2. März 2020 → 12. April 2021; § 63 GBG `offen` (neu: Gesuch bis 2. Juni; eng: bis 11. Mai); 14 Tage ab 7. März → 23. März bzw. 20. April; § 170 ab 1. Februar 2020 → zu spät ab 3. Juni. Alle stimmen.
13. **Annahmen.** Tragen, mit Ausnahme der stillen Annahme zur Zehnjahresfrist (Befund 1). Die Gründe der `@nicht-modelliert`-Zeilen zu § 7 Abs 2, 3, 5, 6 sind knapp, aber vertretbar (Ermessen des Gerichts). Nebenbei: Der Bericht sollte nicht auf den internen Auftrag verweisen („der Auftrag nannte ihn“).
14. **Mutationsreste.** GBG: Der Fall 21. März (Gesuch 1. April) unterscheidet eng und weit und ist als Beispiel gebunden; ein verdeckter Fehler ist beim Lesen nicht aufgefallen. `rechtzeitig225e`, Zweig `frueh ≠ spaet`: beim Lesen richtig, ungetestet.
15. **Ergebnisarten.** Keine neuen toten Parameter oder Bool-Wertungen gefunden. Befund 1 (sichere Antwort statt `offen`).
16. **@key.** Die neuen Schlüssel stehen an rechnenden Definitionen. `gesuchInFrist55` rechnet § 12 2. JuBG ohne @key (nur Prosa).
17. **Abrufe.** 15 Entscheidungen, je 5 Sekunden Pause.
18. **Werkzeuge** siehe unten.

## Werkzeuge

* `stellen --streng` (Module des Diffs und die zwei neuen): 490/490 Absätze, 904/904 Sätze, 0 Fehler, 0 Warnungen.
* `hinweise --nur-fehler`: 0 Fehler, 0 Hinweise.
* `zitate_gate`: meldet nur zwei Zitate in `WrWettG/Spielerschutz.lean` (nicht Teil dieses Pakets; vermutlich fehlender Zwischenspeicher, nicht geprüft).
* `kernlogik`: 0 harte Verstöße.
* `doppelte-saetze`, `spannung-namen`: keine Ausgabe.
* Mutation: nicht gelaufen (Vorgabe).

## Eigene Mutanten

Keine (Vorgabe).

## Gegenprobe Offenes Recht

Nicht gemacht.

## Nicht geprüft

Kein Bau, kein Gate. Die Liste in Befund 4 ist aus Signaturen und Namenssuche, nicht vollständig; ob die IO-Antragsfristen dort 2020 überhaupt beantworten, ist nicht je Funktion geprüft. Verordnungen nach § 8 1. JuBG nicht gesucht. Sätze in den ABGB-Beweisen nicht nachvollzogen.

## Ergebnis

Klasse 1: 4 (Befunde 2, 3, 5, 6) · Klasse 2: 2 (1, 4) · Klasse 3: 2 (8, 9) · Klasse 4: 3 (7, 10, 11).

* 1 (2): Zehnjahresgrenze sicher gehemmt, obwohl 4 Ob 199/22a das offen lässt.
* 2 (1): `klagerecht63` ohne § 2, widerspricht `klagerecht63MitZustellung`.
* 3 (1): § 227 AktG ohne § 2, Beispiel 11. März 2025 falsch.
* 4 (2): weitere Fristen ohne § 2 und ohne Vorbehalt.
* 5 (1): § 12 2. JuBG vergleicht das unverschobene Ende.
* 6 (1): § 7 2. JuBG einen Tag zu lang.
* 7 (4): geänderte Ergebnisse fehlen in Bericht und CORRECTIONS.
* 8 (3): Satz zu § 95 EheG unnötig schwächer, Doc-Text falsch.
* 9 (3): Grenztests fehlen.
* 10 (4): Zitat aus 4 Ob 210/23w verändert.
* 11 (4): Befund fehlt, Fassungsangabe ungenau.

**Urteil: nach kleinem Fix** (Befunde 1, 2, 3, 5, 6 ändern Ergebnisse; 4 mindestens als Vorbehalt).

## Erledigung

Stand 25. Dezember 2026. Alle elf Befunde am Normtext bzw. an der genannten Entscheidung geprüft; keiner abgelehnt. Keine Rechtsauskunft.

1. **Zehnjahresfristen.** `zehnJahresEnde534` rechnet ohne und mit den 40 Tagen, dazwischen `offen`; 4 Ob 199/22a Rz 22 gelesen und im Kopf genannt. Ebenso § 611 Abs 2 Z 6 ZPO (über § 534) und § 57 Abs 2 EheG (mit § 16 EPG): neu `offen`, wo die zehn Jahre über das Frühjahr 2020 reichen. Die übrigen kurzen Verjährungsfristen dieses Zweigs sind nach 4 Ob 210/23w, 6 Ob 81/24s, 8 Ob 99/25d und 8 Ob 120/25t gedeckt. **Offen:** die zehnjährige Frist des § 6 AHG und die 30 Jahre nach ABGB rechnen wie auf main mit den Tagen, obwohl dieselbe Frage besteht.
2. **§§ 63, 64 GBG.** `klagerecht63`, `fristen63` und `klagerecht63MitZustellung` rechnen über dieselbe Funktion `mitHemmung2020`; gehen die Zählweisen auseinander, `offen`.
3. **§ 227 AktG.** Über `endeMonate`; 10. März 2020 bekannt gemacht: am 22. April 2025 rechtzeitig, am 23. zu spät.
4. **Weitere Fristen.** Nachgezogen: § 67 GBG, § 27 WEG, §§ 135, 101, 79 (mit § 24 GmbHG), 132 (mit § 275 UGB) und 234b AktG, § 44 EO, § 87a JN, § 57 EheG und § 16 EPG, § 611 ZPO (drei Monate), § 43 Abs 2 IO. Vorbehalt statt Rechnung: `Grundlagen.MaterielleFrist`, `IO/AbschoepfungObliegenheiten`, `IO/AbschoepfungGlaeubiger`. LandesVergabe hatte schon einen. **Offen:** `GSpG/Spielbank` (nicht angefasst), die Klage nach der Sanierungsplannichtigkeit; die Liste ist nicht vollständig.
5. **§ 12 2. COVID-19-JuBG.** Verglichen wird das verschobene Ende: Bewilligung am 4. April 2019 ergibt bis 14. Mai 2020 `ja`.
6. **§ 7 Abs 4.** Letzter sicherer Tag ist der 29. Juni 2021; der 30. ist `offen`.
7. **Bericht und CORRECTIONS.md** um die fehlenden Module und § 197 AktG ergänzt, ZPO § 611 berichtigt, der Verweis auf den Auftrag gestrichen.
8. **§ 95 EheG, EPG.** Voraussetzung: Rechtskraft ab 30. April 2020 oder Jahresende samt Verschiebung vor dem 22. März 2020; dafür neu `ABGB.VerjaehrungKlage.covid_ohne_bedeutung_davor`.
9. **Grenztage** für die fünf genannten Funktionen und `klageRechtzeitig44` ergänzt; Beispiel, dass die Voraussetzungen von `klagerecht63MitZustellung_ende` erfüllbar sind.
10. **Zitat** aus 4 Ob 210/23w mit Auslassungszeichen.
11. **Köpfe:** Befund in `IO/FristenFruehjahr2020`; Fassungsangabe berichtigt.

**Geänderte Signaturen:** `klagerecht63MitZustellung_ende` (nur noch `hr`, `hg`), `verschuldensklage_nach_zehn_jahren_nie` in EheG und EPG (neu `hc`), `aufteilung_nach_einem_jahr_erloschen` und `nach_einem_jahr_erloschen` (schwächeres `hc`); `klagerecht63Ab` und `mitHemmung2020` liegen in `GBG/Loeschungsklage`; neu `enden`, `endenMonate`, `beideEnden`, `sechsMonatsEnden57`, `zehnJahresEnden57`.

**Mutation** (`tools/mutiere.py -j 1`, geänderte und neue Definitionen): 243 gültige Mutanten, 198 getötet, 45 überlebt.

| Modul | gültig | überlebt: Grund |
|---|---|---|
| HemmungFruehjahr2020 | 46 | 17: die Schranke in `enden` ist nur eine Abkürzung; an den oberen Rändern von `endenMonate` fallen beide Rechnungen zusammen; Karfreitag |
| GBG/RangordnungWirkung | 24 | 8: Karfreitag; Ränder, an denen beide Zweige dasselbe liefern; nie erreichbare Wochenendtage |
| GBG/Loeschungsklage | 27 | 7: Zählweisen nur auf Gleichheit verglichen; Karfreitag |
| IO/Eigenverwaltung | 29 | 3: Schwellentage am Wochenende |
| EO/Aufschiebung42 | 9 | 3: Karfreitag |
| ZPO/Wiederaufnahmsklage532 | 7 | 2: Karfreitag |
| ZPO/RechtsbehelfGegenSchiedsspruch611 | 6 | 1: das kleinste Ende ist immer das unverschobene |
| GBG/Rekursverfahren | 5 | 1: die weite Zählung liegt zwischen der engen und dem Ende nach § 1 |
| GBG/Streitanmerkung, UGB `verjaehrt`, JN | je 3 bis 4 | je 1: Karfreitag |
| IO/Anfechtungsanspruch | 41 | 0 |
| übrige (AktG Glaeubiger226, Ersatzansprueche134, SchaedlicherEinfluss, VerschmelzungGmbH234a, WEG, GmbHG, EheG) | 38 | 0 |

Die Begründungen der Überlebenden sind durch Lesen gewonnen, nicht je Mutant nachgerechnet.

**Nicht geprüft:** kein Gate, kein Vollbau; gebaut wurden die geänderten Module und ihre direkten Aufrufer mit `--wfail`.
