import AustrianLawLean.AVG.Fristen
import AustrianLawLean.Grundlagen.Wertung

/-!
# Nationalratswahl: Ausschluss vom Wahlrecht wegen gerichtlicher Verurteilung (§ 22 NRWO 1992)

Fassung: RIS, geltende Fassung am 27. Dezember 2026 (§ 22 `NOR40129345`, Nationalrats-Wahlordnung 1992, Gesetzesnummer
10001199). Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

§ 22 Abs 1 NRWO 1992: „(1) Wer durch ein inländisches Gericht wegen einer 1. nach dem 14., 15., 16., 17., 18., 24. oder 25.
Abschnitt des Besonderen Teils des Strafgesetzbuches – StGB strafbaren Handlung; 2. strafbaren Handlung gemäß §§ 278a bis
278e StGB; 3. strafbaren Handlung gemäß dem Verbotsgesetz 1947; 4. in Zusammenhang mit einer Wahl, einer Volksabstimmung,
einer Volksbefragung oder einem Volksbegehren begangenen strafbaren Handlung nach dem 22. Abschnitt des Besonderen Teils
des StGB zu einer nicht bedingt nachgesehenen Freiheitsstrafe von mindestens einem Jahr oder wegen einer sonstigen mit
Vorsatz begangenen strafbaren Handlung zu einer nicht bedingt nachgesehenen Freiheitsstrafe von mehr als fünf Jahren
rechtskräftig verurteilt wird, kann vom Gericht (§ 446a StPO) unter Zugrundelegung der Umstände des Einzelfalls vom
Wahlrecht ausgeschlossen werden.“

§ 22 Abs 2 NRWO 1992: „(2) Der Ausschluss vom Wahlrecht beginnt mit Rechtskraft des Urteils und endet, sobald die Strafe
vollstreckt ist und mit Freiheitsentziehung verbundene vorbeugende Maßnahmen vollzogen oder weggefallen sind; ist die Strafe
nur durch Anrechnung einer Vorhaft verbüßt worden, so endet der Ausschluss mit Rechtskraft des Urteils. Fällt das Ende des
Ausschlusses vom Wahlrecht in die Zeit nach dem Stichtag, so kann bis zum Ende des Einsichtszeitraums (§ 25 Abs. 1) die
Aufnahme in das Wählerverzeichnis begehrt werden.“

## Geltungsbeginn

§ 22 gilt in der heutigen Fassung seit 1. Oktober 2011 (BGBl. I Nr. 43/2011, § 129 Abs 2). Für Urteile, die davor
rechtskräftig wurden, gilt nach VfGH WIV4/2016 (unten) nicht die Ermessensentscheidung; `ausschluss` verlangt dort die
Voraussetzungen der alten Fassung (`NOR12013919`: ‚mit Vorsatz‘, ‚mehr als einjährige Freiheitsstrafe‘) und der neuen, ohne
Gerichtsausspruch. Die alte Fassung ließ den Ausschluss sechs Monate nach der Vollstreckung enden; in diesem Fenster gibt
`besteht` für alte Urteile `offen`.

## Lesarten

* Z 1 bis 4 verlangen die Freiheitsstrafe von mindestens einem Jahr (zwölf Monaten), ‚sonstige‘ Taten Vorsatz und mehr als
  fünf Jahre (sechzig Monate). Gezählt werden volle Monate der Strafe, die nicht bedingt nachgesehen sind.
* Bei einer teilbedingten Strafe, deren Gesamtmaß die Schwelle erreicht, deren unbedingter Teil aber nicht, ist offen, ob eine
  „nicht bedingt nachgesehene[…] Freiheitsstrafe“ in diesem Maß vorliegt.
* Das Ende des Ausschlusses ist als Tag eingegeben, an dem Strafe und Maßnahmen erledigt sind. Am selben Tag ist offen, ob der
  Ausschluss noch besteht („sobald“). Ob das Ende nach dem Stichtag die Aufnahme auch dann erlaubt, wenn es erst nach dem
  Einsichtszeitraum oder noch bevorsteht, sagt der Text nicht.
* Maßgeblich für die Wahl ist der Zustand am Stichtag (§ 21 Abs 2); das Modell beurteilt den Tag, den der Aufrufer nennt.

## Rechtsprechung

Abgefragt am 27. Dezember 2026 beim VfGH (`NRWO §22`: 6 Treffer).

* VfGH WIV4/2016, WIV1/2017, 2. März 2017, zur Übergangslage:
  `ECLI:AT:VFGH:2017:WIV4.2016`: »Auf Personen, die nach dem 01.10.2011 gerichtlich verurteilt wurden, gelangt das neue Regime der §22 NRWO bzw §3 EuWEG zur Anwendung.«
  Für vorher Verurteilte, auf die die neuen Gründe zutrafen:
  `ECLI:AT:VFGH:2017:WIV4.2016`: »Sie sind daher weiterhin vom Wahlrecht ausgeschlossen.«
* VfGH G319/2018, 28. Februar 2019 (`ECLI:AT:VFGH:2019:G319.2018`): keine Verletzung von Art 3 des 1. ZPEMRK durch die
  Einzelfallentscheidung.

## Befunde

* Ein Delikt der Z 1 bis 4 reicht schon ab zwölf unbedingten Monaten, ein anderes Vorsatzdelikt erst ab 61
  (`schwellen`); eine fahrlässige Tat nie (`fahrlaessig_nie`).
* Auch bei erfüllten Voraussetzungen schließt nur das Gericht aus (Urteile ab dem 1. Oktober 2011): Ohne Ausspruch kein
  Ausschluss (`ohne_ausspruch_kein_ausschluss`).

## Nicht modelliert

* Die Gesamtstrafe wegen mehrerer Taten verschiedener Gruppen und die bedingte Nachsicht der Rechtsfolge (§ 44 StGB).
* Nachsicht, Erlöschen und Ausschluss der Rechtsfolgen nach der alten Fassung (§ 22 Abs 2 in `NOR12013919`).
* § 446a StPO (Verfahren) und der Ausschluss von der Wählbarkeit (Art 26 Abs 5 B-VG).

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: § 22 NRWO 1992: Ausschluss vom Wahlrecht | `schwellen`, `ohne_ausspruch_kein_ausschluss`

namespace AustrianLawLean.NRWO.Ausschluss

open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- Die Tat, soweit § 22 Abs 1 sie unterscheidet. -/
inductive Delikt where
  /-- Besonderer Teil des StGB, Abschnitt `abschnitt` (ohne §§ 278a bis 278e). -/
  | stgb (abschnitt : Nat) (vorsatz : Bool)
  /-- Z 2: §§ 278a bis 278e StGB. -/
  | organisationTerror
  /-- Z 3: Verbotsgesetz 1947. -/
  | verbotsgesetz
  /-- Z 4: 22. Abschnitt, im Zusammenhang mit Wahl, Abstimmung, Befragung oder Volksbegehren. -/
  | wahlstraftat
  /-- Sonstige Tat, etwa nach einem Nebengesetz. -/
  | sonstige (vorsatz : Bool)
  deriving DecidableEq, Repr

/-- § 22 Abs 1 Z 1 bis 4: fällt die Tat in die erste Gruppe?
    @key 10001199/p22/abs1 -/
def katalogtat : Delikt → Bool
  | .stgb a _ => [14, 15, 16, 17, 18, 24, 25].contains a
  | .organisationTerror => true
  | .verbotsgesetz => true
  | .wahlstraftat => true
  | .sonstige _ => false

/-- Vorsätzlich (für die ‚sonstigen‘ Taten). -/
def vorsaetzlich : Delikt → Bool
  | .stgb _ v => v
  | .sonstige v => v
  | _ => true

/-- Die verhängte Freiheitsstrafe in vollen Monaten: gesamt und der Teil, der nicht bedingt nachgesehen ist. -/
structure Strafe where
  gesamtMonate : Nat
  unbedingtMonate : Nat
  deriving DecidableEq, Repr

/-- Mindestmonate: zwölf bei Katalogtaten, sonst mehr als sechzig, also 61. -/
def schwelleMonate (d : Delikt) : Nat := if katalogtat d then 12 else 61

/-- § 22 Abs 1: die Voraussetzungen für den Ausschluss durch ein inländisches Gericht: Tat und Maß der rechtskräftigen
    Verurteilung. `offen` bei teilbedingter Strafe, die nur insgesamt die Schwelle erreicht. -/
def voraussetzungen (inlaendischesGericht rechtskraeftig : Bool) (d : Delikt) (s : Strafe) : Wertung :=
  if !inlaendischesGericht || !rechtskraeftig || (!katalogtat d && !vorsaetzlich d) then .nein
  else if schwelleMonate d ≤ s.unbedingtMonate then .ja
  else if schwelleMonate d ≤ s.gesamtMonate && 0 < s.unbedingtMonate then .offen
  else .nein

/-- § 129 Abs 2: erster Tag, ab dem die heutige Fassung gilt: 1. Oktober 2011, als Tageszahl. -/
def inkrafttreten : Nat := AVG.Fristen.tagNr 2011 10 1

/-- § 22 Abs 1 in der Fassung vor dem 1. Oktober 2011 (`NOR12013919`), soweit er für die Übergangsfälle zählt: Vorsatz und
    „eine[…] mehr als einjährige[…] Freiheitsstrafe“, bedingt nachgesehene Teile nicht. -/
def alteVoraussetzungen (d : Delikt) (s : Strafe) : Wertung :=
  if !vorsaetzlich d then .nein
  else if 12 < s.unbedingtMonate then .ja
  else if 12 < s.gesamtMonate && 0 < s.unbedingtMonate then .offen
  else .nein

/-- § 22 Abs 1: der Ausschluss durch das am Tag `urteil` rechtskräftige Urteil. Ab dem 1. Oktober 2011 nur mit Ausspruch des
    Gerichts (`ausgesprochen`). Für ältere Urteile nach VfGH WIV4/2016 ohne Ausspruch, wenn die alten und die neuen
    Voraussetzungen zutreffen. Nachsicht und Erlöschen der Rechtsfolgen nach altem Recht sind nicht gerechnet.
    @key 10001199/p22/abs1 -/
def ausschluss (inlaendischesGericht : Bool) (urteil : Nat) (ausgesprochen : Bool) (d : Delikt) (s : Strafe) : Wertung :=
  if urteil < inkrafttreten then
    match alteVoraussetzungen d s, voraussetzungen inlaendischesGericht true d s with
    | .nein, _ => .nein
    | _, .nein => .nein
    | .ja, .ja => .ja
    | _, _ => .offen
  else if ausgesprochen then voraussetzungen inlaendischesGericht true d s
  else .nein

/-- Der Tag sechs Monate nach `t` (alte Fassung: „Dieser Ausschluß endet nach sechs Monaten“). -/
def sechsMonateNach (t : Nat) : Nat :=
  AVG.Fristen.Datum.toTag (AVG.Fristen.plusMonate (AVG.Fristen.Datum.ofTag t) 6)

/-- § 22 Abs 2 Satz 1: Besteht der Ausschluss am Tag `tag`? `urteil`: Rechtskraft; `erledigt`: der Tag, an dem Strafe
    vollstreckt und Maßnahmen vollzogen oder weggefallen sind (`none`: noch nicht); `nurVorhaft`: die Strafe ist nur durch
    Anrechnung der Vorhaft verbüßt, dann endet der Ausschluss mit Rechtskraft (auch wenn noch eine Maßnahme läuft: Lesart).
    Vorausgesetzt ist, dass das Gericht den Ausschluss ausgesprochen hat (`ausschluss` ergibt für das Urteil `ja`).
    Bei Urteilen vor dem 1. Oktober 2011 ist in den sechs Monaten nach dem Ende (alte Fassung) offen, ob er noch besteht.
    @key 10001199/p22/abs2/satz1 -/
def besteht (urteil : Nat) (erledigt : Option Nat) (nurVorhaft : Bool) (tag : Nat) : Wertung :=
  if tag < urteil then .nein
  else
    let alt := urteil < inkrafttreten
    if nurVorhaft then
      if alt && tag ≤ sechsMonateNach urteil then .offen else .nein
    else match erledigt with
    | none => .ja
    | some e =>
        if tag < e then .ja
        else if tag == e || (alt && tag ≤ sechsMonateNach e) then .offen
        else .nein

/-- § 22 Abs 2 Satz 2: Kann am Tag `tag` noch die Aufnahme in das Wählerverzeichnis begehrt werden, weil das Ende des
    Ausschlusses nach dem Stichtag liegt? `none` in `erledigt`: Der Ausschluss dauert an. `ja`: Ende nach dem Stichtag,
    schon eingetreten, Begehren bis zum Ende des Einsichtszeitraums. `offen`: Das Ende liegt noch nach `tag`.
    `offen` auch, wenn kein Ende eingegeben ist, und bei einem Ende am Stichtag selbst (der Text sagt „nach dem Stichtag“,
    und `besteht` lässt diesen Tag offen). `nein`, wenn das Ende vor dem Stichtag liegt: Dann ist die Person nach Satz 1 nicht
    mehr ausgeschlossen; der Berichtigungsantrag (§ 28) bleibt.
    @key 10001199/p22/abs2/satz2 -/
def aufnahmeBegehrbar (stichtag einsichtsEnde : Nat) (erledigt : Option Nat) (tag : Nat) : Wertung :=
  if einsichtsEnde < tag then .nein
  else match erledigt with
    | none => .offen
    | some e => if e < stichtag then .nein else if e == stichtag then .offen else if e ≤ tag then .ja else .offen

/-- Beide Schwellen beidseitig: zwölf Monate bei Katalogtaten, mehr als fünf Jahre sonst. -/
theorem schwellen :
    voraussetzungen true true .verbotsgesetz ⟨12, 12⟩ = .ja ∧
    voraussetzungen true true .verbotsgesetz ⟨11, 11⟩ = .nein ∧
    voraussetzungen true true (.sonstige true) ⟨60, 60⟩ = .nein ∧
    voraussetzungen true true (.sonstige true) ⟨61, 61⟩ = .ja ∧
    voraussetzungen true true (.stgb 14 true) ⟨12, 12⟩ = .ja ∧
    voraussetzungen true true (.stgb 1 true) ⟨12, 12⟩ = .nein ∧
    voraussetzungen true true (.stgb 1 true) ⟨61, 61⟩ = .ja ∧
    voraussetzungen false true .wahlstraftat ⟨24, 24⟩ = .nein ∧
    voraussetzungen true false .organisationTerror ⟨24, 24⟩ = .nein := by decide

/-- Teilbedingte Strafen: bedingt ganz nachgesehen reicht nie, teilweise nachgesehen ist offen. -/
theorem teilbedingt :
    voraussetzungen true true .verbotsgesetz ⟨18, 0⟩ = .nein ∧
    voraussetzungen true true .verbotsgesetz ⟨18, 6⟩ = .offen ∧
    voraussetzungen true true .verbotsgesetz ⟨18, 12⟩ = .ja := by decide

/-- Für jede Strafe: Eine fahrlässige Tat außerhalb des Katalogs schließt nie aus. -/
theorem fahrlaessig_nie (s : Strafe) : voraussetzungen true true (.sonstige false) s = .nein := by
  simp [voraussetzungen, katalogtat, vorsaetzlich]

example : voraussetzungen true true (.sonstige false) ⟨120, 120⟩ = .nein := fahrlaessig_nie _

/-- Für jedes Urteil ab dem 1. Oktober 2011 und jede Tat: Ohne Ausspruch des Gerichts kein Ausschluss. -/
theorem ohne_ausspruch_kein_ausschluss (i : Bool) (u : Nat) (h : inkrafttreten ≤ u) (d : Delikt) (s : Strafe) :
    ausschluss i u false d s = .nein := by
  have h' : ¬ u < inkrafttreten := by omega
  simp [ausschluss, h']

/-- Grenze des 1. Oktober 2011: davor schließt auch ohne Ausspruch aus, ab diesem Tag nicht. -/
theorem nrwo_uebergang_grenze :
    ausschluss true (inkrafttreten - 1) false .verbotsgesetz ⟨24, 24⟩ = .ja ∧
    ausschluss true inkrafttreten false .verbotsgesetz ⟨24, 24⟩ = .nein ∧
    ausschluss true inkrafttreten true .verbotsgesetz ⟨24, 24⟩ = .ja := by decide

/-- Ältere Urteile brauchen auch die alten Voraussetzungen: mehr als zwölf unbedingte Monate und Vorsatz. -/
theorem alte_schwellen :
    ausschluss true (inkrafttreten - 1) false .verbotsgesetz ⟨12, 12⟩ = .nein ∧
    ausschluss true (inkrafttreten - 1) false .verbotsgesetz ⟨13, 13⟩ = .ja ∧
    ausschluss true (inkrafttreten - 1) false (.stgb 24 false) ⟨24, 24⟩ = .nein ∧
    ausschluss true (inkrafttreten - 1) false .verbotsgesetz ⟨18, 12⟩ = .offen ∧
    ausschluss true (inkrafttreten - 1) false (.sonstige true) ⟨60, 60⟩ = .nein ∧
    ausschluss false (inkrafttreten - 1) false .verbotsgesetz ⟨24, 24⟩ = .nein := by decide

/-- Altes Urteil, Strafe am 1. März 2012 erledigt: bis 1. September 2012 offen, danach nicht mehr ausgeschlossen. -/
theorem altes_ende :
    let u := AVG.Fristen.tagNr 2010 5 3
    let e := AVG.Fristen.tagNr 2012 3 1
    besteht u (some e) false (AVG.Fristen.tagNr 2012 9 1) = .offen ∧
    besteht u (some e) false (AVG.Fristen.tagNr 2012 9 2) = .nein := by decide

/-- Für jeden Zeitraum ab dem 1. Oktober 2011: Der Ausschluss beginnt mit der Rechtskraft, endet nach dem Erledigungstag, und bei bloßer
    Vorhaftanrechnung besteht er nicht. -/
theorem dauer (u e : Nat) (h : u < e) (hn : inkrafttreten ≤ u) :
    besteht u (some e) false u = .ja ∧ besteht u (some e) false (e - 1) = .ja ∧ besteht u (some e) false e = .offen ∧
    besteht u (some e) false (e + 1) = .nein ∧ besteht u none false (e + 1) = .ja ∧ besteht u none true u = .nein := by
  have h0 : ¬ u < inkrafttreten := by omega
  have h1 : ¬ e - 1 < u := by omega
  have h2 : e - 1 < e := by omega
  have h3 : ¬ e < u := by omega
  have h4 : ¬ e + 1 < u := by omega
  have h5 : ¬ e + 1 < e := by omega
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [besteht, h, h0, h1, h2, h3, h4, h5]

example : besteht 10 (some 20) false 9 = .nein := by decide

/-- Die Aufnahme nach dem Stichtag (100) bis zum Ende des Einsichtszeitraums (130). -/
theorem nrwo_aufnahme_faelle :
    aufnahmeBegehrbar 100 130 (some 101) 130 = .ja ∧ aufnahmeBegehrbar 100 130 (some 101) 131 = .nein ∧
    aufnahmeBegehrbar 100 130 (some 100) 120 = .offen ∧ aufnahmeBegehrbar 100 130 (some 99) 120 = .nein ∧ aufnahmeBegehrbar 100 130 (some 125) 120 = .offen ∧
    aufnahmeBegehrbar 100 130 none 120 = .offen := by decide

end AustrianLawLean.NRWO.Ausschluss
