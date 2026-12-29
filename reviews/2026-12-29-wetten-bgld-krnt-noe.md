# Review: Wettunternehmer Burgenland, NÖ, Kärnten

Geprüft gegen die RIS-Texte im Zwischenspeicher (Fassung 29. 12. 2026), Gegenprobe vor dem Lesen des Modells. Kein Gate gelaufen.
Pfade relativ zu `AustrianLawLean/`. Klassen: 1 falsches Ergebnis, 2 falsche Aussage in Prosa oder Name, 3 Lücke oder fehlende Lesart, 4 Wortlaut.

## Funde

### Klasse 1

1. **BgldWettGebG/Gebuehren.lean:93 (`gewinstGebuehr`), Befund Zeile 47, `verteilungsregel_verletzt`.** Anlage 1 Anm. 3: „Die Gewinstgebühr ist in der Weise zu berechnen, dass … niemals weniger erübrigen darf“. Das ist eine Rechenvorschrift: Sie deckelt die Gebühr der höheren Stufe. Das Modell gibt bei 1 001 h Gewinn und 1 000 h Einsatz 110 h; zulässig sind höchstens 2 001 − 1 950 = 51 h. „Mit dem Tarif selbst nicht erfüllbar“ und „sagt nicht, wie das auszugleichen ist“ stimmen nicht: nur der nackte Tabellensatz verstößt. Offen ist allein das Zusammenspiel mit Anm. 2 (50 h erfüllt beide; ein Aufrunden von 51 auf 60 bräche Anm. 3). Gleiches gilt an allen fünf Stufengrenzen. Vorschlag: Deckel umsetzen oder im Deckelbereich `none`/offen; Befund, Satzdocstring und ABGLEICH umschreiben.
2. **Fragen/WettenLaender.lean:65.** „**Ja** … Eine Pflichtverletzung … nach § 9c Abs 1 bis 3 kostet höchstens 22 000 Euro“. § 12e Abs 2: bei „schwerwiegende[n], wiederholte[n] oder systematische[n] Verstöße[n]“ bis 1 000 000 Euro oder das Zweifache des Nutzens. Die Antwort braucht die Annahme „nicht schwer, nicht wiederholt, nicht systematisch“, sonst ist sie falsch.

### Klasse 2

3. **Fragen/WettenLaender.lean:31.** Beginnt mit „**Offen**“, antwortet aber „Ja, nach beiden Lesarten“. Richtig: Ja, mit den Annahmen (schwer usw., Gewinn nicht bezifferbar, Tat ab der Fassung).
4. **Fragen/WettenLaender.lean:24.** „**Offen**“ bei einer im Modell bestimmten Zahl (50 h); die offene Euro-Umrechnung ist nicht gefragt. Die Annahmen fehlen (Aufrundung nach Anm. 2, Anm. 3 nicht umgesetzt).
5. **KrntTBWG/Bewilligung.lean:48.** „In den fünf neuesten Entscheidungen … kommt § 5 nicht vor“. Falsch: Die Entscheidung KLVwG-688-689/9/2023 im Zwischenspeicher nennt „eine Bestätigung der Kreditwürdigkeit gemäß § 5“ und § 5 Abs 1 lit a (in wiedergegebenem Gesetzestext). Richtig wäre: § 5 wird nicht ausgelegt.
6. **BgldWettGebG/Gebuehren.lean:59.** „§ 4 … ohne Abzüge (§ 5 Abs 2 Standgeld, erwiesene Wettgewinne)“. Diese Abzüge gehören zur Pauschalgebühr des § 5, nicht zur Gewinstgebühr des § 4.
7. **Vorschlag für die Übersichtsseite (Kärnten).** „Vorübergehende Tätigkeit als Wettunternehmer ohne Bewilligung: höchstens zwei Wochen oder … drei Veranstaltungen“. § 1 Abs 3 beschränkt das auf § 2 Abs 1 lit a und auf Inhaber einer Bewilligung (lit b oder anderes Land) bzw. gleichgestellte EWR-Personen; Abs 4 verlangt eine Anzeige eine Woche vorher. So liest es sich als Freibrief für jeden. Die Zeile gehört vor dem Einsetzen ergänzt.
8. **Vorschlag für die Übersichtsseite (Burgenland).** „Ordnungsstrafe für Verstöße gegen die Wettregeln bis 2 180 Euro“ ohne § 11 Abs 2 (schwere Verstöße gegen §§ 2a bis 2h bis 1 000 000 Euro bzw. zweifacher Gewinn). „Bgld. Wettgebührengesetz“ ist kein belegter Titel.

### Klasse 3

9. **NOeWettG/Strafen.lean:20-26, 41, 67.** Nur Lesart A steht im Code (`schwerGeldstrafe`, `…Am`); § 28 Abs 3 gegen Abs 2 ist offen. Zudem fehlt die Lesart „20 000 bleibt als Mindest-Höchstmaß“ (`max 20000 (2·g)`): Nach A wäre ein schwerer Verstoß mit 100 Euro Gewinn nur bis 200 Euro strafbar, ein leichter bis 20 000. Damit stimmt „unterscheiden sich erst ab 10 000 Euro“ nur für die zwei genannten Lesarten.
10. **BgldWettGebG/Strafen.lean:78** und **KrntTBWG/Strafen.lean:85.** Die datierte Funktion liefert jeweils nur eine Lesart (A bzw. M) und entscheidet damit für Aufrufer die offene Frage. Ergebnis mit beiden Enden oder Lesart als Eingabe.
11. **KrntTBWG/Bewilligung.lean:104-112.** § 5 Abs 1a hat zwei verschiedene Zahlen: „über mehr als sechs Bewilligungen verfügt und/oder … mehr als sechs Bewilligungen gemäß § 2 Abs. 1 lit. b beantragt“. `sammelgrenze`/`gesamtRahmen` haben nur eine `anzahl`. Fall 1 bewilligter + 1 beantragter fester Standort bei 7 Bewilligungen insgesamt: Deckel gilt. Fall 4 gehaltene + 3 beantragte: keine Bedingung erfüllt, wer die Summe 7 eingibt, bekommt trotzdem den Deckel. Zwei Eingaben nehmen.
12. **BgldWettGebG/Gebuehren.lean:102, 106, 111.** §§ 3 und 5 sagen nichts zur Rundung (Anm. 2 gilt nur für die Gewinstgebühr). `aufrunden` entscheidet hier still; bei `totalisatorGebuehr` und `pauschalGebuehr` nennt der Docstring das nicht.
13. **BgldWettGebG/Strafen.lean:74-81.** Die Höchstbeträge werden ab 3. 8. 2019 angesetzt, zitiert ist aber der Wortlaut der Fassung ab 26. 5. 2020; der Wortlaut LBG40021183 ist nicht geprüft. Entweder ab 26. 5. 2020 (wie bei Abs 1) oder als Annahme nennen. Auch die Wiederholungsstrafe (§ 11 Abs 1 Satz 2) fehlt, ohne unter „Nicht modelliert“ zu stehen.
14. **NOeWettG/Wettterminalabgabe.lean:88.** Die Cent-Abschneidung ist laut Kopf offen, im Code aber entschieden. Unmögliche Eingaben (`tage > monatsTage`, `monatsTage = 0`) liefern still den vollen Betrag.
15. **NOeWettG/Wettterminalabgabe.lean:98.** `abrechnungsFrist` rechnet von Hand und liefert einen Tag, obwohl die Verschiebung offen genannt wird (AGENTS: Kalender-Bausteine, `Ende` zwischen zwei Tagen). Ob eine abgabenrechtliche Regel (BAO) verschiebt, ist aus den lokalen Texten nicht prüfbar.
16. **KrntTBWG/Bewilligung.lean:32-35 und Fragen:61.** Ob „im Kalenderjahr“ auch die zwei Wochen begrenzt, ist eine zweite Lesart, die fehlt. Die Frage nennt weder „14 Kalendertage“ noch die Disjunktion als Annahme, auch nicht lit a und die Anzeige.

### Klasse 4

17. **NOeWettG/Wettterminalabgabe.lean:15** „§ 22 Abs 2 letzter Satz“: Der zitierte Satz ist nicht der letzte. **Zeile 56** „§ 23 Abs 3 Satz 2“: Abs 3 hat einen Satz. **Docstring `abgabeAb`:** „Der Abgabe gilt“.
18. **NOeWettG/Wettterminalabgabe.lean, `anmerkungsBetrag`:** Der Wert für 2021 (175) ist Gesetzestext (§ 22 Abs 1), keine Anmerkung. **Zeile 48:** „ergibt 2026 und 2027 verschiedene Beträge“ beruht nur auf den RIS-Anmerkungen; das dort dazusagen (sonst sind 226 und 233 richtig als Anmerkung gekennzeichnet).
19. **NOeWettG/Strafen.lean:43:** „Keine Aussage über eine Strafe … dann gilt der Betrag des Abs 2“ widerspricht sich.
20. **BgldWettGebG/Strafen.lean:99:** „für eine leichte Übertretung“: § 11 Abs 1 gilt für „Jede Übertretung“.
21. **BgldWettGebG/Gebuehren.lean, Geltungsbeginn:** „(Änderung von 5 auf 6 Prozent …)“ liest sich, als stamme die Erhöhung aus der Fassung 1920; der Text belegt nur die Erhöhung gegenüber dem Gesetz von 1890.
22. **KrntTBWG/Strafen.lean:30:** „Vorher galten Pflichten nach dem Gesetz in anderer Fassung“ ist nicht geprüft.
23. **Arbeitsnotiz:** „LGBl. 20001287“ ist die Gesetzesnummer.

## Nachgeprüft ohne Befund

Tarifstufen und Grenzen der Anlage 1, 20-h-Grenze, Sätze 6/5/20 Prozent und 10 h; § 23 Abs 2 NÖ (15/30, 14/28, 15/29, 16/31); § 30 Abs 2; Höchstbeträge 2 180, 20 000, 1 000 000, 7 260, 22 000; „wenigstens/übersteigen“ als zwei Lesarten; Sammelbetrag 500 000; § 12e Abs 2 M/N im Kopf.
Daten: NÖ §§ 22/23 ab 1. 1. 2021 und Kärnten/Burgenland-Daten stimmen mit dem Verzeichnis der Fassungen. Die Daten außer § 30 Abs 2 NÖ stehen nicht im Normtext selbst, sondern sind RIS-Fassungsdaten (so gekennzeichnet; NÖ § 28 ab 1. 8. 2020 ebenso).

## Gegenprobe

**Burgenland, Anlage 1** (Einsatz 1 000 h): Gewinn 20 → 0; 21 → Tarif 1,05, aufgerundet 10. Quote genau 2 (G 1 000) → 5 %; G 1 001 → 10 %; G 2 000 → 10 %, 2 001 → 15 %; 5 000/5 001 → 15/20 %; 10 000/10 001 → 20/30 %; 20 000/20 001 → 30/40 %.
Anm. 3, Rest (Einsatz + Gewinn − Gebühr) an jeder Grenze, ohne → mit Aufrundung auf 10 h:

| Grenze | Rest an der Grenze | 1 h darüber, ungerundet | 1 h darüber, gerundet |
|---|---|---|---|
| 2fach | 1 950 | 1 900,9 | 1 891 |
| 3fach | 2 800 | 2 700,85 | 2 691 |
| 6fach | 5 250 | 5 000,8 | 4 991 |
| 11fach | 9 000 | 8 000,7 | 7 991 |
| 21fach | 15 000 | 13 000,6 | 12 991 |

Der Tabellensatz verstößt also mit und ohne Rundung.
**§ 5:** 20 % des Gesamtgewinns; Verlust nicht geregelt. **§ 11 Abs 2:** ohne bezifferbaren Gewinn 1 000 000; mit 100 Euro 200 oder 1 000 000 (offen).
**NÖ:** 30 Tage: 15 voll, 14 anteilig; 31: 16 voll, 15 anteilig; 28: 14 voll; 29: 15 voll. Abrechnung Jänner → 15. März; Dezember 2026 → 15. Februar 2027. Abgabe 31. 12. 2020 nein, 1. 1. 2021 ja. § 28 Abs 2 bis 20 000; Abs 3 nur Z 15 bis 18.
**Kärnten:** 72 600 genau: offen; 72 601 reicht; 72 599 reicht nicht; 7 260/7 261 ebenso. Sechs Bewilligungen: kein Deckel (435 600); sieben: 500 000 (statt 508 200). Vorübergehend: 14 Tage ja; 15 Tage mit 3 Veranstaltungen ja; 15 Tage mit 4 nein. § 12 Abs 3 bis 7 260 ohne Ersatzfreiheitsstrafe; § 12e Abs 1 bis 22 000; Abs 2 offen.

## Erledigung

| Fund | Erledigung |
|---|---|
| 1 Anm. 3 (Klasse 1) | Behoben: der Tarif allein verletzt Anm. 3; die Deckel-Lesart (höchstens 51 Heller) steht im Befund als offen, nicht umgesetzt. |
| 2 Frage Strafe 22 000 (Klasse 1) | Behoben: Frage nennt die Annahme „nicht schwer“ und verweist auf die schwere Lesart. |
| 3 „Offen“ mit Ja (Klasse 2) | Behoben: Frage beginnt mit Ja und nennt die Annahme. |
| 4 „Offen“ ohne Annahmen (Klasse 2) | Behoben: Annahmen (Anm. 3, Aufrundung, keine Euro-Umrechnung) stehen in der Frage. |
| 5 „§ 5 kommt nicht vor“ (Klasse 2) | Behoben: Normlisten und Text getrennt beschrieben. |
| 6 Standgeld/Wettgewinne (Klasse 2) | Behoben: § 5 Abs 2 und Abs 4 genannt. |
| 7 Übersicht Kärnten (Klasse 2) | Behoben: Voraussetzungen und Anzeige genannt. |
| 8 Übersicht Burgenland (Klasse 2) | Behoben: Gesetzestitel nicht mehr erfunden, § 11 Abs 2 erwähnt. |
| 9 nur Lesart A (Klasse 3) | Behoben im Kopf: Lesart C genannt; Code zeigt A. |
| 10 datierte Funktion (Klasse 3) | Behoben im Kopf: die datierten Funktionen setzen Lesart A. |
| 11 zwei Zahlen § 5 Abs 1a (Klasse 3) | Behoben im Kopf: Bewilligungen und Standorte als zwei Größen benannt; nur eine im Modell. |
| 12 Rundung §§ 3, 5 (Klasse 3) | Behoben: Doc-Kommentare nennen die Lesart. |
| 13 Fassung 2019 § 11 Abs 2 (Klasse 3) | Behoben: Zitate aus der Fassung 2020, 2019 nicht geprüft. |
| 14 unmögliche Eingaben NÖ (Klasse 3) | Behoben im Kopf: Eingabe tage > monatsTage ist unmöglich, Funktion prüft nicht (offen). Keine Code-Prüfung ergänzt. |
| 15 Frist von Hand (Klasse 3) | Behoben im Kopf: die Funktion gibt den Tag des Wortlauts, kein Fristende; Verschiebung offen. |
| 16 Kalenderjahr bei zwei Wochen (Klasse 3) | Behoben: als offene Lesart im Befund und in der Frage genannt. |
| 17 falsche Satzbezüge (Klasse 4) | Behoben: „zweiter Satz“; „Die Abgabe“. |
| 18 2021 als Gesetzestext (Klasse 4) | Behoben im Doc: 2021 ist Gesetzestext, ab 2022 Anmerkungen. |
| 19 Satz über Lesart (Klasse 4) | Behoben. |
| 20 „leichte Übertretung“ (Klasse 4) | Nicht geändert: der Begriff steht nur im Kopf als Umschreibung des Abs 1; im Fragen-Text kein Gesetzeszitat. Später geändert. |
| 21 Fassung 1920 bei 6 Prozent (Klasse 4) | Nicht geändert: die RIS-Fassungsliste nennt 4. Mai 1920 für § 3; die Erhöhung steht im Wortlaut dieser Fassung. |
| 22 Satz über frühere Pflichten (Klasse 4) | Behoben. |
| 23 „LGBl.“ bei Gesetzesnummer (Klasse 4) | Behoben in der Arbeitsnotiz. |

Offen nach dieser Erledigung: Die Befunde zu Anlage 1 Anm. 3 und zu § 11 Abs 2 / § 12e Abs 2 bleiben offen, weil das Gesetz die Lesart nicht entscheidet.
