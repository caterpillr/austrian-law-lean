import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Fideikommissangelegenheiten (§ 116 JN)

Fassung: RIS, geltende Fassung vom 23. Dezember 2026, CC BY 4.0, JN (Gesetzesnummer `10001697`): § 116 (`NOR12020913`).

Verwandt: Gesetz über das Erlöschen der Familienfideikommisse und sonstiger gebundener Vermögen (Gesetzesnummer `10001873`), § 1.

Zitate:
* **§ 116 JN:**
  * § 116 Abs 1 Satz 1: „Bei Verhandlungen in nichtstreitigen Fideicommiss-Angelegenheiten einschließlich der Abhandlung des Fideicommissvermögens bei Todesfällen der Besitzer, der Erklärung über die erfolgte Löschung des Fideicommisses und der Bewilligung zu dessen Auflösung hat, soferne nicht in den genehmigten Fideicommissstatuten bezüglich der einzelnen Fideicommisse eine andere Fideicommissinstanz bestimmt ist, dasjenige Landesgericht einzuschreiten, vor welchem der Stifter des Fideicommisses zur Zeit seines Todes seinen allgemeinen Gerichtsstand hatte.“
  * § 116 Abs 1 Satz 2: „Dagegen hat in Bezug auf Fideicommisse, welche schon vor Beginn der Wirksamkeit dieses Gesetzes errichtet wurden, derjenige Gerichtshof einzuschreiten, welcher bisher zur Ausübung der Gerichtsbarkeit in nichtstreitigen Fideicommissangelegenheiten zuständig war.“
  * § 116 Abs 2: „Wenn das Fideicommiss durch den Tod des letzten Besitzers erlischt, hat zwar die Verlassenschaftsbehörde des Verstorbenen die Abhandlung zu pflegen, die auf das Fideicommissband bezügliche Erklärung aber, dass das Fideicommiss erloschen sei, steht auch in dem Falle, als das Fideicommissgericht nicht zugleich Abhandlungsbehörde ist, dem Fideicommissgerichte zu.“
* § 1 Abs 1 Satz 1 des Erlöschensgesetzes (Wortlaut im RIS gelesen): ‚Mit Beginn des 1. Januar 1939 erlöschen die in diesem Zeitpunkt noch bestehenden Familienfideikommisse.‘

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

**Seit wann.** Die Bestimmung stammt aus dem Jahr 1895 (Wirksamkeit 1. Jänner 1898). Sie hat für die noch nicht abgewickelten Vermögen
Bedeutung: Die Fideikommisse selbst sind nach § 1 Abs 1 des Erlöschensgesetzes mit Beginn des 1. Jänner 1939 erloschen, ausgenommen ein
damals schwebendes Verfahren der freiwilligen Auflösung (§ 1 Abs 2).

## Rechtsprechung

Abfrage ‚JN §116‘ (Justiz): 0 Treffer. Volltextsuche ‚Fideikommiss und § 116 JN‘: 0 Treffer. Unter diesen beiden Abfragen ist nichts
verzeichnet. VwGH und VfGH: nicht abgefragt.

## Spannungen

Keine gefunden.

## Befunde

§ 116 ist seit dem Erlöschen der Fideikommisse im Jahr 1939 weitgehend ohne Anwendungsfall, steht aber unverändert im geltenden Text.

## Annahmen

Gerichte sind Nummern. Ob ein Fideikommiss vor dem Wirksamkeitsbeginn errichtet wurde, rechnet das Modul aus dem Tag der Errichtung. Welches
Gericht ‚bisher‘ zuständig war und wo der Stifter beim Tod seinen allgemeinen Gerichtsstand hatte, sind Eingaben.

## Nicht modelliert

Die Entschädigungen, Haftungs- und Auflösungsregeln des Erlöschensgesetzes und das Verfahren des § 1 Abs 2.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 116 JN | `jn116_statut_geht_vor`, `jn116_altfideikommiss`, `jn116_erloeschen`

namespace AustrianLawLean.JN.Fideikommiss

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- Beginn der Wirksamkeit der JN. -/
def wirksamkeitJN : Datum := ⟨1898, 1, 1⟩

/-- Wer nach § 116 Abs 1 einschreitet. -/
inductive Instanz where
  /-- Satz 2: der Gerichtshof, der bisher zuständig war. -/
  | bisherigerGerichtshof (gericht : Nat)
  /-- Satz 1: die in den genehmigten Statuten bestimmte Fideikommissinstanz. -/
  | statut (gericht : Nat)
  /-- Satz 1: das Landesgericht des allgemeinen Gerichtsstands des Stifters zur Zeit seines Todes. -/
  | landesgerichtDesStifters (gericht : Nat)
  deriving DecidableEq, Repr

/-- § 116 Abs 1: Wer schreitet in den nichtstreitigen Fideikommissangelegenheiten ein? Für vor dem 1. Jänner 1898 errichtete Fideikommisse der
bisherige Gerichtshof (Satz 2, ‚dagegen‘); sonst die in den Statuten bestimmte Instanz; sonst das Landesgericht des Stifters.
@key 10001697/p116/abs1/satz1
@key 10001697/p116/abs1/satz2 -/
def fideikommissinstanz (errichtet : Datum) (imStatutBestimmt : Option Nat) (bisheriger stifterLandesgericht : Nat) : Instanz :=
  if Datum.lt errichtet wirksamkeitJN then .bisherigerGerichtshof bisheriger
  else match imStatutBestimmt with
    | some g => .statut g
    | none => .landesgerichtDesStifters stifterLandesgericht

/-- Wer nach § 116 Abs 2 beim Erlöschen durch Tod des letzten Besitzers was tut. -/
structure ErloeschenBeimTod where
  abhandlung : Nat
  erloeschenserklaerung : Nat
  deriving DecidableEq, Repr

/-- § 116 Abs 2: Erlischt das Fideikommiss durch den Tod des letzten Besitzers, pflegt die Verlassenschaftsbehörde die Abhandlung, die Erklärung
des Erlöschens steht aber dem Fideikommissgericht zu (auch wenn es nicht Abhandlungsbehörde ist). Erlischt es anders, gibt der Absatz nichts vor.
@key 10001697/p116/abs2 -/
def erloeschenBeimTod (durchTodDesLetztenBesitzers : Bool) (verlassenschaftsbehoerde fideikommissgericht : Nat) : Option ErloeschenBeimTod :=
  if durchTodDesLetztenBesitzers then some ⟨verlassenschaftsbehoerde, fideikommissgericht⟩ else none

/-- § 1 Abs 1 und 2 des Erlöschensgesetzes: Besteht das Familienfideikommiss an diesem Tag noch? Ab 1. Jänner 1939 nein; ausgenommen ein damals
schwebendes Verfahren der freiwilligen Auflösung (dann offen, bis es endet). Vor 1939 sagt der Satz nichts. -/
def fideikommissBesteht (am : Datum) (freiwilligeAufloesungSchwebtAm1939 : Bool) : Wertung :=
  if Datum.lt am ⟨1939, 1, 1⟩ then .offen
  else if freiwilligeAufloesungSchwebtAm1939 then .offen
  else .nein

/-- Die Statuten gehen dem Landesgericht vor, aber nicht dem bisherigen Gerichtshof der Altfideikommisse. -/
theorem jn116_statut_geht_vor :
    fideikommissinstanz ⟨1900, 1, 1⟩ (some 7) 3 4 = .statut 7 ∧ fideikommissinstanz ⟨1900, 1, 1⟩ none 3 4 = .landesgerichtDesStifters 4 := by
  decide

/-- Der Tag der Wirksamkeit trennt: am 31. Dezember 1897 der bisherige Gerichtshof, am 1. Jänner 1898 die Regel des Satzes 1. -/
theorem jn116_altfideikommiss :
    fideikommissinstanz ⟨1897, 12, 31⟩ (some 7) 3 4 = .bisherigerGerichtshof 3 ∧ fideikommissinstanz ⟨1898, 1, 1⟩ (some 7) 3 4 = .statut 7 := by
  decide

/-- Abhandlung und Erlöschenserklärung liegen beim Tod des letzten Besitzers bei verschiedenen Stellen; sonst gibt Abs 2 nichts vor. -/
theorem jn116_erloeschen :
    erloeschenBeimTod true 5 6 = some ⟨5, 6⟩ ∧ erloeschenBeimTod false 5 6 = none := by decide

/-- Das Erlöschen 1939: am Vortag offen, am 1. Jänner 1939 nicht mehr, außer die freiwillige Auflösung schwebte. -/
theorem jn116_fideikommiss_erloschen :
    fideikommissBesteht ⟨1938, 12, 31⟩ false = .offen ∧ fideikommissBesteht ⟨1939, 1, 1⟩ false = .nein ∧
      fideikommissBesteht ⟨2026, 12, 23⟩ true = .offen ∧ fideikommissBesteht ⟨2026, 12, 23⟩ false = .nein := by decide

end AustrianLawLean.JN.Fideikommiss
