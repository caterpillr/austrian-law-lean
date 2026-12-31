import AustrianLawLean.MilStG.Rahmen
import AustrianLawLean.MilStG.Strafrahmen

/-!
# Militärstrafgesetz 1970: Befehlsverstöße, Verabredungen, Meuterei, Angriffe auf Vorgesetzte und Berauschung (§§ 13, 15, 16, 18 bis 23 MilStG)

Keine Rechtsauskunft. Siehe README.

Bund, Gesetzesnummer 10005361. §§ 12 und 14 (Ungehorsam) und § 17 stehen in `MilStG.Strafrahmen`; von dort kommen die Gründe des § 17,
die eine Handlung nach den §§ 12 bis 16 straflos lassen (`befehlStraflosFestgestellt`). Bei §§ 18 und 20 müssen die Eingaben die
vorsätzliche Handlung meinen (§ 7 Abs 1 StGB).

Fassung: RIS, Bundesrecht, Militärstrafgesetz, Gesetzesnummer `10005361`: § 13 (`NOR12059527`), § 15 (`NOR12059529`), § 16
(`NOR12059530`), § 18 (`NOR12059532`), § 19 (`NOR12059533`), § 20 (`NOR12059534`), § 21 (`NOR12059535`), § 22 (`NOR12059536`), § 23
(`NOR12059537`). Abgerufen am 29. Dezember 2026.

## Geltungsbeginn

1. Jänner 1975, bei § 15 1. Jänner 1971. Eine Tat davor ist `offen`.

## Zitate

* **§ 13 MilStG:** „Wer fahrlässig einen Befehl nicht befolgt und dadurch eine Gefahr für das Leben, die Gesundheit oder die körperliche
  Sicherheit von Menschen oder die Gefahr eines erheblichen Nachteils (§ 2 Z 4) herbeiführt, ist, wenn die Tat nicht nach anderen
  Bestimmungen mit strengerer Strafe bedroht ist, mit Freiheitsstrafe bis zu einem Jahr zu bestrafen.“
* **§ 15 MilStG:** „Dem Ungehorsam und der Nichtbefolgung eines Befehles steht die den Zweck des Befehles beeinträchtigende verspätete oder
  mangelhafte Befolgung des Befehles gleich.“
* **§ 16 Abs 1 MilStG:** „Wer sich mit mehreren anderen Soldaten zum gemeinschaftlichen Ungehorsam nach § 14 verabredet, ist mit
  Freiheitsstrafe bis zu zwei Jahren zu bestrafen.“
* **§ 19 Abs 1 MilStG:** „Wer sich mit einem oder mehreren anderen Soldaten zu einer Meuterei verabredet, ist mit Freiheitsstrafe bis zu
  drei Jahren zu bestrafen.“
* **§ 23 MilStG (Ausschnitt):** „Wer sich, nachdem über ihn schon mehr als einmal wegen eines Verhaltens derselben Art eine Disziplinarstrafe
  verhängt worden ist, wenn auch nur fahrlässig, im Dienst durch den Genuß von Alkohol oder den Gebrauch eines anderen berauschenden Mittels
  in einen Zustand versetzt, der ihn zu seinem Dienst ganz oder teilweise untauglich macht, …“

## Rechtsprechung

* OGH RS0087253 (9Os111/81, 10. 11. 1981), ECLI:AT:OGH0002:1981:RS0087253: »Unter einer Zusammenrottung ist eine räumliche Verbindung von
  mindestens drei Personen zum Zwecke gemeinsamen tätlichen Vorgehens gegen den militärischen Vorgesetzten zu verstehen.« Deshalb
  verlangt `angriffRahmen` neben dem Täter mindestens zwei andere Soldaten.
* OGH RS0087213 (10Os10/83, 22. 3. 1983), ECLI:AT:OGH0002:1983:RS0087213: »Leistet ein Soldat einem Befehl zwar Folge und wendet er sich bloß
  gegen diesen, indem er seinen Vorgesetzten tätlich beleidigt, so verantwortet er das Vergehen nach § 22 MilStG (und nicht jenes nach
  § 12 Abs 1 Z 1 MilStG).«
* OGH RS0087255 (9Os111/81, 10. 11. 1981): eine mit Mißhandlungsvorsatz zugefügte schwere Körperverletzung kommt als Grunddelikt des
  § 20 in Betracht. Die Eingabe `nurVorsaetzlich` ist so zu verstehen.

Abfragen (31. 12. 2026, nur Rechtssätze, „MilStG § n“, Justiz): § 13: 1 (RS0087240, Einzelfall eines Lawinenunglücks); §§ 15, 16, 18, 19,
21, 23: 0; § 20: 2; § 22: 1.

## Befunde

* Die Zahl der anderen Soldaten ist verschieden: Meuterei und Verabredung zur Meuterei (§§ 18, 19) brauchen **einen** anderen Soldaten,
  Verabredung zum gemeinschaftlichen Ungehorsam (§ 16), Angriff und Verabredung dazu (§§ 20, 21) brauchen **mehrere** (Lesart: mindestens
  zwei; `meuterei_ein_anderer_genuegt`).
* Die Verabredungen (§§ 16, 19, 21) kennen die tätige Reue (`MilStG.Rahmen.Reue`); Meuterei (§ 18) und Angriff (§ 20) selbst nicht.
* § 23 setzt mindestens zwei frühere Disziplinarstrafen wegen Verhaltens derselben Art voraus (`berauschung_eine_vorstrafe`). Ob getilgte
  Disziplinarstrafen zählen, ist nicht gerechnet: `vorstrafen` ist die Zahl, die zählt.

## Nicht modelliert

* **Geldstrafe in Tagessätzen** (§ 23): nicht gerechnet.
* **Konkurrenz zwischen den Bestimmungen** dieses Gesetzes und zum StGB, soweit keine Subsidiaritätsklausel (§ 13, § 22, § 23 gegenüber § 10) sie nennt.
* **§ 3 Abs 2** (Absehen von der Verfolgung einer auf Befehl begangenen Tat) und **§ 4** (Furcht): nicht gerechnet, § 4 nur im Rahmen
  des § 38 Abs 6.
-/

-- Modultabelle: §§ 13, 15, 16, 18 bis 23 MilStG (fahrlässiger Befehlsverstoß, Verabredungen, Meuterei, Angriffe, Berauschung im Dienst) | `meuterei_ein_anderer_genuegt`, `berauschung_eine_vorstrafe`

namespace AustrianLawLean.MilStG.Ordnung

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung (und oder ofBool)
open AustrianLawLean.MilStG.Rahmen
open AustrianLawLean.MilStG.Strafrahmen (BefehlMangel befehlStraflosFestgestellt)

/-- § 15: Wurde ein Befehl nicht oder, den Zweck beeinträchtigend, verspätet oder mangelhaft befolgt? `gar`: nicht befolgt;
    `spaetOderMangelhaft`: verspätet oder mangelhaft befolgt; `zweckBeeintraechtigt`: das beeinträchtigt den Zweck (Wertung).

@key 10005361/p15/t1 -/
def nichtBefolgt (gar spaetOderMangelhaft : Bool) (zweckBeeintraechtigt : Wertung) : Wertung :=
  oder (ofBool gar) (und (ofBool spaetOderMangelhaft) zweckBeeintraechtigt)

/-- Eine verspätete Befolgung, die den Zweck nicht beeinträchtigt, ist keine Nichtbefolgung. -/
theorem verspaetet_ohne_zweck (z : Bool) : nichtBefolgt false z .nein = .nein := by cases z <;> decide

example : nichtBefolgt false true .ja = .ja := by decide
example : nichtBefolgt false true .offen = .offen := by decide
example : nichtBefolgt true false .nein = .ja := by decide

/-- § 13, fahrlässige Nichtbefolgung: `befolgt` ist `nichtBefolgt` (§ 15), `fahrlaessig`, `gefahr` (für Leben, Gesundheit,
    körperliche Sicherheit oder die Gefahr eines erheblichen Nachteils), `strengerAnderswo`, die Gründe des § 17 (`m`).
    Bis zu einem Jahr; bei einem Grund des § 17 straflos. Fehlt ein Merkmal des Tatbestands fest, `keinTatbestand`.

@key 10005361/p13/t1 -/
def fahrlaessigeNichtbefolgung (tat : Datum) (befolgt : Wertung) (fahrlaessig : Bool) (gefahr strengerAnderswo : Wertung)
    (unter21 : Bool) (m : BefehlMangel) : Rahmen :=
  if Datum.lt tat geltungsbeginn1975 then .offen
  else if (und (und befolgt (ofBool fahrlaessig)) gefahr) = .nein then .keinTatbestand
  else if befehlStraflosFestgestellt m then .straflos
  else entscheide false (und (und befolgt (ofBool fahrlaessig)) gefahr) strengerAnderswo unter21 (.bisZu 12)

/-- Ohne Gefahr ist die fahrlässige Nichtbefolgung nicht nach § 13 strafbar. -/
theorem fahrlaessig_ohne_gefahr (tat : Datum) (h : Datum.lt tat geltungsbeginn1975 = false) (b s : Wertung) (f u : Bool)
    (m : BefehlMangel) : fahrlaessigeNichtbefolgung tat b f .nein s u m = .keinTatbestand := by
  cases b <;> cases f <;> simp [fahrlaessigeNichtbefolgung, und, ofBool, h]

/-- Musterbefehl ohne Grund des § 17. -/
def beispielBefehlOhneMangel : BefehlMangel := ⟨false, false, false, false, false, false⟩

example : fahrlaessigeNichtbefolgung ⟨2026, 3, 1⟩ .ja true .ja .nein false beispielBefehlOhneMangel = .bisZu 12 := by decide
example : fahrlaessigeNichtbefolgung ⟨2026, 3, 1⟩ .ja true .ja .ja false beispielBefehlOhneMangel = .verdraengt := by decide
example : fahrlaessigeNichtbefolgung ⟨2026, 3, 1⟩ .ja true .nein .nein false beispielBefehlOhneMangel = .keinTatbestand := by decide
example : fahrlaessigeNichtbefolgung ⟨2026, 3, 1⟩ .ja false .ja .nein false beispielBefehlOhneMangel = .keinTatbestand := by decide
example : fahrlaessigeNichtbefolgung ⟨2026, 3, 1⟩ .nein true .ja .nein false { beispielBefehlOhneMangel with unzustaendig := true }
    = .keinTatbestand := by decide
example : fahrlaessigeNichtbefolgung ⟨2026, 3, 1⟩ .offen true .ja .nein false { beispielBefehlOhneMangel with unzustaendig := true }
    = .straflos := by decide
example : fahrlaessigeNichtbefolgung ⟨2026, 3, 1⟩ .offen true .ja .nein false beispielBefehlOhneMangel = .offen := by decide
example : fahrlaessigeNichtbefolgung ⟨1974, 3, 1⟩ .ja true .ja .nein false beispielBefehlOhneMangel = .offen := by decide
example : fahrlaessigeNichtbefolgung ⟨2026, 3, 1⟩ .ja true .ja .nein false { beispielBefehlOhneMangel with unzustaendig := true }
    = .straflos := by decide

/-- § 16, Verabredung zum gemeinschaftlichen Ungehorsam: `andere` ist die Zahl der anderen Soldaten (mehrere, mindestens zwei);
    `verabredetNach14`: zum gemeinschaftlichen Ungehorsam nach § 14 verabredet. Ein Grund des § 17 oder tätige Reue (Abs 2) lässt
    straflos.

@key 10005361/p16/abs1
@key 10005361/p16/abs2 -/
def verabredungUngehorsam (tat : Datum) (verabredetNach14 : Bool) (andere : Nat) (m : BefehlMangel) (r : Reue) (unter21 : Bool) :
    Rahmen :=
  if Datum.lt tat geltungsbeginn1975 then .offen
  else if !verabredetNach14 || decide (andere < 2) then .keinTatbestand
  else if befehlStraflosFestgestellt m then .straflos
  else match r.straflos with
    | .ja => .straflos
    | .offen => .offen
    | .nein => entscheide false .ja .nein unter21 (.bisZu 24)

/-- Mit nur einem anderen Soldaten ist § 16 nicht erfüllt. -/
theorem verabredung_ungehorsam_ein_anderer (tat : Datum) (h : Datum.lt tat geltungsbeginn1975 = false) (v u : Bool) (m : BefehlMangel)
    (r : Reue) : verabredungUngehorsam tat v 1 m r u = .keinTatbestand := by
  cases v <;> simp [verabredungUngehorsam, h]

example : verabredungUngehorsam ⟨2026, 3, 1⟩ true 2 beispielBefehlOhneMangel beispielKeineReue false = .bisZu 24 := by decide
example : verabredungUngehorsam ⟨2026, 3, 1⟩ true 1 beispielBefehlOhneMangel beispielKeineReue false = .keinTatbestand := by decide
example : verabredungUngehorsam ⟨2026, 3, 1⟩ true 2 beispielBefehlOhneMangel { beispielKeineReue with aufgegeben := true } false
    = .straflos := by decide
example : verabredungUngehorsam ⟨2026, 3, 1⟩ true 2 beispielBefehlOhneMangel { beispielKeineReue with verhindert := true } false
    = .offen := by decide
example : verabredungUngehorsam ⟨2026, 3, 1⟩ true 2 { beispielBefehlOhneMangel with menschenwuerdeVerletzt := true }
    beispielKeineReue false = .straflos := by decide

/-- § 18, Meuterei: in Gemeinschaft mit mindestens einem Soldaten durch Gewalt oder gefährliche Drohung einen Vorgesetzten, Ranghöheren oder
    eine Wache am Dienst hindern oder zu einem Verhalten zwingen wollen, oder sich Befehlsbefugnis anmaßen. Fünf bis zehn Jahre.

@key 10005361/p18/t1
@key 10005361/p18/z1
@key 10005361/p18/z2
@key 10005361/p18/s1 -/
def meutereiRahmen (tat : Datum) (andere : Nat) (gewaltOderDrohung hindernOderZwingen befehlsanmassung : Bool) (unter21 : Bool) :
    Rahmen :=
  entscheide (Datum.lt tat geltungsbeginn1975) (ofBool (decide (1 ≤ andere) && gewaltOderDrohung && (hindernOderZwingen || befehlsanmassung)))
    .nein unter21 (.vonBis 60 120)

/-- Ein anderer Soldat genügt für die Meuterei, ohne Gewalt oder Drohung gibt es sie nicht. -/
theorem meuterei_ein_anderer_genuegt :
    meutereiRahmen ⟨2026, 3, 1⟩ 1 true true false false = .vonBis 60 120 ∧
      meutereiRahmen ⟨2026, 3, 1⟩ 0 true true false false = .keinTatbestand ∧
      meutereiRahmen ⟨2026, 3, 1⟩ 5 false true true false = .keinTatbestand := by decide

/-- § 19, Verabredung zur Meuterei (mindestens ein anderer Soldat), bis zu drei Jahre; tätige Reue nach Abs 2.

@key 10005361/p19/abs1
@key 10005361/p19/abs2 -/
def verabredungMeuterei (tat : Datum) (verabredet : Bool) (andere : Nat) (r : Reue) (unter21 : Bool) : Rahmen :=
  if Datum.lt tat geltungsbeginn1975 then .offen
  else if !verabredet || decide (andere < 1) then .keinTatbestand
  else match r.straflos with
    | .ja => .straflos
    | .offen => .offen
    | .nein => entscheide false .ja .nein unter21 (.bisZu 36)

/-- Aufgeben lässt bei jeder Verabredung zur Meuterei straflos. -/
theorem meuterei_verabredung_aufgegeben (tat : Datum) (h : Datum.lt tat geltungsbeginn1975 = false) (n : Nat) (hn : 1 ≤ n) (r : Reue)
    (hr : r.aufgegeben = true) (u : Bool) : verabredungMeuterei tat true n r u = .straflos := by
  have : ¬ n < 1 := by omega
  simp [verabredungMeuterei, Reue.straflos, h, this, hr]

example : verabredungMeuterei ⟨2026, 3, 1⟩ true 1 beispielKeineReue false = .bisZu 36 := by decide
example : verabredungMeuterei ⟨2026, 3, 1⟩ true 0 beispielKeineReue false = .keinTatbestand := by decide
example : verabredungMeuterei ⟨2026, 3, 1⟩ false 3 beispielKeineReue false = .keinTatbestand := by decide
example : verabredungMeuterei ⟨2026, 3, 1⟩ true 3 { beispielKeineReue with unterbliebenOhneZutun := true } false = .bisZu 36 := by decide

/-- § 20, gemeinschaftlicher Angriff auf militärische Vorgesetzte: Zusammenrottung mit mindestens zwei anderen Soldaten (RS0087253),
    mit vereinten Kräften, im Dienst oder mit Beziehung auf den Dienst, gegen einen Vorgesetzten, Ranghöheren oder eine Wache; das Grunddelikt ist
    gegen Leib und Leben oder gegen die Freiheit, kann nur vorsätzlich begangen werden und ist mit mehr als einjähriger Freiheitsstrafe bedroht
    (`grundHoechstMonate > 12`). Ein Jahr bis zehn Jahre.

@key 10005361/p20/t1 -/
def angriffRahmen (tat : Datum) (andere : Nat) (vereinteKraefte dienstbezug gegenVorgesetzteOderWache leibLebenFreiheit nurVorsaetzlich
    unter21 : Bool) (grundHoechstMonate : Nat) : Rahmen :=
  entscheide (Datum.lt tat geltungsbeginn1975)
    (ofBool (decide (2 ≤ andere) && vereinteKraefte && dienstbezug && gegenVorgesetzteOderWache && leibLebenFreiheit &&
      nurVorsaetzlich && decide (12 < grundHoechstMonate))) .nein unter21 (.vonBis 12 120)

/-- Ein Grunddelikt mit höchstens einem Jahr genügt nicht (mehr als einjährig). -/
theorem angriff_grunddelikt_ein_jahr (tat : Datum) (h : Datum.lt tat geltungsbeginn1975 = false) (n : Nat) (v d g l w u : Bool) :
    angriffRahmen tat n v d g l w u 12 = .keinTatbestand := by
  simp [angriffRahmen, entscheide, ofBool, h]

example : angriffRahmen ⟨2026, 3, 1⟩ 2 true true true true true false 13 = .vonBis 12 120 := by decide
example : angriffRahmen ⟨2026, 3, 1⟩ 2 true true true true true false 12 = .keinTatbestand := by decide
example : angriffRahmen ⟨2026, 3, 1⟩ 1 true true true true true false 60 = .keinTatbestand := by decide

/-- **Rechtsprechungssatz** (OGH RS0087253, ECLI:AT:OGH0002:1981:RS0087253): Eine Zusammenrottung braucht mindestens drei Personen.
    Mit weniger als zwei anderen Soldaten ist § 20 nie erfüllt, was immer sonst geschieht. -/
theorem zusammenrottung_braucht_drei (tat : Datum) (h : Datum.lt tat geltungsbeginn1975 = false) (n : Nat) (hn : n < 2)
    (v d g l w u : Bool) (m : Nat) : angriffRahmen tat n v d g l w u m = .keinTatbestand := by
  have : ¬ 2 ≤ n := by omega
  simp [angriffRahmen, entscheide, ofBool, this, h]

example : angriffRahmen ⟨2026, 3, 1⟩ 0 true true true true true false 120 = .keinTatbestand := by decide

/-- § 21, Verabredung zum gemeinschaftlichen Angriff (mindestens zwei andere Soldaten), bis zu zwei Jahre; tätige Reue nach Abs 2.

@key 10005361/p21/abs1
@key 10005361/p21/abs2 -/
def verabredungAngriff (tat : Datum) (verabredet : Bool) (andere : Nat) (r : Reue) (unter21 : Bool) : Rahmen :=
  if Datum.lt tat geltungsbeginn1975 then .offen
  else if !verabredet || decide (andere < 2) then .keinTatbestand
  else match r.straflos with
    | .ja => .straflos
    | .offen => .offen
    | .nein => entscheide false .ja .nein unter21 (.bisZu 24)

/-- Mit nur einem anderen Soldaten ist § 21 nicht erfüllt. -/
theorem verabredung_angriff_ein_anderer (tat : Datum) (h : Datum.lt tat geltungsbeginn1975 = false) (v u : Bool) (r : Reue) :
    verabredungAngriff tat v 1 r u = .keinTatbestand := by
  cases v <;> simp [verabredungAngriff, h]

example : verabredungAngriff ⟨2026, 3, 1⟩ true 2 beispielKeineReue false = .bisZu 24 := by decide
example : verabredungAngriff ⟨2026, 3, 1⟩ true 2 { beispielKeineReue with unterbliebenOhneZutun := true, ernstlichBemueht := true } false
    = .straflos := by decide
example : verabredungAngriff ⟨2026, 3, 1⟩ true 2 beispielKeineReue true = .offen := by decide

/-- § 22: `vorsaetzlich` (§ 1 MilStG, § 7 Abs 1 StGB; bei Z 2 der Vorsatz der Misshandlung); `bezugDienst`: im Dienst, mit Beziehung auf den Dienst **oder** wegen der dienstlichen Stellung des Angegriffenen;
    `gegenVorgesetzteOderWache`; Handlungen: `verletzt` (am Körper verletzt oder Gesundheit geschädigt), `misshandeltUndVerletzt`
    (misshandelt und dadurch fahrlässig verletzt), `taetlich` (tätlich angegriffen). Bis zu einem Jahr, subsidiär.

@key 10005361/p22/t1
@key 10005361/p22/z1
@key 10005361/p22/z2
@key 10005361/p22/z3
@key 10005361/p22/s1 -/
def angriffVorgesetzter (tat : Datum) (vorsaetzlich bezugDienst gegenVorgesetzteOderWache verletzt misshandeltUndVerletzt taetlich : Bool)
    (strengerAnderswo : Wertung) (unter21 : Bool) : Rahmen :=
  entscheide (Datum.lt tat geltungsbeginn1975)
    (ofBool (vorsaetzlich && bezugDienst && gegenVorgesetzteOderWache && (verletzt || misshandeltUndVerletzt || taetlich)))
    strengerAnderswo unter21 (.bisZu 12)

/-- **Anwendung** von OGH RS0087213 (der fehlende Ungehorsam ist Eingabe, ECLI:AT:OGH0002:1983:RS0087213): Wer den Befehl befolgt und sich nur durch eine tätliche
    Beleidigung dagegen wendet, ist nicht nach § 12 strafbar (`ungehorsamRahmen` ohne Ungehorsam), wohl aber nach § 22. -/
theorem befolgt_und_taetlich (tat : Datum) (h1 : Datum.lt tat geltungsbeginn1975 = false)
    (h2 : Datum.lt tat AustrianLawLean.MilStG.Strafrahmen.geltungsbeginn = false) (g u : Bool) (m : BefehlMangel) :
    AustrianLawLean.MilStG.Strafrahmen.ungehorsamRahmen tat false g u m = .keinTatbestand ∧
      angriffVorgesetzter tat true true true false false true .nein false = .bisZu 12 := by
  refine ⟨by simp [AustrianLawLean.MilStG.Strafrahmen.ungehorsamRahmen, h2], ?_⟩
  simp [angriffVorgesetzter, entscheide, ofBool, h1]

example : angriffVorgesetzter ⟨2026, 3, 1⟩ true true true false false true .nein false = .bisZu 12 := by decide
example : angriffVorgesetzter ⟨2026, 3, 1⟩ true true true true false false .ja false = .verdraengt := by decide
example : angriffVorgesetzter ⟨2026, 3, 1⟩ true true true false false false .nein false = .keinTatbestand := by decide
example : angriffVorgesetzter ⟨2026, 3, 1⟩ true false true true false false .nein false = .keinTatbestand := by decide
example : angriffVorgesetzter ⟨2026, 3, 1⟩ false true true true false false .nein false = .keinTatbestand := by decide

/-- § 23: `vorstrafen` ist die Zahl der Disziplinarstrafen wegen eines Verhaltens derselben Art (mehr als eine, also mindestens zwei);
    `untauglichDurchRausch`: im Dienst durch Alkohol oder ein anderes berauschendes Mittel wenigstens fahrlässig ganz oder teilweise
    dienstuntauglich; `nachParagraph10`: die Tat ist nach § 10 mit Strafe bedroht (dann gilt § 23 nicht). Bis zu sechs Monate.

@key 10005361/p23/t1 -/
def berauschungRahmen (tat : Datum) (vorstrafen : Nat) (untauglichDurchRausch nachParagraph10 unter21 : Bool) : Rahmen :=
  entscheide (Datum.lt tat geltungsbeginn1975) (ofBool (decide (2 ≤ vorstrafen) && untauglichDurchRausch))
    (ofBool nachParagraph10) unter21 (.bisZu 6)

/-- Nach nur einer früheren Disziplinarstrafe ist § 23 nicht erfüllt. -/
theorem berauschung_eine_vorstrafe (tat : Datum) (h : Datum.lt tat geltungsbeginn1975 = false) (a b c : Bool) :
    berauschungRahmen tat 1 a b c = .keinTatbestand := by
  cases b <;> simp [berauschungRahmen, entscheide, ofBool, h]

example : berauschungRahmen ⟨2026, 3, 1⟩ 2 true false false = .bisZu 6 := by decide
example : berauschungRahmen ⟨2026, 3, 1⟩ 2 true true false = .verdraengt := by decide
example : berauschungRahmen ⟨2026, 3, 1⟩ 2 false false false = .keinTatbestand := by decide

end AustrianLawLean.MilStG.Ordnung
