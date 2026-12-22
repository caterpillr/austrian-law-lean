import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.WEG.ErtraegnisseAbrechnung
import AustrianLawLean.WGG.Jahresabrechnung

/-!
# Abrechnungen bei Wohnungseigentum (§§ 19a, 19b, 19c, 19d WGG)

Fassung: RIS, geltende Fassung vom 22. Dezember 2026, CC BY 4.0, WGG (Gesetzesnummer `10011509`): § 19a (`NOR40216886`), § 19b (`NOR40080675`), § 19c (`NOR40080676`), § 19d (`NOR40177545`).

Zitate:
* **§ 19a WGG:**
  * § 19a Abs 1: „Die jährlichen Abrechnungen bei vermietetem Wohnungseigentum haben auf Grundlage des § 34 WEG 2002 nach Maßgabe des § 14e für das einzelne Wohnungseigentumsobjekt zu erfolgen.“
  * § 19a Abs 2 Satz 1: „Als Grundlage für eine ordentliche Einzelabrechnung gemäß Abs.1 haben die Bauvereinigung oder ein ihr nachfolgender Verwalter gemäß Abs. 4 die Abrechnung gemäß § 34 WEG 2002 zu gliedern in:“
  * § 19a Abs 2 lit a: „Betriebskosten im Sinne des § 21 Abs. 1 MRG – ausgenommen dessen Z 7,“
  * § 19a Abs 2 lit b: „öffentliche Abgaben im Sinne des § 21 Abs. 2 MRG,“
  * § 19a Abs 2 lit c: „Verwaltungskosten,“
  * § 19a Abs 2 lit d: „besondere Aufwendungen im Sinne des § 24 MRG,“
  * § 19a Abs 2 lit e: „Kosten der Erhaltung und Verbesserung sowie“
  * § 19a Abs 2 lit f: „die übrigen Aufwendungen, die gemäß § 14e dem Entgelt nicht zugrunde gelegt werden dürfen.“
  * § 19a Abs 3: „§ 19 Abs. 1 und 2 sind sinngemäß anzuwenden.“
  * § 19a Abs 4 Satz 1: „Verfügt die Bauvereinigung nicht mehr über die Mehrheit der Miteigentumsanteile oder wird sie vorher als Verwalterin durch das Gericht gemäß § 21 Abs. 3 zweiter Fall WEG 2002 abberufen, so kann die Eigentümergemeinschaft gemäß § 19 WEG 2002 auch eine andere natürliche oder juristische Person zum Verwalter bestellen.“
  * § 19a Abs 4 Satz 2: „Solange die Bauvereinigung über die Mehrheit der Miteigentumsanteile verfügt, ist § 37 Abs. 4 WEG 2002 für nachträgliche Übertragungen in das Wohnungseigentum anzuwenden, die nicht gemäß § 15c zugunsten der bisherigen Mieter oder sonstigen Nutzungsberechtigten mit einer zuvor mindestens fünfjährigen Miet- oder Nutzungsdauer erfolgen, Anstelle eines Gutachtens gemäß § 37 Abs. 4 WEG 2002 hat die Bauvereinigung diesen jedoch mit Angebotslegung eine Vorausschau gemäß § 20 Abs. 2 WEG 2002 zu übermitteln.“
* **§ 19b WGG:**
  * § 19b: „Im Fall einer nachträglichen Wohnungseigentumsbegründung hat die Bauvereinigung spätestens mit Legung der ersten Abrechnung gemäß § 19a für alle Miet- oder sonstigen Nutzungsgegenstände für den Zeitraum bis zur Wohnungseigentumsbegründung eine Abrechnung gemäß § 19 zu legen.“
* **§ 19c WGG:**
  * § 19c: „Die Bauvereinigung hat dem erwerbenden Mieter oder sonstigen Nutzungsberechtigten eines nach § 14e vermieteten Wohnungseigentumsobjekts für den Zeitraum bis zur Wohnungseigentumsübertragung spätestens mit der nächsten Abrechnung gemäß § 19a eine Zwischenabrechnung zu legen.“
* **§ 19d WGG:**
  * § 19d Abs 1 Satz 1: „Die Abrechnung gegenüber dem Mieter oder sonstigen Nutzungsberechtigten eines von der Bauvereinigung vermieteten Wohnungseigentumsobjekts ist jedenfalls als ordnungsgemäß gelegt anzusehen, wenn sie“
  * § 19d Abs 1 Z 1: „die vom Verwalter (§ 19a Abs. 4) der Bauvereinigung als Wohnungseigentümerin ordnungsgemäß gelegte Einzelabrechnung gemäß § 19a und“
  * § 19d Abs 1 Z 2 Satz 1: „a) die insgesamt auf die vermieteten Wohnungseigentumsobjekte entfallenden, angemessenen Beiträge zur Rücklage gemäß § 14d Abs. 1a,“
  * § 19d Abs 1 Z 2 lit b: „die Kosten gemäß § 14a für Maßnahmen im Inneren der Wohnungseigentumsobjekte“
  * § 19d Abs 1 Z 2 lit c: „die Aufwendungen für den Ersatz von Mieterinvestitionen gemäß § 20 Abs. 5 sowie“
  * § 19d Abs 1 Z 3: „eine Gegenüberstellung mit den vom Mieter oder sonstigen Nutzungsberechtigten geleisteten (zu leistenden) Zahlungen“
  * § 19d Abs 1 Schlussteil Satz 1: „enthält.“
  * § 19d Abs 1 Schlussteil Satz 2: „Im Übrigen ist § 19 Abs. 1 und 2 sinngemäß anzuwenden.“
  * § 19d Abs 2: „Zu den Beiträgen gemäß Abs. 1 Z 2 lit. a ist das (anteilige) Ausmaß der aus der Rücklage gemäß § 31 WEG 2002 für Erhaltung und Verbesserung verwendeten Beträge bekannt zu geben.“
  * § 19d Abs 3: „Der Bundesminister für Wirtschaft und Arbeit kann durch Verordnung auch nur diesbezügliche Teile von ÖNORMEN bezeichnen, die in besonderem Maß als Grund- und Vorlage für eine ordentliche Abrechnung gegenüber dem Wohnungseigentums-Mieter geeignet sind.“

* **§ 21 Abs 1 Z 7 MRG** (`NOR40008322`, zu lit a und c): „die im § 22 bestimmten Auslagen für die Verwaltung;“

## Übergangsrecht (§ 39, `NOR40268886`)

* **§ 39 Abs 31 lit a WGG** (vor dem 1. Jänner 2007 begründetes Wohnungseigentum): „ist für den Zeitraum bis 31. Dezember 2006 eine Schlussabrechnung gemäß § 19b spätestens bis zum 30. Juni 2007 zu legen; die § 14 Abs. 2b, § 14d Abs. 1a, §§ 14e, 14f, 19a, 19c und 19d sind ab 1. Jänner 2007 anzuwenden;“

Gerechnet ist die Frist der Schlussabrechnung (`schlussabrechnungAbs31Ende`); dass §§ 19a, 19c und 19d für solches Wohnungseigentum erst ab 1. Jänner 2007 gelten, ist nicht gerechnet. Die verlängerte Einwendungsfrist rechnet `WGG.Jahresabrechnung.anerkannt`.

## Rechtsprechung

Abgefragt am 22. Dezember 2026 (RIS Justiz): „WGG §19a“ (1 Treffer), „WGG §19b“ (0), „WGG §19c“ (1), „WGG §19d“ (0). 0 Treffer heißt nicht, dass es keine Rechtsprechung gibt. VwGH und VfGH nicht abgefragt.

Gerechnet:
* OGH **RS0134288** (`ECLI:AT:OGH0002:2023:RS0134288`, 5Ob188/22s; 2023-01-31): »wenn die Gemeinnützige Bauvereinigung nicht mehr Wohnungseigentümerin und damit auch nicht mehr Vermieterin eines Wohnungseigentumsobjekts ist.« (`AbrechnungWohnungseigentum.abrechnungspflicht19a`.)
* OGH **RS0125917** (`ECLI:AT:OGH0002:2010:RS0125917`, 5Ob267/09i; 2010-04-20): »Ein auf § 19c WGG gestützter Anspruch auf Legung einer Zwischenabrechnung ist im wohnrechtlichen Außerstreitverfahren geltend zu machen.« (`AbrechnungWohnungseigentum.wegZulaessig19c`.)

## Spannungen

**Wortlautfragen:**
* Lit a nimmt die Z 7 des § 21 Abs 1 MRG aus (Auslagen für die Verwaltung); sie gehört zu den Verwaltungskosten der lit c.
* § 19d Abs 1 Z 2 verlangt „angemessene“ Rücklagebeiträge; das ist Wertung.
* § 19d Abs 1 ist hinreichend („jedenfalls“); fehlt etwas, sagt der Satz nichts.

## Befunde

* **Gleiche Frist (`abrechnung_19a`):** § 34 WEG (sechs Monate) und § 19 Abs 1 (30. Juni) geben für das Kalenderjahr denselben Tag.
* **Mehrheit (`verwalter_grenzen`):** Genau die Hälfte der Anteile ist keine Mehrheit.

**Annahmen:** Die Verweise auf § 19 Abs 1 und 2 sind für die Frist als gleiches Fristende bewiesen (`jahresfrist_wie_34weg`); die übrigen Regeln stehen im Modul `WGG.Jahresabrechnung`. Die Anwendung von § 37 Abs 4 WEG wird festgestellt, nicht dessen Inhalt (siehe `WEG.BewerberAnsprueche`).

## Mutationstest

`tools/mutiere.py`, `-j 2`, 22. Dezember 2026: 58 Mutanten, 57 gültig, 56 getötet, 1 überlebt, 1 ungültig. Überlebt: 1. statt 30. Juni 2007 (beide rücken auf den 2. Juli, gleichwertig). Der Satz zur gleichen Jahresfrist vergleicht zwei fremde Funktionen.

## Nicht modelliert

* Die Anwendung der §§ 19a, 19c und 19d erst ab 1. Jänner 2007 für vor diesem Tag begründetes Wohnungseigentum (§ 39 Abs 31 lit a): Die Funktionen nehmen keinen Abrechnungszeitraum.
* @nicht-modelliert p19d/abs3: Verordnungsermächtigung zu ÖNORMEN ohne prüfbare Voraussetzung.
* Die Abrechnung nach § 34 WEG selbst (siehe `WEG.ErtraegnisseAbrechnung`) und das Entgelt nach § 14e (siehe `WGG.WohnungseigentumPreis`).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 19a bis 19d WGG, OGH RS0134288, RS0125917 | `jahresfrist_wie_34weg`, `abrechnung_19a`, `gliederung_19a`, `verwalter_grenzen`, `abs37_grenzen`, `schlussabrechnung_abs31_frist`, `abrechnung_19b_19c`, `abrechnung_19d_merkmale`

namespace AustrianLawLean.WGG.AbrechnungWohnungseigentum

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Fristende (Ende Fristkalender argKalender)
open AustrianLawLean.WEG.ErtraegnisseAbrechnung (abrechnungsfrist)
open AustrianLawLean.WGG.Jahresabrechnung (abrechnungsEnde)

/-! ## § 19a: Abrechnung bei vermietetem Wohnungseigentum -/

/-- § 19a Abs 1 mit RS0134288: Die Einzelabrechnung nach § 34 WEG ist für vermietetes Wohnungseigentum der Bauvereinigung zu legen;
    ist sie nicht mehr Wohnungseigentümerin und damit Vermieterin, besteht die Pflicht nicht.

    @key p19a/abs1 -/
def abrechnungspflicht19a (vermietetesWohnungseigentum bvNochEigentuemerin : Bool) : Wertung :=
  if !bvNochEigentuemerin then .nein else if vermietetesWohnungseigentum then .ja else .offen

/-- § 19a Abs 3 mit § 19 Abs 1 und 2 (sinngemäß), auch nach § 19d Abs 1 Schlussteil Satz 2: Die Einzelabrechnung nach § 34 WEG (sechs
    Monate nach Ablauf des Kalenderjahres, `ErtraegnisseAbrechnung.abrechnungsfrist`) und die Jahresfrist des § 19 (30. Juni,
    `Jahresabrechnung.abrechnungsEnde`) ergeben in jedem Jahr und Kalender dasselbe Ende.

    @key p19a/abs3 p19d/abs1/s1/satz2 -/
theorem jahresfrist_wie_34weg (k : Fristkalender) (jahr : Nat) : abrechnungsfrist k ⟨jahr, 12, 31⟩ = abrechnungsEnde k jahr := by
  have h : Datum.plusMonate ⟨jahr, 12, 31⟩ 6 = ⟨jahr + 1, 6, 30⟩ := by
    simp [Datum.plusMonate, AustrianLawLean.Grundlagen.Datum.tageImMonat]
  unfold abrechnungsfrist abrechnungsEnde
  rw [h]

/-- Aufwendungen, nach denen die Einzelabrechnung gegliedert ist. -/
inductive Aufwand where
  /-- Betriebskosten im Sinne des § 21 Abs 1 MRG, mit der Ziffer. -/
  | betriebskosten (ziffer : Nat)
  | oeffentlicheAbgabe
  | verwaltungskosten
  /-- Besondere Aufwendungen im Sinne des § 24 MRG. -/
  | besondereAufwendungen
  | erhaltungVerbesserung
  /-- Übrige Aufwendungen, die nach § 14e dem Entgelt nicht zugrunde gelegt werden dürfen. -/
  | uebrigeNichtEntgeltfaehig
  deriving DecidableEq, Repr

/-- Die Literae des Abs 2. -/
inductive Litera where
  | a | b | c | d | e | f
  deriving DecidableEq, Repr

/-- § 19a Abs 2: die Gliederung. Die Z 7 des § 21 Abs 1 MRG (Auslagen für die Verwaltung) ist von lit a ausgenommen und gehört zu lit c.

    @key p19a/abs2/satz1 p19a/abs2/lita p19a/abs2/litb p19a/abs2/litc p19a/abs2/litd p19a/abs2/lite p19a/abs2/litf -/
def gliederung : Aufwand → Litera
  | .betriebskosten z => if z = 7 then .c else .a
  | .oeffentlicheAbgabe => .b
  | .verwaltungskosten => .c
  | .besondereAufwendungen => .d
  | .erhaltungVerbesserung => .e
  | .uebrigeNichtEntgeltfaehig => .f

/-! ## § 19a Abs 4: Verwalter und Vorausschau -/

/-- Hat die Bauvereinigung die Mehrheit der Miteigentumsanteile? (`anteileBv * 2 > anteileGesamt`.) -/
def mehrheitDerAnteile (anteileBv anteileGesamt : Nat) : Bool := anteileGesamt < 2 * anteileBv

/-- § 19a Abs 4 Satz 1: Verfügt die Bauvereinigung nicht mehr über die Mehrheit oder wurde sie vorher als Verwalterin nach § 21 Abs 3 zweiter
    Fall WEG abberufen, kann die Eigentümergemeinschaft auch eine andere natürliche oder juristische Person bestellen; sonst sagt der Satz
    nichts.

    @key p19a/abs4/satz1 -/
def andererVerwalterBestellbar (anteileBv anteileGesamt : Nat) (abberufenNach21Abs3 : Bool) : Wertung :=
  if !mehrheitDerAnteile anteileBv anteileGesamt || abberufenNach21Abs3 then .ja else .offen

/-- Weg der Übertragung in das Wohnungseigentum. -/
inductive Uebertragungsweg where
  /-- § 15c zugunsten der bisherigen Mieter oder Nutzer, mit Beginn des Verhältnisses. -/
  | p15cAnBisherige (nutzungSeit : Datum)
  | andereNachtraegliche
  | sonstige
  deriving DecidableEq, Repr

/-- § 19a Abs 4 Satz 2: Solange die Bauvereinigung die Mehrheit hat, ist § 37 Abs 4 WEG für nachträgliche Übertragungen anzuwenden, die
    nicht gemäß § 15c zugunsten der bisherigen Mieter mit zuvor mindestens fünfjähriger Nutzungsdauer erfolgen; dabei tritt an die Stelle
    des Gutachtens die Vorausschau nach § 20 Abs 2 WEG mit der Angebotslegung. Der Satz ordnet die Anwendung nur für diesen Fall an und
    schließt § 37 Abs 4 WEG sonst nicht aus (offen). -/
def abs37Abs4Anwendbar (anteileBv anteileGesamt : Nat) (w : Uebertragungsweg) (angebot : Datum) : Wertung :=
  let angeordnet := mehrheitDerAnteile anteileBv anteileGesamt && match w with
    | .p15cAnBisherige seit => !Datum.le (Datum.plusJahre seit 5) angebot
    | .andereNachtraegliche => true
    | .sonstige => false
  if angeordnet then .ja else .offen

/-- § 19a Abs 4 Satz 2: Die Vorausschau ist mit der Angebotslegung zu übermitteln.

    @key p19a/abs4/satz2 -/
def vorausschauRechtzeitig (angebot uebermittelt : Datum) : Bool := Datum.le uebermittelt angebot

/-! ## §§ 19b und 19c: Abrechnung bei der Begründung -/

/-- § 39 Abs 31 lit a: Ende der Frist für die Schlussabrechnung bei vor 2007 begründetem Wohnungseigentum (30. Juni 2007; die Handlung
    rückt nach der Zivilrechtsregel). -/
def schlussabrechnungAbs31Ende (k : Fristkalender) : Ende :=
  AustrianLawLean.Grundlagen.Fristende.Regel.zivilrecht.ende k (Datum.toTag ⟨2007, 6, 30⟩)

/-- § 19b: Bei nachträglicher Wohnungseigentumsbegründung ist die Abrechnung nach § 19 für den Zeitraum bis dahin spätestens mit der ersten
    Abrechnung nach § 19a zu legen (am selben Tag noch).

    @key p19b/t1 -/
def abrechnungBisBegruendungRechtzeitig (gelegt ersteAbrechnung19a : Datum) : Bool := Datum.le gelegt ersteAbrechnung19a

/-- § 19c: Dem erwerbenden Mieter eines nach § 14e vermieteten Objekts ist spätestens mit der nächsten § 19a-Abrechnung eine
    Zwischenabrechnung zu legen; für andere sagt die Bestimmung nichts.

    @key p19c/t1 -/
def zwischenabrechnung (erwerbenderMieter nach14eVermietet : Bool) (gelegt : Option Datum) (naechsteAbrechnung19a : Datum) : Wertung :=
  if erwerbenderMieter && nach14eVermietet then
    match gelegt with
    | some t => Wertung.ofBool (Datum.le t naechsteAbrechnung19a)
    | none => .offen
  else .offen

/-- RS0125917: Der Anspruch auf Zwischenabrechnung ist im wohnrechtlichen Außerstreitverfahren geltend zu machen. -/
inductive Verfahrensweg where
  | ausserStreit
  | streitig
  deriving DecidableEq, Repr

/-- RS0125917: richtiger Verfahrensweg für den Anspruch nach § 19c. -/
def wegZulaessig19c : Verfahrensweg → Wertung
  | .ausserStreit => .ja
  | .streitig => .nein

/-! ## § 19d: Ordnungsgemäße Abrechnung gegenüber dem Mieter -/

/-- § 19d Abs 1 Z 1 bis 3: was die Abrechnung enthält. -/
structure Abrechnung19d where
  /-- Z 1: die vom Verwalter ordnungsgemäß gelegte Einzelabrechnung nach § 19a. -/
  einzelabrechnung19a : Bool
  /-- Z 2 lit a: die auf die vermieteten Objekte entfallenden angemessenen Rücklagebeiträge (Wertung der Angemessenheit). -/
  angemesseneRuecklagebeitraege : Wertung
  /-- Z 2 lit b: Kosten nach § 14a für Maßnahmen im Inneren. -/
  innenkosten14a : Bool
  /-- Z 2 lit c: Aufwendungen für den Ersatz von Mieterinvestitionen nach § 20 Abs 5. -/
  mieterinvestitionsersatz : Bool
  /-- Z 3: Gegenüberstellung mit den geleisteten (zu leistenden) Zahlungen. -/
  gegenueberstellungZahlungen : Bool
  deriving Repr

/-- § 19d Abs 1: Die Abrechnung ist jedenfalls ordnungsgemäß gelegt, wenn sie alles enthält; das ist hinreichend, fehlt etwas, sagt der Satz
    nichts.

    @key p19d/abs1/satz1 p19d/abs1/z1 p19d/abs1/z2/satz1 p19d/abs1/z2/litb p19d/abs1/z2/litc p19d/abs1/z3 p19d/abs1/s1/satz1 -/
def jedenfallsOrdnungsgemaess (a : Abrechnung19d) : Wertung :=
  if a.einzelabrechnung19a && a.innenkosten14a && a.mieterinvestitionsersatz && a.gegenueberstellungZahlungen then
    match a.angemesseneRuecklagebeitraege with
    | .ja => .ja
    | .nein => .offen
    | .offen => .offen
  else .offen

/-- § 19d Abs 2: Zu den Beiträgen nach Z 2 lit a ist das anteilige Ausmaß der aus der Rücklage nach § 31 WEG verwendeten Beträge
    bekanntzugeben.

    @key p19d/abs2 -/
def ruecklagenverwendungBekanntgegeben (verwendetCent : Nat) (bekanntgegebenCent : Option Nat) : Bool :=
  bekanntgegebenCent == some verwendetCent

/-! ## Sätze -/

/-- Pflicht nur, solange die Bauvereinigung Eigentümerin ist; die Frist wie § 19: 30. Juni, 2029 ein Samstag. -/
theorem abrechnung_19a :
    abrechnungspflicht19a true true = .ja ∧ abrechnungspflicht19a true false = .nein ∧ abrechnungspflicht19a false true = .offen ∧
    abrechnungsfrist (argKalender .offen) ⟨2028, 12, 31⟩ = .am (Datum.toTag ⟨2029, 7, 2⟩) := by decide +kernel

/-- Jeder Aufwand hat seine Litera, die Z 7 der Betriebskosten gehört zu lit c. -/
theorem gliederung_19a :
    gliederung (.betriebskosten 1) = .a ∧ gliederung (.betriebskosten 8) = .a ∧ gliederung (.betriebskosten 7) = .c ∧
    gliederung .oeffentlicheAbgabe = .b ∧ gliederung .verwaltungskosten = .c ∧ gliederung .besondereAufwendungen = .d ∧
    gliederung .erhaltungVerbesserung = .e ∧ gliederung .uebrigeNichtEntgeltfaehig = .f := by decide

/-- Mehrheit: genau die Hälfte reicht nicht; dann oder nach Abberufung ist ein anderer Verwalter bestellbar. -/
theorem verwalter_grenzen :
    mehrheitDerAnteile 501 1000 = true ∧ mehrheitDerAnteile 500 1000 = false ∧
    andererVerwalterBestellbar 500 1000 false = .ja ∧ andererVerwalterBestellbar 501 1000 false = .offen ∧
    andererVerwalterBestellbar 501 1000 true = .ja := by decide

/-- § 37 Abs 4 WEG: bei Übertragung an bisherige Mieter nach § 15c nur bei weniger als fünf Jahren angeordnet; ohne Mehrheit und sonst
    offen, nie verneint. -/
theorem abs37_grenzen :
    abs37Abs4Anwendbar 600 1000 (.p15cAnBisherige ⟨2021, 6, 1⟩) ⟨2026, 6, 1⟩ = .offen ∧
    abs37Abs4Anwendbar 600 1000 (.p15cAnBisherige ⟨2021, 6, 2⟩) ⟨2026, 6, 1⟩ = .ja ∧
    abs37Abs4Anwendbar 600 1000 .andereNachtraegliche ⟨2026, 6, 1⟩ = .ja ∧
    abs37Abs4Anwendbar 600 1000 .sonstige ⟨2026, 6, 1⟩ = .offen ∧
    abs37Abs4Anwendbar 500 1000 .andereNachtraegliche ⟨2026, 6, 1⟩ = .offen ∧
    vorausschauRechtzeitig ⟨2026, 6, 1⟩ ⟨2026, 6, 1⟩ = true ∧ vorausschauRechtzeitig ⟨2026, 6, 1⟩ ⟨2026, 6, 2⟩ = false := by decide

/-- § 39 Abs 31 lit a: Der 30. Juni 2007 ist ein Samstag, das Ende rückt auf den 2. Juli 2007. -/
theorem schlussabrechnung_abs31_frist :
    schlussabrechnungAbs31Ende (argKalender .offen) = .am (Datum.toTag ⟨2007, 7, 2⟩) := by decide +kernel

/-- §§ 19b und 19c: am Tag der Bezugsabrechnung noch rechtzeitig, danach nicht; § 19c nur für den erwerbenden Mieter eines nach § 14e
    vermieteten Objekts. -/
theorem abrechnung_19b_19c :
    abrechnungBisBegruendungRechtzeitig ⟨2027, 6, 30⟩ ⟨2027, 6, 30⟩ = true ∧
    abrechnungBisBegruendungRechtzeitig ⟨2027, 7, 1⟩ ⟨2027, 6, 30⟩ = false ∧
    zwischenabrechnung true true (some ⟨2027, 6, 30⟩) ⟨2027, 6, 30⟩ = .ja ∧
    zwischenabrechnung true true (some ⟨2027, 7, 1⟩) ⟨2027, 6, 30⟩ = .nein ∧
    zwischenabrechnung true true none ⟨2027, 6, 30⟩ = .offen ∧
    zwischenabrechnung false true (some ⟨2027, 6, 30⟩) ⟨2027, 6, 30⟩ = .offen ∧
    zwischenabrechnung true false (some ⟨2027, 6, 30⟩) ⟨2027, 6, 30⟩ = .offen ∧
    wegZulaessig19c .ausserStreit = .ja ∧ wegZulaessig19c .streitig = .nein := by decide

/-- Eine vollständige Abrechnung gegenüber dem Wohnungseigentums-Mieter. -/
def musterAbrechnung : Abrechnung19d :=
  { einzelabrechnung19a := true, angemesseneRuecklagebeitraege := .ja, innenkosten14a := true, mieterinvestitionsersatz := true,
    gegenueberstellungZahlungen := true }

/-- Jedes Merkmal einzeln: fehlt es, ist nicht gesagt, dass die Abrechnung ordnungsgemäß ist. -/
theorem abrechnung_19d_merkmale :
    jedenfallsOrdnungsgemaess musterAbrechnung = .ja ∧
    jedenfallsOrdnungsgemaess { musterAbrechnung with einzelabrechnung19a := false } = .offen ∧
    jedenfallsOrdnungsgemaess { musterAbrechnung with angemesseneRuecklagebeitraege := .nein } = .offen ∧
    jedenfallsOrdnungsgemaess { musterAbrechnung with angemesseneRuecklagebeitraege := .offen } = .offen ∧
    jedenfallsOrdnungsgemaess { musterAbrechnung with innenkosten14a := false } = .offen ∧
    jedenfallsOrdnungsgemaess { musterAbrechnung with mieterinvestitionsersatz := false } = .offen ∧
    jedenfallsOrdnungsgemaess { musterAbrechnung with gegenueberstellungZahlungen := false } = .offen ∧
    ruecklagenverwendungBekanntgegeben 5000 (some 5000) = true ∧ ruecklagenverwendungBekanntgegeben 5000 (some 4999) = false ∧
    ruecklagenverwendungBekanntgegeben 5000 none = false := by decide

end AustrianLawLean.WGG.AbrechnungWohnungseigentum
