import AustrianLawLean.WaffG.Strafen
import AustrianLawLean.WaffG.AlteWaffenBehalten

/-!
# Fall 7.48: Drei Nachbarn und die Reform des Waffengesetzes (fiktiver Fall)

**Dieser Fall ist erfunden.** Personen, Orte und Ereignisse sind nicht echt. Alle Wertungen unten sind **Annahmen des Falls**.

## Sachverhalt

Karl ist 61. Seit 2012 hat er ein registriertes Repetiergewehr der Kategorie C, aber keine Jagdkarte und keine Waffenbesitzkarte.
Seine Nachbarin Nina, 27, hat ihr erstes Gewehr der Kategorie C im März 2024 gekauft und registriert. Ein Papier hat sie auch nicht. In ihrer Werkstatt liegt außerdem das Griffstück einer Pistole, das sie vor Jahren auf einem Flohmarkt gekauft hat. Vor der Reform war es frei.
Ihr Nachbar Otto findet im Jänner 2027 beim Ausräumen des Dachbodens die Pistole, die er in den Neunzigerjahren einem Kollegen abgekauft und nie angemeldet hat. Ein Papier hatte er nie. Die Behörde weiß nichts davon.
Alle drei fragen sich, was sie tun müssen. Gegen keinen besteht ein Waffenverbot.

## Was der Fall zeigt

* **Karl muss nichts tun.** Er darf sein Gewehr auf Dauer behalten, weil es vor dem 16. Oktober 2023 registriert wurde und er am 28. April 2026 über 21 war (`karl_behaelt`).
* **Nina hat bis 28. April 2028 Zeit,** eine Waffenbesitzkarte für das Gewehr zu beantragen oder es weiterzugeben. Stellt sie den Antrag am letzten Tag, darf sie es bis zur Entscheidung behalten (`nina_gewehr`).
* **Das Griffstück eilt mehr:** Bis 28. April 2027 muss Nina es der Waffenbehörde melden oder weitergeben. Die Meldung gilt als Antrag auf eine Waffenbesitzkarte (`nina_griffstueck`).
* **Otto macht sich strafbar,** solange er die Pistole behält. Es drohen bis zu zwei Jahre Freiheitsstrafe (`otto_strafe`).
* **Bringt Otto die Pistole freiwillig zur Waffenbehörde,** bevor sie davon erfährt, wird er für den Besitz nicht bestraft. Geld bekommt er dafür nicht (`otto_gibt_ab`).

## Verwendete Normen

RIS, geltende Fassung am 27. Dezember 2026, CC BY 4.0. Waffengesetz 1996 (Gesetzesnummer `10006016`): § 50 (`NOR40271948`), § 58 (`NOR40271965`). Wortlaut und Auslegung stehen in den importierten Modulen.

## Nicht modelliert

* Ob Nina die Waffenbesitzkarte bekommt; siehe `WaffG.Dokumente` und `WaffG.PruefungUndUrkunden`.
* Ob Ottos Tat verjährt ist. Der Besitz dauert an, solange er die Pistole hat.
* Von wem Ottos Kollege die Pistole hatte.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Fall 7.48: §§ 50, 58 WaffG | `karl_behaelt`, `nina_gewehr`, `nina_griffstueck`, `otto_strafe`, `otto_gibt_ab`

namespace AustrianLawLean.Faelle.WaffenNachDerReform

open Grundlagen.Wertung.Wertung
open WaffG
open Besitzverbot (erwachsen)
open AlteWaffenBehalten (Besitzer)

/-- Karl am 28. April 2026. -/
def karl : Besitzer := { alter := 61, jagdkarte := false, papier := false, registriert := true, seit := ⟨2012, 9, 3⟩, ersteRegistrierung := ⟨2012, 9, 3⟩ }

/-- Nina am 28. April 2026. -/
def nina : Besitzer := { alter := 27, jagdkarte := false, papier := false, registriert := true, seit := ⟨2024, 3, 11⟩, ersteRegistrierung := ⟨2024, 3, 11⟩ }

/-- Ottos Besitz der Pistole. -/
def otto : Strafen.Tat := { sache := .kategorieB, handlung := .besitzen, besitzErlaubt := false, waffenverbot := false, verbot11a := false }

/-- Karl darf sein Gewehr ohne Papier und ohne Antrag auf Dauer behalten. -/
theorem karl_behaelt :
    karl.weg = .aufDauer ∧ karl.darfBehalten erwachsen false ⟨2035, 1, 8⟩ none = ja := by
  decide +kernel

/-- Nina muss bis 28. April 2028 einen Antrag stellen oder das Gewehr weitergeben. -/
theorem nina_gewehr :
    nina.weg = .antragOderWeitergeben ∧ nina.darfBehalten erwachsen false ⟨2028, 4, 28⟩ none = ja ∧ nina.darfBehalten erwachsen false ⟨2028, 4, 29⟩ none = nein ∧ nina.darfBehalten erwachsen false ⟨2028, 11, 6⟩ (some (⟨2028, 4, 28⟩, .laeuft)) = ja := by
  decide +kernel

/-- Das Griffstück ist bis 28. April 2027 der Waffenbehörde zu melden. Ohne Papier bekommt Nina es bewilligt, wenn sie die Voraussetzungen für eine Waffenbesitzkarte erfüllt. -/
theorem nina_griffstueck :
    AlteWaffenBehalten.Teil.kategorieB.meldestelle = .waffenbehoerde ∧ AlteWaffenBehalten.teilRechtzeitig ⟨2027, 4, 28⟩ = ja ∧ AlteWaffenBehalten.teilNochErlaubt erwachsen ⟨2027, 4, 29⟩ none = nein ∧ AlteWaffenBehalten.Teil.kategorieB.bewilligung false ja = some ja ∧ AlteWaffenBehalten.Teil.kategorieB.bewilligung false nein = some nein := by
  decide +kernel

/-- Der Besitz der Pistole ohne Papier kommt vor Gericht. -/
theorem otto_strafe : otto.folge = .gericht 2 := by decide

/-- Wer freiwillig abliefert, bevor eine Strafverfolgungsbehörde von seinem Verschulden weiß, bleibt straffrei. Danach nicht mehr. Eine Entschädigung bekommt er nicht. -/
theorem otto_gibt_ab :
    otto.straffrei true ja false = ja ∧ otto.straffrei true ja true = nein ∧ Strafen.entschaedigung true true = false := by
  decide

end AustrianLawLean.Faelle.WaffenNachDerReform
