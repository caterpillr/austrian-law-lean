import AustrianLawLean.NISG.Einstufung

/-!
# NISG 2026: Aufsicht, Durchsetzung und Beschwerde (§§ 38, 39, 41 NISG 2026)

Fassung: RIS, geltende Fassung am 9. Dezember 2026, CC BY 4.0. Netz- und Informationssystemsicherheitsgesetz 2026 (NISG 2026, BGBl. I Nr. 94/2025,
Gesetzesnummer 20013065): § 38 (`NOR40273899`), § 39 (`NOR40273900`), § 41 (`NOR40273902`). Eine Abfrage der Paragraphenliste mit den Fassungsdaten
2. Jänner 2027 und 1. Jänner 2030 liefert dieselben Dokumentnummern; eine kundgemachte künftige Fassung gibt es nicht.

Zitate:
* **§ 38 Abs 1 NISG 2026 (Einleitung, Z 1 und Z 5):** „Die Cybersicherheitsbehörde ist in Wahrnehmung ihrer Aufsichtsaufgaben zur Einhaltung der sich aus diesem
  Bundesgesetz ergebenden Verpflichtungen in Bezug auf wesentliche Einrichtungen neben § 33 befugt, folgende Maßnahmen zu ergreifen: 1. die Durchführung von Kontrollen
  der Umsetzung der Risikomanagementmaßnahmen gemäß § 32 durch Einschau, […] 5. die Ad-hoc-Prüfung einer wesentlichen Einrichtung, einschließlich solche, die aufgrund
  eines erheblichen Cybersicherheitsvorfalls oder Verstoßes gegen dieses Bundesgesetz durch diese Einrichtung gerechtfertigt sind oder der Überprüfung einer übermittelten
  Selbstdeklaration gemäß § 33 Abs. 1 dienen.“
* **§ 38 Abs 2 NISG 2026:** „Erlangt die Cybersicherheitsbehörde durch Nachweise, wie insbesondere die Selbstdeklaration gemäß § 33 Abs. 1, oder sonstige begründete Hinweise und
  Informationen davon Kenntnis, dass eine wichtige Einrichtung mutmaßlich ihren Verpflichtungen nach diesem Bundesgesetz, insbesondere den §§ 32 und 34, nicht nachkommt,
  kann sie auch gegenüber wichtigen Einrichtungen Aufsichtsmaßnahmen gemäß Abs. 1 Z 1 bis 4 setzen.“
* **§ 39 Abs 1 NISG 2026:** „Die Cybersicherheitsbehörde ist zur Sicherstellung der Einhaltung der sich aus diesem Bundesgesetz ergebenden Verpflichtungen gegenüber
  wesentlichen und wichtigen Einrichtungen befugt, mit Aufforderung unter Setzung einer angemessenen Frist Maßnahmen anzuordnen, […]“
* **§ 39 Abs 2 NISG 2026:** „Kommt die Einrichtung einer Aufforderung gemäß Abs. 1 nicht nach, hat die Cybersicherheitsbehörde die nachweisliche Umsetzung der jeweiligen
  Maßnahmen unter Setzung einer angemessenen Frist mit Bescheid aufzutragen.“
* **§ 39 Abs 3 Z 2 NISG 2026:** „Zudem ist die Cybersicherheitsbehörde befugt, mit Bescheid […] 2. gegenüber wesentlichen Einrichtungen für einen bestimmten Zeitraum einen mit
  genau festgelegten Aufgaben betrauten Überwachungsbeauftragten zur Überwachung der Anforderungen gemäß den §§ 32 und 34 zu benennen, um die Umsetzung der gemäß Abs. 2 mit
  Bescheid angeordneten Maßnahmen sicherzustellen.“
* **§ 39 Abs 4 NISG 2026 (Einleitung, Z 2):** „Kommt eine wesentliche Einrichtung dem Bescheid gemäß Abs. 2 nicht fristgerecht und nachweislich nach, ist die
  Cybersicherheitsbehörde befugt, […] 2. Leitungsorganen einer wesentlichen Einrichtung, einschließlich ihrer rechtlichen Vertreter, mit Bescheid vorübergehend zu
  untersagen, Leitungsaufgaben in dieser wesentlichen Einrichtung wahrzunehmen.“
* **§ 39 Abs 5 NISG 2026:** „Die gemäß Abs. 4 verhängten vorübergehenden Aussetzungen und Untersagungen sind von der zuständigen Behörde oder der Cybersicherheitsbehörde
  unverzüglich aufzuheben, sobald die betreffende wesentliche Einrichtung nachweislich die gemäß Abs. 2 angeordneten Maßnahmen ergriffen hat.“
* **§ 39 Abs 6 NISG 2026:** „Die in Abs. 4 vorgesehenen Durchsetzungsmaßnahmen finden keine Anwendung auf Behörden und sonstige Stellen der öffentlichen Verwaltung,
  einschließlich der Gebietskörperschaften sowie in Formen des Privatrechts eingerichtete Stellen der öffentlichen Verwaltung.“
* **§ 39 Abs 7 Z 1 NISG 2026 (Einleitung):** „[…] wobei insbesondere Folgendes immer als schwerer Verstoß anzusehen ist: a) wiederholte Verstöße; b) eine unterlassene Meldung
  oder Behebung von erheblichen Cybersicherheitsvorfällen; c) eine Nichtbehebung von Mängeln nach verbindlicher Anweisung der Cybersicherheitsbehörde; d) eine willentliche
  Behinderung von Prüfungen oder Überwachungstätigkeiten, die nach der Feststellung eines Verstoßes von der Cybersicherheitsbehörde angeordnet wurden, sowie e) eine bewusste
  Übermittlung falscher oder grob verfälschender Informationen in Bezug auf die Umsetzung der Risikomanagementmaßnahmen oder Berichtspflichten gemäß den §§ 32 und 34“
* **§ 41 NISG 2026:** „(1) Gegen Bescheide der Cybersicherheitsbehörde und wegen Verletzung ihrer Entscheidungspflicht kann Beschwerde an das Bundesverwaltungsgericht
  erhoben werden. (2) Gegen Bescheide der Bezirksverwaltungsbehörden und wegen Verletzung ihrer Entscheidungspflicht in Verwaltungssachen kann Beschwerde an die
  Verwaltungsgerichte der Länder erhoben werden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur "NISG" --gericht Vwgh` und `--gericht Vfgh` (je 0 Treffer; das Gesetz gilt erst seit 1. Oktober 2026). Keine Rechtsprechung.

## Befunde

* **Gegenüber wichtigen Einrichtungen gibt es nur anlassbezogene Aufsicht (`wichtig_nur_bei_verdacht`):** § 38 Abs 1 nennt wesentliche Einrichtungen; für wichtige gilt Abs 2 und
  verlangt „mutmaßlich“ begründete Hinweise, und es sind nur die Maßnahmen Z 1 bis 4 erlaubt, nicht die Ad-hoc-Prüfung (`wichtig_keine_adhoc_pruefung`).
* **Die Durchsetzung ist gestuft (`bescheid_setzt_nichtbefolgung_voraus`, `abs4_setzt_bescheid_voraus`):** erst Aufforderung (Abs 1), dann Bescheid (Abs 2), erst nach dessen
  nicht fristgerechter und nicht nachweislicher Befolgung die Abs-4-Maßnahmen. Das Gesetz sagt „hat aufzutragen“ (Abs 2) und „ist befugt“ (Abs 4); das Modell prüft die **Befugnis**,
  nicht die Pflicht zur Ausübung (die Ermessensübung steht in Abs 7 und ist nicht modelliert).
* **Abs 4 trifft nur wesentliche Einrichtungen und nie die öffentliche Verwaltung (`abs4_nur_wesentlich`, `abs4_nie_oeffentliche_verwaltung`):** Der Überwachungsbeauftragte (Abs 3 Z 2)
  ebenfalls nur bei wesentlichen Einrichtungen (`ueberwachungsbeauftragter_nur_wesentlich`).
* **Beschwerdegericht richtet sich nach der Behörde (`beschwerdegericht_csb`, `beschwerdegericht_bvb`):** Bescheide der Cybersicherheitsbehörde: Bundesverwaltungsgericht; Bescheide der
  Bezirksverwaltungsbehörden (Verwaltungsstrafen, Feststellung nach § 46 Abs 2): Verwaltungsgerichte der Länder. Eine Beschwerdefrist nennt § 41 nicht (sie steht im VwGVG).

**Annahmen und Lesarten (Issue-Kandidaten, keine Rechtsprechung):**
* **„Nicht fristgerecht und nachweislich“ (Abs 4):** Das Modell nimmt beide Voraussetzungen zusammen als „Bescheid nicht befolgt“ (`bescheidNichtBefolgt`); die Frist selbst setzt die Behörde im Bescheid.
* **Abs 3 Z 1 (Unterrichtung, Bekanntmachung)** setzt nach dem Wortlaut keinen vorangegangenen Bescheid nach Abs 2 voraus; das Modell lässt sie daher bei jeder erfassten Einrichtung zu.
* **Abs 3 Z 2 (Überwachungsbeauftragter)** dient der Umsetzung der „gemäß Abs. 2 mit Bescheid angeordneten Maßnahmen“; das Modell verlangt deshalb einen ergangenen Bescheid (Lesart des Zwecksatzes).

## Nicht modelliert

* Die Inhalte der Aufsichtsmaßnahmen (Einschau, Sicherheitsscans, Anforderungen), die Verständigung vor der Kontrolle, der Verhältnismäßigkeitsgrundsatz (§ 38 Abs 3), die Einzelfallabwägung nach § 39 Abs 7
  Z 2 bis 8, der Bericht an den Bundesminister für Inneres (Abs 9), die Eintragung beim Firmenbuch (Abs 4 Z 2 letzter Satz), die Aussetzung von Zertifizierungen (Abs 4 Z 1 als Ersuchen) und die
  Pflicht zu Durchsetzungsmaßnahmen bei Verdacht einer Verwaltungsübertretung (Abs 8).
* Das Verfahren vor dem Verwaltungsgericht (Beschwerdefrist, aufschiebende Wirkung) steht im VwGVG und ist hier nicht modelliert; § 40 (spezielle IKT-Produkte) ebenfalls nicht.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.NISG.Aufsicht

open AustrianLawLean.NISG.Einstufung (Einstufung)

/-! ## Aufsichtsmaßnahmen (§ 38) -/

/-- Die Aufsichtsmaßnahmen des § 38 Abs 1 Z 1 bis 5. -/
inductive Aufsicht where
  /-- Z 1: Kontrolle der Risikomanagementmaßnahmen durch Einschau. -/
  | kontrolle
  /-- Z 2: Sicherheitsscan. -/
  | sicherheitsscan
  /-- Z 3: Anforderung von Informationen. -/
  | informationsanforderung
  /-- Z 4: Anforderung des Zugangs zu Daten, Dokumenten und Informationen. -/
  | datenzugang
  /-- Z 5: Ad-hoc-Prüfung einer wesentlichen Einrichtung. -/
  | adHocPruefung
  deriving DecidableEq, Repr

/-- Ist die Aufsichtsmaßnahme zulässig? Wesentliche Einrichtungen: alle fünf (Abs 1). Wichtige Einrichtungen: nur Z 1 bis 4 und nur, wenn begründete Hinweise bestehen, dass sie
    mutmaßlich ihren Verpflichtungen nicht nachkommt (Abs 2, `verdacht`). Nicht erfasste Einrichtungen: keine (nach diesem Gesetz keine Einrichtung im Sinne des § 24). -/
def aufsichtZulaessig (e : Einstufung) (verdacht : Bool) (m : Aufsicht) : Bool :=
  match e with
  | .wesentlich => true
  | .wichtig => verdacht && m != .adHocPruefung
  | .nichtErfasst => false

/-- Ohne Verdacht ist bei wichtigen Einrichtungen keine Aufsichtsmaßnahme zulässig (ausgewiesen: entfaltet nur die Definition). -/
theorem wichtig_nur_bei_verdacht (m : Aufsicht) : aufsichtZulaessig .wichtig false m = false := by
  simp [aufsichtZulaessig]

/-- Die Ad-hoc-Prüfung (Abs 1 Z 5) ist bei wichtigen Einrichtungen auch bei Verdacht nicht zulässig (ausgewiesen: entfaltet nur die Definition). -/
theorem wichtig_keine_adhoc_pruefung : aufsichtZulaessig .wichtig true .adHocPruefung = false := by
  decide

/-- Wesentliche Einrichtungen unterliegen jeder Aufsichtsmaßnahme (ausgewiesen: entfaltet Abs 1). -/
theorem wesentlich_alle_aufsichtsmassnahmen (m : Aufsicht) (v : Bool) : aufsichtZulaessig .wesentlich v m = true := by
  rfl

/-! ## Durchsetzungsmaßnahmen (§ 39) -/

/-- Die Durchsetzungsmaßnahmen des § 39 in der Stufenfolge des Gesetzes. -/
inductive Durchsetzung where
  /-- Abs 1: Aufforderung unter Setzung einer angemessenen Frist, Maßnahmen zu treffen. -/
  | aufforderung
  /-- Abs 2: Bescheid, der die nachweisliche Umsetzung der Maßnahmen aufträgt. -/
  | bescheidUmsetzung
  /-- Abs 3 Z 1: Bescheid, der die Unterrichtung potenziell Betroffener oder die öffentliche Bekanntmachung nicht eingehaltener Pflichten anordnet. -/
  | unterrichtungOderBekanntmachung
  /-- Abs 3 Z 2: Benennung eines Überwachungsbeauftragten (nur wesentliche Einrichtungen). -/
  | ueberwachungsbeauftragter
  /-- Abs 4 Z 1: Ersuchen um vorübergehende Aussetzung einer Zertifizierung oder Genehmigung (nur wesentliche Einrichtungen). -/
  | zertifizierungAussetzen
  /-- Abs 4 Z 2: vorübergehende Untersagung von Leitungsaufgaben (nur wesentliche Einrichtungen). -/
  | leitungsaufgabenUntersagen
  deriving DecidableEq, Repr

/-- Stand des Verfahrens gegenüber einer Einrichtung. Es gibt keine Voreinstellung. -/
structure Lage where
  /-- Einstufung nach § 24. -/
  einstufung : Einstufung
  /-- Behörde oder sonstige Stelle der öffentlichen Verwaltung einschließlich Gebietskörperschaften (§ 39 Abs 6). -/
  oeffentlicheVerwaltung : Bool
  /-- Eine Aufforderung nach Abs 1 ist ergangen. -/
  aufforderungErgangen : Bool
  /-- Die Einrichtung ist der Aufforderung nicht nachgekommen. -/
  aufforderungNichtBefolgt : Bool
  /-- Ein Bescheid nach Abs 2 ist ergangen. -/
  bescheidErgangen : Bool
  /-- Der Bescheid nach Abs 2 wurde nicht fristgerecht und nachweislich befolgt. -/
  bescheidNichtBefolgt : Bool
  deriving Repr

/-- Eine Lage am Anfang: Einrichtung der gegebenen Einstufung, noch nichts ergangen. -/
def Lage.anfang (e : Einstufung) (oeffentlich : Bool) : Lage :=
  { einstufung := e, oeffentlicheVerwaltung := oeffentlich, aufforderungErgangen := false, aufforderungNichtBefolgt := false,
    bescheidErgangen := false, bescheidNichtBefolgt := false }

/-- Ist die Durchsetzungsmaßnahme in der Lage zulässig (Befugnis, nicht Pflicht)?
    Abs 1: bei jeder wesentlichen oder wichtigen Einrichtung. Abs 2: nach einer ergangenen, nicht befolgten Aufforderung. Abs 3 Z 1: bei jeder erfassten Einrichtung (Lesart: ohne
    vorangegangenen Bescheid). Abs 3 Z 2: nur wesentliche, nach einem Bescheid nach Abs 2 (Lesart des Zwecksatzes). Abs 4: nur wesentliche, nicht öffentliche Verwaltung (Abs 6) und nach
    einem nicht befolgten Bescheid. -/
def durchsetzungZulaessig (l : Lage) (d : Durchsetzung) : Bool :=
  let erfasst := l.einstufung != .nichtErfasst
  let wesentlich := l.einstufung == .wesentlich
  match d with
  | .aufforderung => erfasst
  | .bescheidUmsetzung => erfasst && l.aufforderungErgangen && l.aufforderungNichtBefolgt
  | .unterrichtungOderBekanntmachung => erfasst
  | .ueberwachungsbeauftragter => wesentlich && l.bescheidErgangen
  | .zertifizierungAussetzen => wesentlich && !l.oeffentlicheVerwaltung && l.bescheidErgangen && l.bescheidNichtBefolgt
  | .leitungsaufgabenUntersagen => wesentlich && !l.oeffentlicheVerwaltung && l.bescheidErgangen && l.bescheidNichtBefolgt

/-- Ein Bescheid nach Abs 2 setzt eine ergangene und nicht befolgte Aufforderung voraus (ausgewiesen: entfaltet nur die Definition). -/
theorem bescheid_setzt_nichtbefolgung_voraus (l : Lage) (h : durchsetzungZulaessig l .bescheidUmsetzung = true) :
    l.aufforderungErgangen = true ∧ l.aufforderungNichtBefolgt = true := by
  simp only [durchsetzungZulaessig, Bool.and_eq_true] at h
  exact ⟨h.1.2, h.2⟩

/-- Die Abs-4-Maßnahmen setzen einen ergangenen und nicht befolgten Bescheid voraus (ausgewiesen: entfaltet nur die Definition). -/
theorem abs4_setzt_bescheid_voraus (l : Lage) (d : Durchsetzung)
    (hd : d = .zertifizierungAussetzen ∨ d = .leitungsaufgabenUntersagen) (h : durchsetzungZulaessig l d = true) :
    l.bescheidErgangen = true ∧ l.bescheidNichtBefolgt = true := by
  rcases hd with rfl | rfl <;> simp only [durchsetzungZulaessig, Bool.and_eq_true] at h <;> exact ⟨h.1.2, h.2⟩

/-- Die Abs-4-Maßnahmen treffen nur wesentliche Einrichtungen (ausgewiesen: entfaltet nur die Definition). -/
theorem abs4_nur_wesentlich (l : Lage) (d : Durchsetzung)
    (hd : d = .zertifizierungAussetzen ∨ d = .leitungsaufgabenUntersagen) (h : durchsetzungZulaessig l d = true) :
    l.einstufung = .wesentlich := by
  rcases hd with rfl | rfl <;> simp only [durchsetzungZulaessig, Bool.and_eq_true] at h <;>
    (have h1 := h.1.1.1; revert h1; cases l.einstufung <;> simp)

/-- Abs 6: Die Abs-4-Maßnahmen gelten nie für Behörden und sonstige Stellen der öffentlichen Verwaltung (ausgewiesen: entfaltet nur die Definition). -/
theorem abs4_nie_oeffentliche_verwaltung (l : Lage) (d : Durchsetzung) (hd : d = .zertifizierungAussetzen ∨ d = .leitungsaufgabenUntersagen)
    (ho : l.oeffentlicheVerwaltung = true) : durchsetzungZulaessig l d = false := by
  rcases hd with rfl | rfl <;> simp [durchsetzungZulaessig, ho]

/-- Der Überwachungsbeauftragte (Abs 3 Z 2) kommt nur gegenüber wesentlichen Einrichtungen in Betracht (ausgewiesen: entfaltet nur die Definition). -/
theorem ueberwachungsbeauftragter_nur_wesentlich (l : Lage) (h : durchsetzungZulaessig l .ueberwachungsbeauftragter = true) :
    l.einstufung = .wesentlich := by
  simp only [durchsetzungZulaessig, Bool.and_eq_true] at h
  have h1 := h.1
  revert h1; cases l.einstufung <;> simp

/-- Beispiel: Eine wichtige Einrichtung, die eine Aufforderung nicht befolgt hat, kann mit Bescheid (Abs 2) belangt werden, aber nicht mit der Untersagung von Leitungsaufgaben (Abs 4 Z 2). -/
theorem wichtig_bescheid_ja_untersagung_nein :
    durchsetzungZulaessig { Lage.anfang .wichtig false with aufforderungErgangen := true, aufforderungNichtBefolgt := true } .bescheidUmsetzung = true
      ∧ durchsetzungZulaessig { Lage.anfang .wichtig false with aufforderungErgangen := true, aufforderungNichtBefolgt := true, bescheidErgangen := true, bescheidNichtBefolgt := true }
        .leitungsaufgabenUntersagen = false := by
  decide

/-- § 39 Abs 5: Eine vorübergehende Aussetzung oder Untersagung ist aufzuheben, sobald die Einrichtung die mit Bescheid angeordneten Maßnahmen nachweislich ergriffen hat. -/
def aufzuheben (massnahmenNachweislichErgriffen : Bool) : Bool := massnahmenNachweislichErgriffen

/-! ## Schwere des Verstoßes (§ 39 Abs 7 Z 1) -/

/-- Die fünf Fälle des Abs 7 Z 1 lit a bis e, die immer als schwerer Verstoß gelten. -/
structure Verstoss where
  /-- lit a: wiederholte Verstöße. -/
  wiederholt : Bool
  /-- lit b: unterlassene Meldung oder Behebung eines erheblichen Cybersicherheitsvorfalls. -/
  vorfallNichtGemeldetOderBehoben : Bool
  /-- lit c: Nichtbehebung von Mängeln nach verbindlicher Anweisung. -/
  mangelNichtBehoben : Bool
  /-- lit d: willentliche Behinderung angeordneter Prüfungen oder Überwachungstätigkeiten. -/
  pruefungBehindert : Bool
  /-- lit e: bewusste Übermittlung falscher oder grob verfälschender Informationen. -/
  falscheInformation : Bool
  deriving Repr

/-- Ein Verstoß gilt „immer“ als schwer, wenn mindestens einer der fünf Fälle vorliegt. Liegt keiner vor, folgt daraus **nicht**, dass er leicht ist: Die Schwere ist dann nach
    dem Einzelfall zu werten (Abs 7 Einleitung), die Funktion ist deshalb nur eine Hälfte (hinreichende Bedingung). -/
def immerSchwer (v : Verstoss) : Bool :=
  v.wiederholt || v.vorfallNichtGemeldetOderBehoben || v.mangelNichtBehoben || v.pruefungBehindert || v.falscheInformation

/-- Wiederholte Verstöße sind immer schwer (lit a) (ausgewiesen: entfaltet nur die Definition). -/
theorem wiederholt_ist_schwer (v : Verstoss) (h : v.wiederholt = true) : immerSchwer v = true := by
  simp [immerSchwer, h]

/-- Auch ein einmaliger Verstoß ist schwer, wenn ein Vorfall nicht gemeldet wurde (lit b) (ausgewiesen: entfaltet nur die Definition). -/
theorem unterlassene_meldung_ist_schwer :
    immerSchwer ⟨false, true, false, false, false⟩ = true := by
  decide

/-! ## Beschwerde (§ 41) -/

/-- Behörde, die den Bescheid erlassen hat. -/
inductive Behoerde where
  /-- Cybersicherheitsbehörde (§ 39 Bescheide, § 26 Einstufung, § 38). -/
  | cybersicherheitsbehoerde
  /-- Bezirksverwaltungsbehörde (Verwaltungsstrafen nach § 45, Feststellung nach § 46 Abs 2). -/
  | bezirksverwaltungsbehoerde
  deriving DecidableEq, Repr

/-- Gericht, an das Beschwerde zu richten ist. -/
inductive Gericht where
  /-- Bundesverwaltungsgericht. -/
  | bundesverwaltungsgericht
  /-- Verwaltungsgerichte der Länder. -/
  | landesverwaltungsgericht
  deriving DecidableEq, Repr

/-- § 41: Beschwerdegericht nach der Behörde (Bescheid oder Verletzung der Entscheidungspflicht). -/
def beschwerdegericht : Behoerde → Gericht
  | .cybersicherheitsbehoerde => .bundesverwaltungsgericht
  | .bezirksverwaltungsbehoerde => .landesverwaltungsgericht

/-- Gegen Bescheide der Cybersicherheitsbehörde: Bundesverwaltungsgericht (Abs 1, ausgewiesen). -/
theorem beschwerdegericht_csb : beschwerdegericht .cybersicherheitsbehoerde = .bundesverwaltungsgericht := rfl

/-- Gegen Bescheide der Bezirksverwaltungsbehörden: Verwaltungsgerichte der Länder (Abs 2, ausgewiesen). -/
theorem beschwerdegericht_bvb : beschwerdegericht .bezirksverwaltungsbehoerde = .landesverwaltungsgericht := rfl

end AustrianLawLean.NISG.Aufsicht
