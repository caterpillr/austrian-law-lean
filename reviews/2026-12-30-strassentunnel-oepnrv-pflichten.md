# Review: StraßentunnelSG §§ 3, 4, 6, 7a, 9, 10 und ÖPNRV-G §§ 26, 30b (30. Dezember 2026)

Semantische Prüfung, erst blind nach dem Gesetzestext (lokale RIS-Kopien), dann gegen den Code. Geprüft: `StrassentunnelSG/{Video,Manager,Aenderungen}.lean`,
`OePNRV/Bundesmittel.lean`, `Fragen/StrassentunnelPflichten.lean`. Funde 1, 2 und 6 sind mit `#eval` bestätigt. Keine Rechtsauskunft.

## Eigene Antworten (blind)

Bilder nach vier Tagen: nein. Unfallbilder vier Jahre: nein. Lesbares Kennzeichen an Medien: nein. Brand, Bericht am 1. 7.: Meldebericht zu spät, Untersuchungsbericht je nach
Erhalt rechtzeitig. Großübung alle fünf Jahre: nein, außer für den einzelnen Tunnel einer Gruppe nach § 6 Abs 1 Schlussteil. Wesentlicher Umbau: Anzeige genügt nicht.
Anzeige 4. 3., Beginn 30. 4.: ja. Land ohne Eigenbeitrag: möglich, wenn die betroffene Gemeinde zahlt. Länderbericht 2026: 30. 6. 2027.
Grenztage: 72 h darf, 73 h nicht; 3. Jahrestag noch; ab 4. 3. erst ab 30. 4., ab 7. 3. (Ende Samstag) bis 4. 5. offen; Monat ab 31. 1.: 28. 2., bis 2. 3. offen;
ab 15. 4.: 15. 5.; sechs Jahre ab 1. 9. 2022: 1. 9. 2028; vier Jahre ab 6. 6. 2023: Sonntag, bis 7. 6. offen; Jahresübung nach 10. 3. 2025: 10. 3. 2026, offen bis Jahresende;
Kampagne nach 2. 5. 2022: 2. 5. 2027, offen bis Jahresende; § 9 Abs 5: 30. 4. 2019 bzw. 2029; § 3 Abs 8: 2006/07, dann Zweijahresblöcke. Die Grenztage stimmen mit dem Code.

## Klasse 1: falsches Ergebnis

1. **`Aenderungen.weg`: die Ausnahme von der Anzeigepflicht hebt die Genehmigungspflicht auf.** § 7a Abs 6 und § 10 Abs 5 sagen nur „Nicht der Anzeigepflicht unterliegen“. `ausgenommen v = .ja`
   wird aber vor `erheblich` ausgewertet: `weg t .inBetrieb ⟨.ja,.ja,.ja,.nein,true,.ja,false⟩ = .keinVerfahren`, obwohl § 10 Abs 1 die Verfahren nach §§ 7 und 8 verlangt. Ebenso vor Inbetriebnahme (§ 7a Abs 1).
   Vorschlag: die Ausnahme nur auf den Ausgang `.anzeige` anwenden, sonst `.genehmigung` bzw. offen.
2. **`Aenderungen.vornahmeErlaubt` liest das Datum der Untersagung nicht** (`a.untersagt.isSome`). Anzeige 4. 3., Untersagung mitgeteilt 15. 6.: für den 30. 4. kommt `some .nein`, obwohl an diesem Tag nichts untersagt war
   und die Untersagung nach den acht Wochen kam (§ 10 Abs 3: „binnen acht Wochen“). Das Feld „Tag, an dem die Untersagung mitgeteilt wurde“ ist ein Scheinparameter; `untersagt_nie` behauptet das sichere Nein „auch nach den acht Wochen“.
   Dasselbe gilt für das undatierte `verfahrenEingeleitet`. Vorschlag: nur bis `tag` mitgeteilte Akte zählen, verspätete als `offen`.
3. **`frage_ohne_eigenmittel` antwortet „Nein“ auf „wenn es selbst nichts beisteuert“.** § 26 Abs 3: Betrag „durch das betreffende Bundesland bzw. durch die betroffene Gemeinde“. Zahlt die Gemeinde, gibt es Bundesmittel.
   Der Satz setzt stillschweigend auch den Gemeindeanteil auf 0. Frage auf „weder Land noch Gemeinde“ ändern.

## Klasse 2: Widerspruch zum Text

4. **Geltungsbereich fehlt.** Kein neues Modul hat § 1 (mehr als 500 m, Bundesstraße A oder S) als Eingabe, Annahme oder unter „Nicht modelliert“; die Fragen sagen „Autobahntunnel“ und antworten auch für 300 m.
   Ebenso § 4 Abs 5: gilt nur in Tunneln, „die von einer Überwachungszentrale überwacht werden“; in `Video.lean` nirgends genannt.
5. **`frage_grossuebung` übergeht den Schlussteil von § 6 Abs 1.** Bei vergleichbaren, nahe liegenden Tunneln genügt die Großübung in einem davon; der einzelne Tunnel kann länger ohne sein. `grossuebungImGebiet` kennt das,
   Antwort und Docstring von `grossuebungsabstand` nicht.
6. **§ 10, gemischter Fall wird sicher zur Anzeige.** Abs 1 regelt wesentlich und erheblich beeinflussend, Abs 2 „unwesentlich … nicht erheblich beeinflussen“. Wesentlich, aber ohne erheblichen Einfluss (oder umgekehrt) nennt keiner:
   `weg t .inBetrieb ⟨.ja,.nein,…⟩ = .anzeige`. Vorschlag: offen oder als Lesart mit Gegenlesart ausweisen.

## Klasse 3: überzogen oder unvollständig

7. `frage_meldebericht`: „den Bericht darüber“ ist mehrdeutig. Ein Brand löst auch den Untersuchungsbericht aus (§ 4 Abs 8), der am 1. 7. rechtzeitig sein kann. Frage auf „Meldebericht“ stellen.
8. `medienuebermittlung`: „kurze Bildfolgen“ und der Zweck (Information der Öffentlichkeit) sind weder Eingabe noch ausgewiesen; eine stundenlange anonyme Aufzeichnung bekommt `.ja`.
   `loeschstand`: die Zwecke der längeren Aufbewahrung (rechtserhebliche Tatsachen für Behörde und Manager, Funktionsanalyse) nennt weder Docstring noch Kopf; `erforderlich` meint in `erkennbarkeitZulaessig` einen anderen Zweck (Z 2).
9. `@key p10/abs2` deckt den ganzen Absatz, die vorherige Dokumentation an den Sicherheitsbeauftragten und dessen Stellungnahme (Z 1, 2) kommen aber weder in `weg` noch in `vornahmeErlaubt` oder „Nicht modelliert“ vor.
10. `bundesbeitrag_eigenmittel` („keinen Cent aus § 26 Abs 3“): ob Satz 2 („bundesweit … jedenfalls“ 5 813 826 Euro) an die Eigenmittel gebunden ist, ist eine Lesart und steht nicht unter „Lesarten“.

## Klasse 4: Prosa

11. **Mutmaßlicher Gesetzesfehler nicht festgehalten:** § 8 Abs 1 nennt die „Wiedereröffnung (§ 10 Abs. 2)“; seit der Umstellung von § 10 stehen die Verfahren nach §§ 7 und 8 in Abs 1, Abs 2 ist die Anzeige (vgl. `NOR40077261`).
    Kandidat für AGENTS.md 8a (Übergangsrecht und Fassungen von § 8 vorher prüfen).
12. Befund `nahverkehrsanteil_zehntel` nennt ein Zahlenbeispiel als Allsatz; gemeint ist `nahverkehr_hoechstens_zehntel`.
13. `stellen.py`: § 10 Abs 5 Satz 2 ohne Zuordnung (Warnung). Die Köpfe von `Geltung` und `Strafen` erzählen die frühere Falschangabe zur Rechtsprechung; das gehört in `CORRECTIONS.md`.

## Prüfblatt

§§ 5, 8, 11/12 („ohne Rechenwert/ohne Frist/kein Einfluss“) neu gelesen: richtig, außer Fund 11 zu § 8. Rechtsprechung wiederholt an den gespeicherten S-Seiten: StSG VwGH 6, LVwG 1, VfGH 0, § 4-Normsuche 0; kein
gelesenes Dokument nennt §§ 3 bis 10 StSG mit Paragraphenzahl. ÖPNRV-G 9/6/43, in den zehn VwGH-Texten weder § 26 noch § 30b des ÖPNRV-G. Stimmt.

## Erledigung

| Fund | Was geschah |
| --- | --- |
| 1 | `Aenderungen.weg`: Die Ausnahmen (§ 7a Abs 6, § 10 Abs 5) wirken nur noch, wo sonst eine Anzeige nötig wäre; Satz `instandhaltung_erheblich_genehmigung`. |
| 2 | Untersagung und Einleitung des Verfahrens haben ein Datum (`reaktion`): innerhalb der acht Wochen `nein`, verspätet vorher `ja`, ab dann `offen`; Sätze `untersagt_rechtzeitig_nie`, `untersagt_verspaetet`. |
| 3 | Frage nennt Land und Gemeinde. |
| 4 | Geltungsbereich (§ 1) und Überwachungszentrale stehen als Annahme in den Köpfen und in den Fragen. |
| 5 | Frage nennt, dass kein vergleichbarer Tunnel in der Nähe liegt. |
| 6 | Gemischter Fall in Betrieb ist `offen` (`betrieb_gemischt_offen`). |
| 7 | Frage nennt den Meldebericht. |
| 8 | Zwecke und „kurze Bildfolgen“ unter „Nicht modelliert“. |
| 9 | § 10 Abs 2 Z 1 und 2 unter „Nicht modelliert“. |
| 10 | Befund auf Satz 1 beschränkt; Lesart zu Satz 2 im Kopf. |
| 11 | Verweis in § 8 Abs 1 im Kopf vermerkt, als möglicher Gesetzesfehler im PR-Text genannt. |
| 12 | Befund nennt den allgemeinen Satz. |
| 13 | § 10 Abs 5 Satz 2 zugeordnet; der Satz über die frühere Angabe ist aus den Köpfen entfernt (reine Berichtigung einer Suchangabe, kein Eintrag in `CORRECTIONS.md`). |
