import AustrianLawLean.BUAG.Ueberbrueckungsgeld

/-!
# Bauarbeiter-Urlaubs- und Abfertigungsgesetz: Überbrückungsabgeltung und Kündigung (§§ 13m, 13n Abs 3 bis 5, 13q BUAG)

Fassung: RIS, geltende Fassung am 27. Dezember 2026, CC BY 4.0. BUAG (Gesetzesnummer 10008275), § 13m (`NOR40244527`), § 13n (`NOR40232189`), § 13q (`NOR40185936`), § 19 (`NOR40279652`).

Zitate:
* **§ 13m Abs 1 BUAG:** „eine einmalige Überbrückungsabgeltung in der Höhe von 50 % des sonst zustehenden Überbrückungsgeldes.“
* **§ 13m Abs 2 BUAG:** „eine einmalige Überbrückungsabgeltung in der Höhe von 30 % des sonst dem Arbeitnehmer zustehenden Überbrückungsgeldes.“ „Die Überbrückungsabgeltung steht nicht zu, wenn der Arbeitgeber innerhalb der letzten fünf Jahre vor Antragstellung wiederholt wegen Verstoßes gegen sozialversicherungsrechtliche Meldepflichten gemäß § 33 Allgemeines Sozialversicherungsgesetz bestraft wurde.“
* **§ 13m Abs 3 BUAG:** „gebührt eine Abgeltung in der Höhe von 50 % des fiktiv zustehenden Überbrückungsgeldes für den Zeitraum des § 13l Abs. 3“
* **§ 13n Abs 3 BUAG:** „in der Höhe von 30 % des sonst zustehenden Überbrückungsgeldes, der des Arbeitgebers gemäß § 13m Abs. 2 in der Höhe von 15 % des sonst dem Arbeitnehmer zustehenden Überbrückungsgeldes.“
* **§ 13n Abs 4 BUAG:** „nur binnen zwölf Monaten nach Antritt der Alterspension (Alters-, Korridor- oder Schwerarbeitspension) des Arbeitnehmers oder binnen zwölf Monaten nach Bezugsbeginn von Sonderruhegeld gestellt werden.“
* **§ 13n Abs 5 BUAG:** „kann vom Arbeitnehmer innerhalb von 12 Monaten nach Zuerkennung der Invaliditätspension gestellt werden“
* **§ 13q Abs 1 BUAG:** „gilt das Arbeitsverhältnis, das diesem Bundesgesetz unterliegt, mit dem dem tatsächlichen Beginn des Überbrückungsgeldbezugs vorangehenden Tag als durch Kündigung des Arbeitnehmers beendet, sofern das Arbeitsverhältnis nicht zu einem früheren Zeitpunkt gelöst wird.“

* **§ 19 Abs 9 BUAG:** „Die Überbrückungsabgeltung nach § 13m Abs. 1 und 2 ist um jenes Ausmaß zu reduzieren, das dem Ausmaß der Herabsetzung der Normalarbeitszeit entspricht.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Geltungsbeginn

Die Abgeltung nach § 13m gebührt Arbeitnehmern (und für sie) ab dem Geburtsjahrgang 1957 (§ 40 Abs 25). Die Sätze 50 und 30 Prozent stehen seit 1. April 2021 (`NOR40232188`); davor waren es 35 und 20 Prozent (`NOR40194417`), das Modell gibt dort `none`. § 13n Abs 4 und 5 mit zwölf Monaten und Sonderruhegeld gilt seit 1. April 2021 (die Vorfassung `NOR40185921` ließ sechs Monate zu). § 13q gilt für Antragstellungen nach dem 31. Dezember 2016 (§ 40 Abs 32). § 13m Abs 3 in der Fassung
BGBl. I Nr. 73/2022 verlangt nicht mehr, dass die Berufsunfähigkeit vor dem 58. Lebensjahr eintrat; Anträge vor dessen Inkrafttreten richten sich nach der Vorfassung (§ 40 Abs 48), das Modell beantwortet sie nicht: `invaliditaetsAbgeltungCent` nimmt den Tag der Antragstellung (ab 11. Juni 2022). Die Kürzung nach § 19 Abs 9 gilt seit 1. Jänner 2018 (§ 40 Abs 34).

## Rechtsprechung

Abgefragt am 27. Dezember 2026: `ris.py judikatur "BUAG §13m"` (Justiz und VwGH), `"BUAG §13n"` und `"BUAG §13q"` (Justiz): kein Treffer.

## Annahmen (Lesart)

* **Grundbetrag:** ‚sonst zustehendes Überbrückungsgeld‘ ist der Monatsbetrag (§ 13l Abs 2) mal die Zahl der Monate, für die es nicht beansprucht oder unterbrochen wird; die Zahl der Monate ist Eingabe, höchstens 18.
* **Verspätete Meldung (§ 13n Abs 3):** Die Prozentsätze 30 und 15 treten an die Stelle von 50 und 30 (dass es dieselbe Abgeltung mit kleinerem Satz ist, folgt aus dem Verweis auf § 13m Abs 1 und 2).
* **Kürzung (§ 19 Abs 9):** Bei einer Vereinbarung nach § 19 Abs 8 (Herabsetzung der Normalarbeitszeit auf 50 bis 80 Prozent) wird die ganze Abgeltung um den Prozentsatz der Herabsetzung gekürzt; ob nur der auf die Zeit der Herabsetzung entfallende Teil gemeint ist, sagt der Wortlaut nicht.
* **Wiederholt bestraft:** mindestens zwei Strafen in fünf Jahren.
* **Zeitraum in § 13m Abs 3:** Ob „Zeitraum des § 13l Abs. 3“ die zwölf Monate des Wortlauts oder die 18 der Verordnung meint, die nur ‚abweichend von § 13l Abs. 3‘ anordnet, ist offen; `invaliditaetsAbgeltungCent` gibt beide Lesarten.

## Befunde

* Arbeitnehmer und Arbeitgeber bekommen zusammen 80% des sonst zustehenden Betrags, bei verspäteter Meldung einer Verschiebung 45% (`summe_beider_anteile`, `verspaetet_weniger`).
* § 13m Abs 3 lässt sich auf zwei Arten lesen: Die Verordnung ändert die Höchstdauer ‚abweichend von § 13l Abs. 3‘, § 13m Abs 3 verweist auf den „Zeitraum des § 13l Abs. 3“; der Unterschied ist das Anderthalbfache (`lesarten_invaliditaet`).

## Nicht modelliert

* § 13m Abs 4 (Verordnung zur Höhe), die Verrechnung mit offenen Zuschlagsforderungen, die Auskunft der Bezirksverwaltungsbehörde, § 13q Abs 2 (Anfechtung einer Arbeitgeberkündigung mit § 105 Abs 5 ArbVG).
* Die Antragsfristen verschieben einen freien letzten Tag nach § 903 Satz 3 ABGB (`Regel.zivilrecht`): Anwendung, keine Entscheidung.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 13m, 13n, 13q BUAG (Überbrückungsabgeltung samt Kürzung nach § 19 Abs 9 für Arbeitnehmer und Arbeitgeber, Invalidität, Antragsfristen, Kündigungsfiktion) | `summe_beider_anteile`, `verspaetet_weniger`, `lesarten_invaliditaet`, `kuerzung_hoechstens_buag`

namespace AustrianLawLean.BUAG.UeberbrueckungsAbgeltung

open AustrianLawLean.BUAG.Ueberbrueckungsgeld
open AustrianLawLean.AVG.Fristen (Datum Tag tagNr)
open AustrianLawLean.Grundlagen.Fristende (Fristkalender Regel argKalender)
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- Wer die Abgeltung nach § 13m Abs 1 oder 2 bekommt. -/
inductive Empfaenger where
  /-- Der Arbeitnehmer (§ 13m Abs 1). -/
  | arbeitnehmer
  /-- Der Arbeitgeber (§ 13m Abs 2). -/
  | arbeitgeber
  deriving DecidableEq, Repr

/-- § 13m Abs 1 und 2, § 13n Abs 3 und 3a: Der Prozentsatz; `verspaetet` heißt, die Verschiebung des Beginns oder die Unterbrechung des Bezugs wurde nicht fristgerecht gemeldet (Abs 3a letzter Satz: Abs 3 dritter Satz gilt sinngemäß). -/
def prozent (e : Empfaenger) (verspaetet : Bool) : Nat :=
  match e, verspaetet with
  | .arbeitnehmer, false => 50
  | .arbeitnehmer, true => 30
  | .arbeitgeber, false => 30
  | .arbeitgeber, true => 15

/-- § 19 Abs 9: Die um `herabsetzung` Prozent gekürzte Abgeltung (0 ohne Vereinbarung nach § 19 Abs 8), kaufmännisch gerundet. -/
def kuerzung (betragCent herabsetzung : Nat) : Nat := (2 * (betragCent * (100 - herabsetzung)) + 100) / 200

/-- § 19 Abs 9: Die Kürzung erhöht nie den Betrag. -/
theorem kuerzung_hoechstens_buag (b h : Nat) : kuerzung b h ≤ b := by
  unfold kuerzung
  have h1 : b * (100 - h) ≤ b * 100 := Nat.mul_le_mul_left _ (Nat.sub_le _ _)
  omega

/-- § 13m Abs 1 und 2 mit § 40 Abs 25: Die Abgeltung in Cent für `monate` nicht bezogene Monate (höchstens 18). `anspruchstag` ist der Antritt der Alterspension oder der Beginn des Sonderruhegelds; `none` davor vor dem 1. April 2021 (damals 35 und 20 Prozent) und für Jahrgänge vor 1957.
    Die Voraussetzungen des Abs 1 (BUAG-Arbeitsverhältnis, § 13l Abs 1, kein Bezug in diesen Monaten) sind angenommen. Der Arbeitgeber bekommt nichts, wenn er in den letzten fünf Jahren mindestens zweimal wegen § 33 ASVG bestraft wurde (`strafen`). -/
def abgeltungCent (anspruchstag : Datum) (geburtsjahr monatsbetrag monate strafen : Nat) (e : Empfaenger) (verspaetet : Bool) : Option Nat :=
  if AustrianLawLean.Grundlagen.Datum.lt anspruchstag giltAb || geburtsjahr < 1957 then none
  else if e = .arbeitgeber ∧ 2 ≤ strafen then some 0
  else some ((2 * (monatsbetrag * min monate 18 * prozent e verspaetet) + 100) / 200)

/-- Befund (§ 13m): Beide Anteile zusammen sind 80 Prozent, verspätet 45. -/
theorem summe_beider_anteile : ∀ v : Bool, prozent .arbeitnehmer v + prozent .arbeitgeber v = if v then 45 else 80 := by
  decide

/-- Befund (§ 13n Abs 3): Eine verspätete Meldung bringt nie mehr. -/
theorem verspaetet_weniger (e : Empfaenger) : prozent e true < prozent e false := by
  cases e <;> decide

/-- Beispiele (Grenzen): Pensionsantritt 1. Juli 2026, 3 051 Euro im Monat, zwölf Monate nicht bezogen: Arbeitnehmer 18 306 Euro, Arbeitgeber 10 983,60 Euro; verspätet 10 983,60 und 5 491,80; mehr als 18 Monate zählen nicht; ein Arbeitgeber mit zwei Strafen bekommt nichts, mit einer die volle Abgeltung; Jahrgang 1956 und ein Pensionsantritt am 31. März 2021 werden nicht beantwortet. -/
theorem beispiel_abgeltung :
    abgeltungCent ⟨2026, 7, 1⟩ 1964 305100 12 0 .arbeitnehmer false = some 1830600 ∧ abgeltungCent ⟨2026, 7, 1⟩ 1964 305100 12 0 .arbeitgeber false = some 1098360 ∧
    abgeltungCent ⟨2026, 7, 1⟩ 1964 305100 12 0 .arbeitnehmer true = some 1098360 ∧ abgeltungCent ⟨2026, 7, 1⟩ 1964 305100 12 0 .arbeitgeber true = some 549180 ∧
    abgeltungCent ⟨2026, 7, 1⟩ 1964 305100 30 0 .arbeitnehmer false = abgeltungCent ⟨2026, 7, 1⟩ 1964 305100 18 0 .arbeitnehmer false ∧
    abgeltungCent ⟨2026, 7, 1⟩ 1964 305100 12 2 .arbeitgeber false = some 0 ∧ abgeltungCent ⟨2026, 7, 1⟩ 1964 305100 12 1 .arbeitgeber false = some 1098360 ∧
    abgeltungCent ⟨2026, 7, 1⟩ 1964 305100 12 2 .arbeitnehmer false = some 1830600 ∧ abgeltungCent ⟨2026, 7, 1⟩ 1956 305100 12 0 .arbeitnehmer false = none ∧
    abgeltungCent ⟨2026, 7, 1⟩ 1957 305100 12 0 .arbeitnehmer false = some 1830600 ∧ abgeltungCent ⟨2021, 3, 31⟩ 1957 305100 12 0 .arbeitnehmer false = none ∧
    abgeltungCent ⟨2021, 4, 1⟩ 1957 305100 12 0 .arbeitnehmer false = some 1830600 := by
  decide

/-- Beispiele (§ 19 Abs 9): Bei einer Herabsetzung der Normalarbeitszeit um 40 Prozent bleiben von 18 306 Euro 10 983,60 Euro, ohne Vereinbarung alles. -/
theorem beispiel_kuerzung_buag : kuerzung 1830600 40 = 1098360 ∧ kuerzung 1830600 0 = 1830600 := by
  decide

/-! ## § 13m Abs 3: Invaliditätspension -/

/-- Die beiden Lesarten zum Zeitraum des § 13l Abs 3 in § 13m Abs 3. -/
inductive Zeitraum where
  /-- Zwölf Monate nach dem Wortlaut des § 13l Abs 3. -/
  | wortlaut
  /-- 18 Monate nach der Verordnung. -/
  | verordnung
  deriving DecidableEq, Repr

/-- Inkrafttreten des § 13m Abs 3 in der Fassung BGBl. I Nr. 73/2022 (§ 40 Abs 48: der Tag nach der Kundmachung; Inkrafttretensdatum von `NOR40244527`). -/
def giltAbInvaliditaet : Datum := ⟨2022, 6, 11⟩

/-- § 13m Abs 3: Abgeltung bei dauernder Invaliditätspension: 50% des fiktiven Betrags über den Zeitraum des § 13l Abs 3, wenn mindestens 520 Beschäftigungswochen nach dem 40. Lebensjahr vorliegen (Abs 1 Z 1); `none` für Anträge vor dem 11. Juni 2022 (§ 40 Abs 48) und für Jahrgänge vor 1957 (§ 40 Abs 25 nennt § 13m im Ganzen: Lesart für den später eingefügten Abs 3). -/
def invaliditaetsAbgeltungCent (geburtsjahr wochenNach40 monatsbetrag : Nat) (antragstellung : Datum) (dauerhaft : Bool) (z : Zeitraum) : Option Nat :=
  if AustrianLawLean.Grundlagen.Datum.lt antragstellung giltAbInvaliditaet || geburtsjahr < 1957 then none
  else some (if 520 ≤ wochenNach40 && dauerhaft then (monatsbetrag * (if z = .wortlaut then 12 else 18) + 1) / 2 else 0)

/-- Befund (Lesarten): Die Verordnungslesart bringt das Anderthalbfache; das Ergebnis hängt an ihr. -/
theorem lesarten_invaliditaet :
    invaliditaetsAbgeltungCent 1964 520 305100 ⟨2026, 3, 2⟩ true .wortlaut = some 1830600 ∧ invaliditaetsAbgeltungCent 1964 520 305100 ⟨2026, 3, 2⟩ true .verordnung = some 2745900 ∧
    invaliditaetsAbgeltungCent 1964 519 305100 ⟨2026, 3, 2⟩ true .wortlaut = some 0 ∧ invaliditaetsAbgeltungCent 1964 520 305100 ⟨2022, 6, 11⟩ false .wortlaut = some 0 ∧ invaliditaetsAbgeltungCent 1964 520 305100 ⟨2022, 6, 10⟩ true .wortlaut = none ∧
    invaliditaetsAbgeltungCent 1956 520 305100 ⟨2026, 3, 2⟩ true .wortlaut = none := by
  decide

/-! ## § 13n Abs 4 und 5: Antragsfristen -/

/-- § 13n Abs 4 und 5: Ist der Anspruch durch den Antrag am Tag `eingang` gewahrt, zwölf Monate ab `anlass` (Antritt der Pension, Beginn des Sonderruhegelds oder Zuerkennung der Invaliditätspension)? Hat bei Abs 4 der andere Teil (Arbeitnehmer oder Arbeitgeber) rechtzeitig beantragt (`andererRechtzeitig`), gewährt die Kasse unabhängig von einem eigenen Antrag (Abs 4 letzter Satz); für Abs 5 ist `false` zu setzen. `none` für Anlässe vor dem 1. April 2021 (Vorfassung). -/
def antragFristWertung (anlass eingang : Datum) (andererRechtzeitig : Bool) (k : Fristkalender := argKalender) : Option Wertung :=
  if AustrianLawLean.Grundlagen.Datum.lt anlass giltAb || !zaehlbar eingang then none
  else if andererRechtzeitig then some .ja
  else some ((Regel.zivilrecht.ende k (AustrianLawLean.Grundlagen.Datum.plusJahre anlass 1).toTag).rechtzeitig eingang.toTag)

/-- Beispiele: Pensionsantritt 1. Juli 2025: die Frist läuft bis 1. Juli 2026 (Mittwoch). Antritt 1. Mai 2025: Ende am 1. Mai 2026 (Feiertag, Freitag), verschoben auf Montag, 4. Mai. Hat der andere Teil rechtzeitig beantragt, schadet die eigene Verspätung nicht. -/
theorem beispiel_antragFrist :
    antragFristWertung ⟨2025, 7, 1⟩ ⟨2026, 7, 1⟩ false = some .ja ∧ antragFristWertung ⟨2025, 7, 1⟩ ⟨2026, 7, 2⟩ false = some .nein ∧
    antragFristWertung ⟨2025, 7, 1⟩ ⟨2026, 7, 2⟩ true = some .ja ∧
    antragFristWertung ⟨2025, 5, 1⟩ ⟨2026, 5, 4⟩ false = some .ja ∧ antragFristWertung ⟨2025, 5, 1⟩ ⟨2026, 5, 5⟩ false = some .nein ∧
    antragFristWertung ⟨2021, 3, 31⟩ ⟨2021, 6, 1⟩ false = none := by
  decide +kernel

/-! ## § 13q: Ende des Arbeitsverhältnisses -/

/-- § 13q Abs 1: Der letzte Tag des Arbeitsverhältnisses (als Tageszahl): der Tag vor dem tatsächlichen Beginn des Bezugs, außer es wird früher gelöst (`fruehereLoesung`). `none` für Anträge bis 31. Dezember 2016. -/
def letzterArbeitstag (antragstellung tatsaechlicherBeginn : Datum) (fruehereLoesung : Option Tag) : Option Tag :=
  if AustrianLawLean.Grundlagen.Datum.lt antragstellung ⟨2017, 1, 1⟩ || !zaehlbar tatsaechlicherBeginn then none
  else
    let fiktiv := tatsaechlicherBeginn.toTag - 1
    some (match fruehereLoesung with
      | some t => min t fiktiv
      | none => fiktiv)

/-- § 13q Abs 1: Eine spätere Lösung verlängert das Arbeitsverhältnis nicht. -/
theorem ende_nie_nach_beginn (a b : Datum) (f : Option Tag) (t : Tag) (h : letzterArbeitstag a b f = some t) : t ≤ b.toTag - 1 := by
  unfold letzterArbeitstag at h
  split at h
  · simp at h
  · cases f with
    | none => exact Option.some.inj h ▸ Nat.le_refl _
    | some x => exact Option.some.inj h ▸ Nat.min_le_right _ _

/-- Beispiele: Antrag am 2. März 2026, Beginn 10. Juni 2026: das Arbeitsverhältnis endet am 9. Juni; eine frühere Lösung am 31. Mai bleibt. -/
theorem beispiel_kuendigung_buag :
    letzterArbeitstag ⟨2026, 3, 2⟩ ⟨2026, 6, 10⟩ none = some (tagNr 2026 6 9) ∧
    letzterArbeitstag ⟨2026, 3, 2⟩ ⟨2026, 6, 10⟩ (some (tagNr 2026 5 31)) = some (tagNr 2026 5 31) ∧
    letzterArbeitstag ⟨2016, 12, 31⟩ ⟨2017, 6, 1⟩ none = none := by
  decide +kernel

end AustrianLawLean.BUAG.UeberbrueckungsAbgeltung
