import AustrianLawLean.Grundlagen.DatumZurueck
import AustrianLawLean.Grundlagen.Wertung

/-!
# Steiermärkisches Leichenbestattungsgesetz 2010: Verwaltungsübertretungen (§ 43 StLBG)

Keine Rechtsauskunft. Siehe README.

Quelle: RIS, Steiermärkisches Leichenbestattungsgesetz 2010, Gesetzesnummer 20000024, Fassung vom 25. Dezember 2026,
CC BY 4.0. § 43 (`LST40014884`), § 21 (`LST40000222`). VStG § 22 (`NOR40147707`).

**§ 43 Abs 1:** „Eine Verwaltungsübertretung begeht und mit Geldstrafe bis zu 5.000 Euro, im Fall von deren
Uneinbringlichkeit mit Ersatzfreiheitsstrafe bis zu vier Wochen, zu bestrafen ist, wer 1. die im § 4 vorgeschriebene
Todesfallsanzeige unterlässt; 2. seiner Verpflichtung nach § 5 Abs. 1 und 2 nicht nachkommt; 3. den Bestimmungen des § 6
Abs. 1, 2, 3 und 4 zuwiderhandelt; 4. entgegen der Vorschrift des § 12 Abs. 2 die Obduktion durchführt; 5. den
Bestimmungen des § 16 zuwiderhandelt; 6. entgegen der Vorschrift des § 18 eine Leiche im Sterbehaus oder überhaupt
außerhalb der Aufbahrungshalle oder Leichenkammer aufbahrt; 7. den Bestimmungen nach § 19 und § 20 zuwiderhandelt; 8. eine
Bestattung außerhalb eines Friedhofes vornimmt, ohne die nach § 21 Abs. 4 erforderliche Bewilligung erwirkt zu haben;
9. den Vorschriften des § 22 zuwiderhandelt; 10. den Vorschriften des § 24 zuwiderhandelt; 11. den Bestimmungen des § 25
Abs. 1, 2 und 3 zuwiderhandelt; 12. den Bestimmungen des § 26 Abs. 4, § 27 und § 28 zuwiderhandelt; 13. ohne Bewilligung
nach § 29 Abs. 1 eine Enterdigung vornimmt; 14. den Vorschriften des § 30 zuwiderhandelt; 15. den auf Grund dieses
Gesetzes erlassenen Anordnungen zuwiderhandelt.“

**VStG § 22 Abs 1:** „Soweit die Verwaltungsvorschriften nicht anderes bestimmen, ist eine Tat als Verwaltungsübertretung
nur dann strafbar, wenn sie nicht den Tatbestand einer in die Zuständigkeit der Gerichte fallenden strafbaren Handlung
bildet.“

## Geltungsbeginn

Die verwendete Fassung des § 43 gilt seit 1. Jänner 2014 (LGBl. Nr. 87/2013, § 46a Abs 1). Die Vorfassung (`LST40000244`)
führte die Subsidiarität selbst an und nannte in Z 15 ‚bescheidmäßige Anordnungen‘. Für Taten vor 2014 sagt das Modell
nichts (`none`).

## Lesarten

* Die heutige Fassung nennt die Subsidiarität nicht mehr; das Modell wendet § 22 Abs 1 VStG an (Eingabe `gerichtlich`).
  Ob eine andere Verwaltungsvorschrift etwas anderes bestimmt, wird nicht geprüft.
* Ein Verhalten ohne Ziffer ist `nichtImKatalog`; das heißt nicht, dass es erlaubt ist.
* Z 8 verweist auf „§ 21 Abs. 4“. Der regelt heute die Bewilligung zur **Auflassung** einer privaten Begräbnisstätte; die
  Bewilligung, außerhalb eines Friedhofs beizusetzen, steht in § 21 Abs 3. Das Modell entscheidet den Widerspruch nicht und
  sagt zu einer Bestattung ohne die Bewilligung nach Abs 3 `offen`.

## Rechtsprechung

Keine Entscheidung zu § 43 StLBG gefunden: Abfragen am 25. Dezember 2026 bei Vwgh, Lvwg, Vfgh und Justiz nach
‚Leichenbestattungsgesetz Steiermark‘ und bei Vwgh nach der Norm ‚LeichenbestattungsG Stmk‘ (dort nur Entscheidungen zum
Vorgängergesetz 1992, keine zu seinen Strafbestimmungen).

## Befunde

* **Z 8 verweist offenbar auf den falschen Absatz (`ausserhalb_ohne_bewilligung_offen`, ausgewiesen):** § 43 Abs 1 Z 8 nennt die
  Bewilligung „nach § 21 Abs. 4“, § 21 Abs 4 regelt aber die Auflassung; die Beisetzung außerhalb eines Friedhofs
  bewilligt Abs 3. Gleich lautet schon die Stammfassung (`LST40000244`). Ob ein Redaktionsversehen vorliegt, ist nicht
  belegt (Materialien nicht gelesen).
* **Kein Tatbestand für die Frist (`frist_nicht_im_katalog`, ausgewiesen):** Die 14-Tage-Frist und der Totenbeschauschein des § 23 stehen
  in keiner Ziffer; Verstöße dagegen nennt der Katalog nicht ausdrücklich (Anordnungen nach Z 15 bleiben).

## Nicht modelliert

* § 43 Abs 2 (Mitteilung an die Landesregierung), Verschulden (§ 5 VStG), Strafbemessung und Verjährung (§ 31 VStG).
-/

-- Modultabelle: § 43 StLBG (Steiermark), § 22 VStG | `ausserhalb_ohne_bewilligung_offen` (ausgewiesen), `frist_nicht_im_katalog` (ausgewiesen), `subsidiaer` (ausgewiesen)

namespace AustrianLawLean.StmkLBG.Strafen

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- Inkrafttreten der Fassung des § 43 (LGBl. Nr. 87/2013). -/
def inKraft : Datum := ⟨2014, 1, 1⟩

/-- § 43 Abs 1: das Verhalten nach Ziffern, dazu `zeitpunktBestattung` (§ 23) und die Bestattung ohne Bewilligung nach § 21
Abs 3, die der Katalog nicht oder unklar erfasst. -/
inductive Tat where
  | todesfallsanzeigeUnterlassen
  | unterstuetzungNichtGeleistet
  | veraenderungAmSterbeort
  | obduktionEntgegenParagraph12
  | bestattungspflichtVerletzt
  | aufbahrungAusserhalb
  | einsargungOderThanatopraxie
  /-- Außerhalb eines Friedhofs ohne die Bewilligung nach § 21 Abs 3. -/
  | bestattungAusserhalbOhneBewilligung
  | feuerbestattungswidrig
  | aschenwidrig
  | ueberfuehrungsAnzeigeOderBewilligung
  | ueberfuehrungsDurchfuehrung
  | enterdigungOhneBewilligung
  | enterdigungsBefugnis
  | gegenAnordnung
  /-- § 23: Bestattung ohne Totenbeschauschein oder nach 14 Tagen. -/
  | zeitpunktBestattung
  deriving DecidableEq, Repr

/-- Rechtsfolge. -/
inductive Folge where
  | subsidiaer
  | uebertretung (maxCent wochenErsatz : Nat)
  | nichtImKatalog
  /-- Der Katalog nennt für diesen Fall eine Vorschrift, die nicht passt. -/
  | offen
  deriving DecidableEq, Repr

/-- § 43 Abs 1 am Tag `tattag`; `gerichtlich`: die Tat bildet den Tatbestand einer gerichtlich strafbaren Handlung (§ 22 Abs 1
VStG). -/
def folge (tattag : Datum) (t : Tat) (gerichtlich : Bool) : Option Folge :=
  if Datum.le inKraft tattag then
    some <|
      if t = .zeitpunktBestattung then .nichtImKatalog
      else if gerichtlich then .subsidiaer
      else if t = .bestattungAusserhalbOhneBewilligung then .offen
      else .uebertretung 500000 4
  else none

/-! ## Sätze und Beispiele -/

/-- § 22 Abs 1 VStG: Gerichtlich Strafbares ist nie eine Übertretung nach § 43. Ausgewiesen: folgt aus der Definition. -/
theorem subsidiaer (d : Datum) (t : Tat) (n w : Nat) : folge d t true ≠ some (.uebertretung n w) := by
  unfold folge
  split
  · split <;> simp
  · simp

/-- Befund: Die Bestattung außerhalb eines Friedhofs ohne die Bewilligung nach § 21 Abs 3 ist `offen` (Z 8 nennt Abs 4). Ausgewiesen. -/
theorem ausserhalb_ohne_bewilligung_offen (d : Datum) (h : Datum.le inKraft d = true) :
    folge d .bestattungAusserhalbOhneBewilligung false = some .offen := by
  simp [folge, h]

/-- Befund: Die Frist des § 23 steht in keiner Ziffer. Ausgewiesen. -/
theorem frist_nicht_im_katalog (d : Datum) (g : Bool) (h : Datum.le inKraft d = true) :
    folge d .zeitpunktBestattung g = some .nichtImKatalog := by
  simp [folge, h]

/-- Der Rahmen gilt für die übrigen Ziffern; vor 2014 sagt das Modell nichts. -/
example : folge ⟨2026, 3, 1⟩ .enterdigungOhneBewilligung false = some (.uebertretung 500000 4) ∧
    folge ⟨2026, 3, 1⟩ .gegenAnordnung false = some (.uebertretung 500000 4) ∧
    folge ⟨2026, 3, 1⟩ .enterdigungOhneBewilligung true = some .subsidiaer ∧
    folge ⟨2026, 3, 1⟩ .zeitpunktBestattung false = some .nichtImKatalog ∧
    folge ⟨2013, 12, 31⟩ .enterdigungOhneBewilligung false = none := by decide

end AustrianLawLean.StmkLBG.Strafen
