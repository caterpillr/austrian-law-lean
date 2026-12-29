import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Futtermittelgesetz 1999: Verwaltungsstrafe nach § 21 und Verfolgungsfrist

Keine Rechtsauskunft. Siehe README.

Fassungen (RIS, Futtermittelgesetz 1999, Gesetzesnummer 10011183):
* `NOR40033589` (20. 7. 2002 bis 20. 6. 2013) und `NOR40152413` (bis 31. 12. 2013): derselbe Rahmen, dieselbe Gerichtsklausel und
  dieselbe Frist wie die folgende Fassung.
* `NOR40152546`, in Kraft 1. 1. 2014 bis 24. 7. 2020: § 21 Abs 1 nennt als Vorrang „sofern die Tat nicht den
  Tatbestand einer in die Zuständigkeit der Gerichte fallenden strafbaren Handlung bildet oder nach anderen Bestimmungen einer strengeren Strafe
  unterliegt“; § 21 Abs 2: „Die Frist für die Verfolgungsverjährung beträgt ein Jahr.“
* `NOR40224915`, in Kraft ab 25. 7. 2020: § 21 Abs 1 nur mit dem Vorrang „sofern die Tat nicht nach anderen Bestimmungen einer strengeren Strafe
  unterliegt“; die Gerichtsklausel und die Frist fehlen.
In allen Fassungen ist der Rahmen „mit einer Geldstrafe bis zu 7 270 €“ (Obergrenze) gleich.

## Geltungsbeginn und Stände

* Vor dem 20. 7. 2002 ist keine Fassung gelesen (`nichtGelesen`).
* **Gerichtlich strafbare Taten:** Bis 24. 7. 2020 ordnet § 21 Abs 1 den Vorrang selbst an. Für die Zeit danach folgt er aus § 22 Abs 1 VStG
  (`NOR40147707`): „Soweit die Verwaltungsvorschriften nicht anderes bestimmen, ist eine Tat als Verwaltungsübertretung nur dann strafbar,
  wenn sie nicht den Tatbestand einer in die Zuständigkeit der Gerichte fallenden strafbaren Handlung bildet.“ § 21 bestimmt nichts anderes.
* **Verfolgungsfrist:** Bis 24. 7. 2020 ein Jahr nach § 21 Abs 2; danach ein Jahr nach § 31 Abs 1 VStG (`NOR40205633`). Den Beginn regelt
  § 31 Abs 1 VStG (Abschluss der Tätigkeit, Ende des Verhaltens oder späterer Erfolg).

## Was modelliert ist

* Der Höchstbetrag 727 000 Cent (7 270 €) für die Taten des § 21 Abs 1 (`hoechstbetragCent`).
* Die Vorrangregeln: `gerichtlich` und `strengere`, beide als Eingabe mit Wertung. Ein `ja` nimmt die Tat aus
  § 21 heraus, `offen` bleibt offen. Die Verknüpfung der beiden ist `oder`.
* Die Verfolgungsfrist von einem Jahr (`verfolgungsfrist`) als Länge.

## Lesarten und Annahmen

* **Tatzeit maßgeblich:** Die Fassung richtet sich nach dem Tag der Tat (Eingabe `stichtag` bzw. `tat`).
* **Beginn und Ende der Verfolgungsfrist:** Das Modell rechnet keinen Endtag.
* **Zuständigkeit:** Die Bezirksverwaltungsbehörde steht im Wortlaut; das Modell prüft sie nicht.
* **Tatbestand:** Ob eine Tat Z 1 bis 12 erfüllt, ist Tatsache des Falls und nicht berechnet.

## Nicht geprüft

* Eine Hemmung der Verfolgungsfrist durch das COVID-19-Verwaltungsverfahrensbegleitgesetz (Zeitraum 22. 3. bis 30. 4. 2020) ist nicht geprüft.
  Die Funktion rechnet keine Hemmung; sie gibt nur die Länge an.

## Nicht modelliert

* Das Verwaltungsstrafgesetz 1991 (§ 19 Strafbemessung, § 22 Kumulation, § 31 Verfolgungsverjährung) gilt für § 21 ergänzend und ist nicht formalisiert.
* Der Ort der Tat. Das Landesverwaltungsgericht Niederösterreich hat am 6. 8. 2025 (LVwG-S-604/001-2025,
  ECLI:AT:LVWGNI:2025:LVwG.S.604.001.2025) als Rechtssatz festgehalten, das Futtermittelgesetz kenne für Übertretungen nach § 21 Abs 1 Z 4 keine
  Tatortregel. Ein Landesverwaltungsgericht bindet andere Gerichte nicht; daraus ist hier nichts abgeleitet.
* § 19 Abs 1 (Ersatz von Untersuchungsgebühren im Straferkenntnis neben der Strafe).
* § 21 Abs 2 in der Fassung ab 2020 (Beschwerde- und Revisionsbefugnis des Bundesamts für Ernährungssicherheit).
* Die Fassungen des § 21 vor dem 20. 7. 2002 (nicht gelesen).

## Beispiele und Sätze

Die Sätze zeigen beide Seiten des Grenzdatums 20. 7. 2002 und den Vorrang der gerichtlichen Tat.

Stellen ohne Modell:

@nicht-modelliert 10011183/p21/abs2: Beschwerde- und Revisionsbefugnis des Bundesamts und Übermittlung der Entscheidungen an dieses: Parteistellung einer Behörde, ohne Wirkung auf den Strafrahmen.

-/
-- Modultabelle: § 21 Futtermittelgesetz 1999 (Strafrahmen 7 270 €, Verfolgungsfrist ein Jahr, Vorrang gerichtlicher und strengerer Taten) | `fmg1999_strafe_grenze_2002`, `fmg_gerichtlich_vorrangig`

namespace AustrianLawLean.FMG1999.Strafen

open AustrianLawLean.Grundlagen

/-- Beginn der ältesten gelesenen Fassung des § 21 (`NOR40033589`, in Kraft 20. 7. 2002). Davor ist keine Fassung gelesen. -/
def fassungBeginn : Datum := ⟨2002, 7, 20⟩

/-- Höchstbetrag der Geldstrafe „bis zu 7 270 €“ in Cent (§ 21 Abs 1, alle gelesenen Fassungen). -/
def hoechstbetragCent : Nat := 727000

/-- Ausgang des § 21 für eine Tat an einem Tag. -/
inductive Ausgang where
  /-- Verwaltungsübertretung, Geldstrafe bis zum angegebenen Höchstbetrag (Cent). -/
  | verwaltungsuebertretung (hoechstCent : Nat)
  /-- Gerichtlich strafbar oder nach anderen Bestimmungen strenger strafbar: § 21 greift nicht. -/
  | vorrangig
  /-- Nicht entschieden. -/
  | offen
  /-- Vor dem 20. 7. 2002: die Fassung des § 21 ist nicht gelesen. -/
  | nichtGelesen
  deriving DecidableEq, Repr

/-- Die Verfolgungsfrist, die der Wortlaut ausdrücklich nennt. -/
inductive Verfolgungsfrist where
  /-- Ein Jahr (§ 21 Abs 2 bis 24. 7. 2020, seither § 31 Abs 1 VStG). -/
  | einJahr
  /-- Vor dem 20. 7. 2002: nicht gelesen. -/
  | nichtGelesen
  deriving DecidableEq, Repr

/-- § 21 Abs 1 am Tag `stichtag`, mit § 22 Abs 1 VStG: `gerichtlich` (gerichtlich strafbare Handlung) und `strengere` (andere
Bestimmung mit strengerer Strafe). `ja` schließt § 21 aus, `offen` bleibt offen, sonst gilt der Höchstbetrag.

    @key 10011183/p21/abs1/satz1, 10011183/p21/abs1/z1, 10011183/p21/abs1/z2, 10011183/p21/abs1/z3, 10011183/p21/abs1/z4, 10011183/p21/abs1/z5, 10011183/p21/abs1/z6, 10011183/p21/abs1/z7, 10011183/p21/abs1/z8, 10011183/p21/abs1/z9, 10011183/p21/abs1/z10, 10011183/p21/abs1/z11, 10011183/p21/abs1/z12, 10011183/p21/abs1/s1 -/
def strafeAm (stichtag : Datum) (gerichtlich strengere : Wertung.Wertung) : Ausgang :=
  if stichtag.lt fassungBeginn then .nichtGelesen
  else match AustrianLawLean.Grundlagen.Wertung.Wertung.oder gerichtlich strengere with
    | .ja => .vorrangig
    | .offen => .offen
    | .nein => .verwaltungsuebertretung hoechstbetragCent

/-- Die Verfolgungsfrist für eine Tat am Tag `tat` (§ 21 Abs 2 bis 24. 7. 2020, danach § 31 Abs 1 VStG: jeweils ein Jahr). -/
def verfolgungsfrist (tat : Datum) : Verfolgungsfrist :=
  if tat.lt fassungBeginn then .nichtGelesen else .einJahr

/-- Ausgewiesen (wertet die Definitionen aus). Grenze 20. 7. 2002: am Vortag nicht gelesen, am Tag selbst der Rahmen von 7 270 €. -/
theorem fmg1999_strafe_grenze_2002 :
    strafeAm ⟨2002, 7, 19⟩ .nein .nein = .nichtGelesen ∧
    strafeAm ⟨2002, 7, 20⟩ .nein .nein = .verwaltungsuebertretung 727000 := by
  decide

/-- Eine gerichtlich strafbare Tat ist zu keinem gelesenen Zeitpunkt Verwaltungsübertretung (§ 21 Abs 1 bzw. § 22 Abs 1 VStG). -/
theorem fmg_gerichtlich_vorrangig (d : Datum) (h : d.lt fassungBeginn = false) (s : Wertung.Wertung) :
    strafeAm d .ja s = .vorrangig := by
  cases s <;> simp [strafeAm, h, AustrianLawLean.Grundlagen.Wertung.Wertung.oder]

example : strafeAm ⟨2021, 3, 1⟩ .ja .nein = .vorrangig :=
  fmg_gerichtlich_vorrangig _ (by decide) _

/-- Beispiel (Vorrang einer strengeren Strafe): Ist nicht festgestellt, ob eine andere Bestimmung strenger ist, bleibt der Ausgang offen. -/
theorem fmg_strafe_beispiel_offen : strafeAm ⟨2026, 12, 29⟩ .nein .offen = .offen := by
  decide

/-- Beispiel: Eine Verwaltungsübertretung am 29. 12. 2026 ohne Vorrang: bis 7 270 €. -/
theorem fmg_beispiel_heute : strafeAm ⟨2026, 12, 29⟩ .nein .nein = .verwaltungsuebertretung 727000 := by
  decide

end AustrianLawLean.FMG1999.Strafen
