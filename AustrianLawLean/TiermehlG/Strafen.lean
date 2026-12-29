import AustrianLawLean.TiermehlG.Geltung
import AustrianLawLean.Grundlagen.Wertung

/-!
# Tiermehl-Gesetz: Strafrahmen des § 8 (Fassung ab 1. Jänner 2002)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Tiermehl-Gesetz (Gesetzesnummer 20001064), § 8 in der Fassung `NOR40019343` (in Kraft 1. 1. 2002 nach § 9 Abs 2).
Wortlaut des § 8: „Wer verarbeitete tierische Proteine 1. entgegen § 3 verfüttert, 2. entgegen § 4 Abs. 1, 2 oder 4 in Verkehr
bringt, handelt, aus Drittländern einführt oder in Drittländer ausführt, 3. entgegen § 4 Abs. 3 herstellt, 4. entgegen einer auf
diesem Bundesgesetz beruhenden Verordnung in Verkehr bringt, handelt, aus Drittländern einführt, in Drittländer ausführt, herstellt,
verfüttert oder verwendet, begeht, sofern die Tat nicht den Tatbestand einer in die Zuständigkeit der Gerichte fallenden strafbaren
Handlung bildet, eine Verwaltungsübertretung und ist von der Bezirksverwaltungsbehörde im Falle der Z 1 mit einer Geldstrafe bis zu
4 360 € und im Falle der Z 2, 3 und 4 mit einer Geldstrafe bis zu 7 270 € zu bestrafen. Der Versuch ist strafbar.“

## Geltungsbeginn

Der Rahmen gilt ab dem 1. Jänner 2002 (§ 9 Abs 2: die Fassung des § 8 tritt am 1. Jänner 2002 in Kraft).
Für Taten davor antwortet `strafeAm` mit `nichtGelesen`. Übergangsbestimmungen zu § 8 enthält das Gesetz nicht; § 9 regelt nur das
Inkrafttreten (Abs 1) und die Fassung des § 8 (Abs 2).

## Was modelliert ist

* Vier Tatbestände (Z 1 bis Z 4) und ihre Höchstbeträge „bis zu“ in ganzen Cent (4 360 € und 7 270 €). Die Beträge sind Grenzen,
  keine festen Strafen (`hoechstbetrag`).
* Der Vorrang der gerichtlich strafbaren Handlung: „sofern die Tat nicht den Tatbestand einer in die Zuständigkeit der Gerichte
  fallenden strafbaren Handlung bildet“. Das ist eine Wertung, die die Eingabe trägt (`gerichtlich : Wertung`); `ja` nimmt den Fall aus § 8,
  `offen` bleibt offen (`strafeAm`).
* Die Fassung: Der Strafrahmen gilt ab dem 1. Jänner 2002 (§ 9 Abs 2). Für Taten davor gibt das Modell keine Antwort
  (`strafeAm` = `nichtGelesen`): Die Fassung des § 8 vom 7. März bis 31. Dezember 2001 (nicht gelesen) und die erste Fassung vom
  1. Jänner bis 6. März 2001 (frühere Fassung, nicht gelesen) sind nicht gelesen.

## Lesarten und Annahmen

* **Versuch:** „Der Versuch ist strafbar.“ Das Modell führt den Versuch nicht als eigene Stufe. Ob der Höchstbetrag des vollendeten
  Delikts auch für den Versuch gilt, ist nicht entschieden und nicht modelliert.
* **Z 1 oder Z 4 ab 1. April 2002:** Die Anpassungsverordnungen ändern das Verbot des § 3. Ob ein Verstoß gegen das so geänderte Verbot
  „entgegen § 3“ (Z 1, bis zu 4 360 €) oder „entgegen einer auf diesem Bundesgesetz beruhenden Verordnung“ (Z 4, bis zu 7 270 €) begangen
  wird, lässt der Wortlaut offen. Das Modell entscheidet es nicht: Der Tatbestand ist Eingabe (`Tat`).
* **Rückwirkung:** Beide Anpassungsverordnungen wurden erst nach dem angeordneten Inkrafttreten kundgemacht (`TiermehlG.Geltung`).
  Für diese Zeit ist eine Strafe nur nach § 1 Abs 1 VStG sicher, wenn die Tat schon nach der vorher kundgemachten Fassung verboten war
  (Eingabe `vorherStrafbar`).
* **Verwaltungsübertretung:** Die Zuständigkeit der Bezirksverwaltungsbehörde steht im Wortlaut; das Modell rechnet sie nicht.
* Die Tatbestände verlangen einen Verstoß gegen § 3 oder § 4. Ob der Verstoß vorliegt, ist Tatsache der Eingabe (`Tat`), nicht
  berechnet; die Ausnahmen des § 3 Abs 2 stehen im Modul `Verfuetterung`.

## Nicht modelliert

* Das Verwaltungsstrafgesetz 1991 gilt für die Taten des § 8. § 22 Abs 1 VStG (‚nur dann strafbar, wenn sie nicht den Tatbestand einer in die
  Zuständigkeit der Gerichte fallenden strafbaren Handlung bildet‘) deckt sich mit dem Vorrang des § 8. Nicht modelliert sind § 22 Abs 2
  (Kumulation mehrerer Strafen) und § 31 VStG (Verfolgungsverjährung: ein Jahr ohne Verfolgungshandlung; Verjährung der Strafbarkeit
  drei Jahre; Fassung ab 1. 1. 2019). Strafbemessung nach § 19 VStG nicht modelliert.
* Vorsatz und Fahrlässigkeit (§ 5 VStG): § 8 nennt keine Schuldform; das Modell trifft dazu keine Aussage.
* Die Fassungen von § 8 vor dem 1. Jänner 2002 (Schilling-Beträge oder andere Rahmen; nicht gelesen).

## Beispiele und Sätze

Jede Aussage wird an einem Beispiel gezeigt: Verfüttern kostet höchstens 4 360 €, die übrigen Tatbestände 7 270 €
(`tiermehl_hoechstbetrag_beispiele`). Gerichtlich strafbare Taten fallen aus § 8 heraus (`gerichtlich_nicht_vu`). Die Grenzen sind
„bis zu“, also Obergrenzen, keine festen Strafen.
-/
-- Modultabelle: § 8 Tiermehl-Gesetz (Strafrahmen 4 360 € und 7 270 €, gerichtlich strafbare Taten) | `tiermehl_hoechstbetrag_beispiele`, `strafe_grenze_2002`

namespace AustrianLawLean.TiermehlG.Strafen

open AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen AustrianLawLean.TiermehlG.Geltung

/-- Die Tatbestände des § 8 Tiermehl-Gesetz (Fassung ab 1. 1. 2002). -/
inductive Tat where
  /-- § 8 Z 1: entgegen § 3 verfüttert. -/
  | verfuettern
  /-- § 8 Z 2: entgegen § 4 Abs 1, 2 oder 4 in Verkehr bringt, handelt, einführt oder ausführt. -/
  | inVerkehr
  /-- § 8 Z 3: entgegen § 4 Abs 3 herstellt. -/
  | herstellen
  /-- § 8 Z 4: entgegen einer auf diesem Bundesgesetz beruhenden Verordnung handelt. -/
  | verordnung
  deriving DecidableEq, Repr

/-- Höchstbetrag der Geldstrafe „bis zu“ in Cent: Z 1 4 360 €, Z 2 bis 4 7 270 €. -/
def hoechstbetrag : Tat → Nat
  | .verfuettern => 436000
  | .inVerkehr => 727000
  | .herstellen => 727000
  | .verordnung => 727000

/-- Ausgang des § 8 für einen Tatbestand an einem Tag. -/
inductive Ausgang where
  /-- Verwaltungsübertretung, Geldstrafe bis zum angegebenen Höchstbetrag (Cent). -/
  | verwaltungsuebertretung (hoechstCent : Nat)
  /-- Gerichtlich strafbare Handlung: § 8 greift nicht. -/
  | gerichtlichStrafbar
  /-- Die Tat war nach der damals kundgemachten Fassung nicht verboten; die rückwirkende Verordnung macht sie nicht strafbar (§ 1 Abs 1 VStG). -/
  | keineStrafeVorKundmachung
  /-- Nicht entschieden. -/
  | offen
  /-- Vor dem 1. Jänner 2002: die Fassung des § 8 ist nicht gelesen. -/
  | nichtGelesen
  deriving DecidableEq, Repr

/-- § 8 an dem Tag `stichtag` für einen erfüllten Tatbestand `t`: Der Vorrang der gerichtlich strafbaren Handlung ist eine Wertung
(`gerichtlich`). Liegt der Tag zwischen dem angeordneten Inkrafttreten einer Anpassung und ihrer Kundmachung, kommt es darauf an, ob die Tat
schon nach der vorher kundgemachten Fassung verboten war (`vorherStrafbar`, sonst nicht gelesen): `ja` lässt die Strafe (die Drohung des
§ 8 ist seit 1. Jänner 2002 dieselbe), `nein` schließt sie vor dem Kundmachungstag aus, am Kundmachungstag selbst bleibt es `offen`. -/
def strafeAm (stichtag : Datum) (t : Tat) (gerichtlich vorherStrafbar : Wertung) : Ausgang :=
  if stichtag.lt strafFassung then .nichtGelesen
  else match gerichtlich with
    | .ja => .gerichtlichStrafbar
    | .offen => .offen
    | .nein =>
      match rueckwirkend stichtag, vorherStrafbar with
      | none, _ => .verwaltungsuebertretung (hoechstbetrag t)
      | some _, .ja => .verwaltungsuebertretung (hoechstbetrag t)
      | some _, .offen => .offen
      | some _, .nein =>
          if stichtag = kundmachung2002 ∨ stichtag = kundmachung2004 then .offen else .keineStrafeVorKundmachung

/-- Ausgewiesen (wertet die Definition aus). Die Höchstbeträge sind genau die Beträge des Wortlauts: 4 360 € (Z 1) und 7 270 € (Z 2 bis 4), in Cent. -/
theorem tiermehl_hoechstbetrag_beispiele :
    hoechstbetrag .verfuettern = 436000 ∧ hoechstbetrag .inVerkehr = 727000 ∧
    hoechstbetrag .herstellen = 727000 ∧ hoechstbetrag .verordnung = 727000 := by
  decide

/-- Nicht-Trivial: Das Verfüttern hat den niedrigeren Höchstbetrag als die übrigen Tatbestände (Wortlaut: „im Falle der Z 1 … 4 360 €“). -/
theorem verfuettern_niedriger : ∀ t : Tat, t ≠ .verfuettern → hoechstbetrag .verfuettern < hoechstbetrag t := by
  intro t ht
  cases t <;> first | exact absurd rfl ht | decide

/-- Ausgewiesen (wertet die Definition aus). Gerichtlich strafbare Taten fallen ab dem 1. Jänner 2002 aus § 8 heraus. -/
theorem gerichtlich_nicht_vu (t : Tat) (v : Wertung) : strafeAm ⟨2002, 1, 1⟩ t .ja v = .gerichtlichStrafbar := by
  rfl

/-- Ausgewiesen (wertet die Definition aus). Beispiel (Grenzfall 1. Jänner 2002): ab diesem Tag gilt der Rahmen des § 8; am Vortag ist er nicht gelesen. -/
theorem strafe_grenze_2002 :
    strafeAm ⟨2001, 12, 31⟩ .verfuettern .nein .ja = .nichtGelesen ∧
    strafeAm ⟨2002, 1, 1⟩ .verfuettern .nein .ja = .verwaltungsuebertretung 436000 := by
  decide

/-- Rückwirkung (§ 1 Abs 1 VStG): Eine Tat, die erst die rückwirkende Verordnung verbietet, ist vor der Kundmachung nicht strafbar,
am Kundmachungstag selbst `offen`, ab dem Folgetag strafbar. -/
theorem strafe_rueckwirkung :
    strafeAm ⟨2004, 5, 15⟩ .verfuettern .nein .nein = .keineStrafeVorKundmachung ∧
    strafeAm ⟨2004, 7, 21⟩ .verfuettern .nein .nein = .offen ∧
    strafeAm ⟨2004, 7, 22⟩ .verfuettern .nein .nein = .verwaltungsuebertretung 436000 ∧
    strafeAm ⟨2004, 5, 15⟩ .verfuettern .nein .ja = .verwaltungsuebertretung 436000 ∧
    strafeAm ⟨2004, 5, 15⟩ .verfuettern .nein .offen = .offen ∧
    strafeAm ⟨2002, 6, 20⟩ .inVerkehr .nein .nein = .offen ∧
    strafeAm ⟨2002, 6, 19⟩ .inVerkehr .nein .nein = .keineStrafeVorKundmachung := by
  decide

/-- Beispiel: Ist nicht festgestellt, ob die Tat gerichtlich strafbar ist, bleibt der Ausgang offen. -/
theorem strafe_beispiel_offen : strafeAm ⟨2026, 12, 29⟩ .inVerkehr .offen .ja = .offen := by
  rfl

/-- Beispiel: Verwaltungsübertretung mit Höchstbetrag 7 270 € für das Inverkehrbringen (Z 2). -/
theorem beispiel_inverkehr : strafeAm ⟨2026, 12, 29⟩ .inVerkehr .nein .offen = .verwaltungsuebertretung 727000 := by
  rfl

end AustrianLawLean.TiermehlG.Strafen
