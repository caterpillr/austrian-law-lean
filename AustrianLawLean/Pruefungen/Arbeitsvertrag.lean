import AustrianLawLean.AngG.Arbeitsvertrag

/-!
# Prüfung 4: Arbeitsvertrag & Dienstzettel (AngG, ABGB § 1159, UrlG, AZG, AVRAG)

Frei erfundener Muster-Entwurf eines österreichischen Angestellten-Arbeitsvertrags, zweistufig
geprüft gegen zwingendes Arbeitsrecht (AngG, ABGB § 1159 i. d. F. 2026, UrlG, AZG, AVRAG § 2
i. d. F. 2024) und OGH-Rechtsprechung — samt sechs gezielten Gegenbeispielen (darunter die
AVRAG-Transparenznovelle 2024, Kollektivvertrags-Ermächtigungen im AZG und die neue zwingende
Kündigungsfrist für freie Dienstnehmer in § 1159 Abs 6 ABGB ab 1. Jänner 2026).

**Wichtig zu den Rechtsfolgen:** Anders als ein globales „zulässig/unzulässig“ für den gesamten
Vertrag weist der Prüfer für jede Stufe und jede Klausel die tatsächliche arbeitsrechtliche
Rechtsfolge aus:
* Ein unvollständiger Dienstzettel macht den Arbeitsvertrag **nicht** unwirksam — der Dienstzettel
  ist nach OGH RS0027889 bloß eine Wissenserklärung; es besteht lediglich ein Anspruch auf
  vollständige Ausstellung (`.unvollstaendigVertragBleibtWirksam`).
* Eine gesetzwidrige Kündigungs- oder Urlaubsklausel ist teilnichtig bzw. unwirksam, und an ihre
  Stelle tritt das Gesetz (`.kuendigungsklauselUnwirksamGesetzGilt`,
  `.urlaubsklauselUnwirksamUrlgGilt`).
* Eine ungerechtfertigte Kettenbefristung macht den Vertrag nicht insgesamt nichtig, sondern führt
  dazu, dass das Dienstverhältnis als **unbefristet** gilt
  (`.kettenbefristungUnwirksamGiltAlsUnbefristet`, OGH RS0028327).
* Eine gesetzwidrige Arbeitszeit- oder Ruhezeitabrede verstößt gegen zwingendes AZG
  (`.arbeitszeitklauselUnwirksamAzgGilt`).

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

**Vorbehalt zu Kollektivverträgen & Übergangsrecht:** Kollektivverträge sind nicht Teil des RIS und
können günstigere (z. B. 38,5-Stunden-Woche, höhere Zuschläge) oder gesetzlich ermächtigte
abweichende Regeln (z. B. Ruhezeitverkürzung nach § 12 Abs 2 AZG — unter 10 h nur bei zusätzlichen
KV-Erholungsmaßnahmen) enthalten. Für Alt-Kollektivverträge zu § 1159 ABGB (Saisonbranchen) und vor
dem 1. Jänner 2026 bestehende freie Dienstverträge gelten die Übergangsregeln des § 1503 Abs 29
(BGBl. I Nr. 75/2025) und Abs 30 (BGBl. I Nr. 111/2025) ABGB (`NOR40279769`).

## Verwendete Normen

RIS, geltende Fassung am 4. Dezember 2026, CC BY 4.0. Der volle Wortlaut steht in
`AngG.Arbeitsvertrag`.

* AngG Art 1 §§ 20 (`NOR40198599`), 22 (`NOR40210629`), 25–27 (`NOR12092394`–`NOR12092396`)
* ABGB § 1159 (`NOR40273789`, inkl. Abs 6 für freie Dienstnehmer ab 1. Jänner 2026) und § 1503 Abs 29 (BGBl. I Nr. 75/2025) sowie Abs 30 (BGBl. I Nr. 111/2025, `NOR40279769`)
* UrlG §§ 2 (`NOR40144614`), 4 (`NOR40137145`), 5 (`NOR12097974`), 7 (`NOR12097976`), 12 (`NOR12097982`)
* AZG §§ 3 (`NOR12095918`), 9 (`NOR40206201`), 10 (`NOR40206202`), 11 (`NOR40196082`), 12 (`NOR40206203`)
* AVRAG § 2 (`NOR40260833`, Fassung ab 28. März 2024)
* OGH RS0028854, RS0028265, RS0028327, RS0077517, RS0027889

## Nicht modelliert

* Kollektivvertragliche Mindestentgelte, Einstufungstabellen, Sonderzahlungen (13. und 14. Gehalt)
  und kollektivvertragliche Verfallsfristen (stehen nicht im RIS).
* Konkurrenzklauseln (§§ 36–37 AngG), Ausbildungskostenrückersatz (§ 2d AVRAG), All-in-Deckung
  (§ 2g AVRAG) und die eigene Dienstzettelpflicht für freie Dienstnehmer nach § 1164a ABGB.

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

/-- Ehrlicher Ergebnistyp für **Stufe 1** (Dienstzettel-Vollständigkeit nach § 2 AVRAG und
    OGH RS0027889): Fehlen Angaben im Dienstzettel, bleibt der Arbeitsvertrag selbst wirksam; es
    besteht bloß ein Mangel des Dienstzettels. Für freie Dienstnehmer gilt statt § 2 AVRAG der hier
    nicht modellierte § 1164a ABGB. -/
inductive DienstzettelBefund where
  /-- Alle geprüften Pflichtangaben nach § 2 Abs 2–5 AVRAG sind vorhanden. -/
  | vollstaendig
  /-- Der Dienstzettel ist unvollständig (Anspruch auf Nachbesserung/Ausstellung); der
      Arbeitsvertrag selbst bleibt wirksam (OGH RS0027889: reine Wissenserklärung). -/
  | unvollstaendigVertragBleibtWirksam (maengel : List DienstzettelMangel)
  /-- Für freie Dienstnehmer gilt § 1164a ABGB statt § 2 AVRAG (hier nicht modelliert). -/
  | nichtGeregeltFreierDienstnehmer1164a
  deriving DecidableEq, Repr

/-- Konkrete **Rechtsfolge** je mangelhafter Klausel in **Stufe 2** (statt eines pauschalen
    „gesamter Vertrag unzulässig“). -/
inductive KlauselRechtsfolge where
  /-- § 20 Abs 3–4 AngG / § 1159 Abs 3–4 & 6 ABGB, OGH RS0028854, RS0028265: Die gesetzwidrige
      Kündigungsklausel ist unwirksam; an ihre Stelle tritt das Gesetz (Vertrag bleibt aufrecht). -/
  | kuendigungsklauselUnwirksamGesetzGilt
  /-- OGH RS0028327: Die ungerechtfertigte Kettenbefristung ist unwirksam; das Arbeitsverhältnis
      gilt als auf unbestimmte Zeit geschlossen (**unbefristet**). -/
  | kettenbefristungUnwirksamGiltAlsUnbefristet
  /-- §§ 4 Abs 5, 7, 12 UrlG, OGH RS0077517: Die unzulässige Urlaubsklausel (Verfall/Ablöse/zu
      geringes Ausmaß) ist rechtsunwirksam; es gilt das UrlG (Vertrag bleibt aufrecht). -/
  | urlaubsklauselUnwirksamUrlgGilt
  /-- §§ 3, 9–12 AZG: Die Arbeitszeit- oder Ruhezeitabrede verstößt gegen zwingendes AZG
      (Klausel unwirksam, es gilt das AZG; ggf. verwaltungsstrafrechtlich relevant). -/
  | arbeitszeitklauselUnwirksamAzgGilt
  deriving DecidableEq, Repr

/-- Stufe 1: Prüfung der Dienstzettel-Vollständigkeit nach § 2 Abs 2–5 AVRAG (`NOR40260833`) unter
    Berücksichtigung von OGH RS0027889 (reine Wissenserklärung). -/
def pruefeDienstzettel (e : ArbeitsvertragEntwurf) : DienstzettelBefund :=
  match e.art with
  | .freierDienstnehmer => .nichtGeregeltFreierDienstnehmer1164a
  | _ =>
    let m := dienstzettelMaengel e.dienstzettel
    if m.isEmpty then .vollstaendig
    else .unvollstaendigVertragBleibtWirksam m

/-- Stufe 2: Prüfung der Klauseln mit ihrer konkreten Rechtsfolge.
    Hinweis: UrlG und AZG gelten für echte Arbeitnehmer (Angestellte und Arbeiter), nicht für
    freie Dienstnehmer (§ 4 Abs 4 ASVG), weshalb für `.freierDienstnehmer` nur die auf sie
    anwendbare Kündigungsregel des § 1159 Abs 6 ABGB (für ab 1. 1. 2026 geschlossene bzw. ohne
    Altvereinbarung bestehende freie Dienstverträge, § 1503 Abs 29 ABGB) geprüft wird. -/
def pruefeKlauselRechtsfolgen (e : ArbeitsvertragEntwurf) : List KlauselRechtsfolge :=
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
  (if kuendOk then [] else [.kuendigungsklauselUnwirksamGesetzGilt]) ++
  (if ketteOk then [] else [.kettenbefristungUnwirksamGiltAlsUnbefristet]) ++
  (if urlaubOk then [] else [.urlaubsklauselUnwirksamUrlgGilt]) ++
  (if azOk then [] else [.arbeitszeitklauselUnwirksamAzgGilt])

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

/-- Rechtskonformes Arbeitszeitmodell im Rahmen der gesetzlichen AZG-Grenzen (Höchstgrenzen nach § 9 AZG). -/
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
    (Dienstzettel-Vollständigkeit nach § 2 AVRAG 2024 und Klauselprüfung nach zwingendem
    Arbeitsrecht)?
    **Antwort:** Ja. Der Dienstzettel ist vollständig (`.vollstaendig`) und keine der geprüften
    Kündigungs-, Urlaubs- oder Arbeitszeitklauseln löst eine Unwirksamkeitsfolge aus
    (`pruefeKlauselRechtsfolgen musterArbeitsvertrag = []`). -/
theorem muster_arbeitsvertrag_zulaessig :
    pruefeDienstzettel musterArbeitsvertrag = .vollstaendig ∧
    pruefeKlauselRechtsfolgen musterArbeitsvertrag = [] := by
  decide

/-! ## Gegenbeispiele: verbreitete Mängel und ihre konkreten Rechtsfolgen -/

/-- **Frage:** Gegenbeispiel 1 (Veraltete Vorlage vor der AVRAG-Novelle 2024 & Grundgehalt nur
    per KV-Verweis): Ein Arbeitgeber nutzt ein altes Formular ohne Hinweis auf das
    Kündigungsverfahren (§ 2 Abs 2 Z 5), ohne Unternehmenssitz (Z 6), ohne SV-Träger (Z 13) und
    schreibt beim Gehalt nur „laut Kollektivvertrag“ (Abs 5). Wird dadurch der gesamte Arbeitsvertrag
    unwirksam?
    **Antwort:** Nein — der Arbeitsvertrag bleibt wirksam, aber der **Dienstzettel ist
    unvollständig**! Nach OGH RS0027889 ist der Dienstzettel bloß eine Wissenserklärung; der Prüfer
    meldet `.unvollstaendigVertragBleibtWirksam` mit allen vier fehlenden Pflichtpunkten nach § 2
    Abs 2 und Abs 5 AVRAG (`NOR40260833`), während die materiellen Vertragsklauseln unberührt
    bleiben (`pruefeKlauselRechtsfolgen = []`). -/
theorem gegenbeispiel_avrag_2024_und_grundgehalt_verweis :
    let entwurf := { musterArbeitsvertrag with
      dienstzettel := { musterDienstzettel with
        z5KuendigungUndVerfahren := false
        z6ArbeitsortUndSitz := false
        z9GrundgehaltBetragsmaessig := false
        z13SvTraegerUndBvKasse := false } }
    pruefeDienstzettel entwurf = .unvollstaendigVertragBleibtWirksam
      [.z5KuendigungOderVerfahrenFehlt, .z6ArbeitsortOderSitzFehlt,
       .z9GrundgehaltNichtBetragsmaessig, .z13SvTraegerOderBvKasseFehlt] ∧
    pruefeKlauselRechtsfolgen entwurf = [] := by
  decide

/-- **Frage:** Gegenbeispiel 2 (Kündigungsfalle): Der Arbeitgeber behält die gesetzliche Frist von
    6 Wochen, verpflichtet die Arbeitnehmerin aber zu 3 Monaten Kündigungsfrist und einer
    Vertragsstrafe bei Selbstkündigung. Was ist die Rechtsfolge?
    **Antwort:** Die Kündigungsklausel ist unwirksam, und an ihre Stelle tritt das Gesetz
    (`.kuendigungsklauselUnwirksamGesetzGilt`) — der Arbeitsvertrag insgesamt bleibt aufrecht.
    Nach § 20 Abs 4 AngG und OGH RS0028854 / RS0028265 darf die Arbeitgeberfrist nicht kürzer sein
    als die Arbeitnehmerfrist, und die Kündigungsfreiheit darf nicht durch finanzielle Nachteile
    wie Vertragsstrafen wirtschaftlich erheblich erschwert werden. -/
theorem gegenbeispiel_kuendigungsfalle :
    let entwurfFrist := { musterArbeitsvertrag with anFrist := .monate 3 }
    let entwurfStrafe := { musterArbeitsvertrag with wirtschaftlicheErschwerungAnKuendigung := true }
    pruefeKlauselRechtsfolgen entwurfFrist = [.kuendigungsklauselUnwirksamGesetzGilt] ∧
    pruefeKlauselRechtsfolgen entwurfStrafe = [.kuendigungsklauselUnwirksamGesetzGilt] := by
  decide

/-- **Frage:** Gegenbeispiel 3 (Kettenarbeitsvertrag): Ein Unternehmen verlängert einen
    befristeten Vertrag zum dritten Mal hintereinander ohne besondere soziale oder wirtschaftliche
    Gründe (bloße allgemeine Personalplanung). Was ist die Rechtsfolge?
    **Antwort:** Die Kettenbefristung ist unwirksam, und das Arbeitsverhältnis gilt als
    **unbefristet** (`.kettenbefristungUnwirksamGiltAlsUnbefristet`, OGH RS0028327, bestätigt bis
    `8ObA14/26f`). Liegen hingegen besondere soziale oder wirtschaftliche Gründe im Einzelfall vor,
    bleibt die Befristung wirksam (`[]`). -/
theorem gegenbeispiel_kettenarbeitsvertrag :
    let entwurfOhneGrund := { musterArbeitsvertrag with
      anzahlBefristungen := 3, besondereGruendeBefristung := false }
    let entwurfMitGrund := { musterArbeitsvertrag with
      anzahlBefristungen := 3, besondereGruendeBefristung := true }
    pruefeKlauselRechtsfolgen entwurfOhneGrund = [.kettenbefristungUnwirksamGiltAlsUnbefristet] ∧
    pruefeKlauselRechtsfolgen entwurfMitGrund = [] := by
  decide

/-- **Frage:** Gegenbeispiel 4 (Urlaubsklauseln): Ein Arbeitsvertrag enthält die Klausel
    „Nicht verbrauchter Urlaub verfällt am 30. April des Folgejahres“ oder sieht bei aufrechtem
    Dienstverhältnis eine Auszahlung des Urlaubs in Geld vor. Was ist die Rechtsfolge?
    **Antwort:** Die jeweilige Urlaubsklausel ist nach §§ 4 Abs 5, 7 und 12 UrlG sowie OGH
    RS0077517 **rechtsunwirksam**, und es gilt das UrlG (`.urlaubsklauselUnwirksamUrlgGilt`); der
    übrige Arbeitsvertrag bleibt aufrecht. -/
theorem gegenbeispiel_urlaubsverfall_und_abloese :
    let entwurfVerfall := { musterArbeitsvertrag with vorzeitigerUrlaubsverfall := true }
    let entwurfAbloese := { musterArbeitsvertrag with urlaubsabloeseVereinbart := true }
    pruefeKlauselRechtsfolgen entwurfVerfall = [.urlaubsklauselUnwirksamUrlgGilt] ∧
    pruefeKlauselRechtsfolgen entwurfAbloese = [.urlaubsklauselUnwirksamUrlgGilt] := by
  decide

/-- **Frage:** Gegenbeispiel 5 (Arbeitszeit & Rolle des Kollektivvertrags): (a) Ein Vertrag sieht
    bis zu 13 Stunden Tagesarbeitszeit, nur 30 % Überstundenzuschlag oder keine Ruhepause bei
    8 Stunden vor. (b) Ein anderer Entwurf verkürzt die tägliche Ruhezeit auf 9 Stunden — einmal
    ohne und einmal mit Kollektivvertrags-Ermächtigung (samt Ausgleich und zusätzlichen
    KV-Erholungsmaßnahmen nach § 12 Abs 2 Satz 3 AZG).
    **Antwort:** (a) Die jeweilige Klausel ist gesetzwidrig, es gilt das AZG
    (`.arbeitszeitklauselUnwirksamAzgGilt`, §§ 9 Abs 1, 10 Abs 1 Z 1, 11 Abs 1 AZG). (b) Ohne
    KV-Ermächtigung ist eine 9-stündige Ruhezeit unwirksam (§ 12 Abs 1 verlangt 11 Stunden);
    sieht der Kollektivvertrag eine Verkürzung samt Ausgleich und (da unter 10 h) weiteren
    Erholungsmaßnahmen nach § 12 Abs 2 Satz 3 AZG vor, ist die Regelung wirksam (`[]`). -/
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
    pruefeKlauselRechtsfolgen entwurf13h = [.arbeitszeitklauselUnwirksamAzgGilt] ∧
    pruefeKlauselRechtsfolgen entwurf30Prozent = [.arbeitszeitklauselUnwirksamAzgGilt] ∧
    pruefeKlauselRechtsfolgen entwurfOhnePause = [.arbeitszeitklauselUnwirksamAzgGilt] ∧
    pruefeKlauselRechtsfolgen ruhe9OhneKv = [.arbeitszeitklauselUnwirksamAzgGilt] ∧
    pruefeKlauselRechtsfolgen ruhe9MitKv = [] := by
  decide

/-- **Frage:** Gegenbeispiel 6 (Freier Dienstnehmer ab 1. Jänner 2026, § 1159 Abs 6 ABGB):
    Ein ab 1. Jänner 2026 neu geschlossener freier Dienstvertrag (§ 4 Abs 4 ASVG) sieht im 1. Jahr
    eine 1-Wochen-Kündigungsfrist für den Auftraggeber vor — oder bindet den freien Dienstnehmer
    an 3 Monate Kündigungsfrist. Was gilt (vorbehaltlich der Altvertrags-Übergangsregel in
    § 1503 Abs 29 ABGB)?
    **Antwort:** Beide Kündigungsklauseln sind nach § 1159 Abs 6 ABGB (`NOR40273789`) unwirksam,
    und es gilt die gesetzliche Frist von 4 Wochen (ab vollendetem 2. Dienstjahr 6 Wochen) zum 15.
    oder Monatsletzten (`.kuendigungsklauselUnwirksamGesetzGilt`). Eine vereinbarte Frist von
    4 Wochen beiderseits zum 15. oder Letzten ist hingegen wirksam (`[]`; für die
    Dienstzettelpflicht freier Dienstnehmer verweist Stufe 1 ehrlich auf § 1164a ABGB). -/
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
    pruefeDienstzettel freiKonform = .nichtGeregeltFreierDienstnehmer1164a ∧
    pruefeKlauselRechtsfolgen frei1Woche = [.kuendigungsklauselUnwirksamGesetzGilt] ∧
    pruefeKlauselRechtsfolgen freiBindung3Monate = [.kuendigungsklauselUnwirksamGesetzGilt] ∧
    pruefeKlauselRechtsfolgen freiKonform = [] := by
  decide

/-- **Frage:** Gilt allgemein für jeden Arbeitsvertrag eines Angestellten oder Arbeiters, dass ein
    bloßer Verweis auf den Kollektivvertrag statt einer betragsmäßigen Grundgehaltsangabe den
    Dienstzettel zwingend unvollständig macht (ohne den Arbeitsvertrag unwirksam zu machen)?
    **Antwort:** Ja. Der allgemeine Satz beweist für *jeden* beliebigen Entwurf eines Angestellten
    oder Arbeiters: Fehlt die betragsmäßige Angabe des Grundgehalts (§ 2 Abs 2 Z 9 iVm Abs 5 AVRAG),
    ist der **Dienstzettel niemals vollständig** — `pruefeDienstzettel e` liefert stets
    `.unvollstaendigVertragBleibtWirksam` mit dem Mangel `.z9GrundgehaltNichtBetragsmaessig`
    (OGH RS0027889: der Vertrag selbst bleibt wirksam). -/
theorem grundgehalt_verweis_macht_dienstzettel_immer_unvollstaendig (e : ArbeitsvertragEntwurf)
    (hart : e.art ≠ .freierDienstnehmer)
    (hgehalt : e.dienstzettel.z9GrundgehaltBetragsmaessig = false) :
    ∃ m, pruefeDienstzettel e = .unvollstaendigVertragBleibtWirksam m ∧
      DienstzettelMangel.z9GrundgehaltNichtBetragsmaessig ∈ m := by
  have hm : DienstzettelMangel.z9GrundgehaltNichtBetragsmaessig ∈ dienstzettelMaengel e.dienstzettel :=
    grundgehalt_nie_nur_verweis e.dienstzettel hgehalt
  have hne : (dienstzettelMaengel e.dienstzettel).isEmpty = false := by
    cases hlist : dienstzettelMaengel e.dienstzettel with
    | nil =>
      rw [hlist] at hm
      contradiction
    | cons _ _ => rfl
  refine ⟨dienstzettelMaengel e.dienstzettel, ?_, hm⟩
  unfold pruefeDienstzettel
  cases h : e.art
  · simp [hne]
  · simp [hne]
  · exact absurd h hart

end AustrianLawLean.Pruefungen.Arbeitsvertrag
