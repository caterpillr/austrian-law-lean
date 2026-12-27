import AustrianLawLean.AngG.Entgeltfortzahlung
import AustrianLawLean.AngG.Pflichten6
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

Zu den Ziffern der §§ 26 und 27 wurde in diesem Modul nicht eigens abgefragt; die Wertungen bleiben beim Aufrufer. Zu § 27 Z 1 und 6 siehe `AngG.Entlassung`.

## Befunde

* **Befund:** Die Aufzählungen der §§ 26 und 27 sind nicht abschließend; trifft keine Ziffer zu, ist die Frage nach dem wichtigen Grund offen und nicht verneint (`angg_austrittsgruende`).

**Annahmen:** Ob ein Verhalten eine Ziffer erfüllt, ist eine Wertung des Einzelfalls. Die Monatsgrenzen bei § 8 Abs 9 werden in Tagen gerechnet.

## Nicht modelliert

* @nicht-modelliert 10008069/art1p8/abs5/satz2: Erkrankung während der Arbeitseinstellung: es gilt Abs 1 (Verweis).
* @nicht-modelliert 10008069/art1p8/abs7: Anrechnungsverbot: Versicherungsleistungen kürzen die Geldbezüge nicht; kein Rechenschritt.
* @nicht-modelliert 10008069/art1p8/abs9/satz1: Ermächtigung an Kollektivvertrag oder Betriebsvereinbarung, auf das Kalenderjahr umzustellen.
* @nicht-modelliert 10008069/art1p8/abs9/satz2: Einleitung zu den zulässigen Regelungen.
* @nicht-modelliert 10008069/art1p8/abs9/litb: Zuordnung des höheren Anspruchs zu einem Kalenderjahr bei Umstellung.
* @nicht-modelliert 10008069/art1p8/abs9/litc: Berechnung für den Umstellungszeitraum.
* @nicht-modelliert 10008069/art1p26/t1: Einleitung; die Fälle stehen in den Ziffern.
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

/-- § 26 Z 1 bis 4: wichtiger Grund zum Austritt?
    @key art1p26/z1, art1p26/z2, art1p26/z3, art1p26/z4 -/
def grund26 (a : Austritt) : Wertung :=
  beispielhaft [a.unfaehigOderSchaedlich, a.entgeltOderVertragVerletzt, a.schutzpflichtVerweigert, a.angriffOderSchutzVerweigert]

theorem angg_austrittsgruende :
    grund26 { entgeltOderVertragVerletzt := .ja } = .ja ∧ grund26 { unfaehigOderSchaedlich := .ja } = .ja ∧
    grund26 { schutzpflichtVerweigert := .ja } = .ja ∧ grund26 { angriffOderSchutzVerweigert := .ja } = .ja ∧
    grund26 {} = .offen ∧
    grund26 ⟨.nein, .nein, .nein, .nein⟩ = .offen := by decide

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

/-- § 8 Abs 5 Satz 1: Arbeitseinstellung mit ärztlichem Zeugnis, wenn die Niederkunft voraussichtlich innerhalb von sechs Wochen ist.
    @key art1p8/abs5/satz1 -/
def arbeitEinstellen (zeugnis : Bool) (heute voraussichtlicheNiederkunft : Datum) : Bool :=
  zeugnis && Datum.le voraussichtlicheNiederkunft (heute.plusTage 42)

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

theorem angg_entgeltfortzahlung_rest :
    wochenVollUndHalb 0 = (6, 4) ∧ wochenVollUndHalb 25 = (12, 4) ∧ restTage 42 20 = 22 ∧ restTage 42 50 = 0 ∧
    restUnfallTage 3 true 20 = 36 ∧ restUnfallTage 3 false 20 = 56 ∧ wochenBeiDiesemDienstgeber 3 true = 8 ∧
    wochenBeiDiesemDienstgeber 0 false = 6 ∧ einsatzFortzahlung true true = true ∧ einsatzFortzahlung true false = false ∧
    stillpausenMinuten true = 60 ∧ stillpausenMinuten false = 0 ∧ tageMitEntgelt 10 3 = 7 ∧
    tageImEintrittsjahr true 5 42 = 21 ∧ tageImEintrittsjahr true 6 42 = 42 ∧ tageImEintrittsjahr false 1 42 = 42 := by decide

theorem angg_arbeit_einstellen :
    arbeitEinstellen true ⟨2027, 1, 1⟩ ⟨2027, 2, 12⟩ = true ∧ arbeitEinstellen true ⟨2027, 1, 1⟩ ⟨2027, 2, 13⟩ = false ∧
    arbeitEinstellen false ⟨2027, 1, 1⟩ ⟨2027, 1, 2⟩ = false := by decide +kernel

/-! ## Entlassungsschutz (§ 9 Abs 2) -/

/-- § 9 Abs 2 Satz 1: Eine Entlassung wegen der durch Schwangerschaft oder Niederkunft verursachten Verhinderung ist unzulässig.
    @key art1p9/abs2/satz1 -/
def entlassungZulaessig9 (wegenDieserVerhinderung : Wertung) : Wertung := Wertung.nicht wegenDieserVerhinderung

theorem angg_entlassungsschutz : entlassungZulaessig9 .ja = .nein ∧ entlassungZulaessig9 .nein = .ja := by decide

/-! ## Vorübergehender Bedarf (§ 20 Abs 5) -/

/-- § 20 Abs 5: Bei vorübergehendem Bedarf im ersten Monat von beiden jederzeit mit einer Woche Frist lösbar: frühestes Ende. `none`: Abs 5
    greift nicht.
    @key art1p20/abs5 -/
def ende20Abs5 (voruebergehenderBedarf : Bool) (beginn kuendigung : Datum) : Option Datum :=
  if voruebergehenderBedarf && Datum.le beginn kuendigung && Datum.lt kuendigung (beginn.plusMonate 1) then some (kuendigung.plusTage 7)
  else none

theorem angg_voruebergehend :
    ende20Abs5 true ⟨2027, 3, 1⟩ ⟨2027, 3, 31⟩ = some ⟨2027, 4, 7⟩ ∧ ende20Abs5 true ⟨2027, 3, 1⟩ ⟨2027, 4, 1⟩ = none ∧
    ende20Abs5 false ⟨2027, 3, 1⟩ ⟨2027, 3, 2⟩ = none ∧
    ende20Abs5 true ⟨2027, 3, 1⟩ ⟨2027, 3, 1⟩ = some ⟨2027, 3, 8⟩ := by decide +kernel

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
