import AustrianLawLean.WaffG.Kategorien
import AustrianLawLean.Grundlagen.WertungSchnittstelle
import AustrianLawLean.Grundlagen.Fristende

/-!
# Strafen nach dem Waffengesetz und Straffreiheit bei freiwilliger Abgabe (§§ 50, 51 WaffG)

Fassung: RIS, Waffengesetz 1996 (Gesetzesnummer `10006016`), geltende Fassung am 27. Dezember 2026. § 50 (`NOR40271948`), § 51 (`NOR40271949`), § 45 (`NOR40271945`) in Kraft ab 28. April 2026. Art. 10 (`NOR40033894`) in Kraft ab 14. August 2002.

* **Vor Gericht** kommen etwa die Pistole ohne Papier (bis zwei Jahre Freiheitsstrafe), der Schlagring (bis ein Jahr) und jede Waffe trotz Waffenverbots (bis ein Jahr). Fahrlässigkeit genügt.
* **Eine Verwaltungsstrafe** von 900 bis 5 000 Euro gibt es etwa für das Gewehr der Kategorie C ohne Papier und für unsicher verwahrte Schusswaffen, im Wiederholungsfall 1 800 bis 7 000 Euro.
* **Andere Verstöße** kosten bis 3 600 Euro, im Wiederholungsfall bis 5 000 Euro.
* **Wer die Waffe freiwillig abgibt,** bevor die Behörden von seinem Verschulden wissen, wird für den unerlaubten Besitz nicht nach diesen Bestimmungen bestraft.

## Rechtsprechung

Gesucht in der Judikatur des OGH, des VwGH, des VfGH und der Landesverwaltungsgerichte nach §§ 50 und 51 WaffG.

* **OGH 11 Os 132/14t** (Dokumentnummer `JJR_20141209_OGH0002_0110OS00132_14T0000_001`): Die Fälle des § 50 Abs 1 Z 1 bis 5 sind »als kumulatives Mischdelikt aufzufassen«. Wer trotz Waffenverbots eine verbotene Waffe besitzt, begeht zwei Vergehen. Das Modell zählt daher alle Fälle, die zutreffen.
* **OGH 13 Os 61/15t** (Dokumentnummer `JJR_20150630_OGH0002_0130OS00061_15T0000_001`): Mehrere verbotene Waffen durch dieselbe Tat sind »nur ein Vergehen«.
* **OGH 13 Os 73/22t** (Dokumentnummer `JJR_20221019_OGH0002_0130OS00073_22T0000_001`): § 50 Abs 1a erster Satz fasst mehrere solcher Taten zu einer zusammen.
* **VwGH 2008/03/0127** (Dokumentnummern `JWR_2008030127_20090923X01`, `JWR_2008030127_20090923X03`): Überlassen heißt, »das Hantieren mit der Waffe zu ermöglichen«. In der Weitergabe an jemanden, der die Waffe haben darf, sah die Entscheidung von 2009 keine Straftat. Seither verlangt das Gesetz bei Kategorie C einen ermächtigten Händler (§ 34 Abs 4) und beim ersten Erwerb die Wartefrist (§ 41f).
* **VwGH Ra 2026/03/0050** (Dokumentnummer `JWR_2026030050_20261109L03`): § 51 Abs 1 Z 9 gilt nicht für »Waffen, die keine Schusswaffen sind«.
* **VwGH 2005/03/0127** (Dokumentnummer `JWR_2005030127_20060328X02`): Auch wenn die Waffe sicher im Tresor liegt, ist die verspätete Meldung nach einem Todesfall strafbar.
* **LVwG Tirol LVwG-2023/26/0072-4** (`ECLI:AT:LVWGTI:2023:LVwG.2023.26.0072.4`), zur alten Fassung: Ein Fünfzehnjähriger hatte die Federdruckpistole seines Vaters im Schrank und musste 50 Euro zahlen (§ 51 Abs 2). Auf § 45 geht die Entscheidung nicht ein.
* **LVwG Tirol LVwG-2025/30/3068-7** (`ECLI:AT:LVWGTI:2026:LVwG.2025.30.3068.7`): Wer die entzogene Waffenbesitzkarte nicht binnen zwei Wochen abliefert, wird nach § 51 Abs 2 bestraft, damals mit 100 Euro. Behält er auch die Pistolen, ist dafür das Gericht zuständig.

## Befunde

* **Schlagring milder als Pistole** (`waffg_strafe_gericht`): Der unbefugte Besitz einer verbotenen Waffe ist mit höchstens einem Jahr bedroht, der einer Pistole mit zwei.
* **Großes Magazin** (`waffg_strafe_magazin`): Wer es unbefugt besitzt, zahlt eine Verwaltungsstrafe. Wer es einem Unbefugten gibt, kommt vor Gericht, weil § 50 Abs 1 Z 5 keine Ausnahme für Magazine macht.
* **Verbotene Munition** (`waffg_strafe_munition`): Wer sie unbefugt besitzt, kommt vor Gericht. Wer sie weitergibt, zahlt eine Verwaltungsstrafe, weil § 50 Abs 1 Z 5 keine Munition nennt.
* **Griffstück einer Pistole** (`waffg_strafe_bestandteil`): Ohne Papier ist der Besitz nur eine Verwaltungsübertretung, mit Waffenverbot ebenso. Das Weitergeben an einen Unbefugten kommt vor Gericht.
* **Luftdruckgewehr unter 18** (`waffg_strafe_luftdruck`): Der Besitz ist verboten. Ob er strafbar ist, ist unklar: § 45 nimmt solche Waffen vom allgemeinen Straftatbestand (§ 51 Abs 2) aus, und die Bestimmungen für Kategorie C passen nicht sicher. Das Landesverwaltungsgericht Tirol hat bei einer Federdruckpistole nach § 51 Abs 2 gestraft, ohne § 45 zu erörtern.

## Auslegung

* **Erwerben** ist hier vom Besitzen mitumfasst.
* **Größere Zahl** (§ 50 Abs 1a): Die Regierungsvorlage 2002 (ErläutRV 1166 BlgNR XXI. GP) geht von der ‚im strafrechtlichen Kontext üblichen Größenordnung (zirka 10)‘ aus. Das Modell sagt ab zehn `ja`, bei einer oder zwei `nein`, dazwischen `offen`. Es muss immer eine Tat nach § 50 Abs 1 sein: Zehn Gewehre der Kategorie C ohne Papier genügen nicht.
* **Luftdruckgewehre und andere Waffen nach § 45:** Dort sind nur § 50 Abs 1 Z 3, Abs 2 und 3 sowie § 51 Abs 1 Z 1, 3 bis 3c, 5a und 9 bis 11 genannt. Die Straffreiheit nach § 51 Abs 3 fehlt in dieser Liste; das Modell sagt dort `offen`.
* **Straffreiheit:** Nach dem Ausschussbericht 2025 (AB 204 BlgNR XXVIII. GP) ist sie bei Taten denkbar, ‚die den Besitz von Schusswaffen oder Munition kriminalisieren und nicht etwa das Führen oder die Überlassung‘. Das steht dort zu § 51 Abs 3. § 50 Abs 3 und § 51 Abs 3 selbst machen keinen Unterschied. Das Modell sagt `ja` nur für den Besitz, bei Führen und Überlassen `offen`.
* **Verbot für Drittstaatsangehörige:** § 50 Abs 1 Z 6 nennt nur Schusswaffen und Munition. Bei verbotenen Waffen und Kriegsmaterial zählt Z 6 daher nur mit, wenn es Schusswaffen sind.
* **Vollmantelpatronen für Gewehre** sind Kriegsmaterial, aber von § 50 Abs 1 Z 4 und 5 ausgenommen. Das Modell behandelt sie wie andere Munition.

## Zeitlicher Bereich

* Das Modell gibt die geltende Fassung ab 28. April 2026 wieder. Nach dem Ausschussbericht 2025 kommt seither auch der Besitz trotz vorläufigen Waffenverbots vor Gericht. Für ältere Taten gelten eigene Regeln (§ 58 Abs 11, § 62 Abs 2, Art. 10 des Bundesgesetzes BGBl I 134/2002).

## Nicht modelliert

* Welche Strafe im Einzelfall herauskommt, bedingte Strafen und Diversion.
* Die Einziehung der Waffe durch das Gericht (§ 26 StGB). Zum Verfall durch die Behörde siehe `WaffG.DurchsuchungUndVerfall`.
* Andere Straftaten, die mit einer Waffe begangen werden, und das Ansammeln von Kampfmitteln (§ 280 StGB).

@nicht-modelliert p51/abs4: Verhältnis zweier Übertretungen bei derselben Tat
@nicht-modelliert art10/t1: Übergangsregel für Urteile aus der Zeit vor Oktober 2002

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 45, 50, 51 WaffG, OGH 11 Os 132/14t, 13 Os 61/15t, 13 Os 73/22t, VwGH 2008/03/0127, Ra 2026/03/0050, 2005/03/0127, LVwG Tirol LVwG-2023/26/0072-4, LVwG-2025/30/3068-7 | `waffg_strafe_gericht`, `waffg_strafe_mehrere`, `waffg_strafe_verwaltung`, `waffg_strafe_magazin`, `waffg_strafe_munition`, `waffg_strafe_bestandteil`, `waffg_strafe_luftdruck`, `waffg_strafe_drei_jahre`, `waffg_strafe_pflichten`, `waffg_freiwillig_abgeben`, `waffg_abgegeben_verfallen`

namespace AustrianLawLean.WaffG.Strafen

open Grundlagen (Datum)
open Grundlagen.Wertung (Wertung)
open Grundlagen.Wertung.Wertung
open Grundlagen.WertungSchnittstelle
open Kategorien (Kategorie)

/-! ### Die Tat -/

/-- Worum es geht. -/
inductive Sache where
  /-- Pistole, Revolver, halbautomatisches Gewehr und andere Schusswaffen der Kategorie B. -/
  | kategorieB
  | kategorieC
  /-- Verbotene Waffe nach § 17: Schusswaffe, etwa Pumpgun, oder andere Waffe, etwa Schlagring. -/
  | verboten (schusswaffe : Bool)
  /-- Großes Magazin nach § 17 Abs 1 Z 9 oder 10. -/
  | grossesMagazin
  /-- Kriegsmaterial: Schusswaffe, etwa Maschinenpistole, oder anderes, etwa eine Granate. -/
  | kriegsmaterial (schusswaffe : Bool)
  /-- Munition, die nicht verboten ist, auch Vollmantelpatronen für Gewehre. -/
  | munition
  /-- Verbotene Munition (§ 17 Abs 2). -/
  | verboteneMunition
  /-- Wesentlicher Bestandteil, etwa Lauf oder Griffstück, für eine Schusswaffe dieser Kategorie. -/
  | bestandteil (fuer : Kategorie)
  /-- Waffe nach § 45, etwa Luftdruckgewehr unter 6 mm. -/
  | minderwirksam
  /-- Andere Waffe, etwa Pfefferspray. -/
  | andereWaffe
  deriving DecidableEq, Repr

/-- Was jemand entgegen dem Gesetz tut. -/
inductive Handlung where
  | besitzen
  /-- Bei sich haben, ohne das zu dürfen. -/
  | fuehren
  /-- Einem Menschen geben, der sie nicht besitzen darf. -/
  | ueberlassen
  deriving DecidableEq, Repr

/-- Eine Tat. Vorausgesetzt ist, dass die Handlung verboten ist. -/
structure Tat where
  sache : Sache
  handlung : Handlung
  /-- Den Besitz an sich hat er bewilligt; verboten ist nur das Führen. -/
  besitzErlaubt : Bool
  /-- Gegen ihn besteht ein Waffenverbot (§ 12) oder ein vorläufiges (§ 13). -/
  waffenverbot : Bool
  /-- Das Verbot für bestimmte Drittstaatsangehörige trifft ihn (§ 11a). -/
  verbot11a : Bool
  deriving DecidableEq, Repr

/-- Er hat die Sache selbst und darf sie nicht besitzen. -/
def Tat.unbefugterBesitz (t : Tat) : Bool := t.handlung != .ueberlassen && !t.besitzErlaubt

/-! ### Gericht (§ 50) -/

/-- § 50 Abs 1 mit Abs 2 und § 45: Welche Ziffern treffen zu?
    * @key p50/abs1/satz1
    * @key p50/abs1/z1
    * @key p50/abs1/z2
    * @key p50/abs1/z3
    * @key p50/abs1/z4
    * @key p50/abs1/z5
    * @key p50/abs1/z6
    * @key p50/abs2 -/
def Tat.ziffern50 (t : Tat) : List Nat :=
  let besitz := t.unbefugterBesitz
  match t.sache with
  | .kategorieB => (if t.handlung = .ueberlassen then [5] else [1]) ++ (if besitz && t.waffenverbot then [3] else []) ++ (if besitz && t.verbot11a then [6] else [])
  | .kategorieC | .munition => (if besitz && t.waffenverbot then [3] else []) ++ (if besitz && t.verbot11a then [6] else [])
  | .verboten s => (if t.handlung = .ueberlassen then [5] else if besitz then [2] else []) ++ (if besitz && t.waffenverbot then [3] else []) ++ (if besitz && s && t.verbot11a then [6] else [])
  | .verboteneMunition => (if besitz then [2] else []) ++ (if besitz && t.waffenverbot then [3] else []) ++ (if besitz && t.verbot11a then [6] else [])
  | .grossesMagazin => (if t.handlung = .ueberlassen then [5] else []) ++ (if besitz && t.waffenverbot then [3] else [])
  | .kriegsmaterial s => (if t.handlung = .ueberlassen then [5] else [4]) ++ (if besitz && t.waffenverbot then [3] else []) ++ (if besitz && s && t.verbot11a then [6] else [])
  | .bestandteil k => if t.handlung = .ueberlassen && k != .c then [5] else []
  | .minderwirksam | .andereWaffe => if besitz && t.waffenverbot then [3] else []

/-- § 50 Abs 1: Höchststrafe in Jahren für eine Ziffer.
    * @key p50/abs1/s1/satz1 -/
def hoechstjahre : Nat → Nat
  | 2 | 3 | 6 => 1
  | _ => 2

/-- Statt der Freiheitsstrafe ist bis zu so vielen Tagessätzen Geldstrafe möglich. -/
def tagessaetze (jahre : Nat) : Nat := 360 * jahre

/-- § 50 Abs 1a: Ist das eine größere Zahl? -/
def groessereZahl (stueck : Nat) : Wertung := if 10 ≤ stueck then ja else if stueck < 3 then nein else offen

/-- § 50 Abs 1a Satz 1: Zählt diese Sache dafür mit? Schusswaffen und ihre wesentlichen Bestandteile (§ 2 Abs 2) sowie Kriegsmaterial; Waffen nach § 45 nicht, weil § 45 den Abs 1a nicht nennt. -/
def Sache.zaehltFuerAbs1a : Sache → Bool
  | .kategorieB | .kategorieC | .kriegsmaterial _ | .bestandteil _ => true
  | .verboten schusswaffe => schusswaffe
  | .grossesMagazin | .munition | .verboteneMunition | .minderwirksam | .andereWaffe => false

/-- § 50 Abs 1a: Drohen für diese Tat bis zu drei Jahre? `stueck`: Zahl der Schusswaffen oder Stücke Kriegsmaterial. `laufendeEinnahme`: Er will sich damit eine laufende Einnahme verschaffen; das zählt nur beim Überlassen an Unbefugte nach Abs 1 Z 5.
    * @key p50/abs1a/satz1
    * @key p50/abs1a/satz2 -/
def Tat.bisDreiJahre (t : Tat) (vorsatz : Bool) (stueck : Nat) (laufendeEinnahme : Bool) : Wertung :=
  oder (und (ofBool (vorsatz && !t.ziffern50.isEmpty && t.sache.zaehltFuerAbs1a)) (groessereZahl stueck)) (ofBool (t.ziffern50.contains 5 && laufendeEinnahme))

/-! ### Verwaltungsstrafe (§ 51) -/

/-- Womit eine Tat bedroht ist. -/
inductive Folge where
  /-- Freiheitsstrafe bis zu so vielen Jahren oder Geldstrafe, vor Gericht. -/
  | gericht (jahre : Nat)
  /-- § 51 Abs 1: 900 bis 5 000 Euro oder Freiheitsstrafe bis zu sechs Wochen. -/
  | hoheVerwaltungsstrafe
  /-- § 51 Abs 2: bis 3 600 Euro. -/
  | niedrigeVerwaltungsstrafe
  /-- Ob und wonach die Tat strafbar ist, ist unklar. -/
  | offen
  deriving DecidableEq, Repr

/-- § 51 Abs 1 und 2 mit § 45: Welche Verwaltungsstrafe droht, wenn das Gericht nicht zuständig ist?
    * @key p51/abs1/satz1
    * @key p51/abs1/z1
    * @key p51/abs1/z2
    * @key p51/abs1/z3
    * @key p51/abs1/z3a
    * @key p51/abs1/z3b
    * @key p51/abs1/z3c
    * @key p51/abs1/z4
    * @key p51/abs1/z5 -/
def Tat.verwaltung (t : Tat) : Folge :=
  match t.sache, t.handlung with
  | .minderwirksam, .fuehren => .hoheVerwaltungsstrafe
  | .minderwirksam, _ => .offen
  | .andereWaffe, .ueberlassen => .hoheVerwaltungsstrafe
  | .andereWaffe, _ => .niedrigeVerwaltungsstrafe
  | _, _ => .hoheVerwaltungsstrafe

/-- Womit ist die Tat bedroht? Das Gericht geht vor (§ 22 Abs 1 VStG); bei mehreren Ziffern zählt die höchste Drohung. -/
def Tat.folge (t : Tat) : Folge :=
  match (t.ziffern50.map hoechstjahre).max? with
  | some jahre => .gericht jahre
  | none => t.verwaltung

/-- § 51 Abs 1 und 2: Geldstrafe in Euro, mindestens und höchstens.
    * @key p51/abs1/s1/satz1
    * @key p51/abs2 -/
def Folge.euro (wiederholt : Bool) : Folge → Option (Nat × Nat)
  | .hoheVerwaltungsstrafe => if wiederholt then some (1800, 7000) else some (900, 5000)
  | .niedrigeVerwaltungsstrafe => if wiederholt then some (0, 5000) else some (0, 3600)
  | .gericht _ | .offen => none

/-- § 51 Abs 1 letzter Satz: Ist schon der Versuch strafbar? Bei Abs 2 fehlt so ein Satz.
    * @key p51/abs1/s1/satz2 -/
def Folge.versuchStrafbar : Folge → Bool
  | .hoheVerwaltungsstrafe | .gericht _ => true
  | .niedrigeVerwaltungsstrafe | .offen => false

/-- Andere Verstöße, etwa gegen Pflichten zu melden oder sicher zu verwahren. -/
inductive Verstoss where
  | schusswaffeUnsicherVerwahrt
  /-- Pfefferspray, Dolch oder andere Waffe, die keine Schusswaffe ist. -/
  | andereWaffeUnsicherVerwahrt
  | nichtRegistriert
  /-- 20 oder mehr Schusswaffen nicht gemeldet (§ 16). -/
  | vieleWaffenNichtGemeldet
  /-- Auflage missachtet, die die Behörde bei einer Ausnahme für verbotene Waffen (§ 17 Abs 3) oder Kriegsmaterial (§ 18 Abs 3) erteilt hat. -/
  | auflageMissachtet
  /-- Wissentlich Schusswaffe oder Munition jemandem gegeben, den das Verbot des § 11a trifft. -/
  | wissentlichAnVerbotenen
  | kennzeichnungUnterlassen
  /-- Gesperrten Bereich rund um eine Granate nicht verlassen oder betreten (§ 42 Abs 5a). -/
  | gefahrenbereich
  | verboteneEinfuhr
  /-- Fund, Verlust oder Waffe im Nachlass nicht oder zu spät gemeldet. -/
  | meldungVersaeumt
  /-- Waffe vor Ablauf der Wartefrist ausgefolgt (§ 41f). -/
  | wartefristMissachtet
  /-- Entzogene Waffenbesitzkarte oder entzogenen Waffenpass nicht abgeliefert (§ 41b). -/
  | papierNichtAbgeliefert
  deriving DecidableEq, Repr

/-- § 51 Abs 1 und 2: Welche Strafe droht für diesen Verstoß?
    * @key p51/abs1/z5a
    * @key p51/abs1/z6
    * @key p51/abs1/z7
    * @key p51/abs1/z8
    * @key p51/abs1/z9
    * @key p51/abs1/z10
    * @key p51/abs1/z11 -/
def Verstoss.folge : Verstoss → Folge
  | .andereWaffeUnsicherVerwahrt | .meldungVersaeumt | .wartefristMissachtet | .papierNichtAbgeliefert => .niedrigeVerwaltungsstrafe
  | _ => .hoheVerwaltungsstrafe

/-! ### Freiwillige Abgabe (§ 50 Abs 3 und 4, § 51 Abs 3) -/

/-- § 50 Abs 3 und § 51 Abs 3: Bleibt straffrei, wer die Waffe der Waffenbehörde abliefert? Sicher nur für den Besitz, siehe „Auslegung“.
    `behoerdeWeiss`: Bei Taten nach § 50 weiß schon eine zur Strafverfolgung berufene Behörde von seinem Verschulden, bei Taten nach § 51 die Behörde.
    * @key p50/abs3
    * @key p51/abs3 -/
def Tat.straffrei (t : Tat) (abgeliefert : Bool) (freiwillig : Wertung) (behoerdeWeiss : Bool) : Wertung :=
  let abgabe := und (ofBool (abgeliefert && !behoerdeWeiss)) freiwillig
  let nachP50 := match t.folge with
    | .gericht _ => true
    | _ => false
  if t.handlung != .besitzen || (t.sache = .minderwirksam && !nachP50) then und abgabe offen else abgabe

/-- § 51 Abs 3: Bleibt straffrei, wer die Registrierung freiwillig nachholt, bevor die Behörde davon weiß? -/
def registrierungNachgeholt (nachgeholt : Bool) (freiwillig : Wertung) (behoerdeWeiss : Bool) : Wertung := und (ofBool (nachgeholt && !behoerdeWeiss)) freiwillig

/-- § 50 Abs 4: Bekommt er die abgegebene Waffe zurück? Er muss binnen sechs Monaten nachweisen, dass er die nötige Bewilligung hat.
    * @key p50/abs4/satz1
    * @key p50/abs4/satz2 -/
def zurueckbekommen (abgeliefertAm nachweisAm : Datum) : Wertung := Grundlagen.Fristende.rechtzeitigAvgOderArt5 (abgeliefertAm.plusMonate 6) nachweisAm

/-- § 50 Abs 4 Satz 3: Bekommt er für die verfallene Waffe eine Entschädigung? Nicht, wer die Tat begangen hat oder daran beteiligt war.
    * @key p50/abs4/satz3 -/
def entschaedigung (entschaedigungNachP43 beteiligt : Bool) : Bool := entschaedigungNachP43 && !beteiligt

/-! ### Sätze -/

/-- Jemand hat zu Hause eine Pistole ohne jedes Papier. -/
def pistoleOhnePapier : Tat := { sache := .kategorieB, handlung := .besitzen, besitzErlaubt := false, waffenverbot := false, verbot11a := false }

/-- Befund: Pistole ohne Papier oder trotz Waffenbesitzkarte unterwegs getragen: bis zwei Jahre. Schlagring: bis ein Jahr. Ein Waffenverbot bringt auch Gewehr, Munition und Pfefferspray vor Gericht. -/
theorem waffg_strafe_gericht :
    pistoleOhnePapier.folge = .gericht 2 ∧ { pistoleOhnePapier with handlung := .fuehren, besitzErlaubt := true }.folge = .gericht 2 ∧ { pistoleOhnePapier with handlung := .ueberlassen }.folge = .gericht 2 ∧
    { pistoleOhnePapier with sache := .verboten false }.folge = .gericht 1 ∧ { pistoleOhnePapier with sache := .verboten false, handlung := .ueberlassen }.folge = .gericht 2 ∧ { pistoleOhnePapier with sache := .kriegsmaterial false }.folge = .gericht 2 ∧ { pistoleOhnePapier with sache := .kriegsmaterial true, handlung := .ueberlassen }.folge = .gericht 2 ∧
    { pistoleOhnePapier with sache := .kategorieC, waffenverbot := true }.folge = .gericht 1 ∧ { pistoleOhnePapier with sache := .munition, waffenverbot := true }.folge = .gericht 1 ∧ { pistoleOhnePapier with sache := .andereWaffe, waffenverbot := true }.folge = .gericht 1 ∧ { pistoleOhnePapier with sache := .minderwirksam, waffenverbot := true }.folge = .gericht 1 ∧
    { pistoleOhnePapier with sache := .kategorieC, verbot11a := true }.folge = .gericht 1 ∧ tagessaetze 1 = 360 ∧ tagessaetze 2 = 720 := by
  decide

/-- Wer trotz Waffenverbots eine Pistole, einen Schlagring, eine Granate oder ein großes Magazin hat, begeht mehrere Vergehen oder eines mehr. Beim Weitergeben zählt das eigene Verbot nicht. -/
theorem waffg_strafe_mehrere :
    { pistoleOhnePapier with waffenverbot := true }.ziffern50 = [1, 3] ∧ { pistoleOhnePapier with verbot11a := true }.ziffern50 = [1, 6] ∧ { pistoleOhnePapier with sache := .verboten false, waffenverbot := true }.ziffern50 = [2, 3] ∧
    { pistoleOhnePapier with sache := .verboten true, waffenverbot := true, verbot11a := true }.ziffern50 = [2, 3, 6] ∧ { pistoleOhnePapier with sache := .verboten true, verbot11a := true }.ziffern50 = [2, 6] ∧ { pistoleOhnePapier with sache := .verboten false, verbot11a := true }.ziffern50 = [2] ∧
    { pistoleOhnePapier with sache := .kriegsmaterial true, verbot11a := true }.ziffern50 = [4, 6] ∧ { pistoleOhnePapier with sache := .kriegsmaterial false, verbot11a := true }.ziffern50 = [4] ∧ { pistoleOhnePapier with sache := .verboten true, handlung := .ueberlassen, verbot11a := true }.ziffern50 = [5] ∧ { pistoleOhnePapier with sache := .kriegsmaterial true, handlung := .ueberlassen, verbot11a := true }.ziffern50 = [5] ∧
    { pistoleOhnePapier with sache := .kriegsmaterial false, waffenverbot := true }.ziffern50 = [4, 3] ∧ { pistoleOhnePapier with sache := .grossesMagazin, waffenverbot := true }.ziffern50 = [3] ∧ { pistoleOhnePapier with sache := .kategorieC, waffenverbot := true, verbot11a := true }.ziffern50 = [3, 6] ∧
    { pistoleOhnePapier with handlung := .ueberlassen, waffenverbot := true, verbot11a := true }.ziffern50 = [5] ∧ { pistoleOhnePapier with sache := .kategorieC, handlung := .ueberlassen, waffenverbot := true, verbot11a := true }.ziffern50 = [] ∧
    { pistoleOhnePapier with sache := .verboten false, handlung := .ueberlassen, waffenverbot := true }.ziffern50 = [5] ∧ { pistoleOhnePapier with sache := .grossesMagazin, handlung := .ueberlassen }.ziffern50 = [5] ∧ { pistoleOhnePapier with sache := .kriegsmaterial false, handlung := .ueberlassen, waffenverbot := true }.ziffern50 = [5] ∧
    { pistoleOhnePapier with sache := .bestandteil .b, handlung := .ueberlassen }.ziffern50 = [5] ∧ { pistoleOhnePapier with sache := .minderwirksam, waffenverbot := true }.ziffern50 = [3] ∧ { pistoleOhnePapier with waffenverbot := true }.folge = .gericht 2 := by
  decide

/-- Befund: Gewehr der Kategorie C und Munition ohne Papier kosten 900 bis 5 000 Euro, beim zweiten Mal 1 800 bis 7 000 Euro. Pfefferspray unter 18 kostet bis 3 600 Euro. -/
theorem waffg_strafe_verwaltung :
    { pistoleOhnePapier with sache := .kategorieC }.folge = .hoheVerwaltungsstrafe ∧ { pistoleOhnePapier with sache := .kategorieC, handlung := .fuehren, besitzErlaubt := true }.folge = .hoheVerwaltungsstrafe ∧ { pistoleOhnePapier with sache := .kategorieC, handlung := .ueberlassen }.folge = .hoheVerwaltungsstrafe ∧ { pistoleOhnePapier with sache := .munition }.folge = .hoheVerwaltungsstrafe ∧
    { pistoleOhnePapier with sache := .verboten true, handlung := .fuehren, besitzErlaubt := true }.folge = .hoheVerwaltungsstrafe ∧ { pistoleOhnePapier with sache := .andereWaffe }.folge = .niedrigeVerwaltungsstrafe ∧ { pistoleOhnePapier with sache := .andereWaffe, handlung := .ueberlassen }.folge = .hoheVerwaltungsstrafe ∧
    Folge.hoheVerwaltungsstrafe.euro false = some (900, 5000) ∧ Folge.hoheVerwaltungsstrafe.euro true = some (1800, 7000) ∧ Folge.niedrigeVerwaltungsstrafe.euro false = some (0, 3600) ∧ Folge.niedrigeVerwaltungsstrafe.euro true = some (0, 5000) ∧ (Folge.gericht 1).euro false = none ∧
    Folge.hoheVerwaltungsstrafe.versuchStrafbar = true ∧ Folge.niedrigeVerwaltungsstrafe.versuchStrafbar = false := by
  decide

/-- Befund: Ein großes Magazin unbefugt zu besitzen ist eine Verwaltungsübertretung. Es einem Unbefugten zu geben, kommt vor Gericht. -/
theorem waffg_strafe_magazin :
    { pistoleOhnePapier with sache := .grossesMagazin }.folge = .hoheVerwaltungsstrafe ∧ { pistoleOhnePapier with sache := .grossesMagazin, handlung := .ueberlassen }.folge = .gericht 2 := by
  decide

/-- Befund: Der unbefugte Besitz verbotener Munition kommt vor Gericht, das Weitergeben nicht. -/
theorem waffg_strafe_munition :
    { pistoleOhnePapier with sache := .verboteneMunition }.folge = .gericht 1 ∧ { pistoleOhnePapier with sache := .verboteneMunition, handlung := .ueberlassen }.folge = .hoheVerwaltungsstrafe ∧ { pistoleOhnePapier with sache := .munition }.ziffern50 = [] ∧ { pistoleOhnePapier with sache := .munition, verbot11a := true }.ziffern50 = [6] ∧
    { pistoleOhnePapier with sache := .verboteneMunition, waffenverbot := true, verbot11a := true }.ziffern50 = [2, 3, 6] ∧ { pistoleOhnePapier with sache := .verboteneMunition, waffenverbot := true }.ziffern50 = [2, 3] ∧ { pistoleOhnePapier with sache := .verboteneMunition, verbot11a := true }.ziffern50 = [2, 6] ∧
    { pistoleOhnePapier with sache := .verboteneMunition, handlung := .ueberlassen, waffenverbot := true, verbot11a := true }.ziffern50 = [] := by
  decide

/-- Befund: Ein einzelner wesentlicher Bestandteil bringt niemanden wegen des Besitzes vor Gericht, auch nicht mit Waffenverbot. Beim Überlassen an Unbefugte ist es anders, außer bei Teilen für Kategorie C. -/
theorem waffg_strafe_bestandteil :
    { pistoleOhnePapier with sache := .bestandteil .b }.folge = .hoheVerwaltungsstrafe ∧ { pistoleOhnePapier with sache := .bestandteil .b, waffenverbot := true }.folge = .hoheVerwaltungsstrafe ∧
    { pistoleOhnePapier with sache := .bestandteil .b, handlung := .ueberlassen }.folge = .gericht 2 ∧ { pistoleOhnePapier with sache := .bestandteil .a, handlung := .ueberlassen }.folge = .gericht 2 ∧ { pistoleOhnePapier with sache := .bestandteil .c, handlung := .ueberlassen }.folge = .hoheVerwaltungsstrafe := by
  decide

/-- Befund: Wer ein Luftdruckgewehr unerlaubt trägt, zahlt 900 bis 5 000 Euro. Ob der verbotene Besitz unter 18 oder das Weitergeben an Jüngere strafbar ist, ist unklar. -/
theorem waffg_strafe_luftdruck :
    { pistoleOhnePapier with sache := .minderwirksam, handlung := .fuehren, besitzErlaubt := true }.folge = .hoheVerwaltungsstrafe ∧ { pistoleOhnePapier with sache := .minderwirksam }.folge = .offen ∧ { pistoleOhnePapier with sache := .minderwirksam, handlung := .ueberlassen }.folge = .offen ∧ { pistoleOhnePapier with sache := .minderwirksam, verbot11a := true }.folge = .offen ∧
    Folge.offen.euro false = none ∧ Folge.offen.versuchStrafbar = false := by
  decide

/-- Befund: Bis zu drei Jahre drohen bei vorsätzlichen Taten nach § 50 Abs 1 mit etwa zehn oder mehr Schusswaffen und wenn jemand sich mit dem Weitergeben an Unbefugte eine laufende Einnahme verschaffen will. Zehn Gewehre der Kategorie C ohne Papier genügen nicht, außer mit Waffenverbot. -/
theorem waffg_strafe_drei_jahre :
    let p := pistoleOhnePapier
    p.bisDreiJahre true 10 false = ja ∧ p.bisDreiJahre true 9 false = offen ∧ p.bisDreiJahre true 3 false = offen ∧ p.bisDreiJahre true 2 false = nein ∧ p.bisDreiJahre false 10 false = nein ∧ p.bisDreiJahre false 1 true = nein ∧
    { p with handlung := .ueberlassen }.bisDreiJahre false 1 true = ja ∧ { p with handlung := .ueberlassen }.bisDreiJahre false 1 false = nein ∧ { p with sache := .kategorieC }.bisDreiJahre true 10 false = nein ∧ { p with sache := .kategorieC, waffenverbot := true }.bisDreiJahre true 10 false = ja ∧
    { p with sache := .kategorieC, handlung := .ueberlassen }.bisDreiJahre true 10 true = nein ∧ { p with sache := .verboten true }.bisDreiJahre true 10 false = ja ∧ { p with sache := .verboten false }.bisDreiJahre true 10 false = nein ∧ { p with sache := .kriegsmaterial false }.bisDreiJahre true 10 false = ja ∧
    { p with sache := .verboteneMunition }.bisDreiJahre true 10 false = nein ∧ { p with sache := .grossesMagazin, handlung := .ueberlassen }.bisDreiJahre true 10 false = nein ∧ { p with sache := .bestandteil .b, handlung := .ueberlassen }.bisDreiJahre true 10 false = ja ∧ { p with sache := .minderwirksam, waffenverbot := true }.bisDreiJahre true 10 false = nein ∧
    { p with sache := .munition, waffenverbot := true }.bisDreiJahre true 10 false = nein ∧ { p with sache := .andereWaffe, waffenverbot := true }.bisDreiJahre true 10 false = nein := by
  decide

/-- Befund: Unsicher verwahrte Schusswaffen und eine fehlende Registrierung kosten 900 bis 5 000 Euro, ein zu spät gemeldeter Fund bis 3 600 Euro. -/
theorem waffg_strafe_pflichten :
    Verstoss.schusswaffeUnsicherVerwahrt.folge = .hoheVerwaltungsstrafe ∧ Verstoss.andereWaffeUnsicherVerwahrt.folge = .niedrigeVerwaltungsstrafe ∧ Verstoss.nichtRegistriert.folge = .hoheVerwaltungsstrafe ∧ Verstoss.vieleWaffenNichtGemeldet.folge = .hoheVerwaltungsstrafe ∧
    Verstoss.wissentlichAnVerbotenen.folge = .hoheVerwaltungsstrafe ∧ Verstoss.gefahrenbereich.folge = .hoheVerwaltungsstrafe ∧ Verstoss.meldungVersaeumt.folge = .niedrigeVerwaltungsstrafe ∧ Verstoss.wartefristMissachtet.folge = .niedrigeVerwaltungsstrafe ∧ Verstoss.papierNichtAbgeliefert.folge = .niedrigeVerwaltungsstrafe := by
  decide

/-- Befund: Wer die unerlaubte Pistole freiwillig der Waffenbehörde bringt, bevor die Behörden von seinem Verschulden wissen, wird für den Besitz nicht bestraft. Danach hilft es nicht mehr. Ob auch das Führen straffrei wird, ist offen. -/
theorem waffg_freiwillig_abgeben :
    pistoleOhnePapier.straffrei true ja false = ja ∧ pistoleOhnePapier.straffrei true ja true = nein ∧ pistoleOhnePapier.straffrei true nein false = nein ∧ pistoleOhnePapier.straffrei false ja false = nein ∧ { pistoleOhnePapier with handlung := .fuehren }.straffrei true ja false = offen ∧ { pistoleOhnePapier with handlung := .ueberlassen }.straffrei true ja false = offen ∧ { pistoleOhnePapier with sache := .minderwirksam, waffenverbot := true }.straffrei true ja false = ja ∧
    { pistoleOhnePapier with sache := .kategorieC }.straffrei true ja false = ja ∧ { pistoleOhnePapier with sache := .kategorieC, handlung := .fuehren }.straffrei true ja false = offen ∧ { pistoleOhnePapier with sache := .minderwirksam }.straffrei true ja false = offen ∧ { pistoleOhnePapier with sache := .minderwirksam }.straffrei true ja true = nein ∧
    registrierungNachgeholt true ja false = ja ∧ registrierungNachgeholt true ja true = nein ∧ registrierungNachgeholt false ja false = nein := by
  decide

/-- Befund: Abgegebene Waffen verfallen. Zurück gibt es sie nur mit einer Bewilligung, die binnen sechs Monaten nachgewiesen wird. -/
theorem waffg_abgegeben_verfallen :
    zurueckbekommen ⟨2027, 3, 1⟩ ⟨2027, 9, 1⟩ = ja ∧ zurueckbekommen ⟨2027, 3, 1⟩ ⟨2027, 9, 2⟩ = nein ∧ entschaedigung true true = false ∧ entschaedigung true false = true ∧ entschaedigung false false = false := by
  decide +kernel

end AustrianLawLean.WaffG.Strafen
