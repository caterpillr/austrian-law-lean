import AustrianLawLean.WaffG.Dokumente

/-!
# Wann besitze, erwerbe oder führe ich eine Waffe? (§§ 6, 7 WaffG)

Fassung: RIS, Waffengesetz 1996 (Gesetzesnummer `10006016`), geltende Fassung am 27. Dezember 2026. § 6 (`NOR40271897`) in Kraft ab 28. April 2026. § 7 (`NOR12066044`) in Kraft ab 1. Juli 1997.

* **Besitz:** Es genügt, die Waffe in der eigenen Gewalt zu haben, auch geborgt oder zur Aufbewahrung.
* **Kein Besitz** ist es, eine Waffe beim Verkaufsgespräch im Waffengeschäft in der Hand zu halten, und auch nicht, sie als befugter Betrieb zu reparieren.
* **Erwerb:** Wer den Besitz bekommt, erwirbt. Ein Kauf ist nicht nötig.
* **Führen:** heißt bei sich haben. Ausgenommen sind Wohnung, Betrieb und eingefriedetes Grundstück mit Zustimmung sowie der bloße Transport im geschlossenen Behältnis.

## Rechtsprechung

Gesucht in der Judikatur des OGH, des VwGH, des VfGH und der Landesverwaltungsgerichte nach §§ 6 und 7 WaffG.

* **VwGH 2005/03/0056** (Dokumentnummer `JWR_2005030056_20060328X04`): Wer seine Waffe einem Händler zur Verwahrung gibt, besitzt sie weiter, weil »jeder Besitz im zivilrechtlichen Sinn auch als waffenrechtlicher Besitz anzusehen ist«.
* **VwGH 2009/03/0051** (Dokumentnummer `JWR_2009030051_20120620X02`): Eine Waffe überlassen heißt »das Hantieren mit der Waffe ermöglichen«. Ein Vater ließ seinen zwölfjährigen Sohn mit einer Faustfeuerwaffe schießen. Dass er daneben stand, half ihm nicht.
* **VwGH Ra 2017/03/0102** (Dokumentnummer `JWR_2017030102_20171221L01`): Eine Anwaltskanzlei ist ein Betriebsraum. Ebenso die Praxis eines Psychotherapeuten (Ra 2020/03/0050, `ECLI:AT:VWGH:2020:RA2020030050.L01`) und Amtsräume eines Gerichts (Ra 2019/03/0063, `ECLI:AT:VWGH:2019:RA2019030063.L04`).
* **LVwG Niederösterreich LVwG-AV-757/001-2018** (`ECLI:AT:LVWGNI:2019:LVwG.AV.757.001.2018`): Eingefriedet ist ein Grundstück auch ohne »vollständige, künstlich geschaffene Umzäunung«. Unbefugte dürfen es aber in der Regel nicht betreten können.

## Befunde

* **Geborgt ist erworben** (`waffg_erwerb_ohne_kauf`): Ob jemand zahlt oder Eigentümer wird, spielt keine Rolle.
* **Zwei können dieselbe Waffe besitzen** (`waffg_besitz_beide`): wer sie einem Freund zum Aufheben gibt und der Freund.
* **Auch ein Pfefferspray in der Tasche wird geführt** (`waffg_fuehren_transport`): § 7 gilt für jede Waffe. Ob man dafür eine Bewilligung braucht, ist eine andere Frage; bei Pfefferspray braucht ein Erwachsener keine.
* **Der Koffer hilft nur, wenn die Schusswaffe entladen ist** und man sie wirklich nur wohin bringt (`waffg_fuehren_transport`).
* **Im Stiegenhaus müssen alle zustimmen** (`waffg_fuehren_zustimmung`, `waffg_ein_nein_genuegt`).

## Auslegung

* **Munition:** Die Ausnahmen für das Verkaufsgespräch und die Reparatur gelten nach § 6 Abs 2 nur für Waffen. Wer im Geschäft Patronen in der Hand hält, besitzt sie nach dem Wortlaut. Das Modell rechnet nur Waffen.
* **Bei sich haben:** Nach der Regierungsvorlage 1996 (ErläutRV 457 BlgNR XX. GP) am Körper oder so nahe, dass man die Waffe ‚jederzeit‘ einsetzen kann. Das ist eine Eingabe.
* **Mehrere Berechtigte:** Dieselbe Vorlage verlangt für den Hauseingang eines Mietshauses ‚die Zustimmung aller‘. Das Modell verlangt sie an jedem Ort.
* **Geschlossenes Behältnis:** Nach der Vorlage ist das auch die Originalverpackung. Versperrt muss es nach § 7 nicht sein.
* **Erwerb nach dem Verleihen:** Wer seine verliehene Waffe zurückbekommt, erwirbt sie im Modell nicht noch einmal, weil er sie die ganze Zeit besessen hat.

## Zeitlicher Bereich

* Das Modell gibt die geltende Fassung ab 28. April 2026 wieder. Bis dahin sagte § 6 nicht, was Erwerb ist, und nahm die Reparatur nicht aus. § 7 gilt so seit 1. Juli 1997.

## Nicht modelliert

* Welche Bewilligung man zum Besitzen oder Führen braucht; siehe `WaffG.Dokumente` und `WaffG.Registrierung`.
* Strengere Regeln an bestimmten Orten, etwa im Flugzeug, im Gerichtsgebäude oder nach einer Hausordnung.
* Die Ausnahmen für das Waffengewerbe bei der Beförderung (§ 47).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 6, 7 WaffG, VwGH 2005/03/0056, 2009/03/0051, Ra 2017/03/0102, LVwG NÖ AV-757/001-2018 | `waffg_besitz_beide`, `waffg_besitz`, `waffg_erwerb_ohne_kauf`, `waffg_fuehren_transport`, `waffg_fuehren_zustimmung`, `waffg_ein_nein_genuegt`, `waffg_fuehrt_wie_dokumente`

namespace AustrianLawLean.WaffG.BesitzUndFuehren

open Grundlagen.Wertung (Wertung)
open Grundlagen.Wertung.Wertung
open Grundlagen.WertungSchnittstelle

/-! ### Besitz und Erwerb (§ 6) -/

/-- Wie jemand zu einer Waffe steht. Für Munition gilt dasselbe, aber ohne die Ausnahmen für Verkaufsgespräch und Reparatur; die nennt § 6 Abs 2 nur für Waffen. -/
inductive Lage where
  /-- Hat sie nicht in der Hand und nicht in der eigenen Gewalt. -/
  | keinZugriff
  /-- Hat sie bei sich oder sonst in der eigenen Gewalt, auch nur geborgt oder zur Aufbewahrung. -/
  | innehabung
  /-- Hat sie jemand anderem zum Aufheben oder zur Reparatur gegeben und kann sie zurückverlangen. -/
  | anderemAnvertraut
  /-- Hält eine Waffe beim Verkaufsgespräch. `imGeschaeft`: im Geschäftslokal eines Waffenhändlers (§ 47 Abs 2). -/
  | verkaufsgespraech (imGeschaeft : Bool)
  /-- Hat eine fremde Waffe zur Reparatur. `gewerbe`: Es ist ein befugter Betrieb (§ 47 Abs 2). -/
  | reparatur (gewerbe : Bool)
  deriving DecidableEq, Repr

/-- § 6 Abs 2: Gilt das als Besitz?
    * @key p6/abs2 -/
def Lage.besitz : Lage → Bool
  | .keinZugriff => false
  | .innehabung => true
  | .anderemAnvertraut => true
  | .verkaufsgespraech imGeschaeft => !imGeschaeft
  | .reparatur gewerbe => !gewerbe

/-- § 6 Abs 1: Hat jemand die Waffe erworben? Das ist so, sobald er sie besitzt und vorher nicht besessen hat.
    `bezahlt` und `gehoertIhm` ändern daran nichts.
    * @key p6/abs1 -/
def erwerb (vorher nachher : Lage) (_bezahlt _gehoertIhm : Bool) : Bool := !vorher.besitz && nachher.besitz

/-! ### Führen (§ 7) -/

/-- Wo jemand die Waffe bei sich hat. -/
inductive Ort where
  /-- Wohnung oder Betrieb. `zustimmungen`: für jeden Berechtigten, ob er zustimmt. -/
  | innen (zustimmungen : List Bool)
  /-- Grundstück im Freien. `eingefriedet`: Unbefugte kommen in der Regel nicht hinein; ein lückenloser Zaun muss es nicht sein. -/
  | grundstueck (eingefriedet : Wertung) (zustimmungen : List Bool)
  /-- Straße, Wald und andere Orte. -/
  | aussen
  deriving DecidableEq, Repr

/-- § 7 Abs 2: Haben alle Berechtigten zugestimmt? -/
def alleStimmenZu (zustimmungen : List Bool) : Bool := !zustimmungen.isEmpty && zustimmungen.all id

/-- § 7 Abs 2: Nimmt der Ort vom Führen aus?
    * @key p7/abs2 -/
def Ort.ausgenommen : Ort → Wertung
  | .innen zustimmungen => ofBool (alleStimmenZu zustimmungen)
  | .grundstueck eingefriedet zustimmungen => und eingefriedet (ofBool (alleStimmenZu zustimmungen))
  | .aussen => nein

/-- Jemand hat eine Waffe dabei. -/
structure Dabei where
  /-- Am Körper oder so nahe, dass er sie jederzeit einsetzen kann. -/
  beiSich : Wertung
  ort : Ort
  /-- Es ist eine Schusswaffe und sie ist geladen. -/
  geladeneSchusswaffe : Bool
  geschlossenesBehaeltnis : Bool
  /-- Er bringt sie nur von einem Ort zum anderen. -/
  nurTransport : Wertung
  deriving DecidableEq, Repr

/-- § 7 Abs 3: Ist es bloß ein Transport?
    * @key p7/abs3 -/
def Dabei.transport (d : Dabei) : Wertung := und (ofBool (d.geschlossenesBehaeltnis && !d.geladeneSchusswaffe)) d.nurTransport

/-- § 7: Führt er die Waffe?
    * @key p7/abs1 -/
def Dabei.fuehrt (d : Dabei) : Wertung := und d.beiSich (und (nicht d.ort.ausgenommen) (nicht d.transport))

/-- Messer in der Jackentasche auf der Straße. -/
def messerInDerJacke : Dabei := { beiSich := ja, ort := .aussen, geladeneSchusswaffe := false, geschlossenesBehaeltnis := false, nurTransport := nein }

/-- Entladenes Gewehr im geschlossenen Koffer auf dem Weg zum Büchsenmacher. -/
def gewehrImKoffer : Dabei := { messerInDerJacke with geschlossenesBehaeltnis := true, nurTransport := ja }

/-! ### Sätze -/

/-- Befund: Wer seine Waffe jemandem zum Aufheben gibt, besitzt sie weiter. Der andere besitzt sie dann auch, außer er repariert sie als befugter Betrieb. -/
theorem waffg_besitz_beide :
    Lage.anderemAnvertraut.besitz = true ∧ Lage.innehabung.besitz = true ∧ (Lage.reparatur true).besitz = false ∧ (Lage.reparatur false).besitz = true ∧
    erwerb .anderemAnvertraut .innehabung false true = false := by
  decide

/-- Befund: Auch wer eine Waffe nur borgt oder für jemanden aufhebt, besitzt sie. Beim Händler in die Hand nehmen ist kein Besitz, bei einem Verkauf unter Privaten schon. -/
theorem waffg_besitz :
    Lage.innehabung.besitz = true ∧ (Lage.verkaufsgespraech true).besitz = false ∧ (Lage.verkaufsgespraech false).besitz = true ∧
    (Lage.reparatur true).besitz = false ∧ (Lage.reparatur false).besitz = true ∧ Lage.keinZugriff.besitz = false := by
  decide

/-- Befund: Geborgt ist erworben. Ob jemand zahlt oder Eigentümer wird, spielt keine Rolle. -/
theorem waffg_erwerb_ohne_kauf (bezahlt gehoertIhm : Bool) :
    erwerb .keinZugriff .innehabung bezahlt gehoertIhm = true ∧ erwerb .innehabung .innehabung bezahlt gehoertIhm = false ∧ erwerb .keinZugriff (.reparatur true) bezahlt gehoertIhm = false ∧
    erwerb .keinZugriff .keinZugriff bezahlt gehoertIhm = false := by
  cases bezahlt <;> cases gehoertIhm <;> decide

/-- Befund: Jede Waffe wird geführt, nicht nur eine Schusswaffe. Wer sie nur im Koffer transportiert, führt sie nicht. Ist sie geladen, hilft der Koffer nicht. -/
theorem waffg_fuehren_transport :
    messerInDerJacke.fuehrt = ja ∧ gewehrImKoffer.fuehrt = nein ∧ { gewehrImKoffer with geladeneSchusswaffe := true }.fuehrt = ja ∧
    { gewehrImKoffer with geschlossenesBehaeltnis := false }.fuehrt = ja ∧ { gewehrImKoffer with nurTransport := nein }.fuehrt = ja ∧ { gewehrImKoffer with nurTransport := offen }.fuehrt = offen ∧
    { messerInDerJacke with beiSich := nein }.fuehrt = nein := by
  decide

/-- Befund: Im Stiegenhaus mit mehreren Parteien müssen alle zustimmen. In der eigenen Wohnung reicht die Zustimmung des einzigen Berechtigten. -/
theorem waffg_fuehren_zustimmung :
    { messerInDerJacke with ort := .innen [true] }.fuehrt = nein ∧ { messerInDerJacke with ort := .innen [true, true] }.fuehrt = nein ∧
    { messerInDerJacke with ort := .innen [true, false] }.fuehrt = ja ∧ { messerInDerJacke with ort := .innen [] }.fuehrt = ja ∧
    { messerInDerJacke with ort := .grundstueck ja [true] }.fuehrt = nein ∧ { messerInDerJacke with ort := .grundstueck nein [true] }.fuehrt = ja ∧
    { messerInDerJacke with ort := .grundstueck offen [true] }.fuehrt = offen ∧ { messerInDerJacke with ort := .grundstueck ja [false] }.fuehrt = ja := by
  decide

/-- Sagt ein Berechtigter Nein, führt der Betroffene die Waffe dort, egal wie viele andere zustimmen. -/
theorem waffg_ein_nein_genuegt (zustimmungen : List Bool) (eingefriedet : Wertung) (h : false ∈ zustimmungen) :
    (Ort.innen zustimmungen).ausgenommen = nein ∧ (Ort.grundstueck eingefriedet zustimmungen).ausgenommen = nein := by
  have h1 : alleStimmenZu zustimmungen = false := by
    simp only [alleStimmenZu, Bool.and_eq_false_iff]
    right
    exact List.all_eq_false.mpr ⟨false, h, by decide⟩
  constructor
  · simp [Ort.ausgenommen, h1, ofBool]
  · cases eingefriedet <;> simp [Ort.ausgenommen, h1, ofBool, und]

/-- Bei klaren Tatsachen rechnet das Modell wie `Dokumente.fuehrt`. -/
theorem waffg_fuehrt_wie_dokumente (beiSich zustimmung schusswaffe geladen behaeltnis transport : Bool) :
    ({ beiSich := ofBool beiSich, ort := if zustimmung then .innen [true] else .aussen, geladeneSchusswaffe := schusswaffe && geladen, geschlossenesBehaeltnis := behaeltnis, nurTransport := ofBool transport } : Dabei).fuehrt =
      ofBool (Dokumente.fuehrt { beiSich := beiSich, innerhalbMitZustimmung := zustimmung, schusswaffe := schusswaffe, geladen := geladen, geschlossenesBehaeltnis := behaeltnis, nurTransportzweck := transport }) := by
  cases beiSich <;> cases zustimmung <;> cases schusswaffe <;> cases geladen <;> cases behaeltnis <;> cases transport <;> decide

end AustrianLawLean.WaffG.BesitzUndFuehren
