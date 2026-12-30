import AustrianLawLean.LandesVergabe.Nachpruefung

/-!
# Landes-Vergaberechtsschutz: gemeinsamer Kern für Feststellungs-, Folgen-, Einwendungs- und Entscheidungsfristen

Keine Rechtsauskunft. Siehe README.

Gemeinsamer Rechenkern für die Vergaberechtsschutzgesetze von Oberösterreich, Tirol und Wien. Die drei Gesetze verwenden an diesen
Stellen denselben Aufbau; welche Zahl, welcher Stichtag und welche Abweichung gilt, steht in den Länder-Modulen mit Fundstelle. Die
Antragsfristen selbst (10 und 15 Tage, Direktvergabe, Grenze Zuschlag) kommen aus `LandesVergabe.Nachpruefung`.

## Geltungsbeginn

Baustein ohne eigene Vorschrift und ohne Fassung: Ab wann eine Regel gilt, steht in den Länder-Modulen (`inkraft2018`,
`inkraft2020`), die davor kein Ergebnis liefern.

## Lesarten

* **Sechs Monate „ab dem auf die Zuschlagserteilung folgenden Tag“** (`nachZuschlag`): Der Ausdruck kann so gelesen werden, dass der
  Tag des Zuschlags nicht mitzählt (Ende am gleichen Monatstag wie der Zuschlag, § 32 Abs 2 AVG), oder so, dass die Monate erst am
  Folgetag zu laufen beginnen (Ende am gleichen Monatstag wie der Folgetag). Keine Fundstelle entscheidet; das Ergebnis ist die
  Spanne zwischen beiden, mit der Verschiebung an freien Tagen.
* **Verfahrenshilfe** (`feststellungsFrist`): Wurde die Verfahrenshilfe innerhalb der Frist beantragt, beginnt die Frist des
  Feststellungsantrags mit der Zustellung des Bestellungsbeschlusses und der Unterlagen. Ist (noch) nichts zugestellt oder wurde
  der Antrag abgewiesen, gibt es hier kein Ende (`none`): Für die Abweisung nennt § 8a Abs 7 Satz 2 VwGVG eine Regel, die
  Oberösterreich und Tirol aber nicht in Bezug nehmen (sie verweisen auf den ersten Satz), und Wien nennt nur die Bestellung.
* **COVID-19** (März und April 2020): Fristen in dieser Zeit werden nicht gerechnet (`covidBetroffen`, bis 30. April 2020; beim Antrag auf Nachprüfung `covidBetroffenAntrag` mit dem Stichtag 5. April für den Beginn). Bei den
  Entscheidungsfristen bleibt `ja` stehen, wenn schon bis zum rechnerischen Ende entschieden wurde, denn eine Hemmung verlängert nur.

## Nicht modelliert

* Die Hemmung selbst (§§ 1 und 2 COVID-19-VwBG) wird nicht gerechnet, nur der betroffene Zeitraum ausgeschieden.
-/

namespace AustrianLawLean.LandesVergabe.Fristkern

open AustrianLawLean.Grundlagen
open AustrianLawLean.LandesVergabe.Nachpruefung (Ausgang mitZuschlagsgrenze fristende covidBetroffen covidBetroffenAntrag
  innerhalbMonate innerhalbTage)

/-- Die Tageszahl (`Datum.toTag`) ist nur für Daten ab dem Jahr 2000 zählbar; jede Frist hier beginnt später. -/
def zaehlbar (d : Datum) : Bool := Datum.le ⟨2000, 1, 1⟩ d

/-- Ein Antrag auf Nachprüfung: Frist von `tage` Tagen ab `beginn`, begrenzt durch Zuschlag oder Widerruf
(`zuschlagOderWiderruf`, `none`: noch nicht). Ist der Zuschlag schon vor dem Antragstag erteilt, steht ‚nicht mehr zulässig‘ fest,
auch in der COVID-Zeit; sonst liefert eine Frist in der COVID-Zeit `none`. Am Zuschlagstag selbst ist es offen, außer die Frist
ist schon vorher abgelaufen: Dann steht ihr Ende. `antragstag`: Tag der Einbringung oder der Postaufgabe. -/
def antragAusgang (beginn : Datum) (tage : Nat) (zuschlagOderWiderruf : Option Datum) (antragstag : Datum) : Option Ausgang :=
  let e := fristende beginn tage
  match mitZuschlagsgrenze zuschlagOderWiderruf antragstag (.bis e) with
  | .nichtMehrZulaessig => some .nichtMehrZulaessig
  | x =>
    if covidBetroffenAntrag beginn tage then none
    else if x = .amZuschlagstag ∧ zaehlbar antragstag ∧ e.spaet < antragstag.toTag then some (.bis e)
    else some x

/-- Sechs Monate ab `kenntnis`, nach § 32 Abs 2 AVG gezählt und nach § 33 Abs 2 AVG verschoben. -/
def sechsMonate (kenntnis : Datum) : Option Fristende.Ende :=
  let e := kenntnis.plusMonate 6
  if !zaehlbar kenntnis || covidBetroffen kenntnis (e.toTag - kenntnis.toTag) then none
  else some (Fristende.endeAvgOderArt5 e)

/-- Verfahrenshilfe für den Feststellungsantrag. -/
inductive Verfahrenshilfe where
  /-- Nicht beantragt. -/
  | nichtBeantragt
  /-- Am Tag `antrag` beantragt; `zustellung`: Tag, an dem Bestellungsbeschluss und Unterlagen dem Rechtsanwalt zugestellt sind
  (`none`: nicht zugestellt, etwa weil noch nicht entschieden oder abgewiesen). -/
  | beantragt (antrag : Datum) (zustellung : Option Datum)
  deriving DecidableEq, Repr

/-- Feststellungsantrag: sechs Monate ab Kenntnis. Wurde die Verfahrenshilfe innerhalb dieser Frist beantragt, beginnt die Frist
mit der Zustellung neu. Ein Antrag nach Fristablauf ändert nichts; lässt sich die Rechtzeitigkeit nicht sagen, gibt es kein Ende. -/
def feststellungsFrist (kenntnis : Datum) (vh : Verfahrenshilfe) : Option Fristende.Ende :=
  match vh with
  | .nichtBeantragt => sechsMonate kenntnis
  | .beantragt antrag zustellung =>
    match sechsMonate kenntnis with
    | none => none
    | some e =>
      match e.rechtzeitig antrag.toTag with
      | .ja => zustellung.bind sechsMonate
      | .nein => some e
      | .offen => none

/-- Die Antragsziffern, für die die Folgen eines Vertrags an eine Frist geknüpft sind (Z 2 bis 4). -/
inductive Ziffer where
  | z2
  | z3
  | z4
  deriving DecidableEq, Repr

/-- Sechs Monate „ab dem auf die Zuschlagserteilung folgenden Tag“, als Spanne der beiden Lesarten (siehe Kopf). -/
def nachZuschlag (zuschlag : Datum) : Option Fristende.Ende :=
  let a := zuschlag.plusMonate 6
  let b := (zuschlag.plusTage 1).plusMonate 6
  if covidBetroffen zuschlag (b.toTag - zuschlag.toTag) then none
  else some (Fristende.Ende.aus (Fristende.endeAvgOderArt5 a).frueh (Fristende.endeAvgOderArt5 b).spaet)

/-- Frist, bis zu der der Antrag eingebracht sein muss, damit die Folgen für den Vertrag (Nichtigerklärung, Aufhebung) eintreten
können. `bieter`: verbliebener Bieter im Vergabeverfahren. Er hat 30 Tage ab der Mitteilung der Zuschlagserteilung
(`mitteilung`, `none`: nicht erfolgt oder nicht bekannt, dann kein Ende). Wer nicht verblieben ist, hat bei Z 2 30 Tage ab der erstmaligen Verfügbarkeit der Bekanntgabe (`bekanntgabe`), bei
Z 3 oder 4 nennt der zweite Satz keine Frist, es bleibt beim ersten (sechs Monate, Lesart). `ausnahme`: Ausnahme für die Vergabe
ohne vorherige Bekanntmachung; sie betrifft nur Z 2. Ist sie nicht verneint, gibt es kein Ende. -/
def vertragsFrist (z : Ziffer) (bieter : Bool) (ausnahme : Wertung.Wertung) (zuschlag : Datum)
    (mitteilung bekanntgabe : Option Datum) : Option Fristende.Ende :=
  let dreissig (o : Option Datum) : Option Fristende.Ende :=
    o.bind fun b => if !zaehlbar b || covidBetroffen b 30 then none else some (fristende b 30)
  if !zaehlbar zuschlag then none
  else if z = .z2 ∧ ausnahme ≠ .nein then none
  else if bieter then dreissig mitteilung
  else if z = .z2 then dreissig bekanntgabe
  else nachZuschlag zuschlag

/-- Ob eine Handlung am Tag `tag` die Frist `ende` wahrt; `offen`, wo kein Ende feststeht. -/
def wahrt (ende : Option Fristende.Ende) (tag : Datum) : Wertung.Wertung :=
  if !zaehlbar tag then .offen else
  match ende with
  | none => .offen
  | some e => e.rechtzeitig tag.toTag

/-- Ob ein Antrag am `antragstag` die Frist wahrt, von der die Folgen für den Vertrag abhängen. Steht die Ausnahme ohne
Bekanntmachung für Z 2 fest (`ausnahme = ja`), gelten die Folgen nicht, gleich wann der Antrag kommt: `nein`. -/
def vertragsRechtzeitig (z : Ziffer) (bieter : Bool) (ausnahme : Wertung.Wertung) (zuschlag : Datum)
    (mitteilung bekanntgabe : Option Datum) (antragstag : Datum) : Wertung.Wertung :=
  if z = .z2 ∧ ausnahme = .ja then .nein
  else wahrt (vertragsFrist z bieter ausnahme zuschlag mitteilung bekanntgabe) antragstag

/-- Zehn Tage für begründete Einwendungen ab `beginn` (Zustellung der Verständigung oder Bekanntmachung). Findet vorher eine
mündliche Verhandlung statt (`verhandlung`), sind die Einwendungen spätestens dort zu erheben: Sagt der Text ‚sind zu erheben‘
(`muss`), endet die Frist an diesem Tag; sagt er ‚können‘, ist offen, ob die Frist gekürzt wird. -/
def einwendungsFrist (beginn : Datum) (verhandlung : Option Datum) (muss : Bool) : Option Fristende.Ende :=
  if !zaehlbar beginn || covidBetroffen beginn 10 then none else
  let e := fristende beginn 10
  match verhandlung with
  | none => some e
  | some v =>
    if v.toTag < beginn.toTag then none
    else if e.spaet < v.toTag then some e
    else if muss then some (Fristende.Ende.aus (min v.toTag e.frueh) (min v.toTag e.spaet))
    else some (Fristende.Ende.aus (min v.toTag e.frueh) e.spaet)

/-- Eine Hemmung verlängert nur: `ja` bleibt, jedes andere Ergebnis wird in der COVID-Zeit `offen`. -/
def mitHemmung (einlangen : Datum) (tage : Nat) (r : Wertung.Wertung) : Wertung.Wertung :=
  if covidBetroffen einlangen tage ∧ r ≠ .ja then .offen else r

/-- Entscheidungsfrist in Monaten ab dem Einlangen (Lesart Absendung, siehe Länder-Module). -/
def entschiedenInMonaten (einlangen entscheidung : Datum) (monate : Nat) : Wertung.Wertung :=
  if !zaehlbar einlangen then .offen else
  mitHemmung einlangen ((einlangen.plusMonate monate).toTag - einlangen.toTag) (innerhalbMonate einlangen entscheidung monate)

/-- Entscheidungsfrist in Tagen ab dem Einlangen (Lesart Absendung, siehe Länder-Module). -/
def entschiedenInTagen (einlangen entscheidung : Datum) (tage : Nat) : Wertung.Wertung :=
  if !zaehlbar einlangen then .offen else
  mitHemmung einlangen tage (innerhalbTage einlangen entscheidung tage)

/-- Die Verfahren vor dem Landesverwaltungsgericht. -/
inductive Verfahrensart where
  | nachpruefung
  | einstweiligeVerfuegung
  | feststellung
  deriving DecidableEq, Repr

/-- Höchstgrenze einer Mutwillensstrafe: höchstens ein Prozent des geschätzten Auftragswertes und höchstens `deckelCent`. Beträge in
Cent, ohne Rundung. -/
def imDeckel (auftragswertCent strafeCent deckelCent : Nat) : Bool :=
  decide (strafeCent * 100 ≤ auftragswertCent) && decide (strafeCent ≤ deckelCent)

/-- Eine Strafe im Rahmen übersteigt nie den festen Deckel. -/
theorem imDeckel_hoechstens (a s d : Nat) (h : imDeckel a s d = true) : s ≤ d := by
  simp only [imDeckel, Bool.and_eq_true, decide_eq_true_eq] at h
  exact h.2

/-- Die Ausnahme ohne Bekanntmachung wirkt bei Z 3 und 4 nicht: Das Ende ist dasselbe, was immer über sie bekannt ist. -/
theorem vertragsFrist_ausnahme_nur_z2 (bieter : Bool) (a b : Wertung.Wertung) (z : Datum) (m k : Option Datum) :
    vertragsFrist .z3 bieter a z m k = vertragsFrist .z3 bieter b z m k ∧
      vertragsFrist .z4 bieter a z m k = vertragsFrist .z4 bieter b z m k := by
  simp [vertragsFrist]

/-- Zuschlag am 30. September 2026: Ende zwischen dem 30. März 2027 (Dienstag) und dem 1. April 2027 (Donnerstag). -/
example : nachZuschlag ⟨2026, 9, 30⟩ = some (.offen (Datum.toTag ⟨2027, 3, 30⟩) (Datum.toTag ⟨2027, 4, 1⟩)) := by
  decide +kernel

/-- Verfahrenshilfe: am letzten Tag beantragt und am 3. Mai 2027 zugestellt, Ende 3. November 2027; einen Tag zu spät beantragt,
bleibt das ursprüngliche Ende; nicht zugestellt, gibt es kein Ende. -/
example :
    feststellungsFrist ⟨2026, 8, 31⟩ (.beantragt ⟨2027, 3, 1⟩ (some ⟨2027, 5, 3⟩)) = some (.am (Datum.toTag ⟨2027, 11, 3⟩)) ∧
    feststellungsFrist ⟨2026, 8, 31⟩ (.beantragt ⟨2027, 3, 2⟩ (some ⟨2027, 5, 3⟩)) = some (.am (Datum.toTag ⟨2027, 3, 1⟩)) ∧
    feststellungsFrist ⟨2026, 8, 31⟩ (.beantragt ⟨2027, 3, 1⟩ none) = none := by
  decide +kernel

/-- Einwendungen: ab dem 2. März 2026 bis 12. März; eine Verhandlung am 6. März kürzt bei ‚sind zu erheben‘ auf diesen Tag, bei
‚können‘ ist offen; eine Verhandlung nach Fristablauf ändert nichts. -/
example :
    einwendungsFrist ⟨2026, 3, 2⟩ none true = some (.am (Datum.toTag ⟨2026, 3, 12⟩)) ∧
    einwendungsFrist ⟨2026, 3, 2⟩ (some ⟨2026, 3, 6⟩) true = some (.am (Datum.toTag ⟨2026, 3, 6⟩)) ∧
    einwendungsFrist ⟨2026, 3, 2⟩ (some ⟨2026, 3, 6⟩) false =
      some (.offen (Datum.toTag ⟨2026, 3, 6⟩) (Datum.toTag ⟨2026, 3, 12⟩)) ∧
    einwendungsFrist ⟨2026, 3, 2⟩ (some ⟨2026, 3, 13⟩) true = some (.am (Datum.toTag ⟨2026, 3, 12⟩)) := by
  decide +kernel

/-- COVID-Zeit bei Entscheidungen: Einlangen 1. April 2020. Rechtzeitig bis 1. Juni 2020 bleibt `ja`, danach `offen`. -/
example : entschiedenInMonaten ⟨2020, 4, 1⟩ ⟨2020, 5, 29⟩ 2 = .ja ∧ entschiedenInMonaten ⟨2020, 4, 1⟩ ⟨2020, 6, 10⟩ 2 = .offen ∧
    entschiedenInTagen ⟨2020, 4, 1⟩ ⟨2020, 5, 29⟩ 10 = .offen := by
  decide +kernel

end AustrianLawLean.LandesVergabe.Fristkern
