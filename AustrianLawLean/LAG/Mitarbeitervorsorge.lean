import AustrianLawLean.BMSVG.Abfertigung
import AustrianLawLean.BMSVG.AuszahlungFaellig15
import AustrianLawLean.BMSVG.BesondereBeitraege7
import AustrianLawLean.BMSVG.KassenAuswahl9

/-!
# Landarbeitsgesetz 2021: Betriebliche Mitarbeitervorsorge (§§ 86 bis 94 und 97 LAG)

Fassung: RIS, geltende Fassung am 1. Jänner 2027, Landarbeitsgesetz 2021 (LAG, Gesetzesnummer `20011524`), CC BY 4.0. § 86 (`NOR40268877`), § 87 (`NOR40268878`), § 88 (`NOR40232707`), § 89 (`NOR40232708`), § 90 (`NOR40232709`), § 91 (`NOR40232710`), § 92 (`NOR40232711`), § 93 (`NOR40270679`), § 94 (`NOR40232713`), § 97 (`NOR40232716`). § 95 steht in `LAG.Abfertigung`.

Zitate:
* **§ 86 Abs 2 Satz 2 LAG:** „Der erste Monat ist jedenfalls beitragsfrei.“
* **§ 87 Abs 1 Satz 2 LAG:** „Dies gilt nicht für den zwölf Monate übersteigenden Teil eines Wehrdienstes als Zeitsoldat gemäß § 19 Abs. 1 Z 4 WG 2001, eines Auslandseinsatzpräsenzdienstes gemäß § 19 Abs. 1 Z 8 WG 2001 oder eines Ausbildungsdienstes.“
* **§ 93 Abs 2 Z 1 LAG:** „durch Kündigung durch die Anwartschaftsberechtigten, ausgenommen bei Kündigung während einer Teilzeitbeschäftigung nach den §§ 44, 45 und 51,“
* **§ 97 Z 2 LAG:** „§ 86 Abs. 8, § 87 Abs. 7, § 89 Abs. 3 vierter und fünfter Satz sowie Abs. 4, 5, 9 und 10 und § 93 Abs. 2 Z 4 letzter Satz nicht anzuwenden sind,“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt wurde „LAG §86“ bis „LAG §97“ (Justiz, erste 10 Treffer): keine Treffer.

## Vergleich mit dem BMSVG

Beiträge (§ 86), Beiträge ohne Entgelt (§ 87), Auswahl und Wechsel der Kasse (§§ 89 bis 91), Anspruch, Tod, Fälligkeit und Aufschub (§§ 93, 94) entsprechen §§ 6, 7, 9 bis 16 BMSVG und werden mit deren Modulen gerechnet. Abweichend: § 87 Abs 1 und 2 verweist auf die heutige Zählung des § 19 Abs 1 WG 2001 (Zeitsoldat Z 4, Auslandseinsatz Z 8, Bund für Z 5, 7 und 8), § 7 Abs 1 BMSVG auf die bis 2013 (Z 5, 9 sowie 6, 8 und 9); dadurch tauschen Aufschubpräsenzdienst und außerordentliche Übungen die Rolle (`lag_wehrdienst_aufschub`). Pflegekarenz und Freistellung sind die nach §§ 62, 65 und 66 LAG. § 93 Abs 2 Z 1 nimmt die Teilzeit nach §§ 44, 45 und 51 LAG aus (dort `kuendigungDurchArbeitnehmerTeilzeitMSchGVKG`).

## Spannungen

### § 87 Abs 1 und 2: Beitrag im dreizehnten Monat des Einsatz- und Übungsdienstes
**Art:** Wortlaut
Abs 1 Satz 2 nimmt nur Zeitsoldaten (Z 4), Auslandseinsatz (Z 8) und Ausbildungsdienst aus; Abs 2 gibt für Z 5 und 7 nach zwölf Monaten einen Beitrag durch den Bund „in derselben Höhe“. Ob die Arbeitgeberin daneben weiter zahlt, sagt keine der beiden Stellen; das Modell lässt es offen (`lag_wehrdienstSchuldner`).

### § 87 Abs 2: Außerordentliche Übungen statt Aufschubpräsenzdienst
**Art:** Wortlaut
§ 7 Abs 1 BMSVG nennt für den Beitrag des Bundes Z 6, 8 und 9 und meint nach der Zählung bis 2013 (`NOR40065434`) Einsatz, Aufschub der Entlassung und Auslandseinsatz. § 87 Abs 2 nennt jede Ziffer um eins niedriger (der Vorgänger, § 39k Abs 1a LAG 1984, nannte noch Z 6, 8 und 9). Seit 2014 ist der Aufschubpräsenzdienst aber Z 6 und Z 7 sind die außerordentlichen Übungen (`NOR40282377`). Das Modell folgt dem Wortlaut; ob ein Versehen vorliegt, ist nicht belegt (Materialien nicht gelesen).

## Annahmen und Lesarten

1. Beträge in Cent, abgerundet. § 86 Abs 8 rechnet nur die geltende Fassung (§ 430 Abs 17: ab 1. April 2025).
2. `monat` ist der wievielte Monat des jeweiligen Dienstes (ab 1); mehr als zwölf Monate liegen ab dem 13. vor.
3. § 87 Abs 5: für Versicherungsfälle nach dem 31. August 2022; vor dem 4. Juli 2024 nur mit bewilligtem Antrag (§ 430 Abs 13).

## Nicht modelliert

* `@nicht-modelliert p88/t1/satz1: Abtretung und Verpfändung unwirksam, soweit nicht als Anspruch verfügbar`
* `@nicht-modelliert p86/abs1: Abgrenzung zu § 111, `LAG.Abfertigung.system``
* `@nicht-modelliert p86/abs3: Anspruch bei Vereinbarung nach § 7a ZDG`
* `@nicht-modelliert p86/abs4/satz1: Meldung der Bemessungsgrundlage`
* `@nicht-modelliert p86/abs4/satz2: Bekanntgabe von Beginn und Ende`
* `@nicht-modelliert p86/abs4/satz3: sinngemäß §§ 33, 34 ASVG`
* `@nicht-modelliert p86/abs5/satz1: Eintreibung nach ASVG`
* `@nicht-modelliert p86/abs5/satz2: Verweis auf §§ 65 bis 69 ASVG`
* `@nicht-modelliert p86/abs5/satz3: Sozialversicherungsprüfung`
* `@nicht-modelliert p86/abs6/satz1: Wahl monatlich oder jährlich bei geringfügiger Beschäftigung`
* `@nicht-modelliert p86/abs6/satz2: Vereinbarung nach § 58 Abs 8 ASVG`
* `@nicht-modelliert p86/abs6/satz4: Fälligkeit nach § 58 ASVG`
* `@nicht-modelliert p86/abs6/satz6: Änderung der Zahlungsweise nur zum Jahresende`
* `@nicht-modelliert p86/abs6/satz7: Meldung der Änderung`
* `@nicht-modelliert p86/abs7/satz1: Weiterleitung nach Prüfung`
* `@nicht-modelliert p86/abs7/satz2: Auszahlung an die Arbeitnehmerin nach Urteil oder Vergleich`
* `@nicht-modelliert p86/abs9: Entgeltbegriff nach § 49 ASVG`
* `@nicht-modelliert p86/abs10: Begriff der Anwartschaftsberechtigten`
* `@nicht-modelliert p86/abs11/satz1: Begriff der Abfertigungsanwartschaft`
* `@nicht-modelliert p86/abs11/strich1: Beiträge abzüglich Verwaltungskosten`
* `@nicht-modelliert p86/abs11/strich2: Verzugszinsen`
* `@nicht-modelliert p86/abs11/strich3: Übertragung aus anderer Kasse`
* `@nicht-modelliert p86/abs11/strich4: Veranlagungsergebnisse`
* `@nicht-modelliert p86/abs12: Begriff der Altabfertigungsanwartschaft`
* `@nicht-modelliert p87/abs9/satz1: Leistung durch den Krankenversicherungsträger`
* `@nicht-modelliert p87/abs9/satz2: Rückforderung mit dem Kinderbetreuungsgeld`
* `@nicht-modelliert p87/abs7/satz2: Anmerkung des RIS zu Abs 8`
* `@nicht-modelliert p87/abs7/satz3: Anmerkung des RIS zu Abs 8`
* `@nicht-modelliert p87/abs10/satz1: Einhebung wie § 86`
* `@nicht-modelliert p87/abs10/satz2: Anmerkung des RIS, keine Vorschrift`
* `@nicht-modelliert p87/abs10/satz3: Anmerkung des RIS, keine Vorschrift`
* `@nicht-modelliert p88/t1/satz2: Pfändung nach der Exekutionsordnung`
* `@nicht-modelliert p89/abs1: Auswahl durch Betriebsvereinbarung`
* `@nicht-modelliert p89/abs2: Auswahl ohne Betriebsrat durch die Arbeitgeberin`
* `@nicht-modelliert p89/abs4: Meldung der Einleitung vor der Schlichtungsstelle`
* `@nicht-modelliert p89/abs5: Information durch die Schlichtungsstelle`
* `@nicht-modelliert p89/abs6: Weiterleitung nachentrichteter Beiträge`
* `@nicht-modelliert p89/abs7: Veranlagung mangels Auswahl`
* `@nicht-modelliert p90/abs1: Parteien des Beitrittsvertrags`
* `@nicht-modelliert p92/t1: Auskunftspflichten gegenüber der Kasse`
* `@nicht-modelliert p91/abs3/satz2: Nachtragsüberweisung`
* `@nicht-modelliert p93/abs1: Anspruch auf Abfertigung, siehe `lag_ergebnis``
* `@nicht-modelliert p93/abs3: Verfügung erst mit einer späteren Beendigung`
* `@nicht-modelliert p93/abs5/satz2: geringfügiges Verhältnis nach der Eigenpension, Eingabe in `lag_ergebnis``
* `@nicht-modelliert p93/abs7/satz1: schriftliche Bekanntgabe der Verfügung`
* `@nicht-modelliert p93/abs7/satz2: Auftrag für andere Kassen`
* `@nicht-modelliert p93/abs8: Einwendungen bei der Kasse`
* `@nicht-modelliert p93/abs10: Aufforderungen vor der Zuweisung, Eingabe in `lag_zuweisungAnErtraege``
* `@nicht-modelliert p94/abs1: Höhe zum Ende des maßgeblichen Monats`
* `@nicht-modelliert p94/abs2/satz2: Verkürzung der Frist`
* `@nicht-modelliert p94/abs2/satz3: Nachtragszahlung`
* `@nicht-modelliert p94/abs2/satz4: Rückzahlung bei Änderung der Bemessungsgrundlage`
* `@nicht-modelliert p94/abs3/satz3: Veranlagung im Aufschubzeitraum`
* `@nicht-modelliert p94/abs3/satz4: ergänzende Ergebniszuweisung`
* `@nicht-modelliert p94/abs4: Zuweisung der Rückzahlungen`
* `@nicht-modelliert p97/z1: Ersetzung der Begriffe`
* `@nicht-modelliert p97/z3: monatliches Entgelt bei längeren Zahlungszeiträumen`

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 86 bis 94, 97 LAG (Betriebliche Mitarbeitervorsorge: Beiträge, Kassenwahl, Anspruch, Auszahlung, freie Dienstverhältnisse) | `lag_wehrdienst_dreizehnter_monat`, `lag_wehrdienst_aufschub`, `lag_ergebnis_grenzen`, `lag_freie_ausnahmen`

namespace AustrianLawLean.LAG.Mitarbeitervorsorge

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (argKalender)
open AustrianLawLean.BMSVG

/-! ### § 86: Beiträge -/

/-- § 86 Abs 2: Beitrag von 1,53 % ab dem zweiten Monat, bei Wiedereintritt innerhalb von zwölf Monaten ab dem ersten Tag (Cent).

    @key p86/abs2/satz1, p86/abs2/satz2, p86/abs2/satz3 -/
def lag_beitragFuerMonat (monat : Nat) (laenger1Monat wiedereintritt12Monate : Bool) (entgeltInklSonderzahlungen : Nat) : Nat :=
  Abfertigung.beitragFuerMonat monat laenger1Monat wiedereintritt12Monate entgeltInklSonderzahlungen

/-- § 86 Abs 6 Satz 3: Bei jährlicher Zahlung kommen 2,5 % des Beitrags dazu (Cent).

    @key p86/abs6/satz3 -/
def lag_jahresZahlung (beitragCent : Nat) : Nat := beitragCent + beitragCent * 25 / 1000

/-- § 86 Abs 6 Satz 5: Endet das Arbeitsverhältnis bei jährlicher Zahlung, sind die Beiträge bis zum 15. des Folgemonats zu entrichten.

    @key p86/abs6/satz5 -/
def lag_zahlungBeiBeendigung (ende : Datum) : Datum :=
  let m := (⟨ende.jahr, ende.monat, 1⟩ : Datum).plusMonate 1
  ⟨m.jahr, m.monat, 15⟩

/-- § 86 Abs 8: Während der genannten Herabsetzungen ist die Grundlage das Entgelt vor der Herabsetzung; bei Kurzarbeit das höhere aus diesem und dem
    Entgelt mit Kurzarbeitsunterstützung (Cent).

    @key p86/abs8/satz1, p86/abs8/satz2 -/
def lag_bemessungHerabgesetzt (kurzarbeit : Bool) (entgeltVorher entgeltMitUnterstuetzung : Nat) : Nat :=
  if kurzarbeit then max entgeltVorher entgeltMitUnterstuetzung else entgeltVorher

/-- Beispiele: erster Monat frei, Wiedereintritt nicht; 1,53 % von 2 000,00 Euro sind 30,60 Euro, jährlich mit Zuschlag 1 000,00 Euro werden 1 025,00 Euro. -/
theorem lag_beitrag_beispiele :
    lag_beitragFuerMonat 1 true false 200000 = 0 ∧ lag_beitragFuerMonat 2 true false 200000 = 3060 ∧
    lag_beitragFuerMonat 1 false true 200000 = 3060 ∧ lag_jahresZahlung 100000 = 102500 ∧
    lag_zahlungBeiBeendigung ⟨2027, 12, 31⟩ = ⟨2028, 1, 15⟩ ∧ lag_bemessungHerabgesetzt true 300000 320000 = 320000 ∧
    lag_bemessungHerabgesetzt true 300000 200000 = 300000 ∧ lag_bemessungHerabgesetzt false 300000 320000 = 300000 := by
  decide +kernel

/-! ### § 87: Beiträge ohne Entgelt -/

/-- § 87 Abs 1 und 2: Wer den Beitrag im `monat`-ten Monat eines Präsenz- oder Ausbildungsdienstes schuldet, nach der Art des Dienstes
    (§ 19 Abs 1 Z 4, 5, 7 und 8 WG 2001).

    @key p87/abs1/satz1, p87/abs1/satz2, p87/abs2 -/
def lag_wehrdienstSchuldner (d : BesondereBeitraege7.Dienst) (monat : Nat) (aufrecht : Bool) : BesondereBeitraege7.Schuldner :=
  if monat ≤ 12 then { arbeitgeber := Wertung.ofBool aufrecht, bund := .nein }
  else
    match d with
    | .ausbildung => { arbeitgeber := .nein, bund := .nein }
    | .praesenz .zeitsoldat => { arbeitgeber := .nein, bund := .nein }
    | .praesenz .auslandseinsatz => { arbeitgeber := .nein, bund := if aufrecht then .ja else .offen }
    | .praesenz .einsatz | .praesenz .ausserordentlicheUebungen =>
      { arbeitgeber := if aufrecht then .offen else .nein, bund := if aufrecht then .ja else .offen }
    | .praesenz .aufschub | .praesenz .andere => { arbeitgeber := Wertung.ofBool aufrecht, bund := .nein }

/-- § 87 Abs 1 und 3: Beitrag je Dienst aus der fiktiven Grundlage des alten Kinderbetreuungsgeldes, 14,53 Euro je Tag; Abs 3 gilt für Zivil- und
    Auslandsdienst gleich.

    @key p87/abs3 -/
def lag_dienstBeitragCent (tage : Nat) : Nat :=
  BesondereBeitraege7.beitragAusTagsatzCent BesondereBeitraege7.kbgAltTagCent tage

/-- § 87 Abs 7: Beitrag des Bundes während Pflegekarenz (§ 62) oder Freistellung (§§ 65, 66) aus 26,60 Euro je Tag.

    @key p87/abs7/satz1 -/
def lag_pflegeBeitragCent (tage : Nat) : Nat :=
  BesondereBeitraege7.beitragAusTagsatzCent BesondereBeitraege7.kbgPauschalAltTagCent tage

/-- § 87 Abs 4: Während des Krankengeldes 1,53 % der Hälfte des Vormonatsentgelts ohne Sonderzahlungen.

    @key p87/abs4/satz1, p87/abs4/satz2, p87/abs4/satz3 -/
def lag_krankengeldBeitrag (aufrecht : Bool) (vormonatOhneSonderzahlungenCent : Nat) : Option Nat :=
  BesondereBeitraege7.krankengeldBeitrag aufrecht vormonatOhneSonderzahlungenCent

/-- § 87 Abs 5 Satz 1: Grundlage beim Wochengeld, ein Monatsentgelt aus den letzten drei Monaten.

    @key p87/abs5/satz1 -/
def lag_wochengeldBasis (versicherungsfall : Datum) (antragBewilligt : Bool) (entgelt3MonateCent anteiligeSz3MonateCent : Nat) (szHinein : Bool) : Option Nat :=
  BesondereBeitraege7.wochengeldBasis versicherungsfall antragBewilligt entgelt3MonateCent anteiligeSz3MonateCent szHinein

/-- § 87 Abs 5 Satz 2 und Z 1 bis 3: Welche Grundlage bei einem neuerlichen Beschäftigungsverbot gilt.

    @key p87/abs5/satz2, p87/abs5/z1, p87/abs5/z2, p87/abs5/z3, p87/abs5/s1 -/
def lag_grundlageNeuesVerbot (v : BesondereBeitraege7.Vorgeschichte) : BesondereBeitraege7.Grundlage4 :=
  BesondereBeitraege7.grundlage4 v

/-- § 87 Abs 6: Beitrag des FLAF während des Kinderbetreuungsgeldes, wenn seit dem Ende des letzten Arbeitsverhältnisses nicht mehr als drei Jahre liegen.

    @key p87/abs6 -/
def lag_kbgBeitragAnspruch (geburt : Datum) (letztes : BesondereBeitraege7.Letztes) (kbgBeginn : Datum) : Wertung :=
  BesondereBeitraege7.kbgBeitragAnspruch geburt letztes kbgBeginn

/-- Im 13. Monat als Zeitsoldat (Z 4) schuldet nach § 87 niemand, im Auslandseinsatz (Z 8) nur der Bund; im zwölften Monat zahlt noch die Arbeitgeberin. -/
theorem lag_wehrdienst_dreizehnter_monat :
    lag_wehrdienstSchuldner (.praesenz .zeitsoldat) 13 true = { arbeitgeber := .nein, bund := .nein } ∧
    lag_wehrdienstSchuldner (.praesenz .auslandseinsatz) 13 true = { arbeitgeber := .nein, bund := .ja } ∧
    (lag_wehrdienstSchuldner (.praesenz .zeitsoldat) 12 true).arbeitgeber = .ja := by decide

/-- Abweichung vom BMSVG: Ab dem 13. Monat zahlt der Bund nach § 87 bei außerordentlichen Übungen und nicht beim Aufschubpräsenzdienst, nach § 7 BMSVG
    umgekehrt; sonst rechnen beide gleich. -/
theorem lag_wehrdienst_aufschub :
    (lag_wehrdienstSchuldner (.praesenz .ausserordentlicheUebungen) 13 true).bund = .ja ∧
    (BesondereBeitraege7.wehrdienstSchuldner (.praesenz .ausserordentlicheUebungen) 13 true).bund = .nein ∧
    (lag_wehrdienstSchuldner (.praesenz .aufschub) 13 true).bund = .nein ∧
    (BesondereBeitraege7.wehrdienstSchuldner (.praesenz .aufschub) 13 true).bund = .ja ∧
    (∀ d monat aufrecht, d ≠ .praesenz .aufschub → d ≠ .praesenz .ausserordentlicheUebungen →
      lag_wehrdienstSchuldner d monat aufrecht = BesondereBeitraege7.wehrdienstSchuldner d monat aufrecht) := by
  refine ⟨by decide, by decide, by decide, by decide, ?_⟩
  intro d monat aufrecht h1 h2
  cases d with
  | ausbildung => rfl
  | praesenz a => cases a <;> first | rfl | exact absurd rfl h1 | exact absurd rfl h2

/-- Beispiele zum dreizehnten Monat und zu den fiktiven Grundlagen: 30 Tage Dienst ergeben 6,66 Euro, 30 Tage Pflegekarenz 12,20 Euro. -/
theorem lag_ohneEntgelt_beispiele :
    (lag_wehrdienstSchuldner (.praesenz .einsatz) 13 true).bund = .ja ∧ (lag_wehrdienstSchuldner (.praesenz .ausserordentlicheUebungen) 13 true).arbeitgeber = .offen ∧
    (lag_wehrdienstSchuldner (.praesenz .andere) 13 true).arbeitgeber = .ja ∧ (lag_wehrdienstSchuldner .ausbildung 13 true).bund = .nein ∧
    (lag_wehrdienstSchuldner (.praesenz .auslandseinsatz) 13 false).bund = .offen ∧ lag_dienstBeitragCent 30 = 666 ∧ lag_pflegeBeitragCent 30 = 1220 ∧
    lag_krankengeldBeitrag true 200000 = some 1530 ∧ lag_krankengeldBeitrag false 200000 = none := by
  decide +kernel

/-! ### § 89: Auswahl der Kasse -/

/-- § 89 Abs 3 Satz 1: Information binnen einer Woche.

    @key p89/abs3/satz1 -/
def lag_informationRechtzeitig (absichtSteht informiert : Datum) : Wertung :=
  KassenAuswahl9.informationRechtzeitig (argKalender .offen) absichtSteht informiert

/-- § 89 Abs 3 Satz 2: Einwände binnen zwei Wochen.

    @key p89/abs3/satz2 -/
def lag_einwandRechtzeitig (informiert einwand : Datum) : Wertung :=
  KassenAuswahl9.einwandRechtzeitig (argKalender .offen) informiert einwand

/-- § 89 Abs 3 Satz 2: Ab einem Drittel Einwänden muss eine andere Kasse vorgeschlagen werden.

    @key p89/abs3/satz2 -/
def lag_drittelErreicht (einwender arbeitnehmer : Nat) : Bool :=
  KassenAuswahl9.drittelErreicht einwender arbeitnehmer

/-- § 89 Abs 3 Satz 3: Beiziehung einer freiwilligen Interessenvertretung auf Verlangen.

    @key p89/abs3/satz3 -/
def lag_vertretungBeizuziehen (drittel verlangt : Bool) : Wertung :=
  KassenAuswahl9.vertretungBeizuziehen drittel verlangt

/-- § 89 Abs 3 Satz 4: Entscheidung der Schlichtungsstelle.

    @key p89/abs3/satz4 -/
def lag_schlichtungsstelleEntscheidet (beigezogen einvernehmen zweiWochenVorbei antrag : Bool) : Wertung :=
  KassenAuswahl9.schlichtungsstelleEntscheidet beigezogen einvernehmen zweiWochenVorbei antrag

/-- § 89 Abs 3 Satz 5: Streitteile sind Arbeitgeberin und Interessenvertretung.

    @key p89/abs3/satz5 -/
def lag_istStreitteil (b : KassenAuswahl9.Beteiligter) : Bool := KassenAuswahl9.istStreitteil b

/-- § 89 Abs 8: Zuweisungsverfahren, wenn sechs Monate nach Beginn noch kein Beitrittsvertrag besteht.

    @key p89/abs8 -/
def lag_zuweisungEinzuleiten (beginn heute : Datum) (vertrag : Option Datum) : Wertung :=
  KassenAuswahl9.zuweisungEinzuleiten (argKalender .offen) beginn heute vertrag

/-- § 89 Abs 9: Ein Antrag an die Schlichtungsstelle innerhalb der Frist hemmt ihren Ablauf ab dem Antragstag.

    @key p89/abs9/satz1, p89/abs9/satz2 -/
def lag_ablaufNachHemmung (altesEnde antrag verfahrensende : Datum) : Datum :=
  KassenAuswahl9.ablaufNachHemmung altesEnde antrag verfahrensende

/-- § 89 Abs 10: Beitrittsvertrag binnen 14 Tagen nach Zugang des Beschlusses oder in der längeren Restfrist.

    @key p89/abs10 -/
def lag_vertragNachBeschlussRechtzeitig (zugang verbliebenBis abschluss : Datum) : Wertung :=
  KassenAuswahl9.vertragNachBeschlussRechtzeitig (argKalender .offen) zugang verbliebenBis abschluss

/-- Beispiele: ein Drittel genügt, darunter nicht; zwei Wochen ab 1. März bis 15. März, Beitrittsfrist ab 1. März 2027 bis 1. September. -/
theorem lag_auswahl_grenzen :
    lag_drittelErreicht 3 9 = true ∧ lag_drittelErreicht 2 9 = false ∧
    lag_einwandRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 3, 15⟩ = .ja ∧ lag_einwandRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 3, 16⟩ = .nein ∧
    lag_zuweisungEinzuleiten ⟨2027, 3, 1⟩ ⟨2027, 9, 1⟩ none = .nein ∧ lag_zuweisungEinzuleiten ⟨2027, 3, 1⟩ ⟨2027, 9, 2⟩ none = .ja := by
  decide +kernel

/-! ### §§ 90, 91: Beitrittsvertrag und Wechsel -/

/-- § 90 Abs 2: Mindestangaben, die fehlen.

    @key p90/abs2/satz1, p90/abs2/z1, p90/abs2/z2, p90/abs2/z3, p90/abs2/z4, p90/abs2/z5, p90/abs2/z6, p90/abs2/z7, p90/abs2/z8 -/
def lag_fehlendeAngaben (enthalten : List KassenAuswahl9.Angabe) (mitZinsgarantie : Bool) : List KassenAuswahl9.Angabe :=
  KassenAuswahl9.fehlendeAngaben enthalten mitZinsgarantie

/-- § 90 Abs 3: Kontrahierungszwang.

    @key p90/abs3 -/
def lag_kontrahierungszwang (abgelehnt gesetzesgemaess schriftlichBestanden : Bool) : Wertung :=
  KassenAuswahl9.kontrahierungszwang abgelehnt gesetzesgemaess schriftlichBestanden

/-- § 90 Abs 4 Satz 1: Überprüfung der Angemessenheit innerhalb eines halben Jahres.

    @key p90/abs4/satz1, p90/abs4/satz2 -/
def lag_ueberpruefungRechtzeitig (abschluss antrag : Datum) : Wertung :=
  KassenAuswahl9.ueberpruefungRechtzeitig (argKalender .offen) abschluss antrag

/-- § 90 Abs 4 Satz 3: Die Differenz zu höheren, gerichtlich festgesetzten Kosten trägt die Arbeitgeberin (Zehntelprozent).

    @key p90/abs4/satz3 -/
def lag_differenzArbeitgeber (gerichtlich ueblich : Nat) : Nat := KassenAuswahl9.differenzArbeitgeber gerichtlich ueblich

/-- § 91 Abs 1 und 2: Kündigung mit sechs Monaten, einvernehmliche Beendigung frühestens drei Monate später, nur zum Bilanzstichtag, mit gesicherter
    Übertragung und für alle gemeinsam.

    @key p91/abs1/satz1, p91/abs1/satz2, p91/abs2/satz1, p91/abs2/satz2, p91/abs2/satz3 -/
def lag_beendigungWirksam (art : KassenAuswahl9.Beendigungsart) (uebertragungGesichert alleGemeinsam istBilanzstichtag : Bool) (erklaert stichtag : Datum) : Wertung :=
  KassenAuswahl9.beendigungWirksam art uebertragungGesichert alleGemeinsam istBilanzstichtag erklaert stichtag

/-- § 91 Abs 3 Satz 1: Übertragung binnen fünf Bankarbeitstagen nach dem Ende des zweiten Monats nach dem Bilanzstichtag.

    @key p91/abs3/satz1 -/
def lag_uebertragungBis (feiertage : List Datum) (stichtag : Datum) : Datum :=
  KassenAuswahl9.uebertragungBis feiertage stichtag

/-- § 91 Abs 3 Satz 3: Ab dem Bilanzstichtag gehen die Beiträge an die neue Kasse.

    @key p91/abs3/satz3 -/
def lag_beitragsKasse (zahltag stichtag : Datum) : KassenAuswahl9.Kasse := KassenAuswahl9.beitragsKasse zahltag stichtag

/-- § 91 Abs 4: Wechsel auf Verlangen.

    @key p91/abs4 -/
def lag_wechselAufVerlangen (arbeitgeber betriebsrat mitBetriebsrat : Bool) (verlangende arbeitnehmer : Nat) : Bool :=
  KassenAuswahl9.wechselAufVerlangen arbeitgeber betriebsrat mitBetriebsrat verlangende arbeitnehmer

/-- Beispiele: Kündigung am 30. Juni zum 31. Dezember wirksam, am 1. Juli nicht mehr. -/
theorem lag_wechsel_grenzen :
    lag_beendigungWirksam .kuendigung true true true ⟨2027, 6, 30⟩ ⟨2027, 12, 31⟩ = .ja ∧
    lag_beendigungWirksam .kuendigung true true true ⟨2027, 7, 1⟩ ⟨2027, 12, 31⟩ = .nein ∧
    lag_beendigungWirksam .einvernehmlich true true true ⟨2027, 9, 30⟩ ⟨2027, 12, 31⟩ = .ja ∧
    lag_beendigungWirksam .einvernehmlich false true true ⟨2027, 1, 1⟩ ⟨2027, 12, 31⟩ = .nein ∧
    lag_beitragsKasse ⟨2027, 12, 31⟩ ⟨2027, 12, 31⟩ = .neue ∧ lag_beitragsKasse ⟨2027, 12, 30⟩ ⟨2027, 12, 31⟩ = .alte := by
  decide +kernel

/-! ### § 93: Anspruch -/

/-- § 93 Abs 2, 4, 5 Satz 1 und 6 Satz 1: Welche Verfügung die Lage bei Beendigung zulässt (wie § 14 BMSVG); die Teilzeit nach §§ 44, 45, 51 LAG ist
    `kuendigungDurchArbeitnehmerTeilzeitMSchGVKG`.

    @key p93/abs2/satz1, p93/abs2/z1, p93/abs2/z2, p93/abs2/z3, p93/abs2/z4/satz1, p93/abs4/satz1, p93/abs4/z1, p93/abs4/z2, p93/abs4/z3, p93/abs5/satz1 -/
def lag_ergebnis (l : Abfertigung.Lage) : Abfertigung.Ergebnis := Abfertigung.ergebnis l

/-- § 93 Abs 2 Z 4 Satz 2 bis 4: Beitragsmonate zusammengerechnet, ohne noch aufrechte Arbeitsverhältnisse, mit der Zeit nach dem Ende.

    @key p93/abs2/z4/satz2, p93/abs2/z4/satz3, p93/abs2/z4/satz4 -/
def lag_beitragsmonate (zeiten : List AuszahlungFaellig15.Zeit) : Nat := AuszahlungFaellig15.beitragsmonate zeiten

/-- § 93 Abs 6 Satz 1: Wer nach dem Tod direkt anspruchsberechtigt ist.

    @key p93/abs6/satz1, p93/abs6/satz2 -/
def lag_direktBerechtigt (todestag : Datum) (a : AuszahlungFaellig15.Angehoerig) (familienbeihilfeBeimTod : Bool) : Wertung :=
  AuszahlungFaellig15.direktBerechtigt todestag a familienbeihilfeBeimTod

/-- § 93 Abs 6 Satz 3: Schriftliche Geltendmachung innerhalb von drei Monaten ab dem Tod.

    @key p93/abs6/satz3 -/
def lag_todAnspruchRechtzeitig (tod geltendmachung : Datum) (schriftlich : Bool) : Wertung :=
  AuszahlungFaellig15.anspruchRechtzeitig (argKalender .offen) tod geltendmachung schriftlich

/-- § 93 Abs 6 Satz 4: Auszahlung binnen fünf Bankarbeitstagen nach Ablauf der drei Monate.

    @key p93/abs6/satz4 -/
def lag_todAuszahlungBis (feiertage : List Datum) (tod : Datum) : Option Datum :=
  AuszahlungFaellig15.todAuszahlungBis (argKalender .offen) feiertage tod

/-- § 93 Abs 6 Satz 5: Wer die Frist versäumt, kann anteilig von denen verlangen, an die ausgezahlt wurde.

    @key p93/abs6/satz5 -/
def lag_spaetBerechtigt (berechtigt : Wertung) (rechtzeitig ausgezahlt : Bool) : Wertung :=
  AuszahlungFaellig15.spaetBerechtigt berechtigt rechtzeitig ausgezahlt

/-- § 93 Abs 6 Satz 6: Meldet sich niemand, fällt die Abfertigung in die Verlassenschaft.

    @key p93/abs6/satz6 -/
def lag_nachTod (todestag : Datum) (jemandGemeldet : Bool) : AuszahlungFaellig15.Nachfolge :=
  AuszahlungFaellig15.nachTod todestag jemandGemeldet

/-- § 93 Abs 9: Zuweisung kleiner Anwartschaften an die Veranlagungserträge.

    @key p93/abs9 -/
def lag_zuweisungAnErtraege (fristAblauf : Datum) (monate anwartschaftCent tagesHbglCent : Nat)
    (zehnJahreOhneBeitraege auszahlungVerlangt beideAufforderungen : Bool) : Wertung :=
  AuszahlungFaellig15.zuweisungAnErtraege fristAblauf monate anwartschaftCent tagesHbglCent zehnJahreOhneBeitraege auszahlungVerlangt beideAufforderungen

/-- Beispiele: Mit 35 Beitragsmonaten bleibt nur die Weiterveranlagung, mit 36 ist die Verfügung möglich; Selbstkündigung sperrt, die Kündigung während der
    Elternteilzeit nicht. -/
theorem lag_ergebnis_grenzen :
    lag_ergebnis { beendigung := .kuendigungDurchArbeitgeber, beitragsmonate := 35, pensionsfall := .keiner } = .nurWeiterveranlagung ∧
    lag_ergebnis { beendigung := .kuendigungDurchArbeitgeber, beitragsmonate := 36, pensionsfall := .keiner } = .verfuegungMoeglich ∧
    lag_ergebnis { beendigung := .kuendigungDurchArbeitnehmer, beitragsmonate := 60, pensionsfall := .keiner } = .nurWeiterveranlagung ∧
    lag_ergebnis { beendigung := .kuendigungDurchArbeitnehmerTeilzeitMSchGVKG, beitragsmonate := 60, pensionsfall := .keiner } = .verfuegungMoeglich ∧
    lag_ergebnis { beendigung := .tod, beitragsmonate := 0, pensionsfall := .keiner } = .anAngehoerige := by decide

/-- Beispiele zum Tod: Kinder nur mit Familienbeihilfe, Lebensgefährtin oder Lebensgefährte nicht; drei Monate ab 10. März 2027. -/
theorem lag_tod_grenzen :
    lag_direktBerechtigt ⟨2027, 3, 10⟩ .kind false = .nein ∧ lag_direktBerechtigt ⟨2027, 3, 10⟩ .kind true = .ja ∧
    lag_direktBerechtigt ⟨2027, 3, 10⟩ .lebensgefaehrte true = .nein ∧
    lag_todAnspruchRechtzeitig ⟨2027, 3, 10⟩ ⟨2027, 6, 10⟩ true = .ja ∧ lag_todAnspruchRechtzeitig ⟨2027, 3, 10⟩ ⟨2027, 6, 11⟩ true = .nein ∧
    lag_todAnspruchRechtzeitig ⟨2027, 3, 10⟩ ⟨2027, 6, 10⟩ false = .nein := by
  decide +kernel

/-! ### § 94: Fälligkeit und Aufschub -/

/-- § 94 Abs 2 Satz 1: Fällig am Ende des zweitfolgenden Monats nach der Geltendmachung, frühestens ab der Beendigung (`frueheste`).

    @key p94/abs2/satz1 -/
def lag_faelligAm (beitragszeitraum geltendmachung frueheste : Datum) : Option Datum :=
  AuszahlungFaellig15.faelligAm beitragszeitraum geltendmachung frueheste

/-- § 94 Abs 2 Satz 1: zu leisten binnen fünf Bankarbeitstagen.

    @key p94/abs2/satz1 -/
def lag_zahlungBis (beitragszeitraum : Datum) (feiertage : List Datum) (faellig : Datum) : Option Datum :=
  AuszahlungFaellig15.zahlungBis beitragszeitraum feiertage faellig

/-- § 94 Abs 3 Satz 1 und 2: Aufschub ein bis sechs Monate, einmalig, mindestens 14 Tage vor der Auszahlung.

    @key p94/abs3/satz1, p94/abs3/satz2 -/
def lag_aufschubWirksam (a : AuszahlungFaellig15.Anlass) (monate : Nat) (erstmals : Bool) (einlangen auszahlung : Datum) : Wertung :=
  AuszahlungFaellig15.aufschubWirksam a monate erstmals einlangen auszahlung

/-! ### § 97: Freie Dienstverhältnisse -/

/-- Die Regeln, die § 97 Z 2 für freie Dienstverhältnisse ausnimmt, und die übrigen der §§ 86 bis 95. -/
inductive Regel where
  | paragraph86Abs8
  | paragraph87Abs7
  | paragraph89Abs3Satz4Und5
  | paragraph89Abs4_5_9_10
  | paragraph93Abs2Z4Letzter
  | uebrige
  deriving DecidableEq, Repr

/-- § 97 Z 2: Ob die Regel für freie Dienstverhältnisse gilt.

    @key p97/t1/satz1, p97/z2 -/
def lag_giltFuerFreie : Regel → Bool
  | .uebrige => true
  | _ => false

/-- Die Ausnahmen des § 97 Z 2. -/
theorem lag_freie_ausnahmen :
    lag_giltFuerFreie .paragraph86Abs8 = false ∧ lag_giltFuerFreie .paragraph87Abs7 = false ∧
    lag_giltFuerFreie .paragraph89Abs3Satz4Und5 = false ∧ lag_giltFuerFreie .paragraph89Abs4_5_9_10 = false ∧
    lag_giltFuerFreie .paragraph93Abs2Z4Letzter = false ∧ lag_giltFuerFreie .uebrige = true := by decide

/-- Weitere Werte zu den Dienstzeiten: Wer den Beitrag im dreizehnten Monat schuldet, und die fiktiven Grundlagen. -/
theorem lag_wehrdienst_raender :
    lag_wehrdienstSchuldner (.praesenz .andere) 12 true = { arbeitgeber := .ja, bund := .nein } ∧
    lag_wehrdienstSchuldner .ausbildung 13 true = { arbeitgeber := .nein, bund := .nein } ∧
    lag_wehrdienstSchuldner (.praesenz .zeitsoldat) 13 true = { arbeitgeber := .nein, bund := .nein } ∧
    lag_wehrdienstSchuldner (.praesenz .auslandseinsatz) 13 true = { arbeitgeber := .nein, bund := .ja } ∧
    lag_wehrdienstSchuldner (.praesenz .auslandseinsatz) 13 false = { arbeitgeber := .nein, bund := .offen } ∧
    lag_wehrdienstSchuldner (.praesenz .einsatz) 13 false = { arbeitgeber := .nein, bund := .offen } ∧
    lag_wehrdienstSchuldner (.praesenz .einsatz) 13 true = { arbeitgeber := .offen, bund := .ja } ∧
    lag_wehrdienstSchuldner (.praesenz .andere) 13 true = { arbeitgeber := .ja, bund := .nein } ∧
    lag_wochengeldBasis ⟨2023, 1, 1⟩ true 900000 300000 true = some 400000 ∧
    lag_wochengeldBasis ⟨2023, 1, 1⟩ false 900000 300000 true = none ∧
    lag_wochengeldBasis ⟨2025, 1, 1⟩ false 900000 300000 false = some 300000 ∧
    lag_zahlungBeiBeendigung ⟨2027, 3, 31⟩ = ⟨2027, 4, 15⟩ := by
  decide +kernel

/-- Die Fristen und Verfahrensschritte der Auswahl; ein Karfreitag als letzter Tag (26. März 2027) bleibt offen. -/
theorem lag_auswahl_raender :
    lag_informationRechtzeitig ⟨2027, 3, 19⟩ ⟨2027, 3, 30⟩ = .offen ∧
    lag_einwandRechtzeitig ⟨2027, 3, 12⟩ ⟨2027, 3, 30⟩ = .offen ∧
    lag_zuweisungEinzuleiten ⟨2026, 9, 26⟩ ⟨2027, 3, 30⟩ none = .offen ∧
    lag_vertragNachBeschlussRechtzeitig ⟨2027, 3, 12⟩ ⟨2027, 3, 15⟩ ⟨2027, 3, 30⟩ = .offen ∧
    lag_vertragNachBeschlussRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 5, 3⟩ ⟨2027, 4, 1⟩ = .ja ∧
    lag_ueberpruefungRechtzeitig ⟨2026, 9, 26⟩ ⟨2027, 3, 30⟩ = .offen ∧
    lag_vertretungBeizuziehen true true = .ja ∧ lag_vertretungBeizuziehen true false = .offen ∧ lag_vertretungBeizuziehen false true = .offen ∧
    lag_schlichtungsstelleEntscheidet true false true true = .ja ∧ lag_schlichtungsstelleEntscheidet false false true true = .offen ∧
    lag_schlichtungsstelleEntscheidet true true true true = .nein ∧ lag_schlichtungsstelleEntscheidet true false false true = .offen ∧
    lag_schlichtungsstelleEntscheidet true false true false = .offen ∧
    lag_ablaufNachHemmung ⟨2027, 3, 31⟩ ⟨2027, 3, 22⟩ ⟨2027, 6, 1⟩ = ⟨2027, 6, 11⟩ := by
  decide +kernel

/-- Beitrittsvertrag und Wechsel. -/
theorem lag_vertrag_raender :
    lag_fehlendeAngaben [] false ≠ lag_fehlendeAngaben [] true ∧
    lag_kontrahierungszwang true true true = .ja ∧ lag_kontrahierungszwang false true true = .offen ∧
    lag_kontrahierungszwang true false true = .nein ∧ lag_kontrahierungszwang true true false = .nein ∧
    lag_differenzArbeitgeber 20 15 = 5 ∧
    lag_wechselAufVerlangen true false true 0 9 = true ∧ lag_wechselAufVerlangen false true true 0 9 = true ∧
    lag_wechselAufVerlangen false true false 0 9 = false ∧ lag_wechselAufVerlangen false false false 3 9 = true ∧
    lag_wechselAufVerlangen false false true 3 9 = false := by
  decide +kernel

/-- Tod, Zuweisung, Fälligkeit und Aufschub. -/
theorem lag_tod_und_faelligkeit_raender :
    lag_todAnspruchRechtzeitig ⟨2026, 12, 26⟩ ⟨2027, 3, 30⟩ true = .offen ∧
    lag_todAuszahlungBis [] ⟨2028, 12, 30⟩ = none ∧
    lag_spaetBerechtigt .ja false true = .ja ∧ lag_spaetBerechtigt .ja true true = .offen ∧ lag_spaetBerechtigt .ja false false = .offen ∧
    lag_nachTod ⟨2027, 3, 1⟩ true = .angehoerige ∧ lag_nachTod ⟨2027, 3, 1⟩ false = .verlassenschaft ∧
    lag_zuweisungAnErtraege ⟨2027, 3, 1⟩ 35 100 10000 true false true = .ja ∧
    lag_zuweisungAnErtraege ⟨2027, 3, 1⟩ 35 100 10000 false false true = .nein ∧
    lag_zuweisungAnErtraege ⟨2027, 3, 1⟩ 35 100 10000 true true true = .nein ∧
    lag_zuweisungAnErtraege ⟨2027, 3, 1⟩ 35 100 10000 true false false = .nein ∧
    lag_faelligAm ⟨2027, 1, 1⟩ ⟨2027, 2, 10⟩ ⟨2027, 5, 31⟩ = some ⟨2027, 7, 31⟩ ∧
    lag_aufschubWirksam .auszahlung 2 true ⟨2027, 3, 1⟩ ⟨2027, 3, 31⟩ = .ja ∧
    lag_aufschubWirksam .auszahlung 2 false ⟨2027, 3, 1⟩ ⟨2027, 3, 31⟩ = .nein := by
  decide +kernel

/-- Die Zinsgarantie gehört nur dann zu den Pflichtangaben, wenn sie gewährt wird. -/
theorem lag_angaben_zinsgarantie :
    (lag_fehlendeAngaben [] true).contains .zinsgarantie = true ∧
    (lag_fehlendeAngaben [] false).contains .zinsgarantie = false := by
  decide +kernel

end AustrianLawLean.LAG.Mitarbeitervorsorge
