/-!
# Wahlrecht und Wählbarkeit zum Nationalrat (Art 26 B-VG, § 21 NRWO 1992)

Fassung: RIS, geltende Fassungen am 3. Dezember 2026.

Art 26 Abs 1 B-VG (<https://www.ris.bka.gv.at/eli/bgbl/1930/1/A26/NOR40188240>): „Der Nationalrat
wird vom Bundesvolk auf Grund des gleichen, unmittelbaren, persönlichen, freien und geheimen
Wahlrechtes der Männer und Frauen, die am Wahltag das 16. Lebensjahr vollendet haben, nach den
Grundsätzen der Verhältniswahl gewählt.“

Art 26 Abs 4 B-VG: „Wählbar sind die zum Nationalrat Wahlberechtigten, die am Stichtag die
österreichische Staatsbürgerschaft besitzen und am Wahltag das 18. Lebensjahr vollendet haben.“

§ 21 NRWO 1992 (<https://www.ris.bka.gv.at/eli/bgbl/1992/471/P21/NOR40245532>):
„(1) Wahlberechtigt sind alle Personen, die die österreichische Staatsbürgerschaft besitzen, am Tag
der Wahl das 16. Lebensjahr vollendet haben und vom Wahlrecht nicht ausgeschlossen sind.
(2) Ob die Voraussetzungen nach Abs. 1 zutreffen, ist, abgesehen vom Wahlalter, nach dem Stichtag
(§ 1 Abs. 2) zu beurteilen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Befunde

* Es gibt zwei Zeitpunkte: Das Alter zählt am Wahltag, Staatsbürgerschaft und Ausschluss am
  Stichtag (§ 21 Abs 2 NRWO). Eine Frage wie „Mein Kind ist 16, darf es wählen?“ ist deshalb erst
  beantwortbar, wenn klar ist, *wann* es 16 ist. Das Modell fragt nach dem Alter am Wahltag.
* Die Staatsbürgerschaft als Voraussetzung des Wahlrechts nennt erst § 21 NRWO ausdrücklich;
  Art 26 Abs 1 B-VG spricht vom „Bundesvolk“.
* Wer wählbar ist, ist auch wahlberechtigt (`waehlbar_dann_wahlberechtigt`), aber nicht umgekehrt:
  Wer am Wahltag 16 oder 17 ist, darf wählen, aber nicht gewählt werden (`wahlalter_luecke`).

## Nicht modelliert

* @nicht-modelliert 10001199/p21/abs2: Die Voraussetzungen werden als Eingaben zum Stichtag gegeben (das Alter zum
  Wahltag); eine eigene Rechnung dazu gibt es nicht.
* Der Ausschluss vom Wahlrecht (§ 22 NRWO) ist eine Entscheidung des Gerichts „unter
  Zugrundelegung der Umstände des Einzelfalls“, also Ermessen. Hier ist er ein Parameter; Voraussetzungen und Dauer
  rechnet `NRWO.Ausschluss`.
* Ein eigener Ausschluss von der Wählbarkeit (Art 26 Abs 5 B-VG), die Eintragung ins
  Wählerverzeichnis (siehe `NRWO.Waehlerverzeichnis`), die Festlegung von Stichtag und Wahltag (§ 1 NRWO), die Berechnung des
  Lebensalters aus dem Geburtsdatum.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Art 26 Abs 1 und 4 B-VG, § 21 NRWO 1992 | `waehlbar_dann_wahlberechtigt`, `unter_16`, `wahlalter_luecke`

namespace AustrianLawLean.NRWO.Wahlrecht

/-- Was über eine Person für eine bestimmte Nationalratswahl bekannt sein muss. -/
structure Person where
  /-- Österreichische Staatsbürgerschaft am Stichtag. -/
  staatsbuergerAmStichtag : Bool
  /-- Vollendete Lebensjahre am Tag der Wahl. -/
  alterAmWahltag : Nat
  /-- Vom Wahlrecht ausgeschlossen (§ 22 NRWO), beurteilt am Stichtag. Ermessen des Gerichts,
      daher ein Parameter. -/
  ausgeschlossen : Bool
  deriving DecidableEq, Repr

/-- § 21 NRWO: Staatsbürgerschaft, 16 Jahre am Wahltag, nicht ausgeschlossen.
    @key 10001199/p21/abs1 -/
def wahlberechtigt (p : Person) : Bool :=
  p.staatsbuergerAmStichtag && 16 ≤ p.alterAmWahltag && !p.ausgeschlossen

/-- Art 26 Abs 4 B-VG: wahlberechtigt, Staatsbürgerschaft am Stichtag, 18 Jahre am Wahltag. -/
def waehlbar (p : Person) : Bool :=
  wahlberechtigt p && p.staatsbuergerAmStichtag && 18 ≤ p.alterAmWahltag

/-- Wer gewählt werden kann, darf auch wählen. -/
theorem waehlbar_dann_wahlberechtigt (p : Person) (h : waehlbar p = true) :
    wahlberechtigt p = true := by
  simp_all [waehlbar]

/-- Unter 16 kein Wahlrecht, gleich was sonst zutrifft. -/
theorem unter_16 (p : Person) (h : p.alterAmWahltag < 16) : wahlberechtigt p = false := by
  simp [wahlberechtigt]; omega

/-- Mit 16 und 17 darf man wählen, aber nicht kandidieren; die Lücke ist nicht leer. -/
theorem wahlalter_luecke :
    ∃ p : Person, wahlberechtigt p = true ∧ waehlbar p = false :=
  ⟨⟨true, 16, false⟩, by decide⟩

end AustrianLawLean.NRWO.Wahlrecht
