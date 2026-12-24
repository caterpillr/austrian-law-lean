import AustrianLawLean.Grundlagen.MaterielleFrist
import AustrianLawLean.IO.Absonderung

/-!
# Miete, Pacht und Arbeitsverträge bei der Eröffnung (§§ 23 bis 25 IO)

Fassung: RIS, Insolvenzordnung (Gesetzesnummer `10001736`), geltende Fassung am 24. Dezember 2026, CC BY 4.0. § 23 (`NOR40236894`), § 24 (`NOR40236895`), § 25 (`NOR40236896`).

* **§ 23:** Ist der Schuldner Mieter oder Pächter, kann der Verwalter „unter Einhaltung der gesetzlichen oder der vereinbarten kürzeren Kündigungsfrist kündigen“, „unbeschadet des Anspruches auf Ersatz des verursachten Schadens“.
* **§ 24 Abs 1:** Ist er Vermieter oder Verpächter, „so tritt der Insolvenzverwalter in den Vertrag ein“. Eine Zinsvorauszahlung, die nicht im Grundbuch steht, gilt „nur für die Zeit“ „bis zu der das Bestandverhältnis im Falle unverzüglicher Kündigung“ dauern würde.
* **§ 25 Abs 1:** Ein angetretenes Arbeitsverhältnis kann innerhalb bestimmter Zeiträume „vom Arbeitnehmer durch vorzeitigen Austritt, wobei die Eröffnung des Insolvenzverfahrens als wichtiger Grund gilt, und vom Insolvenzverwalter“ durch Kündigung gelöst werden: „innerhalb eines Monats nach Eröffnung des Schuldenregulierungsverfahrens“ (Z 1), sonst innerhalb eines Monats nach der „öffentlicher Bekanntmachung des Beschlusses“ über die Schließung oder nach der Berichtstagsatzung, „es sei denn, das Gericht hat dort die Fortführung des Unternehmens beschlossen“ (Z 2), oder „im vierten Monat nach Eröffnung des Insolvenzverfahrens“ (Z 3).
* **§ 25 Abs 1a:** Bei besonderem Kündigungsschutz genügt es, dass „die Klage bzw. der Antrag auf Zustimmung zur Kündigung durch den Insolvenzverwalter fristgerecht eingebracht worden ist“; ebenso die Anzeige nach § 45a AMFG.
* **§ 25 Abs 1b:** Wird nur ein Bereich geschlossen, stehen die Rechte nur „in Bezug auf die Arbeitnehmer zu, die in dem betroffenen Unternehmensbereich beschäftigt sind“. Bei Fortführung kann der Verwalter nur Arbeitnehmer „in einzuschränkenden Bereichen“ kündigen; ihnen „steht ein Austrittsrecht nach Abs. 1 zu“.
* **§ 25 Abs 1c:** Bei Eigenverwaltung im Sanierungsverfahren kann der Schuldner das schon „innerhalb eines Monats nach der öffentlichen Bekanntmachung des Eröffnungsbeschlusses mit Zustimmung des Sanierungsverwalters“.
* **§ 25 Abs 2 und 3:** Den Schaden aus der Lösung kann der Arbeitnehmer „als Insolvenzforderung verlangen“. Ein Austritt ist unwirksam, „wenn er nur darauf gestützt wird, dass dem Arbeitnehmer das vor Eröffnung des Insolvenzverfahrens zustehende Entgelt ungebührlich geschmälert oder vorenthalten wurde“.

## Rechtsprechung

Abfrage am 24. Dezember 2026 nach Norm (Justiz), IO/KO: § 23 2/33, § 24 2/7, § 25 10/101; VwGH: § 23 0/2, § 25 2/42; VfGH: § 23 0/0, § 25 0/6; je Norm sind höchstens die 20 jüngsten Rechtssätze gelesen. Das Gesetz hieß bis 30. Juni 2010 Konkursordnung (KO); Rechtssätze zur KO sind so gekennzeichnet.

* **OGH RS0115880** (zur KO): In Bestand genommen ist eine Sache erst, »wenn dem Bestandnehmer das Bestandobjekt bereits überlassen wurde«; davor gilt § 21.
* **OGH RS0064141** (zur KO): Der Verwalter soll »zum frühestmöglichen Zeitpunkt beenden können«, je nachdem, ob das Ende nach Gesetz oder nach Vereinbarung früher liegt.
* **OGH RS0116579** (zur KO, 6 Ob 65/02f): Er hat »nur die gesetzlichen Kündigungsfristen, nicht aber auch die im Gesetz vorgesehenen Kündigungstermine einzuhalten«.
* **OGH RS0064151** (Gegenansicht, zur KO, 5 Ob 549/89): Die Regel für Arbeitsverhältnisse »kann« auf Mieten »nicht ohne weiteres übertragen werden«.
* **OGH 3 Ob 67/03d** (zur KO) nennt das eine »Judikaturdivergenz« und lässt sie offen.
* **OGH RS0032080** (zur KO): Das Kündigungsrecht »ist durch vor Konkurseröffnung geschlossene Vereinbarungen nicht beschränkbar«.
* **OGH RS0134783** (9 Ob 70/23v, zu § 23 IO): Der Schaden tritt schon mit der Umwandlung in einen Ersatzanspruch ein.
* **OGH RS0118424** (zur KO): Bis das Gericht die Wohnung nach § 5 Abs 4 überlässt, kann der Verwalter kündigen.
* **OGH RS0020908** (zur KO) nennt auch ein Kündigungsrecht des Vermieters; das ist mit dem IRÄG 2010 entfallen (siehe Materialien).
* **OGH RS0064423** (zur KO, zuletzt 17 Ob 18/25h zur IO): Der Verwalter kann vom Mietvertrag des Schuldners als Vermieter nicht »durch jederzeitigen Rücktritt« nach § 21 loskommen.
* **OGH RS0119264** (zur KO, 2 Ob 123/04h): Die Regel über die Vorauszahlung ist »im Anwendungsbereich des MRG-Kündigungsschutzes unanwendbar«; die Vorauszahlung wirkt dann ganz.
* **OGH RS0118883** (zur KO, 8 ObS 5/04z): Die Frist beginnt erst, wenn der Beschluss über die Fortführung »tatsächlich ergeht«.
* **OGH RS0119684** und **RS0120259** (zur KO, zuletzt 2025): Der ausgetretene Arbeitnehmer bekommt Kündigungsentschädigung bis zu dem Tag, an dem das Arbeitsverhältnis durch »ordnungsgemäße Kündigung« geendet hätte, mit der vereinbarten längeren Frist und dem Termin.
* **OGH RS0134935** (8 ObS 5/23b): Für die Dauer der Dienstzeit zählt »der letztmögliche Kündigungszeitpunkt«.
* **OGH RS0021734** (zur KO, zuletzt 2025): § 25 gilt auch für den freien Dienstvertrag.
* **OGH RS0128505**: Verliert die Masse das Fortbetriebsrecht am Gewerbe, endet das Arbeitsverhältnis von selbst.
* **VfGH G 15/93** (zur KO): Eine Regelung, die dem gekündigten Arbeitnehmer den Schadenersatz versagt, war verfassungswidrig; seither gibt es Abs 2.

**Materialien** (Auslegungshilfe): ErläutRV 612 BlgNR XXIV. GP zu § 23: Es ‚besteht keine Rechtfertigung dafür, dass auch dem Bestandgeber ein besonderes Kündigungsrecht eingeräumt ist‘. Zu § 25: Bei Eigenverwaltung treffen die Arbeitgeberpflichten ‚im Regelfall den Schuldner‘. Offene Löhne aus der Zeit nach der Eröffnung sind Masseforderungen und ‚durch Ansprüche auf Insolvenz-Entgelt nach dem IESG gesichert‘.

## Befunde

* **Bei Fortführung ist der Austritt nicht frei** (`io_austritt_faelle`): Beschließt das Gericht in der Berichtstagsatzung die Fortführung, kann nur austreten, wer nach Abs 1b gekündigt wurde.
* **Offener Lohn von vor der Eröffnung reicht nicht** (`io_austritt_wegen_entgelt`): Ein Austritt nur deshalb ist unwirksam. Kommt neuer Rückstand dazu, gilt das Verbot nicht.

## Auslegung

* **Ende der Monatsfristen:** Fällt es auf einen Samstag, Sonntag oder Feiertag, rückt es auf den nächsten Werktag (§ 903 ABGB, `Grundlagen.MaterielleFrist`). Rechtsprechung dazu ist in den gelesenen Rechtssätzen nicht enthalten.
* **Monat „nach Eröffnung“** (Z 1 und 3): gezählt vom Tag der Bekanntmachung und vom Beginn der Wirkung wie in `IO.Absonderung`; gehen die Ergebnisse auseinander, `offen`. Bei Z 2 und Abs 1c nennt das Gesetz die Bekanntmachung oder die Tagsatzung selbst.
* **Austritt des gekündigten Arbeitnehmers** (Abs 1b und 1c): Bis wann er austreten kann, sagt der Text nicht. In dem Zeitraum, der für die Kündigung gilt, `besteht`, danach `offen`.
* **Kündigungstermin bei der Miete:** Wegen der Divergenz rechnet `mietende` mit und ohne Termin.

## Zeitlicher Bereich

* Verfahren, deren Edikt ab 1. Juli 2010 bekannt gemacht wurde (§ 273). Davor gab es § 25 Abs 1 Z 3 und Abs 1c nicht, und auch der Vermieter konnte kündigen.

## Nicht modelliert

* Gesetzliche und kollektivvertragliche Kündigungsfristen, Anzeige beim Arbeitsmarktservice (§ 45a AMFG), Insolvenz-Entgelt (IESG). Für Journalisten rechnet `JournG.Kuendigung.fristInsolvenzverwalter`.
* Rang der Mieten und Löhne nach der Eröffnung (§§ 46, 47): Paket 3.
* Veräußerung des Mietobjekts durch den Verwalter (§ 24 Abs 2): dafür gilt § 1121 ABGB, siehe `ABGB.BestandAufhebung`.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 23, 24, 25 IO (Kündigung der Miete, Zinsvorauszahlung, Kündigung und Austritt von Arbeitnehmern), OGH RS0116579, RS0064151, RS0119264 | `io_miete_kuendigung`, `io_vorauszahlung_beispiel`, `io_arbeit_zeitraum`, `io_kuendigung_faelle`, `io_austritt_faelle`, `io_kuendigungsschutz_tag`, `io_kuendigungsfrist_verwalter`, `io_kuendigungsentschaedigung`, `io_austritt_wegen_entgelt`

namespace AustrianLawLean.IO.BestandArbeitsvertrag

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Fristende (Ende argKalender)
open AustrianLawLean.Grundlagen.MaterielleFrist (inFrist)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Wertung.Wertung (und oder nicht ofBool)
open AustrianLawLean.IO.WirkungEroeffnung (wirkungsbeginn nachEroeffnung)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)
open AustrianLawLean.ZPO.Revisionszulaessigkeit502 (folgeWenn)

/-! ## Der Schuldner als Mieter oder Pächter (§ 23) -/

/-- § 23: Kann der Verwalter mit der kürzeren Frist kündigen? Nur, wenn die Sache dem Schuldner schon übergeben ist; davor gilt § 21 (RS0115880). Der Vermieter hat dieses Recht nicht.
    * @key p23/t1 -/
def mieteKuendbar (uebergeben : Bool) : Ausgang := if uebergeben then .besteht else .nichtGeregelt

/-- § 23: Der frühere der beiden Tage, an denen das Mietverhältnis nach der gesetzlichen oder nach der vereinbarten Frist enden würde (RS0064141).
    * @key p23/t1 -/
def frueheresEnde (gesetzlich : Datum) (vereinbart : Option Datum) : Datum :=
  match vereinbart with | none => gesetzlich | some v => if Datum.le v gesetzlich then v else gesetzlich

/-- § 23: Wann die Miete endet, wenn das Ende allein nach der Frist auf `ohneTermin` und mit Kündigungstermin auf `mitTermin` fällt. Ob der Verwalter Termine einhalten muss, ist in der Rechtsprechung uneinheitlich (RS0116579 gegen RS0064151). -/
def mietende (ohneTermin mitTermin : Datum) : Ende := Ende.aus ohneTermin.toTag mitTermin.toTag

/-- Vereinbart sind sechs Monate, das Gesetz verlangt drei: Es zählen drei. Ob das Quartalsende abzuwarten ist, bleibt offen. -/
theorem io_miete_kuendigung :
    mieteKuendbar true = .besteht ∧ mieteKuendbar false = .nichtGeregelt ∧
    frueheresEnde ⟨2027, 4, 15⟩ (some ⟨2027, 7, 15⟩) = ⟨2027, 4, 15⟩ ∧ frueheresEnde ⟨2027, 4, 15⟩ (some ⟨2027, 2, 15⟩) = ⟨2027, 2, 15⟩ ∧ frueheresEnde ⟨2027, 4, 15⟩ none = ⟨2027, 4, 15⟩ ∧
    mietende ⟨2027, 4, 15⟩ ⟨2027, 6, 30⟩ = .offen (Datum.toTag ⟨2027, 4, 15⟩) (Datum.toTag ⟨2027, 6, 30⟩) ∧ mietende ⟨2027, 4, 15⟩ ⟨2027, 4, 15⟩ = .am (Datum.toTag ⟨2027, 4, 15⟩) := by
  decide +kernel

/-! ## Der Schuldner als Vermieter oder Verpächter (§ 24) -/

/-- § 24 Abs 1: Bis zu welchem Tag der Mieter dem Verwalter eine Vorauszahlung des Zinses entgegenhalten kann. `imGrundbuch`: Sie ist aus dem öffentlichen Buch ersichtlich. `kuendigungsschutz`: Das Mietverhältnis unterliegt dem Kündigungsschutz des MRG oder kann überhaupt nicht gekündigt werden (RS0119264). `endeBeiKuendigung`: Tag, an dem es bei unverzüglicher Kündigung mit der vereinbarten, sonst der gesetzlichen Frist enden würde. Den Schaden aus dem Rest kann der Mieter weiter verlangen. `none`: hängt vom offenen Kündigungsschutz ab.
    * @key p24/abs1/satz1
    * @key p24/abs1/satz2
    * @nicht-modelliert p24/abs2: Veräußerung im Verfahren wirkt wie eine notwendige Veräußerung; Rechtsfolge in § 1121 ABGB, siehe `ABGB.BestandAufhebung`. -/
def vorauszahlungGiltBis (imGrundbuch : Bool) (kuendigungsschutz : Wertung) (vorausbezahltBis endeBeiKuendigung : Datum) : Option Datum :=
  let gekuerzt := if Datum.le vorausbezahltBis endeBeiKuendigung then vorausbezahltBis else endeBeiKuendigung
  if imGrundbuch then some vorausbezahltBis
  else match kuendigungsschutz with
    | .ja => some vorausbezahltBis
    | .nein => some gekuerzt
    | .offen => if gekuerzt = vorausbezahltBis then some gekuerzt else none

/-- Ein Geschäftslokal, Zins bis Ende 2028 vorausbezahlt; bei Kündigung wäre das Mietverhältnis am 30. Juni 2027 zu Ende. -/
theorem io_vorauszahlung_beispiel :
    let v := fun g k => vorauszahlungGiltBis g k ⟨2028, 12, 31⟩ ⟨2027, 6, 30⟩
    v false .nein = some ⟨2027, 6, 30⟩ ∧ v true .nein = some ⟨2028, 12, 31⟩ ∧ v false .ja = some ⟨2028, 12, 31⟩ ∧ v false .offen = none ∧
    vorauszahlungGiltBis false .nein ⟨2027, 3, 31⟩ ⟨2027, 6, 30⟩ = some ⟨2027, 3, 31⟩ ∧ vorauszahlungGiltBis false .offen ⟨2027, 3, 31⟩ ⟨2027, 6, 30⟩ = some ⟨2027, 3, 31⟩ := by
  decide

/-! ## Arbeitsverhältnisse: die Zeiträume (§ 25 Abs 1, 1b, 1c) -/

/-- Worauf die besondere Kündigung oder der Austritt gestützt wird. -/
inductive Anlass where
  /-- Es ist ein Schuldenregulierungsverfahren (Abs 1 Z 1). -/
  | schuldenregulierung
  /-- Die Schließung des Unternehmens oder eines Bereichs ist angeordnet, bewilligt oder festgestellt: Tag der öffentlichen Bekanntmachung, und ob der Arbeitnehmer dort arbeitet (bei Schließung des ganzen Unternehmens `ja`; Abs 1 Z 2 lit a, Abs 1b). -/
  | schliessung (bekannt : Datum) (imBereich : Wertung)
  /-- Die Berichtstagsatzung ist abgehalten, das Gericht hat die Fortführung nicht beschlossen (Abs 1 Z 2 lit b). -/
  | berichtstagOhneFortfuehrung (am : Datum)
  /-- Das Gericht hat in der Berichtstagsatzung die Fortführung beschlossen; ob der Arbeitnehmer in einem einzuschränkenden Bereich arbeitet (Abs 1b). -/
  | berichtstagMitFortfuehrung (am : Datum) (einzuschraenken : Wertung)
  /-- Bis zum vierten Monat hat keine Berichtstagsatzung stattgefunden; ob die Fortführung öffentlich bekannt gemacht wurde (Abs 1 Z 3). -/
  | ohneBerichtstag (fortfuehrungBekannt : Bool)
  /-- Sanierungsverfahren mit Eigenverwaltung: einzuschränkender Bereich, Gefährdung des Sanierungsplans oder der Fortführung, Zustimmung des Sanierungsverwalters (Abs 1c). -/
  | eigenverwaltung (einzuschraenken gefaehrdung : Wertung) (zustimmung : Bool)
  deriving DecidableEq, Repr

/-- Liegt der Tag nach `ab` und höchstens `n` Monate danach? Das Ende rückt vom freien Tag auf den nächsten Werktag. -/
def binnenMonaten (n : Nat) (ab tag : Datum) : Wertung := (ofBool (Datum.lt ab tag)).und (inFrist argKalender (ab.plusMonate n) tag)

/-- Ein Ergebnis, das nach beiden Lesarten des Tages der Eröffnung gleich ist, sonst `offen`. -/
def beide (bekanntmachung : Datum) (f : Datum → Wertung) : Wertung := if f bekanntmachung = f (wirkungsbeginn bekanntmachung) then f bekanntmachung else .offen

/-- § 25 Abs 1 Z 1 bis 3, Abs 1b Satz 2, Abs 1c: Liegt der Tag im Zeitraum für die besondere Lösung? Bei Z 1 zählt auch der erste Tag der Wirkung.
    * @key p25/abs1/z1
    * @key p25/abs1/z2/satz1
    * @key p25/abs1/z2/lita
    * @key p25/abs1/z2/litb
    * @key p25/abs1/z3 -/
def imZeitraum (bekanntmachung tag : Datum) : Anlass → Wertung
  | .schuldenregulierung => (ofBool (nachEroeffnung bekanntmachung tag)).und (beide bekanntmachung fun e => inFrist argKalender (e.plusMonate 1) tag)
  | .schliessung d _ => binnenMonaten 1 d tag
  | .berichtstagOhneFortfuehrung d => binnenMonaten 1 d tag
  | .berichtstagMitFortfuehrung d _ => binnenMonaten 1 d tag
  | .ohneBerichtstag _ => beide bekanntmachung fun e => (ofBool (Datum.lt (e.plusMonate 3) tag)).und (inFrist argKalender (e.plusMonate 4) tag)
  | .eigenverwaltung _ _ _ => binnenMonaten 1 bekanntmachung tag

/-- Bekanntmachung am Donnerstag, 12. November 2026. Berichtstagsatzung am 14. Jänner 2027: Der Monat endet am Sonntag, 14. Februar, also am Montag. Vierter Monat: 13. Februar bis 12. März 2027, an den Rändern offen. -/
theorem io_arbeit_zeitraum :
    let z := imZeitraum ⟨2026, 11, 12⟩
    z ⟨2026, 11, 12⟩ .schuldenregulierung = .nein ∧ z ⟨2026, 11, 13⟩ .schuldenregulierung = .ja ∧ z ⟨2026, 12, 14⟩ .schuldenregulierung = .ja ∧ z ⟨2026, 12, 15⟩ .schuldenregulierung = .nein ∧
    z ⟨2027, 1, 14⟩ (.berichtstagOhneFortfuehrung ⟨2027, 1, 14⟩) = .nein ∧ z ⟨2027, 1, 15⟩ (.berichtstagOhneFortfuehrung ⟨2027, 1, 14⟩) = .ja ∧ z ⟨2027, 2, 15⟩ (.berichtstagOhneFortfuehrung ⟨2027, 1, 14⟩) = .ja ∧ z ⟨2027, 2, 16⟩ (.berichtstagOhneFortfuehrung ⟨2027, 1, 14⟩) = .nein ∧
    z ⟨2027, 2, 15⟩ (.berichtstagMitFortfuehrung ⟨2027, 1, 14⟩ .ja) = .ja ∧ z ⟨2027, 2, 16⟩ (.berichtstagMitFortfuehrung ⟨2027, 1, 14⟩ .ja) = .nein ∧
    z ⟨2026, 12, 21⟩ (.schliessung ⟨2026, 11, 20⟩ .ja) = .ja ∧ z ⟨2026, 12, 22⟩ (.schliessung ⟨2026, 11, 20⟩ .ja) = .nein ∧
    z ⟨2027, 2, 12⟩ (.ohneBerichtstag false) = .nein ∧ z ⟨2027, 2, 13⟩ (.ohneBerichtstag false) = .offen ∧ z ⟨2027, 2, 14⟩ (.ohneBerichtstag false) = .ja ∧ z ⟨2027, 3, 12⟩ (.ohneBerichtstag false) = .ja ∧ z ⟨2027, 3, 15⟩ (.ohneBerichtstag false) = .offen ∧ z ⟨2027, 3, 16⟩ (.ohneBerichtstag false) = .nein ∧
    z ⟨2026, 11, 12⟩ (.eigenverwaltung .ja .ja true) = .nein ∧ z ⟨2026, 12, 14⟩ (.eigenverwaltung .ja .ja true) = .ja ∧ z ⟨2026, 12, 15⟩ (.eigenverwaltung .ja .ja true) = .nein := by
  decide +kernel

/-! ## Kündigung und Austritt (§ 25 Abs 1 bis 1c) -/

/-- § 25 Abs 1b und 1c: Erfasst der Anlass diesen Arbeitnehmer, abgesehen vom Zeitraum? -/
def Anlass.erfasst : Anlass → Wertung
  | .schuldenregulierung => .ja
  | .schliessung _ b => b
  | .berichtstagOhneFortfuehrung _ => .ja
  | .berichtstagMitFortfuehrung _ e => e
  | .ohneBerichtstag f => ofBool (!f)
  | .eigenverwaltung e g z => (e.und g).und (ofBool z)

/-- § 25: Kann der Verwalter (bei Eigenverwaltung der Schuldner als Arbeitgeber) an diesem Tag mit der kürzeren Frist kündigen? `angetreten`: Die Arbeit hat schon begonnen; davor gilt § 21. `nichtGeregelt`: Dieses besondere Recht fehlt, eine gewöhnliche Kündigung ist damit nicht ausgeschlossen.
    * @key p25/abs1/satz1
    * @key p25/abs1/satz2
    * @key p25/abs1/s1
    * @key p25/abs1b/satz1
    * @key p25/abs1b/satz2
    * @key p25/abs1c/satz1 -/
def kuendigung (bekanntmachung tag : Datum) (angetreten : Bool) (a : Anlass) : Ausgang :=
  if angetreten then folgeWenn ((imZeitraum bekanntmachung tag a).und a.erfasst) else .nichtGeregelt

/-- Alle Anlässe, je mit fehlender Voraussetzung. -/
theorem io_kuendigung_faelle :
    let k := kuendigung ⟨2026, 11, 12⟩
    k ⟨2026, 12, 1⟩ true .schuldenregulierung = .besteht ∧ k ⟨2026, 12, 1⟩ false .schuldenregulierung = .nichtGeregelt ∧
    k ⟨2026, 12, 1⟩ true (.schliessung ⟨2026, 11, 20⟩ .ja) = .besteht ∧ k ⟨2026, 12, 1⟩ true (.schliessung ⟨2026, 11, 20⟩ .nein) = .nichtGeregelt ∧ k ⟨2026, 12, 1⟩ true (.schliessung ⟨2026, 11, 20⟩ .offen) = .offen ∧
    k ⟨2027, 2, 1⟩ true (.berichtstagOhneFortfuehrung ⟨2027, 1, 14⟩) = .besteht ∧ k ⟨2027, 2, 1⟩ true (.berichtstagMitFortfuehrung ⟨2027, 1, 14⟩ .ja) = .besteht ∧ k ⟨2027, 2, 1⟩ true (.berichtstagMitFortfuehrung ⟨2027, 1, 14⟩ .nein) = .nichtGeregelt ∧
    k ⟨2027, 3, 1⟩ true (.ohneBerichtstag false) = .besteht ∧ k ⟨2027, 3, 1⟩ true (.ohneBerichtstag true) = .nichtGeregelt ∧
    k ⟨2026, 12, 1⟩ true (.eigenverwaltung .ja .ja true) = .besteht ∧ k ⟨2026, 12, 1⟩ true (.eigenverwaltung .ja .ja false) = .nichtGeregelt ∧ k ⟨2026, 12, 1⟩ true (.eigenverwaltung .nein .ja true) = .nichtGeregelt ∧ k ⟨2026, 12, 1⟩ true (.eigenverwaltung .ja .offen true) = .offen := by
  decide +kernel

/-- § 25: Kann der Arbeitnehmer an diesem Tag wegen der Eröffnung vorzeitig austreten? `gekuendigt`: Er wurde nach Abs 1b Satz 2 oder Abs 1c gekündigt; nur dann hat er bei Fortführung oder Eigenverwaltung dieses Recht.
    * @key p25/abs1/s1
    * @key p25/abs1b/satz1
    * @key p25/abs1b/satz3
    * @key p25/abs1c/satz2 -/
def austritt (bekanntmachung tag : Datum) (angetreten gekuendigt : Bool) (a : Anlass) : Ausgang :=
  match a with
  | .berichtstagMitFortfuehrung _ _ | .eigenverwaltung _ _ _ =>
    if angetreten && gekuendigt then (if imZeitraum bekanntmachung tag a = .ja then .besteht else .offen) else .nichtGeregelt
  | _ => kuendigung bekanntmachung tag angetreten a

/-- Bei Schließung kann jeder Betroffene austreten, bei Fortführung nur der Gekündigte. -/
theorem io_austritt_faelle :
    let a := austritt ⟨2026, 11, 12⟩
    a ⟨2026, 12, 1⟩ true false (.schliessung ⟨2026, 11, 20⟩ .ja) = .besteht ∧ a ⟨2026, 12, 1⟩ true false (.schliessung ⟨2026, 11, 20⟩ .nein) = .nichtGeregelt ∧ a ⟨2027, 2, 1⟩ true false (.berichtstagOhneFortfuehrung ⟨2027, 1, 14⟩) = .besteht ∧ a ⟨2027, 3, 1⟩ true false (.ohneBerichtstag false) = .besteht ∧ a ⟨2026, 12, 1⟩ true false .schuldenregulierung = .besteht ∧
    a ⟨2027, 2, 1⟩ true false (.berichtstagMitFortfuehrung ⟨2027, 1, 14⟩ .ja) = .nichtGeregelt ∧ a ⟨2027, 2, 1⟩ true true (.berichtstagMitFortfuehrung ⟨2027, 1, 14⟩ .ja) = .besteht ∧ a ⟨2027, 2, 16⟩ true true (.berichtstagMitFortfuehrung ⟨2027, 1, 14⟩ .ja) = .offen ∧ a ⟨2027, 2, 1⟩ false true (.berichtstagMitFortfuehrung ⟨2027, 1, 14⟩ .ja) = .nichtGeregelt ∧
    a ⟨2026, 12, 1⟩ true false (.eigenverwaltung .ja .ja true) = .nichtGeregelt ∧ a ⟨2026, 12, 1⟩ true true (.eigenverwaltung .ja .ja true) = .besteht := by
  decide +kernel

/-- Welcher Schritt vor der Kündigung nötig ist. -/
inductive Schutz where
  /-- Keiner. -/
  | keiner
  /-- Besonderer gesetzlicher Kündigungsschutz: Tag, an dem die Klage oder der Antrag auf Zustimmung eingebracht wurde. -/
  | besonderer (eingebracht : Datum)
  /-- Anzeigepflicht nach § 45a AMFG: Tag der Anzeige. -/
  | anzeige (am : Datum)
  deriving DecidableEq, Repr

/-- § 25 Abs 1a und Abs 1c Satz 3: Welcher Tag im Zeitraum liegen muss, damit die Frist gewahrt ist. Bei der Kündigung durch den Schuldner nach Abs 1c hilft die Anzeige nicht.
    * @key p25/abs1a/satz1
    * @key p25/abs1a/satz2
    * @key p25/abs1c/satz2 -/
def massgeblicherTag (nachAbs1c : Bool) (kuendigungAm : Datum) : Schutz → Datum
  | .keiner => kuendigungAm
  | .besonderer d => d
  | .anzeige d => if nachAbs1c then kuendigungAm else d

/-- Kündigung am 1. April 2027, Schritt davor am 1. Februar 2027. -/
theorem io_kuendigungsschutz_tag :
    let t := fun c => massgeblicherTag c ⟨2027, 4, 1⟩
    t false .keiner = ⟨2027, 4, 1⟩ ∧ t false (.besonderer ⟨2027, 2, 1⟩) = ⟨2027, 2, 1⟩ ∧ t true (.besonderer ⟨2027, 2, 1⟩) = ⟨2027, 2, 1⟩ ∧ t false (.anzeige ⟨2027, 2, 1⟩) = ⟨2027, 2, 1⟩ ∧ t true (.anzeige ⟨2027, 2, 1⟩) = ⟨2027, 4, 1⟩ := by
  decide

/-- § 25 Abs 1: Frist in Tagen, die bei der Kündigung einzuhalten ist: die gesetzliche oder kollektivvertragliche, oder eine zulässig vereinbarte, wenn sie kürzer ist. An Kündigungstermine ist der Verwalter hier nicht gebunden (RS0116579 berichtet das für Arbeitsverhältnisse).
    * @key p25/abs1/s1 -/
def kuendigungsfristTage (gesetzlichOderKollektiv : Nat) (zulaessigVereinbart : Option Nat) : Nat :=
  match zulaessigVereinbart with | none => gesetzlichOderKollektiv | some v => min gesetzlichOderKollektiv v

/-- Eine vereinbarte längere Frist hilft dem Arbeitnehmer hier nicht. -/
theorem io_kuendigungsfrist_verwalter : kuendigungsfristTage 60 none = 60 ∧ kuendigungsfristTage 60 (some 90) = 60 ∧ kuendigungsfristTage 60 (some 30) = 30 := by
  decide

/-! ## Schadenersatz und offener Lohn (§ 25 Abs 2 und 3) -/

/-- § 25 Abs 2: Für wie viele Tage nach dem tatsächlichen Ende der Arbeitnehmer Ersatz als Insolvenzforderung verlangen kann, wenn das Arbeitsverhältnis nach Abs 1 gelöst wurde. `ordentlichesEnde`: Tag, an dem es bei ordnungsgemäßer Kündigung mit Frist und Termin geendet hätte (RS0119684, RS0120259). Hätte er in dieser Zeit ohnehin kein Entgelt bekommen, gibt es nichts (RS0106046 zur KO).
    * @key p25/abs2 -/
def ersatzTage (tatsaechlichesEnde ordentlichesEnde : Datum) : Nat := ordentlichesEnde.toTag - tatsaechlichesEnde.toTag

/-- Austritt am 1. Februar 2027, die ordentliche Kündigung hätte erst zum 30. Juni gewirkt: 149 Tage. -/
theorem io_kuendigungsentschaedigung : ersatzTage ⟨2027, 2, 1⟩ ⟨2027, 6, 30⟩ = 149 ∧ ersatzTage ⟨2027, 2, 1⟩ ⟨2027, 2, 1⟩ = 0 := by
  decide +kernel

/-- § 25 Abs 3: Ist ein Austritt nach der Eröffnung wegen offenen Entgelts unwirksam? `rueckstandVorher`, `rueckstandNachher`: Entgelt aus der Zeit vor und nach der Eröffnung ist offen; `andererGrund`: Der Austritt stützt sich auch auf etwas anderes. `nichtGeregelt`: Das Verbot greift nicht, ob der Austritt berechtigt ist, richtet sich nach Arbeitsrecht.
    * @key p25/abs3
    * @nicht-modelliert p25/abs4: Besondere Gesetze zum Einfluss der Eröffnung auf das Arbeitsverhältnis bleiben unberührt; Verweis ohne eigene Regel. -/
def austrittWegenEntgelt (bekanntmachung tag : Datum) (rueckstandVorher rueckstandNachher andererGrund : Bool) : Ausgang :=
  if nachEroeffnung bekanntmachung tag && rueckstandVorher && !rueckstandNachher && !andererGrund then .ausgeschlossen else .nichtGeregelt

/-- Nur alter Rückstand, alter und neuer Rückstand, ein weiterer Grund, Austritt vor der Eröffnung. -/
theorem io_austritt_wegen_entgelt :
    let a := austrittWegenEntgelt ⟨2026, 11, 12⟩
    a ⟨2026, 11, 13⟩ true false false = .ausgeschlossen ∧ a ⟨2026, 11, 13⟩ true true false = .nichtGeregelt ∧ a ⟨2026, 11, 13⟩ true false true = .nichtGeregelt ∧ a ⟨2026, 11, 13⟩ false false false = .nichtGeregelt ∧ a ⟨2026, 11, 12⟩ true false false = .nichtGeregelt := by
  decide

end AustrianLawLean.IO.BestandArbeitsvertrag
