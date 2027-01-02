import AustrianLawLean.BWG.Ausnahmen
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Wann wird die Bankkonzession erteilt (§ 5 BWG)

Fassung: RIS, Bankwesengesetz (BWG), Gesetzesnummer `10004827`, geltende Fassung am 1. Jänner 2027, CC BY 4.0.
§ 5 (`NOR40281343`).

Zitate:
* **§ 5 Abs 1 (Einleitung):** „Die Konzession ist zu erteilen, wenn:“.
* **§ 5 Abs 1 Z 9a:** „Geschäftsleiter von Kreditinstituten, die von erheblicher Bedeutung im Sinne des Abs. 4 sind, dürfen
  insgesamt nur eine Tätigkeit in geschäftsführender Funktion sowie zusätzlich zwei Tätigkeiten als Mitglied eines
  Aufsichtsrates wahrnehmen; […] Tätigkeiten in geschäftsführender Funktion oder als Mitglied eines Aufsichtsrates bei
  Organisationen, die nicht überwiegend gewerbliche Ziele verfolgen, sind bei der Berechnung nicht miteinzubeziehen. Die FMA
  kann auf Antrag eine Überschreitung der Begrenzung um eine Tätigkeit als Mitglied eines Aufsichtsrates genehmigen;“.
* **§ 5 Abs 4:** „Ein Kreditinstitut ist von erheblicher Bedeutung, wenn seine Bilanzsumme im Durchschnitt zu den jeweiligen
  Stichtagen der letzten drei abgeschlossenen Geschäftsjahre 5 Milliarden Euro erreicht oder überschritten hat; […]“.

Nicht wörtlich zitiert: Nach dem Übergangsteil (zu § 5 Abs 1 Z 9a) zählen Aufsichtsratsmandate, die ein Geschäftsleiter schon am
31. Dezember 2013 innehatte, nicht mit, außer bei Instituten mit Systemgefährdung.

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

**Zeitliche Geltung:** § 5 in dieser Fassung seit 30. Oktober 2026 (BGBl. I Nr. 93/2026; Z 9 ist aufgehoben, § 107 Abs 123).
Ein Übergang für schon bestellte Geschäftsleiter oder bestehende Konzessionen ist dort nicht vorgesehen. Die Übergangsregeln zu
Z 9a stammen aus früheren Novellen (Aufsichtsratsmandate vom 31. Dezember 2013; Organisationen unter Restrukturierungsplan) und
stehen im Übergangsteil. Die herabgesetzte Anfangskapitalgrenze der Vorsorgekassen (§ 3 Abs 7 lit a) gilt bis 31. Dezember 2027.

## Rechtsprechung

VwGH 2008/17/0207 (ECLI:AT:VWGH:2009:2008170207.X01) zu Z 7: »Vom Verwaltungsgerichtshof wurde der Begriff der Zuverlässigkeit [im Rahmen seiner Rechtsprechung zur Gewerbeordnung, die jedoch auch hier als Richtlinie gelten kann, soweit nicht das BWG etwas anderes erfordert; vgl. etwa Brandl/Kalss, Die "erforderlichen Eigenschaften" von Geschäftsleitern eines Wertpapierdienstleistungsunternehmens, ÖBA 2000, 943 (945); Laurer in Laurer/Borns/Strobl/Schütz/Schütz, Kommentar zum Bankwesengesetz3, Rz. 7 zu § 5] so ausgelegt, dass darunter eine bestimmte "Geisteshaltung und Sinnesart" zu verstehen sei« (frühere Fassung). VwGH 2006/17/0015 (ECLI:AT:VWGH:2006:2006170015.X02) zu Z 6: Dass nur ein vorwerfbarer
Konkurs ausschließe, findet im Gesetzestext keine Grundlage; die Nachsicht des § 26 GewO trägt das nicht.

Abgefragt: Justiz „BWG §5“ (3 Treffer: Firmenbuch, Vier-Augen-Prinzip, KWG), VwGH „BWG §5“ (20 Treffer, erste Rechtssätze
gelesen), VfGH „BWG §5“ (0 Treffer). OGH RS0113864 (1Ob164/00z) zu Z 12: »Das im § 5 Abs 1 Z 12 BWG verankerte "Vier-Augen-Prinzip" stellt eine besondere, den Umfang der Vollmacht im Unternehmensbereich eines Kreditinstituts beschränkende gesetzliche Regel im Sinne des § 10 Abs 1 KSchG dar, die auch für Filialleiter von Kreditinstituten gilt.« Die VwGH-Treffer zur aufschiebenden Wirkung, zu Eigentümern (§ 20b) und
zur Parteistellung von Aktionären sind nicht übernommen.

## Spannungen

### Zusammengerechnete Mandate mit gemischten Funktionen

**Art:** Wortlaut

**Wortlaut:** „für die Berechnung der Anzahl der Tätigkeiten gelten mehrere Tätigkeiten in geschäftsführender Funktion und
  als Mitglied eines Aufsichtsrates […] als nur eine Tätigkeit“. Ob eine Gruppe, in der geschäftsführende und
  Aufsichtsratsfunktionen zusammentreffen, auf die eine Geschäftsleitung oder auf die zwei Aufsichtsräte zählt, steht dort nicht.
**Rechtsprechung:** Keine gefunden.

**Modell:** `mandateEingehalten` ergibt `ja`, wenn jede Zuordnung die Grenze einhält, `nein`, wenn keine sie einhält,
  sonst `offen`.

## Befunde

* Ein Institut ist von erheblicher Bedeutung ab einem Dreijahresdurchschnitt von genau 5 Milliarden Euro
  (`bwg_erhebliche_bedeutung_grenze`).
* Sind nicht alle Merkmale bekannt, ist die Erteilung offen; ist eines verneint, ist sie ausgeschlossen
  (`bwg_konzession_erteilen`).

**Annahmen:** Anfangskapital in Euro (Cent nicht unterschieden). Die Abs 1 Z 1 bis 15 gelten für den Antrag auf Konzession eines
inländischen Instituts; für Zweigstellen von Drittlandsinstituten gelten zusätzliche, hier nicht gerechnete Regeln.

## Nicht modelliert

* @nicht-modelliert p5/abs1/z8/satz2: Eignungsbeschreibung (Kenntnisse, Leitungserfahrung, Verständnis der Risiken, ESG); sie füllt die Wertung der Z 8.
* @nicht-modelliert p5/abs2/satz3: Zustellung der Firmenbuchbeschlüsse an FMA und OeNB.
* @nicht-modelliert p5/abs2/satz4: Übermittlungspflicht der FMA an das Gericht.
* @nicht-modelliert p5/abs3: Ausfertigung des Bescheids an die Heimataufsicht.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 5 BWG: Konzessionsvoraussetzungen Ziffer für Ziffer, Mandatsbegrenzung, erhebliche Bedeutung, Firmenbuch | `bwg_konzession_erteilen`, `bwg_mandate_grenze`, `bwg_erhebliche_bedeutung_grenze`

namespace AustrianLawLean.BWG.Voraussetzungen

open Grundlagen Grundlagen.Wertung Grundlagen.Wertung.Wertung

/-- Die Rechtsform, in der das Institut geführt werden soll (Z 1). -/
inductive Rechtsform where
  /-- Kapitalgesellschaft. -/
  | kapitalgesellschaft
  /-- Genossenschaft. -/
  | genossenschaft
  /-- Sparkasse. -/
  | sparkasse
  /-- Eine andere Rechtsform, etwa Einzelunternehmen oder Personengesellschaft. -/
  | andere
  deriving DecidableEq, Repr

/-- § 5 Abs 1 Z 1. * @key p5/abs1/z1 -/
def rechtsformZulaessig : Rechtsform → Bool
  | .kapitalgesellschaft => true
  | .genossenschaft => true
  | .sparkasse => true
  | .andere => false

/-- **Rechtsform:** Kapitalgesellschaft, Genossenschaft und Sparkasse, nichts anderes. -/
theorem bwg_rechtsform :
    rechtsformZulaessig .kapitalgesellschaft = true ∧ rechtsformZulaessig .genossenschaft = true ∧
    rechtsformZulaessig .sparkasse = true ∧ rechtsformZulaessig .andere = false := by
  decide

/-- § 5 Abs 1 Z 5 mit § 3 Abs 7 lit a: Mindestbetrag in Euro. Für Vorsorgekassen 1,5 Millionen, bis Ende 2027 (danach entfällt
    § 3 Abs 7, § 107 Abs 122). * @key p5/abs1/z5 -/
def mindestkapitalEuro (vorsorgekasse : Bool) (antragstag : Datum) : Nat :=
  Ausnahmen.anfangskapitalEuro (vorsorgekasse && decide (antragstag.jahr ≤ 2027))

/-- **Kapital:** 5 Millionen Euro, für Vorsorgekassen bis 31. Dezember 2027 1,5 Millionen. -/
theorem bwg_mindestkapital :
    mindestkapitalEuro false ⟨2027, 1, 1⟩ = 5000000 ∧ mindestkapitalEuro true ⟨2027, 12, 31⟩ = 1500000 ∧
    mindestkapitalEuro true ⟨2028, 1, 1⟩ = 5000000 := by
  decide

/-- Zweifel an der Zuverlässigkeit aus Tatsachen (Z 3 und Z 7): liegen sie vor, darf nur erteilt werden, wenn ihre
    Unbegründetheit bescheinigt ist. -/
def zuverlaessig (genuegt : Wertung) (tatsachenZweifel unbegruendetheitBescheinigt : Bool) : Wertung :=
  if tatsachenZweifel && !unbegruendetheitBescheinigt then .nein else genuegt

/-- **Zweifel:** Unbescheinigte Zweifel schließen aus, auch wenn die Person sonst genügt. -/
theorem bwg_zweifel_zuverlaessigkeit :
    zuverlaessig .ja true false = .nein ∧ zuverlaessig .ja true true = .ja ∧ zuverlaessig .offen false false = .offen := by
  decide

/-- § 5 Abs 1 Z 8: Fachliche Eignung ist anzunehmen bei mindestens drei Jahren nachgewiesener leitender Tätigkeit bei einem
    Unternehmen vergleichbarer Größe und Geschäftsart; sonst entscheidet die Wertung. Steht trotz der drei Jahre fest, dass
    Kenntnisse oder Erfahrung fehlen, ist das Ergebnis `offen`: Die Stelle sagt nicht, ob die Annahme widerlegt werden kann.
    * @key p5/abs1/z8/satz1 -/
def fachlichGeeignet (leitendeJahreVergleichbar : Nat) (sonstGeeignetUndErfahren : Wertung) : Wertung :=
  if 3 ≤ leitendeJahreVergleichbar then (if sonstGeeignetUndErfahren == .nein then .offen else .ja)
  else sonstGeeignetUndErfahren

/-- **Drei Jahre:** Drei Jahre genügen für die Annahme, zwei nicht; stehen fehlende Kenntnisse fest, bleibt es offen. -/
theorem bwg_fachliche_eignung :
    fachlichGeeignet 3 .offen = .ja ∧ fachlichGeeignet 3 .ja = .ja ∧ fachlichGeeignet 3 .nein = .offen ∧ fachlichGeeignet 2 .nein = .nein ∧ fachlichGeeignet 2 .offen = .offen := by
  decide

/-! ## Mandate (Z 9a) -/

/-- Funktion eines Mandats. -/
inductive Funktion where
  /-- In geschäftsführender Funktion. -/
  | geschaeftsfuehrend
  /-- Als Mitglied eines Aufsichtsrates. -/
  | aufsichtsrat
  deriving DecidableEq, Repr

/-- Ein Mandat eines Geschäftsleiters. -/
structure Mandat where
  /-- Geschäftsführend oder im Aufsichtsrat. -/
  funktion : Funktion
  /-- Kennung des Verbundes (gleiche Gruppe lit a, gleiches institutsbezogenes Sicherungssystem lit b, qualifizierte
      Beteiligung lit c), in dem Mandate zusammen als eines zählen; `none`: keiner. -/
  verbund : Option Nat
  /-- Bei einer Organisation, die nicht überwiegend gewerbliche Ziele verfolgt. -/
  nichtGewerblich : Bool
  /-- Aufsichtsratsmandat, das schon am 31. Dezember 2013 bestand (Übergang; nicht bei systemgefährdenden Instituten). -/
  aufsichtsratSchon2013 : Bool
  /-- Geschäftsführend bei einer staatlichen Organisation unter genehmigtem Abwicklungs- oder Restrukturierungsplan. -/
  restrukturierungsorganisation : Bool
  deriving DecidableEq, Repr

/-- Ein gewöhnliches Aufsichtsratsmandat. -/
def musterMandat : Mandat := ⟨.aufsichtsrat, none, false, false, false⟩

/-- Zählt ein Mandat mit? `systemgefaehrdend`: Institut mit Systemgefährdung laut FMA (dann gilt die 2013er-Ausnahme nicht). -/
def zaehlt (systemgefaehrdend : Bool) (m : Mandat) : Bool :=
  !m.nichtGewerblich && !(m.funktion == .aufsichtsrat && m.aufsichtsratSchon2013 && !systemgefaehrdend) &&
  !(m.funktion == .geschaeftsfuehrend && m.restrukturierungsorganisation)

/-- Die Zählung: Mandate ohne Verbund einzeln, jeder Verbund einmal; ein Verbund mit beiden Funktionen ist gemischt. -/
structure Zaehlung where
  /-- Als Geschäftsleitung gezählte Einheiten. -/
  geschaeftsfuehrend : Nat
  /-- Als Aufsichtsrat gezählte Einheiten. -/
  aufsicht : Nat
  /-- Verbünde mit beiden Funktionen. -/
  gemischt : Nat
  deriving DecidableEq, Repr

/-- Die Zählung der Mandate (`gelten mehrere Tätigkeiten … als nur eine Tätigkeit`). -/
def zaehlen (systemgefaehrdend : Bool) (ms : List Mandat) : Zaehlung :=
  let z := ms.filter (zaehlt systemgefaehrdend)
  let einzeln := z.filter (fun m => m.verbund.isNone)
  let verbuende := (z.filterMap (·.verbund)).eraseDups
  let hat := fun (k : Nat) (f : Funktion) => z.any (fun m => m.verbund == some k && m.funktion == f)
  { geschaeftsfuehrend := (einzeln.filter (·.funktion == .geschaeftsfuehrend)).length +
      (verbuende.filter (fun k => hat k .geschaeftsfuehrend && !hat k .aufsichtsrat)).length
    aufsicht := (einzeln.filter (·.funktion == .aufsichtsrat)).length +
      (verbuende.filter (fun k => hat k .aufsichtsrat && !hat k .geschaeftsfuehrend)).length
    gemischt := (verbuende.filter (fun k => hat k .aufsichtsrat && hat k .geschaeftsfuehrend)).length }

/-- § 5 Abs 1 Z 9a Satz 1 (Schlussteil) und lit a bis c: Höchstens eine Tätigkeit geschäftsführend und zwei im Aufsichtsrat,
    mit FMA-Genehmigung drei. Gilt nur für Institute von erheblicher Bedeutung; die eigene Geschäftsleitung zählt mit.
    * @key p5/abs1/z9a/satz1
    * @key p5/abs1/z9a/lita/satz1
    * @key p5/abs1/z9a/lita/litaa
    * @key p5/abs1/z9a/lita/litbb
    * @key p5/abs1/z9a/litb
    * @key p5/abs1/z9a/litc
    * @key p5/abs1/z9a/s1/satz1
    * @key p5/abs1/z9a/s1/satz2
    * @key p5/abs1/z9a/s1/satz3 -/
def mandateEingehalten (erheblicheBedeutung fmaGenehmigungZusatzmandat systemgefaehrdend : Bool) (ms : List Mandat) : Wertung :=
  if !erheblicheBedeutung then .ja
  else
    let z := zaehlen systemgefaehrdend ms
    let lim := if fmaGenehmigungZusatzmandat then 3 else 2
    if z.geschaeftsfuehrend + z.gemischt ≤ 1 ∧ z.aufsicht + z.gemischt ≤ lim then .ja
    else if z.geschaeftsfuehrend ≤ 1 ∧ z.aufsicht ≤ lim ∧ z.geschaeftsfuehrend + z.aufsicht + z.gemischt ≤ 1 + lim then .offen
    else .nein

/-- **Eine Leitung und zwei Aufsichtsräte:** Der dritte Aufsichtsrat braucht die Genehmigung; Mandate im Verbund zählen
    einmal, Vereine zählen nicht, Mandate vom 31. Dezember 2013 auch nicht (außer bei Systemgefährdung). -/
theorem bwg_mandate_grenze :
    let gl : Mandat := { musterMandat with funktion := .geschaeftsfuehrend }
    let ar : Mandat := musterMandat
    mandateEingehalten true false false [gl, ar, ar] = .ja ∧ mandateEingehalten true false false [gl, ar, ar, ar] = .nein ∧
    mandateEingehalten true true false [gl, ar, ar, ar] = .ja ∧ mandateEingehalten true false false [gl, gl] = .nein ∧
    mandateEingehalten false false false [gl, gl, ar, ar, ar] = .ja ∧
    mandateEingehalten true false false [gl, ar, ar, { ar with nichtGewerblich := true }] = .ja ∧
    mandateEingehalten true false false [gl, ar, ar, { ar with aufsichtsratSchon2013 := true }] = .ja ∧
    mandateEingehalten true false true [gl, ar, ar, { ar with aufsichtsratSchon2013 := true }] = .nein ∧
    mandateEingehalten true false false [gl, ar, { ar with verbund := some 7 }, { ar with verbund := some 7 }] = .ja ∧
    mandateEingehalten true false false [gl, ar, { ar with verbund := some 7 }, { ar with verbund := some 8 }] = .nein ∧
    mandateEingehalten true false false [gl, ar, ar, { gl with restrukturierungsorganisation := true }] = .ja ∧
    mandateEingehalten true false false [{ gl with verbund := some 3 }, { ar with verbund := some 3 }, ar, ar] = .offen := by
  decide

/-- **Gemischte Verbünde:** Zwei Leitungen in einem Verbund zählen einmal; die offene Zone reicht genau bis zu einer Leitung
    und zwei Aufsichtsräten zusammen mit dem gemischten Verbund; mit Genehmigung drei Aufsichtsräte, nicht vier. -/
theorem bwg_mandate_verbuende :
    let gl : Mandat := { musterMandat with funktion := .geschaeftsfuehrend }
    let ar : Mandat := musterMandat
    let gv : Mandat := { gl with verbund := some 1 }
    let av : Mandat := { ar with verbund := some 1 }
    mandateEingehalten true false false [gv, gv] = .ja ∧ mandateEingehalten true false false [gl, gv, gv] = .nein ∧
    mandateEingehalten true false false [gl, gv, av] = .offen ∧ mandateEingehalten true false false [gv, av, ar, ar] = .offen ∧
    mandateEingehalten true false false [gl, gv, av, ar] = .offen ∧ mandateEingehalten true false false [gl, gl, gv, av] = .nein ∧
    mandateEingehalten true false false [gl, gv, av, ar, ar] = .nein ∧ mandateEingehalten true true false [gl, ar, ar, ar, ar] = .nein := by
  decide

/-! ## Erhebliche Bedeutung (Abs 4) -/

/-- § 5 Abs 4: von erheblicher Bedeutung. `summenDerLetztenDrei` sind die Bilanzsummen in Euro (Vorsorgekassen ohne
    Veranlagungsgemeinschaft, § 3 Abs 7 lit e) zu den Stichtagen der letzten drei abgeschlossenen Geschäftsjahre; bei weniger
    als drei Jahren ist der Durchschnitt nicht bestimmbar (`offen`). `ssmBedeutend`, `sriEingestuft`: Z 1 und Z 2, jeweils beim
    konsolidierenden Institut. * @key p5/abs4/satz1
    * @key p5/abs4/z1
    * @key p5/abs4/z2 -/
def erheblicheBedeutung (summenDerLetztenDrei : List Nat) (ssmBedeutend sriEingestuft : Bool) : Wertung :=
  if ssmBedeutend || sriEingestuft then .ja
  else if summenDerLetztenDrei.length == 3 then ofBool (decide (3 * 5000000000 ≤ summenDerLetztenDrei.sum))
  else .offen

/-- **Fünf Milliarden im Durchschnitt:** genau 5 Milliarden genügen, ein Euro weniger in der Summe nicht; SSM- oder
    SRI-Einstufung macht ohne Zahlen bedeutend. -/
theorem bwg_erhebliche_bedeutung_grenze :
    erheblicheBedeutung [5000000000, 5000000000, 5000000000] false false = .ja ∧
    erheblicheBedeutung [4999999999, 5000000000, 5000000000] false false = .nein ∧
    erheblicheBedeutung [1, 1] false false = .offen ∧ erheblicheBedeutung [] true false = .ja ∧
    erheblicheBedeutung [] false true = .ja := by
  decide

/-! ## Die Voraussetzungen zusammen -/

/-- Ein vorgesehener Geschäftsleiter. -/
structure Geschaeftsleiter where
  /-- Ausschließungsgrund nach § 13 Abs 1 bis 3, 5, 6 GewO 1994 liegt vor. -/
  gewoAusschlussgrund : Bool
  /-- Konkurs über sein Vermögen oder über einen Rechtsträger unter seinem maßgebenden Einfluss (auch im Ausland). -/
  konkurs : Bool
  /-- Im Konkursverfahren ein Sanierungsplan abgeschlossen und erfüllt. -/
  sanierungsplanErfuellt : Bool
  /-- Geordnete wirtschaftliche Verhältnisse, zuverlässig, aufrichtig, unvoreingenommen. -/
  zuverlaessigkeit : Wertung
  /-- Tatsachen, die Zweifel begründen (Aufsichtsratsmandat in einem zugeordneten Institut allein genügt nicht). -/
  tatsachenZweifel : Bool
  /-- Unbegründetheit der Zweifel bescheinigt. -/
  bescheinigt : Bool
  /-- Fachlich geeignet und erfahren (siehe `fachlichGeeignet`). -/
  fachlich : Wertung
  /-- Wendet ausreichend Zeit auf. -/
  genugZeit : Wertung
  /-- Mandate halten die Grenze ein (siehe `mandateEingehalten`). -/
  mandate : Wertung
  /-- Mittelpunkt der Lebensinteressen in Österreich. -/
  lebensmittelpunktOesterreich : Bool
  /-- Beherrscht die deutsche Sprache. -/
  deutsch : Bool
  /-- Anderer Hauptberuf außerhalb von Bank, Versicherung, Pensionskasse, Zahlungs-, E-Geld-Institut und Wertpapierfirma. -/
  andererHauptberuf : Bool
  deriving DecidableEq, Repr

/-- Ein Geschäftsleiter, der alles erfüllt. -/
def musterGeschaeftsleiter : Geschaeftsleiter := ⟨false, false, false, .ja, false, false, .ja, .ja, .ja, true, true, false⟩

/-- § 5 Abs 1 Z 6: kein GewO-Ausschlussgrund und kein Konkurs ohne erfüllten Sanierungsplan.
    * @key p5/abs1/z6 -/
def z6Erfuellt (g : Geschaeftsleiter) : Bool := !g.gewoAusschlussgrund && !(g.konkurs && !g.sanierungsplanErfuellt)

/-- **Konkurs:** Er schließt aus, außer der Sanierungsplan wurde erfüllt; ein Verschulden ist ohne Bedeutung. -/
theorem bwg_konkurs_ausschluss :
    z6Erfuellt { musterGeschaeftsleiter with konkurs := true } = false ∧
    z6Erfuellt { musterGeschaeftsleiter with konkurs := true, sanierungsplanErfuellt := true } = true ∧
    z6Erfuellt { musterGeschaeftsleiter with gewoAusschlussgrund := true } = false := by
  decide

/-- Institute, für die § 3 Abs 1 einzelne Ziffern des § 5 Abs 1 ausnimmt. -/
inductive Sonderform where
  /-- Keine dieser Ausnahmen. -/
  | keine
  /-- Nur Betrieb des Wechselstubengeschäfts (§ 3 Abs 1 Z 9): Z 5, 12 und 13 gelten nicht. -/
  | wechselstube
  /-- Förder-Kreditinstitut (§ 3 Abs 1 Z 11 lit b): Es gelten nur Z 1 bis 4a und Z 6 bis 14, also weder Z 5 noch Z 15. -/
  | foerderKreditinstitut
  deriving DecidableEq, Repr

/-- Der Antrag mit den Merkmalen des Abs 1. -/
structure Antrag where
  /-- Z 1: Rechtsform. -/
  rechtsform : Rechtsform
  /-- Z 2: Die Satzung gefährdet Sicherheit und ordnungsgemäße Durchführung nicht. -/
  satzungUnbedenklich : Wertung
  /-- Z 2a: Strategien und Verfahren nach §§ 39, 39a wirksam und angemessen. -/
  strategienAngemessen : Wertung
  /-- Z 3: Qualifiziert Beteiligte genügen den Kriterien des § 20b Abs 1. -/
  eigentuemerGenuegen : Wertung
  /-- Z 3: Tatsachen, die Zweifel an deren persönlicher Zuverlässigkeit begründen. -/
  eigentuemerZweifel : Bool
  /-- Z 3: Unbegründetheit dieser Zweifel bescheinigt. -/
  eigentuemerBescheinigt : Bool
  /-- Z 4: Enge Verbindungen hindern die FMA nicht. -/
  engeVerbindungenUnschaedlich : Wertung
  /-- Z 4a: Drittlandsrecht hindert die Überwachung nicht. -/
  drittlandsrechtUnschaedlich : Wertung
  /-- Z 5: Anfangskapital oder -dotation in Euro. -/
  anfangskapitalEuro : Nat
  /-- Z 5: den Geschäftsleitern unbeschränkt und ohne Belastung im Inland zur freien Verfügung. -/
  kapitalFreiImInland : Bool
  /-- Vorsorgekasse (§ 3 Abs 7 lit a). -/
  vorsorgekasse : Bool
  /-- Tag des Antrags. -/
  antragstag : Datum
  /-- Z 6 bis 13: die vorgesehenen Geschäftsleiter. -/
  geschaeftsleiter : List Geschaeftsleiter
  /-- Z 8a: Die Geschäftsleitung ist insgesamt hinreichend diversifiziert. -/
  diversifiziert : Wertung
  /-- Z 12: Satzung schließt Einzelvertretung, Einzelprokura und Einzelhandlungsvollmacht für den ganzen Betrieb aus (bei
      Kreditgenossenschaften: Führung auf die Geschäftsleiter eingeschränkt). -/
  vierAugenInSatzung : Bool
  /-- Z 14: Sitz und Hauptverwaltung im Inland. -/
  sitzInland : Bool
  /-- Z 15: die Voraussetzungen des § 5a erfüllt. -/
  paragraph5a : Wertung
  /-- § 4 Abs 1 Satz 2: Keine unzulässige WAG-Abdeckung (`Konzession.bankkonzessionZulaessig`). -/
  nichtDurchWagGesperrt : Bool
  /-- Ausnahmen des § 3 Abs 1 Z 9 und 11 von einzelnen Ziffern. -/
  sonderform : Sonderform
  deriving Repr

/-- Ein vollständiger Antrag mit zwei Geschäftsleitern und 5 Millionen Euro. -/
def musterAntrag : Antrag :=
  ⟨.kapitalgesellschaft, .ja, .ja, .ja, false, false, .ja, .ja, 5000000, true, false, ⟨2027, 1, 4⟩,
    [musterGeschaeftsleiter, musterGeschaeftsleiter], .ja, true, true, .ja, true, .keine⟩

/-- Und über eine Liste von Wertungen. -/
def alleWertungen (ws : List Wertung) : Wertung := ws.foldr (·.und) .ja

/-- § 5 Abs 1 Z 10 bis 13 über die Geschäftsleiter: mindestens zwei, einer mit Lebensmittelpunkt in Österreich, einer mit
    Deutsch, keiner mit anderem Hauptberuf. * @key p5/abs1/z10
    * @key p5/abs1/z11
    * @key p5/abs1/z12
    * @key p5/abs1/z13 -/
def leitungOrganisiert (ls : List Geschaeftsleiter) (vierAugen : Bool) : Bool :=
  decide (2 ≤ ls.length) && ls.any (·.lebensmittelpunktOesterreich) && ls.any (·.deutsch) && vierAugen &&
  ls.all (fun g => !g.andererHauptberuf)

/-- **Zwei Geschäftsleiter:** einer genügt nicht; Lebensmittelpunkt und Deutsch reichen bei je einem; ein anderer
    Hauptberuf eines einzigen schadet. -/
theorem bwg_zwei_geschaeftsleiter :
    let g := musterGeschaeftsleiter
    leitungOrganisiert [g] true = false ∧ leitungOrganisiert [g, g] true = true ∧
    leitungOrganisiert [{ g with deutsch := false }, g] true = true ∧
    leitungOrganisiert [{ g with deutsch := false }, { g with deutsch := false }] true = false ∧
    leitungOrganisiert [{ g with lebensmittelpunktOesterreich := false }, { g with lebensmittelpunktOesterreich := false }] true = false ∧
    leitungOrganisiert [g, { g with andererHauptberuf := true }] true = false ∧ leitungOrganisiert [g, g] false = false := by
  decide

/-- § 5 Abs 1 Z 10 bis 13 je Sonderform: Für reine Wechselstuben gelten nur Z 10 und 11, mindestens ein Geschäftsleiter ist dafür nötig. -/
def leitungErfuellt (s : Sonderform) (ls : List Geschaeftsleiter) (vierAugen : Bool) : Bool :=
  if s == .wechselstube then ls.any (·.lebensmittelpunktOesterreich) && ls.any (·.deutsch) else leitungOrganisiert ls vierAugen

/-- § 5 Abs 1 Z 5 je Sonderform: Für Wechselstuben und Förder-Kreditinstitute gilt das Mindestkapital nicht. -/
def kapitalErfuellt (a : Antrag) : Bool :=
  a.sonderform != .keine || (decide (mindestkapitalEuro a.vorsorgekasse a.antragstag ≤ a.anfangskapitalEuro) && a.kapitalFreiImInland)

/-- § 5 Abs 1: Ist die Konzession zu erteilen? `ja`: alle anwendbaren Ziffern erfüllt; `nein`: eine nicht; `offen`: eine unbekannt.
    Für Fondsverwalter gilt § 5 nur, soweit das InvFG 2011 es anordnet (§ 3 Abs 4); das ist hier nicht gerechnet.
    * @key p5/abs1/satz1
    * @key p5/abs1/z2
    * @key p5/abs1/z2a
    * @key p5/abs1/z3
    * @key p5/abs1/z4
    * @key p5/abs1/z4a
    * @key p5/abs1/z7
    * @key p5/abs1/z8a
    * @key p5/abs1/z14
    * @key p5/abs1/z15 -/
def konzessionZuErteilen (a : Antrag) : Wertung :=
  alleWertungen [
    ofBool (rechtsformZulaessig a.rechtsform),
    a.satzungUnbedenklich,
    a.strategienAngemessen,
    zuverlaessig a.eigentuemerGenuegen a.eigentuemerZweifel a.eigentuemerBescheinigt,
    a.engeVerbindungenUnschaedlich,
    a.drittlandsrechtUnschaedlich,
    ofBool (kapitalErfuellt a),
    ofBool (a.geschaeftsleiter.all z6Erfuellt),
    alleWertungen (a.geschaeftsleiter.map (fun g => zuverlaessig g.zuverlaessigkeit g.tatsachenZweifel g.bescheinigt)),
    alleWertungen (a.geschaeftsleiter.map (·.fachlich)),
    a.diversifiziert,
    alleWertungen (a.geschaeftsleiter.map (fun g => g.genugZeit.und g.mandate)),
    ofBool (leitungErfuellt a.sonderform a.geschaeftsleiter a.vierAugenInSatzung),
    ofBool a.sitzInland,
    (if a.sonderform == .foerderKreditinstitut then .ja else a.paragraph5a),
    ofBool a.nichtDurchWagGesperrt]

/-- **Alles oder nichts:** Der vollständige Antrag wird bewilligt; ein fehlender Euro Kapital, ein Einzelkämpfer oder eine
    verneinte Wertung verneinen, eine offene Wertung lässt offen. -/
theorem bwg_konzession_erteilen :
    konzessionZuErteilen musterAntrag = .ja ∧
    konzessionZuErteilen { musterAntrag with anfangskapitalEuro := 4999999 } = .nein ∧
    konzessionZuErteilen { musterAntrag with geschaeftsleiter := [musterGeschaeftsleiter] } = .nein ∧
    konzessionZuErteilen { musterAntrag with diversifiziert := .offen } = .offen ∧
    konzessionZuErteilen { musterAntrag with diversifiziert := .offen, sitzInland := false } = .nein ∧
    konzessionZuErteilen { musterAntrag with eigentuemerZweifel := true } = .nein ∧
    konzessionZuErteilen { musterAntrag with rechtsform := .andere } = .nein ∧
    konzessionZuErteilen { musterAntrag with kapitalFreiImInland := false } = .nein ∧
    konzessionZuErteilen { musterAntrag with vorsorgekasse := true, anfangskapitalEuro := 1500000 } = .ja ∧
    konzessionZuErteilen { musterAntrag with nichtDurchWagGesperrt := false } = .nein ∧
    konzessionZuErteilen { musterAntrag with geschaeftsleiter :=
      [{ musterGeschaeftsleiter with tatsachenZweifel := true }, musterGeschaeftsleiter] } = .nein ∧
    konzessionZuErteilen { musterAntrag with geschaeftsleiter :=
      [{ musterGeschaeftsleiter with genugZeit := .nein }, musterGeschaeftsleiter] } = .nein := by
  decide

/-- **Wechselstube und Förderinstitut:** Ohne Mindestkapital; die Wechselstube auch mit einem Geschäftsleiter, das Förderinstitut nicht,
    dafür ohne § 5a. -/
theorem bwg_konzession_sonderformen :
    let w := { musterAntrag with sonderform := .wechselstube, anfangskapitalEuro := 0, kapitalFreiImInland := false }
    let f := { w with sonderform := .foerderKreditinstitut }
    konzessionZuErteilen w = .ja ∧
    konzessionZuErteilen { w with geschaeftsleiter := [{ musterGeschaeftsleiter with andererHauptberuf := true }], vierAugenInSatzung := false } = .ja ∧
    konzessionZuErteilen { w with geschaeftsleiter := [{ musterGeschaeftsleiter with deutsch := false }] } = .nein ∧
    konzessionZuErteilen { w with geschaeftsleiter := [{ musterGeschaeftsleiter with lebensmittelpunktOesterreich := false }] } = .nein ∧
    konzessionZuErteilen { w with geschaeftsleiter := [] } = .nein ∧ konzessionZuErteilen { w with paragraph5a := .nein } = .nein ∧
    konzessionZuErteilen f = .ja ∧ konzessionZuErteilen { f with paragraph5a := .nein } = .ja ∧
    konzessionZuErteilen { f with geschaeftsleiter := [musterGeschaeftsleiter] } = .nein ∧
    konzessionZuErteilen { musterAntrag with paragraph5a := .nein } = .nein := by
  decide

/-! ## Laufende Prüfung und Folgen (Abs 1a, 1b) -/

/-- § 5 Abs 1a: Muss das Institut selbst prüfen? Nicht für von der FMA bestellte vorläufige Verwalter und Abwicklungsverwalter.
    Der Anlass: vor Amtsantritt, regelmäßig oder bei neuen Tatsachen.
    * @key p5/abs1a/satz1
    * @key p5/abs1a/satz2
    * @key p5/abs1a/satz3 -/
def pruefpflicht (vorAmtsantritt turnusFaellig neueTatsachen verwalterNachBasag : Bool) : Bool :=
  !verwalterNachBasag && (vorAmtsantritt || turnusFaellig || neueTatsachen)

/-- Maßnahmen bei negativer Prüfung (§ 5 Abs 1b). -/
inductive Massnahme where
  /-- Z 1: sicherstellen, dass das zukünftige Mitglied die Funktion nicht übernimmt. -/
  | nichtUebernehmen
  /-- Z 2 oder 3: rechtzeitig abberufen oder zusätzliche Maßnahmen treffen. -/
  | abberufenOderZusatzmassnahmen
  /-- Nichts zu veranlassen. -/
  | keine
  deriving DecidableEq, Repr

/-- § 5 Abs 1b: Was ist zu tun? `nichtErfuellt`: die Prüfung ergibt, dass die Anforderungen nicht erfüllt sind.
    * @key p5/abs1b/satz1
    * @key p5/abs1b/z1
    * @key p5/abs1b/z2
    * @key p5/abs1b/z3 -/
def massnahme (nichtErfuellt abschlussVorAmtsantritt : Bool) : Massnahme :=
  if !nichtErfuellt then .keine else if abschlussVorAmtsantritt then .nichtUebernehmen else .abberufenOderZusatzmassnahmen

/-- **Eignungsprüfung:** Für BaSAG-Verwalter keine; vor Amtsantritt nicht übernehmen lassen, sonst abberufen oder
    nachbessern. -/
theorem bwg_eignungspruefung :
    pruefpflicht true false false false = true ∧ pruefpflicht false false true false = true ∧
    pruefpflicht false false false false = false ∧ pruefpflicht true true true true = false ∧
    massnahme true true = .nichtUebernehmen ∧ massnahme true false = .abberufenOderZusatzmassnahmen ∧
    massnahme false true = .keine := by
  decide

/-! ## Firmenbuch und Unterlagen (Abs 2, 5) -/

/-- § 5 Abs 2: Darf eine Firma oder ein Geschäftszweig (Kreditinstitut oder nach § 94 geschützte Bezeichnung) eingetragen
    werden? Nur mit den rechtskräftigen Bescheiden; die Vorlage entfällt beim Betrieb nach § 9, § 11, § 13 oder § 103 Z 5.
    * @key p5/abs2/satz1
    * @key p5/abs2/satz2 -/
def eintragungZulaessig (geschuetzterZweck rechtskraeftigeBescheide betriebOhneBescheidZulaessig : Bool) : Bool :=
  !geschuetzterZweck || rechtskraeftigeBescheide || betriebOhneBescheidZulaessig

/-- § 5 Abs 5: Wer muss die Rollen- und Aufgabenerklärungen und die Übersicht führen? Kreditinstitute und Antragsteller.
    * @key p5/abs5/satz1
    * @key p5/abs5/z1
    * @key p5/abs5/z2
    * @key p5/abs5/s1/satz1
    * @key p5/abs5/s1/satz2 -/
def aufgabenErklaerungenPflicht (kreditinstitut antragsteller : Bool) : Bool := kreditinstitut || antragsteller

/-- **Firmenbuch:** „Bank“ nur mit Bescheid, außer bei EU-Pass und Bestand. -/
theorem bwg_firmenbuch :
    eintragungZulaessig true false false = false ∧ eintragungZulaessig true true false = true ∧
    eintragungZulaessig true false true = true ∧ eintragungZulaessig false false false = true ∧
    aufgabenErklaerungenPflicht false true = true ∧ aufgabenErklaerungenPflicht false false = false := by
  decide

end AustrianLawLean.BWG.Voraussetzungen
