import AustrianLawLean.FinStrG.Geldstrafenvollzug
import AustrianLawLean.FinStrG.GerichtUrteil

/-!
# Gerichtliches Finanzstrafverfahren: Kosten, Verteidigungskosten, Wertersatz, Ersatzfreiheitsstrafe (§§ 227 bis 230 FinStrG)

Fassung: RIS, geltende Fassung am 24. Dezember 2026, CC BY 4.0. § 227 `NOR40224332`, § 228 `NOR40144965`, § 228a `NOR40267252`, § 229 `NOR40144966`, § 230 `NOR12043263`, § 265 Abs 6 `NOR40279952`. Früher: § 228a `NOR12043261` (1986 bis 27. Dezember 2024), § 227 `NOR40218790` (30. Oktober 2019 bis 2020).

* **§ 227 Abs 1:** Zu den Verfahrenskosten gehören „auch die Auslagen, die der Finanzstrafbehörde als Privatbeteiligtem oder Ankläger an Stelle der Staatsanwaltschaft erwachsen; sie fallen nicht unter die Pauschalkosten“.
* **§ 227 Abs 2:** Kosten der Finanzverwaltung „im Dienste der Strafjustiz“ sind beim Pauschalkostenbeitrag „zu berücksichtigen“, soweit sie nicht nach „§ 381 Abs. 1, Z 3, 4 oder 5 StPO. besonders zu ersetzen sind“.
* **§ 227 Abs 3:** Erstattet werden „nur Barauslagen und außerdem die Kosten […], die der Finanzprokuratur […] gebühren“.
* **§ 228:** Die Finanzstrafbehörde „kann als Privatbeteiligter oder Ankläger an Stelle der Staatsanwaltschaft nicht zum Ersatz der Strafverfahrenskosten verurteilt werden“.
* **§ 228a Abs 1:** Hat die Staatsanwaltschaft „von der Verfolgung eines Finanzvergehens abgesehen und das Ermittlungsverfahren eingestellt, gilt für den Ersatzanspruch § 196a StPO“.
* **§ 228a Abs 2:** Wird der Angeklagte „freigesprochen (§ 214)“ oder das Verfahren „gemäß § 212 oder § 221 beendet, gilt für den Ersatzanspruch § 393a StPO“.
* **§ 265 Abs 6:** Das gilt für Verfahren, in denen die Entscheidungen „ab dem 1. Jänner 2024 rechtskräftig geworden sind“. Wurde schon nach der alten Fassung entschieden, „kann ein neuerlicher Antrag“ gestellt werden, wobei „der bereits zugesprochene Beitrag zu berücksichtigen ist“. Für frühere „gilt weiterhin § 228a in der Fassung des Bundesgesetzes BGBl. Nr. 571/1985“.
* **§ 229 Abs 1:** Verfallene Gegenstände nimmt das Gericht ab, „erforderlichenfalls auch zwangsweise“. War noch ungewiss, ob der Verfall vollziehbar ist, und können sie „nicht in amtlichen Gewahrsam gebracht werden, so ist vom Verurteilten Wertersatz einzufordern“; fehlt nur ein Teil, bestimmt das Gericht „mit Beschluß den Betrag“ „für die nicht zustande gebrachten Gegenstände“.
* **§ 229 Abs 2 und 3:** Die Verwertung ist „der Finanzstrafbehörde zu überlassen“; wurden Pfand- oder Zurückbehaltungsrechte Dritter anerkannt, „hat das Gericht die verfallenen Gegenstände zu verwerten, die gesicherten Forderungen aus dem Erlös zu befriedigen“ und den aufgewendeten Betrag „als Wertersatz einzufordern“.
* **§ 229 Abs 4:** Reicht der Erlös nicht, zählt „der Rang“; Forderungen mit gleichem Rang „sind im Verhältnis ihrer Höhe zu befriedigen“. Gegen den Verteilungsbeschluss gibt es die Beschwerde an das Oberlandesgericht „binnen vierzehn Tagen“; wer nicht beteiligt war, kann sein besseres Recht „im Zivilrechtsweg geltend“ machen.
* **§ 230 Abs 1:** Die Geldstrafe „kann auch nach dem Antritt der Ersatzfreiheitsstrafe bezahlt werden. Sie verringert sich im Verhältnis zu dem verbüßten Teil“. Wird nicht alles bezahlt, ist die Ersatzfreiheitsstrafe „im Verhältnis des geschuldeten Restes weiter zu vollziehen“. **Abs 2:** Das und §§ 409, 409a StPO und § 12 des Gerichtlichen Einbringungsgesetzes „gelten auch für den Wertersatz“.

## Rechtsprechung

Abfragen am 24. Dezember 2026 nach Norm (Justiz/VwGH/VfGH): § 227 (7/0/0), § 228 (1/0/0), § 228a (0/0/0), § 229 (1/0/0), § 230 (1/0/0). Die Zahlen zählen Rechtssätze und Entscheidungstexte zusammen; gelesen sind die Rechtssätze. Entscheidungen des Bundesfinanzgerichts (Findok) sind nicht abgefragt.

* **OGH 12 Os 157/72:** Unmittelbar zu erstatten sind die Auslagen nach § 227 Abs 1; die Kosten nach Abs 2 sind »grundsätzlich nur bei der Bestimmung des Pauschalkostenbeitrages zu berücksichtigen«. Der Beschluss über die Kosten nach Abs 1 »ist nicht in das Urteil aufzunehmen«.
* **OGH 9 Os 25/70:** § 227 »ergänzt § 381 StPO«; der Ausspruch über die Kostenpflicht im Urteil stützt sich allein auf § 389 StPO.
* **OGH 13 Os 128/75:** Die hinterzogenen Abgaben selbst werden nicht im Strafverfahren zugesprochen.
* **OLG Linz 8 Bs 184/12h:** Kosten der Finanzprokuratur werden nur ersetzt, wenn sie »im Zuge eines tatsächlichen formellen Einschreitens als Rechtsvertreterin des Privatbeteiligten aufgelaufen sind«.
* **OGH 11 Os 101/88:** Eine Verurteilung der Finanzstrafbehörde zu Kosten verstößt gegen § 228.
* **OGH 10 Os 49/83:** Weil nur der aus dem Erlös aufgewendete Betrag eingefordert wird, kann der Verlust des Täters »letztlich den effektiven Wert der verfallenen Gegenstände nicht übersteigen«.
* **OGH 8 Ob 544/92:** Die Einforderung des Wertersatzes ist »nicht ein Vorgang im Strafverfahren«, sondern wird im Verwaltungsweg bekämpft.

**Materialien** (Auslegungshilfe): AB 16 BlgNR XXVIII. GP, Zu Z 4 und 5: Der frühere § 228a verwies auf den aufgehobenen § 393a Abs 2 StPO und ging ‚ins Leere‘. Künftig sollen ‚sowohl im Falle der Einstellung des Ermittlungsverfahrens wegen eines Finanzvergehens durch die Staatsanwaltschaft als auch bei einer nicht verurteilenden Beendigung des gerichtlichen Finanzstrafverfahrens Ansprüche auf den Beitrag zu den Kosten der Verteidigung‘ bestehen. ErläutRV 2007 BlgNR XXIV. GP, Zu Z 67: Die Beschwerde gegen den Beschluss nach § 229 Abs 1 folgt aus §§ 87 und 88 StPO und wurde deshalb gestrichen.

## Befunde

* **Wer nur wegen Unzuständigkeit freigesprochen wird, bekommt seit 2024 denselben Beitrag wie jeder Freigesprochene** (`unzustaendigkeit_wie_freispruch`), obwohl die Finanzstrafbehörde ihn noch bestrafen kann. Bis 2022 war es nur ein Teil davon.
* **Für 2023 fehlt eine Regel** (`beitrag_ohne_regel_2023`): § 393a Abs 2 StPO war mit Ablauf des 31. Dezember 2022 aufgehoben (`NOR40164035`), und § 265 Abs 6 lässt für dieses Jahr die alte Fassung gelten, die auf ihn verweist.
* **Vom Verurteilten wird als Wertersatz nie mehr eingefordert, als der Verkauf gebracht hat** (`wertersatz_hoechstens_erloes`).
* **Wer einen Teil der Ersatzfreiheitsstrafe verbüßt hat, schuldet nur noch den Rest der Geldstrafe** (`verbuesste_tage_tilgen`).

## Auslegung

* **Einstellung durch das Oberlandesgericht wegen Unzuständigkeit (§ 210):** § 228a Abs 2 nennt sie nicht, § 393a Abs 1 StPO nennt die Einstellung nach § 215 Abs 2 StPO. Lesart 1: Anspruch wie dort; dafür sprechen die Materialien (jede nicht verurteilende Beendigung). Lesart 2: Die Aufzählung ist abschließend. `offen`.
* **Einstellung vor 2024 durch die Staatsanwaltschaft:** Das alte Recht gab dafür keinen Beitrag (§ 196a StPO gibt es erst seit 2024): `nichtGeregelt`.
* **Freispruch wegen Unzuständigkeit im Jahr 2023:** Lesart 1: Der Verweis geht ins Leere, es gibt nichts. Lesart 2: Voller Beitrag nach § 393a Abs 1 StPO, weil auch das ein Freispruch ist. `offen`. Im Modell zählt der Tag der Rechtskraft; Gegenlesart: der Tag der Entscheidung über den Beitrag.
* **Wer verkauft (§ 229 Abs 2 und 3):** Nach Abs 2 die Finanzstrafbehörde, nach Abs 3 bei anerkannten Rechten Dritter „das Gericht“. Lesart 1: Abs 3 geht als besondere Regel vor. Lesart 2: Auch dann führt die Behörde den Verkauf für das Gericht durch. Am eingeforderten Betrag ändert das nichts.
* **Rundung (§ 230 Abs 1):** Das Gesetz sagt nichts; das Modell rundet auf ganze Cent und ganze Stunden zugunsten des Verurteilten ab.

## Zeitlicher Bereich

* §§ 227 bis 230 in dieser Gestalt: § 227 seit 2021 (Bundesfinanzverwaltung statt Finanzstrafbehörden und Zollämter), § 228 und § 229 seit 12. Jänner 2013, § 230 seit 1976. Ohne Datum gerechnet sind §§ 227, 229 und 230; für frühere Fassungen dieser Paragraphen seit 1976 ergibt sich dasselbe.
* `beitragsregel` gilt für Entscheidungen seit 1986.

## Nicht modelliert

* § 228: Die Antwort ist immer dieselbe, die Finanzstrafbehörde zahlt keine Kosten.
* Höhe und Ausschluss des Beitrags zu den Verteidigungskosten (`StPO.BeitragKostenVerteidigung`, `StPO.BeitragKostenAngeklagter`), der Zahlungsaufschub (`StPO.ZahlungsaufschubGeldstrafe`), der Schutz des notdürftigen Unterhalts bei der Eintreibung (§ 12 des Gerichtlichen Einbringungsgesetzes).
* Gemeinnützige Leistungen statt der Ersatzfreiheitsstrafe.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 227 bis 230, 265 Abs 6 FinStrG (Kosten der Finanzstrafbehörde, Beitrag zu den Verteidigungskosten, Wertersatz für nicht zustande gebrachte Gegenstände, Verwertungserlös, Zahlung nach Haftantritt), OGH 12 Os 157/72, 10 Os 49/83, OLG Linz 8 Bs 184/12h | `unzustaendigkeit_wie_freispruch`, `beitrag_ohne_regel_2023`, `wertersatz_hoechstens_erloes`, `verbuesste_tage_tilgen`

namespace AustrianLawLean.FinStrG.GerichtKostenVollzug

open AustrianLawLean.Grundlagen (Datum)

/-! ## Kosten der Finanzverwaltung (§ 227) -/

/-- Aufwand der Finanzverwaltung in einem gerichtlichen Finanzstrafverfahren. -/
inductive Aufwand where
  /-- Barauslagen der Finanzstrafbehörde als Privatbeteiligte oder Anklägerin. -/
  | barauslagen
  /-- Finanzprokuratur. `eingeschritten`: Sie ist tatsächlich und förmlich als Vertreterin eingeschritten. -/
  | finanzprokuratur (eingeschritten : Bool)
  /-- Anderer eigener Aufwand in dieser Rolle, etwa die Arbeitszeit der Beamten. -/
  | eigenerAufwand
  /-- Kosten im Dienst der Strafjustiz, etwa für Ermittlungen. `besonders`: Sie fallen unter § 381 Abs 1 Z 3, 4 oder 5 StPO. -/
  | strafjustiz (besonders : Bool)
  deriving DecidableEq, Repr

/-- Wie der Aufwand dem Verurteilten verrechnet wird. -/
inductive Verrechnung where
  /-- Eigener Betrag neben dem Pauschalkostenbeitrag. -/
  | gesondert
  /-- Nur bei der Höhe des Pauschalkostenbeitrags berücksichtigt. -/
  | imPauschalbeitrag
  | nicht
  deriving DecidableEq, Repr

/-- § 227 Abs 1 bis 3. -/
def verrechnung : Aufwand → Verrechnung
  | .barauslagen | .finanzprokuratur true | .strafjustiz true => .gesondert
  | .strafjustiz false => .imPauschalbeitrag
  | .finanzprokuratur false | .eigenerAufwand => .nicht

/-- Ausgewiesen (alle Fälle). -/
theorem finstrg_verrechnung_faelle :
    verrechnung .barauslagen = .gesondert ∧ verrechnung (.finanzprokuratur true) = .gesondert ∧ verrechnung (.finanzprokuratur false) = .nicht ∧ verrechnung .eigenerAufwand = .nicht ∧ verrechnung (.strafjustiz true) = .gesondert ∧ verrechnung (.strafjustiz false) = .imPauschalbeitrag := by
  decide

/-! ## Beitrag zu den Kosten der Verteidigung (§ 228a) -/

/-- Wie das gerichtliche Verfahren wegen des Finanzvergehens endet. -/
inductive Ende where
  /-- Einstellung durch die Staatsanwaltschaft, auch nach § 202. -/
  | einstellungStaatsanwaltschaft
  /-- Einstellung durch das Oberlandesgericht im Einspruchsverfahren (§ 210). -/
  | einstellungOberlandesgericht
  /-- Das Landesgericht verneint seine Zuständigkeit (§ 212). -/
  | beschluss
  /-- Freispruch wegen Unzuständigkeit (§ 214). -/
  | freispruchWegenUnzustaendigkeit
  /-- Freispruch aus einem anderen Grund. -/
  | freispruch
  /-- Aufhebung des Urteils wegen neuer Tatsachen (§ 221). -/
  | aufhebung
  | schuldspruch
  deriving DecidableEq, Repr

/-- Welche Regel den Beitrag bestimmt. -/
inductive Regel where
  /-- § 196a StPO. -/
  | ermittlungsverfahren
  /-- § 393a StPO, voller Beitrag. -/
  | hauptverfahren
  /-- Ein angemessener Teil davon (§ 393a Abs 2 StPO in der Fassung bis 2022). -/
  | teilbetrag
  /-- Das Gesetz gibt keinen Beitrag. -/
  | nichtGeregelt
  | offen
  deriving DecidableEq, Repr

/-- § 228a mit § 265 Abs 6. `rechtskraft`: Tag, an dem die Entscheidung rechtskräftig wurde. `none`: vor 1986. -/
def beitragsregel (rechtskraft : Datum) (e : Ende) : Option Regel :=
  if !Geltung.seit .verwertungsverbot1986 rechtskraft then none
  else some <| if Datum.lt rechtskraft ⟨2024, 1, 1⟩ then (match e with
      | .freispruch => .hauptverfahren
      | .freispruchWegenUnzustaendigkeit => if Datum.lt rechtskraft ⟨2023, 1, 1⟩ then .teilbetrag else .offen
      | _ => .nichtGeregelt)
    else match e with
      | .einstellungStaatsanwaltschaft => .ermittlungsverfahren
      | .beschluss | .freispruchWegenUnzustaendigkeit | .freispruch | .aufhebung => .hauptverfahren
      | .einstellungOberlandesgericht => .offen
      | .schuldspruch => .nichtGeregelt

/-- Beispiele zu jedem Ende nach heutigem und altem Recht. -/
theorem finstrg_beitragsregel_beispiele :
    let h := beitragsregel ⟨2026, 12, 24⟩
    let a := beitragsregel ⟨2020, 6, 5⟩
    h .einstellungStaatsanwaltschaft = some .ermittlungsverfahren ∧ h .einstellungOberlandesgericht = some .offen ∧ h .beschluss = some .hauptverfahren ∧ h .aufhebung = some .hauptverfahren ∧ h .freispruch = some .hauptverfahren ∧ h .schuldspruch = some .nichtGeregelt ∧
    a .einstellungStaatsanwaltschaft = some .nichtGeregelt ∧ a .einstellungOberlandesgericht = some .nichtGeregelt ∧ a .beschluss = some .nichtGeregelt ∧ a .aufhebung = some .nichtGeregelt ∧ a .freispruch = some .hauptverfahren ∧ a .schuldspruch = some .nichtGeregelt ∧
    beitragsregel ⟨1986, 1, 1⟩ .freispruchWegenUnzustaendigkeit = some .teilbetrag ∧ beitragsregel ⟨1985, 12, 31⟩ .freispruchWegenUnzustaendigkeit = none := by
  decide

/-- **Befund** mit Grenztag 1. Jänner 2024: Der Freispruch wegen Unzuständigkeit steht seither jedem anderen gleich. -/
theorem unzustaendigkeit_wie_freispruch :
    beitragsregel ⟨2024, 1, 1⟩ .freispruchWegenUnzustaendigkeit = beitragsregel ⟨2024, 1, 1⟩ .freispruch ∧ beitragsregel ⟨2022, 12, 31⟩ .freispruchWegenUnzustaendigkeit = some .teilbetrag ∧ beitragsregel ⟨2022, 12, 31⟩ .freispruch = some .hauptverfahren := by
  decide

/-- **Befund:** erster und letzter Tag ohne Regel. -/
theorem beitrag_ohne_regel_2023 : beitragsregel ⟨2023, 1, 1⟩ .freispruchWegenUnzustaendigkeit = some .offen ∧ beitragsregel ⟨2023, 12, 31⟩ .freispruchWegenUnzustaendigkeit = some .offen := by
  decide

/-- § 265 Abs 6 Satz 3 und 4: Was nach einem neuerlichen Antrag noch zu zahlen ist (Cent). -/
def nochZuZahlen (neuerBeitrag schonZugesprochen : Nat) : Nat := neuerBeitrag - schonZugesprochen

/-- Zugesprochen waren 2 000 Euro, nach dem neuen Antrag stehen 5 000 Euro zu: noch 3 000 Euro. War es schon mehr, ist nichts mehr zu zahlen. -/
theorem noch_zu_zahlen_beispiele : nochZuZahlen 500000 200000 = 300000 ∧ nochZuZahlen 200000 500000 = 0 := by
  decide

/-! ## Verfallene Gegenstände (§ 229) -/

/-- Ein verfallener Gegenstand, wenn neben dem Verfall Wertersatz ausgesprochen wurde, weil der Vollzug ungewiss war. -/
structure Gegenstand where
  /-- Auf ihn entfallender Wertersatz in Cent. -/
  wertersatz : Nat
  /-- Er ist in amtlichem Gewahrsam. -/
  zustandeGebracht : Bool
  deriving DecidableEq, Repr

/-- Was vom Verurteilten eingefordert wird. -/
inductive Einforderung where
  | nichts
  /-- Der ganze ausgesprochene Wertersatz. -/
  | ganz (cent : Nat)
  /-- Ein Teil, den das Gericht zuerst mit Beschluss bestimmt; eingefordert wird nach dessen Rechtskraft. -/
  | teilNachBeschluss (cent : Nat)
  deriving DecidableEq, Repr

/-- § 229 Abs 1 Satz 2 bis 4. -/
def einforderung (gs : List Gegenstand) : Einforderung :=
  let fehlend := gs.filter fun g => !g.zustandeGebracht
  if fehlend.isEmpty then .nichts
  else if fehlend.length = gs.length then .ganz (fehlend.map (·.wertersatz)).sum
  else .teilNachBeschluss (fehlend.map (·.wertersatz)).sum

/-- Zwei Gegenstände, 8 000 und 3 000 Euro. -/
theorem finstrg_einforderung_beispiele :
    einforderung [⟨800000, true⟩, ⟨300000, true⟩] = .nichts ∧ einforderung [⟨800000, false⟩, ⟨300000, false⟩] = .ganz 1100000 ∧ einforderung [⟨800000, true⟩, ⟨300000, false⟩] = .teilNachBeschluss 300000 := by
  decide

/-- § 229 Abs 3 und 4 mit § 215 Abs 2: Wertersatz in Cent, der nach dem Verkauf eingefordert wird. `raenge`: anerkannte Forderungen, nach Rang geordnet. Die Verteilung ist dieselbe wie nach § 171 Abs 4. -/
def nachVerwertung (wertersatz erloes : Nat) (raenge : List (List Nat)) : Nat := GerichtUrteil.einzufordern wertersatz (Geldstrafenvollzug.wertersatzNachVerwertung erloes raenge)

/-- **Satz (OGH 10 Os 49/83):** Mehr als der Erlös wird nie eingefordert. -/
theorem wertersatz_hoechstens_erloes (w e : Nat) (r : List (List Nat)) : nachVerwertung w e r ≤ e := by
  have := Geldstrafenvollzug.verteilung_hoechstens_erloes r e
  unfold nachVerwertung GerichtUrteil.einzufordern
  omega

/-- Auto, Bank mit 9 000 Euro im ersten Rang, Werkstätte mit 2 000 Euro im zweiten: Erlös 10 000, 15 000 und 6 000 Euro. -/
theorem finstrg_nach_verwertung_beispiele :
    nachVerwertung 1100000 1000000 [[900000], [200000]] = 1000000 ∧ nachVerwertung 1100000 1500000 [[900000], [200000]] = 1100000 ∧ nachVerwertung 1100000 600000 [[900000], [200000]] = 600000 ∧ Geldstrafenvollzug.befriedigung 1000000 [[900000], [200000]] = [[900000], [100000]] := by
  decide

/-- Wie sich jemand gegen die Verteilung des Erlöses wehrt. -/
inductive Weg where
  /-- Beschwerde an das Oberlandesgericht, 14 Tage (`GerichtUrteil.beschwerdeBis`). -/
  | beschwerde
  | zivilrechtsweg
  deriving DecidableEq, Repr

/-- § 229 Abs 4 Satz 3 und 4. `beteiligt`: Er war am Verfahren beteiligt. -/
def gegenVerteilung (beteiligt : Bool) : Weg := if beteiligt then .beschwerde else .zivilrechtsweg

/-- Ausgewiesen (beide Fälle). -/
theorem gegen_verteilung_faelle : gegenVerteilung true = .beschwerde ∧ gegenVerteilung false = .zivilrechtsweg := ⟨rfl, rfl⟩

/-! ## Zahlung nach Antritt der Ersatzfreiheitsstrafe (§ 230) -/

/-- § 230 Abs 1 Satz 2: Was von Geldstrafe oder Wertersatz (Cent) noch zu zahlen ist. `tage`: festgesetzte Ersatzfreiheitsstrafe; `verbuesst`: davon verbüßte Stunden; `bezahlt`: schon gezahlte Cent. -/
def aushaftend (strafe tage verbuesst bezahlt : Nat) : Nat := strafe * (24 * tage - verbuesst) / (24 * tage) - bezahlt

/-- § 230 Abs 1 Satz 3: Stunden der Ersatzfreiheitsstrafe, die für den geschuldeten Rest noch zu vollziehen sind. -/
def nochZuVerbuessen (strafe tage rest : Nat) : Nat := 24 * tage * rest / strafe

/-- **Befund:** 60 000 Euro oder 60 Tage. Nach 20 Tagen (480 Stunden) sind noch 40 000 Euro offen; werden davon 30 000 gezahlt, bleiben 10 Tage. Nach allen 60 Tagen ist nichts mehr offen, ohne Haft alles. -/
theorem verbuesste_tage_tilgen :
    aushaftend 6000000 60 480 0 = 4000000 ∧ aushaftend 6000000 60 480 3000000 = 1000000 ∧ nochZuVerbuessen 6000000 60 1000000 = 240 ∧ aushaftend 6000000 60 1440 0 = 0 ∧ aushaftend 6000000 60 0 0 = 6000000 := by
  decide

/-- **Satz:** Je mehr verbüßt ist, desto weniger ist zu zahlen. -/
theorem mehr_haft_weniger_schuld (s t v v' b : Nat) (h : v ≤ v') : aushaftend s t v' b ≤ aushaftend s t v b := by
  unfold aushaftend
  have h1 : s * (24 * t - v') ≤ s * (24 * t - v) := Nat.mul_le_mul_left s (by omega)
  have h2 := Nat.div_le_div_right (c := 24 * t) h1
  omega

/-- **Satz:** Wer den ganzen aushaftenden Rest zahlt, muss keine weitere Stunde verbüßen. -/
theorem rest_bezahlt_keine_haft (s t v b z : Nat) (h : aushaftend s t v b ≤ z) : nochZuVerbuessen s t (aushaftend s t v b - z) = 0 := by
  have : aushaftend s t v b - z = 0 := by omega
  simp [nochZuVerbuessen, this]

end AustrianLawLean.FinStrG.GerichtKostenVollzug
