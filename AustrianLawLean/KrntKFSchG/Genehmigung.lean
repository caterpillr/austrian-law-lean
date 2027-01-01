import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.GrundverkehrFrist
import AustrianLawLean.Grundlagen.Lebensalter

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
* Kurzumtriebsflächen: die Umtriebszeit „bis zu 30 Jahren“ ist höchstens 30 Jahre (Grenze eingeschlossen). Bei längerer Umtriebszeit
  ist das Ergebnis `offen`: lit b erfasst die Fläche nicht, die Pflanzung kann aber eine ‚Aufforstung (Pflanzung, Saat)‘ nach lit a sein.
* Eine Windschutzanlage nimmt lit b bei den Baumreihen aus. Dass sie auch keine Aufforstung nach lit a ist, ist eine Lesart.
* Die Nachbarfläche muss angrenzen (§ 2 Abs 1) oder nur durch eine Verkehrsfläche oder ein Gewässer getrennt sein (§ 2 Abs 4).
  Das ist Teil der Eingabe `nachbarKulturflaeche`.
* § 7 (zehn Jahre) und Burgenlands Auftragsfrist rechnet `behoerdenfrist`; für Fristen, die das Frühjahr 2020 berühren, zählt dieser
  Baustein neben den ausgenommenen Tagen auch den Zuschlag von bis zu sechs Wochen für Entscheidungsfristen. Ob die zehn Jahre eine
  solche Frist sind, ist nicht entschieden; im so verlängerten Bereich ist das Ergebnis deshalb `offen`.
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
* Nicht gelesen und deshalb nicht als Beleg zitiert: VwGH 2002/07/0164 und 2002/07/0129 sowie LVwG Kärnten KLVwG-1111-1112/4/2014.

## Befunde

* Eine Christbaumkultur auf landwirtschaftlicher Fläche in 10 m Abstand zu einem Ackerbau-Nachbarn braucht die Genehmigung
  (`genehmigung_christbaum`); die Grenze 30 m ist eingeschlossen (`streifen_30`, `streifen_31`).
* Bei Naturverjüngung ist die Genehmigung rechtzeitig eingeholt, solange die Holzgewächse im Durchschnitt unter einem Meter sind: 99 cm ja, 100 cm nicht
  mehr (`natur_99`, `natur_100`).
* Die Auflage nach § 5 Abs 1 kann den Streifen zwischen 3 und 30 m setzen; 2 m und 31 m sind nicht zulässig (`streifen_grenzen`).
* Am zehnten Jahrestag der Anlage (1. Juni 2026) ist die Vorschreibung noch zulässig (`sperre_jahrestag`). Nach der Lesart oben
  verschiebt sich das späteste Ende, weil die zehn Jahre 2020 umfassen: am 1. Juli 2026 ist es deshalb noch `offen`, am 1. Dezember 2026
  gesperrt (`sperre_offen_2020`, `sperre_nach`). Bei Naturverjüngung sperren fünf Zehntel Überschirmung unabhängig von den Jahren
  (`ueberschirmung_sperrt`).
* Die Strafe bis 2.200 Euro gilt seit 1. 1. 2014; für frühere Tage ist die Höhe nicht gelesen (`krnt_strafrahmen_vorher`).
* Wird die Genehmigung nicht rechtzeitig eingeholt, hat die Behörde den Streifen mit Bescheid vorzuschreiben, solange § 7 nicht sperrt
  (`vorschreibungPflicht`, `vorschreibung_pflicht`).
* § 10 Abs 3: Für den Fall der Uneinbringlichkeit darf seit 1. 1. 2014 keine Ersatzfreiheitsstrafe festgesetzt werden
  (`ersatzfreiheitsstrafeErlaubt`). Wer am Tattag noch nicht 14 ist, ist nicht strafbar (§ 4 Abs 1 VStG, `strafbar`).

## Nicht modelliert

@nicht-modelliert 10000221/p1@LKT12004267/t1: Ziel des Gesetzes; Zweckbestimmung ohne Rechtsfolge.
@nicht-modelliert 10000221/p4@LKT12004270/t1/satz1: Überschrift.
@nicht-modelliert 10000221/p4@LKT12004270/abs1: Antragsteller; Verfahrensrecht ohne Frist und Betrag.
@nicht-modelliert 10000221/p4@LKT12004270/abs3/satz1: Inhalt des Antrags; Verfahrensrecht.
@nicht-modelliert 10000221/p4@LKT12004270/abs3/lita: Inhalt des Antrags; Verfahrensrecht.
@nicht-modelliert 10000221/p4@LKT12004270/abs3/litb: Inhalt des Antrags; Verfahrensrecht.
@nicht-modelliert 10000221/p4@LKT12004270/abs3/litc: Inhalt des Antrags; Verfahrensrecht.
@nicht-modelliert 10000221/p4@LKT12004270/abs3/litd: Inhalt des Antrags; Verfahrensrecht.
@nicht-modelliert 10000221/p5@LKT12004271/t1/satz1: Überschrift.
@nicht-modelliert 10000221/p5@LKT12004271/abs2: Messweise; Eingabe ist der gemessene Abstand.
@nicht-modelliert 10000221/p5@LKT12004271/abs4: Mitteilung der Behörde an das Vermessungsamt; Verwaltungsaufgabe.
@nicht-modelliert 10000221/p8@LKT40009387/t1: Parteistellung nach AVG (Eigentümer und Nutzungsberechtigte beider Flächen); Verfahrensrecht.
@nicht-modelliert 10000221/p11/t1/satz1: Überschrift.
@nicht-modelliert 10000221/p11/abs1: Inkrafttreten; Fassung nach RIS (`gesetzBeginn`).
@nicht-modelliert 10000221/p11/abs2: Außerkrafttreten des Gesetzes LGBl 1930/32.
@nicht-modelliert 10000221/p11/abs3: Übergang anhängiger Verfahren von 1997.
@nicht-modelliert 10000221/p11/abs4: Einstellung damals anhängiger Strafverfahren.

* § 6: die Frist für den bescheidmäßigen Zustand steht im Bescheid, keine Rechenregel.
* § 9 hat keinen Wortlaut („entfällt“).
* § 10 Abs 1 lit b und c (Auflage, Vorschreibung nicht erfüllt) sind Eingaben von `verwaltungsuebertretung`.

## Geltungsbeginn

Die §§ 1, 4 bis 7 und 11 gelten in der geltenden Fassung seit 1. Juli 1997; die §§ 2, 3, 8, 9 und 10 seit 1. Jänner 2014. Für Tage vor
dem 1. Jänner 2014 gibt `genehmigungspflichtAm` und `strafrahmenCent` `none`; vor dem 1. Juli 1997 gilt das Gesetz nicht (§ 11 Abs 1 und 2).

-/

namespace AustrianLawLean.KrntKFSchG
-- Modultabelle: §§ 2 bis 7 und 10 Kärntner Kulturflächenschutzgesetz (Gesetzesnummer 10000221) | `streifen_30`, `natur_99`, `sperre_jahrestag`, `vorschreibung_pflicht`, `krnt_strafrahmen_nachher`

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-- Beginn der geltenden Fassung der meisten Paragraphen (§§ 1, 4 bis 7, 11): 1. Juli 1997. -/
def gesetzBeginn : Datum := ⟨1997, 7, 1⟩

/-- Beginn der Fassung von § 2, § 3, § 8, § 9 und § 10: 1. Jänner 2014. -/
def fassung2014 : Datum := ⟨2014, 1, 1⟩

/-- Strafrahmen des § 10 Abs 2 in Cent: 2.200 Euro, seit 1. Jänner 2014; für einen Stichtag davor `none`.

    @key 10000221/p10/abs2 -/
def strafrahmenCent (stichtag : Datum) : Option Nat :=
  if Datum.le fassung2014 stichtag then some 220000 else none

/-- Art der Kulturumwandlung nach § 2 Abs 2. -/
inductive Umwandlung where
  | aufforstung
  | forstgarten
  | christbaumkultur
  | fruchtplantage
  | kurzumtrieb (umtriebsJahre : Nat)
  | forstsamenplantage
  | baumreihe (windschutz : Wertung)
  | naturverjuengung
  deriving DecidableEq, Repr

/-- § 2 Abs 2: Kulturumwandlung. Eine Baumreihe ist keine, wenn sie Windschutzanlage im Sinn des Forstgesetzes ist (Wertung).

    @key 10000221/p2@LKT40009385/abs2/satz1
    @key 10000221/p2@LKT40009385/abs2/lita
    @key 10000221/p2@LKT40009385/abs2/litb
    @key 10000221/p2@LKT40009385/abs2/litc -/
def kulturumwandlung : Umwandlung → Wertung
  | .aufforstung => ja
  | .forstgarten => ja
  | .forstsamenplantage => ja
  | .christbaumkultur => ja
  | .fruchtplantage => ja
  | .kurzumtrieb j => if j ≤ 30 then ja else offen
  | .baumreihe w => nicht w
  | .naturverjuengung => ja

/-- Ein Punkt liegt im 30 m breiten Streifen, wenn sein Abstand höchstens 30 m beträgt (Lesart: geschlossen). Gemessen wird bei
    angrenzenden Grundstücken von der gemeinsamen Grenze (§ 2 Abs 1), bei Trennung durch Verkehrsfläche oder Gewässer von der Grenze der
    landwirtschaftlichen Kulturfläche, die Breite der Straße oder des Gewässers zählt also mit (§ 2 Abs 4).

    @key 10000221/p2@LKT40009385/abs4 -/
def imStreifen (abstandCm : Nat) : Bool := decide (abstandCm ≤ 3000)

/-- § 2 Abs 3 und 4: landwirtschaftliche Kulturfläche, wenn die Widmung oder die tatsächliche landwirtschaftliche Nutzung zutrifft.

    @key 10000221/p2@LKT40009385/abs3 -/
def kulturflaecheNach (widmung tatsaechlichGenutzt : Wertung) : Wertung :=
  oder widmung tatsaechlichGenutzt

/-- § 2 Abs 1 und 4: Genehmigungspflicht. Die eigene Fläche ist landwirtschaftlich, das angrenzende (oder nur durch Verkehrsfläche oder
    Gewässer getrennte) Nachbargrundstück ist eine Kulturfläche,
    die einem anderen Eigentümer oder Nutzungsberechtigten gehört (`anderer`), die Umwandlung liegt im Streifen, sie ist eine
    Kulturumwandlung und es liegt keine Ausnahme nach § 3 vor (Alm oder Wald).

    @key 10000221/p2@LKT40009385/abs1 -/
def genehmigungspflicht (eigeneFlaecheLandw nachbarKulturflaeche anderer : Wertung) (abstandCm : Nat) (u : Umwandlung)
    (ausgenommen : Wertung) : Wertung :=
  und (und (und (und eigeneFlaecheLandw nachbarKulturflaeche) anderer) (ofBool (imStreifen abstandCm)))
    (und (kulturumwandlung u) (nicht ausgenommen))

/-- Dieselbe Genehmigungspflicht für ein Datum: vor dem 1. Jänner 2014 ist die Fassung nicht gelesen, also `none`. -/
def genehmigungspflichtAm (stichtag : Datum) (eigeneFlaecheLandw nachbarKulturflaeche anderer : Wertung) (abstandCm : Nat)
    (u : Umwandlung) (ausgenommen : Wertung) : Option Wertung :=
  if Datum.le fassung2014 stichtag then some (genehmigungspflicht eigeneFlaecheLandw nachbarKulturflaeche anderer abstandCm u ausgenommen)
  else none

/-- § 3 lit a und b: Almen nach § 6b Abs 3 K-LWG und Wald im Sinn des Forstgesetzes sind ausgenommen.

    @key 10000221/p3@LKT40009386/t1/satz1
    @key 10000221/p3@LKT40009386/lita
    @key 10000221/p3@LKT40009386/litb -/
def ausgenommenFlaeche (alm wald : Wertung) : Wertung :=
  oder alm wald

/-- § 4 Abs 2: die Genehmigung ist rechtzeitig, bei Naturverjüngung vor einer Durchschnittshöhe von einem Meter (100 cm). Bei
    Aufforstung, Saat und den übrigen Kulturen vor dem Beginn (Eingabe).

    @key 10000221/p4@LKT12004270/abs2/satz1
    @key 10000221/p4@LKT12004270/abs2/lita
    @key 10000221/p4@LKT12004270/abs2/litb -/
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

/-- § 5 Abs 1: Genehmigung ohne Auflage, wenn keine wesentlichen Bewirtschaftungsnachteile zu erwarten sind; mit Auflage (ein im Allgemeinen fünf Meter breiter Streifen,
    3 bis 30 m), wenn sie durch Auflagen ausgeglichen werden können. Kann nichts ausgeglichen werden, sagt der Text nichts: offen.

    @key 10000221/p5@LKT12004271/abs1/satz1
    @key 10000221/p5@LKT12004271/abs1/satz2 -/
def genehmigung (nachteile auflageMoeglich : Wertung) : Wertung :=
  match nachteile with
  | nein => ja
  | ja => match auflageMoeglich with
    | ja => ja
    | _ => offen
  | offen => offen

/-- § 5 Abs 1 Satz 2: der Streifen von Holzgewächsen ist von 3 m bis 30 m festzusetzen (Grenzen eingeschlossen).

    @key 10000221/p5@LKT12004271/abs1/satz3 -/
def zulaessigerStreifenM (m : Nat) : Bool := decide (3 ≤ m ∧ m ≤ 30)

/-- § 5 Abs 1 Satz 2: der Standardstreifen beträgt fünf Meter. -/
def standardStreifenM : Nat := 5

/-- § 5 Abs 3: die Breite der trennenden Verkehrsfläche oder des Gewässers wird auf den Abstand angerechnet (Lesart); was
    freizuhalten bleibt, ist nicht negativ.

    @key 10000221/p5@LKT12004271/abs3 -/
def restStreifenM (abstandM breiteM : Nat) : Nat :=
  abstandM - breiteM

/-- § 7: bei Aufforstung, Forstgarten und den übrigen Kulturen des § 2 Abs 2 lit b sind das Verfahren und die Vorschreibung nach
    zehn Jahren ab Anlegung gesperrt; bei Naturverjüngung (lit c) nach einer Überschirmung von fünf Zehnteln, nicht nach Jahren. Rechnerisch endet die Frist am Jahrestag;
    die Verschiebung eines freien Endes und die Hemmung vom 22. März bis 30. April 2020 (COVID-19-VwBG) rechnet
    `GrundverkehrFrist.behoerdenfrist`, weil es eine Frist der Behörde ist. Ergebnis: `ja` = durch § 7 nicht gesperrt, `nein` = gesperrt,
    `offen` dazwischen.

    @key 10000221/p7@LKT12004273/t1 -/
def zulaessigNach7 (u : Umwandlung) (beginn tag : Datum) (ueberschirmt : Wertung) : Wertung :=
  match u with
  | .naturverjuengung => nicht ueberschirmt
  | _ => GrundverkehrFrist.behoerdenfrist beginn (Datum.plusJahre beginn 10) tag

/-- § 10 Abs 1: Verwaltungsübertretung, wenn die Genehmigung nicht rechtzeitig eingeholt wurde, eine Auflage nicht erfüllt
    oder eine Vorschreibung nicht befolgt wurde.

    @key 10000221/p10/abs1/satz1
    @key 10000221/p10/abs1/lita
    @key 10000221/p10/abs1/litb
    @key 10000221/p10/abs1/litc -/
def verwaltungsuebertretung (genehmigungFehlt auflageNichtErfuellt vorschreibungNichtErfuellt : Wertung) : Wertung :=
  oder genehmigungFehlt (oder auflageNichtErfuellt vorschreibungNichtErfuellt)

/-- § 6: die Behörde hat den Streifen mit Bescheid vorzuschreiben, wenn die Genehmigung nötig war (`pflichtig`), nicht rechtzeitig
    eingeholt wurde (`istRechtzeitig`) und § 7 die Vorschreibung nicht sperrt (`offenNach7`, Ergebnis von `zulaessigNach7`).

    @key 10000221/p6@LKT12004272/t1 -/
def vorschreibungPflicht (pflichtig istRechtzeitig offenNach7 : Wertung) : Wertung :=
  und (und pflichtig (nicht istRechtzeitig)) offenNach7

/-- § 10 mit § 4 Abs 1 VStG: strafbar nur, wer am Tattag das 14. Lebensjahr vollendet hat (`geburt`, tagesgenau). -/
def strafbar (geburt tat : Datum) (uebertretung : Wertung) : Wertung :=
  und (ofBool (Datum.vollendetNachAblauf geburt tat 14)) uebertretung

/-- § 10 Abs 3: keine Ersatzfreiheitsstrafe bei Uneinbringlichkeit (seit 1. Jänner 2014); für einen Tag davor `none`.

    @key 10000221/p10/abs3 -/
def ersatzfreiheitsstrafeErlaubt (tat : Datum) : Option Bool :=
  if Datum.le fassung2014 tat then some false else none

/-! ## Sätze -/

/-- Fehlt die rechtzeitige Genehmigung und sperrt § 7 nicht, ist vorzuschreiben; ist gesperrt, nicht. -/
theorem vorschreibung_pflicht :
    vorschreibungPflicht ja nein ja = ja ∧ vorschreibungPflicht ja ja ja = nein ∧ vorschreibungPflicht nein nein ja = nein ∧
    vorschreibungPflicht ja nein nein = nein ∧ vorschreibungPflicht ja nein offen = offen := by decide

/-- Strafbar erst ab dem Tag nach dem 14. Geburtstag. -/
theorem strafbar_grenze :
    strafbar ⟨2013, 3, 10⟩ ⟨2027, 3, 10⟩ ja = nein ∧ strafbar ⟨2013, 3, 10⟩ ⟨2027, 3, 11⟩ ja = ja ∧
    strafbar ⟨2000, 1, 1⟩ ⟨2027, 3, 11⟩ nein = nein := by decide

theorem ersatzfreiheitsstrafe_grenze :
    ersatzfreiheitsstrafeErlaubt ⟨2013, 12, 31⟩ = none ∧ ersatzfreiheitsstrafeErlaubt ⟨2014, 1, 1⟩ = some false := by decide

theorem samenplantage_umwandlung : kulturumwandlung .forstsamenplantage = ja := by decide

/-- Bestehen wesentliche Nachteile und ist kein Ausgleich durch Auflagen möglich, sagt § 5 Abs 1 nichts: das Ergebnis ist offen,
    nicht nein (Schweigen des Textes ist kein Nein). -/
theorem genehmigung_ohne_ausgleich_offen :
    genehmigung ja nein = offen := by decide

/-- Der Streifen nach § 5 Abs 1 liegt im Bereich 3 m bis 30 m, und der Standard 5 m liegt darin. -/
theorem standard_im_bereich : zulaessigerStreifenM standardStreifenM = true := by decide

/-- Ist offen, ob eine Genehmigung rechtzeitig eingeholt wurde, und liegen die anderen Tatbestände nicht vor, ist die Übertretung offen. -/
theorem strafe_offen_bleibt : verwaltungsuebertretung offen nein nein = offen := by decide

/-- Bei Naturverjüngung sperrt die eingetretene Überschirmung unabhängig von Beginn und Tag. -/
theorem ueberschirmung_sperrt (beginn tag : Datum) : zulaessigNach7 .naturverjuengung beginn tag ja = nein := rfl

/-! ## Beispiele -/

theorem beispiel_dorfgebiet : kulturflaecheNach nein ja = ja := by decide
theorem genehmigung_christbaum : genehmigungspflicht ja ja ja 1000 .christbaumkultur nein = ja := by decide
theorem genehmigung_nur_anderer : genehmigungspflicht ja ja nein 1000 .christbaumkultur nein = nein := by decide
theorem streifen_30 : genehmigungspflicht ja ja ja 3000 .aufforstung nein = ja := by decide
theorem streifen_31 : genehmigungspflicht ja ja ja 3001 .aufforstung nein = nein := by decide
theorem kurzumtrieb_30 : kulturumwandlung (.kurzumtrieb 30) = ja := by decide
theorem kurzumtrieb_31 : kulturumwandlung (.kurzumtrieb 31) = offen := by decide
theorem wald_ausgenommen : genehmigungspflicht ja ja ja 1000 .aufforstung ja = nein := by decide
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

example : genehmigungOhneAuflage nein = ja := by decide
example : genehmigungMitAuflage ja ja = ja := by decide
example : genehmigungMitAuflage ja nein = nein := by decide
example : ausgenommenFlaeche ja nein = ja := by decide
example : ausgenommenFlaeche nein nein = nein := by decide
example : genehmigungspflichtAm ⟨2013, 12, 31⟩ ja ja ja 1000 .aufforstung nein = none := by decide
example : genehmigungspflichtAm ⟨2027, 1, 1⟩ ja ja ja 1000 .aufforstung nein = some ja := by decide

/-- Alle Arten des § 2 Abs 2; eine Windschutzanlage ist keine Baumreihe im Sinn des Gesetzes. -/
theorem umwandlung_arten :
    kulturumwandlung .aufforstung = ja ∧ kulturumwandlung .forstgarten = ja ∧ kulturumwandlung .christbaumkultur = ja ∧
    kulturumwandlung .fruchtplantage = ja ∧ kulturumwandlung .naturverjuengung = ja ∧
    kulturumwandlung (.baumreihe nein) = ja ∧ kulturumwandlung (.baumreihe ja) = nein := by
  decide

end AustrianLawLean.KrntKFSchG
