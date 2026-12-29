import AustrianLawLean.Grundlagen.FristendeWerktag
import AustrianLawLean.AHG.Haftung

/-!
# Antragsfristen im Grundverkehr: Verschiebung, freier 24. Dezember und Verlängerung im Frühjahr 2020

Gemeinsamer Baustein der Module `Verfahren` zu den Grundverkehrsgesetzen. Eine Frist, in der bei der Behörde ein Antrag
oder eine Erklärung einzubringen ist, rechnet das Modell mit beiden Regeln für ein Ende am freien Tag (§ 33 Abs 2 AVG,
Art 5 EuFrÜb), weil die Landesgesetze dazu schweigen (**Lesart**). Nach dem AVG ist der 24. Dezember erst seit dem
1. März 2013 frei (`Grundlagen.Fristende.werktagAvg`).

**Frühjahr 2020** (COVID-19-Verwaltungsrechtliches Begleitgesetz, `NOR40222502`, `NOR40222503`, `NOR40221452`): § 2 Abs 1
rechnet die Zeit vom 22. März bis 30. April 2020 nicht in die Zeit für verfahrenseinleitende Anträge (Z 1) und in
Entscheidungsfristen (Z 2) ein; Entscheidungsfristen verlängert der Schlusssatz außerdem um sechs Wochen, kürzere um ihre
eigene Dauer. Das Modell zählt bei ihnen beides zusammen (**Lesart**). § 1 Abs 1 unterbricht in
anhängigen Verfahren laufende Fristen bis zum 30. April 2020; sie beginnen am 1. Mai 2020 neu. Nach § 6 gilt das
sinngemäß für Verwaltungsgerichte. Die Nichteinrechnung zählt `AHG.Haftung.covidTage`.

Ob eine Frist des Grundverkehrs ein verfahrenseinleitender Antrag, eine Entscheidungsfrist oder eine Frist in einem
anhängigen Verfahren ist, entscheidet das Modell nicht: Berührt die Frist den Zeitraum und wäre die Handlung sonst
verspätet oder zweifelhaft, sagt es bis zum spätesten so verlängerten Ende `offen`, danach wie ohne das Gesetz. Eine
behördliche Verkürzung oder Festsetzung nach § 1 Abs 2 ist nicht gerechnet.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Grundlagen.GrundverkehrFrist

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (Ende Regel argKalender werktagAvg)

/-- Erster Tag des im Frühjahr 2020 ausgenommenen Zeitraums. -/
def covidBeginn : Datum := ⟨2020, 3, 22⟩

/-- Letzter Tag des im Frühjahr 2020 ausgenommenen Zeitraums. -/
def covidEnde : Datum := ⟨2020, 4, 30⟩

/-- Tag, an dem nach § 1 Abs 1 COVID-19-VwBG unterbrochene Fristen neu beginnen. -/
def covidNeubeginn : Datum := ⟨2020, 5, 1⟩

/-- Berührt die Frist vom Ereignistag bis zum rechnerischen Ende den Zeitraum vom 22. März bis 30. April 2020? -/
def beruehrt2020 (ereignis ende : Datum) : Bool :=
  Datum.le ereignis covidEnde && Datum.le covidBeginn ende

/-- Ende bei offener Regel für den freien Tag (§ 33 Abs 2 AVG oder Art 5 EuFrÜb); der 24. Dezember erst seit 1. März 2013. -/
def endeAvgOderArt5 (rechnerisch : Datum) : Ende :=
  let a := werktagAvg rechnerisch.toTag
  let b := Regel.art5.ende (argKalender .offen) rechnerisch.toTag
  Ende.aus (min a b.frueh) (max a b.spaet)

/-- Ende, wenn offen ist, ob ein Fristende an einem freien Tag überhaupt rückt (Frist der Behörde). -/
def endeMitOderOhne (rechnerisch : Datum) : Ende :=
  Ende.aus rechnerisch.toTag (werktagAvg rechnerisch.toTag)

/-- Der späteste Tag, auf den ein Ende an einem freien Tag rücken kann (§ 33 Abs 2 AVG). -/
def spaetestesEnde (rechnerisch : Datum) : Datum := Datum.ofTag (werktagAvg rechnerisch.toTag)

/-- § 2 Abs 1 Z 1 COVID-19-VwBG: das rechnerische Ende, verlängert um die nicht eingerechneten Tage. -/
def verlaengertAntrag (ereignis ende : Datum) : Datum :=
  Datum.plusTage ende
    (AHG.Haftung.covidTage .zivilrecht (argKalender .offen) true true ereignis.toTag ende.toTag)

/-- § 2 Abs 1 Z 2 und Schlusssatz COVID-19-VwBG: das spätest mögliche Ende. Die Zeit vom 22. März bis 30. April 2020 zählt
    nicht, dazu kommen sechs Wochen (42 Tage), bei einer kürzeren Frist ihre eigene Dauer. -/
def verlaengertEntscheidung (ereignis ende : Datum) : Datum :=
  Datum.plusTage (verlaengertAntrag ereignis ende) (min 42 (ende.toTag - ereignis.toTag))

/-- Die spätere zweier Daten. -/
def spaeter (a b : Datum) : Datum := if Datum.le a b then b else a

/-- Ergänzt `x` um die Unsicherheit aus dem Frühjahr 2020: Wäre die Handlung sonst nicht rechtzeitig und liegt sie noch bis
    zum verlängerten Ende `spaet`, ist sie `offen`. -/
def offenBis (x : Wertung) (beruehrt : Bool) (spaet : Ende) (tag : Datum) : Wertung :=
  match x with
  | .ja => .ja
  | x => if beruehrt && spaet.rechtzeitig tag.toTag != .nein then .offen else x

/-- Verfahrenseinleitender Antrag: Ist die Handlung am Tag `tag` in der Frist, die am `ereignis` beginnt und rechnerisch am
    `ende` abläuft, rechtzeitig? -/
def antragsfrist (ereignis ende tag : Datum) : Wertung :=
  offenBis ((endeAvgOderArt5 ende).rechtzeitig tag.toTag) (beruehrt2020 ereignis ende)
    (endeAvgOderArt5 (verlaengertAntrag ereignis ende)) tag

/-- Frist in einem anhängigen Verfahren (etwa nach einer Aufforderung): wie `antragsfrist`, aber das späteste verlängerte
    Ende ist auch der Neubeginn nach § 1 Abs 1 COVID-19-VwBG; `neuesEnde` ist das ab dem 1. Mai 2020 neu gerechnete Ende. -/
def antragsfristAnhaengig (ereignis ende neuesEnde tag : Datum) : Wertung :=
  offenBis ((endeAvgOderArt5 ende).rechtzeitig tag.toTag) (beruehrt2020 ereignis ende)
    (endeAvgOderArt5 (spaeter (verlaengertAntrag ereignis ende) neuesEnde)) tag

/-- Frist, die der Behörde, dem Gericht oder einer Kammer läuft: Ist die Frist am Tag `tag` noch offen (`ja`)? Verschiebung am
    freien Tag offen; Frühjahr 2020 nach § 2 Abs 1 Z 2. -/
def behoerdenfrist (ereignis ende tag : Datum) : Wertung :=
  offenBis ((endeMitOderOhne ende).rechtzeitig tag.toTag) (beruehrt2020 ereignis ende)
    (endeMitOderOhne (verlaengertEntscheidung ereignis ende)) tag

/-- Frist einer Partei oder Kammer in einem anhängigen Verfahren ohne Antrag (Verschiebung offen): wie `behoerdenfrist`,
    dazu der Neubeginn nach § 1 Abs 1. -/
def leistungsfristAnhaengig (ereignis ende neuesEnde tag : Datum) : Wertung :=
  offenBis ((endeMitOderOhne ende).rechtzeitig tag.toTag) (beruehrt2020 ereignis ende)
    (endeMitOderOhne (spaeter (verlaengertEntscheidung ereignis ende) neuesEnde)) tag

/-- Außerhalb des Frühjahrs 2020 ist `antragsfrist` die Rechnung mit den beiden Verschiebungsregeln. -/
theorem antragsfrist_ohne_2020 (ereignis ende tag : Datum) (h : beruehrt2020 ereignis ende = false) :
    antragsfrist ereignis ende tag = (endeAvgOderArt5 ende).rechtzeitig tag.toTag := by
  unfold antragsfrist offenBis
  cases (endeAvgOderArt5 ende).rechtzeitig tag.toTag <;> simp [h]

/-- Bis zum verlängerten Ende ist das Ergebnis im Frühjahr 2020 nie `nein`. -/
theorem antragsfrist_2020_nicht_nein_bis (ereignis ende tag : Datum) (h : beruehrt2020 ereignis ende = true)
    (hb : (endeAvgOderArt5 (verlaengertAntrag ereignis ende)).rechtzeitig tag.toTag ≠ .nein) :
    antragsfrist ereignis ende tag ≠ .nein := by
  unfold antragsfrist offenBis
  cases hw : (endeAvgOderArt5 ende).rechtzeitig tag.toTag <;> simp [h, hb]

/-- Dasselbe für die Frist der Behörde. -/
theorem behoerdenfrist_2020_nicht_nein_bis (ereignis ende tag : Datum) (h : beruehrt2020 ereignis ende = true)
    (hb : (endeMitOderOhne (verlaengertEntscheidung ereignis ende)).rechtzeitig tag.toTag ≠ .nein) :
    behoerdenfrist ereignis ende tag ≠ .nein := by
  unfold behoerdenfrist offenBis
  cases hw : (endeMitOderOhne ende).rechtzeitig tag.toTag <;> simp [h, hb]

/-- Frist vom 10. März bis 10. April 2020: am 15. April `offen`, am 21. Mai `nein` (das späteste verlängerte Ende ist der
    20. Mai), auch 2021; dieselbe Lage 2026 ist am 15. April verspätet. -/
example : antragsfrist ⟨2020, 3, 10⟩ ⟨2020, 4, 10⟩ ⟨2020, 4, 15⟩ = .offen
    ∧ antragsfrist ⟨2020, 3, 10⟩ ⟨2020, 4, 10⟩ ⟨2020, 5, 20⟩ = .offen
    ∧ antragsfrist ⟨2020, 3, 10⟩ ⟨2020, 4, 10⟩ ⟨2020, 5, 21⟩ = .nein
    ∧ antragsfrist ⟨2020, 3, 10⟩ ⟨2020, 4, 10⟩ ⟨2021, 1, 4⟩ = .nein
    ∧ antragsfrist ⟨2026, 3, 10⟩ ⟨2026, 4, 10⟩ ⟨2026, 4, 15⟩ = .nein := by
  decide +kernel

/-- Behördenfrist vom 2. Dezember 2019 bis 2. Juni 2020: bis zum 24. August 2020 (Montag; 40 Tage und sechs Wochen
    enden am Sonntag davor) `offen`, am 25. August abgelaufen. -/
example : behoerdenfrist ⟨2019, 12, 2⟩ ⟨2020, 6, 2⟩ ⟨2020, 6, 3⟩ = .offen
    ∧ behoerdenfrist ⟨2019, 12, 2⟩ ⟨2020, 6, 2⟩ ⟨2020, 8, 24⟩ = .offen
    ∧ behoerdenfrist ⟨2019, 12, 2⟩ ⟨2020, 6, 2⟩ ⟨2020, 8, 25⟩ = .nein
    ∧ behoerdenfrist ⟨2026, 2, 2⟩ ⟨2026, 6, 2⟩ ⟨2026, 6, 3⟩ = .nein
    ∧ spaetestesEnde ⟨2026, 6, 29⟩ = ⟨2026, 6, 29⟩ ∧ spaetestesEnde ⟨2024, 6, 29⟩ = ⟨2024, 7, 1⟩ := by
  decide +kernel

/-- Der 24. Dezember 2012 (ein Montag) ist noch kein freier Tag, der 24. Dezember 2013 schon. -/
example : antragsfrist ⟨2012, 11, 26⟩ ⟨2012, 12, 24⟩ ⟨2012, 12, 27⟩ = .nein
    ∧ antragsfrist ⟨2013, 11, 26⟩ ⟨2013, 12, 24⟩ ⟨2013, 12, 27⟩ = .offen := by
  decide +kernel

/-- Neubeginn nach § 1 Abs 1, wenn er später ist als das nach § 2 verlängerte Ende: bis zu ihm `offen`, danach `nein`. -/
example : antragsfristAnhaengig ⟨2020, 3, 10⟩ ⟨2020, 3, 31⟩ ⟨2020, 5, 22⟩ ⟨2020, 5, 22⟩ = .offen
    ∧ antragsfristAnhaengig ⟨2020, 3, 10⟩ ⟨2020, 3, 31⟩ ⟨2020, 5, 22⟩ ⟨2020, 5, 25⟩ = .nein
    ∧ leistungsfristAnhaengig ⟨2020, 3, 10⟩ ⟨2020, 4, 14⟩ ⟨2020, 7, 10⟩ ⟨2020, 7, 10⟩ = .offen
    ∧ leistungsfristAnhaengig ⟨2020, 3, 10⟩ ⟨2020, 4, 14⟩ ⟨2020, 7, 10⟩ ⟨2020, 7, 13⟩ = .nein := by
  decide +kernel

/-- Liegt der Neubeginn früher, zählt das nach § 2 verlängerte Ende; eine Entscheidungsfrist von 14 Tagen wird neben
    den 40 nicht eingerechneten Tagen nur um 14 Tage verlängert (bis 27. Mai 2020). -/
example : antragsfristAnhaengig ⟨2020, 3, 10⟩ ⟨2020, 4, 10⟩ ⟨2020, 5, 1⟩ ⟨2020, 5, 20⟩ = .offen
    ∧ leistungsfristAnhaengig ⟨2020, 3, 10⟩ ⟨2020, 4, 14⟩ ⟨2020, 5, 1⟩ ⟨2020, 6, 29⟩ = .offen
    ∧ leistungsfristAnhaengig ⟨2020, 3, 10⟩ ⟨2020, 4, 14⟩ ⟨2020, 5, 1⟩ ⟨2020, 6, 30⟩ = .nein
    ∧ behoerdenfrist ⟨2020, 3, 20⟩ ⟨2020, 4, 3⟩ ⟨2020, 5, 27⟩ = .offen
    ∧ behoerdenfrist ⟨2020, 3, 20⟩ ⟨2020, 4, 3⟩ ⟨2020, 5, 28⟩ = .nein := by
  decide +kernel

/-- Ränder des Zeitraums: eine Frist, die am 30. April 2020 beginnt oder am 22. März 2020 rechnerisch endet, ist berührt. -/
example : beruehrt2020 ⟨2020, 4, 30⟩ ⟨2020, 5, 28⟩ = true ∧ beruehrt2020 ⟨2020, 5, 1⟩ ⟨2020, 5, 29⟩ = false
    ∧ beruehrt2020 ⟨2020, 2, 22⟩ ⟨2020, 3, 22⟩ = true ∧ beruehrt2020 ⟨2020, 2, 21⟩ ⟨2020, 3, 21⟩ = false := by
  decide +kernel

/-- Ende an einem Samstag (27. Juni 2026): beim Antrag ist der Montag rechtzeitig, bei der Leistungsfrist offen. -/
example : antragsfristAnhaengig ⟨2026, 6, 1⟩ ⟨2026, 6, 27⟩ ⟨2020, 5, 29⟩ ⟨2026, 6, 29⟩ = .ja
    ∧ leistungsfristAnhaengig ⟨2026, 6, 1⟩ ⟨2026, 6, 27⟩ ⟨2020, 5, 29⟩ ⟨2026, 6, 29⟩ = .offen := by
  decide +kernel

end AustrianLawLean.Grundlagen.GrundverkehrFrist
