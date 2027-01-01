# Review: Sprengmittelgesetz 2010 – Erben, Fund, Sicherstellung, Lager, Verzeichnisse, Verantwortliche

Geprüft: `AustrianLawLean/SprengmG/Fristen.lean`, `Lager.lean`, `Verantwortliche.lean`, `AustrianLawLean/Fragen/SprengmittelFristen.lean`,
gegen den Gesetzestext (Gesamtfassung 30. 12. 2026) und nach `.agents/skills/semantische-pruefung/SKILL.md`.

Keine Rechtsauskunft. Siehe README.

## Vorgehen

Zuerst wurden nur der Gesetzestext, die Fragetexte (ohne Antworten) und die Signaturen gelesen. Die Antworten und die folgenden Grenztage
wurden aus dem Gesetzestext berechnet, **bevor** das Modell und der Diff geöffnet wurden (Wochentage von Hand):

| Fall | Ergebnis aus dem Text | Modell |
|---|---|---|
| Erbe, Erwerb 2. 3. 2026, vier Wochen | bis Mo 30. 3.; 31. 3. zu spät | gleich |
| Erbe, Erwerb 4. 4. 2026 | rechnerisch Sa 2. 5., mit Verschiebung Mo 4. 5.; 5. 5. zu spät | gleich |
| Entschädigung, Übergang 31. 8. 2025 | rechnerisch Sa 28. 2. 2026, mit Verschiebung Mo 2. 3.; 3. 3. zu spät | gleich |
| Fund, sichergestellt 6. 3. 2026 | rechnerisch So 6. 9.; 7. 9. von der Verschiebung abhängig, ab 8. 9. Bund | gleich (7. 9. `offen`) |
| Nachbestellung, Ausscheiden 5. 3. 2026 | rechnerisch So 5. 7., mit Verschiebung Mo 6. 7. | gleich |
| Meldung vor Auflösung am 28. 3. 2026 | rechnerisch Sa 28. 2.; Verschiebung rückwärts unklar; 2. 3. zu spät | gleich (28. 2. `offen`) |
| Meldung vor Auflösung am 30. 3. 2026 | bis Mo 2. 3. | gleich |
| Verzeichnis, letzter Eintrag 2. 3. 2016 | am 2. 3. 2026 noch aufzubewahren, ab 3. 3. nicht mehr | 2. 3. `offen` (Fund 9) |
| Lager 600 kg, Überprüfung 14. 3. 2026 | rechnerisch So 14. 3. 2027; 15. 3. von der Verschiebung abhängig | gleich |
| Fünf Jahre ab 2. 3. 2021 | am 2. 3. 2026 noch nicht vergangen, ab 3. 3. | 2. 3. `offen` (Fund 9) |

Rechtsprechung (RIS, 1. 1. 2027, nur Rechtssätze): „SprengmG 2010 § 6“ bei Justiz und VwGH 0 Treffer (wiederholt), „SprengmG 2010“
ohne Paragraph bei Justiz, VwGH und LVwG je 0 Treffer. Die Aussage im Kopf von `Verantwortliche.lean` trifft damit zu.

## Klasse 1 (falsches Rechtsergebnis bei richtigen Eingaben)

Keiner gefunden. Alle Ergebnisse der Fragen stimmen mit den eigenen Antworten überein.

## Klasse 2 (fehlende Voraussetzung)

1. `SprengmG/Verantwortliche.lean:117`, `stellungErfuellt` (§§ 16 Abs 4 Z 2, 21 Abs 4 Z 2). Der Text verlangt einen „im Betrieb
   beschäftigten … Arbeitnehmer“. Die Funktion hat dafür keine Eingabe; Vollversicherung nach § 4 ASVG reicht nicht als Ersatz, sie
   erfasst auch freie Dienstnehmer (§ 4 Abs 4 ASVG). `stellungErfuellt .nein 1200 2400 .ja .ja = .ja` gilt also auch für jemanden, der kein
   Arbeitnehmer ist. Vorschlag: Eingabe `arbeitnehmerImBetrieb : Wertung` in den zweiten Zweig, mit Gegenbeispiel `.nein`.

## Klasse 3 (überzogene Behauptung, offene Lesart entschieden, zurückgehaltenes Ergebnis)

2. `SprengmG/Fristen.lean:146`, `eigentumBundNachFund` (§ 8 Abs 2). Der Text sagt „**Können** … keinem Berechtigten ausgefolgt werden“, das
   Modell liest „**wurden** nicht ausgefolgt“. Gibt es binnen sechs Monaten einen Berechtigten, dem ausgefolgt werden könnte, und unterbleibt
   die Ausfolgung nur, sagt das Modell trotzdem `.ja`. Vorschlag: Eingabe `ausfolgbar : Wertung` oder die Lesart im Kopf und im Docstring
   nennen und an einem Beispiel zeigen; Befund und `frage_fund_bund` entsprechend.
3. `SprengmG/Fristen.lean:106` und `:31`, `nachTod`. Ein Erbe, der schon einen Schein hat, oder ein Erbe von Schießmitteln, der nach § 23
   Abs 2 keinen Schein braucht (etwa Jagdkarte), und nichts tut, erhält `.sicherstellen`. Der Kopf nennt nur den ersten Fall und entscheidet
   ihn fest; § 23 Abs 2 fehlt. Vorschlag: Eingabe `scheinNichtNoetig : Wertung` (bei `.ja` oder `.offen` Ergebnis `.offen`), mit Beispiel.
4. `SprengmG/Lager.lean:135`, `schritt`. `auftragAbgelaufen = .nein` meint zugleich „kein Auftrag erteilt“ und „Frist läuft“. Deshalb ist
   `schritt .ja .nein .ja = .auftrag`, obwohl schon erfüllt ist. Vorschlag: `erfuellt = .ja` vorziehen (`.keiner`) oder Auftrag erteilt und
   Frist abgelaufen als zwei Eingaben führen.
5. `SprengmG/Verantwortliche.lean:183`, `ueberpruefungFaellig`, und `Lager.lean:115`, `ueberpruefungGeboten`. Liegt der Ausgangstag vor dem
   1. 1. 2010, ist das Ergebnis `none`, auch bei `anhaltspunkte = .ja`. Die Prüfung bei Anhaltspunkten hängt nicht am Ausgangstag (§ 14 Abs 2
   Satz 2 usw., § 35 Abs 5 Satz 2), und alte Bewilligungen gelten weiter (§ 48 Abs 1). Vorschlag: `anhaltspunkte = .ja` vor der
   Datumsprüfung als `some .ja` ausgeben.
6. `Fragen/SprengmittelFristen.lean:51`, `frage_entzogen`, und `SprengmG/Fristen.lean:119`. Die Antwort sagt „gehen in das Eigentum des Bundes
   über“, bewiesen ist nur `.sicherstellen`; `Folge` kennt kein Eigentum. Das Tag `@key 20006570/p42/abs2/satz4` steht damit an einer
   Definition, die den Satz nicht abbildet. Vorschlag: Eigentumsübergang ab einem Tag der Sicherstellung modellieren oder das Tag auf
   `@nicht-modelliert` setzen und die Antwort als Gesetzestext kennzeichnen.
7. `SprengmG/Verantwortliche.lean:281`, `ausbildung_austauschbar`. Der Docstring sagt „Jede der drei Ausbildungen zählt gleich“, bewiesen ist
   nur der Tausch von `lehrabschluss` und `studium`. Vorschlag: zweiten Tausch (mit `htlZeugnis`) mitbeweisen.

## Klasse 4 (Prosa, Randfälle)

8. `SprengmG/Fristen.lean:44`: Der Befund nennt `nachAbweisung`; die Deklaration gibt es nicht (gemeint `nachRechtskraft`). Der Linkbau der
   Webseite löst Namen in Code-Schrift auf und würde daran scheitern.
9. `Lager.lean:174` (`verzeichnisAufbewahrung`, Kopfzeile 27) und `Verantwortliche.lean:183`: Am zehnten bzw. fünften Jahrestag steht `offen`.
   Nach § 902 Abs 2 ABGB bzw. § 32 Abs 2 AVG läuft die Frist erst mit Ablauf dieses Tages ab: Am Tag selbst ist noch aufzubewahren, und die
   fünf Jahre sind noch nicht vergangen. Vorschlag: `.aufbewahren` bzw. `.nein` oder die Gegenlesart begründen.
10. `SprengmG/Verantwortliche.lean:36`: Für das Lebensalter wird § 902 Abs 2 ABGB zum „Beginn des Geburtstags“ genannt; der Beginn folgt
    aus § 903 Satz 1 ABGB (so auch `Grundlagen/Lebensalter.lean`).
11. `SprengmG/Verantwortliche.lean:96`: Der Docstring nennt eine Eingabe `ausbildung`; die Signatur hat `lehrabschluss`, `htlZeugnis`, `studium`.
12. `SprengmG/Lager.lean:148`, `sicherstellungDarfAngeordnet`: Der Docstring nennt zwei notwendige Bedingungen, die Funktion verlangt auch
    `mangel` (vertretbar wegen „Darüber hinaus“, sollte aber als Lesart genannt sein).
13. `SprengmG/Lager.lean:157`, `verzeichnisZuFuehren`: § 33 Abs 2 sagt „wenn **und soweit**“. Bei jemandem mit Sprengstoff und wenig Pulver ist
    offenbar nur das Pulververzeichnis entbehrlich; der Docstring sollte sagen, dass das Ergebnis „irgendein Verzeichnis“ meint.
14. `SprengmG/Lager.lean:21`: § 48 Abs 6 betrifft die Bewilligung neuer Lager und Änderungen bis zur Verordnung, nicht „Lager, die vorher
    bewilligt wurden“ (das ist Abs 5). Außerdem erwähnt das Modul nicht, dass § 33 Abs 4 und 5 nach § 12h Abs 3 für Händler sinngemäß gelten.
15. `SprengmG/Fristen.lean:29`: ‚nicht innerhalb von vier Wochen beantragt oder nicht überlassen‘ steht nach „Wörtlich gelesen“, ist aber eine
    Umschreibung; besser ohne „wörtlich“.
16. `Fragen/SprengmittelFristen.lean:68`, `frage_pruefung_klein`: Die Antwort nennt auch die Prüfung bei Anhaltspunkten; der Satz beweist nur
    die Abstände. `ueberpruefungGeboten … .ja = some .ja` als Konjunkt ergänzen. Ebenso beweist `frage_erbe_antrag` den Nachsatz zur
    Abweisung (§ 6 Abs 4) nicht mit.

## Stichprobe zu den Paragraphen ohne Wirkung

* § 3: Begriffe; Z 6 (Besitz auch Innehabung) wirkt nur über die Normen, die „Besitz“ verwenden. Kein Fund.
* § 7: unverzügliche Meldung, keine Rechenregel. Kein Fund.
* § 9: im Wesentlichen Handlungspflichten; Abs 3 hat aber eine Mengengrenze (Schießmittel durch Hersteller in Teilmengen bis 200 Gramm
  verbrennen). Sie ist modellierbar und sollte als „nicht modelliert“ statt als „ohne Rechenregel“ geführt werden (außerhalb dieses Pakets).

Zu Fund 1: Dass § 4 Abs 4 ASVG freie Dienstnehmer erfasst, wurde für dieses Review nicht im RIS nachgelesen; der Fund (fehlende
Voraussetzung „Arbeitnehmer“) hängt nicht daran.

## Gate (Stand des vorliegenden Protokolls, nicht selbst ausgeführt)

`verify/check_sources.sh` meldet `AustrianLawLean.lean` und `site/module.md` als nicht erzeugt sowie „zitierte Fassung NOR40175953 fehlt in
stand/“. Vor dem PR: `tools/integrieren.py --eintraege …` und `python3 tools/module_erzeugen.py`, dann das Gate erneut.

## Erledigung

| Fund | Erledigung |
|---|---|
| 1 (Kl. 2, `stellungErfuellt`) | Eingabe `arbeitnehmerImBetrieb` ergänzt, Gegenbeispiel. |
| 2 (`eigentumBundNachFund`) | Lesart im Kopf von `SprengmG/Fristen.lean` genannt. |
| 3 (`nachTod`) | Eingabe `besitzOhneAntrag`: statt Sicherstellung `offen`. |
| 4 (`schritt`) | Erfüllter Auftrag ergibt `keiner`, auch vor Fristablauf; Beispiel. |
| 5 (`ueberpruefungFaellig`, `ueberpruefungGeboten`) | Anhaltspunkte ergeben `ja` ohne Rücksicht auf das Ausgangsdatum; Beispiele. |
| 6 (`nachRechtskraft`, `frage_entzogen`) | Satz 4 als nicht modelliert geführt, Antwort ohne Eigentumsübergang. |
| 7 (`ausbildung_austauschbar`) | Docstring auf das Bewiesene beschränkt, zweiter Satz `ausbildung_austauschbar_htl`. |
| 8 (Befunde) | Name auf `nachRechtskraft` berichtigt. |
| 9 (Jahrestage) | Am Jahrestag `aufbewahren` bzw. noch nicht fällig (§ 32 Abs 2 AVG, als Lesart genannt). |
| 10–15 (Prosa) | Kopf- und Docstrings berichtigt. |
| 16 (Fragen) | Fehlende Konjunkte in `frage_erbe_antrag` und `frage_pruefung_klein` ergänzt. |
| Prüfblatt § 9 | als nicht modelliert geführt. |

Die Stand-Einträge und die erzeugten Dateien folgen im Integrations-Commit.
