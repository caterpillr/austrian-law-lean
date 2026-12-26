import AustrianLawLean.ABGB.VerjaehrungSchadenersatz
import AustrianLawLean.ABGB.VerjaehrungHemmung

/-!
# Fall 4.14: Der Wasserschaden, der Sonntag und die Vergleichsgespräche

## Sachverhalt

Frau Berger lässt im Juni 2022 vom Installateur Huber die Heizungsleitung in ihrem Haus neu verlegen; das
Werk wird am 1. Juli 2022 übergeben. Am 1. September 2023 tritt im Keller Wasser aus (der Schaden), am
15. September 2023 weiß sie, dass die Leitung von der Firma Huber stammt. Woran es lag, erfährt sie erst
durch das Gutachten eines Sachverständigen am 6. Dezember 2023: eine falsch verpresste Verbindung. Ihr
Bekannter hätte schon am 1. Oktober 2023 die Ursache mit einem einfachen Anruf beim Hersteller erfahren
können; ob ihr das zuzumuten war („ohne nennenswerte Mühe“), ist offen. Von Februar bis 5. Dezember 2026 führt
sie mit Huber Vergleichsgespräche, dann bricht Huber sie ab. Heute ist Sonntag, der 6. Dezember 2026.

Bis wann kann Frau Berger Schadenersatz einklagen? Hilft ihr, dass das Fristende auf einen Sonntag fällt? Was
bringen die Vergleichsgespräche? Und wie steht es mit der Gewährleistung für das Werk?

## Was der Fall zeigt

* **Die Frist läuft ab der Kenntnis der Ursache (`frist_ab_ursache`):** Nach der engen Lesart des § 1489 ABGB
  (nur Schaden und Schädiger müssen bekannt sein, 15. September 2023) wäre die Klage seit 15. September 2026 verjährt; nach der
  Rechtsprechung (RS0034951) beginnt die Frist erst mit der Kenntnis der Ursache und endet mit Ablauf des
  6. Dezember 2026. Wäre die Erkundigung zumutbar gewesen (RS0034327), begänne sie schon am 1. Oktober 2023 und
  Frau Berger wäre seit 1. Oktober 2026 verjährt.
* **Sonntag (`sonntag_rettet`):** Das Fristende fällt auf den Sonntag; die Klage am Montag, 7. Dezember 2026, ist
  nach der Rechtsprechung (RS0017550) rechtzeitig, nach dem Wortlaut des § 903 Satz 3 allein nicht. Ein
  Samstag hätte nach dem bloßen Wortlaut des § 903 Satz 3 nichts verschoben (`endeRsp`); nach Art 5 des Fristenübereinkommens
  (Voreinstellung des Zivilrechts, `ABGB.VerjaehrungHemmung.endeZivil`) rückte auch ein Ende am Samstag auf den Montag.
* **Vergleichsgespräche (`vergleich_einrede_unwirksam`):** Sie hemmen den Fristlauf nicht (RS0034636). Käme die
  Klage erst am 20. Dezember 2026, wäre die Frist abgelaufen; weil die Gespräche aber bis kurz vor dem Fristende
  liefen (RS0034501) und die Klage zwei Wochen nach dem Abbruch am 5. Dezember kommt (im Fall als angemessen
  angenommen), nimmt die Rechtsprechung eine Ablaufhemmung an (RS0034518): Huber könnte sich nach RS0034942
  nicht wirksam auf die Verjährung berufen. Nach fünf Monaten wäre das nicht mehr so.
* **Gewährleistung (`gewaehrleistung_verjaehrt`):** Das Werk an einer unbeweglichen Sache hat drei Jahre
  Gewährleistungsfrist (bis 1. Juli 2025) und nach § 933 Abs 3 drei Monate Verjährung (bis 1. Oktober 2025). Die
  Gewährleistungsrechte sind verjährt, der Schadenersatz (Mangelfolgeschaden) nicht.

## Verwendete Normen

RIS, geltende Fassung am 6. Dezember 2026, CC BY 4.0. Der Wortlaut steht in den importierten Modulen:
ABGB § 903 (`NOR12018627`), § 933 (`NOR40237220`), § 1489 (`NOR12019236`), § 1494 (`NOR40217803`), § 1497
(`NOR12019245`); Rechtsprechung RS0034951, RS0034327, RS0034636, RS0034518, RS0034501, RS0034942 und RS0017550.

## Nicht modelliert

* Ob § 933 ABGB auf den Werkvertrag anwendbar ist (die Verweisung des Werkvertragsrechts auf die Gewährleistung
  wurde nicht gelesen) und ob die Gewährleistungsfrist beim Werk an der Heizung drei oder zwei Jahre beträgt.
* Ob Huber haftet (Verschulden, Kausalität, § 933a), Schadenshöhe, Mitverschulden, Anerkenntnis durch die
  Verhandlungen, Zugang der Klage bei Gericht, Beweislast für den Beginn (RS0034456).
* Ob Vergleichsgespräche als stillschweigendes Anerkenntnis nach § 1497 zu werten sind (Wertung im Einzelfall).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Fall 4.14: Wasserschaden, Sonntag, Vergleichsgespräche, §§ 903, 933, 1489 ABGB | `frist_ab_ursache`, `sonntag_rettet`, `vergleich_einrede_unwirksam`, `gewaehrleistung_verjaehrt`

namespace AustrianLawLean.Faelle.Wasserschaden

open ABGB.VerjaehrungSchadenersatz ABGB.VerjaehrungHemmung AVG.Fristen

/-- Frau Bergers Schadenersatzanspruch gegen die Firma Huber. -/
def berger : Fall :=
  { handlung := ⟨2022, 6, 1⟩, schadenseintritt := ⟨2023, 9, 1⟩,
    schaden := { tatsaechlich := some ⟨2023, 9, 15⟩ },
    schaediger := { tatsaechlich := some ⟨2023, 9, 15⟩ },
    ursache := { tatsaechlich := some ⟨2023, 12, 6⟩ },
    geburt := .volljaehrig,
    hindernis := .keines }

/-- Letzter Tag der Klagefrist nach dem Grundmodell (ohne Verschiebung); an `ende berger` gebunden durch
    `frist_ab_ursache` (`ende berger = some endeOhneVerschiebung`). -/
def endeOhneVerschiebung : Tag := tagNr 2026 12 6

/-- Letzter Tag der Klagefrist nach der Rechtsprechung, mit Verschiebung nach § 903 Satz 3. -/
def endeRsp : Tag := endeMitFeiertag kalender2026 endeOhneVerschiebung

/-- Teil 1: Nach der engen Lesart endete die kurze Frist am 15. September 2026; mit der Ursache (RS0034951) am
    6. Dezember 2026; wäre die Ursache schon am 1. Oktober 2023 zumutbar zu erfahren gewesen, am
    1. Oktober 2026. Die 30 Jahre enden erst 2052. -/
theorem frist_ab_ursache :
    (kenntnisWortlaut berger).map (fun k => ABGB.Verjaehrung.endeNach 3 k) = some (tagNr 2026 9 15) ∧
    kurzEnde berger = some (tagNr 2026 12 6) ∧
    kurzEnde { berger with ursache := { tatsaechlich := some ⟨2023, 12, 6⟩, beiErkundigung := some ⟨2023, 10, 1⟩ } }
      = some (tagNr 2026 10 1) ∧
    langEnde berger = some (tagNr 2052 6 1) ∧
    ABGB.VerjaehrungSchadenersatz.ende berger = some endeOhneVerschiebung := by
  decide

/-- Teil 2: Das Ende (6. Dezember 2026) ist ein Sonntag; die Klage am Montag ist nach der Rechtsprechung
    rechtzeitig, am Dienstag (8. Dezember, Feiertag, aber nach dem Montag) nicht mehr, und nach dem Wortlaut allein
    ist der Montag schon zu spät. -/
theorem sonntag_rettet :
    wtNr endeOhneVerschiebung = 6 ∧ endeRsp = tagNr 2026 12 7 ∧
    rechtzeitigWortlaut endeOhneVerschiebung (tagNr 2026 12 7) = false ∧
    rechtzeitigRsp kalender2026 endeOhneVerschiebung (tagNr 2026 12 7) = true ∧
    rechtzeitigRsp kalender2026 endeOhneVerschiebung (tagNr 2026 12 8) = false := by
  decide

/-- Teil 3: Die Gespräche ändern das Ende nicht. Klage am Montag: rechtzeitig. Klage am 20. Dezember 2026, drei
    Wochen nach dem Abbruch (angenommen: angemessen): verjährt, aber die Verjährungseinrede ist nicht wirksam.
    Klage fünf Monate später (nicht angemessen) oder ohne die Gespräche: Der Einwand greift durch. -/
theorem vergleich_einrede_unwirksam :
    klageFolge endeRsp (tagNr 2026 12 7) true true = .rechtzeitig ∧
    klageFolge endeRsp (tagNr 2026 12 20) true true = .verjaehrtEinredeUnwirksam ∧
    klageFolge endeRsp (tagNr 2027 4 30) true false = .verjaehrtEinwandGreift ∧
    klageFolge endeRsp (tagNr 2026 12 20) false true = .verjaehrtEinwandGreift := by
  decide

/-- Teil 4: Das Werk wurde am 1. Juli 2022 übergeben. Die Gewährleistungsfrist (unbewegliche Sache, drei Jahre)
    endete am 1. Juli 2025, die Verjährung am 1. Oktober 2025; der Schadenersatzanspruch läuft noch (Ende
    nicht vor dem heutigen Tag). -/
theorem gewaehrleistung_verjaehrt :
    gewaehrleistungEnde .unbeweglich ⟨2022, 7, 1⟩ = tagNr 2025 7 1 ∧
    verjaehrungEnde .unbeweglich ⟨2022, 7, 1⟩ = tagNr 2025 10 1 ∧
    verjaehrungEnde .unbeweglich ⟨2022, 7, 1⟩ < tagNr 2026 12 6 ∧
    ABGB.VerjaehrungSchadenersatz.ende berger = some (tagNr 2026 12 6) := by
  decide

/-- Teil 2, Gegenprobe mit Art 5 EuFrÜb (`ABGB.VerjaehrungHemmung.endeZivil`, Issue #932): Für dieses Ende am Sonntag ergibt die Regel des Zivilrechts denselben Montag wie `endeRsp`. -/
theorem sonntag_art5_derselbe_tag :
    ABGB.VerjaehrungHemmung.endeZivil Grundlagen.Fristende.argKalender endeOhneVerschiebung = .am endeRsp := by
  decide +kernel

end AustrianLawLean.Faelle.Wasserschaden
