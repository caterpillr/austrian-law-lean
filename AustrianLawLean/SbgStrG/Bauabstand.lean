import AustrianLawLean.Grundlagen.Wertung

/-!
# Salzburger Landesstraßengesetz 1972: Bauführungen an Landesstraßen (§ 25 Abs 1 bis 3)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Landesrecht Salzburg, ‚Gesamte Rechtsvorschrift für Salzburger Landesstraßengesetz 1972, Fassung vom 23.12.2026‘
(Abruf des Gesamttextes). Gesetzesnummer 10000206, Stammfassung „LGBl Nr 119/1972 (WV)“, zuletzt geändert durch „LGBl Nr 78/2025“
(§ 40 Abs 1 und 2). Dokumentnummer von § 25: `LSB40002340` (siehe ‚Rechtsprechung und Fassung‘).
Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), Landesrecht Salzburg.

Zitate:
* **§ 25 Abs 1:** „Bei Bauführungen und sonstigen baulichen Maßnahmen an Landesstraßen in der geschlossenen Ortschaft ist die festgesetzte Baulinie oder Baufluchtlinie einzuhalten. Mangels einer solchen findet auf diese baulichen Maßnahmen Abs. 2 erster Satz Anwendung.“
* **§ 25 Abs 2:** „Bauführungen und sonstige bauliche Maßnahmen an Landesstraßen außerhalb geschlossener Ortschaften dürfen innerhalb einer Entfernung von 12 m ab dem Fahrbahnrad ohne Zustimmung der Landesstraßenverwaltung nicht durchgeführt werden. Dies gilt jedoch nicht für in der üblichen Weise gestaltete Weidezäune. Das Land (Landesstraßenverwaltung) ist in einem Verfahren über Bauvorhaben innerhalb der bezeichneten Grenze Partei im Sinne des § 8 AVG 1950 und darf eine solche Zustimmung insbesondere nicht erteilen, wenn das Vorhaben den Interessen des Straßenbaues oder der Sicherheit, Leichtigkeit und Flüssigkeit des Verkehrs widerspricht.“
* **§ 25 Abs 3:** „Die Bestimmung des Abs. 2 gilt dann auch für Bauführungen und sonstige bauliche Maßnahmen in geschlossenen Ortschaften, wenn die Landesstraße als Ortsumfahrung erklärt wurde.“
* **§ 1 Abs 3:** „Als geschlossene Ortschaft im Sinn dieses Gesetzes gilt das verbaute Gebiet, als Ortsdurchfahrt eine durch eine geschlossene Ortschaft führende Straßenstrecke. Ein Gebiet gilt dann als verbaut, wenn die örtliche Zusammengehörigkeit mehrerer Bauwerke leicht erkennbar ist.“

Der RIS-Text hat „Fahrbahnrad“ (so im Gesetz). Das Modell liest es als Fahrbahnrand.

## Rechtsprechung und Fassung

Abgefragt am 23. 12. 2026 (VwGH). Die Suche ‚Salzburger Landesstraßengesetz‘ ergibt 88 Treffer, davon nur die erste Seite gelesen. Von
den zwei Rechtssätzen der Liste betrifft Ra 2017/06/0156 den § 40 LStG 1972 (Rechtssatz-Kopf) und Ra 2015/06/0091 die VwGG § 30. Keine Stelle zu
§ 25 Abs 2 gefunden; in den gespeicherten Texten keine Stelle zu § 25 Abs 2 (Suche im Text nach ‚Fahrbahnrad‘, ‚Fahrbahnrand‘, ‚Landesstraße‘,
‚Bauabstand‘). Ergebnis: keine Rechtsprechung zu § 25 Abs 2 in dieser Abfrage; die Befunde stützen sich auf den Wortlaut.

Die Paragraphen-Seite zu § 25 hat die Dokumentnummer `LSB40002340`, gültig ab 12. 12. 1972, zuletzt aktualisiert 14. 7. 2023; ihr Wortlaut Abs 1 bis 3
stimmt mit dem Gesamttext überein. § 1 hat `LSB40002888` (gültig ab 1. 10. 2001). § 26 ist hier nicht Gegenstand.

## Befunde

* **Zwölf Meter ab dem Fahrbahnrand, außerhalb geschlossener Ortschaften (`zone_12m`):** An einer Landesstraße außerhalb geschlossener
  Ortschaften braucht jede Bauführung innerhalb von 12 m die Zustimmung der Landesstraßenverwaltung; 12,00 m (1200 cm) gehört noch dazu,
  12,01 m nicht. „innerhalb einer Entfernung von 12 m“ wird als Abstand ≤ 12 m gelesen (Lesart). Der Abstand ist Eingabe.
* **In der geschlossenen Ortschaft gilt zuerst die Baulinie (`baulinie`):** Nach § 25 Abs 1 ist eine festgesetzte Baulinie oder
  Baufluchtlinie einzuhalten, ohne Abstandsgrenze. Ob es eine solche gibt, ist eine Tatsache des Aufrufers; das Modell rechnet ihren Inhalt
  nicht aus (`baulinieEinhalten`).
* **Ohne Baulinie in der Ortschaft gilt nur der erste Satz des Abs 2 (`ortschaft_satz1`):** Abs 1 verweist nur auf „Abs. 2 erster Satz“.
  Die Zone von 12 m und die Zustimmungspflicht gelten also auch dort; Weidezaun-Ausnahme (Satz 2) und Versagung (Satz 3) gelten dort nach dem
  Wortlaut nicht. Das ist eine Lesart der Verweisung, die das Modell so umsetzt.
* **Die Ortsumfahrung holt die volle Regel zurück (`ortsumfahrung`):** Ist die Landesstraße durch Verordnung als Ortsumfahrung erklärt,
  gilt Abs 2 ganz (also mit Weidezaun-Ausnahme und Versagung) auch in geschlossenen Ortschaften (§ 25 Abs 3). Die Verordnung ist Tatsache.
* **Die Zustimmungspflicht gilt nicht für übliche Weidezäune (`weidezaun`):** „in der üblichen Weise gestaltete Weidezäune“ ist eine
  Wertung der Gestaltung. Die Eingabe `weidezaun` gibt sie an; ein Weidezaun ist ausgenommen, wo Satz 2 gilt.
* **Das Land darf insbesondere dann nicht zustimmen, wenn das Vorhaben widerspricht (`versagung`):** „insbesondere“ nennt einen
  Versagungsgrund neben der Grundregel, nicht den einzigen. Steht der Widerspruch fest, ist die Zustimmung nicht zu erteilen
  (`nichtErteilbar`). Ist er nicht festgestellt, bleibt es bei der Pflicht zur Zustimmung (`zustimmungNoetig`); das sagt nicht, dass die
  Zustimmung erteilt wird. Ist er offen, bleibt das Ergebnis offen.

## Nicht modelliert

* **§ 25 Abs 1 Satz 3 (Änderung der Baulinie auf Antrag der Landesstraßenverwaltung):** nicht modelliert.
* **Der Inhalt der Baulinie oder Baufluchtlinie:** Der Abstand, den sie festsetzt, ist nicht Gegenstand; das Ergebnis `baulinieEinhalten`
  sagt nur, dass sie maßgeblich ist.
* **Andere Straßen (§ 42 Abs 1):** Eine Bestimmung des Gesetzes erstreckt §§ 25 und 26 auf andere Straßen als Landesstraßen, wenn dort genannte
  Voraussetzungen vorliegen (§ 42 Abs 2: Feststellung durch Verordnung; nicht modelliert). Das Modell prüft nur Landesstraßen (Eingabe `landesstrasse`); für andere Straßen sagt es nichts.
* **Die Frist und die Entscheidung des Landes:** Ob die Landesstraßenverwaltung zustimmt, rechnet das Modell nicht; der Verfahrensgang
  (§ 8 AVG 1950) ist nicht modelliert.
* **Übergangsbestimmungen (§ 47 Abs 1 bis 10):** gelesen; keine nennt § 25. § 25 gilt laut Paragraphen-Seite in dieser Fassung seit 12. 12. 1972;
  für frühere Zeitpunkte sagt das Modell nichts.
* **Bestehende Zustimmungen:** Ob für ein Vorhaben schon eine Zustimmung vorliegt, ist keine Eingabe.
* **Bauordnung und Raumplanung des Landes:** nicht berührt.
-/

-- Modultabelle: § 25 Abs 1 bis 3, § 1 Abs 3 Sbg. LStG 1972 | `zone_12m`, `baulinie`, `ortschaft_satz1`, `ortsumfahrung`, `weidezaun`, `versagung`

namespace AustrianLawLean.SbgStrG.Bauabstand

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-- Zone in Zentimetern: 12 m ab dem Fahrbahnrand (§ 25 Abs 2 erster Satz). -/
def zonenTiefe : Nat := 1200

/-- Lage einer Bauführung. Alle Angaben sind Tatsachen, die der Aufrufer nennt; es gibt keinen Standardwert. -/
structure Lage where
  /-- Ist die Straße eine Landesstraße (§ 25 gilt für sie)? -/
  landesstrasse : Bool
  /-- Abstand in cm ab dem Fahrbahnrand. -/
  abstandCm : Nat
  /-- Liegt die Stelle innerhalb einer geschlossenen Ortschaft (§ 1 Abs 3)? -/
  innerhalbOrtschaft : Bool
  /-- Ist die Landesstraße durch Verordnung als Ortsumfahrung erklärt (§ 25 Abs 3)? -/
  ortsumfahrung : Bool
  /-- Ist die Einfriedung ein in der üblichen Weise gestalteter Weidezaun (§ 25 Abs 2 Satz 2)? -/
  weidezaun : Bool
  /-- Ist eine Baulinie oder Baufluchtlinie festgesetzt (§ 25 Abs 1)? -/
  baulinie : Bool

/-- Ergebnis für eine Bauführung nach § 25. `nichtErfasst`: die Regel erfasst die Stelle nicht (keine Aussage über zulässig).
    `baulinieEinhalten`: in der Ortschaft ist die festgesetzte Baulinie einzuhalten (§ 25 Abs 1 Satz 1). `zustimmungNoetig`: ohne
    Zustimmung der Landesstraßenverwaltung darf nicht gebaut werden. In der Ortschaft ohne Ortsumfahrung gilt Satz 3 nach dem Verweis nicht (Lesart), also wird ein Widerspruch hier nicht ausgewertet.
    `weidezaunAusgenommen`: übliche Weidezäune sind nach Satz 2 ausgenommen. `nichtErteilbar`: die Zustimmung darf nicht erteilt
    werden (der Widerspruch steht fest). `offen`. -/
inductive Ergebnis where
  | nichtErfasst
  | baulinieEinhalten
  | zustimmungNoetig
  | weidezaunAusgenommen
  | nichtErteilbar
  | offen
  deriving DecidableEq, Repr

/-- Ergebnis nach § 25 Abs 1 bis 3. `widerspruch` ist die Wertung ‚das Vorhaben widerspricht den Interessen des Straßenbaues oder der
    Sicherheit, Leichtigkeit und Flüssigkeit des Verkehrs‘ (§ 25 Abs 2 Satz 3). Die Reihenfolge folgt dem Wortlaut: Baulinie zuerst,
    dann die Zone, dann die Stufe innerhalb der Ortschaft (nur Satz 1), zuletzt die volle Regel außerhalb oder als Ortsumfahrung. -/
def pruefe (l : Lage) (widerspruch : Wertung) : Ergebnis :=
  if !l.landesstrasse then .nichtErfasst
  else if l.innerhalbOrtschaft && l.baulinie && l.ortsumfahrung && decide (l.abstandCm ≤ zonenTiefe) then .offen
  else if l.innerhalbOrtschaft && l.baulinie then .baulinieEinhalten
  else if decide (zonenTiefe < l.abstandCm) then .nichtErfasst
  else if l.innerhalbOrtschaft && !l.ortsumfahrung then .zustimmungNoetig
  else if l.weidezaun then .weidezaunAusgenommen
  else match widerspruch with
    | ja => .nichtErteilbar
    | nein => .zustimmungNoetig
    | offen => .offen

/-! ## Sätze -/

/-- Die Zone endet bei 12 m: 1200 cm ist noch erfasst, 1201 cm nicht. Beispiel: Garage an einer Landesstraße außerhalb des Ortes. -/
theorem zone_12m :
    pruefe ⟨true, 1200, false, false, false, false⟩ nein = .zustimmungNoetig ∧
      pruefe ⟨true, 1201, false, false, false, false⟩ nein = .nichtErfasst := by
  decide

/-- Im Ort ohne Baulinie gilt nur der erste Satz des Abs 2: Zone ja, Versagung und Weidezaun nein. Beispiel: Zufahrt in 5 m Abstand im Ort. -/
theorem ortschaft_satz1 :
    pruefe ⟨true, 500, true, false, false, false⟩ ja = .zustimmungNoetig ∧
      pruefe ⟨true, 500, true, false, true, false⟩ nein = .zustimmungNoetig ∧
      pruefe ⟨true, 1500, true, false, false, false⟩ nein = .nichtErfasst := by
  decide

/-- Eine festgesetzte Baulinie ist im Ort maßgeblich, ohne Abstandsgrenze. Beispiel: Haus an der Baulinie in 50 cm Abstand. -/
theorem baulinie :
    pruefe ⟨true, 50, true, false, false, true⟩ nein = .baulinieEinhalten ∧
      pruefe ⟨true, 5000, true, false, false, true⟩ nein = .baulinieEinhalten ∧
      pruefe ⟨true, 500, true, true, false, true⟩ nein = .offen ∧
      pruefe ⟨true, 1201, true, true, false, true⟩ nein = .baulinieEinhalten := by
  decide

/-- Eine Ortsumfahrung holt die volle Regel des Abs 2 zurück: Weidezaun-Ausnahme gilt wieder. Beispiel: Weidezaun in 5 m im Ort, Ortsumfahrung. -/
theorem ortsumfahrung :
    pruefe ⟨true, 500, true, true, true, false⟩ nein = .weidezaunAusgenommen ∧
      pruefe ⟨true, 500, true, true, false, false⟩ nein = .zustimmungNoetig := by
  decide

/-- Übliche Weidezäune sind außerhalb der Ortschaft ausgenommen, auch innerhalb der Zone. Beispiel: Weidezaun in 3 m Abstand. -/
theorem weidezaun :
    pruefe ⟨true, 300, false, false, true, false⟩ ja = .weidezaunAusgenommen := by
  decide

/-- Ein festgestellter Widerspruch verbietet die Zustimmung, ein offener lässt das Ergebnis offen. Beispiel: Einfahrt in 8 m Abstand. -/
theorem versagung :
    pruefe ⟨true, 800, false, false, false, false⟩ ja = .nichtErteilbar ∧
      pruefe ⟨true, 800, false, false, false, false⟩ nein = .zustimmungNoetig ∧
      pruefe ⟨true, 800, false, false, false, false⟩ offen = .offen := by
  decide

/-- Keine Regel für Gemeindestraßen ohne Verordnung nach § 42 Abs 1. Beispiel: Gemeindestraße in 3 m Abstand; das Modell sagt dazu nichts (`nichtErfasst`). -/
theorem gemeindestrasse_nichterfasst :
    pruefe ⟨false, 300, false, false, false, false⟩ nein = .nichtErfasst := by
  decide

end AustrianLawLean.SbgStrG.Bauabstand
