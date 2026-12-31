import AustrianLawLean.ASVG.Beitragsgrundlage
import AustrianLawLean.ASVG.Nettoeinkommen292
import AustrianLawLean.ASVG.Richtsatz293
import AustrianLawLean.Grundlagen.Wertung

/-!
# Ausgleichszulage: Anspruch und Anrechnung von Unterhalt (§§ 292, 294, 295, 297, 299 ASVG)

Fassung: RIS, geltende Fassung am 29. Dezember 2026, CC BY 4.0, ASVG (Gesetzesnummer `10008147`): § 292 (`NOR40270819`), § 293 (`NOR40270820`, nur Abs 4), § 294
(`NOR40270821`), § 295 (`NOR12093820`), § 297 (`NOR12093822`), § 299 (`NOR12093824`). Gerechnet wird der Stand 2026 und 2027.

Zitate:
* **§ 292 Abs 1 ASVG:** „so hat der Pensionsberechtigte, solange er seinen rechtmäßigen, gewöhnlichen Aufenthalt im Inland hat“
* **§ 292 Abs 4 lit e ASVG:** „Bezüge aus Unterhaltsansprüchen privater Art, die nach § 294 berücksichtigt werden;“
* **§ 292 Abs 14 ASVG:** „so ist ein Verfahren zur Entziehung der Ausgleichszulage einzuleiten.“
* **§ 293 Abs 4 ASVG:** „so besteht der Anspruch auf Ausgleichszulage bei der Pension, bei der er früher entstanden ist.“
* **§ 294 Abs 1 lit c ASVG:** „die Eltern, sofern sie mit dem Pensionsberechtigten im gemeinsamen Haushalt leben,“
* **§ 294 Abs 1 Schlussteil ASVG:** „12,5 vH des monatlichen Nettoeinkommens der dort genannten Personen zuzurechnen sind.“
  „in dem das dem Verpflichteten verbleibende Nettoeinkommen den Richtsatz gemäß § 293 Abs. 1 lit. b unterschreitet.“
* **§ 294 Abs 2 ASVG:** „für jeden dieser Unterhaltsberechtigten um 2 v. H. zu vermindern.“
* **§ 294 Abs 3 ASVG:** „in der Höhe eines Vierzehntels der jährlich tatsächlich zufließenden Unterhaltsleistung“
* **§ 294 Abs 4 ASVG:** „in der Höhe des Dreißigfachen der Höchstbeitragsgrundlage in der Pensionsversicherung (§ 45 Abs. 1) anzunehmen.“
* **§ 297 ASVG:** „die Verwaltungshilfe des zuständigen Trägers der Sozialhilfe in Anspruch nehmen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 29. Dezember 2026 (Justiz, ‚ASVG §294‘: 25 Treffer, 10 gelesen; ‚§295‘: 1 Treffer; ‚§297‘ und ‚§299‘: 0 Treffer unter der
Norm). VwGH und VfGH nicht abgefragt.
* **OGH RS0084870** (`ECLI:AT:OGH0002:1993:RS0084870`): »Unterhaltsansprüche gegen beide Eltern als auch solche nur gegen einen Elternteil«.
  Deshalb ist der Unterhalt je Elternteil zu rechnen.
* **OGH RS0009545** (`ECLI:AT:OGH0002:1993:RS0009545`): »Die vom Unterhaltsberechtigten tatsächlich bezogene Ausgleichszulage ist im Hinblick auf den Wortlaut des § 294 Abs 1 ASVG als eigenes Einkommen des Unterhaltsberechtigten zu behandeln.«
* **OGH 10 ObS 78/15s** (`ECLI:AT:OGH0002:2015:010OBS00078.15S.0902.000`): »Die Hinzurechnung erfolgt entweder nach den tatsächlichen (oder rechtsmissbräuchlich nicht realisierten) Unterhaltsflüssen« und »Es muss sich um gesetzliche Unterhaltsansprüche des Pensionsberechtigten handeln«.
* **OGH RS0125163** (`ECLI:AT:OGH0002:2009:RS0125163`): »auch § 89 Abs 1 Z 1 ASVG über das Ruhen der Leistungsansprüche aus der Pensionsversicherung im Fall einer Strafhaft anzuwenden.«

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **Rundung:** § 294 sagt nichts zum Runden der 12,5 vH und des Vierzehntels. Das Modell rechnet ungerundet.

## Befunde

* **Elternunterhalt (`asvg_unterhalt_eltern_pauschal`):** Bei gesetzlichem Unterhaltsanspruch gegen Eltern im Haushalt werden pauschal 12,5 vH ihres
  Nettoeinkommens angerechnet, je weiteren Unterhaltsberechtigten 2 Prozentpunkte weniger, gleichviel, ob sie zahlen.
* **Unterhalt von anderen (`asvg_fremder_unterhalt_zaehlt`):** Andere private Unterhaltszahlungen zählen mit dem, was tatsächlich
  fließt, bei rechtsmissbräuchlichem Verzicht auch mit dem Entgangenen, als Einkommen.

## Annahmen und Lesarten

* Die 2 vH des Abs 2 sind Prozentpunkte des Hundertsatzes (aus 12,5 werden je Person 10,5, 8,5 und so fort, nie unter 0).
* `anspruch` nimmt Richtsatz und Nettoeinkommen als Zahlen; `anspruchMitRichtsatz` rechnet sie aus `ASVG/Richtsatz293` und
  `ASVG/Nettoeinkommen292`. Der Richtsatz nach lit b für die Zurechnung ist Eingabe (2026 1 308,39 und 2027 1 351,57 Euro); Beträge in Cent,
  die Zurechnung in Tausendsteln eines Cents.
* Lit a und b des Abs 1 (Ehegatten, frühere Ehegatten) hat der VfGH aufgehoben (BGBl. I Nr. 67/2000 und 37/2001); für sie gibt es
  keinen Pauschalansatz mehr.

## Mutation

Die Überlebenden vertauschen die Argumente von ‚und‘ (`anspruch`) und ‚oder‘ (`anrechnung`); das Ergebnis ist gleich.

Keine Rechtsauskunft. Siehe README.

## Nicht modelliert

* @nicht-modelliert 10008147/p294/abs4/satz2: Aufhebungsvermerk zu Abs 5.
* @nicht-modelliert 10008147/p295/abs1: Verweis auf die Bestimmungen über die Pensionen und das Verfahren; gerechnet in deren Modulen.
* @nicht-modelliert 10008147/p295/abs2: Ausgleichszulage bleibt bei den §§ 90, 95 und 96 außer Betracht; diese Ruhensrechnung kommt mit dem Paket zu diesen Paragraphen.
* @nicht-modelliert 10008147/p297/t1/satz2: Beispiel (‚insbesondere‘) für den Gegenstand der Verwaltungshilfe.
* @nicht-modelliert 10008147/p299/abs1: Ersatz und Bevorschussung zwischen Land und Pensionsversicherungsträger, keine Rechtsfolge für den Bezieher.
* @nicht-modelliert 10008147/p299/abs2: Bundesbeteiligung nach dem Finanzausgleich, keine Rechtsfolge für den Bezieher.
* @nicht-modelliert 10008147/p299/abs3: Aufteilung auf die Sozialhilfeträger, keine Rechtsfolge für den Bezieher.
* @nicht-modelliert 10008147/p299/abs4: Verordnungsermächtigung.
-/

-- Modultabelle: §§ 292 bis 295, 297, 299 ASVG, OGH RS0009545 | `asvg_unterhalt_eltern_pauschal`, `asvg_fremder_unterhalt_zaehlt`, `asvg_auslandsaufenthalt_offen`

set_option autoImplicit false

namespace AustrianLawLean.ASVG.AusgleichszulageAnspruch

open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-- § 294 Abs 4: Nettoeinkommen des Partners im Haushalt (Cent je Monat): der nachgewiesene Betrag, sonst 30 mal die
    Höchstbeitragsgrundlage je Tag `hbgTag`.
    @key 10008147/p294/abs4/satz1 -/
def partnerEinkommen (nachgewiesen : Option Nat) (hbgTag : Nat) : Nat := nachgewiesen.getD (30 * hbgTag)

theorem asvg_partner_ohne_nachweis :
    partnerEinkommen none Beitragsgrundlage.hbgTag2027 = 741000 ∧ partnerEinkommen none Beitragsgrundlage.hbgTag2026 = 693000 ∧
    partnerEinkommen (some 90000) Beitragsgrundlage.hbgTag2027 = 90000 ∧ partnerEinkommen (some 0) 24700 = 0 := by decide

/-- Ob auch der Partner im Haushalt Anspruch auf eine Pension hat (§ 293 Abs 4). -/
inductive Partnerpension where
  | keine
  /-- Beide haben eine Pension: ob der Anspruch auf Ausgleichszulage bei dieser Pension früher entstanden ist. -/
  | pension (hierFrueher : Wertung)
  deriving DecidableEq, Repr

/-- Der Ehegatte oder eingetragene Partner (§ 292 Abs 2). -/
inductive Haushaltspartner where
  /-- Keiner im gemeinsamen Haushalt. -/
  | keiner
  /-- Im gemeinsamen Haushalt; `rechtmaessigImInland` steuert, ob das Nettoeinkommen mitzählt (Abs 2). -/
  | imHaushalt (rechtmaessigImInland : Bool) (nachgewiesen : Option Nat) (hbgTag : Nat) (pension : Partnerpension)
  deriving DecidableEq, Repr

/-- § 292 Abs 2 mit § 294 Abs 4: Einkommen des Partners, das mitzählt. -/
def partnerAnzurechnen : Haushaltspartner → Nat
  | .imHaushalt true n h _ => partnerEinkommen n h
  | _ => 0

/-- § 293 Abs 4: Bei zwei Pensionen im Haushalt nur bei der Pension, bei der der Anspruch früher entstanden ist. -/
def anspruchHier : Haushaltspartner → Wertung
  | .imHaushalt _ _ _ (.pension w) => w
  | _ => ja

/-- § 292 Abs 1 und 2 und § 293 Abs 4 (Beträge in Cent je Monat): Pension, Nettoeinkommen, die Beträge des § 294 und das
    Einkommen des Partners im Haushalt müssen zusammen unter dem Richtsatz bleiben; der rechtmäßige, gewöhnliche Aufenthalt im
    Inland muss bestehen; bei zwei Pensionen im Haushalt zählt, wo der Anspruch früher entstanden ist. `netto` ist das nach
    § 292 Abs 3 bis 13 ermittelte Nettoeinkommen.
    @key 10008147/p292/abs1
    @key 10008147/p292/abs2
    @key 10008147/p293/abs4 -/
def anspruch (pension netto unterhalt richtsatz : Nat) (aufenthaltImInland : Wertung) (partner : Haushaltspartner) : Wertung :=
  if richtsatz ≤ pension + netto + unterhalt + partnerAnzurechnen partner then nein
  else Wertung.und aufenthaltImInland (anspruchHier partner)

/-- Die Art der Pension für den Richtsatz; ob Paar oder allein, folgt aus dem Haushaltspartner. -/
inductive Antragspension where
  | eigene
  /-- Witwen-, Witwerpension oder Pension nach § 259. -/
  | witwe
  | waise (ab24 vollwaise : Bool)
  deriving DecidableEq, Repr

/-- § 293 Abs 1 lit a sublit aa: Den Familienrichtsatz gibt es nur mit Ehegatten oder eingetragenem Partner im gemeinsamen Haushalt,
    der sich rechtmäßig im Inland aufhält.
    @key 10008147/p293/abs1/lita -/
def pensionsart : Antragspension → Haushaltspartner → Richtsatz293.Pensionsart
  | .eigene, .imHaushalt true _ _ _ => .eigene true
  | .eigene, _ => .eigene false
  | .witwe, _ => .witwe
  | .waise a v, _ => .waise a v

/-- § 292 Abs 1 mit §§ 292 Abs 3 und 4 und 293: Anspruch aus Pension, Kinderzahl und den einzelnen Einkunftsposten; `none` für
    Jahre ohne belegte Beträge. -/
def anspruchMitRichtsatz (jahr : Nat) (art : Antragspension) (kinder pension : Nat)
    (posten : List Nettoeinkommen292.Posten) (verluste abzuege unterhalt : Nat) (aufenthaltImInland : Wertung)
    (partner : Haushaltspartner) : Option Wertung :=
  match Richtsatz293.richtsatz jahr (pensionsart art partner) kinder,
      Nettoeinkommen292.nettoeinkommen jahr posten verluste abzuege with
  | some r, some n => some (anspruch pension n unterhalt r aufenthaltImInland partner)
  | _, _ => none

/-- Befund: Allein lebend gilt bei 1 500 Euro Pension 2027 der Einzelrichtsatz (keine Zulage); mit einem Partner im Haushalt ohne
    eigenes Einkommen der Familienrichtsatz. Hält sich der Partner nicht rechtmäßig im Inland auf, bleibt es beim Einzelrichtsatz. -/
theorem asvg_familienrichtsatz_braucht_partner :
    anspruchMitRichtsatz 2027 .eigene 0 150000 [] 0 0 0 ja .keiner = some nein ∧
    anspruchMitRichtsatz 2027 .eigene 0 150000 [] 0 0 0 ja (.imHaushalt true (some 0) 24700 .keine) = some ja ∧
    anspruchMitRichtsatz 2027 .eigene 0 150000 [] 0 0 0 ja (.imHaushalt false (some 0) 24700 .keine) = some nein ∧
    anspruchMitRichtsatz 2027 .witwe 0 150000 [] 0 0 0 ja (.imHaushalt true (some 0) 24700 .keine) = some nein ∧
    anspruchMitRichtsatz 2027 (.waise false false) 0 40000 [] 0 0 0 ja .keiner = some ja := by decide

/-- Befund: 2027 bekommt eine alleinstehende Person mit 900 Euro Pension, Pflegegeld und 300 Euro Miete die Zulage, mit 500 Euro
    Miete nicht mehr; ein Kind hebt die Grenze um 208,54 Euro. -/
theorem asvg_ausgleichszulage_mit_richtsatz :
    anspruchMitRichtsatz 2027 .eigene 0 90000 [⟨.sonstige, 30000⟩, ⟨.koerperlich, 60000⟩] 0 0 0 ja .keiner = some ja ∧
    anspruchMitRichtsatz 2027 .eigene 0 90000 [⟨.sonstige, 50000⟩] 0 0 0 ja .keiner = some nein ∧
    anspruchMitRichtsatz 2027 .eigene 1 90000 [⟨.sonstige, 50000⟩] 0 0 0 ja .keiner = some ja ∧
    anspruchMitRichtsatz 2028 .eigene 0 90000 [] 0 0 0 ja .keiner = none := by decide

/-- Befund: Ob ein längerer Auslandsaufenthalt den gewöhnlichen Aufenthalt beendet, bleibt offen; ohne rechtmäßigen, gewöhnlichen
    Aufenthalt gibt es nie eine Ausgleichszulage. -/
theorem asvg_auslandsaufenthalt_offen :
    (∀ p n u r h, anspruch p n u r nein h = nein) ∧ anspruch 90000 0 0 135157 offen .keiner = offen ∧
    anspruch 90000 0 0 135157 ja .keiner = ja ∧ anspruch 135156 0 0 135157 ja .keiner = ja ∧
    anspruch 135157 0 0 135157 ja .keiner = nein ∧ anspruch 100000 20000 15157 135157 ja .keiner = nein := by
  refine ⟨?_, by decide, by decide, by decide, by decide, by decide⟩
  intro p n u r h; simp [anspruch]
  intro _; cases anspruchHier h <;> rfl

/-- Befund: Das Einkommen des Partners im Haushalt zählt mit, ohne Nachweis mit dem Dreißigfachen der Höchstbeitragsgrundlage;
    haben beide eine Pension, gibt es die Zulage nur bei der, bei der der Anspruch früher entstanden ist. -/
theorem asvg_partner_zaehlt_mit :
    anspruch 90000 0 0 207000 ja (.imHaushalt true (some 100000) 24700 .keine) = ja ∧
    anspruch 90000 0 0 207000 ja (.imHaushalt true (some 117000) 24700 .keine) = nein ∧
    anspruch 90000 0 0 207000 ja (.imHaushalt true none 24700 .keine) = nein ∧
    anspruch 90000 0 0 207000 ja (.imHaushalt false none 24700 .keine) = ja ∧
    anspruch 90000 0 0 207000 ja (.imHaushalt true (some 50000) 24700 (.pension ja)) = ja ∧
    anspruch 90000 0 0 207000 ja (.imHaushalt true (some 50000) 24700 (.pension nein)) = nein ∧
    anspruch 90000 0 0 207000 ja (.imHaushalt true (some 50000) 24700 (.pension offen)) = offen ∧
    anspruch 90000 0 0 207000 ja (.imHaushalt false (some 0) 24700 (.pension nein)) = nein := by decide

/-- Was das Verfahren bei Zweifeln am gewöhnlichen Aufenthalt verlangt. -/
inductive Aufenthaltsverfahren where
  /-- Kein Verfahren nötig. -/
  | keines
  /-- Entziehungsverfahren einleiten; den Beweis des Aufenthalts führt die pensionsbeziehende Person. -/
  | einleitenBeweisBeimBezieher
  deriving DecidableEq, Repr

/-- § 292 Abs 14: Bei begründeten Zweifeln am gewöhnlichen Aufenthalt im Inland.
    @key 10008147/p292/abs14 -/
def aufenthaltsverfahren (begruendeteZweifel : Bool) : Aufenthaltsverfahren :=
  if begruendeteZweifel then .einleitenBeweisBeimBezieher else .keines

theorem asvg_beweislast_beim_bezieher :
    aufenthaltsverfahren true = .einleitenBeweisBeimBezieher ∧ aufenthaltsverfahren false = .keines := by decide

/-- Woher private Unterhaltszahlungen kommen: von den Eltern im gemeinsamen Haushalt (§ 294 Abs 1 lit c) oder von anderen. -/
inductive Unterhaltsquelle where
  /-- Eltern im Haushalt; `gesetzlicherAnspruch`: ob ein gesetzlicher Unterhaltsanspruch gegen sie besteht. -/
  | elternImHaushalt (gesetzlicherAnspruch : Wertung)
  | andere
  deriving DecidableEq, Repr

/-- § 292 Abs 4 lit e: Was von privatem Unterhalt (Cent je Monat) als Nettoeinkommen zählt: der tatsächlich fließende Betrag,
    dazu `entgangen`, wenn er rechtsmissbräuchlich nicht geltend gemacht wird (10 ObS 78/15s). Was § 294 pauschal erfasst,
    bleibt außer Betracht. `none`: nicht beurteilt.
    @key 10008147/p292/abs4/lite -/
def unterhaltImNettoeinkommen (q : Unterhaltsquelle) (tatsaechlichMonat : Nat) (missbraeuchlich : Wertung) (entgangen : Nat) :
    Option Nat :=
  match q with
  | .elternImHaushalt ja => some 0
  | .elternImHaushalt _ => none
  | .andere =>
    match missbraeuchlich with
    | nein => some tatsaechlichMonat
    | ja => some (tatsaechlichMonat + entgangen)
    | offen => if entgangen = 0 then some tatsaechlichMonat else none

/-- Befund: Unterhalt von anderen zählt mit dem tatsächlichen Betrag, bei rechtsmissbräuchlichem Verzicht auch mit dem
    entgangenen; der gesetzliche Unterhalt der Eltern im Haushalt zählt nicht, weil § 294 ihn pauschal erfasst. -/
theorem asvg_fremder_unterhalt_zaehlt :
    (∀ x y, unterhaltImNettoeinkommen .andere x nein y = some x) ∧
    unterhaltImNettoeinkommen .andere 0 ja 30000 = some 30000 ∧ unterhaltImNettoeinkommen .andere 10000 ja 30000 = some 40000 ∧
    unterhaltImNettoeinkommen .andere 0 offen 30000 = none ∧ unterhaltImNettoeinkommen .andere 10000 offen 0 = some 10000 ∧
    unterhaltImNettoeinkommen (.elternImHaushalt ja) 30000 nein 0 = some 0 ∧
    unterhaltImNettoeinkommen (.elternImHaushalt nein) 30000 nein 0 = none ∧
    unterhaltImNettoeinkommen (.elternImHaushalt offen) 30000 nein 0 = none := by
  refine ⟨fun _ _ => rfl, by decide, by decide, by decide, by decide, by decide, by decide, by decide⟩

/-- § 294 Abs 1 Schlussteil und Abs 2: Hundertsatz in Promille je Elternteil: 125, je weiteren Unterhaltsberechtigten 20 weniger.
    @key 10008147/p294/abs2 -/
def hundertsatzPromille (weitereBerechtigte : Nat) : Nat := 125 - 20 * weitereBerechtigte

theorem asvg_hundertsatz_minderung :
    hundertsatzPromille 0 = 125 ∧ hundertsatzPromille 1 = 105 ∧ hundertsatzPromille 6 = 5 ∧ hundertsatzPromille 7 = 0 := by decide

/-- § 294 Abs 1 Schlussteil: Pauschale Zurechnung für einen Elternteil im Haushalt, gleichviel ob er zahlt, gemindert, soweit
    ihm danach weniger als der Richtsatz `richtsatzB` (§ 293 Abs 1 lit b) bliebe. Eingaben in Cent, Ergebnis in Tausendsteln
    eines Cents (nichts wird gerundet).
    @key 10008147/p294/abs1/satz1
    @key 10008147/p294/abs1/litc
    @key 10008147/p294/abs1/s1/satz1
    @key 10008147/p294/abs1/s1/satz2 -/
def zurechnung (netto weitere richtsatzB : Nat) : Nat :=
  let roh := netto * hundertsatzPromille weitere
  let bleibt := netto * 1000 - roh
  let fehlbetrag := richtsatzB * 1000 - bleibt
  roh - fehlbetrag

/-- Befund: 2 000 Euro Netto eines Elternteils ergeben 250 Euro Zurechnung; bei 1 500 Euro Netto bleiben ihm nach 12,5 vH
    1 312,50 Euro, weniger als der Richtsatz 2027, und die Zurechnung sinkt um die Differenz; liegt das Netto unter dem
    Richtsatz, ist sie 0. -/
theorem asvg_unterhalt_eltern_pauschal :
    zurechnung 200000 0 135157 = 25000000 ∧ zurechnung 150000 0 135157 = (150000 - 135157) * 1000 ∧
    zurechnung 135000 0 135157 = 0 ∧ zurechnung 200000 1 135157 = 21000000 ∧ zurechnung 154465 0 135157 = 19308000 ∧
    zurechnung 154466 0 135157 = 154466 * 125 ∧ zurechnung 154465 0 135157 < 154465 * 125 := by
  decide

/-- Was bei der Zurechnung zählt. -/
inductive Anrechnung where
  /-- Kein gesetzlicher Unterhaltsanspruch, keine Zurechnung nach § 294. -/
  | keine
  /-- Die pauschale Zurechnung des Abs 1 (in Tausendsteln eines Cents). -/
  | pauschal (tausendstelCent : Nat)
  /-- Ein Vierzehntel des im Jahr tatsächlich Zugeflossenen: ganze Cent und Rest in Vierzehnteln eines Cents. -/
  | vierzehntel (cent vierzehntelCent : Nat)
  deriving DecidableEq, Repr

/-- § 294 Abs 1 und 3: Ohne gesetzlichen Unterhaltsanspruch gegen die Eltern keine Zurechnung. Sonst bei uneinbringlicher,
    aussichtslos oder unzumutbar zu verfolgender Forderung ein Vierzehntel des jährlich tatsächlich Zugeflossenen, sonst die
    pauschale Zurechnung `pauschal`. `none`: nicht beurteilt.
    @key 10008147/p294/abs3 -/
def anrechnung (gesetzlicherAnspruch : Wertung) (pauschal : Nat) (uneinbringlich aussichtslos unzumutbar : Wertung)
    (jahresZufluss : Nat) : Option Anrechnung :=
  match gesetzlicherAnspruch with
  | nein => some .keine
  | offen => none
  | ja =>
    match Wertung.oder uneinbringlich (Wertung.oder aussichtslos unzumutbar) with
    | ja => some (.vierzehntel (jahresZufluss / 14) (jahresZufluss % 14))
    | nein => some (.pauschal pauschal)
    | offen => none

theorem asvg_uneinbringlich_ein_vierzehntel :
    anrechnung ja 25000000 ja nein nein 140000 = some (.vierzehntel 10000 0) ∧
    anrechnung ja 25000000 nein ja nein 0 = some (.vierzehntel 0 0) ∧
    anrechnung ja 25000000 nein nein ja 140005 = some (.vierzehntel 10000 5) ∧
    anrechnung ja 25000000 nein nein nein 140000 = some (.pauschal 25000000) ∧
    anrechnung ja 25000000 offen nein nein 140000 = none ∧
    anrechnung ja 25000000 offen ja nein 140000 = some (.vierzehntel 10000 0) ∧
    anrechnung nein 25000000 nein nein nein 140000 = some .keine ∧
    anrechnung offen 25000000 nein nein nein 140000 = none := by decide

/-- § 297 Satz 1: Verwaltungshilfe der Sozialhilfe ‚kann‘ der Träger nutzen, wenn nicht schon sein bekanntes Einkommen den
    Richtsatz übersteigt.
    @key 10008147/p297/t1/satz1 -/
def verwaltungshilfeErlaubt (bekanntesEinkommenUeberRichtsatz : Bool) : Wertung :=
  if bekanntesEinkommenUeberRichtsatz then nein else ja

theorem asvg_verwaltungshilfe : verwaltungshilfeErlaubt true = nein ∧ verwaltungshilfeErlaubt false = ja := by decide

end AustrianLawLean.ASVG.AusgleichszulageAnspruch
