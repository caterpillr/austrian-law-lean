import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.SchFG.Zulassung

/-!
# Befähigungszeugnisse: Pflicht, Weitergeltung alter Ausweise, Entziehung, Prüfung (Schifffahrtsgesetz 1997, §§ 117, 119, 121, 126, 134 und 156 SchFG)

Fassung: RIS, Gesamtfassung des Schifffahrtsgesetzes (Gesetzesnummer `10012703`), Stand 25. Dezember 2026. § 117 (`NOR40270561`) (gültig ab 24. Juli 2025); § 119 (`NOR40240197`), § 121 (`NOR40240199`), § 126 (`NOR40240204`), § 134 (`NOR40240212`),
§ 156 (`NOR40240241`) (ab 17. Jänner 2022). CC BY 4.0, Quelle: Rechtsinformationssystem des Bundes (RIS).

Zitate (Wortlaut RIS):
* **§ 117 Abs 2 Z 1 und 2:** „Fahrzeuge mit einer Länge von 20 m oder mehr;“, „Fahrzeuge, deren Produkt aus Länge, Breite
  und Tiefgang ein Volumen von 100 m 3 oder mehr ergibt;“
* **§ 119 Abs 1 Z 6:** „Führerinnen und Führer von Motorfahrzeugen für Sport- oder Erholungszwecke mit einer Antriebsleistung
  von weniger als 4,4 kW;“
* **§ 156 Abs 6 (Schluss):** „bis längstens 17. Jänner 2032 als Befähigungsausweise gemäß dem 2. Hauptstück dieses Teils.“
* **§ 156 Abs 7:** „vor dem 18. Jänner 2022 ausgestellt wurden, bis längstens 17. Jänner 2042 weiter.“

## Geltungsbeginn

§ 117 ab 24. Juli 2025 (BGBl. I Nr. 35/2025), die übrigen ab 17. Jänner 2022 (BGBl. I Nr. 230/2021, § 158 Abs 16); alte Ausweise nach
§ 156. Für frühere Zeiten sagt das Modell nichts.
**Örtlich:** vorausgesetzt ist ein Gewässer, auf dem der 7. Teil gilt (§ 116): nicht Bodensee und Rheinstrecken des § 1 Abs 4 (außer § 125),
und auf sonstigen schiffbaren Privatgewässern nur gewerbsmäßige Schifffahrt, Vermietung oder andere gewerbliche Zwecke.

## Rechtsprechung

Zu den modellierten Absätzen ist kein einschlägiger Rechtssatz gefunden. Abgefragt am 25. Dezember 2026 (RIS, Rechtssätze zur Norm ‚SchFG‘): Justiz zu den §§ 6, 42, 76, 79, 85, 101, 106, 155 und 156 keine Treffer, zu § 117 ein Rechtssatz zu einer früheren Gliederung (RS0053060, § 117 Z 7, Frachtrecht); VwGH alle 16 Treffer angesehen. Entscheidungstexte und LVwG nicht abgefragt.

## Befunde

* **Ein kleiner elektrischer Sportmotor unter 4,4 kW braucht weder Befähigungszeugnis noch Zulassung, ein Verbrennungsmotor
  unter 4,4 kW nur kein Befähigungszeugnis (`kleiner_motor`).** Die Ausnahme von der Zulassung (§ 101 Abs 1 Z 6) verlangt
  Akkumulatoren und schließt die gewerbliche Personenbeförderung aus; die Befähigungsausnahme (§ 119 Abs 1 Z 6) gilt nur für
  Sport- oder Erholungszwecke und verlangt keine Akkumulatoren.
* **Ein altes Fährpatent gilt länger als ein altes Patent nach der Richtlinie 96/50/EG.**

**Annahmen und Lesarten:** (1) Maße in Zentimetern, das Volumen aus Länge mal Breite mal Tiefgang in Kubikzentimetern (100 m³
= 100 000 000 cm³). (2) Die Strom-Kilometer-Strecken des § 121 werden in Metern mit eingeschlossenen Endpunkten gelesen. (3)
‚Bis längstens 17. Jänner‘ schließt diesen Tag ein. Ein österreichischer Ausweis, der den Richtlinien 91/672/EWG oder
96/50/EG entspricht, ist als `.richtlinie` einzugeben, nicht als `.oesterreichischAlt`. (4) Vor dem Beginn der zitierten Fassung sagt das Modell nichts.

## Nicht modelliert

* Die Anforderungen an die Befähigung selbst (§§ 122, 123, 129 bis 133), das Alter und die Prüfungsinhalte (Verordnung), die
  Entziehung von ausländischen Zeugnissen (§ 126 Abs 3, 4, 6) und die Neuausstellung (Abs 7).
* § 117 Abs 2 Z 3 (Schlepp- und Schubschiffe) ist eine Eingabe; Abs 1, 4 bis 6 und § 119 Abs 1 Z 1 bis 5, 7 bis 9.
* Die übrigen Übergangsregeln des § 156 (Abs 2, 4, 5) und die Ersetzung nach Verordnung.
* @nicht-modelliert p119/abs1/z1: Ausländische Besatzungsmitglieder mit ausländischem Zeugnis; nicht modelliert.
* @nicht-modelliert p119/abs1/z2: Ausländische Besatzungsmitglieder mit Unionszeugnis-Pflicht; nicht modelliert.
* @nicht-modelliert p119/abs1/z3: Ausländische Führer von Sportfahrzeugen mit ausländischem Ausweis.
* @nicht-modelliert p119/abs1/z4: Befähigungsausweis für den Bodensee.
* @nicht-modelliert p119/abs1/z5: Beiboote im Einsatz für das Fahrzeug.
* @nicht-modelliert p119/abs1/z7: Besatzungen des Bundesheeres nach Abs 2.
* @nicht-modelliert p119/abs1/z8: Personen mit ausländischem Ausweis für Tätigkeiten nach § 117 Abs 5.
* @nicht-modelliert p119/abs1/z9: Besatzung auf Sportfahrzeugen außer Führerin oder Führer.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 117 Abs 2, 3, 119 Abs 1 Z 6, 121, 126 Abs 1, 134 Abs 2, 156 Abs 1, 3, 6, 7 SchFG | `kleiner_motor`

namespace AustrianLawLean.SchFG.Schiffsfuehrer

open AustrianLawLean.Grundlagen (Datum)

/-- Maße und Art eines Fahrzeugs für § 117 Abs 2. -/
structure Fahrzeugart where
  laengeCm : Nat
  breiteCm : Nat
  tiefgangCm : Nat
  /-- Schlepp- oder Schubschiff im Sinne der Z 3. -/
  schleppOderSchub : Bool
  fahrgastschiff : Bool
  /-- Fahrzeug, für das ein Gefahrgut-Zulassungszeugnis verlangt wird (Z 5). -/
  gefahrgut : Bool
  /-- Schwimmendes Gerät (Z 6). -/
  schwimmendesGeraet : Bool
  deriving DecidableEq, Repr

/-- Die Ausnahmen des § 117 Abs 3: Sport oder Erholung, nicht frei fahrende Fähre, Fahrzeuge der Aufsicht, des Heeres, der
Sicherheit, des Zolls und der Rettungsdienste. -/
structure Ausnahme117 where
  sportErholung : Bool
  nichtFreiFahrendeFaehre : Bool
  behoerdeOderRettung : Bool
  deriving DecidableEq, Repr

/-- § 117 Abs 2 SchFG: Fällt das Fahrzeug unter eine der sechs Arten? Z 1 (20 m oder mehr), Z 2 (L × B × T 100 m³ oder mehr),
Z 3 bis 6 als Eingaben.
@key 10012703/p117/abs2 -/
def unionsFahrzeug (f : Fahrzeugart) : Bool :=
  decide (2000 ≤ f.laengeCm) || decide (100000000 ≤ f.laengeCm * f.breiteCm * f.tiefgangCm) || f.schleppOderSchub ||
    f.fahrgastschiff || f.gefahrgut || f.schwimmendesGeraet

/-- § 117 Abs 2 und 3: Braucht die Decksmannschaft auf einer Wasserstraße oder dem Inn-Abschnitt Passau ein
Unionsbefähigungszeugnis? `none` vor dem 24. Juli 2025. Die Ausnahme des § 117 Abs 4 ist nicht geprüft.
@key 10012703/p117/abs3 -/
def unionszeugnisNoetig (stichtag : Datum) (wasserstrasseOderInnAbschnitt : Bool) (f : Fahrzeugart) (a : Ausnahme117) : Option Bool :=
  if Datum.lt stichtag ⟨2025, 7, 24⟩ then none
  else some (wasserstrasseOderInnAbschnitt && unionsFahrzeug f &&
    !(a.sportErholung || a.nichtFreiFahrendeFaehre || a.behoerdeOderRettung))

/-- Ein kleines Fahrzeug ohne besonderes Merkmal (10 m × 3 m × 1 m) ohne Ausnahme. -/
def musterArt : Fahrzeugart := ⟨1000, 300, 100, false, false, false, false⟩
def ohneAusnahme : Ausnahme117 := ⟨false, false, false⟩

/-- Beispiele zu den Grenzen 20 m und 100 m³ und zu den Ausnahmen. -/
theorem unionszeugnis_grenzen :
    unionszeugnisNoetig ⟨2026, 7, 1⟩ true musterArt ohneAusnahme = some false ∧
    unionszeugnisNoetig ⟨2026, 7, 1⟩ true { musterArt with laengeCm := 2000 } ohneAusnahme = some true ∧
    unionszeugnisNoetig ⟨2026, 7, 1⟩ true { musterArt with laengeCm := 1999, tiefgangCm := 0 } ohneAusnahme = some false ∧
    unionszeugnisNoetig ⟨2026, 7, 1⟩ true { musterArt with breiteCm := 1000 } ohneAusnahme = some true ∧
    unionszeugnisNoetig ⟨2026, 7, 1⟩ true { musterArt with breiteCm := 999 } ohneAusnahme = some false ∧
    unionszeugnisNoetig ⟨2026, 7, 1⟩ false { musterArt with laengeCm := 3000 } ohneAusnahme = some false ∧
    unionszeugnisNoetig ⟨2026, 7, 1⟩ true { musterArt with fahrgastschiff := true } ⟨true, false, false⟩ = some false ∧
    unionszeugnisNoetig ⟨2025, 7, 23⟩ true { musterArt with fahrgastschiff := true } ohneAusnahme = none := by decide

/-- § 119 Abs 1 Z 6 SchFG: Braucht die Führung eines Motorfahrzeugs für Sport oder Erholung wegen der Antriebsleistung kein
Befähigungszeugnis? `none` vor dem 17. Jänner 2022. Geprüft ist nur Z 6; die übrigen Fälle des § 119 Abs 1 (etwa Beiboote) nicht.
@key 10012703/p119/abs1/satz1
@key 10012703/p119/abs1/z6 -/
def befaehigungEntbehrlich (stichtag : Datum) (sportErholung : Bool) (leistungW : Nat) : Option Bool :=
  if Datum.lt stichtag ⟨2022, 1, 17⟩ then none else some (sportErholung && decide (leistungW < 4400))

/-- Ein kleiner Elektroantrieb braucht weder Zeugnis (§ 119 Abs 1 Z 6) noch Zulassung (§ 101 Abs 1 Z 6); ein gleich starker
Verbrennungsmotor braucht kein Zeugnis, aber die Zulassung. -/
theorem kleiner_motor :
    befaehigungEntbehrlich ⟨2026, 7, 1⟩ true 4000 = some true ∧
    Zulassung.ausgenommen ⟨2026, 7, 1⟩ { Zulassung.musterFahrzeug with antrieb := .elektroAkku, leistungW := 4000 } = some true ∧
    Zulassung.ausgenommen ⟨2026, 7, 1⟩ { Zulassung.musterFahrzeug with antrieb := .andererMotor, leistungW := 4000 } =
      some false := by decide

/-- Beispiele zur Grenze 4,4 kW. -/
theorem befaehigung_grenzen :
    befaehigungEntbehrlich ⟨2026, 7, 1⟩ true 4399 = some true ∧ befaehigungEntbehrlich ⟨2026, 7, 1⟩ true 4400 = some false ∧
    befaehigungEntbehrlich ⟨2026, 7, 1⟩ false 1000 = some false ∧ befaehigungEntbehrlich ⟨2022, 1, 16⟩ true 1000 = none := by
  decide

/-- § 121 SchFG: Liegt der Strom-Kilometer der Donau (in Metern) in einem Abschnitt mit besonderen Risiken? `none` vor dem 17.
Jänner 2022.
@key 10012703/p121 -/
def besonderesRisiko (stichtag : Datum) (stromMeter : Nat) : Option Bool :=
  if Datum.lt stichtag ⟨2022, 1, 17⟩ then none
  else some ((decide (2074000 ≤ stromMeter) && decide (stromMeter ≤ 2081000)) ||
    (decide (2001000 ≤ stromMeter) && decide (stromMeter ≤ 2036000)) ||
    (decide (1880000 ≤ stromMeter) && decide (stromMeter ≤ 1920000)))

/-- Beispiele zu allen drei Abschnitten, beide Endpunkte und je ein Meter daneben. -/
theorem risiko_grenzen :
    besonderesRisiko ⟨2026, 7, 1⟩ 2081000 = some true ∧ besonderesRisiko ⟨2026, 7, 1⟩ 2081001 = some false ∧
    besonderesRisiko ⟨2026, 7, 1⟩ 2074000 = some true ∧ besonderesRisiko ⟨2026, 7, 1⟩ 2073999 = some false ∧
    besonderesRisiko ⟨2026, 7, 1⟩ 2036000 = some true ∧ besonderesRisiko ⟨2026, 7, 1⟩ 2000999 = some false ∧
    besonderesRisiko ⟨2026, 7, 1⟩ 1920000 = some true ∧ besonderesRisiko ⟨2026, 7, 1⟩ 1920001 = some false ∧
    besonderesRisiko ⟨2026, 7, 1⟩ 1880000 = some true ∧ besonderesRisiko ⟨2026, 7, 1⟩ 1879999 = some false ∧
    besonderesRisiko ⟨2022, 1, 16⟩ 1900000 = none := by decide

/-- Die Art eines alten Befähigungsausweises nach § 156. -/
inductive Altausweis where
  /-- Abs 1: Patent oder Ausweis nach österreichischem Recht, der nicht unter Abs 6 (Richtlinien) oder Abs 7 (Fähren) fällt. -/
  | oesterreichischAlt
  /-- Abs 6: Ausweis nach den Richtlinien 91/672/EWG oder 96/50/EG, auch eines anderen EU- oder EWR-Staates. -/
  | richtlinie
  /-- Abs 7: Ausweis für Besatzungsmitglieder von Fähren außerhalb der Richtlinie 96/50/EG. -/
  | faehre
  /-- Abs 3: Bescheinigung über die Anerkennung eines ausländischen Ausweises. -/
  | anerkennung
  deriving DecidableEq, Repr

/-- § 156 SchFG: Gilt ein alter Ausweis am Tag `tag` nach dem Übergangsrecht noch? Ausgestellt ist er am `ausgestellt`. Die
Fähren-Regel gilt nur für Ausweise, die vor dem 18. Jänner 2022 ausgestellt wurden; ob ein Ausweis am `ausgestellt` überhaupt
rechtmäßig erteilt wurde, ist vorausgesetzt. `none` vor dem 17. Jänner 2022 oder, für Fähren-Ausweise nach diesem Stichtag der
Ausstellung, weil § 156 Abs 7 sie nicht regelt.
@key 10012703/p156/abs1
@key 10012703/p156/abs3
@key 10012703/p156/abs6
@key 10012703/p156/abs7 -/
def altausweisGilt (art : Altausweis) (ausgestellt stichtag : Datum) : Option Bool :=
  if Datum.lt stichtag ⟨2022, 1, 17⟩ then none
  else match art with
    | .oesterreichischAlt => some true
    | .richtlinie | .anerkennung => some (Datum.le stichtag ⟨2032, 1, 17⟩)
    | .faehre => if Datum.lt ausgestellt ⟨2022, 1, 18⟩ then some (Datum.le stichtag ⟨2042, 1, 17⟩) else none

/-- Am 18. Jänner 2032 ist ein Fähren-Ausweis noch gültig, ein Ausweis nach der Richtlinie nicht mehr. (Ausgewiesen: folgt unmittelbar aus der Definition.) -/
theorem faehre_laenger :
    altausweisGilt .faehre ⟨2010, 5, 5⟩ ⟨2032, 1, 18⟩ = some true ∧
    altausweisGilt .richtlinie ⟨2010, 5, 5⟩ ⟨2032, 1, 18⟩ = some false := by decide

/-- Beispiele zu den Endtagen, zum Ausstellungsstichtag und zum Geltungsbeginn. -/
theorem altausweis_grenzen :
    altausweisGilt .richtlinie ⟨2010, 5, 5⟩ ⟨2032, 1, 17⟩ = some true ∧
    altausweisGilt .anerkennung ⟨2010, 5, 5⟩ ⟨2032, 1, 18⟩ = some false ∧
    altausweisGilt .faehre ⟨2022, 1, 17⟩ ⟨2042, 1, 17⟩ = some true ∧
    altausweisGilt .faehre ⟨2022, 1, 17⟩ ⟨2042, 1, 18⟩ = some false ∧
    altausweisGilt .faehre ⟨2022, 1, 18⟩ ⟨2030, 1, 1⟩ = none ∧
    altausweisGilt .oesterreichischAlt ⟨1990, 1, 1⟩ ⟨2050, 1, 1⟩ = some true ∧
    altausweisGilt .richtlinie ⟨2010, 5, 5⟩ ⟨2022, 1, 16⟩ = none := by decide

/-- § 126 Abs 1 SchFG: die fünf Entziehungsgründe. -/
structure Entziehungsgruende where
  /-- Z 1: ein Erfordernis des § 133 nicht mehr erfüllt. -/
  erfordernisWeggefallen : Bool
  /-- Z 2: wiederholt grobe Verletzungen der schifffahrtsrechtlichen Vorschriften. -/
  wiederholtGrob : Bool
  /-- Z 3: Nachprüfung nicht abgelegt oder nicht bestanden. -/
  nachpruefung : Bool
  /-- Z 4: anderes Zeugnis mit vergleichbarem Umfang erworben. -/
  anderesZeugnis : Bool
  /-- Z 5: Nachweise nach § 122 Abs 3 nicht vorgelegt. -/
  nachweisNichtVorgelegt : Bool
  deriving DecidableEq, Repr

/-- § 126 Abs 1: Ist ein österreichisches Zeugnis zu entziehen? Jeder Grund genügt. `none` vor dem 17. Jänner 2022.
@key 10012703/p126/abs1 -/
def zuEntziehen (stichtag : Datum) (g : Entziehungsgruende) : Option Bool :=
  if Datum.lt stichtag ⟨2022, 1, 17⟩ then none
  else some (g.erfordernisWeggefallen || g.wiederholtGrob || g.nachpruefung || g.anderesZeugnis || g.nachweisNichtVorgelegt)

/-- Beispiele: jeder Grund allein genügt. -/
theorem entziehung_gruende :
    zuEntziehen ⟨2026, 7, 1⟩ ⟨true, false, false, false, false⟩ = some true ∧
    zuEntziehen ⟨2026, 7, 1⟩ ⟨false, true, false, false, false⟩ = some true ∧
    zuEntziehen ⟨2026, 7, 1⟩ ⟨false, false, true, false, false⟩ = some true ∧
    zuEntziehen ⟨2026, 7, 1⟩ ⟨false, false, false, true, false⟩ = some true ∧
    zuEntziehen ⟨2026, 7, 1⟩ ⟨false, false, false, false, true⟩ = some true ∧
    zuEntziehen ⟨2026, 7, 1⟩ ⟨false, false, false, false, false⟩ = some false ∧
    zuEntziehen ⟨2022, 1, 16⟩ ⟨true, true, true, true, true⟩ = none := by decide

/-- § 134 Abs 2 SchFG: Die Prüfung ist bestanden, wenn alle theoretischen Teile und der praktische Teil bestanden sind. Ohne
theoretischen Teil gibt es keine Prüfung im Sinne der Bestimmung (`none`); ebenso vor dem 17. Jänner 2022.
@key 10012703/p134/abs2 -/
def pruefungBestanden (stichtag : Datum) (theorie : List Bool) (praxis : Bool) : Option Bool :=
  if Datum.lt stichtag ⟨2022, 1, 17⟩ || theorie.isEmpty then none else some (theorie.all id && praxis)

/-- Beispiele. -/
theorem schfg_pruefung_beispiele :
    pruefungBestanden ⟨2026, 7, 1⟩ [true, true] true = some true ∧ pruefungBestanden ⟨2026, 7, 1⟩ [true, false] true = some false ∧
    pruefungBestanden ⟨2026, 7, 1⟩ [true, true] false = some false ∧ pruefungBestanden ⟨2026, 7, 1⟩ [] true = none ∧
    pruefungBestanden ⟨2022, 1, 16⟩ [true] true = none := by decide

/-! ### Bewusst offen gelassene Stellen

* @nicht-modelliert p117/abs1: Offene Lücke: Grundsatz der Befähigungspflicht
* @nicht-modelliert p117/abs2a: Offene Lücke: Umfang der Berechtigung des Unionszeugnisses für Schiffsführer
* @nicht-modelliert p117/abs4: Offene Lücke: Anerkennung der Zeugnisse anderer Staaten
* @nicht-modelliert p117/abs5: Verordnungsermächtigung
* @nicht-modelliert p117/abs6: Offene Lücke: Nachweis nach dem 3. Hauptstück auf anderen Gewässern
* @nicht-modelliert p119/abs2: Offene Lücke: Befähigungsausweise des Bundesheeres bis 30 m Länge
* @nicht-modelliert p119/abs3: Offene Lücke: sinngemäße Anwendung auf Schwimmkörper
* @nicht-modelliert p126/abs2: Offene Lücke: Rückstellung des entzogenen Zeugnisses
* @nicht-modelliert p126/abs3: Weiterleitung an die ausländische Behörde, Verfahren
* @nicht-modelliert p126/abs4: Offene Lücke: Aberkennung bei ausländischen Zeugnissen
* @nicht-modelliert p126/abs5: Offene Lücke: Wiederausfolgung ohne Entziehungsgrund
* @nicht-modelliert p126/abs6: Offene Lücke: Aberkennung für die Dauer des § 125 Abs 2 bei ausländischen Zeugnissen
* @nicht-modelliert p126/abs7: Offene Lücke: Neuausstellung auf Antrag nach Wegfall des Entziehungsgrundes
* @nicht-modelliert p134/abs1: Verfahren der Prüfungsladung
* @nicht-modelliert p134/abs3: Verordnungsermächtigung zum Prüfungsstoff
* @nicht-modelliert p134/abs4: Offene Lücke: Simulatoren
* @nicht-modelliert p134/abs5: Offene Lücke: Zeugnis über die Simulatorprüfung
* @nicht-modelliert p134/abs6: Offene Lücke: Ersatz der praktischen Prüfung
* @nicht-modelliert p156/abs2: Offene Lücke: Ersetzung alter Ausweise auf Antrag
* @nicht-modelliert p156/abs4: Offene Lücke: sinngemäße Geltung der §§ 125, 126 und 149
* @nicht-modelliert p156/abs5: Offene Lücke: alter Ausweis als Nachweis zu § 5 Abs 2d
-/

end AustrianLawLean.SchFG.Schiffsfuehrer
