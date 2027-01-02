import AustrianLawLean.VBG.Beendigung
import AustrianLawLean.BDG.Freistellung
import AustrianLawLean.BDG.Mandat
import AustrianLawLean.BDG.Nebenpflichten

/-!
# Vertragsbedienstete des Bundes: Sachleistungen, Entgelt bei Dienstverhinderung, Mutterschutz, Kur, Vorschuss und Hilfeleistungen (§§ 23 bis 25a VBG)

Fassung: RIS, geltende Fassung am 1. Jänner 2027, CC BY 4.0. Vertragsbedienstetengesetz 1948 (VBG, Gesetzesnummer `10008115`):
§ 23 (`NOR12116653`), § 24 (`NOR40145409`), § 24a (`NOR40274520`), § 24b (`NOR40265660`), § 25 (`NOR40265661`), § 25a (`NOR40206089`).
Personenkreis: Vertragsbedienstete des Bundes (nicht Beamte, nicht Landes- und Gemeindebedienstete).

Zitate:
* **§ 24 Abs 4 VBG:** „Die in den Abs. 1 bis 3 vorgesehenen Ansprüche enden, wenn nicht nach Abs. 6 etwas anderes bestimmt wird, jedenfalls mit dem Ende des Dienstverhältnisses.“
* **§ 24 Abs 9 Satz 1 VBG:** „Haben Dienstverhinderungen wegen Unfall oder Krankheit oder aus den Gründen des Abs. 7 ein Jahr gedauert, so endet das Dienstverhältnis mit Ablauf dieser Frist, es sei denn, daß vorher seine Fortsetzung vereinbart wurde.“
* **§ 24b Abs 1 VBG:** „Für Vertragsbedienstete, deren Dienstverhältnis zum Bund nach dem 31. Dezember 2010 begründet wird, gelten anstelle des § 24 Abs. 8 die folgenden Abs. 2 und 3.“
* **§ 25 Abs 1 Satz 1 VBG:** „Dem Vertragsbediensteten kann auf Ansuchen ein Vorschuss bis zur Höhe von höchstens 12 000 € gewährt werden, wenn er“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Zu § 24 Abs 9 und § 32 siehe `VBG.Beendigung`. Abgefragt am 2. Jänner 2027 (Gericht Justiz, nur Rechtssätze): `ris.py judikatur "VBG §24b"` und `"VBG §25"`
je 0 Treffer. §§ 23, 24a und 25a nicht abgefragt. VwGH und VfGH nicht abgefragt.

## Annahmen

Zeiten in ganzen Monaten und Kalendertagen, Geld in Cent. Das Nettovergleichsbetrag-Ergebnis wird nur ausgegeben, wenn die Erhöhung um 17 % auf ganze
Cent aufgeht (das Gesetz sagt nichts zur Rundung). Der Betrag nach § 13d GehG, der Referenzbetrag nach § 3 Abs 4 GehG und die Sozialversicherungs-,
Wohnbauförderungs- und Lohnsteuerbeträge sind Eingaben.

**Lesarten:**
1. § 24 Abs 1 verlangt, dass die Verhinderung nicht vorsätzlich oder grob fahrlässig herbeigeführt ist; sonst gibt es nach den Abs 1 und 3 nichts.
2. § 24 Abs 10: Eine Vordienstzeit bei einer Gebietskörperschaft zählt, wenn bis zur nächsten Aufnahme höchstens 42 Tage liegen und sie durch
   Dienstgeberkündigung oder Zeitablauf endete. Folgt auf eine nicht zählende Zeit eine frühere, die für sich genommen passt, ist das Ergebnis offen.
3. § 24 Abs 9: Ohne nachweisliche Verständigung ist das Ende offen (Satz 1 lässt es mit Ablauf der Frist eintreten, Satz 4 knüpft an eine späte Verständigung an).

## Nicht modelliert

* Die §§ 24 bis 24c GehG mit ihren Übergangsbestimmungen (§ 23), die §§ 23a bis 23f GehG (§ 25a) und die Bemessung nach § 13d Abs 1 bis 4 GehG (§ 24b Abs 2a):
  das Gehaltsgesetz ist nicht formalisiert und wird als eigenes Gesetz bearbeitet.
* Die Übergangsregel des § 24b Abs 2 und 2a für Beschäftigungsverbote vor dem 1. Jänner 2025 (§ 100): für diese Tage gibt `ergaenzungNeu` keine Antwort.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 23 bis 25a VBG (Sachleistungen, Entgeltfortzahlung, Ende nach einem Jahr, Mutterschutz, Kur, Vorschuss) | `vbg_vorschuss_hoechstens_zwoelftausend`, `vbg_ende_nie_vor_fristablauf`

namespace AustrianLawLean.VBG.Dienstverhinderung

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Datum
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.BDG.UrlaubVerbrauch (Gewaehrung)
open AustrianLawLean.VBG.Beendigung (Anspruch)

/-! ## Sachleistungen (§ 23) -/

/-- § 23 VBG: Das Enden des Dienstverhältnisses steht dem Ausscheiden des Beamten aus dem Dienststand (§ 80 Abs 5 Z 1 BDG) gleich, wenn aus diesem
    Anlass eine Pensionsleistung nach dem ASVG gebührt; sonst sagt der Paragraf dazu nichts.
    @key p23/t1 -/
def ausscheidenGleichgehalten (dienstverhaeltnisEndet pensionAusDiesemAnlass : Bool) : Wertung :=
  if dienstverhaeltnisEndet && pensionAusDiesemAnlass then .ja else .offen

example : ausscheidenGleichgehalten true true = .ja ∧ ausscheidenGleichgehalten true false = .offen ∧
    ausscheidenGleichgehalten false true = .offen := by decide

/-- § 23 VBG mit § 80 BDG: Entzug der Dienst- oder Naturalwohnung eines Vertragsbediensteten. Endet das Dienstverhältnis und gebührt aus diesem Anlass eine
    ASVG-Pension, ist das kein zwingender Entzug, sondern wie ein Ausscheiden aus dem Dienststand zu behandeln. -/
def dienstwohnungEntzug (endet pension todesfall versetzung kuendigungsgrund bessereVerwendung ueberlassung nichtMehrErforderlich : Bool) : Gewaehrung :=
  BDG.Mandat.entzug (endet && !todesfall && !pension) (versetzung || (endet && pension)) kuendigungsgrund bessereVerwendung ueberlassung
    nichtMehrErforderlich

example : dienstwohnungEntzug true false false false false false false false = .anspruch ∧
    dienstwohnungEntzug true true false false false false false false = .moeglich ∧
    dienstwohnungEntzug true false true false false false false false = .ausgeschlossen ∧
    dienstwohnungEntzug false false false false false false false false = .ausgeschlossen ∧
    dienstwohnungEntzug false true false false false false false false = .ausgeschlossen ∧
    dienstwohnungEntzug false false false true false false false false = .moeglich ∧
    dienstwohnungEntzug false false false false true false false false = .moeglich ∧
    dienstwohnungEntzug false false false false false true false false = .moeglich ∧
    dienstwohnungEntzug false false false false false false true false = .moeglich ∧
    dienstwohnungEntzug false false false false false false false true = .moeglich := by decide

/-! ## Entgelt bei Krankheit und Unfall (§ 24 Abs 1 bis 5) -/

/-- Die Umstände eines Krankheitstags. -/
structure Krankenfall where
  /-- Nach Antritt des Dienstes. -/
  nachDienstantritt : Bool
  /-- Verhindert durch Unfall oder Krankheit (auch eine Dienstfreistellung nach § 24a Abs 4). -/
  unfallOderKrankheit : Bool
  /-- Vorsätzlich oder grob fahrlässig herbeigeführt. -/
  vorsatzOderGrob : Wertung
  /-- Beschäftigungsverbot nach dem MSchG: gilt nicht als Dienstverhinderung (Abs 8 Satz 2, § 24b Abs 3). -/
  beschaeftigungsverbot : Bool
  /-- Das Dienstverhältnis ist an diesem Tag noch aufrecht (Abs 4). -/
  dienstverhaeltnisAufrecht : Bool
  /-- Dauer des Dienstverhältnisses in ganzen Monaten samt Zurechnungen nach Abs 10. -/
  dauerMonate : Nat
  /-- Bereits verbrauchte Sechsteltage der Höchstdauer (`verbrauchSechstel`). -/
  verbrauchSechstel : Nat

/-- § 24 Abs 1 und 3 bis 4 sowie Abs 8 Satz 2 VBG: der Entgeltanspruch an einem Krankheitstag. `none`: keine Antwort nach § 24 (vor Dienstantritt, keine
    Krankheit oder kein Unfall, Beschäftigungsverbot, Verschulden noch offen). Die Verlängerung bei Dienstunfall (Abs 6) ist `dienstunfallLeistung`.
    @key p24/abs1 @key p24/abs3 @key p24/abs4 @key p24/abs8/satz2 -/
def entgelt (f : Krankenfall) : Option Anspruch :=
  if !f.nachDienstantritt || !f.unfallOderKrankheit || f.beschaeftigungsverbot then none
  else if !f.dienstverhaeltnisAufrecht then some .keiner
  else match f.vorsatzOderGrob with
    | .ja => some .keiner
    | .offen => none
    | .nein => some (Beendigung.anspruchAm f.dauerMonate f.verbrauchSechstel)

def musterKrankenfall : Krankenfall :=
  { nachDienstantritt := true, unfallOderKrankheit := true, vorsatzOderGrob := .nein, beschaeftigungsverbot := false,
    dienstverhaeltnisAufrecht := true, dauerMonate := 10, verbrauchSechstel := 6 * 41 }

example : entgelt musterKrankenfall = some .voll ∧ entgelt { musterKrankenfall with verbrauchSechstel := 6 * 42 } = some .halb ∧
    entgelt { musterKrankenfall with verbrauchSechstel := 6 * 84 } = some .keiner ∧
    entgelt { musterKrankenfall with dauerMonate := 60, verbrauchSechstel := 6 * 90 } = some .voll ∧
    entgelt { musterKrankenfall with dauerMonate := 59, verbrauchSechstel := 6 * 42 } = some .halb ∧
    entgelt { musterKrankenfall with dauerMonate := 120, verbrauchSechstel := 6 * 181 } = some .voll ∧
    entgelt { musterKrankenfall with nachDienstantritt := false } = none ∧
    entgelt { musterKrankenfall with unfallOderKrankheit := false } = none ∧
    entgelt { musterKrankenfall with beschaeftigungsverbot := true } = none ∧
    entgelt { musterKrankenfall with dienstverhaeltnisAufrecht := false } = some .keiner ∧
    entgelt { musterKrankenfall with vorsatzOderGrob := .ja } = some .keiner ∧
    entgelt { musterKrankenfall with vorsatzOderGrob := .offen } = none := by decide

/-- § 24 Abs 2 VBG: Verbrauch in Sechsteltagen. Die Streckung gilt nur, wenn für die Gesundheitsschädigung eine Rente nach dem Kriegsopferversorgungsgesetz
    1957 oder dem Opferfürsorgegesetz bezogen wird (`renteKovgOderOfg`).
    @key p24/abs2 -/
def verbrauchSechstel (renteKovgOderOfg : Bool) (mde tage : Nat) : Nat :=
  if renteKovgOderOfg then Beendigung.rentenVerbrauchSechstel tage mde else 6 * tage

example : verbrauchSechstel true 70 10 = 30 ∧ verbrauchSechstel true 50 10 = 40 ∧ verbrauchSechstel true 49 10 = 60 ∧
    verbrauchSechstel false 100 10 = 60 := by decide

/-- § 24 Abs 5 VBG: Gilt die neue Verhinderung als Fortsetzung der früheren (dann läuft der Verbrauch weiter)?
    @key p24/abs5 -/
def verbrauchLaeuftWeiter (krankheitOderDesselbenUnfalls : Bool) (wiederantritt neuerBeginn : Datum) (bisherSechstel : Nat) : Nat :=
  if Beendigung.istFortsetzung krankheitOderDesselbenUnfalls wiederantritt neuerBeginn then bisherSechstel else 0

example : verbrauchLaeuftWeiter true ⟨2027, 3, 1⟩ ⟨2027, 9, 1⟩ 120 = 120 ∧ verbrauchLaeuftWeiter true ⟨2027, 3, 1⟩ ⟨2027, 9, 2⟩ 120 = 0 ∧
    verbrauchLaeuftWeiter false ⟨2027, 3, 1⟩ ⟨2027, 4, 1⟩ 120 = 0 := by decide

/-- § 24 Abs 6 VBG: Bei einem nicht selbst vorsätzlich oder grob fahrlässig herbeigeführten Dienstunfall kann der Dienstgeber die Leistungen der Abs 1 und 3
    länger, auch über das Ende des Dienstverhältnisses hinaus, gewähren (Ermessen).
    @key p24/abs6 -/
def dienstunfallLeistung (dienstunfall : Bool) (vorsatzOderGrob : Wertung) : Gewaehrung :=
  if !dienstunfall then .ausgeschlossen
  else match vorsatzOderGrob with
    | .nein => .moeglich
    | .ja => .ausgeschlossen
    | .offen => .offen

example : dienstunfallLeistung true .nein = .moeglich ∧ dienstunfallLeistung true .ja = .ausgeschlossen ∧
    dienstunfallLeistung true .offen = .offen ∧ dienstunfallLeistung false .nein = .ausgeschlossen := by decide

/-! ## Andere wichtige Gründe und Vordienstzeiten (§ 24 Abs 7, 10) -/

/-- § 24 Abs 7 VBG: Entgelt am `n`-ten Tag (ab 0) einer Verhinderung durch andere wichtige, die Person betreffende Gründe. Vor Dienstantritt und bei nicht
    festgestelltem Grund oder Verschulden keine Antwort; bei Verschulden nichts nach diesem Absatz.
    @key p24/abs7 -/
def entgeltAndererGrund (nachDienstantritt : Bool) (wichtigerGrund verschulden : Wertung) (tageBisher : Nat) : Option Anspruch :=
  if !nachDienstantritt then none
  else match wichtigerGrund, verschulden with
    | .ja, .nein => some (Beendigung.anspruchAndererGrund tageBisher)
    | .nein, _ => some .keiner
    | _, .ja => some .keiner
    | _, _ => none

example : entgeltAndererGrund true .ja .nein 14 = some .voll ∧ entgeltAndererGrund true .ja .nein 15 = some .halb ∧
    entgeltAndererGrund true .ja .nein 30 = some .keiner ∧ entgeltAndererGrund false .ja .nein 0 = none ∧
    entgeltAndererGrund true .nein .nein 0 = some .keiner ∧ entgeltAndererGrund true .ja .ja 0 = some .keiner ∧
    entgeltAndererGrund true .offen .nein 0 = none ∧ entgeltAndererGrund true .ja .offen 0 = none := by decide

/-- Eine frühere Dienstzeit bei einer Gebietskörperschaft: Dauer, Tage bis zur nächsten Aufnahme und ob sie durch Kündigung des Dienstgebers oder
    Zeitablauf endete. -/
structure Vorzeit where
  monate : Nat
  luecke : Nat
  dienstgeberOderZeitablauf : Bool

def zaehlt (v : Vorzeit) : Bool := decide (v.luecke ≤ 42) && v.dienstgeberOderZeitablauf

/-- § 24 Abs 10 VBG (**Lesart 2**): zuzurechnende Monate; `vorzeiten` von der jüngsten zur ältesten.
    @key p24/abs10 -/
def zurechnung (vorzeiten : List Vorzeit) : Option Nat :=
  if (vorzeiten.dropWhile zaehlt).any zaehlt then none else some ((vorzeiten.takeWhile zaehlt).map (·.monate)).sum

example : zurechnung [⟨24, 42, true⟩, ⟨12, 0, true⟩] = some 36 ∧ zurechnung [⟨24, 43, true⟩] = some 0 ∧
    zurechnung [⟨24, 1, false⟩] = some 0 ∧ zurechnung [⟨24, 1, true⟩, ⟨12, 60, true⟩] = some 24 ∧
    zurechnung [⟨24, 60, true⟩, ⟨12, 1, true⟩] = none ∧ zurechnung [] = some 0 := by decide

/-! ## Ende nach einem Jahr Dienstverhinderung (§ 24 Abs 9) -/

/-- Ergebnis der Prüfung nach § 24 Abs 9. -/
inductive DvEnde where
  | keines
  | am (d : Datum)
  | offen
  deriving DecidableEq, Repr

/-- § 24 Abs 9 Satz 1 bis 4 VBG (**Lesart 3**): Dauerten die Verhinderungen ein Jahr (`jahrGedauert`, samt Fortsetzungen nach Satz 2, `beginn` der ersten), endet
    das Dienstverhältnis mit Fristablauf, außer die Fortsetzung wurde vorher vereinbart. Kam die nachweisliche Verständigung nicht mindestens drei Monate
    vorher, endet es erst drei Monate nach ihr, sofern der Dienst bis dahin nicht wieder angetreten und keine Verlängerung vereinbart wurde.
    @key p24/abs9/satz1 @key p24/abs9/satz2 @key p24/abs9/satz3 @key p24/abs9/satz4 -/
def endeNachLangerVerhinderung (jahrGedauert fortsetzungVorherVereinbart : Bool) (beginn : Datum) (verstaendigung : Option Datum)
    (wiederangetretenOderVerlaengert : Bool) : DvEnde :=
  if !jahrGedauert || fortsetzungVorherVereinbart then .keines
  else match verstaendigung with
    | none => .offen
    | some v =>
      if le (plusMonate v 3) (Beendigung.fristablaufJahr beginn) then .am (Beendigung.fristablaufJahr beginn)
      else if wiederangetretenOderVerlaengert then .keines else .am (Beendigung.endeNachJahr beginn v)

example : endeNachLangerVerhinderung true false ⟨2027, 1, 1⟩ (some ⟨2027, 9, 30⟩) false = .am ⟨2027, 12, 31⟩ ∧
    endeNachLangerVerhinderung true false ⟨2027, 1, 1⟩ (some ⟨2027, 11, 15⟩) false = .am ⟨2028, 2, 15⟩ ∧
    endeNachLangerVerhinderung true false ⟨2027, 1, 1⟩ (some ⟨2027, 11, 15⟩) true = .keines ∧
    endeNachLangerVerhinderung true false ⟨2027, 1, 1⟩ (some ⟨2027, 9, 30⟩) true = .am ⟨2027, 12, 31⟩ ∧
    endeNachLangerVerhinderung true false ⟨2027, 1, 1⟩ none false = .offen ∧
    endeNachLangerVerhinderung true false ⟨2027, 1, 1⟩ (some ⟨2027, 10, 15⟩) true = .keines ∧
    endeNachLangerVerhinderung false false ⟨2027, 1, 1⟩ (some ⟨2027, 9, 30⟩) false = .keines ∧
    endeNachLangerVerhinderung true true ⟨2027, 1, 1⟩ (some ⟨2027, 9, 30⟩) false = .keines := by decide

/-- Befund: Wird rechtzeitig verständigt, endet das Dienstverhältnis mit Ablauf der Jahresfrist; eine späte Verständigung verschiebt das Ende nie davor. -/
theorem vbg_ende_nie_vor_fristablauf (b v : Datum) :
    le (Beendigung.fristablaufJahr b) (Beendigung.endeNachJahr b v) = true := Beendigung.ende_nie_vor_fristablauf b v

/-- § 24 Abs 9 Satz 5 VBG: Zustellung nach den Regeln des Zustellgesetzes über die Zustellung zu eigenen Handen oder nachfolgende Hinterlegung gilt als
    nachweislich; andere Wege regelt der Satz nicht.
    @key p24/abs9/satz5 -/
def verstaendigungNachweislich (eigenhaendigOderHinterlegtNachZustG : Bool) : Wertung :=
  if eigenhaendigOderHinterlegtNachZustG then .ja else .offen

/-- § 24 Abs 9 Satz 6 VBG: Eine dem Dienstgeber bekanntgegebene Wohnadresse ist jedenfalls auch Abgabestelle.
    @key p24/abs9/satz6 -/
def abgabestelle (bekanntgegebeneWohnadresse : Bool) : Wertung := if bekanntgegebeneWohnadresse then .ja else .offen

example : verstaendigungNachweislich true = .ja ∧ verstaendigungNachweislich false = .offen ∧ abgabestelle true = .ja ∧
    abgabestelle false = .offen := by decide

/-! ## Mutterschutz (§ 24 Abs 8, § 24b) -/

/-- § 24b Abs 1 VBG: Für Dienstverhältnisse, die nach dem 31. Dezember 2010 begründet wurden, gelten Abs 2 und 3 statt § 24 Abs 8.
    @key p24b/abs1 -/
def neuesRecht (dienstverhaeltnisBegruendet : Datum) : Bool := lt ⟨2010, 12, 31⟩ dienstverhaeltnisBegruendet

example : neuesRecht ⟨2011, 1, 1⟩ = true ∧ neuesRecht ⟨2010, 12, 31⟩ = false := by decide

/-- § 24 Abs 8 Satz 1 VBG: Ergänzung auf die vollen Bezüge für früher begründete Dienstverhältnisse (Cent): keine Bezüge; erreichen die Barleistungen der
    Sozialversicherung die vollen Bezüge nicht, eine Ergänzung darauf. Für neue Dienstverhältnisse `none` (dann § 24b).
    @key p24/abs8/satz1 -/
def ergaenzungAlt (dienstverhaeltnisBegruendet : Datum) (barleistungen vollBezuege : Nat) : Option Nat :=
  if neuesRecht dienstverhaeltnisBegruendet then none else some (vollBezuege - barleistungen)

example : ergaenzungAlt ⟨2010, 12, 31⟩ 200 300 = some 100 ∧ ergaenzungAlt ⟨2010, 12, 31⟩ 400 300 = some 0 ∧
    ergaenzungAlt ⟨2011, 1, 1⟩ 200 300 = none := by decide

/-- § 24b Abs 2 Satz 1 und 2 VBG: keine Bezüge; in einem Kalendermonat, in dem die Barleistungen den Nettovergleichsbetrag nicht erreichen, eine Ergänzung
    darauf (Cent). `none` für früher begründete Dienstverhältnisse (dann § 24 Abs 8) und für Beschäftigungsverbote vor 2025 (frühere Fassung).
    @key p24b/abs2/satz1 @key p24b/abs2/satz2 -/
def ergaenzungNeu (dienstverhaeltnisBegruendet verbotBeginn : Datum) (barleistungen nettovergleich : Nat) : Option Nat :=
  if !neuesRecht dienstverhaeltnisBegruendet || lt verbotBeginn ⟨2025, 1, 1⟩ then none
  else some (nettovergleich - barleistungen)

example : ergaenzungNeu ⟨2011, 1, 1⟩ ⟨2025, 1, 1⟩ 200 300 = some 100 ∧ ergaenzungNeu ⟨2011, 1, 1⟩ ⟨2024, 12, 31⟩ 200 300 = none ∧
    ergaenzungNeu ⟨2010, 12, 31⟩ ⟨2027, 1, 1⟩ 200 300 = none ∧ ergaenzungNeu ⟨2011, 1, 1⟩ ⟨2027, 1, 1⟩ 400 300 = some 0 := by decide

/-- § 24b Abs 2a Satz 1 VBG: der Nettovergleichsbetrag in Cent: Durchschnittsbetrag nach § 13d GehG (Eingabe) weniger Sozialversicherungsbeiträge,
    Wohnbauförderungsbeitrag und Lohnsteuer, dann um 17 % erhöht; `none`, wenn das nicht auf ganze Cent aufgeht.
    @key p24b/abs2a/satz1 @key p24b/abs2a/satz2 -/
def nettovergleichsbetrag (durchschnitt sozialversicherung wohnbau lohnsteuer : Nat) : Option Nat :=
  let netto := durchschnitt - sozialversicherung - wohnbau - lohnsteuer
  if netto * 117 % 100 = 0 then some (netto * 117 / 100) else none

example : nettovergleichsbetrag 300000 50000 2000 48000 = some 234000 ∧ nettovergleichsbetrag 1000 0 0 0 = some 1170 ∧
    nettovergleichsbetrag 1010 5 3 1 = none ∧ nettovergleichsbetrag 50 0 0 0 = none ∧ nettovergleichsbetrag 25 0 0 0 = none := by decide

/-- Die bei der Lohnsteuer des Nettovergleichsbetrags denkbaren Steuerminderungen. -/
inductive Absetzbetrag where
  | verkehrsabsetzbetrag
  | werbungskostenpauschale
  | alleinverdiener
  | alleinerzieher
  | familienbonusPlus
  | andere
  deriving DecidableEq, Repr

/-- § 24b Abs 2a Satz 3 VBG: Wird der Betrag bei der Lohnsteuer des Vergleichsbetrags steuermindernd berücksichtigt? Die drei familienbezogenen nur mit
    Erklärung beim Dienstgeber.
    @key p24b/abs2a/satz3 -/
def steuermindernd (a : Absetzbetrag) (erklaerungAbgegeben : Bool) : Bool :=
  match a with
  | .verkehrsabsetzbetrag | .werbungskostenpauschale => true
  | .alleinverdiener | .alleinerzieher | .familienbonusPlus => erklaerungAbgegeben
  | .andere => false

example : steuermindernd .verkehrsabsetzbetrag false = true ∧ steuermindernd .werbungskostenpauschale false = true ∧
    steuermindernd .familienbonusPlus true = true ∧ steuermindernd .familienbonusPlus false = false ∧
    steuermindernd .alleinverdiener false = false ∧ steuermindernd .alleinerzieher true = true ∧ steuermindernd .andere true = false := by decide

/-! ## Kur und Rehabilitation (§ 24a) -/

/-- § 24a Abs 1 bis 3 VBG: Dienstbefreiung auf Antrag für eine Kur oder eine Rehabilitationsanstalt. `tatbestand`: anerkannte und ärztlich überwachte Kurform
    (lit a) oder Einweisung nach Eingriff oder schwerer Erkrankung (lit b), je mit den Kosten beim Träger (`kostenGetragen`); bei Auslandsverwendung genügt
    stattdessen das medizinische Gutachten. Immer nur, sofern keine zwingenden dienstlichen Gründe entgegenstehen.
    @key p24a/abs1/satz1 @key p24a/abs1/lita @key p24a/abs1/litb @key p24a/abs2 @key p24a/abs3 -/
def kurBefreiung (antrag : Bool) (zwingendeGruende : Wertung) (kostenGetragen tatbestand imAusland gutachten : Bool) : Wertung :=
  if !BDG.Freistellung.kurBefreiung antrag kostenGetragen tatbestand imAusland gutachten then .nein else zwingendeGruende.nicht

example : kurBefreiung true .nein true true false false = .ja ∧ kurBefreiung true .ja true true false false = .nein ∧
    kurBefreiung true .offen true true false false = .offen ∧ kurBefreiung false .nein true true false false = .nein ∧
    kurBefreiung true .nein false true false false = .nein ∧ kurBefreiung true .nein true false false false = .nein ∧
    kurBefreiung true .nein false false true true = .ja ∧ kurBefreiung true .nein false false true false = .nein ∧
    kurBefreiung true .nein false false false true = .nein := by decide

/-- § 24a Abs 4 VBG: Die Dienstfreistellung nach Abs 1 und 2 zählt wie eine krankheitsbedingte Abwesenheit (etwa für § 24).
    @key p24a/abs4 -/
def krankheitsabwesenheit (krank : Bool) (befreiung : Wertung) : Wertung := (Wertung.ofBool krank).oder befreiung

example : krankheitsabwesenheit false .ja = .ja ∧ krankheitsabwesenheit true .nein = .ja ∧ krankheitsabwesenheit false .nein = .nein ∧
    krankheitsabwesenheit false .offen = .offen := by decide

/-! ## Vorschuss und Geldaushilfe (§ 25) -/

/-- Höchstbetrag des Vorschusses in Cent. -/
def hoechstVorschuss : Nat := 1200000

/-- § 25 Abs 1 bis 3 VBG: Vorschuss auf Ansuchen („kann“) bis 12 000 Euro bei unverschuldeter Notlage oder sonst berücksichtigungswürdigen Gründen; nicht für
    befristete Dienstverhältnisse.
    @key p25/abs1/satz1 @key p25/abs1/z1 @key p25/abs1/z2 @key p25/abs3 -/
def vorschuss (ansuchen befristet : Bool) (notlage gruende : Wertung) (betragCent : Nat) : Gewaehrung :=
  if !ansuchen || befristet || decide (hoechstVorschuss < betragCent) then .ausgeschlossen
  else match notlage.oder gruende with
    | .ja => .moeglich
    | .nein => .ausgeschlossen
    | .offen => .offen

example : vorschuss true false .ja .nein 1200000 = .moeglich ∧ vorschuss true false .nein .ja 5 = .moeglich ∧
    vorschuss true false .nein .nein 5 = .ausgeschlossen ∧ vorschuss true false .offen .nein 5 = .offen ∧
    vorschuss true false .ja .nein 1200001 = .ausgeschlossen ∧ vorschuss true true .ja .ja 5 = .ausgeschlossen ∧
    vorschuss false false .ja .ja 5 = .ausgeschlossen := by decide

/-- Befund: Mehr als 12 000 Euro gibt es nie. -/
theorem vbg_vorschuss_hoechstens_zwoelftausend (a b : Bool) (n g : Wertung) (x : Nat) (h : hoechstVorschuss < x) :
    vorschuss a b n g x = .ausgeschlossen := by
  simp [vorschuss, h]

/-- § 25 Abs 1 Schlussteil VBG: Sicherstellungen dürfen verlangt werden (Ermessen).
    @key p25/abs1/s1 -/
def sicherstellungZulaessig (vorschussGewaehrt : Bool) : Gewaehrung := if vorschussGewaehrt then .moeglich else .ausgeschlossen

/-- § 25 Abs 2 VBG: Der Abzug vom Monatsentgelt läuft längstens 120 Monate; beim Ausscheiden vor der Tilgung werden die zustehenden Geldleistungen
    herangezogen.
    @key p25/abs2/satz1 @key p25/abs2/satz2 -/
def tilgungZulaessig (monate : Nat) : Bool := decide (monate ≤ 120)

def rueckzahlungAusGeldleistungen (offenerRest geldleistungen : Nat) : Nat := min offenerRest geldleistungen

example : sicherstellungZulaessig true = .moeglich ∧ sicherstellungZulaessig false = .ausgeschlossen ∧ tilgungZulaessig 120 = true ∧
    tilgungZulaessig 121 = false ∧ rueckzahlungAusGeldleistungen 500 300 = 300 ∧ rueckzahlungAusGeldleistungen 200 300 = 200 := by decide

/-- § 25 Abs 4 VBG: Geldaushilfe („kann“) bei unverschuldeter Notlage oder berücksichtigungswürdigen Gründen; auch bei befristetem Dienstverhältnis
    (Abs 3 nimmt nur Abs 1 und 2 aus).
    @key p25/abs4 -/
def geldaushilfe (notlage gruende : Wertung) : Gewaehrung :=
  match notlage.oder gruende with
  | .ja => .moeglich
  | .nein => .ausgeschlossen
  | .offen => .offen

example : geldaushilfe .ja .nein = .moeglich ∧ geldaushilfe .nein .ja = .moeglich ∧ geldaushilfe .nein .nein = .ausgeschlossen ∧
    geldaushilfe .offen .nein = .offen := by decide

/-- § 25 Abs 5 VBG: Geldaushilfe auf Antrag für die nachgewiesenen notwendigen Verteidigungskosten (Cent) nach Anzeige wegen einer in Ausübung des Dienstes
    begangenen Handlung, wenn das Verfahren eingestellt oder freigesprochen wurde; höchstens das Dreifache des Referenzbetrages nach § 3 Abs 4 GehG.
    @key p25/abs5/satz1 @key p25/abs5/z2 @key p25/abs5/z3 @key p25/abs5/s1 -/
def verteidigungsAushilfe (antrag anzeigeDienstausuebung eingestellt freigesprochen : Bool) (kosten referenzbetrag : Nat) : Nat :=
  if antrag && anzeigeDienstausuebung && (eingestellt || freigesprochen) then min kosten (3 * referenzbetrag) else 0

example : verteidigungsAushilfe true true true false 500 100 = 300 ∧ verteidigungsAushilfe true true false true 200 100 = 200 ∧
    verteidigungsAushilfe true true false false 200 100 = 0 ∧ verteidigungsAushilfe false true true false 200 100 = 0 ∧
    verteidigungsAushilfe true false true false 200 100 = 0 := by decide

/-! ## Besondere Hilfeleistungen (§ 25a) -/

/-- § 25a VBG: Sind die §§ 23a bis 23f GehG für die besonderen Hilfeleistungen heranzuziehen? Bei einem Dienstunfall nach § 90 Abs 1 B-KUVG oder Arbeitsunfall nach
    § 175 Abs 1 ASVG in unmittelbarer Ausübung der dienstlichen Pflichten; ob nach deren Maßgabe etwas gebührt, ist nicht modelliert.
    @key p25a/t1 -/
def gehGHilfeAnwendbar (dienstOderArbeitsunfall unmittelbarePflichtausuebung : Bool) : Bool :=
  dienstOderArbeitsunfall && unmittelbarePflichtausuebung

example : gehGHilfeAnwendbar true true = true ∧ gehGHilfeAnwendbar true false = false ∧ gehGHilfeAnwendbar false true = false := by decide

/-! ## Nicht gerechnet

@nicht-modelliert p24b/abs2/satz3: Verweis auf die Auszahlungstermine des § 18 Abs 1 (`VBG.Bezuege` eines anderen Pakets), hier ohne eigene Rechtsfolge
@nicht-modelliert p24b/abs3: wirkt über die Eingabe `beschaeftigungsverbot` in `entgelt`, mit der die Zeit nicht als Dienstverhinderung gilt
-/

end AustrianLawLean.VBG.Dienstverhinderung
