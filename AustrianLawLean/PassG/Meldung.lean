import AustrianLawLean.PassG.Versagung
import AustrianLawLean.Grundlagen.Meldefrist

/-!
# Passgesetz 1992: verlorener, gestohlener und wieder gefundener Reisepass (§ 10a Abs 2 PassG, § 3 Abs 2 PassG-DV)

Fassung: RIS, geltende Fassung am 26. Dezember 2026. PassG § 10a (`NOR40076273`), Passgesetz-Durchführungsverordnung § 3
(`NOR40236412`), § 15 (`NOR40236416`). Gesetzesnummern `10005798`, `20004791`.

Zitate:
* **§ 10a Abs 2 PassG** (`NOR40076273`): „Gelangt ein verlorener oder entfremdeter Reisepass, dessen Gültigkeitsdauer nicht
  länger als fünf Jahre abgelaufen ist, wieder in den Besitz des Passinhabers, so hat er dies der Behörde unverzüglich zu
  melden; wurde ihm bereits ein neuer Reisepass ausgestellt, hat er anlässlich dieser Mitteilung den wieder in seinen Besitz
  gelangten Reisepass der Behörde zur Entwertung vorzulegen.“
* **§ 3 Abs 2 PassG-DV** (`NOR40236412`): „Wurde der Reisepass gestohlen, ist eine Anzeigebestätigung vorzulegen. Ein
  Verlust ist der Passbehörde bekannt zu geben.“ (unter „Erforderliche Unterlagen“ für die Passausstellung).
* **§ 15 PassG-DV** (`NOR40236416`): „Die Bestimmungen dieser Verordnung gelten mit Ausnahme der § 4a Abs. 5 und §§ 11, 13
  und 14 für Personalausweise sinngemäß.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 26. 12. 2026: `ris.py judikatur "PassG 1992 §10a" --gericht Vwgh` (5 Rechtssätze). Keiner wurde für diese
Pflichten ausgewertet; für die Verordnung wurde keine Judikatur abgefragt.

## Befunde

* **Befund:** Einen Verlust muss man der Passbehörde bekannt geben, beim Diebstahl ist die Anzeigebestätigung vorzulegen;
  eine Frist nennt die Verordnung nicht (`passverlust_beispiele`). Gilt auch für den Personalausweis (§ 15 PassG-DV).
* Die Meldepflicht besteht nur, wenn der Pass nicht länger als fünf Jahre abgelaufen ist (`wiederfinden_beispiele`).

## Nicht modelliert

* Die Anzeige bei der Polizei, die übrigen Unterlagen und eine Frist für den Verlust (keine genannt).

## Stellen

Nur die genannten Fristen sind modelliert.

@nicht-modelliert p10a/abs1: keine Meldefrist dieses Moduls
@nicht-modelliert 20004791/p3/abs1: keine Meldefrist dieses Moduls
@nicht-modelliert 20004791/p3/abs2/satz3: Diebstahl im Ausland, nicht Teil dieser Zeile
@nicht-modelliert 20004791/p15/t1: keine Frist; sagt nur, dass die Verordnung auch für Personalausweise gilt

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 10a Abs 2 PassG, § 3 Abs 2 PassG-DV | `wiederfinden_beispiele`, `passverlust_beispiele`

namespace AustrianLawLean.PassG.Meldung

open AustrianLawLean.Grundlagen (Meldefrist Datum)
open AustrianLawLean.PassG.Versagung (Dokument hoechstensFuenfJahreAbgelaufen)

/-- § 10a Abs 2: Frist der Meldung, wenn ein verlorener Pass am Tag `stichtag` wieder auftaucht; `none`, wenn er länger als
    fünf Jahre abgelaufen ist.
    @key p10a/abs2 -/
def wiederfindenFrist (d : Dokument) (stichtag : Datum) : Option Meldefrist :=
  if hoechstensFuenfJahreAbgelaufen d stichtag then some .unverzueglich else none

/-- § 10a Abs 2 letzter Halbsatz: Ist der wieder aufgetauchte Pass zur Entwertung vorzulegen?
    @key p10a/abs2 -/
def vorlageZurEntwertung (neuerPassAusgestellt : Bool) : Bool := neuerPassAusgestellt

/-- Was bei einem Verlust der Passbehörde gegenüber zu tun ist. -/
inductive Verlustschritt where
  /-- Eine Anzeigebestätigung vorlegen. -/
  | anzeigebestaetigungVorlegen
  /-- Den Verlust bekannt geben. -/
  | verlustBekanntgeben
  deriving DecidableEq, Repr

/-- § 3 Abs 2 PassG-DV, für Reisepass und (§ 15) Personalausweis: `gestohlen`: der Ausweis wurde gestohlen, sonst ist er
    verloren.
    @key 20004791/p3/abs2/satz1, 20004791/p3/abs2/satz2 -/
def verlustSchritt (gestohlen : Bool) : Verlustschritt :=
  if gestohlen then .anzeigebestaetigungVorlegen else .verlustBekanntgeben

theorem passverlust_beispiele :
    verlustSchritt true = .anzeigebestaetigungVorlegen ∧ verlustSchritt false = .verlustBekanntgeben ∧
    vorlageZurEntwertung true = true ∧ vorlageZurEntwertung false = false := by decide

/-- Pass abgelaufen am 1. 6. 2022: bis zum fünften Jahrestag ist zu melden, danach nicht mehr. -/
theorem wiederfinden_beispiele :
    wiederfindenFrist ⟨.gewoehnlicherReisepass, ⟨2022, 6, 1⟩⟩ ⟨2027, 6, 1⟩ = some .unverzueglich ∧
    wiederfindenFrist ⟨.gewoehnlicherReisepass, ⟨2022, 6, 1⟩⟩ ⟨2027, 6, 2⟩ = none ∧
    wiederfindenFrist ⟨.gewoehnlicherReisepass, ⟨2030, 1, 1⟩⟩ ⟨2027, 6, 2⟩ = some .unverzueglich := by
  decide

end AustrianLawLean.PassG.Meldung
