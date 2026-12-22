import AustrianLawLean.GKTG.Tarif
import AustrianLawLean.GKTG.Amtshandlungen

/-!
# Fall: Die Rechnung des Gerichtskommissärs (fiktiv)

## Sachverhalt

Eine Witwe stirbt im Oktober 2026 und hinterlässt ihren drei Kindern (Kind A, Kind B, Kind C) zu gleichen Teilen: eine
Eigentumswohnung mit einem Einheitswert von 40 000 Euro, ein Sparbuch mit 30 000 Euro, ihr Einzelunternehmen (eine kleine
Buchhandlung) im Wert von 60 000 Euro mit 50 000 Euro Betriebsschulden, und weitere Schulden von 25 000 Euro (ein Konsumkredit). Kein Hof, keine Vermächtnisse. Der Notar führt als
Gerichtskommissär das ganze Verfahren bis zur Einantwortung im Jänner 2027 durch; alle drei Kinder geben unbedingte
Erbantrittserklärungen ab. Die Todesfallaufnahme macht er auf
Verlangen der Kinder an einem Samstag. Kind B zahlt die Gebühr allein und will von den Geschwistern ihren Teil.

Variante: Kind A beantragt, die Wohnung nach dem Liegenschaftsbewertungsgesetz zu bewerten (§ 167 Abs 2 AußStrG); der
Sachverständige kommt auf 300 000 Euro.

## Was der Fall zeigt

* **Bemessungsgrundlage (§ 3 Abs 1 GKTG, § 167 Abs 2 AußStrG):** Die Wohnung zählt mit dem dreifachen Einheitswert, 120 000
  Euro. Das Unternehmen zählt nach Abzug der darauf bezüglichen Schulden mit 10 000 Euro, mindestens aber mit einem
  Viertel seines Werts: 15 000 Euro. Der Konsumkredit wird nicht abgezogen. Zusammen 165 000 Euro (`bemessung_fall`).
* **Gebühr (§ 13 Abs 1 GKTG, Beträge der Verordnung 2023, weil das Verfahren nach dem 30. 4. 2023 endet, `stand_fall`):** 3 309,40 Euro für das ganze Verfahren; die Todesfallaufnahme ist
  darin enthalten (§ 13 Abs 3). Weil sie an einem Samstag auf Verlangen stattfand, kommt nach § 21 die Hälfte der Gebühr
  dazu, die sie allein gekostet hätte (640,30 Euro, § 14 Abs 1): 320,20 Euro. Zusammen 3 629,60 Euro (Lesart: der Zuschlag nach § 21 steht neben der Deckelung des § 19, `gesamt` schließt ihn nicht ein), dazu Umsatzsteuer
  und Barauslagen (§ 10, nicht gerechnet) (`gebuehr_fall`).
* **Variante:** Mit dem Schätzwert ist die Bemessungsgrundlage 345 000 Euro, die Gebühr 4 694,40 Euro und mit dem
  Samstagszuschlag 5 363,30 Euro (`variante_schaetzwert`). Der VfGH hielt es für gleichheitskonform, dass die Gebühr in der
  Regel am dreifachen Einheitswert hängt (G 27/2014); beantragt ein Kind die Schätzung, steigt hier die Gebühr für
  alle zusammen um 1 733,70 Euro; nach § 4 haften alle drei dafür, nicht nur das antragstellende Kind.
* **Wer zahlt (§ 4 GKTG, § 24 Abs 2 GGG analog nach OGH 2 Ob 67/25d):** Die drei Kinder haften zur ungeteilten Hand; der
  Notar kann die ganze Gebühr von Kind B verlangen. Kind B kann von A und C je den Teil fordern, der auf ihr Erbteil entfällt,
  nach der Lesart des Modells (Verhältnis der Werte) je ein Drittel, 1 209,86 Euro (`ersatz_fall`). Nach dem OGH (der § 24 Abs 2 GGG **analog** anwendet,
  entschieden für den Rückgriff eines Erben gegen einen Vermächtnisnehmer) ist der Anspruch mit Klage geltend zu machen, nicht
  im Verlassenschaftsverfahren; dass er auch unter Miterben besteht und dass die anderen Kinder zahlungspflichtige Erben sind, ist
  eine Lesart des Modells.

## Verwendete Normen

RIS, geltende Fassung am 12. Dezember 2026, CC BY 4.0. Der Wortlaut steht in den importierten Modulen: GKTG §§ 3, 4, 13,
14, 21 (`GKTG/Tarif.lean`, `GKTG/Amtshandlungen.lean`), Verordnung BGBl. II Nr. 133/2023, § 167 Abs 2 AußStrG, § 24 Abs 2
GGG.

## Nicht modelliert

* Umsatzsteuer und Barauslagen (§ 10 GKTG), die Pauschalgebühr des Gerichts (§ 24 GGG, Tarifpost 7) und die Kosten eines
  Sachverständigen.
* Ob der Notar eine Erhöhung nach § 5 Abs 1 beantragt (das Unternehmen könnte die Amtshandlung schwieriger machen) und ob
  das Gericht sie gewährt: Wertung, im Fall nicht angenommen.
* Wie der Ersatz zu berechnen ist, wenn die Kinder ungleich erben oder Vermächtnisse bestehen.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Faelle.Verlassenschaftsgebuehr

open GKTG.Tarif GKTG.Amtshandlungen

/-- Die Verlassenschaft des Falls (Cent): Wohnung zum dreifachen Einheitswert und Sparbuch als Aktiven, das Unternehmen
    mit seinen Betriebsschulden, der Konsumkredit als übrige Schulden. -/
def verlassenschaft : Verlassenschaft :=
  ⟨liegenschaftswert 4000000 none + 3000000, [⟨6000000, 5000000⟩], 2500000⟩

/-- Die Variante mit dem Schätzwert der Wohnung. -/
def verlassenschaftGeschaetzt : Verlassenschaft :=
  ⟨liegenschaftswert 4000000 (some 30000000) + 3000000, [⟨6000000, 5000000⟩], 2500000⟩

/-- Die Gebühr samt Zuschlag nach § 21 für die Todesfallaufnahme: Der Zuschlag kommt nur dazu, wenn die Erhöhung nach § 5 Abs 2
    feststeht (Beginn *beginnMinute* in Minuten nach Mitternacht, Samstag/Sonntag/Feiertag, Verlangen der Partei oder gerechtfertigte
    Gründe als Wertung); ist die Erhöhung offen, ist es auch die Rechnung (`none`). -/
def rechnung (v : Verlassenschaft) (beginnMinute : Nat) (samstagSonntagFeiertag verlangen : Bool) (gerechtfertigt : Grundlagen.Wertung.Wertung) :
    Option Nat :=
  match erhoehungUmHaelfte beginnMinute samstagSonntagFeiertag verlangen gerechtfertigt with
  | .ja => (zuschlag21 .vo2023 false (bemessungsgrundlage v) .todesfallaufnahme).map (gebuehr13 .vo2023 (bemessungsgrundlage v) + ·)
  | .nein => some (gebuehr13 .vo2023 (bemessungsgrundlage v))
  | .offen => none

/-- Das Verfahren endet im Jänner 2027: Es gelten die Beträge der Verordnung 2023. -/
theorem stand_fall : standAm ⟨2027, 1, 15⟩ = some .vo2023 := by decide

/-- Bemessungsgrundlage 165 000 Euro: Wohnung 120 000, Sparbuch 30 000, Unternehmen 15 000 (ein Viertel von 60 000, mehr
    als 60 000 minus 50 000). -/
theorem bemessung_fall :
    liegenschaftswert 4000000 none = 12000000 ∧ unternehmenswert 6000000 5000000 = 1500000 ∧
    bemessungsgrundlage verlassenschaft = 16500000 := by decide

/-- Die Gebühr: 3 309,40 Euro nach § 13 Abs 1; die Todesfallaufnahme allein hätte 640,30 Euro gekostet, die Hälfte
    (aufgerundet) 320,20 Euro; zusammen 3 629,60 Euro. Die Samstagsregel greift, weil die Kinder es verlangt haben (ohne Samstag bleibt es bei 3 309,40 Euro; am Samstag ohne Verlangen hängt es an den gerechtfertigten Gründen, einer Wertung, die der Fall offen lässt). -/
theorem gebuehr_fall :
    gebuehr13 .vo2023 16500000 = 330940 ∧ gebuehr14 .vo2023 16500000 = 64030 ∧
    zuschlag21 .vo2023 false 16500000 .todesfallaufnahme = some 32020 ∧ rechnung verlassenschaft 600 true true .offen = some 362960 ∧
    erhoehungUmHaelfte 600 true true .offen = .ja ∧ rechnung verlassenschaft 600 false false .offen = some 330940 ∧
    rechnung verlassenschaft 600 true false .offen = none ∧ rechnung verlassenschaft 600 true false .ja = some 362960 ∧
    rechnung verlassenschaft 600 true false .nein = some 330940 := by decide

/-- Variante: Bemessungsgrundlage 345 000 Euro, Gebühr 4 694,40 Euro, mit Zuschlag 5 363,30 Euro, 1 733,70 Euro mehr als
    mit dem dreifachen Einheitswert. -/
theorem variante_schaetzwert :
    bemessungsgrundlage verlassenschaftGeschaetzt = 34500000 ∧ gebuehr13 .vo2023 34500000 = 469440 ∧
    rechnung verlassenschaftGeschaetzt 600 true true .offen = some 536330 ∧ 536330 - 362960 = 173370 := by
  decide

/-- Ersatz: Kind B zahlt 3 629,60 Euro und fordert von A und C je ein Drittel, 1 209,86 Euro (abgerundet); alle drei Kinder
    sind als Erben zahlungspflichtig (Lesart des Modells, `zahlungspflichtig`). Das Ergebnis hängt nur am Verhältnis der Erbteile
    (ein Drittel); die Eingaben 10 000 000 und 30 000 000 Cent sind Erbteilswerte, nicht die Bemessungsgrundlage. -/
theorem ersatz_fall :
    (rechnung verlassenschaft 600 true true .offen).map (fun g => ersatz g 10000000 30000000) = some 120986 ∧ zahlungspflichtig .erbe = .ja := by decide

end AustrianLawLean.Faelle.Verlassenschaftsgebuehr
