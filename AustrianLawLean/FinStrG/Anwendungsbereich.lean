import AustrianLawLean.FinStrG.Geltung
import AustrianLawLean.StGB.Geltungsbereich

/-!
# Was ist ein Finanzvergehen, und wo ist es begangen? (§§ 1, 2, 3, 5 FinStrG)

Fassung: RIS, geltende Fassung am 23. Dezember 2026, CC BY 4.0. FinStrG § 1 `NOR40123205`, § 2 `NOR40216011`, § 3 `NOR40144871`, § 5 `NOR40088707`.

* **§ 1 Abs 1:** „Finanzvergehen sind die in den §§ 33 bis 52 mit Strafe bedrohten Taten (Handlungen oder Unterlassungen) natürlicher Personen. Finanzvergehen sind auch andere ausdrücklich mit Strafe bedrohte Taten, wenn sie in einem
  Bundesgesetz als Finanzvergehen oder als Finanzordnungswidrigkeiten bezeichnet sind.“
* **§ 1 Abs 2** (seit 31. Dezember 2005): „Nach Maßgabe des § 28a sind auch Verbände im Sinne des Verbandsverantwortlichkeitsgesetzes für Finanzvergehen verantwortlich.“
* **§ 1 Abs 3** (seit 1. Jänner 2011): „Vorsätzliche Finanzvergehen, die mit einer zwingend zu verhängenden Freiheitsstrafe von mehr als drei Jahren bedroht sind, sind Verbrechen im Sinne des § 17 Abs. 1 StGB.“
* **§ 2 Abs 1:** „Abgaben im Sinne dieses Artikels sind: a) die bundesrechtlich geregelten und die durch unmittelbar wirksame Rechtsvorschriften der Europäischen Union geregelten öffentlichen Abgaben sowie die bundesrechtlich geregelten
  Beiträge an öffentliche Fonds und an Körperschaften des öffentlichen Rechts, die nicht Gebietskörperschaften sind, soweit diese Abgaben und Beiträge bei Erhebung im Inland von Abgabenbehörden des Bundes zu erheben sind; b) die Grundsteuer
  und die Lohnsummensteuer; c) die in einem anderen Mitgliedstaat der Europäischen Union zu erhebende Einfuhrumsatzsteuer oder durch Rechtsvorschriften der Europäischen Union harmonisierte Verbrauchsteuern, sofern der Abgabenanspruch in
  Zusammenhang mit einem in diesem Staat begangenen Finanzvergehen, das im Inland verfolgt wird, entstanden ist; d) Umsatzsteuer, die in einem anderen Mitgliedstaat der Europäischen Union in Zusammenhang mit einem grenzüberschreitenden
  Umsatzsteuerbetrug (§ 40) entstanden ist, wenn die Tat im Inland verfolgt wird.“
* **§ 2 Abs 2 und 3:** „Die Stempel- und Rechtsgebühren und die Konsulargebühren sind – mit Ausnahme der Wettgebühren nach § 33 TP 17 Abs. 1 Z 1 GebG 1957 – keine Abgaben im Sinne des Abs. 1.“ „Monopol im Sinne dieses Artikels ist das
  Tabakmonopol.“
* **§ 3 Abs 1:** „Die Bestimmungen dieses Hauptstückes sind, soweit sich aus ihnen nicht anderes ergibt, unabhängig davon anzuwenden, ob das Finanzvergehen vom Gericht oder von der Finanzstrafbehörde zu ahnden ist.“ Die Funktionen zum
  Allgemeinen Teil haben deshalb keine Eingabe für die Behörde. **§ 3 Abs 2:** „Wo in diesem Bundesgesetz von Gerichten die Rede ist, sind darunter die ordentlichen Gerichte zu verstehen.“ Das Bundesfinanzgericht nennt das Gesetz deshalb eigens.
* **§ 5 Abs 1 und 2:** „Ein Finanzvergehen ist nur strafbar, wenn es im Inland begangen worden ist.“ „Ein Finanzvergehen ist im Inland begangen, wenn der Täter im Inland gehandelt hat oder hätte handeln sollen oder wenn der dem Tatbild
  entsprechende Erfolg im Inland eingetreten ist oder nach der Vorstellung des Täters hätte eintreten sollen. Wird das Finanzvergehen nicht im Inland, aber im Zollgebiet der Europäischen Union begangen und im Inland entdeckt oder wird es von
  einem österreichischen Staatsangehörigen im Ausland begangen oder wird es gegenüber einem auf Grund eines zwischenstaatlichen Vertrages im Ausland einschreitenden Organ einer Abgabenbehörde begangen, so gilt es als im Inland begangen.“
* **§ 5 Abs 3:** „Niemand darf wegen eines Finanzvergehens an einen fremden Staat ausgeliefert werden, und eine von einer ausländischen Behörde wegen eines solchen Vergehens verhängte Strafe darf im Inland nicht vollstreckt werden, es sei
  denn, dass in zwischenstaatlichen Verträgen oder in Bundesgesetzen anderes vorgesehen ist.“

## Ältere Fassungen

* **§ 2** seit 1. Mai 1993 (`NOR12051684`), 1995 (`NOR12054007`), 2011 (`NOR40123206`) und 23. Juli 2019. EU-Abgaben seit 1995, Wettgebühren und lit c seit 2011, lit d seit 23. Juli 2019. Monopole: bis Ende 1994 Branntwein, Salz und Tabak,
  dann bis Ende 2010 Alkohol, Salz und Tabak, seither nur Tabak. Vor dem 1. Mai 1993 ist das Ergebnis `offen`.
* **§ 5 Abs 2:** bis Ende 1994 (`NOR12043036`) war die einzige Gleichstellung das vorgeschobene Zollamt; Zollgebiet und Organe im Ausland seit 1995 (`NOR12054008`), Staatsangehörige seit 13. Jänner 1999 (`NOR12057360`). Bis 30. April 2004
  zählten auch Organe der Zollwache, seit 1. Mai 2004 (`NOR40047368`) nicht mehr; die Eingabe `gegenOrganImAusland` umfasst sie für die Zeit davor.
* **§ 5 Abs 3:** bis Ende 2007 nur „in zwischenstaatlichen Verträgen ausdrücklich“.

## Rechtsprechung

Abfragen am 23. Dezember 2026: ‚FinStrG § 1‘, ‚§ 2‘, ‚§ 5‘ bei OGH und VwGH, beim VfGH ohne Treffer. Entscheidungen des Bundesfinanzgerichts sind nicht durchsucht.

* **OGH RS0124510:** »Ausländische Steuern werden - anders als nach deutscher Rechtslage (§ 370 Abs 6 dAO) - vom FinStrG nicht erfasst.« (2009; seit 2011 gelten lit c und seit 2019 lit d als Ausnahmen.)
* **OGH RS0123622:** Auch die Auslandstat eines Staatsangehörigen erfasst nur österreichische oder durch unmittelbar wirksames EU-Recht geregelte Abgaben. Deshalb verbindet `erfasst` beide Fragen.
* **OGH RS0085997:** »Die in Stempelmarken zu entrichtende Beförderungssteuer ist keine Abgabe im Sinne des Art I FinStrG.«
* **OGH RS0086080:** Auch im Finanzstrafrecht gilt das Territorialprinzip.
* **VwGH 91/16/0084:** Die Wortfolge »oder nach der Vorstellung des Täters hätte eintreten sollen« bezieht sich »allein auf den Versuch«.

## Befunde

* **Der vorgestellte Erfolg zählt nur beim Versuch** (`vorgestellter_erfolg_nur_versuch`). `StGB.Geltungsbereich.inlandstat` fragt danach nicht; bei vollendeter Tat ohne Handlung und Erfolg im Inland gehen beide auseinander.
* **Gemeinde- und Landesabgaben sind bis auf Grundsteuer und Lohnsummensteuer keine Abgaben im Sinne des FinStrG** (`landesabgabe_nie`); für sie gelten die Strafbestimmungen der Abgabengesetze der Länder.
* **Ein Verbrechen braucht zwingende Freiheitsstrafe** (`verbrechen_grenzen`): Die Abgabenhinterziehung mit Freiheitsstrafe bis vier Jahre ist keines, weil die Freiheitsstrafe dort nicht zwingend ist.

## Nicht modelliert

* Welche einzelne Abgabe bundesrechtlich geregelt und von Bundesbehörden zu erheben ist: Eingabe.
* § 1 Abs 2 im Einzelnen (siehe `FinStrG/Verband.lean`); Zusammentreffen mit ausländischer Verfolgung.
* Welche Verträge und Gesetze Auslieferung oder Vollstreckung erlauben.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 1, 2, 3, 5 FinStrG (Finanzvergehen, Verbrechen, Abgabenbegriff, Monopole, Inlandstat, Auslieferung), OGH RS0124510, RS0123622, RS0085997, RS0086080, VwGH 91/16/0084 | `verbrechen_grenzen`, `abgaben_fassungen`, `landesabgabe_nie`, `inland_gleichstellung_fassungen`, `vorgestellter_erfolg_nur_versuch`

namespace AustrianLawLean.FinStrG.Anwendungsbereich

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.StGB.Geltungsbereich (Orte inlandstat)
open Geltung

/-! ## Finanzvergehen und Verbrechen (§ 1) -/

/-- Woher die Strafdrohung kommt. -/
inductive Strafdrohung where
  /-- §§ 33 bis 52. -/
  | finstrg33bis52
  /-- Ein anderes Bundesgesetz; `bezeichnet`: als Finanzvergehen oder Finanzordnungswidrigkeit bezeichnet. -/
  | anderesBundesgesetz (bezeichnet : Bool)
  /-- Ein Landesgesetz. -/
  | landesgesetz
  deriving DecidableEq, Repr

/-- § 1 Abs 1: Ist die mit Strafe bedrohte Tat ein Finanzvergehen? -/
def istFinanzvergehen : Strafdrohung → Bool
  | .finstrg33bis52 => true
  | .anderesBundesgesetz b => b
  | .landesgesetz => false

/-- Ausgewiesen (Fälle der Definition): Ein Bundesgesetz macht nur dann ein Finanzvergehen, wenn es die Tat so nennt; ein Landesgesetz nie. -/
theorem finanzvergehen_faelle :
    istFinanzvergehen .finstrg33bis52 = true ∧ istFinanzvergehen (.anderesBundesgesetz true) = true ∧ istFinanzvergehen (.anderesBundesgesetz false) = false ∧
    istFinanzvergehen .landesgesetz = false := by
  decide

/-- § 1 Abs 3: Ist das Finanzvergehen ein Verbrechen? `zwingend`: Die Freiheitsstrafe ist zwingend zu verhängen; `hoechstMonate`: Obergrenze der angedrohten Freiheitsstrafe. Vor 2011 kannte das FinStrG diese Einteilung nicht: `nein`. -/
def istVerbrechen (tat : Datum) (vorsaetzlich zwingend : Bool) (hoechstMonate : Nat) : Bool :=
  seit .novelle2011 tat && vorsaetzlich && zwingend && 36 < hoechstMonate

/-- Mehr als drei Jahre, zwingend, vorsätzlich, seit 1. Jänner 2011: jede Voraussetzung für sich. Genau drei Jahre genügen nicht. -/
theorem verbrechen_grenzen :
    istVerbrechen ⟨2026, 12, 23⟩ true true 60 = true ∧ istVerbrechen ⟨2026, 12, 23⟩ true true 37 = true ∧ istVerbrechen ⟨2026, 12, 23⟩ true true 36 = false ∧
    istVerbrechen ⟨2026, 12, 23⟩ true false 48 = false ∧ istVerbrechen ⟨2026, 12, 23⟩ false true 60 = false ∧
    istVerbrechen ⟨2011, 1, 1⟩ true true 60 = true ∧ istVerbrechen ⟨2010, 12, 31⟩ true true 60 = false := by
  decide +kernel

/-! ## Abgaben und Monopole (§ 2) -/

/-- Arten öffentlicher Lasten, nach denen § 2 unterscheidet. -/
inductive Abgabe where
  /-- Bundesrechtlich geregelte öffentliche Abgabe oder Beitrag an Fonds und Körperschaften; `bundesbehoerde`: von Abgabenbehörden des Bundes zu erheben. -/
  | bundesrechtlich (bundesbehoerde : Bool)
  /-- Durch unmittelbar wirksame Rechtsvorschriften der Europäischen Union geregelte Abgabe (Zoll). -/
  | unionsrechtlich (bundesbehoerde : Bool)
  /-- Lit b. -/
  | grundsteuer
  /-- Lit b. -/
  | lohnsummensteuer
  /-- Andere landesrechtlich geregelte Abgabe. -/
  | landesrechtlich
  /-- Lit c: Einfuhrumsatzsteuer oder harmonisierte Verbrauchsteuer eines anderen Mitgliedstaats; `zusammenhang`: mit einem dort begangenen, im Inland verfolgten Finanzvergehen. -/
  | fremdeEinfuhrOderVerbrauchsteuer (zusammenhang : Bool)
  /-- Lit d: Umsatzsteuer eines anderen Mitgliedstaats; `betrug`: aus einem im Inland verfolgten grenzüberschreitenden Umsatzsteuerbetrug (§ 40). -/
  | fremdeUmsatzsteuer (betrug : Bool)
  /-- Sonstige ausländische Steuer. -/
  | sonstigeAuslaendische
  /-- Abs 2: Stempel- oder Rechtsgebühr, ausgenommen Wettgebühren. -/
  | stempelOderRechtsgebuehr
  /-- Abs 2: Konsulargebühr. -/
  | konsulargebuehr
  /-- Abs 2: Wettgebühr nach § 33 TP 17 Abs 1 Z 1 GebG. -/
  | wettgebuehr
  deriving DecidableEq, Repr

/-- § 2 Abs 1 und 2: Ist das am Tag der Tat eine Abgabe im Sinne des FinStrG? Vor dem 1. Mai 1993 `offen` (Fassungen nicht verglichen). -/
def istAbgabe (tat : Datum) (a : Abgabe) : Wertung :=
  if Datum.lt tat ⟨1993, 5, 1⟩ then .offen
  else match a with
    | .bundesrechtlich b => ofBool b
    | .unionsrechtlich b => ofBool (b && seit .eu1995 tat)
    | .grundsteuer | .lohnsummensteuer => .ja
    | .fremdeEinfuhrOderVerbrauchsteuer z => ofBool (z && seit .novelle2011 tat)
    | .fremdeUmsatzsteuer b => ofBool (b && seit .umsatzsteuerbetrug2019 tat)
    | .wettgebuehr => ofBool (seit .novelle2011 tat)
    | .landesrechtlich | .sonstigeAuslaendische | .stempelOderRechtsgebuehr | .konsulargebuehr => .nein

/-- Grenztage und Bedingungen jeder Abgabenart. -/
theorem abgaben_fassungen :
    istAbgabe ⟨2026, 12, 23⟩ (.bundesrechtlich true) = .ja ∧ istAbgabe ⟨2026, 12, 23⟩ (.bundesrechtlich false) = .nein ∧
    istAbgabe ⟨1995, 1, 1⟩ (.unionsrechtlich true) = .ja ∧ istAbgabe ⟨1994, 12, 31⟩ (.unionsrechtlich true) = .nein ∧ istAbgabe ⟨1995, 1, 1⟩ (.unionsrechtlich false) = .nein ∧
    istAbgabe ⟨2026, 12, 23⟩ .grundsteuer = .ja ∧ istAbgabe ⟨2026, 12, 23⟩ .lohnsummensteuer = .ja ∧
    istAbgabe ⟨2011, 1, 1⟩ (.fremdeEinfuhrOderVerbrauchsteuer true) = .ja ∧ istAbgabe ⟨2010, 12, 31⟩ (.fremdeEinfuhrOderVerbrauchsteuer true) = .nein ∧
    istAbgabe ⟨2011, 1, 1⟩ (.fremdeEinfuhrOderVerbrauchsteuer false) = .nein ∧
    istAbgabe ⟨2019, 7, 23⟩ (.fremdeUmsatzsteuer true) = .ja ∧ istAbgabe ⟨2019, 7, 22⟩ (.fremdeUmsatzsteuer true) = .nein ∧ istAbgabe ⟨2019, 7, 23⟩ (.fremdeUmsatzsteuer false) = .nein ∧
    istAbgabe ⟨2011, 1, 1⟩ .wettgebuehr = .ja ∧ istAbgabe ⟨2010, 12, 31⟩ .wettgebuehr = .nein ∧
    istAbgabe ⟨1993, 5, 1⟩ .grundsteuer = .ja ∧ istAbgabe ⟨1993, 4, 30⟩ .grundsteuer = .offen := by
  decide +kernel

/-- **Satz:** Landesrechtlich geregelte Abgaben (außer Grundsteuer und Lohnsummensteuer), sonstige ausländische Steuern, Stempel-, Rechts- und Konsulargebühren sind seit 1. Mai 1993 an keinem Tag Abgaben im Sinne des FinStrG. -/
theorem landesabgabe_nie (tat : Datum) (h : Datum.lt tat ⟨1993, 5, 1⟩ = false) (a : Abgabe) (ha : a ∈ [Abgabe.landesrechtlich, .sonstigeAuslaendische, .stempelOderRechtsgebuehr, .konsulargebuehr]) :
    istAbgabe tat a = .nein := by
  simp only [List.mem_cons, List.not_mem_nil, or_false] at ha
  rcases ha with rfl | rfl | rfl | rfl <;> simp [istAbgabe, h]

/-- Monopole, die § 2 Abs 3 seit 1993 nennt oder nannte. -/
inductive Monopol where
  | tabak | salz | branntwein | alkohol
  deriving DecidableEq, Repr

/-- § 2 Abs 3: Zählt das Monopol am Tag der Tat? Vor dem 1. Mai 1993 `offen`. -/
def istMonopol (tat : Datum) (m : Monopol) : Wertung :=
  if Datum.lt tat ⟨1993, 5, 1⟩ then .offen
  else match m with
    | .tabak => .ja
    | .salz => ofBool (!seit .novelle2011 tat)
    | .branntwein => ofBool (!seit .eu1995 tat)
    | .alkohol => ofBool (seit .eu1995 tat && !seit .novelle2011 tat)

/-- Grenztage der Monopole. -/
theorem monopol_fassungen :
    istMonopol ⟨2026, 12, 23⟩ .tabak = .ja ∧ istMonopol ⟨2010, 12, 31⟩ .salz = .ja ∧ istMonopol ⟨2011, 1, 1⟩ .salz = .nein ∧
    istMonopol ⟨1994, 12, 31⟩ .branntwein = .ja ∧ istMonopol ⟨1995, 1, 1⟩ .branntwein = .nein ∧
    istMonopol ⟨1994, 12, 31⟩ .alkohol = .nein ∧ istMonopol ⟨1995, 1, 1⟩ .alkohol = .ja ∧ istMonopol ⟨2010, 12, 31⟩ .alkohol = .ja ∧ istMonopol ⟨2011, 1, 1⟩ .alkohol = .nein ∧
    istMonopol ⟨1993, 5, 1⟩ .tabak = .ja ∧ istMonopol ⟨1993, 4, 30⟩ .tabak = .offen := by
  decide +kernel

/-! ## Inlandstat (§ 5) -/

/-- Eine Tat mit ihren Orten und den Umständen, die § 5 Abs 2 Satz 2 nennt oder nannte. -/
structure Tatort where
  /-- Orte der Handlung, des Erfolgs und des vorgestellten Erfolgs. -/
  orte : Orte
  /-- Die Tat ist beim Versuch geblieben. -/
  versuch : Bool
  /-- Im Zollgebiet der Europäischen Union begangen. -/
  zollgebiet : Bool
  /-- Im Inland entdeckt. -/
  imInlandEntdeckt : Bool
  /-- Der Täter ist österreichischer Staatsangehöriger. -/
  staatsangehoeriger : Bool
  /-- Gegenüber einem auf Grund eines zwischenstaatlichen Vertrages im Ausland einschreitenden Organ einer Abgabenbehörde begangen. -/
  gegenOrganImAusland : Bool
  /-- Bei einem vorgeschobenen Zollamt begangen (nur bis Ende 1994). -/
  vorgeschobenesZollamt : Bool

/-- § 5 Abs 2 Satz 1: Handlung oder Erfolg im Inland; der vorgestellte Erfolg nur beim Versuch (VwGH 91/16/0084). -/
def tatortImInland (t : Tatort) : Bool :=
  t.orte.handlung.any id || t.orte.erfolg.any id || (t.versuch && t.orte.vorgestellt.any id)

/-- § 5 Abs 2 Satz 2: Gilt die Auslandstat als im Inland begangen? -/
def giltAlsInland (tat : Datum) (t : Tatort) : Bool :=
  if seit .eu1995 tat then
    (t.zollgebiet && t.imInlandEntdeckt) || (t.staatsangehoeriger && seit .staatsangehoerige1999 tat) || t.gegenOrganImAusland
  else t.vorgeschobenesZollamt

/-- § 5 Abs 1 und 2: Ist das Finanzvergehen im Inland begangen? Vor dem 1. Jänner 1976 sind die Fassungen nicht verglichen: `offen`. -/
def imInlandBegangen (tat : Datum) (t : Tatort) : Wertung :=
  if Datum.lt tat ⟨1976, 1, 1⟩ then .offen else ofBool (tatortImInland t || giltAlsInland tat t)

/-- Eine Tat, bei der alles im Ausland geschehen ist. -/
def beispielAusland : Tatort := ⟨⟨[false], [false], [false]⟩, false, false, false, false, false, false⟩

/-- Jede Gleichstellung mit ihrem ersten und letzten Tag; Entdeckung im Inland allein oder Zollgebiet allein genügt nicht. -/
theorem inland_gleichstellung_fassungen :
    imInlandBegangen ⟨2026, 12, 23⟩ beispielAusland = .nein ∧
    imInlandBegangen ⟨1995, 1, 1⟩ { beispielAusland with zollgebiet := true, imInlandEntdeckt := true } = .ja ∧
    imInlandBegangen ⟨1994, 12, 31⟩ { beispielAusland with zollgebiet := true, imInlandEntdeckt := true } = .nein ∧
    imInlandBegangen ⟨2026, 12, 23⟩ { beispielAusland with zollgebiet := true } = .nein ∧ imInlandBegangen ⟨2026, 12, 23⟩ { beispielAusland with imInlandEntdeckt := true } = .nein ∧
    imInlandBegangen ⟨1999, 1, 13⟩ { beispielAusland with staatsangehoeriger := true } = .ja ∧ imInlandBegangen ⟨1999, 1, 12⟩ { beispielAusland with staatsangehoeriger := true } = .nein ∧
    imInlandBegangen ⟨1995, 1, 1⟩ { beispielAusland with gegenOrganImAusland := true } = .ja ∧ imInlandBegangen ⟨1994, 12, 31⟩ { beispielAusland with gegenOrganImAusland := true } = .nein ∧
    imInlandBegangen ⟨1994, 12, 31⟩ { beispielAusland with vorgeschobenesZollamt := true } = .ja ∧ imInlandBegangen ⟨1995, 1, 1⟩ { beispielAusland with vorgeschobenesZollamt := true } = .nein ∧
    imInlandBegangen ⟨1976, 1, 1⟩ beispielAusland = .nein ∧ imInlandBegangen ⟨1975, 12, 31⟩ beispielAusland = .offen := by
  decide +kernel

/-- Handlung oder Erfolg an einem einzigen Ort im Inland genügt, bei mehreren Orten irgendeiner. -/
theorem tatort_faelle :
    tatortImInland { beispielAusland with orte := ⟨[false, true], [false], []⟩ } = true ∧ tatortImInland { beispielAusland with orte := ⟨[false], [true, false], []⟩ } = true ∧ tatortImInland { beispielAusland with orte := ⟨[false], [false], []⟩ } = false := by
  decide

/-- **Befund (VwGH 91/16/0084):** Sollte der Erfolg nur nach der Vorstellung des Täters im Inland eintreten, zählt das beim Versuch, nicht bei der vollendeten Tat. Die Regel des StGB-Moduls macht diesen Unterschied nicht. -/
theorem vorgestellter_erfolg_nur_versuch :
    tatortImInland { beispielAusland with orte := ⟨[false], [], [true]⟩, versuch := true } = true ∧ tatortImInland { beispielAusland with orte := ⟨[false], [false], [true]⟩, versuch := false } = false ∧
    inlandstat ⟨[false], [false], [true]⟩ = true := by
  decide

/-- **Satz:** Beim Versuch stimmt § 5 Abs 2 Satz 1 mit der Regel des StGB-Moduls überein. -/
theorem versuch_wie_stgb (t : Tatort) (h : t.versuch = true) : tatortImInland t = inlandstat t.orte := by
  simp [tatortImInland, inlandstat, h]

/-- § 2 mit § 5 (OGH RS0123622): Erfasst das FinStrG die Tat? Beides ist nötig: eine Abgabe im Sinne des § 2 und eine Inlandstat. -/
def erfasst (tat : Datum) (a : Abgabe) (t : Tatort) : Wertung := Wertung.und (istAbgabe tat a) (imInlandBegangen tat t)

/-- Hinterzieht ein Österreicher im Ausland eine ausländische Einkommensteuer, erfasst das FinStrG die Tat nicht; hinterzieht er dort eine österreichische Abgabe, schon. -/
theorem auslandstat_staatsangehoeriger :
    erfasst ⟨2026, 12, 23⟩ .sonstigeAuslaendische { beispielAusland with staatsangehoeriger := true } = .nein ∧
    erfasst ⟨2026, 12, 23⟩ (.bundesrechtlich true) { beispielAusland with staatsangehoeriger := true } = .ja ∧
    erfasst ⟨2026, 12, 23⟩ (.bundesrechtlich true) beispielAusland = .nein := by
  decide +kernel

/-- § 5 Abs 3: Dürfen Auslieferung und Vollstreckung einer ausländischen Strafe erfolgen? Bis Ende 2007 nur auf Grund eines Staatsvertrags, seit 1. Jänner 2008 auch auf Grund eines Bundesgesetzes. Maßgebend ist der Tag der
    Entscheidung darüber. -/
def auslieferungErlaubt (tag : Datum) (vertragErlaubt gesetzErlaubt : Wertung) : Wertung :=
  Wertung.oder vertragErlaubt (Wertung.und gesetzErlaubt (ofBool (seit .auslieferung2008 tag)))

/-- Ohne Vertrag und Gesetz nie; das Gesetz zählt erst seit 1. Jänner 2008. -/
theorem auslieferung_faelle :
    auslieferungErlaubt ⟨2026, 12, 23⟩ .nein .nein = .nein ∧ auslieferungErlaubt ⟨2008, 1, 1⟩ .nein .ja = .ja ∧ auslieferungErlaubt ⟨2007, 12, 31⟩ .nein .ja = .nein ∧
    auslieferungErlaubt ⟨2007, 12, 31⟩ .ja .nein = .ja ∧ auslieferungErlaubt ⟨2026, 12, 23⟩ .offen .nein = .offen ∧ auslieferungErlaubt ⟨2026, 12, 23⟩ .nein .offen = .offen := by
  decide +kernel

end AustrianLawLean.FinStrG.Anwendungsbereich
