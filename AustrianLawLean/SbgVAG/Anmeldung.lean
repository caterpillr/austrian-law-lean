import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.ARG.Feiertage

/-!
# Salzburger Veranstaltungsgesetz 2026 (S.VAG 2026): Anmeldung, Frist, Ausnahmen, Karfreitag, Strafrahmen (§§ 3, 13, 14, 23, 30)

Fassung: RIS, Landesrecht konsolidiert, Gesetzesnummer 20001596, Dokumentnummer LSB40030578 (Kopf); Kurztitel „Salzburger
Veranstaltungsgesetz 2026“, Abkürzung „S.VAG 2026“, Kundmachung „LGBl Nr 32/2026“, Inkrafttreten 1. Mai 2026 (§ 33 Abs 1:
„mit dem auf die Kundmachung folgenden Monat“). Paragraphen gelesen am 23. Dezember 2026 (je Dokumentnummer: § 3
LSB40030547, § 4 LSB40030548, § 6 LSB40030550, § 13 LSB40030557, § 14 LSB40030558, § 23 LSB40030567, § 30 LSB40030574,
§ 33 LSB40030577).
Das Salzburger Veranstaltungsgesetz 1997 (LGBl Nr 100/1997) tritt mit demselben Zeitpunkt außer Kraft (§ 33 Abs 2).
CC BY 4.0.

Wortlaut (RIS, Auszug):

§ 3 Abs 2: „Anmeldepflichtige Veranstaltungen, bei denen nicht mehr als 2.000 teilnehmende Personen gleichzeitig erwartet
werden, gelten als Kleinveranstaltungen. Anmeldepflichtige Veranstaltungen, bei denen mehr als 2.000 teilnehmende
Personen gleichzeitig erwartet werden, gelten als Großveranstaltungen.“

§ 13 Abs 1: „Soweit sich aus den Abs 2 und 3 nicht anderes ergibt, sind alle nicht bewilligungspflichtigen Veranstaltungen
anzumelden.“

§ 13 Abs 2 (Satz 1): „Von der Anmeldepflicht sind unter der Voraussetzung, dass bei Abhaltung der jeweiligen Veranstaltung
keine Gefährdung der teilnehmenden Personen zu erwarten ist, ausgenommen:“ lit a: Veranstaltungen im Rahmen von
Gastgewerbebetrieben, „wenn die Zahl der gewerbe- oder veranstaltungsbehördlich genehmigten Besucherplätze 500 nicht
übersteigt“; lit b: Veranstaltungen „in genehmigten Veranstaltungsstätten oder in Veranstaltungsstätten gemäß § 17 Abs 2 lit b“, „wenn die Veranstaltungsstätte nicht mehr als 500
Personen fasst und die Veranstaltung nicht vor 7:00 Uhr beginnt und nicht nach 24:00 Uhr endet“; lit c: Veranstaltungen im
Freien nach § 17 Abs 2 lit d, „wenn die Veranstaltungsstätte nicht mehr als 600 Personen fasst und die Veranstaltung nicht
vor 7:00 Uhr beginnt und nicht nach 22:00 Uhr endet“. Dazu: „Dies gilt jedoch nicht für motorsportliche Veranstaltungen,
Veranstaltungen, bei denen Schusswaffen verwendet werden, und für das Aufstellen und Betreiben von Spielapparaten.“

§ 14 Abs 1: „Die veranstaltende Person hat die Anmeldung spätestens sieben Werktage vor der beabsichtigten Veranstaltung
schriftlich zu erstatten. Sollte diese Frist wegen außergewöhnlicher oder unvorhersehbarer Umstände nicht eingehalten
werden können, kann die Veranstaltung bis zu drei Werktage vor deren geplanter Abhaltung angemeldet werden.“
Nach § 14 Abs 2 darf die Veranstaltung vor Anmeldung und Ausstellung der Bescheinigung nicht abgehalten werden.

§ 23 Abs 1: „Am Karfreitag und am 24. Dezember ist die Abhaltung von Veranstaltungen verboten, die den Charakter dieser
Tage stören oder die religiösen Gefühle der Bevölkerung zu verletzen geeignet sind.“

§ 30 Abs 2 (Satz 1): „Verwaltungsübertretungen nach Abs 1 lit a bis e, g bis i und k bis o sind mit Geldstrafe bis zu
3.700 €, Übertretungen nach Abs 1 lit f und j mit Geldstrafe von 1.500 € bis 22.000 € zu bestrafen.“
Für lit f und j kann nach Satz 2 eine Freiheitsstrafe bis zu sechs Wochen treten.

## Geltungsbeginn

Das Gesetz gilt seit 1. Mai 2026 (§ 33 Abs 1). Die Funktionen nehmen einen Tag und geben davor `none` bzw. `offen`: Vorher galt das
Salzburger Veranstaltungsgesetz 1997, das nicht gelesen ist. § 33 Abs 5: „Für im Zeitpunkt des Inkrafttretens dieses Gesetzes
anhängige Verfahren gelten die Bestimmungen des Salzburger Veranstaltungsgesetzes 1997, LGBl Nr 100/1997 in der Fassung des Gesetzes
LGBl Nr 46/2019, weiter.“ Für solche Verfahren gelten die Funktionen nicht; das ist eine Annahme des Aufrufers.

## Rechtsprechung

Gesucht am 23. Dezember 2026 im RIS (LVwG, Suchworte ‚Salzburger Veranstaltungsgesetz‘, Salzburg: 5 Treffer). Gelesen ist der
Rechtssatz LVwG Salzburg 4. 4. 2019, 405-10/678/1/9-2019, ECLI:AT:LVWGSA:2019:405.10.678.1.9.2019 (Anmeldepflicht nach § 12
S.VAG 1997). Er erging zum Gesetz von 1997 und wird nicht auf das Gesetz von 2026 übertragen. Gelesen ist außerdem VwGH 17. 1. 2018,
Ra 2017/02/0234, ECLI:AT:VWGH:2018:RA2017020234.L00 (Zuständigkeit der Landespolizeidirektion für Verwaltungsstrafen nach dem Gesetz von
1997): keine der hier modellierten Regeln. Die übrigen Treffer sind nicht gelesen, beim VfGH ist nicht abgefragt.

## Annahmen und Lesarten

1. **Werktage (§ 14 Abs 1):** Ihre Zahl ist eine Eingabe; das Modell zählt sie nicht. Gezählt werden die Werktage vom Anmeldetag
   (mitgezählt) bis zum Tag vor der Veranstaltung: Wer am siebenten Werktag davor anmeldet, kommt auf sieben
   (`anmeldung_am_siebenten_werktag`), am dritten auf drei (`anmeldung_am_dritten_werktag`). Ob der Samstag ein Werktag ist, sagt § 14
   nicht; das ist eine offene Annahme, die der Aufrufer beim Zählen trifft. Liegt der siebente Werktag vor der Veranstaltung
   noch vor dem 1. Mai 2026 (Veranstaltungen in den ersten Tagen der Geltung), gibt das Modell keine Antwort.
2. **Letzter Satz des § 13 Abs 2** („Dies gilt jedoch nicht für …“): auf alle drei lit bezogen.
3. **Zeiten:** „nicht vor 7:00 Uhr beginnt“ erlaubt 7:00; „nicht nach 24:00 Uhr endet“ und „nicht nach 22:00 Uhr endet“ erlauben
   das Ende genau dann.
4. **Wertungen:** Ob bei der Veranstaltung „keine Gefährdung der teilnehmenden Personen zu erwarten ist“ (§ 13 Abs 2) und ob die
   Siebentagefrist wegen außergewöhnlicher oder unvorhersehbarer Umstände nicht eingehalten werden konnte (§ 14 Abs 1; bloß dass solche
   Umstände vorliegen, genügt nicht), entscheidet der Aufrufer (`Wertung`).

## Befunde

Keine Befunde über den Wortlaut hinaus.

## Nicht modelliert

* §§ 1 und 2 (Geltungsbereich, Begriffe): vorausgesetzt. Die Bewilligungspflicht und Bewilligung (§§ 4 bis 12) steht in
  `AustrianLawLean.SbgVAG.Bewilligung`; die Funktionen hier setzen eine nicht bewilligungspflichtige Veranstaltung voraus.
* § 13 Abs 1 (Behörde), Abs 3 (Ausnahme durch Verordnung der Gemeinde); § 14 Abs 2 bis 6.
* Untersagung, Überwachung und Strafen (§§ 15, 16, 25 bis 30): `AustrianLawLean.SbgVAG.Strafen`; Veranstaltungsstätten
  (§§ 17 bis 19): `AustrianLawLean.SbgVAG.Staetten`; Verbote (§§ 22, 24): `AustrianLawLean.SbgVAG.Verbote`.
* § 23 Abs 2 (Verbote aus Anlass einer Trauer); §§ 31 und 32; § 33 Abs 2, 6 und 7; § 33 Abs 3 steht in `AustrianLawLean.SbgVAG.Staetten`, Abs 4 ist nicht
  modelliert, Abs 5 ist eine Annahme des Aufrufers.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 3, 13, 14, 23, 30 Salzburger Veranstaltungsgesetz 2026 | `kleinveranstaltung_grenze`, `ausnahme_anmeldung_grenze`, `karfreitag_verbot`

namespace AustrianLawLean.SbgVAG.Anmeldung

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung

/-- Ort der Veranstaltung nach § 13 Abs 2: Gastgewerbebetrieb (lit a), genehmigte Veranstaltungsstätte oder Stätte gemäß § 17 Abs 2
lit b (lit b, hier `staette`), im Freien nach § 17 Abs 2 lit d (lit c). -/
inductive Ort where
  | gastgewerbe
  | staette
  | freiluft
  deriving DecidableEq, Repr

/-- Tatbestand des § 13 Abs 2: Die Tatsachen (Besucherplätze bzw. Fassungsvermögen, Beginn und Ende, Art der Veranstaltung)
sind Eingaben. Zeiten in Minuten nach Mitternacht. -/
structure Ausnahme where
  ort : Ort
  /-- Genehmigte Besucherplätze (lit a) bzw. Zahl, die die Veranstaltungsstätte fasst (lit b, c). -/
  zahl : Nat
  /-- Beginn in Minuten nach Mitternacht (7:00 Uhr = 420). -/
  beginn : Nat
  /-- Ende in Minuten ab 0:00 des Tages des Beginns (22:00 = 1320, 24:00 = 1440, 2:00 am Folgetag = 1560). -/
  ende : Nat
  /-- Motorsportliche Veranstaltung, Schusswaffen oder Spielapparate (Tatfrage). -/
  verboteneArt : Bool
  /-- Keine Gefährdung der teilnehmenden Personen zu erwarten (Wertung, Voraussetzung des Abs 2). -/
  keineGefaehrdung : Wertung
  deriving Repr

/-- Inkrafttreten des S.VAG 2026 (§ 33 Abs 1). -/
def geltungsbeginn : Datum := { jahr := 2026, monat := 5, tag := 1 }

/-- § 13 Abs 2: von der Anmeldepflicht ausgenommen. `some .nein` heißt nur: nicht nach Abs 2 (die Gemeinde kann nach Abs 3 durch
Verordnung ausnehmen). `none` auch, wenn das Ende vor dem Beginn liegt (Eingabefehler, etwa 2:00 als 120 statt 1560). Vorausgesetzt ist, dass
das Gesetz gilt (§ 1 Abs 4 nimmt etwa Spielplätze und Filmvorführungen im Freien mit bis zu 500 Besuchern aus) und die Veranstaltung nicht
bewilligungspflichtig ist (§ 13 Abs 1; die Bewilligungspflicht nach § 4 ist nicht modelliert): `some .ja` heißt nicht, dass keine
Bewilligung nötig ist. -/
def ausgenommen (stichtag : Datum) (a : Ausnahme) : Option Wertung :=
  if Datum.le geltungsbeginn stichtag && decide (a.beginn ≤ a.ende) then
    some (if !a.verboteneArt &&
      (match a.ort with
       | .gastgewerbe => decide (a.zahl ≤ 500)
       | .staette => decide (a.zahl ≤ 500) && decide (420 ≤ a.beginn) && decide (a.ende ≤ 1440)
       | .freiluft => decide (a.zahl ≤ 600) && decide (420 ≤ a.beginn) && decide (a.ende ≤ 1320))
      then a.keineGefaehrdung else .nein)
  else none

/-- § 3 Abs 2: Großveranstaltung bei mehr als 2.000 gleichzeitig erwarteten teilnehmenden Personen (ohne die Personen, die nach
§ 3 Abs 2 nicht mitzählen). Setzt eine anmeldepflichtige Veranstaltung voraus, also auch, dass das Gesetz gilt (§ 1 Abs 4) und die
Veranstaltung nicht bewilligungspflichtig ist (§ 4). -/
def istGrossveranstaltung (stichtag : Datum) (teilnehmer : Nat) : Option Bool :=
  if Datum.le geltungsbeginn stichtag then some (decide (2000 < teilnehmer)) else none

/-- § 14 Abs 1: sieben Werktage; konnte diese Frist wegen außergewöhnlicher oder unvorhersehbarer Umstände nicht eingehalten werden
(`fristNichtEinhaltbar`), bis zu drei. `siebenterWerktag` ist der siebente Werktag vor der Veranstaltung (der letzte Tag der Regelfrist),
`werktage` die Zahl der Werktage vom Anmeldetag (mitgezählt) bis zum Tag vor der Veranstaltung. Ob der Samstag zählt, entscheidet der
Aufrufer (offene Annahme). Lag der siebente Werktag vor dem Inkrafttreten, `none`. -/
def rechtzeitig (siebenterWerktag : Datum) (werktage : Nat) (fristNichtEinhaltbar : Wertung) : Option Wertung :=
  if Datum.le geltungsbeginn siebenterWerktag then
    some (if 7 ≤ werktage then .ja else if 3 ≤ werktage then fristNichtEinhaltbar else .nein)
  else none

/-- Ist der Tag ein Karfreitag oder ein 24. Dezember? -/
def karfreitagOderHeiligerAbend (d : Datum) : Bool :=
  decide (2000 ≤ d.jahr) && ((d.monat == 12 && d.tag == 24) || Datum.toTag d + 2 == AustrianLawLean.ARG.Feiertage.osterTag d.jahr)

/-- § 23 Abs 1: verboten, wenn am Karfreitag oder 24. Dezember die Veranstaltung den Charakter des Tages stört **oder** die
religiösen Gefühle der Bevölkerung zu verletzen geeignet ist (zwei Wertungen). `nein` heißt nur: nicht nach Abs 1 verboten. -/
def verbotenNachAbs1 (tag : Datum) (stoertCharakter verletztGefuehle : Wertung) : Wertung :=
  if !Datum.le geltungsbeginn tag then .offen
  else if karfreitagOderHeiligerAbend tag then Wertung.oder stoertCharakter verletztGefuehle
  else .nein

/-- § 30 Abs 2 Satz 1: Geldstrafe in Cent, Untergrenze und Höchstbetrag. `litFOderJ`: Übertretung nach § 30 Abs 1 lit f oder j. -/
def geldstrafeCent (tattag : Datum) (litFOderJ : Bool) : Option (Option Nat × Nat) :=
  if Datum.le geltungsbeginn tattag then
    some (if litFOderJ then (some 150000, 2200000) else (none, 370000))
  else none

/-- § 13 Abs 2 letzter Satz, ausgewiesen (entfaltet nur die Definition): keine der drei Ausnahmen gilt für Motorsport, Schusswaffen oder Spielapparate. -/
theorem verbotene_art_nicht_nach_abs2 (d : Datum) (a : Ausnahme) (hd : Datum.le geltungsbeginn d = true)
    (hz : a.beginn ≤ a.ende) (h : a.verboteneArt = true) : ausgenommen d a = some .nein := by
  simp [ausgenommen, hd, hz, h]

/-- Der Tag der Beispiele. -/
def beispielTag : Datum := { jahr := 2027, monat := 6, tag := 15 }

/-- Eine Veranstaltung in einer genehmigten Stätte von 7:00 bis 22:00 Uhr mit 500 Personen. -/
def beispielStaette : Ausnahme :=
  { ort := .staette, zahl := 500, beginn := 420, ende := 1320, verboteneArt := false, keineGefaehrdung := .ja }

/-- Dieselbe Veranstaltung mit Schusswaffen. -/
example : ausgenommen beispielTag { beispielStaette with verboteneArt := true } = some .nein :=
  verbotene_art_nicht_nach_abs2 _ _ (by decide) (by decide) rfl

/-- § 13 Abs 2 an den Grenzen: 500 und 501 Personen, 6:59 und 7:00, Ende 24:00 (lit b) und 22:00 (lit c), 600 und 601 im Freien,
500 und 501 Plätze im Gastgewerbe; vor dem 1. Mai 2026 keine Antwort. -/
theorem ausnahme_anmeldung_grenze :
    ausgenommen beispielTag beispielStaette = some .ja ∧
    ausgenommen beispielTag { beispielStaette with zahl := 501 } = some .nein ∧
    ausgenommen beispielTag { beispielStaette with beginn := 419 } = some .nein ∧
    ausgenommen beispielTag { beispielStaette with ende := 1440 } = some .ja ∧
    ausgenommen beispielTag { beispielStaette with ende := 1441 } = some .nein ∧
    ausgenommen beispielTag { beispielStaette with beginn := 1200, ende := 1560 } = some .nein ∧
    ausgenommen beispielTag { beispielStaette with beginn := 1200, ende := 120 } = none ∧
    ausgenommen beispielTag { beispielStaette with ort := .freiluft, zahl := 600 } = some .ja ∧
    ausgenommen beispielTag { beispielStaette with ort := .freiluft, zahl := 601 } = some .nein ∧
    ausgenommen beispielTag { beispielStaette with ort := .freiluft, ende := 1321 } = some .nein ∧
    ausgenommen beispielTag { beispielStaette with ort := .freiluft, beginn := 419 } = some .nein ∧
    ausgenommen beispielTag { beispielStaette with ort := .freiluft, beginn := 420 } = some .ja ∧
    ausgenommen beispielTag { beispielStaette with ort := .gastgewerbe } = some .ja ∧
    ausgenommen beispielTag { beispielStaette with ort := .gastgewerbe, zahl := 501 } = some .nein ∧
    ausgenommen beispielTag { beispielStaette with keineGefaehrdung := .nein } = some .nein ∧
    ausgenommen beispielTag { beispielStaette with keineGefaehrdung := .offen } = some .offen ∧
    ausgenommen { jahr := 2026, monat := 4, tag := 30 } beispielStaette = none := by
  decide +kernel

/-- § 3 Abs 2: 2.000 ist klein, 2.001 groß. -/
theorem kleinveranstaltung_grenze :
    istGrossveranstaltung beispielTag 2000 = some false ∧ istGrossveranstaltung beispielTag 2001 = some true ∧
    istGrossveranstaltung { jahr := 2026, monat := 4, tag := 30 } 2001 = none := by
  decide +kernel

/-- § 14 Abs 1: 7 und 6 Werktage; mit besonderen Umständen 3 und 2; sind die Umstände offen, ist es auch die Antwort. -/
theorem werktage_anmeldung :
    rechtzeitig beispielTag 7 .nein = some .ja ∧ rechtzeitig beispielTag 6 .nein = some .nein ∧
    rechtzeitig beispielTag 3 .ja = some .ja ∧ rechtzeitig beispielTag 2 .ja = some .nein ∧
    rechtzeitig beispielTag 6 .offen = some .offen ∧
    rechtzeitig { jahr := 2026, monat := 4, tag := 30 } 7 .nein = none ∧
    rechtzeitig { jahr := 2026, monat := 5, tag := 1 } 7 .nein = some .ja := by
  decide +kernel

/-- § 14 Abs 1 am Grenzfall der Regelfrist: Anmeldung am siebenten Werktag vor der Veranstaltung (sieben Werktage vom Anmeldetag an) ist
ohne besondere Umstände rechtzeitig, am sechsten nicht. -/
theorem anmeldung_am_siebenten_werktag :
    rechtzeitig beispielTag 7 .nein = some .ja ∧ rechtzeitig beispielTag 6 .nein = some .nein := by
  decide +kernel

/-- § 14 Abs 1 am Grenzfall der verkürzten Frist: Anmeldung am dritten Werktag vor der Veranstaltung ist rechtzeitig, wenn die
Siebentagefrist wegen außergewöhnlicher oder unvorhersehbarer Umstände nicht eingehalten werden konnte, sonst nicht. -/
theorem anmeldung_am_dritten_werktag :
    rechtzeitig beispielTag 3 .ja = some .ja ∧ rechtzeitig beispielTag 3 .nein = some .nein ∧
    rechtzeitig beispielTag 3 .offen = some .offen := by
  decide +kernel

/-- § 23 Abs 1: Karfreitag (26. März 2027) und 24. Dezember; jedes der beiden Merkmale genügt. -/
theorem karfreitag_verbot :
    verbotenNachAbs1 { jahr := 2027, monat := 3, tag := 26 } .nein .ja = .ja ∧
    verbotenNachAbs1 { jahr := 2027, monat := 12, tag := 24 } .ja .nein = .ja ∧
    verbotenNachAbs1 { jahr := 2027, monat := 3, tag := 26 } .nein .nein = .nein ∧
    verbotenNachAbs1 { jahr := 2027, monat := 3, tag := 26 } .nein .offen = .offen ∧
    verbotenNachAbs1 { jahr := 2027, monat := 3, tag := 25 } .ja .ja = .nein ∧
    verbotenNachAbs1 { jahr := 2027, monat := 12, tag := 23 } .ja .ja = .nein ∧
    verbotenNachAbs1 { jahr := 2027, monat := 11, tag := 24 } .ja .ja = .nein ∧
    verbotenNachAbs1 { jahr := 2026, monat := 4, tag := 3 } .ja .ja = .offen := by
  decide +kernel

/-- § 30 Abs 2: beide Strafrahmen. -/
theorem geldstrafen :
    geldstrafeCent beispielTag true = some (some 150000, 2200000) ∧
    geldstrafeCent beispielTag false = some (none, 370000) ∧
    geldstrafeCent { jahr := 2026, monat := 4, tag := 30 } false = none := by
  decide +kernel

end AustrianLawLean.SbgVAG.Anmeldung
