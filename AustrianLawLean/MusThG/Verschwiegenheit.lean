import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum

/-!
# Verschwiegenheit und Anzeigepflicht in der Musiktherapie (§ 32 Musiktherapiegesetz)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Gesetzesnummer `20005868`, § 32 (`NOR40261854`), in Kraft seit 1. Jänner 2025.

Die Vorfassung (Dokument NOR40261760, Fassung am 31. Dezember 2024) verlangt in Abs 5 Z 1 die volljährige handlungs- oder entscheidungsfähige Person; sie ist nicht modelliert.
Funktionen mit Datum antworten für frühere Tage `offen`.

Zitate (wörtlich, RIS, CC BY 4.0):
* **§ 32 Abs 2:** „ist als höchstpersönliches Recht nur durch die (den) entscheidungsfähige(n) Patientin (Patienten) zulässig.“
* **§ 32 Abs 3 Schlussteil:** „nachkommen.“
* **§ 32 Abs 5 Z 1:** „sofern keine unmittelbare Gefahr für diese/diesen oder eine andere Person besteht“
* **§ 32 Abs 6:** „Weiters kann in Fällen des Abs. 4 Z 2 die Anzeige unterbleiben, wenn sich der Verdacht gegen einen Angehörigen (§ 72 StGB)
  richtet, sofern dies das Wohl des Kindes oder Jugendlichen erfordert und eine Mitteilung an die Kinder- und Jugendhilfeträger und
  gegebenenfalls eine Einbeziehung einer Kinderschutzeinrichtung an einer Krankenanstalt erfolgt.“

## Rechtsprechung

Zu § 32 ist nichts gesondert abgefragt. Die Titelsuche „Musiktherapiegesetz“ bei Vwgh, Lvwg und Vfgh ergab am 29. Dezember 2026
keinen Rechtssatz (siehe `AustrianLawLean.MusThG.Pflichten`).

## Lesarten

* **Die Ausnahmen (§ 32 Abs 3):** „soweit“ begrenzt die Befreiung auf das, was die Anzeige oder Mitteilung braucht. Ob eine Angabe
  dafür nötig ist, ist eine Eingabe.
* **Abs 6 nur für Abs 4 Z 2:** Liegt daneben ein Verdacht nach Z 1 oder Z 3 vor, bleibt die Anzeigepflicht bestehen (Abs 6 nennt nur
  die Fälle der Z 2).
* **Nein heißt nur § 32:** `verschwiegenheitEntfaellt` sagt nicht, dass keine andere Vorschrift die Weitergabe deckt.

## Befunde

* **Nur die behandelte Person kann entbinden (`entbindung_nur_patient`).**

## Annahmen

* Die Wertungen (begründeter Verdacht, Strafbarkeit, ausdrücklicher Wille, unmittelbare Gefahr, Vertrauensverhältnis, Kindeswohl,
  Einbeziehung einer Kinderschutzeinrichtung, Entscheidungsfähigkeit) sind Eingaben ohne Vorgabe.

## Nicht modelliert

* § 37 B-KJHG 2013 (Mitteilungspflicht an die Kinder- und Jugendhilfe): Ob sie besteht, ist eine Eingabe.
-/

-- Modultabelle: § 32 Musiktherapiegesetz (Verschwiegenheit, Entbindung, Anzeigepflicht) | `entbindung_nur_patient`, `anzeigepflicht_gegen_willen_mit_gefahr`

set_option autoImplicit false

open AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.Grundlagen

namespace AustrianLawLean.MusThG.Verschwiegenheit

/-- Inkrafttreten der heutigen Fassung des § 32. -/
def fassungAb : Datum := ⟨2025, 1, 1⟩

/-- Wer im Beruf oder in der praktischen Ausbildung mit Geheimnissen zu tun hat. -/
inductive Rolle where
  /-- Musiktherapeutin oder Musiktherapeut. -/
  | therapeut
  /-- Hilfsperson. -/
  | hilfsperson
  /-- Studierende der Musiktherapie. -/
  | studierende
  /-- Jemand anderer. -/
  | andere
  deriving DecidableEq

/-- @key 20005868/p32/abs1

§ 32 Abs 1: ob die Person über ein Geheimnis schweigen muss, das ihr in Ausübung des Berufs oder der praktischen Ausbildung anvertraut
oder bekannt geworden ist. `false` heißt nur, dass § 32 Abs 1 nicht greift. -/
def verschwiegenheitspflichtig (r : Rolle) (ausBerufOderAusbildung : Bool) : Bool :=
  ausBerufOderAusbildung && r != .andere

/-- @key 20005868/p32/abs2

§ 32 Abs 2: ob eine Entbindung wirkt. Nur die behandelte Person selbst, und nur entscheidungsfähig. -/
def entbindungWirksam (vonDerBehandeltenPersonSelbst : Bool) (entscheidungsfaehig : Wertung) : Wertung :=
  und (ofBool vonDerBehandeltenPersonSelbst) entscheidungsfaehig

/-- Der Sachverhalt, der eine Anzeige auslösen kann (§ 32 Abs 4). -/
structure Verdacht where
  /-- Der Verdacht ergibt sich in Ausübung der beruflichen Tätigkeit. -/
  inAusuebung : Bool
  /-- Der Verdacht ist begründet. -/
  begruendet : Wertung
  /-- Er betrifft eine gerichtlich strafbare Handlung. -/
  strafbareHandlung : Wertung
  /-- Z 1: Tod, schwere Körperverletzung oder Vergewaltigung wurde herbeigeführt. -/
  todSchwereVerletzungVergewaltigung : Bool
  /-- Z 2: Kinder oder Jugendliche werden oder wurden misshandelt, gequält, vernachlässigt oder sexuell missbraucht. -/
  kindBetroffen : Bool
  /-- Z 3: dasselbe an nicht handlungs- oder entscheidungsfähigen oder wehrlosen Volljährigen. -/
  wehrloserVolljaehriger : Bool

/-- @key 20005868/p32/abs4

§ 32 Abs 4: ob der Sachverhalt eine Anzeigepflicht auslöst, ohne die Ausnahmen der Abs 5 und 6. -/
def anzeigeTatbestand (v : Verdacht) : Wertung :=
  und (ofBool (v.inAusuebung && (v.todSchwereVerletzungVergewaltigung || v.kindBetroffen || v.wehrloserVolljaehriger)))
    (und v.begruendet v.strafbareHandlung)

/-- Die Tatsachen und Wertungen für die Ausnahmen nach § 32 Abs 5 und 6. -/
structure Ausnahmen where
  /-- Die Anzeige widerspräche dem ausdrücklichen Willen der entscheidungsfähigen behandelten Person. -/
  widersprichtWillen : Wertung
  /-- Es besteht eine unmittelbare Gefahr für sie oder eine andere Person. -/
  unmittelbareGefahr : Wertung
  /-- Die Anzeige würde im Einzelfall die Tätigkeit beeinträchtigen, die ein Vertrauensverhältnis braucht. -/
  vertrauensverhaeltnisBeeintraechtigt : Wertung
  /-- Tätigkeit im Dienstverhältnis. -/
  imDienstverhaeltnis : Bool
  /-- Entsprechende Meldung an den Dienstgeber erstattet. -/
  meldungAnDienstgeber : Bool
  /-- Der Dienstgeber hat die Anzeige erstattet. -/
  dienstgeberHatAngezeigt : Bool
  /-- Der Verdacht richtet sich gegen einen Angehörigen (§ 72 StGB). -/
  verdachtGegenAngehoerigen : Bool
  /-- Das Wohl des Kindes oder Jugendlichen erfordert, die Anzeige zu unterlassen. -/
  kindeswohlErfordert : Wertung
  /-- Die Mitteilung an die Kinder- und Jugendhilfeträger erfolgt. -/
  mitteilungAnJugendhilfe : Bool
  /-- Eine Kinderschutzeinrichtung an einer Krankenanstalt ist einbezogen, oder das ist nicht erforderlich. -/
  kinderschutzSoweitNoetig : Wertung

/-- @key 20005868/p32/abs5

§ 32 Abs 5: ob eine der drei Ausnahmen greift. Z 1 entfällt bei unmittelbarer Gefahr. -/
def ausnahmeAbs5 (a : Ausnahmen) : Wertung :=
  oder (und a.widersprichtWillen (nicht a.unmittelbareGefahr))
    (oder a.vertrauensverhaeltnisBeeintraechtigt
      (ofBool (a.imDienstverhaeltnis && a.meldungAnDienstgeber && a.dienstgeberHatAngezeigt)))

/-- @key 20005868/p32/abs6

§ 32 Abs 6: ob die Anzeige unterbleiben kann, weil es allein um Kinder oder Jugendliche geht (Abs 4 Z 2). -/
def ausnahmeAbs6 (v : Verdacht) (a : Ausnahmen) : Wertung :=
  und (ofBool (v.kindBetroffen && !v.todSchwereVerletzungVergewaltigung && !v.wehrloserVolljaehriger && a.verdachtGegenAngehoerigen))
    (und a.kindeswohlErfordert (und (ofBool a.mitteilungAnJugendhilfe) a.kinderschutzSoweitNoetig))

/-- § 32 Abs 4 bis 6: ob am `tag` eine Pflicht zur Anzeige an die Kriminalpolizei oder die Staatsanwaltschaft besteht. `nein` heißt
nur, dass § 32 sie nicht verlangt. Vor dem 1. 1. 2025 `offen`. -/
def anzeigepflicht (tag : Datum) (v : Verdacht) (a : Ausnahmen) : Wertung :=
  if Datum.le fassungAb tag then
    und (anzeigeTatbestand v) (und (nicht (ausnahmeAbs5 a)) (nicht (ausnahmeAbs6 v a)))
  else offen

/-- @key 20005868/p32/abs3

§ 32 Abs 3: ob die Verschwiegenheit für eine Angabe entfällt. `soweitNoetig`: die Angabe ist für die Erfüllung nötig. Neben Abs 3
steht die Entbindung nach Abs 2. -/
def verschwiegenheitEntfaellt (entbindung anzeigepflichtig mitteilungspflichtJugendhilfe : Wertung) (soweitNoetig : Bool) : Wertung :=
  oder entbindung (und (oder anzeigepflichtig mitteilungspflichtJugendhilfe) (ofBool soweitNoetig))

/-! ## Beispiele und Sätze -/

/-- Muster: begründeter Verdacht in Ausübung, strafbare Handlung, Vergewaltigung. -/
def musterVerdacht : Verdacht := ⟨true, ja, ja, true, false, false⟩

/-- Muster ohne jede Ausnahme. Die Angaben zu Abs 6 wirken nur gemeinsam; einzeln geändert bleibt das Ergebnis gleich. -/
def keineAusnahme : Ausnahmen := ⟨nein, nein, nein, false, false, false, false, nein, false, nein⟩

/-- Muster: nur Kinder betroffen. -/
def musterKind : Verdacht := ⟨true, ja, ja, false, true, false⟩

/-- Wer nicht die behandelte Person selbst ist, kann nicht entbinden. -/
theorem entbindung_nur_patient (e : Wertung) : entbindungWirksam false e = nein := by
  cases e <;> rfl

/-- Der Wille der behandelten Person wirkt nicht, wenn eine unmittelbare Gefahr besteht. -/
theorem anzeigepflicht_gegen_willen_mit_gefahr :
    anzeigepflicht ⟨2027, 1, 1⟩ musterVerdacht { keineAusnahme with widersprichtWillen := ja, unmittelbareGefahr := ja } = ja ∧
    anzeigepflicht ⟨2027, 1, 1⟩ musterVerdacht { keineAusnahme with widersprichtWillen := ja } = nein ∧
    anzeigepflicht ⟨2027, 1, 1⟩ musterVerdacht { keineAusnahme with widersprichtWillen := ja, unmittelbareGefahr := offen } = offen := by
  decide

example : verschwiegenheitspflichtig .therapeut true = true ∧ verschwiegenheitspflichtig .hilfsperson true = true ∧
    verschwiegenheitspflichtig .studierende true = true ∧ verschwiegenheitspflichtig .andere true = false ∧
    verschwiegenheitspflichtig .therapeut false = false := by decide
example : entbindungWirksam true ja = ja ∧ entbindungWirksam true offen = offen ∧ entbindungWirksam true nein = nein := by decide
example : anzeigeTatbestand musterVerdacht = ja ∧ anzeigeTatbestand musterKind = ja ∧
    anzeigeTatbestand ⟨true, ja, ja, false, false, true⟩ = ja ∧ anzeigeTatbestand ⟨true, ja, ja, false, false, false⟩ = nein ∧
    anzeigeTatbestand ⟨false, ja, ja, true, false, false⟩ = nein ∧ anzeigeTatbestand ⟨true, offen, ja, true, false, false⟩ = offen ∧
    anzeigeTatbestand ⟨true, ja, offen, true, false, false⟩ = offen := by decide
example : ausnahmeAbs5 keineAusnahme = nein ∧ ausnahmeAbs5 { keineAusnahme with vertrauensverhaeltnisBeeintraechtigt := ja } = ja ∧
    ausnahmeAbs5 { keineAusnahme with imDienstverhaeltnis := true, meldungAnDienstgeber := true, dienstgeberHatAngezeigt := true } = ja ∧
    ausnahmeAbs5 { keineAusnahme with imDienstverhaeltnis := true, meldungAnDienstgeber := true } = nein ∧
    ausnahmeAbs5 { keineAusnahme with imDienstverhaeltnis := true, dienstgeberHatAngezeigt := true } = nein ∧
    ausnahmeAbs5 { keineAusnahme with meldungAnDienstgeber := true, dienstgeberHatAngezeigt := true } = nein := by decide

/-- Muster: Verdacht gegen Angehörige, Kindeswohl, Mitteilung, Einbeziehung erledigt. -/
def kindAngehoeriger : Ausnahmen :=
  { keineAusnahme with verdachtGegenAngehoerigen := true, kindeswohlErfordert := ja, mitteilungAnJugendhilfe := true,
                       kinderschutzSoweitNoetig := ja }

example : anzeigepflicht ⟨2027, 1, 1⟩ musterKind kindAngehoeriger = nein ∧
    anzeigepflicht ⟨2027, 1, 1⟩ musterKind { kindAngehoeriger with mitteilungAnJugendhilfe := false } = ja ∧
    anzeigepflicht ⟨2027, 1, 1⟩ musterKind { kindAngehoeriger with kindeswohlErfordert := offen } = offen ∧
    anzeigepflicht ⟨2027, 1, 1⟩ musterKind { kindAngehoeriger with kinderschutzSoweitNoetig := nein } = ja ∧
    anzeigepflicht ⟨2027, 1, 1⟩ musterKind { kindAngehoeriger with verdachtGegenAngehoerigen := false } = ja ∧
    anzeigepflicht ⟨2027, 1, 1⟩ { musterKind with todSchwereVerletzungVergewaltigung := true } kindAngehoeriger = ja ∧
    anzeigepflicht ⟨2027, 1, 1⟩ { musterKind with wehrloserVolljaehriger := true } kindAngehoeriger = ja ∧
    anzeigepflicht ⟨2024, 12, 31⟩ musterKind keineAusnahme = offen ∧
    anzeigepflicht ⟨2025, 1, 1⟩ musterKind keineAusnahme = ja := by decide
example : verschwiegenheitEntfaellt ja nein nein false = ja ∧ verschwiegenheitEntfaellt nein ja nein true = ja ∧
    verschwiegenheitEntfaellt nein nein ja true = ja ∧ verschwiegenheitEntfaellt nein ja ja false = nein ∧
    verschwiegenheitEntfaellt nein nein nein true = nein ∧ verschwiegenheitEntfaellt offen nein nein true = offen := by decide

end AustrianLawLean.MusThG.Verschwiegenheit
