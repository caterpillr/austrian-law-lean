import AustrianLawLean.SPG.Behoerden
import AustrianLawLean.SPG.Ordnungsstoerung
import AustrianLawLean.SPG.Platzverbot

/-!
# Weitere Strafen: Verbotszonen, Betretungsverbot, Polizeiuniform und Polizeilogo (§§ 83a, 83b, 84, 86 SPG)

Fassung: RIS, Sicherheitspolizeigesetz (Gesetzesnummer `10005792`), geltende Fassung am 27. Dezember 2026. § 83a (`NOR40279869`) und § 83b (`NOR40279870`) in Kraft ab 1. August 2026,
§ 84 (`NOR40236092`) in Kraft ab 1. Dezember 2021, § 86 (`NOR40154256`) in Kraft ab 1. Jänner 2014.

* **Betretungsverbot nach Gewalt:** Wer weggewiesen wurde und zurückkommt, sich dem Opfer nähert oder die Beratung nicht macht, zahlt bis 2 500 Euro, im Wiederholungsfall bis 5 000.
* **Gesperrte Orte:** Wer gegen ein Platzverbot, ein Verbot in der Schutzzone oder ein Waffenverbot verstößt, zahlt bis 1 000 Euro, im Wiederholungsfall bis 4 600.
* **Polizeiuniform:** An öffentlichen Orten dürfen sie nur Befugte tragen und wer sie für szenische Zwecke braucht, etwa beim Theater oder Film, sonst droht eine Strafe bis 750 Euro. Das gilt auch für täuschend ähnliche Kleidung.
* **Polizeilogo:** Verboten ist, es so zu verwenden, dass es eine amtliche Berechtigung vortäuschen kann.
* **Strafen** verhängt die Bezirksverwaltungsbehörde, in Städten mit Landespolizeidirektion als erster Instanz diese.

## Rechtsprechung

Gesucht in der Judikatur des OGH, des VwGH und des VfGH nach §§ 83a, 83b, 84 und 86 SPG. Beim VfGH gab es zu §§ 83a, 83b und 86 keine Treffer.

* **VwGH Ra 2023/01/0036** (Dokumentnummer `JWR_2023010036_20240221L03`): Die Pflicht, sich bei der Beratungsstelle zu melden, ist »erst dann als erfüllt anzusehen, wenn die Kontaktierung der Beratungsstelle tatsächlich« »erfolgt ist«, etwa wenn sie den Anruf entgegennimmt oder das Mail einlangt.
* **VwGH Ra 2023/01/0036** (Dokumentnummer `JWR_2023010036_20240221L02`): Nicht Kontakt aufzunehmen und nicht teilzunehmen sind »Unterlassungsdelikte«.
* **VfGH V1/2016** (Dokumentnummer `JFR_20160610_16V00001_01`): Sagt ein Polizist an einer Platzverbotszone »Hier dürfen Sie nicht weitergehen«, ist das eine Wegweisung, gegen die man sich beschweren kann.
* **VwGH Fe 2016/01/0001** (Dokumentnummer `JWR_2016010001_20160913H06`): Polizeilogos sind »erst seit Inkrafttreten der PZSV 2013 (6. April 2013) verwaltungsstrafrechtlich geschützt«. Es ging um eine Persiflage des Adlers aus der Zeit davor.
* **VwGH Ra 2025/01/0061** (Dokumentnummer `JWR_2025010061_20260917L02`): Ohne § 86 Abs 2 dürften Polizisten des Ministeriums oder einer örtlich nicht zuständigen Landespolizeidirektion hier »nicht tätig werden«.

## Befunde

* **Auch wer nicht zur Beratung geht, wird bestraft wie der, der zurückkommt** (`spg_strafe_gefaehrder`). Ein Anruf, den niemand annimmt, genügt nicht.
* **Im Wiederholungsfall steigt nur die Geldstrafe** (`spg_strafrahmen`): Haft statt der Geldstrafe sieht § 84 nicht vor, nur Ersatzfreiheitsstrafe für den, der nicht zahlt.
* **Eine Polizeiuniform im Fasching** (`spg_uniform`) ist an einem öffentlichen Ort nur erlaubt, wenn sie szenischen Zwecken dient. Ob ein Faschingsfest dazu zählt, sagt das Gesetz nicht.
* **Das Polizeilogo zeigen ist nicht immer verboten** (`spg_polizeilogo`): Strafbar ist nur eine Verwendung, die eine öffentliche Berechtigung vortäuschen kann.
* **Bei nicht befolgter Meldeauflage gilt die Regel über gelindere Mittel nicht** (`spg_strafe_festnahme`): § 84 Abs 2 nennt nur Abs 1 und 1b.

## Auslegung

* **Täuschend ähnliches Logo:** Ob es auch hier darauf ankommt, dass die Verwendung eine Berechtigung vortäuschen kann, sagt § 83b Abs 1 Satz 2 nicht klar. Fehlt das, antwortet das Modell `offen`.
* **Verboten oder nicht:** Ob ein Verbot gilt, ist hier eine Eingabe. Wann es gilt, rechnen `SPG.Platzverbot`, `SPG.Betretungsverbot` und `SPG.Sportveranstaltung`.
* **Gerichtlich strafbar:** Dann entfällt die Verwaltungsstrafe (§ 85, `SPG.Ordnungsstoerung`).

## Zeitlicher Bereich

* Das Modell gibt die geltende Fassung wieder: § 84 seit 1. Dezember 2021, die Obergrenze von 750 Euro in §§ 83a und 83b seit 1. August 2026, vorher 500 Euro. Für frühere Tage sind die Antworten nicht geprüft.

## Nicht modelliert

* @nicht-modelliert p83a/abs2, p83b/abs2: Verordnungsermächtigungen. Welche Uniformen und Logos geschützt sind, legt der Innenminister fest.
* @nicht-modelliert p84/abs1/s1/satz2: Verweis auf § 17 VStG (Verfall von Waffen).
* @nicht-modelliert p84/abs2/satz2: Verweis auf § 81 Abs 4 bis 6; siehe `SPG.Ordnungsstoerung`.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 83a, 83b, 84, 86 SPG, VwGH Ra 2023/01/0036, Fe 2016/01/0001, Ra 2025/01/0061, VfGH V1/2016 | `spg_strafe_verbotszonen`, `spg_strafe_gefaehrder`, `spg_strafrahmen`, `spg_strafe_festnahme`, `spg_uniform`, `spg_polizeilogo`, `spg_strafbehoerde`

namespace AustrianLawLean.SPG.Verwaltungsstrafen

open Grundlagen (Datum)
open Grundlagen.Wertung (Wertung)
open Grundlagen.Wertung.Wertung
open Grundlagen.WertungSchnittstelle
open Ordnungsstoerung (verwaltungsstrafe geldstrafeBis)
open VStG.Festnahme34b (Betretung festnahmeErlaubt)

/-! ## Verbote und Pflichten (§ 84) -/

/-- Wogegen jemand verstoßen haben soll. `gilt`: Das Verbot oder die Pflicht besteht für ihn. -/
inductive Verstoss where
  /-- Platzverbot (§ 36 Abs 1). -/
  | platzverbot (gilt betritt bleibt : Wertung)
  /-- Vertrauliche Daten, die man nach § 56 Abs 1 Z 9 von der Polizei bekommen hat. -/
  | vertraulichkeit (gilt weitergegeben : Wertung)
  /-- Maßnahme in außergewöhnlichen Fällen (§ 49 Abs 1). `mitStrafeBedroht`: Die Verordnung droht für die Nichtbefolgung eine Strafe an. -/
  | massnahme (mitStrafeBedroht zuwider : Wertung)
  /-- Betretungsverbot in einer Schutzzone (§ 36a). -/
  | schutzzone (gilt betritt : Wertung)
  /-- Waffenverbotszone (§ 36b). -/
  | waffenzone (gilt : Wertung) (m : Platzverbot.Mitgefuehrt)
  /-- Betretungsverbot im Sicherheitsbereich einer Sportgroßveranstaltung (§ 49a). -/
  | sportbereich (gilt betritt : Wertung)
  /-- Betretungsverbot nach der Auflösung einer Besetzung (§ 37 Abs 1). -/
  | besetzung (gilt zuwider : Wertung)
  /-- Pflicht, der Polizei Bildaufnahmen zu geben oder darüber Auskunft zu geben (§ 53 Abs 5). -/
  | bildmaterial (gilt unverzueglichErfuellt : Wertung)
  /-- Meldung zur Normverdeutlichung (§ 38b) oder Meldeauflage (§ 49c). -/
  | meldung (gilt nachgekommen stoertBelehrung : Wertung)
  /-- Betretungsverbot nach § 38a. -/
  | rueckkehr (gilt betritt : Wertung)
  /-- Annäherungsverbot nach § 38a. -/
  | annaeherung (gilt naehertSich : Wertung)
  /-- Beratung nach § 38a Abs 8. `kontakt`: Der Kontakt mit der Beratungsstelle ist zustande gekommen. `teilgenommen`: Er hat aktiv teilgenommen. -/
  | beratung (gilt kontakt teilgenommen : Wertung)
  deriving DecidableEq, Repr

/-- § 84 Abs 1, 1a und 1b: Ist ein Tatbestand erfüllt?
    * @key p84/abs1/satz1
    * @key p84/abs1/z1
    * @key p84/abs1/z2
    * @key p84/abs1/z3
    * @key p84/abs1/z4
    * @key p84/abs1/z4a
    * @key p84/abs1/z5
    * @key p84/abs1/z6
    * @key p84/abs1/z7
    * @key p84/abs1b/satz1
    * @key p84/abs1b/z1
    * @key p84/abs1b/z2
    * @key p84/abs1b/z3 -/
def Verstoss.tatbestand : Verstoss → Wertung
  | .platzverbot g betritt bleibt => und g (oder betritt bleibt)
  | .waffenzone g m => und g m.verboten
  | .vertraulichkeit g w | .massnahme g w | .schutzzone g w | .sportbereich g w | .besetzung g w | .rueckkehr g w | .annaeherung g w => und g w
  | .bildmaterial g erfuellt => und g (nicht erfuellt)
  | .meldung g gekommen stoert => und g (oder (nicht gekommen) stoert)
  | .beratung g kontakt teil => und g (nicht (und kontakt teil))

/-- §§ 84, 85: Wird der Verstoß als Verwaltungsübertretung bestraft? Nicht, wenn die Tat zugleich gerichtlich strafbar ist. -/
def Verstoss.strafbar (v : Verstoss) (gerichtlichStrafbar : Wertung) : Wertung := verwaltungsstrafe v.tatbestand gerichtlichStrafbar

/-- Höchststrafen, Geld in Euro. -/
structure Strafrahmen where
  geldErstesMal : Nat
  geldWiederholt : Nat
  /-- Für den, der die Geldstrafe nicht zahlen kann. -/
  ersatzhaftWochen : Nat
  deriving DecidableEq, Repr

/-- § 84 Abs 1, 1a und 1b: Welche Strafe droht höchstens?
    * @key p84/abs1/s1/satz1
    * @key p84/abs1a
    * @key p84/abs1b/s1 -/
def Verstoss.rahmen : Verstoss → Strafrahmen
  | .rueckkehr .. | .annaeherung .. | .beratung .. => ⟨2500, 5000, 6⟩
  | _ => ⟨1000, 4600, 4⟩

/-- § 84 Abs 2 Satz 1: Gilt die Regel, dass gelindere Mittel vor der Festnahme kommen? Abs 1a ist nicht genannt. -/
def Verstoss.gelindereMittelZuerst : Verstoss → Bool
  | .meldung .. => false
  | _ => true

/-- § 84 Abs 2 Satz 1, § 35 VStG: Darf die Polizei festnehmen? `mittelReicht` wie bei `Ordnungsstoerung.darfFestnehmen`.
    * @key p84/abs2/satz1 -/
def Verstoss.darfFestnehmen (v : Verstoss) (b : Betretung) (mittelReicht : Wertung) : Wertung :=
  if v.gelindereMittelZuerst then Ordnungsstoerung.darfFestnehmen b mittelReicht else festnahmeErlaubt b

/-! ## Uniform und Logo -/

/-- Kleidung, die nach Polizei aussieht. -/
structure Uniform where
  /-- Eine Uniform oder ein Uniformteil, den die Verordnung bezeichnet. -/
  echt : Wertung
  /-- Farbe und Ausführung können den Anschein einer solchen Uniform erwecken. -/
  siehtSoAus : Wertung
  oeffentlicherOrt : Bool
  /-- Für szenische Zwecke, etwa im Theater oder beim Film. -/
  szenisch : Wertung
  /-- Er ist selbst ein solches Organ oder durch Gesetz oder Verordnung ermächtigt. -/
  befugt : Wertung
  deriving DecidableEq, Repr

/-- § 83a Abs 1, § 85: Ist das Tragen strafbar?
    * @key p83a/abs1/satz1
    * @key p83a/abs1/satz2 -/
def Uniform.strafbar (u : Uniform) (gerichtlichStrafbar : Wertung) : Wertung :=
  verwaltungsstrafe (und (oder u.echt u.siehtSoAus) (und (ofBool u.oeffentlicherOrt) (nicht (oder u.szenisch u.befugt)))) gerichtlichStrafbar

/-- § 83b Abs 1, § 85: Ist die Verwendung eines Polizeilogos strafbar? `echt`: von der Verordnung bezeichnet. `siehtSoAus`: Wort und Bild können nach Farbe und Schrift den Anschein erwecken. `taeuschtBerechtigungVor`: Die Verwendung ist geeignet, eine öffentliche Berechtigung vorzutäuschen.
    * @key p83b/abs1/satz1
    * @key p83b/abs1/satz2 -/
def logoStrafbar (echt siehtSoAus taeuschtBerechtigungVor gerichtlichStrafbar : Wertung) : Wertung :=
  verwaltungsstrafe (oder (und echt taeuschtBerechtigungVor) (und siehtSoAus (oder taeuschtBerechtigungVor offen))) gerichtlichStrafbar

/-- §§ 83a und 83b: Ersatzfreiheitsstrafe in Wochen, höchstens. -/
def ersatzhaftWochen : Nat := 2

/-! ## Zuständigkeit (§ 86) -/

/-- § 86 Abs 1: Welche Behörde führt das Strafverfahren? Es zählt der Ort, wie bei der Sicherheitsbehörde erster Instanz.
    * @key p86/abs1 -/
def strafbehoerde (tatort : Behoerden.Ort) : Behoerden.Behoerde := tatort.ersteInstanz

/-- Was der Polizist mit seinem Einschreiten will. -/
inductive Ziel where
  /-- Eine Verwaltungsübertretung nach den §§ 81 bis 84 verhindern. -/
  | verhindern
  /-- Ein Strafverfahren deswegen einleiten. -/
  | verfahrenEinleiten
  | anderes
  deriving DecidableEq, Repr

/-- § 86 Abs 2: Für welche Behörde handelt ein Polizist, der für den Innenminister oder eine Landespolizeidirektion Dienst macht? Für die am Ort zuständige, auch wenn er von anderswo kommt. `none`: § 86 Abs 2 gibt dafür keine Befugnis.
    * @key p86/abs2 -/
def handeltFuer (fuerMinisterOderLandespolizeidirektion : Bool) (ziel : Ziel) (ort : Behoerden.Ort) : Option Behoerden.Behoerde :=
  if fuerMinisterOderLandespolizeidirektion && ziel != .anderes then some (strafbehoerde ort) else none

/-! ## Sätze -/

/-- Die Verstöße nach Abs 1 und 1a. Ein Platzverbot verletzt auch, wer nur bleibt. Wer Bildmaterial sofort herausgibt, ist nicht strafbar. -/
theorem spg_strafe_verbotszonen :
    (Verstoss.platzverbot ja ja nein).tatbestand = ja ∧ (Verstoss.platzverbot ja nein ja).tatbestand = ja ∧ (Verstoss.platzverbot ja nein nein).tatbestand = nein ∧ (Verstoss.platzverbot nein ja ja).tatbestand = nein ∧
    (Verstoss.vertraulichkeit ja ja).tatbestand = ja ∧ (Verstoss.vertraulichkeit nein ja).tatbestand = nein ∧ (Verstoss.massnahme nein ja).tatbestand = nein ∧ (Verstoss.massnahme ja ja).tatbestand = ja ∧
    (Verstoss.schutzzone ja ja).tatbestand = ja ∧ (Verstoss.schutzzone nein ja).tatbestand = nein ∧ (Verstoss.sportbereich ja nein).tatbestand = nein ∧ (Verstoss.sportbereich ja ja).tatbestand = ja ∧ (Verstoss.besetzung ja ja).tatbestand = ja ∧
    (Verstoss.waffenzone ja (.waffe nein nein)).tatbestand = ja ∧ (Verstoss.waffenzone ja (.waffe ja nein)).tatbestand = nein ∧ (Verstoss.waffenzone nein (.waffe nein nein)).tatbestand = nein ∧
    (Verstoss.bildmaterial ja ja).tatbestand = nein ∧ (Verstoss.bildmaterial ja nein).tatbestand = ja ∧ (Verstoss.bildmaterial nein nein).tatbestand = nein ∧
    (Verstoss.meldung ja ja nein).tatbestand = nein ∧ (Verstoss.meldung ja nein nein).tatbestand = ja ∧ (Verstoss.meldung ja ja ja).tatbestand = ja ∧ (Verstoss.meldung nein nein nein).tatbestand = nein := by
  decide

/-- Befund: Strafbar ist, wer trotz Betretungsverbots zurückkommt, sich nähert, die Beratungsstelle nicht erreicht oder nicht teilnimmt. -/
theorem spg_strafe_gefaehrder :
    (Verstoss.rueckkehr ja ja).tatbestand = ja ∧ (Verstoss.rueckkehr nein ja).tatbestand = nein ∧ (Verstoss.annaeherung ja ja).tatbestand = ja ∧ (Verstoss.annaeherung ja nein).tatbestand = nein ∧
    (Verstoss.beratung ja ja ja).tatbestand = nein ∧ (Verstoss.beratung ja nein nein).tatbestand = ja ∧ (Verstoss.beratung ja ja nein).tatbestand = ja ∧ (Verstoss.beratung nein nein nein).tatbestand = nein ∧
    (Verstoss.beratung ja nein nein).rahmen = (Verstoss.rueckkehr ja ja).rahmen ∧
    (Verstoss.rueckkehr ja ja).strafbar nein = ja ∧ (Verstoss.rueckkehr ja ja).strafbar ja = nein ∧ (Verstoss.rueckkehr nein ja).strafbar nein = nein := by
  decide

/-- Befund: 1 000 und 4 600 Euro bei Abs 1 und 1a, 2 500 und 5 000 Euro bei Verstößen gegen ein Betretungs- oder Annäherungsverbot nach Gewalt. -/
theorem spg_strafrahmen :
    (Verstoss.platzverbot ja ja ja).rahmen = ⟨1000, 4600, 4⟩ ∧ (Verstoss.waffenzone ja (.waffe nein nein)).rahmen = ⟨1000, 4600, 4⟩ ∧ (Verstoss.meldung ja nein nein).rahmen = ⟨1000, 4600, 4⟩ ∧
    (Verstoss.rueckkehr ja ja).rahmen = ⟨2500, 5000, 6⟩ ∧ (Verstoss.annaeherung ja ja).rahmen = ⟨2500, 5000, 6⟩ := by
  decide

/-- Befund: Wer trotz Platzverbots und Abmahnung bleibt, wird nicht festgenommen, wenn das Wegweisen reicht. Bei der Meldeauflage fehlt diese Regel. -/
theorem spg_strafe_festnahme :
    let b := Ordnungsstoerung.beispielStoerer
    (Verstoss.platzverbot ja ja ja).darfFestnehmen b ja = nein ∧ (Verstoss.platzverbot ja ja ja).darfFestnehmen b nein = ja ∧ (Verstoss.rueckkehr ja ja).darfFestnehmen b ja = nein ∧
    (Verstoss.meldung ja nein nein).darfFestnehmen b ja = ja := by
  decide

/-- Befund: Eine echte oder täuschend ähnliche Polizeiuniform darf man an öffentlichen Orten nur für szenische Zwecke oder als Befugter tragen. Daheim ist es nicht strafbar. Höchststrafe 750 Euro, sonst zwei Wochen Ersatzhaft. -/
theorem spg_uniform :
    let u : Uniform := ⟨ja, nein, true, nein, nein⟩
    u.strafbar nein = ja ∧ { u with echt := nein, siehtSoAus := ja }.strafbar nein = ja ∧ { u with echt := nein }.strafbar nein = nein ∧ { u with oeffentlicherOrt := false }.strafbar nein = nein ∧
    { u with szenisch := ja }.strafbar nein = nein ∧ { u with szenisch := offen }.strafbar nein = offen ∧ { u with befugt := ja }.strafbar nein = nein ∧ u.strafbar ja = nein ∧
    geldstrafeBis ⟨2026, 8, 1⟩ = some 750 ∧ ersatzhaftWochen = 2 := by
  decide

/-- Befund: Das echte Logo ist nur geschützt, wenn es eine Berechtigung vortäuschen kann. Beim nachgemachten ist es ohne diese Eignung `offen`. -/
theorem spg_polizeilogo :
    logoStrafbar ja nein ja nein = ja ∧ logoStrafbar ja nein nein nein = nein ∧ logoStrafbar nein ja ja nein = ja ∧ logoStrafbar nein ja nein nein = offen ∧ logoStrafbar nein nein ja nein = nein ∧
    logoStrafbar ja nein ja ja = nein := by
  decide

/-- In Graz straft die Landespolizeidirektion, in Bregenz die Bezirksverwaltungsbehörde. Dort handelt auch ein Polizist des Innenministeriums für diese. -/
theorem spg_strafbehoerde :
    strafbehoerde (.stadt .graz) = .landespolizeidirektion ∧ strafbehoerde (.andererOrt .vorarlberg) = .bezirksverwaltungsbehoerde ∧
    handeltFuer true .verhindern (.andererOrt .vorarlberg) = some .bezirksverwaltungsbehoerde ∧ handeltFuer true .verfahrenEinleiten (.stadt .wien) = some .landespolizeidirektion ∧
    handeltFuer true .anderes (.stadt .wien) = none ∧ handeltFuer false .verhindern (.stadt .wien) = none := by
  decide

end AustrianLawLean.SPG.Verwaltungsstrafen
