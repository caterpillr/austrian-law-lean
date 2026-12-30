import AustrianLawLean.Grundlagen.Lebensalter
import AustrianLawLean.Grundlagen.Wertung

/-!
# Burgenländisches Jugendförderungsgesetz 2007 – Bgld. JFG (Altersgrenze, Beschlüsse des Jugendbeirats)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Landesrecht Burgenland, Gesetzesnummer 20000637, abgerufen am 28. Dezember 2026 (Stand 29. Dezember 2026).
Dokumentnummern (LBG…): § 2 LBG40025492 (ab 10. 3. 2023), § 5 LBG40025495 (ab 10. 3. 2023).
Die Altersgrenze des § 2 Abs 1 Z 1 steht in dieser Fassung; die Fassungen davor sind nicht verglichen.

Modelliert: § 2 Abs 1 Z 1 (junge Menschen „bis zum 30. Lebensjahr“), § 5 Abs 3 Satz 2 (Vorschlagsfrist) und § 5 Abs 9 (Einberufung,
Beschlussfähigkeit, einfache Mehrheit, Stichentscheid des Vorsitzes).

Nicht modelliert: § 1 (Zielsetzung), § 2 Abs 1 Z 2 bis 6 (Förderberechtigte, jeweils mit eigenen Voraussetzungen; Z 5 die
Gemeinde mit Jugendgemeinderat, Z 6 das nicht gewinnorientierte Projekt) und Abs 2 bis 3 (Förderzwecke), § 3 (Antrag, Förderwürdigkeit; kein Rechtsanspruch nach Abs 3; Rückforderung nach
Abs 5; Belegnachweis nach Abs 4), § 3a (Basisförderung; Richtlinie), § 4 (Jugendgemeinderäte), § 5 Abs 1, 2, 4 bis 8 und 10 bis 11
(Bestellung, Abberufung), § 7 (Landesjugendforum), § 8 (Jugendbericht), § 9 (In- und Außerkrafttreten; die
Übergangsbestimmungen).

## Annahmen

`vorschlagsfristEnde` und `einberufungRechtzeitig` rechnen ohne die Fristenunterbrechung 2020 (COVID-19-Gesetze): Sie betraf Fristen
vor Behörden und Gerichten, nicht die Einberufung eines Beirats.

## Geltungsbeginn

Die Altersgrenze des § 2 Abs 1 Z 1 gilt in der Fassung ab 10. 3. 2023 (LBG40025492; § 9 Abs 7 nennt den 20/2023-Wortlaut).
Die Funktion `altersgrenzeAm` gibt vor dem 10. 3. 2023 `offen`; die früheren Fassungen sind nicht geprüft.

## Rechtsprechung

Abgefragt am 28. Dezember 2026: `judikatur "Burgenländisches Jugendförderungsgesetz"` in Vwgh, Lvwg, Vfgh: kein Treffer.

## Befunde

* Die Altersgrenze hängt an den vollendeten Lebensjahren, und „bis zum 30. Lebensjahr“ ist mehrdeutig: Das 30. Lebensjahr beginnt
  am 29. Geburtstag und ist mit dem 30. vollendet; auch eine weite Lesart (30 vollendete Jahre erlaubt) ist denkbar. Das Modell
  antwortet bis 28 vollendete Jahre `ja`, mit 29 und 30 `offen`, ab 31 `nein`. Zählweise: vollendete Jahre am Geburtstag
  (§ 903 ABGB; die Lesart mit Ablauf des Vortags verschiebt nur den Tag des Vollendens).
* Ein Beschluss des Jugendbeirats ist nur bei Stimmengleichheit vom Vorsitz abhängig. Die einfache Mehrheit ist hier aus den
  abgegebenen Ja- und Nein-Stimmen gerechnet (Lesart).

## Verweise

Keine Verweise auf andere Gesetzesmodule.
-/

-- Modultabelle: § 2 Abs 1 Z 1, § 5 Abs 9 Bgld. JFG 2007 | `jfg_vorsitz_nur_bei_gleichstand`

namespace AustrianLawLean.BgldJFG.Gesetz

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung

/-- Eine Wertung im Sinn von `Grundlagen.Wertung.Wertung`. -/
abbrev W := Grundlagen.Wertung.Wertung

/-- § 2 Abs 1 Z 1 („jungen Menschen bis zum 30. Lebensjahr“). Die vollendeten Lebensjahre (`Datum.lebensalter`) bestimmen das
    Ergebnis. Bis 28 vollendete Jahre: `ja`. Mit 29 oder 30 vollendeten Jahren: `offen`, denn die Lesarten trennen sich
    (Ende am 29., 30. oder erst 31. Geburtstag). Ab 31 vollendeten Jahren: `nein`. Nicht gerechnet: ob die Förderung selbst
    gewährt wird (§ 3).

    @key 20000637/p2/abs1/satz1
    @key 20000637/p2/abs1/z1 -/
def altersgrenze (geb tag : Grundlagen.Datum) : W :=
  if Grundlagen.Datum.lebensalter geb tag ≤ 28 then .ja
  else if Grundlagen.Datum.lebensalter geb tag ≤ 30 then .offen
  else .nein

/-- § 2 Abs 1 Z 1 am Stichtag `stichtag`: in der Fassung ab 10. 3. 2023 gilt die Altersgrenze; davor `offen` (Fassung nicht
    verglichen). -/
def altersgrenzeAm (stichtag geb tag : Grundlagen.Datum) : W :=
  if Grundlagen.Datum.lt stichtag ⟨2023, 3, 10⟩ then .offen else altersgrenze geb tag

/-- § 5 Abs 9 Satz 2: Der Jugendbeirat ist beschlussfähig bei Anwesenheit von mindestens der Hälfte seiner Mitglieder,
    das heißt `mitglieder ≤ 2 * anwesend`.

    @key 20000637/p5/abs9/satz2 -/
def beschlussfaehig (mitglieder anwesend : Nat) : Bool :=
  decide (mitglieder ≤ 2 * anwesend)

/-- Ergebnis eines Beschlusses nach § 5 Abs 9 (die Beschlussfähigkeit ist vorher nach `beschlussfaehig` zu prüfen). -/
inductive Beschluss where
  /-- Angenommen. -/
  | angenommen
  /-- Abgelehnt. -/
  | abgelehnt
  deriving DecidableEq, Repr

/-- § 5 Abs 9 Satz 3 und 4: einfache Mehrheit; bei Stimmengleichheit entscheidet die Stimme des Vorsitzes (`vorsitzJa`).
    Lesart: die einfache Mehrheit wird aus den abgegebenen Ja- und Nein-Stimmen gerechnet; der Wortlaut sagt zu
    Enthaltungen nichts. Die Stimme des Vorsitzes wirkt nur bei Gleichstand.

    @key 20000637/p5/abs9/satz3
    @key 20000637/p5/abs9/satz4 -/
def beschluss (ja nein : Nat) (vorsitzJa : Bool) : Beschluss :=
  if nein < ja then .angenommen
  else if ja < nein then .abgelehnt
  else if vorsitzJa then .angenommen
  else .abgelehnt

/-- § 5 Abs 3 Satz 2: Die Parteien sollen ihr Vorschlagsrecht innerhalb von vier Wochen (28 Tage) ab dem Ersuchen gebrauchen; das ist
    der rechnerisch letzte Tag. Eine Folge der Versäumung nennt das Gesetz nicht, und ob ein freier letzter Tag nach hinten rückt,
    sagt es auch nicht.

    @key 20000637/p5/abs3/satz2 -/
def vorschlagsfristEnde (ersuchen : Grundlagen.Datum) : Grundlagen.Datum := ersuchen.plusTage 28

/-- § 5 Abs 9 Satz 1: Der Jugendbeirat ist mindestens halbjährlich einzuberufen. Lesarten: alle sechs Monate oder einmal je
    Kalenderhalbjahr. Liegt die nächste Sitzung höchstens sechs Monate nach der letzten, ist beides erfüllt (`ja`); liegt sie mehr
    als zwölf Monate danach, keines (`nein`); dazwischen `offen`. Monatsende wie in § 902 Abs 2 ABGB: derselbe Tag, sonst der
    Monatsletzte.

    @key 20000637/p5/abs9/satz1 -/
def einberufungRechtzeitig (letzte naechste : Grundlagen.Datum) : W :=
  if Grundlagen.Datum.le naechste (letzte.plusMonate 6) then .ja
  else if Grundlagen.Datum.le naechste (letzte.plusMonate 12) then .offen
  else .nein

/-!
@nicht-modelliert 20000637/p2/abs1/z2-6: Organisationen, Gemeinden und Unternehmen mit eigenen Voraussetzungen, die Wertungen sind.
@nicht-modelliert 20000637/p2/abs2: Beispiele geförderter Maßnahmen („insbesondere“).
@nicht-modelliert 20000637/p2/abs3: Beispiele für Gegenstände der Förderung („insbesondere“).
@nicht-modelliert 20000637/p2/abs4: Bericht des Vorsitzes an den Jugendbeirat, keine Rechnung.
@nicht-modelliert 20000637/p5/abs1: Errichtung für die Gesetzgebungsperiode, Weiterführung bis zur Neubestellung.
@nicht-modelliert 20000637/p5/abs2: Zusammensetzung; die Mitgliederzahl ist hier eine Eingabe.
@nicht-modelliert 20000637/p5/abs3/satz1: Bestellung über Vorschlag der Landtagsfraktionen; keine Frist und kein Betrag.
@nicht-modelliert 20000637/p5/abs4: Vorschlagsrecht nach dem Stärkeverhältnis.
@nicht-modelliert 20000637/p5/abs5: entfallen.
@nicht-modelliert 20000637/p5/abs6: Ausschluss von der Bestellung, keine Rechnung.
@nicht-modelliert 20000637/p5/abs7: Ersatzmitglieder.
@nicht-modelliert 20000637/p5/abs8: Beratung und Anhörung, ohne genannte Rechtsfolge.
@nicht-modelliert 20000637/p5/abs10: Vertretung des Vorsitzes.
@nicht-modelliert 20000637/p5/abs10a: Sitzungen per Video oder Telefon, sinngemäß wie in Präsenz.
@nicht-modelliert 20000637/p5/abs10b: Beschluss im Umlauf: eigene Voraussetzungen, nicht gerechnet.
@nicht-modelliert 20000637/p5/abs11: Abberufung von Mitgliedern.
-/

/-! Beispiele und Sätze -/

/-- Beispiel: Geboren am 1. 1. 1996, hat man am 31. 12. 2024 28 Jahre vollendet (`ja`), am 1. 1. 2025 29 (`offen`). -/
example : altersgrenze ⟨1996, 1, 1⟩ ⟨2024, 12, 31⟩ = .ja ∧ altersgrenze ⟨1996, 1, 1⟩ ⟨2025, 1, 1⟩ = .offen := by decide

/-- Grenzfall: Am 30. Geburtstag (1. 1. 2026) ist die Frage nach der Lesart offen. -/
example : altersgrenze ⟨1996, 1, 1⟩ ⟨2026, 1, 1⟩ = .offen := by decide

/-- Grenzfall: Mit 31 vollendeten Jahren (1. 1. 2027) ist die Förderung nach beiden Lesarten ausgeschlossen. -/
example : altersgrenze ⟨1996, 1, 1⟩ ⟨2027, 1, 1⟩ = .nein := by decide

/-- Satz: Mit 31 vollendeten Jahren kommt keine Lesart mehr auf ‚ja‘; die Altersgrenze gibt dann `nein`. -/
theorem jfg_altersgrenze_nein (geb tag : Grundlagen.Datum)
    (h : 31 ≤ Grundlagen.Datum.lebensalter geb tag) : altersgrenze geb tag = .nein := by
  have h1 : ¬ (Grundlagen.Datum.lebensalter geb tag ≤ 28) := by omega
  have h2 : ¬ (Grundlagen.Datum.lebensalter geb tag ≤ 30) := by omega
  simp [altersgrenze, h1, h2]

/-- Beispiel: Am 1. 1. 2023 (vor der Fassung ab 10. 3. 2023) ist die Altersgrenze nicht geprüft: `offen`. -/
example : altersgrenzeAm ⟨2023, 1, 1⟩ ⟨1996, 1, 1⟩ ⟨2025, 12, 31⟩ = .offen := by decide

/-- Beispiel: Sieben Mitglieder, vier anwesend, ist beschlussfähig; drei anwesend nicht. -/
example : beschlussfaehig 7 4 = true := by decide

example : beschlussfaehig 7 3 = false := by decide

example : vorschlagsfristEnde ⟨2027, 3, 1⟩ = ⟨2027, 3, 29⟩ := by decide +kernel

example : einberufungRechtzeitig ⟨2026, 8, 31⟩ ⟨2027, 2, 28⟩ = .ja ∧ einberufungRechtzeitig ⟨2026, 8, 31⟩ ⟨2027, 3, 1⟩ = .offen ∧
    einberufungRechtzeitig ⟨2026, 8, 31⟩ ⟨2027, 8, 31⟩ = .offen ∧ einberufungRechtzeitig ⟨2026, 8, 31⟩ ⟨2027, 9, 1⟩ = .nein := by
  decide +kernel

/-- Ausgewiesen (entfaltet die Definition). Unter der Hälfte der Mitglieder ist der Jugendbeirat nicht beschlussfähig. -/
theorem jfg_unter_halb_nicht_beschlussfaehig (m a : Nat) (h : 2 * a < m) :
    beschlussfaehig m a = false := by
  unfold beschlussfaehig
  simp only [decide_eq_false_iff_not]
  omega

/-- § 5 Abs 9: Die Stimme des Vorsitzes wirkt genau bei Stimmengleichheit. -/
theorem jfg_vorsitz_nur_bei_gleichstand (ja nein : Nat) :
    beschluss ja nein true ≠ beschluss ja nein false ↔ ja = nein := by
  unfold beschluss
  by_cases h₁ : nein < ja
  · simp [h₁]; omega
  · by_cases h₂ : ja < nein
    · simp [h₁, h₂]; omega
    · simp [h₁, h₂]; omega

/-- Beispiel: Gleichstand 3 zu 3 entscheidet die Vorsitzstimme. -/
example : beschluss 3 3 true = .angenommen := by decide

example : beschluss 3 3 false = .abgelehnt := by decide

/-- Beispiel: Vier Ja gegen drei Nein sind angenommen, unabhängig von der Vorsitzstimme. -/
example : beschluss 4 3 false = .angenommen := by decide

end AustrianLawLean.BgldJFG.Gesetz
