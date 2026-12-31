# Review PR #1586: NÖ Elternschutz und Karenz; Wiener Tagesbetreuung, Bgld. JFG, Vlbg. FFG

Unabhängiges Lesen, ohne Lean-Build. Inoffiziell, keine Rechtsauskunft. MSchLG = 20000554, VKUG = 20000467.

**Zahl je Klasse: K1: 1 · K2: 5 · K3: 4 · K4: 5**

**Vor dem Merge beheben:** 1, 2, 3, 4, 5, 6 und 11; dazu main einholen (Konflikt in `site/beitraege/befunde/APneu.md`).

## K1 (falsches Rechtsergebnis)

**1. `site/beitraege/befunde/APneu.md:31`: Die Regel für Mütter steht als Regel für alle Eltern.**
Der Befund sagt: „Nimmt der andere Elternteil ebenfalls Teilzeit, verkürzt sich die mögliche Dauer um jeden seiner Monate: ohne Karenz etwa von vier auf drei Jahre bei zwölf Monaten.“
Das steht nur in § 15f Abs 4 NÖ MSchLG (Mutter). Für Väter gilt § 11 Abs 2 VKUG: „Wenn beide Elternteile gleichzeitig Teilzeitbeschäftigung in Anspruch nehmen, besteht der Anspruch nur bis zum Ablauf des zweiten Lebensjahres des Kindes.“ Einen Monatsabzug bei abwechselnder Teilzeit gibt es dort nicht; `anspruchBisMonat false .alleinOderAbwechselnd 0 0 0` ergibt 48, nicht 36.
Vorschlag: „**Elternteilzeit der Mutter** im niederösterreichischen Landes- oder Gemeindedienst: …“, für Väter ein eigener Satz (gleichzeitig nur bis zum Ende des zweiten Lebensjahres).

## K2 (Umkehrschluss, unehrlicher Typ, Widerspruch)

**2. `Fragen/NoeElternkarenz.lean:41`, `frage_gleichzeitig`: Der Landes- oder Gemeindedienst fehlt.**
„… und beide arbeiten in Niederösterreich gleichzeitig in Teilzeit“, Antwort „Nein, dann nur bis zum Ende des zweiten Lebensjahres“. § 2 VKUG gilt nur für Bedienstete des Landes, einer Gemeinde oder eines Gemeindeverbands. Privat Beschäftigte in Niederösterreich bekommen so eine falsche Antwort. Es ist die einzige Frage der Datei ohne diese Angabe.
Vorschlag: „… und Sie sind als Vater im Landes- oder Gemeindedienst in Niederösterreich.“

**3. `NoeMSchLG/Karenz.lean:242`, `verhinderungsAnspruch`, und `frage_verhinderung`: `ja` ohne die Verhinderung selbst.**
§ 15d Abs 1: „durch ein unvorhersehbares und unabwendbares Ereignis für eine nicht bloß verhältnismäßig kurze Zeit **verhindert, das Kind selbst zu betreuen**“. Dass er verhindert ist, ist weder Eingabe noch genannte Annahme. Schwer erkrankt, betreut aber weiter: `some .ja`. Dazu „auf ihr Verlangen“.
Vorschlag: Wertung `verhindertSelbstZuBetreuen` mit den beiden anderen verbinden; in Frage und Antwort „und er das Kind deshalb nicht selbst betreuen kann“ und „auf Ihr Verlangen“.

**4. `Fragen/NoeElternkarenz.lean`, `frage_adoption`: „Ja“ ohne die Sperre der gleichzeitigen Karenz.**
§ 3 VKUG: „eine gleichzeitige Inanspruchnahme von Karenzurlaub durch beide Elternteile ist ausgenommen im Falle des § 6 Abs. 2 nicht zulässig.“ Der Satz dahinter (`adoptivstufe`) rechnet nur das Alter.
Vorschlag: „… und die Mutter nicht zur selben Zeit in Karenz ist (ausgenommen der eine gemeinsame Monat beim Wechsel).“

**5. `site/beitraege/fristen/NoeMSchLG.md`, Zeile `vaterTeilzeit`: falsche Voraussetzung.**
„Väterteilzeit ohne eigene Karenz zum frühestmöglichen Beginn melden“. § 11 Abs 6 Z 2 VKUG verlangt nicht, dass der Vater keine Karenz nimmt, sondern den Nachweis, „dass die Mutter keinen Karenzurlaub in Anspruch nimmt“. Der Nachweis fehlt in der Zeile ganz.
Vorschlag: „Als Vater im Landes- oder Gemeindedienst in Niederösterreich Teilzeit zum frühestmöglichen Beginn melden (Beginn, Dauer, Ausmaß) und nachweisen, dass die Mutter keine Karenz nimmt“. Ebenso der Docstring in `Alltagsfristen/NoeMSchLG.lean` („Der Vater ohne Karenz“); Prüfsumme nachziehen.

**6. Offen gemeldete Stelle: `NOeVKG.Karenzurlaub.meldungNachMutter` sagt `nein`, wo `NoeMSchLG.Karenz.meldungNachVater` `offen` sagt.**
§ 6 Abs 3 VKUG und § 15a Abs 3 MSchLG stellen dieselbe Regel auf („spätestens zum Ende des … Beschäftigungsverbotes“). Verbot endet Sonntag, 2. 5. 2027, Meldung am 3. 5.: Vater „verspätet“, Mutter „offen“. PAKET.md verbietet zwei verschiedene Antworten auf dieselbe Frage; „verspätet“ ist nicht belegt.
Vorschlag: die Prüfung nach `meldungNachMutter` ziehen und `meldungNachVater` daraus definieren:
```
| some v =>
  if Datum.le (fristEnde mutterBeginn 3) mutterEnde then spaetestensMonateVor 3 mutterEnde tag
  else if v.jahr < 2000 || tag.jahr < 2000 then .offen
  else if Datum.le tag v then .ja
  else if tag.toTag ≤ (Fristende.Regel.art5.ende Fristende.argKalender v.toTag).spaet then .offen
  else .nein
```
Dazu ein Beispiel 2./3./4. 5. 2027. Die vorhandenen Beispiele (Verbotsende an Werktagen) bleiben nach Handrechnung gleich. Dann `CORRECTIONS.md` (vorher `nein`, nachher `offen`, § 6 Abs 3 VKUG) und die Aufrufer mitbauen.

## K3 (fehlende Prüfung)

**7. Fristen-Seite: alltagstaugliche Zeilen fehlen.**
- § 15f Abs 7 Satz 1 MSchLG: Mutter, Teilzeit zum frühestmöglichen Beginn, bis zum Ende der Schutzfrist, mit Nachweis. Die Zeile für den Vater gibt es, diese nicht; `meldungFruehestens` ist gerechnet.
- § 11 Abs 6 Schlussteil VKUG: Vater, Teilzeit im Anschluss, drei Monate vor Ende (kurzer Abstand: acht Wochen nach der Geburt).
- § 15a Abs 3 MSchLG: Mutter, Karenz im Anschluss an den Vater, drei Monate vor dessen Ende (sonst Ende des Beschäftigungsverbotes).
- § 15f Abs 7 Satz 2 MSchLG: Die Zeile `mutterAnschluss` nennt weder die zwei Monate bei kürzerer Karenz noch die Teilzeit des anderen.
- Meldepflichten, § 4 WrTBG (Tagesmütter, Kindergruppen): Ende über zwei Monate, jede Veränderung, Verdacht auf Gefährdung, je „unverzüglich“. Den Vorprüfungs-Hinweisen zu `anzeigepflicht` und `altersgrenze` (Bgld. JFG) ist nicht nachgegangen.

**8. `@nicht-modelliert` ohne tragfähigen Grund.** „nicht gerechnet“ ist kein Grund, wo der Satz eine Frist oder Rechtsfolge hat: WrTBG § 1a Abs 3 Satz 1-3 (Mai/Juni) und Satz 5-13 (Sprachförderung Pflicht; Wiederholung bis 31. Oktober), § 8 Abs 1 Z 1-10 („gerechnet ist nur der Höchstbetrag“; ohne Bewilligung, Höchstzahl, versäumte Anzeige sind die Fälle für Betroffene); Bgld. § 5 Abs 3 (vier Wochen) und Abs 9 Satz 1 (halbjährlich). Vorschlag: mindestens Satz 7 und 8 und die Mai/Juni-Frist rechnen, sonst den wirklichen Grund nennen. Ebenso trägt `bewilligung` den Schlüssel zu § 3 Abs 1, rechnet aber die Bewilligungspflicht des Satz 1 nicht.

**9. `NoeMSchLG/Arbeitszeit.lean`, `ruheErfuellt false false …`:** Ohne Sonn- und Feiertagsarbeit besteht kein Anspruch aus § 6 Abs 4; die Funktion sagt trotzdem „Ruhe reicht nicht“ (etwa bei 1000 Minuten). Vorschlag: `Option Bool`, ohne Anlass `none`.

**10. `WrTBG/Gesetz.lean`, `sprachstandFrist`:** „die im Alter von 4 Jahren **erstmals** eine Kindergruppe besuchen“. „Erstmals“ und „Kindergruppe“ (nicht Tagesmutter) stecken still in `eintritt`. Vorschlag: Eingabe oder genannte Annahme.

## K4 (Text)

**11. `Fragen/FamilieJugendRest.lean:50` und `:73`: `**Offen:**` statt `**Antwort:** Das ist offen`.** `site/build.py` teilt am Wort `**Antwort:**`; bei beiden Fragen steht so die Antwort in der Frage und das Antwortfeld bleibt leer. (Am Code gelesen, Seite nicht gebaut.)

**12. Über das Modell** in Antworten: `:59` „dann gibt das Modell keine Antwort“, `:96` „das Modell nimmt es als Eingabe“. Außerdem `:96` ff.: „förderfähig? Ja“ beim Bgld. JFG (28 Jahre) besser als Frage nach der Altersgrenze stellen; § 2 sagt „können gewährt werden“.

**13. `stand/`:** Bgld-JFG-2007, Vlbg-FFG und WTBG haben keine `indizes`.

**14. Fristen-Zeilen „Landesbedienstete“:** § 1 erfasst auch Gemeinden und Gemeindeverbände und nimmt Betriebe aus. Die bestehenden VKUG-Zeilen sagen „Landes- oder Gemeindedienst“; die neuen Zeilen so angleichen.

**15. Schlüssel 20000554:** Die Nummer trägt auch eine Wiener WMG-VO (`stand/`). Die neuen und alten NÖ-Schlüssel haben keine Dokumentnummer (`…/p15a@LNO40003732/…`). Kein Fehler in `stellen.py`, weil die Wiener Seite keine Schlüssel dieser Nummer führt; laut Auftrag trotzdem zu ergänzen.

## Wortvergleich

| Funktion | Stelle | Ergebnis |
|---|---|---|
| `teileMutterPassen`, `karenzEndeMitMonat`, `teilschutzEnde`, `schutzZwischenTeilen` | § 15a Abs 1, 2, 5 | stimmt (Lesarten genannt) |
| `meldungNachVater` | § 15a Abs 3 | stimmt; siehe 6 |
| `aufschubNachGemeinsamemMonat`, `aufgeschobenerTeilZulaessig`, `absichtFrist`, `beginnMeldung` | §§ 15a Abs 2, 15b | stimmt |
| `adoptivAnspruch`, `adoptivmutterBeginnMoeglich`, `adoptivstufe` | § 15c Abs 1-3; VKUG § 8 Abs 1-3 | stimmt |
| `verhinderungsAnspruch` | § 15d Abs 1, 2 | Abweichung, siehe 3 |
| `verhinderungsKarenzBis`, `verhinderungsSchutz`, `spaetereKarenzMutterBis`, `spaetereKarenzBis` | §§ 15d Abs 3, 6, 15h; VKUG § 13 | stimmt |
| `dauerBisMonat`, `teilzeitEndeMit`, `teilzeitAusmassReicht`, `teilungTeilzeit` | § 15f Abs 2-6 | stimmt |
| `meldungFruehestens`, `meldungAnschluss`, `meldungAdoptivmutterAnschluss` | §§ 15f Abs 7, 15g Abs 3 | stimmt |
| `teilzeitschutzBeginnMutter`, `…EndeMutter`, `adoptivmutterTeilzeitMonate` | §§ 15f Abs 9, 10, 15g Abs 1 | stimmt |
| `anspruchBisMonat`, `anspruchEnde`, `fruehesterTeilzeitbeginn`, `mindestdauerTeilzeit` | VKUG § 11 Abs 2-5 | stimmt (Lesarten genannt) |
| `meldungTeilzeitFruehestens`, `…Anschluss`, `meldungAdoptivAnschluss`, `teilzeitschutz…`, `adoptivTeilzeitMonate` | VKUG §§ 11 Abs 6, 7, 12 | stimmt |
| `nachtarbeitVerboten`, `sonntagsarbeitVerboten`, `mindestruheNachArbeit`, `arbeitszeitVerboten`, `stillzeitMinuten` | §§ 5-8 MSchLG | stimmt |
| `ruheErfuellt` | § 6 Abs 4 | siehe 9 |
| `einordnungKern`, `bewilligung`, `anzeigepflicht`, `inklusionsdatenAufbewahrungBis`, `hoechststrafeCent` | WrTBG §§ 1, 3, 4, 7a, 8, 12 | stimmt (Lesarten genannt) |
| `sprachstandFrist` | § 1a Abs 3 Satz 4 | siehe 10 |
| `altersgrenze`, `beschlussfaehig`, `beschluss` | Bgld. §§ 2, 5 Abs 9 | stimmt |
| `familie`, `vorrangFrei`, `abgabenbefreiung` | Vlbg. §§ 2, 3 Abs 5, 9 | stimmt |

Aus dem Bundesrecht Übernommenes, das im Landestext fehlt, habe ich nicht gefunden. Die Unterschiede zwischen Mutter und Vater (zwei Monate bei kurzer Karenz, Monatsabzug gegen Gleichzeitigkeitsgrenze) stehen so im Landestext und sind richtig getrennt; nur der Befund (1) verwischt sie. Die Bundesmodule MSchG und VKG selbst habe ich nicht daneben gelegt.

## Stichprobe der als behoben gemeldeten Punkte

Im Code vorhanden: (1) Schutz je Karenzteil, (2) `aufschubNachGemeinsamemMonat`, (3) `ruheErfuellt` mit Sonntag und Feiertag, (4) `meldungNachVater` `offen` (nur diese Seite, siehe 6), (5) Wertung „unvorhersehbar und unabwendbar“ (Verhinderung selbst fehlt, siehe 3), (6) Z 3 und Z 4 getrennt, (7) `anzeigepflicht` am geklemmten Monatsende, (8) Bgld. 29 und 30 `offen`.

## Werkzeuge

- `vorpruefung.py`: 3 Hinweise (Übersichtsseiten).
- `stellen.py --streng` (9 Module): 0 Fehler, 0 Warnungen.
- `stellen.py` gesamt: **4 Fehler** im Zweig, alle BAO § 86; auf main 0. Der PR ändert diese Dateien nicht, der Zweig liegt hinter main. Nach dem Einholen wiederholen.
- `hinweise.py`: 0/0. `zitate.py` (mit Abruf, geänderte Lean-Dateien): OK. `kernlogik.py`: 0 harte Verstöße. `doppelte-saetze.py`: ohne Ausgabe.
- `stand/`: nur Zugänge.

## Nicht geprüft

Kein Build, keine Sätze nachgerechnet außer den genannten. Schon kundgemachte Fassungen ab 2027 nicht eigens im RIS gesucht. Vorfassungen nicht verglichen. §§ 4, 9, 15, 15b Abs 1 (Schutzfrist, Karenz der Mutter) und VKUG §§ 3-7, 10 nur, soweit die neuen Module sie brauchen. Rechtsprechung: nur der Wiener LVwG-Antrag (Gericht, Geschäftszahl, Datum und Normen stimmen mit dem RIS-Treffer; Text nicht gelesen); die Sucheinträge „kein Treffer“ und VwGH 95/08/0240, 84/03/0354 nicht nachgeprüft. Wortlaut WrTBG § 8 in früheren Fassungen nicht verglichen.
