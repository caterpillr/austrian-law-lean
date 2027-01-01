import AustrianLawLean.LAG.Betriebsuebergang
import AustrianLawLean.ArbVG.Betriebsvereinbarung
import AustrianLawLean.AUeG.Pflichten
import AustrianLawLean.LAG.Elternkarenz

/-!
# Landarbeitsgesetz 2021: Betriebsvereinbarung und Überlassung im Arbeitnehmerschutz (§§ 129 bis 132, 151, 152 LAG)

Fassung: RIS, geltende Fassung am 1. Jänner 2027, Landarbeitsgesetz 2021 (LAG, Gesetzesnummer `20011524`), CC BY 4.0. § 129 (`NOR40232748`), § 130 (`NOR40232749`), § 131 (`NOR40232750`), § 132 (`NOR40232751`), § 151 (`NOR40232770`), § 152 (`NOR40232771`).

Zitate:
* **§ 130 Abs 2 LAG:** „Enthält die Betriebsvereinbarung keine Bestimmung über ihren Wirksamkeitsbeginn, so tritt ihre Wirkung mit dem auf den Tag der Unterzeichnung folgenden Tag ein.“
* **§ 132 Abs 3 Satz 3 LAG** (gekürzt): nach Übergang, Verselbständigung, Zusammenschluss oder Aufnahme kann eine nachteilige Einzelvereinbarung nach Kündigung der Betriebsvereinbarung „nicht vor Ablauf eines Jahres“ abgeschlossen werden.

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

RIS (Justiz), Abfragen „LAG §N“ zu den Paragraphen dieses Moduls am 1. Jänner 2027: keine Treffer. Das heißt nur, dass unter dieser Norm nichts anderes verzeichnet ist; VwGH und VfGH wurden nicht abgefragt. Die Rechtssätze zu §§ 29 bis 32 ArbVG (`ArbVG.Betriebsvereinbarung`) sind Entscheidungen zum ArbVG.

## Vergleich mit ArbVG und AÜG

§§ 129 bis 132 entsprechen §§ 29 bis 32 ArbVG. Abweichend: Vertragspartner ist keine Konzernvertretung; nach Wirksamwerden gehen Ausfertigungen auch an die Berufsvereinigungen, die den zugrunde liegenden Kollektivvertrag geschlossen haben (`lag_bvAusfertigung_berufsvereinigungen`); die Sonderregeln für Heimarbeit und § 96 ArbVG fehlen. § 152 Abs 1, 4 und 5 entsprechen § 6 Abs 1, 3 und 4 AÜG und sind daraus definiert; Abs 3 (Regeln des Beschäftigerbetriebs) steht nicht in § 6 AÜG, sondern in dessen § 10 Abs 3. Dort gelten sie für Aspekte der Arbeitszeit und des Urlaubs; das LAG verteilt das auf zwei Stellen: § 152 Abs 3 (Arbeitszeit) und § 73 Abs 3 (Urlaub und vertragsrechtliche Aspekte der Arbeitszeit, `LAG.Ueberlassung`). Im Ergebnis ist das keine Abweichung.

## Annahmen und Lesarten

1. Ob eine Angelegenheit der Betriebsvereinbarung vorbehalten ist, ob sie kundgemacht ist und ob die Schlichtungsstelle angerufen werden kann (erzwingbare Vereinbarung), sind Eingaben.
2. Das Jahr des § 132 Abs 3 endet mit dem Jahrestag. Es ist eine Sperre und keine Frist für eine Handlung; ein freier Tag am Ende verlängert sie daher nicht (Lesart).

## Nicht modelliert

* `@nicht-modelliert 20011524/p129/abs2: Bestand der beim Inkrafttreten geltenden Betriebsvereinbarungen, Übergangsrecht ohne Rechengröße`
* `@nicht-modelliert 20011524/p131/abs2/satz3: Verweis auf § 117 Abs 4 (`LAG.Kollektivvertrag.lag_gemeinsamZuVergleichen`), Ergebnis geht als Wertung `guenstiger` ein`
* `@nicht-modelliert 20011524/p152/abs2: Hinweispflicht der Überlasserin ohne eigene Rechtsfolge`

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 129 bis 132, 151, 152 LAG (Betriebsvereinbarung, Ermächtigung, Überlassung) | `lag_bvAusfertigung_berufsvereinigungen`, `lag_bv_ereignisse`, `lag_bv_ueberlassung_beispiele`

namespace AustrianLawLean.LAG.Betriebsvereinbarung

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.AVG.Fristen (kalender2026)
open AustrianLawLean.LAG.Elternkarenz (bisZum)
open AustrianLawLean.ArbVG.Betriebsvereinbarung (BvAbschluss BvWirkung BvSorte BvKuendigung BvErloschen BvNachwirkung)
open AustrianLawLean.AUeG.Pflichten (Rolle Frage)

/-! ### §§ 129, 130: Begriff und Beginn -/

/-- § 129 Abs 1, § 130 Abs 1 LAG: Hat die Vereinbarung normative Wirkung? Schriftform, Partner (Betriebsinhaber und Betriebsrat), Vorbehalt durch Gesetz oder Kollektivvertrag und Kundmachung.
    @key 20011524/p129/abs1 -/
def lag_bvWirkung (a : BvAbschluss) : BvWirkung := AustrianLawLean.ArbVG.Betriebsvereinbarung.bvWirkung a

/-- § 130 Abs 1 LAG: Aufgelegt im Betrieb oder an sichtbarer, allen zugänglicher Stelle angeschlagen.
    @key 20011524/p130/abs1 -/
def lag_bvKundgemacht (aufgelegt angeschlagenFuerAlleZugaenglich : Bool) : Bool := aufgelegt || angeschlagenFuerAlleZugaenglich

/-- § 130 Abs 2 LAG: Wirksamkeitsbeginn ist der vereinbarte Tag, sonst der Tag nach der Unterzeichnung.
    @key 20011524/p130/abs2 -/
def lag_bvWirksamkeitsbeginn (a : BvAbschluss) : Datum := AustrianLawLean.ArbVG.Betriebsvereinbarung.wirksamkeitsbeginn a

/-- § 130 Abs 3 LAG: Fehlt nach dem Wirksamwerden noch eine Ausfertigung an die gesetzlichen Interessenvertretungen oder an die Berufsvereinigungen des zugrunde liegenden Kollektivvertrags?
    @key 20011524/p130/abs3 -/
def lag_bvAusfertigungOffen (wirktAb tag : Datum) (anInteressenvertretungen anBerufsvereinigungenDesKv : Bool) : Bool :=
  Datum.le wirktAb tag && !(anInteressenvertretungen && anBerufsvereinigungenDesKv)

/-! ### § 131: Rechtswirkungen -/

/-- § 131 Abs 1 LAG: unmittelbar verbindlich im Geltungsbereich, soweit nicht nur die Vertragsparteien betreffend.
    @key 20011524/p131/abs1 -/
def lag_bvUnmittelbar (regeltNurParteien : Bool) (imGeltungsbereich : Wertung) : Wertung :=
  .und (.ofBool (!regeltNurParteien)) imGeltungsbereich

/-- § 131 Abs 2 LAG: Gültig ist eine Einzelvereinbarung nur, soweit sie günstiger ist oder Ungeregeltes betrifft.
    @key 20011524/p131/abs2/satz1
    @key 20011524/p131/abs2/satz2 -/
def lag_bvEinzelvereinbarung (guenstiger geregeltDurchBv : Wertung) : Wertung :=
  AustrianLawLean.ArbVG.Betriebsvereinbarung.einzelvereinbarungGilt guenstiger geregeltDurchBv

/-- Betriebliche Änderung im Sinn des § 131 Abs 3 bis 6. -/
inductive Ereignis where
  | uebergang
  | verselbstaendigung
  | zusammenschlussZuNeuemBetrieb
  | aufnahme
  deriving DecidableEq, Repr

/-- § 131 Abs 3 bis 6 LAG: Bleibt die Geltung der Betriebsvereinbarung unberührt? Bei Aufnahme durch einen anderen Betrieb nur, soweit dessen Vereinbarungen die Angelegenheit nicht regeln.
    @key 20011524/p131/abs3
    @key 20011524/p131/abs4
    @key 20011524/p131/abs5
    @key 20011524/p131/abs6/satz1 -/
def lag_bvBleibt (e : Ereignis) (aufnehmenderRegelt : Bool) : Bool :=
  match e with
  | .aufnahme => !aufnehmenderRegelt
  | _ => true

/-- § 131 Abs 6 Satz 2 LAG: Frist in Monaten, mit der der aufnehmende Betrieb eine Vereinbarung nach § 345 Abs 1 Z 20 für die Betroffenen kündigen kann; für andere nennt der Satz nichts.
    @key 20011524/p131/abs6/satz2 -/
def lag_aufnahmeKuendigungsfristMonate (bvNachZ20 : Bool) : Option Nat := if bvNachZ20 then some 1 else none

/-! ### § 132: Geltungsdauer -/

/-- Ordnet die Wertung, ob die Schlichtungsstelle angerufen werden kann, der Sorte zu. -/
def sorte : Wertung → BvSorte
  | .ja => .erzwingbar
  | .nein => .fakultativ
  | .offen => .offen

/-- § 132 Abs 1 und 2 LAG: Kündigung mit drei Monaten zum Monatsletzten, schriftlich, ohne eigene Regelung der Dauer; nicht bei erzwingbaren Vereinbarungen.
    @key 20011524/p132/abs1
    @key 20011524/p132/abs2 -/
def lag_bvKuendigung (k : AustrianLawLean.AVG.Fristen.Kalender) (schlichtungsstelleAnrufbar geltungsdauerGeregelt : Wertung) (schriftlich : Bool) (zugang : Datum) : BvKuendigung :=
  AustrianLawLean.ArbVG.Betriebsvereinbarung.bvKuendigung k (sorte schlichtungsstelleAnrufbar) geltungsdauerGeregelt schriftlich zugang

/-- § 132 Abs 3 Satz 1 und 2 LAG: Rechtswirkungen enden mit dem Erlöschen; nach Kündigung wirken sie für die erfassten Verhältnisse nach.
    @key 20011524/p132/abs3/satz1
    @key 20011524/p132/abs3/satz2 -/
def lag_bvNachwirkung (schlichtungsstelleAnrufbar : Wertung) (erloschen : BvErloschen) (geltungsdauerGeregelt : Wertung) : BvNachwirkung :=
  AustrianLawLean.ArbVG.Betriebsvereinbarung.bvNachwirkung (sorte schlichtungsstelleAnrufbar) erloschen geltungsdauerGeregelt

/-- § 132 Abs 3 Satz 3 LAG: Ist eine nachteilige Einzelvereinbarung nach Kündigung der Betriebsvereinbarung noch gesperrt? Nur nach einer betrieblichen Änderung und vor Ablauf eines Jahres.
    @key 20011524/p132/abs3/satz3 -/
def lag_bvNachteiligGesperrt (nachBetrieblicherAenderung nachteilig : Bool) (ereignis abschluss : Datum) : Wertung :=
  .und (.ofBool (nachBetrieblicherAenderung && nachteilig)) (if Datum.lt abschluss ereignis then .offen else .ofBool (Datum.le abschluss (ereignis.plusJahre 1)))

/-- § 132 Abs 4 LAG: Beendigung wie in § 130 Abs 1 kundmachen und die Stellen des § 130 Abs 3 verständigen. Ein Vertauschen der beiden ersten Argumente ändert nichts (Aufliegen oder Anschlagen), dieser Mutant ist gleichwertig.
    @key 20011524/p132/abs4/satz1
    @key 20011524/p132/abs4/satz2 -/
def lag_bvEndeErfuellt (aufgelegt angeschlagen stellenVerstaendigt : Bool) : Bool :=
  lag_bvKundgemacht aufgelegt angeschlagen && stellenVerstaendigt

/-! ### § 151: Ermächtigung -/

/-- § 151 LAG: Darf eine dem Kollektivvertrag überlassene Regelung durch Betriebsvereinbarung zugelassen werden? Nur wenn nichts anderes bestimmt ist: der Kollektivvertrag ermächtigt dazu, oder mangels fähiger Körperschaft auf Arbeitgeberseite kann keiner abgeschlossen werden.
    @key 20011524/p151/t1/satz1
    @key 20011524/p151/z1
    @key 20011524/p151/z2 -/
def lag_bvStattKv (andersBestimmt : Bool) (kvErmaechtigt keineKvFaehigeArbeitgeberKoerperschaft : Wertung) : Wertung :=
  if andersBestimmt then .offen else .oder kvErmaechtigt keineKvFaehigeArbeitgeberKoerperschaft

/-! ### § 152: Überlassung -/

/-- § 152 Abs 1 und 4 LAG: Wer gilt während der Überlassung als Arbeitgeberin oder Arbeitgeber? Für den Arbeitnehmerschutz der Beschäftiger, für die Fürsorge auch er.
    @key 20011524/p152/abs1
    @key 20011524/p152/abs4 -/
def lag_arbeitgeberWaehrendUeberlassung (f : Frage) : List Rolle := AustrianLawLean.AUeG.Pflichten.arbeitgeberImSinneDes f

/-- § 152 Abs 3 LAG: Gilt eine Bestimmung des Beschäftigerbetriebs für die überlassene Person? Sie muss während der Überlassung, für Vergleichbare, allgemein und verbindlich sein und die Arbeitszeit betreffen.
    @key 20011524/p152/abs3 -/
def lag_beschaeftigerRegelGilt (waehrendUeberlassung fuerVergleichbare verbindlichAllgemein betrifftArbeitszeit : Bool) : Bool :=
  waehrendUeberlassung && fuerVergleichbare && verbindlichAllgemein && betrifftArbeitszeit

/-- § 152 Abs 5 LAG: Die Überlasserin muss die Überlassung unverzüglich beenden, wenn sie weiß oder wissen muss, dass trotz Aufforderung Schutz- oder Fürsorgepflichten nicht eingehalten werden.
    @key 20011524/p152/abs5 -/
def lag_ueberlassungZuBeenden (weissOderMussWissen aufgefordert beschaeftigerHaeltEin : Bool) : Bool :=
  AustrianLawLean.AUeG.Pflichten.ueberlassungZuBeenden weissOderMussWissen aufgefordert beschaeftigerHaeltEin

/-! ## Sätze -/

/-- Anders als nach § 30 Abs 3 ArbVG gehen Ausfertigungen auch an die Berufsvereinigungen: fehlt nur diese, ist die Pflicht noch offen. -/
theorem lag_bvAusfertigung_berufsvereinigungen :
    lag_bvAusfertigungOffen ⟨2026, 3, 3⟩ ⟨2026, 3, 3⟩ true false = true ∧ lag_bvAusfertigungOffen ⟨2026, 3, 3⟩ ⟨2026, 3, 3⟩ false true = true ∧
    lag_bvAusfertigungOffen ⟨2026, 3, 3⟩ ⟨2026, 3, 3⟩ true true = false ∧ lag_bvAusfertigungOffen ⟨2026, 3, 3⟩ ⟨2026, 3, 2⟩ false false = false := by decide +kernel

/-- Übergang, Verselbständigung und Zusammenschluss lassen die Vereinbarung stehen, die Aufnahme nur bei Lücken; die nachteilige Einzelvereinbarung ist ein Jahr gesperrt, auch wenn der Jahrestag ein Samstag ist (7. März 2026). -/
theorem lag_bv_ereignisse :
    lag_bvBleibt .uebergang true = true ∧ lag_bvBleibt .verselbstaendigung true = true ∧ lag_bvBleibt .zusammenschlussZuNeuemBetrieb true = true ∧
    lag_bvBleibt .aufnahme true = false ∧ lag_bvBleibt .aufnahme false = true ∧
    lag_aufnahmeKuendigungsfristMonate true = some 1 ∧ lag_aufnahmeKuendigungsfristMonate false = none ∧
    lag_bvNachteiligGesperrt true true ⟨2025, 3, 2⟩ ⟨2026, 3, 2⟩ = .ja ∧ lag_bvNachteiligGesperrt true true ⟨2025, 3, 2⟩ ⟨2026, 3, 3⟩ = .nein ∧
    lag_bvNachteiligGesperrt true false ⟨2025, 3, 2⟩ ⟨2026, 3, 2⟩ = .nein ∧ lag_bvNachteiligGesperrt false true ⟨2025, 3, 2⟩ ⟨2026, 3, 2⟩ = .nein ∧
    lag_bvNachteiligGesperrt true true ⟨2025, 3, 2⟩ ⟨2025, 3, 1⟩ = .offen ∧ lag_bvNachteiligGesperrt true true ⟨2025, 3, 2⟩ ⟨2025, 3, 2⟩ = .ja ∧
    lag_bvNachteiligGesperrt true true ⟨2025, 3, 7⟩ ⟨2026, 3, 9⟩ = .nein := by decide +kernel

/-- Einzelvereinbarung, Ermächtigung, Überlassung und Kündigung an Beispielen. -/
theorem lag_bv_ueberlassung_beispiele :
    lag_bvEinzelvereinbarung .nein .ja = .nein ∧ lag_bvEinzelvereinbarung .ja .ja = .ja ∧ lag_bvEinzelvereinbarung .nein .nein = .ja ∧
    lag_bvUnmittelbar false .ja = .ja ∧ lag_bvUnmittelbar true .ja = .nein ∧
    lag_bvStattKv false .ja .nein = .ja ∧ lag_bvStattKv false .nein .ja = .ja ∧ lag_bvStattKv false .nein .nein = .nein ∧ lag_bvStattKv true .ja .ja = .offen ∧
    lag_bvKundgemacht false true = true ∧ lag_bvKundgemacht true false = true ∧ lag_bvKundgemacht false false = false ∧
    lag_bvEndeErfuellt false true true = true ∧ lag_bvEndeErfuellt true false false = false ∧ lag_bvEndeErfuellt false false true = false ∧
    lag_beschaeftigerRegelGilt true true true true = true ∧ lag_beschaeftigerRegelGilt false true true true = false ∧
    lag_beschaeftigerRegelGilt true false true true = false ∧ lag_beschaeftigerRegelGilt true true false true = false ∧
    lag_beschaeftigerRegelGilt true true true false = false ∧
    lag_ueberlassungZuBeenden true true false = true ∧ lag_ueberlassungZuBeenden true false false = false ∧
    lag_arbeitgeberWaehrendUeberlassung .arbeitnehmerschutz = [.beschaeftiger] ∧
    lag_arbeitgeberWaehrendUeberlassung .fuersorge = [.ueberlasser, .beschaeftiger] ∧
    lag_bvKuendigung kalender2026 .ja .nein true ⟨2026, 3, 10⟩ = .nichtMoeglich ∧
    lag_bvKuendigung kalender2026 .nein .nein true ⟨2026, 3, 10⟩ = .wirktAb ⟨2026, 6, 30⟩ ∧
    lag_bvKuendigung kalender2026 .nein .nein false ⟨2026, 3, 10⟩ = .nichtMoeglich ∧
    lag_bvNachwirkung .nein .kuendigung .nein = .bisNeueRegelung ∧ lag_bvNachwirkung .ja .kuendigung .nein = .keinErloeschenDurchKuendigung ∧
    lag_bvNachwirkung .nein .einvernehmlichOderAblauf .nein = .keine := by decide +kernel

/-- Vereinbarungsbeginn und normative Wirkung: ohne Vereinbarung der Folgetag; ohne Kundmachung keine Wirkung. -/
theorem lag_bv_wirkung_beispiele :
    lag_bvWirksamkeitsbeginn ⟨⟨2026, 3, 2⟩, none, true, true, .ja, .ja⟩ = ⟨2026, 3, 3⟩ ∧
    lag_bvWirkung ⟨⟨2026, 3, 2⟩, none, true, true, .ja, .ja⟩ = .ab ⟨2026, 3, 3⟩ ∧
    lag_bvWirkung ⟨⟨2026, 3, 2⟩, none, true, true, .ja, .nein⟩ = .keineNormativeWirkung := by decide +kernel

end AustrianLawLean.LAG.Betriebsvereinbarung
