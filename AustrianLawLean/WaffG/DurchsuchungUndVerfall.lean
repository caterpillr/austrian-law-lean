import AustrianLawLean.SPG.Durchsuchung
import AustrianLawLean.Grundlagen.WertungSchnittstelle

/-!
# Suche nach Waffen durch die Polizei und Verfall (§§ 52, 53 WaffG)

Fassung: RIS, Waffengesetz 1996 (Gesetzesnummer `10006016`), geltende Fassung am 27. Dezember 2026. § 52 (`NOR40119258`) in Kraft ab 1. Oktober 2012. § 53 (`NOR40271950`) in Kraft ab 28. April 2026.

* **Durchsuchen** darf die Polizei Menschen, ihre Taschen und Fahrzeuge, wenn bestimmte Tatsachen den Verdacht begründen, dass jemand gegen ein Waffenverbot oder eine andere Regel über Waffen verstößt. Eine Kontrolle ohne Anlass erlaubt das Waffengesetz nicht.
* **Wohnungen** nennt § 53 nicht. Dort gelten andere Gesetze.
* **Verfall:** Waffen aus einer Verwaltungsübertretung gehen in drei Fällen an den Bund: Sie gehören dem Täter, und das ist zur Abwehr von Gefahren geboten; der Mensch, der sie bekäme, darf sie nicht haben; oder die Herkunft ist nicht feststellbar.

## Rechtsprechung

Gesucht in der Judikatur des OGH, des VwGH, des VfGH und der Landesverwaltungsgerichte nach §§ 52 und 53 WaffG.

* **LVwG Tirol LVwG-2022/12/2611-4** (`ECLI:AT:LVWGTI:2023:LVwG.2022.12.2611.4`), zur Fassung vor dem 28. April 2026: Nach einem Auffahrunfall durchsuchte die Polizei ein Auto. Am Unfallort gab es kein »Ereignis von sicherheitspolizeilichem Belang«, die Durchsuchung war rechtswidrig. Die Polizei darf auch nicht »nachträglich die Rechtsgrundlage« austauschen. Seither kommt es nicht mehr auf den Ort an.
* **LVwG Niederösterreich LVwG-AV-98/001-2022** (`ECLI:AT:LVWGNI:2022:LVwG.AV.98.001.2022`): Waffen verfallen nur, wenn sie Gegenstand einer Verwaltungsübertretung nach § 51 sind, und der Betroffene muss »in irgendeiner Art am strafbaren Verhalten beteiligt« gewesen sein.
* **OGH 14 Os 40/97** (Dokumentnummer `JJR_19970422_OGH0002_0140OS00040_9700000_001`): Kommt die Tat vor Gericht, zieht das Gericht die Waffe nach § 26 StGB ein, auch bei »unbefugten bloßen Besitz«.

## Befunde

* **Ein Verdacht genügt, ein Gefühl nicht** (`waffg_durchsuchung_verdacht`): Er muss sich auf einen konkreten Hinweis oder bestimmte Tatsachen stützen.
* **Auch das Auto, nicht die Wohnung** (`waffg_durchsuchung_wo`).
* **Unter der Kleidung** (`waffg_durchsuchung_koerper`) sucht nur ein Polizist desselben Geschlechts oder ein Arzt, im Körper nur ein Arzt.
* **Geborgte Waffe** (`waffg_verfall`): Gehört sie einem Unbeteiligten, der sie haben darf, verfällt sie nicht.

## Auslegung

* **100 Meter um Schulen und Kindergärten:** § 53 nennt diesen Umkreis mit „insbesondere“. Er ist ein Beispiel, keine Voraussetzung, und ersetzt den Verdacht nicht.
* **Früheres Waffenverbot oder Eintrag in einer Datenbank:** Ob das allein für einen Verdacht genügt, hängt vom Fall ab. Die Regierungsvorlage 1996 (ErläutRV 457 BlgNR XX. GP) lässt ‚keine jederzeitige anlaßlose Kontrolle zu‘.
* **Kein Ort mehr nötig:** Nach dem Ausschussbericht 2025 (AB 204 BlgNR XXVIII. GP) stellt die Ermächtigung ‚nicht mehr auf den Ortsbezug‘ ab, und der Verdacht muss nicht mehr dringend sein.
* **Unbeteiligter Eigentümer ohne Papier:** Nach der Regierungsvorlage 1996 verfällt die Waffe auch ihm, wenn er sie nicht besitzen darf. Das Landesverwaltungsgericht Niederösterreich verlangt dagegen allgemein eine Beteiligung. Das Modell folgt dem Gesetzestext; dieser verlangt sie nur in Z 1.
* **Gleiches Geschlecht:** § 121 Abs 3 StPO verlangt das für die Besichtigung des unbekleideten Körpers. Ob es auch beim Abtasten der Kleidung gelten soll, sagt er nicht; das Modell verlangt es dort nicht.

## Zeitlicher Bereich

* § 53 gilt in dieser Fassung seit 28. April 2026. Davor brauchte es einen bestimmten Ort und einen dringenden Verdacht. § 52 gilt seit 1. Oktober 2012.

## Nicht modelliert

* Durchsuchungen nach dem Sicherheitspolizeigesetz und der Strafprozessordnung; siehe `SPG.Durchsuchung` und `StPO.Durchsuchung`.
* Die Beschwerde gegen eine Durchsuchung (Maßnahmenbeschwerde beim Landesverwaltungsgericht).
* Der Verfall wegen eines Waffenverbots (§ 12 Abs 3); siehe `WaffG.Waffenverbot`.

@nicht-modelliert p52/abs2: Folge des Verfalls, im Kopf genannt

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 52, 53 WaffG, LVwG Tirol LVwG-2022/12/2611-4, LVwG Niederösterreich LVwG-AV-98/001-2022, OGH 14 Os 40/97 | `waffg_durchsuchung_verdacht`, `waffg_durchsuchung_wo`, `waffg_durchsuchung_koerper`, `waffg_verfall`

namespace AustrianLawLean.WaffG.DurchsuchungUndVerfall

open Grundlagen.Wertung (Wertung)
open Grundlagen.Wertung.Wertung
open Grundlagen.WertungSchnittstelle
open SPG.Durchsuchung (Umfang)

/-! ### Durchsuchen (§ 53) -/

/-- Was die Polizei durchsuchen will. -/
inductive Ziel where
  | mensch (umfang : Umfang)
  /-- Tasche, Koffer oder Rucksack, den jemand bei sich hat. -/
  | mitgefuehrteTasche
  | fahrzeug
  | wohnung
  deriving DecidableEq, Repr

/-- § 53 Satz 1: Gibt es den nötigen Verdacht? `anhaltspunkt`: Es gibt einen konkreten Hinweis oder andere bestimmte Tatsachen. `verstoss`: Sie sprechen dafür, dass jemand Waffen, Munition oder Kriegsmaterial verbotenerweise besitzt, führt, einführt oder ausführt.
    * @key p53/t1/satz1 -/
def verdacht (anhaltspunkt verstoss : Wertung) : Wertung := und anhaltspunkt verstoss

/-- Wer durchsucht. -/
inductive Durchsucher where
  | arzt
  | polizistGleichenGeschlechts
  | andererPolizist
  deriving DecidableEq, Repr

/-- § 53 mit § 40 Abs 4 SPG und § 121 Abs 3 StPO: Darf die Polizei nach dem Waffengesetz durchsuchen? `versteckt`: Es ist anzunehmen, dass jemand die Waffe im Körper versteckt. `schonend`: Aufsehen, Belästigung und Störung bleiben so gering wie möglich.
    * @key p53/t1/satz2 -/
def Ziel.durchsuchen (z : Ziel) (verdacht versteckt schonend : Wertung) (wer : Durchsucher) : Wertung := und schonend (match z with
  | .mensch umfang => und (ofBool (umfang == .kleidung || wer != .andererPolizist)) (umfang.erlaubt verdacht versteckt (wer == .arzt))
  | .mitgefuehrteTasche | .fahrzeug => verdacht
  | .wohnung => nein)

/-! ### Verfall (§ 52) -/

/-- Waffen, Munition oder Knallpatronen, um die es geht. -/
structure Gegenstand where
  /-- Mit ihnen wurde eine Verwaltungsübertretung nach § 51 begangen. Bei einer gerichtlichen Straftat gilt § 26 StGB. -/
  uebertretung : Bool
  /-- Sie gehören dem Täter oder einem Mitschuldigen. -/
  gehoertTaeter : Bool
  /-- Der Verfall erscheint geboten, um Gefahren durch Missbrauch, Leichtsinn oder unsichere Verwahrung abzuwehren. -/
  geboten : Wertung
  /-- Wer sie zurückbekäme, darf sie besitzen. -/
  empfaengerBerechtigt : Bool
  herkunftFeststellbar : Bool
  deriving DecidableEq, Repr

/-- § 52 Abs 1: Erklärt die Behörde sie für verfallen?
    * @key p52/abs1/satz1
    * @key p52/abs1/z1
    * @key p52/abs1/z2
    * @key p52/abs1/z3 -/
def Gegenstand.verfaellt (g : Gegenstand) : Wertung := und (ofBool g.uebertretung) (oder (und (ofBool g.gehoertTaeter) g.geboten) (ofBool (!g.empfaengerBerechtigt || !g.herkunftFeststellbar)))

/-! ### Sätze -/

/-- Befund: Es braucht einen Hinweis oder bestimmte Tatsachen, die für einen Verstoß sprechen. Fehlt eines, ist die Durchsuchung nach dem Waffengesetz nicht erlaubt. -/
theorem waffg_durchsuchung_verdacht :
    verdacht ja ja = ja ∧ verdacht nein ja = nein ∧ verdacht ja nein = nein ∧ verdacht offen ja = offen := by
  decide

/-- Befund: Mit Verdacht darf die Polizei Kleidung, Tasche und Auto durchsuchen, nicht aber die Wohnung. Ohne Verdacht darf sie nach dem Waffengesetz nichts davon. -/
theorem waffg_durchsuchung_wo :
    (Ziel.mensch .kleidung).durchsuchen ja nein ja .andererPolizist = ja ∧ Ziel.mitgefuehrteTasche.durchsuchen ja nein ja .andererPolizist = ja ∧ Ziel.fahrzeug.durchsuchen ja nein ja .andererPolizist = ja ∧ Ziel.wohnung.durchsuchen ja nein ja .andererPolizist = nein ∧
    (Ziel.mensch .kleidung).durchsuchen nein nein ja .andererPolizist = nein ∧ Ziel.mitgefuehrteTasche.durchsuchen nein nein ja .andererPolizist = nein ∧ Ziel.fahrzeug.durchsuchen nein nein ja .andererPolizist = nein ∧ Ziel.fahrzeug.durchsuchen offen nein ja .andererPolizist = offen ∧
    Ziel.fahrzeug.durchsuchen ja nein nein .andererPolizist = nein := by
  decide

/-- Befund: Unter der Kleidung darf nur ein Polizist desselben Geschlechts oder ein Arzt nachsehen. Im Körper sucht nur ein Arzt, und nur wenn anzunehmen ist, dass dort eine Waffe versteckt ist. -/
theorem waffg_durchsuchung_koerper :
    (Ziel.mensch .koerperAussen).durchsuchen ja nein ja .polizistGleichenGeschlechts = ja ∧ (Ziel.mensch .koerperAussen).durchsuchen ja nein ja .arzt = ja ∧ (Ziel.mensch .koerperAussen).durchsuchen ja nein ja .andererPolizist = nein ∧
    (Ziel.mensch .koerperInnen).durchsuchen ja ja ja .arzt = ja ∧ (Ziel.mensch .koerperInnen).durchsuchen ja ja ja .polizistGleichenGeschlechts = nein ∧ (Ziel.mensch .koerperInnen).durchsuchen ja nein ja .arzt = nein := by
  decide

/-- Ein Mann hat sein eigenes Gewehr unversperrt liegen lassen; der Verfall ist geboten. -/
def unversperrtesGewehr : Gegenstand := { uebertretung := true, gehoertTaeter := true, geboten := ja, empfaengerBerechtigt := true, herkunftFeststellbar := true }

/-- Befund: Die Waffe des Täters verfällt, wenn das zur Abwehr von Gefahren geboten ist. Die eines Unbeteiligten verfällt nur, wenn er sie nicht haben darf oder die Herkunft ungeklärt ist. -/
theorem waffg_verfall :
    unversperrtesGewehr.verfaellt = ja ∧ { unversperrtesGewehr with geboten := nein }.verfaellt = nein ∧ { unversperrtesGewehr with geboten := offen }.verfaellt = offen ∧ { unversperrtesGewehr with uebertretung := false }.verfaellt = nein ∧
    { unversperrtesGewehr with gehoertTaeter := false }.verfaellt = nein ∧ { unversperrtesGewehr with gehoertTaeter := false, empfaengerBerechtigt := false }.verfaellt = ja ∧ { unversperrtesGewehr with gehoertTaeter := false, herkunftFeststellbar := false }.verfaellt = ja := by
  decide

end AustrianLawLean.WaffG.DurchsuchungUndVerfall
