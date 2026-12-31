# Review: Tir. GlBG, LGBl. Nr. 89/2026 (Entgelttransparenz, Organe, Fragen)

Vorgehen: Gesetzestext und Novelle gelesen, dann die Antworten und Grenztage selbst bestimmt, dann mit dem Code verglichen. F1, F2 und F4 sind mit `#eval` bestätigt. Keine RIS- oder Webabfragen. Kurzpfade: E = `TirGlBG/Entgelttransparenz.lean`, O = `TirGlBG/Organe.lean`, Q = `Fragen/EntgelttransparenzTirol.lean`.

## Funde

1. **Hoch. E:41-43, E:63, E:167-187 `abhilfe_ohne_schwelle_tir`.** § 11c Abs 5: „geschlechtsspezifische Entgeltunterschiede“; § 56 lit d: „die §§ 11c und 11d gelten für … weniger als 100 Bediensteten nicht“.
   - Der Teil `abhilfePflichtTir .ja .nein = .ja` hängt weder von `t` noch von `g` ab. Der Satz „zeigt“ Abhilfe also auch für `.gemeinde 40` (bestätigt: Bewertung `nein`) und für `g = 0`.
   - „Ab dem ersten Prozentpunkt“ ist falsch: Es gibt keine Schwelle, auch nicht 1.
   - Vorschlag: Abhilfe als Funktion von Träger, Jahr, Gefälle und Rechtfertigung (`keiner` ergibt keine Pflicht, `g = 0` kein Unterschied), Befund „ohne Schwelle“.
2. **Mittel. O:222-231 `funktionEndetTir`.** § 53 Abs 2: „bleiben auch nach dem Ablauf der Funktionsdauer so lange im Amt, bis die neuen … bestellt worden sind“. `.bestellungsdauerAbgelaufen` ergibt `some true`, `nachAblaufImAmtTir … false` sagt für denselben Fall „im Amt“. Der Doc-Hinweis „siehe aber“ löst das nicht. Vorschlag: `neueBestellt` als Eingabe.
3. **Mittel. O:154-163, Q:48-52.** § 88 Abs 6: „bleiben bis zum Ablauf des 30. Juni 2027 im Amt“.
   - „Ein Endegrund nach § 54 Abs 2 geht vor“ ist für lit a (Ablauf der fünf Jahre z. B. im März 2027) eine nicht ausgewiesene Lesart. Die Übergangsregel kann als Sonderregel vorgehen.
   - `uebergangImAmtTir` liefert auch nach einem Verzicht `some true`. `frage_tirol_vertrauensperson_uebergang` beweist zwei getrennte Tatsachen, nicht das „außer“ der Antwort.
   - Vorschlag: Endegrund als Eingabe (Verzicht beendet, lit a offen).
4. **Mittel. E:101-105 und O:132-135, Ereignis nach dem Betrachtungstag.** § 11d Abs 1: „nicht bis zu dem … Zeitpunkt ausgeglichen“; § 47 Abs 1: „nicht innerhalb von vier Wochen“.
   - `entgeltbewertungTir .land 2026 ⟨2027,6,7⟩ ⟨2027,7,1⟩ (some ⟨2027,12,8⟩) 6 .nein = some .ja`, obwohl die sechs Monate noch laufen (widerspricht dem Docstring).
   - `ohneVorschlagTir ⟨2027,2,1⟩ ⟨2027,2,2⟩ (some ⟨2027,3,5⟩) = some .ja`.
   - Vorschlag: Ein Tag nach `stichtag`/`heute` zählt als „noch nicht“ oder ergibt `none`.
5. **Mittel. O:233-241 `nachbestellungTir`.** § 54 Abs 3: „Endet eine Funktion … vorzeitig, so ist … im Bedarfsfall … zu bestellen“.
   - `vorzeitig = false` ergibt `.nein`, und der Satz heißt „nur bei vorzeitigem Ende“. Das ist ein Umkehrschluss: Nach regulärem Ablauf ist nach § 47 sehr wohl zu bestellen. Vorschlag: `none` („Abs 3 sagt nichts“).
   - Abs 3 Satz 2 („Bestellungsvorschläge unverzüglich“) fehlt trotz `@key abs3`. `ohneVorschlagTir` rechnet auch für eine Nachbestellung vier Wochen. Vorschlag: `@nicht-modelliert` und Einschränkung im Docstring.
6. **Niedrig. O:127-135.** § 56 lit q: „so ist die Vertrauensperson … zu bestellen“; § 47 Abs 1: „kann … bestellen“. Der Docstring gibt für Land und Gemeinde nur „Darf“. In der Gemeinde ist es eine Pflicht.
7. **Niedrig. O:167-178 und O:260-264, Zählweise nicht genannt.**
   - `bestellt = 1. 7. 2027`: Das Beispiel legt für den 1. 7. 2032 „noch nicht abgelaufen“ fest. Bei Wirksamkeit ab 1. 7. wäre der 30. 6. 2032 der letzte Tag.
   - `anpassungTermineTir` zählt die drei Jahre ab Erlassung. § 28 Abs 1 sagt nur „nach drei Jahren“, der Sechsjahreszeitraum kann später beginnen.
8. **Niedrig. Q:16.** § 5 Abs 2: „Arbeits- oder Dienstverhältnissen“. Die Antwort nennt nur „Dienstverhältnisse“; frühere private Arbeitsverhältnisse fallen scheinbar heraus.
9. **Niedrig. Q:43.** Der Satz zur Abhilfe bei kleineren Unterschieden wird von `frage_tirol_entgeltbewertung` nicht bewiesen (nach F1 ergänzen).
10. **Niedrig, Sonstiges.**
    - `TirGlBG/Verfahren.lean:74`: „den Bericht“ muss „der Bericht“ heißen.
    - E:287-289 und E:335-336: `@key p11a` und `@key p11e` decken den ganzen Paragraphen. Barrierefreiheit, Objektivität der Kriterien und die Erhebung nach lit a und b sind nicht modelliert.
    - E:19: „geben davor `none`“ gilt nicht für `ersteStatistikRechtzeitigTir` (auch Daten vor dem 12. 11. 2026 ergeben `ja`).

## Prüfblatt, „keine Wirkung“

- § 21 („wiederholte Diskriminierungen“): richtig, reiner Bemessungsumstand ohne Betrag.
- § 49 (in „49 bis 52, nicht gelesen“): nicht richtig. Abs 1: „Die Bestellung … der Vertrauenspersonen … bedarf der Zustimmung“. Das ist eine Voraussetzung der Bestellung, die `vertrauenspersonenMaengelTir` nicht nennt (ergänzen oder als Annahme ausweisen).
- § 13 Abs 2: nur bedingt richtig. Es gibt eine Voraussetzung und eine Rechtsfolge (Maßnahmenpflicht nach Erfolg). Ohne Rechnung, aber `@nicht-modelliert` statt „keine Wirkung“.
- Die Tabelle hat keine Zeilen für die ebenfalls geänderten §§ 24, 42 und 46.
- Rechtsprechungsvermerk: wahrheitsgemäß formuliert (eine Stichwortsuche aus einem früheren Paket, 0 Treffer, keine eigene Suche), deckt sich mit `TirGlBG/Entschaedigung.lean`. Nicht nachgesucht.

## Geprüft und richtig

- Schwelle 5 v.H. einschließlich, Gegenrichtung `offen` und als Lesart genannt; Berichtsfälligkeit und unter 100 keine Bewertung.
- Sechs Monate ab 7. 6. 2027 bis 7. 12. 2027, Sonntagsende `offen`; vier Wochen ab 1. 2. 2027 bis 1. 3. 2027.
- § 5 Abs 2 Satz 2, § 7 Abs 2 (alle vier Angaben), § 56 lit b (49/50), § 11b Abs 1 Auskunftsweg, § 88 Abs 5.
- § 47 Abs 1 und 2 (22, Hälfte, eine Frau, 1. 7. 2027), Urlaub „mehr als drei Monate“, § 54 Abs 2 lit f, § 56 lit e („mehr als 20“).
- Die Antworten der sechs Fragen stimmen im Ergebnis mit meinen eigenen überein (Vorbehalte F3, F8, F9).

## Erledigung

| Fund | Erledigung |
|---|---|
| F1 | `abhilfeAusBerichtTir` hängt an Träger, Jahr, Gefälle und Rechtfertigung; Satz und Befund („ohne Schwelle“) neu. |
| F2 | `funktionEndetTir` nimmt `neueBestellt`; Vorrang von § 53 Abs 2 als Lesart genannt. |
| F3 | `uebergangImAmtTir` nimmt den Endegrund; Verzicht „nein“, Ablauf „offen“; die Frage belegt das „außer“. |
| F4 | Ausgleich und Vorschlag nach dem Beurteilungstag zählen nicht; je ein Beispiel. |
| F5 | `nachbestellungTir` gibt ohne vorzeitiges Ende `none`; Abs 3 Satz 2 als nicht modelliert; Vierwochenfrist nicht für Nachbestellungen. |
| F6 | Docstring nennt „kann“ (Land) und „ist zu bestellen“ (Gemeinde). |
| F7 | Zählung der fünf Jahre als Lesart genannt; § 28 zählt ab Beginn des Zeitraums, ebenfalls als Lesart. |
| F8 | „Arbeits- oder Dienstverhältnissen“. |
| F9 | Die Frage belegt die Abhilfe bei 2 v.H. |
| F10 | Schreibfehler, `@key` § 11a und § 11e enger, Satz zum Geltungsbeginn genauer. |

Prüfblatt: §§ 13 Abs 2 und 49 berichtigt, Zeile zu §§ 24, 42, 46 ergänzt; § 49 Abs 1 steht in `Organe` unter „Nicht modelliert“.
