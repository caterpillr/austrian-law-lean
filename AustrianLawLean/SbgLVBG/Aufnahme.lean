import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.Grundlagen.Kuendigungstermin

/-!
# Salzburger Landes-Vertragsbedienstetengesetz 2000 (L-VBG): Aufnahme, Informationen, Verwendungsänderung

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Landesrecht Salzburg, Landes-Vertragsbedienstetengesetz 2000, Gesetzesnummer 20000034, § 8 (`LSB40024164`, ab
1. 8. 2020), § 9 (`LSB40027286`, ab 8. 7. 2023) und § 14a (`LSB40025062`, ab 1. 7. 2021), Abruf vom 31. Dezember 2026.
Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

Zitate:
* **§ 8 Abs 1 Z 4**: „ein Lebensalter von mindestens 18 Jahren.“ **Abs 4**: „ein Lebensalter von mindestens 15 Jahren oder die
  Erfüllung der Schulpflicht. Ein Absehen von diesem Erfordernis ist nicht zulässig.“
* **§ 8 Abs 3**: „Wenn geeignete Bewerber, die das betreffende Erfordernis erfüllen, nicht zur Verfügung stehen, kann die
  Landesregierung von den Voraussetzungen des Abs 1 Z 2 bis 4 in begründeten Ausnahmefällen absehen.“
* **§ 9 Abs 3**: „zwischen dem ersten Arbeitstag und spätestens am siebten Kalendertag“, die übrigen Informationen „innerhalb
  eines Monats ab dem ersten Tag des Dienstverhältnisses“.
* **§ 9 Abs 5**: „nicht mehr als vier aufeinanderfolgende Wochen“.
* **§ 14a Abs 2**: „ist eine Abberufung ohne Zustimmung des Vertragsbediensteten nur bei Vorliegen eines wichtigen dienstlichen
  Interesses (§ 7b Abs 3 L-BG) zulässig.“ **Abs 4 Z 1**: „die Dauer von drei Monaten nicht übersteigt“.

@nicht-modelliert 20000034/p8/abs1/s1: Absehen von der vollen Handlungsfähigkeit im Einzelfall; ohne sie lautet die Antwort nur „bei Ausnahme“, ob die Behörde absieht, bleibt Ermessen.
@nicht-modelliert 20000034/p8/abs2/satz2: geringerer Umfang der Deutschkenntnisse; Teil der Eignung (Eingabe geeignet), das Maß ist Beurteilung.
@nicht-modelliert 20000034/p8/abs5: Ermächtigung zu Strafregisterauskünften; kein Aufnahmehindernis aus diesem Absatz.
@nicht-modelliert 20000034/p9/abs1: Inhalt der Informationen; gerechnet ist nur ihre Frist (Abs 3), nicht ob alle Punkte enthalten sind.
@nicht-modelliert 20000034/p9/abs2: Hinweis auf Gesetz und Verordnungen ist eine Form der Information, ohne Fristfolge.
@nicht-modelliert 20000034/p9/abs4/satz2: Inhalt der Angaben vor der Abreise (Z 1 bis 4); nur die Pflicht (Dauer über vier Wochen) ist gerechnet.
@nicht-modelliert 20000034/p9/abs4/z1: Inhalt der Angabe.
@nicht-modelliert 20000034/p9/abs4/z2: Inhalt der Angabe.
@nicht-modelliert 20000034/p9/abs4/z3: Inhalt der Angabe.
@nicht-modelliert 20000034/p9/abs4/z4: Inhalt der Angabe.
@nicht-modelliert 20000034/p9/abs4/s1: Form der Angaben nach Z 2.

## Geltungsbeginn

§§ 8, 9 und 14a gelten in den gelesenen Fassungen seit dem genannten Tag. Nach § 87 Abs 34 L-VBG (LGBl. Nr. 68/2026) entfallen
die §§ 1 bis 21 mit 1. 7. 2027. Funktionen mit `stichtag` geben außerhalb dieser Zeiträume `none`. § 9 Abs 3 und 4 gelten für vor
dem 1. 8. 2022 begonnene Dienstverhältnisse und Entsendungen nur auf Verlangen (§ 87 Abs 26). Für Beginn vom 1. 8. 2022 bis
7. 7. 2023 galt die frühere, nicht gelesene Fassung; die Funktionen geben für jeden Beginn vor dem 8. 7. 2023 `none`.

## Lesarten

* **§ 8 Abs 3 und Schlussteil des Abs 1.** Das Absehen von den Z 2 bis 4 steht im Ermessen (‚kann‘), der Entfall der vollen
  Handlungsfähigkeit im Einzelfall ebenso. Fehlt eine dieser Voraussetzungen, ist das Ergebnis `nurBeiAusnahme`, nie ein
  Aufnahmeverbot. Das Verbot des Absehens in Abs 4 Satz 2 liest das Modell auf das Mindestalter des Abs 4, nicht auf Z 2 und 3.
* **Alter am 29. Februar.** Wer am 29. Februar geboren ist, erreicht das Alter in einem Jahr ohne diesen Tag am 28. Februar oder am
  1. März: Am 28. Februar ist die Antwort `offen`.
* **Siebter Kalendertag.** Der erste Arbeitstag ist der erste Kalendertag (Ende am sechsten Tag danach). Ob statt dessen sieben
  Tage nach dem ersten Arbeitstag zu zählen sind, sagt der Text nicht: Am siebten Tag danach ist die Antwort `offen`.
* **Monatsfrist.** Gerechnet wird nach § 903 ABGB in der Weise der übrigen Module (`Grundlagen.Kuendigungstermin.monatsfrist`).
* **Siebentagesfrist am freien Tag.** Ob sie sich verschiebt, sagt der Text nicht: zwischen rechnerischem und verschobenem Ende `offen`.

## Rechtsprechung

Gesucht am 31. Dezember 2026 im RIS (Norm ‚Slbg LVBG 2000‘ bei VwGH und OGH; Suchwörter ‚Landes-Vertragsbedienstetengesetz‘ und
‚Salzburg‘): zwei Rechtssätze des VwGH zu §§ 54 und 16, keiner zu den §§ 8, 9 oder 14a.

## Befunde

* **Unter 15 und ohne erfüllte Schulpflicht kann in den Entlohnungsgruppen e, d, p 5 und p 4 nicht abgesehen werden**
  (`sbgAuf_jung_ohne_schulpflicht`).
  In den anderen Gruppen kann die Landesregierung vom Mindestalter 18 absehen (`sbgAuf_unter18_nur_ausnahme`).
* **Eine vorübergehende Verwendung bis drei Monate braucht kein wichtiges dienstliches Interesse** (`sbgAuf_vorlaeufig`).

## Nicht modelliert

* § 8 Abs 2 (Sprachkenntnisse; Teil der fachlichen Eignung), Abs 5 (Auskunft aus dem Strafregister).
* § 9 Abs 1 und 4 (Inhalt der Informationen), Abs 2 (Hinweis auf Gesetz und Verordnungen).
* § 14a: der Begriff des wichtigen dienstlichen Interesses (§ 7b Abs 3 L-BG) und die Voraussetzungen der Zuordnungsänderung
  (§ 9 Abs 8 LB-GG) als Eingaben; ob die neue Verwendung gleichwertig ist, ebenso.
-/

-- Modultabelle: §§ 8, 9, 14a L-VBG 2000 (Aufnahme, Informationen zum Dienstverhältnis, Verwendungsänderung) | `sbgAuf_jung_ohne_schulpflicht`, `sbgAuf_unter18_nur_ausnahme`, `sbgAuf_vorlaeufig`, `sbglvbg_alter_bis_juni_2027`

namespace AustrianLawLean.SbgLVBG.Aufnahme

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (Ende Regel argKalender)
open AustrianLawLean.Grundlagen.Kuendigungstermin (monatsfrist)

/-- Gilt am `stichtag` die gelesene Fassung? `ab` ist ihr Inkrafttreten; das Ende ist der 30. 6. 2027 (§ 87 Abs 34). -/
def inFassung (ab stichtag : Datum) : Bool := Datum.le ab stichtag && Datum.le stichtag ⟨2027, 6, 30⟩

/-! ## § 8: Voraussetzungen der Aufnahme -/

/-- Ist am `stichtag` das Lebensalter `jahre` erreicht? Am 28. Februar für am 29. Februar Geborene offen. -/
def alterErreicht (geburt : Datum) (jahre : Nat) (stichtag : Datum) : Wertung :=
  let jahrestag : Datum := Datum.plusJahre geburt jahre
  if Datum.lt stichtag jahrestag then .nein
  else if geburt.monat = 2 ∧ geburt.tag = 29 ∧ jahrestag.tag = 28 ∧ stichtag = jahrestag then .offen
  else .ja

/-- Bewerbung um die Aufnahme. `niedrigeGruppe`: Entlohnungsgruppe e, d, p 5 oder p 4 (§ 8 Abs 4). -/
structure Bewerbung where
  /-- § 16 L-VBG: Verwendung, die die österreichische Staatsbürgerschaft verlangt. -/
  verwendungNach16 : Bool
  staatsbuergerschaft : Bool
  unbeschraenkterArbeitsmarktzugang : Bool
  /-- Volle Handlungsfähigkeit, abgesehen von der Beschränkung wegen Minderjährigkeit. -/
  vollHandlungsfaehig : Bool
  /-- Persönliche und fachliche Eignung samt besonderen Erfordernissen und Deutschkenntnissen. -/
  geeignet : Wertung
  niedrigeGruppe : Bool
  schulpflichtErfuellt : Bool
  geburt : Datum

/-- Ergebnis: Die Aufnahme scheidet aus, sie ist nur bei einem Absehen (Ermessen) möglich, die Eignung ist offen, oder § 8 steht
nicht entgegen. Ein Anspruch auf Aufnahme folgt daraus nie. -/
inductive Aufnahme where
  | scheidetAus
  | nurBeiAusnahme
  | offen
  | stehtNichtEntgegen
  deriving DecidableEq, Repr

/-- § 8 Abs 1 Z 1: Staatsangehörigkeit und Arbeitsmarktzugang. Davon ist nicht abzusehen.
@key 20000034/p8/abs1/z1/lita
@key 20000034/p8/abs1/z1/litb -/
def staatErfuellt (b : Bewerbung) : Bool :=
  if b.verwendungNach16 then b.staatsbuergerschaft else b.staatsbuergerschaft || b.unbeschraenkterArbeitsmarktzugang

/-- § 8 Abs 1 Z 4 und Abs 4: das Mindestalter; in den niedrigen Gruppen 15 Jahre oder erfüllte Schulpflicht. Nach dem 30. 6. 2027
`offen`.
@key 20000034/p8/abs1/z4
@key 20000034/p8/abs4/satz1 -/
def alterErfuellt (b : Bewerbung) (stichtag : Datum) : Wertung :=
  if Datum.lt ⟨2027, 6, 30⟩ stichtag then .offen
  else if b.niedrigeGruppe then
    if b.schulpflichtErfuellt then .ja else alterErreicht b.geburt 15 stichtag
  else alterErreicht b.geburt 18 stichtag

/-- § 8 Abs 1, 3 und 4.
@key 20000034/p8/abs1/satz1
@key 20000034/p8/abs1/z2
@key 20000034/p8/abs1/z3
@key 20000034/p8/abs2/satz1
@key 20000034/p8/abs3
@key 20000034/p8/abs4/satz2 -/
def aufnahme (stichtag : Datum) (b : Bewerbung) : Option Aufnahme :=
  if !inFassung ⟨2020, 8, 1⟩ stichtag then none
  else some <|
    if !staatErfuellt b then .scheidetAus
    else if b.niedrigeGruppe ∧ alterErfuellt b stichtag = .nein then .scheidetAus
    else if !b.vollHandlungsfaehig ∨ b.geeignet = .nein ∨ alterErfuellt b stichtag = .nein then .nurBeiAusnahme
    else if b.geeignet = .offen ∨ alterErfuellt b stichtag = .offen then .offen
    else .stehtNichtEntgegen

/-! ## § 9: Informationen zum Dienstverhältnis -/

/-- § 87 Abs 26: Für vor dem 1. 8. 2022 begonnene Dienstverhältnisse und Entsendungen nur auf Verlangen. -/
def nurAufVerlangen (beginn : Datum) : Bool := Datum.lt beginn ⟨2022, 8, 1⟩

/-- § 9 Abs 3 Satz 1: Sind die Informationen nach Abs 1 lit a bis e, g, k und l am Tag `tag` noch rechtzeitig? Siebter
Kalendertag, gezählt vom ersten Arbeitstag. `none` auch für einen Beginn vor dem 8. 7. 2023 (vor dem 1. 8. 2022 nur auf
Verlangen, § 87 Abs 26; danach galt die nicht gelesene frühere Fassung).
@key 20000034/p9/abs3/satz1 -/
def kerninfoRechtzeitig (stichtag ersterArbeitstag tag : Datum) : Option Wertung :=
  if !inFassung ⟨2023, 7, 8⟩ stichtag || Datum.lt ersterArbeitstag ⟨2023, 7, 8⟩ then none
  else
    let ende := Datum.toTag ersterArbeitstag + 6
    let spaet := Regel.zivilrecht.verschiebe argKalender true (ende + 1)
    some <|
      if Datum.toTag tag ≤ ende then .ja
      else if Datum.toTag tag ≤ spaet then .offen
      else .nein

/-- § 9 Abs 3 Satz 2: Ende der Monatsfrist ab dem ersten Tag des Dienstverhältnisses.
@key 20000034/p9/abs3/satz2 -/
def uebrigeInfoEnde (stichtag dienstBeginn : Datum) : Option Ende :=
  if inFassung ⟨2023, 7, 8⟩ stichtag && Datum.le ⟨2023, 7, 8⟩ dienstBeginn then some (monatsfrist dienstBeginn 1) else none

/-- § 9 Abs 4 und 5: Zusätzliche Angaben vor der Abreise, wenn die Dienstleistung in einem anderen Staat länger als vier
aufeinanderfolgende Wochen (28 Tage) dauert. `none` außerhalb der Fassung und für Entsendungen, die vor dem 8. 7. 2023
wirksam wurden (vor dem 1. 8. 2022 nur auf Verlangen, § 87 Abs 26 Satz 2; danach frühere Fassung).
@key 20000034/p9/abs4/satz1
@key 20000034/p9/abs5 -/
def auslandsangaben (stichtag entsendungWirksam : Datum) (laengsterZeitraumTage : Nat) : Option Bool :=
  if !inFassung ⟨2023, 7, 8⟩ stichtag || Datum.lt entsendungWirksam ⟨2023, 7, 8⟩ then none
  else some (decide (28 < laengsterZeitraumTage))

/-! ## § 14a: Verwendungsänderung -/

/-- Abberufung von der bisherigen Funktion. -/
structure Abberufung where
  /-- § 14a Abs 1: Die Verwendung umfasst die Teilnahme an hoheitlichen Vollzugsaufgaben. -/
  hoheitlich : Bool
  zustimmung : Bool
  verschlechterungZuErwarten : Bool
  nichtGleichwertig : Bool
  ohneNeueFunktion : Bool
  /-- § 14a Abs 4 Z 1: vorübergehende Verwendung vom ersten bis zum letzten Tag; `none`: nicht vorübergehend. -/
  voruebergehend : Option (Datum × Datum)
  /-- § 14a Abs 4 Z 2: Ende einer vorläufigen höheren Verwendung (Vertretung oder provisorische Führung). -/
  endeVorlaeufigerHoeherer : Bool
  /-- § 14a Abs 2: wichtiges dienstliches Interesse (§ 7b Abs 3 L-BG). -/
  wichtigesInteresse : Wertung
  /-- § 14a Abs 2: die Voraussetzungen der verschlechternden Zuordnungsänderung liegen vor (§ 9 Abs 8 LB-GG), dann jedenfalls ein
  wichtiges Interesse. -/
  zuordnungsaenderung : Bool

/-- § 14a Abs 4: In diesen Fällen ist Abs 2 nicht anzuwenden. ‚nicht übersteigt‘: Der letzte Tag liegt vor dem Tag,
der drei Monate nach dem ersten dieselbe Zahl trägt.
@key 20000034/p14a/abs4/satz1
@key 20000034/p14a/abs4/z1
@key 20000034/p14a/abs4/z2 -/
def abs4Ausgenommen (a : Abberufung) : Bool :=
  (match a.voruebergehend with
    | some (erster, letzter) => Datum.lt letzter (erster.plusMonate 3)
    | none => false) || a.endeVorlaeufigerHoeherer

/-- § 14a Abs 2: Fällt die Abberufung unter eine der Z 1 bis 3?
@key 20000034/p14a/abs2/satz1
@key 20000034/p14a/abs2/z1
@key 20000034/p14a/abs2/z2
@key 20000034/p14a/abs2/z3 -/
def abs2Fall (a : Abberufung) : Bool := a.verschlechterungZuErwarten || a.nichtGleichwertig || a.ohneNeueFunktion

/-- § 14a Abs 1, 2 und 4: Darf ohne Zustimmung abberufen werden, soweit es diese Absätze betrifft? `ja` heißt nur, dass diese
Absätze nicht entgegenstehen; die Interessenabwägung nach Abs 3 bleibt. `none`: keine hoheitliche Verwendung, außerhalb der Fassung.
@key 20000034/p14a/abs1
@key 20000034/p14a/abs2/s1/satz1
@key 20000034/p14a/abs2/s1/satz2 -/
def abberufungNachAbs2 (stichtag : Datum) (a : Abberufung) : Option Wertung :=
  if !inFassung ⟨2021, 7, 1⟩ stichtag || !a.hoheitlich then none
  else some <|
    if a.zustimmung || abs4Ausgenommen a || !abs2Fall a then .ja
    else if a.zuordnungsaenderung then .ja
    else a.wichtigesInteresse

/-- § 14a Abs 3: Sind die persönlichen, familiären und sozialen Interessen zu berücksichtigen? Nur wenn die Änderung ein
wichtiges Interesse verlangt und keine vom Bediensteten zu vertretende Zuordnungsänderung (§ 9 Abs 8 Z 3 LB-GG) vorliegt.
@key 20000034/p14a/abs3/satz1
@key 20000034/p14a/abs3/z1
@key 20000034/p14a/abs3/z2/satz1 -/
def interessenZuBeruecksichtigen (a : Abberufung) (zuVertreten : Bool) : Bool :=
  a.hoheitlich && !a.zustimmung && abs2Fall a && !abs4Ausgenommen a && !zuVertreten

/-- § 14a Abs 3 letzter Satz: Ist die Verwendungsänderung wegen eines wesentlichen wirtschaftlichen Nachteils unzulässig, weil
ein anderer geeigneter Bediensteter ohne diesen Nachteil zur Verfügung steht?
@key 20000034/p14a/abs3/z2/satz2 -/
def unzulaessigNachAbs3 (a : Abberufung) (zuVertreten : Bool) (wesentlicherNachteil andererOhneNachteil : Bool) : Bool :=
  interessenZuBeruecksichtigen a zuVertreten && wesentlicherNachteil && andererOhneNachteil

/-! ## Sätze -/

/-- Innerhalb der Fassung liegt der Stichtag nicht nach dem 30. Juni 2027. -/
theorem sbglvbg_aufnahme_vor_juli (ab stichtag : Datum) (h : inFassung ab stichtag = true) :
    Datum.lt ⟨2027, 6, 30⟩ stichtag = false := by
  cases hl : Datum.lt ⟨2027, 6, 30⟩ stichtag with
  | false => rfl
  | true => simp [inFassung, Datum.le_eq_false_of_lt _ _ hl] at h

/-- Staatsbürgerschaft: Für Verwendungen nach § 16 genügt kein Arbeitsmarktzugang, und die Aufnahme scheidet aus. -/
theorem sbgAuf_staat (stichtag : Datum) (b : Bewerbung) (h : inFassung ⟨2020, 8, 1⟩ stichtag = true)
    (h16 : b.verwendungNach16 = true) (hs : b.staatsbuergerschaft = false) :
    aufnahme stichtag b = some .scheidetAus := by
  simp [aufnahme, staatErfuellt, h, h16, hs]

/-- In den Gruppen e, d, p 5 und p 4 ist unter 15 ohne erfüllte Schulpflicht kein Absehen möglich. -/
theorem sbgAuf_jung_ohne_schulpflicht (stichtag : Datum) (b : Bewerbung) (h : inFassung ⟨2020, 8, 1⟩ stichtag = true)
    (hg : b.niedrigeGruppe = true) (hs : b.schulpflichtErfuellt = false)
    (ha : alterErreicht b.geburt 15 stichtag = .nein) :
    aufnahme stichtag b = some .scheidetAus := by
  unfold aufnahme
  simp [h, alterErfuellt, sbglvbg_aufnahme_vor_juli _ _ h, hg, hs, ha]

/-- Unter 18 (in den übrigen Gruppen) ist die Aufnahme nur mit Absehen möglich, wenn die Staatsangehörigkeit passt. -/
theorem sbgAuf_unter18_nur_ausnahme (stichtag : Datum) (b : Bewerbung) (h : inFassung ⟨2020, 8, 1⟩ stichtag = true)
    (hst : staatErfuellt b = true) (hg : b.niedrigeGruppe = false) (ha : alterErreicht b.geburt 18 stichtag = .nein) :
    aufnahme stichtag b = some .nurBeiAusnahme := by
  unfold aufnahme
  simp [h, hst, alterErfuellt, sbglvbg_aufnahme_vor_juli _ _ h, hg, ha]

/-- Ein 17-Jähriger in Gruppe b, ein 15-Jähriger und ein 14-Jähriger in Gruppe d, ein am 29. Februar Geborener. -/
def muster : Bewerbung :=
  { verwendungNach16 := false, staatsbuergerschaft := true, unbeschraenkterArbeitsmarktzugang := true,
    vollHandlungsfaehig := true, geeignet := .ja, niedrigeGruppe := false, schulpflichtErfuellt := false,
    geburt := ⟨2009, 3, 15⟩ }

theorem sbgAuf_alter_beispiele :
    aufnahme ⟨2027, 3, 14⟩ muster = some .nurBeiAusnahme ∧ aufnahme ⟨2027, 3, 15⟩ muster = some .stehtNichtEntgegen ∧
    aufnahme ⟨2027, 1, 1⟩ { muster with niedrigeGruppe := true, geburt := ⟨2012, 1, 1⟩ } = some .stehtNichtEntgegen ∧
    aufnahme ⟨2027, 1, 1⟩ { muster with niedrigeGruppe := true, geburt := ⟨2012, 1, 2⟩ } = some .scheidetAus ∧
    aufnahme ⟨2027, 1, 1⟩ { muster with niedrigeGruppe := true, geburt := ⟨2013, 5, 1⟩, schulpflichtErfuellt := true } =
      some .stehtNichtEntgegen ∧
    aufnahme ⟨2027, 2, 28⟩ { muster with geburt := ⟨2008, 2, 29⟩ } = some .stehtNichtEntgegen ∧
    alterErreicht ⟨2008, 2, 29⟩ 18 ⟨2026, 2, 28⟩ = .offen ∧ alterErreicht ⟨2008, 2, 29⟩ 18 ⟨2026, 3, 1⟩ = .ja ∧
    alterErreicht ⟨2008, 2, 29⟩ 18 ⟨2026, 2, 27⟩ = .nein ∧
    aufnahme ⟨2027, 7, 1⟩ muster = none ∧ aufnahme ⟨2020, 7, 31⟩ muster = none := by decide +kernel

theorem sbgAuf_eignung_beispiele :
    aufnahme ⟨2027, 4, 1⟩ { muster with geeignet := .nein } = some .nurBeiAusnahme ∧
    aufnahme ⟨2027, 4, 1⟩ { muster with geeignet := .offen } = some .offen ∧
    aufnahme ⟨2027, 4, 1⟩ { muster with vollHandlungsfaehig := false } = some .nurBeiAusnahme ∧
    aufnahme ⟨2027, 4, 1⟩ { muster with staatsbuergerschaft := false, unbeschraenkterArbeitsmarktzugang := false } =
      some .scheidetAus ∧
    aufnahme ⟨2027, 4, 1⟩ { muster with staatsbuergerschaft := false } = some .stehtNichtEntgegen ∧
    aufnahme ⟨2027, 4, 1⟩ { muster with verwendungNach16 := true, staatsbuergerschaft := false } = some .scheidetAus := by
  decide +kernel

/-- Erster Arbeitstag 1. März 2027 (Montag): der siebte Kalendertag ist der 7. März (Sonntag), ein Tag danach bleibt offen. -/
theorem sbgAuf_info_fristen :
    kerninfoRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 3, 1⟩ ⟨2027, 3, 7⟩ = some .ja ∧
    kerninfoRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 3, 1⟩ ⟨2027, 3, 8⟩ = some .offen ∧
    kerninfoRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 3, 1⟩ ⟨2027, 3, 9⟩ = some .nein ∧
    kerninfoRechtzeitig ⟨2023, 7, 7⟩ ⟨2023, 7, 1⟩ ⟨2023, 7, 2⟩ = none ∧
    kerninfoRechtzeitig ⟨2027, 1, 1⟩ ⟨2021, 3, 1⟩ ⟨2027, 1, 1⟩ = none ∧ uebrigeInfoEnde ⟨2027, 1, 1⟩ ⟨2022, 7, 31⟩ = none ∧
    uebrigeInfoEnde ⟨2027, 3, 1⟩ ⟨2027, 3, 1⟩ = some (.am (Datum.toTag ⟨2027, 4, 1⟩)) ∧
    nurAufVerlangen ⟨2022, 7, 31⟩ = true ∧ nurAufVerlangen ⟨2022, 8, 1⟩ = false ∧
    kerninfoRechtzeitig ⟨2027, 1, 1⟩ ⟨2022, 9, 1⟩ ⟨2022, 9, 20⟩ = none ∧
    uebrigeInfoEnde ⟨2027, 1, 1⟩ ⟨2023, 7, 7⟩ = none ∧
    kerninfoRechtzeitig ⟨2027, 3, 19⟩ ⟨2027, 3, 19⟩ ⟨2027, 3, 30⟩ = some .offen ∧
    kerninfoRechtzeitig ⟨2027, 3, 19⟩ ⟨2027, 3, 19⟩ ⟨2027, 3, 31⟩ = some .nein ∧
    auslandsangaben ⟨2027, 1, 1⟩ ⟨2027, 2, 1⟩ 28 = some false ∧ auslandsangaben ⟨2027, 1, 1⟩ ⟨2027, 2, 1⟩ 29 = some true ∧
    auslandsangaben ⟨2027, 1, 1⟩ ⟨2022, 7, 31⟩ 90 = none := by decide +kernel

/-- Vorübergehend bis drei Monate oder mit Ende einer vorläufigen höheren Verwendung: Abs 2 greift nicht. -/
theorem sbgAuf_vorlaeufig (stichtag : Datum) (a : Abberufung) (h : inFassung ⟨2021, 7, 1⟩ stichtag = true)
    (hh : a.hoheitlich = true) (hv : abs4Ausgenommen a = true) :
    abberufungNachAbs2 stichtag a = some .ja ∧ ∀ z w n, unzulaessigNachAbs3 a z w n = false := by
  refine ⟨by simp [abberufungNachAbs2, h, hh, hv], fun z w n => ?_⟩
  simp [unzulaessigNachAbs3, interessenZuBeruecksichtigen, hv]

def musterAbberufung : Abberufung :=
  { hoheitlich := true, zustimmung := false, verschlechterungZuErwarten := true, nichtGleichwertig := false,
    ohneNeueFunktion := false, voruebergehend := none, endeVorlaeufigerHoeherer := false,
    wichtigesInteresse := .offen, zuordnungsaenderung := false }

theorem sbgAuf_abberufung_beispiele :
    abberufungNachAbs2 ⟨2027, 1, 1⟩ musterAbberufung = some .offen ∧
    abberufungNachAbs2 ⟨2027, 1, 1⟩ { musterAbberufung with wichtigesInteresse := .nein } = some .nein ∧
    abberufungNachAbs2 ⟨2027, 1, 1⟩ { musterAbberufung with wichtigesInteresse := .nein, zustimmung := true } = some .ja ∧
    abberufungNachAbs2 ⟨2027, 1, 1⟩ { musterAbberufung with voruebergehend := some (⟨2027, 1, 1⟩, ⟨2027, 3, 31⟩) } = some .ja ∧
    abberufungNachAbs2 ⟨2027, 1, 1⟩ { musterAbberufung with voruebergehend := some (⟨2027, 1, 1⟩, ⟨2027, 4, 1⟩) } = some .offen ∧
    abberufungNachAbs2 ⟨2027, 1, 1⟩ { musterAbberufung with verschlechterungZuErwarten := false, nichtGleichwertig := true } =
      some .offen ∧
    abberufungNachAbs2 ⟨2027, 1, 1⟩ { musterAbberufung with verschlechterungZuErwarten := false, ohneNeueFunktion := true } =
      some .offen ∧
    abberufungNachAbs2 ⟨2027, 1, 1⟩ { musterAbberufung with verschlechterungZuErwarten := false } = some .ja ∧
    abberufungNachAbs2 ⟨2027, 1, 1⟩ { musterAbberufung with zuordnungsaenderung := true } = some .ja ∧
    abberufungNachAbs2 ⟨2027, 1, 1⟩ { musterAbberufung with hoheitlich := false } = none ∧
    abberufungNachAbs2 ⟨2027, 7, 1⟩ musterAbberufung = none ∧
    unzulaessigNachAbs3 musterAbberufung false true true = true ∧
    unzulaessigNachAbs3 musterAbberufung true true true = false ∧
    unzulaessigNachAbs3 musterAbberufung false true false = false := by decide +kernel

example : aufnahme ⟨2027, 1, 1⟩ { muster with niedrigeGruppe := true, geburt := ⟨2012, 6, 1⟩ } = some .scheidetAus :=
  sbgAuf_jung_ohne_schulpflicht _ _ (by decide) rfl rfl (by decide +kernel)

example : aufnahme ⟨2027, 1, 1⟩ muster = some .nurBeiAusnahme :=
  sbgAuf_unter18_nur_ausnahme _ _ (by decide) (by decide) rfl (by decide +kernel)

example : aufnahme ⟨2027, 1, 1⟩ { muster with verwendungNach16 := true, staatsbuergerschaft := false } = some .scheidetAus :=
  sbgAuf_staat _ _ (by decide) rfl rfl

example : abberufungNachAbs2 ⟨2027, 1, 1⟩ { musterAbberufung with endeVorlaeufigerHoeherer := true } = some .ja :=
  (sbgAuf_vorlaeufig _ _ (by decide) rfl (by decide)).1

/-- Das Mindestalter der Aufnahme wird ab 1. Juli 2027 nicht mehr beantwortet (§ 87 Abs 34). -/
theorem sbglvbg_alter_bis_juni_2027 :
    alterErfuellt muster ⟨2027, 6, 30⟩ = .ja ∧ alterErfuellt muster ⟨2027, 7, 1⟩ = .offen := by decide +kernel

end AustrianLawLean.SbgLVBG.Aufnahme
