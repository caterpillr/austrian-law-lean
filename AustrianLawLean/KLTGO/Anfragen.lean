import AustrianLawLean.Landtag.Fristen

/-!
# Kärnten: Anfragen, Dringlichkeit, Akteneinsicht, Aktuelle Stunde und Karenzurlaub im Landtag (K-LTGO)

Keine Rechtsauskunft. Siehe README.

Quelle: Geschäftsordnung des Kärntner Landtages (K-LTGO, Gesetzesnummer 10000212). Fassungen (RIS-Text vom 30. 12. 2026):
§ 6a `LKT40020822` (seit 23. Dezember 2025), § 22a `LKT40016076` (seit 1. Jänner 2022), § 19 `LKT40016083` (seit 1. Jänner 2022), § 22 `LKT40020580`
(seit 1. Jänner 2026), § 24 `LKT40016086` und § 24a `LKT40016087` (beide seit 1. Jänner 2022), § 49 `LKT12004101` (seit 1. Jänner 1997),
§ 50 `LKT40020591` (seit 1. Jänner 2026), § 51 `LKT40020592` und § 52 `LKT40020593` (beide seit 1. Jänner 2026). Wortlaut der gerechneten Sätze:

* § 6a Abs 1: „Ein Mitglied des Landtages kann für die Dauer von mindestens einem Monat und höchstens einem Jahr gegen
  Entfall der Bezüge einen Karenzurlaub in Anspruch nehmen“; Abs 5: „Im Falle des Karenzurlaubes gemäß Abs. 1 Z 1 hat diese
  Meldung spätestens zwei Monate vor dem gewollten Wirksamkeitsbeginn zu erfolgen.“
* § 19 Abs 1: „zwei Dringlichkeitsanträge, wenn es sich um den Klub einer im Landtag vertretenen Partei handelt, die nicht in
  der Landesregierung vertreten ist“; Abs 2: „von mindestens vier Mitgliedern des Landtages, von denen zumindest einer einem
  Klub oder einer Interessengemeinschaft von Abgeordneten angehören muss“.
* § 22 Abs 6: „Innerhalb eines Monats nach schriftlicher Mitteilung der Anfrage hat der Befragte schriftlich Antwort zu geben.“
  Abs 7: „Die Nichtbeantwortung der Anfrage ist innerhalb eines Monats jedenfalls schriftlich zu begründen.“
* § 24 Abs 1: „spätestens 24 Stunden vor Beginn der nächstfolgenden Landtagssitzung, jedoch frühestens nach Beendigung der
  letzten Landtagssitzung“; „in die Frist werden Tage nicht eingerechnet, in denen das Landtagsamt keinen Dienstbetrieb hat.“
* § 24a Abs 3: „Die Einsicht gemäß Abs. 1 ist innerhalb von acht Tagen – Samstage, Sonn- und Feiertage nicht eingerechnet –
  ab Einbringung des Verlangens zu gewähren.“ Abs 4: „innerhalb von drei Wochen nach Ablauf der Frist“.
* § 49 Abs 3: „Ein Mitglied des Landtages darf in jedem Monat nicht mehr als eine Anfrage einbringen.“
* § 51 Abs 5: „Mündliche Anfragen, die nicht innerhalb von vier Wochen nach ihrem Einlangen in einer Fragestunde beantwortet
  werden können“, sind auf Verlangen „innerhalb von vier Wochen nach Stellung dieses Verlangens beim Befragten schriftlich
  zu beantworten“.
* § 52 Abs 9: „Die Aktuelle Stunde soll 60 Minuten dauern“; „Überschreitet die Redezeit der Mitglieder der Landesregierung
  zehn Minuten, verlängert sich die Aktuelle Stunde im Ausmaß der Überschreitung.“

## Geltungsbeginn

Jede Funktion mit einer Frist nimmt das auslösende Ereignis als Datum und antwortet `none`, wenn es vor dem Beginn der
modellierten Fassung liegt. Frühere Fassungen sind nicht gelesen (§ 6a: `LKT40016079`; § 22: `LKT40016084`; § 51:
`LKT40012138`; § 52: `LKT40016099`). Nach § 83 Abs 12 gilt § 52 Abs 6 bis zum Beginn der XXXIV. Gesetzgebungsperiode mit
einer Abweichung; die Reihenfolge der Antragsrechte ist hier nicht modelliert.

## Lesarten

* **Frühjahr 2020:** Die Hemmung der Fristen durch die COVID-19-Gesetze betrifft Verfahren vor Behörden und Gerichten, nicht
  die Geschäftsbehandlung eines Landtages; sie ist hier nicht gerechnet (Lesart).
* **Ende am Wochenende:** Wo die Geschäftsordnung freie Tage nicht ausdrücklich ausnimmt, sagt sie nicht, ob sich ein Fristende
  am Samstag, Sonntag oder Feiertag verschiebt; dazwischen ist das Ergebnis `offen` (`Landtag.Fristen.rechtzeitig`).
* **Vor der Sitzung:** 24 und 48 Stunden werden als ein und zwei volle Tage zur Uhrzeit des Sitzungsbeginns gerechnet; Tage ohne
  Dienstbetrieb zählen nicht. Die Tage ohne Dienstbetrieb sind eine Eingabe.
* **Aktuelle Stunde nach Abs 6a:** Ohne 48-Stunden-Frist genügt der Eingang vor dem Sitzungsbeginn (Lesart).
* **Acht Tage:** gezählt ab dem Tag nach der Einbringung; Samstag, Sonntag und die Feiertage des § 7 Abs 2 ARG zählen nicht.
* **Drei Wochen nach Ablauf:** Der Lauf beginnt mit dem rechnerischen achten Tag.

## Rechtsprechung

Keine zu den hier modellierten Bestimmungen gefunden. Die RIS-Abfrage nach „GO LT Krnt 1996“ (Stand 31. Dezember 2026) ergab
beim VwGH zwei Rechtssätze (99/12/0332, zu §§ 39, 46, 47, 67), beim Landesverwaltungsgericht einen (KLVwG-1009/6/2024, zu § 13),
beim VfGH und bei den ordentlichen Gerichten keinen.

## Befunde

* **Dringlichkeitsantrag je nach Lager (`opposition_zwei_antraege`):** Der Klub einer Partei außerhalb der Landesregierung darf
  zwei je Sitzung einbringen, ein Klub der Regierungsparteien und eine Interessengemeinschaft der Opposition je einen; zur
  Interessengemeinschaft einer Regierungspartei sagt § 19 Abs 1 nichts (`none`; Auswertung der Definition).
* **Mündliche Antwort braucht drei Dinge (`muendlich_drei_bedingungen`):** Sie steht nur fest, wenn sie verlangt ist, der
  Befragte nicht verhindert ist und die nächste Sitzung sicher in den Monat fällt.
* **Aktuelle Stunde verlängert sich (`aktuelle_stunde_regierungsueberschreitung`):** Bei 25 Minuten Redezeit der Regierung dauert
  sie 75 Minuten (Auswertung der Definition).

## Nicht modelliert

* § 6a Abs 6 und 7 (Vertretung, Meldung an die Landeswahlbehörde, vorzeitiges Ende); Abs 4a: nur die Dauer.
* § 19 Abs 4 bis 8 (Reihenfolge der Behandlung, Redner, Mehrheit, Redezeit); § 22 Abs 4, 5 und 9 (Verlesen, Mitteilung, Veröffentlichung).
* § 22a Abs 1 (Anfragen an den Präsidenten; für die Fristen gilt nach Abs 3 § 22 Abs 6 und 7 sinngemäß, also
  `schriftlichRechtzeitig`) und § 23 (Besprechung der Beantwortung).
* § 24 Abs 2 bis 5 (Einreichung beim Präsidenten, Behandlung, Redezeiten); § 24a Abs 1 Ausnahmen (Geheimhaltung, wirtschaftliche Interessen des Landes) als
  Wertung `keinAusschluss`, Abs 5 bis 7 nicht.
* § 50 Abs 1 bis 4 (Form und Reihung der mündlichen Anfrage), § 51 Abs 1 bis 4, 6 und 7; § 52 Abs 1 außer der Zahl der Antragsteller, Abs 2, 3, 5 bis 7; § 52a.

## Nicht modellierte Stellen

@nicht-modelliert 10000212/p19/abs5: Reihenfolge der Wortmeldungen zur Begründung der Dringlichkeit.
@nicht-modelliert 10000212/p19/abs7: Ablauf nach der Abstimmung über die Dringlichkeit.
@nicht-modelliert 10000212/p22/abs1: Grundsatz des Anfragerechts.
@nicht-modelliert 10000212/p22/abs4: Verlesen beim Einlauf.
@nicht-modelliert 10000212/p22/abs5: Mitteilung der Anfrage durch den Präsidenten.
@nicht-modelliert 10000212/p22/abs9: Veröffentlichung der Antworten im Internet.
@nicht-modelliert 10000212/p22a/abs1: Recht auf Anfragen an den Präsidenten; Form in Abs 2 modelliert.
@nicht-modelliert 10000212/p22a/abs3: Verweis auf § 22 Abs 6 und 7 (`schriftlichRechtzeitig`).
@nicht-modelliert 10000212/p24/abs2: Einreichung, Mitteilung und Zurückstellung der Dringlichkeitsanfrage.
@nicht-modelliert 10000212/p24/abs4: Beantwortung oder Begründung und Vertretung in der Sitzung.
@nicht-modelliert 10000212/p24a/abs2: Inhalt des Einsichtsverlangens und Information des Präsidenten.
@nicht-modelliert 10000212/p24a/abs6: sinngemäße Anwendung des § 23 auf die Begründung.
@nicht-modelliert 10000212/p24a/abs7: Mitteilung, wenn der Verweigerungsgrund wegfällt, ohne Frist.
@nicht-modelliert 10000212/p49/abs1: Grundsatz des Fragerechts und Teilnahmepflicht.
@nicht-modelliert 10000212/p50/abs1: Gegenstand und Adressat der mündlichen Anfrage.
@nicht-modelliert 10000212/p50/abs3: Überreichung des Wortlauts.
@nicht-modelliert 10000212/p50/abs4: Reihung und Verzeichnis.
@nicht-modelliert 10000212/p51/abs1: Aufruf in der Reihenfolge.
@nicht-modelliert 10000212/p51/abs3: Reihenfolge der Zusatzfragen nach Klubstärke.
@nicht-modelliert 10000212/p51/abs4: späterer Aufruf, wenn die Zeit nicht reicht.
@nicht-modelliert 10000212/p51/abs6: Wahl zwischen schriftlicher Antwort und späterem Aufruf.
@nicht-modelliert 10000212/p51/abs7: Übermittlung und Veröffentlichung.
@nicht-modelliert 10000212/p52/abs2: ein Thema ohne Wertungen: Beurteilung des Präsidenten.
@nicht-modelliert 10000212/p52/abs3: keine Anträge und Beschlüsse in der Aktuellen Stunde.
@nicht-modelliert 10000212/p52/abs6: Rotation des Antragsrechts nach der Klubstärke.
@nicht-modelliert 10000212/p52/abs6a: Vorrang für Antragsteller einer Sondersitzung.
@nicht-modelliert 10000212/p52/abs7: Reihenfolge der Redner.
@nicht-modelliert 10000212/p6a/abs2: Kreis der nahen Angehörigen (Eingabe `nah`).
@nicht-modelliert 10000212/p6a/abs4: kein gleichzeitiger Karenzurlaub, Eingabe `anderesMitglied` in `karenzGrund`.
@nicht-modelliert 10000212/p6a/abs6: Berufung des Vertreters durch die Landeswahlbehörde.
@nicht-modelliert 10000212/p6a/abs7: Meldung des Wegfalls „unverzüglich“.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: K-LTGO §§ 6a, 19, 22, 22a, 24, 24a, 49, 50, 51, 52: Anfragen, Dringlichkeit, Akteneinsicht, Aktuelle Stunde, Karenzurlaub | `schriftlichRechtzeitig`, `muendlichGeschuldet`, `einsichtRechtzeitig`, `aktuelleStundeDauer`

namespace AustrianLawLean.KLTGO.Anfragen

open AustrianLawLean.Grundlagen
open AustrianLawLean.AVG.Fristen (Tag)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Landtag.Fristen

/-! ## Schriftliche Anfragen (§ 22) -/

/-- Wer eine Anfrage stellt (§ 22 Abs 2).
    @key 10000212/p22/abs2 -/
inductive Steller where
  | landtag
  | ausschuss
  | mitglied
  deriving DecidableEq, Repr

/-- § 22 Abs 3: Bezeichnung des Anfragestellers, Überschrift und die Unterschriften, die je nach Steller nötig sind.
    `unterschriftLeitung` ist die des Präsidenten beim Landtag, die des Obmannes beim Ausschuss; `mitglieder` zählt die
    unterschreibenden Mitglieder einer Anfrage eines Mitgliedes, den Anfragesteller eingerechnet.
    @key 10000212/p22/abs3 -/
def anfrageFoermlich (s : Steller) (bezeichnung ueberschrift unterschriftLeitung : Bool) (mitglieder : Nat) : Bool :=
  bezeichnung && ueberschrift &&
    match s with
    | .landtag | .ausschuss => unterschriftLeitung
    | .mitglied => decide (2 ≤ mitglieder)

/-- Das rechnerische Ende des Monats ab der schriftlichen Mitteilung (§ 22 Abs 6 und 7).
    @key 10000212/p22/abs6
    @key 10000212/p22/abs7 -/
def monatsEnde (mitgeteilt : Datum) : Tag := (mitgeteilt.plusMonate 1).toTag

/-- Beginn der modellierten Fassung des § 22. -/
def giltAb22 : Datum := ⟨2026, 1, 1⟩

/-- § 22 Abs 6 Satz 1 und Abs 7: Kam die schriftliche Antwort oder die Begründung der Nichtbeantwortung am Tag `eingang`
    innerhalb des Monats ab der Mitteilung? `none` bei einer Mitteilung vor der modellierten Fassung.
    @key 10000212/p22/abs6
    @key 10000212/p22/abs7 -/
def schriftlichRechtzeitig (mitgeteilt eingang : Datum) : Option Wertung :=
  if giltAb22.le mitgeteilt then some (rechtzeitig (monatsEnde mitgeteilt) eingang.toTag) else none

/-- § 22 Abs 6 Z 1 bis 3: Muss in der auf die Mitteilung unmittelbar folgenden Sitzung mündlich geantwortet werden?
    `sitzung` ist der Tag dieser Sitzung. Fehlt das Verlangen oder ist der Befragte verhindert, steht „nein“ fest. `none`,
    wenn die Sitzung vor der Mitteilung liegt.
    @key 10000212/p22/abs6 -/
def muendlichGeschuldet (verlangt verhindert : Bool) (mitgeteilt sitzung : Datum) : Option Wertung :=
  if giltAb22.le mitgeteilt && mitgeteilt.le sitzung then
    some (Wertung.und (Wertung.ofBool (verlangt && !verhindert)) (rechtzeitig (monatsEnde mitgeteilt) sitzung.toTag))
  else none

/-- § 22 Abs 8: Muss der Präsident die Anfrage auf die Tagesordnung der Sitzung am Tag `sitzung` setzen? `eingang` ist der
    Tag der Antwort oder Begründung, `none`, wenn bis zur Sitzung nichts kam. Die Pflicht setzt voraus, dass die Frist vor
    der Sitzung abgelaufen ist; welche Sitzung die erste nach Fristablauf ist, prüft der Aufrufer.
    @key 10000212/p22/abs8 -/
def aufTagesordnung (mitgeteilt sitzung : Datum) (eingang : Option Datum) : Option Wertung :=
  if giltAb22.le mitgeteilt then
    let abgelaufen := Wertung.nicht (rechtzeitig (monatsEnde mitgeteilt) sitzung.toTag)
    let versaeumt := match eingang with
      | none => .ja
      | some e => Wertung.nicht (rechtzeitig (monatsEnde mitgeteilt) e.toTag)
    some (Wertung.und abgelaufen versaeumt)
  else none

/-- Ohne Verlangen wird nie mündlich geschuldet, gleich wann die Sitzung ist. -/
theorem muendlich_nur_auf_verlangen (verhindert : Bool) (m s : Datum) (h : giltAb22.le m = true) (hs : m.le s = true) :
    muendlichGeschuldet false verhindert m s = some .nein := by
  simp only [muendlichGeschuldet, h, hs, Bool.and_self, ite_true, Bool.false_and]
  cases rechtzeitig (monatsEnde m) s.toTag <;> rfl

/-- Mündlich ist genau dann sicher zu antworten, wenn verlangt, nicht verhindert und die Sitzung sicher innerhalb des Monats. -/
theorem muendlich_drei_bedingungen (verlangt verhindert : Bool) (m s : Datum) (h : giltAb22.le m = true)
    (hs : m.le s = true) :
    muendlichGeschuldet verlangt verhindert m s = some .ja ↔
      verlangt = true ∧ verhindert = false ∧ rechtzeitig (monatsEnde m) s.toTag = .ja := by
  simp only [muendlichGeschuldet, h, hs, Bool.and_self, ite_true]
  cases verlangt <;> cases verhindert <;> cases rechtzeitig (monatsEnde m) s.toTag <;> decide

example : muendlichGeschuldet false false ⟨2026, 3, 2⟩ ⟨2026, 3, 20⟩ = some .nein := muendlich_nur_auf_verlangen false _ _ (by decide) (by decide)

-- Mitteilung am 2. März 2026: bis 2. April (Donnerstag) rechtzeitig, am 3. April nicht mehr.
example : schriftlichRechtzeitig ⟨2026, 3, 2⟩ ⟨2026, 4, 2⟩ = some .ja ∧
    schriftlichRechtzeitig ⟨2026, 3, 2⟩ ⟨2026, 4, 3⟩ = some .nein := by decide +kernel
-- Ende am Sonntag (1. Februar 2026, Mitteilung 1. Jänner): am 2. Februar `offen`, am 3. nicht mehr.
example : schriftlichRechtzeitig ⟨2026, 1, 1⟩ ⟨2026, 2, 2⟩ = some .offen ∧
    schriftlichRechtzeitig ⟨2026, 1, 1⟩ ⟨2026, 2, 3⟩ = some .nein := by decide +kernel
example : schriftlichRechtzeitig ⟨2025, 12, 31⟩ ⟨2026, 1, 15⟩ = none := by decide +kernel
example : muendlichGeschuldet true false ⟨2026, 3, 2⟩ ⟨2026, 3, 20⟩ = some .ja ∧
    muendlichGeschuldet true false ⟨2026, 3, 2⟩ ⟨2026, 4, 20⟩ = some .nein ∧
    muendlichGeschuldet true true ⟨2026, 3, 2⟩ ⟨2026, 3, 20⟩ = some .nein ∧
    muendlichGeschuldet true false ⟨2026, 3, 2⟩ ⟨2026, 1, 5⟩ = none := by decide +kernel
example : aufTagesordnung ⟨2026, 3, 2⟩ ⟨2026, 4, 30⟩ none = some .ja ∧
    aufTagesordnung ⟨2026, 3, 2⟩ ⟨2026, 3, 30⟩ none = some .nein ∧
    aufTagesordnung ⟨2026, 3, 2⟩ ⟨2026, 4, 30⟩ (some ⟨2026, 3, 30⟩) = some .nein := by decide +kernel
example : anfrageFoermlich .mitglied true true false 2 = true ∧ anfrageFoermlich .mitglied true true true 1 = false ∧
    anfrageFoermlich .landtag true true false 5 = false := by decide

/-- § 22a Abs 2: Anfrage an den Präsidenten: Bezeichnung, Überschrift und zwei Unterschriften (Anfragesteller und ein weiteres
    Mitglied).
    @key 10000212/p22a/abs2 -/
def anfrageAnDenPraesidentenFoermlich (bezeichnung ueberschrift : Bool) (mitglieder : Nat) : Bool :=
  anfrageFoermlich .mitglied bezeichnung ueberschrift false mitglieder

example : anfrageAnDenPraesidentenFoermlich true true 2 = true ∧ anfrageAnDenPraesidentenFoermlich true true 1 = false := by
  decide

/-- Beginn der modellierten Fassungen der §§ 19, 24 und 24a. -/
def giltAb2022 : Datum := ⟨2022, 1, 1⟩

/-! ## Dringlichkeitsanträge (§ 19) -/

/-- Wer einen Dringlichkeitsantrag einbringt: Klub oder Interessengemeinschaft, in oder außerhalb der Landesregierung. -/
structure Lager where
  klub : Bool
  inRegierung : Bool
  deriving DecidableEq, Repr

/-- § 19 Abs 1 Z 1 und 2: Höchstzahl der Dringlichkeitsanträge je Sitzung; `none` für die Interessengemeinschaft einer
    Regierungspartei, die die Aufzählung nicht nennt.
    @key 10000212/p19/abs1 -/
def antraegeHoechstens (l : Lager) : Option Nat :=
  match l.klub, l.inRegierung with
  | true, false => some 2
  | true, true => some 1
  | false, false => some 1
  | false, true => none

/-- § 19 Abs 2: ausreichend unterstützt mit vier Mitgliedern, von denen mindestens eines einem Klub oder einer
    Interessengemeinschaft angehört (`organisiert`), oder mit zwei Mitgliedern derselben Interessengemeinschaft.
    @key 10000212/p19/abs2 -/
def antragUnterstuetzt (unterschriften organisiert gleicheIg : Nat) : Option Bool :=
  if organisiert ≤ unterschriften ∧ gleicheIg ≤ organisiert then
    some ((decide (4 ≤ unterschriften) && decide (1 ≤ organisiert)) || decide (2 ≤ gleicheIg))
  else none

/-- § 19 Abs 1 Satz 2: Gesetzesvorschläge dürfen nicht Gegenstand eines Dringlichkeitsantrages sein.
    @key 10000212/p19/abs1 -/
def gegenstandZulaessig (gesetzesvorschlag : Bool) : Bool := !gesetzesvorschlag

/-- § 19 Abs 3: längstens innerhalb einer Stunde ab dem Eingehen in die Tagesordnung; später nur, wenn der Landtag es
    beschließt; den Beschluss darf er nur fassen, wenn den Obleuten der Klubs und Interessengemeinschaften der Wortlaut vorher
    schriftlich übergeben wurde (`wortlautVorherUebergeben`: vor dem Geschäftsbehandlungsantrag). Ein Beschluss ohne diese
    Übergabe wird hier nicht als Zulassung gezählt (Lesart). `minuten` sind seit dem Eingehen vergangen. `none` vor der
    modellierten Fassung.
    @key 10000212/p19/abs3 -/
def dringlichkeitsantragRechtzeitig (sitzung : Datum) (minuten : Nat)
    (spaetereEinbringungBeschlossen wortlautVorherUebergeben : Bool) : Option Bool :=
  if giltAb2022.le sitzung then
    some (decide (minuten ≤ 60) || (spaetereEinbringungBeschlossen && wortlautVorherUebergeben))
  else none

example : gegenstandZulaessig false = true ∧ gegenstandZulaessig true = false := by decide
example : dringlichkeitsantragRechtzeitig ⟨2026, 3, 10⟩ 60 false false = some true ∧
    dringlichkeitsantragRechtzeitig ⟨2026, 3, 10⟩ 61 false true = some false ∧
    dringlichkeitsantragRechtzeitig ⟨2026, 3, 10⟩ 61 true true = some true ∧
    dringlichkeitsantragRechtzeitig ⟨2026, 3, 10⟩ 61 true false = some false ∧
    dringlichkeitsantragRechtzeitig ⟨2021, 3, 10⟩ 10 false false = none := by decide +kernel

/-- Nur der Klub außerhalb der Regierung darf zwei Anträge einbringen (Auswertung der Definition `antraegeHoechstens`). -/
theorem opposition_zwei_antraege (l : Lager) : antraegeHoechstens l = some 2 ↔ l = ⟨true, false⟩ := by
  rcases l with ⟨_ | _, _ | _⟩ <;> decide

example : antraegeHoechstens ⟨true, true⟩ = some 1 ∧ antraegeHoechstens ⟨false, true⟩ = none := by decide
example : antragUnterstuetzt 4 1 0 = some true ∧ antragUnterstuetzt 3 3 0 = some false ∧
    antragUnterstuetzt 4 0 0 = some false ∧ antragUnterstuetzt 2 2 2 = some true ∧ antragUnterstuetzt 1 2 0 = none := by decide

/-! ## Dringlichkeitsanfragen (§ 24) -/

/-- § 24 Abs 1: Die Anfrage wurde am Tag `tag` zur Minute `minute` des Tages eingebracht; die Sitzung beginnt am `sitzung` zur
    Minute `beginn`. `frei` sind die Tage ohne Dienstbetrieb des Landtagsamtes. Spätestens 24 Stunden vorher heißt: zum
    Sitzungsbeginn des vorherigen Diensttages, und frühestens nach Ende der letzten Sitzung (`nachLetzterSitzung`). `none` bei
    einer Sitzung vor der Fassung oder an einem Tag ohne Dienstbetrieb.
    @key 10000212/p24/abs1 -/
def dringlichkeitsanfrageRechtzeitig (frei : Tag → Bool) (nachLetzterSitzung : Bool) (sitzung : Datum) (beginn : Nat)
    (tag : Datum) (minute : Nat) : Option Bool :=
  if giltAb2022.le sitzung && !frei sitzung.toTag then
    let letzter := rueckwaerts (fun t => !frei t) 60 1 sitzung.toTag
    some (nachLetzterSitzung && (decide (tag.toTag < letzter) || (tag.toTag == letzter && decide (minute ≤ beginn))))
  else none

/-- § 24 Abs 1 Satz 2: Ein Mitglied darf nur eine Dringlichkeitsanfrage je Sitzung unterstützen; ausgeschlossen ist die
    Unterstützung auch, wenn schon eine eingebracht ist, die ein Mitglied desselben Klubs oder derselben
    Interessengemeinschaft unterstützt.
    @key 10000212/p24/abs1 -/
def anfrageUnterstuetzbar (schonSelbstUnterstuetzt : Nat) (klubHatSchonUnterstuetzt : Bool) : Bool :=
  schonSelbstUnterstuetzt == 0 && !klubHatSchonUnterstuetzt

/-- § 24 Abs 1: vier Mitglieder.
    @key 10000212/p24/abs1 -/
def anfrageGenugMitglieder (mitglieder : Nat) : Bool := decide (4 ≤ mitglieder)

-- Sitzung am Montag, dem 9. März 2026, um 9 Uhr; Wochenende ohne Dienstbetrieb: Freitag, 6. März, 9 Uhr ist der letzte Zeitpunkt.
example : dringlichkeitsanfrageRechtzeitig arbeitsfrei true ⟨2026, 3, 9⟩ 540 ⟨2026, 3, 6⟩ 540 = some true ∧
    dringlichkeitsanfrageRechtzeitig arbeitsfrei true ⟨2026, 3, 9⟩ 540 ⟨2026, 3, 6⟩ 541 = some false ∧
    dringlichkeitsanfrageRechtzeitig arbeitsfrei true ⟨2026, 3, 9⟩ 540 ⟨2026, 3, 5⟩ 600 = some true ∧
    dringlichkeitsanfrageRechtzeitig arbeitsfrei false ⟨2026, 3, 9⟩ 540 ⟨2026, 3, 5⟩ 600 = some false ∧
    dringlichkeitsanfrageRechtzeitig arbeitsfrei true ⟨2026, 3, 8⟩ 540 ⟨2026, 3, 5⟩ 600 = none := by decide +kernel
example : anfrageUnterstuetzbar 0 false = true ∧ anfrageUnterstuetzbar 1 false = false ∧
    anfrageUnterstuetzbar 0 true = false := by decide
example : anfrageGenugMitglieder 4 = true ∧ anfrageGenugMitglieder 3 = false := by decide

/-! ## Akteneinsicht (§ 24a) -/

/-- § 24a Abs 3: Wurde die Einsicht am `gewaehrt` rechtzeitig gewährt, wenn das Verlangen am `verlangt` eingebracht wurde?
    Acht Tage ohne Samstage, Sonn- und Feiertage.
    @key 10000212/p24a/abs3 -/
def einsichtRechtzeitig (verlangt gewaehrt : Datum) : Option Bool :=
  if giltAb2022.le verlangt then some (decide (gewaehrt.toTag ≤ werktagNach 8 verlangt.toTag)) else none

/-- § 24a Abs 4: Wurde die Verweigerung am `begruendet` rechtzeitig schriftlich begründet? Drei Wochen nach Ablauf der
    Frist des Abs 3; ein Ende am Wochenende oder Feiertag lässt die Antwort bis zum nächsten Werktag `offen`.
    @key 10000212/p24a/abs4 -/
def begruendungRechtzeitig (verlangt begruendet : Datum) : Option Wertung :=
  if giltAb2022.le verlangt then some (rechtzeitig (werktagNach 8 verlangt.toTag + 21) begruendet.toTag) else none

/-- § 24a Abs 1 Z 2: Einsicht in Sitzungsvorträge „innerhalb eines Jahres nach Beschlussfassung, sofern sich die Durchführung des
    Beschlusses auf die laufende oder künftige Gebarung des Landes auswirkt“; die Ausschlussgründe (Geheimhaltung, wirtschaftliche
    Interessen) sind die Wertung `keinAusschluss`.
    @key 10000212/p24a/abs1 -/
def sitzungsvortragEinsehbar (beschluss verlangt : Datum) (gebarungswirksam : Bool) (keinAusschluss : Wertung := .offen) :
    Option Wertung :=
  if giltAb2022.le verlangt && beschluss.le verlangt then
    some (Wertung.und (Wertung.und (Wertung.ofBool gebarungswirksam)
      (rechtzeitig (beschluss.plusMonate 12).toTag verlangt.toTag)) keinAusschluss)
  else none

-- Verlangen am Donnerstag, 2. April 2026: der achte Werktag ist Mittwoch, der 15. April (Ostermontag zählt nicht).
example : einsichtRechtzeitig ⟨2026, 4, 2⟩ ⟨2026, 4, 15⟩ = some true ∧
    einsichtRechtzeitig ⟨2026, 4, 2⟩ ⟨2026, 4, 16⟩ = some false := by decide +kernel
example : begruendungRechtzeitig ⟨2026, 4, 2⟩ ⟨2026, 5, 6⟩ = some .ja ∧
    begruendungRechtzeitig ⟨2026, 4, 2⟩ ⟨2026, 5, 7⟩ = some .nein := by decide +kernel
example : sitzungsvortragEinsehbar ⟨2025, 3, 4⟩ ⟨2026, 3, 4⟩ true .ja = some .ja ∧
    sitzungsvortragEinsehbar ⟨2025, 3, 4⟩ ⟨2026, 3, 5⟩ true .ja = some .nein ∧
    sitzungsvortragEinsehbar ⟨2025, 3, 4⟩ ⟨2026, 3, 4⟩ false .ja = some .nein ∧
    sitzungsvortragEinsehbar ⟨2025, 3, 4⟩ ⟨2026, 3, 4⟩ true = some .offen := by decide +kernel

/-! ## Fragestunde (§§ 49, 51) -/

/-- § 49 Abs 3: In jedem Monat darf ein Mitglied nur eine Anfrage einbringen; `schonImMonat` zählt die früheren.
    @key 10000212/p49/abs3 -/
def muendlicheAnfrageZulaessigNachZahl (schonImMonat : Nat) : Bool := schonImMonat == 0

/-- § 51 Abs 5 Satz 1: Nach vier Wochen ohne Antwort in einer Fragestunde kann das Mitglied die schriftliche Antwort
    verlangen. Kein Sitzungstag oder kein Aufruf in diesen Wochen ist die Eingabe `ohneAntwort`.
    @key 10000212/p51/abs5 -/
def schriftlicheAntwortVerlangbar (eingelangt heute : Datum) (ohneAntwort : Bool) : Option Wertung :=
  if (⟨2026, 1, 1⟩ : Datum).le eingelangt then
    some (Wertung.und (Wertung.ofBool ohneAntwort) (Wertung.nicht (rechtzeitig (eingelangt.toTag + 28) heute.toTag)))
  else none

/-- § 51 Abs 5: vier Wochen ab dem Verlangen für die schriftliche Antwort.
    @key 10000212/p51/abs5 -/
def antwortNachVerlangenRechtzeitig (verlangt eingang : Datum) : Option Wertung :=
  if (⟨2026, 1, 1⟩ : Datum).le verlangt then some (rechtzeitig (verlangt.toTag + 28) eingang.toTag) else none

example : muendlicheAnfrageZulaessigNachZahl 0 = true ∧ muendlicheAnfrageZulaessigNachZahl 1 = false := by decide
example : schriftlicheAntwortVerlangbar ⟨2026, 3, 2⟩ ⟨2026, 3, 30⟩ true = some .nein ∧
    schriftlicheAntwortVerlangbar ⟨2026, 3, 2⟩ ⟨2026, 3, 31⟩ true = some .ja ∧
    schriftlicheAntwortVerlangbar ⟨2026, 3, 2⟩ ⟨2026, 3, 31⟩ false = some .nein := by decide +kernel
example : antwortNachVerlangenRechtzeitig ⟨2026, 3, 2⟩ ⟨2026, 3, 30⟩ = some .ja ∧
    antwortNachVerlangenRechtzeitig ⟨2026, 3, 2⟩ ⟨2026, 3, 31⟩ = some .nein := by decide +kernel

/-- § 50 Abs 5: Die Anfrage darf in der Fragestunde nur aufgerufen werden, wenn das befragte Mitglied sie „spätestens am
    achten Tag vor dem Sitzungstag“ zugestellt erhalten hat. Fällt dieser Tag auf einen arbeitsfreien, ist die Zustellung
    nach dem vorangehenden Werktag `offen`. Angenommen ist, dass `zugestellt` der Tag der persönlichen Zustellung ist
    („persönlich zugestellt“).
    @key 10000212/p50/abs5 -/
def zustellungRechtzeitigFuerAufruf (sitzung zugestellt : Datum) : Option Wertung :=
  if (⟨2026, 1, 1⟩ : Datum).le sitzung then
    let letzter := sitzung.toTag - 8
    some (if letzter < zugestellt.toTag then .nein
      else if zugestellt.toTag ≤ letzterWerktagBis letzter then .ja else .offen)
  else none

example : zustellungRechtzeitigFuerAufruf ⟨2026, 3, 12⟩ ⟨2026, 3, 4⟩ = some .ja ∧
    zustellungRechtzeitigFuerAufruf ⟨2026, 3, 12⟩ ⟨2026, 3, 5⟩ = some .nein ∧
    zustellungRechtzeitigFuerAufruf ⟨2026, 3, 16⟩ ⟨2026, 3, 7⟩ = some .offen ∧
    zustellungRechtzeitigFuerAufruf ⟨2026, 3, 16⟩ ⟨2026, 3, 6⟩ = some .ja ∧
    zustellungRechtzeitigFuerAufruf ⟨2026, 3, 16⟩ ⟨2026, 3, 8⟩ = some .offen ∧
    zustellungRechtzeitigFuerAufruf ⟨2026, 3, 16⟩ ⟨2026, 3, 9⟩ = some .nein := by decide +kernel

/-! ## Aktuelle Stunde (§ 52) -/

/-- § 52 Abs 1: vier Mitglieder desselben Klubs oder zwei derselben Interessengemeinschaft.
    @key 10000212/p52/abs1 -/
def aktuelleStundeGenugAntragsteller (klub : Bool) (n : Nat) : Bool :=
  if klub then decide (4 ≤ n) else decide (2 ≤ n)

/-- § 52 Abs 4: Antrag spätestens 48 Stunden vor Beginn der Sitzung, Tage ohne Dienstbetrieb zählen nicht: zum
    Sitzungsbeginn des zweiten Diensttages davor. Frühestens nach der letzten Sitzung (Eingabe `nachLetzterSitzung`). Für
    Anträge nach Abs 6a (`antragNachAbs6a`) gilt die 48-Stunden-Frist nicht; dann ist nur verlangt, dass der Antrag vor dem
    Sitzungsbeginn kommt.
    @key 10000212/p52/abs4 -/
def aktuelleStundeRechtzeitig (frei : Tag → Bool) (nachLetzterSitzung antragNachAbs6a : Bool) (sitzung : Datum)
    (beginn : Nat) (tag : Datum) (minute : Nat) : Option Bool :=
  if (⟨2026, 1, 1⟩ : Datum).le sitzung && !frei sitzung.toTag then
    let letzter := if antragNachAbs6a then sitzung.toTag else rueckwaerts (fun t => !frei t) 60 2 sitzung.toTag
    some (nachLetzterSitzung && (decide (tag.toTag < letzter) || (tag.toTag == letzter && decide (minute ≤ beginn))))
  else none

/-- § 52 Abs 9: Dauer in Minuten: 60, verlängert um die Minuten, um die die Regierung mehr als zehn Minuten redet.
    @key 10000212/p52/abs9 -/
def aktuelleStundeDauer (regierung : Nat) : Nat := 60 + (regierung - 10)

/-- § 52 Abs 9 Satz 3: Nach 90 Minuten erhält niemand mehr das Wort, außer dem letzten Redner und für Anträge nach § 69.
    @key 10000212/p52/abs9 -/
def nochEinRedner (gedauert : Nat) (letzterOderParagraph69 : Bool) : Bool := letzterOderParagraph69 || decide (gedauert < 90)

/-- § 52 Abs 8: fünf Minuten je Redner.
    @key 10000212/p52/abs8 -/
def redezeitAktuelleStunde : Nat := 5

/-- 25 Minuten Regierung verlängern die Stunde um 15 Minuten; bis zehn Minuten bleibt es bei 60 (Auswertung der Definition
    `aktuelleStundeDauer`). -/
theorem aktuelle_stunde_regierungsueberschreitung :
    aktuelleStundeDauer 25 = 75 ∧ aktuelleStundeDauer 10 = 60 ∧ aktuelleStundeDauer 11 = 61 := by decide

theorem aktuelle_stunde_monoton (a b : Nat) (h : a ≤ b) : aktuelleStundeDauer a ≤ aktuelleStundeDauer b := by
  unfold aktuelleStundeDauer; omega

example : aktuelleStundeDauer 0 ≤ aktuelleStundeDauer 40 := aktuelle_stunde_monoton 0 40 (by decide)
example : aktuelleStundeGenugAntragsteller true 4 = true ∧ aktuelleStundeGenugAntragsteller true 3 = false ∧
    aktuelleStundeGenugAntragsteller false 2 = true ∧ aktuelleStundeGenugAntragsteller false 1 = false := by decide
-- Sitzung am Dienstag, 10. März 2026, 9 Uhr: der zweite Diensttag davor ist Freitag, der 6. März.
example : aktuelleStundeRechtzeitig arbeitsfrei true false ⟨2026, 3, 10⟩ 540 ⟨2026, 3, 6⟩ 540 = some true ∧
    aktuelleStundeRechtzeitig arbeitsfrei true false ⟨2026, 3, 10⟩ 540 ⟨2026, 3, 9⟩ 500 = some false ∧
    aktuelleStundeRechtzeitig arbeitsfrei true true ⟨2026, 3, 10⟩ 540 ⟨2026, 3, 9⟩ 500 = some true ∧
    aktuelleStundeRechtzeitig arbeitsfrei false false ⟨2026, 3, 10⟩ 540 ⟨2026, 3, 6⟩ 540 = some false := by decide +kernel
example : nochEinRedner 89 false = true ∧ nochEinRedner 90 false = false ∧ nochEinRedner 95 true = true := by decide
example : redezeitAktuelleStunde = 5 := by decide

/-! ## Karenzurlaub (§ 6a) -/

/-- Beginn der modellierten Fassung des § 6a. -/
def giltAb6a : Datum := ⟨2025, 12, 23⟩

/-- § 6a Abs 1 und 4a: Dauer von mindestens einem Monat und höchstens einem Jahr; `beginn` und `ende` sind der erste und der
    letzte Tag. Lesart der Zählung: Der Tag nach dem letzten Tag liegt nicht vor dem Monatstag, und der letzte Tag liegt vor
    dem Jahrestag.
    @key 10000212/p6a/abs1
    @key 10000212/p6a/abs4a -/
def karenzDauerImRahmen (beginn ende : Datum) : Option Bool :=
  if giltAb6a.le beginn then
    some (decide ((beginn.plusMonate 1).toTag ≤ ende.toTag + 1) && decide (ende.toTag < (beginn.plusMonate 12).toTag))
  else none

/-- § 6a Abs 5: Beim Karenzurlaub für ein Kind (Abs 1 Z 1) ist spätestens zwei Monate vor dem gewollten Beginn zu melden.
    @key 10000212/p6a/abs5 -/
def karenzMeldungRechtzeitig (beginn gemeldet : Datum) : Option Wertung :=
  if giltAb6a.le beginn then some (monateVorher beginn 2 gemeldet) else none

/-- Der Grund des Karenzurlaubes nach § 6a Abs 1 bis 3.
    @key 10000212/p6a/abs1
    @key 10000212/p6a/abs3 -/
inductive Karenzgrund where
  /-- Abs 1 Z 1: Elternteil eines Kindes im gemeinsamen Haushalt, oder Partner des Elternteils (Abs 3). -/
  | geburt (imGemeinsamenHaushalt : Bool)
  /-- Abs 3: Annahme oder unentgeltliche Pflege eines Kindes; `alterJahre` in vollendeten Lebensjahren. -/
  | annahme (imGemeinsamenHaushalt : Bool) (alterJahre : Nat)
  /-- Abs 1 Z 2: Pflege naher Angehöriger mit Pflegegeld der Stufe `stufe`; `schwerErkrankt` und `ganzeArbeitskraft` wie der Text. -/
  | pflege (nah schwerErkrankt : Bool) (stufe : Nat) (haeuslich ganzeArbeitskraft : Bool)
  /-- Abs 4a: aus medizinischen Gründen an den Sitzungen verhindert. -/
  | medizinisch (verhindert : Bool)

/-- § 6a Abs 1 bis 4a: Liegt ein Grund vor? Abs 4: kein gleichzeitiger Karenzurlaub für dasselbe Kind (`anderesMitglied`).
    @key 10000212/p6a/abs1
    @key 10000212/p6a/abs4a -/
def karenzGrund : Karenzgrund → (anderesMitglied : Bool) → Bool
  | .geburt h, a => h && !a
  | .annahme h alter, a => h && decide (alter < 2) && !a
  | .pflege nah krank stufe haeuslich ganz, _ => nah && krank && decide (3 ≤ stufe) && haeuslich && ganz
  | .medizinisch v, _ => v

example : karenzDauerImRahmen ⟨2026, 3, 1⟩ ⟨2026, 3, 31⟩ = some true ∧
    karenzDauerImRahmen ⟨2026, 3, 1⟩ ⟨2026, 3, 30⟩ = some false ∧
    karenzDauerImRahmen ⟨2026, 3, 1⟩ ⟨2027, 2, 28⟩ = some true ∧
    karenzDauerImRahmen ⟨2026, 3, 1⟩ ⟨2027, 3, 1⟩ = some false := by decide +kernel
example : karenzMeldungRechtzeitig ⟨2026, 6, 1⟩ ⟨2026, 4, 1⟩ = some .ja ∧
    karenzMeldungRechtzeitig ⟨2026, 6, 1⟩ ⟨2026, 4, 2⟩ = some .nein ∧
    karenzMeldungRechtzeitig ⟨2026, 9, 30⟩ ⟨2026, 7, 31⟩ = some .offen := by decide +kernel
example : karenzGrund (.annahme true 1) false = true ∧ karenzGrund (.annahme true 2) false = false ∧
    karenzGrund (.geburt true) true = false ∧ karenzGrund (.pflege true true 3 true true) false = true ∧
    karenzGrund (.pflege true true 2 true true) false = false ∧ karenzGrund (.medizinisch true) false = true := by decide

/-! ## Weitere Zahlen und Ja-Nein-Regeln -/

/-- § 19 Abs 4: Wurden bis eine Stunde nach dem Eingehen in die Tagesordnung mehr Dringlichkeitsanträge eingebracht, so sind
    höchstens so viele davon bis Sitzungsende zu behandeln, wie es Klubs und Interessengemeinschaften gibt.
    @key 10000212/p19/abs4 -/
def fruehBehandelt (eingebracht klubsUndGemeinschaften : Nat) : Nat := min eingebracht klubsUndGemeinschaften

/-- § 19 Abs 4 Satz 2: Die so vorgezogenen Anträge sind spätestens vier Stunden (240 Minuten) nach dem Eingehen in die
    Tagesordnung zu behandeln.
    @key 10000212/p19/abs4 -/
def frueheBehandlungRechtzeitig (minutenNachEingehen : Nat) : Bool := decide (minutenNachEingehen ≤ 240)

/-- § 19 Abs 6: Zuerkennung der Dringlichkeit mit zwei Dritteln der abgegebenen Stimmen.
    @key 10000212/p19/abs6 -/
def dringlichkeitZuerkannt (ja abgegeben : Nat) : Bool := decide (0 < abgegeben ∧ 2 * abgegeben ≤ 3 * ja ∧ ja ≤ abgegeben)

/-- § 19 Abs 8: Redezeit in Minuten je Redner, über die Dringlichkeit (`sachdebatte := false`) oder über den Antrag selbst.
    @key 10000212/p19/abs8 -/
def redezeitDringlichkeitsantrag (sachdebatte : Bool) : Nat := if sachdebatte then 5 else 3

/-- § 24 Abs 3: Die Dringlichkeitsanfrage ist spätestens vier Stunden nach dem Eingehen in die Tagesordnung zu behandeln.
    @key 10000212/p24/abs3 -/
def dringlicheAnfrageBeginnRechtzeitig (minutenNachEingehen : Nat) : Bool := decide (minutenNachEingehen ≤ 240)

/-- § 24 Abs 5: fünf Minuten je Redner und 60 Minuten Gesamtredezeit in der Debatte.
    @key 10000212/p24/abs5 -/
def debatteDringlicheAnfrage : Nat × Nat := (5, 60)

/-- § 24a Abs 5: Das Verlangen nach Begründung der Verweigerung ist spätestens zwei Wochen vor der Sitzung einzubringen.
    @key 10000212/p24a/abs5 -/
def verweigerungsbegruendungVerlangtRechtzeitig (sitzung verlangt : Datum) : Bool := decide (verlangt.toTag + 14 ≤ sitzung.toTag)

/-- § 49 Abs 2: Redezeit des befragten Mitglieds je Antwort in Minuten.
    @key 10000212/p49/abs2 -/
def redezeitAntwortFragestunde : Nat := 5

/-- § 50 Abs 2: genau eine konkrete Frage, nicht in Unterfragen geteilt.
    @key 10000212/p50/abs2 -/
def muendlicheFrageZulaessig (fragen : Nat) (geteilt : Bool) : Bool := fragen == 1 && !geteilt

/-- § 51 Abs 2: Aufgerufen wird nur, wenn mindestens die Hälfte der Fragesteller anwesend ist; scheitert das in zwei
    Fragestunden, gilt die Anfrage als zurückgezogen.
    @key 10000212/p51/abs2 -/
def fragestellerGenug (anwesend alle : Nat) : Bool := decide (0 < anwesend ∧ alle ≤ 2 * anwesend)

/-- § 51 Abs 2 Satz 2: Zurückgezogen nach zwei Fragestunden ohne die nötige Anwesenheit.
    @key 10000212/p51/abs2 -/
def anfrageGiltAlsZurueckgezogen (fragestundenOhneAnwesenheit : Nat) : Bool := decide (2 ≤ fragestundenOhneAnwesenheit)

/-- § 52 Abs 5: Die berichtigte Themenformulierung ist an dem der Aufforderung folgenden Tag, jedoch spätestens 24 Stunden vor
    Beginn der Sitzung, zu überreichen.
    @key 10000212/p52/abs5 -/
def themaBerichtigungRechtzeitig (amFolgetag : Bool) (stundenVorSitzung : Nat) : Bool :=
  amFolgetag && decide (24 ≤ stundenVorSitzung)

example : fruehBehandelt 7 4 = 4 ∧ fruehBehandelt 2 4 = 2 ∧ dringlichkeitZuerkannt 24 36 = true ∧
    dringlichkeitZuerkannt 23 36 = false ∧ dringlichkeitZuerkannt 0 0 = false ∧ redezeitDringlichkeitsantrag false = 3 ∧
    redezeitDringlichkeitsantrag true = 5 ∧ dringlicheAnfrageBeginnRechtzeitig 240 = true ∧
    dringlicheAnfrageBeginnRechtzeitig 241 = false ∧ debatteDringlicheAnfrage = (5, 60) := by decide
example : verweigerungsbegruendungVerlangtRechtzeitig ⟨2026, 3, 20⟩ ⟨2026, 3, 6⟩ = true ∧
    verweigerungsbegruendungVerlangtRechtzeitig ⟨2026, 3, 20⟩ ⟨2026, 3, 7⟩ = false := by decide +kernel
example : redezeitAntwortFragestunde = 5 ∧ muendlicheFrageZulaessig 1 false = true ∧ muendlicheFrageZulaessig 2 false = false ∧
    muendlicheFrageZulaessig 1 true = false ∧ fragestellerGenug 2 4 = true ∧ fragestellerGenug 1 3 = false ∧
    fragestellerGenug 0 0 = false ∧ anfrageGiltAlsZurueckgezogen 2 = true ∧ anfrageGiltAlsZurueckgezogen 1 = false ∧
    themaBerichtigungRechtzeitig true 24 = true ∧ themaBerichtigungRechtzeitig true 23 = false ∧
    themaBerichtigungRechtzeitig false 24 = false ∧ frueheBehandlungRechtzeitig 240 = true ∧
    frueheBehandlungRechtzeitig 241 = false := by decide

/-- **Satz (Ränder):** Auch bei einer einzigen abgegebenen Stimme oder einem einzigen Fragesteller wird gerechnet; alle Stimmen
    dafür genügen, mehr Ja-Stimmen als abgegebene sind keine Zuerkennung. -/
theorem kltgo_raender :
    dringlichkeitZuerkannt 1 1 = true ∧ dringlichkeitZuerkannt 36 36 = true ∧ dringlichkeitZuerkannt 37 36 = false ∧
      fragestellerGenug 1 1 = true := by
  decide

end AustrianLawLean.KLTGO.Anfragen
