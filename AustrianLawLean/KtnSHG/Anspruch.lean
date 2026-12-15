import AustrianLawLean.Grundlagen.Wertung

/-!
# Kärntner Sozialhilfegesetz 2021: Persönliche Voraussetzungen (§ 6 K-SHG 2021)

Fassung: RIS, Stand 15. Dezember 2026, CC BY 4.0. Kärntner Sozialhilfegesetz 2021 – K-SHG 2021 (Gesetzesnummer 20000380).
Dokumentnummer: § 6 `LKT40019895` (Fassung ab 1. Jänner 2025).

Zitate (wörtlich, Auszüge):
* **§ 6 Abs 1:** „Leistungen nach diesem Gesetz sind nur an Personen zu leisten, die ihren Hauptwohnsitz und ihren
  tatsächlichen Aufenthalt in Kärnten haben.“
* **§ 6 Abs 3:** „Leistungen sind – unbeschadet zwingender völkerrechtlicher und unionsrechtlicher Verpflichtungen –
  ausschließlich österreichischen Staatsbürgern und Asylberechtigten, im Übrigen nur dauerhaft niedergelassenen Fremden zu
  gewähren, die sich seit mindestens fünf Jahren tatsächlich und rechtmäßig im Bundesgebiet aufhalten.“
* **§ 6 Abs 4:** „Vor Ablauf der in Abs. 3 genannten Frist sind aufenthaltsberechtigte […] Bürger, Schweizer Bürger und
  Drittstaatsangehörige österreichischen Staatsbürgern nur insofern gleichgestellt, als eine Gewährung von Leistungen
  aufgrund völkerrechtlicher oder unionsrechtlicher Vorschriften zwingend geboten ist und dies im Einzelfall nach Anhörung
  der zuständigen Fremdenbehörde festgestellt wurde.“ (Die Lücke steht für die Bezeichnung der Unionsbürger aus EU und EWR; der
  Schrägstrich im Gesetz bleibt hier weg, weil ein Kommentar sonst endet.)
* **§ 6 Abs 5 (Ausschlüsse):** „Von Leistungen ausgeschlossen sind: 1. Personen ohne tatsächlichen Aufenthalt in Kärnten,
  2. Asylwerber, 3. ausreisepflichtige Fremde, 4. Personen, die wegen einer oder mehrerer mit Vorsatz begangener
  gerichtlich strafbarer Handlungen zu einer unbedingten Freiheitsstrafe von zumindest sechs Monaten verurteilt wurden,
  für den Zeitraum der Verbüßung ihrer Strafhaft in einer Anstalt, 5. subsidiär Schutzberechtigte, 6. Personen mit
  Leistungen nach dem Kärntner Chancengleichheitsgesetz oder dem Kärntner Pflege- und Betreuungsgesetz […] 7. sonstige
  stationäre Einrichtungen, in denen der allgemeine Lebensunterhalt und der Wohnbedarf vollständig gedeckt ist […]“
* **§ 6 Abs 7 (Einzelfall):** „Im Einzelfall dürfen abweichend von Abs. 3 oder 4 Leistungen nach §§ 12 bis 17 […] an Personen
  erbracht werden, die sich rechtmäßig im Österreich aufhalten, wenn dies auf Grund der persönlichen, sozialen oder
  wirtschaftlichen Verhältnisse dieser Personen zur Vermeidung einer besonderen sozialen Härte […] geboten erscheint.“

Die Fünfjahresfrist ist im Modell 60 volle Monate (Lesart). Die Ausnahme nach Abs 7 ist eine Wertung
(`haerteAusnahme`); sie ersetzt nur Abs 3 und 4, nicht die Ausschlüsse des Abs 5.

## Rechtsprechung

Nicht abgefragt. Keine Rechtssätze sind hier zitiert.

## Befunde

* **Subsidiär Schutzberechtigte sind in Kärnten ausgeschlossen, anders als der Wortlaut in Tirol (`subsidiaer_ausgeschlossen`):**
  Abs 5 Z 5 nennt sie ausdrücklich. Das Tiroler Gesetz nennt sie nicht; sie fallen dort unter „Fremde“ mit fünf Jahren
  (siehe `TMSG/Anspruch.lean`). Die Unterschiede sind Lesart des Wortlauts, kein Befund über die Praxis.
* **Die Ausnahme nach Abs 7 öffnet die Fünfjahresregel nur im Einzelfall (`ausnahme_offen_bleibt`):** Eine Fremde mit zwölf
  Monaten ist ohne Ausnahme nicht berechtigt; die Entscheidung über die Härte bleibt bis zu ihrer Entscheidung offen.
* **Abs 5 geht der Ausnahme vor (`asylwerber_bleibt_ausgeschlossen`):** Ein Asylwerber bleibt für §§ 12 bis 17 auch dann
  ausgeschlossen, wenn die Härte feststünde, weil Abs 7 dort nur Abs 3 und 4 erfasst. Für §§ 18 bis 20 erfasst Abs 7 dagegen
  „abweichend von Abs. 1 bis 5“; diese Leistungsarten sind hier nicht modelliert, deshalb gilt der Befund nur für §§ 12 bis 17.

## Nicht modelliert

* Die Leistungen der §§ 12 bis 20 im Einzelnen (siehe `KtnSHG/Lebensunterhalt.lean` für § 12 Abs 2).
* Die Ausnahme nach Abs 7 für §§ 18 bis 20 gegen Abs 5 (Hilfe zur Arbeit, Gewaltschutz): nicht modelliert; das Modell gibt
  für Asylwerber und subsidiär Schutzberechtigte dort nichts Eigenes aus.
* Der Ausschluss nach Z 6 und Z 7 nur als Tatsache übergeben; die Ausnahmen (kurzzeitige Unterbringung, Pflegegeld des § 9) nicht.
* Die Gleichstellung nach Abs 4 bei aufenthaltsberechtigten Unionsbürgern, die im Einzelfall festzustellen ist, als Wertung.
* Der Hauptwohnsitz in Kärnten nach § 6 Abs 1 Satz 1 mit dem medizinisch indizierten Aufenthalt (Abs 6) nicht.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.KtnSHG.Anspruch

open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-- Die Gruppen, die § 6 K-SHG unterscheidet. -/
inductive Status where
  /-- Österreichische Staatsbürger (Abs 3). -/
  | staatsbuerger
  /-- Asylberechtigte (Abs 3). -/
  | asylberechtigt
  /-- Aufenthaltsberechtigte Unionsbürger, Schweizer, Drittstaatsangehörige (Abs 4). -/
  | gleichstellbar
  /-- Sonstige Fremde (Abs 3). -/
  | fremd
  /-- Subsidiär Schutzberechtigte (Abs 5 Z 5). -/
  | subsidiaer
  /-- Asylwerber (Abs 5 Z 2). -/
  | asylwerber
  deriving DecidableEq, Repr

/-- Eine Person mit den Tatsachen des § 6. Jedes Feld ist Pflicht; die Wertungen haben keine Voreinstellung außer den Mustern. -/
structure Person where
  /-- Gruppe. -/
  status : Status
  /-- Hauptwohnsitz und tatsächlicher Aufenthalt in Kärnten (Abs 1, Tatsache). -/
  wohnsitzUndAufenthaltKtn : Bool
  /-- Dauer des dauerhaften, tatsächlichen und rechtmäßigen Aufenthalts in Monaten (Abs 3). -/
  monateAufenthalt : Nat
  /-- Dauerhaft niedergelassen (Abs 3). -/
  dauerhaftNiedergelassen : Bool
  /-- Ausreisepflichtig (Abs 5 Z 3). -/
  ausreisepflichtig : Bool
  /-- In Strafhaft nach unbedingter Freiheitsstrafe von mindestens sechs Monaten, für die Dauer der Haft (Abs 5 Z 4). -/
  strafhaft : Bool
  /-- Leistungen nach dem Chancengleichheits- oder Pflege- und Betreuungsgesetz, sonstige Versorgung (Abs 5 Z 6). -/
  anderweitigVersorgt : Bool
  /-- Stationäre Einrichtung mit vollständiger Deckung von Lebensunterhalt und Wohnbedarf, in der keine Leistungen nach diesem
      Gesetz erbracht werden (Abs 5 Z 7, beide Bedingungen als Tatsache zusammen gesetzt). -/
  stationaer : Bool
  /-- Rechtmäßiger Aufenthalt im Bundesgebiet (Voraussetzung der Ausnahme nach Abs 7). -/
  rechtmaessig : Bool
  /-- Gleichstellung nach Abs 4 ist zwingend geboten und festgestellt (Wertung). -/
  zwingendGeboten : Wertung
  /-- Besondere soziale Härte im Einzelfall nach Abs 7 (Wertung). -/
  haerteAusnahme : Wertung

/-- § 6 Abs 5 Z 2 bis 7 und Abs 3 Satz 1 Z 1 (Aufenthalt): Ausschlüsse, die feststehen. -/
def ausgeschlossen (p : Person) : Bool :=
  p.status == .asylwerber || p.status == .subsidiaer || p.ausreisepflichtig || p.strafhaft
    || p.anderweitigVersorgt || p.stationaer

/-- § 6 Abs 3 („seit mindestens fünf Jahren“), Lesart: 60 volle Monate. -/
def fuenfJahre (p : Person) : Bool :=
  p.dauerhaftNiedergelassen && decide (60 ≤ p.monateAufenthalt)

/-- Abs 7 nur für rechtmäßig Aufhältige; sonst kein Weg über die Ausnahme. -/
def ausnahme (p : Person) : Wertung :=
  if p.rechtmaessig then p.haerteAusnahme else nein

/-- § 6 Abs 1 bis 7: der Anspruch. Feststehende Ausschlüsse gehen vor jeder Wertung; Staatsbürger und Asylberechtigte brauchen keine
    Wartezeit; sonst entscheidet nach fünf Jahren das Gesetz, davor die Gleichstellung (Abs 4) oder die Härte (Abs 7). -/
def anspruch (p : Person) : Wertung :=
  if !p.wohnsitzUndAufenthaltKtn || ausgeschlossen p then nein
  else match p.status with
    | .staatsbuerger => ja
    | .asylberechtigt => ja
    | .fremd => if fuenfJahre p then ja else ausnahme p
    | .gleichstellbar => if fuenfJahre p then ja else oder p.zwingendGeboten (ausnahme p)
    | .subsidiaer => nein
    | .asylwerber => nein

/-- Muster: dauerhaft niedergelassene Drittstaatsangehörige in Kärnten mit `m` Monaten, ohne Ausschluss, ohne Ausnahme (`nein`). -/
def musterFremd (m : Nat) : Person :=
  { status := .fremd, wohnsitzUndAufenthaltKtn := true, monateAufenthalt := m, dauerhaftNiedergelassen := true,
    ausreisepflichtig := false, strafhaft := false, anderweitigVersorgt := false, stationaer := false,
    rechtmaessig := true,
    zwingendGeboten := offen, haerteAusnahme := nein }

/-- Grenze der Fünfjahresfrist: 59 Monate reichen nicht, 60 Monate reichen. -/
theorem fremd_grenze_60_monate :
    anspruch (musterFremd 59) = nein ∧ anspruch (musterFremd 60) = ja := by
  decide

/-- Subsidiär Schutzberechtigte sind ausgeschlossen, auch nach 60 Monaten, mit Gleichstellung und Ausnahme. -/
theorem subsidiaer_ausgeschlossen :
    anspruch { musterFremd 60 with status := .subsidiaer, zwingendGeboten := ja, haerteAusnahme := ja } = nein := by
  decide

/-- Asylwerber bleiben ausgeschlossen, auch wenn eine Härte feststünde (Abs 7 erfasst nur Abs 3 und 4). -/
theorem asylwerber_bleibt_ausgeschlossen :
    anspruch { musterFremd 60 with status := .asylwerber, haerteAusnahme := ja } = nein := by
  decide

/-- Vor fünf Jahren entscheidet die Härte-Ausnahme (Abs 7); solange sie offen ist, ist es der Anspruch auch. -/
theorem ausnahme_offen_bleibt :
    anspruch { musterFremd 12 with haerteAusnahme := offen } = offen ∧
    anspruch { musterFremd 12 with haerteAusnahme := ja } = ja ∧
    anspruch { musterFremd 12 with haerteAusnahme := nein } = nein := by
  decide

/-- Gleichstellbare vor Ablauf der Frist: Gleichstellung (Abs 4) oder Härte (Abs 7) genügt; beide verneint ergibt nein. -/
theorem gleichstellbar_oder_haerte :
    anspruch { musterFremd 12 with status := .gleichstellbar, zwingendGeboten := nein, haerteAusnahme := ja } = ja ∧
    anspruch { musterFremd 12 with status := .gleichstellbar, zwingendGeboten := nein, haerteAusnahme := nein } = nein ∧
    anspruch { musterFremd 12 with status := .gleichstellbar, zwingendGeboten := offen, haerteAusnahme := nein } = offen := by
  decide

/-- Feststehender Ausschluss (Strafhaft) geht vor der offenen Ausnahme. -/
theorem strafhaft_schlaegt_offen :
    anspruch { musterFremd 60 with strafhaft := true, haerteAusnahme := offen } = nein := by
  decide

end AustrianLawLean.KtnSHG.Anspruch
