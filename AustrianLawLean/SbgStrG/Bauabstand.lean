import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.WertungSchnittstelle

/-!
# Salzburger Landesstraßengesetz 1972: Bauführungen an Landesstraßen (§ 25 Abs 1 bis 3)

Keine Rechtsauskunft. Siehe README.

**Zwei Fassungen.** Seit 23. Dezember 2026 (LGBl. Nr. 143/2026, § 47 Abs 11) lautet § 25 neu (`LSB40032330`): Bauverbot bis 10 m ab
dem äußeren Rand des Straßengrabens statt Zustimmungspflicht bis 12 m ab dem Fahrbahnrand. Für neue Vorhaben gilt `pruefeNeu`;
`pruefe` rechnet die Fassung bis 22. Dezember 2026 (`LSB40002340`), die nach § 47 Abs 16 für damals rechtmäßig bestehende
Anlagen weiter anzuwenden ist.

Zitate der neuen Fassung:
* **§ 25 Abs 1:** „Innerhalb einer Entfernung bis 10 m dürfen außerhalb geschlossener Ortschaften beiderseits der Landesstraßen Neu-, Zu- und Umbauten nicht vorgenommen sowie Einfriedungen nicht angelegt und überhaupt Anlagen jeder Art weder errichtet noch geändert werden.“ „Dies gilt jedoch nicht für temporär errichtete und in der üblichen Weise gestaltete Weidezäune.“
* **§ 25 Abs 2:** „Das Land (Landesstraßenverwaltung) hat auf Antrag Ausnahmen zuzustimmen, soweit dadurch Interessen des Straßenbaues sowie die Sicherheit, Leichtigkeit und Flüssigkeit des Verkehrs oder die künftige Verkehrsentwicklung nicht beeinträchtigt werden.“ „Eine solche Zustimmung ist auch bei Bauführungen über oder unter Landesstraßen erforderlich.“ „Bei Neu- und Zubauten von Gebäuden darf der Abstand von 5 m nicht unterschritten werden.“
* **§ 25 Abs 3:** „In geschlossenen Ortschaften ist die festgesetzte Baulinie oder Baufluchtlinie einzuhalten.“ „Mangels einer solchen findet Abs 1 und Abs 2 Anwendung.“

Das Gesetz findet auf Bundesstraßen keine Anwendung (§ 1 Abs 1); das Modell sagt für sie nichts.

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

Abgefragt am 23. 12. 2026 (VwGH und LVwG; die LVwG-Normsuche nach ‚LStG Slbg 1972 §25‘ ergibt keine Treffer). Die Suche ‚Salzburger Landesstraßengesetz‘ ergibt 88 Treffer, davon nur die erste Seite gelesen. Von
den zwei Rechtssätzen der Liste betrifft Ra 2017/06/0156 den § 40 LStG 1972 (Rechtssatz-Kopf) und Ra 2015/06/0091 die VwGG § 30. Keine Stelle zu
§ 25 Abs 2 gefunden; in den gespeicherten Texten keine Stelle zu § 25 Abs 2 (Suche im Text nach ‚Fahrbahnrad‘, ‚Fahrbahnrand‘, ‚Landesstraße‘,
‚Bauabstand‘). Die Suche nach den Normen ‚LStG Slbg 1972 §25‘ und
‚§42‘ ergibt keine Treffer. Ergebnis: keine Rechtsprechung zu § 25 in diesen Abfragen; die Befunde stützen sich auf den Wortlaut.

Die Paragraphen-Seite zu § 25 hat die Dokumentnummer `LSB40002340`, gültig ab 12. 12. 1972, zuletzt aktualisiert 14. 7. 2023; ihr Wortlaut Abs 1 bis 3
stimmt mit dem Gesamttext überein. § 1 hat `LSB40002888` (gültig ab 1. 10. 2001). § 26 ist hier nicht Gegenstand.

## Befunde

* **Zwölf Meter ab dem Fahrbahnrand, außerhalb geschlossener Ortschaften (`sbg_zone_12m`):** An einer Landesstraße außerhalb geschlossener
  Ortschaften braucht eine Bauführung innerhalb von 12 m (außer üblichen Weidezäunen) die Zustimmung der Landesstraßenverwaltung; 12,00 m (1200 cm) gehört noch dazu,
  12,01 m nicht. „innerhalb einer Entfernung von 12 m“ wird als Abstand ≤ 12 m gelesen (Lesart). Der Abstand ist Eingabe.
* **In der geschlossenen Ortschaft gilt zuerst die Baulinie (`sbg_baulinie`):** Nach § 25 Abs 1 ist eine festgesetzte Baulinie oder
  Baufluchtlinie einzuhalten, ohne Abstandsgrenze. Ob es eine solche gibt, ist eine Tatsache des Aufrufers; das Modell rechnet ihren Inhalt
  nicht aus (`baulinieEinhalten`).
* **Ohne Baulinie in der Ortschaft gilt nur der erste Satz des Abs 2 (`sbg_ortschaft_satz1`):** Abs 1 verweist nur auf „Abs. 2 erster Satz“.
  Die Zone von 12 m und die Zustimmungspflicht gelten also auch dort; Weidezaun-Ausnahme (Satz 2) und Versagung (Satz 3) gelten dort nach dem
  Wortlaut nicht. Das ist eine Lesart der Verweisung, die das Modell so umsetzt. Gegenlesart: Der Verweis auf den ersten Satz nimmt die Ausnahme für
  Weidezäune mit, weil der Zaun im Ort sonst strenger behandelt wäre als außerhalb.
* **Die Ortsumfahrung holt die volle Regel zurück (`sbg_ortsumfahrung`):** Ist die Landesstraße durch Verordnung als Ortsumfahrung erklärt,
  gilt Abs 2 ganz (also mit Weidezaun-Ausnahme und Versagung) auch in geschlossenen Ortschaften (§ 25 Abs 3). Die Verordnung ist Tatsache.
* **Baulinie und Ortsumfahrung zugleich (`sbg_umfahrung_weidezaun`):** Besteht an einer Ortsumfahrung innerhalb der 12 m auch eine
  Baulinie, gibt es zwei Lesarten: Abs 3 lässt Abs 2 ohne Vorbehalt gelten („gilt dann auch“), dann braucht es neben der Baulinie die Zustimmung;
  oder die Baulinie verdrängt im Ort die Abstandsregel wie nach Abs 1 Satz 2 („Mangels einer solchen“), dann nicht. Keine Entscheidung dazu
  gefunden; das Modell antwortet `offen`. Für einen üblichen Weidezaun sind beide Lesarten gleich: Er braucht nach Satz 2 keine Zustimmung, die
  Baulinie bleibt (`baulinieEinhalten`).
* **Die Zustimmungspflicht gilt nicht für übliche Weidezäune (`sbg_weidezaun`):** „in der üblichen Weise gestaltete Weidezäune“ ist eine
  Wertung der Gestaltung. Die Eingabe `weidezaun` gibt sie an; ist sie offen, bleibt das Ergebnis offen, wo Satz 2 gilt.
* **Das Land darf insbesondere dann nicht zustimmen, wenn das Vorhaben widerspricht (`sbg_versagung`):** „insbesondere“ nennt einen
  Versagungsgrund neben der Grundregel, nicht den einzigen. Steht der Widerspruch fest, ist die Zustimmung nicht zu erteilen
  (`nichtErteilbar`). Steht fest, dass kein Widerspruch besteht, bleibt es bei der Zustimmungsbedürftigkeit (`zustimmungNoetig`); das sagt nicht, dass die
  Zustimmung erteilt wird. Ist er offen, bleibt das Ergebnis offen.
* **Ob es eine Zustimmung braucht, hängt nicht am Widerspruch (`sbg_zustimmung_steht_fest`):** Offen ist dann nur, ob die Zustimmung erteilt
  werden darf. Die Sicht `zustimmungErforderlichW` beantwortet die Vorfrage aus der Lage allein: Für eine Garage in 8 m Abstand außerhalb des
  Ortes steht fest, dass sie die Zustimmung braucht, auch wenn der Widerspruch offen ist.

## Nicht modelliert

* **§ 25 Abs 1 Satz 3 (Änderung der Baulinie auf Antrag der Landesstraßenverwaltung):** nicht modelliert.
* **Der Inhalt der Baulinie oder Baufluchtlinie:** Der Abstand, den sie festsetzt, ist nicht Gegenstand; das Ergebnis `baulinieEinhalten`
  sagt nur, dass sie maßgeblich ist.
* **Andere Straßen (§ 42 Abs 1):** Eine Bestimmung des Gesetzes erstreckt §§ 25 und 26 auf andere Straßen als Landesstraßen, wenn dort genannte
  Voraussetzungen vorliegen (§ 42 Abs 2: Feststellung durch Verordnung; nicht modelliert). Das Modell prüft Landesstraßen und, wenn der Aufrufer es angibt, nach § 42 gleichgestellte Straßen (Eingabe `gilt25`); für andere Straßen sagt es nichts.
* **§ 26 (Einmündungen und Zufahrten):** Einmündungen von Straßen und Zufahrten jeder Art in Landesstraßen brauchen eine eigene Zustimmung
  der Landesstraßenverwaltung, unabhängig vom Abstand. `nichtErfasst` nach § 25 sagt darüber nichts.
* **§ 2 Abs 1 (Bestandteile der Straße, etwa Straßengräben):** nicht modelliert; gemessen wird nach § 25 Abs 2 ab dem Fahrbahnrand.
* **Die Frist und die Entscheidung des Landes:** Ob die Landesstraßenverwaltung zustimmt, rechnet das Modell nicht; der Verfahrensgang
  (§ 8 AVG 1950) ist nicht modelliert.
* **Übergangsbestimmungen (§ 47 Abs 1 bis 10):** gelesen; keine nennt § 25. § 25 gilt laut Paragraphen-Seite in dieser Fassung seit 12. 12. 1972.
  § 1 Abs 3 (die geschlossene Ortschaft) steht in der Fassung LGBl Nr 92/2001, in Kraft seit 1. 10. 2001 (§ 47 Abs 2); für Zeitpunkte vor dem
  1. 10. 2001 sagt das Modell nichts.
* **Bestehende Zustimmungen:** Ob für ein Vorhaben schon eine Zustimmung vorliegt, ist keine Eingabe.
* **Bauordnung und Raumplanung des Landes:** nicht berührt.
-/

-- Modultabelle: § 25 Sbg. LStG 1972 (neu seit 23. 12. 2026: 10 m ab Straßengraben; davor 12 m) | `sbg_neu_grenzen`, `sbg_jenseits_12m`, `sbg_zustimmung_steht_fest`

namespace AustrianLawLean.SbgStrG.Bauabstand

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.Grundlagen.WertungSchnittstelle

/-- Zone in Zentimetern: 12 m ab dem Fahrbahnrand (§ 25 Abs 2 erster Satz). -/
def zonenTiefe : Nat := 1200

/-- Lage einer Bauführung. Alle Angaben sind Tatsachen, die der Aufrufer nennt; es gibt keinen Standardwert. -/
structure Lage where
  /-- Gilt § 25 für die Straße: Landesstraße oder durch Verordnung nach § 42 Abs 2 bestimmte andere Straße (dort entscheidet deren
      Straßenverwaltung)? -/
  gilt25 : Bool
  /-- Abstand in cm ab dem Fahrbahnrand. -/
  abstandCm : Nat
  /-- Liegt die Stelle innerhalb einer geschlossenen Ortschaft (§ 1 Abs 3)? -/
  innerhalbOrtschaft : Bool
  /-- Ist die Landesstraße durch Verordnung als Ortsumfahrung erklärt (§ 25 Abs 3)? -/
  ortsumfahrung : Bool
  /-- Wertung: Ist es ein in der üblichen Weise gestalteter Weidezaun (§ 25 Abs 2 Satz 2)? -/
  weidezaun : Wertung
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
  if !l.gilt25 then .nichtErfasst
  else if l.innerhalbOrtschaft && l.baulinie && l.ortsumfahrung && decide (l.abstandCm ≤ zonenTiefe) then
    match l.weidezaun with
    | ja => .baulinieEinhalten
    | _ => .offen
  else if l.innerhalbOrtschaft && l.baulinie then .baulinieEinhalten
  else if decide (zonenTiefe < l.abstandCm) then .nichtErfasst
  else if l.innerhalbOrtschaft && !l.ortsumfahrung then .zustimmungNoetig
  else match l.weidezaun with
    | ja => .weidezaunAusgenommen
    | offen => .offen
    | nein => match widerspruch with
      | ja => .nichtErteilbar
      | nein => .zustimmungNoetig
      | offen => .offen

/-- Flacher Ergebnistyp: nur `offen` ist offen (`Grundlagen.WertungSchnittstelle`). -/
instance : Verfeinerbar Ergebnis := Verfeinerbar.flach Ergebnis.offen

/-- Praktische Sicht: Braucht die Bauführung nach § 25 die Zustimmung der Landesstraßenverwaltung (§ 25 Abs 2 Satz 1, auch über Abs 1
    Satz 2 und Abs 3)? Der Widerspruch (Satz 3) spielt dafür keine Rolle. `nein` sagt nur, dass § 25 keine Zustimmung verlangt. Dieselben
    Lesarten wie `pruefe`: im Ort ohne Baulinie und ohne Ortsumfahrung ohne Weidezaun-Ausnahme, bei Baulinie und Ortsumfahrung in der Zone `offen`,
    außer für einen üblichen Weidezaun (`nein`, in beiden Lesarten). -/
def zustimmungErforderlichW (l : Lage) : Wertung :=
  if !l.gilt25 then nein
  else if l.innerhalbOrtschaft && l.baulinie then
    if l.ortsumfahrung && decide (l.abstandCm ≤ zonenTiefe) then
      match l.weidezaun with
      | ja => nein
      | _ => offen
    else nein
  else if decide (zonenTiefe < l.abstandCm) then nein
  else if l.innerhalbOrtschaft && !l.ortsumfahrung then ja
  else match l.weidezaun with
    | ja => nein
    | offen => offen
    | nein => ja

/-! ## Sätze -/

/-- Außerhalb der geschlossenen Ortschaft und ohne Weidezaun ist jenseits von 12 m nichts erfasst, bei jedem Abstand darüber. -/
theorem sbg_jenseits_12m (a : Nat) (ha : 1200 < a) (w : Wertung) :
    pruefe ⟨true, a, false, false, nein, false⟩ w = .nichtErfasst := by
  simp [pruefe, zonenTiefe, ha]

example : pruefe ⟨true, 2500, false, false, nein, false⟩ offen = .nichtErfasst := sbg_jenseits_12m 2500 (by decide) offen

/-- Die Zone endet bei 12 m: 1200 cm ist noch erfasst, 1201 cm nicht. Beispiel: Garage an einer Landesstraße außerhalb des Ortes. -/
theorem sbg_zone_12m :
    pruefe ⟨true, 1200, false, false, nein, false⟩ nein = .zustimmungNoetig ∧
      pruefe ⟨true, 1201, false, false, nein, false⟩ nein = .nichtErfasst := by
  decide

/-- Im Ort ohne Baulinie gilt nur der erste Satz des Abs 2: Zone ja, Versagung und Weidezaun nein. Beispiel: Schuppen in 5 m Abstand im Ort. -/
theorem sbg_ortschaft_satz1 :
    pruefe ⟨true, 500, true, false, nein, false⟩ ja = .zustimmungNoetig ∧
      pruefe ⟨true, 500, true, false, ja, false⟩ nein = .zustimmungNoetig ∧
      pruefe ⟨true, 1500, true, false, nein, false⟩ nein = .nichtErfasst := by
  decide

/-- Eine festgesetzte Baulinie ist im Ort maßgeblich, ohne Abstandsgrenze. Beispiel: Haus an der Baulinie in 50 cm Abstand. -/
theorem sbg_baulinie :
    pruefe ⟨true, 50, true, false, nein, true⟩ nein = .baulinieEinhalten ∧
      pruefe ⟨true, 5000, true, false, nein, true⟩ nein = .baulinieEinhalten ∧
      pruefe ⟨true, 500, true, true, nein, true⟩ nein = .offen ∧
      pruefe ⟨true, 1201, true, true, nein, true⟩ nein = .baulinieEinhalten := by
  decide

/-- Eine Ortsumfahrung holt die volle Regel des Abs 2 zurück: Weidezaun-Ausnahme gilt wieder. Beispiel: Weidezaun in 5 m im Ort, Ortsumfahrung. -/
theorem sbg_ortsumfahrung :
    pruefe ⟨true, 500, true, true, ja, false⟩ nein = .weidezaunAusgenommen ∧
      pruefe ⟨true, 500, true, true, nein, false⟩ nein = .zustimmungNoetig := by
  decide

/-- Ist offen, ob es ein üblicher Weidezaun ist, bleibt das Ergebnis in der Zone offen. -/
example : pruefe ⟨true, 300, false, false, offen, false⟩ nein = .offen := by decide

/-- Übliche Weidezäune sind außerhalb der Ortschaft ausgenommen, auch innerhalb der Zone. Beispiel: Weidezaun in 3 m Abstand. -/
theorem sbg_weidezaun :
    pruefe ⟨true, 300, false, false, ja, false⟩ ja = .weidezaunAusgenommen := by
  decide

/-- Ein festgestellter Widerspruch verbietet die Zustimmung, ein offener lässt das Ergebnis offen. Beispiel: Garage in 8 m Abstand. -/
theorem sbg_versagung :
    pruefe ⟨true, 800, false, false, nein, false⟩ ja = .nichtErteilbar ∧
      pruefe ⟨true, 800, false, false, nein, false⟩ nein = .zustimmungNoetig ∧
      pruefe ⟨true, 800, false, false, nein, false⟩ offen = .offen := by
  decide

/-- Lautet das Ergebnis `zustimmungNoetig` oder `nichtErteilbar`, steht fest, dass die Zustimmung erforderlich ist, bei jeder Lage. -/
theorem sbg_zustimmung_steht_fest (l : Lage) (w : Wertung)
    (h : pruefe l w = .zustimmungNoetig ∨ pruefe l w = .nichtErteilbar) : zustimmungErforderlichW l = ja := by
  obtain ⟨g, a, i, o, z, b⟩ := l
  by_cases hb : zonenTiefe < a
  · have ha : ¬ a ≤ zonenTiefe := by omega
    cases g <;> cases i <;> cases o <;> cases z <;> cases b <;> cases w <;>
      simp [pruefe, ha, hb] at h ⊢
  · have ha : a ≤ zonenTiefe := by omega
    cases g <;> cases i <;> cases o <;> cases z <;> cases b <;> cases w <;>
      simp [pruefe, zustimmungErforderlichW, ha, hb] at h ⊢

example : zustimmungErforderlichW ⟨true, 800, false, false, nein, false⟩ = ja :=
  sbg_zustimmung_steht_fest _ nein (by decide)

/-- Die Zustimmung ist erforderlich, auch wenn das Ergebnis wegen des offenen Widerspruchs offen ist (Garage in 8 m Abstand). Ein üblicher
    Weidezaun braucht sie außerhalb des Ortes nicht, im Ort ohne Baulinie nach der Lesart schon; jenseits von 12 m und bei einer Baulinie
    verlangt § 25 sie nicht; offen bleibt sie bei offener Gestaltung des Zauns und bei Baulinie mit Ortsumfahrung. -/
theorem sbg_zustimmung_erforderlich :
    pruefe ⟨true, 800, false, false, nein, false⟩ offen = .offen ∧
      zustimmungErforderlichW ⟨true, 800, false, false, nein, false⟩ = ja ∧
      zustimmungErforderlichW ⟨true, 1200, false, false, nein, false⟩ = ja ∧
      zustimmungErforderlichW ⟨true, 1201, false, false, nein, false⟩ = nein ∧
      zustimmungErforderlichW ⟨true, 800, false, false, ja, false⟩ = nein ∧
      zustimmungErforderlichW ⟨true, 800, true, false, ja, false⟩ = ja ∧
      zustimmungErforderlichW ⟨true, 800, true, true, ja, false⟩ = nein ∧
      zustimmungErforderlichW ⟨true, 800, false, false, offen, false⟩ = offen ∧
      zustimmungErforderlichW ⟨true, 800, true, false, nein, true⟩ = nein ∧
      zustimmungErforderlichW ⟨true, 1200, true, true, nein, true⟩ = offen ∧
      zustimmungErforderlichW ⟨true, 1201, true, true, nein, true⟩ = nein ∧
      zustimmungErforderlichW ⟨false, 800, false, false, nein, false⟩ = nein := by
  decide

/-- Baulinie und Ortsumfahrung in der Zone: Ein üblicher Weidezaun braucht keine Zustimmung (Baulinie bleibt), bei anderen Vorhaben
    oder offener Gestaltung bleibt es offen. -/
theorem sbg_umfahrung_weidezaun :
    pruefe ⟨true, 500, true, true, ja, true⟩ ja = .baulinieEinhalten ∧
      zustimmungErforderlichW ⟨true, 500, true, true, ja, true⟩ = nein ∧
      pruefe ⟨true, 500, true, true, nein, true⟩ ja = .offen ∧
      zustimmungErforderlichW ⟨true, 500, true, true, nein, true⟩ = offen ∧
      pruefe ⟨true, 500, true, true, offen, true⟩ nein = .offen ∧
      zustimmungErforderlichW ⟨true, 500, true, true, offen, true⟩ = offen ∧
      pruefe ⟨true, 1200, true, true, ja, true⟩ nein = .baulinieEinhalten := by
  decide

/-- **Satz (monoton in Weidezaun und Widerspruch):** Entscheidet man offene Wertungen, bleibt ein entschiedenes Ergebnis. -/
theorem sbg_pruefe_monoton (g i o b : Bool) (a : Nat) :
    Monoton (fun t : Wertung × Wertung => pruefe ⟨g, a, i, o, t.1, b⟩ t.2) := by
  intro p q h
  obtain ⟨z, w⟩ := p
  obtain ⟨z', w'⟩ := q
  obtain ⟨h1, h2⟩ := h
  show pruefe ⟨g, a, i, o, z, b⟩ w = Ergebnis.offen ∨ pruefe ⟨g, a, i, o, z, b⟩ w = pruefe ⟨g, a, i, o, z', b⟩ w'
  have h1' : z = offen ∨ z = z' := h1
  have h2' : w = offen ∨ w = w' := h2
  have ha : a ≤ zonenTiefe ∨ zonenTiefe < a := by omega
  rcases ha with ha | ha
  · have hb : ¬ zonenTiefe < a := by omega
    cases g <;> cases i <;> cases o <;> cases b <;> cases z <;> cases z' <;> cases w <;> cases w' <;>
      simp [pruefe, ha, hb] at h1' h2' ⊢
  · have hb : ¬ a ≤ zonenTiefe := by omega
    cases g <;> cases i <;> cases o <;> cases b <;> cases z <;> cases z' <;> cases w <;> cases w' <;>
      simp [pruefe, ha, hb] at h1' h2' ⊢

/-- Gilt § 25 für die Straße nicht (weder Landesstraße noch nach § 42 gleichgestellt), sagt das Modell nichts (`nichtErfasst`). -/
theorem sbg_strasse_ohne_25 :
    pruefe ⟨false, 300, false, false, nein, false⟩ nein = .nichtErfasst := by
  decide

/-! ## Fassung seit 23. Dezember 2026 (LGBl. Nr. 143/2026) -/

/-- Lage eines neuen Vorhabens. Der Abstand zählt ab dem äußeren Rand des Straßengrabens, Böschungsfuß, Einschnittskante oder
    Bankett (§ 25 Abs 4). -/
structure LageNeu where
  /-- Gilt § 25 für die Straße? -/
  gilt25 : Bool
  abstandCm : Nat
  innerhalbOrtschaft : Bool
  baulinie : Bool
  /-- Wertung: temporär errichteter und in der üblichen Weise gestalteter Weidezaun (§ 25 Abs 1 Satz 2)? -/
  weidezaunTemporaer : Wertung
  /-- Führt das Vorhaben über oder unter die Landesstraße (§ 25 Abs 2 Satz 3)? -/
  ueberOderUnter : Bool
  /-- Neu- oder Zubau eines Gebäudes (§ 25 Abs 2 Satz 4)? -/
  neuOderZubauGebaeude : Bool

/-- `ausnahmeZuErteilen`: Verbot, aber das Land hat auf Antrag zuzustimmen. `keinAnspruch`: die Interessen sind beeinträchtigt.
    `gebaeudeUnter5m`: der Mindestabstand für Gebäude ist unterschritten, keine Ausnahme. -/
inductive ErgebnisNeu where
  | nichtErfasst
  | baulinieEinhalten
  | weidezaunAusgenommen
  | ausnahmeZuErteilen
  | keinAnspruch
  | gebaeudeUnter5m
  | offen
  deriving DecidableEq, Repr

/-- § 25 Abs 1 bis 3 in der neuen Fassung. `beeinträchtigt`: Werden Straßenbau, Sicherheit, Leichtigkeit, Flüssigkeit oder künftige
    Verkehrsentwicklung beeinträchtigt? Über oder unter der Straße ist die Zustimmung unabhängig vom Abstand nötig (Lesart: auch
    Gebäude dort sind an die 5 m gebunden, wenn sie näher liegen). -/
def pruefeNeu (l : LageNeu) (beeintraechtigt : Wertung) : ErgebnisNeu :=
  if !l.gilt25 then .nichtErfasst
  else if l.innerhalbOrtschaft && l.baulinie then .baulinieEinhalten
  else if decide (1000 < l.abstandCm) && !l.ueberOderUnter then .nichtErfasst
  else match l.weidezaunTemporaer with
    | ja => .weidezaunAusgenommen
    | offen => .offen
    | nein =>
      if l.neuOderZubauGebaeude && decide (l.abstandCm < 500) then .gebaeudeUnter5m
      else match beeintraechtigt with
        | ja => .keinAnspruch
        | nein => .ausnahmeZuErteilen
        | offen => .offen

/-- § 25 Abs 2 Satz 5: sechs Wochen ohne Zustimmung, dann entscheidet auf Antrag die Straßenrechtsbehörde. -/
def zustimmungsFristWochen : Nat := 6

/-- Grenzen der neuen Zone: 10,00 m gehört dazu, 10,01 m nicht; ein Gebäude mit 5,00 m ist genehmigungsfähig, mit 4,99 m nicht. -/
theorem sbg_neu_grenzen :
    pruefeNeu ⟨true, 1000, false, false, nein, false, false⟩ nein = .ausnahmeZuErteilen ∧
      pruefeNeu ⟨true, 1001, false, false, nein, false, false⟩ nein = .nichtErfasst ∧
      pruefeNeu ⟨true, 500, false, false, nein, false, true⟩ nein = .ausnahmeZuErteilen ∧
      pruefeNeu ⟨true, 499, false, false, nein, false, true⟩ nein = .gebaeudeUnter5m ∧
      pruefeNeu ⟨true, 499, false, false, nein, false, false⟩ ja = .keinAnspruch ∧
      pruefeNeu ⟨true, 499, false, false, nein, false, false⟩ offen = .offen ∧
      pruefeNeu ⟨true, 2000, false, false, nein, true, false⟩ nein = .ausnahmeZuErteilen ∧
      pruefeNeu ⟨true, 300, false, false, ja, false, false⟩ ja = .weidezaunAusgenommen ∧
      pruefeNeu ⟨true, 300, false, false, offen, false, false⟩ nein = .offen ∧
      pruefeNeu ⟨true, 300, true, true, nein, false, true⟩ ja = .baulinieEinhalten ∧
      pruefeNeu ⟨true, 300, true, false, nein, false, true⟩ nein = .gebaeudeUnter5m ∧
      pruefeNeu ⟨false, 300, false, false, nein, false, true⟩ nein = .nichtErfasst ∧
      zustimmungsFristWochen = 6 := by
  decide

end AustrianLawLean.SbgStrG.Bauabstand
