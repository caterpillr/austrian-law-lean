import AustrianLawLean.TiermehlG.Geltung
import AustrianLawLean.Grundlagen.Wertung

/-!
# Tiermehl-Gesetz: Verfütterungsverbot für verarbeitete tierische Proteine (§ 2 Abs 1, § 3)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Tiermehl-Gesetz (Gesetzesnummer 20001064); § 3 in der Fassung `NOR40019341` (ab 11. 7. 2001), § 2 Abs 2 in
`NOR40016912`, Anpassungsverordnung 2002 (`NOR40050155`, § 1 Z 1 bis 3, ab 1. 4. 2002), Anpassungsverordnung 2004 (`NOR40054474`,
Art 1, ab 1. 5. 2004). Zitate aus dem Wortlaut stehen wörtlich im Modul.

## Geltungsbeginn

Das Gesetz gilt seit 1. Jänner 2001 (§ 9 Abs 1). Gelesen ist die Fassung von § 3 ab 11. Juli 2001 (NOR40019341), dann die
Anpassung 2002 ab 1. April 2002 und die Anpassung 2004 ab 1. Mai 2004 (`TiermehlG.Geltung`). Ergebnisse vor 11. Juli 2001 gibt
`ergebnisAm` als `none` aus; `beispiel_stichtag` und `stand_vor_2001` (Tag vor dem 11. Juli 2001) zeigen die Grenze. Übergangsbestimmungen zu § 3 enthält das Gesetz nicht; die Anpassungen
enthalten ihre Inkraftsetzung (§ 2 bzw. Art 2).

## Was modelliert ist

* **§ 3 Abs 1** (Grundfassung): „Die Verfütterung von verarbeiteten tierischen Proteinen an Nutztiere, die zur
  Nahrungsmittelproduktion gehalten, gemästet oder gezüchtet werden, ist verboten.“ Nutztiere schließen frei lebendes Wild ein
  (§ 2 Abs 2). Das Verbot erfasst die Tatbestandsmerkmale der Eingabe `Fall`: Tierart, Stoff und Ausnahme.
* **§ 3 Abs 2** (Grundfassung): Ausnahmen Z 1 bis Z 5. Z 1, Z 3 und Z 5 gelten nur für andere Tiere als Wiederkäuer; Z 1 und Z 3
  nur „gemäß den Bedingungen“ der Entscheidung 2001/9/EG; Z 2 nach der Richtlinie 70/524/EWG. Z 4 (Milch und Milchprodukte) ist
  ohne weitere Bedingung. Ob die Bedingungen erfüllt sind, ist eine Tatsache der Eingabe (`bedingungen`, drei Werte, keine
  Voreinstellung).
\1\n  Lesart: Satz 2 (Wiederkäuer) gilt ohne den Begriff „Nutztier“, wie der Wortlaut ihn nicht nennt; Satz 1 behält ihn. Ob eine\n  Ausnahme nach EU-Recht vorliegt, prüft das Modell nicht: Ohne Ausnahme ist das Verbot (`verboten`) nur unter der Annahme gesetzt,\n  dass keine EU-Ausnahme gilt (Lesart, im Ergebnis genannt). Ob andere Tierarten (etwa Pelztiere) „Nutztiere“ sind, ist nicht geprüft. Ein Ergebnis mit einer solchen Ausnahme ist daher `offen`.
  (Die EU-Verordnungen sind nicht modelliert.)

## Lesarten und Annahmen (bitte lesen)

\1\n  Unter der Fassung 2004 nennt § 3 Abs 1 Satz 2 „tierische Proteine und tierisches Fett“ für Wiederkäuer; die Eingabe `vtp` muss\n  das Fett dann mit erfassen (Lesart).
* **Eingabe `wiederkaeuer`** bezieht sich auf die Tiere, an die verfüttert wird (§ 3 Abs 2 Z 1, Z 3, Z 5: „in der Ernährung für
  andere Tiere als Wiederkäuer“).
* **Eier (Anpassung 2002, § 3 Abs 2 Z 4 neu)**: Der Wortlaut nennt „Milch und Milchprodukten sowie Eiern und Eiprodukten“. Das Modell
  kennt dafür keinen eigenen Fall: Eier sind als `milch` einzugeben, und dann gilt die Ausnahme ab 1. April 2002 zu Recht. Für 2001 gibt
  es keine Eier-Ausnahme; ein Eintrag als `milch` mit einem Datum vor dem 1. April 2002 wäre falsch. Ob Eier unter die Erweiterung des
  § 2 Abs 1 fallen, ist nicht geprüft (`vtp` ist einzugeben).
* **Z 2 (Gelatine)** nennt die Herkunft der Gelatine („von anderen Tieren als Wiederkäuern“) und den Zweck („zur Umhüllung von Zusatzstoffen“).
  Beides fasst das Modell in `bedingungen` (Lesart; die Tatsachen müssen festgestellt sein). Die Richtlinie 70/524/EWG bestimmt nur die Zusatzstoffe.
* **Bedingungen sind notwendig:** Ist die Ausnahme an Bedingungen geknüpft, die nicht festgestellt sind, ist das Ergebnis `offen`;
  sind sie nicht erfüllt (`nein`), gilt das Verbot. Ist die Ausnahme nicht erfüllt, bleibt das Verbot des § 3; andere Regeln (§ 4 Abs 3, Tierseuchenrecht) sind nicht geprüft.

## Nicht modelliert

* § 2 Abs 1 (Begriffsliste): als Tatsache `vtp` eingegeben, nicht geprüft.
* § 3 Abs 2 Z 5 (Fett): „zum menschlichen Verzehr geeignet“ ist als Eingabe vorausgesetzt (`ausnahme = .fett` heißt: geeignet). Die Zweitbedingung „als Bestandteil von Zusatzstoffzubereitungen“ ist nicht geprüft; die Ausnahme gilt in diesem Modell ohne Bedingungen.\n\\1 der Entscheidung 2001/9/EG und der Richtlinie 70/524/EWG: als Bedingungen eingegeben.
* § 4 (Herstellen, In-Verkehr-Bringen, Einfuhr, Ausfuhr, Deklaration), § 5 (Sicherstellung, entfällt 2004), § 6 (Abfälle),
  § 7 (Verordnungsermächtigung): nicht modelliert; § 4 Abs 5 (undeklarierte VTP gelten als erfasst) nicht.
* Die EU-Verordnungen 999/2001 und 1774/2002 selbst.
* Die Fassung von § 2 und § 3 vom 1. 1. bis 10. 7. 2001 (`stand` gibt dafür `none`).

## Beispiele und Sätze

Jeder Satz wird an einem Beispiel gezeigt; `Fall` nennt die Tatsachen. Hauptsatz: Ohne Ausnahme und bei einem Stoff und Nutztier
ist die Verfütterung verboten, in jeder Fassung (`verboten_ohne_ausnahme`). Der Wiederkäuer-Vorbehalt ist der Grund, warum
Fischmehl an Rinder verboten bleibt, auch wenn die Bedingungen erfüllt sind (`wiederkaeuer_schliesst_fischmehl_aus`).
-/
-- Modultabelle: § 2 Abs 1, § 3 Abs 1 und 2 Tiermehl-Gesetz (Verbot der Verfütterung, Ausnahmen Z 1 bis 5), Anpassungen 2002 und 2004 | `verboten_ohne_ausnahme`, `wiederkaeuer_schliesst_fischmehl_aus`, `beispiel_schwein_fischmehl_erfuellt`

namespace AustrianLawLean.TiermehlG.Verfuetterung

open AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen AustrianLawLean.TiermehlG.Geltung

/-- Ausnahmen des § 3 Abs 2 Tiermehl-Gesetz (Grundfassung). -/
inductive Ausnahme where
  /-- Keine Ausnahme. -/
  | keine
  /-- § 3 Abs 2 Z 1: Fischmehl in der Ernährung für andere Tiere als Wiederkäuer, unter den Bedingungen der Entscheidung 2001/9/EG. -/
  | fischmehl
  /-- § 3 Abs 2 Z 2: Gelatine von anderen Tieren als Wiederkäuern zur Umhüllung von Zusatzstoffen (Richtlinie 70/524/EWG). -/
  | gelatine
  /-- § 3 Abs 2 Z 3: Dicalciumphosphate und hydrolysierte Proteine in der Ernährung für andere Tiere als Wiederkäuer, unter den Bedingungen der Entscheidung 2001/9/EG. -/
  | dicalciumHydrolysat
  /-- § 3 Abs 2 Z 4: Milch und Milchprodukte an Nutztiere (Grundfassung; Anpassung 2002: auch Eier und Eiprodukte). -/
  | milch
  /-- § 3 Abs 2 Z 5: zum menschlichen Verzehr geeignetes tierisches Fett in der Ernährung für andere Tiere als Wiederkäuer und als Bestandteil von Zusatzstoffzubereitungen. -/
  | fett
  deriving DecidableEq, Repr

/-- Der zu prüfende Fall: nur Tatsachen, keine Voreinstellungen. -/
structure Fall where
  /-- Tatsache: die Tiere, an die verfüttert wird, sind Nutztiere zur Nahrungsmittelproduktion (§ 3 Abs 1 Grundfassung; Wild eingeschlossen nach § 2 Abs 2 Grundfassung, in der Fassung 2004 nicht mehr geregelt). -/
  nutztierNahrung : Bool
  /-- Tatsache: die Tiere sind Wiederkäuer. -/
  wiederkaeuer : Bool
  /-- Tatsache: der Stoff ist ein Stoff des § 2 Abs 1 (in der Fassung des Stichtags, siehe Kopf). -/
  vtp : Bool
  /-- Die Ausnahme, auf die sich berufen wird (`keine`, wenn keine). -/
  ausnahme : Ausnahme
  /-- Tatsache: die Bedingungen der Ausnahme (Entscheidung 2001/9/EG; bei Gelatine Herkunft und Umhüllungszweck) sind erfüllt. `offen`, wenn nicht festgestellt. -/
  bedingungen : Wertung

/-- Das Ergebnis. `nichtErfasst` ist nicht „erlaubt“: andere Regeln gelten weiter. -/
inductive Ergebnis where
  /-- Die Verfütterung ist nach § 3 verboten. -/
  | verboten
  /-- Eine Ausnahme des § 3 Abs 2 gilt. -/
  | ausgenommen
  /-- § 3 erfasst den Fall nicht (keine Nutztiere zur Nahrungsmittelproduktion oder kein Stoff des § 2 Abs 1). -/
  | nichtErfasst
  /-- Nicht entschieden: eine Bedingung ist nicht festgestellt. -/
  | offen
  deriving DecidableEq, Repr

/-- Ausgang einer Ausnahme, die an Bedingungen geknüpft ist: notwendig, also `nein` heißt Verbot, `offen` bleibt offen. -/
def bedingungsAusgang : Wertung → Ergebnis
  | .ja => .ausgenommen
  | .nein => .verboten
  | .offen => .offen

/-- Das Ergebnis des § 3 in der Fassung `s`. Fassung 2004: Satz 2 (Wiederkäuer) gilt ohne den Begriff „Nutztier“; Ausnahmen nach EU-Recht
sind `offen`; ohne Ausnahme gilt das Verbot unter der Annahme, dass keine EU-Ausnahme zutrifft (Kopf). Fassung bis 2002: wie oben. -/
def ergebnis (s : Stand) (f : Fall) : Ergebnis :=
  match s with
  | .anpassung2004 =>
      if f.wiederkaeuer && f.vtp then
        (if f.ausnahme = .keine then .verboten else .offen)
      else if !f.nutztierNahrung || !f.vtp then .nichtErfasst
      else if f.ausnahme = .keine then .verboten else .offen
  | _ =>
      if !f.nutztierNahrung || !f.vtp then .nichtErfasst
      else match f.ausnahme with
        | .keine => .verboten
        | .milch => .ausgenommen
        | .gelatine => bedingungsAusgang f.bedingungen
        | .fischmehl | .dicalciumHydrolysat =>
            if f.wiederkaeuer then .verboten else bedingungsAusgang f.bedingungen
        | .fett => if f.wiederkaeuer then .verboten else .ausgenommen

/-- Das Ergebnis am Tag `d`; `none`, wenn für diesen Tag keine Fassung gelesen ist. -/
def ergebnisAm (stichtag : AustrianLawLean.Grundlagen.Datum) (f : Fall) : Option Ergebnis :=
  (stand stichtag).map (fun s => ergebnis s f)

/-- Beispielfall: Schwein (kein Wiederkäuer), Stoff des § 2 Abs 1, Ausnahme Fischmehl (§ 3 Abs 2 Z 1), Bedingungen `b`. -/
def fischmehlSchwein (b : Wertung) : Fall :=
  { nutztierNahrung := true, wiederkaeuer := false, vtp := true, ausnahme := .fischmehl, bedingungen := b }

/-- Derselbe Fall beim Rind (Wiederkäuer). -/
def fischmehlRind (b : Wertung) : Fall :=
  { nutztierNahrung := true, wiederkaeuer := true, vtp := true, ausnahme := .fischmehl, bedingungen := b }

/-- Hauptsatz: Ohne Ausnahme ist die Verfütterung eines Stoffs des § 2 Abs 1 an Nutztiere verboten, in jeder Fassung,
für Wiederkäuer und andere Tiere und unabhängig von den Bedingungen. -/
theorem verboten_ohne_ausnahme (s : Stand) (w : Bool) (b : Wertung) :
    ergebnis s { nutztierNahrung := true, wiederkaeuer := w, vtp := true, ausnahme := .keine, bedingungen := b } = .verboten := by
  cases s <;> cases w <;> cases b <;> rfl

/-- Der Wiederkäuer-Vorbehalt: Fischmehl an Rinder bleibt verboten, auch wenn die Bedingungen erfüllt sind. -/
theorem wiederkaeuer_schliesst_fischmehl_aus (b : Wertung) : ergebnis .grundfassung (fischmehlRind b) = .verboten := by
  cases b <;> rfl

/-- Beispiel (Ausgang „ausgenommen“): Schwein, Fischmehl, Bedingungen erfüllt. -/
theorem beispiel_schwein_fischmehl_erfuellt : ergebnis .grundfassung (fischmehlSchwein .ja) = .ausgenommen := by
  rfl

/-- Beispiel (Ausgang „verboten“): Schwein, Fischmehl, Bedingungen nicht erfüllt. -/
theorem beispiel_schwein_fischmehl_nicht_erfuellt : ergebnis .grundfassung (fischmehlSchwein .nein) = .verboten := by
  rfl

/-- Beispiel (Ausgang „offen“): Schwein, Fischmehl, Bedingungen nicht festgestellt. -/
theorem beispiel_schwein_fischmehl_offen : ergebnis .grundfassung (fischmehlSchwein .offen) = .offen := by
  rfl

/-- Beispiel (Ausgang „nicht erfasst“): kein Nutztier zur Nahrungsmittelproduktion. -/
theorem beispiel_nicht_erfasst :
    ergebnis .grundfassung { nutztierNahrung := false, wiederkaeuer := false, vtp := true, ausnahme := .keine, bedingungen := .offen } = .nichtErfasst := by
  rfl

/-- Beispiel: Milch an Nutztiere ist nach der Fassung 2002 ausgenommen, nach der Fassung 2004 nicht mehr sicher
(`offen`: die Ausnahme ist gestrichen, und ob Milch unter die neuen Begriffe fällt, ist eine offene Lesart). -/
theorem beispiel_milch_2002_und_2004 :
    ergebnis .anpassung2002 { nutztierNahrung := true, wiederkaeuer := true, vtp := true, ausnahme := .milch, bedingungen := .offen } = .ausgenommen ∧
    ergebnis .anpassung2004 { nutztierNahrung := true, wiederkaeuer := true, vtp := true, ausnahme := .milch, bedingungen := .offen } = .offen := by
  constructor <;> rfl

/-- Beispiel über den Stichtag: am 31. Dezember 2000 ist keine Fassung gelesen; am 1. April 2002 gilt die Fassung 2002. -/
theorem beispiel_stichtag :
    ergebnisAm ⟨2000, 12, 31⟩ (fischmehlSchwein .ja) = none ∧
    ergebnisAm ⟨2002, 4, 1⟩ (fischmehlSchwein .ja) = some .ausgenommen := by
  constructor <;> rfl

end AustrianLawLean.TiermehlG.Verfuetterung
