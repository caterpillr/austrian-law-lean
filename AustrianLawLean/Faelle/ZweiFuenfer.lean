import AustrianLawLean.SchUG.Aufsteigen
import AustrianLawLean.SchUG.Widerspruch
import AustrianLawLean.SchUG.Jahresbeurteilung
import AustrianLawLean.SchUG.Wiederholungspruefung
import AustrianLawLean.SchUG.Zeugnisse
import AustrianLawLean.SchPflG.Schulpflicht
import AustrianLawLean.APflG.Ausbildungspflicht

/-!
# Fall 2.1: Zwei Fünfer im Juni

## Sachverhalt

Lena ist am 3. November 2010 geboren und geht in die 5. Klasse einer AHS (9. Schulstufe, ganzjährige
Oberstufe). Im Jahreszeugnis im Juli 2026 hat sie in Mathematik und in Latein ein „Nicht genügend“,
in Deutsch ein „Genügend“. Im Vorjahr hatte sie in keinem Gegenstand ein „Nicht genügend“; Mathematik
und Latein gibt es auch in der 10. Schulstufe. Zu Beginn des Schuljahres 2026/27 legt sie die
Wiederholungsprüfungen ab: In Mathematik besteht sie („Genügend“), in Latein nicht. Darf sie mit dem
einen verbliebenen „Nicht genügend“ aufsteigen? Die Klassenkonferenz verneint. Was kann die Familie
tun? Wie ist es, wenn Lena in Latein schon im Vorjahr ein „Nicht genügend“ hatte, und wie, wenn sie im
Juni drei „Nicht genügend“ gehabt hätte? Und was gilt für sie, wenn sie die Schulstufe wiederholen
muss: Ist sie dann überhaupt noch schulpflichtig?

## Was der Fall zeigt

Der Fall verbindet vier Gesetze: Schulunterrichtsgesetz (Aufsteigen, Wiederholungsprüfung, Wiederholen,
Widerspruch), Schulpflichtgesetz (neun Schuljahre) und Ausbildungspflichtgesetz (Pflicht bis 18).

* **Zwei Fünfer sind zu viel, ein Fünfer ist verhandelbar (`teil1_juni`):** Mit zwei „Nicht genügend“ im
  Jahreszeugnis gibt es keine Berechtigung zum Aufsteigen, was die Klassenkonferenz auch feststellt
  (`zwei_nicht_genuegend_nie`); aber die Wiederholungsprüfung in beiden Gegenständen ist zulässig.
* **Nach der Wiederholungsprüfung entscheidet § 25 Abs 2 (`teil2_herbst`):** Bestanden ist Mathematik,
  Latein nicht. Das neue Jahreszeugnis (§ 22 Abs 6) hat ein „Nicht genügend“. Stellt die
  Klassenkonferenz die Voraussetzungen zur erfolgreichen Teilnahme fest, darf Lena aufsteigen, sonst
  nicht (Parameter, pädagogisches Ermessen).
* **Widerspruch binnen fünf Tagen (`teil3_widerspruch`):** Gegen die Entscheidung, nach Ablegung der
  Wiederholungsprüfung zum Aufsteigen nicht berechtigt zu sein, ist Widerspruch zulässig (§ 71 Abs 2 lit c bb).
  Er ist schriftlich, nicht per E-Mail, bei der Schule und binnen fünf Tagen einzubringen; mit dem
  Einbringen tritt die Entscheidung außer Kraft. Wird die „Nicht genügend“-Note in Latein nach
  Überprüfung oder kommissioneller Prüfung auf „Genügend“ berichtigt, ist die Schulstufe erfolgreich;
  wird sie bestätigt, bleibt es bei der Nichtberechtigung, und Lena darf die Schulstufe wiederholen
  (§ 27 Abs 1), wenn die Höchstdauer nicht überschritten wird.
* **Dasselbe Fach zweimal (`teil4_vorjahr`):** Hatte Lena in Latein schon im Vorjahr ein „Nicht
  genügend“, hilft ihr § 25 Abs 2 nicht, auch wenn die Klassenkonferenz zustimmen wollte.
* **Drei Fünfer (`teil5_drei`):** Mit drei „Nicht genügend“ gibt es keine Wiederholungsprüfung nach
  § 23 Abs 1 und keine Berechtigung; Wiederholen der Schulstufe bleibt (die Sonderregel des § 23 Abs 2
  für einen Übertritt in eine andere Schulart rechnet `SchUG.Wiederholungspruefung`).
* **Schulpflicht und Ausbildungspflicht (`teil6_pflichten`):** Lena beginnt die Schulpflicht im September
  2017; die neun Schuljahre sind mit dem Schuljahr 2025/26 vorbei. Auch wenn sie die 9. Schulstufe
  wiederholt, ist sie ab 1. September 2026 nicht mehr schulpflichtig, aber ausbildungspflichtig bis zum
  18. Geburtstag; der Besuch der AHS erfüllt diese Pflicht (§ 4 Abs 2 Z 3 APflG). Bricht sie ab und
  tut mehr als drei Monate nichts, verletzt die Familie die Ausbildungspflicht.
* **Frühwarnung (`teil7_fruehwarnung`):** Wäre ihre Mathematiknote schon im Wintersemester „Nicht
  genügend“ gewesen, hätte die Schule die Erziehungsberechtigten unverzüglich verständigen müssen
  (§ 19 Abs 3a); ihr Aufsteigen hängt aber nicht davon ab (§ 19 Abs 7).

## Verwendete Normen

RIS, geltende Fassung am 4. Dezember 2026, CC BY 4.0. Der Wortlaut steht in den importierten Modulen:
SchUG § 18 (`NOR40275506`), § 19 (`NOR40244994`), § 20 (`NOR40247612`), § 22 (`NOR40275507`), § 23
(`NOR40281990`), § 25 (`NOR40275512`), § 27 (`NOR40245004`), § 71 (`NOR40256599`), § 74 (`NOR12124161`); SchPflG § 2
(`NOR40197105`), § 3 (`NOR12121401`); APflG § 3 (`NOR40262640`), § 4 (`NOR40259129`).

## Nicht modelliert

* Die Entscheidung der Klassenkonferenz (Ermessen, Parameter), die Beurteilung der Wiederholungsprüfung und
  die kommissionelle Prüfung (Eingabe), Termine der Prüfungen. Die Widerspruchsfrist ist nach § 74 SchUG gerechnet.
* Die semestrierte Oberstufe ab der 10. Schulstufe: Dort gelten § 25 Abs 10 und § 23 Abs 1 anders
  (keine Wiederholungsprüfung im Herbst, sondern Semesterprüfungen). Der Fall spielt deshalb in der
  9. Schulstufe.
* Die Höchstdauer des Schulbesuchs (§ 32), die Bildungsdirektion als Behörde und das weitere Verfahren
  (Bescheid, Beschwerde).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Fall 2.1: Zwei Fünfer im Juni (SchUG, SchPflG, APflG) | `teil2_herbst`, `teil3_widerspruch`, `teil4_vorjahr`, `teil6_pflichten`

namespace AustrianLawLean.Faelle.ZweiFuenfer

open AustrianLawLean.Grundlagen
open AustrianLawLean.SchUG.Aufsteigen
open AustrianLawLean.SchUG.Widerspruch
open AustrianLawLean.SchUG.Wiederholungspruefung (darfWiederholungspruefung aufsteigenNachWH)
open AustrianLawLean.SchPflG
open AustrianLawLean.APflG

/-- Lenas Jahreszeugnis im Juli 2026: Deutsch 4, Mathematik 5, Latein 5. -/
def juni : Zeugnis :=
  [pg "Deutsch" .genuegend, pg "Mathematik" .nichtGenuegend, pg "Latein" .nichtGenuegend]

/-- Ihr Zeugnis nach den Wiederholungsprüfungen im September: Mathematik „Genügend“, Latein bleibt
    „Nicht genügend“. -/
def herbst : Zeugnis := nachPruefung juni [("Mathematik", .genuegend), ("Latein", .nichtGenuegend)]

/-- Teil 1: Mit zwei „Nicht genügend“ ist Lena im Juni nicht zum Aufsteigen berechtigt, auch wenn die
    Klassenkonferenz zustimmt; sie darf die Wiederholungsprüfungen ablegen. Die Schulstufe darf sie
    (noch) wiederholen. -/
theorem teil1_juni :
    anzahlNG juni = 2 ∧
    aufsteigen ahs juni true = .nichtBerechtigt ∧
    darfWiederholungspruefung ahs juni = .ja ∧
    wiederholung (aufsteigen ahs juni true) false = .darfWiederholen := by
  decide

/-- Teil 2: Nach der Wiederholungsprüfung bleibt ein „Nicht genügend“ (Latein). Mit Feststellung der
    Klassenkonferenz ist Lena nach § 25 Abs 2 berechtigt aufzusteigen, ohne sie nicht. Besteht sie
    auch Latein, ist die Schulstufe erfolgreich, ohne Konferenz. -/
theorem teil2_herbst :
    herbst = [pg "Deutsch" .genuegend, pg "Mathematik" .genuegend, pg "Latein" .nichtGenuegend] ∧
    aufsteigenNachWH ahs juni false true [("Mathematik", .genuegend), ("Latein", .nichtGenuegend)]
      = .berechtigtMitEinemNG ∧
    aufsteigenNachWH ahs juni false false [("Mathematik", .genuegend), ("Latein", .nichtGenuegend)]
      = .nichtBerechtigt ∧
    aufsteigenNachWH ahs juni false false [("Mathematik", .genuegend), ("Latein", .genuegend)]
      = .erfolgreich := by
  decide

/-- Teil 3: Die Familie legt gegen die Verneinung des Aufsteigens Widerspruch ein. Verkündet wurde am Mittwoch,
    9. September 2026: zulässig bis Montag, 14. September, am 15. verfristet, nicht per E-Mail. Mit Einbringen ist die Entscheidung der Schule außer
    Kraft. Ergibt die kommissionelle Prüfung in Latein „Genügend“, ist Lena erfolgreich; bestätigt sie
    das „Nicht genügend“, bleibt sie nicht berechtigt und darf wiederholen (Höchstdauer nicht
    überschritten). -/
theorem teil3_widerspruch :
    zulaessigkeit .nichtAufsteigenNachWH ⟨⟨2026, 9, 9⟩, ⟨2026, 9, 14⟩, true, false, true⟩ = .zulaessig ∧
    zulaessigkeit .nichtAufsteigenNachWH ⟨⟨2026, 9, 9⟩, ⟨2026, 9, 15⟩, true, false, true⟩ = .verfristet ∧
    zulaessigkeit .nichtAufsteigenNachWH ⟨⟨2026, 9, 9⟩, ⟨2026, 9, 12⟩, true, true, true⟩ = .formfehler ∧
    entscheidungInKraft true = false ∧
    nachWiderspruch ahs herbst "Latein" (.kommission .genuegend) false = .erfolgreich ∧
    nachWiderspruch ahs herbst "Latein" (.berichtigt .befriedigend) false = .erfolgreich ∧
    nachWiderspruch ahs herbst "Latein" .richtig false = .nichtBerechtigt ∧
    wiederholung (nachWiderspruch ahs herbst "Latein" .richtig false) false = .darfWiederholen ∧
    wiederholung (nachWiderspruch ahs herbst "Latein" .richtig false) true = .verbotenHoechstdauer := by
  decide +kernel

/-- Lenas Latein-Note im Vorjahr war ebenfalls „Nicht genügend“. -/
def juniVorjahr : Zeugnis :=
  [pg "Deutsch" .genuegend, pg "Mathematik" .nichtGenuegend,
   { name := "Latein", note := some .nichtGenuegend, ngImVorjahr := true }]

/-- Teil 4: Hatte sie in Latein schon im Vorjahr ein „Nicht genügend“, bleibt sie auch bei zustimmender
    Klassenkonferenz nach der Wiederholungsprüfung nicht berechtigt (Abs 2 lit a). Hätte sie in
    Mathematik statt Latein den Fünfer behalten, wäre es anders (`mathematik` nicht im Vorjahr). -/
theorem teil4_vorjahr :
    aufsteigenNachWH ahs juniVorjahr true true [("Mathematik", .genuegend), ("Latein", .nichtGenuegend)]
      = .nichtBerechtigt ∧
    aufsteigenNachWH ahs juniVorjahr true true [("Mathematik", .nichtGenuegend), ("Latein", .genuegend)]
      = .berechtigtMitEinemNG := by
  decide

/-- Drei „Nicht genügend“ im Juni. -/
def juniDrei : Zeugnis :=
  [pg "Deutsch" .nichtGenuegend, pg "Mathematik" .nichtGenuegend, pg "Latein" .nichtGenuegend]

/-- Teil 5: Mit drei „Nicht genügend“ gibt es keine Wiederholungsprüfung und keine Berechtigung;
    Widerspruch gegen die Entscheidung der Klassenkonferenz (§ 71 Abs 2 lit c aa) ist zulässig. Wird
    nach Überprüfung eine der Noten berichtigt, bleiben zwei „Nicht genügend“: nicht berechtigt, aber
    dann ist die Wiederholungsprüfung zulässig. -/
theorem teil5_drei :
    darfWiederholungspruefung ahs juniDrei = .nein ∧
    aufsteigen ahs juniDrei true = .nichtBerechtigt ∧
    wiederholung (aufsteigen ahs juniDrei true) false = .darfWiederholen ∧
    zulaessigkeit .nichtAufsteigenKonferenz ⟨⟨2026, 7, 2⟩, ⟨2026, 7, 6⟩, true, false, true⟩ = .zulaessig ∧
    SchUG.Jahresbeurteilung.bekanntgabeRechtzeitig ⟨2026, 7, 1⟩ ⟨2026, 7, 2⟩ = .ja ∧
    darfWiederholungspruefung ahs (ersetze juniDrei "Deutsch" .genuegend) = .ja ∧
    nachWiderspruch ahs juniDrei "Deutsch" (.berichtigt .genuegend) true = .nichtBerechtigt := by
  decide +kernel

/-- Lenas Geburtstag. -/
def lena : Datum := ⟨2010, 11, 3⟩

/-- Teil 6: Die Schulpflicht beginnt am 1. September 2017 und endet am 1. September 2026. Am
    31. August 2026 ist sie noch schulpflichtig, am 2. September 2026 nicht mehr, aber
    ausbildungspflichtig, bis zum 3. November 2028 (18. Geburtstag). Die Wiederholung der AHS-Stufe
    erfüllt die Ausbildungspflicht; Nichtstun über drei Monate nicht. (Annahme des Modells: das Schuljahr
    endet am 31. August. Nach § 2 Abs 1 SchZG dauert es bis zum Beginn des nächsten, also bis zum 6. oder
    13. September 2026; die Tage dazwischen liegen in den Hauptferien.) -/
theorem teil6_pflichten :
    Schulpflicht.beginn lena = ⟨2017, 9, 1⟩ ∧
    Schulpflicht.ende lena = ⟨2026, 9, 1⟩ ∧
    Schulpflicht.schulpflichtig lena ⟨2026, 8, 31⟩ = true ∧
    Schulpflicht.schulpflichtig lena ⟨2026, 9, 2⟩ = false ∧
    Ausbildungspflicht.ausbildungspflichtig lena ⟨2026, 9, 2⟩ {} = true ∧
    Ausbildungspflicht.ausbildungspflichtig lena ⟨2028, 11, 2⟩ {} = true ∧
    Ausbildungspflicht.ausbildungspflichtig lena ⟨2028, 11, 3⟩ {} = false ∧
    Ausbildungspflicht.erfuellt .weiterfuehrendeSchule false = true ∧
    Ausbildungspflicht.verletzung .weiterfuehrendeSchule false 5 false = false ∧
    Ausbildungspflicht.verletzung .nichts false 4 false = true ∧
    Ausbildungspflicht.verletzung .nichts false 3 false = false := by
  decide

/-- Teil 7: Die Eltern hätten eine Frühwarnung bekommen müssen (§ 19 Abs 3a), das ändert aber am Aufsteigen nichts (§ 19 Abs 7). -/
theorem teil7_fruehwarnung :
    SchUG.Zeugnisse.empfaenger .nichtGenuegendDroht .andere false = ⟨true, false, false⟩ ∧
    aufsteigenMitVerfahren false ahs herbst true = aufsteigenMitVerfahren true ahs herbst true := by
  decide

end AustrianLawLean.Faelle.ZweiFuenfer
