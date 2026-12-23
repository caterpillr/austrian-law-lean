import AustrianLawLean.BAO.Fristen
import AustrianLawLean.FinStrG.Geltung
import AustrianLawLean.StGB.Koerperverletzung

/-!
# Befangenheit und Ablehnung (§§ 72 bis 74 FinStrG)

Fassung: RIS, geltende Fassung am 23. Dezember 2026, CC BY 4.0. § 72 `NOR40273568`, § 73 `NOR40149213`, § 74 `NOR40144892`; Angehörige: § 72 StGB (`StGB.Koerperverletzung.istAngehoeriger72`).

* **§ 72 Abs 1:** Organe haben sich zu enthalten, „a) wenn es sich um ihre eigene Finanzstrafsache oder um jene eines ihrer Angehörigen (§ 72 StGB) oder jene einer Person unter ihrer gesetzlichen Vertretung handelt; b) wenn sie als Vertreter des Beschuldigten oder eines Nebenbeteiligten bestellt sind oder innerhalb der letzten fünf Jahre bestellt waren, als Zeugen oder Sachverständige vernommen wurden oder vernommen werden sollen oder als Anzeiger aufgetreten sind“; c) und d) bei Vorbefassung, als Mitglied eines Spruchsenates oder bei der Entscheidung über Rechtsmittel; „e) wenn sonstige wichtige Gründe vorliegen, die geeignet sind, ihre volle Unbefangenheit in Zweifel zu ziehen“.
* **§ 72 Abs 2:** Bei Gefahr im Verzug nimmt „auch das befangene Organ“ unaufschiebbare Amtshandlungen vor; „dies gilt nicht in den im Abs. 1 lit. a bezeichneten Fällen“.
* **§ 73:** Beschuldigter, Nebenbeteiligte und Amtsbeauftragter können „in jeder Lage des Verfahrens“ ablehnen.
* **§ 74 Abs 1:** Die Ablehnung eines Senatsmitglieds ist „binnen drei Tagen nach Zustellung der Vorladung zur mündlichen Verhandlung geltend zu machen“; „Bei Stimmengleichheit gibt die Stimme des Vorsitzenden den Ausschlag.“
* **§ 74 Abs 2:** Kommt der Grund erst später hervor, „ist die Ablehnung unverzüglich nach Kenntnis eines Ablehnungsgrundes, spätestens jedoch bis zum Ende der Beweisaufnahme in der mündlichen Verhandlung geltend zu machen. In diesem Fall entscheidet über die Ablehnung der Senat selbst.“
* **§ 74 Abs 3:** Sonst ist „spätestens vor Beginn der Amtshandlung“ abzulehnen.
* **§ 74 Abs 4:** Gegen die Entscheidung „ist ein abgesondertes Rechtsmittel nicht zulässig“.

Früher: § 72 `NOR40205280` (seit 15. August 2018 mit den Angehörigen nach § 72 StGB, davor § 25 BAO: `none`), § 74 `NOR40123240` (Abs 2 mit dem Ende der Beweisaufnahme seit 2011, davor `NOR40032074`).

## Rechtsprechung

Abfragen am 23. Dezember 2026 nach Norm: § 72 (VwGH 20, fünfzehn gelesen), § 73 (VwGH 4), § 74 (VwGH 9). Das Bundesfinanzgericht ist nicht durchsucht.

* **VwGH 93/15/0096:** »Die Dreitagesfrist des § 74 Abs 1 FinStrG gilt für alle Ablehnungsanträge.« **VwGH 89/13/0164:** Sie gilt nur für Gründe, »die schon vor oder doch in der dreitägigen Frist hervorgekommen sind«.
* **VwGH 2011/16/0045:** Für die sonstigen wichtigen Gründe zählt, ob ein Beteiligter »bei vernünftiger Würdigung aller konkreten Umstände Anlass hat«, an der Unvoreingenommenheit zu zweifeln. **VwGH 2000/16/0737:** Es kommt auf den »äußeren Anschein der Parteilichkeit« an.
* **VwGH 90/13/0211:** Lehnt der Vorsitzende eine Vertagung »rechtlich vertretbar« ab oder beginnt er verspätet, macht ihn das noch nicht befangen. **VwGH 2002/14/0060:** ebenso wenig, dass ein Mitglied des Berufungssenates schon an der früheren Aufhebung mitgewirkt hat.
* **VwGH 93/13/0167:** »Befangen sein kann nur ein Organwalter, nicht aber eine Behörde«.
* **VwGH Ra 2019/16/0160:** Mit der Entscheidung der Rechtsmittelinstanz ist der Mangel eines befangenen Organs erster Instanz behoben. **VwGH 92/15/0050:** Eine Entscheidung ohne abgesondertes Rechtsmittel ist auch vor dem VwGH nicht für sich bekämpfbar.

## Befunde

* **Wird ein Beisitzer abgelehnt, entscheidet der Vorsitzende allein** (`im_spruchsenat_entscheidet_vorsitzender`): Es stimmen nur zwei ab, und seine Stimme gibt den Ausschlag. Beim Bundesfinanzgericht mit seinen vier Mitgliedern ist das anders (`beim_bfg_ueberstimmbar`).
* **Kommt der Grund erst nach den drei Tagen hervor, entscheidet immer der Senat selbst** (`ablehnung_entscheider_beispiele`), auch wenn sich die Ablehnung gegen den Vorsitzenden richtet.

## Nicht modelliert

* Ob ein wichtiger Grund vorliegt und ob unverzüglich abgelehnt wurde: Eingaben. Folgen eines Verstoßes für das Erkenntnis.
* Fünf Jahre (lit b): Das Gesetz sagt nicht, von welchem Tag an zurückzurechnen ist; hier vom Tag der Amtshandlung, der letzte Tag der Vertretung zählt mit.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 72 bis 74 FinStrG (Befangenheit, Ablehnung, Entscheidung darüber), VwGH 93/15/0096, 89/13/0164 | `finstrg_befangen_beispiele`, `rechtzeitig_im_senat_beispiele`, `im_spruchsenat_entscheidet_vorsitzender`, `ablehnung_entscheider_beispiele`

namespace AustrianLawLean.FinStrG.Befangenheit

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Datum (plusJahre)
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.StGB.Koerperverletzung (Beziehung istAngehoeriger72)
open Geltung (seit)

/-! ## Gründe (§ 72 Abs 1) -/

/-- Wessen Finanzstrafsache es ist, vom Organ aus gesehen (§ 72 Abs 1 lit a). -/
inductive Sache where
  | eigene
  /-- Sache einer Person, die zum Organ in dieser Beziehung steht (§ 72 StGB). Nach einer Scheidung ist `fremd` einzusetzen: § 72 StGB erfasst frühere Ehegatten nicht. -/
  | andererPerson (b : Beziehung)
  /-- Sache einer Person unter der gesetzlichen Vertretung des Organs. -/
  | gesetzlichVertretener
  deriving DecidableEq, Repr

/-- In welcher Rolle das Organ jetzt tätig wird. -/
inductive Rolle where
  /-- Mitglied eines Spruchsenates (lit c). -/
  | spruchsenat
  /-- Entscheidung über ein Rechtsmittel (lit d). -/
  | rechtsmittel
  /-- Jede andere Amtshandlung. -/
  | sonst
  deriving DecidableEq, Repr

/-- Tatsachen und Wertungen zu § 72 Abs 1. -/
structure Lage where
  sache : Sache
  /-- lit b: letzter Tag, an dem das Organ Vertreter des Beschuldigten oder eines Nebenbeteiligten war (`some` auch bei aufrechter Vertretung: heutiger Tag). -/
  vertretungBis : Option Datum
  /-- lit b: als Zeuge oder Sachverständiger vernommen oder zu vernehmen, oder als Anzeiger aufgetreten. -/
  zeugeOderAnzeiger : Bool
  rolle : Rolle
  /-- lit c, d: im Untersuchungsverfahren dieser Strafsache oder im zusammenhängenden Abgabenverfahren tätig gewesen. -/
  vorbefasst : Bool
  /-- lit d: an der angefochtenen Entscheidung mitgewirkt. -/
  mitgewirkt : Bool
  /-- lit e: sonst ein wichtiger Grund, der geeignet ist, die volle Unbefangenheit in Zweifel zu ziehen. -/
  wichtigerGrund : Wertung
  deriving DecidableEq, Repr

/-- § 72 Abs 1 lit a (Fassung seit 15. August 2018). -/
def litA : Sache → Bool
  | .eigene | .gesetzlichVertretener => true
  | .andererPerson b => istAngehoeriger72 b

/-- § 72 Abs 1 lit b: Vertreter „innerhalb der letzten fünf Jahre“, Zeuge, Sachverständiger oder Anzeiger. Liegt das Ende der Vertretung genau fünf Jahre zurück, zählt der Tag noch mit. -/
def litB (tag : Datum) (l : Lage) : Bool :=
  l.zeugeOderAnzeiger || (match l.vertretungBis with
    | none => false
    | some b => !Datum.lt (plusJahre b 5) tag)

/-- § 72 Abs 1 lit c und d: Vorbefassung, je nach der jetzigen Rolle. -/
def litCD (l : Lage) : Bool :=
  match l.rolle with
  | .spruchsenat => l.vorbefasst
  | .rechtsmittel => l.vorbefasst || l.mitgewirkt
  | .sonst => false

/-- § 72 Abs 1 (seit 15. August 2018): Ist das Organ befangen? `none` davor (andere Angehörige, § 25 BAO). -/
def befangen (tag : Datum) (l : Lage) : Option Wertung :=
  if !seit .milderung2018 tag then none else some (if litA l.sache || litB tag l || litCD l then .ja else l.wichtigerGrund)

/-- Beispiel: ein Organ ohne Berührung mit der Sache. -/
def musterOrgan : Lage := ⟨.andererPerson .fremd, none, false, .sonst, false, false, .nein⟩

/-- Beispiele zu jedem Grund, mit den Grenztagen der fünf Jahre (Vertretung bis 2. März 2021). -/
theorem finstrg_befangen_beispiele :
    let b := fun l => befangen ⟨2026, 3, 2⟩ l
    b musterOrgan = some .nein ∧ b { musterOrgan with sache := .eigene } = some .ja ∧ b { musterOrgan with sache := .andererPerson .ehegatte } = some .ja ∧ b { musterOrgan with sache := .gesetzlichVertretener } = some .ja ∧
    b { musterOrgan with vertretungBis := some ⟨2021, 3, 2⟩ } = some .ja ∧ b { musterOrgan with vertretungBis := some ⟨2021, 3, 1⟩ } = some .nein ∧ b { musterOrgan with zeugeOderAnzeiger := true } = some .ja ∧
    b { musterOrgan with vorbefasst := true } = some .nein ∧ b { musterOrgan with rolle := .spruchsenat, vorbefasst := true } = some .ja ∧ b { musterOrgan with rolle := .spruchsenat, mitgewirkt := true } = some .nein ∧
    b { musterOrgan with rolle := .rechtsmittel, vorbefasst := true } = some .ja ∧ b { musterOrgan with rolle := .rechtsmittel, mitgewirkt := true } = some .ja ∧ b { musterOrgan with wichtigerGrund := .offen } = some .offen ∧ b { musterOrgan with wichtigerGrund := .ja } = some .ja ∧
    befangen ⟨2018, 8, 14⟩ musterOrgan = none ∧ befangen ⟨2018, 8, 15⟩ musterOrgan = some .nein := by
  decide +kernel

/-- § 72 Abs 2: Darf (und muss) das befangene Organ trotzdem handeln? Nur bei Gefahr im Verzug, wenn die Vertretung nicht sogleich zu bewirken ist, nur Unaufschiebbares und nie in den Fällen der lit a. -/
def handeltTrotzdem (s : Sache) (gefahrImVerzug vertretungNichtSogleich unaufschiebbar : Bool) : Bool := !litA s && gefahrImVerzug && vertretungNichtSogleich && unaufschiebbar

/-- Beispiele zur Gefahr im Verzug. -/
theorem handelt_trotzdem_beispiele :
    handeltTrotzdem (.andererPerson .fremd) true true true = true ∧ handeltTrotzdem (.andererPerson .geschwister) true true true = false ∧ handeltTrotzdem .eigene true true true = false ∧
    handeltTrotzdem (.andererPerson .fremd) false true true = false ∧ handeltTrotzdem (.andererPerson .fremd) true false true = false ∧ handeltTrotzdem (.andererPerson .fremd) true true false = false := by
  decide

/-! ## Ablehnung: wann (§ 74 Abs 1 bis 3) -/

/-- Wer abgelehnt wird. -/
inductive Abgelehnter where
  /-- Ein Beisitzer oder der Schriftführer eines Senates. -/
  | mitgliedOderSchriftfuehrer
  /-- Der Vorsitzende oder wenigstens zwei Mitglieder eines Spruchsenates. -/
  | vorsitzenderOderZweiSpruchsenat
  /-- Der Vorsitzende oder wenigstens zwei Mitglieder eines Senates des Bundesfinanzgerichts. -/
  | vorsitzenderOderZweiBfg
  /-- Ein anderes Organ der Finanzstrafbehörde. -/
  | organBehoerde
  /-- Der Vorstand der Finanzstrafbehörde. -/
  | vorstand
  /-- Ein anderes Organ des Bundesfinanzgerichts, etwa ein Einzelrichter. -/
  | organBfg
  /-- Der Präsident des Bundesfinanzgerichts. -/
  | praesident
  deriving DecidableEq, Repr

/-- Bezieht sich die Ablehnung auf ein Senatsmitglied (Abs 1 und 2) oder nicht (Abs 3)? -/
def Abgelehnter.imSenat : Abgelehnter → Bool
  | .mitgliedOderSchriftfuehrer | .vorsitzenderOderZweiSpruchsenat | .vorsitzenderOderZweiBfg => true
  | .organBehoerde | .vorstand | .organBfg | .praesident => false

/-- Zeitablauf einer Ablehnung im Senatsverfahren. -/
structure Zeiten where
  /-- Zustellung der Vorladung zum ersten Termin der mündlichen Verhandlung. -/
  vorladung : Datum
  /-- Tag, an dem der Ablehnungsgrund bekannt wurde. -/
  bekannt : Datum
  /-- Tag der Ablehnung. -/
  ablehnung : Datum
  /-- Ohne unnötigen Aufschub nach Kenntnis erklärt (Abs 2: „unverzüglich“). -/
  unverzueglich : Wertung
  /-- Vor dem Ende der Beweisaufnahme erklärt. -/
  vorEndeBeweisaufnahme : Bool
  deriving DecidableEq, Repr

/-- § 74 Abs 1: letzter Tag der drei Tage nach Zustellung der Vorladung, nach § 108 BAO (§ 56 Abs 2). -/
def dreiTageBis (k : AVG.Fristen.Kalender) (vorladung : Datum) : Datum := Datum.ofTag (BAO.Fristen.fristEnde k (.tage 3) vorladung)

/-- § 74 Abs 1 und 2 (seit 2011): Ist die Ablehnung eines Senatsmitglieds rechtzeitig? Innerhalb der drei Tage immer; danach nur, wenn der Grund erst nach ihrem Ablauf hervorgekommen ist, dann unverzüglich und bis zum Ende der Beweisaufnahme. Liegt die Ablehnung vor dem Tag, an dem der Grund bekannt wurde, passen die Angaben nicht zusammen: `offen`. -/
def rechtzeitigImSenat (k : AVG.Fristen.Kalender) (z : Zeiten) : Wertung :=
  if Datum.lt z.ablehnung z.bekannt then .offen
  else if !Datum.lt (dreiTageBis k z.vorladung) z.ablehnung then .ja
  else if Datum.lt (dreiTageBis k z.vorladung) z.bekannt && z.vorEndeBeweisaufnahme then z.unverzueglich
  else .nein

/-- Beispiel: Vorladung am Montag, 2. März 2026, zugestellt; der Grund war schon bekannt. -/
def musterZeiten : Zeiten := ⟨⟨2026, 3, 2⟩, ⟨2026, 3, 2⟩, ⟨2026, 3, 5⟩, .ja, true⟩

/-- Beispiele zur Rechtzeitigkeit: Donnerstag, 5. März, geht noch, Freitag nicht mehr; ein erst später bekannter Grund rettet nur, wer sofort und vor Ende der Beweisaufnahme ablehnt. -/
theorem rechtzeitig_im_senat_beispiele :
    let r := rechtzeitigImSenat AVG.Fristen.kalender2026
    dreiTageBis AVG.Fristen.kalender2026 ⟨2026, 3, 2⟩ = ⟨2026, 3, 5⟩ ∧ r musterZeiten = .ja ∧ r { musterZeiten with ablehnung := ⟨2026, 3, 6⟩ } = .nein ∧ r { musterZeiten with bekannt := ⟨2026, 3, 5⟩, ablehnung := ⟨2026, 3, 6⟩ } = .nein ∧
    r { musterZeiten with bekannt := ⟨2026, 3, 20⟩, ablehnung := ⟨2026, 3, 20⟩ } = .ja ∧ r { musterZeiten with bekannt := ⟨2026, 3, 20⟩, ablehnung := ⟨2026, 3, 20⟩, vorEndeBeweisaufnahme := false } = .nein ∧
    r { musterZeiten with bekannt := ⟨2026, 3, 20⟩, ablehnung := ⟨2026, 4, 20⟩, unverzueglich := .nein } = .nein ∧ r { musterZeiten with bekannt := ⟨2026, 3, 20⟩, ablehnung := ⟨2026, 3, 27⟩, unverzueglich := .offen } = .offen ∧ r { musterZeiten with bekannt := ⟨2026, 3, 4⟩, ablehnung := ⟨2026, 3, 3⟩ } = .offen ∧ r { musterZeiten with bekannt := ⟨2026, 3, 4⟩, ablehnung := ⟨2026, 3, 4⟩ } = .ja := by
  decide +kernel

/-! ## Ablehnung: wer entscheidet (§ 74 Abs 1 bis 3) -/

/-- Wer über die Ablehnung entscheidet. -/
inductive Entscheider where
  /-- Der Senat ohne das abgelehnte Mitglied. -/
  | senat
  | vorstandFinanzstrafbehoerde
  | praesidentBfg
  | bundesministerium
  /-- Die nach § 5 Abs 3 BFGG berufene Vertretung des Präsidenten. -/
  | vertretungPraesident
  deriving DecidableEq, Repr

/-- § 74 Abs 1 bis 3 (seit 2014): Wer entscheidet? `nachtraeglich`: Der Grund ist erst nach den drei Tagen hervorgekommen (Abs 2), dann entscheidet bei Senatsmitgliedern immer „der Senat selbst“. `none` vor 2014. -/
def entscheider (tag : Datum) (a : Abgelehnter) (nachtraeglich : Bool) : Option Entscheider :=
  if !seit .bundesfinanzgericht2014 tag then none
  else some (if nachtraeglich && a.imSenat then .senat
    else match a with
      | .mitgliedOderSchriftfuehrer => .senat
      | .vorsitzenderOderZweiSpruchsenat | .organBehoerde => .vorstandFinanzstrafbehoerde
      | .vorsitzenderOderZweiBfg | .organBfg => .praesidentBfg
      | .vorstand => .bundesministerium
      | .praesident => .vertretungPraesident)

/-- Beispiele: zuständige Stelle für jeden Abgelehnten, rechtzeitig und nachträglich. -/
theorem ablehnung_entscheider_beispiele :
    let e := fun a n => entscheider ⟨2026, 3, 2⟩ a n
    e .mitgliedOderSchriftfuehrer false = some .senat ∧ e .vorsitzenderOderZweiSpruchsenat false = some .vorstandFinanzstrafbehoerde ∧ e .vorsitzenderOderZweiBfg false = some .praesidentBfg ∧ e .vorsitzenderOderZweiSpruchsenat true = some .senat ∧
    e .vorsitzenderOderZweiBfg true = some .senat ∧ e .organBehoerde false = some .vorstandFinanzstrafbehoerde ∧ e .organBehoerde true = some .vorstandFinanzstrafbehoerde ∧ e .vorstand false = some .bundesministerium ∧ e .vorstand true = some .bundesministerium ∧
    e .organBfg false = some .praesidentBfg ∧ e .organBfg true = some .praesidentBfg ∧ e .praesident false = some .vertretungPraesident ∧ e .praesident true = some .vertretungPraesident ∧
    entscheider ⟨2013, 12, 31⟩ .organBfg false = none ∧ entscheider ⟨2014, 1, 1⟩ .organBfg false = some .praesidentBfg := by
  decide +kernel

/-- § 74 Abs 1 Satz 3: Gibt der Senat der Ablehnung statt? Mehrheit; „Bei Stimmengleichheit gibt die Stimme des Vorsitzenden den Ausschlag.“ `dafuer` und `dagegen` enthalten die Stimme des Vorsitzenden. -/
def senatGibtStatt (dafuer dagegen : Nat) (vorsitzenderDafuer : Bool) : Bool := decide (dagegen < dafuer) || (decide (dafuer = dagegen) && vorsitzenderDafuer)

/-- **Befund:** Wird ein Beisitzer des Spruchsenates abgelehnt, stimmen nur noch zwei Mitglieder ab, der Vorsitzende (`v`) und der andere Beisitzer (`b`): Es entscheidet allein der Vorsitzende. -/
theorem im_spruchsenat_entscheidet_vorsitzender (v b : Bool) : senatGibtStatt (v.toNat + b.toNat) ((!v).toNat + (!b).toNat) v = v := by
  cases v <;> cases b <;> rfl

/-- Beim Bundesfinanzgericht stimmen drei Mitglieder ab: Dort können die beiden anderen den Vorsitzenden überstimmen. -/
theorem beim_bfg_ueberstimmbar : senatGibtStatt 2 1 false = true ∧ senatGibtStatt 1 2 true = false := by
  decide

end AustrianLawLean.FinStrG.Befangenheit
