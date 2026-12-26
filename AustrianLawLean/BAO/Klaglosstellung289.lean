import AustrianLawLean.BAO.Entscheidung278
import AustrianLawLean.BAO.Fristen

/-!
# Aufhebung eigener Erkenntnisse und Beschlüsse durch das Verwaltungsgericht (§ 289 BAO)

Fassung: RIS, geltende Fassung am 26. Dezember 2026, CC BY 4.0, Bundesabgabenordnung (Gesetzesnummer `10003940`):
§ 289 (`NOR40145123`). Frühere Fassungen sind nicht gelesen.

Zitate:
* **§ 289 Abs 1 BAO:** „Das Verwaltungsgericht kann Erkenntnisse und Beschlüsse nur aufheben, wenn sie beim
  Verwaltungsgerichtshof mit Revision oder beim Verfassungsgerichtshof mit Beschwerde angefochten sind,“
* **§ 289 Abs 2 BAO:** „Eine Aufhebung (Abs. 1) darf in jedem Beschwerdeverfahren nur einmal erfolgen.“ „Sie ist
  bis zum Ablauf von fünf Jahren ab Bekanntgabe (§ 97) des angefochtenen Erkenntnisses bzw. Beschlusses
  zulässig.“
* **§ 289 Abs 3 BAO:** „Durch die Aufhebung tritt das Verfahren in die Lage zurück, in der es sich vor Erlassung
  des aufgehobenen Erkenntnisses bzw. Beschlusses befunden hat.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfrage am 26. Dezember 2026 beim VwGH, Rechtssätze, Norm ohne Absatzangabe (`BAO §289`): 637 Treffer,
großteils zur früheren Berufung. Nicht alle Treffer sind gelesen; angeführt sind die folgenden.
* **VwGH Ra 2026/13/0027** (`ECLI:AT:VWGH:2026:RA2026130027.L03`, 25. Juni 2026): »Nach § 289 BAO kann das VwG
  Erkenntnisse und Beschlüsse nur aufheben, wenn sie beim VwGH mit Revision oder beim VfGH mit Beschwerde
  angefochten sind und eine der in § 289 Abs. 1 lit. a bis d BAO genannten Voraussetzungen zutrifft.« Die
  Regelung ist abschließend; für § 299 bleibt kein Raum.
* **VwGH Ra 2024/13/0116** (`ECLI:AT:VWGH:2026:RA2024130116.L01`, 9. Jänner 2026): »Ein Fall der formellen
  Klaglosstellung liegt u. a. dann vor, wenn die angefochtene Entscheidung aus dem Rechtsbestand beseitigt
  wurde«.

## Spannungen

Keine belegte Spannung. **Wortlautfragen:**
* Die fünf Jahre des § 289 Abs 2 sind eine Höchstfrist. Fällt ihr letzter Tag auf einen freien Tag, ist offen,
  ob er sich nach § 108 Abs 3 BAO verschiebt (`aufhebungZulaessig289`).

## Befunde

* **Das Gericht kann sein Erkenntnis nur aufheben, solange eine Revision oder Verfassungsbeschwerde dagegen
  läuft, nur einmal und nur fünf Jahre lang (`bao289_aufhebung_beispiele`).**

**Annahmen:** Ob angefochten ist, ob ein Grund der lit a bis d vorliegt, ob schon einmal aufgehoben wurde und wann
bekanntgegeben wurde, sind Eingaben. Ob aufgehoben wird, steht im Ermessen. Zuständig ist, wer entschieden hat
(§ 272 Abs 5, `BAO.Gerichtsverfahren268.berichtigt`). Das Finanzstrafverfahren hat mit § 170 FinStrG eine eigene
Regel (`FinStrG.Beschwerdeverfahren`), die hier nicht gilt.

## Nicht modelliert

* Die Folgen der Aufhebung für das Verfahren vor dem VwGH oder VfGH (Klaglosstellung, Kosten).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 289 BAO, VwGH Ra 2026/13/0027 | `bao289_aufhebung_beispiele`, `bao289_zurueck_in_die_lage`

namespace AustrianLawLean.BAO.Klaglosstellung289

open AustrianLawLean.AVG.Fristen
open AustrianLawLean.BAO.Fristen
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- Die Gründe des § 289 Abs 1. -/
structure Grund where
  /-- lit a: Rechtswidrigkeit des Inhaltes. -/
  inhalt : Wertung
  /-- lit b: unzuständiges Gericht, unberufenes Organ oder unrichtig zusammengesetzter Senat. -/
  unzustaendig : Wertung
  /-- lit c: Sachverhalt in einem wesentlichen Punkt unrichtig oder aktenwidrig. -/
  sachverhalt : Wertung
  /-- lit d: Verfahrensvorschriften außer Acht gelassen, bei deren Einhaltung anders entschieden worden wäre. -/
  verfahren : Wertung

/-- § 289 Abs 1: Liegt einer der vier Gründe vor?
    * @key 10003940/p289/abs1/lita
    * @key 10003940/p289/abs1/litb
    * @key 10003940/p289/abs1/litc
    * @key 10003940/p289/abs1/litd -/
def grundLiegtVor (g : Grund) : Wertung := ((g.inhalt.oder g.unzustaendig).oder g.sachverhalt).oder g.verfahren

/-- § 289 Abs 1 und 2 BAO: Darf das Verwaltungsgericht am Tag `am` aufheben? `angefochten`: Revision beim VwGH
    oder Beschwerde beim VfGH; `bereitsAufgehoben`: in diesem Beschwerdeverfahren schon einmal.
    * @key 10003940/p289/abs1/satz1
    * @key 10003940/p289/abs2/satz1
    * @key 10003940/p289/abs2/satz2 -/
def aufhebungZulaessig289 (k : Kalender) (angefochten bereitsAufgehoben : Bool) (g : Grund) (bekanntgabe : Datum)
    (am : Tag) : Wertung :=
  if !angefochten || bereitsAufgehoben then .nein
  else if fristEnde k (.jahre 5) bekanntgabe < am then .nein
  else (grundLiegtVor g).und
    (if am ≤ rohEnde (.jahre 5) bekanntgabe then .ja else .offen)

/-- § 289: Bekanntgabe 3. März 2027: fünf Jahre bis 3. März 2032. Ohne Anfechtung, beim zweiten Mal und ohne Grund
    geht es nicht. Bekanntgabe 6. März 2027: der 6. März 2032 ist ein Samstag, der Tag danach offen.
    * @key 10003940/p289/abs2/satz2 -/
theorem bao289_aufhebung_beispiele :
    let g : Grund := ⟨.ja, .nein, .nein, .nein⟩
    aufhebungZulaessig289 kalender2026 true false g ⟨2027, 3, 3⟩ (tagNr 2032 3 3) = .ja ∧
    aufhebungZulaessig289 kalender2026 true false g ⟨2027, 3, 3⟩ (tagNr 2032 3 4) = .nein ∧
    aufhebungZulaessig289 kalender2026 false false g ⟨2027, 3, 3⟩ (tagNr 2027 6 1) = .nein ∧
    aufhebungZulaessig289 kalender2026 true true g ⟨2027, 3, 3⟩ (tagNr 2027 6 1) = .nein ∧
    aufhebungZulaessig289 kalender2026 true false ⟨.nein, .nein, .nein, .nein⟩ ⟨2027, 3, 3⟩ (tagNr 2027 6 1)
      = .nein ∧
    aufhebungZulaessig289 kalender2026 true false ⟨.nein, .offen, .nein, .nein⟩ ⟨2027, 3, 3⟩ (tagNr 2027 6 1)
      = .offen ∧
    aufhebungZulaessig289 kalender2026 true false ⟨.nein, .nein, .nein, .ja⟩ ⟨2027, 3, 3⟩ (tagNr 2027 6 1) = .ja ∧
    aufhebungZulaessig289 kalender2026 true false g ⟨2027, 3, 6⟩ (tagNr 2032 3 8) = .offen := by
  decide +kernel

/-- § 289 Abs 3 BAO: Durch die Aufhebung tritt das Verfahren in die Lage vor der Erlassung zurück.
    * @key 10003940/p289/abs3 -/
theorem bao289_zurueck_in_die_lage :
    Entscheidung278.lageNach true = .vorErlassungDesBescheides ∧
    Entscheidung278.lageNach false = .unveraendert := by decide

end AustrianLawLean.BAO.Klaglosstellung289
