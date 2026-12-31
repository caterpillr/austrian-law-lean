import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum

/-!
# Übergabe aus Österreich an Island, Norwegen und das Vereinigte Königreich (INVÜG 20011091)

Keine Rechtsauskunft. Siehe README.

Fassung: § 2 (`NOR40270745`), § 7 (`NOR40270750`), Gesetzesnummer 20011091, Stand des RIS vom 30. 12. 2026, geltende Fassung
am 31. Dezember 2026. § 2 Abs 3 steht in der Fassung BGBl. I Nr. 65/2025. Die frühere Fassung
(seit 22. 3. 2020) ist nicht verglichen: das Modell gilt für die Fassung ab 1. 11. 2025.

Zitate (Wortlaut, Auszug):
* **§ 2 Abs 3 (zweiter Halbsatz):** „auf Grund eines Haftbefehls ist die Übergabe zur Vollstreckung einer in Abwesenheit
  verhängten Freiheitsstrafe oder zur Vollziehung einer in Abwesenheit angeordneten vorbeugenden Maßnahme, die mit
  Freiheitsentziehung verbunden ist, nur zulässig, wenn“ (dann die Z 1 bis 3).
* **§ 2 Abs 3 Z 1:** „die gesuchte Person persönlich und unter Androhung der Folgen ihres ungerechtfertigten
  Fernbleibens vor das Gericht des Ausstellungsstaats vorgeladen worden ist“.
* **§ 2 Abs 3 Z 2:** „die gesuchte Person im Einklang mit Art. 6 der Konvention zum Schutze der Menschenrechte und
  Grundfreiheiten, BGBl. Nr. 210/1958, auf andere Weise vom Zeitpunkt und Ort der Verhandlung, die zum
  Abwesenheitsurteil geführt hat, unterrichtet worden ist“.
* **§ 2 Abs 3 Z 3:** „die ausstellende Justizbehörde unwiderruflich zusichert, dass einem Antrag der gesuchten Person auf
  Wiederaufnahme des Verfahrens und persönliche Anwesenheit bei der erneuten Verhandlung und Entscheidung im
  Ausstellungsstaat ohne Anführung weiterer Gründe stattgegeben werden wird“.
* **§ 7 Abs 2:** „§§ 1 und 2 sind jedoch auf die Vollstreckung eines Haftbefehls aus Island und Norwegen nicht
  anzuwenden, dem Taten zugrunde liegen, die zumindest teilweise vor dem 7. August 2002 begangen worden sind.“

## Geltungsbeginn

§ 7 Abs 2 setzt eine Grenze am 7. August 2002. Für Taten vor dem Stichtag gelten für Island und Norwegen das
Auslieferungs- und Rechtshilfegesetz (ARHG) und die zwischenstaatlichen Vereinbarungen, die am 31. Oktober 2019 in Geltung
standen. Das Modell hat dafür den Stichtag als Konstante `stichtag`. Das Inkrafttreten der Fassung von 2025 nennt der
Text nur als ‚dem der Kundmachung folgenden Tag‘ (§ 7 Abs 3); das Modell übernimmt den Tag laut RIS (1. 11. 2025) und prüft ihn
nicht gegen das BGBl.; keine Definition verwendet diesen Tag.

## Modell

Bedingungen des § 2 Abs 3 sind notwendige Bedingungen („nur zulässig, wenn“). Die drei Alternativen sind Wertungen
(`Grundlagen.Wertung.Wertung`), weil ‚unter Androhung der Folgen‘ und ‚im Einklang mit Art. 6 EMRK‘ rechtliche Wertungen
sind. Fehlen alle drei (Kleene: `nein`), ist die Übergabe unzulässig. Liegt eine vor (`ja`), steht das Hindernis des § 2 Abs 3 nicht entgegen; mehr sagt der Text nicht. Die übrigen Voraussetzungen des Übergabeverfahrens (§ 2 Abs 1 INVÜG mit dem EU-JZG) sind nicht modelliert. § 11 EU-JZG ist für Island und Norwegen nach dem Text ersetzt: „§ 11 EU-JZG ist im Verhältnis zu Island und Norwegen nicht anzuwenden“ (§ 2 Abs 3 Satz 1). Ein offener Fall bleibt offen.

Lesart: Im Verhältnis zum Vereinigten Königreich enthält § 2 Abs 3 keine Sonderregel, und § 11 EU-JZG gilt dort in der
allgemeinen Fassung. Das Modell sagt dort nichts (`nichtModelliert`), statt die Regel zu übertragen (Analogie).

Lesart: Ein Tatdatum ist der Tag, an dem eine Tat begangen wurde; bei einer Dauertat der erste Tag. „Zumindest teilweise vor dem 7. August 2002“ heißt: ein Tatdatum liegt vor dem Stichtag (Tag ist nicht der Stichtag selbst). Lesart, unsicher: Schon eine Tat vor dem Stichtag reicht, damit das ARHG für den ganzen Haftbefehl gilt. Gegenlesart: Nur die früheren Taten fallen aus, für die späteren gelten §§ 1 und 2. Die Richtung ist eine weitere Lesart: § 7 Abs 2 nennt Haftbefehle „aus Island und Norwegen“, das Modell führt den Staat als Aussteller; für Haftbefehle, die Österreich ausstellt, sagt der Text nichts.

## Rechtsprechung

Keine gefunden. Die Titelsuche im RIS (Stand 30. 12. 2026) nennt für Vwgh, Lvwg und Vfgh keinen Rechtssatz. Zusätzlich wurden am 31. 12. 2026 zwei Abfragen in den Rechtssätzen der Justiz gestellt, ‚Übergabeverfahren Island Norwegen‘ und ‚EU-JZG § 11‘, beide mit 0 Treffer. Nicht durchsucht: die Entscheidungstexte der Justiz und die Abfrage nach § 2 Abs 3 oder § 7 Abs 2 in den Entscheidungstexten. Eine Entscheidung zu diesen Bestimmungen ist also nicht bekannt, nicht ausgeschlossen.

## Befunde

* Für Island und Norwegen ist die Übergabe zur Vollstreckung einer in Abwesenheit verhängten Freiheitsstrafe oder angeordneten freiheitsentziehenden
  vorbeugenden Maßnahme nur zulässig, wenn eine der
  drei Alternativen des § 2 Abs 3 vorliegt. Liegt keine vor, ist das ein Hindernis (`unzulaessig`); liegt eine vor, ist nur
  das Hindernis beseitigt (`stehtNichtEntgegen`). Das setzt voraus, dass §§ 1 und 2 anzuwenden sind (`anwendung` ergibt `invuegGilt`, § 7 Abs 2).
* Die Ausnahme des § 7 Abs 2 gilt für Island und Norwegen. Hat ein Haftbefehl Taten, von denen eine vor dem 7. August 2002 liegt, sind nach dem Text §§ 1 und 2 nicht anzuwenden; es gelten das ARHG und die am 31. Oktober 2019 in Geltung stehenden zwischenstaatlichen Vereinbarungen (`arhgGilt`). Nur diese beiden Paragraphen fallen weg, der Rest des Gesetzes bleibt. Für das Vereinigte Königreich gibt es die Ausnahme nicht.

Annahme für beide Befunde: die Fassung ab 1. 11. 2025 (siehe Dateikopf). Der Befund zum Stichtag setzt voraus, dass die
Tatdaten vollständig sind; fehlen sie, lautet das Ergebnis `nichtGeklaert`.

## Nicht modelliert

* § 1, § 2 Abs 1, §§ 3 bis 5 und § 6 Abs 1: Verweise auf das EU-JZG (Übergabe, Durchlieferung, Form des Haftbefehls, Sprache). Die
  Verfahrensregeln selbst sind nicht modelliert.
* § 6 Abs 2 und 3: nicht modelliert.
* § 2 Abs 2: § 5a EU-JZG ist nicht anzuwenden; österreichische Staatsbürger richten sich nach § 12 ARHG. Beides ist nicht modelliert.
* § 2 Abs 3 als Ganzes gilt nur für die Vollstreckung eines Haftbefehls in Abwesenheit; andere Haftbefehle sind nicht
  Gegenstand dieses Moduls.
* § 7 Abs 1 und Abs 3: Ersetzung völkerrechtlicher Übereinkommen und Inkrafttreten (Kundmachungstag nicht im Text). Die Übereinkommen selbst (Europäisches Auslieferungsübereinkommen, Schengen, Übereinkommen von 1995 und 1996) sind nicht modelliert.
* § 8 und § 9: Zweck (Umsetzung des Übereinkommens mit Island und Norwegen sowie des Handelsabkommens mit dem Vereinigten
  Königreich) und Vollziehung.

-/

-- Modultabelle: § 2 Abs 3 und § 7 Abs 2 INVÜG (Übergabe in Abwesenheit, Stichtag 7. 8. 2002) | `uebergabeAbwesenheit`, `anwendung`

namespace AustrianLawLean.INVUEG.Uebergabe

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-- Der Ausstellungsstaat des Haftbefehls, den Österreich vollstreckt. -/
inductive Staat where
  /-- Island (§ 2 Abs 3 und § 7 Abs 2 gelten). -/
  | island
  /-- Norwegen (§ 2 Abs 3 und § 7 Abs 2 gelten). -/
  | norwegen
  /-- Vereinigtes Königreich (keine Sonderregel in diesem Modul). -/
  | vereinigtesKoenigreich
  deriving DecidableEq, Repr

/-- Die drei Alternativen des § 2 Abs 3 Z 1 bis 3. Alle drei sind Wertungen; eine Tatsache ohne Voreinstellung. -/
structure Abwesenheitsfall where
  /-- Z 1: persönlich und unter Androhung der Folgen vorgeladen. -/
  vorgeladen : Wertung
  /-- Z 2: auf andere Weise unterrichtet (im Einklang mit Art. 6 EMRK). -/
  unterrichtet : Wertung
  /-- Z 3: unwiderrufliche Zusicherung der Wiederaufnahme. -/
  zugesichert : Wertung

/-- Ergebnis für die Übergabe zur Vollstreckung einer in Abwesenheit verhängten Strafe. -/
inductive Ergebnis where
  /-- Kein Abwesenheitsurteil: § 2 Abs 3 ist nicht einschlägig. -/
  | nichtBetroffen
  /-- Keine Sonderregel in diesem Modul (Vereinigtes Königreich); nicht modelliert. -/
  | nichtModelliert
  /-- Keine der drei Alternativen liegt vor: die Übergabe ist nicht zulässig (§ 2 Abs 3, „nur zulässig, wenn“). -/
  | unzulaessig
    /-- Eine Alternative liegt vor: das Hindernis des § 2 Abs 3 steht nicht entgegen; die übrigen Voraussetzungen sind nicht geprüft. -/
  | stehtNichtEntgegen
  /-- Nicht entschieden. -/
  | offen
  deriving DecidableEq, Repr

/-- Die Bedingung des § 2 Abs 3 nach Kleene: eine der drei Alternativen genügt. -/
def abwesenheitsWertung (f : Abwesenheitsfall) : Wertung :=
  oder f.vorgeladen (oder f.unterrichtet f.zugesichert)

/-- Übersetzung der Wertung in das Ergebnis: `ja` heißt „steht nicht entgegen“, `nein` „unzulässig“, `offen` bleibt offen. -/
def abwesenheitsErgebnis : Wertung → Ergebnis
  | ja => .stehtNichtEntgegen
  | nein => .unzulaessig
  | offen => .offen

/-- Übergabe zur Vollstreckung einer in Abwesenheit verhängten freiheitsentziehenden Strafe oder Maßnahme (§ 2 Abs 3 Satz 1).
    Der Schalter `inAbwesenheitFreiheitsentziehend` ist eine Tatsache: `false` bei Geldstrafen und nicht freiheitsentziehenden
    Maßnahmen, die § 2 Abs 3 nicht erfasst. Für das Vereinigte Königreich keine Sonderregel.
    Vorausgesetzt ist, dass §§ 1 und 2 anzuwenden sind (`anwendung` ergibt `invuegGilt`, § 7 Abs 2). -/
def uebergabeAbwesenheit (s : Staat) (inAbwesenheitFreiheitsentziehend : Bool) (f : Abwesenheitsfall) : Ergebnis :=
  if inAbwesenheitFreiheitsentziehend then
    match s with
    | .vereinigtesKoenigreich => .nichtModelliert
    | _ => abwesenheitsErgebnis (abwesenheitsWertung f)
  else .nichtBetroffen

/-- Stichtag des § 7 Abs 2: Taten, die zumindest teilweise vor diesem Tag begangen worden sind. -/
def stichtag : Datum := ⟨2002, 8, 7⟩

/-- Welches Recht gilt für den Haftbefehl. -/
inductive Anwendung where
  /-- Das INVÜG gilt (§§ 1 und 2). -/
  | invuegGilt
  /-- Das ARHG und die Vereinbarungen von 31. 10. 2019 gelten (§ 7 Abs 2). -/
  | arhgGilt
  /-- Die Tatdaten fehlen: nicht geklärt. -/
  | nichtGeklaert
  deriving DecidableEq, Repr

/-- § 7 Abs 2: Für einen Haftbefehl des Staates `s` (Island oder Norwegen, nach dem Text „aus Island und Norwegen“) schneidet ein
    Tatdatum vor dem Stichtag die §§ 1 und 2 ab; für das Vereinigte Königreich gibt es die Ausnahme nicht. Der Staat ist der
    Aussteller (Lesart, siehe Dateikopf). -/
def anwendung (s : Staat) (tatdaten : List Datum) : Anwendung :=
  match s with
  | .vereinigtesKoenigreich => .invuegGilt
  | _ =>
    if tatdaten.isEmpty then .nichtGeklaert
    else if tatdaten.any (fun d => Datum.lt d stichtag) then .arhgGilt
    else .invuegGilt

/-! ## Sätze -/

/-- **Satz (notwendige Bedingung):** Fehlen alle drei Alternativen, ist die Übergabe für Island nicht zulässig. -/
theorem island_ohne_alternative_unzulaessig (f : Abwesenheitsfall)
    (h1 : f.vorgeladen = nein) (h2 : f.unterrichtet = nein) (h3 : f.zugesichert = nein) :
    uebergabeAbwesenheit .island true f = .unzulaessig := by
  simp [uebergabeAbwesenheit, abwesenheitsWertung, abwesenheitsErgebnis, oder, h1, h2, h3]

/-- **Satz (Vorladung genügt für das Hindernis):** Ist Z 1 erfüllt, steht das Hindernis des § 2 Abs 3 nicht entgegen, auch wenn
    die anderen Alternativen fehlen. -/
theorem norwegen_vorladung_steht_nicht_entgegen (f : Abwesenheitsfall) (h : f.vorgeladen = ja) :
    uebergabeAbwesenheit .norwegen true f = .stehtNichtEntgegen := by
  simp [uebergabeAbwesenheit, abwesenheitsWertung, abwesenheitsErgebnis, oder, h]

/-- **Satz (Nichts entschieden bleibt offen):** Ist eine Alternative offen und keine ja, bleibt das Ergebnis offen. -/
theorem island_offen_bleibt_offen (f : Abwesenheitsfall) (h1 : f.vorgeladen = nein) (h2 : f.unterrichtet = offen)
    (h3 : f.zugesichert = nein) :
    uebergabeAbwesenheit .island true f = .offen := by
  simp [uebergabeAbwesenheit, abwesenheitsWertung, abwesenheitsErgebnis, oder, h1, h2, h3]

/-- **Satz (Vereinigtes Königreich):** Für ein Abwesenheitsurteil gibt das Modul dort kein Ergebnis aus der Alternativen-Regel aus
    (`nichtModelliert`), auch wenn keine Alternative vorliegt. -/
theorem vk_nicht_modelliert (f : Abwesenheitsfall) :
    uebergabeAbwesenheit .vereinigtesKoenigreich true f = .nichtModelliert := by
  simp [uebergabeAbwesenheit]

/-- **Satz (Stichtag, Grenzfall vorher):** Eine Tat am 6. August 2002 führt für Island zum ARHG. -/
theorem island_tat_am_6_8_2002 : anwendung .island [⟨2002, 8, 6⟩] = .arhgGilt := by decide

/-- **Satz (Stichtag, Grenzfall nachher):** Eine Tat am 7. August 2002 fällt nicht unter die Ausnahme. -/
theorem island_tat_am_7_8_2002 : anwendung .island [⟨2002, 8, 7⟩] = .invuegGilt := by decide

/-- **Satz (eine Tat genügt):** Ist eine von mehreren Taten vor dem Stichtag, gilt das ARHG (zumindest teilweise). -/
theorem norwegen_eine_tat_vor_stichtag :
    anwendung .norwegen [⟨2003, 1, 1⟩, ⟨2002, 7, 1⟩] = .arhgGilt := by decide

/-- **Satz (keine Tatdaten):** Ohne Tatdaten ist nichts geklärt. -/
theorem island_ohne_tatdaten : anwendung .island [] = .nichtGeklaert := by decide

/-- **Satz (Vereinigtes Königreich):** Die Ausnahme des § 7 Abs 2 gilt dort nicht, auch vor dem Stichtag. -/
theorem vk_vor_stichtag_invueg : anwendung .vereinigtesKoenigreich [⟨2002, 7, 1⟩] = .invuegGilt := by decide

/-- **Satz (allgemein):** Für Island genügt ein Tatdatum vor dem Stichtag unter beliebig vielen für das ARHG. -/
theorem island_vor_stichtag (l : List Datum) (d : Datum) (hd : d ∈ l) (h : Datum.lt d stichtag = true) :
    anwendung .island l = .arhgGilt := by
  have h1 : l.isEmpty = false := by cases l <;> simp_all
  have h2 : l.any (fun d => Datum.lt d stichtag) = true := List.any_eq_true.mpr ⟨d, hd, h⟩
  simp [anwendung, h1, h2]

example : anwendung .island [⟨2003, 1, 1⟩, ⟨2002, 7, 1⟩] = .arhgGilt :=
  island_vor_stichtag _ ⟨2002, 7, 1⟩ (by decide) (by decide)

/-- Beispiele: Z 2 allein und Z 3 allein beseitigen das Hindernis; ohne Freiheitsentzug ist § 2 Abs 3 nicht betroffen. -/
example : uebergabeAbwesenheit .island true ⟨nein, ja, nein⟩ = .stehtNichtEntgegen ∧
    uebergabeAbwesenheit .norwegen true ⟨nein, nein, ja⟩ = .stehtNichtEntgegen ∧
    uebergabeAbwesenheit .island false ⟨nein, nein, nein⟩ = .nichtBetroffen := by decide

end AustrianLawLean.INVUEG.Uebergabe
