import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum

/-!
# K-WBFG 2017: Förderung der Sanierung (§§ 25 bis 29 K-WBFG 2017)

Fassung: RIS, Landesrecht Kärnten, K-WBFG 2017 (Gesetzesnummer 20000312), Fassung vom 27. Dezember 2026: § 25 (`LKT40017394`, seit
1. Jänner 2023), § 26 (`LKT40017395`, seit 1. Jänner 2023), § 27 (`LKT40011847`), § 28 (`LKT40011848`), § 29 (`LKT40014406`, seit
10. Dezember 2019). Frühere Fassungen: § 25 (`LKT40011845`, 2018; `LKT40014404`, ab 10. Dezember 2019), § 26 (`LKT40011846`, 2018;
`LKT40014405`, ab 10. Dezember 2019), § 29 (`LKT40011849`, 2018). Quelle: RIS, CC BY 4.0.

Zitate (wörtlich aus den geltenden Fassungen, Auszüge in „…“):
* **§ 1 Abs 2 Z 11 (`LKT40019908`, Auszug):** „eine Förderung für die Installation von eigenständigen mit fossilen Brennstoffen betriebenen
  Heizungssystemen ist ab 1. Jänner 2025 unzulässig“.
* **§ 25 Abs 1:** „wenn die zu fördernden Objekte überwiegend zu privaten Wohnzwecken genutzt werden und die Bestimmungen dieses Gesetzes und
  die in den Richtlinien (§§ 28, 30) festgesetzten Voraussetzungen erfüllt sind.“
* **§ 25 Abs 2 Z 8:** „Erwerb von Bestandsobjekten mit höchstens zwei Wohnungen, insbesondere wenn das Förderobjekt in Siedlungsschwerpunkten
  […] gelegen ist, durch begünstigte Personen unter der Voraussetzung, dass das Bestandsobjekt die energetischen Mindeststandards aufweist oder
  eine zeitnahe energetische Sanierung des Bestandsobjektes erfolgt“.
* **§ 26 Abs 1 Z 1:** „die Baubewilligung für die Errichtung von Gebäuden (Gebäudeteilen) mindestens 20 Jahre vor Einbringung des Förderantrags
  erteilt wurde, außer es handelt sich um a) Maßnahmen zur Nutzung alternativer Energiequellen, wobei die Bauvollendung (§ 39 Kärntner
  Bauordnung 1996, LGBl. Nr. 62/1996) vor mindestens fünf Jahren erfolgt sein muss, oder b) Maßnahmen, die den Wohnbedürfnissen von Menschen
  mit Behinderung oder pflegebedürftigen Menschen dienen und von Maßnahmen zur Barrierefreiheit, oder c) den Anschluss an Fernwärme oder
  Maßnahmen iSd § 25 Abs. 2 Z 2, 9 oder 11 oder d) Sanierungsmaßnahmen aufgrund von außergewöhnlichen Schäden gemäß § 3 Z 1
  Katastrophenfondsgesetz 1996 mit Ausnahme von Schneedruck und Hagel“.
* **§ 26 Abs 1 Z 8:** „im Fall einer Vermietung des sanierten Wohnraumes für die Laufzeit der Förderung nur einen Mietzins zu verlangen, der den
  Richtwert nach § 34 Abs. 2 Z 5 ohne Zuschläge bzw. das Entgelt gemäß dem Wohnungsgemeinnützigkeitsgesetz, BGBl. Nr. 139/1979, nicht
  übersteigt.“
* **§ 26 Abs 2:** die Voraussetzung des Hauptwohnsitzes „muss nicht erfüllt werden, wenn der Förderungswerber eine gemeinnützige juristische
  Person ist, die nach ihrer Satzung die Aufgabe hat, Menschen mit Behinderung, Menschen in Notsituationen (Frauenhäuser udgl.) oder alte
  Menschen zu betreuen, und bei der Überlassung von Wohnraum in Wohnheimen.“
* **§ 26 Abs 3:** „Wenn die Sanierungsmaßnahmen energierelevante Auswirkungen haben […] kann in den Richtlinien nach § 28 vorgesehen werden, dass
  eine Förderung nach diesem Abschnitt nur nach Durchführung einer Energieberatung vor Ort gewährt werden darf.“ Fassung 2018
  (`LKT40011846`): Voraussetzung war „eine Energieberatung vor Ort durchgeführt wurde“; die Richtlinien konnten davon nur absehen, wenn die
  Maßnahmen keine energierelevanten Auswirkungen hatten.
* **Frühere § 26 Abs 1 Z 3 (bis 31. Dezember 2022, `LKT40014405`):** „die Nutzfläche von 200m² je Wohnung nicht überschritten wird“.
* **§ 27 (`LKT40011847`):** Förderung „1. dem Eigentümer des Gebäudes, 2. dem Bauberechtigten, 3. dem nach § 6 Abs. 2 MRG oder § 14c Abs. 2 WGG
  bestellten Verwalter, 4. bei Sanierungsmaßnahmen innerhalb einer Wohnung auch dem Wohnungsinhaber“ […] „und 5. einer begünstigten Person bei
  Fördermaßnahmen nach § 25 Abs. 2 Z 8“.
* **§ 28 Abs 2 (`LKT40011848`, Auszug):** Bei Gebäuden „mit mindestens 18 Wohnungen oder Wohnheime mit mindestens 18 Schlafstellen“ nur unter der
  Auflage einheitlicher Vergabevorschriften.
* **§ 29 (`LKT40014406`):** „Für Maßnahmen nach § 25 Abs. 2 und § 30 dürfen nicht rückzahlbare Zuschüsse, Förderungskredite oder
  Annuitätenzuschüsse gewährt werden.“

Keine Rechtsauskunft. Siehe README.

## Geltungsbeginn

Stichtag ist der Tag, an dem der Förderantrag eingebracht wird (Lesart: die Novellen 2019 und 2023 haben für diese Paragraphen keine
Übergangsbestimmung; § 50 Abs 6 knüpft an den Antrag an). Vor dem 1. Jänner 2018 gilt das alte Recht: `none`. Ab 10. Dezember 2019 entfällt die
verpflichtende Energieberatung, ab 1. Jänner 2023 entfällt die 200-m²-Grenze, kommt der Ausnahmefall d und die Voraussetzung der privaten
Wohnnutzung dazu, und der Erwerb bestehender Objekte verlangt nicht mehr, dass sie in einem Siedlungsschwerpunkt liegen.

## Rechtsprechung

Abgefragt am 27. Dezember 2026: `ris.py judikatur --suchworte "K-WBFG Sanierung"` beim `Lvwg` (2 Treffer, beide zur Kärntner Bauordnung, keiner
zum K-WBFG); siehe auch `KtnWBFG.Mietwohnbau`. Kein Rechtssatz.

## Befunde

* **Die 20 Jahre gelten nicht für alles** (`alter_ausnahmen`): Barrierefreiheit und Behinderung, Fernwärme, allgemeine Sanierung, Sanierung im
  mehrgeschossigen Wohnbau und alternative Mobilität brauchen keine alte Baubewilligung; alternative Energiequellen fünf Jahre seit der
  Bauvollendung; seit 2023 auch Schäden nach dem Katastrophenfondsgesetz (ohne Schneedruck und Hagel).
* **Seit 2023 keine 200-m²-Grenze** (`flaeche_200_bis_2022`): Eine Wohnung mit 201 m² wurde bis Ende 2022 versagt und wird seit 2023 nicht mehr
  an der Fläche versagt.
* **Vor Ende 2019 galt die Energieberatung als Voraussetzung** (`beratung_bis_2019`): Ab 10. Dezember 2019 nur noch, wenn die Richtlinien sie
  verlangen.

## Lesarten

* „mindestens 20 Jahre vor Einbringung des Förderantrags“: am zwanzigsten Jahrestag ist die Voraussetzung erfüllt; entsprechend die fünf Jahre.
* Die Ausnahme d gilt für Sanierungen „aufgrund“ solcher Schäden; Schneedruck und Hagel zählen nicht.
* Die Ausnahmen a bis d beziehen sich auf die Maßnahme; eine Maßnahme kann mehrere treffen, eine genügt.
* „überwiegend zu privaten Wohnzwecken“ ist die Eingabe `ueberwiegendPrivat`.

## Nicht modelliert

* Die allgemeinen Voraussetzungen § 2 Abs 3 (Förderantrag, gesicherte Finanzierung) und § 43 Abs 1 (kein Baubeginn vor Annahme der
  Zusicherung, mit Ausnahmen): Das Modell nimmt sie als erfüllt an; `ja` sagt nur, dass die gerechneten Voraussetzungen nicht entgegenstehen.
* Die Richtlinien nach § 28 Abs 1, die Förderhöhe, die Einkommensgrenze des § 28 Abs 1 Z 2 und die Kürzung nach § 5a für Maßnahmen nach § 25 Abs 2
  Z 8 (§ 5a Abs 1; siehe `KtnWBFG.Foerderungswerber`): Ob die Person begünstigt ist, ist Eingabe.
* § 30 (Impulsprogramme, außer Kraft mit Ablauf des 31. Dezember 2024): Das Modell rechnet die Regelförderung; Vorhaben aus einem Impulsprogramm
  können abweichen.
* § 26 Abs 1 Z 6 (entfallen), § 25 Abs 2 Z 1 und 10 als eigene Voraussetzungen (Beratung, Qualitätssicherung).
-/

-- Modultabelle: §§ 25 bis 29 K-WBFG 2017 (Sanierungsförderung) | `alter_ausnahmen`, `flaeche_200_bis_2022`, `beratung_bis_2019`

namespace AustrianLawLean.KtnWBFG.Sanierung

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- § 25 Abs 2 Z 1 bis 11: die Förderbereiche. -/
inductive Bereich where
  | beratung
  | allgemein
  | waermeschutz
  | haustechnik
  | emissionen
  | barrierefrei
  | zuUmEinbau
  | erwerbBestand
  | mehrgeschossig
  | qualitaetssicherung
  | mobilitaet
  deriving DecidableEq, Repr

/-- Fassung der §§ 25 und 26 nach dem Tag des Antrags. -/
inductive Fassung where
  | f2018
  | f2019
  | f2023
  deriving DecidableEq, Repr

/-- Die Fassung am Tag `stichtag` (Antrag); `none` vor dem Geltungsbeginn am 1. Jänner 2018. -/
def fassung (stichtag : Datum) : Option Fassung :=
  if Datum.lt stichtag ⟨2018, 1, 1⟩ then none
  else if Datum.lt stichtag ⟨2019, 12, 10⟩ then some .f2018
  else if Datum.lt stichtag ⟨2023, 1, 1⟩ then some .f2019
  else some .f2023

/-- Wer den Antrag stellt (§ 27). -/
inductive Werber where
  | eigentuemer
  | bauberechtigter
  | verwalter
  /-- Mieter, Wohnungseigentümer oder (Mit-)Eigentümer, der eine Wohnung in seinem Haus selbst benützt. -/
  | wohnungsinhaber
  | beguenstigtePerson
  | sonstige
  deriving DecidableEq, Repr

/-- § 27 mit § 25 Abs 2 Z 8: Darf der Antragsteller die Förderung bekommen? Der Erwerb eines Bestandsobjekts wird nur begünstigten Personen
    gefördert (wer begünstigt ist, ist durch die Wahl von `beguenstigtePerson` vorausgesetzt). `inWohnung`: die Maßnahmen liegen innerhalb der
    Wohnung. -/
def werberErlaubt (w : Werber) (b : Bereich) (inWohnung : Bool) : Bool :=
  if b = .erwerbBestand then decide (w = .beguenstigtePerson)
  else
    match w with
    | .eigentuemer => true
    | .bauberechtigter => true
    | .verwalter => true
    | .wohnungsinhaber => inWohnung
    | .beguenstigtePerson => false
    | .sonstige => false

/-- Ein Sanierungsvorhaben. -/
structure Vorhaben where
  bereich : Bereich
  werber : Werber
  /-- § 27 Z 4: die Maßnahmen liegen innerhalb einer Wohnung. -/
  inWohnung : Bool
  /-- Tag der Einbringung des Förderantrags. -/
  antrag : Datum
  /-- Tag der Baubewilligung. -/
  baubewilligung : Datum
  /-- Tag der Bauvollendung (§ 39 Kärntner Bauordnung 1996). -/
  vollendung : Datum
  /-- Z 1 lit a: Nutzung alternativer Energiequellen. -/
  alternativeEnergie : Bool
  /-- Z 1 lit b: dient den Wohnbedürfnissen von Menschen mit Behinderung oder Pflegebedürftigen. -/
  behinderungOderPflege : Bool
  /-- Z 1 lit c: Anschluss an Fernwärme. -/
  fernwaerme : Bool
  /-- Z 1 lit d: Schäden nach § 3 Z 1 Katastrophenfondsgesetz, ohne Schneedruck und Hagel. -/
  katastrophenschaden : Bool
  /-- § 25 Abs 1 (seit 2023): überwiegend zu privaten Wohnzwecken genutzt. -/
  ueberwiegendPrivat : Bool
  /-- § 25 Abs 1 Z 3 und Abs 2 Z 8: Zahl der Wohnungen des Bestandsobjekts beim Erwerb. -/
  wohnungen : Nat
  /-- Abs 2 Z 8 (bis 2022): in einem Siedlungsschwerpunkt. -/
  siedlungsschwerpunkt : Bool
  /-- Abs 2 Z 8: energetische Mindeststandards oder zeitnahe energetische Sanierung. -/
  energetisch : Bool
  /-- § 26 Abs 1 Z 2: Räumlichkeiten entsprechen dem I. Abschnitt. -/
  abschnittEins : Bool
  /-- § 26 Abs 1 Z 2: regelmäßig und ganzjährig Hauptwohnsitz. -/
  hauptwohnsitz : Bool
  /-- § 26 Abs 2: gemeinnützige Betreuungsträger oder Wohnheim. -/
  betreuungOderHeim : Bool
  /-- § 26 Abs 1 Z 3 (bis 2022): Nutzfläche je Wohnung in m². -/
  flaecheM2 : Nat
  /-- § 26 Abs 1 Z 4: Erhaltung und Verbesserung der Bausubstanz, energieeffizient (Wertung). -/
  bausubstanz : Wertung
  /-- § 1 Abs 2 Z 11: Einbau eines eigenständigen, mit fossilen Brennstoffen betriebenen Heizungssystems. -/
  fossileHeizung : Bool
  /-- § 26 Abs 1 Z 5: Durchführung durch befugte Unternehmer. -/
  befugteUnternehmer : Bool
  /-- § 26 Abs 1 Z 7: mit Flächenwidmungs- und Bebauungsplänen vereinbar. -/
  widmungVereinbar : Bool
  /-- § 26 Abs 1 Z 8: Verpflichtung zum begrenzten Mietzins, falls vermietet wird. -/
  vermietung : Bool
  mietzinsBegrenzt : Bool
  /-- Energieberatung: durchgeführt, Maßnahmen energierelevant, Richtlinien verzichten (2018) oder verlangen (ab 2019). -/
  beratungDurchgefuehrt : Bool
  energierelevant : Bool
  richtlinienVerzicht : Bool
  richtlinienVerlangenBeratung : Bool
  /-- § 26 Abs 3: die Beratung vor Ort ist für die Beurteilung der Energieeffizienz zweckmäßig. -/
  beratungZweckmaessig : Bool
  deriving Repr

/-- Ausnahmen von den 20 Jahren, die keine Bedingung an das Alter stellen (lit b, c, d). -/
def altersfrei (f : Fassung) (v : Vorhaben) : Bool :=
  v.behinderungOderPflege || decide (v.bereich = .barrierefrei) || v.fernwaerme
  || decide (v.bereich = .allgemein ∨ v.bereich = .mehrgeschossig ∨ v.bereich = .mobilitaet)
  || (decide (f = .f2023) && v.katastrophenschaden)

/-- § 26 Abs 1 Z 1: erfüllt das Alter des Gebäudes die Voraussetzung? -/
def alterErfuellt (f : Fassung) (v : Vorhaben) : Bool :=
  altersfrei f v
  || (v.alternativeEnergie && Datum.le (Datum.plusJahre v.vollendung 5) v.antrag)
  || Datum.le (Datum.plusJahre v.baubewilligung 20) v.antrag

/-- Die Energieberatung nach der jeweiligen Fassung. -/
def beratungErfuellt (f : Fassung) (v : Vorhaben) : Bool :=
  match f with
  | .f2018 => v.beratungDurchgefuehrt || (!v.energierelevant && v.richtlinienVerzicht)
  | _ => !(v.energierelevant && v.beratungZweckmaessig && v.richtlinienVerlangenBeratung) || v.beratungDurchgefuehrt

/-- § 25 Abs 2 Z 8 (nur beim Erwerb von Bestandsobjekten): höchstens zwei Wohnungen, Energiestandard, bis 2022 Siedlungsschwerpunkt. -/
def erwerbErfuellt (f : Fassung) (v : Vorhaben) : Bool :=
  !decide (v.bereich = .erwerbBestand) ||
    (decide (v.wohnungen ≤ 2) && v.energetisch && (decide (f = .f2023) || v.siedlungsschwerpunkt))

/-- Alle Tatsachen der §§ 25 bis 27 (ohne die Wertung zur Bausubstanz). -/
def tatsachen (f : Fassung) (v : Vorhaben) : Bool :=
  werberErlaubt v.werber v.bereich v.inWohnung
  && erwerbErfuellt f v
  && (!decide (f = .f2023) || v.ueberwiegendPrivat)
  && alterErfuellt f v
  && v.abschnittEins && (v.hauptwohnsitz || v.betreuungOderHeim)
  && (decide (f = .f2023) || decide (v.flaecheM2 ≤ 200))
  && v.befugteUnternehmer && v.widmungVereinbar
  && (!v.vermietung || v.mietzinsBegrenzt)
  && beratungErfuellt f v
  && (!v.fossileHeizung || Datum.lt v.antrag ⟨2025, 1, 1⟩)

/-- §§ 25 bis 27: darf gefördert werden? `none`: Antrag vor 2018. -/
def foerderfaehig (v : Vorhaben) : Option Wertung :=
  (fassung v.antrag).map fun f => Wertung.und (Wertung.ofBool (tatsachen f v)) v.bausubstanz

/-- § 28 Abs 2: Braucht die Förderung die Auflage einheitlicher Vergabevorschriften (ohne bundesrechtliche Vergaberegeln)? `none` vor 2018.
    `verfahrenVorInkrafttreten`: Das Vergabeverfahren wurde schon vor 2018 durch einen außenwirksamen Akt eingeleitet (§ 50 Abs 8). -/
def vergabeauflage (stichtag : Datum) (verfahrenVorInkrafttreten bundesvergaberecht : Bool) (wohnungen schlafstellen : Nat) : Option Bool :=
  (fassung stichtag).map fun _ =>
    !verfahrenVorInkrafttreten && !bundesvergaberecht && (decide (18 ≤ wohnungen) || decide (18 ≤ schlafstellen))

/-- § 29: Förderungsarten der Sanierung. -/
inductive Art where
  | zuschuss
  | kredit
  | annuitaetenzuschuss
  | sonstige
  deriving DecidableEq, Repr

/-- § 29. -/
def artZulaessig (a : Art) : Bool := decide (a ≠ .sonstige)

/-! ## Beispiele -/

/-- Wärmeschutz im Eigenheim von 1980, Antrag 2026, alles erfüllt. -/
def beispielVorhaben : Vorhaben :=
  { bereich := .waermeschutz, werber := .eigentuemer, inWohnung := false, antrag := ⟨2026, 5, 4⟩, baubewilligung := ⟨1980, 3, 1⟩,
    vollendung := ⟨1982, 6, 1⟩, alternativeEnergie := false, behinderungOderPflege := false, fernwaerme := false, katastrophenschaden := false,
    ueberwiegendPrivat := true, wohnungen := 1, siedlungsschwerpunkt := false, energetisch := true, abschnittEins := true, hauptwohnsitz := true,
    betreuungOderHeim := false, flaecheM2 := 150, bausubstanz := .ja, fossileHeizung := false, befugteUnternehmer := true, widmungVereinbar := true, vermietung := false,
    mietzinsBegrenzt := false, beratungDurchgefuehrt := false, energierelevant := true, richtlinienVerzicht := false,
    richtlinienVerlangenBeratung := false, beratungZweckmaessig := true }

/-- Baubewilligung genau 20 Jahre vor dem Antrag (Mai 2006) und einen Tag später. -/
example : foerderfaehig { beispielVorhaben with baubewilligung := ⟨2006, 5, 4⟩ } = some .ja ∧
    foerderfaehig { beispielVorhaben with baubewilligung := ⟨2006, 5, 5⟩ } = some .nein := by decide +kernel
example : foerderfaehig { beispielVorhaben with antrag := ⟨2017, 12, 31⟩ } = none := by decide +kernel
example : foerderfaehig { beispielVorhaben with baubewilligung := ⟨2015, 1, 1⟩, alternativeEnergie := true, vollendung := ⟨2021, 5, 4⟩ } = some .ja ∧
    foerderfaehig { beispielVorhaben with baubewilligung := ⟨2015, 1, 1⟩, alternativeEnergie := true, vollendung := ⟨2021, 5, 5⟩ } = some .nein := by
  decide +kernel
example : foerderfaehig { beispielVorhaben with baubewilligung := ⟨2025, 1, 1⟩, katastrophenschaden := true } = some .ja := by decide +kernel
example : foerderfaehig { beispielVorhaben with antrag := ⟨2022, 5, 4⟩, baubewilligung := ⟨2015, 1, 1⟩, katastrophenschaden := true } =
    some .nein := by decide +kernel
example : foerderfaehig { beispielVorhaben with hauptwohnsitz := false } = some .nein ∧
    foerderfaehig { beispielVorhaben with hauptwohnsitz := false, betreuungOderHeim := true } = some .ja := by decide +kernel
example : foerderfaehig { beispielVorhaben with ueberwiegendPrivat := false } = some .nein ∧
    foerderfaehig { beispielVorhaben with ueberwiegendPrivat := false, antrag := ⟨2022, 12, 31⟩ } = some .ja := by decide +kernel
example : foerderfaehig { beispielVorhaben with werber := .wohnungsinhaber } = some .nein ∧
    foerderfaehig { beispielVorhaben with werber := .wohnungsinhaber, inWohnung := true } = some .ja ∧
    foerderfaehig { beispielVorhaben with werber := .sonstige } = some .nein ∧
    foerderfaehig { beispielVorhaben with werber := .beguenstigtePerson } = some .nein := by decide +kernel
example : foerderfaehig { beispielVorhaben with bereich := .erwerbBestand, werber := .beguenstigtePerson } = some .ja ∧
    foerderfaehig { beispielVorhaben with bereich := .erwerbBestand, werber := .beguenstigtePerson, wohnungen := 3 } = some .nein ∧
    foerderfaehig { beispielVorhaben with bereich := .erwerbBestand, werber := .beguenstigtePerson, energetisch := false } = some .nein ∧
    foerderfaehig { beispielVorhaben with bereich := .erwerbBestand, werber := .beguenstigtePerson, antrag := ⟨2022, 5, 4⟩ } = some .nein ∧
    foerderfaehig { { beispielVorhaben with bereich := .erwerbBestand, werber := .beguenstigtePerson } with
      antrag := ⟨2022, 5, 4⟩, siedlungsschwerpunkt := true } = some .ja := by decide +kernel
example : foerderfaehig { beispielVorhaben with vermietung := true } = some .nein ∧
    foerderfaehig { beispielVorhaben with vermietung := true, mietzinsBegrenzt := true } = some .ja := by decide +kernel
example : foerderfaehig { beispielVorhaben with bausubstanz := .offen } = some .offen := by decide +kernel
/-- Ein neuer Ölkessel: bis Ende 2024 kein Hindernis, ab 2025 unzulässig. -/
example : foerderfaehig { beispielVorhaben with bereich := .haustechnik, fossileHeizung := true, antrag := ⟨2024, 12, 31⟩ } = some .ja ∧
    foerderfaehig { beispielVorhaben with bereich := .haustechnik, fossileHeizung := true, antrag := ⟨2025, 1, 1⟩ } = some .nein := by
  decide +kernel
example : werberErlaubt .eigentuemer .erwerbBestand false = false ∧ werberErlaubt .beguenstigtePerson .erwerbBestand false = true := by
  decide
example : foerderfaehig { beispielVorhaben with befugteUnternehmer := false } = some .nein ∧
    foerderfaehig { beispielVorhaben with widmungVereinbar := false } = some .nein ∧
    foerderfaehig { beispielVorhaben with abschnittEins := false } = some .nein := by decide +kernel
example : foerderfaehig { beispielVorhaben with richtlinienVerlangenBeratung := true } = some .nein ∧
    foerderfaehig { beispielVorhaben with richtlinienVerlangenBeratung := true, beratungDurchgefuehrt := true } = some .ja ∧
    foerderfaehig { beispielVorhaben with richtlinienVerlangenBeratung := true, energierelevant := false } = some .ja ∧
    foerderfaehig { beispielVorhaben with richtlinienVerlangenBeratung := true, beratungZweckmaessig := false } = some .ja := by decide +kernel
example : vergabeauflage ⟨2026, 1, 1⟩ false false 18 0 = some true ∧ vergabeauflage ⟨2026, 1, 1⟩ false false 17 17 = some false ∧
    vergabeauflage ⟨2026, 1, 1⟩ false false 0 18 = some true ∧ vergabeauflage ⟨2026, 1, 1⟩ false true 30 0 = some false ∧
    vergabeauflage ⟨2018, 1, 2⟩ true false 30 0 = some false ∧ vergabeauflage ⟨2017, 12, 31⟩ false false 30 0 = none := by decide
example : artZulaessig .zuschuss = true ∧ artZulaessig .kredit = true ∧ artZulaessig .annuitaetenzuschuss = true ∧
    artZulaessig .sonstige = false := by decide

/-! ## Sätze -/

/-- § 26 Abs 1 Z 1 lit b und c: Für Barrierefreiheit, Behinderung oder Pflege, Fernwärme und die Bereiche Z 2, 9 und 11 kommt es auf das Alter des
    Gebäudes nicht an (in jeder Fassung). -/
theorem alter_ausnahmen (f : Fassung) (v : Vorhaben)
    (h : v.bereich = .barrierefrei ∨ v.behinderungOderPflege = true ∨ v.fernwaerme = true ∨ v.bereich = .allgemein
      ∨ v.bereich = .mehrgeschossig ∨ v.bereich = .mobilitaet) :
    alterErfuellt f v = true := by
  have : altersfrei f v = true := by
    rcases h with h | h | h | h | h | h <;> simp [altersfrei, h]
  simp [alterErfuellt, this]

example : alterErfuellt .f2018 { beispielVorhaben with fernwaerme := true, baubewilligung := ⟨2026, 1, 1⟩ } = true :=
  alter_ausnahmen _ _ (Or.inr (Or.inr (Or.inl rfl)))

/-- Die 200-m²-Grenze: bis Ende 2022 versagt eine Wohnung mit 201 m², seit 2023 nicht mehr. -/
theorem flaeche_200_bis_2022 :
    foerderfaehig { beispielVorhaben with flaecheM2 := 201, antrag := ⟨2022, 12, 31⟩ } = some .nein ∧
    foerderfaehig { beispielVorhaben with flaecheM2 := 200, antrag := ⟨2022, 12, 31⟩ } = some .ja ∧
    foerderfaehig { beispielVorhaben with flaecheM2 := 201, antrag := ⟨2023, 1, 1⟩ } = some .ja := by decide +kernel

/-- Die verpflichtende Energieberatung: bis 9. Dezember 2019 nötig, ab 10. Dezember 2019 nur, wenn die Richtlinien sie verlangen. -/
theorem beratung_bis_2019 :
    foerderfaehig { beispielVorhaben with antrag := ⟨2019, 12, 9⟩, baubewilligung := ⟨1980, 3, 1⟩ } = some .nein ∧
    foerderfaehig { beispielVorhaben with antrag := ⟨2019, 12, 10⟩ } = some .ja := by decide +kernel

end AustrianLawLean.KtnWBFG.Sanierung
