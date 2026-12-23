import AustrianLawLean.AHG.Haftung
import AustrianLawLean.VwGVG.Beschwerde

/-!
# Fall 7.11: Der rechtswidrige Bescheid und die versäumte Beschwerde

## Sachverhalt

Carla Hofer betreibt in Linz ein Lokal mit einem Gastgarten. Die Bezirksverwaltungsbehörde untersagt ihr
mit Bescheid, der ihr am Freitag, dem 9. Oktober 2026, zugestellt wird, den weiteren Betrieb der Anlage;
der Bescheid stützt sich auf eine Lärmmessung, die für die Anlage gar nicht gilt. Die Rechtsansicht der
Behörde ist nach dem Sachverhalt unvertretbar, das zuständige Organ, der Sachbearbeiter Huber, hat leicht
fahrlässig gehandelt. Das Lokal bleibt ab 12. Oktober geschlossen; der Verdienstentgang beträgt rund
1 000 Euro pro Woche.

**Variante A:** Hofer lässt die Beschwerdefrist verstreichen und meldet sich erst am 7. Dezember
(acht Wochen Stillstand seit dem 12. Oktober, 8 000 Euro). Kann sie jetzt Amtshaftung verlangen?

**Variante B:** Hofer erhebt am 2. November Beschwerde an das Verwaltungsgericht; es hebt den Bescheid am
20. November auf. Der Schaden bis dahin (sechs Wochen, 6 000 Euro) war auch mit der Beschwerde nicht mehr
zu vermeiden. Zahlt der Rechtsträger?

**Variante C:** Hofer verliert mit ihrer Beschwerde, geht zum Verwaltungsgerichtshof und dieser
bestätigt den Bescheid. Sie will nun das Erkenntnis des Verwaltungsgerichtshofs zur Grundlage einer
Amtshaftungsklage machen.

**Variante D:** Hofer möchte in Variante B nicht den Rechtsträger, sondern Huber persönlich klagen. Und:
Kann der Rechtsträger sich bei Huber das Geld wiederholen?

**Variante E:** Wie ist es mit der Aufforderung nach § 8 AHG, die Hofer am 5. Dezember 2026 schickt, und
mit der Verjährung?

## Was der Fall zeigt

* **Die versäumte Beschwerde kostet den ganzen Schaden (A):** Ein rechtswidriger, schuldhaft
  erlassener Bescheid reicht für die Amtshaftung nicht. Die Beschwerdefrist von vier Wochen
  (`VwGVG/Beschwerde.lean`) endete am 6. November 2026; Hofer hat sie nicht genützt, obwohl die
  Beschwerde den Schaden hätte abwenden können (§ 2 Abs 2 AHG). Das setzt nach OGH RS0027565 und RS0052920
  voraus, dass die Beschwerde nicht offenbar aussichtslos war und das Unterlassen sorglos war; beides ist
  hier ausdrücklich angenommen (`offenbarAussichtslos := .nein`, `sorglos := .ja`; ohne Sorglosigkeit bliebe
  der Ersatz voll: `ohne_sorglosigkeit_voller_ersatz`, bei offener Wertung meldet das Modell
  `rettungspflichtOffen`). Es gibt keinen Ersatz
  (`variante_a_versaeumte_beschwerde`). Wäre nur ein Teil des Schadens abwendbar gewesen, bliebe der
  Rest ersatzfähig (`teilweise_abwendbar` im Modul).
* **Mit Beschwerde ist der unvermeidbare Schaden ersetzbar (B):** Der Schaden bis zur Aufhebung
  war auch mit der Beschwerde nicht zu vermeiden. Der Rechtsträger haftet für 6 000 Euro
  (`variante_b_beschwerde_erhoben`); dass die Beschwerde fristgerecht war, zeigt die Prüfung nach § 7
  VwGVG.
* **Ein Höchstgericht begründet keine Amtshaftung (C):** Aus einem Erkenntnis des VwGH kann ein
  Ersatzanspruch nicht abgeleitet werden (§ 2 Abs 3 AHG, `variante_c_erkenntnis`).
* **Nur der Rechtsträger ist klagbar (D):** Das Organ haftet dem Geschädigten nicht (§ 1 Abs 1, § 9
  Abs 5 AHG); der OGH lässt auch den Umweg über das allgemeine bürgerliche Recht nicht zu (RS0022989).
  Das ist der Unterschied zur Haftung eines Privaten nach § 1295 ABGB, der selbst klagbar wäre. Der
  Rechtsträger kann bei Huber nur bei Vorsatz oder grober Fahrlässigkeit Rückersatz verlangen; bei
  leichter Fahrlässigkeit nicht (`variante_d_organ_und_regress`).
* **Aufforderung und Verjährung (E):** Die Aufforderung nach § 8 Abs 1 AHG ist eine Sollvorschrift: Wer
  klagt, ohne aufzufordern, riskiert nur die Kosten, wenn der Rechtsträger sofort anerkennt (§ 8 Abs 2).
  Die Verjährung endet drei Jahre nach Kenntnis (9. Oktober 2029); die Aufforderung hemmt, antwortet der
  Rechtsträger am 20. Dezember eindeutig, um 15 oder, mit dem Tag des Zugangs, 16 Tage; ob er mitzählt, ist
  offen (`variante_e_aufforderung_und_verjaehrung`).

## Verwendete Normen

RIS, geltende Fassung am 5. Dezember 2026, CC BY 4.0. Der Wortlaut steht in den importierten Modulen:
AHG §§ 1, 2, 3, 6, 8 und 9 (`NOR40148282`, `NOR40148283`, `NOR40148284`, `NOR40153328`, `NOR40270761`,
`NOR12014359`); VwGVG § 7 (siehe `VwGVG/Beschwerde.lean`); ABGB §§ 1294, 1295 (siehe
`ABGB/Schadenersatz.lean`).

## Nicht modelliert

* Ob die Behörde in Vollziehung der Gesetze handelte, rechtswidrig und schuldhaft (Vertretbarkeit der
  Rechtsansicht), ob der Verdienstentgang ein ersatzfähiger Schaden ist und in welcher Höhe, und welcher
  Teil des Schadens vermeidbar war (Eingaben, hier angenommen) sowie ob die Beschwerde offenbar aussichtslos
  (`offenbarAussichtslos`, RS0052920) und ihr Unterlassen sorglos (`sorglos`, RS0027565) war (Wertungen,
  hier ausdrücklich angenommen).
* Die aufschiebende Wirkung der Beschwerde und die Frage, ob die Beschwerde den Schaden früher beendet
  hätte, die Revision an den VwGH, die Bindung des Amtshaftungsgerichts an die Entscheidung des VwGH
  (RS0050218).
* Mitverschulden (§ 1304 ABGB), Höhe der Mäßigung des Rückersatzes (§ 3 Abs 2 AHG, § 2 Abs 2 DHG),
  Feiertage bei der Berechnung der Fristen im AHG.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Fall 7.11: AHG §§ 1, 2, 3, 6, 8, 9, VwGVG § 7 | `variante_a_versaeumte_beschwerde`, `variante_c_erkenntnis`, `variante_d_organ_und_regress`

namespace AustrianLawLean.Faelle.Betriebsuntersagung

open AustrianLawLean.AHG.Haftung
open AustrianLawLean.AVG.Fristen
open AustrianLawLean.VwGVG.Beschwerde
open AustrianLawLean.Grundlagen.Fristende (argKalender)

/-- Zustellung des Bescheids: Freitag, 9. Oktober 2026. -/
def zustellung : Tag := tagNr 2026 10 9

/-- Der Sachverhalt von Variante A: Vollziehung, rechtswidrig, leicht fahrlässig, Schaden 8 000 Euro,
    der ganze Schaden war durch die Beschwerde abwendbar (Annahme), keine Beschwerde. Annahmen zu den
    Wertungen des § 2 Abs 2 AHG (RS0052920, RS0027565): die Beschwerde war nicht offenbar aussichtslos
    (`offenbarAussichtslos := .nein`), das Unterlassen war sorglos (`sorglos := .ja`). -/
def a : Sachverhalt :=
  { vollziehung := true, rechtswidrig := true, verschulden := .leicht, schadenCent := 800000,
    abwendbarCent := 800000, rechtsmittelErgriffen := false,
    offenbarAussichtslos := .nein, sorglos := .ja }

/-- Variante A: Die Beschwerdefrist von vier Wochen endete am Freitag, 6. November 2026; am 7. Dezember
    wäre die Beschwerde verspätet (VwGVG § 7 Abs 4). Weil Hofer die mögliche Beschwerde nicht ergriffen
    hat und der Schaden dadurch abwendbar war, besteht unter den genannten Annahmen (`offenbarAussichtslos
    := .nein`, `sorglos := .ja`) kein Amtshaftungsanspruch (§ 2 Abs 2 AHG); blieben diese Wertungen offen,
    meldet das Modell `rettungspflichtOffen`. -/
theorem variante_a_versaeumte_beschwerde :
    beschwerdefristEnde kalender2026 .bescheid zustellung = tagNr 2026 11 6 ∧
    zulaessigkeit kalender2026 .bescheid false (some zustellung) (tagNr 2026 12 7) = .verspaetet ∧
    pruefe a = .rettungspflichtVerletzt ∧
    pruefe { a with offenbarAussichtslos := .offen, sorglos := .offen } = .rettungspflichtOffen := by
  decide

/-- Variante B: Beschwerde am 2. November 2026 rechtzeitig; Schaden 6 000 Euro, nichts mehr
    vermeidbar; der Rechtsträger haftet für 6 000 Euro. -/
theorem variante_b_beschwerde_erhoben :
    zulaessigkeit kalender2026 .bescheid false (some zustellung) (tagNr 2026 11 2) = .zulaessig ∧
    pruefe { a with schadenCent := 600000, abwendbarCent := 0, rechtsmittelErgriffen := true }
      = .haftet 600000 := by
  decide

/-- Variante C: Aus dem Erkenntnis des VwGH kann ein Ersatzanspruch nicht abgeleitet werden (§ 2
    Abs 3 AHG), auch wenn sonst alle Voraussetzungen vorlägen. -/
theorem variante_c_erkenntnis :
    pruefe { a with rechtsmittelErgriffen := true, abwendbarCent := 0,
                    ausHoechstgerichtlichemErkenntnis := true } = .hoechstgerichtlichesErkenntnis := by
  decide

/-- Variante D: Klagbar ist nur der Rechtsträger, nicht Huber (§ 1 Abs 1, § 9 Abs 5 AHG). Der
    Rechtsträger kann bei leichter Fahrlässigkeit (Hubers Verschulden) keinen Rückersatz verlangen
    (§ 3 Abs 1); bei grober Fahrlässigkeit schon, mit Mäßigung nach Billigkeit (§ 3 Abs 2). Vorsatz:
    Rückersatz ohne Mäßigung. -/
theorem variante_d_organ_und_regress :
    klagbar .organ = false ∧ klagbar .rechtstraeger = true ∧
    regress .leicht = false ∧ regress .grob = true ∧ maessigungMoeglich .grob = true ∧
    regress .vorsatz = true ∧ maessigungMoeglich .vorsatz = false := by
  decide

/-- Variante E: Die Aufforderung am 5. Dezember 2026 gibt dem Rechtsträger bis 5. März 2027 Zeit; eine
    Klage am 6. März 2027 ist nicht vor Fristablauf. Ohne Aufforderung und mit sofortigem Anerkenntnis
    hätte er Kostenersatz nach § 45 ZPO (§ 8 Abs 2). Die Verjährung endet am 9. Oktober 2029 (drei
    Jahre ab Kenntnis); die Aufforderung mit eindeutiger Antwort am 20. Dezember 2026 hemmt um 15 oder, mit dem Tag
    des Zugangs, 16 Tage: Das Ende ist der 24. oder 25. Oktober 2029 (`offen`). -/
theorem variante_e_aufforderung_und_verjaehrung :
    let v : Verjaehrung := { kenntnis := some ⟨2026, 10, 9⟩, entstehung := ⟨2026, 10, 9⟩, strafbar := .nein }
    aufforderungsfristEnde ⟨2026, 12, 5⟩ = some (tagNr 2027 3 5) ∧
    klageVorFristablauf ⟨2026, 12, 5⟩ (tagNr 2027 3 6) = some false ∧
    kostenersatzNachParagraf45 false false false true = true ∧
    klagefrist v .zivilrecht (argKalender .offen) = some (.am (tagNr 2029 10 9)) ∧
    klagefrist { v with aufforderung := some ⟨2026, 12, 5⟩, antwort := some ⟨tagNr 2026 12 20, .ja⟩ } .zivilrecht (argKalender .offen)
      = some (.offen (tagNr 2029 10 24) (tagNr 2029 10 25)) := by
  decide +kernel

end AustrianLawLean.Faelle.Betriebsuntersagung
