import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.KOVG.Leistungsbetrag

/-!
# Beginn, Änderung, Rückersatz, Anspruchsübergang, Ruhen und Auszahlung (§§ 51 bis 55b, 61, 66 KOVG 1957)

Fassung: RIS, geltende Fassung am 26. Dezember 2026. Kriegsopferversorgungsgesetz 1957 (KOVG), BGBl. Nr. 152/1957,
Gesetzesnummer 10008166: § 51 (`NOR40067155`) und § 52 (`NOR40067157`, beide seit 1. 7. 2005), § 53 (`NOR40035576`, seit
1. 1. 2003), § 54 (`NOR12113145`, seit 1. 1. 1998), § 54a (`NOR40035577`, seit 1. 1. 2003), § 55 (`NOR12109885`), § 55b
(`NOR12109887`), § 55c (`NOR12109888`) und § 61 (`NOR12109889`, seit 1. 7. 1994), § 55a (`NOR40019714`, seit 1. 1. 2002),
§ 66 (`NOR12113147`, seit 1. 1. 1998). Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

Zitate:
* **§ 51 Abs 2 Satz 2 KOVG:** „Wenn der Anspruch erst nach Ablauf eines Jahres nach diesem Sterbetag geltend gemacht wird,
  tritt die Fälligkeit frühestens mit dem auf die Antragstellung folgenden Monat ein.“
* **§ 52 Abs 3 Satz 1 KOVG:** „Die Einstellung oder Neubemessung einer Beschädigtenrente oder Hinterbliebenenrente wird mit
  dem auf die maßgebende Veränderung folgenden Monate wirksam.“
* **§ 52 Abs 4 Satz 1 KOVG:** „Hat der Beschädigte seit mindestens 10 Jahren auf Grund eines rechtskräftigen Bescheides
  einen ununterbrochenen Anspruch auf Beschädigtenrente, ist die Herabsetzung der für die Höhe dieser Beschädigtenrente
  maßgebenden Minderung der Erwerbsfähigkeit (§§ 7, 8) nicht mehr zulässig.“
* **§ 54 Abs 1 Satz 3 KOVG:** „Trifft den Empfänger an der Ungebührlichkeit der Leistung kein Verschulden und ist die
  Leistung von diesem in gutem Glauben empfangen worden, so tritt keine Verpflichtung zum Rückersatz ein.“
* **§ 66 Abs 2 Satz 1 KOVG:** „Ist der Fälligkeitstag ein Samstag, Sonntag, Feiertag oder der Karfreitag, so ist am
  vorhergehenden Werktag auszuzahlen.“

## Geltungsbeginn

§§ 51 und 52 seit 1. 7. 2005 (§ 115 Abs 10), davor `none`; § 53 seit 1. 1. 2003; § 54 seit 1. 1. 1998; § 66 seit 1. 1. 1998.
Die Übergangsregeln alter Novellen zu § 54 und § 55 betreffen Fälle vor diesen Tagen. § 113j Abs 1 Z 3 seit 1. 2. 2017. Der
Auszahlungstag wird für Jahre ab 2001 gerechnet.

## Rechtsprechung

* VwGH 89/09/0115, 22. 2. 1990: Ein Antrag auf Rentengewährung wirkt nicht zurück, soweit das Gesetz es nicht ausdrücklich
  anordnet.
* VwGH 92/09/0117, 29. 9. 1992: Vom Rückersatz befreit nur, wenn beide Voraussetzungen (kein Verschulden, gutgläubiger
  Empfang) gegeben sind; die Verletzung der Anzeigepflicht nach § 53 ist bereits ein Verschulden.

## Befunde

* **Wer die Hinterbliebenenrente binnen eines Jahres nach dem Todestag beantragt, erhält sie ab dem Folgemonat des
  Todestags, wer später beantragt, erst ab dem Folgemonat des Antrags (`spaeter_antrag`).**
* **Eine einkommensabhängige Neubemessung gibt es seit 1. 2. 2017 nicht mehr (`keine_einkommensneubemessung`); der
  Ausgleich des § 52 Abs 2 greift dann nicht.**
* **Vor einem Wochenende oder Feiertag wird früher gezahlt; am 1. Jänner zählt der Werktag vor dem 31. Dezember
  (`kovg_auszahlung_beispiele`).**

**Annahmen:** (1) Fälligkeit und Wirksamkeit werden als erster Tag des Monats angegeben. (2) Ob der Antrag nach Ablauf eines
Jahres kommt, wird nach § 33 Abs 2 AVG und Art 5 EuFrÜb gerechnet; gehen die beiden Regeln auseinander, ist das Ergebnis
`offen`. (3) § 54 Abs 1 ‚für einen Zeitraum von drei Jahren, gerechnet vom Ersten des Monates an‘ wird als die drei Jahre
vor diesem Tag gelesen; Leistungen ab diesem Tag sind `offen`. (4) § 55b Abs 1: ‚um je 10 vH dieses Anspruches‘ mindert die
50 vH für jeden weiteren Angehörigen. (5) Beim vorhergehenden Werktag ist offen, ob ein Samstag zählt; das Modell gibt dann
beide Tage (`Ende`). Ob der Karfreitag selbst als Werktag gilt, ist nicht offen geführt: Er wird als Tag behandelt, an dem
nicht ausgezahlt wird, weil § 66 Abs 2 ihn nennt (Lesart). (6) Die Neubemessung nach § 52 Abs 3 Z 4 und 5 endet mit § 113j
Abs 1 Z 3.

## Nicht modelliert

* § 62 (Ablehnung oder Einstellung bei verweigerter Untersuchung oder Angaben, ohne Nachzahlung), § 64a (Zusammentreffen
  mehrerer Ansprüche nach dem KOVG), § 109 (Sonderzahlungen am 1. Mai und 1. Oktober).
* § 52 Abs 1 (unbefristete Zuerkennung, Bescheide vor 1954), Abs 2 Satz 2 (Glaubhaftmachung).
* § 53 Satz 2 (Schadenersatz aus der Unterlassung), § 54 Abs 2 bis 4 (Aufrechnung, Stundung, Raten, Härte).
* § 54a (Übergang von Pensionsansprüchen), § 55 (Pfändung: Exekutionsordnung; Abtretung mit Zustimmungsfiktion), § 55a
  (Übergang von Schadenersatzansprüchen), § 55b Abs 3 und 4, § 55c (Sozialhilfe).
* § 61 Abs 2 (Unterbringung nach § 21 Abs 1 StGB: Umfang wie § 55b) und die Ausfolgung an Angehörige.
* § 66 Abs 2 Satz 3 und Abs 3 (Krankengeld wöchentlich, Auslandsüberweisung).

@nicht-modelliert 10008166/p52/abs1: Unbefristete Zuerkennung; Altfälle vor 1954.
@nicht-modelliert 10008166/p53/t1/satz2: Ersatzpflicht für den Schaden; Schadensrecht.
@nicht-modelliert 10008166/p54/abs2: Aufrechnung, Stundung, Raten: Verwaltungsvollzug mit Ermessen.
@nicht-modelliert 10008166/p54/abs3: Bescheidform.
@nicht-modelliert 10008166/p54/abs4: Ermessen (besondere Härte, Verhältnis der Kosten).
@nicht-modelliert 10008166/p52/abs2/satz2: Glaubhaftmachung, Verfahren.
@nicht-modelliert 10008166/p61/abs2: Unterbringung nach § 21 Abs 1 StGB, Umfang wie § 55b; Ausfolgung an Angehörige.
@nicht-modelliert 10008166/p66/abs2/satz3: Krankengeld wöchentlich.
@nicht-modelliert 10008166/p66/abs3: Auslandsüberweisung.
@nicht-modelliert 10008166/p54a: Übergang von Ansprüchen gegen die Sozialversicherung; Verfahren der Träger.
@nicht-modelliert 10008166/p55: Pfändung nach der Exekutionsordnung, Abtretung mit Zustimmung.
@nicht-modelliert 10008166/p55a: Übergang von Schadenersatzansprüchen; Haftungsrecht.
@nicht-modelliert 10008166/p55c: Ersatz an den Sozialhilfeträger.
@nicht-modelliert 10008166/p55b/abs3: Anrechnung zu viel geleisteter Beträge.
@nicht-modelliert 10008166/p55b/abs4: Vorrang der Ansprüche gegen Sozialversicherungsträger.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 51 bis 55b, 61, 66 KOVG, VwGH 89/09/0115 | `spaeter_antrag`, `kovg_rueckersatz_grenzen`, `kovg_auszahlung_beispiele`, `kovg_zahlung_bis_monatsende`

namespace AustrianLawLean.KOVG.Leistungsbeginn

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende
open AustrianLawLean.KOVG.Leistungsbetrag (zeitpunkt)

/-- Der erste Tag des Monats. -/
def ersterDesMonats (d : Datum) : Datum := ⟨d.jahr, d.monat, 1⟩

/-- Der erste Tag des folgenden Monats. -/
def folgemonat (d : Datum) : Datum := Datum.plusMonate (ersterDesMonats d) 1

/-- `folgemonat` auch über den Jahreswechsel. -/
theorem folgemonat_beispiele :
    folgemonat ⟨2025, 12, 31⟩ = ⟨2026, 1, 1⟩ ∧ folgemonat ⟨2026, 3, 1⟩ = ⟨2026, 4, 1⟩ := by decide

/-- § 51 Abs 1 KOVG: Beschädigtenrenten, Zuschüsse, Zulagen und Pauschale ab dem Folgemonat der Geltendmachung.
@key 10008166/p51/abs1/satz1 -/
def faelligBeschaedigt (stichtag antrag : Datum) : Option Datum :=
  if Datum.lt stichtag ⟨2005, 7, 1⟩ then none else some (folgemonat antrag)

/-- § 51 Abs 1 Satz 2 KOVG: Die Schwerstbeschädigtenzulage ab dem Monat, in dem die Voraussetzungen erfüllt sind.
@key 10008166/p51/abs1/satz2 -/
def faelligSchwerstzulage (stichtag voraussetzungen : Datum) : Option Datum :=
  if Datum.lt stichtag ⟨2005, 7, 1⟩ then none else some (ersterDesMonats voraussetzungen)

/-- § 51 Abs 3 KOVG (ausgewiesene Identität): Krankengeld, Sterbevierteljahr und Sterbegeld werden mit Erfüllung der
Voraussetzungen fällig.
@key 10008166/p51/abs3 -/
def faelligSofort (voraussetzungen : Datum) : Datum := voraussetzungen

/-- § 51 Abs 1 und 3: Folgemonat, Monat der Erfüllung, Tag der Erfüllung. -/
theorem kovg_faellig_beispiele :
    faelligBeschaedigt ⟨2026, 3, 1⟩ ⟨2026, 3, 1⟩ = some ⟨2026, 4, 1⟩ ∧
    faelligSchwerstzulage ⟨2026, 3, 1⟩ ⟨2026, 3, 15⟩ = some ⟨2026, 3, 1⟩ ∧
    faelligSofort ⟨2026, 3, 15⟩ = ⟨2026, 3, 15⟩ ∧ faelligBeschaedigt ⟨2005, 6, 30⟩ ⟨2005, 6, 1⟩ = none := by decide

/-- § 51 Abs 2: der Beginn der Hinterbliebenenrente. -/
inductive Beginn where
  | ab (tag : Datum)
  /-- Ob das Jahr versäumt ist, hängt von der offenen Verschiebung ab: `frueh` bei Rechtzeitigkeit, `spaet` bei Versäumung. -/
  | offen (frueh spaet : Datum)
  deriving DecidableEq, Repr

/-- § 51 Abs 2 KOVG: Fälligkeit der Hinterbliebenenrente, der Zulage nach § 35a und der Zuschüsse nach § 46b. Antrag bis zum
Ablauf eines Jahres nach dem Sterbetag: Folgemonat des Sterbetags, sonst Folgemonat des Antrags. Berührt das Jahr die Zeit
vom 22. 3. bis 30. 4. 2020 und kommt der Antrag bis zu 43 Tage nach dem Jahr, ist es `offen` (§ 2 Abs 1 Z 1 COVID-19-VwBG,
`NOR40222503`, nimmt diese Zeit aus Fristen für verfahrenseinleitende Anträge aus; ob das Jahr des § 51 Abs 2 eine solche
Frist ist, ist offen). `none` vor dem 1. 7. 2005 und bei einem Antrag vor dem Sterbetag.
@key 10008166/p51/abs2 -/
def beginnHinterbliebene (sterbetag antrag : Datum) : Option Beginn :=
  if Datum.lt sterbetag ⟨2005, 7, 1⟩ || Datum.lt antrag sterbetag then none
  else
    let ende := Datum.plusJahre sterbetag 1
    let gehemmt := Datum.le sterbetag ⟨2020, 4, 30⟩ && Datum.le ⟨2020, 3, 22⟩ ende && Datum.le antrag (Datum.plusTage ende 43)
    some (match rechtzeitigAvgOderArt5 ende antrag with
      | .ja => .ab (folgemonat sterbetag)
      | .nein => if gehemmt then .offen (folgemonat sterbetag) (folgemonat antrag) else .ab (folgemonat antrag)
      | .offen => .offen (folgemonat sterbetag) (folgemonat antrag))

/-- § 51 Abs 2: Sterbetag 15. 3. 2025; der 15. 3. 2026 ist ein Sonntag, also läuft das Jahr bis Montag, 16. 3. 2026. -/
theorem spaeter_antrag :
    beginnHinterbliebene ⟨2025, 3, 15⟩ ⟨2025, 6, 1⟩ = some (.ab ⟨2025, 4, 1⟩) ∧
    beginnHinterbliebene ⟨2025, 3, 15⟩ ⟨2026, 3, 16⟩ = some (.ab ⟨2025, 4, 1⟩) ∧
    beginnHinterbliebene ⟨2025, 3, 15⟩ ⟨2026, 3, 17⟩ = some (.ab ⟨2026, 4, 1⟩) ∧
    beginnHinterbliebene ⟨2005, 6, 30⟩ ⟨2005, 7, 1⟩ = none ∧
    beginnHinterbliebene ⟨2025, 3, 15⟩ ⟨2025, 3, 14⟩ = none ∧
    beginnHinterbliebene ⟨2019, 6, 3⟩ ⟨2020, 7, 1⟩ = some (.offen ⟨2019, 7, 1⟩ ⟨2020, 8, 1⟩) ∧
    beginnHinterbliebene ⟨2019, 6, 3⟩ ⟨2020, 8, 3⟩ = some (.ab ⟨2020, 9, 1⟩) := by decide +kernel

/-- § 52 Abs 3: die maßgebende Veränderung. -/
inductive Aenderung where
  /-- Grundsatz: Einstellung oder Neubemessung wegen einer Veränderung am Tag. -/
  | allgemein (veraenderung : Datum)
  /-- Z 1: Einstellung oder Herabsetzung wegen Zunahme der Erwerbsfähigkeit, Bescheid zugestellt am Tag (auch nach Z 3). -/
  | herabsetzung (zustellung : Datum)
  /-- Z 2: Erhöhung wegen Verminderung der Erwerbsfähigkeit, geltend gemacht oder amtswegig festgestellt am Tag. -/
  | erhoehung (geltendmachung : Datum)
  /-- Z 4: Neubemessung wegen Änderung von Bezügen oder Bewertung, Einkommensänderung am Tag. -/
  | einkommensgesetz (aenderung : Datum)
  /-- Z 5: Zusatzrente nach Familienzulage, ab der die Zulage zuerkannt ist. -/
  | familienzulage (zulageAb : Datum)
  deriving DecidableEq, Repr

/-- § 52 Abs 3 KOVG: Ab wann wirkt die Änderung? Z 1: Die Einstellung oder Herabsetzung wird mit Ablauf des Monats nach dem
Zustellungsmonat wirksam, also ab dem Ersten des übernächsten Monats. § 8a Abs 2 und § 29 sind vorbehalten. `none` vor dem
1. 7. 2005 und für Z 4 und Z 5 seit § 113j (keine Neubemessung einkommensabhängiger Renten).
@key 10008166/p52/abs2/satz1
@key 10008166/p52/abs3
@key 10008166/p52/abs3/z1
@key 10008166/p52/abs3/z2
@key 10008166/p52/abs3/z3
@key 10008166/p52/abs3/z4
@key 10008166/p52/abs3/z5 -/
def wirksamAb (stichtag : Datum) (a : Aenderung) : Option Datum :=
  if Datum.lt stichtag ⟨2005, 7, 1⟩ then none
  else match a with
  | .allgemein d => some (folgemonat d)
  | .herabsetzung z => some (folgemonat (folgemonat z))
  | .erhoehung g => some (folgemonat g)
  | .einkommensgesetz e => if Datum.lt stichtag zeitpunkt then some (ersterDesMonats e) else none
  | .familienzulage z => if Datum.lt stichtag zeitpunkt then some (ersterDesMonats z) else none

/-- § 52 Abs 3: alle fünf Fälle am 15. 3. 2016, die einkommensbezogenen seit 2017 nicht mehr. -/
theorem kovg_wirksam_beispiele :
    wirksamAb ⟨2016, 3, 15⟩ (.allgemein ⟨2016, 3, 15⟩) = some ⟨2016, 4, 1⟩ ∧
    wirksamAb ⟨2016, 3, 15⟩ (.herabsetzung ⟨2016, 3, 15⟩) = some ⟨2016, 5, 1⟩ ∧
    wirksamAb ⟨2016, 3, 15⟩ (.erhoehung ⟨2016, 3, 15⟩) = some ⟨2016, 4, 1⟩ ∧
    wirksamAb ⟨2016, 3, 15⟩ (.einkommensgesetz ⟨2016, 3, 15⟩) = some ⟨2016, 3, 1⟩ ∧
    wirksamAb ⟨2016, 3, 15⟩ (.familienzulage ⟨2016, 3, 15⟩) = some ⟨2016, 3, 1⟩ ∧
    wirksamAb ⟨2026, 3, 15⟩ (.einkommensgesetz ⟨2026, 3, 15⟩) = none ∧
    wirksamAb ⟨2005, 6, 30⟩ (.allgemein ⟨2005, 6, 1⟩) = none := by decide

/-- § 52 Abs 2 Satz 1 und Abs 3 Satz 1 KOVG: Wird nach dem Wegfall einer Voraussetzung am Tag `wegfall` am `stichtag` noch
gezahlt? Die Einstellung wirkt mit dem Monat nach der Veränderung (`wirksamAb`), bis dahin wird gezahlt. `none` vor dem
1. 7. 2005. Gilt nur für Tage, an denen die Voraussetzungen vorher bestanden. -/
def gezahltNachWegfall (stichtag wegfall : Datum) : Option Bool :=
  (wirksamAb stichtag (.allgemein wegfall)).map fun ab => Datum.lt stichtag ab

/-- Wie `gezahltNachWegfall`, wenn das Gesetz den Anspruch mit dem Ereignis selbst erlöschen lässt (§ 38 Abs 1: Im Falle der
Wiederverehelichung ‚erlischt‘ der Anspruch; § 41 Abs 2: ‚erlischt mit der Verehelichung‘): vor dem Ereignis `ja`, ab dem
Folgemonat `nein`, dazwischen `offen`, weil offen ist, ob das Erlöschen schon am Tag selbst wirkt oder erst mit der
Einstellung nach § 52 Abs 3. `none` vor dem 1. 7. 2005. -/
def gezahltNachErloeschen (stichtag ereignis : Datum) : Option Wertung :=
  (gezahltNachWegfall stichtag ereignis).map fun weiter =>
    if Datum.lt stichtag ereignis then .ja else if weiter then .offen else .nein

/-- § 52 Abs 3: Ein Wegfall am Tag vor dem Monatsende, am Monatsletzten oder am Monatsersten: gezahlt wird bis zum Ende des
Monats des Wegfalls. -/
theorem kovg_zahlung_bis_monatsende :
    gezahltNachWegfall ⟨2026, 5, 31⟩ ⟨2026, 5, 30⟩ = some true ∧ gezahltNachWegfall ⟨2026, 6, 1⟩ ⟨2026, 5, 30⟩ = some false ∧
    gezahltNachWegfall ⟨2026, 5, 31⟩ ⟨2026, 5, 31⟩ = some true ∧ gezahltNachWegfall ⟨2026, 6, 1⟩ ⟨2026, 5, 31⟩ = some false ∧
    gezahltNachWegfall ⟨2026, 6, 30⟩ ⟨2026, 6, 1⟩ = some true ∧ gezahltNachWegfall ⟨2026, 7, 1⟩ ⟨2026, 6, 1⟩ = some false ∧
    gezahltNachWegfall ⟨2005, 6, 30⟩ ⟨2005, 6, 1⟩ = none := by decide

/-- § 38 Abs 1 und § 41 Abs 2: vor dem Ereignis, im Rest des Monats und ab dem Folgemonat. -/
theorem kovg_zahlung_nach_erloeschen :
    gezahltNachErloeschen ⟨2026, 5, 9⟩ ⟨2026, 5, 10⟩ = some .ja ∧
    gezahltNachErloeschen ⟨2026, 5, 10⟩ ⟨2026, 5, 10⟩ = some .offen ∧
    gezahltNachErloeschen ⟨2026, 5, 31⟩ ⟨2026, 5, 10⟩ = some .offen ∧
    gezahltNachErloeschen ⟨2026, 6, 1⟩ ⟨2026, 5, 10⟩ = some .nein ∧
    gezahltNachErloeschen ⟨2005, 6, 30⟩ ⟨2005, 6, 1⟩ = none := by decide

/-- § 113j Abs 1 Z 3 KOVG: Werden einkommensabhängige Renten noch neu bemessen? -/
def einkommensneubemessung (stichtag : Datum) : Bool := Datum.lt stichtag zeitpunkt

/-- Ab dem 1. 2. 2017 nicht mehr. -/
theorem keine_einkommensneubemessung :
    einkommensneubemessung ⟨2017, 1, 31⟩ = true ∧ einkommensneubemessung ⟨2017, 2, 1⟩ = false := by decide

/-- § 52 Abs 2 Satz 3 und 4 KOVG: Sinkt durch Einstellung oder Minderung wegen Einkommenserhöhung das Gesamteinkommen, bleibt
der Unterschied als Ausgleich; nicht, wenn die Elternrente nach § 46 Abs 5 wegen Überschreiten der Grenze eingestellt wird
(`mindestElternrenteEingestellt`). `none` ab dem 1. 2. 2017 (keine Neubemessung), vor dem 1. 7. 2005 und, wenn das Einkommen nicht gestiegen ist (dann regelt
Satz 3 nichts).
@key 10008166/p52/abs2/satz3
@key 10008166/p52/abs2/satz4 -/
def ausgleich (stichtag : Datum) (mindestElternrenteEingestellt : Bool) (renteAlt einkommenAlt renteNeu einkommenNeu : Nat) :
    Option Nat :=
  if Datum.lt stichtag ⟨2005, 7, 1⟩ || !einkommensneubemessung stichtag || einkommenNeu ≤ einkommenAlt then none
  else if mindestElternrenteEingestellt then some 0
  else some ((renteAlt + einkommenAlt) - (renteNeu + einkommenNeu))

/-- § 52 Abs 2: Die Rente fällt um 300, das Einkommen steigt um 100: 200 Ausgleich. -/
theorem kovg_ausgleich_beispiele :
    ausgleich ⟨2016, 1, 1⟩ false 500 1000 200 1100 = some 200 ∧ ausgleich ⟨2016, 1, 1⟩ false 500 1000 200 1500 = some 0 ∧
    ausgleich ⟨2016, 1, 1⟩ true 500 1000 0 1100 = some 0 ∧ ausgleich ⟨2017, 2, 1⟩ false 500 1000 200 1100 = none := by decide

/-- § 52 Abs 4 KOVG: die Untergrenze der Minderung der Erwerbsfähigkeit nach zehn Jahren ununterbrochenen Anspruchs:
`anspruchSeit` Beginn des rechtskräftigen Anspruchs, `minderungen` die Grade aller Bescheide dieser zehn Jahre. `none`: noch
keine zehn Jahre, die Sperre greift nicht, oder der Stichtag liegt vor dem 1. 7. 2005.
@key 10008166/p52/abs4/satz1
@key 10008166/p52/abs4/satz2 -/
def untergrenze (anspruchSeit stichtag : Datum) (minderungen : List Nat) : Option Nat :=
  if Datum.le ⟨2005, 7, 1⟩ stichtag && Datum.le (Datum.plusJahre anspruchSeit 10) stichtag then
    match minderungen with
    | [] => none
    | m :: ms => some (ms.foldl min m)
  else none

/-- § 52 Abs 4: nach zehn Jahren schützt der Grad, den alle Bescheide mitumfassen. -/
theorem untergrenze_beispiele :
    untergrenze ⟨2016, 3, 1⟩ ⟨2026, 3, 1⟩ [50, 70, 60] = some 50 ∧ untergrenze ⟨2016, 3, 1⟩ ⟨2026, 2, 28⟩ [50] = none ∧
    untergrenze ⟨2016, 3, 1⟩ ⟨2026, 3, 1⟩ [80] = some 80 := by decide

/-- § 52 Abs 5 KOVG: Ein Antrag auf Neubemessung einer rechtskräftig zuerkannten Grundrente wegen Verminderung der
Erwerbsfähigkeit ist ohne Ermittlung zurückzuweisen, solange seit der Rechtskraft noch nicht zwei Jahre verstrichen sind.
Am Jahrestag bleibt es `offen`.
@key 10008166/p52/abs5 -/
def zurueckzuweisen (rechtskraft antrag : Datum) : Wertung :=
  if Datum.lt antrag (Datum.plusJahre rechtskraft 2) then .ja
  else if antrag = Datum.plusJahre rechtskraft 2 then .offen else .nein

/-- § 52 Abs 5: vor, am und nach dem zweiten Jahrestag. -/
theorem sperre_zwei_jahre :
    zurueckzuweisen ⟨2024, 3, 1⟩ ⟨2026, 2, 28⟩ = .ja ∧ zurueckzuweisen ⟨2024, 3, 1⟩ ⟨2026, 3, 1⟩ = .offen ∧
    zurueckzuweisen ⟨2024, 3, 1⟩ ⟨2026, 3, 2⟩ = .nein := by decide

/-- § 53 Satz 1 und 3 KOVG: Anzeigepflicht binnen zwei Wochen ab Kenntnis. `none`: keine Anzeigepflicht, weil eine
Einkommensänderung nach § 52 Abs 3 Z 4 vorliegt. Das Ende als `Ende` nach § 33 Abs 2 AVG oder Art 5 EuFrÜb.
@key 10008166/p53/t1/satz1
@key 10008166/p53/t1/satz3 -/
def anzeigefrist (kenntnis : Datum) (einkommensaenderungZ4 : Bool) : Option Ende :=
  if einkommensaenderungZ4 then none else some (endeAvgOderArt5 (Datum.plusTage kenntnis 14))

/-- § 53: Kenntnis am Freitag, 6. 3. 2026: Ende am Freitag, 20. 3. 2026. -/
theorem kovg_anzeige_beispiel :
    anzeigefrist ⟨2026, 3, 6⟩ false = some (.am (Datum.toTag ⟨2026, 3, 20⟩)) ∧ anzeigefrist ⟨2026, 3, 6⟩ true = none := by
  decide +kernel

/-- § 54 Abs 1 KOVG: Ist eine zu Unrecht empfangene Leistung vom Monat `zahlung` rückzufordern? `kenntnis`: Die Behörde
erfuhr vom Grund; `handlung`: Die Leistung wurde durch eine Handlung nach § 69 Abs 1 Z 1 AVG herbeigeführt; `gutglaeubig`:
kein Verschulden und in gutem Glauben empfangen. `gutglaeubig` meint beides (VwGH 92/09/0117); wer die Anzeigepflicht nach § 53 schuldhaft verletzt hat, ist es nicht. Die
Befreiung nach Satz 3 gilt auch neben einer Handlung nach Satz 2 (die nur die Dreijahresgrenze aufhebt). `none` vor dem
1. 1. 1998.
@key 10008166/p54/abs1 -/
def rueckersatz (zahlung kenntnis : Datum) (handlung gutglaeubig : Bool) : Option Wertung :=
  if Datum.lt kenntnis ⟨1998, 1, 1⟩ then none
  else some (
    if gutglaeubig then .nein
    else if handlung then .ja
    else if Datum.lt zahlung (ersterDesMonats kenntnis) then
      (if Datum.lt zahlung ⟨kenntnis.jahr - 3, kenntnis.monat, 1⟩ then .nein else .ja)
    else .offen)

/-- § 54 Abs 1: Kenntnis am 15. 3. 2026: die drei Jahre ab 1. 3. 2023. -/
theorem kovg_rueckersatz_grenzen :
    rueckersatz ⟨2023, 3, 1⟩ ⟨2026, 3, 15⟩ false false = some .ja ∧
    rueckersatz ⟨2023, 2, 28⟩ ⟨2026, 3, 15⟩ false false = some .nein ∧
    rueckersatz ⟨2026, 2, 28⟩ ⟨2026, 3, 15⟩ false false = some .ja ∧
    rueckersatz ⟨2026, 3, 1⟩ ⟨2026, 3, 15⟩ false false = some .offen ∧
    rueckersatz ⟨2000, 1, 1⟩ ⟨2026, 3, 15⟩ true false = some .ja ∧
    rueckersatz ⟨2025, 1, 1⟩ ⟨2026, 3, 15⟩ false true = some .nein ∧
    rueckersatz ⟨2000, 1, 1⟩ ⟨2026, 3, 15⟩ true true = some .nein := by decide

/-- § 54 Abs 2 Satz 4 KOVG: Alle aushaftenden Teilbeträge werden sofort fällig, wenn der Ersatzpflichtige mit mindestens zwei
Raten im Verzug ist. -/
def terminsverlust (ratenImVerzug : Nat) : Bool := decide (2 ≤ ratenImVerzug)

/-- § 54 Abs 2: eine Rate reicht nicht. -/
theorem zwei_raten : terminsverlust 1 = false ∧ terminsverlust 2 = true := by decide

/-- § 55b Abs 1 und 2 KOVG: Der Anteil der Rente in Prozent, der höchstens auf den Sozialhilfeträger oder das Land übergeht
(die Verpflegskosten begrenzen zusätzlich). `angehoerige`: Zahl der Angehörigen, für deren Unterhalt gesetzlich zu sorgen
ist. 80 vH ohne, 50 vH mit einem, je weiterem 10 weniger.
@key 10008166/p55b/abs1 -/
def uebergangProzent (angehoerige : Nat) : Nat := if angehoerige = 0 then 80 else 60 - 10 * angehoerige

/-- § 55b Abs 1: 80, 50, 40 vH; ab sechs Angehörigen nichts. -/
theorem uebergang_stufen :
    uebergangProzent 0 = 80 ∧ uebergangProzent 1 = 50 ∧ uebergangProzent 2 = 40 ∧ uebergangProzent 6 = 0 := by decide

/-- § 55b Abs 1: der übergehende Betrag der Rente in Cent: höchstens der Anteil und höchstens die Verpflegskosten. -/
def uebergangBetrag (rente verpflegskosten angehoerige : Nat) : Nat :=
  min (rente * uebergangProzent angehoerige / 100) verpflegskosten

/-- § 55b Abs 1 Satz 3: von einer Pflege- oder Blindenzulage höchstens 80 vH und nur, soweit die Verpflegskosten noch nicht
gedeckt sind. -/
def uebergangPflegezulage (zulage verpflegskosten ausRente : Nat) : Nat := min (zulage * 80 / 100) (verpflegskosten - ausRente)

/-- § 55b Abs 1: Rente 1 000 €, Kosten 600 €: 600 € gehen über; bei Kosten 2 000 € 800 € und von der Zulage 400 €. -/
theorem kovg_uebergang_beispiele :
    uebergangBetrag 100000 60000 0 = 60000 ∧ uebergangBetrag 100000 200000 0 = 80000 ∧
    uebergangPflegezulage 50000 200000 80000 = 40000 ∧ uebergangPflegezulage 50000 80000 80000 = 0 := by decide

/-- § 55b Abs 2 Satz 1 KOVG: Der Übergang tritt mit dem Monat nach der Verständigung ein.
@key 10008166/p55b/abs2 -/
def uebergangAb (verstaendigung : Datum) : Datum := folgemonat verstaendigung

/-- § 55b Abs 2. -/
theorem uebergang_ab : uebergangAb ⟨2026, 12, 20⟩ = ⟨2027, 1, 1⟩ := by decide

/-- § 61 Abs 1 Satz 1 und Abs 3 KOVG: die Ruhensgründe. -/
inductive Ruhensgrund where
  /-- Freiheitsstrafe; `monate`: Dauer über einem Monat ist erforderlich. -/
  | freiheitsstrafe (laengerAlsEinMonat : Bool)
  /-- Anhaltung nach §§ 21 Abs 2, 22 oder 23 StGB. -/
  | massnahme
  /-- Waise: unentgeltliche Verpflegung in einer Erziehungsanstalt. -/
  | erziehungsanstaltWaise
  deriving DecidableEq, Repr

/-- § 61 Abs 1 und 3 KOVG: Ruht der Anspruch?
@key 10008166/p61/abs1
@key 10008166/p61/abs3 -/
def ruht : Ruhensgrund → Bool
  | .freiheitsstrafe l => l
  | .massnahme => true
  | .erziehungsanstaltWaise => true

/-- § 61 Abs 4 KOVG: Ruhen ab dem Ersten des Monats nach Eintritt des Grundes.
@key 10008166/p61/abs4 -/
def ruhtAb (eintritt : Datum) : Datum := folgemonat eintritt

/-- § 61 Abs 4 Satz 2: Wieder ab dem Ersten des Monats, in dem der Grund weggefallen ist. -/
def wiederAb (wegfall : Datum) : Datum := ersterDesMonats wegfall

/-- § 61: eine Freiheitsstrafe bis zu einem Monat lässt den Anspruch nicht ruhen; Beginn und Ende. -/
theorem kovg_ruhen_beispiele :
    ruht (.freiheitsstrafe false) = false ∧ ruht (.freiheitsstrafe true) = true ∧ ruht .massnahme = true ∧
    ruhtAb ⟨2026, 3, 1⟩ = ⟨2026, 4, 1⟩ ∧ wiederAb ⟨2026, 4, 30⟩ = ⟨2026, 4, 1⟩ := by decide

/-- § 66 Abs 1 und 2 KOVG: der Tag der Auszahlung einer am Ersten des Monats fälligen Rente. Der 1. Jänner: der Werktag vor
dem 31. Dezember (Start am 30. 12.). Samstag, Sonntag, Feiertag oder Karfreitag: der vorhergehende Werktag; ein Fälligkeitstag, der
selbst ein Samstag ist, ist nie der Zahltag; ob sonst ein Samstag als Werktag zählt, ist offen.
@key 10008166/p66/abs1
@key 10008166/p66/abs2/satz1
@key 10008166/p66/abs2/satz2 -/
def auszahlungstag (jahr monat : Nat) : Option Ende :=
  if jahr < 2001 then none else some (
  let k := argKalender .offen
  let start : Datum := if monat = 1 then ⟨jahr - 1, 12, 30⟩ else ⟨jahr, monat, 1⟩
  -- § 66 Abs 2: am Karfreitag wird nie ausgezahlt.
  let ohneKarfreitag := fun t => if istKarfreitag t then vorangehenderWerktag k (t - 1) else t
  let a := ohneKarfreitag (vorangehenderTagAvg k start.toTag)
  let b := ohneKarfreitag (vorangehenderWerktag k
    (if monat != 1 && Datum.wochentag start == Datum.wochentag ⟨2026, 8, 1⟩ then start.toTag - 1 else start.toTag))
  Ende.aus (min a b) (max a b))

/-- § 66 Abs 2: 1. Jänner 2027 (Werktag vor dem 31. 12.), Samstag 1. 8. 2026 (Freitag, 31. 7.), Mittwoch 1. 4. 2026 selbst,
Sonntag 1. 11. 2026 (Freitag oder Samstag). -/
theorem kovg_auszahlung_beispiele :
    auszahlungstag 2027 1 = some (.am (Datum.toTag ⟨2026, 12, 30⟩)) ∧
    auszahlungstag 2026 8 = some (.am (Datum.toTag ⟨2026, 7, 31⟩)) ∧
    auszahlungstag 2026 4 = some (.am (Datum.toTag ⟨2026, 4, 1⟩)) ∧
    auszahlungstag 2026 11 = some (.offen (Datum.toTag ⟨2026, 10, 30⟩) (Datum.toTag ⟨2026, 10, 31⟩)) ∧
    auszahlungstag 2067 4 = some (.am (Datum.toTag ⟨2067, 3, 31⟩)) ∧
    auszahlungstag 2000 5 = none := by decide +kernel

end AustrianLawLean.KOVG.Leistungsbeginn
