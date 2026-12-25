import AustrianLawLean.GewO.Holzbau149
import AustrianLawLean.GewO.Ausnahmen3
import AustrianLawLean.Grundlagen.Datum

/-!
# Gewerbeordnung: welche Anlagen IPPC-Anlagen sind (Anlage 3 GewO 1994)

‚IPPC-Anlagen‘ (Industrieanlagen mit europäischem Umweltstandard) sind die in Anlage 3 aufgezählten Anlagen ab bestimmten Größen. Für sie gelten strengere Genehmigungsregeln. Das Modul sagt je Tätigkeit,
ob die Größe reicht. Die Einheiten sind ganze Zahlen in der jeweils kleinsten Einheit (kW, kg je Stunde, kg je Tag), damit nichts gerundet wird.

Fassung: RIS, geltende Fassung am 25. Dezember 2026, CC BY 4.0, Gewerbeordnung 1994 (Gesetzesnummer `10007517`): Anlage 3 (`NOR40152952`) seit 12. Juli 2013. Vor diesem Tag gibt das Modul keine Antwort.

Zitate:
* **Anlage 3 GewO** (`NOR40152952`):
  * Anl 3 Z 1: „Nicht zu den im Folgenden genannten Anlagen oder Anlagenteilen zählen solche Anlagen oder Anlagenteile, die ausschließlich der Forschung, der Entwicklung oder der Erprobung von neuen Produkten und Verfahren, insbesondere im Labor- oder Technikumsmaßstab, dienen.“
  * Anl 3 Z 2 Satz 1: „Die im Folgenden genannten Schwellenwerte beziehen sich allgemein auf die Produktionskapazitäten oder Leistungen.“
  * Anl 3 Z 2 Satz 2: „Werden mehrere Tätigkeiten derselben Kategorie in ein- und derselben Betriebsanlage durchgeführt, so sind die Kapazitäten dieser Tätigkeiten zusammenzurechnen.“
  * Anl 3 Z 2 Satz 3: „Bei Abfallbehandlungstätigkeiten erfolgt diese Berechnung dann, wenn diese auf der Ebene der Tätigkeiten nach den Ziffern 5.1, 5.3a und 5.3b durchgeführt werden.“

Die Tabelle wird nicht wörtlich zitiert; die Schwellen stehen je Tätigkeit bei `schwelle`.

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfrage ‚GewO 1994 Anl3‘ (VwGH): 1 Treffer.

* ECLI:AT:VWGH:2023:RA2023040018.L03 (9. Mai 2023, Ra 2023/04/0018): Kapazitäten derselben Kategorie in derselben Betriebsanlage sind zusammenzurechnen; »Auf nicht projektbezogene "vorhandene Vorbelastungen" ist in diesem Zusammenhang nicht abzustellen.«

## Spannungen

### Keramische Erzeugnisse: die Gewerbeordnung verlangt ‚und‘, die Richtlinie ‚und/oder‘
**Art:** Unionsrecht

**Wortlaut:** Anlage 3 Z 3.5 (`NOR40152952`) verlangt mehr als 75 t pro Tag ‚und einer Ofenkapazität von über 4 m³ und einer Besatzdichte von mehr als 300 kg/m³ pro Ofen‘. Anhang I Z 3.5 der Richtlinie 2010/75/EU
(CELEX 32010L0075) nennt eine Produktionskapazität ‚von über 75 t pro Tag und/oder einer Ofenkapazität von über 4 m3 und einer Besatzdichte von über 300 kg/m3 pro Ofen‘.

**Modell:** `keramikErfasst` rechnet den Wortlaut der Gewerbeordnung (alle drei Größen). Eine Anlage mit nur einer der beiden Alternativen der Richtlinie erfasst die Funktion nicht; ob die Richtlinie unmittelbar
wirkt oder die Gewerbeordnung richtlinienkonform zu lesen ist, ist nicht gerechnet.

**Wortlautfragen:**

* Die Fußnote 3 gibt für pflanzliche Anlagen mit höchstens 90 aufeinander folgenden Betriebstagen den Wert 600 t/d. Für Brauereien (Hektoliter) passt er nicht; das Modell gibt dann ‚offen‘.

## Befunde

* **Grenzwerte: ‚mindestens‘ erfasst den Schwellenwert selbst, ‚mehr als‘ erst darüber (`schwellen_grenzwerte`).**
* **Anlagen nur für Forschung, Entwicklung oder Erprobung sind bei keiner Tätigkeit erfasst (`versuchsanlage_nie_erfasst`).**
* **Mischanlagen: ab 10 Prozent tierischem Anteil 75 t/d, darunter 300 − 22,5·A t/d (`mischformel`).**

## Annahmen

* ‚Kategorie‘ ist die Ziffer (mit Buchstabe) der Tabelle; zusammengerechnet wird nur innerhalb derselben Tätigkeit.
* Bei Kapazitäten, die ‚0‘ sind, ist jede Größe erfasst.
* Zusammengerechnet werden nur die Kapazitäten der Tätigkeiten selbst, nicht Vorbelastungen (VwGH Ra 2023/04/0018).
* Ob eine Anlage eine verfahrenstechnische Anlage ist und ob sie nur formuliert oder mischt, sind Eingaben.

## Nicht modelliert

* Die Anlagen 4 (Schadstoffliste) und 6 (Kriterien) werden nur genannt.
* @nicht-modelliert 10007517/anl3/z2/satz1: allgemeine Aussage, worauf sich die Schwellen beziehen.
* @nicht-modelliert 10007517/anl3/t1: die Tabelle; ihre Zeilen stehen bei `schwelle` und den Funktionen für zusammengesetzte Schwellen.
* @nicht-modelliert 10007517/anl3/t1/satz1: Beschreibung der chemischen Tätigkeiten; eingegeben wird nur, was `chemieErfasst` verlangt.
* @nicht-modelliert 10007517/anl3/t1/satz2: Die Verpackung zählt nicht zum Endgewicht; die Menge ist Eingabe.
* Die chemischen, physikalischen und technischen Beschreibungen der Tätigkeiten prüft das Modul nicht; die Tätigkeit ist Eingabe.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Anlagen 3, 4, 6 GewO | `schwellen_grenzwerte`, `mischformel`, `versuchsanlage_nie_erfasst`, `chemie_nur_verfahrenstechnisch`

namespace AustrianLawLean.GewO.IndustrieanlagenAnlage3

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.GewO.Ausnahmen3 (seit)

/-- Beginn der gelesenen Fassung der Anlage 3. -/
def fassungAnlage3 : Datum := ⟨2013, 7, 12⟩

/-- Tätigkeiten mit einer einzigen Schwelle. Die Einheit steht in Klammern. -/
inductive Taetigkeit where
  /-- 1.1 Verbrennung von Brennstoffen (kW Brennstoffwärmeleistung). -/
  | verbrennung11
  /-- 1.2 Mineralöl- und Gasraffinerien, 1.3 Kokereien, 1.4a Kohlevergasung. -/
  | raffinerie12
  | kokerei13
  | kohlevergasung14a
  /-- 1.4b Vergasung oder Verflüssigung anderer Brennstoffe (kW). -/
  | vergasung14b
  /-- 2.1 Rösten oder Sintern von Erzen. -/
  | roesten21
  /-- 2.2 Roheisen oder Stahl (kg/h Schmelzkapazität). -/
  | roheisen22
  /-- 2.3a Warmwalzen (kg/h Rohstahl). -/
  | warmwalzen23a
  /-- 2.3c Metallische Schutzschichten (kg/h Rohstahl). -/
  | schutzschichten23c
  /-- 2.4 Eisenmetallgießereien (kg/d). -/
  | eisengiesserei24
  /-- 2.5a Nichteisenrohmetalle aus Erzen. -/
  | nichteisenRoh25a
  /-- 2.6 Oberflächenbehandlung (Liter Wirkbadvolumen). -/
  | oberflaeche26
  /-- 3.1b Kalk, 3.1c Magnesiumoxid (kg/d). -/
  | kalk31b
  | magnesiumoxid31c
  /-- 3.2 Asbest. -/
  | asbest32
  /-- 3.3 Glas, 3.4 mineralische Stoffe schmelzen (kg/d). -/
  | glas33
  | mineralschmelze34
  /-- 5.1 gefährliche Abfälle (kg/d). -/
  | gefaehrlicheAbfaelle51
  /-- 5.2 a) Verbrennung nicht gefährlicher Abfälle (kg/h), b) gefährlicher (kg/d). -/
  | verbrennungNichtGefaehrlich52a
  | verbrennungGefaehrlich52b
  /-- 5.3a Beseitigung nicht gefährlicher Abfälle (kg/d). -/
  | beseitigung53a
  /-- 5.3b Verwertung nicht gefährlicher Abfälle (kg/d). -/
  | verwertung53b
  /-- 5.3b, einzige Tätigkeit anaerobe Vergärung (kg/d). -/
  | nurAnaerobeVergaerung53b
  /-- 5.6 unterirdische Lagerung gefährlicher Abfälle (kg). -/
  | unterirdischeLagerung56
  /-- 6.1a Zellstoff. -/
  | zellstoff61a
  /-- 6.1b Papier, Pappe, Karton (kg/d). -/
  | papier61b
  /-- 6.1c Holzplatten (m³/d). -/
  | holzplatten61c
  /-- 6.2 Textilvorbehandlung (kg/d). -/
  | textil62
  /-- 6.3 Gerben (kg/d Fertigerzeugnis). -/
  | gerben63
  /-- 6.4a Schlachten (kg/d Tierkörper). -/
  | schlachten64a
  /-- 6.4b1 alle tierischen Nahrungsmittelanlagen (kg/d Fertigerzeugnis). -/
  | tierischeNahrungsmittel64b1
  /-- 6.4c ausschließlich Milch (kg/d eingehend, Jahresdurchschnitt). -/
  | milch64c
  /-- 6.5 Tierkörperverwertung (kg/d). -/
  | tierkoerper65
  /-- 6.7 Kohlenstoff oder Elektrographit. -/
  | kohlenstoff67
  /-- 6.8 Abscheidung von CO2-Strömen. -/
  | co2Abscheidung68
  /-- 6.10 eigenständige Abwasserbehandlung. -/
  | abwasser610
  deriving DecidableEq, Repr

/-- Wie die Schwelle verstanden ist. -/
inductive Schwelle where
  /-- ‚0‘: jede Größe. -/
  | jede
  | mindestens (n : Nat)
  | mehrAls (n : Nat)
  deriving DecidableEq, Repr

/-- **Anlage 3:** die Schwelle je Tätigkeit. -/
def schwelle : Taetigkeit → Schwelle
  | .verbrennung11 => .mindestens 50000
  | .raffinerie12 | .kokerei13 | .kohlevergasung14a => .jede
  | .vergasung14b => .mindestens 20000
  | .roesten21 => .jede
  | .roheisen22 => .mehrAls 2500
  | .warmwalzen23a => .mehrAls 20000
  | .schutzschichten23c => .mehrAls 2000
  | .eisengiesserei24 => .mehrAls 20000
  | .nichteisenRoh25a => .jede
  | .oberflaeche26 => .mehrAls 30000
  | .kalk31b | .magnesiumoxid31c => .mehrAls 50000
  | .asbest32 => .jede
  | .glas33 | .mineralschmelze34 => .mehrAls 20000
  | .gefaehrlicheAbfaelle51 => .mehrAls 10000
  | .verbrennungNichtGefaehrlich52a => .mehrAls 3000
  | .verbrennungGefaehrlich52b => .mehrAls 10000
  | .beseitigung53a => .mehrAls 50000
  | .verwertung53b => .mehrAls 75000
  | .nurAnaerobeVergaerung53b => .mehrAls 100000
  | .unterirdischeLagerung56 => .mehrAls 50000
  | .zellstoff61a => .jede
  | .papier61b => .mehrAls 20000
  | .holzplatten61c => .mehrAls 600
  | .textil62 => .mehrAls 10000
  | .gerben63 => .mehrAls 12000
  | .schlachten64a => .mehrAls 50000
  | .tierischeNahrungsmittel64b1 => .mehrAls 75000
  | .milch64c => .mehrAls 200000
  | .tierkoerper65 => .mehrAls 10000
  | .kohlenstoff67 => .jede
  | .co2Abscheidung68 => .jede
  | .abwasser610 => .jede

/-- Ob eine Größe die Schwelle erreicht bzw. überschreitet. -/
def erreicht : Schwelle → Nat → Bool
  | .jede, _ => true
  | .mindestens s, k => s ≤ k
  | .mehrAls s, k => s < k

/-- Abfallbehandlungen außerhalb der Tätigkeiten 5.1, 5.3a und 5.3b: hier wird nach Z 2 nicht zusammengerechnet. Die unterirdische Lagerung (5.6) stellt selbst auf die ‚Gesamtkapazität‘ ab und wird summiert. -/
def keineZusammenrechnung : Taetigkeit → Bool
  | .verbrennungNichtGefaehrlich52a | .verbrennungGefaehrlich52b => true
  | _ => false

/-- Die maßgebliche Größe aus den Kapazitäten derselben Tätigkeit in einer Anlage. -/
def massgeblich (t : Taetigkeit) (kapazitaeten : List Nat) : Nat :=
  if keineZusammenrechnung t then kapazitaeten.foldl max 0 else kapazitaeten.sum

/-- **Anlage 3 Z 1:** Anlagen, die ausschließlich der Forschung, Entwicklung oder Erprobung dienen, zählen zu keiner der Tätigkeiten; alle Funktionen dieses Moduls laufen hierüber.
    * @key 10007517/anl3/z1 -/
def seitAnlage3 {α : Type} (tag : Datum) (ausschliesslichForschungEntwicklungErprobung : Bool) (versuchsanlage sonst : α) : Option α :=
  seit fassungAnlage3 tag (if ausschliesslichForschungEntwicklungErprobung then versuchsanlage else sonst)

/-- **Anlage 3 Z 1 und 2:** IPPC-Anlage, wenn die (zusammengerechneten) Kapazitäten die Schwelle erreichen; nicht, wenn die Anlage ausschließlich der Forschung, Entwicklung oder Erprobung dient.
    * @key 10007517/anl3/z2/satz2
    * @key 10007517/anl3/z2/satz3 -/
def ippcAnlage (tag : Datum) (t : Taetigkeit) (kapazitaeten : List Nat) (ausschliesslichForschungEntwicklungErprobung : Bool) : Option Bool :=
  seitAnlage3 tag ausschliesslichForschungEntwicklungErprobung false (!kapazitaeten.isEmpty && erreicht (schwelle t) (massgeblich t kapazitaeten))

/-- **Anlage 3 Z 2.3b:** Schmieden mit Hämmern über 50 kJ Schlagenergie je Hammer **und** Wärmeleistung über 20 MW.
    * @key 10007517/anl3/z2/satz4 -/
def schmiedenErfasst (tag : Datum) (schlagenergieJeHammerKj waermeleistungKw : Nat) (ausschliesslichForschungEntwicklungErprobung : Bool) : Option Bool :=
  seitAnlage3 tag ausschliesslichForschungEntwicklungErprobung false (50 < schlagenergieJeHammerKj && 20000 < waermeleistungKw)

/-- **Anlage 3 Z 2.5b1 und 2.5b2:** Nichteisenmetallgießereien und Schmelzanlagen: über 4 t/d Blei und Kadmium oder über 20 t/d sonstige Metalle. -/
def nichteisenSchmelzeErfasst (tag : Datum) (bleiUndKadmiumKgProTag sonstigeKgProTag : Nat) (ausschliesslichForschungEntwicklungErprobung : Bool) : Option Bool :=
  seitAnlage3 tag ausschliesslichForschungEntwicklungErprobung false (4000 < bleiUndKadmiumKgProTag || 20000 < sonstigeKgProTag)

/-- **Anlage 3 Z 3.1a:** Zementklinker: über 500 t/d in Drehrohröfen oder über 50 t/d in anderen Öfen. -/
def zementklinkerErfasst (tag : Datum) (drehrohrofen : Bool) (kgProTag : Nat) (ausschliesslichForschungEntwicklungErprobung : Bool) : Option Bool :=
  seitAnlage3 tag ausschliesslichForschungEntwicklungErprobung false (if drehrohrofen then 500000 < kgProTag else 50000 < kgProTag)

/-- **Anlage 3 Z 3.5:** Keramik brennen: über 75 t/d **und** Ofenkapazität über 4 m³ **und** Besatzdichte über 300 kg/m³ je Ofen (Wortlaut der GewO). -/
def keramikErfasst (tag : Datum) (kgProTag ofenLiter besatzdichteKgProM3 : Nat) (ausschliesslichForschungEntwicklungErprobung : Bool) : Option Bool :=
  seitAnlage3 tag ausschliesslichForschungEntwicklungErprobung false (75000 < kgProTag && 4000 < ofenLiter && 300 < besatzdichteKgProM3)

/-- **Anlage 3 Gruppe 4 mit Fußnote 1:** Die Gruppe 4 (Chemie) kennt keine Schwelle; erfasst sind die Herstellungen in verfahrenstechnischen Anlagen, nicht Anlagen zur ausschließlichen Formulierung oder Mischung. -/
def chemieErfasst (tag : Datum) (verfahrenstechnischeAnlage nurFormulierungOderMischung ausschliesslichForschungEntwicklungErprobung : Bool) : Option Bool :=
  seitAnlage3 tag ausschliesslichForschungEntwicklungErprobung false (verfahrenstechnischeAnlage && !nurFormulierungOderMischung)

/-- **Anlage 3 Z 5.4:** Deponien (ohne Bodenaushub- und Inertabfalldeponien): Aufnahme über 10 t/d oder Gesamtkapazität über 25 000 t. -/
def deponieErfasst (tag : Datum) (bodenaushubOderInertabfall : Bool) (aufnahmeKgProTag gesamtTonnen : Nat) (ausschliesslichForschungEntwicklungErprobung : Bool) : Option Bool :=
  seitAnlage3 tag ausschliesslichForschungEntwicklungErprobung false (!bodenaushubOderInertabfall && (10000 < aufnahmeKgProTag || 25000 < gesamtTonnen))

/-- **Anlage 3 Z 5.5:** Zwischenlagerung gefährlicher Abfälle, die nicht unter Z 5.4 fallen, mit mehr als 50 t; nicht die Lagerung bis zur Sammlung am Entstehungsort. -/
def zwischenlagerErfasst (tag : Datum) (faelltUnterZ54 lagerungBisZurSammlungAmEntstehungsort : Bool) (gesamtKg : Nat) (ausschliesslichForschungEntwicklungErprobung : Bool) : Option Bool :=
  seitAnlage3 tag ausschliesslichForschungEntwicklungErprobung false (!faelltUnterZ54 && !lagerungBisZurSammlungAmEntstehungsort && 50000 < gesamtKg)

/-- **Anlage 3 Z 6.6 mit Fußnote 4:** Organisches Lösungsmittel: flüchtige organische Verbindung mit Dampfdruck von mindestens 0,01 kPa bei 293,15 K (in Pascal ≥ 10).
    * @key 10007517/anl3/t1/satz4 -/
def organischesLoesungsmittel (fluechtigeOrganischeVerbindung : Bool) (dampfdruckPascal : Nat) : Bool :=
  fluechtigeOrganischeVerbindung && 10 ≤ dampfdruckPascal

/-- **Anlage 3 Z 6.6:** Verbrauchskapazität an organischen Lösungsmitteln über 150 kg/h oder über 200 t/a. -/
def loesungsmittelOberflaecheErfasst (tag : Datum) (kgProStunde tonnenProJahr : Nat) (ausschliesslichForschungEntwicklungErprobung : Bool) : Option Bool :=
  seitAnlage3 tag ausschliesslichForschungEntwicklungErprobung false (150 < kgProStunde || 200 < tonnenProJahr)

/-- **Anlage 3 Z 6.9:** Holzkonservierung mit Chemikalien über 75 m³/d, sofern nicht ausschließlich Bläueschutz. -/
def holzschutzErfasst (tag : Datum) (ausschliesslichBlaeueschutz : Bool) (m3ProTag : Nat) (ausschliesslichForschungEntwicklungErprobung : Bool) : Option Bool :=
  seitAnlage3 tag ausschliesslichForschungEntwicklungErprobung false (!ausschliesslichBlaeueschutz && 75 < m3ProTag)

/-- Die pflanzlichen Anlagen der Z 6.4b2: die übrigen in t/d, Brauereien in Hektolitern. -/
inductive Pflanzlich where
  | sonstige (kgProTag : Nat)
  | brauerei (hektoliterProTag : Nat)

/-- **Anlage 3 Z 6.4b2 mit Fußnote 3:** über 300 t/d bzw. 3 000 hl/d Bier; bei höchstens 90 aufeinander folgenden Betriebstagen im Jahr gilt 600 t/d (für Bier in Hektolitern offen).
    * @key 10007517/anl3/t1/satz3 -/
def pflanzlicheAnlageErfasst (tag : Datum) (p : Pflanzlich) (hoechstensNeunzigTageInFolge ausschliesslichForschungEntwicklungErprobung : Bool) : Option Wertung :=
  seitAnlage3 tag ausschliesslichForschungEntwicklungErprobung .nein (match p with
    | .sonstige k => .ofBool (decide (if hoechstensNeunzigTageInFolge then 600000 < k else 300000 < k))
    | .brauerei h => if hoechstensNeunzigTageInFolge then .offen else .ofBool (3000 < h))

/-- **Anlage 3 Z 6.4b3:** Schwelle in kg/d Fertigerzeugnis für Anlagen aus tierischen und pflanzlichen Rohstoffen; `anteilBasispunkte` ist der tierische Gewichtsanteil A in Hundertstelprozent. -/
def mischSchwelleKgProTag (anteilBasispunkte : Nat) : Nat :=
  if 1000 ≤ anteilBasispunkte then 75000 else 300000 - 225 * anteilBasispunkte

/-- **Anlage 3 Z 6.4b3:** Die Mischanlage ist erfasst, wenn die Kapazität die Schwelle überschreitet. -/
def mischAnlageErfasst (tag : Datum) (anteilBasispunkte kgProTag : Nat) (ausschliesslichForschungEntwicklungErprobung : Bool) : Option Bool :=
  seitAnlage3 tag ausschliesslichForschungEntwicklungErprobung false (mischSchwelleKgProTag anteilBasispunkte < kgProTag)

/-! ## Sätze -/

/-- ‚mindestens‘ erfasst den Wert selbst, ‚mehr als‘ erst darüber; zusammengerechnet wird in derselben Tätigkeit, bei Verbrennung nicht. -/
theorem schwellen_grenzwerte :
    ippcAnlage ⟨2026, 12, 25⟩ .verbrennung11 [50000] false = some true ∧
    ippcAnlage ⟨2026, 12, 25⟩ .verbrennung11 [49999] false = some false ∧
    ippcAnlage ⟨2026, 12, 25⟩ .roheisen22 [2500] false = some false ∧
    ippcAnlage ⟨2026, 12, 25⟩ .roheisen22 [2501] false = some true ∧
    ippcAnlage ⟨2026, 12, 25⟩ .verbrennung11 [25000, 25000] false = some true ∧
    ippcAnlage ⟨2026, 12, 25⟩ .gefaehrlicheAbfaelle51 [6000, 6000] false = some true ∧
    ippcAnlage ⟨2026, 12, 25⟩ .verbrennungGefaehrlich52b [6000, 6000] false = some false ∧
    ippcAnlage ⟨2026, 12, 25⟩ .raffinerie12 [] false = some false ∧
    ippcAnlage ⟨2026, 12, 25⟩ .raffinerie12 [1] false = some true ∧
    ippcAnlage ⟨2013, 7, 11⟩ .raffinerie12 [1] false = none := by decide

/-- Die Tätigkeiten mit zwei Größen, Grenzwerte von beiden Seiten. -/
theorem einzelne_taetigkeiten :
    schmiedenErfasst ⟨2026, 12, 25⟩ 51 20001 false = some true ∧ schmiedenErfasst ⟨2026, 12, 25⟩ 50 20001 false = some false ∧
    schmiedenErfasst ⟨2026, 12, 25⟩ 51 20000 false = some false ∧
    nichteisenSchmelzeErfasst ⟨2026, 12, 25⟩ 4000 20000 false = some false ∧ nichteisenSchmelzeErfasst ⟨2026, 12, 25⟩ 4001 0 false = some true ∧
    nichteisenSchmelzeErfasst ⟨2026, 12, 25⟩ 0 20001 false = some true ∧
    zementklinkerErfasst ⟨2026, 12, 25⟩ true 500000 false = some false ∧ zementklinkerErfasst ⟨2026, 12, 25⟩ false 50001 false = some true ∧
    keramikErfasst ⟨2026, 12, 25⟩ 75001 4001 301 false = some true ∧ keramikErfasst ⟨2026, 12, 25⟩ 75001 4000 301 false = some false ∧
    keramikErfasst ⟨2026, 12, 25⟩ 75000 4001 301 false = some false ∧ keramikErfasst ⟨2026, 12, 25⟩ 75001 4001 300 false = some false := by decide

/-- Abfall, Lösungsmittel, Holzschutz, pflanzliche Anlagen: Grenzwerte von beiden Seiten. -/
theorem abfall_loesungsmittel_holz :
    deponieErfasst ⟨2026, 12, 25⟩ false 10000 25000 false = some false ∧ deponieErfasst ⟨2026, 12, 25⟩ false 10001 0 false = some true ∧
    deponieErfasst ⟨2026, 12, 25⟩ false 0 25001 false = some true ∧ deponieErfasst ⟨2026, 12, 25⟩ true 20000 30000 false = some false ∧
    zwischenlagerErfasst ⟨2026, 12, 25⟩ false false 50001 false = some true ∧ zwischenlagerErfasst ⟨2026, 12, 25⟩ false false 50000 false = some false ∧
    zwischenlagerErfasst ⟨2026, 12, 25⟩ true false 60000 false = some false ∧ zwischenlagerErfasst ⟨2026, 12, 25⟩ false true 60000 false = some false ∧
    loesungsmittelOberflaecheErfasst ⟨2026, 12, 25⟩ 150 200 false = some false ∧ loesungsmittelOberflaecheErfasst ⟨2026, 12, 25⟩ 151 0 false = some true ∧
    loesungsmittelOberflaecheErfasst ⟨2026, 12, 25⟩ 0 201 false = some true ∧ organischesLoesungsmittel true 10 = true ∧ organischesLoesungsmittel true 9 = false ∧
    holzschutzErfasst ⟨2026, 12, 25⟩ false 76 false = some true ∧ holzschutzErfasst ⟨2026, 12, 25⟩ true 76 false = some false ∧
    holzschutzErfasst ⟨2026, 12, 25⟩ false 75 false = some false ∧
    pflanzlicheAnlageErfasst ⟨2026, 12, 25⟩ (.sonstige 300000) false false = some .nein ∧ pflanzlicheAnlageErfasst ⟨2026, 12, 25⟩ (.sonstige 300001) false false = some .ja ∧
    pflanzlicheAnlageErfasst ⟨2026, 12, 25⟩ (.sonstige 600000) true false = some .nein ∧ pflanzlicheAnlageErfasst ⟨2026, 12, 25⟩ (.sonstige 600001) true false = some .ja ∧
    pflanzlicheAnlageErfasst ⟨2026, 12, 25⟩ (.brauerei 3000) false false = some .nein ∧ pflanzlicheAnlageErfasst ⟨2026, 12, 25⟩ (.brauerei 3001) false false = some .ja ∧
    pflanzlicheAnlageErfasst ⟨2026, 12, 25⟩ (.brauerei 9000) true false = some .offen := by decide

/-- Die Mischformel: ab 10 Prozent 75 t/d, darunter linear. -/
theorem mischformel :
    mischSchwelleKgProTag 1000 = 75000 ∧ mischSchwelleKgProTag 999 = 75225 ∧ mischSchwelleKgProTag 0 = 300000 ∧ mischSchwelleKgProTag 10000 = 75000 ∧
    mischAnlageErfasst ⟨2026, 12, 25⟩ 500 187500 false = some false ∧ mischAnlageErfasst ⟨2026, 12, 25⟩ 500 187501 false = some true := by decide

/-- Forschung zählt nicht, unabhängig von der Größe. -/
theorem forschung_zaehlt_nicht (t : Taetigkeit) (k : List Nat) :
    ippcAnlage ⟨2026, 12, 25⟩ t k true = some false := by
  simp [ippcAnlage, seitAnlage3, seit, fassungAnlage3, Datum.le]

/-- Eine ausschließlich der Forschung, Entwicklung oder Erprobung dienende Anlage ist bei keiner Tätigkeit erfasst, auch wenn alle Größen reichen. -/
theorem versuchsanlage_nie_erfasst :
    ippcAnlage ⟨2026, 12, 25⟩ .verbrennung11 [999999] true = some false ∧
    schmiedenErfasst ⟨2026, 12, 25⟩ 51 20001 true = some false ∧ nichteisenSchmelzeErfasst ⟨2026, 12, 25⟩ 4001 0 true = some false ∧
    zementklinkerErfasst ⟨2026, 12, 25⟩ true 500001 true = some false ∧ keramikErfasst ⟨2026, 12, 25⟩ 75001 4001 301 true = some false ∧
    chemieErfasst ⟨2026, 12, 25⟩ true false true = some false ∧ deponieErfasst ⟨2026, 12, 25⟩ false 10001 0 true = some false ∧
    zwischenlagerErfasst ⟨2026, 12, 25⟩ false false 50001 true = some false ∧ loesungsmittelOberflaecheErfasst ⟨2026, 12, 25⟩ 151 0 true = some false ∧
    holzschutzErfasst ⟨2026, 12, 25⟩ false 76 true = some false ∧ pflanzlicheAnlageErfasst ⟨2026, 12, 25⟩ (.sonstige 300001) false true = some .nein ∧
    mischAnlageErfasst ⟨2026, 12, 25⟩ 500 187501 true = some false := by decide

/-- Chemie nur in verfahrenstechnischen Anlagen und nicht bei bloßem Mischen. -/
theorem chemie_nur_verfahrenstechnisch :
    chemieErfasst ⟨2026, 12, 25⟩ true false false = some true ∧ chemieErfasst ⟨2026, 12, 25⟩ false false false = some false ∧
    chemieErfasst ⟨2026, 12, 25⟩ true true false = some false ∧ chemieErfasst ⟨2026, 12, 25⟩ true false true = some false := by
  decide

/-! ## Grenzen und Einzelfälle -/

/-- Die Tabelle der Anlage 3, Z 1 bis 3, in kg, kW, Liter. -/
theorem schwellentabelle_oben :
    schwelle .verbrennung11 = .mindestens 50000 ∧
    schwelle .raffinerie12 = .jede ∧
    schwelle .kokerei13 = .jede ∧
    schwelle .kohlevergasung14a = .jede ∧
    schwelle .vergasung14b = .mindestens 20000 ∧
    schwelle .roesten21 = .jede ∧
    schwelle .roheisen22 = .mehrAls 2500 ∧
    schwelle .warmwalzen23a = .mehrAls 20000 ∧
    schwelle .schutzschichten23c = .mehrAls 2000 ∧
    schwelle .eisengiesserei24 = .mehrAls 20000 ∧
    schwelle .nichteisenRoh25a = .jede ∧
    schwelle .oberflaeche26 = .mehrAls 30000 ∧
    schwelle .kalk31b = .mehrAls 50000 ∧
    schwelle .magnesiumoxid31c = .mehrAls 50000 ∧
    schwelle .asbest32 = .jede ∧
    schwelle .glas33 = .mehrAls 20000 ∧
    schwelle .mineralschmelze34 = .mehrAls 20000 := by decide

/-- Die Tabelle der Anlage 3, Z 5 und 6. -/
theorem schwellentabelle_unten :
    schwelle .gefaehrlicheAbfaelle51 = .mehrAls 10000 ∧
    schwelle .verbrennungNichtGefaehrlich52a = .mehrAls 3000 ∧
    schwelle .verbrennungGefaehrlich52b = .mehrAls 10000 ∧
    schwelle .beseitigung53a = .mehrAls 50000 ∧
    schwelle .verwertung53b = .mehrAls 75000 ∧
    schwelle .nurAnaerobeVergaerung53b = .mehrAls 100000 ∧
    schwelle .unterirdischeLagerung56 = .mehrAls 50000 ∧
    schwelle .zellstoff61a = .jede ∧
    schwelle .papier61b = .mehrAls 20000 ∧
    schwelle .holzplatten61c = .mehrAls 600 ∧
    schwelle .textil62 = .mehrAls 10000 ∧
    schwelle .gerben63 = .mehrAls 12000 ∧
    schwelle .schlachten64a = .mehrAls 50000 ∧
    schwelle .tierischeNahrungsmittel64b1 = .mehrAls 75000 ∧
    schwelle .milch64c = .mehrAls 200000 ∧
    schwelle .tierkoerper65 = .mehrAls 10000 ∧
    schwelle .kohlenstoff67 = .jede ∧
    schwelle .co2Abscheidung68 = .jede ∧
    schwelle .abwasser610 = .jede := by decide

/-- Ohne Zusammenrechnung zählt die größte Kapazität; Zementklinker je nach Ofen. -/
theorem zusammenrechnung_und_zementklinker :
    (zementklinkerErfasst ⟨2013, 7, 12⟩ true 500001 false).isSome = true ∧
    (zementklinkerErfasst ⟨2013, 7, 11⟩ true 500001 false).isSome = false ∧
    massgeblich .verbrennungNichtGefaehrlich52a [1000, 2000] = 2000 ∧
    massgeblich .verbrennungNichtGefaehrlich52a [] = 0 ∧
    massgeblich .unterirdischeLagerung56 [30000, 30000] = 60000 ∧
    ippcAnlage ⟨2026, 12, 25⟩ .unterirdischeLagerung56 [30000, 30000] false = some true ∧
    massgeblich .papier61b [1000, 2000] = 3000 ∧
    zementklinkerErfasst ⟨2026, 12, 25⟩ true 500000 false = some false ∧
    zementklinkerErfasst ⟨2026, 12, 25⟩ true 500001 false = some true ∧
    zementklinkerErfasst ⟨2026, 12, 25⟩ false 50000 false = some false ∧
    zementklinkerErfasst ⟨2026, 12, 25⟩ false 50001 false = some true := by decide

end AustrianLawLean.GewO.IndustrieanlagenAnlage3
