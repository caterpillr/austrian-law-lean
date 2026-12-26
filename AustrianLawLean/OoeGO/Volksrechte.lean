import AustrianLawLean.GemeindeOrdnung.Sitzungsfristen
import AustrianLawLean.GemeindeOrdnung.Beschluss

/-!
# Oö. Gemeindeordnung 1990: Volksbefragung, Bürgerinnen- und Bürger-Initiative, Gemeindeversammlung

Keine Rechtsauskunft. Siehe README.

Quelle: RIS, Oö. Gemeindeordnung 1990, Gesetzesnummer `10000288`, Fassung vom 26. Dezember 2026, CC BY 4.0.
Fassung: § 38 (`LOO40026956`), § 38a (`LOO40026260`), § 38b (`LOO40026957`).

Zitate (wörtlich, Auszüge):

* **§ 38 Abs 1:** „Der Gemeinderat kann beschließen, die Behandlung einer bestimmten in seinen Aufgabenbereich (§ 43) fallenden
  Angelegenheit vom Vorliegen des Ergebnisses einer Volksbefragung in der Gemeinde abhängig zu machen.“
* **§ 38 Abs 1 Z 1:** „in Gemeinden mit bis zu 1.000 für die vorangegangene Wahl zum Gemeinderat Wahlberechtigten:
  Unterstützungserklärungen durch 18 % der Anzahl der für die vorangegangene Wahl zum Gemeinderat Wahlberechtigten,
  mindestens aber durch 50 Personen, wobei eine Unterstützung durch 150 Personen jedenfalls ausreicht;“ (Z 2: 15 %, 900
  Personen; Z 3, mehr als 10.000: 9 %, 1.400 Personen.)
* **§ 38 Abs 5:** „In diese Frist sind Tage nicht einzurechnen, an denen das Gemeindeamt keinen Dienstbetrieb hat.“
* **§ 38 Abs 8:** „Nach Errichtung jener Niederschrift, durch welche die zur Durchführung der Volksbefragung erforderliche
  Mindestzahl gemäß Abs. 4 erreicht wird, hat der Gemeinderat in der darauffolgenden Sitzung, spätestens jedoch nach sechs
  Wochen, die Durchführung der Volksbefragung zu beschließen.“
* **§ 38b Abs 1 Satz 2:** „Ein Antrag auf Bürgerinnen- und Bürger-Initiative muss von 2 % der Anzahl der für die
  vorangegangene Wahl zum Gemeinderat wahlberechtigten Gemeindemitglieder, mindestens aber von 25 Personen, unterstützt
  werden.“

## Geltungsbeginn

§§ 38 und 38b gelten in der heutigen Fassung (LGBl. Nr. 55/2026) ab 31. Juli 2026. Davor galten `LOO40025957` (§ 38, ab
1. Juli 2025) und `LOO40019334` (§ 38b, ab 1. Jänner 2019): dieselben Schwellen, aber die Initiative schloss die
Herbeiführung einer Volksbefragung durch Gemeinderatsbeschluss noch nicht aus, der Wortlaut der Frage war am Tag nach
dem Antrag kundzumachen, die Unterstützungen zählten binnen vier Wochen ohne Abzug der Tage ohne Dienstbetrieb, der Tag der
Volksbefragung war binnen einer Woche festzusetzen, und die Initiative brauchte die Unterschriften schon mit dem Antrag.
§ 38a gilt in der modellierten Fassung ab 1. September 2025. Jede Funktion nimmt den maßgeblichen Tag und antwortet für einen
früheren Tag mit `none`.

**Übergang** (LGBl. Nr. 55/2026 Art VII Abs 2, RIS `LGBLA_OB_20260730_55`, kundgemacht am 30. Juli 2026): ‚Auf
Volksbefragungen, deren Durchführung zum Zeitpunkt des Inkrafttretens dieses Landesgesetzes bereits beantragt oder
beschlossen wurde, sowie auf Bürgerinnen- und Bürger-Initiativen, für die zum Zeitpunkt des Inkrafttretens dieses
Landesgesetztes bereits Unterschriften geleistet wurden, ist dieses Landesgesetz nicht anzuwenden.‘ Für eine vor dem
31. Juli 2026 beantragte Volksbefragung rechnet das Modell daher durchgehend die alte Fassung, bei der Initiative kommt es
auf die Eingabe an, ob vorher schon unterschrieben wurde. Die alte Fassung kannte weder die Zurückweisung mit Bescheid noch
das Zurückziehen des Antrags (`none`).

## Rechtsprechung

Abfragen am 26. Dezember 2026 (RIS-API, VwGH und VfGH): Norm ‚OÖ GemO‘ und ‚GdO OÖ 1990‘ §§ 38 und 38b: 0 Treffer. Beim
LVwG ergab die Suche in den Entscheidungstexten (‚Oö. Gemeindeordnung Volksbefragung‘, ‚Oö. GemO Initiative
Unterstützungserklärungen‘) nur LVwG-950033/8/FI/KHU vom 29. 5. 2015 zum Statut für die Landeshauptstadt Linz. Zu §§ 38 und
38b wurde keine Entscheidung gefunden.

## Befunde

* Die Zahl der nötigen Unterstützungen für eine Volksbefragung sinkt nie, wenn die Gemeinde größer wird
  (`mindestzahl_monoton`), und ist nie höher als 1.400 (`mindestzahl_hoechstens`). In Gemeinden mit 834 bis 1.000
  Wahlberechtigten genügen 150, obwohl 18 % mehr wären (`hundertfuenfzig_genuegen`).
* Nach den beiden Formeln bräuchte die Initiative (2 %, ohne Obergrenze) ab mehr als 70.000 Wahlberechtigten mehr
  Unterschriften als die Volksbefragung (`initiative_ueber_befragung`). Die Statutarstädte haben eigene Statute; für die
  Gemeinden dieser Gemeindeordnung bleibt das eine Aussage über die Formeln.

## Lesarten

* „18 % … der Anzahl“: die kleinste ganze Zahl, die mindestens 18 % ist.
* „innerhalb von vier Wochen ab dem Tag der Kundmachung“: bis zum 28. Tag nach der Kundmachung; `ohneDienst` ist die Zahl aller nicht
  einzurechnenden Tage in der so verlängerten Frist, also auch die Samstage, Sonntage und Feiertage, wenn das Amt dann keinen
  Dienstbetrieb hat.
* „ab dem 14. Tag nach dem Stichtag für die Dauer von zehn Tagen“: der 14. bis 23. Tag nach dem Stichtag.

## Nicht modelliert

* @nicht-modelliert p38/abs4/satz1: Einbringung des Antrags persönlich mit Niederschrift: Form, ohne eigene Zahl oder Frist.
* @nicht-modelliert p38/abs4/satz3: nur Änderungsvermerk.
* @nicht-modelliert p38/abs4/satz4: nur Änderungsvermerk.
* @nicht-modelliert p38/abs9/satz3: nur Änderungsvermerk.
* @nicht-modelliert p38/abs9/satz4: nur Änderungsvermerk.
* § 38 Abs 10 Satz 2 und 3: Stimmberechtigt ist, wer nach § 17 Oö. Kommunalwahlordnung zum Gemeinderat wählen darf; Stimmlisten.
  Eine Bindung des Gemeinderates an das Ergebnis der Befragung regelt § 38 nicht und ist nicht modelliert.
* Die COVID-19-Fristengesetze 2020 (die modellierten Fassungen beginnen erst 2019 bzw. 2025).
* @nicht-modelliert p38/abs9/satz1: Stichtag nicht vor der Kundmachung des Befragungstages: Festsetzung durch den Gemeinderat.
* @nicht-modelliert p38/abs11: Stimmzettel, darunter die Regel für mehrere Stimmzettel in einem Kuvert (hier ausgelassen; das
  Tiroler Gegenstück ist als `TirGO.Volksrechte.kuvertStimme` modelliert), und Verweise auf das Oö. Bürgerinnen- und
  Bürgerrechtegesetz.
* @nicht-modelliert p38/abs12: Wahlbehörden und sinngemäße Anwendung der Oö. Kommunalwahlordnung.
* @nicht-modelliert p38/abs13: Kundmachung des Ergebnisses und Aufnahme in die nächste Tagesordnung.
* @nicht-modelliert p38a/abs1: Information über Vorhaben: Wertung ohne Maß.
* @nicht-modelliert p38a/abs2: Art der Bekanntmachung, vom Gemeinderat festzulegen.
* @nicht-modelliert p38a/abs4: Vorbehalt anderer Rechtsvorschriften.
* § 38b Abs 3: Bezeichnung und Begründung des Antrags, Bevollmächtigte und die Rücknahme bis zur Beratung im Gemeinderat.
* @nicht-modelliert p38b/abs4: Ein gültiger Antrag kommt auf die Tagesordnung der nächsten Sitzung: Pflicht ohne Zahl oder Frist.
* @nicht-modelliert p38b/abs5: Kundmachung des Beratungsergebnisses.
* @nicht-modelliert p38b/abs6: Verweis auf § 33 Abs 1 Oö. BBRG.
-/

-- Modultabelle: §§ 38, 38a Abs 3, 38b Oö. GemO | `mindestzahl_monoton`, `initiative_ueber_befragung`

namespace AustrianLawLean.OoeGO.Volksrechte

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.GemeindeOrdnung.Sitzungsfristen
open AustrianLawLean.GemeindeOrdnung.Beschluss

/-- Beginn der Fassung der §§ 38 und 38b vor LGBl. Nr. 55/2026 (beim § 38b: die für die Schwelle maßgebende). -/
def beginnAlt38 : Datum := ⟨2025, 7, 1⟩
/-- Beginn der Fassung des § 38b vor LGBl. Nr. 55/2026. -/
def beginnAlt38b : Datum := ⟨2019, 1, 1⟩
/-- Beginn der Fassung LGBl. Nr. 55/2026. -/
def beginnNeu : Datum := ⟨2026, 7, 31⟩
/-- Beginn der modellierten Fassung des § 38a. -/
def beginn38a : Datum := ⟨2025, 9, 1⟩

/-- Die kleinste ganze Zahl, die mindestens `p` Prozent von `w` ist. -/
def anteil (p w : Nat) : Nat := (p * w + 99) / 100

/-! ## § 38 Abs 1: Mindestzahl der Unterstützungen -/

/-- § 38 Abs 1 Z 1 bis 3, je nach Zahl `w` der Wahlberechtigten der vorangegangenen Gemeinderatswahl.
@key 10000288/p38/abs1 -/
def mindestzahl (w : Nat) : Nat :=
  if w ≤ 1000 then min 150 (max 50 (anteil 18 w))
  else if w ≤ 10000 then min 900 (anteil 15 w)
  else min 1400 (anteil 9 w)

/-- § 38 Abs 1: Der Antrag hat genug Unterstützung. Mehr Unterstützungen als Wahlberechtigte sind unmöglich (`offen`). -/
def genugUnterstuetzt (unterstuetzungen w : Nat) (stichtag : Datum) : Option Wertung :=
  seit beginnAlt38 stichtag (pruefeZahl unterstuetzungen w (decide (mindestzahl w ≤ unterstuetzungen)))

theorem mindestzahl_grenzen :
    mindestzahl 200 = 50 ∧ mindestzahl 500 = 90 ∧ mindestzahl 1000 = 150 ∧ mindestzahl 1001 = 151 ∧
    mindestzahl 6000 = 900 ∧ mindestzahl 10000 = 900 ∧ mindestzahl 10001 = 901 ∧ mindestzahl 20000 = 1400 := by
  decide

/-- Die Mindestzahl ist nie höher als 1.400. -/
theorem mindestzahl_hoechstens (w : Nat) : mindestzahl w ≤ 1400 := by
  unfold mindestzahl
  split
  · omega
  · split <;> omega

/-- Ist die Gemeinde größer, sind nie weniger Unterstützungen nötig (auch über die Klassengrenzen hinweg). -/
theorem mindestzahl_monoton (v w : Nat) (h : v ≤ w) : mindestzahl v ≤ mindestzahl w := by
  unfold mindestzahl anteil
  repeat' split
  all_goals omega

/-- Zwischen 834 und 1.000 Wahlberechtigten genügen 150 Unterstützungen, obwohl 18 % mehr wären. -/
theorem hundertfuenfzig_genuegen (w : Nat) (h1 : 834 ≤ w) (h2 : w ≤ 1000) : mindestzahl w = 150 ∧ 150 < anteil 18 w := by
  have h3 : 150 < anteil 18 w := by unfold anteil; omega
  refine ⟨?_, h3⟩
  unfold mindestzahl
  simp only [h2, ↓reduceIte]
  omega

example : mindestzahl 900 = 150 ∧ 150 < anteil 18 900 := hundertfuenfzig_genuegen 900 (by decide) (by decide)

/-! ## § 38 Abs 2 und 3: Gegenstand und Frage -/

/-- § 38 Abs 2 und 3: ausgeschlossen sind Bestellung und Wahl von Organen, Angelegenheiten der Bediensteten und
Angelegenheiten, die ausschließlich eine konkrete individuelle behördliche Entscheidung betreffen; die Frage muss mit „Ja“ oder
„Nein“ beantwortbar sein. Ob die Sache in den Aufgabenbereich des Gemeinderates fällt, ist eine Eingabe.
@key 10000288/p38/abs2
@key 10000288/p38/abs3 -/
def befragungZulaessig (aufgabenbereichGemeinderat organwahl bedienstete nurEinzelentscheidung jaNein : Bool)
    (stichtag : Datum) : Option Wertung :=
  seit beginnAlt38 stichtag <|
    Wertung.ofBool (aufgabenbereichGemeinderat && !organwahl && !bedienstete && !nurEinzelentscheidung && jaNein)

/-! ## § 38 Abs 4 bis 9: Ablauf -/

/-- § 38 Abs 4 Satz 2: Kundmachung der Frage binnen zwei Wochen nach der Einbringung, außer es ergeht ein Bescheid nach Abs 6
(`bescheidNachAbs6` ist dessen Tag, binnen zwei Wochen nach Einlangen): dann ist nichts kundzumachen (`none`). In der Fassung
davor am Tag nach der Einbringung.
@key 10000288/p38/abs4/satz2 -/
def kundmachungRechtzeitig (einbringung kundmachung : Datum) (bescheidNachAbs6 : Option Datum) : Option Wertung :=
  if Datum.le beginnNeu einbringung then
    if bescheidNachAbs6.any (fun b => binnenTagen einbringung b 14 == .ja) then none
    else some (binnenTagen einbringung kundmachung 14)
  else seit beginnAlt38 einbringung <| if einbringung = kundmachung then .nein else binnenTagen einbringung kundmachung 1

/-- § 38 Abs 5: Unterstützungserklärung binnen vier Wochen ab der Kundmachung, seit LGBl. Nr. 55/2026 ohne die `ohneDienst`
Tage, an denen das Gemeindeamt keinen Dienstbetrieb hat (auch Wochenenden und Feiertage zählen dazu).
@key 10000288/p38/abs5 -/
def unterstuetzungRechtzeitig (einbringung kundmachung erklaerung : Datum) (ohneDienst : Nat) : Option Wertung :=
  if Datum.le beginnNeu einbringung then some (binnenTagen kundmachung erklaerung (28 + ohneDienst))
  else seit beginnAlt38 einbringung (binnenTagen kundmachung erklaerung 28)

/-- § 38 Abs 6: Zurückweisung eines unzulässigen Antrags binnen zwei Wochen nach Einlangen bzw. nach Ablauf der vierwöchigen
Frist (`ausloeser`). Für Anträge vor dem 31. Juli 2026 gibt es diese Regel nicht (`none`).
@key 10000288/p38/abs6 -/
def zurueckweisungRechtzeitig (einbringung ausloeser bescheid : Datum) : Option Wertung :=
  seit beginnNeu einbringung (binnenTagen ausloeser bescheid 14)

/-- § 38 Abs 7: Zurückziehen geht schriftlich bis zum Beschluss des Gemeinderates auf Durchführung; Bedingungen sind
unwirksam. Der Gemeinderat kann dennoch eine Volksbefragung beschließen. Für Anträge vor dem 31. Juli 2026 `none`.
@key 10000288/p38/abs7 -/
def zurueckziehbar (schriftlich beschlussGefasst : Bool) (einbringung : Datum) : Option Wertung :=
  seit beginnNeu einbringung (Wertung.ofBool (schriftlich && !beschlussGefasst))

/-- § 38 Abs 8: Nach Erreichen der Mindestzahl beschließt der Gemeinderat in der darauffolgenden Sitzung, spätestens nach sechs
Wochen. In der Fassung davor war der Tag der Befragung spätestens eine Woche danach festzusetzen.
@key 10000288/p38/abs8 -/
def beschlussRechtzeitig (einbringung erreicht beschluss : Datum) (darauffolgendeSitzung : Bool) : Option Wertung :=
  if Datum.le beginnNeu einbringung then
    some (Wertung.und (Wertung.ofBool darauffolgendeSitzung) (binnenTagen erreicht beschluss 42))
  else seit beginnAlt38 einbringung (binnenTagen erreicht beschluss 7)

/-- § 38 Abs 9 Satz 2: Befragungstag ist ein Sonntag oder gesetzlicher Feiertag nach Abschluss der Stimmlisten.
@key 10000288/p38/abs9/satz2 -/
def befragungstagZulaessig (feiertag nachAbschlussStimmlisten : Bool) (tag : Datum) : Option Wertung :=
  seit beginnAlt38 tag (Wertung.ofBool ((tag.wochentag == 6 || feiertag) && nachAbschlussStimmlisten))

/-- § 38 Abs 10: erster und letzter Tag der Einsicht in die Stimmlisten.
@key 10000288/p38/abs10 -/
def einsichtZeitraum (einbringung stichtag : Datum) : Option (Datum × Datum) :=
  seit beginnNeu einbringung (stichtag.plusTage 14, stichtag.plusTage 23)

theorem einsicht_beispiel : einsichtZeitraum ⟨2026, 8, 3⟩ ⟨2026, 9, 1⟩ = some (⟨2026, 9, 15⟩, ⟨2026, 9, 24⟩) ∧
    einsichtZeitraum ⟨2026, 7, 20⟩ ⟨2026, 9, 1⟩ = none := by decide +kernel

/-! ## § 38a: Gemeindeversammlung zur Information -/

/-- § 38a Abs 3: Soll in einer Gemeindeversammlung informiert werden, ist sie mindestens zwei Wochen vorher einzuberufen.
@key 10000288/p38a/abs3 -/
def versammlungEinberufenRechtzeitig (versammlung einberufen : Datum) : Option Wertung :=
  seit beginn38a einberufen (vorDemTagRueckwaerts versammlung einberufen 14)

/-! ## § 38b: Bürgerinnen- und Bürger-Initiative -/

/-- § 38b Abs 1 Satz 2 (bis LGBl. Nr. 55/2026: Abs 3): 2 % der Wahlberechtigten, mindestens 25 Personen.
@key 10000288/p38b/abs1 -/
def initiativeMindestzahl (w : Nat) : Nat := max 25 (anteil 2 w)

def initiativeGenugUnterstuetzt (unterstuetzungen w : Nat) (stichtag : Datum) : Option Wertung :=
  seit beginnAlt38b stichtag (pruefeZahl unterstuetzungen w (decide (initiativeMindestzahl w ≤ unterstuetzungen)))

theorem initiative_grenzen :
    initiativeMindestzahl 1000 = 25 ∧ initiativeMindestzahl 1250 = 25 ∧ initiativeMindestzahl 1251 = 26 := by decide

/-- § 38b Abs 1 Satz 1 und Abs 2: Verlangt wird Erlassung, Änderung oder Aufhebung eines Beschlusses des Gemeinderates im
eigenen Wirkungsbereich; ausgeschlossen sind die Gegenstände des Abs 2. Die Herbeiführung einer Volksbefragung durch
Gemeinderatsbeschluss ist erst seit LGBl. Nr. 55/2026 ausgeschlossen. `unterschriftenVorNeu` sagt, ob vor dem 31. Juli 2026
schon Unterschriften geleistet wurden; dann gilt die alte Fassung weiter (Art VII Abs 2). `stichtag` ist der Tag der
Beurteilung.
@key 10000288/p38b/abs2 -/
def initiativeZulaessig (beschlussGemeinderatEigenerBereich organwahl befragungPerBeschluss bedienstete
    nurEinzelentscheidung unterschriftenVorNeu : Bool) (einbringung stichtag : Datum) : Option Wertung :=
  seit beginnAlt38b einbringung <|
    Wertung.und (Wertung.ofBool (beschlussGemeinderatEigenerBereich && !organwahl && !bedienstete && !nurEinzelentscheidung))
      (Wertung.ofBool (!befragungPerBeschluss || unterschriftenVorNeu || Datum.lt stichtag beginnNeu))

/-- § 38b Abs 3: acht Wochen für die Unterstützungen, sinngemäß nach § 38 Abs 5 ohne die Tage ohne Dienstbetrieb (Lesart: die
Verweisung auf Abs 4 bis 7 erfasst auch diesen Satz). Vor LGBl. Nr. 55/2026 gab es keine Sammelfrist (`none`).
@key 10000288/p38b/abs3 -/
def initiativeUnterstuetzungRechtzeitig (kundmachung erklaerung : Datum) (ohneDienst : Nat) : Option Wertung :=
  seit beginnNeu kundmachung (binnenTagen kundmachung erklaerung (56 + ohneDienst))

/-- Ab mehr als 70.000 Wahlberechtigten verlangt die Formel für die Initiative mehr Unterschriften als die für die
Volksbefragung. -/
theorem initiative_ueber_befragung (w : Nat) (h : 70001 ≤ w) : mindestzahl w < initiativeMindestzahl w := by
  have h1 := mindestzahl_hoechstens w
  have h2 : 1400 < initiativeMindestzahl w := by unfold initiativeMindestzahl anteil; omega
  omega

example : mindestzahl 80000 < initiativeMindestzahl 80000 := initiative_ueber_befragung 80000 (by decide)

example : genugUnterstuetzt 150 900 ⟨2026, 12, 1⟩ = some .ja ∧ genugUnterstuetzt 149 900 ⟨2026, 12, 1⟩ = some .nein ∧
    genugUnterstuetzt 150 900 ⟨2025, 6, 30⟩ = none ∧ genugUnterstuetzt 901 900 ⟨2026, 12, 1⟩ = some .offen := by decide +kernel
example : initiativeGenugUnterstuetzt 25 1000 ⟨2026, 12, 1⟩ = some .ja ∧
    initiativeGenugUnterstuetzt 24 1000 ⟨2026, 12, 1⟩ = some .nein := by decide +kernel
example : befragungZulaessig true false false false true ⟨2026, 12, 1⟩ = some .ja ∧
    befragungZulaessig true true false false true ⟨2026, 12, 1⟩ = some .nein := by decide +kernel
-- Kundmachung der Frage: nach neuer Fassung binnen zwei Wochen, nach alter am Tag nach dem Antrag (auch nach dem 30. Juli)
example : kundmachungRechtzeitig ⟨2026, 9, 1⟩ ⟨2026, 9, 15⟩ none = some .ja ∧
    kundmachungRechtzeitig ⟨2026, 9, 1⟩ ⟨2026, 9, 16⟩ none = some .nein ∧
    kundmachungRechtzeitig ⟨2026, 9, 1⟩ ⟨2026, 9, 16⟩ (some ⟨2026, 9, 10⟩) = none ∧
    kundmachungRechtzeitig ⟨2026, 9, 1⟩ ⟨2026, 9, 16⟩ (some ⟨2026, 9, 30⟩) = some .nein ∧
    kundmachungRechtzeitig ⟨2026, 6, 1⟩ ⟨2026, 6, 2⟩ none = some .ja ∧
    kundmachungRechtzeitig ⟨2026, 6, 1⟩ ⟨2026, 6, 1⟩ none = some .nein ∧
    kundmachungRechtzeitig ⟨2026, 6, 1⟩ ⟨2026, 6, 3⟩ none = some .nein ∧
    kundmachungRechtzeitig ⟨2026, 7, 30⟩ ⟨2026, 7, 31⟩ none = some .ja := by decide +kernel
-- Amt von Montag bis Freitag: fünf Wochenenden (zehn Tage) zählen nicht, die Frist endet am 9. Oktober
example : unterstuetzungRechtzeitig ⟨2026, 9, 1⟩ ⟨2026, 9, 1⟩ ⟨2026, 10, 9⟩ 10 = some .ja ∧
    unterstuetzungRechtzeitig ⟨2026, 9, 1⟩ ⟨2026, 9, 1⟩ ⟨2026, 10, 12⟩ 10 = some .nein ∧
    unterstuetzungRechtzeitig ⟨2026, 6, 1⟩ ⟨2026, 6, 1⟩ ⟨2026, 7, 1⟩ 10 = some .nein ∧
    unterstuetzungRechtzeitig ⟨2026, 7, 20⟩ ⟨2026, 7, 21⟩ ⟨2026, 8, 18⟩ 0 = some .ja := by decide +kernel
example : zurueckweisungRechtzeitig ⟨2026, 9, 1⟩ ⟨2026, 9, 1⟩ ⟨2026, 9, 15⟩ = some .ja ∧
    zurueckweisungRechtzeitig ⟨2026, 7, 20⟩ ⟨2026, 8, 17⟩ ⟨2026, 8, 31⟩ = none := by decide +kernel
example : zurueckziehbar true false ⟨2026, 8, 3⟩ = some .ja ∧ zurueckziehbar true true ⟨2026, 8, 3⟩ = some .nein ∧
    zurueckziehbar true false ⟨2026, 7, 20⟩ = none := by decide +kernel
example : beschlussRechtzeitig ⟨2026, 8, 3⟩ ⟨2026, 9, 1⟩ ⟨2026, 10, 13⟩ true = some .ja ∧
    beschlussRechtzeitig ⟨2026, 8, 3⟩ ⟨2026, 9, 1⟩ ⟨2026, 10, 14⟩ true = some .nein ∧
    beschlussRechtzeitig ⟨2026, 8, 3⟩ ⟨2026, 9, 1⟩ ⟨2026, 9, 8⟩ false = some .nein ∧
    beschlussRechtzeitig ⟨2026, 7, 1⟩ ⟨2026, 9, 1⟩ ⟨2026, 9, 8⟩ true = some .ja := by decide +kernel
example : befragungstagZulaessig false true ⟨2026, 11, 1⟩ = some .ja ∧
    befragungstagZulaessig false true ⟨2026, 11, 2⟩ = some .nein := by decide +kernel
example : versammlungEinberufenRechtzeitig ⟨2026, 10, 15⟩ ⟨2026, 9, 30⟩ = some .ja ∧
    versammlungEinberufenRechtzeitig ⟨2026, 10, 15⟩ ⟨2026, 10, 5⟩ = some .nein := by decide +kernel
example : initiativeZulaessig true false false false false false ⟨2026, 12, 1⟩ ⟨2026, 12, 1⟩ = some .ja ∧
    initiativeZulaessig true false true false false false ⟨2026, 12, 1⟩ ⟨2026, 12, 1⟩ = some .nein ∧
    initiativeZulaessig true false true false false false ⟨2026, 6, 1⟩ ⟨2026, 6, 1⟩ = some .ja ∧
    initiativeZulaessig true false true false false true ⟨2026, 6, 1⟩ ⟨2026, 9, 1⟩ = some .ja ∧
    initiativeZulaessig true false true false false false ⟨2026, 6, 1⟩ ⟨2026, 9, 1⟩ = some .nein := by decide +kernel
-- 56 Tage mit Dienstbetrieb ab 1. September (Wochenenden und 26. Oktober zählen nicht): bis 19. November
example : initiativeUnterstuetzungRechtzeitig ⟨2026, 9, 1⟩ ⟨2026, 11, 19⟩ 23 = some .ja ∧
    initiativeUnterstuetzungRechtzeitig ⟨2026, 9, 1⟩ ⟨2026, 11, 20⟩ 23 = some .nein := by decide +kernel

-- Grenzfälle: Inkrafttreten am 31. Juli 2026, Tageszahlen beider Fassungen und jeder Ausschlussgrund der Initiative
example : kundmachungRechtzeitig ⟨2026, 7, 31⟩ ⟨2026, 8, 14⟩ none = some .ja ∧
    kundmachungRechtzeitig ⟨2026, 9, 1⟩ ⟨2026, 9, 16⟩ (some ⟨2026, 9, 15⟩) = none ∧
    kundmachungRechtzeitig ⟨2026, 9, 1⟩ ⟨2026, 9, 16⟩ (some ⟨2026, 9, 16⟩) = some .nein ∧
    kundmachungRechtzeitig ⟨2025, 6, 30⟩ ⟨2025, 7, 1⟩ none = none := by decide +kernel
example : unterstuetzungRechtzeitig ⟨2026, 6, 2⟩ ⟨2026, 6, 2⟩ ⟨2026, 6, 30⟩ 10 = some .ja ∧
    unterstuetzungRechtzeitig ⟨2026, 6, 2⟩ ⟨2026, 6, 2⟩ ⟨2026, 7, 1⟩ 10 = some .nein ∧
    unterstuetzungRechtzeitig ⟨2026, 7, 31⟩ ⟨2026, 7, 31⟩ ⟨2026, 9, 4⟩ 10 = some .ja ∧
    unterstuetzungRechtzeitig ⟨2025, 6, 30⟩ ⟨2025, 7, 1⟩ ⟨2025, 7, 2⟩ 0 = none := by decide +kernel
example : zurueckweisungRechtzeitig ⟨2026, 9, 1⟩ ⟨2026, 9, 1⟩ ⟨2026, 9, 16⟩ = some .nein := by decide +kernel
example : beschlussRechtzeitig ⟨2026, 7, 31⟩ ⟨2026, 9, 1⟩ ⟨2026, 9, 8⟩ false = some .nein ∧
    beschlussRechtzeitig ⟨2026, 6, 1⟩ ⟨2026, 9, 1⟩ ⟨2026, 9, 8⟩ true = some .ja ∧
    beschlussRechtzeitig ⟨2026, 6, 1⟩ ⟨2026, 9, 1⟩ ⟨2026, 9, 9⟩ true = some .nein ∧
    beschlussRechtzeitig ⟨2025, 6, 30⟩ ⟨2025, 9, 1⟩ ⟨2025, 9, 8⟩ true = none := by decide +kernel
example : initiativeZulaessig false false false false false false ⟨2026, 9, 1⟩ ⟨2026, 9, 1⟩ = some .nein ∧
    initiativeZulaessig true true false false false false ⟨2026, 9, 1⟩ ⟨2026, 9, 1⟩ = some .nein ∧
    initiativeZulaessig true false false true false false ⟨2026, 9, 1⟩ ⟨2026, 9, 1⟩ = some .nein ∧
    initiativeZulaessig true false false false true false ⟨2026, 9, 1⟩ ⟨2026, 9, 1⟩ = some .nein ∧
    initiativeZulaessig true false true false false false ⟨2026, 6, 1⟩ ⟨2026, 7, 31⟩ = some .nein := by decide +kernel

end AustrianLawLean.OoeGO.Volksrechte
