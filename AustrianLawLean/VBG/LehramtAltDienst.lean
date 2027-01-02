import AustrianLawLean.VBG.LehramtAltEntgelt
import AustrianLawLean.VBG.HochschulEntgelt
import AustrianLawLean.VBG.Abfertigung
import AustrianLawLean.VBG.Beendigung
import AustrianLawLean.BDG.LehrerDienst
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Vertragslehrpersonen im alten Lehramtsrecht: Mehrdienst, Krankheit, Bezeichnung, Ferien, Kündigung, Abfertigung, Hochschule (§§ 91 bis 91g, 91i bis 91l, 92d, 92e VBG)

Fassung: RIS, geltende Fassung am 1. Jänner 2027, CC BY 4.0. Vertragsbedienstetengesetz 1948 (VBG, Gesetzesnummer `10008115`):
§ 91 (`NOR40172493`), § 91a (`NOR40160571`), § 91b (`NOR40197778`), § 91c (`NOR40212537`), § 91d (`NOR40172614`), § 91e (`NOR40160575`),
§ 91f (`NOR40197759`), § 91g (`NOR40160577`), § 91i (`NOR40172495`), § 91j (`NOR40160585`), § 91k (`NOR40160586`), § 91l (`NOR40172496`),
§ 92d (`NOR40172497`), § 92e (`NOR40139747`). Personenkreis: Vertragslehrer des Bundes (bei § 92d Vertragshochschullehrpersonen), nicht
Beamte, Landes- oder Gemeindebedienstete.

Zitate:
* **§ 91a Abs 2 Satz 1 VBG (Auszug):** „so behält er den Anspruch auf das Monatsentgelt bis zur Dauer von 42 Kalendertagen.“
* **§ 91g Abs 2 Satz 1 VBG:** „Die Kündigungsfrist beträgt für beide Teile einen Monat und hat mit dem Ablauf eines Kalendermonates zu enden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 2. Jänner 2027 (`ris.py judikatur`, Gericht Justiz, Rechtssätze): `"VBG §91"`, `"VBG §91a"`, `"VBG §91d"`, `"VBG §91f"`,
`"VBG §91g"`, `"VBG §91l"` je 0 Treffer. Übrige Paragrafen, VwGH, VfGH und Entscheidungstexte nicht abgefragt.

## Spannungen

* **§ 91a Abs 3:** „für den gleichen Zeitraum“: Bei verlängerter Vollzahlung kann das 42 oder die Gesamtdauer sein; zwischen den beiden möglichen Enden (samt zuerkannter Verlängerung) ist das Ergebnis offen.
* **§ 91k Abs 1:** nennt die Gruppen „l 2, l 1 und l pa“; § 90d kennt l pa nicht, Satz 2 ordnet l pa die Ansätze von l ph zu.
* **§ 91g Abs 1:** „teilbeschäftigte Vertragslehrer“ steht unter der Überschrift des Schemas II L; ob auch Teilbeschäftigte in I L gemeint sind, bleibt offen.

## Befunde

* Lehrkräfte im Schema II L behalten bei Krankheit das Entgelt grundsätzlich 42 Kalendertage voll, dann 42 Tage zur Hälfte; mit dem Ende dieser Zeit endet das Dienstverhältnis, wenn nicht vorher die Fortsetzung vereinbart ist (`vbg_lalt_krankheit_halbes_entgelt_dann_ende`).

## Annahmen

* Krankheitstage zählen ab dem ersten Tag der Verhinderung, mit den Fortsetzungen nach Abs 5; „kann“-Verlängerungen sind Eingaben (gewährte Tage, höchstens 42).
* Rundung der 1,92 % nennt der Text nicht: Ab- und Aufrunden.

## Nicht modelliert

* @nicht-modelliert p91/abs1: Sinngemäße Anwendung des § 61 GehG; das Gehaltsgesetz ist nicht formalisiert, die zu bezahlenden Vertretungsstunden sind Eingabe.
* @nicht-modelliert p91a/abs7: aufgehoben.
* @nicht-modelliert p92e/t1: Vergütung der bis 31. August 2013 nicht verbrauchten Wochen-Werteinheiten nach § 61 Abs 18 GehG; das Gehaltsgesetz ist nicht formalisiert, Altbestände aus der Zeit bis 2013.

## Mutation

Vor der Endkontrolle: 259 Mutanten, 246 gültig, 240 getötet; die Überlebenden gleichwertig. Davon bestehen noch `vertretungsVerguetung` (die Reste
modulo 10 000 sind gerade, `+ 9998` rundet wie `+ 9999`) und `erhoehterSatz` (Reste Vielfache von 25). `leitungsbezeichnung`, `pensionsalterFuerErsatzleistung`, `entgeltLpa` und
`zusammengerechneteMonate` haben keinen gültigen Mutanten (Zeichenketten, Durchreichen, Summe).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 91 bis 91g, 91i bis 91l, 92d, 92e VBG (Mehrdienst, Krankheit II L, Ferien, Kündigung, Abfertigung) | `vbg_lalt_krankheit_halbes_entgelt_dann_ende`, `vbg_lalt_kuendigungsfrist_monatsende`

namespace AustrianLawLean.VBG.LehramtAltDienst

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.VBG.LehramtAltEinreihung (LGruppe)

/-! ## Mehrdienstleistung (§ 91) -/

/-- § 91 Abs 2: Darf eine teilbeschäftigte I-L- oder eine II-L-Lehrperson über die vertragliche Lehrverpflichtung hinaus zur Vertretung eines
    vorübergehend verhinderten Lehrers herangezogen werden? Nur, wenn der Unterricht sonst nicht sichergestellt ist. Für vollbeschäftigte
    I-L-Lehrer nach diesem Absatz nichts (offen). @key p91/abs2 -/
def heranziehungZurVertretung (teilbeschaeftigtIL schemaIIL unterrichtSonstNichtSicher vertretungVoruebergehend : Bool) : Wertung :=
  if !(teilbeschaeftigtIL || schemaIIL) then .offen else .ofBool (unterrichtSonstNichtSicher && vertretungVoruebergehend)

/-- § 91 Abs 3: Vergütung für `stunden` nach § 61 Abs 1 GehG zu bezahlende Vertretungsstunden: je 1,92 % der Jahresentlohnung für eine
    Jahreswochenstunde samt Teuerungszulagen und Dienstzulagen nach § 90p (`jahresbetragJeStunde`, Cent). Ab- und aufgerundet.
    @key p91/abs3/satz1 @key p91/abs3/satz2 -/
def vertretungsVerguetung (jahresbetragJeStunde stunden : Nat) : Nat × Nat :=
  (jahresbetragJeStunde * 192 * stunden / 10000, (jahresbetragJeStunde * 192 * stunden + 9999) / 10000)

example : heranziehungZurVertretung true false true true = .ja ∧ heranziehungZurVertretung false true true true = .ja ∧
    heranziehungZurVertretung false false true true = .offen ∧ heranziehungZurVertretung false true false true = .nein ∧
    heranziehungZurVertretung true false true false = .nein ∧ vertretungsVerguetung 300000 1 = (5760, 5760) ∧
    vertretungsVerguetung 300001 3 = (17280, 17281) := by decide

/-! ## Dienstverhinderung im Schema II L (§ 91a) -/

/-- § 91a Abs 1: Diese Regeln gelten für II L anstelle des § 24. @key p91a/abs1 -/
def ersetztParagraph24 (schemaIIL : Bool) : Wertung := if schemaIIL then .ja else .nein

/-- § 91a Abs 2 bis 4: Anteil des Monatsentgelts in Prozent am `tag`-ten Kalendertag der Verhinderung durch Unfall oder Krankheit nach Dienstantritt,
    ohne Vorsatz und grobe Fahrlässigkeit. `vollVerlaengert` (höchstens 42, „kann“, nur bei besonderer Eignung oder mangels Bewerbers) und
    `halbVerlaengert` (höchstens 42) sind die zuerkannten weiteren Tage. `none`: nach diesem Paragrafen offen (Verschulden, vor Dienstantritt,
    oder bei verlängerter Vollzahlung die Tage zwischen dem kürzeren und dem längeren möglichen 50-%-Zeitraum); nach dem Ende des Dienstverhältnisses (`dienstverhaeltnisEndet`)
    0. @key p91a/abs2/satz1 @key p91a/abs2/satz2 @key p91a/abs3/satz1 @key p91a/abs3/satz2 @key p91a/abs4 -/
def entgeltProzent (nachDienstantritt unfallOderKrankheit : Bool) (verschulden : Wertung) (tag vollVerlaengert halbVerlaengert : Nat)
    (dienstverhaeltnisEndet : Bool) : Option Nat :=
  if dienstverhaeltnisEndet then some 0
  else if !(nachDienstantritt && unfallOderKrankheit) || verschulden ≠ .nein || tag = 0 then none
  else
    let voll := 42 + min vollVerlaengert 42
    if tag ≤ voll then some 100
    else if tag ≤ voll + 42 + min halbVerlaengert 42 then some 50
    else if tag ≤ voll + voll + min halbVerlaengert 42 then none
    else some 0

example : entgeltProzent true true .nein 84 50 0 false = some 100 ∧ entgeltProzent true true .nein 85 50 0 false = some 50 ∧
    entgeltProzent true true .nein 86 1 0 false = none ∧ entgeltProzent true true .nein 126 0 50 false = some 50 ∧
    entgeltProzent true true .nein 127 0 50 false = some 0 ∧ entgeltProzent true true .nein 90 1 5 false = some 50 ∧ entgeltProzent true true .nein 91 1 5 false = none ∧
    entgeltProzent true true .nein 92 1 5 false = some 0 := by decide

/-- § 91a Abs 5: Tritt innerhalb von sechs Monaten nach Wiederantritt abermals eine Verhinderung durch Krankheit oder infolge desselben Unfalles
    ein, gilt sie als Fortsetzung. @key p91a/abs5 -/
def istFortsetzung (krankheit desselbenUnfalls : Bool) (wiederantritt neuerBeginn : Datum) : Bool :=
  (krankheit || desselbenUnfalls) && VBG.Beendigung.istFortsetzungAbs9 wiederantritt neuerBeginn

/-- § 91a Abs 6: Das Dienstverhältnis endet mit dem Ablauf der nach Abs 2 und 3 entlohnten Zeit, außer die Fortsetzung wurde vorher vereinbart.
    @key p91a/abs6 -/
def dienstverhaeltnisEndetNachEntlohnung (entlohnteTage tag : Nat) (fortsetzungVereinbart : Bool) : Wertung :=
  if fortsetzungVereinbart then .nein else .ofBool (decide (entlohnteTage < tag))

/-- § 91a Abs 8: Die Dienstbefreiung nach § 24a gilt als Verhinderung im Sinne der Abs 2 bis 6. @key p91a/abs8 -/
def kurIstVerhinderung (dienstbefreiungP24a : Bool) : Bool := dienstbefreiungP24a

/-- Befund: Krank 43 bis 84 Tage gibt 50 %, ab dem 85. Tag nichts mehr, und das Dienstverhältnis endet mit der entlohnten Zeit. -/
theorem vbg_lalt_krankheit_halbes_entgelt_dann_ende :
    entgeltProzent true true .nein 42 0 0 false = some 100 ∧ entgeltProzent true true .nein 43 0 0 false = some 50 ∧
    entgeltProzent true true .nein 84 0 0 false = some 50 ∧ entgeltProzent true true .nein 85 0 0 false = some 0 ∧
    dienstverhaeltnisEndetNachEntlohnung 84 85 false = .ja ∧ dienstverhaeltnisEndetNachEntlohnung 84 85 true = .nein := by decide

example : entgeltProzent true true .nein 43 20 0 false = some 100 ∧ entgeltProzent true true .nein 62 20 0 false = some 100 ∧
    entgeltProzent true true .nein 63 20 0 false = some 50 ∧ entgeltProzent true true .nein 104 20 0 false = some 50 ∧
    entgeltProzent true true .nein 105 20 0 false = none ∧ entgeltProzent true true .nein 124 20 0 false = none ∧
    entgeltProzent true true .nein 114 20 10 false = some 50 ∧ entgeltProzent true true .nein 115 20 10 false = none ∧
    entgeltProzent true true .nein 134 20 10 false = none ∧
    entgeltProzent true true .nein 135 20 10 false = some 0 ∧ entgeltProzent true true .nein 100 0 20 false = some 50 ∧
    entgeltProzent true true .nein 105 0 20 false = some 0 ∧ entgeltProzent true true .nein 85 0 1 false = some 50 := by decide
example : entgeltProzent true true .ja 5 0 0 false = none ∧ entgeltProzent true true .offen 5 0 0 false = none ∧
    entgeltProzent false true .nein 5 0 0 false = none ∧ entgeltProzent true false .nein 5 0 0 false = none ∧
    entgeltProzent true true .nein 0 0 0 false = none ∧ entgeltProzent true true .nein 5 0 0 true = some 0 ∧
    ersetztParagraph24 true = .ja ∧ ersetztParagraph24 false = .nein ∧ dienstverhaeltnisEndetNachEntlohnung 84 84 false = .nein ∧
    kurIstVerhinderung true = true ∧ kurIstVerhinderung false = false := by decide
example : istFortsetzung true false ⟨2026, 3, 1⟩ ⟨2026, 9, 1⟩ = true ∧ istFortsetzung true false ⟨2026, 3, 1⟩ ⟨2026, 9, 2⟩ = false ∧
    istFortsetzung false true ⟨2026, 3, 1⟩ ⟨2026, 4, 1⟩ = true ∧ istFortsetzung false false ⟨2026, 3, 1⟩ ⟨2026, 4, 1⟩ = false := by decide

/-! ## Verwendungsbezeichnung (§ 91b) -/

/-- Leitende Verwendungen nach § 91b Abs 2. -/
inductive Leitung
  | schulcluster | schuleOderBundeskonvikt | abteilungsvorstand | fachvorstand | erziehungsleitung
  deriving DecidableEq, Repr

/-- § 91b Abs 2: Bezeichnung der leitenden Verwendungen (weibliche Form; männliche entsprechend). @key p91b/abs2/satz1 @key p91b/abs2/z1 @key p91b/abs2/z2 @key p91b/abs2/z3 @key p91b/abs2/z4 @key p91b/abs2/z5 -/
def leitungsbezeichnung : Leitung → String
  | .schulcluster => "Schulcluster-Leiterin"
  | .schuleOderBundeskonvikt => "Direktorin"
  | .abteilungsvorstand => "Abteilungsvorständin"
  | .fachvorstand => "Fachvorständin"
  | .erziehungsleitung => "Erziehungsleiterin"

/-- § 91b Abs 1: Ab diesem Besoldungsdienstalter (Monate) steht die Bezeichnung mit „Ober“ zu: l 2a ab 15 Jahren 6 Monaten, l 2b 1 ab 16 Jahren 6
    Monaten, l 3 ab 17 Jahren; für l ph und l 1 gibt es sie nicht. @key p91b/abs1/s1 -/
def oberAbMonaten : LGruppe → Option Nat
  | .l2a2 | .l2a1 => some 186
  | .l2b1 => some 198
  | .l3 => some 204
  | .lph | .l1 => none

/-- § 91b Abs 1: Verwendungsbezeichnung: l 1 „Professorin/Professor“; l 2 und l 3 die Bezeichnung je Verwendung, ab den Schwellen die mit „Ober“;
    l ph nennt der Paragraf nicht (`none`). Das Ergebnis ist `true` für die Ober-Form.
    @key p91b/abs1/satz1 @key p91b/abs1/z1 @key p91b/abs1/z2 -/
def oberForm (g : LGruppe) (bdaMonate : Nat) : Bool := match oberAbMonaten g with
  | none => false
  | some m => decide (m ≤ bdaMonate)

example : oberForm .l2a2 185 = false ∧ oberForm .l2a2 186 = true ∧ oberForm .l2a1 186 = true ∧ oberForm .l2b1 197 = false ∧
    oberForm .l2b1 198 = true ∧ oberForm .l3 203 = false ∧ oberForm .l3 204 = true ∧ oberForm .l1 400 = false ∧ oberForm .lph 400 = false ∧
    leitungsbezeichnung .schuleOderBundeskonvikt = "Direktorin" ∧ leitungsbezeichnung .schulcluster = "Schulcluster-Leiterin" ∧
    leitungsbezeichnung .abteilungsvorstand = "Abteilungsvorständin" ∧ leitungsbezeichnung .fachvorstand = "Fachvorständin" ∧
    leitungsbezeichnung .erziehungsleitung = "Erziehungsleiterin" := by decide

/-! ## Ferien, Urlaub, Pflegefreistellung (§ 91c) -/

/-- § 91c Abs 1: Statt der §§ 27 bis 28c gilt § 219 Abs 1 bis 5 BDG. @key p91c/abs1 -/
def urlaubNachBdg219 (vertragslehrer : Bool) : Wertung := if vertragslehrer then .ja else .nein

/-- § 91c Abs 2 Z 2 bis 4 (mit Z 1): Höchstmaß je Topf (§ 29f Abs 1 bzw. Abs 4) je Schuljahr: Unterrichtsstunden plus halbe
    Verwaltungsstunden (Z 4) höchstens 20 Wochenstunden, im Verhältnis `zaehler/nenner` zur Vollbeschäftigung vermindert oder erhöht (Z 3).
    Dieselbe Rechnung wie bei beamteten Lehrpersonen. @key p91c/abs2/satz1 @key p91c/abs2/z1 @key p91c/abs2/z2/satz1 @key p91c/abs2/z2/lita @key p91c/abs2/z2/litb @key p91c/abs2/z2/s1 @key p91c/abs2/z3/satz1 @key p91c/abs2/z3/satz2 @key p91c/abs2/z4 -/
def pflegeHoechstmassEingehalten (unterricht verwaltung zaehler nenner : Nat) : Bool :=
  AustrianLawLean.BDG.LehrerDienst.pflegeHoechstmassEingehalten unterricht verwaltung zaehler nenner

example : pflegeHoechstmassEingehalten 15 0 1 2 = false := by decide

/-- § 91c Abs 2 Z 5 und 6: Bei § 29f Abs 6 gilt das Schuljahr statt des Kalenderjahres; die Abs 7 und 8 sind nicht anzuwenden.
    @key p91c/abs2/z5 @key p91c/abs2/z6 -/
def pflegeAbsatzAnwendbar (absatz : Nat) : Bool := !(absatz = 7 || absatz = 8)

/-- § 91c Abs 3 Satz 1: An die Stelle des gesetzlichen Pensionsalters in § 13e GehG tritt das Regelpensionsalter nach § 253 ASVG.
    @key p91c/abs3/satz1 -/
def pensionsalterFuerErsatzleistung (regelpensionsalter253 : Nat) : Nat := regelpensionsalter253

/-- § 91c Abs 3 Satz 2: Bei Auszahlung als Jahreszehntel (§ 90s Abs 4) zählt nach Beendigung die Hauptferienzeit im Verhältnis der Dauer des
    Dienstverhältnisses zur Dauer des Unterrichtsjahres (Tage; abgerundet). Sonst trifft der Satz keine Aussage (`none`).
    @key p91c/abs3/satz2 -/
def hauptferienBeruecksichtigt (jahreszehntelAusgezahlt : Bool) (hauptferienTage dienstTage unterrichtsTage : Nat) : Option Nat :=
  if jahreszehntelAusgezahlt then some (hauptferienTage * dienstTage / unterrichtsTage) else none

example : urlaubNachBdg219 true = .ja ∧ urlaubNachBdg219 false = .nein ∧ pflegeHoechstmassEingehalten 20 0 1 1 = true ∧
    pflegeHoechstmassEingehalten 15 11 1 1 = false ∧ pflegeHoechstmassEingehalten 10 0 1 2 = true ∧ pflegeAbsatzAnwendbar 6 = true ∧
    pflegeAbsatzAnwendbar 7 = false ∧ pflegeAbsatzAnwendbar 8 = false ∧ pensionsalterFuerErsatzleistung 65 = 65 ∧
    hauptferienBeruecksichtigt true 63 100 200 = some 31 ∧ hauptferienBeruecksichtigt false 63 100 200 = none := by decide

/-! ## Sabbatical (§ 91d) -/

/-- § 91d Z 1: §§ 20a und 20b gelten für I-L-Lehrer; Rahmenzeit und Freistellung sollen grundsätzlich volle Schuljahre (1. September bis
    31. August) umfassen. `nicht ganze Jahre` lässt sich wegen „grundsätzlich“ nicht ausschließen. @key p91d/t1/satz1 @key p91d/z1/satz1 @key p91d/z1/satz2 -/
def schuljahreOrdnungsgemaess (volleSchuljahre : Bool) : Wertung := if volleSchuljahre then .ja else .offen

/-- § 91d Z 1a: Endet das Dienstverhältnis im letzten Schuljahr der Rahmenzeit und sind die Voraussetzungen einer Pension wegen Erreichens des
    gesetzlichen Pensionsalters erfüllt, tritt an die Stelle des vollen Schuljahres der Zeitraum vom 1. September bis zum Ende; die Rahmenzeit
    samt Freistellung kann bis 31. Dezember dieses Jahres erstreckt werden. `none`: die Z 1a greift nicht. Ergebnis: Ende ohne und mit
    Erstreckung. @key p91d/z1a/satz1 @key p91d/z1a/satz2 -/
def endeLetztesSchuljahr (imLetztenSchuljahr pensionsvoraussetzungen : Bool) (dienstEnde : Datum) : Option (Datum × Datum) :=
  if imLetztenSchuljahr && pensionsvoraussetzungen then some (dienstEnde, ⟨dienstEnde.jahr, 12, 31⟩) else none

/-- § 91d Z 2 und 3: Auf die Dienstzulagen, Ergänzungszulagen und die Erzieherzulage ist die Aliquotierung des § 20b Abs 1 nicht anzuwenden;
    während der Freistellung gebühren sie nicht. Ergebnis: Anspruch in Cent. @key p91d/z2 @key p91d/z3 -/
def zulageImSabbatical (inFreistellung : Bool) (zulage : Nat) : Nat := if inFreistellung then 0 else zulage

example : schuljahreOrdnungsgemaess true = .ja ∧ schuljahreOrdnungsgemaess false = .offen ∧
    endeLetztesSchuljahr true true ⟨2027, 11, 30⟩ = some (⟨2027, 11, 30⟩, ⟨2027, 12, 31⟩) ∧ endeLetztesSchuljahr false true ⟨2027, 11, 30⟩ = none ∧
    endeLetztesSchuljahr true false ⟨2027, 11, 30⟩ = none ∧ zulageImSabbatical true 50000 = 0 ∧ zulageImSabbatical false 50000 = 50000 := by decide

/-! ## Gemeindemandat (§ 91e) -/

/-- § 91e Abs 2: § 29g gilt nicht für Vertragslehrer in Leitungsfunktionen (§ 8 Abs 1 BDG) und Klassenlehrer. @key p91e/abs2 -/
def mandatsRegelAnwendbar (leitung klassenlehrer : Bool) : Bool :=
  AustrianLawLean.BDG.LehrerDienst.mandatsRegelAnwendbar leitung false klassenlehrer

/-- § 91e Abs 1 Z 1: Höchste Zahl entfallender Unterrichtsstunden je Schuljahr durch freie Zeit (36, bei Bürgermeistern 72); überschreitet der
    Entfall das, ist er nicht zulässig. @key p91e/abs1/satz1 @key p91e/abs1/z1 -/
def freieZeitZulaessig (buergermeister : Bool) (stundenImSchuljahr : Nat) : Bool :=
  decide (stundenImSchuljahr ≤ AustrianLawLean.BDG.LehrerDienst.mandatFreieStundenJeSchuljahr buergermeister)

/-- § 91e Abs 1 Z 2: Soll-Grenze im Monatsdurchschnitt eines Semesters (4, Bürgermeister 8). @key p91e/abs1/z2 -/
def freieZeitSoll (buergermeister : Bool) : Nat := AustrianLawLean.BDG.LehrerDienst.mandatFreieStundenMonatsdurchschnitt buergermeister

/-- § 91e Abs 1 Z 3: Dienstfreistellung höchstens 90 Unterrichtsstunden je Semester; in einer Kalenderwoche höchstens die Hälfte des
    festgelegten Monatsdurchschnitts (der im Semestermittel 20 Stunden nicht überschreiten soll). @key p91e/abs1/z3/satz1 @key p91e/abs1/z3/satz2 @key p91e/abs1/z3/satz3 -/
def freistellungZulaessig (imSemester inDerWoche monatsdurchschnitt : Nat) : Bool :=
  AustrianLawLean.BDG.LehrerDienst.mandatFreistellungEingehalten imSemester inDerWoche monatsdurchschnitt

/-- § 91e Abs 1 Z 4: Keine über Z 1 bis 3 hinausgehende Lehrpflichtermäßigung für die Tätigkeit als Gemeindemandatar. @key p91e/abs1/z4 -/
def weitereErmaessigung : Wertung := .nein

/-- § 91e Abs 1 Z 5: Die Festlegung nach § 29g Abs 5 ist nicht erforderlich, wenn die Freistellung schon im Stundenplan berücksichtigt ist.
    @key p91e/abs1/z5 -/
def festlegungNoetig (imStundenplanBeruecksichtigt : Bool) : Wertung := if imStundenplanBeruecksichtigt then .nein else .offen

example : mandatsRegelAnwendbar false false = true ∧ mandatsRegelAnwendbar true false = false ∧ mandatsRegelAnwendbar false true = false ∧
    freieZeitZulaessig false 36 = true ∧ freieZeitZulaessig false 37 = false ∧ freieZeitZulaessig true 72 = true ∧
    freieZeitZulaessig true 73 = false ∧ freieZeitSoll false = 4 ∧ freieZeitSoll true = 8 ∧ freistellungZulaessig 90 10 20 = true ∧
    freistellungZulaessig 91 10 20 = false ∧ freistellungZulaessig 90 11 20 = false ∧ weitereErmaessigung = .nein ∧
    festlegungNoetig true = .nein ∧ festlegungNoetig false = .offen := by decide

/-! ## Kündigung (§§ 91f, 91g, 91i, 91j) -/

/-- § 91i Abs 1: Ausnahme von § 90c Abs 2 und 3 und § 91f: schon vor dem 1. Jänner 1996 in I L und seither ununterbrochen im Dienst einer
    Gebietskörperschaft. @key p91i/abs1/satz1 @key p91i/abs1/z1 @key p91i/abs1/z2 -/
def ausnahme91i (ilVor1996 seitherUnunterbrochen : Bool) : Bool := ilVor1996 && seitherUnunterbrochen

/-- § 91i Abs 2: Zeiten der Gesamtverwendungsdauer (§§ 90c Abs 3, 90k, 91f) können auch vor dem 1. Jänner 1996 liegen. @key p91i/abs2 -/
def zeitVor1996Zaehlt : Wertung := .ja

/-- § 91f: Zusätzlicher Kündigungsgrund des § 32 Abs 4 für I-L-Lehrer mit weniger als sieben Jahren Gesamtverwendung: nicht mehr im Bereich der
    Bildungsdirektion im Ausmaß der gesicherten Stunden beschäftigbar. Die Kündigungsbeschränkung des § 32 Abs 4 gilt auch dabei.
    `einschraenkungEingehalten`: diese Beschränkung ist eingehalten. Nicht für die Ausnahme des § 91i. Fehlt die Beschäftigbarkeit, besteht der
    Grund; ist die Person beschäftigbar oder sind sieben Jahre erreicht, ist nach diesem Satz nichts gesagt (offen). @key p91f/t1/satz1 @key p91f/t1/satz2 -/
def kuendigungsgrund91f (gesamtMonate : Nat) (nichtMehrBeschaeftigbar einschraenkungEingehalten ausnahme : Bool) : Wertung :=
  if ausnahme || decide (84 ≤ gesamtMonate) || !nichtMehrBeschaeftigbar then .offen
  else if einschraenkungEingehalten then .ja else .nein

/-- § 91g Abs 1: Die Kündigungsbeschränkung des § 32 Abs 4 gilt für teilbeschäftigte Vertragslehrer des Schemas II L nicht. Für Teilbeschäftigte in
    I L offen: der Wortlaut nennt sie nicht gesondert, die Überschrift nur II L (siehe Spannungen). @key p91g/abs1 -/
def beschraenkung32Abs4Gilt (schemaIIL teilbeschaeftigt : Bool) : Wertung := if schemaIIL && teilbeschaeftigt then .nein else .offen

/-- § 91g Abs 2: Im Schema II L beträgt die Kündigungsfrist für beide Teile einen Monat, endend mit dem Ablauf eines Kalendermonats.
    @key p91g/abs2/satz1 -/
def kuendigungsendeIIL (zugang : Datum) : Datum := VBG.Beendigung.kuendigungsende zugang (.monate 1)

/-- § 91g Abs 2 Satz 2: § 33a gilt für II L nicht. @key p91g/abs2/satz2 -/
def paragraph33aAnwendbar (schemaIIL : Bool) : Wertung := if schemaIIL then .nein else .offen

/-- Befund: Eine am 15. März zugegangene Kündigung endet mit 30. April, eine am 31. März zugegangene ebenso. -/
theorem vbg_lalt_kuendigungsfrist_monatsende : kuendigungsendeIIL ⟨2027, 3, 15⟩ = ⟨2027, 4, 30⟩ ∧ kuendigungsendeIIL ⟨2027, 3, 31⟩ = ⟨2027, 4, 30⟩ ∧
    kuendigungsendeIIL ⟨2027, 1, 31⟩ = ⟨2027, 2, 28⟩ := by decide

/-- § 91j: Die befristete Fortsetzung für eine Tätigkeit im Ausland nach einem Abkommen (zweisprachige Schule, Betreuung von Deutschlehrern
    oder Bildungsprojekten) gilt nicht als Verlängerung nach § 4 Abs 4. @key p91j/t1/satz1 @key p91j/z1 @key p91j/z2 @key p91j/s1 -/
def zaehltAlsVerlaengerung (auslandsAbkommen zweisprachigeSchule deutschlehrerOderBildungsprojekt : Bool) : Wertung :=
  if auslandsAbkommen && (zweisprachigeSchule || deutschlehrerOderBildungsprojekt) then .nein else .offen

example : ausnahme91i true true = true ∧ ausnahme91i true false = false ∧ ausnahme91i false true = false ∧ zeitVor1996Zaehlt = .ja ∧
    kuendigungsgrund91f 83 true true false = .ja ∧ kuendigungsgrund91f 84 true true false = .offen ∧ kuendigungsgrund91f 12 true false false = .nein ∧
    kuendigungsgrund91f 12 false true false = .offen ∧ kuendigungsgrund91f 12 true true true = .offen ∧ beschraenkung32Abs4Gilt true true = .nein ∧
    beschraenkung32Abs4Gilt true false = .offen ∧ beschraenkung32Abs4Gilt false true = .offen ∧ paragraph33aAnwendbar true = .nein ∧ paragraph33aAnwendbar false = .offen ∧
    zaehltAlsVerlaengerung true true false = .nein ∧ zaehltAlsVerlaengerung true false true = .nein ∧
    zaehltAlsVerlaengerung true false false = .offen ∧ zaehltAlsVerlaengerung false true true = .offen := by decide

/-! ## Akademien für Sozialarbeit (§ 91k) -/

/-- § 91k Abs 1: § 248b Abs 1 bis 3 BDG gilt für Vertragslehrer der Gruppen l 2, l 1 und l pa an Akademien für Sozialarbeit.
    @key p91k/abs1/satz1 -/
def paragraph248bAnwendbar (akademieSozialarbeit gruppeL2OderL1OderLpa : Bool) : Wertung :=
  if akademieSozialarbeit && gruppeL2OderL1OderLpa then .ja else .offen

/-- § 91k Abs 1 Satz 2: Für Lehrer der Gruppe l pa gelten die Entgeltansätze der l ph. @key p91k/abs1/satz2 -/
def entgeltLpa (stufe : Nat) : Option Nat := VBG.LehramtAltEntgelt.entgelt .lph stufe

/-- § 91k Abs 2: Der Rechtsträger des Fachhochschul-Studienganges erstattet dem Bund den Aktivitätsaufwand samt Nebenkosten für das Ausmaß der
    Verwendung (Cent). @key p91k/abs2 -/
def erstattung (aktivitaetsaufwandUndNebenkosten anteilHundertstel : Nat) : Nat := aktivitaetsaufwandUndNebenkosten * anteilHundertstel / 10000

example : paragraph248bAnwendbar true true = .ja ∧ paragraph248bAnwendbar true false = .offen ∧ paragraph248bAnwendbar false true = .offen ∧
    entgeltLpa 1 = some 368810 ∧ entgeltLpa 19 = none ∧ erstattung 400000 5000 = 200000 ∧ erstattung 400000 2500 = 100000 := by decide

/-! ## Abfertigung (§ 91l) -/

/-- § 91l Abs 1: § 84 Abs 2 Z 1 (keine Abfertigung bei Zeitablauf) gilt nicht, wenn das Dienstverhältnis auf Unterrichtsperioden eingegangen und
    ohne Unterbrechung (Schulferien sind keine) erneuert oder verlängert wurde. Ergebnis: ob das Ende die Abfertigung ausschließt.
    @key p91l/abs1/satz1 @key p91l/abs1/satz2 -/
def abfertigungAusgeschlossen (e : VBG.Abfertigung.Ende) (unterrichtsperioden ohneUnterbrechungErneuert : Bool) : Bool :=
  match e with
  | .zeitablaufBefristet v => if unterrichtsperioden && ohneUnterbrechungErneuert then false else VBG.Abfertigung.ausgeschlossen (.zeitablaufBefristet v)
  | e => VBG.Abfertigung.ausgeschlossen e

/-- § 91l Abs 2: Die Zeiten der Kette zählen wie ein durchgehendes Dienstverhältnis: Monate werden zusammengezählt, die Abfertigung gebührt erst
    am Ende der ganzen Periode. @key p91l/abs2 -/
def zusammengerechneteMonate (monateJeVertrag : List Nat) : Nat := monateJeVertrag.sum

/-- § 91l Abs 3: Im Schema II L ist statt des letzten Monatsentgelts jenes zugrunde zu legen, das sich aus dem Durchschnitt der Wochenstunden der
    letzten 24 Kalendermonate und den Ansätzen des letzten Monats ergibt. `summeStunden24`: Summe der Wochenstunden der 24 Monate (Hundertstel),
    `ansatzJeStunde`: Monatsentgelt je Wochenstunde. @key p91l/abs3 -/
def bemessungsentgeltIIL (summeStunden24 ansatzJeStunde : Nat) : Nat := summeStunden24 * ansatzJeStunde / 2400

/-- § 91l Abs 4: Wer aus II L nach § 90m in I L eingereiht wird, hat keinen Anspruch auf Abfertigung. Sonst nach diesem Absatz nichts (offen).
    @key p91l/abs4 -/
def abfertigungBeiEinreihung (nach90mInIL : Bool) : Wertung := if nach90mInIL then .nein else .offen

/-- § 91l Abs 5: Wer aus II L ausgeschieden ist und innerhalb von sechs Monaten in ein öffentlich-rechtliches Dienstverhältnis zu einer
    inländischen Gebietskörperschaft aufgenommen wird, muss die Abfertigung zurückzahlen. @key p91l/abs5 -/
def rueckzahlung91l (ende aufnahme : Datum) (oeffentlichrechtlich inlaendisch : Bool) : Wertung :=
  if oeffentlichrechtlich && inlaendisch && Datum.le ende aufnahme && Datum.le aufnahme (Datum.plusMonate ende 6) then .ja else .offen

example : abfertigungAusgeschlossen (.zeitablaufBefristet false) true true = false ∧
    abfertigungAusgeschlossen (.zeitablaufBefristet false) true false = true ∧
    abfertigungAusgeschlossen (.zeitablaufBefristet false) false true = true ∧
    abfertigungAusgeschlossen (.zeitablaufBefristet true) false false = false ∧
    abfertigungAusgeschlossen .kuendigungBedienstete true true = true ∧ zusammengerechneteMonate [10, 12, 11] = 33 ∧
    bemessungsentgeltIIL 48000 15000 = 300000 ∧ bemessungsentgeltIIL 24000 15000 = 150000 ∧ abfertigungBeiEinreihung true = .nein ∧
    abfertigungBeiEinreihung false = .offen := by decide
example : rueckzahlung91l ⟨2027, 1, 31⟩ ⟨2027, 7, 31⟩ true true = .ja ∧ rueckzahlung91l ⟨2027, 1, 31⟩ ⟨2027, 8, 1⟩ true true = .offen ∧
    rueckzahlung91l ⟨2027, 1, 31⟩ ⟨2027, 1, 30⟩ true true = .offen ∧ rueckzahlung91l ⟨2027, 1, 31⟩ ⟨2027, 3, 1⟩ false true = .offen ∧
    rueckzahlung91l ⟨2027, 1, 31⟩ ⟨2027, 3, 1⟩ true false = .offen := by decide

example : rueckzahlung91l ⟨2027, 1, 31⟩ ⟨2027, 1, 31⟩ true true = .ja := by decide

/-! ## Vertragshochschullehrpersonen (§ 92d) -/

/-- § 92d Abs 1: Gilt der Vergütungssatz des § 48p Abs 2 Z 1 (Satz der ph 1)? Für ph-2-Vertragshochschullehrpersonen und im Sinne des § 48b Abs 1
    dienstzugeteilte l-1-Lehrpersonen, die nach dem 30. September 2007 mindestens ein Semester in einer Verwendung standen, die eine
    Dienstzulage nach § 90e Abs 2 mit § 59 Abs 3 GehG (Fassung bis 30. September 2013) begründet hat. Sonst offen.
    @key p92d/abs1 -/
def satz48pZ1 (ph2 dienstzugeteiltL1 semesterMitZulageNach2007 : Bool) : Option Nat :=
  if (ph2 || dienstzugeteiltL1) && semesterMitZulageNach2007 then some (VBG.HochschulEntgelt.satzCent .ph1) else none

/-- § 92d Abs 2: Bei Vertragshochschullehrpersonen, deren Entgelt am 1. Oktober 2012 nach der Stufe 15 oder höher zu bemessen war, erhöht sich der
    Vergütungssatz (`satz`, Cent) ab der 481. Lehrveranstaltungsstunde um 25 % (ab- und aufgerundet). @key p92d/abs2 -/
def erhoehterSatz (stufeAm1Oktober2012 stunde satz : Nat) : Nat × Nat :=
  if decide (15 ≤ stufeAm1Oktober2012) && decide (481 ≤ stunde) then (satz * 125 / 100, (satz * 125 + 99) / 100) else (satz, satz)

example : satz48pZ1 true false true = some 12130 ∧ satz48pZ1 false true true = some 12130 ∧ satz48pZ1 true false false = none ∧
    satz48pZ1 false false true = none ∧ erhoehterSatz 15 481 6050 = (7562, 7563) ∧ erhoehterSatz 15 480 6050 = (6050, 6050) ∧
    erhoehterSatz 14 500 6050 = (6050, 6050) ∧ erhoehterSatz 18 900 12000 = (15000, 15000) := by decide

end AustrianLawLean.VBG.LehramtAltDienst
