import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.WertungSchnittstelle
import AustrianLawLean.AVG.Fristen

/-!
# Wählerevidenz: Berichtigungsverfahren, Fristen und Verwaltungsstrafen (§§ 4, 6 bis 11, 13 WEviG 2018)

Fassung: RIS, geltende Fassung am 12. Dezember 2026 (Wählerevidenzgesetz 2018, BGBl. I Nr. 106/2016,
Gesetzesnummer 20009720). § 4 (`NOR40251004`), § 6 (`NOR40188282`), § 7 (`NOR40271277`), § 8 (`NOR40188284`),
§ 9 (`NOR40251006`), § 10 (`NOR40188286`), § 11 (`NOR40188287`), § 13 (`NOR40188289`). Quelle aller Zitate:
Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

Zitate:
* **§ 6 Abs 1 WEviG:** „Jeder Staatsbürger kann unter Angabe seines Namens und der Wohnadresse zur
  Wählerevidenz schriftlich oder mündlich Berichtigungsanträge stellen. Der Antragsteller kann die Aufnahme
  einer zu erfassenden Person in die Wählerevidenz oder die Streichung einer nicht zu erfassenden Person aus
  dieser verlangen.“
* **§ 6 Abs 4 und 5 WEviG:** „(4) Wer offensichtlich mutwillig Berichtigungsanträge stellt, begeht eine
  Verwaltungsübertretung und ist von der Bezirksverwaltungsbehörde mit Geldstrafe bis zu 218 Euro, im Fall
  der Uneinbringlichkeit mit Ersatzfreiheitsstrafe bis zu zwei Wochen zu bestrafen. (5) Wer im
  Wähleranlageblatt wissentlich unwahre Angaben macht, begeht, wenn darin keine von den Gerichten zu
  bestrafende Handlung gelegen ist, eine Verwaltungsübertretung und wird mit Geldstrafe bis zu 218 Euro, im
  Fall der Uneinbringlichkeit mit Ersatzfreiheitsstrafe bis zu zwei Wochen bestraft.“
* **§ 4 Abs 4 WEviG:** „Wer Daten, die zur Führung des ZeWaeR oder von auf das ZeWaeR aufbauenden
  Datenverarbeitungen erhoben wurden und im ZeWaeR oder in auf das ZeWaeR aufbauenden Datenverarbeitungen
  gespeichert sind, nicht für durch Bundesgesetz festgelegte Zwecke verwendet, begeht, wenn darin keine von
  den Gerichten zu bestrafende Handlung gelegen ist, eine Verwaltungsübertretung und wird mit Geldstrafe bis
  zu 25 000 Euro, im Fall der Uneinbringlichkeit mit Ersatzfreiheitsstrafe bis zu sechs Wochen bestraft.“
* **§ 7 Abs 1 WEviG:** „Die Gemeinde hat die Personen, zu deren Eintragung in die Wählerevidenz ein
  Berichtigungsantrag gestellt wurde, hiervon unter gleichzeitiger Bekanntgabe der Gründe binnen zwei Wochen
  nach Einlangen des Berichtigungsantrages zu verständigen. Den Betroffenen steht es frei, binnen zwei Wochen
  nach Zustellung der Verständigung, schriftlich oder mündlich Einwendungen bei der zur Entscheidung über den
  Berichtigungsantrag berufenen Behörde vorzubringen.“
* **§ 8 WEviG** (Sätze 2 und 3): „Sie sind von ihren Vorsitzenden zur Entscheidung über die eingelangten
  Berichtigungsanträge mindestens einmal in jedem Kalendervierteljahr einzuberufen. Liegen in einem
  Kalendervierteljahr keine Berichtigungsanträge zur Entscheidung vor, so hat die Einberufung der
  Wahlbehörden für das betreffende Kalendervierteljahr zu entfallen.“
* **§ 9 WEviG:** „(1) Über den Berichtigungsantrag hat die Gemeindewahlbehörde, in Statutarstädten die
  Bezirkswahlbehörde, zu entscheiden. […] (3) Erfordert die Entscheidung eine Richtigstellung der
  Wählerevidenz, so hat die Gemeinde nach Eintritt der Rechtskraft der Entscheidung die Richtigstellung der
  Wählerevidenz unter Anführung der Entscheidungsdaten durchzuführen.“
* **§ 10 Abs 1 und 2 WEviG:** „(1) Gegen die Entscheidung gemäß § 9 Abs. 1 können der Antragsteller sowie der
  von der Entscheidung Betroffene binnen zwei Wochen nach Zustellung der Entscheidung bei der Gemeinde
  schriftlich eine Beschwerde einbringen. Die Gemeinde hat den Beschwerdegegner von der eingebrachten
  Beschwerde binnen zwei Wochen mit dem Hinweis zu verständigen, dass es ihm freisteht, innerhalb von zwei
  Wochen nach der an ihn ergangenen Verständigung in den Beschwerdeakt Einsicht und zu den vorgebrachten
  Beschwerdegründen Stellung zu nehmen. (2) Über die Beschwerde hat das Bundesverwaltungsgericht in der Sache
  selbst zu entscheiden.“
* **§ 11 Abs 2 WEviG:** „Wird eine erfasste Person aus der Wählerevidenz wegen Verlustes des Wahlrechtes zum
  Nationalrat gestrichen, so ist sie hiervon binnen zwei Wochen ab dem Tage der Streichung zu verständigen.“
* **§ 13 Abs 1 WEviG:** „Für die in diesem Bundesgesetz vorgesehenen Fristen gelten die Bestimmungen der
  §§ 32 und 33 AVG.“

Zu den Fristen siehe `AVG/Fristen.lean` (§§ 32, 33 AVG).

## Rechtsprechung

Abgefragt (12. 12. 2026): `ris.py judikatur "WählerevidenzG 2018 §2"` (VfGH 1, VwGH, BVwG, LVwG je 0 Treffer;
weitere Schreibweisen der Norm ebenfalls 0 Treffer außer unten), dazu die Volltextsuche „Wählerevidenz
Berichtigungsantrag“ beim VfGH (3 Rechtssätze). Zu §§ 6 bis 10 WEviG 2018 (Berichtigungsverfahren) fand sich im
RIS keine Entscheidung.

* **VfGH WIV90/2020 ua, 25. 11. 2020** (`ECLI:AT:VFGH:2020:WIV90.2020`), zum Wählerverzeichnis der Wiener
  Gemeinderatswahl, im Wortlaut: „Entgegen der Ansicht des Anfechtungswerbers sind Verfahren über die
  Aufnahme von Personen in Wählerverzeichnisse und die Streichung von Personen aus Wählerverzeichnissen auch
  nicht von Art6 EMRK umfasst.“ Das ist eine Aussage über das landesrechtliche Wählerverzeichnis; für das
  Berichtigungsverfahren nach dem WEviG gilt sie nur als **Analogie** (das Modell bildet sie nicht ab).
* **VfGH WIV2/2016, 9. 6. 2016** (`ECLI:AT:VFGH:2016:WIV2.2016`), zum aufgehobenen Wählerevidenzgesetz 1973:
  „Gemäß §8 Abs1 WählerevidenzG 1973 Möglichkeit der Einbringung einer Beschwerde gegen die Entscheidung der
  Gemeindewahlbehörde gem §7 Abs1 leg cit. Eine Anfechtung beim VfGH gemäß Art141 Abs1 litg B-VG ist somit
  erst in weiterer Folge gegen die Entscheidung des Verwaltungsgerichtes (§8 Abs2 WählerevidenzG 1973)
  möglich.“ Das ist eine Entscheidung zur Vorgängerregelung; im WEviG 2018 entscheidet nach § 10 Abs 2 das
  Bundesverwaltungsgericht. Das Modell verwendet sie nicht.

## Befunde

* **Die sechs Fristen des Berichtigungsverfahrens sind Zwei-Wochen-Fristen nach AVG (`zweiWochenBis`):** Verständigung des
  Betroffenen (§ 7 Abs 1), Einwendungen (§ 7 Abs 1), Beschwerde (§ 10 Abs 1), Verständigung des
  Beschwerdegegners und seine Stellungnahme (§ 10 Abs 1), Verständigung des Gestrichenen (§ 11 Abs 2). Sie
  enden am gleichen Wochentag zwei Wochen später und rücken nach § 33 Abs 2 AVG über Samstage, Sonntage,
  Feiertage, Karfreitag und den 24. Dezember (`zweiWochen_nie_frueher`, `zweiWochen_weihnachten`,
  `zweiWochen_ostern`).
* **Ein Werktag in Reichweite genügt (`zweiWochen_ist_werktag`):** Liegt auf den 14 Tagen ab dem
  rechnerischen Ende ein Tag, der nicht frei ist, endet die Frist an einem Tag, der nicht frei ist.
* **Verwaltungsstrafen (`strafeMutwillig`, `strafeUnwahreAngabe`, `strafeZeWaeR`):** Der Strafrahmen von
  218 Euro (und zwei Wochen Ersatzfreiheitsstrafe) gilt für mutwillige Berichtigungsanträge und für wissentlich
  unwahre Angaben im Wähleranlageblatt; die zweckwidrige Verwendung der Daten des Zentralen Wählerregisters
  hat 25 000 Euro und sechs Wochen. Bei zwei der drei Tatbestände tritt die Verwaltungsstrafe hinter eine
  gerichtlich zu bestrafende Handlung zurück („wenn darin keine von den Gerichten zu bestrafende Handlung
  gelegen ist“); bei dem mutwilligen Antrag (Abs 4) steht diese Einschränkung nicht im Wortlaut
  (`mutwillig_ohne_subsidiaritaet`). Ob ein Antrag „offensichtlich mutwillig“ ist, ist eine Wertung; das Modell
  lässt sie offen (`strafeMutwillig_monoton_exakt`).
* **Kalendervierteljahre (`kalendervierteljahr_grenzen`, `einberufung_gdw`):** Eine Wahlbehörde ist in einem
  Kalendervierteljahr einzuberufen, wenn in diesem Vierteljahr Berichtigungsanträge zur Entscheidung vorliegen.

## Lesarten und Annahmen

* Der Beginn der Zwei-Wochen-Fristen ist der Tag des genannten Ereignisses (Einlangen, Zustellung, Streichung);
  der Tag des Ereignisses zählt nach § 32 Abs 1 AVG nicht mit, die Frist endet nach § 32 Abs 2 AVG am
  Wochentag des Ereignisses zwei Wochen später. Für § 11 Abs 2 („binnen zwei Wochen ab dem Tage der
  Streichung“) ist das eine **Lesart**: Der Wortlaut „ab dem Tage“ könnte auch heißen, dass der Tag der
  Streichung mitzählt; § 13 Abs 1 verweist auf §§ 32 und 33 AVG, und das Modell wendet sie einheitlich an.
* Welche Tage frei sind, liefert der Aufrufer als Kalender (`AVG.Fristen.Kalender`).
* „Zur Entscheidung vorliegen“ (§ 8): Das Modell nimmt die Zahl der entscheidungsreifen Anträge als gegeben.

## Nicht modelliert

* Der Zuständigkeitswechsel der Behörden im Verfahren (§§ 8, 9 Abs 1), die Entscheidung in der Sache, das
  Verfahren vor dem Bundesverwaltungsgericht (§ 10 Abs 2) und der Eintritt der Rechtskraft; deshalb auch der
  früheste Tag der Richtigstellung nach § 9 Abs 3 nicht.
* Die Geheimhaltung der Namen der Antragsteller (§ 7 Abs 2), die Hauskundmachungen (§ 12), die Einsichtnahme
  (§ 5), die Kosten (siehe `WEviG/Kosten.lean`).
* Die Höhe der tatsächlich verhängten Strafe: das Gesetz nennt nur Höchstbeträge.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.WEviG.Berichtigung

open Grundlagen.Wertung Grundlagen.WertungSchnittstelle

/-! ## Zwei-Wochen-Fristen (§§ 7, 10, 11 in Verbindung mit § 13 WEviG, §§ 32, 33 AVG) -/

/-- § 32 Abs 2 und § 33 Abs 2 AVG (§ 13 Abs 1 WEviG): Letzter Tag einer Frist von zwei Wochen, die am Tag
    `beginn` (dem Tag des Ereignisses) begonnen hat. -/
def zweiWochenBis (k : AVG.Fristen.Kalender) (beginn : AVG.Fristen.Tag) : AVG.Fristen.Tag :=
  AVG.Fristen.fristEndeWochen k beginn 2

/-- § 7 Abs 1 Satz 1 WEviG: Ende der Frist, binnen der die Gemeinde die Person verständigen muss, zu deren
    Eintragung ein Berichtigungsantrag gestellt wurde (Beginn: Einlangen des Antrags). -/
def verstaendigungEnde (k : AVG.Fristen.Kalender) (einlangenAntrag : AVG.Fristen.Tag) : AVG.Fristen.Tag :=
  zweiWochenBis k einlangenAntrag

/-- § 7 Abs 1 Satz 2 WEviG: Ende der Frist für die Einwendungen des Betroffenen (Beginn: Zustellung der
    Verständigung). -/
def einwendungsfristEnde (k : AVG.Fristen.Kalender) (zustellung : AVG.Fristen.Tag) : AVG.Fristen.Tag :=
  zweiWochenBis k zustellung

/-- § 10 Abs 1 Satz 1 WEviG: Ende der Beschwerdefrist (Beginn: Zustellung der Entscheidung; für den
    Antragsteller und den Betroffenen läuft sie je ab ihrer Zustellung). -/
def beschwerdefristEnde (k : AVG.Fristen.Kalender) (zustellung : AVG.Fristen.Tag) : AVG.Fristen.Tag :=
  zweiWochenBis k zustellung

/-- § 10 Abs 1 Satz 2 WEviG, erster Teil: Ende der Frist, binnen der die Gemeinde den Beschwerdegegner von der
    Beschwerde verständigen muss (Beginn: Einbringen der Beschwerde bei der Gemeinde). -/
def beschwerdegegnerVerstaendigungEnde (k : AVG.Fristen.Kalender) (einlangenBeschwerde : AVG.Fristen.Tag) :
    AVG.Fristen.Tag :=
  zweiWochenBis k einlangenBeschwerde

/-- § 10 Abs 1 Satz 2 WEviG, zweiter Teil: Ende der Frist für Akteneinsicht und Stellungnahme des
    Beschwerdegegners (Beginn: Verständigung). -/
def stellungnahmefristEnde (k : AVG.Fristen.Kalender) (verstaendigung : AVG.Fristen.Tag) : AVG.Fristen.Tag :=
  zweiWochenBis k verstaendigung

/-- § 11 Abs 2 WEviG: Ende der Frist, binnen der die gestrichene Person zu verständigen ist (Beginn: Tag der
    Streichung; Lesart, siehe Dateikopf). -/
def streichungsVerstaendigungEnde (k : AVG.Fristen.Kalender) (streichung : AVG.Fristen.Tag) : AVG.Fristen.Tag :=
  zweiWochenBis k streichung

/-- Eine Frist von zwei Wochen endet nie vor dem vierzehnten Tag nach dem Ereignis. -/
theorem zweiWochen_nie_frueher (k : AVG.Fristen.Kalender) (t : AVG.Fristen.Tag) :
    t + 14 ≤ zweiWochenBis k t := by
  have := AVG.Fristen.verschiebe_nie_frueher k AVG.Fristen.maxVerschiebung (t + 7 * 2)
  simp only [zweiWochenBis, AVG.Fristen.fristEndeWochen]
  omega

/-- Hilfssatz: Liegt unter den nächsten `n` Tagen ab `t` ein Tag, der nicht frei ist, endet das Verschieben an
    einem Tag, der nicht frei ist. -/
theorem verschiebe_nicht_frei (k : AVG.Fristen.Kalender) :
    ∀ (n t : Nat), (∃ i, i < n ∧ AVG.Fristen.frei k (t + i) = false) →
      AVG.Fristen.frei k (AVG.Fristen.verschiebe k n t) = false := by
  intro n
  induction n with
  | zero => intro t ⟨i, hi, _⟩; omega
  | succ n ih =>
    intro t ⟨i, hi, hf⟩
    by_cases h : AVG.Fristen.frei k t = true
    · cases i with
      | zero => simp_all
      | succ j =>
        have := ih (t + 1) ⟨j, by omega, by rw [show t + 1 + j = t + (j + 1) by omega]; exact hf⟩
        simpa [AVG.Fristen.verschiebe, h] using this
    · simp only [Bool.not_eq_true] at h
      simp [AVG.Fristen.verschiebe, h]

/-- Liegt unter den 14 Tagen ab dem rechnerischen Ende ein Tag, der nicht frei ist, so endet die
    Zwei-Wochen-Frist an einem Tag, der nicht frei ist (der Fall ist hier immer erfüllt, solange der Kalender
    nicht zwei Wochen am Stück frei ist). -/
theorem zweiWochen_ist_werktag (k : AVG.Fristen.Kalender) (t : AVG.Fristen.Tag)
    (h : ∃ i, i < 14 ∧ AVG.Fristen.frei k (t + 14 + i) = false) :
    AVG.Fristen.frei k (zweiWochenBis k t) = false := by
  simp only [zweiWochenBis, AVG.Fristen.fristEndeWochen]
  exact verschiebe_nicht_frei k AVG.Fristen.maxVerschiebung (t + 14) h

/-- Beispiel Weihnachten (Kalender der Jahre 2026 und 2027): Ein Berichtigungsantrag langt am Donnerstag,
    10. Dezember 2026 ein. Zwei Wochen später ist Donnerstag, der 24. Dezember 2026 (frei nach § 33 Abs 2 AVG),
    dann Christtag, Stefanitag und Sonntag; die Frist endet am Montag, 28. Dezember 2026. -/
theorem zweiWochen_weihnachten :
    verstaendigungEnde AVG.Fristen.kalender2026 (AVG.Fristen.tagNr 2026 12 10) =
      AVG.Fristen.tagNr 2026 12 28 := by
  decide

/-- Beispiel Ostern: Eine Beschwerdefrist mit Zustellung am Freitag, 20. März 2026, endet rechnerisch am Freitag,
    3. April 2026 (Karfreitag, frei), danach Samstag, Sonntag und Ostermontag; sie endet am Dienstag,
    7. April 2026. Am Donnerstag, 2. April 2026 endet eine am 19. März 2026 begonnene Frist ohne Verschiebung. -/
theorem zweiWochen_ostern :
    beschwerdefristEnde AVG.Fristen.kalender2026 (AVG.Fristen.tagNr 2026 3 20) = AVG.Fristen.tagNr 2026 4 7 ∧
    beschwerdefristEnde AVG.Fristen.kalender2026 (AVG.Fristen.tagNr 2026 3 19) = AVG.Fristen.tagNr 2026 4 2 := by
  decide

/-! ## Kalendervierteljahr und Einberufung der Wahlbehörden (§ 8) -/

/-- § 8 Satz 2 WEviG: Das Kalendervierteljahr (1 bis 4) des Datums. -/
def kalendervierteljahr (d : Grundlagen.Datum) : Nat := (d.monat - 1) / 3 + 1

/-- § 8 Sätze 2 und 3 WEviG: Eine Wahlbehörde ist für das Kalendervierteljahr einzuberufen, wenn in ihm
    Berichtigungsanträge zur Entscheidung vorliegen („mindestens einmal“); sonst entfällt die Einberufung. -/
def einberufungErforderlich (antraegeZurEntscheidung : Nat) : Bool := decide (0 < antraegeZurEntscheidung)

/-- Die Kalendervierteljahre beginnen am 1. Jänner, 1. April, 1. Juli und 1. Oktober. -/
theorem kalendervierteljahr_grenzen :
    kalendervierteljahr ⟨2026, 3, 31⟩ = 1 ∧ kalendervierteljahr ⟨2026, 4, 1⟩ = 2 ∧
    kalendervierteljahr ⟨2026, 6, 30⟩ = 2 ∧ kalendervierteljahr ⟨2026, 7, 1⟩ = 3 ∧
    kalendervierteljahr ⟨2026, 9, 30⟩ = 3 ∧ kalendervierteljahr ⟨2026, 10, 1⟩ = 4 ∧
    kalendervierteljahr ⟨2026, 12, 31⟩ = 4 ∧ kalendervierteljahr ⟨2026, 1, 1⟩ = 1 := by
  decide

/-- Jedes Datum mit einem Monat von 1 bis 12 liegt in einem der vier Kalendervierteljahre. -/
theorem kalendervierteljahr_bereich (d : Grundlagen.Datum) (h1 : 1 ≤ d.monat) (h2 : d.monat ≤ 12) :
    1 ≤ kalendervierteljahr d ∧ kalendervierteljahr d ≤ 4 := by
  simp only [kalendervierteljahr]
  omega

/-- Einberufen wird genau dann, wenn mindestens ein Antrag zur Entscheidung vorliegt; ohne Antrag
    (null) entfällt die Einberufung, mit einem Antrag ist sie erforderlich. -/
theorem einberufung_gdw (n : Nat) : einberufungErforderlich n = true ↔ 1 ≤ n := by
  simp [einberufungErforderlich]
  omega

/-- Beispiele (beide Seiten): kein Antrag im Vierteljahr, keine Einberufung; ein Antrag, Einberufung. -/
example : einberufungErforderlich 0 = false ∧ einberufungErforderlich 1 = true := by decide

/-! ## Verwaltungsstrafen (§ 6 Abs 4 und 5, § 4 Abs 4) -/

/-- Ein Strafrahmen: Höchstbetrag der Geldstrafe in Cent und Höchstmaß der Ersatzfreiheitsstrafe in Wochen. Das
    Gesetz nennt Höchstgrenzen („bis zu“), keine feste Strafe. -/
structure Strafrahmen where
  /-- Höchstbetrag der Geldstrafe in Cent. -/
  geldCent : Nat
  /-- Höchstmaß der Ersatzfreiheitsstrafe im Fall der Uneinbringlichkeit, in Wochen. -/
  ersatzfreiheitWochen : Nat
  deriving DecidableEq, Repr

/-- Ausgang der Prüfung eines Straftatbestands. `offen` heißt: der Tatbestand hängt an einer nicht
    entschiedenen Wertung; das ist weder „straflos“ noch „strafbar“. -/
inductive Strafausgang where
  /-- Der Tatbestand ist nicht erfüllt: keine Verwaltungsstrafe nach dieser Bestimmung. -/
  | keinTatbestand
  /-- Die Handlung ist von den Gerichten zu bestrafen; die Verwaltungsübertretung tritt zurück. -/
  | gerichtlichZuBestrafen
  /-- Verwaltungsübertretung mit dem Höchstmaß des Strafrahmens. -/
  | verwaltungsstrafe (rahmen : Strafrahmen)
  /-- Nicht entschieden (Wertung offen). -/
  | offen
  deriving DecidableEq, Repr

/-- § 6 Abs 4 und 5 WEviG: 218 Euro, zwei Wochen Ersatzfreiheitsstrafe. -/
def rahmenAntrag : Strafrahmen := ⟨21800, 2⟩

/-- § 4 Abs 4 WEviG: 25 000 Euro, sechs Wochen Ersatzfreiheitsstrafe. -/
def rahmenZeWaeR : Strafrahmen := ⟨2500000, 6⟩

/-- § 6 Abs 4 WEviG: Wer offensichtlich mutwillig Berichtigungsanträge stellt, ist von der
    Bezirksverwaltungsbehörde zu bestrafen. Ob der Antrag „offensichtlich mutwillig“ ist, ist eine Wertung
    (`mutwillig`); bei `offen` bleibt das Ergebnis offen. Der Wortlaut des Abs 4 enthält anders als Abs 5 keine
    Einschränkung für gerichtlich strafbare Handlungen. -/
def strafeMutwillig (mutwillig : Wertung) : Strafausgang :=
  match mutwillig with
  | .ja => .verwaltungsstrafe rahmenAntrag
  | .nein => .keinTatbestand
  | .offen => .offen

/-- § 6 Abs 5 WEviG: Wer im Wähleranlageblatt wissentlich unwahre Angaben macht, wird bestraft, „wenn darin
    keine von den Gerichten zu bestrafende Handlung gelegen ist“. Feststehende Ausschlüsse gehen vor:
    ohne wissentlich unwahre Angabe kein Tatbestand; ist die Handlung gerichtlich zu bestrafen, keine
    Verwaltungsstrafe. -/
def strafeUnwahreAngabe (wissentlichUnwahr gerichtlichZuBestrafen : Bool) : Strafausgang :=
  if wissentlichUnwahr = false then .keinTatbestand
  else if gerichtlichZuBestrafen = true then .gerichtlichZuBestrafen
  else .verwaltungsstrafe rahmenAntrag

/-- § 4 Abs 4 WEviG: Wer Daten des ZeWaeR nicht für durch Bundesgesetz festgelegte Zwecke verwendet, wird bestraft,
    „wenn darin keine von den Gerichten zu bestrafende Handlung gelegen ist“. -/
def strafeZeWaeR (zweckwidrigVerwendet gerichtlichZuBestrafen : Bool) : Strafausgang :=
  if zweckwidrigVerwendet = false then .keinTatbestand
  else if gerichtlichZuBestrafen = true then .gerichtlichZuBestrafen
  else .verwaltungsstrafe rahmenZeWaeR

/-- Jeder Ausgang jeder Entscheidungsfunktion wird erreicht (Nicht-Leerheit). -/
example :
    strafeMutwillig .ja = .verwaltungsstrafe ⟨21800, 2⟩ ∧ strafeMutwillig .nein = .keinTatbestand ∧
    strafeMutwillig .offen = .offen ∧
    strafeUnwahreAngabe true false = .verwaltungsstrafe ⟨21800, 2⟩ ∧
    strafeUnwahreAngabe true true = .gerichtlichZuBestrafen ∧
    strafeUnwahreAngabe false true = .keinTatbestand ∧
    strafeZeWaeR true false = .verwaltungsstrafe ⟨2500000, 6⟩ ∧
    strafeZeWaeR true true = .gerichtlichZuBestrafen ∧
    strafeZeWaeR false false = .keinTatbestand := by
  decide

/-- Der Strafrahmen für Berichtigungsanträge und das Wähleranlageblatt ist 218 Euro und zwei Wochen; der für die
    Verwendung der Daten des Zentralen Wählerregisters ist 25 000 Euro und sechs Wochen. -/
theorem strafrahmen_betraege :
    rahmenAntrag.geldCent = 218 * 100 ∧ rahmenAntrag.ersatzfreiheitWochen = 2 ∧
    rahmenZeWaeR.geldCent = 25000 * 100 ∧ rahmenZeWaeR.ersatzfreiheitWochen = 6 := by
  decide

/-- Befund: Der mutwillige Antrag ist auch dann zu bestrafen, wenn eine gerichtlich zu bestrafende Handlung
    vorläge: § 6 Abs 4 enthält keine Einschränkung, das Modell kennt dafür keinen Eingabeparameter. Zur
    Gegenprobe: Abs 5 und § 4 Abs 4 haben ihn und geben dann `gerichtlichZuBestrafen`. -/
theorem mutwillig_ohne_subsidiaritaet :
    strafeMutwillig .ja = .verwaltungsstrafe rahmenAntrag ∧
    strafeUnwahreAngabe true true ≠ .verwaltungsstrafe rahmenAntrag ∧
    strafeZeWaeR true true ≠ .verwaltungsstrafe rahmenZeWaeR := by
  decide

/-- Der Strafausgang als flacher Ergebnistyp mit dem Offen-Ausgang `Strafausgang.offen`
    (`Grundlagen.WertungSchnittstelle`). -/
instance : Verfeinerbar Strafausgang := Verfeinerbar.flach Strafausgang.offen

/-- **Satz (Monotonie und Exaktheit, `strafeMutwillig`):** Entscheidet man die Wertung, verfeinert sich das
    Ergebnis: `offen` darf sich entscheiden, Entschiedenes bleibt. Und das Ergebnis ist genau dann offen, wenn
    zwei Verfeinerungen der Wertung verschieden ausgehen (`ja` gibt die Strafe, `nein` keinen Tatbestand). -/
theorem strafeMutwillig_monoton_exakt : Monoton strafeMutwillig ∧ Exakt strafeMutwillig :=
  flach_monoton_exakt Strafausgang.offen (fun w : Wertung => w) (fun _ => .verwaltungsstrafe rahmenAntrag)
    (fun _ => .keinTatbestand) (fun w => by cases w <;> rfl) (fun _ _ h => h) exakt_wertung
    (fun _ _ _ => rfl) (fun _ _ _ => rfl) (fun _ => by simp) (fun _ => by simp) (fun _ _ => by simp)

end AustrianLawLean.WEviG.Berichtigung
