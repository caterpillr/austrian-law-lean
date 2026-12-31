import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.GrundverkehrFrist

/-!
# Kärnten: Kärntner Kulturflächenschutzgesetz (K-KFSchG): Genehmigung der Kulturumwandlung, Auflage, Sperrfrist, Strafe

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Landesrecht Kärnten, Gesetzesnummer 10000221, Gesamttext in Kraft am 1. Jänner 2027 (Abruf 31. Dezember 2026,
Zwischenspeicher `.ris-cache/GF_LrK_10000221_2027-01-01.html`). Dokumentnummern: § 2 (Abs 1 bis 4) `LKT40009385` (seit 1. 1. 2014;
die Fassung 1. 7. 1997 bis 31. 12. 2013 `LKT12004268` ist nicht gelesen), § 3 `LKT40009386` (seit 1. 1. 2014), § 4 `LKT12004270`
(seit 1. 7. 1997), § 5 `LKT12004271`, § 6 `LKT12004272`, § 7 `LKT12004273`, § 8 `LKT40009387` (seit 1. 1. 2014), § 9 `LKT40009388`
(seit 1. 1. 2014), § 10 `LKT40009389` (seit 1. 1. 2014; Fassung bis 31. 12. 2013 `LKT12004276` nicht gelesen), § 11 `LKT12004277`.

Die Fassung des § 2 und des § 10 (und der §§ 3, 8, 9) vor dem 1. Jänner 2014 ist nicht gelesen. Für Tage davor gibt
`genehmigungspflichtAm` und `strafrahmenCent` `none`.

## Annahmen (Lesarten)

* Der 30 m breite Streifen (§ 2 Abs 1) ist geschlossen: genau 30 m liegen darin (Lesart). `imStreifen` ist die Grenze.
* Die Eigenschaft als landwirtschaftliche Kulturfläche (§ 2 Abs 3) ist eine Tatfrage mit zwei Alternativen: die Widmung im
  Flächenwidmungsplan oder die tatsächliche landwirtschaftliche Verwendung (VwGH 26. 1. 2006, 2005/07/0114). Eine Widmung als Bauland
  allein entscheidet nichts. `kulturflaecheNach` verbindet beide mit ‚oder‘.
* Ob die eigene Fläche als „landwirtschaftliche Grundfläche“ (§ 2 Abs 1) etwas anderes ist als eine „Kulturfläche“ (§ 2 Abs 3), hat
  der VwGH offen gelassen (2005/07/0114, X02, X04, X07). Das Modell liest beide gleich; das ist eine Lesart, als Eingabe
  `eigeneFlaecheLandw` gekennzeichnet.
* Kurzumtriebsflächen: die Umtriebszeit „bis zu 30 Jahren“ ist höchstens 30 Jahre (Grenze eingeschlossen).
* Die Auflage (§ 5 Abs 1): der Streifen ist „im allgemeinen fünf Meter“; „bis auf 3 m herabgesetzt oder bis auf dreißig Meter erhöht“
  heißt 3 m bis 30 m, Grenzen eingeschlossen (`zulaessigerStreifenM`).
* § 5 Abs 3 („ist deren Breite … einzurechnen“): die Breite der Verkehrsfläche oder des Gewässers wird auf den Abstand angerechnet
  (Lesart), der verbleibende freizuhaltende Streifen ist `restStreifenM` (nicht unter 0).
* Die Zählung der zehn Jahre (§ 7): der Jahrestag ist noch rechnerisch innerhalb. Ob die Hemmung 2020 diese Frist erfasst, ist eine
  Lesart (COVID-19-VwBG über `behoerdenfrist`); die Gegenlesart ist das rechnerische Ende am Jahrestag ohne Verlängerung. Die Verschiebung eines freien Endes (§ 33 AVG,
  § 903 ABGB) und die Hemmung vom 22. März bis 30. April 2020 (COVID-19-VwBG) rechnet `GrundverkehrFrist.behoerdenfrist`; dazwischen
  ist es `offen`. Eine Frist, die 2020 läuft, endet deshalb später als der Jahrestag.
* § 10 Abs 2: „bis zu € 2.200,–“ ist die Obergrenze in Cent (220 000 Cent).

## Rechtsprechung

* VwGH 26. 1. 2006, 2005/07/0114, ECLI:AT:VWGH:2006:2005070114.X05: alternativ Widmung oder tatsächliche landwirtschaftliche Nutzung;
  die Widmung als Bauland-Dorfgebiet allein sagt noch nichts (`kulturflaecheNach`, `beispiel_dorfgebiet`).
* VwGH 26. 1. 2006, 2005/07/0114, ECLI:AT:VWGH:2006:2005070114.X02, X04 und X07: der Unterschied zwischen „Grundfläche“ und
  „Kulturfläche“ ist nicht entschieden (Lesart oben).
* LVwG Kärnten 5. 5. 2014, KLVwG-1111-1112/4/2014, ECLI:AT:LVWGKA:2014:KLVwG.1111.1112.4.2014: wer eine Christbaumkultur ohne die vorgeschriebene
  Genehmigung anlegt (0,2 ha), begeht die Verwaltungsübertretung nach § 10 Abs 1 lit a; die Meldung bei der Landwirtschaftskammer
  im Förderantrag ersetzt die Genehmigung nicht. Das Modell hat deshalb keine Meldung als Ersatz für `genehmigungEingeholt`.
* VwGH 24. 4. 2003, 2002/07/0164, ECLI:AT:VWGH:2003:2002070164.X01 (und VwGH 6. 11. 2003, 2002/07/0129, ECLI:AT:VWGH:2003:2002070129.X02):
  eine Aufforstung unter dem Gesetz LGBl 1930/32 blieb rechtswidrig und konnte nach dem Außerkrafttreten beseitigt werden (§ 11 Abs 2 bis 4
  ist nur der Übergang; nicht im Modell).

## Befunde

* Eine Christbaumkultur auf landwirtschaftlicher Fläche in 10 m Abstand zu einem Ackerbau-Nachbarn braucht die Genehmigung
  (`genehmigung_christbaum`); die Grenze 30 m ist eingeschlossen (`streifen_30`, `streifen_31`).
* Naturverjüngung ist rechtzeitig genehmigt, solange die Holzgewächse im Durchschnitt unter einem Meter sind: 99 cm ja, 100 cm nicht
  mehr (`natur_99`, `natur_100`).
* Die Auflage nach § 5 Abs 1 kann den Streifen zwischen 3 und 30 m setzen; 2 m und 31 m sind nicht zulässig (`streifen_grenzen`).
* Am zehnten Jahrestag der Anlage (1. Juni 2026) ist die Vorschreibung noch zulässig (`sperre_jahrestag`). Nach der Lesart oben
  verschiebt sich das späteste Ende, weil die zehn Jahre 2020 umfassen: am 1. Juli 2026 ist es deshalb noch `offen`, am 1. Dezember 2026
  gesperrt (`sperre_offen_2020`, `sperre_nach`). Fünf Zehntel Überschirmung sperren unabhängig von den Jahren (`ueberschirmung_5`).
* Die Strafe bis 2.200 Euro gilt seit 1. 1. 2014; für frühere Tage ist die Höhe nicht gelesen (`strafrahmen_vorher`).
* § 10 Abs 3: Eine Ersatzfreiheitsstrafe ist bei Uneinbringlichkeit ausgeschlossen (nicht gerechnet, Befund).

## Nicht modelliert

* § 1 (Ziel): Zweckbestimmung, keine Rechtsfolge.
* § 3 Abs lit a (Almen nach § 6b Abs 3 K-LWG): Eingabe `alm`; die Mindestflächen des K-LWG sind im Modul `KrntLWG.Alm` gerechnet.
* § 4 Abs 1, 3 (Antragsteller, Inhalt des Antrags): Verfahrensrecht, keine Frist und kein Betrag.
* § 5 Abs 2 (Messung von der Stammmitte und den Trieben): die Eingabe ist der gemessene Abstand.
* § 5 Abs 4 (Mitteilung an das Vermessungsamt): Verwaltungsaufgabe.
* § 6 (amtswegige Vorschreibung und Frist): die Frist steht im Bescheid, keine Rechenregel; die Vorschreibung ist nur über `zulaessigNach7` gesperrt.
* § 8 (Parteien nach AVG): keine Rechnung; Parteistellung ist Verfahrensrecht.
* § 9 („entfällt“).
* § 10 Abs 1 lit b und c (Auflage, Vorschreibung nicht erfüllt): als Eingaben von `verwaltungsuebertretung`, nicht eigene Tatbestände.
* § 11 (Inkrafttreten, Übergang vom Gesetz LGBl 1930/32): Fassung ab 1. 7. 1997 laut RIS; Übergangsverfahren sind abgeschlossen oder nicht Gegenstand.

## Geltungsbeginn

Die §§ 1, 4 bis 7 und 11 gelten in der geltenden Fassung seit 1. Juli 1997; die §§ 2, 3, 8, 9 und 10 seit 1. Jänner 2014. Für Tage vor
dem 1. Jänner 2014 gibt `genehmigungspflichtAm` und `strafrahmenCent` `none`; vor dem 1. Juli 1997 gilt das Gesetz nicht (§ 11 Abs 1 und 2).

## Stellen

Die Zuordnung der Absätze steht hier als Text; `tools/stellen.py` findet Landesgesetze mit gleicher Gesetzesnummer
(10000221 in Burgenland und Kärnten) nicht, deshalb keine Tags.

Nicht modelliert, 10000221/p1: Ziel des Gesetzes; Zweckbestimmung ohne Rechtsfolge.
Modelliert: 10000221/p2/abs1-4
Modelliert: 10000221/p3
Nicht modelliert, 10000221/p4/abs1: Antragsteller; Verfahrensrecht.
Modelliert: 10000221/p4/abs2
Nicht modelliert, 10000221/p4/abs3: Antragsinhalt; Verfahrensrecht ohne Frist.
Modelliert: 10000221/p5/abs1
Nicht modelliert, 10000221/p5/abs2: Messweise; Eingabe ist der gemessene Abstand.
Modelliert: 10000221/p5/abs3
Nicht modelliert, 10000221/p5/abs4: Mitteilung an das Vermessungsamt.
Nicht modelliert, 10000221/p6: die Vorschreibung ist nur über die Sperre des § 7 gerechnet.
Modelliert: 10000221/p7
Nicht modelliert, 10000221/p8: Parteistellung nach AVG; Verfahrensrecht.
Nicht modelliert, 10000221/p9: entfällt.
Modelliert: 10000221/p10/abs1
Modelliert: 10000221/p10/abs2
Nicht modelliert, 10000221/p10/abs3: Ersatzfreiheitsstrafe nur im Befund
Nicht modelliert, 10000221/p11: Inkrafttreten und Übergang; Fassung nach RIS.

-/

namespace AustrianLawLean.KrntKFSchG
-- Modultabelle: §§ 2 bis 10 Kärntner Kulturflächenschutzgesetz (Gesetzesnummer 10000221) | `streifen_30`, `natur_99`, `sperre_jahrestag`, `krnt_strafrahmen_nachher`

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-- Beginn der geltenden Fassung der meisten Paragraphen (§§ 1, 4 bis 7, 11): 1. Juli 1997. -/
def gesetzBeginn : Datum := ⟨1997, 7, 1⟩

/-- Beginn der Fassung von § 2, § 3, § 8, § 9 und § 10: 1. Jänner 2014. -/
def fassung2014 : Datum := ⟨2014, 1, 1⟩

/-- Strafrahmen des § 10 Abs 2 in Cent: 2.200 Euro, seit 1. Jänner 2014; für einen Stichtag davor `none`. -/
def strafrahmenCent (stichtag : Datum) : Option Nat :=
  if Datum.le fassung2014 stichtag then some 220000 else none

/-- Art der Kulturumwandlung nach § 2 Abs 2. -/
inductive Umwandlung where
  | aufforstung
  | forstgarten
  | christbaumkultur
  | fruchtplantage
  | kurzumtrieb (umtriebsJahre : Nat)
  | baumreihe (windschutz : Wertung)
  | naturverjuengung
  deriving DecidableEq, Repr

/-- § 2 Abs 2: Kulturumwandlung. Eine Baumreihe ist keine, wenn sie Windschutzanlage im Sinn des Forstgesetzes ist (Wertung). -/
def kulturumwandlung : Umwandlung → Wertung
  | .aufforstung => ja
  | .forstgarten => ja
  | .christbaumkultur => ja
  | .fruchtplantage => ja
  | .kurzumtrieb j => ofBool (decide (j ≤ 30))
  | .baumreihe w => nicht w
  | .naturverjuengung => ja

/-- Ein Punkt liegt im 30 m breiten Streifen, wenn sein Abstand von der gemeinsamen Grenze höchstens 30 m beträgt (Lesart: geschlossen). -/
def imStreifen (abstandM : Nat) : Bool := decide (abstandM ≤ 30)

/-- § 2 Abs 3 und 4: landwirtschaftliche Kulturfläche, wenn die Widmung oder die tatsächliche landwirtschaftliche Nutzung zutrifft. -/
def kulturflaecheNach (widmung tatsaechlichGenutzt : Wertung) : Wertung :=
  oder widmung tatsaechlichGenutzt

/-- § 2 Abs 1: Genehmigungspflicht. Die eigene Fläche ist landwirtschaftlich, das Nachbargrundstück ist eine Kulturfläche,
    die einem anderen Eigentümer oder Nutzungsberechtigten gehört (`anderer`), die Umwandlung liegt im Streifen, sie ist eine
    Kulturumwandlung und es liegt keine Ausnahme nach § 3 vor (Alm oder Wald). -/
def genehmigungspflicht (eigeneFlaecheLandw nachbarKulturflaeche anderer : Wertung) (abstandM : Nat) (u : Umwandlung)
    (ausgenommen : Wertung) : Wertung :=
  und (und (und (und eigeneFlaecheLandw nachbarKulturflaeche) anderer) (ofBool (imStreifen abstandM)))
    (und (kulturumwandlung u) (nicht ausgenommen))

/-- Dieselbe Genehmigungspflicht für ein Datum: vor dem 1. Jänner 2014 ist die Fassung nicht gelesen, also `none`. -/
def genehmigungspflichtAm (stichtag : Datum) (eigeneFlaecheLandw nachbarKulturflaeche anderer : Wertung) (abstandM : Nat)
    (u : Umwandlung) (ausgenommen : Wertung) : Option Wertung :=
  if Datum.le fassung2014 stichtag then some (genehmigungspflicht eigeneFlaecheLandw nachbarKulturflaeche anderer abstandM u ausgenommen)
  else none

/-- § 3 lit a und b: Almen nach § 6b Abs 3 K-LWG und Wald im Sinn des Forstgesetzes sind ausgenommen. -/
def ausgenommenFlaeche (alm wald : Wertung) : Wertung :=
  oder alm wald

/-- § 4 Abs 2: die Genehmigung ist rechtzeitig, bei Naturverjüngung vor einer Durchschnittshöhe von einem Meter (100 cm). Bei
    Aufforstung, Saat und den übrigen Kulturen vor dem Beginn (Eingabe). -/
def rechtzeitig (u : Umwandlung) (vorBeginn : Wertung) (hoeheCm : Nat) : Wertung :=
  match u with
  | .naturverjuengung => ofBool (decide (hoeheCm < 100))
  | _ => vorBeginn

/-- Rechtsfolge ohne Auflage (§ 5 Abs 1 Satz 1): ohne Auflage erteilt, wenn keine wesentlichen Nachteile zu erwarten sind. -/
def genehmigungOhneAuflage (nachteile : Wertung) : Wertung :=
  nicht nachteile

/-- Rechtsfolge mit Auflage (§ 5 Abs 1 Satz 2): `ja` nur, wenn Nachteile bestehen und durch Auflagen ausgeglichen werden können. -/
def genehmigungMitAuflage (nachteile auflageMoeglich : Wertung) : Wertung :=
  und nachteile auflageMoeglich

/-- § 5 Abs 1: Genehmigung ohne Auflage, wenn keine wesentlichen Bewirtschaftungsnachteile zu erwarten sind; mit Auflage (fünf Meter
    freizuhalten), wenn sie durch Auflagen ausgeglichen werden können. Kann nichts ausgeglichen werden, sagt der Text nichts: offen. -/
def genehmigung (nachteile auflageMoeglich : Wertung) : Wertung :=
  match nachteile with
  | nein => ja
  | ja => match auflageMoeglich with
    | ja => ja
    | _ => offen
  | offen => offen

/-- § 5 Abs 1 Satz 2: der Streifen von Holzgewächsen ist von 3 m bis 30 m festzusetzen (Grenzen eingeschlossen). -/
def zulaessigerStreifenM (m : Nat) : Bool := decide (3 ≤ m ∧ m ≤ 30)

/-- § 5 Abs 1 Satz 2: der Standardstreifen beträgt fünf Meter. -/
def standardStreifenM : Nat := 5

/-- § 5 Abs 3: die Breite der trennenden Verkehrsfläche oder des Gewässers wird auf den Abstand angerechnet (Lesart); was
    freizuhalten bleibt, ist nicht negativ. -/
def restStreifenM (abstandM breiteM : Nat) : Nat :=
  abstandM - breiteM

/-- § 7: bei Aufforstung, Forstgarten und den übrigen Kulturen des § 2 Abs 2 lit b sind das Verfahren und die Vorschreibung nach
    zehn Jahren ab Anlegung gesperrt; bei Naturverjüngung (lit c) nach einer Überschirmung von fünf Zehnteln, nicht nach Jahren. Rechnerisch endet die Frist am Jahrestag;
    die Verschiebung eines freien Endes und die Hemmung vom 22. März bis 30. April 2020 (COVID-19-VwBG) rechnet
    `GrundverkehrFrist.behoerdenfrist`, weil es eine Frist der Behörde ist. Ergebnis: `ja` = noch zulässig, `nein` = gesperrt,
    `offen` dazwischen. -/
def zulaessigNach7 (u : Umwandlung) (beginn tag : Datum) (ueberschirmt : Wertung) : Wertung :=
  match u with
  | .naturverjuengung => nicht ueberschirmt
  | _ => GrundverkehrFrist.behoerdenfrist beginn (Datum.plusJahre beginn 10) tag

/-- § 10 Abs 1: Verwaltungsübertretung, wenn die Genehmigung nicht rechtzeitig eingeholt wurde, eine Auflage nicht erfüllt
    oder eine Vorschreibung nicht befolgt wurde. -/
def verwaltungsuebertretung (genehmigungFehlt auflageNichtErfuellt vorschreibungNichtErfuellt : Wertung) : Wertung :=
  oder genehmigungFehlt (oder auflageNichtErfuellt vorschreibungNichtErfuellt)

/-! ## Sätze -/

/-- Bestehen wesentliche Nachteile und ist kein Ausgleich durch Auflagen möglich, sagt § 5 Abs 1 nichts: das Ergebnis ist offen,
    nicht nein (Schweigen des Textes ist kein Nein). -/
theorem genehmigung_ohne_ausgleich_offen :
    genehmigung ja nein = offen := by decide

/-- Der Streifen nach § 5 Abs 1 liegt im Bereich 3 m bis 30 m, und der Standard 5 m liegt darin. -/
theorem standard_im_bereich : zulaessigerStreifenM standardStreifenM = true := by decide

/-- Offen bleibt offen: ist die Genehmigungspflicht offen und liegen die anderen Tatbestände nicht vor, ist die Übertretung offen. -/
theorem strafe_offen_bleibt : verwaltungsuebertretung offen nein nein = offen := by decide

/-! ## Beispiele -/

theorem beispiel_dorfgebiet : kulturflaecheNach nein ja = ja := by decide
theorem genehmigung_christbaum : genehmigungspflicht ja ja ja 10 .christbaumkultur nein = ja := by decide
theorem genehmigung_nur_anderer : genehmigungspflicht ja ja nein 10 .christbaumkultur nein = nein := by decide
theorem streifen_30 : genehmigungspflicht ja ja ja 30 .aufforstung nein = ja := by decide
theorem streifen_31 : genehmigungspflicht ja ja ja 31 .aufforstung nein = nein := by decide
theorem kurzumtrieb_30 : kulturumwandlung (.kurzumtrieb 30) = ja := by decide
theorem kurzumtrieb_31 : kulturumwandlung (.kurzumtrieb 31) = nein := by decide
theorem wald_ausgenommen : genehmigungspflicht ja ja ja 10 .aufforstung ja = nein := by decide
theorem natur_99 : rechtzeitig .naturverjuengung offen 99 = ja := by decide
theorem natur_100 : rechtzeitig .naturverjuengung offen 100 = nein := by decide
theorem streifen_grenzen : zulaessigerStreifenM 2 = false ∧ zulaessigerStreifenM 3 = true ∧
    zulaessigerStreifenM 30 = true ∧ zulaessigerStreifenM 31 = false := by decide
theorem rest_streifen : restStreifenM 5 2 = 3 ∧ restStreifenM 5 6 = 0 := by decide
theorem sperre_jahrestag : zulaessigNach7 .aufforstung ⟨2016, 6, 1⟩ ⟨2026, 6, 1⟩ nein = ja := by decide
theorem sperre_offen_2020 : zulaessigNach7 .aufforstung ⟨2016, 6, 1⟩ ⟨2026, 7, 1⟩ nein = offen := by decide
theorem sperre_nach : zulaessigNach7 .aufforstung ⟨2016, 6, 1⟩ ⟨2026, 12, 1⟩ nein = nein := by decide
theorem ueberschirmung_5 : zulaessigNach7 .naturverjuengung ⟨2016, 6, 1⟩ ⟨2020, 1, 1⟩ ja = nein := by decide
theorem naturverjuengung_ohne_jahre : zulaessigNach7 .naturverjuengung ⟨2016, 6, 1⟩ ⟨2026, 12, 1⟩ nein = ja := by decide
theorem krnt_strafrahmen_vorher : strafrahmenCent ⟨2013, 12, 31⟩ = none := by decide
theorem krnt_strafrahmen_nachher : strafrahmenCent ⟨2014, 1, 1⟩ = some 220000 := by decide

end AustrianLawLean.KrntKFSchG
