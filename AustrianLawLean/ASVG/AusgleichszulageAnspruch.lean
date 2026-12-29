import AustrianLawLean.ASVG.Beitragsgrundlage
import AustrianLawLean.Grundlagen.Wertung

/-!
# Ausgleichszulage: Anspruch und Anrechnung von Unterhalt (§§ 292, 294, 295, 297, 299 ASVG)

Fassung: RIS, geltende Fassung am 29. Dezember 2026, CC BY 4.0, ASVG (Gesetzesnummer `10008147`): § 292 (`NOR40270819`), § 294
(`NOR40270821`), § 295 (`NOR12093820`), § 297 (`NOR12093822`), § 299 (`NOR12093824`). Gerechnet wird der Stand 2026 und 2027.

Zitate:
* **§ 292 Abs 1 ASVG:** „so hat der Pensionsberechtigte, solange er seinen rechtmäßigen, gewöhnlichen Aufenthalt im Inland hat“
* **§ 292 Abs 4 lit e ASVG:** „Bezüge aus Unterhaltsansprüchen privater Art, die nach § 294 berücksichtigt werden;“
* **§ 292 Abs 14 ASVG:** „so ist ein Verfahren zur Entziehung der Ausgleichszulage einzuleiten.“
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
* **OGH RS0125163** (`ECLI:AT:OGH0002:2009:RS0125163`): »auch § 89 Abs 1 Z 1 ASVG über das Ruhen der Leistungsansprüche aus der Pensionsversicherung im Fall einer Strafhaft anzuwenden.«

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **Rundung:** § 294 sagt nichts zum Runden der 12,5 vH und des Vierzehntels. Das Modell rechnet ungerundet.

## Befunde

* **Elternunterhalt (`asvg_unterhalt_eltern_pauschal`):** Leben die Eltern mit im Haushalt, werden pauschal 12,5 vH ihres
  Nettoeinkommens angerechnet, je weiteren Unterhaltsberechtigten 2 Prozentpunkte weniger, gleichviel, ob sie zahlen.
* **Unterhalt von anderen (`asvg_fremder_unterhalt_zaehlt`):** Andere private Unterhaltszahlungen zählen mit dem, was tatsächlich
  fließt, als Einkommen.

## Annahmen und Lesarten

* Die 2 vH des Abs 2 sind Prozentpunkte des Hundertsatzes (aus 12,5 werden je Person 10,5, 8,5 und so fort, nie unter 0).
* Der Richtsatz nach lit b ist Eingabe (2026 1 308,39 und 2027 1 351,57 Euro); Beträge in Cent, die Zurechnung in Tausendsteln eines Cents.
* Lit a und b des Abs 1 (Ehegatten, frühere Ehegatten) hat der VfGH aufgehoben (BGBl. I Nr. 67/2000 und 37/2001); für sie gibt es
  keinen Pauschalansatz mehr.

## Mutation

Der eine Überlebende vertauscht die Argumente des ‚oder‘ in `anrechnung`; das Ergebnis ist gleich.

Keine Rechtsauskunft. Siehe README.

## Nicht modelliert

* @nicht-modelliert 10008147/p292/abs2: Einkommen des Partners im Haushalt: Eingabe im Nettoeinkommen.
* @nicht-modelliert 10008147/p292/abs3: Außer Satz 1 (dort gerechnet) Bewertung von Sachbezügen: Eingabe im Nettoeinkommen; §§ 292 und 293 stehen in keiner Paketliste.
* @nicht-modelliert 10008147/p292/abs4: Ausnahmen vom Nettoeinkommen außer lit e: Eingabe im Nettoeinkommen; §§ 292 und 293 stehen in keiner Paketliste.
* @nicht-modelliert 10008147/p292/abs5: Land- und forstwirtschaftliches Einkommen: Eingabe; eigenes Folgepaket.
* @nicht-modelliert 10008147/p292/abs7: Land- und forstwirtschaftliches Einkommen: Eingabe; eigenes Folgepaket.
* @nicht-modelliert 10008147/p292/abs8: Übergebene Betriebe: Eingabe; eigenes Folgepaket.
* @nicht-modelliert 10008147/p292/abs9: Ausgedingsleistungen: Eingabe; eigenes Folgepaket.
* @nicht-modelliert 10008147/p292/abs10: Einheitswerte: eigenes Folgepaket.
* @nicht-modelliert 10008147/p292/abs11: Einheitswerte: eigenes Folgepaket.
* @nicht-modelliert 10008147/p292/abs12: Einheitswerte: eigenes Folgepaket.
* @nicht-modelliert 10008147/p292/abs13: Stichtag bei Einheitswerten: eigenes Folgepaket.
* @nicht-modelliert 10008147/p294/abs4/satz2: Aufhebungsvermerk zu Abs 5.
* @nicht-modelliert 10008147/p295/abs1: Verweis auf die Bestimmungen über die Pensionen und das Verfahren; gerechnet in deren Modulen.
* @nicht-modelliert 10008147/p295/abs2: Ausgleichszulage bleibt bei den §§ 90, 95 und 96 außer Betracht; diese Ruhensrechnung kommt mit dem Paket zu diesen Paragraphen.
* @nicht-modelliert 10008147/p297/t1/satz2: Beispiel (‚insbesondere‘) für den Gegenstand der Verwaltungshilfe.
* @nicht-modelliert 10008147/p299/abs1: Ersatz und Bevorschussung zwischen Land und Pensionsversicherungsträger, keine Rechtsfolge für den Bezieher.
* @nicht-modelliert 10008147/p299/abs2: Bundesbeteiligung nach dem Finanzausgleich, keine Rechtsfolge für den Bezieher.
* @nicht-modelliert 10008147/p299/abs3: Aufteilung auf die Sozialhilfeträger, keine Rechtsfolge für den Bezieher.
* @nicht-modelliert 10008147/p299/abs4: Verordnungsermächtigung.
-/

-- Modultabelle: §§ 292, 294, 295, 297, 299 ASVG, OGH RS0009545 | `asvg_unterhalt_eltern_pauschal`, `asvg_fremder_unterhalt_zaehlt`, `asvg_auslandsaufenthalt_offen`

set_option autoImplicit false

namespace AustrianLawLean.ASVG.AusgleichszulageAnspruch

open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-- § 292 Abs 1: Anspruch dem Grunde nach (Beträge in Cent je Monat): nur, wenn Pension, Nettoeinkommen und die Beträge des § 294
    zusammen unter dem Richtsatz bleiben, und solange der rechtmäßige, gewöhnliche Aufenthalt im Inland besteht.
    @key 10008147/p292/abs1 -/
def anspruch (pension netto unterhalt richtsatz : Nat) (aufenthaltImInland : Wertung) : Wertung :=
  if richtsatz ≤ pension + netto + unterhalt then nein else aufenthaltImInland

/-- Befund: Ob ein längerer Auslandsaufenthalt den gewöhnlichen Aufenthalt beendet, bleibt offen; ohne rechtmäßigen, gewöhnlichen
    Aufenthalt gibt es nie eine Ausgleichszulage. -/
theorem asvg_auslandsaufenthalt_offen :
    (∀ p n u r, anspruch p n u r nein = nein) ∧ anspruch 90000 0 0 135157 offen = offen ∧
    anspruch 90000 0 0 135157 ja = ja ∧ anspruch 135156 0 0 135157 ja = ja ∧ anspruch 135157 0 0 135157 ja = nein ∧
    anspruch 100000 20000 15157 135157 ja = nein := by
  refine ⟨?_, by decide, by decide, by decide, by decide, by decide⟩
  intro p n u r; simp [anspruch]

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
  | elternImHaushalt
  | andere
  deriving DecidableEq, Repr

/-- § 292 Abs 3 Satz 1 und Abs 4 lit e: Was von tatsächlich fließendem privatem Unterhalt (Cent je Monat) als Nettoeinkommen
    zählt; Zahlungen, die § 294 pauschal erfasst, bleiben außer Betracht.
    @key 10008147/p292/abs3/satz1
    @key 10008147/p292/abs4/lite -/
def unterhaltImNettoeinkommen (q : Unterhaltsquelle) (tatsaechlichMonat : Nat) : Nat :=
  match q with
  | .elternImHaushalt => 0
  | .andere => tatsaechlichMonat

/-- Befund: Unterhalt von anderen als den Eltern im Haushalt zählt mit dem tatsächlichen Betrag, der der Eltern nicht. -/
theorem asvg_fremder_unterhalt_zaehlt :
    (∀ x, unterhaltImNettoeinkommen .andere x = x) ∧ (∀ x, unterhaltImNettoeinkommen .elternImHaushalt x = 0) :=
  ⟨fun _ => rfl, fun _ => rfl⟩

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
  /-- Die pauschale Zurechnung des Abs 1 (in Tausendsteln eines Cents). -/
  | pauschal (tausendstelCent : Nat)
  /-- Nur ein Vierzehntel dessen, was im Jahr tatsächlich zufließt (Cent je Jahr). -/
  | einVierzehntelVon (jahresZufluss : Nat)
  deriving DecidableEq, Repr

/-- § 294 Abs 3: Zurechnung bei uneinbringlicher, aussichtslos oder unzumutbar zu verfolgender Forderung: ein Vierzehntel des
    jährlich tatsächlich Zugeflossenen; sonst die pauschale Zurechnung `pauschal`. `none`: die Voraussetzungen sind nicht
    beurteilt.
    @key 10008147/p294/abs3 -/
def anrechnung (pauschal : Nat) (uneinbringlich aussichtslos unzumutbar : Wertung) (jahresZufluss : Nat) : Option Anrechnung :=
  match Wertung.oder uneinbringlich (Wertung.oder aussichtslos unzumutbar) with
  | ja => some (.einVierzehntelVon jahresZufluss)
  | nein => some (.pauschal pauschal)
  | offen => none

theorem asvg_uneinbringlich_ein_vierzehntel :
    anrechnung 25000000 ja nein nein 140000 = some (.einVierzehntelVon 140000) ∧
    anrechnung 25000000 nein ja nein 0 = some (.einVierzehntelVon 0) ∧
    anrechnung 25000000 nein nein ja 140000 = some (.einVierzehntelVon 140000) ∧
    anrechnung 25000000 nein nein nein 140000 = some (.pauschal 25000000) ∧
    anrechnung 25000000 offen nein nein 140000 = none ∧
    anrechnung 25000000 offen ja nein 140000 = some (.einVierzehntelVon 140000) := by decide

/-- § 294 Abs 4: Nettoeinkommen des Partners im Haushalt (Cent je Monat): der nachgewiesene Betrag, sonst 30 mal die
    Höchstbeitragsgrundlage je Tag `hbgTag`.
    @key 10008147/p294/abs4/satz1 -/
def partnerEinkommen (nachgewiesen : Option Nat) (hbgTag : Nat) : Nat := nachgewiesen.getD (30 * hbgTag)

theorem asvg_partner_ohne_nachweis :
    partnerEinkommen none Beitragsgrundlage.hbgTag2027 = 741000 ∧ partnerEinkommen none Beitragsgrundlage.hbgTag2026 = 693000 ∧
    partnerEinkommen (some 90000) Beitragsgrundlage.hbgTag2027 = 90000 ∧ partnerEinkommen (some 0) 24700 = 0 := by decide

/-- § 297 Satz 1: Verwaltungshilfe der Sozialhilfe ‚kann‘ der Träger nutzen, wenn nicht schon sein bekanntes Einkommen den
    Richtsatz übersteigt.
    @key 10008147/p297/t1/satz1 -/
def verwaltungshilfeErlaubt (bekanntesEinkommenUeberRichtsatz : Bool) : Wertung :=
  if bekanntesEinkommenUeberRichtsatz then nein else ja

theorem asvg_verwaltungshilfe : verwaltungshilfeErlaubt true = nein ∧ verwaltungshilfeErlaubt false = ja := by decide

end AustrianLawLean.ASVG.AusgleichszulageAnspruch
