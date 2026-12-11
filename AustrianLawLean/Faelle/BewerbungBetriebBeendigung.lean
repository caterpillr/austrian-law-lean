import AustrianLawLean.GlBG.Tatbestaende
import AustrianLawLean.GlBG.Belaestigung
import AustrianLawLean.GlBG.Rechtsfolgen
import AustrianLawLean.GlBG.Fristen
import AustrianLawLean.GlBG.Stellenausschreibung
import AustrianLawLean.GlBG.Beendigung

/-!
# Fall 2.20: Bewerbung, Betrieb, Beendigung (fiktiver Fall)

Alle Personen und die Firma sind erfunden; es gibt keine Aktenzahlen. Der Fall folgt dem Weg durch ein Arbeitsverhältnis: Bewerbung (Fall A), Zusammenarbeit im Betrieb (Fall B), Beendigung (Fall C). Zum Krankenstand und zur Anfechtung der Kündigung nach dem ArbVG siehe Fall 2.4.

## Sachverhalt

Die Kellerbach Metallbau GmbH (Kellerbach) schreibt im Mai 2026 die Stelle einer Lagerleitung aus (Monatsentgelt 3 200 Euro) und verlangt in der Anzeige ein Höchstalter von 45 Jahren. Die Bewerbung von Bruno (58) wird am Montag, dem 15. Juni 2026, abgelehnt; er behauptet und macht glaubhaft, dass er die Stelle bei fairer Auswahl bekommen hätte, und beantragt bei der Bezirksverwaltungsbehörde die Bestrafung der Firma wegen der Ausschreibung. Kellerbach hat bisher noch nie gegen ein Ausschreibungsgebot verstoßen.

Clara arbeitet bei Kellerbach. Am Montag, dem 12. Oktober 2026, belästigt sie ein Kollege sexuell (ein der sexuellen Sphäre zugehöriges, unerwünschtes Verhalten, das ein einschüchterndes Umfeld schafft). Sie meldet es der Geschäftsführung; diese unternimmt schuldhaft nichts.

Dora (61) ist seit Jahren bei Kellerbach. Am Donnerstag, dem 3. Dezember 2026, erhält sie die Kündigung; als Grund nennt die Geschäftsführung eine „Verjüngung der Belegschaft“. Kellerbach nennt nichts anderes.

Ist Brunos Bewerbung diskriminierend abgelehnt worden, was kann er verlangen und bis wann? Was droht der Firma für die Anzeige? Haftet Kellerbach für die Belästigung, was gibt es dafür, und wie lange kann Clara klagen? Bis wann muss Dora ihre Kündigung anfechten, und was gilt, wenn die Firma nichts beweist?

## Was der Fall zeigt

Die Diskriminierungsverbote des GlBG gelten für den ganzen Weg; die Rechtsfolgen und Fristen hängen vom Bereich und vom Merkmal ab.

* **Das Verbot steht, die Rechtfertigung ist offen (`bruno_tatbestand`):** Die Ablehnung wegen des Alters bei der Begründung ist unmittelbare Diskriminierung (§ 17 Abs 1 Z 1, § 19 Abs 1 GlBG), ob die Altersgrenze nach § 20 Abs 3 gerechtfertigt ist, ist eine Wertung. Ohne sie bleibt das Ergebnis offen, nicht „zulässig“; ist das Mittel zur Zielerreichung ungeeignet (wie in OGH 6 Ob 246/10k), ist die Ablehnung verboten (Praxisfall 18).
* **Zwei Monatsentgelte oder 500 Euro (`bruno_betrag`):** Hätte Bruno bei fairer Auswahl die Stelle bekommen, hat er mindestens zwei Monatsentgelte, also 6 400 Euro (§ 26 Abs 1 Z 1); 6 399,99 Euro reichen nicht. Weist Kellerbach nach, dass der Schaden nur in der Nichtberücksichtigung besteht, sind es bis 500 Euro.
* **Sechs Monate ab der Ablehnung (`bruno_frist`):** Die Frist (§ 29 Abs 1 GlBG) endet mit Ablauf des 15. Dezember 2026; am 16. Dezember ist es zu spät.
* **Ermahnung vor Strafe (`bruno_ausschreibung`):** Für die Anzeige wird Kellerbach auf Antrag beim ersten Verstoß ermahnt, erst bei weiteren Verstößen bis 360 Euro bestraft (§ 24 Abs 3 GlBG).
* **Belästigung (`clara_belaestigung`):** Weil die Geschäftsführung schuldhaft keine Abhilfe schafft, liegt eine Diskriminierung auch durch den Arbeitgeber vor (§ 6 Abs 1 Z 2); Clara hat Anspruch gegen den Kollegen und gegen Kellerbach auf Ersatz, soweit der Nachteil nicht nur in einer Vermögenseinbuße besteht, mindestens 1 000 Euro (§ 12 Abs 11).
* **Drei Jahre bei sexueller, ein Jahr bei anderer Belästigung (`clara_frist`):** Die sexuelle Belästigung vom 12. Oktober 2026 kann Clara bis 12. Oktober 2029 einklagen (§ 15 Abs 1); wäre die Belästigung wegen des Alters erfolgt (II. Teil), hätte sie nur ein Jahr, bis 12. Oktober 2027 (§ 29 Abs 1).
* **Kündigung: 14 Tage (`dora_kuendigung`):** Dora muss die Kündigung binnen 14 Tagen ab Zugang anfechten (§ 29 Abs 1a): bis 17. Dezember 2026 (Donnerstag), der 18. Dezember ist zu spät. Macht sie glaubhaft, dass die Kündigung wegen des Alters erfolgte, und beweist die Firma kein anderes wahrscheinlicheres Motiv, ist die Diskriminierung festgestellt (§ 26 Abs 12). Das GlBG nennt für die Beendigung selbst keinen Betrag (`dora_beendigung_ohne_betrag`).

## Verwendete Normen

RIS, geltende Fassung am 11. Dezember 2026, CC BY 4.0. Der Wortlaut steht in den importierten Modulen: GlBG § 3 (`NOR40151372`), § 5 (`NOR40126080`), § 6 (`NOR40126081`), § 9 (`NOR40151374`), § 10 (`NOR40151394`), § 12 (`NOR40151376`), § 15 (`NOR40151377`), § 17 (`NOR40100140`), § 19 (`NOR40126086`), § 20 (`NOR40052900`), § 21 (`NOR40126087`), § 23 (`NOR40151380`), § 24 (`NOR40151395`), § 26 (`NOR40151382`), § 29 (`NOR40100145`); ABGB § 902 (`NOR12018626`) und § 903 (`NOR12018627`) für die Fristberechnung.

## Nicht modelliert

* Ob die Altersgrenze von 45 Jahren gerechtfertigt ist (Wertung, im Fall offen oder angenommen), ob Bruno die Stelle bei fairer Auswahl bekommen hätte (Annahme `ja`), die Höhe der Entschädigung für die persönliche Beeinträchtigung (§ 26 Abs 14), die Mehrfachdiskriminierung.
* Das Verwaltungsstrafverfahren, die Verjährung der Strafe (§ 31 VStG), das Verfahren vor der Gleichbehandlungskommission und die Hemmung der Fristen (siehe `GlBG.Fristen`), das Betriebsrats-Anfechtungsverfahren nach dem ArbVG (Fall 2.4).
* Die Frage, ob die Verschiebung des Fristendes nach § 903 ABGB oder § 126 ZPO gilt: Die Fristen im Fall enden an Werktagen, die Frage stellt sich nicht.
* Die Haftung des Belästigers gegenüber Clara im Einzelnen und die Solidarhaftung mit dem Arbeitgeber (OGH RS0134725), die Rechtsfolgen nach dem ABGB.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Faelle.BewerbungBetriebBeendigung

open Grundlagen.Wertung
open GlBG.Fristen (Fristart rechtzeitig ende)
open GlBG.Rechtsfolgen (einstellung imRahmen entschaedigungBelaestigung anspruchGegenArbeitgeber beweislast Ausgang)
open AVG.Fristen (kalender2026 tagNr)

/-- Brunos Bewerbung: Altersdiskriminierung bei der Begründung; die Wertungen des Falls sind die Annahmen der Erzählung (alle zugeständlich), die Rechtfertigung ist offen. -/
def bruno : GlBG.Tatbestaende.Sachverhalt :=
  { merkmal := .alter, bereich := .begruendung, form := .unmittelbar, zusammenhang := .ja, vergleichbar := .ja, wenigerGuenstig := .ja,
    aufGrundDesMerkmals := .ja }

/-- Teil A: Ohne Entscheidung über die Rechtfertigung bleibt das Ergebnis offen; ist das Mittel zur Zielerreichung ungeeignet, ist es verboten; sind alle Voraussetzungen des § 20 Abs 3 gegeben, greift
    die Ausnahme. -/
theorem bruno_tatbestand :
    GlBG.Tatbestaende.pruefe bruno = .offen .rechtfertigung ∧
    GlBG.Tatbestaende.pruefe { bruno with ausnahme := .alter .offen .offen .nein } = .verboten .unmittelbar ∧
    GlBG.Tatbestaende.pruefe { bruno with ausnahme := .alter .ja .ja .ja } = .ausnahmeGreift .alter := by
  decide

/-- Teil A: Bei fairer Auswahl hätte Bruno die Stelle erhalten: mindestens zwei Monatsentgelte, 6 400 Euro (640 000 Cent): 6 400 Euro reichen, 6 399,99 Euro nicht. Mit dem Nachweis, dass der Schaden nur
    in der Nichtberücksichtigung besteht, höchstens 500 Euro. -/
theorem bruno_betrag :
    einstellung .ja .nein 320000 = .mindestens 640000 ∧ imRahmen (einstellung .ja .nein 320000) 640000 = .ja ∧
    imRahmen (einstellung .ja .nein 320000) 639999 = .nein ∧ einstellung .nein .ja 320000 = .hoechstens 50000 := by
  decide

/-- Teil A: Die sechs Monate ab der Ablehnung am 15. Juni 2026 (Montag) enden mit Ablauf des 15. Dezember 2026 (Dienstag); der 16. Dezember ist zu spät. -/
theorem bruno_frist :
    Fristart.bewerbungOderBefoerderung.frist = some (.monate 6) ∧
    rechtzeitig .abgb903 kalender2026 (.monate 6) ⟨2026, 6, 15⟩ (tagNr 2026 12 15) = true ∧
    rechtzeitig .abgb903 kalender2026 (.monate 6) ⟨2026, 6, 15⟩ (tagNr 2026 12 16) = false := by
  decide

/-- Teil A: Die Anzeige verstößt gegen das Ausschreibungsgebot (Annahme: keine Ausnahme); mit Antrag wird der Arbeitgeber beim ersten Verstoß ermahnt, bei weiteren mit Geldstrafe bis 360 Euro bestraft; ohne
    Antrag nicht. -/
theorem bruno_ausschreibung :
    GlBG.Stellenausschreibung.sanktion .arbeitgeber .diskriminierendeAusschreibung .ja .nein true .nein = .ermahnung ∧
    GlBG.Stellenausschreibung.sanktion .arbeitgeber .diskriminierendeAusschreibung .ja .nein true .ja = .geldstrafeBis 36000 ∧
    GlBG.Stellenausschreibung.sanktion .arbeitgeber .diskriminierendeAusschreibung .ja .nein false .nein = .keine .keinAntrag := by
  decide

/-- Claras Sachverhalt: sexuelle Belästigung durch einen Kollegen, Arbeitgeber schafft schuldhaft keine Abhilfe (§ 6 Abs 1 Z 2). -/
def clara : GlBG.Belaestigung.Sachverhalt :=
  { art := .sexuell, form := .unterlassenAbhilfe, verhalten := .ja, wuerde := .ja, unerwuenscht := .ja, umfeld := .ja,
    abhilfeSchuldhaftUnterlassen := .ja }

/-- Teil B: Die Belästigung liegt als Diskriminierung auch durch den Arbeitgeber vor; Clara hat Anspruch gegen den Arbeitgeber (und den Kollegen), mindestens 1 000 Euro (bei angemessenen 800 Euro 1 000 Euro,
    bei 999,99 Euro ebenfalls, bei 1 000,01 Euro der angemessene Betrag). -/
theorem clara_belaestigung :
    GlBG.Belaestigung.pruefe clara = .liegtVor .sexuell .unterlassenAbhilfe ∧
    anspruchGegenArbeitgeber .unterlassenAbhilfe = .ja ∧
    entschaedigungBelaestigung 80000 = 100000 ∧ entschaedigungBelaestigung 99999 = 100000 ∧ entschaedigungBelaestigung 100001 = 100001 := by
  decide

/-- Teil B: Die sexuelle Belästigung (I. Teil) verjährt nach drei Jahren: Belästigung am 12. Oktober 2026, Klage bis 12. Oktober 2029 (Freitag); wegen des Alters (II. Teil) gibt es ein Jahr: bis 12. Oktober 2027
    (Dienstag). Jeweils am Tag danach zu spät. -/
theorem clara_frist :
    (Fristart.belaestigung .sexuell).frist = some (.monate 36) ∧ (Fristart.belaestigung .andererGrund).frist = some (.monate 12) ∧
    rechtzeitig .abgb903 kalender2026 (.monate 36) ⟨2026, 10, 12⟩ (tagNr 2029 10 12) = true ∧
    rechtzeitig .abgb903 kalender2026 (.monate 36) ⟨2026, 10, 12⟩ (tagNr 2029 10 13) = false ∧
    rechtzeitig .abgb903 kalender2026 (.monate 12) ⟨2026, 10, 12⟩ (tagNr 2027 10 12) = true ∧
    rechtzeitig .abgb903 kalender2026 (.monate 12) ⟨2026, 10, 12⟩ (tagNr 2027 10 13) = false := by
  decide

/-- Teil C: Doras Kündigung wegen des Alters: Anfechtung binnen 14 Tagen ab Zugang (3. Dezember 2026), also bis 17. Dezember 2026; der 18. Dezember ist zu spät. Macht Dora die Diskriminierung glaubhaft und gelingt der
    Firma der Gegenbeweis nicht, ist sie festgestellt; wird sie nicht glaubhaft gemacht, ist sie nicht festgestellt. -/
theorem dora_kuendigung :
    GlBG.Beendigung.rechtsbehelf .kuendigung true = .anfechtung ∧
    GlBG.Beendigung.anfechtungsfrist .alter .kuendigung true = some (.tage 14) ∧
    rechtzeitig .abgb903 kalender2026 (.tage 14) ⟨2026, 12, 3⟩ (tagNr 2026 12 17) = true ∧
    rechtzeitig .abgb903 kalender2026 (.tage 14) ⟨2026, 12, 3⟩ (tagNr 2026 12 18) = false ∧
    beweislast .ja .nein = Ausgang.festgestellt ∧ beweislast .nein .nein = Ausgang.nichtFestgestellt := by
  decide

/-- Teil C: Für die Beendigung nennt das GlBG keinen Betrag; die Beträge der anderen Absätze sind nur Anhaltspunkte der Rechtsprechung (RS0130287), nicht der Rahmen der Beendigung. -/
theorem dora_beendigung_ohne_betrag :
    GlBG.Tatbestaende.pruefe { merkmal := .alter, bereich := .beendigung, form := .unmittelbar, zusammenhang := .ja, vergleichbar := .ja,
                                 wenigerGuenstig := .ja, aufGrundDesMerkmals := .ja, ausnahme := .keine } = .verboten .unmittelbar ∧
    GlBG.Tatbestaende.Bereich.anspruch .beendigung = .anfechtungOderFeststellungOderErsatz := by
  decide

end AustrianLawLean.Faelle.BewerbungBetriebBeendigung
