import AustrianLawLean.Grundlagen.Wertung

/-!
# Umbau, Verkauf und Umbenennung eines Spitals (§§ 4, 5 KAKuG)

Fassung: RIS, Krankenanstalten- und Kuranstaltengesetz (Gesetzesnummer `10010285`), geltende Fassung am 28. Dezember 2026. § 4 (`NOR40211919`), § 5 (`NOR40120525`).

* **Umbau:** Jede geplante räumliche Veränderung ist der Landesregierung anzuzeigen.
* **Wesentliche Veränderung:** Sie braucht eine Bewilligung, auch bei Geräten oder beim Angebot.
* **Verkauf, Verpachtung, neuer Name:** Dafür braucht es immer eine Bewilligung, auch wenn nur ein Teil übertragen wird.
* **Ambulatorium einer Krankenkasse:** Kauft oder erweitert eine Kasse ein Ambulatorium, gelten die Regeln für ein neues entsprechend.
* **Grundsatzgesetz:** Der Bund gibt hier nur die Grundsätze vor. Was im Einzelfall gilt, steht im Krankenanstaltengesetz des Landes.
* **Seit wann:** § 4 gilt in dieser Fassung seit 16. Jänner 2019, § 5 seit 19. August 2010. Frühere Zeiten sind nicht geprüft.

## Rechtsprechung

Gesucht am 28. Dezember 2026 (nur Rechtssätze): VwGH, OGH und VfGH zu `KAKuG §4` und `§5`. Ein Treffer.

* **VwGH 6. 5. 2022, Ro 2019/11/0018:** Erweitert eine Krankenkasse ihr Ambulatorium, ist grundsätzlich der Bedarf zu prüfen. Die Ausnahme bei einem Einvernehmen mit der Ärztekammer, von der die Entscheidung spricht, stand in § 3a Abs 9. Er ist seit 2024 aufgehoben.

## Zweifel

* **Wann eine Veränderung „wesentlich“ ist:** Das sagt das Gesetz nicht. Es ist eine Eingabe.
* **Unwesentliche Veränderung:** Das Gesetz verlangt die Bewilligung nur für wesentliche. Das Modell schließt daraus, dass das KAKuG für andere keine verlangt. Das Land kann mehr verlangen.
* **Anzeige bei anderen Vorgängen:** Der Absatz verlangt sie nur bei räumlichen Veränderungen. Sonst ist das Ergebnis `offen`.
* **„Insbesondere nur dann“ bei Fondskrankenanstalten:** Fehlt eine der zwei Voraussetzungen, ist die Bewilligung ausgeschlossen. Sind beide erfüllt, ist das Ergebnis `offen`.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: §§ 4, 5 KAKuG: Umbau, Erweiterung, Verkauf, Verpachtung und Umbenennung von Krankenanstalten | `verkauf_braucht_bewilligung`, `umbau_anzeigen`

namespace AustrianLawLean.KAKuG.Aenderungen

open Grundlagen.Wertung Grundlagen.Wertung.Wertung

/-- Was der Betreiber vorhat. -/
inductive Vorgang where
  | raeumlicheVeraenderung
  /-- Andere Geräte. -/
  | ausstattung
  | leistungsangebot
  /-- Eine Krankenkasse erwirbt oder erweitert ein Ambulatorium. -/
  | kassenambulatorium
  | verpachtung
  /-- Übertragung auf einen anderen Rechtsträger, auch nur eines Teils. -/
  | uebertragung
  /-- Änderung des Namens. -/
  | bezeichnung
  deriving DecidableEq, Repr

/-- § 4 Abs 1 Satz 1: Ist das der Landesregierung anzuzeigen?
    * @key 10010285/p4/abs1/satz1 -/
def anzeigen : Vorgang → Wertung
  | .raeumlicheVeraenderung => .ja
  | _ => .offen

/-- § 4 Abs 1 Satz 2 und Abs 2, § 5: Braucht das eine Bewilligung der Landesregierung? `wesentlich` zählt nur bei Räumen, Ausstattung und Leistungsangebot. Beim Ambulatorium einer Krankenkasse gelten §§ 3a und 3b entsprechend (Errichtung und Betrieb).
    * @key 10010285/p4/abs1/satz2
    * @key 10010285/p4/abs2
    * @key 10010285/p5 -/
def bewilligen (wesentlich : Wertung) : Vorgang → Wertung
  | .raeumlicheVeraenderung | .ausstattung | .leistungsangebot => wesentlich
  | .kassenambulatorium | .verpachtung | .uebertragung | .bezeichnung => .ja

/-- § 4 Abs 1 Satz 3: Darf die wesentliche Veränderung bewilligt werden? `fonds`: Das Spital wird über den Landesgesundheitsfonds finanziert. `planErfuellt`: Es hält die Vorgaben des verbindlichen Plans ein (Verordnungen nach § 23 oder § 24 G-ZG).
    * @key 10010285/p4/abs1/satz3 -/
def bewilligungMoeglich (fonds : Bool) (planErfuellt strukturqualitaet : Wertung) : Wertung :=
  if fonds && und planErfuellt strukturqualitaet = .nein then .nein else .offen

/-- **Umbau:** Er ist immer anzuzeigen. Eine Bewilligung braucht er nur, wenn er wesentlich ist. -/
theorem umbau_anzeigen :
    anzeigen .raeumlicheVeraenderung = .ja ∧ bewilligen .nein .raeumlicheVeraenderung = .nein ∧ bewilligen .ja .raeumlicheVeraenderung = .ja ∧ bewilligen .offen .raeumlicheVeraenderung = .offen ∧
    bewilligen .ja .ausstattung = .ja ∧ bewilligen .nein .leistungsangebot = .nein ∧ anzeigen .ausstattung = .offen ∧ anzeigen .bezeichnung = .offen := by decide

/-- **Verkauf, Verpachtung, neuer Name:** Die Bewilligung ist immer nötig, auch wenn sonst nichts Wesentliches geschieht. Ebenso, wenn eine Krankenkasse ein Ambulatorium kauft oder erweitert. -/
theorem verkauf_braucht_bewilligung :
    [Vorgang.uebertragung, .verpachtung, .bezeichnung, .kassenambulatorium].map (bewilligen .nein) = List.replicate 4 .ja := by decide

/-- **Spital mit Geld aus dem Landesgesundheitsfonds:** Ohne Übereinstimmung mit dem Plan oder ohne Strukturqualität gibt es keine Bewilligung. -/
theorem fondsspital_nur_nach_plan :
    bewilligungMoeglich true .nein .ja = .nein ∧ bewilligungMoeglich true .ja .nein = .nein ∧ bewilligungMoeglich true .ja .ja = .offen ∧ bewilligungMoeglich false .nein .nein = .offen := by decide

end AustrianLawLean.KAKuG.Aenderungen
