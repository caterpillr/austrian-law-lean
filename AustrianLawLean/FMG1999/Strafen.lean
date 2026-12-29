import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Futtermittelgesetz 1999: Verwaltungsstrafe nach § 21 und Verfolgungsfrist

Keine Rechtsauskunft. Siehe README.

Fassungen (RIS, Futtermittelgesetz 1999, Gesetzesnummer 10011183):
* `NOR40152546`, in Kraft 1. 1. 2014 bis 24. 7. 2020: § 21 Abs 1 beginnt mit „Wer … 1. … 12. …“ und nennt als Vorrang „sofern die Tat nicht den
  Tatbestand einer in die Zuständigkeit der Gerichte fallenden strafbaren Handlung bildet oder nach anderen Bestimmungen einer strengeren Strafe
  unterliegt“; § 21 Abs 2: „Die Frist für die Verfolgungsverjährung beträgt ein Jahr.“
* `NOR40224915`, in Kraft ab 25. 7. 2020: § 21 Abs 1 nur mit dem Vorrang „sofern die Tat nicht nach anderen Bestimmungen einer strengeren Strafe
  unterliegt“; die Gerichtsklausel und die Frist fehlen.
In beiden Fassungen ist der Rahmen „mit einer Geldstrafe bis zu 7 270 €“ (Obergrenze) gleich.

## Geltungsbeginn und Stände

* Vor dem 1. 1. 2014 ist keine Fassung gelesen (`nichtGelesen`). Die Fassungen 2002 bis 2013 stehen noch aus (`RIS-WANT.md`).
* Die Gerichtsklausel gilt nur bis einschließlich 24. 7. 2020 (Fassung `NOR40152546`). Ab 25. 7. 2020 gilt nach dem Wortlaut nur der Vorrang
  der strengeren anderen Bestimmung; eine gerichtlich strafbare Tat fällt dann nach dem Wortlaut nicht aus § 21 heraus. Das Modell führt das so.
* Die Verfolgungsfrist des § 21 Abs 2 gilt nur in der Fassung 1. 1. 2014 bis 24. 7. 2020. Ab 25. 7. 2020 sagt das Gesetz nichts; das Modell
  antwortet dann „nicht geregelt“, nicht „nein“. Es verweist auf das Verwaltungsstrafgesetz (§ 31), das nicht modelliert ist.

## Was modelliert ist

* Der Höchstbetrag 727 000 Cent (7 270 €) für die Taten des § 21 Abs 1 (`hoechstbetragCent`).
* Die Vorrangregeln: `gerichtlich` (nur bis 24. 7. 2020) und `strengere` (immer), beide als Eingabe mit Wertung. Eine `ja` nimmt die Tat aus
  § 21 heraus, `offen` bleibt offen. Die Verknüpfung der beiden ist `oder`.
* Die Verfolgungsfrist von einem Jahr (`verfolgungsfrist`) als Länge, abhängig vom Tag der Tat.

## Lesarten und Annahmen

* **Tatzeit maßgeblich:** Die Fassung richtet sich nach dem Tag der Tat (Eingabe `stichtag` bzw. `tat`). Für eine Tat vor dem 25. 7. 2020, deren
  Verfolgung erst danach geschieht, nimmt das Modell die Frist des Tatzeitpunkts als gegeben (Lesart; der Übergang ist im Gesetz nicht geregelt).
* **Beginn der Verfolgungsfrist:** Der Wortlaut nennt nur die Länge, nicht den Beginn. Das Modell rechnet keinen Endtag.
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
* § 21 Abs 2 in der Fassung ab 2020 (Beschwerde- und Revisionsbefugnis des Bundesamts für Ernährungssicherheit).
* Die Fassungen des § 21 vor dem 1. 1. 2014 (nicht gelesen).

## Beispiele und Sätze

Die Sätze zeigen beide Seiten der Grenzdaten 1. 1. 2014 und 24. 7. 2020 und den Vorrang der gerichtlichen Tat nur in der Fassung bis 2020.
-/
-- Modultabelle: § 21 Futtermittelgesetz 1999 (Strafrahmen 7 270 €, Verfolgungsfrist 2014 bis 2020, Vorrang gerichtlicher und strengerer Taten) | `strafe_grenze_2014`, `verfolgung_grenze_2020`, `gerichtlich_nur_bis_2020`

namespace AustrianLawLean.FMG1999.Strafen

open AustrianLawLean.Grundlagen

/-- Beginn der gelesenen Fassung des § 21 (BGBl. I Nr. 189/2013, in Kraft 1. 1. 2014, `NOR40152546`). Davor ist keine Fassung gelesen. -/
def fassungBeginn : Datum := ⟨2014, 1, 1⟩

/-- Letzter Tag der Fassung mit Gerichtsklausel und Verfolgungsfrist (`NOR40152546`, außer Kraft 24. 7. 2020). -/
def fristFassungEnde : Datum := ⟨2020, 7, 24⟩

/-- Höchstbetrag der Geldstrafe „bis zu 7 270 €“ in Cent (§ 21 Abs 1, `NOR40152546` und `NOR40224915`). -/
def hoechstbetragCent : Nat := 727000

/-- Ausgang des § 21 für eine Tat an einem Tag. -/
inductive Ausgang where
  /-- Verwaltungsübertretung, Geldstrafe bis zum angegebenen Höchstbetrag (Cent). -/
  | verwaltungsuebertretung (hoechstCent : Nat)
  /-- Gerichtlich strafbar (bis 24. 7. 2020) oder nach anderen Bestimmungen strenger strafbar: § 21 greift nicht. -/
  | vorrangig
  /-- Nicht entschieden. -/
  | offen
  /-- Vor dem 1. 1. 2014: die Fassung des § 21 ist nicht gelesen. -/
  | nichtGelesen
  deriving DecidableEq, Repr

/-- Die Verfolgungsfrist, die der Wortlaut ausdrücklich nennt. -/
inductive Verfolgungsfrist where
  /-- Ein Jahr (§ 21 Abs 2 in der Fassung 1. 1. 2014 bis 24. 7. 2020). -/
  | einJahr
  /-- Im Gesetz nicht geregelt (Fassung ab 25. 7. 2020; es gilt das VStG, nicht modelliert). -/
  | nichtGeregelt
  /-- Vor dem 1. 1. 2014: nicht gelesen. -/
  | nichtGelesen
  deriving DecidableEq, Repr

/-- § 21 Abs 1 am Tag `stichtag`. `gerichtlich` (gerichtlich strafbare Handlung) gilt nur bis 24. 7. 2020, `strengere` (andere
Bestimmung mit strengerer Strafe) immer. `ja` schließt § 21 aus, `offen` bleibt offen, sonst gilt der Höchstbetrag. -/
def strafeAm (stichtag : Datum) (gerichtlich strengere : Wertung.Wertung) : Ausgang :=
  if stichtag.lt fassungBeginn then .nichtGelesen
  else
    let vorrang := if stichtag.le fristFassungEnde then AustrianLawLean.Grundlagen.Wertung.Wertung.oder gerichtlich strengere
      else strengere
    match vorrang with
    | .ja => .vorrangig
    | .offen => .offen
    | .nein => .verwaltungsuebertretung hoechstbetragCent

/-- § 21 Abs 2 (Fassung 2014 bis 2020) für eine Tat am Tag `tat`: die Verfolgungsfrist. -/
def verfolgungsfrist (tat : Datum) : Verfolgungsfrist :=
  if tat.lt fassungBeginn then .nichtGelesen
  else if tat.le fristFassungEnde then .einJahr
  else .nichtGeregelt

/-- Ausgewiesen (wertet die Definitionen aus). Grenze 1. 1. 2014: am Vortag nicht gelesen, am Tag selbst der Rahmen von 7 270 €. -/
theorem strafe_grenze_2014 :
    strafeAm ⟨2013, 12, 31⟩ .nein .nein = .nichtGelesen ∧
    strafeAm ⟨2014, 1, 1⟩ .nein .nein = .verwaltungsuebertretung 727000 := by
  decide

/-- Ausgewiesen (wertet die Definitionen aus). Grenze der Verfolgungsfrist: am 24. 7. 2020 gilt die Frist von einem Jahr, am 25. 7. 2020 ist sie
im Gesetz nicht mehr geregelt. -/
theorem verfolgung_grenze_2020 :
    verfolgungsfrist ⟨2020, 7, 24⟩ = .einJahr ∧
    verfolgungsfrist ⟨2020, 7, 25⟩ = .nichtGeregelt := by
  decide

/-- Nicht-Trivial: Die gerichtliche Tat fällt bis 24. 7. 2020 aus § 21 heraus, danach nicht (Wortlaut: die Gerichtsklausel fehlt ab 25. 7. 2020).
Der Wert der Eingabe `gerichtlich` ist danach ohne Wirkung. -/
theorem gerichtlich_nur_bis_2020 :
    strafeAm ⟨2016, 3, 1⟩ .ja .nein = .vorrangig ∧
    strafeAm ⟨2021, 3, 1⟩ .ja .nein = .verwaltungsuebertretung 727000 ∧
    strafeAm ⟨2021, 3, 1⟩ .ja .nein = strafeAm ⟨2021, 3, 1⟩ .nein .nein := by
  decide

/-- Beispiel (Vorrang einer strengeren Strafe): Ist nicht festgestellt, ob eine andere Bestimmung strenger ist, bleibt der Ausgang offen. -/
theorem fmg_strafe_beispiel_offen : strafeAm ⟨2026, 12, 29⟩ .nein .offen = .offen := by
  decide

/-- Beispiel: Eine Verwaltungsübertretung am 29. 12. 2026 ohne Vorrang: bis 7 270 €. -/
theorem fmg_beispiel_heute : strafeAm ⟨2026, 12, 29⟩ .nein .nein = .verwaltungsuebertretung 727000 := by
  decide

end AustrianLawLean.FMG1999.Strafen
