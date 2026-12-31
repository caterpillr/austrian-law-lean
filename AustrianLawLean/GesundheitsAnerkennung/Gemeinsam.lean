import AustrianLawLean.Berufsanerkennung.Fristen
import AustrianLawLean.PsychThG.Anerkennung

/-!
# Anerkennung und Nostrifikation ausländischer Ausbildungen: gleich lautende Regeln für Musiktherapie, Sanitäter und Massage

Gemeinsam für `MusThG.Anerkennung`, `SanG.Anerkennung`, `SanG.Nostrifikation`, `MMHmG.Anerkennung` und
`MMHmG.Nostrifikation`. Die Gesetze wiederholen dieselben Regeln; jedes Modul nennt seine Fundstelle, seine Fassung und
den Tag, ab dem sie gilt. Die Wortlaute stehen dort.

## Lesarten

* **Monate (Annahme).** Ein Monatszeitraum endet am Tag mit derselben Zahl im Zielmonat, fehlt er, am letzten Tag dieses
  Monats (`Datum.plusMonate`).
* **Freier Endtag der Behördenfrist.** Wie in `Berufsanerkennung.verfahrensfrist` (§ 33 Abs 2 AVG, VwGH Ra 2018/14/0286;
  Karfreitag und 24. Dezember `offen`).
* **Ende eines ausgesetzten Verfahrens.** Der Fortsetzungsantrag ist eine Parteihandlung in einem anhängigen Verfahren; für
  Fristen, die den Zeitraum vom 22. März bis 30. April 2020 berühren, gilt `GrundverkehrFrist.antragsfristAnhaengig`
  (COVID-19-VwBG), das neue Ende nach § 1 Abs 1 wird als zwei Jahre ab dem 1. Mai 2020 gerechnet.

## Geltungsbeginn

Die Bausteine haben keine eigene Fassung. Die Gesetzesmodule antworten für Anträge vor dem Beginn der modellierten
Fassung mit `none` (`Berufsanerkennung.abFassung`).

## Nicht modelliert

* Welche Ausbildungsinhalte wesentlich verschieden sind (Wertung, Eingabe).

Keine Rechtsauskunft. Siehe README.
-/

open AustrianLawLean.Grundlagen AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Fristende
open AustrianLawLean.Grundlagen.WertungSchnittstelle

namespace AustrianLawLean.GesundheitsAnerkennung

/-- Drittlanddiplom: ein außerhalb des EWR und der Schweiz ausgestellter Nachweis steht einem EWR-Nachweis gleich, wenn
    die Person in einem EWR-Staat oder der Schweiz zur Berufsausübung berechtigt ist **und** dieser Staat bescheinigt, dass
    sie den Beruf dort drei Jahre ausgeübt hat. `monateBescheinigt` sind die bescheinigten Monate. -/
def drittlandGleichgestellt (berechtigtDort : Wertung) (monateBescheinigt : Nat) : Wertung :=
  Wertung.und berechtigtDort (Wertung.ofBool (decide (36 ≤ monateBescheinigt)))

/-- Ein Anpassungslehrgang, den die Behörde vorschreibt, darf höchstens drei Jahre dauern (in Monaten). Die Grenze sagt
    nicht, welche Dauer angemessen ist. -/
def lehrgangsDauerInGrenze (monate : Nat) : Bool := monate ≤ 36

/-- Ob eine Ausgleichsmaßnahme vorzuschreiben ist: Der Unterschied ist wesentlich und wird durch die formell anerkannten
    Berufs- und Lernergebnisse nicht ganz ausgeglichen. -/
def ausgleichNoetig (wesentlich ganzAusgeglichen : Wertung) : Wertung :=
  Wertung.und wesentlich ganzAusgeglichen.nicht

/-- Partieller Zugang: Voraussetzung ist die uneingeschränkte Qualifikation im Teilgebiet im Herkunftsstaat und alle drei
    Ziffern (Unterschied so groß wie die ganze Ausbildung, Tätigkeiten objektiv trennbar, keine zwingenden Gründe des
    Allgemeininteresses). -/
def partiellerZugang (qualifiziertOhneEinschraenkung ausgleichWaereGanzeAusbildung taetigkeitenTrennbar
    keineZwingendenGruende : Wertung) : Wertung :=
  Wertung.und qualifiziertOhneEinschraenkung
    (Wertung.und ausgleichWaereGanzeAusbildung (Wertung.und taetigkeitenTrennbar keineZwingendenGruende))

/-- Ist die Behörde am Tag `tag` noch in der Monatsfrist zur Empfangsbestätigung ab dem Eingang der Unterlagen? -/
def bestaetigungsfrist (eingang tag : Datum) : Wertung :=
  Berufsanerkennung.verfahrensfrist eingang (eingang.plusMonate 1) tag

/-- Ist die Behörde am Tag `tag` noch in der Entscheidungsfrist von vier Monaten ab den vollständigen Unterlagen? -/
def entscheidungsfrist (vollstaendig tag : Datum) : Wertung :=
  Berufsanerkennung.verfahrensfrist vollstaendig (vollstaendig.plusMonate 4) tag

/-- Ist eine Meldung am Tag `tag` noch binnen drei Tagen ab der rechtskräftigen Entscheidung des Gerichts? -/
def meldefrist (rechtskraft tag : Datum) : Wertung :=
  Berufsanerkennung.verfahrensfrist rechtskraft (rechtskraft.plusTage 3) tag

/-- Aussetzung: Neue Nachweise zur Gesundheit und Vertrauenswürdigkeit (und bei Änderungen die weiteren vom Gesetz genannten)
    sind mit dem Fortsetzungsantrag nur vorzulegen, wenn die Aussetzung länger als sechs Monate gedauert hat.
    `none`: der Fortsetzungsantrag liegt vor dem Aussetzungsantrag (unmögliche Eingabe). -/
def neueNachweise (aussetzungsantrag fortsetzungsantrag : Datum) : Option Bool :=
  if Datum.lt fortsetzungsantrag aussetzungsantrag then none
  else some (PsychThG.Anerkennung.neueNachweiseNoetig aussetzungsantrag fortsetzungsantrag)

/-- Kann ein Fortsetzungsantrag am Tag `antrag` die Einstellung noch verhindern (zwei Jahre ab dem Aussetzungsantrag)? -/
def fortsetzungRechtzeitig (aussetzungsantrag antrag : Datum) : Wertung :=
  GrundverkehrFrist.antragsfristAnhaengig aussetzungsantrag (aussetzungsantrag.plusJahre 2)
    (Datum.plusJahre ⟨2020, 5, 1⟩ 2) antrag

/-- Ist das ausgesetzte Verfahren am Tag `tag` formlos einzustellen? `antrag` ist der Tag des Fortsetzungsantrags
    (`none`: keiner). Ein Antrag nach dem Prüftag zählt am Prüftag noch nicht. `none` als Ergebnis: der Fortsetzungsantrag
    liegt vor dem Aussetzungsantrag (unmögliche Eingabe). -/
def einzustellen (aussetzungsantrag tag : Datum) (antrag : Option Datum) : Option Wertung :=
  match antrag with
  | some a =>
    if Datum.lt a aussetzungsantrag then none
    else some (fortsetzungRechtzeitig aussetzungsantrag (if Datum.lt tag a then tag else a)).nicht
  | none => some (fortsetzungRechtzeitig aussetzungsantrag tag).nicht

/-! ## Nostrifikation -/

/-- Der Reisepass ist vorzulegen, außer bei Personen, denen Asyl nach dem Asylgesetz 1997 gewährt wurde. `asylGewaehrt` ist
    eine Wertung: Ob Asyl nach einem späteren Asylgesetz genügt, sagt der Text nicht (dann `offen`). -/
def reisepassNoetig (asylGewaehrt : Wertung) : Wertung := asylGewaehrt.nicht

/-- Von den Nachweisen zur Gleichwertigkeit und zu den Lehrveranstaltungen kann abgesehen werden, wenn glaubhaft gemacht
    wird, dass die Urkunden nicht beigebracht werden können, **und** die vorgelegten Urkunden für die Entscheidung
    reichen. „Kann“ ist Ermessen: auch dann nur `offen`. -/
def unterlagenVerzicht (nichtBeibringbarGlaubhaft restReicht : Wertung) : Wertung :=
  Wertung.und (Wertung.und nichtBeibringbarGlaubhaft restReicht) .offen

/-- Ergebnis der Prüfung der Gleichwertigkeit. -/
inductive Gleichwertigkeit where
  /-- Die Gleichwertigkeit ist festzustellen. -/
  | gegeben
  /-- Die Nostrifikation ist an eine oder beide Bedingungen (Ergänzungsprüfung, Praktikum) zu knüpfen. -/
  | mitBedingungen
  /-- Steht nicht fest. -/
  | offen
  deriving DecidableEq, Repr

/-- Gleichwertigkeit nach Umfang und Inhalt; einschlägige Berufserfahrung ist zu berücksichtigen, „sofern diese fehlende
    Inhalte abdeckt“. `erfahrungDecktAlles` heißt: Die Erfahrung deckt **alle** fehlenden Inhalte ab. Lesart: Damit ist auch der
Gesamtumfang erfüllt; der Text nennt die Erfahrung nur für fehlende Inhalte. -/
def gleichwertigkeit (nachAusbildung erfahrungDecktAlles : Wertung) : Gleichwertigkeit :=
  match Wertung.oder nachAusbildung erfahrungDecktAlles with
  | .ja => .gegeben
  | .nein => .mitBedingungen
  | .offen => .offen

/-- Eine ausländische Urkunde außerhalb des EWR gilt als Qualifikationsnachweis, wenn die Gleichwertigkeit festgestellt
    wurde **und** die im Bescheid vorgeschriebenen Bedingungen erfüllt sind. Ohne Bedingungen genügt die Feststellung. -/
def drittlandUrkundeGilt (festgestellt bedingungenVorgeschrieben bedingungenErfuellt : Bool) : Bool :=
  festgestellt && (!bedingungenVorgeschrieben || bedingungenErfuellt)

/-- Berufsausübung nach Anerkennung mit Ausgleichsmaßnahme oder nach Nostrifikation: Die Berechtigung entsteht erst mit
    Eintragung. Eingetragen sein muss die **Erfüllung** (eine eingetragene Nichterfüllung zählt nicht). Ohne sie `nein`, mit
    ihr `offen`, weil die übrigen Voraussetzungen hier nicht geprüft sind. -/
def berechtigtNachAuflage (erfuellungEingetragen : Bool) : Wertung :=
  Wertung.und (Wertung.ofBool erfuellungEingetragen) .offen

instance : Verfeinerbar Gleichwertigkeit := Verfeinerbar.flach Gleichwertigkeit.offen

/-- Monotonie (Schnittstelle): Wird aus `offen` eine Antwort, bleibt ein schon bestimmtes Ergebnis stehen. -/
theorem gleichwertigkeit_monoton :
    Monoton (fun p : Wertung × Wertung => gleichwertigkeit p.1 p.2) := by
  intro a b h
  obtain ⟨a1, a2⟩ := a
  obtain ⟨b1, b2⟩ := b
  obtain ⟨h1, h2⟩ := h
  show gleichwertigkeit a1 a2 = .offen ∨ gleichwertigkeit a1 a2 = gleichwertigkeit b1 b2
  change a1 = .offen ∨ a1 = b1 at h1
  change a2 = .offen ∨ a2 = b2 at h2
  revert h1 h2
  cases a1 <;> cases a2 <;> cases b1 <;> cases b2 <;> decide

/-! ## Sätze -/

/-- Drei Jahre bescheinigte Ausübung sind eine Untergrenze: Was mit `m` Monaten genügt, genügt mit mehr Monaten. -/
theorem drittland_monoton (w : Wertung) (m n : Nat) (h : m ≤ n)
    (hm : drittlandGleichgestellt w m = .ja) : drittlandGleichgestellt w n = .ja := by
  unfold drittlandGleichgestellt at hm ⊢
  by_cases hm36 : 36 ≤ m
  · have hn36 : 36 ≤ n := Nat.le_trans hm36 h
    simpa [hm36, hn36] using hm
  · exfalso
    simp [hm36] at hm
    cases w <;> simp [Wertung.und, Wertung.ofBool] at hm

/-- Unter 36 bescheinigten Monaten scheidet die Gleichstellung aus, wie immer die Berechtigung im Herkunftsstaat ist. -/
theorem drittland_unter_drei_jahren (w : Wertung) (m : Nat) (h : m < 36) : drittlandGleichgestellt w m = .nein := by
  have : ¬ 36 ≤ m := by omega
  cases w <;> simp [drittlandGleichgestellt, this, Wertung.und, Wertung.ofBool]

/-- Deckt die Berufserfahrung alle fehlenden Inhalte ab, ist die Gleichwertigkeit gegeben, gleich wie die Ausbildung
    beurteilt wird. -/
theorem erfahrung_ersetzt_fehlende_inhalte (w : Wertung) : gleichwertigkeit w .ja = .gegeben := by
  cases w <;> decide

example : gleichwertigkeit .offen .ja = .gegeben := erfahrung_ersetzt_fehlende_inhalte .offen
example : gleichwertigkeit .offen .offen = .offen ∨ gleichwertigkeit .offen .offen = gleichwertigkeit .ja .nein :=
  gleichwertigkeit_monoton (.offen, .offen) (.ja, .nein) ⟨Or.inl rfl, Or.inl rfl⟩

/-- Ohne Asyl ist der Reisepass vorzulegen, mit Asyl nicht. -/
example : reisepassNoetig .nein = .ja ∧ reisepassNoetig .ja = .nein ∧ reisepassNoetig .offen = .offen := by decide

example : drittlandGleichgestellt .ja 36 = .ja ∧ drittlandGleichgestellt .ja 35 = .nein ∧
    drittlandGleichgestellt .offen 36 = .offen ∧ drittlandGleichgestellt .offen 35 = .nein := by decide
example : drittlandGleichgestellt .ja 48 = .ja := drittland_monoton .ja 36 48 (by omega) (by decide)
example : drittlandGleichgestellt .ja 35 = .nein := drittland_unter_drei_jahren .ja 35 (by omega)
example : lehrgangsDauerInGrenze 36 = true ∧ lehrgangsDauerInGrenze 37 = false := by decide
example : ausgleichNoetig .ja .nein = .ja ∧ ausgleichNoetig .ja .ja = .nein ∧ ausgleichNoetig .nein .offen = .nein ∧
    ausgleichNoetig .ja .offen = .offen := by decide
example : partiellerZugang .ja .ja .ja .ja = .ja ∧ partiellerZugang .ja .ja .nein .offen = .nein ∧
    partiellerZugang .nein .ja .ja .ja = .nein ∧ partiellerZugang .ja .offen .ja .ja = .offen := by decide
example : gleichwertigkeit .ja .nein = .gegeben ∧ gleichwertigkeit .nein .nein = .mitBedingungen ∧
    gleichwertigkeit .nein .offen = .offen := by decide
example : drittlandUrkundeGilt true false false = true ∧ drittlandUrkundeGilt true true false = false ∧
    drittlandUrkundeGilt true true true = true ∧ drittlandUrkundeGilt false false true = false := by decide
example : berechtigtNachAuflage false = .nein ∧ berechtigtNachAuflage true = .offen := by decide
example : unterlagenVerzicht .ja .ja = .offen ∧ unterlagenVerzicht .ja .nein = .nein := by decide
example : bestaetigungsfrist ⟨2027, 3, 1⟩ ⟨2027, 4, 1⟩ = .ja ∧ bestaetigungsfrist ⟨2027, 3, 1⟩ ⟨2027, 4, 2⟩ = .nein := by
  decide +kernel
example : entscheidungsfrist ⟨2027, 3, 1⟩ ⟨2027, 7, 1⟩ = .ja ∧ entscheidungsfrist ⟨2027, 3, 1⟩ ⟨2027, 7, 2⟩ = .nein := by
  decide +kernel
-- 1. April 2027 (Donnerstag) plus drei Tage ist Sonntag, der 4.: er rückt auf Montag, den 5.
example : meldefrist ⟨2027, 4, 1⟩ ⟨2027, 4, 5⟩ = .ja ∧ meldefrist ⟨2027, 4, 1⟩ ⟨2027, 4, 6⟩ = .nein := by
  decide +kernel
example : neueNachweise ⟨2027, 1, 15⟩ ⟨2027, 7, 15⟩ = some false ∧ neueNachweise ⟨2027, 1, 15⟩ ⟨2027, 7, 16⟩ = some true ∧
    neueNachweise ⟨2027, 1, 15⟩ ⟨2027, 1, 14⟩ = none := by decide +kernel
-- Zwei Jahre ab 15. Jänner 2027 enden am Montag, dem 15. Jänner 2029.
example : einzustellen ⟨2027, 1, 15⟩ ⟨2029, 1, 15⟩ none = some .nein ∧
    einzustellen ⟨2027, 1, 15⟩ ⟨2029, 1, 16⟩ none = some .ja ∧
    einzustellen ⟨2027, 1, 15⟩ ⟨2030, 1, 1⟩ (some ⟨2029, 1, 15⟩) = some .nein ∧
    einzustellen ⟨2027, 1, 15⟩ ⟨2030, 1, 1⟩ (some ⟨2029, 1, 16⟩) = some .ja ∧
    einzustellen ⟨2027, 1, 15⟩ ⟨2029, 1, 16⟩ (some ⟨2027, 1, 14⟩) = none := by decide +kernel
-- Frühjahr 2020: Der Zweijahreszeitraum ab dem 2. April 2018 berührt die Zeit des COVID-19-VwBG, danach ist offen.
example : einzustellen ⟨2018, 4, 2⟩ ⟨2020, 4, 15⟩ none = some .offen ∧ einzustellen ⟨2018, 4, 2⟩ ⟨2023, 1, 2⟩ none = some .ja := by
  decide +kernel

/-- Ergebnis eines Antrags auf Anerkennung (SanG § 18, MMHmG § 10). -/
inductive Ausgang where
  /-- Anerkennen ohne Ausgleichsmaßnahme. -/
  | anerkennen
  /-- Anerkennen unter der Bedingung eines Anpassungslehrgangs oder einer Eignungsprüfung. -/
  | mitAusgleich
  /-- Steht nicht fest. -/
  | offen
  deriving DecidableEq, Repr

/-- Anerkennung mit oder ohne Ausgleichsmaßnahme, je nachdem ob sich die Ausbildung wesentlich unterscheidet. -/
def anerkennungsAusgang : Wertung → Ausgang
  | .ja => .mitAusgleich
  | .nein => .anerkennen
  | .offen => .offen

end AustrianLawLean.GesundheitsAnerkennung
