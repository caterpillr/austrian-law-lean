import AustrianLawLean.VBG.Entgeltschemata

/-!
# Vertragsbedienstete des Bundes: Entlohnungsgruppen, Überstellung, Vorbildungsausgleich, Ergänzungszulage (§§ 10, 12, 13, 15, 15a VBG)

Fassung: RIS, geltende Fassung am 1. Jänner 2027, CC BY 4.0. Vertragsbedienstetengesetz 1948 (VBG, Gesetzesnummer `10008115`):
§ 10 (`NOR12096241`), § 12 (`NOR12104871`), § 13 (`NOR40034666`), § 15 (`NOR40265658`), § 15a (`NOR40133902`). Personenkreis:
Vertragsbedienstete des Bundes (nicht Beamte, nicht Landes- und Gemeindebedienstete).

Zitate:
* **§ 10 VBG:** „Das Entlohnungsschema I umfaßt die folgenden Entlohnungsgruppen: Entlohnungsgruppe a = höherer Dienst, Entlohnungsgruppe b = gehobener Dienst, Entlohnungsgruppe c = Fachdienst, Entlohnungsgruppe d = mittlerer Dienst, Entlohnungsgruppe e = Hilfsdienst.“
* **§ 12 VBG:** „Die Tätigkeit eines Verhandlungsschriftführers in Strafsachen ist der Entlohnungsgruppe c zuzuordnen, wenn diese Tätigkeit tatsächlich und nicht bloß fallweise mit mindestens sieben Verhandlungsstunden in der Woche erbracht wird.“ „Andernfalls ist die Tätigkeit eines Verhandlungsschriftführers in Strafsachen der Entlohnungsgruppe d zuzuordnen.“
* **§ 13 VBG:** „Hiebei entsprechen der Verwendungsgruppe P 1 die Entlohnungsgruppe p 1, der Verwendungsgruppe P 2 die Entlohnungsgruppe p 2, der Verwendungsgruppe P 3 die Entlohnungsgruppe p 3, der Verwendungsgruppe P 4 die Entlohnungsgruppe p 4, der Verwendungsgruppe P 5 die Entlohnungsgruppe p 5.“
* **§ 15 Abs 3 Satz 3 und 4 VBG:** „Der Vorbildungsausgleich ist im Master-Bereich mit insgesamt höchstens fünf Jahren und im Bachelor-Bereich mit insgesamt höchstens drei Jahren begrenzt.“ „In der Entlohnungsgruppe v1 ist zusätzlich zum allgemeinen Vorbildungsausgleich nach Abs. 4 und Abs. 5 ein allfälliger besonderer Vorbildungsausgleich gemäß § 77 zu berücksichtigen, das Höchstausmaß des Vorbildungsausgleichs erhöht sich in diesem Fall von fünf auf sieben Jahre.“
* **§ 15 Abs 4a Satz 1 VBG:** „Die Regelstudiendauer gemäß Abs. 4 beträgt bei Studien, denen nach den jeweils geltenden studienrechtlichen Vorschriften ECTS-Anrechnungspunkte zugeordnet sind, je sechs Monate (ein Semester) für 30 ECTS-Anrechnungspunkte an zu erbringender Studienleistung, mindestens jedoch“
* **§ 15 Abs 5 Satz 1 VBG:** „Ein fester Vorbildungsausgleich ist bei einer oder einem Vertragsbediensteten einer akademischen Entlohnungsgruppe in Abzug zu bringen, wenn sie oder er kein Studium gemäß Z 1.12 oder Z 1.12a der Anlage 1 zum BDG 1979 oder im Master-Bereich ausschließlich das Bachelor-Studium gemäß Z 1.12a der Anlage 1 zum BDG 1979 abgeschlossen hat.“
* **§ 15a Abs 1 VBG:** „Ist nach einer Überstellung das jeweilige Monatsentgelt in der neuen Entlohnungsgruppe niedriger als das Monatsentgelt, das dem Vertragsbediensteten jeweils in seiner bisherigen Entlohnungsgruppe zukommen würde, gebührt dem Vertragsbediensteten eine Ergänzungszulage auf dieses Monatsentgelt.“
* **§ 15a Abs 4 VBG:** „Ist jedoch in der neuen Entlohnungsgruppe die Summe aus Monatsentgelt und Zulagen unter Einschluß der Ergänzungszulage nach Abs. 3 und der im Abs. 3 Z 2 und 3 genannten Zulagen höher als der sich aus den Abs. 1 und 2 ergebende Vergleichsbezug unter Einschluß allfälliger im Abs. 3 Z 2 und 3 genannten Zulagen, vermindert sich die Ergänzungszulage um den Differenzbetrag zwischen diesen beiden Vergleichsbezügen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 2. Jänner 2027: `ris.py judikatur "VBG §10"` (62 Treffer, die ersten zehn gelesen), `"VBG §12"` (2, gelesen), `"VBG §13"` (31, die
ersten zehn gelesen), `"VBG §15"` (9, gelesen), `"VBG §15a"` (0 Treffer in den Rechtssätzen), Gericht Justiz. VwGH und VfGH nicht abgefragt.
* **OGH RS0082007 (4 Ob 132/58 u. a., zuletzt 9 ObA 45/26x), zu § 13:** »Für die Einstufung eines Vertragsbediensteten kommt es auf die tatsächlich geleisteten Dienste und nicht auf den Dienstvertrag an. Entscheidend ist, welche Dienstleistung überwiegt.«
* **OGH RS0081501 (4 Ob 142/65 u. a.), zu §§ 10 und 13:** die Regel von der tatsächlichen Dienstleistung gilt nicht, »wo das Gesetz für eine bestimmte Entlohnungsgruppe ganz bestimmte Einstufungserfordernisse vorsieht«.
* **OGH RS0081810 (4 Ob 138/65 u. a.):** »Die Einstufungsvorschriften des VBG sind zwingendes Recht. Von ihnen kann grundsätzlich nicht abgegangen werden.«
* **OGH RS0153190 (8 ObA 11/26i, 24. Juni 2026), zu § 15:** »Ein Vorbildungsausgleich kommt ausschließlich dann zur Anwendung, wenn in bestimmten vom Gesetz normierten Situationen gleichsam die Schwelle zwischen nichtakademischer und akademischer Verwendungsgruppe überschritten wird, weil der Vertragsbedienstete ein akademisches Studium abgeschlossen hat«.
* **OGH RS0132821 (9 ObA 97/19h, 9 ObA 15/24g), zu § 15 Abs 4:** »Der Gesetzgeber will mit § 15 Abs 4 VBG im Ergebnis eine Doppelanrechnung von Ausbildungszeiten verhindern. Bedenken gegen die Verfassungsgemäßheit dieser Bestimmung liegen nicht vor.«
* **OGH RS0134453 (8 ObA 38/23f), zu § 15:** Einzelfall zum „üblicherweise benötigten“ Studium; nicht modelliert.

## Spannungen

### § 15 Abs 5 VBG: fester Ausgleich ohne abgeschlossenes Studium
**Art:** Höchstgericht
**Wortlaut:** Abs 5 zieht den festen Ausgleich ab, wenn die Person einer akademischen Gruppe „kein Studium“ nach Z 1.12 oder 1.12a abgeschlossen hat.
**Rechtsprechung:** RS0153190 nennt als Anlass nur Fälle, in denen ein akademisches Studium abgeschlossen wurde.
**Modell:** Es folgt dem Wortlaut und zieht auch ohne Studium ab (`festerAusgleich`). Der Anlass der Bemessung (Abs 1 Z 1 bis 3) bleibt Eingabe.

### § 13 VBG: Einstufung nach Dienstvertrag oder nach Tätigkeit
**Art:** Ergänzung
**Wortlaut:** § 10 nennt die Gruppen, § 13 verweist auf die Ernennungserfordernisse der Beamten; wonach eingestuft wird, steht nicht da.
**Rechtsprechung:** RS0082007 und RS0081501: die überwiegend tatsächlich geleisteten Dienste, außer das Gesetz nennt bestimmte Erfordernisse.
**Modell:** Die Einstufung selbst wird nicht gerechnet; § 12 ist die gesetzliche Sonderregel für Schriftführer.

## Annahmen

Zeiten in ganzen Monaten. Die angerechneten und vorrückungswirksamen Zeiten im Studienfenster (Abs 4 Satz 1) gibt der Aufrufer je Studium als
Monate an; die Anrechnung selbst (§ 26) ist nicht Teil dieses Moduls. Ob ein Studium nach Z 1.12 oder 1.12a der Anlage 1 zum BDG „von Bedeutung“
ist (Abs 4 Satz 3), entscheidet der Aufrufer, indem er es angibt oder nicht. Bei Ergänzungszulagen ist das Monatsentgelt samt den nach
§ 15a Abs 3 zuzurechnenden Zulagen eine Zahl.

## Nicht modelliert

@nicht-modelliert p15a/abs3/satz1: Welche Zulagen nach § 8a Abs 1 dem Monatsentgelt zuzurechnen sind (`VBG.Verwendung.zaehltZumMonatsentgelt`); der Aufrufer bildet die Summe als Eingabe
@nicht-modelliert p15a/abs3/z1: aufgehoben durch BGBl. I Nr. 140/2011, keine Regel mehr
@nicht-modelliert p13/t1/satz1: Verweis auf die Ernennungserfordernisse der Anlage 1 zum BDG als Einreihungsvoraussetzungen; die Anlage ist eigenes Paket, eine Einreihung rechnet hier niemand
@nicht-modelliert p15/abs4a/s1/satz1: bei Studien ohne ECTS gibt das Studienrecht die Dauer; der Aufrufer bildet die Überschneidung damit
@nicht-modelliert p15/abs1/z1: Anlass der Bemessung; der Aufrufer prüft, ob ein Anlass nach Z 1 bis 3 vorliegt, und ruft die Rechnung dann auf
@nicht-modelliert p15/abs1/z2: Anlass der Bemessung (Überstellung in eine akademische Gruppe), ebenso
@nicht-modelliert p15/abs1/z3: Anlass der Bemessung (Studienabschluss in der akademischen Gruppe), ebenso
@nicht-modelliert p15/abs1/satz1: pauschale Abgeltung der Studienzeiten durch den Betrag der ersten Stufe, ohne eigene Rechnung
@nicht-modelliert p15/abs3/satz1: Neubemessung bei jedem Anlass; die Funktion rechnet jedes Mal neu aus den Eingaben, früher Bemessenes geht nicht ein
@nicht-modelliert p15/abs6/satz1: Form der Mitteilung (gemeinsam mit der Vordienstzeitenfeststellung, gesondert mitzuteilen), keine Rechnung
@nicht-modelliert p15/abs6/satz2: Mitteilungspflicht bei späteren Anlässen ohne neuerliche Vordienstzeitenfeststellung, keine Rechnung

Mutation: Die Überlebenden an `studienFensterEnde` (`<`/`≤` bei gleichen Tagen) und am besonderen Ausgleich in `vorbildungsausgleich` sind
gleichwertig: ohne Abschluss ist der feste Ausgleich schon 60 Monate, die Deckelung auf 84 greift immer.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 10, 12, 13, 15, 15a VBG (Entlohnungsgruppen, Vorbildungsausgleich, Ergänzungszulage bei Überstellung) | `vbg_vorbildungsausgleich_hoechstens_grenze`, `vbg_nicht_akademisch_kein_ausgleich`, `vbg_ergaenzungszulage_nie_ueber_unterschied`

namespace AustrianLawLean.VBG.Einstufung

open AustrianLawLean.VBG.Entgeltschemata (GruppeEins GruppeZwei)

/-! ## Entlohnungsgruppen (§§ 10, 12, 13) -/

/-- § 10 VBG: Die Bezeichnung der Gruppen des Schemas I. @key p10/t1 -/
def dienstart : GruppeEins → String
  | .a => "höherer Dienst"
  | .b => "gehobener Dienst"
  | .c => "Fachdienst"
  | .d => "mittlerer Dienst"
  | .e => "Hilfsdienst"

example : dienstart .a = "höherer Dienst" ∧ dienstart .b = "gehobener Dienst" ∧ dienstart .c = "Fachdienst" ∧ dienstart .d = "mittlerer Dienst" ∧
    dienstart .e = "Hilfsdienst" := by decide

/-- Beamten-Verwendungsgruppen in handwerklicher Verwendung (Anlage 1 zum BDG). -/
inductive Handwerk where
  | P1 | P2 | P3 | P4 | P5
  deriving DecidableEq, Repr

/-- § 13 VBG: Die Entlohnungsgruppe, die der Verwendungsgruppe der Beamten entspricht. @key p13/t1/satz2 -/
def entsprechend : Handwerk → GruppeZwei
  | .P1 => .p1
  | .P2 => .p2
  | .P3 => .p3
  | .P4 => .p4
  | .P5 => .p5

example : entsprechend .P1 = .p1 ∧ entsprechend .P2 = .p2 ∧ entsprechend .P3 = .p3 ∧ entsprechend .P4 = .p4 ∧ entsprechend .P5 = .p5 := by decide

/-- § 12 VBG: Die Gruppe für Verhandlungsschriftführer in Strafsachen: c, wenn die Tätigkeit tatsächlich, nicht bloß fallweise, mit mindestens
    sieben Verhandlungsstunden in der Woche erbracht wird, sonst d. @key p12/t1/satz1 @key p12/t1/satz2 -/
def schriftfuehrerGruppe (tatsaechlich fallweise : Bool) (verhandlungsstundenJeWoche : Nat) : GruppeEins :=
  if tatsaechlich && !fallweise && decide (7 ≤ verhandlungsstundenJeWoche) then .c else .d

/-- Beispiele (beide Ausgänge, Grenze beidseitig). -/
example : schriftfuehrerGruppe true false 7 = .c ∧ schriftfuehrerGruppe true false 6 = .d ∧ schriftfuehrerGruppe true true 12 = .d ∧
    schriftfuehrerGruppe false false 12 = .d := by decide

/-! ## Vorbildungsausgleich (§ 15) -/

/-- Akademischer Bereich einer Entlohnungsgruppe (§ 15 Abs 2). -/
inductive Bereich where
  | master
  | bachelor
  deriving DecidableEq, Repr

/-- Die im Gesetz genannten Entlohnungsgruppen und Dienstverhältnisse, die für den Vorbildungsausgleich zählen. -/
inductive Gruppe where
  | v1 | prokuraturanwalt
  | schemaEinsA
  | lph | l1
  | ph1 | ph2
  | pd
  | vertragsassistenz | vertragsdozenz
  | l2a1 | l2a2
  | k1 | k2
  | ph3
  | nichtAkademisch
  deriving DecidableEq, Repr

/-- § 15 Abs 2 VBG: Der akademische Bereich der Gruppe; `none` für nicht akademische. @key p15/abs2/satz3 @key p15/abs2/z1/satz1
    @key p15/abs2/z1/lita @key p15/abs2/z1/litb @key p15/abs2/z1/litc @key p15/abs2/z1/litd @key p15/abs2/z1/lite @key p15/abs2/z1/litf
    @key p15/abs2/z1/litg @key p15/abs2/z2/satz1 @key p15/abs2/z2/lita @key p15/abs2/z2/litb @key p15/abs2/z2/litc -/
def bereich : Gruppe → Option Bereich
  | .v1 | .prokuraturanwalt | .schemaEinsA | .lph | .l1 | .ph1 | .ph2 | .pd | .vertragsassistenz | .vertragsdozenz => some .master
  | .l2a1 | .l2a2 | .k1 | .k2 | .ph3 => some .bachelor
  | .nichtAkademisch => none

example : bereich .v1 = some .master ∧ bereich .prokuraturanwalt = some .master ∧ bereich .schemaEinsA = some .master ∧ bereich .lph = some .master ∧
    bereich .l1 = some .master ∧ bereich .ph1 = some .master ∧ bereich .ph2 = some .master ∧ bereich .pd = some .master ∧
    bereich .vertragsassistenz = some .master ∧ bereich .vertragsdozenz = some .master ∧ bereich .l2a1 = some .bachelor ∧
    bereich .l2a2 = some .bachelor ∧ bereich .k1 = some .bachelor ∧ bereich .k2 = some .bachelor ∧ bereich .ph3 = some .bachelor ∧
    bereich .nichtAkademisch = none := by decide

/-- § 15 Abs 2 Satz 1 und 2 VBG: Ein Ausgleich ist nur in einer akademischen Gruppe zu bemessen; ein bemessener entfällt mit der Überstellung in eine
    nicht akademische. @key p15/abs2/satz1 @key p15/abs2/satz2 -/
def istAkademisch (g : Gruppe) : Bool := (bereich g).isSome

/-- Art der Studien, die als Vorbildung zählen. -/
inductive Studienart where
  /-- Diplomstudium (oder anerkanntes ausländisches). -/
  | diplom
  /-- Bachelor-Studium. -/
  | bachelor
  /-- Master-Studium im Lehramt Sekundarstufe (Allgemeinbildung) nach BGBl. I Nr. 124/2013. -/
  | masterLehramtSekundarAllgemein
  /-- Master-Studium Lehramt Primarstufe oder Sekundarstufe (Berufsbildung). -/
  | masterLehramtPrimarOderBeruf
  /-- Sonstiges Master-Studium. -/
  | masterSonstig
  deriving DecidableEq, Repr

/-- § 15 Abs 4a Z 1 bis 5: Mindest-Regelstudiendauer in Monaten. @key p15/abs4a/z1 @key p15/abs4a/z2 @key p15/abs4a/z3 @key p15/abs4a/z4
    @key p15/abs4a/z5 -/
def mindestdauer : Studienart → Nat
  | .diplom => 48
  | .bachelor => 36
  | .masterLehramtSekundarAllgemein => 18
  | .masterLehramtPrimarOderBeruf => 12
  | .masterSonstig => 24

/-- § 15 Abs 4a Satz 1 VBG: Regelstudiendauer in Monaten bei Studien mit ECTS: sechs Monate je 30 Anrechnungspunkte (angefangene 30 zählen als
    **Annahme** anteilig in ganzen Monaten, ein Punkt ist ein Fünftel Monat), mindestens die Dauer nach Z 1 bis 5. @key p15/abs4a/satz1 -/
def regelstudiendauer (art : Studienart) (ects : Nat) : Nat := max (ects / 5) (mindestdauer art)

/-- Beispiele (alle Arten, Mindestdauer und ECTS). -/
example : regelstudiendauer .bachelor 180 = 36 ∧ regelstudiendauer .bachelor 240 = 48 ∧ regelstudiendauer .diplom 180 = 48 ∧
    regelstudiendauer .masterLehramtSekundarAllgemein 60 = 18 ∧ regelstudiendauer .masterLehramtPrimarOderBeruf 30 = 12 ∧
    regelstudiendauer .masterSonstig 150 = 30 ∧ regelstudiendauer .masterSonstig 90 = 24 := by decide

/-- § 15 Abs 4a Schlussteil Satz 2: Wurde vor Ablauf der Regelstudiendauer mit der letzten Leistung abgeschlossen und wurden keine Leistungen von
    vor Studienbeginn als Ersatz anerkannt, zählt der Tag der letzten Beurteilung statt des Ablaufs. Tage als Zahl seit Beginn.
    @key p15/abs4a/s1/satz2 -/
def studienfensterEnde (ablaufRegeldauer letzteBeurteilung : Nat) (vorStudienLeistungenAnerkannt : Bool) : Nat :=
  if letzteBeurteilung < ablaufRegeldauer && !vorStudienLeistungenAnerkannt then letzteBeurteilung else ablaufRegeldauer

example : studienfensterEnde 100 80 false = 80 ∧ studienfensterEnde 100 80 true = 100 ∧ studienfensterEnde 100 120 false = 100 := by decide

/-- § 15 Abs 4 Satz 1 bis 6: ein abgeschlossenes Studium mit den angerechneten und vorrückungswirksamen Monaten, die in sein Studienfenster fallen
    (1. Oktober bzw. 1. März des Zulassungsjahrs bis Ablauf der Regelstudiendauer; vergleichbare Studien an mehreren Hochschulen sind eine Studienzeit,
    Unterbrechungen ohne Zulassung zählen nicht). -/
structure Studium where
  /-- Bachelor- oder Master-Studium (Diplom zählt als Master). -/
  art : Studienart
  /-- ECTS des Bachelor-Studiums (bei Master-Studien: des vorangegangenen Bachelor-Studiums). -/
  ectsBachelor : Nat
  /-- Überschneidungsmonate im Studienfenster. -/
  ueberschneidung : Nat

/-- § 15 Abs 4 Satz 7 VBG: Höchstmonate des individuellen Ausgleichs für ein Studium im Bereich. Ein Master-Studium im Bachelor-Bereich nennt das
    Gesetz nicht, dann `none`. @key p15/abs4/z1 @key p15/abs4/z2/satz1 @key p15/abs4/z2/lita @key p15/abs4/z2/litb @key p15/abs4/z3/satz1
    @key p15/abs4/z3/lita @key p15/abs4/z3/litb @key p15/abs4/z3/litc -/
def studienHoechstmonate (b : Bereich) (s : Studium) : Option Nat :=
  match b, s.art with
  | .bachelor, .bachelor => some 36
  | .bachelor, _ => none
  | .master, .bachelor => some (if 240 ≤ s.ectsBachelor then 48 else 36)
  | .master, .diplom => some 60
  | .master, _ => some (if 240 ≤ s.ectsBachelor then 12 else 24)

/-- § 15 Abs 4 VBG: Individueller Ausgleich: je Studium die Überschneidung bis zur Höchstzahl, dann zusammengezählt. Ein Studium ohne genannte
    Höchstzahl (Master im Bachelor-Bereich) bleibt außer Betracht, es ist für das Erfordernis nicht von Bedeutung (Abs 4 Satz 3, **Lesart**).
    @key p15/abs4/satz1 @key p15/abs4/satz2 @key p15/abs4/satz3 @key p15/abs4/satz4 @key p15/abs4/satz5 @key p15/abs4/satz6 @key p15/abs4/satz7 -/
def individuellerAusgleich (b : Bereich) (studien : List Studium) : Nat :=
  studien.foldl (fun summe s => summe + (match studienHoechstmonate b s with
    | some h => min s.ueberschneidung h
    | none => 0)) 0

/-- Beispiele (alle Höchstzahlen): Bachelor im Bachelor-Bereich 36, im Master-Bereich 36 oder 48, Diplom 60, Master 12 oder 24, Summe beider Studien,
    Master im Bachelor-Bereich zählt nicht. -/
example : individuellerAusgleich .bachelor [⟨.bachelor, 180, 40⟩] = 36 ∧ individuellerAusgleich .bachelor [⟨.bachelor, 180, 5⟩] = 5 ∧
    individuellerAusgleich .master [⟨.bachelor, 180, 40⟩] = 36 ∧ individuellerAusgleich .master [⟨.bachelor, 240, 50⟩] = 48 ∧
    individuellerAusgleich .master [⟨.diplom, 0, 66⟩] = 60 ∧ individuellerAusgleich .master [⟨.masterSonstig, 180, 30⟩] = 24 ∧
    individuellerAusgleich .master [⟨.masterLehramtPrimarOderBeruf, 240, 30⟩] = 12 ∧
    individuellerAusgleich .master [⟨.bachelor, 180, 7⟩, ⟨.masterSonstig, 180, 3⟩] = 10 ∧
    individuellerAusgleich .bachelor [⟨.masterSonstig, 180, 30⟩] = 0 := by decide

/-- Der höchste Studienabschluss im Sinn von Z 1.12 oder 1.12a der Anlage 1 zum BDG. -/
inductive Abschluss where
  | keiner
  /-- Bachelor mit weniger als 240 ECTS. -/
  | bachelorUnter240
  /-- Bachelor mit mindestens 240 ECTS. -/
  | bachelorAb240
  /-- Master- oder Diplomstudium. -/
  | master
  deriving DecidableEq, Repr

/-- § 15 Abs 5 VBG: Fester Vorbildungsausgleich in Monaten. @key p15/abs5/satz1 @key p15/abs5/satz2 @key p15/abs5/z1/satz1 @key p15/abs5/z1/lita
    @key p15/abs5/z1/litb @key p15/abs5/z1/litc @key p15/abs5/z2 -/
def festerAusgleich (b : Bereich) (a : Abschluss) : Nat :=
  match b, a with
  | .master, .keiner => 60
  | .master, .bachelorUnter240 => 24
  | .master, .bachelorAb240 => 12
  | .master, .master => 0
  | .bachelor, .keiner => 36
  | .bachelor, _ => 0

example : festerAusgleich .master .keiner = 60 ∧ festerAusgleich .master .bachelorUnter240 = 24 ∧ festerAusgleich .master .bachelorAb240 = 12 ∧
    festerAusgleich .master .master = 0 ∧ festerAusgleich .bachelor .keiner = 36 ∧ festerAusgleich .bachelor .bachelorUnter240 = 0 ∧
    festerAusgleich .bachelor .bachelorAb240 = 0 ∧ festerAusgleich .bachelor .master = 0 := by decide

/-- § 15 Abs 3 Satz 3: Höchstmaß in Monaten; mit besonderem Ausgleich nach § 77 sieben statt fünf Jahre. -/
def grenze (b : Bereich) (besonderer : Bool) : Nat :=
  match b with
  | .master => if besonderer then 84 else 60
  | .bachelor => 36

/-- Beispiele (Grenzen): Höchstmaße, Mindestdauer des Bachelor-Studiums und die Schwelle von 240 ECTS beidseitig. -/
example : grenze .master true = 84 ∧ grenze .master false = 60 ∧ grenze .bachelor false = 36 ∧ grenze .bachelor true = 36 ∧
    mindestdauer .bachelor = 36 ∧ individuellerAusgleich .master [⟨.bachelor, 239, 50⟩] = 36 ∧
    individuellerAusgleich .master [⟨.masterSonstig, 239, 30⟩] = 24 := by decide

/-- § 15 Abs 1 Satz 4, Abs 3 VBG: Der gesamte Vorbildungsausgleich in Monaten: individueller plus fester, gedeckelt; in v1 ohne Hochschulbildung
    (§ 77 Abs 1) zusätzlich 24 Monate. Nicht akademische Gruppen: keiner. @key p15/abs1/satz2 @key p15/abs1/satz3 @key p15/abs1/satz4
    @key p15/abs1/satz5 @key p15/abs1/s1/satz1 @key p15/abs3/satz2 @key p15/abs3/satz3 @key p15/abs3/satz4 -/
def vorbildungsausgleich (g : Gruppe) (a : Abschluss) (studien : List Studium) : Nat :=
  match bereich g with
  | none => 0
  | some b =>
    let besonderer := decide (g = .v1) && decide (a = .keiner)
    let allgemein := individuellerAusgleich b studien + festerAusgleich b a
    if besonderer then min (min allgemein (grenze b false) + 24) (grenze b true) else min allgemein (grenze b false)

/-- Befund: Der Ausgleich überschreitet nie die Grenze seines Bereichs: fünf Jahre im Master-Bereich (sieben mit besonderem Ausgleich in v1 ohne
    Abschluss), drei Jahre im Bachelor-Bereich. -/
theorem vbg_vorbildungsausgleich_hoechstens_grenze (g : Gruppe) (a : Abschluss) (s : List Studium) (b : Bereich) (h : bereich g = some b) :
    vorbildungsausgleich g a s ≤ grenze b (decide (g = .v1) && decide (a = .keiner)) := by
  unfold vorbildungsausgleich
  rw [h]
  dsimp only
  cases hb : (decide (g = .v1) && decide (a = .keiner)) <;> simp only [ite_true, Bool.false_eq_true, ite_false] <;> omega

/-- Befund: In einer nicht akademischen Gruppe gibt es keinen Vorbildungsausgleich. -/
theorem vbg_nicht_akademisch_kein_ausgleich (a : Abschluss) (s : List Studium) : vorbildungsausgleich .nichtAkademisch a s = 0 := by
  rfl

/-- Beispiele (alle Zweige, mit verschiedenen Zahlen): v1 ohne Abschluss 60 + 24 = 84 Monate, mit Bachelor (kein § 77) 24, mit Master und Überschneidung 7,
    a ohne Abschluss 60 (kein § 77), Bachelor-Gruppe ohne Abschluss 36, Deckelung im Master-Bereich. -/
example : vorbildungsausgleich .v1 .keiner [] = 84 ∧ vorbildungsausgleich .v1 .bachelorUnter240 [] = 24 ∧
    vorbildungsausgleich .v1 .master [⟨.masterSonstig, 180, 7⟩] = 7 ∧ vorbildungsausgleich .schemaEinsA .keiner [] = 60 ∧
    vorbildungsausgleich .l2a1 .keiner [] = 36 ∧ vorbildungsausgleich .pd .bachelorAb240 [⟨.bachelor, 240, 55⟩] = 60 ∧
    vorbildungsausgleich .pd .bachelorAb240 [⟨.bachelor, 240, 20⟩] = 32 ∧ vorbildungsausgleich .nichtAkademisch .keiner [] = 0 ∧
    vorbildungsausgleich .v1 .keiner [⟨.bachelor, 240, 10⟩] = 84 := by decide

/-! ## Überstellung und Ergänzungszulage (§ 15a) -/

/-- § 15 Abs 1 Schlussteil Satz 2: Überstellung ist die Einreihung in eine andere Entlohnungsgruppe. @key p15/abs1/s1/satz2 -/
def istUeberstellung {α : Type} [DecidableEq α] (bisher neu : α) : Bool := decide (bisher ≠ neu)

example : istUeberstellung Gruppe.v1 Gruppe.pd = true ∧ istUeberstellung Gruppe.pd Gruppe.pd = false := by decide

/-- § 15a Abs 2 VBG: Die Zulage ist einzuziehen, wenn in ein anderes Schema oder in eine niedrigere Gruppe überstellt wird.
    @key p15a/abs2/satz1 @key p15a/abs2/z1 @key p15a/abs2/z2 @key p15a/abs2/s1 -/
def einzuziehen (anderesSchema niedrigereGruppe : Bool) : Bool := anderesSchema || niedrigereGruppe

example : einzuziehen false false = false ∧ einzuziehen true false = true ∧ einzuziehen false true = true := by decide

/-- § 15a Abs 2: Die eingezogene Zulage: der Betrag bei der Überstellung, vermindert um jede seither erreichte Erhöhung des neuen Entgelts
    (**Lesart**: auch Gehaltsanpassungen zählen als höheres Monatsentgelt). -/
def eingezogeneZulage (zulageBeiUeberstellung neuBeiUeberstellung neuHeute : Nat) : Nat := zulageBeiUeberstellung - (neuHeute - neuBeiUeberstellung)

/-- § 15a Abs 1, 3 und 4 VBG: Die laufende Ergänzungszulage in Cent (ohne Einziehung): Differenz zwischen Vergleichsbezug `alt` und neuem Bezug `neu`
    (je Monatsentgelt samt den nach Abs 3 zuzurechnenden Zulagen); ist die neue Summe samt Funktions- und Dienstzulagen (`neuZulagen`) höher als der
    Vergleichsbezug samt solchen (`altZulagen`), um die Differenz vermindert. @key p15a/abs1 @key p15a/abs3/satz2 @key p15a/abs3/z2
    @key p15a/abs3/z3 @key p15a/abs4 -/
def ergaenzungszulage (alt neu altZulagen neuZulagen : Nat) : Nat :=
  let z := alt - neu
  z - ((neu + z + neuZulagen) - (alt + altZulagen))

/-- Befund: Die Ergänzungszulage ist nie höher als der Unterschied zwischen dem bisherigen und dem neuen Bezug. -/
theorem vbg_ergaenzungszulage_nie_ueber_unterschied (alt neu a n : Nat) : ergaenzungszulage alt neu a n ≤ alt - neu := by
  unfold ergaenzungszulage
  exact Nat.sub_le _ _

/-- Beispiele: ohne Zulagen die Differenz; höhere Funktionszulage in der neuen Gruppe zehrt sie auf; Einziehung durch spätere Erhöhungen. -/
example : ergaenzungszulage 300000 280000 0 0 = 20000 ∧ ergaenzungszulage 300000 280000 0 5000 = 15000 ∧
    ergaenzungszulage 300000 280000 0 30000 = 0 ∧ ergaenzungszulage 300000 280000 7000 5000 = 20000 ∧
    ergaenzungszulage 280000 300000 0 0 = 0 ∧ eingezogeneZulage 20000 280000 285000 = 15000 ∧
    eingezogeneZulage 20000 280000 310000 = 0 ∧ eingezogeneZulage 20000 280000 280000 = 20000 := by decide

end AustrianLawLean.VBG.Einstufung
