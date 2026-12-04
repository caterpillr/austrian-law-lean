/-!
# NÖ Fischereigesetz 2001: Fischereirecht, Schonzeiten, Brittelmaße, Strafen (§§ 4, 10, 12, 36)

Fassung: RIS, geltende Fassung am 4. Dezember 2026 (CC BY 4.0). NÖ Fischereigesetz 2001, Gesetzesnummer
20001025: § 4 (`LNO40010849`), § 10 (`LNO40015314`), § 12 (`LNO40010857`), § 36 (`LNO40032637`).

Zitate:
* **§ 4 Abs 1 (Auszug):** „Das Fischereirecht besteht in der Berechtigung , in jenen Gewässern, auf die sich das
  Recht räumlich erstreckt, Wassertiere - zu hegen, - zu fangen, - sich anzueignen, - deren Fang bzw.
  Aneignung durch andere zu gestatten und - zu töten.“
* **§ 4 Abs 3 Satz 1:** „Das Fischereirecht ist ein selbständiges, mit Grund und Boden nicht verbundenes Recht .“
* **§ 4 Abs 4:** „Wenn in einem natürlichen oder künstlichen Gerinne oder in einer natürlichen
  Wasseransammlung ein Fischereirecht nicht nachgewiesen werden kann, so steht das Fischereirecht dem Land zu.
  In künstlichen Wasseransammlungen steht jedoch das Fischereirecht dem Eigentümer der Anlage zu.“
* **§ 10 Abs 1 (Auszug):** „Die Landesregierung hat unter Bedachtnahme auf den Artenschutz und die Ziele dieses
  Gesetzes durch Verordnung - Schonzeiten für alle in Niederösterreich fischereiwirtschaftlich wichtigen
  Fischarten, Neunaugen, Krustentiere und Muscheln festzusetzen .“ und „Brittelmaße für diese Tierarten zu
  bestimmen“
* **§ 10 Abs 2 (Auszug):** „[…] Ausnahmen von den Schonzeiten und Brittelmaßen für bestimmte Zeiten festsetzen,
  wenn eine solche Maßnahme - im öffentlichen Interesse (insbesondere für Zwecke der Wissenschaft, des
  Unterrichtes sowie des Natur- und Artenschutzes) oder - im Interesse der Fischereibewirtschaftung liegt.“
* **§ 12 Abs 2 zweiter Punkt:** „Es ist verboten , […] sich Wassertiere anzueignen, die während der Schonzeit
  gefangen wurden oder die das Brittelmaß nicht erreicht haben. Dies gilt nicht, wenn ein Bescheid gemäß § 10
  Abs. 2 dazu berechtigt;“
* **§ 36 Abs 1 (Auszug):** „Wenn die Tat nicht den Tatbestand einer strafbaren Handlung bildet, die in die
  Zuständigkeit der Gerichte fällt, begeht eine Verwaltungsübertretung , wer […] 6. fischt, ohne
  Fischereidokumente oder eine Lizenz mit sich zu führen (§ 9 Abs. 1 und 2), 7. als gesetzlicher Vertreter
  einen Unmündigen ohne Aufsicht und Anwesenheit einer volljährigen Person fischen lässt (§ 9 Abs. 4) […] 11.
  den Verboten des § 12 zuwiderhandelt oder entgegen § 12 Abs. 6 mit elektrischem Strom fischt, 12. eine
  Fischerkarte oder eine Fischergastkarte oder eine Lizenz auf andere Personen überträgt (§§ 11 Abs. 3, 14 Abs.
  6, 16 Abs. 6), 13. die Fischerei mit einem Fischereidokument ausübt, ohne zum Erwerb dieses Dokumentes
  berechtigt zu sein (§§ 9 Abs. 1 und 2, 16 Abs. 6) […]“
* **§ 36 Abs 2 und 3:** „Verwaltungsübertretungen sind von der Bezirksverwaltungsbehörde mit einer Geldstrafe
  bis zu € 7.000,– zu bestrafen.“ und „Auch der Versuch einer Verwaltungsübertretung ist strafbar.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur "NÖ Fischereigesetz 2001 §9" --gericht Vwgh` (und `--gericht Lvwg`): 0 Treffer
(die Abfrage des Werkzeugs findet für diese Landesnorm nichts). Keine Rechtsprechung zitiert.

## Befunde

* **Schonzeit oder Brittelmaß (`aneignung_erlaubt_genau_dann`):** Ohne Ausnahmebescheid darf sich ein Fischer
  einen Fang genau dann aneignen, wenn er nicht in der Schonzeit gefangen wurde und das Brittelmaß erreicht.
  Ein Bescheid nach § 10 Abs 2 macht die Aneignung nie strenger (`bescheid_nie_strenger`).
* **Das Maß selbst ist Verordnung:** Welche Fischart wann geschont ist und wie groß sie sein muss, steht nicht
  im Gesetz, sondern in der Verordnung der Landesregierung nach § 10 Abs 1; im Modell sind Schonzeit und
  Brittelmaß Parameter.
* **Wem gehört das Fischereirecht (`nachweis_geht_vor`)?** Ist ein Fischereirecht nachweisbar, gehört es dem
  Berechtigten; sonst dem Land, in einer künstlichen Wasseransammlung aber dem Eigentümer der Anlage (§ 4 Abs 4).
* **Ein Strafrahmen (`strafrahmen_unabhaengig`):** Alle Verwaltungsübertretungen des § 36 Abs 1 sind mit bis zu
  7 000 Euro bedroht, vom vergessenen Ausweis bis zur Fischerei in der Schonzeit; der Versuch ist strafbar.

## Nicht modelliert

* Die Verordnung der Landesregierung (Schonzeiten, Brittelmaße, Liste der Fischarten), die Ausnahme durch
  Verordnung für mehrere Reviere (§ 10 Abs 2) im Einzelnen, Zuständigkeit der Behörde.
* Die übrigen Verbote des § 12 (Fangmittel, Fangmethoden, Flussmuschel), Verfall von Gegenständen (§ 37),
  Besatzpflicht, Fangstatistik, Reviereinteilung, Verpachtung, Fischereikataster (Landesfischereiverband).
* Rechtsfolgen nach der Aneignung (Rückgabe ins Wasser); das Gesetz nennt nur das Aneignungsverbot.
* Die Strafzumessung im Rahmen bis 7 000 Euro und die Abgrenzung zur gerichtlichen Strafbarkeit.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.NOeFischG.Fischereirecht

/-- Art des Gewässers für die Zuordnung des Fischereirechts nach § 4 Abs 4. -/
inductive Gewaesser where
  | natuerlichesGerinne
  | kuenstlichesGerinne
  | natuerlicheWasseransammlung
  | kuenstlicheWasseransammlung
  deriving DecidableEq, Repr

/-- Wem das Fischereirecht zusteht. -/
inductive Rechtsinhaber where
  /-- Der, der sein Fischereirecht nachweisen kann (§ 4 Abs 3: selbständiges Recht). -/
  | nachgewiesenerBerechtigter
  /-- Das Land, wenn kein Recht nachweisbar ist (§ 4 Abs 4 Satz 1). -/
  | land
  /-- Der Eigentümer der Anlage in einer künstlichen Wasseransammlung (§ 4 Abs 4 Satz 2). -/
  | eigentuemerDerAnlage
  deriving DecidableEq, Repr

/-- § 4 Abs 4: Wer ist Inhaber des Fischereirechts? Ist ein Recht nachgewiesen, gilt der Nachweis.
    Sonst steht es in künstlichen Wasseransammlungen dem Eigentümer der Anlage zu, in den anderen
    genannten Gewässern dem Land. -/
def rechtsinhaber (g : Gewaesser) (nachgewiesen : Bool) : Rechtsinhaber :=
  if nachgewiesen then .nachgewiesenerBerechtigter
  else match g with
    | .kuenstlicheWasseransammlung => .eigentuemerDerAnlage
    | _ => .land

/-- Ein gefangenes Wassertier. `inSchonzeit`: der Fang fiel in die Schonzeit der Art (Verordnung nach § 10
    Abs 1); `laengeMm`: Länge in Millimeter; `brittelmassMm`: Brittelmaß der Art laut Verordnung;
    `ausnahmebescheid`: ein Bescheid nach § 10 Abs 2 berechtigt zur Aneignung. -/
structure Fang where
  inSchonzeit : Bool
  laengeMm : Nat
  brittelmassMm : Nat
  ausnahmebescheid : Bool
  deriving DecidableEq, Repr

/-- Darf sich der Fischer das Tier aneignen (§ 12 Abs 2 zweiter Punkt)? -/
inductive Aneignung where
  | erlaubt
  /-- Verboten: während der Schonzeit gefangen. -/
  | verbotenSchonzeit
  /-- Verboten: Brittelmaß nicht erreicht. -/
  | verbotenBrittelmass
  deriving DecidableEq, Repr

/-- § 12 Abs 2 zweiter Punkt: Die Aneignung ist verboten, wenn das Tier in der Schonzeit gefangen wurde
    oder das Brittelmaß nicht erreicht; das gilt nicht, wenn ein Bescheid nach § 10 Abs 2 berechtigt. -/
def aneignung (f : Fang) : Aneignung :=
  if f.ausnahmebescheid then .erlaubt
  else if f.inSchonzeit then .verbotenSchonzeit
  else if f.laengeMm < f.brittelmassMm then .verbotenBrittelmass
  else .erlaubt

/-- § 36 Abs 2: Höchststrafe in Cent für eine Verwaltungsübertretung nach Abs 1 (7 000 Euro). -/
def hoechststrafe : Nat := 700000

/-- Verwaltungsübertretungen des § 36 Abs 1, die in diesem Paket vorkommen (Ziffer in Klammern). -/
inductive Verstoss where
  /-- Z 6: fischt, ohne Fischereidokumente oder eine Lizenz mit sich zu führen. -/
  | dokumenteNichtMitgefuehrt
  /-- Z 7: lässt als gesetzlicher Vertreter einen Unmündigen ohne Aufsicht fischen. -/
  | unmuendigerOhneAufsicht
  /-- Z 11: Zuwiderhandeln gegen die Verbote des § 12 (etwa Aneignung in der Schonzeit). -/
  | verbotNachParagraph12
  /-- Z 12: Übertragung von Fischerkarte, Fischergastkarte oder Lizenz auf andere Personen. -/
  | karteUebertragen
  /-- Z 13: Fischerei mit einem Fischereidokument ohne Berechtigung zu dessen Erwerb. -/
  | dokumentOhneBerechtigung
  deriving DecidableEq, Repr

/-- § 36 Abs 2: Der Strafrahmen hängt nicht vom Verstoß ab. -/
def hoechst (_ : Verstoss) : Nat := hoechststrafe

/-- Beispiele: Alle drei Ausgänge von `aneignung`. -/
example :
    aneignung ⟨false, 600, 500, false⟩ = .erlaubt ∧
    aneignung ⟨true, 600, 500, false⟩ = .verbotenSchonzeit ∧
    aneignung ⟨false, 450, 500, false⟩ = .verbotenBrittelmass ∧
    aneignung ⟨true, 450, 500, true⟩ = .erlaubt ∧
    rechtsinhaber .natuerlichesGerinne false = .land ∧
    rechtsinhaber .kuenstlicheWasseransammlung false = .eigentuemerDerAnlage ∧
    rechtsinhaber .natuerlichesGerinne true = .nachgewiesenerBerechtigter := by
  decide

/-- Befund: Ohne Ausnahmebescheid ist die Aneignung genau dann erlaubt, wenn der Fang nicht in der
    Schonzeit lag und das Brittelmaß erreicht ist. -/
theorem aneignung_erlaubt_genau_dann (f : Fang) (h : f.ausnahmebescheid = false) :
    aneignung f = .erlaubt ↔ f.inSchonzeit = false ∧ f.brittelmassMm ≤ f.laengeMm := by
  cases hs : f.inSchonzeit <;> by_cases hl : f.laengeMm < f.brittelmassMm <;>
    simp [aneignung, h, hs, hl] <;> omega

/-- Befund: Ein Bescheid nach § 10 Abs 2 macht die Aneignung nie strenger: Was ohne Bescheid erlaubt ist,
    ist auch mit Bescheid erlaubt (und mit Bescheid ist immer alles erlaubt). -/
theorem bescheid_nie_strenger (f : Fang) :
    aneignung { f with ausnahmebescheid := true } = .erlaubt := by
  simp [aneignung]

/-- Befund (§ 4 Abs 4): Ein nachgewiesenes Fischereirecht geht vor; ohne Nachweis steht es dem Berechtigten
    nie zu. -/
theorem nachweis_geht_vor (g : Gewaesser) :
    rechtsinhaber g true = .nachgewiesenerBerechtigter ∧
    rechtsinhaber g false ≠ .nachgewiesenerBerechtigter := by
  cases g <;> simp [rechtsinhaber]

/-- Befund (§ 36 Abs 2): Alle Verwaltungsübertretungen des Abs 1 haben denselben Höchstbetrag, 7 000 Euro. -/
theorem strafrahmen_unabhaengig (a b : Verstoss) : hoechst a = hoechst b := rfl

end AustrianLawLean.NOeFischG.Fischereirecht
