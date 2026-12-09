import AustrianLawLean.AVG.Fristen

/-!
# Abfallwirtschaftsgesetz 2002: Ausstufung und die Fiktion „nicht gefährlich“ nach sechs Wochen (§ 7 Abs 1 und 4 AWG 2002)

Fassung: RIS, geltende Fassung am 9. Dezember 2026, CC BY 4.0. Abfallwirtschaftsgesetz 2002 (AWG 2002, Gesetzesnummer 20002086) § 7 (`NOR40239301`). Die Bestimmung lautet in der Fassung vom 1. Jänner 2031 (Abfrage mit
`--datum 2031-01-01`) gleich; eine kundgemachte künftige Fassung gibt es nicht.

Zitate:
* **§ 7 Abs 1 AWG:** „Eine Ausstufung wird eingeleitet, indem 1. der Abfallbesitzer oder der Inhaber der Deponie für eine vorliegende Menge eines bestimmten Abfalls (Ausstufung einer Einzelcharge) oder […] den Nachweis der Nichtgefährlichkeit gemäß einer Verordnung nach § 4 auf Grundlage einer Beurteilung durch eine externe befugte Fachperson oder Fachanstalt der Bundesministerin […] anzeigt. […] Wird die Beurteilungsmenge während der Ausstufung einem Dritten übergeben, gilt die Anzeige als zurückgezogen.“
* **§ 7 Abs 4 Satz 1 bis 5 AWG:** „Äußert sich die Bundesministerin […] innerhalb von sechs Wochen ab Einlangen der Anzeige oder innerhalb der in Abs. 2 oder 3 angegebenen Fristen nicht, gilt der bestimmte Abfall als nicht gefährlich. Die Zeit des Parteiengehörs ist nicht in die Frist einzurechnen. Diese Rechtsfolge tritt nicht ein, wenn der Anzeige eine falsche oder verfälschte Beurteilung zugrunde liegt. Eine Beurteilung gilt als falsch, wenn die Nichtgefährlichkeit bestätigt wurde, obwohl eine gefahrenrelevante Eigenschaft offensichtlich zutrifft. Eine Beurteilung gilt als verfälscht, wenn der Inhalt betreffend das Vorliegen einer gefahrenrelevanten Eigenschaft verändert wird.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt (9. 12. 2026): `ris.py judikatur "AWG 2002 §7" --gericht Vwgh --text`. Ein Rechtssatz zur Fiktion des Abs 4 oder zur Berechnung der Sechswochenfrist wurde nicht gelesen (die Abfrage lieferte keine Entscheidung zur Fristberechnung).

## Befunde

* **Schweigen heißt „nicht gefährlich“, aber nicht bei falscher oder verfälschter Beurteilung (`fiktion_nur_ohne_falsche_beurteilung`).** Äußert sich die Behörde nicht binnen sechs Wochen ab Einlangen, gilt der Abfall als nicht gefährlich; bei einer falschen oder verfälschten Beurteilung tritt diese Rechtsfolge nicht ein (`ausgang`).
* **Die Zeit des Parteiengehörs verlängert die Frist (`parteiengehoer_verlaengert`):** Jeder Tag des Parteiengehörs schiebt das Fristende um einen Tag hinaus (Lesart, siehe Annahmen); ohne Verschiebung auf einen Werktag ist das Ende nie später als mit ihr (`fristende_nie_frueher`).

**Annahmen (Lesart):** (1) § 7 ordnet die Berechnung der Sechswochenfrist nicht an. Das Modell wendet die allgemeine Fristrechnung des AVG an (§ 32 Abs 2: Ende am gleichen Wochentag sechs Wochen später; § 33 Abs 2 AVG: Verschiebung auf den nächsten Werktag, `AVG.Fristen.fristEndeWochen`),
weil das Verfahren vor der Bundesministerin ein Verfahren nach dem AVG ist. Eine Entscheidung dazu wurde nicht gefunden. Das Fristende ohne Verschiebung (`rohEnde`) ist daneben angegeben. (2) „Die Zeit des Parteiengehörs ist nicht in die Frist einzurechnen“ wird als Hemmung gelesen: Die Tage des Parteiengehörs
(Eingabe) werden zur Frist hinzugezählt. (3) Äußerung der Behörde innerhalb der Frist wird als Eingabe `aeusserungAm` modelliert; der Inhalt der Äußerung ist nicht modelliert. (4) Die Fristen nach Abs 2 und 3 (Verbesserungsauftrag) sind nicht modelliert.

## Nicht modelliert

* Die Ausstufung einer Einzelcharge, eines Abfallstroms und eines wiederkehrenden Abfalls im Einzelnen (Abs 1 Z 1 bis 3), die Verbesserungsaufträge (Abs 2 und 3), die Mitteilung auf Verlangen (Abs 4 Satz 6), die Deponieausstufung (Abs 5), die Zulässigkeit nur für die Deponierung (Abs 6), die jährliche Meldung bis 10. April (Abs 7),
  die Verordnung nach § 4 (Nachweis der Nichtgefährlichkeit).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.AWG.Ausstufung

open AustrianLawLean.AVG.Fristen

/-- Die Angaben zu einer angezeigten Ausstufung. -/
structure Anzeige where
  /-- Der Tag, an dem die Anzeige bei der Behörde einlangt (§ 7 Abs 4 Satz 1). -/
  einlangen : Tag
  /-- Tage des Parteiengehörs, die nicht in die Frist eingerechnet werden (Abs 4 Satz 2); Eingabe. -/
  parteiengehoerTage : Nat
  /-- Der Anzeige liegt eine falsche oder verfälschte Beurteilung zugrunde (Abs 4 Satz 3 bis 5). -/
  falscheOderVerfaelschteBeurteilung : Bool
  /-- Die Beurteilungsmenge wurde während der Ausstufung einem Dritten übergeben (Abs 1: die Anzeige gilt als zurückgezogen). -/
  beurteilungsmengeUebergeben : Bool
  /-- Der Tag, an dem die Behörde sich geäußert hat, falls sie das getan hat (Abs 4). -/
  aeusserungAm : Option Tag
  deriving DecidableEq, Repr

/-- Der Ausgang zu einem Beurteilungstag. -/
inductive Ausgang where
  /-- Die Anzeige gilt als zurückgezogen (Abs 1 letzter Satz). -/
  | zurueckgezogen
  /-- Die Frist läuft noch, und die Behörde hat sich noch nicht geäußert. -/
  | fristLaeuft
  /-- Die Behörde hat sich innerhalb der Frist geäußert: keine Fiktion; ob der Abfall nichtgefährlich ist, entscheidet die Äußerung (nicht modelliert). -/
  | behoerdeHatSichGeaeussert
  /-- Die Frist ist ohne Äußerung abgelaufen: Der Abfall gilt als nicht gefährlich (Abs 4 Satz 1). -/
  | giltNichtGefaehrlich
  /-- Die Frist ist ohne Äußerung abgelaufen, die Rechtsfolge tritt wegen einer falschen oder verfälschten Beurteilung nicht ein (Abs 4 Satz 3). -/
  | keineFiktionWegenFalscherBeurteilung
  deriving DecidableEq, Repr

/-- Fristende ohne Verschiebung (§ 32 Abs 2 AVG): sechs Wochen ab Einlangen, vermehrt um die Tage des Parteiengehörs. -/
def rohEnde (a : Anzeige) : Tag := a.einlangen + 42 + a.parteiengehoerTage

/-- Fristende der sechs Wochen nach § 7 Abs 4 AWG, mit Verschiebung nach § 33 Abs 2 AVG (Lesart, siehe Dateikopf). -/
def fristende (k : Kalender) (a : Anzeige) : Tag :=
  verschiebe k maxVerschiebung (rohEnde a)

/-- § 7 Abs 1 und 4 AWG: Ausgang am Tag `heute`. -/
def ausgang (k : Kalender) (a : Anzeige) (heute : Tag) : Ausgang :=
  if a.beurteilungsmengeUebergeben then .zurueckgezogen
  else match a.aeusserungAm with
    | some t => if decide (t ≤ fristende k a) then .behoerdeHatSichGeaeussert
                else if decide (fristende k a < heute) then
                  (if a.falscheOderVerfaelschteBeurteilung then .keineFiktionWegenFalscherBeurteilung else .giltNichtGefaehrlich)
                else .fristLaeuft
    | none => if decide (fristende k a < heute) then
                (if a.falscheOderVerfaelschteBeurteilung then .keineFiktionWegenFalscherBeurteilung else .giltNichtGefaehrlich)
              else .fristLaeuft

/-- Mit der Verschiebung auf einen Werktag endet die Frist nie früher als ohne sie. -/
theorem fristende_nie_frueher (k : Kalender) (a : Anzeige) : rohEnde a ≤ fristende k a :=
  verschiebe_nie_frueher k maxVerschiebung _

/-- (Definitionssatz, ausgewiesen: entfaltet `rohEnde`.) Jeder zusätzliche Tag Parteiengehör verschiebt das Fristende ohne Verschiebung um genau einen Tag. -/
theorem parteiengehoer_verlaengert (a : Anzeige) :
    rohEnde { a with parteiengehoerTage := a.parteiengehoerTage + 1 } = rohEnde a + 1 := by
  rfl

/-- (Definitionssatz, ausgewiesen: entfaltet `ausgang`.) Ohne Äußerung nach Fristablauf gilt der Abfall als nicht gefährlich, aber nur, wenn die Beurteilung nicht falsch oder verfälscht ist. -/
theorem fiktion_nur_ohne_falsche_beurteilung (k : Kalender) (a : Anzeige) (heute : Tag)
    (h1 : a.beurteilungsmengeUebergeben = false) (h2 : a.aeusserungAm = none) (h3 : fristende k a < heute) :
    ausgang k a heute = (if a.falscheOderVerfaelschteBeurteilung then .keineFiktionWegenFalscherBeurteilung else .giltNichtGefaehrlich) := by
  simp [ausgang, h1, h2, h3]

/-- Beispielanzeige: Einlangen Montag, 11. Jänner 2027, ohne Parteiengehör. -/
def anzeige : Anzeige := ⟨tagNr 2027 1 11, 0, false, false, none⟩

/-- Nicht-Leerheit: Alle fünf Ausgänge werden erreicht. Sechs Wochen ab Montag, 11. Jänner 2027 enden am Montag, 22. Februar 2027; am 22. Februar läuft die Frist noch, am 23. Februar gilt der Abfall als nicht gefährlich;
    bei falscher Beurteilung nicht; bei einer Äußerung am 15. Februar gilt die Fiktion nicht; bei Übergabe der Beurteilungsmenge gilt die Anzeige als zurückgezogen. -/
theorem alle_ausgaenge :
    fristende kalender2026 anzeige = tagNr 2027 2 22 ∧
    ausgang kalender2026 anzeige (tagNr 2027 2 22) = .fristLaeuft ∧
    ausgang kalender2026 anzeige (tagNr 2027 2 23) = .giltNichtGefaehrlich ∧
    ausgang kalender2026 { anzeige with falscheOderVerfaelschteBeurteilung := true } (tagNr 2027 2 23) = .keineFiktionWegenFalscherBeurteilung ∧
    ausgang kalender2026 { anzeige with aeusserungAm := some (tagNr 2027 2 15) } (tagNr 2027 2 23) = .behoerdeHatSichGeaeussert ∧
    ausgang kalender2026 { anzeige with beurteilungsmengeUebergeben := true } (tagNr 2027 2 23) = .zurueckgezogen := by
  decide

/-- Die Verschiebung wirkt: Einlangen Freitag, 4. Dezember 2026, ohne Parteiengehör: sechs Wochen enden am Freitag, 15. Jänner 2027, einem Werktag, die Frist bleibt. Einlangen Donnerstag, 3. Dezember 2026, mit
    zwei Tagen Parteiengehör: rechnerisch Samstag, 16. Jänner 2027, also Ende am Montag, 18. Jänner. -/
theorem verschiebung_beispiele :
    fristende kalender2026 ⟨tagNr 2026 12 4, 0, false, false, none⟩ = tagNr 2027 1 15 ∧
    fristende kalender2026 ⟨tagNr 2026 12 3, 2, false, false, none⟩ = tagNr 2027 1 18 ∧
    rohEnde ⟨tagNr 2026 12 3, 2, false, false, none⟩ = tagNr 2027 1 16 := by
  decide

end AustrianLawLean.AWG.Ausstufung
