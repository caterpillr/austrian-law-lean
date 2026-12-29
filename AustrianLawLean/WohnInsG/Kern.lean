import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Schutz von Wohnungsinteressenten im Insolvenzfall (§§ 1 bis 3 WohnInsG)

Keine Rechtsauskunft. Siehe README.

Quelle: RIS, Bundesgesetz über den Schutz von Wohnungsinteressenten im Insolvenzfall, BGBl. Nr. 370/1982, Gesetzesnummer 10002568,
Fassung für den 30. Dezember 2026. Dokumentnummern: § 1 `NOR40120192` (ab 1. Juli 2010), § 2 `NOR12032675`, § 3 `NOR12032676` (ab 1. Jänner 1983).

Zitate (wörtlich, RIS):
* § 1: „so hat der Wohnungsinteressent zur Sicherstellung seiner Rückzahlungsforderung ein Pfandrecht an der Liegenschaft.“
* § 2: „Das Konkursgericht (Ausgleichsgericht) hat auf Antrag des Masseverwalters (Ausgleichsverwalters) oder des
  Gläubigerausschusses (Gläubigerbeirats) das Pfandrecht nach § 1 für erloschen zu erklären, wenn die Finanzierung und die
  Ausführung des Bauvorhabens sichergestellt sind und im Fall des Konkurses der Masseverwalter erklärt, die Zusicherungen nach § 1
  zu erfüllen.“
* § 3: „Ist der Bauträger nicht Liegenschaftseigentümer, sondern Bauberechtigter, so gelten die §§ 1 und 2 mit der Maßgabe, daß das
  Pfandrecht nicht an der Liegenschaft, sondern am Baurecht haftet.“
* Art. 11 § 1 (Inkrafttreten, sinngemäß): Das Bundesgesetz gilt seit 1. Jänner 1983.

## Geltungsbeginn

* Das Gesetz tritt nach Art. 11 § 1 am 1. Jänner 1983 in Kraft. Das Modell verlangt für ein Pfandrecht, dass das Verfahren (Konkurs oder
  Ausgleich) am oder nach diesem Tag eröffnet wurde (`inKraft`). Ein früherer Tag ergibt `nochNichtInKraft`, kein Pfandrecht.
  Ein Übergangsrecht für ältere Fälle gibt es im Text nicht; die Regel, dass ein Gesetz nicht zurückwirkt, ist eine Lesart des Modells.
* Die Fassung von § 1 vor dem 1. Juli 2010 (BGBl. I Nr. 29/2010; die Fassung von 1983 bis 30. Juni 2010 ist nicht im Modell) nennt „§ 12 KO und § 12 AO“, die jetzige „§ 12 IO und
  § 12 AO“. Die Rechtsfolge ist in beiden Fassungen dieselbe; das Modell rechnet die jetzige Fassung. Die Verweisung auf die Ausgleichsordnung
  (aufgehoben, Anmerkung des RIS) ist im Text stehen geblieben; siehe „Befunde“.

## Was modelliert ist

* **Das Pfandrecht nach § 1 und § 3:** `pfandrecht`. Die Tatsachen sind Eingaben ohne Voreinstellung (`Sachverhalt`): Eigentum oder
  Baurecht des Bauträgers, schriftliche Zusage, zu errichtender Mietgegenstand, geleistete Beträge, eröffnetes Verfahren, Übergabe vor
  der Eröffnung, Tag der Eröffnung. Alle diese Tatsachen sind feststehend; das Ergebnis ist deshalb ohne Wertung.
* **Das Erlöschen nach § 2:** `erloeschen`. Die Wertungen (Sicherstellung von Finanzierung und Ausführung) sind `Wertung`-Eingaben; ob
  der Masseverwalter erklärt hat, ist eine Tatsache.

## Lesarten

* **Ausgleich ohne Erklärung (§ 2).** Der Text verlangt die Erklärung „im Fall des Konkurses“ und sonst nicht. Das Modell nimmt darum
  im Ausgleichsverfahren keine Erklärung des Ausgleichsverwalters als Voraussetzung. Das ist die wörtliche Lesart; ob der Gesetzgeber
  die Erklärung im Ausgleich übersehen hat, sagt der Text nicht.
* **Ausgleich und Sanierungsverfahren.** Die Ausgleichsordnung ist mit 1. Juli 2010 aufgehoben (BGBl. I Nr. 29/2010): Ein neuer
  Ausgleich kann seither nicht eröffnet werden (`verfahrenUnmoeglich`). Ob das Sanierungsverfahren der Insolvenzordnung ein
  „Konkurs“ im Sinn des § 1 ist, sagt das Gesetz nicht (`offen`). § 2 nennt für es weder Gericht noch Voraussetzungen: Das Erlöschen
  ist `offen`, auch mit einer Erklärung; ohne Antrag oder Sicherstellung bleibt es bei `nein`.
* **Ohne Antrag (§ 2).** Das Gericht erklärt „auf Antrag“. Fehlt ein Antrag zum Zeitpunkt der Prüfung, ist das Ergebnis `nein` für diesen
  Zeitpunkt; ein späterer Antrag ist eine neue Prüfung.
* **Zahlung vor der Eröffnung (§ 1).** Der Text verbindet Zahlung und Eröffnung nur durch „und“. Das Modell nimmt die Zahlung als vor der
  Eröffnung geleistet (Eingabe `zahlungGeleistet`); Zahlungen nach der Eröffnung sind nicht erfasst.
* **Übergabe vor der Eröffnung (§ 1).** „ist vor der Übergabe des Mietgegenstandes … Konkurs … eröffnet worden“: Ist die Übergabe vor der
  Eröffnung erfolgt, entsteht nichts (Eingabe `uebergabeVorEroeffnung`).

## Rechtsprechung

Keine. Die Suche im RIS nach dem Titel des Gesetzes (Justiz, Rechtssätze, Stand 29. Dezember 2026) ergab keinen Treffer; die Suche nach
„Wohnungsinteressent“ in der Justiz blieb ohne Rechtssatz zu § 1 bis § 3. Das Modell hat deshalb keinen Rechtsprechungssatz.

## Befunde

* **Das Pfandrecht hängt an mehreren Tatsachen zugleich.** Fehlt die schriftliche Zusage, die Zahlung, die Errichtung oder die Eröffnung vor der
  Übergabe, entsteht nichts (`wi_ohne_zahlung`, `wi_uebergabe_vor_eroeffnung`, `wi_nicht_zu_errichten`, `wi_ohne_zusage`).
* **Im Konkurs braucht das Erlöschen die Erklärung des Masseverwalters, im Ausgleich nicht.** Gleiche Tatsachen, verschiedenes Ergebnis
  (`wi_konkurs_braucht_erklaerung`). Der Text stellt die Unterscheidung selbst her.
* **Die Verweisung auf die Ausgleichsordnung ist ins Leere gegangen.** § 1 verweist in der jetzigen Fassung auf „§ 12 AO“ mit dem Vermerk
  „aufgehoben durch BGBl. I Nr. 29/2010“. Das Modell rechnet die Verweisung nicht; sie ist im Gesetzestext offen gelassen und wird als offene
  Frage an den Text geführt.

## Nicht modelliert

* § 1 Satz 2: der Rang der bücherlichen Pfandrechte, die vor der Eröffnung begründet wurden, und die Anwendung von § 12 IO (Rangfragen im
  Grundbuch).
* § 2 und § 3: die Entscheidung des Gerichts über den Antrag (Verfahren, Zeitpunkt, Rechtsmittel), das Vorliegen der Sicherstellung als
  Tatfrage (nur als Eingabe), die Wirkung der Löschung im Grundbuch.
* § 3 letzter Satz: dass § 9 Abs 1 des Baurechtsgesetzes im Fall des Baurechts nicht gilt. Das Modell gibt nur den Gegenstand `baurecht` an;
  was das Baurechtsgesetz daraus folgert, ist nicht geprüft.
* Der Begriff des Bauträgers und des Wohnungsinteressenten (wer als Bauträger gilt, welche Zusage „schriftlich“ ist): Tatfragen, als Eingaben
  geführt.
* Art. 11 § 9 (Vollziehung) und das Ausgleichsverfahren nach der Ausgleichsordnung in seinen Einzelheiten.
* § 1 Satz 1 erfasst nur die Einräumung von Mietrechten (Nutzungsrechten); andere Nutzungsverträge fallen nicht unter das Modell.

Stellen ohne Modell:

@nicht-modelliert 10002568/p1/t1/satz2: Rang bücherlicher Pfandrechte und Anwendung des § 12 IO: Rangfragen im Grundbuch.
@nicht-modelliert 10002568/p3/t1/satz2: Ausschluss des § 9 Abs 1 Baurechtsgesetz: Folge in einem anderen Gesetz, nicht geprüft.

-/

-- Modultabelle: §§ 1 bis 3 WohnInsG (Art. 11 § 1: Inkrafttreten) | `wi_pfand_beispiel`, `wi_konkurs_braucht_erklaerung`, `wi_ausgleich_grenze_2010`, `wi_vor_inkrafttreten`, `wi_ohne_antrag`

namespace AustrianLawLean.WohnInsG

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung

/-- Verfahren über das Vermögen des Bauträgers: Konkurs oder Ausgleichsverfahren (§ 1). Dazu als eigener Fall das seit 1. Juli 2010
    mögliche Sanierungsverfahren der Insolvenzordnung, das § 1 nicht nennt. -/
inductive Verfahren where
  | konkurs
  | ausgleich
  | sanierung
  deriving DecidableEq, Repr

/-- Gegenstand des Pfandrechts: die Liegenschaft (§ 1) oder das Baurecht (§ 3). -/
inductive Gegenstand where
  | liegenschaft
  | baurecht
  deriving DecidableEq, Repr

/-- Ergebnis von § 1 und § 3. `keinPfandrecht`: der Tatbestand ist aus den Tatsachen nicht erfüllt (feststehend). `nochNichtInKraft`: das
    Verfahren wurde vor dem Inkrafttreten am 1. Jänner 1983 eröffnet (Art. 11 § 1). `verfahrenUnmoeglich`: ein Verfahren dieser Art konnte
    an diesem Tag nicht eröffnet werden. `offen`: das Gesetz sagt es nicht. -/
inductive Pfandrecht where
  | entsteht (g : Gegenstand)
  | keinPfandrecht
  | nochNichtInKraft
  | verfahrenUnmoeglich
  | offen
  deriving DecidableEq, Repr

/-- Die Tatsachen des § 1 und § 3. Alle Felder sind Pflichtangaben, ohne Voreinstellung.
    `zahlungGeleistet`: die Beträge sind vor der Eröffnung geleistet (Lesart, siehe Kopf).
    `uebergabeVorEroeffnung`: der Mietgegenstand wurde übergeben, bevor das Verfahren eröffnet wurde. -/
structure Sachverhalt where
  /-- Der Bauträger ist Eigentümer der Liegenschaft (§ 1). -/
  eigentuemer : Bool
  /-- Der Bauträger ist Bauberechtigter (§ 3). -/
  bauberechtigter : Bool
  /-- Die Einräumung von Mietrechten wurde schriftlich zugesichert (§ 1). -/
  schriftlichZugesichert : Bool
  /-- Der Mietgegenstand ist eine zu errichtende Wohnung oder Räumlichkeit (§ 1). -/
  zuErrichten : Bool
  /-- Der Wohnungsinteressent hat Beträge für die Grund-, Bau- oder sonstigen Kosten geleistet (§ 1). -/
  zahlungGeleistet : Bool
  /-- Über das Vermögen des Bauträgers wurde ein Verfahren eröffnet (§ 1); `none`: keines. -/
  verfahren : Option Verfahren
  /-- Der Mietgegenstand wurde übergeben, bevor das Verfahren eröffnet wurde (§ 1: Eröffnung „vor der Übergabe“). -/
  uebergabeVorEroeffnung : Bool
  /-- Tag der Eröffnung des Verfahrens. -/
  eroeffnet : Datum

/-- Gilt das Gesetz für die Eröffnung? Art. 11 § 1: Inkrafttreten am 1. Jänner 1983. -/
def inKraft (s : Sachverhalt) : Bool :=
  Datum.le ⟨1983, 1, 1⟩ s.eroeffnet

/-- Der Gegenstand des Pfandrechts nach § 1 und § 3: die Liegenschaft, wenn der Bauträger Eigentümer ist (§ 1); sonst das Baurecht, wenn er
    Bauberechtigter ist (§ 3 Satz 1); sonst keiner (`none`: das Gesetz trifft den Bauträger nicht).

    @key 10002568/p3/t1/satz1 -/
def gegenstand (s : Sachverhalt) : Option Gegenstand :=
  if s.eigentuemer then some .liegenschaft
  else if s.bauberechtigter then some .baurecht
  else none

/-- Das Pfandrecht des Wohnungsinteressenten nach § 1 (mit § 3). Entsteht, wenn der Bauträger Eigentümer oder Bauberechtigter ist, die
    Zusage schriftlich erfolgte, der Mietgegenstand zu errichten ist, Beträge geleistet wurden, ein Verfahren eröffnet wurde und die
    Übergabe nicht vor der Eröffnung lag.

    @key 10002568/p1/t1/satz1 -/
def pfandrecht (s : Sachverhalt) : Pfandrecht :=
  if !inKraft s then .nochNichtInKraft
  else match s.verfahren, gegenstand s with
    | some v, some g =>
      if s.schriftlichZugesichert && s.zuErrichten && s.zahlungGeleistet && !s.uebergabeVorEroeffnung then
        let neu := Datum.le ⟨2010, 7, 1⟩ s.eroeffnet
        match v with
        | .konkurs => .entsteht g
        | .ausgleich => if neu then .verfahrenUnmoeglich else .entsteht g
        | .sanierung => if neu then .offen else .verfahrenUnmoeglich
      else .keinPfandrecht
    | _, _ => .keinPfandrecht

/-- Erlöschen des Pfandrechts nach § 2: Das Konkursgericht (Ausgleichsgericht) erklärt es auf Antrag (des Masse- bzw.
    Ausgleichsverwalters oder des Gläubigerausschusses bzw. -beirats) für erloschen, wenn Finanzierung und
    Ausführung sichergestellt sind und im Konkurs der Masseverwalter erklärt, die Zusicherungen zu erfüllen. Im Ausgleich nennt der Text
    diese Erklärung nicht (Lesart, siehe Kopf). Für das Sanierungsverfahren sagt § 2 nichts: offen. Ohne Antrag oder ohne
    Sicherstellung `nein` für den Zeitpunkt.

    @key 10002568/p2/t1 -/
def erloeschen (v : Verfahren) (antrag : Bool) (finanzierung ausfuehrung : Wertung) (erklaert : Bool) : Wertung :=
  let erklaerung : Wertung := match v with
    | .konkurs => Wertung.ofBool erklaert
    | .ausgleich => .ja
    | .sanierung => .offen
  Wertung.und (Wertung.ofBool antrag) (Wertung.und (Wertung.und finanzierung ausfuehrung) erklaerung)

/-! ## Muster und Sätze -/

/-- Muster (Beispiel): Bauträger ist Eigentümer, Zusage schriftlich, Wohnung zu errichten, Beträge bezahlt, Konkurs am 1. März 2027,
    Übergabe noch nicht erfolgt. -/
def musterWohnung : Sachverhalt :=
  { eigentuemer := true, bauberechtigter := false, schriftlichZugesichert := true, zuErrichten := true,
    zahlungGeleistet := true, verfahren := some .konkurs, uebergabeVorEroeffnung := false, eroeffnet := ⟨2027, 3, 1⟩ }

/-- Das Muster entsteht als Pfandrecht an der Liegenschaft. -/
theorem wi_pfand_beispiel : pfandrecht musterWohnung = .entsteht .liegenschaft := by
  decide

/-- Ohne geleistete Beträge entsteht kein Pfandrecht (das Muster ist sonst gleich). -/
theorem wi_ohne_zahlung :
    pfandrecht { musterWohnung with zahlungGeleistet := false } = .keinPfandrecht := by
  decide

/-- Übergabe vor der Eröffnung: kein Pfandrecht; Übergabe nach der Eröffnung: Pfandrecht. -/
theorem wi_uebergabe_vor_eroeffnung :
    pfandrecht { musterWohnung with uebergabeVorEroeffnung := true } = .keinPfandrecht ∧
    pfandrecht { musterWohnung with uebergabeVorEroeffnung := false } = .entsteht .liegenschaft := by
  decide

/-- Eine bereits bestehende Wohnung fällt nicht unter § 1 (nur „zu errichtende“). -/
theorem wi_nicht_zu_errichten :
    pfandrecht { musterWohnung with zuErrichten := false } = .keinPfandrecht := by
  decide

/-- Nur Bauberechtigter: das Pfandrecht haftet am Baurecht (§ 3). Weder Eigentümer noch Bauberechtigter: kein Pfandrecht nach diesem Gesetz. -/
theorem wi_baurecht_statt_liegenschaft :
    pfandrecht { musterWohnung with eigentuemer := false, bauberechtigter := true } = .entsteht .baurecht ∧
    pfandrecht { musterWohnung with eigentuemer := false } = .keinPfandrecht := by
  decide

/-- Ohne Verfahren entsteht kein Pfandrecht. -/
theorem wi_ohne_verfahren :
    pfandrecht { musterWohnung with verfahren := none } = .keinPfandrecht := by
  decide

/-- Eröffnung am 31. Dezember 1982: das Gesetz ist noch nicht in Kraft; am 1. Jänner 1983: es gilt. -/
theorem wi_vor_inkrafttreten :
    pfandrecht { musterWohnung with eroeffnet := ⟨1982, 12, 31⟩ } = .nochNichtInKraft ∧
    pfandrecht { musterWohnung with eroeffnet := ⟨1983, 1, 1⟩ } = .entsteht .liegenschaft := by
  decide

/-- Konkurs, Antrag gestellt, Sicherstellung gegeben, Masseverwalter erklärt: Erlöschen `ja`. Ohne die Erklärung des Masseverwalters im
    Konkurs: `nein`. Im Ausgleich braucht es keine Erklärung des Ausgleichsverwalters: `ja`. -/
theorem wi_konkurs_braucht_erklaerung :
    erloeschen .konkurs true .ja .ja true = .ja ∧
    erloeschen .konkurs true .ja .ja false = .nein ∧
    erloeschen .ausgleich true .ja .ja false = .ja := by
  decide

/-- Im Sanierungsverfahren ist das Erlöschen offen, ob erklärt wurde oder nicht; ohne Antrag oder Sicherstellung `nein`. -/
example : erloeschen .sanierung true .ja .ja true = .offen ∧ erloeschen .sanierung true .ja .ja false = .offen ∧
    erloeschen .sanierung false .ja .ja true = .nein ∧ erloeschen .sanierung true .nein .ja true = .nein := by
  decide

/-- Ohne Antrag erklärt das Gericht nichts (`nein` für diesen Zeitpunkt), auch wenn alles andere feststeht. -/
theorem wi_ohne_antrag :
    erloeschen .konkurs false .ja .ja true = .nein ∧ erloeschen .ausgleich false .ja .ja true = .nein := by
  decide

/-- Eine offene Sicherstellung bleibt offen; ein feststehendes `nein` (keine Sicherstellung der Ausführung) entscheidet. -/
theorem wi_offen_bleibt :
    erloeschen .ausgleich true .offen .ja true = .offen ∧
    erloeschen .ausgleich true .nein .offen true = .nein := by
  decide

/-- Ein Ausgleich konnte bis 30. Juni 2010 eröffnet werden, seit 1. Juli 2010 nicht mehr; beim Sanierungsverfahren ist es offen. -/
theorem wi_ausgleich_grenze_2010 :
    pfandrecht { musterWohnung with verfahren := some .ausgleich, eroeffnet := ⟨2010, 6, 30⟩ } = .entsteht .liegenschaft ∧
    pfandrecht { musterWohnung with verfahren := some .ausgleich, eroeffnet := ⟨2010, 7, 1⟩ } = .verfahrenUnmoeglich ∧
    pfandrecht { musterWohnung with verfahren := some .sanierung, eroeffnet := ⟨2010, 6, 30⟩ } = .verfahrenUnmoeglich ∧
    pfandrecht { musterWohnung with verfahren := some .sanierung } = .offen := by
  decide

/-- Ohne schriftliche Zusage entsteht kein Pfandrecht. -/
theorem wi_ohne_zusage : pfandrecht { musterWohnung with schriftlichZugesichert := false } = .keinPfandrecht := by
  decide

/-- Satz: Ein Pfandrecht entsteht nur, wenn Zusage, Errichtung und Zahlung vorliegen, ein Verfahren eröffnet ist und der
    Mietgegenstand nicht schon vor der Eröffnung übergeben war. (Eigentum oder Baurecht und Inkrafttreten stehen nicht im Schluss.) -/
theorem wi_entsteht_nur_wenn (s : Sachverhalt) (g : Gegenstand) (h : pfandrecht s = .entsteht g) :
    s.schriftlichZugesichert = true ∧ s.zuErrichten = true ∧ s.zahlungGeleistet = true ∧
    s.uebergabeVorEroeffnung = false ∧ s.verfahren.isSome = true := by
  unfold pfandrecht at h
  split at h
  · cases h
  · split at h
    · split at h
      · rename_i hc
        simp only [Bool.and_eq_true, Bool.not_eq_true'] at hc
        exact ⟨hc.1.1.1, hc.1.1.2, hc.1.2, hc.2, by simp_all⟩
      · cases h
    · cases h

end AustrianLawLean.WohnInsG
