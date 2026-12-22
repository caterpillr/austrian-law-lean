# Review vor dem PR: Landes-Heimgesetze (K-HG, THPG, WWPG), 22. Dezember 2026

Geprüft: `Heimrecht/Rueckfrist`, `KtnHG/{Anwendungsbereich,Bewilligung,Aenderungen}`, `TirHPG/{Anwendungsbereich,Anzeige}`,
`WrWWPG/{Anwendungsbereich,Anzeige}`, `Fragen/Heime` (unter `AustrianLawLean/`), gegen die gespeicherten Texte der §§ 1, 16, 18 K-HG,
2, 4, 14, 49 THPG und 1, 2, 22, 23, 31 WWPG. Nur gelesen: nichts gebaut, nichts aus dem Netz. Rechtsprechungsangaben nicht geprüft.

Kein Fund der Klasse 1. Zahlen, Grenzen (inklusiv/exklusiv), „und/oder“ der Tatbestände, Höchstbeträge und die nachgerechneten
Beispieldaten (Monatsende, Rückwärtsfristen, Fronleichnam 2026, Fragen) stimmen.

## Klasse 2 (Prosa behauptet mehr oder anderes als der Satz)

1. **`Heimrecht/Rueckfrist.lean`, `rechtzeitig_ja_vorwaerts`, `rechtzeitig_nein_vorwaerts`.** Die Docstrings sagen „Ein Ja trägt in beiden
   Wegen“ und „Ein Nein trägt in keinem Weg“. Bewiesen ist nur der Vorwärtsweg (`v = true` bzw. `v = false`), über den Rückwärtsweg
   (`a ≤ e.frueh` bzw. `e.spaet < a`) sagen die Sätze nichts. Rückwärtsteil ergänzen oder Docstring auf die Vorwärtsrechnung beschränken.
2. **`TirHPG/Anzeige.lean`, Befund zu § 14 Abs 4 und `untersagung_offen`.** „Offen bleibt sie, wenn die Feststellung offen ist
   (`untersagung_offen`)“: Der Satz belegt offene Feststellungen nicht. Gefährdung ist dort `.ja`, Beeinträchtigung `.nein`, offen ist
   allein, ob den Aufträgen nicht fristgerecht entsprochen wurde. Befund ändern oder ein Beispiel mit offener Gefährdung aufnehmen.
3. **`KtnHG/Aenderungen.lean`, Befund „Vier Lesarten am Monatsende“ (`einstellung_monatsende`).** Im Beispiel stehen zwei Rechnungen
   gegeneinander (vorwärts vom 30. 11., rückwärts 28. 11.). Der 28. 11. 2026 ist ein Samstag, der im Modell als Werktag zählt, die beiden
   Rückwärtsenden fallen also zusammen. „Zwei Zählweisen“ schreiben.

## Klasse 3 (fehlende Rechtsfolge oder Ausnahme, zu weite Aussage)

1. **`KtnHG/Bewilligung.lean`, `entzug`.** § 16 Abs 9: „Abweichend von Abs. 8 kann die Landesregierung eine Einschränkung …“, wenn die
   Zahl des Personals nach Abs 2 lit c nicht erfüllt ist. `entzug … (voraussetzungenWeggefallen := .ja) …` gibt trotzdem `.ja` (Pflicht).
   Die Ausnahme steht im Docstring als nicht modelliert, das Ergebnis behauptet die Pflicht aber auch für diesen Fall. Besser eine Eingabe
   „nur Personalzahl“ mit Ausgang `offen`, oder der Befund nennt die Einschränkung.
2. **`WrWWPG/Anzeige.lean`, § 31.** „im Fall der Uneinbringlichkeit mit einer Ersatzfreiheitsstrafe bis zu sechs Wochen“ (Abs 1) bzw.
   „drei Wochen“ (Abs 2) fehlt; im Zitat steht an der Stelle „…“, „Nicht modelliert“ nennt es nicht.
3. **`KtnHG/Anwendungsbereich.lean`, Befund „Offene Merkmale ergeben offen (`kleinheim_offen`)“.** Allgemein gilt das nicht:
   `kleinheim 9 .ja .offen .ja = .nein`. Der Satz ist ein einzelnes Beispiel; „im Beispiel“ schreiben.

## Klasse 4 (Format, Formulierung)

1. **`KtnHG/Bewilligung.lean`, Befund zur Zahl der Verlängerungen:** `ktn_auflagen_verlaengerung_grenze` sagt über mehrere Verlängerungen
   nichts; den Satznamen dort streichen.
2. **`KtnHG/Aenderungen.lean`, § 18 Abs 3a:** „acht Wochen vor der Durchführung“ (ohne „spätestens“ oder „mindestens“) wird als
   „mindestens acht Wochen vorher“ gelesen; das als Annahme nennen.
3. **`KtnHG/Aenderungen.lean`, `inbetriebnahme_vor_ablauf`, `untersagt_bleibt_unzulaessig`:** entfalten nur die Definition und sind nicht
   als „ausgewiesen“ gekennzeichnet (in `WrWWPG/Anzeige.lean` ist `untersagt_bleibt` es).
4. **`WrWWPG/Anzeige.lean`, `traegerwechselUntersagen`:** § 23 Abs 2 Z 1 nennt „der neue Heimträger oder die für ihn handelnde Person“;
   Parameter und Docstring sagen nicht, dass `verlaesslich` beide meint.
5. **`WrWWPG/{Anwendungsbereich,Anzeige}.lean`, „Rechtsprechung“:** „Abfrage des Lesers“ und „Lesestand“ sind Arbeitsprozess und für
   Leser unverständlich; „nicht abgefragt“ genügt.
6. **`Fragen/Heime.lean`, `frage_thpg_drei`:** „In Wien gilt das WWPG schon ab drei Personen“ beweist der Satz nicht und gilt nur, wenn
   auch die übrigen Merkmale der §§ 1 und 2 WWPG vorliegen.
7. **`TirHPG/Anzeige.lean`, „Nicht modelliert“:** Der nach § 4 anzuschließende Nachweis der Baubewilligung fehlt; genannt sind nur
   Betriebsleitbild und Benützungsbewilligung.
8. **`site/befunde.md`:** kein Eintrag zu den drei Gesetzen (AGENTS.md, Abschnitt 2, Mindestumfang eines Pakets).

Zählung: Klasse 1: 0, Klasse 2: 3, Klasse 3: 3, Klasse 4: 8.

## Erledigung

| Fund | Was getan wurde |
| --- | --- |
| 2.1 | Sätze verschärft: `rechtzeitig_ja_beide`, `rechtzeitig_nein_keiner` belegen beide Rechenwege. |
| 2.2 | Beispiel mit offener Gefährdung in `untersagung_offen`, Befund angepasst. |
| 2.3 | „Zwei Rechenwege“. |
| 3.1 | `entzug` hat die Eingabe `nurPersonalzahl`; dann ist die Pflicht aus lit d offen (Abs 9). |
| 3.2 | Ersatzfreiheitsstrafen unter „Nicht modelliert“. |
| 3.3 | „Im Beispiel“. |
| 4.1 bis 4.7 | Befund umformuliert, Lesart „spätestens acht Wochen vorher“ genannt, Entfaltungen als ausgewiesen gekennzeichnet, § 23 Abs 2 Z 1 im Docstring, Rechtsprechung „nicht abgefragt“, Fragen gekürzt, Baubewilligungsnachweis genannt. |
| 4.8 | Eintrag in `site/befunde.md`. |
