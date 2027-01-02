import AustrianLawLean.BDG.Hochschullehrpersonen
import AustrianLawLean.Grundlagen.Wertung

/-!
# Vertragshochschullehrpersonen: Monatsentgelt, Dienstzulagen, Lehrvergütung, Leistungsprämien (§§ 48o bis 48q VBG)

Fassung: RIS, geltende Fassung am 1. Jänner 2027, CC BY 4.0. Vertragsbedienstetengesetz 1948 (VBG, Gesetzesnummer `10008115`)
§ 48o (`NOR40274538`), § 48p (`NOR40274539`), § 48q (`NOR40139738`). § 48o und § 48p lauten so seit 1. Juli 2026; für frühere Tage geben die
Betragsfunktionen keine Antwort.

Fassung: RIS, geltende Fassung am 1. Jänner 2027, CC BY 4.0. Gehaltsgesetz 1956 (GehG, Gesetzesnummer `10008163`),
ergänzend nur § 15 Abs 5: § 15 (`NOR40274318`).

Personenkreis: Vertragshochschullehrpersonen des Bundes; nicht Beamtinnen und Beamte.

Zitate:
* **§ 48o Abs 2 Satz 1 VBG:** „Vertragshochschullehrpersonen in der Funktion Assistenz gebührt abweichend von Abs. 1 ein Fixentgelt im Ausmaß von
  83% des Monatsentgelts der Entlohnungsgruppe l 1, Entlohnungsstufe 1.“
* **§ 48o Abs 3 VBG:** „Der Vertragshochschullehrperson, auf die Abs. 2 nicht anzuwenden ist, gebührt eine Dienstzulage. Sie beträgt 1. in der
  Entlohnungsgruppe ph 1: 676,1 € 2. in den übrigen Entlohnungsgruppen: 375,7 €. 71,35% der Dienstzulage gelten als Abgeltung für zeitliche
  Mehrleistungen.“
* **§ 48o Abs 5 VBG:** „Der Vertragshochschullehrperson, die mit der Leitung eines Instituts einer Pädagogischen Hochschule betraut ist, gebührt
  eine Dienstzulage in der Höhe von 837,9 €.“
* **§ 48p Abs 2 VBG:** „Die Vergütung beträgt für jeweils 32 Lehrveranstaltungsstunden, die den Grenzwert gemäß Abs. 1 oder 4 übersteigen, 1. in
  der Entlohnungsgruppe ph 1: 121,3 €, 2. in den übrigen Entlohnungsgruppen: 60,5 €. Für Lehrveranstaltungsstunden, mit denen kein ganzzahliges
  Vielfaches von 32 erreicht wird, gebührt der aliquote Betrag.“
* **§ 48q Abs 3 Satz 1 VBG:** „Für die Leistungsprämie sind alljährlich 2,14% der Entgeltsumme (Monatsentgelte, Dienstzulagen und
  Sonderzahlungen) der Vertragshochschullehrpersonen bereitzustellen.“
* **§ 15 Abs 5 Satz 1 GehG:** „Ist die Beamtin oder der Beamte länger als einen Monat vom Dienst abwesend, ruht die pauschalierte Nebengebühr
  vom Beginn des letzten Tages dieser Frist an bis zum Ablauf des letzten Tages der Abwesenheit vom Dienst.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

RIS Justiz, Abfragen „VBG §48o“, „§48p“, „§48q“ am 2. Jänner 2027: je 0 Rechtssätze. Entscheidungstexte nicht durchsucht, VwGH und VfGH nicht
abgefragt.

## Spannungen

* **§ 48o Abs 3 und 5.** Die Institutsleitung fällt auch unter Abs 3 (Abs 2 ist nicht anzuwenden), Abs 5 sagt nicht, ob seine Zulage an die
  Stelle der Zulage nach Abs 3 tritt oder dazukommt. Die Funktionen geben beide Beträge getrennt und keine Summe.
* **§ 48p Abs 4 bis 6.** Abs 6 kürzt bei Teilbeschäftigung nur die „320 Lehrveranstaltungsstunden (Abs. 1)“; ob das auch für den ersetzten
  Grenzwert (64 oder 160) gilt, sagt er nicht. Abs 5a nennt dagegen die Zahlen der Abs 1, 4 und 5 ausdrücklich. Wie Abs 5a und Teilbeschäftigung
  zusammenwirken, ist nicht geregelt.
* **§ 48o Abs 2 und § 48p.** Mit dem Fixentgelt der Assistenz sind alle Mehrleistungen abgegolten, § 48p nimmt die Assistenz aber nicht aus. Ob ihr
  eine Lehrvergütung gebührt, lässt das Modell offen.

## Befunde

Keine zusätzlichen Befunde über den Wortlaut hinaus.

## Annahmen und Lesarten

* § 48p Abs 5 nennt die Gruppen ph 1 und ph 2 nur für den Forschungsfall; die Fälle Fortbildung und Schulentwicklung gelten für alle Gruppen.
* Die Rundung nennt § 48p nicht: Die Funktion gibt den abgerundeten und den aufgerundeten Cent. Ebenso bei den Prozentsätzen.
* § 15 Abs 5 GehG (über § 48p Abs 3): Die Monatsfrist endet am Tag vor dem gleich bezeichneten Tag des Folgemonats (erster Abwesenheitstag
  zählt mit, Lesart); ausgenommene Zeiträume (Urlaub mit Bezügen, Dienstunfall, akute Belastungsreaktion) verlängern sie.

## Nicht modelliert

Die Beträge des Monatsentgelts nach § 90e Abs 1 VBG (anderes Paket; hier Eingabe), die Bemessung der Differenzzulage nach § 59e GehG, die
Vergabe der Leistungsprämien (Ermessen), die besoldungsrechtlichen Bestimmungen für Lehrpersonen während der Zuweisung an eine Schule.

Mutationsprüfung (`tools/mutiere.py`): 127 von 130 gültigen Mutanten im ersten Lauf getötet; die drei Überlebenden (Rundung, Grenzen 1000 Promille und 12 Monate) sind durch Beispiele ergänzt. Ohne gültigen Mutanten: entgeltSpalte (reine Zuordnung).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 48o bis 48q VBG (Entgelt, Dienstzulagen, Lehrvergütung, Leistungsprämien der Vertragshochschullehrpersonen), § 15 Abs 5 GehG | `vbg_ph_lehrverguetung_erst_ueber_320_stunden`

namespace AustrianLawLean.VBG.HochschulEntgelt

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.BDG.Hochschullehrpersonen (PH)

/-- Ab diesem Tag gelten die Beträge der §§ 48o und 48p (Fassung seit 1. Juli 2026). -/
def stand2026 : Datum := ⟨2026, 7, 1⟩

/-- Abgerundet und aufgerundet: `z / n` in Cent. -/
def abUndAuf (z n : Nat) : Nat × Nat := (z / n, (z + n - 1) / n)

/-! ## Monatsentgelt und Dienstzulagen (§ 48o) -/

/-- § 48o Abs 1: Aus welcher Spalte des § 90e Abs 1 das Monatsentgelt stammt. @key 10008115/p48o/abs1/satz1 @key 10008115/p48o/abs1/z1 @key 10008115/p48o/abs1/z2 @key 10008115/p48o/abs1/z3 -/
def entgeltSpalte : PH → String
  | .ph1 => "l ph"
  | .ph2 => "l 1"
  | .ph3 => "l 2a 2"

/-- § 48o Abs 2: Fixentgelt der Assistenz in Cent (abgerundet, aufgerundet): 83 % des Monatsentgelts l 1 Stufe 1 (Eingabe).
    @key 10008115/p48o/abs2/satz1 -/
def fixentgeltAssistenz (l1Stufe1Cent : Nat) : Nat × Nat := abUndAuf (l1Stufe1Cent * 83) 100

example : entgeltSpalte .ph1 = "l ph" ∧ entgeltSpalte .ph2 = "l 1" ∧ entgeltSpalte .ph3 = "l 2a 2" ∧
    fixentgeltAssistenz 300000 = (249000, 249000) ∧ fixentgeltAssistenz 300001 = (249000, 249001) ∧ abUndAuf 11 10 = (1, 2) := by decide

/-- § 48o Abs 3 und Abs 7: Dienstzulage in Cent am Tag `tag`. Nicht für die Assistenz (Fixentgelt). Während der Zuweisung an eine Schule
    (§ 48f Abs 2) ruht sie. Die Assistenz bekommt keine (0, Fixentgelt nach Abs 2). `none`: früher als 1. Juli 2026.
    @key 10008115/p48o/abs3/satz1 @key 10008115/p48o/abs3/satz2 @key 10008115/p48o/abs3/z1 @key 10008115/p48o/abs3/z2 @key 10008115/p48o/abs7 -/
def dienstzulage (tag : Datum) (g : PH) (assistenz schulzuweisung : Bool) : Option Nat :=
  if Datum.lt tag stand2026 then none
  else if assistenz || schulzuweisung then some 0
  else some (if g = .ph1 then 67610 else 37570)

/-- § 48o Abs 5: Zulage der Institutsleitung; ob neben oder statt Abs 3, sagt der Text nicht. Während der Zuweisung an eine Schule sagt er
    zu Abs 5 nichts.
    @key 10008115/p48o/abs5 -/
def institutsleitungsZulage (tag : Datum) (institutsleitung schulzuweisung : Bool) : Option Nat :=
  if Datum.lt tag stand2026 || schulzuweisung then none else some (if institutsleitung then 83790 else 0)

/-- § 48o Abs 3 Schlussteil: 71,35 % der Dienstzulage gelten als Abgeltung für zeitliche Mehrleistungen (Cent, abgerundet und aufgerundet).
    @key 10008115/p48o/abs3/s1 -/
def zeitanteil (zulageCent : Nat) : Nat × Nat := abUndAuf (zulageCent * 7135) 10000

/-- § 48o Abs 4 Satz 1: Sind Mehrleistungen mit Monatsentgelt und Dienstzulage abgegolten? Für die Assistenz sagt Abs 2 Satz 1 dasselbe.
    Die §§ 16 bis 18 GehG gelten nicht (Satz 2 und Abs 2 Satz 2).
    @key 10008115/p48o/abs4/satz1 @key 10008115/p48o/abs4/satz2 @key 10008115/p48o/abs2/satz2 -/
def mehrleistungsverguetungNachGehG (vertragshochschullehrperson : Bool) : Wertung := if vertragshochschullehrperson then .nein else .offen

example : dienstzulage ⟨2027, 1, 1⟩ .ph1 false false = some 67610 ∧ dienstzulage ⟨2027, 1, 1⟩ .ph2 false false = some 37570 ∧
    dienstzulage ⟨2027, 1, 1⟩ .ph3 false false = some 37570 ∧ dienstzulage ⟨2026, 7, 1⟩ .ph1 false false = some 67610 ∧
    dienstzulage ⟨2026, 6, 30⟩ .ph1 false false = none ∧ dienstzulage ⟨2027, 1, 1⟩ .ph2 true false = some 0 ∧
    dienstzulage ⟨2027, 1, 1⟩ .ph1 false true = some 0 ∧ institutsleitungsZulage ⟨2027, 1, 1⟩ true false = some 83790 ∧
    institutsleitungsZulage ⟨2027, 1, 1⟩ false false = some 0 ∧ institutsleitungsZulage ⟨2027, 1, 1⟩ true true = none ∧
    institutsleitungsZulage ⟨2026, 6, 30⟩ true false = none ∧ institutsleitungsZulage ⟨2026, 7, 1⟩ true false = some 83790 ∧
    zeitanteil 67610 = (48239, 48240) ∧ zeitanteil 20000 = (14270, 14270) ∧
    mehrleistungsverguetungNachGehG true = .nein ∧ mehrleistungsverguetungNachGehG false = .offen := by decide

/-- § 48o Abs 6 Satz 1: Differenzzulage der Entlohnungsgruppe ph 3 mit den Erfordernissen für ph 2 (Anlage 1 Z 22b BDG): Entgelt ph 2 in
    der Überstellungsstufe minus eigenes Monatsentgelt. `none`: die ph-2-Stufe liegt nicht über dem eigenen Entgelt, dazu sagt der Satz
    nichts.
    @key 10008115/p48o/abs6/satz1 -/
def differenzzulage (g : PH) (erfordernissePh2 : Bool) (entgeltPh2Cent eigenesEntgeltCent : Nat) : Option Nat :=
  if !(decide (g = .ph3) && erfordernissePh2) then some 0
  else if eigenesEntgeltCent < entgeltPh2Cent then some (entgeltPh2Cent - eigenesEntgeltCent) else none

example : differenzzulage .ph3 true 400000 350000 = some 50000 ∧ differenzzulage .ph3 false 400000 350000 = some 0 ∧
    differenzzulage .ph2 true 400000 350000 = some 0 ∧ differenzzulage .ph3 true 350000 350000 = none := by decide

/-- § 48o Abs 8: Bei der erstmaligen Einreihung in ph 2 oder ph 3 gilt jemand mit Bachelor of Education (180 ECTS) oder Akademiediplom bei
    § 15 Abs 4 und 5 als Vertragsbediensteter mit Hochschulbildung nach Z 1.12a der Anlage 1 zum BDG.
    @key 10008115/p48o/abs8/satz1 @key 10008115/p48o/abs8/z1 @key 10008115/p48o/abs8/z2 @key 10008115/p48o/abs8/s1 -/
def giltAlsHochschulbildung112a (ersteinreihungPh2Oder3 bachelorOfEducation akademiediplom : Bool) : Wertung :=
  if ersteinreihungPh2Oder3 && (bachelorOfEducation || akademiediplom) then .ja else .offen

example : giltAlsHochschulbildung112a true true false = .ja ∧ giltAlsHochschulbildung112a true false true = .ja ∧
    giltAlsHochschulbildung112a true false false = .offen ∧ giltAlsHochschulbildung112a false true true = .offen := by decide

/-! ## Lehrvergütung (§ 48p) -/

/-- Wofür der Grenzwert gilt. -/
inductive Lehrtyp
  | normal | institutsleitung | forschungMehrAlsHalb | fortbildung | schulentwicklung
  deriving DecidableEq, Repr

/-- § 48p Abs 1, 4 und 5: Grenzwert in Lehrveranstaltungsstunden vor Teilbeschäftigung und Kürzung.
    @key 10008115/p48p/abs1 @key 10008115/p48p/abs4 @key 10008115/p48p/abs5 -/
def grenzwert : Lehrtyp → PH → Nat
  | .normal, _ => 320
  | .institutsleitung, _ => 64
  | .forschungMehrAlsHalb, .ph3 => 320
  | .forschungMehrAlsHalb, _ => 160
  | .fortbildung, _ | .schulentwicklung, _ => 160

/-- § 48p Abs 5a und 6: Grenzwert in Zehntausendstel Stunden. `monate`: volle Monate nach Ende des Dienstverhältnisses während des
    Studienjahres mit Alterspension (0, wenn Abs 5a nicht greift); je Monat 8,33 % weniger. Abs 6: bei `promille` unter 1000 gilt statt 320
    der Anteil. `none`: ein ersetzter Grenzwert (64 oder 160) trifft mit Teilbeschäftigung zusammen, oder Teilbeschäftigung mit Abs 5a.
    @key 10008115/p48p/abs5a @key 10008115/p48p/abs6 -/
def schwelle (t : Lehrtyp) (g : PH) (promille monate : Nat) : Option Nat :=
  if promille < 1000 then
    if grenzwert t g = 320 ∧ monate = 0 then some (320 * promille * 10) else none
  else some (grenzwert t g * (10000 - 833 * min monate 12))

/-- § 48p Abs 7: Stunden an der Praxisschule zählen für den Anspruch nicht.
    @key 10008115/p48p/abs7 -/
def anrechenbareStunden (gesamt praxisschule : Nat) : Nat := gesamt - praxisschule

/-- § 48p Abs 2: Satz je 32 Stunden über dem Grenzwert, in Cent. @key 10008115/p48p/abs2/satz1 @key 10008115/p48p/abs2/z1 @key 10008115/p48p/abs2/z2 -/
def satzCent (g : PH) : Nat := if g = .ph1 then 12130 else 6050

/-- § 48p Abs 2 Schlussteil: Monatliche Vergütung in Cent (abgerundet, aufgerundet), aliquot für Stunden, die kein Vielfaches von 32 erreichen.
    `none` vor dem 1. Juli 2026, bei offenem Grenzwert und für die Assistenz (Spannungen).
    @key 10008115/p48p/abs2/s1 -/
def lehrverguetung (tag : Datum) (g : PH) (assistenz : Bool) (t : Lehrtyp) (stunden promille monate : Nat) : Option (Nat × Nat) :=
  if Datum.lt tag stand2026 || assistenz then none
  else (schwelle t g promille monate).map (fun s => abUndAuf ((stunden * 10000 - s) * satzCent g) (32 * 10000))

/-- Befund: Ohne Sonderfall entsteht bei voller Beschäftigung erst über 320 Stunden eine Vergütung. -/
theorem vbg_ph_lehrverguetung_erst_ueber_320_stunden (g : PH) (n : Nat) (h : n ≤ 320) :
    lehrverguetung ⟨2027, 1, 1⟩ g false .normal n 1000 0 = some (0, 0) := by
  have e : n * 10000 - 320 * 10000 = 0 := by omega
  have t : Datum.lt ⟨2027, 1, 1⟩ stand2026 = false := by decide
  have s : schwelle .normal g 1000 0 = some (320 * 10000) := by simp [schwelle, grenzwert]
  simp [lehrverguetung, t, s, abUndAuf, e]

example : grenzwert .normal .ph1 = 320 ∧ grenzwert .institutsleitung .ph2 = 64 ∧ grenzwert .forschungMehrAlsHalb .ph1 = 160 ∧
    grenzwert .forschungMehrAlsHalb .ph2 = 160 ∧ grenzwert .forschungMehrAlsHalb .ph3 = 320 ∧ grenzwert .fortbildung .ph3 = 160 ∧
    grenzwert .schulentwicklung .ph1 = 160 ∧ satzCent .ph1 = 12130 ∧ satzCent .ph2 = 6050 ∧ satzCent .ph3 = 6050 ∧
    schwelle .normal .ph2 1000 0 = some 3200000 ∧ schwelle .normal .ph2 500 0 = some 1600000 ∧
    schwelle .normal .ph2 999 0 = some 3196800 ∧ schwelle .normal .ph2 1000 13 = some 1280 ∧
    schwelle .normal .ph2 1000 2 = some 2666880 ∧ schwelle .normal .ph2 1000 12 = some 1280 ∧
    schwelle .institutsleitung .ph2 1000 0 = some 640000 ∧ schwelle .institutsleitung .ph2 500 0 = none ∧
    schwelle .fortbildung .ph2 500 0 = none ∧ schwelle .normal .ph2 500 1 = none ∧
    anrechenbareStunden 400 30 = 370 ∧ anrechenbareStunden 20 30 = 0 := by decide

example : lehrverguetung ⟨2027, 1, 1⟩ .ph1 false .normal 352 1000 0 = some (12130, 12130) ∧
    lehrverguetung ⟨2027, 1, 1⟩ .ph2 false .normal 352 1000 0 = some (6050, 6050) ∧
    lehrverguetung ⟨2027, 1, 1⟩ .ph2 false .normal 321 1000 0 = some (189, 190) ∧
    lehrverguetung ⟨2027, 1, 1⟩ .ph2 false .institutsleitung 96 1000 0 = some (6050, 6050) ∧
    lehrverguetung ⟨2027, 1, 1⟩ .ph2 false .normal 192 500 0 = some (6050, 6050) ∧
    lehrverguetung ⟨2027, 1, 1⟩ .ph2 false .institutsleitung 200 500 0 = none ∧
    lehrverguetung ⟨2027, 1, 1⟩ .ph2 true .normal 352 1000 0 = none ∧
    lehrverguetung ⟨2026, 6, 30⟩ .ph2 false .normal 352 1000 0 = none ∧
    lehrverguetung ⟨2026, 7, 1⟩ .ph2 false .normal 352 1000 0 = some (6050, 6050) := by decide

/-! ## Ruhen der Vergütung (§ 48p Abs 3, § 15 Abs 5 GehG) -/

/-- § 48p Abs 3 mit § 15 Abs 5 GehG: Ruhenszeitraum bei längerer Abwesenheit. `beginn`: erster Abwesenheitstag, `letzterTag` der Abwesenheit,
    `ausgenommeneTage`: Urlaub mit Bezügen, Dienstunfall und akute Belastungsreaktion innerhalb der Abwesenheit. Vom letzten Tag der (so
    verlängerten) Monatsfrist bis zum letzten Abwesenheitstag; `none`: die Abwesenheit ist nicht länger als die Frist.
    @key 10008115/p48p/abs3 -/
def ruhenszeitraum (beginn letzterTag : Datum) (ausgenommeneTage : Nat) : Option (Datum × Datum) :=
  let fristende := Datum.plusTage (Datum.vortag (Datum.plusMonate beginn 1)) ausgenommeneTage
  if Datum.lt fristende letzterTag then some (fristende, letzterTag) else none

example : ruhenszeitraum ⟨2027, 3, 1⟩ ⟨2027, 4, 15⟩ 0 = some (⟨2027, 3, 31⟩, ⟨2027, 4, 15⟩) ∧
    ruhenszeitraum ⟨2027, 3, 1⟩ ⟨2027, 3, 31⟩ 0 = none ∧ ruhenszeitraum ⟨2027, 3, 1⟩ ⟨2027, 4, 1⟩ 0 = some (⟨2027, 3, 31⟩, ⟨2027, 4, 1⟩) ∧
    ruhenszeitraum ⟨2027, 3, 1⟩ ⟨2027, 4, 15⟩ 10 = some (⟨2027, 4, 10⟩, ⟨2027, 4, 15⟩) ∧
    ruhenszeitraum ⟨2027, 3, 1⟩ ⟨2027, 4, 10⟩ 10 = none := by decide +kernel

/-! ## Leistungsprämien (§ 48q) -/

/-- § 48q Abs 3: Jährlich bereitzustellender Betrag in Cent (abgerundet, aufgerundet): 2,14 % der Entgeltsumme.
    @key 10008115/p48q/abs3/satz1 -/
def praemienBudget (entgeltsummeCent : Nat) : Nat × Nat := abUndAuf (entgeltsummeCent * 214) 10000

/-- § 48q Abs 1: Leistungsprämien „können“ gezahlt werden, jederzeit widerrufbar; ein Anspruch folgt nicht.
    @key 10008115/p48q/abs1 -/
def anspruchAufLeistungspraemie : Wertung := .offen

example : praemienBudget 100000000 = (2140000, 2140000) ∧ praemienBudget 10001 = (214, 215) ∧ anspruchAufLeistungspraemie = .offen := by decide

/-! ## Nicht modellierte Stellen

@nicht-modelliert 10008115/p48o/abs6/satz2: Bemessung der Differenzzulage nach § 59e GehG (Änderungen bei Vorrückung); Gehaltsgesetz nicht formalisiert
@nicht-modelliert 10008115/p48q/abs2: Leistungsprämie nach Ermessen der Rektorin oder des Rektors in engem zeitlichem Zusammenhang; Maßstab ohne Zahl
@nicht-modelliert 10008115/p48q/abs3/satz2: Aufteilung der Mittel auf die Hochschulen nach Personalständen; Verteilung ohne Rechenregel
@nicht-modelliert 10008115/p48q/abs4: § 19 GehG (Belohnung) gilt nicht; daraus folgt keine Rechnung
-/

end AustrianLawLean.VBG.HochschulEntgelt
