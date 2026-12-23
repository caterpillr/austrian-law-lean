import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Fristende

/-!
# NÖ Straßengesetz 1999: Bauten an Landesstraßen (§ 13b Abs 1 bis 3)

Keine Rechtsauskunft. Siehe README.

Bundesstraßen (Bundesautobahnen und Bundesschnellstraßen) sind nach § 1 vom Gesetz ausgenommen; das Modell sagt für sie nichts.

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

Abgefragt am 23. 12. 2026 (VwGH und LVwG; Justiz und Vfgh nicht abgefragt). Die LVwG-Normsuche nach ‚LStG NÖ 1999 §13b‘ ergibt
keine Treffer. Die Suche nach den Worten ‚Landesstraßen Bauten‘ ergibt 21 Treffer,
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
* **Schweigen gilt als Zustimmung (`noe_fiktion_schweigen`, `noe_fiktion_feiertag`):** Nach § 13b Abs 2 Satz 2 gilt die Zustimmung als erteilt,
  wenn sie nicht binnen sechs Wochen nach Einlangen des Ersuchens nachweislich versagt wird. Das gilt auch, wenn ein Gesichtspunkt beeinträchtigt
  ist und `pruefe` deshalb `ausnahmeNichtPflichtig` sagt: Die Pflicht zur Zustimmung und die Fiktion sind verschiedene Regeln
  (`zustimmungsFiktion`). Die sechs Wochen sind 42 Tage ab dem Tag des Einlangens. Fällt das Ende auf einen freien Tag, ordnet der Text keine
  Verschiebung an, und eine Entscheidung dazu wurde in den obigen Abfragen nicht gefunden. An dem Ende hängt eine Handlung (die Versagung), darum
  rechnet das Modell beide Enden (rechnerisch und nach der Verschiebungsregel, die der Aufrufer nennt) und antwortet dazwischen `offen` (Lesart).
  Die Regel wählt der Aufrufer, weil weder das Gesetz noch eine gefundene Entscheidung den Rahmen festlegt.

## Nicht modelliert

* **§ 13b Abs 2 Satz 3 und 4 (Behörde, Parteistellung):** Im Fall der Versagung entscheidet auf Antrag die Behörde (bei Landesstraßen die
  Bezirksverwaltungsbehörde, § 2 Z 2) über die Ausnahmebewilligung; der Straßenerhalter hat dort Parteistellung. Die Entscheidung rechnet das Modell
  nicht. Ob eine Versagung nachweislich ist, sagt der Aufrufer.
* **§ 13b Abs 1 bis 2 für Ortsbereiche:** Innerhalb des Ortsbereichs gilt § 13b nicht; was dort gilt (Bauordnung, Verordnung), bleibt außen vor.
* **§ 13b Abs 4 und 5 (Beseitigung, Ersitzungsverbot):** Die Behörde ordnet auf Antrag die Beseitigung eines vorschriftswidrigen Zustands an;
  eine Ersitzung von Rechten an Straßengrund und Straßenbauwerken ist ausgeschlossen. Beides ist nicht modelliert.
* **§ 13a und § 6 (Landesstraßenbaugebiet, Verordnung über Planungsgebiete):** Eine Verordnung oder Bewilligung nach § 12 legt eigene Flächen fest
  und ist ein anderes Regime (Einlösung nach § 13a Abs 2). Das Modell führt sie nicht.
* **§ 14 (Duldung, Verpflichtungen der Grundeigentümer):** Eigene Pflichten neben dem Bauverbot, nicht geprüft.
* **§ 26 Abs 1 (alte Bescheide):** Bescheide aus der Zeit vor diesem Gesetz bleiben bestehen; bestehende Bewilligungen sind keine Eingabe.
* **§ 27 Abs 3 (Übergangsregel zur Novelle LGBl. Nr. 104/2025):** Die Übergangsregel für anhängige Verfahren hängt an der Fassung vor der Novelle LGBl. Nr. 104/2025
  und wird hier nicht untersucht; für am 1. 1. 2026 anhängige Verfahren gilt das Ergebnis nicht. `zustimmungsFiktion` beurteilt ein vor dem
  1. 1. 2026 eingelangtes Ersuchen nicht (`nichtBeurteilt`); die Novelle nennt in § 27 Abs 3 nur § 13b Abs 1, nicht die Frist des Abs 2, über das
  Gesetz davor sagt das Modell aber insgesamt nichts.
* **Bauordnung und Raumordnung des Landes:** nicht berührt; das Modell sagt nichts über Baubewilligungen.
-/

-- Modultabelle: § 13b NÖ StraßenG 1999 (Bauten an Landesstraßen, 10 m, Ortsbereich, Zustimmungsfiktion) | `noe_pflicht_ja_gdw`, `noe_pflicht_nein_gdw`, `noe_ueber_oder_unter_jeder_abstand`, `noe_fiktion_schweigen`

namespace AustrianLawLean.NOeStrG.Bauabstand

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.Grundlagen.WertungSchnittstelle
open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Fristende (Fristkalender Regel Ende)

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

/-- Flacher Ergebnistyp: nur `offen` ist offen (`Grundlagen.WertungSchnittstelle`). -/
instance : Verfeinerbar Ergebnis := Verfeinerbar.flach Ergebnis.offen

/-! ## Zustimmungsfiktion (§ 13b Abs 2 Satz 2) -/

/-- Die nachweisliche Versagung der Zustimmung, wie sie der Aufrufer kennt. `keine`: bis zum Stichtag ist keine nachweisliche Versagung
    erfolgt; `am d`: nachweislich versagt am Tag `d`; `unbekannt`: ob und wann nachweislich versagt wurde, ist nicht festgestellt. -/
inductive Versagung where
  | keine
  | am (tag : Datum)
  | unbekannt
  deriving DecidableEq, Repr

/-- Stand der Zustimmung nach § 13b Abs 2 Satz 2 zum Stichtag. `nichtBeurteilt`: Ersuchen vor dem 1. 1. 2026, das Modell sagt nichts.
    `eingabeUnmoeglich`: Stichtag oder Versagung liegen vor dem Einlangen. `versagt`: rechtzeitig nachweislich versagt. `fristLaeuft`: die Frist ist am
    Stichtag noch offen. `erteiltDurchFiktion`: die Zustimmung gilt als erteilt. `offen`: das hängt am freien letzten Tag oder an der unbekannten Versagung. -/
inductive Fiktion where
  | nichtBeurteilt
  | eingabeUnmoeglich
  | versagt
  | fristLaeuft
  | erteiltDurchFiktion
  | offen
  deriving DecidableEq, Repr

/-- Die sechs Wochen des § 13b Abs 2 Satz 2 in Tagen. -/
def fristTage : Nat := 42

/-- Ab diesem Tag beurteilt das Modul § 13b (Inkrafttreten der Novelle LGBl. Nr. 104/2025, § 27 Abs 3). -/
def geltungAb : Datum := ⟨2026, 1, 1⟩

/-- Ende der sechs Wochen nach dem Einlangen (§ 13b Abs 2 Satz 2): frühestens der rechnerische Tag (Einlangen plus 42 Tage), spätestens der nach der
    Regel `r` verschobene. Weichen die beiden ab, ist das Ende offen (Lesart, weil eine Handlung daran hängt). -/
def fristEnde (r : Regel) (k : Fristkalender) (einlangen : Datum) : Ende :=
  Ende.aus (einlangen.toTag + fristTage) (r.ende k (einlangen.toTag + fristTage)).spaet

/-- Stand zum Stichtag ohne (bis dahin erfolgte) Versagung. -/
def ohneVersagung (e : Ende) (stichtag : Nat) : Fiktion :=
  if stichtag ≤ e.frueh then .fristLaeuft
  else if e.spaet < stichtag then .erteiltDurchFiktion
  else .offen

/-- § 13b Abs 2 Satz 2: Gilt die Zustimmung am Stichtag als erteilt? Vorausgesetzt ist, dass das Ersuchen an den Straßenerhalter gerichtet
    wurde und dass das Verbot des Abs 1 die Anlage erfasst (`unterVerbot`). Eine Versagung nach dem Stichtag zählt am Stichtag noch nicht; eine
    Versagung nach dem spätesten Fristende ändert die schon eingetretene Fiktion nicht. -/
def zustimmungsFiktion (r : Regel) (k : Fristkalender) (einlangen stichtag : Datum) (versagung : Versagung) : Fiktion :=
  if einlangen.toTag < geltungAb.toTag then .nichtBeurteilt
  else if stichtag.toTag < einlangen.toTag then .eingabeUnmoeglich
  else match versagung with
    | .unbekannt => .offen
    | .keine => ohneVersagung (fristEnde r k einlangen) stichtag.toTag
    | .am d =>
      if d.toTag < einlangen.toTag then .eingabeUnmoeglich
      else if d.toTag ≤ stichtag.toTag then
        match (fristEnde r k einlangen).rechtzeitig d.toTag with
        | ja => .versagt
        | nein => .erteiltDurchFiktion
        | offen => .offen
      else ohneVersagung (fristEnde r k einlangen) stichtag.toTag

/-- Eine unbekannte Versagung ist die offene Eingabe. -/
instance : Verfeinerbar Versagung := Verfeinerbar.flach Versagung.unbekannt

/-- Flacher Ergebnistyp: nur `offen` ist offen. -/
instance : Verfeinerbar Fiktion := Verfeinerbar.flach Fiktion.offen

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

/-- **Satz (monoton in den Gesichtspunkten):** Entscheidet man offene Wertungen, bleibt ein entschiedenes Ergebnis. -/
theorem noe_pruefe_monoton (l : Lage) :
    Monoton (fun t : Wertung × Wertung × Wertung × Wertung × Wertung =>
      pruefe l ⟨t.1, t.2.1, t.2.2.1, t.2.2.2.1, t.2.2.2.2⟩) := by
  intro a b h
  have hm : Wertung.Verfeinert (pflichtZustimmung ⟨a.1, a.2.1, a.2.2.1, a.2.2.2.1, a.2.2.2.2⟩)
      (pflichtZustimmung ⟨b.1, b.2.1, b.2.2.1, b.2.2.2.1, b.2.2.2.2⟩) :=
    Wertung.nicht_mono (Wertung.oder_mono h.1 (Wertung.oder_mono h.2.1 (Wertung.oder_mono h.2.2.1
      (Wertung.oder_mono h.2.2.2.1 h.2.2.2.2))))
  show pruefe l _ = Ergebnis.offen ∨ pruefe l _ = pruefe l _
  unfold pruefe
  split
  · exact Or.inr rfl
  · rcases hm with h0 | h0
    · left; rw [h0]
    · right; rw [h0]

/-- **Satz (monoton in der Versagung):** Wird eine unbekannte Versagung festgestellt, bleibt ein entschiedener Stand. -/
theorem noe_fiktion_monoton (r : Regel) (k : Fristkalender) (einlangen stichtag : Datum) :
    Monoton (fun v : Versagung => zustimmungsFiktion r k einlangen stichtag v) := by
  intro v v' h
  show zustimmungsFiktion r k einlangen stichtag v = Fiktion.offen ∨
    zustimmungsFiktion r k einlangen stichtag v = zustimmungsFiktion r k einlangen stichtag v'
  rcases h with h | h
  · subst h
    unfold zustimmungsFiktion
    by_cases h1 : einlangen.toTag < geltungAb.toTag
    · simp [h1]
    · by_cases h2 : stichtag.toTag < einlangen.toTag
      · simp [h1, h2]
      · simp [h1, h2]
  · subst h; exact Or.inr rfl

/-- **Satz (Schweigen):** Ist das Ersuchen ab 2026 eingelangt, nicht versagt und der Stichtag nach dem spätesten Fristende, gilt die Zustimmung
    als erteilt, bei jedem Kalender und jeder Regel. -/
theorem noe_fiktion_schweigen (r : Regel) (k : Fristkalender) (e s : Datum) (he : geltungAb.toTag ≤ e.toTag) (hes : e.toTag ≤ s.toTag)
    (hs : (fristEnde r k e).spaet < s.toTag) :
    zustimmungsFiktion r k e s .keine = .erteiltDurchFiktion := by
  have hf : (fristEnde r k e).frueh ≤ (fristEnde r k e).spaet := by
    unfold fristEnde
    rw [AustrianLawLean.Grundlagen.Fristende.aus_frueh, AustrianLawLean.Grundlagen.Fristende.aus_spaet]
    exact Nat.le_trans (AustrianLawLean.Grundlagen.Fristende.ende_frueh_nie_frueher r k _)
      (AustrianLawLean.Grundlagen.Fristende.ende_frueh_le_spaet r k _)
  have h1 : ¬ e.toTag < geltungAb.toTag := Nat.not_lt.mpr he
  have h2 : ¬ s.toTag < e.toTag := Nat.not_lt.mpr hes
  have h3 : ¬ s.toTag ≤ (fristEnde r k e).frueh := Nat.not_le.mpr (Nat.lt_of_le_of_lt hf hs)
  simp [zustimmungsFiktion, ohneVersagung, h1, h2, h3, hs]

/-- Beispiel: Ersuchen am 20. 3. 2026 eingelangt, sechs Wochen enden rechnerisch am Freitag, 1. 5. 2026 (Feiertag); nach § 33 Abs 2 AVG
    wäre der letzte Tag der 4. 5. Am 1. 5. läuft die Frist, vom 2. bis 4. 5. ist es offen, am 5. 5. gilt die Zustimmung als erteilt. -/
theorem noe_fiktion_feiertag :
    zustimmungsFiktion .avg33 AustrianLawLean.Grundlagen.Fristende.kalender2026 ⟨2026, 3, 20⟩ ⟨2026, 5, 1⟩ .keine = .fristLaeuft ∧
      zustimmungsFiktion .avg33 AustrianLawLean.Grundlagen.Fristende.kalender2026 ⟨2026, 3, 20⟩ ⟨2026, 5, 4⟩ .keine = .offen ∧
      zustimmungsFiktion .avg33 AustrianLawLean.Grundlagen.Fristende.kalender2026 ⟨2026, 3, 20⟩ ⟨2026, 5, 5⟩ .keine =
        .erteiltDurchFiktion ∧
      zustimmungsFiktion .keine AustrianLawLean.Grundlagen.Fristende.kalender2026 ⟨2026, 3, 20⟩ ⟨2026, 5, 2⟩ .keine =
        .erteiltDurchFiktion := by
  decide

/-- Beispiel zur Versagung: Ersuchen am 2. 3. 2026 (Ende Montag, 13. 4., kein freier Tag). Versagt am 13. 4. ist rechtzeitig, am 14. 4. zu spät;
    eine Versagung am 4. 5. am rechnerischen Feiertagsfall (Ersuchen 20. 3.) ist offen; eine Versagung nach dem Stichtag zählt noch nicht. -/
theorem noe_fiktion_versagung :
    zustimmungsFiktion .avg33 AustrianLawLean.Grundlagen.Fristende.kalender2026 ⟨2026, 3, 2⟩ ⟨2026, 6, 1⟩ (.am ⟨2026, 4, 13⟩) = .versagt ∧
      zustimmungsFiktion .avg33 AustrianLawLean.Grundlagen.Fristende.kalender2026 ⟨2026, 3, 2⟩ ⟨2026, 6, 1⟩ (.am ⟨2026, 4, 14⟩) =
        .erteiltDurchFiktion ∧
      zustimmungsFiktion .avg33 AustrianLawLean.Grundlagen.Fristende.kalender2026 ⟨2026, 3, 20⟩ ⟨2026, 6, 1⟩ (.am ⟨2026, 5, 4⟩) = .offen ∧
      zustimmungsFiktion .avg33 AustrianLawLean.Grundlagen.Fristende.kalender2026 ⟨2026, 3, 2⟩ ⟨2026, 3, 10⟩ (.am ⟨2026, 3, 12⟩) =
        .fristLaeuft ∧
      zustimmungsFiktion .avg33 AustrianLawLean.Grundlagen.Fristende.kalender2026 ⟨2026, 3, 2⟩ ⟨2026, 3, 12⟩ (.am ⟨2026, 3, 12⟩) =
        .versagt := by
  decide

/-- Vor 2026 eingelangte Ersuchen beurteilt das Modell nicht; unmögliche Daten und eine unbekannte Versagung liefern kein Ja oder Nein. Ein
    Ersuchen am 1. 1. 2026 selbst wird beurteilt. -/
theorem noe_fiktion_grenzen :
    zustimmungsFiktion .keine AustrianLawLean.Grundlagen.Fristende.kalender2026 ⟨2025, 12, 31⟩ ⟨2026, 6, 1⟩ .keine = .nichtBeurteilt ∧
      zustimmungsFiktion .keine AustrianLawLean.Grundlagen.Fristende.kalender2026 ⟨2026, 1, 1⟩ ⟨2026, 6, 1⟩ .keine = .erteiltDurchFiktion ∧
      zustimmungsFiktion .keine AustrianLawLean.Grundlagen.Fristende.kalender2026 ⟨2026, 3, 2⟩ ⟨2026, 3, 1⟩ .keine = .eingabeUnmoeglich ∧
      zustimmungsFiktion .keine AustrianLawLean.Grundlagen.Fristende.kalender2026 ⟨2026, 3, 2⟩ ⟨2026, 3, 2⟩ .keine = .fristLaeuft ∧
      zustimmungsFiktion .keine AustrianLawLean.Grundlagen.Fristende.kalender2026 ⟨2026, 3, 2⟩ ⟨2026, 6, 1⟩ (.am ⟨2026, 3, 1⟩) =
        .eingabeUnmoeglich ∧
      zustimmungsFiktion .keine AustrianLawLean.Grundlagen.Fristende.kalender2026 ⟨2026, 3, 2⟩ ⟨2026, 6, 1⟩ .unbekannt = .offen ∧
      zustimmungsFiktion .keine AustrianLawLean.Grundlagen.Fristende.kalender2026 ⟨2026, 3, 2⟩ ⟨2026, 3, 2⟩ (.am ⟨2026, 3, 2⟩) =
        .versagt := by
  decide

end AustrianLawLean.NOeStrG.Bauabstand
