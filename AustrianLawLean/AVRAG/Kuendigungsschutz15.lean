import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.Grundlagen.WertungSchnittstelle

/-!
# Kündigung wegen Dienstzettel, Nebenjob oder Teilzeit anfechten (§ 15 AVRAG)

Fassung: RIS, geltende Fassung am 29. Dezember 2026, CC BY 4.0, Arbeitsvertragsrechts-Anpassungsgesetz (Gesetzesnummer `10008872`): § 15 (`NOR40260836`).
Diese Fassung gilt laut RIS ab 28. März 2024 (bis 27. März 2024 `NOR40255846`, ohne Dienstzettel, Mehrfachbeschäftigung und Aus- und Fortbildung nach § 11b).

Zitate:
* **§ 15 Abs 1 Satz 1 AVRAG** (Auszug): „Eine Kündigung, die wegen des Verlangens des Arbeitnehmers nach Ausstellung eines Dienstzettels nach § 2, einer zulässigen
  Mehrfachbeschäftigung nach § 2i, der Ablehnung einer Vereinbarung nach § 13a oder wegen einer beabsichtigten oder tatsächlich in Anspruch genommenen Maßnahme nach den
  §§ 11 bis 14, 14c und 14d ausgesprochen wird, kann bei Gericht angefochten werden.“
* **§ 15 Abs 1 Satz 2 AVRAG:** „§ 105 Abs. 5 ArbVG gilt sinngemäß.“
* **§ 15 Abs 1 Satz 4 AVRAG:** „Der Arbeitnehmer muss die schriftliche Begründung bei sonstigem Ausschluss des Rechts auf Ausstellung binnen fünf Kalendertagen ab dem Zugang
  der Kündigung verlangen.“
* **§ 15 Abs 5 AVRAG:** „Gibt das Gericht der Anfechtungsklage statt, so ist die Kündigung rechtsunwirksam.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt (29. Dezember 2026, RIS-Justiz, nur Rechtssätze): „AVRAG §15“ 1 Treffer (RS0122892, zu Abs 3), „AVRAG §15 Abs1“ 0 Treffer. Entscheidungstexte nicht durchsucht.

## Befunde

* **Eine Frist für die Anfechtung nennt § 15 Abs 1 nicht** (`anfechtung15` hat keine). Wer anfechten will, soll sofort handeln.
* **Die schriftliche Begründung muss binnen fünf Kalendertagen verlangt werden**, und nur bei einem Teil der Anlässe (`begruendungVerlangbar`).

## Annahmen

Die fünf Kalendertage enden am fünften Tag nach dem Zugang. Fällt dieser auf einen Samstag, Sonntag oder Feiertag, ist offen, ob sich das Ende verschiebt.

## Nicht modelliert

* @nicht-modelliert 10008872/p15/abs1/satz6: Klarstellung, dass eine fehlende Begründung die Wirksamkeit der Beendigung nicht berührt; keine Funktion hier hat die Begründung als Eingabe.
* @nicht-modelliert 10008872/p15/abs2/satz2: Bemessungsgrundlage des Ersatzes (Entgelt ohne die Vereinbarung), Tatsache des Vertrags; der Anspruch selbst folgt §§ 29 AngG, 1162b ABGB.
* @nicht-modelliert 10008872/p15/abs3/satz1: Sozialwidrigkeit für die Geburtsjahrgänge 1935 bis 1947, die 2026 mindestens 79 Jahre alt sind; praktisch kein Anwendungsfall mehr.
* @nicht-modelliert 10008872/p15/abs3/satz2: Definition zu Satz 1, wie dort.
* @nicht-modelliert 10008872/p15/abs3/z1: Rechtfertigungsgrund zu Abs 3 Satz 1, wie dort.
* @nicht-modelliert 10008872/p15/abs3/z2: Rechtfertigungsgrund zu Abs 3 Satz 1, wie dort.
* @nicht-modelliert 10008872/p15/abs3/s1: Schluss der Aufzählung zu Abs 3, wie dort.
* @nicht-modelliert 10008872/p15/abs4: Abwägungsregel zur Sozialwidrigkeit nach Abs 3, wie dort.
* @nicht-modelliert 10008872/p15/abs6: Kostenersatz im Verfahren nach Abs 3, wie dort.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 15 Abs 1, 2 und 5 AVRAG (Anfechtung wegen Dienstzettel, Nebenjob oder Teilzeit) | `anfechtung15_beispiele`, `begruendung15_beispiele`

set_option autoImplicit false

namespace AustrianLawLean.AVRAG.Kuendigungsschutz15

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.Grundlagen.Fristende (rechtzeitigMitOderOhneVerschiebung)

/-- Weshalb gekündigt wurde. -/
inductive Anlass where
  /-- Verlangen nach einem Dienstzettel (§ 2). -/
  | dienstzettel
  /-- Zulässige Beschäftigung bei einem weiteren Arbeitgeber (§ 2i). -/
  | mehrfachbeschaeftigung
  /-- Ablehnung einer Vereinbarung nach § 13a (Wiedereingliederungsteilzeit). -/
  | ablehnungWiedereingliederung
  /-- Aus- oder Fortbildung nach § 11b. -/
  | ausbildung11b
  /-- Maßnahme nach § 14 Abs 1 Z 2 (Teilzeit wegen Betreuungspflichten für nahe Angehörige). -/
  | teilzeitAngehoerige14
  /-- Pflegekarenz oder Pflegeteilzeit (§§ 14c, 14d). -/
  | pflegekarenz14c
  /-- Eine andere Maßnahme nach den §§ 11 bis 14 (etwa Bildungskarenz). -/
  | andereMassnahme11bis14
  /-- Ein anderer Grund; dann hilft § 15 nicht. -/
  | andererGrund
  deriving DecidableEq, Repr

/-- **§ 15 Abs 1 Satz 1:** Fällt der Anlass unter diese Bestimmung? Bei einem anderen Grund hilft sie nicht; andere Gesetze können trotzdem schützen.
@key 10008872/p15/abs1/satz1 -/
def faelltUnter15 : Anlass → Bool
  | .andererGrund => false
  | _ => true

/-- **§ 15 Abs 1 Satz 3:** Kann eine schriftliche Begründung verlangt werden? Nur bei §§ 2, 2i, 11b, 14 Abs 1 Z 2, 14c und 14d.
@key 10008872/p15/abs1/satz3 -/
def begruendungVerlangbar : Anlass → Bool
  | .dienstzettel => true
  | .mehrfachbeschaeftigung => true
  | .ausbildung11b => true
  | .teilzeitAngehoerige14 => true
  | .pflegekarenz14c => true
  | _ => false

/-- **§ 15 Abs 1 Satz 4:** Ist das Verlangen nach der Begründung am Tag `verlangt` rechtzeitig (fünf Kalendertage ab dem Zugang der Kündigung)? Ein Tag vor dem Zugang ist
unmöglich und ergibt `offen`.
@key 10008872/p15/abs1/satz4 -/
def begruendungVerlangenRechtzeitig (zugang verlangt : Datum) : Wertung :=
  if verlangt.lt zugang then offen
  else rechtzeitigMitOderOhneVerschiebung (Datum.ofTag (zugang.toTag + 5)) verlangt

/-- **§ 15 Abs 1 Satz 5:** Ist die Begründung rechtzeitig ausgestellt (fünf Kalendertage ab Zugang des Verlangens)?
@key 10008872/p15/abs1/satz5 -/
def begruendungAusstellungRechtzeitig (zugangVerlangen ausgestellt : Datum) : Wertung :=
  if ausgestellt.lt zugangVerlangen then offen
  else rechtzeitigMitOderOhneVerschiebung (Datum.ofTag (zugangVerlangen.toTag + 5)) ausgestellt

/-- **§ 15 Abs 1 Satz 2 und Abs 5:** Hat die Anfechtung Erfolg, sodass die Kündigung rechtsunwirksam ist? Der Anlass muss unter Satz 1 fallen, der Grund glaubhaft gemacht
sein, und es darf nicht ein anderer Grund wahrscheinlicher sein (§ 105 Abs 5 ArbVG sinngemäß).
@key 10008872/p15/abs1/satz2
@key 10008872/p15/abs5 -/
def anfechtung15 (anlass : Anlass) (glaubhaft anderesMotivWahrscheinlicher : Wertung) : Wertung :=
  und (ofBool (faelltUnter15 anlass)) (und glaubhaft (nicht anderesMotivWahrscheinlicher))

/-- **§ 15 Abs 2 Satz 1:** Wer eine gegen Abs 1 ausgesprochene Kündigung gelten lässt, hat einen Ersatzanspruch.
@key 10008872/p15/abs2/satz1 -/
def ersatzBeiHinnahme (anlass : Anlass) (laesstGelten : Bool) : Bool := faelltUnter15 anlass && laesstGelten

/-! ## Beispiele -/

theorem anfechtung15_beispiele :
    anfechtung15 .pflegekarenz14c ja nein = ja ∧ anfechtung15 .dienstzettel ja ja = nein ∧ anfechtung15 .mehrfachbeschaeftigung nein nein = nein ∧
    anfechtung15 .andereMassnahme11bis14 ja offen = offen ∧ anfechtung15 .andererGrund ja nein = nein ∧ anfechtung15 .ablehnungWiedereingliederung ja nein = ja ∧
    anfechtung15 .ausbildung11b ja nein = ja ∧ anfechtung15 .teilzeitAngehoerige14 ja nein = ja ∧
    ersatzBeiHinnahme .dienstzettel true = true ∧ ersatzBeiHinnahme .dienstzettel false = false ∧ ersatzBeiHinnahme .andererGrund true = false := by
  decide

/-- **Beispiele:** Zugang Dienstag, 1. 12. 2026. Der fünfte Tag danach ist ein Sonntag (6. 12.): bis dahin `ja`, am Montag offen, am Dienstag (8. 12., Feiertag) offen,
am Mittwoch `nein`. -/
theorem begruendung15_beispiele :
    begruendungAusstellungRechtzeitig ⟨2026, 11, 30⟩ ⟨2026, 12, 5⟩ = ja ∧ begruendungAusstellungRechtzeitig ⟨2026, 11, 30⟩ ⟨2026, 12, 8⟩ = nein ∧
    begruendungAusstellungRechtzeitig ⟨2026, 11, 30⟩ ⟨2026, 12, 6⟩ = offen ∧
    ersatzBeiHinnahme .dienstzettel false = false ∧ ersatzBeiHinnahme .dienstzettel true = true ∧ ersatzBeiHinnahme .ablehnungWiedereingliederung true = true ∧
    begruendungVerlangbar .dienstzettel = true ∧ begruendungVerlangbar .mehrfachbeschaeftigung = true ∧ begruendungVerlangbar .ausbildung11b = true ∧
    begruendungVerlangbar .teilzeitAngehoerige14 = true ∧ begruendungVerlangbar .pflegekarenz14c = true ∧
    begruendungVerlangbar .ablehnungWiedereingliederung = false ∧ begruendungVerlangbar .andereMassnahme11bis14 = false ∧
    begruendungVerlangbar .andererGrund = false ∧
    begruendungVerlangenRechtzeitig ⟨2026, 11, 30⟩ ⟨2026, 11, 30⟩ = ja ∧
    begruendungVerlangenRechtzeitig ⟨2026, 11, 30⟩ ⟨2026, 11, 29⟩ = offen ∧
    begruendungVerlangenRechtzeitig ⟨2026, 11, 30⟩ ⟨2026, 12, 5⟩ = ja ∧
    begruendungVerlangenRechtzeitig ⟨2026, 11, 30⟩ ⟨2026, 12, 6⟩ = offen ∧
    begruendungVerlangenRechtzeitig ⟨2026, 11, 30⟩ ⟨2026, 12, 7⟩ = offen ∧
    begruendungVerlangenRechtzeitig ⟨2026, 11, 30⟩ ⟨2026, 12, 8⟩ = nein ∧
    begruendungAusstellungRechtzeitig ⟨2026, 3, 2⟩ ⟨2026, 3, 7⟩ = ja ∧ begruendungAusstellungRechtzeitig ⟨2026, 3, 2⟩ ⟨2026, 3, 10⟩ = nein ∧
    begruendungAusstellungRechtzeitig ⟨2026, 3, 2⟩ ⟨2026, 3, 1⟩ = offen := by
  decide +kernel

end AustrianLawLean.AVRAG.Kuendigungsschutz15
