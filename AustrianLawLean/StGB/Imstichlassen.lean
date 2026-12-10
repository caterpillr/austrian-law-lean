import AustrianLawLean.Grundlagen.Wertung

/-!
# Imstichlassen eines Verletzten und Unterlassung der Hilfeleistung (§§ 94, 95 StGB)

Fassung: RIS, geltende Fassung vom 10. Dezember 2026, CC BY 4.0. StGB (Gesetzesnummer 10002296): § 94 `NOR40173622`, § 95 `NOR40173623`.
Dieses Modul ist der Anschluss des Verkehrsunfallrechts (`StVO.Unfall`, § 4 StVO) an das Strafrecht: Wer nach einem Unfall einen Verletzten
zurücklässt, kann nach § 4 Abs 2 StVO (Verwaltungsstrafrecht) und nach § 94 StGB (gerichtliches Strafrecht) belangt werden. Die beiden Normen
werden hier getrennt geprüft; wie sie zusammentreffen, regelt das Modell nicht (Konkurrenz, Doppelbestrafungsverbot).

**§ 94 StGB (Imstichlassen eines Verletzten).**
* **Abs 1:** „Wer es unterläßt, einem anderen, dessen Verletzung am Körper (§ 83) er, wenn auch nicht widerrechtlich, verursacht hat, die
  erforderliche Hilfe zu leisten, ist mit Freiheitsstrafe bis zu einem Jahr oder mit Geldstrafe bis zu 720 Tagessätzen zu bestrafen.“
* **Abs 2:** „Hat das Imstichlassen eine schwere Körperverletzung (§ 84 Abs. 1) des Verletzten zur Folge, so ist der Täter mit
  Freiheitsstrafe bis zu zwei Jahren, hat es seinen Tod zur Folge, mit Freiheitsstrafe bis zu drei Jahren zu bestrafen.“
* **Abs 3:** „Der Täter ist entschuldigt, wenn ihm die Hilfeleistung nicht zuzumuten ist. Die Hilfeleistung ist insbesondere dann nicht
  zuzumuten, wenn sie nur unter der Gefahr des Todes oder einer beträchtlichen Körperverletzung oder Gesundheitsschädigung oder unter
  Verletzung anderer überwiegender Interessen möglich wäre.“
* **Abs 4:** „Der Täter ist nach Abs. 1 und 2 nicht zu bestrafen, wenn er schon wegen der Verletzung mit der gleichen oder einer strengeren
  Strafe bedroht ist.“

**§ 95 StGB (Unterlassung der Hilfeleistung).**
* **Abs 1:** „Wer es bei einem Unglücksfall oder einer Gemeingefahr (§ 176) unterläßt, die zur Rettung eines Menschen aus der Gefahr des
  Todes oder einer beträchtlichen Körperverletzung oder Gesundheitsschädigung offensichtlich erforderliche Hilfe zu leisten, ist mit
  Freiheitsstrafe bis zu sechs Monaten oder mit Geldstrafe bis zu 360 Tagessätzen, wenn die Unterlassung der Hilfeleistung jedoch den Tod
  eines Menschen zur Folge hat, mit Freiheitsstrafe bis zu einem Jahr oder mit Geldstrafe bis zu 720 Tagessätzen zu bestrafen, es sei denn,
  daß die Hilfeleistung dem Täter nicht zuzumuten ist.“
* **Abs 2:** „Die Hilfeleistung ist insbesondere dann nicht zuzumuten, wenn sie nur unter Gefahr für Leib oder Leben oder unter Verletzung
  anderer ins Gewicht fallender Interessen möglich wäre.“

## Rechtsprechung

OGH (Justiz) „StGB §94“ (45 Treffer, 10 gelesen), geprüft im Review am 10. Dezember 2026. Zu § 95 StGB wurde nichts abgefragt. Die Wortlaute stehen im RIS; hier nur, was im
Rechtssatz steht (RS-Nummer, ECLI wie im RIS angegeben).

* **Nur vorsätzlich, und zwar mit Wissen oder ernstlichem Für-möglich-Halten (OGH RS0093408 `ECLI:AT:OGH0002:1976:RS0093408`, RS0093422 `ECLI:AT:OGH0002:1976:RS0093422`):**
  „Das Delikt des Imstichlassens eines Verletzten nach dem § 94 StGB kann nur vorsätzlich begangen werden.“ Der Vorsatz „muß nicht nur das Wissen des Täters erfassen, daß er
  jemanden verletzt hat und das Opfer der Hilfe bedarf, der Täter muß vielmehr auch die erforderliche Hilfe unterlassen wollen.“ Und: „§ 94 Abs 1 StGB verlangt (zumindest bedingten)
  Vorsatz: der Täter muß wissen oder es doch ernstlich für möglich halten, daß er einem anderen eine Verletzung zugefügt hat und dieser deshalb einer Hilfe bedarf.“ Das trägt das
  Feld `vorsatz` (Wertung). **Anders als bei § 4 StVO** (`StVO.Unfall`: Wissenmüssen genügt) reicht Fahrlässigkeit hier nicht.
* **Hilfsbedürftigkeit objektiv und erkennbar (OGH RS0093506 `ECLI:AT:OGH0002:1984:RS0093506`, RS0093466 `ECLI:AT:OGH0002:1984:RS0093466`):** „Der Tatbestand des § 94 Abs 1 StGB setzt
  objektiv voraus, daß das Opfer hilfsbedürftig ist; subjektiv muß für den Täter im Tatzeitpunkt diese Hilfsbedürftigkeit erkennbar gewesen sein […].“ Und: „Eine Verletzung am Körper
  indiziert in der Regel die (objektive) Hilfsbedürftigkeit des Opfers; bei einer bloß unerheblichen Beeinträchtigung der körperlichen Integrität des Opfers, mag diese auch dem Begriff der
  Verletzung am Körper entsprechen (sogenannte „Bagatellverletzung“), kann es jedoch (objektiv) an einer Hilfsbedürftigkeit fehlen.“ Das ist die Wertung `hilfeErforderlich`; das Modell
  entscheidet sie nicht (bei einer Bagatellverletzung `offen`).
* **Kein Verschulden an der Verletzung nötig (OGH RS0093449 `ECLI:AT:OGH0002:1976:RS0093449`):** „Die Hilfeleistungspflicht setzt kein Verschulden an der Verletzung voraus.“ Das bestätigt
  den Wortlaut („wenn auch nicht widerrechtlich“) und steht nur als Quelle hier.
* **Die Verständigung der Rettung genügt nicht (OGH RS0093431 `ECLI:AT:OGH0002:1976:RS0093431`):** „Der in § 94 Abs 1 StGB normierten Pflicht wird nicht schon entsprochen, wenn der Täter oder
  ein Dritter die Rettung verständigt oder ärztliche Hilfe anfordert; der primär hilfeleistungspflichtige Täter ist dieser gesetzlichen Verpflichtung erst dann entbunden, wenn der Verletzte
  sachkundige Hilfe von anderer Seite tatsächlich erhält.“ Das ist eine **Präzisierung** von „Hilfe leisten“ (`hilfeGeleistet`: nur wenn der Verletzte die Hilfe tatsächlich erhält).
* **Selbständiges Vorsatzdelikt (OGH RS0091346 `ECLI:AT:OGH0002:1980:RS0091346`):** Das Imstichlassen „stellt keine Qualifizierung einer Fahrlässigkeitstat, sondern eine (allenfalls) mit dem
  vorangegangenen Vorsatzdelikt oder Fahrlässigkeitsdelikt realkonkurrierende selbständige Vorsatzstraftat dar“ (Konkurrenz; nicht modelliert, siehe auch Abs 4).

Zu den übrigen unbestimmten Begriffen („zuzumuten“, „überwiegende Interessen“, § 95: „offensichtlich erforderlich“) wurde nichts gelesen; sie bleiben Wertungen des Aufrufers.

## Spannungen

Keine. Die Rechtssätze oben verlangen Vorsatz und erkennbare Hilfsbedürftigkeit; der Wortlaut „wer es unterläßt“ sagt dazu nichts, das widerspricht ihm nicht (§ 7 Abs 1 StGB, `NOR12029548`: „Wenn das Gesetz nichts anderes bestimmt, ist nur
vorsätzliches Handeln strafbar.“).

## Befunde

* **Drei Verneinungen, drei Ausgänge (`imstich_beispiele`, `abs3_vor_abs4`):** § 94 liefert nur dann einen Strafrahmen, wenn die Verletzung verursacht wurde, Hilfe
  erforderlich war und nicht geleistet wurde, der Täter vorsätzlich handelte, die Hilfe zumutbar war und der Täter nicht schon wegen der Verletzung gleich streng oder strenger bedroht ist.
  Sonst: kein Tatbestand (auch ohne Vorsatz, `ohne_vorsatz_kein_tatbestand`), entschuldigt (Abs 3) oder nicht zu bestrafen (Abs 4). Offene Wertungen ergeben `offen`, nie einen Strafrahmen.
* **Strafrahmen mit Folge (`imstich_strafrahmen`):** ohne Folge Freiheitsstrafe bis zu 12 Monaten (oder 720 Tagessätze), mit schwerer Körperverletzung bis zu 24 Monaten, mit
  Tod bis zu 36 Monaten (Geldstrafe nur nach Abs 1). § 95: bis zu 6 Monaten oder 360 Tagessätzen, mit Todesfolge 12 Monate oder 720 Tagessätze.
* **Annahmen:** Alle Begriffe, die der Wortlaut offen lässt (verursacht, erforderliche Hilfe, Vorsatz, zumutbar, schon wegen der Verletzung gleich streng oder strenger bedroht), sind
  Wertungen des Aufrufers (Voreinstellung `offen`); `.strafbar` setzt also ausdrücklich `vorsatz = ja` voraus. Die Reihenfolge von Abs 3 vor Abs 4 ist Lesart des Modells (der Wortlaut ordnet
  sie nicht). Wie die Strafdrohungen in Abs 4 („mit der gleichen oder einer strengeren Strafe bedroht“) zu vergleichen sind, ist eine Lesart (hier: die Höchstmaße; kein Rechtssatz gelesen).

## Nicht modelliert

* Schuldfragen im Einzelnen (Vorsatz selbst ist nur als Wertung `vorsatz` abgebildet; wann Vorsatz vorliegt, entscheidet der Aufrufer nach den Rechtssätzen oben), Konkurrenz mit anderen
  Delikten, § 176 StGB (Gemeingefahr) als Begriff, Verjährung, Tagessatzhöhe (§ 19 StGB), das Zusammentreffen mit der Verwaltungsübertretung nach § 4 StVO, Rechtsprechung zu § 95 und zu den
  unbestimmten Begriffen („zuzumuten“, „überwiegende Interessen“).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.StGB.Imstichlassen

open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-- Folge des Imstichlassens (§ 94 Abs 2). -/
inductive Folge where
  /-- Keine besondere Folge (Abs 1). -/
  | keine
  /-- Schwere Körperverletzung (§ 84 Abs 1) des Verletzten. -/
  | schwereKoerperverletzung
  /-- Tod des Verletzten. -/
  | tod
  deriving DecidableEq, Repr

/-- Der Sachverhalt für § 94: Wertungen haben die Voreinstellung `offen`. -/
structure Sachverhalt where
  /-- Der Täter hat die Verletzung am Körper (§ 83) des anderen verursacht, wenn auch nicht widerrechtlich (Wertung). -/
  verursacht : Wertung := .offen
  /-- Es war Hilfe erforderlich (Wertung). -/
  hilfeErforderlich : Wertung := .offen
  /-- Der Täter hat die erforderliche Hilfe geleistet. Nach OGH RS0093431 genügt es nicht, dass er oder ein Dritter die Rettung verständigt; maßgebend ist, dass der
      Verletzte sachkundige Hilfe tatsächlich erhält. -/
  hilfeGeleistet : Bool
  /-- Der Täter handelte vorsätzlich: Er wusste oder hielt es ernstlich für möglich, dass er jemanden verletzt hat und dieser Hilfe braucht, und wollte die Hilfe unterlassen
      (OGH RS0093408, RS0093422; Wertung; Fahrlässigkeit genügt nicht). -/
  vorsatz : Wertung := .offen
  /-- Die Hilfeleistung war dem Täter zuzumuten (Abs 3; Wertung; `nein` etwa bei Gefahr des Todes oder einer beträchtlichen Körperverletzung). -/
  zumutbar : Wertung := .offen
  /-- Der Täter ist schon wegen der Verletzung mit der gleichen oder einer strengeren Strafe bedroht (Abs 4; Wertung). -/
  strengerBedroht : Wertung := .offen
  /-- Folge des Imstichlassens. -/
  folge : Folge
  deriving Repr

/-- Ergebnis der Prüfung von § 94. -/
inductive Ergebnis where
  /-- Der Tatbestand ist nicht erfüllt (keine Verursachung, keine erforderliche Hilfe, Hilfe geleistet oder kein Vorsatz). -/
  | keinTatbestand
  /-- Der Täter ist entschuldigt (Abs 3: Hilfe nicht zuzumuten). -/
  | entschuldigt
  /-- Der Täter ist nach Abs 1 und 2 nicht zu bestrafen (Abs 4). -/
  | nichtZuBestrafen
  /-- Strafbar: größte Freiheitsstrafe in Monaten und größte Zahl von Tagessätzen (nur nach Abs 1 wahlweise). -/
  | strafbar (freiheitsstrafeMonate : Nat) (tagessaetze : Option Nat)
  /-- Mindestens eine Wertung ist offen. -/
  | offen
  deriving DecidableEq, Repr

/-- Der Strafrahmen nach Abs 1 und 2: ohne Folge 12 Monate oder 720 Tagessätze, mit schwerer Körperverletzung 24 Monate, mit Tod 36 Monate (je nur Freiheitsstrafe). -/
def rahmen : Folge → Nat × Option Nat
  | .keine => (12, some 720)
  | .schwereKoerperverletzung => (24, none)
  | .tod => (36, none)

/-- § 94: Tatbestand (verursacht, Hilfe erforderlich und nicht geleistet, vorsätzlich), dann Abs 3 (Entschuldigung), dann Abs 4 (Subsidiarität), dann der Strafrahmen.
    `.strafbar` setzt `vorsatz = ja` voraus; ohne Vorsatz `keinTatbestand`, bei offenem Vorsatz `offen`. -/
def beurteile (s : Sachverhalt) : Ergebnis :=
  match und (und s.verursacht s.hilfeErforderlich) (und (ofBool (!s.hilfeGeleistet)) s.vorsatz) with
  | nein => .keinTatbestand
  | offen => .offen
  | ja =>
    match s.zumutbar with
    | nein => .entschuldigt
    | offen => .offen
    | ja =>
      match s.strengerBedroht with
      | ja => .nichtZuBestrafen
      | offen => .offen
      | nein => .strafbar (rahmen s.folge).1 (rahmen s.folge).2

/-- Ein Sachverhalt, in dem alle Voraussetzungen erfüllt sind (Beispiel). -/
def vollerSachverhalt : Sachverhalt :=
  { verursacht := .ja, hilfeErforderlich := .ja, hilfeGeleistet := false, vorsatz := .ja, zumutbar := .ja, strengerBedroht := .nein, folge := .keine }

/-- Befund (§ 94): Alle Ausgänge. Voller Sachverhalt: strafbar; Hilfe geleistet, nicht verursacht, nicht erforderlich oder ohne Vorsatz: kein Tatbestand; unzumutbar: entschuldigt;
    strenger bedroht: nicht zu bestrafen; offene Wertung (auch offener Vorsatz): offen. -/
theorem imstich_beispiele :
    beurteile vollerSachverhalt = .strafbar 12 (some 720) ∧
    beurteile { vollerSachverhalt with hilfeGeleistet := true } = .keinTatbestand ∧
    beurteile { vollerSachverhalt with verursacht := .nein } = .keinTatbestand ∧
    beurteile { vollerSachverhalt with hilfeErforderlich := .nein } = .keinTatbestand ∧
    beurteile { vollerSachverhalt with vorsatz := .nein } = .keinTatbestand ∧
    beurteile { vollerSachverhalt with vorsatz := .offen } = .offen ∧
    beurteile { vollerSachverhalt with zumutbar := .nein } = .entschuldigt ∧
    beurteile { vollerSachverhalt with strengerBedroht := .ja } = .nichtZuBestrafen ∧
    beurteile { vollerSachverhalt with verursacht := .offen } = .offen ∧
    beurteile { vollerSachverhalt with zumutbar := .offen } = .offen ∧
    beurteile { vollerSachverhalt with strengerBedroht := .offen } = .offen := by
  decide

/-- Befund (§ 94 Abs 2, Strafrahmen): Mit schwerer Körperverletzung 24 Monate, mit Tod 36 Monate, in beiden Fällen ohne Geldstrafe. -/
theorem imstich_strafrahmen :
    beurteile { vollerSachverhalt with folge := .schwereKoerperverletzung } = .strafbar 24 none ∧
    beurteile { vollerSachverhalt with folge := .tod } = .strafbar 36 none := by
  decide

/-- **Satz (nur vorsätzlich, OGH RS0093408):** Ohne Vorsatz ist § 94 nicht erfüllt, gleich wie die übrigen Umstände sind (soweit der Täter die Hilfe nicht geleistet hat und die übrigen Wertungen
    nicht offen sind, ist das `keinTatbestand`, nie ein Strafrahmen). -/
theorem ohne_vorsatz_kein_tatbestand (s : Sachverhalt) (h : s.vorsatz = .nein) :
    beurteile s ≠ .strafbar (rahmen s.folge).1 (rahmen s.folge).2 := by
  unfold beurteile
  cases hv : s.verursacht <;> cases he : s.hilfeErforderlich <;> cases hg : s.hilfeGeleistet <;> cases hz : s.zumutbar <;> cases hb : s.strengerBedroht <;>
    simp [h, und, ofBool]

/-- Nicht-Leerheit von `ohne_vorsatz_kein_tatbestand`: Der volle Sachverhalt ohne Vorsatz. -/
example : beurteile { vollerSachverhalt with vorsatz := .nein } = .keinTatbestand := by decide

/-- Befund (Reihenfolge, Lesart): Sind Abs 3 und Abs 4 beide erfüllt, liefert das Modell die Entschuldigung. -/
theorem abs3_vor_abs4 :
    beurteile { vollerSachverhalt with zumutbar := .nein, strengerBedroht := .ja } = .entschuldigt := by
  decide

/-- **Satz (geleistete Hilfe):** Hat der Täter die erforderliche Hilfe geleistet, ist der Tatbestand nicht erfüllt, gleich wie die übrigen Umstände sind: Das Ergebnis ist
    `keinTatbestand`, nie ein Strafrahmen. -/
theorem geleistet_kein_tatbestand (s : Sachverhalt) (h : s.hilfeGeleistet = true) : beurteile s = .keinTatbestand := by
  unfold beurteile
  cases hv : s.verursacht <;> cases he : s.hilfeErforderlich <;> cases hs : s.vorsatz <;> simp [h, und, ofBool]

/-- Nicht-Leerheit von `geleistet_kein_tatbestand`: Hilfe geleistet im vollen Sachverhalt. -/
example : beurteile { vollerSachverhalt with hilfeGeleistet := true } = .keinTatbestand := by decide

/-- § 95 Abs 1: Unterlassene Hilfe bei Unglücksfall oder Gemeingefahr: Der Strafrahmen. -/
inductive Ergebnis95 where
  /-- Kein Tatbestand (kein Unglücksfall, keine offensichtlich erforderliche Hilfe oder Hilfe geleistet). -/
  | keinTatbestand
  /-- Die Hilfeleistung war nicht zuzumuten (Ausnahme „es sei denn, daß die Hilfeleistung dem Täter nicht zuzumuten ist“). -/
  | unzumutbar
  /-- Strafbar: größte Freiheitsstrafe in Monaten und größte Zahl von Tagessätzen. -/
  | strafbar (freiheitsstrafeMonate : Nat) (tagessaetze : Nat)
  /-- Mindestens eine Wertung ist offen. -/
  | offen
  deriving DecidableEq, Repr

/-- § 95 Abs 1: Hilfe, die zur Rettung eines Menschen aus der Gefahr des Todes oder einer beträchtlichen Körperverletzung oder Gesundheitsschädigung offensichtlich erforderlich ist
    (`offensichtlichErforderlich`, Wertung), bei einem Unglücksfall oder einer Gemeingefahr (`unglueck`, Wertung); die Unzumutbarkeit hebt die Strafbarkeit auf (`zumutbar`, Wertung).
    Mit Todesfolge: 12 Monate oder 720 Tagessätze, sonst 6 Monate oder 360 Tagessätze. Strafbar ist nur vorsätzliches Handeln, wenn das Gesetz nichts anderes bestimmt (§ 7 Abs 1 StGB; zu § 95 wurde keine Rechtsprechung gelesen):
    `vorsatz` ist eine Wertung wie bei § 94, ohne Vorsatz `keinTatbestand`, bei offenem Vorsatz `offen`. -/
def beurteile95 (unglueck offensichtlichErforderlich vorsatz zumutbar : Wertung) (hilfeGeleistet todesfolge : Bool) : Ergebnis95 :=
  match und (und unglueck offensichtlichErforderlich) (und (ofBool (!hilfeGeleistet)) vorsatz) with
  | nein => .keinTatbestand
  | offen => .offen
  | ja =>
    match zumutbar with
    | nein => .unzumutbar
    | offen => .offen
    | ja => if todesfolge then .strafbar 12 720 else .strafbar 6 360

/-- Befund (§ 95): Alle Ausgänge. Ohne Todesfolge 6 Monate oder 360 Tagessätze, mit Todesfolge 12 Monate oder 720; Hilfe geleistet oder ohne Vorsatz: kein Tatbestand; Unzumutbarkeit: unzumutbar. -/
theorem imstich95_beispiele :
    beurteile95 ja ja ja ja false false = .strafbar 6 360 ∧
    beurteile95 ja ja ja ja false true = .strafbar 12 720 ∧
    beurteile95 ja ja ja ja true false = .keinTatbestand ∧
    beurteile95 nein ja ja ja false false = .keinTatbestand ∧
    beurteile95 ja ja nein ja false false = .keinTatbestand ∧
    beurteile95 ja ja ja nein false false = .unzumutbar ∧
    beurteile95 ja offen ja ja false false = .offen ∧
    beurteile95 ja ja offen ja false false = .offen ∧
    beurteile95 ja ja ja offen false false = .offen := by
  decide

end AustrianLawLean.StGB.Imstichlassen
