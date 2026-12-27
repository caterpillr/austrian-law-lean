import AustrianLawLean.Grundlagen.Fristende

/-!
# Vorarlberger Jagdgesetz: Abschussplanung, Erfüllung, Meldung und Strafen (§§ 37 bis 40, 42, 68)

Fassung: RIS, Landesrecht Vorarlberg, Gesetz über das Jagdwesen, Gesetzesnummer 20000567, abgefragt am 27. Dezember 2026:
§ 37 (`LVB40007376`), § 38 (`LVB40045087`), § 39 (`LVB40045700`), § 40 (`LVB40045701`), § 42 (`LVB40041914`), § 68 (`LVB40045704`).

Zitate:
* **§ 37 Abs 1:** „Der Abschuß des Rot-, Reh-, Gams- und Steinwildes hat jedenfalls im Rahmen eines Abschußplanes zu erfolgen.“
* **§ 38 Abs 4:** „Beim Rotwild ist von dem gemäß Abs. 1 festgesetzten Mindestabschuss auszugehen. Dieser darf um höchstens 5 v.H.
  unterschritten werden.“
* **§ 38 Abs 4:** „Die Behörde hat bis zum 30. April jedes zweiten Jahres“
* **§ 39 Abs 1:** „Der Jagdnutzungsberechtigte hat den für sein Jagdgebiet festgesetzten Mindestabschuss bis zum Beginn der Schonzeit zu
  erfüllen.“
* **§ 40 Abs 1:** „Augenscheinlich krankes oder verletztes Wild, dessen Überleben nicht zu erwarten ist, darf ungeachtet der Schonzeit und
  des Abschussplanes erlegt werden, wenn dies zur Beendigung seiner Qualen notwendig ist“
* **§ 42 Abs 1:** „Die Abschussliste für das abgelaufene Jagdjahr ist bis spätestens 10. April der Behörde zu übermitteln.“
* **§ 42 Abs 2:** „Jeder Abschuss von Wild, welcher dem Abschussplan unterliegt, ist innerhalb einer Woche der Behörde schriftlich zu
  melden.“
* **§ 68 Abs 1:** „Mit einer Geldstrafe bis zu 7.000 Euro ist von der Behörde zu bestrafen, wer“
* **§ 68 Abs 2:** „Mit einer Geldstrafe bis zu 700 Euro ist von der Behörde zu bestrafen, wer“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

VwGH 7. 11. 2022, Ra 2022/03/0160 (ECLI:AT:VWGH:2022:RA2022030160.L01): »Ein Verschulden an der Nichterfüllung des bewilligten
(vorgeschriebenen) Abschusses ist dann nicht gegeben, wenn die Erfüllung des Abschusses objektiv unmöglich ist.« Das Modell führt
die objektive Unmöglichkeit als Eingabe (`nichterfuellungStrafbar`); ob sie vorliegt, ist eine jagdfachliche Frage.
VwGH 24. 1. 2001, 97/03/0186 (ECLI:AT:VWGH:2001:1997030186.X01): Die Nichterfüllung ist ein Ungehorsamsdelikt.

Abgefragt am 27. Dezember 2026 (VwGH, ‚JagdG Vlbg §38‘ 4 Treffer, ‚JagdG Vlbg 1988 §39‘ 6 Treffer).

## Befunde

* **Höchstens 5 % unter dem Rotwild-Mindestabschuss (`fuenf_prozent_grenze_vbg`):** Bei 100 Stück darf die Behörde 95 festlegen, 94 nicht;
  bei 10 Stück nur 10.
* **Vorzeigepflicht (`vorzeigen_maennlich_nur_einjaehrig_vor_august`):** Männliches Schalenwild über einem Jahr muss nur dann
  vorgezeigt werden, wenn es einjähriges Rotwild ist, das vor dem 1. August erlegt wurde.

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* Ob ‚einjähriges Rotwild‘ in lit a ein Stück im zweiten Lebensjahr meint; das Modell nimmt `einjaehrigesRotwild` als Eingabe.
* Ob die 5 % auf den Wert je Geschlecht und Altersklasse oder auf die Summe gehen; das Modell rechnet die Zahlen, die man ihm gibt.

## Geltungsbeginn

Gerechnet werden die geltenden Fassungen: §§ 39, 40 und 68 seit 22. April 2026, § 38 seit 16. Juli 2025, § 42 seit
8. Dezember 2021. `planErlassRechtzeitig`, `listeRechtzeitig`, `meldungRechtzeitig` und die Formen `…Am` geben für frühere Tage
`none`; die Formen `…Am` nehmen dafür einheitlich den 22. April 2026. Die Funktionen ohne Tag geben nur die Regel dieser
Fassungen wieder.

## Nicht modelliert

* § 38 Abs 1 bis 3, 5 bis 8 (Verordnungsverfahren, Mehrabschuss, Besprechungen), § 39 Abs 1a und 2 (Reihenfolge, Nachfrist), welche Teiltermine die Verordnung nach § 39 Abs 1 Satz 2 setzt (Eingabe), § 40 Abs 1 Satz 2 bis 4 und Abs 2 (Pflichten
  beim Hegeabschuss), § 41 und
  § 41a (Schadwild), § 42 Abs 3 bis 5 (Kontrollorgane), § 68 Abs 3 und 4 (Verfall und Entzug).
* Verschulden, Strafbemessung, Verjährung; die Gebote und Verbote des § 27 (Abs 1 im Gesetz selbst, Abs 2 und 3 durch Verordnung).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 37 bis 40, 42, 68 Vorarlberger Jagdgesetz: Abschussplan, 5 % beim Rotwild, Meldung binnen einer Woche, Vorzeigepflicht, Strafen | `fuenf_prozent_grenze_vbg`, `vorzeigen_maennlich_nur_einjaehrig_vor_august`

namespace AustrianLawLean.VbgJagdG.Abschuss

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (rechtzeitigMitOderOhneVerschiebung)

/-- Ab wann § 42 gerechnet wird. -/
def geltungAb42 : Datum := ⟨2021, 12, 8⟩

/-- Ab wann § 38 gerechnet wird. -/
def geltungAb38 : Datum := ⟨2025, 7, 16⟩

/-- Wildarten in § 37. -/
inductive Wild where
  | rot
  | reh
  | gams
  | stein
  | sonstiges
  deriving DecidableEq, Repr

/-- § 37 Abs 1: Muss der Abschuss im Rahmen eines Abschussplanes erfolgen (außerhalb von Freizonen)? Für Rot-, Reh-, Gams- und
    Steinwild jedenfalls, für sonstige Wildarten nur, wenn die Verordnung es festlegt (`perVerordnung`). `inFreizone`: Freizone für
    diese Wildart; ob die Freizonen-Ausnahme des Satzes 1 auch das „jedenfalls“ des Satzes 2 einschränkt, ist `offen`. -/
def planNoetig (w : Wild) (inFreizone perVerordnung : Bool) : Wertung :=
  if w != .sonstiges then (if inFreizone then .offen else .ja)
  else if !inFreizone && perVerordnung then .ja else .nein

/-- § 38 Abs 4: Darf die Behörde beim Rotwild `neu` als Mindestabschuss festsetzen, wenn die Verordnung der Landesregierung
    `vorgabe` vorsieht? Nicht mehr als 5 % darunter. -/
def unterschreitungZulaessig (vorgabe neu : Nat) : Bool := decide (vorgabe * 95 ≤ neu * 100)

/-- § 38 Abs 4 und 7: Erlass des Abschussplans bis 30. April; konnten die Verhältnisse für Stein- oder Gamswild im April
    wegen besonderer Umstände nicht ermittelt werden (`steinGamsVerhindert`, für dieses Wild), bis 31. Juli. -/
def planErlassRechtzeitig (jahr : Nat) (steinGamsVerhindert : Bool) (tag : Datum) : Option Wertung :=
  if Datum.le geltungAb38 tag && Datum.le geltungAb38 (if steinGamsVerhindert then ⟨jahr, 7, 31⟩ else ⟨jahr, 4, 30⟩) then
    some (rechtzeitigMitOderOhneVerschiebung (if steinGamsVerhindert then ⟨jahr, 7, 31⟩ else ⟨jahr, 4, 30⟩) tag)
  else none

/-- § 39 Abs 1 und § 68 Abs 1 lit h: Ist die Nichterfüllung des Mindestabschusses strafbar? Versäumt ist er, wenn er bei Beginn der
    Schonzeit nicht erfüllt ist oder ein Teiltermin versäumt wurde, den eine Verordnung nach § 39 Abs 1 Satz 2 setzt (`teiltermin`,
    auch bei später erfüllter Gesamtzahl). `objektivUnmoeglich` schließt das
    Verschulden aus (VwGH Ra 2022/03/0160); ob der Jagdnutzungsberechtigte sonst entlastet ist, ist offen (Ungehorsamsdelikt,
    § 5 Abs 1 VStG). -/
def nichterfuellungStrafbar (mindest erlegt : Nat) (schonzeitBegonnen : Bool) (teiltermin objektivUnmoeglich : Wertung) : Wertung :=
  match (if schonzeitBegonnen && decide (erlegt < mindest) then Wertung.ja else teiltermin) with
  | .nein => .nein
  | _ => match objektivUnmoeglich with
    | .ja => .nein
    | _ => .offen

/-- § 40 Abs 1: Hegeabschuss: augenscheinlich krankes oder verletztes Wild, dessen Überleben nicht zu erwarten ist, wenn es zur
    Beendigung der Qualen notwendig ist; „dies gilt auch für verwaistes Wild“, außer Großraubwild. Ob verwaistes Wild auch ohne
    Qualen erlegt werden darf, ist `offen`. `nein` heißt nur: § 40 Abs 1 erlaubt es nicht. -/
def hegeabschussErlaubt (krankOderVerletztOhneUeberleben notwendig verwaist grossraubwild : Bool) : Wertung :=
  if krankOderVerletztOhneUeberleben && notwendig then .ja
  else if verwaist && !grossraubwild then (if notwendig then .ja else .offen)
  else .nein

/-- § 42 Abs 1: Abschussliste bis 10. April an die Behörde. -/
def listeRechtzeitig (jahr : Nat) (tag : Datum) : Option Wertung :=
  if Datum.le geltungAb42 tag && Datum.le geltungAb42 ⟨jahr, 4, 10⟩ then some (rechtzeitigMitOderOhneVerschiebung ⟨jahr, 4, 10⟩ tag) else none

/-- § 42 Abs 2 Satz 1: Meldung binnen einer Woche ab dem Abschuss, für Wild, das dem Abschussplan unterliegt (Voraussetzung). -/
def meldungRechtzeitig (abschuss meldung : Datum) : Option Wertung :=
  if Datum.le geltungAb42 abschuss && Datum.le abschuss meldung then
    some (rechtzeitigMitOderOhneVerschiebung (Datum.plusTage abschuss 7) meldung)
  else none

/-- Ein Stück Schalenwild, das vorzuzeigen sein kann (§ 42 Abs 2). -/
structure Stueck where
  maennlich : Bool
  /-- Älter als ein Jahr. -/
  aelterAlsEinJahr : Bool
  /-- Einjähriges Rotwild. -/
  einjaehrigesRotwild : Bool
  /-- Erlegungstag vor dem 1. August. -/
  vorAugust : Bool
  /-- Gams- oder Steinwild. -/
  gamsOderStein : Bool
  /-- Kitz. -/
  kitz : Bool

/-- § 42 Abs 2: Muss das erlegte Schalenwild dem Kontrollorgan vorgezeigt werden? Ausgenommen: männliches Schalenwild über einem
    Jahr (außer einjähriges Rotwild, vor dem 1. August erlegt) und weibliches Gams- und Steinwild (außer Kitze). -/
def vorzeigenNoetig (s : Stueck) : Bool :=
  if s.maennlich then !(s.aelterAlsEinJahr && !(s.einjaehrigesRotwild && s.vorAugust))
  else !(s.gamsOderStein && !s.kitz)

/-- Art eines Verstoßes nach § 68. -/
inductive Tat where
  /-- Abs 1 lit h und i: Höchstabschuss, Mindestabschuss, Schadwild. -/
  | abschussplan
  /-- Abs 2 lit k und l: Hegeabschuss, Abschussliste, Vorzeigen, Meldung. -/
  | meldung
  deriving DecidableEq, Repr

/-- § 68: Höchststrafe in Euro. -/
def strafeMaxEuro : Tat → Nat
  | .abschussplan => 7000
  | .meldung => 700

/-- § 38 Abs 4: 95 von 100 ja, 94 nein; bei zehn Stück keine Unterschreitung. -/
theorem fuenf_prozent_grenze_vbg :
    unterschreitungZulaessig 100 95 = true ∧ unterschreitungZulaessig 100 94 = false ∧
    unterschreitungZulaessig 20 19 = true ∧ unterschreitungZulaessig 10 9 = false ∧ unterschreitungZulaessig 10 10 = true := by
  decide

/-- § 38 Abs 4: Mehr festsetzen als die Vorgabe ist immer innerhalb der Grenze. -/
theorem vorgabe_eingehalten (v n : Nat) (h : v ≤ n) : unterschreitungZulaessig v n = true := by
  simp only [unterschreitungZulaessig, decide_eq_true_eq]
  omega

/-- § 42 Abs 2: Älteres männliches Wild ist nur als einjähriges Rotwild vor August vorzuzeigen. -/
theorem vorzeigen_maennlich_nur_einjaehrig_vor_august (s : Stueck) (hm : s.maennlich = true) (ha : s.aelterAlsEinJahr = true) :
    vorzeigenNoetig s = (s.einjaehrigesRotwild && s.vorAugust) := by
  simp [vorzeigenNoetig, hm, ha]

/-- § 39 Abs 1: Ein erfüllter Mindestabschuss ohne versäumten Teiltermin ist nicht strafbar. -/
theorem erfuellt_nie_strafbar (m e : Nat) (b : Bool) (u : Wertung) (h : m ≤ e) : nichterfuellungStrafbar m e b .nein u = .nein := by
  have h' : ¬ e < m := by omega
  simp [nichterfuellungStrafbar, h']

/-- Pflichten und Strafen. -/
example :
    planNoetig .rot false false = .ja ∧ planNoetig .stein false false = .ja ∧ planNoetig .rot true false = .offen ∧
    planNoetig .sonstiges false false = .nein ∧ planNoetig .sonstiges false true = .ja ∧ planNoetig .sonstiges true true = .nein ∧
    nichterfuellungStrafbar 5 4 true .nein .ja = .nein ∧ nichterfuellungStrafbar 5 4 true .nein .nein = .offen ∧
    nichterfuellungStrafbar 5 4 true .nein .offen = .offen ∧ nichterfuellungStrafbar 5 5 true .nein .nein = .nein ∧
    nichterfuellungStrafbar 5 4 false .nein .nein = .nein ∧ nichterfuellungStrafbar 5 4 false .offen .nein = .offen ∧
    nichterfuellungStrafbar 5 5 true .ja .nein = .offen ∧ nichterfuellungStrafbar 5 5 true .ja .ja = .nein ∧
    hegeabschussErlaubt true true false false = .ja ∧ hegeabschussErlaubt true false false false = .nein ∧
    hegeabschussErlaubt false true true false = .ja ∧ hegeabschussErlaubt false true true true = .nein ∧
    hegeabschussErlaubt false false true false = .offen ∧
    vorzeigenNoetig ⟨true, false, false, true, false, false⟩ = true ∧
    vorzeigenNoetig ⟨true, true, true, false, false, false⟩ = false ∧
    vorzeigenNoetig ⟨true, true, true, true, false, false⟩ = true ∧
    vorzeigenNoetig ⟨false, true, false, false, true, false⟩ = false ∧
    vorzeigenNoetig ⟨false, false, false, false, true, true⟩ = true ∧
    vorzeigenNoetig ⟨false, true, false, false, false, false⟩ = true ∧
    strafeMaxEuro .abschussplan = 7000 ∧ strafeMaxEuro .meldung = 700 := by
  decide

/-- Fristen: 10. April 2027 ist ein Samstag. -/
example :
    listeRechtzeitig 2027 ⟨2027, 4, 10⟩ = some .ja ∧ listeRechtzeitig 2027 ⟨2027, 4, 12⟩ = some .offen ∧
    listeRechtzeitig 2027 ⟨2027, 4, 13⟩ = some .nein ∧
    meldungRechtzeitig ⟨2027, 10, 4⟩ ⟨2027, 10, 11⟩ = some .ja ∧ meldungRechtzeitig ⟨2027, 10, 4⟩ ⟨2027, 10, 12⟩ = some .nein ∧
    meldungRechtzeitig ⟨2021, 12, 7⟩ ⟨2021, 12, 8⟩ = none ∧
    planErlassRechtzeitig 2027 false ⟨2027, 4, 30⟩ = some .ja ∧ planErlassRechtzeitig 2025 false ⟨2025, 4, 30⟩ = none ∧
    planErlassRechtzeitig 2027 true ⟨2027, 7, 30⟩ = some .ja ∧ meldungRechtzeitig ⟨2027, 10, 4⟩ ⟨2027, 10, 3⟩ = none := by
  decide +kernel

/-! ## Antwort für einen bestimmten Tag

Die Funktionen oben geben die Regel der gerechneten Fassung wieder. Für einen Fall nimmt man die Form `…Am`. -/

/-- Beginn der jüngsten verwendeten Fassungen (§§ 39, 40 und 68); vorsichtshalber Schranke für alle Funktionen ohne eigenen Tag. -/
def geltungAb39 : Datum := ⟨2026, 4, 22⟩

/-- Ein Ergebnis gilt nur ab `geltungAb39`; für frühere Tage `none`. -/
def amStichtag {α : Type} (stichtag : Datum) (x : α) : Option α :=
  if Datum.le geltungAb39 stichtag then some x else none

/-- `planNoetig` für den Tag `stichtag`; `none` vor `geltungAb39`. -/
def planNoetigAm (stichtag : Datum) (w : Wild) (inFreizone perVerordnung : Bool) : Option Wertung :=
  amStichtag stichtag (planNoetig w inFreizone perVerordnung)

/-- `unterschreitungZulaessig` für den Tag `stichtag`; `none` vor `geltungAb39`. -/
def unterschreitungZulaessigAm (stichtag : Datum) (vorgabe neu : Nat) : Option Bool :=
  amStichtag stichtag (unterschreitungZulaessig vorgabe neu)

/-- `nichterfuellungStrafbar` für den Tag `stichtag`; `none` vor `geltungAb39`. -/
def nichterfuellungStrafbarAm (stichtag : Datum) (mindest erlegt : Nat) (schonzeitBegonnen : Bool) (teiltermin objektivUnmoeglich : Wertung) : Option Wertung :=
  amStichtag stichtag (nichterfuellungStrafbar mindest erlegt schonzeitBegonnen teiltermin objektivUnmoeglich)

/-- `hegeabschussErlaubt` für den Tag `stichtag`; `none` vor `geltungAb39`. -/
def hegeabschussErlaubtAm (stichtag : Datum) (krankOderVerletztOhneUeberleben notwendig verwaist grossraubwild : Bool) : Option Wertung :=
  amStichtag stichtag (hegeabschussErlaubt krankOderVerletztOhneUeberleben notwendig verwaist grossraubwild)

/-- `vorzeigenNoetig` für den Tag `stichtag`; `none` vor `geltungAb39`. -/
def vorzeigenNoetigAm (stichtag : Datum) (s : Stueck) : Option Bool :=
  amStichtag stichtag (vorzeigenNoetig s)

/-- `strafeMaxEuro` für den Tag `stichtag`; `none` vor `geltungAb39`. -/
def strafeMaxEuroAm (stichtag : Datum) (x : Tat) : Option Nat :=
  amStichtag stichtag (strafeMaxEuro x)

/-- 21. und 22. April 2026. -/
theorem stichtag_grenze_vbg_abschuss :
    unterschreitungZulaessigAm ⟨2026, 4, 21⟩ 100 95 = none ∧ unterschreitungZulaessigAm ⟨2026, 4, 22⟩ 100 95 = some true := by decide

end AustrianLawLean.VbgJagdG.Abschuss
