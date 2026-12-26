import AustrianLawLean.Nationalparks.Begriffe

/-!
# Nationalpark Donau-Auen (Niederösterreich und Wien): Regeln für Besucher

Fassung: RIS, Landesrecht Niederösterreich, Gesetzesnummer `20000675` (NÖ Nationalparkgesetz), Stand 26. Dezember 2026: § 5
(`LNO40027085`), § 6 (`LNO40027086`), § 4 (`LNO40027084`). Verordnung Gesetzesnummer `20000676`: § 2 (`LNO40036552`), § 5 (`LNO40036555`).
Landesrecht Wien, Gesetzesnummer `20000420` (Wiener Nationalparkgesetz): § 6 (`LWI40013528`). CC BY 4.0.

Zitate (Wortlaut im RIS):
* **§ 5 Abs 2 der NÖ Verordnung:** „Besucher des Nationalparks dürfen diesen ohne Entrichtung eines Entgeltes zu Erholungszwecken betreten und sich dort aufhalten.“
* **§ 6 Abs 2 Z 3 Wiener Gesetz:** „Unzulässig ist dabei jedenfalls die Mitnahme und das Verwenden von Fahrrädern (ausgenommen auf besonders gekennzeichneten Wegen), Rollerskatern, Booten, Surfbrettern, Eislaufschuhen sowie die Mitnahme von nicht an der Leine geführten Hunden und das Erregen von den Naturraum beeinträchtigendem Lärm.“

## Rechtsprechung

Verwaltungsgericht Wien 3. 12. 2021, VGW-001/042/13550/2020 (ECLI:AT:LVWGWI:2021:VGW.001.042.13550.2020): Ein in der Oberen
Lobau frei herumlaufender Hund war dort kein verbotener Eingriff nach § 6 Abs 1; die Beschwerde hatte Erfolg und das
Strafverfahren wurde eingestellt. Aus der Begründung: »Solch eine Veränderung wird nun aber durch das bloße Herumlaufen eines
Hundes keineswegs bewirkt, sodass denkunmöglich dieser Umstand als tatbildlich eingestuft werden kann.« Die Leinenregel des
§ 6 Abs 2 Z 3 behandelt die Entscheidung nicht ausdrücklich. Sonst nicht recherchiert.

## Befunde

* **Befund:** In Wien gilt das Eingriffsverbot im ganzen Nationalpark, in Niederösterreich nur in den Naturzonen; die
  Außenzone hat eigene Verbote (`wien_hund_leine`).
* **Befund:** In Niederösterreich bleiben Verordnungen nach dem Naturschutzgesetz unberührt, soweit sie weiter gehen (§ 4
  Abs 3 des Gesetzes); Teile des Parks sind auch Naturschutzgebiet (Lobau-Schüttelau-Schönauer Haufen).

## Nicht modelliert

* Ausnahmen für Grundeigentümer, Einsatzkräfte und die Nationalparkverwaltung, Überflugregeln (in der Naturzone gelten Drohnen und Flugmodelle unter 500 m als Eingriff, § 5 Abs 2), Badeplätze,
  die Zonen des Naturschutzgebiets.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Nationalpark Donau-Auen in Niederösterreich und Wien: Regeln für Besucher | `wien_hund_leine`

set_option autoImplicit false

namespace AustrianLawLean.Nationalparks.DonauAuen

open AustrianLawLean.Nationalparks

/-- Niederösterreich, Naturzone (mit und ohne Managementmaßnahmen). -/
def noeKern : Thema → Wert
  | .wege => .nurBesucherwege
  | .hund => .leine
  | .zelten => .nichtGenanntEingriff
  | .feuer => .nichtGenanntEingriff
  | .pflanzen => .jederEingriff
  | .rad => .nichtGenanntEingriff

/-- Niederösterreich, Außenzone. -/
def noeAussen : Thema → Wert
  | .wege => .betretenErlaubt
  | .hund => .nichtGenannt
  | .zelten => .imWaldZustimmung
  | .feuer => .imWaldFeuerVerbot
  | .pflanzen => .artenschutzNsg
  | .rad => .nurGekennzeichnet

/-- Niederösterreich nach Zone. -/
def noe : Zone → Thema → Wert
  | .kern => noeKern
  | .aussen => noeAussen

/-- Wien: eine Regel für das ganze Gebiet. -/
def wien : Zone → Thema → Wert
  | _, .wege => .nurGekennzeichnet
  | _, .hund => .leine
  | _, .zelten => .nichtGenanntEingriff
  | _, .feuer => .nichtGenanntEingriff
  | _, .pflanzen => .jederEingriff
  | _, .rad => .nurGekennzeichnet

/-- **Wien:** Hunde an die Leine, im ganzen Gebiet. -/
theorem wien_hund_leine (z : Zone) : wien z .hund = .leine := by
  cases z <;> rfl

/-- Niederösterreich: Das Eingriffsverbot steht nur für die Naturzone, außen bleiben Artenschutz und Naturschutzgebiet. -/
theorem noe_zonen_pflanzen : noe .kern .pflanzen = .jederEingriff ∧ noe .aussen .pflanzen = .artenschutzNsg := ⟨rfl, rfl⟩

end AustrianLawLean.Nationalparks.DonauAuen
