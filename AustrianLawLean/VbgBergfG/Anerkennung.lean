import AustrianLawLean.VbgBergfG.Befugnis

/-!
# Vorarlberger Bergführergesetz: Prüfungskommission und Anerkennung von Ausbildungen (§§ 8, 11 Abs 3 bis 5, 24 Abs 5, 44 Abs 3)

Fassung: RIS, Landesrecht Vorarlberg, Gesetzesnummer `20000436` (Abruf 27. Dezember 2026). Dokumentnummern: § 8 `LVB40011822`, § 11
`LVB40011825`, § 24 `LVB40011843` (je ab 13. Mai 2016), § 44 `LVB40042310` (ab 1. Juli 2022).

## Geltungsbeginn

Die Funktionen antworten vor dem Beginn der verwendeten Fassung mit `none` (§§ 8, 11, 24: 13. Mai 2016; § 44: 1. Juli 2022).

## Wortlaut

* **§ 8 Abs 1 Satz 3:** „Die Prüfungskommission besteht aus dem Vorsitzenden und mindestens zwei weiteren Mitgliedern; sie müssen fachlich
  geeignet sein.“
* **§ 8 Abs 2 lit c:** „Sportkletterlehrerprüfung nur Personen bestellt werden, welche mindestens drei Jahre die Tätigkeit eines
  Bergführers oder eines Sportkletterlehrers ausgeübt haben.“
* **§ 11 Abs 4:** „Wird im Zuge einer Anerkennung ein Anpassungslehrgang oder eine Eignungsprüfung verlangt, ist die Anerkennung unter der
  auflösenden Bedingung auszusprechen, dass sie erlischt, wenn die Ablegung der Eignungsprüfung nicht innerhalb von vier Jahren nach der
  Anerkennung erfolgt.“
* **§ 11 Abs 5:** „Der antragstellenden Person ist die Möglichkeit zu geben, die Eignungsprüfung innerhalb von sechs Monaten nach der
  Entscheidung über die Anerkennung der Berufsqualifikation (Abs. 3) abzulegen.“
* **§ 24 Abs 5 lit b:** „anstelle einer Eignungsprüfung der antragstellenden Person die Wahl zwischen einer Eignungsprüfung und einem
  Anpassungslehrgang zu überlassen ist.“
* **§ 44 Abs 3:** „In den Verfahren nach § 11 sowie nach den §§ 20 und 24 in Verbindung mit § 11 hat die Behörde den Eingang des Antrages
  innerhalb eines Monats zu bestätigen und gegebenenfalls mitzuteilen, welche Unterlagen fehlen.“

Quelle: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Lesarten

* „innerhalb von vier Jahren nach der Anerkennung“: Die Prüfung am vierten Jahrestag ist noch innerhalb (§ 902 Abs 2 ABGB); ob das
  Ende an einem freien Tag rückt, bleibt `offen`.
* § 11 Abs 4 nennt „Anpassungslehrgang oder … Eignungsprüfung“ als Anlass, knüpft die Bedingung aber nur an die Eignungsprüfung:
  Wird nur ein Anpassungslehrgang verlangt (Wanderführer, § 24 Abs 5 lit b), sagt der Wortlaut nichts (`offen`).
* „drei Jahre die Tätigkeit … ausgeübt“: volle Jahre; die Jahre als Bergführer und als Sportkletterlehrer werden bei lit c nicht
  zusammengerechnet (Lesart: „eines Bergführers oder eines Sportkletterlehrers“, bei nur zusammen ausreichend `offen`).

* § 11 Abs 4 gilt nach § 20 Abs 3 nicht für die Anerkennung der Anwärter; `anerkennungBesteht` ist für sie nicht gedacht.
* Die auflösende Bedingung wirkt durch den Bescheid; das Modell nimmt an, dass er sie ausspricht (§ 11 Abs 4).
* Fristende: § 902 Abs 2 ABGB, für behördliche Fristen auch § 32 Abs 2 AVG (hier dasselbe Ergebnis).

## Befunde

* **Anpassungslehrgang und Bedingung:** Für den Wanderführer, der statt der Eignungsprüfung den Anpassungslehrgang wählt, sagt § 11
  Abs 4 nicht, woran die auflösende Bedingung hängt (`anpassungslehrgang_offen`).

## Nicht modelliert

* § 8 Abs 1 Satz 2, 4 und 5 (Vertreter des Landes, Bestellung auf fünf Jahre, Befangenheit nach § 7 Abs 1 AVG), Abs 3 (Abberufung),
  Abs 4 (Prüfungsverordnung, nicht gelesen).
* §§ 5 bis 7 (Prüfungsgegenstände; die Zulassungsregeln in Abs 2, Teilnahme an der Ausbildung und Versagung mit Bescheid, sind nicht
  gerechnet), § 9 (Ausbildungskurse durch Verordnung; Zulassung nach Abs 3 nicht gerechnet), § 10 (Ersatz durch Verordnung oder
  Bescheid; Abs 4, Nachholen nur der nicht anerkannten Gegenstände, nicht gerechnet), § 11 Abs 1,
  2, 6 und 7, § 24 Abs 1 bis 4; § 24 Abs 5 lit b (Wahlrecht des Wanderführers zwischen Prüfung und Lehrgang) ohne eigene Funktion.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: §§ 8, 11, 44 Vbg. Bergführergesetz | `vier_jahre`, `sechs_monate`

namespace AustrianLawLean.VbgBergfG.Anerkennung

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Fristende (rechtzeitigMitOderOhneVerschiebung)
open AustrianLawLean.VbgBergfG.Befugnis (ab geltungsbeginn2016 geltungsbeginn2022)

/-- Die Prüfung, deren Kommission bestellt wird. -/
inductive Pruefung where
  | bergfuehrer
  | canyoningfuehrer
  | sportkletterlehrer
  deriving DecidableEq, Repr

/-- § 8 Abs 1 Satz 3 und Abs 2 (Befangenheit ist je Fall zu prüfen und nicht erfasst): Darf die Person weiteres Mitglied der Kommission sein? Volle Jahre je Tätigkeit. -/
def weiteresMitglied (tag : Datum) (p : Pruefung) (alsBergfuehrer alsCanyoning alsSportklettern : Nat) (geeignet : Wertung) :
    Option Wertung :=
  ab geltungsbeginn2016 tag <| geeignet.und <|
    match p with
    | .bergfuehrer => Wertung.ofBool (decide (3 ≤ alsBergfuehrer))
    | .canyoningfuehrer => Wertung.ofBool (decide (3 ≤ alsCanyoning))
    | .sportkletterlehrer =>
      if 3 ≤ alsBergfuehrer || 3 ≤ alsSportklettern then .ja
      else if 3 ≤ alsBergfuehrer + alsSportklettern then .offen else .nein

/-- Drei Jahre, beide Seiten; beim Sportklettern zählt auch die Zeit als Bergführer. -/
theorem mitglied_grenzen :
    weiteresMitglied ⟨2026, 1, 1⟩ .bergfuehrer 3 0 0 .nein = some .nein ∧
    weiteresMitglied ⟨2026, 1, 1⟩ .bergfuehrer 3 0 0 .offen = some .offen ∧
    weiteresMitglied ⟨2026, 1, 1⟩ .bergfuehrer 3 0 0 .ja = some .ja ∧
    weiteresMitglied ⟨2026, 1, 1⟩ .bergfuehrer 2 9 9 .ja = some .nein ∧
    weiteresMitglied ⟨2026, 1, 1⟩ .canyoningfuehrer 9 3 0 .ja = some .ja ∧
    weiteresMitglied ⟨2026, 1, 1⟩ .canyoningfuehrer 9 2 9 .ja = some .nein ∧
    weiteresMitglied ⟨2026, 1, 1⟩ .sportkletterlehrer 3 0 0 .ja = some .ja ∧
    weiteresMitglied ⟨2026, 1, 1⟩ .sportkletterlehrer 0 0 3 .ja = some .ja ∧
    weiteresMitglied ⟨2026, 1, 1⟩ .sportkletterlehrer 2 0 2 .ja = some .offen ∧
    weiteresMitglied ⟨2026, 1, 1⟩ .sportkletterlehrer 1 0 1 .ja = some .nein ∧
    weiteresMitglied ⟨2016, 5, 12⟩ .bergfuehrer 9 9 9 .ja = none := by decide

/-- § 8 Abs 1 Satz 3: Vorsitzender und mindestens zwei weitere, alle fachlich geeignet. -/
def kommissionVollzaehlig (tag : Datum) (vorsitz : Bool) (weitere : Nat) (alleGeeignet : Wertung) : Option Wertung :=
  ab geltungsbeginn2016 tag <| if vorsitz && decide (2 ≤ weitere) then alleGeeignet else .nein

/-- Zwei weitere Mitglieder, beide Seiten. -/
theorem pruefungskommission_vbg_grenzen :
    kommissionVollzaehlig ⟨2026, 1, 1⟩ true 2 .ja = some .ja ∧
    kommissionVollzaehlig ⟨2026, 1, 1⟩ true 1 .ja = some .nein ∧
    kommissionVollzaehlig ⟨2026, 1, 1⟩ false 3 .ja = some .nein ∧
    kommissionVollzaehlig ⟨2026, 1, 1⟩ true 3 .offen = some .offen := by decide

/-- Was zum Ausgleich wesentlicher Unterschiede verlangt wurde. -/
inductive Ausgleich where
  | eignungspruefung
  | anpassungslehrgang
  deriving DecidableEq, Repr

/-- § 11 Abs 4: Besteht die Anerkennung am Tag `tag` noch? `abgelegt`: Tag der erfolgreichen Eignungsprüfung. Annahme: Der Bescheid
    hat die auflösende Bedingung ausgesprochen. -/
def anerkennungBesteht (anerkannt tag : Datum) (a : Ausgleich) (abgelegt : Option Datum) : Option Wertung :=
  if Datum.lt tag anerkannt then none else
  ab geltungsbeginn2016 anerkannt <|
    match a with
    | .anpassungslehrgang => .offen
    | .eignungspruefung =>
      let ende := anerkannt.plusJahre 4
      let erfuellt : Wertung := match abgelegt with
        | none => .nein
        | some p => if Datum.lt tag p then .nein else rechtzeitigMitOderOhneVerschiebung ende p
      if Datum.le tag ende then .ja else (erfuellt.oder (rechtzeitigMitOderOhneVerschiebung ende tag))

/-- § 11 Abs 4: vier Jahre, beide Seiten. Die Prüfung am vierten Jahrestag genügt; einen Tag später nicht (kein freier Tag am Ende). -/
theorem vier_jahre :
    anerkennungBesteht ⟨2022, 3, 2⟩ ⟨2026, 3, 2⟩ .eignungspruefung none = some .ja ∧
    anerkennungBesteht ⟨2022, 3, 2⟩ ⟨2026, 3, 3⟩ .eignungspruefung none = some .nein ∧
    anerkennungBesteht ⟨2022, 3, 2⟩ ⟨2027, 1, 1⟩ .eignungspruefung (some ⟨2026, 3, 2⟩) = some .ja ∧
    anerkennungBesteht ⟨2022, 3, 2⟩ ⟨2027, 1, 1⟩ .eignungspruefung (some ⟨2026, 3, 3⟩) = some .nein ∧
    anerkennungBesteht ⟨2022, 3, 2⟩ ⟨2022, 3, 1⟩ .eignungspruefung none = none := by decide +kernel

/-- § 11 Abs 4 nennt für den Anpassungslehrgang keine Bedingung (entfaltet nur die Definition). -/
theorem anpassungslehrgang_offen (anerkannt tag : Datum) (g : Option Datum) (h : Datum.lt tag anerkannt = false)
    (hb : Datum.le geltungsbeginn2016 anerkannt = true) :
    anerkennungBesteht anerkannt tag .anpassungslehrgang g = some .offen := by
  simp [anerkennungBesteht, h, ab, hb]

example : anerkennungBesteht ⟨2022, 3, 2⟩ ⟨2030, 1, 1⟩ .anpassungslehrgang none = some .offen :=
  anpassungslehrgang_offen _ _ _ (by decide) (by decide)

/-- § 44 Abs 3: Hat die Behörde den Eingang innerhalb eines Monats bestätigt? Nur für die Verfahren nach § 11 und nach §§ 20 und 24 in
    Verbindung mit § 11 (`unionsnachweis`). -/
def eingangRechtzeitig (unionsnachweis : Bool) (antrag bestaetigt : Datum) : Option Wertung :=
  if !unionsnachweis || Datum.lt bestaetigt antrag then none else
  ab geltungsbeginn2022 antrag (rechtzeitigMitOderOhneVerschiebung (antrag.plusMonate 1) bestaetigt)

/-- Ein Monat, beide Seiten; ein Ende am Samstag (8. August 2026) ergibt am Montag `offen`. -/
theorem eingang_frist :
    eingangRechtzeitig true ⟨2026, 3, 10⟩ ⟨2026, 4, 10⟩ = some .ja ∧
    eingangRechtzeitig true ⟨2026, 3, 10⟩ ⟨2026, 4, 11⟩ = some .nein ∧
    eingangRechtzeitig true ⟨2026, 7, 8⟩ ⟨2026, 8, 10⟩ = some .offen ∧
    eingangRechtzeitig true ⟨2026, 7, 8⟩ ⟨2026, 8, 11⟩ = some .nein ∧
    eingangRechtzeitig false ⟨2026, 3, 10⟩ ⟨2026, 4, 10⟩ = none ∧
    eingangRechtzeitig true ⟨2022, 6, 30⟩ ⟨2022, 7, 10⟩ = none := by decide +kernel

/-- § 11 Abs 5: Wurde die Möglichkeit zur Eignungsprüfung innerhalb von sechs Monaten nach der Entscheidung gegeben? -/
def pruefungsmoeglichkeitRechtzeitig (entscheidung termin : Datum) : Option Wertung :=
  if Datum.lt termin entscheidung then none else
  ab geltungsbeginn2016 entscheidung (rechtzeitigMitOderOhneVerschiebung (entscheidung.plusMonate 6) termin)

/-- Sechs Monate, beide Seiten. -/
theorem sechs_monate :
    pruefungsmoeglichkeitRechtzeitig ⟨2026, 1, 9⟩ ⟨2026, 7, 9⟩ = some .ja ∧
    pruefungsmoeglichkeitRechtzeitig ⟨2026, 1, 9⟩ ⟨2026, 7, 10⟩ = some .nein ∧
    pruefungsmoeglichkeitRechtzeitig ⟨2026, 1, 9⟩ ⟨2026, 1, 8⟩ = none := by decide +kernel

end AustrianLawLean.VbgBergfG.Anerkennung
