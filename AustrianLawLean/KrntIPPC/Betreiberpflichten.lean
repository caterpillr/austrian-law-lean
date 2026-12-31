import AustrianLawLean.Grundlagen.Fristende

/-!
# Kärntner IPPC-Anlagengesetz: Überwachung und Umweltinspektionen (§§ 5 und 9)

Kärntner IPPC-Anlagengesetz (Ktn. IPPC-AnlG), Gesetzesnummer 20000115, RIS, Landesrecht Kärnten, Fassung vom
29. Dezember 2026. Quelle: RIS, CC BY 4.0.

Fassung: § 5 (`LKT40015711`), seit 1. August 2021; § 9 (`LKT40009749`), seit 11. Jänner 2014.

Zitate:
* § 5 Abs 3 lit da: „muss mindestens alle zehn Jahre durchgeführt werden“; „es sei denn, diese Überwachung erfolgt anhand einer systematischen
  Beurteilung des Verschmutzungsrisikos“
* § 5 Abs 3 lit h: „mindestens jedoch einmal jährlich“
* § 9 Abs 4: „darf ein Jahr bei Anlagen der höchsten Risikostufe und drei Jahre bei Anlagen der niedrigsten Risikostufe nicht überschreiten.“;
  „hat innerhalb der nächsten sechs Monate nach dieser Inspektion eine zusätzliche Vor-Ort-Besichtigung zu erfolgen.“
* § 9 Abs 7: „binnen zwei Monaten nach der Vor-Ort-Besichtigung zu übermitteln“; „binnen vier Monaten nach der Vor-Ort-Besichtigung“

Keine Rechtsauskunft. Siehe README.

## Geltungsbeginn

Für Stichtage (Tag der letzten Untersuchung, Meldung oder Besichtigung) vor dem 1. August 2021 (§ 5) bzw. 11. Jänner 2014 (§ 9) antworten die
Funktionen mit `none`.

## Frühjahr 2020

Die COVID-19-Sondergesetze (Fristen zwischen 22. März und 30. April 2020) sind nicht berücksichtigt: Die Höchstabstände der Besichtigungen (§ 9, seit
2014) sind Pflichten der Behörde in der Sache, keine Fristen in einem anhängigen Verfahren (Lesart, nicht geprüft).

## Lesarten

* Die Funktionen setzen voraus, dass die Anlage unter das Gesetz fällt (`KrntIPPC.Geltung.anlageErfasst`).
* Fällt das Ende eines Abstands auf einen freien Tag, ist offen, ob er auf den nächsten Werktag rückt (dazwischen `offen`).
* Für Risikostufen dazwischen: bis ein Jahr sicher, über drei Jahre ausgeschlossen, sonst `offen`.

## Rechtsprechung

Keine Entscheidung zu §§ 5 und 9 Ktn. IPPC-AnlG gefunden.

## Befunde

* Die zehn Jahre für die Bodenüberwachung entfallen bei systematischer Risikobeurteilung; das Modell nennt dann keine Grenze
  (`bodenueberwachung_bei_risikobeurteilung`).

## Nicht modelliert

* Der übrige Bescheidinhalt (§ 5 Abs 3), der Umweltinspektionsplan (§ 9 Abs 2, 3), die Risikobeurteilung (Abs 5), nicht routinemäßige Inspektionen.

@nicht-modelliert 20000115/p9/abs1, 20000115/p9/abs2, 20000115/p9/abs3, 20000115/p9/abs5, 20000115/p9/abs6: Grundsatz, Plan, Kriterien und Befugnisse ohne berechenbare Frist.
-/
-- Modultabelle: §§ 5, 9 Ktn. IPPC-Anlagengesetz (Boden alle zehn Jahre, Meldung jährlich, Besichtigung alle ein bis drei Jahre, Berichtsfristen) | `KrntIPPC.Betreiberpflichten.bodenueberwachung_bei_risikobeurteilung`

namespace AustrianLawLean.KrntIPPC.Betreiberpflichten

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (rechtzeitigMitOderOhneVerschiebung)

/-- Fassung des § 5 seit 1. August 2021. -/
def geltungsbeginn : Datum := ⟨2021, 8, 1⟩

/-- Fassung des § 9 seit 11. Jänner 2014. -/
def inspektionSeit : Datum := ⟨2014, 1, 11⟩

/-- Ist die nächste Bodenuntersuchung am Tag `naechste` mit den Mindestabständen vereinbar? Spätestens zehn Jahre nach der letzten, außer die
Überwachung richtet sich nach einer systematischen Beurteilung des Verschmutzungsrisikos (dann `offen`: die Grenze gilt nicht, eine andere nennt
das Gesetz nicht).

    @key 20000115/p5/abs3/litda -/
def bodenueberwachungRechtzeitig (letzte naechste : Datum) (systematischeBeurteilung : Wertung) : Option Wertung :=
  if Datum.lt letzte geltungsbeginn then none
  else
    let zehn := rechtzeitigMitOderOhneVerschiebung (Datum.plusJahre letzte 10) naechste
    some <| match systematischeBeurteilung, zehn with
      | .nein, w => w
      | _, .ja => .ja
      | _, _ => .offen

/-- Bei systematischer Beurteilung ist auch ein Abstand von elf Jahren nicht schon verboten. -/
theorem bodenueberwachung_bei_risikobeurteilung :
    bodenueberwachungRechtzeitig ⟨2022, 5, 2⟩ ⟨2033, 5, 2⟩ .nein = some .nein ∧
      bodenueberwachungRechtzeitig ⟨2022, 5, 2⟩ ⟨2033, 5, 2⟩ .ja = some .offen := by decide

/-- Daten an die Behörde: mindestens einmal jährlich.

    @key 20000115/p5/abs3/lith -/
def meldungRechtzeitig (letzte naechste : Datum) : Option Wertung :=
  if Datum.lt letzte geltungsbeginn then none
  else some (rechtzeitigMitOderOhneVerschiebung (Datum.plusJahre letzte 1) naechste)

/-- Risikostufe der Anlage nach der systematischen Beurteilung. -/
inductive Risikostufe where
  | hoechste
  | mittlere
  | niedrigste
  deriving DecidableEq, Repr

/-- Darf zwischen der letzten Vor-Ort-Besichtigung und der nächsten so viel Zeit liegen?

    @key 20000115/p9/abs4/satz1, 20000115/p9/abs4/satz2 -/
def abstandZulaessig (s : Risikostufe) (letzte naechste : Datum) : Option Wertung :=
  if Datum.lt letzte inspektionSeit then none
  else
    let ein := rechtzeitigMitOderOhneVerschiebung (Datum.plusJahre letzte 1) naechste
    let drei := rechtzeitigMitOderOhneVerschiebung (Datum.plusJahre letzte 3) naechste
    some <| match s with
      | .hoechste => ein
      | .niedrigste => drei
      | .mittlere =>
        match ein, drei with
        | .ja, _ => .ja
        | _, .nein => .nein
        | _, _ => .offen

/-- Zwei Jahre sind bei der höchsten Stufe zu lang, bei der niedrigsten nicht. -/
theorem abstand_nach_risikostufe :
    abstandZulaessig .hoechste ⟨2025, 6, 2⟩ ⟨2027, 6, 2⟩ = some .nein ∧
      abstandZulaessig .mittlere ⟨2025, 6, 2⟩ ⟨2027, 6, 2⟩ = some .offen ∧
      abstandZulaessig .niedrigste ⟨2025, 6, 2⟩ ⟨2027, 6, 2⟩ = some .ja := by decide

/-- Die zusätzliche Besichtigung nach einem schwerwiegenden Verstoß. -/
inductive Zusatzbesichtigung where
  /-- Kein schwerwiegender Verstoß: diese Bestimmung verlangt keine. -/
  | keinePflicht
  /-- Ob der Verstoß schwerwiegend ist, ist offen. -/
  | pflichtOffen
  /-- Sie ist vorgeschrieben; ist der Tag noch innerhalb der sechs Monate? -/
  | rechtzeitig (w : Wertung)
  deriving DecidableEq, Repr

/-- Zusätzliche Besichtigung am Tag `tag` innerhalb der nächsten sechs Monate nach der Inspektion, die den schwerwiegenden Verstoß gegen den
Bewilligungskonsens festgestellt hat. `none`: Stichtag vor der Fassung.

    @key 20000115/p9/abs4/satz3 -/
def zusatzbesichtigung (inspektion tag : Datum) (schwerwiegend : Wertung) : Option Zusatzbesichtigung :=
  if Datum.lt inspektion inspektionSeit then none
  else some <| match schwerwiegend with
    | .ja => .rechtzeitig (rechtzeitigMitOderOhneVerschiebung (Datum.plusMonate inspektion 6) tag)
    | .nein => .keinePflicht
    | .offen => .pflichtOffen

/-- Die beiden Berichtsfristen nach einer Vor-Ort-Besichtigung. -/
inductive Bericht where
  /-- Bericht an die Inhaberin oder den Inhaber (zwei Monate). -/
  | anBetreiber
  /-- Zusammenfassung im Internet (vier Monate). -/
  | veroeffentlichung
  deriving DecidableEq, Repr

/-- Ist der Bericht am Tag `tag` noch rechtzeitig (§ 9 Abs 7)? Ob ein freies Fristende die Frist der Behörde verschiebt, ist offen.

    @key 20000115/p9/abs7 -/
def berichtRechtzeitig (b : Bericht) (besichtigung tag : Datum) : Option Wertung :=
  if Datum.lt besichtigung inspektionSeit then none
  else
    let monate := match b with
      | .anBetreiber => 2
      | .veroeffentlichung => 4
    some (rechtzeitigMitOderOhneVerschiebung (Datum.plusMonate besichtigung monate) tag)

example : bodenueberwachungRechtzeitig ⟨2022, 5, 2⟩ ⟨2032, 5, 3⟩ .nein = some .offen := by decide
example : bodenueberwachungRechtzeitig ⟨2022, 5, 2⟩ ⟨2032, 5, 4⟩ .nein = some .nein := by decide
example : bodenueberwachungRechtzeitig ⟨2022, 5, 2⟩ ⟨2030, 5, 2⟩ .ja = some .ja := by decide
example : bodenueberwachungRechtzeitig ⟨2021, 7, 31⟩ ⟨2030, 5, 2⟩ .nein = none := by decide
example : meldungRechtzeitig ⟨2025, 6, 2⟩ ⟨2026, 6, 2⟩ = some .ja := by decide
example : meldungRechtzeitig ⟨2025, 6, 2⟩ ⟨2026, 6, 3⟩ = some .nein := by decide
example : abstandZulaessig .niedrigste ⟨2025, 6, 2⟩ ⟨2028, 6, 3⟩ = some .nein := by decide
example : abstandZulaessig .mittlere ⟨2025, 6, 2⟩ ⟨2026, 6, 2⟩ = some .ja := by decide
example : abstandZulaessig .mittlere ⟨2025, 6, 2⟩ ⟨2028, 6, 3⟩ = some .nein := by decide
example : abstandZulaessig .hoechste ⟨2014, 1, 10⟩ ⟨2014, 6, 1⟩ = none := by decide
/- 31. August 2026 plus sechs Monate: 28. Februar 2027 (Sonntag). -/
example : zusatzbesichtigung ⟨2026, 8, 31⟩ ⟨2027, 2, 28⟩ .ja = some (.rechtzeitig .ja) := by decide +kernel
example : zusatzbesichtigung ⟨2026, 8, 31⟩ ⟨2027, 3, 1⟩ .ja = some (.rechtzeitig .offen) := by decide +kernel
example : zusatzbesichtigung ⟨2026, 8, 31⟩ ⟨2027, 3, 2⟩ .ja = some (.rechtzeitig .nein) := by decide +kernel
example : zusatzbesichtigung ⟨2026, 8, 31⟩ ⟨2027, 3, 1⟩ .nein = some .keinePflicht := by decide +kernel
example : zusatzbesichtigung ⟨2026, 8, 31⟩ ⟨2027, 3, 1⟩ .offen = some .pflichtOffen := by decide +kernel
/- 31. Dezember 2025: Februarende; 30. April 2026 ist ein Donnerstag. -/
example : berichtRechtzeitig .anBetreiber ⟨2025, 12, 31⟩ ⟨2026, 3, 3⟩ = some .nein := by decide +kernel
example : berichtRechtzeitig .veroeffentlichung ⟨2025, 12, 31⟩ ⟨2026, 4, 30⟩ = some .ja := by decide +kernel
example : berichtRechtzeitig .veroeffentlichung ⟨2025, 12, 31⟩ ⟨2026, 5, 1⟩ = some .nein := by decide +kernel

end AustrianLawLean.KrntIPPC.Betreiberpflichten
