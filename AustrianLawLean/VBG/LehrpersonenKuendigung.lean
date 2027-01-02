import AustrianLawLean.VBG.Beendigung
import AustrianLawLean.BDG.Hochschullehrpersonen
import AustrianLawLean.Grundlagen.Wertung

/-!
# Vertragslehrpersonen des Bundes: Kündigung, Praxisschulen, Pädagogische Hochschulen (§§ 48 bis 48d VBG)

Fassung: RIS, geltende Fassung am 1. Jänner 2027, CC BY 4.0. Vertragsbedienstetengesetz 1948 (VBG, Gesetzesnummer `10008115`)
§ 48 (`NOR40249725`), § 48a (`NOR40274537`), § 48b (`NOR40160579`), § 48c (`NOR40160622`), § 48d (`NOR40230390`).
Personenkreis: § 48 betrifft Vertragslehrpersonen des Bundes im Pädagogischen Dienst (Abschnitt II, § 37); § 48a die Praxisschulen der
Pädagogischen Hochschulen; §§ 48b bis 48d Lehrpersonen und Vertragslehrpersonen an Pädagogischen Hochschulen. Nicht Beamtinnen und Beamte,
nicht Landes- und Gemeindebedienstete; Landesvertragslehrpersonen nur, wo § 48b Abs 3 oder § 48a sie nennt. Für andere geben die
Funktionen keine Antwort (`offen`).

Zitate:
* **§ 48 Abs 1 VBG:** „Ein Grund, der den Dienstgeber zur Kündigung berechtigt, liegt auch vor, wenn die Vertragslehrperson aus Gründen, die sie
  zu vertreten hat oder die in ihrer Person gelegen sind, 1. das in § 38 Abs. 2 Z 2 vorgeschriebene Masterstudium nicht innerhalb von acht Jahren
  ab dem Zeitpunkt der erstmaligen Anstellung erfolgreich absolviert hat, …“
* **§ 48 Abs 1 Schlussteil VBG:** „Auf die Achtjahresfrist ist § 32 Abs. 3 sinngemäß anzuwenden.“
* **§ 48 Abs 2 VBG:** „Der Dienstgeber kann ein befristetes Dienstverhältnis im ersten Dienstjahr schriftlich kündigen, wenn die Vertragslehrperson
  den im allgemeinen erzielbaren angemessenen Arbeitserfolg trotz Ermahnungen nicht erreicht, sofern nicht die Entlassung in Frage kommt.“
* **§ 48 Abs 4 VBG:** „Die Kündigungsfrist beträgt für beide Teile einen Monat und hat mit dem Ablauf eines Kalendermonates zu enden.“
* **§ 48b Abs 1 Satz 2 VBG:** „… das Ausmaß des Erholungsurlaubes beträgt für Lehrpersonen, deren Dienstzuteilung gemäß Satz 1 vor dem
  1. September 2013 begonnen hat und seit diesem Zeitpunkt ununterbrochen andauert, in jedem Kalenderjahr 240 Stunden.“
* **§ 48c VBG:** „Die Zuweisung darf höchstens im Ausmaß von 50% des Beschäftigungsausmaßes einer vollbeschäftigten Lehrperson erfolgen.“
* **§ 48d Abs 3 VBG:** „Einer Werteinheit des Beschäftigungsausmaßes entsprechen 5% der Vollbeschäftigung; Bruchteile von Werteinheiten sind
  aliquot zu berücksichtigen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

RIS Justiz, Abfragen „VBG §48“, „§48a“, „§48b“, „§48c“, „§48d“ am 2. Jänner 2027: je 0 Rechtssätze. Entscheidungstexte nicht durchsucht,
VwGH und VfGH nicht abgefragt.

## Spannungen

* **§ 48 Abs 1 und Abs 4.** Abs 4 nennt eine Frist von einem Monat „für beide Teile“, ohne zu sagen, ob sie auch für eine Kündigung wegen eines
  Grundes nach Abs 1 gilt (§ 33 VBG regelt die Fristen sonst). Die Funktion kuendigungsende48 rechnet nur die Fälle der Abs 2 und 3.

## Befunde

Keine zusätzlichen Befunde über den Wortlaut hinaus.

## Annahmen und Lesarten

* Die Achtjahresfrist endet mit Ablauf des Tages, der acht Jahre (samt Verlängerung) nach dem Beginn dieselbe Bezeichnung trägt
  (§ 902 ABGB, Lesart); erst am Folgetag ist sie abgelaufen. Verlängerung in vollen Monaten wie bei § 32 Abs 3 VBG (Beschäftigungsverbot und
  Karenz höchstens drei Jahre, zusammen mit Zeiten nach Z 2 ebenfalls drei, Zeiten nach Z 2 allein höchstens zwei Jahre).
* Bei § 48c ist die „Periode“ das Jahr vom 1. September bis 31. August des Folgejahres; ein Teil davon liegt ganz darin.

## Nicht modelliert

Die Ausschreibungs- und Bewerbungsverfahren nach den §§ 203 bis 207m BDG (auch § 37a Abs 2 VBG), soweit § 48a sie nur mit geänderten
Zuständigkeiten anwendet.

Mutationsprüfung (`tools/mutiere.py`): 135 von 144 gültigen Mutanten im ersten Lauf getötet; die Überlebenden der Kommissionslisten und der Periodengrenzen sind durch Beispiele oder das Streichen der überflüssigen Untergrenze erledigt. Übrig: ein Endtag 32. August statt 31. (gleichwertig, kein solches Datum). Ohne gültigen Mutanten: fristbeginn und fristende (Auswahl bzw. Weiterleitung, durch Beispiele belegt).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 48 bis 48d VBG (Kündigung der Vertragslehrpersonen, Praxisschulen, Zuteilung an Pädagogische Hochschulen) | `vbg_masterfrist_acht_jahre`, `vbg_mitverwendung_hoechstens_halb`

namespace AustrianLawLean.VBG.LehrpersonenKuendigung

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung

/-! ## Kündigung wegen fehlender Ausbildung (§ 48 Abs 1) -/

/-- § 48 Abs 1 Z 1 bis 4: Welches Studium fehlt. -/
inductive Studienziffer
  /-- Z 1: Masterstudium nach § 38 Abs 2 Z 2 (Allgemeinbildung), Frist ab erstmaliger Anstellung. -/
  | masterAllgemein
  /-- Z 2: Masterstudium nach § 38 Abs 2b Z 1 lit b in den Fällen des § 40 Abs 2 Z 2, Frist ab Beendigung der Ausbildungsphase. -/
  | masterBerufsbildung
  /-- Z 3: Bachelorstudium nach § 38 Abs 2b Z 1 lit a, Frist ab erstmaliger Anstellung. -/
  | bachelorBerufsbildung
  /-- Z 4: ergänzende pädagogisch-didaktische Ausbildung (§ 38 Abs 3 Z 3, Abs 3a Z 3, Abs 7), Frist ab Beginn des Dienstverhältnisses. -/
  | paedagogisch
  deriving DecidableEq, Repr

/-- § 48 Abs 1 Z 1 bis 4: Beginn der Achtjahresfrist. -/
def fristbeginn (z : Studienziffer) (erstmaligeAnstellung ausbildungsphaseEnde dienstbeginn : Datum) : Datum :=
  match z with
  | .masterAllgemein | .bachelorBerufsbildung => erstmaligeAnstellung
  | .masterBerufsbildung => ausbildungsphaseEnde
  | .paedagogisch => dienstbeginn

/-- § 48 Abs 1 Schlussteil mit § 32 Abs 3: Länge der Frist in Monaten: 96 samt Verlängerung um Zeiten des Mutterschutzes und der Karenz
    (höchstens 36) und um Zeiten der Z 2 (höchstens 24, zusammen höchstens 36), gerechnet wie `VBG.Beendigung.grundausbildungFristMonate`.
    @key p48/abs1/s1 -/
def fristMonate (mutterschutzKarenzMonate dienstKarenzMonate : Nat) : Nat :=
  Beendigung.grundausbildungFristMonate 8 mutterschutzKarenzMonate dienstKarenzMonate

/-- Letzter Tag der Frist. -/
def fristende (beginn : Datum) (mutterschutzKarenzMonate dienstKarenzMonate : Nat) : Datum :=
  Datum.plusMonate beginn (fristMonate mutterschutzKarenzMonate dienstKarenzMonate)

/-- Befund: Die Frist ist ohne Verlängerung 96 Monate lang, mit Verlängerung nie länger als 132 Monate (acht plus drei Jahre). -/
theorem vbg_masterfrist_acht_jahre (m d : Nat) : 96 ≤ fristMonate m d ∧ fristMonate m d ≤ 132 := by
  unfold fristMonate Beendigung.grundausbildungFristMonate; split <;> omega

example : fristMonate 0 0 = 96 ∧ fristMonate 0 30 = 120 ∧ fristMonate 40 0 = 132 ∧ fristMonate 6 30 = 126 ∧ fristMonate 20 30 = 132 ∧
    fristMonate 12 8 = 116 ∧ fristende ⟨2019, 9, 1⟩ 0 0 = ⟨2027, 9, 1⟩ ∧
    fristbeginn .masterBerufsbildung ⟨2019, 9, 1⟩ ⟨2021, 9, 1⟩ ⟨2020, 9, 1⟩ = ⟨2021, 9, 1⟩ ∧
    fristbeginn .masterAllgemein ⟨2019, 9, 1⟩ ⟨2021, 9, 1⟩ ⟨2020, 9, 1⟩ = ⟨2019, 9, 1⟩ ∧
    fristbeginn .bachelorBerufsbildung ⟨2019, 9, 1⟩ ⟨2021, 9, 1⟩ ⟨2020, 9, 1⟩ = ⟨2019, 9, 1⟩ ∧
    fristbeginn .paedagogisch ⟨2019, 9, 1⟩ ⟨2021, 9, 1⟩ ⟨2020, 9, 1⟩ = ⟨2020, 9, 1⟩ := by decide +kernel

/-- § 48 Abs 1: Liegt am Tag `tag` ein Kündigungsgrund vor? `paedagogischerDienst`: Vertragslehrperson des Bundes nach Abschnitt II;
    `absolviert`: das Studium bzw. die Ausbildung wurde rechtzeitig erfolgreich abgeschlossen; `zuVertretenOderPerson`: aus Gründen, die die
    Lehrperson zu vertreten hat oder die in ihrer Person liegen; `fall40`: ein Fall des § 40 Abs 2 Z 2 (nur für Z 2). Die Form der Kündigung
    (§ 32 Abs 1) ist nicht Teil der Funktion.
    @key p48/abs1/satz1 @key p48/abs1/z1 @key p48/abs1/z2 @key p48/abs1/z3 @key p48/abs1/z4 -/
def kuendigungsgrundStudium (paedagogischerDienst : Bool) (z : Studienziffer) (fall40 absolviert zuVertretenOderPerson : Bool)
    (ende tag : Datum) : Wertung :=
  if !paedagogischerDienst then .offen
  else if z = .masterBerufsbildung ∧ fall40 = false then .nein
  else if !absolviert && zuVertretenOderPerson && Datum.lt ende tag then .ja else .nein

example : kuendigungsgrundStudium true .masterAllgemein false false true ⟨2027, 9, 1⟩ ⟨2027, 9, 2⟩ = .ja ∧
    kuendigungsgrundStudium true .masterAllgemein false false true ⟨2027, 9, 1⟩ ⟨2027, 9, 1⟩ = .nein ∧
    kuendigungsgrundStudium true .masterAllgemein false true true ⟨2027, 9, 1⟩ ⟨2027, 9, 2⟩ = .nein ∧
    kuendigungsgrundStudium true .masterAllgemein false false false ⟨2027, 9, 1⟩ ⟨2027, 9, 2⟩ = .nein ∧
    kuendigungsgrundStudium true .masterBerufsbildung false false true ⟨2027, 9, 1⟩ ⟨2027, 9, 2⟩ = .nein ∧
    kuendigungsgrundStudium true .masterBerufsbildung true false true ⟨2027, 9, 1⟩ ⟨2027, 9, 2⟩ = .ja ∧
    kuendigungsgrundStudium false .paedagogisch false false true ⟨2027, 9, 1⟩ ⟨2027, 9, 2⟩ = .offen := by decide

/-! ## Befristete Dienstverhältnisse (§ 48 Abs 2 bis 4) -/

/-- § 48 Abs 2: Kann der Dienstgeber nach Abs 2 kündigen? `ersteDienstjahr`, `arbeitserfolgTrotzErmahnungenNicht`, `entlassungInFrage`.
    @key p48/abs2 -/
def kuendigungAbs2 (paedagogischerDienst befristet ersteDienstjahr schriftlich arbeitserfolgTrotzErmahnungenNicht entlassungInFrage : Bool) :
    Wertung :=
  if !paedagogischerDienst then .offen
  else Wertung.ofBool (befristet && ersteDienstjahr && schriftlich && arbeitserfolgTrotzErmahnungenNicht && !entlassungInFrage)

example : kuendigungAbs2 true true true true true false = .ja ∧ kuendigungAbs2 true false true true true false = .nein ∧
    kuendigungAbs2 true true false true true false = .nein ∧ kuendigungAbs2 true true true false true false = .nein ∧
    kuendigungAbs2 true true true true false false = .nein ∧ kuendigungAbs2 true true true true true true = .nein ∧
    kuendigungAbs2 false true true true true false = .offen := by decide

/-- § 48 Abs 3: Kann die Vertragslehrperson ohne Angabe von Gründen kündigen? Für unbefristete Dienstverhältnisse sagt der Absatz nichts.
    @key p48/abs3 -/
def kuendigungDurchLehrperson (paedagogischerDienst befristet schriftlich : Bool) : Wertung :=
  if !paedagogischerDienst || !befristet then .offen else Wertung.ofBool schriftlich

example : kuendigungDurchLehrperson true true true = .ja ∧ kuendigungDurchLehrperson true true false = .nein ∧
    kuendigungDurchLehrperson true false true = .offen ∧ kuendigungDurchLehrperson false true true = .offen := by decide

/-- § 48 Abs 4: Letzter Tag des Dienstverhältnisses bei einer Kündigung nach Abs 2 oder 3, Zugang am `zugang` (ein Monat, Ende mit Ablauf
    eines Kalendermonats).
    @key p48/abs4 -/
def kuendigungsende48 (zugang : Datum) : Datum := Beendigung.kuendigungsende zugang (.monate 1)

example : kuendigungsende48 ⟨2027, 3, 31⟩ = ⟨2027, 4, 30⟩ ∧ kuendigungsende48 ⟨2027, 4, 1⟩ = ⟨2027, 5, 31⟩ := by decide +kernel

/-! ## Praxisschulen (§ 48a) -/

/-- § 48a Abs 1 Z 3: Ergänzend zu § 203 Abs 2 BDG ist kein Verfahren einzuleiten, wenn die Stelle einer Lehrperson mit einer Landeslehrperson
    besetzt werden soll, die die Ernennungserfordernisse erfüllt und ihre bisherige Verwendung durch ein gleichartiges Verfahren erlangt hat.
    @key p48a/abs1/z3/satz1 @key p48a/abs1/z3/lita @key p48a/abs1/z3/litb -/
def entfaelltNachZ3 (landeslehrperson ernennungserfordernisse gleichartigesVerfahren : Bool) : Bool :=
  landeslehrperson && ernennungserfordernisse && gleichartigesVerfahren

/-- § 48a Abs 1 Satz 1 und Satz 2: Ist der Besetzung einer Lehrpersonenstelle an der Praxisschule ein Verfahren voranzustellen? `ausnahme203`:
    eine Ausnahme nach § 203 Abs 2 BDG liegt vor (Eingabe).
    @key p48a/abs1/satz1 @key p48a/abs1/satz2 -/
def ausschreibungLehrstelleNoetig (ausnahme203 : Wertung) (z3 : Bool) : Wertung :=
  if z3 then .nein else .nicht ausnahme203

example : entfaelltNachZ3 true true true = true ∧ entfaelltNachZ3 false true true = false ∧ entfaelltNachZ3 true false true = false ∧
    entfaelltNachZ3 true true false = false ∧ ausschreibungLehrstelleNoetig .nein false = .ja ∧
    ausschreibungLehrstelleNoetig .ja false = .nein ∧ ausschreibungLehrstelleNoetig .offen false = .offen ∧
    ausschreibungLehrstelleNoetig .nein true = .nein := by decide

/-- § 48a Abs 3 Satz 1 und Satz 2: Der Besetzung der Planstelle für die Leitung der Praxisschule geht immer ein Verfahren voraus.
    @key p48a/abs3/satz1 @key p48a/abs3/satz2 -/
def ausschreibungLeitungNoetig (planstelleFuerLeitung : Bool) : Wertung := if planstelleFuerLeitung then .ja else .offen

example : ausschreibungLeitungNoetig true = .ja ∧ ausschreibungLeitungNoetig false = .offen := by decide

/-- § 48a Abs 3 Z 7 und 8: Mitglieder der Begutachtungskommission bei der Leitung. -/
inductive Mitglied
  | rektorat | ministeriumsExpertin | zentralausschuss | gewerkschaft
  | personalberatung | elternvertretung | gleichbehandlung
  deriving DecidableEq, Repr

/-- § 48a Abs 3 Z 7: die stimmberechtigten Mitglieder.
    @key p48a/abs3/z7/satz1 @key p48a/abs3/z7/lita @key p48a/abs3/z7/litb @key p48a/abs3/z7/litc @key p48a/abs3/z7/litd @key p48a/abs3/z7/s1 -/
def stimmberechtigte : List Mitglied := [.rektorat, .ministeriumsExpertin, .zentralausschuss, .gewerkschaft]

/-- § 48a Abs 3 Z 8: die beratenden Mitglieder.
    @key p48a/abs3/z8/satz1 @key p48a/abs3/z8/lita @key p48a/abs3/z8/litb @key p48a/abs3/z8/litc @key p48a/abs3/z8/s1 -/
def beratende : List Mitglied := [.personalberatung, .elternvertretung, .gleichbehandlung]

example : stimmberechtigte = [.rektorat, .ministeriumsExpertin, .zentralausschuss, .gewerkschaft] ∧
    beratende = [.personalberatung, .elternvertretung, .gleichbehandlung] ∧ Mitglied.elternvertretung ∉ stimmberechtigte ∧
    Mitglied.gewerkschaft ∈ stimmberechtigte := by decide

/-- § 48a Abs 3 Z 9: Sind § 207i Abs 3 und § 207h Abs 4 BDG ausgeschlossen? Nur bei einer Lehrperson mit aufrechtem (karenziertem)
    Dienstverhältnis als Landeslehrperson.
    @key p48a/abs3/z9 -/
def ueberleitungAusgeschlossen (landeslehrpersonDienstverhaeltnisAufrecht : Bool) : Wertung :=
  if landeslehrpersonDienstverhaeltnisAufrecht then .ja else .offen

/-- § 48a Abs 2: Verwendung an der Pädagogischen Hochschule außerhalb der Praxisschule: nach § 48c zu behandeln, Zuweisung durch das Rektorat,
    außer im Lehrbeauftragtenverhältnis.
    @key p48a/abs2 -/
def verwendungAusserhalbPraxisschuleNach48c (lehrbeauftragt : Bool) : Wertung := if lehrbeauftragt then .offen else .ja

example : ueberleitungAusgeschlossen true = .ja ∧ ueberleitungAusgeschlossen false = .offen ∧
    verwendungAusserhalbPraxisschuleNach48c false = .ja ∧ verwendungAusserhalbPraxisschuleNach48c true = .offen := by decide

/-! ## Dienstzugeteilte Lehrpersonen (§ 48b) -/

/-- Die von § 48b genannten Regeln. -/
inductive Regel48b
  | p48gBis48h | p48j | p48kBis48m | p48nAbs2Z1Bis4 | p48nAbs4Bis6 | p48i | urlaubsrecht
  | p40a | blvg
  | p48oAbs3Bis6 | p48p | p48q
  deriving DecidableEq, Repr

/-- Wer dienstzugeteilt ist. -/
inductive Zugeteilt
  | lehrperson | landesvertragslehrperson
  deriving DecidableEq, Repr

/-- § 48b Abs 1 bis 3: Gilt die Regel für eine Person, die an eine Pädagogische Hochschule außerhalb der Praxisschule zugeteilt ist?
    § 48b Abs 1 und 2 nennen „Lehrpersonen“, Abs 3 auch Landesvertragslehrpersonen. § 48i gilt „gegebenenfalls“ (offen).
    Für Zugeteilte an der Praxisschule sagt § 48b nichts (offen).
    @key p48b/abs1/satz1 @key p48b/abs1/satz2 @key p48b/abs2 @key p48b/abs3 -/
def regelAnwendbar (wer : Zugeteilt) (ausserhalbPraxisschule : Bool) (r : Regel48b) : Wertung :=
  if !ausserhalbPraxisschule then .offen
  else match r, wer with
    | .p48oAbs3Bis6, _ | .p48p, _ | .p48q, _ => .ja
    | .p40a, .lehrperson | .blvg, .lehrperson => .nein
    | .p48i, _ => .offen
    | .p48gBis48h, .lehrperson | .p48j, .lehrperson | .p48kBis48m, .lehrperson | .p48nAbs2Z1Bis4, .lehrperson
    | .p48nAbs4Bis6, .lehrperson | .urlaubsrecht, .lehrperson => .ja
    | _, .landesvertragslehrperson => .offen

example : regelAnwendbar .lehrperson true .p48gBis48h = .ja ∧ regelAnwendbar .lehrperson true .p48j = .ja ∧
    regelAnwendbar .lehrperson true .p48kBis48m = .ja ∧ regelAnwendbar .lehrperson true .p48nAbs2Z1Bis4 = .ja ∧
    regelAnwendbar .lehrperson true .p48nAbs4Bis6 = .ja ∧ regelAnwendbar .lehrperson true .urlaubsrecht = .ja ∧
    regelAnwendbar .lehrperson true .p48i = .offen ∧ regelAnwendbar .lehrperson true .p40a = .nein ∧
    regelAnwendbar .lehrperson true .blvg = .nein ∧ regelAnwendbar .lehrperson true .p48p = .ja ∧
    regelAnwendbar .lehrperson true .p48q = .ja ∧ regelAnwendbar .landesvertragslehrperson true .p48oAbs3Bis6 = .ja ∧
    regelAnwendbar .landesvertragslehrperson true .p48gBis48h = .offen ∧
    regelAnwendbar .landesvertragslehrperson true .blvg = .offen ∧ regelAnwendbar .lehrperson false .p48p = .offen := by decide

/-- § 48b Abs 1 Satz 2: 240 Urlaubsstunden, wenn die Dienstzuteilung vor dem 1. September 2013 begonnen hat und seither ununterbrochen
    andauert; sonst nennt der Satz kein Ausmaß (`none`, § 27a VBG).
    @key p48b/abs1/satz2 -/
def urlaubStundenZugeteilt (beginn : Datum) (ununterbrochen : Bool) : Option Nat :=
  if Datum.lt beginn ⟨2013, 9, 1⟩ && ununterbrochen then some 240 else none

example : urlaubStundenZugeteilt ⟨2013, 8, 31⟩ true = some 240 ∧ urlaubStundenZugeteilt ⟨2013, 9, 1⟩ true = none ∧
    urlaubStundenZugeteilt ⟨2013, 8, 31⟩ false = none := by decide

/-! ## Mitverwendung (§ 48c) -/

/-- Jahr, in dem die Periode (1. September bis 31. August) beginnt, die den Tag `d` enthält. -/
def periodenjahr (d : Datum) : Nat := if 9 ≤ d.monat then d.jahr else d.jahr - 1

/-- § 48c: Ist die Zuweisung zur Mitverwendung zulässig? `promille`: Anteil am Beschäftigungsausmaß einer vollbeschäftigten Lehrperson;
    `begruendet`: begründeter Fall für einen Teil der Periode.
    @key p48c/t1/satz1 @key p48c/t1/satz2 -/
def mitverwendungZulaessig (antragRektorat : Bool) (von bis : Datum) (begruendet : Bool) (promille : Nat) : Bool :=
  let j := periodenjahr von
  let ganze := decide (von = ⟨j, 9, 1⟩) && decide (bis = ⟨j + 1, 8, 31⟩)
  let teil := Datum.le von bis && Datum.le bis ⟨j + 1, 8, 31⟩
  antragRektorat && decide (promille ≤ 500) && (ganze || (begruendet && teil))

/-- Befund: Über die Hälfte einer vollen Beschäftigung hinaus ist die Mitverwendung nie zulässig. -/
theorem vbg_mitverwendung_hoechstens_halb (a : Bool) (v b : Datum) (g : Bool) (p : Nat) (h : 500 < p) :
    mitverwendungZulaessig a v b g p = false := by
  have : ¬ p ≤ 500 := by omega
  simp [mitverwendungZulaessig, this]

example : mitverwendungZulaessig true ⟨2027, 9, 1⟩ ⟨2028, 8, 31⟩ false 500 = true ∧
    mitverwendungZulaessig false ⟨2027, 9, 1⟩ ⟨2028, 8, 31⟩ false 500 = false ∧
    mitverwendungZulaessig true ⟨2027, 9, 1⟩ ⟨2028, 8, 31⟩ false 501 = false ∧
    mitverwendungZulaessig true ⟨2027, 10, 1⟩ ⟨2028, 8, 31⟩ false 400 = false ∧
    mitverwendungZulaessig true ⟨2027, 10, 1⟩ ⟨2028, 8, 31⟩ true 400 = true ∧
    mitverwendungZulaessig true ⟨2028, 1, 10⟩ ⟨2028, 8, 31⟩ true 400 = true ∧
    mitverwendungZulaessig true ⟨2027, 10, 1⟩ ⟨2028, 9, 1⟩ true 400 = false ∧
    mitverwendungZulaessig true ⟨2027, 10, 2⟩ ⟨2027, 10, 1⟩ true 400 = false ∧
    mitverwendungZulaessig true ⟨2027, 9, 1⟩ ⟨2027, 12, 31⟩ true 400 = true ∧
    mitverwendungZulaessig true ⟨2027, 11, 1⟩ ⟨2027, 11, 1⟩ true 400 = true ∧ periodenjahr ⟨2027, 8, 31⟩ = 2026 ∧
    periodenjahr ⟨2027, 9, 1⟩ = 2027 := by decide

/-! ## Überleitung an Pädagogischen Hochschulen 2013 (§ 48d) -/

open AustrianLawLean.BDG.Hochschullehrpersonen (PH)

/-- Die alten Entlohnungsgruppen des § 48d Abs 1. -/
inductive AltGruppe | lph | l1 | l2
  deriving DecidableEq, Repr

/-- Zuweisung zur eingegliederten Praxisschule (§ 48d Abs 1 und 2). `teilweise true`: im Schul- bzw. Studienjahr 2011/2012 (bei Aufnahme
    2012/2013 in diesem) überwiegend außerhalb der Praxisschule verwendet. -/
inductive Praxis
  | keine | ganz | teilweise (ueberwiegendAusserhalb : Bool)
  deriving DecidableEq, Repr

/-- § 48d Abs 1 und 2: Zuordnung eines Bundesvertragslehrers der (privaten) Pädagogischen Hochschule ab 1. Oktober 2013. `beideStichtage`:
    sowohl am 30. September als auch am 1. Oktober 2013 in einem solchen Dienstverhältnis. `none`: § 48d ordnet nicht zu.
    @key p48d/abs1/satz1 @key p48d/abs1/satz3 @key p48d/abs1/z1 @key p48d/abs1/z2 @key p48d/abs1/z3 @key p48d/abs1/s1/satz1 @key p48d/abs2 -/
def ueberleitung (beideStichtage : Bool) (praxis : Praxis) (g : AltGruppe) : Option PH :=
  if !beideStichtage then none
  else if praxis = .ganz ∨ praxis = .teilweise false then none
  else some (match g with | .lph => .ph1 | .l1 => .ph2 | .l2 => .ph3)

example : ueberleitung true .keine .lph = some .ph1 ∧ ueberleitung true .keine .l1 = some .ph2 ∧ ueberleitung true .keine .l2 = some .ph3 ∧
    ueberleitung true (.teilweise true) .l1 = some .ph2 ∧ ueberleitung true (.teilweise false) .l1 = none ∧
    ueberleitung true .ganz .l1 = none ∧ ueberleitung false .keine .l1 = none := by decide

/-- § 48d Abs 3: Beschäftigungsausmaß in Hundertstel Prozent für `werteinheitenHundertstel` (1 Werteinheit = 5 %).
    @key p48d/abs3 -/
def ausmassAusWerteinheiten (werteinheitenHundertstel : Nat) : Nat := werteinheitenHundertstel * 5

/-- § 48d Abs 4: befristete Zeiten vor der Überleitung zählen auf die Fünfjahresgrenze des § 48e Abs 6. Monate.
    @key p48d/abs4 -/
def befristeteGesamtMonate (vorUeberleitung seither : Nat) : Nat := vorUeberleitung + seither

example : ausmassAusWerteinheiten 100 = 500 ∧ ausmassAusWerteinheiten 2000 = 10000 ∧ ausmassAusWerteinheiten 150 = 750 ∧
    befristeteGesamtMonate 24 37 = 61 := by decide

/-- § 48d Abs 6: Einreihung einer Vertragslehrperson des Schemas I L in allgemeinbildenden Gegenständen an der Praxisschule einer
    Pädagogischen Hochschule nach § 38 Abs 2 Z 1 (Bachelor), Z 2 (Master) und Z 3 (einjährige Lehrpraxis). `none`: § 48d Abs 6 reiht nicht ein.
    @key p48d/abs6/satz1 @key p48d/abs6/z1 @key p48d/abs6/z2 @key p48d/abs6/s1 -/
def einreihungPraxisschule (schemaIL allgemeinbildendAnPraxisschule z1 z2 z3 : Bool) : Option String :=
  if !(schemaIL && allgemeinbildendAnPraxisschule) || !z1 || !z3 then none
  else some (if z2 then "l 1" else "l 2a 2")

example : einreihungPraxisschule true true true true true = some "l 1" ∧ einreihungPraxisschule true true true false true = some "l 2a 2" ∧
    einreihungPraxisschule true true true true false = none ∧ einreihungPraxisschule true true false true true = none ∧
    einreihungPraxisschule false true true true true = none ∧ einreihungPraxisschule true false true true true = none := by decide

/-! ## Nicht modellierte Stellen

@nicht-modelliert p48a/abs1/z1: Zuständigkeitsersetzung: die Personalstelle statt der Dienstbehörde im Verfahren nach §§ 203 bis 207m BDG
@nicht-modelliert p48a/abs1/z2: Zuständigkeitsersetzung: Rektorat statt Schulleitung, Schulleitung wird einbezogen
@nicht-modelliert p48a/abs1/z4: Ausschreibung durch das Rektorat; Folge: Zuständigkeit ohne Rechnung
@nicht-modelliert p48a/abs1/z5: Personalstelle statt ausschreibender Stelle in § 203b Abs 3 BDG
@nicht-modelliert p48a/abs1/z6: Kundmachung auf „Karriere Öffentlicher Dienst“ und der Website der Bildungsdirektion; Ort der Veröffentlichung
@nicht-modelliert p48a/abs1/z7: Recht der Schulleitung, vor der Übermittlung einen Auswahlvorschlag zu erstellen; Verfahrensschritt
@nicht-modelliert p48a/abs3/z1: Personalstelle statt Dienstbehörde
@nicht-modelliert p48a/abs3/z2: Rektorat statt Bildungsdirektorin oder Bildungsdirektor
@nicht-modelliert p48a/abs3/z3: Pädagogische Hochschule statt Bildungsdirektion
@nicht-modelliert p48a/abs3/z4: Aufschub der Ausschreibung durch die Ministerin oder den Minister für Bildung; Zuständigkeit
@nicht-modelliert p48a/abs3/z5: Betrauung obliegt der Ministerin oder dem Minister für Bildung; Zuständigkeit
@nicht-modelliert p48a/abs3/z6: zusätzliche Kundmachung auf der Website der Bildungsdirektion
@nicht-modelliert p48d/abs1/satz2: Satzteil „Abschnittes.“ aus der Gliederung von Satz 1
@nicht-modelliert p48d/abs1/s1/satz2: Die Befristung bleibt durch die Überleitung unverändert; Folge: nichts zu rechnen
@nicht-modelliert p48d/abs5: Auslegungsregel: „l ph“ in anderen Vorschriften meint ph 1
-/

end AustrianLawLean.VBG.LehrpersonenKuendigung
