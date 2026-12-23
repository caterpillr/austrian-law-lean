import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.WertungSchnittstelle

/-!
# Burgenländisches Straßengesetz 2005: Bauten an Landesstraßen (§ 32 Abs 1 bis 3)

Keine Rechtsauskunft. Siehe README.

Das Gesetz regelt die öffentlichen Straßen mit Ausnahme der Bundesstraßen (§ 1 Abs 1); das Modell sagt für Bundesstraßen nichts.

Fassung: RIS, Landesrecht Burgenland, ‚Gesamte Rechtsvorschrift für Burgenländisches Straßengesetz 2005, Fassung vom 23.12.2026‘
(Abruf des Gesamttextes). Gesetzesnummer 20000352, Stammfassung „StF: LGBl. Nr. 79/2005“, Änderungen LGBl. Nr. 11/2007, 20/2007,
79/2013, 80/2018 und 34/2025 (letzte Änderung, § 43 Abs 5). Dokumentnummer von § 32: `LBG40005869` (Paragraphen-Seite: ‚§ 32 gültig ab 01.10.2005‘, zuletzt
aktualisiert am 7. 12. 2011, keine Außerkrafttretens-Angabe). Die Fassung ist die des Gesamttextes. § 32 gilt in dieser Fassung seit 1. 10. 2005; für frühere Zeitpunkte sagt das
Modell nichts. Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), Landesrecht Burgenland.

Zitate:
* **§ 32 Abs 1:** „In einer Entfernung bis 15 m beiderseits der Landesstraßen außerhalb von Ortsgebieten dürfen neue Anlagen jeder Art nicht errichtet werden. Dies gilt auch für Zu- und Umbauten, wenn dadurch der Abstand der Anlage zur Landesstraße verringert wird. Die Landesstraßenverwaltung hat Ausnahmen vom Bauverbot zuzustimmen, soweit dadurch nicht a. der Bauzustand der Straße, b. der Lichtraum, der Verkehrszeichenraum und der von unterirdischen Einbauten freizuhaltender Raum, c. vorhandene Planungen für Straßenausbaumaßnahmen d. erforderliche zukünftige Maßnahmen auf Grund der prognostizierbaren Verkehrszunahme oder e. die Verkehrssicherheit beeinträchtigt wird. Wird die Zustimmung nicht binnen sechs Wochen ab Einlangen des Ansuchens erteilt, entscheidet die Behörde auf Antrag über die Ausnahmebewilligung. Die einschlägigen straßenpolizeilichen Vorschriften bleiben unberührt.“
* **§ 32 Abs 2:** „Erwächst einer Grundeigentümerin oder einem Grundeigentümer durch die Verweigerung der Ausnahmebewilligung gemäß Abs. 1 ein Nachteil, so kann hieraus ein Entschädigungsanspruch nicht abgeleitet werden.“
* **§ 32 Abs 3:** „Die Breite der in Abs. 1 genannten Zonen ist vom äußeren Rand des Straßengrabens, bei Straßen in Dammlage vom Böschungsfuß, bei Straßen in Einschnittslage von der oberen Einschnittsböschungskante, in Ermangelung von Gräben und Böschungen von der äußeren Begrenzungslinie der Straßenbankette zu messen. Die inneren Grenzen des Bauverbotsbereiches werden durch die Landesstraßengrundgrenzen gebildet.“

## Rechtsprechung

Abgefragt am 23. 12. 2026 (VwGH und LVwG). Die VwGH-Suche ‚Burgenländisches Straßengesetz‘ ergibt einen Rechtssatz (Ra 2024/06/0177) und in den
Entscheidungstexten drei Treffer: Ra 2026/06/0138 und Ra 2024/06/0177 betreffen die Entschädigung nach § 12 Abs 3 (Längskanäle), nicht § 32;
Ra 2023/10/0383 betrifft eine naturschutzrechtliche Bewilligung (NatSchG Bgld 1990 § 6 Abs 5) und hat mit diesem Straßengesetz nichts zu tun.
Die Suche nach der Norm ‚LStG Bgld 2005 §32‘ beim LVwG ergibt keine Treffer. Keine Stelle zu § 32 oder § 34 gefunden; Ergebnis: keine Rechtsprechung zu § 32 in dieser Abfrage; die Befunde stützen sich auf den Wortlaut.

## Befunde

* **Fünfzehn Meter, außerhalb des Ortsgebiets, Grenze gehört dazu (`bgld_zone_15m`):** Neue Anlagen dürfen in höchstens 15 m Abstand (1500 cm)
  nicht errichtet werden, bei 15,01 m nicht mehr. „In einer Entfernung bis 15 m“ wird als Abstand ≤ 15 m gelesen (Lesart).
* **Zu- und Umbauten nur, wenn sie den Abstand verringern (`bgld_zu_umbau`):** Ein Zu- oder Umbau fällt unter das Verbot nur, wenn er den Abstand
  zur Landesstraße verringert. Ein Umbau ohne Annäherung bleibt außerhalb des Verbots (`nichtErfasst`).
* **Der Ortsgebietsbegriff ist Eingabe (`bgld_ausserhalb_ortsgebiet`):** § 32 Abs 1 spricht von „Ortsgebieten“, ohne sie zu definieren. § 12 verweist
  für die Straßenbaulast in Ortsgebieten auf § 2 der Straßenverkehrsordnung 1960. Ob § 32 denselben Begriff meint, ist eine Lesart; das Modell
  nimmt die Eigenschaft ‚außerhalb des Ortsgebiets‘ als Tatsache des Aufrufers.
* **Die Ausnahme hängt an fünf Gesichtspunkten (`bgld_pflicht_ja_gdw`, `bgld_pflicht_nein_gdw`):** Die Landesstraßenverwaltung muss zustimmen, soweit keiner der fünf
  Gesichtspunkte des Abs 1 Litera a bis e beeinträchtigt wird. Ist einer festgestellt beeinträchtigt, entfällt die Pflicht (`bauverbot`). Sind
  alle festgestellt nicht beeinträchtigt, besteht sie (`zustimmungZuErteilen`). Sonst bleibt es offen. Ein einzelner beeinträchtigter
  Gesichtspunkt genügt, die übrigen können offen sein.
* **Messpunkt (Abs 3):** Die Zone wird nach Abs 3 vom Messpunkt gemessen (Graben, Böschungsfuß, Einschnittkante oder Bankett), die inneren Grenzen
  bildet die Landesstraßengrundgrenze. Die Messung ist Eingabe.

## Nicht modelliert

* **§ 32 Abs 1 Satz 4 (sechs Wochen, Ausnahmebewilligung durch die Behörde):** Die Frist und die Entscheidung der Behörde rechnet das Modell
  nicht; die Behörde kann nach dem Gesetz eine Ausnahme bewilligen, auch wenn die Zustimmung entfällt. Das Ergebnis `bauverbot` heißt daher nur,
  dass die Zustimmung nicht zu erteilen ist, nicht dass die Anlage unzulässig ist.
* **§ 32 Abs 2 (Entschädigung):** Ein Anspruch auf Entschädigung wird verneint; das Modell rechnet keine Entschädigung.
* **§ 32 Abs 4 (Beseitigung auf Antrag):** Rechtsfolge bei vorschriftswidrigem Zustand, nicht modelliert.
* **§ 33 (benachbarte Waldungen, 4 m) und § 34 (Nachbarn, Wasser, Schneeräumgut, Pflügen in 4 m):** Eigene Pflichten neben dem Bauverbot, nicht
  modelliert.
* **§ 42 Abs 1 (alte Akte und Zustimmungen):** Behördliche Akte und Zustimmungen der Straßenverwaltung nach den früheren Vorschriften (§ 43 Abs 2,
  Bundesstraßengesetz 1971 und Vorgänger) bleiben unberührt; anhängige Verfahren sind nach diesem Gesetz weiterzuführen. Das Modell kennt keine
  bestehende Zustimmung: Für eine danach schon erlaubte Anlage gilt sein Ergebnis nicht.
* **§ 43 Abs 5 (Inkrafttreten der Novelle 34/2025):** betrifft § 32 nicht (§ 32 gilt seit 1. 10. 2005 unverändert, laut Paragraphen-Seite).
* **Bauordnung und Raumplanung des Landes:** nicht berührt.
-/

-- Modultabelle: § 32 Abs 1 bis 3 Bgld. StraßenG 2005 | `bgld_pflicht_ja_gdw`, `bgld_pflicht_nein_gdw`, `bgld_zone_15m`

namespace AustrianLawLean.BgldStrG.Bauabstand

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.Grundlagen.WertungSchnittstelle

/-- Zone in Zentimetern nach § 32 Abs 1 („in einer Entfernung bis 15 m“). -/
def zonenTiefe : Nat := 1500

/-- Lage einer Anlage. Alle Angaben sind Tatsachen, die der Aufrufer nennt; der Abstand ist in ganzen Zentimetern nach § 32 Abs 3 gemessen. -/
structure Lage where
  /-- Ist die Straße eine Landesstraße? -/
  landesstrasse : Bool
  /-- Liegt die Anlage außerhalb des Ortsgebiets (Eingabe, siehe Befunde)? -/
  ausserhalbOrtsgebiet : Bool
  /-- Abstand in cm zur Landesstraße (§ 32 Abs 3). -/
  abstandCm : Nat
  /-- Ist die Anlage neu (nicht Zu- oder Umbau)? -/
  neu : Bool
  /-- Verringert ein Zu- oder Umbau den Abstand zur Landesstraße? -/
  verringert : Bool

/-- Das Verbot des § 32 Abs 1 erfasst die Stelle: Landesstraße, außerhalb des Ortsgebiets, innerhalb 15 m und eine neue Anlage oder
    ein Zu- oder Umbau, der den Abstand verringert. -/
def vomVerbotErfasst (l : Lage) : Bool :=
  l.landesstrasse && l.ausserhalbOrtsgebiet && decide (l.abstandCm ≤ zonenTiefe) && (l.neu || l.verringert)

/-- Die fünf Gesichtspunkte des § 32 Abs 1 Litera a bis e (je `ja` = beeinträchtigt). -/
structure Gesichtspunkte where
  /-- Litera a: Bauzustand der Straße. -/
  bauzustand : Wertung
  /-- Litera b: Lichtraum, Verkehrszeichenraum, unterirdische Einbauten. -/
  lichtraum : Wertung
  /-- Litera c: vorhandene Planungen für Straßenausbaumaßnahmen. -/
  planungen : Wertung
  /-- Litera d: erforderliche künftige Maßnahmen wegen der prognostizierbaren Verkehrszunahme. -/
  verkehr : Wertung
  /-- Litera e: die Verkehrssicherheit. -/
  verkehrssicherheit : Wertung

/-- Die Zustimmungspflicht: Die Landesstraßenverwaltung muss zustimmen, soweit keiner der fünf Gesichtspunkte beeinträchtigt wird. -/
def ausnahmePflicht (g : Gesichtspunkte) : Wertung :=
  nicht (oder g.bauzustand (oder g.lichtraum (oder g.planungen (oder g.verkehr g.verkehrssicherheit))))

/-- Ergebnis nach § 32 Abs 1. `nichtErfasst`: das Verbot erfasst die Anlage nicht (keine Aussage, ob sie zulässig ist). `zustimmungZuErteilen`:
    Die Zustimmung zur Ausnahme ist zu erteilen. `bauverbot`: Ein Gesichtspunkt ist beeinträchtigt; die Zustimmung entfällt, und
    das Verbot gilt. `offen`. -/
inductive Ergebnis where
  | nichtErfasst
  | zustimmungZuErteilen
  | bauverbot
  | offen
  deriving DecidableEq, Repr

/-- Ergebnis aus Lage und Gesichtspunkten. -/
def pruefe (l : Lage) (g : Gesichtspunkte) : Ergebnis :=
  if !vomVerbotErfasst l then .nichtErfasst
  else match ausnahmePflicht g with
    | ja => .zustimmungZuErteilen
    | nein => .bauverbot
    | offen => .offen

/-- Flacher Ergebnistyp: nur `offen` ist offen (`Grundlagen.WertungSchnittstelle`). -/
instance : Verfeinerbar Ergebnis := Verfeinerbar.flach Ergebnis.offen

/-! ## Sätze -/

/-- Die Zone endet bei 15 m: 1500 cm ist erfasst, 1501 cm nicht. Beispiel: neue Halle an einer Landesstraße außerhalb des Ortsgebiets. -/
theorem bgld_zone_15m :
    pruefe ⟨true, true, 1500, true, false⟩ ⟨nein, nein, nein, nein, nein⟩ = .zustimmungZuErteilen ∧
      pruefe ⟨true, true, 1501, true, false⟩ ⟨nein, nein, nein, nein, nein⟩ = .nichtErfasst := by
  decide

/-- Ein Umbau erfasst das Verbot nur, wenn er den Abstand verringert. Beispiel: Aufstockung ohne Annäherung bleibt außen vor. -/
theorem bgld_zu_umbau :
    pruefe ⟨true, true, 800, false, false⟩ ⟨nein, nein, nein, nein, nein⟩ = .nichtErfasst ∧
      pruefe ⟨true, true, 800, false, true⟩ ⟨nein, nein, nein, nein, nein⟩ = .zustimmungZuErteilen := by
  decide

/-- Innerhalb des Ortsgebiets erfasst das Verbot die Anlage nicht (Eingabe). Beispiel: neue Garage im Ortsgebiet in 5 m Abstand. -/
theorem bgld_ausserhalb_ortsgebiet :
    pruefe ⟨true, false, 500, true, false⟩ ⟨nein, nein, nein, nein, nein⟩ = .nichtErfasst := by
  decide

/-- Die Zustimmungspflicht steht genau dann fest, wenn alle fünf Gesichtspunkte feststehend nicht beeinträchtigt sind. -/
theorem bgld_pflicht_ja_gdw (g : Gesichtspunkte) :
    ausnahmePflicht g = ja ↔ g.bauzustand = nein ∧ g.lichtraum = nein ∧ g.planungen = nein ∧
      g.verkehr = nein ∧ g.verkehrssicherheit = nein := by
  cases g with | mk a b c d e => cases a <;> cases b <;> cases c <;> cases d <;> cases e <;> decide

/-- Die Pflicht entfällt genau dann feststehend, wenn mindestens ein Gesichtspunkt feststehend beeinträchtigt ist. -/
theorem bgld_pflicht_nein_gdw (g : Gesichtspunkte) :
    ausnahmePflicht g = nein ↔ g.bauzustand = ja ∨ g.lichtraum = ja ∨ g.planungen = ja ∨
      g.verkehr = ja ∨ g.verkehrssicherheit = ja := by
  cases g with | mk a b c d e => cases a <;> cases b <;> cases c <;> cases d <;> cases e <;> decide

/-- Beispiel zu den beiden Äquivalenzen: Die Planung für eine Straßenverbreiterung ist beeinträchtigt, die übrigen nicht. -/
theorem bgld_ausnahme_pflicht :
    ausnahmePflicht ⟨nein, nein, ja, nein, nein⟩ = nein ∧
      ausnahmePflicht ⟨nein, nein, nein, nein, nein⟩ = ja ∧
      ausnahmePflicht ⟨nein, offen, nein, offen, nein⟩ = offen := by
  decide

/-- Alle Ausgänge sind erreichbar (Nicht-Leerheit): Zustimmung, Verbot, nicht erfasst, offen. -/
theorem bgld_ergebnis_alle_ausgaenge :
    pruefe ⟨true, true, 800, true, false⟩ ⟨nein, nein, nein, nein, nein⟩ = .zustimmungZuErteilen ∧
      pruefe ⟨true, true, 800, true, false⟩ ⟨nein, ja, nein, nein, nein⟩ = .bauverbot ∧
      pruefe ⟨true, true, 800, true, false⟩ ⟨nein, offen, nein, nein, nein⟩ = .offen ∧
      pruefe ⟨false, true, 800, true, false⟩ ⟨nein, nein, nein, nein, nein⟩ = .nichtErfasst := by
  decide

/-- **Satz (monoton in den Gesichtspunkten):** Entscheidet man offene Wertungen, bleibt ein entschiedenes Ergebnis. -/
theorem bgld_pruefe_monoton (l : Lage) :
    Monoton (fun t : Wertung × Wertung × Wertung × Wertung × Wertung =>
      pruefe l ⟨t.1, t.2.1, t.2.2.1, t.2.2.2.1, t.2.2.2.2⟩) := by
  intro a b h
  have hm : Wertung.Verfeinert (ausnahmePflicht ⟨a.1, a.2.1, a.2.2.1, a.2.2.2.1, a.2.2.2.2⟩)
      (ausnahmePflicht ⟨b.1, b.2.1, b.2.2.1, b.2.2.2.1, b.2.2.2.2⟩) :=
    Wertung.nicht_mono (Wertung.oder_mono h.1 (Wertung.oder_mono h.2.1 (Wertung.oder_mono h.2.2.1
      (Wertung.oder_mono h.2.2.2.1 h.2.2.2.2))))
  show pruefe l _ = Ergebnis.offen ∨ pruefe l _ = pruefe l _
  unfold pruefe
  split
  · exact Or.inr rfl
  · rcases hm with h0 | h0
    · left; rw [h0]
    · right; rw [h0]

end AustrianLawLean.BgldStrG.Bauabstand
