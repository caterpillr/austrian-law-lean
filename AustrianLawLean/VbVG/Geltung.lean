import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.StGB.UebergangUrteilsregel
import AustrianLawLean.StGB.Geltungsbereich

/-!
# Inkrafttreten, Fassungen und Übergang (§§ 28 bis 31, Art. 24 VbVG)

Fassung: RIS, geltende Fassung am 30. Dezember 2026. Verbandsverantwortlichkeitsgesetz (Gesetzesnummer `20004425`): § 28
(`NOR40283201`), § 29 (`NOR40071360`), § 30 (`NOR40071361`), § 31 (`NOR40270752`), Art. 24 (`NOR40095500`).

Zitate:
* **§ 28 VbVG:**
  * § 28 Abs 1 VbVG: „Dieses Bundesgesetz tritt mit 1. Jänner 2006 in Kraft.“
  * § 28 Abs 2 VbVG: „Die Bestimmungen der §§ 1 Abs. 2, 13 Abs. 2, 14 Abs. 3, 15 Abs. 1 und 2, 16 Abs. 1, 17 Abs. 1, 19 Abs. 1 und 2, 20, 21 Abs. 2, 23, 25 und 26 Abs. 1 und 2 in der Fassung des Bundesgesetzes BGBl. I Nr. 112/2007 treten mit 1. Jänner 2008 in Kraft.“
  * § 28 Abs 3 VbVG: „§ 27 Abs. 1 in der Fassung des Bundesgesetzes BGBl. I Nr. 26/2016 tritt mit 1. August 2016 in Kraft.“
  * § 28 Abs 4 VbVG: „§ 4 Abs. 4 in der Fassung des Bundesgesetzes BGBl. I Nr. 100/2023 tritt mit 1. September 2023 in Kraft.“
  * § 28 Abs 5 VbVG: „§ 4 Abs. 3 und 4, § 4a sowie § 4b samt Überschriften in der Fassung des Bundesgesetzes BGBl. I Nr. 109/2026 treten mit dem der Kundmachung folgenden Tag in Kraft.“ (Ausgegeben am 23. Dezember 2026, also seit 24. Dezember 2026.)
* **§ 29 VbVG:**
  * § 29 Abs 1 VbVG: „Verweisungen in diesem Gesetz auf andere Rechtsvorschriften des Bundes sind als Verweisungen auf die jeweils geltende Fassung zu verstehen.“
  * § 29 Abs 2 Satz 1 VbVG: „Soweit in diesem Gesetz personenbezogene Bezeichnungen nur in männlicher Form angeführt sind, beziehen sie sich auf Frauen und Männer in gleicher Weise.“
  * § 29 Abs 2 Satz 2 VbVG: „Bei der Anwendung auf bestimmte Personen ist die jeweils geschlechtsspezifische Form zu verwenden.“
* **§ 30 VbVG:** „Mit der Vollziehung dieses Bundesgesetzes ist die Bundesministerin für Justiz betraut.“
* **§ 31 VbVG:** „Dieses Bundesgesetz dient der Umsetzung von folgenden Bestimmungen des Unionsrechts:“ (es folgen zwölf Richtlinien).
* **Art. 24 (BGBl I Nr. 112/2007) Satz 1:** „Die durch dieses Bundesgesetz geänderten Strafbestimmungen sind in Strafsachen nicht anzuwenden, in denen vor ihrem Inkrafttreten das Urteil in erster Instanz gefällt worden ist.“
* **Art. 24 Satz 2:** „Nach Aufhebung eines Urteils infolge Nichtigkeitsbeschwerde, Berufung, Wiederaufnahme oder Erneuerung des Strafverfahrens oder infolge eines Einspruchs ist jedoch im Sinne der §§ 1, 61 StGB vorzugehen.“
* **§ 1 Abs 1 StGB** (`NOR12029542`): „Eine Strafe oder eine vorbeugende Maßnahme darf nur wegen einer Tat verhängt werden, die unter eine ausdrückliche gesetzliche Strafdrohung fällt und schon zur Zeit ihrer Begehung mit Strafe bedroht war.“
* **§ 61 StGB** (`NOR12029604`): „Die Strafgesetze sind auf Taten anzuwenden, die nach dem Inkrafttreten begangen worden sind. Auf früher begangene Taten sind sie dann anzuwenden, wenn die Gesetze, die zur Zeit der Tat gegolten haben, für den Täter in ihrer Gesamtauswirkung nicht günstiger waren.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 24. Dezember 2026 (Rechtssätze zur Norm): § 28 0 Treffer, § 29 0, § 30 0, § 31 0.

## Befunde

* **Befund:** Für Taten vor dem 1. Jänner 2006 gibt es keine Verbandsgeldbuße, auch wenn das Verfahren heute geführt wird
  (`vbvgTatErfasst_stichtag`).
* **Befund:** Viele Regeln dieses Gesetzes rechnet das Modell ohne Datum; sie gelten für den heutigen Fall. Ob das Gesetz die Tat
  überhaupt erfasst, ist vorher zu prüfen (`vbvgTatErfasst`).

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **Art. 24 spricht von „Strafbestimmungen“.** BGBl I 112/2007 hat vor allem Verfahrensvorschriften des VbVG geändert. Ob sie
  „Strafbestimmungen“ sind, sagt der Artikel nicht; `vbvgArt24` gibt die Regel nur für Bestimmungen an, die als
  Strafbestimmung angenommen werden.

**Annahmen:** Die Fassungsgrenzen folgen § 28: Stammgesetz seit 1. Jänner 2006, die Änderungen nach Abs 2 seit 1. Jänner 2008,
§ 27 Abs 1 seit 1. August 2016, § 4 Abs 4 (früher die Tagessatzgrenzen, heute § 4b Abs 2) seit 1. September 2023, die zwei Modelle (§ 4 Abs 3 und 4, §§ 4a, 4b) seit 24. Dezember 2026. Vor 2006 gibt es das Gesetz nicht; für eine frühere Tat ist es
nach § 12 Abs 1 VbVG mit §§ 1, 61 StGB nicht günstiger als das frühere Recht und gilt daher nicht.

## Nicht modelliert

§ 29 (Verweisungen und Bezeichnungen), § 30 (Vollziehung), § 31 (Umsetzungshinweis); der Zeitpunkt der Tat bei Unterlassungen und
Dauerdelikten ist Eingabe (§ 67 Abs 1 StGB).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 28–31, Art 24 VbVG (Inkrafttreten, Fassungen, Übergang) | `vbvg_fassungsgrenzen`

namespace AustrianLawLean.VbVG.Geltung

open Grundlagen StGB.UebergangUrteilsregel

/-- Die Fassungsschritte, die § 28 nennt. -/
inductive Teil where
  | stamm
  /-- BGBl I 112/2007 (§ 28 Abs 2). -/
  | bgbl112_2007
  /-- BGBl I 26/2016 (§ 28 Abs 3). -/
  | bgbl26_2016
  /-- BGBl I 100/2023 (§ 28 Abs 4). -/
  | bgbl100_2023
  /-- BGBl I 109/2026 (§ 28 Abs 5): §§ 4 Abs 3 und 4, 4a, 4b. -/
  | bgbl109_2026
  deriving DecidableEq, Repr

/-- § 28: der Tag, ab dem der Fassungsschritt gilt.
    @key 20004425/p28/abs1, 20004425/p28/abs2, 20004425/p28/abs3, 20004425/p28/abs4, 20004425/p28/abs5 -/
def ab : Teil → Datum
  | .stamm => ⟨2006, 1, 1⟩
  | .bgbl112_2007 => ⟨2008, 1, 1⟩
  | .bgbl26_2016 => ⟨2016, 8, 1⟩
  | .bgbl100_2023 => ⟨2023, 9, 1⟩
  | .bgbl109_2026 => ⟨2026, 12, 24⟩

/-- Gilt der Fassungsschritt am Tag? -/
def gilt (f : Teil) (tag : Datum) : Bool := Datum.le (ab f) tag

/-- **Satz (§ 28):** Jeder Stichtag gilt an seinem Tag und am Tag davor noch nicht. -/
theorem vbvg_fassungsgrenzen :
    gilt .stamm ⟨2005, 12, 31⟩ = false ∧ gilt .stamm ⟨2006, 1, 1⟩ = true ∧
    gilt .bgbl112_2007 ⟨2007, 12, 31⟩ = false ∧ gilt .bgbl112_2007 ⟨2008, 1, 1⟩ = true ∧
    gilt .bgbl26_2016 ⟨2016, 7, 31⟩ = false ∧ gilt .bgbl26_2016 ⟨2016, 8, 1⟩ = true ∧
    gilt .bgbl100_2023 ⟨2023, 8, 31⟩ = false ∧ gilt .bgbl100_2023 ⟨2023, 9, 1⟩ = true ∧
    gilt .bgbl109_2026 ⟨2026, 12, 23⟩ = false ∧ gilt .bgbl109_2026 ⟨2026, 12, 24⟩ = true := by
  decide

/-- § 12 Abs 1 VbVG mit §§ 1 und 61 StGB: Kann der Verband wegen dieser Tat nach dem VbVG belangt werden? Vor dem 1. Jänner 2006
    gab es keine Verbandsgeldbuße. `letzterHandlungstag`: der Tag des Handelns (§ 67 Abs 1 StGB, `StGB.Geltungsbereich.tatzeit`). -/
def vbvgTatErfasst (letzterHandlungstag : Datum) : Bool := gilt .stamm (StGB.Geltungsbereich.tatzeit letzterHandlungstag none)

/-- **Satz (§§ 1, 61 StGB):** Der Stichtag ist der 1. Jänner 2006. -/
theorem vbvgTatErfasst_stichtag :
    vbvgTatErfasst ⟨2005, 12, 31⟩ = false ∧ vbvgTatErfasst ⟨2006, 1, 1⟩ = true ∧ vbvgTatErfasst ⟨2026, 1, 1⟩ = true := by
  decide

/-- Art. 24: Wie ist in einer Strafsache vorzugehen, wenn das Urteil erster Instanz vor dem 1. Jänner 2008 ergangen ist?
    Gilt nur, soweit die betroffene Vorschrift eine geänderte Strafbestimmung ist (Annahme). `none`: die Regel sagt nichts
    (kein Urteil erster Instanz vor dem Stichtag).
    @key 20004425/art24/t1/satz1, 20004425/art24/t1/satz2 -/
def vbvgArt24 (urteilErsteInstanz : Option Datum) (schicksal : Option Schicksal) : Option Vorgehen :=
  uebergang gruendeMitErneuerung ⟨2008, 1, 1⟩ urteilErsteInstanz schicksal

/-- **Satz (Art. 24):** Besteht das frühere Urteil, gelten die geänderten Bestimmungen nicht; nach Aufhebung aus einem genannten
    Grund gilt der Günstigkeitsvergleich; ab dem 1. Jänner 2008 sagt die Regel nichts. -/
theorem vbvgArt24_faelle :
    vbvgArt24 (some ⟨2007, 12, 31⟩) (some .bestehend) = some .nichtAnzuwenden ∧
    vbvgArt24 (some ⟨2007, 12, 31⟩) (some (.aufgehoben .erneuerung)) = some .nachParagraphen1Und61 ∧
    vbvgArt24 (some ⟨2008, 1, 1⟩) (some .bestehend) = none ∧ vbvgArt24 none none = none := by
  decide

/- @nicht-modelliert 20004425/p29/abs1: Auslegungsregel für Verweisungen (jeweils geltende Fassung), ohne eigene Rechtsfolge. -/
/- @nicht-modelliert 20004425/p29/abs2/satz1: Sprachliche Gleichbehandlung, ohne Rechtsfolge. -/
/- @nicht-modelliert 20004425/p29/abs2/satz2: Sprachliche Gleichbehandlung, ohne Rechtsfolge. -/
/- @nicht-modelliert 20004425/p30/t1: Vollziehungsklausel, begründet nur die Zuständigkeit der Bundesministerin, keine Rechtsfolge für Verbände. -/
/- @nicht-modelliert 20004425/p31/t1/satz1: Hinweis auf die Umsetzung von Unionsrecht, keine eigene Regel. -/
/- @nicht-modelliert 20004425/p31/z1: Nennung einer Richtlinie, keine eigene Regel. -/
/- @nicht-modelliert 20004425/p31/z2: Nennung einer Richtlinie, keine eigene Regel. -/
/- @nicht-modelliert 20004425/p31/z3: Nennung einer Richtlinie, keine eigene Regel. -/
/- @nicht-modelliert 20004425/p31/z4: Nennung einer Richtlinie, keine eigene Regel. -/
/- @nicht-modelliert 20004425/p31/z5: Nennung einer Richtlinie, keine eigene Regel. -/
/- @nicht-modelliert 20004425/p31/z6: Nennung einer Richtlinie, keine eigene Regel. -/
/- @nicht-modelliert 20004425/p31/z7: Nennung einer Richtlinie, keine eigene Regel. -/
/- @nicht-modelliert 20004425/p31/z8: Nennung einer Richtlinie, keine eigene Regel. -/
/- @nicht-modelliert 20004425/p31/z9: Nennung einer Richtlinie, keine eigene Regel. -/
/- @nicht-modelliert 20004425/p31/z10: Nennung einer Richtlinie, keine eigene Regel. -/
/- @nicht-modelliert 20004425/p31/z11: Nennung einer Richtlinie, keine eigene Regel. -/
/- @nicht-modelliert 20004425/p31/z12: Nennung einer Richtlinie, keine eigene Regel. -/

end AustrianLawLean.VbVG.Geltung
