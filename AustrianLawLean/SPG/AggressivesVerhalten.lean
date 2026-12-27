import AustrianLawLean.SPG.Ordnungsstoerung

/-!
# Aggressiv gegen die Polizei und Taten im Vollrausch: Was droht? (§§ 82, 83 SPG)

Fassung: RIS, Sicherheitspolizeigesetz (Gesetzesnummer `10005792`), geltende Fassung am 27. Dezember 2026. § 82 (`NOR40279867`) und § 83 (`NOR40279868`) in Kraft ab 1. August 2026.

* **Aggressives Verhalten:** Strafbar ist, wer sich gegenüber einem Polizisten oder einem anderen Organ der öffentlichen Aufsicht trotz Abmahnung aggressiv verhält, während dieser seine Aufgaben erfüllt. Dasselbe gilt gegenüber einer Militärwache.
* **Ohne Abmahnung** gibt es diese Strafe nicht. Auch dieselbe Tat zusätzlich als Ordnungsstörung zu bestrafen, ist ausgeschlossen.
* **Vollrausch:** Wer so berauscht ist, dass er nicht mehr zurechnungsfähig ist, wird nicht für die Tat selbst bestraft, sondern dafür, dass er sich schuldhaft in diesen Zustand versetzt hat.
* **Strafe:** jeweils bis 750 Euro, Haft nur bei erschwerenden Umständen.

## Rechtsprechung

Gesucht in der Judikatur des OGH, des VwGH und des VfGH nach §§ 82 und 83 SPG. Zu § 83 gab es beim VfGH keine Treffer.

* **VwGH Ra 2018/01/0291** (`ECLI:AT:VWGH:2018:RA2018010291.L02`): Der Tatbestand setzt »ein aggressives Verhalten und eine dadurch bedingte "Behinderung der Amtshandlung" voraus«. Der Fall spielte im Oktober 2016, also schon nach der Novelle, die diese Worte gestrichen hat.
* **VwGH Ra 2018/01/0482** (Dokumentnummer `JWR_2018010482_20181127L01`): Eine primäre Freiheitsstrafe ist »nur für den Fall einer Übertretung gemäß dem zweiten Satz dieser Bestimmung« möglich, also unter erschwerenden Umständen.
* **VwGH 2005/11/0185** (Dokumentnummer `JWR_2005110185_20051213X01`): Der Täter muss, als er sich berauschte, »zurechnungsfähig (§ 3 Abs. 1 VStG) gewesen sein«. Sich in den Rausch zu versetzen, ist »eine notwendige, nicht aber eine hinreichende Bedingung«; es muss auch schuldhaft sein.
* **VwGH 2010/11/0078** (Dokumentnummer `JWR_2010110078_20130320X01`): Schuldhaft handelt auch, wer Medikamente nimmt, deren Wirkung mit Alkohol er kennt, und dann trinkt.
* **VwGH 98/11/0132** (Dokumentnummer `JWR_1998110132_19980825X03`): Eine Alkoholfahrt zählt im Führerscheinverfahren »auch dann«, »wenn es in einem die Zurechnungsfähigkeit ausschließenden Rauschzustand iSd § 83 Abs 1 SPG 1991 begangen wurde«.

## Spannungen

### § 82 SPG: Aggressives Verhalten gegen die Polizei ist seit 2016 auch ohne Behinderung der Amtshandlung strafbar, der VwGH verlangt sie weiterhin
**Art:** Höchstgericht

**Wortlaut:** § 82 Abs 1 Satz 1 SPG: „Wer sich trotz vorausgegangener Abmahnung gegenüber einem Organ der öffentlichen Aufsicht oder gegenüber einem militärischen Organ im Wachdienst, während diese ihre gesetzlichen Aufgaben wahrnehmen, aggressiv verhält, begeht eine Verwaltungsübertretung“ (`NOR40279867`). BGBl. I Nr. 61/2016 hat mit 1. August 2016 die Worte ‚und dadurch eine Amtshandlung behindert‘ gestrichen.

**Rechtsprechung:** VwGH Ra 2018/01/0291, 25. September 2018 (`ECLI:AT:VWGH:2018:RA2018010291.L02`): »Somit setzt der Tatbestand des § 82 Abs. 1 SPG ein aggressives Verhalten und eine dadurch bedingte "Behinderung der Amtshandlung" voraus«. Als Beleg nennt der VwGH die Erläuterungen zur Stammfassung (148 der Beilagen, XVIII. GP).

**Materialien:** Ausschussbericht 1229 der Beilagen, XXV. GP, zu Z 34 bis 36 (https://www.parlament.gv.at/dokument/XXV/I/1229/fname_543614.pdf): ‚Durch den Verzicht auf die Behinderung der Amtshandlung sollen‘ ‚nunmehr grundsätzlich aggressive und damit schwerwiegend störende Verhaltensweisen gegenüber den genannten Organen als Verwaltungsübertretung geahndet werden.‘

**Modell:** `Vorfall.strafbarNachWortlaut` und `Vorfall.strafbarNachVwGH` rechnen beide Lesarten. Wo sie auseinandergehen, antwortet `Vorfall.strafbar` mit `offen` (`spg_aggressiv_ohne_behinderung`).

## Befunde

* **Gesetz und Gericht passen nicht zusammen** (`spg_aggressiv_ohne_behinderung`): Seit 1. August 2016 verlangt § 82 keine Behinderung der Amtshandlung mehr. Der VwGH verlangt sie weiter. Wird nichts behindert, antwortet das Modell `offen` (siehe Spannungen).
* **Einmal laut werden genügt nicht** (`spg_aggressiv`): Die Aggression muss nach der Abmahnung andauern.
* **Nicht zweimal** (`spg_aggressiv_oder_stoerung`): Wer nach § 82 bestraft wird, wird wegen derselben Tat nicht auch nach § 81 bestraft.
* **Im Vollrausch ist die Strafe gedeckelt** (`spg_vollrausch_strafe`): Sie beträgt höchstens 750 Euro, auch wenn für die Tat selbst mehr droht, und nie mehr, als für die Tat droht.

## Auslegung

* **Aggressiv:** Was dazu zählt, sagt das Gesetz nicht. Nach den Erläuterungen von 1991 (148 der Beilagen, XVIII. GP) ist dasselbe gemeint wie früher mit ‚ungestüm benimmt‘. Ob ein Verhalten aggressiv ist, ist eine Eingabe.
* **Widerstand und gefährliche Drohung** sind gerichtlich strafbar; dann entfällt nach § 85 die Verwaltungsstrafe.
* **Erschwerende Umstände im Rausch:** Haft bis zu zwei Wochen gibt es nur, wenn auch für die Tat selbst Haft droht.

## Zeitlicher Bereich

* Das Modell gibt die geltende Fassung wieder. § 82 ohne die Behinderung der Amtshandlung gilt seit 1. August 2016 (BGBl. I Nr. 61/2016), die Obergrenze von 750 Euro seit 1. August 2026 (BGBl. I Nr. 62/2026). Für frühere Tage sind die Antworten nicht geprüft.

## Nicht modelliert

* Die Folgen für den Führerschein (§ 7 FSG).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 82, 83 SPG, VwGH Ra 2018/01/0291, Ra 2018/01/0482, 2005/11/0185, 2010/11/0078, 98/11/0132 | `spg_aggressiv`, `spg_aggressiv_ohne_behinderung`, `spg_aggressiv_oder_stoerung`, `spg_vollrausch`, `spg_vollrausch_strafe`

namespace AustrianLawLean.SPG.AggressivesVerhalten

open Grundlagen (Datum)
open Grundlagen.Wertung (Wertung)
open Grundlagen.Wertung.Wertung
open Grundlagen.WertungSchnittstelle
open Ordnungsstoerung (verwaltungsstrafe geldstrafeBis haftBisTage)

/-- Jemand gerät mit einem Polizisten oder einer Wache aneinander. -/
structure Vorfall where
  /-- Organ der öffentlichen Aufsicht, etwa ein Polizist, oder militärisches Organ im Wachdienst. -/
  geschuetztesOrgan : Bool
  /-- Das Organ nimmt gerade seine gesetzlichen Aufgaben wahr. -/
  erfuelltAufgabe : Wertung
  abgemahnt : Bool
  /-- Das Verhalten nach der Abmahnung ist aggressiv. -/
  danachAggressiv : Wertung
  /-- Es behindert eine Amtshandlung. -/
  behindertAmtshandlung : Wertung
  gerichtlichStrafbar : Wertung
  deriving DecidableEq, Repr

/-- § 82 Abs 1 Satz 1, § 85: Ist das nach dem Wortlaut strafbar? -/
def Vorfall.strafbarNachWortlaut (v : Vorfall) : Wertung :=
  verwaltungsstrafe (und (ofBool (v.geschuetztesOrgan && v.abgemahnt)) (und v.erfuelltAufgabe v.danachAggressiv)) v.gerichtlichStrafbar

/-- VwGH Ra 2018/01/0291: Ist es strafbar, wenn dazu eine Amtshandlung behindert werden muss? -/
def Vorfall.strafbarNachVwGH (v : Vorfall) : Wertung := und v.strafbarNachWortlaut v.behindertAmtshandlung

/-- § 82 Abs 1 Satz 1: Droht eine Strafe? `offen`, wo Wortlaut und VwGH auseinandergehen.
    * @key p82/abs1/satz1 -/
def Vorfall.strafbar (v : Vorfall) : Wertung := if v.strafbarNachWortlaut = v.strafbarNachVwGH then v.strafbarNachWortlaut else offen

/-- § 82 Abs 1 Satz 2: Höchste Haft in Tagen; dieselbe Staffel wie bei der Ordnungsstörung, aber nur, wenn § 82 erfüllt ist.
    * @key p82/abs1/satz2 -/
def Vorfall.haftBisTage (v : Vorfall) (erschwerend : Wertung) (wiederholt : Bool) : Option Nat := match v.strafbar with
  | .ja => Ordnungsstoerung.haftBisTage erschwerend wiederholt
  | .nein => some 0
  | .offen => none

/-- § 82 Abs 2: Darf dieselbe Tat noch als Ordnungsstörung bestraft werden? `bestraftNach82`: Es gibt schon eine Strafe nach § 82 Abs 1. `stoerung`: Die Tat erfüllt auch § 81.
    * @key p82/abs2 -/
def auchAlsStoerung (bestraftNach82 : Bool) (stoerung : Wertung) : Wertung := und (ofBool (!bestraftNach82)) stoerung

/-- Eine Tat im Rausch. -/
structure Rauschtat where
  /-- Bei der Tat war er wegen des Rausches nicht zurechnungsfähig. -/
  unzurechnungsfaehig : Wertung
  /-- Er hat sich selbst berauscht, schuldhaft und noch zurechnungsfähig. -/
  schuldhaftBerauscht : Wertung
  /-- Nüchtern wäre die Tat eine Verwaltungsübertretung. -/
  sonstStrafbar : Wertung
  /-- Die Berauschung mit dieser Tat ist zugleich gerichtlich strafbar (§ 85), etwa nach § 287 StGB. -/
  gerichtlichStrafbar : Wertung
  deriving DecidableEq, Repr

/-- § 83 Abs 1, § 85, VwGH 2005/11/0185: Wird er wegen des Vollrausches bestraft?
    * @key p83/abs1 -/
def Rauschtat.strafbar (r : Rauschtat) : Wertung := Ordnungsstoerung.verwaltungsstrafe (und r.unzurechnungsfaehig (und r.schuldhaftBerauscht r.sonstStrafbar)) r.gerichtlichStrafbar

/-- § 83 Abs 1 und Abs 2 Satz 2: Höchste Geldstrafe in Euro. `drohtFuerTat`: was das Gesetz für die Tat selbst androht.
    * @key p83/abs2/satz2 -/
def rauschGeldstrafeBis (tat : Datum) (drohtFuerTat : Nat) : Option Nat := (geldstrafeBis tat).map (min drohtFuerTat)

/-- § 83 Abs 2: Höchste Haft in Tagen. `haftFuerTat`: Haft, die für die Tat selbst droht, 0 ohne Haftdrohung.
    * @key p83/abs2/satz1 -/
def rauschHaftBisTage (erschwerend : Wertung) (haftFuerTat : Nat) : Option Nat := match erschwerend with
  | .ja => some (min 14 haftFuerTat)
  | .nein => some 0
  | .offen => if haftFuerTat = 0 then some 0 else none

/-- Ein Mann beschimpft trotz Abmahnung wild gestikulierend einen Polizisten und behindert so eine Kontrolle. -/
def beispielVorfall : Vorfall := ⟨true, ja, true, ja, ja, nein⟩

/-- Befund: Aggressiv trotz Abmahnung und dabei die Amtshandlung behindert: strafbar. Ohne Abmahnung, ohne Aggression danach oder außerhalb der Aufgaben nicht. Haft nur bei erschwerenden Umständen. -/
theorem spg_aggressiv :
    beispielVorfall.strafbar = ja ∧ { beispielVorfall with abgemahnt := false }.strafbar = nein ∧ { beispielVorfall with danachAggressiv := nein }.strafbar = nein ∧
    { beispielVorfall with geschuetztesOrgan := false }.strafbar = nein ∧ { beispielVorfall with erfuelltAufgabe := nein }.strafbar = nein ∧ { beispielVorfall with gerichtlichStrafbar := ja }.strafbar = nein ∧
    beispielVorfall.haftBisTage nein true = some 0 ∧ beispielVorfall.haftBisTage ja false = some 7 ∧ beispielVorfall.haftBisTage ja true = some 14 ∧
    { beispielVorfall with abgemahnt := false }.haftBisTage ja true = some 0 ∧ { beispielVorfall with behindertAmtshandlung := nein }.haftBisTage ja true = none := by
  decide

/-- Befund: Wird keine Amtshandlung behindert, ist die Tat nach dem Wortlaut strafbar, nach dem VwGH nicht. -/
theorem spg_aggressiv_ohne_behinderung :
    let v := { beispielVorfall with behindertAmtshandlung := nein }
    v.strafbarNachWortlaut = ja ∧ v.strafbarNachVwGH = nein ∧ v.strafbar = offen := by
  decide

/-- Befund: Wer nach § 82 bestraft ist, wird für dieselbe Tat nicht auch nach § 81 bestraft. -/
theorem spg_aggressiv_oder_stoerung :
    auchAlsStoerung true ja = nein ∧ auchAlsStoerung false ja = ja ∧ auchAlsStoerung false nein = nein := by
  decide

/-- Strafbar ist der Vollrausch nur, wenn man sich schuldhaft berauscht hat und die Tat sonst strafbar wäre. Wer noch zurechnungsfähig ist, haftet für die Tat selbst. -/
theorem spg_vollrausch :
    let r : Rauschtat := ⟨ja, ja, ja, nein⟩
    r.strafbar = ja ∧ { r with unzurechnungsfaehig := nein }.strafbar = nein ∧ { r with schuldhaftBerauscht := nein }.strafbar = nein ∧ { r with sonstStrafbar := nein }.strafbar = nein ∧
    { r with schuldhaftBerauscht := offen }.strafbar = offen ∧ { r with gerichtlichStrafbar := ja }.strafbar = nein := by
  decide

/-- Befund: Droht für die Tat 5 900 Euro, bleibt es im Vollrausch bei 750. Drohen nur 90 Euro, sind auch im Vollrausch höchstens 90 möglich. Haft gibt es nur, wenn sie auch für die Tat droht. -/
theorem spg_vollrausch_strafe :
    rauschGeldstrafeBis ⟨2026, 9, 1⟩ 5900 = some 750 ∧ rauschGeldstrafeBis ⟨2026, 9, 1⟩ 90 = some 90 ∧ rauschGeldstrafeBis ⟨2026, 7, 31⟩ 5900 = some 500 ∧ rauschGeldstrafeBis ⟨2015, 1, 1⟩ 90 = none ∧
    rauschHaftBisTage ja 42 = some 14 ∧ rauschHaftBisTage ja 7 = some 7 ∧ rauschHaftBisTage ja 0 = some 0 ∧ rauschHaftBisTage nein 42 = some 0 ∧ rauschHaftBisTage offen 42 = none ∧ rauschHaftBisTage offen 0 = some 0 := by
  decide

end AustrianLawLean.SPG.AggressivesVerhalten
