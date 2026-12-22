import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Lesarten
import AustrianLawLean.Grundlagen.Fristende

/-!
# Steiermärkisches Grundverkehrsgesetz (StGVG): Genehmigungspflicht, Ausnahmen und Voraussetzungen (§§ 4 bis 8 und 10)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Steiermärkisches Grundverkehrsgesetz, Gesetzesnummer 20000924, Fassung vom 20. Dezember 2026 (CC BY 4.0).
Dokumentnummern: § 2 (`LST40031119`), § 3 (`LST40018864`), § 4 (`LST40031120`), § 5 (`LST40031121`), § 6 (`LST40031122`), § 7 (`LST40031123`),
§ 8 (`LST40031124`), § 10 (`LST40031127`). Die Fassungen tragen die Änderungen LGBl. Nr. 47/2015 und LGBl. Nr. 79/2023.
Dieses Modul behandelt den ersten Abschnitt (land- und forstwirtschaftliche Grundstücke).

Zitate (wörtlich, RIS):
* **§ 4 Abs 1:** „Die Bestimmungen dieses Abschnittes gelten für Inländer.“
* **§ 5 Abs 1 (Einleitung):** „Folgende Rechtsgeschäfte sind genehmigungspflichtig:“
* **§ 5 Abs 1 Z 4:** „die Verpachtung, wenn das land- und forstwirtschaftliche Grundstück das Ausmaß von zwei Hektar übersteigt
  und die Pachtdauer mehr als 20 Jahre beträgt“
* **§ 5 Abs 2:** „Bei der Bestimmung des Ausmaßes des Grundstückes (Abs. 1 Z 4) sind allenfalls mehrere, im räumlichen
  Zusammenhang stehende Pachtverträge zu berücksichtigen.“
* **§ 6 Abs 1 Z 5 (Einleitung und lit a):** „übertragen werden: a) zwischen Ehegatten, zwischen Lebensgefährtinnen/Lebensgefährten
  oder eingetragenen Partnerinnen/Partnern;“
* **§ 6 Abs 1 Z 5 lit b und c (Auszug):** „zwischen Verwandten in gerader Linie“; „zwischen Verwandten zweiten und dritten Grades
  in der Seitenlinie“
* **§ 6 Abs 1 Z 7:** „ein Gesamtausmaß von 3.000 m² nicht überschreiten. Bei der Feststellung des Gesamtausmaßes sind
  unmittelbar an dieses Grundstück angrenzende, in den letzten 7 Jahren von derselben Käuferin/vom selben Käufer erworbene
  Grundstücke miteinzubeziehen.“
* **§ 7 Abs 1 (Auszug):** „hat die Genehmigung binnen einem Monat ab Vertragsabschluss bei der Grundverkehrsbehörde zu beantragen“
* **§ 8 Abs 1 (Einleitung):** „Die Genehmigung ist zu erteilen, wenn“
* **§ 8 Abs 1 Z 1 (Auszug):** „die Erwerberin/der Erwerber Landwirtin/Landwirt ist, sie/er glaubhaft macht, dass das Grundstück
  ordnungsgemäß bewirtschaftet wird“
* **§ 8 Abs 1 Z 2 (Auszug):** „sich im Rahmen des Kundmachungsverfahrens (§ 8a) keine Landwirtin/kein Landwirt meldet“
* **§ 8 Abs 4 (Einleitung):** „ist ein Rechtsgeschäft dennoch zu genehmigen, wenn“
* **§ 8 Abs 5 (Auszug):** „wenn diese eine Fläche von mindestens 2 Hektar umfassen und […] mehr als 1/3 jener landwirtschaftlicher
  Flächen darstellen“
* **§ 10 (Einleitung):** „Eine Genehmigung ist jedenfalls zu versagen, wenn zu erwarten ist, dass“

## Rechtsprechung

Abgefragt im RIS: Judikatur ‚Grundverkehr‘ bei Vwgh (0 Treffer, Stand 20. 12. 2026). Bei Lvwg zwei Treffer, Text und
Rechtssatz derselben Entscheidung (LVwG Steiermark LVwG 52.28-2495/2015, 13. 10. 2015, ECLI:AT:LVWGST:2015:LVwG.52.28.2495.2015);
sie betrifft § 17 Abs 5 GVG Stmk 1993 (Verwaltungsabgabe). Keine Entscheidung zu den modellierten Bestimmungen gefunden. OGH
und VfGH nicht abgefragt.

## Befunde

* `verpachtung_pflicht_im_geltungsbereich`: Bei der Verpachtung ändern weder die Verwandtschaft der Parteien (Lesart zu § 6
  Abs 1 Z 5) noch die Kleinflächenausnahme (Z 7) etwas: Genehmigungspflichtig ist sie genau dann, wenn das Grundstück land-
  oder forstwirtschaftlich ist, mehr als 2 ha hat, die Pacht mehr als 20 Jahre dauert und kein Fall der Z 1, 2 oder 4
  vorliegt. Die Ausnahme bis 3 000 m² kann wegen der Schwelle von 2 ha nie greifen.
* `nichtlandwirt_nur_ohne_interessenten`: Wer nicht Landwirt ist, bekommt die Genehmigung nach § 8 nur, wenn sich im
  Kundmachungsverfahren kein Landwirt meldet (Abs 1 Z 2) oder der Pachtfall des Abs 4 vorliegt. Das passt zu § 8a Abs 3,
  der die Versagung bei einem geeigneten Interessenten eigens anordnet. §§ 9 und 11 sind nicht modelliert.

Kein Befund, nur Entfaltung der Definitionen: `verpachtung_pflicht_gdw`, `freistellung_schliesst_pflicht_aus`,
`versagung_geht_vor`, `pachtfall_traegt`, `genehmigung_nicht_geregelt`, `z1_ohne_landwirt_nein`.

## Lesarten

* **Lesart (Z 1 und Z 2 des § 8 Abs 1 als Alternativen):** „wenn 1. … 2. …“ wird als Alternative gelesen (`abs1`).
* **Offen gelassen (§ 8 Abs 1 Z 1, zwei Interessen):** „dem … Bauernstandes oder dem … Grundbesitzes nicht widerspricht“
  kann heißen, dass eines von beiden nicht widersprochen sein muss, oder keines. Das Modell rechnet beide und gibt bei
  Abweichung `offen` (`beispiel_zwei_interessen`).
* **Lesart (§ 8 Abs 1 Z 1, zweiter Halbsatz):** Der Widerspruch bei Auftreten eines geeigneten Landwirts betrifft nur
  Nichtlandwirte, die Z 1 ohnehin nicht erfüllen; das Modell führt ihn deshalb nicht eigens.
* **Lesart (Familienausnahme):** „übertragen werden“ erfasst die Übertragung des Eigentums, nicht die Verpachtung. Für
  Fruchtnießung, Bauwerk auf fremdem Grund und sonstige Überlassung bleibt die Ausnahme `offen`.
* **Offen gelassen (unbefristete Pacht):** Ob sie „mehr als 20 Jahre“ dauert, sagt § 5 Abs 1 Z 4 nicht.
* **Lesart (Antragsfrist „binnen einem Monat“):** Die Frist endet am gleichen Tag des Folgemonats (`Datum.plusMonate`, bei
  kürzerem Monat an dessen letztem Tag). Ob das Ende an einem freien Tag nach § 33 Abs 2 AVG auf den nächsten Werktag
  rückt, bleibt offen (`rechtzeitigMitOderOhneVerschiebung`).

## Nicht modelliert

* § 3 (Katastralgemeinden, Verordnung), § 4 (persönlicher Geltungsbereich) und § 4a (Begriffe): Eingaben
  `imGeltungsbereich`, `inlaenderOderGleichgestellt` und `landForstlich`. Außerhalb des Geltungsbereichs gibt das Modell
  kein Ergebnis; die Regeln für andere Ausländer und für Erwerbe von Todes wegen sind nicht modelliert. Jedes `Geschaeft`
  ist ein Rechtsgeschäft unter Lebenden.
* § 6 Abs 1 Z 1, 2 und 4: nur als Tatsachen; § 6 Abs 2 und 3 (Bestätigung der Behörde, Antrag): nicht modelliert.
* § 7 Abs 2 und 3 (Inhalt des Antrags, Bewirtschaftungskonzept): nicht modelliert.
* § 8 Abs 1 (Begriff Landwirt, allgemeine Interessen, Glaubhaftmachung): Wertungen.
* § 8 Abs 2 und 3 (Vermutungen ordnungsgemäßer Bewirtschaftung): nicht modelliert. Abs 4 nennt auch diese Absätze als
  nicht vorliegend; das Modell verlangt für Abs 4 nur die Merkmale des Abs 4.
* § 8a (Kundmachungsverfahren): nicht modelliert. Nach § 8a Abs 3 ist einer Nichtlandwirtin die Genehmigung zu versagen,
  wenn sich eine Landwirtin mit Nachweis meldet; das Modell gibt dann `none`, weil weder § 8 Abs 1 Z 1 noch Z 2 vorliegt.
* § 9 (Genehmigung ohne Prüfung nach § 8, etwa für gewerbliche Zwecke oder Bauland) und § 11 (Unabwendbarkeit der
  Veräußerung): nicht modelliert; `none` heißt hier nicht, dass nicht zu genehmigen wäre.
* § 29 (zivilrechtliche Wirkung: ohne Genehmigung darf das Rechtsgeschäft nicht durchgeführt werden, mit der Versagung wird
  es rückwirkend unwirksam) und § 31: nicht modelliert. Welche Folge ein nach § 7 Abs 1 verspäteter Antrag hat, sagt das
  Modell nicht; ein `nein` von `antragsfrist` heißt nur, dass die Frist versäumt ist.
* §§ 12 bis 57 im Übrigen (Baugrundstücke, Ausländer, Grundbuch, Versteigerung, Erbschaft, Behörden): nicht modelliert.
* § 10 Z 1 bis 7: eine gemeinsame Wertung `versagung10`, nicht zerlegt.
* Übergangsrecht (§§ 58 bis 58f, gelesen): Für Rechtsgeschäfte vor dem 1. Jänner 1994 und vor den Novellen
  LGBl. Nr. 44/2009 und 81/2010 sowie für bei späteren Novellen anhängige Verfahren (zuletzt LGBl. Nr. 79/2023, in Kraft
  seit 27. Juli 2023) gilt früheres Recht. Das Modell rechnet die genannte Fassung und sagt darüber nichts.
-/
-- Modultabelle: §§ 4 bis 8 und 10 StGVG (Genehmigungspflicht, Ausnahmen, Voraussetzungen, Versagung) | `verpachtung_pflicht_im_geltungsbereich`, `nichtlandwirt_nur_ohne_interessenten`

namespace AustrianLawLean.StmkGVG.Genehmigung

open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Lesarten (zusammen)
open AustrianLawLean.Grundlagen.Fristende (rechtzeitigMitOderOhneVerschiebung)

/-- Art des Rechtsgeschäfts (§ 5 Abs 1 Z 1 bis 5). -/
inductive Art where
  /-- Z 1: die Übertragung des Eigentums. -/
  | eigentum
  /-- Z 2: die Einräumung des Fruchtnießungsrechtes. -/
  | fruchtniessung
  /-- Z 3: Recht oder Zustimmung, auf fremdem Grund ein Bauwerk zu errichten. -/
  | bauwerk
  /-- Z 4: die Verpachtung. -/
  | verpachtung
  /-- Z 5: jede sonstige Überlassung. -/
  | sonstige
  deriving DecidableEq, Repr

/-- Dauer einer Pacht: befristet in vollen Jahren und restlichen Tagen, oder unbefristet. -/
inductive Pachtdauer where
  /-- Befristet: volle Jahre und zusätzliche Tage (weniger als ein Jahr). -/
  | befristet (jahre tage : Nat)
  /-- Auf unbestimmte Zeit. -/
  | unbefristet
  deriving DecidableEq, Repr

/-- „mehr als 20 Jahre“ (§ 5 Abs 1 Z 4). Bei unbefristeter Pacht sagt der Text nicht, wie zu rechnen ist. -/
def Pachtdauer.mehrAls20Jahre : Pachtdauer → Wertung
  | .befristet j t => ofBool (decide (j > 20) || (decide (j = 20) && decide (t > 0)))
  | .unbefristet => offen

/-- Verhältnis zwischen Veräußerer und Erwerber (§ 6 Abs 1 Z 5). -/
inductive Verhaeltnis where
  /-- lit a: Ehegatten, Lebensgefährten, eingetragene Partner. -/
  | ehePartner
  /-- lit b: Verwandte in gerader Linie und die dort genannten Personen. -/
  | geradeLinie
  /-- lit c: Verwandte zweiten und dritten Grades in der Seitenlinie. -/
  | seitenlinie
  /-- Kein solches Verhältnis. -/
  | keines
  deriving DecidableEq, Repr

/-- Das Rechtsgeschäft nach §§ 5 und 6. -/
structure Geschaeft where
  /-- Art (§ 5 Abs 1). -/
  art : Art
  /-- Ausmaß in Quadratmetern, bei mehreren zusammenhängenden Pachtverträgen zusammen (§ 5 Abs 2). -/
  flaecheM2 : Nat
  /-- Pachtdauer (§ 5 Abs 1 Z 4). -/
  pachtdauer : Pachtdauer
  /-- Land- oder forstwirtschaftliches Grundstück (§ 4a Z 1). -/
  landForstlich : Bool
  /-- Abschnitt anwendbar, insbesondere keine ausgenommene Katastralgemeinde (§ 3). -/
  imGeltungsbereich : Bool
  /-- § 4: Inländerin oder gleichgestellte Ausländerin (Rechte aus AEUV oder EWR-Abkommen). -/
  inlaenderOderGleichgestellt : Bool
  /-- § 5 Abs 1 Z 5: die Nutzung beeinträchtigt die land- und forstwirtschaftliche Nutzung oder schließt sie aus. -/
  nutzungBeeintraechtigt : Wertung
  /-- § 6 Abs 1 Z 1: für Zwecke der öffentlichen Verwaltung oder des öffentlichen Verkehrs bestimmt. -/
  verwaltungOderVerkehr : Bool
  /-- § 6 Abs 1 Z 2: Bodenreform, vor der Agrarbezirksbehörde abgeschlossen oder durch sie genehmigt. -/
  bodenreform : Bool
  /-- § 6 Abs 1 Z 4: Übertragung nach dem Verfahren der §§ 13 oder 15 bis 22 Liegenschaftsteilungsgesetz. -/
  trennstueckOderAnlage : Bool
  /-- Verhältnis der Parteien (§ 6 Abs 1 Z 5). -/
  verhaeltnis : Verhaeltnis
  /-- Unmittelbar angrenzende Vorerwerbe derselben Käuferin in den letzten sieben Jahren, in Quadratmetern (§ 6 Abs 1 Z 7). -/
  vorerwerbeM2 : Nat

/-- Tatbestand des § 5 Abs 1. -/
def genehmigungspflichtTatbestand (g : Geschaeft) : Wertung :=
  und (ofBool g.landForstlich) <| match g.art with
    | .eigentum | .fruchtniessung | .bauwerk => ja
    | .verpachtung => und (ofBool (decide (g.flaecheM2 > 20000))) g.pachtdauer.mehrAls20Jahre
    | .sonstige => g.nutzungBeeintraechtigt

/-- Familienausnahme (§ 6 Abs 1 Z 5 „übertragen werden“): beim Eigentum ja, bei der Verpachtung nein (Lesart), sonst offen. -/
def familienausnahme (g : Geschaeft) : Wertung :=
  if g.verhaeltnis = .keines then nein else match g.art with
    | .eigentum => ja
    | .verpachtung => nein
    | _ => offen

/-- § 6 Abs 1 Z 7: Gesamtausmaß bis einschließlich 3 000 m². -/
def kleinflaechenausnahme (g : Geschaeft) : Bool :=
  decide (g.flaecheM2 + g.vorerwerbeM2 ≤ 3000)

/-- Die aus Tatsachen entschiedenen Fälle des § 6 Abs 1 (Z 1, 2, 4, 7). -/
def freistellung (g : Geschaeft) : Bool :=
  g.verwaltungOderVerkehr || g.bodenreform || g.trennstueckOderAnlage || kleinflaechenausnahme g

/-- Genehmigungspflicht: Tatbestand des § 5 ohne die Ausnahmen des § 6 Abs 1. `none`, wenn der Abschnitt nicht gilt
    (§§ 3 und 4): dann sagt das Modell nichts. -/
def genehmigungspflicht (g : Geschaeft) : Option Wertung :=
  if g.imGeltungsbereich && g.inlaenderOderGleichgestellt then
    some (und (genehmigungspflichtTatbestand g) (und (nicht (familienausnahme g)) (ofBool (!freistellung g))))
  else none

/-- Wesentliche Bedeutung (§ 8 Abs 5): mindestens 2 ha und mehr als ein Drittel der zuletzt bewirtschafteten
    landwirtschaftlichen Flächen ohne Almflächen. -/
def wesentlich (grundstueckM2 betriebM2 : Nat) : Bool :=
  decide (grundstueckM2 ≥ 20000) && decide (3 * grundstueckM2 > betriebM2)

/-- Die Merkmale nach § 8 Abs 1 und Abs 4. -/
structure Pruefung where
  /-- § 10: ein Versagungsgrund der Z 1 bis 7 ist zu erwarten. -/
  versagung10 : Wertung := offen
  /-- § 8 Abs 1 Z 1: die Erwerberin ist Landwirtin. -/
  landwirt : Wertung := offen
  /-- § 8 Abs 1: die ordnungsgemäße Bewirtschaftung ist glaubhaft gemacht. -/
  ordnungsgemaess : Wertung := offen
  /-- § 8 Abs 1 Z 1: kein Widerspruch zum allgemeinen Interesse am leistungsfähigen Bauernstand. -/
  bauernstandNichtWidersprochen : Wertung := offen
  /-- § 8 Abs 1 Z 1 und Z 2: kein Widerspruch zum allgemeinen Interesse am wirtschaftlich gesunden Grundbesitz. -/
  grundbesitzNichtWidersprochen : Wertung := offen
  /-- § 8 Abs 1 Z 2: im Kundmachungsverfahren meldet sich keine Landwirtin und kein Landwirt. -/
  keinLandwirtMeldet : Wertung := offen
  /-- § 8 Abs 4: in den letzten 10 Jahren im Rahmen desselben Betriebs in Pacht bewirtschaftet. -/
  zehnJahrePacht : Wertung := offen
  /-- § 8 Abs 4: es sind landwirtschaftliche Grundstücke eines landwirtschaftlichen Betriebs (nicht etwa Wald). -/
  landwirtschaftlicheGrundstuecke : Bool
  /-- § 8 Abs 4 und 5: Fläche der Grundstücke in Quadratmetern (Almflächen zählen beim Drittel nicht mit). -/
  pachtflaecheM2 : Nat
  /-- § 8 Abs 5: zuletzt bewirtschaftete landwirtschaftliche Flächen des Pächterbetriebs ohne Almflächen. -/
  betriebM2 : Nat
  /-- § 8 Abs 4: verbindliche schriftliche Zusicherung der Weiterbewirtschaftung unter Nennung der wesentlichen Vertragspunkte. -/
  zusicherung : Wertung := offen
  /-- § 8 Abs 4: zugesicherte Dauer in vollen Jahren. -/
  zusicherungJahre : Nat
  /-- § 8 Abs 4: die Pächterin erklärt, die Grundstücke auch künftig in Pacht zu bewirtschaften. -/
  paechterErklaert : Wertung := offen

/-- § 8 Abs 1 Z 1, mit beiden Lesarten der zwei Interessen (`offen`, wenn sie abweichen). -/
def abs1Z1 (p : Pruefung) : Wertung :=
  zusammen
    (und (und p.landwirt p.ordnungsgemaess) (oder p.bauernstandNichtWidersprochen p.grundbesitzNichtWidersprochen))
    (und (und p.landwirt p.ordnungsgemaess) (und p.bauernstandNichtWidersprochen p.grundbesitzNichtWidersprochen))

/-- § 8 Abs 1 Z 2. -/
def abs1Z2 (p : Pruefung) : Wertung :=
  und (und p.keinLandwirtMeldet p.grundbesitzNichtWidersprochen) p.ordnungsgemaess

/-- § 8 Abs 1 (Lesart: Z 1 oder Z 2). -/
def abs1 (p : Pruefung) : Wertung :=
  oder (abs1Z1 p) (abs1Z2 p)

/-- Die Merkmale des § 8 Abs 4 mit Abs 5. -/
def pachtfall (p : Pruefung) : Wertung :=
  und (und (und (und (und (ofBool p.landwirtschaftlicheGrundstuecke) p.zehnJahrePacht) (ofBool (wesentlich p.pachtflaecheM2 p.betriebM2))) p.zusicherung)
    (ofBool (decide (p.zusicherungJahre ≥ 10)))) p.paechterErklaert

/-- Ob nach §§ 8 und 10 zu genehmigen ist. Ein feststehender Grund des § 10 führt „jedenfalls“ zur Versagung. § 8 nennt
    nur Gründe für die Genehmigung: liegt keiner vor und steht kein Versagungsgrund fest, ist das Ergebnis `none` (nicht
    geregelt), nicht „zu versagen“. -/
def genehmigung (p : Pruefung) : Option Wertung :=
  match p.versagung10, oder (abs1 p) (pachtfall p) with
  | .ja, _ => some nein
  | _, .nein => none
  | .nein, .ja => some ja
  | _, _ => some offen

/-- Antragsfrist des § 7 Abs 1 (Zählweise und Verschiebung: siehe Lesarten im Dateikopf). `einbringung` ist der Tag, der
    für die Rechtzeitigkeit zählt: bei Postversand der Tag der Aufgabe, weil der Postlauf nicht in die Frist eingerechnet
    wird (§ 33 Abs 3 AVG). -/
def antragsfrist (vertrag einbringung : Datum) : Wertung :=
  rechtzeitigMitOderOhneVerschiebung (Datum.plusMonate vertrag 1) einbringung

/-! ## Sätze -/

/-- Pacht: genau dann nach dem Tatbestand genehmigungspflichtig, wenn alle drei Voraussetzungen vorliegen (ausgewiesen). -/
theorem verpachtung_pflicht_gdw (g : Geschaeft) (h : g.art = .verpachtung) :
    genehmigungspflichtTatbestand g = ja ↔
      g.landForstlich = true ∧ 20000 < g.flaecheM2 ∧ g.pachtdauer.mehrAls20Jahre = ja := by
  unfold genehmigungspflichtTatbestand
  rw [h]
  dsimp only
  cases g.landForstlich <;> cases g.pachtdauer.mehrAls20Jahre <;>
    by_cases hf : 20000 < g.flaecheM2 <;> simp [und, ofBool, hf]

/-- **Pacht im Geltungsbereich:** Weder Verwandtschaft (Lesart zu § 6 Abs 1 Z 5) noch Kleinfläche (Z 7) ändern die Pflicht;
    es zählen nur der Tatbestand des § 5 Abs 1 Z 4 und die Fälle der Z 1, 2 und 4. -/
theorem verpachtung_pflicht_im_geltungsbereich (g : Geschaeft) (h : g.art = .verpachtung)
    (hg : (g.imGeltungsbereich && g.inlaenderOderGleichgestellt) = true) :
    genehmigungspflicht g = some ja ↔
      (g.landForstlich = true ∧ 20000 < g.flaecheM2 ∧ g.pachtdauer.mehrAls20Jahre = ja) ∧
        g.verwaltungOderVerkehr = false ∧ g.bodenreform = false ∧ g.trennstueckOderAnlage = false := by
  have hf : familienausnahme g = nein := by
    unfold familienausnahme
    rw [h]
    split <;> rfl
  rw [← verpachtung_pflicht_gdw g h]
  unfold genehmigungspflicht
  simp only [hg, ite_true, hf, Option.some.injEq]
  by_cases hk : g.flaecheM2 + g.vorerwerbeM2 ≤ 3000
  · have ht : genehmigungspflichtTatbestand g ≠ ja := by
      intro hj
      have := ((verpachtung_pflicht_gdw g h).1 hj).2.1
      omega
    revert ht
    cases genehmigungspflichtTatbestand g <;> cases ofBool (!freistellung g) <;> simp [und, nicht]
  · simp only [freistellung, kleinflaechenausnahme, hk]
    cases genehmigungspflichtTatbestand g <;> cases g.verwaltungOderVerkehr <;> cases g.bodenreform <;>
      cases g.trennstueckOderAnlage <;> decide

/-- Die aus Tatsachen entschiedenen Ausnahmen schließen die Pflicht aus (ausgewiesen). -/
theorem freistellung_schliesst_pflicht_aus (g : Geschaeft) (h : freistellung g = true)
    (hg : (g.imGeltungsbereich && g.inlaenderOderGleichgestellt) = true) : genehmigungspflicht g = some nein := by
  unfold genehmigungspflicht
  simp only [hg, ite_true, h]
  cases genehmigungspflichtTatbestand g <;> cases familienausnahme g <;> rfl

/-- § 10 geht vor (ausgewiesen, entfaltet die Definition). -/
theorem versagung_geht_vor (p : Pruefung) (h : p.versagung10 = ja) : genehmigung p = some nein := by
  unfold genehmigung
  rw [h]

/-- Sind die Merkmale des § 8 Abs 4 festgestellt und liegt kein Grund des § 10 vor, ist zu genehmigen (ausgewiesen). -/
theorem pachtfall_traegt (p : Pruefung) (h : pachtfall p = ja) (hv : p.versagung10 = nein) :
    genehmigung p = some ja := by
  unfold genehmigung
  rw [hv, h]
  cases abs1 p <;> rfl

/-- Weder Abs 1 noch Abs 4 noch ein feststehender Grund des § 10: keine Aussage (ausgewiesen). -/
theorem genehmigung_nicht_geregelt (p : Pruefung) (h1 : abs1 p = nein) (h4 : pachtfall p = nein)
    (hv : p.versagung10 ≠ ja) : genehmigung p = none := by
  unfold genehmigung
  rw [h1, h4]
  revert hv
  cases p.versagung10 <;> simp [oder]

/-- Wer nicht Landwirt ist, erfüllt Z 1 nicht (ausgewiesen). -/
theorem z1_ohne_landwirt_nein (p : Pruefung) (h : p.landwirt = nein) : abs1Z1 p = nein := by
  unfold abs1Z1
  rw [h]
  rfl

/-- **Nichtlandwirt:** Nach § 8 ist nur zu genehmigen, wenn sich kein Landwirt meldet (Abs 1 Z 2) oder der Pachtfall des
    Abs 4 vorliegt. -/
theorem nichtlandwirt_nur_ohne_interessenten (p : Pruefung) (h : p.landwirt = nein) (hg : genehmigung p = some ja) :
    p.keinLandwirtMeldet = ja ∨ pachtfall p = ja := by
  revert hg
  unfold genehmigung abs1 abs1Z2
  rw [z1_ohne_landwirt_nein p h]
  cases p.versagung10 <;> cases p.keinLandwirtMeldet <;> cases p.grundbesitzNichtWidersprochen <;>
    cases p.ordnungsgemaess <;> cases pachtfall p <;> simp [und, oder]

/-! ## Nicht-Leerheit: Beispiele auf beiden Seiten -/

/-- Eigentum an 6 000 m² zwischen Fremden. -/
def beispielKauf : Geschaeft :=
  { art := .eigentum, flaecheM2 := 6000, pachtdauer := .befristet 0 0, landForstlich := true, imGeltungsbereich := true,
    inlaenderOderGleichgestellt := true,
    nutzungBeeintraechtigt := nein, verwaltungOderVerkehr := false, bodenreform := false, trennstueckOderAnlage := false,
    verhaeltnis := .keines, vorerwerbeM2 := 0 }

/-- Übertragung an ein Kind. -/
def beispielKind : Geschaeft := { beispielKauf with verhaeltnis := .geradeLinie }

/-- Pacht unter Verwandten über 3 ha und 20 Jahre und einen Tag. -/
def beispielVerpachtungVerwandt : Geschaeft :=
  { beispielKauf with art := .verpachtung, flaecheM2 := 30000, pachtdauer := .befristet 20 1, verhaeltnis := .geradeLinie }

/-- Pacht über genau 2 ha für genau 20 Jahre. -/
def beispielPachtGrenze : Geschaeft :=
  { beispielKauf with art := .verpachtung, flaecheM2 := 20000, pachtdauer := .befristet 20 0 }

theorem beispiel_pacht_grenzen :
    genehmigungspflicht beispielPachtGrenze = some nein ∧
    genehmigungspflicht { beispielPachtGrenze with flaecheM2 := 20001 } = some nein ∧
    genehmigungspflicht { beispielPachtGrenze with pachtdauer := .befristet 20 1 } = some nein ∧
    genehmigungspflicht { beispielPachtGrenze with pachtdauer := .befristet 20 1, flaecheM2 := 20001 } = some ja ∧
    genehmigungspflicht { beispielPachtGrenze with pachtdauer := .unbefristet, flaecheM2 := 20001 } = some offen := by
  decide

theorem beispiel_verpachtung_familie : genehmigungspflicht beispielVerpachtungVerwandt = some ja := by decide

theorem beispiel_kind_frei : genehmigungspflicht beispielKind = some nein := by decide

/-- Fruchtnießung für ein Kind: ob das ein ‚Übertragen‘ ist, bleibt offen. -/
theorem beispiel_kind_fruchtniessung : genehmigungspflicht { beispielKind with art := .fruchtniessung } = some offen := by decide

/-- 3 000 m² Gesamtausmaß sind frei, 3 001 m² nicht. -/
theorem beispiel_gesamtausmass_grenze :
    genehmigungspflicht { beispielKauf with flaecheM2 := 2000, vorerwerbeM2 := 1000 } = some nein ∧
    genehmigungspflicht { beispielKauf with flaecheM2 := 2000, vorerwerbeM2 := 1001 } = some ja := by decide

/-- Genau 2 ha genügen für die wesentliche Bedeutung, genau ein Drittel nicht. -/
theorem beispiel_wesentlich :
    wesentlich 20000 59999 = true ∧ wesentlich 19999 30000 = false ∧ wesentlich 20000 60000 = false := by decide

/-- Eine Landwirtin, die die Merkmale der Z 1 erfüllt; kein Pachtfall. -/
def muster : Pruefung :=
  { versagung10 := nein, landwirt := ja, ordnungsgemaess := ja, bauernstandNichtWidersprochen := ja, grundbesitzNichtWidersprochen := ja,
    keinLandwirtMeldet := nein, zehnJahrePacht := nein, landwirtschaftlicheGrundstuecke := true, pachtflaecheM2 := 30000, betriebM2 := 60000, zusicherung := ja,
    zusicherungJahre := 10, paechterErklaert := ja }

/-- Ohne Landwirtin, mit allen Merkmalen des § 8 Abs 4. -/
def pachtVorlage : Pruefung := { muster with landwirt := nein, zehnJahrePacht := ja }

theorem beispiel_abs1_erteilt : genehmigung muster = some ja := by decide

theorem beispiel_landwirt_offen : genehmigung { muster with landwirt := offen } = some offen := by decide

/-- Widerspruch nur zum Bauernstand-Interesse: die beiden Lesarten gehen auseinander. -/
theorem beispiel_zwei_interessen : abs1Z1 { muster with bauernstandNichtWidersprochen := nein } = offen := by decide

theorem beispiel_pachtausnahme : genehmigung pachtVorlage = some ja := pachtfall_traegt _ (by decide) rfl

/-- § 10: Ist ein Versagungsgrund zu erwarten, hilft auch die erfüllte Z 1 nicht; bleibt er offen, ist es offen. -/
theorem beispiel_versagung10 :
    genehmigung { muster with versagung10 := ja } = some nein ∧
    genehmigung { pachtVorlage with versagung10 := ja } = some nein ∧
    genehmigung { muster with versagung10 := offen } = some offen := by decide

/-- Verpachteter Wald ist kein Fall des § 8 Abs 4. -/
theorem beispiel_wald : genehmigung { pachtVorlage with landwirtschaftlicheGrundstuecke := false } = none := by decide

/-- Z 2 allein: keine Landwirtin, niemand meldet sich. -/
theorem beispiel_z2 : genehmigung { muster with landwirt := nein, keinLandwirtMeldet := ja } = some ja := by decide

/-- Sonstige Überlassung hängt an der Beeinträchtigung; die Ausnahmen Z 1, 2, 4 schließen die Pflicht aus. -/
theorem beispiel_sonstige_und_freistellungen :
    genehmigungspflicht { beispielKauf with art := .sonstige } = some nein ∧
    genehmigungspflicht { beispielKauf with art := .sonstige, nutzungBeeintraechtigt := ja } = some ja ∧
    genehmigungspflicht { beispielKauf with verwaltungOderVerkehr := true } = some nein ∧
    genehmigungspflicht { beispielKauf with bodenreform := true } = some nein ∧
    genehmigungspflicht { beispielKauf with trennstueckOderAnlage := true } = some nein := by decide

/-- Für andere Ausländer gilt der Abschnitt nicht: keine Aussage. -/
theorem beispiel_auslaender : genehmigungspflicht { beispielKauf with inlaenderOderGleichgestellt := false } = none := by
  decide

/-- Neun Jahre Zusicherung genügen nicht; dann sagt § 8 nichts. -/
theorem beispiel_nicht_geregelt : genehmigung { pachtVorlage with zusicherungJahre := 9 } = none :=
  genehmigung_nicht_geregelt _ (by decide) (by decide) (by decide)

/-- Vertrag am 10. März 2027: der 10. April ist ein Samstag, ein Antrag am Freitag ist rechtzeitig. -/
theorem beispiel_antrag_freitag :
    antragsfrist { jahr := 2027, monat := 3, tag := 10 } { jahr := 2027, monat := 4, tag := 9 } = ja := by decide

/-- Am Sonntag, 11. April: offen. -/
theorem beispiel_antrag_sonntag :
    antragsfrist { jahr := 2027, monat := 3, tag := 10 } { jahr := 2027, monat := 4, tag := 11 } = offen := by decide

/-- Am 13. April: zu spät. -/
theorem beispiel_antrag_zu_spaet :
    antragsfrist { jahr := 2027, monat := 3, tag := 10 } { jahr := 2027, monat := 4, tag := 13 } = nein := by decide

/-! ## Weitere Grenzfälle und Anwendungen -/

example : genehmigungspflichtTatbestand beispielPachtGrenze ≠ ja := by
  rw [Ne, verpachtung_pflicht_gdw _ rfl]; decide
example : genehmigungspflicht { beispielKauf with verwaltungOderVerkehr := true } = some nein :=
  freistellung_schliesst_pflicht_aus _ (by decide) (by decide)
example : genehmigungspflicht beispielVerpachtungVerwandt = some ja :=
  (verpachtung_pflicht_im_geltungsbereich _ rfl rfl).2 (by decide)
example : pachtVorlage.keinLandwirtMeldet = ja ∨ pachtfall pachtVorlage = ja :=
  nichtlandwirt_nur_ohne_interessenten _ rfl beispiel_pachtausnahme
example : genehmigung { muster with versagung10 := ja } = some nein := versagung_geht_vor _ rfl
example : abs1Z1 { muster with landwirt := nein } = nein := z1_ohne_landwirt_nein _ rfl
example : genehmigungspflicht { beispielKauf with art := .bauwerk } = some ja ∧
    genehmigungspflicht { beispielKind with verhaeltnis := .ehePartner } = some nein ∧
    genehmigungspflicht { beispielKind with verhaeltnis := .seitenlinie } = some nein ∧
    genehmigungspflicht { beispielKauf with imGeltungsbereich := false } = none := by decide

end AustrianLawLean.StmkGVG.Genehmigung
