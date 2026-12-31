# Review: Verwaltungsvollstreckung, Einziehung, Kraftloserklärung (VVG, VEG, KraftlG) vor dem Vorschlag

Geprüft wurden die Gesetzestexte (Gesamtfassungen vom 29. Dezember 2026), die zwischengespeicherten früheren Fassungen, die drei
Module, die Fragen und das Prüfblatt. Keine RIS-Abfrage. Die unten genannten Eingaben wurden mit `#eval` nachgerechnet.

## Kurzurteil

Beträge, Fristlängen, Stichtage, Frühjahr 2020 und alle Antworten der Fragen stimmen mit den vorab aus dem Text gebildeten
Antworten überein. Ein Fund der Klasse 1 (Basiszinssatz kann nicht negativ sein), fünf Funde der Klasse 2 (sichere Antwort, wo
eine Bedingung fehlt oder der Text offen ist), dazu Textfehler. Vor dem Vorschlag sollten 1 bis 6 behoben werden.

## Klasse 1 (falsches Ergebnis)

1. `VVG.Zwangsmittel.finanzierungskostenJedenfallsAngemessen`: `basis : Nat`. Der Basiszinssatz war jahrelang negativ (etwa
   −0,62 % von 2016 bis 2022; Angabe aus allgemeinem Wissen, nicht im RIS nachgelesen), und § 11 Abs 4 gilt in dieser Zeit. Der
   Fall lässt sich nicht eingeben. Wer `0` einsetzt, bekommt für 2,00 % `.ja`; richtig liegt die Grenze bei 1,38 %, das Ergebnis
   ist `offen`. Abhilfe: `basis : Int`, Vergleich `(zins : Int) ≤ basis + 200`, Beispiel `(-62) 138 = .ja`, `(-62) 139 = .offen`.

## Klasse 2 (zu sicher oder fehlende Bedingung)

2. `VVG.Zwangsmittel.ersatzBeitragZulaessig`: liefert `true`, sobald der Deckel von 10 % eingehalten ist. „Darf nicht
   übersteigen“ ist nur eine notwendige Bedingung; der Beitrag muss außerdem angemessen sein und setzt eigene Leistungen der
   Behörde bei einer Ersatzvornahme voraus (§ 11 Abs 3). Abhilfe: `Wertung` mit `offen` bis zum Deckel und `nein` darüber, oder
   Name `ersatzBeitragImDeckel`; Docstring des Satzes `ersatzbeitrag_grenze` entsprechend.
3. `VEG.Einziehung.anspruchVerjaehrt`: Am Tag nach dem Jahrestag `.ja`, auch wenn der Jahrestag ein freier Tag ist. Beispiel:
   Rechtskraft 1. 7. 2021, der Jahrestag 1. 7. 2051 ist ein Samstag, Aufruf für Sonntag, den 2. 7. 2051 → `.ja`. Ob das Ende
   nach § 903 ABGB auf Montag rückt, sagt § 13 Abs 1 nicht; nach der Hausregel zu Verjährungsfristen ist das `offen`. Außerdem
   fehlt eine Eingabe für Hemmung oder Unterbrechung der Verjährung; „Nicht modelliert“ nennt das, das `.ja` sagt trotzdem
   „verjährt“. Abhilfe: zwischen Jahrestag und verschobenem Tag `offen`; Eingabe `gehemmtOderUnterbrochen` oder die Annahme im
   Docstring nennen.
4. `VVG.Zwangsmittel.ueberpruefungFaellig`: Mit `beschwerde = true` für jeden späteren Tag `.nein` (Beispiel: Haft seit
   1. 3. 2026, Tag 1. 3. 2027). § 10a Abs 4 sagt „Diese Überprüfung hat zu entfallen, soweit eine Beschwerde gemäß Abs. 1 bereits
   eingebracht wurde“; der Überprüfung folgen weitere „alle vier Wochen“. Ob eine einmal eingebrachte Beschwerde alle späteren
   Überprüfungen ersetzt, ist offen. Abhilfe: nach dem Grenztag mit Beschwerde `offen`. Zugleich im Docstring sagen, dass `ja`
   „die Überprüfungspflicht hat eingesetzt“ heißt und nicht, dass an diesem Tag ein Termin liegt (der Vierwochentakt ist nicht
   gerechnet).
5. `VVG.Zwangsmittel.haftAlsZwangsmittelVorgesehen` und `zwangsgeldHoechstCent` zu Beginn des Jahres 2022: `NOR40227355` ist
   die Fassung nach der Aufhebung durch den VfGH (BGBl. I Nr. 118/2020, im Dokument mit „(VfGH)“ bezeichnet): ab 1. 1. 2022 ohne
   Haft, 726 Euro. BGBl. I Nr. 14/2022 setzt Haft und 2 000 Euro nach § 13 Abs 8 mit 1. 1. 2022 in Kraft, ist nach den
   Änderungsdaten der Dokumente aber anscheinend erst danach kundgemacht worden (RIS-Stand 1. 3. 2022; Kundmachungstag nicht
   nachgesehen). Für den 15. 1. 2022 antwortet das Modell bei der Haft `.ja`. Ob eine Haft rückwirkend vorgesehen sein kann, ist
   jedenfalls nicht sicher. Abhilfe: Kundmachungstag nachsehen; liegt er nach dem 1. 1. 2022, für die Zeit dazwischen `offen`
   oder eine ausgewiesene Lesart. Der Satz im Modulkopf über die „widersprüchlichen Kopfdaten“ soll die Aufhebung nennen.
6. `KraftlG.Aufgebot.zahlungssperreWirkt`: `true` für jeden Tag nach der Kenntnis, etwa Kenntnis 10. 3. 2006, Tag 11. 3. 2026.
   Nach § 9 Abs 2 Satz 2 endet das Verbot mit Einstellung oder Kraftloserklärung; Satz 4 erlaubt beim Lagerschein die Leistung
   gegen Sicherheit. Der Docstring nennt das, Name und `Bool` sagen trotzdem „wirkt“. Abhilfe: Eingabe `verfahrenBeendet` oder
   Name `zahlungssperreBegonnen`.

## Klasse 3 (Text)

7. Docstring von `zwangsgeld_betrag_grenze`: „2 000 Euro … sind … zulässig“, der Satz beweist `.offen`.
8. `KraftlG`: Die Docstrings von `kraftlos_grenze` und `kraftlos_samstag_nein` sprechen von „die Kraftloserklärung `nein`/`ja`“;
   bewiesen ist nur der Fristablauf. `anmeldung_vor_2005` sagt „die Anmeldung … `offen`“, beweist aber nur `geltungAb2005`
   (ein Konjunkt `anmeldungFristgerecht .sonstige ⟨2004, 12, 31⟩ … = .offen` ergänzen).
9. `KraftlG`, Befund „Der Beschluss kommt erst nach dem Ablauf“: „die Zustellung der Ediktsdatei“ ist sinnlos; gemeint ist die
   Zustellung des Edikts. `kraftloserklaerungFristAbgelaufen`: Neben Klage und Einstellung nach § 10 fehlt die Einstellung nach
   § 11 Abs 2.
10. `VEG`, Lesart „Vierzehn Tage … und vier Wochen … sind Fristen im Verfahren außer Streitsachen (§ 1 Abs 1)“: Für § 15 nennt
    der Docstring das selbst nur eine Lesart. `wertNachFristSofort`: Das Gesetz spricht vom Ablauf der „Frist von einem Jahr“;
    eine Hemmung oder ein Beweisgegenstand (§ 8) ist keine Eingabe. Annahme „die Jahresfrist ist abgelaufen“ nennen.
11. `VVG`: „2%“ als 2 Prozentpunkte steht im Docstring, nicht unter „Lesarten“. `Akteur` hat keinen Fall für juristische
    Personen des öffentlichen Rechts, die keine Körperschaften sind (§ 5 Abs 4 erfasst sie).
12. Prüfblatt, drei Stichproben der Spalte „no effect“: VVG § 6 (Abs 2 verweist für den Vollzug der Haft auf den III. Teil VStG),
    KraftlG § 11 (Abs 2: Das Verfahren ist einzustellen, die Urkunde wird nicht für kraftlos erklärt) und KraftlG § 13 (Wirkung
    des Beschlusses, befreiende Leistung). Alle drei ändern Ergebnisse und sind nicht modelliert; so sollten sie dort stehen.

## Geprüft ohne Befund

§ 5 Abs 1, 3, 4 VVG in beiden Fassungen ab 2008 (außer Nr. 5), § 10a Abs 3, § 2 Abs 2, § 4 Abs 1, § 7; VEG §§ 3, 7, 8, 9, 11
Abs 4, 15; KraftlG §§ 1, 2, 7, 8, 14 Abs 2 und § 19 Abs 4, 5; die sieben Fragen.

## Erledigung

| Fund | Erledigt |
| --- | --- |
| 1 | `finanzierungskostenJedenfallsAngemessen` nimmt den Basiszinssatz als `Int`; Beispiel mit −0,62 %. |
| 2 | `ersatzBeitragZulaessig` ist eine `Wertung` (über 10 % `nein`, sonst `offen`). |
| 3 | `anspruchVerjaehrt`: bis zum nächsten Werktag nach einem freien Jahrestag `offen`; Annahme ohne Hemmung und Unterbrechung genannt. |
| 4 | `ueberpruefungFaellig`: mit Beschwerde nach dem vierten Monat `offen`; Vierwochentakt als nicht gerechnet genannt. |
| 5 | Haft vom 1. Jänner bis 31. März 2022 `offen` statt `ja`, mit Lesart im Kopf; Kundmachungstag nicht geprüft. |
| 6 | Umbenannt in `zahlungssperreBegonnen`. |
| 7 bis 9 | Doc-Kommentare berichtigt, `anmeldung_vor_2005` beweist auch das `offen`. |
| 10, 11 | Annahme bei `wertNachFristSofort`; Lesart zu den 2 Prozentpunkten; Hinweis bei `Akteur`. |
| 12 | VVG § 6, KraftlG §§ 11, 13 unter „Nicht modelliert“ als ergebnisändernd genannt. |
