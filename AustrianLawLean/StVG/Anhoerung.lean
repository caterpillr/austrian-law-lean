import AustrianLawLean.StVG.PflichtenGefangener
import AustrianLawLean.StVG.Strafzeit
import AustrianLawLean.Grundlagen.Fristende

/-!
# Anhörung vor der bedingten Entlassung und Neufestsetzung ihres Zeitpunkts (§§ 152a, 152b StVG)

Fassung: RIS, geltende Fassung vom 23. Dezember 2026, CC BY 4.0, StVG (Gesetzesnummer `10002135`): § 152a (`NOR40269743`), § 152b (`NOR40269753`).

§ 152a Abs 1 (Videoanhörung) und § 152b gelten seit 1. Jänner 2026 (§ 181 Abs 33); der ältere § 152a (`NOR40114294`) ist ab 1. Jänner 2011 gelesen. Davor gibt das Modul keine Antwort. Bei Freiheitsstrafen bis 18 Monate galt bis 31. Dezember 2025 § 153 alter Fassung (§§ 147 bis 152); seit 1. Jänner 2026 nennt § 153 Abs 1 die §§ 147 bis 152b.

Zitate:
* **§ 152a StVG:**
  * § 152a Abs 1 Satz 1: „Vor der Entscheidung hat das Gericht den Strafgefangenen zu hören, es sei denn, daß eine solche Anhörung nach den Umständen des Falles nicht erforderlich erscheint.“
  * § 152a Abs 1 Satz 2: „Beantragt der Strafgefangene zum Zwecke einer bedingten Entlassung zum ersten Mal selbst seine Anhörung, so darf diese nur unterbleiben, wenn das Gericht die Entlassung bewilligt.“
  * § 152a Abs 1 Satz 3: „Im Fall seiner Anhörung ist dem Strafgefangenen womöglich auch die Entscheidung durch das Gericht mündlich zu verkünden.“
  * § 152a Abs 1 Satz 4: „Die Anhörung ist unter Verwendung technischer Einrichtungen zur Wort- und Bildübertragung durchzuführen, sofern keine besonderen Gründe vorliegen, die eine Vorführung vor das zuständige Gericht unbedingt erforderlich machen.“
  * § 152a Abs 2: „Soweit es zur Vorhersage über das künftige Verhalten des Verurteilten zweckmäßig erscheint, hat das Gericht hiezu geeignete Auskunftspersonen wie den Anstaltsleiter oder einen von diesem dazu besonders bestellten Strafvollzugsbediensteten und andere im Strafvollzug oder in der Bewährungshilfe tätige Personen sowie erforderlichenfalls auch einen ärztlichen, psychotherapeutischen oder psychologischen Sachverständigen zu hören.“
  * § 152a Abs 3 Satz 1: „Meldet im Falle der mündlichen Verkündung der Entscheidung der Verurteilte oder die Staatsanwaltschaft, sofern sie bei der Verkündung vertreten war, binnen drei Tagen nach der Verkündung eine Beschwerde an, so ist dem Beschwerdeführer und auf Verlangen des Verurteilten dessen Verteidiger eine Abschrift des Beschlusses zuzustellen.“
  * § 152a Abs 3 Satz 2: „In diesem Fall kann er die Beschwerde binnen vierzehn Tagen nach Zustellung näher ausführen.“
  * § 152a Abs 3 Satz 3: „Verzichten die Staatsanwaltschaft und der Verurteilte auf Rechtsmittel gegen den Beschluß oder melden sie innerhalb der hiefür offenstehenden Frist kein Rechtsmittel an, so können das Protokoll über die Vernehmungen nach Abs. 1 und 2 und die Ausfertigung des Beschlusses durch einen vom Vorsitzenden und vom Schriftführer zu unterschreibenden Vermerk ersetzt werden, der die Namen der vernommenen und bei der Vernehmung anwesenden Personen sowie in Schlagworten die für die Entscheidung maßgebenden Umstände zu enthalten hat.“
* **§ 152b StVG:**
  * § 152b: „Kehrt ein Strafgefangener nach Bewilligung der bedingten Entlassung nicht rechtzeitig von einem Ausgang oder einer Unterbrechung zurück oder flüchtet er in diesem Zeitraum, so hat das Gericht über die Nichteinrechnung dieser Zeiten zu entscheiden und den Zeitpunkt der bedingten Entlassung neu festzusetzen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 23. Dezember 2026 (RIS, Justiz, mit Text): § 152a 8 Treffer (alle unten). VwGH 0 Treffer; VfGH 2 Rechtssätze (G83/2021, G659/2015). § 152b 0 Treffer.
* **§ 152a, OGH RS0131225:** »§ 152a StVG gilt nur für den Vollzug von Freiheitsstrafen, deren Strafzeit 18 Monate übersteigt.« Erging 2017 zum älteren § 153; seit 1. Jänner 2026 nennt § 153 Abs 1 auch § 152a. Die Rechtsprechung dazu ist nicht abgefragt.
* **§ 152a, OLG Wien RW0000812:** wie RS0131225 (älterer Wortlaut). **OLG Graz RG0000099** sagte 2013 das Gegenteil (zum älteren Wortlaut) und ist durch den OGH überholt.
* **§ 156b Abs 4, OGH RS0131226:** Für den Hausarrest ist § 152a nur bei Gesamtstrafzeit über 18 Monaten anzuwenden (zum älteren Wortlaut; siehe `StVG.Hausarrest`).
* **§ 152a Abs 3, OGH RS0111874:** Wird die dreitägige Anmeldefrist versäumt, erwächst der mündlich verkündete Beschluss für die anwesenden Parteien in Rechtskraft. Der OGH wendet sich ausdrücklich gegen OLG Wien RW0000208.
* **§ 152a Abs 3, OLG Wien RW0000208:** nahm an, dass daneben die 14-Tage-Frist offen bleibt (zu § 17 Abs 4, den es heute nicht gibt); vom OGH (RS0111874) verworfen.
* **OLG Graz RG0000061:** Ein nach Verkündung und Rechtsmittelbelehrung ohne Verteidiger abgegebener Verzicht ist wirksam (nicht gerechnet).
* **OGH RS0113147:** Kein Rechtsmittel des Gefangenen gegen die Sachverständigengebühren, weil ihn keine Kostenersatzpflicht trifft (nicht gerechnet).
* **§ 152a, VfGH G83/2021:** Art 6 EMRK ist auf das Verfahren über die bedingte Entlassung nicht anwendbar; keine Aufhebung.

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **Anmeldung der Beschwerde (Abs 3 Satz 1):** Die Frist von drei Tagen wird nach § 84 Abs 1 Z 5 StPO gerechnet, weil § 17 Abs 1 Z 3 StVG die StPO sinngemäß anordnet (Annahme); ein Ende an Samstag, Sonntag, Feiertag oder Karfreitag rückt auf den nächsten Werktag.
* **Beschwerdeausführung:** Die 14 Tage laufen ab Zustellung der Abschrift.

## Befunde

* **Erster eigener Antrag (`stvgAnhoerungErsterAntrag`):** Unterbleiben darf die Anhörung dann nur, wenn das Gericht die Entlassung bewilligt; ist das noch offen, besteht die Pflicht oder ist offen, nie ‚nein‘.
* **Rechtskraft nach drei Tagen (`stvgAnmeldefristGrenzen`):** nach RS0111874 für die bei der Verkündung Anwesenden.

**Annahmen:** Tatfragen und die noch offene Bewilligung sind Eingaben. Für § 152a ohne eigenen Stichtag-Teil gilt der Wortlaut ab 2011. ‚Ausgeschlossen‘ gibt das Modul nur aus, wo der Text verbietet oder begrenzt; ordnet ein Satz etwas nur an oder räumt er es ein, ist der andere Fall ‚nicht geregelt‘.

## Nicht modelliert

* Die Zuständigkeit des Senats oder des Vorsitzenden (§ 18c, `StVG.VollzugsgerichtSenat`), die Beschwerde selbst (§ 17 Abs 1, `StVG.Vollzugsgericht`) und der Rechtsmittelverzicht.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 152a, 152b StVG (Anhörung, Anmeldung der Beschwerde, Neufestsetzung), OGH RS0111874, RS0131225 | `stvgAnhoerungErsterAntrag`, `stvgAnmeldefristGrenzen`, `stvgNeufestsetzung`

namespace AustrianLawLean.StVG.Anhoerung

open AustrianLawLean.Grundlagen
open AustrianLawLean.AVG.Fristen (Tag)
open AustrianLawLean.Grundlagen.Fristende
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.StVG.PflichtenGefangener (Folge)
open AustrianLawLean.StVG.Geltung
open AustrianLawLean.StVG.Strafzeit (Strafzeit)

/-- Die älteste gelesene Fassung des § 152a. -/
def standP152a : Datum := ⟨2011, 1, 1⟩

/-- Seit dem 1. Jänner 2026 gelten der neue § 152a Abs 1 und § 152b. -/
def novelle2026a : Datum := ⟨2026, 1, 1⟩

/-- Gilt § 152a für diese Strafzeit? Über 18 Monate unmittelbar; darunter dem Sinne nach (§ 153 Abs 1) seit 1. Jänner 2026, davor nach RS0131225 nicht. Vor 2011: keine Antwort. -/
def p152aGilt (tag : Datum) (strafzeit : Strafzeit) : Option Folge :=
  (fassungAb standP152a novelle2026a tag).map fun f =>
    if strafzeit.uebersteigt 18 then .besteht
    else match f with
      | .alt => .ausgeschlossen
      | .neu => .besteht

/-- § 152a Abs 1 Satz 1 und 2: Pflicht zur Anhörung. Sie entfällt nur, wenn die Anhörung nach den Umständen nicht erforderlich erscheint; beim ersten selbst gestellten Antrag
    auf Anhörung nur, wenn das Gericht außerdem die Entlassung bewilligt.
@key p152a/abs1/satz1
@key p152a/abs1/satz2 -/
def anhoerungPflicht (erstmaligSelbstBeantragt : Bool) (nichtErforderlich entlassungWirdBewilligt : Wertung) : Folge :=
  if erstmaligSelbstBeantragt then Folge.angeordnet (Wertung.nicht (Wertung.und nichtErforderlich entlassungWirdBewilligt))
  else Folge.angeordnet (Wertung.nicht nichtErforderlich)

/-- § 152a Abs 1 Satz 3: Nach einer Anhörung ist womöglich auch die Entscheidung mündlich zu verkünden.
@key p152a/abs1/satz3 -/
def muendlichVerkuenden (angehoert : Bool) (moeglich : Wertung) : Folge := Folge.angeordnet (Wertung.und (Wertung.ofBool angehoert) moeglich)

/-- § 152a Abs 1 Satz 4 (seit 1. Jänner 2026): Anhörung per Video, außer besondere Gründe machen die Vorführung unbedingt erforderlich. Davor gab es den Satz nicht.
@key p152a/abs1/satz4 -/
def anhoerungPerVideo (tag : Datum) (vorfuehrungUnbedingtErforderlich : Wertung) : Option Folge :=
  (fassungAb standP152a novelle2026a tag).map fun f =>
    match f with
    | .alt => .nichtGeregelt
    | .neu => Folge.angeordnet (Wertung.nicht vorfuehrungUnbedingtErforderlich)

/-- § 152a Abs 2: Geeignete Auskunftspersonen hören, soweit es für die Prognose zweckmäßig erscheint.
@key p152a/abs2 -/
def auskunftspersonenHoeren (zweckmaessig : Wertung) : Folge := Folge.angeordnet zweckmaessig

/-- § 152a Abs 2 aE: Erforderlichenfalls auch Sachverständige hören.
@key p152a/abs2 -/
def sachverstaendigeHoeren (zweckmaessig erforderlich : Wertung) : Folge := Folge.angeordnet (Wertung.und zweckmaessig erforderlich)

/-! ## Abs 3: Beschwerde nach mündlicher Verkündung -/

/-- Wer eine Beschwerde anmeldet. -/
inductive Anmelder where
  | verurteilter
  /-- Staatsanwaltschaft, die bei der Verkündung vertreten war. -/
  | staatsanwaltschaftVertreten
  /-- Staatsanwaltschaft, die nicht vertreten war. -/
  | staatsanwaltschaftNichtVertreten
  deriving DecidableEq, Repr

/-- Das Ende der dreitägigen Anmeldefrist: drei Tage nach der Verkündung, nach § 84 Abs 1 StPO verschoben (Annahme). -/
def anmeldefristEnde (k : Fristkalender) (verkuendung : Datum) : Option Tag :=
  if !tageRechenbar [verkuendung] then none else some (Regel.zpo126.verschiebe k true (Datum.toTag verkuendung + 3))

/-- § 152a Abs 3 Satz 1: Nach rechtzeitiger Anmeldung ist dem Beschwerdeführer (und auf Verlangen des Verurteilten dem Verteidiger) eine Abschrift zuzustellen.
@key p152a/abs3/satz1 -/
def abschriftZustellen (k : Fristkalender) (wer : Anmelder) (verkuendung anmeldung : Datum) : Option Folge :=
  if !tageRechenbar [anmeldung] then none
  else (anmeldefristEnde k verkuendung).map fun ende =>
    if wer == .staatsanwaltschaftNichtVertreten then .nichtGeregelt
    else Folge.angeordnet (Wertung.ofBool (decide (Datum.toTag anmeldung ≤ ende)))

/-- § 152a Abs 3 Satz 1: An den Verteidiger nur auf Verlangen des Verurteilten.
@key p152a/abs3/satz1 -/
def abschriftAnVerteidiger (angemeldet verlangtVomVerurteilten : Bool) : Folge := Folge.angeordnet (Wertung.ofBool (angemeldet && verlangtVomVerurteilten))

/-- § 152a Abs 3 Satz 2: Nach rechtzeitiger Anmeldung kann die Beschwerde binnen 14 Tagen nach Zustellung näher ausgeführt werden.
@key p152a/abs3/satz2 -/
def ausfuehrungRechtzeitig (k : Fristkalender) (angemeldet : Bool) (zustellung ausfuehrung : Datum) : Option Folge :=
  if !tageRechenbar [zustellung, ausfuehrung] then none
  else some (
    if !angemeldet then .nichtGeregelt
    else Folge.wenn (Wertung.ofBool (decide (Datum.toTag ausfuehrung ≤ Regel.zpo126.verschiebe k true (Datum.toTag zustellung + 14)))))

/-- § 152a Abs 3 Satz 3: Verzichten Staatsanwaltschaft und Verurteilter oder meldet keiner innerhalb der Frist ein Rechtsmittel an, dürfen Protokoll und Ausfertigung durch
    einen Vermerk ersetzt werden.
@key p152a/abs3/satz3 -/
def vermerkStattProtokoll (beideVerzichten keineAnmeldungInDerFrist : Bool) : Folge :=
  Folge.angeordnet (Wertung.ofBool (beideVerzichten || keineAnmeldungInDerFrist))

/-- Rechtskraft nach Fristablauf für die bei der Verkündung Anwesenden (RS0111874, Lesart der Rechtsprechung): ohne rechtzeitige Anmeldung nach Ablauf der drei Tage.
    `anmeldung`: Tag der Anmeldung, falls erfolgt. -/
def rechtskraftNachFristablauf (k : Fristkalender) (verkuendung tag : Datum) (beiVerkuendungAnwesend : Bool) (anmeldung : Option Datum) : Option Folge :=
  if !tageRechenbar (tag :: anmeldung.toList) then none
  else (anmeldefristEnde k verkuendung).map fun ende =>
  let angemeldet := match anmeldung with
    | some a => decide (Datum.toTag a ≤ ende)
    | none => false
  if !beiVerkuendungAnwesend then .nichtGeregelt
  else Folge.wenn (Wertung.ofBool (!angemeldet && decide (ende < Datum.toTag tag)))

/-! ## § 152b -/

/-- § 152b (seit 1. Jänner 2026): Kehrt der Gefangene nach Bewilligung der bedingten Entlassung nicht rechtzeitig von Ausgang oder Unterbrechung zurück oder flüchtet er, hat
    das Gericht über die Nichteinrechnung zu entscheiden und den Entlassungszeitpunkt neu festzusetzen. Davor gab es die Bestimmung nicht.
@key p152b/t1 -/
def neufestsetzung (tag : Datum) (bewilligt nichtRechtzeitigZurueck gefluechtet : Bool) : Option Folge :=
  (fassungAb standP152a novelle2026a tag).map fun f =>
    match f with
    | .alt => .nichtGeregelt
    | .neu => Folge.angeordnet (Wertung.ofBool (bewilligt && (nichtRechtzeitigZurueck || gefluechtet)))

/-! ## Grenzfälle -/

/-- Geltung: 18 Monate und darunter. -/
theorem stvgAnhoerungGeltung :
    p152aGilt ⟨2026, 1, 1⟩ ⟨18, 0⟩ = some .besteht ∧ p152aGilt ⟨2025, 12, 31⟩ ⟨18, 0⟩ = some .ausgeschlossen
      ∧ p152aGilt ⟨2025, 12, 31⟩ ⟨18, 1⟩ = some .besteht ∧ p152aGilt ⟨2011, 1, 1⟩ ⟨24, 0⟩ = some .besteht
      ∧ p152aGilt ⟨2010, 12, 31⟩ ⟨24, 0⟩ = none := by decide

/-- Anhörungspflicht: beim ersten eigenen Antrag nur, wenn auch bewilligt wird. -/
theorem stvgAnhoerungErsterAntrag :
    anhoerungPflicht true .ja .ja = .nichtGeregelt ∧ anhoerungPflicht true .ja .nein = .besteht ∧ anhoerungPflicht true .ja .offen = .offen
      ∧ anhoerungPflicht true .nein .ja = .besteht ∧ anhoerungPflicht true .nein .offen = .besteht
      ∧ anhoerungPflicht false .ja .nein = .nichtGeregelt ∧ anhoerungPflicht false .nein .ja = .besteht ∧ anhoerungPflicht false .offen .ja = .offen
      ∧ muendlichVerkuenden true .ja = .besteht ∧ muendlichVerkuenden false .ja = .nichtGeregelt ∧ muendlichVerkuenden true .nein = .nichtGeregelt
      ∧ anhoerungPerVideo ⟨2026, 1, 1⟩ .nein = some .besteht ∧ anhoerungPerVideo ⟨2026, 1, 1⟩ .ja = some .nichtGeregelt
      ∧ anhoerungPerVideo ⟨2025, 12, 31⟩ .nein = some .nichtGeregelt ∧ anhoerungPerVideo ⟨2010, 12, 31⟩ .nein = none
      ∧ auskunftspersonenHoeren .ja = .besteht ∧ auskunftspersonenHoeren .nein = .nichtGeregelt
      ∧ sachverstaendigeHoeren .ja .ja = .besteht ∧ sachverstaendigeHoeren .ja .nein = .nichtGeregelt
      ∧ sachverstaendigeHoeren .nein .ja = .nichtGeregelt := by decide

/-- Verkündung am Mittwoch, 2. Dezember 2026: drei Tage enden am Samstag, 5. Dezember; verschoben auf Montag, 7. Dezember. -/
theorem stvgAnmeldefristGrenzen :
    abschriftZustellen kalender2026 .verurteilter ⟨2026, 12, 2⟩ ⟨2026, 12, 7⟩ = some .besteht
      ∧ abschriftZustellen kalender2026 .verurteilter ⟨2026, 12, 2⟩ ⟨2026, 12, 9⟩ = some .nichtGeregelt
      ∧ abschriftZustellen kalender2026 .staatsanwaltschaftVertreten ⟨2026, 12, 2⟩ ⟨2026, 12, 3⟩ = some .besteht
      ∧ abschriftZustellen kalender2026 .staatsanwaltschaftNichtVertreten ⟨2026, 12, 2⟩ ⟨2026, 12, 3⟩ = some .nichtGeregelt
      ∧ abschriftAnVerteidiger true true = .besteht ∧ abschriftAnVerteidiger true false = .nichtGeregelt ∧ abschriftAnVerteidiger false true = .nichtGeregelt
      ∧ ausfuehrungRechtzeitig kalender2026 true ⟨2026, 12, 9⟩ ⟨2026, 12, 23⟩ = some .besteht
      ∧ ausfuehrungRechtzeitig kalender2026 true ⟨2026, 12, 9⟩ ⟨2026, 12, 24⟩ = some .ausgeschlossen
      ∧ ausfuehrungRechtzeitig kalender2026 false ⟨2026, 12, 9⟩ ⟨2026, 12, 10⟩ = some .nichtGeregelt := by decide

/-- Rechtskraft nach RS0111874 und Vermerk. -/
theorem stvgRechtskraftNachVerkuendung :
    rechtskraftNachFristablauf kalender2026 ⟨2026, 12, 2⟩ ⟨2026, 12, 7⟩ true none = some .ausgeschlossen
      ∧ rechtskraftNachFristablauf kalender2026 ⟨2026, 12, 2⟩ ⟨2026, 12, 9⟩ true none = some .besteht
      ∧ rechtskraftNachFristablauf kalender2026 ⟨2026, 12, 2⟩ ⟨2026, 12, 9⟩ false none = some .nichtGeregelt
      ∧ rechtskraftNachFristablauf kalender2026 ⟨2026, 12, 2⟩ ⟨2026, 12, 9⟩ true (some ⟨2026, 12, 7⟩) = some .ausgeschlossen
      ∧ rechtskraftNachFristablauf kalender2026 ⟨2026, 12, 2⟩ ⟨2026, 12, 11⟩ true (some ⟨2026, 12, 9⟩) = some .besteht
      ∧ vermerkStattProtokoll true false = .besteht ∧ vermerkStattProtokoll false true = .besteht
      ∧ vermerkStattProtokoll false false = .nichtGeregelt := by decide

/-- § 152b: Bewilligung und Säumnis; Stichtag 2026. -/
theorem stvgNeufestsetzung :
    neufestsetzung ⟨2026, 1, 1⟩ true true false = some .besteht ∧ neufestsetzung ⟨2026, 1, 1⟩ true false true = some .besteht
      ∧ neufestsetzung ⟨2026, 1, 1⟩ true false false = some .nichtGeregelt ∧ neufestsetzung ⟨2026, 1, 1⟩ false true true = some .nichtGeregelt
      ∧ neufestsetzung ⟨2025, 12, 31⟩ true true true = some .nichtGeregelt ∧ neufestsetzung ⟨2010, 12, 31⟩ true true true = none := by decide

/-- Drei Tage ohne Verschiebung und ein Fristende am Karfreitag (3. April 2026). -/
theorem stvgAnmeldefristKarfreitag :
    abschriftZustellen kalender2026 .verurteilter ⟨2026, 12, 14⟩ ⟨2026, 12, 17⟩ = some .besteht
      ∧ abschriftZustellen kalender2026 .verurteilter ⟨2026, 12, 14⟩ ⟨2026, 12, 18⟩ = some .nichtGeregelt
      ∧ abschriftZustellen kalender2026 .verurteilter ⟨2026, 3, 31⟩ ⟨2026, 4, 7⟩ = some .besteht
      ∧ ausfuehrungRechtzeitig kalender2026 true ⟨2026, 3, 20⟩ ⟨2026, 4, 7⟩ = some .besteht := by decide

/-- Vor dem 1. Jänner 2000 keine Antwort. -/
theorem stvgAnmeldefristVorZweitausend :
    anmeldefristEnde kalender2026 ⟨1999, 12, 31⟩ = none
      ∧ abschriftZustellen kalender2026 .verurteilter ⟨1999, 12, 31⟩ ⟨2000, 1, 5⟩ = none
      ∧ abschriftZustellen kalender2026 .verurteilter ⟨2000, 1, 3⟩ ⟨1999, 12, 31⟩ = none
      ∧ abschriftZustellen kalender2026 .verurteilter ⟨2000, 1, 1⟩ ⟨2000, 1, 3⟩ = some .besteht
      ∧ ausfuehrungRechtzeitig kalender2026 true ⟨1999, 12, 31⟩ ⟨2000, 1, 5⟩ = none
      ∧ ausfuehrungRechtzeitig kalender2026 true ⟨2000, 1, 5⟩ ⟨1999, 12, 31⟩ = none
      ∧ rechtskraftNachFristablauf kalender2026 ⟨1999, 12, 31⟩ ⟨2000, 1, 9⟩ true none = none
      ∧ rechtskraftNachFristablauf kalender2026 ⟨2000, 1, 1⟩ ⟨1999, 12, 31⟩ true none = none
      ∧ rechtskraftNachFristablauf kalender2026 ⟨2000, 1, 1⟩ ⟨2000, 1, 9⟩ true (some ⟨1999, 12, 31⟩) = none := by decide

end AustrianLawLean.StVG.Anhoerung
