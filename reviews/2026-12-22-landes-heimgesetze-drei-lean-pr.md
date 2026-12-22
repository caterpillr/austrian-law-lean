# Review der Lean-Aussagen: Landes-Heimrecht (K-HG, THPG, WWPG)

Stand 22. Dezember 2026. Geprüft wurden nur Sätze, Ergebnistypen und die Prosa dazu, gegen die Gesetzestexte, ohne Build.
Alle in der Prosa genannten Satz- und Definitionsnamen existieren.

**Zählung:** Klasse 1: 0, Klasse 2: 1, Klasse 3: 8, Klasse 4: 6.

## Klasse 2

1. `KtnHG/Bewilligung.verlaengerungZulaessig`: „vor ihrem Ablauf“ ist als `antrag.toTag ≤ alt.toTag` von Hand und ohne Rahmen
   gerechnet. Endet die Frist an einem Samstag, liefert ein Antrag am Montag ein festes `nein`, obwohl er nach § 33 Abs 2 AVG noch
   vor dem Ablauf läge. Der Text regelt den Rahmen nicht (AGENTS 3.2, „Fristen nie von Hand rechnen“, „Rahmen ist Parameter“).
   Abhilfe: Ende über `Regel`, bei Abweichung `offen`, dazu ein Beispiel mit freiem Tag.

## Klasse 3

1. Bedingungen ohne Satz oder Beispiel, sie ließen sich streichen, ohne dass ein Beweis bricht:
   `WrWWPG.gilt` (§ 2 Abs 3 Z 2 und 3; `betreut`, `gepflegtBeiBedarf` nie `.nein`), `TirHPG.gilt` (nur Wohnmöglichkeiten,
   Teilhabe-, Heilvorkommen-, Jugendhilfegesetz), `kleinheim` (Angehörige, Wohnzwecke), `entzug` (`nichtSelbstGefuehrt`,
   `nichtWeiterBetrieben`; der Befund nennt „die fünf Gründe“). `trotz_untersagung_beispiele` hat keinen Fall
   `true .ja = .ja`, die Strafbarkeit wird nie erreicht.
2. Entfaltungen als Ergebnis geführt: `inbetriebnahme_vor_ablauf`, `inbetriebnahme_nach_ablauf_nicht_geregelt` (Modultabelle,
   Befund) und `fristbeginn_spaeter` (Befund). Die Befunde zu `thpg_strafrahmen_hoechstens` und `wwpg_strafrahmen_hoechstens`
   nennen Beträge und „keine Mindeststrafe“; bewiesen ist nur die Ordnung selbst gesetzter Konstanten.
3. Der Befund „Wortlautfrage zur Zahl der Verlängerungen“ nennt `ktn_auflagen_verlaengerung_grenze`. Der Satz sagt über mehrere
   Verlängerungen nichts.
4. Ein Beispiel steht als allgemeine Aussage: `betrieb_nach_ablauf_erlaubt` („Ist die Frist abgelaufen …“),
   `betrieb_vor_ablauf_nicht_geregelt`, `thpg_anzeige_monatsende` („am Monatsende … offen“), `kleinheim_offen`.
   Entweder mit Allquantor beweisen oder „zum Beispiel“ schreiben.
5. `inbetriebnahme_verfeinert`, `betrieb_verfeinert`: AGENTS 3.2 verlangt für neue Offen-Typen einen Satz `… : Monoton …`.
   Bewiesen ist nur der Schritt von `.offen f s` zu `.am d`.
6. `rechtzeitig_ja_vorwaerts` und `rechtzeitig_nein_vorwaerts`: Die Docstrings sagen „trägt in beiden Wegen“ bzw. „in keinem
   Weg“. Bewiesen ist nur die Vorwärtsrechnung, nicht `anzeige ≤ e.frueh` bzw. `e.spaet < anzeige`.
7. § 18 Abs 2a: Der Fristbeginn (Tag der Anzeige, Annahme 5) ist eine offene Lesart und fest verdrahtet. Ein Satz, der den
   Unterschied zu einer anderen Lesart zeigt, fehlt (AGENTS 3.2, „Offene Lesarten“).
8. `entzug` lit d: `voraussetzungenWeggefallen` ist frei. § 16 Abs 10 (`keinGrundAbs10`) gilt auch dort, ist aber nicht
   angeschlossen; drei Verstöße mit Eingabe `.nein` ergeben keine Entziehung.

## Klasse 4

1. „Vier Lesarten am Monatsende“ (`einstellung_monatsende`): Das Beispiel zeigt zwei Rechenwege.
2. Der Name `sechs_wochen_nach_acht` passt nicht zur Aussage (sechs Wochen nach Abs 3a enden vor zwei Monaten nach Abs 2a).
3. `untersagung_nie_ohne_grund`: „ohne beide Alternativen“ meint „ohne eine der beiden Alternativen“.
4. `frage_ktn_inbetriebnahme` antwortet „Offen“, der Satz liefert `nichtGeregelt` (der Typ hat daneben `offen`).
5. `frage_thpg_drei` („WWPG schon ab drei“) und `frage_wien_aufnahme` („Ab dem 6. Juni“) behaupten mehr, als der Satz zeigt.
6. § 23 Abs 2: Die Aufzählung der Untersagungsgründe liest sich nahe als „oder“. Die „und“-Lesart sollte begründet oder als
   fernliegend bezeichnet werden.

## Erledigung

| Fund | Was getan wurde |
| --- | --- |
| 2.1 | `verlaengerungZulaessig`: Antrag nach dem Ablauf, aber bis zum Ende nach § 33 Abs 2 AVG, ist offen; Beispiel mit Samstag. |
| 3.1 | Beispiele zu den bisher ungeprüften Bedingungen ergänzt. |
| 3.2 | Entfaltungen gekennzeichnet, `inbetriebnahme_vor_ablauf` aus der Modultabelle. Die Befunde zu den Höchstbeträgen bleiben als Angabe der Beträge. |
| 3.3, 3.6 | Wie im ersten Review behoben (2.1 und 4.1 dort). |
| 3.4 | Die Docstrings nennen die Daten der Beispiele; nicht geändert. |
| 3.5 | Nicht geändert: Die Ergebnisse haben keine Wertung als Eingabe; der bewiesene Schritt vom offenen zum festen Fristende ist die Verfeinerung, die vorkommt. |
| 3.7 | Nicht geändert: Der Fristbeginn steht als Lesart im Kopf (Annahme 5); eine zweite Lesart hat keinen Tag im Text, mit dem sich rechnen ließe. |
| 3.8 | `entzug` nimmt lit d weiter als Wertung; ein Beispiel zeigt die Verbindung zu `keinGrundAbs10`. |
| 4.1 bis 4.5 | Behoben (Formulierungen, Name `sechs_wochen_vor_zwei_monaten`). |
| 4.6 | Beide Lesarten bleiben, nicht entschieden; im PR-Text als offene Frage. |
