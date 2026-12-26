import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Fristende

/-!
# Oö. Krankenanstaltengesetz 1997: Arzneimittel, Deckung des Betriebsabgangs, Fortbetrieb (§§ 41a, 42, 75 bis 77, 89 Oö. KAG 1997)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, geltende Fassung am 26. Dezember 2026 (Gesetzesnummer 10000568): § 41a (`LOO40025679`, seit 1. Jänner 2024),
§ 42 (`LOO40025680`, seit 1. Jänner 2024), § 75 (`LOO40017087`, seit 30. Dezember 2015), § 76 (`LOO40017088`, seit 30. Dezember 2015),
§ 77 (`LOO40017089`, seit 30. Dezember 2015), § 88 (`LOO40020833`, seit 24. Dezember 2019), § 89 (`LOO40012380`, seit 1. Juli 2012). Quelle: Rechtsinformationssystem des Bundes (RIS),
CC BY 4.0.

* **§ 41a Abs 9 Satz 1 bis 3:** „Die Arzneimittelkommission ist beschlussfähig, wenn die oder der Vorsitzende oder ein für diese Person
  bestelltes Ersatzmitglied und zwei weitere Mitglieder oder deren Ersatzmitglieder anwesend sind. Die Arzneimittelkommission fasst ihre
  Beschlüsse mit Stimmenmehrheit, bei Stimmengleichheit entscheidet die Stimme der oder des Vorsitzenden. Eine Stimmenthaltung ist
  unzulässig.“
* **§ 41a Abs 11:** „Die Geschäftsordnung ist innerhalb von drei Monaten ab Einlangen der Anzeige zu untersagen, wenn sie den Aufgaben und
  Zielsetzungen der Arzneimittelkommission nicht entspricht; andernfalls gilt die Geschäftsordnung als genehmigt.“
* **§ 42 Abs 2:** Der Arzneimittelvorrat ist vom Amtsarzt „mindestens einmal in zwei Jahren zu überprüfen“.
* **§ 42 Abs 5 Satz 1:** Der Konsiliarapotheker hat den Vorrat „mindestens einmal vierteljährlich zu überprüfen“.
* **§ 75 Abs 1:** „Das Land deckt den Betriebsabgang der Fondskrankenanstalten nach Maßgabe der Bestimmungen dieses Landesgesetzes in einem
  Ausmaß, das 85% der Gesamtsumme der Betriebsabgänge aller Fondskrankenanstalten entspricht (Landesbeitrag).“
* **§ 75 Abs 5 bis 7:** „Es werden zunächst für jede Krankenanstalt als Vorzugsanteil 63% ihres Betriebsabganges gedeckt“; der Rest des
  Landesbeitrages wird nach Jahrespflegetagen verteilt (Belagsanteil), jedoch „nur in einem Ausmaß auszuschütten, daß für keine
  Krankenanstalt ein größerer Beitrag geleistet wird, als 96% des Betriebsabganges entspricht (Höchstdeckung)“; was dadurch nicht verbraucht
  ist, wird „nach dem Verhältnis der Jahrespflegetage auf jene Krankenanstalten aufzuteilen, die die Höchstdeckung (Abs. 6) nicht erreicht
  haben“ und so fortgesetzt, „bis alle Mittel aufgebraucht sind“.
* **§ 76 Abs 1 Satz 1 und 3:** Die Gemeinden leisten Krankenanstaltenbeiträge „in einer Höhe, die in der Summe 40 % der Gesamtsumme der
  Betriebsabgänge gemäß § 75 Abs. 3 und 10 entspricht“; „Der Krankenanstaltenbeitrag ist in vier gleichen Teilbeträgen jeweils am
  1. Februar, 1. Mai, 1. August und 1. November jedes Jahres fällig.“
* **§ 76 Abs 2:** Gemeindenanteil nach Finanzkraft (Z 1) und Volkszahl (Z 2); Z 3: „Das Mittel aus den beiden gemäß Z 1 und 2 für die
  einzelnen Gemeinden errechneten Beträge ergibt den von den einzelnen Gemeinden zu leistenden Krankenanstaltenbeitrag.“
* **§ 77 Abs 1 Satz 2:** „Von diesem Betrag ist jeweils zum 1. März, 1. Juni, 1. September und 1. Dezember als Abschlag ein Viertel dem
  Rechtsträger der Fondskrankenanstalt anzuweisen.“
* **§ 89 Abs 1 Satz 3:** „Der Fortbetrieb ist der Landesregierung binnen einen Monat nach der Einantwortung des Nachlasses anzuzeigen.“
* **§ 89 Abs 2:** „Die Landesregierung hat innerhalb von acht Wochen nach Einbringung der Anzeige den Fortbetrieb der Krankenanstalt zu
  untersagen, wenn die Witwe bzw. der Witwer oder die überlebende eingetragene Partnerin bzw. der überlebende eingetragene Partner oder der
  Vertreter die für die Errichtung einer Krankenanstalt erforderliche persönliche Eignung nicht besitzt.“
* **§ 89 Abs 3:** „Steht einer der Nachkommen in Berufsausbildung, ist das Fortbetriebsrecht zur Vollendung der Ausbildung, längstens aber
  bis zum vollendeten 32. Lebensjahr, über Antrag von der Landesregierung zu verlängern.“
* **§ 89 Abs 4 Satz 2:** „Der Fortbetrieb ist der Landesregierung binnen einem Monat nach dem Tod des Rechtsträgers anzuzeigen.“

## Stichtage

Die Termine und Anteile in §§ 76 und 77 ohne Datum im Namen rechnen die geltende Fassung. § 41a und § 42 ab 1. Jänner 2024; §§ 75 bis 77 ab 30. Dezember 2015 (die Vorfassung des § 75, `LOO40007350`, hatte die Abs 9 und 10 nicht;
die des § 76, `LOO40009828`, bezog die 40 % nur auf die Betriebsabgänge nach § 75 Abs 3, ohne den Deckungsbeitrag nach Abs 9); § 89 ab
1. Juli 2012 (die Vorfassung `LOO12008394` regelte Fortbetrieb im Erbweg anders). Davor `offen` oder `none`.

## Rechtsprechung

* Abfrage nach ‚Oö. KAG 1997 § 75‘: VwGH 17. 9. 2014, 2013/04/0144 betrifft das Vergaberecht und nennt § 75 nur am Rand; keine
  Entscheidung zur Rechnung der Abgangsdeckung gefunden (Stand 26. Dezember 2026, nur Rechtssätze).

* VwGH 21. 11. 2006, 2005/11/0175 (ECLI:AT:VWGH:2006:2005110175.X02), zu § 76 Abs 2 Z 1: »von der Summe der Finanzkraft einer Gemeinde, die
  sich aus den oben angeführten Steuern und Ertragsanteilen zusammensetzt, ist der nicht gedeckte Betriebsabgang abzuziehen.« Ergangen zu
  einer früheren Fassung; der Satz über den Abzug steht unverändert im geltenden Text (`beitrag`).

## Befunde

* **Die Höchstdeckung verschiebt Geld (`restverteilung_beispiel`):** Wird ein Haus auf 96 % gekappt, geht der Überschuss an die anderen; im
  Beispiel zweier Häuser mit gleichem Abgang und 10 bzw. 90 Pflegetagen erhält das kleine 7 400 statt 6 740 Euro.
* **Mindestens 63 %, höchstens 96 % (`mindestens_vorzugsanteil`, `hoechstdeckung`):** Jede Anstalt erhält wenigstens ihren
  Vorzugsanteil und keine mehr als 96 % ihres Betriebsabgangs.
* **Offen nach Ablauf der acht Wochen (`ooekag_untersagung_grenze`):** Der Text ordnet die Untersagung innerhalb von acht Wochen an und sagt
  nicht, was nach deren Ablauf gilt.

**Annahmen (Lesarten):** (1) Die Restverteilung wird höchstens so oft fortgesetzt, wie es Anstalten gibt; das genügt, weil jede Runde
mindestens eine weitere Anstalt kappt oder den Rest ganz verteilt. (2) Fristen, an denen eine Handlung hängt (Anzeigen, Untersagung), enden
am Wochenende oder Feiertag zwischen dem rechnerischen und dem verschobenen Tag `offen`. (3) Die zwei Jahre nach § 42 Abs 2 zählen von der
letzten Überprüfung. Fristunterbrechungen des Jahres 2020 (COVID-19) sind nicht berücksichtigt.

## Geltungsbeginn

Siehe ‚Stichtage‘.

## Nicht modelliert

Ermittlung des Betriebsabgangs und Voranschlagsabweichungen (§ 75 Abs 2, 3, 8 bis 10, § 77 Abs 2 bis 4), Sprengelregel (§ 75 Abs 4), die
Finanzkraft selbst (§ 76 Abs 2 Z 1 mit Bezirksumlagegesetz), die Verordnungsermächtigungen, die Arzneimittelkommission im Übrigen (§ 41a)
und § 89 Abs 1 Satz 4 (Verzicht).

@nicht-modelliert 10000568/p41a/abs1: Pflicht zur Einrichtung der Kommission.
@nicht-modelliert 10000568/p41a/abs2: Aufgabenkatalog.
@nicht-modelliert 10000568/p41a/abs3: Grundsätze der Arzneimittelauswahl.
@nicht-modelliert 10000568/p41a/abs4: Grundsätze zur Wirtschaftlichkeit.
@nicht-modelliert 10000568/p41a/abs5: Beschränkung auf die Arzneimittelliste, nachträgliche Begründung.
@nicht-modelliert 10000568/p41a/abs6: Zusammensetzung der Kommission.
@nicht-modelliert 10000568/p41a/abs7: Bestellung der Mitglieder.
@nicht-modelliert 10000568/p41a/abs8: Weisungsfreiheit.
@nicht-modelliert 10000568/p41a/abs10: Geschäftsordnung, Inhalt.
@nicht-modelliert 10000568/p41a/abs12: Protokoll.
@nicht-modelliert 10000568/p42/abs1: Arzneimittelvorrat, Verabreichung.
@nicht-modelliert 10000568/p42/abs3: Bezug aus einer Apotheke im EWR.
@nicht-modelliert 10000568/p42/abs4: Bestellung des Konsiliarapothekers.
@nicht-modelliert 10000568/p75/abs2: Abzug nicht genehmigter Ausgaben.
@nicht-modelliert 10000568/p75/abs3: Ermittlung des Betriebsabgangs.
@nicht-modelliert 10000568/p75/abs4: Beitragsbezirk und Sprengel.
@nicht-modelliert 10000568/p75/abs8: Vorgaben durch die Landesregierung.
@nicht-modelliert 10000568/p75/abs9: Deckungsbeitrag bei Übertragung oder Auflassung.
@nicht-modelliert 10000568/p75/abs10: Höhe des Deckungsbeitrags.
@nicht-modelliert 10000568/p77/abs2: Endabrechnung.
@nicht-modelliert 10000568/p77/abs3: Verordnungsermächtigung.
@nicht-modelliert 10000568/p77/abs4: sinngemäße Geltung für den Deckungsbeitrag.
-/

-- Modultabelle: §§ 41a, 42, 75 bis 77, 89 Oö. KAG (Arzneimittelkommission, Abgangsdeckung, Gemeindebeiträge, Fortbetrieb) | `hoechstdeckung`

namespace AustrianLawLean.OoeKAG.Betrieb

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Fristende

/-! ## Arzneimittelkommission und Vorrat (§§ 41a, 42) -/

/-- § 41a Abs 9 Satz 1: beschlussfähig. `weitere` zählt die anwesenden weiteren Mitglieder oder Ersatzmitglieder. `none` vor dem
1. Jänner 2024. @key 10000568/p41a/abs9 -/
def beschlussfaehig (stichtag : Datum) (vorsitzOderErsatz : Bool) (weitere : Nat) : Option Bool :=
  if Datum.lt stichtag ⟨2024, 1, 1⟩ then none else some (vorsitzOderErsatz && decide (2 ≤ weitere))

/-- § 41a Abs 9 Satz 2: Stimmenmehrheit, bei Gleichheit entscheidet der Vorsitz. Stimmenthaltungen gibt es nicht (Satz 3).
Setzt die Beschlussfähigkeit voraus (`beschlussfaehig`). `none` bei der unmöglichen Angabe, der Vorsitz habe für eine Seite gestimmt,
die keine Stimme hat. @key 10000568/p41a/abs9 -/
def angenommen (ja nein : Nat) (vorsitzJa : Bool) : Option Bool :=
  if (vorsitzJa && ja = 0) || (!vorsitzJa && nein = 0) then none
  else some (decide (nein < ja) || (decide (ja = nein) && vorsitzJa))

theorem ooekag_kommission_faelle :
    beschlussfaehig ⟨2026, 1, 7⟩ true 2 = some true ∧ beschlussfaehig ⟨2026, 1, 7⟩ true 1 = some false ∧
      beschlussfaehig ⟨2026, 1, 7⟩ false 5 = some false ∧ beschlussfaehig ⟨2023, 12, 31⟩ true 2 = none ∧
      angenommen 3 2 false = some true ∧ angenommen 2 2 true = some true ∧ angenommen 2 2 false = some false ∧
      angenommen 2 3 true = some false ∧ angenommen 0 0 true = none := by
  decide +kernel

/-- § 41a Abs 11: Gilt die Geschäftsordnung als genehmigt? Erst wenn drei Monate seit dem Einlangen der Anzeige ohne Untersagung
abgelaufen sind; endet die Frist am Wochenende oder Feiertag, bis zum verschobenen Tag `offen`. `untersagtAm` ist der Tag der
Untersagung (`none`: keine): Eine Untersagung nach Fristablauf ändert die Fiktion nicht; eine künftige (nach `heute`) zählt noch nicht.
Liegt `heute` oder die Untersagung vor dem Einlangen, ist die Angabe unmöglich (`offen`).
@key 10000568/p41a/abs11 -/
def geschaeftsordnungGenehmigt (einlangen heute : Datum) (untersagtAm : Option Datum) : Wertung :=
  if Datum.lt einlangen ⟨2024, 1, 1⟩ || Datum.lt heute einlangen || untersagtAm.any (Datum.lt · einlangen) then .offen
  else
    let abgelaufen := (rechtzeitigMitOderOhneVerschiebung (Datum.plusMonate einlangen 3) heute).nicht
    match untersagtAm with
    | none => abgelaufen
    | some u =>
      if Datum.lt heute u then abgelaufen
      else match rechtzeitigMitOderOhneVerschiebung (Datum.plusMonate einlangen 3) u with
        | .ja => .nein
        | .nein => abgelaufen
        | .offen => .offen

theorem genehmigung_faelle :
    geschaeftsordnungGenehmigt ⟨2026, 1, 15⟩ ⟨2026, 4, 15⟩ none = .nein ∧
      geschaeftsordnungGenehmigt ⟨2026, 1, 15⟩ ⟨2026, 4, 16⟩ none = .ja ∧
      geschaeftsordnungGenehmigt ⟨2026, 1, 15⟩ ⟨2026, 5, 4⟩ (some ⟨2026, 4, 15⟩) = .nein ∧
      geschaeftsordnungGenehmigt ⟨2026, 1, 15⟩ ⟨2026, 5, 4⟩ (some ⟨2026, 4, 16⟩) = .ja ∧
      geschaeftsordnungGenehmigt ⟨2026, 1, 18⟩ ⟨2026, 4, 19⟩ none = .offen ∧
      geschaeftsordnungGenehmigt ⟨2023, 12, 1⟩ ⟨2026, 5, 4⟩ none = .offen ∧
      geschaeftsordnungGenehmigt ⟨2026, 1, 15⟩ ⟨2026, 1, 14⟩ none = .offen ∧
      geschaeftsordnungGenehmigt ⟨2026, 1, 15⟩ ⟨2026, 5, 4⟩ (some ⟨2026, 1, 14⟩) = .offen ∧
      geschaeftsordnungGenehmigt ⟨2026, 1, 18⟩ ⟨2026, 5, 4⟩ (some ⟨2026, 4, 19⟩) = .offen := by decide +kernel

/-- § 42 Abs 2: ‚mindestens einmal in zwei Jahren‘. Bis zwei Jahre nach der letzten Überprüfung erfüllt, nach mehr als vier Jahren
verletzt, dazwischen `offen` (Zweijahreszeitraum oder Abstand). `offen` auch, wenn `heute` vor der letzten Überprüfung liegt.
@key 10000568/p42/abs2 -/
def amtsarztNochRechtzeitig (letzte heute : Datum) : Wertung :=
  if Datum.lt letzte ⟨2024, 1, 1⟩ || Datum.lt heute letzte then .offen
  else if Datum.le heute (Datum.plusJahre letzte 2) then .ja
  else if Datum.lt (Datum.plusJahre letzte 4) heute then .nein else .offen

/-- § 42 Abs 5: Konsiliarapotheker (außer in privaten selbständigen Ambulatorien), ‚mindestens einmal vierteljährlich‘. Bis drei Monate nach der letzten Überprüfung erfüllt, nach mehr
als sechs Monaten verletzt, dazwischen `offen` (Kalendervierteljahr oder Abstand von drei Monaten).
@key 10000568/p42/abs5 -/
def apothekerUeberpruefung (letzte heute : Datum) : Wertung :=
  if Datum.lt letzte ⟨2024, 1, 1⟩ || Datum.lt heute letzte then .offen
  else if Datum.le heute (Datum.plusMonate letzte 3) then .ja
  else if Datum.lt (Datum.plusMonate letzte 6) heute then .nein else .offen

theorem ueberpruefung_faelle :
    amtsarztNochRechtzeitig ⟨2024, 3, 1⟩ ⟨2026, 3, 1⟩ = .ja ∧ amtsarztNochRechtzeitig ⟨2024, 3, 1⟩ ⟨2026, 3, 2⟩ = .offen ∧
      amtsarztNochRechtzeitig ⟨2024, 3, 1⟩ ⟨2028, 3, 2⟩ = .nein ∧ amtsarztNochRechtzeitig ⟨2026, 3, 1⟩ ⟨2025, 3, 1⟩ = .offen ∧
      apothekerUeberpruefung ⟨2026, 1, 12⟩ ⟨2026, 4, 12⟩ = .ja ∧ apothekerUeberpruefung ⟨2026, 1, 12⟩ ⟨2026, 4, 13⟩ = .offen ∧
      apothekerUeberpruefung ⟨2026, 1, 12⟩ ⟨2026, 7, 13⟩ = .nein ∧ apothekerUeberpruefung ⟨2023, 1, 12⟩ ⟨2026, 1, 1⟩ = .offen := by
  decide +kernel

/-- § 42 Abs 5 mit § 88 Abs 1 Z 3: In privaten selbständigen Ambulatorien ist der Vorrat „entsprechend deren Anstaltszweck
regelmäßig, mindestens aber einmal jährlich“ zu kontrollieren. Nur die Jahresgrenze wird geprüft: `ja` heißt nur, dass sie nicht
überschritten ist, nicht, dass der Anstaltszweck keine kürzeren Abstände verlangt. Nach mehr als 24 Monaten `nein`, dazwischen
`offen` (Kalenderjahr oder Abstand). @key 10000568/p88/abs1 -/
def ambulatoriumJahresgrenzeEingehalten (letzte heute : Datum) : Wertung :=
  if Datum.lt letzte ⟨2024, 1, 1⟩ || Datum.lt heute letzte then .offen
  else if Datum.le heute (Datum.plusJahre letzte 1) then .ja
  else if Datum.lt (Datum.plusJahre letzte 2) heute then .nein else .offen

theorem ambulatorium_faelle :
    ambulatoriumJahresgrenzeEingehalten ⟨2025, 3, 3⟩ ⟨2026, 3, 3⟩ = .ja ∧
      ambulatoriumJahresgrenzeEingehalten ⟨2025, 3, 3⟩ ⟨2026, 3, 4⟩ = .offen ∧
      ambulatoriumJahresgrenzeEingehalten ⟨2025, 3, 3⟩ ⟨2027, 3, 4⟩ = .nein ∧
      ambulatoriumJahresgrenzeEingehalten ⟨2025, 3, 3⟩ ⟨2027, 3, 3⟩ = .offen ∧
      ambulatoriumJahresgrenzeEingehalten ⟨2023, 3, 3⟩ ⟨2024, 3, 3⟩ = .offen := by decide +kernel

/-! ## Deckung des Betriebsabgangs (§ 75) -/

/-- Eine Fondskrankenanstalt: Betriebsabgang in Cent und Jahrespflegetage. -/
structure Haus where
  abgangCent : Nat
  pflegetage : Nat
  deriving DecidableEq, Repr

/-- Vorzugsanteil, 63 % (§ 75 Abs 5 Z 1). -/
def vorzug (h : Haus) : Rat := (h.abgangCent : Rat) * 63 / 100

/-- Höchstdeckung, 96 % (§ 75 Abs 6). -/
def hoechst (h : Haus) : Rat := (h.abgangCent : Rat) * 96 / 100

/-- Landesbeitrag, 85 % der Summe aller Abgänge (§ 75 Abs 1). -/
def landesbeitrag (l : List Haus) : Rat := ((l.map (·.abgangCent)).sum : Rat) * 85 / 100

/-- Kappen auf die Höchstdeckung. -/
def kappe (x c : Rat) : Rat := if x ≤ c then x else c

/-- Eine Verteilungsrunde: `rest` wird nach Pflegetagen auf die noch nicht gekappten Häuser (`nurUnter`) oder auf alle verteilt. -/
def runde (rest : Rat) (nurUnter : Bool) (s : List (Haus × Rat)) : List (Haus × Rat) :=
  let zaehlt : Haus × Rat → Bool := fun x => !nurUnter || decide (x.2 < hoechst x.1)
  let tage : Nat := ((s.filter zaehlt).map (·.1.pflegetage)).sum
  s.map fun x =>
    if zaehlt x && decide (tage ≠ 0) then (x.1, kappe (x.2 + rest * (x.1.pflegetage : Rat) / (tage : Rat)) (hoechst x.1)) else x

/-- Restverteilung nach Abs 7, höchstens `n` Runden. -/
def restverteilung (beitrag : Rat) : Nat → List (Haus × Rat) → List (Haus × Rat)
  | 0, s => s
  | n + 1, s =>
    let rest := beitrag - (s.map (·.2)).sum
    if rest ≤ 0 then s else restverteilung beitrag n (runde rest true s)

/-- Die Beiträge des Landes je Haus in der Reihenfolge der Liste (§ 75 Abs 5 bis 7). `none` vor dem 30. Dezember 2015.
@key 10000568/p75/abs1
@key 10000568/p75/abs5
@key 10000568/p75/abs6
@key 10000568/p75/abs7 -/
def deckung (stichtag : Datum) (l : List Haus) : Option (List Rat) :=
  if Datum.lt stichtag ⟨2015, 12, 30⟩ then none
  else
    let start := l.map fun h => (h, kappe (vorzug h) (hoechst h))
    let erste := runde (landesbeitrag l - (start.map (·.2)).sum) false start
    some ((restverteilung (landesbeitrag l) l.length erste).map (·.2))

theorem kappe_le (x c : Rat) : kappe x c ≤ c := by
  unfold kappe
  split
  · assumption
  · exact Rat.le_refl

private def unter (s : List (Haus × Rat)) : Prop := ∀ x ∈ s, x.2 ≤ hoechst x.1

private theorem runde_unter (rest : Rat) (b : Bool) (s : List (Haus × Rat)) (h : unter s) : unter (runde rest b s) := by
  intro x hx
  simp only [runde, List.mem_map] at hx
  obtain ⟨y, hy, rfl⟩ := hx
  split
  · exact kappe_le _ _
  · exact h y hy

private theorem restverteilung_unter (beitrag : Rat) (n : Nat) (s : List (Haus × Rat)) (h : unter s) :
    unter (restverteilung beitrag n s) := by
  induction n generalizing s with
  | zero => exact h
  | succ n ih =>
    simp only [restverteilung]
    split
    · exact h
    · exact ih _ (runde_unter _ _ _ h)

private theorem runde_haeuser (rest : Rat) (b : Bool) (s : List (Haus × Rat)) : (runde rest b s).map (·.1) = s.map (·.1) := by
  simp only [runde, List.map_map]
  apply List.map_congr_left
  intro x _
  simp only [Function.comp]
  split <;> rfl

private theorem restverteilung_haeuser (beitrag : Rat) (n : Nat) (s : List (Haus × Rat)) :
    (restverteilung beitrag n s).map (·.1) = s.map (·.1) := by
  induction n generalizing s with
  | zero => rfl
  | succ n ih =>
    simp only [restverteilung]
    split
    · rfl
    · rw [ih, runde_haeuser]

/-- Keine Anstalt erhält mehr als 96 % ihres eigenen Betriebsabgangs: Es gibt so viele Beiträge wie Häuser, und der `i`-te Beitrag liegt
unter der Höchstdeckung des `i`-ten Hauses. -/
theorem hoechstdeckung (stichtag : Datum) (l : List Haus) (r : List Rat) (h : deckung stichtag l = some r) :
    r.length = l.length ∧ ∀ (i : Nat) (h1 : i < r.length) (h2 : i < l.length), r[i] ≤ hoechst l[i] := by
  unfold deckung at h
  split at h
  · exact absurd h (by simp)
  · simp only [Option.some.injEq] at h
    generalize hs : (l.map fun h => (h, kappe (vorzug h) (hoechst h))) = start at h
    generalize he : runde (landesbeitrag l - (start.map (·.2)).sum) false start = erste at h
    generalize hf : restverteilung (landesbeitrag l) l.length erste = fertig at h
    have hu : unter fertig := by
      rw [← hf, ← he]
      refine restverteilung_unter _ _ _ (runde_unter _ _ _ ?_)
      intro z hz
      rw [← hs] at hz
      obtain ⟨w, _, rfl⟩ := List.mem_map.mp hz
      exact kappe_le _ _
    have hl : fertig.map (·.1) = l := by
      rw [← hf, restverteilung_haeuser, ← he, runde_haeuser, ← hs, List.map_map]
      exact List.map_id'' (fun _ => rfl) l
    subst h
    refine ⟨by rw [← hl]; simp, ?_⟩
    intro i h1 h2
    have hi : i < fertig.length := by simpa using h1
    have := hu fertig[i] (List.getElem_mem hi)
    have e : l[i] = fertig[i].1 := by
      simp only [← hl, List.getElem_map]
    rw [e, List.getElem_map]
    exact this

private theorem vorzug_le_hoechst (h : Haus) : vorzug h ≤ hoechst h := by
  have : (0 : Rat) ≤ (h.abgangCent : Rat) := Rat.natCast_nonneg
  unfold vorzug hoechst
  grind

private theorem le_kappe (a x c : Rat) (hx : a ≤ x) (hc : a ≤ c) : a ≤ kappe x c := by
  unfold kappe
  split <;> assumption

private def ueber (s : List (Haus × Rat)) : Prop := ∀ x ∈ s, vorzug x.1 ≤ x.2

private theorem runde_ueber (rest : Rat) (hr : 0 ≤ rest) (b : Bool) (s : List (Haus × Rat)) (h : ueber s) :
    ueber (runde rest b s) := by
  intro x hx
  simp only [runde, List.mem_map] at hx
  obtain ⟨y, hy, rfl⟩ := hx
  split
  · have h1 : (0 : Rat) ≤ (y.1.pflegetage : Rat) := Rat.natCast_nonneg
    refine le_kappe _ _ _ ?_ (vorzug_le_hoechst _)
    have h3 : ∀ n : Nat, (0 : Rat) ≤ rest * (y.1.pflegetage : Rat) / (n : Rat) := fun n => by
      rw [Rat.div_def]
      have hinv : (0 : Rat) ≤ (n : Rat)⁻¹ := by
        rcases Nat.eq_zero_or_pos n with hn | hn
        · subst hn
          have e : ((0 : Nat) : Rat)⁻¹ = 0 := by simp [Rat.inv_zero]
          rw [e]
          exact Rat.le_refl
        · exact Rat.le_of_lt (Rat.inv_pos.mpr (Rat.natCast_pos.mpr hn))
      exact Rat.mul_nonneg (Rat.mul_nonneg hr h1) hinv
    have := h3 (((s.filter fun x => !b || decide (x.2 < hoechst x.1)).map (·.1.pflegetage)).sum)
    have := h y hy
    grind
  · exact h y hy

private theorem restverteilung_ueber (beitrag : Rat) (n : Nat) (s : List (Haus × Rat)) (h : ueber s) :
    ueber (restverteilung beitrag n s) := by
  induction n generalizing s with
  | zero => exact h
  | succ n ih =>
    simp only [restverteilung]
    split
    · exact h
    · rename_i hr
      exact ih _ (runde_ueber _ (Rat.le_of_lt (Rat.not_le.mp hr)) _ _ h)

private theorem summe_vorzug (l : List Haus) :
    (l.map vorzug).sum = ((l.map (·.abgangCent)).sum : Rat) * 63 / 100 := by
  induction l with
  | nil => simp only [List.map_nil, List.sum_nil]; grind
  | cons a t ih =>
    simp only [List.map_cons, List.sum_cons, ih, vorzug]
    grind

private theorem summe_nicht_negativ (l : List Haus) : (0 : Rat) ≤ (l.map fun h => (h.abgangCent : Rat)).sum := by
  induction l with
  | nil => simp only [List.map_nil, List.sum_nil]; exact Rat.le_refl
  | cons a t ih =>
    simp only [List.map_cons, List.sum_cons]
    have : (0 : Rat) ≤ (a.abgangCent : Rat) := Rat.natCast_nonneg
    grind

/-- Jede Anstalt erhält mindestens ihren Vorzugsanteil von 63 % ihres Betriebsabgangs (§ 75 Abs 5 Z 1), wie auch immer die
Pflegetage verteilt sind: Der `i`-te Beitrag liegt nicht unter dem Vorzugsanteil des `i`-ten Hauses. -/
theorem mindestens_vorzugsanteil (stichtag : Datum) (l : List Haus) (r : List Rat) (h : deckung stichtag l = some r) :
    ∀ (i : Nat) (h1 : i < r.length) (h2 : i < l.length), vorzug l[i] ≤ r[i] := by
  unfold deckung at h
  split at h
  · exact absurd h (by simp)
  · simp only [Option.some.injEq] at h
    have hstart : (l.map fun h => (h, kappe (vorzug h) (hoechst h))) = l.map fun h => (h, vorzug h) := by
      apply List.map_congr_left
      intro a _
      simp [kappe, vorzug_le_hoechst]
    rw [hstart] at h
    generalize he : runde (landesbeitrag l - ((l.map fun h => (h, vorzug h)).map (·.2)).sum) false
      (l.map fun h => (h, vorzug h)) = erste at h
    generalize hf : restverteilung (landesbeitrag l) l.length erste = fertig at h
    have hrest : 0 ≤ landesbeitrag l - ((l.map fun h => (h, vorzug h)).map (·.2)).sum := by
      have e : ((l.map fun h => (h, vorzug h)).map (·.2)) = l.map vorzug := by
        rw [List.map_map]; rfl
      have := summe_nicht_negativ l
      rw [e, summe_vorzug, landesbeitrag]
      grind
    have hu : ueber fertig := by
      rw [← hf, ← he]
      refine restverteilung_ueber _ _ _ (runde_ueber _ hrest _ _ ?_)
      intro z hz
      obtain ⟨w, _, rfl⟩ := List.mem_map.mp hz
      exact Rat.le_refl
    have hl : fertig.map (·.1) = l := by
      rw [← hf, restverteilung_haeuser, ← he, runde_haeuser, List.map_map]
      exact List.map_id'' (fun _ => rfl) l
    subst h
    intro i h1 h2
    have hi : i < fertig.length := by simpa using h1
    have := hu fertig[i] (List.getElem_mem hi)
    have e : l[i] = fertig[i].1 := by
      simp only [← hl, List.getElem_map]
    rw [e, List.getElem_map]
    exact this

theorem restverteilung_beispiel :
    deckung ⟨2026, 1, 7⟩ [⟨1000000, 10⟩, ⟨1000000, 90⟩] = some [740000, 960000] ∧
      deckung ⟨2026, 1, 7⟩ [⟨1000000, 50⟩, ⟨1000000, 50⟩] = some [850000, 850000] ∧
      deckung ⟨2015, 12, 29⟩ [⟨1000000, 10⟩] = none := by
  decide +kernel

/-! ## Gemeindebeiträge und Abschläge (§§ 76, 77) -/

/-- § 76 Abs 1: Die Gemeinden zusammen leisten 40 % der Summe der Betriebsabgänge (in Cent). `none` vor dem 30. Dezember 2015.
@key 10000568/p76/abs1 -/
def gemeindenanteil (stichtag : Datum) (summeAbgaenge : Nat) : Option Rat :=
  if Datum.lt stichtag ⟨2015, 12, 30⟩ then none else some ((summeAbgaenge : Rat) * 40 / 100)

/-- § 76 Abs 2: Beitrag einer Gemeinde als Mittel aus dem Anteil nach Finanzkraft (Z 1) und nach Volkszahl (Z 2). Ist die Gemeinde
Rechtsträger, wird ihr nicht gedeckter Abgang von ihrer Finanzkraft abgezogen, bevor verteilt wird (VwGH 2005/11/0175);
`finanzkraftSumme` ist die Summe der so bereinigten Finanzkraft aller Gemeinden. `none`, wenn eine Summe null ist oder der Abgang die
Finanzkraft übersteigt (dazu sagt das Gesetz nichts) oder eine Gemeinde mehr Finanzkraft oder Volkszahl haben soll als alle zusammen
(unmögliche Angabe).
@key 10000568/p76/abs2 -/
def beitrag (anteil : Rat) (finanzkraft eigenerAbgang finanzkraftSumme volk volkSumme : Nat) : Option Rat :=
  if finanzkraftSumme = 0 || volkSumme = 0 || decide (finanzkraft < eigenerAbgang) ||
      decide (finanzkraftSumme < finanzkraft - eigenerAbgang) || decide (volkSumme < volk) then none
  else
    let z1 := anteil * ((finanzkraft - eigenerAbgang : Nat) : Rat) / (finanzkraftSumme : Rat)
    let z2 := anteil * (volk : Rat) / (volkSumme : Rat)
    some ((z1 + z2) / 2)

/-- Die Ränder von `beitrag`: gleiche Werte sind zulässig, eine Summe null gibt nie einen Betrag. -/
theorem ooekag_beitrag_raender :
    beitrag 400000 1 1 4 1 2 = some 100000 ∧ beitrag 400000 4 0 4 2 2 = some 400000 ∧ beitrag 400000 1 0 1 1 1 = some 400000 ∧
      beitrag 400000 2 0 4 1 2 = some 200000 ∧ beitrag 400000 1 0 4 2 4 = some 150000 ∧ beitrag 400000 0 0 0 1 2 = none := by
  decide +kernel

theorem gemeinde_beispiel :
    gemeindenanteil ⟨2026, 1, 7⟩ 1000000 = some 400000 ∧ beitrag 400000 1 0 4 1 2 = some 150000 ∧
      beitrag 400000 3 2 4 1 2 = some 150000 ∧ beitrag 400000 1 2 4 1 2 = none ∧
      beitrag 400000 1 0 0 1 2 = none ∧ beitrag 400000 5 0 4 1 2 = none ∧ beitrag 400000 1 0 4 3 2 = none ∧ gemeindenanteil ⟨2015, 12, 29⟩ 1 = none := by decide +kernel

/-- Fälligkeiten im Jahr: die Gemeindebeiträge in vier gleichen Teilen. @key 10000568/p76/abs1 -/
def gemeindeFaelligkeiten (jahr : Nat) : List Datum := [⟨jahr, 2, 1⟩, ⟨jahr, 5, 1⟩, ⟨jahr, 8, 1⟩, ⟨jahr, 11, 1⟩]

/-- Die Abschläge des Landes an den Rechtsträger. @key 10000568/p77/abs1 -/
def abschlagTermine (jahr : Nat) : List Datum := [⟨jahr, 3, 1⟩, ⟨jahr, 6, 1⟩, ⟨jahr, 9, 1⟩, ⟨jahr, 12, 1⟩]

/-- Ein Viertel je Termin. -/
def viertel (betrag : Rat) : Rat := betrag / 4

/-- Jede Fälligkeit der Gemeindebeiträge liegt genau einen Monat vor dem entsprechenden Abschlagstermin (ausgewiesen: folgt aus den
beiden Terminlisten). -/
theorem gemeinde_vor_abschlag (j : Nat) :
    (gemeindeFaelligkeiten j).map (Datum.plusMonate · 1) = abschlagTermine j := by
  simp [gemeindeFaelligkeiten, abschlagTermine, Datum.plusMonate, Datum.tageImMonat]

/-! ## Fortbetrieb einer privaten Anstalt nach dem Tod (§ 89) -/

/-- § 89 Abs 1 Satz 3 und Abs 4 Satz 2: Ist die Anzeige des Fortbetriebs an `anzeige` rechtzeitig? Frist: ein Monat ab der Einantwortung
(Erbweg, Abs 1) bzw. ab dem Tod (Nachlassverwalter, Abs 4). `ausloeser` ist der Tag dieses Ereignisses. Eine Anzeige vor dem
Ereignis (dazu sagt der Text nichts) und Fälle vor dem 1. Juli 2012 sind `offen`.
@key 10000568/p89/abs1
@key 10000568/p89/abs4 -/
def anzeigeRechtzeitig (ausloeser anzeige : Datum) : Wertung :=
  if Datum.lt ausloeser ⟨2012, 7, 1⟩ || Datum.lt anzeige ausloeser then .offen
  else rechtzeitigMitOderOhneVerschiebung (Datum.plusMonate ausloeser 1) anzeige

theorem ooekag_anzeige_faelle :
    anzeigeRechtzeitig ⟨2026, 3, 2⟩ ⟨2026, 4, 2⟩ = .ja ∧ anzeigeRechtzeitig ⟨2026, 3, 2⟩ ⟨2026, 4, 3⟩ = .nein ∧
      anzeigeRechtzeitig ⟨2026, 1, 31⟩ ⟨2026, 3, 2⟩ = .offen ∧
      anzeigeRechtzeitig ⟨2012, 6, 30⟩ ⟨2012, 7, 2⟩ = .offen ∧ anzeigeRechtzeitig ⟨2026, 3, 2⟩ ⟨2026, 3, 1⟩ = .offen := by decide +kernel

/-- § 89 Abs 2: Darf die Landesregierung den Fortbetrieb am `heute` noch untersagen? Nur innerhalb von acht Wochen nach Einbringung der
Anzeige und nur bei fehlender persönlicher Eignung. Nach Ablauf der acht Wochen `offen`: Der Text sagt nicht, was dann gilt
(anders als § 41a Abs 11). Ein Tag vor der Anzeige ist `offen`.
@key 10000568/p89/abs2 -/
def untersagungMoeglich (anzeige heute : Datum) (persoenlichGeeignet : Bool) : Wertung :=
  if Datum.lt anzeige ⟨2012, 7, 1⟩ || Datum.lt heute anzeige then .offen
  else if persoenlichGeeignet then .nein
  else (rechtzeitigMitOderOhneVerschiebung (Datum.plusTage anzeige 56) heute).oder .offen

theorem ooekag_untersagung_grenze :
    untersagungMoeglich ⟨2026, 3, 2⟩ ⟨2026, 4, 27⟩ false = .ja ∧ untersagungMoeglich ⟨2026, 3, 2⟩ ⟨2026, 4, 28⟩ false = .offen ∧
      untersagungMoeglich ⟨2026, 3, 2⟩ ⟨2026, 3, 3⟩ true = .nein ∧
      untersagungMoeglich ⟨2026, 3, 2⟩ ⟨2026, 3, 1⟩ false = .offen := by decide +kernel

/-- § 89 Abs 3: Ist das Fortbetriebsrecht für einen Nachkommen in Berufsausbildung auf einen gestellten Antrag (`antrag`) zu verlängern? Bis zum vollendeten 32. Lebensjahr; am
32. Geburtstag ist es vollendet. @key 10000568/p89/abs3 -/
def verlaengerungMoeglich (geburt heute : Datum) (inAusbildung antrag : Bool) : Wertung :=
  if Datum.lt heute ⟨2012, 7, 1⟩ || Datum.lt heute geburt then .offen
  else if !(inAusbildung && antrag) then .nein
  else Wertung.ofBool (Datum.lt heute (Datum.plusJahre geburt 32))

theorem ooekag_verlaengerung_grenze :
    verlaengerungMoeglich ⟨1995, 5, 10⟩ ⟨2027, 5, 9⟩ true true = .ja ∧
      verlaengerungMoeglich ⟨1995, 5, 10⟩ ⟨2027, 5, 10⟩ true true = .nein ∧
      verlaengerungMoeglich ⟨1995, 5, 10⟩ ⟨2027, 5, 11⟩ true true = .nein ∧
      verlaengerungMoeglich ⟨2000, 5, 10⟩ ⟨2026, 1, 1⟩ false true = .nein ∧
      verlaengerungMoeglich ⟨2000, 5, 10⟩ ⟨2026, 1, 1⟩ true false = .nein ∧
      verlaengerungMoeglich ⟨2027, 5, 10⟩ ⟨2026, 1, 1⟩ true true = .offen := by decide +kernel

/-- § 89 Abs 1 Satz 1: Muss der Betrieb für die Nachkommen durch einen Vertreter geführt werden (bis zur Volljährigkeit des Jüngsten,
§ 21 Abs 2 ABGB: 18 Jahre)? @key 10000568/p89/abs1 -/
def vertreterErforderlich (geburtJuengster heute : Datum) : Wertung :=
  if Datum.lt heute ⟨2012, 7, 1⟩ || Datum.lt heute geburtJuengster then .offen else Wertung.ofBool (Datum.lt heute (Datum.plusJahre geburtJuengster 18))

theorem vertreter_grenze :
    vertreterErforderlich ⟨2012, 8, 1⟩ ⟨2030, 7, 31⟩ = .ja ∧ vertreterErforderlich ⟨2012, 8, 1⟩ ⟨2030, 8, 1⟩ = .nein ∧ vertreterErforderlich ⟨2030, 8, 1⟩ ⟨2029, 1, 1⟩ = .offen := by
  decide +kernel

end AustrianLawLean.OoeKAG.Betrieb
