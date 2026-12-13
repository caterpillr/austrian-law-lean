# Semantische Prüfung: Kleingartengesetz (KlGG)

Geprüfte Dateien:
- `AustrianLawLean/KlGG/Begriff.lean`
- `AustrianLawLean/KlGG/Kuendigung.lean`
- `AustrianLawLean/KlGG/Pachtzins.lean`
- `AustrianLawLean/Fragen/Kleingartengesetz.lean`

Prüfmaßstab: `SKILL.md` (Achse 1: Rechtstext & Judikatur ↔ Lean-Modell; Achse 2: Prosa ↔ Lean-Satz) sowie die sechs Prüfpunkte des Auftrags.

---

## Klasse 1 — Verdrehte Ungleichungen / falsche Rundungsrichtung

Keine Funde. Alle Ungleichungen (`<`, `≤`), inklusiven/exklusiven Grenzen („mehr als 120 m²“, „höchstens 650 m²“, „5000 nicht übersteigt“, „mindestens zehn Jahre“, „länger als einen/drei Monate“, „mehr als ein halbes Jahr“, „binnen zwei Monaten“, „spätestens zum 30. Juni“, „mindestens vier/zwei Wochen“, „14 Tage nicht übersteigenden“, „bis zu 1 900 Euro“) und Monotonieaussagen wurden einzeln gegen die Gesetzestexte und mit konkreten Zahlenbeispielen geprüft und weisen keine Richtungsumkehr auf.

---

## Klasse 2 — Direkte sachliche Widersprüche

### 2.1 `AustrianLawLean/Fragen/Kleingartengesetz.lean`, `frage_kuendigung_termin` (Z. 38–48)
- **Behauptung in Frage/Antwort:** Die Frage lautet: *„Der Kleingärtnerverein kündigt mir meinen Unterpachtvertrag **mit Brief**, der mir am 31. Dezember 2026 zugeht, zum 31. März 2027. Reicht das?“* Die Antwort beginnt mit **„Ja“** und ergänzt nur Termin, Frist und den wichtigen Grund (§ 12 Abs 2).
- **Widerspruch zum Gesetz:** Gemäß **§ 12 Abs 5 KlGG** ist **§ 7 Abs 1 KlGG** auf Unterpachtverträge sinngemäß anzuwenden. Nach § 7 Abs 1 Satz 1 KlGG können solche Verträge **nur gerichtlich gekündigt werden**. Eine Kündigung „mit Brief“ (außergerichtliche Kündigung durch den Kleingärtnerverein) ist daher unwirksam und reicht gerade **nicht** aus. Auch in `AustrianLawLean/KlGG/Kuendigung.lean` nennt `## Nicht modelliert` (Z. 94) nur „Gerichtliche Kündigung (§ 7 Abs 1)“, ohne auf die Geltung für Unterpachtverträge nach § 12 Abs 5 hinzuweisen.

### 2.2 `AustrianLawLean/KlGG/Pachtzins.lean`, `betragZulaessig` (Z. 88–89) und `## Befunde` (Z. 54–58)
- **Behauptung in Docstring/Befund:** `betragZulaessig` prüfe, ob der verlangte Unterpachtzins den Flächenanteil an den Gesamtkosten nicht übersteigt; `## Befunde` behauptet zu `weitergabe_nie_ueber_gesamtkosten`: *„Hält jeder Unterpächter seinen Flächenanteil nach § 11 Abs 2 ein und decken die Unterpachtflächen die Gesamtfläche, übersteigen alle Beträge zusammen die weitergebbaren Kosten nicht.“*
- **Tatsächliche Aussage im Lean-Code (`Nat`-Falle):** `betragZulaessig verlangtCent gesamtCent flaecheM2 gesamtFlaecheM2 := verlangtCent * gesamtFlaecheM2 ≤ gesamtCent * flaecheM2` prüft nicht `0 < gesamtFlaecheM2`. Für `gesamtFlaecheM2 = 0` wird die linke Seite stets `0`, sodass die Ungleichung für **jeden beliebigen Betrag** stillschweigend `true` („zulässig“) liefert.
- **Gegenbeispiel:** `betragZulaessig 100000 0 0 0 = true` und `betragZulaessig 999999 100 400 0 = true`. Entsprechend trägt `weitergabe_nie_ueber_gesamtkosten` die Zusatzhypothese `hF0 : 0 < F`, die in `## Befunde` verschwiegen wird (ohne `0 < F` wäre `ls = [(100, 0)]`, `K = 0`, `F = 0` ein Gegenbeispiel mit Summe `100 > 0`).

---

## Klasse 3 — Überzogene Behauptungen / nicht mitbewiesene Teile / übersehene Ausnahmen

### 3.1 `AustrianLawLean/KlGG/Kuendigung.lean`, `fruehesterUnterpachtTermin` und `fruehester_termin_zulaessig` (Z. 178–198)
- **Behauptung:** `fruehesterUnterpachtTermin` verspricht im Namen und Docstring den **frühesten** zulässigen Unterpacht-Termin.
- **Tatsächliche Aussage im Lean-Code:** `fruehester_termin_zulaessig` beweist ausschließlich die **Zulässigkeit** (`unterpachtKuendigungZulaessig zugang (fruehesterUnterpachtTermin zugang) = true`), **nicht die Minimalität** (kein Satz `∀ t, unterpachtKuendigungZulaessig zugang t = true → Datum.le (fruehesterUnterpachtTermin zugang) t = true`). Auch eine Funktion, die stets einen 100 Jahre späteren 31. März liefert, würde `fruehester_termin_zulaessig` erfüllen.

### 3.2 `AustrianLawLean/KlGG/Kuendigung.lean`, `## Befunde` (Z. 84–85) vs. `entschaedigung_nicht_bei_verschulden` (Z. 247–251)
- **Behauptung in `## Befunde`:** *„Entschädigung Zug um Zug nur bei vier der sechs Gründe (`entschaedigung_nicht_bei_verschulden`): Bei Zahlungsverzug (lit d) und Nichtunterverpachtung (lit e) gibt es sie nicht.“*
- **Tatsächliche Aussage im Lean-Code:** `entschaedigung_nicht_bei_verschulden` trägt die Hypothese `h : grundZulaessig true g = true` (befristeter Generalpachtvertrag). Dadurch schließt der Satz die Gründe `.a` und `.c` aus und beweist die Aussage nur für die vier bei befristeten Verträgen zulässigen Gründe (`b, d, e, f`) — nicht für alle sechs Gründe. Die Hypothese `h` ist für `entschaedigungZugUmZug g = false ↔ g = .d ∨ g = .e` sachlich unnötig, schränkt den Satz aber gegenüber `## Befunde` ein.

### 3.3 `AustrianLawLean/KlGG/Kuendigung.lean`, `inBetracht` und `ehegatte_und_kinder_verdraengen_andere` (Z. 403–430, `## Befunde` Z. 87–88)
- **Behauptung:** *„Ist unter den Bewerbern ein Ehegatte oder ein Kind, kommt kein anderer in Betracht.“*
- **Übersehene gesetzliche Voraussetzung:** § 15 Abs 1 Satz 3 KlGG stellt die gesamte Vorrangregelung unter den ausdrücklichen Vorbehalt: *„Falls mehrere Personen ihre Bereitschaft erklärt haben **und eine Einigung darüber, wer von ihnen das Unterpachtverhältnis fortsetzen soll, nicht zustande gekommen ist**, gilt folgendes: …“*. Einigen sich Ehegatte/Kind mit einem anderen Eintrittsberechtigten auf dessen Eintritt, verdrängen sie ihn gerade nicht. Dieser Einigungsvorbehalt ist weder modelliert noch unter `## Nicht modelliert` genannt.
- **Unmarkierte Mehrdeutigkeit:** Im selben Satz (*„Der Ehegatte und die Kinder des Verstorbenen haben den Vorzug vor anderen Eintrittsberechtigten; **unter diesen** gehen diejenigen, die den Kleingarten bewirtschaftet haben, den übrigen vor“*) wendet `Bewerber.rang` das Bewirtschaftungsmerkmal nur auf die *anderen* Eintrittsberechtigten an (vgl. `in_betracht_beispiele`: `[⟨.ehegatte, false⟩, ⟨.kind, true⟩]` behält beide), ohne diese Auslegung von „unter diesen“ als Lesart auszuweisen.

### 3.4 `AustrianLawLean/KlGG/Kuendigung.lean`, `Beziehung.wahlkind` und `Bewerber.rang` (Z. 98, 379–380, 398–401)
- **Markierte Lesart:** Wahlkinder gehörten nicht zu den „Kindern“ des Vorzugs nach § 15 Abs 1 Satz 3, sondern nur zu den übrigen Eintrittsberechtigten (Rang 1 oder 0 statt Rang 2).
- **Sachliche Kritik:** Nach **§ 197 Abs 1 ABGB** (früher § 182 Abs 1 ABGB) begründet die Annahme an Kindesstatt zwischen Annehmendem und Wahlkind die gleichen Rechte wie die Abstammung. Dass § 15 Abs 1 Satz 1 „Verwandte in gerader Linie oder Wahlkinder“ gesondert aufzählt, ist dem engeren Verwandtschaftsbegriff geschuldet; „Kinder des Verstorbenen“ in Satz 3 schließt Wahlkinder ohne gegenteiligen Anhaltspunkt ein. Im Modell verdrängt sogar ein fremder Mitwirkender das Wahlkind, wenn das Wahlkind nicht bewirtschaftet hat (`inBetracht [⟨.wahlkind, false⟩, ⟨.mitwirkender, true⟩] = [⟨.mitwirkender, true⟩]`). Ohne Judikaturbeleg ist diese Lesart nicht tragfähig.

### 3.5 `AustrianLawLean/KlGG/Kuendigung.lean`, `eintrittMoeglich` (Z. 440–443)
- **Behauptung im Docstring:** Wiedergabe von § 15 Abs 3 KlGG für Personen, die selbst oder deren Ehegatte einen Kleingarten im selben Bundesland innehaben.
- **Übersehene Normpassage:** Der im Dateikopf (Z. 50–51) selbst zitierte Halbsatz *„dies gilt auch für den Eigentümer eines Kleingartens“* fehlt sowohl im Parameter (`selbstOderEhegatteInhaber`) als auch im Docstring von `eintrittMoeglich` völlig — anders als bei der wortgleichen Regelung des § 3 Abs 1 in `Begriff.lean`.

### 3.6 `AustrianLawLean/KlGG/Kuendigung.lean`, `kuendigungAufzuheben` (Z. 289–293)
- **Behauptung im Docstring:** Modellierung von § 7 Abs 5 und § 12 Abs 6 KlGG.
- **Übersehene gesetzliche Alternative:** § 7 Abs 5 Satz 1 zweiter Halbsatz KlGG ordnet ausdrücklich an: *„das gleiche gilt, wenn die Unterpächter an Stelle des Generalpächters bis zu dem angeführten Zeitpunkte den geschuldeten Betrag entrichten.“* Dieser für Kleingartenanlagen praktisch wichtige Rettungsweg fehlt im Modell und in `## Nicht modelliert`.
- *(Prüfpunkt 5 — „feststehend schlägt offen“: Die dreiwertige Logik selbst in `kuendigungAufzuheben` und die Monotonie in `aufzuheben_monoton` sind korrekt umgesetzt; bei `nurRueckstandsgrund = false` oder `bezahltVorSchluss = false` ergibt sich stets `.nein`, auch bei `grobesVerschulden = .offen`.)*

### 3.7 `AustrianLawLean/KlGG/Begriff.lean`, `endetVonSelbst` und `endetVonSelbst_beispiele` (Z. 240, 255)
- **Zuschreibung von RS0130823:** In beiden Docstrings wird `RS0130823` lediglich frei paraphrasiert (*„RS0130823: das KlGG ermöglicht befristete Bestandverträge mit unbedingtem Endtermin“*).
- **Mangel:** Im Unterschied zu den übrigen sieben Rechtssätzen (`RS0075141`, `RS0075143`, `RS0116787`, `RS0132944`, `RS0119536`, `RS0102762`, `RS0143712`), die in den Dateiköpfen mit Geschäftszahl, ECLI und Wortlautzitaten belegt sind, fehlt `RS0130823` im Abschnitt `## Rechtsprechung` vollständig — es gibt weder ECLI/Geschäftszahl noch ein Wortlautzitat.

### 3.8 `AustrianLawLean/KlGG/Begriff.lean`, `weitererKleingartenGestattet` und `weiterer_nie_bei_bestand` (Z. 273–285, `## Befunde` Z. 54–55)
- **Markierte Lesart zu § 3 Abs 1:** Das Modell sperrt nicht, wenn der *Ehegatte* bloßer Eigentümer eines Kleingartens im selben Bundesland ist, mit der Begründung, der Wortlaut sage das nicht.
- **Sachliche Kritik:** In § 3 Abs 1 (*„Dem Inhaber eines Kleingartens sowie seinem Ehegatten ist die Pachtung eines weiteren Kleingartens im selben Bundesland nicht gestattet; dies gilt auch für den Eigentümer eines Kleingartens“*) bezieht sich „dies“ grammatikalisch auf den gesamten vorangehenden Satz, sodass auch der Ehegatte eines Kleingarteneigentümers erfasst ist.
- **Nicht mitbewiesener Teil:** `## Befunde` (Z. 54) formuliert allgemein *„Zwei Kleingärten im selben Bundesland gibt es nicht (`weitererKleingartenGestattet`, `weiterer_nie_bei_bestand`)“*, doch `weiterer_nie_bei_bestand` beweist nur `inhaberImBundesland = true ∨ ehegatteInhaberImBundesland = true` und deckt `eigentuemerImBundesland = true` nicht ab (dieser Fall erscheint nur im konkreten Beispiel `weiterer_beispiele`).

### 3.9 `AustrianLawLean/KlGG/Kuendigung.lean`, `rueckstandUeberFrist`, `unterpaechterInVerzug`, `generalpaechterInVerzug` (Z. 261–272)
- **Markierte Lesart zum Fristbeginn:** Die Frist (1 Monat bzw. 3 Monate) wird ab der Mahnung gerechnet. Im österreichischen Bestandrecht wird demgegenüber häufig auf die **Fälligkeit** als Beginn des Rückstands abgestellt (mit der Mahnung nach Fälligkeit als zusätzlicher Wirksamkeitsvoraussetzung).
- **Fehlende Tatbestandsvoraussetzungen:** Selbst unter der gewählten Lesart fehlen die ausdrücklichen gesetzlichen Voraussetzungen *„nach Eintritt der Fälligkeit“* und *„mittels eingeschriebenen Briefes“* (§ 6 Abs 2 lit d, § 12 Abs 2 lit a) sowohl als Parameter als auch unter `## Nicht modelliert` (auch die Unterscheidung Absendung vs. Zugang der Mahnung bleibt offen).

### 3.10 `AustrianLawLean/Fragen/Kleingartengesetz.lean`, `frage_tod_unterpaechter` (Z. 63–71)
- **Behauptung in der Antwort:** *„Sind Ehegatte oder Kinder unter den Bewerbern, haben sie den Vorzug vor anderen.“*
- **Nicht mitbewiesener Teil:** Der Satz `frage_tod_unterpaechter` prüft ausschließlich `eintrittsErklaerungRechtzeitig` für den 28. Februar und den 1. März 2027. Die Vorzugsaussage wird in diesem Theorem nicht mitbewiesen (sie steht nur separat in `Kuendigung.lean`).

---

## Klasse 4 — Kleinere Unschärfen

### 4.1 `AustrianLawLean/KlGG/Kuendigung.lean`, `ehegatte_und_kinder_verdraengen_andere` (Z. 417)
- Der Docstring zitiert *„§ 15 Abs 1 Satz 5“*. § 15 Abs 1 KlGG besteht jedoch nur aus **vier Sätzen**; die Vorzugsregelung steht in **Satz 3** (nach dem Doppelpunkt).

### 4.2 `AustrianLawLean/KlGG/Pachtzins.lean`, `vorausschauRechtzeitig` (Z. 176–181)
- **Inkonsistente Fristzählung:** Alle übrigen Fristen im Paket rechnen nach § 902 ABGB (Starttag nicht mitgezählt: `plusMonate`, `plusJahre`, `bekanntmachung.toTag + 14`). `vorausschauRechtzeitig` rechnet hingegen inklusiv (`beginn.toTag + 27 ≤ (Datum.toTag ⟨jahr, 12, 31⟩)`, Stichtag 4. Dezember), während § 902 Abs 1 ABGB bei 4 Wochen bis 31. Dezember auf den **3. Dezember** (`+ 28`) führt. Diese Abweichung innerhalb desselben Pakets wird nicht begründet. Zudem fehlt eine Untergrenze für `beginn` (auch `vorausschauRechtzeitig 2026 ⟨2020, 1, 1⟩ = true`).

### 4.3 `AustrianLawLean/KlGG/Pachtzins.lean`, `## Befunde` (Z. 59–60) zu `betragZulaessig`
- `## Befunde` beschreibt `betragZulaessig` als Vergleich *„ohne zu runden“*. Da `verlangtCent : Nat` ganzzahlige Cent sind, ist `verlangtCent * F ≤ K * flaeche` (für `F > 0`) mathematisch äquivalent zu `verlangtCent ≤ ⌊K * flaeche / F⌋` — bei nicht aufgehenden Beträgen rundet das Modell also faktisch auf ganze Cent **ab** (z. B. `betragZulaessig 33 100 100 300 = true`, `betragZulaessig 34 100 100 300 = false`).

### 4.4 `AustrianLawLean/KlGG/Kuendigung.lean`, `befristet_teilmenge` (Z. 243–245)
- `befristet_teilmenge` entfaltet mit `simp [grundZulaessig]` lediglich die konstante Rückgabe `true` für `befristet = false`; die Hypothese `_h : grundZulaessig true g = true` bleibt ungenutzt. Nach `SKILL.md` (Achse 1, Punkt 6) sollte ein Satz, der nur eine Definition entfaltet, im Docstring als solcher ausgewiesen sein.

### 4.5 `AustrianLawLean/KlGG/Begriff.lean` (`ausgenommen`, Z. 118–124) und `AustrianLawLean/KlGG/Kuendigung.lean` (`generalpacht_grenzen`, Z. 169–176)
- In `Begriff.lean` fehlen eigene Beispielsätze für die Ausnahmen des § 1 Abs 4 lit a (`gehoertZuLandForstwirtschaft`) und lit c (`imZusammenhangMitWohnung`); getestet werden nur lit b, d und e.
- In `Kuendigung.lean` prüft `generalpacht_grenzen` bei `dringlichkeitBestaetigt = true` die 3-Monats-Frist beidseitig nur für den Termin 31. März (nicht für 30. Juni, 30. September und 31. Dezember; Vorschlag: zumindest einen 30-Tage-Quartalstermin wie 31. März → 30. Juni / 1. April → 30. Juni ergänzen).

---

## Ergänzende Bewertung zu den übrigen Prüfpunkten

- **Markierte Lesarten (Prüfpunkt 3):**
  - *Baurecht-Höchstausmaß (§ 1 Abs 2, `obergrenzeM2`):* Textgetreu und nachvollziehbar („mit mehr als 650 m²“).
  - *Fristberechnung mit `plusMonate` und Klemmregel:* Transparent als Lesart (§ 902 ABGB) ausgewiesen; für die Unterpacht- und Generalpachttermine (31.3., 30.11., 31.12.) liefert die Vorwärtsrechnung mit Klemmregel die in Österreich üblichen letzten Zugangstage (31.12., 31.8., 30.6.). Zur Abweichung bei `vorausschauRechtzeitig` siehe Fund 4.2.
  - *Fristbeginn des Zahlungsrückstands (§ 6 Abs 2 lit d, § 12 Abs 2 lit a):* Siehe Fund 3.9.
  - *Ehegatte in § 3 Abs 1:* Siehe Fund 3.8.
  - *Wahlkind beim Vorzug (§ 15 Abs 1):* Siehe Fund 3.4.
- **Rechtssätze (Prüfpunkt 4):** `RS0075141`, `RS0075143`, `RS0116787`, `RS0132944`, `RS0119536`, `RS0102762` und `RS0143712` sind mit ECLI, Geschäftszahl und Wortlautzitaten im jeweiligen Dateikopf belegt und werden nicht über ihren zitierten Wortlaut hinaus beansprucht. Nur `RS0130823` weicht ab (Fund 3.7).
- **Fehlende Fälle aus Sicht eines Alltagslesers (Prüfpunkt 6):**
  1. **Gerichtliche Kündigung auch bei Unterpacht (§ 12 Abs 5 iVm § 7 Abs 1 KlGG):** Für Unterpächter entscheidend, da ein Vereinsbrief rechtlich keine wirksame Kündigung ist (Fund 2.1).
  2. **Eigenkündigung durch den Unterpächter:** Das Modell trennt nicht zwischen Kündigung durch den Generalpächter (nur aus wichtigen Gründen, § 12 Abs 2) und Kündigung durch den Unterpächter selbst (ohne wichtigen Grund, aber an Termine und Frist des § 12 Abs 1 gebunden).
  3. **Einzelpachtverträge (§ 18 KlGG):** Außerhalb von Kleingartenanlagen häufig; in `Begriff.lean` und `Pachtzins.lean` erwähnt, im Kündigungsmodul aber unmodelliert (dort ehrlich unter `## Nicht modelliert` genannt).
  4. **Tod eines gemeinsamen Unterpächters (§ 15 Abs 1a KlGG):** Bei Ehegatten oder Lebensgefährten als gemeinsamen Unterpächtern setzt der Überlebende den Vertrag *automatisch* fort (ohne 2-Monats-Erklärung); unter `## Nicht modelliert` genannt, für `frage_tod_unterpaechter` aber ein typischer Alltagsfall.
  5. **Weiterverpachtungsverbot (§ 3 Abs 3 KlGG) und Nichtverwendung länger als ein Jahr (§ 12 Abs 2 lit d KlGG):** Im Dateikopf zitiert, aber nicht als eigene Prüfregeln modelliert.

Funde: Klasse 1: 0, Klasse 2: 2, Klasse 3: 10, Klasse 4: 5

## Erledigung

| Fund | Erledigung |
|---|---|
| 2.1 Kündigung „mit Brief“ | Frage `frage_kuendigung_termin` umformuliert (gerichtliche Kündigung); `## Nicht modelliert` nennt § 12 Abs 5 mit § 7 Abs 1 |
| 2.2 Gesamtfläche 0 | `betragZulaessig` verlangt `0 < gesamtFlaecheM2`; Beweis angepasst; Rundung als abgerundete ganze Cent beschrieben |
| 3.1 „frühester“ Termin | Umbenannt in `terminNachFrist`, Docstring sagt: Minimalität nicht bewiesen |
| 3.2 Hypothese | `entschaedigung_nicht_bei_verschulden` ohne Hypothese, für alle sechs Gründe bewiesen |
| 3.3 Einigungsvorbehalt, „unter diesen“ | In `## Nicht modelliert` und Befund aufgenommen (Lesart) |
| 3.4 Wahlkind | Lesart geändert: Wahlkind wie Kind (Rang 2); Satz um Wahlkind erweitert; im Kopf als Lesart ausgewiesen |
| 3.5 Eigentümer in § 15 Abs 3 | Parameter `eigentuemer` in `eintrittMoeglich`, Beispiel ergänzt |
| 3.6 Zahlung durch Unterpächter | Docstring von `kuendigungAufzuheben`: `bezahltVorSchluss` umfasst die Zahlung der Unterpächter |
| 3.7 RS0130823 | In `## Rechtsprechung` von `KlGG/Begriff.lean` mit ECLI und Wortlaut aufgenommen |
| 3.8 Befund § 3 | `weiterer_nie_bei_bestand` deckt jetzt auch den Eigentümer; Ehegatte als bloßer Eigentümer bleibt Lesart (Wortlaut „dies gilt auch für den Eigentümer“ nennt nur den Eigentümer) |
| 3.9 Mahnung | Fälligkeit, Einschreiben, Zugang unter `## Nicht modelliert`; Fristbeginn bleibt als Lesart markiert |
| 3.10 Frage Tod | Satz zum Vorzug aus der Antwort entfernt, Hinweis auf § 15 Abs 1a |
| 4.1 Satz | „Satz 3“ |
| 4.2 Vorausschau | Zählweise (Beginn eingeschlossen) im Docstring begründet, Jahr des Beginns geprüft (`beginn.jahr == jahr`) |
| 4.3 Rundung | siehe 2.2 |
| 4.4 `befristet_teilmenge` | als *ausgewiesen* gekennzeichnet |
| 4.5 Beispiele | `ausnahme_betrieb_wohnung`, Quartalstermin 30. Juni beidseitig ergänzt |
