import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.GewO.Ausnahmen3

/-!
# Gewerbeordnung: Anbieten nach außen und Tätigkeiten außerhalb der Gewerbeordnung (§ 1 Abs 4 und § 2 GewO 1994)

Schon wer seine Leistung vielen anbietet, gilt als jemand, der das Gewerbe ausübt. Manche Tätigkeiten fallen gar nicht unter die Gewerbeordnung, etwa Landwirtschaft, Kunst, Privatunterricht,
freie Berufe oder eine Nebenbeschäftigung zu Hause. Ob eine Tätigkeit dazugehört, ist oft eine Wertung.

Fassung: RIS, geltende Fassung am 30. Dezember 2026, CC BY 4.0, Gewerbeordnung 1994 (Gesetzesnummer `10007517`): § 1 (`NOR40204188`) seit 13. Juli 2018, § 2 (`NOR40282671`) seit 29. Dezember 2026. Zum
1. Jänner 2027 sind beide unverändert. Vor dem jeweiligen Beginn gibt das Modul keine Antwort. Die Z 1, 2, 7 bis 12 und Abs 11 lauten wie in der Vorfassung `NOR40281307`;
geändert hat sich nur Z 14 (Betriebliche Vorsorgekassen).

Zitate:
* **§ 1 Abs 4 Satz 2 GewO:** „Das Anbieten einer den Gegenstand eines Gewerbes bildenden Tätigkeit an einen größeren Kreis von Personen oder bei Ausschreibungen wird der Ausübung des
  Gewerbes gleichgehalten.“
* **§ 1 Abs 4 Satz 3 GewO:** „Die Veröffentlichung über eine den Gegenstand eines Gewerbes bildenden Tätigkeit in Registern gilt nicht als Ausübung, wenn die Veröffentlichung auf Grund
  von gesetzlichen Verpflichtungen erfolgt.“
* **§ 2 Abs 1 Z 1 GewO:** „die Land- und Forstwirtschaft (Abs. 2 und 3);“
* **§ 2 Abs 1 Z 2 GewO:** „die Nebengewerbe der Land- und Forstwirtschaft (Abs. 4);“
* **§ 2 Abs 1 Z 5 GewO:** „den Buschenschank (Abs. 9);“
* **§ 2 Abs 1 Z 7 GewO:** „die literarische Tätigkeit, die Ausübung der schönen Künste (Abs. 11) sowie die Ausübung des Selbstverlages der Urheber;“
* **§ 2 Abs 1 Z 8 GewO:** „die gegen Stunden- oder Taglohn oder gegen Werksentgelt zu leistenden Verrichtungen einfachster Art;“
* **§ 2 Abs 1 Z 9 GewO:** „die nach ihrer Eigenart und ihrer Betriebsweise in die Gruppe der häuslichen Nebenbeschäftigungen fallenden und durch die gewöhnlichen Mitglieder des eigenen
  Hausstandes betriebenen Erwerbszweige;“
* **§ 2 Abs 1 Z 10 GewO** (Auszug): „die zur Berufsausübung zählenden und in deren Rahmen vorgenommenen Tätigkeiten der Rechtsanwälte, Notare, Verteidiger in Strafsachen, Ziviltechniker,
  Patentanwälte, Versicherungstechniker, Wirtschaftstreuhänder, Bilanzbuchhalter, Personalverrechner, Buchhalter und Börsesensale“ (weiter Prüfanstalten und anderes)
* **§ 2 Abs 1 Z 11 GewO** (Auszug): „die Ausübung der Heilkunde, der Psychotherapie und des psychologischen Berufes im Bereich des Gesundheitswesens“ (weiter Dentisten, Hebammen,
  Tierärzte, Apotheker, Pflege- und andere Gesundheitsberufe)
* **§ 2 Abs 1 Z 12 GewO** (Auszug): „die Ausübung der Erwerbszweige des Privatunterrichtes und der Erziehung“
* **§ 2 Abs 1 Z 17 GewO:** „den Betrieb von Theatern und Lichtspieltheatern und von Unternehmen öffentlicher Belustigungen und Schaustellungen aller Art, musikalische und
  literarische Darbietungen;“
* **§ 2 Abs 11 Satz 1 GewO:** „Unter Ausübung der schönen Künste im Sinne dieses Bundesgesetzes (Abs. 1 Z 7) ist die eigenschöpferische Tätigkeit in einem Kunstzweig zu verstehen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfrage (30. Dezember 2026): `ris.py judikatur --gericht Vwgh --suchworte "häusliche Nebenbeschäftigung Gewerbeordnung"` (23 Treffer, 10 Rechtssätze gelesen).
* **VwGH Ro 2021/05/0012** (`ECLI:AT:VWGH:2022:RO2021050012.J04`): Zur häuslichen Nebenbeschäftigung: »Eine Tätigkeit ist somit nicht als häusliche Nebenbeschäftigung anzusehen,
  wenn die geübte Betriebsweise für eine häusliche Nebenbeschäftigung nicht typisch ist.«
* **VwGH Ra 2023/05/0246** (`ECLI:AT:VWGH:2025:RA2023050246.L01`): Verglichen wird mit dem Haushalt: »Vergleichsmaßstab für die Unterordnung der Nebenbeschäftigung sind die anderen
  häuslichen Tätigkeiten, nicht aber eine weitere Erwerbstätigkeit.«

## Befunde

* **Schon das Anbieten zählt (`anbieten_zaehlt`).** Ein Inserat an viele genügt, auch wenn noch niemand bestellt hat.
* **Häusliche Nebenbeschäftigung braucht beides (`haeuslich_beides`):** Eigenart und Betriebsweise passen dazu, und die Mitglieder des eigenen Haushalts betreiben sie.

## Nicht modelliert

* Die übrigen Ziffern des § 2 Abs 1 (Z 3, 4, 6, 13, 21 und 23 bis 25) und die Einzelheiten der Land- und Forstwirtschaft (Abs 2 bis 10, etwa Zukaufgrenzen und Buschenschank); die
  Restaurierung (Abs 11 Satz 2): sie sind für die Leitfrage seltene Sonderfälle und stehen im Ergebnis als Wertung der Eingabe.
* @nicht-modelliert 10007517/p1/abs1: Gerechnet oder als Eingabe geführt in `Gewerbe` (Gewerbsmäßigkeit), hier nicht wiederholt.
* @nicht-modelliert 10007517/p1/abs2: Gerechnet oder als Eingabe geführt in `Gewerbe` (Gewerbsmäßigkeit), hier nicht wiederholt.
* @nicht-modelliert 10007517/p1/abs3: Gerechnet oder als Eingabe geführt in `Gewerbe` (Gewerbsmäßigkeit), hier nicht wiederholt.
* @nicht-modelliert 10007517/p1/abs4/satz1: Einmalige Handlung: Wertung im Einzelfall, im Baum eine Eingabe.
* @nicht-modelliert 10007517/p1/abs5: Gerechnet oder als Eingabe geführt in `Gewerbe` (Gewerbsmäßigkeit), hier nicht wiederholt.
* @nicht-modelliert 10007517/p1/abs6/satz1: Vereine; der Baum betrifft Einzelpersonen.
* @nicht-modelliert 10007517/p1/abs6/satz2: Vereine; der Baum betrifft Einzelpersonen.
* @nicht-modelliert 10007517/p2/abs1/z3: Besondere Ausnahme, nach der der Baum nicht fragt.
* @nicht-modelliert 10007517/p2/abs1/z4/satz1: Besondere Ausnahme, nach der der Baum nicht fragt.
* @nicht-modelliert 10007517/p2/abs1/z4/lita: Besondere Ausnahme, nach der der Baum nicht fragt.
* @nicht-modelliert 10007517/p2/abs1/z4/litb: Besondere Ausnahme, nach der der Baum nicht fragt.
* @nicht-modelliert 10007517/p2/abs1/z4/litc: Besondere Ausnahme, nach der der Baum nicht fragt.
* @nicht-modelliert 10007517/p2/abs1/z4/litd: Besondere Ausnahme, nach der der Baum nicht fragt.
* @nicht-modelliert 10007517/p2/abs1/z4/lite: Besondere Ausnahme, nach der der Baum nicht fragt.
* @nicht-modelliert 10007517/p2/abs1/z4/litf: Besondere Ausnahme, nach der der Baum nicht fragt.
* @nicht-modelliert 10007517/p2/abs1/z4/litg: Besondere Ausnahme, nach der der Baum nicht fragt.
* @nicht-modelliert 10007517/p2/abs1/z4/s1: Besondere Ausnahme, nach der der Baum nicht fragt.
* @nicht-modelliert 10007517/p2/abs1/z6: Besondere Ausnahme, nach der der Baum nicht fragt.
* @nicht-modelliert 10007517/p2/abs1/z13: Besondere Ausnahme, nach der der Baum nicht fragt.
* @nicht-modelliert 10007517/p2/abs1/z14/satz2: Besondere Ausnahme, nach der der Baum nicht fragt.
* @nicht-modelliert 10007517/p2/abs1/z21: Besondere Ausnahme, nach der der Baum nicht fragt.
* @nicht-modelliert 10007517/p2/abs1/z23: Besondere Ausnahme, nach der der Baum nicht fragt.
* @nicht-modelliert 10007517/p2/abs1/z24: Besondere Ausnahme, nach der der Baum nicht fragt.
* @nicht-modelliert 10007517/p2/abs1/z25/satz1: Besondere Ausnahme, nach der der Baum nicht fragt.
* @nicht-modelliert 10007517/p2/abs1/z25/satz2: Besondere Ausnahme, nach der der Baum nicht fragt.
* @nicht-modelliert 10007517/p2/abs2: Begriffsbestimmungen und Sonderregeln zu den Ausnahmen (etwa Landwirtschaft, Nebengewerbe, Haus); welche Tätigkeit darunterfällt, ist im Modell Eingabe.
* @nicht-modelliert 10007517/p2/abs3/satz1: Begriffsbestimmungen und Sonderregeln zu den Ausnahmen (etwa Landwirtschaft, Nebengewerbe, Haus); welche Tätigkeit darunterfällt, ist im Modell Eingabe.
* @nicht-modelliert 10007517/p2/abs3/z1: Begriffsbestimmungen und Sonderregeln zu den Ausnahmen (etwa Landwirtschaft, Nebengewerbe, Haus); welche Tätigkeit darunterfällt, ist im Modell Eingabe.
* @nicht-modelliert 10007517/p2/abs3/z2: Begriffsbestimmungen und Sonderregeln zu den Ausnahmen (etwa Landwirtschaft, Nebengewerbe, Haus); welche Tätigkeit darunterfällt, ist im Modell Eingabe.
* @nicht-modelliert 10007517/p2/abs3/z3: Begriffsbestimmungen und Sonderregeln zu den Ausnahmen (etwa Landwirtschaft, Nebengewerbe, Haus); welche Tätigkeit darunterfällt, ist im Modell Eingabe.
* @nicht-modelliert 10007517/p2/abs3/z4: Begriffsbestimmungen und Sonderregeln zu den Ausnahmen (etwa Landwirtschaft, Nebengewerbe, Haus); welche Tätigkeit darunterfällt, ist im Modell Eingabe.
* @nicht-modelliert 10007517/p2/abs3a/satz1: Begriffsbestimmungen und Sonderregeln zu den Ausnahmen (etwa Landwirtschaft, Nebengewerbe, Haus); welche Tätigkeit darunterfällt, ist im Modell Eingabe.
* @nicht-modelliert 10007517/p2/abs3a/satz2: Begriffsbestimmungen und Sonderregeln zu den Ausnahmen (etwa Landwirtschaft, Nebengewerbe, Haus); welche Tätigkeit darunterfällt, ist im Modell Eingabe.
* @nicht-modelliert 10007517/p2/abs4/satz1: Begriffsbestimmungen und Sonderregeln zu den Ausnahmen (etwa Landwirtschaft, Nebengewerbe, Haus); welche Tätigkeit darunterfällt, ist im Modell Eingabe.
* @nicht-modelliert 10007517/p2/abs4/z1: Begriffsbestimmungen und Sonderregeln zu den Ausnahmen (etwa Landwirtschaft, Nebengewerbe, Haus); welche Tätigkeit darunterfällt, ist im Modell Eingabe.
* @nicht-modelliert 10007517/p2/abs4/z2: Begriffsbestimmungen und Sonderregeln zu den Ausnahmen (etwa Landwirtschaft, Nebengewerbe, Haus); welche Tätigkeit darunterfällt, ist im Modell Eingabe.
* @nicht-modelliert 10007517/p2/abs4/z3: Begriffsbestimmungen und Sonderregeln zu den Ausnahmen (etwa Landwirtschaft, Nebengewerbe, Haus); welche Tätigkeit darunterfällt, ist im Modell Eingabe.
* @nicht-modelliert 10007517/p2/abs4/z4/satz1: Begriffsbestimmungen und Sonderregeln zu den Ausnahmen (etwa Landwirtschaft, Nebengewerbe, Haus); welche Tätigkeit darunterfällt, ist im Modell Eingabe.
* @nicht-modelliert 10007517/p2/abs4/z4/lita: Begriffsbestimmungen und Sonderregeln zu den Ausnahmen (etwa Landwirtschaft, Nebengewerbe, Haus); welche Tätigkeit darunterfällt, ist im Modell Eingabe.
* @nicht-modelliert 10007517/p2/abs4/z4/litb: Begriffsbestimmungen und Sonderregeln zu den Ausnahmen (etwa Landwirtschaft, Nebengewerbe, Haus); welche Tätigkeit darunterfällt, ist im Modell Eingabe.
* @nicht-modelliert 10007517/p2/abs4/z4/litc: Begriffsbestimmungen und Sonderregeln zu den Ausnahmen (etwa Landwirtschaft, Nebengewerbe, Haus); welche Tätigkeit darunterfällt, ist im Modell Eingabe.
* @nicht-modelliert 10007517/p2/abs4/z5: Begriffsbestimmungen und Sonderregeln zu den Ausnahmen (etwa Landwirtschaft, Nebengewerbe, Haus); welche Tätigkeit darunterfällt, ist im Modell Eingabe.
* @nicht-modelliert 10007517/p2/abs4/z6: Begriffsbestimmungen und Sonderregeln zu den Ausnahmen (etwa Landwirtschaft, Nebengewerbe, Haus); welche Tätigkeit darunterfällt, ist im Modell Eingabe.
* @nicht-modelliert 10007517/p2/abs4/z7: Begriffsbestimmungen und Sonderregeln zu den Ausnahmen (etwa Landwirtschaft, Nebengewerbe, Haus); welche Tätigkeit darunterfällt, ist im Modell Eingabe.
* @nicht-modelliert 10007517/p2/abs4/z8: Begriffsbestimmungen und Sonderregeln zu den Ausnahmen (etwa Landwirtschaft, Nebengewerbe, Haus); welche Tätigkeit darunterfällt, ist im Modell Eingabe.
* @nicht-modelliert 10007517/p2/abs4/z9/satz1: Begriffsbestimmungen und Sonderregeln zu den Ausnahmen (etwa Landwirtschaft, Nebengewerbe, Haus); welche Tätigkeit darunterfällt, ist im Modell Eingabe.
* @nicht-modelliert 10007517/p2/abs4/z9/satz2: Begriffsbestimmungen und Sonderregeln zu den Ausnahmen (etwa Landwirtschaft, Nebengewerbe, Haus); welche Tätigkeit darunterfällt, ist im Modell Eingabe.
* @nicht-modelliert 10007517/p2/abs4/z10: Begriffsbestimmungen und Sonderregeln zu den Ausnahmen (etwa Landwirtschaft, Nebengewerbe, Haus); welche Tätigkeit darunterfällt, ist im Modell Eingabe.
* @nicht-modelliert 10007517/p2/abs5/satz1: Begriffsbestimmungen und Sonderregeln zu den Ausnahmen (etwa Landwirtschaft, Nebengewerbe, Haus); welche Tätigkeit darunterfällt, ist im Modell Eingabe.
* @nicht-modelliert 10007517/p2/abs5/satz2: Begriffsbestimmungen und Sonderregeln zu den Ausnahmen (etwa Landwirtschaft, Nebengewerbe, Haus); welche Tätigkeit darunterfällt, ist im Modell Eingabe.
* @nicht-modelliert 10007517/p2/abs7: Begriffsbestimmungen und Sonderregeln zu den Ausnahmen (etwa Landwirtschaft, Nebengewerbe, Haus); welche Tätigkeit darunterfällt, ist im Modell Eingabe.
* @nicht-modelliert 10007517/p2/abs8: Begriffsbestimmungen und Sonderregeln zu den Ausnahmen (etwa Landwirtschaft, Nebengewerbe, Haus); welche Tätigkeit darunterfällt, ist im Modell Eingabe.
* @nicht-modelliert 10007517/p2/abs9/satz1: Begriffsbestimmungen und Sonderregeln zu den Ausnahmen (etwa Landwirtschaft, Nebengewerbe, Haus); welche Tätigkeit darunterfällt, ist im Modell Eingabe.
* @nicht-modelliert 10007517/p2/abs9/satz2: Begriffsbestimmungen und Sonderregeln zu den Ausnahmen (etwa Landwirtschaft, Nebengewerbe, Haus); welche Tätigkeit darunterfällt, ist im Modell Eingabe.
* @nicht-modelliert 10007517/p2/abs9/satz3: Begriffsbestimmungen und Sonderregeln zu den Ausnahmen (etwa Landwirtschaft, Nebengewerbe, Haus); welche Tätigkeit darunterfällt, ist im Modell Eingabe.
* @nicht-modelliert 10007517/p2/abs10: Begriffsbestimmungen und Sonderregeln zu den Ausnahmen (etwa Landwirtschaft, Nebengewerbe, Haus); welche Tätigkeit darunterfällt, ist im Modell Eingabe.
* @nicht-modelliert 10007517/p2/abs12: Begriffsbestimmungen und Sonderregeln zu den Ausnahmen (etwa Landwirtschaft, Nebengewerbe, Haus); welche Tätigkeit darunterfällt, ist im Modell Eingabe.
* @nicht-modelliert 10007517/p2/abs13/satz1: Begriffsbestimmungen und Sonderregeln zu den Ausnahmen (etwa Landwirtschaft, Nebengewerbe, Haus); welche Tätigkeit darunterfällt, ist im Modell Eingabe.
* @nicht-modelliert 10007517/p2/abs13/satz2: Begriffsbestimmungen und Sonderregeln zu den Ausnahmen (etwa Landwirtschaft, Nebengewerbe, Haus); welche Tätigkeit darunterfällt, ist im Modell Eingabe.
* @nicht-modelliert 10007517/p2/abs13/satz3: Begriffsbestimmungen und Sonderregeln zu den Ausnahmen (etwa Landwirtschaft, Nebengewerbe, Haus); welche Tätigkeit darunterfällt, ist im Modell Eingabe.
* @nicht-modelliert 10007517/p2/abs14: Begriffsbestimmungen und Sonderregeln zu den Ausnahmen (etwa Landwirtschaft, Nebengewerbe, Haus); welche Tätigkeit darunterfällt, ist im Modell Eingabe.
* @nicht-modelliert 10007517/p2/abs15: Begriffsbestimmungen und Sonderregeln zu den Ausnahmen (etwa Landwirtschaft, Nebengewerbe, Haus); welche Tätigkeit darunterfällt, ist im Modell Eingabe.
* @nicht-modelliert 10007517/p2/abs16/satz1: Begriffsbestimmungen und Sonderregeln zu den Ausnahmen (etwa Landwirtschaft, Nebengewerbe, Haus); welche Tätigkeit darunterfällt, ist im Modell Eingabe.
* @nicht-modelliert 10007517/p2/abs16/satz2: Begriffsbestimmungen und Sonderregeln zu den Ausnahmen (etwa Landwirtschaft, Nebengewerbe, Haus); welche Tätigkeit darunterfällt, ist im Modell Eingabe.
* @nicht-modelliert 10007517/p1/abs4/satz3: Ausnahme für Registereinträge aufgrund gesetzlicher Pflicht; für die Leitfrage ohne Bedeutung, das Anbieten ist eine Eingabe.
* @nicht-modelliert 10007517/p2/abs11/satz2: Restaurierung von Kunstwerken; Wertung im Einzelfall, die nur die Kunst-Frage betrifft.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 1 Abs 4, 2 GewO, VwGH Ro 2021/05/0012 | `anbieten_zaehlt`, `haeuslich_beides`, `ausnahme2_grenzen`

set_option autoImplicit false

namespace AustrianLawLean.GewO.Geltungsbereich2

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.GewO.Ausnahmen3 (seit)

/-- Beginn der gelesenen Fassung des § 1. -/
def fassung1 : Datum := ⟨2018, 7, 13⟩
/-- Beginn der gelesenen Fassung des § 2. -/
def fassung2 : Datum := ⟨2026, 12, 29⟩

/-- **§ 1 Abs 4 Satz 2:** Wird die Leistung eines Gewerbes einem größeren Kreis von Personen oder bei Ausschreibungen angeboten, ist das der Ausübung gleichgehalten. `ja` heißt: zählt als Ausübung;
    `nein` heißt nur, dass dieser Satz nicht greift.
    * @key 10007517/p1/abs4/satz2 -/
def anbietenGleich (tag : Datum) (groessererKreisOderAusschreibung : Wertung) : Option Wertung :=
  seit fassung1 tag groessererKreisOderAusschreibung

/-- Ein Fall des § 2 Abs 1 mit den Merkmalen, die er verlangt. -/
inductive Fall2 where
  /-- Z 1: Land- und Forstwirtschaft (Abs 2 und 3). -/
  | landForst (gehoertDazu : Wertung)
  /-- Z 2: Nebengewerbe der Land- und Forstwirtschaft (Abs 4). -/
  | nebengewerbe (gehoertDazu : Wertung)
  /-- Z 5: Buschenschank (Abs 9). -/
  | buschenschank (imSinnDesAbs9 : Wertung)
  /-- Z 7 mit Abs 11: eigenschöpferische Kunst, Literatur, Selbstverlag. -/
  | kunst (eigenschoepferisch : Wertung)
  /-- Z 8: Verrichtungen einfachster Art gegen Stunden- oder Taglohn oder Werksentgelt. -/
  | einfachsteArbeit (einfachsterArt : Wertung)
  /-- Z 9: häusliche Nebenbeschäftigung durch die Mitglieder des Haushalts. -/
  | haeuslich (artUndBetriebsweise durchHaushaltsmitglieder : Wertung)
  /-- Z 10 und 11: freie und Gesundheitsberufe im Rahmen der Berufsausübung. -/
  | freierBeruf (imRahmenDerBerufsausuebung : Wertung)
  /-- Z 12: Privatunterricht und Erziehung. -/
  | unterricht (unterrichtOderErziehung : Wertung)
  /-- Z 14 bis 20 und 22: Bank-, Versicherungs-, Verkehrsunternehmen, Theater, Kino, Schaustellungen, musikalische und literarische Darbietungen, periodische Druckwerke, Berg- und Schiführer,
      Elektrizitätsunternehmen, Wetten; dafür gelten eigene Gesetze. -/
  | eigenesRecht (faellt : Wertung)
  deriving DecidableEq, Repr

/-- Ob der Fall von der Gewerbeordnung ausgenommen ist. `nein` heißt nur: diese Ziffer greift nicht.
    * @key 10007517/p2/abs1/satz1
    * @key 10007517/p2/abs1/z1
    * @key 10007517/p2/abs1/z2
    * @key 10007517/p2/abs1/z5
    * @key 10007517/p2/abs1/z7
    * @key 10007517/p2/abs1/z8
    * @key 10007517/p2/abs1/z9
    * @key 10007517/p2/abs1/z10
    * @key 10007517/p2/abs1/z11
    * @key 10007517/p2/abs1/z12
    * @key 10007517/p2/abs1/z14/satz1
    * @key 10007517/p2/abs1/z15
    * @key 10007517/p2/abs1/z16
    * @key 10007517/p2/abs1/z17
    * @key 10007517/p2/abs1/z18
    * @key 10007517/p2/abs1/z19
    * @key 10007517/p2/abs1/z20
    * @key 10007517/p2/abs1/z22
    * @key 10007517/p2/abs11/satz1 -/
def ausnahme2 (tag : Datum) : Fall2 → Option Wertung
  | .landForst w | .nebengewerbe w | .buschenschank w | .kunst w | .einfachsteArbeit w | .freierBeruf w | .unterricht w | .eigenesRecht w => seit fassung2 tag w
  | .haeuslich art haushalt => seit fassung2 tag (Wertung.und art haushalt)

/-! ## Sätze -/

/-- **Satz:** Wer die Leistung vielen anbietet, übt aus. Vor dem Beginn der Fassung gibt es keine Antwort. -/
theorem anbieten_zaehlt :
    anbietenGleich ⟨2026, 12, 30⟩ .ja = some .ja ∧ anbietenGleich ⟨2026, 12, 30⟩ .nein = some .nein ∧ anbietenGleich ⟨2026, 12, 30⟩ .offen = some .offen ∧
    anbietenGleich ⟨2018, 7, 13⟩ .ja = some .ja ∧ anbietenGleich ⟨2018, 7, 12⟩ .ja = none := by decide +kernel

/-- **Satz:** Häusliche Nebenbeschäftigung ist nur ausgenommen, wenn Art und Betriebsweise passen und der Haushalt sie betreibt. -/
theorem haeuslich_beides :
    ausnahme2 ⟨2026, 12, 30⟩ (.haeuslich .ja .ja) = some .ja ∧ ausnahme2 ⟨2026, 12, 30⟩ (.haeuslich .ja .nein) = some .nein ∧
    ausnahme2 ⟨2026, 12, 30⟩ (.haeuslich .nein .ja) = some .nein ∧ ausnahme2 ⟨2026, 12, 30⟩ (.haeuslich .ja .offen) = some .offen := by decide +kernel

/-- **Satz:** Jede der anderen Ziffern folgt ihrem Merkmal; der erste Tag der Fassung zählt, der Tag davor nicht. -/
theorem ausnahme2_grenzen :
    ausnahme2 ⟨2026, 12, 29⟩ (.landForst .ja) = some .ja ∧ ausnahme2 ⟨2026, 12, 28⟩ (.landForst .ja) = none ∧
    ausnahme2 ⟨2026, 12, 30⟩ (.nebengewerbe .nein) = some .nein ∧ ausnahme2 ⟨2026, 12, 30⟩ (.buschenschank .ja) = some .ja ∧
    ausnahme2 ⟨2026, 12, 30⟩ (.kunst .ja) = some .ja ∧
    ausnahme2 ⟨2026, 12, 30⟩ (.einfachsteArbeit .offen) = some .offen ∧ ausnahme2 ⟨2026, 12, 30⟩ (.freierBeruf .ja) = some .ja ∧
    ausnahme2 ⟨2026, 12, 30⟩ (.unterricht .nein) = some .nein ∧ ausnahme2 ⟨2026, 12, 30⟩ (.haeuslich .nein .nein) = some .nein ∧
    ausnahme2 ⟨2026, 12, 28⟩ (.haeuslich .ja .ja) = none ∧
    ausnahme2 ⟨2026, 12, 30⟩ (.eigenesRecht .ja) = some .ja ∧ ausnahme2 ⟨2026, 12, 30⟩ (.eigenesRecht .offen) = some .offen ∧
    ausnahme2 ⟨2026, 12, 28⟩ (.eigenesRecht .ja) = none := by decide +kernel

end AustrianLawLean.GewO.Geltungsbereich2
