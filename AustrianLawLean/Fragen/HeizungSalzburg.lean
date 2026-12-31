import AustrianLawLean.SbgHeizV.Errichtung

/-!
# Fragen: Heizungen in Salzburg

Beispielfragen zur Salzburger Heizungsanlagen-Verordnung 2010 (Module `SbgHeizV.Ueberpruefungen` und `SbgHeizV.Errichtung`). Die Antworten gelten im Modell (siehe Dateikopf der Module).
Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.HeizungSalzburg

open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.SbgHeizV.Ueberpruefungen
open AustrianLawLean.SbgHeizV.Errichtung

/-- **Frage:** Sie haben in Salzburg einen Erdgaskessel mit 20 kW. Wie oft muss er einfach überprüft werden?
    **Antwort:** Das ist offen, solange nicht klar ist, wie das Gerät lüftet. In der Regel alle drei Jahre; nutzt es die Raumluft und hat keine mechanische Abgasanlage, dann jedes Jahr (§ 25 Abs 1 Salzburger Heizungsanlagen-Verordnung 2010). -/
theorem frage_gaskessel_20kw :
    einfachIntervall ⟨22000, 20000, false, false, true, false, false⟩ = 3 ∧
    einfachIntervall ⟨22000, 20000, false, false, true, true, false⟩ = 1 := by
  decide

/-- **Frage:** Sie haben in Salzburg einen Kaminofen, der nur das Zimmer heizt. Muss er regelmäßig überprüft werden?
    **Antwort:** Nein, Einzelraumheizgeräte sind von dieser Überprüfung ausgenommen. Anderes Landesrecht, etwa zum Kehren, bleibt davon unberührt (§ 24 Abs 1 Z 3 Salzburger Heizungsanlagen-Verordnung 2010). -/
theorem frage_kaminofen :
    pflichtAbs1 ⟨8000, false, 500, false, .nein, true, false⟩ ⟨2026, 11, 2⟩ = .ausgenommen := by
  decide

/-- **Frage:** Ihr Heizkessel in Salzburg (40 kW) hält die Abgasgrenzwerte nicht ein und lässt sich nur durch Tausch beheben. Wie lange haben Sie Zeit?
    **Antwort:** Das ist offen, es hängt von den Messwerten ab. Grundsätzlich sind es acht Wochen. Höchstens ein Jahr ist möglich, wenn niemand unzumutbar belästigt wird, und höchstens drei Jahre, wenn außerdem die Schadstoffe höchstens doppelt so hoch wie erlaubt sind und der Abgasverlust höchstens 20 % darüber liegt. Für Blockheizkraftwerke gilt das nicht sicher. Die Frist steht im Prüfbericht (§ 29 Abs 3 Salzburger Heizungsanlagen-Verordnung 2010). -/
theorem frage_sanierung_40kw :
    sanierungsfrist musterMangel ⟨2026, 11, 2⟩ = .dreiJahre ∧
    sanierungsfrist { musterMangel with emissionPromille := 1500 } ⟨2026, 11, 2⟩ = .einJahr ∧
    sanierungsfrist { musterMangel with keineBelaestigung := .nein } ⟨2026, 11, 2⟩ = .achtWochen := by
  decide

/-- **Frage:** Sie haben in Salzburg am 6. September 2027 Ihren Heizkessel getauscht. Bis wann müssen Sie das melden?
    **Antwort:** Bis 4. Oktober 2027 schriftlich an Ihren Rauchfangkehrer als Überwachungsstelle. Am 5. Oktober ist es zu spät (§ 12 Abs 2 Salzburger Heizungsanlagen-Verordnung 2010). -/
theorem frage_meldung_kesseltausch :
    meldungRechtzeitig ⟨2027, 9, 6⟩ ⟨2027, 10, 4⟩ = .ja ∧ meldungRechtzeitig ⟨2027, 9, 6⟩ ⟨2027, 10, 5⟩ = .nein := by
  decide +kernel

/-- **Frage:** Sie wollen in Salzburg Heizöl leicht in einem Kessel mit 100 kW verfeuern. Ist das erlaubt?
    **Antwort:** Nein, Heizöl leicht ist erst in Feuerungsanlagen mit mehr als 400 kW Nennwärmeleistung zulässig (§ 21 Abs 1 Salzburger Heizungsanlagen-Verordnung 2010). -/
theorem frage_heizoel_leicht :
    zulaessig (.heizoelLeicht 20) false 100000 110000 ⟨2026, 11, 2⟩ = .nein := by
  decide

/-- **Frage:** Ihr Gebäude in Salzburg ist ein Wohnhaus mit 1 200 m² Geschoßfläche. Braucht die Heizung einen Wärmemengenzähler?
    **Antwort:** Ja, das gilt für Wohngebäude über 1 000 m² (§ 14 Abs 1 Salzburger Heizungsanlagen-Verordnung 2010). -/
theorem frage_waermemengenzaehler :
    waermemengenzaehlerPflicht true 1200 = true := by
  decide

end AustrianLawLean.Fragen.HeizungSalzburg
