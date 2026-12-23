import AustrianLawLean.UStG.Rechnung
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Ergänzende Belegformen
§ 11 Abs 2, 7 bis 10, § 12 UStG und § 1 E-Rechnung-UStV.
Einzelprüfungen, keine abschließende Entscheidung über den Vorsteuerabzug.
Keine Rechtsauskunft. Siehe README.

Fassung: RIS 20.12.2026, UStG 1994 § 11 (NOR40273699); E-Rechnung-UStV § 1 (NOR40188444, Gesetzesnummer `20003090`).

Zitate:
* **§ 11 Abs 2 Satz 3 bis 5 UStG:** „Als Rechnung gilt auch eine elektronische Rechnung, sofern der Empfänger dieser Art der Rechnungsausstellung zustimmt.“ „Eine elektronische Rechnung ist eine Rechnung, die in einem elektronischen Format ausgestellt und empfangen wird.“ „Sie gilt nur unter der Voraussetzung als Rechnung im Sinne des Abs. 1 und Abs. 1a, dass die Echtheit ihrer Herkunft, die Unversehrtheit ihres Inhalts und ihre Lesbarkeit gewährleistet sind.“
* **§ 11 Abs 7 Satz 3 UStG:** „Die Gutschrift verliert die Wirkung einer Rechnung, soweit der Empfänger der Gutschrift dem in ihr enthaltenen Steuerbetrag widerspricht.“
* **§ 11 Abs 9 Satz 1 UStG:** „Fahrausweise, die für die Beförderung im Personenverkehr ausgegeben werden, gelten als Rechnungen im Sinne des Abs. 1, wenn sie neben dem Ausstellungsdatum mindestens folgende Angaben enthalten:“
* **§ 11 Abs 10 Satz 1 UStG:** „Fahrausweise für eine grenzüberschreitende Beförderung im Personenverkehr und im internationalen Eisenbahn-Personenverkehr gelten nur dann als Rechnung im Sinne des Abs. 1, wenn eine Bescheinigung des Beförderungsunternehmers oder seines Beauftragten darüber vorliegt, welcher Anteil des Beförderungspreises auf die inländische Strecke entfällt.“
* **§ 1 E-Rechnung-UStV (Satz 1):** „Die Echtheit der Herkunft und die Unversehrtheit des Inhalts einer elektronischen Rechnung sind jedenfalls gewährleistet,“ mit den Fällen Z 1 (innerbetriebliches Steuerungsverfahren mit verlässlichem Prüfpfad), Z 2 (Unternehmensserviceportal oder PEPPOL), Z 3 (qualifizierte elektronische Signatur oder qualifiziertes elektronisches Siegel) und Z 4 (elektronischer Datenaustausch, wenn die Vereinbarung Verfahren zur Echtheit und Unversehrtheit vorsieht). Wortlaut am 20. 12. 2026 gegen RIS abgeglichen.

Weitere Bezugspunkte, jeweils nur im beschriebenen Umfang:
* UStG 1994 § 12 (NOR40263528)
* UStG 1994 § 16 (NOR12053215)

## Rechtsprechung
Der Wortlaut und die Randnummern dieser Entscheidungen sind für dieses Modul nicht abgefragt; die Angaben sind Anwendung im Modell, kein Rechtssatz.
* VwGH 28. 6. 2017, Ro 2015/15/0039 (ECLI:AT:VWGH:2017:RO2015150039.J00) und Ro 2015/15/0016 (Rn 11–12), Frage der nachgereichten UID des Leistungsempfängers: **Anwendung** (nicht im Rechtssatz): Das Modell stellt zwei Lesarten des Abzugstags gegenüber, den Rückbezug auf die ursprüngliche Rechnung und den Berichtigungszeitpunkt. Fremdbelege nach Ro 2019/13/0030 bleiben gesondert zu würdigen.

## Mutationstest

`tools/mutiere.py` (20. Dezember 2026): 94 Mutanten, 84 gültig, 83 getötet, 1 überlebt, 10 ungültig. Der überlebende Mutant vertauscht die Argumente der symmetrischen Hilfsfunktion `spaeter` und ist gleichwertig.

## Nicht modelliert
Nur der jeweils angegebene Nachweisweg. Der vollständige Anspruch und andere Belegarten werden hier nicht entschieden.
Die ausgewiesenen Stellen sind Bezugspunkte der jeweiligen Teilprüfung.
@nicht-modelliert 10004873/p11/abs1, 10004873/p11/abs1a, 10004873/p11/abs2/satz1-2, 10004873/p11/abs2/satz6-10, 10004873/p11/abs3-6, 10004873/p11/abs7/satz1-2, 10004873/p11/abs11-15: Nur der jeweils angegebene Nachweisweg. Der vollständige Anspruch und andere Belegarten werden hier nicht entschieden.
@nicht-modelliert 10004873/p11/abs2/satz11: Pflicht, Echtheit, Unversehrtheit und Lesbarkeit sieben Jahre lang zu gewährleisten. Das ist eine Pflicht für die Zukunft und keine Voraussetzung der Rechnungseigenschaft nach Satz 5; sie bleibt deshalb außerhalb der Prüfung.

## Befunde

* **Eine elektronische Rechnung gilt als Rechnung nur mit Zustimmung und gewährleisteter Echtheit, Unversehrtheit
  und Lesbarkeit (`giltAlsRechnung_notwendig`):** § 11 Abs 2 Satz 3 und Satz 5 nennen notwendige Bedingungen. Fehlt
  die Zustimmung, trägt Satz 3 nicht (`ElektronischeRechnung.zustimmungFehlt`); das Gesetz sagt dort nicht, dass es
  keine Rechnung ist. Dasselbe gilt für eine Urkunde ohne elektronisches Format
  (`ElektronischeRechnung.keineElektronischeRechnung`). Fehlt dagegen die Lesbarkeit oder ist die Echtheit
  verneint, gilt sie nicht als Rechnung im Sinne von Abs 1 und Abs 1a.
* **Die Pfade der Verordnung sind hinreichend (`verordnungspfad_genuegt`):** Bei den ausdrücklich genannten Wegen
  steht Echtheit und Unversehrtheit „jedenfalls“ fest, eine weitere Angabe ändert nichts. Bei einem anderen Weg
  bleibt sie eine Wertung (`ElektronischeRechnung.echtheitOffen`).
* **Ein Fahrausweis gilt nach Abs 9 als Rechnung, wenn die Angaben vorliegen (hinreichend); nach Abs 10 bei
  grenzüberschreitender Beförderung nur mit Bescheinigung (notwendig).** Fehlt bei einem Inlandsfahrausweis eine
  Angabe, sagt Abs 9 nichts (`Fahrausweis.nichtGeregelt`): Nach Abs 1 oder Abs 6 kann er trotzdem eine Rechnung sein.
* **Eine Gutschrift wirkt nur im unbestrittenen Umfang (`widerspruch_gutschrift_teil`) und nur, wenn alle
  Voraussetzungen des Abs 8 vorliegen (`gutschrift_braucht_voraussetzungen`).** Die Selbstabrechnung nimmt die Umstände
  des Leistenden als Eingabe (Vorsteuerabzugsrecht, Unternehmereigenschaft des Abnehmers); sie setzt nichts still fest.
* **Zwei Lesarten des Abzugstags nach einer Berichtigung stehen nebeneinander (`abzugstage_spannung`):** Rückbezug auf
  die ursprüngliche Rechnung (unionsrechtliche Lesart nach Senatex) gegen den Berichtigungszeitpunkt (UStR Rz 1828,
  Verwaltungslesart). Die Berichtigung rückwirkt nie später als zum Berichtigungstag. Wer erstmals Steuer ausweist,
  ist in beiden Quellen nicht ausdrücklich behandelt (`Wirkung.offen`). Ist die UID des Empfängers nicht
  erforderlich (bis 10 000 Euro brutto), gibt es nichts zu berichtigen (`uid_empfaenger_bis_grenze_ohne_berichtigung`).
* Senatex C-518/14 Rn 35–43 betrifft die UID des Leistenden. Im inländischen B2B-Grundfall ist die Empfänger-UID erst
  über 10 000 Euro brutto Pflicht. Fehlender Name oder fehlende Anschrift bleiben offen. Barlis C-516/14 Rn 43–46
  erfordert eine Würdigung weiterer Unterlagen. Verwaltungslesart laut bestehendem Vorsteuermodul. VwGH 28. 6. 2017,
  Ro 2015/15/0016 Rn 11–12 erfasst die ergänzte Empfänger-UID bei sonst bestehender Rechnung im laufenden Verfahren.
  Der fehlende Schuldhinweis ist als gesonderter Dreiecksfall ohne rückwirkende Heilung zu behandeln.
-/
-- Modultabelle: Rechnungsberichtigung, elektronische Belege, Gutschriften und Tickets | `widerspruch_gutschrift_teil`, `gutschrift_braucht_voraussetzungen`, `giltAlsRechnung_notwendig`, `verordnungspfad_genuegt`, `abzugstage_spannung`, `uid_empfaenger_bis_grenze_ohne_berichtigung`, `ticket_grenzueberschreitend_braucht_bescheinigung`, `ticket_inland_hinreichend`
namespace AustrianLawLean.UStG.Belegformen
open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- Die Wirkung einer Berichtigung auf den Tag des Vorsteuerabzugs. Jeder Ausgang hat genau eine Bedeutung. -/
inductive Wirkung where
  /-- Unmögliche Eingabe: ungültiges Datum, Berichtigung vor der ursprünglichen Rechnung oder Betrag null. -/
  | unplausibel
  /-- Der Grund ist eine Änderung des Entgelts, keine bloße Berichtigung einer Angabe; diese Prüfung entscheidet nicht. -/
  | entgeltAenderung
  /-- Die Quellen entscheiden die Frage nicht oder eine Voraussetzung der Rückwirkung ist nicht erfüllt. -/
  | offen
  /-- Fehlender Schuldhinweis im Dreiecksgeschäft: ein gesonderter Fall ohne rückwirkende Heilung. -/
  | dreieckGesondert
  /-- Kein Mangel, also nichts zu berichtigen: Der Abzug bleibt an diesem Tag. -/
  | keinMangel (abzug : Datum)
  /-- Zwei Lesarten nebeneinander: der Tag bei Rückbezug auf die ursprüngliche Rechnung und der Tag bei Abzug im
      Berichtigungszeitpunkt. -/
  | vergleich (ursprung korrektur : Datum)
  deriving DecidableEq, Repr

/-- Der Weg, auf dem Echtheit der Herkunft und Unversehrtheit des Inhalts einer elektronischen Rechnung gewährleistet
    werden (§ 1 E-Rechnung-UStV). -/
inductive Pfad where
  /-- Z 1: innerbetriebliches Steuerungsverfahren mit verlässlichem Prüfpfad. -/
  | verlaesslicheKontrolle
  /-- Z 2: Übermittlung über das Unternehmensserviceportal. -/
  | usp
  /-- Z 2: Übermittlung über PEPPOL. -/
  | peppol
  /-- Z 3: qualifizierte elektronische Signatur. -/
  | qualifizierteSignatur
  /-- Z 3: qualifiziertes elektronisches Siegel. -/
  | qualifiziertesSiegel
  /-- Z 4: elektronischer Datenaustausch; die Angabe sagt, ob die Vereinbarung Verfahren zur Echtheit und
      Unversehrtheit vorsieht. Ohne solche Verfahren ist der Weg kein Fall der Verordnung. -/
  | edi (vereinbarungMitVerfahren : Bool)
  /-- Ein anderer Weg, den die Verordnung nicht nennt. -/
  | anderer
  deriving Repr, DecidableEq

/-- Die Ausgänge der Prüfung einer elektronischen Rechnung. Jeder Ausgang hat genau eine Bedeutung. -/
inductive ElektronischeRechnung where
  /-- Zustimmung, Format, Echtheit, Unversehrtheit und Lesbarkeit sind gegeben: Sie gilt als Rechnung im Sinne von
      Abs 1 und Abs 1a (Satz 3 und Satz 5). -/
  | giltAlsRechnung
  /-- Nicht in einem elektronischen Format ausgestellt und empfangen (Satz 4): Die Sätze 3 und 5 gelten nicht. Ob eine
      Urkunde nach Satz 1 Rechnung ist, entscheidet diese Prüfung nicht. -/
  | keineElektronischeRechnung
  /-- Der Empfänger stimmt nicht zu: Satz 3 trägt nicht. Das Gesetz sagt dort nicht, dass es keine Rechnung ist. -/
  | zustimmungFehlt
  /-- Die Lesbarkeit fehlt oder die Echtheit oder Unversehrtheit ist verneint: Sie gilt nicht als Rechnung im Sinne von
      Abs 1 und Abs 1a (Satz 5, notwendige Bedingung). -/
  | gewaehrleistungFehlt
  /-- Bei einem Weg außerhalb der Verordnung ist die Echtheit und Unversehrtheit nicht entschieden. -/
  | echtheitOffen
  deriving DecidableEq, Repr

/-- § 11 Abs 2 Satz 3 bis 5: Eine elektronische Rechnung (in elektronischem Format ausgestellt und empfangen) gilt
    als Rechnung, wenn der Empfänger zustimmt, und nur dann, wenn Echtheit der Herkunft, Unversehrtheit des Inhalts und
    Lesbarkeit gewährleistet sind. Für Echtheit und Unversehrtheit sind die Wege des § 1 E-Rechnung-UStV hinreichend;
    bei einem anderen Weg (und bei elektronischem Datenaustausch ohne Verfahren) ist die Gewährleistung eine Wertung,
    die der Aufrufer angibt (ohne Voreinstellung). Die siebenjährige Gewährleistung (Satz 11) ist eine Pflicht für die
    Zukunft und hier keine Voraussetzung.
    @key 20003090/p1, 10004873/p11/abs2/satz3-5
    -/
def elektronisch (p : Pfad) (digitalAusgestellt digitalEmpfangen zustimmung lesbar : Bool)
    (echtheitAnderweitig : Wertung) : ElektronischeRechnung :=
  if !(digitalAusgestellt && digitalEmpfangen) then .keineElektronischeRechnung
  else if !zustimmung then .zustimmungFehlt
  else if !lesbar then .gewaehrleistungFehlt
  else
    let echtheit : Wertung := match p with
      | .anderer | .edi false => echtheitAnderweitig
      | _ => .ja
    match echtheit with
    | .ja => .giltAlsRechnung
    | .nein => .gewaehrleistungFehlt
    | .offen => .echtheitOffen

/-- Notwendige Bedingungen aus Satz 3 und Satz 5: Eine elektronische Rechnung, die als Rechnung gilt, wurde elektronisch
    ausgestellt und empfangen, der Empfänger hat zugestimmt, und sie ist lesbar. -/
theorem giltAlsRechnung_notwendig (p : Pfad) (a e z l : Bool) (w : Wertung)
    (h : elektronisch p a e z l w = .giltAlsRechnung) :
    a = true ∧ e = true ∧ z = true ∧ l = true := by
  unfold elektronisch at h
  split at h <;> try contradiction
  split at h <;> try contradiction
  split at h <;> try contradiction
  simp_all

/-- Bei den ausdrücklich genannten Wegen der Verordnung ändert die anderweitige Wertung nichts: Echtheit und
    Unversehrtheit sind „jedenfalls“ gewährleistet (§ 1 E-Rechnung-UStV). -/
theorem verordnungspfad_genuegt (p : Pfad) (hp : p ≠ .anderer ∧ p ≠ .edi false) (a e z l : Bool) (w w' : Wertung) :
    elektronisch p a e z l w = elektronisch p a e z l w' := by
  unfold elektronisch
  cases p with
  | anderer => exact absurd rfl hp.1
  | edi b => cases b with
    | false => exact absurd rfl hp.2
    | true => rfl
  | _ => rfl

/-- Die Abrechnung einer Gutschrift. Jeder Ausgang hat genau eine Bedeutung. -/
inductive Abrechnung where
  /-- Unmögliche Eingabe: Steuer null, Widerspruch über der Steuer oder Steuer nicht unter dem Gesamtbetrag. -/
  | unplausibel
  /-- Die Voraussetzungen des Abs 8 fehlen: Die Gutschrift gilt nicht als Rechnung. -/
  | unwirksam
  /-- Der Empfänger widerspricht dem ganzen Steuerbetrag: Sie verliert die Wirkung einer Rechnung (Abs 7 Satz 3). -/
  | vollwiderspruch
  /-- Die Gutschrift wirkt als Rechnung im unbestrittenen Umfang (Cent). -/
  | wirksam (cent : Nat)
  /-- Außerhalb dieser Regel: Kleinunternehmer, Reverse Charge, kein Steuerausweis oder nicht vom Abnehmer ausgestellt. -/
  | nichtAnwendbar
  deriving DecidableEq, Repr

/-- § 11 Abs 7 Satz 3 und Abs 8: Die Wirkung der Gutschrift nur im unbestrittenen Umfang, positive Steuer in Cent.
    Die Voraussetzungen des Abs 8 (Berechtigung zum Steuerausweis, Einverständnis, Angaben samt Bezeichnung als
    Gutschrift, Zuleitung) sind Eingaben.
    @key 10004873/p11/abs7/satz3, 10004873/p11/abs8
    -/
def gutschrift (berechtigt einig angaben zugeleitet : Bool) (steuer bestritten : Nat) : Abrechnung :=
  if steuer < bestritten || steuer == 0 then .unplausibel
  else if !(berechtigt && einig && angaben && zugeleitet) then .unwirksam
  else if steuer == bestritten then .vollwiderspruch else .wirksam (steuer - bestritten)

/-- Die Wirkung als Rechnung ist notwendig an alle Voraussetzungen des Abs 8 gebunden: Fehlt eine, ist die Gutschrift
    bei plausiblen Beträgen unwirksam. -/
theorem gutschrift_braucht_voraussetzungen (b e a z : Bool) (s w : Nat) (hs : w ≤ s) (h0 : s ≠ 0)
    (h : ¬ (b = true ∧ e = true ∧ a = true ∧ z = true)) : gutschrift b e a z s w = .unwirksam := by
  unfold gutschrift
  have h1 : ¬ (s < w ∨ s = 0) := by omega
  have h2 : (b && e && a && z) = false := by
    cases b <;> cases e <;> cases a <;> cases z <;> simp_all
  simp [h2, show ¬ s < w by omega, h0]

/-- Der unbestrittene Umfang: Bei Widerspruch gegen einen Teil des Steuerbetrags wirkt die Gutschrift im Rest. -/
theorem widerspruch_gutschrift_teil (s b : Nat) (h : b < s) :
    gutschrift true true true true s b = .wirksam (s-b) := by
  simp [gutschrift, show ¬s < b by omega, show s ≠ 0 by omega, show s ≠ b by omega]

/-- Die Ausgänge der Prüfung eines Fahrausweises. -/
inductive Fahrausweis where
  /-- Der Fahrausweis gilt nach Abs 9 (und bei grenzüberschreitender Beförderung nach Abs 10) als Rechnung im Sinne
      von Abs 1. -/
  | giltAlsRechnung
  /-- Grenzüberschreitende Beförderung ohne die Bescheinigung über den Inlandsanteil mit Steuersatz: Der Fahrausweis gilt
      nicht als Rechnung im Sinne von Abs 1 (Abs 10, notwendige Bedingung). -/
  | ausgeschlossenNachAbs10
  /-- Eine Angabe nach Abs 9 fehlt bei einem Fahrausweis im Inland. Abs 9 nennt nur eine hinreichende Bedingung; nach Abs 1
      oder Abs 6 kann der Fahrausweis trotzdem eine Rechnung sein. -/
  | nichtGeregelt
  deriving DecidableEq, Repr

/-- Die Angaben eines Fahrausweises, von denen die Rechnungseigenschaft nach Abs 9 und 10 abhängt. -/
structure Fahrschein where
  /-- Das Ausstellungsdatum steht auf dem Fahrausweis. -/
  datum : Bool
  /-- Name und Anschrift des Beförderers stehen auf dem Fahrausweis (Abs 9 Z 1). -/
  anschriftUndName : Bool
  /-- Entgelt und Steuerbetrag stehen in einer Summe auf dem Fahrausweis (Abs 9 Z 2). -/
  summe : Bool
  /-- Der Steuersatz steht auf dem Fahrausweis (Abs 9 Z 3). -/
  satz : Bool
  /-- Die Beförderung ist grenzüberschreitend (Abs 10). -/
  grenzueberschreitend : Bool
  /-- Eine Bescheinigung über den Anteil der inländischen Strecke liegt vor (Abs 10 Satz 1). -/
  bescheinigungInlandAnteil : Bool
  /-- Die Bescheinigung nennt den Steuersatz für den inländischen Teil (Abs 10 Satz 2). Lesart: Er tritt bei
      grenzüberschreitender Beförderung an die Stelle des Steuersatzes auf dem Fahrausweis. -/
  bescheinigungSatz : Bool
  deriving DecidableEq, Repr

/-- § 11 Abs 9 und 10: Ein Fahrausweis mit den Angaben des Abs 9 gilt als Rechnung (hinreichend); bei grenzüberschreitender
    Beförderung gilt er nur mit der Bescheinigung samt Steuersatz als Rechnung (notwendig). Fehlt bei einem
    Inlandsfahrausweis eine Angabe, ist das nicht geregelt: Abs 1 und Abs 6 bleiben unberührt.
    @key 10004873/p11/abs9, 10004873/p11/abs10
    -/
def ticket (f : Fahrschein) : Fahrausweis :=
  if f.grenzueberschreitend then
    if !(f.bescheinigungInlandAnteil && f.bescheinigungSatz) then .ausgeschlossenNachAbs10
    else if f.datum && f.anschriftUndName && f.summe then .giltAlsRechnung else .nichtGeregelt
  else if f.datum && f.anschriftUndName && f.summe && f.satz then .giltAlsRechnung else .nichtGeregelt

/-- Selbstabrechnung durch den Abnehmer (Gutschrift, § 11 Abs 7 und 8): Nur Abrechnung über eine steuerpflichtige
    Leistung mit gesondertem Ausweis oder zulässiger Vereinfachung, keine Reverse-Charge-Belege und kein
    Kleinunternehmer. Die Umstände des Leistenden (Vorsteuerabzugsrecht, Unternehmereigenschaft des Abnehmers) sind
    Eingabe; das Modell setzt keine davon fest. Die Voraussetzung der UID des Leistungsempfängers prüft die Rechnung
    (`Rechnung.ordnungsgemaess`), nicht diese Funktion. -/
def selbstabrechnung (u : Rechnung.Umstaende) (r : Rechnung.Rechnung)
    (abnehmer berechtigt einig bezeichnet zugeleitet : Bool) (steuer bestritten : Nat) : Abrechnung :=
  if u.kleinunternehmer || Rechnung.schuldetEmpfaenger u || !abnehmer ||
      !(r.steuerbetrag || Rechnung.kleinbetrag u r) then .nichtAnwendbar
  else if decide (r.gesamtbetrag ≤ steuer) || steuer == 0 then .unplausibel
  else gutschrift berechtigt einig (bezeichnet && Rechnung.ordnungsgemaess u r) zugeleitet steuer bestritten

/-- Gründe einer Rechnungsberichtigung, soweit die Quellen sie ausdrücklich behandeln: Senatex C-518/14 Rn 35–43 im
    UID-Fall, abweichender Vergleich mit UStR Rz 1828 laut Vorsteuer. Andere Mängel nur nach Einzelfallprüfung.
    Barlis C-516/14 Rn 43–46 erfordert eine eigene Nachweiswürdigung. Keine Festlegung nach Versagungsbescheid. -/
inductive Grund where
  /-- Es fehlte die UID des Leistenden. -/
  | uidLeistender
  /-- Es fehlte die UID des Empfängers; der Gesamtbetrag in Cent und ob ein inländischer Umsatz an einen anderen
      Unternehmer für dessen Unternehmen vorliegt. -/
  | uidEmpfaenger (bruttoCent : Nat) (inlandB2B : Bool)
  /-- Die Rechnung wies erstmals Steuer aus. In beiden Quellen nicht ausdrücklich behandelt. -/
  | erstmalsSteuer
  /-- Ein anderer Mangel: Einzelfallprüfung. -/
  | andere
  /-- Das Entgelt wurde geändert. -/
  | preis
  /-- Der Hinweis auf die Steuerschuldnerschaft im Dreiecksgeschäft fehlte. -/
  | dreieckVermerk
  deriving Repr, DecidableEq

/-- Der spätere von zwei Tagen. -/
def spaeter (x y : Datum) : Datum := if x.le y then y else x

/-- Der Tag des Vorsteuerabzugs nach einer Berichtigung: Der Anspruch besteht ab `anspruch`, die ursprüngliche Rechnung
    stammt vom `alt`, die Berichtigung vom `neu`. Die beiden Lesarten (Rückbezug und Berichtigungszeitpunkt) stehen
    nebeneinander, keine ist gewählt. Die Rückwirkung setzt voraus, dass die Rechnung vor der Berichtigung die übrigen
    Angaben vollständig enthielt (Tatsache, Eingabe) und dass die Berichtigung vor einer Versagung des Abzugs erfolgt
    (Tatsache, Eingabe); sonst bleibt es offen.
    @key 10004873/p11/abs1/z3/litb/satz2
    -/
def abzugstage (anspruch alt neu : Datum) (g : Grund)
    (spezifischVollstaendig vorVersagung : Bool) : Wirkung :=
  if !(anspruch.gueltig && alt.gueltig && neu.gueltig && alt.le neu) then .unplausibel
  else if g == .dreieckVermerk then .dreieckGesondert
  else if g == .preis then .entgeltAenderung
  else if !spezifischVollstaendig || !vorVersagung then .offen
  else
    match g with
    | .uidLeistender => .vergleich (spaeter anspruch alt) (spaeter anspruch neu)
    | .uidEmpfaenger brutto inland =>
      if brutto == 0 then .unplausibel
      else if !inland then .offen
      else if brutto ≤ Rechnung.uidGrenze then .keinMangel (spaeter anspruch alt)
      else .vergleich (spaeter anspruch alt) (spaeter anspruch neu)
    | .erstmalsSteuer => .offen
    | _ => .offen

/-- Hilfssatz: Liegt y nicht nach z, liegt der spätere Tag aus x und y nicht nach dem aus x und z. -/
private theorem spaeter_mono (x y z : Datum) (h : y.le z = true) : (spaeter x y).le (spaeter x z) = true := by
  obtain ⟨x1, x2, x3⟩ := x
  obtain ⟨y1, y2, y3⟩ := y
  obtain ⟨z1, z2, z3⟩ := z
  simp only [spaeter]
  split <;> split <;> rename_i h1 h2 <;>
  simp only [Datum.le, Bool.or_eq_true, Bool.and_eq_true, decide_eq_true_eq, beq_iff_eq,
    true_and] at * <;> omega

/-- Die zwei Lesarten stehen in der Reihenfolge der Zeit: Der Tag bei Rückbezug liegt nie nach dem Tag bei
    Berichtigungszeitpunkt. Fallen beide zusammen (der Anspruch entsteht erst nach der Berichtigung), gibt es keine
    Spannung. -/
theorem abzugstage_spannung (anspruch alt neu : Datum) (g : Grund) (sv vv : Bool) (u k : Datum)
    (h : abzugstage anspruch alt neu g sv vv = .vergleich u k) : u.le k = true := by
  by_cases hv : (anspruch.gueltig && alt.gueltig && neu.gueltig && alt.le neu) = true
  · have hle : alt.le neu = true := by simp only [Bool.and_eq_true] at hv; exact hv.2
    unfold abzugstage at h
    simp only [hv, Bool.not_true] at h
    cases g with
    | uidLeistender =>
      by_cases hc : (!sv || !vv) = true
      · simp [hc] at h
      · simp [hc] at h
        obtain ⟨h1, h2⟩ := h
        subst h1; subst h2
        exact spaeter_mono anspruch alt neu hle
    | uidEmpfaenger brutto inland =>
      by_cases hc : (!sv || !vv) = true
      · simp [hc] at h
      · simp [hc] at h
        split at h <;> try contradiction
        split at h <;> try contradiction
        split at h <;> try contradiction
        injection h with h1 h2
        subst h1; subst h2
        exact spaeter_mono anspruch alt neu hle
    | _ => simp at h <;> (try split at h) <;> simp_all
  · have : (!(anspruch.gueltig && alt.gueltig && neu.gueltig && alt.le neu)) = true := by
      cases hh : (anspruch.gueltig && alt.gueltig && neu.gueltig && alt.le neu)
      · rfl
      · exact absurd hh hv
    unfold abzugstage at h
    simp [this] at h

/-- Bis 10 000 Euro brutto braucht der Empfänger keine UID (§ 11 Abs 1 Z 3 lit b Satz 2): Dann gibt es nichts zu
    berichtigen, und der Berichtigungstag ist ohne Wirkung. -/
theorem uid_empfaenger_bis_grenze_ohne_berichtigung (anspruch alt neu neu' : Datum) (brutto : Nat)
    (hb : brutto ≤ Rechnung.uidGrenze) (h0 : brutto ≠ 0)
    (hv : (anspruch.gueltig && alt.gueltig && neu.gueltig && alt.le neu) = true)
    (hv' : (anspruch.gueltig && alt.gueltig && neu'.gueltig && alt.le neu') = true) :
    abzugstage anspruch alt neu (.uidEmpfaenger brutto true) true true =
      abzugstage anspruch alt neu' (.uidEmpfaenger brutto true) true true := by
  unfold abzugstage
  simp [hv, hv', hb, h0]

/-- Notwendige Bedingung aus Abs 10: Ein Fahrausweis für eine grenzüberschreitende Beförderung gilt nur mit der
    Bescheinigung samt Steuersatz als Rechnung. -/
theorem ticket_grenzueberschreitend_braucht_bescheinigung (f : Fahrschein) (hg : f.grenzueberschreitend = true)
    (h : ticket f = .giltAlsRechnung) : f.bescheinigungInlandAnteil = true ∧ f.bescheinigungSatz = true := by
  unfold ticket at h
  simp only [hg, ite_true] at h
  split at h <;> try contradiction
  rename_i hc
  simpa using hc

/-- Hinreichende Bedingung aus Abs 9: Ein Inlandsfahrausweis mit Datum, Name und Anschrift, Summe und Steuersatz gilt
    als Rechnung. -/
theorem ticket_inland_hinreichend (f : Fahrschein) (hg : f.grenzueberschreitend = false) (h1 : f.datum = true)
    (h2 : f.anschriftUndName = true) (h3 : f.summe = true) (h4 : f.satz = true) : ticket f = .giltAlsRechnung := by
  simp [ticket, hg, h1, h2, h3, h4]

/-- Elektronische Rechnung: Die Wege der Verordnung genügen für die Echtheit; bei einem anderen Weg bleibt sie offen
    oder folgt der Wertung. Zustimmung, Lesbarkeit und elektronisches Format haben je einen eigenen Ausgang. -/
example : elektronisch .peppol true true true true .offen = .giltAlsRechnung ∧
    elektronisch (.edi true) true true true true .offen = .giltAlsRechnung ∧
    elektronisch (.edi false) true true true true .offen = .echtheitOffen ∧
    elektronisch .anderer true true true true .offen = .echtheitOffen ∧
    elektronisch .anderer true true true true .ja = .giltAlsRechnung ∧
    elektronisch .anderer true true true true .nein = .gewaehrleistungFehlt ∧
    elektronisch .peppol true true false true .offen = .zustimmungFehlt ∧
    elektronisch .peppol true true true false .offen = .gewaehrleistungFehlt ∧
    elektronisch .peppol false true true true .offen = .keineElektronischeRechnung ∧
    elektronisch .peppol true false true true .offen = .keineElektronischeRechnung := by decide

/-- Gutschrift: im unbestrittenen Umfang; Widerspruch gegen alles, Voraussetzung fehlt, unmögliche Beträge. -/
example : gutschrift true true true true 200 30 = .wirksam 170 ∧
    gutschrift true true true true 200 200 = .vollwiderspruch ∧
    gutschrift true true true false 200 30 = .unwirksam ∧
    gutschrift true true true true 200 201 = .unplausibel ∧
    gutschrift true true true true 0 0 = .unplausibel := by decide

/-- Selbstabrechnung: Die Umstände des Leistenden sind Eingabe. Mit Vorsteuerabzugsrecht braucht die Gutschrift die UID
    des Leistenden, ohne nicht. Kleinunternehmer, Reverse Charge und unmögliche Beträge haben eigene Ausgänge. -/
example :
    let u : Rechnung.Umstaende := { sonderfall := .keiner, anUnternehmer := true, vorsteuerabzugsrecht := true }
    selbstabrechnung u {gesamtbetrag := 2000000, uidEmpfaenger := true} true true true true true 100 0 = .unwirksam ∧
    selbstabrechnung u {gesamtbetrag := 2000000, uidEmpfaenger := true, uidLeistender := true} true true true true true 100 0 = .wirksam 100 ∧
    selbstabrechnung { sonderfall := .keiner } {gesamtbetrag := 2000000, uidEmpfaenger := true} true true true true true 100 0 = .wirksam 100 ∧
    selbstabrechnung u {gesamtbetrag := 2000000, uidLeistender := true} true true true true true 100 0 = .unwirksam ∧
    selbstabrechnung { sonderfall := .keiner, kleinunternehmer := true} {gesamtbetrag := 1200} true true true true true 200 0 = .nichtAnwendbar ∧
    selbstabrechnung { sonderfall := .keiner, reverseCharge := true} {gesamtbetrag := 1200} true true true true true 200 0 = .nichtAnwendbar ∧
    selbstabrechnung { sonderfall := .keiner } {gesamtbetrag := 1200} false true true true true 200 0 = .nichtAnwendbar ∧
    selbstabrechnung { sonderfall := .keiner } {gesamtbetrag := 100} true true true true true 200 0 = .unplausibel ∧
    selbstabrechnung { sonderfall := .keiner } {gesamtbetrag := 200} true true true true true 200 0 = .unplausibel ∧
    selbstabrechnung { sonderfall := .keiner } {gesamtbetrag := 201} true true true true true 200 0 = .wirksam 200 ∧
    selbstabrechnung { sonderfall := .keiner } {gesamtbetrag := 1200} true true true true true 1 0 = .wirksam 1 ∧
    selbstabrechnung { sonderfall := .keiner } {gesamtbetrag := 1200} true true true true true 0 0 = .unplausibel := by decide

/-- Abzugstage: Bis zur Grenze gibt es keinen Mangel, darüber stehen die zwei Lesarten nebeneinander, bei fehlender
    Voraussetzung der Rückwirkung, erstmaligem Steuerausweis und anderen Mängeln bleibt es offen. Entsteht der Anspruch
    erst nach der Berichtigung, fallen beide Tage zusammen. -/
example :
    abzugstage ⟨2025,12,10⟩ ⟨2025,12,12⟩ ⟨2026,1,7⟩ (.uidEmpfaenger 1000000 true) true true = .keinMangel ⟨2025,12,12⟩ ∧
    abzugstage ⟨2025,12,10⟩ ⟨2025,12,12⟩ ⟨2026,1,7⟩ (.uidEmpfaenger 1000001 true) true true =
      .vergleich ⟨2025,12,12⟩ ⟨2026,1,7⟩ ∧
    abzugstage ⟨2025,12,10⟩ ⟨2025,12,12⟩ ⟨2026,1,7⟩ (.uidEmpfaenger 1000001 false) true true = .offen ∧
    abzugstage ⟨2025,12,10⟩ ⟨2025,12,12⟩ ⟨2026,1,7⟩ (.uidEmpfaenger 0 true) true true = .unplausibel ∧
    abzugstage ⟨2025,12,1⟩ ⟨2025,12,12⟩ ⟨2026,1,1⟩ .uidLeistender true true = .vergleich ⟨2025,12,12⟩ ⟨2026,1,1⟩ ∧
    abzugstage ⟨2025,12,20⟩ ⟨2025,12,12⟩ ⟨2026,1,7⟩ .uidLeistender true true = .vergleich ⟨2025,12,20⟩ ⟨2026,1,7⟩ ∧
    abzugstage ⟨2026,2,1⟩ ⟨2025,12,12⟩ ⟨2026,1,7⟩ .uidLeistender true true = .vergleich ⟨2026,2,1⟩ ⟨2026,2,1⟩ ∧
    abzugstage ⟨2025,12,10⟩ ⟨2025,12,12⟩ ⟨2026,1,7⟩ .erstmalsSteuer true true = .offen ∧
    abzugstage ⟨2025,12,10⟩ ⟨2025,12,12⟩ ⟨2026,1,7⟩ .andere true true = .offen ∧
    abzugstage ⟨2025,12,10⟩ ⟨2025,12,12⟩ ⟨2026,1,7⟩ .uidLeistender false true = .offen ∧
    abzugstage ⟨2025,12,10⟩ ⟨2025,12,12⟩ ⟨2026,1,7⟩ .uidLeistender true false = .offen ∧
    abzugstage ⟨2025,12,10⟩ ⟨2025,12,12⟩ ⟨2026,1,7⟩ .dreieckVermerk true true = .dreieckGesondert ∧
    abzugstage ⟨2025,12,10⟩ ⟨2025,12,12⟩ ⟨2026,1,7⟩ .preis false true = .entgeltAenderung ∧
    abzugstage ⟨2025,12,10⟩ ⟨2025,12,12⟩ ⟨2025,12,11⟩ .uidLeistender true true = .unplausibel := by decide

/-- Fahrausweis: Inland mit allen Angaben, Inland mit fehlendem Steuersatz (nicht geregelt), grenzüberschreitend ohne
    Bescheinigung (ausgeschlossen), mit Bescheinigung samt Satz (gilt). -/
example : ticket ⟨true,true,true,true,false,false,false⟩ = .giltAlsRechnung ∧
    ticket ⟨true,true,true,false,false,false,false⟩ = .nichtGeregelt ∧
    ticket ⟨true,true,true,true,true,false,false⟩ = .ausgeschlossenNachAbs10 ∧
    ticket ⟨true,true,true,false,true,true,true⟩ = .giltAlsRechnung ∧
    ticket ⟨true,true,true,false,true,true,false⟩ = .ausgeschlossenNachAbs10 ∧
    ticket ⟨false,true,true,true,true,true,true⟩ = .nichtGeregelt := by decide

end AustrianLawLean.UStG.Belegformen
