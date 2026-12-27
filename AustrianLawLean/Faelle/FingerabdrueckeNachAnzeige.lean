import AustrianLawLean.SPG.DnaUntersuchung
import AustrianLawLean.SPG.ErkennungsdienstLoeschung
import AustrianLawLean.SPG.Informationssammlung
import AustrianLawLean.VwGVG.Beschwerde

/-!
# Fall 7.42: Fingerabdrücke nach einer Anzeige (fiktiver Fall)

**Dieser Fall ist erfunden.** Personen, Orte und Ereignisse sind nicht echt. Alle Wertungen unten sind **Annahmen des Falls**.

## Sachverhalt

Lena (24) wird verdächtigt, am 3. September 2026 eine Hauswand besprüht zu haben: Sachbeschädigung nach § 125 StGB, bis zu sechs Monate Haft oder eine Geldstrafe. Die Polizei zeigt sie an und trägt den Verdacht am 10. September 2026 in ihre
Zentrale Informationssammlung ein. Dann fordert sie Lena auf, sich fotografieren zu lassen, Fingerabdrücke zu geben und einen Abstrich im Mund zu dulden. Der Grund: Lena habe in zwei Jahren schon dreimal Wände besprüht. Lena geht nicht hin. Am Montag, dem 5. Oktober 2026, wird ihr ein Bescheid zugestellt.

Varianten: (B) Es ist Lenas erster Vorfall, nichts deutet auf weitere hin. (C) Das Strafverfahren wird am 15. Dezember 2026 eingestellt, und der Verdacht fällt weg.

## Was der Fall zeigt

* **Fingerabdrücke und Fotos ja, DNA nein** (`fingerabdruecke_oder_dna`): Für die DNA muss die Höchststrafe mindestens ein Jahr betragen. Bei einer einfachen Sachbeschädigung sind es sechs Monate.
* **Variante B: keines von beiden** (`fingerabdruecke_oder_dna`). Ein Verdacht allein genügt nicht.
* **Erst die Aufforderung, dann der Bescheid** (`fingerabdruecke_ablauf`).
* **Beschwerde** (`fingerabdruecke_beschwerde`): Lena hat bis Montag, 2. November 2026, Zeit.
* **Der Eintrag** (`fingerabdruecke_eintrag`): Er wird spätestens am 10. September 2031 gesperrt und am 10. September 2033 gelöscht. In Variante C ist er schon am 15. Dezember 2026 zu sperren.
* **Die Fingerabdrücke** (`fingerabdruecke_loeschung`): In Variante C muss die Polizei sie von selbst löschen, wenn auch sonst keine konkrete Gefahr besteht. Bleibt der Verdacht, bleiben sie gespeichert, solange das verhältnismäßig ist.

## Verwendete Normen

Fassung am 27. Dezember 2026: §§ 57, 58, 65, 67, 73, 77 SPG, § 7 VwGVG, § 125 StGB. Der Wortlaut und die Rechtsprechung stehen in den importierten Modulen und deren Quellen.

## Nicht modelliert

* Das Strafverfahren selbst, Fingerabdrücke und DNA nach der Strafprozessordnung, Schadenersatz an den Hauseigentümer.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Fall 7.42: §§ 57, 58, 65, 67, 73, 77 SPG, § 7 VwGVG | `fingerabdruecke_oder_dna`, `fingerabdruecke_ablauf`, `fingerabdruecke_beschwerde`, `fingerabdruecke_eintrag`, `fingerabdruecke_loeschung`

namespace AustrianLawLean.Faelle.FingerabdrueckeNachAnzeige

open Grundlagen.Wertung.Wertung
open SPG

/-- Verdacht einer vorsätzlichen Tat, keine Verurteilung. -/
def lena : Erkennungsdienst.Verdachtslage := ⟨ja, false, ja⟩

/-- Fingerabdrücke und Fotos: `weitere` heißt, dass weitere gefährliche Angriffe zu befürchten sind. -/
def fingerabdruecke (weitere : Grundlagen.Wertung.Wertung) : Grundlagen.Wertung.Wertung := Erkennungsdienst.darfBehandeln (.verdacht lena nein weitere nein) ja

/-- DNA: höchstens sechs Monate Haft (§ 125 StGB). Sprühen hinterlässt vielleicht Spuren; angenommen wird ja. -/
def dna (weitere : Grundlagen.Wertung.Wertung) : Grundlagen.Wertung.Wertung := DnaUntersuchung.darfErmitteln (.verdacht ⟨lena, nein, some 6, weitere, ja⟩) ja

/-- **Angenommen:** Drei frühere Vorfälle lassen weitere befürchten, in Variante B nichts. Beides wäre unbedingt erforderlich und verhältnismäßig. -/
theorem fingerabdruecke_oder_dna : fingerabdruecke ja = ja ∧ dna ja = nein ∧ fingerabdruecke nein = nein ∧ dna nein = nein := by
  decide

/-- **Angenommen:** Lena ist auf freiem Fuß. In Variante B darf die Polizei nicht einmal auffordern. -/
theorem fingerabdruecke_ablauf :
    Erkennungsdienst.naechsterSchritt (fingerabdruecke ja) false false .inFreiheit = .auffordern ∧
    Erkennungsdienst.naechsterSchritt (fingerabdruecke ja) true false .inFreiheit = .bescheid ∧
    Erkennungsdienst.naechsterSchritt (fingerabdruecke nein) false false .inFreiheit = .nichtErlaubt := by
  decide

open AVG.Fristen VwGVG.Beschwerde in
/-- Vier Wochen ab Montag, dem 5. Oktober, enden am Montag, dem 2. November 2026. -/
theorem fingerabdruecke_beschwerde :
    beschwerdefristEnde kalender2026 .bescheid (tagNr 2026 10 5) = tagNr 2026 11 2 ∧
    zulaessigkeit kalender2026 .bescheid false (some (tagNr 2026 10 5)) (tagNr 2026 11 2) = .zulaessig ∧
    zulaessigkeit kalender2026 .bescheid false (some (tagNr 2026 10 5)) (tagNr 2026 11 3) = .verspaetet := by
  decide

/-- Der Eintrag vom 10. September 2026. -/
def eintrag : Informationssammlung.Verlauf := ⟨⟨2026, 9, 10⟩, none, none, none, none⟩

/-- **Angenommen:** Es kommt kein weiterer Eintrag dazu. In Variante C fällt der Verdacht mit der Einstellung weg. -/
theorem fingerabdruecke_eintrag :
    Informationssammlung.Grund.strafverfahren.sperreAb eintrag = some ⟨2031, 9, 10⟩ ∧ Informationssammlung.Grund.strafverfahren.loeschenAb eintrag = some ⟨2033, 9, 10⟩ ∧
    Informationssammlung.Grund.strafverfahren.sperreAb { eintrag with weggefallen := some ⟨2026, 12, 15⟩ } = some ⟨2026, 12, 15⟩ := by
  decide +kernel

/-- Lenas Fingerabdrücke, abgenommen am 20. November 2026. -/
def abdruecke : ErkennungsdienstLoeschung.Daten :=
  { ErkennungsdienstLoeschung.beispielDaten with geboren := ⟨2002, 5, 1⟩, zuletzt := ⟨2026, 11, 20⟩, verdachtslage := lena }

/-- **Angenommen:** Lena hat die Abdrücke am 20. November 2026 doch gegeben. In Variante C besteht am 16. Dezember kein Verdacht mehr. -/
theorem fingerabdruecke_loeschung :
    abdruecke.vonAmtsWegenLoeschen ⟨2026, 12, 16⟩ = nein ∧ { abdruecke with verdachtslage := ⟨nein, false, ja⟩ }.vonAmtsWegenLoeschen ⟨2026, 12, 16⟩ = ja ∧
    { abdruecke with verdachtslage := ⟨nein, false, ja⟩, konkreteGefahr := ja }.vonAmtsWegenLoeschen ⟨2026, 12, 16⟩ = nein := by
  decide +kernel

end AustrianLawLean.Faelle.FingerabdrueckeNachAnzeige
