# Review: MTD-Gesetz 2024, Berufsausübung, Anerkennung, vorübergehende Dienstleistung (25. 12. 2026)

Geprüft: `MTDG/Ausuebung.lean`, `MTDG/Anerkennung.lean`, `MTDG/Dienstleistung.lean`, `Fragen/MtdBerufsausuebung.lean`,
`MTDG/Berechtigung.lean` (nur Diff), Prüfblatt. Erst Gesetzestext und Fragen gelesen, dann der Code.

In Ordnung: `tools/zitate.py` meldet OK. Die Antworten der neun Fragen treffen mein eigenes Ergebnis. Stichtage (31. 8. 2024, 1./2. 1. 2035,
31. 12. 2020, Aussetzung sechs Monate und ein Jahr, Assistenz zwei Jahre, § 50 mit 2. März 2026) stimmen. Abfrage `"MTDG 2024 §30"` Vwgh
wiederholt: 0 Treffer in den Rechtssätzen.

## Klasse 1 (falsches Ergebnis)

1. `Dienstleistung.zuUntersagen`, `Entscheidung.unterschied`: § 50 Abs 6 verlangt einen wesentlichen Unterschied, „der die Gesundheit …
   gefährden könnte“. Die Bedingung fehlt; ein ungefährlicher Unterschied führt zur Untersagung und zu `nein`.
2. `Dienstleistung.darfAufgenommenWerden` `.unterschied`: stets `nein`. Abs 7 erlaubt den Beginn auch „nach Ablauf der in Abs. 5 und 6
   angeführten Fristen“; die Monatsfrist des Abs 6 wird nicht gelesen (trotz `@key …/abs6`, `pruefungsfristOffen` ist nicht angeschlossen).
   Ist die Frist ab Zustellung um und weder ein Scheitern festgestellt noch untersagt, ist das zumindest `offen`. „Steht aus“ und
   „gescheitert“ trennen. Befund und `negativ_bleibt_negativ` anpassen.
3. `Anerkennung.entscheidungsfristOffen`, `bestaetigungsfristOffen`: § 44 Abs 6 Satz 3 ordnet § 6 DLG an. Nach § 6 Abs 4 DLG
   (`NOR40202675`) beginnen bei Einbringung über den Einheitlichen Ansprechpartner die Entscheidungsfristen erst mit dem dritten Werktag.
   Beispiel: vollständig am Mo 2. 3. 2026 über den EAP: am 3. 7. läuft die Viermonatsfrist noch, das Modell sagt `nein`. Satz 3 ist auch laut
   `tools/stellen.py` nicht zugeordnet und fehlt im Prüfblatt unter den allgemeinen Gesetzen.
4. `Ausuebung.verletztVerschwiegenheit`: gibt `ja` auch für die Auskunft, die § 35 Abs 2 (und die Information nach § 33 Abs 2) gebietet,
   während `auskunftsPflicht (.gesundheitsberuf true .ja)` `some .ja` liefert. Pflicht und Verletzung zugleich. Eingabe ergänzen oder `offen`,
   Lesart nennen.

## Klasse 2 (fehlende Bedingung, Überbehauptung)

5. Falsche Prosa: Kopf (`## Befunde`, `## Annahmen`) und Docstring von `abgelaufen` sagen, zwischen rechnerischem und verschobenem Ende
   sei es `offen`. Der Code gibt dort `nein`. Geprüft: `abgelaufen ⟨2026,4,2⟩ ⟨2026,5,3⟩ 1 = .nein`, ebenso `darfAufgenommenWerden`
   = `some .nein`. `offen` entsteht nur zwischen Ein- und Zweimonatsfrist. Auch der Befundtitel „erst nach der Entscheidungsfrist“
   passt nicht zu diesem `offen`.
6. `Dienstleistung.erneuerungNoetig`: Abs 3 erneuert die „Meldung gemäß Abs. 2“, die es ohne nötigen Aufenthalt nicht gibt (vgl.
   `meldepflichtig`). Bei reiner Fernleistung kommt trotzdem `true`. Abs 3 Satz 2 (ergänzende Urkunden) fehlt trotz `@key`.
7. `Ausuebung.berechtigt` mit `altberechtigt = true`: `.ja` auch ohne Registereintrag (Beispiel behauptet das). § 59 Abs 1 lässt die
   Berechtigung aufrecht, befreit aber nicht ausdrücklich von § 27 Abs 1 Z 5 und den übrigen Voraussetzungen. Annahme nennen oder `offen`.
8. `nichtigWegenProvision` und `Anerkennung.nachweisAusserhalbEwr` sind Identitäten (AGENTS: kein Modell). Bei § 52 Abs 1 fehlen „nicht
   unter §§ 44 ff.“ und die tertiäre Einrichtung; bei § 39 Abs 2 die Zuweisung von oder durch die Person und die Rückforderung.
9. `Anerkennung.partiellZuGewaehren`: Die Grundvoraussetzung des § 49 Abs 1 (Nachweis in einem Teilgebiet, in EWR oder Schweiz erworben,
   Antrag) ist weder Eingabe noch Annahme.
10. `Ausuebung.ausbildungsEinsatzZulaessig`: § 45 Abs 2 (nur Tätigkeiten mit unmittelbarem Zusammenhang), § 29 Abs 2 (Kompetenzen des
    Berufsbilds, fachkompetente Person) und § 29 Abs 1 (qualifizierte Person, in Österreich) fehlen; `⟨true, true⟩` gibt `true`.
    Prüfblatt: § 45 und § 33 sind darum nicht „no effect“ (siehe auch Punkt 4). §§ 48/51 nachgelesen: zutreffend.

## Klasse 3 (kleiner)

11. `## Geltungsbeginn` (Anerkennung): nicht alle Funktionen mit Tag geben `none` (`ukGleichgestellt`, `neueNachweise`,
    `lehrgangsDauerZulaessig`, `bewilligungsDauerZulaessig`).
12. `rechnungPflicht`: § 39 Abs 4 nennt „freiberuflich“ nicht (nur Abs 3); den Docstring als Lesart formulieren.
13. `drittlandGleichgestellt`: die Vorlage der Bescheinigung (§ 44 Abs 3 Z 2) fehlt.
14. `neueNachweise`: dass die Aussetzung ab dem Antrag zählt, ist eine nicht genannte Lesart.
15. `massnahme .nein .offen = .offen` verdeckt, dass die Aufforderung nach Abs 5 jedenfalls feststeht.
16. Fragen: `frage_wahl` und `frage_dienstleistung` nennen Annahmen (kein lit a; Staatsangehörigkeit, Niederlassung, Nachweis) nicht in der
    Frage bzw. Antwort. `frage_bestand` beweist den Satz zum neuen Sitz nicht (nur `neuer_sitz_nur_bis_zwei`).
17. Die Dokumente stehen noch nicht in `stand/`; `tools/stellen.py` prüft die Stellen erst nach `integrieren.py --eintraege` vollständig.

## Erledigung

| Nr. | Was getan wurde |
| --- | --- |
| 1 | `zuUntersagen` verlangt jetzt den wesentlichen und den gesundheitsgefährdenden Unterschied (beide als `Wertung`). |
| 2 | `Entscheidung` trennt `unterschied` (mit Zustellungstag, Prüfung ausstehend) und `untersagt`; nach Ablauf der Monatsfrist des Abs 6 ist der Beginn offen, `untersagung_sperrt` ersetzt den früheren Satz. |
| 3 | `entscheidungsfristOffen` hat die Eingabe `eapBeginn` (§ 44 Abs 6 Satz 3 mit § 6 Abs 4 DLG), Stelle zugeordnet. |
| 4 | `verletztVerschwiegenheit` hat die Eingabe `gebotenNach35oder33`; ohne anderen Grund ist eine gebotene Auskunft offen (Lesart im Docstring). |
| 5 | `abgelaufen` gibt zwischen rechnerischem und verschobenem Ende jetzt `offen`, wie beschrieben. |
| 6 | `erneuerungNoetig` setzt einen erforderlichen Aufenthalt voraus; Abs 3 Satz 2 als nicht modelliert ausgewiesen. |
| 7 | Altberechtigte ohne Registereintrag: `offen` (Lesart im Docstring). |
| 8 | `nichtigWegenProvision` und `nachweisAusserhalbEwr` tragen die Merkmale des Textes. |
| 9 | `Teilzugang` enthält Teilgebiets-Nachweis und Antrag. |
| 10 | Getrennte Funktionen für Anpassungslehrgang (§ 29 Abs 1, § 45 Abs 2) und Studierende (§ 29 Abs 2) mit allen Merkmalen. |
| 11, 12, 14 | Geltungsbeginn-Satz, Lesart bei der Rechnung und Lesart bei der Aussetzung ergänzt. |
| 13 | Bescheinigung in `drittlandGleichgestellt`. |
| 15 | `massnahme` gibt Sperre und Aufforderung getrennt. |
| 16 | Annahmen in den Fragen ergänzt, `frage_bestand` beweist auch den neuen Sitz. |
| 17 | Stand-Einträge im Integrationscommit. |
