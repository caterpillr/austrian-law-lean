import AustrianLawLean.SbgLVBG.Teilzeit

/-!
# Salzburger L-VBG 2000: Kuraufenthalt, Freistellung mit Rahmenzeit und Familienhospizfreistellung

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Landesrecht Salzburg, Landes-Vertragsbedienstetengesetz 2000, Gesetzesnummer 20000034, § 40 (`LSB40024173`, ab
1. 8. 2020), § 41a (`LSB40011663`, ab 1. 8. 2010), § 41b (`LSB40024174`, ab 1. 8. 2020), Abruf vom 24. Dezember 2026. Quelle
aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

Zitate:
* **§ 40 Abs 1**: Dienstbefreiung für die Dauer eines Kuraufenthaltes, „wenn nicht zwingende dienstliche Gründe entgegenstehen“
  und wenn ein Sozialversicherungsträger oder ein Bundesamt für Soziales und Behindertenwesen „die Kosten der Kur trägt oder einen
  Kurkostenbeitrag leistet“ und „die Kur ärztlich angeordnet und überwacht wird“. **Abs 4**: „gilt als eine durch Krankheit
  verursachte Abwesenheit vom Dienst.“
* **§ 41a Abs 1**: „eine Freistellung von höchstens einem Kalenderjahr“, wenn „zumindest fünf Jahre ununterbrochen im
  Landesdienst“. **Abs 2**: „eine Rahmenzeit von zwei bis fünf vollen Kalenderjahren“; die Freistellung erst „nach Zurücklegung
  einer einjährigen und im Fall einer fünfjährigen Rahmenzeit erst nach Zurücklegung einer zweijährigen Dienstleistungszeit“.
  **Abs 5**: Hemmung, wenn die Abwesenheit „die Dauer eines Monats überschreitet“.
* **§ 41b Abs 1a**: Sterbebegleitung höchstens drei Monate, Kinderbetreuung höchstens fünf Monate, verlängert „sechs Monaten je
  Anlassfall“ bzw „neun Monaten je Anlassfall“; für Kinder „noch zwei weitere Male“.

## Geltungsbeginn

Die Funktionen mit `stichtag` geben vor dem Inkrafttreten der gelesenen Fassung und nach dem 30. 6. 2027 (§ 87 L-VBG) `none`.

## Lesarten

* **Ein Monat** (§ 41a Abs 5): Die Abwesenheit vom ersten bis zum letzten Tag überschreitet einen Monat, wenn sie mindestens bis zum
  Monatstag reicht, der dem ersten Tag im Folgemonat entspricht. Fehlt dieser Tag im Folgemonat (31. 1.), ist der letzte Tag des
  Folgemonats offen.
* **‚Höchstens einem Kalenderjahr‘** wird als höchstens zwölf Monate gelesen.

## Rechtsprechung

Gesucht am 28. Dezember 2026 im RIS (VwGH, VfGH, LVwG und OGH mit der Norm ‚L-VBG Slbg 2000‘ oder ‚LVBG Slbg 2000‘; VwGH
zusätzlich mit dem Gesetzestitel als Suchwort, allein und mit ‚Karenzurlaub‘ und ‚Vorrückung‘): keine Entscheidung zu den §§ 40, 41a und 41b gefunden. Die gefundenen
Entscheidungen zum Gesetz (VwGH Ra 2016/11/0017, Ra 2017/12/0106, Ra 2017/12/0131, 2019/12/0063, Ro 2014/11/0096; LVwG
Salzburg 30. 10. 2015, LVwG-4/2256/9-2015) betreffen nach Textsuche andere Bestimmungen (§§ 1, 4, 16, 54, 85). Nach den einzelnen
Paragraphen wurde nicht gesondert gesucht. Deshalb steht hier kein Rechtsprechungssatz.

## Befunde

* Die Freistellung beginnt frühestens nach einem, bei fünfjähriger Rahmenzeit nach zwei Jahren (`freistellung_erst_nach_dienstzeit`).

## Nicht modelliert

* Sonderverträge (§ 71), die vom Gesetz abweichen dürfen, und die vom Anwendungsbereich ausgenommenen Gruppen (§ 1 Abs 3).
* § 40 Abs 3 nur als Eingabe (`gutachtenImAusland`); § 41b Abs 2 bis 4 (keine erhebliche Beeinträchtigung des Betriebs durch Dienstplanerleichterungen, Glaubhaftmachung, Bescheinigung, Entscheidung binnen fünf
  bzw zehn Arbeitstagen) und Abs 5 Satz 2 (vorzeitige Beendigung). Die Meldung des Wegfalls binnen zwei Wochen (Abs 5 Satz 1) rechnet
  `SbgLVBG.Karenz.meldungRechtzeitig` wie bei § 38 Abs 4. Bei der gänzlichen Dienstfreistellung bleibt die Zeit für Rechte nach
  der Dienstzeit wirksam (Abs 2 Satz 3 mit § 36 Abs 2: `SbgLVBG.Karenz.Art.hospizFrei`), und § 38 Abs 6 gilt
  (`SbgLVBG.Karenz.vorzeitigeBeendigungMoeglich`).
* § 41a Abs 3, 4 und 6 (Antrag, Verbrauch, Widerruf; die Kürzung des Entgelts nach § 50 Abs 8 steht in `SbgLVBG.Entgelt`).
-/

-- Modultabelle: §§ 40, 41a, 41b L-VBG 2000 (Kur, Rahmenzeit, Familienhospiz) | `freistellung_erst_nach_dienstzeit`, `hospiz_hoechstdauer`, `sbglvbg_hemmung_bis_juni_2027`

namespace AustrianLawLean.SbgLVBG.Auszeiten

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.SbgLVBG.Teilzeit (inFassung)

/-- § 40 Abs 1 Z 1 und 2: Kuraufenthalt. `kostenOderBeitrag`: Träger oder Bundesamt trägt die Kosten oder leistet einen
Kurkostenbeitrag. `gutachtenImAusland` gilt nur für die in § 40 Abs 3 genannten Bediensteten im Ausland. -/
def kurVoraussetzungen (kostenOderBeitrag aerztlichAngeordnetUndUeberwacht gutachtenImAusland : Bool) : Bool :=
  (kostenOderBeitrag && aerztlichAngeordnetUndUeberwacht) || gutachtenImAusland

/-- § 40 Abs 2: Rehabilitationszentrum. `kostenGetragen`: der Träger oder das Bundesamt trägt die Kosten (ein Beitrag genügt
hier nicht). -/
def rehaVoraussetzungen (eingewiesenNachEingriffOderErkrankung kostenGetragen gutachtenImAusland : Bool) : Bool :=
  (eingewiesenNachEingriffOderErkrankung && kostenGetragen) || gutachtenImAusland

/-- § 40 Abs 1 bis 3: Ist die Dienstbefreiung zu gewähren? `voraussetzungen` aus `kurVoraussetzungen` oder
`rehaVoraussetzungen`. `none` außerhalb der Fassung. -/
def dienstbefreiung (stichtag : Datum) (beantragt voraussetzungen : Bool) (zwingendeGruende : Wertung) : Option Wertung :=
  if !inFassung ⟨2020, 8, 1⟩ stichtag then none
  else some <|
    if !(beantragt && voraussetzungen) then .nein
    else match zwingendeGruende with
      | .ja => .nein
      | .nein => .ja
      | .offen => .offen

/-- § 41a Abs 2: frühester Antritt der Freistellung in Monaten nach Beginn der Rahmenzeit (`jahre` Kalenderjahre). -/
def fruehesterAntritt (jahre : Nat) : Nat := if jahre = 5 then 24 else 12

/-- § 41a Abs 1, 2 und 5: Ist der Plan möglich? `antrittInHemmung`: fiele der Antritt in eine Hemmung der Rahmenzeit? `dienstMonate`: ununterbrochen im Landesdienst, `jahre`: Rahmenzeit in vollen
Kalenderjahren, `antrittNachMonaten`: Beginn der Freistellung nach Beginn der Rahmenzeit. Die Freistellung liegt ganz in der
Rahmenzeit. Ein Anspruch folgt nicht (‚kann gewährt werden‘). `none` außerhalb der Fassung. -/
def rahmenzeitPlan (stichtag : Datum) (dienstMonate jahre freiMonate antrittNachMonaten : Nat) (antrittInHemmung : Bool)
    (wichtigerGrundDagegen : Wertung) : Option Wertung :=
  if !inFassung ⟨2010, 8, 1⟩ stichtag then none
  else some <|
    if !(decide (60 ≤ dienstMonate) && decide (2 ≤ jahre) && decide (jahre ≤ 5) && decide (1 ≤ freiMonate) &&
        decide (freiMonate ≤ 12) && decide (fruehesterAntritt jahre ≤ antrittNachMonaten) &&
        decide (antrittNachMonaten + freiMonate ≤ 12 * jahre)) || antrittInHemmung then .nein
    else match wichtigerGrundDagegen with
      | .ja => .nein
      | .nein => .ja
      | .offen => .offen

/-- § 41a Abs 5: Gründe, aus denen eine lange Abwesenheit die Rahmenzeit hemmt. -/
inductive Abwesenheit where
  | karenzurlaubOderKarenz
  | praesenzAusbildungsOderZivildienst
  | unentschuldigt
  | beschaeftigungsverbot
  | sonstige
  deriving DecidableEq

/-- § 41a Abs 5: Überschreitet die Abwesenheit vom `erster` bis `letzter` Tag einen Monat? Ohne passenden Monatstag offen. -/
def laengerAlsEinMonat (erster letzter : Datum) : Wertung :=
  let t := Datum.plusMonate erster 1
  if Datum.lt letzter t then .nein
  else if t.tag < erster.tag ∧ letzter = t then .offen else .ja

/-- § 41a Abs 5: Hemmt die Abwesenheit den Ablauf der Rahmenzeit? Reicht sie über den 30. 6. 2027 hinaus, `offen`. -/
def hemmt (grund : Abwesenheit) (erster letzter : Datum) : Wertung :=
  if Datum.lt ⟨2027, 6, 30⟩ letzter then .offen
  else if grund = .sonstige then .nein else laengerAlsEinMonat erster letzter

/-- § 41a Abs 7: Urlaubsausmaß in einem Jahr mit `freiMonate` Freistellung, in Stunden: nur der Anteil der Dienstleistungszeit.
`none` bei mehr als zwölf Monaten. -/
def urlaubImFreistellungsjahr (ausmassStunden : Rat) (freiMonate : Nat) : Option Rat :=
  if 12 < freiMonate then none else some (ausmassStunden * ((12 - freiMonate : Nat) : Rat) / 12)

/-- § 41b Abs 1 und 1a: Anlass der Familienhospizfreistellung. -/
inductive Anlass where
  /-- Sterbebegleitung naher Angehöriger (Z 1). -/
  | sterbebegleitung
  /-- Betreuung schwerst erkrankter Kinder (Z 2). -/
  | krankesKind
  deriving DecidableEq

/-- § 41b Abs 1a Sätze 1 und 2: höchste Dauer in Monaten, ohne und mit Verlängerung. -/
def hoechstMonate (a : Anlass) (verlaengert : Bool) : Nat :=
  match a, verlaengert with
  | .sterbebegleitung, false => 3
  | .sterbebegleitung, true => 6
  | .krankesKind, false => 5
  | .krankesKind, true => 9

/-- § 41b Abs 1a Satz 3: Für schwerst erkrankte Kinder sind nach der ersten Freistellung ‚noch zwei weitere Male‘ je höchstens
neun Monate möglich, wenn eine weitere medizinisch notwendige Therapie die Betreuung erfordert. -/
def weitereFreistellungKind (monate vorher : Nat) (weitereTherapie : Bool) : Bool :=
  decide (vorher ≤ 2) && weitereTherapie && decide (monate ≤ 9)

/-- § 41b Abs 1: Ist die Freistellung zu gewähren? `angehoeriger`: Person nach Abs 1 (naher Angehöriger, Wahl-, Pflege- oder
Schwiegereltern, Schwiegerkinder bzw das Kind im Haushalt). `monate`: die Dauer dieser Freistellung einschließlich
Verlängerung. `vorher`: frühere Freistellungen für denselben Anlassfall (ein neuer Anlassfall beginnt bei 0). Lief schon eine und
ist es keine weitere Freistellung wegen einer neuen Therapie, zählt die Gesamtdauer je Anlassfall (Abs 1a Satz 2); wie lange die
frühere dauerte, ist keine Eingabe: `none`, solange nicht schon diese Freistellung allein die Gesamtdauer überschreitet. `none`
auch außerhalb der Fassung. -/
def hospizZuGewaehren (stichtag : Datum) (beantragt angehoeriger weitereTherapie : Bool) (a : Anlass) (monate vorher : Nat)
    (verlaengert : Bool) : Option Bool :=
  if !inFassung ⟨2020, 8, 1⟩ stichtag then none
  else if !(beantragt && angehoeriger && decide (1 ≤ monate)) then some false
  else if vorher = 0 then some (decide (monate ≤ hoechstMonate a verlaengert))
  else if a = .krankesKind ∧ weitereTherapie = true then some (weitereFreistellungKind monate vorher weitereTherapie)
  else if hoechstMonate a true < monate then some false
  else none

/-- § 40: Kur mit Beitrag genügt, ohne ärztliche Anordnung nicht; Reha nur mit getragenen Kosten; die zwingenden Gründe können
entgegenstehen. -/
theorem kur_voraussetzungen :
    kurVoraussetzungen true true false = true ∧ kurVoraussetzungen true false false = false ∧
    kurVoraussetzungen false true false = false ∧ kurVoraussetzungen false false true = true ∧
    rehaVoraussetzungen true true false = true ∧ rehaVoraussetzungen true false false = false ∧
    rehaVoraussetzungen false true false = false ∧ rehaVoraussetzungen false false true = true ∧
    dienstbefreiung ⟨2026, 3, 1⟩ true true .nein = some .ja ∧ dienstbefreiung ⟨2026, 3, 1⟩ true true .offen = some .offen ∧
    dienstbefreiung ⟨2026, 3, 1⟩ true true .ja = some .nein ∧ dienstbefreiung ⟨2026, 3, 1⟩ true false .offen = some .nein ∧
    dienstbefreiung ⟨2020, 7, 31⟩ true true .nein = none := by
  decide +kernel

/-- § 41a: fünf Jahre Dienst; bei zwei bis vier Jahren frühestens nach zwölf, bei fünf Jahren nach 24 Monaten. -/
theorem freistellung_erst_nach_dienstzeit :
    rahmenzeitPlan ⟨2026, 3, 1⟩ 60 4 12 12 false .nein = some .ja ∧ rahmenzeitPlan ⟨2026, 3, 1⟩ 59 4 12 12 false .nein = some .nein ∧
    rahmenzeitPlan ⟨2026, 3, 1⟩ 60 4 12 11 false .nein = some .nein ∧ rahmenzeitPlan ⟨2026, 3, 1⟩ 60 5 12 23 false .nein = some .nein ∧
    rahmenzeitPlan ⟨2026, 3, 1⟩ 60 5 12 24 false .nein = some .ja ∧ rahmenzeitPlan ⟨2026, 3, 1⟩ 60 1 6 12 false .nein = some .nein ∧
    rahmenzeitPlan ⟨2026, 3, 1⟩ 60 6 6 24 false .nein = some .nein ∧ rahmenzeitPlan ⟨2026, 3, 1⟩ 60 2 12 12 false .nein = some .ja ∧
    rahmenzeitPlan ⟨2026, 3, 1⟩ 60 2 12 13 false .nein = some .nein ∧ rahmenzeitPlan ⟨2026, 3, 1⟩ 60 3 13 12 false .nein = some .nein ∧
    rahmenzeitPlan ⟨2026, 3, 1⟩ 60 3 0 12 false .nein = some .nein ∧ rahmenzeitPlan ⟨2026, 3, 1⟩ 60 3 6 12 false .offen = some .offen ∧
    rahmenzeitPlan ⟨2026, 3, 1⟩ 60 3 6 12 false .ja = some .nein ∧
    rahmenzeitPlan ⟨2026, 3, 1⟩ 60 3 6 12 true .nein = some .nein ∧ rahmenzeitPlan ⟨2010, 7, 31⟩ 60 3 6 12 false .nein = none := by
  decide +kernel

/-- § 41a Abs 5 und 7: ein Monat ist nicht mehr als ein Monat; sonstige Abwesenheit hemmt nie; ein halbes Jahr Freistellung
halbiert den Urlaub. -/
theorem hemmung_und_urlaub :
    hemmt .karenzurlaubOderKarenz ⟨2026, 3, 1⟩ ⟨2026, 3, 31⟩ = .nein ∧ hemmt .unentschuldigt ⟨2026, 3, 1⟩ ⟨2026, 4, 1⟩ = .ja ∧
    hemmt .sonstige ⟨2026, 3, 1⟩ ⟨2027, 3, 1⟩ = .nein ∧ hemmt .beschaeftigungsverbot ⟨2026, 1, 31⟩ ⟨2026, 2, 28⟩ = .offen ∧
    hemmt .beschaeftigungsverbot ⟨2026, 1, 31⟩ ⟨2026, 3, 1⟩ = .ja ∧
    urlaubImFreistellungsjahr 200 6 = some 100 ∧ urlaubImFreistellungsjahr 200 12 = some 0 ∧
    urlaubImFreistellungsjahr 200 13 = none := by
  decide +kernel

/-- § 41b: Sterbebegleitung drei, verlängert sechs Monate; Kinder fünf, verlängert neun Monate, und noch zweimal bei weiterer
Therapie. Nach einer früheren Freistellung im selben Anlassfall hängt es an deren Dauer (`none`). -/
theorem hospiz_hoechstdauer :
    hospizZuGewaehren ⟨2026, 3, 1⟩ true true false .sterbebegleitung 3 0 false = some true ∧
    hospizZuGewaehren ⟨2026, 3, 1⟩ true true false .sterbebegleitung 4 0 false = some false ∧
    hospizZuGewaehren ⟨2026, 3, 1⟩ true true false .sterbebegleitung 6 0 true = some true ∧
    hospizZuGewaehren ⟨2026, 3, 1⟩ true true false .sterbebegleitung 7 0 true = some false ∧
    hospizZuGewaehren ⟨2026, 3, 1⟩ true true false .sterbebegleitung 3 1 false = none ∧
    hospizZuGewaehren ⟨2026, 3, 1⟩ true true false .sterbebegleitung 6 1 true = none ∧
    hospizZuGewaehren ⟨2026, 3, 1⟩ true true true .sterbebegleitung 7 1 true = some false ∧
    hospizZuGewaehren ⟨2026, 3, 1⟩ true true false .krankesKind 5 0 false = some true ∧
    hospizZuGewaehren ⟨2026, 3, 1⟩ true true false .krankesKind 6 0 false = some false ∧
    hospizZuGewaehren ⟨2026, 3, 1⟩ true true false .krankesKind 9 0 true = some true ∧
    hospizZuGewaehren ⟨2026, 3, 1⟩ true true true .krankesKind 9 1 false = some true ∧
    hospizZuGewaehren ⟨2026, 3, 1⟩ true true true .krankesKind 10 2 false = some false ∧
    hospizZuGewaehren ⟨2026, 3, 1⟩ true true false .krankesKind 3 1 false = none ∧
    hospizZuGewaehren ⟨2026, 3, 1⟩ true true false .krankesKind 10 1 false = some false ∧
    hospizZuGewaehren ⟨2026, 3, 1⟩ true true true .krankesKind 3 3 false = some false ∧
    hospizZuGewaehren ⟨2026, 3, 1⟩ true false false .krankesKind 3 0 false = some false ∧
    hospizZuGewaehren ⟨2026, 3, 1⟩ false true false .krankesKind 3 0 false = some false ∧
    hospizZuGewaehren ⟨2027, 7, 1⟩ true true false .krankesKind 3 0 false = none := by
  decide +kernel

/-- Reicht die Abwesenheit über den 30. Juni 2027, ist die Hemmung offen. -/
theorem sbglvbg_hemmung_bis_juni_2027 :
    hemmt .unentschuldigt ⟨2027, 5, 1⟩ ⟨2027, 6, 30⟩ = .ja ∧ hemmt .unentschuldigt ⟨2027, 5, 1⟩ ⟨2027, 7, 1⟩ = .offen ∧
    hemmt .sonstige ⟨2027, 5, 1⟩ ⟨2027, 7, 1⟩ = .offen := by decide +kernel

end AustrianLawLean.SbgLVBG.Auszeiten
