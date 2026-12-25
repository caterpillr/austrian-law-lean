import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Oö. Abfallwirtschaftsgesetz 2009: Abfallvermeidung bei Veranstaltungen (§ 4a)

Fassung: RIS, Landesrecht Oberösterreich, abgefragt am 25. Dezember 2026, CC BY 4.0.
Oö. Abfallwirtschaftsgesetz 2009 (`LOO`, Gesetzesnummer `20000574`). § 4a: `LOO40022848`, ab 1. Jänner 2022 (LGBl. Nr. 86/2021).

Keine Rechtsauskunft. Siehe README.

## Zitate (wörtlich aus dem RIS)

* **§ 4a Abs 1 Oö AWG 2009:** „Bei Veranstaltungen im Sinn des Oö. Veranstaltungssicherheitsgesetzes, bei denen Speisen oder Getränke ausgegeben werden und an denen gleichzeitig mehr als 300 Personen teilnehmen können“
* **§ 4a Abs 2 Oö AWG 2009:** „Die Ausgabe von Speisen in Geschirrersatz aus nachwachsenden Rohstoffen (zB Karton, Papier oder Holz) ist der Verwendung von Mehrweggeschirr gleichzuhalten.“
* **§ 4a Abs 3 Oö AWG 2009:** „Soweit aus Sicherheitsgründen die Ausgabe von Mehrweggebinden, -geschirr oder -besteck nicht erlaubt ist, sind Verpackungen, Gebinde, Geschirr und Bestecke aus nachwachsenden Rohstoffen (zB Karton, Papier oder Holz) zu verwenden.“
* **§ 4a Abs 4 Satz 1 und 2 Oö AWG 2009:** „Bei Veranstaltungen, an denen gleichzeitig mehr als 2.500 Personen teilnehmen können, hat die Veranstalterin bzw. der Veranstalter ergänzend zu den im Abs. 1 vorgesehenen Verpflichtungen ein Abfallkonzept vorzulegen. Dies gilt nicht, sofern die Veranstaltung in einer Anlage stattfindet, für die gemäß § 10 AWG 2002 bzw. § 353 GewO 1994 ein Abfallwirtschaftskonzept zu erstellen ist.“

## Rechtsprechung

Am 25. Dezember 2026 im RIS nach der Norm ‚AWG OÖ 2009 §4a‘ beim Verwaltungsgerichtshof, Verfassungsgerichtshof und den Landesverwaltungsgerichten gesucht (Rechtssätze): 0 Treffer.

## Geltungsbeginn

§ 4a gilt seit dem 1. Jänner 2022; eine Fassung davor gibt es nicht (Abfrage zum 31. Dezember 2021: nichts gefunden). Alle Funktionen mit `stichtag`
(Tag der Veranstaltung) geben davor `none`.

## Befunde

* **Mehr als 300, nicht 300 (`schwelle_300`):** Die Mehrwegpflicht setzt mehr als 300 gleichzeitig mögliche Teilnehmende voraus; das Abfallkonzept mehr als 2 500 (`schwelle_2500`).
* **Getränke dürfen nicht in Karton ausgegeben werden (`getraenk_karton`):** Die Gleichstellung des Geschirrersatzes aus nachwachsenden Rohstoffen in Abs 2 betrifft nur Speisen; für Getränke gilt sie nur, wo Mehrweg aus Sicherheitsgründen verboten ist (Abs 3).
* **Abfallkonzept ohne Speisen und Getränke ist offen (`konzept_ohne_ausgabe_offen`):** Abs 4 wiederholt die Speisen- und Getränke-Voraussetzung des Abs 1 nicht, „ergänzend zu den im Abs. 1 vorgesehenen Verpflichtungen“ setzt sie aber nahe.

**Annahmen (Lesarten):** (1) Die Veranstaltung ist eine im Sinn des Oö. Veranstaltungssicherheitsgesetzes. (2) `personen` ist die Zahl, die gleichzeitig teilnehmen **können**, nicht die tatsächliche Besucherzahl.

## Nicht modelliert

Die Rückgabe der Mehrwegprodukte (§ 4a Abs 1 Schlusssatz) als eigene Anordnung, die Mitanwendung durch die Veranstaltungsbehörden (§ 4a Abs 5), die Gleichwertigkeit anderer abfallwirtschaftlicher Formen (§ 4a Abs 1 Z 3 und Abs 2) über den Geschirrersatz hinaus und die Frist der Vorlage des Abfallkonzepts.
-/

-- Modultabelle: § 4a Oö AWG 2009 (Veranstaltungen) | `mehrwegPflicht`, `konzeptPflicht`, `speiseGeschirrZulaessig`, `konzeptInhalt`

namespace AustrianLawLean.OoeAWG.Veranstaltung

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- § 4a gilt ab dem 1. Jänner 2022. -/
def fassungGilt (stichtag : Datum) : Bool :=
  Datum.le ⟨2022, 1, 1⟩ stichtag

/-- Die Tatsachen einer Veranstaltung, auf die § 4a abstellt. -/
structure Veranstaltung where
  /-- Werden Speisen oder Getränke ausgegeben? -/
  ausgabe : Bool
  /-- Wie viele Personen können gleichzeitig teilnehmen? -/
  personen : Nat
  /-- Findet sie in einer Anlage statt, für die nach § 10 AWG 2002 oder § 353 GewO 1994 ein Abfallwirtschaftskonzept zu erstellen ist? -/
  anlageMitKonzept : Bool

/-- § 4a Abs 1: Bezug und Ausgabe in Mehrweg sind Pflicht, wenn Speisen oder Getränke ausgegeben werden und mehr als 300 Personen teilnehmen können, soweit sich aus Abs 3 nichts anderes ergibt (das rechnen die Funktionen zur Zulässigkeit). -/
def mehrwegPflicht (stichtag : Datum) (v : Veranstaltung) : Option Bool :=
  if fassungGilt stichtag then some (v.ausgabe && decide (300 < v.personen)) else none

/-- § 4a Abs 4 Satz 1 und 2: Abfallkonzept bei mehr als 2 500 Personen, nicht in einer Anlage mit eigenem Konzept. Werden keine Speisen und Getränke
    ausgegeben, ist offen, ob Abs 4 trotzdem gilt. -/
def konzeptPflicht (stichtag : Datum) (v : Veranstaltung) : Option Wertung :=
  if !fassungGilt stichtag then none
  else if v.anlageMitKonzept || !decide (2500 < v.personen) then some .nein
  else some (if v.ausgabe then .ja else .offen)

/-- Womit Speisen und Getränke ausgegeben werden. -/
inductive Material where
  | mehrweg
  | nachwachsend
  | einwegSonst
  deriving DecidableEq, Repr

/-- § 4a Abs 1 Z 3, Abs 2, Abs 3: Speisen in Mehrweggeschirr oder in Geschirrersatz aus nachwachsenden Rohstoffen; verbieten Sicherheitsgründe Mehrweg, nur
    nachwachsende Rohstoffe. -/
def speiseGeschirrZulaessig (m : Material) (sicherheitsverbot : Bool) : Bool :=
  match m with
  | .mehrweg => !sicherheitsverbot
  | .nachwachsend => true
  | .einwegSonst => false

/-- § 4a Abs 1 Z 2 und Abs 3: Getränke nur in Mehrweggebinden; verbieten Sicherheitsgründe Mehrweg, in Gebinden aus nachwachsenden Rohstoffen. -/
def getraenkGebindeZulaessig (m : Material) (sicherheitsverbot : Bool) : Bool :=
  match m with
  | .mehrweg => !sicherheitsverbot
  | .nachwachsend => sicherheitsverbot
  | .einwegSonst => false

/-- § 4a Abs 1 Z 1: Getränke, die in Oberösterreich in Mehrweggebinden erhältlich sind, sind in Mehrweggebinden zu beziehen. -/
def bezugZulaessig (inOoeInMehrwegErhaeltlich inMehrwegBezogen : Bool) : Bool :=
  !inOoeInMehrwegErhaeltlich || inMehrwegBezogen

/-- § 4a Abs 4 Z 1 bis 4: der Inhalt des Abfallkonzepts. -/
structure Konzept where
  /-- Z 1: Art der Veranstaltung und abfallrelevante Abläufe. -/
  beschreibung : Bool
  /-- Z 1: Zahl der Personen, die teilnehmen können. -/
  personenzahl : Bool
  /-- Z 1: Findet die Veranstaltung im Freien statt? -/
  imFreien : Bool
  /-- Z 1: die für die Besucher öffentlich zugängliche Fläche. -/
  flaeche : Bool
  /-- Z 2: Art, Menge und Verbleib der erwarteten Abfälle. -/
  abfaelle : Bool
  /-- Z 3: Maßnahmen zur Vermeidung, Wiederverwendung, getrennten Sammlung und Behandlung. -/
  massnahmen : Bool
  /-- Z 4: organisatorische Vorkehrungen zur Einhaltung der Rechtsvorschriften. -/
  vorkehrungen : Bool

/-- § 4a Abs 4: Enthält das Konzept alles, was das Gesetz „jedenfalls“ verlangt? Bei Veranstaltungen im Freien genügt statt der Personenzahl die Fläche. -/
def konzeptInhalt (k : Konzept) : Bool :=
  k.beschreibung && (k.personenzahl || (k.imFreien && k.flaeche)) && k.abfaelle && k.massnahmen && k.vorkehrungen

/-! ## Grenzen und Sätze -/

/-- Bei 300 Personen keine Mehrwegpflicht, bei 301 schon; ohne Speisen und Getränke nie; vor 2022 nicht gerechnet. -/
theorem schwelle_300 :
    mehrwegPflicht ⟨2026, 6, 1⟩ ⟨true, 300, false⟩ = some false ∧
      mehrwegPflicht ⟨2026, 6, 1⟩ ⟨true, 301, false⟩ = some true ∧
      mehrwegPflicht ⟨2026, 6, 1⟩ ⟨false, 5000, false⟩ = some false ∧
      mehrwegPflicht ⟨2021, 12, 31⟩ ⟨true, 5000, false⟩ = none ∧
      mehrwegPflicht ⟨2022, 1, 1⟩ ⟨true, 5000, false⟩ = some true := by
  decide

/-- Bei 2 500 Personen kein Abfallkonzept, bei 2 501 schon; in einer Anlage mit eigenem Konzept nicht. -/
theorem schwelle_2500 :
    konzeptPflicht ⟨2026, 6, 1⟩ ⟨true, 2500, false⟩ = some .nein ∧
      konzeptPflicht ⟨2026, 6, 1⟩ ⟨true, 2501, false⟩ = some .ja ∧
      konzeptPflicht ⟨2026, 6, 1⟩ ⟨true, 9000, true⟩ = some .nein ∧
      konzeptPflicht ⟨2021, 12, 31⟩ ⟨true, 9000, false⟩ = none := by
  decide

theorem konzept_ohne_ausgabe_offen :
    konzeptPflicht ⟨2026, 6, 1⟩ ⟨false, 3000, false⟩ = some .offen := by
  decide

/-- Wer ein Abfallkonzept braucht (festgestellt), braucht auch Mehrweg: die Konzeptpflicht setzt im Modell die Mehrwegpflicht voraus. -/
theorem konzept_setzt_mehrweg (stichtag : Datum) (v : Veranstaltung) (h : konzeptPflicht stichtag v = some .ja) :
    mehrwegPflicht stichtag v = some true := by
  unfold konzeptPflicht at h
  unfold mehrwegPflicht
  split at h
  · cases h
  · split at h
    · cases h
    · rename_i h1 h2
      have hg : fassungGilt stichtag = true := by simpa using h1
      have hp : 2500 < v.personen := by
        rcases Nat.lt_or_ge 2500 v.personen with hlt | hge
        · exact hlt
        · exact absurd (by simp [Nat.not_lt.mpr hge]) h2
      have ha : v.ausgabe = true := by
        cases hv : v.ausgabe
        · rw [hv] at h; cases h
        · rfl
      have h3 : 300 < v.personen := by omega
      simp [hg, ha, h3]

example : mehrwegPflicht ⟨2026, 6, 1⟩ ⟨true, 2501, false⟩ = some true :=
  konzept_setzt_mehrweg _ _ (by decide)

/-- Getränke in Karton sind ohne Sicherheitsverbot unzulässig, Speisen in Karton zulässig. -/
theorem getraenk_karton :
    getraenkGebindeZulaessig .nachwachsend false = false ∧ speiseGeschirrZulaessig .nachwachsend false = true := by
  decide

/-- Unter Sicherheitsverbot bleibt nur das nachwachsende Material, für Speisen und Getränke. -/
theorem sicherheitsverbot_nur_nachwachsend (m : Material) :
    speiseGeschirrZulaessig m true = true ↔ m = .nachwachsend := by
  cases m <;> simp [speiseGeschirrZulaessig]

example : speiseGeschirrZulaessig .nachwachsend true = true := (sicherheitsverbot_nur_nachwachsend _).mpr rfl

theorem sicherheitsverbot_getraenk (m : Material) :
    getraenkGebindeZulaessig m true = true ↔ m = .nachwachsend := by
  cases m <;> simp [getraenkGebindeZulaessig]

example : getraenkGebindeZulaessig .mehrweg true = false := by decide
example : getraenkGebindeZulaessig .nachwachsend true = true := (sicherheitsverbot_getraenk _).mpr rfl

theorem bezug_grenzen :
    bezugZulaessig true false = false ∧ bezugZulaessig false false = true ∧ bezugZulaessig true true = true := by
  decide

/-- Im Freien ersetzt die Fläche die Personenzahl, in geschlossenen Räumen nicht. -/
theorem flaeche_nur_im_freien :
    konzeptInhalt ⟨true, false, true, true, true, true, true⟩ = true ∧
      konzeptInhalt ⟨true, false, false, true, true, true, true⟩ = false ∧
      konzeptInhalt ⟨true, true, false, false, true, true, true⟩ = true ∧
      konzeptInhalt ⟨true, true, false, false, false, true, true⟩ = false ∧
      konzeptInhalt ⟨true, true, false, false, true, false, true⟩ = false ∧
      konzeptInhalt ⟨true, true, false, false, true, true, false⟩ = false ∧
      konzeptInhalt ⟨false, true, false, false, true, true, true⟩ = false := by
  decide

end AustrianLawLean.OoeAWG.Veranstaltung
