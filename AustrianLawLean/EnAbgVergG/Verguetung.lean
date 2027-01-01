import AustrianLawLean.Energieabgaben.Gemeinsam

/-!
# Energieabgabenvergütung: Vergütungsbetrag, Anspruch und Fristen (§§ 1 bis 4 EnAbgVergG)

Fassung: RIS, geltende Fassung vom 7. Dezember 2026 (unverändert gegenüber der Fassung vom 13. April 2022); für § 2 und § 4 zusätzlich die Fassung vom 1. Jänner 2027 (BGBl. I Nr. 129/2026), CC BY 4.0.
Energieabgabenvergütungsgesetz (EnAbgVergG, im Gesetzestext und in der Rechtsprechung „EAVG“, BGBl. Nr. 201/1996, Art 62 des
Strukturanpassungsgesetzes 1996) § 1 (`NOR40218256`), § 2 (`NOR40282529`, bis 2026 `NOR40243167`), § 3 (`NOR40196817`), § 4 (`NOR40282530`), zuletzt
geändert durch BGBl. I Nr. 46/2022.

## Zitate

* **§ 1 Abs 1 EnAbgVergG:** „Die entrichteten Energieabgaben auf die in Abs. 3 genannten Energieträger sind für ein Kalenderjahr
  (Wirtschaftsjahr) auf Antrag insoweit zu vergüten, als sie (insgesamt) 0,5 % des Unterschiedsbetrages zwischen 1. Umsätzen im
  Sinne des § 1 Abs. 1 Z 1 und 2 des Umsatzsteuergesetzes 1994 und 2. Umsätzen im Sinne des § 1 Abs. 1 Z 1 und 2 des
  Umsatzsteuergesetzes 1994, die an das Unternehmen erbracht werden, übersteigen (Nettoproduktionswert).“
* **§ 1 Abs 3 EnAbgVergG** (Auszug): „In die Energieabgabenvergütung sind folgende Energieträger einzubeziehen: 1. elektrische Energie
  im Sinne des Elektrizitätsabgabegesetzes (Position 2716 der Kombinierten Nomenklatur); 2. Erdgas nach § 2 Abs. 1 Z 1 des
  Erdgasabgabegesetzes (Unterposition 2711 21 00 der Kombinierten Nomenklatur); 3. Kohle im Sinne des Kohleabgabegesetzes (Positionen
  2701, 2702, 2704, 2713 und 2714 der Kombinierten Nomenklatur); 4. Mineralöle im Sinne des Mineralölsteuergesetzes 1995 a) Heizöl
  Extraleicht […] b) Heizöl leicht, mittel, schwer […] c) Flüssiggas […].“
* **§ 2 Abs 1 EnAbgVergG:** „Ein Anspruch auf Vergütung besteht nur für Betriebe, deren Schwerpunkt nachweislich in der Herstellung
  körperlicher Wirtschaftsgüter besteht und soweit sie nicht die in § 1 Abs. 3 genannten Energieträger oder Wärme (Dampf oder
  Warmwasser), die aus den in § 1 Abs. 3 genannten Energieträgern erzeugt wurde, liefern.“
* **§ 2 Abs 2 Z 1 Satz 1 und 3 EnAbgVergG:** „Über Antrag des Vergütungsberechtigten wird je Kalenderjahr (Wirtschftsjahr (Anm.:
  richtig: Wirtschaftsjahr) ) der Betrag vergütet, der den in § 1 genannten Anteil am Nettoproduktionswert übersteigt.“ „Er ist
  spätestens bis zum Ablauf von fünf Jahren ab Vorliegen der Voraussetzungen für die Vergütung zu stellen.“
* **§ 2 Abs 2 Z 2 EnAbgVergG:** „Bei der Berechnung des Vergütungsbetrages gilt entweder die Grenze von 0,5 % des
  Nettoproduktionswertes oder die folgenden Selbstbehalte, wobei der niedrigere Betrag gutgeschrieben wird: a) für elektrische
  Energie nach § 1 Abs. 3 Z 1 0,0005 €/kWh; b) für Erdgas nach § 1 Abs. 3 Z 2 0,00598 €/Normkubikmeter; c) für Kohle nach § 1 Abs. 3
  Z 3 0,15 €/Gigajoule; d) für Heizöl Extraleicht nach § 1 Abs. 3 Z 4 lit. a ( 21 €/1000 Liter; e) für Heizöl leicht, mittel, schwer nach § 1 Abs. 3 Z 4 lit. b 15 €/1000 kg; f) für Flüssiggas nach
  § 1 Abs. 3 Z 4 lit. c 7,5 €/1000 kg. Der Vergütungsbetrag wird abzüglich eines allgemeinen Selbstbehaltes von 400 €
  gutgeschrieben.“
* **§ 2 Abs 2 Z 2 lit b EnAbgVergG, ab 1. Jänner 2027** (`NOR40282529`): „für Erdgas nach § 1 Abs. 3 Z 2 0,5185 €/MWh;“ Nach § 4 ist
  diese Fassung auf Erdgas anzuwenden, das nach § 5 Abs 2 des Erdgasabgabegesetzes in der Fassung ab 2027 versteuert wurde; bis dahin
  versteuertes Erdgas bleibt bei 0,00598 € je Normkubikmeter. Das Modell führt beide Mengen (`normkubikmeter`, `erdgasMWh`).
* **§ 2 Abs 2 Z 3 Satz 1 EnAbgVergG:** „Betriebe, die für das vorangegangene Kalenderjahr (Wirtschaftsjahr) Anspruch auf
  Energieabgabenvergütung haben, können für das auf dieses folgende Kalenderjahr (Wirtschaftsjahr) einen Antrag auf Vorausvergütung
  in der Höhe von 5 % der Vergütungssumme des vorangegangenen Kalenderjahres (Wirtschaftsjahres) stellen.“
* **§ 3 EnAbgVergG:** „Kein Anspruch auf Vergütung besteht: 1. insoweit die in § 1 Abs. 3 genannten Energieträger für die Erzeugung
  von Wärme, Dampf oder Warmwasser verwendet werden, ausgenommen unmittelbar für einen Produktionsprozess; 2. insoweit Anspruch auf
  Vergütung der Erdgasabgabe gemäß § 3 Abs. 2 des Erdgasabgabegesetzes, auf Vergütung der Kohleabgabe gemäß § 3 Abs. 2 des
  Kohleabgabegesetzes oder auf Vergütung der Mineralölsteuer nach dem Mineralölsteuergesetz 1995 besteht oder der Energieträger als
  Treibstoff verwendet wird.“
* **§ 4 Abs 7 EnAbgVergG:** „Die §§ 2 und 3, jeweils in der Fassung des Budgetbegleitgesetzes 2011, BGBl. I Nr. 111/2010, sind
  vorbehaltlich der Genehmigung durch die Europäische Kommission auf Vergütungsanträge anzuwenden, die sich auf einen Zeitraum nach
  dem 31. Dezember 2010 beziehen.“
* **§ 4 Abs 9 Satz 2 EnAbgVergG:** „§ 2 Abs. 2 Z 3 in der Fassung des Bundesgesetzes BGBl. I Nr. 46/2022 ist frühestens auf Anträge
  auf Vorausvergütung für das Kalenderjahr 2022 und abweichende Wirtschaftsjahre, die im Jahr 2022 beginnen oder enden, anwendbar,
  wobei für Anträge auf Vorausvergütung für die Kalenderjahre 2022 bis 2023 und abweichende Wirtschaftsjahre, die in diesen
  Kalenderjahren beginnen oder enden, eine Vorausvergütung in der Höhe von bis zu 25 % der Vergütungssumme des vorangegangenen
  Kalenderjahres (Wirtschaftsjahres) beantragt werden kann.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur "EnAbgVergG §2"` und `"EnAbgVergG"` (Vwgh): je 0 Treffer, die Bezeichnung im RIS lautet „EAVG“; daher eine
Volltextsuche (OGD-Schnittstelle, Volltext der Erkenntnisse des VwGH) nach ‚Energieabgabenvergütung‘. Gelesen im Volltext:

* **VwGH Ro 2016/15/0041, 18. Dezember 2019** (Hotel; Vorabentscheidung des EuGH C-585/17 Dilly's Wellnesshotel): Die Novelle 2011 ist mit
  1. Februar 2011 in Kraft getreten. Ein Dienstleistungsbetrieb kann sich nicht auf das unionsrechtliche Durchführungsverbot berufen
  (Rz 53 des Erkenntnisses). Das Erkenntnis zitiert (Rz 26) VwGH 30. Jänner 2013, 2012/17/0469: Die Regelung sei
  »ausschließlich für Vergütungsanträge, die Zeiträume zwischen dem 1. Februar 2011 und dem 31. Dezember 2013 betreffen, zur Anwendung gelangt«. Siehe
  Spannungen.
* **VwGH Ro 2015/15/0021, 18. Dezember 2019** (Fernheizwerk mit Biomasse): Die Revision des Finanzamts wurde abgewiesen; es war nicht
  rechtswidrig, den Betrieb als einen mit Schwerpunkt in der Herstellung körperlicher Wirtschaftsgüter zu behandeln (Rz 21 des
  Erkenntnisses): Der Dampf ist ein körperliches Wirtschaftsgut, und Wärme gilt nach dem UStG 1994 als körperlich.
* **VwGH Ro 2020/15/0020, 29. Juni 2022** (Siedlungsabfall): Der Betrieb ist kein Produktionsbetrieb: »Die Herstellung von körperlichen
  Wirtschaftsgütern iSd § 2 Abs. 1 EAVG kann nicht nur durch die Schaffung gänzlich neuer Wirtschaftsgüter erfolgen, sondern auch
  darin bestehen, dass durch die Bearbeitung eines Wirtschaftsgutes ein Produkt anderer Marktgängigkeit entsteht« (Rz 13); der
  aufbereitete Abfall wird nicht verkauft, sondern vernichtet oder deponiert (Rz 15).
* **VwGH Ro 2023/15/0013, 26. November 2024** (Tierkörperverwertung, Mischbetrieb): Ein Produktionsunternehmen, dessen Produktion nur
  wirtschaftlich ist, weil für eine vorgelagerte Dienstleistung entsprechend hohe Entgelte geleistet werden, hat seinen Schwerpunkt
  nicht in der Produktion, sondern in der Dienstleistung (Rz 43); eine gewisse Indizwirkung hat die ÖNACE-Einordnung (Rz 37).

## Spannungen

### Die Einschränkung auf Produktionsbetriebe gilt seit 1. Februar 2011, obwohl der Wortlaut an eine „Genehmigung“ anknüpft
**Art:** Höchstgericht

**Wortlaut:** § 4 Abs 7 EnAbgVergG „Die §§ 2 und 3, jeweils in der Fassung des Budgetbegleitgesetzes 2011, BGBl. I Nr. 111/2010, sind
vorbehaltlich der Genehmigung durch die Europäische Kommission auf Vergütungsanträge anzuwenden, die sich auf einen Zeitraum nach
dem 31. Dezember 2010 beziehen.“ (`NOR40243168`)

**Rechtsprechung:** VwGH Ro 2016/15/0041, 18. Dezember 2019: »dass in der Veröffentlichung der Beihilferegelung durch die Kommission die
‚Genehmigung durch die Europäische Kommission‘ im Sinne des § 4 Abs. 7 EAVG zu erblicken ist und daher die Regelung der EAVG-Novelle
2011 - aus der Sicht des nationalen Rechts - mit 1. Februar 2011 in Kraft getreten ist.« (Rz 50)

**Modell:** Das Modell folgt dem VwGH: Die Novelle ist ab 1. Februar 2011 anzuwenden (`genehmigungVwGH`). Wer „Genehmigung“ als förmliche
Genehmigung der Kommission liest, kommt ohne einen Zeitpunkt in `Option Zeitpunkt` zu `none`: Dann bliebe der Anspruch für Betriebe aller
Art bestehen (`spannung_beihilfevorbehalt`: `anspruch none ⟨2012, 6⟩ false = true`, aber `anspruch genehmigungVwGH ⟨2012, 6⟩ false = false`).
Die Fassung des EuGH-Urteils C-585/17 wurde nicht gelesen; das Modell hängt nur an der Entscheidung des VwGH.

**Laufzeit:** Die Entscheidungen, die dem VwGH vorlagen, betreffen Zeiträume von 2011 bis 2013 (so die Genehmigung der Kommission nach
VwGH 2012/17/0469, zitiert in Ro 2016/15/0041 Rz 26) und, in Ro 2020/15/0020, 2011 bis 2014. Dass die Einschränkung auch für Zeiträume
bis 2026 gilt, ist eine Fortschreibung des Modells (Annahme 4), kein Ergebnis der Rechtsprechung; § 4 Abs 7 nennt im Gesetz keinen
Endzeitpunkt.

## Befunde

* **Der Vergütungsbetrag ist niedrig, solange man nur den Abgabenanteil sieht (`verguetung`, `kleine_abgaben_keine_verguetung`):** Nach dem
  Wortlaut wird der niedrigere von zwei Beträgen gutgeschrieben (Lesart `niedrigererVerguetungsbetrag`): die Abgaben abzüglich der
  größeren der beiden Größen, 0,5 % des Nettoproduktionswerts und Summe der Selbstbehalte je Energieträger, danach abzüglich des
  allgemeinen Selbstbehalts von 400 Euro. Ein Betrieb mit wenig Energieeinsatz im Verhältnis zur Wertschöpfung erhält nichts
  (`kleine_abgaben_keine_verguetung`).
* **Eine Höchstgrenze der Vergütung nennt das Gesetz nicht (`verguetung_le_abgaben`):** Die Vergütung kann nie mehr als die entrichteten
  Abgaben betragen; mehr steht im Wortlaut nicht (eine feste „Höchstgrenze“ in Euro kennt das Gesetz nicht; es kennt die
  Regel vom „niedrigeren Betrag“ und den allgemeinen Selbstbehalt).
* **Die Antragsfrist beträgt fünf Jahre ab Vorliegen der Voraussetzungen (`antragRechtzeitig`):** anders als bei den Vergütungen nach
  ElAbgG und ErdgasAbgG (Ablauf des folgenden Kalenderjahrs, `Gemeinsam.antragRechtzeitig`).
* **Wer Energieträger weiterliefert, hat insoweit keinen Anspruch (§ 2 Abs 1 letzter Halbsatz):** „soweit“, daher Teilausschluss; das
  Modell erhält die bereits um die gelieferten Mengen bereinigten Abgaben und Verbräuche.
* **Mehr Abgaben verringern die Vergütung nie (`verguetung_monoton`):** Mehr entrichtete Abgaben können den Betrag nur
  gleich lassen oder erhöhen, nie verringern.

**Annahme 1 (Lesart des „niedrigeren Betrags“):** Das Modell liest „wobei der niedrigere Betrag gutgeschrieben wird“ als den niedrigeren
der beiden Vergütungsbeträge (Parameter `Lesart.niedrigererVerguetungsbetrag`: Abzug = größerer der beiden Beträge); die andere
Lesart (der niedrigere der beiden Selbstbehaltsbeträge wird abgezogen) ist als `Lesart.niedrigererSelbstbehalt` modelliert, damit der
Unterschied sichtbar ist (`lesarten_unterscheiden_sich`). Rechtsprechung dazu fand die Volltextsuche nicht.

**Annahme 2 (Vorliegen der Voraussetzungen):** Die Fünfjahresfrist läuft „ab Vorliegen der Voraussetzungen“; das Modell nimmt den Ablauf
des Kalenderjahres (Wirtschaftsjahres) als diesen Zeitpunkt, `antragsjahr ≤ jahr + 5`.

**Annahme 3 (Nettoproduktionswert):** Der Unterschiedsbetrag der Umsätze (ohne die Besonderheiten des § 1 Abs 2) wird als Differenz in Cent
berechnet; ein negativer Unterschiedsbetrag wird als 0 gerechnet (das Gesetz sagt dazu nichts; die Abgaben können ohnehin nicht über
den entrichteten Betrag hinaus vergütet werden).

**Annahme 4 (Laufzeit der Einschränkung auf Produktionsbetriebe):** Das Modell wendet die Einschränkung des § 2 Abs 1 für jeden
Zeitraum nach dem 31. Jänner 2011 an (`genehmigungVwGH`, `dienstleister_ab_2011_ohne_anspruch`), auch für die Jahre 2014 bis 2026;
die Rechtsprechung beschreibt nur Zeiträume bis 2013 (2014 in Ro 2020/15/0020). Siehe Spannungen, Laufzeit.

## Nicht modelliert

* Die Berechnung der Umsätze nach § 1 Abs 1 Z 1 und 2 UStG 1994, § 1 Abs 2 (Auslandsumsätze, Gestellung von Arbeitskräften).
* Die Einordnung als Betrieb mit Schwerpunkt in der Herstellung körperlicher Wirtschaftsgüter (Tatfrage: Verkehrsauffassung, Sicht des
  Abnehmers, Indizwirkung der ÖNACE-Einordnung); das Modell nimmt sie als Eingabe (`schwerpunktHerstellung`).
* Den Teilausschluss („soweit“) bei Lieferung von Energieträgern oder Wärme; § 2 Abs 3 (Wärmebezug für Produktionsprozesse); die
  Mineralöle im Einzelnen (der RIS-Text zu lit d ist verstümmelt: „lit. a ( 21 €/1000 Liter“ ohne schließende Klammer; das Modell
  liest 21 Euro je 1000 Liter); die Zuständigkeit (§ 2 Abs 4).
* Die Fassungen für Zeiträume vor 2011, die §§ 4 Abs 5, 6 (Sonderregeln 2002 und 2003).
* Die Vorausvergütung nur als Höchstbetrag; Verrechnung mit der Jahresvergütung (§ 2 Abs 2 Z 3 letzter Satz) nicht.
* Die Erdgas betreffenden Regelungen in der Fassung BGBl. I Nr. 136/2017 (Anm. 1 zu § 4: „bleiben vorerst anwendbar“, vgl.
  BGBl. II Nr. 440/2019): Das Modell verwendet den Selbstbehalt 0,00598 Euro je Normkubikmeter, der in beiden Fassungen gleich lautet.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 1 bis 4 EnAbgVergG, VwGH Ro 2016/15/0041, Ro 2015/15/0021, Ro 2020/15/0020, Ro 2023/15/0013, EuGH C-585/17 | `verguetung_le_abgaben`, `verguetung_monoton`, `kleine_abgaben_keine_verguetung`, `verguetung_wortlaut_le_andere`, `lesarten_unterscheiden_sich`, `kleiner_betrieb_nichts`, `spannung_beihilfevorbehalt`, `dienstleister_ab_2011_ohne_anspruch`, `frist_laenger_als_gemeinsam`, `voraus_fuenffach`

namespace AustrianLawLean.EnAbgVergG.Verguetung

open Energieabgaben.Gemeinsam

/-! ## Mengen und Selbstbehalte (§ 2 Abs 2 Z 2) -/

/-- Eurobetrag in Millicent (1 Euro sind 100 000 Millicent). -/
def euro (n : Nat) : Nat := n * 100000

/-- Der Verbrauch an den Energieträgern des § 1 Abs 3 im Jahr (jeweils in der Einheit des Selbstbehalts nach § 2 Abs 2 Z 2). -/
structure Verbrauch where
  /-- Elektrische Energie in kWh (lit a: 0,0005 Euro je kWh). -/
  kwh : Nat
  /-- Nach § 5 ErdgasAbgG in der Fassung bis 2026 versteuertes Erdgas in Normkubikmetern (lit b alt: 0,00598 Euro je Normkubikmeter). -/
  normkubikmeter : Nat
  /-- Nach § 5 ErdgasAbgG in der Fassung ab 2027 versteuertes Erdgas in MWh (lit b neu: 0,5185 Euro je MWh; § 4 EnAbgVergG). -/
  erdgasMWh : Nat
  /-- Kohle in Gigajoule (lit c: 0,15 Euro je Gigajoule). -/
  kohleGigajoule : Nat
  /-- Heizöl Extraleicht in Litern (lit d: 21 Euro je 1000 Liter). -/
  heizoelExtraleichtLiter : Nat
  /-- Heizöl leicht, mittel, schwer in kg (lit e: 15 Euro je 1000 kg). -/
  heizoelSchwerKg : Nat
  /-- Flüssiggas in kg (lit f: 7,5 Euro je 1000 kg). -/
  fluessiggasKg : Nat
  deriving DecidableEq, Repr

/-- Kein Verbrauch. -/
def Verbrauch.keiner : Verbrauch := ⟨0, 0, 0, 0, 0, 0, 0⟩

/-- § 2 Abs 2 Z 2 lit a bis f: die Summe der Selbstbehalte in Millicent (0,0005 Euro sind 50, 0,00598 Euro 598, 0,5185 Euro je MWh 51 850, 0,15 Euro 15 000,
    21 Euro je 1000 l 2 100 je 1000 l, also 2 100 Millicent je Liter, 15 Euro je 1000 kg 1 500 je kg, 7,5 Euro je 1000 kg 750 Millicent je kg). -/
def selbstbehaltSumme (v : Verbrauch) : Nat :=
  v.kwh * 50 + v.normkubikmeter * 598 + v.erdgasMWh * 51850 + v.kohleGigajoule * 15000 + v.heizoelExtraleichtLiter * 2100 + v.heizoelSchwerKg * 1500 +
    v.fluessiggasKg * 750

/-- § 2 Abs 2 Z 2 letzter Satz: der allgemeine Selbstbehalt von 400 Euro. -/
def allgemeinerSelbstbehalt : Nat := euro 400

/-! ## Nettoproduktionswert und Grenze (§ 1 Abs 1) -/

/-- Der Nettoproduktionswert in Cent: Unterschiedsbetrag der Umsätze (`umsaetzeCent`) und der an das Unternehmen erbrachten Umsätze
    (`vorleistungenCent`); negativ gibt 0 (Annahme 3 im Kopf). -/
def nettoproduktionswert (umsaetzeCent vorleistungenCent : Nat) : Nat := umsaetzeCent - vorleistungenCent

/-- § 1 Abs 1: 0,5 % des Nettoproduktionswerts in Millicent. Bei einem Nettoproduktionswert von `n` Cent sind 0,5 % genau `n * 5` Millicent
    (`n / 200` Cent, mal 1 000), also ohne Rundung. -/
def grenze (npwCent : Nat) : Nat := npwCent * 5

/-! ## Der Vergütungsbetrag (§ 2 Abs 2 Z 2) -/

/-- Zwei Lesarten von „wobei der niedrigere Betrag gutgeschrieben wird“ (Annahme 1 im Kopf). -/
inductive Lesart where
  /-- Der niedrigere der beiden Vergütungsbeträge wird gutgeschrieben (Abzug = der größere der beiden Beträge). Wortlaut: „Betrag
      gutgeschrieben“. -/
  | niedrigererVerguetungsbetrag
  /-- Der niedrigere der beiden Beträge (Grenze oder Selbstbehalte) wird abgezogen (Abzug = der kleinere). -/
  | niedrigererSelbstbehalt
  deriving DecidableEq, Repr

/-- Der Abzug von den entrichteten Abgaben nach der Lesart `l`: Grenze 0,5 % NPW gegen Summe der Selbstbehalte. -/
def abzug (l : Lesart) (npwCent : Nat) (v : Verbrauch) : Nat :=
  match l with
  | .niedrigererVerguetungsbetrag => max (grenze npwCent) (selbstbehaltSumme v)
  | .niedrigererSelbstbehalt => min (grenze npwCent) (selbstbehaltSumme v)

/-- § 1 Abs 1 und § 2 Abs 2 Z 2: der Vergütungsbetrag in Millicent, wenn der Betrieb anspruchsberechtigt ist: entrichtete Abgaben
    (`abgaben`, bereinigt um Ausschlüsse nach § 3) abzüglich des Abzugs (nicht unter 0) und abzüglich des allgemeinen Selbstbehalts von
    400 Euro (nicht unter 0). -/
def verguetung (l : Lesart) (abgaben : Nat) (npwCent : Nat) (v : Verbrauch) : Nat :=
  (abgaben - abzug l npwCent v) - allgemeinerSelbstbehalt

/-- Der Vergütungsbetrag auf Cent gerundet (§ 204 BAO, kaufmännisch, auf die Summe; der Bescheid weist ihn in einer Summe aus). -/
def verguetungCent (l : Lesart) (abgaben : Nat) (npwCent : Nat) (v : Verbrauch) : Nat :=
  inCentGerundet (verguetung l abgaben npwCent v)

/-! ## Anspruch (§ 2 Abs 1, § 3, § 4 Abs 7) -/

/-- Die Verwendung der Energieträger, soweit § 3 daran anknüpft. -/
inductive Verwendung where
  /-- Für den Produktionsprozess unmittelbar (auch Wärme, die unmittelbar dafür erzeugt wird). -/
  | produktionsprozess
  /-- Zur Erzeugung von Wärme, Dampf oder Warmwasser, nicht unmittelbar für einen Produktionsprozess (§ 3 Z 1). -/
  | waermeerzeugung
  /-- Als Treibstoff (§ 3 Z 2). -/
  | treibstoff
  /-- Soweit ein Anspruch auf Vergütung nach ErdgasAbgG, KohleAbgG oder Mineralölsteuergesetz besteht (§ 3 Z 2). -/
  | anderweitigVerguetet
  deriving DecidableEq, Repr

/-- § 3: Ein Anspruch auf Vergütung besteht nicht für diese Verwendungen; nur der Produktionsprozess bleibt. -/
def verguetungsfaehig : Verwendung → Bool
  | .produktionsprozess => true
  | _ => false

/-- Ab wann die Einschränkung auf Produktionsbetriebe nach § 4 Abs 7 gilt: der Zeitpunkt der „Genehmigung“ durch die Kommission
    (`none`: keine förmliche Genehmigung). -/
def novelleInKraft (genehmigung : Option Zeitpunkt) (z : Zeitpunkt) : Bool :=
  match genehmigung with
  | none => false
  | some g => z.nichtVor g.jahr g.monat

/-- Die Lesart des VwGH (Ro 2016/15/0041): Veröffentlichung der Beihilferegelung durch die Kommission, Inkrafttreten 1. Februar 2011.
    Das Modell schreibt die Wirkung für alle späteren Zeiträume fort (Annahme 4 im Kopf; der VwGH nennt Zeiträume bis 2013). -/
def genehmigungVwGH : Option Zeitpunkt := some ⟨2011, 2⟩

/-- § 2 Abs 1 mit § 4 Abs 7: Der Betrieb hat Anspruch, wenn sein Schwerpunkt in der Herstellung körperlicher Wirtschaftsgüter liegt, oder
    solange die Einschränkung nicht in Kraft ist (dann haben auch andere Betriebe Anspruch, wie vor der Novelle 2011). `z` ist der
    Zeitraum der Vergütung. -/
def anspruch (genehmigung : Option Zeitpunkt) (z : Zeitpunkt) (schwerpunktHerstellung : Bool) : Bool :=
  schwerpunktHerstellung || !novelleInKraft genehmigung z

/-! ## Fristen und Vorausvergütung (§ 2 Abs 2 Z 1 und 3, § 4 Abs 9) -/

/-- § 2 Abs 2 Z 1 Satz 3: Der Antrag ist spätestens bis zum Ablauf von fünf Jahren ab Vorliegen der Voraussetzungen zu stellen
    (Annahme 2: ab dem Ablauf des Jahres `jahr`, also bis zum Ende des Jahres `jahr + 5`). -/
def antragRechtzeitig (jahr antragsjahr : Nat) : Bool := decide (antragsjahr ≤ jahr + 5)

/-- § 2 Abs 2 Z 3 mit § 4 Abs 9 Satz 2: der Höchstbetrag der Vorausvergütung in Millicent bei einer Vergütungssumme des Vorjahres von
    `vorjahrCent` Cent: 5 % (`vorjahrCent * 50` Millicent), für Anträge für die Jahre 2022 und 2023 bis zu 25 % (`vorjahrCent * 250`). -/
def vorausverguetungHoechst (antragsfuerJahr vorjahrCent : Nat) : Nat :=
  if antragsfuerJahr = 2022 ∨ antragsfuerJahr = 2023 then vorjahrCent * 250 else vorjahrCent * 50

/-! ## Beispiele (jeder Ausgang) -/

/-- Eingaben eines fiktiven Betriebs: 2 000 000 kWh Strom, sonst nichts. -/
def beispielBetrieb : Verbrauch := { Verbrauch.keiner with kwh := 2000000 }

/-- Die Selbstbehalte: 2 000 000 kWh sind 1 000 Euro (100 000 000 Millicent); je Einheit der übrigen Träger. -/
example :
    selbstbehaltSumme beispielBetrieb = euro 1000 ∧
    selbstbehaltSumme { Verbrauch.keiner with normkubikmeter := 1000 } = 598000 ∧
    selbstbehaltSumme { Verbrauch.keiner with erdgasMWh := 100 } = 5185000 ∧
    selbstbehaltSumme { Verbrauch.keiner with kohleGigajoule := 100 } = euro 15 ∧
    selbstbehaltSumme { Verbrauch.keiner with heizoelExtraleichtLiter := 1000 } = euro 21 ∧
    selbstbehaltSumme { Verbrauch.keiner with heizoelSchwerKg := 1000 } = euro 15 ∧
    selbstbehaltSumme { Verbrauch.keiner with fluessiggasKg := 1000 } = 750000 := by
  decide

/-- Der Vergütungsbetrag in beiden Lesarten (Beispiel: Abgaben 30 000 Euro, Verbrauch `beispielBetrieb`): Bei einem Nettoproduktionswert
    von 2 000 000 Euro (Grenze 10 000 Euro, größer als der Selbstbehalt 1 000 Euro) sind es 19 600 Euro (20 000 Euro abzüglich 400
    Euro) beim niedrigeren Vergütungsbetrag, bei einem Nettoproduktionswert von 100 000 Euro (Grenze 500 Euro) 28 600 Euro. -/
example :
    verguetungCent .niedrigererVerguetungsbetrag (euro 30000) (2000000 * 100) beispielBetrieb = 1960000 ∧
    verguetungCent .niedrigererVerguetungsbetrag (euro 30000) (100000 * 100) beispielBetrieb = 2860000 ∧
    verguetungCent .niedrigererSelbstbehalt (euro 30000) (2000000 * 100) beispielBetrieb = 2860000 := by
  decide

/-- Der Nettoproduktionswert: Unterschiedsbetrag; negativ gibt 0. -/
example : nettoproduktionswert 500 200 = 300 ∧ nettoproduktionswert 200 500 = 0 := by decide

/-- Die Verwendungen: nur der Produktionsprozess ist vergütungsfähig. -/
example :
    verguetungsfaehig .produktionsprozess = true ∧ verguetungsfaehig .waermeerzeugung = false ∧
    verguetungsfaehig .treibstoff = false ∧ verguetungsfaehig .anderweitigVerguetet = false := by
  decide

/-- Der Anspruch: mit Schwerpunkt Herstellung immer; ohne Schwerpunkt nur vor dem 1. Februar 2011 (nach VwGH). -/
example :
    anspruch genehmigungVwGH ⟨2011, 1⟩ false = true ∧ anspruch genehmigungVwGH ⟨2011, 2⟩ false = false ∧
    anspruch genehmigungVwGH ⟨2026, 12⟩ true = true := by
  decide

/-- Die Frist: Voraussetzungen 2026, Antrag bis Ende 2031 rechtzeitig, 2032 verspätet. -/
example : antragRechtzeitig 2026 2031 = true ∧ antragRechtzeitig 2026 2032 = false := by decide

/-- Die Vorausvergütung: 5 % für Anträge ab 2024, bis zu 25 % für 2022 und 2023 (bei 10 000 Euro Vorjahresvergütung 500 Euro oder
    2 500 Euro). -/
example :
    vorausverguetungHoechst 2026 (10000 * 100) = euro 500 ∧ vorausverguetungHoechst 2022 (10000 * 100) = euro 2500 ∧
    vorausverguetungHoechst 2023 (10000 * 100) = euro 2500 ∧ vorausverguetungHoechst 2024 (10000 * 100) = euro 500 := by
  decide

/-! ## Sätze -/

/-- Befund: Die Vergütung ist nie größer als die entrichteten Abgaben (der Gesetzeswortlaut nennt keine feste Obergrenze, die
    Struktur der Rechnung ergibt sie). -/
theorem verguetung_le_abgaben (l : Lesart) (abgaben : Nat) (npwCent : Nat) (v : Verbrauch) :
    (verguetung l abgaben npwCent v : Nat) ≤ abgaben := by
  unfold verguetung allgemeinerSelbstbehalt euro
  omega

/-- Befund: Mehr entrichtete Abgaben können den Vergütungsbetrag nicht verringern. -/
theorem verguetung_monoton (l : Lesart) {a b : Nat} (npwCent : Nat) (v : Verbrauch) (h : a ≤ b) :
    (verguetung l a npwCent v : Nat) ≤ verguetung l b npwCent v := by
  unfold verguetung allgemeinerSelbstbehalt euro
  omega

/-- Befund: Sind die entrichteten Abgaben nicht größer als der Abzug und der allgemeine Selbstbehalt zusammen, gibt es nichts: etwa ein
    Betrieb, dessen Abgaben unter 400 Euro (plus Abzug) liegen. -/
theorem kleine_abgaben_keine_verguetung (l : Lesart) (abgaben : Nat) (npwCent : Nat) (v : Verbrauch)
    (h : abgaben ≤ (abzug l npwCent v : Nat) + (allgemeinerSelbstbehalt : Nat)) : (verguetung l abgaben npwCent v : Nat) = 0 := by
  simp only [verguetung, allgemeinerSelbstbehalt, euro] at h ⊢
  omega

/-- Befund: Die Lesart des niedrigeren Vergütungsbetrags ergibt nie mehr als die andere (`niedrigererSelbstbehalt`). -/
theorem verguetung_wortlaut_le_andere (abgaben : Nat) (npwCent : Nat) (v : Verbrauch) :
    (verguetung .niedrigererVerguetungsbetrag abgaben npwCent v : Nat) ≤ verguetung .niedrigererSelbstbehalt abgaben npwCent v := by
  simp only [verguetung, abzug, allgemeinerSelbstbehalt, euro]
  omega

/-- Befund: Die beiden Lesarten unterscheiden sich schon an einem einfachen Betrieb (19 600 Euro gegen 28 600 Euro in Cent
    1 960 000 gegen 2 860 000). (Definitionssatz, ausgewiesen: wertet die Definition aus, die Aussage steckt im Wortlaut und in der Definition.) -/
theorem lesarten_unterscheiden_sich :
    verguetungCent .niedrigererVerguetungsbetrag (euro 30000) (2000000 * 100) beispielBetrieb ≠
      verguetungCent .niedrigererSelbstbehalt (euro 30000) (2000000 * 100) beispielBetrieb := by
  decide

/-- Befund: Die Rechnung ist nicht schon deshalb positiv, weil Abgaben angefallen sind; bei kleinem Verbrauch bleibt der Betrag unter
    dem allgemeinen Selbstbehalt von 400 Euro null (200 Euro Abgaben, 20 000 kWh). (Definitionssatz, ausgewiesen: wertet die Definition aus, die Aussage steckt im Wortlaut und in der Definition.) -/
theorem kleiner_betrieb_nichts :
    verguetung .niedrigererVerguetungsbetrag (euro 200) (100000 * 100) { Verbrauch.keiner with kwh := 20000 } = 0 := by
  decide

/-- Befund (Spannung): Ohne Zeitpunkt der „Genehmigung“ bliebe der Anspruch für Betriebe aller Art bestehen, nach dem VwGH (1. Februar
    2011) nicht; für Betriebe mit Schwerpunkt Herstellung ändert sich nichts. (Definitionssatz, ausgewiesen: wertet die Definition aus, die Aussage steckt im Wortlaut und in der Definition.) -/
theorem spannung_beihilfevorbehalt :
    anspruch none ⟨2012, 6⟩ false = true ∧ anspruch genehmigungVwGH ⟨2012, 6⟩ false = false ∧
    anspruch none ⟨2012, 6⟩ true = true ∧ anspruch genehmigungVwGH ⟨2012, 6⟩ true = true := by
  decide

/-- Der Anspruch ändert sich im Zeitablauf nicht zugunsten von Dienstleistern: Nach dem Zeitpunkt der Genehmigung gilt die Einschränkung
    für jeden späteren Zeitraum. Das ist eine Fortschreibung des Modells (Annahme 4 im Kopf): Der VwGH beschreibt die Genehmigung nur
    für Zeiträume von 2011 bis 2013 (2014). (Definitionssatz, ausgewiesen: wertet die Definition aus, die Aussage steckt im Wortlaut und in der Definition.) -/
theorem dienstleister_ab_2011_ohne_anspruch (z : Zeitpunkt) (h : 2011 * 12 + 2 ≤ z.jahr * 12 + z.monat) :
    anspruch genehmigungVwGH z false = false := by
  unfold anspruch novelleInKraft genehmigungVwGH Zeitpunkt.nichtVor Zeitpunkt.index
  have : decide (2011 * 12 + 2 ≤ z.jahr * 12 + z.monat) = true := by simp; omega
  simp [this]

/-- Die Frist von fünf Jahren ist länger als die Frist des ElAbgG und ErdgasAbgG: Diese endet mit dem Ablauf des Folgejahrs,
    an einem freien Tag spätestens Anfang des zweiten Folgejahrs (`Energieabgaben.Gemeinsam.antragEnde`, nach Tagen gerechnet).
    Hier ist jedes Antragsjahr bis zum zweiten Folgejahr rechtzeitig. (Definitionssatz, ausgewiesen: wertet die Definition aus,
    die Aussage steckt im Wortlaut und in der Definition.) -/
theorem frist_laenger_als_gemeinsam (jahr antragsjahr : Nat) (h : antragsjahr ≤ jahr + 2) :
    antragRechtzeitig jahr antragsjahr = true := by
  unfold antragRechtzeitig
  simp
  omega

/-- Die Vorausvergütung beträgt für 2022 und 2023 das Fünffache des Satzes ab 2024 (25 % statt 5 %). (Definitionssatz, ausgewiesen: wertet die Definition aus, die Aussage steckt im Wortlaut und in der Definition.) -/
theorem voraus_fuenffach (vorjahrCent : Nat) :
    (vorausverguetungHoechst 2022 vorjahrCent : Nat) = 5 * vorausverguetungHoechst 2024 vorjahrCent := by
  unfold vorausverguetungHoechst
  simp
  omega

end AustrianLawLean.EnAbgVergG.Verguetung
