import AustrianLawLean.Grundlagen.Datum

/-!
# Omnibuslenker: Fahrerqualifizierungsnachweis, Weiterbildung, Arbeitszeit selbstständiger Kraftfahrer (§§ 14a, 14c, 18b bis 18e GelverkG 1996)

Fassung: RIS, geltende Fassung am 9. Dezember 2026, CC BY 4.0. Gelegenheitsverkehrs-Gesetz 1996 (GelverkG) § 14a (`NOR40270580`, ab 25. Juli 2025), § 14c (`NOR40270582`, ab 25. Juli 2025), § 18b (`NOR40147522`), § 18c (`NOR40147523`),
§ 18d (`NOR40147524`), § 18e (`NOR40147525`). Eine Abfrage mit Datum 1. Jänner 2027 und 1. Jänner 2030 liefert dieselben Dokumentnummern; eine kundgemachte künftige Fassung gibt es nicht.

Zitate:
* **§ 14a Abs 1 GelverkG** (Schluss): „3. denen nach dem 9. September 2008 eine Lenkberechtigung für die Klassen D1, D1E, D oder DE erstmals erteilt wurde, haben einen von der zuständigen Behörde eines Mitgliedstaates ausgestellten
  Fahrerqualifizierungsnachweis mitzuführen und den Aufsichtsorganen auf Verlangen auszuhändigen.“
* **§ 14a Abs 2 GelverkG:** „In Abs. 1 Z 1 und 2 genannte Lenker von Kraftfahrzeugen für die gewerbsmäßige Beförderung von Personen mit Omnibussen, denen vor dem 10. September 2008 eine Lenkberechtigung für die Klassen D1,
  D1E, D oder DE erstmals erteilt wurde, haben ab dem 10. September 2013 einen von der zuständigen Behörde eines Mitgliedstaates ausgestellten Fahrerqualifizierungsnachweis mitzuführen und den Aufsichtsorganen auf Verlangen
  auszuhändigen.“
* **§ 14a Abs 5 GelverkG** (Satz 1): „Für Lenker, die in § 14d genannt sind, ist von der Behörde ein Fahrerqualifizierungsnachweis für jeweils fünf Jahre auszustellen, wenn ein Nachweis über eine Grundqualifikation oder
  eine Weiterbildung vorgelegt wird.“
* **§ 14c Abs 1 GelverkG** (Satz 1): „Lenker von Kraftfahrzeugen für die gewerbsmäßige Beförderung von Personen mit Omnibussen, die Inhaber eines Fahrerqualifizierungsnachweises sind, müssen entweder alle fünf Jahre vor Ablauf
  der Gültigkeitsdauer des Fahrerqualifizierungsnachweises oder – wenn die Gültigkeitsdauer bereits abgelaufen ist – vor einer Wiederaufnahme der Tätigkeit eine Weiterbildung nachweisen.“
* **§ 14c Abs 2 GelverkG** (Satz 1 bis 3): „Die Weiterbildung darf nur von Ausbildungsstätten auf Grund einer Ermächtigung des Landeshauptmannes durchgeführt werden. Diese ist auf Antrag zu erteilen, wenn der Antragsteller
  die durch Verordnung des Bundesministers für Klimaschutz, Umwelt, Energie, Mobilität, Innovation und Technologie festgelegten Voraussetzungen erfüllt. Die Ermächtigung ist zu widerrufen, wenn die Voraussetzungen für die
  Erteilung nicht mehr gegeben sind.“
* **§ 18c GelverkG:** „Die durchschnittliche wöchentliche Arbeitszeit eines selbstständigen Kraftfahrers darf 48 Stunden nicht überschreiten. Die wöchentliche Höchstarbeitszeit kann bis zu 60 Stunden betragen, sofern der
  Wochendurchschnitt in einem Zeitraum von sechs Monaten 48 Stunden nicht übersteigt.“
* **§ 18d GelverkG:** „(1) Die Tagesarbeitszeit eines selbstständigen Kraftfahrers ist 1. bei einer Gesamtdauer zwischen sechs und neun Stunden durch eine Ruhepause von mindestens 30 Minuten, 2. bei einer Gesamtdauer von
  mehr als neun Stunden durch eine Ruhepause von mindestens 45 Minuten, zu unterbrechen. Die Ruhepause ist spätestens nach sechs Stunden einzuhalten. (2) Die Ruhepause kann in mehrere Teile von mindestens 15 Minuten
  aufgeteilt werden. (3) Bei Teilung der Ruhepause nach Abs. 2 ist der erste Teil nach spätestens sechs Stunden einzuhalten.“
* **§ 18e GelverkG:** „(1) Die Tagesarbeitszeit eines selbstständigen Kraftfahrers darf an Tagen, an denen er Nachtarbeit leistet, zehn Stunden nicht überschreiten. (2) Der selbstständige Kraftfahrer hat Nachtarbeit binnen 14
  Tagen durch eine Verlängerung einer täglichen oder wöchentlichen Ruhezeit im Ausmaß der geleisteten Nachtarbeit auszugleichen.“
* **§ 18b Z 6 und 7 GelverkG:** „Nachtzeit: die Zeit zwischen 0.00 Uhr und 04.00 Uhr;“ „Nachtarbeit: jede Arbeit, die während der Nachtzeit ausgeführt wird.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur "GelVerkG 1996 §14a" --gericht Vwgh` (0 Treffer), `… §14c` (2 Treffer, beide Ra 2016/03/0063), `… §18c` und `… §18d` (je 0 Treffer). Zu § 14c Abs 2 sagt **VwGH Ra 2016/03/0063**
(ECLI:AT:VWGH:2017:RA2016030063.L09): „§ 14c Abs 2 zweiter Satz GelverkG 1996, § 19b Abs 2 zweiter Satz GütbefG 1995 und § 44c Abs 2 zweiter Satz KflG 1999 iVm § 13 Grundqualifikations- WeiterbildungsV
Berufskraftfahrer 2008 dürfen daher nicht so ausgelegt werden, dass die Ermächtigung einer Ausbildungsstätte zur Weiterbildung von Berufskraftfahrern schon dann widerrufen werden dürfte, wenn die betreffende
Ausbildungsstätte das in § 13 Abs 2 Z 5 Grundqualifikations-WeiterbildungsV Berufskraftfahrer 2008 geforderte Qualitätssicherungssystem zur Gewährleistung der Vermittlung der Inhalte und zur Erreichung der Ziele der
Weiterbildung nicht hinreichend nachweisen kann.“ Das Modell übernimmt das in `widerrufZulaessig`. Zum Fahrerqualifizierungsnachweis und zur Arbeitszeit wurde keine Rechtsprechung gefunden.

## Annahmen (Lesart)

* **Fünf Jahre (§ 14a Abs 5, § 14c Abs 1):** Das Gesetz sagt nicht, wie die Gültigkeitsdauer „für jeweils fünf Jahre“ gezählt wird. Das Modell zählt wie § 32 Abs 2 AVG die Jahresfrist (`Datum.plusJahre`, mit Klemmregel
  am Monatsende) und lässt die Gültigkeit am Tag mit derselben Zahl enden; § 32 AVG ordnet das für die Gültigkeitsdauer nicht an: **Lesart**, nicht entschieden.
* **„Vor Ablauf der Gültigkeitsdauer“ (§ 14c Abs 1):** Der Nachweis ist rechtzeitig, wenn er spätestens am letzten Tag der Gültigkeit vorliegt: **Lesart**.
* **„Zwischen sechs und neun Stunden“ (§ 18d Abs 1 Z 1):** Beide Grenzen (genau sechs, genau neun Stunden) zählen zur Z 1; erst mehr als neun Stunden lösen die 45 Minuten aus. Unter sechs Stunden schreibt § 18d keine
  Ruhepause vor (nicht geregelt, nicht „keine nötig“ im Sinn einer Ausnahme): **Lesart**.
* **Beginn der Ruhepause nach sechs Stunden:** Der Beginn des (ersten) Pausenteils liegt spätestens sechs Stunden nach Arbeitsbeginn (Minuten seit Arbeitsbeginn): **Lesart**.
* **Sechs Monate (§ 18c):** Das Modell vergleicht den Durchschnitt der Wochenwerte, die der Aufrufer für den Sechsmonatszeitraum übergibt; wie viele Wochen das sind (26 oder 27), sagt das Gesetz nicht.
* **14 Tage (§ 18e Abs 2):** Der Ausgleich ist spätestens am 14. Tag nach dem Tag der Nachtarbeit zu erledigen (`Datum.plusTage`, Tag der Nachtarbeit nicht mitgezählt): **Lesart**.
* **Geltungsbereich:** § 18b bis § 18e gelten nur für selbstständige Kraftfahrer im Sinn des § 18b Z 1; angestellte Lenker unterliegen dem Arbeitszeitrecht, das hier nicht modelliert ist.

## Befunde

* **Zwei Stichtage (`mitfuehrpflicht_beispiele`):** Wer die Lenkberechtigung nach dem 9. September 2008 erstmals erhielt, muss den Nachweis sofort mitführen; wer sie früher erhielt, erst ab 10. September 2013.
* **Qualitätssicherung allein genügt nicht für den Widerruf (`qualitaetssicherung_allein_kein_widerruf`):** Nach dem Rechtssatz darf die Ermächtigung nicht widerrufen werden, wenn nur das Qualitätssicherungssystem nicht
  nachgewiesen wird.
* **Pause und Ausgleich (`ruhepause_beispiele`, `nachtarbeit_beispiele`):** Ab mehr als neun Stunden Tagesarbeitszeit sind 45 Minuten Pause nötig; unter sechs Stunden schreibt § 18d keine Pause vor
  (`keineVorschriftNachParagraph18d`, nicht „zulässig“). In der Nachtzeit (0.00 bis 4.00 Uhr) geleistete Minuten, auch bei einem Dienst über Mitternacht, sind durch Ruhezeit im selben Ausmaß binnen 14 Tagen
  auszugleichen; die Tagesgrenze von zehn Stunden gilt nur an Tagen mit Nachtarbeit (an anderen Tagen `keineGrenzeNachParagraph18e`).
* **Wochenarbeitszeit (`jede_woche_bis_48_stunden_zulaessig`, `zulaessig_hoechstens_60_stunden_je_woche`):** Wer in keiner Woche über 48 Stunden arbeitet, erfüllt den Durchschnitt immer; keine Woche darf über 60 Stunden liegen.

## Nicht modelliert

* Die Ausnahmen des § 14a Abs 3 (Lenker von Fahrzeugen bis 45 km/h, Streitkräfte, Feuerwehr, Probefahrten und so weiter) sind ein Parameter (`ausnahmeAbs3`), nicht im Einzelnen geprüft; ebenso § 14a Abs 4 (der Code „95“ und das
  Modell nach Richtlinie (EU) 2022/2561).
* § 14b (Grundqualifikation, Prüfungskommission), § 14d und § 14e, die Verordnung zur Weiterbildung (Stundenumfang) und die Ermächtigung der Ausbildungsstätten außer dem Widerruf; § 18a (Verkehrsunternehmensregister),
  § 18f (Kontrolle). Die Arbeitszeitgrenzen für angestellte Lenker, Ruhezeiten nach der Verordnung (EG) Nr. 561/2006.
* Die Wochenrechnung (Montag 0.00 bis Sonntag 24.00 Uhr, § 18b Z 4) wird dem Aufrufer überlassen; die Minutenwerte setzt er ein. Die Minuten der Arbeitszeit setzt der Aufrufer ein (ohne Ruhepausen, § 18b Z 3);
  ein Dienst dauert höchstens 24 Stunden (Tagesarbeitszeit, § 18b Z 5); die Nachtarbeit zählt am Beginntag und am Folgetag (`nachtarbeitMinuten`).
* § 14c Abs 1 Satz 2 (Lenker mit Lenkberechtigung vor dem 10. September 2008: Weiterbildung spätestens bis 10. September 2013) und die Pflicht der Ausbildungsstätten zur Bescheinigung (§ 14c Abs 2 Satz 4).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.GelverkG.Lenker

open AustrianLawLean.Grundlagen

/-! ## Fahrerqualifizierungsnachweis (§ 14a) -/

/-- Staatsangehörigkeit des Lenkers im Sinn des § 14a Abs 1 Z 1 und 2. -/
inductive Staatsangehoerigkeit where
  /-- Staatsangehöriger eines Mitgliedstaates der Europäischen Union (Z 1). -/
  | mitgliedstaat
  /-- Drittlandsangehöriger (Z 2); die Pflicht gilt nur, wenn er von einem in einem Mitgliedstaat niedergelassenen Unternehmen beschäftigt oder eingesetzt wird. -/
  | drittland (beiUnternehmenImMitgliedstaat : Bool)
  deriving DecidableEq, Repr

/-- Ein Omnibuslenker für die Prüfung der Mitführpflicht. -/
structure Lenker where
  /-- Staatsangehörigkeit. -/
  staat : Staatsangehoerigkeit
  /-- Tag der erstmaligen Erteilung der Lenkberechtigung für D1, D1E, D oder DE. -/
  lenkberechtigungErstmals : Datum
  /-- Eine Ausnahme des § 14a Abs 3 liegt vor (Parameter, siehe Dateikopf). -/
  ausnahmeAbs3 : Bool
  deriving DecidableEq, Repr

/-- Der Stichtag 9. September 2008 (§ 14a Abs 1 Z 3). -/
def stichtag2008 : Datum := ⟨2008, 9, 9⟩

/-- Der Stichtag 10. September 2013 (§ 14a Abs 2). -/
def stichtag2013 : Datum := ⟨2013, 9, 10⟩

/-- § 14a Abs 1 Z 1 und 2 GelverkG: Gehört der Lenker zum Personenkreis? -/
def Lenker.imKreis (l : Lenker) : Bool :=
  match l.staat with
  | .mitgliedstaat => true
  | .drittland b => b

/-- § 14a Abs 1, 2, 3 GelverkG: Muss der Lenker am Tag `am` den Fahrerqualifizierungsnachweis mitführen? Wer die Lenkberechtigung nach dem 9. September 2008 erstmals erhielt, muss ihn sofort mitführen (Abs 1),
wer sie davor erhielt, ab dem 10. September 2013 (Abs 2); die Ausnahmen des Abs 3 sind ein Parameter. -/
def mitfuehrpflicht (l : Lenker) (am : Datum) : Bool :=
  l.imKreis && !l.ausnahmeAbs3 &&
    (if Datum.lt stichtag2008 l.lenkberechtigungErstmals then true else Datum.le stichtag2013 am)

/-- Beispiele: Ein Lenker mit Lenkberechtigung seit 2012 (neu): Pflicht jederzeit; einer seit 2005 (alt): erst ab 10. 9. 2013; Drittlandsangehöriger bei einem Unternehmen außerhalb der Union: keine Pflicht. -/
theorem mitfuehrpflicht_beispiele :
    mitfuehrpflicht ⟨.mitgliedstaat, ⟨2012, 3, 1⟩, false⟩ ⟨2012, 6, 1⟩ = true ∧
    mitfuehrpflicht ⟨.mitgliedstaat, ⟨2005, 3, 1⟩, false⟩ ⟨2013, 9, 9⟩ = false ∧
    mitfuehrpflicht ⟨.mitgliedstaat, ⟨2005, 3, 1⟩, false⟩ ⟨2013, 9, 10⟩ = true ∧
    mitfuehrpflicht ⟨.drittland false, ⟨2012, 3, 1⟩, false⟩ ⟨2020, 1, 1⟩ = false ∧
    mitfuehrpflicht ⟨.drittland true, ⟨2012, 3, 1⟩, false⟩ ⟨2020, 1, 1⟩ = true ∧
    mitfuehrpflicht ⟨.mitgliedstaat, ⟨2012, 3, 1⟩, true⟩ ⟨2020, 1, 1⟩ = false ∧
    mitfuehrpflicht ⟨.mitgliedstaat, ⟨2008, 9, 9⟩, false⟩ ⟨2010, 1, 1⟩ = false ∧
    mitfuehrpflicht ⟨.mitgliedstaat, ⟨2008, 9, 10⟩, false⟩ ⟨2010, 1, 1⟩ = true := by
  decide

/-- (Definitionssatz, ausgewiesen: entfaltet `mitfuehrpflicht`.) Eine Ausnahme nach § 14a Abs 3 hebt die Pflicht in jedem Fall auf. -/
theorem ausnahme_keine_pflicht (l : Lenker) (am : Datum) (h : l.ausnahmeAbs3 = true) : mitfuehrpflicht l am = false := by
  simp [mitfuehrpflicht, h]

/-! ## Gültigkeit und Weiterbildung (§ 14a Abs 5, § 14c Abs 1) -/

/-- § 14a Abs 5, § 14c Abs 1 GelverkG: Letzter Tag der Gültigkeit eines ab `ausgestellt` für fünf Jahre ausgestellten Nachweises (Lesart siehe Dateikopf). -/
def gueltigBis (ausgestellt : Datum) : Datum := ausgestellt.plusJahre 5

/-- Stand der Weiterbildungspflicht. -/
inductive Weiterbildungsstand where
  /-- Die Weiterbildung ist rechtzeitig nachgewiesen. -/
  | erfuellt
  /-- Der Nachweis ist noch offen; er ist spätestens an diesem Tag zu erbringen (Lesart). -/
  | offenBis (tag : Datum)
  /-- Die Gültigkeitsdauer ist abgelaufen und die Weiterbildung nicht nachgewiesen: Die Tätigkeit darf erst nach dem Nachweis wieder aufgenommen werden. -/
  | taetigkeitNurNachNachweis
  deriving DecidableEq, Repr

/-- § 14c Abs 1 GelverkG: Wie steht es am Tag `heute` um die Weiterbildung eines Lenkers, dessen Nachweis am Tag `ausgestellt` ausgestellt wurde und der sie am Tag `nachweis` nachgewiesen hat (`none`: noch nicht)?
Ein Nachweis, der erst nach Ablauf erbracht wird, genügt für die Wiederaufnahme; ein rechtzeitiger Nachweis ist einer bis zum letzten Gültigkeitstag. -/
def pruefeWeiterbildung (ausgestellt : Datum) (nachweis : Option Datum) (heute : Datum) : Weiterbildungsstand :=
  match nachweis with
  | some n => if Datum.le n heute then .erfuellt else (if Datum.le heute (gueltigBis ausgestellt) then .offenBis (gueltigBis ausgestellt) else .taetigkeitNurNachNachweis)
  | none => if Datum.le heute (gueltigBis ausgestellt) then .offenBis (gueltigBis ausgestellt) else .taetigkeitNurNachNachweis

/-- Befund: Ein vor Ablauf nicht nachgewiesener Nachweis führt zur Sperre der Tätigkeit bis zum Nachweis. Beispiel: Nachweis ausgestellt am 15. 3. 2021, gültig bis 15. 3. 2026; am 9. 12. 2026 ohne Weiterbildung
gesperrt, mit Weiterbildung vom 1. 12. 2026 erfüllt, am 1. 2. 2026 noch offen. -/
theorem weiterbildung_beispiele :
    gueltigBis ⟨2021, 3, 15⟩ = ⟨2026, 3, 15⟩ ∧
    pruefeWeiterbildung ⟨2021, 3, 15⟩ none ⟨2026, 12, 9⟩ = .taetigkeitNurNachNachweis ∧
    pruefeWeiterbildung ⟨2021, 3, 15⟩ (some ⟨2026, 12, 1⟩) ⟨2026, 12, 9⟩ = .erfuellt ∧
    pruefeWeiterbildung ⟨2021, 3, 15⟩ none ⟨2026, 2, 1⟩ = .offenBis ⟨2026, 3, 15⟩ ∧
    pruefeWeiterbildung ⟨2020, 2, 29⟩ none ⟨2025, 2, 28⟩ = .offenBis ⟨2025, 2, 28⟩ := by
  decide

/-- (Definitionssatz, ausgewiesen: entfaltet `pruefeWeiterbildung`.) Befund: Mit nachgewiesener Weiterbildung am oder vor dem Prüftag ist die Pflicht nie offen. -/
theorem nachweis_erfuellt (a n h : Datum) (hn : Datum.le n h = true) :
    pruefeWeiterbildung a (some n) h = .erfuellt := by
  simp [pruefeWeiterbildung, hn]

/-- § 14c Abs 2 Satz 3 GelverkG nach VwGH Ra 2016/03/0063 (L09): Der Widerruf der Ermächtigung ist nur zulässig, wenn eine Voraussetzung für die Erteilung weggefallen ist; ein nicht hinreichend nachgewiesenes
Qualitätssicherungssystem allein (`qsNichtNachweisbar`) ist kein Widerrufsgrund. `weitereVoraussetzungFehlt`: eine andere Voraussetzung ist weggefallen. Das Gesetz sagt mehr als „zulässig“: Die Ermächtigung „ist zu widerrufen“,
wenn die Voraussetzungen nicht mehr gegeben sind; das Modell gibt nur die notwendige Bedingung (`true` heißt: Widerruf nicht ausgeschlossen, nicht: Widerruf geboten). -/
def widerrufZulaessig (weitereVoraussetzungFehlt _qsNichtNachweisbar : Bool) : Bool :=
  weitereVoraussetzungFehlt

/-- (Definitionssatz, ausgewiesen: entfaltet `widerrufZulaessig`.) Befund: Fehlt nur der Nachweis des Qualitätssicherungssystems, darf nicht widerrufen werden; fehlt eine andere Voraussetzung, ist der Widerruf nicht ausgeschlossen (das Gesetz gebietet ihn). -/
theorem qualitaetssicherung_allein_kein_widerruf :
    widerrufZulaessig false true = false ∧ widerrufZulaessig true false = true ∧ widerrufZulaessig true true = true := by
  decide

/-! ## Arbeitszeit selbstständiger Kraftfahrer (§§ 18c bis 18e) -/

/-- Eine Stunde in Minuten. -/
def stunde : Nat := 60

/-- § 18c GelverkG: Die Wochenarbeitszeiten (Minuten) der Wochen eines Sechsmonatszeitraums: Keine Woche darf über 60 Stunden liegen, und der Durchschnitt darf 48 Stunden nicht übersteigen. -/
def wochenarbeitszeitZulaessig (wochen : List Nat) : Bool :=
  wochen.all (fun w => decide (w ≤ 60 * stunde)) && decide (wochen.sum ≤ 48 * stunde * wochen.length)

/-- (Definitionssatz, ausgewiesen: entfaltet `wochenarbeitszeitZulaessig`.) Befund: Zulässig heißt: keine Woche über 60 Stunden. -/
theorem zulaessig_hoechstens_60_stunden_je_woche (wochen : List Nat) (h : wochenarbeitszeitZulaessig wochen = true) (w : Nat) (hw : w ∈ wochen) :
    w ≤ 60 * stunde := by
  unfold wochenarbeitszeitZulaessig at h
  simp only [Bool.and_eq_true, List.all_eq_true, decide_eq_true_eq] at h
  exact h.1 w hw

/-- Befund: Wer in keiner Woche mehr als 48 Stunden arbeitet, erfüllt § 18c. -/
theorem jede_woche_bis_48_stunden_zulaessig (wochen : List Nat) (h : ∀ w ∈ wochen, w ≤ 48 * stunde) :
    wochenarbeitszeitZulaessig wochen = true := by
  have hsum : ∀ l : List Nat, (∀ w ∈ l, w ≤ 48 * stunde) → l.sum ≤ 48 * stunde * l.length := by
    intro l
    induction l with
    | nil => intro _; simp
    | cons a t ih =>
      intro hl
      have h1 := hl a (by simp)
      have h2 := ih (fun w hw => hl w (by simp [hw]))
      simp only [List.sum_cons, List.length_cons]
      rw [Nat.mul_add, Nat.mul_one]
      omega
  unfold wochenarbeitszeitZulaessig
  simp only [Bool.and_eq_true, List.all_eq_true, decide_eq_true_eq]
  refine ⟨fun w hw => ?_, hsum wochen h⟩
  have := h w hw
  unfold stunde at *
  omega

/-- Beispiele: Drei Wochen mit 55, 50 und 35 Stunden: Durchschnitt 46 Stunden, zulässig; 61 Stunden in einer Woche: unzulässig; 55, 55 und 45 Stunden: Durchschnitt 51 Stunden, unzulässig. -/
theorem wochenarbeitszeit_beispiele :
    wochenarbeitszeitZulaessig [55 * 60, 50 * 60, 35 * 60] = true ∧
    wochenarbeitszeitZulaessig [61 * 60, 20 * 60] = false ∧
    wochenarbeitszeitZulaessig [55 * 60, 55 * 60, 45 * 60] = false := by
  decide

/-- § 18d Abs 1 GelverkG: Mindestdauer der Ruhepause in Minuten für eine Tagesarbeitszeit in Minuten: mehr als neun Stunden: 45; sechs bis neun Stunden (beide Grenzen eingeschlossen, Lesart): 30; darunter keine Vorschrift (0). -/
def mindestRuhepause (tagesarbeitszeit : Nat) : Nat :=
  if 9 * stunde < tagesarbeitszeit then 45 else if 6 * stunde ≤ tagesarbeitszeit then 30 else 0

/-- Ergebnis der Prüfung der Ruhepause. -/
inductive Ruhepause where
  /-- Die Pause entspricht § 18d. -/
  | zulaessig
  /-- Die Tagesarbeitszeit ist kürzer als sechs Stunden: § 18d schreibt keine Pause vor (von § 18d nicht geregelt, also nicht etwa „erlaubt“ oder „entbehrlich“). -/
  | keineVorschriftNachParagraph18d
  /-- Die Summe der Pausenteile ist kürzer als die Mindestdauer. -/
  | zuKurz
  /-- Bei geteilter Pause ist ein Teil kürzer als 15 Minuten (Abs 2). -/
  | teilKuerzerAls15Minuten
  /-- Der (erste) Pausenteil beginnt später als sechs Stunden nach Arbeitsbeginn (Abs 1 Satz 2, Abs 3). -/
  | zuSpaet
  deriving DecidableEq, Repr

/-- § 18d GelverkG: Prüft die Ruhepausen eines Tages. `teile`: Dauer der Pausenteile in Minuten; `beginnErsterTeil`: Minuten seit Arbeitsbeginn bis zum Beginn des ersten Teils. -/
def pruefeRuhepause (tagesarbeitszeit : Nat) (teile : List Nat) (beginnErsterTeil : Nat) : Ruhepause :=
  if mindestRuhepause tagesarbeitszeit = 0 then .keineVorschriftNachParagraph18d
  else if teile.sum < mindestRuhepause tagesarbeitszeit then .zuKurz
  else if 2 ≤ teile.length ∧ ¬ teile.all (fun t => decide (15 ≤ t)) then .teilKuerzerAls15Minuten
  else if 6 * stunde < beginnErsterTeil then .zuSpaet
  else .zulaessig

/-- Beispiele: 9 Stunden 30 Minuten Arbeit brauchen 45 Minuten Pause; 9 Stunden genau 30; 5 Stunden 59 Minuten keine Vorschrift; geteilt 20 + 25 Minuten nach 5 Stunden zulässig, 10 + 35 Minuten wegen des kurzen Teils nicht; Beginn nach 6 Stunden
1 Minute zu spät. -/
theorem ruhepause_beispiele :
    mindestRuhepause (9 * 60 + 30) = 45 ∧ mindestRuhepause (9 * 60) = 30 ∧ mindestRuhepause (6 * 60) = 30 ∧ mindestRuhepause (5 * 60 + 59) = 0 ∧
    pruefeRuhepause (9 * 60 + 30) [20, 25] (5 * 60) = .zulaessig ∧
    pruefeRuhepause (9 * 60 + 30) [10, 35] (5 * 60) = .teilKuerzerAls15Minuten ∧
    pruefeRuhepause (9 * 60 + 30) [40] (5 * 60) = .zuKurz ∧
    pruefeRuhepause (9 * 60 + 30) [45] (6 * 60 + 1) = .zuSpaet ∧
    pruefeRuhepause (5 * 60) [] 0 = .keineVorschriftNachParagraph18d := by
  decide

/-- (Definitionssatz, ausgewiesen: entfaltet `pruefeRuhepause`.) Befund: Wird die Pause ungeteilt in einem Stück genommen und reicht sie, ist die Prüfung nur noch eine Frage des Beginns. -/
theorem ungeteilte_pause_nur_beginn (t : Nat) (p b : Nat) (hm : mindestRuhepause t ≠ 0) (hp : mindestRuhepause t ≤ p) :
    pruefeRuhepause t [p] b = (if 6 * stunde < b then .zuSpaet else .zulaessig) := by
  unfold pruefeRuhepause
  have h1 : ¬ (p < mindestRuhepause t) := by omega
  simp [hm, h1]

/-- Minuten, die das Intervall von `a` bis `b` mit dem Intervall von `c` bis `d` gemeinsam hat (Minuten seit 0.00 Uhr des Tages, an dem der Dienst beginnt). -/
def ueberlappung (a b c d : Nat) : Nat := min b d - max a c

/-- § 18b Z 6, 7 GelverkG: Minuten der Arbeit von `beginn` bis `ende` (Minuten seit 0.00 Uhr des Tages, an dem der Dienst beginnt; ein Dienst über Mitternacht hat `ende` über 1 440), die in die
    Nachtzeit (0.00 bis 4.00 Uhr des Beginntags und des Folgetags) fallen. Der Dienst dauert höchstens 24 Stunden (Tagesarbeitszeit, § 18b Z 5). -/
def nachtarbeitMinuten (beginn ende : Nat) : Nat :=
  ueberlappung beginn ende 0 (4 * stunde) + ueberlappung beginn ende (24 * stunde) (28 * stunde)

/-- Ergebnis der Prüfung nach § 18e Abs 1. -/
inductive Tagesgrenze where
  /-- Es wurde Nachtarbeit geleistet und die Tagesarbeitszeit beträgt höchstens zehn Stunden. -/
  | eingehalten
  /-- Es wurde Nachtarbeit geleistet und die Tagesarbeitszeit überschreitet zehn Stunden. -/
  | ueberschritten
  /-- Kein Tag mit Nachtarbeit: § 18e Abs 1 enthält keine Grenze (von § 18e nicht geregelt, nicht „zulässig“; andere Vorschriften sind nicht modelliert). -/
  | keineGrenzeNachParagraph18e
  deriving DecidableEq, Repr

/-- § 18e Abs 1 GelverkG: Die Tagesarbeitszeit (Minuten) darf an Tagen mit Nachtarbeit zehn Stunden nicht überschreiten; für Tage ohne Nachtarbeit enthält § 18e keine Grenze. -/
def pruefeTagesarbeitszeit (nachtarbeitMin tagesarbeitszeit : Nat) : Tagesgrenze :=
  if nachtarbeitMin = 0 then .keineGrenzeNachParagraph18e
  else if tagesarbeitszeit ≤ 10 * stunde then .eingehalten
  else .ueberschritten

/-- § 18e Abs 2 GelverkG: Spätester Tag für den Ausgleich der Nachtarbeit vom Tag `tag` (Lesart: 14 Tage nach dem Tag der Nachtarbeit). -/
def ausgleichSpaetestens (tag : Datum) : Datum := tag.plusTage 14

/-- § 18e Abs 2 GelverkG: Der Ausgleich genügt, wenn die Verlängerung der Ruhezeit mindestens so lang ist wie die geleistete Nachtarbeit (Minuten) und rechtzeitig vorliegt. -/
def ausgleichGenuegt (nachtarbeitMin verlaengerungMin : Nat) (tag erledigtAm : Datum) : Bool :=
  decide (nachtarbeitMin ≤ verlaengerungMin) && Datum.le erledigtAm (ausgleichSpaetestens tag)

set_option maxRecDepth 20000 in
/-- Beispiele: Dienst von 2.00 bis 11.00 Uhr: 120 Minuten Nachtarbeit, 9 Stunden Arbeitszeit, eingehalten; 2.00 bis 13.30 Uhr (11 Stunden 30): überschritten; Dienst ab 4.00 Uhr: keine Nachtarbeit, keine Grenze
nach § 18e. Dienst über Mitternacht von 22.00 bis 3.00 Uhr des Folgetags: 180 Minuten Nachtarbeit; von 20.00 bis 2.00 Uhr: 120. Nachtarbeit am 3. 11. 2026: Ausgleich bis 17. 11. 2026; 120 Minuten Ruhezeit am
17. 11. genügen, 100 Minuten nicht, am 18. 11. zu spät. -/
theorem nachtarbeit_beispiele :
    nachtarbeitMinuten (2 * 60) (11 * 60) = 120 ∧ nachtarbeitMinuten (4 * 60) (11 * 60) = 0 ∧ nachtarbeitMinuten (0) (2 * 60) = 120 ∧
    nachtarbeitMinuten (22 * 60) (27 * 60) = 180 ∧ nachtarbeitMinuten (20 * 60) (26 * 60) = 120 ∧
    pruefeTagesarbeitszeit 120 (9 * 60) = .eingehalten ∧ pruefeTagesarbeitszeit 120 (11 * 60 + 30) = .ueberschritten ∧
    pruefeTagesarbeitszeit 0 (11 * 60 + 30) = .keineGrenzeNachParagraph18e ∧
    ausgleichSpaetestens ⟨2026, 11, 3⟩ = ⟨2026, 11, 17⟩ ∧
    ausgleichGenuegt 120 120 ⟨2026, 11, 3⟩ ⟨2026, 11, 17⟩ = true ∧ ausgleichGenuegt 120 100 ⟨2026, 11, 3⟩ ⟨2026, 11, 17⟩ = false ∧
    ausgleichGenuegt 120 120 ⟨2026, 11, 3⟩ ⟨2026, 11, 18⟩ = false := by
  decide

/-- Befund: Die Nachtarbeit eines Dienstes von höchstens 24 Stunden (Beginn am Beginntag, `ende ≤ beginn + 24 Stunden`) ist nie länger als die Nachtzeit (vier Stunden) und nie länger als der Dienst. -/
theorem nachtarbeit_hoechstens_nachtzeit (b e : Nat) (hb : b < 24 * stunde) (he : e ≤ b + 24 * stunde) :
    nachtarbeitMinuten b e ≤ 4 * stunde ∧ nachtarbeitMinuten b e ≤ e - b := by
  unfold nachtarbeitMinuten ueberlappung stunde at *
  omega

end AustrianLawLean.GelverkG.Lenker
