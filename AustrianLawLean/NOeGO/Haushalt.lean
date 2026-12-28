import AustrianLawLean.GemeindeOrdnung.Haushalt
import AustrianLawLean.Grundlagen.Wertung

/-!
# NÖ Gemeindeordnung 1973: Voranschlag, Kassenkredite, Rechnungsabschluss und Genehmigung von Schulden

Keine Rechtsauskunft. Siehe README.

Quelle: RIS, NÖ Gemeindeordnung 1973, Gesetzesnummer 20000105, Fassung vom 26. Dezember 2026, CC BY 4.0.
Die Bestimmungen (Dokumentnummern `LNO…`):

* **§ 73 Abs 1 und 2** (`LNO40085253`): „Der Bürgermeister hat jährlich spätestens sechs Wochen vor Beginn des Finanzjahres den
  Entwurf des Voranschlages einschließlich des Dienstpostenplans zu erstellen und durch zwei Wochen zur öffentlichen Einsicht
  aufzulegen.“ Der Entwurf ist „sodann mindestens zwei Wochen vor Beginn des Finanzjahres vom Bürgermeister dem Gemeinderat
  vorzulegen“.
* **§ 79 Abs 1 und 1a** (`LNO40085260`): Kassenkredite dürfen „10 % der Summe der Erträge des Ergebnisvoranschlages nicht
  übersteigen“; „vom 1.1.2024 bis 31.12.2027 16 %, vom 1.1.2028 bis 31.12.2028 14 %, vom 1.1.2029 bis zum 31.12.2029 12 %
  und ab dem 1.1.2030 sodann wieder 10 %. Kassenkredite dürfen nicht zur Bedeckung von Investitionsmaßnahmen verwendet werden.“
* **§ 126 Abs 6 und 15** (`LNO40085308`): „§ 79 Abs. 1a tritt mit Ablauf des 31. Dezember 2026 außer Kraft.“ und „§ 79 Abs. 1a
  in der Fassung des Landesgesetzes LGBl. Nr. 10/2026 tritt am 1. Jänner 2025 in Kraft.“ Für den 2. Jänner 2027 führt das RIS
  zwei Fassungen des § 79: eine ohne Abs 1a (ab 1. Jänner 2027) und die mit Abs 1a (`LNO40085260`).
* **§ 69d Abs 2** (`LNO40085246`): „Fremdwährungsfinanzierungen sind unzulässig.“
* **§ 73 Abs 6 und § 83 Abs 6:** „Für die Dauer außergewöhnlicher Verhältnisse (§ 44 Abs. 4) kann von der Frist zur Vorlage an den
  Gemeinderat abgewichen werden.“ Ob solche Verhältnisse vorliegen, ist Eingabe (`aussergewoehnlich`); liegen sie vor und ist
  die Frist um, ist die Antwort `offen`, denn wie weit abgewichen werden darf, sagt der Satz nicht. § 84 kennt keine solche
  Ausnahme.
* **§ 83 Abs 5** (`LNO40085264`): Der Entwurf des Rechnungsabschlusses ist „vor der Vorlage an den Gemeinderat, die spätestens
  drei Monate nach Ablauf des Finanzjahres zu erfolgen hat, zwei Wochen hindurch im Gemeindeamt zur öffentlichen Einsicht
  aufzulegen“.
* **§ 84** (`LNO40085265`): „dass dieser samt den Beilagen und den Ergebnissen der Prüfung gemäß § 68a Abs. 3 spätestens vier
  Monate nach Ablauf des Finanzjahres der Aufsichtsbehörde in einem elektronischen, maschinenlesbaren Format zur Kenntnis
  gebracht werden kann“.
* **§ 90 Abs 2** (`LNO40085272`): „Maßnahmen im Sinne des Abs. 1 Z 2 und 3 bedürfen keiner Genehmigung, wenn der Wert der
  Einzelmaßnahme 3 % der Summe der Erträge des Ergebnisvoranschlages des Finanzjahres nicht übersteigt. Überschreitet der
  Gesamtwert aller in einem Finanzjahr getätigten Maßnahmen gemäß Abs. 1 Z 2 und 3 10 % der Summe der Erträge des
  Ergebnisvoranschlages des Finanzjahres, bedarf jede weitere Maßnahme in diesem Finanzjahr - unabhängig vom Wert der
  Einzelmaßnahme - einer Genehmigung.“ Für Grundstücke (Z 1) gilt die Grenze von 3 % ohne Summe.
* **§ 90 Abs 4 Z 1**: Die Veräußerung ist genehmigungsfrei, „wenn der Kaufpreis den ortsüblichen Preis nicht unterschreitet. Dies
  muss durch ein Gutachten eines Amtssachverständigen oder eines gerichtlich beeideten Sachverständigen vor Beschlussfassung
  nachgewiesen werden“.
* **§ 90 Abs 7**: „Entscheidet die Landesregierung über einen Genehmigungsantrag der Gemeinde nicht innerhalb von drei Monaten
  nach Einlangen desselben, so gilt die Genehmigung als erteilt. Zur Wahrung des Parteiengehörs ohne Anforderung von Unterlagen
  verlängert sich diese Frist auf sechs Monate.“

## Geltungsbeginn

§§ 73, 83, 84 und 90 gelten in dieser Fassung ab dem 27. Jänner 2026, § 79 ab dem 1. Jänner 2025; für einen früheren Stichtag
antwortet das Modell mit `none`. Vor dem 1. Jänner 2025 sah § 79 Abs 1a (`LNO40055229`) für 2025 14 %, für 2026 12 % und ab
2027 wieder 10 % vor. § 90 in der Fassung `LNO40074459` (bis 26. Jänner 2026) rechnete mit dem Haushaltsjahr, kannte weniger
Ausnahmen in Abs 4 und sagte nicht, dass befreite Maßnahmen in die 10 % nicht einzurechnen sind.

## Rechtsprechung

Abgefragt am 26. Dezember 2026. OGH 23. Juni 2020, 5 Ob 20/20g (`ECLI:AT:OGH0002:2021:E129109`): Ohne die Genehmigung darf das
Grundbuch den Erwerb nicht eintragen; über Zweifel entscheidet die Landesregierung. Ein Gutachten, das einen konkreten
Verkehrswert über dem Kaufpreis ausweist, erfüllt Abs 4 Z 1 auch dann nicht, wenn es eine Schätztoleranz nennt: »Der in § 90
Abs 4 Z 1 NÖ GO geforderte Nachweis wurde damit jedenfalls nicht erbracht.« Abfragen ‚NÖ GdO 1973‘ §§ 73, 79, 83 und 84 (Justiz, VwGH, VfGH, LVwG): ohne Treffer. § 90: Justiz 0, LVwG 0, VfGH 1
(1. März 1982, B448/80: Beschwerdelegitimation, ohne Folge für das Modell), VwGH 1
(VwGH 18. November 1975, 0540/75, `ECLI:AT:VWGH:1975:1975000540.X01`: gegen die Versagung kann nur die Gemeinde beschweren,
nicht der Vertragspartner; alte Fassung).

## COVID-19

LGBl. Nr. 34/2020 hat §§ 73 Abs 6 und 83 Abs 6 eingefügt; sie gelten unbefristet. Die COVID-Gesetze LGBl. Nr. 107/2020 und
35/2021 ändern an den gerechneten Fristen nichts.

## Lesarten

* **Gilt § 79 Abs 1a ab 2027 noch?** Abs 1a nennt Sätze bis 2030 und ab dann, § 126 Abs 6 lässt Abs 1a aber mit Ablauf des
  31. Dezember 2026 außer Kraft treten. Entweder ist Abs 6 durch die spätere Neufassung überholt, oder ab 2027 gelten nur die
  10 % des Abs 1. Das Modell entscheidet das nicht: Ab dem Finanzjahr 2027 antwortet `kassenkreditGrenzeEingehalten` nur dort mit
  Ja oder Nein, wo beide Lesarten übereinstimmen. Auch das ausdrückliche Verbot für Investitionen steht nur in Abs 1a; ohne
  Abs 1a ist es im Modell `offen`, nicht erlaubt.
* **Die Maßnahme, die die 10 % überschreitet** (Anwendung): „jede weitere Maßnahme“ kann erst die nach dem Überschreiten
  meinen oder schon die, mit der die Summe die 10 % übersteigt. Das Modell gibt dafür `offen`.
* **Entscheidung und Fiktion (§ 90 Abs 7).** Nur eine Entscheidung innerhalb der Frist hindert die Fiktion. Eine spätere
  nimmt die schon erteilte Genehmigung nicht weg; am letzten Tag einer Frist an einem freien Tag bleibt es `offen`.
* **Befreite Maßnahmen** nach Abs 4 zählen nicht zur Summe (Abs 2 letzter Satz); der Aufrufer gibt nur die übrigen an.
  Grundstücke (Z 1) zählen ebenfalls nicht dazu, denn Abs 2 nennt nur Z 2 und 3.
* **Fristen an freien Tagen** wie in `GemeindeOrdnung/Sitzungsfristen.lean`.

## Befunde

* **Kassenkredit nach Finanzjahr (`NOeGO.Haushalt.kassenkreditProzent`).** Abs 1a nennt für 2025 bis 2027 16 %, für 2028
  14 %, für 2029 12 %, ab 2030 10 % (`prozent_fallend`). Der Gemeinderat kann nur einen niedrigeren Satz festlegen
  (`gemeinderat_senkt_nur`).
* **Widerspruch ab 2027 (mutmaßlicher Fehler im Text).** § 126 Abs 6 setzt Abs 1a mit Ende 2026 außer Kraft, obwohl Abs 1a
  Sätze für die Jahre danach nennt (LGBl. Nr. 10/2026 hat Abs 1a ersetzt und Abs 6 aus LGBl. Nr. 18/2021 stehen lassen). Zwischen 10 % und dem Satz des Abs 1a ist ein Kassenkredit ab 2027 daher `offen`; bis
  10 % ist er in Euro, nicht für Investitionen und ohne niedrigeren Satz des Gemeinderats jedenfalls zulässig
  (`bis_zehn_prozent_sicher`).
* **Nach Erreichen der 10 % hilft keine kleine Maßnahme mehr (`ueber_zehn_immer`).** Jedes weitere Darlehen braucht dann die
  Genehmigung, auch ein kleines, außer es ist nach Abs 4 befreit.
* **Verkauf unter dem Gutachtenswert (`verkauf_unter_wert_nicht_befreit`).** Auch wenige Prozent darunter sind nicht befreit.

## Nicht modelliert

* Die Ausnahme des § 90 Abs 1 Z 1 (Baurecht nach dem NÖ Wohnungsförderungsgesetz 2005 samt Nebenrechten) ebenso: Sie ist
  Teil von `Massnahme.befreit`. `genehmigungNoetig` prüft das Fremdwährungsverbot des § 69d Abs 2 nicht.
* § 90 Abs 4 Z 2 bis 11 im Einzelnen (Förderdarlehen, Wasser und Abfall, Gemeindeverbände, Breitband): die Befreiung ist eine
  Wertung des Aufrufers (`Massnahme.befreit`).
* § 90 Abs 5 und 6 (Versagungsgründe).
* § 73 Abs 3 und 4, § 83 Abs 1 bis 4 und 6. § 73 Abs 5 und die §§ 74 bis 78 (Haushaltsführung ohne Voranschlag, Nachtrag,
  Durchführung, Darlehen, Haftungen) stehen, mit dem dort Offengelassenen, in `NOeGO.Haushaltsfuehrung`.

-/

-- Modultabelle: §§ 73, 79, 83, 84 und 90 NÖ GO (Niederösterreich) | `bis_zehn_prozent_sicher`, `ueber_zehn_immer`, `verkauf_unter_wert_nicht_befreit`

namespace AustrianLawLean.NOeGO.Haushalt

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.GemeindeOrdnung.Haushalt
open AustrianLawLean.GemeindeOrdnung.Sitzungsfristen

/-- Ab diesem Tag gelten §§ 73, 83, 84 und 90 in der modellierten Fassung. -/
def beginn2026 : Datum := ⟨2026, 1, 27⟩

/-- Ab diesem Tag gilt § 79 in der modellierten Fassung. -/
def beginnKassen : Datum := ⟨2025, 1, 1⟩

/-! ## § 73: Voranschlag -/

/-- § 73 Abs 1: Entwurf spätestens sechs Wochen (42 Tage) vor dem 1. Jänner des Finanzjahres `jahr`. -/
def entwurfRechtzeitig (jahr : Nat) (erstellt stichtag : Datum) : Option Wertung :=
  if jahr < 2027 then none
  else seit beginn2026 stichtag (vorDemTagRueckwaerts ⟨jahr, 1, 1⟩ erstellt 42)

/-- § 73 Abs 2 und 6: Vorlage an den Gemeinderat mindestens zwei Wochen (14 Tage) vor Beginn des Finanzjahres.
`aussergewoehnlich`: außergewöhnliche Verhältnisse nach § 44 Abs 4. `none` auch für Finanzjahre vor 2027 (deren Frist lag vor
dem Geltungsbeginn). -/
def vorlageRechtzeitig (jahr : Nat) (vorgelegt : Datum) (aussergewoehnlich : Wertung) (stichtag : Datum) : Option Wertung :=
  if jahr < 2027 then none
  else
    let r := vorDemTagRueckwaerts ⟨jahr, 1, 1⟩ vorgelegt 14
    seit beginn2026 stichtag (Wertung.oder r (Wertung.und aussergewoehnlich .offen))

/-- § 73 Abs 1: Auflage „durch zwei Wochen“ (Rechenhilfe ohne Stichtag). -/
def auflageReicht (tage : Nat) : Bool := decide (14 ≤ tage)

/-! ## § 79: Kassenkredite -/

/-- § 79 Abs 1 und 1a: der Höchstsatz in Prozent im Finanzjahr `jahr`; `none` für Jahre vor 2025. -/
def kassenkreditProzent (jahr : Nat) : Option Nat :=
  if jahr < 2025 then none
  else if jahr ≤ 2027 then some 16
  else if jahr = 2028 then some 14
  else if jahr = 2029 then some 12
  else some 10

/-- § 79 Abs 1 Satz 3: der Satz, der gilt, wenn der Gemeinderat beim Voranschlag einen niedrigeren festgelegt hat. -/
def geltenderProzent (gesetzlich : Nat) (gemeinderat : Option Nat) : Nat :=
  match gemeinderat with
  | some g => min g gesetzlich
  | none => gesetzlich

/-- § 79: Hält ein Stand an Kassenkrediten von `betrag` Cent die Höchstgrenze ein (nicht: ist er zulässig; Zweck und Rückzahlung
prüft die Funktion nicht), bei Erträgen des Ergebnisvoranschlags von `ertraege` Cent?
§ 69d Abs 2: in Fremdwährung nie (vor dem 27. Jänner 2026: ältere Fassung nicht gelesen, `offen`).
Ab 2027 werden beide Lesarten zu § 126 Abs 6 gerechnet (mit Abs 1a; nur die 10 % des Abs 1); wo sie abweichen: `offen`. -/
def kassenkreditGrenzeEingehalten (betrag ertraege : Nat) (gemeinderat : Option Nat) (fuerInvestition fremdwaehrung : Bool) (jahr : Nat)
    (stichtag : Datum) : Option Wertung :=
  match kassenkreditProzent jahr with
  | none => none
  | some p =>
    let mit1a := !fuerInvestition && imAnteil betrag ertraege (geltenderProzent p gemeinderat) 100
    let ohne1a := imAnteil betrag ertraege (geltenderProzent 10 gemeinderat) 100
    seit beginnKassen stichtag
      (if fremdwaehrung then (if Datum.le beginn2026 stichtag then .nein else .offen)
       else if jahr < 2027 then Wertung.ofBool mit1a
       else if mit1a && ohne1a && !fuerInvestition then .ja
       else if !mit1a && !ohne1a then .nein
       else .offen)

/-- Der gesetzliche Höchstsatz steigt von einem Jahr zum nächsten nie. -/
theorem prozent_fallend (j p q : Nat) (hp : kassenkreditProzent j = some p) (hq : kassenkreditProzent (j + 1) = some q) :
    q ≤ p := by
  unfold kassenkreditProzent at hp hq
  repeat' split at hp
  all_goals repeat' split at hq
  all_goals simp at hp hq
  all_goals omega

/-- Ein Beschluss des Gemeinderates kann den Satz nur senken. -/
theorem gemeinderat_senkt_nur (p : Nat) (g : Option Nat) : geltenderProzent p g ≤ p := by
  unfold geltenderProzent
  split
  · exact Nat.min_le_right _ _
  · exact Nat.le_refl _

/-- Für Investitionen bejaht das Modell einen Kassenkredit in keinem Jahr. -/
theorem nie_fuer_investition (b e : Nat) (g : Option Nat) (w : Bool) (j : Nat) (s : Datum) :
    kassenkreditGrenzeEingehalten b e g true w j s ≠ some .ja := by
  unfold kassenkreditGrenzeEingehalten seit
  split
  · simp
  · split
    · repeat' split
      all_goals simp_all [Wertung.ofBool]
      all_goals split <;> simp
    · simp

/-- Bis 10 % (ohne niedrigeren Satz des Gemeinderates, nicht für Investitionen) ist der Kassenkredit in jedem Jahr ab 2025
zulässig, unter beiden Lesarten. -/
theorem bis_zehn_prozent_sicher (b e j : Nat) (s : Datum) (hj : 2025 ≤ j) (hb : imAnteil b e 10 100 = true)
    (hs : Datum.le beginnKassen s = true) : kassenkreditGrenzeEingehalten b e none false false j s = some .ja := by
  have hp : ∃ p, kassenkreditProzent j = some p ∧ 10 ≤ p := by
    unfold kassenkreditProzent
    repeat' split
    all_goals first | omega | exact ⟨_, rfl, by omega⟩
  obtain ⟨p, hp, h10⟩ := hp
  have h1 : imAnteil b e p 100 = true := by
    unfold imAnteil at *
    rw [decide_eq_true_eq] at *
    exact Nat.le_trans hb (Nat.mul_le_mul_left e h10)
  unfold kassenkreditGrenzeEingehalten seit
  simp only [hp, geltenderProzent, h1, hb, Bool.not_false, Bool.and_self, ite_eq_left hs]
  simp [Wertung.ofBool]

/-- Beispiel: 2026 sind 16 % möglich, ein Cent mehr nicht; 2027 ist alles über 10 % bis 16 % offen; 2030 sind es 10 %. -/
example : kassenkreditGrenzeEingehalten 1600 10000 none false false 2026 ⟨2026, 3, 1⟩ = some .ja ∧
    kassenkreditGrenzeEingehalten 1601 10000 none false false 2026 ⟨2026, 3, 1⟩ = some .nein ∧
    kassenkreditGrenzeEingehalten 1000 10000 none false false 2027 ⟨2027, 3, 1⟩ = some .ja ∧
    kassenkreditGrenzeEingehalten 1001 10000 none false false 2027 ⟨2027, 3, 1⟩ = some .offen ∧
    kassenkreditGrenzeEingehalten 1600 10000 none false false 2027 ⟨2027, 3, 1⟩ = some .offen ∧
    kassenkreditGrenzeEingehalten 1601 10000 none false false 2027 ⟨2027, 3, 1⟩ = some .nein ∧
    kassenkreditGrenzeEingehalten 100 10000 none true false 2027 ⟨2027, 3, 1⟩ = some .offen ∧
    kassenkreditGrenzeEingehalten 100 10000 none true false 2026 ⟨2026, 3, 1⟩ = some .nein ∧
    kassenkreditGrenzeEingehalten 1001 10000 none false false 2030 ⟨2030, 3, 1⟩ = some .nein ∧
    kassenkreditGrenzeEingehalten 1600 10000 (some 15) false false 2026 ⟨2026, 3, 1⟩ = some .nein ∧
    kassenkreditGrenzeEingehalten 1600 10000 none false false 2024 ⟨2026, 3, 1⟩ = none ∧
    kassenkreditGrenzeEingehalten 1600 10000 none false false 2026 ⟨2024, 12, 31⟩ = none ∧
    kassenkreditGrenzeEingehalten 100 10000 none false true 2026 ⟨2026, 3, 1⟩ = some .nein := by decide +kernel

example : kassenkreditProzent 2027 = some 16 ∧ kassenkreditProzent 2028 = some 14 ∧ kassenkreditProzent 2029 = some 12 ∧
    kassenkreditProzent 2030 = some 10 := by decide

/-! ## §§ 83, 84: Rechnungsabschluss -/

/-- § 83 Abs 5 und 6: Vorlage an den Gemeinderat spätestens drei Monate nach Ablauf des Finanzjahres `jahr`.
`aussergewoehnlich`: außergewöhnliche Verhältnisse nach § 44 Abs 4. `none`: Jahr vor 2025 oder Vorlage vor dem 31. Dezember
des Jahres. -/
def abschlussAnGemeinderat (jahr : Nat) (tag : Datum) (aussergewoehnlich : Wertung) (stichtag : Datum) : Option Wertung :=
  if jahr < 2025 || Datum.lt tag ⟨jahr, 12, 31⟩ then none
  else seit beginn2026 stichtag
    (Wertung.oder (binnenMonaten ⟨jahr, 12, 31⟩ tag 3) (Wertung.und aussergewoehnlich .offen))

/-- § 84: der Aufsichtsbehörde spätestens vier Monate nach Ablauf des Finanzjahres. `none`: Jahr vor 2025 oder Vorlage vor dem
31. Dezember des Jahres. -/
def abschlussAnAufsicht (jahr : Nat) (tag stichtag : Datum) : Option Wertung :=
  if jahr < 2025 || Datum.lt tag ⟨jahr, 12, 31⟩ then none
  else seit beginn2026 stichtag (binnenMonaten ⟨jahr, 12, 31⟩ tag 4)

/-- Beispiel: Für 2026 ist der 31. März 2027 rechtzeitig, der 1. April 2027 nicht (außer bei außergewöhnlichen Verhältnissen:
dann `offen`); die Aufsicht hat bis 30. April 2027. -/
example : abschlussAnGemeinderat 2026 ⟨2027, 3, 31⟩ .nein ⟨2027, 1, 1⟩ = some .ja ∧
    abschlussAnGemeinderat 2026 ⟨2027, 4, 1⟩ .nein ⟨2027, 1, 1⟩ = some .nein ∧
    abschlussAnGemeinderat 2026 ⟨2027, 4, 1⟩ .ja ⟨2027, 1, 1⟩ = some .offen ∧
    abschlussAnGemeinderat 2026 ⟨2027, 3, 31⟩ .ja ⟨2027, 1, 1⟩ = some .ja ∧
    abschlussAnGemeinderat 2026 ⟨2026, 12, 30⟩ .nein ⟨2027, 1, 1⟩ = none ∧
    abschlussAnGemeinderat 2024 ⟨2026, 3, 1⟩ .nein ⟨2027, 1, 1⟩ = none ∧
    abschlussAnAufsicht 2026 ⟨2027, 4, 30⟩ ⟨2027, 1, 1⟩ = some .ja ∧
    abschlussAnAufsicht 2026 ⟨2027, 5, 3⟩ ⟨2027, 1, 1⟩ = some .nein ∧
    abschlussAnAufsicht 2026 ⟨2026, 12, 30⟩ ⟨2027, 1, 1⟩ = none ∧
    abschlussAnAufsicht 2025 ⟨2025, 12, 31⟩ ⟨2027, 1, 1⟩ = some .ja := by decide +kernel

/-! ## § 90: Genehmigung der Landesregierung -/

/-- § 90 Abs 1: Z 1 Grundstücke, Z 2 Darlehen und Haftungen, Z 3 kreditähnliche Verpflichtungen. -/
inductive Art where
  | grundstueck
  | darlehenOderHaftung
  | kreditaehnlich
  deriving DecidableEq, Repr

/-- Eine Maßnahme nach § 90 Abs 1. `vorher` ist die Summe der schon getätigten, nicht befreiten Maßnahmen nach Z 2 und 3 im
Finanzjahr; `befreit` sagt, ob eine Ausnahme greift: die des Abs 1 Z 1 (Baurecht nach dem NÖ Wohnungsförderungsgesetz 2005 samt
damit zusammenhängenden Vorkaufsrechten, Wiederkaufsrechten, Reallasten oder Dienstbarkeiten) oder eine des Abs 4. -/
structure Massnahme where
  art : Art
  wert : Nat
  ertraege : Nat
  vorher : Nat
  befreit : Wertung := .offen

/-- § 90 Abs 2 ohne die Ausnahmen: braucht die Maßnahme nach den Wertgrenzen eine Genehmigung? -/
def nachWertgrenzen (m : Massnahme) : Wertung :=
  match m.art with
  | .grundstueck => if imAnteil m.wert m.ertraege 3 100 then .nein else .ja
  | _ =>
    if !imAnteil m.vorher m.ertraege 10 100 then .ja
    else if !imAnteil m.wert m.ertraege 3 100 then .ja
    else if !imAnteil (m.vorher + m.wert) m.ertraege 10 100 then .offen
    else .nein

/-- § 90 Abs 2 und 4: genehmigungspflichtig sind die Maßnahmen über den Wertgrenzen, die nicht befreit sind. -/
def genehmigungNoetig (m : Massnahme) (stichtag : Datum) : Option Wertung :=
  seit beginn2026 stichtag (Wertung.und (Wertung.nicht m.befreit) (nachWertgrenzen m))

/-- Sind die 10 % schon überschritten, braucht jedes weitere Darlehen, das nicht befreit ist, die Genehmigung. -/
theorem ueber_zehn_immer (m : Massnahme) (s : Datum) (ha : m.art ≠ .grundstueck) (hv : imAnteil m.vorher m.ertraege 10 100 = false)
    (hb : m.befreit = .nein) (hs : Datum.le beginn2026 s = true) : genehmigungNoetig m s = some .ja := by
  have hn : nachWertgrenzen m = .ja := by
    unfold nachWertgrenzen
    cases h : m.art <;> simp_all
  unfold genehmigungNoetig seit
  rw [ite_eq_left hs, hn, hb]
  rfl

/-- Bei befreiten Maßnahmen lautet die Antwort nie „Genehmigung nötig“. -/
theorem befreit_nie (m : Massnahme) (s : Datum) (hb : m.befreit = .ja) : genehmigungNoetig m s ≠ some .ja := by
  unfold genehmigungNoetig seit
  rw [hb]
  split
  · cases nachWertgrenzen m <;> simp [Wertung.und, Wertung.nicht]
  · simp

/-- Beispiel: Erträge 10 Mio. Euro. Ein Darlehen von 300 000 Euro ist frei, ein Cent mehr nicht. -/
example : genehmigungNoetig ⟨.darlehenOderHaftung, 30000000, 1000000000, 0, .nein⟩ ⟨2026, 3, 1⟩ = some .nein ∧
    genehmigungNoetig ⟨.darlehenOderHaftung, 30000001, 1000000000, 0, .nein⟩ ⟨2026, 3, 1⟩ = some .ja ∧
    genehmigungNoetig ⟨.darlehenOderHaftung, 100, 1000000000, 100000001, .nein⟩ ⟨2026, 3, 1⟩ = some .ja ∧
    genehmigungNoetig ⟨.darlehenOderHaftung, 20000000, 1000000000, 90000000, .nein⟩ ⟨2026, 3, 1⟩ = some .offen ∧
    genehmigungNoetig ⟨.grundstueck, 30000000, 1000000000, 999999999, .nein⟩ ⟨2026, 3, 1⟩ = some .nein ∧
    genehmigungNoetig ⟨.kreditaehnlich, 30000001, 1000000000, 0, .offen⟩ ⟨2026, 3, 1⟩ = some .offen ∧
    genehmigungNoetig ⟨.darlehenOderHaftung, 100, 1000000000, 0, .nein⟩ ⟨2026, 1, 26⟩ = none := by decide +kernel

/-! ## § 90 Abs 4 Z 1: Verkauf zum ortsüblichen Preis -/

/-- § 90 Abs 4 Z 1: befreit ist der Verkauf nur, wenn ein Gutachten vor dem Beschluss vorliegt und der Kaufpreis den darin
ausgewiesenen Verkehrswert nicht unterschreitet (OGH 5 Ob 20/20g: eine Schätztoleranz hilft nicht). -/
def verkaufBefreit (gutachtenVorBeschluss : Bool) (kaufpreis verkehrswert : Nat) (stichtag : Datum) : Option Bool :=
  seit beginn2026 stichtag (gutachtenVorBeschluss && decide (verkehrswert ≤ kaufpreis))

/-- Unter dem Gutachtenswert ist der Verkauf nach Z 1 nie befreit. -/
theorem verkauf_unter_wert_nicht_befreit (g : Bool) (p w : Nat) (s : Datum) (h : p < w) : verkaufBefreit g p w s ≠ some true := by
  have hn : decide (w ≤ p) = false := by
    rw [decide_eq_false_iff_not]
    omega
  unfold verkaufBefreit seit
  rw [hn, Bool.and_false]
  split <;> simp

/-- Beispiel: Verkehrswert 100 000 Euro, Kaufpreis 90 000 Euro (innerhalb von ± 15 %) ist nicht befreit. -/
example : verkaufBefreit true 9000000 10000000 ⟨2026, 3, 1⟩ = some false ∧ verkaufBefreit true 10000000 10000000 ⟨2026, 3, 1⟩ = some true ∧
    verkaufBefreit false 10000000 10000000 ⟨2026, 3, 1⟩ = some false ∧ verkaufBefreit true 10000000 10000000 ⟨2026, 1, 26⟩ = none := by
  decide +kernel

/-! ## § 90 Abs 7: Genehmigungsfiktion -/

/-- § 90 Abs 7 Satz 2 bis 4: wie das Parteiengehör gewahrt wurde. Bei angeforderten Unterlagen ist `fristbeginn` das Einlangen
der Stellungnahme der Gemeinde, fehlen darin erforderliche Unterlagen, das Einlangen der Unterlagen; `none` heißt: noch nicht
eingelangt. -/
inductive Gehoer where
  | keines
  | ohneUnterlagen
  | unterlagenAngefordert (fristbeginn : Option Datum)

/-- Beginn und Länge der Entscheidungsfrist in Monaten; `none`: Sie läuft noch nicht. -/
def entscheidungsfrist (einlangen : Datum) : Gehoer → Option (Datum × Nat)
  | .keines => some (einlangen, 3)
  | .ohneUnterlagen => some (einlangen, 6)
  | .unterlagenAngefordert none => none
  | .unterlagenAngefordert (some b) => some (b, 3)

/-- Angaben, die es nicht geben kann: Frage, Entscheidung oder Stellungnahme vor dem Einlangen. -/
def fiktionsangabenUnmoeglich (einlangen tag : Datum) (entschiedenAm : Option Datum) (gehoer : Gehoer) : Bool :=
  Datum.lt tag einlangen || entschiedenAm.any (Datum.lt · einlangen) ||
    match gehoer with
    | .unterlagenAngefordert (some b) => Datum.lt b einlangen
    | _ => false

/-- § 90 Abs 7: Gilt die Genehmigung am Tag `tag` als erteilt, weil die Landesregierung nicht rechtzeitig entschieden hat?
`entschiedenAm`: Tag ihrer Entscheidung, `none`: keine. Eine Entscheidung nach Ende der Frist nimmt die Fiktion nicht weg. `none`:
Stichtag vor dem 27. Jänner 2026 oder unmögliche Angaben. -/
def alsErteilt (einlangen tag : Datum) (entschiedenAm : Option Datum) (gehoer : Gehoer) (stichtag : Datum) : Option Wertung :=
  if fiktionsangabenUnmoeglich einlangen tag entschiedenAm gehoer then none
  else seit beginn2026 stichtag
    (match entscheidungsfrist einlangen gehoer with
     | none => .nein
     | some (b, n) =>
       let abgelaufen := if Datum.lt tag b then .nein else Wertung.nicht (binnenMonaten b tag n)
       match entschiedenAm with
       | none => abgelaufen
       | some d =>
         Wertung.und abgelaufen (Wertung.nicht (if Datum.lt d b then .ja else binnenMonaten b d n)))

/-- Nach einer rechtzeitigen Entscheidung der Landesregierung gibt es keine Fiktion. -/
theorem rechtzeitig_entschieden_keine_fiktion (e t d s : Datum) (h : binnenMonaten e d 3 = .ja) :
    alsErteilt e t (some d) .keines s ≠ some .ja := by
  have hr : (if Datum.lt d e then Wertung.ja else binnenMonaten e d 3) = .ja := by
    split <;> simp [h]
  have key : ∀ x : Wertung, Wertung.und x (Wertung.nicht .ja) = .nein := by
    intro x; cases x <;> rfl
  unfold alsErteilt seit
  split
  · simp
  · split
    · simp only [entscheidungsfrist, hr, key]
      simp
    · simp

/-- Solange die Stellungnahme zu angeforderten Unterlagen fehlt, gibt es keine Fiktion. -/
theorem ohne_stellungnahme_keine_fiktion (e t s : Datum) (d : Option Datum) :
    alsErteilt e t d (.unterlagenAngefordert none) s ≠ some .ja := by
  unfold alsErteilt seit
  split
  · simp
  · split <;> simp [entscheidungsfrist]

/-- Beispiel: Antrag am 1. März 2027, drei Monate bis Dienstag, 1. Juni. Eine Entscheidung an diesem Tag hindert die Fiktion,
eine am Tag danach nicht. -/
example : alsErteilt ⟨2027, 3, 1⟩ ⟨2027, 6, 1⟩ none .keines ⟨2027, 3, 1⟩ = some .nein ∧
    alsErteilt ⟨2027, 3, 1⟩ ⟨2027, 6, 2⟩ none .keines ⟨2027, 3, 1⟩ = some .ja ∧
    alsErteilt ⟨2027, 3, 1⟩ ⟨2027, 6, 2⟩ (some ⟨2027, 6, 1⟩) .keines ⟨2027, 3, 1⟩ = some .nein ∧
    alsErteilt ⟨2027, 3, 1⟩ ⟨2027, 6, 2⟩ (some ⟨2027, 6, 2⟩) .keines ⟨2027, 3, 1⟩ = some .ja ∧
    alsErteilt ⟨2027, 3, 1⟩ ⟨2027, 6, 2⟩ (some ⟨2027, 4, 1⟩) (.unterlagenAngefordert (some ⟨2027, 5, 1⟩)) ⟨2027, 3, 1⟩
      = some .nein ∧
    alsErteilt ⟨2027, 3, 1⟩ ⟨2027, 2, 28⟩ none .keines ⟨2027, 3, 1⟩ = none ∧
    alsErteilt ⟨2027, 3, 1⟩ ⟨2027, 6, 2⟩ (some ⟨2027, 2, 28⟩) .keines ⟨2027, 3, 1⟩ = none ∧
    alsErteilt ⟨2027, 3, 1⟩ ⟨2027, 6, 2⟩ none (.unterlagenAngefordert (some ⟨2027, 2, 28⟩)) ⟨2027, 3, 1⟩ = none ∧
    alsErteilt ⟨2027, 3, 1⟩ ⟨2027, 9, 2⟩ none .ohneUnterlagen ⟨2027, 3, 1⟩ = some .ja ∧
    alsErteilt ⟨2027, 3, 1⟩ ⟨2027, 9, 1⟩ none .ohneUnterlagen ⟨2027, 3, 1⟩ = some .nein ∧
    alsErteilt ⟨2027, 3, 1⟩ ⟨2027, 6, 2⟩ none (.unterlagenAngefordert none) ⟨2027, 3, 1⟩ = some .nein ∧
    alsErteilt ⟨2027, 3, 1⟩ ⟨2027, 9, 2⟩ none (.unterlagenAngefordert (some ⟨2027, 6, 1⟩)) ⟨2027, 3, 1⟩ = some .ja ∧
    alsErteilt ⟨2027, 3, 1⟩ ⟨2027, 6, 2⟩ none .keines ⟨2026, 1, 26⟩ = none := by
  decide +kernel

/-- Vor dem Einlangen der Stellungnahme gibt es keine Fiktion, auch nicht offen. -/
example : alsErteilt ⟨2027, 3, 1⟩ ⟨2027, 4, 30⟩ none (.unterlagenAngefordert (some ⟨2027, 5, 1⟩)) ⟨2027, 3, 1⟩ = some .nein := by
  decide +kernel

/-! ## §§ 73 Abs 1 und 2 an einem Jahr -/

/-- Beispiel: für 2027 ist der Entwurf bis 20. November 2026 zu erstellen und bis 18. Dezember 2026 vorzulegen. -/
example : entwurfRechtzeitig 2027 ⟨2026, 11, 20⟩ ⟨2026, 11, 1⟩ = some .ja ∧
    entwurfRechtzeitig 2027 ⟨2026, 11, 21⟩ ⟨2026, 11, 1⟩ = some .nein ∧
    entwurfRechtzeitig 2026 ⟨2025, 11, 19⟩ ⟨2026, 3, 1⟩ = none ∧
    vorlageRechtzeitig 2027 ⟨2026, 12, 18⟩ .nein ⟨2026, 11, 1⟩ = some .ja ∧
    vorlageRechtzeitig 2027 ⟨2026, 12, 19⟩ .nein ⟨2026, 11, 1⟩ = some .nein ∧
    vorlageRechtzeitig 2027 ⟨2026, 12, 19⟩ .ja ⟨2026, 11, 1⟩ = some .offen ∧
    vorlageRechtzeitig 2027 ⟨2026, 12, 19⟩ .offen ⟨2026, 11, 1⟩ = some .offen ∧
    vorlageRechtzeitig 2026 ⟨2025, 12, 1⟩ .nein ⟨2026, 3, 1⟩ = none ∧
    auflageReicht 14 = true ∧ auflageReicht 13 = false := by decide +kernel

end AustrianLawLean.NOeGO.Haushalt
