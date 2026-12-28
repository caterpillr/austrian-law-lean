# Review: StmkWFG, begünstigte Personen, Vermietung, Förderungsarten, Sanierung, Mietzins (28. 12. 2026)

Geprüft: `AustrianLawLean/StmkWFG/{Beguenstigte,Nutzung,Foerderungsarten,Sanierung,Mietzins}.lean`,
`AustrianLawLean/Fragen/WohnbaufoerderungSteiermark.lean`. Vorgehen: zuerst blind nach dem Gesetzestext und den Signaturen beantwortet, dann
mit den Modulen verglichen.

Blindantworten zu den elf Fragen: 80 oder 100 %; offen; Jungfamilie ja; Vermietung ohne Zustimmung nein; Mietkauf ja; 40 Jahre nein; alter
Rückstand nein; Fenster nicht zu jung; Eigenheim nicht verloren, solange nicht fertig (Unterbrechung: offen); voller Richtwert nein;
Leitungen: gebunden. Sie stimmen mit den Modulen überein bis auf die Unterbrechung (Fund 3). Die Lesarten zu § 2 Z 12 (zweite Person,
angefangene Stufe), zu Graz (§ 22 Z 3) und der fehlende Betrag in § 22 Z 3 tragen; für letzteren spricht auch § 50 Abs 3 Satz 2
(„gemäß § 22 vorgesehenen maximalen Gesamtbetrages pro Quadratmeter“).

## Klasse 1: falsches Ergebnis

1. **`Mietzins.deckel6a` / `mietzinsSanierungZulaessig`, § 52 Abs 6a.** Abs 6a gilt „abweichend von Abs. 6“, und Abs 6 regelt nur die
   Neuvermietung nach einer umfassenden Sanierung. `deckel6a` prüft nur `vorrangigBeitraege`. Gegenbeispiel aus dem Modul selbst:
   `⟨true, false, false, ⟨2020,1,1⟩, 3, .offen⟩` (weder umfassend noch Assanierung), 700 von 1000 ergibt `nein`, obwohl Abs 6a nicht greift.
   Vorschlag: `s.umfassendeSanierung` und eine Eingabe `neuvermietung` verlangen, sonst `none`; Beispiel und Docstring anpassen.
2. **`Beguenstigte.beguenstigt`, § 2 Z 12 lit d Satz 2.** Wer die bisherige Wohnung nach der Ausnahme behalten darf, gibt die Erklärung nicht
   ab. `beguenstigt … true false` liefert dann `nein`, während `altwohnungBehalten` für denselben Fall `offen` liefert. Vorschlag: Ergebnis
   der Ausnahme als Eingabe (`Wertung`) einbeziehen (ohne Erklärung: Ausnahme `nein` ergibt `nein`, `offen` ergibt `offen`). Auch den Fall ohne
   bisherige Wohnung im Docstring nennen.
3. **`Sanierung.baubeginnUnschaedlich`, § 49 Abs 1 erster Spiegelstrich.** Der Text sagt: „darf die ohne wesentliche Unterbrechung erfolgte
   Bauführung … nicht abgeschlossen sein“. Bei unterbrochener und nicht abgeschlossener Bauführung ordnet er nichts ausdrücklich an; das Modell
   liefert `nein` (`und .nein .ja`). Ob die Unterbrechung die Ausnahme vom Verbot beseitigt, ist eine zweite Lesart. Vorschlag: diesen Fall
   `offen`, beide Lesarten im Docstring, ein Satz dazu; die Antwort in `frage_eigenheim_schon_begonnen` mitziehen.

## Klasse 2: irreführend oder zu weit

4. **`Foerderungsarten.beitragZurueck`, `errichtungsbeitragZurueck`, `zinsenzuschussEinzustellen`, `sanierungszuschussEinzustellen`.** `some
   false` liest sich als „muss nicht zurückgezahlt werden“, gesagt ist nur, dass die eine Bestimmung nicht greift. Gegenbeispiel:
   widmungswidrige Verwendung bei erfüllten Auflagen, `beitragZurueck … false = some false`, aber § 47 Abs 8 verlangt die Rückzahlung. So
   behandelt es `Kuendigung` schon (`none`). Vorschlag: ohne Grund `none`, oder Namen und Docstring auf „nach § … Abs …“ verengen und
   § 47 Abs 8 nennen.
5. **`Mietzins.eigenmittelAbstattungZulaessig`, `grundkostenanteilZulaessig`, § 51 Abs 1.** Abs 1 gilt nur für Wohnungen, die von Gemeinden,
   Gemeindeverbänden oder gewerblichen Bauträgern errichtet und nach dem II. Hauptstück gefördert wurden, und nur „sofern nicht eine andere
   Höhe in Form einer Förderungsvoraussetzung festgelegt wird“. Weder Eingabe noch Docstring noch Kopf nennen das; für gemeinnützige
   Bauvereinigungen antwortet das Modell trotzdem. Vorschlag: Eingabe für den Anwendungsbereich, sonst `none`.
6. **`Mietzins.mietzinsSanierungZulaessig`, § 52 Abs 6a, 7, 8.** Die Rücklage für die Erhaltung darf „darüber hinaus“ geltend gemacht werden;
   bei Abs 8 zählen Küche und Erstausstattung dagegen mit. Der Parameter `mietzins` sagt beides nicht. Wer den Mietzins samt Rücklage
   eingibt, bekommt fälschlich `nein`. Vorschlag: im Docstring „Hauptmietzins ohne Rücklage, bei Abs 8 samt Küche und Erstausstattung“, ebenso
   in `frage_assanierung_voller_richtwert`.
7. **`Mietzins.deckelNeubau`, § 51 Abs 5 Satz 2.** Den Eigenmitteln gemeinnütziger Bauvereinigungen sind sonstige Mittel zu gleichen oder
   günstigeren Bedingungen gleichgestellt. Der Docstring nennt nur die Eigenmittel; wer 10 % gleichgestellte Mittel nicht einrechnet, bekommt
   2/3 statt 60 %. Vorschlag: im Docstring von `eigenmittelProzent` ergänzen.
8. **`Nutzung.vermietungZulaessig`, `uebertragungZulaessig`, § 8 Abs 6.** Beide liefern `ja` bzw. `true` ohne die Nutzungsverpflichtung, ohne die
   Übertragung und Vermietung „nur zulässig“ sind; sie steht getrennt in `nutzungsverpflichtungErfuellt`. Vorschlag: als Eingabe in beide
   Funktionen aufnehmen (oder Namen und Docstring auf Abs 1 bzw. Abs 3 allein beschränken).

## Klasse 3: Schwäche

9. **`darlehenZulaessig` (.errichtung), `rueckzahlungszinsBp`:** `basiszinsBp : Nat` kann einen negativen Basiszinssatz nicht ausdrücken. Er war
   nach meinem Kenntnisstand 2016 bis 2022 negativ (hier nicht nachgelesen), und die Funktionen antworten für diese Tage. Mit 0 statt des
   negativen Werts ist die Grenze zu hoch. Vorschlag: `Int`.
10. **`erhoehungZulaessig`, § 52 Abs 4:** antwortet ab 1. 1. 1993, § 56 Abs 2 setzt die Änderung des § 52 Abs 1 und 4 aber erst mit
    18. Juni 1994 in Kraft. Vorschlag: diesen Tag als Grenze.
11. **`Sanierung`, `@key p24/abs2`:** Die Voraussetzungen des Abs 2 für Mietwohnungen (unbefristete Verträge, vorrangig Begünstigte) und der
    zeitgemäße Ausstattungsstandard sind weder modelliert noch als nicht modelliert genannt. **`@key p2/z9`** deckt ganz Z 9, modelliert ist nur
    lit g. **`@key p10/abs1`** deckt ganz Abs 1. Vorschlag: feinere Schlüssel oder `@nicht-modelliert`.
12. **§ 21 fehlt.** Die Fristvoraussetzung in Abs 1 Z 2 (Benützungsbewilligung „grundsätzlich höchstens drei Jahre“) und „als
    erste“ in Abs 1 sind nirgends modelliert und nicht unter „Nicht modelliert“ genannt; das Prüfblatt führt § 21 als „k“. Vorschlag:
    modellieren (mit `offen` wegen „grundsätzlich“) oder ausweisen.
13. **`werberZulaessig`, § 45 Abs 3:** Ein Mieter, der um § 28 ansucht, muss die Zustimmung des Vermieters nachweisen; `.bewohner true` liefert
    `true`. Vorschlag: im Docstring nennen (Prüfblatt: § 45 nicht nur „k“).
14. **`einkommenUnschaedlich (80, 80) = offen`:** Bei Eigenheim und Ersterwerb ordnet der Text bei Überschreitung eine gekürzte Förderung an;
    das spricht dafür, dass die Person begünstigt bleibt. `offen` ist vorsichtig, der Docstring sollte den Grund nennen.
15. **`alleMieterGebunden`** nimmt 5 Zustimmende von 4 Mietgegenständen an; **`erfasst`** zählt auch nach der Geltendmachung fällige Beträge als
    Rückstand. Unmögliche Eingaben abfangen.
16. **`grundkostenanteilZulaessig`** prüft bei einem Baurecht gegen den Einheitswert, dort ist der Bauzins maßgeblich (§ 51 Abs 1 Z 3). Ausweisen.
17. **`vermietungZulaessig` (.anKoerperschaft, Weitergabe an nicht Begünstigte):** `offen` ist schwach begründet; Satz 3 hebt nur die
    Beschränkung auf Dienstnehmer auf, Satz 1 („nur an begünstigte Personen“) bleibt. Lesart im Kopf nennen oder `nein`.

## Klasse 4: Prosa

18. **`graz_ohne_ausnahmefall_offen`:** Der Docstring sagt auch „über 30 Prozent nein“, der Satz beweist nur `offen` für 11, 25 und 30.
    Vorschlag: zweite Konjunktion mit 31.
19. **Geltungsbeginn, `Nutzung`:** § 56 Abs 39 ändert nur § 8 Abs 3 dritter Satz (und § 5 Abs 1 Z 9), nicht Abs 1, 5 und 6. Die Grenze
    1. 1. 2024 ist der Beginn der gelesenen Fassung; so sagen. **`Sanierung`:** § 56 Abs 23 nennt bei § 23 nur Abs 1 Z 1 und 2 und bei § 50 nur
    Abs 3; für § 23 Abs 2 und § 50 Abs 1, 2 ist der Tag eine vorsichtige Grenze.

## Sonst geprüft

* Geltungsbeginn gegen § 56: Abs 7, 11 bis 14, 18, 23, 27, 28, 33, 34, 36, 38, 40, 41 stimmen mit den verwendeten Daten (Ausnahmen: Funde 10
  und 19).
* Grenzen (Alter 35/40, 30 Jahre, 3 bzw. 1 Jahr, 10/25/30 %, 20 %, 50 %, 6 Monate, 2 Anwendungen, 3/4, 15 Jahre, 1. 1. 2023): Richtung richtig.
* Wortlaut-Zitate: `tools/zitate.py` über die fünf Module ohne Beanstandung. Der VwGH-Rechtssatz Ro 2018/16/0015 steht so im RIS.
* Prüfblatt: §§ 10a, 12 und 45 nachgelesen. § 10a (Pauschalbeträge ohne Zahl): „k“ trägt. § 12: Abs 3 enthält eine Zahl (bei Eigenheimen 70 % der
  Gesamtbaukosten), die kein Modul rechnet; als nicht modelliert genannt, ändert kein Ergebnis. § 45: siehe Fund 13. Zu § 21 siehe Fund 12.
* Judikatur wiederholt: `§52` Justiz und `§49` Vwgh je 0 Treffer, `§47` Vwgh 1 Treffer, wie angegeben (nur Rechtssätze).
* Nicht geprüft: Lake-Build und Gate.

Keine Rechtsauskunft.

## Erledigung

| Fund | Was geschah |
|---|---|
| 1 | `Mietzins.deckel6a` verlangt umfassende Sanierung und Neuvermietung (neues Feld `neuvermietung`); Beispiele ergänzt. |
| 2 | `Beguenstigte.beguenstigt` nimmt die Ausnahme nach lit d (Ergebnis von `altwohnungBehalten`) als Eingabe. |
| 3 | `Sanierung.baubeginnUnschaedlich`: wesentlich unterbrochene oder offene Bauführung ergibt `offen`. |
| 4 | `beitragZurueck` und `errichtungsbeitragZurueck` berücksichtigen die widmungswidrige Verwendung (§ 47 Abs 8). |
| 5 | `abs1Anwendbar` als Voraussetzung von § 51 Abs 1 Z 2 und 3. |
| 6, 7 | Docstrings: Mietzins ohne Rücklage, Küche bei Abs 8; gleichgestellte Mittel. |
| 8 | `uebertragungZulaessig` und `vermietungZulaessig` verlangen die Nutzungsverpflichtung (§ 8 Abs 6). |
| 9 | Basiszinssatz ist `Int`. |
| 10 | `erhoehungZulaessig` ab 18. Juni 1994. |
| 11 | Schlüssel `p2/z9/litg` und `p24/abs2/satz1`; § 24 Abs 2 Satz 3 unter „Nicht modelliert“. |
| 12 | § 21 unter „Nicht modelliert“ ausgewiesen. |
| 13 | Mieter mit Vermieterzustimmung (§ 45 Abs 3) als eigener Antragsteller. |
| 14 | Begründung des `offen` im Docstring. |
| 15 | Mehr Zustimmungen als Mietgegenstände ergibt `none`; künftig fällige Beträge zählen nicht als Rückstand. |
| 16 | Docstring: Baurecht (Bauzins) nicht erfasst. |
| 17 | Bleibt `offen`: Die Bedingung „begünstigte Personen“ steht im Satz über die Dienstnehmer; der Docstring sagt das. |
| 18, 19 | Docstring und Geltungsbeginn berichtigt. |
