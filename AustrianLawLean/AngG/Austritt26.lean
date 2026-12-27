import AustrianLawLean.AngG.Entgeltfortzahlung
import AustrianLawLean.AngG.Pflichten6
import AustrianLawLean.AngG.Aufloesung19
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum

/-!
# Austritt, Entlassung und die offenen Stellen der Entgeltfortzahlung (§§ 8, 9, 20, 26, 27, 37 AngG)

Fassung: RIS, geltende Fassung vom 27. Dezember 2026, CC BY 4.0, AngG (Gesetzesnummer `10008069`): Art. 1 § 8 (`NOR40216910`), Art. 1 § 9 (`NOR40198598`), Art. 1 § 20 (`NOR40198599`), Art. 1 § 26 (`NOR12092395`) und Art. 1 § 27 (`NOR12092396`). Ergänzt `AngG.Entgeltfortzahlung` (§§ 8, 9), `AngG.Entlassung` (§ 27 Z 1 und 6) und `AVRAG.Konkurrenzklausel` (§§ 36, 37).

Zitate:
* **§ 8 Abs 1 AngG:** „Durch je weitere vier Wochen behält der Angestellte den Anspruch auf das halbe Entgelt.“
* **§ 8 Abs 8 AngG:** „Kommt der Angestellte diesen Verpflichtungen nicht nach, so verliert er für die Dauer der Säumnis den Anspruch auf das Entgelt.“
* **§ 26 AngG:** „Als ein wichtiger Grund, der den Angestellten zum vorzeitigen Austritte berechtigt, ist insbesondere anzusehen“
* **§ 27 AngG:** „Als ein wichtiger Grund, der den Dienstgeber zur vorzeitigen Entlassung berechtigt, ist insbesondere anzusehen“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 27. Dezember 2026 zu § 26 Z 2: **RS0028939** (`ECLI:AT:OGH0002:1980:RS0028939`): Wer Entgeltrückstände längere Zeit geduldet hat und dann mit Fristsetzung mahnt, dem gegenüber muss der Dienstgeber erkennen, dass nicht weiter zugewartet wird (`entgeltGrund26Z2`). Zu den übrigen Ziffern wurde nicht eigens abgefragt; die Wertungen bleiben beim Aufrufer. Zu § 27 Z 1 und 6 siehe `AngG.Entlassung`.

## Befunde

* **Befund:** Die Aufzählungen der §§ 26 und 27 sind nicht abschließend; trifft keine Ziffer zu, ist die Frage nach dem wichtigen Grund offen und nicht verneint (`angg_austrittsgruende`).

**Annahmen:** Ob ein Verhalten eine Ziffer erfüllt, ist eine Wertung des Einzelfalls. Der Abzug in § 8 Abs 9 lit c wird von der Summe aus vollem und aliquotem Anspruch gerechnet (`mindestUmstellung`); wer ihn nur vom aliquoten Teil abzieht, käme auf mehr. Der erste Monat des § 20 Abs 5 reicht bis zum Vortag des gleich benannten Tages (`AngG.Aufloesung19.monateLetzterTag`).

## Nicht modelliert

* @nicht-modelliert 10008069/art1p8/abs5/satz2: Erkrankung während der Arbeitseinstellung: es gilt Abs 1 (Verweis).
* @nicht-modelliert 10008069/art1p8/abs7: Anrechnungsverbot: Versicherungsleistungen kürzen die Geldbezüge nicht; kein Rechenschritt.
* @nicht-modelliert 10008069/art1p8/abs9/satz1: Ermächtigung an Kollektivvertrag oder Betriebsvereinbarung, auf das Kalenderjahr umzustellen.
* @nicht-modelliert 10008069/art1p8/abs9/satz2: Einleitung zu den zulässigen Regelungen.
* @nicht-modelliert 10008069/art1p26/t1: Einleitung; die Fälle stehen in den Ziffern.
* @nicht-modelliert 10008069/art1p26/z1: Gesundheit und Sittlichkeit: Wertung; `grund26` bündelt nur die Antworten je Ziffer.
* @nicht-modelliert 10008069/art1p26/z3: Schutzpflichten: Wertung, wie Z 1.
* @nicht-modelliert 10008069/art1p26/z4: Tätlichkeiten und Ehrverletzungen: Wertung, wie Z 1.
* @nicht-modelliert 10008069/art1p27/t1: Einleitung; die Fälle stehen in den Ziffern.
* @nicht-modelliert 10008069/art1p20/abs1: Unbefristete Dienstverhältnisse können durch Kündigung gelöst werden; die Fristen stehen in den folgenden Absätzen.
* @nicht-modelliert 10008069/art1p20/abs2: Dienstgeberkündigung zum Quartal mit Fristen nach Dienstjahren: gerechnet in `AngG.Arbeitsvertrag` (`agKuendigungsfristRegulaer`, `kuendigungsvereinbarungZulaessig`).
* @nicht-modelliert 10008069/art1p20/abs3: Keine Verkürzung, Termine 15. und Letzter: gerechnet in `AngG.Arbeitsvertrag.kuendigungsvereinbarungZulaessig`.
* @nicht-modelliert 10008069/art1p20/abs4: Kündigung durch den Angestellten: gerechnet in `AngG.Arbeitsvertrag` (`gesetzlicheAnFrist`, `kuendigungsvereinbarungZulaessig`).
* @nicht-modelliert 10008069/art1p27/z1: Untreue, Vorteilsannahme, Vertrauensunwürdigkeit: Wertung in `AngG.Entlassung`.
* @nicht-modelliert 10008069/art1p27/z6: Ehrverletzung und Tätlichkeit: `AngG.Entlassung.Z6`.
* @nicht-modelliert 10008069/p36/abs1: Wirksamkeit der Konkurrenzklausel: gerechnet in `AVRAG.Konkurrenzklausel.pruefe`.
* @nicht-modelliert 10008069/p36/abs2/satz1: Entgeltgrenze: gerechnet in `AVRAG.Konkurrenzklausel.pruefe`.
* @nicht-modelliert 10008069/p37/abs1: Geltendmachung: gerechnet in `AVRAG.Konkurrenzklausel.kannGeltendMachen`.
* @nicht-modelliert 10008069/p37/abs2: Geltendmachung: gerechnet in `AVRAG.Konkurrenzklausel.kannGeltendMachen`.
* @nicht-modelliert 10008069/p37/abs3/satz1: Höchstmaß der Konventionalstrafe: gerechnet in `AVRAG.Konkurrenzklausel.wirksameStrafe`.
* @nicht-modelliert 10008069/p36/abs2/satz2: Sonderzahlungen bleiben beim Entgelt außer Betracht; der Aufrufer von `AVRAG.Konkurrenzklausel.pruefe` gibt das Entgelt ohne sie an.
* @nicht-modelliert 10008069/p37/abs3/satz2: Ebenso beim Nettoentgelt der Konventionalstrafe (`AVRAG.Konkurrenzklausel.wirksameStrafe`).
* @nicht-modelliert 10008069/p38: Richterliches Mäßigungsrecht: Ermessen ohne Rechenregel.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 8, 9, 20, 26, 27, 37 AngG: Austritts- und Entlassungsgründe, halbes Entgelt, Säumnis, Stillpausen | `angg_austrittsgruende`, `angg_entlassungsgruende`, `angg_entgeltfortzahlung_rest`

namespace AustrianLawLean.AngG.Austritt26

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- Aus den Ziffern einer nicht abschließenden Aufzählung: `ja`, wenn eine zutrifft, sonst `offen`. -/
def beispielhaft (ziffern : List Wertung) : Wertung := if ziffern.contains .ja then .ja else .offen

/-! ## Austritt (§ 26) -/

structure Austritt where
  /-- Z 1: unfähig zur Fortsetzung oder nicht ohne Schaden für Gesundheit oder Sittlichkeit. -/
  unfaehigOderSchaedlich : Wertung := .offen
  /-- Z 2: Entgelt ungebührlich geschmälert oder vorenthalten, ungesunde oder unzureichende Kost oder Wohnung, andere wesentliche Vertragsverletzung. -/
  entgeltOderVertragVerletzt : Wertung := .offen
  /-- Z 3: Schutzpflichten für Leben, Gesundheit oder Sittlichkeit verweigert. -/
  schutzpflichtVerweigert : Wertung := .offen
  /-- Z 4: Tätlichkeiten, Sittlichkeitsverletzungen, erhebliche Ehrverletzungen, oder Schutz davor verweigert. -/
  angriffOderSchutzVerweigert : Wertung := .offen

/-- § 26 Z 1 bis 4: wichtiger Grund zum Austritt? -/
def grund26 (a : Austritt) : Wertung :=
  beispielhaft [a.unfaehigOderSchaedlich, a.entgeltOderVertragVerletzt, a.schutzpflichtVerweigert, a.angriffOderSchutzVerweigert]

theorem angg_austrittsgruende :
    grund26 { entgeltOderVertragVerletzt := .ja } = .ja ∧ grund26 { unfaehigOderSchaedlich := .ja } = .ja ∧
    grund26 { schutzpflichtVerweigert := .ja } = .ja ∧ grund26 { angriffOderSchutzVerweigert := .ja } = .ja ∧
    grund26 {} = .offen ∧
    grund26 ⟨.nein, .nein, .nein, .nein⟩ = .offen := by decide

/-- § 26 Z 2, Entgelt: Wer Rückstände länger hingenommen hat, muss nach der Rechtsprechung dem Dienstgeber zu erkennen geben, dass er nicht weiter zuwartet
    (Forderung mit Frist, RS0028939); ohne abgelaufene Nachfrist ist der Grund dann `offen`. `verletzt`: Ist das Entgelt ungebührlich geschmälert oder vorenthalten?
    @key art1p26/z2 -/
def entgeltGrund26Z2 (verletzt : Wertung) (laengerGeduldet nachfristAbgelaufen : Bool) : Wertung :=
  if laengerGeduldet && !nachfristAbgelaufen && verletzt != .nein then .offen else verletzt

theorem angg_entgelt_nachfrist :
    entgeltGrund26Z2 .ja false false = .ja ∧ entgeltGrund26Z2 .ja true false = .offen ∧ entgeltGrund26Z2 .ja true true = .ja ∧
    entgeltGrund26Z2 .nein true false = .nein ∧ entgeltGrund26Z2 .offen true false = .offen := by decide

/-! ## Entlassung (§ 27 Z 2 bis 5) -/

structure Entlassung where
  /-- Z 2: unfähig, die versprochenen oder angemessenen Dienste zu leisten. -/
  unfaehig : Wertung := .offen
  /-- Z 4: ohne rechtmäßigen Grund erhebliche Zeit keine Dienste, beharrliche Weigerung oder Verleitung zum Ungehorsam. -/
  dienstverweigerung : Wertung := .offen
  /-- Z 5: längere Freiheitsstrafe oder erhebliche Abwesenheit, außer Krankheit oder Unglücksfall. -/
  langeAbwesenheit : Wertung := .offen

/-- § 27 Z 2 bis 5; Z 3 übernimmt das Konkurrenzverbot des § 7 (`AngG.Pflichten6`) und das Verbot des § 7 Abs 4 (`auftragVerstoss`).
    @key art1p27/z2, art1p27/z3, art1p27/z4, art1p27/z5 -/
def grund27 (e : Entlassung) (angestelltNach1 bewilligt : Bool) (nebentaetigkeit : Pflichten6.Nebentaetigkeit) (auftragVerstoss : Wertung) :
    Wertung :=
  let z3 : Wertung := Wertung.oder (Wertung.ofBool (Pflichten6.entlassungsgrundZ3 angestelltNach1 bewilligt nebentaetigkeit)) auftragVerstoss
  beispielhaft [e.unfaehig, z3, e.dienstverweigerung, e.langeAbwesenheit]

theorem angg_entlassungsgruende :
    grund27 {} true false .handelsgeschaeftImZweig .nein = .ja ∧ grund27 {} true true .handelsgeschaeftImZweig .nein = .offen ∧
    grund27 {} true false .weiteresArbeitsverhaeltnis .nein = .offen ∧ grund27 {} false false .sonstige .ja = .ja ∧
    grund27 { dienstverweigerung := .ja } true false .sonstige .nein = .ja ∧ grund27 { unfaehig := .ja } true false .sonstige .nein = .ja ∧
    grund27 { langeAbwesenheit := .ja } true false .sonstige .nein = .ja ∧ grund27 {} true false .sonstige .nein = .offen := by decide

/-! ## Entgeltfortzahlung (§ 8) -/

/-- § 8 Abs 1: volle Wochen (nach Dienstjahren) und danach vier Wochen halbes Entgelt.
    @key art1p8/abs1/satz3 -/
def wochenVollUndHalb (dienstjahre : Nat) : Nat × Nat := (Entgeltfortzahlung.volleWochenKrankheit dienstjahre, 4)

/-- § 8 Abs 2: Bei wiederholter Verhinderung im Arbeitsjahr besteht der Anspruch nur, soweit die Dauer nicht erschöpft ist (in Tagen).
    @key art1p8/abs2 -/
def restTage (anspruchTage verbrauchtTage : Nat) : Nat := anspruchTage - verbrauchtTage

/-- § 8 Abs 2a Satz 3: Dauer bei Arbeitsunfall in Tagen; nur bei unmittelbarem ursächlichem Zusammenhang mit einem früheren Unfall wird der
    im Arbeitsjahr verbrauchte Teil abgezogen.
    @key art1p8/abs2a/satz3 -/
def restUnfallTage (dienstjahre : Nat) (zusammenhang : Bool) (verbrauchtTage : Nat) : Nat :=
  let t := 7 * Entgeltfortzahlung.volleWochenUnfall dienstjahre
  if zusammenhang then restTage t verbrauchtTage else t

/-- § 8 Abs 2a Satz 4: Bei mehreren Dienstgebern gibt nur der, bei dem der Unfall eintrat, Ansprüche nach Abs 2a, die anderen nach Abs 1.
    @key art1p8/abs2a/satz4 -/
def wochenBeiDiesemDienstgeber (dienstjahre : Nat) (unfallBeiDiesem : Bool) : Nat :=
  if unfallBeiDiesem then Entgeltfortzahlung.volleWochenUnfall dienstjahre else Entgeltfortzahlung.volleWochenKrankheit dienstjahre

/-- § 8 Abs 3a: Fortzahlung beim Einsatz (Großschadensereignis oder Bergrettung), wenn Ausmaß und Lage vereinbart sind.
    @key art1p8/abs3a -/
def einsatzFortzahlung (freiwilligesMitgliedImEinsatz vereinbart : Bool) : Bool := freiwilligesMitgliedImEinsatz && vereinbart

/-- Was für die Arbeit vor der Niederkunft gilt. -/
inductive Arbeitsruhe where
  /-- § 8 Abs 5: Sie darf die Arbeit mit ärztlichem Zeugnis einstellen. -/
  | recht8
  /-- Acht Wochen vor der voraussichtlichen Niederkunft darf sie nach § 3 Abs 1 MSchG nicht beschäftigt werden. -/
  | verbotMSchG
  /-- Weder § 8 Abs 5 noch die acht Wochen geben die Ruhe (andere Verbote, etwa ein ärztliches, sind nicht geprüft). -/
  | nichtGeregelt
  deriving DecidableEq, Repr

/-- § 8 Abs 5 Satz 1: Arbeitseinstellung mit ärztlichem Zeugnis, wenn die Niederkunft voraussichtlich innerhalb von sechs Wochen ist. Daneben verbietet
    § 3 Abs 1 MSchG die Beschäftigung schon acht Wochen vorher (`MSchG.Schutzfristen`); auch in den sechs Wochen gilt es also.
    @key art1p8/abs5/satz1 -/
def arbeitEinstellen (zeugnis : Bool) (heute voraussichtlicheNiederkunft : Datum) : Arbeitsruhe :=
  if Datum.lt voraussichtlicheNiederkunft heute then .nichtGeregelt
  else if zeugnis && Datum.le voraussichtlicheNiederkunft (heute.plusTage 42) then .recht8
  else if Datum.le voraussichtlicheNiederkunft (heute.plusTage 56) then .verbotMSchG
  else .nichtGeregelt

/-- § 8 Abs 6: Stillpausen in Minuten je Arbeitstag (zweimal 30).
    @key art1p8/abs6 -/
def stillpausenMinuten (stilltSelbst : Bool) : Nat := if stilltSelbst then 2 * 30 else 0

/-- § 8 Abs 8 Satz 1 und 2: Für die Tage der Säumnis mit Anzeige oder Bestätigung entfällt das Entgelt (Tage mit Anspruch).
    @key art1p8/abs8/satz1, art1p8/abs8/satz2 -/
def tageMitEntgelt (verhinderungTage saeumnisTage : Nat) : Nat := verhinderungTage - saeumnisTage

/-- § 8 Abs 9 lit a: Bei vereinbarter Kalenderjahresrechnung hat, wer im Eintrittsjahr weniger als sechs Monate beschäftigt ist, nur die Hälfte
    der Dauer (Tage).
    @key art1p8/abs9/lita -/
def tageImEintrittsjahr (vereinbart : Bool) (monateImKalenderjahr anspruchTage : Nat) : Nat :=
  if vereinbart && monateImKalenderjahr < 6 then anspruchTage / 2 else anspruchTage

/-- § 8 Abs 9 lit b: Bei vereinbarter Kalenderjahresrechnung gebührt der höhere Anspruch erstmals in dem Kalenderjahr, in das der überwiegende Teil des
    Arbeitsjahres fällt. `beginn` ist der erste Tag des Arbeitsjahres. `none`: nicht vereinbart, gleich viele Tage in beiden Jahren oder Daten vor 2000.
    @key art1p8/abs9/litb -/
def jahrDesHoeherenAnspruchs (vereinbart : Bool) (beginn : Datum) : Option Nat :=
  if !vereinbart || beginn.jahr < 2000 then none
  else
    let ende := Datum.vortag (beginn.plusMonate 12)
    let imErsten := Datum.toTag ⟨beginn.jahr, 12, 31⟩ + 1 - beginn.toTag
    let gesamt := ende.toTag + 1 - beginn.toTag
    if gesamt < 2 * imErsten then some beginn.jahr else if 2 * imErsten < gesamt then some (beginn.jahr + 1) else none

/-- § 8 Abs 9 lit c Satz 2: Mindestanspruch (Tage) für den Umstellungszeitraum: ein voller und ein aliquoter Anspruch für die Tage des Arbeitsjahres im
    Kalenderjahr vor der Umstellung, abzüglich der schon gewährten Krankheitstage. Gelesen wird der Abzug von der Summe (nicht nur vom aliquoten Teil);
    abgerundet. `none`: kein Arbeitsjahr.
    @key art1p8/abs9/litc/satz2, art1p8/abs9/litc/satz1 -/
def mindestUmstellung (anspruchTage tageImVorjahr tageArbeitsjahr bereitsGewaehrt : Nat) : Option Nat :=
  if tageArbeitsjahr == 0 then none else some (anspruchTage + anspruchTage * tageImVorjahr / tageArbeitsjahr - bereitsGewaehrt)

theorem angg_kalenderjahr :
    jahrDesHoeherenAnspruchs true ⟨2027, 3, 1⟩ = some 2027 ∧ jahrDesHoeherenAnspruchs true ⟨2027, 9, 1⟩ = some 2028 ∧
    jahrDesHoeherenAnspruchs true ⟨2027, 7, 1⟩ = some 2027 ∧
    jahrDesHoeherenAnspruchs true ⟨2027, 7, 2⟩ = none ∧ jahrDesHoeherenAnspruchs true ⟨2027, 7, 3⟩ = some 2028 ∧
    jahrDesHoeherenAnspruchs true ⟨2028, 7, 2⟩ = some 2028 ∧ jahrDesHoeherenAnspruchs false ⟨2027, 3, 1⟩ = none ∧
    jahrDesHoeherenAnspruchs true ⟨1999, 3, 1⟩ = none ∧
    jahrDesHoeherenAnspruchs true ⟨2000, 3, 1⟩ = some 2000 ∧
    mindestUmstellung 42 0 365 10 = some 32 ∧ mindestUmstellung 42 184 365 0 = some 63 ∧ mindestUmstellung 42 184 365 70 = some 0 ∧
    mindestUmstellung 42 184 0 0 = none := by decide +kernel

theorem angg_entgeltfortzahlung_rest :
    wochenVollUndHalb 0 = (6, 4) ∧ wochenVollUndHalb 25 = (12, 4) ∧ restTage 42 20 = 22 ∧ restTage 42 50 = 0 ∧
    restUnfallTage 3 true 20 = 36 ∧ restUnfallTage 3 false 20 = 56 ∧ wochenBeiDiesemDienstgeber 3 true = 8 ∧
    wochenBeiDiesemDienstgeber 0 false = 6 ∧ einsatzFortzahlung true true = true ∧ einsatzFortzahlung true false = false ∧
    stillpausenMinuten true = 60 ∧ stillpausenMinuten false = 0 ∧ tageMitEntgelt 10 3 = 7 ∧
    tageImEintrittsjahr true 5 42 = 21 ∧ tageImEintrittsjahr true 6 42 = 42 ∧ tageImEintrittsjahr false 1 42 = 42 := by decide

theorem angg_arbeit_einstellen :
    arbeitEinstellen true ⟨2027, 1, 1⟩ ⟨2027, 2, 12⟩ = .recht8 ∧ arbeitEinstellen true ⟨2027, 1, 1⟩ ⟨2027, 2, 13⟩ = .verbotMSchG ∧
    arbeitEinstellen false ⟨2027, 1, 1⟩ ⟨2027, 1, 2⟩ = .verbotMSchG ∧ arbeitEinstellen false ⟨2027, 1, 1⟩ ⟨2027, 2, 26⟩ = .verbotMSchG ∧
    arbeitEinstellen true ⟨2027, 1, 1⟩ ⟨2027, 2, 27⟩ = .nichtGeregelt ∧ arbeitEinstellen true ⟨2027, 1, 2⟩ ⟨2027, 1, 1⟩ = .nichtGeregelt ∧
    arbeitEinstellen true ⟨2027, 1, 1⟩ ⟨2027, 1, 1⟩ = .recht8 := by
  decide +kernel

/-! ## Entlassungsschutz (§ 9 Abs 2) -/

/-- § 9 Abs 2 Satz 1: Eine Entlassung wegen der durch Schwangerschaft oder Niederkunft verursachten Verhinderung ist unzulässig. `offen`: Aus diesem
    Satz folgt für eine andere Entlassung nichts, weder Zulässigkeit noch das Gegenteil.
    @key art1p9/abs2/satz1 -/
def entlassungZulaessig9 (wegenDieserVerhinderung : Wertung) : Wertung := if wegenDieserVerhinderung = .ja then .nein else .offen

theorem angg_entlassungsschutz : entlassungZulaessig9 .ja = .nein ∧ entlassungZulaessig9 .nein = .offen ∧ entlassungZulaessig9 .offen = .offen := by
  decide

/-! ## Vorübergehender Bedarf (§ 20 Abs 5) -/

/-- § 20 Abs 5: Bei vorübergehendem Bedarf im ersten Monat von beiden jederzeit mit einer Woche Frist lösbar: frühestes Ende. `none`: Abs 5
    greift nicht.
    @key art1p20/abs5 -/
def ende20Abs5 (voruebergehenderBedarf : Bool) (beginn kuendigung : Datum) : Option Datum :=
  if voruebergehenderBedarf && Datum.le beginn kuendigung && Datum.le kuendigung (Aufloesung19.monateLetzterTag beginn 1) then some (kuendigung.plusTage 7)
  else none

theorem angg_voruebergehend :
    ende20Abs5 true ⟨2027, 3, 1⟩ ⟨2027, 3, 31⟩ = some ⟨2027, 4, 7⟩ ∧ ende20Abs5 true ⟨2027, 3, 1⟩ ⟨2027, 4, 1⟩ = none ∧
    ende20Abs5 false ⟨2027, 3, 1⟩ ⟨2027, 3, 2⟩ = none ∧
    ende20Abs5 true ⟨2027, 3, 1⟩ ⟨2027, 3, 1⟩ = some ⟨2027, 3, 8⟩ ∧
    ende20Abs5 true ⟨2027, 1, 31⟩ ⟨2027, 2, 28⟩ = some ⟨2027, 3, 7⟩ ∧ ende20Abs5 true ⟨2027, 1, 31⟩ ⟨2027, 3, 1⟩ = none := by decide +kernel

/-! ## Konventionalstrafe (§ 37 Abs 3) -/

inductive Anspruch37 where
  | strafe
  deriving DecidableEq, Repr

/-- § 37 Abs 3 Satz 3 und 4: Ist eine Konventionalstrafe versprochen, kann nur sie verlangt werden, nicht Erfüllung oder weiterer Schaden.
    `none`: nichts versprochen.
    @key p37/abs3/satz3, p37/abs3/satz4 -/
def verlangbar37 (strafeVersprochen : Bool) : Option (List Anspruch37) := if strafeVersprochen then some [.strafe] else none

theorem angg_konventionalstrafe : verlangbar37 true = some [.strafe] ∧ verlangbar37 false = none := by decide

end AustrianLawLean.AngG.Austritt26
