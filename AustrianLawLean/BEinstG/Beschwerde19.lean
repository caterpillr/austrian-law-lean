import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.Grundlagen.WertungSchnittstelle

/-!
# Begünstigte Behinderte: ab wann, und Beschwerde gegen Bescheide (§§ 14 Abs 2, 19 Abs 1 BEinstG)

Fassung: RIS, geltende Fassung am 29. Dezember 2026, CC BY 4.0, Behinderteneinstellungsgesetz (Gesetzesnummer `10008253`): § 14 (`NOR40278482`), § 19 (`NOR40170141`).

Zitate:
* **§ 14 Abs 2 Satz 3 BEinstG:** „Die Begünstigungen nach diesem Bundesgesetz werden mit dem Zutreffen der Voraussetzungen, frühestens mit dem Tag des Einlangens des Antrages
  beim Bundesamt für Soziales und Behindertenwesen wirksam.“
* **§ 14 Abs 2 Satz 4 BEinstG:** „Sie werden jedoch mit dem Ersten des Monates wirksam, in dem der Antrag eingelangt ist, wenn dieser unverzüglich nach dem Eintritt der
  Behinderung (Abs. 3) gestellt wird.“
* **§ 19 Abs 1 Satz 1 BEinstG:** „Die Beschwerdefrist bei Verfahren gemäß §§ 8, 9, 9a und 14 Abs. 2 beträgt abweichend von den Vorschriften des
  Verwaltungsgerichtsverfahrensgesetzes, BGBl. I Nr. 33/2013, sechs Wochen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Nicht abgefragt.

## Annahmen

Die sechs Wochen sind eine Verfahrensfrist: Sie enden mit dem gleichen Wochentag, bei Samstag, Sonntag, Feiertag, Karfreitag oder 24. Dezember erst am nächsten Werktag (§ 33 Abs 2 AVG).
Die Voraussetzungen des Anspruchs selbst (Grad der Behinderung) sind nicht geprüft.

## Nicht modelliert

* @nicht-modelliert 10008253/p14/abs1: Welche Bescheide und Pässe als Nachweis gelten; die Zugehörigkeit gibt der Aufrufer an.
* @nicht-modelliert 10008253/p14/abs2/satz1: Feststellung auf Antrag durch das Sozialministeriumservice; Zuständigkeit und Verfahren.
* @nicht-modelliert 10008253/p14/abs2/satz2: Ärztliche Sachverständige, Verfahrensregel.
* @nicht-modelliert 10008253/p14/abs2/satz5: Erlöschen der Begünstigungen nach einer Aberkennung; der Baum fragt nach dem aufrechten Bescheid.
* @nicht-modelliert 10008253/p14/abs2a: Vertrauensperson bei der Untersuchung, Verfahrensrecht.
* @nicht-modelliert 10008253/p14/abs3: Verordnungsermächtigung zur Einschätzung des Grades der Behinderung.
* @nicht-modelliert 10008253/p14/abs4: Antrag bei unzuständiger Stelle: Als Eingang gibt der Aufrufer den Tag an, der nach diesem Absatz zählt.
* @nicht-modelliert 10008253/p14/abs5: Sperrfrist für einen Antrag auf Neufestsetzung, ohne Bezug zur Kündigung.
* @nicht-modelliert 10008253/p14/abs6: Mitwirkungspflicht im Verfahren und Einstellung bei Verletzung, Verfahrensrecht.
* @nicht-modelliert 10008253/p14/abs7: Anhörung vor Leistungen aus dem Ausgleichstaxfonds.
* @nicht-modelliert 10008253/p14/abs8: Ersatz von Reisekosten.
* @nicht-modelliert 10008253/p19/abs1a: Verfahren der Beamten vor den Dienstbehörden.
* @nicht-modelliert 10008253/p19/abs2: Elektronisch erstellte Bescheide brauchen keine Unterschrift.
* @nicht-modelliert 10008253/p19/abs3: Berichtigung von Schreib- und Rechenfehlern in Bescheiden.
* @nicht-modelliert 10008253/p19/abs1/satz2: Frist der Behörde für die Beschwerdevorentscheidung, keine Handlungsfrist für Betroffene.
* @nicht-modelliert 10008253/p19/abs1/satz3: Neuerungsverbot im Verfahren vor dem Verwaltungsgericht, Verfahrensregel ohne Rechtsfolge für die Kündigung.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 14 Abs 2, 19 Abs 1 BEinstG (Wirkung der Feststellung, Beschwerdefrist) | `beschwerde19_beispiele`

set_option autoImplicit false

namespace AustrianLawLean.BEinstG.Beschwerde19

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.Grundlagen.Fristende (fristendeAvg33)

/-- **§ 14 Abs 2 Satz 3 und 4:** Ab welchem Tag wirken die Begünstigungen (wenn die Voraussetzungen schon vorliegen)? Ab dem Einlangen des Antrags, bei unverzüglichem Antrag
schon ab dem Monatsersten; ist ‚unverzüglich‘ offen und liegt das nicht auf dem Ersten, keine Antwort.
@key 10008253/p14/abs2/satz3
@key 10008253/p14/abs2/satz4 -/
def wirksamAb (eingang : Datum) (unverzueglich : Wertung) : Option Datum :=
  let erster : Datum := ⟨eingang.jahr, eingang.monat, 1⟩
  match unverzueglich with
  | ja => some erster
  | nein => some eingang
  | offen => if eingang = erster then some eingang else none

/-- **§ 19 Abs 1 Satz 1:** Ist die Beschwerde gegen den Bescheid rechtzeitig? Sechs Wochen ab Zustellung (nicht die vier Wochen des VwGVG).
@key 10008253/p19/abs1/satz1 -/
def beschwerdeRechtzeitig (zustellung eingelangt : Datum) : Wertung :=
  if eingelangt.lt zustellung then offen
  else ofBool (eingelangt.le (fristendeAvg33 (Datum.ofTag (zustellung.toTag + 42))))

/-! ## Beispiele -/

/-- **Beispiele:** Zustellung am 2. 3. 2026: Die sechs Wochen enden am 13. 4. Zustellung am 13. 11. 2026: das Ende fällt auf den 25. 12. (Freitag, Feiertag), also auf den 28. 12. -/
theorem beschwerde19_beispiele :
    beschwerdeRechtzeitig ⟨2026, 3, 3⟩ ⟨2026, 4, 14⟩ = ja ∧ beschwerdeRechtzeitig ⟨2026, 3, 3⟩ ⟨2026, 4, 15⟩ = nein ∧
    beschwerdeRechtzeitig ⟨2026, 3, 2⟩ ⟨2026, 4, 13⟩ = ja ∧ beschwerdeRechtzeitig ⟨2026, 3, 2⟩ ⟨2026, 4, 14⟩ = nein ∧
    beschwerdeRechtzeitig ⟨2026, 11, 13⟩ ⟨2026, 12, 28⟩ = ja ∧ beschwerdeRechtzeitig ⟨2026, 11, 13⟩ ⟨2026, 12, 29⟩ = nein ∧
    beschwerdeRechtzeitig ⟨2026, 3, 2⟩ ⟨2026, 3, 1⟩ = offen ∧ beschwerdeRechtzeitig ⟨2026, 3, 2⟩ ⟨2026, 3, 2⟩ = ja ∧
    wirksamAb ⟨2026, 3, 17⟩ ja = some ⟨2026, 3, 1⟩ ∧ wirksamAb ⟨2026, 3, 17⟩ nein = some ⟨2026, 3, 17⟩ ∧
    wirksamAb ⟨2026, 3, 17⟩ offen = none ∧ wirksamAb ⟨2026, 3, 1⟩ offen = some ⟨2026, 3, 1⟩ := by
  decide +kernel

end AustrianLawLean.BEinstG.Beschwerde19
