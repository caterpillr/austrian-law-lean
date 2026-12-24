import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.AVG.Fristen

/-!
# Rücktritt und Kündigung des Versicherungsnehmers (§§ 5c, 8, 96 VersVG)

Fassung: RIS, geltende Fassung am 4. Dezember 2026. VersVG § 5c (`NOR40279617`, in Kraft ab
1. Oktober 2026), § 8 (`NOR40138452`), § 96 (`NOR12037690`).

Zitate:
* **§ 5c Abs 1 VersVG:** „Der Versicherungsnehmer kann vom Versicherungsvertrag innerhalb von 14 Tagen,
  bei Lebensversicherungen innerhalb von 30 Tagen, ohne Angabe von Gründen zurücktreten.“
* **§ 5c Abs 2 VersVG:** „Die Frist für die Ausübung des Rücktrittsrechts beginnt mit dem Tag, an dem
  der Versicherungsvertrag zustande gekommen ist und der Versicherungsnehmer darüber informiert worden
  ist, jedoch nicht bevor der Versicherungsnehmer folgende Informationen erhalten hat: 1. den
  Versicherungsschein (§ 3), 2. die Versicherungsbedingungen, 3. die Bestimmungen über die Festsetzung
  der Prämie, soweit diese nicht im Antrag bestimmt ist, und über vorgesehene Änderungen der Prämie
  sowie 4. eine Belehrung über das Rücktrittsrecht (Abs. 3).“
* **§ 5c Abs 3 letzter Satz VersVG:** „Eine Rücktrittsbelehrung, die derart fehlerhaft ist, dass sie dem
  Versicherungsnehmer die Möglichkeit nimmt, sein Rücktrittsrecht im Wesentlichen unter denselben
  Bedingungen wie bei zutreffender Belehrung auszuüben, ist einer fehlenden Belehrung gleichzuhalten.“
* **§ 5c Abs 4 VersVG (Auszug):** „Der Rücktritt ist in geschriebener Form gegenüber dem Versicherer zu
  erklären. […] Die Rücktrittsfrist ist gewahrt, wenn die Rücktrittserklärung innerhalb der Frist
  abgesendet wird.“
* **§ 5c Abs 5 VersVG:** „Das Rücktrittsrecht erlischt spätestens einen Monat nach Zugang des
  Versicherungsscheins einschließlich einer Belehrung über das Rücktrittsrecht. Abs. 3 letzter Satz ist
  anzuwenden.“
* **§ 5c Abs 7 VersVG:** „Die vorstehenden Absätze gelten nicht 1. für Versicherungsverträge über
  Großrisiken gemäß § 5 Z 34 VAG 2016; 2. für im Fernabsatz geschlossene Versicherungsverträge von
  Verbrauchern im Sinne des § 1a Fern- und Auswärtsgeschäfte-Gesetzes (FAGG), BGBl. I Nr. 33/2014, es sei
  denn, es handelt sich um eine Lebensversicherung. […]“
* **§ 8 Abs 1 VersVG:** „Eine Vereinbarung, nach welcher ein Versicherungsverhältnis als stillschweigend
  verlängert gilt, wenn es nicht vor dem Ablauf der Vertragszeit gekündigt wird, ist insoweit nichtig,
  als sich die jedesmalige Verlängerung auf mehr als ein Jahr erstreckt.“
* **§ 8 Abs 2 VersVG:** „Ist ein Versicherungsverhältnis auf unbestimmte Zeit eingegangen (dauernde
  Versicherung), so kann es von beiden Teilen nur für den Schluß der laufenden Versicherungsperiode
  gekündigt werden. Die Kündigungsfrist muß für beide Teile gleich sein und darf nicht weniger als einen
  Monat, nicht mehr als drei Monate betragen. Auf das Kündigungsrecht können die Parteien einverständlich
  bis zur Dauer von zwei Jahren verzichten.“
* **§ 8 Abs 3 Satz 1 VersVG:** „Ist der Versicherungsnehmer Verbraucher (§ 1 Abs. 1 Z 2 KSchG), so kann
  er ein Versicherungsverhältnis, das er für eine Dauer von mehr als drei Jahren eingegangen ist, zum
  Ende des dritten Jahres oder jedes darauffolgenden Jahres unter Einhaltung einer Frist von einem Monat
  kündigen.“
* **§ 96 Abs 1 VersVG:** „Nach dem Eintritt eines Versicherungsfalles ist jeder Teil berechtigt, das
  Versicherungsverhältnis zu kündigen.“
* **§ 96 Abs 2 VersVG:** „Die Kündigung ist nur bis zum Ablauf eines Monates seit dem Abschluß der
  Verhandlungen über die Entschädigung zulässig. Der Versicherer hat eine Kündigungsfrist von einem
  Monat einzuhalten. Der Versicherungsnehmer kann nicht für einen späteren Zeitpunkt als den Schluß der
  laufenden Versicherungsperiode kündigen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

* Abfrage `ris.py judikatur "VersVG §5c" --gericht Justiz`: keine Treffer (die Fassung gilt erst seit
  1. Oktober 2026).
* Abfrage `ris.py judikatur "VersVG §8" --gericht Justiz` (34 Treffer, die ersten zehn gesichtet):
  **RS0130859** (OGH): »Das Unterbleiben der Zurückweisung eines während des noch aufrechten
  Versicherungsverhältnisses erklärten „Widerrufs“ einer zuvor wirksam erfolgten Kündigung, ist als
  Zustimmung zu dem darin gelegenen Anbot auf Fortführung des bisherigen Versicherungsverhältnisses
  anzusehen.« Das betrifft den Widerruf einer Kündigung und ist nicht modelliert.

* **Fristende am freien Tag** (Abfrage `ris.py judikatur "ABGB §903" --gericht Justiz`, 24. Dezember 2026, 19 Rechtssätze):
  OGH RS0017537 (`ECLI:AT:OGH0002:1992:RS0017537`): »§ 903 Satz 3 ABGB (in Verbindung mit Fristenablauf - HemmungsG BGBl 1961/37) bezieht sich gleichermaßen auf Erklärungsfristen und Erklärungstermine (materiellrechtlicher Art).«
  OGH RS0122645 (`ECLI:AT:OGH0002:2007:RS0122645`): »Zwar müssen Erklärungen innerhalb materiell-rechtlicher Fristen zugehen, sodass die Absendung im Gegensatz zu prozessualen Fristen nicht genügt.«

## Befunde

* **Fehlende Belehrung hält das Rücktrittsrecht offen** (`ohne_belehrung_nie_verfristet`): Solange die
  Informationen nach § 5c Abs 2 nicht vollständig sind (und die Belehrung nicht fehlerhaft ist), beginnt
  die Rücktrittsfrist nicht; nur das Erlöschen nach Abs 5 begrenzt sie, und das erst mit Zugang des
  Versicherungsscheins samt (ordnungsgemäßer) Belehrung.
* **Lebensversicherung 30, sonst 14 Tage** (`rucktritt_14_oder_30_tage`).
* **Kündigungsfrist nur gleich und 1 bis 3 Monate** (`kuendigungsfrist_unsymmetrisch_unzulaessig`).
* **Verbraucher können nach drei Jahren, aber nicht davor kündigen**: gezeigt an vier Terminen eines
  Vertrags auf 5 Jahre ab dem 1. März 2026 (`verbraucher_nicht_vor_drei_jahren`), kein allgemeiner Satz.
* **Kündigung nach dem Versicherungsfall ist früher möglich als später** (`kuendigung_fall_monoton`).
* **Fristende am Wochenende** (§ 5c Abs 1 und § 96 Abs 2 Satz 1): Endet die Frist am Samstag, Sonntag oder Feiertag,
  ist die Erklärung am nächsten Werktag noch rechtzeitig (`Faelle.UrlaubKreta.kuendigung_nach_versicherungsfall`:
  10. April 2027 ist ein Samstag, der 12. genügt).

**Annahmen:** (1) Tage und Datum nach `AVG.Fristen` (Jahr ab 2000); „innerhalb von 14 Tagen“ endet am
14. Tag nach dem Beginntag (Tag des Ereignisses nicht mitgezählt, wie § 902 ABGB; hier nur als Rechenregel,
nicht geprüft). Endet eine vorwärts laufende Frist, bis zu der der Versicherungsnehmer erklären muss
(Abs 1, Abs 5, § 96 Abs 2 Satz 1), an einem Samstag, Sonntag oder Feiertag, genügt der nächste Werktag
(§ 903 Satz 3 ABGB; der Samstag nach Art 5 EuFrÜb; `Grundlagen.Fristende`, `Regel.zivilrecht`); dass das für
diese Fristen des VersVG gilt, ist eine Anwendung der allgemeinen Regel, keine Entscheidung zum VersVG (Abfragen
‚VersVG §5c‘ 0 Treffer, ‚VersVG §96‘ 2 Treffer, keiner zum Fristende). Am Karfreitag bleibt das Ende offen (Issue #832).
Nicht verschoben werden die Zurückrechnung vom Kündigungstermin (§ 8 Abs 3; das Modell rechnet dort wie bisher ohne
freie Tage; Gegenlesart: Fällt der letzte Tag für die Erklärung auf einen freien Tag, müsste sie schon am vorangehenden
Werktag zugehen, `Fristfunktion.rueckwaerts`; Beispiel nach `verbraucherKuendigungZulaessig`; RS0024393, OGH 2 Ob 39/55, ECLI:AT:OGH0002:1955:RS0024393, betrifft nur den
Termin selbst, nicht diesen Tag: »Der Kündigungstermin wird nicht dadurch um einen Tag verschoben, daß der Fünfzehnte auf einen Sonntag oder Feiertag fällt.«) und
das Ende der Kündigungsfrist des Versicherers (§ 96 Abs 2 Satz 2, bloßer Zeitablauf). Bei § 96 ist der Tag der
Erklärung der Tag des Zugangs; bei § 5c genügt die Absendung (Abs 4).
(2) § 5c Abs 2: Die Frist beginnt mit dem späteren der Tage Vertragsabschluss und Erhalt aller Informationen
nach Z 1 bis 4 (`beginn`). (3) Bei § 8 Abs 3 ist der Kündigungstermin der Jahrestag des
Versicherungsbeginns (das „Ende“ des Versicherungsjahres wird vereinfacht als Jahrestag gerechnet; das
Gesetz sagt dazu nur „Ende des dritten Jahres“). (4) Ob die Belehrung ordnungsgemäß ist (Abs 3,
auch Muster Anlage A) entscheidet der Aufrufer: eine fehlerhafte Belehrung zählt als fehlende.

## Nicht modelliert

* § 5c Abs 3 im Einzelnen (Inhalt der Belehrung, Anlage A), Abs 6 (Prämie für vorläufige Deckung), die
  Anwendungsfälle des Abs 7 im Einzelnen (Großrisiken nach VAG, Fernabsatzverträge: dort §§ 13a, 18b, 18c
  FAGG); `ausgenommen` ist ein Parameter.
* § 8: Kündigung zu einem Stichtag bei Mehrjahresverträgen im Einzelnen (Abs 3 Satz 2: Ersatz von
  Vorteilen), Sonderkündigungsrechte anderer Bestimmungen.
* § 96: Abschluss der Verhandlungen über die Entschädigung als Tatsache (Parameter), die Wirkung der
  Kündigung auf die Prämie, Widerruf einer Kündigung (OGH RS0130859).
* Wiederholung nach Wegfall der Kündigung, Rückabwicklung nach Rücktritt.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 5c, 8, 96 VersVG | `ohne_belehrung_nie_verfristet`, `kuendigungsfrist_unsymmetrisch_unzulaessig`, `kuendigung_fall_monoton`

namespace AustrianLawLean.VersVG.Beendigung

open AVG.Fristen
open Grundlagen.Wertung (Wertung)
open Grundlagen.Fristende (Fristkalender Regel Ende argKalender)

/-! ## Rücktritt (§ 5c) -/

/-- Ein Rücktritt des Versicherungsnehmers nach § 5c VersVG. -/
structure Ruecktritt where
  /-- Lebensversicherung: 30 statt 14 Tage (Abs 1). -/
  lebensversicherung : Bool := false
  /-- Abs 7: Die Absätze 1 bis 6 gelten nicht (Großrisiko; im Fernabsatz geschlossener Vertrag eines
      Verbrauchers, außer Lebensversicherung). Parameter des Aufrufers. -/
  ausgenommen : Bool := false
  /-- Tag, an dem der Versicherungsvertrag zustande gekommen ist (Abs 2). -/
  zustandegekommen : Datum
  /-- Tag, an dem der Versicherungsnehmer alle Informationen nach Abs 2 Z 1 bis 4 erhalten hat
      (Versicherungsschein, Bedingungen, Prämienbestimmungen, ordnungsgemäße Belehrung); `none`,
      solange etwas fehlt oder die Belehrung fehlerhaft ist (Abs 3 letzter Satz). -/
  informationenVollstaendig : Option Datum := none
  /-- Tag des Zugangs des Versicherungsscheins einschließlich einer ordnungsgemäßen Belehrung
      (Abs 5), falls erfolgt. -/
  scheinMitBelehrung : Option Datum := none
  /-- Tag, an dem der Versicherungsnehmer die Rücktrittserklärung abgesendet hat (Abs 4 Satz 3). -/
  abgesendet : Datum
  deriving DecidableEq, Repr

/-- Ausgang der Prüfung des Rücktritts. -/
inductive Status where
  /-- Kein Rücktrittsrecht nach § 5c (Abs 7). -/
  | ausgeschlossen
  /-- Die Rücktrittsfrist läuft (noch) nicht, weil die Informationen nach Abs 2 fehlen: Rücktritt
      möglich. -/
  | fristLaeuftNicht
  /-- Rücktrittserklärung innerhalb der Frist abgesendet. -/
  | rechtzeitig
  /-- Frist abgelaufen oder Recht nach Abs 5 erloschen. -/
  | verfristet
  /-- Das Fristende liegt am Karfreitag und ist nicht geklärt, und es kommt darauf an. -/
  | offen
  deriving DecidableEq, Repr

/-- § 5c Abs 1: Länge der Rücktrittsfrist in Tagen: 14, bei Lebensversicherung 30. -/
def fristTage (lebensversicherung : Bool) : Nat := if lebensversicherung then 30 else 14

/-- § 5c Abs 2: Beginn der Frist, sobald der Vertrag zustande gekommen ist und alle Informationen
    erhalten sind (der spätere der beiden Tage), sonst `none`. -/
def beginn (r : Ruecktritt) : Option Tag :=
  match r.informationenVollstaendig with
  | none => none
  | some d => some (max r.zustandegekommen.toTag d.toTag)

/-- **Ende einer vorwärts berechneten Frist** dieses Moduls, bis zu der eine Erklärung abzugeben ist: fällt der rechnerische
    letzte Tag auf einen Samstag, Sonntag oder Feiertag, endet die Frist am nächsten Werktag (`Grundlagen.Fristende`,
    `Regel.zivilrecht`; Annahme 1). -/
def fristEnde (k : Fristkalender) (rechnerisch : Tag) : Ende := Regel.zivilrecht.ende k rechnerisch

/-- § 5c Abs 5: Das Recht ist spätestens einen Monat nach Zugang des Versicherungsscheins samt
    Belehrung erloschen, wenn die Erklärung erst später abgesendet wurde. `offen` nur, wenn das Ende am
    Karfreitag liegt und es darauf ankommt. -/
def erloschen (r : Ruecktritt) (k : Fristkalender := argKalender) : Wertung :=
  match r.scheinMitBelehrung with
  | none => .nein
  | some z => ((fristEnde k (plusMonate z 1).toTag).rechtzeitig r.abgesendet.toTag).nicht

/-- § 5c Abs 1, 2 und 4 ohne das Erlöschen nach Abs 5: die Frist von 14 bzw. 30 Tagen. -/
def statusNachFrist (r : Ruecktritt) (k : Fristkalender) : Status :=
  match beginn r with
  | none => .fristLaeuftNicht
  | some b =>
    match (fristEnde k (b + fristTage r.lebensversicherung)).rechtzeitig r.abgesendet.toTag with
    | .ja => .rechtzeitig
    | .nein => .verfristet
    | .offen => .offen

/-- § 5c Abs 1, 2, 4, 5 und 7 VersVG: Status des Rücktritts. Steht die Verfristung schon nach Abs 1 und 2 fest,
    bleibt es dabei, auch wenn das Erlöschen nach Abs 5 offen ist. -/
def status (r : Ruecktritt) (k : Fristkalender := argKalender) : Status :=
  if r.ausgenommen then .ausgeschlossen
  else match erloschen r k with
    | .ja => .verfristet
    | .nein => statusNachFrist r k
    | .offen => if statusNachFrist r k = .verfristet then .verfristet else .offen

/-- Ist der Rücktritt möglich? `offen`, wenn der Status offen ist. -/
def moeglich : Status → Wertung
  | .rechtzeitig => .ja
  | .fristLaeuftNicht => .ja
  | .offen => .offen
  | .ausgeschlossen => .nein
  | .verfristet => .nein

/-! ## Kündigung (§ 8) -/

/-- § 8 Abs 1: Eine stillschweigende Verlängerung ist nur wirksam, soweit sie sich je Verlängerung auf
    höchstens ein Jahr (12 Monate) erstreckt. -/
def verlaengerungZulaessig (monate : Nat) : Bool := decide (monate ≤ 12)

/-- § 8 Abs 2 Satz 2: Bei dauernder Versicherung muss die Kündigungsfrist für beide Teile gleich sein
    und darf nicht weniger als einen Monat und nicht mehr als drei Monate betragen. -/
def kuendigungsfristZulaessig (monateVN monateVR : Nat) : Bool :=
  decide (monateVN = monateVR) && decide (1 ≤ monateVN) && decide (monateVN ≤ 3)

/-- § 8 Abs 2 Satz 3: Verzicht auf das Kündigungsrecht höchstens bis zur Dauer von zwei Jahren. -/
def verzichtZulaessig (monate : Nat) : Bool := decide (monate ≤ 24)

/-- § 8 Abs 3 Satz 1: Ein Verbraucher kann einen für mehr als drei Jahre eingegangenen Vertrag zum Ende
    des dritten Jahres oder jedes darauffolgenden Jahres mit einer Frist von einem Monat kündigen.
    `laufzeitMonate` ist die vereinbarte Dauer, `beginn` der Versicherungsbeginn, `termin` der
    gewünschte Termin (Jahrestag, vereinfacht), `erklaerung` der Tag der Kündigung. -/
def verbraucherKuendigungZulaessig (verbraucher : Bool) (laufzeitMonate : Nat) (beginn termin erklaerung : Datum) :
    Bool :=
  verbraucher && decide (36 < laufzeitMonate) &&
    (List.range 100).any (fun n =>
      decide (3 ≤ n + 3) && decide ((plusMonate beginn (12 * (n + 3))).toTag = termin.toTag)) &&
    decide ((plusMonate erklaerung 1).toTag ≤ termin.toTag)

/-- Beispiel zur Zurückrechnung (§ 8 Abs 3, Annahme 1): Für den Termin 1. Dezember 2029 ist der rechnerisch letzte Tag der Erklärung der
    1. November 2029 (Allerheiligen). Das Modell lässt die Kündigung an diesem Tag zu; nach der Gegenlesart (`Fristfunktion.rueckwaerts`)
    ist die Rechtzeitigkeit an diesem Tag offen. -/
example : verbraucherKuendigungZulaessig true 48 ⟨2026, 12, 1⟩ ⟨2029, 12, 1⟩ ⟨2029, 11, 1⟩ = true ∧
    (Grundlagen.Fristende.Fristfunktion.ende .rueckwaerts argKalender (Datum.toTag ⟨2029, 11, 1⟩)).rechtzeitig (Datum.toTag ⟨2029, 11, 1⟩) = Wertung.offen := by
  decide +kernel

/-! ## Kündigung nach dem Versicherungsfall (§ 96) -/

/-- § 96 Abs 2 Satz 1: Die Kündigung ist nur bis zum Ablauf eines Monats seit dem Abschluss der
    Verhandlungen über die Entschädigung zulässig. `erklaerung` ist der Tag, an dem die Kündigung zugeht
    (RS0122645: Erklärungen innerhalb materiellrechtlicher Fristen müssen zugehen). Endet der Monat an einem
    freien Tag, genügt der nächste Werktag; `offen` nur beim Karfreitag. -/
def kuendigungNachFallZulaessig (abschlussVerhandlungen erklaerung : Datum)
    (k : Fristkalender := argKalender) : Wertung :=
  (fristEnde k (plusMonate abschlussVerhandlungen 1).toTag).rechtzeitig erklaerung.toTag

/-- § 96 Abs 2 Satz 2: Der Versicherer hat eine Kündigungsfrist von einem Monat einzuhalten: Die
    Kündigung wirkt frühestens einen Monat nach der Erklärung. -/
def fruehesteWirkungVersicherer (erklaerung : Datum) : Tag := (plusMonate erklaerung 1).toTag

/-- § 96 Abs 2 Satz 3: Der Versicherungsnehmer kann nicht für einen späteren Zeitpunkt als den Schluss
    der laufenden Versicherungsperiode kündigen. -/
def terminVNZulaessig (termin periodenende : Tag) : Bool := decide (termin ≤ periodenende)

/-! ## Beispiele (Nicht-Leerheit: jeder Status kommt vor) -/

/-- Beispiele zu § 5c: Alle Informationen am 10. Jänner, Vertrag am 5. Jänner; Absendung am
    24. Jänner (14. Tag, ein Samstag) und bis Montag, 26. Jänner, rechtzeitig, am 27. Jänner verfristet; fehlende Informationen: Frist läuft
    nicht; Lebensversicherung 30 Tage; Fernabsatz: ausgeschlossen. -/
example :
    let r : Ruecktritt :=
      { zustandegekommen := ⟨2026, 1, 5⟩, informationenVollstaendig := some ⟨2026, 1, 10⟩,
        abgesendet := ⟨2026, 1, 24⟩ }
    status r = .rechtzeitig ∧ status { r with abgesendet := ⟨2026, 1, 26⟩ } = .rechtzeitig ∧
    status { r with abgesendet := ⟨2026, 1, 27⟩ } = .verfristet ∧
    status { r with informationenVollstaendig := none, abgesendet := ⟨2027, 6, 1⟩ } = .fristLaeuftNicht ∧
    status { r with lebensversicherung := true, abgesendet := ⟨2026, 2, 9⟩ } = .rechtzeitig ∧
    status { r with ausgenommen := true } = .ausgeschlossen ∧
    status { r with scheinMitBelehrung := some ⟨2026, 1, 10⟩, abgesendet := ⟨2026, 2, 11⟩ } = .verfristet ∧
    status { r with scheinMitBelehrung := some ⟨2026, 1, 20⟩, abgesendet := ⟨2026, 1, 27⟩ } = .verfristet := by
  decide +kernel

/-- **Fristende am Wochenende** (§ 5c Abs 1): Alle Informationen am 10. Oktober 2026, der 14. Tag ist Samstag, der
    24. Oktober, und Montag, der 26., ist Nationalfeiertag; die Absendung am Dienstag, 27. Oktober, ist noch rechtzeitig, am 28.
    nicht mehr. Fällt der 14. Tag auf den
    Karfreitag (Informationen am 12. März 2027, Ende am 26. März), sind Ostermontag und Dienstag (29. und 30. März) offen. -/
example :
    let r : Ruecktritt :=
      { zustandegekommen := ⟨2026, 10, 5⟩, informationenVollstaendig := some ⟨2026, 10, 10⟩,
        abgesendet := ⟨2026, 10, 27⟩ }
    let kf : Ruecktritt :=
      { zustandegekommen := ⟨2027, 3, 1⟩, informationenVollstaendig := some ⟨2027, 3, 12⟩,
        abgesendet := ⟨2027, 3, 29⟩ }
    status r = .rechtzeitig ∧ status { r with abgesendet := ⟨2026, 10, 28⟩ } = .verfristet ∧
    status kf = .offen ∧ moeglich (status kf) = .offen ∧ status { kf with abgesendet := ⟨2027, 3, 26⟩ } = .rechtzeitig ∧
    status { kf with abgesendet := ⟨2027, 3, 30⟩ } = .offen ∧
    status { kf with abgesendet := ⟨2027, 3, 31⟩ } = .verfristet ∧
    erloschen { kf with scheinMitBelehrung := some ⟨2027, 2, 26⟩ } = .offen ∧
    status { kf with informationenVollstaendig := none, scheinMitBelehrung := some ⟨2027, 2, 26⟩ } = .offen ∧
    status { kf with informationenVollstaendig := some ⟨2027, 3, 1⟩, scheinMitBelehrung := some ⟨2027, 2, 26⟩ } = .verfristet ∧
    kuendigungNachFallZulaessig ⟨2027, 2, 26⟩ ⟨2027, 3, 29⟩ = .offen := by
  decide +kernel

/-- Beispiele zu § 8: Verlängerung um ein Jahr ja, um zwei Jahre nein; Kündigungsfrist 2 und 2
    Monate ja, 1 und 3 Monate nein; Verzicht 24 Monate ja, 25 nein. -/
example :
    verlaengerungZulaessig 12 = true ∧ verlaengerungZulaessig 24 = false ∧
    kuendigungsfristZulaessig 2 2 = true ∧ kuendigungsfristZulaessig 1 3 = false ∧
    kuendigungsfristZulaessig 4 4 = false ∧ kuendigungsfristZulaessig 0 0 = false ∧
    verzichtZulaessig 24 = true ∧ verzichtZulaessig 25 = false := by
  decide

/-- Beispiele zu § 8 Abs 3: Vertrag auf 5 Jahre ab 1. März 2026. Kündigung zum 1. März 2029
    (Erklärung am 1. Februar 2029) ja; zum 1. März 2028 (dritter Jahrestag fehlt noch) nein; eine
    Erklärung erst am 15. Februar 2029 für den 1. März 2029 nein; Vertrag auf genau 3 Jahre nein. -/
example :
    verbraucherKuendigungZulaessig true 60 ⟨2026, 3, 1⟩ ⟨2029, 3, 1⟩ ⟨2029, 2, 1⟩ = true ∧
    verbraucherKuendigungZulaessig true 60 ⟨2026, 3, 1⟩ ⟨2028, 3, 1⟩ ⟨2028, 2, 1⟩ = false ∧
    verbraucherKuendigungZulaessig true 60 ⟨2026, 3, 1⟩ ⟨2029, 3, 1⟩ ⟨2029, 2, 15⟩ = false ∧
    verbraucherKuendigungZulaessig true 36 ⟨2026, 3, 1⟩ ⟨2029, 3, 1⟩ ⟨2029, 2, 1⟩ = false ∧
    verbraucherKuendigungZulaessig false 60 ⟨2026, 3, 1⟩ ⟨2029, 3, 1⟩ ⟨2029, 2, 1⟩ = false := by
  decide

/-- Beispiele zu § 96: Verhandlungen am 10. März abgeschlossen: Kündigung bis 10. April zulässig, am
    11. April nicht; der Versicherer kündigt am 20. März, Wirkung frühestens am 20. April. -/
example :
    kuendigungNachFallZulaessig ⟨2026, 3, 10⟩ ⟨2026, 4, 10⟩ = .ja ∧
    kuendigungNachFallZulaessig ⟨2026, 3, 10⟩ ⟨2026, 4, 11⟩ = .nein ∧
    fruehesteWirkungVersicherer ⟨2026, 3, 20⟩ = tagNr 2026 4 20 ∧
    terminVNZulaessig 100 120 = true ∧ terminVNZulaessig 121 120 = false := by
  decide +kernel

/-- Der Monat endet am Samstag, 10. Oktober 2026 (Verhandlungen am 10. September): Die Kündigung, die am Montag,
    12. Oktober, zugeht, ist noch zulässig, am 13. nicht mehr. -/
example :
    kuendigungNachFallZulaessig ⟨2026, 9, 10⟩ ⟨2026, 10, 12⟩ = .ja ∧
    kuendigungNachFallZulaessig ⟨2026, 9, 10⟩ ⟨2026, 10, 13⟩ = .nein := by
  decide +kernel

/-- Befund (§ 5c Abs 2 und 3): Fehlen die Informationen (oder ist die Belehrung fehlerhaft) und ist
    auch das Recht nicht nach Abs 5 erloschen, so ist das Rücktrittsrecht nie verfristet, sofern es
    nicht nach Abs 7 ausgeschlossen ist. -/
theorem ohne_belehrung_nie_verfristet (r : Ruecktritt) (h7 : r.ausgenommen = false)
    (hi : r.informationenVollstaendig = none) {k : Fristkalender} (he : erloschen r k = .nein) :
    moeglich (status r k) = .ja := by
  simp [status, statusNachFrist, h7, he, beginn, hi, moeglich]

/-- Befund (§ 5c Abs 1): Die Rücktrittsfrist beträgt 14 Tage, bei Lebensversicherung 30 Tage. -/
theorem rucktritt_14_oder_30_tage :
    fristTage false = 14 ∧ fristTage true = 30 := by
  decide

/-- Befund (§ 8 Abs 2): Sind die Kündigungsfristen für Versicherungsnehmer und Versicherer
    verschieden, ist die Vereinbarung unzulässig. -/
theorem kuendigungsfrist_unsymmetrisch_unzulaessig (a b : Nat) (h : a ≠ b) :
    kuendigungsfristZulaessig a b = false := by
  simp [kuendigungsfristZulaessig, h]

/-- Befund (§ 8 Abs 3): Ein Verbraucher kann nicht zu einem Termin kündigen, der vor dem dritten
    Jahrestag des Versicherungsbeginns liegt (hier mit dem Beispiel eines Vertrags auf 5 Jahre ab
    dem 1. März 2026: Termine in den ersten drei Jahren sind unzulässig). -/
theorem verbraucher_nicht_vor_drei_jahren :
    verbraucherKuendigungZulaessig true 60 ⟨2026, 3, 1⟩ ⟨2027, 3, 1⟩ ⟨2027, 1, 1⟩ = false ∧
    verbraucherKuendigungZulaessig true 60 ⟨2026, 3, 1⟩ ⟨2028, 3, 1⟩ ⟨2028, 1, 1⟩ = false ∧
    verbraucherKuendigungZulaessig true 60 ⟨2026, 3, 1⟩ ⟨2029, 3, 1⟩ ⟨2029, 1, 1⟩ = true ∧
    verbraucherKuendigungZulaessig true 60 ⟨2026, 3, 1⟩ ⟨2030, 3, 1⟩ ⟨2030, 1, 1⟩ = true := by
  decide

/-- Befund (§ 96 Abs 2 Satz 1): Eine zulässige Kündigung bleibt zulässig, wenn sie früher erklärt wird. -/
theorem kuendigung_fall_monoton {k : Fristkalender} (verh e1 e2 : Datum) (h : e1.toTag ≤ e2.toTag)
    (hz : kuendigungNachFallZulaessig verh e2 k = .ja) :
    kuendigungNachFallZulaessig verh e1 k = .ja :=
  Grundlagen.Fristende.rechtzeitig_ja_wenn_le_frueh _ _
    (Nat.le_trans h (Grundlagen.Fristende.le_frueh_of_rechtzeitig_ja _ _ hz))

end AustrianLawLean.VersVG.Beendigung
