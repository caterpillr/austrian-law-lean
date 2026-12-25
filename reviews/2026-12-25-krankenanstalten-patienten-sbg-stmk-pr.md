# Review vor dem PR: SKAG und StKAG, Patienten, Gebührenrechnung, Betrieb (25. Dezember 2026)

Unabhängiger zweiter Review: zuerst Gesetzestext und Signaturen mit eigenen Antworten, dann der Code, der frühere Review erst danach.
Kein Build, keine RIS-Abfragen (nur der Zwischenspeicher). Die Gegenbeispiele sind aus den Definitionen von Hand nachvollzogen.
Inoffiziell, keine Rechtsauskunft.

Klassen: 1 falsches Ergebnis, 2 falsche oder zu weite Behauptung, 3 Lücke oder still entschiedene Lesart, 4 Wortlaut und Kleines.

## Funde

1. **Klasse 1, `StKAG.Betrieb.erloschen`: Erstreckung endet rückwirkend.** § 16 Abs 2: „Durch den Antrag wird die Frist bis zur
   rechtskräftigen Entscheidung erstreckt.“ Die Funktion kennt nur `antragAnhaengig`, nicht den Tag der Entscheidung. Beispiel:
   Errichtungsbewilligung 2. 3. 2020, rechtzeitiger Antrag, Abweisung rechtskräftig am 1. 9. 2025, Betriebsbewilligung am 1. 6. 2025
   (innerhalb der erstreckten Frist). `erloschen ⟨2020,3,2⟩ ⟨2026,1,7⟩ (some ⟨2025,6,1⟩) 5 false` ergibt `ja`. Nötig: Eingabe
   ‚Tag der rechtskräftigen Entscheidung‘ (Ende der Frist = der spätere Tag) oder `offen`, wenn ein Antrag gestellt war.
   `erloschenUnterbrechung` hat dieselbe Lücke (Wiederaufnahme während des Verfahrens).

2. **Klasse 2, `Fragen/KrankenanstaltenPatienten.sozialversichert_aufnehmen`.** Die Frage sagt „jemanden mit Krankenversicherung“, die
   Antwort ist ein bloßes „Ja“. § 54 Abs 2 SKAG und § 87 StKAG nennen nur „Leistungsansprüche aus der sozialen Krankenversicherung“;
   für eine nur privat versicherte Person gibt es die Pflicht nicht (`darf`). Frage: ‚gesetzlich (sozial) krankenversichert‘; Antwort mit
   Land (Salzburg, Steiermark) und Paragraph.

3. **Klasse 2, Befunde ‚Verzugszinsen sind Pflicht‘ und ‚nur als Befugnis‘.** `zinsen_steiermark_salzburg` beweist für beide Länder
   denselben Wert `.ja`; der Unterschied ‚sind‘ gegen ‚können‘ steht nur in den Funktionsnamen und Kommentaren.
   `verzugszinsen_grenze_sbg` zeigt nur den Grenztag. Die Sätze nicht als Beleg für Pflicht oder Befugnis anführen (oder ein
   Ergebnistyp `muss` und `darf`).

4. **Klasse 2, ausgewiesene Definitionen als Befunde.** `StKAG.Gebuehren.dritte_nicht_gebunden` ist `rfl` über den Parameter
   `gegenueberDritten` und steht als Befund und als Schlüsselsatz der Modultabelle. `SKAG.Gebuehren.teilweise_nicht_selbst` entfaltet nur
   die Eingabe `traegerKommtAuf`, die ‚ganz oder teilweise‘ schon zusammenfasst (Befund ‚Ein Zuschuss genügt‘).
   `teilzahlungsansuchen_kein_einspruch` entfaltet ebenso das Flag. AGENTS.md: solche Sätze als ausgewiesen kennzeichnen und nicht als
   Befund führen.

5. **Klasse 2, Kopf `StKAG/Betrieb.lean`, Stichtag der Aufnahme (nach dem ersten Review geändert).** ‚davor beschränkte § 82 Abs 1
   (`LST40001681`) …‘: `LST40001681` galt laut RIS-Kopf bis 25. April 2016. Die Fassung vom 26. April 2016 bis 8. Jänner 2018
   (LGBl. Nr. 51/2016, § 118a Abs 2) ist nicht zitiert und liegt nicht im Zwischenspeicher. Das Ergebnis `offen` ist unbedenklich, die
   Aussage ‚davor‘ ist nur bis April 2016 belegt.

6. **Klasse 3, `aufnahmeRegel` (beide Länder), Operation ohne Anstaltsbedürftigkeit.** `⟨.nein, true, .nein, true, .nein⟩`, öffentlich:
   `muss`. § 54 Abs 2 SKAG sagt für diese Gruppe: „können auch Patienten aufgenommen werden, die sich einem operativen Eingriff
   unterziehen“; § 67 Abs 2 StKAG beschränkt nur, und § 87 verpflichtet „nach Maßgabe der Bestimmungen des § 67“. Die Lesart (3) im Kopf
   ‚anstaltsbedürftige oder operationswillige‘ ist fest verdrahtet, kein Satz zeigt den Unterschied. Vorschlag: `offen`.

7. **Klasse 3, Salzburg, § 54 Abs 7.** Die Landesregierung kann durch Verordnung die Aufnahme von Personen ohne Wohnsitz, die nicht
   erlegen oder sicherstellen, auf die Unabweisbarkeit beschränken. `ablehnbarOhneWohnsitz` steht nach dem Kommentar für SKAG nur für
   Abs 8; mit `.nein` ergibt die Regel fest `muss`, obwohl die Verordnung nicht erhoben ist. Entweder das Feld auch für Abs 7 erklären
   (`.offen`, wenn unbekannt) oder eigene Eingabe.

8. **Klasse 3, `StKAG.Gebuehren.vollstreckbar`, Einspruch.** `.zahlungsfrist ⟨2026,3,2⟩`, Tag 17. 3.: `ja`. Wird die Rechnung am 9. 3.
   zugestellt, läuft die Einspruchsfrist noch, und nach einem Einspruch kommt Abs 4 Z 4 (‚nach rechtskräftiger Entscheidung‘) in
   Betracht. Die Funktion hat keine Eingabe zum Einspruch. Ob Z 1 trotz Einspruchs gilt, sagt der Text nicht ausdrücklich: Eingabe oder
   ausgewiesene Annahme ‚ohne Einspruch‘.

9. **Klasse 3, `bezahltRechtzeitig` (beide Länder).** Ab dem 15. bzw. 16. Tag fest `nein`, obwohl § 66 Abs 2 SKAG eine längere Frist
   oder Teilbeträge und § 85 Abs 1 StKAG Stundung oder Teilzahlung erlauben. Die Auslassung steht für SKAG unter ‚Nicht modelliert‘,
   das Ergebnis selbst sagt es nicht. Eingabe ‚erstreckt bis‘ oder Name und Doc-Kommentar ‚innerhalb der Regelfrist‘.

10. **Klasse 3, `SKAG.Gebuehren.zahler`, Hilfsbedürftigkeit.** `false false` ergibt fest `patient`; § 65 Abs 3 lässt bei
    Hilfsbedürftigkeit die Gebühren nach den fürsorgerechtlichen Vorschriften tragen. Die Signatur kann das nicht ausdrücken.

11. **Klasse 3, `StKAG.Betrieb.antragRechtzeitig`, Übergang 2024.** Für Fristen, die innerhalb von drei Monaten nach dem 15. November
    2024 ablaufen, ergibt ein Antrag ab diesem Tag fest `nein`. Der Kopf nennt das als Lesart (keine Übergangsbestimmung gefunden);
    AGENTS.md verlangt für eine offene Lesart `offen` oder einen Satz, der den Unterschied zeigt (`antrag_alt_neu` zeigt nur alt gegen
    neu an verschiedenen Antragstagen).

12. **Klasse 3, `StKAG.Patient.entlassung`, unbenutzter Parameter `_verstoss`.** Der Text sagt nicht, dass ein Verstoß unerheblich ist;
    er nennt ihn nicht. `verstoss_unerheblich` ist `rfl`. Parameter streichen; der Ergebnisname `keinGrundInP70` sagt schon das Richtige.

13. **Klasse 4.**
    * Fragen `ambulant_nach_zehn_jahren`, `roentgen_haltbar_offen`, `obduktion_ohne_zustimmung`, `sozialversichert_aufnehmen`: Frage
      oder Antwort nennen das Land nicht durchgehend. `hausordnung_salzburg` sagt ‚Hausordnung‘, das Gesetz ‚Anstaltsordnung‘.
    * `SKAG.Betrieb.strafrahmen`: Der Name `ohneBewilligung` ist enger als § 93 Abs 1 („entgegen den Bestimmungen dieses Gesetzes
      errichtet oder betreibt“).
    * `StKAG.Gebuehren.wirksamerEinspruch`: Ein Tag vor der Zustellung ergibt `ja`; offen ist auch, ob `tag` Absenden oder Einlangen
      meint (ein spät eingelangter, rechtzeitig aufgegebener Einspruch).
    * `StKAG.Patient.mindestfristAbgelaufen`: Die Anordnung der ärztlichen Leitung steht in § 36 Abs 7 Z 1 lit b (Bilder und andere
      Bestandteile), das Modell wendet sie auf alle Arten an.
    * `StKAG.Patient.begleitperson` hat kein `@key` (§ 68). `@key 20000106/p85/abs1` deckt den ganzen Absatz, Stundung und Teilbeträge
      sind aber nicht modelliert.
    * `SKAG/Patient.lean`, Entlassung ab 1. Juni 2011: `LSB40012567` galt bis 30. November 2019, die zitierte heutige Fassung ab
      1. Jänner 2020; die Fassung im Dezember 2019 ist nicht genannt.

## Nach dem ersten Review geändert

* Aufnahme StKAG ab 9. Jänner 2018: Stichtag stimmt mit `LST40022193` überein (siehe aber Fund 5).
* Gebührenfristen: Tage vor 2000 ergeben `offen`; kein falsches Ergebnis gefunden.
* `@nicht-modelliert`: Die Gründe zu § 54 Abs 7 (SKAG) und § 66 Abs 2 (SKAG) tragen die festen Antworten nicht (Funde 7 und 9).
* Aus dem ersten Review umgesetzt und hier bestätigt: `keinePflicht`, `jahre` in `erloschenUnterbrechung`, `rahmen` in
  `vollstreckbar`, offenes Interesse in `obduktionRegel`, `eingewiesen` in `zuEntlassen`.

## Prüfblatt

Drei Einordnungen ‚no effect‘ in der Gesamtfassung nachgelesen: § 58 SKAG (Blutabnahme; Abs 2 regelt zwar, wer deren Kosten trägt,
berührt aber keine der Funktionen), § 95 SKAG (alte Rechte bleiben), § 66 StKAG (Sonderklasse). Alle drei halten.

## Ohne Befund

Aufbewahrungsfristen samt Grenztagen, Begleitperson Salzburg, vorzeitige Entlassung, Obduktion, Zwischenrechnung ab 30 Tagen,
Verzugszinsen ab dem 43. Tag, § 67 Abs 3 SKAG, Vorauszahlungsgrenzen, Strafbeträge, Fassungswechsel des § 16 Abs 2 am
15. November 2024 (§ 118a Abs 8 Z 3).

## Erledigung

| Fund | Was geschah |
|---|---|
| 1 | Behoben: `erloschen` und `erloschenUnterbrechung` nehmen den Stand des Antrags (`Antragsstand`) samt Tag der rechtskräftigen Entscheidung. |
| 2 | Behoben: Frage nennt gesetzliche Versicherung, Länder und Paragraphen. |
| 3 | Befunde sagen jetzt, dass nur Wortlaut und Funktionsname Pflicht und Befugnis trennen. |
| 4 | Sätze als ausgewiesen gekennzeichnet, aus Befunden und Modultabelle genommen. |
| 5 | Behoben: `LST40001681` ist nur bis 25. April 2016 angeführt. |
| 6 | Behoben: nur operativer Eingriff ohne Anstaltsbedürftigkeit ergibt für Sozialversicherte `offen`; Lesart (3) angepasst. |
| 7 | Feld `ablehnbarOhneWohnsitz` erfasst auch die Verordnung nach § 54 Abs 7 (`offen`, wenn unbekannt). |
| 8 | Behoben: `vollstreckbar` hat die Eingabe `einspruch`. |
| 9 | Umbenannt in `bezahltInRegelfrist`, Doc-Kommentar nennt die Grenze. |
| 10 | Behoben: Eingabe `hilfsbeduerftig` in `zahler`. |
| 11 | Behoben: Übergangsfälle 2024 ergeben `offen`. |
| 12 | Parameter `_verstoss` und `verstoss_unerheblich` gestrichen. |
| 13 | Länder in den Fragen, `entgegenGesetz`, Einspruch vor Zustellung `offen`, Anordnung nur für Bilder sicher, `@key` § 68, Hinweis zur § 56-Fassung. |

## Nachtrag: Schlussprüfung

* **Klasse 2, behoben (`SKAG.Betrieb.aufnahmeRegel`):** § 54 Abs 2 Satz 3 SKAG und § 67 Abs 2 Satz 2 StKAG verlangen, bei der Aufnahme auf Zweck
  und Umfang der Anstalt Bedacht zu nehmen; das Modell sagte für Sozialversicherte ohne diese Einschränkung `muss`. Neue Eingabe
  `zweckOderUmfangEntgegen`; steht etwas entgegen oder ist es ungeklärt, ist das Ergebnis `offen` (`aufnahme_zweck_umfang`). Frage angepasst.
* **Klasse 4, behoben:** Im Zitat des § 36 Abs 7 StKAG fehlten die Gliederungsbuchstaben a und b; eine Frage zu Röntgenbildern war sprachlich falsch.
* Rechtsprechung zu § 54 SKAG und §§ 67, 87 StKAG nachgefragt (RIS, 25. 12. 2026): ohne Treffer.
