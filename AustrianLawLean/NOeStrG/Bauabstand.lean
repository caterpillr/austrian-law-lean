import AustrianLawLean.Grundlagen.Wertung

/-!
# NÖ Straßengesetz 1999: Bauten an Landesstraßen (§ 13b Abs 1 bis 3)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Landesrecht Niederösterreich, geltende Fassung am 23. Dezember 2026 (Abruf des Gesamttextes). Gesetzesnummer
20000791, Stammfassung „StF: LGBl. 8500-0“, zuletzt geändert durch LGBl. Nr. 104/2025; § 13b steht in dieser Fassung und gilt so seit 1. 1. 2026 (für frühere Zeitpunkte
sagt das Modell nichts). Dokumentnummer
von § 13b: `LNO40082854`. Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), Landesrecht Niederösterreich.

Zitate:
* **§ 13b Abs 1:** „Außerhalb eines Ortsbereichs nach § 1 Abs. 1 Z 12 des NÖ Raumordnungsgesetzes 2014, LGBl. Nr. 3/2015, dürfen 1. in einer Entfernung bis zu 10 m beiderseits von bestehenden Landesstraßen und 2. über oder unter bestehenden Landesstraßen Neu-, Zu- und Umbauten sowie Anlagen jeder Art weder errichtet noch abgeändert werden.“
* **§ 13b Abs 2:** „Der Straßenerhalter hat Ausnahmen zuzustimmen, soweit dadurch“ den Bauzustand der Straßenbauwerke und des
  Straßenbildes, den Lichtraum, den Verkehrszeichenraum und den für unterirdische Einbauten freizuhaltenden Raum, vorhandene Planungen
  für Straßenausbaumaßnahmen, die künftige Verkehrsentwicklung aufgrund prognostizierbarer Verkehrszunahmen oder Maßnahmen nach § 10
  „nicht beeinträchtigt werden.“ Die Zustimmung gilt als erteilt, wenn sie nicht binnen sechs Wochen nach Einlangen des Ersuchens
  nachweislich versagt wird.
* **§ 13b Abs 3:** „Die Breite der in Abs. 1 genannten Entfernungen ist vom äußeren Rand des Straßengrabens, bei aufgedämmten Straßen vom Böschungsfuß, bei im Gelände eingeschnittenen Straßen von der oberen Einschnittsböschungskante, in Ermangelung von Gräben und Böschungen von der äußeren Begrenzungslinie der Straßenbankette zu messen.“


## Rechtsprechung

Abgefragt am 23. 12. 2026 (VwGH; Justiz, Lvwg und Vfgh nicht abgefragt). Die Suche nach den Worten ‚Landesstraßen Bauten‘ ergibt 21 Treffer,
alle Entscheidungstexte ohne Rechtssatz; keiner betrifft erkennbar § 13b oder § 14. Die Suche nach der Norm ‚LStG NÖ 1999 §13b‘ ergibt vier
Treffer, alle zur selben Entscheidung: VwGH 21. 10. 2014, 2012/03/0178 (ECLI:AT:VWGH:2014:2012030178.X00), zum Ersitzungsverbot des § 13b Abs 5
an einer Eisenbahnkreuzung: dort nicht
einschlägig, weil das NÖ Straßengesetz auf die Kreuzung nicht anzuwenden war (nicht modelliert). Von den zehn neuesten Entscheidungen (2008 bis 2025) nennen die Trefferzeilen § 12 und § 6 NÖ
StraßenG 1999 (Erschließungsstraße) und eine Enteignung in Oberösterreich; keine nennt § 13b. Ergebnis: Zu § 13b Abs 1 bis 3 wurde keine Entscheidung gefunden;
die Befunde stützen sich auf den Wortlaut.

## Befunde

* **Die Zone ist 10 m breit, und die Grenze gehört dazu (`noe_zone_grenze`):** Eine Anlage in 10,00 m Abstand fällt unter Abs 1 Z 1,
  eine in 10,01 m nicht. Das ist eine Lesart: „in einer Entfernung bis zu 10 m“ wird als Abstand ≤ 10 m gelesen (Grenzwert „bis zu“).
  Abstände rechnet das Modell in ganzen Zentimetern ab dem Messpunkt nach § 13b Abs 3 (Graben, Böschungsfuß, Einschnittkante oder Bankett); die Messung selbst ist Eingabe. Dass die Straße eine bestehende Landesstraße ist, ist Annahme, kein eigenes Merkmal. Ob eine erst geplante Straße darunter fällt (vgl. § 4 Z 3), entscheidet das
  Modell nicht.
* **Außerhalb des Ortsbereichs (`noe_ausserhalb_ortsbereich`):** Das Verbot gilt nur außerhalb eines Ortsbereichs im Sinn des § 1 Abs 1 Z 12
  NÖ ROG 2014. Ob eine Stelle dort liegt, ist eine Tatsache, die der Aufrufer angibt; das Modell prüft den Ortsbereich nicht. Der Begriff steht in § 1 Abs 1 Z 12 NÖ ROG 2014 (RIS, Dokumentnummer `LNO40086845`, gültig ab 9. 6. 2026): „ein funktional und baulich zusammenhängender Teil eines Siedlungsgebietes“. Ältere Fassungen des ROG sind nicht verglichen.
* **Über oder unter der Straße (`noe_ueber_oder_unter_unabhaengig`):** Auch für Bauten über oder unter einer Landesstraße gilt das Verbot, unabhängig
  vom Abstand. Die Zone und diese Lage werden getrennt geführt, ein Bau kann eines von beiden erfüllen.
* **Die Ausnahme hängt an fünf Wertungen (`noe_pflicht_ja_gdw`, `noe_pflicht_nein_gdw`):** Der Straßenerhalter muss zustimmen, soweit keiner der fünf Gesichtspunkte
  beeinträchtigt wird. Ist einer davon festgestellt beeinträchtigt, entfällt die Pflicht (`nein`). Sind alle festgestellt nicht beeinträchtigt,
  besteht sie (`ja`). Sonst bleibt sie offen. „Soweit“ wird als Gesichtspunkt-für-Gesichtspunkt gelesen (Lesart).

## Nicht modelliert

* **§ 13b Abs 2 Satz 2 und 3 (sechs Wochen, Fiktion, Behörde):** Ob die Zustimmung als erteilt gilt und ob die Behörde die Ausnahmebewilligung
  erteilt, wird nicht berechnet. Die Frist ist kein Teil dieses Moduls, sie folgt nicht aus den Tatsachen.
* **§ 13b Abs 1 bis 2 für Ortsbereiche:** Innerhalb des Ortsbereichs gilt § 13b nicht; was dort gilt (Bauordnung, Verordnung), bleibt außen vor.
* **§ 13b Abs 4 und 5 (Beseitigung, Ersitzungsverbot):** Die Behörde ordnet auf Antrag die Beseitigung eines vorschriftswidrigen Zustands an;
  eine Ersitzung von Rechten an Straßengrund und Straßenbauwerken ist ausgeschlossen. Beides ist nicht modelliert.
* **§ 13a und § 6 (Landesstraßenbaugebiet, Verordnung über Planungsgebiete):** Eine Verordnung oder Bewilligung nach § 12 legt eigene Flächen fest
  und ist ein anderes Regime (Einlösung nach § 13a Abs 2). Das Modell führt sie nicht.
* **§ 14 (Duldung, Verpflichtungen der Grundeigentümer):** Eigene Pflichten neben dem Bauverbot, nicht geprüft.
* **§ 26 Abs 1 (alte Bescheide):** Bescheide aus der Zeit vor diesem Gesetz bleiben bestehen; bestehende Bewilligungen sind keine Eingabe.
* **§ 27 Abs 3 (Übergangsregel zur Novelle LGBl. Nr. 104/2025):** Die Übergangsregel für anhängige Verfahren hängt an der Fassung vor der Novelle LGBl. Nr. 104/2025
  und wird hier nicht untersucht; für am 1. 1. 2026 anhängige Verfahren gilt das Ergebnis nicht.
* **Bauordnung und Raumordnung des Landes:** nicht berührt; das Modell sagt nichts über Baubewilligungen.
-/

-- Modultabelle: § 13b NÖ StraßenG 1999 (Bauten an Landesstraßen, 10 m, Ortsbereich) | `noe_pflicht_ja_gdw`, `noe_pflicht_nein_gdw`, `noe_ueber_oder_unter_jeder_abstand`

namespace AustrianLawLean.NOeStrG.Bauabstand

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-- Zonentiefe in Zentimetern nach § 13b Abs 1 Z 1: „in einer Entfernung bis zu 10 m beiderseits von bestehenden Landesstraßen“. -/
def zonenTiefe : Nat := 1000

/-- Lage einer Anlage zur Landesstraße. Alle Angaben sind Tatsachen, die der Aufrufer nennt (kein Standardwert). Der Abstand
    ist in ganzen Zentimetern vom Straßengraben nach § 13b Abs 3 gemessen. -/
structure Lage where
  /-- Abstand in cm zum Straßengraben (§ 13b Abs 3). -/
  abstandCm : Nat
  /-- Liegt die Anlage außerhalb eines Ortsbereichs nach § 1 Abs 1 Z 12 NÖ ROG 2014? -/
  ausserhalbOrtsbereich : Bool
  /-- Ist der Bau über oder unter der Landesstraße (§ 13b Abs 1 Z 2)? -/
  ueberOderUnter : Bool

/-- Die Anlage fällt unter das Verbot des § 13b Abs 1: außerhalb des Ortsbereichs und entweder in der Zone (Abstand ≤ 10 m, Grenze
    gehört dazu) oder über oder unter der Straße (Neu-, Zu-, Umbau oder Anlage; Art der Bauart ist nicht unterschieden). Lesart: „bis zu 10 m“ umfasst den Abstand 10 m. -/
def unterVerbot (l : Lage) : Bool :=
  l.ausserhalbOrtsbereich && (decide (l.abstandCm ≤ zonenTiefe) || l.ueberOderUnter)

/-- Die fünf Gesichtspunkte des § 13b Abs 2 (je `ja` = beeinträchtigt). Der fünfte ist „Maßnahmen nach § 10“ (Schutz der Umgebung). -/
structure Gesichtspunkte where
  /-- Bauzustand der Straßenbauwerke und des Straßenbildes. -/
  bauzustand : Wertung
  /-- Lichtraum, Verkehrszeichenraum und der für unterirdische Einbauten freizuhaltende Raum. -/
  lichtraum : Wertung
  /-- Vorhandene Planungen für Straßenausbaumaßnahmen. -/
  planungen : Wertung
  /-- Künftige Verkehrsentwicklung aufgrund prognostizierbarer Verkehrszunahmen. -/
  verkehrsentwicklung : Wertung
  /-- Maßnahmen nach § 10 (Schutz der Umgebung). -/
  massnahmenNach10 : Wertung

/-- Der Straßenerhalter muss der Ausnahme zustimmen, soweit keiner der fünf Gesichtspunkte beeinträchtigt wird (§ 13b Abs 2 Satz 1).
    `ja`: Pflicht besteht; `nein`: ein Gesichtspunkt ist beeinträchtigt; `offen` sonst. -/
def pflichtZustimmung (g : Gesichtspunkte) : Wertung :=
  nicht (oder g.bauzustand (oder g.lichtraum (oder g.planungen (oder g.verkehrsentwicklung g.massnahmenNach10))))

/-- Ergebnis für eine Anlage nach § 13b. `nichtVerboten`: das Verbot des Abs 1 erfasst die Anlage nicht. `zustimmungZuErteilen`: das
    Verbot gilt, aber der Straßenerhalter muss zustimmen. `ausnahmeNichtPflichtig`: das Verbot gilt, und die Pflicht zur Zustimmung besteht nicht (die Behörde kann nach Abs 2 Satz 3 bewilligen; nicht modelliert).
    `offen`: das hängt an einer offenen Wertung. -/
inductive Ergebnis where
  | nichtVerboten
  | zustimmungZuErteilen
  | ausnahmeNichtPflichtig
  | offen
  deriving DecidableEq, Repr

/-- Ergebnis aus Lage und Gesichtspunkten. Steht eine Beeinträchtigung fest, geht sie offenen
    Gesichtspunkten vor. -/
def pruefe (l : Lage) (g : Gesichtspunkte) : Ergebnis :=
  if !unterVerbot l then .nichtVerboten
  else match pflichtZustimmung g with
    | ja => .zustimmungZuErteilen
    | nein => .ausnahmeNichtPflichtig
    | offen => .offen

/-! ## Sätze -/

/-- Abstand 10,00 m (1000 cm) fällt unter das Verbot, 10,01 m nicht (Grenze gehört zur Zone). Beispiel: ein Carport 10 m vom
    Straßengraben außerhalb des Ortsbereichs. -/
theorem noe_zone_grenze :
    unterVerbot ⟨1000, true, false⟩ = true ∧ unterVerbot ⟨1001, true, false⟩ = false := by
  decide

/-- Der Ortsbereich nimmt das Verbot weg, auch in der Zone. Beispiel: 5 m Abstand im Ortsbereich. -/
theorem noe_ausserhalb_ortsbereich :
    unterVerbot ⟨500, false, false⟩ = false ∧ unterVerbot ⟨500, true, false⟩ = true := by
  decide

/-- Über oder unter der Straße gilt das Verbot unabhängig vom Abstand. Beispiel: ein Bau unter der Straße; die Abstandsangabe
    (hier 40 m) ändert daran nichts, ohne diese Lage wäre er bei 40 m nicht erfasst. -/
theorem noe_ueber_oder_unter_unabhaengig :
    unterVerbot ⟨4000, true, true⟩ = true ∧ unterVerbot ⟨4000, true, false⟩ = false := by
  decide

/-- Die Pflicht zur Zustimmung steht genau dann fest, wenn alle fünf Gesichtspunkte feststehend nicht beeinträchtigt sind. -/
theorem noe_pflicht_ja_gdw (g : Gesichtspunkte) :
    pflichtZustimmung g = ja ↔ g.bauzustand = nein ∧ g.lichtraum = nein ∧ g.planungen = nein ∧
      g.verkehrsentwicklung = nein ∧ g.massnahmenNach10 = nein := by
  cases g with | mk a b c d e => cases a <;> cases b <;> cases c <;> cases d <;> cases e <;> decide

/-- Die Pflicht entfällt genau dann feststehend, wenn mindestens ein Gesichtspunkt feststehend beeinträchtigt ist. -/
theorem noe_pflicht_nein_gdw (g : Gesichtspunkte) :
    pflichtZustimmung g = nein ↔ g.bauzustand = ja ∨ g.lichtraum = ja ∨ g.planungen = ja ∨
      g.verkehrsentwicklung = ja ∨ g.massnahmenNach10 = ja := by
  cases g with | mk a b c d e => cases a <;> cases b <;> cases c <;> cases d <;> cases e <;> decide

/-- Außerhalb des Ortsbereichs erfasst das Verbot jeden Bau über oder unter der Straße, bei jedem Abstand. -/
theorem noe_ueber_oder_unter_jeder_abstand (a : Nat) : unterVerbot ⟨a, true, true⟩ = true := by
  simp [unterVerbot]

/-- Beispiel zu `noe_pflicht_nein_gdw`: Planung beeinträchtigt, übrige offen oder nicht beeinträchtigt. -/
theorem noe_ein_gesichtspunkt_entscheidet :
    pflichtZustimmung ⟨offen, offen, ja, offen, nein⟩ = nein ∧
      pflichtZustimmung ⟨nein, nein, nein, nein, nein⟩ = ja ∧
      pflichtZustimmung ⟨nein, offen, nein, nein, nein⟩ = offen := by
  decide

/-- Das Ergebnis erreicht jeden seiner Ausgänge (Nicht-Leerheit): ausnahmeNichtPflichtig, zustimmungZuErteilen, nichtVerboten und offen. -/
theorem noe_ergebnis_alle_ausgaenge :
    pruefe ⟨1000, true, false⟩ ⟨nein, nein, nein, nein, nein⟩ = .zustimmungZuErteilen ∧
      pruefe ⟨1000, true, false⟩ ⟨ja, nein, nein, nein, nein⟩ = .ausnahmeNichtPflichtig ∧
      pruefe ⟨2000, true, false⟩ ⟨ja, ja, ja, ja, nein⟩ = .nichtVerboten ∧
      pruefe ⟨1000, true, false⟩ ⟨offen, nein, nein, nein, nein⟩ = .offen := by
  decide

/-- Sind alle fünf Gesichtspunkte offen, bleibt das Ergebnis offen (Beispiel im Modell, kein Allsatz). -/
theorem noe_ergebnis_offen_beispiel :
    pruefe ⟨1000, true, false⟩ ⟨offen, offen, offen, offen, offen⟩ = .offen := by
  decide

end AustrianLawLean.NOeStrG.Bauabstand
