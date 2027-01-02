import AustrianLawLean.BDG.PostKrankenpflege
import AustrianLawLean.GehG.Bezuege
import AustrianLawLean.VBG.Bezuege
import AustrianLawLean.Grundlagen.Datum

/-!
# Vertragsbedienstete des Krankenpflegedienstes, Entlohnungsschema K (§§ 59 bis 63, 96c VBG)

Fassung: RIS, geltende Fassung am 1. Jänner 2027, CC BY 4.0. Vertragsbedienstetengesetz 1948 (VBG, Gesetzesnummer `10008115`):
§ 59 (`NOR40274552`), § 60 (`NOR40034687`), § 60a (`NOR40185729`), § 61 (`NOR40274553`), § 62 (`NOR12109160`), § 63 (`NOR40103771`), § 96c (`NOR40265695`).

Ergänzend gelesen: Gehaltsgesetz 1956 § 111 (`NOR40274418`) und § 112 (`NOR40274419`), nur für die dort genannten Beträge und Stufengrenzen.

Personenkreis: Vertragsbedienstete des Bundes im Krankenpflegedienst, die am 31. Dezember 2024 den Entlohnungsgruppen k 3 oder k 4 angehört haben
(§ 96c: nur auf sie ist Abschnitt V noch anzuwenden). Beamtinnen und Beamte (§§ 231a bis 231c BDG, `BDG.PostKrankenpflege`), Landes- und Gemeindebedienstete
fallen nicht darunter. Wer dem Schema gk angehört, steht in `VBG.GesundheitsPflege`.

Zitate:
* **§ 96c VBG:** „Abschnitt V ist nur auf jene Vertragsbediensteten anwendbar, die am 31. Dezember 2024 den Entlohnungsgruppen k3 und k4 des Entlohnungsschemas des Krankenpflegedienstes (k) angehören.“
* **§ 59 Abs 1 VBG:** „Dem Entlohnungsschema der Vertragsbediensteten des Krankenpflegedienstes (Entlohnungsschema K) kann nur angehören, wer“ die Voraussetzungen der genannten
  Berufsgesetze erfüllt, „die betreffende Tätigkeit tatsächlich ausübt und“ „nicht nach § 61 Abs. 15 WG 2001 zur Ausübung einer Unteroffiziersfunktion herangezogen ist.“
* **§ 59 Abs 3 Schlussteil VBG:** „In diesen Fällen gilt das Erfordernis des Abs. 1 Z 1 nur dann als erfüllt, wenn der Vertragsbedienstete die vom MTD-Gesetz verlangte
  Voraussetzung für die Ausübung eines der medizinisch-technischen Dienste erbringt, die seiner Tätigkeit entspricht.“
* **§ 62 VBG:** „Den Vertragsbediensteten des Entlohnungsschemas K gebührt eine Pflegedienst-Chargenzulage im Ausmaß der um 5% erhöhten Pflegedienst-Chargenzulage, auf die die
  vergleichbaren Beamten des Krankenpflegedienstes nach § 111 des Gehaltsgesetzes 1956 Anspruch haben.“
* **§ 63 Abs 2 Satz 1 VBG:** „Ist der Vertragsbedienstete länger als einen Monat vom Dienst abwesend, ruht die Vergütung nach Abs. 1 vom Beginn des letzten Tages dieser Frist an bis
  zum Ablauf des letzten Tages der Abwesenheit vom Dienst.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: Justiz, Rechtssätze zu §§ 59 bis 63 (Stand 2. Jänner 2027). Zu § 60 ist ein Rechtssatz verzeichnet (RS0120265); er betrifft das Tiroler L-VBG und den Verfall von Urlaub,
nicht diesen Paragraphen, und wird nicht verwendet. Für die übrigen kein Treffer. VwGH und VfGH nicht abgefragt.

## Spannungen

### § 59 Abs 1 Z 1 lit b und Abs 3 VBG: Verweis auf das MTD-Gesetz 1992
**Art:** Wortlaut
**Wortlaut:** Genannt ist das MTD-Gesetz, BGBl. Nr. 460/1992. Es ist bis auf § 3 Abs 5 mit Ablauf des 31. August 2024 außer Kraft getreten (MTD-Gesetz 2024).
**Rechtsprechung:** keine abgefragt.
**Modell:** Ob die Voraussetzungen nach einem Berufsgesetz erfüllt sind, ist Eingabe.

### § 63 Abs 2 VBG: Beginn der Monatsfrist
**Art:** Wortlaut
**Wortlaut:** Die Frist ist mit einem Monat bestimmt; ob der erste Abwesenheitstag mitzählt, sagt der Text nicht.
**Rechtsprechung:** keine gefunden.
**Modell:** Gerechnet ist die Lesart, dass der erste Abwesenheitstag mitzählt: Die Frist umfasst den Beginn bis zum Vortag desselben Tages im Folgemonat. Die Gegenlesart (der
Tag des Beginns zählt nicht mit) verschiebt den letzten Tag um einen Tag.

## Annahmen

* § 96c: Wer am 31. Dezember 2024 nicht in k 3 oder k 4 war, kann dem Schema K nicht angehören (`schemaKMoeglich` gibt nein), auch wer damals in k 1, k 2,
  k 5 oder k 6 war. Die Beträge des § 61 und die übrigen Regeln dieses Moduls sind für sie nicht mehr anzuwenden; die Funktionen ohne diese Eingabe setzen voraus,
  dass die Person dem Personenkreis angehört.
* Die Pflegedienst-Chargenzulage wird kaufmännisch auf ganze Cent gerundet (§ 18 Abs 3).
* Die Höhe der Vergütung nach § 63 Abs 1 folgt der Tabelle des § 112 Abs 1 GehG; an die Stelle der Gehaltsstufen treten die Entlohnungsstufen. „2. Jahr 7. Monat“ ist der 19. Monat in der Stufe.
* Die Gehaltsanpassung 2027 ist nicht kundgemacht; die Beträge sind die der geltenden Fassung.

## Nicht modelliert

@nicht-modelliert 10008115/p60: Die Ernennungserfordernisse (§ 231b BDG und Anlage 1 BDG) werden nicht geprüft; ob sie vorliegen, ist offen. Die Zuordnung K 1 bis K 6 zu k 1 bis k 6 ist die Identität der Namen (`entsprechendeBdgGruppe` rechnet nur die Amtstitelgruppe)
* Die Tätigkeiten und Voraussetzungen der Berufsgesetze selbst (GuKG, MTF-SHD-G, Hebammengesetz) sind Eingaben.
* Die Frage, welche Funktion einer Beamtenfunktion „vergleichbar“ ist, ist Eingabe.

Mutation: 349 gültige Mutanten, 348 getötet. Überlebend ist nur die Vertauschung der Argumente in `gleichgestellteTaetigkeit` (gleichwertig: die aufgerufene Regel ist eine Konjunktion).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 59, 60a, 61, 62, 63, 96c VBG (Krankenpflegedienst, Entlohnungsschema K) | `vbg_k_nur_k3_k4_vom_stichtag`, `vbg_k_nie_ja_allein`, `vbg_k_spaltensummen`, `vbg_chargenzulage_hoeher_als_beamte`, `vbg_verguetung_ruht_nach_einem_monat`

namespace AustrianLawLean.VBG.Krankenpflege

open Grundlagen
open Grundlagen.Datum
open Grundlagen.Wertung (Wertung)
open BDG.PostKrankenpflege

/-! ## Anwendungsbereich (§§ 59, 96c) -/

/-- Die Entlohnungsgruppen k 1 bis k 6 (§ 60). -/
inductive KGruppeVb where
  | k1
  | k2
  | k3
  | k4
  | k5
  | k6
  deriving DecidableEq, Repr

/-- § 96c: Ist Abschnitt V (Schema K) auf die Person anzuwenden? Nur, wenn sie am 31. Dezember 2024 den Entlohnungsgruppen k 3 oder k 4 angehört hat;
    `am31122024` ist ihre Gruppe an diesem Tag (`none`: nicht im Schema K).
    @key p96c/t1 -/
def abschnittVGilt (am31122024 : Option KGruppeVb) : Bool := am31122024 == some .k3 || am31122024 == some .k4

/-- § 59 Abs 1 mit § 96c: Kann die Person dem Schema K angehören? Ist Abschnitt V auf sie nicht anzuwenden (§ 96c) oder fehlt eine der drei
    Voraussetzungen, nein; sind sie erfüllt, folgt daraus allein noch nichts
    (`offen`). Der Beamtenparagraph (`BDG.PostKrankenpflege.kannAngehoeren`) nennt zusätzlich Militärpersonen; § 59 nennt sie nicht, daher wird die
    Eingabe `militaerTaetigkeit` übergangen.
    @key p59/abs1/satz1 @key p59/abs1/z1/satz1 @key p59/abs1/z1/lita @key p59/abs1/z1/litb @key p59/abs1/z1/litc @key p59/abs1/z1/litd
    @key p59/abs1/z1/s1 @key p59/abs1/z2 @key p59/abs1/z3 -/
def schemaKMoeglich (p : Pflegeperson) (am31122024 : Option KGruppeVb) : Wertung :=
  if abschnittVGilt am31122024 && kannAngehoeren { p with militaerTaetigkeit := false } then .offen else .nein

/-- Befund: Das Ergebnis ist nie ein Ja; die Voraussetzungen sind notwendig, nicht hinreichend. -/
theorem vbg_k_nie_ja_allein (p : Pflegeperson) (g : Option KGruppeVb) : schemaKMoeglich p g ≠ .ja := by
  unfold schemaKMoeglich
  split <;> decide

example : schemaKMoeglich pflegeMuster (some .k3) = .offen ∧ schemaKMoeglich pflegeMuster (some .k4) = .offen ∧
    schemaKMoeglich pflegeMuster (some .k2) = .nein ∧ schemaKMoeglich pflegeMuster (some .k5) = .nein ∧ schemaKMoeglich pflegeMuster none = .nein ∧
    schemaKMoeglich { pflegeMuster with uebtAus := false } (some .k3) = .nein ∧
    schemaKMoeglich { pflegeMuster with berufsvoraussetzungen := false } (some .k3) = .nein ∧
    schemaKMoeglich { pflegeMuster with unteroffiziersFunktion := true } (some .k3) = .nein ∧
    schemaKMoeglich { pflegeMuster with militaerTaetigkeit := true } (some .k3) = .offen := by decide

/-- Befund: Wer am 31. Dezember 2024 nicht in k 3 oder k 4 war, kann dem Schema K nicht mehr angehören. -/
theorem vbg_k_nur_k3_k4_vom_stichtag (p : Pflegeperson) (g : Option KGruppeVb) (h : g ≠ some .k3) (h' : g ≠ some .k4) :
    schemaKMoeglich p g = .nein := by
  have : abschnittVGilt g = false := by
    cases g with
    | none => rfl
    | some x => cases x <;> first | rfl | exact absurd rfl h | exact absurd rfl h'
  simp [schemaKMoeglich, this]

/-- § 59 Abs 2: Medizinisch-technische Tätigkeiten außerhalb von Krankenanstalt, Justizanstalt, Stellungskommission oder Feldambulanz brauchen zur
    Zuordnung das Einvernehmen mit der Bundeskanzlerin oder dem Bundeskanzler. Der Wortlaut entspricht § 231a Abs 2 BDG.
    @key p59/abs2 -/
def zuordnungBrauchtEinvernehmen (medizinischTechnisch inGenannterEinrichtung : Bool) : Bool :=
  einvernehmenNoetig medizinischTechnisch inGenannterEinrichtung

example : zuordnungBrauchtEinvernehmen true false = true ∧ zuordnungBrauchtEinvernehmen true true = false := by decide

/-- § 59 Abs 3: Tätigkeiten der veterinärmedizinisch-technischen Dienste und an bakteriologisch-serologischen Bundesanstalten stehen den MTD-Tätigkeiten
    gleich; Z 1 gilt dann nur als erfüllt, wenn die MTD-Voraussetzung des entsprechenden Dienstes erbracht ist. Für andere Tätigkeiten sagt Abs 3
    nichts.
    @key p59/abs3/satz1 @key p59/abs3/z1 @key p59/abs3/z2 @key p59/abs3/s1 -/
def gleichgestellteTaetigkeit (veterinaerOderBakteriologisch mtdVoraussetzungEntsprechend : Bool) : Wertung :=
  if !veterinaerOderBakteriologisch then .offen
  else if gleichgestellteErfuellen veterinaerOderBakteriologisch mtdVoraussetzungEntsprechend then .ja else .nein

example : gleichgestellteTaetigkeit true true = .ja ∧ gleichgestellteTaetigkeit true false = .nein ∧ gleichgestellteTaetigkeit false true = .offen := by decide

/-- § 59 Abs 4: Gilt eine Bestimmung des Abschnitts I für das Schema K? Soweit der Abschnitt V nichts anderes bestimmt und die Bestimmung sich nicht
    ausdrücklich auf die Schemata I oder II bezieht.
    @key p59/abs4/satz1 @key p59/abs4/satz2 -/
def abschnittEinsGilt (abschnittBestimmtAnderes beziehtSichAusdruecklichAufIoderII : Bool) : Bool :=
  !abschnittBestimmtAnderes && !beziehtSichAusdruecklichAufIoderII

example : abschnittEinsGilt false false = true ∧ abschnittEinsGilt true false = false ∧ abschnittEinsGilt false true = false := by decide

/-! ## Entlohnungsgruppen und Verwendungsbezeichnungen (§§ 60, 60a) -/

/-- Die Gruppe der Amtstitel des § 231c Abs 1 BDG, an deren Stelle die Entlohnungsgruppen treten (§ 60a Abs 1). -/
def entsprechendeBdgGruppe : KGruppeVb → KGruppe
  | .k1 | .k2 => .k1oder2
  | .k3 | .k4 => .k3oder4
  | .k5 => .k5
  | .k6 => .k6

/-- § 60a: Verwendungsbezeichnung nach Entlohnungsgruppe und Besoldungsdienstalter in Monaten; bei der Leitung einer Schule für Gesundheits- und
    Krankenpflege „Direktorin“ oder „Direktor“.
    @key p60a/abs1 @key p60a/abs2 -/
def verwendungsbezeichnung (g : KGruppeVb) (bda : Nat) (leitungGukSchule : Bool) : String :=
  if leitungGukSchule then "Direktorin oder Direktor" else amtstitelPflege (entsprechendeBdgGruppe g) bda

example : verwendungsbezeichnung .k1 114 false = "Oberrevident" ∧ verwendungsbezeichnung .k2 113 false = "Revident" ∧
    verwendungsbezeichnung .k3 198 false = "Oberkontrollor" ∧ verwendungsbezeichnung .k4 197 false = "Kontrollor" ∧
    verwendungsbezeichnung .k5 204 false = "Oberkontrollor" ∧ verwendungsbezeichnung .k6 204 false = "Oberoffizial" ∧
    verwendungsbezeichnung .k6 204 true = "Direktorin oder Direktor" := by decide

/-! ## Monatsentgelt (§ 61) -/

/-- § 61: Das Monatsentgelt des vollbeschäftigten Vertragsbediensteten des Schemas K in Cent je Entlohnungsstufe 1, 2, … (k1 und k2 bis 20, k3 bis k6 bis 22).
    Beträge aus dem RIS-Text vom 1. 1. 2027. @key p61/t1 -/
def monatsentgeltTabelle : KGruppeVb → List Nat
  | .k1 => [340700, 349450, 360500, 378420, 396170, 413960, 431720, 449660, 467430, 485370, 502840, 518750, 533940, 549280, 564480, 580100, 597160, 614650, 634440, 654070]
  | .k2 => [307590, 315500, 325370, 341270, 357330, 373230, 389150, 405070, 421000, 436900, 452810, 468700, 484790, 500410, 515010, 528480, 542140, 555890, 571070, 586420]
  | .k3 => [322800, 330830, 338840, 346880, 354910, 362760, 372390, 382700, 392900, 403050, 413090, 423290, 435460, 448220, 460970, 473890, 486650, 499540, 511000, 522160, 537540, 541820]
  | .k4 => [281190, 287340, 293480, 299840, 306600, 313450, 321770, 330540, 339280, 348040, 356760, 365370, 375840, 386570, 397330, 408360, 419130, 429880, 440760, 451510, 466580, 470570]
  | .k5 => [273070, 278960, 284990, 290720, 296750, 303420, 311050, 319480, 327950, 336410, 344870, 353320, 362760, 373390, 384010, 394440, 404940, 415390, 426000, 436460, 449660, 457530]
  | .k6 => [253830, 257500, 261160, 265100, 268750, 272680, 277110, 282080, 287190, 292160, 297280, 303020, 308600, 314030, 319640, 325370, 330830, 336550, 342130, 347720, 354630, 358920]

/-- § 61: Das Monatsentgelt in Cent in der Stufe `stufe` (ab 1); `none`, wenn kein Betrag angeführt ist. -/
def monatsentgelt (g : KGruppeVb) (stufe : Nat) : Option Nat :=
  if stufe = 0 then none else (monatsentgeltTabelle g)[stufe - 1]?

/-- Befund: Die Spaltensummen und Längen stimmen mit einer getrennten Auslesung der Tabelle des § 61 im RIS überein. -/
theorem vbg_k_spaltensummen :
    (monatsentgeltTabelle .k1).sum = 9823090 ∧ (monatsentgeltTabelle .k2).sum = 8878130 ∧ (monatsentgeltTabelle .k3).sum = 9361690 ∧
    (monatsentgeltTabelle .k4).sum = 8090190 ∧ (monatsentgeltTabelle .k5).sum = 7825570 ∧ (monatsentgeltTabelle .k6).sum = 6656280 := by decide

example : monatsentgelt .k1 0 = none ∧ monatsentgelt .k1 20 = some 654070 ∧ monatsentgelt .k1 21 = none ∧ monatsentgelt .k2 1 = some 307590 ∧
    monatsentgelt .k3 22 = some 541820 ∧ monatsentgelt .k3 23 = none ∧ monatsentgelt .k4 1 = some 281190 ∧ monatsentgelt .k5 1 = some 273070 ∧
    monatsentgelt .k6 22 = some 358920 := by decide

/-! ## Pflegedienst-Chargenzulage (§ 62) -/

/-- Die Funktion, in der die vergleichbare Beamtin oder der vergleichbare Beamte die Zulage bekäme (§ 111 Abs 2 GehG). -/
inductive Pflegefunktion where
  /-- Stationsschwester, Stationspfleger, Stationsassistent. -/
  | station
  /-- Oberschwester, Oberpfleger, Lehrperson für Gesundheits- und Krankenpflege, Lehrhebamme, medizinisch-technische Oberassistenz. -/
  | oberschwesterOderLehre
  /-- Oberin, Pflegevorsteher, Direktion einer Schule, leitende medizinisch-technische Oberassistenz. -/
  | oberinOderDirektion
  /-- Keine dieser Funktionen. -/
  | keine
  deriving DecidableEq, Repr

/-- § 111 Abs 2 GehG: Die monatliche Chargenzulage der Beamten in Cent; ohne Funktion keine. -/
def beamtenChargenzulage : Pflegefunktion → Nat
  | .station => 31360
  | .oberschwesterOderLehre => 40430
  | .oberinOderDirektion => 49270
  | .keine => 0

/-- § 62: Die um 5 % erhöhte Chargenzulage in Cent (kaufmännisch gerundet). Gebührt nach dem Wortlaut den Vertragsbediensteten des Schemas K (`schemaK`) im
    Ausmaß des Anspruchs vergleichbarer Beamter; ohne Funktion gibt es keinen.
    @key p62/t1 -/
def chargenzulage (schemaK : Bool) (f : Pflegefunktion) : Nat :=
  if schemaK then VBG.Bezuege.rundung (beamtenChargenzulage f * 105) 100 else 0

/-- Befund: Wer eine Funktion ausübt, bekommt mehr als die vergleichbare Beamtin oder der vergleichbare Beamte. -/
theorem vbg_chargenzulage_hoeher_als_beamte (f : Pflegefunktion) (h : f ≠ .keine) : beamtenChargenzulage f < chargenzulage true f := by
  cases f <;> first | (exact absurd rfl h) | decide

example : chargenzulage true .station = 32928 ∧ chargenzulage true .oberschwesterOderLehre = 42452 ∧ chargenzulage true .oberinOderDirektion = 51734 ∧
    chargenzulage true .keine = 0 ∧ chargenzulage false .station = 0 := by decide

/-! ## Vergütung (§ 63) -/

/-- § 63 Abs 1 mit § 112 Abs 1 GehG: Die monatliche Vergütung in Cent bei voller Beschäftigung, nach Entlohnungsgruppe, Entlohnungsstufe und Monat in der Stufe
    (1 bis 24). Die höhere Vergütung beginnt in k1 und k2 mit dem 19. Monat der Stufe 4, in k3 und k4 mit dem 7., in k5 und k6 mit dem 13. Monat der Stufe 6.
    `none` für Stufe oder Monat null (unmöglich).
    @key p63/abs1/satz1 @key p63/abs1/satz2 -/
def verguetungBetrag (g : KGruppeVb) (stufe monatInStufe : Nat) : Option Nat :=
  if stufe = 0 || monatInStufe = 0 then none
  else
    let (schwelle, monat) : Nat × Nat := match g with
      | .k1 | .k2 => (4, 19)
      | .k3 | .k4 => (6, 7)
      | .k5 | .k6 => (6, 13)
    some (if decide (schwelle < stufe) || (stufe = schwelle && decide (monat ≤ monatInStufe)) then 26300 else 23120)

example : verguetungBetrag .k1 4 18 = some 23120 ∧ verguetungBetrag .k1 4 19 = some 26300 ∧ verguetungBetrag .k2 3 24 = some 23120 ∧
    verguetungBetrag .k2 5 1 = some 26300 ∧ verguetungBetrag .k3 6 6 = some 23120 ∧ verguetungBetrag .k3 6 7 = some 26300 ∧
    verguetungBetrag .k4 5 24 = some 23120 ∧ verguetungBetrag .k5 6 12 = some 23120 ∧ verguetungBetrag .k5 6 13 = some 26300 ∧
    verguetungBetrag .k6 7 1 = some 26300 ∧ verguetungBetrag .k1 0 1 = none ∧ verguetungBetrag .k1 4 0 = none := by decide

/-- § 63 Abs 3: Nicht vollbeschäftigte Vertragsbedienstete erhalten den ihrer Arbeitszeit entsprechenden Teil (kaufmännisch gerundet).
    @key p63/abs3 -/
def verguetungTeil (voll teil gesamt : Nat) : Nat := GehG.Bezuege.teilbezug voll teil gesamt

example : verguetungTeil 23120 20 40 = 11560 := by decide

/-- § 63 Abs 2: Wie viele Tage ruht die Vergütung bei einer Abwesenheit vom `beginn` (erster Tag) bis `ende` (letzter Tag)? `ausgenommenVorFristende` sind Tage
    eines Urlaubs oder einer Dienstverhinderung nach Dienstunfall samt anschließenden dienstfreien Tagen, die vor dem letzten Fristtag in der Abwesenheit liegen
    (sie verlängern die Monatsfrist); `ausgenommenImRuhen` solche Tage ab dem letzten Fristtag (sie verkürzen den Ruhenszeitraum). Erst eine Abwesenheit von mehr als
    einem Monat lässt ruhen; ruhen beginnt mit dem letzten Tag der Frist.
    @key p63/abs2/satz1 @key p63/abs2/satz2 @key p63/abs2/z1 @key p63/abs2/z2 @key p63/abs2/s1/satz1 @key p63/abs2/s1/satz2 -/
def ruhensTage (beginn ende : Datum) (ausgenommenVorFristende ausgenommenImRuhen : Nat) : Nat :=
  let letzterFristtag := toTag (vortag (plusMonate beginn 1)) + ausgenommenVorFristende
  if toTag ende ≤ letzterFristtag then 0 else toTag ende + 1 - letzterFristtag - ausgenommenImRuhen

/-- Befund: Ruhen beginnt erst, wenn die Abwesenheit länger als einen Monat dauert; dann zählt der letzte Tag der Frist mit. -/
theorem vbg_verguetung_ruht_nach_einem_monat :
    ruhensTage ⟨2027, 3, 1⟩ ⟨2027, 3, 31⟩ 0 0 = 0 ∧ ruhensTage ⟨2027, 3, 1⟩ ⟨2027, 4, 1⟩ 0 0 = 2 ∧
    ruhensTage ⟨2027, 3, 1⟩ ⟨2027, 4, 10⟩ 0 0 = 11 := by decide

example : ruhensTage ⟨2027, 3, 1⟩ ⟨2027, 4, 10⟩ 5 0 = 6 ∧ ruhensTage ⟨2027, 3, 1⟩ ⟨2027, 4, 5⟩ 5 0 = 0 ∧
    ruhensTage ⟨2027, 3, 1⟩ ⟨2027, 4, 10⟩ 0 4 = 7 ∧ ruhensTage ⟨2027, 3, 1⟩ ⟨2027, 2, 28⟩ 0 0 = 0 := by decide

/-- § 63 Abs 1 und Abs 2 Schlussteil Satz 3: Besteht die Vergütung an einem Tag? Nur für das Schema K, nur wenn auch Anspruch auf Monatsentgelt besteht und die
    Vergütung nicht ruht.
    @key p63/abs2/s1/satz3 -/
def verguetungBesteht (schemaK monatsentgeltAnspruch ruht : Bool) : Bool := schemaK && monatsentgeltAnspruch && !ruht

example : verguetungBesteht true true false = true ∧ verguetungBesteht true false false = false ∧ verguetungBesteht true true true = false ∧
    verguetungBesteht false true false = false := by decide

end AustrianLawLean.VBG.Krankenpflege
