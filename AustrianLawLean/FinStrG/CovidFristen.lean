import AustrianLawLean.BAO.Fristen
import AustrianLawLean.Grundlagen.Wertung

/-!
# Fristen und Verhandlungen in der Pandemie (§ 265a FinStrG)

Fassung: RIS, geltende Fassung am 24. Dezember 2026, CC BY 4.0. § 265a `NOR40246355` (seit 20. Juli 2022). Früher: `NOR40221604` (22. März bis 4. April 2020), `NOR40222314` (bis 24. Juli 2020), `NOR40225607` (bis 7. Jänner 2021), `NOR40230784` (bis 25. März 2021), `NOR40231559` (bis 30. Dezember 2021), `NOR40240463` (bis 19. Juli 2022). Die Fristen selbst: § 56b `NOR40205299`, § 145 `NOR40144927`, § 150 `NOR40144929`, § 165 `NOR40144941`, § 167 `NOR40144943`. Bundesabgabenordnung: § 108 `NOR12043881`.

* **Abs 1:** Einspruch, Beschwerde, Anmeldung der Beschwerde, Wiederaufnahme, Wiedereinsetzung, Einwendungen gegen die Niederschrift: Die Frist „wird jeweils unterbrochen, wenn die Frist mit Ablauf des 16. März 2020 noch nicht abgelaufen war oder der Beginn des Fristenlaufs in die Zeit von 16. März 2020 bis zum Ablauf des 30. April 2020 fällt. Die genannten Fristen beginnen mit 1. Mai 2020 neu zu laufen.“
* **Abs 2 und 3:** Die Finanzstrafbehörde konnte ausnahmsweise aussprechen, dass eine Frist „nicht für die in Abs. 1 festgelegte Dauer unterbrochen wird“, und hatte dann „eine neue angemessene Frist festzusetzen“.
* **Abs 3a** (aufgehoben): „Unterbleibt bis 30. September 2020 eine mündliche Verhandlung“ vor dem Senat, konnte der Vorsitzende die Beratung „unter Verwendung geeigneter technischer Kommunikationsmittel veranlassen“ oder durch einen Umlaufbeschluss ersetzen, „wenn keines dieser Mitglieder widerspricht“.
* **Abs 4:** „Solange Maßnahmen zur Verhinderung der Verbreitung von COVID-19 aufrecht sind, längstens jedoch bis 30. Juni 2022“, durften Vernehmungen, Beweisaufnahmen und Verhandlungen über Ton- und Bildübertragung stattfinden (lit b, bis 25. März 2021 lit c).

## Rechtsprechung

Abfrage am 24. Dezember 2026 nach Norm, § 265a (Justiz/VwGH/VfGH): 0/0/0. Entscheidungen des Bundesfinanzgerichts (Findok) sind nicht abgefragt. Zu ähnlichen Regeln für andere Verfahren:

* **OGH 1 Ob 188/22m und 10 ObS 141/20p** (Zivilverfahren): Zu § 1 des 1. COVID-19-Justiz-Begleitgesetzes stellte BGBl. I Nr. 24/2020 klar, dass bei der Berechnung »der 1. Mai 2020 als Tag, in den der Zeitpunkt oder das Ereignis fällt« gilt. § 265a enthält diesen Satz nicht.

**Materialien** (Auslegungshilfe): Initiativantrag 1109/A BlgNR XXVII. GP: ‚soll die Bestimmung bis 31. März 2021 verlängert werden‘. Initiativantrag 1241/A: ‚bis 30. Juni 2021 verlängert und darüber hinaus allgemeiner gefasst‘. Initiativantrag 2080/A: ‚sollen diese bis 30. Juni 2022 neuerlich anzuwenden sein‘.

## Befunde

* **Die ganze Frist begann neu, nicht nur der Rest** (`covid_beschwerde_beispiele`): Wer das Erkenntnis am 17. Februar 2020 bekam, hatte statt bis 17. März bis 2. Juni 2020 Zeit.
* **Ein Tag entschied** (`covid_unterbrechung_grenztage`): Bei Zustellung am 14. oder 16. Februar 2020 endete die Monatsfrist am 16. März und war „mit Ablauf des 16. März 2020“ vorbei.
* **Zwei Lücken bei Verhandlungen per Video** (`covid_verhandlung_luecken`): Die Regel lief Ende 2020 und am 30. Juni 2021 aus und wurde erst am 8. Jänner und am 31. Dezember 2021 verlängert. Dazwischen galt nur das allgemeine Recht (§ 56b).

## Auslegung

* **Wie wird ab 1. Mai 2020 gezählt?** Lesart 1: Der 1. Mai ist der maßgebende Tag nach § 108 BAO, eine Woche endet am 8. Mai. So ordnen es die Gesetze für andere Verfahren ausdrücklich an. Lesart 2: Die Frist beginnt „mit 1. Mai“, der Tag zählt also schon mit, und die Woche endet am 7. Mai. Dazwischen ist `rechtzeitig` `offen`. Bei einem Monat kommen beide wegen des Pfingstwochenendes auf den 2. Juni.
* **Rückwirkung:** § 265a trat am 22. März 2020 in Kraft, für die Wiederaufnahme, die Wiedereinsetzung und die Einwendungen erst am 5. April. Der Text stellt trotzdem auf den 16. März ab. Das Modell wendet ihn so an, also auch auf Fristen, die in der Zwischenzeit abgelaufen wären (Lesart 1). Lesart 2, dass eine schon abgelaufene Frist nicht mehr unterbrochen werden kann, ist mit diesem Text schwer vereinbar.
* **Neue Frist nach Abs 2:** Hat die Behörde eine Frist gesetzt, zählt nur diese. Ob sie das durfte (Abs 3), prüft das Modell nicht.
* **Ob „Maßnahmen“ aufrecht waren** (Abs 4), ist Eingabe.

## Zeitlicher Bereich

* Die Fristregeln betreffen nur Fristen, die vor dem 1. Mai 2020 begonnen haben; für spätere rechnet `rechtzeitig` nach der gewöhnlichen Frist. Der Kalender gilt nur für das Jahr 2020.

## Nicht modelliert

* Abstand und Schutzmaßnahmen (Abs 4 lit a), die Einschränkungen für Vernehmungen bis 24. Juli 2020 (Abs 4 alt), die Verordnungsermächtigung (Abs 5, aufgehoben).
* Wann eine Wiederaufnahme, eine Wiedereinsetzung oder eine Beschwerde sonst zulässig ist (`Wiederaufnahme`, `Beschwerde`), der Beginn der Fristen im Einzelnen.
* Fristen vor den Gerichten und beim Verwaltungsgerichtshof: Für sie galten andere Gesetze.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 265a FinStrG (Unterbrechung der Fristen bis 30. April 2020, Verhandlung über Video bis 30. Juni 2022), § 108 BAO | `covid_unterbrechung_grenztage`, `covid_beschwerde_beispiele`, `covid_neue_fristen`, `covid_verhandlung_luecken`, `nach_april_2020_gewoehnlich`

namespace AustrianLawLean.FinStrG.CovidFristen

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- Freie Tage des Jahres 2020 nach § 108 Abs 3 BAO: gesetzliche Feiertage, Karfreitag (10. April) und 24. Dezember. -/
def kalender2020 : AVG.Fristen.Kalender where
  keineFeiertage := [AVG.Fristen.tagNr 2020 4 10, AVG.Fristen.tagNr 2020 12 24]
  freieTage := [AVG.Fristen.tagNr 2020 1 1, AVG.Fristen.tagNr 2020 1 6, AVG.Fristen.tagNr 2020 4 10, AVG.Fristen.tagNr 2020 4 13, AVG.Fristen.tagNr 2020 5 1, AVG.Fristen.tagNr 2020 5 21, AVG.Fristen.tagNr 2020 6 1, AVG.Fristen.tagNr 2020 6 11,
    AVG.Fristen.tagNr 2020 8 15, AVG.Fristen.tagNr 2020 10 26, AVG.Fristen.tagNr 2020 11 1, AVG.Fristen.tagNr 2020 12 8, AVG.Fristen.tagNr 2020 12 24, AVG.Fristen.tagNr 2020 12 25, AVG.Fristen.tagNr 2020 12 26]

/-- Die freien Tage als Datum. Ostersonntag war der 12. April 2020; der Karfreitag liegt zwei Tage davor, Ostermontag, Christi Himmelfahrt, Pfingstmontag und Fronleichnam liegen 1, 39, 50 und 60 Tage danach. -/
theorem kalender_2020_tage :
    let ostern := (⟨2020, 4, 12⟩ : Datum).toTag
    kalender2020.freieTage.map Datum.ofTag = [⟨2020, 1, 1⟩, ⟨2020, 1, 6⟩, Datum.ofTag (ostern - 2), Datum.ofTag (ostern + 1), ⟨2020, 5, 1⟩, Datum.ofTag (ostern + 39), Datum.ofTag (ostern + 50), Datum.ofTag (ostern + 60),
      ⟨2020, 8, 15⟩, ⟨2020, 10, 26⟩, ⟨2020, 11, 1⟩, ⟨2020, 12, 8⟩, ⟨2020, 12, 24⟩, ⟨2020, 12, 25⟩, ⟨2020, 12, 26⟩] ∧
    kalender2020.keineFeiertage.map Datum.ofTag = [Datum.ofTag (ostern - 2), ⟨2020, 12, 24⟩] := by
  decide +kernel

/-! ## Unterbrechung der Fristen (Abs 1) -/

/-- Die Fristen, die § 265a Abs 1 nennt. -/
inductive Frist where
  /-- Einspruch gegen die Strafverfügung (§ 145 Abs 1). -/
  | einspruch
  /-- Rechtsmittelfrist (§ 150 Abs 2). -/
  | beschwerde
  /-- Anmeldung der Beschwerde nach mündlicher Verkündung (§ 150 Abs 4). -/
  | anmeldung
  /-- Antrag auf Wiederaufnahme (§ 165 Abs 4). -/
  | wiederaufnahme
  /-- Antrag auf Wiedereinsetzung (§ 167 Abs 2). -/
  | wiedereinsetzung
  /-- Einwendungen gegen die Niederschrift einer Vernehmung per Ton- oder Bildübertragung (§ 56b Abs 3). -/
  | einwendungen
  deriving DecidableEq, Repr

/-- Dauer: ein Monat, eine Woche für die Anmeldung, drei Monate für die Wiederaufnahme, zwei Wochen für Einwendungen. -/
def Frist.dauer : Frist → BAO.Fristen.Frist
  | .einspruch | .beschwerde | .wiedereinsetzung => .monate 1
  | .anmeldung => .wochen 1
  | .wiederaufnahme => .monate 3
  | .einwendungen => .wochen 2

/-- Das gewöhnliche Ende der Frist; `beginn` ist der maßgebende Tag, etwa die Zustellung. -/
def gewoehnlichesEnde (f : Frist) (beginn : Datum) : Datum := Datum.ofTag (BAO.Fristen.fristEnde kalender2020 f.dauer beginn)

/-- § 265a Abs 1 Satz 1: Ist die Frist unterbrochen? Sie war mit Ablauf des 16. März 2020 noch offen, und sie begann nicht erst nach dem 30. April 2020. -/
def unterbrochen (f : Frist) (beginn : Datum) : Bool :=
  Datum.le beginn ⟨2020, 4, 30⟩ && Datum.lt ⟨2020, 3, 16⟩ (gewoehnlichesEnde f beginn)

/-- Grenztage: Zustellung bis 16. Februar 2020, dann endete die Monatsfrist spätestens am Montag, 16. März. Beginn am 30. April oder am 1. Mai. -/
theorem covid_unterbrechung_grenztage :
    unterbrochen .beschwerde ⟨2020, 2, 14⟩ = false ∧ unterbrochen .beschwerde ⟨2020, 2, 16⟩ = false ∧ unterbrochen .beschwerde ⟨2020, 2, 17⟩ = true ∧ unterbrochen .einspruch ⟨2020, 2, 17⟩ = true ∧ unterbrochen .wiedereinsetzung ⟨2020, 2, 16⟩ = false ∧
    unterbrochen .anmeldung ⟨2020, 3, 9⟩ = false ∧ unterbrochen .anmeldung ⟨2020, 3, 10⟩ = true ∧ unterbrochen .wiederaufnahme ⟨2019, 12, 16⟩ = false ∧ unterbrochen .wiederaufnahme ⟨2019, 12, 17⟩ = true ∧
    unterbrochen .einwendungen ⟨2020, 3, 2⟩ = false ∧ unterbrochen .einwendungen ⟨2020, 3, 3⟩ = true ∧ unterbrochen .beschwerde ⟨2020, 4, 30⟩ = true ∧ unterbrochen .beschwerde ⟨2020, 5, 1⟩ = false := by
  decide +kernel

/-- § 265a Abs 1 Satz 2: Ende der neuen Frist, wenn der 1. Mai 2020 der maßgebende Tag ist (Lesart 1). -/
def neuesEnde (f : Frist) : Datum := gewoehnlichesEnde f ⟨2020, 5, 1⟩

/-- Dasselbe, wenn der 1. Mai 2020 schon mitzählt, der maßgebende Tag also der 30. April ist (Lesart 2). -/
def neuesEndeStreng (f : Frist) : Datum := gewoehnlichesEnde f ⟨2020, 4, 30⟩

/-- Die neuen Fristen nach beiden Lesarten. Beim Monat fallen beide auf den 2. Juni, den Tag nach Pfingstmontag. -/
theorem covid_neue_fristen :
    neuesEnde .beschwerde = ⟨2020, 6, 2⟩ ∧ neuesEndeStreng .beschwerde = ⟨2020, 6, 2⟩ ∧ neuesEnde .einspruch = ⟨2020, 6, 2⟩ ∧ neuesEnde .wiedereinsetzung = ⟨2020, 6, 2⟩ ∧ neuesEnde .anmeldung = ⟨2020, 5, 8⟩ ∧ neuesEndeStreng .anmeldung = ⟨2020, 5, 7⟩ ∧
    neuesEnde .einwendungen = ⟨2020, 5, 15⟩ ∧ neuesEndeStreng .einwendungen = ⟨2020, 5, 14⟩ ∧ neuesEnde .wiederaufnahme = ⟨2020, 8, 3⟩ ∧ neuesEndeStreng .wiederaufnahme = ⟨2020, 7, 30⟩ := by
  decide +kernel

/-- § 265a Abs 1 und 2: Ist die Eingabe rechtzeitig? `festgesetzt`: letzter Tag einer Frist, die die Finanzstrafbehörde nach Abs 2 neu gesetzt hat. -/
def rechtzeitig (f : Frist) (beginn : Datum) (festgesetzt : Option Datum) (eingebracht : Datum) : Wertung :=
  if !unterbrochen f beginn then Wertung.ofBool (Datum.le eingebracht (gewoehnlichesEnde f beginn))
  else match festgesetzt with
    | some bis => Wertung.ofBool (Datum.le eingebracht bis)
    | none => if Datum.le eingebracht (neuesEndeStreng f) then .ja else if Datum.le eingebracht (neuesEnde f) then .offen else .nein

/-- Beschwerde: Zustellung am 17. Februar 2020, möglich bis 2. Juni; Zustellung am 14. Februar, möglich nur bis 16. März. Anmeldung: am 8. Mai ist es nach den Lesarten verschieden. Eine Frist nach Abs 2 geht vor. -/
theorem covid_beschwerde_beispiele :
    let r := fun (beginn eingebracht : Datum) => rechtzeitig .beschwerde beginn none eingebracht
    r ⟨2020, 2, 17⟩ ⟨2020, 6, 2⟩ = .ja ∧ r ⟨2020, 2, 17⟩ ⟨2020, 6, 3⟩ = .nein ∧ r ⟨2020, 2, 17⟩ ⟨2020, 4, 6⟩ = .ja ∧ r ⟨2020, 2, 14⟩ ⟨2020, 3, 16⟩ = .ja ∧ r ⟨2020, 2, 14⟩ ⟨2020, 3, 17⟩ = .nein ∧ r ⟨2020, 5, 4⟩ ⟨2020, 6, 4⟩ = .ja ∧ r ⟨2020, 5, 4⟩ ⟨2020, 6, 5⟩ = .nein ∧
    rechtzeitig .anmeldung ⟨2020, 3, 12⟩ none ⟨2020, 5, 7⟩ = .ja ∧ rechtzeitig .anmeldung ⟨2020, 3, 12⟩ none ⟨2020, 5, 8⟩ = .offen ∧ rechtzeitig .anmeldung ⟨2020, 3, 12⟩ none ⟨2020, 5, 9⟩ = .nein ∧
    rechtzeitig .beschwerde ⟨2020, 3, 20⟩ (some ⟨2020, 4, 24⟩) ⟨2020, 4, 24⟩ = .ja ∧ rechtzeitig .beschwerde ⟨2020, 3, 20⟩ (some ⟨2020, 4, 24⟩) ⟨2020, 4, 25⟩ = .nein ∧ rechtzeitig .beschwerde ⟨2020, 5, 4⟩ (some ⟨2020, 5, 8⟩) ⟨2020, 6, 4⟩ = .ja := by
  decide +kernel

/-- Fristen, die nach dem 30. April 2020 begannen, liefen gewöhnlich. -/
theorem nach_april_2020_gewoehnlich (f : Frist) (beginn : Datum) (h : Datum.le beginn ⟨2020, 4, 30⟩ = false) : unterbrochen f beginn = false := by
  simp [unterbrochen, h]

/-! ## Beratung und Verhandlung über technische Einrichtungen (Abs 3a und 4) -/

/-- § 265a Abs 4: Konnte sich die Finanzstrafbehörde an diesem Tag auf die Pandemieregel für Vernehmungen und Verhandlungen per Ton- und Bildübertragung stützen? `massnahmen`: Maßnahmen gegen die Verbreitung von COVID-19 waren aufrecht; `anwesenheitNoetig`: Die Anwesenheit der Beteiligten war „unbedingt erforderlich“. `some false` heißt nur, dass diese Regel nicht galt; § 56b bleibt. `none` vor dem 25. Juli 2020: Damals lautete Abs 4 anders. -/
def pandemieregelFuerVideo (tag : Datum) (massnahmen anwesenheitNoetig : Bool) : Option Bool :=
  if Datum.lt tag ⟨2020, 7, 25⟩ then none
  else some (massnahmen && !anwesenheitNoetig &&
    (Datum.le tag ⟨2020, 12, 31⟩ || Datum.le ⟨2021, 1, 8⟩ tag && Datum.le tag ⟨2021, 6, 30⟩ || Datum.le ⟨2021, 12, 31⟩ tag && Datum.le tag ⟨2022, 6, 30⟩))

/-- Die Lücken: 1. bis 7. Jänner 2021 und 1. Juli bis 30. Dezember 2021. -/
theorem covid_verhandlung_luecken :
    let v := fun (tag : Datum) => pandemieregelFuerVideo tag true false
    v ⟨2020, 7, 24⟩ = none ∧ v ⟨2020, 7, 25⟩ = some true ∧ v ⟨2020, 12, 31⟩ = some true ∧ v ⟨2021, 1, 1⟩ = some false ∧ v ⟨2021, 1, 7⟩ = some false ∧ v ⟨2021, 1, 8⟩ = some true ∧ v ⟨2021, 6, 30⟩ = some true ∧ v ⟨2021, 7, 1⟩ = some false ∧
    v ⟨2021, 12, 30⟩ = some false ∧ v ⟨2021, 12, 31⟩ = some true ∧ v ⟨2022, 6, 30⟩ = some true ∧ v ⟨2022, 7, 1⟩ = some false ∧ pandemieregelFuerVideo ⟨2021, 3, 1⟩ false false = some false ∧ pandemieregelFuerVideo ⟨2021, 3, 1⟩ true true = some false := by
  decide

/-- § 265a Abs 3a: Durfte der Vorsitzende die Beratung des Senats durch einen Umlaufbeschluss ersetzen? `alleStimmenZu`: Alle anderen Mitglieder haben dem Entwurf zugestimmt; `widerspruch`: Mindestens eines hat widersprochen. Schweigt ein Mitglied, ist es `offen`: Verlangt ist „die Einholung der Zustimmung“, aber auch nur, dass „keines dieser Mitglieder widerspricht“ (wie bei `Abstimmung.umlaufbeschluss`, der späteren Regel des § 125 Abs 4). `none` außerhalb von 5. April bis 30. September 2020. -/
def umlaufInPandemie (tag : Datum) (ohneVerhandlung alleStimmenZu widerspruch : Bool) : Option Wertung :=
  if Datum.le ⟨2020, 4, 5⟩ tag && Datum.le tag ⟨2020, 9, 30⟩ then some (if !ohneVerhandlung || widerspruch then .nein else if alleStimmenZu then .ja else .offen) else none

/-- Beispiele und Grenztage. -/
theorem umlauf_in_pandemie_beispiele :
    let u := umlaufInPandemie ⟨2020, 5, 4⟩
    u true true false = some .ja ∧ u true false true = some .nein ∧ u true false false = some .offen ∧ u false true false = some .nein ∧
    umlaufInPandemie ⟨2020, 4, 4⟩ true true false = none ∧ umlaufInPandemie ⟨2020, 4, 5⟩ true true false = some .ja ∧ umlaufInPandemie ⟨2020, 9, 30⟩ true true false = some .ja ∧ umlaufInPandemie ⟨2020, 10, 1⟩ true true false = none := by
  decide

end AustrianLawLean.FinStrG.CovidFristen
