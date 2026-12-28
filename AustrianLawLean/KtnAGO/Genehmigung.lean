import AustrianLawLean.KtnGHG.Investition

/-!
# Kärntner Allgemeine Gemeindeordnung: Genehmigungsvorbehalte

Keine Rechtsauskunft. Siehe README.

Quelle: RIS, Kärntner Allgemeine Gemeindeordnung (K-AGO), Gesetzesnummer 10000276, § 104 (`LKT40017208`, seit 1. Jänner 2023),
Fassung vom 27. Dezember 2026, CC BY 4.0:

* **Abs 1:** Genehmigungspflichtig sind „die Aufnahme von Darlehen und der Abschluß von Leasingverträgen, ausgenommen für
  Angelegenheiten der laufenden Verwaltung“, „die Übernahme von Haftungen“, „die Veräußerung oder Belastung von unbeweglichem
  Gemeindevermögen, das ganz oder teilweise mit Landesmitteln erworben wurde, sofern die Eintragung des Erwerbsvorganges in das
  Grundbuch nicht mehr als 20 Jahre zurückliegt“, und die Gründung, Auflösung, wesentliche Änderung und der Beitritt bei
  Kapital- oder Personengesellschaften.
* **Abs 2 und 3:** ausgenommen Förderdarlehen von Bund, Land oder einem ihrer Fonds, die Kontokorrentrahmen nach § 37 K-GHG,
  Trennstückabschreibungen nach §§ 13 bis 22 LiegTeilG und Leitungsdienstbarkeiten für Fernmeldewesen oder Energieversorgung.
* **Abs 3a:** Haftungen nur, „wenn sie befristet sind und der Betrag, für den gehaftet wird, ziffernmäßig bestimmt ist“.
* **Abs 4:** Versagungsgründe Z 1 bis 5.
* **Abs 5:** Genehmigungspflichtige Rechtsgeschäfte werden „auch Dritten gegenüber erst mit der Genehmigung rechtswirksam“.
* **Abs 6 und 7:** investive Einzelvorhaben (Schwellen in `KtnGHG.Investition.genehmigungspflichtig`).

## Anwendungsbereich

Die K-AGO gilt nicht für Klagenfurt am Wörthersee und Villach (eigene Stadtrechte). `genehmigungNoetig`, `zuVersagen` und
`vorhabenZuVersagen` haben keinen Träger und setzen eine andere Gemeinde voraus.

## Geltungsbeginn

Ab dem 1. Jänner 2023; für frühere Tage `none`. Die ältere Fassung (bis 31. Dezember 2022, `LKT40013228`) unterschied sich in
Abs 1 lit d, Abs 1a, Abs 2 lit b und Abs 4 Z 1 und 4 und ist nicht modelliert.

## Lesarten

* **20 Jahre:** Bis zum Tag zwanzig Jahre nach der Eintragung ist sie noch nicht mehr als 20 Jahre zurückliegend; danach schon.
  Ein Fristende auf einem freien Tag wird nicht verschoben (kein Handlungsende).
* **Wirksamkeit vor der Genehmigung:** `nein` heißt schwebend unwirksam, auch gegenüber dem Vertragspartner; die zivilrechtlichen
  Folgen sind nicht modelliert.
* **Rechtsprechung:** Abgefragt am 28. Dezember 2026 in den Rechtssätzen (VwGH, VfGH, LVwG) unter `GdO Allg Krnt 1998 §104`,
  ohne Treffer.

## Befunde

* **Förderdarlehen und der Kontokorrentrahmen brauchen keine Genehmigung (`foerderdarlehen_frei`, `kontokorrent_frei`).** Die Überziehung ist aber
  durch § 37 Abs 2 K-GHG begrenzt (`KtnGHG.Kasse.kontokorrentZulaessig`).
* **Eine unbefristete Haftung ist zu versagen (`haftung_unbefristet_versagt`)**, gleich wie die übrigen Umstände sind.

## Nicht modelliert

§ 104 Abs 1a (Änderungen wesentlicher Vertragsbestandteile bei Darlehen und Leasing), Abs 3a Satz 1 erster Teil (die Haftung muss
als Ausfallsbürgschaft, Bürgschaft oder als Bürge und Zahler übernommen werden; das Modell setzt eine dieser Formen voraus),
Abs 3a Satz 2 zweiter Teil
(außerbudgetäre Einheiten), Abs 4a (Verordnung zu Haftungsobergrenzen), Abs 5 Satz 2 bis 4 (Urkunde, Grundbuch, Übergabe).
-/

-- Modultabelle: § 104 Abs 1 bis 5 K-AGO | `foerderdarlehen_frei`, `haftung_unbefristet_versagt`, `haftung_immer`

namespace AustrianLawLean.KtnAGO.Genehmigung

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.GemeindeOrdnung.Sitzungsfristen

/-- Die Rechtsgeschäfte des § 104 Abs 1. -/
inductive Geschaeft where
  /-- Darlehensaufnahme oder Leasing: `laufendeVerwaltung`, `foerderdarlehen` (Bund, Land, deren Fonds), `kontokorrent`
  (§ 37 K-GHG). -/
  | darlehen (laufendeVerwaltung foerderdarlehen kontokorrent : Bool)
  | haftung
  /-- Veräußerung oder Belastung von Liegenschaften: mit Landesmitteln erworben, Tag der Grundbuchseintragung des Erwerbs,
  `ausgenommen` (Trennstück nach LiegTeilG oder Leitungsdienstbarkeit nach Abs 3). -/
  | liegenschaft (mitLandesmitteln : Bool) (eintragung : Datum) (ausgenommen : Bool)
  /-- Gründung, Auflösung, wesentliche Vertragsänderung oder Beitritt bei einer Gesellschaft. -/
  | gesellschaft (gruendungAufloesungBeitritt aenderungWesentlich : Bool)

/-- § 104 Abs 1 bis 3: Bedarf das Geschäft am Tag `stichtag` der Genehmigung der Landesregierung? -/
def genehmigungNoetig (g : Geschaeft) (stichtag : Datum) : Option Bool :=
  seit ⟨2023, 1, 1⟩ stichtag (match g with
    | .darlehen l f k => !(l || f || k)
    | .haftung => true
    | .liegenschaft m e a => m && !a && Datum.le stichtag (e.plusJahre 20)
    | .gesellschaft gr ae => gr || ae)

/-- Ein Förderdarlehen braucht keine Genehmigung. -/
theorem foerderdarlehen_frei (l k : Bool) : genehmigungNoetig (.darlehen l true k) ⟨2027, 3, 1⟩ = some false := by
  cases l <;> cases k <;> decide +kernel

/-- Auch der Kontokorrentrahmen allein braucht keine Genehmigung (§ 104 Abs 2 lit b). -/
theorem kontokorrent_frei (l f : Bool) : genehmigungNoetig (.darlehen l f true) ⟨2027, 3, 1⟩ = some false := by
  cases l <;> cases f <;> decide +kernel

/-- Eine Haftung braucht immer die Genehmigung (seit 2023). -/
theorem haftung_immer (stichtag : Datum) (h : Datum.le ⟨2023, 1, 1⟩ stichtag = true) : genehmigungNoetig .haftung stichtag = some true := by
  simp [genehmigungNoetig, seit, h]

example : genehmigungNoetig (.darlehen false false false) ⟨2027, 3, 1⟩ = some true ∧
    genehmigungNoetig (.darlehen true false false) ⟨2027, 3, 1⟩ = some false ∧
    genehmigungNoetig (.darlehen false false true) ⟨2027, 3, 1⟩ = some false ∧
    genehmigungNoetig (.darlehen false false false) ⟨2022, 12, 31⟩ = none ∧
    genehmigungNoetig (.gesellschaft true false) ⟨2027, 3, 1⟩ = some true ∧
    genehmigungNoetig (.gesellschaft false true) ⟨2027, 3, 1⟩ = some true ∧
    genehmigungNoetig (.gesellschaft false false) ⟨2027, 3, 1⟩ = some false := by decide +kernel

example : genehmigungNoetig (.liegenschaft true ⟨2007, 3, 1⟩ false) ⟨2027, 3, 1⟩ = some true ∧
    genehmigungNoetig (.liegenschaft true ⟨2007, 3, 1⟩ false) ⟨2027, 3, 2⟩ = some false ∧
    genehmigungNoetig (.liegenschaft false ⟨2020, 3, 1⟩ false) ⟨2027, 3, 1⟩ = some false ∧
    genehmigungNoetig (.liegenschaft true ⟨2020, 3, 1⟩ true) ⟨2027, 3, 1⟩ = some false := by decide +kernel

/-- § 104 Abs 4 Z 3 lit a mit Abs 3a: Ist die Haftung befristet und der Betrag ziffernmäßig bestimmt? -/
def haftungsVoraussetzungen (befristet betragBestimmt : Bool) : Bool := befristet && betragBestimmt

/-- Die Umstände zu den Versagungsgründen des § 104 Abs 4. -/
structure Versagung where
  /-- Z 1: Gesetze oder unmittelbar anwendbares Unionsrecht verletzt. -/
  gesetzVerletzt : Wertung := .offen
  /-- Z 2: unverhältnismäßig hohe Belastung. -/
  belastungUnverhaeltnismaessig : Wertung := .offen
  /-- Z 2 zweiter Halbsatz: Aufgaben wegen dauernder Schmälerung des Vermögens nicht mehr gewährleistet. -/
  aufgabenNichtGewaehrleistet : Wertung := .offen
  /-- Z 3 lit b: dauernde Leistungsfähigkeit bei Haftungseintritt gefährdet. -/
  leistungsfaehigkeitGefaehrdet : Wertung := .offen
  /-- Z 3 lit c: Haftungsobergrenzen nach Abs 4a überschritten. -/
  obergrenzeUeberschritten : Wertung := .offen
  /-- Z 4: öffentlichen Interessen zuwider, für die die Landesmittel beigestellt wurden. -/
  gegenFoerderzweck : Wertung := .offen
  /-- Z 5: Wirtschaftlichkeit, Sparsamkeit oder Zweckmäßigkeit nicht gewahrt. -/
  grundsaetzeNichtGewahrt : Wertung := .offen

/-- § 104 Abs 4: Ist die Genehmigung zu versagen? Z 3 gilt nur für Haftungen, Z 4 nur für Liegenschaften, Z 5 nur für
Gesellschaften. Die Aufgabengefährdung nach Z 2 zweiter Halbsatz ist eine jedenfalls unverhältnismäßige Belastung. -/
def zuVersagen (g : Geschaeft) (befristet betragBestimmt : Bool) (v : Versagung) (stichtag : Datum) : Option Wertung :=
  seit ⟨2023, 1, 1⟩ stichtag
    ((v.gesetzVerletzt.oder (v.belastungUnverhaeltnismaessig.oder v.aufgabenNichtGewaehrleistet)).oder
      (match g with
       | .haftung => (Wertung.ofBool (!haftungsVoraussetzungen befristet betragBestimmt)).oder
          (v.leistungsfaehigkeitGefaehrdet.oder v.obergrenzeUeberschritten)
       | .liegenschaft .. => v.gegenFoerderzweck
       | .gesellschaft .. => v.grundsaetzeNichtGewahrt
       | .darlehen .. => .nein))

/-- Eine unbefristete Haftung ist zu versagen. -/
theorem haftung_unbefristet_versagt (b : Bool) (v : Versagung) (stichtag : Datum) (h : Datum.le ⟨2023, 1, 1⟩ stichtag = true) :
    zuVersagen .haftung false b v stichtag = some .ja := by
  simp only [zuVersagen, seit, h, ite_true, haftungsVoraussetzungen, Bool.false_and, Bool.not_false, Wertung.ofBool]
  cases v.gesetzVerletzt <;> cases v.belastungUnverhaeltnismaessig <;> cases v.aufgabenNichtGewaehrleistet <;>
    cases v.leistungsfaehigkeitGefaehrdet <;> cases v.obergrenzeUeberschritten <;> rfl

example : zuVersagen .haftung true true ⟨.nein, .nein, .nein, .nein, .nein, .nein, .nein⟩ ⟨2027, 3, 1⟩ = some .nein ∧
    zuVersagen .haftung true false ⟨.nein, .nein, .nein, .nein, .nein, .nein, .nein⟩ ⟨2027, 3, 1⟩ = some .ja ∧
    zuVersagen (.darlehen false false false) false false ⟨.nein, .nein, .nein, .nein, .nein, .nein, .nein⟩ ⟨2027, 3, 1⟩ = some .nein ∧
    zuVersagen (.darlehen false false false) true true ⟨.nein, .nein, .ja, .nein, .nein, .nein, .nein⟩ ⟨2027, 3, 1⟩ = some .ja ∧
    zuVersagen (.darlehen false false false) true true ⟨.ja, .nein, .nein, .nein, .nein, .nein, .nein⟩ ⟨2027, 3, 1⟩ = some .ja ∧
    zuVersagen (.gesellschaft true false) true true ⟨.nein, .nein, .nein, .nein, .nein, .nein, .ja⟩ ⟨2027, 3, 1⟩ = some .ja ∧
    zuVersagen (.darlehen false false false) true true ⟨.nein, .nein, .nein, .ja, .ja, .ja, .ja⟩ ⟨2027, 3, 1⟩ = some .nein ∧
    zuVersagen (.liegenschaft true ⟨2020, 1, 1⟩ false) true true ⟨.nein, .nein, .nein, .nein, .nein, .ja, .nein⟩ ⟨2027, 3, 1⟩ =
      some .ja := by decide +kernel

/-- § 104 Abs 5 Satz 1: Ist das Rechtsgeschäft Dritten gegenüber wirksam? Ein genehmigungspflichtiges erst mit der Genehmigung. -/
def wirksam (genehmigungspflichtig genehmigt : Bool) : Bool := !genehmigungspflichtig || genehmigt

/-- Ohne Genehmigung ist ein genehmigungspflichtiges Geschäft unwirksam (ausgewiesen: folgt aus der Definition). -/
theorem ohne_genehmigung_unwirksam_ktn_ago : wirksam true false = false ∧ wirksam true true = true ∧ wirksam false false = true := by
  decide

/-- § 104 Abs 7: Ist die Genehmigung eines investiven Einzelvorhabens zu versagen? Unverhältnismäßige Belastung oder schwerer
wirtschaftlicher Nachteil oder nicht gewährleistete Bedeckung. -/
def vorhabenZuVersagen (belastung nachteil bedeckungFehlt : Wertung) (stichtag : Datum) : Option Wertung :=
  seit ⟨2023, 1, 1⟩ stichtag (belastung.oder (nachteil.oder bedeckungFehlt))

example : vorhabenZuVersagen .nein .nein .nein ⟨2027, 3, 1⟩ = some .nein ∧
    vorhabenZuVersagen .nein .nein .ja ⟨2027, 3, 1⟩ = some .ja ∧
    vorhabenZuVersagen .nein .offen .nein ⟨2027, 3, 1⟩ = some .offen := by decide +kernel

end AustrianLawLean.KtnAGO.Genehmigung
