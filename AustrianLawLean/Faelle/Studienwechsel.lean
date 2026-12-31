import AustrianLawLean.UG.Studium
import AustrianLawLean.UG.Pruefungen
import AustrianLawLean.UG.Studienbeitrag
import AustrianLawLean.StudFG.Beihilfe
import AustrianLawLean.StudFG.Studienwechsel
import AustrianLawLean.HSG.Beitrag

/-!
# Fall 2.2: Studienwechsel nach drei Semestern

## Sachverhalt

Jonas (20) hat im Wintersemester 2025/26 ein Bachelorstudium an der Universität Graz begonnen
(180 ECTS, sechs Semester vorgesehene Studienzeit; Studium A). Er wohnt wegen des Studiums auswärtig
und bezieht Studienbeihilfe. Nach dem dritten Semester (Ende Wintersemester 2026/27) hat er 62 ECTS,
aber es gefällt ihm nicht, und er wechselt zum Sommersemester 2027 in ein anderes Bachelorstudium an
derselben Universität (Studium B, ebenfalls 180 ECTS). Von seinen Prüfungen aus Studium A werden
ihm 12 ECTS anerkannt. Aus Studium A hat er an derselben Universität eine Statistik-Prüfung zweimal
negativ abgelegt (die Prüfung gibt es als gemeinsames Fach auch in Studium B). Er meldet Studium A
ab. In Studium B schafft er im ersten Jahr nur 4 ECTS aus eigenen Prüfungen.

Was bedeutet der Wechsel für die Studienbeihilfe, den Studienbeitrag, den ÖH-Beitrag, die Prüfungsantritte
und die Mindeststudienleistung? Wie wäre es, wenn Jonas schon nach dem zweiten Semester gewechselt
hätte?

## Was der Fall zeigt

Ein Wechsel berührt fünf Regelungskreise, jeder mit eigener Zählung:

* **Beihilfe (`jonas_beihilfe`):** Der Wechsel nach dem dritten Semester ist nach § 17 Abs 1 Z 2 StudFG
  (VwGH Ra 2022/16/0036) schädlich: kein günstiger Studienerfolg, der Anspruch erlischt (§ 50 Abs 2
  Z 3). Die Wartezeit sind die Semester des Vorstudiums (drei), abzüglich der Semester aus anerkannten
  Prüfungen (12 ECTS werden auf ein ganzes Semester aufgerundet): zwei Semester. Danach kann die
  Beihilfe wieder zustehen. Der Wechsel nach dem zweiten Semester wäre unschädlich gewesen.
* **Keine Rückzahlung (`jonas_keine_rueckzahlung`):** Das bisher Ausgezahlte bleibt, denn mit 62 ECTS
  sind die Nachweise für die ersten beiden Semester (mindestens 15 ECTS) längst erbracht.
* **Studienbeitrag und ÖH-Beitrag (`jonas_beitraege`):** In Studium B ist Jonas im ersten von sechs
  Semestern, es fällt kein Studienbeitrag an (Toleranz bis zum achten Semester); auch ein Erlass wegen der
  Beihilfe nach § 92 Abs 1 Z 7 UG ist deshalb gegenstandslos. Der ÖH-Beitrag ist aber jedes Semester zu
  zahlen, und ohne ihn ist die Meldung der Fortsetzung unwirksam (§ 62 Abs 2 UG).
* **Prüfungsantritte (`jonas_antritte`):** Die zwei negativen Antritte an derselben Universität
  bleiben für dieselbe Prüfung erhalten (§ 77 Abs 2 Satz 2 UG): Ein weiterer negativer Antritt
  ergäbe den dritten, die nächste Wiederholung ist ab der dritten Wiederholung zwingend
  kommissionell. Antritte an einer anderen Universität zählen nicht.
* **Mindeststudienleistung (`jonas_mindeststudienleistung`):** In Studium B beginnt die Frist von vier
  Semestern neu. Die 12 anerkannten ECTS zählen nicht, weil die Leistung nicht in den Semestern
  von Studium B erbracht wurde (§ 59a Abs 1 Satz 2): Bei nur 4 ECTS aus eigenen Prüfungen droht nach
  vier Semestern das Erlöschen der Zulassung.
* **Variante (`jonas_variante_zwei_semester`):** Wechsel nach dem zweiten Semester: kein schädlicher
  Wechsel, die Beihilfe kann bei sonst erfüllten Voraussetzungen weiterlaufen.

## Verwendete Normen

RIS, geltende Fassung am 4. Dezember 2026, CC BY 4.0. Der Wortlaut steht in den importierten
Modulen: UG § 54 (`NOR40261555`), § 59a (`NOR40261561`), § 61 (`NOR40232349`), § 62
(`NOR40269710`), § 66 (`NOR40261568`), § 68 (`NOR40261569`), § 76 (`NOR40237382`), § 77
(`NOR40232368`), § 91 (`NOR40269698`), § 92 (`NOR40269699`); StudFG § 6 (`NOR40244259`), § 17
(`NOR40244263`), § 18 (`NOR40244264`), § 20 (`NOR40244266`), § 26 (`NOR40244267`), § 48
(`NOR40244308`), § 50 (`NOR40244309`), § 51 (`NOR40244283`); HSG 2014 § 38 (`NOR40256629`).

## Nicht modelliert

* Der Verlauf der Auszahlung bis zum Ende des Semesters (§ 50 Abs 2), die tatsächliche Höhe der
  Beihilfe nach der Bemessungsgrundlage (§§ 27 bis 29), die Familienbeihilfe (§ 2 FLAG verweist auf
  § 17 StudFG).
* Ob Jonas’ Wechsel nach Abs 2 eine Ausnahme ist (etwa durch ein unabwendbares Ereignis).
* Die Anerkennung (§ 78 UG) selbst und die Berechnung der Studienzeit für den Studienbeitrag
  nach der Studienbeitragsverordnung (Semester im früheren Studium).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Fall 2.2: Studienwechsel nach drei Semestern (UG, StudFG, HSG 2014) | `jonas_beihilfe`, `jonas_beitraege`, `jonas_antritte`, `jonas_mindeststudienleistung`

namespace AustrianLawLean.Faelle.Studienwechsel

open UG StudFG

/-- Der Wechsel nach dem dritten Semester, 12 ECTS anerkannt, kein früherer Wechsel, Erfolg im
    Vorstudium nachgewiesen (62 ECTS). Angenommen: Es gab kein unabwendbares Ereignis, das den Wechsel zwingend herbeigeführt
    hätte (§ 17 Abs 2 Z 2 StudFG, eine Wertung): Jonas wechselte aus freien Stücken. Bliebe sie offen, wären die Gründe
    nach Abs 1 offen (`none`). -/
def wechsel : Studienwechsel.Wechsel :=
  { semesterImVorstudium := 3, anerkannteEcts := 12, ausnahmen := { unabwendbaresEreignis := .nein } }

/-- Jonas’ Beihilfe-Verhältnisse: 20 Jahre, auswärtig, kein Kind. -/
def jonas : Beihilfe.Person := { alter := 20, auswaertig := true }

/-- Teil 1: Der Wechsel nach dem dritten Semester ist ein schädlicher Studienwechsel, der Anspruch
    erlischt; die Wartezeit beträgt zwei Semester (drei minus ein anerkanntes Semester); nach zwei
    Semestern ist der Wechsel nicht mehr zu beachten, und die Beihilfe ist wieder möglich. Davor
    betrug sie 451 plus 336 Euro. Mit 62 ECTS war der Nachweis nach den ersten beiden Semestern
    (30 ECTS) erbracht. -/
theorem jonas_beihilfe :
    Beihilfe.hoechstbetrag Beihilfe.betraege2026 jonas = 787 ∧
    Beihilfe.studienerfolgNachgewiesen .bachelorOderDiplom 3 62 = some true ∧
    Studienwechsel.gruende wechsel = some [.zuSpaet] ∧
    (Studienwechsel.beihilfeAntragNachWechsel wechsel true true true).map
      Studienwechsel.erloeschenDurchWechsel = some true ∧
    Studienwechsel.wartezeit 3 12 = 2 ∧
    Studienwechsel.gruende { wechsel with semesterSeitWechsel := 1 } = some [.zuSpaet] ∧
    Studienwechsel.gruende { wechsel with semesterSeitWechsel := 2 } = some [] ∧
    (Studienwechsel.beihilfeAntragNachWechsel { wechsel with semesterSeitWechsel := 2 }
        true true true).map Studienwechsel.erloeschenDurchWechsel = some false := by
  decide

/-- Teil 2: Keine Rückzahlung der bisherigen Beihilfe: Mit 62 ECTS sind es mehr als die
    mindestens 15 ECTS, die für die ersten beiden Semester als Nachweis genügen. Eine
    Rückzahlung wäre nur bei weniger als 15 ECTS (und ohne Aufholen bis zum fünften Semester)
    nötig. -/
theorem jonas_keine_rueckzahlung :
    Studienwechsel.rueckzahlungErsteSemester 30 62 false = false ∧
    Studienwechsel.rueckzahlungErsteSemester 30 10 false = true ∧
    Studienwechsel.rueckzahlungErsteSemester 30 10 true = false := by
  decide

/-- Teil 3: Studium B ist im ersten von sechs Semestern: kein Studienbeitrag (auch nicht beim
    Erlass wegen der Beihilfe, der dann nicht einmal nötig ist). Im neunten Semester wären es
    363,36 Euro, bei Beihilfe im Vorsemester ein Erlass. Der ÖH-Beitrag ist nach § 38 HSG 2014 immer zu
    zahlen, solange keine Hochschulvertretung ihn erlassen hat, und die Meldung ist ohne ihn
    unwirksam, auch bei Beitragsfreiheit (der Betrag `b` ist der für das Semester bekannt gegebene
    ÖH-Beitrag). -/
theorem jonas_beitraege (b : Nat) :
    Studienbeitrag.studienbeitrag .euEwrGleichgestellt 6 1 false { UG.Studienbeitrag.Erlass.keine with beihilfe := true }
      = .keineBeitragspflicht ∧
    Studienbeitrag.studienbeitrag .euEwrGleichgestellt 6 9 false UG.Studienbeitrag.Erlass.keine = .zuZahlen 36336 ∧
    Studienbeitrag.studienbeitrag .euEwrGleichgestellt 6 9 false { UG.Studienbeitrag.Erlass.keine with beihilfe := true }
      = .erlassAufAntrag ∧
    HSG.Beitrag.pflicht b false = .zuZahlen b ∧
    Studienbeitrag.meldungWirksam .keineBeitragspflicht false false false
      (HSG.Beitrag.pflicht b false) = false ∧
    Studienbeitrag.meldungWirksam .keineBeitragspflicht false true false
      (HSG.Beitrag.pflicht b false) = true := by
  refine ⟨by decide, by decide, by decide, rfl, ?_, ?_⟩
  · simp [Studienbeitrag.meldungWirksam, HSG.Beitrag.pflicht, HSG.Beitrag.vorausgesetztErfuellt]
  · simp [Studienbeitrag.meldungWirksam, HSG.Beitrag.pflicht, HSG.Beitrag.vorausgesetztErfuellt]

/-- Die bisherigen Antritte zur Statistik-Prüfung: zweimal negativ an Universität 1 (Graz). -/
def antritte : List Pruefungen.Antritt := [⟨1, true⟩, ⟨1, true⟩]

/-- Teil 4: Die zwei negativen Antritte an derselben Universität bleiben für dieselbe Prüfung
    erhalten; ein dritter negativer Antritt lässt noch eine Wiederholung zu (die dritte
    Wiederholung ist dann zwingend kommissionell; auf Antrag war schon die zweite kommissionell).
    Ein vierter negativer Antritt beendet das Studium (ohne Satzungsregel). Antritte an einer
    anderen Universität (2) zählen nicht. -/
theorem jonas_antritte :
    Pruefungen.negativeAntritte 1 antritte = 2 ∧
    Pruefungen.nachNegativ {} false true false (Pruefungen.negativeAntritte 1 antritte) =
      .wiederholungMoeglich .aufAntrag ∧
    Pruefungen.nachNegativ {} false true false (Pruefungen.negativeAntritte 1 (⟨1, true⟩ :: antritte))
      = .wiederholungMoeglich .zwingend ∧
    Pruefungen.nachNegativ {} false true false
      (Pruefungen.negativeAntritte 1 (⟨1, true⟩ :: ⟨1, true⟩ :: antritte)) = .zulassungErloschen ∧
    Pruefungen.negativeAntritte 2 antritte = 0 := by
  decide

/-- Teil 5: In Studium B zählen die 12 anerkannten ECTS nicht für die Mindeststudienleistung, weil
    sie nicht in den Semestern von Studium B erbracht wurden. Mit 4 eigenen ECTS ergibt sich nach vier
    Semestern das Erlöschen der Zulassung; nach drei Semestern ist es noch offen; mit 16 eigenen ECTS ist
    es erfüllt. Die Zulassungsfrist für das Sommersemester endet am 5. Februar. -/
theorem jonas_mindeststudienleistung :
    Studium.anrechenbareEcts
      [{ ects := 12, anerkannt := true, waehrendDerSemester := false }, { ects := 4 }] = 4 ∧
    Studium.mindestStatus 4 4 false = .zulassungErloschen ∧
    Studium.mindestStatus 3 4 false = .nochOffen ∧
    Studium.mindestStatus 4 (Studium.anrechenbareEcts [{ ects := 16 }]) false = .erfuellt ∧
    Studium.zulassungsfristEnde .sommer = ⟨2, 5⟩ ∧
    Studium.erloeschenAm .winter = ⟨11, 1⟩ := by
  decide

/-- Variante: Wechsel nach dem zweiten Semester ohne Anerkennung: kein schädlicher Studienwechsel,
    Beihilfe bleibt bei sonst erfüllten Voraussetzungen möglich (die 30 ECTS aus den zwei Semestern
    genügen als Nachweis nach § 20 Abs 1 Z 2). Wäre es schon sein dritter Wechsel, wäre er
    dagegen immer schädlich (§ 17 Abs 1 Z 1), sofern kein unabwendbares Ereignis den Wechsel erzwang (angenommen: nein; bliebe
    es offen, wäre das Ergebnis des dritten Wechsels offen). Beim Wechsel nach zwei Semestern spielt das Ereignis keine Rolle:
    es gibt keinen Grund, und feststehend schlägt offen. -/
theorem jonas_variante_zwei_semester :
    Studienwechsel.gruende { semesterImVorstudium := 2 } = some [] ∧
    (Studienwechsel.beihilfeAntragNachWechsel { semesterImVorstudium := 2 } true true true).map
      Studienwechsel.erloeschenDurchWechsel = some false ∧
    Studienwechsel.gruende
      { semesterImVorstudium := 2, fruehere := 2, ausnahmen := { unabwendbaresEreignis := .nein } } = some [.zuOft] ∧
    Beihilfe.studienerfolgNachgewiesen .bachelorOderDiplom 2 30 = some true := by
  decide

end AustrianLawLean.Faelle.Studienwechsel
