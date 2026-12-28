import AustrianLawLean.Grundlagen.Wertung

/-!
# Kuranstalten: Was eine Kuranstalt ist und welche Zusatztherapien sie anbieten darf (§ 42a KAKuG)

Fassung: RIS, Krankenanstalten- und Kuranstaltengesetz (Gesetzesnummer `10010285`), geltende Fassung am 28. Dezember 2026. § 42a (`NOR40029741`).

* **Kuranstalt:** Sie wendet medizinische Behandlungen an, die auf einem natürlichen Heilvorkommen am Ort oder seinen Produkten beruhen, etwa Thermalwasser oder Moor.
* **Zusatztherapien:** Sie sind zulässig, wenn ein Arzt sie zur Ergänzung der Kur anordnet und die ärztliche Aufsicht genügt, um Schäden auszuschließen.
* **Grundsatzgesetz:** Der Bund gibt hier nur die Grundsätze vor. Was im Einzelfall gilt, steht im Gesetz des Landes.
* **Seit wann:** § 42a gilt in dieser Fassung seit 20. April 2002. Frühere Zeiten sind nicht geprüft.

## Rechtsprechung

Gesucht am 28. Dezember 2026: Rechtssätze von VwGH, OGH und VfGH zu `KAKuG §42a`, dazu die Texte des VwGH im Volltext. Eine Entscheidung zu Begriff oder Zusatztherapien war nicht dabei.

## Zweifel

* **Hotel mit Therme:** § 42a verlangt medizinische Behandlungen. Ob ein Angebot dazu zählt oder nur dem Wohlbefinden dient, ist eine Wertung und hier eine Eingabe.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: § 42a KAKuG: Begriff der Kuranstalt, natürliches Heilvorkommen, Zusatztherapien | `kuranstalt_nur_mit_heilvorkommen`, `zusatztherapie_nur_auf_anordnung`

namespace AustrianLawLean.KAKuG.Kuranstalten

open Grundlagen.Wertung Grundlagen.Wertung.Wertung

/-- Was an einem Ort vorkommt, etwa eine Thermalquelle. -/
structure Vorkommen where
  ortsgebunden : Bool
  /-- Seine natürliche Zusammensetzung ist unverändert. -/
  unveraendert : Bool
  /-- Es hat eine wissenschaftlich anerkannte Heilwirkung oder lässt sie erwarten. -/
  heilwirkung : Wertung
  deriving DecidableEq, Repr

/-- § 42a Abs 2: Ist es ein natürliches Heilvorkommen?
    * @key 10010285/p42a/abs2 -/
def istHeilvorkommen (v : Vorkommen) : Wertung := und (ofBool (v.ortsgebunden && v.unveraendert)) v.heilwirkung

/-- § 42a Abs 1: Ist die Einrichtung eine Kuranstalt? `medizinisch`: Sie dient medizinischen Behandlungen. `darausAbgeleitet`: Diese ergeben sich aus dem Vorkommen oder seinen Produkten. Ob mit oder ohne Übernachtung, ist gleich.
    * @key 10010285/p42a/abs1 -/
def istKuranstalt (medizinisch darausAbgeleitet : Wertung) (v : Vorkommen) : Wertung := und medizinisch (und darausAbgeleitet (istHeilvorkommen v))

/-- **Ohne Heilvorkommen keine Kuranstalt:** Es muss an den Ort gebunden und unverändert sein und eine Heilwirkung haben oder erwarten lassen. -/
theorem kuranstalt_nur_mit_heilvorkommen :
    istKuranstalt .ja .ja ⟨true, true, .ja⟩ = .ja ∧ istKuranstalt .nein .ja ⟨true, true, .ja⟩ = .nein ∧ istKuranstalt .ja .nein ⟨true, true, .ja⟩ = .nein ∧
    [Vorkommen.mk false true .ja, ⟨true, false, .ja⟩, ⟨true, true, .nein⟩].all (fun v => istHeilvorkommen v == .nein && istKuranstalt .ja .ja v == .nein) = true := by decide

/-- § 42a Abs 3: Darf die Kuranstalt diese Zusatztherapie anbieten? `ergaenztKur`: Sie ergänzt die Kurbehandlung. `angeordnet`: Ein Arzt hat sie angeordnet. `aufsichtGenuegt`: Nach dem Stand der Wissenschaft reicht die ärztliche Aufsicht aus, um Schäden auszuschließen. `anerkannteMethode`: Sie folgt den Grundsätzen und anerkannten Methoden der medizinischen Wissenschaft.
    * @key 10010285/p42a/abs3/satz1
    * @key 10010285/p42a/abs3/satz2 -/
def zusatztherapieZulaessig (ergaenztKur : Wertung) (angeordnet : Bool) (aufsichtGenuegt anerkannteMethode : Wertung) : Wertung :=
  und (und ergaenztKur (ofBool angeordnet)) (und aufsichtGenuegt anerkannteMethode)

/-- **Zusatztherapie nur auf ärztliche Anordnung:** Fehlt eine der vier Voraussetzungen, ist sie unzulässig. -/
theorem zusatztherapie_nur_auf_anordnung :
    zusatztherapieZulaessig .ja true .ja .ja = .ja ∧ zusatztherapieZulaessig .ja false .ja .ja = .nein ∧ zusatztherapieZulaessig .nein true .ja .ja = .nein ∧ zusatztherapieZulaessig .ja true .nein .ja = .nein ∧ zusatztherapieZulaessig .ja true .ja .nein = .nein := by decide

end AustrianLawLean.KAKuG.Kuranstalten
