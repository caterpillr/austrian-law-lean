import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.NO.KandidatenStreichung

/-!
# Notare: Welches Rechtsmittel, wohin? (§ 138, § 117a Abs 4, § 118a Abs 3 NO)

Fassung: RIS, geltende Fassung vom 24. Dezember 2026, CC BY 4.0, Notariatsordnung (NO, Gesetzesnummer `10001677`): § 138 (`NOR40156012`) seit 1. Jänner 2014, § 117a (`NOR40277142`), § 118a (`NOR40156007`).
Die Funktion antwortet ab 1. Jänner 2014; davor `none`.

Zitate:
* **§ 138 NO:**
  * § 138: „Sofern gesetzlich nichts anderes bestimmt ist, sind die aufgrund dieses Gesetzes ergehenden Bescheide (Entscheidungen und Verfügungen) mittels Beschwerde an das Verwaltungsgericht des Landes anfechtbar.“
  * § 117a Abs 4 Satz 3: „Gegen die Entscheidung über die Eintragung steht sowohl dem Bewerber als auch dem anzeigenden Notar die Berufung an das Oberlandesgericht als Dienstgericht (§ 183 Abs. 3) zu.“
  * § 118a Abs 3 Satz 2: „Gegen die Streichung steht den Anhörungsberechtigten die Berufung an das Oberlandesgericht als Dienstgericht (§ 183 Abs. 3) zu.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 24. Dezember 2026: `NO §138` (Justiz, nur Rechtssätze): 0 Treffer. VfGH § 138: 3 Treffer (B422/76, G94/78, B225/71; betreffen die frühere Fassung, nur Trefferliste).
* **RS0131246** (`ECLI:AT:OGH0002:2017:RS0131246`, Dg31/16; 2017): »Nur für das dienstgerichtliche Verfahren gilt § 183 Abs 3 NO und damit sinngemäße Anwendung der §§ 93 bis 95, 97 und 98 RStDG. Die §§ 164 f RStDG gelten somit für Rechtsmittel gegen Entscheidungen des Dienstgerichts, nicht aber der Notariatskammer.«

## Befunde

* Eintragung und Streichung im Kandidatenverzeichnis gehen mit Berufung an das Oberlandesgericht als Dienstgericht; andere Bescheide mit Beschwerde an das Verwaltungsgericht des Landes, soweit nichts anderes bestimmt ist (`weg_138`).

## Annahmen

* Die Frist der Berufung steht in keiner der gelesenen Vorschriften; sie ist nicht beantwortet.
* ‚Gesetzlich anderes bestimmt‘ ist die Liste der Fälle dieses Moduls und der Disziplinarsachen (eigenes Verfahren, `NO.Disziplinar`).

## Nicht modelliert

* Frist und Verfahren der Berufung (§ 183 Abs 3 NO, §§ 93 ff RStDG) und das Verfahren vor dem Verwaltungsgericht.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 138, § 117a Abs 4 und § 118a Abs 3 NO (Rechtsmittel gegen Entscheidungen der Notariatskammer) | `weg_138`

namespace AustrianLawLean.NO.Rechtsmittel

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.NO.KandidatenStreichung (Grund118a anzuhoeren118a)

/-- Die Entscheidung, gegen die man sich wehren will. -/
inductive Entscheidung138 where
  /-- Über die Eintragung in das Verzeichnis der Notariatskandidaten (§ 117a). -/
  | eintragung
  | streichung (grund : Grund118a)
  | disziplinar
  /-- Ein anderer Bescheid nach der NO; `anderesBestimmt`: ein Gesetz sieht einen anderen Weg vor. -/
  | andererBescheid (anderesBestimmt : Bool)

/-- Der Weg. -/
inductive Weg138 where
  | berufungOlgDienstgericht (berechtigt : List String)
  | beschwerdeVerwaltungsgericht
  /-- Hier nicht beantwortet (Disziplinarverfahren, anderes Gesetz). -/
  | anderes
  deriving DecidableEq, Repr

/-- § 138, § 117a Abs 4 Satz 3 und § 118a Abs 3 Satz 2 NO: Welches Rechtsmittel?
    @key 10001677/p138/t1
    @key 10001677/p117a/abs4/satz3
    @key 10001677/p118a/abs3/satz2 -/
def weg138 (stichtag : Datum) (e : Entscheidung138) : Option Weg138 :=
  if !(Datum.le ⟨2014, 1, 1⟩ stichtag) then none
  else some (match e with
    | .eintragung => .berufungOlgDienstgericht ["Bewerber", "Notar"]
    | .streichung g => .berufungOlgDienstgericht (anzuhoeren118a g)
    | .disziplinar => .anderes
    | .andererBescheid a => if a then .anderes else .beschwerdeVerwaltungsgericht)

/-- Eintragung und Streichung zum Oberlandesgericht, der Rest zum Verwaltungsgericht. -/
theorem weg_138 :
    weg138 ⟨2026, 1, 1⟩ .eintragung = some (.berufungOlgDienstgericht ["Bewerber", "Notar"]) ∧
    weg138 ⟨2026, 1, 1⟩ (.streichung (.nichtGesetzmaessigVerwendet ⟨2026, 1, 1⟩)) = some (.berufungOlgDienstgericht ["Kandidat", "Notar"]) ∧
    weg138 ⟨2026, 1, 1⟩ (.andererBescheid false) = some .beschwerdeVerwaltungsgericht ∧ weg138 ⟨2026, 1, 1⟩ (.andererBescheid true) = some .anderes ∧
    weg138 ⟨2026, 1, 1⟩ .disziplinar = some .anderes ∧ weg138 ⟨2013, 12, 31⟩ .eintragung = none := by
  decide

/-- Der erste Tag der gelesenen Fassung. -/
theorem stichtag_138 : weg138 ⟨2014, 1, 1⟩ .eintragung = some (.berufungOlgDienstgericht ["Bewerber", "Notar"]) := by
  decide

end AustrianLawLean.NO.Rechtsmittel
