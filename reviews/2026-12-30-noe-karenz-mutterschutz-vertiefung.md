# Review: NÖ Mutterschutz-LG §§ 5–8, 15a–15h und NÖ Vater-KUG §§ 8, 11–13

Gelesen gegen die gespeicherten Gesamttexte (ohne RIS-Abruf), nicht gebaut. MSchLG = 20000554, VKUG = 20000467. Keine Rechtsauskunft.

1. **hoch** · `NoeMSchLG/Karenz.lean`, `teilschutzEnde` · § 15a Abs 5: „endet vier Wochen 1. nach dem Ende des jeweiligen Karenzurlaubsteiles, 2. nach dem Ende des zweiten …, sofern … bis zum Ende der Frist des § 4 Abs. 1 bekannt gegeben“.
   Eingabe `⟨2027,8,31⟩ (some ⟨2028,8,31⟩) false` ergibt 28. 9. 2027. Nach Z 1 schützt auch der zweite Teil bis 28. 9. 2028; Z 2 regelt nur die Zeit dazwischen mit. Das Beispiel schreibt den Fehler fest.
   Vorschlag: Schutzzeiträume bzw. beide Enden ausgeben; ohne fristgerechte Meldung nur die Lücke ungeschützt (Beginn des zweiten mit Bekanntgabe, Abs 4).
2. **hoch** · `Karenz.lean`/`Mutterschutz.aufschubZeitlichMoeglich` · § 15a Abs 2: Anspruch endet „ein Monat vor dem in § 15 Abs. 3 bzw. § 15b Abs. 1 genannten Zeitpunkt“.
   Nur die Hälfte zu § 15 Abs 3 ist gerechnet; `aufschubZeitlichMoeglich` hat keinen Parameter für den gemeinsamen Monat, obwohl der Abschnitt darauf verweist. Geburt 1. 3. 2027, gemeinsamer Monat, Karenzende 30. 11. 2028, Vater schiebt nicht auf: `.ja`; richtig `.nein` (Grenze 31. 10. 2028).
   Vorschlag: Parameter `gemeinsamerMonat` wie `NOeVKG.Karenzurlaub.aufschubFrist` (20 bzw. 17 Monate), Grenzbeispiele.
3. **mittel** · alle neuen MSchLG-Module und `Fragen` · § 1 Abs 1: gilt für Bedienstete, „sofern sie nicht in Betrieben tätig sind“ (Abs 3: weitere Ausnahmen).
   Weder Eingabe noch genannte Annahme. `frage_noeelternkarenz_nachtdienst` (Krankenpflege im Landesdienst) antwortet „Ja“, auch wenn die Pflegeperson in einem Betrieb arbeitet und dieses Gesetz gar nicht gilt. Vorschlag: Annahme in Köpfen und Fragen („nicht in einem Betrieb“).
4. **mittel** · `frage_teilzeit_vater`, `Teilzeit.dauerBisMonat` · § 15f Abs 3 Z 1: „wenn von keinem Elternteil gesetzlicher Karenzurlaub in Anspruch genommen wird“; Abs 4: „Monate in denen auch der andere Elternteil Teilzeitbeschäftigung in Anspruch nimmt“.
   Die Frage sagt nur, dass die Mutter keine Karenz nimmt; mit Karenz des Vaters ergäben 12 Teilzeitmonate 24 statt 36 (ohne Abs 5). Außerdem lässt „auch“ offen, ob nur gleichzeitige Monate oder auch abwechselnde (Teilung, Abs 6) zählen; die Lesart „alle Monate“ ist nicht genannt.
   Vorschlag: „weder Sie noch der Vater“; Lesart im Kopf, Docstring und in der Frage nennen oder bei nacheinander liegenden Monaten `offen`.
5. **mittel** · `frage_dienstreise` · § 15d Abs 2 Z 5: „Wegfall des gemeinsamen Haushaltes … oder der Betreuung des Kindes“.
   Ein halbes Jahr Ausland kann die Betreuung wegfallen lassen. Die Antwort „Nein“ beruht allein darauf, dass die Eingabe `.sonstiges` gewählt wurde. Vorschlag: „Nicht wegen der Reise als solcher; anders, wenn dadurch die Betreuung unvorhersehbar und unabwendbar wegfällt“, oder andere Frage.
6. **mittel** · `NOeVKG/Teilzeit.adoptivstufe` · VKUG § 8 Abs 2 nennt „Adoptiv- oder Pflegevater, der ein Kind nach Ablauf des 18. Lebensmonates … angenommen hat“; anders als MSchLG § 15c Abs 3 nicht „in unentgeltliche Pflege“.
   Pflegevater, Übernahme mit zwei Jahren: `.sechsMonate`. Vermutlich gemeint, aber Lesart nicht genannt. Vorschlag: im Kopf als Lesart ausweisen oder für Pflege `offen`.
7. **mittel** · Kopfaussagen zum Datum. `NOeVKG/Teilzeit`: „Für eine Übernahme, eine Geburt oder einen Antritt davor ist das Ergebnis `none`“ – `adoptivKarenzBeginnMoeglich`, `meldungAdoptivAnschluss` (§ 12) haben keine Sperre, keine Funktion sperrt nach Antritt. `Karenz.lean`: „Funktionen zu Adoption und Verhinderung geben davor `none`“ – falsch für `adoptivmutterBeginnMoeglich`, `verhinderungsKarenzBis`, `verhinderungsSchutz` (liefern auch für 2019 Werte). Vorschlag: Aussagen auf die tatsächlich gesperrten Funktionen eingrenzen.
8. **mittel** · veraltete Köpfe: `NoeMSchLG/Mutterschutz.lean` führt §§ 5–8, 15a, 15b Abs 2–4, 15c, 15d, 15f Abs 4–10, 15g, 15h als nicht modelliert; `NOeVKG/Karenzurlaub.lean` ebenso §§ 8, 11–13. Jetzt falsch. Vorschlag: auf die neuen Module verweisen.
9. **niedrig** · `aufgeschobenerTeilZulaessig` · § 15b Abs 1 Satz 2 („kann jedoch nur …, wenn … geendet hat“) und Abs 4 sind nicht Teil des Ergebnisses; `.ja` trotz Karenzende im 23. Monat. Im Docstring sagen: `ja` heißt nur, Dauer und Verbrauchsgrenze stehen nicht entgegen.
10. **niedrig** · `ruheErfuellt` · § 6 Abs 4 verlangt die Ruhe „in der auf die … folgenden“ (Kalender-)Woche; Ruhe drei Wochen später gilt als erfüllt. Eingabe oder Annahme ergänzen.
11. **niedrig** · `teilungTeilzeit`, `@key p15f/abs6` · Satz 3 (Beginn Z 1–3 der Mutter) ist nicht gerechnet und fehlt unter „Nicht modelliert“. Dass „Sie muss mindestens zwei Monate dauern“ je Teil gilt, ist eine ungenannte Lesart (auch VKUG § 11 Abs 5).
12. **niedrig** · `PRUEFBLATT.md`: „§ 1 ändert nichts an den Rechnungen“ (siehe 3); „§§ 15–17 ohne Rechenwirkung“ (§ 17 Abs 2 VKUG steht in `gilt_fuer_geburt`); „werden nicht verschoben (offen am Monatsletzten)“ – `spaetestensMonateVor` gibt auch vor freien Tagen `offen`; es fehlt, dass § 15 Abs 2 Z 2 und Abs 5 (Meldefrist der Mutter) nicht gerechnet sind, ebenso VKUG § 9, obwohl das Gegenstück § 15d gerechnet ist.
13. **niedrig** · `frage_noeelternkarenz_stillzeit`: auf „Wie viel Zeit …?“ beginnt die Antwort mit „Ja“.

**Geprüft und richtig gefunden:** Nachtarbeitsgrenzen 6/20/22 Uhr und elf Stunden; Ausnahmen § 6 Abs 2–5; § 7 (Normalzeit, 9/40 Stunden); Stillzeitschwellen 4,5/8 Stunden; Adoptionsgrenzen 18 Monate/7 Jahre; VKUG § 11 Abs 2–4 (48/36/24, Verschiebung, Verlängerung), Abs 6 samt Dreimonatsgrenze, Abs 7; 8-Wochen-Beispiele mit Wochenende; MSchLG § 15a Abs 1 und 3, § 15b Schuleintritt, § 15d Liste, Ende und Schutz, § 15f Abs 2, 5, 7, 9, 10, §§ 15g Abs 1, 3, 15h; VKUG § 12 Abs 1, § 13 Abs 1. Rechtsprechungsangaben nicht nachgeprüft.

## Erledigung

Alle Funde am Wortlaut nachgeprüft und bearbeitet. 1: `teilschutzEnde` je Teil, neu `schutzZwischenTeilen`. 2: neu
`aufschubNachGemeinsamemMonat`. 3, 4, 6, 9, 10, 11: Annahmen und Lesarten in Köpfen, Docstrings und Fragen genannt. 5: Antwort „offen“.
7, 8: Köpfe berichtigt. 12: Prüfblatt berichtigt. 13: Frage umformuliert.
