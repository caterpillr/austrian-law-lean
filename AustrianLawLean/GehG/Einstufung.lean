import AustrianLawLean.GehG.Gehaltsschema
import AustrianLawLean.VBG.Besoldungsdienstalter
import AustrianLawLean.VBG.Einstufung
import AustrianLawLean.VBG.Entlohnung

/-!
# GehG 1956 §§ 8, 10, 12, 12a: Stufen, Hemmung der Vorrückung, Vordienstzeiten, Vorbildungsausgleich

Fassung: RIS, geltende Fassung am 1. Jänner 2027, CC BY 4.0. Gehaltsgesetz 1956 (GehG 1956, Gesetzesnummer `10008163`) § 8 (`NOR40206466`), § 10 (`NOR40172392`), § 12 (`NOR40265630`), § 12a (`NOR40265631`), § 40 (`NOR40179018`).

Zitate:
* **§ 8 GehG** (`p8/abs1/satz1`): „Das Gehalt beginnt in der Gehaltsstufe 1. Wenn für die Gehaltsstufe der Beamtin oder des Beamten kein Betrag angeführt ist, gebührt ihr oder ihm das Gehalt der niedrigsten Gehaltsstufe derselben Verwendungsgruppe, für die ein Betrag angeführt ist.“
* **§ 8 GehG** (`p8/abs3`): „Die Beamtin oder der Beamte, deren oder dessen Übertritt in den Ruhestand aufgeschoben worden ist, kann nach dem Ablauf des Monats, in dem sie oder er das 65. Lebensjahr vollendet hat, keine höhere Einstufung mehr erreichen, wenn sie oder er die Anwartschaft auf den vollen Ruhegenuss bereits erlangt hat.“
* **§ 10 GehG** (`p10/abs2`): „Die Zeit der Hemmung ist für das Anwachsen des Besoldungsdienstalters nicht zu berücksichtigen.“
* **§ 10 GehG** (`p10/abs4/satz1`): „Der im Abs. 1 Z 3 angeführte Hemmungszeitraum wird für folgende Karenzurlaube mit dem Tag des Wiederantrittes des Dienstes zur Hälfte für die Vorrückung wirksam:“
* **§ 12 GehG** (`p12/abs1`): „Das Besoldungsdienstalter umfasst die Dauer der im Dienstverhältnis verbrachten für die Vorrückung wirksamen Zeiten zuzüglich der Dauer der anrechenbaren Vordienstzeiten, soweit die Dauer all dieser Zeiten das Ausmaß eines allfälligen Vorbildungsausgleichs übersteigt.“
* **§ 12 GehG** (`p12/abs5/satz1`): „Die Beamtin oder der Beamte ist bei Dienstantritt von der Dienstbehörde nachweislich über die Bestimmungen zur Anrechnung von Vordienstzeiten zu belehren.“
* **§ 12a GehG** (`p12a/abs1/satz2`): „Hat eine Beamtin oder ein Beamter diese Studienzeiten nicht oder nicht vollständig absolviert, so ist als Ausgleich für diese fehlenden Zeiten einer Vorbildung ein entsprechender Zeitraum beim Besoldungsdienstalter in Abzug zu bringen (fester Vorbildungsausgleich).“
* **§ 12a GehG** (`p12a/abs3/satz3`): „Der Vorbildungsausgleich ist im Master-Bereich mit insgesamt höchstens fünf Jahren und im Bachelor-Bereich mit insgesamt höchstens drei Jahren begrenzt.“
* **§ 12a GehG** (`p12a/abs3/satz4`): „In der Verwendungsgruppe A 1 ist zusätzlich zum allgemeinen Vorbildungsausgleich nach Abs. 4 und Abs. 5 ein allfälliger besonderer Vorbildungsausgleich gemäß § 40 zu berücksichtigen, das Höchstausmaß des Vorbildungsausgleichs erhöht sich in diesem Fall von fünf auf sieben Jahre.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

Aus § 40 Abs 1 GehG („Wird eine Beamtin oder ein Beamter in die Verwendungsgruppe A 1 überstellt oder erstmalig ernannt, vermindert sich ihr oder sein Besoldungsdienstalter zusätzlich zu einem allfälligen Vorbildungsausgleich nach § 12a um zwei Jahre, solange sie oder er keine abgeschlossene Hochschulbildung gemäß Anlage 1 Z 1.12 oder Z 1.12a BDG 1979 aufweist (besonderer Vorbildungsausgleich).“) rechnet das Modell nur den besonderen Ausgleich von zwei Jahren; § 40 ist sonst nicht Teil dieses Moduls. Nur ergänzend gelesen: § 175 Abs 106 Z 4 GehG (Fassung 1. Jänner 2027), sinngemäß: ‚Bei einer Ernennung oder einem Studienabschluss bis 30. Juni 2022 gilt § 12a in der früheren Fassung weiter, sofern nicht die Anwendung der geltenden Fassung beantragt wird.‘

## Rechtsprechung

Abgefragt: `ris.py judikatur "GehG §12a" --gericht Vwgh --text` (70 Treffer, die ersten zehn gelesen).
* **VwGH Ra 2023/12/0041 (ECLI:AT:VWGH:2024:RA2023120041.L01):** Für Studienabschlüsse bis 30. Juni 2022 gilt § 12a in der alten Fassung, sofern nicht die geltende beantragt wird; das Modell antwortet dann nicht.
* **VwGH Ra 2018/12/0061 (ECLI:AT:VWGH:2019:RA2018120061.L00):** Zur Zuordnung von A 1 zum Master-Bereich (Fassung 2016, alte Höchstzahlen): Analogie, nicht angewandt.
* Zu §§ 8, 10, 12: die Abfrage in `GehG.Gehaltsschema`; nicht neu abgefragt.

## Spannungen

**Wortlaut:** § 10 Abs 4 macht den Hemmungszeitraum erst mit dem Wiederantritt zur Hälfte wirksam; wie bei ungeraden Monaten zu runden ist, sagt der Text nicht (Lesart: Hälfte abgerundet).

## Befunde

* In A 1 ohne abgeschlossene Hochschulbildung sind sieben Jahre Vorbildungsausgleich möglich, in den anderen Master-Gruppen fünf (`gehg_vorbildungsausgleich`).
* Nach einem Karenzurlaub zur Kinderbetreuung zählt nach dem Wiederantritt die Hälfte für die Vorrückung (`gehg_karenz_hemmung`).

## Annahmen

Zeiten in ganzen Monaten. Die Mitteilung der Vordienstzeit ist Frist gegenüber der Behörde (`GehG.Gehaltsschema.mitteilungRechtzeitig`). Die Studienfenster (1. Oktober bzw. 1. März bis Ende der Regelstudiendauer) sind als Überschneidungsmonate Eingabe. Personenkreis: Beamtinnen und Beamte des Bundes (Dienststand).

## Nicht modelliert

* Die frühere Fassung des § 12a (Anlass bis 30. Juni 2022).
* § 12 Abs 5 Satz 1 (Belehrungspflicht) als eigene Rechtsfolge.
@nicht-modelliert p12/abs5/satz1: die Belehrungspflicht hat im Modell nur die Folge, dass ohne Belehrung keine Frist läuft
@nicht-modelliert p12a/abs1/satz1: die Abgeltung der Studienzeiten mit dem ersten Stufenbetrag ist eine Feststellung ohne Rechnung
@nicht-modelliert p12a/abs4/satz2: getrennte Ermittlung je Studium, im Modell als Liste der Studien geführt
@nicht-modelliert p12a/abs4/satz3: ob ein Studium für die Verwendung von Bedeutung ist, ist Eingabe (nur bedeutsame Studien in die Liste)
@nicht-modelliert p12a/abs4/satz5: Zusammenfassung vergleichbarer Studien an mehreren Hochschulen ist bei der Eingabe der Überschneidung zu beachten
@nicht-modelliert p12a/abs4/satz6: Unterbrechungen ohne Zulassung sind bei der Eingabe der Überschneidung auszunehmen
@nicht-modelliert p12a/abs4a/z5/satz2: Regelstudiendauer nach den studienrechtlichen Vorschriften ist bei sonstigen Studien nicht gerechnet

Mutation: 84 von 87 gültigen Mutanten getötet. Die drei Überlebenden vertauschen die Argumente von `oder`, `&&` und `≠` und sind gleichwertig.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 8, 10, 12, 12a GehG 1956, VwGH Ra 2023/12/0041 | `gehg_stufe_ohne_betrag`, `gehg_deckelung_65`, `gehg_hemmung_ausnahmen`, `gehg_anrechnung_hemmung`, `gehg_karenz_hemmung`, `gehg_vordienst_belehrung`, `gehg_vorbildungsausgleich`

namespace AustrianLawLean.GehG.Einstufung

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Datum
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.GehG.Bezuege
open AustrianLawLean.GehG.Gehaltsschema

/-! ## Stufe ohne Betrag und Deckelung über 65 (§ 8) -/

/-- § 8 Abs 1 Satz 2 bis 4 GehG: Das Gehalt in der Stufe `stufe` (ab 1) aus einer Spalte, in der Stufen ohne Betrag stehen (`none`). Fehlt der Betrag,
    gebührt das Gehalt der niedrigsten Stufe mit Betrag. Liegt die Stufe über der letzten Stufe mit Betrag, ist offen, was gilt (an ihre Stelle tritt in
    den Gruppen des § 28 die Dienstalterszulage, § 29). Die Einstufung selbst bleibt unverändert.
    @key p8/abs1/satz1 @key p8/abs1/satz2 -/
def gehaltBeiStufe (spalte : List (Option Nat)) (stufe : Nat) : Option Nat :=
  if stufe = 0 then none
  else match spalte[stufe - 1]? with
    | some (some b) => some b
    | some none =>
      if (spalte.drop stufe).any Option.isSome then spalte.findSome? id else none
    | none => none

/-- Befund (alle Ausgänge): Fehlt der Betrag in der Stufe 1, gebührt der der niedrigsten Stufe mit Betrag; Stufe 0, eine Stufe über der Spalte und eine
    Stufe am Ende ohne Betrag ergeben keine Antwort. -/
theorem gehg_stufe_ohne_betrag :
    gehaltBeiStufe [none, some 500, some 600] 1 = some 500 ∧ gehaltBeiStufe [none, some 500, some 600] 3 = some 600 ∧
    gehaltBeiStufe [none, some 500, some 600] 4 = none ∧ gehaltBeiStufe [some 400, none, some 600] 2 = some 400 ∧
    gehaltBeiStufe [some 400, none] 2 = none ∧ gehaltBeiStufe [some 400] 0 = none := by decide

/-- § 8 Abs 3 GehG: Wessen Übertritt in den Ruhestand aufgeschoben wurde, erreicht nach dem Ablauf des Monats, in dem das 65. Lebensjahr vollendet ist (am Tag
    vor dem 65. Geburtstag; bei einer Geburt am Monatsersten also der Vormonat), keine höhere Einstufung
    mehr, wenn die Anwartschaft auf den vollen Ruhegenuss schon erlangt ist. `normal` ist die Stufe nach § 8 Abs 2, `stufeImMonat65` die des 65.
    Geburtstags.
    @key p8/abs3 -/
def stufeNachAlter (aufgeschoben volleAnwartschaft : Bool) (geburt tag : Datum) (normal stufeImMonat65 : Nat) : Nat :=
  let vollendet := vortag (plusJahre geburt 65)
  if aufgeschoben && volleAnwartschaft && lt ⟨vollendet.jahr, vollendet.monat, tageImMonat vollendet.jahr vollendet.monat⟩ tag
  then min normal stufeImMonat65 else normal

/-- Befund: Die Deckelung setzt erst nach dem Monat ein, in dem das 65. Lebensjahr vollendet ist, und nur bei Aufschub und voller Anwartschaft. -/
theorem gehg_deckelung_65 :
    stufeNachAlter true true ⟨1962, 3, 15⟩ ⟨2027, 3, 31⟩ 18 17 = 18 ∧ stufeNachAlter true true ⟨1962, 3, 15⟩ ⟨2027, 4, 1⟩ 18 17 = 17 ∧
    stufeNachAlter false true ⟨1962, 3, 15⟩ ⟨2027, 4, 1⟩ 18 17 = 18 ∧ stufeNachAlter true false ⟨1962, 3, 15⟩ ⟨2027, 4, 1⟩ 18 17 = 18 ∧
    stufeNachAlter true true ⟨1962, 3, 15⟩ ⟨2027, 4, 1⟩ 16 17 = 16 ∧ stufeNachAlter true true ⟨1962, 4, 1⟩ ⟨2027, 4, 1⟩ 18 17 = 17 ∧
    stufeNachAlter true true ⟨1962, 4, 2⟩ ⟨2027, 4, 30⟩ 18 17 = 18 := by decide +kernel

/-- § 8 Abs 2 Satz 2 GehG: Maßnahmen und Ansprüche aus der Vollendung eines bestimmten Besoldungsdienstalters (`monate`) wirken ab dem ersten Tag des
    Monats nach der Vollendung (`VBG.Entlohnung.wirksamNachVollendung`, gleicher Wortlaut).
    @key p8/abs2/satz2 -/
def wirksamNachVollendungBeamte (beginn : Datum) (monate : Nat) : Datum := VBG.Entlohnung.wirksamNachVollendung beginn monate

example : wirksamNachVollendungBeamte ⟨2020, 3, 17⟩ 72 = ⟨2026, 4, 1⟩ := by decide

/-! ## Hemmung der Vorrückung (§ 10) -/

/-- Fälle des § 10 Abs 1 (außer dem Karenzurlaub der Z 3, `karenzHemmung`). -/
inductive Hemmungsfall where
  /-- Z 1: bescheidmäßige Feststellung des nicht erbrachten Arbeitserfolgs; Dauer nach dem Beurteilungszeitraum. -/
  | arbeitserfolg
  /-- Z 2: Prüfung nicht fristgerecht abgelegt; bis zum Nachholen. `ueberstelltNiedriger`: wegen Nichtablegens in eine niedrigere Gruppe. -/
  | pruefung (ueberstelltNiedriger : Bool)
  /-- Z 4: eigenmächtiges Fernbleiben ohne Entschuldigungsgrund. -/
  | fernbleiben
  /-- Z 5: Verbüßung einer Freiheitsstrafe wegen Vorsatztat; `hausarrest`: elektronisch überwacht (Abs 5). -/
  | freiheitsstrafe (hausarrest : Bool)
  /-- Z 6: Tätigkeitsverbot nach § 220b StGB. -/
  | taetigkeitsverbot
  deriving DecidableEq, Repr

/-- § 10 Abs 1, 2 und 5 GehG: Monate, um die das Besoldungsdienstalter nicht wächst (Dauer des Zeitraums). Z 1: Rechtskraft oder Endgültigkeit des
    Beurteilungsergebnisses, Ende mit Versetzung oder Verwendungsänderung: die Dauer ist die Eingabe. Z 2: Wird wegen Nichtablegens überstellt, gilt für
    die neue Gruppe keine Hemmung.
    @key p10/abs1/satz1 @key p10/abs1/z1 @key p10/abs1/z2 @key p10/abs1/z4 @key p10/abs1/z5 @key p10/abs1/z6 @key p10/abs2 @key p10/abs5 -/
def gehemmteMonate (f : Hemmungsfall) (dauer : Nat) : Nat := match f with
  | .pruefung true => 0
  | .freiheitsstrafe true => 0
  | _ => dauer

/-- Befund (alle Fälle): Nur die Überstellung wegen Nichtablegens und der Hausarrest nehmen die Hemmung weg. -/
theorem gehg_hemmung_ausnahmen :
    gehemmteMonate .arbeitserfolg 12 = 12 ∧ gehemmteMonate (.pruefung false) 7 = 7 ∧ gehemmteMonate (.pruefung true) 7 = 0 ∧
    gehemmteMonate .fernbleiben 3 = 3 ∧ gehemmteMonate (.freiheitsstrafe false) 8 = 8 ∧ gehemmteMonate (.freiheitsstrafe true) 8 = 0 ∧
    gehemmteMonate .taetigkeitsverbot 24 = 24 := by decide

/-- § 10 Abs 3 Satz 1 und 2 GehG: Anrechnung des Hemmungszeitraums (nur Z 1 und 2) nach drei aufeinanderfolgenden Jahren tadellosen Verhaltens ohne
    Hemmung nach Z 1, auf Antrag; wirksam mit dem dem Antrag folgenden Monatsersten. `none`: kein Anspruch auf Anrechnung.
    @key p10/abs3/satz1 @key p10/abs3/satz2 -/
def anrechnungHemmung (z1oder2 tadellosDreiJahre keineZ1Hemmung : Bool) (antrag : Option Datum) : Option Datum :=
  match antrag with
  | some a => if z1oder2 && tadellosDreiJahre && keineZ1Hemmung then some (folgemonatserster a) else none
  | none => none

/-- Befund: Ein Antrag am Monatsersten wirkt erst mit dem nächsten Monatsersten (»folgenden«). -/
theorem gehg_anrechnung_hemmung :
    anrechnungHemmung true true true (some ⟨2027, 4, 1⟩) = some ⟨2027, 5, 1⟩ ∧ anrechnungHemmung true true true (some ⟨2027, 4, 30⟩) = some ⟨2027, 5, 1⟩ ∧
    anrechnungHemmung false true true (some ⟨2027, 4, 1⟩) = none ∧ anrechnungHemmung true false true (some ⟨2027, 4, 1⟩) = none ∧
    anrechnungHemmung true true false (some ⟨2027, 4, 1⟩) = none ∧ anrechnungHemmung true true true none = none := by decide

/-- Art des Karenzurlaubs für § 10 Abs 1 Z 3 und Abs 4. -/
inductive Karenzart where
  /-- Karenz nach MSchG oder VKG: keine Hemmung. -/
  | mschgVkg
  /-- Abs 4 Z 1: zur Betreuung eines eigenen, Wahl- oder Pflegekindes oder sonstigen Haushaltskindes, längstens bis zum Beginn der Schulpflicht. -/
  | kindBisSchulpflicht (kind : Bool)
  /-- Abs 4 Z 2: nach § 75c BDG, § 75b RStDG, § 58c LDG 1984 oder § 65c LLDG 1985. -/
  | paragraf75c
  /-- Sonstiger Karenzurlaub. -/
  | sonstiger
  deriving DecidableEq, Repr

/-- § 10 Abs 1 Z 3 und Abs 4 GehG: Gehemmte Monate nach `dauer` Monaten Karenzurlaub. `anrechenbar75a`: Monate, die nach § 75a BDG (oder § 75a RStDG)
    für die Vorrückung wirken (`BDG.Karenzurlaub.vorrueckungMonate`); `wiederangetreten`: Erst mit dem Wiederantritt des Dienstes wird der Zeitraum bei
    den Fällen des Abs 4 zur Hälfte wirksam (gerundet: Hälfte abgerundet, **Lesart**).
    Ob `kind` ‚ein eigenes, ein Wahl- oder Pflegekind oder ein sonstiges Kind im Haushalt‘ ist, ist Eingabe; für eingetragene Partner gilt
    lit c sinngemäß (§ 5).
    @key p10/abs1/z3 @key p10/abs4/satz1 @key p10/abs4/z1/satz1 @key p10/abs4/z1/lita @key p10/abs4/z1/litb @key p10/abs4/z1/litc
    @key p10/abs4/z1/s1 @key p10/abs4/z2/satz1 @key p10/abs4/z2/lita @key p10/abs4/z2/litb @key p10/abs4/z2/litc @key p10/abs4/z2/litd -/
def karenzHemmung (art : Karenzart) (dauer anrechenbar75a : Nat) (wiederangetreten : Bool) : Nat :=
  match art with
  | .mschgVkg => 0
  | .paragraf75c | .kindBisSchulpflicht true =>
    let h := dauer - anrechenbar75a
    if wiederangetreten then h - h / 2 else h
  | .kindBisSchulpflicht false | .sonstiger => dauer - anrechenbar75a

/-- Befund: Vor dem Wiederantritt hemmt der Karenzurlaub voll; nach ihm zählt bei den Fällen des Abs 4 die Hälfte für die Vorrückung; eine Verfügung nach
    § 75a geht vor; MSchG und VKG hemmen nie. -/
theorem gehg_karenz_hemmung :
    karenzHemmung .mschgVkg 12 0 false = 0 ∧ karenzHemmung (.kindBisSchulpflicht true) 11 0 false = 11 ∧
    karenzHemmung (.kindBisSchulpflicht true) 11 0 true = 6 ∧ karenzHemmung .paragraf75c 12 0 true = 6 ∧ karenzHemmung .paragraf75c 12 0 false = 12 ∧
    karenzHemmung (.kindBisSchulpflicht false) 12 0 true = 12 ∧ karenzHemmung .sonstiger 12 0 true = 12 ∧ karenzHemmung .sonstiger 24 10 true = 14 ∧
    karenzHemmung (.kindBisSchulpflicht true) 24 20 true = 2 ∧ karenzHemmung .paragraf75c 24 4 true = 10 := by decide

/-! ## Besoldungsdienstalter und Vordienstzeiten (§ 12) -/

/-- § 12 Abs 2 Satz 1, Z 1, 2, 3 und 4: Welche Zeit ist für sich anzurechnen? Wie bei Vertragsbediensteten (`VBG.Besoldungsdienstalter.Zeitart`, gleicher
    Wortlaut); die Gleichwertigkeit nach Z 1a prüft `gleichwertigBeamte`.
    @key p12/abs2/satz1 @key p12/abs2/z1 @key p12/abs2/z2 @key p12/abs2/z3 @key p12/abs2/z4/satz1 @key p12/abs2/z4/lita @key p12/abs2/z4/litb -/
def anzurechnenBeamte (z : VBG.Besoldungsdienstalter.Zeitart) : Bool := VBG.Besoldungsdienstalter.anzurechnen z

/-- Eine Vortätigkeit für § 12 Abs 2 Z 1a. -/
structure Vortaetigkeit where
  /-- lit a: Der Arbeitsplatz verlangt außerhalb des öffentlichen Dienstes eine gesetzlich geschützte Berufsbezeichnung. -/
  geschuetzteBezeichnung : Bool
  /-- Die Tätigkeit wurde rechtmäßig unter dieser Bezeichnung ausgeübt oder wäre es worden. -/
  unterBezeichnung : Bool
  /-- lit b: Verwendung als Lehrperson. -/
  lehrperson : Bool
  /-- lit b: Lehrkraft an einer öffentlichen Schule oder Privatschule mit Öffentlichkeitsrecht. -/
  lehrkraft : Bool
  /-- lit c: Anteil der früheren Aufgaben an den neuen in Prozent, Vergleich mit dem Arbeitsplatz der ersten sechs Monate. -/
  aufgabenProzent : Nat
  /-- lit c: gleiche Ausbildungsebene erforderlich. -/
  gleicheEbene : Bool

/-- § 12 Abs 2 Z 1a GehG: gleichwertig nach lit a, b oder c. Maßgebend für den Vergleich ist der Arbeitsplatz, mit dem die Beamtin oder der Beamte in den
    ersten sechs Monaten überwiegend betraut ist (Schlussteil; in `aufgabenProzent`). Anders als bei Vertragslehrpersonen schränkt hier keine
    Rechtsprechung lit c ein (`Gehaltsschema.gleichwertigNachLitC`).
    @key p12/abs2/z1a/satz1 @key p12/abs2/z1a/lita @key p12/abs2/z1a/litb @key p12/abs2/z1a/s1 -/
def gleichwertigBeamte (v : Vortaetigkeit) : Bool :=
  (v.geschuetzteBezeichnung && v.unterBezeichnung) || (v.lehrperson && v.lehrkraft) || gleichwertigNachLitC v.aufgabenProzent v.gleicheEbene

/-- Muster: 75 % Übereinstimmung auf gleicher Ebene. -/
def musterVortaetigkeit : Vortaetigkeit :=
  { geschuetzteBezeichnung := false, unterBezeichnung := false, lehrperson := false, lehrkraft := false, aufgabenProzent := 75, gleicheEbene := true }

example : gleichwertigBeamte musterVortaetigkeit = true ∧ gleichwertigBeamte { musterVortaetigkeit with aufgabenProzent := 74 } = false ∧
    gleichwertigBeamte { musterVortaetigkeit with gleicheEbene := false } = false ∧
    gleichwertigBeamte { musterVortaetigkeit with aufgabenProzent := 0, geschuetzteBezeichnung := true, unterBezeichnung := true } = true ∧
    gleichwertigBeamte { musterVortaetigkeit with aufgabenProzent := 0, geschuetzteBezeichnung := true } = false ∧
    gleichwertigBeamte { musterVortaetigkeit with aufgabenProzent := 0, unterBezeichnung := true } = false ∧
    gleichwertigBeamte { musterVortaetigkeit with aufgabenProzent := 0, lehrperson := true, lehrkraft := true } = true ∧
    gleichwertigBeamte { musterVortaetigkeit with aufgabenProzent := 0, lehrperson := true } = false ∧
    gleichwertigBeamte { musterVortaetigkeit with aufgabenProzent := 0, lehrkraft := true } = false := by decide

/-- § 12 Abs 3 Satz 2 und Z 1, 2 und Schlussteil GehG: Nützlich, wenn die Einarbeitung auf dem neuen Arbeitsplatz überwiegend unterbleiben kann oder ein
    erheblich höherer Arbeitserfolg zu erwarten ist; Vergleich mit dem Arbeitsplatz der ersten sechs Monate. Die Deckelung auf zehn Jahre rechnet
    `Gehaltsschema.anrechenbareVordienstMonate`.
    @key p12/abs3/satz2 @key p12/abs3/z1 @key p12/abs3/z2 @key p12/abs3/s1 -/
def nuetzlichBeamte (einarbeitungUnterbleibt erheblichHoehererErfolg : Wertung) : Wertung :=
  VBG.Besoldungsdienstalter.nuetzlich einarbeitungUnterbleibt erheblichHoehererErfolg

/-- Zeit, deren Anrechnung § 12 Abs 4 ausschließen kann. -/
structure Ausschluss where
  /-- Die Zeit wäre nach Abs 2 Z 1 oder 2 zu berücksichtigen. -/
  z1oder2 : Bool
  /-- Aus der Beschäftigung wurde ein Anspruch auf laufende Pensionsleistungen erworben. -/
  pensionsanspruch : Bool
  /-- Diese Pension wurde dem Bund abgetreten. -/
  abgetreten : Bool
  /-- Nach den damals geltenden Vorschriften für die Vorrückung nicht wirksam. -/
  nichtVorrueckungswirksam : Bool
  /-- Nur deshalb nicht voll wirksam, weil unter der halben Vollbeschäftigung. -/
  nurUnterHaelfte : Bool
  /-- Im Zustand der Ämterunfähigkeit zurückgelegt. -/
  aemterunfaehig : Bool

/-- § 12 Abs 4 GehG: Von der Anrechnung ausgeschlossen. Z 1 und 2 nur für Zeiten nach Abs 2 Z 1 und 2; die Einschränkung der Z 2 gilt nicht für Zeiten
    unter der halben Vollbeschäftigung, wohl aber für andere Gründe der Unwirksamkeit (Schlussteil).
    @key p12/abs4/satz1 @key p12/abs4/z1 @key p12/abs4/z2 @key p12/abs4/z3 @key p12/abs4/s1/satz1 @key p12/abs4/s1/satz2 -/
def ausgeschlossenBeamte (z : Ausschluss) : Bool :=
  (z.z1oder2 && z.pensionsanspruch && !z.abgetreten) || (z.z1oder2 && z.nichtVorrueckungswirksam && !z.nurUnterHaelfte) || z.aemterunfaehig

/-- Muster: kein Ausschlussgrund. -/
def musterAusschluss : Ausschluss :=
  { z1oder2 := true, pensionsanspruch := false, abgetreten := false, nichtVorrueckungswirksam := false, nurUnterHaelfte := false, aemterunfaehig := false }

example : ausgeschlossenBeamte musterAusschluss = false ∧ ausgeschlossenBeamte { musterAusschluss with pensionsanspruch := true } = true ∧
    ausgeschlossenBeamte { musterAusschluss with pensionsanspruch := true, abgetreten := true } = false ∧
    ausgeschlossenBeamte { musterAusschluss with pensionsanspruch := true, z1oder2 := false } = false ∧
    ausgeschlossenBeamte { musterAusschluss with nichtVorrueckungswirksam := true } = true ∧
    ausgeschlossenBeamte { musterAusschluss with nichtVorrueckungswirksam := true, nurUnterHaelfte := true } = false ∧
    ausgeschlossenBeamte { musterAusschluss with nichtVorrueckungswirksam := true, z1oder2 := false } = false ∧
    ausgeschlossenBeamte { musterAusschluss with aemterunfaehig := true, z1oder2 := false } = true := by decide

/-- § 12 Abs 5 Satz 1 bis 3 und Abs 6: Anrechnung der Vordienstzeit nach Mitteilung und Nachweis: erst nach nachweislicher Belehrung läuft eine Frist; ohne
    Belehrung keine Antwort. Die Dienstbehörde stellt die Dauer aufgrund der Mitteilung und der Nachweise fest.
    @key p12/abs5/satz2 @key p12/abs5/satz3 -/
def vordienstRechtzeitig (belehrung : Option Datum) (mitteilung nachweis : Datum) : Wertung :=
  match belehrung with
  | none => .offen
  | some b => .ofBool (mitteilungRechtzeitig b mitteilung && nachweisRechtzeitig b nachweis)

/-- Befund: Fehlt die Belehrung, läuft keine Frist; Mitteilung und Nachweis müssen beide rechtzeitig sein. -/
theorem gehg_vordienst_belehrung :
    vordienstRechtzeitig none ⟨2027, 6, 1⟩ ⟨2027, 7, 1⟩ = .offen ∧
    vordienstRechtzeitig (some ⟨2027, 3, 1⟩) ⟨2027, 6, 1⟩ ⟨2028, 3, 1⟩ = .ja ∧
    vordienstRechtzeitig (some ⟨2027, 3, 1⟩) ⟨2027, 6, 2⟩ ⟨2028, 3, 1⟩ = .nein ∧
    vordienstRechtzeitig (some ⟨2027, 3, 1⟩) ⟨2027, 6, 1⟩ ⟨2028, 3, 2⟩ = .nein := by decide +kernel

/-- § 12 Abs 7 Satz 1 und 2 GehG: Jedenfalls anzurechnen nach Abs 2 Z 1a oder Abs 3, was im unmittelbar vorangegangenen Bundes- oder Landesdienstverhältnis
    so angerechnet wurde; bei pauschal bemessenem Besoldungsdienstalter aus der Überleitung nach § 169c gilt im Bundesdienstverhältnis der bisherige Wert
    (`some`).
    @key p12/abs7/satz1 @key p12/abs7/satz2 @key p12/abs8 -/
def uebernahmeVorDienst (unmittelbarVorangegangen dortAngerechnet bund pauschal169c : Bool) (bisher : Nat) : Wertung × Option Nat :=
  (VBG.Besoldungsdienstalter.uebernahmeAusVorDienst unmittelbarVorangegangen dortAngerechnet,
   if bund && unmittelbarVorangegangen && pauschal169c then some bisher else none)

example : uebernahmeVorDienst true true true false 0 = (.ja, none) ∧ uebernahmeVorDienst true false true true 55 = (.offen, some 55) ∧
    uebernahmeVorDienst false true true true 55 = (.offen, none) ∧ uebernahmeVorDienst true true false true 55 = (.ja, none) := by decide

/-! ## Vorbildungsausgleich (§ 12a) -/

/-- Die akademischen Gruppen des § 12a Abs 2; `nichtAkademisch` alle übrigen. -/
inductive Gruppe where
  | a1Master | a1Bachelor | prokuratur | mbo1 | mzo1 | mbo2 | mzo2 | lph | l1 | l2a1 | l2a2 | ph1 | ph2 | ph3
  | universitaetsassistenz | universitaetsdozenz | richterOderStaatsanwalt | pt1 | pf1 | dienstklasseAoderH1 | k1 | k2
  | nichtAkademisch
  deriving DecidableEq, Repr

/-- § 12a Abs 2 Satz 3 und Z 1, 2 GehG: Bereich der Gruppe; `none` für nicht akademische.
    @key p12a/abs2/satz3 @key p12a/abs2/z1/satz1 @key p12a/abs2/z1/lita @key p12a/abs2/z1/litb @key p12a/abs2/z1/litc @key p12a/abs2/z1/litd
    @key p12a/abs2/z1/lite @key p12a/abs2/z1/litf @key p12a/abs2/z1/litg @key p12a/abs2/z1/lith @key p12a/abs2/z1/liti @key p12a/abs2/z2/satz1
    @key p12a/abs2/z2/lita @key p12a/abs2/z2/litb @key p12a/abs2/z2/litc @key p12a/abs2/z2/litd @key p12a/abs2/z2/lite -/
def bereich : Gruppe → Option VBG.Einstufung.Bereich
  | .a1Master | .prokuratur | .mbo1 | .mzo1 | .lph | .l1 | .ph1 | .ph2 | .universitaetsassistenz | .universitaetsdozenz
  | .richterOderStaatsanwalt | .pt1 | .pf1 | .dienstklasseAoderH1 => some .master
  | .a1Bachelor | .l2a1 | .l2a2 | .mbo2 | .mzo2 | .ph3 | .k1 | .k2 => some .bachelor
  | .nichtAkademisch => none

example : ([.a1Master, .prokuratur, .mbo1, .mzo1, .lph, .l1, .ph1, .ph2, .universitaetsassistenz, .universitaetsdozenz, .richterOderStaatsanwalt, .pt1,
    .pf1, .dienstklasseAoderH1, .a1Bachelor, .l2a1, .l2a2, .mbo2, .mzo2, .ph3, .k1, .k2, .nichtAkademisch] : List Gruppe).map bereich =
    List.replicate 14 (some .master) ++ List.replicate 8 (some .bachelor) ++ [none] := by decide

/-- Angaben zum Vorbildungsausgleich. -/
structure Ausgleichsfall where
  gruppe : Gruppe
  abschluss : VBG.Einstufung.Abschluss
  /-- Die abgeschlossenen Studien mit den Monaten, die in ihr Studienfenster fallen. -/
  studien : List VBG.Einstufung.Studium
  /-- § 175 Abs 106 Z 4: Ernennung oder Studienabschluss bis 30. Juni 2022 (Anlass der Bemessung). -/
  anlassBisJuni2022 : Bool
  /-- Antrag auf Anwendung der geltenden Fassung. -/
  antragNeueFassung : Bool

/-- § 12a Abs 1 Satz 1 bis 4, Abs 2 Satz 1, Abs 3 Satz 3 und 4, Abs 4 und 5 GehG: Der Vorbildungsausgleich in Monaten aus dem individuellen
    (`VBG.Einstufung.individuellerAusgleich`, gleicher Wortlaut) und dem festen (`festerAusgleich`), gedeckelt auf fünf Jahre im Master- und drei im
    Bachelor-Bereich. In A 1 ohne abgeschlossene Hochschulbildung kommt der besondere Ausgleich von zwei Jahren nach § 40 Abs 1 dazu, Höchstmaß sieben; nach Abschluss oder
    Überstellung in eine andere Gruppe entfällt er (Abs 2: Die neue Bemessung ergibt dann zwei Jahre weniger).
    Ein bestimmter Anlass bis 30. Juni 2022 ohne Antrag führt auf die frühere Fassung, die nicht modelliert ist: `none`.
    @key p12a/abs1/satz2 @key p12a/abs1/satz3 @key p12a/abs1/satz4 @key p12a/abs2/satz1 @key p12a/abs3/satz3 @key p12a/abs3/satz4
    @key p12a/abs4/satz1 @key p12a/abs4/satz4 @key p12a/abs4/satz7 @key p12a/abs4/z1 @key p12a/abs4/z2/satz1 @key p12a/abs4/z2/lita
    @key p12a/abs4/z2/litb @key p12a/abs4/z3/satz1 @key p12a/abs4/z3/lita @key p12a/abs4/z3/litb @key p12a/abs4/z3/litc
    @key p12a/abs5/satz1 @key p12a/abs5/satz2 @key p12a/abs5/z1/satz1 @key p12a/abs5/z1/lita @key p12a/abs5/z1/litb @key p12a/abs5/z1/litc
    @key p12a/abs5/z2 @key p40/abs1 @key p40/abs2 -/
def vorbildungsausgleich (f : Ausgleichsfall) : Option Nat :=
  if f.anlassBisJuni2022 && !f.antragNeueFassung then none
  else match bereich f.gruppe with
    | none => some 0
    | some b =>
      let allgemein := min (VBG.Einstufung.individuellerAusgleich b f.studien + VBG.Einstufung.festerAusgleich b f.abschluss)
        (VBG.Einstufung.grenze b false)
      let besonderer := (f.gruppe == .a1Master || f.gruppe == .a1Bachelor) && f.abschluss == .keiner
      some (if besonderer then min (allgemein + 24) (VBG.Einstufung.grenze .master true) else allgemein)

/-- Muster: A 1 ohne Abschluss, nach der neuen Fassung. -/
def musterAusgleich : Ausgleichsfall :=
  { gruppe := .a1Master, abschluss := .keiner, studien := [], anlassBisJuni2022 := false, antragNeueFassung := false }

/-- Befund (alle Zweige): In A 1 ohne Abschluss sieben Jahre (fünf fest plus zwei besonders), mit Bachelor nur der allgemeine Ausgleich; in einer anderen
    Master-Gruppe ohne Abschluss fünf; im Bachelor-Bereich drei; nicht akademisch nichts; vor Juli 2022 ohne Antrag keine Antwort. -/
theorem gehg_vorbildungsausgleich :
    vorbildungsausgleich musterAusgleich = some 84 ∧ vorbildungsausgleich { musterAusgleich with gruppe := .prokuratur } = some 60 ∧
    vorbildungsausgleich { musterAusgleich with abschluss := .bachelorUnter240 } = some 24 ∧
    vorbildungsausgleich { musterAusgleich with gruppe := .a1Bachelor } = some 60 ∧
    vorbildungsausgleich { musterAusgleich with gruppe := .l2a1 } = some 36 ∧
    vorbildungsausgleich { musterAusgleich with gruppe := .nichtAkademisch } = some 0 ∧
    vorbildungsausgleich { musterAusgleich with abschluss := .master, studien := [⟨.masterSonstig, 180, 7⟩] } = some 7 ∧
    vorbildungsausgleich { musterAusgleich with gruppe := .l1, abschluss := .bachelorAb240, studien := [⟨.bachelor, 240, 20⟩] } = some 32 ∧
    vorbildungsausgleich { musterAusgleich with gruppe := .l1, abschluss := .bachelorAb240, studien := [⟨.bachelor, 240, 55⟩] } = some 60 ∧
    vorbildungsausgleich { musterAusgleich with gruppe := .l1, abschluss := .bachelorAb240, studien := [⟨.bachelor, 240, 100⟩, ⟨.masterSonstig, 180, 100⟩] } = some 60 ∧
    vorbildungsausgleich { musterAusgleich with anlassBisJuni2022 := true } = none ∧
    vorbildungsausgleich { musterAusgleich with anlassBisJuni2022 := true, antragNeueFassung := true } = some 84 := by decide

/-- § 12a Abs 4a Z 1 bis 5 und Satz 2 GehG: Regelstudiendauer und vorzeitiger Abschluss: dieselben Zahlen wie bei Vertragsbediensteten
    (`VBG.Einstufung.regelstudiendauer`, `studienfensterEnde`).
    @key p12a/abs4a/satz1 @key p12a/abs4a/z1 @key p12a/abs4a/z2 @key p12a/abs4a/z3 @key p12a/abs4a/z4 @key p12a/abs4a/z5/satz1
    @key p12a/abs4a/z5/satz3 -/
def regelstudiendauerBeamte (art : VBG.Einstufung.Studienart) (ects : Nat) : Nat := VBG.Einstufung.regelstudiendauer art ects

/-- § 12a Abs 1 Z 1 bis 3 und Abs 3 Satz 1 GehG: Anlässe, bei denen der Vorbildungsausgleich zu bemessen und jedes Mal vollständig neu zu bemessen ist. -/
inductive Anlass where
  /-- Begründung des Dienstverhältnisses; Abs 2 Satz 1 verlangt die Zugehörigkeit zu einer akademischen Gruppe. -/
  | begruendungDienstverhaeltnis (inAkademischerGruppe : Bool)
  | ueberstellungInAkademischeGruppe
  /-- Abschluss eines Studiums nach Z 1.12 oder 1.12a, wenn schon in einer akademischen Gruppe. -/
  | studienabschluss (inAkademischerGruppe : Bool)
  | anderes
  deriving DecidableEq, Repr

/-- @key p12a/abs1/satz5 @key p12a/abs1/z1 @key p12a/abs1/z2 @key p12a/abs1/z3 @key p12a/abs1/s1/satz1 @key p12a/abs3/satz1 @key p12a/abs3/satz2
    Ist der Vorbildungsausgleich (neu) zu bemessen? Außerhalb der akademischen Gruppen nein (Abs 2 Satz 1). Bei einem anderen Anlass nennt § 12a Abs 1 keine Bemessung. -/
def zuBemessen : Anlass → Wertung
  | .begruendungDienstverhaeltnis true | .ueberstellungInAkademischeGruppe | .studienabschluss true => .ja
  | .begruendungDienstverhaeltnis false | .studienabschluss false => .nein
  | .anderes => .offen

/-- § 12a Abs 2 Satz 2 GehG: Mit der Überstellung in eine nicht akademische Gruppe entfällt ein bemessener Ausgleich
    (`some 0`). In einer akademischen Gruppe ist er neu zu bemessen (Abs 1 Z 2, Abs 3 Satz 1): `none`, zu rechnen mit `vorbildungsausgleich`.
    @key p12a/abs2/satz2 -/
def nachUeberstellung (neu : Gruppe) : Option Nat := if bereich neu = none then some 0 else none

/-- § 12a Abs 1 Schlussteil Satz 2: Überstellung ist die Ernennung in eine andere Besoldungs- oder Verwendungsgruppe.
    @key p12a/abs1/s1/satz2 -/
def istUeberstellungBeamte (bisher neu : Gruppe) : Bool := VBG.Einstufung.istUeberstellung bisher neu

example : istUeberstellungBeamte .a1Master .l1 = true ∧ istUeberstellungBeamte .l1 .l1 = false := by decide

/-- § 12a Abs 6 GehG: Bei gemeinsamer Feststellung mit den Vordienstzeiten gesondert auszuweisen; sonst gesonderter Bescheid.
    @key p12a/abs6/satz1 @key p12a/abs6/satz2 -/
def gesonderterBescheid (gesondertAusgewiesen neuNachAbs1Z2oder3 : Bool) : Bool := !gesondertAusgewiesen || neuNachAbs1Z2oder3

example : zuBemessen (.begruendungDienstverhaeltnis true) = .ja ∧ zuBemessen (.begruendungDienstverhaeltnis false) = .nein ∧ zuBemessen .ueberstellungInAkademischeGruppe = .ja ∧
    zuBemessen (.studienabschluss true) = .ja ∧ zuBemessen (.studienabschluss false) = .nein ∧ zuBemessen .anderes = .offen ∧
    nachUeberstellung .nichtAkademisch = some 0 ∧ nachUeberstellung .k1 = none ∧ gesonderterBescheid true false = false ∧
    gesonderterBescheid false false = true ∧ gesonderterBescheid true true = true := by decide

end AustrianLawLean.GehG.Einstufung
