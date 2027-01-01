import AustrianLawLean.Grundlagen.Datum

/-!
# Bundesbeamte: Arbeitsplatz, Telearbeit, Nebentätigkeit, Ressortwechsel, Dienstzuteilung und Entsendung (§§ 36 bis 39b, 42, 42a BDG 1979)

Fassung: Gesetzesnummer `10008470`. RIS, geltende Fassung am 1. Jänner 2027, CC BY 4.0. Beamten-Dienstrechtsgesetz 1979 (BDG 1979):
§ 36 (`NOR40030911`), § 36a (`NOR40270939`), § 37 (`NOR40274163`), § 38a (`NOR40088935`), § 39 (`NOR12098848`),
§ 39a (`NOR40250338`), § 39b (`NOR40241064`), § 42 (`NOR40133716`), § 42a (`NOR12108699`).

Geltung: Alle Funktionen geben den am 1. Jänner 2027 geltenden Text wieder; frühere Fassungen sind nicht Gegenstand. Personenkreis:
Beamtinnen und Beamte des Bundes, nicht Vertragsbedienstete, Landes- und Gemeindebeamte oder Richterinnen und Richter.

Zitate:
* **§ 36a Abs 3 BDG:** „Telearbeit kann höchstens für die Dauer eines Jahres angeordnet werden. Verlängerungen um jeweils
  höchstens ein Jahr sind zulässig.“
* **§ 39 Abs 2 BDG:** „Eine Dienstzuteilung ist nur aus dienstlichen Gründen zulässig. Sie darf ohne schriftliche Zustimmung
  des Beamten höchstens für die Dauer von insgesamt 90 Tagen in einem Kalenderjahr ausgesprochen werden.“
* **§ 39b Abs 3 BDG:** „Dienstzuteilungen nach § 39 Abs. 2 und Entsendungen nach Abs. 1 dürfen ohne schriftliche Zustimmung der
  Beamtin oder des Beamten zusammen höchstens für die Dauer von insgesamt 90 Tagen in einem Kalenderjahr ausgesprochen werden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt (VwGH, Rechtssätze, je die ersten zehn Treffer gesehen): `ris.py judikatur "BDG 1979 §39" --gericht Vwgh` (121 Treffer),
`… §38a` (7 Treffer), `… §36a` (4 Treffer). Zu §§ 36, 37, 39a, 39b, 42 und 42a wurde nicht abgefragt.
* **VwGH Ra 2023/12/0082 (ECLI:AT:VWGH:2026:RA2023120082.L03):** »Bei einer Dienstzuteilung handelt es sich um eine mit Weisung vorgenommene Personalmaßnahme.«
  Das Modell prüft nur die Voraussetzungen, nicht den Rechtsschutz (Feststellungsverfahren).
* **VwGH Ra 2016/12/0073 (ECLI:AT:VWGH:2016:RA2016120073.L01):** »eine kraft Gesetzes eintretende (arg.: gilt ... als verfügt) Versetzung vor, ohne dass hiezu die Erlassung eines Rechtsgestaltungsbescheides im Verständnis des § 38 Abs. 7 erster Halbsatz BDG 1979 erforderlich wäre« (zu § 38a Abs 2). Das Modell gibt deshalb den Eintritt der Versetzung als Rechtsfolge des Gesetzes aus.

## Spannungen

### § 38a Abs 4 BDG: „von dem Monat“ statt Monatserster
**Art:** Wortlaut
**Wortlaut:** Abs 1 nennt „Wirksamkeit von dem Monatsersten“, Abs 4 für den Rechnungshof „von dem Monat“.
**Rechtsprechung:** dazu nichts gefunden (Abfrage oben, nur Rechtssätze). **Modell:** liest Abs 4 wie Abs 1 als Monatsersten.

### § 39b Abs 3 BDG: keine Ausnahme wie in § 39 Abs 3
**Art:** Wortlaut
**Wortlaut:** § 39 Abs 3 lässt längere Dienstzuteilungen ohne Zustimmung in zwei Fällen zu; § 39b Abs 3 setzt für
Dienstzuteilungen und Entsendungen zusammen 90 Tage und nennt keine Ausnahme, während § 39b Abs 2 die Bestimmungen über die
Dienstzuteilung für anwendbar erklärt. **Rechtsprechung:** nicht abgefragt. **Modell:** über 90 Tage mit Entsendungstagen und ohne
Zustimmung ist das Ergebnis offen, wenn ein Fall des § 39 Abs 3 vorliegt, sonst unzulässig.

## Befunde

* **Gemeinsame 90 Tage:** Dienstzuteilungen und Entsendungen des Bundesheeres zählen ohne Zustimmung zusammen (`bdg_zusammen_90_tage`).
* **Ressortwechsel auf Wunsch:** Eine angeforderte Dienstzuteilung über drei Monate braucht die Zustimmung des abgebenden Ressorts
  (`bdg_laengere_zuteilung_nur_mit_zustimmung`).
* **Verwandte:** Bis zum dritten Grad der Seitenlinie darf der eine den anderen nicht kontrollieren (`bdg_vetter_nicht_erfasst`).

## Annahmen

* „auf den Ablauf von drei Monaten nach Einlangen der Anforderung folgt“: Der Ablauf wird mit der Monatsaddition gerechnet
  (`Datum.plusMonate`), danach der nächste Monatserste (auch wenn der Ablauf selbst auf einen Monatsersten fällt).
* Die Dauer der Dienstzuteilung wird in Tagen je Kalenderjahr gezählt; „insgesamt“ schließt frühere Zuteilungen desselben Jahres ein.
* „Dienstliche Gründe“, „auf andere Weise nicht aufrechterhalten“ und die Interessen sind Feststellungen des Aufrufers.
* Eingetragene Partnerinnen und Partner nennt § 42 Abs 2 nicht; § 1a BDG wendet ihn auf sie sinngemäß an, also wie bei Verheirateten.

## Nicht modelliert

* Rücksichtnahmen ohne Rechtsfolge (§ 39 Abs 4), Inhalt der Telearbeitsanordnung (§ 36a Abs 2) und die Höhe der
  Aufwandsentschädigung nach § 20 GehG.
* Unionsrecht und Verfassungsbestimmungen (§ 42a ist nicht an Art. 45 AEUV geprüft).

@nicht-modelliert p39b/abs4: Zuwendungen Dritter sind bei der Entsendung nach Abs 4 immer abzuführen; die Folge hängt an keiner weiteren Voraussetzung

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 36 bis 39b, 42, 42a BDG (Arbeitsplatz, Telearbeit, Nebentätigkeit, Ressortwechsel, Dienstzuteilung, Entsendung, Verwendungsbeschränkungen), VwGH Ra 2023/12/0082, Ra 2016/12/0073 | `bdg_zusammen_90_tage`, `bdg_laengere_zuteilung_nur_mit_zustimmung`, `bdg_vetter_nicht_erfasst`, `bdg_ohne_zustimmung_keine_telearbeit`

namespace AustrianLawLean.BDG.Zuteilung

open AustrianLawLean.Grundlagen

/-- Ergebnis einer Zulässigkeitsprüfung. -/
inductive Zulaessigkeit where
  /-- Nach dieser Bestimmung zulässig. -/
  | zulaessig
  /-- Nach dieser Bestimmung unzulässig. -/
  | unzulaessig
  /-- Der Text entscheidet es nicht. -/
  | offen
  deriving DecidableEq, Repr

/-! ## Arbeitsplatz (§ 36 BDG)

@nicht-modelliert p36/abs1: Betrauung mit einem Arbeitsplatz ist eine Organisationspflicht ohne Zahl oder Frist; ein Anspruch auf einen bestimmten Arbeitsplatz folgt daraus nicht
@nicht-modelliert p36/abs2/satz1: Vorgabe an die Geschäftseinteilung (volle Normalarbeitskraft), keine Rechtsfolge für die einzelne Person
@nicht-modelliert p36/abs2/satz2: Vorgabe an die Geschäftseinteilung (gleichwertige Aufgaben), keine Rechtsfolge für die einzelne Person
-/

/-- § 36 Abs 3: Aufgaben einer höheren Gruppe oder Leitungsfunktion dürfen nur übertragen werden, wenn Zustimmung, Eignung und Fehlen
    geeigneter entsprechend eingestufter Beamter zusammenkommen.
    @key p36/abs3 -/
def hoehereAufgaben (zustimmung eignung eingestufteNichtVerfuegbar : Bool) : Zulaessigkeit :=
  if zustimmung && eignung && eingestufteNichtVerfuegbar then .zulaessig else .unzulaessig

/-- § 36 Abs 4: Ob der Beamte vorübergehend fremde Aufgaben besorgen muss. Ist es nicht im Interesse des Dienstes notwendig, sagt
    Abs 4 nichts.
    @key p36/abs4 -/
def fremdeAufgabenPflicht (voruebergehend imDienstinteresseNotwendig : Bool) : Option Bool :=
  if voruebergehend && imDienstinteresseNotwendig then some true else none

example : hoehereAufgaben true true true = .zulaessig ∧ hoehereAufgaben false true true = .unzulaessig ∧
    hoehereAufgaben true false true = .unzulaessig ∧ hoehereAufgaben true true false = .unzulaessig ∧
    fremdeAufgabenPflicht true true = some true ∧ fremdeAufgabenPflicht true false = none ∧ fremdeAufgabenPflicht false true = none := by
  decide

/-! ## Telearbeit (§ 36a BDG)

@nicht-modelliert p36a/abs2/satz1: Einleitung der Liste zum Inhalt der Anordnung; nur Inhaltsvorgaben
@nicht-modelliert p36a/abs2/z1: Inhalt der Anordnung (Arbeitserfolg); keine Rechtsfolge bei Fehlen bestimmt
@nicht-modelliert p36a/abs2/z2: Inhalt der Anordnung (Abläufe und Kommunikation); Verstoß wirkt über den Widerruf (Abs 6 Z 2)
@nicht-modelliert p36a/abs2/z3: Inhalt der Anordnung (Erreichbarkeit); Verstoß wirkt über den Widerruf (Abs 6 Z 2)
@nicht-modelliert p36a/abs2/z4: Inhalt der Anordnung (Anwesenheit); Verstoß wirkt über den Widerruf (Abs 6 Z 2)
@nicht-modelliert p36a/abs2/z5: Inhalt der Anordnung (Ausstattung); die Höhe ist keine Zahl des Gesetzes
-/

/-- Angaben zur Anordnung von Telearbeit (§ 36a Abs 1, 7 BDG). -/
structure Telearbeit where
  /-- Die Beamtin oder der Beamte stimmt zu. -/
  zustimmung : Bool
  /-- Dienstliche oder sonstige öffentliche Interessen stehen entgegen. -/
  interessenEntgegen : Bool
  /-- Die Aufgaben sollen regelmäßig zu Hause oder an einer selbst gewählten Örtlichkeit erledigt werden. -/
  regelmaessig : Bool
  /-- Anlassbezogen, für bestimmte Aufgaben und tageweise (Abs 7); dann kann von der Regelmäßigkeit abgewichen werden. -/
  anlassbezogenTageweise : Bool
  /-- Z 1: bewährt in Arbeitserfolg, Einsatzbereitschaft und selbständigem Arbeiten. -/
  bewaehrt : Bool
  /-- Z 2: Der Arbeitserfolg ist ergebnisorientiert kontrollierbar. -/
  erfolgKontrollierbar : Bool
  /-- Z 3: Verpflichtung zu den Vorkehrungen für Datensicherheit und Geheimhaltung. -/
  datensicherheitZugesagt : Bool

/-- § 36a Abs 1 und 7: Darf Telearbeit angeordnet werden („kann“, also keine Pflicht)? Abs 7 lässt von der Regelmäßigkeit abweichen.
    @key p36a/abs1/satz1 @key p36a/abs1/z1 @key p36a/abs1/z2 @key p36a/abs1/z3 @key p36a/abs7 -/
def telearbeitAnordenbar (t : Telearbeit) : Zulaessigkeit :=
  if !t.zustimmung || t.interessenEntgegen || !t.bewaehrt || !t.erfolgKontrollierbar || !t.datensicherheitZugesagt then .unzulaessig
  else if t.regelmaessig || t.anlassbezogenTageweise then .zulaessig
  else .unzulaessig

/-- Muster: alle Voraussetzungen erfüllt, regelmäßig. -/
def telearbeitMuster : Telearbeit :=
  { zustimmung := true, interessenEntgegen := false, regelmaessig := true, anlassbezogenTageweise := false, bewaehrt := true,
    erfolgKontrollierbar := true, datensicherheitZugesagt := true }

/-- Befund: Ohne Zustimmung darf keine Telearbeit angeordnet werden. -/
theorem bdg_ohne_zustimmung_keine_telearbeit (t : Telearbeit) (h : t.zustimmung = false) : telearbeitAnordenbar t = .unzulaessig := by
  simp [telearbeitAnordenbar, h]

example : telearbeitAnordenbar telearbeitMuster = .zulaessig ∧
    telearbeitAnordenbar { telearbeitMuster with interessenEntgegen := true } = .unzulaessig ∧
    telearbeitAnordenbar { telearbeitMuster with bewaehrt := false } = .unzulaessig ∧
    telearbeitAnordenbar { telearbeitMuster with erfolgKontrollierbar := false } = .unzulaessig ∧
    telearbeitAnordenbar { telearbeitMuster with datensicherheitZugesagt := false } = .unzulaessig ∧
    telearbeitAnordenbar { telearbeitMuster with regelmaessig := false } = .unzulaessig ∧
    telearbeitAnordenbar { telearbeitMuster with regelmaessig := false, anlassbezogenTageweise := true } = .zulaessig := by
  decide

/-- § 36a Abs 3: Dauer einer Anordnung oder Verlängerung in Monaten; höchstens ein Jahr.
    @key p36a/abs3/satz1 @key p36a/abs3/satz2 -/
def telearbeitDauerZulaessig (monate : Nat) : Bool := decide (monate ≤ 12)

/-- § 36a Abs 3a: Wird trotz Anregung und Zustimmung nichts angeordnet, ist schriftlich zu begründen.
    @key p36a/abs3a -/
def ablehnungSchriftlichZuBegruenden (angeregt zustimmung angeordnet : Bool) : Bool := angeregt && zustimmung && !angeordnet

/-- § 36a Abs 4 und 5: Wer die Ausstattung stellt; mit Zustimmung (ohne entgegenstehende Interessen) darf abgewichen werden, dann
    gebührt eine Aufwandsentschädigung. -/
inductive Ausstattung where
  /-- Der Bund stellt Ausstattung und Arbeitsmittel zur Verfügung. -/
  | bundStellt
  /-- Eigene Ausstattung der Beamtin oder des Beamten mit Aufwandsentschädigung nach § 20 GehG. -/
  | eigeneMitAufwandsentschaedigung
  deriving DecidableEq, Repr

/-- § 36a Abs 4 und 5.
    @key p36a/abs4/satz1 @key p36a/abs4/satz2 @key p36a/abs5 -/
def ausstattung (zustimmungEigene interessenEntgegen : Bool) : Ausstattung :=
  if zustimmungEigene && !interessenEntgegen then .eigeneMitAufwandsentschaedigung else .bundStellt

/-- § 36a Abs 6: Gründe für den Widerruf der Anordnung. -/
inductive Widerrufsgrund where
  /-- Z 1: Eine Voraussetzung nach Abs 1 besteht nicht mehr. -/
  | voraussetzungEntfallen
  /-- Z 2: Wiederholte Verletzung von Pflichten aus Abs 1 Z 3 oder Abs 2 Z 2 bis 5. -/
  | wiederholtePflichtverletzung
  /-- Z 3: Wiederholt nicht den zu erwartenden Arbeitserfolg erbracht. -/
  | wiederholtOhneArbeitserfolg
  /-- Z 4: Zustimmung zur Telearbeit zurückgezogen. -/
  | zustimmungZurueckgezogen
  /-- Z 5: Zustimmung zur eigenen Ausstattung zurückgezogen. -/
  | zustimmungAusstattungZurueckgezogen
  deriving DecidableEq, Repr

/-- § 36a Abs 6: Liegt ein Grund vor, ist die Anordnung zu widerrufen („ist zu widerrufen“).
    @key p36a/abs6/satz1 @key p36a/abs6/z1 @key p36a/abs6/z2 @key p36a/abs6/z3 @key p36a/abs6/z4 @key p36a/abs6/z5 -/
def telearbeitZuWiderrufen (gruende : List Widerrufsgrund) : Bool := !gruende.isEmpty

example : telearbeitDauerZulaessig 12 = true ∧ telearbeitDauerZulaessig 13 = false ∧
    ablehnungSchriftlichZuBegruenden true true false = true ∧ ablehnungSchriftlichZuBegruenden true true true = false ∧
    ablehnungSchriftlichZuBegruenden false true false = false ∧ ablehnungSchriftlichZuBegruenden true false false = false ∧
    ausstattung true false = .eigeneMitAufwandsentschaedigung ∧ ausstattung true true = .bundStellt ∧ ausstattung false false = .bundStellt ∧
    telearbeitZuWiderrufen [.wiederholtOhneArbeitserfolg] = true ∧ telearbeitZuWiderrufen [] = false := by
  decide

/-! ## Nebentätigkeit (§ 37 BDG) -/

/-- Ergebnis zur Genehmigungspflicht einer Nebentätigkeit (§ 37 Abs 3). -/
inductive Nebentaetigkeitsfolge where
  /-- Abs 3 trifft den Fall nicht; ob sie sonst zulässig ist, entscheidet § 37 nicht. -/
  | keineGenehmigungNachAbs3
  /-- Nur mit Genehmigung der obersten Dienstbehörde. -/
  | genehmigungErforderlich
  /-- Genehmigung zu versagen, weil sie dem Grund der Maßnahme widerstreitet. -/
  | genehmigungZuVersagen
  deriving DecidableEq, Repr

/-- § 37 Abs 1 und 2: Liegt eine Nebentätigkeit vor? Entweder eine weitere Tätigkeit für den Bund in einem anderen Wirkungskreis ohne
    unmittelbaren Zusammenhang mit den dienstlichen Aufgaben, oder eine Organfunktion in einer juristischen Person mit Bundesanteil auf
    Veranlassung der Dienstbehörde.
    @key p37/abs1 @key p37/abs2 -/
def istNebentaetigkeit (weitereTaetigkeitFuerBund ohneZusammenhang organfunktionMitBundesanteil aufVeranlassungDienstbehoerde : Bool) : Bool :=
  (weitereTaetigkeitFuerBund && ohneZusammenhang) || (organfunktionMitBundesanteil && aufVeranlassungDienstbehoerde)

/-- § 37 Abs 3: Beamte mit nach §§ 50a, 50b, 50e, 50f oder 50g herabgesetzter Wochendienstzeit oder mit Teilzeit nach MSchG oder VKG.
    @key p37/abs3/satz1 @key p37/abs3/z1 @key p37/abs3/z2 @key p37/abs3/s1/satz1 @key p37/abs3/s1/satz2 -/
def pruefeNebentaetigkeit (herabgesetzt teilzeitMschgVkg widerstreitetGrund : Bool) : Nebentaetigkeitsfolge :=
  if !(herabgesetzt || teilzeitMschgVkg) then .keineGenehmigungNachAbs3
  else if widerstreitetGrund then .genehmigungZuVersagen
  else .genehmigungErforderlich

example : istNebentaetigkeit true true false false = true ∧ istNebentaetigkeit false false true true = true ∧
    istNebentaetigkeit true false false false = false ∧ istNebentaetigkeit false false true false = false ∧
    pruefeNebentaetigkeit false false true = .keineGenehmigungNachAbs3 ∧ pruefeNebentaetigkeit true false false = .genehmigungErforderlich ∧
    pruefeNebentaetigkeit false true true = .genehmigungZuVersagen := by
  decide

/-! ## Versetzung auf eigenen Wunsch in ein anderes Ressort (§ 38a BDG) -/

/-- Der erste Tag des Monats nach dem Monat von `d`. -/
def naechsterMonatserster (d : Datum) : Datum :=
  if d.monat = 12 then ⟨d.jahr + 1, 1, 1⟩ else ⟨d.jahr, d.monat + 1, 1⟩

/-- § 38a Abs 1 und 3: Der Monatserste, der auf den Ablauf von drei Monaten nach Einlangen der Anforderung folgt.
    @key p38a/abs1/satz1 @key p38a/abs4/satz1 -/
def monatserstNachDreiMonaten (einlangen : Datum) : Datum := naechsterMonatserster (einlangen.plusMonate 3)

/-- Beispiele: Anforderung am 15. Jänner 2027 (Ablauf 15. April, also 1. Mai), am 1. Februar 2027 (Ablauf 1. Mai, also 1. Juni) und
    am 30. November 2026 (Ablauf 28. Februar 2027, also 1. März). -/
example : monatserstNachDreiMonaten ⟨2027, 1, 15⟩ = ⟨2027, 5, 1⟩ ∧ monatserstNachDreiMonaten ⟨2027, 2, 1⟩ = ⟨2027, 6, 1⟩ ∧
    monatserstNachDreiMonaten ⟨2026, 11, 30⟩ = ⟨2027, 3, 1⟩ ∧ monatserstNachDreiMonaten ⟨2027, 9, 30⟩ = ⟨2028, 1, 1⟩ := by
  decide

/-- Ergebnis für eine verlangte Dienstzuteilung. -/
inductive Anforderungsfolge where
  /-- Der Dienstzuteilung ist zu entsprechen. -/
  | zuEntsprechen
  /-- Nur mit Zustimmung des abgebenden Ressorts. -/
  | nurMitZustimmungAbgebend
  deriving DecidableEq, Repr

/-- § 38a Abs 1 Satz 2, 3 und Abs 4 Satz 2, 3: Bis drei Monate (Rechnungshof: ein Jahr) ist zu entsprechen, länger nur mit Zustimmung
    des abgebenden Ressorts.
    @key p38a/abs1/satz2 @key p38a/abs1/satz3 @key p38a/abs4/satz2 @key p38a/abs4/satz3 -/
def verlangteZuteilung (rechnungshof : Bool) (monate : Nat) (zustimmungAbgebend : Bool) : Anforderungsfolge :=
  let grenze := if rechnungshof then 12 else 3
  if monate ≤ grenze || zustimmungAbgebend then .zuEntsprechen else .nurMitZustimmungAbgebend

/-- Befund: Eine längere Zuteilung braucht die Zustimmung des abgebenden Ressorts. -/
theorem bdg_laengere_zuteilung_nur_mit_zustimmung (m : Nat) (h : 3 < m) : verlangteZuteilung false m false = .nurMitZustimmungAbgebend := by
  have : ¬ m ≤ 3 := by omega
  simp [verlangteZuteilung, this]

example : verlangteZuteilung false 3 false = .zuEntsprechen ∧ verlangteZuteilung false 4 false = .nurMitZustimmungAbgebend ∧
    verlangteZuteilung false 4 true = .zuEntsprechen ∧ verlangteZuteilung true 12 false = .zuEntsprechen ∧
    verlangteZuteilung true 13 false = .nurMitZustimmungAbgebend := by
  decide

/-- Angaben zum Verlangen der Versetzung nach § 38a Abs 2. -/
structure Versetzungsverlangen where
  /-- Die Beamtin oder der Beamte stimmt zu. -/
  zustimmungBeamter : Bool
  /-- Verlangter Wirksamkeitstag. -/
  termin : Datum
  /-- Beginn der vorangehenden Dienstzuteilung nach Abs 1. -/
  zuteilungBeginn : Datum
  /-- Die Zuteilung dauert länger als drei Monate (Abs 1 Satz 3). -/
  laengerDauernd : Bool
  /-- Letzter Tag der Zuteilung. -/
  zuteilungEnde : Datum

/-- § 38a Abs 2: Die Versetzung gilt zum verlangten Termin als verfügt, wenn dieser ein Monatserster ist und entweder nicht vor dem
    Ablauf von zwei Monaten der Zuteilung liegt oder unmittelbar an eine länger dauernde anschließt.
    @key p38a/abs2/satz1 @key p38a/abs2/z1 @key p38a/abs2/z2 -/
def giltAlsVerfuegt (v : Versetzungsverlangen) : Bool :=
  v.zustimmungBeamter && (v.termin.tag == 1) &&
    ((v.zuteilungBeginn.plusMonate 2).le v.termin || (v.laengerDauernd && (v.termin == v.zuteilungEnde.folgetag)))

/-- Beispiele: Zuteilung ab 1. März 2027. Termin 1. Mai (genau zwei Monate), 1. April (zu früh, aber nach dem Ende einer länger
    dauernden Zuteilung zulässig), 2. Mai (kein Monatserster), ohne Zustimmung. -/
example :
    let v : Versetzungsverlangen := ⟨true, ⟨2027, 5, 1⟩, ⟨2027, 3, 1⟩, false, ⟨2027, 5, 31⟩⟩
    giltAlsVerfuegt v = true ∧ giltAlsVerfuegt { v with termin := ⟨2027, 4, 1⟩ } = false ∧
    giltAlsVerfuegt { v with termin := ⟨2027, 4, 1⟩, laengerDauernd := true, zuteilungEnde := ⟨2027, 3, 31⟩ } = true ∧
    giltAlsVerfuegt { v with termin := ⟨2027, 4, 1⟩, zuteilungEnde := ⟨2027, 3, 31⟩ } = false ∧
    giltAlsVerfuegt { v with termin := ⟨2027, 5, 2⟩ } = false ∧ giltAlsVerfuegt { v with zustimmungBeamter := false } = false := by
  decide

/-- § 38a Abs 3: Ohne vorangehende Zuteilung wirkt die Versetzung mit dem Monatsersten nach Ablauf von drei Monaten; mit
    Zustimmung des abgebenden Ressorts kann die Frist verkürzt werden.
    @key p38a/abs3/satz1 @key p38a/abs3/satz2 -/
def versetzungOhneZuteilung (einlangen : Datum) (verkuerztAuf : Option Datum) (zustimmungAbgebend : Bool) : Datum :=
  match verkuerztAuf with
  | some d => if zustimmungAbgebend && d.le (monatserstNachDreiMonaten einlangen) then d else monatserstNachDreiMonaten einlangen
  | none => monatserstNachDreiMonaten einlangen

/-- § 38a Abs 5: Bei der Versetzung zum Rechnungshof mit Zustimmung der Beamtin oder des Beamten gilt sie zum Monatsersten nach dem Ende
    der Zuteilung als verfügt.
    @key p38a/abs5 -/
def versetzungRechnungshof (zustimmungBeamter : Bool) (zuteilungEnde : Datum) : Option Datum :=
  if zustimmungBeamter then some (naechsterMonatserster zuteilungEnde) else none

example : versetzungOhneZuteilung ⟨2027, 1, 15⟩ none false = ⟨2027, 5, 1⟩ ∧
    versetzungOhneZuteilung ⟨2027, 1, 15⟩ (some ⟨2027, 3, 1⟩) true = ⟨2027, 3, 1⟩ ∧
    versetzungOhneZuteilung ⟨2027, 1, 15⟩ (some ⟨2027, 3, 1⟩) false = ⟨2027, 5, 1⟩ ∧
    versetzungOhneZuteilung ⟨2027, 1, 15⟩ (some ⟨2027, 7, 1⟩) true = ⟨2027, 5, 1⟩ ∧
    versetzungRechnungshof true ⟨2027, 12, 31⟩ = some ⟨2028, 1, 1⟩ ∧ versetzungRechnungshof false ⟨2027, 12, 31⟩ = none := by
  decide

/-! ## Dienstzuteilung (§ 39 BDG) -/

/-- § 39 Abs 1: Eine Dienstzuteilung liegt vor, wenn die Zuweisung vorübergehend ist, eine andere Dienststelle betrifft und mit den
    Aufgaben eines Arbeitsplatzes dieser Dienststelle betraut wird.
    @key p39/abs1 -/
def istDienstzuteilung (voruebergehend andereDienststelle mitArbeitsplatzBetraut : Bool) : Bool :=
  voruebergehend && andereDienststelle && mitArbeitsplatzBetraut

/-- Angaben zu einer Dienstzuteilung (§ 39 Abs 2, 3, 5 und § 39b Abs 3). -/
structure Zuteilung where
  /-- Dienstbereich nach § 41 Abs 1 (turnusmäßige Versetzung), für den § 39 Abs 2 bis 4 nicht gelten. -/
  dienstbereichNachParagraph41 : Bool
  /-- Aus dienstlichen Gründen. -/
  dienstlicheGruende : Bool
  /-- Schriftliche Zustimmung. -/
  schriftlicheZustimmung : Bool
  /-- Bisherige Tage an Dienstzuteilungen in diesem Kalenderjahr, ohne die neue. -/
  bisherigeZuteilungstage : Nat
  /-- Bisherige Tage an Entsendungen nach § 39b Abs 1 in diesem Kalenderjahr. -/
  entsendungstage39b : Nat
  /-- Tage der neuen Zuteilung. -/
  neueTage : Nat
  /-- Der Dienstbetrieb kann auf andere Weise nicht aufrechterhalten werden (Abs 3 Z 1). -/
  dienstbetriebSonstNicht : Bool
  /-- Zum Zweck einer Ausbildung (Abs 3 Z 2). -/
  ausbildung : Bool

/-- § 39 Abs 2 und 3, § 39b Abs 3 BDG: Zulässigkeit einer Dienstzuteilung. Abs 5 wendet Abs 2 bis 4 auch auf eine Verwendung in einer
    Außenstelle außerhalb des Dienstortes an; dort ist dieselbe Prüfung zu stellen. In Dienstbereichen nach § 41 gilt § 39 Abs 2 bis 4 nicht;
    § 39b Abs 3 nimmt § 41 aber nicht aus, deshalb ist dort über 90 Tagen mit Entsendungstagen und ohne Zustimmung offen.
    @key p39/abs2/satz1 @key p39/abs2/satz2 @key p39/abs3/satz1 @key p39/abs3/z1 @key p39/abs3/z2 @key p39b/abs3 @key p39/abs5 -/
def pruefeZuteilung (z : Zuteilung) : Zulaessigkeit :=
  if z.dienstbereichNachParagraph41 then
    (if z.schriftlicheZustimmung || z.entsendungstage39b = 0 || z.bisherigeZuteilungstage + z.entsendungstage39b + z.neueTage ≤ 90 then .zulaessig
      else .offen)
  else if !z.dienstlicheGruende then .unzulaessig
  else if z.schriftlicheZustimmung || z.bisherigeZuteilungstage + z.entsendungstage39b + z.neueTage ≤ 90 then .zulaessig
  else if z.dienstbetriebSonstNicht || z.ausbildung then
    (if z.entsendungstage39b = 0 then .zulaessig else .offen)
  else .unzulaessig

/-- Muster: dienstliche Gründe, ohne Zustimmung, 30 Tage. -/
def zuteilungMuster : Zuteilung :=
  { dienstbereichNachParagraph41 := false, dienstlicheGruende := true, schriftlicheZustimmung := false, bisherigeZuteilungstage := 0,
    entsendungstage39b := 0, neueTage := 30, dienstbetriebSonstNicht := false, ausbildung := false }

/-- Befund: Mit Dienstzuteilungen und Entsendungen zusammen sind es ohne Zustimmung und ohne Ausnahme höchstens 90 Tage. -/
theorem bdg_zusammen_90_tage (z : Zuteilung) (h41 : z.dienstbereichNachParagraph41 = false) (hd : z.dienstlicheGruende = true)
    (hz : z.schriftlicheZustimmung = false) (hb : z.dienstbetriebSonstNicht = false) (ha : z.ausbildung = false)
    (h : 90 < z.bisherigeZuteilungstage + z.entsendungstage39b + z.neueTage) : pruefeZuteilung z = .unzulaessig := by
  have : ¬ z.bisherigeZuteilungstage + z.entsendungstage39b + z.neueTage ≤ 90 := by omega
  simp [pruefeZuteilung, h41, hd, hz, hb, ha, this]

example : istDienstzuteilung true true true = true ∧ istDienstzuteilung false true true = false ∧
    istDienstzuteilung true false true = false ∧ istDienstzuteilung true true false = false ∧
    pruefeZuteilung zuteilungMuster = .zulaessig ∧
    pruefeZuteilung { zuteilungMuster with bisherigeZuteilungstage := 60 } = .zulaessig ∧
    pruefeZuteilung { zuteilungMuster with bisherigeZuteilungstage := 61 } = .unzulaessig ∧
    pruefeZuteilung { zuteilungMuster with bisherigeZuteilungstage := 61, schriftlicheZustimmung := true } = .zulaessig ∧
    pruefeZuteilung { zuteilungMuster with neueTage := 91, ausbildung := true } = .zulaessig ∧
    pruefeZuteilung { zuteilungMuster with neueTage := 91, dienstbetriebSonstNicht := true } = .zulaessig ∧
    pruefeZuteilung { zuteilungMuster with neueTage := 20, entsendungstage39b := 71 } = .unzulaessig ∧
    pruefeZuteilung { zuteilungMuster with neueTage := 20, entsendungstage39b := 71, ausbildung := true } = .offen ∧
    pruefeZuteilung { zuteilungMuster with dienstlicheGruende := false } = .unzulaessig ∧
    pruefeZuteilung { zuteilungMuster with dienstlicheGruende := false, dienstbereichNachParagraph41 := true } = .zulaessig ∧
    pruefeZuteilung { zuteilungMuster with neueTage := 200, dienstbereichNachParagraph41 := true } = .zulaessig ∧
    pruefeZuteilung { zuteilungMuster with neueTage := 20, entsendungstage39b := 71, dienstbereichNachParagraph41 := true } = .offen ∧
    pruefeZuteilung { zuteilungMuster with neueTage := 20, entsendungstage39b := 50, bisherigeZuteilungstage := 21, dienstbereichNachParagraph41 := true } = .offen ∧
    pruefeZuteilung { zuteilungMuster with neueTage := 20, entsendungstage39b := 70, dienstbereichNachParagraph41 := true } = .zulaessig ∧
    pruefeZuteilung { zuteilungMuster with neueTage := 20, entsendungstage39b := 71, dienstbereichNachParagraph41 := true, schriftlicheZustimmung := true } = .zulaessig := by
  decide

/-! ## Entsendungen (§§ 39a, 39b BDG)

@nicht-modelliert p39/abs4: Rücksichtnahme auf Verwendung, Dienstalter und Verhältnisse; die Abwägung hat keine Zahl und keine Nichtigkeitsfolge
@nicht-modelliert p39a/abs1/s1: Schlusswort der Aufzählung („entsenden“)
@nicht-modelliert p39a/abs2/satz1: Verweis auf die Dienstzuteilung; die Tagesgrenze des § 39 passt nicht zur Entsendung mit Zustimmung und ist in `pruefeZuteilung` nachprüfbar
@nicht-modelliert p39a/abs2/satz2: Die Einrichtung gilt als Dienststelle; ohne eigene Zahl
@nicht-modelliert p39a/abs7: aufgehoben
@nicht-modelliert p39b/abs2/satz1: Verweis auf die Dienstzuteilung; die Tagesgrenze steht in Abs 3 (`pruefeZuteilung`)
-/

/-- Art der Entsendung nach § 39a Abs 1. -/
inductive Entsendungsart where
  /-- Z 1: Ausbildungszwecke oder Nationale Experten bei Einrichtungen der europäischen Integration oder der OECD. -/
  | europaOecd
  /-- Z 2: im Bundesinteresse gelegene Tätigkeit bei einer sonstigen zwischenstaatlichen Einrichtung. -/
  | zwischenstaatlich
  /-- Z 3: Aus- oder Fortbildung bei einem anderen inländischen Rechtsträger. -/
  | inlandFortbildung
  /-- Z 4: Partnerschaftsprojekte auf Grund von Außenhilfsprogrammen der Europäischen Union (Twinning). -/
  | twinning
  deriving DecidableEq, Repr

/-- Angaben zu einer Entsendung nach § 39a. -/
structure Entsendung where
  /-- Art. -/
  art : Entsendungsart
  /-- Zustimmung der Beamtin oder des Beamten. -/
  zustimmung : Bool
  /-- Dauer der neuen Entsendung in Monaten. -/
  neueMonate : Nat
  /-- Bisherige Monate nach Z 2 und Z 4 im Bundesdienstverhältnis. -/
  bisherigeMonateZ2Z4 : Nat
  /-- Abordnung nach der Vereinbarung über die Satzung der Europäischen Schulen (Abs 3 Ausnahme). -/
  europaeischeSchulen : Bool
  /-- Dem Anlass angemessene Dauer (Abs 3, für Z 3). -/
  anlassAngemessen : Bool
  /-- Die finanzierende Einrichtung hat sich zum Ersatz nach § 78c Abs 4 verpflichtet (Abs 6, für Z 4). -/
  ersatzZugesagt : Bool

/-- § 39a Abs 1, 3 und 6 BDG: Zulässigkeit der Entsendung durch die Zentralstelle (mit Zustimmung). Z 2 und Z 4 zusammen höchstens
    sechs Jahre, Z 3 höchstens sechs Monate und dem Anlass angemessen, Z 4 nur mit Ersatzzusage.
    @key p39a/abs1/satz1 @key p39a/abs1/z1 @key p39a/abs1/z2 @key p39a/abs1/z3 @key p39a/abs1/z4 @key p39a/abs3 @key p39a/abs6 -/
def pruefeEntsendung (e : Entsendung) : Zulaessigkeit :=
  if !e.zustimmung then .unzulaessig
  else if e.art = .twinning && !e.ersatzZugesagt then .unzulaessig
  else if (e.art = .zwischenstaatlich || e.art = .twinning) && !e.europaeischeSchulen && 72 < e.bisherigeMonateZ2Z4 + e.neueMonate then
    .unzulaessig
  else if e.art = .inlandFortbildung && (6 < e.neueMonate || !e.anlassAngemessen) then .unzulaessig
  else .zulaessig

/-- Muster: Zwischenstaatliche Einrichtung, zwölf Monate. -/
def entsendungMuster : Entsendung :=
  { art := .zwischenstaatlich, zustimmung := true, neueMonate := 12, bisherigeMonateZ2Z4 := 60, europaeischeSchulen := false,
    anlassAngemessen := true, ersatzZugesagt := true }

example : pruefeEntsendung entsendungMuster = .zulaessig ∧
    pruefeEntsendung { entsendungMuster with neueMonate := 13 } = .unzulaessig ∧
    pruefeEntsendung { entsendungMuster with neueMonate := 13, europaeischeSchulen := true } = .zulaessig ∧
    pruefeEntsendung { entsendungMuster with art := .europaOecd, neueMonate := 100 } = .zulaessig ∧
    pruefeEntsendung { entsendungMuster with zustimmung := false } = .unzulaessig ∧
    pruefeEntsendung { entsendungMuster with art := .twinning, ersatzZugesagt := false } = .unzulaessig ∧
    pruefeEntsendung { entsendungMuster with art := .twinning } = .zulaessig ∧
    pruefeEntsendung { entsendungMuster with art := .inlandFortbildung, neueMonate := 6 } = .zulaessig ∧
    pruefeEntsendung { entsendungMuster with art := .inlandFortbildung, neueMonate := 7 } = .unzulaessig ∧
    pruefeEntsendung { entsendungMuster with art := .inlandFortbildung, neueMonate := 6, anlassAngemessen := false } = .unzulaessig := by
  decide

/-- Was mit Zuwendungen Dritter geschieht (§ 39a Abs 4, 5; § 39b Abs 4). -/
inductive Zuwendung where
  /-- An den Bund abzuführen. -/
  | abzufuehren
  /-- Nicht abzuführen: Sie gelten als Zulagen und Zuschüsse nach § 21 GehG (Reisekostenersätze ausgenommen). -/
  | behaltenAlsZulage
  deriving DecidableEq, Repr

/-- § 39a Abs 4 und 5: Nur ein schriftlicher, vollständiger, bedingungsloser Verzicht auf alle Leistungen nach § 21 GehG und der
    Reisegebührenvorschrift befreit von der Abfuhr.
    @key p39a/abs4 @key p39a/abs5/satz1 @key p39a/abs5/satz2 -/
def zuwendungEntsendung (verzichtSchriftlich verzichtVollstaendig verzichtUnbedingt : Bool) : Zuwendung :=
  if verzichtSchriftlich && verzichtVollstaendig && verzichtUnbedingt then .behaltenAlsZulage else .abzufuehren

/-- § 39a Abs 5 Satz 3: Verzicht und Widerruf wirken ab dem Monatsersten, der dem Einlangen folgt; am Ersten eingelangt ab diesem.
    @key p39a/abs5/satz3 -/
def verzichtWirksamAb (einlangen : Datum) : Datum :=
  if einlangen.tag = 1 then einlangen else naechsterMonatserster einlangen

/-- § 39b Abs 1: Entsendung durch das BMLV.
    @key p39b/abs1/satz1 @key p39b/abs1/z1 @key p39b/abs1/z2 @key p39b/abs2/satz2 -/
def entsendungHeer (medizinischeFaehigkeiten kooperationsvertrag ueberwiegenderBundesheerbezug : Bool) : Zulaessigkeit :=
  if medizinischeFaehigkeiten && kooperationsvertrag && ueberwiegenderBundesheerbezug then .zulaessig else .unzulaessig

example : zuwendungEntsendung true true true = .behaltenAlsZulage ∧ zuwendungEntsendung false true true = .abzufuehren ∧
    zuwendungEntsendung true false true = .abzufuehren ∧ zuwendungEntsendung true true false = .abzufuehren ∧
    verzichtWirksamAb ⟨2027, 3, 1⟩ = ⟨2027, 3, 1⟩ ∧ verzichtWirksamAb ⟨2027, 3, 2⟩ = ⟨2027, 4, 1⟩ ∧
    entsendungHeer true true true = .zulaessig ∧ entsendungHeer false true true = .unzulaessig ∧
    entsendungHeer true false true = .unzulaessig ∧ entsendungHeer true true false = .unzulaessig := by
  decide

/-! ## Verwendungsbeschränkungen (§§ 42, 42a BDG)

@nicht-modelliert p42/abs4/satz2: Einleitung der Angaben der Veröffentlichung
@nicht-modelliert p42/abs4/s1: Schlusswort der Aufzählung („anzuführen“)
@nicht-modelliert p42a/t1/satz2: Einleitung der Beispiele
@nicht-modelliert p42a/s1: Schlusswort der Aufzählung („beinhalten“)
-/

/-- § 42 Abs 1: Fehlen Erfordernisse einer Tätigkeit, darf der Beamte nur herangezogen werden, wenn Nachsicht erteilt werden kann und die
    Tätigkeit nicht nach anderen Vorschriften unzulässig ist.
    @key p42/abs1 -/
def heranziehungOhneErfordernis (erfuellt nachsichtMoeglich andersUnzulaessig : Bool) : Zulaessigkeit :=
  if erfuellt then .offen
  else if nachsichtMoeglich && !andersUnzulaessig then .zulaessig
  else .unzulaessig

/-- Verhältnis zwischen zwei Personen (§ 42 Abs 2). -/
inductive Verhaeltnis where
  /-- Miteinander verheiratet. -/
  | verheiratet
  /-- Wahlkindschaft. -/
  | wahlkind
  /-- Verwandt oder verschwägert in auf- oder absteigender Linie. -/
  | geradeLinie
  /-- Verwandt oder verschwägert in der Seitenlinie; `grad` zählt die Grade (Geschwister 2, Onkel und Neffe 3, Cousins 4). -/
  | seitenlinie (grad : Nat)
  /-- Eingetragene Partnerschaft: § 42 Abs 2 gilt nach § 1a sinngemäß. -/
  | eingetragenePartner
  /-- Sonstiges Verhältnis. -/
  | sonstiges
  deriving DecidableEq, Repr

/-- Dienstliches Naheverhältnis (§ 42 Abs 2 Z 1 und 2). -/
inductive Naehe where
  /-- Weisungs- oder Kontrollbefugnis. -/
  | weisungKontrolle
  /-- Verrechnung oder Geld- oder Materialgebarung. -/
  | verrechnungGebarung
  /-- Anderes Verhältnis. -/
  | anderes
  deriving DecidableEq, Repr

/-- § 42 Abs 2 bis 3: Verwendung in Naheverhältnissen, auch im Verhältnis zu Vertragsbediensteten, Lehrlingen und
    Verwaltungspraktikanten. Die Ausnahme genehmigt die Zentralstelle.
    @key p42/abs2/satz1 @key p42/abs2/z1 @key p42/abs2/z2 @key p42/abs2/s1 @key p42/abs3 @key p1a/t1 -/
def angehoerigenverwendung (v : Verhaeltnis) (n : Naehe) (ausnahmeGenehmigt : Bool) : Zulaessigkeit :=
  if n = .anderes then .zulaessig
  else if ausnahmeGenehmigt then .zulaessig
  else match v with
    | .verheiratet | .eingetragenePartner | .wahlkind | .geradeLinie => .unzulaessig
    | .seitenlinie g => if g ≤ 3 then .unzulaessig else .zulaessig
    | .sonstiges => .zulaessig

/-- Befund: Cousins (vierter Grad) sind nicht erfasst. -/
theorem bdg_vetter_nicht_erfasst : angehoerigenverwendung (.seitenlinie 4) .weisungKontrolle false = .zulaessig ∧
    angehoerigenverwendung (.seitenlinie 3) .weisungKontrolle false = .unzulaessig := by
  decide

/-- § 42 Abs 4: Angaben der Veröffentlichung an der Amtstafel.
    @key p42/abs4/satz1 @key p42/abs4/z1 @key p42/abs4/z2 @key p42/abs4/z3 -/
def veroeffentlichungVollstaendig (namenUndFunktionen verhaeltnis gruende : Bool) : Bool := namenUndFunktionen && verhaeltnis && gruende

example : heranziehungOhneErfordernis true false true = .offen ∧ heranziehungOhneErfordernis false true false = .zulaessig ∧
    heranziehungOhneErfordernis false false false = .unzulaessig ∧ heranziehungOhneErfordernis false true true = .unzulaessig ∧
    angehoerigenverwendung .verheiratet .verrechnungGebarung false = .unzulaessig ∧
    angehoerigenverwendung .verheiratet .verrechnungGebarung true = .zulaessig ∧
    angehoerigenverwendung .verheiratet .anderes false = .zulaessig ∧
    angehoerigenverwendung .wahlkind .weisungKontrolle false = .unzulaessig ∧
    angehoerigenverwendung .geradeLinie .weisungKontrolle false = .unzulaessig ∧
    angehoerigenverwendung .eingetragenePartner .weisungKontrolle false = .unzulaessig ∧
    angehoerigenverwendung .sonstiges .weisungKontrolle false = .zulaessig ∧
    veroeffentlichungVollstaendig true true true = true ∧ veroeffentlichungVollstaendig false true true = false ∧
    veroeffentlichungVollstaendig true false true = false ∧ veroeffentlichungVollstaendig true true false = false := by
  decide

/-- § 42a: Verwendungen mit besonderer Verbundenheit zu Österreich sind nur österreichischen Staatsbürgern zuzuweisen; das Gesetz nennt als
    Beispiel jene mit hoheitlicher Teilnahme und Wahrnehmung allgemeiner Staatsbelange. Außerhalb der Beispiele bleibt es offen.
    @key p42a/t1/satz1 @key p42a/z1 @key p42a/z2 -/
def nurOesterreicher (hoheitlich allgemeineStaatsbelange besondereVerbundenheitFestgestellt : Bool) : Option Bool :=
  if hoheitlich && allgemeineStaatsbelange || besondereVerbundenheitFestgestellt then some true else none

example : nurOesterreicher true true false = some true ∧ nurOesterreicher false false true = some true ∧
    nurOesterreicher true false false = none ∧ nurOesterreicher false true false = none := by
  decide

/-- Werte der Muster. -/
example : zuteilungMuster.neueTage = 30 ∧ zuteilungMuster.bisherigeZuteilungstage = 0 ∧ zuteilungMuster.entsendungstage39b = 0 ∧
    entsendungMuster.neueMonate = 12 ∧ entsendungMuster.bisherigeMonateZ2Z4 = 60 := by
  decide

end AustrianLawLean.BDG.Zuteilung
