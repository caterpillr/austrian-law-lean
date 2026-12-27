import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Salzburger Landesstraßengesetz 1972: Benützung, Beiträge und Privatstraßen (§§ 7, 8, 10, 28 und 40)

Fassung: RIS, Landesrecht Salzburg, Stichtag 27. Dezember 2026 (CC BY 4.0), Gesetzesnummer 10000206.
Geltende Dokumente: § 7 `LSB40002891` (seit 1. 10. 2001), § 8 `LSB12002270` (seit 12. 12. 1972), § 10 `LSB40002892` (seit 1. 10. 2001),
§ 28 `LSB40002898` (seit 1. 10. 2001), § 40 `LSB40029694` (seit 1. 8. 2025), § 47 `LSB40029695`.
Zitate (RIS, Landesrecht Salzburg, Gesetzesnummer 10000206):
* **§ 7 Abs 4:** „so hat die Unternehmung der Straßenverwaltung die Mehrkosten spätestens bei Beginn der Benutzung zu vergüten.“
* **§ 7 Abs 6 Satz 1:** „Dieser Beitrag ist nach dem Verhältnis des Erhaltungsaufwandes für die außergewöhnliche Abnutzung der Straße zu jenem für die gewöhnliche Abnutzung zu bemessen.“
* **§ 7 Abs 7:** „Die Verpflichtung zur Beitragsleistung entsteht mit der Vorschreibung durch die Straßenverwaltung, im Streitfalle mit der Rechtskraft der Entscheidung nach Abs. 8.“
* **§ 8 Abs 1 Satz 1:** „Jede Benutzung von Straßen und der dazugehörigen Anlagen für andere Zwecke als für Zwecke des Verkehrs sowie deren Änderung bedarf der Zustimmung der Straßenverwaltung, insoferne nicht die Zustimmung zu dieser Benutzung durch eine behördliche Bewilligung auf Grund eines Verfahrens, an dem die Straßenverwaltung als Partei beteiligt war, erworben wird.“
* **§ 8 Abs 1 Satz 2:** „Zustimmungen zur Straßenbenutzung, die sachlich einer bestimmten Liegenschaft zugute kommen, gehen bei einem Wechsel in der Person des Eigentümers dieser Liegenschaft auf den jeweiligen Eigentümer dieser Liegenschaft über.“
* **§ 10 Abs 2 Satz 1:** „Wenn durch die Herstellung von Ableitungsgräben die bestimmungsgemäße Benutzbarkeit eines Grundstückes wesentlich beeinträchtigt wird, gebührt seinem Eigentümer hiefür eine angemessene Entschädigung.“
* **§ 28 Abs 2 Satz 2:** „Zur Erhaltung der Gemeindestraßen II. Klasse haben die Anrainer und die übrigen Interessenten nach Maßgabe eines Beschlusses der Gemeindevertretung an die Gemeinde einen Beitrag bis zur Höhe jener Kosten zu leisten, die die Zufuhr des Bau- und Schottermaterials auf den Verwendungsplatz sowie die Durchführung der Straßenerhaltung mit diesem Material verursachen.“
* **§ 40 Abs 1:** „Eine Privatstraße dient dann dem öffentlichen Verkehr, wenn sie nicht durch äußere Kennzeichen (Abschrankungen, ausdrückliches Benützungsverbot usw.) diesen Verkehr ausschließt. Eine solche Ausschließung darf soweit nicht erfolgen, als a) die Privatstraße durch den Grundeigentümer für den allgemeinen Verkehr dauernd gewidmet wurde, b) die Privatstraße in zumindest zwanzigjähriger Übung auf Grund eines dringenden Verkehrsbedürfnisses allgemein und ungehindert benutzt wurde.“
* **§ 47 Abs 10 Satz 2:** „Auf zu diesem Zeitpunkt anhängige Verfahren ist § 40 in der bisherigen Fassung weiter anzuwenden.“

Keine Rechtsauskunft. Siehe README.

## Geltungsbeginn

§ 40 wird in der Fassung ab 1. 8. 2025 (LGBl. Nr. 78/2025) modelliert; `ausschlussUnzulaessig` sagt `none` für frühere Tage und für Verfahren,
die damals anhängig waren (§ 47 Abs 10). §§ 7, 8, 10 und 28 gelten in diesen Fassungen seit den oben genannten Tagen und werden ohne
Stichtagseingabe wiedergegeben. Die frühere Fassung des § 40 ist nicht gelesen.

## Lesarten

* **§ 40 Abs 1 Satz 1:** ‚äußere Kennzeichen‘ (Beispiele: Abschrankungen, Benützungsverbot) sind eine Tatsache des Aufrufers.
* **§ 40 Abs 1 lit b:** Die zwanzig Jahre werden bis zum Stichtag gerechnet (Jahrestag); ob sie vor der Kennzeichnung liegen müssen, sagt der
  Text nicht, daher nimmt das Modell den Tag, an dem die Übung endet, als Eingabe `bis`.
* **§ 40 Abs 1 letzter Satz:** Für Bringungsanlagen nach dem Güter- und Seilwegegesetz oder dem Forstgesetz gelten lit a und b nicht; dann ist
  die Ausschließung nicht an diesen Bedingungen gehindert.
* **§ 28 Abs 2:** Der Beitrag ist ‚bis zur Höhe‘ der genannten Kosten eine Obergrenze, kein fester Betrag.

## Nicht modelliert

* § 7 Abs 3: Aufteilung bei Kreuzungen ohne Vereinbarung nach Interessen, Verkehr und Breiten, ohne Gewichtung
* § 7 Abs 6: Pauschaltarife durch Verordnung (‚kann‘)
* § 7 Abs 8: Zuständigkeit und Auskunftsrechte im Streit
* § 8 Abs 2: Entfernung nicht bewilligter Anlagen auf Antrag (‚kann … verlangen‘)
* § 28 Abs 2: Aufteilung unter die Pflichtigen nach Interesse, ohne Schlüssel
* § 40 Abs 2: Verfahren über die Ausschließung, Antragsberechtigte
* § 47 Abs 1-4: Inkrafttreten anderer Bestimmungen und Übergang für Enteignungen und Grundeinlösen
* § 47 Abs 5-7: Übergang für Weggenossenschaften und Konkurrenzstraßen
* § 47 Abs 8: Inkrafttreten des § 44 Abs 1
* § 47 Abs 9: Inkrafttreten des § 6 Abs 3
* §§ 1 bis 6, 9, 11 (Schneezäune), 23, 24 und 41 bis 43.
-/

-- Modultabelle: §§ 7, 8, 10, 28, 40 Sbg. Landesstraßengesetz 1972 (Mehrkosten und Beiträge, Sondernutzung, Gräben, Privatstraßen) | `privatstrasse_nach_20_jahren`, `beitrag_entsteht_erst_mit_vorschreibung`

namespace AustrianLawLean.SbgStrG.Benuetzung

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-! ## § 8: Sondernutzung -/

/-- Ob eine nicht verkehrliche Benützung der Zustimmung der Straßenverwaltung bedarf. -/
inductive Zustimmungsbedarf where
  /-- Benützung zu Verkehrszwecken: § 8 verlangt keine Zustimmung. -/
  | verkehr
  /-- Die Zustimmung ist in einer behördlichen Bewilligung enthalten. -/
  | durchBewilligungErworben
  /-- Zustimmung der Straßenverwaltung erforderlich. -/
  | erforderlich
  deriving DecidableEq, Repr

/-- **§ 8 Abs 1 Satz 1**: `verwaltungWarPartei` heißt, dass die Straßenverwaltung am Bewilligungsverfahren als Partei beteiligt war. -/
def zustimmungsbedarf (fuerVerkehr behoerdlichBewilligt verwaltungWarPartei : Bool) : Zustimmungsbedarf :=
  if fuerVerkehr then .verkehr
  else if behoerdlichBewilligt && verwaltungWarPartei then .durchBewilligungErworben
  else .erforderlich

/-- **§ 8 Abs 1 Satz 2**: Geht die Zustimmung auf den neuen Eigentümer über? Ja, wenn sie sachlich einer bestimmten Liegenschaft zugute kommt;
    für andere Zustimmungen sagt der Satz nichts (`none`). -/
def gehtAufNeuenEigentuemer (liegenschaftsbezogen : Bool) : Option Bool := if liegenschaftsbezogen then some true else none

example : zustimmungsbedarf true false false = .verkehr ∧ zustimmungsbedarf false true true = .durchBewilligungErworben
    ∧ zustimmungsbedarf false true false = .erforderlich ∧ zustimmungsbedarf false false true = .erforderlich
    ∧ gehtAufNeuenEigentuemer true = some true ∧ gehtAufNeuenEigentuemer false = none := by decide

/-! ## § 7 Abs 4 bis 7: Beiträge von Unternehmen -/

/-- **§ 7 Abs 5**: Wann eine Unternehmung oder ein Bauherr auf Verlangen beitragen muss: die außergewöhnliche Abnützung liegt vor, wird von
    ihnen verursacht, es gibt keine besondere Vereinbarung, und die Straßenverwaltung verlangt den Beitrag. -/
def erhaltungsbeitragGeschuldet (aussergewoehnlicheAbnuetzung dadurchVerursacht : Wertung) (vereinbarung verlangt : Bool) : Wertung :=
  Wertung.und (Wertung.ofBool (!vereinbarung && verlangt)) (Wertung.und aussergewoehnlicheAbnuetzung dadurchVerursacht)

/-- **§ 7 Abs 7**: Ist die Verpflichtung zur Beitragsleistung schon entstanden? Ohne Streit mit der Vorschreibung, im Streit erst mit der
    Rechtskraft der Entscheidung. -/
def beitragEntstanden (vorgeschrieben strittig entscheidungRechtskraeftig : Bool) : Bool :=
  if strittig then entscheidungRechtskraeftig else vorgeschrieben

/-- **Im Streit entsteht die Pflicht erst mit der Rechtskraft, auch wenn schon vorgeschrieben wurde.** -/
theorem beitrag_entsteht_erst_mit_vorschreibung (r : Bool) : beitragEntstanden false false r = false ∧ beitragEntstanden true true false = false := by
  cases r <;> decide

/-- **§ 7 Abs 4**: Die Mehrkosten sind spätestens bei Beginn der Benützung zu vergüten (`gezahlt` und `beginn` als laufende Tage). -/
def mehrkostenRechtzeitig (gezahlt beginn : Nat) : Bool := decide (gezahlt ≤ beginn)

example : erhaltungsbeitragGeschuldet ja ja false true = ja ∧ erhaltungsbeitragGeschuldet ja ja true true = nein
    ∧ erhaltungsbeitragGeschuldet ja ja false false = nein ∧ erhaltungsbeitragGeschuldet ja offen false true = offen
    ∧ beitragEntstanden true false false = true ∧ beitragEntstanden true true true = true
    ∧ mehrkostenRechtzeitig 4 4 = true ∧ mehrkostenRechtzeitig 5 4 = false := by decide

/-! ## § 10 und § 28 Abs 2 -/

/-- **§ 10 Abs 1, 2 und 4**: Gebührt dem Eigentümer für Ableitungsgräben eine angemessene Entschädigung? Nur bei wesentlicher
    Beeinträchtigung der bestimmungsgemäßen Benützbarkeit; für die übrigen Duldungen des Abs 1 besteht kein Anspruch. Für Flächen, die
    Zwecken mit Enteignungsrecht nach anderen Gesetzen dienen, gilt Abs 1 nicht (`none`). -/
def grabenEntschaedigung (enteignungsrechtFlaeche : Bool) (wesentlichBeeintraechtigt : Wertung) : Option Wertung :=
  if enteignungsrechtFlaeche then none else some wesentlichBeeintraechtigt

/-- **§ 28 Abs 2 Satz 2**: Ein Beitrag von `betrag` Cent ist nicht höher als die Kosten für Zufuhr und Einbau des Materials. -/
def beitragZulaessig (betragCent materialKostenCent : Nat) : Bool := decide (betragCent ≤ materialKostenCent)

example : grabenEntschaedigung false ja = some ja ∧ grabenEntschaedigung true ja = none ∧ beitragZulaessig 100 100 = true
    ∧ beitragZulaessig 101 100 = false := by decide

/-! ## § 40 Abs 1: Privatstraßen, die dem öffentlichen Verkehr dienen -/

/-- Ab diesem Tag gilt die modellierte Fassung des § 40. -/
def geltung40 : Datum := ⟨2025, 8, 1⟩

/-- Die Angaben zu einer Privatstraße. -/
structure Privatstrasse where
  /-- Schließt ein äußeres Kennzeichen (Abschrankung, Benützungsverbot) den öffentlichen Verkehr aus? -/
  gesperrt : Bool
  /-- Bringungsanlage nach dem Güter- und Seilwegegesetz oder dem Forstgesetz. -/
  bringungsanlage : Bool
  /-- Vom Grundeigentümer für den allgemeinen Verkehr dauernd gewidmet. -/
  dauerndGewidmet : Bool
  /-- Beginn und Ende der allgemeinen und ungehinderten Benützung aus dringendem Verkehrsbedürfnis. -/
  uebung : Option (Datum × Datum)

/-- Hat die Übung mindestens zwanzig Jahre gedauert? -/
def zwanzigJahre : Option (Datum × Datum) → Bool
  | none => false
  | some (seit, bis) => !Datum.lt bis (seit.plusJahre 20)

/-- **§ 40 Abs 1 Satz 2**: Darf der öffentliche Verkehr nicht ausgeschlossen werden? Bei dauernder Widmung oder zwanzigjähriger Übung, außer
    bei Bringungsanlagen. `none` vor dem 1. 8. 2025 und für ein damals anhängiges Verfahren. -/
def ausschlussUnzulaessig (stichtag : Datum) (damalsAnhaengig : Bool) (s : Privatstrasse) : Option Bool :=
  if stichtag.lt geltung40 || damalsAnhaengig then none
  else some (!s.bringungsanlage && (s.dauerndGewidmet || zwanzigJahre s.uebung))

/-- **§ 40 Abs 1 Satz 1**: Dient die Privatstraße dem öffentlichen Verkehr? Ohne Kennzeichen ja. Mit Kennzeichen nur, soweit die Ausschließung
    unzulässig war; über Zulässigkeit und Umfang entscheidet die Behörde (Abs 2), das Modell sagt dann `offen`. -/
def dientOeffentlichemVerkehr (stichtag : Datum) (damalsAnhaengig : Bool) (s : Privatstrasse) : Option Wertung :=
  match ausschlussUnzulaessig stichtag damalsAnhaengig s with
  | none => none
  | some u => some (if !s.gesperrt then ja else if u then offen else nein)

/-- **Zwanzigjährige Übung sperrt die Ausschließung** (keine Bringungsanlage, ab der modellierten Fassung). -/
theorem privatstrasse_nach_20_jahren (d seit bis : Datum) (s : Privatstrasse) (hg : d.lt geltung40 = false)
    (hb : s.bringungsanlage = false) (hu : s.uebung = some (seit, bis)) (h : Datum.lt bis (seit.plusJahre 20) = false) :
    ausschlussUnzulaessig d false s = some true := by
  simp [ausschlussUnzulaessig, hg, hb, hu, zwanzigJahre, h]

/-- Eine gesperrte Zufahrt ohne Widmung, 19 Jahre benützt (Beispiel). -/
def beispiel : Privatstrasse :=
  { gesperrt := true, bringungsanlage := false, dauerndGewidmet := false, uebung := some (⟨2006, 8, 2⟩, ⟨2026, 8, 1⟩) }

example : ausschlussUnzulaessig ⟨2026, 8, 1⟩ false beispiel = some false
    ∧ ausschlussUnzulaessig ⟨2026, 8, 2⟩ false { beispiel with uebung := some (⟨2006, 8, 2⟩, ⟨2026, 8, 2⟩) } = some true
    ∧ ausschlussUnzulaessig ⟨2026, 8, 1⟩ false { beispiel with dauerndGewidmet := true } = some true
    ∧ ausschlussUnzulaessig ⟨2026, 8, 1⟩ false { beispiel with dauerndGewidmet := true, bringungsanlage := true } = some false
    ∧ ausschlussUnzulaessig ⟨2025, 7, 31⟩ false beispiel = none ∧ ausschlussUnzulaessig ⟨2026, 8, 1⟩ true beispiel = none
    ∧ dientOeffentlichemVerkehr ⟨2026, 8, 1⟩ false beispiel = some nein
    ∧ dientOeffentlichemVerkehr ⟨2026, 8, 1⟩ false { beispiel with gesperrt := false } = some ja
    ∧ dientOeffentlichemVerkehr ⟨2026, 8, 1⟩ false { beispiel with dauerndGewidmet := true } = some offen
    ∧ dientOeffentlichemVerkehr ⟨2025, 7, 31⟩ false beispiel = none := by decide +kernel
example : ausschlussUnzulaessig ⟨2026, 9, 1⟩ false { beispiel with uebung := some (⟨2000, 1, 1⟩, ⟨2026, 9, 1⟩) } = some true :=
  privatstrasse_nach_20_jahren _ ⟨2000, 1, 1⟩ ⟨2026, 9, 1⟩ _ (by decide) rfl rfl (by decide +kernel)

end AustrianLawLean.SbgStrG.Benuetzung
