import AustrianLawLean.UbG.Geltung

/-!
# Einsicht in die Krankengeschichte (§ 39 UbG)

Fassung: RIS, geltende Fassung vom 24. Dezember 2026, CC BY 4.0, UbG (Gesetzesnummer `10002936`): § 39 (`NOR40245878`).

Zitate:
* **§ 39 UbG:** „Der Patient und sein Vertreter haben das Recht auf Einsicht in die Krankengeschichte.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

**Materialien:** ErläutRV 1527 BlgNR 27. GP, Zu § 39 UbG: der Patient dürfe seine Krankengeschichte ‚stets‘ einsehen, auch wenn das seinem Wohl abträglich ist.

## Rechtsprechung

Abgefragt: RIS (Justiz) nach Norm „UbG §39“ (0 Treffer) und im Volltext „§ 39 UbG“ (0); VfGH und LVwG ohne Treffer; VwGH 2 Treffer.

* **VwGH 97/11/0105** (5. August 1997, `ECLI:AT:VWGH:1997:1997110105.X01`), zum Verfahren vor dem unabhängigen Verwaltungssenat: Die Verweigerung der Einsicht in die Krankengeschichte im Sinn des § 39 ist keine
  Ausübung unmittelbarer verwaltungsbehördlicher Befehls- und Zwangsgewalt.
* **VwGH 2010/11/0161** (17. Juni 2013, `ECLI:AT:VWGH:2013:2010110161.X03`): §§ 33 bis 39 betreffen Rechte im Anschluss an die Unterbringung, die im gerichtlichen Verfahren durchsetzbar sind.

## Befunde

* **Das Recht hat der Patient ohne Ausnahme** (`ubgKrankengeschichte_beide`): § 39 kennt keine Einschränkung wegen des Wohls.

**Annahmen:** Übergang nach § 42 Abs 5 Z 4 (Datenverarbeitung: die Einsicht ist eine). Die Einsicht anderer Personen regelt § 39 nicht (`.offen`).

## Nicht modelliert

* Die Rechte nach der DSGVO und nach anderen Gesetzen; wie das Recht durchgesetzt wird.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 39 UbG (Einsicht in die Krankengeschichte) | `ubgKrankengeschichte_beide`, `ubgKrankengeschichte_uebergang`

namespace AustrianLawLean.UbG.Krankengeschichte

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.UbG.Geltung (Zeitlich anwendenDaten)

/-- Wer Einsicht will. -/
inductive Einsehender where
  /-- Der Patient. -/
  | patient
  /-- Sein Vertreter. -/
  | vertreter
  /-- Eine andere Person. -/
  | andere
  deriving DecidableEq, Repr

/-- § 39: Recht auf Einsicht in die Krankengeschichte; `.offen` heißt: § 39 sagt nichts.

    @key 10002936/p39/t1 -/
def einsicht (verarbeitung : Option Datum) (wer : Einsehender) : Zeitlich Wertung :=
  anwendenDaten verarbeitung (match wer with
    | .patient => .ja
    | .vertreter => .ja
    | .andere => .offen)

/-- § 39: Patient und Vertreter haben das Recht; für andere trifft § 39 keine Aussage. -/
theorem ubgKrankengeschichte_beide :
    einsicht (some ⟨2024, 1, 2⟩) .patient = .geprueft .ja ∧ einsicht (some ⟨2024, 1, 2⟩) .vertreter = .geprueft .ja ∧
    einsicht (some ⟨2024, 1, 2⟩) .andere = .geprueft .offen := by
  decide

/-- § 42 Abs 5 Z 4: Beide Grenztage. -/
theorem ubgKrankengeschichte_uebergang :
    einsicht (some ⟨2023, 7, 1⟩) .patient = .geprueft .ja ∧ einsicht (some ⟨2023, 6, 30⟩) .patient = .nichtNeueFassung ∧
    einsicht none .patient = .uebergangOffen := by
  decide

end AustrianLawLean.UbG.Krankengeschichte
