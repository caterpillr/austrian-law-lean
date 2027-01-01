import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Salzburger Landesstraßengesetz 1972: Benützung, Beiträge und Privatstraßen (§§ 7, 8, 10, 28 und 40)

Fassung: RIS, Landesrecht Salzburg, Stichtag 27. Dezember 2026 (CC BY 4.0), Gesetzesnummer 10000206.
Geltende Dokumente: § 7 `LSB40002891` (seit 1. 10. 2001), § 8 `LSB12002270` (seit 12. 12. 1972), § 10 `LSB40002892` (seit 1. 10. 2001),
§ 28 `LSB40002898` (seit 1. 10. 2001), § 40 `LSB40029694` (seit 1. 8. 2025), § 47 `LSB40032332` (Abs 3 und 10 gleich geblieben).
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
Stichtagseingabe wiedergegeben. Die frühere Fassung des § 40 (`LSB40002911`, bis 31. 7. 2025) hat in Abs 1 Satz 1 und 2 samt lit a und b denselben Wortlaut; der Satz
über die Bringungsanlagen fehlt dort.

## Lesarten

* **§ 40 Abs 1 Satz 1:** ‚äußere Kennzeichen‘ (Beispiele: Abschrankungen, Benützungsverbot) sind eine Tatsache des Aufrufers.
* **§ 40 Abs 1 lit b:** Die zwanzig Jahre werden bis zum Stichtag gerechnet (Jahrestag); ob sie vor der Kennzeichnung liegen müssen, sagt der
  Text nicht, daher nimmt das Modell den Tag, an dem die Übung endet, als Eingabe `bis`.
* **§ 40 Abs 1 letzter Satz:** Für Bringungsanlagen nach § 3 Abs 1 Z 1 Güter- und Seilwegegesetz 1970 oder § 59 Abs 2 Forstgesetz 1975 gelten lit a und b nicht; dann ist
  die Ausschließung nicht an diesen Bedingungen gehindert.
* **§ 28 Abs 2:** Der Beitrag ist ‚bis zur Höhe‘ der genannten Kosten eine Obergrenze, kein fester Betrag. Gedeckelt sind Zufuhr des Materials und
  die Erhaltungsarbeit mit ihm, nicht der Preis des Materials.

## Spannungen

### Die durch Übung erworbene Öffentlichkeit kann wieder verloren gehen
**Art:** Analogie

**Wortlaut:** § 40 Abs 1: „Eine solche Ausschließung darf soweit nicht erfolgen, als“ (`LSB40029694`)

**Rechtsprechung:** VwGH 17. 5. 2004, 2003/06/0149 (ECLI:AT:VWGH:2004:2003060149.X03): »die Bestimmung des § 1488 ABGB analog heranzuziehen. Es kommt also darauf an, ob und inwieweit schon drei Jahre vor der Einleitung des Feststellungsverfahrens die Wegbenützung behindert worden ist.«

**Modell:** folgt der Rechtsprechung über die Wertung `verlorenDurchHinderung`; `spannung_verlust` zeigt den Unterschied.

## Rechtsprechung

Abfrage vom 27. 12. 2026 (nur Rechtssätze; die Zählung ist die des RIS): VwGH zu ‚LStG Slbg 1972‘ § 7: 11 Treffer, § 8: 1, § 10: 0,
§ 28: 2, § 32: 0, § 33: 0, § 40: 76 (die ersten zehn gelesen); Justiz zu allen sieben: 0. Die Treffer zu § 7 betreffen Abs 3 (nicht
modelliert) oder die Parteistellung, § 8 die Vertretung der Stadt Salzburg, § 28 ein Feststellungsverfahren. Zu § 40 (ergangen zur
Fassung vor LGBl. Nr. 78/2025, lit a und b wortgleich):

* VwGH 2017-11-22, Ro 2014/06/0080 (ECLI:AT:VWGH:2017:RO2014060080.J02): Benützung auf Grund von Servituten zählt nicht zur Übung.
  Die Eingabe `uebung` meint daher nur die allgemeine Benützung.
* VwGH 2004-05-17, 2003/06/0149 (ECLI:AT:VWGH:2004:2003060149.X03): Für Hinderungshandlungen nach Ablauf der zwanzig Jahre ist § 1488 ABGB
  analog heranzuziehen (tragend). Ra 2014/06/0038 (22. 11. 2017, Zurückweisungsbeschluss zum Vorarlberger Straßengesetz) bestätigt das am
  Rand. Das steht nicht im Wortlaut; das Modell führt es als Wertung `verlorenDurchHinderung`.
* VwGH 2009-11-17, 2009/06/0145 (ECLI:AT:VWGH:2009:2009060145.X04): Nur nachhaltige Handlungen sind taugliche Hinderungshandlungen; ein
  bloßer Wortwechsel oder ein kurzes Versperren genügt nicht.
* VwGH 2018-11-29, Ra 2017/06/0155 (ECLI:AT:VWGH:2018:RA2017060155.L03): Benützung und dringendes Verkehrsbedürfnis müssen beide
  vorliegen; die Eingabe `uebung` setzt beides voraus.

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

-- Modultabelle: §§ 7, 8, 10, 28, 40 Sbg. Landesstraßengesetz 1972 (Mehrkosten und Beiträge, Sondernutzung, Gräben, Privatstraßen) | `privatstrasse_nach_20_jahren`, `spannung_verlust`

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

/-- **§ 7 Abs 5**: Besteht nach diesem Absatz die Pflicht zum Beitrag? Außergewöhnliche Abnützung, von der Unternehmung oder dem Bauherrn
    verursacht, und Verlangen der Straßenverwaltung. Gibt es eine besondere Vereinbarung, richtet sich alles nach ihr (`none`). Entstanden ist
    die Pflicht erst nach Abs 7. -/
def erhaltungsbeitragGeschuldet (aussergewoehnlicheAbnuetzung dadurchVerursacht : Wertung) (vereinbarung verlangt : Bool) : Option Wertung :=
  if vereinbarung then none
  else some (Wertung.und (Wertung.ofBool verlangt) (Wertung.und aussergewoehnlicheAbnuetzung dadurchVerursacht))

/-- **§ 7 Abs 7**: Ist die Verpflichtung zur Beitragsleistung schon entstanden? Ohne Streit mit der Vorschreibung, im Streit erst mit der
    Rechtskraft der Entscheidung. -/
def beitragEntstanden (vorgeschrieben strittig pflichtRechtskraeftigFestgestellt : Bool) : Bool :=
  if strittig then pflichtRechtskraeftigFestgestellt else vorgeschrieben

/-- **Im Streit entsteht die Pflicht erst mit der Rechtskraft, auch wenn schon vorgeschrieben wurde** (entfaltet die Definition). -/
theorem beitrag_entsteht_erst_mit_vorschreibung (r : Bool) : beitragEntstanden false false r = false ∧ beitragEntstanden true true false = false := by
  cases r <;> decide

/-- **§ 7 Abs 4**: Die Mehrkosten sind spätestens bei Beginn der Benützung zu vergüten (`gezahlt` und `beginn` als laufende Tage). -/
def mehrkostenRechtzeitig (gezahlt beginn : Nat) : Bool := decide (gezahlt ≤ beginn)

example : erhaltungsbeitragGeschuldet ja ja false true = some ja ∧ erhaltungsbeitragGeschuldet ja ja true true = none
    ∧ erhaltungsbeitragGeschuldet ja ja false false = some nein ∧ erhaltungsbeitragGeschuldet ja offen false true = some offen
    ∧ beitragEntstanden true false false = true ∧ beitragEntstanden true true true = true
    ∧ mehrkostenRechtzeitig 4 4 = true ∧ mehrkostenRechtzeitig 5 4 = false := by decide

/-! ## § 10 und § 28 Abs 2 -/

/-- **§ 10 Abs 1, 2 und 4**: Gebührt dem Eigentümer für Ableitungsgräben eine angemessene Entschädigung? Nur bei wesentlicher
    Beeinträchtigung der bestimmungsgemäßen Benützbarkeit; für die übrigen Duldungen des Abs 1 besteht kein Anspruch. Für Flächen, die
    Zwecken mit Enteignungsrecht nach anderen Gesetzen dienen, gilt Abs 1 nicht (`none`). -/
def grabenEntschaedigung (enteignungsrechtFlaeche : Bool) (wesentlichBeeintraechtigt : Wertung) : Option Wertung :=
  if enteignungsrechtFlaeche then none else some wesentlichBeeintraechtigt

/-- **§ 28 Abs 2 Satz 2**: Darf ein Beitrag von `betragCent` (alle Beiträge zusammen) verlangt werden? Nur für Gemeindestraßen II. Klasse
    (sonst `none`), nur nach einem Beschluss der Gemeindevertretung und nur bis zu den Kosten für die Zufuhr des Materials und die Erhaltung
    mit ihm. Wer Anrainer oder Interessent ist, setzt die Funktion voraus. -/
def beitragImRahmen (zweiteKlasse beschluss : Bool) (betragCent zufuhrUndErhaltungCent : Nat) : Option Bool :=
  if !zweiteKlasse then none else some (beschluss && decide (betragCent ≤ zufuhrUndErhaltungCent))

example : grabenEntschaedigung false ja = some ja ∧ grabenEntschaedigung true ja = none ∧ beitragImRahmen true true 100 100 = some true
    ∧ beitragImRahmen true true 101 100 = some false ∧ beitragImRahmen true false 100 100 = some false
    ∧ beitragImRahmen false true 100 100 = none := by decide

/-! ## § 40 Abs 1: Privatstraßen, die dem öffentlichen Verkehr dienen -/

/-- Ab diesem Tag gilt die modellierte Fassung des § 40. -/
def geltung40 : Datum := ⟨2025, 8, 1⟩

/-- Die Angaben zu einer Privatstraße. -/
structure Privatstrasse where
  /-- Schließt ein äußeres Kennzeichen (Abschrankung, Benützungsverbot) den öffentlichen Verkehr aus? -/
  gesperrt : Bool
  /-- Bringungsanlage nach § 3 Abs 1 Z 1 Güter- und Seilwegegesetz 1970 oder § 59 Abs 2 Forstgesetz 1975. -/
  bringungsanlage : Bool
  /-- Vom Grundeigentümer für den allgemeinen Verkehr dauernd gewidmet. -/
  dauerndGewidmet : Bool
  /-- Beginn und Ende der allgemeinen und ungehinderten Benützung aus dringendem Verkehrsbedürfnis. -/
  uebung : Option (Datum × Datum)
  /-- Ist die durch Übung erworbene Öffentlichkeit nach den zwanzig Jahren wieder verloren gegangen (Hinderung und Zeitablauf analog
      § 1488 ABGB, VwGH 2003/06/0149)? Die Frist und die Hinderungshandlungen prüft das Modell nicht. -/
  verlorenDurchHinderung : Wertung

/-- Hat die Übung mindestens zwanzig Jahre gedauert? -/
def zwanzigJahre : Option (Datum × Datum) → Bool
  | none => false
  | some (seit, bis) => !Datum.lt bis (seit.plusJahre 20)

/-- **§ 40 Abs 1 Satz 2**: Darf der öffentliche Verkehr nicht ausgeschlossen werden? Bei dauernder Widmung, oder bei zwanzigjähriger Übung,
    soweit sie nicht wieder verloren ging (Analogie zu § 1488 ABGB nach der Rechtsprechung, nicht Wortlaut); nie bei Bringungsanlagen.
    `none` vor dem 1. 8. 2025, für ein damals anhängiges Verfahren und wenn die Übung erst nach dem Stichtag endet. -/
def ausschlussUnzulaessig (stichtag : Datum) (damalsAnhaengig : Bool) (s : Privatstrasse) : Option Wertung :=
  if stichtag.lt geltung40 || damalsAnhaengig || (s.uebung.any fun u => stichtag.lt u.2) then none
  else some (Wertung.und (Wertung.ofBool (!s.bringungsanlage))
    (Wertung.oder (Wertung.ofBool s.dauerndGewidmet)
      (Wertung.und (Wertung.ofBool (zwanzigJahre s.uebung)) (Wertung.nicht s.verlorenDurchHinderung))))

/-- **§ 40 Abs 1 Satz 1**: Dient die Privatstraße dem öffentlichen Verkehr? Ohne Kennzeichen ja. Mit Kennzeichen nein, wenn die Ausschließung
    erlaubt war; sonst entscheidet über Zulässigkeit und Umfang die Behörde (Abs 2), das Modell sagt dann `offen`. -/
def dientOeffentlichemVerkehr (stichtag : Datum) (damalsAnhaengig : Bool) (s : Privatstrasse) : Option Wertung :=
  match ausschlussUnzulaessig stichtag damalsAnhaengig s with
  | none => none
  | some u => some (if !s.gesperrt then ja else match u with | nein => nein | _ => offen)

/-- **Zwanzigjährige Übung sperrt die Ausschließung**, wenn sie nicht wieder verloren ging (keine Bringungsanlage, ab der modellierten
    Fassung). -/
theorem privatstrasse_nach_20_jahren (d seit bis : Datum) (s : Privatstrasse) (hg : d.lt geltung40 = false)
    (hb : s.bringungsanlage = false) (hu : s.uebung = some (seit, bis)) (h : Datum.lt bis (seit.plusJahre 20) = false) (hs : d.lt bis = false)
    (hv : s.verlorenDurchHinderung = nein) : ausschlussUnzulaessig d false s = some ja := by
  cases hd : s.dauerndGewidmet <;> simp [ausschlussUnzulaessig, hg, hb, hu, hs, zwanzigJahre, h, hv, hd, Wertung.ofBool, Wertung.und, Wertung.oder, Wertung.nicht]

/-- Eine gesperrte Zufahrt ohne Widmung, 19 Jahre benützt (Beispiel). -/
def beispiel : Privatstrasse :=
  { gesperrt := true, bringungsanlage := false, dauerndGewidmet := false, uebung := some (⟨2006, 8, 2⟩, ⟨2026, 8, 1⟩),
    verlorenDurchHinderung := nein }

example : ausschlussUnzulaessig ⟨2026, 8, 1⟩ false beispiel = some nein
    ∧ ausschlussUnzulaessig ⟨2026, 8, 2⟩ false { beispiel with uebung := some (⟨2006, 8, 2⟩, ⟨2026, 8, 2⟩) } = some ja
    ∧ ausschlussUnzulaessig ⟨2026, 8, 2⟩ false { beispiel with uebung := some (⟨2006, 8, 2⟩, ⟨2026, 8, 2⟩), verlorenDurchHinderung := offen } = some offen
    ∧ ausschlussUnzulaessig ⟨2026, 8, 1⟩ false { beispiel with dauerndGewidmet := true, verlorenDurchHinderung := ja } = some ja
    ∧ ausschlussUnzulaessig ⟨2026, 8, 1⟩ false { beispiel with dauerndGewidmet := true, bringungsanlage := true } = some nein
    ∧ ausschlussUnzulaessig ⟨2025, 8, 1⟩ false { beispiel with uebung := some (⟨2006, 8, 2⟩, ⟨2030, 1, 1⟩) } = none
    ∧ ausschlussUnzulaessig ⟨2025, 7, 31⟩ false beispiel = none ∧ ausschlussUnzulaessig ⟨2026, 8, 1⟩ true beispiel = none
    ∧ dientOeffentlichemVerkehr ⟨2026, 8, 1⟩ false beispiel = some nein
    ∧ dientOeffentlichemVerkehr ⟨2026, 8, 1⟩ false { beispiel with gesperrt := false } = some ja
    ∧ dientOeffentlichemVerkehr ⟨2026, 8, 1⟩ false { beispiel with dauerndGewidmet := true } = some offen
    ∧ dientOeffentlichemVerkehr ⟨2025, 7, 31⟩ false beispiel = none := by decide +kernel
example : ausschlussUnzulaessig ⟨2026, 9, 1⟩ false { beispiel with uebung := some (⟨2000, 1, 1⟩, ⟨2026, 9, 1⟩) } = some ja :=
  privatstrasse_nach_20_jahren _ ⟨2000, 1, 1⟩ ⟨2026, 9, 1⟩ _ (by decide) rfl rfl (by decide +kernel) (by decide +kernel) rfl

/-- **Der Unterschied zum Wortlaut**: Nach zwanzig Jahren Übung bliebe die Ausschließung nach dem Wortlaut gesperrt; mit dem Verlust nach der
    Rechtsprechung ist sie es nicht. -/
theorem spannung_verlust :
    ausschlussUnzulaessig ⟨2026, 9, 1⟩ false { beispiel with uebung := some (⟨2000, 1, 1⟩, ⟨2026, 9, 1⟩) } = some ja ∧
      ausschlussUnzulaessig ⟨2026, 9, 1⟩ false
        { beispiel with uebung := some (⟨2000, 1, 1⟩, ⟨2026, 9, 1⟩), verlorenDurchHinderung := ja } = some nein := by
  decide +kernel

end AustrianLawLean.SbgStrG.Benuetzung
