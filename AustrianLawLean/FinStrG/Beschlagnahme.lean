import AustrianLawLean.FinStrG.Geltung
import AustrianLawLean.BWG.Bankgeheimnis
import AustrianLawLean.Grundlagen.Wertung

/-!
# Beschlagnahme von Gegenständen (§§ 89 bis 92, 96 FinStrG)

Fassung: RIS, geltende Fassung am 23. Dezember 2026, CC BY 4.0. § 89 `NOR40273576`, § 90 `NOR40218781`, § 91 `NOR12043121`, § 92 `NOR12043122`, § 96 `NOR12043126`.

* **§ 89 Abs 1:** Die Finanzstrafbehörde ordnet „mit Bescheid die Beschlagnahme von verfallsbedrohten Gegenständen und von Gegenständen, die als Beweismittel in Betracht kommen“ an, „wenn dies zur Sicherung des Verfalls oder zur Beweissicherung geboten ist“.
* **§ 89 Abs 2:** „Bei Gefahr im Verzug“ dürfen das auch die Organe der Abgabenbehörden und des öffentlichen Sicherheitsdienstes ohne Anordnung; die Gründe sind „mündlich bekanntzugeben und in einer Niederschrift festzuhalten“.
* **§ 89 Abs 3:** Was unter eine gesetzliche Verschwiegenheitspflicht fällt, ist beim Verpflichteten nur geschützt, soweit nicht „begründeter Verdacht besteht, daß dieser selbst Beteiligter, Hehler oder Begünstigender in bezug auf das Finanzvergehen ist“ (lit a) oder es sich um Bücher, Aufzeichnungen, Belege oder Tatgegenstände handelt (lit b).
* **§ 89 Abs 4:** „In den Fällen des Abs. 3 lit. b“ bleiben Gegenstände, die der Verteidiger oder der Beschuldigte zur Information für Beratung oder Verteidigung hergestellt hat, „in keinem Fall der Beschlagnahme“ unterworfen, „auch wenn sich diese Gegenstände in der Verfügungsmacht des Beschuldigten oder anderer an der Tat Beteiligten befinden“. Vom 1. Jänner 2014 bis 1. August 2016 (`NOR40144900`) und davor schützte Abs 4 nur Gegenstände „bei berufsmäßigen Parteienvertretern“. Für Banken gilt eine eigene Schranke; den Amtshilfefall enthält sie seit 2011 (`NOR40123242`; bis Ende 2010 `NOR40088724`).
* **§ 89 Abs 5:** „ohne weitere Untersuchung unter Siegel“ zu nehmen ist der Gegenstand, wenn der Verpflichtete „oder der Beschuldigte“ widerspricht. Bis 14. August 2018 (`NOR40185972`) fehlte der Beschuldigte; bis Ende 2025 (`NOR40205284`) war der Vorsitzende des nach § 58 Abs 2 zuständigen Senates berufen.
* **§ 89 Abs 7:** Freigabe, „wenn ein Geldbetrag erlegt wird, der dem Wert dieser Gegenstände entspricht“; sie „hat insbesondere zu unterbleiben“ in vier Fällen.
* **§ 89 Abs 8 und 9:** Verschlossene Briefe „nur in den Fällen einer Hausdurchsuchung oder Festnahme“; Sendungen bei der Post zusätzlich beim Verdacht „eines Schmuggels oder einer Hinterziehung von Eingangs- oder Ausgangsabgaben“.
* **§ 90 Abs 2 und 3:** Verwertung bei „raschem Verderben oder einer erheblichen Wertminderung“ oder unverhältnismäßigen Kosten; sie unterbleibt, solange die Gegenstände „für Beweiszwecke benötigt werden“.
* **§ 91 Abs 2:** „Beschlagnahmte Gegenstände sind unverzüglich zurückzugeben, wenn die Aufrechterhaltung der Beschlagnahme nicht gerechtfertigt ist.“
* **§ 92:** Einsicht in Geschäftsbücher, „sofern hiedurch die Tatbestandsermittlung nicht beeinträchtigt und das Verfahren nicht ungebührlich verzögert wird“; Abschrift, „wenn nicht Verdunkelungsgefahr oder Verabredungsgefahr besteht“.
* **§ 96:** Gesuchte Beweismittel sind zu beschlagnahmen, „ohne daß es hiezu einer besonderen Anordnung bedarf“; andere „nur dann“, „wenn Gefahr im Verzug ist“.

## Rechtsprechung

Abfragen am 23. Dezember 2026 nach Norm: § 89 (VwGH 217, die jüngsten 25 Dokumente gelesen, dazu nach Absätzen Abs 2 (33), Abs 3 (25), Abs 4 (36), Abs 5 (49), Abs 7 (5), Abs 8 und 9 (je 0), je bis zu 30; VfGH 32, Justiz 2), § 90 (VwGH 1), § 91 (VwGH 40, die jüngsten 25; VfGH 12), § 92 (VwGH 2), § 96 (VwGH 21). Volltext beim VwGH: »FinStrG UND „§ 89 Abs. 4“« (19), »FinStrG UND „§ 89 Abs. 5“« (42), »FinStrG UND „§ 89 Abs. 7“« (10). Das Bundesfinanzgericht ist nicht durchsucht.

* **VwGH Ra 2026/16/0048** (ECLI:AT:VWGH:2026:RA2026160048.L00): Anfechten darf den Beschlagnahmebescheid nach § 152 Abs 1 der Adressat; verfassungskonform auch der Beschuldigte und »darüber hinaus auch dem Eigentümer der beschlagnahmten Sachen«, nicht aber der Leasingnehmer. So rechnet `darfBeschlagnahmeAnfechten`.
* **VfGH E 555/2020** (ECLI:AT:VFGH:2020:E555.2020): Beschlagnahmebescheide können auch in Rechte des Beschuldigten und des Eigentümers eingreifen; deshalb sei es »geboten, diesen Personen eine effektive Rechtsschutzmöglichkeit einzuräumen«.
* **VwGH 2003/16/0119** (ECLI:AT:VWGH:2006:2003160119.X01): Die Rückgabepflicht »stellt nicht auf die Eigentumsverhältnisse ab«; zurückzustellen ist an die Person, »die zum Zeitpunkt der Beschlagnahme die Sache innegehabt hat« (`rueckgabepflicht`).
* **VwGH 2000/16/0028** (ECLI:AT:VWGH:2001:2000160028.X04): Über die Rückgabepflicht »ist kein Bescheid zu erlassen«; sie tritt »unmittelbar kraft Gesetzes« ein, auch ohne Antrag.
* **VwGH 88/16/0027** (ECLI:AT:VWGH:1989:1988160027.X03): Für die Beschlagnahme ist die Einleitung eines Finanzstrafverfahrens »nicht Tatbestandsvoraussetzung«.
* **VwGH 96/15/0225** (ECLI:AT:VWGH:1997:1996150225.X03): § 89 Abs 3 lit a gilt auch, wenn der Rechtsanwalt »unmittelbarer Täter« ist. In diesem Fall dürfen Unterlagen, die zu seiner Information hergestellt wurden, aber »nicht zum Nachteil des Klienten herangezogen werden«, »falls nicht ein Zusammenwirken von Parteienvertreter und Klient« vorliegt (X08; Verwertungsverbot des § 98 Abs 4).
* **VwGH 92/15/0090** (ECLI:AT:VWGH:1992:1992150090.X04): Honorarnoten und Quittungen eines Rechtsanwalts sind nicht schon deshalb »als zur Information des Rechtsanwaltes hergestellt« anzusehen, weil Namen von Klienten darin stehen.
* **VwGH 96/15/0267:** Aus dem Bankgeheimnis folgt eine Schranke nur für die Beschlagnahme bei Kreditinstituten und »nur für auf § 89 Abs. 3 lit. b FinStrG gestützte Maßnahmen«. Ist die Bank selbst verdächtig, gilt die Schranke daher nicht (`zulaessig`).
* **VwGH 90/14/0238** (ECLI:AT:VWGH:1991:1990140238.X02): Zwischen dem Geheimnis und dem Verfahren muss ein konkreter Zusammenhang bestehen, und dieser muss »außerdem ein unmittelbarer sein« (`Bankfall.geheimnisUnmittelbar`; zum Kreditwesengesetz, dem Vorläufer des BWG).
* **VwGH 88/16/0199** (ECLI:AT:VWGH:1989:1988160199.X04): Ohne Anordnung braucht es »konkrete, durch Tatsachen belegte Anhaltspunkte für die Gefahr der Zweckvereitelung«.
* **VwGH 87/15/0153** (ECLI:AT:VWGH:1989:1987150153.X02): Über die Freigabe gegen Erlag »hat die Abgabenbehörde Ermessen« zu üben, über die Rückgabe nach § 91 Abs 2 nicht. `freigabeErlaubt` sagt daher nur, ob die Freigabe möglich ist, `rueckgabepflicht` eine Pflicht.
* **VfGH B 144/86** (ECLI:AT:VFGH:1987:B144.1986): Das Gesetz geht davon aus, »daß der Hausdurchsuchungsbefehl einen Beschlagnahmebefehl enthält«.

**Materialien** (Auslegungshilfe, keine Rechtsprechung): ErläutRV 1190 BlgNR XXV. GP, Zu Z 7 (§ 89 Abs. 4): Das Beschlagnahmeverbot habe nur gegolten, wenn sich die Unterlagen ‚in der Gewahrsame des Verteidigers befinden‘; da dies ‚zu kurz greift‘, solle es auch beim Beschuldigten gelten.

## Befunde

* **Buchhaltung und Belege sind auch bei der Steuerberaterin nicht geschützt,** ihr Schriftverkehr mit dem Klienten schon (`beschlagnahme_schutz_beispiele`, `kanzlei_nur_lit_b`).
* **Seit 2018 kann auch der Beschuldigte die Versiegelung auslösen** (`finstrg_versiegelung_beispiele`).
* **Der Eigentümer darf den Bescheid bekämpfen, bekommt die Sache aber nicht:** Zurückgegeben wird sie dem, dem sie abgenommen wurde (`beschlagnahme_anfechtung_faelle`, `finstrg_rueckgabe_beispiele`).
* **Der Erlag der Lagerkosten hilft nicht bei verderblicher Ware** (`finstrg_verwertung_beispiele`).

## Spannungen

* **Wie viel Gefahr verlangt „Gefahr im Verzug“?** VwGH 96/16/0227 (ECLI:AT:VWGH:1996:1996160227.X04): »schon die geringste Gefahr reicht zur Beschlagnahme ohne schriftlichen Auftrag aus«. VwGH 90/16/0008 (ECLI:AT:VWGH:1990:1990160008.X05): Der Bescheid müsste »mit hoher Wahrscheinlichkeit« zu spät kommen. Beispiel: Der Inhaber könnte die Ware theoretisch wegschaffen, macht aber keine Anstalten. Das Modell entscheidet das nicht; `Grundlage.ohneAnordnung` nimmt das Ergebnis als Wertung.

## Auslegung

* **Verteidigungsunterlagen beim Beschuldigten:** Abs 4 beginnt mit „In den Fällen des Abs. 3 lit. b“. Lesart 1: Der Verweis schließt nur den Fall aus, dass der Verteidiger selbst verdächtig ist (`verteidigungsschutz`, nach dem Zweck in den Materialien). Lesart 2: Geschützt sind nur Bücher, Belege und Tatgegenstände (`verteidigungsschutzEng`). Beispiel: der Brief an die Verteidigerin, der beim Beschuldigten liegt. Lesart 1 schützt ihn, Lesart 2 nicht (`verteidigungsschutz_lesarten`). Eine Entscheidung zur Fassung seit 2016 ist nicht gefunden.
* **Verschlossener Brief bei der Post:** Abs 9 geht als besondere Regel dem Abs 8 vor. Gegenlesart: Beide gelten nebeneinander; dann dürfte ein Brief bei bloßem Schmuggelverdacht ohne Hausdurchsuchung oder Festnahme nicht beschlagnahmt werden, ein Paket schon.
* **Abwesenheit bei der Beschlagnahme (Abs 5):** „oder ist er bei der Beschlagnahme nicht anwesend“ kann nur den Verschwiegenen meinen (so `zuVersiegeln`, wie vor 2018) oder seit 2018 auch den Beschuldigten. Beispiel: Beschlagnahme in der Wohnung, der Beschuldigte ist auf Reisen. Nach der ersten Lesart wird nicht versiegelt, nach der zweiten schon.

## Zeitlicher Bereich

* Funktionen mit Tag sind für Tage ab 1. Jänner 2008 geprüft, Funktionen ohne Tag geben die heutige Fassung wieder.

## Nicht modelliert

* Zustellung und Hinterlegung des Bescheides, die Bestätigung nach § 91 Abs 1, die Verwahrung und das Verfügungsverbot nach § 90 Abs 1, die Verständigung vor der Verwertung.
* Beschwerde gegen eine Beschlagnahme ohne Bescheid und die Frist (§§ 150, 152), Verwertungsverbote nach § 98 Abs 4.
* Ob etwas verfallsbedroht ist: `Verfallsdrohung`. Ob eine Verschwiegenheitspflicht besteht und wer verdächtig ist: Eingaben. Für Datenträger seit 2026 `Datentraeger`.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 89 bis 92, 96 FinStrG (Beschlagnahme, Verschwiegenheit, Verteidigung, Bankgeheimnis, Versiegelung, Freigabe, Rückgabe), VwGH Ra 2026/16/0048, 2003/16/0119, 96/15/0225, VfGH E 555/2020 | `finstrg_beschlagnahme_beispiele`, `kanzlei_nur_lit_b`, `verteidigungsschutz_lesarten`, `bankgeheimnis_wie_38_bwg`, `beschlagnahme_anfechtung_faelle`

namespace AustrianLawLean.FinStrG.Beschlagnahme

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung
open Geltung (seit)

/-! ## Voraussetzungen und Form (§ 89 Abs 1 und 2, § 96) -/

/-- Der Gegenstand und wozu er gebraucht wird. -/
structure Sache where
  /-- Der Gegenstand ist vom Verfall bedroht. -/
  verfallsbedroht : Bool
  /-- Die Beschlagnahme ist zur Sicherung des Verfalls geboten. -/
  verfallssicherungGeboten : Wertung
  /-- Der Gegenstand kommt als Beweismittel in Betracht. -/
  beweismittel : Bool
  /-- Die Beschlagnahme ist zur Beweissicherung geboten. -/
  beweissicherungGeboten : Wertung
  deriving DecidableEq, Repr

/-- § 89 Abs 1: Ist die Beschlagnahme „zur Sicherung des Verfalls oder zur Beweissicherung geboten“? -/
def geboten (s : Sache) : Wertung :=
  Wertung.oder (Wertung.und (Wertung.ofBool s.verfallsbedroht) s.verfallssicherungGeboten) (Wertung.und (Wertung.ofBool s.beweismittel) s.beweissicherungGeboten)

/-- Musterfall: Schmuggelware, die für verfallen erklärt werden kann. -/
def musterWare : Sache := ⟨true, .ja, false, .nein⟩

/-- Musterfall: Buchhaltung als Beweismittel. -/
def musterBeweis : Sache := ⟨false, .nein, true, .ja⟩

/-- Beispiele zu beiden Zwecken. -/
theorem beschlagnahme_geboten_beispiele :
    geboten musterWare = .ja ∧ geboten musterBeweis = .ja ∧ geboten { musterWare with verfallsbedroht := false } = .nein ∧ geboten { musterWare with verfallssicherungGeboten := .nein } = .nein ∧
    geboten { musterBeweis with beweismittel := false } = .nein ∧ geboten { musterBeweis with beweissicherungGeboten := .nein } = .nein ∧ geboten { musterBeweis with beweissicherungGeboten := .offen } = .offen := by
  decide

/-- Worauf die Organe die Wegnahme stützen. -/
inductive Grundlage where
  /-- Bescheid der Finanzstrafbehörde (§ 89 Abs 1). -/
  | bescheid
  /-- Bei einer Durchsuchung wurde ein gesuchtes Beweismittel gefunden (§ 96 Satz 1). -/
  | gesuchtesGefunden
  /-- Ohne Anordnung; auch andere Beweismittel, die bei einer Durchsuchung auftauchen (§ 89 Abs 2, § 96 Satz 2). `gefahr`: Gefahr im Verzug. -/
  | ohneAnordnung (gefahr : Wertung)
  deriving DecidableEq, Repr

/-- § 89 Abs 1 und 2, § 96: Trägt die Grundlage die Beschlagnahme der Form nach? -/
def formGedeckt : Grundlage → Wertung
  | .bescheid | .gesuchtesGefunden => .ja
  | .ohneAnordnung gefahr => gefahr

/-! ## Verschwiegenheit, Verteidigung, Bank (§ 89 Abs 3 bis 5) -/

/-- Art der Unterlage nach § 89 Abs 3 lit b. -/
inductive Unterlage where
  /-- Bücher oder Aufzeichnungen nach §§ 124 bis 130 BAO. -/
  | buecher
  /-- Dazugehörende Belege. -/
  | belege
  /-- Zur Begehung des Finanzvergehens bestimmt. -/
  | tatmittel
  /-- Hat das Finanzvergehen erleichtert. -/
  | taterleichterung
  /-- Rührt aus dem Finanzvergehen her. -/
  | ausDerTat
  /-- Etwas anderes, etwa Schriftverkehr mit dem Klienten. -/
  | sonstige
  deriving DecidableEq, Repr

/-- § 89 Abs 3 lit b: Ist das eine Unterlage, die auch beim Verschwiegenen beschlagnahmt werden darf? -/
def Unterlage.nachLitB : Unterlage → Bool
  | .sonstige => false
  | _ => true

/-- Bei wem der Gegenstand liegt und wovor er geschützt sein könnte. -/
structure Schutzlage where
  /-- Er liegt bei jemandem, der gesetzlich zur Verschwiegenheit verpflichtet ist, und die Pflicht erstreckt sich darauf. -/
  beimVerschwiegenen : Bool
  /-- Begründeter Verdacht, dass der zur Verschwiegenheit Verpflichtete selbst Beteiligter, Hehler oder Begünstigender ist (Abs 3 lit a). -/
  verschwiegenerVerdaechtig : Wertung
  unterlage : Unterlage
  /-- Zur Information des Verteidigers für Beratung oder Verteidigung hergestellt, von ihm oder vom Beschuldigten (Abs 4 Satz 1). -/
  fuerVerteidigung : Bool
  deriving DecidableEq, Repr

/-- § 89 Abs 4 Satz 1: Ist die Unterlage als Verteidigungsunterlage geschützt? Der Schutz gilt nur „in den Fällen des Abs. 3 lit. b“, also nicht, wenn der Verschwiegene selbst verdächtig ist. Seit 2. August 2016 gilt er auch, wenn die Unterlage nicht beim Verteidiger liegt; für diesen Fall
    folgt das Modell dem Zweck der Änderung (`verteidigungsschutzEng` ist die Gegenlesart). -/
def verteidigungsschutz (tag : Datum) (s : Schutzlage) : Wertung :=
  if s.fuerVerteidigung && (s.beimVerschwiegenen || seit .laenderbericht2016 tag) then Wertung.nicht s.verschwiegenerVerdaechtig else .nein

/-- Gegenlesart: Der Verweis auf Abs 3 lit b begrenzt den Schutz auch der Sache nach auf Bücher, Belege und Tatgegenstände. Schriftverkehr zur Verteidigung wäre dann beim Beschuldigten nicht geschützt. -/
def verteidigungsschutzEng (tag : Datum) (s : Schutzlage) : Wertung := if s.unterlage.nachLitB then verteidigungsschutz tag s else .nein

/-- § 89 Abs 3 und 4 Satz 1: Lassen Verschwiegenheit und Verteidigung die Beschlagnahme zu? -/
def schutzLaesstZu (tag : Datum) (s : Schutzlage) : Wertung :=
  Wertung.und (if s.beimVerschwiegenen then Wertung.oder s.verschwiegenerVerdaechtig (Wertung.ofBool s.unterlage.nachLitB) else .ja) (Wertung.nicht (verteidigungsschutz tag s))

/-- Musterfall: Die Unterlage liegt beim Beschuldigten und hat mit der Verteidigung nichts zu tun. -/
def musterFrei : Schutzlage := ⟨false, .nein, .sonstige, false⟩

/-- Musterfall: Schriftverkehr in der Kanzlei der Steuerberaterin, die selbst nicht verdächtig ist. -/
def musterKanzlei : Schutzlage := ⟨true, .nein, .sonstige, false⟩

/-- **Satz:** In der Kanzlei eines Unverdächtigen darf anderes als Bücher, Belege und Tatgegenstände nie beschlagnahmt werden. -/
theorem kanzlei_nur_lit_b (tag : Datum) (s : Schutzlage) (hk : s.beimVerschwiegenen = true) (hv : s.verschwiegenerVerdaechtig = .nein) (hu : s.unterlage = .sonstige) : schutzLaesstZu tag s = .nein := by
  simp [schutzLaesstZu, hk, hv, hu, Unterlage.nachLitB, Wertung.ofBool, Wertung.oder, Wertung.und]

/-- Beispiele: jede Alternative des Abs 3, die Verteidigungsunterlage in der Kanzlei und beim Beschuldigten, Grenztag 2. August 2016. -/
theorem beschlagnahme_schutz_beispiele :
    let t : Datum := ⟨2026, 3, 2⟩
    schutzLaesstZu t musterFrei = .ja ∧ schutzLaesstZu t musterKanzlei = .nein ∧ schutzLaesstZu t { musterKanzlei with verschwiegenerVerdaechtig := .ja } = .ja ∧ schutzLaesstZu t { musterKanzlei with verschwiegenerVerdaechtig := .offen } = .offen ∧
    schutzLaesstZu t { musterKanzlei with unterlage := .buecher } = .ja ∧ schutzLaesstZu t { musterKanzlei with unterlage := .belege } = .ja ∧ schutzLaesstZu t { musterKanzlei with unterlage := .tatmittel } = .ja ∧
    schutzLaesstZu t { musterKanzlei with unterlage := .taterleichterung } = .ja ∧ schutzLaesstZu t { musterKanzlei with unterlage := .ausDerTat } = .ja ∧
    schutzLaesstZu t { musterKanzlei with unterlage := .buecher, fuerVerteidigung := true } = .nein ∧ schutzLaesstZu t { musterKanzlei with fuerVerteidigung := true, verschwiegenerVerdaechtig := .ja } = .ja ∧
    schutzLaesstZu t { musterFrei with fuerVerteidigung := true } = .nein ∧ schutzLaesstZu ⟨2016, 8, 2⟩ { musterFrei with fuerVerteidigung := true } = .nein ∧ schutzLaesstZu ⟨2016, 8, 1⟩ { musterFrei with fuerVerteidigung := true } = .ja ∧
    schutzLaesstZu ⟨2016, 8, 1⟩ { musterKanzlei with unterlage := .buecher, fuerVerteidigung := true } = .nein := by
  decide +kernel

/-- Wo sich die Lesarten zum Schutz der Verteidigung trennen: beim Brief an die Verteidigerin, der beim Beschuldigten liegt. In der Buchhaltung, die für die Verteidigung aufbereitet wurde, stimmen sie überein. -/
theorem verteidigungsschutz_lesarten :
    verteidigungsschutz ⟨2026, 3, 2⟩ { musterFrei with fuerVerteidigung := true } = .ja ∧ verteidigungsschutzEng ⟨2026, 3, 2⟩ { musterFrei with fuerVerteidigung := true } = .nein ∧
    verteidigungsschutz ⟨2026, 3, 2⟩ { musterFrei with fuerVerteidigung := true, unterlage := .buecher } = .ja ∧ verteidigungsschutzEng ⟨2026, 3, 2⟩ { musterFrei with fuerVerteidigung := true, unterlage := .buecher } = .ja := by
  decide +kernel

/-- Unterlagen einer Bank, die ein Bankgeheimnis betreffen (§ 89 Abs 4 Satz 2). -/
structure Bankfall where
  /-- Das Finanzvergehen ist vorsätzlich. -/
  vorsaetzlich : Bool
  /-- Es ist eine Finanzordnungswidrigkeit. -/
  ordnungswidrigkeit : Bool
  /-- Wegen dieses Finanzvergehens läuft ein Strafverfahren (§ 38 Abs 2 Z 1 BWG). -/
  strafverfahren : Bool
  /-- Es hängt unmittelbar mit einem Finanzvergehen zusammen, für das das Bankgeheimnis aufgehoben ist. -/
  zusammenhang : Wertung
  /-- Was die Unterlage verrät, hängt unmittelbar mit dem Verfahren wegen dieses Finanzvergehens zusammen (VwGH 90/14/0238). -/
  geheimnisUnmittelbar : Wertung
  /-- Amtshilfefall nach § 2 Abs 2 ADG. -/
  amtshilfe : Bool
  deriving DecidableEq, Repr

/-- § 89 Abs 4 Satz 2: Erlaubt das Bankgeheimnis die Beschlagnahme? Der Amtshilfefall steht seit 1. Jänner 2011 im Gesetz. -/
def bankgeheimnisLaesstZu (tag : Datum) (b : Bankfall) : Wertung :=
  Wertung.oder (Wertung.ofBool (b.amtshilfe && seit .novelle2011 tag)) (Wertung.und (Wertung.ofBool (b.vorsaetzlich && !b.ordnungswidrigkeit)) (Wertung.und (Wertung.oder (Wertung.ofBool b.strafverfahren) b.zusammenhang) b.geheimnisUnmittelbar))

/-- Musterfall: laufendes Strafverfahren wegen vorsätzlicher Abgabenhinterziehung. -/
def musterBank : Bankfall := ⟨true, false, true, .nein, .ja, false⟩

/-- Beispiele zu jeder Voraussetzung und Grenztag 1. Jänner 2011. -/
theorem beschlagnahme_bank_beispiele :
    let t : Datum := ⟨2026, 3, 2⟩
    bankgeheimnisLaesstZu t musterBank = .ja ∧ bankgeheimnisLaesstZu t { musterBank with vorsaetzlich := false } = .nein ∧ bankgeheimnisLaesstZu t { musterBank with ordnungswidrigkeit := true } = .nein ∧ bankgeheimnisLaesstZu t { musterBank with strafverfahren := false } = .nein ∧
    bankgeheimnisLaesstZu t { musterBank with strafverfahren := false, zusammenhang := .ja } = .ja ∧ bankgeheimnisLaesstZu t { musterBank with strafverfahren := false, zusammenhang := .offen } = .offen ∧ bankgeheimnisLaesstZu t { musterBank with geheimnisUnmittelbar := .nein } = .nein ∧
    bankgeheimnisLaesstZu ⟨2011, 1, 1⟩ { musterBank with vorsaetzlich := false, amtshilfe := true } = .ja ∧ bankgeheimnisLaesstZu ⟨2010, 12, 31⟩ { musterBank with vorsaetzlich := false, amtshilfe := true } = .nein := by
  decide +kernel

/-- **Brücke zu § 38 BWG:** Im laufenden Strafverfahren, mit unmittelbarem Zusammenhang und ohne Amtshilfe, stimmt das Ergebnis mit der Ausnahme des § 38 Abs 2 Z 1 BWG überein: Beide verlangen ein vorsätzliches Finanzvergehen, das keine Finanzordnungswidrigkeit ist. -/
theorem bankgeheimnis_wie_38_bwg (tag : Datum) (v o : Bool) :
    bankgeheimnisLaesstZu tag ⟨v, o, true, .nein, .ja, false⟩ = .ja ↔
      BWG.Bankgeheimnis.pruefung { BWG.Bankgeheimnis.dritterOhneGrund with anfrager := .finanzstrafbehoerde, massgabeErfuellt := true, vorsatzFinanzvergehen := v && !o } = .darfOffenbaren (.abs2 1) := by
  cases v <;> cases o <;> simp [bankgeheimnisLaesstZu, Wertung.ofBool, Wertung.und, Wertung.oder] <;> decide

/-! ## Briefe und Post (§ 89 Abs 8 und 9) -/

/-- Ob der Gegenstand unter die Sonderregeln für Briefe und Post fällt. -/
inductive Sendung where
  /-- Weder verschlossenes Schriftstück noch Sendung bei der Post. -/
  | keine
  /-- Verschlossener Brief oder anderes verschlossenes Schriftstück, nicht bei der Post. -/
  | verschlossen
  /-- Sendung im Gewahrsam der Post. `vonOderAnBeschuldigten`: Er schickt sie ab oder sie ist an ihn gerichtet; `schmuggelverdacht`: Verdacht eines Schmuggels oder einer Hinterziehung von Eingangs- oder Ausgangsabgaben wegen des Inhalts. -/
  | beiDerPost (vonOderAnBeschuldigten : Bool) (schmuggelverdacht : Wertung)
  deriving DecidableEq, Repr

/-- § 89 Abs 8 und 9: Lassen die Sonderregeln für Briefe und Post die Beschlagnahme zu? `durchsuchungOderFestnahme`: Es ist ein Fall einer Hausdurchsuchung oder Festnahme. Für Sendungen bei der Post gilt Abs 9 als besondere Regel. -/
def sendungLaesstZu (durchsuchungOderFestnahme : Bool) : Sendung → Wertung
  | .keine => .ja
  | .verschlossen => Wertung.ofBool durchsuchungOderFestnahme
  | .beiDerPost v s => Wertung.oder (Wertung.ofBool (durchsuchungOderFestnahme && v)) s

/-- Beispiele zu Briefen und Paketen. -/
theorem beschlagnahme_post_beispiele :
    sendungLaesstZu false .keine = .ja ∧ sendungLaesstZu false .verschlossen = .nein ∧ sendungLaesstZu true .verschlossen = .ja ∧ sendungLaesstZu true (.beiDerPost true .nein) = .ja ∧ sendungLaesstZu true (.beiDerPost false .nein) = .nein ∧
    sendungLaesstZu false (.beiDerPost true .nein) = .nein ∧ sendungLaesstZu false (.beiDerPost false .ja) = .ja := by
  decide

/-! ## Gesamtergebnis und Versiegelung -/

/-- Alles, was über die Beschlagnahme eines Gegenstandes entscheidet. -/
structure Fall where
  sache : Sache
  grundlage : Grundlage
  schutz : Schutzlage
  /-- Nur bei Unterlagen einer Bank, die ein Bankgeheimnis betreffen. -/
  bank : Option Bankfall
  sendung : Sendung
  /-- Hausdurchsuchung oder Festnahme. -/
  durchsuchungOderFestnahme : Bool
  deriving DecidableEq, Repr

/-- §§ 89, 96: Ist die Beschlagnahme zulässig? Das Bankgeheimnis schränkt sie nicht ein, wenn die Bank selbst im Verdacht steht (VwGH 96/15/0267). -/
def zulaessig (tag : Datum) (f : Fall) : Wertung :=
  Wertung.und (geboten f.sache) <| Wertung.und (formGedeckt f.grundlage) <| Wertung.und (schutzLaesstZu tag f.schutz) <|
    Wertung.und (match f.bank with | none => .ja | some b => Wertung.oder f.schutz.verschwiegenerVerdaechtig (bankgeheimnisLaesstZu tag b)) (sendungLaesstZu f.durchsuchungOderFestnahme f.sendung)

/-- Musterfall: Die Behörde beschlagnahmt mit Bescheid die Buchhaltung beim Beschuldigten. -/
def musterFall : Fall := ⟨musterBeweis, .bescheid, musterFrei, none, .keine, false⟩

/-- **Satz:** Ohne Bescheid und ohne Gefahr im Verzug darf nur weggenommen werden, was bei einer Durchsuchung gesucht und gefunden wurde. -/
theorem ohne_anordnung_nur_bei_gefahr (tag : Datum) (f : Fall) (h : f.grundlage = .ohneAnordnung .nein) : zulaessig tag f = .nein := by
  simp only [zulaessig, h, formGedeckt]
  cases geboten f.sache <;> rfl

/-- Beispiele: jede Voraussetzung einmal verfehlt; Zufallsfund bei der Durchsuchung nur bei Gefahr im Verzug. -/
theorem finstrg_beschlagnahme_beispiele :
    let t : Datum := ⟨2026, 3, 2⟩
    zulaessig t musterFall = .ja ∧ zulaessig t { musterFall with sache := musterWare } = .ja ∧ zulaessig t { musterFall with sache := { musterBeweis with beweissicherungGeboten := .nein } } = .nein ∧
    zulaessig t { musterFall with grundlage := .gesuchtesGefunden, durchsuchungOderFestnahme := true } = .ja ∧ zulaessig t { musterFall with grundlage := .ohneAnordnung .nein } = .nein ∧ zulaessig t { musterFall with grundlage := .ohneAnordnung .ja } = .ja ∧
    zulaessig t { musterFall with grundlage := .ohneAnordnung .offen } = .offen ∧ zulaessig t { musterFall with schutz := musterKanzlei } = .nein ∧ zulaessig t { musterFall with bank := some musterBank } = .ja ∧
    zulaessig t { musterFall with bank := some { musterBank with vorsaetzlich := false } } = .nein ∧ zulaessig t { musterFall with bank := some { musterBank with vorsaetzlich := false }, schutz := { musterKanzlei with verschwiegenerVerdaechtig := .ja } } = .ja ∧ zulaessig t { musterFall with sendung := .verschlossen } = .nein ∧ zulaessig t { musterFall with sendung := .verschlossen, durchsuchungOderFestnahme := true } = .ja := by
  decide +kernel

/-- Wer bei der Beschlagnahme was vorbringt (§ 89 Abs 5). -/
structure Einwand where
  /-- Der zur Verschwiegenheit Verpflichtete behauptet, die Voraussetzungen nach Abs 3 und 4 lägen nicht vor. -/
  vomVerschwiegenen : Bool
  /-- Der Beschuldigte behauptet es. -/
  vomBeschuldigten : Bool
  /-- Der zur Verschwiegenheit Verpflichtete ist bei der Beschlagnahme anwesend. -/
  verschwiegenerAnwesend : Bool
  deriving DecidableEq, Repr

/-- § 89 Abs 5: Müssen die Organe den Gegenstand „ohne weitere Untersuchung unter Siegel“ nehmen und dem Vorsitzenden eines Spruchsenates vorlegen? Es genügt, dass der Einwand erhoben wird; ob er stimmt, entscheidet erst der Vorsitzende. `beimVerschwiegenen`: Der Gegenstand liegt bei einem zur
    Verschwiegenheit Verpflichteten; nur dann zählt dessen Abwesenheit. Der Einwand des Beschuldigten zählt seit 15. August 2018. -/
def zuVersiegeln (tag : Datum) (beimVerschwiegenen : Bool) (e : Einwand) : Bool :=
  e.vomVerschwiegenen || (e.vomBeschuldigten && seit .milderung2018 tag) || (beimVerschwiegenen && !e.verschwiegenerAnwesend)

/-- Musterfall: Die Steuerberaterin ist da und niemand widerspricht. -/
def ohneEinwand : Einwand := ⟨false, false, true⟩

/-- Beispiele zur Versiegelung und Grenztag 15. August 2018. -/
theorem finstrg_versiegelung_beispiele :
    let t : Datum := ⟨2026, 3, 2⟩
    zuVersiegeln t true ohneEinwand = false ∧ zuVersiegeln t true { ohneEinwand with vomVerschwiegenen := true } = true ∧ zuVersiegeln t true { ohneEinwand with verschwiegenerAnwesend := false } = true ∧
    zuVersiegeln t false { ohneEinwand with vomBeschuldigten := true } = true ∧ zuVersiegeln t false { ohneEinwand with verschwiegenerAnwesend := false } = false ∧ zuVersiegeln t false ohneEinwand = false ∧
    zuVersiegeln ⟨2018, 8, 15⟩ true { ohneEinwand with vomBeschuldigten := true } = true ∧ zuVersiegeln ⟨2018, 8, 14⟩ true { ohneEinwand with vomBeschuldigten := true } = false := by
  decide +kernel

/-! ## Freigabe, Verwertung, Rückgabe, Einsicht (§ 89 Abs 7, §§ 90 bis 92) -/

/-- Umstände der Freigabe gegen Geld (§ 89 Abs 7). -/
structure Freigabelage where
  /-- Der Gegenstand ist vom Verfall bedroht. -/
  verfallsbedroht : Bool
  /-- Ein Geldbetrag in Höhe des Wertes ist erlegt. -/
  wertErlegt : Bool
  /-- Er wird auch für Beweiszwecke benötigt (lit a). -/
  alsBeweisBenoetigt : Bool
  /-- Monopolgegenstand oder gesetzliche Verkehrsbeschränkung (lit b). -/
  verkehrsbeschraenkt : Bool
  /-- Eine gesetzwidrige Verwendung ist zu besorgen (lit c). -/
  gesetzwidrigeVerwendung : Wertung
  /-- In einem anderen Verfahren beschlagnahmt oder die Beschlagnahme droht aktenkundig (lit d). -/
  andereBeschlagnahme : Bool
  deriving DecidableEq, Repr

/-- § 89 Abs 7: Darf die Behörde den Gegenstand gegen Erlag des Wertes freigeben? `ja` heißt nur, dass sie darf („kann“); auch andere Gründe können dagegen sprechen („insbesondere“). -/
def freigabeErlaubt (l : Freigabelage) : Wertung :=
  Wertung.und (Wertung.ofBool (l.verfallsbedroht && l.wertErlegt && !l.alsBeweisBenoetigt && !l.verkehrsbeschraenkt && !l.andereBeschlagnahme)) (Wertung.nicht l.gesetzwidrigeVerwendung)

/-- Musterfall: ein geschmuggeltes Auto, dessen Wert erlegt ist. -/
def musterFreigabe : Freigabelage := ⟨true, true, false, false, .nein, false⟩

/-- Beispiele zu jedem Hindernis. -/
theorem finstrg_freigabe_beispiele :
    freigabeErlaubt musterFreigabe = .ja ∧ freigabeErlaubt { musterFreigabe with verfallsbedroht := false } = .nein ∧ freigabeErlaubt { musterFreigabe with wertErlegt := false } = .nein ∧ freigabeErlaubt { musterFreigabe with alsBeweisBenoetigt := true } = .nein ∧
    freigabeErlaubt { musterFreigabe with verkehrsbeschraenkt := true } = .nein ∧ freigabeErlaubt { musterFreigabe with gesetzwidrigeVerwendung := .ja } = .nein ∧ freigabeErlaubt { musterFreigabe with gesetzwidrigeVerwendung := .offen } = .offen ∧ freigabeErlaubt { musterFreigabe with andereBeschlagnahme := true } = .nein := by
  decide

/-- Umstände der Verwertung vor dem Ende des Verfahrens (§ 90 Abs 2 und 3). -/
structure Verwertungslage where
  /-- Der Gegenstand verdirbt rasch. -/
  verdirbt : Bool
  /-- Ihm droht eine erhebliche Wertminderung. -/
  wertminderung : Wertung
  /-- Die Aufbewahrung kostet unverhältnismäßig viel. -/
  kostenUnverhaeltnismaessig : Wertung
  /-- Ein Betrag, der diese Kosten deckt, ist rechtzeitig erlegt. -/
  kostenErlegt : Bool
  /-- Der verfallsbedrohte Gegenstand wird für Beweiszwecke benötigt. -/
  alsBeweisBenoetigt : Bool
  deriving DecidableEq, Repr

/-- § 90 Abs 2 und 3: Darf die Behörde den Gegenstand schon während des Verfahrens verwerten? -/
def verwertungErlaubt (l : Verwertungslage) : Wertung :=
  Wertung.und (Wertung.ofBool !l.alsBeweisBenoetigt) (Wertung.oder (Wertung.ofBool l.verdirbt) (Wertung.oder l.wertminderung (Wertung.und l.kostenUnverhaeltnismaessig (Wertung.ofBool !l.kostenErlegt))))

/-- Musterfall: haltbare Ware ohne besondere Kosten. -/
def musterVerwertung : Verwertungslage := ⟨false, .nein, .nein, false, false⟩

/-- Beispiele: Der Erlag der Kosten hilft nur gegen die Verwertung wegen der Kosten, nicht bei verderblicher Ware. -/
theorem finstrg_verwertung_beispiele :
    verwertungErlaubt musterVerwertung = .nein ∧ verwertungErlaubt { musterVerwertung with verdirbt := true } = .ja ∧ verwertungErlaubt { musterVerwertung with wertminderung := .ja } = .ja ∧ verwertungErlaubt { musterVerwertung with wertminderung := .offen } = .offen ∧
    verwertungErlaubt { musterVerwertung with kostenUnverhaeltnismaessig := .ja } = .ja ∧ verwertungErlaubt { musterVerwertung with kostenUnverhaeltnismaessig := .ja, kostenErlegt := true } = .nein ∧ verwertungErlaubt { musterVerwertung with verdirbt := true, kostenErlegt := true } = .ja ∧
    verwertungErlaubt { musterVerwertung with verdirbt := true, alsBeweisBenoetigt := true } = .nein := by
  decide

/-- Wer die Sache zurückhaben will. -/
inductive Anspruchsteller where
  /-- Die Person, der die Sache abgenommen wurde. -/
  | bisherigerInhaber
  /-- Der Eigentümer, dem sie nicht abgenommen wurde. -/
  | andererEigentuemer
  deriving DecidableEq, Repr

/-- § 91 Abs 2: Hat die Behörde die Sache dieser Person zurückzugeben? Die Pflicht entsteht ohne Antrag und ohne Bescheid, sobald die Beschlagnahme nicht mehr gerechtfertigt ist, und zwar gegenüber der Person, der die Sache abgenommen wurde. -/
def rueckgabepflicht (gerechtfertigt : Wertung) : Anspruchsteller → Wertung
  | .bisherigerInhaber => Wertung.nicht gerechtfertigt
  | .andererEigentuemer => .nein

/-- Beispiele zur Rückgabe. -/
theorem finstrg_rueckgabe_beispiele :
    rueckgabepflicht .nein .bisherigerInhaber = .ja ∧ rueckgabepflicht .ja .bisherigerInhaber = .nein ∧ rueckgabepflicht .offen .bisherigerInhaber = .offen ∧ rueckgabepflicht .nein .andererEigentuemer = .nein := by
  decide

/-- Umstände, die gegen Einsicht oder Abschrift sprechen (§ 92). -/
structure Einsichtslage where
  /-- Der Eigentümer oder eine von ihm bevollmächtigte Person verlangt es. -/
  berechtigterVerlangt : Bool
  /-- Die Einsicht beeinträchtigt die Ermittlung des Tatbestandes. -/
  ermittlungBeeintraechtigt : Wertung
  /-- Sie verzögert das Verfahren ungebührlich. -/
  verzoegert : Wertung
  /-- Verdunkelungsgefahr oder Verabredungsgefahr. -/
  verdunkelungOderVerabredung : Wertung
  deriving DecidableEq, Repr

/-- § 92 Satz 1: Muss die Behörde Einsicht in beschlagnahmte Geschäftsbücher, Aufzeichnungen und Belege geben? -/
def buechereinsicht (l : Einsichtslage) : Wertung := Wertung.und (Wertung.ofBool l.berechtigterVerlangt) (Wertung.und (Wertung.nicht l.ermittlungBeeintraechtigt) (Wertung.nicht l.verzoegert))

/-- § 92 Satz 2: Muss sie auch die Abschrift bewilligen? Sie setzt die Einsicht voraus. -/
def abschrift (l : Einsichtslage) : Wertung := Wertung.und (buechereinsicht l) (Wertung.nicht l.verdunkelungOderVerabredung)

/-- Musterfall: Die Unternehmerin braucht ihre beschlagnahmten Bücher und nichts spricht dagegen. -/
def musterEinsicht : Einsichtslage := ⟨true, .nein, .nein, .nein⟩

/-- Beispiele zu Einsicht und Abschrift. -/
theorem finstrg_buechereinsicht_beispiele :
    buechereinsicht musterEinsicht = .ja ∧ abschrift musterEinsicht = .ja ∧ buechereinsicht { musterEinsicht with berechtigterVerlangt := false } = .nein ∧ buechereinsicht { musterEinsicht with ermittlungBeeintraechtigt := .ja } = .nein ∧ buechereinsicht { musterEinsicht with verzoegert := .ja } = .nein ∧
    buechereinsicht { musterEinsicht with verdunkelungOderVerabredung := .ja } = .ja ∧ abschrift { musterEinsicht with verdunkelungOderVerabredung := .ja } = .nein ∧ abschrift { musterEinsicht with verzoegert := .ja } = .nein := by
  decide

/-- Wer sich gegen einen Beschlagnahmebescheid wehren will. -/
inductive Beschwerdefuehrer where
  /-- Die Person, an die der Bescheid gerichtet ist. -/
  | adressat
  /-- Der Beschuldigte, auch wenn der Bescheid nicht an ihn gerichtet ist. -/
  | beschuldigter
  /-- Der Eigentümer der beschlagnahmten Sache, auch wenn der Bescheid nicht an ihn gerichtet ist. -/
  | eigentuemer
  /-- Andere Nebenbeteiligte (§ 76), etwa wer nur ein Pfandrecht hat. -/
  | andererNebenbeteiligter
  /-- Wer die Sache nur benützen durfte, etwa als Leasingnehmer. -/
  | nutzungsberechtigter
  deriving DecidableEq, Repr

/-- § 152 Abs 1 in der Auslegung von VfGH und VwGH: Darf die Person gegen den Beschlagnahmebescheid Beschwerde an das Bundesfinanzgericht erheben? -/
def darfBeschlagnahmeAnfechten : Beschwerdefuehrer → Bool
  | .adressat | .beschuldigter | .eigentuemer => true
  | .andererNebenbeteiligter | .nutzungsberechtigter => false

/-- Ausgewiesen (alle Fälle, VwGH Ra 2026/16/0048). -/
theorem beschlagnahme_anfechtung_faelle :
    darfBeschlagnahmeAnfechten .adressat = true ∧ darfBeschlagnahmeAnfechten .beschuldigter = true ∧ darfBeschlagnahmeAnfechten .eigentuemer = true ∧ darfBeschlagnahmeAnfechten .andererNebenbeteiligter = false ∧ darfBeschlagnahmeAnfechten .nutzungsberechtigter = false := by
  decide

end AustrianLawLean.FinStrG.Beschlagnahme
