import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.Grundlagen.Wertung

/-!
# IG-L 2027: Messstellen auf fremdem Grund (§§ 10 bis 12)

Fassung: RIS, geltende Fassung am 30. Dezember 2026, CC BY 4.0. Immissionsschutzgesetz – Luft 2027 (IG-L 2027, BGBl. I Nr. 125/2026, Gesetzesnummer `20013372`): § 10 (`NOR40283354`), § 11 (`NOR40283355`), § 12 (`NOR40283356`). In Kraft seit 29. Dezember 2026.

Zitate:
* **§ 10 Abs 1:** „Der Landeshauptmann ist berechtigt, Messstellen auf in privatem oder in öffentlichem Eigentum stehenden Liegenschaften zu errichten, zu betreiben und die für den Betrieb notwendigen Maßnahmen zu setzen, wenn die Errichtung auf der Liegenschaft aufgrund der Standortkriterien für die Messnetzplanung entsprechend der Verordnung gemäß § 6 erforderlich ist.“ „Die Inanspruchnahme von privatem Eigentum ist nur zulässig, wenn eine Inanspruchnahme von öffentlichem Gut oder öffentlichem Eigentum nicht möglich oder nicht tunlich ist.“
* **§ 10 Abs 2:** Der Landeshauptmann hat dem Eigentümer das Vorhaben schriftlich bekanntzumachen und „eine angemessene Abgeltung für die Inanspruchnahme der Liegenschaft, damit verbundene Aufwendungen sowie eine allfällige Wertminderung anzubieten.“
* **§ 10 Abs 3:** „Kommt zwischen dem Landeshauptmann und dem Eigentümer binnen einer Frist von vier Wochen ab der Bekanntmachung des Vorhabens nach Abs. 2 keine Vereinbarung über die Berechtigung gemäß Abs. 1 oder über die Abgeltung gemäß Abs. 2 zustande, kann der Landeshauptmann von Amts wegen mit Bescheid über das Vorliegen der Voraussetzungen gemäß Abs. 1 oder die Höhe der Abgeltung entscheiden.“
* **§ 11 Abs 1:** „Das Betreten von Liegenschaften ist den von einem gemäß § 10 berechtigten Landeshauptmann Beauftragten zur Errichtung, dem Betrieb und die Vornahme der für den Betrieb notwendigen Maßnahmen gemäß der getroffenen Vereinbarung oder bei Gefahr im Verzug gestattet.“
* **§ 11 Abs 4:** „Ein gemäß § 10 berechtigter Landeshauptmann haftet ohne Rücksicht auf Verschulden für alle Schäden, die durch die Inanspruchnahme und Ausübung der Berechtigung nach § 10, insbesondere durch die Errichtung, den Betrieb, die Vornahme der für den Betrieb notwendigen Maßnahmen oder die Beseitigung der Messstelle dem Belasteten entstehen, soweit dieser den Schaden nicht selbst schuldhaft verursacht hat.“ „Zur Entscheidung über derartige Ersatzansprüche sind die ordentlichen Gerichte zuständig.“
* **§ 12 Abs 1:** „Im Verfahren gemäß § 10 hat der Landeshauptmann dem Eigentümer der Liegenschaft, auf dem eine Messstelle errichtet und betrieben werden soll, schriftlich und nachweislich die Gelegenheit zu geben, binnen vier Wochen Vorbringen zu erstatten, Beweismittel vorzulegen und Anträge zu stellen.“ „Auf begründeten Antrag ist diese Frist erforderlichenfalls um längstens weitere vier Wochen zu verlängern.“ „In seiner Entscheidung hat der Landeshauptmann nur fristgerechte Vorbringen sowie fristgerechte Beweismittel und Anträge zu berücksichtigen.“ „Auf diese Rechtsfolge ist in der Aufforderung zur Stellungnahme ausdrücklich hinzuweisen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfrage am 30. Dezember 2026 (`tools/ris.py judikatur`, Norm und Suchworte ‚IG-L 2027‘): VwGH und VfGH, nur Rechtssätze, je 0 Treffer; LVwG Norm 0, Suchworte 4 Treffer, alle vor dem Inkrafttreten entschieden und nicht ausgewertet; OGH nicht abgefragt.

Zum neuen Gesetz ist keine Entscheidung ausgewertet.

## Spannungen

**Offene Wortlautfragen:**
* § 12 Abs 1 Satz 4 verlangt den Hinweis auf die Rechtsfolge. Was gilt, wenn er fehlt und das Vorbringen verspätet kommt, sagt der Text nicht; das Modell gibt `offen`.
* § 12 Abs 1 sagt nicht, ab welchem Ereignis die vier Wochen laufen; das Modell nimmt den Tag der Zustellung der Aufforderung.

## Befunde

* **Wer als Eigentümerin oder Eigentümer nicht binnen vier Wochen nach der Aufforderung antwortet, wird mit seinem Vorbringen nicht berücksichtigt (`igl27_vorbringen`).**
* **Für Schäden durch die Messstelle haftet das Land ohne Verschulden, soweit man sie nicht selbst verschuldet hat (`igl27_haftung`).**

**Annahmen:** (1) Das Ende der vier Wochen (und einer Verlängerung) verschiebt sich nach § 33 AVG oder Art 5 EuFrÜb, wenn es auf einen freien Tag fällt. (2) Ob Standortkriterien, Möglichkeit und Tunlichkeit, Schaden und eigenes Verschulden vorliegen, ist Eingabe.

## Mutationstest

Geprüft am 30. Dezember 2026 mit `tools/mutiere.py`: 32 gültige Mutanten, alle getötet.

## Nicht modelliert

* Die Feststellung für bestehende Messstellen (§ 10 Abs 4), die Schonungs- und Wiederherstellungspflichten (§ 11 Abs 2 und 3), die Mitwirkungspflicht des Eigentümers (§ 12 Abs 2), die Höhe der Abgeltung, das Verfahren vor den Gerichten.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 10, 11, 12 IG-L 2027 | `igl27_vorbringen`, `igl27_haftung`, `igl27_bescheid`, `igl27_inanspruchnahme`

namespace AustrianLawLean.IGL2027.Messstellen

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (Ende endeAvgOderArt5)

/-- § 10 Abs 1: Darf die Messstelle auf der Liegenschaft errichtet werden? Sie muss nach den Standortkriterien dort erforderlich sein; bei privatem Eigentum zusätzlich öffentlicher Grund nicht möglich oder nicht tunlich.

@key p10/abs1/satz1
@key p10/abs1/satz2 -/
def inanspruchnahmeZulaessig (standortErforderlich : Wertung) (privat : Bool) (oeffentlichMoeglich oeffentlichTunlich : Wertung) : Wertung :=
  if privat then standortErforderlich.und (oeffentlichMoeglich.und oeffentlichTunlich).nicht
  else standortErforderlich

/-- § 10 Abs 2 und 3: Kann der Landeshauptmann am Tag `tag` mit Bescheid entscheiden? Erst wenn die vier Wochen ab der Bekanntmachung ohne Vereinbarung verstrichen sind.

@key p10/abs2
@key p10/abs3 -/
def bescheidMoeglich (bekanntgemacht : Datum) (vereinbarung : Bool) (tag : Datum) : Bool :=
  !vereinbarung && Datum.lt (Datum.plusTage bekanntgemacht 28) tag

/-- § 12 Abs 1: das Ende der Frist für Vorbringen, Beweismittel und Anträge; `verlaengerungWochen`: vom Landeshauptmann auf begründeten Antrag gewährte weitere Wochen.

@key p12/abs1/satz1
@key p12/abs1/satz2 -/
def vorbringenFristEnde (aufforderungZugestellt : Datum) (verlaengerungWochen : Nat) : Ende :=
  endeAvgOderArt5 (Datum.plusTage aufforderungZugestellt (28 + 7 * verlaengerungWochen))

/-- § 12 Abs 1 Satz 2: Ist eine Verlängerung um `wochen` zulässig? Nur auf begründeten Antrag, wenn erforderlich, längstens vier Wochen.

@key p12/abs1/satz2 -/
def verlaengerungZulaessig (begruendeterAntrag : Bool) (erforderlich : Wertung) (wochen : Nat) : Wertung :=
  if !begruendeterAntrag || decide (4 < wochen) then .nein else erforderlich

/-- § 12 Abs 1 Satz 3 und 4: Wird ein am Tag `eingegangen` eingebrachtes Vorbringen berücksichtigt? Verspätetes nicht; fehlt der Hinweis auf diese Folge in der Aufforderung, ist das offen.

@key p12/abs1/satz3
@key p12/abs1/satz4 -/
def vorbringenBeruecksichtigt (aufforderungZugestellt : Datum) (verlaengerungWochen : Nat) (eingegangen : Datum) (hingewiesen : Bool) : Wertung :=
  match (vorbringenFristEnde aufforderungZugestellt verlaengerungWochen).rechtzeitig eingegangen.toTag with
  | .nein => if hingewiesen then .nein else .offen
  | w => w

/-- § 11 Abs 1: Dürfen die Beauftragten die Liegenschaft betreten? Gemäß der Vereinbarung oder bei Gefahr im Verzug, und nur bei Berechtigung nach § 10.

@key p11/abs1 -/
def betretenGestattet (berechtigtNach10 gemaessVereinbarung gefahrImVerzug : Bool) : Bool :=
  berechtigtNach10 && (gemaessVereinbarung || gefahrImVerzug)

/-- § 11 Abs 4: Haftet der Landeshauptmann für den Schaden? Ohne Verschulden, soweit der Belastete ihn nicht selbst schuldhaft verursacht hat.

@key p11/abs4/satz1
@key p11/abs4/satz2 -/
def haftung (durchInanspruchnahme selbstSchuldhaftVerursacht : Wertung) : Wertung :=
  durchInanspruchnahme.und selbstSchuldhaftVerursacht.nicht

/-! ## Sätze -/

/-- Öffentlicher Grund geht vor privatem. -/
theorem igl27_inanspruchnahme :
    inanspruchnahmeZulaessig .ja true .ja .ja = .nein ∧ inanspruchnahmeZulaessig .ja true .nein .ja = .ja ∧
    inanspruchnahmeZulaessig .ja true .ja .nein = .ja ∧ inanspruchnahmeZulaessig .ja true .offen .ja = .offen ∧
    inanspruchnahmeZulaessig .nein true .nein .nein = .nein ∧ inanspruchnahmeZulaessig .ja false .ja .ja = .ja := by decide

/-- Bescheid erst nach vier Wochen (bekanntgemacht am 1. März 2030: ab 30. März) und nie bei Vereinbarung. -/
theorem igl27_bescheid :
    bescheidMoeglich ⟨2030, 3, 1⟩ false ⟨2030, 3, 29⟩ = false ∧ bescheidMoeglich ⟨2030, 3, 1⟩ false ⟨2030, 3, 30⟩ = true ∧
    bescheidMoeglich ⟨2030, 3, 1⟩ true ⟨2030, 5, 1⟩ = false := by decide +kernel

/-- Vier Wochen ab Zustellung der Aufforderung (Freitag, 1. März 2030: Ende Freitag, 29. März), mit Verlängerung um vier Wochen 26. April; verspätet wird nicht berücksichtigt, ohne Hinweis offen. -/
theorem igl27_vorbringen :
    vorbringenBeruecksichtigt ⟨2030, 3, 1⟩ 0 ⟨2030, 3, 29⟩ true = .ja ∧ vorbringenBeruecksichtigt ⟨2030, 3, 1⟩ 0 ⟨2030, 4, 2⟩ true = .nein ∧
    vorbringenBeruecksichtigt ⟨2030, 3, 1⟩ 0 ⟨2030, 4, 2⟩ false = .offen ∧ vorbringenBeruecksichtigt ⟨2030, 3, 1⟩ 4 ⟨2030, 4, 26⟩ true = .ja ∧
    vorbringenBeruecksichtigt ⟨2030, 3, 1⟩ 4 ⟨2030, 4, 29⟩ true = .nein := by decide +kernel

/-- Verlängerung nur auf begründeten Antrag und höchstens vier Wochen; Betreten nur mit Berechtigung. -/
theorem igl27_verlaengerung_betreten :
    verlaengerungZulaessig true .ja 4 = .ja ∧ verlaengerungZulaessig true .ja 5 = .nein ∧ verlaengerungZulaessig false .ja 1 = .nein ∧
    verlaengerungZulaessig true .offen 2 = .offen ∧ betretenGestattet true true false = true ∧ betretenGestattet true false true = true ∧
    betretenGestattet true false false = false ∧ betretenGestattet false true true = false := by decide

/-- Haftung ohne Verschulden des Landes, ausgeschlossen soweit selbst verschuldet. -/
theorem igl27_haftung :
    haftung .ja .nein = .ja ∧ haftung .ja .ja = .nein ∧ haftung .nein .nein = .nein ∧ haftung .ja .offen = .offen := by decide

/-! ## Stellen ohne Rechenregel

@nicht-modelliert p10/abs4: Feststellung für bestehende Messstellen (‚kann‘)
@nicht-modelliert p11/abs2: Pflicht zur Schonung; kein rechenbares Ergebnis
@nicht-modelliert p11/abs3: Pflicht zur Wiederherstellung; kein rechenbares Ergebnis
@nicht-modelliert p12/abs2: Mitwirkungspflicht des Eigentümers; keine Folge im Gesetz genannt
-/

end AustrianLawLean.IGL2027.Messstellen
