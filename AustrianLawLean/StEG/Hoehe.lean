import AustrianLawLean.StEG.Anspruch

/-!
# Haftentschädigung nach dem StEG 2005: Höhe pro Tag und Verfügbarkeit (§ 5 Abs 2, § 6, § 3 Abs 1 Z 1 StEG)

Fassung: RIS, geltende Fassung am 13. Dezember 2026, CC BY 4.0. Strafrechtliches Entschädigungsgesetz 2005 (Gesetzesnummer 20003749):
§ 3 (`NOR40124552`), § 5 (`NOR40124553`), § 6 (`NOR40057729`), § 13 (`NOR40124554`), § 14 (`NOR40124555`). Keine kundgemachte künftige Fassung gefunden. Die Beträge des § 5 Abs 2 gelten
für Freiheitsentzug, der nach dem 31. Dezember 2010 begonnen hat (vor 2011 gab es keinen gesetzlichen Rahmen, die Bemessung ist nicht modelliert; `StEG.Anspruch.regime`; § 13 Abs 3, § 14 Abs 3, Budgetbegleitgesetz 2011, BGBl. I Nr. 111/2010).

Zitate:
* **§ 5 Abs 1:** „Der Gegenstand und der Umfang des Ersatzes richten sich nach den Bestimmungen des ABGB. Der Schaden ist nur in Geld zu ersetzen.“
* **§ 5 Abs 2:** „Der Ersatzanspruch wegen des Entzugs der persönlichen Freiheit umfasst auch eine angemessene Entschädigung für die durch die Festnahme oder die Anhaltung erlittene Beeinträchtigung. Die Höhe dieser Entschädigung beläuft sich auf mindestens 20 Euro, höchstens aber 50 Euro pro Tag des Freiheitsentzugs. Bei der Beurteilung der Angemessenheit sind die Dauer der Anhaltung sowie die persönlichen Verhältnisse der geschädigten Person und deren Änderung durch die Festnahme oder Anhaltung zu berücksichtigen.“
* **§ 5 Abs 3:** „Ein Ersatzanspruch nach § 1 Abs. 1 unterliegt keiner bundesgesetzlich geregelten Abgabe.“
* **§ 3 Abs 1 Z 1:** „Eine Haftung des Bundes ist ausgeschlossen, soweit 1. in den Fällen der gesetzwidrigen Haft, der ungerechtfertigten Haft und der Wiederaufnahme mit einer nachfolgenden milderen Strafe oder weniger belastenden Maßnahme die Zeit der Anhaltung auf eine Strafe angerechnet wurde;“
* **§ 6:** „Ein Ersatzanspruch nach § 1 Abs. 1 ist Exekutions- oder Sicherungsmaßnahmen entzogen, außer zugunsten einer Forderung auf Leistung des gesetzlichen Unterhalts oder auf Ersatz von Unterhaltsaufwendungen, die die geschädigte Person nach dem Gesetz selbst hätte machen müssen (§ 1042 ABGB). Soweit Exekutions- und Sicherungsmaßnahmen ausgeschlossen sind, ist auch jede Verpflichtung und Verfügung der geschädigten Person durch Abtretung, Anweisung, Verpfändung oder durch ein anderes Rechtsgeschäft unter Lebenden unwirksam.“

## Rechtsprechung

Abfrage `ris.py judikatur "StEG 2005 §5"` und `"StEG 2005 §3"` (Justiz); zu § 6 wurde keine eigene Abfrage gestellt (kleine Bestimmung ohne Ermessen).
* **OGH RS0124097** (ECLI:AT:OGH0002:2008:RS0124097): »Der Umstand, dass ein nach den Bestimmungen des StEG Ersatzberechtigter bereits in der Vergangenheit das Haftübel kennen gelernt hat, führt - ohne Hinzukommen weiterer Umstände - grundsätzlich nicht dazu, die neu erlittene Haft geringer zu bewerten als jene von bislang von Haft beziehungsweise Vorstrafen verschonten Personen.« Der Rahmen (`rahmen`) hängt nur von den Tagen ab; wie das Gericht innerhalb des Rahmens bewertet, rechnet das Modell nicht.
* **OGH RS0134100** (ECLI:AT:OGH0002:2022:RS0134100): »Ein Ersatzanspruch analog § 2 Abs 1 Z 3 StEG 2005 im Fall einer nachträglichen Strafmilderung ist im Hinblick auf die Bestimmung des § 3 Abs 1 Z 1 StEG 2005 jedenfalls dann ausgeschlossen, wenn der Anspruchswerber bereits vor der nachträglichen (teil-)bedingten Strafnachsicht nach § 31a Abs 1 StGB, § 410 StPO die gesamte Strafhaft verbüßt hat.« Der Satz `ganz_angerechnet_nichts` zeigt den rechnerischen Kern (alle Tage auf die Strafe angerechnet); dass die Strafhaft selbst als ‚angerechnete Zeit‘ gilt, ist eine Anwendung des Rechtssatzes.

## Lesarten und Anwendungen (nicht im Wortlaut)

* **Anrechnung je Tag (Lesart, § 3 Abs 1 Z 1):** Das Gesetz schließt die Haftung aus, „soweit“ die Zeit der Anhaltung auf eine Strafe angerechnet wurde. Das Modell zieht die angerechneten Tage von den Tagen des Freiheitsentzugs ab und rechnet nur für den Rest den Betrag nach § 5 Abs 2. Das Gesetz sagt nicht ausdrücklich, dass „soweit“ so tageweise zu rechnen ist; OGH 1 Ob 32/16m rechnet ebenso (92 Tage nach Anrechnung einer dreimonatigen Freiheitsstrafe). Die Worte ‚mit einer nachfolgenden milderen Strafe oder weniger belastenden Maßnahme‘ liest das Modell als Beschreibung der Wiederaufnahme, nicht als Bedingung der Anrechnung in den anderen Fällen.
* **Rahmen vor Minderung (Lesart):** Ob eine Minderung nach § 3 Abs 2 oder § 4 Abs 1 unter 20 Euro je Tag führen darf, sagt § 5 Abs 2 nicht. `rahmen` und `imRahmenVorMinderung` beschreiben die Entschädigung ohne solche Minderung.
* **Tageszählung (Anwendung):** „pro Tag des Freiheitsentzugs“ nennt keine Regel für angefangene Tage. Das Modell nimmt die Tage als gegebene Zahl `tage`; wie ein Tag zu zählen ist, entscheidet es nicht.
* **Verfügungen nach § 6 Satz 2:** Über die Wirksamkeit außerhalb des § 6 sagt das Modell nichts (`nachParagraph6Unwirksam`).
* **Keine Haftart im Rahmen:** `rahmen` kennt die Haftart nicht. Einzugeben sind nur die Tage der Haftzeit, für die der Anspruch dem Grunde nach besteht; bei der Wiederaufnahme sind Untersuchungs- und Strafhaft getrennt zu prüfen (`StEG.Anspruch.Lage.haftzeit`, 1 Ob 116/17s).
* **Ergebnis nur mit Rahmen:** `rahmen` gibt `none` für einen Beginn vor 2011 und bei mehr angerechneten als verbrachten Tagen. § 3 Abs 1 Z 1 nennt die Wiederaufnahme nur „mit einer nachfolgenden milderen Strafe oder weniger belastenden Maßnahme“; nach Freispruch im wiederaufgenommenen Verfahren trägt der Aufrufer nach diesem Wortlaut keine angerechneten Tage ein.

## Befunde

* **Der Rahmen wächst linear mit den Tagen (`rahmenJeTag_additiv`, ohne Anrechnung):** Der Mindestbetrag für zwei Zeiträume ist die Summe der Mindestbeträge; ebenso der Höchstbetrag. Die Höhe hängt nicht an einem Gesamtbetrag, sondern an der Zahl der Tage.
* **Jeder angerechnete Tag nimmt Mindest- und Höchstbetrag (`rahmen_je_angerechnetem_tag`):** Wird die gesamte Zeit angerechnet, bleibt kein Betrag.
* **Grenzen (`grenze_ein_tag`):** Für einen Tag sind 20,00 Euro der kleinste und 50,00 Euro der größte Betrag; 19,99 und 50,01 Euro liegen außerhalb.
* **Grenzen des Befunds:** Der Rahmen betrifft nur die Entschädigung für die Beeinträchtigung durch den Freiheitsentzug (§ 5 Abs 2); der Ersatz des Vermögensschadens (§ 5 Abs 1) und die Minderung nach § 3 Abs 2 und § 4 sind nicht berechnet. Alle Sätze gelten für Freiheitsentzug ab 2011.

## Nicht modelliert

* Welcher Betrag innerhalb des Rahmens angemessen ist (Dauer, persönliche Verhältnisse und deren Änderung: Ermessen des Gerichts; `imRahmenVorMinderung` sagt nur, ob ein Betrag in diesem Rahmen liegt).
* Der Ersatz des Vermögensschadens nach den Regeln des ABGB (§ 5 Abs 1), die Abgabenfreiheit (§ 5 Abs 3), Zinsen.
* Die Anrechnung selbst (welche Zeit auf welche Strafe angerechnet wurde), die Tageszählung bei angefangenen Tagen, die Minderung nach § 3 Abs 2 und § 4 (`StEG.Anspruch.Minderung`).
* Die Bemessung für Freiheitsentzug vor 2011 (kein gesetzlicher Rahmen; 1 Ob 116/17s: »bis dahin keine Beschränkung«) und das Verhältnis zu den Beträgen des Art 7 PersFrBVG (`PersFrBVG.Genugtuung`).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 5 Abs 2, § 6, § 3 Abs 1 Z 1 StEG; OGH RS0124097, RS0134100 | `rahmen_je_angerechnetem_tag`, `grenze_ein_tag`

namespace AustrianLawLean.StEG.Hoehe

/-- § 5 Abs 2 Satz 2: Mindestbetrag der Entschädigung für die Beeinträchtigung je Tag des Freiheitsentzugs: 20 Euro, in Cent. -/
def mindestProTagCent : Nat := 2000

/-- § 5 Abs 2 Satz 2: Höchstbetrag der Entschädigung für die Beeinträchtigung je Tag des Freiheitsentzugs: 50 Euro, in Cent. -/
def hoechstProTagCent : Nat := 5000

/-- § 3 Abs 1 Z 1 (Lesart, tageweise): Die Tage des Freiheitsentzugs, für die noch eine Entschädigung zusteht: die Tage ohne die auf eine Strafe angerechneten. -/
def entschaedigungstage (tage angerechnet : Nat) : Nat := tage - angerechnet

/-- Der Rahmen für `tage` Entschädigungstage, ohne Zeitschranke. -/
def rahmenJeTag (entschaedigte : Nat) : Nat × Nat :=
  (mindestProTagCent * entschaedigte, hoechstProTagCent * entschaedigte)

/-- § 5 Abs 2 Satz 2 mit § 3 Abs 1 Z 1 (Lesart) und § 14 Abs 3: Mindest- und Höchstbetrag der Entschädigung für die Beeinträchtigung, in Cent, für einen Freiheitsentzug, der am `beginn` begonnen
    hat. `none` bei Beginn vor dem 1. Jänner 2011 (kein gesetzlicher Rahmen, nicht modelliert) oder bei mehr angerechneten als verbrachten Tagen (unmögliche Eingabe). -/
def rahmen (beginn : AustrianLawLean.AVG.Fristen.Datum) (tage angerechnet : Nat) : Option (Nat × Nat) :=
  if StEG.Anspruch.regime beginn = .bbg2011 ∧ angerechnet ≤ tage then some (rahmenJeTag (entschaedigungstage tage angerechnet)) else none

/-- § 5 Abs 2 Satz 2: Liegt der Betrag (Cent) im Rahmen vor einer Minderung (Lesart oben)? Der angemessene Betrag selbst ist Ermessen des Gerichts (Satz 3) und nicht berechnet. `none` ohne Rahmen. -/
def imRahmenVorMinderung (betragCent : Nat) (beginn : AustrianLawLean.AVG.Fristen.Datum) (tage angerechnet : Nat) : Option Bool :=
  (rahmen beginn tage angerechnet).map fun r => decide (r.1 ≤ betragCent) && decide (betragCent ≤ r.2)

/-- **Satz (Rahmen nicht leer):** Der Mindestbetrag ist nie größer als der Höchstbetrag; es gibt also immer einen zulässigen Betrag. -/
theorem rahmen_nichtleer (b : AustrianLawLean.AVG.Fristen.Datum) (tage a : Nat) (r : Nat × Nat) (h : rahmen b tage a = some r) : r.1 ≤ r.2 := by
  unfold rahmen at h
  split at h
  · simp only [Option.some.injEq, rahmenJeTag, mindestProTagCent, hoechstProTagCent] at h
    subst h
    dsimp only
    omega
  · simp at h

/-- **Satz (Linearität, § 5 Abs 2 „pro Tag“):** Der Rahmen für zwei Zeiträume ist die Summe der Rahmen (beide Grenzen). -/
theorem rahmenJeTag_additiv (a b : Nat) :
    (rahmenJeTag (a + b)).1 = (rahmenJeTag a).1 + (rahmenJeTag b).1 ∧ (rahmenJeTag (a + b)).2 = (rahmenJeTag a).2 + (rahmenJeTag b).2 := by
  simp only [rahmenJeTag, mindestProTagCent, hoechstProTagCent]
  omega

/-- **Satz (Anrechnung senkt den Rahmen, § 3 Abs 1 Z 1):** Mit mehr angerechneten Tagen ist keine der beiden Grenzen höher. -/
theorem anrechnung_senkt_rahmen (tage a a' : Nat) (h : a ≤ a') :
    (rahmenJeTag (entschaedigungstage tage a')).1 ≤ (rahmenJeTag (entschaedigungstage tage a)).1 ∧
    (rahmenJeTag (entschaedigungstage tage a')).2 ≤ (rahmenJeTag (entschaedigungstage tage a)).2 := by
  simp only [rahmenJeTag, entschaedigungstage, mindestProTagCent, hoechstProTagCent]
  omega

/-- **Satz (je angerechnetem Tag 20 bis 50 Euro weniger):** Ist `a + 1 ≤ tage`, nimmt ein weiterer angerechneter Tag genau den Mindest- und den Höchstbetrag eines Tages. -/
theorem rahmen_je_angerechnetem_tag (tage a : Nat) (h : a + 1 ≤ tage) :
    (rahmenJeTag (entschaedigungstage tage a)).1 = (rahmenJeTag (entschaedigungstage tage (a + 1))).1 + mindestProTagCent ∧
    (rahmenJeTag (entschaedigungstage tage a)).2 = (rahmenJeTag (entschaedigungstage tage (a + 1))).2 + hoechstProTagCent := by
  simp only [rahmenJeTag, entschaedigungstage, mindestProTagCent, hoechstProTagCent]
  omega

/-- **Satz (alles angerechnet; rechnerischer Kern zu RS0134100; ausgewiesen: folgt aus der Definition):** Ist die gesamte Zeit des Freiheitsentzugs angerechnet, bleibt kein Betrag. -/
theorem ganz_angerechnet_nichts (tage : Nat) : rahmenJeTag (entschaedigungstage tage tage) = (0, 0) := by
  simp [rahmenJeTag, entschaedigungstage]

/-- **Satz (Grenzen für einen Tag, beidseitig):** 19,99 Euro liegen außerhalb, 20,00 und 50,00 Euro innerhalb, 50,01 Euro außerhalb. -/
theorem grenze_ein_tag :
    imRahmenVorMinderung 1999 ⟨2026, 1, 1⟩ 1 0 = some false ∧ imRahmenVorMinderung 2000 ⟨2026, 1, 1⟩ 1 0 = some true ∧
    imRahmenVorMinderung 5000 ⟨2026, 1, 1⟩ 1 0 = some true ∧ imRahmenVorMinderung 5001 ⟨2026, 1, 1⟩ 1 0 = some false := by decide

/-- **Satz (Wert bestimmt das Ergebnis):** 100 Tage ohne Anrechnung: 2 000,00 bis 5 000,00 Euro; mit 40 angerechneten Tagen 60 Tage: 1 200,00 bis 3 000,00 Euro. -/
theorem beispiel_rahmen :
    rahmen ⟨2026, 1, 1⟩ 100 0 = some (200000, 500000) ∧ rahmen ⟨2026, 1, 1⟩ 100 40 = some (120000, 300000) := by decide

/-- **Satz (Anrechnung, Grenze):** Mit 99 angerechneten von 100 Tagen bleibt ein Tag (2 000 bis 5 000 Cent), mit 100 angerechneten Tagen nichts; 101 angerechnete Tage sind unmöglich. -/
theorem beispiel_anrechnung_grenze :
    rahmen ⟨2026, 1, 1⟩ 100 99 = some (2000, 5000) ∧ rahmen ⟨2026, 1, 1⟩ 100 100 = some (0, 0) ∧ rahmen ⟨2026, 1, 1⟩ 100 101 = none := by decide

/-- **Satz (§ 14 Abs 3, beide Seiten):** Für einen Beginn am 31. Dezember 2010 gibt es keinen Rahmen, am 1. Jänner 2011 schon. -/
theorem beispiel_rahmen_uebergang :
    rahmen ⟨2010, 12, 31⟩ 100 0 = none ∧ rahmen ⟨2011, 1, 1⟩ 100 0 = some (200000, 500000) := by decide

/-! ## Verfügbarkeit (§ 6) -/

/-- Für wen ein Gläubiger gegen den Ersatzanspruch vorgeht oder was er sich abtreten lässt (§ 6). -/
inductive Forderungsart where
  /-- „Forderung auf Leistung des gesetzlichen Unterhalts“. -/
  | gesetzlicherUnterhalt
  /-- „Ersatz von Unterhaltsaufwendungen, die die geschädigte Person nach dem Gesetz selbst hätte machen müssen (§ 1042 ABGB)“. -/
  | unterhaltsaufwendung1042
  /-- Jede andere Forderung. -/
  | sonstige
  deriving DecidableEq, Repr

/-- § 6 Satz 1: Exekutions- oder Sicherungsmaßnahmen gegen den Ersatzanspruch sind nur zugunsten einer Unterhaltsforderung nach den zwei genannten Arten zulässig. -/
def exekutionZulaessig : Forderungsart → Bool
  | .gesetzlicherUnterhalt => true
  | .unterhaltsaufwendung1042 => true
  | .sonstige => false

/-- § 6 Satz 2: Ist die Verfügung der geschädigten Person durch Abtretung, Anweisung, Verpfändung oder ein anderes Rechtsgeschäft unter Lebenden **nach § 6** unwirksam? Ja, soweit Exekution
    ausgeschlossen ist. `false` sagt nur, dass § 6 sie nicht unwirksam macht, nicht, dass sie wirksam ist. -/
def nachParagraph6Unwirksam (f : Forderungsart) : Bool := !exekutionZulaessig f

/-- **Satz (nur der Unterhalt; ausgewiesen: folgt aus der Definition):** Exekution gegen den Ersatzanspruch ist genau dann zulässig, wenn es um gesetzlichen Unterhalt oder den Ersatz nach § 1042 ABGB geht. -/
theorem exekution_nur_unterhalt (f : Forderungsart) :
    exekutionZulaessig f = true ↔ (f = .gesetzlicherUnterhalt ∨ f = .unterhaltsaufwendung1042) := by
  cases f <;> simp [exekutionZulaessig]

/-- **Satz (Verfügung folgt der Exekution, § 6 Satz 2):** Eine Abtretung zugunsten einer sonstigen Forderung ist nach § 6 unwirksam; zugunsten des gesetzlichen Unterhalts macht § 6 sie nicht unwirksam. -/
theorem abtretung_sonstige_unwirksam :
    nachParagraph6Unwirksam .sonstige = true ∧ nachParagraph6Unwirksam .gesetzlicherUnterhalt = false := by decide

end AustrianLawLean.StEG.Hoehe
