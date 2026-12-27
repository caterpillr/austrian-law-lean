import AustrianLawLean.WaffG.WaffenErben
import AustrianLawLean.WaffG.PruefungUndUrkunden
import AustrianLawLean.WaffG.AusnahmenVomWaffengesetz

/-!
# Fall 7.47: Drei Waffen im Nachlass (fiktiver Fall)

**Dieser Fall ist erfunden.** Personen, Orte und Ereignisse sind nicht echt. Alle Wertungen unten sind **Annahmen des Falls**.

## Sachverhalt

Hermann stirbt im Oktober 2026. Seine Witwe Gerda findet am 12. Oktober 2026 in der Wohnung in Linz eine Pistole, eine Repetierbüchse der Kategorie C und ein Luftdruckgewehr mit 4,5 mm. Hermann durfte alle drei Waffen haben. Gerda ruft einen Bekannten an, der sich darum kümmern will, und hört nichts mehr. Erst am 19. Oktober meldet sie die Waffen selbst.
Die Behörde stellt Pistole und Büchse sicher. Das Luftdruckgewehr bleibt in der Wohnung.
Alle drei Waffen gehören seit 1. Februar 2027 den Enkeln: die Pistole Lukas, 23, die Büchse Marie, 28, und das Luftdruckgewehr Jonas, 16. Lukas und Marie sind Österreicher und verlässlich. Eine Jagdkarte hat niemand, und niemand schießt im Verein oder ist beim Bundesheer.

## Was der Fall zeigt

* **Gerda hat zu spät gemeldet.** Eine Woche ist nicht mehr unverzüglich. Dass sie nichts erbt, ändert nichts, und auf den Bekannten durfte sie sich nicht einfach verlassen (`gerda_meldet`).
* **Lukas ist zu jung für die Pistole.** Die Waffenbesitzkarte gibt es dafür in der Regel ab 25. Er kann jemanden nennen, der sie haben darf (`lukas_und_die_pistole`).
* **Marie bekommt eine Waffenbesitzkarte.** Die Erbschaft genügt als Grund. Sie braucht aber ein psychologisches Gutachten (`marie_und_die_buechse`).
* **Marie hat bis 1. Februar 2028 Zeit.** Stellt sie bis dahin den Antrag, läuft die Frist bis zur Entscheidung (`marie_frist`).
* **Jonas darf das Luftdruckgewehr noch nicht haben.** Mit 16 braucht er dafür eine Bewilligung der Behörde. Ab 18 geht es ohne (`jonas_luftdruckgewehr`).
* **Tut Lukas nichts, fällt die Pistole an den Bund.** Er kann dann binnen zwölf Monaten eine Entschädigung verlangen (`pistole_an_den_bund`).

## Verwendete Normen

RIS, geltende Fassung am 27. Dezember 2026, CC BY 4.0. Waffengesetz 1996 (Gesetzesnummer `10006016`): § 11 (`NOR40271899`), § 21 (`NOR40271908`), § 35 (`NOR40271917`), § 41 (`NOR40271921`), § 43 (`NOR40271925`), § 45 (`NOR40271945`). Wortlaut und Auslegung stehen in den importierten Modulen.

## Nicht modelliert

* Die Strafe für die verspätete Meldung (§ 51 WaffG); siehe `WaffG.Strafen`.
* Wer nach dem ABGB erbt und wann das Eigentum übergeht. Der 1. Februar 2027 ist eine Annahme.
* Ob ein verfassungsgefährdender Angriff zu befürchten ist (§ 21 Abs 1). Der Fall nimmt an, dass nichts dafür spricht.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Fall 7.47: §§ 11, 21, 35, 41, 43, 45 WaffG | `gerda_meldet`, `lukas_und_die_pistole`, `marie_und_die_buechse`, `marie_frist`, `jonas_luftdruckgewehr`, `pistole_an_den_bund`

namespace AustrianLawLean.Faelle.WaffenImNachlass

open Grundlagen (Datum)
open Grundlagen.Wertung.Wertung
open WaffG
open AusnahmenVomWaffengesetz (bewerberin)

/-- Seit diesem Tag gehören die Waffen den Enkeln. -/
def eigentumSeit : Datum := ⟨2027, 2, 1⟩

/-- Jonas mit dem Luftdruckgewehr. -/
def jonas : WaffenErben.Erbe := { Besitzverbot.erwachsen with alter := 16, stueck := .minderwirksam, berechtigt := false, eigentumSeit := some eigentumSeit, antrag := .keiner }

/-- Pistole und Büchse sind zu melden, das Luftdruckgewehr nicht. Sieben Tage nach dem Fund ist es ohne besonderes Hindernis zu spät. -/
theorem gerda_meldet :
    WaffenErben.Nachlassstueck.kategorieB.meldenBei = .waffenbehoerde ∧ WaffenErben.Nachlassstueck.kategorieC.meldenBei = .waffenbehoerde ∧ WaffenErben.Nachlassstueck.minderwirksam.meldenBei = .keine ∧
    WaffenErben.werMeldet 70 = .werDieWaffeHat ∧ WaffenErben.unverzueglich 7 nein = nein := by
  decide

/-- Mit 23 bekommt Lukas die Waffenbesitzkarte für Kategorie B nicht, mit 25 hätte er Anspruch. Nennt er einen Berechtigten, bekommt der die Pistole. -/
theorem lukas_und_die_pistole :
    WaffenErben.besitzkarteFuerErben .kategorieB true { bewerberin with alter := 23 } = .versagt ∧ WaffenErben.besitzkarteFuerErben .kategorieB true bewerberin = .anspruch ∧ WaffenErben.ausfolgen false true true = .anBenanntePerson := by
  decide

/-- Marie hat mit 28 Anspruch auf die Waffenbesitzkarte für Kategorie C. Ohne Jagdkarte braucht sie das Gutachten. -/
theorem marie_und_die_buechse :
    WaffenErben.besitzkarteFuerErben .kategorieC true { bewerberin with alter := 28 } = .anspruch ∧ PruefungUndUrkunden.ersterAntrag.gutachtenNoetig = ja ∧ WaffenErben.besitzkarteFuerErben .kategorieC true { bewerberin with alter := 28, gutachten := false } = .versagt := by
  decide +kernel

/-- Ohne Antrag endet Maries Frist am 1. Februar 2028. Mit einem Antrag im Jänner 2028 läuft sie weiter. -/
theorem marie_frist :
    WaffenErben.nachweisMoeglich .kategorieC eigentumSeit ⟨2028, 2, 1⟩ none none = ja ∧ WaffenErben.nachweisMoeglich .kategorieC eigentumSeit ⟨2028, 2, 2⟩ none none = nein ∧ WaffenErben.nachweisMoeglich .kategorieC eigentumSeit ⟨2028, 4, 3⟩ (some ⟨2028, 1, 10⟩) none = ja := by
  decide +kernel

/-- Mit 16 ist auch das Luftdruckgewehr verboten, mit einer Bewilligung für Sport oder ab 18 erlaubt. -/
theorem jonas_luftdruckgewehr :
    (AusnahmenVomWaffengesetz.Bauart.druckluftOderCo2 450).minderwirksam 2015 = true ∧ jonas.darfBehalten ⟨2027, 3, 1⟩ = nein ∧ { jonas with ausnahme := some .sport }.darfBehalten ⟨2027, 3, 1⟩ = ja ∧ { jonas with alter := 18 }.darfBehalten ⟨2029, 3, 1⟩ = ja := by
  decide +kernel

/-- Ohne Nachweis und ohne genannte Person geht das Eigentum auf den Bund über. Hermann durfte die Pistole haben, also gibt es auf Verlangen eine Entschädigung. -/
theorem pistole_an_den_bund :
    WaffenErben.ausfolgen false false false = .anBund ∧ WaffenErben.entschaedigung true ⟨2028, 2, 2⟩ ⟨2029, 2, 2⟩ = ja ∧ WaffenErben.entschaedigung true ⟨2028, 2, 2⟩ ⟨2029, 2, 5⟩ = nein := by
  decide +kernel

end AustrianLawLean.Faelle.WaffenImNachlass
