import AustrianLawLean.TVG.Genehmigung

/-!
# Tierversuchsgesetz 2012: Straftatbestände, Verweigerung durch Arbeitnehmer und Übergang vom Gesetz 1989 (TVG 2012)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Bundesrecht, geltende Fassung vom 25. Dezember 2026, Tierversuchsgesetz 2012, BGBl. I Nr. 114/2012 (Gesetzesnummer 20008142).
Dokumentnummern: § 39 `NOR40145533`; § 40 `NOR40145534`; § 42 `NOR40145542`; § 28 `NOR40145522`.

## Geltungsbeginn

Das Gesetz gilt seit 1. Jänner 2013 (§ 44 Abs 1) und ersetzt das Tierversuchsgesetz, BGBl. Nr. 501/1989 (§ 44 Abs 2). §§ 39 und 40 stehen in den
Dokumenten von 2012, § 42 in der Fassung ab 11. Juli 2013 (Abs 9 trat mit Ablauf des 10. Juli 2013 außer Kraft).

## Modellierte Bestimmungen

* **§ 39 Abs 1 Z 1 bis 19 und Abs 2 Z 1 bis 7:** jeder Tatbestand ist ein Konstruktor von `Delikt`; die Höchstbeträge stehen in
  `TVG/Genehmigung.lean`.
* **§ 40:** „Die Weigerung einer Arbeitnehmerin oder eines Arbeitnehmers, einen Tierversuch im Sinne dieses Bundesgesetzes durchzuführen,
  stellt keine Pflichtverletzung dar, wenn sich die betreffende Person nicht ausdrücklich zu solchen Arbeitsleistungen verpflichtet hat oder
  mit dem Tierversuch eine Gefahr für die Gesundheit der betreffenden Person verbunden ist.“
* **§ 42 Abs 1 bis 4:** Genehmigungen nach dem Gesetz von 1989 und genehmigungsfreie Projekte: Projektgenehmigungen „behalten bis zum Ablauf
  des 31. Dezember 2017 ihre Gültigkeit“, für länger dauernde Projekte ist „bis zum 1. Jänner 2018 eine Genehmigung gemäß § 26 einzuholen“.
* **§ 42 Abs 5:** „In den Fällen der Abs. 1 bis 4 kommt eine Strafbarkeit nur nach § 39 Abs. 1 Z 1, 3 bis 6, 8, 10, 11, 15 bis 17 sowie
  Abs. 2 Z 2, 4 und 7 in Betracht.“
* **§ 42 Abs 6:** Tätigkeiten, die erst nach dem neuen Gesetz genehmigungspflichtig sind, dürfen „bis zur Entscheidung der zuständigen
  Behörden ohne Genehmigung fortgeführt werden, wenn die jeweiligen Anträge vollständig und korrekt ausgefüllt bis zum 30. Juni 2013 bei
  den zuständigen Behörden eingelangt sind“.

## Lesarten

* **30. Juni 2013:** Der Tag war ein Sonntag. Ob das Einlangen am Montag, 1. Juli, noch genügt, lässt das Modell offen.
* **1. Jänner 2018:** Der Tag ist ein Feiertag. Ob eine Genehmigung vom 2. Jänner 2018 noch „bis zum 1. Jänner 2018“ eingeholt ist, ist
  offen; einen Tag später nicht mehr.
* **§ 42 Abs 5 und Abs 6:** Abs 5 nennt nur die Fälle der Abs 1 bis 4, nicht den Abs 6.
* **§ 42 Abs 2:** Alte Genehmigungen von Projektleitungen bleiben gültig (keine eigene Rechnung).
* **§ 42 Abs 3:** Die Gültigkeit endet mit Ablauf des 31. Dezember 2017; die Übergangsgenehmigung der Projektleitung (Abs 2) bleibt gültig.

## Rechtsprechung

* **VwGH Ra 2020/10/0124, 14. 3. 2022** (ECLI:AT:VWGH:2022:RA2020100124.L02): Tragend: Für die Frage, ob ein Übergangsfall nach
  Abs 4 vorliegt, ist nicht von Belang, ob im Zeitpunkt des Inkrafttretens Bewilligungen nach den §§ 6 und 7 des Gesetzes 1988
  vorlagen; das Projekt durfte deshalb bis 31. Dezember 2017, hier am 27. Juni 2017, ohne Genehmigung fortgeführt werden
  (Rz 20). Als stützendes Argument (Rz 19, ‚Dieses Ergebnis steht auch im Einklang damit‘) hält er fest, dass auf diese
  Übergangsfälle die §§ 16, 18 und 27 nach Maßgabe der Abs 1 und 2 anzuwenden sind, strafbar nach § 39 Abs 1 Z 10, 11 und 17.
  Das Modell führt diese drei Ziffern unter den strafbaren des Abs 5 (`uebergang_projektfall`).

## Befunde

* **Im Übergangsfall sind nur 11 der 19 Ziffern des Abs 1 strafbar (`uebergang_elf_von_neunzehn`)**, darunter nicht die Tötungsmethode (Z 2)
  und nicht der Verstoß gegen § 13 (nichtmenschliche Primaten, Z 7).
* **Die Änderungsanzeige in § 39 Abs 1 Z 19 hat in § 28 Abs 1 keine Entsprechung im Wortlaut.** § 28 Abs 1 verlangt „ein neuer Antrag gemäß
  § 26 Abs. 2“, Z 19 bestraft, wer „die Anzeige von Änderungen gemäß § 28 Abs. 1 unterlässt“. Das Modell führt Z 19 als eigenen Tatbestand und
  liest die Anzeige als den neuen Antrag nicht hinein.

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* § 39 Abs 1 Z 19 spricht von der „Anzeige von Änderungen gemäß § 28 Abs. 1“; § 28 Abs 1 selbst verlangt einen neuen Antrag, keine Anzeige.

## Nicht modelliert

* § 41 (Umsetzungshinweis), § 43 (Verordnungsermächtigungen), § 42 Abs 8 (Zuständigkeit für Berufungen bis 2013), § 45 (Vollziehung).
* Verschulden, Verjährung und Ersatzfreiheitsstrafe nach dem VStG.
-/

-- Modultabelle: §§ 39, 40, 42 TVG 2012 | `uebergang_elf_von_neunzehn`, `uebergang_projektfall`

namespace AustrianLawLean.TVG

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-- Die Tatbestände des § 39 Abs 1 (Z 1 bis 19) und Abs 2 (Z 1 bis 7). -/
inductive Delikt where
  /-- Abs 1 Z 1: unzulässiger Tierversuch entgegen § 4. -/
  | unzulaessigerVersuch
  /-- Z 2: andere als die nach § 7 zulässigen Tötungsmethoden. -/
  | toetungsmethode
  /-- Z 3: Betäubung entgegen § 8. -/
  | betaeubung
  /-- Z 4: erneute Verwendung entgegen § 9. -/
  | erneuteVerwendungEntgegen
  /-- Z 5: Unterlassen der Entscheidung nach § 11 Abs 2. -/
  | ueberlebensentscheidung
  /-- Z 6: gefährdete Arten entgegen § 12. -/
  | gefaehrdeteArt
  /-- Z 7: nichtmenschliche Primaten entgegen § 13. -/
  | primaten
  /-- Z 8: wildlebende Tiere entgegen § 14. -/
  | wildtiere
  /-- Z 9: nicht eigens gezüchtete Tiere entgegen § 15. -/
  | nichtGezuechtet
  /-- Z 10: Tätigkeit ohne Genehmigung nach § 16. -/
  | ohneBetriebsgenehmigung
  /-- Z 11: Anforderungen an Anlagen nach § 18 nicht erfüllt. -/
  | anlagen
  /-- Z 12: geschäftsführendes Organ unterlässt Personalmaßnahmen nach § 19. -/
  | personal
  /-- Z 13: Bestellung der tierärztlichen Betreuung nach § 20 unterlassen. -/
  | tierarzt
  /-- Z 14: Bestellung des Tierschutzgremiums oder der Person für das Tierwohl unterlassen. -/
  | gremium
  /-- Z 15: Tierversuch ohne Genehmigung. -/
  | ohneProjektgenehmigung
  /-- Z 16: Pflege und Unterbringung entgegen § 25 nicht veranlasst. -/
  | pflege
  /-- Z 17: Projektleitung ohne Genehmigung nach § 27 Abs 2. -/
  | projektleiterOhneGenehmigung
  /-- Z 18: Projektleitung entgegen § 27 Abs 3. -/
  | projektleiterPflichten
  /-- Z 19: Anzeige von Änderungen nach § 28 Abs 1 unterlassen (Verwender-Organ). -/
  | aenderungsanzeige
  /-- Abs 2 Z 1: kein Programm für die private Unterbringung. -/
  | keinUnterbringungsprogramm
  /-- Abs 2 Z 2: Änderungsanzeige nach § 16 Abs 4 unterlassen. -/
  | aenderungBetrieb
  /-- Abs 2 Z 3: keine Aufzeichnungen zu den Empfehlungen des Gremiums. -/
  | gremiumAufzeichnungen
  /-- Abs 2 Z 4: Aufzeichnungen nach §§ 22 oder 23. -/
  | tieraufzeichnungen
  /-- Abs 2 Z 5: Kennzeichnungspflicht nach § 24. -/
  | kennzeichnung
  /-- Abs 2 Z 6: Aufbewahrungspflicht nach § 31 Abs 3. -/
  | aufbewahrung
  /-- Abs 2 Z 7: Zutritt oder Informationen verweigert (§ 32 Abs 5). -/
  | zutrittVerweigert
  deriving DecidableEq, Repr

/-- Absatz und Ziffer eines Tatbestands. -/
def Delikt.stelle : Delikt → Nat × Nat
  | .unzulaessigerVersuch => (1, 1) | .toetungsmethode => (1, 2) | .betaeubung => (1, 3) | .erneuteVerwendungEntgegen => (1, 4)
  | .ueberlebensentscheidung => (1, 5) | .gefaehrdeteArt => (1, 6) | .primaten => (1, 7) | .wildtiere => (1, 8)
  | .nichtGezuechtet => (1, 9) | .ohneBetriebsgenehmigung => (1, 10) | .anlagen => (1, 11) | .personal => (1, 12) | .tierarzt => (1, 13)
  | .gremium => (1, 14) | .ohneProjektgenehmigung => (1, 15) | .pflege => (1, 16) | .projektleiterOhneGenehmigung => (1, 17)
  | .projektleiterPflichten => (1, 18) | .aenderungsanzeige => (1, 19) | .keinUnterbringungsprogramm => (2, 1) | .aenderungBetrieb => (2, 2)
  | .gremiumAufzeichnungen => (2, 3) | .tieraufzeichnungen => (2, 4) | .kennzeichnung => (2, 5) | .aufbewahrung => (2, 6)
  | .zutrittVerweigert => (2, 7)

/-- Alle 26 Tatbestände. -/
def Delikt.alle : List Delikt :=
  [.unzulaessigerVersuch, .toetungsmethode, .betaeubung, .erneuteVerwendungEntgegen, .ueberlebensentscheidung, .gefaehrdeteArt, .primaten,
   .wildtiere, .nichtGezuechtet, .ohneBetriebsgenehmigung, .anlagen, .personal, .tierarzt, .gremium, .ohneProjektgenehmigung, .pflege,
   .projektleiterOhneGenehmigung, .projektleiterPflichten, .aenderungsanzeige, .keinUnterbringungsprogramm, .aenderungBetrieb,
   .gremiumAufzeichnungen, .tieraufzeichnungen, .kennzeichnung, .aufbewahrung, .zutrittVerweigert]

/-- Die Täterin oder der Täter: für manche Ziffern nennt § 39 eine Funktion. -/
inductive Funktion where
  | geschaeftsfuehrung
  | projektleitung
  | andere
  deriving DecidableEq, Repr

/-- Kommt die Person als Täterin in Frage? Die Ziffern 12 bis 14, 16 und 19 sowie Abs 2 Z 3 und 6 setzen ein geschäftsführendes Organ voraus,
    die Ziffern 17 und 18 die Projektleitung; für die übrigen prüft das Modell keine
    Funktion. Vorausgesetzt ist, was § 39 sonst verlangt: etwa bei Abs 2 die Stellung als Züchter, Lieferant oder Verwender (Z 1) und bei
    Abs 1 Z 19 das Organ eines Verwenders. -/
def taeterKommtInFrage (d : Delikt) (f : Funktion) : Bool :=
  match d with
  | .personal | .tierarzt | .gremium | .pflege | .aenderungsanzeige | .gremiumAufzeichnungen | .aufbewahrung => f == .geschaeftsfuehrung
  | .projektleiterOhneGenehmigung | .projektleiterPflichten => f == .projektleitung
  | _ => true

/-- Der Höchstbetrag in Cent für die Tat am `stichtag`; vor dem 1. Jänner 2013 nicht dieses Gesetz (`none`). -/
def hoechststrafe (d : Delikt) (stichtag : Datum) (vorsatz wiederholt : Bool) : Option Nat :=
  if d.stelle.1 == 1 then hoechststrafeAbs1Am stichtag vorsatz wiederholt
  else hoechststrafeAbs2Am stichtag vorsatz wiederholt

/-- § 42 Abs 5: kommt in den Übergangsfällen der Abs 1 bis 4 eine Strafbarkeit nach diesem Tatbestand in Betracht? -/
def strafbarImUebergangsfall (d : Delikt) : Bool :=
  match d.stelle with
  | (1, z) => z == 1 || (3 ≤ z && z ≤ 6) || z == 8 || z == 10 || z == 11 || (15 ≤ z && z ≤ 17)
  | (_, z) => z == 2 || z == 4 || z == 7

/-- § 40: ist die Weigerung einer Arbeitnehmerin oder eines Arbeitnehmers, einen Tierversuch durchzuführen, eine Pflichtverletzung? Ohne
    ausdrückliche Verpflichtung oder bei Gesundheitsgefahr nicht; sonst sagt § 40 nichts (`offen`). -/
def weigerungPflichtverletzung (ausdruecklichVerpflichtet gesundheitsgefahr : Bool) : Wertung :=
  if !ausdruecklichVerpflichtet || gesundheitsgefahr then .nein else .offen

/-- Ist ein Antrag, der am `eingang` eingelangt ist, rechtzeitig nach § 42 Abs 1 und 6 (bis 30. Juni 2013, ein Sonntag)? -/
def uebergangsantragRechtzeitig (eingang : Datum) : Wertung :=
  if Datum.le eingang ⟨2013, 6, 30⟩ then .ja
  else if eingang == ⟨2013, 7, 1⟩ then .offen
  else .nein

/-- § 42 Abs 3 und 4: darf ein Projekt mit Genehmigung nach § 8 des Gesetzes 1989 (oder genehmigungsfrei nach § 9) am `tag` ohne neue
    Genehmigung weitergeführt werden? Nur bis 31. Dezember 2017 (einschließlich). `alteGenehmigungBesteht`: die Genehmigung nach
    § 8 war nicht widerrufen oder weggefallen, oder das Projekt war genehmigungsfrei (Abs 4). `befristetBis`: eine eigene, frühere
    Befristung der Genehmigung; ist sie abgelaufen, ist offen, ob „behalten bis zum Ablauf des 31. Dezember 2017 ihre Gültigkeit“
    sie verlängert. Vor dem 1. Jänner 2013 galt noch das Gesetz von 1989: `offen`. -/
def altesProjektFortfuehrbar (tag : Datum) (alteGenehmigungBesteht : Bool) (befristetBis : Option Datum) : Wertung :=
  if Datum.lt tag ⟨2013, 1, 1⟩ then .offen
  else if !Datum.le tag ⟨2017, 12, 31⟩ then .nein
  else if !alteGenehmigungBesteht then .nein
  else if befristetBis.any (fun b => Datum.lt b tag) then .offen
  else .ja

/-- § 42 Abs 3 Z 2: war die Genehmigung nach § 26 für ein länger dauerndes Projekt rechtzeitig eingeholt? -/
def neueGenehmigungRechtzeitig (genehmigt : Datum) : Wertung :=
  if Datum.le genehmigt ⟨2018, 1, 1⟩ then .ja
  else if genehmigt == ⟨2018, 1, 2⟩ then .offen
  else .nein

/-- § 42 Abs 1 und 6: darf die Tätigkeit ohne neue Genehmigung fortgeführt werden? `altfall` heißt: nach den §§ 6 oder 15a Abs 2 des
    Gesetzes 1989 genehmigt (Abs 1) oder damals genehmigungsfrei (Abs 6). Dazu muss der Antrag vollständig und korrekt ausgefüllt und
    rechtzeitig eingelangt sein; es gilt bis zur Entscheidung der Behörde. -/
def fortfuehrungBisEntscheidung (altfall : Bool) (eingang : Datum) (vollstaendigKorrekt behoerdeEntschieden : Bool) : Wertung :=
  und (uebergangsantragRechtzeitig eingang) (ofBool (altfall && vollstaendigKorrekt && !behoerdeEntschieden))

/-! ## Sätze -/

/-- In den Übergangsfällen der Abs 1 bis 4 sind genau 11 der 19 Ziffern des Abs 1 und 3 der 7 Ziffern des Abs 2 strafbar. -/
theorem uebergang_elf_von_neunzehn :
    (Delikt.alle.filter (fun d => d.stelle.1 == 1 && strafbarImUebergangsfall d)).length = 11 ∧
    (Delikt.alle.filter (fun d => d.stelle.1 == 2 && strafbarImUebergangsfall d)).length = 3 := by decide

/-- VwGH Ra 2020/10/0124: auch in den Übergangsfällen bleiben die Verstöße gegen §§ 16, 18 und 27 (Z 10, 11, 17) strafbar. -/
theorem uebergang_projektfall :
    strafbarImUebergangsfall .ohneBetriebsgenehmigung = true ∧ strafbarImUebergangsfall .anlagen = true ∧
    strafbarImUebergangsfall .projektleiterOhneGenehmigung = true := by decide

/-- Ohne ausdrückliche Verpflichtung ist die Weigerung nie eine Pflichtverletzung. -/
theorem weigerung_ohne_verpflichtung (g : Bool) : weigerungPflichtverletzung false g = .nein := by rfl

/-- Die Höchstbeträge des Abs 2 sind halb so hoch wie die des Abs 1, für jede Tat ab 2013. -/
theorem abs2_halb_abs1 (v w : Bool) : 2 * hoechststrafeAbs2 v w = hoechststrafeAbs1 v w := by
  cases v <;> cases w <;> rfl

/-! ## Beispiele -/

example : Delikt.alle.length = 26 := by decide
example : weigerungPflichtverletzung false false = .nein := weigerung_ohne_verpflichtung false
example : weigerungPflichtverletzung true true = .nein ∧ weigerungPflichtverletzung true false = .offen := by decide
example : hoechststrafe .unzulaessigerVersuch ⟨2026, 1, 1⟩ true false = some 1000000 := by decide
example : hoechststrafe .zutrittVerweigert ⟨2026, 1, 1⟩ false true = some 500000 := by decide
example : hoechststrafe .kennzeichnung ⟨2012, 12, 31⟩ true false = none := by decide
example : 2 * hoechststrafeAbs2 true true = hoechststrafeAbs1 true true := abs2_halb_abs1 true true
example : strafbarImUebergangsfall .toetungsmethode = false ∧ strafbarImUebergangsfall .primaten = false := by decide
example : strafbarImUebergangsfall .keinUnterbringungsprogramm = false ∧ strafbarImUebergangsfall .tieraufzeichnungen = true := by decide
example : taeterKommtInFrage .gremium .andere = false ∧ taeterKommtInFrage .gremium .geschaeftsfuehrung = true := by decide
example : taeterKommtInFrage .projektleiterPflichten .geschaeftsfuehrung = false ∧ taeterKommtInFrage .toetungsmethode .andere = true := by decide
example : uebergangsantragRechtzeitig ⟨2013, 6, 30⟩ = .ja ∧ uebergangsantragRechtzeitig ⟨2013, 7, 1⟩ = .offen ∧
    uebergangsantragRechtzeitig ⟨2013, 7, 2⟩ = .nein := by decide
example : altesProjektFortfuehrbar ⟨2012, 12, 31⟩ true none = .offen ∧ altesProjektFortfuehrbar ⟨2013, 1, 1⟩ true none = .ja := by decide
example : altesProjektFortfuehrbar ⟨2017, 12, 31⟩ true none = .ja ∧ altesProjektFortfuehrbar ⟨2018, 1, 1⟩ true none = .nein := by decide
example : altesProjektFortfuehrbar ⟨2015, 1, 1⟩ false none = .nein ∧ altesProjektFortfuehrbar ⟨2018, 1, 1⟩ false none = .nein := by decide
example : altesProjektFortfuehrbar ⟨2015, 6, 30⟩ true (some ⟨2015, 6, 30⟩) = .ja ∧
    altesProjektFortfuehrbar ⟨2015, 7, 1⟩ true (some ⟨2015, 6, 30⟩) = .offen ∧
    altesProjektFortfuehrbar ⟨2018, 1, 1⟩ true (some ⟨2015, 6, 30⟩) = .nein ∧
    altesProjektFortfuehrbar ⟨2015, 7, 1⟩ false (some ⟨2015, 6, 30⟩) = .nein := by decide
example : neueGenehmigungRechtzeitig ⟨2018, 1, 1⟩ = .ja ∧ neueGenehmigungRechtzeitig ⟨2018, 1, 2⟩ = .offen ∧
    neueGenehmigungRechtzeitig ⟨2018, 1, 3⟩ = .nein := by decide
example : fortfuehrungBisEntscheidung true ⟨2013, 6, 1⟩ true false = .ja ∧ fortfuehrungBisEntscheidung true ⟨2013, 6, 1⟩ true true = .nein ∧
    fortfuehrungBisEntscheidung true ⟨2013, 6, 1⟩ false false = .nein := by decide
example : fortfuehrungBisEntscheidung false ⟨2013, 6, 1⟩ true false = .nein := by decide

end AustrianLawLean.TVG
