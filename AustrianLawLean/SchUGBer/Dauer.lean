import AustrianLawLean.Grundlagen.Datum

/-!
# Schulunterrichtsgesetz für Berufstätige, Kollegs und Vorbereitungslehrgänge: Höchstdauer, Wiederholung und erneute Aufnahme (§§ 5, 28, 31, 32 SchUG-BKV)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Bundesrecht konsolidiert, Gesamtfassung vom 24. Dezember 2026 (Abruf über die Webseite des RIS), CC BY 4.0.
Schulunterrichtsgesetz für Berufstätige, Kollegs und Vorbereitungslehrgänge – SchUG-BKV, BGBl. I Nr. 33/1997, Gesetzesnummer
`10010057`; letzte Änderung BGBl. I Nr. 105/2026. Dokumentnummern (NOR) der zitierten Bestimmungen in der Fassung vom
24. Dezember 2026 (RIS „gültig ab“): § 5 `NOR40136189` (ab 15. Februar 2012), § 28 `NOR40173235` (ab 4. August 2015),
§ 31 `NOR12126957` (ab 1. März 1997), § 32 `NOR40247618` (ab 1. November 2022), § 69 `NOR40282022` (ab 3. Dezember 2026).

Zitate (wörtlich):
* **§ 5 Abs 1 Z 3 SchUG-BKV:** „nicht den Besuch einer gleichen Ausbildung gemäß § 32 Abs. 1 Z 1 und 3 bis 7 dieses Bundesgesetzes
  beendet hat.“
* **§ 28 Abs 1 Satz 1 SchUG-BKV:** „Ein nicht erfolgreich abgeschlossenes Modul darf auf Antrag höchstens ein Mal in einem weiteren
  Halbjahr besucht werden.“
* **§ 28 Abs 2 Satz 1 SchUG-BKV:** „In besonders berücksichtigungswürdigen Fällen kann der Schulleiter eine weitere Wiederholung eines
  gemäß Abs. 1 besuchten und nicht erfolgreich abgeschlossenen Moduls bewilligen.“
* **§ 31 SchUG-BKV:** „Die Höchstdauer des Schulbesuches beträgt das Zweifache der vorgesehenen Ausbildungsdauer.“
* **§ 32 Abs 1 Z 1 bis 3 SchUG-BKV:** „Die Eigenschaft als Studierender einer Ausbildung endet: 1. mit erfolgreichem Abschluss (§ 27)
  der betreffenden Ausbildung, 2. mit dem Zeitpunkt einer schriftlich gegenüber der Schulleitung erklärten Abmeldung vom Schulbesuch,
  3. mit dem Zeitpunkt, in dem feststeht, dass ein Studierender im Falle des Weiterbesuches die gemäß § 31 zulässige Höchstdauer des
  Schulbesuches überschreitet,“
* **§ 32 Abs 1 Z 4 bis 7 SchUG-BKV (Gründe, nicht wörtlich zitiert):** Halbjahr ohne Mindestausmaß an Modulen (Z 4), Kolloquium nicht
  genügend (Z 5), Fernbleiben nach schriftlicher Aufforderung (Z 6), Rechtskraft eines Ausschlusses (Z 7).
* **§ 69 Abs 6 SchUG-BKV (Auszug, ältere Umstellung):** Die in Abs 6 genannten Bestimmungen „in der Fassung des Bundesgesetzes BGBl. I Nr. 53/2010
  treten mit 1. September 2010 in Kraft und finden an den einzelnen … Schulen nach Maßgabe einer … Verordnung … ab dem Schuljahr 2010/11 oder ab
  dem Schuljahr 2011/12 Anwendung“. Die heutigen Fassungen von § 5, § 28 und § 32 gelten nach dem RIS erst seit den unten genannten Tagen.
* **§ 69 Abs 7 SchUG-BKV (Auszug):** Die in der Fassung des Bundesgesetzes BGBl. I Nr. 9/2012 genannte Bestimmung § 5 Abs 1 Z 3 tritt
  „mit Ablauf des Tages der Kundmachung im Bundesgesetzblatt in Kraft“; das RIS gibt als Gültigkeitsbeginn den 15. Februar 2012 an.

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 24. Dezember 2026 beim Verwaltungsgerichtshof und Verfassungsgerichtshof mit dem Suchwort „Schulunterrichtsgesetz
für Berufstätige“ (Rechtssätze und Entscheidungstexte; 19 Vwgh-Treffer, 8 Vfgh-Treffer; davon zehn Vwgh-Entscheidungen gespeichert).
Gelesen wurden davon nur Ro 2023/10/0014 (Schulrecht, Klassenkonferenz) und Ra 2017/22/0098 (23. Mai 2018). In Ra 2017/22/0098 gibt das
Verwaltungsgericht an, dass für die Schulform »das Schulunterrichtsgesetz für Berufstätige, Kollegs und Vorbereitungslehrgänge (SchUG-BKV)
zur Anwendung« gelange; das ist die Sicht des Verwaltungsgerichts im Sachverhalt und kein Rechtssatz. Die übrigen gespeicherten
Entscheidungen sind nicht gelesen. Eine Abfrage gezielt zur Höchstdauer (§ 31) und zur Wiederholung (§ 28) ist im RIS-Abruf nicht
bestätigt; die Rechtsprechung zu diesen Paragraphen ist daher nicht geprüft. Was hier steht, ist Wortlaut.

## Befunde

* **Die Höchstdauer ist das Zweifache der vorgesehenen Semesterzahl (`weiterbesuchUeberschreitetHoechstdauer`, `hoechstdauer_grenze`):**
  Bei einer Ausbildung von acht Semestern (vier Jahre) ist die Höchstdauer sechzehn Semester: Der sechzehnte Semester kann noch besucht
  werden, ein Weiterbesuch nach sechzehn Semestern überschreitet sie. Die Einheit Semester ist eine Lesart (siehe Annahmen).
* **Ist die Höchstdauer einmal überschritten, bleibt sie überschritten (`hoechstdauer_monoton`):** Das ist keine Rechnung, die Einzelwerte
  nachzeichnet, sondern eine Eigenschaft der Grenze, die für alle Ausgangswerte gilt.
* **Wiederholen ist nach § 28 Abs 1 einmal auf Antrag möglich (`wiederholung_einmal`):** Ohne Bewilligung nach § 28 Abs 2 gibt es nach
  der ersten Wiederholung keine weitere. Mit Bewilligung des Schulleiters in besonders berücksichtigungswürdigen Fällen ist eine weitere
  Wiederholung möglich; das Modell bildet diese Bewilligung nicht ab, deshalb gibt `darfWiederholen` nur die Regel des Absatzes 1 wieder.
* **Erneute Aufnahme nach einer Beendigung ist für ordentliche Studierende nur nach einer Abmeldung möglich (`nur_abmeldung_wiederaufnahme`):**
  Nach § 5 Abs 1 Z 3 wird als ordentlicher Studierender nicht aufgenommen, wer die gleiche Ausbildung durch Abschluss, Höchstdauer,
  Leistungsmangel, Fernbleiben oder Ausschluss beendet hat. Die Abmeldung (Z 2) ist die einzige Beendigung, die diese Sperre nicht auslöst.
  Das gilt nur für ordentliche Studierende (§ 5); die Aufnahme als außerordentlicher Studierender (§ 6) ist nicht modelliert. Das Ja nach
  einer Abmeldung setzt voraus, dass die Aufnahmevoraussetzungen des § 5 Abs 1 Z 1 und 2 erfüllt sind.
* **Die Stichtage der Fassungen zählen (`wiederholenStichtag`, `erneuteAufnahmeStichtag`, `hoechstdauerStichtag`):** Wiederholt wird am Datum
  des Antrags (Fassung von § 28 ab 4. August 2015), die erneute Aufnahme wird am Tag des Aufnahmeantrags nach § 5 Abs 1 Z 3 (ab 15. Februar 2012)
  geprüft, die Beendigung muss nach § 32 Abs 1 in der Fassung ab 1. November 2022 liegen. Vor diesen Tagen gibt das Modell kein Ergebnis aus
  (`none`), weil es die früheren Fassungen nicht geprüft hat; das ist eine Grenze des Modells, nicht des Gesetzes.

**Annahmen (Lesarten):** (1) „Höchstdauer … das Zweifache der vorgesehenen Ausbildungsdauer“ (§ 31) zählt in Semestern, wie „Halbjahr“ in
§ 28 und das Semester in § 4 Z 1 und 2. Die vorgesehene Dauer ist eine Eingabe in Semestern (vier Jahre sind acht Semester). (2) Der
Weiterbesuch ist ein weiteres Semester nach den bisher besuchten; `bisher` zählt die Semester bis zum Zeitpunkt der Entscheidung. (3)
„Höchstens ein Mal“ (§ 28 Abs 1) zählt die Wiederholungen eines Moduls; die Bewilligung nach Absatz 2 ist nicht modelliert. (4) „Gleiche
Ausbildung“ (§ 5 Abs 1 Z 3) ist die Ausbildung derselben Schulart, Schulform und Fachrichtung; das Modell kennt nur „dieselbe Ausbildung“
als Eingabe und unterscheidet nicht nach Fachrichtung.

## Nicht modelliert

* § 5 Abs 1 Z 1 und 2 (gesetzliche Aufnahmevoraussetzungen, Eignung und Schularzt-Gutachten) und Abs 2 (Verweis auf § 28 Abs 3 bis 5 SchUG);
  Abs 3 (Einstufungsprüfung für weiterführende Semester).
* § 6 (außerordentliche Studierende), § 7 bis § 10 (Aufnahmsverfahren, Prüfungstermine, Prüfungsergebnis).
* § 26 (Berechtigung zum Aufsteigen), § 27 (erfolgreicher Abschluss, Modulbeurteilung), § 28 Abs 2 (Bewilligung einer weiteren Wiederholung
  durch den Schulleiter, Kolloquium), § 30 (Anrechnung bei Übertritt), § 33 bis § 42 (abschließende Prüfungen; für § 33 Abs 3 Z 1 und Abs 5
  gilt nach § 69 Abs 23 Z 2 der Haupttermin 2026).
* § 32 Abs 1 Z 4 bis 7 (Halbjahresregel, Kolloquium, Fernbleiben, Ausschluss): nur als Liste der Beendigungsgründe, nicht mit ihren Fristen
  (zweiwöchige Frist des § 45, Mindeststundenzahl von 10 Wochenstunden). § 32 Abs 2 (Zeugnis, Schulbesuchsbestätigung) und Abs 4 (Privatschulen).
* § 45 (Fernbleiben) und § 46 (Ausschluss), § 69 Abs 6 mit allen Bestimmungen, die die Verordnung nach 2010 umstellt, außer den hier genannten.
* Die Novelle BGBl. I Nr. 105/2026: Sie ändert § 34 Abs 2 Z 1, § 38 Abs 2, § 42 Abs 6 Z 3, § 20 Abs 2 und 5, § 23 Abs 7, § 37 Abs 1, § 40 Abs 1
  und § 62 Abs 3; die Bestimmungen dieses Moduls sind nicht darunter. Das Übergangsrecht dieser Novelle steht in § 69 Abs 25 und ist nicht
  geprüft.

## Geltungsbeginn

Die Prüfungen gelten für die Fassung vom 24. Dezember 2026. Nach den Angaben des RIS zur Fassungsgeschichte gilt:
§ 5 seit 15. Februar 2012 (davor 1. September 2010 bis 14. Februar 2012, 1. September 2006 bis 31. August 2010 und 1. März 1997 bis
31. August 2006); § 28 seit 4. August 2015 (davor 15. Februar 2012 bis 3. August 2015, 1. September 2010 bis 14. Februar 2012 und
1. März 1997 bis 31. August 2010); § 32 seit 1. November 2022 (davor 4. August 2015 bis 31. Oktober 2022, 1. September 2010 bis
3. August 2015 und 1. März 1997 bis 31. August 2010); § 31 unverändert seit dem Inkrafttreten am 1. März 1997.
Die Stichtag-Funktionen `wiederholenStichtag`, `erneuteAufnahmeStichtag` und `hoechstdauerStichtag` geben für Ereignisse vor diesen Tagen
kein Ergebnis aus (`none`); die früheren Fassungen sind nicht geprüft.
-/

-- Modultabelle: §§ 5 Abs 1 Z 3, 28 Abs 1, 31, 32 Abs 1 SchUG-BKV (Höchstdauer, Wiederholung, erneute Aufnahme) | `hoechstdauer_grenze`, `nur_abmeldung_wiederaufnahme`, `wiederholung_einmal`

namespace AustrianLawLean.SchUGBer.Dauer

open AustrianLawLean.Grundlagen

/-! ## Höchstdauer (§ 31 und § 32 Abs 1 Z 3) -/

/-- § 31: Die Höchstdauer des Schulbesuches beträgt das Zweifache der vorgesehenen Ausbildungsdauer (in Semestern). -/
def hoechstdauerSemester (vorgesehen : Nat) : Nat := 2 * vorgesehen

/-- § 32 Abs 1 Z 3: Die Eigenschaft endet mit dem Zeitpunkt, in dem feststeht, dass der Weiterbesuch die Höchstdauer überschreitet.
    `bisher` ist die Zahl der bereits besuchten Semester; der Weiterbesuch wäre das Semester `bisher + 1`. -/
def weiterbesuchUeberschreitetHoechstdauer (vorgesehen bisher : Nat) : Bool :=
  decide (hoechstdauerSemester vorgesehen < bisher + 1)

/-- Stichtag: § 31 gilt in dieser Fassung seit dem Inkrafttreten am 1. März 1997 (RIS „gültig ab 01.03.1997“). Vor diesem Tag
    gibt es kein Ergebnis (`none`); `beginn` ist der Tag des Schulbesuchs, für den die Höchstdauer geprüft wird. -/
def hoechstdauerStichtag (beginn : Datum) (vorgesehen bisher : Nat) : Option Bool :=
  if Datum.le ⟨1997, 3, 1⟩ beginn then some (weiterbesuchUeberschreitetHoechstdauer vorgesehen bisher) else none

/-- Vor dem 1. März 1997 gibt es kein Ergebnis, danach das Ergebnis der Höchstdauer. -/
theorem hoechstdauer_zum_datum :
    hoechstdauerStichtag ⟨1996, 12, 31⟩ 8 15 = none ∧ hoechstdauerStichtag ⟨1997, 3, 1⟩ 8 16 = some true := by
  decide +kernel

/-- Achtsemestrige Ausbildung (vier Jahre): der sechzehnte Semester ist noch im Rahmen, der siebzehnte nicht mehr. -/
theorem hoechstdauer_grenze :
    weiterbesuchUeberschreitetHoechstdauer 8 15 = false ∧
      weiterbesuchUeberschreitetHoechstdauer 8 16 = true := by
  decide

/-- Eine einmal überschrittene Höchstdauer bleibt überschritten, für jede Ausbildungsdauer und jede Zahl besuchter Semester. -/
theorem hoechstdauer_monoton (vorgesehen bisher : Nat)
    (h : weiterbesuchUeberschreitetHoechstdauer vorgesehen bisher = true) :
    weiterbesuchUeberschreitetHoechstdauer vorgesehen (bisher + 1) = true := by
  unfold weiterbesuchUeberschreitetHoechstdauer hoechstdauerSemester at *
  simp only [decide_eq_true_eq] at *
  omega

/-- Beispiel: Die Höchstdauer ist bei einer Ausbildung von zwei Semestern vier Semester. -/
theorem hoechstdauer_beispiel_zwei_semester :
    hoechstdauerSemester 2 = 4 ∧ weiterbesuchUeberschreitetHoechstdauer 2 3 = false ∧
      weiterbesuchUeberschreitetHoechstdauer 2 4 = true := by
  decide

/-! ## Beendigungsgründe (§ 32 Abs 1) und erneute Aufnahme (§ 5 Abs 1 Z 3) -/

/-- Die sieben Gründe des § 32 Abs 1, in der Reihenfolge der Ziffern. -/
inductive Beendigung where
  | abschluss
  | abmeldung
  | hoechstdauer
  | halbjahrOhneMindestausmass
  | kolloquiumNichtGenuegend
  | fernbleiben
  | ausschluss
  deriving DecidableEq, Repr

/-- § 5 Abs 1 Z 3 für ordentliche Studierende: Nicht aufgenommen wird, wer den Besuch einer gleichen Ausbildung gemäß § 32 Abs 1
    Z 1 und 3 bis 7 beendet hat. Die Abmeldung (Z 2) sperrt die erneute Aufnahme nicht. -/
def sperrtErneuteAufnahme : Beendigung → Bool
  | .abmeldung => false
  | _ => true

/-- Die Sperre gilt für jede Beendigung außer der Abmeldung, und nur für sie fällt sie weg. -/
theorem nur_abmeldung_wiederaufnahme (g : Beendigung) :
    sperrtErneuteAufnahme g = false ↔ g = .abmeldung := by
  cases g <;> simp [sperrtErneuteAufnahme]

/-- Beispiele: nach einem Abschluss ist die Aufnahme gesperrt, nach einer Abmeldung nicht. -/
theorem beispiel_abschluss_und_abmeldung :
    sperrtErneuteAufnahme .abschluss = true ∧ sperrtErneuteAufnahme .abmeldung = false := by
  decide

/-- Stichtage der Fassungen: § 5 Abs 1 Z 3 gilt ab dem 15. Februar 2012 für den Aufnahmeantrag (`aufnahme`), § 32 Abs 1 ab dem
    1. November 2022 für die Beendigung (`beendigung`). Sonst gibt es kein Ergebnis (`none`). -/
def erneuteAufnahmeStichtag (aufnahme beendigung : Datum) (g : Beendigung) : Option Bool :=
  if Datum.le ⟨2012, 2, 15⟩ aufnahme && Datum.le ⟨2022, 11, 1⟩ beendigung then some (sperrtErneuteAufnahme g) else none

/-- Vor dem Stichtag des Aufnahmeantrags gibt es kein Ergebnis; ebenso vor dem Stichtag der Beendigung. -/
theorem erneuteAufnahme_stichtage :
    erneuteAufnahmeStichtag ⟨2012, 2, 14⟩ ⟨2023, 1, 1⟩ .abschluss = none ∧
      erneuteAufnahmeStichtag ⟨2013, 1, 1⟩ ⟨2022, 10, 31⟩ .abschluss = none ∧
      erneuteAufnahmeStichtag ⟨2013, 1, 1⟩ ⟨2022, 11, 1⟩ .abschluss = some true := by
  decide +kernel

/-! ## Wiederholen (§ 28 Abs 1) -/

/-- § 28 Abs 1 Satz 1: Ein nicht erfolgreich abgeschlossenes Modul darf auf Antrag höchstens ein Mal wiederholt werden.
    `bisherigeWiederholungen` zählt die bereits erfolgten Wiederholungen desselben Moduls; die Bewilligung nach § 28 Abs 2 ist nicht erfasst. -/
def darfWiederholen (bisherigeWiederholungen : Nat) : Bool :=
  decide (bisherigeWiederholungen < 1)

/-- Eine Wiederholung ist nach Absatz 1 einmal möglich, eine zweite nicht. -/
theorem wiederholung_einmal :
    darfWiederholen 0 = true ∧ darfWiederholen 1 = false := by
  decide

/-- Stichtag der Fassung von § 28 (ab dem 4. August 2015, RIS „gültig ab 04.08.2015“): am Tag des Antrags. Davor kein Ergebnis. -/
def wiederholenStichtag (antrag : Datum) (bisherigeWiederholungen : Nat) : Option Bool :=
  if Datum.le ⟨2015, 8, 4⟩ antrag then some (darfWiederholen bisherigeWiederholungen) else none

/-- Beispiel: am 4. August 2015 darf ein Modul nach keiner Wiederholung wiederholt werden, am 3. August 2015 gibt es kein Ergebnis. -/
theorem wiederholenStichtag_beispiel :
    wiederholenStichtag ⟨2015, 8, 4⟩ 0 = some true ∧ wiederholenStichtag ⟨2015, 8, 3⟩ 0 = none := by
  decide +kernel

/-! ## Die Sperre gilt nach dem Wortlaut auch für Abschluss und Höchstdauer -/

/-- Beispiel: Wer die Höchstdauer überschritten hat, ist nach § 5 Abs 1 Z 3 für dieselbe Ausbildung gesperrt. -/
theorem beispiel_hoechstdauer_gesperrt :
    sperrtErneuteAufnahme .hoechstdauer = true := by
  decide

end AustrianLawLean.SchUGBer.Dauer
