import AustrianLawLean.ElAbgG.Abgabe
import AustrianLawLean.EnAbgVergG.Verguetung
import AustrianLawLean.ErdgasAbgG.Abgabe
import AustrianLawLean.UStG.Steuersatz

/-!
# Fall: Die Jahresrechnung Strom und Gas eines Haushalts

## Sachverhalt

Anna wohnt in einer Wohnung in Graz. Ihr Stromzähler hat das Lastprofil H0 (Haushalt), sie ist natürliche Person und aus dem
Stromliefervertrag zahlungspflichtig. Im Jahr 2026 verbraucht sie 3 500 kWh Strom und 1 400 m³ Erdgas (gemessen bei 0 °C und
1,01325 bar). Die Jahresrechnung nennt für den Strom 1 050 Euro und für das Gas 980 Euro, jeweils **ohne** Energieabgabe und
Umsatzsteuer. Die Zahlen sind **fiktiv**; Brennwert, Tarife, Netzentgelte und Grundpreise sind nicht modelliert, der Preis ohne Abgabe
ist eine Eingabe. Dass die Versorger die Abgaben in voller Höhe weiterverrechnen, ist angenommen (§ 6 Abs 3 ElAbgG, § 7 Abs 3
ErdgasAbgG verpflichten den Empfänger zum Ersatz der weiterverrechneten Abgabe).

Wie viel davon ist Abgabe, wie viel Umsatzsteuer, wie hoch ist der Nettopreis? Was ändert sich im Jänner 2027? Was wäre ohne die
Absenkung für Haushalte? Kann Anna eine Energieabgabenvergütung beantragen?

## Was der Fall zeigt

Der Fall führt durch die Module `ElAbgG.Abgabe`, `ErdgasAbgG.Abgabe`, `EnAbgVergG.Verguetung` und `UStG.Steuersatz`.

* **Strom 2026 (`strom_2026`):** Die Elektrizitätsabgabe beträgt für Vorgänge im Jahr 2026 bei der Lieferung an eine natürliche Person
  mit Lastprofil H0 0,001 Euro je kWh (§ 7 Abs 16 Z 1 ElAbgG), also 3,50 Euro für 3 500 kWh. Auf Entgelt 1 053,50 Euro (1 050 Euro plus
  Abgabe) kommen 210,70 Euro Umsatzsteuer (20 %), brutto 1 264,20 Euro.
* **Gas 2026 (`gas_2026`):** Die Erdgasabgabe beträgt 0,066 Euro je m³ (§ 5 Abs 2 ErdgasAbgG), also 92,40 Euro für 1 400 m³; Entgelt
  1 072,40 Euro, Umsatzsteuer 214,48 Euro, brutto 1 286,88 Euro. Eine Absenkung für Haushalte gibt es beim Gas nicht.
* **Gesamt (`gesamt_2026`):** Die Abgaben betragen 95,90 Euro, die Umsatzsteuer insgesamt 425,18 Euro, der Nettopreis (ohne Abgaben und
  Umsatzsteuer) 2 030 Euro; brutto 2 551,08 Euro. Die Umsatzsteuer auf die Abgaben allein macht 19,18 Euro aus: Der Abgabenanteil
  einschließlich dieser Umsatzsteuer beträgt 115,08 Euro.
* **Jänner 2027 (`strom_2027`):** Ab 1. Jänner 2027 gilt wieder der Satz von 0,015 Euro je kWh (§ 4 Abs 2 ElAbgG): 52,50 Euro für
  3 500 kWh statt 3,50 Euro, brutto 1 323 Euro statt 1 264,20 Euro, also 58,80 Euro mehr (bei gleichem Preis und gleichem
  Verbrauch). Beim Gas ändert sich die Bemessung: ab 2027 5,722 Euro je MWh statt 0,066 Euro je m³ (§ 5 Abs 2 ErdgasAbgG); für Annas
  1 400 m³ lässt sich der Betrag ohne den Brennwert nicht rechnen.
* **Ohne die Voraussetzungen (`strom_ohne_skzg`):** Wäre Anna keine natürliche Person (etwa ein Verein) oder hätte der Zähler ein anderes
  Lastprofil, gälte 2026 der Satz von 0,0082 Euro je kWh: 28,70 Euro Abgabe, brutto 1 294,44 Euro.
* **Energieabgabenvergütung (`keine_verguetung`):** Anna ist kein Betrieb mit Schwerpunkt in der Herstellung körperlicher Wirtschaftsgüter;
  nach § 2 Abs 1 EnAbgVergG besteht kein Anspruch auf Vergütung (und die 400-Euro-Grenze würde die Abgaben von 95,90 Euro ohnehin
  auffressen). Auch eine Befreiung nach § 3 ErdgasAbgG greift beim Heizen nicht.
* **Wer schuldet was? (`schuldner_im_fall`):** Schuldner der Abgaben ist der Lieferer, nicht Anna; sie ersetzt ihm die weiterverrechnete
  Abgabe (§ 3 Abs 1 Z 1 ElAbgG, § 4 Abs 1 Z 1 ErdgasAbgG). Die Jahresabrechnung muss die Abgabe offen ausweisen (§ 6 Abs 2 ElAbgG, § 7 Abs 2
  ErdgasAbgG).

## Verwendete Normen

RIS, geltende Fassung vom 7. Dezember 2026, CC BY 4.0. Der Wortlaut steht in den importierten Modulen: ElAbgG § 3 (`NOR40163388`), § 4
(`NOR40246253`), § 6 (`NOR40043791`), § 7 (`NOR40273847`); ErdgasAbgG § 3 (`NOR40254824`), § 4 (`NOR40254825`), § 5 (`NOR40218273`), § 7
(`NOR40043844`); EnAbgVergG § 2 (`NOR40243167`); UStG 1994 § 10 (`NOR40278068`).

## Nicht modelliert

* Alle Preisbestandteile außer Energiepreis (als Eingabe), Abgabe und Umsatzsteuer: Netzentgelt, Grundpreis, Zuschläge nach anderen
  Gesetzen, Rabatte, Vorauszahlungen und Teilrechnungen. Der Brennwert (kWh je m³) und die Umrechnung der Gasmenge.
* Die Rundung der Rechnungsposten: Das Gesetz sagt nichts zur Rundung des Postens in der Rechnung; § 204 BAO rundet nur den
  selbstberechneten Abgabenbetrag des Schuldners (die Summe). Das Modell rundet die Abgabe auf Cent kaufmännisch und die Umsatzsteuer
  ab (`UStG.Steuersatz.steuer`); in den Beispielen gehen die Beträge ohne Rest auf.
* Der Haushaltssatz 2026 hängt an `ElAbgG.Abgabe`, Annahme 1: Das SKZG, auf dessen Voraussetzungen § 7 Abs 16 Z 1 ElAbgG verweist, ist
  Ende 2025 ausgelaufen; das Modell liest den Verweis als statisch (letzte Fassung). Ohne diese Annahme wären es 28,70 Euro statt
  3,50 Euro (siehe `strom_ohne_skzg`).
* Ob Anna den Zeitpunkt der Lieferung monatlich oder jährlich bezahlt (§ 5 Abs 1 ElAbgG: Fälligkeit des Lieferers am 15. des zweitfolgenden
  Monats); die Jahresabrechnung ist die Zusammenfassung.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Fall (fiktive Zahlen): Die Energierechnung eines Haushalts 2026 und 2027 (ElAbgG §§ 3, 4, 6, 7; ErdgasAbgG §§ 3, 4, 5, 7; EnAbgVergG § 2; UStG 1994 § 10) | `strom_2026`, `gas_2026`, `gesamt_2026`, `strom_2027`, `strom_ohne_skzg`, `keine_verguetung`, `schuldner_im_fall`, `gas_mehr_abgabe_als_strom`

namespace AustrianLawLean.Faelle.Energierechnung

open Energieabgaben.Gemeinsam

/-- Eine Position der Jahresrechnung: Preis ohne Abgabe und Umsatzsteuer (`preisCent`), Abgabe in Millicent. -/
structure Position where
  /-- Der Preis ohne Energieabgabe und Umsatzsteuer, in Cent (Eingabe, fiktiv). -/
  preisCent : Nat
  /-- Die Energieabgabe in Millicent. -/
  abgabeMilli : Nat
  deriving DecidableEq, Repr

/-- Die Abgabe in Cent, kaufmännisch gerundet. -/
def Position.abgabeCent (p : Position) : Nat := inCentGerundet p.abgabeMilli

/-- Das Entgelt (Preis plus Abgabe): Bemessungsgrundlage der Umsatzsteuer. -/
def Position.entgeltCent (p : Position) : Nat := p.preisCent + p.abgabeCent

/-- Die Umsatzsteuer zu 20 % (`UStG.Steuersatz.steuer`). -/
def Position.ustCent (p : Position) : Nat := UStG.Steuersatz.steuer .normal p.entgeltCent

/-- Der Bruttobetrag in Cent. -/
def Position.bruttoCent (p : Position) : Nat := p.entgeltCent + p.ustCent

/-- Annas Strom 2026: 3 500 kWh, Lastprofil H0, natürliche Person: 0,001 Euro je kWh; Preis 1 050 Euro (fiktiv). -/
def strom2026 : Position :=
  ⟨105000, ElAbgG.Abgabe.abgabe 3500 ((ElAbgG.Abgabe.satz ⟨2026, 6⟩ .lieferung true).getD 0)⟩

/-- Annas Strom 2027 bei gleichem Verbrauch und Preis: 0,015 Euro je kWh. -/
def strom2027 : Position :=
  ⟨105000, ElAbgG.Abgabe.abgabe 3500 ((ElAbgG.Abgabe.satz ⟨2027, 1⟩ .lieferung true).getD 0)⟩

/-- Annas Strom 2026 ohne die Voraussetzungen des § 4 Abs 1 SKZG (Satz 0,0082 Euro je kWh). -/
def stromOhneSkzg : Position :=
  ⟨105000, ElAbgG.Abgabe.abgabe 3500 ((ElAbgG.Abgabe.satz ⟨2026, 6⟩ .lieferung false).getD 0)⟩

/-- Annas Gas 2026: 1 400 m³, 0,066 Euro je m³; Preis 980 Euro (fiktiv). -/
def gas2026 : Position :=
  ⟨98000, ErdgasAbgG.Abgabe.abgabe 1400 ((ErdgasAbgG.Abgabe.satz ⟨2026, 6⟩ .erdgas).getD 0)⟩

/-- Annas Voraussetzungen: natürliche Person, zahlungspflichtig, Lastprofil H0. -/
def anna : ElAbgG.Abgabe.Abnehmer := ⟨true, true, true⟩

/-- Strom 2026: Abgabe 3,50 Euro (350 Cent), Entgelt 1 053,50 Euro, Umsatzsteuer 210,70 Euro, brutto 1 264,20 Euro; Annas Voraussetzungen
    erfüllen den Verweis auf das SKZG. -/
theorem strom_2026 :
    anna.skzgVoraussetzung = true ∧ strom2026.abgabeCent = 350 ∧ strom2026.entgeltCent = 105350 ∧ strom2026.ustCent = 21070 ∧
    strom2026.bruttoCent = 126420 := by
  decide

/-- Gas 2026: Abgabe 92,40 Euro (9 240 Cent), Entgelt 1 072,40 Euro, Umsatzsteuer 214,48 Euro, brutto 1 286,88 Euro. -/
theorem gas_2026 :
    gas2026.abgabeCent = 9240 ∧ gas2026.entgeltCent = 107240 ∧ gas2026.ustCent = 21448 ∧ gas2026.bruttoCent = 128688 := by
  decide

/-- Gesamt 2026: Abgaben 95,90 Euro, Umsatzsteuer 425,18 Euro, Nettopreis 2 030 Euro, brutto 2 551,08 Euro; der Abgabenanteil samt
    Umsatzsteuer darauf (20 % von 95,90 Euro, 19,18 Euro) beträgt 115,08 Euro. -/
theorem gesamt_2026 :
    strom2026.abgabeCent + gas2026.abgabeCent = 9590 ∧ strom2026.ustCent + gas2026.ustCent = 42518 ∧
    strom2026.preisCent + gas2026.preisCent = 203000 ∧ strom2026.bruttoCent + gas2026.bruttoCent = 255108 ∧
    UStG.Steuersatz.steuer .normal (strom2026.abgabeCent + gas2026.abgabeCent) = 1918 ∧
    strom2026.abgabeCent + gas2026.abgabeCent + UStG.Steuersatz.steuer .normal (strom2026.abgabeCent + gas2026.abgabeCent) = 11508 := by
  decide

/-- Der Strom ab Jänner 2027: Abgabe 52,50 Euro, brutto 1 323 Euro, das sind 58,80 Euro mehr als 2026; beim Gas gibt es keinen Satz je m³
    mehr, sondern einen je MWh. -/
theorem strom_2027 :
    strom2027.abgabeCent = 5250 ∧ strom2027.bruttoCent = 132300 ∧ strom2027.bruttoCent = strom2026.bruttoCent + 5880 ∧
    ErdgasAbgG.Abgabe.satz ⟨2027, 1⟩ .erdgas = none ∧ ErdgasAbgG.Abgabe.satzMWh ⟨2027, 1⟩ .erdgas = some 572200 := by
  decide

/-- Ohne die Voraussetzungen des SKZG (etwa als Verein oder mit anderem Lastprofil): Abgabe 28,70 Euro, brutto 1 294,44 Euro. -/
theorem strom_ohne_skzg :
    (ElAbgG.Abgabe.Abnehmer.skzgVoraussetzung ⟨false, true, true⟩) = false ∧ stromOhneSkzg.abgabeCent = 2870 ∧
    stromOhneSkzg.entgeltCent = 107870 ∧ stromOhneSkzg.ustCent = 21574 ∧ stromOhneSkzg.bruttoCent = 129444 := by
  decide

/-- Anna hat keinen Anspruch auf Energieabgabenvergütung (kein Betrieb mit Schwerpunkt in der Herstellung körperlicher Wirtschaftsgüter);
    Heizen mit Erdgas ist weder befreit noch vergütungsfähig. -/
theorem keine_verguetung :
    EnAbgVergG.Verguetung.anspruch EnAbgVergG.Verguetung.genehmigungVwGH ⟨2026, 6⟩ false = false ∧
    ErdgasAbgG.Abgabe.befreiungen { ErdgasAbgG.Abgabe.Verwendung.keine with nachweislichVersteuert := true } = [] ∧
    ErdgasAbgG.Abgabe.verguetungsgruende false .erdgas { ErdgasAbgG.Abgabe.Verwendung.keine with nachweislichVersteuert := true } = [] ∧
    EnAbgVergG.Verguetung.verguetung .niedrigererVerguetungsbetrag (9590 * 1000) 0 EnAbgVergG.Verguetung.Verbrauch.keiner = 0 := by
  decide

/-- Wer schuldet was: Bei der Lieferung ist der Lieferer Schuldner (Strom und Gas), Anna als Empfängerin nicht; beim Strom und Gas
    haftet der Netzbetreiber nur, wenn sein Netz gegen Entgelt benutzt wird. -/
theorem schuldner_im_fall :
    ElAbgG.Abgabe.tatbestaende ⟨true, true, false, false, false, false⟩ = [Tatbestand.lieferung] ∧
    ErdgasAbgG.Abgabe.tatbestaende ⟨true, true, false, false, false, false⟩ = [Tatbestand.lieferung] ∧
    schuldner Tatbestand.lieferung = Person.lieferer ∧ Person.verbraucher ≠ schuldner Tatbestand.lieferung ∧
    ElAbgG.Abgabe.haftender true = some Person.netzbetreiber ∧ ErdgasAbgG.Abgabe.haftender true = some Person.netzbetreiber := by
  decide

/-- Der Abgabenanteil an der Gasrechnung ist weit höher als an der Stromrechnung (2026): 92,40 Euro gegen 3,50 Euro. -/
theorem gas_mehr_abgabe_als_strom : strom2026.abgabeCent < gas2026.abgabeCent := by decide

end AustrianLawLean.Faelle.Energierechnung
