import AustrianLawLean.BDG.Aufloesung
import AustrianLawLean.VBG.Beendigung
import AustrianLawLean.VBG.Dienstvertrag

/-!
# Vertragsbedienstete des Bundes: Ende des Dienstverhältnisses, Zeugnis, Sonderurlaub, Entlassung, Austritt, Sonderverträge (§§ 30, 31, 33a, 34, 36 VBG)

Fassung: RIS, geltende Fassung am 1. Jänner 2027, CC BY 4.0. Vertragsbedienstetengesetz 1948 (VBG, Gesetzesnummer `10008115`),
§ 30 (`NOR40212494`), § 31 (`NOR12094513`), § 33a (`NOR40125761`), § 34 (`NOR40249706`), § 36 (`NOR40274522`).
Personenkreis: Vertragsbedienstete des Bundes. Nicht Beamtinnen und Beamte, nicht Landes- und Gemeindebedienstete.

Ergänzend gelesen: § 17 Abs 3 VBG (`NOR40133904`).

Zitate:
* **§ 30 Abs 1 Z 8 und 9 VBG:** „– wenn das Dienstverhältnis auf bestimmte Zeit eingegangen worden ist – mit dem Ablauf der Zeit, für die es eingegangen wurde, oder mit dem Abschluß der Arbeit, auf die es abgestellt war, oder“
  und „– wenn das Dienstverhältnis auf unbestimmte Zeit eingegangen worden ist – durch Kündigung mit Ablauf der Kündigungsfrist.“
* **§ 30 Abs 2 VBG:** „Ein Dienstverhältnis auf Probe kann von jedem Vertragsteil jederzeit gelöst werden.“
* **§ 30 Abs 3 VBG:** „Eine entgegen den Vorschriften des § 32 ausgesprochene Kündigung ist rechtsunwirksam. Eine entgegen den Vorschriften des § 34 ausgesprochene Entlassung gilt als Kündigung, wenn der angeführte Auflösungsgrund einen Kündigungsgrund im Sinne des § 32 Abs. 2 oder 4 darstellt; liegt auch kein Kündigungsgrund vor, so ist die ausgesprochene Entlassung rechtsunwirksam.“
* **§ 30 Abs 4 VBG:** „In den Fällen des Abs. 3 ist § 17 Abs. 3 zweiter und dritter Satz sinngemäß anzuwenden.“
* **§ 17 Abs 3 Satz 2 und 3 VBG:** „Wenn jedoch den Dienstgeber ein Verschulden an dem vorzeitigen Austritt des Vertragsbediensteten trifft, so behält dieser seine vertragsmäßigen Ansprüche auf das Monatsentgelt für den Zeitraum, der bis zur Beendigung des Dienstverhältnisses durch Ablauf der bestimmten Vertragszeit oder durch ordnungsmäßige Kündigung durch den Dienstgeber hätte verstreichen müssen, unter Einrechnung dessen, was er durch anderweitige Verwendung erworben hat. Für die ersten drei Monate dieses Zeitraumes hat die Einrechnung zu unterbleiben.“
* **§ 31 VBG:** „Beim Ausscheiden aus dem Dienstverhältnis ist dem Vertragsbediensteten ein schriftliches Zeugnis über die Dauer und die Art seiner Dienstleistung auszustellen.“
* **§ 33a Abs 1 VBG:** „Bei Kündigung durch den Dienstgeber ist dem Vertragsbediensteten auf sein Ansuchen während der Kündigungsfrist ein Sonderurlaub im Ausmaß von wöchentlich mindestens einem Fünftel der regelmäßigen Wochendienstzeit zu gewähren.“
* **§ 34 Abs 1 VBG:** „Das Dienstverhältnis kann, wenn es für bestimmte Zeit eingegangen wurde (§ 4 Abs. 3), vor Ablauf dieser Zeit, sonst aber ohne Einhaltung einer Kündigungsfrist von jedem Teil aus wichtigen Gründen gelöst werden.“
* **§ 34 Abs 2a Satz 1 VBG:** „Eine Vertragsbedienstete oder ein Vertragsbediensteter darf nicht aufgrund der in § 32 Abs. 7 aufgezählten Gründe entlassen werden.“
* **§ 34 Abs 3 Schlussteil VBG:** „so gilt das Dienstverhältnis mit dem Zeitpunkt des Eintritts der Rechtskraft des strafgerichtlichen Urteils als aufgelöst, sofern es nicht bereits nach Abs. 2 vorzeitig aufgelöst wurde. Dies ist für aus der Auflösung des Dienstverhältnisses resultierende Ansprüche einer Entlassung gemäß Abs. 2 gleichzuhalten.“
* **§ 34 Abs 5 VBG:** „Ein wichtiger Grund, der den Dienstnehmer zur vorzeitigen Auflösung des Dienstverhältnisses (Austritt) berechtigt, liegt insbesondere vor, wenn der Vertragsbedienstete zur Dienstleistung unfähig wird oder die Dienstleistung ohne Schaden für seine Gesundheit nicht mehr fortsetzen kann.“
* **§ 36 Abs 1 VBG:** „In Ausnahmefällen können im Dienstvertrag Regelungen getroffen werden, die von diesem Bundesgesetz abweichen. Solche Dienstverträge sind als Sonderverträge zu bezeichnen und bedürfen der Genehmigung der Bundeskanzlerin oder des Bundeskanzlers.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur "VBG §30"` (9 Treffer), `§30a` (0), `§31` (1), `§33a` (2), `§34` (33), `§36` (36), jeweils nur
Justiz und nur Rechtssätze zur Norm; bei §§ 34 und 36 die ersten zehn gelesen. VwGH und VfGH nicht abgefragt.

* **OGH RS0082106 (4 Ob 12/84 u. a.), zu § 30 Abs 3:** »Die Umdeutung einer Entlassung in eine Kündigung (§ 30 Abs 3 VBG) ist allerdings bei einem auf bestimmte Zeit eingegangenen Arbeitsverhältnis eines Vertragsbediensteten schon deshalb ausgeschlossen, weil § 30 Abs 1 Satz 2 VBG die Vertragsauflösung durch Kündigung (§ 32 VBG) nur bei unbefristeten Arbeitsverhältnissen zuläßt.« Im Modell: befristet ohne vereinbarte Kündigungsmöglichkeit ist die Entlassung ohne Grund unwirksam.
* **OGH RS0082109 (4 Ob 101/63), zu § 36:** Zulässigkeit einer Sondervereinbarung, »wonach ein auf bestimmte Zeit eingegangenes Dienstverhältnis vorzeitig durch Kündigung gelöst werden kann« (Eingabe `kuendbarVereinbart`). Ob dann auch umgedeutet wird, ist nicht entschieden (offen).
* **OGH RS0082120 (4 Ob 6/66 u. a.), zu § 30 Abs 3:** Es kommt nicht darauf an, ob der Entlassungsgrund einem „kongruenten“ Kündigungsgrund entspricht, sondern nur, ob der geltend gemachte Auflösungsgrund einen Kündigungsgrund nach § 32 Abs 2 darstellt. Die Wertung `kuendigungsgrund` meint genau das.
* **OGH RS0082181 (4 Ob 115/62 u. a.):** Nicht im Entlassungsschreiben genannte Gründe können nicht nachträglich als Kündigungsgründe geltend gemacht werden. `kuendigungsgrund` bezieht sich auf den angeführten Grund.
* **OGH RS0082114 (4 Ob 6/70 u. a.), zu § 30 Abs 1 Z 2:** Für die einverständliche Auflösung ist keine Form festgelegt; es kommt auf den ausdrücklich oder schlüssig erklärten Willen an. Das Modell verlangt keine Form.
* **OGH RS0121537 und RS0121540 (9 ObA 131/05p), zu § 33a:** Bei verweigerter Freizeit gebührt eine Entschädigung in Geld (nicht modelliert); der Ausschluss greift erst, wenn die Bescheinigung der vorläufigen Krankenversicherung schon ausgestellt ist, nicht schon, wenn ein Antrag möglich wäre (Eingabe `bescheinigungAusgestellt`).
* **OGH RS0029314 (8 ObA 223/94 u. a.) und RS0029331, zu § 36 Abs 1:** Ohne die erforderliche Genehmigung ist der Sondervertrag unwirksam; eine schlüssige Genehmigung schlüssig entstandener Sonderverträge ist ausgeschlossen. `sondervertragStand` gibt ohne Genehmigung unwirksam.
* **OGH RS0115297 (9 ObA 252/00z u. a.), zu § 36:** ausdrücklicher Abschluss, Bezeichnung als Sondervertrag und Schriftlichkeit sind indiziert; fehlt die Bezeichnung, antwortet das Modell offen.
* **OGH RS0029297 (4 Ob 93/77 u. a.), zu § 34:** Bei undurchsichtigem Sachverhalt darf der Arbeitgeber mit der Entlassung bis zur Klärung zuwarten. **OGH RS0029309:** er entscheidet, ob schon die Verfahrensergebnisse eine Entlassung rechtfertigen. Die Rechtzeitigkeit der Entlassung ist nicht modelliert.
* **OGH RS0081680 (4 Ob 138/65 u. a.) und RS0008975, zu § 36:** Ein Sondervertrag darf zwingende Einstufungs- und Entlohnungsvorschriften nicht hinfällig machen (nicht modelliert).
* **OGH RS0028839 (4 Ob 6/76 u. a.):** Bei unberechtigter Entlassung ohne Umdeutung kann der Dienstnehmer vom Bestandschutz absehen und die Ansprüche für die Beendigung geltend machen (Wahlrecht, nicht modelliert).
* **OGH RS0082126 (4 Ob 120/61), zu § 31 eingeordnet:** betrifft die Befristung, nicht das Zeugnis; nicht einschlägig. **OGH RS0082117, RS0082122, RS0130735, RS0114931, RS0114930:** Einzelfälle zu § 30 Abs 1 Z 2, zum Verzicht auf die Anfechtung, zum Aufwandsersatz nach erfolgreicher Kündigungsanfechtung und zu den Ausbildungskosten (`VBG.Ausbildungskosten`); hier nicht modelliert.
* Zu § 34 weitere Treffer (**RS0105940**, **RS0081395**, **RS0109363**, **RS0080088**, **RS0108229**, **RS0105952**) zur Vertrauensunwürdigkeit und zu Ehrverletzungen: die Wertungen sind Eingaben.
* Zu § 36 weitere Treffer (**RS0082007**, **RS0031453**, **RS0031488**, **RS0081722**, **RS0108450**) zu Einstufung, Gleichbehandlung, Verfassungsmäßigkeit der Zustimmung und Landesbediensteten: nicht modelliert.

## Spannungen

* **Wortlaut:** § 30 Abs 3 Satz 2 sagt nicht, ob die als Kündigung geltende Entlassung die Form des § 32 Abs 1 (schriftlich, mit Grund) erfüllen muss. Das Modell prüft die Form nicht erneut.

## Befunde

* Ohne Kündigungsgrund ist eine Entlassung, die entgegen § 34 ausgesprochen wurde, unwirksam (`vbg_entlassung_ohne_grund_unwirksam`).
* Ein Urteil, das bei einem Beamten zum Amtsverlust führt, löst das Dienstverhältnis ohne Entlassung auf (`vbg_amtsverlust_loest_auf`).
* Bei befristeten Dienstverhältnissen ohne vereinbarte Kündigung gibt es keine Umdeutung (`vbg_befristet_keine_umdeutung`).

## Annahmen

* § 30 Abs 3 Satz 2 gilt auch, wenn der Grund der Entlassung verboten ist (§ 34 Abs 2a): die als Kündigung geltende Entlassung wäre wegen § 32 Abs 7 wieder unwirksam; das Modell gibt unwirksam (**Lesart**).
* § 34 Abs 4: Der Zeitpunkt der Auflösung ist der Wegfall; das Gesetz sagt „Das gleiche gilt“.
* § 17 Abs 3 (sinngemäß, § 30 Abs 4) wird je Monat gerechnet; die Monate zählen ab der unwirksamen Erklärung.

## Mutation

`tools/mutiere.py` (2. Jänner 2027): 108 Mutanten, 100 gültig, alle getötet; 8 ungültig. Jeder Satz hat einen brechenden Mutanten.
`kuendigungWirksam` hat keinen gültigen Mutanten (ein Vergleich mit einem Konstruktor).

## Nicht modelliert

Die Höhe des Anspruchs nach § 34 für den Dienstnehmer (Kündigungsentschädigung), die Rechtzeitigkeit der Entlassungs- und Austrittserklärung (Unverzüglichkeit), das Verfahren vor der Personalvertretung, der besondere Kündigungs- und Entlassungsschutz nach MSchG, VKG, BEinstG, APSG und PVG.

@nicht-modelliert p30/abs5/satz1, p30/abs5/satz2, p30/abs5/satz3, p30/abs5/z1, p30/abs5/z2, p30/abs5/z3: Ausbildungskosten rechnet `VBG.Ausbildungskosten`.
@nicht-modelliert p30/abs6/satz1, p30/abs6/z1, p30/abs6/z2, p30/abs6/z3, p30/abs6/s1, p30/abs6a, p30/abs7, p30/abs8: Ausbildungskosten und Pensionsbekanntgabe rechnet `VBG.Ausbildungskosten`.
@nicht-modelliert p33a/abs3: aufgehoben durch BGBl. I Nr. 111/2010; keine Rechtsfolge.
@nicht-modelliert p36/abs2/satz1: Richtlinienbefugnis des Bundeskanzlers ohne eigene Rechtsfolge für den Einzelvertrag.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 30, 31, 33a, 34, 36 VBG (Endigungsgründe, Umdeutung der Entlassung, Zeugnis, Sonderurlaub, Entlassung und Austritt, Sonderverträge), OGH RS0082106, RS0029314 | `vbg_befristet_keine_umdeutung`, `vbg_entlassung_ohne_grund_unwirksam`, `vbg_amtsverlust_loest_auf`, `vbg_entgelt_nach_unwirksamer_beendigung_drei_monate`

namespace AustrianLawLean.VBG.Aufloesung

open Grundlagen
open Grundlagen.Datum
open Grundlagen.Wertung (Wertung)

/-! ## Endigungsgründe (§ 30 Abs 1 und 2) -/

/-- Die Endigungsgründe des § 30 Abs 1 Z 1 bis 9.
    @key p30/abs1/satz1 @key p30/abs1/z1 @key p30/abs1/z2 @key p30/abs1/z3 @key p30/abs1/z4 @key p30/abs1/z5 @key p30/abs1/z6 @key p30/abs1/z7 -/
inductive Endigungsgrund where
  | tod
  | einvernehmlich
  | uebernahmeOeffentlichrechtlich
  | uebernahmeMitRuhegenussanwartschaft
  | vorzeitigeAufloesung
  | zeitablaufNach24oder91a
  | landesverwaltungsgericht
  | ablaufBefristung
  | kuendigung
  deriving DecidableEq, Repr

/-- § 30 Abs 1 Z 8 und 9: Der Ablauf der Zeit beendet nur befristete Dienstverhältnisse, die Kündigung nur unbefristete, es sei denn,
    ein Sondervertrag erlaubt die Kündigung eines befristeten (RS0082109). Alle anderen Gründe stehen jedem Dienstverhältnis offen.
    @key p30/abs1/z8 @key p30/abs1/z9 -/
def grundMoeglich (g : Endigungsgrund) (befristet kuendbarVereinbart : Bool) : Bool :=
  match g with
  | .ablaufBefristung => befristet
  | .kuendigung => !befristet || kuendbarVereinbart
  | _ => true

/-- Befund: Ein befristetes Dienstverhältnis ohne vereinbarte Kündigungsmöglichkeit kann nicht durch Kündigung enden. -/
theorem vbg_befristet_ohne_kuendigung : grundMoeglich .kuendigung true false = false := by decide

example : grundMoeglich .kuendigung true true = true ∧ grundMoeglich .kuendigung false false = true ∧
    grundMoeglich .ablaufBefristung false false = false ∧ grundMoeglich .ablaufBefristung true false = true ∧
    grundMoeglich .tod true false = true ∧ grundMoeglich .einvernehmlich false false = true := by decide

/-- § 30 Abs 2: Lässt sich das Dienstverhältnis am `tag` als Probeverhältnis jederzeit lösen? Nur innerhalb der Probezeit ab `beginn` bis
    `probeEnde`. Ist die vereinbarte Probezeit länger als ein Monat (§ 4 Abs 3), ist die Antwort offen; außerhalb der Probezeit gilt die
    Bestimmung nicht.
    @key p30/abs2 -/
def probeLoesbar (beginn probeEnde tag : Datum) : Option Bool :=
  if !(le beginn tag && le tag probeEnde) then some false
  else if VBG.Dienstvertrag.probezeitZulaessig beginn probeEnde then some true
  else none

example : probeLoesbar ⟨2027, 2, 1⟩ ⟨2027, 2, 28⟩ ⟨2027, 2, 1⟩ = some true ∧
    probeLoesbar ⟨2027, 2, 1⟩ ⟨2027, 2, 28⟩ ⟨2027, 2, 28⟩ = some true ∧
    probeLoesbar ⟨2027, 2, 1⟩ ⟨2027, 2, 28⟩ ⟨2027, 3, 1⟩ = some false ∧
    probeLoesbar ⟨2027, 2, 1⟩ ⟨2027, 2, 28⟩ ⟨2027, 1, 31⟩ = some false ∧
    probeLoesbar ⟨2027, 2, 1⟩ ⟨2027, 5, 31⟩ ⟨2027, 4, 1⟩ = none := by decide

/-! ## Rechtswidrige Kündigung und Entlassung (§ 30 Abs 3) -/

/-- Das Ergebnis der Prüfung einer Entlassung. -/
inductive Entlassung where
  /-- Die Entlassung ist nach § 34 gerechtfertigt. -/
  | wirksam
  /-- Nicht gerechtfertigt, gilt aber als Kündigung (§ 30 Abs 3 Satz 2). -/
  | giltAlsKuendigung
  /-- Rechtsunwirksam: das Dienstverhältnis besteht fort. -/
  | unwirksam
  | offen
  deriving DecidableEq, Repr

/-- § 30 Abs 3 Satz 2: Die Entlassung. `verbotenerGrund`: Entlassung wegen eines Umstands des § 32 Abs 7 (§ 34 Abs 2a), `entlassungsgrund`:
    Liegt ein wichtiger Grund nach § 34 Abs 2 vor (`entlassungsgrundAbs2`)? `kuendigungsgrund`: Stellt der im Schreiben angeführte Grund einen
    Kündigungsgrund nach § 32 Abs 2 oder 4 dar? `befristet` und `kuendbarVereinbart` wie in `grundMoeglich`.
    @key p30/abs3/satz2 @key p34/abs2a/satz1 -/
def pruefeEntlassung (befristet kuendbarVereinbart verbotenerGrund : Bool) (entlassungsgrund kuendigungsgrund : Wertung) : Entlassung :=
  if verbotenerGrund then .unwirksam
  else match entlassungsgrund with
    | .ja => .wirksam
    | .offen => .offen
    | .nein =>
      if befristet && !kuendbarVereinbart then .unwirksam
      else match kuendigungsgrund with
        | .nein => .unwirksam
        | .offen => .offen
        | .ja => if befristet then .offen else .giltAlsKuendigung

/-- Befund: Ohne Entlassungs- und ohne Kündigungsgrund ist die Entlassung unwirksam. -/
theorem vbg_entlassung_ohne_grund_unwirksam (b k v : Bool) : pruefeEntlassung b k v .nein .nein = .unwirksam := by
  cases b <;> cases k <;> cases v <;> rfl

/-- Befund: Beim befristeten Dienstverhältnis ohne vereinbarte Kündigung wird eine Entlassung nie zur Kündigung. -/
theorem vbg_befristet_keine_umdeutung (v : Bool) (e g : Wertung) : pruefeEntlassung true false v e g ≠ .giltAlsKuendigung := by
  cases v <;> cases e <;> cases g <;> decide

example : pruefeEntlassung false false false .ja .nein = .wirksam ∧ pruefeEntlassung false false false .nein .ja = .giltAlsKuendigung ∧
    pruefeEntlassung false false false .offen .ja = .offen ∧ pruefeEntlassung false false false .nein .offen = .offen ∧
    pruefeEntlassung true true false .nein .ja = .offen ∧ pruefeEntlassung true false false .nein .ja = .unwirksam ∧
    pruefeEntlassung false false true .ja .ja = .unwirksam := by decide

/-- § 30 Abs 3 Satz 1: Eine Kündigung, die nach `Beendigung.dienstgeberKuendigung` nicht zulässig ist, ist rechtsunwirksam.
    @key p30/abs3/satz1 -/
def kuendigungWirksam (e : Beendigung.Kuendigung) : Bool := decide (e = .zulaessig)

example : kuendigungWirksam .zulaessig = true ∧ kuendigungWirksam .formmangel = false ∧ kuendigungWirksam .ohneGrund = false ∧
    kuendigungWirksam .verbotenerGrund = false := by decide

/-- § 30 Abs 4 mit § 17 Abs 3 Satz 2 und 3 (sinngemäß): Das Monatsentgelt in Cent, das nach einer unwirksamen Beendigung bis zum Ende des
    Zeitraums gebührt, den eine ordnungsgemäße Beendigung gedauert hätte. Je Monat ein Paar aus dem Entgelt und dem anderweitig Erworbenen;
    in den ersten drei Monaten wird nichts eingerechnet.
    @key p30/abs4 -/
def entgeltNachUnwirksamerBeendigung : Nat → List (Nat × Nat) → Nat
  | _, [] => 0
  | n, (e, a) :: r => (if n < 3 then e else e - a) + entgeltNachUnwirksamerBeendigung (n + 1) r

/-- Befund: Die ersten drei Monate werden ohne Anrechnung gezahlt, ab dem vierten Monat wird anderweitiger Erwerb abgezogen. -/
theorem vbg_entgelt_nach_unwirksamer_beendigung_drei_monate :
    entgeltNachUnwirksamerBeendigung 0 [(300000, 300000), (300000, 300000), (300000, 300000)] = 900000 ∧
    entgeltNachUnwirksamerBeendigung 0 [(300000, 0), (300000, 0), (300000, 0), (300000, 100000)] = 1100000 ∧
    entgeltNachUnwirksamerBeendigung 0 [(300000, 50000), (300000, 0), (300000, 0), (300000, 400000), (300000, 20000)] = 1180000 := by
  decide

/-! ## Zeugnis (§ 31) -/

/-- § 31: Ist die Zeugnispflicht beim Ausscheiden erfüllt? `none`, solange das Dienstverhältnis nicht beendet ist. Weitere Inhalte (etwa
    eine Beurteilung) regelt der Paragraph nicht.
    @key p31/t1 -/
def zeugnisErfuellt (ausgeschieden schriftlich dauerAngegeben artAngegeben : Bool) : Option Bool :=
  if !ausgeschieden then none else some (schriftlich && dauerAngegeben && artAngegeben)

example : zeugnisErfuellt true true true true = some true ∧ zeugnisErfuellt true false true true = some false ∧
    zeugnisErfuellt true true false true = some false ∧ zeugnisErfuellt true true true false = some false ∧
    zeugnisErfuellt false true true true = none := by decide

/-! ## Sonderurlaub während der Kündigungsfrist (§ 33a) -/

/-- § 33a Abs 1 und 2: Die Mindestzahl an Minuten Sonderurlaub je Woche während der Kündigungsfrist; `none`, wenn der Anspruch nicht besteht.
    Er besteht nur bei Kündigung durch den Dienstgeber und auf Ansuchen, und nicht, wenn Pensionsanspruch **und** Bescheinigung über die
    vorläufige Krankenversicherung vorliegen. Der Rest eines Fünftels wird aufgerundet („mindestens“).
    @key p33a/abs1 @key p33a/abs2/satz1 @key p33a/abs2/z1 @key p33a/abs2/z2 -/
def sonderurlaubMindestMinuten (kuendigungDurchDienstgeber ansuchen pensionsanspruch bescheinigungAusgestellt : Bool)
    (wochendienstMinuten : Nat) : Option Nat :=
  if kuendigungDurchDienstgeber && ansuchen && !(pensionsanspruch && bescheinigungAusgestellt) then some ((wochendienstMinuten + 4) / 5)
  else none

example : sonderurlaubMindestMinuten true true false false 2400 = some 480 ∧ sonderurlaubMindestMinuten true true true false 2400 = some 480 ∧
    sonderurlaubMindestMinuten true true false true 2401 = some 481 ∧ sonderurlaubMindestMinuten true true true true 2400 = none ∧
    sonderurlaubMindestMinuten false true false false 2400 = none ∧ sonderurlaubMindestMinuten true false false false 2400 = none := by decide

/-! ## Entlassung (§ 34 Abs 2) -/

/-- Die sechs Entlassungsgründe des § 34 Abs 2 lit a bis f mit den Merkmalen, die der Text verlangt. Die Aufzählung ist beispielhaft
    („insbesondere“). -/
inductive Tatbestand where
  /-- lit a: Aufnahme erschlichen durch unwahre Angaben, ungültige Urkunden oder Verschweigen, die sie ausgeschlossen hätten. -/
  | erschlichen (erschlichen ausgeschlossenHaette : Wertung)
  /-- lit b: besonders schwere Dienstpflichtverletzung oder vertrauensunwürdige Handlung oder Unterlassung (etwa Tätlichkeit, Vorteilsannahme). -/
  | vertrauensunwuerdig (schwerePflichtverletzung unwuerdigesVerhalten : Wertung)
  /-- lit c: erhebliche Vernachlässigung in wesentlichen Belangen oder Fernbleiben erheblich lang ohne wichtigen Hinderungsgrund. -/
  | vernachlaessigung (erheblichVernachlaessigt langesFernbleiben ohneHinderungsgrund : Wertung)
  /-- lit d: Weigerung, den Dienst ordnungsgemäß zu versehen oder Anordnungen zu befolgen. -/
  | weigerung (weigert : Wertung)
  /-- lit e: anstößige oder hindernde Nebenbeschäftigung, trotz Aufforderung nicht aufgegeben. -/
  | nebenbeschaeftigung (widerstreitetAnstand hindertErfuellung trotzAufforderungNichtAufgegeben : Wertung)
  /-- lit f: Bescheinigung nach § 27g Abs 2 arglistig beschafft oder missbräuchlich verwendet. -/
  | bescheinigung (arglistigBeschafft missbraucht : Wertung)
  deriving DecidableEq, Repr

/-- § 34 Abs 2: Ist der Tatbestand eines Entlassungsgrundes erfüllt?
    @key p34/abs1 @key p34/abs2/satz1 @key p34/abs2/lita @key p34/abs2/litb @key p34/abs2/litc @key p34/abs2/litd @key p34/abs2/lite @key p34/abs2/litf -/
def entlassungsgrundAbs2 : Tatbestand → Wertung
  | .erschlichen a b => .und a b
  | .vertrauensunwuerdig a b => .oder a b
  | .vernachlaessigung a b c => .oder a (.und b c)
  | .weigerung a => a
  | .nebenbeschaeftigung a b c => .und (.oder a b) c
  | .bescheinigung a b => .oder a b

example : entlassungsgrundAbs2 (.erschlichen .ja .ja) = .ja ∧ entlassungsgrundAbs2 (.erschlichen .ja .nein) = .nein ∧
    entlassungsgrundAbs2 (.vertrauensunwuerdig .nein .ja) = .ja ∧ entlassungsgrundAbs2 (.vertrauensunwuerdig .ja .nein) = .ja ∧
    entlassungsgrundAbs2 (.vernachlaessigung .nein .ja .ja) = .ja ∧ entlassungsgrundAbs2 (.vernachlaessigung .nein .ja .nein) = .nein ∧
    entlassungsgrundAbs2 (.vernachlaessigung .ja .nein .nein) = .ja ∧ entlassungsgrundAbs2 (.weigerung .offen) = .offen ∧
    entlassungsgrundAbs2 (.nebenbeschaeftigung .ja .nein .ja) = .ja ∧ entlassungsgrundAbs2 (.nebenbeschaeftigung .nein .ja .ja) = .ja ∧
    entlassungsgrundAbs2 (.nebenbeschaeftigung .ja .ja .nein) = .nein ∧ entlassungsgrundAbs2 (.bescheinigung .nein .ja) = .ja ∧
    entlassungsgrundAbs2 (.bescheinigung .ja .nein) = .ja ∧ entlassungsgrundAbs2 (.bescheinigung .nein .nein) = .nein := by decide

/-- § 34 Abs 2a Satz 2 und 3: Wer meint, aus einem Grund des § 32 Abs 7 entlassen worden zu sein, kann eine schriftliche Begründung verlangen;
    die Beweislast richtet sich nach § 32 Abs 9 (`Beendigung.beweislastDienstgeber`).
    @key p34/abs2a/satz2 @key p34/abs2a/satz3 -/
def entlassungsbegruendungVerlangbar (entlassen meintVerbotenenGrund : Bool) : Bool := entlassen && meintVerbotenenGrund

example : entlassungsbegruendungVerlangbar true true = true ∧ entlassungsbegruendungVerlangbar false true = false ∧
    entlassungsbegruendungVerlangbar true false = false := by decide

/-! ## Auflösung durch Urteil und Wegfall von Voraussetzungen (§ 34 Abs 3 und 4) -/

/-- § 34 Abs 3: Löst ein Strafurteil das Dienstverhältnis auf? `v` ist die Verurteilung, geprüft als wäre die Person Beamtin oder Beamter
    (`v.beamter` wird überschrieben). Z 1: Amtsverlust nach § 27 StGB, Z 2: Auflösungsfolge des § 20 Abs 1 Z 3a BDG. Nur mit Rechtskraft; wurde
    schon nach Abs 2 aufgelöst, greift die Bestimmung nicht.
    @key p34/abs3/satz1 @key p34/abs3/z1 @key p34/abs3/z2 @key p34/abs3/s1/satz1 @key p34/abs3/s1/satz2 -/
def urteilLoestAuf (v : StGB.Amtsverlust.Verurteilung) (bedingtNachgesehen : Wertung) (delikt : BDG.Aufloesung.StgbDelikt) (tatzeit : Datum)
    (rechtskraeftig bereitsEntlassen : Bool) : Wertung :=
  if bereitsEntlassen || !rechtskraeftig then .nein
  else .oder (BDG.Aufloesung.aufloesungDurchAmtsverlust { v with beamter := .ja } bedingtNachgesehen)
    (.ofBool (BDG.Aufloesung.aufloesungNachZ3a delikt tatzeit rechtskraeftig v.inlaendisch v.vorsaetzlich))

/-- Befund: Ein rechtskräftiges Urteil, das bei einem Beamten den Amtsverlust auslöst, löst auch das Vertragsverhältnis auf. -/
theorem vbg_amtsverlust_loest_auf :
    urteilLoestAuf (StGB.Amtsverlust.muster 13 0) .nein (.paragraf 127) ⟨2026, 1, 1⟩ true false = .ja ∧
    urteilLoestAuf (StGB.Amtsverlust.muster 12 0) .nein (.paragraf 127) ⟨2026, 1, 1⟩ true false = .nein ∧
    urteilLoestAuf (StGB.Amtsverlust.muster 12 0) .nein (.paragraf 92) ⟨2026, 1, 1⟩ true false = .ja ∧
    urteilLoestAuf (StGB.Amtsverlust.muster 13 0) .ja (.paragraf 127) ⟨2026, 1, 1⟩ true false = .nein ∧
    urteilLoestAuf (StGB.Amtsverlust.muster 13 0) .nein (.paragraf 127) ⟨2026, 1, 1⟩ false false = .nein ∧
    urteilLoestAuf (StGB.Amtsverlust.muster 13 0) .nein (.paragraf 127) ⟨2026, 1, 1⟩ true true = .nein ∧
    urteilLoestAuf (StGB.Amtsverlust.muster 13 0) .offen (.paragraf 127) ⟨2026, 1, 1⟩ true false = .offen := by
  decide

/-- § 34 Abs 4: Löst der Wegfall der Staatsbürgerschaft oder des Arbeitsmarktzugangs auf? Bei Verwendungen, die Inländern vorbehalten sind
    (§ 6c Abs 1), der Verlust der österreichischen Staatsbürgerschaft; sonst der Wegfall von § 3 Abs 1 Z 1 lit b, außer die Nachsicht nach
    § 3 Abs 2 wurde vor dem Wegfall erteilt. Die Eingaben beschreiben den Stand nach dem Ereignis.
    @key p34/abs4/satz1 @key p34/abs4/z1 @key p34/abs4/z2 -/
def wegfallLoestAuf (inlaenderVorbehalten oesterreicher arbeitsmarktzugang nachsichtVorherErteilt : Bool) : Bool :=
  BDG.Aufloesung.aufloesungNachZ5 inlaenderVorbehalten oesterreicher arbeitsmarktzugang && (inlaenderVorbehalten || !nachsichtVorherErteilt)

example : wegfallLoestAuf true false true false = true ∧ wegfallLoestAuf true false true true = true ∧ wegfallLoestAuf false false false false = true ∧
    wegfallLoestAuf false false false true = false ∧ wegfallLoestAuf false false true false = false ∧ wegfallLoestAuf false true false false = false := by
  decide

/-! ## Austritt (§ 34 Abs 5) -/

/-- § 34 Abs 5: Hat die oder der Bedienstete einen wichtigen Grund zum Austritt? Dienstunfähigkeit oder Gesundheitsschaden genügt; die
    Aufzählung ist beispielhaft, andere Gründe liefert `anderer` (`.offen`, wenn nicht beurteilt).
    @key p34/abs5 -/
def austrittsgrund (dienstunfaehig gesundheitsschaden anderer : Wertung) : Wertung :=
  .oder dienstunfaehig (.oder gesundheitsschaden anderer)

example : austrittsgrund .ja .nein .nein = .ja ∧ austrittsgrund .nein .ja .nein = .ja ∧ austrittsgrund .nein .nein .ja = .ja ∧
    austrittsgrund .nein .nein .nein = .nein ∧ austrittsgrund .nein .nein .offen = .offen := by decide

/-! ## Sonderverträge (§ 36) -/

/-- Der Stand eines Sondervertrags. -/
inductive Sondervertrag where
  | wirksam
  | unwirksam
  | offen
  deriving DecidableEq, Repr

/-- § 36 Abs 1 bis 3: Ist eine vom Gesetz abweichende Regelung im Dienstvertrag wirksam? Ohne Genehmigung (einzeln durch den Bundeskanzler oder
    generell nach Abs 2 Satz 2) nicht (RS0029314). Wurde die Richtlinie auf bestimmte Arbeitsplätze beschränkt und ist es keiner davon, ist der
    Abschluss unzulässig (Abs 3). Fehlen Ausnahmefall oder Bezeichnung, bleibt es offen.
    @key p36/abs1/satz1 @key p36/abs1/satz2 @key p36/abs2/satz2 @key p36/abs3 -/
def sondervertragStand (ausnahmefall : Wertung) (genehmigtEinzeln genehmigtGenerell bezeichnet : Bool)
    (arbeitsplatzartErlaubt : Bool) : Sondervertrag :=
  if !(genehmigtEinzeln || genehmigtGenerell) then .unwirksam
  else if !arbeitsplatzartErlaubt then .unwirksam
  else if ausnahmefall = .ja ∧ bezeichnet then .wirksam
  else .offen

example : sondervertragStand .ja true false true true = .wirksam ∧ sondervertragStand .ja false true true true = .wirksam ∧
    sondervertragStand .ja false false true true = .unwirksam ∧ sondervertragStand .ja true false true false = .unwirksam ∧
    sondervertragStand .offen true false true true = .offen ∧ sondervertragStand .ja true false false true = .offen ∧
    sondervertragStand .nein true false true true = .offen := by decide

/-- § 36 Abs 4: Die Kettengrenze des § 4 Abs 4 gilt nicht für befristete Sonderverträge anlässlich der Betrauung mit einer Leitungsfunktion.
    @key p36/abs4 -/
def kettengrenzeAnwendbar (sondervertrag leitungsfunktion befristet : Bool) : Bool := !(sondervertrag && leitungsfunktion && befristet)

example : kettengrenzeAnwendbar true true true = false ∧ kettengrenzeAnwendbar false true true = true ∧
    kettengrenzeAnwendbar true false true = true ∧ kettengrenzeAnwendbar true true false = true := by decide

end AustrianLawLean.VBG.Aufloesung
