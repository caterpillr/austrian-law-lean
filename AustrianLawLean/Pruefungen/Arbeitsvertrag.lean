import AustrianLawLean.AngG.Arbeitsvertrag

/-!
# Prüfung 4: Arbeitsvertrag & Dienstzettel (AngG, ABGB § 1159, UrlG, AZG, AVRAG)

Frei erfundener Muster-Entwurf eines österreichischen Angestellten-Arbeitsvertrags, zweistufig
geprüft gegen zwingendes Arbeitsrecht (AngG, ABGB § 1159 i. d. F. 2026, UrlG, AZG, AVRAG § 2
i. d. F. 2024) und OGH-Rechtsprechung — samt sechs gezielten Gegenbeispielen (darunter die
AVRAG-Transparenznovelle 2024, Kollektivvertrags-Ermächtigungen im AZG und die neue zwingende
Kündigungsfrist für freie Dienstnehmer in § 1159 Abs 6 ABGB ab 1. Jänner 2026).

## Geprüftes Musterdokument (DonauWerk Software GmbH, frei erfunden)

Schriftlicher Arbeitsvertrag (ersetzt nach § 2 Abs 4 Z 1 AVRAG den gesonderten Dienstzettel; ein
bloßer Dienstzettel wäre nach OGH RS0027889 nur eine Wissenserklärung, keine Willenserklärung):

* **Vertragsparteien, Beginn, Ort & Verwendung (§ 2 Abs 2 Z 1–3, 6–8 AVRAG):** DonauWerk Software
  GmbH (Sitz Wien), Angestellte ab 1. Jänner 2026 auf unbestimmte Zeit, gewöhnlicher Arbeitsort
  Wien, Einstufung in das generelle KV-Schema, Verwendung und kurze Tätigkeitsbeschreibung
  enthalten; kein Auslandseinsatz über 1 Monat.
* **Probezeit & Kündigung (§ 2 Abs 2 Z 5, 14 AVRAG; § 20 AngG):** 1 Monat Probezeit samt
  Bedingungen ausgewiesen; Kündigungsfrist Arbeitgeber 6 Wochen (steigt mit Dienstjahren),
  Arbeitnehmerin 1 Monat jeweils zum Monatsletzten, Hinweis auf das Kündigungsverfahren, keine
  Vertragsstrafe bei Arbeitnehmerkündigung.
* **Entgelt & Sozialversicherung (§ 2 Abs 2 Z 9, 12, 13, 15, Abs 5 AVRAG):** Betragsmäßiges
  Grundgehalt ausdrücklich angeführt (kein bloßer Verweis auf den KV), Überstundenvergütung,
  Fälligkeit und Auszahlungsart geregelt; anwendbarer Kollektivvertrag samt Auflageraum im Betrieb,
  Name und Anschrift des SV-Trägers (ÖGK) und der BV-Kasse angegeben; kein besonderer
  Fortbildungsanspruch vereinbart.
* **Urlaub (§§ 2, 4, 7, 12 UrlG):** 30 Werktage (5 Wochen) Jahresurlaub, keine Verfallsklausel,
  keine Urlaubsablöse in Geld.
* **Arbeitszeit & Ruhezeiten (§§ 3, 9, 10, 11, 12 AZG):** 8 h täglich / 40 h wöchentlich
  Normalarbeitszeit, max. 10 h/Tag und 50 h/Woche (Durchschnitt ≤ 48 h), 50 % Überstundenzuschlag,
  30 min Ruhepause, 11 h tägliche Ruhezeit, 36 h Wochenruhe.

**Vorbehalt zu Kollektivverträgen:** Kollektivverträge sind nicht Teil des RIS und können
günstigere (z. B. 38,5-Stunden-Woche, höhere Zuschläge) oder gesetzlich ermächtigte abweichende
Regeln (z. B. Ruhezeitverkürzung nach § 12 Abs 2 AZG) enthalten. Die Prüfung gilt unter der
Annahme, dass kein hier nicht als Parameter abgebildeter Kollektivvertrag Abweichendes bestimmt.

## Verwendete Normen

RIS, geltende Fassung am 4. Dezember 2026, CC BY 4.0. Der volle Wortlaut steht in
`AngG.Arbeitsvertrag`.

* AngG Art 1 §§ 20 (`NOR40198599`), 22 (`NOR40210629`), 25–27 (`NOR12092394`–`NOR12092396`)
* ABGB § 1159 (`NOR40273789`, inkl. Abs 6 für freie Dienstnehmer ab 1. Jänner 2026)
* UrlG §§ 2 (`NOR40144614`), 4 (`NOR40137145`), 5 (`NOR12097974`), 7 (`NOR12097976`), 12 (`NOR12097982`)
* AZG §§ 3 (`NOR12095918`), 9 (`NOR40206201`), 10 (`NOR40206202`), 11 (`NOR40196082`), 12 (`NOR40206203`)
* AVRAG § 2 (`NOR40260833`, Fassung ab 28. März 2024)
* OGH RS0028854, RS0028265, RS0028327, RS0077517, RS0027889

## Nicht modelliert

* Kollektivvertragliche Mindestentgelte, Einstufungstabellen, Sonderzahlungen (13. und 14. Gehalt)
  und kollektivvertragliche Verfallsfristen (stehen nicht im RIS).
* Konkurrenzklauseln (§§ 36–37 AngG), Ausbildungskostenrückersatz (§ 2d AVRAG) und All-in-Deckung
  (§ 2g AVRAG).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Pruefungen.Arbeitsvertrag

open AngG.Arbeitsvertrag

/-- Vollständige Datenstruktur eines zu prüfenden Arbeitsvertrags samt Dienstzettel-Pflichtpunkten. -/
structure ArbeitsvertragEntwurf where
  /-- Stufe 1: Pflichtinhalte nach § 2 Abs 2–5 AVRAG (`NOR40260833`). -/
  dienstzettel : DienstzettelInhalt
  /-- Stufe 2: Art des Dienstverhältnisses (Angestellter, Arbeiter, freier Dienstnehmer). -/
  art : DienstverhaeltnisArt
  /-- Bisher vollendete Dienstjahre am maßgeblichen Stichtag. -/
  vollendeteDienstjahre : Nat
  /-- Vereinbarte Arbeitgeber-Kündigungsfrist. -/
  agFrist : FristDauer
  /-- Vereinbarte Arbeitnehmer-Kündigungsfrist. -/
  anFrist : FristDauer
  /-- Vereinbarter Arbeitgeber-Kündigungstermin. -/
  agTermin : Kuendigungstermin
  /-- Wirtschaftlich erhebliche Erschwerung bei Arbeitnehmerkündigung (z. B. Vertragsstrafe,
      Kautionsverfall; OGH RS0028265). -/
  wirtschaftlicheErschwerungAnKuendigung : Bool
  /-- Anzahl unmittelbar aneinandergereihter befristeter Verträge (0 = unbefristet). -/
  anzahlBefristungen : Nat
  /-- Liegen besondere soziale oder wirtschaftliche Gründe für einen Kettenarbeitsvertrag vor
      (OGH RS0028327; unbestimmter Rechtsbegriff als Parameter)? -/
  besondereGruendeBefristung : Bool
  /-- Vereinbartes Jahresurlaubsausmaß in Werktagen (§ 2 Abs 1 UrlG; entfällt bei freien DN). -/
  urlaubWerktage : Nat
  /-- Klausel über vorzeitigen Urlaubsverfall (z. B. 30. April; OGH RS0077517)? -/
  vorzeitigerUrlaubsverfall : Bool
  /-- Klausel über Urlaubsablöse in Geld bei aufrechtem Dienstverhältnis (§ 7 UrlG)? -/
  urlaubsabloeseVereinbart : Bool
  /-- Vereinbartes Arbeitszeit- und Ruhezeitmodell (§§ 3, 9, 10, 11, 12 AZG; entfällt bei freien DN). -/
  arbeitszeit : ArbeitszeitModell
  deriving DecidableEq, Repr

/-- Rechtsverstöße in Stufe 2 (zwingendes Arbeitsrecht & OGH-Rechtsprechung). -/
inductive ArbeitsvertragMangel where
  | kuendigungsvereinbarungUnzulaessig
  | kettenarbeitsvertragUnzulaessig
  | urlaubsklauselUnzulaessig
  | arbeitszeitUnzulaessig
  deriving DecidableEq, Repr

/-- Stufe 2: Prüfung der inhaltlichen Rechtskonformität eines Arbeitsvertragsentwurfs.
    Hinweis: UrlG und AZG gelten für echte Arbeitnehmer (Angestellte und Arbeiter), nicht für
    freie Dienstnehmer (§ 4 Abs 4 ASVG), weshalb für `.freierDienstnehmer` nur die auf sie
    anwendbare Kündigungsregel des § 1159 Abs 6 ABGB geprüft wird. -/
def vertragsMaengel (e : ArbeitsvertragEntwurf) : List ArbeitsvertragMangel :=
  let kuendOk :=
    kuendigungsvereinbarungZulaessig e.art e.vollendeteDienstjahre e.agFrist e.anFrist
      e.agTermin e.wirtschaftlicheErschwerungAnKuendigung
  let ketteOk :=
    match e.art with
    | .freierDienstnehmer => true
    | _ => kettenarbeitsvertragZulaessig e.anzahlBefristungen e.besondereGruendeBefristung
  let urlaubOk :=
    match e.art with
    | .freierDienstnehmer => true
    | _ => urlaubsklauselZulaessig e.vollendeteDienstjahre e.urlaubWerktage
             e.vorzeitigerUrlaubsverfall e.urlaubsabloeseVereinbart
  let azOk :=
    match e.art with
    | .freierDienstnehmer => true
    | _ => arbeitszeitZulaessig e.arbeitszeit
  (if kuendOk then [] else [.kuendigungsvereinbarungUnzulaessig]) ++
  (if ketteOk then [] else [.kettenarbeitsvertragUnzulaessig]) ++
  (if urlaubOk then [] else [.urlaubsklauselUnzulaessig]) ++
  (if azOk then [] else [.arbeitszeitUnzulaessig])

/-- Gesamturteil beider Prüfstufen: Stufe 1 (AVRAG-Vollständigkeit bei echten Arbeitnehmern;
    für freie Dienstnehmer gilt § 1164a ABGB, hier nicht gesondert modelliert) und Stufe 2
    (zwingende Vertragsklauseln). -/
def fehlendeDienstzettelPunkte (e : ArbeitsvertragEntwurf) : List DienstzettelMangel :=
  match e.art with
  | .freierDienstnehmer => []
  | _ => dienstzettelMaengel e.dienstzettel

def zulaessig (e : ArbeitsvertragEntwurf) : Bool :=
  fehlendeDienstzettelPunkte e == [] && vertragsMaengel e == []

/-- Vollständiger Muster-Dienstzettel bzw. schriftlicher Arbeitsvertrag nach § 2 AVRAG 2024. -/
def musterDienstzettel : DienstzettelInhalt where
  z1Arbeitgeber := true
  z2Arbeitnehmer := true
  z3Beginn := true
  istBefristet := false
  z4EndeBeiBefristung := false
  z5KuendigungUndVerfahren := true
  z6ArbeitsortUndSitz := true
  z7Einstufung := true
  z8VerwendungUndBeschreibung := true
  z9GrundgehaltBetragsmaessig := true
  z9WeitereEntgeltUndFaelligkeit := true
  z10Urlaubsausmass := true
  z11Normalarbeitszeit := true
  z12KollektivvertragUndAuflageraum := true
  z13SvTraegerUndBvKasse := true
  probezeitVereinbart := true
  z14ProbezeitDauerUndBedingungen := true
  fortbildungsAnspruchVorhanden := false
  z15Fortbildung := false
  auslandUeber1Monat := false
  abs3AlleSechsAuslandsangaben := false

/-- Rechtskonformes Arbeitszeitmodell im Rahmen der gesetzlichen AZG-Grundgrenzen. -/
def musterArbeitszeit : ArbeitszeitModell where
  normalTagStunden := 8
  normalWocheStunden := 40
  maxTagStunden := 10
  maxWocheStunden := 50
  durchschnittWocheStunden := 48
  ueberstundenZuschlagProzent := 50
  ruhepauseMinuten := 30
  pausenverkuerzung11Abs5 := false
  taeglicheRuhezeitStunden := 11
  kvRuhezeitverkuerzung12Abs2 := false
  wochenruheStunden := 36
  andereVerteilungNormalarbeitszeit := false

/-- Rechtskonformer Muster-Arbeitsvertrag der frei erfundenen „DonauWerk Software GmbH“. -/
def musterArbeitsvertrag : ArbeitsvertragEntwurf where
  dienstzettel := musterDienstzettel
  art := .angestellter
  vollendeteDienstjahre := 0
  agFrist := .wochen 6
  anFrist := .monate 1
  agTermin := .monatsletzter
  wirtschaftlicheErschwerungAnKuendigung := false
  anzahlBefristungen := 0
  besondereGruendeBefristung := false
  urlaubWerktage := 30
  vorzeitigerUrlaubsverfall := false
  urlaubsabloeseVereinbart := false
  arbeitszeit := musterArbeitszeit

/-- **Frage:** Besteht der Muster-Arbeitsvertrag der DonauWerk Software GmbH beide Prüfstufen
    (AVRAG-Vollständigkeit 2024 und zwingendes Arbeitsrecht)?
    **Antwort:** Ja. Alle 15 Pflichtangaben des § 2 Abs 2 AVRAG (einschließlich betragsmäßigem
    Grundgehalt, Sitz des Unternehmens, Kündigungsverfahren, SV-Träger und Probezeitbedingungen)
    sind vorhanden und sämtliche geprüften Kündigungs-, Urlaubs- und Arbeitszeitklauseln sind
    rechtskonform. -/
theorem muster_arbeitsvertrag_zulaessig :
    fehlendeDienstzettelPunkte musterArbeitsvertrag = [] ∧
    vertragsMaengel musterArbeitsvertrag = [] ∧
    zulaessig musterArbeitsvertrag = true := by
  decide

/-! ## Gegenbeispiele: verbreitete Mängel und unzulässige Klauseln -/

/-- **Frage:** Gegenbeispiel 1 (Veraltete Vertragsvorlage vor der AVRAG-Novelle 2024 & Grundgehalt
    nur per KV-Verweis): Ein Arbeitgeber nutzt ein altes Formular ohne Hinweis auf das
    Kündigungsverfahren (§ 2 Abs 2 Z 5), ohne Unternehmenssitz (Z 6), ohne SV-Träger (Z 13) und
    schreibt beim Gehalt nur „laut Kollektivvertrag“ (Abs 5). Was meldet der Prüfer?
    **Antwort:** Nein, unvollständig in Stufe 1: Der Prüfer meldet alle vier fehlenden bzw.
    unzulässigen Pflichtpunkte nach § 2 Abs 2 und Abs 5 AVRAG (`NOR40260833`). Insbesondere das
    Grundgehalt darf niemals bloß durch Verweis auf den Kollektivvertrag angegeben werden. -/
theorem gegenbeispiel_avrag_2024_und_grundgehalt_verweis :
    let entwurf := { musterArbeitsvertrag with
      dienstzettel := { musterDienstzettel with
        z5KuendigungUndVerfahren := false
        z6ArbeitsortUndSitz := false
        z9GrundgehaltBetragsmaessig := false
        z13SvTraegerUndBvKasse := false } }
    fehlendeDienstzettelPunkte entwurf =
      [.z5KuendigungOderVerfahrenFehlt, .z6ArbeitsortOderSitzFehlt,
       .z9GrundgehaltNichtBetragsmaessig, .z13SvTraegerOderBvKasseFehlt] ∧
    zulaessig entwurf = false := by
  decide

/-- **Frage:** Gegenbeispiel 2 (Kündigungsfalle): Der Arbeitgeber behält die gesetzliche Frist von
    6 Wochen, verpflichtet die Arbeitnehmerin aber zu 3 Monaten Kündigungsfrist und einer
    Vertragsstrafe bei Selbstkündigung. Ist das zulässig?
    **Antwort:** Nein. Die Kündigungsvereinbarung verstößt doppelt gegen § 20 Abs 4 AngG und die
    OGH-Rechtsprechung (RS0028854, RS0028265): Die Arbeitgeberfrist darf nicht kürzer sein als die
    Arbeitnehmerfrist, und die Kündigungsfreiheit darf nicht durch finanzielle Nachteile wie
    Vertragsstrafen wirtschaftlich erheblich erschwert werden. -/
theorem gegenbeispiel_kuendigungsfalle :
    let entwurfFrist := { musterArbeitsvertrag with anFrist := .monate 3 }
    let entwurfStrafe := { musterArbeitsvertrag with wirtschaftlicheErschwerungAnKuendigung := true }
    vertragsMaengel entwurfFrist = [.kuendigungsvereinbarungUnzulaessig] ∧
    vertragsMaengel entwurfStrafe = [.kuendigungsvereinbarungUnzulaessig] ∧
    zulaessig entwurfFrist = false ∧
    zulaessig entwurfStrafe = false := by
  decide

/-- **Frage:** Gegenbeispiel 3 (Kettenarbeitsvertrag): Ein Unternehmen verlängert einen
    befristeten Vertrag zum dritten Mal hintereinander ohne besondere soziale oder wirtschaftliche
    Gründe (bloße allgemeine Personalplanung). Was ergibt die Prüfung?
    **Antwort:** Nein, unzulässig (OGH RS0028327, bestätigt bis `8ObA14/26f`): Ab dem zweiten
    aneinandergereihten befristeten Vertrag verlangt der OGH besondere soziale oder wirtschaftliche
    Gründe im Einzelfall; ohne sie ist der Kettenarbeitsvertrag rechtswidrig. -/
theorem gegenbeispiel_kettenarbeitsvertrag :
    let entwurfOhneGrund := { musterArbeitsvertrag with
      anzahlBefristungen := 3, besondereGruendeBefristung := false }
    let entwurfMitGrund := { musterArbeitsvertrag with
      anzahlBefristungen := 3, besondereGruendeBefristung := true }
    vertragsMaengel entwurfOhneGrund = [.kettenarbeitsvertragUnzulaessig] ∧
    vertragsMaengel entwurfMitGrund = [] := by
  decide

/-- **Frage:** Gegenbeispiel 4 (Urlaubsklauseln): Ein Arbeitsvertrag enthält die Klausel
    „Nicht verbrauchter Urlaub verfällt am 30. April des Folgejahres“ oder sieht bei aufrechtem
    Dienstverhältnis eine Auszahlung des Urlaubs in Geld vor. Sind diese Klauseln wirksam?
    **Antwort:** Nein. Beide Klauseln sind nach §§ 4 Abs 5, 7 und 12 UrlG sowie OGH RS0077517
    rechtsunwirksam. -/
theorem gegenbeispiel_urlaubsverfall_und_abloese :
    let entwurfVerfall := { musterArbeitsvertrag with vorzeitigerUrlaubsverfall := true }
    let entwurfAbloese := { musterArbeitsvertrag with urlaubsabloeseVereinbart := true }
    vertragsMaengel entwurfVerfall = [.urlaubsklauselUnzulaessig] ∧
    vertragsMaengel entwurfAbloese = [.urlaubsklauselUnzulaessig] := by
  decide

/-- **Frage:** Gegenbeispiel 5 (Arbeitszeit & Rolle des Kollektivvertrags): (a) Ein Vertrag sieht
    bis zu 13 Stunden Tagesarbeitszeit, nur 30 % Überstundenzuschlag oder keine Ruhepause bei
    8 Stunden vor. (b) Ein anderer Entwurf verkürzt die tägliche Ruhezeit auf 9 Stunden — einmal
    ohne und einmal mit Kollektivvertrags-Ermächtigung samt Ausgleich nach § 12 Abs 2 AZG.
    **Antwort:** (a) Unzulässig nach §§ 9 Abs 1, 10 Abs 1 Z 1 und 11 Abs 1 AZG. (b) Ohne
    KV-Ermächtigung ist eine 9-stündige Ruhezeit unzulässig (§ 12 Abs 1 AZG verlangt 11 Stunden);
    sieht der Kollektivvertrag eine Verkürzung bis 8 Stunden samt Ausgleich vor (§ 12 Abs 2 AZG),
    besteht der Entwurf die Prüfung. -/
theorem gegenbeispiel_arbeitszeit_und_kv_ruhezeit :
    let entwurf13h := { musterArbeitsvertrag with
      arbeitszeit := { musterArbeitszeit with maxTagStunden := 13 } }
    let entwurf30Prozent := { musterArbeitsvertrag with
      arbeitszeit := { musterArbeitszeit with ueberstundenZuschlagProzent := 30 } }
    let entwurfOhnePause := { musterArbeitsvertrag with
      arbeitszeit := { musterArbeitszeit with ruhepauseMinuten := 0 } }
    let ruhe9OhneKv := { musterArbeitsvertrag with
      arbeitszeit := { musterArbeitszeit with
        taeglicheRuhezeitStunden := 9, kvRuhezeitverkuerzung12Abs2 := false } }
    let ruhe9MitKv := { musterArbeitsvertrag with
      arbeitszeit := { musterArbeitszeit with
        taeglicheRuhezeitStunden := 9, kvRuhezeitverkuerzung12Abs2 := true } }
    vertragsMaengel entwurf13h = [.arbeitszeitUnzulaessig] ∧
    vertragsMaengel entwurf30Prozent = [.arbeitszeitUnzulaessig] ∧
    vertragsMaengel entwurfOhnePause = [.arbeitszeitUnzulaessig] ∧
    vertragsMaengel ruhe9OhneKv = [.arbeitszeitUnzulaessig] ∧
    vertragsMaengel ruhe9MitKv = [] := by
  decide

/-- **Frage:** Gegenbeispiel 6 (Freier Dienstnehmer ab 1. Jänner 2026, § 1159 Abs 6 ABGB):
    Ein freier Dienstvertrag (§ 4 Abs 4 ASVG) sieht im 1. Jahr eine 1-Wochen-Kündigungsfrist für
    den Auftraggeber vor — oder bindet den freien Dienstnehmer an 3 Monate Kündigungsfrist. Was
    gilt ab 1. Jänner 2026?
    **Antwort:** Beides ist unzulässig. Seit 1. Jänner 2026 gilt § 1159 Abs 6 ABGB (`NOR40273789`)
    zwingend: 4 Wochen Kündigungsfrist (ab dem vollendeten 2. Dienstjahr 6 Wochen) zum 15. oder
    Monatsletzten; diese Rechte dürfen zulasten des freien Dienstnehmers weder aufgehoben noch
    beschränkt werden. Eine vereinbarte Frist von 4 Wochen beiderseits zum 15. oder Letzten besteht
    hingegen die Prüfung. -/
theorem gegenbeispiel_freier_dienstnehmer_2026 :
    let frei1Woche := { musterArbeitsvertrag with
      art := .freierDienstnehmer, vollendeteDienstjahre := 0,
      agFrist := .wochen 1, anFrist := .wochen 1, agTermin := .fuenfzehnterOderLetzter }
    let freiBindung3Monate := { musterArbeitsvertrag with
      art := .freierDienstnehmer, vollendeteDienstjahre := 0,
      agFrist := .monate 3, anFrist := .monate 3, agTermin := .fuenfzehnterOderLetzter }
    let freiKonform := { musterArbeitsvertrag with
      art := .freierDienstnehmer, vollendeteDienstjahre := 0,
      agFrist := .wochen 4, anFrist := .wochen 4, agTermin := .fuenfzehnterOderLetzter }
    vertragsMaengel frei1Woche = [.kuendigungsvereinbarungUnzulaessig] ∧
    vertragsMaengel freiBindung3Monate = [.kuendigungsvereinbarungUnzulaessig] ∧
    vertragsMaengel freiKonform = [] ∧
    zulaessig freiKonform = true := by
  decide

/-- **Frage:** Gilt allgemein für jeden Arbeitsvertragsentwurf eines Angestellten oder Arbeiters,
    dass ein bloßer Verweis auf den Kollektivvertrag statt einer betragsmäßigen Grundgehaltsangabe
    den Entwurf zwingend unzulässig macht?
    **Antwort:** Ja. Der allgemeine Satz beweist für *jeden* beliebigen Entwurf eines Angestellten
    oder Arbeiters: Fehlt die betragsmäßige Angabe des Grundgehalts (§ 2 Abs 2 Z 9 iVm Abs 5 AVRAG),
    liefert `zulaessig e` immer `false`. -/
theorem grundgehalt_verweis_macht_jeden_entwurf_unzulaessig (e : ArbeitsvertragEntwurf)
    (hart : e.art ≠ .freierDienstnehmer)
    (hgehalt : e.dienstzettel.z9GrundgehaltBetragsmaessig = false) :
    zulaessig e = false := by
  have hm : DienstzettelMangel.z9GrundgehaltNichtBetragsmaessig ∈ dienstzettelMaengel e.dienstzettel :=
    grundgehalt_nie_nur_verweis e.dienstzettel hgehalt
  have hne : dienstzettelMaengel e.dienstzettel ≠ [] := by
    intro heq
    rw [heq] at hm
    contradiction
  unfold zulaessig fehlendeDienstzettelPunkte
  cases h : e.art
  · simp [hne]
  · simp [hne]
  · exact absurd h hart

end AustrianLawLean.Pruefungen.Arbeitsvertrag
