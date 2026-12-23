import AustrianLawLean.ABGB.Kauf
import AustrianLawLean.ABGB.Pfandrecht
import AustrianLawLean.GBG.Eintragung
import AustrianLawLean.GBG.Rangordnung
import AustrianLawLean.GGG.Eintragungsgebuehr
import AustrianLawLean.GrEStG.Steuer
import AustrianLawLean.MaklerG.Provision

/-!
# Fall 3.1: Die erste Wohnung

## Sachverhalt

Lena (frei erfunden) kauft im Dezember 2026 ihre erste Eigentumswohnung in Wien um 300 000 Euro. Der
Grundstückswert nach § 6 Abs 4 GrEStG beträgt 250 000 Euro, der Einheitswert 20 000 Euro. 60 000 Euro
bringt sie selbst auf, 240 000 Euro finanziert die Bank mit einem Kredit; sie lässt dafür eine
Hypothek an der Wohnung einverleiben, und zwar über 300 000 Euro (240 000 Euro Kredit plus 60 000 Euro
Nebengebührensicherstellung laut Pfandbestellungsurkunde). Ein Makler hat die Wohnung vermittelt; Lena
hat ihm nach dem Maklervertrag 3 Prozent des Kaufpreises plus 20 Prozent Umsatzsteuer versprochen, also
3,6 Prozent. Der Kaufvertrag ist eine Privaturkunde mit notariell beglaubigten Unterschriften (mit
Geburtsdatum im Beglaubigungsvermerk) und enthält die Aufsandungserklärung der Verkäuferin.

Der Verkäufer hat vor dem Verkauf die Anmerkung der Rangordnung für die beabsichtigte Veräußerung
verlangt (Ansuchen am Tag 10, Ende der Frist am Tag 375, Tage seit dem Jahresbeginn 2026). Das
Eintragungsgesuch für Lena langt am Tag 60 ein. Ein Gläubiger des Verkäufers erreicht mit Eingabe am Tag
30 die Eintragung eines Pfandrechts; die Bank ersucht am Tag 60 um die Einverleibung der Hypothek.

Was kostet sie der Kauf zusätzlich zum Kaufpreis (ohne Notar- und Anwaltshonorare)? Wann gehört ihr
die Wohnung? Wie steht sie im Rang zum Gläubiger der Verkäuferin? Und was wäre, wenn sie die Wohnung zum
selben Preis von ihrem Vater bekäme?

## Was der Fall zeigt

Sechs Module wirken zusammen: ABGB Kauf und Pfandrecht, GBG Eintragung und Rangordnung, GGG
Eintragungsgebühr, GrEStG, MaklerG.

* **Nebenkosten (`lena_nebenkosten`):** Grunderwerbsteuer 3,5 Prozent des Kaufpreises (der Kaufpreis
  übersteigt den Grundstückswert): 10 500 Euro. Eintragungsgebühr für das Eigentum 1,1 Prozent:
  3 300 Euro. Eintragungsgebühr für die Hypothek 1,2 Prozent von 300 000 Euro: 3 600 Euro. Provision
  3,6 Prozent: 10 800 Euro. Zusammen 28 200 Euro, 9,4 Prozent des Kaufpreises, auf den Cent
  2 820 000 Cent.
* **Eigentum erst mit der Einverleibung (`lena_eigentum`):** Mit Kaufvertrag und Schlüsselübergabe
  hat Lena nur den Anspruch; Eigentümerin wird sie erst mit der Einverleibung (ABGB § 431, GBG § 4).
  Die Bank hat ihr Pfandrecht ebenso erst mit der Einverleibung (ABGB § 451 Abs 1).
* **Rang (`lena_rang`):** Dank der angemerkten Rangordnung hat Lenas Einverleibung den Rang des
  Ansuchens (Tag 10) und geht dem Gläubiger vom Tag 30 vor; hätte Lena die Frist versäumt (Eingabe
  am Tag 400), stünde sie hinter ihm.
* **Variante Vater (`lena_vom_vater`):** Wäre der Verkäufer Lenas Vater, gilt der Erwerb unter
  Lebenden im begünstigten Personenkreis als unentgeltlich (§ 7 Abs 1 Z 1 lit c GrEStG): Stufentarif vom
  Grundstückswert, also 1 250 statt 10 500 Euro, und die Eintragungsgebühr für das Eigentum vom
  dreifachen Einheitswert (60 000 Euro) statt vom Kaufpreis: 660 statt 3 300 Euro.

## Verwendete Normen

RIS, geltende Fassung am 4. Dezember 2026. Der Wortlaut steht in den importierten Modulen: ABGB § 431
(`NOR12018158`), § 451 (`NOR12018178`), § 1053 (`NOR12018782`), § 1054 (`NOR12018783`); GBG § 4
(`NOR12025520`), § 26 (`NOR12025542`), § 27 (`NOR40138273`), § 31 (`NOR40204928`), § 32
(`NOR12025548`), § 29 (`NOR12025545`), §§ 53 und 56 (`NOR40138274`, `NOR40138276`); GGG Tarifpost 9
lit b (`NOR40280379`), § 26 (`NOR40232522`), § 26a (`NOR40243698`); GrEStG § 4 (`NOR40273537`), § 7
(`NOR40273540`); MaklerG § 6 (`NOR12038518`), § 7 (`NOR12038519`).

## Nicht modelliert

* Notar- und Anwaltshonorar (Vertragserrichtung, Treuhandschaft, Beglaubigung, Selbstberechnung der
  Steuer), Kreditnebenkosten und Zinsen der Bank, Lastenfreistellung (Löschung der Hypotheken der
  Verkäuferin) und Treuhand, Betriebskosten, Rücklage, Eingabengebühr (Tarifpost 9 lit a), die Ermäßigung
  der Eintragungsgebühr bei Abbuchung (Anmerkung 6), die Rundung der Beträge.
* Die Höhe der Provision (die Höchstgrenzen der Immobilienmaklerverordnung sind nicht geprüft): 3,6
  Prozent sind hier vereinbart (Annahme). Ob die Käuferin die Provision überhaupt schuldet, hängt vom
  Maklervertrag ab (MaklerG § 6 Abs 1, Auftraggeber).
* Das Wohnungseigentum (WEG: Wohnungseigentumsvertrag, Zusage) und die Wohnbauförderung.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Fall 3.1: Die erste Wohnung (ABGB, GBG, GGG, GrEStG, MaklerG) | `lena_nebenkosten`, `lena_eigentum`, `lena_rang`, `lena_vom_vater`

namespace AustrianLawLean.Faelle.ErsteWohnung

open ABGB GBG GGG GrEStG MaklerG

/-- Der Kaufvertrag: unbewegliche Sache, Kaufpreis 300 000 Euro in Geld. -/
def kauf : Kauf.Kaufvertrag :=
  { sachart := .unbeweglich, preis := ⟨30000000, true, true, true⟩, allgemeineGueltigkeit := true }

/-- Die Hypothek der Bank: Kredit 240 000 Euro, Pfandsumme 300 000 Euro. -/
def hypothek : Pfandrecht.Pfandbestellung :=
  { sachart := .unbeweglich, gueltigeForderung := true, titel := some .vertrag,
    modus := true, imVerkehr := true }

/-- Der Grunderwerb: Kaufpreis 300 000 Euro, Grundstückswert 250 000 Euro, Verkäufer ist fremd. -/
def erwerb : Steuer.Erwerb :=
  { gegenleistung := 30000000, grundstueckswert := 25000000, verhaeltnis := .sonstige }

/-- Grunderwerbsteuer in Cent. -/
def grest : Nat := Steuer.betrag erwerb

/-- Eintragungsgebühr für das Eigentum (Cent): vom Kaufpreis (§ 26 Abs 3 Z 1 GGG), ohne Begünstigung. -/
def gebuehrEigentum : Nat :=
  Eintragungsgebuehr.eigentum
    (Eintragungsgebuehr.bemessung (Eintragungsgebuehr.wertKauf 30000000 0 0) 0 false)

/-- Eintragungsgebühr für die Hypothek (Cent): vom Nennbetrag samt Nebengebührensicherstellung
    (§ 26 Abs 5 GGG). -/
def gebuehrPfandrecht : Nat :=
  Eintragungsgebuehr.pfandrecht (Eintragungsgebuehr.wertPfandrecht 24000000 6000000)

/-- Provision in Cent: 3 Prozent des Kaufpreises plus 20 Prozent Umsatzsteuer (vereinbart,
    Annahme), das sind 36 Promille. -/
def provision : Nat := 30000000 * 36 / 1000

/-- Die Nebenkosten zusammen in Cent. -/
def nebenkosten : Nat := grest + gebuehrEigentum + gebuehrPfandrecht + provision

/-- Teil 1: Die Nebenkosten, auf den Cent. Grunderwerbsteuer 10 500 Euro, Eintragung des Eigentums
    3 300 Euro, Eintragung der Hypothek 3 600 Euro, Provision 10 800 Euro, zusammen 28 200 Euro, das
    sind 9,4 Prozent (94 Promille) des Kaufpreises. -/
theorem lena_nebenkosten :
    Steuer.einstufung erwerb = .entgeltlich ∧ Steuer.grundlage erwerb = 30000000 ∧
    Steuer.steuer erwerb ⟨2026, 3, 2⟩ = some grest ∧ grest = 1050000 ∧ gebuehrEigentum = 330000 ∧ gebuehrPfandrecht = 360000 ∧
    provision = 1080000 ∧ nebenkosten = 2820000 ∧ nebenkosten * 1000 / 30000000 = 94 := by
  decide

/-- Der Provisionsanspruch des Maklers gegen die Käuferin besteht, wenn sie seine Auftraggeberin ist
    und das Geschäft durch seine verdienstliche Tätigkeit rechtswirksam zustande gekommen ist (§ 6
    Abs 1 MaklerG); ohne rechtswirksames Geschäft ist er noch nicht entstanden. Der Maklervertrag ist vom
    2. 3. 2026 und alle übrigen Voraussetzungen der §§ 6 und 7 liegen vor (`Provision.muster`, Annahme). -/
theorem lena_provision_besteht :
    Provision.anspruch Provision.muster = .besteht ∧
    Provision.anspruch { Provision.muster with rechtswirksam := .nein } = .bestehtNicht .nochNichtEntstanden := by
  decide

/-- Teil 2: Mit Kaufvertrag und Übergabe, aber ohne Einverleibung, hat Lena nur den Anspruch; mit
    Einverleibung ist sie Eigentümerin. Die Urkunde ist einverleibungsfähig; die Bank hat ihr
    Pfandrecht mit Einverleibung (`dinglich`), ohne sie nur ein persönliches Recht. -/
theorem lena_eigentum :
    Kauf.stand kauf ⟨true, false⟩ = .nurAnspruch ∧ Kauf.stand kauf ⟨true, true⟩ = .eigentuemer ∧
    Eintragung.einverleibbar Eintragung.musterUrkunde Eintragung.musterDatum = true ∧
    Eintragung.wirkung (some .einverleibung) = .unbedingterErwerb ∧
    Pfandrecht.stand hypothek = .dinglich ∧
    Pfandrecht.stand { hypothek with modus := false } = .nurPersoenlich := by
  decide

/-- Die Anmerkung der Rangordnung des Verkäufers. -/
def anmerkung : Rangordnung.Anmerkung := ⟨10, 375⟩

/-- Teil 3: Lenas Gesuch (Tag 60) hat dank der Anmerkung den Rang 10 und geht dem Gläubiger (Tag 30)
    vor. Hätte sie die Frist versäumt (Eingabe am Tag 400), stünde sie dahinter. Die Hypothek der
    Bank ohne Anmerkung (Tag 60) steht hinter dem Gläubiger. -/
theorem lena_rang :
    Rangordnung.rang (some anmerkung) 60 = 10 ∧
    Rangordnung.geht_vor (Rangordnung.rang (some anmerkung) 60) (Rangordnung.rang none 30) = true ∧
    Rangordnung.geht_vor (Rangordnung.rang (some anmerkung) 400) (Rangordnung.rang none 30) = false ∧
    Rangordnung.geht_vor (Rangordnung.rang none 60) (Rangordnung.rang none 30) = false := by
  decide

/-- Der Erwerb vom Vater: gleicher Kaufpreis, aber im begünstigten Personenkreis. -/
def erwerbVomVater : Steuer.Erwerb := { erwerb with verhaeltnis := .geradeLinie }

/-- Teil 4 (Variante): Der Erwerb vom Vater gilt als unentgeltlich; die Steuer beträgt 1 250 Euro
    statt 10 500 Euro, und die Eintragungsgebühr für das Eigentum wird vom dreifachen Einheitswert
    (60 000 Euro, weniger als 30 Prozent von 300 000 Euro) berechnet: 660 Euro statt 3 300 Euro. -/
theorem lena_vom_vater :
    Steuer.einstufung erwerbVomVater = .unentgeltlich ∧ Steuer.steuer erwerbVomVater ⟨2026, 3, 2⟩ = some 125000 ∧
    Steuer.betrag erwerbVomVater ≤ grest ∧
    Eintragungsgebuehr.eigentum
      (Eintragungsgebuehr.bemessung 30000000 6000000 (Eintragungsgebuehr.beguenstigt .geradeLinie))
      = 66000 := by
  decide

end AustrianLawLean.Faelle.ErsteWohnung
