import AustrianLawLean.GemeindeOrdnung.Haushalt
import AustrianLawLean.Grundlagen.Wertung

/-!
# Tiroler Gemeindeordnung 2001: Kassenstärker, Voranschlag, Provisorium und Rechnungsabschluss

Keine Rechtsauskunft. Siehe README.

Quelle: RIS, Tiroler Gemeindeordnung 2001, Gesetzesnummer 20000101, Fassung vom 27. Dezember 2026, CC BY 4.0. Die
Bestimmungen (Dokumentnummern `LTI…`):

* **§ 84** (`LTI40042528`): Darlehen nur für Investitionen in Sachanlagen und Beteiligungen, einmalige
  Instandhaltungsmaßnahmen und Umschuldung, wenn die Mittel nicht anders gedeckt werden können; Kassenstärker „in Summe“
  höchstens „eines Zehntels“ der Erträge des zweitvorangegangenen Jahres, darüber „nur in begründeten Ausnahmefällen“.
* **§ 90 Abs 3** (`LTI40042532`): Ausgleich im Finanzierungsvoranschlag „nur dann gegeben, wenn der Saldo der operativen
  Ein- und Auszahlungen ausreicht, um die Auszahlungen zur planmäßigen Tilgung von Darlehen zu decken“.
* **§ 93** (`LTI40056181`): Entwurf „spätestens bis Ende November für die Dauer von zwei Wochen“ aufzulegen, Voranschlag
  „bis längstens 31. Dezember“ festzusetzen.
* **§ 94** (`LTI40046612`): Voranschlagsprovisorium „längstens aber bis zum Ablauf des ersten Vierteljahres“; nach einer
  Vereinigung von Gemeinden bis zum Ablauf des ersten Halbjahres.
* **§ 95 Abs 4** (`LTI40042536`): Übertragung der Beschlussfassung bis „höchstens 10 v. H.“.
* **§ 96 Abs 4** (`LTI40056182`): Verfügungsmittel höchstens „5 v. T.“, Repräsentationsmittel „1 v. H.“.
* **§ 97 Abs 1** (`LTI40050186`): Nachtragsvoranschlag.
* **§ 98** (`LTI40042539`): Mittelverwendung in dringenden Fällen durch den Bürgermeister.
* **§ 108 Abs 1** (`LTI40050188`): Beschluss über den Rechnungsabschluss „längstens bis 31. März“ des Folgejahres.

## Geltungsbeginn

Die modellierten Fassungen stützen sich auf die Voranschlags- und Rechnungsabschlussverordnung 2015; für Finanzjahre vor
2020 antwortet das Modell mit `none`: Nach Art. II Abs 3 des Gesetzes LGBl. Nr. 82/2019 gelten die an die VRV 2015
angepassten Haushaltsregeln ab dem Finanzjahr 2020. Wo eine Grenze an den Erträgen hängt (§ 84 Abs 3, § 95 Abs 4), sind in den
Finanzjahren 2020 und 2021 nach Art. II Abs 4 statt der Erträge die Einnahmen nach Abschnitt 92 der VRV 1997 im
Rechnungsabschluss des zweitvorangegangenen Jahres einzusetzen; die Eingabe `ertraege` steht dann für sie. § 94 Abs 2 (Vereinigung) gilt seit dem 20. November 2021 (`LTI40046612`, davor `LTI40042535` ohne diesen Absatz).
§ 96 Abs 4 (Verfügungs- und Repräsentationsmittel) ist seit dem 14. November 2026 neu (`LTI40056182`, davor `LTI40050185`
ohne Abs 4); für frühere Tage `none`. Sonderregelungen zu Fristen in der COVID-19-Pandemie wurden nicht geprüft: Für die
Finanzjahre bis 2021 ergibt ein verspäteter Tag `offen`, nicht `nein`. Funktionen ohne Finanzjahr und ohne Datum
(`darlehenHoechstbetrag` und die Verknüpfungen von Wertungen) bilden nur den Wortlaut der heutigen Fassung ab.

## Rechtsprechung

Abgefragt am 27. Dezember 2026 in den Rechtssätzen (VwGH, LVwG) zu ‚GdO Tir 2001‘ §§ 84, 90, 93, 94, 97 und 108: kein
Treffer. Die Entscheidungstexte wurden nicht durchsucht.

## Lesarten

* **§ 93 Abs 1.** „bis Ende November für die Dauer von zwei Wochen“ kann heißen: Die Auflage beginnt spätestens Ende
  November, oder sie ist bis dahin schon abgelaufen. Beginnt sie bis zum 16. November, sind beide erfüllt (ja); nach dem 30.
  November keine (nein); dazwischen `offen`.
* **§ 95 Abs 4.** Die 10 % sind das Höchstmaß, bis zu dem übertragen werden darf; verglichen wird der übertragene
  Höchstbetrag.
* **Fristen an freien Tagen** wie in `GemeindeOrdnung/Sitzungsfristen.lean`.

## Befunde

* **Kassenstärker über einem Zehntel sind nicht schlechthin verboten (`TirGO.Haushalt.kassenstaerker_nein_ohne_grund`).**
  Ohne begründeten Ausnahmefall nein; mit ihm entscheidet das Gesetz nicht selbst.

## Nicht modelliert

* § 82 (Nachweis für Vorhaben), § 83 (Zahlungsmittelreserve, auch die Rückführung entnommener Mittel ‚jedenfalls aber im
  Folgejahr‘), § 84 Abs 3 „soweit Auszahlungen des Haushaltes nicht rechtzeitig geleistet werden können“ und die
  Rückzahlung „nach Möglichkeit innerhalb eines Jahres“, § 84 Abs 2 (fiktive Annuität für
  endfällige Darlehen), §§ 85 bis 87 (Gewährung von Darlehen, Haftungen, Verpfändung: Wertungen), § 88 (Finanzplan:
  vier Folgejahre), § 90 Abs 2 und 4, §§ 91, 93 Abs 2, 3, 5 und 6 (Übermittlung, Kundmachung), § 95 Abs 1 bis 3, Abs 4 Satz 1 und 2 (Beschluss und Bedeckung) und Abs 5,
  § 96 Abs 1 bis 3, §§ 99 bis 107 (Buchführung, auch der Vergleich des Kassenbestandes „mindestens wöchentlich“ nach § 99 Abs 4), § 108
  Abs 2 bis 4 und 6, § 108a (Eröffnungsbilanz bei Vereinigung, Beschluss „längstens bis 30. Juni“), §§ 110 bis 113 (Kassenprüfung: ‚in jedem dritten
  Monat‘ lässt offen, wie die Abstände zu zählen sind).

-/

-- Modultabelle: §§ 84, 90, 93, 94, 95, 96, 97, 98 und 108 TGO 2001 (Tirol) | `kassenstaerker_nein_ohne_grund`, `provisorium_endet_mit_dem_vierteljahr`

namespace AustrianLawLean.TirGO.Haushalt

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.GemeindeOrdnung.Haushalt
open AustrianLawLean.GemeindeOrdnung.Sitzungsfristen

/-! ## § 84: Darlehen und Kassenstärker -/

/-- § 84 Abs 1: Sind die Voraussetzungen für ein Darlehen erfüllt? `zweckZulaessig`: Investition in Sachanlagen oder
Beteiligungen, einmalige Instandhaltung oder Umschuldung; `nichtAndersDeckbar`; `pflichtenNichtBeeintraechtigt`. „nur …
wenn“: Fehlt eine, ist die Antwort `nein`. -/
def darlehenVoraussetzungen (finanzjahr : Nat) (zweckZulaessig nichtAndersDeckbar pflichtenNichtBeeintraechtigt : Wertung) :
    Option Wertung :=
  if finanzjahr < 2020 then none
  else some (Wertung.und zweckZulaessig (Wertung.und nichtAndersDeckbar pflichtenNichtBeeintraechtigt))

/-- § 84 Abs 1 („insoweit“): höchstens der Teil des Bedarfs, der nicht aus anderen Mitteln gedeckt werden kann. -/
def darlehenHoechstbetrag (bedarf andereMittel : Nat) : Nat := bedarf - andereMittel

/-- Sind die anderen Mittel so groß wie der Bedarf, bleibt für ein Darlehen nichts. -/
theorem kein_darlehen_bei_voller_deckung (b a : Nat) (h : b ≤ a) : darlehenHoechstbetrag b a = 0 := by
  unfold darlehenHoechstbetrag; omega

/-- Beispiel. -/
example : darlehenVoraussetzungen 2027 .ja .ja .ja = some .ja ∧ darlehenVoraussetzungen 2027 .ja .nein .offen = some .nein ∧
    darlehenVoraussetzungen 2027 .offen .ja .ja = some .offen ∧ darlehenVoraussetzungen 2019 .ja .ja .ja = none ∧
    darlehenHoechstbetrag 500 200 = 300 ∧ darlehenHoechstbetrag 500 700 = 0 := by decide

/-- § 84 Abs 3: Kassenstärker. `summe` alle zusammen, `ertraege` die Erträge nach Abschnitt 92 im Rechnungsabschluss des
zweitvorangegangenen Jahres (2020 und 2021: die Einnahmen, siehe Geltungsbeginn); `begruendeterAusnahmefall` wertend. Geprüft wird nur die Höhe. Bis zu einem Zehntel ist die Höhe zulässig; darüber ohne
Ausnahmefall nicht, mit ihm sagt der Satz nur, dass es nicht ausgeschlossen ist. -/
def kassenstaerkerHoehe (finanzjahr summe ertraege : Nat) (begruendeterAusnahmefall : Wertung) : Option Wertung :=
  if finanzjahr < 2020 then none
  else some
    (if imAnteil summe ertraege 1 10 then .ja
     else
       match begruendeterAusnahmefall with
       | .nein => .nein
       | _ => .offen)

/-- Über einem Zehntel und ohne begründeten Ausnahmefall: nein. Ausgewiesen: Der Satz entfaltet nur
`kassenstaerkerHoehe`. -/
theorem kassenstaerker_nein_ohne_grund (j s e : Nat) (hj : 2020 ≤ j) (h : e < s * 10) :
    kassenstaerkerHoehe j s e .nein = some .nein := by
  have h1 : imAnteil s e 1 10 = false := by unfold imAnteil; simp; omega
  have h2 : ¬ j < 2020 := by omega
  simp [kassenstaerkerHoehe, h1, h2]

/-- Beispiel: genau ein Zehntel ist noch zulässig. -/
example : kassenstaerkerHoehe 2027 100000 1000000 .nein = some .ja ∧ kassenstaerkerHoehe 2027 100001 1000000 .nein = some .nein ∧
    kassenstaerkerHoehe 2027 100001 1000000 .ja = some .offen ∧ kassenstaerkerHoehe 2019 1 100 .ja = none := by decide

/-! ## § 90 Abs 3: Ausgleich im Finanzierungsvoranschlag -/

/-- § 90 Abs 3 Satz 2: Reicht der Saldo der operativen Ein- und Auszahlungen nicht zur Deckung der planmäßigen Tilgungen,
ist der Ausgleich nicht gegeben. Reicht er, folgt daraus allein noch nichts (Satz 1: Liquidität sicherzustellen). -/
def ausgleichFinanzierung (finanzjahr : Nat) (operativerSaldo tilgungen : Int) : Option Wertung :=
  if finanzjahr < 2020 then none
  else some (if operativerSaldo < tilgungen then .nein else .offen)

/-- Beispiel. -/
example : ausgleichFinanzierung 2027 99 100 = some .nein ∧ ausgleichFinanzierung 2027 100 100 = some .offen ∧
    ausgleichFinanzierung 2027 (-1) 0 = some .nein ∧ ausgleichFinanzierung 2019 0 1 = none := by decide

/-! ## § 93: Voranschlag -/

/-- § 93 Abs 1: Ist der Entwurf rechtzeitig aufgelegt? `beginn` der erste Tag der Auflage, `finanzjahr` das kommende. -/
def auflageRechtzeitig (finanzjahr : Nat) (beginn : Datum) : Option Wertung :=
  if finanzjahr < 2020 then none
  else some
    (if Datum.le beginn ⟨finanzjahr - 1, 11, 16⟩ then .ja
     else
       match binnenTagen ⟨finanzjahr - 1, 11, 30⟩ beginn 0 with
       | .nein => .nein
       | _ => .offen)

/-- § 93 Abs 1: Einwendungen innerhalb der zweiwöchigen Auflagefrist. Für den Rechnungsabschluss gilt § 93 nach § 108 Abs 5
sinngemäß. -/
def einwendungRechtzeitig (auflageBeginn einwendung : Datum) : Option Wertung :=
  if auflageBeginn.jahr < 2019 then none else some (binnenTagen auflageBeginn einwendung 14)

/-- § 93 Abs 4: Festsetzung bis längstens 31. Dezember des Vorjahres. -/
def voranschlagRechtzeitigBeschlossen (finanzjahr : Nat) (beschluss : Datum) : Option Wertung :=
  if finanzjahr < 2020 then none
  else some
    (if Datum.le beschluss ⟨finanzjahr - 1, 12, 31⟩ then .ja
     else
       match binnenTagen ⟨finanzjahr - 1, 12, 31⟩ beschluss 0 with
       | .nein => if finanzjahr ≤ 2021 then .offen else .nein
       | w => w)

/-- Beispiel: Voranschlag 2027 (30. November 2026 ist ein Montag). -/
example : auflageRechtzeitig 2027 ⟨2026, 11, 16⟩ = some .ja ∧ auflageRechtzeitig 2027 ⟨2026, 11, 17⟩ = some .offen ∧
    auflageRechtzeitig 2027 ⟨2026, 11, 30⟩ = some .offen ∧ auflageRechtzeitig 2027 ⟨2026, 12, 1⟩ = some .nein ∧
    auflageRechtzeitig 2019 ⟨2018, 11, 1⟩ = none ∧
    einwendungRechtzeitig ⟨2026, 11, 3⟩ ⟨2026, 11, 17⟩ = some .ja ∧
    einwendungRechtzeitig ⟨2026, 11, 3⟩ ⟨2026, 11, 18⟩ = some .nein ∧
    einwendungRechtzeitig ⟨2018, 11, 3⟩ ⟨2018, 11, 4⟩ = none ∧
    -- Rechnungsabschluss (§ 108 Abs 5)
    einwendungRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 3, 15⟩ = some .ja := by decide +kernel

/-- Beispiel: Der 31. Dezember 2027 ist ein Freitag. -/
example : voranschlagRechtzeitigBeschlossen 2028 ⟨2027, 12, 31⟩ = some .ja ∧
    voranschlagRechtzeitigBeschlossen 2028 ⟨2028, 1, 1⟩ = some .nein ∧
    voranschlagRechtzeitigBeschlossen 2021 ⟨2021, 2, 1⟩ = some .offen ∧
    voranschlagRechtzeitigBeschlossen 2019 ⟨2018, 12, 31⟩ = none := by decide +kernel

/-! ## § 94: Voranschlagsprovisorium -/

/-- § 94: Ist der Bürgermeister am `tag` zu den Mittelverwendungen und zur Einbringung der Abgaben nach Abs 1 berechtigt?
`voranschlagBeschlossen`: an diesem Tag liegt der Beschluss vor; `vereinigung`: nach einer Vereinigung von Gemeinden
(§ 4). `tag` liegt im Finanzjahr `finanzjahr`. Ob die einzelne Ausgabe erforderlich ist, prüft diese Funktion nicht; das
tut `ausgabeImProvisorium`. -/
def provisoriumLaeuft (finanzjahr : Nat) (voranschlagBeschlossen vereinigung : Bool) (tag : Datum) : Option Bool :=
  if finanzjahr < 2020 ∨ tag.jahr ≠ finanzjahr then none
  else some
    (!voranschlagBeschlossen &&
      (Datum.le tag ⟨finanzjahr, 3, 31⟩ ||
        (vereinigung && Datum.le ⟨2021, 11, 20⟩ tag && Datum.le tag ⟨finanzjahr, 6, 30⟩)))

/-- Ohne Vereinigung endet das Provisorium mit dem 31. März. -/
theorem provisorium_endet_mit_dem_vierteljahr (j : Nat) (b : Bool) (t : Datum) (h : Datum.le t ⟨j, 3, 31⟩ = false) :
    provisoriumLaeuft j b false t ≠ some true := by
  unfold provisoriumLaeuft
  split
  · simp
  · simp [h]

/-- § 94 Abs 1 lit a: die einzelne Mittelverwendung im Provisorium ist nur gedeckt, wenn sie bei sparsamster
Wirtschaftsführung erforderlich ist. Ist der Voranschlag beschlossen, sagt § 94 nichts (`offen`); ist das Provisorium ohne
Beschluss abgelaufen, gibt § 94 keine Berechtigung. -/
def ausgabeImProvisorium (beschlossen laeuft : Bool) (erforderlich : Wertung) : Wertung :=
  if beschlossen then .offen
  else if laeuft then erforderlich else .nein

/-- Beispiel: Im Jahr 2027 ist der 31. März ein Mittwoch. -/
example : provisoriumLaeuft 2027 false false ⟨2027, 3, 31⟩ = some true ∧
    provisoriumLaeuft 2027 false false ⟨2027, 4, 1⟩ = some false ∧ provisoriumLaeuft 2027 false true ⟨2027, 6, 30⟩ = some true ∧
    provisoriumLaeuft 2027 false true ⟨2027, 7, 1⟩ = some false ∧ provisoriumLaeuft 2027 true true ⟨2027, 1, 5⟩ = some false ∧
    provisoriumLaeuft 2021 false true ⟨2021, 5, 1⟩ = some false ∧ provisoriumLaeuft 2022 false true ⟨2022, 5, 1⟩ = some true ∧
    provisoriumLaeuft 2027 false false ⟨2026, 3, 1⟩ = none ∧
    ausgabeImProvisorium false true .ja = .ja ∧ ausgabeImProvisorium false true .offen = .offen ∧
    ausgabeImProvisorium false false .ja = .nein ∧ ausgabeImProvisorium true false .ja = .offen := by
  decide +kernel

/-! ## §§ 95 bis 98: Ausführung, Nachtrag und Dringlichkeit -/

/-- § 95 Abs 4 Satz 3: Hält der Höchstbetrag `hoechstbetrag` der Übertragung die Grenze von 10 v. H. ein? An wen übertragen
werden darf, prüft die Funktion nicht. -/
def uebertragungImHoechstmass (finanzjahr hoechstbetrag ertraege : Nat) : Option Bool :=
  if finanzjahr < 2020 then none else some (imAnteil hoechstbetrag ertraege 1 10)

/-- § 96 Abs 4 (seit 14. November 2026): Verfügungsmittel in Summe höchstens 5 ‰. `none`: in der TGO vorher nicht geregelt. -/
def verfuegungsmittelImRahmen (stichtag : Datum) (summe ertraege : Nat) : Option Bool :=
  if Datum.lt stichtag ⟨2026, 11, 14⟩ then none else some (imAnteil summe ertraege 5 1000)

/-- § 96 Abs 4: Repräsentationsmittel in Summe höchstens 1 %. -/
def repraesentationsmittelImRahmen (stichtag : Datum) (summe ertraege : Nat) : Option Bool :=
  if Datum.lt stichtag ⟨2026, 11, 14⟩ then none else some (imAnteil summe ertraege 1 100)

/-- Beispiel: Bei 1 000 000 Erträgen: 100 000 Übertragung, 5 000 Verfügungs- und 10 000 Repräsentationsmittel. -/
example : uebertragungImHoechstmass 2027 100000 1000000 = some true ∧ uebertragungImHoechstmass 2027 100001 1000000 = some false ∧
    uebertragungImHoechstmass 2019 1 1000 = none ∧
    verfuegungsmittelImRahmen ⟨2026, 11, 14⟩ 5000 1000000 = some true ∧
    verfuegungsmittelImRahmen ⟨2027, 1, 1⟩ 5001 1000000 = some false ∧
    verfuegungsmittelImRahmen ⟨2026, 11, 13⟩ 5001 1000000 = none ∧
    repraesentationsmittelImRahmen ⟨2027, 1, 1⟩ 10000 1000000 = some true ∧
    repraesentationsmittelImRahmen ⟨2027, 1, 1⟩ 10001 1000000 = some false ∧
    repraesentationsmittelImRahmen ⟨2026, 11, 13⟩ 1 100 = none := by decide +kernel

/-- § 97 Abs 1: Nachtragsvoranschlag, wenn der Ausgleich nur durch Änderung erreicht werden kann oder erhebliche, nicht
oder nicht ausreichend vorgesehene Mittelverwendungen geleistet oder übernommen werden müssen. Sonst sagt der Absatz nichts. -/
def nachtragPflicht (ausgleichNurDurchAenderung erheblicheUnveranschlagt : Wertung) : Wertung :=
  match Wertung.oder ausgleichNurDurchAenderung erheblicheUnveranschlagt with
  | .ja => .ja
  | _ => .offen

/-- § 98: Darf der Bürgermeister ohne vorherigen Beschluss leisten? Nötig: besondere Dringlichkeit, vorheriger Beschluss
nicht möglich, Abwehr eines schweren Schadens, und nur „im unerlässlichen Ausmaß“. Vorausgesetzt ist eine „im Voranschlag
nicht oder nicht in ausreichender Höhe vorgesehene Mittelverwendung“; über veranschlagte Ausgaben sagt die Funktion nichts. -/
def buergermeisterDarfLeisten (besondersDringlich beschlussNichtMoeglich schwererSchadenAbgewehrt
    imUnerlaesslichenAusmass : Wertung) : Wertung :=
  Wertung.und besondersDringlich
    (Wertung.und beschlussNichtMoeglich (Wertung.und schwererSchadenAbgewehrt imUnerlaesslichenAusmass))

/-- Ein Ja zum Nachtrag braucht einen der beiden Fälle. -/
theorem nachtrag_nur_mit_fall (a b : Wertung) (h : nachtragPflicht a b = .ja) : a = .ja ∨ b = .ja := by
  cases a <;> cases b <;> simp [nachtragPflicht, Wertung.oder] at h ⊢

/-- Beispiel. -/
example : nachtragPflicht .ja .nein = .ja ∧ nachtragPflicht .nein .ja = .ja ∧ nachtragPflicht .nein .nein = .offen ∧
    nachtragPflicht .offen .nein = .offen ∧ buergermeisterDarfLeisten .ja .ja .ja .ja = .ja ∧
    buergermeisterDarfLeisten .ja .nein .offen .ja = .nein ∧ buergermeisterDarfLeisten .offen .ja .ja .ja = .offen ∧
    buergermeisterDarfLeisten .ja .ja .ja .nein = .nein := by decide

/-! ## § 108: Rechnungsabschluss -/

/-- § 108 Abs 1: Beschluss des Gemeinderates über den Rechnungsabschluss längstens bis 31. März des Folgejahres. -/
def rechnungsabschlussRechtzeitig (finanzjahr : Nat) (beschluss : Datum) : Option Wertung :=
  if finanzjahr < 2020 then none
  else some
    (if Datum.le beschluss ⟨finanzjahr + 1, 3, 31⟩ then .ja
     else
       match binnenTagen ⟨finanzjahr + 1, 3, 31⟩ beschluss 0 with
       | .nein => if finanzjahr ≤ 2021 then .offen else .nein
       | w => w)

/-- Beispiel: Der 31. März 2029 ist ein Samstag. -/
example : rechnungsabschlussRechtzeitig 2026 ⟨2027, 3, 31⟩ = some .ja ∧
    rechnungsabschlussRechtzeitig 2026 ⟨2027, 4, 1⟩ = some .nein ∧
    rechnungsabschlussRechtzeitig 2028 ⟨2029, 4, 3⟩ = some .offen ∧
    rechnungsabschlussRechtzeitig 2020 ⟨2021, 6, 1⟩ = some .offen ∧
    rechnungsabschlussRechtzeitig 2019 ⟨2020, 3, 1⟩ = none := by decide +kernel

end AustrianLawLean.TirGO.Haushalt
