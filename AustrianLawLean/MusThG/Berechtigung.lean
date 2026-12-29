import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum

/-!
# Voraussetzungen der eigenverantwortlichen Berufsausübung der Musiktherapie (§ 12 Musiktherapiegesetz)

Fassung: RIS, geltende Fassung am 29. Dezember 2026. Musiktherapiegesetz (MusThG), Gesetzesnummer `20005868`.
Dokumentnummer von § 12: `NOR40261843` (in Kraft seit 1. 1. 2025); § 15 `NOR40261848`, § 16a `NOR40261859` (in Kraft seit 1. 1.
2025), § 36 `NOR40261855`; § 15a `NOR40261857`.

Zitate (am 29. Dezember 2026 gegen den RIS-Text gelesen):
* **§ 12 Abs 1:** „Zur eigenverantwortlichen Berufsausübung der Musiktherapie bedarf es des Nachweises der Erfüllung der
  nachfolgend angeführten allgemeinen und besonderen Voraussetzungen sowie der Eintragung in die Musiktherapeutenliste,
  erforderlichenfalls nach Anhörung von Sachverständigen.“
* **§ 12 Abs 2 (allgemeine Voraussetzungen):** „1. die Handlungsfähigkeit in allen Belangen im Hinblick auf die Berufsausübung,
  2. die zur verlässlichen Einhaltung der Berufspflichten erforderliche a) gesundheitliche (somatische und psychische) Eignung und
  b) Vertrauenswürdigkeit sowie 3. die für die Berufsausübung erforderlichen Kenntnisse der deutschen Sprache.“
* **§ 12 Abs 3 Z 1 (besondere Voraussetzung):** „die erfolgreiche Absolvierung der Ausbildung für die eigenverantwortliche
  Berufsausübung der Musiktherapie und die Ausstellung der diesbezüglichen Urkunde über die Verleihung des akademischen Grades“.
* **§ 12 Abs 3 Z 2 (gleichzuhaltender Ausbildungsnachweis):** „der Erwerb eines der Z 1 gleichzuhaltenden Ausbildungsnachweises“,
  mit den Fällen lit a (EWR-Qualifikationsnachweis nach § 14), lit b (nostrifizierter Studienabschluss) und lit c (Diplom einer
  postsekundären Einrichtung, anerkannt als gleichwertig).

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0. Keine Rechtsauskunft. Siehe README.

## Geltungsbeginn

§ 12 gilt in der Fassung seit 1. 1. 2025 (`NOR40261843`). Die Fassung 2018 bis 2024 (`NOR40205095`, am 2024-06-01 gelesen) nennt
dieselben vier allgemeinen Voraussetzungen und dieselben besonderen; nur die Gliederung und der Wortlaut der gesundheitlichen
Eignung und der Vertrauenswürdigkeit weichen ab („die zur Erfüllung der Berufspflichten erforderliche gesundheitliche Eignung“). `ausuebungW`
gibt für einen Stichtag vor dem 1. 7. 2018 `offen` zurück, weil die Fassung vor 2018 nicht gelesen ist. Die nach § 36 (Antrag bis zwei Jahre nach dem
Inkrafttreten am 1. 7. 2009) Eingetragenen sind weiter berechtigt (§ 36 Abs 3); für sie ersetzt die Eingabe `eingetragenNach36`
die besondere Voraussetzung.

## Rechtsprechung

Abgefragt am 29. Dezember 2026: `ris.py judikatur "MusThG §12"` bei Vwgh, je als Rechtssatz und als Entscheidungstext: 0 Treffer. Titelsuche „Musiktherapiegesetz“ bei Vwgh, Lvwg und Vfgh: kein Rechtssatz. Zu § 12 Abs 2 Z 2 lit b keine Entscheidung, die eine Lesart trägt oder widerlegt.

## Lesarten

* **Voraussetzungen und Eintragung:** § 12 Abs 1 nennt Voraussetzungen „sowie“ die Eintragung, mit „bedarf es“. Sie sind
  notwendig; „ja“ heißt nur, dass § 12 nicht im Weg steht.
* **Vertrauenswürdigkeit:** § 17 Abs 3 sagt, wann sie fehlt (gröbliche oder wiederholte Verletzung von Berufspflichten oder
  sonstiges verwerfliches Verhalten, gemessen an dem, was die hilfesuchende Bevölkerung erwarten darf). Das bleibt eine Wertung,
  die der Aufrufer setzt.
* **§ 36:** Die allgemeinen Voraussetzungen des § 12 Abs 2 prüft das Modell auch für nach § 36 Eingetragene (*Lesart*); fehlen
  ihnen nur die Sprachkenntnisse, die § 36 Abs 1 nicht verlangt, gibt es `offen`.
* **Ruhen (§ 16a):** Solange die Berechtigung ruht, darf nicht ausgeübt werden. § 16a gilt seit 1. 1. 2025; für frühere
  Stichtage gibt das Modell beim Ruhen `offen`.
* **Vorübergehend ohne Eintragung (§§ 15, 15a):** Dienstleister nach § 15 und Lehrpersonen nach § 15a Abs 1 (Lehre, Forschung,
  Fortbildung im Rahmen anerkannter Ausbildungseinrichtungen) brauchen keine Eintragung; ihre Bedingungen sind nicht modelliert
  (Eingabe `voruebergehend`, Ergebnis `offen`).
* **Fortbildung nach § 36 Abs 5:** Wer nach § 36 Abs 1 Z 7 eingetragen ist und die besondere Fortbildung ungerechtfertigt
  nicht erfüllt, verliert eine Voraussetzung (Eingabe `fortbildungVersaeumt`, nur mit `eingetragenNach36` und `nachZ7` wirksam).
* **Entziehung (§ 17):** Fällt nach der Eintragung eine Voraussetzung weg, ist die Berechtigung bescheidmäßig zu entziehen
  (Abs 1, 4 und 8). Das Modell sagt schon vor dem Bescheid `nein` (*Lesart*: § 12 ist dann nicht erfüllt).

## Befunde

* **Ohne Eintragung kein „ja“ (`ohne_eintragung_nein_mt`).**
* **Ruhen schlägt ab 1. 1. 2025 alles (`ruhen_schliesst_aus`).**

## Nicht modelliert

* @nicht-modelliert 20005868/p12/abs2/z2/lita: gesundheitliche (somatische und psychische) Eignung nur als Eingabe, keine Prüfung.
* @nicht-modelliert 20005868/p12/abs3/z2/litb: die Fälle der nostrifizierten Studienabschlüsse und der Gleichwertigkeit einer
  postsekundären Ausbildung (nur als Eingabe gleichgehalten).
* @nicht-modelliert 20005868/p14: EWR-Anerkennung, Anpassungslehrgang und Eignungsprüfung (Verfahren, nicht Voraussetzung im Modell).
* @nicht-modelliert 20005868/p13: die mitverantwortliche Berufsausübung (eigene Voraussetzungen, eigener Abschnitt).
* @nicht-modelliert 20005868/p35: Verwaltungsübertretungen (Geldstrafen bis 4 000, 25 000 und 2 500 Euro; Verjährungsfrist nach
  § 35 Abs 5 ein Jahr).
* @nicht-modelliert 20005868/p16a/abs2: Verzicht und sein Wirksamwerden mit Eintreffen der Meldung: ob die Berechtigung am
  Stichtag ruht, ist die Eingabe `ruht`.
* @nicht-modelliert 20005868/p16a/abs3: Wiederausübung nach Rücknahme oder Ablauf des Verzichts: ebenfalls in der Eingabe `ruht`.
* @nicht-modelliert 20005868/p36: Voraussetzungen der damaligen Eintragung (nur ihr Ergebnis als Eingabe).
* @nicht-modelliert 20005868/p15: Bedingungen des freien Dienstleistungsverkehrs.
* @nicht-modelliert 20005868/p15a/abs1: Voraussetzungen der Lehrtätigkeit (Sitz im Ausland, anerkannte Ausbildungseinrichtung):
  nur über die Eingabe `voruebergehend` (`offen`).
* @nicht-modelliert 20005868/p15a/abs2: Meldepflicht der Ausbildungseinrichtung eine Woche vor Aufnahme der Tätigkeit.
* @nicht-modelliert 20005868/p17: Entziehung der Berufsberechtigung (Verfahren).

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: §§ 12, 16a und 36 Abs 3 Musiktherapiegesetz | `ohne_eintragung_nein_mt`, `ruhen_schliesst_aus`

open AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.Grundlagen

namespace AustrianLawLean.MusThG.Berechtigung

/-- Die Tatsachen und Wertungen der §§ 12 und 36, ohne Voreinstellung. -/
structure Person where
  /-- § 12 Abs 2 Z 1: Handlungsfähigkeit in allen Belangen. -/
  handlungsfaehig : Bool
  /-- § 12 Abs 2 Z 2 lit a: gesundheitliche (somatische und psychische) Eignung. -/
  gesundheitlichGeeignet : Bool
  /-- § 12 Abs 2 Z 3: Kenntnisse der deutschen Sprache. -/
  sprachkenntnisse : Bool
  /-- § 12 Abs 2 Z 2 lit b: Vertrauenswürdigkeit. -/
  vertrauenswuerdig : Wertung
  /-- § 12 Abs 3 Z 1: erfolgreiche Ausbildung und Urkunde über den akademischen Grad. -/
  ausbildungAbgeschlossen : Bool
  /-- § 12 Abs 3 Z 2: gleichzuhaltender Ausbildungsnachweis (lit a bis c). -/
  gleichgehalten : Bool
  /-- § 36 Abs 1 und 3: auf Antrag nach der Übergangsbestimmung eingetragen. -/
  eingetragenNach36 : Bool
  /-- § 12 Abs 1: Eintragung in die Musiktherapeutenliste. -/
  eingetragen : Bool
  /-- Die Eintragung nach § 36 erfolgte nach Abs 1 Z 7 (nur dafür gilt die Fortbildungspflicht des Abs 5). -/
  nachZ7 : Bool
  /-- § 36 Abs 5: besondere Fortbildung ungerechtfertigt nicht erfüllt (nur nach § 36 Abs 1 Z 7 Eingetragene). -/
  fortbildungVersaeumt : Bool

/-- § 12 Abs 3, für nach § 36 Eingetragene ersetzt. -/
def besondere (p : Person) : Bool := p.ausbildungAbgeschlossen || p.gleichgehalten || (p.eingetragenNach36 && p.eingetragen)

/-- § 12 Abs 2 Z 3; § 36 Abs 1 verlangt sie nicht (Lesart, `offen`). -/
def spracheW (p : Person) : Wertung :=
  if p.sprachkenntnisse then ja else if p.eingetragenNach36 then offen else nein

/-- @key 20005868/p12/abs1
@key 20005868/p12/abs2/z1
@key 20005868/p12/abs2/z2/litb
@key 20005868/p12/abs2/z3
@key 20005868/p12/abs3/z1
@key 20005868/p12/abs3/z2/lita
@key 20005868/p12/abs3/z2/litc

§ 12 Abs 1 bis 3. -/
def voraussetzungenW (p : Person) : Wertung :=
  und (ofBool p.handlungsfaehig)
    (und (ofBool p.gesundheitlichGeeignet)
      (und (spracheW p)
        (und p.vertrauenswuerdig
          (ofBool (besondere p && p.eingetragen && !(p.eingetragenNach36 && p.nachZ7 && p.fortbildungVersaeumt))))))

/-- Inkrafttreten der gelesenen Vorfassung des § 12 (`NOR40205095`, 1. 7. 2018; die heutige seit 1. 1. 2025). -/
def fassungAb : Datum := ⟨2018, 7, 1⟩

/-- Inkrafttreten des § 16a (`NOR40261859`). -/
def ruhenAb : Datum := ⟨2025, 1, 1⟩

/-- @key 20005868/p16a/abs1

Darf am `stichtag` eigenverantwortlich ausgeübt werden, soweit §§ 12, 15, 15a und 16a es betreffen. -/
def ausuebungW (stichtag : Datum) (ruht voruebergehend : Bool) (p : Person) : Wertung :=
  if Datum.le fassungAb stichtag then
    if ruht then (if Datum.le ruhenAb stichtag then nein else offen) else if voruebergehend then offen else voraussetzungenW p
  else offen

/-- Muster: alles erfüllt, Ausbildung abgeschlossen, eingetragen. -/
def musterErfuellt : Person :=
  { handlungsfaehig := true, gesundheitlichGeeignet := true, sprachkenntnisse := true, vertrauenswuerdig := ja,
    ausbildungAbgeschlossen := true, gleichgehalten := false, eingetragenNach36 := false, eingetragen := true,
    nachZ7 := false, fortbildungVersaeumt := false }

example : voraussetzungenW musterErfuellt = ja := by decide
example : voraussetzungenW { musterErfuellt with vertrauenswuerdig := offen } = offen := by decide
example : voraussetzungenW { musterErfuellt with ausbildungAbgeschlossen := false } = nein ∧
    voraussetzungenW { musterErfuellt with ausbildungAbgeschlossen := false, gleichgehalten := true } = ja ∧
    voraussetzungenW { musterErfuellt with ausbildungAbgeschlossen := false, eingetragenNach36 := true } = ja ∧
    voraussetzungenW { musterErfuellt with sprachkenntnisse := false } = nein ∧
    voraussetzungenW { musterErfuellt with sprachkenntnisse := false, eingetragenNach36 := true } = offen := by decide
example : voraussetzungenW { musterErfuellt with eingetragenNach36 := true, nachZ7 := true, fortbildungVersaeumt := true } = nein ∧
    voraussetzungenW { musterErfuellt with eingetragenNach36 := true, fortbildungVersaeumt := true } = ja ∧
    voraussetzungenW { musterErfuellt with fortbildungVersaeumt := true } = ja := by decide
example : ausuebungW ⟨2018, 6, 30⟩ false false musterErfuellt = offen ∧
    ausuebungW ⟨2018, 7, 1⟩ false false musterErfuellt = ja ∧
    ausuebungW ⟨2024, 12, 31⟩ true false musterErfuellt = offen ∧
    ausuebungW ⟨2025, 1, 1⟩ true false musterErfuellt = nein ∧
    ausuebungW ⟨2026, 12, 29⟩ false true { musterErfuellt with eingetragen := false } = offen := by decide

/-- Ausgewiesen (folgt aus der Definition). Ohne Eintragung ist § 12 nicht erfüllt, bei jeder Vertrauenswürdigkeit. -/
theorem ohne_eintragung_nein_mt (p : Person) (h : p.eingetragen = false) : voraussetzungenW p = nein := by
  cases hf : p.handlungsfaehig <;> cases hg : p.gesundheitlichGeeignet <;>
    cases hs : spracheW p <;> cases hv : p.vertrauenswuerdig <;>
    simp [voraussetzungenW, und, ofBool, h, hf, hg, hs, hv]

example : voraussetzungenW { musterErfuellt with vertrauenswuerdig := offen, eingetragen := false } = nein :=
  ohne_eintragung_nein_mt _ rfl

/-- Ausgewiesen (folgt aus der Definition). Ruhende Berechtigung ab 1. 1. 2025: nie ausüben, gleich welche Voraussetzungen vorliegen. -/
theorem ruhen_schliesst_aus (d : Datum) (l : Bool) (p : Person) (h : Datum.le fassungAb d = true)
    (h2 : Datum.le ruhenAb d = true) : ausuebungW d true l p = nein := by
  simp [ausuebungW, h, h2]

example : ausuebungW ⟨2026, 12, 29⟩ true true musterErfuellt = nein := ruhen_schliesst_aus _ _ _ (by decide) (by decide)

end AustrianLawLean.MusThG.Berechtigung
