import AustrianLawLean.JGG.Geltung
import AustrianLawLean.StGB.Strafbemessung
import AustrianLawLean.StGB.BedingteNachsicht
import AustrianLawLean.ZPO.Prozessfaehigkeit
import AustrianLawLean.JGG.Strafmuendigkeit

/-!
# Strafdrohungen und Rechtsfolgen für Jugendliche und junge Erwachsene (§§ 5, 19 JGG 1988)

Fassung: RIS, geltende Fassung am 23. Dezember 2026, CC BY 4.0, JGG 1988 (Gesetzesnummer `10002825`): § 5 (`NOR40250209`), § 19 (`NOR40261199`).

Frühere Fassungen zum Vergleich: § 5 (`NOR40093021`, bis 31. Dezember 2015), § 19 (`NOR40254235`, bis 17. April 2024).

Zitate:
* **§ 5 JGG 1988** (`NOR40250209`):
  * § 5 Satz 1: „Für die Ahndung von Jugendstraftaten gelten die allgemeinen Strafgesetze, soweit im folgenden nichts anderes bestimmt ist:“
  * § 5 Z 1: „Die Anwendung des Jugendstrafrechts hat vor allem den Zweck, den Täter von strafbaren Handlungen abzuhalten.“
  * § 5 Z 2 Satz 1: „An die Stelle der Androhung einer lebenslangen Freiheitsstrafe und der Androhung einer Freiheitsstrafe von zehn bis zu zwanzig Jahren oder lebenslanger Freiheitsstrafe tritt,“
  * § 5 Z 2 lit a: „wenn ein Jugendlicher die Tat nach Vollendung des sechzehnten Lebensjahres begangen hat, die Androhung einer Freiheitsstrafe von einem bis zu fünfzehn Jahren,“
  * § 5 Z 2 lit b: „sonst die Androhung einer Freiheitsstrafe von einem bis zu zehn Jahren.“
  * § 5 Z 3: „An die Stelle der Androhung einer Freiheitsstrafe von zehn bis zu zwanzig Jahren tritt die Androhung einer Freiheitsstrafe von sechs Monaten bis zu zehn Jahren.“
  * § 5 Z 4: „Das Höchstmaß aller sonst angedrohten zeitlichen Freiheitsstrafen wird auf die Hälfte herabgesetzt; ein Mindestmaß entfällt.“
  * § 5 Z 5: „Das nach Tagessätzen bestimmte Höchstmaß von Geldstrafen wird auf die Hälfte herabgesetzt.“
  * § 5 Z 6: „Geldstrafen, deren Bemessung sich nach der Höhe eines Wertes, Nutzens oder Schadens richtet, einschließlich Verfallsersatz- und Wertersatzstrafen, sind nur zu verhängen, soweit sie das Fortkommen des Beschuldigten nicht gefährden.“
  * § 5 Z 6a: „Von der Entscheidung, dass ein Geldbetrag gemäß § 20 Abs. 3 StGB für verfallen zu erklären ist, kann ganz oder zum Teil abgesehen werden, soweit dies den Täter unbillig hart träfe.“
  * § 5 Z 6b: „Anlass einer strafrechtlichen Unterbringung nach § 21 StGB kann nur eine Tat sein, für die nach den allgemeinen Strafgesetzen lebenslange Freiheitsstrafe oder eine Freiheitsstrafe im Höchstmaß von mindestens zehn Jahren angedroht ist.“
  * § 5 Z 7: „Für die Einteilung der strafbaren Handlungen nach § 17 StGB und die Anwendung des § 191 StPO ist nicht von den durch die Z 4 geänderten Strafdrohungen auszugehen.“
  * § 5 Z 8: „Die §§ 37 Abs. 2 und 41 Abs. 2 StGB gelten nicht für Jugendstraftaten.“
  * § 5 Z 9: „Die §§ 43 und 43a StGB können auch angewendet werden, wenn auf eine Freiheitsstrafe von mehr als zwei bzw. drei Jahren erkannt wird oder zu erkennen wäre.“
  * § 5 Z 10: „In gesetzlichen Bestimmungen vorgesehene Rechtsfolgen treten nicht ein.“
  * § 5 Z 11: „Sind Werte oder Schadensbeträge einer Jugendstraftat mit jenen einer Straftat, die nach Vollendung des achtzehnten Lebensjahres begangen wurde, zusammenzurechnen (§ 29 StGB), so richten sich die Strafdrohungen nach den Z 2 bis 5; begründet jedoch allein die Summe der Werte oder Schadensbeträge der nach dem genannten Zeitpunkt begangenen Straftaten eine höhere Strafdrohung, so ist diese maßgeblich.“
  * § 5 Z 12: „Eine Freiheitsstrafe oder freiheitsentziehende Maßnahme darf über einen Jugendlichen nur verhängt werden, wenn der Angeklagte während der Hauptverhandlung durch einen Verteidiger vertreten war (§ 39 Abs. 1 Z 4).“
* **§ 19 JGG 1988** (`NOR40261199`):
  * § 19 Abs 1 Satz 1: „Gegen eine Person, die zur Zeit der Tat das einundzwanzigste Lebensjahr noch nicht vollendet hat, darf auf keine strengere als eine Freiheitsstrafe von fünfzehn Jahren erkannt werden.“
  * § 19 Abs 1 Satz 2: „Das Mindestmaß aller angedrohten zeitlichen Freiheitsstrafen richtet sich nach jenem bei Jugendlichen (§ 5 Z 2 lit. a, 3 und 4).“
  * § 19 Abs 2: „§ 5 Z 1, 6a, 6b und 9, die §§ 7, 8 Abs. 1, 3 und 4, die §§ 12, 13, 14 (soweit er auf §§ 12 und 13 verweist), 15, 16, 17, 17a, 17c und 18 gelten in allen Fällen, in denen die Tat vor Vollendung des einundzwanzigsten Lebensjahres begangen wurde, entsprechend.“
  * § 19 Abs 3: „Sind Werte oder Schadensbeträge einer Straftat, die vor Vollendung des einundzwanzigsten Lebensjahres begangen wurde, mit jenen einer Straftat, die nach diesem Zeitpunkt begangen wurde, zusammenzurechnen (§ 29 StGB), so richten sich die Strafdrohungen nach § 19 Abs. 1; begründet jedoch allein die Summe der Werte oder Schadensbeträge der nach dem genannten Zeitpunkt begangenen Straftaten eine höhere Strafdrohung, so ist diese maßgeblich.“
  * § 19 Abs 4 Satz 1: „Abweichend von Abs. 1 bleibt es bei den Strafandrohungen der allgemeinen Strafgesetze, wenn der Täter eine der folgenden Taten begangen hat und diese mit Freiheitsstrafe im Höchstmaß von mindestens fünf Jahren bedroht ist, wobei auf keine strengere Freiheitsstrafe als von zwanzig Jahren erkannt werden darf:“
  * § 19 Abs 4 Z 1: „eine strafbare Handlung gegen Leib und Leben,“
  * § 19 Abs 4 Z 2: „eine strafbare Handlung gegen die sexuelle Integrität und Selbstbestimmung,“
  * § 19 Abs 4 Z 3: „eine strafbare Handlung nach dem fünfundzwanzigsten Abschnitt des Besonderen Teils des Strafgesetzbuches,“
  * § 19 Abs 4 Z 4: „eine strafbare Handlung als Mitglied einer kriminellen Vereinigung oder“
  * § 19 Abs 4 Z 5: „das Anführen einer und die Beteiligung an einer terroristischen Vereinigung (§ 278b StGB).“

Quelle: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

* **OGH RS0134129** (12Os140/21m, 11Os90/22b): Raub in der Begehungsform »Gewalt gegen eine Person« ist eine strafbare Handlung gegen Leib und Leben im Sinn des § 19 Abs 4 Z 1; § 19 Abs 1 kommt nicht zum Tragen. Die Drohungsform deckt der Rechtssatz nicht; anders, ohne § 19 Abs 4 zu erwähnen, 15 Os 122/21m (Raub mit Gewalt und Drohung nach § 19 Abs 1).

* **OGH RS0102161**: Die durch § 5 Z 2 bis 4 geänderten Strafdrohungen bleiben nur für die in Z 7 genannten Vorschriften außer Betracht; sonst, auch für Verfahrensschwellen, ist von ihnen auszugehen, nicht aber für die Zuständigkeit.
* **OGH RS0086955**, **OGH RS0086946**: § 5 Z 9 hebt nur die Obergrenzen der §§ 43 und 43a StGB auf; die Mindestgrenzen des § 43a bleiben.
* **OGH RS0134432** (12Os52/23y): Suchtgifthandel nach § 28a Abs 1 fünfter Fall, Abs 4 Z 3 SMG ist eine strafbare Handlung gegen Leib und Leben im Sinn des § 19 Abs 4 Z 1.
* OGH 12 Os 107/19f, 12 Os 23/25m: Beim Günstigkeitsvergleich nach § 61 StGB werden die Rechtslagen nicht gemischt. 12 Os 107/19f wendet § 19 Abs 1 (Fassung vor BGBl I 105/2019) als günstigeres Urteilszeitrecht auf Taten ab 1991 an. In 12 Os 23/23h war das Tatzeitrecht günstiger; deshalb war insgesamt Tatzeitrecht anzuwenden (§ 36 StGB in der Fassung BGBl I 2001/19 statt § 19 Abs 1).

## Spannungen

* Halbiert § 5 Z 4 oder Z 5 eine ungerade Zahl (Monate oder Tagessätze), so sagt das Gesetz nicht, wie gerundet wird. Die Funktionen liefern beide Lesarten (`Spanne`).
* § 19 Abs 4 nennt die „Strafandrohungen der allgemeinen Strafgesetze“. Das Modell lässt das Mindestmaß der allgemeinen Strafdrohung stehen und deckelt nur das Höchstmaß mit 20 Jahren.
* § 5 Z 11 und § 19 Abs 3 sagen nicht, gegenüber welcher Strafdrohung die Summe der späteren Taten „höher“ sein muss. Das Modell vergleicht mit der nach Z 2 bis 5 (Abs 1) geänderten Drohung der Gesamtsumme.

## Annahmen

* `alterBeiTat` ist in vollendeten Jahren nach `JGG.Geltung.alterJGG` anzugeben.
* Die Strafrahmen von `StGB.Bausteine` mit `lebenslang` stehen auch für ‚zehn bis zwanzig Jahre oder lebenslang‘ (dort `vonMonaten := 120`). Der Satz `jggStrafdrohung_nie_strenger` setzt bei lebenslanger Drohung ein allgemeines Mindestmaß von mindestens 12 Monaten voraus.
* Jede Funktion nennt den Tag, ab dem sie antwortet (`none` davor: die frühere Fassung ist nicht gelesen oder anders). Für die geänderten Strafbestimmungen zählt das Urteil erster Instanz (Art 4 Abs 2 BGBl I 19/2001, Art 6 BGBl I 93/2007, Art 7 BGBl I 109/2007). § 19 Abs 1 wird nur für Taten ab 1. Jänner 2016 gerechnet, weil der Günstigkeitsvergleich nach § 61 StGB (ohne Mischung der Rechtsschichten) nicht modelliert ist; `none` heißt hier ‚nicht modelliert‘, kein Rückwirkungsverbot. Für § 19 Abs 4 zählt der Tattag ab 1. Jänner 2020 (§ 61 StGB: Abs 4 ist nie günstiger).

## Nicht modelliert

* Welche Tat eine strafbare Handlung gegen Leib und Leben, gegen die sexuelle Integrität oder eine der übrigen Gruppen des § 19 Abs 4 ist: Eingabe `Wertung`.
* Die Günstigkeit im Einzelfall (§ 61 StGB) über den Tattag hinaus.
* Welche Rechtsfolgen § 5 Z 10 im Einzelnen erfasst.
* Das Zusammentreffen nach § 28 StGB mit Taten nach dem 18. (heute nach § 19 Abs 3 dem 21.) Geburtstag außerhalb der Zusammenrechnung von Werten und Schäden: § 5 Z 11 und § 19 Abs 3 regeln nur die Zusammenrechnung. Die ältere Rechtsprechung RS0086935 (Altersgrenze 19) nahm die §§ 5 Z 2 bis 4 und 28 aus, wenn nach dem stärkeren späteren Delikt zu bemessen war.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 5, 19 JGG 1988, OGH RS0102161, RS0086955, RS0086946, RS0134432 | `jggStrafdrohung_nie_strenger`, `jggAbs4_nie_milder`, `jggAbs4_ab_2020`, `jggZusammenrechnung_beispiel`

namespace AustrianLawLean.JGG.Strafdrohung

open Grundlagen Grundlagen.Wertung StGB.Bausteine
open AustrianLawLean.JGG.Geltung
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)

/-! ## § 5 Z 2 bis 5: geänderte Strafdrohungen für Jugendstraftaten -/

/-- Zwei Lesarten eines Ergebnisses: `unten` (mildere) und `oben` (strengere). Sind sie gleich, ist das Ergebnis eindeutig. -/
structure Spanne where
  unten : Strafrahmen
  oben : Strafrahmen
  deriving DecidableEq, Repr

/-- Eine eindeutige Spanne. -/
def Spanne.fest (r : Strafrahmen) : Spanne := ⟨r, r⟩

/-- Vergleichszahl für das Höchstmaß: keine Freiheitsstrafe 0, zeitlich die Monate, lebenslang darüber. -/
def hoechstZahl : Option Obergrenze → Nat
  | none => 0
  | some (.monate n) => n
  | some .lebenslang => 100000

/-- § 5 Z 4 und 5: Hälfte einer Zahl, abgerundet oder aufgerundet (bei ungerader Zahl zwei Lesarten). -/
def haelfte (auf : Bool) (n : Nat) : Nat := if auf then (n + 1) / 2 else n / 2

/-- § 5 Z 2 bis 5: die für eine Jugendstraftat geänderte Drohung, in einer der beiden Rundungen. `alter` ist das Alter zur Tat.
    Z 2 (lebenslang, auch zehn bis zwanzig Jahre oder lebenslang): 1 bis 15 Jahre nach dem 16. Geburtstag, sonst 1 bis 10 Jahre.
    Z 3 (genau zehn bis zwanzig Jahre): 6 Monate bis 10 Jahre. Z 4: sonst halbes Höchstmaß, kein Mindestmaß. Z 5: halbe Tagessätze. -/
def aenderung5 (auf : Bool) (alter : Nat) (r : Strafrahmen) : Strafrahmen :=
  let ts := r.geldstrafeBisTagessaetze.map (haelfte auf)
  let tn := r.geldstrafeNebenTagessaetze.map (haelfte auf)
  match r.freiheitsstrafeBis with
  | some .lebenslang => ⟨12, some (.monate (if 16 ≤ alter then 180 else 120)), ts, tn⟩
  | some (.monate b) =>
    if r.vonMonaten = 120 ∧ b = 240 then ⟨6, some (.monate 120), ts, tn⟩
    else ⟨0, some (.monate (haelfte auf b)), ts, tn⟩
  | none => ⟨0, none, ts, tn⟩

/-- Ergebnis für eine Person, deren Strafdrohung nach § 5 gefragt wird. -/
inductive Jugenddrohung where
  /-- § 4 Abs 1: Unmündige sind nicht strafbar; es gibt keine Strafdrohung für sie. -/
  | nichtStrafbar
  | drohung (s : Spanne)
  deriving DecidableEq, Repr

/-- § 5 Satz 1 und Z 2 bis 5: Strafdrohung nach dem Alter zur Tat. Unter 14 nicht strafbar (§ 4 Abs 1, Altersgruppe wie in `Strafmuendigkeit`); Jugendliche (bis 30. Juni 2001 bis 18 Jahre, seither bis 17, § 1 Z 2) die geänderte Drohung; Ältere die allgemeine (18 bis 20 heute siehe `drohung19`). Maßgebend ist für geänderte Strafbestimmungen das Urteil erster Instanz (`urteil`; Art 4 Abs 2 BGBl I 19/2001, Art 6 BGBl I 93/2007, Art 7 BGBl I 109/2007); der Günstigkeitsvergleich nach § 61 StGB wird nicht gerechnet. `none`: Urteil vor dem 1. Jänner 1989 (Z 2 bis 5 sind seit der Stammfassung gleichlautend).
    @key p5/t1/satz1, p5/z2/satz1, p5/z2/lita, p5/z2/litb, p5/z3, p5/z4, p5/z5 -/
def jugendDrohung (alter : Nat) (urteil : Datum) (r : Strafrahmen) : Option Jugenddrohung :=
  if !gilt .stammfassung urteil then none
  else some (if Strafmuendigkeit.altersgruppe alter = .unmuendig then .nichtStrafbar
    else if istJugendlichAm urteil alter then .drohung ⟨aenderung5 false alter r, aenderung5 true alter r⟩
    else .drohung (.fest r))

/-- **Satz (§ 5 Z 2 bis 4):** Die geänderte Drohung ist nie strenger als die allgemeine, weder im Mindestmaß noch im Höchstmaß. Bei lebenslanger Drohung vorausgesetzt: allgemeines Mindestmaß mindestens zwölf Monate. -/
theorem jggStrafdrohung_nie_strenger (auf : Bool) (alter : Nat) (r : Strafrahmen)
    (h : r.freiheitsstrafeBis = some .lebenslang → 12 ≤ r.vonMonaten) :
    (aenderung5 auf alter r).vonMonaten ≤ r.vonMonaten ∧
    hoechstZahl (aenderung5 auf alter r).freiheitsstrafeBis ≤ hoechstZahl r.freiheitsstrafeBis := by
  unfold aenderung5
  split
  · rename_i hl
    have := h hl
    constructor
    · simpa using this
    · rw [hl]; simp only [hoechstZahl]; split <;> omega
  · rename_i b hb
    split
    · rename_i hz
      rw [hb]; simp only [hoechstZahl]; omega
    · rw [hb]; simp only [hoechstZahl, haelfte]; split <;> omega
  · rename_i hn
    rw [hn]; simp [hoechstZahl]

/-- **Beispiele (§ 5 Z 2 bis 5):** Lebenslang: 1 bis 15 Jahre ab 16, 1 bis 10 darunter; zehn bis zwanzig Jahre: 6 Monate bis 10 Jahre; ein bis zehn Jahre: bis 5 Jahre ohne Mindestmaß; 360 Tagessätze: 180; 25 Monate: 12 oder 13; mit 13 nicht strafbar; mit 18 bis 30. Juni 2001 noch jugendlich. -/
theorem jggStrafdrohung_beispiele :
    jugendDrohung 16 ⟨2024, 1, 1⟩ Strafrahmen.zehnBisZwanzigOderLebenslang = some (.drohung (.fest (Strafrahmen.vonBis 12 180))) ∧
    jugendDrohung 15 ⟨2024, 1, 1⟩ Strafrahmen.zehnBisZwanzigOderLebenslang = some (.drohung (.fest (Strafrahmen.vonBis 12 120))) ∧
    jugendDrohung 17 ⟨2024, 1, 1⟩ (Strafrahmen.vonBis 120 240) = some (.drohung (.fest (Strafrahmen.vonBis 6 120))) ∧
    jugendDrohung 17 ⟨2024, 1, 1⟩ (Strafrahmen.vonBis 12 120) = some (.drohung (.fest (Strafrahmen.bis 60))) ∧
    jugendDrohung 17 ⟨2024, 1, 1⟩ (Strafrahmen.bisOderGeld 12 360) = some (.drohung (.fest (Strafrahmen.bisOderGeld 6 180))) ∧
    jugendDrohung 17 ⟨2024, 1, 1⟩ (Strafrahmen.bis 25) = some (.drohung ⟨Strafrahmen.bis 12, Strafrahmen.bis 13⟩) ∧
    jugendDrohung 18 ⟨2024, 1, 1⟩ (Strafrahmen.bis 24) = some (.drohung (.fest (Strafrahmen.bis 24))) ∧
    jugendDrohung 13 ⟨2024, 1, 1⟩ (Strafrahmen.bis 24) = some .nichtStrafbar ∧
    jugendDrohung 14 ⟨2024, 1, 1⟩ (Strafrahmen.bis 24) = some (.drohung (.fest (Strafrahmen.bis 12))) ∧
    jugendDrohung 18 ⟨2001, 6, 30⟩ (Strafrahmen.bis 24) = some (.drohung (.fest (Strafrahmen.bis 12))) ∧
    jugendDrohung 18 ⟨2001, 7, 1⟩ (Strafrahmen.bis 24) = some (.drohung (.fest (Strafrahmen.bis 24))) ∧
    jugendDrohung 17 ⟨1989, 1, 1⟩ (Strafrahmen.bis 24) = some (.drohung (.fest (Strafrahmen.bis 12))) ∧
    jugendDrohung 17 ⟨1988, 12, 31⟩ (Strafrahmen.bis 24) = none := by
  decide

/-! ## § 19: junge Erwachsene -/

/-- § 19 Abs 1: höchstens 15 Jahre; Mindestmaß nach § 5 Z 2 lit a (lebenslang: 1 Jahr), Z 3 (zehn bis zwanzig Jahre: 6 Monate), Z 4 (sonst keines). Geldstrafen bleiben unverändert.
    @key p19/abs1/satz1, p19/abs1/satz2 -/
def abs1Drohung (r : Strafrahmen) : Strafrahmen :=
  match r.freiheitsstrafeBis with
  | some .lebenslang => ⟨12, some (.monate 180), r.geldstrafeBisTagessaetze, r.geldstrafeNebenTagessaetze⟩
  | some (.monate b) =>
    if r.vonMonaten = 120 ∧ b = 240 then ⟨6, some (.monate 180), r.geldstrafeBisTagessaetze, r.geldstrafeNebenTagessaetze⟩
    else ⟨0, some (.monate (min b 180)), r.geldstrafeBisTagessaetze, r.geldstrafeNebenTagessaetze⟩
  | none => r

/-- § 19 Abs 4 Satz 1: Ist die Tat mit einem Höchstmaß von mindestens fünf Jahren bedroht? -/
def abs4Schwelle (r : Strafrahmen) : Bool := decide (60 ≤ hoechstZahl r.freiheitsstrafeBis)

/-- § 19 Abs 4: die allgemeine Drohung, höchstens zwanzig Jahre. -/
def abs4Drohung (r : Strafrahmen) : Strafrahmen :=
  { r with freiheitsstrafeBis := r.freiheitsstrafeBis.map fun
      | .lebenslang => .monate 240
      | .monate b => .monate (min b 240) }

/-- § 19 Abs 4 Z 1 bis 5: Fällt die Tat in eine der fünf Gruppen? Kleene-oder.
    @key p19/abs4/z1, p19/abs4/z2, p19/abs4/z3, p19/abs4/z4, p19/abs4/z5 -/
def abs4Tat (leibUndLeben sexuelleIntegritaet abschnitt25 alsMitgliedKriminellerVereinigung terroristischeVereinigung : Wertung) : Wertung :=
  Wertung.oder leibUndLeben (Wertung.oder sexuelleIntegritaet (Wertung.oder abschnitt25 (Wertung.oder alsMitgliedKriminellerVereinigung terroristischeVereinigung)))

/-- § 19 Abs 1 und 4: Strafdrohung für eine Tat vor dem 21. Geburtstag ab dem 18. (`alter` zur Tat); ab 21 unverändert. Unter 18 siehe `jugendDrohung`. `tatArt` ist `abs4Tat`. `none`: Tat vor dem 1. Jänner 2016.
    @key p19/abs4/satz1 -/
def drohung19 (alter : Nat) (tat : Datum) (tatArt : Wertung) (r : Strafrahmen) : Option Spanne :=
  if !gilt .bgbl154_2015 tat then none
  else if 21 ≤ alter then some (.fest r)
  else if !gilt .bgbl105_2019 tat || !abs4Schwelle r then some (.fest (abs1Drohung r))
  else some (match tatArt with
    | .nein => .fest (abs1Drohung r)
    | .ja => .fest (abs4Drohung r)
    | .offen => ⟨abs1Drohung r, abs4Drohung r⟩)

/-- Die Strafdrohung nach dem Alter zur Tat: Unmündige und Jugendliche (am Tag des Urteils) nach § 5 (`jugendDrohung`), sonst § 19 nach dem Tattag (`drohung19`; `tatArt` für Abs 4), ab 21 allgemein. -/
def drohung (alter : Nat) (tat urteil : Datum) (tatArt : Wertung) (r : Strafrahmen) : Option Jugenddrohung :=
  if Strafmuendigkeit.altersgruppe alter = .unmuendig ∨ istJugendlichAm urteil alter then jugendDrohung alter urteil r
  else (drohung19 alter tat tatArt r).map .drohung

/-- **Satz (§ 19 Abs 4):** Abs 4 ist nie milder als Abs 1 (bei lebenslanger Drohung wieder mit allgemeinem Mindestmaß ab zwölf Monaten). -/
theorem jggAbs4_nie_milder (r : Strafrahmen) (h : r.freiheitsstrafeBis = some .lebenslang → 12 ≤ r.vonMonaten) :
    hoechstZahl (abs1Drohung r).freiheitsstrafeBis ≤ hoechstZahl (abs4Drohung r).freiheitsstrafeBis ∧
    (abs1Drohung r).vonMonaten ≤ (abs4Drohung r).vonMonaten := by
  cases hr : r.freiheitsstrafeBis with
  | none => simp [abs1Drohung, abs4Drohung, hr, hoechstZahl]
  | some o =>
    cases o with
    | lebenslang =>
      have := h hr
      simp only [abs1Drohung, abs4Drohung, hr, Option.map_some, hoechstZahl]
      omega
    | monate b =>
      simp only [abs1Drohung, abs4Drohung, hr, Option.map_some]
      split <;> simp only [hoechstZahl] <;> omega

/-- **Beispiele (§ 19 Abs 4):** Mit 19 und vorsätzlicher Körperverletzung mit Todesfolge (ein bis zehn Jahre, Leib und Leben): Abs 1 senkt nur das Mindestmaß, Abs 4 lässt die allgemeine Drohung; bei lebenslang oder zehn bis zwanzig Jahren wird das Höchstmaß auf 15 beziehungsweise 20 Jahre begrenzt. Ab dem 1. Jänner 2020. -/
theorem jggAbs4_ab_2020 :
    drohung19 19 ⟨2019, 12, 31⟩ .ja (Strafrahmen.vonBis 12 120) = some (.fest (Strafrahmen.bis 120)) ∧
    drohung19 19 ⟨2020, 1, 1⟩ .ja (Strafrahmen.vonBis 12 120) = some (.fest (Strafrahmen.vonBis 12 120)) ∧
    drohung19 20 ⟨2024, 1, 1⟩ .nein Strafrahmen.zehnBisZwanzigOderLebenslang = some (.fest (Strafrahmen.vonBis 12 180)) ∧
    drohung19 20 ⟨2024, 1, 1⟩ .ja Strafrahmen.zehnBisZwanzigOderLebenslang = some (.fest (Strafrahmen.vonBis 120 240)) ∧
    drohung19 20 ⟨2024, 1, 1⟩ .offen (Strafrahmen.vonBis 12 120) = some ⟨Strafrahmen.bis 120, Strafrahmen.vonBis 12 120⟩ ∧
    drohung19 21 ⟨2024, 1, 1⟩ .ja Strafrahmen.zehnBisZwanzigOderLebenslang = some (.fest Strafrahmen.zehnBisZwanzigOderLebenslang) ∧
    drohung19 19 ⟨2015, 12, 31⟩ .nein (Strafrahmen.vonBis 12 120) = none := by
  decide

/-- **Satz (§ 36 StGB):** Die von `StGB.Strafbemessung.strafdrohung36` als Eingabe geführte Abbildung für § 19 JGG ist ohne Abs 4 `abs1Drohung`: Mit 18 bis 20 ergibt sich dasselbe wie nach `drohung19`. -/
theorem jggStGB36_anschluss (alter : Nat) (r : Strafrahmen) (h : alter < 21) :
    drohung19 alter ⟨2019, 6, 1⟩ .nein r = some (.fest (StGB.Strafbemessung.strafdrohung36 abs1Drohung alter r)) := by
  have h' : ¬ 21 ≤ alter := by omega
  simp [drohung19, StGB.Strafbemessung.strafdrohung36, h, h', show gilt .bgbl154_2015 ⟨2019, 6, 1⟩ = true by decide,
    show gilt .bgbl105_2019 ⟨2019, 6, 1⟩ = false by decide]

/-! ## Zusammenrechnung (§ 5 Z 11, § 19 Abs 3) -/

/-- Ist die Drohung `b` höher als `a`: höheres Höchstmaß, bei gleichem Höchstmaß höheres Mindestmaß. -/
def hoeher (b a : Strafrahmen) : Bool :=
  decide (hoechstZahl a.freiheitsstrafeBis < hoechstZahl b.freiheitsstrafeBis ∨
    (hoechstZahl a.freiheitsstrafeBis = hoechstZahl b.freiheitsstrafeBis ∧ a.vonMonaten < b.vonMonaten))

/-- Gemeinsamer Kern von § 5 Z 11 und § 19 Abs 3: Die nach `aendern` geänderte Drohung der Gesamtsumme, außer die Summe der späteren Taten allein begründet eine höhere. `nachSumme` ist die allgemeine Drohung nach der Wert- oder Schadenssumme. -/
def zusammenrechnung (aendern : Strafrahmen → Strafrahmen) (nachSumme : Nat → Strafrahmen) (frueher spaeter : Nat) : Strafrahmen :=
  let a := aendern (nachSumme (frueher + spaeter))
  if decide (0 < spaeter) && hoeher (nachSumme spaeter) a then nachSumme spaeter else a

/-- Die Lesarten der Zusammenrechnung: abgerundet (`unten`) und aufgerundet (`oben`). -/
def zusammenrechnungSpanne (alter : Nat) (nachSumme : Nat → Strafrahmen) (frueher spaeter : Nat) : Spanne :=
  ⟨zusammenrechnung (aenderung5 false alter) nachSumme frueher spaeter, zusammenrechnung (aenderung5 true alter) nachSumme frueher spaeter⟩

/-- § 5 Z 11: Zusammenrechnung einer Jugendstraftat (`frueher`) mit Taten nach dem 18. Geburtstag (`spaeter`); `alter` zur Jugendstraftat; beide Rundungen. Ohne Jugendstraftat nach § 5 nicht geregelt (siehe `zusammenrechnungAbs3`). Die Bestimmung betrifft nur die Zusammenrechnung von Werten und Schäden (§ 29 StGB). `none`: Urteil vor dem 1. Jänner 2016.
    @key p5/z11 -/
def zusammenrechnungZ11 (alter : Nat) (urteil : Datum) (nachSumme : Nat → Strafrahmen) (frueher spaeter : Nat) : Option (Jgg Spanne) :=
  if !gilt .bgbl154_2015 urteil then none
  else some (Jgg.aus (Wertung.ofBool (istJugendlichAm urteil alter)) (zusammenrechnungSpanne alter nachSumme frueher spaeter))

/-- § 19 Abs 3: Zusammenrechnung von Taten vor (`frueher`, Alter `alterFrueher`) und nach dem 21. Geburtstag (`spaeter`). Ohne Tat vor dem 21. Geburtstag nicht geregelt. `none`: Urteil vor dem 1. Jänner 2016.
    @key p19/abs3 -/
def zusammenrechnungAbs3 (alterFrueher : Nat) (urteil : Datum) (nachSumme : Nat → Strafrahmen) (frueher spaeter : Nat) : Option (Jgg Strafrahmen) :=
  if !gilt .bgbl154_2015 urteil then none
  else some (Jgg.aus (Wertung.ofBool (decide (alterFrueher < 21))) (zusammenrechnung abs1Drohung nachSumme frueher spaeter))

/-- Die Wertstufen des Diebstahls (§§ 127, 128 StGB) als Beispiel für eine Drohung nach der Summe. -/
def diebstahlNachSumme (euro : Nat) : Strafrahmen :=
  if euro ≤ 5000 then Strafrahmen.bisOderGeld 6 360
  else if euro ≤ 300000 then Strafrahmen.bis 36
  else Strafrahmen.vonBis 12 120

/-- **Beispiel (§ 5 Z 11):** 4 000 Euro mit 17 und 4 000 Euro mit 19: Gesamtsumme 8 000 Euro, halbiert bis 18 Monate. 1 000 Euro mit 17 und 400 000 Euro mit 19: Die späteren allein begründen ein bis zehn Jahre. Ohne Jugendstraftat nicht geregelt. -/
theorem jggZusammenrechnung_beispiel :
    zusammenrechnungZ11 17 ⟨2024, 1, 1⟩ diebstahlNachSumme 4000 4000 = some (.geregelt (.fest (Strafrahmen.bis 18))) ∧
    zusammenrechnungZ11 17 ⟨2024, 1, 1⟩ diebstahlNachSumme 1000 400000 = some (.geregelt (.fest (Strafrahmen.vonBis 12 120))) ∧
    zusammenrechnungZ11 17 ⟨2024, 1, 1⟩ diebstahlNachSumme 8000 0 = some (.geregelt (.fest (Strafrahmen.bis 18))) ∧
    zusammenrechnungZ11 19 ⟨2024, 1, 1⟩ diebstahlNachSumme 4000 4000 = some .nichtGeregelt := by
  decide

/-! ## § 19 Abs 2: was auch für junge Erwachsene gilt -/

/-- Bestimmungen, die für die Frage nach § 19 Abs 2 unterschieden werden. -/
inductive Abs2Norm where
  | p5z1 | p5z6a | p5z6b | p5z9 | p5z10 | p5z12 | p6 | p7 | p8abs1 | p8abs2 | p8abs3 | p8abs4
  | p12 | p13 | p14 | p15 | p16 | p17 | p17a | p17b | p17c | p18
  deriving DecidableEq, Repr

/-- § 19 Abs 2: Gilt die Bestimmung entsprechend für Taten vor dem 21. Geburtstag? Nur die genannten; § 14 nur, soweit er auf §§ 12 und 13 verweist. § 17b war vom 1. September 2023 bis 17. April 2024 genannt. `none`: Anwendungstag vor dem 1. Jänner 2016.
    @key p19/abs2 -/
def giltFuerJunge (n : Abs2Norm) (tag : Datum) : Option Bool :=
  if !gilt .bgbl154_2015 tag then none
  else some (match n with
    | .p5z1 | .p5z6a | .p5z9 | .p7 | .p8abs1 | .p8abs3 | .p8abs4 | .p12 | .p13 | .p14 | .p15 | .p16 | .p17 | .p17a | .p18 => true
    | .p5z6b => gilt .massnahmen2023 tag
    | .p17c => gilt .massnahmen2023 tag
    | .p17b => gilt .massnahmen2023 tag && !gilt .bgbl34_2024 tag
    | .p5z10 | .p5z12 | .p6 | .p8abs2 => false)

/-- **Beispiele (§ 19 Abs 2):** § 6 und § 8 Abs 2 gelten nicht für junge Erwachsene, § 7 schon; § 17b nur vom 1. September 2023 bis 17. April 2024. -/
theorem jggAbs2_beispiele :
    giltFuerJunge .p6 ⟨2024, 1, 1⟩ = some false ∧ giltFuerJunge .p8abs2 ⟨2024, 1, 1⟩ = some false ∧
    giltFuerJunge .p7 ⟨2024, 1, 1⟩ = some true ∧ giltFuerJunge .p17b ⟨2023, 8, 31⟩ = some false ∧
    giltFuerJunge .p17b ⟨2023, 9, 1⟩ = some true ∧ giltFuerJunge .p17b ⟨2024, 4, 17⟩ = some true ∧
    giltFuerJunge .p17b ⟨2024, 4, 18⟩ = some false ∧ giltFuerJunge .p7 ⟨2015, 12, 31⟩ = none := by
  decide

/-- Persönlicher Bereich einer Bestimmung am Tag der Entscheidung: Jugendstraftat (§ 1 Z 2) oder, soweit § 19 Abs 2 sie nennt, Tat vor dem 21. Geburtstag. -/
def bereich19 (n : Abs2Norm) (alterBeiTat : Nat) (tag : Datum) : Wertung :=
  Wertung.ofBool (istJugendlichAm tag alterBeiTat || (decide (14 ≤ alterBeiTat ∧ alterBeiTat < 21) && (giltFuerJunge n tag == some true)))

/-- **Sätze (§ 19 Abs 2):** Persönlicher Bereich mit und ohne Nennung. -/
theorem jggBereich19_tabelle :
    bereich19 .p17 17 ⟨2024, 1, 1⟩ = .ja ∧ bereich19 .p17 19 ⟨2024, 1, 1⟩ = .ja ∧ bereich19 .p17 19 ⟨2015, 1, 1⟩ = .nein ∧
    bereich19 .p17 21 ⟨2024, 1, 1⟩ = .nein ∧ bereich19 .p5z10 19 ⟨2024, 1, 1⟩ = .nein ∧ bereich19 .p17 18 ⟨2000, 1, 1⟩ = .ja ∧
    bereich19 .p17 13 ⟨2024, 1, 1⟩ = .nein := by
  decide

/-! ## § 5 Z 6 bis 12: weitere Rechtsfolgen -/

/-- § 5 Z 6: Eine nach dem Wert, Nutzen oder Schaden bemessene Geldstrafe (auch Verfalls- und Wertersatz) ist nur zu verhängen, soweit sie das Fortkommen nicht gefährdet: höchstens `ohneGefaehrdung` (nicht bekannt: `none`). Gilt für Jugendstraftaten. `none`: Urteil vor dem 1. Jänner 1989.
    @key p5/z6 -/
def wertstrafeHoechstensZ6 (alterBeiTat : Nat) (urteil : Datum) (betragEuro : Nat) (ohneGefaehrdung : Option Nat) : Option (Jgg (Option Nat)) :=
  if !gilt .stammfassung urteil then none
  else some (Jgg.aus (Wertung.ofBool (istJugendlichAm urteil alterBeiTat)) (ohneGefaehrdung.map (min betragEuro)))

/-- § 5 Z 6a: Vom Verfall eines Geldbetrags (§ 20 Abs 3 StGB) *kann* ganz oder zum Teil abgesehen werden, soweit er unbillig hart träfe: höchstens `unbilligHarterTeil` darf abgesehen werden (nicht bekannt: `none`). Auch für Taten vor dem 21. Geburtstag (§ 19 Abs 2). `none`: Urteil vor dem 1. Jänner 2016.
    @key p5/z6a -/
def verfallAbsehenHoechstensZ6a (alterBeiTat : Nat) (urteil : Datum) (betragEuro : Nat) (unbilligHarterTeil : Option Nat) : Option (Jgg (Option Nat)) :=
  if !gilt .bgbl154_2015 urteil then none
  else some (Jgg.aus (bereich19 .p5z6a alterBeiTat urteil) (unbilligHarterTeil.map (min betragEuro)))

/-- § 5 Z 6b: Kann die Tat Anlass einer Unterbringung nach § 21 StGB sein? Nur wenn die allgemeine Drohung lebenslang oder mindestens zehn Jahre Höchstmaß hat; für junge Erwachsene über § 19 Abs 2. `none`: Tat vor dem 1. September 2023. Ab 21 nicht geregelt.
    @key p5/z6b -/
def anlassTatZ6b (alter : Nat) (tat : Datum) (allgemein : Strafrahmen) : Option Ausgang :=
  if !gilt .massnahmen2023 tat then none
  else some (if alter < 21 && !decide (120 ≤ hoechstZahl allgemein.freiheitsstrafeBis) then .ausgeschlossen else .nichtGeregelt)

/-- § 5 Z 7: Für die Einteilung nach § 17 StGB und für § 191 StPO (bis 2007: § 42 StGB) wird die durch Z 4 geänderte Drohung nicht herangezogen. Die Z 2 und 3 und die Halbierung der Tagessätze nach Z 5 gelten weiter, denn Z 7 nimmt nur Z 4 aus. Bei ungeraden Tagessätzen zwei Lesarten. `none`: Urteil vor dem 1. Jänner 1989.
    @key p5/z7 -/
def einteilungsRahmen (alter : Nat) (urteil : Datum) (r : Strafrahmen) : Option Spanne :=
  if !gilt .stammfassung urteil then none
  else some (if !istJugendlichAm urteil alter then .fest r
    else
      let ohneZ4 (auf : Bool) : Strafrahmen :=
        { r with geldstrafeBisTagessaetze := r.geldstrafeBisTagessaetze.map (haelfte auf),
                 geldstrafeNebenTagessaetze := r.geldstrafeNebenTagessaetze.map (haelfte auf) }
      let z23 (auf : Bool) : Strafrahmen :=
        match r.freiheitsstrafeBis with
        | some (.monate b) => if r.vonMonaten = 120 ∧ b = 240 then aenderung5 auf alter r else ohneZ4 auf
        | some .lebenslang => aenderung5 auf alter r
        | none => ohneZ4 auf
      ⟨z23 false, z23 true⟩)

/-- **Satz (§ 5 Z 7):** Bei einer Drohung nach Z 4 (ein bis zehn Jahre) bleibt die Tat ein Verbrechen, obwohl die geänderte Drohung nur bis 5 Jahre reicht; bei lebenslang zählt die geänderte Drohung von bis zu 15 Jahren. Die Tagessätze werden auch bei Z-4-Drohungen halbiert. -/
theorem jggEinteilung_z7 :
    einteilungsRahmen 17 ⟨2024, 1, 1⟩ (Strafrahmen.vonBis 12 120) = some (.fest (Strafrahmen.vonBis 12 120)) ∧
    einteilungsRahmen 17 ⟨2024, 1, 1⟩ Strafrahmen.zehnBisZwanzigOderLebenslang = some (.fest (Strafrahmen.vonBis 12 180)) ∧
    einteilungsRahmen 17 ⟨2024, 1, 1⟩ (Strafrahmen.bisOderGeld 24 361) = some ⟨Strafrahmen.bisOderGeld 24 180, Strafrahmen.bisOderGeld 24 181⟩ := by
  decide

/-- § 5 Z 8: §§ 37 Abs 2 und 41 Abs 2 StGB gelten nicht für Jugendstraftaten. `none`: Urteil vor dem 1. Jänner 1989.
    @key p5/z8 -/
def abs2NormenGelten37und41 (alter : Nat) (urteil : Datum) : Option Ausgang :=
  if !gilt .stammfassung urteil then none
  else some (if istJugendlichAm urteil alter then .ausgeschlossen else .nichtGeregelt)

/-- § 5 Z 9: §§ 43 und 43a StGB sind auch bei mehr als zwei beziehungsweise drei Jahren anwendbar (RS0086955: die Mindestgrenzen des § 43a bleiben). Für die bedingte Nachsicht zählt damit nur die Prognose. Auch für Taten vor dem 21. Geburtstag (§ 19 Abs 2, seit 2016). `none`: Urteil vor dem 1. Jänner 1989.
    @key p5/z9 -/
def nachsichtJugend (alterBeiTat : Nat) (urteil : Datum) (spezial general : Wertung) : Option (Jgg Wertung) :=
  if !gilt .stammfassung urteil then none
  else some (Jgg.aus (bereich19 .p5z9 alterBeiTat urteil) (Wertung.und spezial general))

/-- **Satz (§ 5 Z 9):** Bis zwei Jahre stimmt das mit § 43 StGB überein; darüber weicht es ab. -/
theorem jggNachsicht_z9 (spezial general : Wertung) :
    nachsichtJugend 17 ⟨2024, 1, 1⟩ spezial general = some (.geregelt (StGB.BedingteNachsicht.nachsicht43 24 false false spezial general)) ∧
    StGB.BedingteNachsicht.nachsicht43 25 false false .ja .ja = .nein ∧ nachsichtJugend 17 ⟨2024, 1, 1⟩ .ja .ja = some (.geregelt .ja) ∧
    nachsichtJugend 25 ⟨2024, 1, 1⟩ .ja .ja = some .nichtGeregelt := by
  have h : bereich19 .p5z9 17 ⟨2024, 1, 1⟩ = .ja := by decide
  have hg : gilt .stammfassung ⟨2024, 1, 1⟩ = true := by decide
  refine ⟨?_, by decide, by decide, by decide⟩
  unfold nachsichtJugend
  rw [h, hg]
  cases spezial <;> cases general <;> decide

/-- § 5 Z 10: In gesetzlichen Bestimmungen vorgesehene Rechtsfolgen treten bei Jugendstraftaten nicht ein. `none`: Urteil vor dem 1. Jänner 1989.
    @key p5/z10 -/
def rechtsfolgeZ10 (alter : Nat) (urteil : Datum) : Option Ausgang :=
  if !gilt .stammfassung urteil then none
  else some (if istJugendlichAm urteil alter then .ausgeschlossen else .nichtGeregelt)

/-- § 5 Z 12: Freiheitsstrafe oder freiheitsentziehende Maßnahme über einen Jugendlichen nur bei Verteidigung während der Hauptverhandlung (§ 39 Abs 1 Z 4). `alterBeiUrteil` ist das Alter beim Urteil (Verfahrenshandlung). `none`: vor dem 1. Juni 2020.
    @key p5/z12 -/
def freiheitsentzugZ12 (alterBeiUrteil : Nat) (tag : Datum) (verteidigtInHauptverhandlung : Bool) : Option Ausgang :=
  if !gilt .bgbl20_2020 tag then none
  else some (if istJugendlich alterBeiUrteil && !verteidigtInHauptverhandlung then .ausgeschlossen else .nichtGeregelt)

/- @nicht-modelliert p5/z1: Zweckbestimmung der Anwendung des Jugendstrafrechts ohne eigene Rechtsfolge. -/

/-! ## Weitere Randfälle -/

/-- **Vergleichszahl und Halbierung (§ 5 Z 2 bis 5):** ohne Freiheitsstrafe 0, lebenslang 100 000; Tagessätze werden mit dem Höchstmaß gerundet. -/
theorem jggRand_hoechstZahl_haelfte :
    hoechstZahl none = 0 ∧ hoechstZahl (some .lebenslang) = 100000 ∧
    aenderung5 false 17 (Strafrahmen.bisOderGeld 25 361) = Strafrahmen.bisOderGeld 12 180 ∧
    aenderung5 true 17 (Strafrahmen.bisOderGeld 25 361) = Strafrahmen.bisOderGeld 13 181 ∧
    aenderung5 false 17 (Strafrahmen.bisUndGeld 25 361) = Strafrahmen.bisUndGeld 12 180 ∧
    aenderung5 true 17 (Strafrahmen.bisUndGeld 25 361) = Strafrahmen.bisUndGeld 13 181 := by
  decide

/-- **Grenzen (§ 19 Abs 1 und 4):** Nur genau zehn bis zwanzig Jahre geben 6 Monate Mindestmaß; die Kappung liegt bei 15 beziehungsweise 20 Jahren; die Schwelle des Abs 4 bei fünf Jahren. -/
theorem jggRand_abs1_abs4 :
    abs1Drohung (Strafrahmen.vonBis 120 240) = Strafrahmen.vonBis 6 180 ∧
    abs1Drohung (Strafrahmen.vonBis 121 240) = Strafrahmen.bis 180 ∧
    abs1Drohung (Strafrahmen.vonBis 119 240) = Strafrahmen.bis 180 ∧
    abs1Drohung (Strafrahmen.vonBis 120 239) = Strafrahmen.bis 180 ∧
    abs1Drohung (Strafrahmen.vonBis 120 241) = Strafrahmen.bis 180 ∧
    abs1Drohung (Strafrahmen.bis 179) = Strafrahmen.bis 179 ∧
    abs4Drohung (Strafrahmen.bis 300) = Strafrahmen.bis 240 ∧ abs4Drohung (Strafrahmen.bis 239) = Strafrahmen.bis 239 ∧
    abs4Schwelle (Strafrahmen.bis 60) = true ∧ abs4Schwelle (Strafrahmen.bis 59) = false := by
  decide

/-- **Gruppen des § 19 Abs 4:** Jede der fünf allein genügt; sind alle verneint, keine. -/
theorem jggRand_abs4Tat :
    abs4Tat .ja .nein .nein .nein .nein = .ja ∧ abs4Tat .nein .ja .nein .nein .nein = .ja ∧
    abs4Tat .nein .nein .ja .nein .nein = .ja ∧ abs4Tat .nein .nein .nein .ja .nein = .ja ∧
    abs4Tat .nein .nein .nein .nein .ja = .ja ∧ abs4Tat .nein .nein .nein .nein .nein = .nein := by
  decide

/-- **Altersgrenze 18:** bis 17 § 5, mit 18 § 19; unter 14 nicht strafbar; mit 18 vor dem 1. Juli 2001 noch § 5. -/
theorem jggRand_drohung18 :
    drohung 17 ⟨2024, 1, 1⟩ ⟨2024, 1, 1⟩ .nein (Strafrahmen.bis 120) = some (.drohung (.fest (Strafrahmen.bis 60))) ∧
    drohung 18 ⟨2024, 1, 1⟩ ⟨2024, 1, 1⟩ .nein (Strafrahmen.bis 120) = some (.drohung (.fest (Strafrahmen.bis 120))) ∧
    drohung 18 ⟨2024, 1, 1⟩ ⟨2024, 1, 1⟩ .nein (Strafrahmen.bis 200) = some (.drohung (.fest (Strafrahmen.bis 180))) ∧
    drohung 13 ⟨2024, 1, 1⟩ ⟨2024, 1, 1⟩ .nein (Strafrahmen.bis 120) = some .nichtStrafbar ∧
    drohung 18 ⟨2000, 1, 1⟩ ⟨2000, 6, 1⟩ .nein (Strafrahmen.bis 120) = some (.drohung (.fest (Strafrahmen.bis 60))) := by
  decide

/-- **Grenzen der Zusammenrechnung:** Eine höhere Drohung braucht höheres Höchst- oder bei gleichem Höchstmaß höheres Mindestmaß; die späteren Taten zählen ab der ersten Einheit, ohne spätere Tat nie. -/
theorem jggRand_zusammenrechnung :
    hoeher (Strafrahmen.vonBis 6 60) (Strafrahmen.vonBis 6 60) = false ∧
    hoeher (Strafrahmen.vonBis 7 60) (Strafrahmen.vonBis 6 60) = true ∧
    zusammenrechnung id (fun n => if n = 1 then Strafrahmen.bis 60 else Strafrahmen.bis 12) 4 1 = Strafrahmen.bis 60 ∧
    zusammenrechnung id (fun n => if n = 0 then Strafrahmen.bis 60 else Strafrahmen.bis 12) 4 0 = Strafrahmen.bis 12 ∧
    zusammenrechnungZ11 17 ⟨2024, 1, 1⟩ (fun _ => Strafrahmen.bis 25) 1 0 = some (.geregelt ⟨Strafrahmen.bis 12, Strafrahmen.bis 13⟩) ∧
    zusammenrechnungZ11 17 ⟨2015, 12, 31⟩ diebstahlNachSumme 1 0 = none ∧
    zusammenrechnungZ11 17 ⟨2016, 1, 1⟩ diebstahlNachSumme 1 0 = some (.geregelt (.fest (Strafrahmen.bisOderGeld 3 180))) ∧
    zusammenrechnungAbs3 20 ⟨2024, 1, 1⟩ (fun _ => Strafrahmen.bis 240) 1 0 = some (.geregelt (Strafrahmen.bis 180)) ∧
    zusammenrechnungAbs3 21 ⟨2024, 1, 1⟩ (fun _ => Strafrahmen.bis 240) 1 0 = some .nichtGeregelt ∧
    zusammenrechnungAbs3 20 ⟨2015, 12, 31⟩ diebstahlNachSumme 1 0 = none := by
  decide

/-- **Wertstufen des Diebstahls:** 5 000 und 300 000 Euro gehören zur unteren Stufe. -/
theorem jggRand_diebstahl :
    diebstahlNachSumme 5000 = Strafrahmen.bisOderGeld 6 360 ∧ diebstahlNachSumme 5001 = Strafrahmen.bis 36 ∧
    diebstahlNachSumme 300000 = Strafrahmen.bis 36 ∧ diebstahlNachSumme 300001 = Strafrahmen.vonBis 12 120 := by
  decide

/-- **Grenzen (§ 5 Z 6, 6a, 6b):** Geld bis zum kleineren Betrag, nur bei Jugendstraftaten (Z 6a: auch bis 20); Anlasstat unter 21 erst ab zehn Jahren Höchstmaß. -/
theorem jggRand_z6 :
    wertstrafeHoechstensZ6 17 ⟨2024, 1, 1⟩ 100 (some 50) = some (.geregelt (some 50)) ∧
    wertstrafeHoechstensZ6 17 ⟨2024, 1, 1⟩ 30 (some 50) = some (.geregelt (some 30)) ∧
    wertstrafeHoechstensZ6 17 ⟨2024, 1, 1⟩ 100 none = some (.geregelt none) ∧
    wertstrafeHoechstensZ6 19 ⟨2024, 1, 1⟩ 100 (some 50) = some .nichtGeregelt ∧
    wertstrafeHoechstensZ6 17 ⟨1988, 12, 31⟩ 100 (some 50) = none ∧
    verfallAbsehenHoechstensZ6a 17 ⟨2024, 1, 1⟩ 100 (some 50) = some (.geregelt (some 50)) ∧
    verfallAbsehenHoechstensZ6a 20 ⟨2024, 1, 1⟩ 30 (some 50) = some (.geregelt (some 30)) ∧
    verfallAbsehenHoechstensZ6a 21 ⟨2024, 1, 1⟩ 30 (some 50) = some .nichtGeregelt ∧
    verfallAbsehenHoechstensZ6a 17 ⟨2015, 12, 31⟩ 30 (some 50) = none ∧
    anlassTatZ6b 20 ⟨2023, 8, 31⟩ (Strafrahmen.bis 12) = none ∧
    anlassTatZ6b 20 ⟨2023, 9, 1⟩ (Strafrahmen.bis 119) = some .ausgeschlossen ∧
    anlassTatZ6b 20 ⟨2023, 9, 1⟩ (Strafrahmen.bis 120) = some .nichtGeregelt ∧
    anlassTatZ6b 21 ⟨2023, 9, 1⟩ (Strafrahmen.bis 119) = some .nichtGeregelt := by
  decide

/-- **Grenzen (§ 5 Z 7):** Außerhalb der Z 2 und 3 bleibt der allgemeine Freiheitsstrafrahmen; bei den Z 2 und 3 wird gerechnet; Erwachsene unverändert. -/
theorem jggRand_z7 :
    einteilungsRahmen 17 ⟨2024, 1, 1⟩ (Strafrahmen.vonBis 121 240) = some (.fest (Strafrahmen.vonBis 121 240)) ∧
    einteilungsRahmen 17 ⟨2024, 1, 1⟩ (Strafrahmen.vonBis 119 240) = some (.fest (Strafrahmen.vonBis 119 240)) ∧
    einteilungsRahmen 17 ⟨2024, 1, 1⟩ (Strafrahmen.vonBis 120 239) = some (.fest (Strafrahmen.vonBis 120 239)) ∧
    einteilungsRahmen 17 ⟨2024, 1, 1⟩ (Strafrahmen.vonBis 120 241) = some (.fest (Strafrahmen.vonBis 120 241)) ∧
    einteilungsRahmen 17 ⟨2024, 1, 1⟩ ⟨120, some (.monate 240), some 361, none⟩ = some ⟨⟨6, some (.monate 120), some 180, none⟩, ⟨6, some (.monate 120), some 181, none⟩⟩ ∧
    einteilungsRahmen 17 ⟨2024, 1, 1⟩ ⟨120, some .lebenslang, some 361, none⟩ = some ⟨⟨12, some (.monate 180), some 180, none⟩, ⟨12, some (.monate 180), some 181, none⟩⟩ ∧
    einteilungsRahmen 18 ⟨2024, 1, 1⟩ Strafrahmen.zehnBisZwanzigOderLebenslang = some (.fest Strafrahmen.zehnBisZwanzigOderLebenslang) ∧
    einteilungsRahmen 17 ⟨1988, 12, 31⟩ (Strafrahmen.bis 24) = none := by
  decide

/-- **Grenzen (§ 5 Z 8, 10, 12):** Jugendliche ausgeschlossen, Erwachsene hier nicht geregelt. -/
theorem jggRand_z8_z12 :
    abs2NormenGelten37und41 17 ⟨2024, 1, 1⟩ = some .ausgeschlossen ∧ abs2NormenGelten37und41 18 ⟨2024, 1, 1⟩ = some .nichtGeregelt ∧
    abs2NormenGelten37und41 18 ⟨2000, 1, 1⟩ = some .ausgeschlossen ∧ abs2NormenGelten37und41 17 ⟨1988, 12, 31⟩ = none ∧
    rechtsfolgeZ10 17 ⟨2024, 1, 1⟩ = some .ausgeschlossen ∧ rechtsfolgeZ10 18 ⟨2024, 1, 1⟩ = some .nichtGeregelt ∧
    rechtsfolgeZ10 17 ⟨1988, 12, 31⟩ = none ∧
    freiheitsentzugZ12 17 ⟨2020, 5, 31⟩ false = none ∧
    freiheitsentzugZ12 17 ⟨2020, 6, 1⟩ false = some .ausgeschlossen ∧
    freiheitsentzugZ12 17 ⟨2020, 6, 1⟩ true = some .nichtGeregelt ∧
    freiheitsentzugZ12 18 ⟨2020, 6, 1⟩ false = some .nichtGeregelt := by
  decide

end AustrianLawLean.JGG.Strafdrohung
