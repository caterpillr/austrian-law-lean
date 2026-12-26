import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum

/-!
# Burgenländisches Camping- und Mobilheimplatzgesetz: Ansuchen, Nachbarn, Bewilligung, Zuverlässigkeit und Zwangsmaßnahmen (§§ 2, 5 bis 12, 16, 17 BgldCampG)

Fassung: RIS, Landesrecht Burgenland, Fassung vom 23. Dezember 2026 und künftige Fassung vom 1. Jänner 2027 (LGBl. Nr. 91/2026), CC BY 4.0. Gesetzesnummer `10000156`. Dokumentnummern bis 31. Dezember 2026 / ab 1. Jänner 2027: § 2 `LBG40003952` / `LBG40029881`, § 6 `LBG40003956` / `LBG40029885`, § 7 `LBG40015414` / `LBG40029886`, § 8 `LBG40015415` / `LBG40029887`, § 9 `LBG40015416` / `LBG40029888`, § 10 `LBG40015417` / `LBG40029889`, § 11 `LBG40019959` / `LBG40029890`, § 12 `LBG40003962` / `LBG40029891`, § 16 `LBG40003965` / `LBG40029895`, § 17 `LBG12002699` / `LBG40029896`.

Zitate (wörtlich):
* **§ 2 Abs 1, Fassung vom 23. Dezember 2026:** „Campingplätze dürfen nur auf Flächen errichtet werden, die im Flächenwidmungsplan als Grünfläche - Campingplatz gewidmet sind.“
* **§ 6 Abs 2, Fassung vom 23. Dezember 2026:** „Die im Abs. 1 Z 1 - 3 angeführten Unterlagen sind in vierfacher Ausfertigung vorzulegen.“
* **§ 7 Abs 4, Fassung vom 23. Dezember 2026:** „Nachbarn im Sinne des Abs. 1 sind die Eigentümer der im Umkreis von 100 m, gemessen von der Grenze des Campingplatzes, gelegenen Grundstücke.“
* **§ 7 Abs 4, Fassung vom 1. Jänner 2027:** „Nachbarn im Sinne des Abs. 1 sind die Eigentümer der im Umkreis von 15 m, gemessen von der Grenze des Campingplatzes, gelegenen Grundstücke.“
* **§ 10, Fassung vom 23. Dezember 2026:** „Soweit solche Auflagen nicht zur Vermeidung einer Gefährdung des Lebens oder der Gesundheit der im § 2 Abs. 2 genannten Personen notwendig sind, müssen diese Auflagen für den Inhaber des Campingplatzes wirtschaftlich zumutbar sein.“
* **§ 11 Abs 2, Fassung vom 23. Dezember 2026:** „Im Falle des Abs. 1 lit. b ist die Untersagung des Betriebes nur anzudrohen oder der Betrieb nur für eine bestimmte Zeit zu untersagen, wenn nach den Umständen des Falles erwartet werden kann, daß diese Maßnahme zur Sicherung eines späteren einwandfreien Verhaltens ausreicht.“
* **§ 16 Abs 3, Fassung vom 23. Dezember 2026:** „Ist der gemäß Abs. 2 Verpflichtete nicht feststellbar oder kann er zur Durchführung der Maßnahmen nicht verhalten werden, so ist der Auftrag dem Eigentümer der Liegenschaft, auf der sich der Campingplatz befindet, zu erteilen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Stichtage

`stichtag` ist der Tag, an dem die Behörde entscheidet bzw. handelt. Vor dem Geltungsbeginn der gelesenen Fassung des jeweiligen Paragraphen antworten die Funktionen mit `none` oder `offen`: §§ 2, 6, 12, 16 seit 29. Jänner 2004, §§ 7, 8, 9, 10 seit 1. Jänner 2014, § 11 seit 17. Juli 2018, § 17 seit 1. März 1983. Ab 1. Jänner 2027 gelten die Fassungen LGBl. Nr. 91/2026. Ob auf ein Verfahren, das am 1. Jänner 2027 anhängig ist, die alte oder die neue Fassung anzuwenden ist, sagt § 31 der neuen Fassung nicht (Abs 1 spricht vom Inkrafttreten „dieses Gesetzes“, also 1983); das Modell nimmt den Tag der Entscheidung (**Lesart**).

## Rechtsprechung

Abfragen am 26. Dezember 2026 (VwGH, VfGH, LVwG, Norm ‚Camping- und Mobilheimplatzgesetz‘): 0 Treffer. Volltextsuche ‚Mobilheimplatz‘: VwGH 92/06/0180 (1994; Adressat eines Auftrags, siehe `BgldCampG.Begriff`) und 92/06/0188. Von den beiden ist 92/06/0188 eine Zurückweisung wegen Verspätung und sagt zum Adressaten eines Auftrags nichts. LVwG Burgenland E 217/14/2025.001/004 vom 20. März 2025 (Wasserleitungsgebühr, betrifft die hier gerechneten Regeln nicht). Keine Entscheidung zu §§ 2, 5 bis 12, 16 und 17 gefunden.

## Befunde

* **Der Nachbarkreis schrumpft ab 2027 von 100 m auf 15 m (`nachbarkreis_2027`):** Die Eigentümer eines Grundstücks in 50 m Abstand sind bis 31. Dezember 2026 Nachbarn und Parteien, ab 1. Jänner 2027 nicht mehr.
* **Die Widmung wird weiter (`widmung_2027`):** Neben ‚Grünfläche - Campingplatz‘ reicht ab 2027 auch Baugebiet für Erholungs- oder Tourismuseinrichtungen.
* **Die Wiederholungstäterin darf nicht sofort gesperrt werden (`nur_drohen_bei_besserung`):** Beruht die Unzuverlässigkeit nur auf drei Bestrafungen und ist Besserung zu erwarten, ist die Untersagung nur anzudrohen oder befristet auszusprechen.
* **Fünf Jahre nach einer Verurteilung (`fuenf_jahre_grenze`):** Am Jahrestag selbst ist offen, ob die Verurteilung noch „innerhalb der letzten fünf Jahre“ liegt.
* **Zuerst Verfahrensanordnung, dann Bescheid (`erst_auffordern`):** Ohne Bewilligung wird nach § 16 Abs 1 erst nach fruchtlosem Ablauf der gesetzten Frist geschlossen; bei unmittelbar drohender Gefahr sofort (Abs 2).

**Mutmaßliche Fehler im Text ab 2027** (nicht im Modell entschieden): § 16 Abs 2 nennt weiterhin die ‚öffentlichen Interessen nach § 2 Abs. 2‘ und § 18 Abs 2 lässt ‚§ 2 Abs. 2 sinngemäß‘ gelten; in der neuen Fassung regelt § 2 Abs 2 die Widmung von Wohnmobilstellplätzen, die Anforderungen an die Anlage stehen in Abs 4 (§ 10 wurde entsprechend angepasst). In § 16 Abs 1 fehlt nach „erforderliche Bewilligung oder Anzeige, für die keine Untersagung der Behörde vorliegt,“ das Prädikat des Bedingungssatzes; das Modell liest ‚vorliegt‘ für beide.

**Annahmen (Lesarten):** (1) ‚Im Umkreis von 100 m‘ bzw. ‚15 m‘ schließt die Grenze ein. (2) Ob die Umstände des § 11 Abs 1 vorliegen (Verurteilung, Befürchtung, Verhalten) sind Eingaben. (3) § 11 Abs 1 nennt ‚die gleiche oder eine ähnliche Straftat‘ als Befürchtung nur bei der Verurteilung (lit a bzw. Z 1).

## Geltungsbeginn

Siehe ‚Stichtage‘; die neuen Fassungen sind mit § 32 Abs 5 der Fassung ab 2027 seit 1. Jänner 2027 in Kraft.

## Nicht modelliert

Der Inhalt der Unterlagen nach § 6 Abs 1 außer Anzahl und Form, die Verhandlung selbst (§ 7 Abs 1 und 3, Einigung nach Abs 5), die Parteistellung der Standortgemeinde, die Höhe der Zumutbarkeit und die Anwendung auf juristische Personen (§ 11 Abs 3) außer als Eingabe, die Vorkehrungen nach § 17 Abs 1 und 3 (Zustand der Liegenschaft).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 2, 6 bis 12, 16, 17 BgldCampG: Widmung, Nachbarn, Bewilligung, Zuverlässigkeit, Zwangsmaßnahmen | `nachbarkreis_2027`, `widmung_2027`, `nur_drohen_bei_besserung`, `fuenf_jahre_grenze`, `erst_auffordern`

namespace AustrianLawLean.BgldCampG.Verfahren

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- Die Novelle LGBl. Nr. 91/2026 gilt ab 1. Jänner 2027. -/
def ab2027 (d : Datum) : Bool := Datum.le ⟨2027, 1, 1⟩ d

/-! ## Widmung (§ 2 Abs 1) und Unterlagen (§ 6 Abs 2) -/

/-- Widmung im Flächenwidmungsplan. `erholungTourismus`: Baugebiet für Erholungs- oder Tourismuseinrichtungen (§ 33 Abs 3 Z 7 lit a und b Bgld. RPG 2019). -/
inductive Widmung where
  | gruenflaecheCampingplatz
  | erholungTourismus
  | sonstige
  deriving DecidableEq

/-- § 2 Abs 1: Passt die Widmung für einen Campingplatz? Vor 29. Jänner 2004 `none`. -/
def campingWidmungPasst (stichtag : Datum) (w : Widmung) : Option Bool :=
  if Datum.lt stichtag ⟨2004, 1, 29⟩ then none
  else some (w == .gruenflaecheCampingplatz || (ab2027 stichtag && w == .erholungTourismus))

theorem widmung_2027 :
    campingWidmungPasst ⟨2026, 12, 31⟩ .erholungTourismus = some false ∧
      campingWidmungPasst ⟨2027, 1, 1⟩ .erholungTourismus = some true ∧
      campingWidmungPasst ⟨2027, 1, 1⟩ .sonstige = some false ∧
      campingWidmungPasst ⟨2026, 12, 23⟩ .gruenflaecheCampingplatz = some true ∧
      campingWidmungPasst ⟨2004, 1, 28⟩ .gruenflaecheCampingplatz = none := by
  decide

/-- § 7 Abs 2: Widerspricht die Fläche der Widmung, ist das Ansuchen ohne mündliche Verhandlung abzuweisen. Vor 1. Jänner 2014 `none`. -/
def abweisungOhneVerhandlung (stichtag : Datum) (w : Widmung) : Option Bool :=
  if Datum.lt stichtag ⟨2014, 1, 1⟩ then none
  else (campingWidmungPasst stichtag w).map (!·)

theorem abweisung_beispiel :
    abweisungOhneVerhandlung ⟨2026, 12, 23⟩ .erholungTourismus = some true ∧
      abweisungOhneVerhandlung ⟨2027, 3, 1⟩ .erholungTourismus = some false ∧
      abweisungOhneVerhandlung ⟨2013, 12, 31⟩ .sonstige = none := by
  decide

/-- § 6 Abs 2: Zahl der Ausfertigungen der Unterlagen nach Abs 1 Z 1 bis 3 (bis 2026 vier, ab 2027 drei und zusätzlich digital). -/
def ausfertigungen (stichtag : Datum) : Option (Nat × Bool) :=
  if Datum.lt stichtag ⟨2004, 1, 29⟩ then none
  else if ab2027 stichtag then some (3, true) else some (4, false)

theorem ausfertigungen_2027 :
    ausfertigungen ⟨2026, 12, 31⟩ = some (4, false) ∧ ausfertigungen ⟨2027, 1, 1⟩ = some (3, true) := by
  decide

/-! ## Nachbarn (§ 7 Abs 4) -/

/-- § 7 Abs 4: Radius in Metern, gemessen von der Grenze des Campingplatzes. Vor 1. Jänner 2014 `none`. -/
def nachbarkreisMeter (stichtag : Datum) : Option Nat :=
  if Datum.lt stichtag ⟨2014, 1, 1⟩ then none
  else if ab2027 stichtag then some 15 else some 100

/-- § 7 Abs 4: Ist der Eigentümer eines Grundstücks in `abstandMeter` Nachbar? -/
def istNachbar (stichtag : Datum) (abstandMeter : Nat) : Option Bool :=
  (nachbarkreisMeter stichtag).map (fun r => decide (abstandMeter ≤ r))

theorem nachbarkreis_2027 :
    istNachbar ⟨2026, 12, 31⟩ 50 = some true ∧ istNachbar ⟨2027, 1, 1⟩ 50 = some false ∧
      istNachbar ⟨2026, 12, 31⟩ 100 = some true ∧ istNachbar ⟨2026, 12, 31⟩ 101 = some false ∧
      istNachbar ⟨2027, 1, 1⟩ 15 = some true ∧ istNachbar ⟨2027, 1, 1⟩ 16 = some false ∧
      istNachbar ⟨2013, 12, 31⟩ 5 = none := by
  decide

/-- Wer ab 2027 Nachbar ist, wäre es auch nach der früheren Fassung gewesen: Die Novelle engt den Kreis nur ein. -/
theorem nachbar_2027_enger (d e : Datum) (m : Nat)
    (hd : Datum.lt d ⟨2014, 1, 1⟩ = false) (hd2 : ab2027 d = false)
    (he : Datum.lt e ⟨2014, 1, 1⟩ = false) (he2 : ab2027 e = true)
    (h : istNachbar e m = some true) : istNachbar d m = some true := by
  simp only [istNachbar, nachbarkreisMeter, hd, hd2, he, he2, Bool.false_eq_true, ite_false, ite_true,
    Option.map_some, Option.some.injEq, decide_eq_true_eq] at h ⊢
  omega

example : istNachbar ⟨2020, 1, 1⟩ 10 = some true :=
  nachbar_2027_enger ⟨2020, 1, 1⟩ ⟨2027, 1, 1⟩ 10 (by decide) (by decide) (by decide) (by decide) (by decide)

/-! ## Bewilligung, Betriebsaufnahme, Auflagen (§§ 8 bis 10) -/

/-- § 8 Abs 1: Die Bewilligung ist zu erteilen, wenn (a) das Vorhaben § 2 und den Verordnungen entspricht und (b) andere öffentliche Interessen nicht entgegenstehen. `.ja`: zu erteilen. Beides Feststellungen; ist (a) nicht erfüllt, ist das Ergebnis nein. Vor 1. Jänner 2014 `offen`. -/
def bewilligungZuErteilen (stichtag : Datum) (entsprichtPar2 : Wertung) (interessenStehenEntgegen : Wertung) :
    Wertung :=
  if Datum.lt stichtag ⟨2014, 1, 1⟩ then .offen
  else Wertung.und entsprichtPar2 (Wertung.nicht interessenStehenEntgegen)

theorem bewilligung_beispiel :
    bewilligungZuErteilen ⟨2026, 12, 23⟩ .ja .nein = .ja ∧
      bewilligungZuErteilen ⟨2026, 12, 23⟩ .nein .offen = .nein ∧
      bewilligungZuErteilen ⟨2026, 12, 23⟩ .ja .ja = .nein ∧
      bewilligungZuErteilen ⟨2026, 12, 23⟩ .ja .offen = .offen := by
  decide

/-- § 9 Abs 1: Der Betrieb darf erst aufgenommen werden, wenn dem Inhalt der Bewilligung entsprochen ist. `some true`: gesperrt. Das Ergebnis `some false` sagt nur, dass diese Sperre nicht greift (§ 5 und § 9 Abs 2 bleiben). -/
def aufnahmeGesperrt (stichtag : Datum) (inhaltDerBewilligungEntsprochen : Bool) : Option Bool :=
  if Datum.lt stichtag ⟨2014, 1, 1⟩ then none else some (!inhaltDerBewilligungEntsprochen)

theorem aufnahme_beispiel :
    aufnahmeGesperrt ⟨2026, 12, 23⟩ false = some true ∧ aufnahmeGesperrt ⟨2027, 6, 1⟩ true = some false := by
  decide

/-- § 10: Sind die Interessen trotz Einhaltung der Auflagen nicht hinreichend geschützt, so hat die Behörde andere oder zusätzliche Auflagen vorzuschreiben; nicht zur Vermeidung einer Lebens- oder Gesundheitsgefahr notwendige Auflagen müssen wirtschaftlich zumutbar sein. `.ja`: eine solche Auflage ist vorzuschreiben. Werden die bisherigen Auflagen nicht eingehalten, sagt § 10 nichts: `offen`. -/
def nachtraeglicheAuflage (stichtag : Datum) (bisherigeAuflagenEingehalten : Bool) (interessenNichtGeschuetzt : Wertung)
    (fuerLebenOderGesundheitNotwendig wirtschaftlichZumutbar : Wertung) : Wertung :=
  if Datum.lt stichtag ⟨2014, 1, 1⟩ then .offen
  else if !bisherigeAuflagenEingehalten then .offen
  else Wertung.und interessenNichtGeschuetzt (Wertung.oder fuerLebenOderGesundheitNotwendig wirtschaftlichZumutbar)

theorem auflage_leben_ohne_zumutbarkeit :
    nachtraeglicheAuflage ⟨2026, 12, 23⟩ true .ja .ja .nein = .ja ∧
      nachtraeglicheAuflage ⟨2026, 12, 23⟩ true .ja .nein .nein = .nein ∧
      nachtraeglicheAuflage ⟨2026, 12, 23⟩ true .ja .nein .offen = .offen ∧
      nachtraeglicheAuflage ⟨2026, 12, 23⟩ true .nein .ja .ja = .nein ∧
      nachtraeglicheAuflage ⟨2026, 12, 23⟩ false .ja .ja .ja = .offen := by
  decide

/-! ## Zuverlässigkeit des Inhabers (§ 11) -/

/-- § 11 Abs 1 lit a bzw. Z 1: Liegt die Verurteilung innerhalb der letzten fünf Jahre? Am Jahrestag selbst `offen`. -/
def innerhalbFuenfJahren (verurteilung stichtag : Datum) : Wertung :=
  if Datum.lt stichtag (Datum.plusJahre verurteilung 5) then .ja
  else if stichtag = Datum.plusJahre verurteilung 5 then .offen else .nein

theorem fuenf_jahre_grenze :
    innerhalbFuenfJahren ⟨2021, 12, 26⟩ ⟨2026, 12, 25⟩ = .ja ∧
      innerhalbFuenfJahren ⟨2021, 12, 26⟩ ⟨2026, 12, 26⟩ = .offen ∧
      innerhalbFuenfJahren ⟨2021, 12, 26⟩ ⟨2026, 12, 27⟩ = .nein ∧
      innerhalbFuenfJahren ⟨2024, 2, 29⟩ ⟨2029, 2, 27⟩ = .ja ∧
      innerhalbFuenfJahren ⟨2024, 2, 29⟩ ⟨2029, 2, 28⟩ = .offen ∧
      innerhalbFuenfJahren ⟨2024, 2, 29⟩ ⟨2029, 3, 1⟩ = .nein := by
  decide +kernel

/-- Tatsachen und Wertungen zur Zuverlässigkeit. `verurteilung`: Tag der Verurteilung wegen einer in lit a genannten Tat, `none` wenn keine. -/
structure Inhaber where
  eigenberechtigt : Bool
  verurteilung : Option Datum
  gleicheTatBefuerchtet : Wertung
  bestrafungenNachDiesemGesetz : Nat
  weiteresVorschriftswidrigesVerhaltenBefuerchtet : Wertung
  sonstigesVerhaltenRechtfertigtAnnahme : Wertung

/-- § 11 Abs 1 lit a: Verurteilung in den letzten fünf Jahren und Befürchtung. -/
def grundVerurteilung (p : Inhaber) (stichtag : Datum) : Wertung :=
  match p.verurteilung with
  | none => .nein
  | some v => Wertung.und (innerhalbFuenfJahren v stichtag) p.gleicheTatBefuerchtet

/-- § 11 Abs 1 lit b: mindestens drei Bestrafungen nach diesem Gesetz und Befürchtung. -/
def grundBestrafungen (p : Inhaber) : Wertung :=
  if p.bestrafungenNachDiesemGesetz < 3 then .nein else p.weiteresVorschriftswidrigesVerhaltenBefuerchtet

/-- Ergebnis nach § 11 Abs 2. -/
inductive Massnahme where
  | keine
  | untersagen
  | nurAndrohenOderBefristet
  | offen
  deriving DecidableEq

/-- § 11 Abs 1 und 2: Die fehlende Eigenberechtigung (ab 2027: Entscheidungsfähigkeit) oder Zuverlässigkeit führt zur Untersagung. Beruht sie allein auf den drei Bestrafungen (lit b) und ist eine mildere Maßnahme zur Sicherung des späteren Verhaltens zu erwarten (`besserungZuErwarten`), ist nur anzudrohen oder befristet zu untersagen. Vor 17. Juli 2018 `offen`. -/
def massnahme (p : Inhaber) (stichtag : Datum) (besserungZuErwarten : Wertung) : Massnahme :=
  if Datum.lt stichtag ⟨2018, 7, 17⟩ then .offen
  else if !p.eigenberechtigt then .untersagen
  else
    match Wertung.oder (grundVerurteilung p stichtag) p.sonstigesVerhaltenRechtfertigtAnnahme with
    | .ja => .untersagen
    | a =>
      match grundBestrafungen p, a, besserungZuErwarten with
      | .nein, .nein, _ => .keine
      | .ja, .nein, .ja => .nurAndrohenOderBefristet
      | .ja, .nein, .nein => .untersagen
      | .ja, _, .nein => .untersagen
      | _, _, _ => .offen

/-- Ein Inhaber ohne Verurteilung mit drei Bestrafungen. -/
def beispielInhaber : Inhaber :=
  ⟨true, none, .nein, 3, .ja, .nein⟩

theorem nur_drohen_bei_besserung :
    massnahme beispielInhaber ⟨2026, 12, 23⟩ .ja = .nurAndrohenOderBefristet ∧
      massnahme beispielInhaber ⟨2026, 12, 23⟩ .nein = .untersagen ∧
      massnahme beispielInhaber ⟨2026, 12, 23⟩ .offen = .offen ∧
      massnahme { beispielInhaber with bestrafungenNachDiesemGesetz := 2 } ⟨2026, 12, 23⟩ .ja = .keine ∧
      massnahme { beispielInhaber with eigenberechtigt := false } ⟨2026, 12, 23⟩ .ja = .untersagen ∧
      massnahme { beispielInhaber with sonstigesVerhaltenRechtfertigtAnnahme := .ja } ⟨2026, 12, 23⟩ .ja =
        .untersagen ∧
      massnahme { beispielInhaber with sonstigesVerhaltenRechtfertigtAnnahme := .offen } ⟨2026, 12, 23⟩ .ja =
        .offen ∧
      massnahme beispielInhaber ⟨2018, 7, 16⟩ .ja = .offen := by
  decide

theorem verurteilung_beispiel :
    massnahme ⟨true, some ⟨2024, 5, 1⟩, .ja, 0, .nein, .nein⟩ ⟨2026, 12, 23⟩ .nein = .untersagen ∧
      massnahme ⟨true, some ⟨2019, 5, 1⟩, .ja, 0, .nein, .nein⟩ ⟨2026, 12, 23⟩ .nein = .keine ∧
      massnahme ⟨true, some ⟨2024, 5, 1⟩, .nein, 0, .nein, .nein⟩ ⟨2026, 12, 23⟩ .nein = .keine := by
  decide +kernel

/-! ## Wechsel und Einstellung (§§ 12, 17 Abs 2) -/

/-- Behörde, bei der etwas anzuzeigen ist. -/
inductive Behoerde where
  | bezirksverwaltungsbehoerde
  | gemeinde
  deriving DecidableEq

/-- § 12: Ein Wechsel des Inhabers ist vom neuen Inhaber unverzüglich anzuzeigen; die Rechte und Pflichten aus der Bewilligung gehen über. Behörde für die Wechselanzeige (letzter Satz; ab 2027 für Mikrocampingplätze die Gemeinde). Vor 29. Jänner 2004 `none`; ein Mikrocampingplatz bis 2026 hat keine Regel. -/
def wechselAnzeigeBei (stichtag : Datum) (mikrocampingplatz : Bool) : Option Behoerde :=
  if Datum.lt stichtag ⟨2004, 1, 29⟩ then none
  else if mikrocampingplatz then
    if ab2027 stichtag then some .gemeinde else none
  else some .bezirksverwaltungsbehoerde

theorem wechsel_beispiel :
    wechselAnzeigeBei ⟨2027, 1, 1⟩ true = some .gemeinde ∧
      wechselAnzeigeBei ⟨2027, 1, 1⟩ false = some .bezirksverwaltungsbehoerde ∧
      wechselAnzeigeBei ⟨2026, 12, 31⟩ true = none := by
  decide

/-- § 17 Abs 2: Jede Einstellung des Betriebs ist anzuzeigen, außer sie geht auf eine Maßnahme der Behörde zurück. -/
def einstellungAnzuzeigen (stichtag : Datum) (durchMassnahmeDerBehoerde : Bool) : Option Bool :=
  if Datum.lt stichtag ⟨1983, 3, 1⟩ then none else some (!durchMassnahmeDerBehoerde)

theorem einstellung_beispiel :
    einstellungAnzuzeigen ⟨2026, 12, 23⟩ false = some true ∧
      einstellungAnzuzeigen ⟨2026, 12, 23⟩ true = some false := by
  decide

/-! ## Zwangs- und Sicherungsmaßnahmen (§ 16) -/

/-- Ergebnis nach § 16 Abs 1. -/
inductive Schritt where
  | keiner
  | verfahrensanordnung
  | fristLaeuft
  | bescheid
  deriving DecidableEq

/-- § 16 Abs 1: ohne erforderliche Bewilligung (ab 2027 auch: ohne die Anzeige ohne Untersagung) erst Verfahrensanordnung mit angemessener Frist, nach fruchtlosem Ablauf Bescheid (Stilllegung, Schließung). `aufgefordert`: die Anordnung ist ergangen; `fristAbgelaufen`, `nachgekommen`: Tatsachen. Vor 29. Jänner 2004 `none`. -/
def schrittNachAbs1 (stichtag : Datum) (ohneErforderlicheBewilligungOderAnzeige aufgefordert fristAbgelaufen
    nachgekommen : Bool) : Option Schritt :=
  if Datum.lt stichtag ⟨2004, 1, 29⟩ then none
  else if !ohneErforderlicheBewilligungOderAnzeige then some .keiner
  else if nachgekommen then some .keiner
  else if !aufgefordert then some .verfahrensanordnung
  else if !fristAbgelaufen then some .fristLaeuft
  else some .bescheid

theorem erst_auffordern :
    schrittNachAbs1 ⟨2026, 12, 23⟩ true false false false = some .verfahrensanordnung ∧
      schrittNachAbs1 ⟨2026, 12, 23⟩ true false true false = some .verfahrensanordnung ∧
      schrittNachAbs1 ⟨2026, 12, 23⟩ true true false false = some .fristLaeuft ∧
      schrittNachAbs1 ⟨2026, 12, 23⟩ true true true false = some .bescheid ∧
      schrittNachAbs1 ⟨2026, 12, 23⟩ true true true true = some .keiner ∧
      schrittNachAbs1 ⟨2026, 12, 23⟩ false true true false = some .keiner := by
  decide

/-- § 16 Abs 2: Bei unmittelbar drohender Gefahr für Leben, Gesundheit oder Eigentum sind die notwendigen Maßnahmen unmittelbar anzuordnen, ohne die Frist des Abs 1. -/
def sofortmassnahme (stichtag : Datum) (unmittelbarDrohendeGefahr : Bool) : Option Bool :=
  if Datum.lt stichtag ⟨2004, 1, 29⟩ then none else some unmittelbarDrohendeGefahr

theorem sofort_beispiel :
    sofortmassnahme ⟨2026, 12, 23⟩ true = some true ∧ sofortmassnahme ⟨2004, 1, 28⟩ true = none := by
  decide

/-- Adressat eines Sofortauftrags. -/
inductive Adressat where
  | verpflichteter
  | liegenschaftseigentuemer
  deriving DecidableEq

/-- § 16 Abs 3: Ist der Verpflichtete nicht feststellbar oder kann er nicht zur Durchführung verhalten werden, geht der Auftrag an den Eigentümer der Liegenschaft. -/
def auftragAn (stichtag : Datum) (verpflichteterFeststellbar kannVerhaltenWerden : Bool) : Option Adressat :=
  if Datum.lt stichtag ⟨2004, 1, 29⟩ then none
  else some (if verpflichteterFeststellbar && kannVerhaltenWerden then .verpflichteter
    else .liegenschaftseigentuemer)

theorem auftrag_an_eigentuemer :
    auftragAn ⟨2026, 12, 23⟩ false true = some .liegenschaftseigentuemer ∧
      auftragAn ⟨2026, 12, 23⟩ true false = some .liegenschaftseigentuemer ∧
      auftragAn ⟨2026, 12, 23⟩ true true = some .verpflichteter := by
  decide

end AustrianLawLean.BgldCampG.Verfahren
