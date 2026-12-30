import AustrianLawLean.Draussen.Begriffe

/-!
# Wiener Naturschutzgesetz: Campieren im Grünland

Fassung: RIS, Landesrecht Wien, Gesetzesnummer `20000454`, Stand 25. Dezember 2026: § 3 (`LWI40017758`), § 17 (`LWI40008997`). CC BY 4.0.

Zitate (Wortlaut im RIS):
* **§ 17 Abs 2 Z 2:** „das Campieren, das Aufstellen und Benützen von Wohnwägen, Wohnmobilen oder mobilen Heimen, ausgenommen auf Zeltplätzen und sonstigen im Zusammenhang mit Wohngebäuden stehenden genutzten Flächen, wie Vorgärten, Haus- und Obstgärten.“

## Rechtsprechung

Nicht recherchiert: Das Modul gibt nur den Wortlaut der genannten Bestimmungen wieder.

## Befunde

* **Befund:** Die Zustimmung der Person, der der Grund gehört, ist keine Ausnahme (`wien_zustimmung_egal`); im Bauland greift
  das Verbot nicht (`wien_nicht_frei`), an öffentlichen Orten gilt aber die Kampierverordnung (`WrKampierV.Verbot`).

## Nicht modelliert

* Die Widmung ‚Grünland‘ (§ 3 Abs 9 mit der Bauordnung) ist Eingabe `frei`; im Bauland greift das Verbot nicht. Die
  Kampierverordnung steht in `WrKampierV.Verbot`.
* Fahren und Abstellen von Kraftfahrzeugen abseits der Verkehrsflächen (§ 17 Abs 2 Z 1), Ausnahmebewilligungen, Schutzgebiete.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Campieren im Wiener Grünland (§ 17 Abs 2 Z 2 Wr. NSchG) | `wien_zustimmung_egal`, `wien_garten`

set_option autoImplicit false

namespace AustrianLawLean.WrNSchG.Campieren

open AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung AustrianLawLean.Draussen

/-- § 17 Abs 2 Z 2: Ist Campieren (Zelt oder Wohnmobil) am Ort verboten? `frei` heißt hier Grünland.

@key 20000454/p17@LWI40008997/abs2/z2

@nicht-modelliert 20000454/p17@LWI40008997/abs1: andere Verbote und Ausnahmebewilligungen des § 17, nicht modelliert
@nicht-modelliert 20000454/p17@LWI40008997/abs2/satz1: andere Verbote und Ausnahmebewilligungen des § 17, nicht modelliert
@nicht-modelliert 20000454/p17@LWI40008997/abs2/z1: andere Verbote und Ausnahmebewilligungen des § 17, nicht modelliert
@nicht-modelliert 20000454/p17@LWI40008997/abs3: andere Verbote und Ausnahmebewilligungen des § 17, nicht modelliert
@nicht-modelliert 20000454/p17@LWI40008997/abs4: andere Verbote und Ausnahmebewilligungen des § 17, nicht modelliert -/
def verboten (_u : Unterkunft) (o : Ort) : Wertung := ofBool (o.frei && !o.hausgarten)

/-- Die Zustimmung ändert nichts. -/
theorem wien_zustimmung_egal (u : Unterkunft) (o : Ort) (z : Bool) :
    verboten u { o with zustimmung := z } = verboten u o := rfl

/-- Vorgärten, Haus- und Obstgärten bei Wohngebäuden sind ausgenommen. -/
theorem wien_garten (u : Unterkunft) (o : Ort) (h : o.hausgarten = true) : verboten u o = .nein := by
  simp [verboten, h, ofBool]

/-- **Satz:** Im Bauland (nicht Grünland) greift § 17 nicht. -/
theorem wien_nicht_frei (u : Unterkunft) (o : Ort) (h : o.frei = false) : verboten u o = .nein := by
  simp [verboten, h, ofBool]

end AustrianLawLean.WrNSchG.Campieren
