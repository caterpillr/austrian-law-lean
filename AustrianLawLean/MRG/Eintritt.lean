/-!
# Abtretung des Mietrechts und Eintritt nach dem Tod (§§ 12, 14 MRG)

Fassung: RIS, geltende Fassung am 4. Dezember 2026. MRG § 12 (`NOR40080533`), § 14 (`NOR40080536`).
Gesetzesnummer 10002531.

Zitate:
* **§ 12 Abs 1 MRG:** „Der Hauptmieter einer Wohnung, der die Wohnung verläßt, darf seine Hauptmietrechte
  an der Wohnung seinem Ehegatten oder Verwandten in gerader Linie einschließlich der Wahlkinder oder
  Geschwister abtreten, falls der Ehegatte oder die Verwandten in gerader Linie einschließlich der
  Wahlkinder mindestens die letzten zwei Jahre, die Geschwister mindestens die letzten fünf Jahre mit dem
  Hauptmieter im gemeinsamen Haushalt in der Wohnung gewohnt haben. Dem mehrjährigen Aufenthalt in der
  Wohnung ist es gleichzuhalten, wenn der Angehörige die Wohnung seinerzeit mit dem bisherigen Mieter
  gemeinsam bezogen hat, beim Ehegatten auch, wenn er seit der Verehelichung, und bei Kindern auch, wenn
  sie seit ihrer Geburt in der Wohnung gewohnt haben, mag auch ihr Aufenthalt in der Wohnung noch nicht
  die vorgeschriebene Zeit gedauert haben.“
* **§ 12 Abs 3 MRG:** „Ist der Mietgegenstand eine Seniorenwohnung, wurde im Mietvertrag die
  Bereitstellung einer Grundversorgung des Hauptmieters mit sozialen Diensten der Altenhilfe vereinbart
  und hatte der Hauptmieter bei Abschluss des Mietvertrags das 60. Lebensjahr bereits vollendet, so steht
  ihm das Recht der Abtretung der Hauptmietrechte an Verwandte in absteigender Linie einschließlich der
  Wahlkinder nicht zu.“
* **§ 14 Abs 1 MRG:** „Durch den Tod des Vermieters oder des Mieters wird der Mietvertrag nicht
  aufgehoben.“
* **§ 14 Abs 2 Satz 1 MRG:** „Nach dem Tod des Hauptmieters einer Wohnung treten in den Mietvertrag mit
  Ausschluß anderer zur Erbfolge berufenen Personen die im Abs. 3 genannten eintrittsberechtigten Personen
  ein, sofern sie nicht binnen 14 Tagen nach dem Tod des Hauptmieters dem Vermieter bekanntgeben, daß sie
  das Mietverhältnis nicht fortsetzen wollen.“
* **§ 14 Abs 3 MRG:** „Eintrittsberechtigt nach Abs. 2 sind der Ehegatte, der Lebensgefährte, Verwandte in
  gerader Linie einschließlich der Wahlkinder und die Geschwister des bisherigen Mieters, sofern diese
  Personen ein dringendes Wohnbedürfnis haben und schon bisher im gemeinsamen Haushalt mit dem Mieter in
  der Wohnung gewohnt haben. Lebensgefährte im Sinne dieser Bestimmung ist, wer mit dem bisherigen Mieter
  bis zu dessen Tod durch mindestens drei Jahre hindurch in der Wohnung in einer in wirtschaftlicher
  Hinsicht gleich einer Ehe eingerichteten Haushaltsgemeinschaft gelebt hat; einem dreijährigen
  Aufenthalt des Lebensgefährten in der Wohnung ist es gleichzuhalten, wenn er die Wohnung seinerzeit mit
  dem bisherigen Mieter gemeinsam bezogen hat. In dem in § 12 Abs. 3 genannten Fall sind Verwandte in
  absteigender Linie einschließlich der Wahlkinder nicht eintrittsberechtigt.“

## Rechtsprechung

Abgefragt: `ris.py judikatur "MRG §14"` und `"MRG §12"` (Justiz). Zu § 12 Abs 1 und 3 (Abtretung
an Angehörige) ergab sich kein einschlägiger Rechtssatz; die Treffer betreffen die Unternehmensveräußerung
(§ 12a).
* **OGH RS0069664** (`ECLI:AT:OGH0002:1991:RS0069664`): „Bei der Bestimmung des § 14 MRG handelt es sich
  um eine durch Gesetz angeordnete Sonderrechtsnachfolge für Mietverhältnisse an einer Wohnung, die die
  allgemeine Erbfolge ausschließt.“
* **OGH RS0107188** (`ECLI:AT:OGH0002:1997:RS0107188`): Bei der Eintrittsvoraussetzung des gemeinsamen
  Haushalts ist auf die faktischen Verhältnisse abzustellen (Parameter `gemeinsamerHaushalt`).
* **OGH RS0069705** (`ECLI:AT:OGH0002:1987:RS0069705`): Auch bei längerer Abwesenheit muss nicht auf die
  Beendigung des gemeinsamen Haushalts geschlossen werden; ausschlaggebend ist die Willensrichtung der
  Betroffenen (ebenfalls Teil von `gemeinsamerHaushalt`).
* **OGH RS0107852** (`ECLI:AT:OGH0002:1997:RS0107852`): Die Beweislast für die Eintrittsvoraussetzungen
  trifft den, der behauptet, eintrittsberechtigt zu sein (oder vorbringt, der Kündigungsgrund des § 30
  Abs 2 Z 5 MRG sei wegen eines Eintrittsberechtigten nicht verwirklicht).

## Befunde

* **Der Lebensgefährte tritt ein, bekommt aber das Mietrecht nicht abgetreten:** § 14 Abs 3 nennt ihn,
  § 12 Abs 1 nicht (`lebensgefaehrte_eintritt_nicht_abtretung`). Bei gleichen Tatsachen (drei Jahre
  Haushaltsgemeinschaft, dringendes Wohnbedürfnis) ist er eintrittsberechtigt, aber nicht
  abtretungsberechtigt (`beispiel_lebensgefaehrte`).
* **In der Seniorenwohnung gibt es für Kinder weder Abtretung noch Eintritt:** Ist die Wohnung eine
  Seniorenwohnung mit vereinbarter Grundversorgung und war der Hauptmieter bei Abschluss mindestens 60,
  sind Verwandte in absteigender Linie (Kinder, Enkel) weder eintrittsberechtigt noch
  abtretungsberechtigt (`seniorenwohnung_absteigende_ausgeschlossen`).
* **Eintritt braucht immer dringendes Wohnbedürfnis und bisherigen gemeinsamen Haushalt:** Wer eines von
  beiden nicht hat, tritt nicht ein, gleich wie nah die Verwandtschaft ist
  (`eintritt_braucht_wohnbeduerfnis_und_haushalt`).
* **Die Zwei- und Fünfjahresfristen der Abtretung:** Kinder und Ehegatte zwei, Geschwister fünf Jahre;
  das Kind, das seit der Geburt in der Wohnung wohnt, braucht keine Mindestzeit (`beispiel_abtretung`).

## Nicht modelliert

* Die Fortführung des Mietverhältnisses mit mehreren Eintretenden (gemeinsame Haftung zur ungeteilten
  Hand, Abs 2 Sätze 2 und 3), das Verhältnis zu Erbfolge und Verlassenschaft (Abs 2 „mit Ausschluß“),
  die Haftung der Eintretenden für Verbindlichkeiten des Verstorbenen.
* Die Anzeigepflicht der Abtretung und die Rechtsfolgen ab dem folgenden Zinstermin (§ 12 Abs 2 MRG),
  der Eintritt nach §§ 87, 88 Ehegesetz (§ 12 Abs 1 Satz 3), die Abtretung bei Geschäftsräumlichkeiten
  (§ 12a MRG).
* Die Beweislast (RS0107852) und die Beurteilung des gemeinsamen Haushalts und des dringenden
  Wohnbedürfnisses im Einzelfall (Parameter).
* Eintritt nach dem Tod des Hauptmieters einer Wohnung im Teilanwendungsbereich (§ 1 Abs 4 MRG nennt
  § 14; § 12 gilt dort nicht, siehe `MRG.Anwendungsbereich`).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.MRG.Eintritt

/-- Verhältnis einer Person zum (bisherigen) Hauptmieter. -/
inductive Verhaeltnis
  /-- Ehegatte. -/
  | ehegatte
  /-- Lebensgefährte (nur § 14, nicht § 12). -/
  | lebensgefaehrte
  /-- Verwandter in aufsteigender gerader Linie (Eltern, Großeltern). -/
  | verwandterAufsteigend
  /-- Verwandter in absteigender gerader Linie einschließlich der Wahlkinder (Kinder, Enkel). -/
  | verwandterAbsteigend
  /-- Geschwister. -/
  | geschwister
  /-- Jede andere Person (nicht aufgezählt). -/
  | sonstige
  deriving DecidableEq, Repr

/-- Die für §§ 12 und 14 MRG erheblichen Tatsachen einer Person. Die Voreinstellung beschreibt
    jemanden, der im gemeinsamen Haushalt wohnt und ein dringendes Wohnbedürfnis hat (die Voraussetzungen
    des § 14 Abs 3 Satz 1 sind also erfüllt, solange man sie nicht auf `false` setzt), aber noch nicht
    lange mit dem Mieter wohnt (`haushaltJahre := 0`, für § 12 nicht ausreichend). -/
structure Person where
  verhaeltnis : Verhaeltnis
  /-- Jahre im gemeinsamen Haushalt mit dem Hauptmieter in der Wohnung (bis zum Tod oder zur
      Abtretung). -/
  haushaltJahre : Nat := 0
  /-- Wohnt (schon bisher) im gemeinsamen Haushalt mit dem Mieter in der Wohnung (§ 14 Abs 3 Satz 1). -/
  gemeinsamerHaushalt : Bool := true
  /-- Wohnung seinerzeit mit dem Mieter gemeinsam bezogen (§ 12 Abs 1 Satz 2, § 14 Abs 3 Satz 2). -/
  gemeinsamBezogen : Bool := false
  /-- Ehegatte: wohnt seit der Verehelichung in der Wohnung (§ 12 Abs 1 Satz 2). -/
  seitVerehelichung : Bool := false
  /-- Kind: wohnt seit der Geburt in der Wohnung (§ 12 Abs 1 Satz 2). -/
  seitGeburt : Bool := false
  /-- Dringendes Wohnbedürfnis (§ 14 Abs 3 Satz 1). -/
  dringendesWohnbeduerfnis : Bool := true
  /-- Lebensgefährte: Haushaltsgemeinschaft in wirtschaftlicher Hinsicht gleich einer Ehe
      (§ 14 Abs 3 Satz 2). -/
  wirtschaftsgemeinschaft : Bool := false
  /-- Hat binnen 14 Tagen nach dem Tod dem Vermieter bekanntgegeben, das Mietverhältnis nicht
      fortzusetzen (§ 14 Abs 2 Satz 1). -/
  verzichtetBinnen14Tagen : Bool := false
  deriving DecidableEq, Repr

/-- Die für den Ausschluss der Nachkommen erheblichen Tatsachen der Wohnung (§ 12 Abs 3 MRG). -/
structure Wohnung where
  seniorenwohnung : Bool := false
  grundversorgungVereinbart : Bool := false
  /-- Der Hauptmieter hatte bei Abschluss des Mietvertrags das 60. Lebensjahr vollendet. -/
  hauptmieterBeiAbschlussMindestens60 : Bool := false
  deriving DecidableEq, Repr

/-- § 12 Abs 3 MRG, § 14 Abs 3 Satz 3 MRG: Sind Verwandte in absteigender Linie ausgeschlossen? -/
def absteigendeAusgeschlossen (w : Wohnung) : Bool :=
  w.seniorenwohnung && w.grundversorgungVereinbart && w.hauptmieterBeiAbschlussMindestens60

/-- § 12 Abs 1 MRG: Hat die Person lange genug mit dem Hauptmieter gewohnt? Zwei Jahre (Ehegatte,
    Verwandte in gerader Linie) bzw. fünf Jahre (Geschwister); gleichgehalten ist das gemeinsame
    Beziehen der Wohnung, beim Ehegatten das Wohnen seit der Verehelichung, bei Kindern das Wohnen seit
    der Geburt. -/
def wohndauerAbtretung (p : Person) : Bool :=
  p.gemeinsamerHaushalt &&
  match p.verhaeltnis with
  | .ehegatte => 2 ≤ p.haushaltJahre || p.gemeinsamBezogen || p.seitVerehelichung
  | .verwandterAufsteigend => 2 ≤ p.haushaltJahre || p.gemeinsamBezogen
  | .verwandterAbsteigend => 2 ≤ p.haushaltJahre || p.gemeinsamBezogen || p.seitGeburt
  | .geschwister => 5 ≤ p.haushaltJahre || p.gemeinsamBezogen
  | _ => false

/-- § 12 Abs 1 und 3 MRG: Darf der Hauptmieter, der die Wohnung verlässt, sein Hauptmietrecht an diese
    Person abtreten? Nur Ehegatte, Verwandte in gerader Linie (einschließlich Wahlkinder) und Geschwister;
    der Lebensgefährte ist nicht genannt. Die Person muss im gemeinsamen Haushalt in der Wohnung
    gewohnt haben und wohnen (`gemeinsamerHaushalt`, Satz 1 und 2: „im gemeinsamen Haushalt in der Wohnung
    gewohnt haben“, auch beim gemeinsamen Beziehen). -/
def abtretungBerechtigt (w : Wohnung) (p : Person) : Bool :=
  match p.verhaeltnis with
  | .ehegatte => wohndauerAbtretung p
  | .verwandterAufsteigend => wohndauerAbtretung p
  | .verwandterAbsteigend => wohndauerAbtretung p && !absteigendeAusgeschlossen w
  | .geschwister => wohndauerAbtretung p
  | .lebensgefaehrte => false
  | .sonstige => false

/-- § 14 Abs 3 Satz 2 MRG: Ist die Person Lebensgefährte im Sinn des Gesetzes? Mindestens drei Jahre
    in der Wohnung in einer in wirtschaftlicher Hinsicht gleich einer Ehe eingerichteten
    Haushaltsgemeinschaft; gleichgehalten ist das gemeinsame Beziehen der Wohnung. -/
def istLebensgefaehrte (p : Person) : Bool :=
  p.verhaeltnis == .lebensgefaehrte && p.wirtschaftsgemeinschaft &&
    (3 ≤ p.haushaltJahre || p.gemeinsamBezogen)

/-- § 14 Abs 3 MRG: Ist die Person eintrittsberechtigt? Ehegatte, Lebensgefährte (im Sinn von Satz 2),
    Verwandte in gerader Linie und Geschwister, jeweils mit dringendem Wohnbedürfnis und bisherigem
    gemeinsamen Haushalt; Verwandte in absteigender Linie nicht im Fall des § 12 Abs 3. -/
def eintrittsberechtigt (w : Wohnung) (p : Person) : Bool :=
  p.dringendesWohnbeduerfnis && p.gemeinsamerHaushalt &&
    (match p.verhaeltnis with
     | .ehegatte => true
     | .lebensgefaehrte => istLebensgefaehrte p
     | .verwandterAufsteigend => true
     | .verwandterAbsteigend => !absteigendeAusgeschlossen w
     | .geschwister => true
     | .sonstige => false)

/-- § 14 Abs 2 Satz 1 MRG: Die Person tritt in den Mietvertrag ein, wenn sie eintrittsberechtigt ist
    und nicht binnen 14 Tagen nach dem Tod die Fortsetzung abgelehnt hat. -/
def trittEin (w : Wohnung) (p : Person) : Bool :=
  eintrittsberechtigt w p && !p.verzichtetBinnen14Tagen

/-- § 14 Abs 2 Satz 3 MRG: Alle eintrittsberechtigten Personen, die nicht verzichten, treten
    gemeinsam ein. -/
def eintretende (w : Wohnung) (ps : List Person) : List Person :=
  ps.filter (trittEin w)

/-! ## Sätze -/

/-- § 14 Abs 3 Satz 1: Eintritt setzt dringendes Wohnbedürfnis und bisherigen gemeinsamen Haushalt
    voraus, bei jeder Art der Verwandtschaft. -/
theorem eintritt_braucht_wohnbeduerfnis_und_haushalt (w : Wohnung) (p : Person)
    (h : eintrittsberechtigt w p = true) :
    p.dringendesWohnbeduerfnis = true ∧ p.gemeinsamerHaushalt = true := by
  unfold eintrittsberechtigt at h
  simp at h
  exact ⟨h.1.1, h.1.2⟩

/-- §§ 12 und 14 MRG: Der Lebensgefährte bekommt das Mietrecht nie nach § 12 abgetreten, auch wenn er
    nach § 14 eintrittsberechtigt wäre. -/
theorem lebensgefaehrte_eintritt_nicht_abtretung (w : Wohnung) (p : Person)
    (h : p.verhaeltnis = .lebensgefaehrte) : abtretungBerechtigt w p = false := by
  simp [abtretungBerechtigt, h]

/-- § 12 Abs 3, § 14 Abs 3 Satz 3 MRG: In der Seniorenwohnung mit Grundversorgung und Hauptmieter ab
    60 gibt es für Verwandte in absteigender Linie weder Abtretung noch Eintritt. -/
theorem seniorenwohnung_absteigende_ausgeschlossen (w : Wohnung) (p : Person)
    (hw : absteigendeAusgeschlossen w = true) (hp : p.verhaeltnis = .verwandterAbsteigend) :
    abtretungBerechtigt w p = false ∧ eintrittsberechtigt w p = false := by
  simp [abtretungBerechtigt, eintrittsberechtigt, hw, hp]

/-- Wer binnen 14 Tagen ablehnt, tritt nicht ein. -/
theorem ablehnung_verhindert_eintritt (w : Wohnung) (p : Person)
    (h : p.verzichtetBinnen14Tagen = true) : trittEin w p = false := by
  simp [trittEin, h]

/-! ## Beispiele (Nicht-Leerheit) -/

/-- Eine Tochter wohnt seit Geburt im gemeinsamen Haushalt der Mutter, hat dringendes Wohnbedürfnis:
    sie tritt ein, wenn sie nicht binnen 14 Tagen ablehnt; sie wäre auch abtretungsberechtigt. -/
theorem beispiel_tochter :
    let tochter : Person := { verhaeltnis := .verwandterAbsteigend, seitGeburt := true }
    trittEin {} tochter = true ∧ abtretungBerechtigt {} tochter = true ∧
    trittEin {} { tochter with verzichtetBinnen14Tagen := true } = false ∧
    trittEin {} { tochter with dringendesWohnbeduerfnis := false } = false ∧
    trittEin {} { tochter with gemeinsamerHaushalt := false } = false := by
  decide

/-- Lebensgefährte mit drei Jahren Haushaltsgemeinschaft: eintrittsberechtigt, aber nicht
    abtretungsberechtigt; mit zwei Jahren und ohne gemeinsames Beziehen nicht einmal eintrittsberechtigt. -/
theorem beispiel_lebensgefaehrte :
    let lg : Person := { verhaeltnis := .lebensgefaehrte, haushaltJahre := 3, wirtschaftsgemeinschaft := true }
    eintrittsberechtigt {} lg = true ∧ abtretungBerechtigt {} lg = false ∧
    eintrittsberechtigt {} { lg with haushaltJahre := 2 } = false ∧
    eintrittsberechtigt {} { lg with haushaltJahre := 2, gemeinsamBezogen := true } = true := by
  decide

/-- Abtretung: Kind mit zwei Jahren Haushalt ja, mit einem Jahr nein; Geschwister brauchen fünf Jahre;
    Ehegatte seit Verehelichung ohne Mindestzeit; eine sonstige Person (etwa Onkel) nie. -/
theorem beispiel_abtretung :
    abtretungBerechtigt {} { verhaeltnis := .verwandterAbsteigend, haushaltJahre := 2 } = true ∧
    abtretungBerechtigt {} { verhaeltnis := .verwandterAbsteigend, haushaltJahre := 1 } = false ∧
    abtretungBerechtigt {} { verhaeltnis := .geschwister, haushaltJahre := 4 } = false ∧
    abtretungBerechtigt {} { verhaeltnis := .geschwister, haushaltJahre := 5 } = true ∧
    abtretungBerechtigt {} { verhaeltnis := .ehegatte, seitVerehelichung := true } = true ∧
    abtretungBerechtigt {} { verhaeltnis := .sonstige, haushaltJahre := 20 } = false ∧
    abtretungBerechtigt {}
      { verhaeltnis := .verwandterAbsteigend, haushaltJahre := 2, gemeinsamerHaushalt := false } = false := by
  decide

/-- Seniorenwohnung: Das Kind tritt nicht ein; die Mutter als Verwandte in aufsteigender Linie schon. -/
theorem beispiel_seniorenwohnung :
    let senioren : Wohnung :=
      { seniorenwohnung := true, grundversorgungVereinbart := true, hauptmieterBeiAbschlussMindestens60 := true }
    absteigendeAusgeschlossen senioren = true ∧
    eintrittsberechtigt senioren { verhaeltnis := .verwandterAbsteigend } = false ∧
    eintrittsberechtigt senioren { verhaeltnis := .verwandterAufsteigend } = true ∧
    absteigendeAusgeschlossen { seniorenwohnung := true } = false := by
  decide

/-- Mehrere Berechtigte treten gemeinsam ein: von Ehegatte, Kind (lehnt ab) und Onkel bleibt der Ehegatte. -/
theorem beispiel_mehrere :
    (eintretende {} [{ verhaeltnis := .ehegatte }, { verhaeltnis := .verwandterAbsteigend, verzichtetBinnen14Tagen := true },
      { verhaeltnis := .sonstige }]).length = 1 := by
  decide

end AustrianLawLean.MRG.Eintritt
