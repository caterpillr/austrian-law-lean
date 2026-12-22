import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.WGG.AnerkennungVerfahren

/-!
# Entziehung der Anerkennung (§§ 35, 35a WGG)

Fassung: RIS, geltende Fassung vom 22. Dezember 2026, CC BY 4.0, WGG (Gesetzesnummer `10011509`): § 35 (`NOR40080693`), § 35a (`NOR40216900`). Das RIS führt die Bestimmungen als Art. 1 § N.

Zitate:
* **§ 35 WGG:**
  * § 35 Abs 1 Satz 1: „Die Anerkennung kann nur mit Bescheid entzogen werden.“
  * § 35 Abs 1 Satz 2: „Der Finanzbehörde kommt ein Antragsrecht auf Einleitung eines Verfahrens zur Entziehung der Anerkennung der Gemeinnützigkeit zu.“
  * § 35 Abs 1 Satz 3: „Ein einseitiger Verzicht durch die Bauvereinigung ist unzulässig.“
  * § 35 Abs 2 Satz 1: „Die Anerkennung ist unbeschadet der Bestimmungen des § 29 zu entziehen, wenn“
  * § 35 Abs 2 Z 1: „der Genossenschaftsvertrag (Gesellschaftsvertrag, Satzung) der Bauvereinigung den Vorschriften dieses Bundesgesetzes nicht mehr entspricht;“
  * § 35 Abs 2 Z 2: „der tatsächliche Geschäftsbetrieb der Bauvereinigung den Bestimmungen dieses Bundesgesetzes oder einer nach den Bestimmungen dieses Bundesgesetzes erlassenen Verordnung zuwiderläuft;“
  * § 35 Abs 2 Z 3: „die Bauvereinigung sich der Prüfung durch den Revisionsverband oder der Aufsicht durch die Landesregierung beharrlich entzieht;“
  * § 35 Abs 2 Z 4: „die Bauvereinigung den ihr gemäß § 27 obliegenden Verpflichtungen nicht nachkommt.“
  * § 35 Abs 3: „Die Landesregierung kann von der Entziehung der Anerkennung der Gemeinnützigkeit absehen, wenn die Mitglieder des Vorstandes oder des Aufsichtsrates oder die Geschäftsführer, welche den Entziehungsgrund vorsätzlich oder grob fahrlässig herbeigeführt haben, nach Aufforderung durch die Landesregierung binnen angemessener Frist ihrer Funktion enthoben worden sind.“
  * § 35 Abs 4: „Die Landesregierung hat den Spruch des Bescheides, mit dem die Anerkennung entzogen wurde, auf Kosten der Bauvereinigung im Amtsblatt zu veröffentlichen.“
* **§ 35a WGG:**
  * § 35a: „Die Landesregierung hat von der Entziehung der Anerkennung der Gemeinnützigkeit abzusehen, wenn die Eigentümer der Bauvereinigung sich binnen angemessener Frist rechtsgeschäftlich verpflichten, ihre Anteile am Unternehmen gegen Ersatz ihrer eingezahlten Einlagen und ihres Anteils am verteilbaren Gewinn dem Land abzutreten.“
* **§ 39 WGG** (`NOR40268886`, Übergangsrecht; nicht als Paragraph des Moduls erfasst, nur die zitierten Stellen):
  * § 39 Abs 2 Satz 2: „Im Falle der Nichteinhaltung dieser Verpflichtungen hat die Landesregierung gemäß § 35 vorzugehen.“
  * § 39 Abs 6a Satz 1: „Mangels gegenteiliger schriftlicher Erklärung gegenüber der Landesregierung bis spätestens 31. März 2001 gelten in der Rechtsform der Kapitalgesellschaft errichtete“
  * § 39 Abs 6a lit a: „gemeinnützige Bauvereinigungen, die im ausschließlichen Eigentum einer oder mehrerer Gebietskörperschaften oder“
  * § 39 Abs 6a lit b: „gemeinnützige Bauvereinigungen, die im ausschließlichen Eigentum von Bauvereinigungen gemäß lit. a“
  * § 39 Abs 6a Schlussteil: „stehen, ab 1. April 2001 nicht mehr als gemeinnützig anerkannt.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

Die Pflicht, nach § 29 Abs 3 Satz 2 gemäß § 35 vorzugehen, rechnet `AufsichtRegierungskommissaer.vorgehenNach35`: Es sagt nur, ob nach § 35 vorzugehen ist. Ob ein Grund nach § 35 Abs 2 vorliegt und was daraus folgt,
rechnet erst `folge35`; aus `vorgehenNach35` wird kein Grund abgeleitet.

## Rechtsprechung

Abgefragt am 22. Dezember 2026 (RIS Justiz): „WGG §35“, „WGG §35a“ (je 0 Treffer). 0 Treffer heißt nicht, dass es keine Rechtsprechung gibt.
VwGH und VfGH nicht abgefragt.

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):
* § 35 Abs 3 knüpft an die Personen, die den Entziehungsgrund vorsätzlich oder grob fahrlässig herbeigeführt haben. Hat niemand aus den genannten
  Organen so gehandelt, könnte man die Bedingung als leer erfüllt oder als nicht anwendbar lesen; das Modell lässt das offen
  (`abberufung35_grenzen`).
* § 35a verlangt Abtretung „gegen Ersatz“ der Einlagen und des Gewinnanteils. Ob die Eigentümer auch mit einem kleineren Ersatz die Bedingung
  erfüllen, sagt der Text nicht; ein größerer genügt nicht.
* § 35 Abs 2 zählt Entziehungsgründe mit „wenn“ auf; dass außer ihnen keiner besteht, sagt der Satz nicht.
* § 39 Abs 6a: der 31. März 2001 war ein Samstag. Ob eine Erklärung am folgenden Montag (2. April 2001) genügt (§ 33 Abs 2 AVG), sagt der Absatz
  nicht; das Modell lässt das offen.

## Befunde

* **Rangfolge (`folge35_zuEntziehen_gdw`):** Entzogen werden muss nur, wenn ein Grund feststeht, die Voraussetzungen des Absehens nach Abs 3 nicht
  vorliegen und auch keine Verpflichtung nach § 35a besteht. Nach § 35a „hat“ die Landesregierung abzusehen, nach Abs 3 „kann“ sie.
* **Verzicht (`form35_faelle`):** ein einseitiger Verzicht wirkt nie.
* **Ende kraft Gesetzes (`ende39Abs6a_grenzen`, `ende39_neben_form35`):** § 39 Abs 6a beendet die Anerkennung ohne Bescheid; § 35 Abs 1 Satz 1 betrifft nur
  die Entziehung.

**Annahmen:** Die Gründe der Z 1 bis 4, Vorsatz, grobe Fahrlässigkeit und angemessene Frist sind Wertungen. Die Einlagen und der Gewinnanteil nach § 35a
sind Beträge in Cent. Die Verpflichtung der Eigentümer und ihr Inhalt sind Eingaben. Bei § 39 Abs 6a sind Rechtsform, Gemeinnützigkeit und Eigentum
Eingaben zum maßgeblichen Zeitpunkt; der Tag der Erklärung ist der nach dem Verfahrensrecht maßgebliche (Postlauf nicht gerechnet).

## Mutationstest

`tools/mutiere.py`, `-j 2`, 22. Dezember 2026 (nach der Behebung der Review-Befunde): 106 Mutanten, 103 gültig, 100 getötet, 3 überlebt, 3 ungültig. Die Überlebenden vertauschen die Operanden von `Wertung.oder` (`grundLiegtVor35`, `betroffen35`, `anerkennungWeggefallen35`; gleichwertig). Für `entziehungsForm35` bildet das Werkzeug keinen gültigen Mutanten; ein Mutant von Hand (stets offen) bricht `form35_faelle`. Die Bedingung in `absehenVoraussetzung35` zurück auf ‚niemand sicher nicht betroffen‘ (`== .nein`) bricht `abberufung35_grenzen` (Mutant von Hand).

## Nicht modelliert

* § 39 Abs 2 Satz 2: ob eine Altvereinigung ihre Verpflichtungen nach Abs 2 nicht eingehalten hat, ist nicht gerechnet (er verweist auf § 35).
* § 39 Abs 8 und 10 (Weitergeltung alter Vorschriften, `BezeichnungAufhebung.ausserKraft40`).
* Das Verfahren selbst (Ermittlung, Parteiengehör) und die Wirkung der Entziehung auf den Regierungskommissär (§ 30 Abs 1 Z 2, `AufsichtRegierungskommissaer`).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 35, 35a, 39 Abs 6a WGG | `form35_faelle`, `gruende35_je_allein`, `abberufung35_grenzen`, `verpflichtung35a_grenzen`, `folge35_zuEntziehen_gdw`, `veroeffentlichung35_faelle`, `ende39Abs6a_grenzen`, `ende39_neben_form35`

namespace AustrianLawLean.WGG.EntziehungAnerkennung

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.AVG.BegruendungVerkuendung (Form)
open AustrianLawLean.WGG.AnerkennungVerfahren (Stelle33 nurMitBescheid33)

/-! ## § 35 Abs 1 -/

/-- § 35 Abs 1 Satz 1: „nur mit Bescheid“: ohne Bescheid und mit nur mündlichem (§ 33 Abs 1) ist die Anerkennung nicht entzogen; der Bescheid allein
    genügt noch nicht.

    @key p35/abs1/satz1 -/
def entziehungsForm35 (bescheid : Option Form) : Wertung := nurMitBescheid33 bescheid

/-- § 35 Abs 1 Satz 2: Antragsrecht auf Einleitung eines Verfahrens hat die Finanzbehörde; für andere sagt der Satz nichts.

    @key p35/abs1/satz2 -/
def antragsrecht35 : Stelle33 → Wertung
  | .finanzbehoerde => .ja
  | .bauvereinigung | .revisionsverband => .offen

/-- § 35 Abs 1 Satz 3: Ein einseitiger Verzicht der Bauvereinigung ist unzulässig.

    @key p35/abs1/satz3 -/
def verzichtWirksam35 (einseitig : Bool) : Wertung := if einseitig then .nein else .offen

/-! ## § 35 Abs 2: Gründe -/

/-- Die Entziehungsgründe des § 35 Abs 2. -/
inductive Grund35 where
  | vertragEntsprichtNichtMehr
  | geschaeftsbetriebZuwider
  | entziehtSichPruefungOderAufsicht
  | verpflichtungenNach27NichtErfuellt
  deriving DecidableEq, Repr

/-- Die Gründe als Wertungen. -/
structure Gruende35 where
  vertragEntsprichtNichtMehr : Wertung := .offen
  geschaeftsbetriebZuwider : Wertung := .offen
  entziehtSichBeharrlich : Wertung := .offen
  verpflichtungenNach27NichtErfuellt : Wertung := .offen

/-- § 35 Abs 2 Z 1 bis 4: Jeder Grund für sich genügt.

    @key p35/abs2/satz1 p35/abs2/z1 p35/abs2/z2 p35/abs2/z3 p35/abs2/z4 -/
def grundLiegtVor35 (g : Gruende35) : Wertung :=
  Wertung.oder g.vertragEntsprichtNichtMehr (Wertung.oder g.geschaeftsbetriebZuwider
    (Wertung.oder g.entziehtSichBeharrlich g.verpflichtungenNach27NichtErfuellt))

/-- Die feststehenden Gründe. -/
def festgestellteGruende35 (g : Gruende35) : List Grund35 :=
  (if g.vertragEntsprichtNichtMehr = .ja then [.vertragEntsprichtNichtMehr] else []) ++
  (if g.geschaeftsbetriebZuwider = .ja then [.geschaeftsbetriebZuwider] else []) ++
  (if g.entziehtSichBeharrlich = .ja then [.entziehtSichPruefungOderAufsicht] else []) ++
  (if g.verpflichtungenNach27NichtErfuellt = .ja then [.verpflichtungenNach27NichtErfuellt] else [])

/-! ## § 35 Abs 3: Absehen nach Enthebung -/

/-- Funktionen, deren Inhaber § 35 Abs 3 nennt, und andere. -/
inductive Organ35 where
  | vorstand | aufsichtsrat | geschaeftsfuehrer | sonstige
  deriving DecidableEq, Repr

/-- Eine Person, die am Entziehungsgrund beteiligt war. -/
structure Verursacher35 where
  organ : Organ35
  vorsaetzlich : Wertung := .offen
  grobFahrlaessig : Wertung := .offen
  aufgefordert : Bool
  enthoben : Bool
  binnenAngemessenerFrist : Wertung := .offen

/-- Vorstand, Aufsichtsrat oder Geschäftsführer. -/
def genanntesOrgan35 : Organ35 → Bool
  | .vorstand | .aufsichtsrat | .geschaeftsfuehrer => true
  | .sonstige => false

/-- Fällt die Person unter die Bedingung: genanntes Organ und vorsätzlich oder grob fahrlässig. -/
def betroffen35 (v : Verursacher35) : Wertung :=
  Wertung.und (Wertung.ofBool (genanntesOrgan35 v.organ)) (Wertung.oder v.vorsaetzlich v.grobFahrlaessig)

/-- Ist die Person nach Aufforderung binnen angemessener Frist enthoben worden? Ohne Aufforderung offen; ohne Enthebung bei laufender Frist offen,
    nach ihrem Ablauf verneint. -/
def personEnthoben35 (v : Verursacher35) (fristAbgelaufen : Wertung) : Wertung :=
  if !v.aufgefordert then .offen
  else if v.enthoben then v.binnenAngemessenerFrist
  else if fristAbgelaufen = .ja then .nein else .offen

/-- § 35 Abs 3: Alle sicher oder möglicherweise betroffenen Personen sind enthoben worden. Ist niemand sicher betroffen, ist offen, ob die
    Bedingung greift (Wortlautfrage). Liegt die Bedingung vor, „kann“ die Landesregierung absehen.

    @key p35/abs3 -/
def absehenVoraussetzung35 (personen : List Verursacher35) (fristAbgelaufen : Wertung) : Wertung :=
  if personen.all (fun v => betroffen35 v != .ja) then .offen
  else personen.foldr (fun v acc => Wertung.und (Wertung.oder (Wertung.nicht (betroffen35 v)) (personEnthoben35 v fristAbgelaufen)) acc) .ja

/-! ## § 35a: Verpflichtung der Eigentümer -/

/-- Die Verpflichtung zur Abtretung. -/
structure Verpflichtung35a where
  alleEigentuemer : Bool
  rechtsgeschaeftlich : Bool
  anDasLand : Bool
  verlangterErsatzCent : Nat
  binnenAngemessenerFrist : Wertung := .offen

/-- § 35a: Haben sich die Eigentümer binnen angemessener Frist rechtsgeschäftlich verpflichtet, die Anteile gegen Ersatz der eingezahlten Einlagen und
    des Anteils am verteilbaren Gewinn dem Land abzutreten? Fehlt die Verpflichtung oder ist sie mangelhaft, ist das bei laufender Frist offen. Ein
    geringerer verlangter Ersatz ist offen. -/
def verpflichtet35a (v : Option Verpflichtung35a) (fristAbgelaufen : Wertung) (einlagenCent gewinnanteilCent : Nat) : Wertung :=
  let fehlt : Wertung := if fristAbgelaufen = .ja then .nein else .offen
  match v with
  | none => fehlt
  | some x =>
    if x.alleEigentuemer && x.rechtsgeschaeftlich && x.anDasLand && decide (x.verlangterErsatzCent ≤ einlagenCent + gewinnanteilCent) then
      if x.verlangterErsatzCent < einlagenCent + gewinnanteilCent then Wertung.und .offen x.binnenAngemessenerFrist
      else x.binnenAngemessenerFrist
    else fehlt

/-! ## Zusammentreffen -/

/-- Folge für die Anerkennung. -/
inductive Folge35 where
  | nichtGeregelt
  | abzusehen
  | absehenMoeglich
  | zuEntziehen
  | offen
  deriving DecidableEq, Repr

/-- §§ 35 Abs 2 und 3, 35a: Ohne Grund ordnet § 35 nichts an; die Verpflichtung nach § 35a „hat“ Vorrang („kann“ nach Abs 3); steht beides nicht
    fest, ist es offen; sonst muss entzogen werden, außer das Ermessen des Abs 3 besteht.

    @key p35a/t1 -/
def folge35 (grund absehen3 verpflichtung : Wertung) : Folge35 :=
  if grund = .nein then .nichtGeregelt
  else if verpflichtung = .ja then .abzusehen
  else if grund = .offen || verpflichtung = .offen then .offen
  else match absehen3 with
    | .ja => .absehenMoeglich
    | .nein => .zuEntziehen
    | .offen => .offen

/-! ## § 35 Abs 4: Veröffentlichung -/

/-- Teile eines Bescheids. -/
inductive Bescheidteil where
  | spruch | begruendung | tatbestand
  deriving DecidableEq, Repr

/-- § 35 Abs 4: Ist die Anerkennung mit Bescheid entzogen, hat die Landesregierung den Spruch im Amtsblatt auf Kosten der Bauvereinigung zu
    veröffentlichen. Die Antwort prüft eine Veröffentlichung dieser Art; für andere Teile sagt der Absatz nichts.

    @key p35/abs4 -/
def veroeffentlichungEntspricht35 (entzogen : Bool) (teil : Bescheidteil) (imAmtsblatt aufKostenDerBauvereinigung : Bool) : Wertung :=
  if !entzogen then .offen
  else if teil != .spruch then .offen
  else Wertung.ofBool (imAmtsblatt && aufKostenDerBauvereinigung)

/-! ## § 39 Abs 6a: Ende der Anerkennung kraft Gesetzes -/

/-- Eigentum an der Kapitalgesellschaft, soweit § 39 Abs 6a danach unterscheidet: ausschließlich. -/
inductive Eigentum39 where
  /-- lit a: ausschließlich einer oder mehrerer Gebietskörperschaften. -/
  | nurGebietskoerperschaften
  /-- lit b: ausschließlich von Bauvereinigungen gemäß lit a. -/
  | nurBauvereinigungenNachLitA
  | sonstiges
  deriving DecidableEq, Repr

/-- Eine gegenteilige Erklärung. -/
structure Erklaerung39 where
  tag : Datum
  schriftlich : Bool
  anDieLandesregierung : Bool

/-- Wirkt die Erklärung gegen das Ende? Schriftlich, gegenüber der Landesregierung, bis 31. März 2001 (Samstag; am 2. April 2001 offen). -/
def erklaerungWirkt39 : Option Erklaerung39 → Wertung
  | none => .nein
  | some x =>
    if !(x.schriftlich && x.anDieLandesregierung) then .nein
    else if Datum.le x.tag ⟨2001, 3, 31⟩ then .ja
    else if Datum.le x.tag ⟨2001, 4, 2⟩ then .offen
    else .nein

/-- § 39 Abs 6a: Ist die Anerkennung der gemeinnützigen Kapitalgesellschaft durch diesen Absatz beendet (am `stichtag`)? Ohne Bescheid, ab 1. April 2001,
    wenn das Eigentum unter lit a oder b fällt und keine gegenteilige Erklärung vorliegt. `.nein` heißt nur: nicht durch diesen Absatz.

    @key p39/abs6a/satz1 p39/abs6a/lita p39/abs6a/litb p39/abs6a/s1 -/
def endeKraftGesetzes39 (kapitalgesellschaft gemeinnuetzig : Bool) (eigentum : Eigentum39) (erklaerung : Option Erklaerung39)
    (stichtag : Datum) : Wertung :=
  if kapitalgesellschaft && gemeinnuetzig && eigentum != .sonstiges && Datum.le ⟨2001, 4, 1⟩ stichtag then
    Wertung.nicht (erklaerungWirkt39 erklaerung)
  else .nein

/-- Ist die Anerkennung weggefallen: kraft Gesetzes (§ 39 Abs 6a) oder durch Entziehung mit Bescheid (§ 35 Abs 1 Satz 1)? Der Bescheid allein
    lässt die Entziehung noch offen (`entziehungsForm35`). -/
def anerkennungWeggefallen35 (kraftGesetzes : Wertung) (bescheid : Option Form) : Wertung :=
  Wertung.oder kraftGesetzes (entziehungsForm35 bescheid)

/-! ## Sätze -/

/-- Alle Gründe verneint. -/
def keineGruende35 : Gruende35 := ⟨.nein, .nein, .nein, .nein⟩

/-- Ein betroffenes Vorstandsmitglied, nach Aufforderung fristgerecht enthoben. -/
def musterVerursacher35 : Verursacher35 := ⟨.vorstand, .ja, .nein, true, true, .ja⟩

/-- Die genannte Verpflichtung. -/
def musterVerpflichtung35a : Verpflichtung35a := ⟨true, true, true, 150, .ja⟩

/-- Form, Antragsrecht und Verzicht. -/
theorem form35_faelle :
    entziehungsForm35 none = .nein ∧ entziehungsForm35 (some .muendlich) = .nein ∧ entziehungsForm35 (some .schriftlich) = .offen ∧
    antragsrecht35 .finanzbehoerde = .ja ∧ antragsrecht35 .bauvereinigung = .offen ∧ antragsrecht35 .revisionsverband = .offen ∧
    verzichtWirksam35 true = .nein ∧ verzichtWirksam35 false = .offen := by decide

/-- Jeder Grund genügt für sich; ohne alle keiner; die Liste nennt genau die feststehenden. -/
theorem gruende35_je_allein :
    grundLiegtVor35 keineGruende35 = .nein ∧
    grundLiegtVor35 { keineGruende35 with vertragEntsprichtNichtMehr := .ja } = .ja ∧
    grundLiegtVor35 { keineGruende35 with geschaeftsbetriebZuwider := .ja } = .ja ∧
    grundLiegtVor35 { keineGruende35 with entziehtSichBeharrlich := .ja } = .ja ∧
    grundLiegtVor35 { keineGruende35 with verpflichtungenNach27NichtErfuellt := .ja } = .ja ∧
    grundLiegtVor35 { keineGruende35 with entziehtSichBeharrlich := .offen } = .offen ∧
    festgestellteGruende35 keineGruende35 = [] ∧
    festgestellteGruende35 { keineGruende35 with vertragEntsprichtNichtMehr := .ja, verpflichtungenNach27NichtErfuellt := .ja } =
      [.vertragEntsprichtNichtMehr, .verpflichtungenNach27NichtErfuellt] ∧
    festgestellteGruende35 { keineGruende35 with geschaeftsbetriebZuwider := .ja, entziehtSichBeharrlich := .ja } =
      [.geschaeftsbetriebZuwider, .entziehtSichPruefungOderAufsicht] := by decide

/-- Abs 3: Aufforderung, Enthebung, Frist, Verschulden und Organ je einzeln; alle Betroffenen. -/
theorem abberufung35_grenzen :
    absehenVoraussetzung35 [musterVerursacher35] .nein = .ja ∧
    absehenVoraussetzung35 [{ musterVerursacher35 with organ := .aufsichtsrat }] .nein = .ja ∧
    absehenVoraussetzung35 [{ musterVerursacher35 with organ := .geschaeftsfuehrer }] .nein = .ja ∧
    absehenVoraussetzung35 [{ musterVerursacher35 with organ := .sonstige }] .nein = .offen ∧
    absehenVoraussetzung35 [{ musterVerursacher35 with vorsaetzlich := .nein }] .nein = .offen ∧
    absehenVoraussetzung35 [{ musterVerursacher35 with vorsaetzlich := .nein, grobFahrlaessig := .ja, enthoben := false }] .ja = .nein ∧
    absehenVoraussetzung35 [{ musterVerursacher35 with aufgefordert := false }] .nein = .offen ∧
    absehenVoraussetzung35 [{ musterVerursacher35 with enthoben := false }] .nein = .offen ∧
    absehenVoraussetzung35 [{ musterVerursacher35 with enthoben := false }] .ja = .nein ∧
    absehenVoraussetzung35 [{ musterVerursacher35 with binnenAngemessenerFrist := .nein }] .nein = .nein ∧
    absehenVoraussetzung35 [musterVerursacher35, { musterVerursacher35 with enthoben := false }] .ja = .nein ∧
    absehenVoraussetzung35 [musterVerursacher35, { musterVerursacher35 with organ := .sonstige, enthoben := false }] .ja = .ja ∧
    absehenVoraussetzung35 [] .nein = .offen ∧
    absehenVoraussetzung35 [{ musterVerursacher35 with vorsaetzlich := .offen }] .nein = .offen ∧
    absehenVoraussetzung35 [musterVerursacher35, { musterVerursacher35 with vorsaetzlich := .offen }] .nein = .ja ∧
    absehenVoraussetzung35 [musterVerursacher35, { musterVerursacher35 with vorsaetzlich := .offen, enthoben := false }] .ja = .offen := by decide

/-- § 35a: jede Voraussetzung einzeln; Ersatzbetrag beidseitig; Frist. -/
theorem verpflichtung35a_grenzen :
    verpflichtet35a (some musterVerpflichtung35a) .nein 100 50 = .ja ∧
    verpflichtet35a (some { musterVerpflichtung35a with verlangterErsatzCent := 151 }) .ja 100 50 = .nein ∧
    verpflichtet35a (some { musterVerpflichtung35a with verlangterErsatzCent := 151 }) .nein 100 50 = .offen ∧
    verpflichtet35a (some { musterVerpflichtung35a with verlangterErsatzCent := 149 }) .nein 100 50 = .offen ∧
    verpflichtet35a (some { musterVerpflichtung35a with verlangterErsatzCent := 149, binnenAngemessenerFrist := .nein }) .nein 100 50 = .nein ∧
    verpflichtet35a (some { musterVerpflichtung35a with binnenAngemessenerFrist := .nein }) .nein 100 50 = .nein ∧
    verpflichtet35a (some { musterVerpflichtung35a with alleEigentuemer := false }) .ja 100 50 = .nein ∧
    verpflichtet35a (some { musterVerpflichtung35a with rechtsgeschaeftlich := false }) .ja 100 50 = .nein ∧
    verpflichtet35a (some { musterVerpflichtung35a with anDasLand := false }) .ja 100 50 = .nein ∧
    verpflichtet35a none .nein 100 50 = .offen ∧ verpflichtet35a none .offen 100 50 = .offen ∧ verpflichtet35a none .ja 100 50 = .nein := by
  decide

/-- Entzogen werden muss genau bei festem Grund ohne Absehen nach Abs 3 und ohne Verpflichtung nach § 35a. -/
theorem folge35_zuEntziehen_gdw (g a p : Wertung) : folge35 g a p = .zuEntziehen ↔ g = .ja ∧ a = .nein ∧ p = .nein := by
  cases g <;> cases a <;> cases p <;> decide

/-- Die übrigen Ausgänge. -/
theorem folge35_faelle :
    folge35 .nein .ja .ja = .nichtGeregelt ∧ folge35 .ja .ja .ja = .abzusehen ∧ folge35 .offen .nein .ja = .abzusehen ∧
    folge35 .offen .ja .nein = .offen ∧ folge35 .ja .ja .nein = .absehenMoeglich ∧ folge35 .ja .nein .offen = .offen ∧
    folge35 .ja .offen .nein = .offen ∧ folge35 .ja .nein .nein = .zuEntziehen := by decide

/-- § 35 Abs 4: nur der Spruch, im Amtsblatt, auf Kosten der Bauvereinigung. -/
theorem veroeffentlichung35_faelle :
    veroeffentlichungEntspricht35 true .spruch true true = .ja ∧ veroeffentlichungEntspricht35 true .spruch false true = .nein ∧
    veroeffentlichungEntspricht35 true .spruch true false = .nein ∧ veroeffentlichungEntspricht35 true .begruendung true true = .offen ∧
    veroeffentlichungEntspricht35 true .tatbestand true true = .offen ∧ veroeffentlichungEntspricht35 false .spruch true true = .offen := by
  decide

/-- Muster: gemeinnützige Kapitalgesellschaft im Eigentum einer Gebietskörperschaft, am 1. April 2001 ohne Erklärung. -/
theorem ende39Abs6a_grenzen :
    endeKraftGesetzes39 true true .nurGebietskoerperschaften none ⟨2001, 4, 1⟩ = .ja ∧
    endeKraftGesetzes39 true true .nurBauvereinigungenNachLitA none ⟨2001, 4, 1⟩ = .ja ∧
    endeKraftGesetzes39 true true .sonstiges none ⟨2001, 4, 1⟩ = .nein ∧
    endeKraftGesetzes39 false true .nurGebietskoerperschaften none ⟨2001, 4, 1⟩ = .nein ∧
    endeKraftGesetzes39 true false .nurGebietskoerperschaften none ⟨2001, 4, 1⟩ = .nein ∧
    endeKraftGesetzes39 true true .nurGebietskoerperschaften none ⟨2001, 3, 31⟩ = .nein ∧
    endeKraftGesetzes39 true true .nurGebietskoerperschaften (some ⟨⟨2001, 3, 31⟩, true, true⟩) ⟨2001, 4, 1⟩ = .nein ∧
    endeKraftGesetzes39 true true .nurGebietskoerperschaften (some ⟨⟨2001, 4, 1⟩, true, true⟩) ⟨2001, 5, 1⟩ = .offen ∧
    endeKraftGesetzes39 true true .nurGebietskoerperschaften (some ⟨⟨2001, 4, 2⟩, true, true⟩) ⟨2001, 5, 1⟩ = .offen ∧
    endeKraftGesetzes39 true true .nurGebietskoerperschaften (some ⟨⟨2001, 4, 3⟩, true, true⟩) ⟨2001, 5, 1⟩ = .ja ∧
    endeKraftGesetzes39 true true .nurGebietskoerperschaften (some ⟨⟨2001, 3, 1⟩, false, true⟩) ⟨2001, 5, 1⟩ = .ja ∧
    endeKraftGesetzes39 true true .nurGebietskoerperschaften (some ⟨⟨2001, 3, 1⟩, true, false⟩) ⟨2001, 5, 1⟩ = .ja := by decide

/-- § 39 Abs 6a beendet ohne Bescheid; ohne ihn verlangt § 35 Abs 1 Satz 1 den Bescheid. -/
theorem ende39_neben_form35 :
    anerkennungWeggefallen35 .ja none = .ja ∧ anerkennungWeggefallen35 .nein none = .nein ∧
    anerkennungWeggefallen35 .nein (some .schriftlich) = .offen ∧ anerkennungWeggefallen35 .offen none = .offen := by decide

end AustrianLawLean.WGG.EntziehungAnerkennung
