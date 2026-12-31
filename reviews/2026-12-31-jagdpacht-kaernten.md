# Review: Kärntner Jagdgesetz 2000, §§ 16 bis 35 (Jagdpacht, Gemeindejagd), 31. 12. 2026

Geprüft: `KtnJG/Pacht.lean`, `KtnJG/Verwertung.lean`, `Fragen/JagdpachtKaernten.lean`, Prüfblatt. Grundlage: der abgelegte
Normtext und die Rechtssätze VwGH Ro 2022/03/0054 (J01 bis J05). Kein RIS-Abruf, kein Lean-Lauf; die Ergebnisse sind aus dem
Code gelesen. Inoffiziell, keine Rechtsauskunft.

## Hoch

1. **`Verwertung.alsBieterZuzulassen` (und Lesart „§ 28 Abs 2“): Inländer ohne drei Jahre Jagdkarte wird zugelassen.**
   Wortlaut § 28 Abs 2: „entweder die Voraussetzungen des § 18 Abs. 1 lit. b und Abs. 1a oder des § 18 Abs. 2 letzter Satz“.
   § 18 Abs 2 letzter Satz: „Diese Personen haben zusätzlich zum Erfordernis nach Abs. 1 lit. b den Nachweis der jagdlichen
   Eignung … zu erbringen.“ Der zweite Weg gilt nur für Drittstaatsangehörige und verlangt lit b mit. Das Modell liefert
   `alsBieterZuzulassen true false _ .ja .ja = .ja` ohne Staatsangehörigkeit und ohne Jagdkarte.
   Vorschlag: Eingabe `ewrOderOesterreich`; EWR: drei Jahre und Wohnsitz; sonst drei Jahre und Eignungsnachweis. Ob für
   Drittstaatsangehörige daneben Abs 1a nötig ist (§ 18 Abs 2 Satz 2), als Lesart ausweisen.

2. **`Pacht.kuendigungRechtzeitig` (§§ 22, 23): zurückgerechnete Frist als Vorwärtsfrist gerechnet.**
   Wortlaut: „unter Einhaltung einer halbjährigen Kündigungsfrist für das Ende des Pachtjahres“. Das Modell schiebt den
   30. 6. mit `Regel.zivilrecht` auf den nächsten Werktag (2. 7. 2029 `offen`; fällt der 30. 6. auf einen Sonntag, ist er `ja`).
   `Grundlagen/Fristende` und `UGB/OGAufloesung` (gleicher Fall, Zugang bis 30. 6.) sagen: nie der nächste Werktag, sondern
   rechnerischer Tag oder Werktag davor (RS0116194).
   Vorschlag: `Fristfunktion.rueckwaerts`; Kopf („bis zum nächsten Werktag `offen`“), Beispiele 2029 und Prüfblatt ändern.

3. **Frage `ktn_versteigerung_nach_verfahrensfehler_offen`: die Antwort ist falsch eingeschränkt.**
   „Das ist offen, wenn es nicht auch um die Wohnsitzfrage geht“ sagt, mit Wohnsitzfrage sei es nicht offen. Geht es auch um
   sie, liegt der Grund nicht „ausschließlich in Verfahrensmängeln“, und die Frage setzt „nur wegen eines Verfahrensfehlers“
   voraus. Vorschlag: „Das ist offen. Der Wortlaut …“, ohne den Zusatz.

## Mittel

4. **`Pacht.vorlageRechtzeitig`, `genehmigtDurchFristablauf`: Gemeindejagd fehlt.** § 16 Abs 4: Abs 3 gilt für Gemeindejagden
   „nur insoweit, als § 29 nicht anderes bestimmt“; § 29 Abs 1: der Bürgermeister legt den Vertrag „unverzüglich nach der
   Versteigerung“ vor. Das Modell sagt dem Pächter einer versteigerten Gemeindejagd nach 9 Tagen `nein` (verspätet) und gibt
   `ja` zur Fiktion, obwohl `fiktionFuerGemeindejagd true = .offen`. Vorschlag: Eingabe `gemeindejagd` (besser: versteigert),
   bei Versteigerung Vorlage `none`, Fiktion wie `fiktionFuerGemeindejagd`.

5. **`Verwertung.bedingungenGenehmigtDurchFristablauf`: späte Entscheidung beseitigt die Fiktion.** § 25 Abs 2: „Entscheidet …
   nicht innerhalb von sechs Wochen …, so gelten … als genehmigt.“ `entschieden = true` ergibt immer `.nein`, auch bei
   Entscheidung nach Fristablauf. Vorschlag: `entschieden : Option Datum` wie in `genehmigtDurchFristablauf`.

6. **`Verwertung.freihaendigZulaessig`: „zulässig“ ohne alle Voraussetzungen.** § 33 Abs 2: bei lit a oder b „auch die
   Zustimmung des Jagdverwaltungsbeirates (§ 94) erforderlich“ (J02); daneben gilt die Eignung nach § 18. Bisheriger Pächter
   ohne Beirat ergibt `.ja`. Vorschlag: beide als Eingaben, oder umbenennen und im Docstring als Abs 1 und 4 begrenzen.

7. **`eigentuemerZustimmung` / `zustimmendeAusWiderspruechen`, Frage `ktn_schweigen_ist_zustimmung`: Voraussetzung der
   Fiktion fehlt.** § 33 Abs 3: Zustimmung wird nur angenommen nach nachweislicher Verständigung „unter Angabe des
   Pachtwerbers, des Pachtzinses und der Pachtdauer … unter Setzen einer angemessenen Frist mit dem Bemerken“. Keine Eingabe
   dafür, trotz `@key p33/abs3`. Die Antwort „Ja“ nennt weder Inhalt noch Fristablauf. Vorschlag: Eingabe
   `ordnungsgemaessVerstaendigt : Wertung` (sonst `none`/offen) und Antwort ergänzen („nach Ablauf der gesetzten Frist, wenn die
   Verständigung diese Angaben enthält“).

8. **Frage `ktn_freie_hand_zins_zu_niedrig`: „deutlich weniger“ ist nicht „unverhältnismäßig niedrig“.** § 33 Abs 1a.
   Vorschlag: „unverhältnismäßig wenig“ fragen oder antworten „Nein, wenn der Zins unverhältnismäßig niedrig ist“.

9. **`Pacht.behoerdeBestelltAufKosten`: Voraussetzung fehlt, Docstring falsch.** § 22 Sätze 3 und 4 gelten für „die nicht als
   Pächter geeigneten Rechtsnachfolger“ und setzen das Erlöschen nach Satz 2 voraus. `behoerdeBestelltAufKosten false = true`
   ohne diese Eingabe; „Gibt die Kostenträger an“ stimmt nicht (Ergebnis ist `Bool`). Vorschlag: Eingabe `keinerGeeignet`.

10. **`Pacht.erloeschenBeiTod`: `.offen` und `.nein` ergeben beide `none`** (AGENTS 3.2, keine stille Projektion). Bei `.offen`
    ist offen, ob der Vertrag erlischt; bei `.nein` sagt Satz 2 nichts. Vorschlag: eigener Ergebnistyp.

11. **§ 23 Abs 4 letzter Satz fehlt trotz `@key p23/abs4`:** „Der Pächter hat die Kosten der neuerlichen Verpachtung zu
    tragen.“ Kein Verschulden nötig, anders als Abs 2. Vorschlag: eigene Funktion samt Satz.

12. **`Verwertung.kautionEntspricht`: „zugunsten des Verpächters“ fehlt** (§ 32 Abs 1 Satz 3). Vorschlag: Eingabe ergänzen.

13. **`ktnjg_zwei_wege`: kein Rechtsprechungssatz und falsch zugeschrieben.** Der Satz entfaltet nur `beschlussWirksam` und
    `bvbGenehmigungNoetig` (`simp`). „Ohne lit c ersetzt die Zustimmung der Eigentümer den Beirat nicht“ und die zwei Wege
    stehen in J01, nicht in J02. Vorschlag: J01 und J04 nennen, als Entfaltung ausweisen; einen Rechtssatzsatz, der über die
    Definition hinausgeht, ergänzen (etwa an `freihaendigZulaessig`: keine Reihung nach J01).

14. **Kopf `Pacht`, Rechtsprechung: „Suche siehe `Verwertung`“** verweist ins Leere; dort steht keine Suche. Das Prüfblatt hat
    noch „ERGEBNIS NACHTRAGEN“. Vorschlag: Suche (Abfrage, Datum, Ergebnis) nachtragen.

## Niedrig

15. **Geltungsbeginn:** Beide Köpfe sagen, Funktionen mit Tag gäben davor `none`. Nicht so bei `pachtende`,
    `todKuendigungRechtzeitig`, `kautionsEnde`, `ergaenzungRechtzeitig`, `rueckgabeRechtzeitig`, `einwendungRechtzeitig`,
    `einstweiligerZinsRechtzeitig` u. a. (§ 32 alte Fassung: Erlag bei der BVB). Satz berichtigen oder Sperre ergänzen.
16. **„Ob ein Ende am freien Tag rückt, ist offen“** (Kopf `Pacht`, `vorlageRechtzeitig`): `antragsfrist` verschiebt am
    Wochenende fest (beide Regeln), offen ist nur, wo AVG und Art 5 abweichen. Text berichtigen.
17. **`zuErgaenzen`:** § 32 Abs 4 verlangt „infolge ihrer Verwendung“; nach Zinserhöhung (§ 21) verlangt das Modell trotzdem
    eine Ergänzung. Eingabe ergänzen.
18. **`beitragZulaessig true = .nein`:** § 35 Abs 6 sagt nur „Wenn die Jagd nicht verpachtet ist, kann …“. Als Lesart
    (Gesetzesvorbehalt) ausweisen oder `.offen`; „nur, wenn“ im Docstring steht nicht im Text.
19. **`versteigerungNachVersagung`:** `.nein` verlangt `(true, true)`, was kaum möglich ist (ein Wohnsitzgrund ist kein
    ausschließlicher Verfahrensmangel). Aus demselben Grund ordnet die wörtliche Lesart praktisch immer die Versteigerung an und
    lässt beide Ausnahmen leer. Das gehört in den Befund. `versteigerungErlaubt false false true = true` ohne den Vorbehalt des
    § 33 Abs 6 im Docstring nennen.
20. **`hoechstzahlMitOrganen`:** Bei zusammengerechneter Fläche (Abs 2) wird „je angefangene 1500 ha eines Jagdgebietes“ auf
    die Summe gerechnet; § 19 Abs 3 rechnet je Jagdgebiet. Im Docstring auf ein Gebiet begrenzen.
21. **`verfallsgrenze`:** Ein nach dem 18. 3. 2025 festgestellter Anteil aus dem Jagdjahr 2024 verfällt bis 10 Euro; die
    Gegenlesart (Jagdjahr, 5 Euro) steht weder als `.offen` noch mit Beispiel da.
22. **§ 32 Abs 1 und Abs 5:** Laufzeit „drei Monate über das Vertragsende hinaus“, Rückstellung „vier Wochen nach Ablauf der
    Pachtzeit“, Ausfolgung „nach Ende der Laufzeit“. Als Wortlautfrage im Kopf nennen.
23. **Mahnungen:** § 23 Abs 4 verlangt „schriftlicher Mahnung“; Parameter und Docstring von `verpaechterDarfKuendigen` sagen es
    nicht.
24. **`@nicht-modelliert p18/abs3, abs4`:** nennt nur den Gegenstand, keinen Grund; die Merkmale wären als Eingaben
    modellierbar.

## Prüfblatt

* § 2: § 35 Abs 5 steht unter „Anbringen“, ist aber eine Zahlung (das Modell rechnet sie mit `antragsfrist`, der Kopf sagt für
  Zahlungen § 903/Art 5).
* § 2: „Stichtage der gerechneten Funktionen mit Tagesparameter liegen ab 2018/2025“ stimmt nicht (Punkt 15).
* § 2: „§§ 22/23 (angewandt, Lesart)“ siehe Punkt 2.
* § 3: „ERGEBNIS NACHTRAGEN“ offen.
* § 4: „1.5. Samstag: offen bis 3.5.“ hat kein Beispiel im Code.

## Erledigung

1. § 28 Abs 2: zweiter Weg nur für Drittstaatsangehörige und mit den drei Jahren (`alsBieterZuzulassen`).
2. Kündigungsfrist als zurückberechnete Frist (`Fristfunktion.rueckwaerts`), Beispiele am Sonntag 30. 6. 2030.
3. Frage zum Verfahrensfehler gekürzt.
4. § 16 Abs 4: `beiGemeindejagdOffen`, Vorlage- und Entscheidungsfrist bei Gemeindejagd höchstens offen.
5. § 25 Abs 2: Tag der Entscheidung statt Bool; späte Entscheidung beseitigt die Fiktion nicht.
6. `freieHandVoraussetzungen` (statt ‚zulässig‘) mit Eignung; Zustimmung getrennt (`beschlussWirksam`).
7. Verständigung und Frist sind Voraussetzung (`zustimmendeAusWiderspruechen`), Frage ergänzt.
8. Frage nennt ‚unverhältnismäßig niedrig‘.
9. `behoerdeBestelltAufKosten` mit ‚keiner geeignet‘.
10. `erloschenNachTod` als Wertung, offen und nein getrennt.
11. `paechterTraegtNeuverpachtung` mit § 23 Abs 4 letzter Satz.
12. Kaution ‚zugunsten des Verpächters‘.
13. `ktnjg_zwei_wege` als Entfaltung gekennzeichnet; Rechtsprechungssatz `ohne_rangfolge` (J01).
14. Kopf berichtigt; Prüfblatt nachgeführt.
15, 16. Köpfe berichtigt. 17. Verwendung als Eingabe. 18. § 35 Abs 6: verpachtet offen. 19. im Befund. 20. Organe je Gebiet (Docstring).
21, 22. Lesarten im Kopf. 23. ‚schriftliche Mahnungen‘. 24. § 18 Abs 3 und 4 modelliert.

**Nach dem Review (Gate):** Funktionen mit einem Tag geben vor der modellierten Fassung bzw. vor 2000 `none`/`offen`; die
Abdeckungsprüfung hat § 18 Abs 5 Satz 2 und die Ablaufsätze der §§ 28 und 32 zugeordnet. Mutationsprobe
(`tools/mutiere.py`, vor den letzten Grenztag-Beispielen): 622 Mutanten, 570 gültig, 37 überlebt. Grenztage, die sie zeigte,
sind als Beispiele ergänzt; der Rest sind vor allem vertauschte Argumente von `Wertung.und`/`oder` und Verschiebungen, die am
Ergebnis nichts ändern. Die Probe wurde danach nicht wiederholt.

## Zweite Gegenprüfung

Ergebnisse aus dem Code gelesen. Kein Fund der Klasse 1.

**Funde in Kurzform**

1. Fristenzeile Einwendungen: ‚schriftlich‘ und die Beschränkung auf lit a und b fehlen.
2. Vorlagefrist bei Gemeindejagd ergibt nach Fristablauf ‚nein‘ statt offen.
3. Juristische Person und Jagdgesellschaft: § 18 Abs 1a fehlt.
4. Vadium: ‚fristgerecht‘ fehlt.
5. Befund zu § 33 Abs 6 missverständlich (‚nur ein Grund‘).
6. Frage zum Fünftel: § 23 Abs 5 bleibt möglich.
7. Verfall: sonstige Erträge zählen mit, Abs 4 nennt nur den Pachtzins.
8. `ohne_rangfolge` belegt die Rechtssätze nicht.
9. Abgang (§ 35 Abs 5) als Anbringen statt als Zahlung gerechnet.
10. § 35 Abs 6 Satz 2 nicht abgebildet.
11. Fristenzeile Abrechnung unvollständig.
12. Frage zur Jägerzahl: Antwortform und Jagdschutzorgan.
13. Fortsetzung ohne betroffene Mitpächter ergibt ‚ja‘.
14. Muster der freien Hand: Eignung ohne Wohnsitz bei Gemeindejagd unmöglich.
15. Übergangsregel zu § 101 Abs 9 K-JG 1978 fehlt.
16. Zusammenrechnung der Jagdkartenzeiten nicht als Lesart genannt.
17. J02: Zustimmung muss dem Inhalt des Beschlusses entsprechen.
18. Keine Fristenzeile für die Vorlage des Pachtvertrags.

## Erledigung

1. Zeile ergänzt, mit Hinweis auf den Weg bei Zustimmung der Eigentümer. 2. Bei Gemeindejagd immer offen, Beispiel zum 10. März.
3. Gemeindejagd und Wohnsitz als Eingaben. 4. Parameter und Text nennen ‚fristgerecht‘. 5. Befund und Kopf neu gefasst.
6. Antwort nennt Abs 5. 7. Gehen die Lesarten auseinander, `none`; Lesart im Kopf. 8. Als Entfaltung gekennzeichnet, ECLI nicht mehr
als Beleg (ersetzt Punkt 13 der ersten Erledigung insoweit). 9. Als Zahlung gerechnet, Kopf angepasst. 10. `beitragsAnteil` und
`beitragRechtzeitig`. 11. Zeile ergänzt. 12. Als Ja-Nein-Frage gestellt. 13. Offen. 14. Im Docstring erklärt. 15, 16, 17. Im Kopf ergänzt.
18. Keine Zeile: die Übersicht wird dafür nicht erweitert; die Frist bleibt im Modell (`vorlageRechtzeitig`).
