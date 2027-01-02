# Review: TÄKG – Mitgliedschaft, Wahlen, Fonds, Disziplinarstrafen (1. Jänner 2027)

Keine Rechtsauskunft. Siehe README.

Geprüft: `AustrianLawLean/TAeKG/{Mitgliedschaft,Wahlen,Fonds,Strafen}.lean` und `AustrianLawLean/Fragen/Tieraerztekammer.lean`
gegen die Gesamtfassung (Stand 31. 12. 2026), die gespeicherten LVwG-Texte und die älteren Fassungen von §§ 9, 50, 63, 80, 82.
RIS wurde nicht abgefragt. Ausgewählte Gegenbeispiele sind mit `#eval` nachgerechnet.

Ablauf: Zuerst Gesetzestext, Fragen und Signaturen, dann der Code. Einschränkung: Die Fragendatei wurde beim ersten Öffnen
versehentlich samt Antworten angezeigt; die Gegenprüfung der Fragen ist daher nicht unbeeinflusst.

Klasse 1: falsches Ergebnis. Klasse 2: falsche oder zu weite Aussage, fehlende Bedingung, still entschiedene Lesart.
Klasse 3: Qualität. Klasse 4: Prosa.

## Klasse 1

1. **`Mitgliedschaft.ordentlich` (Z. 105): Stellenlose fallen heraus.** § 9 Abs 2 letzter Satz: Sie »bleiben Pflichtmitglieder«.
   Das Modell verlangt trotzdem `sitzImBereich` (Dienstort oder Berufssitz). Wer stellenlos ist, hat keinen Dienstort.
   Gegenbeispiel: `ausuebt := false, sitzImBereich := false, arbeitssuchend := true` ergibt `false`, damit auch
   `umlagebefreit = some false` und `ausserordentlichMoeglich` offen. Die Bedingung steht auch in der Antwort zu
   `frage_tk_arbeitssuchend` und fehlt im Befund (der Satz `bleibt_trotz_untaetigkeit` setzt sie als `hs` voraus).
   Vorschlag: Der Bleibe-Zweig verlangt Abs 1 Z 2 und Z 3 nicht.
2. **`Mitgliedschaft.ordentlich`: Gesellschafter trotz Streichung Mitglied.** Der Disjunkt `|| p.gesellschafterMitOrdination`
   übergeht § 9 Abs 2 Z 2 (Ende mit der Streichung aus der Tierärzteliste). Das Beispiel Z. 177 behauptet `true` bei
   `eingetragen := false`. Vorschlag: `eingetragen` auch für Gesellschafter verlangen.
3. **`Wahlen.angenommen` (Z. 104): Kopfmehrheit widerspricht Annahme 3.** Der Kopf sagt »mehr als die Hälfte der
   Delegiertenstimmen«, der Code rechnet `koepfeNein < koepfeJa`. `angenommen ⟨6000,4000,10,5⟩ = true` (10 von 27).
   § 15 Abs 8 »Mehrzahl der Delegiertenstimmen nach Köpfen« lässt beides zu. Vorschlag: bei abweichenden Lesarten `offen`
   (oder eine Lesart wählen und Kopf, Code und Befund gleichziehen). Dasselbe für `umlageAngenommen`.
4. **`Wahlen.teamGewaehlt` (Z. 168): Verweis auf Abs 8 fehlt.** § 23 Abs 3 zählt die Stimmen nach »§ 15 Abs. 7 und 8«.
   Abs 8 verlangt auch die Kopfmehrheit. Eine Liste mit 5/6 der Gewichte und einer Minderheit der Köpfe erhält `some true`.
   Vorschlag: Köpfe als Eingabe; bei fehlender Kopfmehrheit `none` (Lesart benennen).
5. **`Wahlen.amtsende` (Z. 192): vier Jahre ab Wahl für jedes Organ.** Vorrangig sind § 26 Abs 3 (neuer Vorstand nach
   Abberufung: ursprüngliches Ende), § 19 Abs 5 und § 27 Abs 1 (Nach- und Ergänzungswahl: Ende der Funktionsperiode),
   § 18 Abs 1 und § 42 Abs 2 (Kontrollausschuss, Kuratorium: »vier Kalenderjahre«). Gegenbeispiel: Vorstand, nach
   Misstrauen 2025 gewählt, Periode bis 2026: Das Modell sagt 2029 oder später. Vorschlag: auf regulär gewählte Organe
   beschränken (Eingabe Organ/Nachwahl, sonst `none`), Docstring anpassen.
6. **`Fonds.altersleistung` (Z. 312): Nachzahlung fehlt.** § 49 Abs 3: volle Altersunterstützung mit Mindestbeitragsmonaten
   **oder** Nachzahlung. Wer nachgezahlt hat, erhält hier `anteilig` (200 von 360: 295 statt 530 Euro), obwohl das Modul die
   Nachzahlung selbst rechnet. Vorschlag: Eingabe `nachgezahlt : Bool`.
7. **`Fragen.frage_tk_jahrgang_1964`: »Ja, schon ab 1. Jänner 2025«.** § 45 Abs 7: Die Leistungen gebühren erst mit dem
   folgenden Monatsersten. Das eigene Modell gibt `leistungsbeginn ⟨2025,1,1⟩ ⟨2025,1,1⟩ = some ⟨2025,2,1⟩`. Außerdem
   fehlen die Beitragsmonate (§ 50 Abs 7). Vorschlag: nur nach dem Anspruchsalter fragen oder antworten: Anspruch mit
   dem 61. Geburtstag, Zahlung frühestens ab dem folgenden Monatsersten (siehe Nr. 15 zur Lesart).
8. **`Fonds.auszahlung` (Z. 125) und `aufrechnung_insolvenz_nein`: falscher Parameter.** `insolvenz` heißt »ein
   Schuldenregulierungsverfahren ist anhängig«. Im Fall des LVwG (AV-565/001-2020) war der Zahlungsplan 2017 bestätigt und
   das Verfahren bei der Entscheidung aufgehoben. Wer deshalb `false` eingibt, erhält den vollen Abzug, also das Gegenteil
   der Entscheidung. Vorschlag: Eingabe »Rückstand war Insolvenzforderung eines Schuldenregulierungsverfahrens (auch
   eines beendeten mit Zahlungsplan)«.
9. **`Fonds.leistungDurchsetzbar` (Z. 168): `nein` trotz Verweis auf das bürgerliche Recht.** § 46 Abs 4 Satz 3: »Im Übrigen
   gelten für die Verjährung die Bestimmungen des bürgerlichen Rechtes.« Hemmung und Unterbrechung (etwa Anerkenntnis,
   § 1497 ABGB) fehlen. `leistungDurchsetzbar ⟨2020,1,1⟩ ⟨2027,1,1⟩ .nein = .nein` auch bei Anerkenntnis. Vorschlag:
   Wertung `gehemmtOderUnterbrochen` (Voreinstellung `.offen`), `nein` nur, wenn sie `nein` ist.
10. **`Fonds.unmittelbarBeimKuratorium` (Z. 496): verspätete Vorlage.** `vorgelegt = true` gibt immer `nein`. § 58 Abs 2:
    Unmittelbar kann gestellt werden, wenn die Vorlage nicht **innerhalb** der drei Monate erfolgt. Wurde erst danach
    vorgelegt (so im Fall AV-1464: Antrag 27. 6., Weiterleitung 16. 10. 2019), sagt der Text nicht, dass das Recht
    wegfällt. Vorschlag: Vorlagetag als `Option Datum`; rechtzeitig vorgelegt `nein`, verspätet `offen`.
11. **`Strafen.massnahmeFaellt` (Z. 184): bereits eingeleitete Erhebungen.** § 63 Abs 6: Sind die Erhebungen schon
    eingeleitet, ist »binnen dieser Frist den Einleitungsbeschluss« zu fassen. Das Modell kennt nur »Tag des Beschlusses«;
    ein Erhebungsbeschluss vor der Beschwerde ergibt `some .nein`, obwohl der Beschluss ohne Einleitungsbeschluss außer
    Kraft tritt (`massnahmeFaellt ⟨2027,3,1⟩ (some ⟨2027,2,1⟩) ⟨2027,4,1⟩`). Vorschlag: Eingabe
    `erhebungenBereitsEingeleitet`, dann zählt nur der Einleitungsbeschluss. Befund in Strafen entsprechend ergänzen.

## Klasse 2

12. **`ende_nie_vor_zugang` (Mitgliedschaft Z. 132).** Bewiesen ist nur: Ergebnis ist `genannt` oder `zugang + 1`. Das sagt
    nicht, dass das Ende nicht vor dem Zugang liegt; auch `min` erfüllt den Satz. Name, Docstring und Befund »Kein Ende
    vor dem Zugang« sind nicht bewiesen. Vorschlag: `Datum.le (zugang.plusTage 1) (letzterTag genannt zugang) = true`
    beweisen.
13. **Kopf Mitgliedschaft, Z. 26 f.: »(`none` davor)« für Ende und Meldefrist.** `letzterTag` gibt `Datum`,
    `meldungRechtzeitig` gibt `Wertung`; es gibt kein `none`. Vorschlag: Satz streichen oder Daten absichern.
14. **`umlagebefreit`: Fassungen gemischt.** Ab 2014 wird § 9 in der Fassung ab 27. 8. 2021 angewandt (Gesellschafterregel).
    `umlagebefreit ⟨2015,1,1⟩ … eingetragen := false, gesellschafterMitOrdination := true, arbeitssuchend := true` ergibt
    `some true`. § 9 in der Fassung 2012 (`NOR40141826`) kennt keine Gesellschafter. Vorschlag: `none` vor dem 27. 8. 2021.
15. **Monatserster und Geburtstag: ungleiche Lesarten.** `fruehesterEintritt` gibt bei Geburtstag am Monatsersten `none`
    (»der Tag selbst oder der nächste«). `leistungsbeginn` entscheidet bei Umständen am Monatsersten still für den nächsten
    Monat. Vorschlag: dort als Annahme benennen oder beim Alter am Monatsersten `none`.
16. **`Fonds.fruehesterEintritt` (Z. 214): Bedingung fehlt.** § 49 Abs 3: »sofern bis dahin für die Betroffene bzw. den
    Betroffenen keine Beitragspflicht bestand«. Vorschlag: Eingabe, sonst `none`.
17. **`Fonds.ausschluss` (Z. 157): § 49 Abs 2 zu weit.** Beitragsfrei sind Bezieher »aus dem Versorgungsfonds« für die
    Zeit des Bezugs. `bezieht` schließt nach Docstring jeden Leistungsbezug aus, auch bei Ausschluss aus Sterbekasse oder
    Notstandsfonds oder bei Rückständen aus der Zeit vor dem Bezug. Vorschlag: Eingaben Fonds und Zeitraum, sonst
    Docstring auf Versorgungsfonds und Bezugszeit begrenzen.
18. **`Fonds.witwePlusHalbwaisen` (Z. 408).** (a) § 52 Abs 5 zählt »mehr als drei unversorgte minderjährige Kinder«, das
    Modell zählt Halbwaisen. (b) »bis zum eineinhalbfachen« ist ein Höchstbetrag nach Ermessen; `.ja` liefert still
    `min summe 150`. Vorschlag: eigene Eingabe für die Kinderzahl; bei Erhöhung die Obergrenze so nennen.
19. **`Fonds.vorzeitigBerechtigt` (Z. 281).** »nach Vollendung des 55. (60.) Lebensjahres … eine Pension gewährt wird«:
    Wurde die Pension früher gewährt, sagt das Modell nach dem Geburtstag `ja`. Vorschlag: Tag der Gewährung oder Lesart
    benennen.
20. **`Strafen.massnahmeEndet` (Z. 193): »ist aufzuheben« als »endet«.** Fehlende Voraussetzungen führen nach § 63 Abs 3
    zur Aufhebungspflicht, nicht zum Außerkrafttreten. Auch »die Umstände wesentlich geändert« fehlt. Vorschlag: drei
    Ausgänge (außer Kraft / aufzuheben / bleibt) und die zweite Aufhebungsvoraussetzung.
21. **`Strafen.hoechststrafe` (Z. 240): feststehend wird `none`.** Bei `gerichtlichStrafbar = .ja` liegt nach § 82 Abs 1
    sicher keine Verwaltungsübertretung vor. `none` bedeutet »nicht bekannt«. Vorschlag: `some 0` (oder eigener Ausgang),
    `none` nur bei `.offen`.
22. **§ 84 Abs 3 nur für zwei Funktionen.** `verfahrenskosten`, `bedingtZulaessig`, `nachgesehen`,
    `verlaengerungZulaessig` und `streichungNichtAusgeschlossen` antworten auch in Altfällen. `verfahrenskosten` gibt sogar
    für Tage vor dem 15. 8. 2012 bei Freispruch `some .kammer`. Vorschlag: `…Am`-Fassungen bzw. Datum prüfen, oder im Kopf
    ausdrücklich sagen, dass diese Funktionen nur neue Verfahren betreffen.
23. **`Wahlen.vorstandUmlauf` (Z. 132).** § 16 Abs 3: Der Vorsitzende »stimmt nicht mit«. Ob Einstimmigkeit im Umlauf fünf
    oder vier Stimmen braucht, ist still entschieden (`vorstandUmlauf 4 5 = false`). Vorschlag: als Lesart nennen.
24. **`Wahlen.einladungRechtzeitig` (Z. 224).** § 26 Abs 2 verlangt »unverzüglich, spätestens« nach einem Monat. Das Modell
    gibt innerhalb des Monats `.ja`, ohne die Unverzüglichkeit zu prüfen. Vorschlag: Wertung als Eingabe oder Name
    `…InHoechstfrist`.
25. **`stichtag_montag` als Allaussage.** Befund: »Bei einem Wahltermin am Montag zählen beide Lesarten gleich«. Der Satz
    prüft nur den 12. April 2027. Vorschlag: Satz für alle Montage oder »zum Beispiel«.

## Klasse 3

26. `Fonds.nachzahlung`: Die nächstliegende Lesart fehlt (ganze Nachzahlung mal `1 + 5 % · Zahl der Jahre`; bei zweimal
    1000 Euro 2200 statt 2100 oder 2150). Kopf nennen; betrifft auch § 56 Abs 3.
27. `Fonds.versorgungspflicht` gibt `true` auch für nach § 47 Abs 3 Befreite; Eingabe `befreit` oder Hinweis im Docstring.
    `beitragsbefreit` gibt für Leistungsbezieher (§ 49 Abs 2, ohne Antrag) `false`; Name auf § 45 Abs 3 begrenzen.
28. `Fonds.altersanspruch` prüft nur das Alter; nach vorzeitiger Unterstützung wird nicht erhöht (§ 50 Abs 3 Satz 3),
    was keine Funktion mit ihr verknüpft. Docstring ergänzen.
29. `Wahlen`: `@key …/p16/abs3` deckt den ganzen Absatz, modelliert ist nur die Anwesenheit (nicht Mehrheit, Stimmrecht und
    Stimmengleichheit). `scheidetAus … = .nein` trotz Verzicht, Tod oder Abberufung; Docstring auf Abs 2 und 6 begrenzen.
30. `Strafen.nachgesehen`: § 64 Abs 4 setzt für den Widerruf keine Entscheidung vor Fristende voraus. `true` kann während
    eines Verfahrens über ein Vergehen aus der Bewährungszeit nicht endgültig sein; Annahme nennen.
31. `Fonds.notstand` hat keine Eingabe für die Zugehörigkeit (§§ 57, 58 Abs 1, 59 Abs 2); ein Nichtmitglied erhält
    `kannGewaehrtWerden`. Docstring: Zugehörigkeit vorausgesetzt.

## Klasse 4

32. Kopf Fonds: LVwG-AV-565/001-2020 ist mit »8. April 2022« datiert; der gespeicherte Entscheidungstext trägt den
    8. März 2022 (die Rechtssätze beide Daten). Im RIS prüfen.
33. Kopf Fonds: Beide LVwG-Entscheidungen haben die Revision zugelassen (Rechtslage »nicht eindeutig«; bei der Aufrechnung
    mit Gegenmeinung in der Literatur). Das gehört dazu, samt »Ausgang beim VwGH nicht geprüft«.
34. `Fragen.frage_tk_29_tage`: Die Frage nennt keinen Kuraufenthalt; »ohne Kuraufenthalt« ergänzen (sonst zählen 29 Tage).
35. `befreiungVersorgung`: Im Docstring fehlt »14 mal im Jahr«. `nachzahlungA/B` rechnen in Hundertstelcent, nicht »Cent«.
    `geldstrafeZulaessigAm`: Docstring nennt Abs 7, die Funktion prüft nur Abs 1 Z 2.
36. `Strafen.massnahmeFrist` gibt vor 2014 `none`, obwohl § 63 Abs 6 damals gleich lautete (`NOR40141880`); als bewusste
    Grenze benennen.

## Ohne Fund oder geprüft

* **Rechtsprechungssätze:** `notstand_nie_anspruch` sagt nicht mehr als der Rechtssatz (er folgt aus der Definition).
  `aufrechnung_insolvenz_nein` entspricht dem Rechtssatz, abgesehen vom Parameter (Nr. 8).
* **Grenzen:** § 15 Abs 3, § 26 Abs 2 (6/8 Wochen, 2/3 und Köpfe), § 49 Abs 4, § 50 Abs 2 und 7, § 53 Abs 3,
  § 55 Abs 1 und 2, § 61 Abs 2, § 64 Abs 1, 4 und 7, § 80 Abs 3 und 4 stimmen.
* **Wahlordnung (20008103, nicht gelesen):** Kein modelliertes Ergebnis nennt sie als Bedingung. § 24 Abs 1 überlässt ihr
  aber Ausschreibung und Erfassung; ob sie den Wahltag auf einen Wochentag festlegt (Bedeutung für `stichtag`) oder
  weitere Anforderungen an Wahlvorschläge stellt, ist ungeprüft.
* **Ältere Fassungen:** § 9 ist nötig für `umlagebefreit` vor August 2021 (Nr. 14); die dazwischenliegende Fassung
  `NOR40150270` wurde hier nicht gelesen. § 50 (`NOR40141867`) ist berücksichtigt, § 80 (`NOR40141897`) durch `none` bei
  Aufhebung; § 82 (`NOR40141899`) hat dieselbe Höchststrafe.

## Erledigung

| Nr. | Was getan wurde |
|---|---|
| 1 | `ordentlich`: neue Eingabe `warPflichtmitglied`; der Bleibe-Zweig verlangt weder Ausübung noch Sitz. Satz, Beispiele, Frage angepasst. |
| 2 | Auch Gesellschafter brauchen `eingetragen`; Beispiel berichtigt. |
| 3 | `angenommen` und `umlageAngenommen` liefern `Wertung`; bei abweichenden Lesarten der Kopfmehrheit `offen`. |
| 4 | `teamGewaehlt` nimmt die Köpfe als Eingabe; ohne Kopfmehrheit `none`. |
| 5 | `amtsende` mit `regulaerGewaehlt`; sonst `none`. |
| 6 | `altersleistung` mit `nachgezahlt`. |
| 7 | Frage auf das Anspruchsalter beschränkt, Antwort nennt den Antrag. |
| 8 | Eingabe heißt `insolvenzforderung` (auch beendetes Verfahren). |
| 9 | `gehemmtOderUnterbrochen` ergänzt; `nein` nur, wenn beides ausscheidet. |
| 10 | Vorlagetag als `Option Datum`; verspätete Vorlage `offen`. |
| 11 | `massnahmeFaellt` mit `bereitsEingeleitet` und getrennten Beschlusstagen; Befund ergänzt. |
| 12 | Satz beweist jetzt `Datum.le (zugang.plusTage 1) …`. |
| 13 | Aussage im Kopf ersetzt: beide Funktionen prüfen kein Fassungsdatum. |
| 14 | `umlagebefreit` gibt vor dem 27. 8. 2021 `none`. |
| 15 | Als Annahme 8 im Kopf von Fonds benannt. |
| 16 | Eingabe `bisherKeineBeitragspflicht`; sonst `none`. |
| 17 | Parameter `beziehtVersorgungsleistung`, Docstring auf Versorgungsfonds und Bezugszeit begrenzt. |
| 18 | Eigene Eingabe für unversorgte minderjährige Kinder; erhöht oder offen gibt `none`. |
| 19 | `pensionGewaehrtAm`; Gewährung vor dem 55./60. Geburtstag `none`. |
| 20 | Drei Ausgänge (außer Kraft, aufzuheben, bleibt) und offen; wesentlich geänderte Umstände ergänzt. |
| 21 | Gerichtlich strafbar: `some 0`; offen: `none`. |
| 22 | `verfahrenskosten` prüft Datum und Verweisungsbeschluss; für die übrigen Funktionen steht die Grenze im Kopf. |
| 23 | `vorstandUmlauf` ist `Option`; fehlt eine Stimme, `none`. |
| 24 | Umbenannt in `einladungInHoechstfrist`, Docstring angepasst. |
| 25 | Befund sagt „zum Beispiel“. |
| 26 | Lesart C ergänzt; `nachzahlung` verlangt Übereinstimmung aller drei. |
| 27 | Docstrings von `versorgungspflicht` und `beitragsbefreit` ergänzt. |
| 28 | Docstring von `altersanspruch` ergänzt. |
| 29 | Docstrings begrenzt. |
| 30 | Annahme im Docstring: `widerrufen` ist der Stand am Tag `heute`. |
| 31 | Eingabe `berechtigtenKreis`; Satz angepasst. |
| 32 | Kopf nennt 8. März 2022 für das Erkenntnis und das zweite Datum der Rechtssätze (nach dem gespeicherten Text; nicht erneut abgefragt). |
| 33 | Kopf nennt die zugelassene Revision; Ausgang nicht geprüft. |
| 34 | „ohne Kuraufenthalt“ ergänzt. |
| 35 | Docstrings berichtigt; bei `geldstrafeZulaessigAm` nennt er nur noch § 64 Abs 1 Z 2. |
| 36 | Grenze 2014 im Kopf benannt. |
