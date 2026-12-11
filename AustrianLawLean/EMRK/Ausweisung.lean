import AustrianLawLean.EMRK.Absolut
import AustrianLawLean.EMRK.Garantien
import AustrianLawLean.FPG.Abschiebung

/-!
# Abschiebung und Ausweisung: Refoulement (Art 2 und 3 EMRK, 6. und 13. ZP), Kollektivausweisung (4. ZP Art 4), Ausweisung rechtmäßig aufhältiger Ausländer (7. ZP Art 1)

Fassung: RIS, geltende Fassung am 11. Dezember 2026, CC BY 4.0. EMRK (BGBl. Nr. 210/1958, Gesetzesnummer 10000308): Art 2 (`NOR12016933`), Art 3 (`NOR12016934`). 4. Zusatzprotokoll (BGBl. Nr. 434/1969, Gesetzesnummer 10000465): Art 4 (`NOR12016887`), § 0 (`NOR11000467`). 7. Zusatzprotokoll (BGBl. Nr. 628/1988, Gesetzesnummer 10000970): Art 1 (`NOR12016965`), § 0 (`NOR11000973`).
Keine kundgemachte künftige Fassung. **Rang:** Die EMRK ist nach ihrem § 0 mit Verfassungsrang ausgestattet; die beiden Zusatzprotokolle tragen im RIS-Kopf die Angabe „Verfassungsbestimmung“.
Im § 0 des 4. Zusatzprotokolls steht ein Vorbehalt Österreichs nur zu Art 3 (Habsburgergesetz), keiner zu Art 4; im § 0 des 7. Zusatzprotokolls stehen Erklärungen Österreichs zu Art 2 und zu den Art 3 und 4 (siehe `EMRK.Rechtsbehelfe` und `EMRK.Doppelbestrafung`), keine zu Art 1.

Zitate:
* **Art 3 EMRK:** „Niemand darf der Folter oder unmenschlicher oder erniedrigender Strafe oder Behandlung unterworfen werden.“ Der Artikel nennt die Abschiebung nicht; dass sie erfasst ist, ist Rechtsprechung (unten).
* **Art 4 des 4. ZP:** „Kollektivausweisungen von Fremden sind nicht zulässig.“
* **Art 1 Abs 1 des 7. ZP:** „Ein Ausländer, der seinen rechtmäßigen Aufenthalt im Hoheitsgebiet eines Staates hat, darf aus diesem nur auf Grund einer rechtmäßig ergangenen Entscheidung ausgewiesen werden; ihm muß gestattet werden, a) Gründe vorzubringen, die gegen seine Ausweisung sprechen, b) seinen Fall prüfen zu lassen und c) sich zu diesem Zweck vor der zuständigen Behörde oder vor einer oder mehreren von dieser Behörde bestimmten Personen vertreten zu lassen.“
* **Art 1 Abs 2 des 7. ZP:** „Ein Ausländer kann vor Ausübung der im Abs. 1 lit. a, b und c genannten Rechte ausgewiesen werden, wenn die Ausweisung im Interesse der öffentlichen Ordnung erforderlich ist oder aus Gründen der nationalen Sicherheit erfolgt.“
* **§ 50 Abs 1 FPG** (`NOR40278241`, siehe `FPG.Abschiebung`): Die Abschiebung ist unzulässig, wenn dadurch Art 2 oder 3 EMRK oder das 6. oder 13. Protokoll verletzt würde.

## Rechtsprechung

* **VfGH E300/2022** (17. 3. 2022, ECLI:AT:VFGH:2022:E300.2022, RIS-Rechtssatz `JFR_20220317_22E00300_01`): Rückkehrer nach Afghanistan wären „einer realen Gefahr einer Verletzung ihrer verfassungsgesetzlich gewährleisteten Rechte gemäß Art2 und 3 EMRK ausgesetzt“; der VfGH hob die Zulässigkeit der Abschiebung auf. Das Modell: Maßstab ist die **reale Gefahr** (`Gefahr`), nicht die Gewissheit.
* **VfGH B711/94** (14. 12. 1994, ECLI:AT:VFGH:1994:B711.1994, VfSlg 13981): Die Frage der drohenden Gefahren könne „nicht lediglich auf Grund einer Auskunft der Vertretungsbehörde jenes Staates, von welchem die behaupteten Gefahren drohen, ernsthaft beurteilt werden“; zu prüfen sei, ob der Beschwerdeführer bei einer Abschiebung „konkret Gefahr liefe, dort - auch ohne daß formell die Todesstrafe verhängt wird - infolge Folter oder unmenschlicher oder erniedrigender Strafe oder Behandlung iS des Art3 EMRK zu Tode zu kommen“ (zur Todesstrafe `EMRK.Leben`).
* Rechtsprechung des EGMR zum Refoulement (Maßstab der „realen Gefahr“, Beweislast, diplomatische Zusicherungen) und zum Begriff der Kollektivausweisung ist hier **nicht geprüft**; zu Art 4 des 4. ZP und zu Art 1 des 7. ZP wurde im RIS keine einschlägige VfGH-Entscheidung gefunden (Abfragen `ris.py judikatur "EMRK 4. ZP Art4"` und `"EMRK 7. ZP Art1"` mit Gericht Vfgh: keine Rechtssätze, die den Wortlaut dieser Artikel auslegen).

## Modell

* `Gefahr` führt die drei Hindernisgründe des § 50 Abs 1 FPG, soweit sie aus der EMRK und den Protokollen kommen, als Wertungen: reale Gefahr der Folter oder unmenschlichen Behandlung (Art 3), der Lebensgefahr (Art 2), der Todesstrafe (6. und 13. ZP, Art 85 B-VG). `pruefeGefahr` ist ein Kleene-„oder“: eine feststehende Gefahr genügt für `verboten`.
* `unzulaessig50` verbindet das mit der Bool-Rechenregel in `FPG.Abschiebung` (`unzulaessigNach50`), **ohne sie zu verändern**: Deren Feld `verletzungArt2Art3` wird nur aus einer feststehenden Gefahr gefüllt; solange die Gefahr offen ist, bleibt die Abschiebung `offen`, außer ein anderer Sperrgrund des § 50 steht fest.
* `Kollektiv` (4. ZP Art 4) und `Ausweisung7` (7. ZP Art 1) sind Wertungen ohne Zahlen.

## Wertungen und Offen-Ausgang (AGENTS.md 3.2)

* **Die Voreinstellung jeder Wertung ist `offen`.** Ob die Gefahr „real“ ist, ob eine Ausweisung „kollektiv“ ist, ob ein Aufenthalt „rechtmäßig“ und eine Entscheidung „rechtmäßig ergangen“ ist, entscheidet das Gericht oder die Behörde im Einzelfall.
* **Ein feststehendes `ja` bei einer Gefahr schlägt jedes `offen` bei den anderen** (`gefahr_ja_schlaegt_offen`): `verboten`. **`keinHindernis` gibt es nur, wenn alle drei Gefahren `nein` sind** (`keinHindernis_iff`); es heißt nur: kein Hindernis nach Art 2 und 3 EMRK und den Protokollen, **nicht, dass die Abschiebung zulässig ist** (§ 50 Abs 2 und 3 FPG, die Duldung nach § 46a und die Rückkehrentscheidung nach § 9 BFA-VG bleiben davon unberührt).
* **`unzulaessig50`** ist eine Wertung: `ja` (unzulässig) bei einer feststehenden Gefahr oder einem anderen feststehenden Sperrgrund, `nein` nur, wenn alle drei Gefahren `nein` sind und kein anderer Sperrgrund besteht, sonst `offen` (`unzulaessig50_nein_iff`). Ein `offen` liest ein Aufrufer nie als „zulässig“: Die Abschiebung ist dann nicht entschieden (`offen_gefahr_nie_zulaessig`).
* **`pruefeKollektiv` und `pruefeAusweisung7`:** Ein feststehendes `nein` (ein Fremder wird nicht kollektiv ausgewiesen; der Ausländer hat keinen rechtmäßigen Aufenthalt) ergibt `nichtBetroffen`; ein feststehender Mangel (`nein` bei Entscheidung oder einem Recht ohne Ausnahme) ergibt `verletzt` und schlägt jedes `offen`; **`gewahrt` heißt nur, dass alle in der Liste genannten Garantien `ja` sind** (`EMRK.Garantien.gewahrt_iff`).

## Befunde

* **Ohne Abwägung (`verboten_ohne_abwaegung`):** Die Prüfung der Gefahr hat kein Feld für das öffentliche Interesse an der Abschiebung: Eine feststehende Gefahr ergibt `verboten`, gleich welches Interesse besteht (so auch § 50 Abs 1 FPG: „unzulässig“ ohne Ausnahme).
* **Die Bool-Rechenregel der FPG-Module kennt nur ja oder nein (`verletzungArt2Art3 : Bool`); die Wertung unterscheidet zusätzlich „noch nicht entschieden“ (`bruecke_fpg`):** Wer die Gefahr nicht geprüft hat, darf nicht als `false` in die Bool-Regel eintreten. `unzulaessig50` hält das auseinander.
* **Die Ausnahme des Abs 2 (7. ZP Art 1) nimmt nur die Rechte a bis c aus, nicht die rechtmäßige Entscheidung (`ausnahme_nicht_fuer_entscheidung`).** Das ist der Wortlaut: „vor Ausübung der im Abs. 1 lit. a, b und c genannten Rechte“.

## Nicht modelliert

* Der Maßstab der „realen Gefahr“ im Einzelnen (Länderinformationen, Beweislast, Zusicherungen des Zielstaates, interne Fluchtalternative nach EGMR), die Wertung der Todesstrafe in Kriegszeiten.
* Der Begriff der Kollektivausweisung (der Wortlaut „Kollektivausweisungen von Fremden“ definiert ihn nicht; zur Rechtsprechung des EGMR siehe oben), das Verhältnis zu Art 19 Abs 1 GRC.
* Der Aufenthalt in Österreich, der „rechtmäßig“ ist (`FPG`, `NAG`, `AsylG`): die Wertung `rechtmaessigerAufenthalt` nimmt der Aufrufer aus dem Fall. Die Zeit **nach** der Ausweisung: Der Wortlaut des Abs 2 sagt nicht, ob die Rechte danach nachzuholen sind.
* Das Aufschiebungsverbot, das Rechtsmittel gegen die Abschiebung (`EMRK.Rechtsbehelfe`, Art 13 EMRK) und die Haft vor der Abschiebung (`EMRK.Freiheit`, `FPG.Schubhaft`).

## Spannungen

### Art 3 EMRK nennt die Abschiebung nicht, die Rechtsprechung ordnet sie ihm zu
**Art:** Ergänzung

**Wortlaut:** Art 3 EMRK: „Niemand darf der Folter oder unmenschlicher oder erniedrigender Strafe oder Behandlung unterworfen werden.“ (`NOR12016934`)

**Rechtsprechung:** VfGH E300/2022, 17. 3. 2022: Rückkehrer wären „einer realen Gefahr einer Verletzung ihrer verfassungsgesetzlich gewährleisteten Rechte gemäß Art2 und 3 EMRK ausgesetzt“; ebenso B711/94, 14. 12. 1994 (zur Prüfung drohender Folter bei der Abschiebung).

**Modell:** Das Modell folgt der Rechtsprechung: Auch die Abschiebung in einen Staat, in dem die Gefahr droht, ist erfasst (`Gefahr`, `pruefeGefahr`), nicht nur Behandlung im Inland. § 50 Abs 1 FPG sagt das ausdrücklich (`FPG.Abschiebung.unzulaessigNach50`).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.EMRK.Ausweisung

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.EMRK.Garantien (Pruefung)

/-- Die Gefahr bei der Abschiebung in einen Zielstaat, nach den Gründen des § 50 Abs 1 FPG aus der EMRK und den Protokollen. -/
structure Gefahr where
  /-- Reale Gefahr der Folter oder unmenschlichen oder erniedrigenden Behandlung oder Strafe (Art 3 EMRK). -/
  folter : Wertung := .offen
  /-- Reale Gefahr für das Leben (Art 2 EMRK). -/
  leben : Wertung := .offen
  /-- Reale Gefahr der Verurteilung oder Hinrichtung zur Todesstrafe (6. und 13. ZP, Art 85 B-VG). -/
  todesstrafe : Wertung := .offen
  deriving DecidableEq, Repr

/-- Ergebnis der Prüfung der Gefahr. -/
inductive Ergebnis where
  /-- Mindestens eine Gefahr steht fest: Die Abschiebung ist unzulässig. -/
  | verboten
  /-- Alle drei Gefahren sind feststehend `nein`: kein Hindernis nach Art 2, 3 EMRK und den Protokollen (nicht: die Abschiebung ist zulässig). -/
  | keinHindernis
  /-- Nicht entschieden. Weder `verboten` noch `keinHindernis`. -/
  | offen
  deriving DecidableEq, Repr

/-- Die drei Gefahren als Kleene-„oder“. -/
def gefahrWert (g : Gefahr) : Wertung :=
  Wertung.oder g.folter (Wertung.oder g.leben g.todesstrafe)

/-- Prüfung der Gefahr, ohne Abwägung. -/
def pruefeGefahr (g : Gefahr) : Ergebnis :=
  match gefahrWert g with
  | .ja => .verboten
  | .nein => .keinHindernis
  | .offen => .offen

/-- **Satz (verboten genau dann, wenn eine Gefahr feststeht):** -/
theorem verboten_iff (g : Gefahr) :
    pruefeGefahr g = .verboten ↔ g.folter = .ja ∨ g.leben = .ja ∨ g.todesstrafe = .ja := by
  unfold pruefeGefahr gefahrWert
  cases g.folter <;> cases g.leben <;> cases g.todesstrafe <;> simp [Wertung.oder]

/-- **Satz (kein Hindernis genau dann, wenn alle drei Gefahren `nein` sind):** Ein `offen` genügt nie. -/
theorem keinHindernis_iff (g : Gefahr) :
    pruefeGefahr g = .keinHindernis ↔ g.folter = .nein ∧ g.leben = .nein ∧ g.todesstrafe = .nein := by
  unfold pruefeGefahr gefahrWert
  cases g.folter <;> cases g.leben <;> cases g.todesstrafe <;> simp [Wertung.oder]

/-- **Satz (ein feststehendes `ja` schlägt Offen):** Steht eine Gefahr fest, ist das Ergebnis `verboten`, gleich wie die anderen ausfallen. -/
theorem gefahr_ja_schlaegt_offen (g : Gefahr) (h : g.folter = .ja ∨ g.leben = .ja ∨ g.todesstrafe = .ja) :
    pruefeGefahr g = .verboten := (verboten_iff g).2 h

/-- **Satz (die Voreinstellung ist offen):** Ohne Feststellung ist die Gefahr offen, nicht verneint. -/
theorem voreinstellung_offen : pruefeGefahr ({} : Gefahr) = .offen := by decide

/-- **Satz (ohne Abwägung, ausgewiesen):** Das Ergebnis hängt nur von den drei Gefahren ab; es gibt kein Feld für ein öffentliches Interesse an der Abschiebung. -/
theorem verboten_ohne_abwaegung (g h : Gefahr) (h1 : g.folter = h.folter) (h2 : g.leben = h.leben)
    (h3 : g.todesstrafe = h.todesstrafe) : pruefeGefahr g = pruefeGefahr h := by
  unfold pruefeGefahr gefahrWert; rw [h1, h2, h3]

/-- Die Gefahr als Eingabe der Bool-Regel in `FPG.Abschiebung.Zielstaat.verletzungArt2Art3`: `some true` bei feststehender Gefahr, `some false` bei feststehendem Fehlen, `none` (nicht entschieden) bei `offen`. **`none` darf nie als `false` in die Bool-Regel eingehen.** -/
def zuFpg (g : Gefahr) : Option Bool :=
  match pruefeGefahr g with
  | .verboten => some true
  | .keinHindernis => some false
  | .offen => none

/-- Ist die Abschiebung in diesen Zielstaat nach § 50 FPG unzulässig? `z` trägt die übrigen Sperrgründe (§ 50 Abs 2 und 3 FPG); sein Feld `verletzungArt2Art3` wird **ersetzt** durch die Gefahr `g`. `ja`: unzulässig. `nein`: kein Sperrgrund. `offen`: Gefahr nicht entschieden und kein anderer Sperrgrund. -/
def unzulaessig50 (g : Gefahr) (z : FPG.Abschiebung.Zielstaat) : Wertung :=
  match zuFpg g with
  | some b => Wertung.ofBool (FPG.Abschiebung.unzulaessigNach50 { z with verletzungArt2Art3 := b })
  | none =>
    if FPG.Abschiebung.unzulaessigNach50 { z with verletzungArt2Art3 := false } then .ja else .offen

/-- **Satz (Brücke zur Bool-Regel, bestimmte Gefahr):** Ist die Gefahr entschieden, ist `unzulaessig50` genau die Bool-Regel mit dem entsprechenden Feld. -/
theorem bruecke_fpg (g : Gefahr) (z : FPG.Abschiebung.Zielstaat) (b : Bool) (h : zuFpg g = some b) :
    unzulaessig50 g z = Wertung.ofBool (FPG.Abschiebung.unzulaessigNach50 { z with verletzungArt2Art3 := b }) := by
  simp [unzulaessig50, h]

/-- **Satz (eine offene Gefahr ist nie „zulässig“):** Ist die Gefahr offen, ist `unzulaessig50` nie `nein`; die Abschiebung ist dann `ja` (anderer Sperrgrund) oder `offen`. -/
theorem offen_gefahr_nie_zulaessig (g : Gefahr) (z : FPG.Abschiebung.Zielstaat) (h : pruefeGefahr g = .offen) :
    unzulaessig50 g z ≠ .nein := by
  have : zuFpg g = none := by simp [zuFpg, h]
  unfold unzulaessig50; rw [this]; dsimp only
  split <;> simp

theorem ofBool_nein_iff (b : Bool) : Wertung.ofBool b = .nein ↔ b = false := by
  cases b <;> simp [Wertung.ofBool]

/-- **Satz (`nein` nur ohne jede Gefahr und ohne anderen Sperrgrund):** -/
theorem unzulaessig50_nein_iff (g : Gefahr) (z : FPG.Abschiebung.Zielstaat) :
    unzulaessig50 g z = .nein ↔
      (pruefeGefahr g = .keinHindernis ∧
        FPG.Abschiebung.unzulaessigNach50 { z with verletzungArt2Art3 := false } = false) := by
  unfold unzulaessig50 zuFpg
  cases h : pruefeGefahr g
  · simp [FPG.Abschiebung.unzulaessigNach50, ofBool_nein_iff]
  · cases hb : FPG.Abschiebung.unzulaessigNach50 { z with verletzungArt2Art3 := false } <;>
      simp [ofBool_nein_iff, hb]
  · cases hb : FPG.Abschiebung.unzulaessigNach50 { z with verletzungArt2Art3 := false } <;>
      simp

/-- **Satz (eine feststehende Gefahr sperrt die Abschiebung):** Gleich, was die übrigen Felder sagen. -/
theorem verboten_sperrt (g : Gefahr) (z : FPG.Abschiebung.Zielstaat) (h : pruefeGefahr g = .verboten) :
    unzulaessig50 g z = .ja := by
  have : zuFpg g = some true := by simp [zuFpg, h]
  rw [bruecke_fpg g z true this]
  simp [FPG.Abschiebung.unzulaessigNach50, Wertung.ofBool]

/-- Beispiel: Die Gefahr ist offen, sonst ist nichts gesperrt: Die Abschiebung ist `offen`, nicht zulässig (und nicht unzulässig). -/
theorem beispiel_offen :
    unzulaessig50 {}
      { verletzungArt2Art3 := false, verfolgung := false, internSchutzalternative := false,
        egmrMassnahme := false, tatsaechlichUnmoeglich := false, identitaetVerschleiert := false,
        ladungNichtBefolgt := false, nichtMitgewirkt := false } = .offen := by decide

/-! ### 4. ZP Art 4: Kollektivausweisung -/

/-- Die Voraussetzungen des Verbots der Kollektivausweisung. -/
structure Kollektiv where
  /-- Die Ausweisung betrifft Fremde (Wortlaut: „von Fremden“). -/
  fremde : Wertung := .offen
  /-- Die Ausweisung ist eine kollektive: eine Gruppe, ohne Prüfung des Einzelfalls (der Wortlaut definiert den Begriff nicht; Wertung). -/
  kollektiv : Wertung := .offen
  deriving DecidableEq, Repr

/-- Prüfung des Art 4 des 4. ZP: Kleene-„und“ der beiden Voraussetzungen; `verboten` genau dann, wenn beide `ja` sind. Ergebnis wie bei Art 3 EMRK (`EMRK.Absolut.Ergebnis`), ohne Ziel und ohne Abwägung. -/
def pruefeKollektiv (k : Kollektiv) : Absolut.Ergebnis :=
  Absolut.pruefe { zurechenbar := k.fremde, mindestschwere := k.kollektiv }

/-- **Satz (verboten genau dann, wenn beide Voraussetzungen `ja` sind):** -/
theorem kollektiv_verboten_iff (k : Kollektiv) :
    pruefeKollektiv k = .verboten ↔ k.fremde = .ja ∧ k.kollektiv = .ja :=
  Absolut.verboten_iff _

/-- **Satz (die Voreinstellung ist offen):** -/
theorem kollektiv_voreinstellung_offen : pruefeKollektiv ({} : Kollektiv) = .offen := by decide

/-! ### 7. ZP Art 1: Ausweisung rechtmäßig aufhältiger Ausländer -/

/-- Welche Garantie des Art 1 des 7. ZP gemeint ist. -/
inductive Garantie7 where
  /-- Abs 1 Halbsatz 1: rechtmäßig ergangene Entscheidung. -/
  | entscheidung
  /-- Abs 1 lit a: Gründe gegen die Ausweisung vorbringen. -/
  | gruendeVorbringen
  /-- Abs 1 lit b: den Fall prüfen lassen. -/
  | fallPruefen
  /-- Abs 1 lit c: sich vertreten lassen. -/
  | vertretung
  deriving DecidableEq, Repr

/-- Die Lage der Ausweisung eines Ausländers. -/
structure Ausweisung7 where
  /-- Der Ausländer hat seinen rechtmäßigen Aufenthalt im Hoheitsgebiet (Schutzbereich). -/
  rechtmaessigerAufenthalt : Wertung := .offen
  /-- Die Ausweisung beruht auf einer rechtmäßig ergangenen Entscheidung. -/
  rechtmaessigeEntscheidung : Wertung := .offen
  /-- Lit a: ihm wurde gestattet, Gründe vorzubringen. -/
  gruendeVorbringen : Wertung := .offen
  /-- Lit b: ihm wurde gestattet, seinen Fall prüfen zu lassen. -/
  fallPruefen : Wertung := .offen
  /-- Lit c: ihm wurde gestattet, sich vertreten zu lassen. -/
  vertretung : Wertung := .offen
  /-- Abs 2: Die Ausweisung ist im Interesse der öffentlichen Ordnung erforderlich oder erfolgt aus Gründen der nationalen Sicherheit. -/
  ausnahmeAbs2 : Wertung := .offen
  deriving DecidableEq, Repr

/-- Ein Recht a bis c ist erfüllt, wenn es gestattet wurde oder die Ausnahme des Abs 2 greift (Kleene-„oder“). -/
def rechtErfuellt (a : Ausweisung7) (r : Wertung) : Wertung := Wertung.oder r a.ausnahmeAbs2

/-- Die Liste der Garantien: feste vier Einträge, nie leer. -/
def garantien7 (a : Ausweisung7) : List (Garantie7 × Wertung) :=
  [(.entscheidung, a.rechtmaessigeEntscheidung),
   (.gruendeVorbringen, rechtErfuellt a a.gruendeVorbringen),
   (.fallPruefen, rechtErfuellt a a.fallPruefen),
   (.vertretung, rechtErfuellt a a.vertretung)]

/-- Ergebnis der Prüfung von Art 1 des 7. ZP. -/
inductive Ergebnis7 where
  /-- Kein rechtmäßiger Aufenthalt: Art 1 ist nicht berührt. -/
  | nichtBetroffen
  /-- Ein feststehender Mangel bei der genannten Garantie. -/
  | verletzt (g : Garantie7)
  /-- Nicht entschieden, bei der genannten Garantie. -/
  | offen (g : Garantie7)
  /-- Alle vier Garantien (Entscheidung, Rechte a bis c je gestattet oder durch Abs 2 entfallen) sind `ja`. -/
  | gewahrt
  deriving DecidableEq, Repr

/-- Prüfung von Art 1 des 7. ZP. -/
def pruefeAusweisung7 (a : Ausweisung7) : Ergebnis7 :=
  match a.rechtmaessigerAufenthalt with
  | .nein => .nichtBetroffen
  | .offen => .offen .entscheidung
  | .ja =>
    match Garantien.pruefe (garantien7 a) with
    | .gewahrt => .gewahrt
    | .verletzt g => .verletzt g
    | .offen g => .offen g

/-- **Satz (gewahrt genau dann, wenn Aufenthalt, Entscheidung und alle drei Rechte stehen):** Aufenthalt rechtmäßig, Entscheidung rechtmäßig, und jedes Recht a bis c gestattet oder durch Abs 2 entfallen. -/
theorem gewahrt7_iff (a : Ausweisung7) :
    pruefeAusweisung7 a = .gewahrt ↔
      (a.rechtmaessigerAufenthalt = .ja ∧ a.rechtmaessigeEntscheidung = .ja ∧
        rechtErfuellt a a.gruendeVorbringen = .ja ∧ rechtErfuellt a a.fallPruefen = .ja ∧
        rechtErfuellt a a.vertretung = .ja) := by
  unfold pruefeAusweisung7
  cases hA : a.rechtmaessigerAufenthalt with
  | nein => simp
  | offen => simp
  | ja =>
    have key : Garantien.pruefe (garantien7 a) = .gewahrt ↔
        (a.rechtmaessigeEntscheidung = .ja ∧ rechtErfuellt a a.gruendeVorbringen = .ja ∧
          rechtErfuellt a a.fallPruefen = .ja ∧ rechtErfuellt a a.vertretung = .ja) := by
      rw [Garantien.gewahrt_iff]
      simp [garantien7]
    cases hp : Garantien.pruefe (garantien7 a) with
    | gewahrt =>
      have h1 := key.1 hp
      exact ⟨fun _ => ⟨rfl, h1⟩, fun _ => rfl⟩
    | verletzt g =>
      exact ⟨fun h => (by cases h), fun hq => (by have := key.2 hq.2; rw [hp] at this; cases this)⟩
    | offen g =>
      exact ⟨fun h => (by cases h), fun hq => (by have := key.2 hq.2; rw [hp] at this; cases this)⟩

/-- **Satz (ohne rechtmäßigen Aufenthalt ist Art 1 nicht berührt):** -/
theorem kein_aufenthalt_nicht_betroffen (a : Ausweisung7) (h : a.rechtmaessigerAufenthalt = .nein) :
    pruefeAusweisung7 a = .nichtBetroffen := by
  simp [pruefeAusweisung7, h]

/-- **Satz (die Voreinstellung ist offen):** Eine Ausweisung, über die nichts feststeht, ist nicht „gewahrt“. -/
theorem voreinstellung_offen7 : pruefeAusweisung7 ({} : Ausweisung7) = .offen .entscheidung := by decide

/-- **Satz (feststehender Mangel schlägt Offen):** Ist der Aufenthalt rechtmäßig und die Entscheidung nicht rechtmäßig ergangen, ist das Ergebnis `verletzt`, gleich wie die Rechte a bis c ausfallen. -/
theorem entscheidung_mangel_schlaegt_offen (a : Ausweisung7) (hA : a.rechtmaessigerAufenthalt = .ja)
    (h : a.rechtmaessigeEntscheidung = .nein) : ∃ g, pruefeAusweisung7 a = .verletzt g := by
  obtain ⟨g, hg⟩ := Garantien.mangel_geht_vor_offen (garantien7 a) (.entscheidung, a.rechtmaessigeEntscheidung)
    (by simp [garantien7]) h
  exact ⟨g, by simp [pruefeAusweisung7, hA, hg]⟩

/-- **Satz (die Ausnahme des Abs 2 nimmt nur die Rechte a bis c aus):** Auch bei feststehender Ausnahme bleibt die nicht rechtmäßig ergangene Entscheidung ein Mangel. -/
theorem ausnahme_nicht_fuer_entscheidung (a : Ausweisung7) (hA : a.rechtmaessigerAufenthalt = .ja)
    (_hAus : a.ausnahmeAbs2 = .ja) (h : a.rechtmaessigeEntscheidung = .nein) :
    ∃ g, pruefeAusweisung7 a = .verletzt g :=
  entscheidung_mangel_schlaegt_offen a hA h

/-- **Grenzfall (Ausnahme Abs 2):** Greift die Ausnahme und ist die Entscheidung rechtmäßig, sind die Rechte a bis c nicht Voraussetzung; sie müssen nicht gestattet worden sein. -/
theorem ausnahme_entlastet_rechte :
    pruefeAusweisung7
      { rechtmaessigerAufenthalt := .ja, rechtmaessigeEntscheidung := .ja,
        gruendeVorbringen := .nein, fallPruefen := .nein, vertretung := .nein, ausnahmeAbs2 := .ja } = .gewahrt := by
  decide

/-- **Grenzfall (ohne Ausnahme):** Ohne Ausnahme ist ein nicht gestattetes Recht ein feststehender Mangel. -/
theorem ohne_ausnahme_mangel :
    pruefeAusweisung7
      { rechtmaessigerAufenthalt := .ja, rechtmaessigeEntscheidung := .ja,
        gruendeVorbringen := .ja, fallPruefen := .nein, vertretung := .ja, ausnahmeAbs2 := .nein } =
      .verletzt .fallPruefen := by decide

end AustrianLawLean.EMRK.Ausweisung
