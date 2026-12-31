import AustrianLawLean.BgldIPPC.Aenderung

/-!
# Bgld. IPPC-Anlagengesetz: Wiederkehrende Überprüfung und Umweltinspektionen (§§ 7, 9 und 9a)

Burgenländisches IPPC-Anlagen-, SEVESO III-Betriebe- und Umweltinformationsgesetz (Bgld. IAG), Gesetzesnummer 20000607,
RIS, Landesrecht Burgenland, Fassung vom 29. Dezember 2026. Quelle: RIS, CC BY 4.0.

Fassung: § 7 (`LBG40023565`), § 9 (`LBG40023567`) und § 9a (`LBG40023568`), seit 27. April 2021.

Zitate:
* § 7 Abs 2 Z 4: „mindestens alle fünf Jahre für das Grundwasser und mindestens alle zehn Jahre für den Boden“
* § 9 Abs 3: „in Abständen von höchstens fünf Jahren“; „Die Fristen für die Überprüfungen können im Genehmigungsbescheid durch die Behörde
  verkürzt oder verlängert werden.“
* § 9a Abs 4: „darf ein Jahr bei Anlagen der höchsten Risikostufe und drei Jahre bei Anlagen der niedrigsten Risikostufe nicht
  überschreiten.“; „so hat innerhalb der nächsten sechs Monate nach dieser Inspektion eine zusätzliche Vor-Ort-Besichtigung zu erfolgen.“
* § 9a Abs 7: „binnen zwei Monaten nach der Vor-Ort-Besichtigung zu übermitteln“; „binnen vier Monaten nach der Vor-Ort-Besichtigung“

Keine Rechtsauskunft. Siehe README.

## Geltungsbeginn

Fassung seit 27. April 2021; für frühere Besichtigungen und Überprüfungen (Stichtag ist der Tag der letzten) antworten die Funktionen mit `none`.

## Lesarten

* Die Funktionen setzen voraus, dass die Anlage unter das Gesetz fällt (`BgldIPPC.Geltung.anlageErfasst`).
* Fällt das Ende eines Abstands auf einen freien Tag, ist offen, ob er auf den nächsten Werktag rückt (dazwischen `offen`).
* Für Risikostufen zwischen der höchsten und der niedrigsten nennt das Gesetz nur, dass sich der Abstand nach der Beurteilung richtet: bis ein Jahr
  ist jedenfalls zulässig, über drei Jahre nicht (Lesart: die Grenze der niedrigsten Stufe ist die weiteste), dazwischen `offen`.

## Rechtsprechung

Keine Entscheidung zu diesen Bestimmungen gefunden.

## Befunde

* Der Bescheid kann die Fünfjahresfrist der Überprüfung in beide Richtungen ändern (`bescheid_aendert_die_frist`).

## Nicht modelliert

* Der Umweltinspektionsplan (§ 9a Abs 2, 3), die Risikobeurteilung (Abs 5), die nicht routinemäßigen Inspektionen (Abs 6) und Abs 8.
* Wer prüfen darf (akkreditierte Stellen, Ziviltechniker, Gewerbetreibende).

@nicht-modelliert 20000607/p9a@LBG40023568/abs1, 20000607/p9a@LBG40023568/abs2, 20000607/p9a@LBG40023568/abs3, 20000607/p9a@LBG40023568/abs5, 20000607/p9a@LBG40023568/abs6, 20000607/p9a@LBG40023568/abs8: Grundsatz, Plan, Kriterien und Befugnisse ohne berechenbare Frist.
-/
-- Modultabelle: §§ 7, 9, 9a Bgld. IPPC-Anlagengesetz (Überwachung von Grundwasser und Boden, Fertigstellungsanzeige, Überprüfung alle fünf Jahre, Vor-Ort-Besichtigung alle ein bis drei Jahre, Zusatzbesichtigung, Berichtsfristen) | `BgldIPPC.Betreiberpflichten.bescheid_aendert_die_frist`

namespace AustrianLawLean.BgldIPPC.Betreiberpflichten

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (rechtzeitigMitOderOhneVerschiebung)

/-- Fassung der §§ 9 und 9a seit 27. April 2021. -/
def geltungsbeginn : Datum := ⟨2021, 4, 27⟩

/-- Ist die nächste Überprüfung am Tag `naechste` noch rechtzeitig, wenn die letzte am Tag `letzte` war? Höchstens fünf Jahre, oder die im
Genehmigungsbescheid festgelegte Frist (in Monaten).

    @key 20000607/p9@LBG40023567/abs3 -/
def ueberpruefungRechtzeitig (letzte naechste : Datum) (bescheidMonate : Option Nat) : Option Wertung :=
  if Datum.lt letzte geltungsbeginn then none
  else some (rechtzeitigMitOderOhneVerschiebung (Datum.plusMonate letzte (bescheidMonate.getD 60)) naechste)

/-- Der Bescheid ändert die Frist in beide Richtungen: Mit sieben Jahren ist eine Überprüfung nach sechs Jahren rechtzeitig, die sonst verspätet
wäre; mit drei Jahren ist eine nach vier Jahren verspätet, die sonst rechtzeitig wäre. -/
theorem bescheid_aendert_die_frist :
    ueberpruefungRechtzeitig ⟨2025, 6, 2⟩ ⟨2031, 6, 2⟩ (some 84) = some .ja ∧
      ueberpruefungRechtzeitig ⟨2025, 6, 2⟩ ⟨2031, 6, 2⟩ none = some .nein ∧
      ueberpruefungRechtzeitig ⟨2025, 6, 2⟩ ⟨2029, 6, 4⟩ (some 36) = some .nein ∧
      ueberpruefungRechtzeitig ⟨2025, 6, 2⟩ ⟨2029, 6, 4⟩ none = some .ja := by decide

/-- Was nach § 7 Abs 2 Z 4 wiederkehrend überwacht wird. -/
inductive Medium where
  | grundwasser
  | boden
  deriving DecidableEq, Repr

/-- Ist die nächste Überwachung am Tag `naechste` mit den Mindestabständen der Genehmigungsauflage vereinbar (Grundwasser alle fünf, Boden alle
zehn Jahre)? Richtet sich die Überwachung nach einer systematischen Beurteilung des Verschmutzungsrisikos, gilt die Grenze nicht (`offen`).

    @key 20000607/p7@LBG40023565/abs2/z4 -/
def ueberwachungRechtzeitig (m : Medium) (letzte naechste : Datum) (systematischeBeurteilung : Wertung) : Option Wertung :=
  if Datum.lt letzte geltungsbeginn then none
  else
    let jahre := match m with
      | .grundwasser => 5
      | .boden => 10
    let grenze := rechtzeitigMitOderOhneVerschiebung (Datum.plusJahre letzte jahre) naechste
    some <| match systematischeBeurteilung, grenze with
      | .nein, w => w
      | _, .ja => .ja
      | _, _ => .offen

/-- Sechs Jahre Abstand sind beim Grundwasser zu lang, beim Boden nicht. -/
theorem grundwasser_oefter_als_boden :
    ueberwachungRechtzeitig .grundwasser ⟨2022, 5, 2⟩ ⟨2028, 5, 2⟩ .nein = some .nein ∧
      ueberwachungRechtzeitig .boden ⟨2022, 5, 2⟩ ⟨2028, 5, 2⟩ .nein = some .ja := by decide

/-- Daten an die Behörde: mindestens jährlich.

    @key 20000607/p7@LBG40023565/abs2a -/
def meldungRechtzeitig (letzte naechste : Datum) : Option Wertung :=
  if Datum.lt letzte geltungsbeginn then none
  else some (rechtzeitigMitOderOhneVerschiebung (Datum.plusJahre letzte 1) naechste)

/-- Ist die Anzeige der Fertigstellung am Tag `anzeige` vor der Inbetriebnahme am Tag `inbetriebnahme`? Am selben Tag ist offen (das Gesetz
rechnet keine Uhrzeit).

    @key 20000607/p7@LBG40023565/abs5/satz1 -/
def fertigstellungRechtzeitig (inbetriebnahme anzeige : Datum) : Option Wertung :=
  if Datum.lt inbetriebnahme geltungsbeginn then none
  else some (if Datum.lt anzeige inbetriebnahme then .ja else if Datum.le anzeige inbetriebnahme then .offen else .nein)

/-- Risikostufe der Anlage nach der systematischen Beurteilung. -/
inductive Risikostufe where
  | hoechste
  | mittlere
  | niedrigste
  deriving DecidableEq, Repr

/-- Darf zwischen der letzten Vor-Ort-Besichtigung am Tag `letzte` und der nächsten am Tag `naechste` so viel Zeit liegen? Höchste Stufe ein
Jahr, niedrigste drei Jahre; dazwischen ist bis zu einem Jahr sicher, über drei Jahre ausgeschlossen, sonst offen.

    @key 20000607/p9a@LBG40023568/abs4/satz1, 20000607/p9a@LBG40023568/abs4/satz2 -/
def abstandZulaessig (s : Risikostufe) (letzte naechste : Datum) : Option Wertung :=
  if Datum.lt letzte geltungsbeginn then none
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

/-- Beispiel: Ein Abstand von zwei Jahren ist bei der höchsten Stufe zu lang, bei der niedrigsten zulässig, dazwischen offen. -/
theorem zwei_jahre_je_risikostufe :
    abstandZulaessig .hoechste ⟨2025, 6, 2⟩ ⟨2027, 6, 2⟩ = some .nein ∧
      abstandZulaessig .niedrigste ⟨2025, 6, 2⟩ ⟨2027, 6, 2⟩ = some .ja ∧
      abstandZulaessig .mittlere ⟨2025, 6, 2⟩ ⟨2027, 6, 2⟩ = some .offen := by decide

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

    @key 20000607/p9a@LBG40023568/abs4/satz3 -/
def zusatzbesichtigung (inspektion tag : Datum) (schwerwiegend : Wertung) : Option Zusatzbesichtigung :=
  if Datum.lt inspektion geltungsbeginn then none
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

/-- Ist der Bericht am Tag `tag` noch rechtzeitig (§ 9a Abs 7)? Ob ein freies Fristende die Frist der Behörde verschiebt, ist offen.

    @key 20000607/p9a@LBG40023568/abs7 -/
def berichtRechtzeitig (b : Bericht) (besichtigung tag : Datum) : Option Wertung :=
  if Datum.lt besichtigung geltungsbeginn then none
  else
    let monate := match b with
      | .anBetreiber => 2
      | .veroeffentlichung => 4
    some (rechtzeitigMitOderOhneVerschiebung (Datum.plusMonate besichtigung monate) tag)

example : ueberwachungRechtzeitig .boden ⟨2022, 5, 2⟩ ⟨2033, 5, 2⟩ .ja = some .offen := by decide
example : ueberwachungRechtzeitig .boden ⟨2021, 4, 26⟩ ⟨2026, 5, 2⟩ .nein = none := by decide
example : meldungRechtzeitig ⟨2025, 6, 2⟩ ⟨2026, 6, 3⟩ = some .nein := by decide
example : fertigstellungRechtzeitig ⟨2027, 5, 3⟩ ⟨2027, 5, 2⟩ = some .ja := by decide
example : fertigstellungRechtzeitig ⟨2027, 5, 3⟩ ⟨2027, 5, 3⟩ = some .offen := by decide
example : fertigstellungRechtzeitig ⟨2027, 5, 3⟩ ⟨2027, 5, 4⟩ = some .nein := by decide
example : ueberpruefungRechtzeitig ⟨2025, 6, 2⟩ ⟨2030, 6, 2⟩ none = some .ja := by decide
/- Der 2. Juni 2030 ist ein Sonntag: ob der Montag danach noch zählt, ist offen; der Dienstag ist zu spät. -/
example : ueberpruefungRechtzeitig ⟨2025, 6, 2⟩ ⟨2030, 6, 3⟩ none = some .offen := by decide
example : ueberpruefungRechtzeitig ⟨2025, 6, 2⟩ ⟨2030, 6, 4⟩ none = some .nein := by decide
example : ueberpruefungRechtzeitig ⟨2021, 4, 26⟩ ⟨2026, 4, 26⟩ none = none := by decide
example : abstandZulaessig .hoechste ⟨2025, 6, 2⟩ ⟨2026, 6, 2⟩ = some .ja := by decide
example : abstandZulaessig .hoechste ⟨2025, 6, 2⟩ ⟨2026, 6, 3⟩ = some .nein := by decide
example : abstandZulaessig .niedrigste ⟨2025, 6, 2⟩ ⟨2028, 6, 3⟩ = some .nein := by decide
example : abstandZulaessig .mittlere ⟨2025, 6, 2⟩ ⟨2026, 6, 2⟩ = some .ja := by decide
example : abstandZulaessig .mittlere ⟨2025, 6, 2⟩ ⟨2028, 6, 3⟩ = some .nein := by decide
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

end AustrianLawLean.BgldIPPC.Betreiberpflichten
