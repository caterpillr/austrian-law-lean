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
  nur „gemäß den Bedingungen“ der Entscheidung 2001/9/EG; Z 2 nach der Richtlinie 70/524/EWG; Z 5 nur für „zum menschlichen Verzehr
  geeignetem tierischem Fett“. Z 4 (Milch und Milchprodukte) ist ohne weitere Bedingung. Ob die Bedingungen erfüllt sind, ist eine Tatsache
  der Eingabe (`bedingungen`, drei Werte, keine Voreinstellung). Lesart: Die Worte der Z 5 „und als Bestandteil von
  Zusatzstoffzubereitungen“ gehören zu diesen Bedingungen; ob sie eine weitere Voraussetzung oder eine zweite Verwendung nennen, entscheidet
  das Modell nicht (im Zweifel `offen` eingeben).
* **Fassung 2004** (§ 3 Abs 1 bis 3): Satz 1 verbietet die dort genannten Stoffe an Nutztiere, Satz 2 tierische Proteine und tierisches Fett an
  Wiederkäuer. Lesart: Satz 2 gilt ohne den Begriff „Nutztier“, den er nicht nennt; Satz 1 behält ihn. Nach Abs 2 gilt das Verbot nicht, sofern
  die Verordnungen (EG) Nr. 999/2001 und 1774/2002 oder darauf beruhende Vorschriften Ausnahmen festlegen. Diese sind nicht modelliert und
  nicht gelesen: Ob eine greift, ist die Eingabe `bedingungen` (`ja` ausgenommen, `nein` verboten, `offen` offen); das Feld `ausnahme` wird
  ab 2004 nicht gelesen. Wer ein Nutztier ist, bestimmt seit 2004 die Verordnung (EG) Nr. 1774/2002: Ist das Tier kein Nutztier zur
  Nahrungsmittelproduktion (etwa ein Pelztier) und kein Wiederkäuer, ist das Ergebnis `offen`.

## Lesarten und Annahmen (bitte lesen)

* **Eingabe `vtp`** heißt: Der Stoff fällt unter das Verbot, das in der Fassung des Stichtags für diese Tiere gilt. Bis 30. April 2004 ist das
  ein Stoff des § 2 Abs 1 (samt tierischen Fetten), ab 1. Mai 2004 ein in § 3 Abs 1 genannter Stoff (Satz 1 nennt kein Fett, Satz 2 für
  Wiederkäuer schon) oder ein Futtermittel, das ihn enthält (§ 3 Abs 3).
* **Eingabe `wiederkaeuer`** bezieht sich auf die Tiere, an die verfüttert wird (§ 3 Abs 2 Z 1, Z 3, Z 5: „in der Ernährung für
  andere Tiere als Wiederkäuer“).
* **Eier (Anpassung 2002, § 3 Abs 2 Z 4 neu)**: „Milch und Milchprodukten sowie Eiern und Eiprodukten“. Eier haben einen eigenen Fall
  (`Ausnahme.eier`): vor dem 1. April 2002 ohne Ausnahme, danach ausgenommen.
* **Z 2 (Gelatine)** nennt die Herkunft der Gelatine („von anderen Tieren als Wiederkäuern“) und den Zweck („zur Umhüllung von Zusatzstoffen“).
  Beides fasst das Modell in `bedingungen` (Lesart; die Tatsachen müssen festgestellt sein). Die Richtlinie 70/524/EWG bestimmt nur die Zusatzstoffe.
* **Bedingungen sind notwendig:** Ist die Ausnahme an Bedingungen geknüpft, die nicht festgestellt sind, ist das Ergebnis `offen`;
  sind sie nicht erfüllt (`nein`), gilt das Verbot. Ist die Ausnahme nicht erfüllt, bleibt das Verbot des § 3; andere Regeln (§ 4 Abs 3, Tierseuchenrecht) sind nicht geprüft.

## Nicht modelliert

* § 2 Abs 1 (Begriffsliste): als Tatsache `vtp` eingegeben, nicht geprüft.
* Die Entscheidung 2001/9/EG und die Richtlinie 70/524/EWG: als Bedingungen eingegeben.
* § 4 (Herstellen, In-Verkehr-Bringen, Einfuhr, Ausfuhr, Deklaration), § 5 (Sicherstellung, entfällt 2004), § 6 (Abfälle),
  § 7 (Verordnungsermächtigung): nicht modelliert; § 4 Abs 5 (undeklarierte VTP gelten als erfasst) nicht.
* Die EU-Verordnungen 999/2001 und 1774/2002 selbst, auch ob und in welcher Fassung sie heute noch gelten (nicht geprüft).
* § 1 in der Fassung 2004: Er erlaubt die Verwendung tierischer Nebenprodukte in Futter- oder Düngemitteln nur nach den beiden
  EU-Verordnungen. Dieses Gebot (Düngemittel eingeschlossen) ist nicht modelliert.
* Die Fassung von § 2 und § 3 vom 1. 1. bis 10. 7. 2001 (`stand` gibt dafür `none`).

## Beispiele und Sätze

Jeder Satz wird an einem Beispiel gezeigt; `Fall` nennt die Tatsachen. Hauptsatz: Ohne Ausnahme und bei einem Stoff und Nutztier
ist die Verfütterung verboten (`verboten_ohne_ausnahme`, ab 2004 ohne EU-Ausnahme). Der Wiederkäuer-Vorbehalt ist der Grund, warum
Fischmehl an Rinder in der Grundfassung verboten bleibt, auch wenn die Bedingungen erfüllt sind (`wiederkaeuer_schliesst_fischmehl_aus`).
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
  /-- § 3 Abs 2 Z 4: Milch und Milchprodukte an Nutztiere. -/
  | milch
  /-- § 3 Abs 2 Z 4 in der Fassung der Anpassung 2002: Eier und Eiprodukte (vorher keine Ausnahme). -/
  | eier
  /-- § 3 Abs 2 Z 5: zum menschlichen Verzehr geeignetes tierisches Fett in der Ernährung für andere Tiere als Wiederkäuer und als Bestandteil von Zusatzstoffzubereitungen (Bedingungen siehe Kopf). -/
  | fett
  deriving DecidableEq, Repr

/-- Der zu prüfende Fall: nur Tatsachen, keine Voreinstellungen. -/
structure Fall where
  /-- Tatsache: die Tiere, an die verfüttert wird, sind Nutztiere zur Nahrungsmittelproduktion (§ 3 Abs 1 Grundfassung; Wild eingeschlossen nach § 2 Abs 2 Grundfassung, in der Fassung 2004 nicht mehr geregelt). -/
  nutztierNahrung : Bool
  /-- Tatsache: die Tiere sind Wiederkäuer. -/
  wiederkaeuer : Bool
  /-- Tatsache: der Stoff fällt unter das Verbot der Fassung des Stichtags für diese Tiere (bis 30. 4. 2004: § 2 Abs 1; danach: § 3 Abs 1 und 3; siehe Kopf). -/
  vtp : Bool
  /-- Die Ausnahme, auf die sich berufen wird (`keine`, wenn keine). -/
  ausnahme : Ausnahme
  /-- Tatsache: die Bedingungen der Ausnahme (Entscheidung 2001/9/EG; bei Gelatine Herkunft und Umhüllungszweck; bei Fett die Voraussetzungen der Z 5) sind erfüllt. Ab 1. Mai 2004: eine Ausnahme nach EU-Recht (§ 3 Abs 2 n. F.) greift. `offen`, wenn nicht festgestellt. -/
  bedingungen : Wertung

/-- Das Ergebnis. `nichtErfasst` ist nicht „erlaubt“: andere Regeln gelten weiter. -/
inductive Ergebnis where
  /-- Die Verfütterung ist nach § 3 verboten. -/
  | verboten
  /-- Eine Ausnahme des § 3 Abs 2 gilt. -/
  | ausgenommen
  /-- § 3 erfasst den Fall nicht (kein vom Verbot erfasster Stoff; bis 30. April 2004 auch: keine Nutztiere zur Nahrungsmittelproduktion). -/
  | nichtErfasst
  /-- Nicht entschieden: eine Bedingung ist nicht festgestellt, oder die Antwort hängt ab 2004 am EU-Recht. -/
  | offen
  deriving DecidableEq, Repr

/-- Ausgang einer Ausnahme, die an Bedingungen geknüpft ist: notwendig, also `nein` heißt Verbot, `offen` bleibt offen. -/
def bedingungsAusgang : Wertung → Ergebnis
  | .ja => .ausgenommen
  | .nein => .verboten
  | .offen => .offen

/-- Das Ergebnis des § 3 in der Fassung `s`. Bis 2004: Ausnahmen des § 3 Abs 2 (`ausnahme`, `bedingungen`). Fassung 2004: Satz 2
(Wiederkäuer) gilt ohne den Begriff „Nutztier“; andere Tiere, die keine Nutztiere zur Nahrungsmittelproduktion sind, bleiben `offen`;
sonst entscheidet, ob eine Ausnahme nach EU-Recht greift (`bedingungen`). -/
def ergebnis (s : Stand) (f : Fall) : Ergebnis :=
  match s with
  | .anpassung2004 =>
      if !f.vtp then .nichtErfasst
      else if !f.wiederkaeuer && !f.nutztierNahrung then .offen
      else bedingungsAusgang f.bedingungen
  | _ =>
      if !f.nutztierNahrung || !f.vtp then .nichtErfasst
      else match f.ausnahme with
        | .keine => .verboten
        | .milch => .ausgenommen
        | .eier => if s = .grundfassung then .verboten else .ausgenommen
        | .gelatine => bedingungsAusgang f.bedingungen
        | .fischmehl | .dicalciumHydrolysat =>
            if f.wiederkaeuer then .verboten else bedingungsAusgang f.bedingungen
        | .fett =>
            if f.wiederkaeuer then (if f.bedingungen = .nein then .verboten else .offen) else bedingungsAusgang f.bedingungen

/-- Das Ergebnis am Tag `stichtag`; `none`, wenn für diesen Tag keine Fassung gelesen ist. -/
def ergebnisAm (stichtag : AustrianLawLean.Grundlagen.Datum) (f : Fall) : Option Ergebnis :=
  (stand stichtag).map (fun s => ergebnis s f)

/-- Beispielfall: Schwein (kein Wiederkäuer), Stoff des § 2 Abs 1, Ausnahme Fischmehl (§ 3 Abs 2 Z 1), Bedingungen `b`. -/
def fischmehlSchwein (b : Wertung) : Fall :=
  { nutztierNahrung := true, wiederkaeuer := false, vtp := true, ausnahme := .fischmehl, bedingungen := b }

/-- Derselbe Fall beim Rind (Wiederkäuer). -/
def fischmehlRind (b : Wertung) : Fall :=
  { nutztierNahrung := true, wiederkaeuer := true, vtp := true, ausnahme := .fischmehl, bedingungen := b }

/-- Ohne Ausnahme (bis 2004: keine des § 3 Abs 2 geltend gemacht; ab 2004: keine nach EU-Recht, `bedingungen = .nein`) ist die
Verfütterung eines erfassten Stoffs an Nutztiere zur Nahrungsmittelproduktion verboten, in jeder gelesenen Fassung. -/
theorem verboten_ohne_ausnahme (s : Stand) (w : Bool) :
    ergebnis s { nutztierNahrung := true, wiederkaeuer := w, vtp := true, ausnahme := .keine, bedingungen := .nein } = .verboten := by
  cases s <;> cases w <;> rfl

/-- Der Wiederkäuer-Vorbehalt (Grundfassung): Fischmehl an Rinder bleibt verboten, auch wenn die Bedingungen erfüllt sind. -/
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

/-- Beispiel: Milch an Wiederkäuer ist nach der Fassung 2002 ausgenommen. Nach der Fassung 2004 erfasst Satz 2 sie dem Wortlaut nach; ob eine
Ausnahme des EU-Rechts greift, ist nicht festgestellt: `offen`. -/
theorem beispiel_milch_2002_und_2004 :
    ergebnis .anpassung2002 { nutztierNahrung := true, wiederkaeuer := true, vtp := true, ausnahme := .milch, bedingungen := .offen } = .ausgenommen ∧
    ergebnis .anpassung2004 { nutztierNahrung := true, wiederkaeuer := true, vtp := true, ausnahme := .milch, bedingungen := .offen } = .offen := by
  constructor <;> rfl

/-- Beispiel (Fassung 2004): Ein Tier, das kein Nutztier zur Nahrungsmittelproduktion ist und kein Wiederkäuer, bleibt `offen`; ein nicht
erfasster Stoff ist `nichtErfasst`. -/
theorem beispiel_2004_kein_lebensmitteltier :
    ergebnis .anpassung2004 { nutztierNahrung := false, wiederkaeuer := false, vtp := true, ausnahme := .keine, bedingungen := .offen } = .offen ∧
    ergebnis .anpassung2004 { nutztierNahrung := false, wiederkaeuer := false, vtp := false, ausnahme := .keine, bedingungen := .offen } = .nichtErfasst := by
  constructor <;> rfl

/-- Beispiel (Z 5, Fett an Schweine): nur mit erfüllten Voraussetzungen ausgenommen. -/
theorem beispiel_fett :
    ergebnis .grundfassung { nutztierNahrung := true, wiederkaeuer := false, vtp := true, ausnahme := .fett, bedingungen := .ja } = .ausgenommen ∧
    ergebnis .grundfassung { nutztierNahrung := true, wiederkaeuer := false, vtp := true, ausnahme := .fett, bedingungen := .nein } = .verboten := by
  constructor <;> rfl

/-- Beispiel: Eier waren vor dem 1. April 2002 nicht ausgenommen, danach schon. -/
theorem beispiel_eier :
    ergebnis .grundfassung { nutztierNahrung := true, wiederkaeuer := false, vtp := true, ausnahme := .eier, bedingungen := .offen } = .verboten ∧
    ergebnis .anpassung2002 { nutztierNahrung := true, wiederkaeuer := false, vtp := true, ausnahme := .eier, bedingungen := .offen } = .ausgenommen := by
  constructor <;> rfl

/-- Beispiel (Z 2 und Z 3): Gelatine nur mit erfüllten Voraussetzungen; Dicalciumphosphat nicht an Wiederkäuer. -/
theorem beispiel_gelatine_dicalcium :
    ergebnis .grundfassung { nutztierNahrung := true, wiederkaeuer := true, vtp := true, ausnahme := .gelatine, bedingungen := .ja } = .ausgenommen ∧
    ergebnis .grundfassung { nutztierNahrung := true, wiederkaeuer := false, vtp := true, ausnahme := .gelatine, bedingungen := .offen } = .offen ∧
    ergebnis .grundfassung { nutztierNahrung := true, wiederkaeuer := false, vtp := true, ausnahme := .dicalciumHydrolysat, bedingungen := .ja } = .ausgenommen ∧
    ergebnis .grundfassung { nutztierNahrung := true, wiederkaeuer := true, vtp := true, ausnahme := .dicalciumHydrolysat, bedingungen := .ja } = .verboten := by
  refine ⟨rfl, rfl, rfl, rfl⟩

/-- Beispiel über den Stichtag: am 31. Dezember 2000 ist keine Fassung gelesen; am 1. April 2002 gilt die Fassung 2002. -/
theorem beispiel_stichtag :
    ergebnisAm ⟨2000, 12, 31⟩ (fischmehlSchwein .ja) = none ∧
    ergebnisAm ⟨2002, 4, 1⟩ (fischmehlSchwein .ja) = some .ausgenommen := by
  constructor <;> rfl

end AustrianLawLean.TiermehlG.Verfuetterung
