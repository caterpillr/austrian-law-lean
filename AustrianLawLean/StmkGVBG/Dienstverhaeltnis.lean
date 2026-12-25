import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.GemVBG.Frist

/-!
# Gemeinde-Vertragsbedienstetengesetz Steiermark (GVBG 1962): Probezeit, Befristung, Kündigung, Kündigungsfristen

Keine Rechtsauskunft. Siehe README.

Quelle: RIS, Steiermärkisches Gemeinde-Vertragsbedienstetengesetz (GVBG, Gesetzesnummer 20001642), Gesamtfassung vom
21. Dezember 2026. Wortlaut mit Dokumentnummer (`LST…`) und Inkrafttreten der geltenden Fassung:

**§ 8 Abs 4 GVBG (LST40030905, in Kraft seit 16. Juni 2023; Auszug):** „Das Dienstverhältnis gilt nur dann als auf bestimmte
Zeit eingegangen, wenn es von Vornherein auf die Besorgung einer bestimmten, zeitlich begrenzten Arbeit, auf die Dauer einer
Vertretung von Vertragsbediensteten oder auf eine kalendermäßig bestimmte Zeit abstellt. Ein Dienstverhältnis, das auf
bestimmte Zeit eingegangen worden ist, kann auf bestimmte Zeit zweimal verlängert werden; diese Verlängerungen dürfen
insgesamt zwei Jahre nicht überschreiten. […] Ein Dienstverhältnis auf Probe kann nur für die Höchstdauer von drei Monaten
eingegangen werden. Für die Berechnung der Probezeit ist das Verhältnis der Probezeitdauer zur erwarteten Dauer des
Vertrags und die Art der Tätigkeit maßgeblich. Bei einer Vertragsverlängerung für dieselbe Funktion und dieselben Aufgaben
gilt für das Dienstverhältnis keine neue Probezeit.“

**§ 35 Abs 1 GVBG (LST40027538, in Kraft seit 14. Oktober 2020):** „Der Dienstgeber kann ein Dienstverhältnis, das
ununterbrochen 1 Jahr gedauert hat, nur schriftlich und mit Angabe des Grundes kündigen. An Stelle des einjährigen Zeitraumes
tritt ein solcher von 2 Jahren, wenn das Ausmaß der Wochenarbeitszeit weniger als die Hälfte der für einen vollbeschäftigten
Vertragsbediensteten vorgeschriebenen Arbeitszeit beträgt.“

**§ 36 Abs 1 GVBG (LST40027539, Ersterlassung LGBl. Nr. 160/1962, in der geltenden Fassung unverändert):**
„Die Kündigungsfrist beträgt für beide Teile nach einer Dauer des Dienstverhältnisses von weniger als 6 Monaten 1 Woche,
6 Monaten 2 Wochen, 1 Jahr 1 Monat, 2 Jahren 2 Monate, 5 Jahren 3 Monate, 10 Jahren 4 Monate, 15 Jahren 5 Monate.“
Abs 2: „Die Kündigungsfrist hat, wenn sie nach Wochen bemessen ist, mit dem Ablauf einer Kalenderwoche, wenn sie nach Monaten
bemessen ist, mit dem Ablauf eines Kalendermonates zu enden. Bei der Berechnung ist § 24 Abs. 10 sinngemäß anzuwenden.“

## Lesarten

* **Dauer in vollen Monaten (Lesart):** wie in den anderen Modulen der Gruppe. Für die Staffel und die Begründungsschwelle ist
  das exakt (ein angefangener Monat ändert dort nichts). Für die Höchstgrenze der Befristung („nicht überschreiten“) genügt das
  Abrunden nicht: Dort geht als Eingabe ein, ob über die vollen Monate hinaus Resttage laufen; genau 24 Monate sind zulässig,
  24 Monate und Resttage unzulässig (`hoechstdauerEingehalten`). Das ist der Wortlaut der Höchstgrenze und keine offene Lesart.
* **Zwei verschiedene Dauern (Lesart):** Die Staffel (§ 36 Abs 1) rechnet mit der Dauer inklusive der Zurechnung früherer
  Dienstzeiten nach § 24 Abs 10 (sinngemäß, Abs 2); die Begründungsschwelle (§ 35 Abs 1) spricht von „ununterbrochen“ und
  rechnet ohne Zurechnung. Das Modell führt zwei Eingaben: die zugerechnete Dauer für die Staffel, die ununterbrochene Dauer für
  die Schwelle. Die Zurechnung selbst ist nicht modelliert.
* **Probezeit bis zum letzten Tag (Lesart):** wie in SbgGVBG: die Probezeit gilt bis einschließlich ihres letzten Tages; bei der
  Klemmregel (Beginn an einem Tag, den der dritte Monat danach nicht hat) ist der geklemmte Tag offen (`stmk_probezeit_klemmregel`).
* **Teilzeit unter der Hälfte (Tatsache):** Ob die Wochenarbeitszeit weniger als die Hälfte der Vollzeit beträgt, ist eine
  Eingabe und keine Voreinstellung.
* **Keine Regelung vor einem Jahr (Ausgang ‚nicht geregelt‘):** § 35 Abs 1 ordnet die schriftliche Kündigung mit Grund erst ab
  dem Jahr an. Das Modell gibt deshalb ‚nicht geregelt‘ aus und nicht ‚mündlich ohne Grund zulässig‘.
* **Verweis in § 8 Abs 6 (nicht als Fehler gemeldet):** § 8 Abs 6 verweist auf „Abs. 2 erster bis dritter Satz“; die
  Befristungssätze stehen in Abs 4. Das Modell folgt dem Inhalt (Abs 4), nicht dem Verweis. Ob der Verweis ein Fehler des
  Textes oder ein Überbleibsel einer früheren Gliederung ist, ist nicht geklärt; er ist nicht als Fehler gemeldet.

## Rechtsprechung

Abgefragt im RIS (Stand 21. Dezember 2026): Suchbegriff ‚Gemeinde-Vertragsbedienstetengesetz Kündigung‘ (Justiz, VwGH, LVwG):
allgemeine Justiz-Rechtssätze (siehe Modul SbgGVBG). Ein Beisatz betrifft das Steiermärkische Gesetz (Vertrauensunwürdigkeit);
er ist nicht als Rechtssatz zu den hier modellierten Bestimmungen verwendet. Abfragen nach ‚Steiermärkisches
Gemeinde-Vertragsbedienstetengesetz‘ und ‚GVBG Steiermark Kündigung‘ ergaben keine Entscheidung zu § 35 oder § 36 GVBG; Lvwg
Steiermark: keine Treffer. Das Modul stützt sich auf den Wortlaut. Nachtrag (25. Dezember 2026, Entscheidungstexte): OGH
30. 6. 2022, 9ObA47/22k (außerordentliche Revision zurückgewiesen) nennt die Wochenfrist des § 36 Abs 1 bei der Frage, ob eine
in einem befristeten Dienstverhältnis vereinbarte Kündigungsmöglichkeit zulässig ist.

## Befunde

* **Gleiche Staffel wie Salzburg und Tirol (`stmk_frist_monoton`, `stmk_frist_grenzen`):** Die Kündigungsfrist ist mit der
  Dauer monoton; die Grenzen stimmen mit dem Wortlaut überein. Die Übereinstimmung der Staffel mit den beiden anderen Gesetzen ist eine
  Entfaltung der Abschriften (`AustrianLawLean.GemVBG.Vergleich`).
* **Begründung nach einem Jahr, bei Teilzeit unter der Hälfte nach zwei Jahren (`stmk_begruendung_grenze`,
  `stmk_teilzeit_grenze`):** Der Schwellenwert hängt an der Wochenarbeitszeit, nicht nur an der Dauer.
* **Probezeit drei Monate und Befristung (`stmk_probezeit_grenze`, `stmk_befristung_grenze`):** Die Regel des § 8 Abs 4 zur
  Höchstdauer (`probezeitEingehalten`) und zur zweimaligen Verlängerung (`befristungVerlaengerung`) ist abgebildet; die Sätze zur Verhältnismäßigkeit der
  Probezeit und zur fehlenden neuen Probezeit sind nicht modelliert (siehe unten).

## Nicht modelliert

* § 8 Abs 1 bis 3 und Abs 5 (Dienstvertrag als Inhalt, Gültigkeit): nicht modelliert; § 8 Abs 1 Z 5 verlangt bei Probezeit die
  Dauer und die Bedingungen im Vertrag.
* § 8 Abs 4 Satz 1 (Begriff der Befristung) und Satz 3 (zweite Karenzvertretung) und Satz 5 (Verhältnis der Probezeit zur erwarteten Dauer und zur Tätigkeit) sowie
  Satz 6 (keine neue Probezeit bei Verlängerung für dieselbe Funktion): nicht modelliert; Satz 3 ist als Ausnahme-Eingabe
  Eingabe abgebildet, die Sätze 5 und 6 nicht.
* § 8 Abs 6 (Rechtsfolge der Fortsetzung über die Zeiträume hinaus): nicht modelliert.
* § 35 Abs 2 (Gründe der Kündigung) und Abs 3 (Kündigungsbeschränkungen bei Mutterschaft): nicht modelliert.
* § 36 Abs 2 (Endtermin der Frist) steht in `StmkGVBG.Ende`; die Zurechnung früherer Dienstzeiten nach § 24 Abs 10 und
  § 36 Abs 3 (Freizeit von mindestens acht Wochenstunden während der Frist) sind nicht modelliert.
* § 33 Abs 2 (Dienstverhältnis auf Probe jederzeit lösbar) und Abs 3 (Kündigung entgegen § 35 rechtsunwirksam): nicht modelliert.
* § 37 (vorzeitige Auflösung): nicht modelliert.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 8 Abs 4, 35 Abs 1, 36 Abs 1 GVBG (Steiermark) | `stmk_frist_monoton`, `stmk_begruendung_grenze`, `stmk_befristung_grenze`

namespace AustrianLawLean.StmkGVBG.Dienstverhaeltnis

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.GemVBG

/-- § 36 Abs 1 GVBG: Kündigungsfrist nach der zugerechneten Dauer des Dienstverhältnisses in vollen Monaten (inklusive der
Zurechnung nach § 24 Abs 10, die nicht modelliert ist). Staffel: weniger als 6 Monate 1 Woche; 6 Monate 2 Wochen; 1 Jahr 1 Monat;
2 Jahre 2 Monate; 5 Jahre 3 Monate; 10 Jahre 4 Monate; 15 Jahre 5 Monate. Den Endtermin der Frist (Abs 2) rechnet `StmkGVBG.Ende`; die Freizeit
während der Frist (Abs 3) ist nicht modelliert. -/
def kuendigungsfrist (zugerechneteMonate : Nat) : Frist :=
  if zugerechneteMonate < 6 then .wochen 1
  else if zugerechneteMonate < 12 then .wochen 2
  else if zugerechneteMonate < 24 then .monate 1
  else if zugerechneteMonate < 60 then .monate 2
  else if zugerechneteMonate < 120 then .monate 3
  else if zugerechneteMonate < 180 then .monate 4
  else .monate 5

/-- Ausgang der Begründungspflicht nach § 35 Abs 1 GVBG. -/
inductive Begruendung where
  /-- Schriftlich und mit Angabe des Grundes. -/
  | schriftlichMitGrund
  /-- Der Text ordnet vor der Schwelle keine Schriftform und keine Begründung an. -/
  | nichtGeregelt
  deriving DecidableEq, Repr

/-- § 35 Abs 1 GVBG: Schwelle ein Jahr, bei weniger als der halben Vollzeit zwei Jahre (ununterbrochene Dauer in vollen Monaten,
ohne Zurechnung früherer Dienstzeiten; die Teilzeit ist eine Eingabe). Gilt für die Kündigung durch den Dienstgeber. -/
def begruendungStmk (ununterbrocheneMonate : Nat) (teilzeitUnterHaelfte : Bool) : Begruendung :=
  let schwelle := if teilzeitUnterHaelfte then 24 else 12
  if schwelle ≤ ununterbrocheneMonate then .schriftlichMitGrund else .nichtGeregelt

/-- § 8 Abs 4 Satz 4 GVBG: Probezeit höchstens drei Monate. Vorbedingung: der Beginn liegt nicht nach dem letzten Tag; ein Ende vor
dem Beginn ist nicht gemeint (das Modell gibt dafür ja aus). Ja, wenn der letzte Tag vor dem Datum drei Monate nach dem Beginn liegt
(`Datum.plusMonate`, Lesart); der geklemmte Tag bei fehlendem Monatstag ist offen (offene Zählweise wie in
`AustrianLawLean.SbgGVBG.Dienstverhaeltnis.probezeitHoechstdauerEingehalten`); später nein. -/
def probezeitEingehalten (beginn ende : Datum) : Wertung :=
  let grenze := Datum.plusMonate beginn 3
  if Datum.lt ende grenze then .ja
  else if ende = grenze ∧ grenze.tag < beginn.tag then .offen
  else .nein

/-- § 8 Abs 4 GVBG: Befristung, zwei Verlängerungen, insgesamt höchstens zwei Jahre (24 Monate). Die Gesamtdauer der Verlängerungen
geht in vollen Monaten ein, dazu die Eingabe, ob darüber hinaus Resttage laufen: ‚nicht überschreiten‘ heißt, dass 24 Monate und
Resttage unzulässig sind (`hoechstdauerEingehalten`). Die Karenzfälle des Abs 4 Satz 3 sind Tatsachen, gehen als Eingabe ein und
ergeben den Ausgang Ausnahme nicht modelliert. -/
def befristungVerlaengerung (ausnahme : Bool) (anzahlVerlaengerungen dauerVerlaengerungenMonate : Nat) (resttage : Bool) :
    BefristungAusgang :=
  if ausnahme then .ausnahmeNichtModelliert
  else if anzahlVerlaengerungen ≤ 2 ∧ hoechstdauerEingehalten 24 dauerVerlaengerungenMonate resttage = true then .zulaessig
  else .unzulaessig

/-- Die Staffel wird mit der Dauer nie kürzer (Ordnungsschlüssel `Frist.schluessel`). -/
theorem stmk_frist_monoton (a b : Nat) (h : a ≤ b) :
    (kuendigungsfrist a).schluessel ≤ (kuendigungsfrist b).schluessel := by
  unfold kuendigungsfrist
  repeat' (first | split)
  all_goals (simp only [Frist.schluessel] <;> omega)

/-- Grenze beidseitig (§ 36 Abs 1): im 5. Monat 1 Woche, im 6. 2 Wochen; im 11. 2 Wochen, im 12. 1 Monat; im 23. 1 Monat,
im 24. 2 Monate. -/
theorem stmk_frist_grenzen :
    kuendigungsfrist 5 = .wochen 1 ∧ kuendigungsfrist 6 = .wochen 2 ∧
    kuendigungsfrist 11 = .wochen 2 ∧ kuendigungsfrist 12 = .monate 1 ∧
    kuendigungsfrist 23 = .monate 1 ∧ kuendigungsfrist 24 = .monate 2 := by
  decide

/-- Grenze beidseitig (§ 35 Abs 1): vollbeschäftigt im 11. Monat nicht geregelt, im 12. schriftlich mit Grund. -/
theorem stmk_begruendung_grenze :
    begruendungStmk 11 false = .nichtGeregelt ∧ begruendungStmk 12 false = .schriftlichMitGrund := by
  decide

/-- Grenze beidseitig (§ 35 Abs 1, zweite Hälfte): bei Teilzeit unter der Hälfte im 23. Monat nicht geregelt, im 24. schriftlich mit
Grund. -/
theorem stmk_teilzeit_grenze :
    begruendungStmk 23 true = .nichtGeregelt ∧ begruendungStmk 24 true = .schriftlichMitGrund := by
  decide

/-- Grenze beidseitig (§ 8 Abs 4): zwei Verlängerungen mit zusammen genau 24 Monaten zulässig, 24 Monate und Resttage nicht, 23 Monate
und Resttage noch, 25 Monate nicht, eine dritte nicht. -/
theorem stmk_befristung_grenze :
    befristungVerlaengerung false 2 24 false = .zulaessig ∧ befristungVerlaengerung false 2 24 true = .unzulaessig ∧
    befristungVerlaengerung false 2 23 true = .zulaessig ∧ befristungVerlaengerung false 2 25 false = .unzulaessig ∧
    befristungVerlaengerung false 3 0 false = .unzulaessig := by
  decide

/-- Grenze beidseitig (§ 8 Abs 4): Beginn am 1. Jänner 2027: letzter zulässiger Tag der Probezeit ist der 31. März 2027, am
1. April nicht mehr. -/
theorem stmk_probezeit_grenze :
    probezeitEingehalten ⟨2027, 1, 1⟩ ⟨2027, 3, 31⟩ = .ja ∧
    probezeitEingehalten ⟨2027, 1, 1⟩ ⟨2027, 4, 1⟩ = .nein := by
  decide

/-- Klemmregel (offene Zählweise): Beginn am 31. Jänner 2027, drei Monate danach ist (geklemmt) der 30. April; der 29. April hält
die Höchstdauer ein, der 30. April ist offen, der 1. Mai nicht. -/
theorem stmk_probezeit_klemmregel :
    probezeitEingehalten ⟨2027, 1, 31⟩ ⟨2027, 4, 29⟩ = .ja ∧
    probezeitEingehalten ⟨2027, 1, 31⟩ ⟨2027, 4, 30⟩ = .offen ∧
    probezeitEingehalten ⟨2027, 1, 31⟩ ⟨2027, 5, 1⟩ = .nein := by
  decide

/-- Beispiel (Nicht-Leerheit): Kündigung nach 30 Monaten, Frist 2 Monate, schriftlich mit Grund. -/
example : kuendigungsfrist 30 = .monate 2 ∧ begruendungStmk 30 false = .schriftlichMitGrund := by decide

end AustrianLawLean.StmkGVBG.Dienstverhaeltnis
