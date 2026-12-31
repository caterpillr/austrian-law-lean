import AustrianLawLean.GemeindeOrdnung.Sitzungsfristen
import AustrianLawLean.Grundlagen.Wertung

/-!
# Oö. Gemeindeordnung 1990: Zuständigkeit von Bürgermeister, Gemeindevorstand und Gemeinderat

Keine Rechtsauskunft. Siehe README.

Quelle: RIS, Oö. Gemeindeordnung 1990, Gesetzesnummer 10000288, Fassung vom 31. Dezember 2026, CC BY 4.0.
Die Gemeindeordnung gilt nicht für die Städte mit eigenem Statut (Linz, Wels, Steyr): für sie gelten die Stadtstatute.

Fassung: § 56 (`LOO40027107`), § 58 (`LOO40019984`), § 43 (`LOO40027106`, Abs 1: Auffangzuständigkeit), § 37 (`LOO40019332`, Abs 1: Bestellung der Amtsleitung).

Zitate (wörtlich, Auszüge):

* **§ 43 Abs 1:** „Dem Gemeinderat obliegen alle in den eigenen Wirkungsbereich der Gemeinde fallenden Angelegenheiten, soweit sie
  nicht ausdrücklich anderen Organen der Gemeinde vorbehalten sind.“
* **§ 56 Abs 2 Z 2:** „bis zu einem Gesamtbetrag oder - bei regelmäßig wiederkehrenden Vergaben - Jahresbetrag zwischen 0,05% und
  höchstens 1% der Einzahlungen der laufenden Geschäftstätigkeit gemäß dem Gemeindevoranschlag des laufenden Haushaltsjahres,
  höchstens jedoch bis zu einem Betrag von 100.000 Euro.“
* **§ 56 Abs 2 Z 3:** „bis zu einem Betrag von jeweils 0,05% der Einzahlungen der laufenden Geschäftstätigkeit gemäß dem
  Gemeindevoranschlag des laufenden Haushaltsjahres, jedenfalls aber bis zu einem Betrag von 500 Euro, höchstens jedoch bis zu
  einem Betrag von 2.000 Euro“
* **§ 56 Abs 2 Z 7 und 8:** „jedenfalls aber bis zu einer Höhe von jeweils 5.000 Euro, höchstens jedoch bis zu einer Höhe von
  jeweils 50.000 Euro“
* **§ 56 Abs 2 Z 13:** „die Einbringung von Mahnklagen für Beträge über 2.000 Euro.“
* **§ 58 Abs 1:** „Der Bürgermeister vertritt die Gemeinde nach außen.“
* **§ 58 Abs 2 Z 5:** „die Aufnahme von Bediensteten für nicht länger als drei Monate sowie die Lösung solcher
  Dienstverhältnisse.“
* **§ 58 Abs 2 Z 7:** „sofern jedoch dieser Prozentsatz einen Betrag von weniger als 2.000 Euro ergibt, dann jedenfalls bis zu
  2.000 Euro“
* **§ 58 Abs 2 Z 10:** „die Einbringung von Mahnklagen für Beträge bis einschließlich 2.000 Euro.“

Geldbeträge stehen in Cent. `einzahlungen` sind die Einzahlungen der laufenden Geschäftstätigkeit nach dem Voranschlag des
laufenden Haushaltsjahres. Prozentsätze sind ohne Rundung verglichen (Kreuzmultiplikation).

## Geltungsbeginn

§ 58 gilt in dieser Fassung seit 13. Juli 2019, § 56 seit 1. September 2026 (LGBl. Nr. 62/2026; davor `LOO40019983` mit denselben
Wertgrenzen der Z 2, 3, 5, 7, 8 und 13). Die Wertgrenzen knüpfen an die „Einzahlungen der laufenden Geschäftstätigkeit“; die
haushaltsrechtlichen Bestimmungen in dieser Fassung sind nach den Übergangsbestimmungen zu LGBl. Nr. 52/2019 (Art VI Abs 2)
erstmals für Maßnahmen des Haushaltsjahres 2020 anzuwenden. Die Funktionen antworten daher für frühere Tage als den 1. Jänner 2020 mit
`none` (Lesart: die Wertgrenzen zählen zu den haushaltsrechtlichen Bestimmungen).

Ab 1. Jänner 2027 (LGBl. Nr. 121/2026) gelten in § 56 Abs 2 Z 2, 3, 7, 8 und 13 und in § 58 Abs 2 Z 7 und 10 andere Wertgrenzen:
`vergabe`, `foerderung`, `abschreibung` und `mahnklage` geben dann `none`, die neue Fassung steht in `OoeGO.Novelle2027`.

## Rechtsprechung

Abgefragt am 30. Dezember 2026 (VwGH, Norm „GdO OÖ 1990“): § 56 sieben Rechtssätze, § 58 acht, § 59 zwei; gelesen die zu den
hier berührten Fragen.

* VwGH 26. Jänner 1996, 95/17/0206 (ECLI:AT:VWGH:1996:1995170206.X01), zu § 58 Abs 1: »Vertretungshandlungen des Bürgermeisters nach
  außen wirksam sind, auch wenn hiefür allenfalls erforderliche Beschlüsse des Gemeinderats im Innenverhältnis nicht vorliegen«
  (entschieden für eine Beschwerde, die ein vom Bürgermeister Bevollmächtigter erhob).
* OGH RS0014664 (ECLI:AT:OGH0002:1981:RS0014664), zu einem Rechtsgeschäft und zur niederösterreichischen Gemeindeordnung:
  siehe „Spannungen“.
* VwGH 19. Dezember 2017, Ra 2017/16/0151 (ECLI:AT:VWGH:2017:RA2017160151.L03): § 56 Abs 2 Z 11 regelt nur, welches Organ die
  Revision erhebt, wenn die Gemeinde selbst Revisionswerberin ist.
* VwGH 10. September 2019, Ra 2018/16/0169 (ECLI:AT:VWGH:2019:RA2018160169.L01): »Die Gemeinde hat jedoch keine Berechtigung,
  Revision gemäß Art 133 Abs. 1 Z 1 B-VG zu erheben, wenn eines ihrer Organe belangte Behörde vor dem Verwaltungsgericht war«.

## Spannungen

### Vertretung nach außen: Verfahrenshandlung und Rechtsgeschäft
**Art:** Gerichte

**Wortlaut:** § 58 Abs 1 „Der Bürgermeister vertritt die Gemeinde nach außen.“ (`LOO40019984`)

**Rechtsprechung:** VwGH 95/17/0206, 26. Jänner 1996: »Vertretungshandlungen des Bürgermeisters nach außen wirksam sind«. OGH
RS0014664, ergangen zur niederösterreichischen Gemeindeordnung: »beinhalten eine Beschränkung der allgemeinen Vertretungsbefugnis
des Bürgermeisters«.

**Modell:** Für eine Verfahrenshandlung folgt `vertretungsmacht` dem VwGH; für ein Rechtsgeschäft, das intern ein anderes Organ
beschließen muss, ist das Ergebnis offen (`none`): Die Übertragung der OGH-Rechtsprechung auf Oberösterreich ist eine Analogie,
eine Entscheidung zur Oö. GemO wurde nicht gesucht. Beispiel `rechtsgeschaeft_offen`.

## Befunde

* **Bis Ende 2026 (neue Grenzen ab 2027: `OoeGO.Novelle2027`):**
* **Die Grenze des Bürgermeisters wächst ohne festen Höchstbetrag mit den Einzahlungen, die des Vorstands nicht.** Bis 0,05 % der Einzahlungen (mindestens 2 000 €) vergibt der
  Bürgermeister, darüber der Vorstand bis 1 %, höchstens 100 000 €; was darüber liegt, fällt an den Gemeinderat
  (`vergabe_vorstand_gdw`; für laufende Anschaffungen nach Z 4 offen). Bei Einzahlungen ab 200 Millionen Euro bleibt für den Vorstand kein Vergabebetrag
  (`vorstand_ohne_vergabe_ab_zweihundert_millionen`).
* **Die Fördergrenze des Vorstands lag bis Ende 2026 immer zwischen 500 € und 2 000 €** (`foerderung_grenzen`).

## Lesarten

* Die Stellvertretung der Amtsleitung: § 37 Abs 1 gibt dem Gemeinderat die Bestellung, die Aufnahme fällt nach § 56 Abs 2 Z 5 an den
  Vorstand, dessen Ausnahmen die Stellvertretung nicht nennen; wer bei länger als drei Monaten aufnimmt, ist offen (`none`).
* „für nicht länger als drei Monate“: Ein befristetes Dienstverhältnis, das vor dem Tag endet, der drei Monate nach dem Beginn liegt,
  ist nicht länger als drei Monate. Endet es an diesem Tag, ist die Zählweise offen (`none`).
* Die Leitung eines Gemeinde-Alten- und Pflegeheims (§ 56 Abs 2 Z 5 lit c) ist weder dem Vorstand noch dem Bürgermeister
  ausdrücklich vorbehalten; nach § 43 Abs 1 bleibt sie beim Gemeinderat, für länger als drei Monate. Für höchstens drei Monate
  nennt § 58 Abs 2 Z 5 die Bediensteten ohne Ausnahme: das Verhältnis von lit b und c zu Z 5 ist offen (`none`).

## Nicht modelliert

* Die Übertragungsverordnung (§ 43 Abs 3, § 56 Abs 2 Z 6, § 58 Abs 2 Z 8): Ist ein Vorhaben übertragen, antwortet die Funktion mit
  `none`. Die Übertragung von Aufgaben des Gemeinderates nach § 43 Abs 2 und 4.
* § 56 Abs 1, Abs 2 Z 4 (Beamtendienstrecht), Z 9 (Zahlungserleichterungen), Z 12 (Wappen, steht in `OoeGO.Name`).
* § 58 Abs 2 Z 1 bis 4 und 9, Abs 3 bis 6 (Übertragung an Vorstandsmitglieder, Geschäftsgruppen).
* Die Zuständigkeit nach anderen Gesetzen („unbeschadet sonstiger gesetzlicher Vorschriften“) und die Notanordnung (§ 60).
-/

-- Modultabelle: §§ 56 Abs 2, 58 Abs 1 und 2 Oö. GemO | `vergabe_vorstand_gdw`, `vorstand_ohne_vergabe_ab_zweihundert_millionen`

namespace AustrianLawLean.OoeGO.Zustaendigkeit

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.GemeindeOrdnung.Sitzungsfristen

/-- Die drei Organe, um die es geht. -/
inductive Organ where
  | buergermeister | vorstand | gemeinderat
  deriving DecidableEq, Repr

/-- Erster Tag, für den die Wertgrenzen gerechnet werden (Haushaltsjahr 2020). -/
def beginn : Datum := ⟨2020, 1, 1⟩

/-- Ab diesem Tag gelten die Wertgrenzen der Oö. Gemeinderechts-Novelle 2026 (LGBl. Nr. 121/2026, Art VI Abs 1); dann gilt
`OoeGO.Novelle2027`. -/
def ende : Datum := ⟨2027, 1, 1⟩

/-- § 58 Abs 2 Z 7: Der Betrag liegt höchstens bei 0,05 % der Einzahlungen oder höchstens bei 2 000 Euro. Ohne Stichtag: Fassung bis 31. Dezember 2026. -/
def buergermeisterVergibt (einzahlungen betrag : Nat) : Bool :=
  decide (betrag * 2000 ≤ einzahlungen ∨ betrag ≤ 200000)

/-- § 56 Abs 2 Z 2: höchstens 1 % der Einzahlungen und höchstens 100 000 Euro (die Untergrenze ergibt sich aus der Zuständigkeit
des Bürgermeisters). Ohne Stichtag: Fassung bis 31. Dezember 2026. -/
def imVorstandsRahmen (einzahlungen betrag : Nat) : Bool :=
  decide (betrag * 100 ≤ einzahlungen ∧ betrag ≤ 10000000)

/-- `laufend`: eine zur laufenden Geschäftsführung erforderliche Anschaffung (§ 58 Abs 2 Z 4); liegt sie über der Grenze der Z 7,
sagt der Text nicht, wie sich Z 4 und Z 7 verhalten (`none`).

§ 56 Abs 2 Z 2, § 58 Abs 2 Z 7, § 43 Abs 1: Wer veräußert bewegliche Sachen oder vergibt einen Bau-, Liefer- oder
Dienstleistungsauftrag? `betrag` ist der Gesamtbetrag, bei regelmäßig wiederkehrenden Vergaben der Jahresbetrag.
`uebertragen`: eine Übertragungsverordnung nach § 43 Abs 3 betrifft das Vorhaben (dann entscheidet ihr Inhalt: `none`). -/
def vergabe (einzahlungen betrag : Nat) (uebertragen : Bool) (laufend : Wertung) (stichtag : Datum) : Option Organ :=
  if uebertragen || !Datum.le beginn stichtag || Datum.le ende stichtag || (laufend != .nein && !buergermeisterVergibt einzahlungen betrag) then none
  else some (if buergermeisterVergibt einzahlungen betrag then .buergermeister
    else if imVorstandsRahmen einzahlungen betrag then .vorstand else .gemeinderat)

/-- § 56 Abs 2 Z 3: Obergrenze der Förderungen und Zuwendungen ohne Gegenleistung beim Vorstand: 0,05 % der Einzahlungen, jedenfalls
bis 500 Euro, höchstens bis 2 000 Euro. Ohne Stichtag: Fassung bis 31. Dezember 2026. -/
def imFoerderRahmen (einzahlungen betrag : Nat) : Bool :=
  decide ((betrag * 2000 ≤ einzahlungen ∨ betrag ≤ 50000) ∧ betrag ≤ 200000)

/-- § 56 Abs 2 Z 3, § 43 Abs 1: Förderung im Einzelfall („jeweils“). -/
def foerderung (einzahlungen betrag : Nat) (stichtag : Datum) : Option Organ :=
  if Datum.le ende stichtag then none
  else seit beginn stichtag (if imFoerderRahmen einzahlungen betrag then .vorstand else .gemeinderat)

/-- § 56 Abs 2 Z 7 und 8: höchstens 0,5 % der Einzahlungen, jedenfalls bis 5 000 Euro, höchstens bis 50 000 Euro. Ohne Stichtag: Fassung bis 31. Dezember 2026. -/
def imAbschreibungsRahmen (einzahlungen betrag : Nat) : Bool :=
  decide ((betrag * 200 ≤ einzahlungen ∨ betrag ≤ 500000) ∧ betrag ≤ 5000000)

/-- § 56 Abs 2 Z 7 (privatrechtliche Forderungen) und Z 8 (Abgaben nach §§ 235, 236 BAO), § 43 Abs 1: Abschreibung im Einzelfall. -/
def abschreibung (einzahlungen betrag : Nat) (stichtag : Datum) : Option Organ :=
  if Datum.le ende stichtag then none
  else seit beginn stichtag (if imAbschreibungsRahmen einzahlungen betrag then .vorstand else .gemeinderat)

/-- § 56 Abs 2 Z 13, § 58 Abs 2 Z 10: Mahnklage. -/
def mahnklage (betrag : Nat) (stichtag : Datum) : Option Organ :=
  if Datum.le ende stichtag then none
  else seit beginn stichtag (if betrag ≤ 200000 then .buergermeister else .vorstand)

/-- Die Stelle, um die es bei einem privatrechtlichen Dienstverhältnis geht (§ 56 Abs 2 Z 5 lit a bis c). -/
inductive Stelle where
  | amtsleitung | stellvertretung | heimleitung | sonstige
  deriving DecidableEq, Repr

/-- § 58 Abs 2 Z 5: nicht länger als drei Monate. `ende` ist der letzte Tag des befristeten Dienstverhältnisses, `none` eines
unbefristeten. Endet es genau drei Monate nach dem Beginn, ist die Zählweise offen. -/
def kurzfristig (anfang : Datum) (ende : Option Datum) : Option Bool :=
  match ende with
  | none => some false
  | some e =>
    if Datum.lt e anfang then none else
    let grenze := anfang.plusMonate 3
    if Datum.lt e grenze then some true else if e = grenze then none else some false

/-- § 56 Abs 2 Z 5, § 58 Abs 2 Z 5, § 37 Abs 1, § 43 Abs 1: Wer entscheidet über die Aufnahme? -/
def aufnahme (stelle : Stelle) (anfang : Datum) (ende : Option Datum) : Option Organ :=
  if !Datum.le beginn anfang then none
  else match kurzfristig anfang ende, stelle with
    | none, _ => none
    | some true, .sonstige => some .buergermeister
    | some true, _ => none
    | some false, .sonstige => some .vorstand
    | some false, .stellvertretung => none
    | some false, _ => some .gemeinderat

/-- § 56 Abs 2 Z 11 in der Lesart des VwGH (Ra 2018/16/0169): Ist die Gemeinde selbst Rechtsmittelwerberin, erhebt der Vorstand
Revision; war eines ihrer Organe belangte Behörde, hat die Gemeinde keine Revisionsberechtigung nach Art 133 Abs 1 Z 1 B-VG
(`none`: kein Organ). -/
def revision (eigenesOrganBelangteBehoerde : Bool) (stichtag : Datum) : Option (Option Organ) :=
  seit beginn stichtag (if eigenesOrganBelangteBehoerde then none else some .vorstand)

/-- Die Art der Erklärung nach außen. -/
inductive Erklaerung where
  | verfahrenshandlung | rechtsgeschaeft
  deriving DecidableEq, Repr

/-- § 58 Abs 1: Gibt der Bürgermeister eine Erklärung für die Gemeinde nach außen ab, obwohl intern (`intern`) ein anderes Organ
zuständig ist: Wirkt sie? Verfahrenshandlung: ja (VwGH 95/17/0206). Rechtsgeschäft bei fremder Zuständigkeit: offen (siehe
„Spannungen“). Für eine Erklärung eines anderen Organs sagt § 58 Abs 1 nichts. -/
def vertretungsmacht (erklaerend : Organ) (art : Erklaerung) (intern : Organ) : Option Bool :=
  if erklaerend ≠ .buergermeister then none
  else match art with
    | .verfahrenshandlung => some true
    | .rechtsgeschaeft => if intern = .buergermeister then some true else none

/-! ## Sätze und Beispiele -/

/-- Der Vorstand vergibt genau dann, wenn der Betrag über der Grenze des Bürgermeisters liegt und im Rahmen des § 56 Abs 2 Z 2
bleibt. -/
theorem vergabe_vorstand_gdw (v b : Nat) (s : Datum) (h : Datum.le beginn s = true)
    (h27 : Datum.le ende s = false) :
    vergabe v b false .nein s = some .vorstand ↔
      ¬(b * 2000 ≤ v ∨ b ≤ 200000) ∧ b * 100 ≤ v ∧ b ≤ 10000000 := by
  unfold vergabe buergermeisterVergibt imVorstandsRahmen
  rw [h, h27]
  by_cases h1 : b * 2000 ≤ v ∨ b ≤ 200000
  · simp [h1]
  · by_cases h2 : b * 100 ≤ v ∧ b ≤ 10000000
    · simp [h1, h2]
    · simp [h1, h2]

/-- Einzahlungen von 3 Millionen Euro: Bürgermeister bis 2 000 €, Vorstand bis 30 000 €, darüber der Gemeinderat. -/
example : vergabe 300000000 200000 false .nein ⟨2026, 12, 31⟩ = some .buergermeister ∧
    vergabe 300000000 200001 false .nein ⟨2026, 12, 31⟩ = some .vorstand ∧
    vergabe 300000000 3000000 false .nein ⟨2026, 12, 31⟩ = some .vorstand ∧
    vergabe 300000000 3000001 false .nein ⟨2026, 12, 31⟩ = some .gemeinderat ∧
    vergabe 300000000 3000001 true .nein ⟨2026, 12, 31⟩ = none ∧
    vergabe 300000000 1 false .nein ⟨2019, 12, 31⟩ = none ∧
    vergabe 300000000 200001 false .ja ⟨2026, 12, 31⟩ = none ∧
    vergabe 300000000 200000 false .ja ⟨2026, 12, 31⟩ = some .buergermeister := by decide

/-- Bei Einzahlungen ab 200 Millionen Euro fällt kein Vergabebetrag mehr an den Vorstand: Was der Bürgermeister nicht vergeben darf,
liegt über 100 000 €. -/
theorem vorstand_ohne_vergabe_ab_zweihundert_millionen (v b : Nat) (s : Datum) (hv : 20000000000 ≤ v) :
    vergabe v b false .nein s ≠ some .vorstand := by
  intro h
  by_cases hs : Datum.le beginn s = true
  · by_cases he : Datum.le ende s = false
    · have := (vergabe_vorstand_gdw v b s hs he).1 h
      omega
    · simp [vergabe, he] at h
  · simp [vergabe, hs] at h

/-- Einzahlungen von 200 Millionen Euro: 100 000 € vergibt noch der Bürgermeister, ein Cent mehr geht an den Gemeinderat. -/
example : vergabe 20000000000 10000000 false .nein ⟨2026, 12, 31⟩ = some .buergermeister ∧
    vergabe 20000000000 10000001 false .nein ⟨2026, 12, 31⟩ = some .gemeinderat := by decide

/-- Die Fördergrenze des Vorstands: bis 500 € immer im Rahmen, über 2 000 € nie, gleich wie groß die Gemeinde ist. -/
theorem foerderung_grenzen (v b : Nat) :
    (b ≤ 50000 → imFoerderRahmen v b = true) ∧ (200000 < b → imFoerderRahmen v b = false) := by
  unfold imFoerderRahmen
  constructor
  · intro h
    exact decide_eq_true ⟨Or.inr h, by omega⟩
  · intro h
    exact decide_eq_false (by omega)

/-- Einzahlungen von 2 Millionen Euro: 0,05 % sind 1 000 €. -/
example : foerderung 200000000 100000 ⟨2026, 12, 31⟩ = some .vorstand ∧
    foerderung 200000000 100001 ⟨2026, 12, 31⟩ = some .gemeinderat ∧
    imFoerderRahmen 0 50000 = true ∧ imFoerderRahmen 100000000000 200001 = false := by decide

/-- Die Abschreibungsgrenze: 5 000 € mindestens, 50 000 € höchstens, dazwischen 0,5 %. -/
theorem abschreibung_grenzen (v b : Nat) :
    (b ≤ 500000 → imAbschreibungsRahmen v b = true) ∧ (5000000 < b → imAbschreibungsRahmen v b = false) := by
  unfold imAbschreibungsRahmen
  constructor
  · intro h
    exact decide_eq_true ⟨Or.inr h, by omega⟩
  · intro h
    exact decide_eq_false (by omega)

/-- Einzahlungen von 3 Millionen Euro: 0,5 % sind 15 000 €. -/
example : abschreibung 300000000 1500000 ⟨2026, 12, 31⟩ = some .vorstand ∧
    abschreibung 300000000 1500001 ⟨2026, 12, 31⟩ = some .gemeinderat := by decide

/-- Die Mahnklage hat genau eine Schwelle: bis einschließlich 2 000 € der Bürgermeister, darüber der Vorstand. -/
theorem mahnklage_schwelle (b : Nat) (s : Datum) (h : Datum.le beginn s = true) (h27 : Datum.le ende s = false) :
    mahnklage b s = some (if b ≤ 200000 then .buergermeister else .vorstand) := by
  simp [mahnklage, seit, h, h27]

example : mahnklage 200000 ⟨2026, 12, 31⟩ = some .buergermeister ∧ mahnklage 200001 ⟨2026, 12, 31⟩ = some .vorstand := by decide

/-- Ab 1. Jänner 2027 antworten die Funktionen mit geänderten Wertgrenzen nicht mehr (LGBl. Nr. 121/2026). -/
example : vergabe 300000000 200001 false .nein ⟨2027, 1, 1⟩ = none ∧ foerderung 200000000 100000 ⟨2027, 1, 1⟩ = none ∧
    abschreibung 300000000 1500000 ⟨2027, 1, 1⟩ = none ∧ mahnklage 200000 ⟨2027, 1, 1⟩ = none := by decide

/-- Aufnahme ab 1. März 2027: bis 31. Mai höchstens drei Monate, bis 1. Juni offen (Zählweise), bis 2. Juni länger; die Amtsleitung
auf Dauer bestellt der Gemeinderat. -/
example : aufnahme .sonstige ⟨2027, 3, 1⟩ (some ⟨2027, 5, 31⟩) = some .buergermeister ∧
    aufnahme .sonstige ⟨2027, 3, 1⟩ (some ⟨2027, 6, 1⟩) = none ∧
    aufnahme .sonstige ⟨2027, 3, 1⟩ (some ⟨2027, 6, 2⟩) = some .vorstand ∧
    aufnahme .sonstige ⟨2027, 3, 1⟩ none = some .vorstand ∧
    aufnahme .amtsleitung ⟨2027, 3, 1⟩ none = some .gemeinderat ∧
    aufnahme .heimleitung ⟨2027, 3, 1⟩ none = some .gemeinderat ∧
    aufnahme .stellvertretung ⟨2027, 3, 1⟩ none = none ∧
    aufnahme .sonstige ⟨2027, 3, 1⟩ (some ⟨2027, 2, 1⟩) = none ∧
    aufnahme .amtsleitung ⟨2027, 3, 1⟩ (some ⟨2027, 4, 1⟩) = none := by decide

/-- Rechtsprechungssatz (VwGH Ra 2018/16/0169): War ein Organ der Gemeinde belangte Behörde, hat die Gemeinde keine Revision nach Art 133
Abs 1 Z 1 B-VG; eine Amtsrevision des Organs ist nicht modelliert. -/
theorem keine_revision_als_behoerde (s : Datum) (h : Datum.le beginn s = true) :
    revision true s = some none ∧ revision false s = some (some .vorstand) := by
  simp [revision, seit, h]

example : revision true ⟨2027, 1, 1⟩ = some none := by decide

/-- Rechtsprechungssatz (VwGH 95/17/0206): Eine Verfahrenshandlung des Bürgermeisters wirkt nach außen, auch wenn der Beschluss
des intern zuständigen Organs fehlt. -/
theorem buergermeister_vertritt_trotz_interner_zustaendigkeit (intern : Organ) :
    vertretungsmacht .buergermeister .verfahrenshandlung intern = some true := rfl

/-- Beim Rechtsgeschäft, das ein anderes Organ beschließen muss, legt das Modell nichts fest. -/
theorem rechtsgeschaeft_offen :
    vertretungsmacht .buergermeister .rechtsgeschaeft .gemeinderat = none ∧
    vertretungsmacht .buergermeister .rechtsgeschaeft .buergermeister = some true ∧
    vertretungsmacht .vorstand .verfahrenshandlung .vorstand = none := by decide

end AustrianLawLean.OoeGO.Zustaendigkeit
