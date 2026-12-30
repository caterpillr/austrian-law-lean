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

Die Fünfjahresfrist ist im Modell 60 volle Monate (Lesart; die Monate sind die kleinste Einheit des Modells). Die Ausnahme nach Abs 7 ist
eine Wertung (`haerteAusnahme`, hier nur die besondere soziale Härte); sie ersetzt nur Abs 3 und 4, nicht die Ausschlüsse des Abs 5. ‚Zwingend geboten und nach Anhörung
festgestellt‘ (Abs 3 „unbeschadet“, Abs 4) ist eine Sammelwertung für zwei Fragen (Rechtsfrage und Verfahren, Vereinfachung;
`zwingend_geboten_sammelwertung`).

## Rechtsprechung

Siehe `KtnSHG.Fassungen` (RIS-Abkürzung „SHG Krnt 2021“): KLVwG-1495/3/2024, KLVwG-118/2/2024 und KLVwG-1961/8/2022 betreffen § 6.
Kein Rechtssatz ist hier zitiert.

## Befunde

* **Subsidiär Schutzberechtigte sind in Kärnten ausgeschlossen, anders als der Wortlaut in Tirol (`subsidiaer_ausgeschlossen`):**
  Abs 5 Z 5 nennt sie ausdrücklich. Das Tiroler Gesetz nennt sie nicht; sie fallen dort unter „Fremde“ mit fünf Jahren
  (siehe `TMSG/Anspruch.lean`). Die Unterschiede sind Lesart des Wortlauts, kein Befund über die Praxis.
* **Die Ausnahme nach Abs 7 öffnet die Fünfjahresregel nur im Einzelfall (`ausnahme_offen_bleibt`, `haerte_ist_befugnis_kein_anspruch`):**
  Ein `ja` auf diesem Weg heißt nur, dass die Voraussetzung der Befugnis (‚dürfen … erbracht werden‘, Abs 8: Privatwirtschaftsverwaltung)
  erfüllt ist, kein Rechtsanspruch (`aufAnspruchFestgestellt`). Eine Fremde mit zwölf Monaten Aufenthalt ist ohne Gleichstellung und
  ohne Härte-Ausnahme nicht berechtigt (`nein`); solange beide offen sind, ist es der Anspruch auch.
* **Jeder Ausschluss wirkt einzeln (`ausschluss_je_grund`):** Ausreisepflicht, Strafhaft, Versorgung nach Z 6, stationäre Einrichtung
  (Z 7), Asylwerber und subsidiär Schutzberechtigte führen je für sich zu `nein`, auch bei einem Staatsbürger oder mit fünf Jahren.
* **Abs 5 geht der Ausnahme vor (`asylwerber_bleibt_ausgeschlossen`):** Ein Asylwerber bleibt für §§ 12 bis 17 auch dann
  ausgeschlossen, wenn die Härte feststünde, weil Abs 7 dort nur Abs 3 und 4 erfasst. Für §§ 18 bis 20 erfasst Abs 7 dagegen
  „abweichend von Abs. 1 bis 5“ (`KtnSHG.Personenkreis.abs7_oeffnet_18_bis_20`), deshalb gilt der Befund nur für §§ 12 bis 17.

## Nicht modelliert

* **Sozialhilfe-Grundsatzgesetz:** Das Verhältnis des § 6 (besonders Abs 7 für die Leistungen der §§ 12 bis 17) zum
  Sozialhilfe-Grundsatzgesetz des Bundes ist nicht geprüft; das Modell gibt den Wortlaut des Landesgesetzes wieder.
* Die Leistungen der §§ 15 bis 20 stehen in `KtnSHG.Sonderleistungen` (§§ 12 und 13: `KtnSHG.Lebensunterhalt` und `KtnSHG.Zuschlaege`).
* Frühere Fassungen und die Übergangsregel für subsidiär Schutzberechtigte bis 31. Mai 2021 (§ 44 Abs 7): `KtnSHG.Verfahren.anspruchAm`
  (dieses Modul bildet die Fassung seit 1. Jänner 2025 ab).
* Die Ausnahme nach Abs 7 für §§ 18 bis 20 (Gewaltschutz, Schuldenberatung, Wohnungslosigkeit) und die Gewaltbedrohung als zweiter
  Grund des Abs 7: `KtnSHG.Personenkreis.persoenlich`. Wer hier `haerteAusnahme` verneint, muss die Gewaltbedrohung dort prüfen.
* Der Ausschluss nach Z 6 und Z 7 hier nur als Tatsache; mit den Ausnahmen (kurzzeitige Unterbringung, befristete stationäre
  Unterbringung nach § 9 des Kärntner Pflege- und Betreuungsgesetzes): `KtnSHG.Personenkreis`.
* Die Gleichstellung nach Abs 4 bei aufenthaltsberechtigten Unionsbürgern, die im Einzelfall festzustellen ist, als Wertung.
* Der medizinisch indizierte Aufenthalt (Abs 6): `KtnSHG.Personenkreis.aufenthaltErfuellt`.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 6 K-SHG 2021 (Voraussetzungen, Ausschlüsse, Einzelfallausnahme) | `fremd_grenze_60_monate`, `subsidiaer_ausgeschlossen`, `ausnahme_offen_bleibt`

namespace AustrianLawLean.KtnSHG.Anspruch

open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-- Die Gruppen, die § 6 K-SHG unterscheidet. -/
inductive Status where
  /-- Österreichische Staatsbürger (Abs 3). -/
  | staatsbuerger
  /-- Asylberechtigte (Abs 3). -/
  | asylberechtigt
  /-- Fremde (aufenthaltsberechtigte Unionsbürger, Schweizer, Drittstaatsangehörige und sonstige, Abs 3 und 4): Anspruch nach fünf Jahren;
      davor nur bei zwingend gebotener und festgestellter Gleichstellung (Abs 3 ‚unbeschadet‘, Abs 4) oder bei der Ausnahme nach Abs 7. -/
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
  /-- Dauer des tatsächlichen und rechtmäßigen Aufenthalts im Bundesgebiet in vollen Monaten (Abs 3; ‚dauerhaft‘ steht im Text nur bei der
      Niederlassung, siehe `dauerhaftNiedergelassen`). -/
  monateAufenthalt : Nat
  /-- Dauerhaft niedergelassen (Abs 3). -/
  dauerhaftNiedergelassen : Bool
  /-- Ausreisepflichtig (Abs 5 Z 3). -/
  ausreisepflichtig : Bool
  /-- In Strafhaft nach unbedingter Freiheitsstrafe von mindestens sechs Monaten, für die Dauer der Haft (Abs 5 Z 4). -/
  strafhaft : Bool
  /-- Ausschluss nach Abs 5 Z 6 (Leistungen nach dem Chancengleichheits- oder Pflege- und Betreuungsgesetz, sozialpädagogische
      Einrichtung), Ausnahmen schon berücksichtigt. -/
  anderweitigVersorgt : Bool
  /-- Stationäre Einrichtung mit vollständiger Deckung von Lebensunterhalt und Wohnbedarf, in der keine Leistungen nach diesem
      Gesetz oder in Z 4 oder 6 genannte Leistungen erbracht werden (Abs 5 Z 7, beide Bedingungen als Tatsache zusammen gesetzt). -/
  stationaer : Bool
  /-- Rechtmäßiger Aufenthalt im Bundesgebiet (Voraussetzung der Ausnahme nach Abs 7). -/
  rechtmaessig : Bool
  /-- Die Gleichstellung ist zwingend geboten und nach Anhörung der Fremdenbehörde festgestellt (Abs 3 ‚unbeschadet‘, Abs 4; Wertung, Sammelwertung für
      zwei Fragen). -/
  zwingendGeboten : Wertung
  /-- Besondere soziale Härte im Einzelfall nach Abs 7 (Wertung). -/
  haerteAusnahme : Wertung

/-- § 6 Abs 5 Z 3, 4, 6 und 7: Ausschlüsse aus Tatsachen, die feststehen. Die Ausschlüsse nach dem Status (Z 2 Asylwerber, Z 5 subsidiär
    Schutzberechtigte) stehen in `anspruch`, der fehlende Aufenthalt (Z 1) bei `wohnsitzUndAufenthaltKtn`. -/
def ausgeschlossen (p : Person) : Bool :=
  p.ausreisepflichtig || p.strafhaft || p.anderweitigVersorgt || p.stationaer

/-- § 6 Abs 3 („seit mindestens fünf Jahren“), Lesart: 60 volle Monate. -/
def fuenfJahre (p : Person) : Bool :=
  p.dauerhaftNiedergelassen && decide (60 ≤ p.monateAufenthalt)

/-- Abs 7 nur für rechtmäßig Aufhältige; sonst kein Weg über die Ausnahme. -/
def ausnahme (p : Person) : Wertung :=
  if p.rechtmaessig then p.haerteAusnahme else nein

/-- § 6 Abs 1 bis 7: der Anspruch, soweit er am persönlichen Kreis hängt (`ja` heißt: Personenkreis und Ausschlüsse stehen der Leistung
    nicht entgegen; die Notlage ist nicht geprüft). Bei der Härte-Ausnahme sagt Abs 7 „dürfen … erbracht werden“ (Befugnis): `ja` heißt
    dort, die Voraussetzung der Befugnis ist erfüllt, nicht ein Rechtsanspruch (Abs 8: Privatwirtschaftsverwaltung; siehe `aufAnspruchFestgestellt`).
    **Geltungsbereich:** nur Leistungen nach §§ 12 bis 17; für §§ 18 bis 20 gilt Abs 7 ‚abweichend von Abs. 1 bis 5‘, das rechnet
    `KtnSHG.Personenkreis.persoenlich`; das `nein` für Asylwerber, subsidiär Schutzberechtigte und Personen ohne Kärntner Wohnsitz gilt
    dort nicht. Feststehende Ausschlüsse gehen vor jeder Wertung; Staatsbürger und Asylberechtigte brauchen keine
    Wartezeit; sonst entscheidet nach fünf Jahren das Gesetz, davor die Gleichstellung (Abs 4) oder die Härte (Abs 7). -/
def anspruch (p : Person) : Wertung :=
  if !p.wohnsitzUndAufenthaltKtn || ausgeschlossen p then nein
  else match p.status with
    | .staatsbuerger => ja
    | .asylberechtigt => ja
    | .fremd => if fuenfJahre p then ja else oder p.zwingendGeboten (ausnahme p)
    | .subsidiaer => nein
    | .asylwerber => nein

/-- Stützt sich ein `ja` von `anspruch` auf einen Rechtsanspruch (Staatsbürger, Asylberechtigte, fünf Jahre, festgestellte Gleichstellung
    nach Abs 4) und nicht nur auf die Befugnis des Abs 7 (‚dürfen … erbracht werden‘, Privatwirtschaftsverwaltung nach Abs 8)? `false` heißt nur ‚nicht festgestellt‘ (auch bei offener Gleichstellung), nicht ‚kein Rechtsanspruch‘. -/
def aufAnspruchFestgestellt (p : Person) : Bool :=
  p.status == .staatsbuerger || p.status == .asylberechtigt || fuenfJahre p
    || (p.status == .fremd && p.zwingendGeboten == ja)

/-- Muster: dauerhaft niedergelassene Fremde in Kärnten mit `m` Monaten, ohne Ausschluss, Gleichstellung und Härte-Ausnahme verneint. -/
def musterFremd (m : Nat) : Person :=
  { status := .fremd, wohnsitzUndAufenthaltKtn := true, monateAufenthalt := m, dauerhaftNiedergelassen := true,
    ausreisepflichtig := false, strafhaft := false, anderweitigVersorgt := false, stationaer := false,
    rechtmaessig := true,
    zwingendGeboten := nein, haerteAusnahme := nein }

/-- Muster: österreichische Staatsbürgerin in Kärnten, ohne Ausschluss. -/
def musterStaatsbuerger : Person :=
  { musterFremd 0 with status := .staatsbuerger }

/-- Grenze der Fünfjahresfrist (ohne Gleichstellung, ohne Härte): 59 Monate reichen nicht, 60 Monate reichen. -/
theorem fremd_grenze_60_monate :
    anspruch (musterFremd 59) = nein ∧ anspruch (musterFremd 60) = ja := by
  decide

/-- Staatsbürger und Asylberechtigte brauchen keine Wartefrist (Abs 3), aber den Aufenthalt in Kärnten (Abs 1). -/
theorem staatsbuerger_ohne_wartefrist :
    anspruch musterStaatsbuerger = ja ∧ anspruch { musterStaatsbuerger with status := .asylberechtigt } = ja ∧
    anspruch { musterStaatsbuerger with wohnsitzUndAufenthaltKtn := false } = nein := by
  decide

/-- Jeder Ausschluss des Abs 5 wirkt einzeln: Z 3 (ausreisepflichtig), Z 4 (Strafhaft), Z 6 (andere Versorgung), Z 7 (stationäre Einrichtung),
    Z 2 (Asylwerber) und Z 5 (subsidiär Schutzberechtigte). Eine Staatsbürgerin, bei der genau er vorliegt, hat keinen Anspruch. -/
theorem ausschluss_je_grund :
    anspruch { musterStaatsbuerger with ausreisepflichtig := true } = nein ∧
    anspruch { musterStaatsbuerger with strafhaft := true } = nein ∧
    anspruch { musterStaatsbuerger with anderweitigVersorgt := true } = nein ∧
    anspruch { musterStaatsbuerger with stationaer := true } = nein ∧
    anspruch { musterStaatsbuerger with status := .asylwerber } = nein ∧
    anspruch { musterStaatsbuerger with status := .subsidiaer } = nein ∧
    anspruch { musterFremd 60 with ausreisepflichtig := true } = nein ∧
    anspruch { musterFremd 60 with strafhaft := true, zwingendGeboten := ja } = nein := by
  decide

/-- Der Weg über Abs 7 ist eine Befugnis, kein Rechtsanspruch: `anspruch = ja` bei festgestellter Härte, aber `aufAnspruchFestgestellt = false`. -/
theorem haerte_ist_befugnis_kein_anspruch :
    anspruch { musterFremd 12 with haerteAusnahme := ja } = ja ∧ aufAnspruchFestgestellt { musterFremd 12 with haerteAusnahme := ja } = false ∧
    aufAnspruchFestgestellt (musterFremd 60) = true := by
  decide

/-- Die Gleichstellung (Abs 3 ‚unbeschadet‘, Abs 4) ist vor Fristablauf ein Weg zum Anspruch: Bei festgestellter zwingender Gebotenheit
    `ja` (und als Rechtsanspruch festgestellt), bei verneinter und ohne Härte `nein`; die Ausnahme nach Abs 7 ist ein eigener Weg. -/
theorem gleichstellung_vor_frist :
    anspruch { musterFremd 12 with zwingendGeboten := ja } = ja ∧ aufAnspruchFestgestellt { musterFremd 12 with zwingendGeboten := ja } = true ∧
    aufAnspruchFestgestellt { musterFremd 12 with zwingendGeboten := nein } = false ∧
    aufAnspruchFestgestellt { musterFremd 12 with zwingendGeboten := offen } = false ∧
    aufAnspruchFestgestellt musterStaatsbuerger = true ∧
    aufAnspruchFestgestellt { musterStaatsbuerger with status := .asylberechtigt } = true ∧
    anspruch { musterFremd 12 with zwingendGeboten := nein } = nein := by
  decide

/-- Die Wertung `zwingendGeboten` fasst zwei Fragen zusammen (Rechtsfrage und Verfahren); ‚geboten, aber nicht festgestellt‘ gibt der
    Aufrufer als `nein` oder `offen` ein, das Modell unterscheidet es nicht. Die Eingaben führen vor Fristablauf zu verschiedenen Antworten
    (`nein` gegen `offen`), nach Fristablauf zu keiner. -/
theorem zwingend_geboten_sammelwertung :
    anspruch { musterFremd 12 with zwingendGeboten := nein } ≠ anspruch { musterFremd 12 with zwingendGeboten := offen } ∧
    anspruch { musterFremd 60 with zwingendGeboten := nein } = anspruch { musterFremd 60 with zwingendGeboten := offen } := by
  decide

/-- Die Ausnahme nach Abs 7 gilt nur für rechtmäßig Aufhältige: Ohne rechtmäßigen Aufenthalt ist auch eine festgestellte Härte wirkungslos. -/
theorem ausnahme_nur_rechtmaessig :
    anspruch { musterFremd 12 with rechtmaessig := false, haerteAusnahme := ja } = nein ∧
    anspruch { musterFremd 12 with rechtmaessig := true, haerteAusnahme := ja } = ja ∧
    anspruch { musterFremd 12 with rechtmaessig := false, haerteAusnahme := offen } = nein := by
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

/-- Fremde vor Ablauf der Frist: Gleichstellung (Abs 4) oder Härte (Abs 7) genügt; beide verneint ergibt nein. -/
theorem gleichstellbar_oder_haerte :
    anspruch { musterFremd 12 with zwingendGeboten := nein, haerteAusnahme := ja } = ja ∧
    anspruch { musterFremd 12 with zwingendGeboten := nein, haerteAusnahme := nein } = nein ∧
    anspruch { musterFremd 12 with zwingendGeboten := offen, haerteAusnahme := nein } = offen := by
  decide

/-- Feststehender Ausschluss (Strafhaft) geht vor der offenen Ausnahme. -/
theorem strafhaft_schlaegt_offen :
    anspruch { musterFremd 60 with strafhaft := true, haerteAusnahme := offen } = nein := by
  decide

end AustrianLawLean.KtnSHG.Anspruch
