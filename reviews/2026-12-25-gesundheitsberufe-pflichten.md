# Review Gesundheitsberufe: Berufspflichten (HebG, MTD-Gesetz 2024, PThG 2024)

Inoffiziell, keine Rechtsauskunft. Bericht eines KI-Agenten der Maintainer.

**Urteil: nach Fix.** 3 Befunde Klasse 1, 5 Klasse 2, 7 Klasse 3, 6 Klasse 4. Geprüft wurde durch Lesen des RIS-Texts (Stand 25. 12. 2026), zuerst ohne Blick auf das Modell, dann durch Vergleich und Nachrechnen von Hand. Es wurde nichts gebaut und nichts mutiert.

Kurzformen: ‚H‘ `HebG/Pflichten.lean`, ‚M‘ `MTDG/Pflichten.lean`, ‚P‘ `PsychThG/Pflichten.lean`, ‚F‘ `Fragen/GesundheitsberufePflichten.lean` (alle unter `AustrianLawLean/`).

## Befunde

### Klasse 1: falsches Ergebnis

1. **MTD § 40 Abs 1, M `versicherungspflichtig`, Satz `angestellt_keine_versicherung`.** Die Versicherung ist vor Aufnahme der freiberuflichen Ausübung abzuschließen und „während der Dauer ihrer Berufsberechtigung aufrechtzuerhalten“. Wer freiberuflich tätig war und jetzt nur noch angestellt ist, muss sie also weiter halten. Das Modell liest nur, ob jemand jetzt freiberuflich ist, und antwortet `some false`. Der Doc-Kommentar ‚Angestellte trifft § 40 nicht‘ ist in dieser Allgemeinheit falsch. Richtig: eigene Eingabe ‚hat die freiberufliche Ausübung aufgenommen und ist weiter berufsberechtigt‘; `altbestand` und Stichtag daran anpassen.
2. **PThG § 24 Abs 2 Satz 2, P `versicherungspflichtig` und `zuEntziehen`.** Wird mit dem Antrag die Nichtausübung gemeldet, ‚kann bis zur Meldung des Zeitpunktes der Aufnahme der Berufsausübung‘ auf den Abschluss der Versicherung verzichtet werden. Für eine solche Person liefert das Modell `some true` und, mit `versicherung = .nein`, `zuEntziehen = .ja` (`ohne_versicherung_entzogen`: ‚Ohne Versicherung hilft keine Maßnahme‘). Richtig: den Verzicht als Eingabe führen, mindestens den Satz und die Ergebnisse auf den Fall ohne Verzicht einschränken.
3. **PThG § 41 Abs 2, P `fortbildungErfuellt`/`anrechenbar`.** Der Text verlangt den Besuch von Veranstaltungen ‚sowie‘ die Inanspruchnahme von Supervision oder Intervision. Das Modell addiert nur: sechs Punkte allein aus Veranstaltungen (oder allein aus Supervision, ohne Veranstaltung) ergeben `some true`. Eine Lesart ‚sechs Punkte insgesamt, gleich woraus‘ ist nirgends genannt. Richtig: beide Arten verlangen oder den Fall als offene Lesart führen.

### Klasse 2: Aussage weiter als bewiesen, Lesart nicht gekennzeichnet

4. **PThG § 54 Abs 11, P `wiedereintragungMoeglich`.** Nach Ablauf der fünf Jahre steht `some true` (‚möglich‘). Satz 2 verlangt zusätzlich den Nachweis der Maßnahmen nach Abs 6 Z 3, 5, 7 und 10 und der wiederhergestellten Vertrauenswürdigkeit. Das ist weder Eingabe noch unter ‚Nicht modelliert‘ genannt, obwohl `p54/abs11` als ganzer zugeordnet ist. Richtig: Funktion als Sperrfrist benennen (‚Frist abgelaufen‘) oder den Nachweis als `Wertung` verlangen.
5. **PThG § 41 Abs 4, P Feld `ethikRechtDidaktik`.** Die Punkte sind ‚im Rahmen der Fortbildungspflicht‘ zu absolvieren, gehen aber nicht in `anrechenbar` ein. Entweder sind sie Teil von `veranstaltungen` (dann fehlt der Hinweis, und mehr Ethik als Veranstaltungen ist möglich) oder ein eigener Posten; dann ergeben bei Lehrenden 30 Veranstaltungen, 20 Supervision und 10 Ethik (Einheiten des Modells, 60 sind gefordert) `some false` trotz erreichter Summe. Richtig: das Verhältnis im Doc-Kommentar festlegen und den unmöglichen Fall abfangen.
6. **HebG § 8, H `untersagung_hoechstens_zwoelf_wochen`.** Name und Doc-Kommentar sagen ‚Länger als zwölf Wochen ist die Untersagung nach Abs 2 nie‘, bewiesen sind zwei Beispiele mit einem festen Beginn. Der Satz steht in der Modultabelle. Richtig: allgemein beweisen oder als Beispiel benennen.
7. **HebG, H `anzeigeUnterschiebung`/`unterschiebung_ohne_ausnahme`.** Die Funktion ist die Identität, der Satz `rfl`; er steht als Befund und Schlüsselsatz in Kopf und Modultabelle (AGENTS.md: weder das eine noch das andere). Richtig: aus der Modultabelle nehmen und als ausgewiesen kennzeichnen, oder die Funktion mit den Ausnahmegründen als Eingaben führen und deren Wirkungslosigkeit beweisen.
8. **Köpfe zum Geltungsbeginn.** H sagt ‚Die Funktionen rechnen nur die gelesene Fassung und geben für frühere Tage `none`‘; `zuStreichen` hat keine Datumsschranke, und Funktionen ohne Datum geben nie `none`. P sagt ‚Die Funktionen mit Datum geben für frühere Tage `none`‘; `unterbrechungMeldepflichtig` rechnet für jeden Tag und gibt `Bool`. Richtig: Schranke ergänzen oder den Satz auf die betroffenen Funktionen einschränken.

### Klasse 3: Lücke

9. **PThG § 41 Abs 5 Satz 2.** ‚Die Fortbildungspflicht besteht bei Berechtigung zur selbständigen Berufsausübung‘ ist eine Voraussetzung; die Begründung der Nichtmodellierung nennt nur den Nachweis auf Aufforderung. Wer nicht berechtigt ist, bekommt `some false`. § 17 Abs 3 (Fachausbildung: §§ 40 bis 50 sinngemäß) ist dabei mitzubedenken.
10. **PThG § 41 Abs 2 und 3, ‚regelmäßig‘.** Weder Eingabe noch Annahme.
11. **HebG § 22a.** `untersagungHoechstens` trägt keinen `@key`; `tools/stellen.py` meldet Abs 2 Z 1, Z 2 und den Schlussteil als nicht zugeordnet. `untersagungAbs2` fasst Z 1 und Z 2 in eine Wertung; die Dauer nach Abs 1 (bis zum rechtskräftigen Abschluss) ist nicht modelliert.
12. **Weitere nicht zugeordnete Sätze** (`tools/stellen.py`, Warnungen): HebG § 9 Abs 2 Satz 2 (Einsicht; weder `@key` noch `@nicht-modelliert`) und MTD § 34 Abs 3 Satz 3 (Aufbewahrung bei Nachfolge).
13. **MTD § 27 Abs 2.** Die Regel zur Vertrauenswürdigkeit bei Freiheitsstrafen ist eine Rechenregel; sie steht nur pauschal unter §§ 27 bis 30 als nicht modelliert.
14. **PThG § 59 Abs 2, mutmaßlicher Fehler im Gesetzestext.** Er verweist auf § 37 Abs 1; die Grenze von zwei Berufssitzen steht in § 37 Abs 2. Weder im Modul noch auf der Seite ‚Fehler‘ vermerkt (AGENTS.md 8a; vorher Fassungsgeschichte prüfen).
15. **Prüfblatt, ‚ohne Wirkung‘.** PThG § 24 Abs 2 wirkt auf das Ergebnis zur Versicherung (Befund 2); PThG § 17 Abs 3 wendet §§ 40 bis 50 auf die Fachausbildung an; HebG § 21 Abs 8 (ebenso MTD § 50 Abs 8) unterwirft Dienstleister den Berufspflichten. Die beiden letzten betreffen nur den Anwendungsbereich; er sollte genannt werden.

### Klasse 4: Prosa und Randfälle

16. H `ohneAnordnung`: Der Doc-Kommentar nennt ‚§ 26 ärztliche Anordnung‘; § 26 HebG ist aufgehoben.
17. M `versicherungspflichtig`: Der Doc-Kommentar nennt einen Parameter `taetig`, den es nicht gibt.
18. P `zuEntziehen`: Der Satz ‚Z 5 ist hier die Versicherung, als letztes Feld `imRegister` steht‘ ist ein unverständlicher Rest; das `abbrev Voraussetzungen` wird nicht benutzt.
19. H `zuStreichen` und P `unterbrechungMeldepflichtig`: Ob `bis` der letzte Tag oder der erste Tag danach ist, steht nicht da; davon hängt der Grenzfall von genau drei Jahren bzw. drei Monaten ab. Die Drei-Jahres-Frist fehlt in den Annahmen von H.
20. P `einsicht`: Vertretung ‚nein‘ zusammen mit ‚Obsorge bei fähiger Minderjähriger‘ ergibt `ja` ohne Einwilligung; die unmögliche Eingabe wird nicht abgefangen.
21. P Befund zum Vertrauensverhältnis: ‚besteht … nach HebG und MTD-Gesetz eine Pflicht‘ gilt nur, wenn keine andere Ausnahme greift; das gehört dazu.

## Bestätigt

* PThG § 45 Abs 6 Z 2 hat keinen Vorbehalt der unmittelbaren Gefahr (anders HebG § 6a Abs 3 Z 2 und MTD § 37 Abs 2 Z 2); Z 1 verlangt keine Volljährigkeit.
* HebG § 22a Abs 2 (sechs Wochen, Verlängerung um sechs; die Deckelung durch das Verfahrensende als Lesart gekennzeichnet).
* Nachgerechnete Grenztage der Fristen (HebG §§ 8, 22a, 37; MTD §§ 34, 59; PThG §§ 47, 54) stimmen; ‚kann‘ wird nicht zur Pflicht gemacht.
* Alle zwölf Antworten in F stimmen mit den unabhängig aus dem Text gewonnenen Antworten überein.

## Rechtsprechung (Stichproben)

Wiederholt am 25. 12. 2026: VwGH zu ‚PThG 2024 §45‘ und ‚HebG §6a‘ je 0 Treffer; ‚PsychotherapieG §14‘ 2 Treffer zum alten Recht (2013/11/0210, 2006/11/0170), ‚§16b‘ 0; Suchworte ‚Anzeigepflicht UND Vertrauensverhältnis‘ und ‚Hebamme UND Untersagung‘ 0. Justiz (Entscheidungstexte) ‚Psychotherapeut UND Anzeigepflicht‘: 2 Treffer zur versicherungsrechtlichen Anzeigepflicht, ohne Bezug. Das Ergebnis des Prüfblatts wird dadurch nicht in Frage gestellt.

## Erledigung

| Nr. | Was gemacht wurde |
|---|---|
| 1 | `versicherungspflichtig` (MTD) hängt an aufgenommener freiberuflicher Ausübung und aufrechter Berufsberechtigung, nicht an der heutigen Tätigkeit. |
| 2 | § 24 Abs 2 Satz 2 PThG eingebaut: `versicherungspflichtig` und `zuEntziehen` geben beim Verzicht `offen`. |
| 3 | `fortbildungErfuellt` gibt `offen`, wenn die 6 ECTS nur aus einer der beiden Arten stammen. |
| 4 | `wiedereintragungMoeglich` verlangt nach Fristablauf die Nachweise (Wertung). |
| 5 | Mehr Ethik-Fortbildung als Veranstaltungen überhaupt ergibt `none`. |
| 6 | `untersagung_hoechstens_zwoelf_wochen` ist jetzt für alle Eingaben bewiesen. |
| 7 | `anzeigeUnterschiebung` liest die Lage; der Satz zur Unerheblichkeit ist als ausgewiesen gekennzeichnet und kein Schlüsselsatz mehr. |
| 8 | Kopf nennt die Funktionen mit Datumsgrenze; `unterbrechungMeldepflichtig` prüft den Geltungsbeginn. |
| 9 | Berechtigung ist Eingabe der Fortbildungspflicht (§ 41 Abs 5 Satz 2); ohne sie `none`. |
| 10 | Die Regelmäßigkeit steht als nicht modelliert im Kopf. |
| 11 | `@key` ergänzt; Dauer nach Abs 1 und Zusammenfassung der Z 1 und 2 im Kopf. |
| 12 | Beide Sätze als nicht modelliert mit Grund eingetragen. |
| 13 | § 27 Abs 2 MTD im Kopf genannt. |
| 14 | Mutmaßlicher Verweisfehler in § 59 Abs 2 PThG im Kopf vermerkt, nicht weiter geprüft; kein Issue und keine Fehlerseite. |
| 15 | § 24 Abs 2 eingebaut; § 24 im Übrigen als nicht modelliert eingetragen. |
| 16, 17, 18 | Prosa und unbenutzte Abkürzung bereinigt. |
| 19 | Bedeutung von `bis` beim zeitweiligen Verzicht in den Annahmen. |
| 20 | Kommentar an `einsicht`: die Obsorge-Angabe wirkt nur, wenn die Vertretung Einsicht verlangt. |
| 21 | Befund mit dem Zusatz, dass keine andere Ausnahme greift. |
| Gate | Regel zum Zeitbezug: Die Regeln ohne Datum haben Funktionen mit Stichtag (Endung `Am`), die vor dem Beginn der gelesenen Fassung `none` liefern; die Fragen nutzen sie. |
