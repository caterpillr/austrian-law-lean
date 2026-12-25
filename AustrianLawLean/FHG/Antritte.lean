import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.WertungSchnittstelle
import AustrianLawLean.FHG.Pruefungen

/-!
# Fachhochschulgesetz: Prüfungsmodalitäten, verbrauchte Antritte, Ausschluss (§§ 13, 13a, 18, 20, 21 FHG)

Fassung: RIS, Fachhochschulgesetz (Gesetzesnummer `10009895`), gelesen am 25. Dezember 2026: § 13 (`NOR40261609`, gültig ab 1. Juli 2024),
§ 13a (`NOR40237282`, gültig ab 1. Oktober 2021),
§ 18 (`NOR40225393`), § 20 (`NOR40261610`), § 21 (`NOR40129985`). Frühere Fassungen: § 13 am 30. Juni 2024 (`NOR40225390`), § 18 am
31. Dezember 2020 (`NOR40129982`), § 20 am 30. Juni 2024 (`NOR40129984`).

* **§ 13 Abs 2 FHG:** „Studierende haben das Recht auf eine abweichende Prüfungsmethode, wenn eine Behinderung nachgewiesen wird, die die
  Ablegung der Prüfung in der vorgeschriebenen Methode unmöglich macht und der Inhalt und die Anforderungen der Prüfung durch eine abweichende
  Methode nicht beeinträchtigt werden.“
* **§ 13 Abs 3 FHG:** „Prüfungstermine sind jedenfalls für das Ende und für den Anfang jeden Semesters anzusetzen.“
* **§ 13 Abs 4 FHG:** „Die konkreten Prüfungsmodalitäten (Inhalte, Methoden, Beurteilungskriterien und Beurteilungsmaßstäbe) und
  Wiederholungsmöglichkeiten je Lehrveranstaltung sind den Studierenden in geeigneter Weise spätestens zu Beginn jeder Lehrveranstaltung
  bekannt zu geben.“
* **§ 13 Abs 5 FHG:** „Das nicht ausreichend begründete Nicht-Antreten zu einem Prüfungstermin bei Lehrveranstaltungen mit abschließendem
  Charakter führt zum Verlust einer Prüfungsantrittsmöglichkeit.“
* **§ 13 Abs 6 Satz 3 FHG:** „Vom Recht auf Vervielfältigung und einer Einsichtnahme mit Mitteln der elektronischen Kommunikation
  ausgenommen sind geschlossene Fragen, insbesondere Multiple Choice-Fragen sowie Fragen von strukturierten mündlichen Prüfungen“. In der
  Fassung bis 30. Juni 2024 (`NOR40225390`): „Vom Recht auf Vervielfältigung ausgenommen sind geschlossene Fragen, insbesondere Multiple
  Choice-Fragen, inklusive der jeweiligen Antwortmöglichkeiten.“
* **§ 13a Z 1 und 3 FHG** (Prüfungen mit Mitteln der elektronischen Kommunikation): „Bekanntgabe der Standards vor dem Beginn des
  Semesters, die die technischen Geräte der Studierenden erfüllen müssen“ und „Bei technischen Problemen, die ohne Verschulden der oder des
  Studierenden auftreten, ist die Prüfung abzubrechen und nicht auf die zulässige Zahl der Prüfungsantritte anzurechnen.“
* **§ 18 Abs 2 FHG:** „Ergibt die Summe der Leistungsbeurteilungen im Rahmen von Lehrveranstaltungen mit immanentem Prüfungscharakter eine
  negative Beurteilung, so ist den Studierenden eine angemessene Nachfrist zur Erbringung der geforderten Leistungsnachweise (1. Wiederholung)
  einzuräumen. Eine erneute negative Beurteilung dieser Leistungen bewirkt eine Erbringung der geforderten Leistungsnachweise im Rahmen einer
  kommissionellen Prüfung (2. Wiederholung).“
* **§ 18 Abs 5 FHG:** „Für Studierende, die wegen der negativen Beurteilung bei der letzten zulässigen Wiederholung einer Prüfung vom
  Studiengang ausgeschlossen wurden, ist eine neuerliche Aufnahme in den selben Studiengang nicht möglich.“
* **§ 20 Satz 2 FHG:** „Die Prüfung, deren Beurteilung für ungültig erklärt wurde, ist auf die Gesamtzahl der Wiederholungen anzurechnen.“
* **§ 21 Satz 5 FHG:** „Der Antritt zu der Prüfung, die aufgehoben wurde, ist auf die zulässige Zahl der Prüfungsantritte nicht anzurechnen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Geltungsbeginn

Fachhochschul-Diplomstudiengänge, die bis 31. Dezember 2021 nach der früheren Fassung abzuschließen waren (§ 27 Abs 17 FHG), sind
nicht erfasst; die Antworten setzen einen Bachelor- oder Masterstudiengang voraus.

Die Zählung (`weitererAntritt`) gilt im Modell ab dem 1. März 2012 (BGBl. I Nr. 74/2011, § 26 Abs 6 FHG), davor `offen`.
`termineGenuegen`, `abweichendeMethode`, `immanent` und `neuaufnahme` haben keinen Stichtag (§ 13 Abs 2 und 3 lauten am 31. Dezember 2020
gleich; § 18 Abs 2 nannte damals „automatisch“ eine kommissionelle Prüfung, mit denselben Stufen). `modalitaetenRechtzeitig` rechnet ab
dem 1. Jänner 2021: davor hieß es „zu Beginn“ statt „spätestens zu Beginn“ (`NOR40201688`). § 13 Abs 6 Satz 3 rechnet ab dem 1. Jänner 2021; die Ausnahme für strukturierte mündliche Prüfungen und für die elektronische
Einsicht gibt es seit 1. Juli 2024 (BGBl. I Nr. 50/2024, § 26 Abs 16 FHG). § 20 Satz 1 nannte vor dem 1. Juli 2024 als Beispiel die
„Verwendung unerlaubter Hilfsmittel“; die Anrechnungsregel des Satzes 2 ist unverändert. § 13a gibt es seit 1. Oktober
2021 (BGBl. I Nr. 177/2021, § 26 Abs 13 FHG); für Prüfungen davor antwortet das Modell zum Abbruch `offen`. Sonderregeln zur
COVID-19-Pandemie für Prüfungen an Fachhochschulen (Studienjahre ab 2019/20) sind nicht gelesen und nicht abgebildet.

## Rechtsprechung

Abgefragt am 25. 12. 2026: `ris.py judikatur "FHG §13"`, `"FHG §20"` und `"FHStG §20"` bei VwGH, Justiz, VfGH und LVwG; `"FHStG §13"`,
`"FHG §13a"`, `"FHG §18"` und `"FHG §21"` bei VwGH und Justiz (ohne Treffer bei `FHG §18` in der Justiz und bei den übrigen dieser Abfragen); `"FHStG §18"` bei VwGH und Justiz. `FHStG §13` trifft nur die alte Akkreditierungsnorm (VwGH 2009/10/0223), `FHStG §18`
nur 4 Ob 93/19h (Studienjahr, siehe `FHG.Pruefungen`).

* **VwGH 27. 3. 2014, Ro 2014/10/0034** (`ECLI:AT:VWGH:2014:RO2014100034.J02`), Rechtssatz zu § 20 FHStG: »Ein "Recht auf Durchführung eines
  studienrechtlichen Verfahrens zur Ungültigerklärung der Diplomarbeit und Aberkennung des akademischen Grades", ist aus dieser Bestimmung
  nicht ableitbar.« Mit ‚dieser Bestimmung‘ ist § 126 StPO gemeint, nicht § 20 FHStG; das Modell macht
  daraus nichts.

## Befunde

* **Was einen Antritt verbraucht (`verbraucht`):** Negative und für ungültig erklärte Prüfungen ja, aufgehobene (§ 21) nein, unbegründetes
  Nicht-Antreten ja. Für Nicht-Antreten außerhalb von Lehrveranstaltungen mit abschließendem Charakter sagt Abs 5 nichts (`offen`).
* **Technischer Abbruch (`technik_beispiele`):** Ein unverschuldeter Abbruch einer elektronischen Prüfung seit 1. Oktober 2021 verbraucht
  nichts; bei Verschulden oder davor sagt das Gesetz nichts (`offen`). Die Geräte-Standards müssen **vor** Semesterbeginn bekannt sein
  (`standards_grenze`), die Modalitäten der Lehrveranstaltung spätestens zu deren Beginn.
* **Aufhebung und Ungültigerklärung (`aufgehoben_zaehlt_nie`, `ungueltig_wie_negativ`):** Wer eine Prüfung aufheben lässt, verliert nichts; wer
  sie erschlichen hat, verliert den Antritt wie bei einer negativen.
* **Offene Fälle (`weitererAntritt`):** Ist nur unklar, ob ein Nicht-Antreten begründet war, so bleibt die Frage offen, ob ein weiterer
  Antritt möglich ist, aber nur wenn es darauf ankommt (`offen_nur_wenn_es_darauf_ankommt`).
* **Immanente Lehrveranstaltungen (`immanent_passt_zu_abs1`):** Nachfrist und kommissionelle Prüfung sind dieselben zwei Wiederholungen wie bei
  Abs 1; danach öffnet Abs 2 keine Satzungsklausel (`nichtGeregelt`).

## Nicht modelliert

* Die Wiederholung des Studienjahres (§ 18 Abs 4, `FHG.Pruefungen`): Sie kann nach einer negativ beurteilten kommissionellen Prüfung weitere
  Antritte eröffnen; `weitererAntritt` rechnet nur die Wiederholungen der einzelnen Prüfung.
* Die Beurteilung, ob ein Nicht-Antreten „ausreichend begründet“ war und ob eine Behinderung die Methode unmöglich macht (Wertungen).
* „Ausreichende Zahl“ der Termine und „Zeitrahmen“ (§ 13 Abs 3); Abs 1 („zeitnah“), Abs 8 (Aufbewahrung nach § 53 UG).
* § 14 (Unterbrechung): Die Entscheidung über den Antrag ist Ermessen; dass während der Unterbrechung keine Prüfungen abgelegt werden, ist
  nicht eigens modelliert.
* § 20 Satz 1 (wann erschlichen): nur die Anrechnung. § 15 (Senat) steht in `FHG.Pruefungen`.
* Die Ausnahme des § 13 Abs 6 Satz 3 erfasst nur die Art der Frage; die Antwortmöglichkeiten sind nicht eigens modelliert.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 13, 13a, 18, 20, 21 FHG: abweichende Methode, Termine, Kopien, verbrauchte Antritte, Ausschluss | `aufgehoben_zaehlt_nie`, `ungueltig_wie_negativ`, `offen_nur_wenn_es_darauf_ankommt`, `immanent_passt_zu_abs1`

namespace AustrianLawLean.FHG.Antritte

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.WertungSchnittstelle (Monoton)
open AustrianLawLean.FHG.Pruefungen (antrittMoeglich antrittMoeglich_iff)

/-- § 13 Abs 2 FHG: Recht auf eine abweichende Prüfungsmethode: Behinderung nachgewiesen, vorgeschriebene Methode unmöglich, und Inhalt und
    Anforderungen bleiben unberührt. `unbeeintraechtigt` und `unmoeglich` sind Wertungen. -/
def abweichendeMethode (behinderungNachgewiesen : Bool) (unmoeglich unbeeintraechtigt : Wertung) : Wertung :=
  (Wertung.ofBool behinderungNachgewiesen).und (unmoeglich.und unbeeintraechtigt)

/-- Alle drei Voraussetzungen sind nötig; offene bleiben offen, außer eine andere fehlt fest. -/
theorem abweichende_methode_beispiele :
    abweichendeMethode true .ja .ja = .ja ∧ abweichendeMethode false .ja .ja = .nein ∧ abweichendeMethode true .nein .offen = .nein ∧
    abweichendeMethode true .ja .nein = .nein ∧ abweichendeMethode true .offen .ja = .offen := by decide

/-- Wird eine der beiden Wertungen entschieden, verfeinert sich das Ergebnis. -/
theorem abweichende_methode_monoton (n : Bool) (u b : Wertung) :
    Monoton (abweichendeMethode n u) ∧ Monoton (fun x => abweichendeMethode n x b) := by
  constructor
  · intro x y h
    rcases h with rfl | rfl
    · cases n <;> cases u <;> cases y <;> first | exact Or.inl rfl | exact Or.inr rfl
    · exact Or.inr rfl
  · intro x y h
    rcases h with rfl | rfl
    · cases n <;> cases b <;> cases y <;> first | exact Or.inl rfl | exact Or.inr rfl
    · exact Or.inr rfl

/-- § 13 Abs 3 letzter Satz FHG: Genügen die angesetzten Termine für ein Semester? Ohne Termin für den Anfang oder für das Ende nein; mit beiden
    bleibt die „ausreichende Zahl“ offen. -/
def termineGenuegen (amAnfang amEnde : Bool) : Wertung := if amAnfang && amEnde then .offen else .nein

/-- Beide Termine sind nötig. -/
theorem fhg_termine_beispiele :
    termineGenuegen true false = .nein ∧ termineGenuegen false true = .nein ∧ termineGenuegen true true = .offen := by decide

/-- § 13 Abs 4 FHG: Sind die Prüfungsmodalitäten „spätestens zu Beginn“ der Lehrveranstaltung bekannt gegeben? `none` für
    Lehrveranstaltungen, die vor dem 1. Jänner 2021 beginnen. -/
def modalitaetenRechtzeitig (bekanntgabe lvBeginn : Datum) : Option Bool :=
  if lvBeginn.lt ⟨2021, 1, 1⟩ then none else some (bekanntgabe.le lvBeginn)

/-- Grenze beidseitig: am Beginntag rechtzeitig, am Tag danach nicht; vor 2021 nicht modelliert. -/
theorem modalitaeten_grenze :
    modalitaetenRechtzeitig ⟨2026, 10, 1⟩ ⟨2026, 10, 1⟩ = some true ∧
    modalitaetenRechtzeitig ⟨2026, 10, 2⟩ ⟨2026, 10, 1⟩ = some false ∧
    modalitaetenRechtzeitig ⟨2020, 9, 1⟩ ⟨2020, 10, 1⟩ = none := by decide

/-- § 13a Z 1 FHG: Sind die Standards für die Geräte „vor dem Beginn des Semesters“ bekannt gegeben? `none` für Semester, die vor dem
    1. Oktober 2021 beginnen (§ 13a gab es noch nicht). -/
def standardsRechtzeitig (bekanntgabe semesterBeginn : Datum) : Option Bool :=
  if semesterBeginn.lt ⟨2021, 10, 1⟩ then none else some (bekanntgabe.lt semesterBeginn)

/-- Grenze: am Tag davor rechtzeitig, am Beginntag nicht mehr; vor dem 1. Oktober 2021 keine Regel. -/
theorem standards_grenze :
    standardsRechtzeitig ⟨2026, 9, 30⟩ ⟨2026, 10, 1⟩ = some true ∧ standardsRechtzeitig ⟨2026, 10, 1⟩ ⟨2026, 10, 1⟩ = some false ∧
    standardsRechtzeitig ⟨2021, 1, 1⟩ ⟨2021, 3, 1⟩ = none := by decide

/-- Art einer Prüfungsfrage. -/
inductive Frageart where
  | geschlossen
  | strukturiertMuendlich
  | sonstige
  deriving DecidableEq, Repr

/-- Beginn der Fassung BGBl. I Nr. 77/2020. -/
def abJaenner2021 : Datum := ⟨2021, 1, 1⟩

/-- Beginn der Fassung BGBl. I Nr. 50/2024. -/
def abJuli2024 : Datum := ⟨2024, 7, 1⟩

/-- § 13 Abs 6 FHG: Besteht ein **Recht** auf eine Kopie dieser Frage samt Antwortmöglichkeiten? Das Recht setzt die rechtzeitig (binnen sechs
    Monaten, `FHG.Pruefungen.einsichtRechtzeitig`) verlangte Einsicht voraus und besteht bei geschlossenen Fragen nicht (ab 2021), bei
    strukturierten mündlichen Fragen seit 1. Juli 2024 nicht mehr; davor nennt der Text diese nicht, und ob sie „geschlossen“ sind, ist offen.
    `nein` heißt „kein Anspruch“, nicht „verboten“. -/
def kopierRecht (art : Frageart) (einsichtRechtzeitigVerlangt : Bool) (stichtag : Datum) : Wertung :=
  if stichtag.lt abJaenner2021 then .offen
  else if !einsichtRechtzeitigVerlangt then .nein
  else match art with
    | .geschlossen => .nein
    | .strukturiertMuendlich => if stichtag.lt abJuli2024 then .offen else .nein
    | .sonstige => .ja

/-- Seit 1. Juli 2024 ist auch die elektronische Einsicht für diese Fragen ausgenommen (Satz 3). -/
def elektronischeEinsichtAusgenommenFestgestellt (art : Frageart) (stichtag : Datum) : Bool :=
  art != .sonstige && abJuli2024.le stichtag

/-- Die Ausnahmen und der Fassungswechsel am 1. Juli 2024. -/
theorem kopie_beispiele :
    kopierRecht .geschlossen true ⟨2026, 1, 1⟩ = .nein ∧ kopierRecht .sonstige true ⟨2026, 1, 1⟩ = .ja ∧
    kopierRecht .sonstige false ⟨2026, 1, 1⟩ = .nein ∧
    kopierRecht .strukturiertMuendlich true ⟨2024, 6, 30⟩ = .offen ∧ kopierRecht .strukturiertMuendlich true ⟨2024, 7, 1⟩ = .nein ∧
    kopierRecht .sonstige true ⟨2020, 12, 31⟩ = .offen ∧
    elektronischeEinsichtAusgenommenFestgestellt .geschlossen ⟨2024, 6, 30⟩ = false ∧
    elektronischeEinsichtAusgenommenFestgestellt .geschlossen ⟨2024, 7, 1⟩ = true ∧
    elektronischeEinsichtAusgenommenFestgestellt .sonstige ⟨2026, 1, 1⟩ = false := by decide

/-- Ein Vorgang zu einer Prüfung. -/
inductive Vorgang where
  /-- Negativ beurteilte Prüfung. -/
  | negativ
  /-- Beurteilung nach § 20 für ungültig erklärt. -/
  | ungueltigErklaert
  /-- Prüfung nach § 21 aufgehoben. -/
  | aufgehoben
  /-- Nicht angetreten; `lvAbschliessend`: Lehrveranstaltung mit abschließendem Charakter. -/
  | nichtAngetreten (lvAbschliessend : Bool) (ausreichendBegruendet : Wertung)
  /-- Elektronische Prüfung am Tag `am` wegen technischer Probleme abgebrochen (§ 13a Z 3). -/
  | technischAbgebrochen (ohneVerschulden : Wertung) (am : Datum)
  deriving DecidableEq, Repr

/-- Beginn des § 13a (BGBl. I Nr. 177/2021). -/
def abOktober2021 : Datum := ⟨2021, 10, 1⟩

/-- Verbraucht der Vorgang eine Antrittsmöglichkeit? (§ 13 Abs 5, § 13a Z 3, § 20 Satz 2, § 21 Satz 5.) -/
def verbraucht : Vorgang → Wertung
  | .negativ => .ja
  | .ungueltigErklaert => .ja
  | .aufgehoben => .nein
  | .nichtAngetreten true b => b.nicht
  | .nichtAngetreten false _ => .offen
  | .technischAbgebrochen o am => if o = .ja ∧ abOktober2021.le am = true then .nein else .offen

/-- Mindestens so viele Antritte sind verbraucht (nur feststehende). -/
def mindestens (l : List Vorgang) : Nat := l.countP (fun v => verbraucht v == .ja)

/-- Höchstens so viele (alle außer den feststehend nicht verbrauchten). -/
def hoechstens (l : List Vorgang) : Nat := l.countP (fun v => verbraucht v != .nein)

/-- Beginn der Zählung im Modell (BGBl. I Nr. 74/2011). -/
def abMaerz2012 : Datum := ⟨2012, 3, 1⟩

/-- § 18 Abs 1 und 3, § 13 Abs 5, §§ 20, 21 FHG: Ist nach den Vorgängen `l` (alle zu derselben Prüfung) ein weiterer Antritt möglich?
    `z` sind die zusätzlichen Wiederholungen der Satzung. `offen`, wenn die offenen Vorgänge darüber entscheiden. `nein` heißt: keine
    weitere Wiederholung dieser Prüfung nach Abs 1 und 3. Das Recht, einmalig das Studienjahr zu wiederholen (Abs 4, in
    `FHG.Pruefungen`), steht daneben und ist hier nicht mitgerechnet. -/
def weitererAntritt (l : List Vorgang) (z : Nat) (stichtag : Datum) : Wertung :=
  if stichtag.lt abMaerz2012 then .offen
  else if antrittMoeglich (hoechstens l) z then .ja
  else if antrittMoeglich (mindestens l) z then .offen
  else .nein

/-- Aufgehobene Antritte zählen nie (§ 21 Satz 5). -/
theorem aufgehoben_zaehlt_nie (l : List Vorgang) (z : Nat) (t : Datum) :
    weitererAntritt (.aufgehoben :: l) z t = weitererAntritt l z t := by
  have h1 : mindestens (.aufgehoben :: l) = mindestens (l) := by simp [mindestens, verbraucht]
  have h2 : hoechstens (.aufgehoben :: l) = hoechstens (l) := by simp [hoechstens, verbraucht]
  unfold weitererAntritt
  rw [h1, h2]

example : weitererAntritt [.aufgehoben, .negativ, .negativ] 0 ⟨2026, 1, 1⟩ = .ja := by
  rw [aufgehoben_zaehlt_nie]; decide

/-- Eine für ungültig erklärte Prüfung zählt wie eine negative (§ 20 Satz 2). -/
theorem ungueltig_wie_negativ (l : List Vorgang) (z : Nat) (t : Datum) :
    weitererAntritt (.ungueltigErklaert :: l) z t = weitererAntritt (.negativ :: l) z t := by
  have h1 : mindestens (.ungueltigErklaert :: l) = mindestens (.negativ :: l) := by simp [mindestens, verbraucht]
  have h2 : hoechstens (.ungueltigErklaert :: l) = hoechstens (.negativ :: l) := by simp [hoechstens, verbraucht]
  unfold weitererAntritt
  rw [h1, h2]

example : weitererAntritt [.ungueltigErklaert, .negativ, .negativ] 0 ⟨2026, 1, 1⟩ = .nein := by
  rw [ungueltig_wie_negativ]; decide

/-- Jeder Ausgang: drei negative erschöpfen ohne Satzung, mit einer Zusatzmöglichkeit nicht; offen, wenn die Begründung entscheidet. -/
theorem fhg_antritt_beispiele :
    weitererAntritt [.negativ, .negativ] 0 ⟨2026, 1, 1⟩ = .ja ∧
    weitererAntritt [.negativ, .negativ, .negativ] 0 ⟨2026, 1, 1⟩ = .nein ∧
    weitererAntritt [.negativ, .negativ, .negativ] 1 ⟨2026, 1, 1⟩ = .ja ∧
    weitererAntritt [.negativ, .negativ, .nichtAngetreten true .nein] 0 ⟨2026, 1, 1⟩ = .nein ∧
    weitererAntritt [.negativ, .negativ, .nichtAngetreten true .ja] 0 ⟨2026, 1, 1⟩ = .ja ∧
    weitererAntritt [.negativ, .negativ, .nichtAngetreten true .offen] 0 ⟨2026, 1, 1⟩ = .offen ∧
    weitererAntritt [.negativ, .negativ, .nichtAngetreten false .nein] 0 ⟨2026, 1, 1⟩ = .offen ∧
    weitererAntritt [.negativ] 0 ⟨2012, 2, 29⟩ = .offen := by decide

/-- Zählt der Stichtag zum Modell und entscheidet schon das Höchstmaß für oder das Mindestmaß gegen den Antritt, ist die Antwort nie
    offen: Offen ist sie nur, wenn die offenen Vorgänge darüber entscheiden. -/
theorem offen_nur_wenn_es_darauf_ankommt (l : List Vorgang) (z : Nat) (t : Datum) (ht : t.lt abMaerz2012 = false) :
    weitererAntritt l z t = .offen ↔ mindestens l ≤ 2 + z ∧ 2 + z < hoechstens l := by
  unfold weitererAntritt
  by_cases h1 : antrittMoeglich (hoechstens l) z = true
  · have := (antrittMoeglich_iff _ _).1 h1
    simp [ht, h1]; omega
  · have h1' : 2 + z < hoechstens l := by
      have := mt (antrittMoeglich_iff (hoechstens l) z).2 h1; omega
    by_cases h2 : antrittMoeglich (mindestens l) z = true
    · have := (antrittMoeglich_iff _ _).1 h2
      simp [ht, h1, h2]; omega
    · have h2' : ¬ mindestens l ≤ 2 + z := mt (antrittMoeglich_iff (mindestens l) z).2 h2
      simp [ht, h1, h2]; omega

example : weitererAntritt [.negativ, .negativ, .nichtAngetreten true .offen] 0 ⟨2026, 1, 1⟩ = .offen :=
  (offen_nur_wenn_es_darauf_ankommt _ _ _ (by decide)).2 (by decide)

/-- Unverschuldeter Abbruch seit 1. Oktober 2021 verbraucht nichts; davor und bei Verschulden offen. -/
theorem technik_beispiele :
    verbraucht (.technischAbgebrochen .ja ⟨2021, 10, 1⟩) = .nein ∧ verbraucht (.technischAbgebrochen .ja ⟨2021, 9, 30⟩) = .offen ∧
    verbraucht (.technischAbgebrochen .nein ⟨2026, 1, 1⟩) = .offen ∧
    weitererAntritt [.negativ, .negativ, .technischAbgebrochen .ja ⟨2026, 1, 15⟩] 0 ⟨2026, 1, 15⟩ = .ja := by decide

/-- Stufe bei Lehrveranstaltungen mit immanentem Prüfungscharakter. -/
inductive Immanent where
  | laufendeBeurteilung
  | nachfrist
  | kommissionellePruefung
  | nichtGeregelt
  deriving DecidableEq, Repr

/-- § 18 Abs 2 FHG: Was folgt auf `negativ` negative Beurteilungen? -/
def immanent (negativ : Nat) : Immanent :=
  match negativ with
  | 0 => .laufendeBeurteilung
  | 1 => .nachfrist
  | 2 => .kommissionellePruefung
  | _ => .nichtGeregelt

/-- Ohne Satzungsklausel reichen beide Zählungen gleich weit: Abs 2 kennt eine Stufe genau dann, wenn nach Abs 1 ein Antritt möglich ist. -/
theorem immanent_passt_zu_abs1 (n : Nat) : immanent n ≠ .nichtGeregelt ↔ antrittMoeglich n 0 = true := by
  rw [antrittMoeglich_iff]
  match n with
  | 0 | 1 | 2 => simp [immanent]
  | k + 3 => simp [immanent]

example : immanent 2 = .kommissionellePruefung ∧ immanent 3 = .nichtGeregelt := by decide

/-- § 18 Abs 5 FHG: Ist eine neuerliche Aufnahme möglich? Nach Ausschluss wegen der letzten Wiederholung ist sie **in denselben** Studiengang
    nicht möglich; sonst sagt Abs 5 nichts (`offen`). -/
def neuaufnahme (ausgeschlossenWegenLetzterWiederholung selberStudiengang : Bool) : Wertung :=
  if ausgeschlossenWegenLetzterWiederholung && selberStudiengang then .nein else .offen

/-- Nur derselbe Studiengang ist versperrt. -/
theorem neuaufnahme_beispiele :
    neuaufnahme true true = .nein ∧ neuaufnahme true false = .offen ∧ neuaufnahme false true = .offen := by decide

end AustrianLawLean.FHG.Antritte
