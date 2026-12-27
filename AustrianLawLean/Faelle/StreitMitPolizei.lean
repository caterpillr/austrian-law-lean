import AustrianLawLean.SPG.AggressivesVerhalten
import AustrianLawLean.SPG.Beschwerde
import AustrianLawLean.SPG.Richtlinienbeschwerde

/-!
# Fall 7.43: Streit mit der Polizei vor dem Konzertsaal (fiktiver Fall)

**Dieser Fall ist erfunden.** Personen, Orte und Ereignisse sind nicht echt. Alle Wertungen unten sind **Annahmen des Falls**.

## Sachverhalt

Freitag, 4. Dezember 2026, vor einem Konzertsaal in Linz. Zwei Polizisten kontrollieren Pauls Freund. Paul (29) schreit sie an und fuchtelt mit den Armen. Ein Polizist mahnt ihn ab. Paul stellt sich nun schreiend zwischen die Polizisten und seinen Freund, sodass sie die Kontrolle unterbrechen müssen.
Paul hat ihnen seinen Ausweis gegeben. Sie nehmen ihn fest und bringen ihn auf die Dienststelle; nach vier Stunden ist er frei. Beim Einsteigen sagt ein Polizist „du Trottel“ zu ihm.

Varianten: (B) Paul schreit nur vom Gehsteig herüber, die Kontrolle geht ungestört weiter. (C) Nach der Abmahnung ist Paul still.

## Was der Fall zeigt

* **Strafe** (`streit_strafe`): Im Grundfall ist Paul nach § 82 SPG strafbar, bis 750 Euro. In Variante C nicht.
* **Variante B ist strittig** (`streit_strafe`): Nach dem Gesetz genügt das aggressive Verhalten, der Verwaltungsgerichtshof verlangt, dass es die Amtshandlung behindert.
* **Keine zweite Strafe** wegen Ordnungsstörung für dasselbe Verhalten (`streit_strafe`).
* **Die Festnahme** (`streit_festnahme`): Bei der Ordnungsstörung (§ 81) dürfte die Polizei Paul nicht festnehmen, wenn sie ihn einfach wegweisen kann. Bei § 82 steht das nicht ausdrücklich im Gesetz; auch dort muss die Festnahme aber verhältnismäßig sein.
* **Beschwerde** (`streit_beschwerde`): Gegen die Festnahme und gegen das Schimpfwort kann Paul bis Freitag, 15. Jänner 2027, das Landesverwaltungsgericht anrufen.
* **Nur Aufsichtsbeschwerde** (`streit_beschwerde`): Beschwert er sich bloß wegen einer verletzten Richtlinie, bekommt er eine Antwort der Dienstaufsicht. Ob danach ein Gericht entscheidet, ist seit 1. September 2025 offen.

## Verwendete Normen

Fassung am 27. Dezember 2026: §§ 81, 82, 87, 88, 89 SPG, § 35 VStG. Der Wortlaut und die Rechtsprechung stehen in den importierten Modulen und deren Quellen.

## Nicht modelliert

* Widerstand gegen die Staatsgewalt, oberösterreichische Strafen für Lärm und Anstandsverletzung, die Höhe der Strafe, Kosten des Beschwerdeverfahrens.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Fall 7.43: §§ 81, 82, 87, 88, 89 SPG, § 35 VStG | `streit_strafe`, `streit_festnahme`, `streit_beschwerde`

namespace AustrianLawLean.Faelle.StreitMitPolizei

open Grundlagen.Wertung.Wertung
open SPG

/-- Paul schreit trotz Abmahnung weiter und unterbricht die Kontrolle. -/
def paul : AggressivesVerhalten.Vorfall := ⟨true, ja, true, ja, ja, nein⟩

/-- **Angenommen:** Paul ist aggressiv, aber droht nicht und wendet keine Gewalt an. Zuletzt: keine zusätzliche Strafe nach § 81. -/
theorem streit_strafe :
    paul.strafbar = ja ∧ Ordnungsstoerung.geldstrafeBis ⟨2026, 12, 4⟩ = some 750 ∧ { paul with behindertAmtshandlung := nein }.strafbarNachWortlaut = ja ∧ { paul with behindertAmtshandlung := nein }.strafbarNachVwGH = nein ∧
    { paul with behindertAmtshandlung := nein }.strafbar = offen ∧ { paul with danachAggressiv := nein }.strafbar = nein ∧ AggressivesVerhalten.auchAlsStoerung true ja = nein := by
  decide

/-- **Angenommen:** Paul ist auf frischer Tat betreten, seine Identität ist bekannt, er will nicht fliehen, aber er macht trotz Abmahnung weiter. Reicht eine Wegweisung, wäre die Festnahme bei § 81 unzulässig. § 35 VStG allein erlaubt sie. -/
theorem streit_festnahme :
    Ordnungsstoerung.darfFestnehmen Ordnungsstoerung.beispielStoerer ja = nein ∧ Ordnungsstoerung.darfFestnehmen Ordnungsstoerung.beispielStoerer nein = ja ∧
    VStG.Festnahme34b.festnahmeErlaubt Ordnungsstoerung.beispielStoerer = ja := by
  decide

open AVG.Fristen in
/-- **Angenommen:** Paul weiß noch am selben Tag Bescheid und kommt am selben Tag frei. Die Dienstaufsicht verneint die Verletzung einer Richtlinie. -/
theorem streit_beschwerde :
    Beschwerde.Gegenstand.zwang.rechtsweg = .landesverwaltungsgericht ∧ Beschwerde.Gegenstand.anderesVerhalten.rechtsweg = .landesverwaltungsgericht ∧
    Beschwerde.fristende kalender2026 (some (tagNr 2026 12 4)) (.weggefallen (tagNr 2026 12 4)) = some (tagNr 2027 1 15) ∧ Beschwerde.rechtzeitig kalender2026 (some (tagNr 2026 12 4)) .keine (tagNr 2027 1 16) = false ∧
    Richtlinienbeschwerde.Antwort.nichtVerletzt.gericht ⟨2027, 2, 1⟩ true nein = offen ∧ Richtlinienbeschwerde.Antwort.nichtVerletzt.gericht ⟨2027, 2, 1⟩ true ja = ja := by
  decide +kernel

end AustrianLawLean.Faelle.StreitMitPolizei
