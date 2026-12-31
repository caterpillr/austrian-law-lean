import AustrianLawLean.ASVG.Sozialhilfeersatz324
import AustrianLawLean.GSVG.PvAusgleichszulage

/-!
# GSVG: Ersatz an den Träger der Sozialhilfe und die Pension im Heim (§§ 184 bis 189)

Fassung: RIS, geltende Fassung am 31. Dezember 2026, CC BY 4.0. Gesetzesnummer `10008422`. GSVG § 184 (`NOR12098682`),
§ 185 (`NOR40256480`), § 186 (`NOR12098684`), § 187 (`NOR40264406`), § 188 (`NOR12098686`), § 189 (`NOR12098687`).
Ergänzend gelesen: § 324 ASVG, § 150 Abs 1 und § 149 Abs 3 GSVG. BGBl. I Nr. 147/2026 ändert diese Paragraphen nicht.
Richtsatz 2027 nach BGBl. II Nr. 386/2026 (in `GSVG.PvAusgleichszulage`).

Personenkreis: Personen mit Anspruch auf eine Leistung nach dem GSVG, die von der Sozialhilfe (oder Jugendwohlfahrt,
Behindertenhilfe, Grundversorgung) unterstützt oder auf deren Kosten verpflegt werden. Der Anspruchsübergang auf die Pension
(Abs 3) trifft Pensionsberechtigte; der Richtsatz ist nur für 2026 und 2027 bekannt, für andere Jahre ist er offen.

Gleich wie § 324 Abs 3 und § 330 ASVG (importiert) sind die 80 und 50 vH samt Kürzung je weiterem Angehörigen, der Schutz
durch den Richtsatz und die Fristen. Anders sind: keine Abgeltung nach § 328, der Richtsatz nach § 150 GSVG, Ersatz aus der
Pensionsversicherung nur aus Pensionen und Übergangsgeld nach § 164 und die Hälftengrenze des Abzugs nur für wiederkehrende
Geldleistungen der Pensionsversicherung.

Zitate:
* **§ 185 Abs 1 GSVG:** „jedoch bei Geldleistungen nur bis zur Höhe der Versicherungsleistung, auf die der Unterstützte während
  dieser Zeit Anspruch hat“
* **§ 185 Abs 3 GSVG:** „höchstens jedoch bis zu 80 vH, wenn der Pensionsberechtigte aufgrund einer gesetzlichen Verpflichtung
  für den Unterhalt eines Angehörigen zu sorgen hat, bis zu 50 vH dieses Anspruches“ „vermindert sich für jeden weiteren
  unterhaltsberechtigten Angehörigen um je 10 v. H. dieses Anspruches.“
* **§ 187 GSVG:** „Andere Leistungen der Pensionsversicherung als die Pensionen und das Übergangsgeld nach § 164 dürfen zur
  Befriedigung des Ersatzanspruches nicht herangezogen werden.“
* **§ 188 GSVG:** „doch darf der Abzug bei wiederkehrenden Geldleistungen aus der Pensionsversicherung jeweils den halben Betrag
  der einzelnen fälligen Geldleistung nicht übersteigen.“
* **§ 189 Abs 1 GSVG:** „nicht spätestens sechs Monate nach Ablauf der Leistung der Sozialhilfe beim Versicherungsträger geltend
  gemacht wird.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 31. Dezember 2026 (Justiz): `GSVG §185` 0 Treffer in den Rechtssätzen; die übrigen nicht abgefragt. VwGH, VfGH
und BVwG nicht abgefragt. Die zum wortgleichen § 324 ASVG bekannten Sätze wirken hier als **Analogie** (nicht am Entscheidungstext
neu gelesen): RS0133876 (Maßnahmenvollzug nur bei Rundumbetreuung), RS0125165 (Ausgleichszulage als Pension).

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz**
* § 185 Abs 3 Satz 2 sagt nicht, ob die Kürzung je weiterem Angehörigen die Höchstgrenze oder den erfassten Betrag senkt; beide
  Lesarten werden gerechnet (`ASVG.Sozialhilfeersatz324.Lesart`).
* § 186 Abs 1 verlangt dieselbe Ursache; wie Sachverhalte zugeordnet werden, ist Eingabe.

## Befunde

* **Mindestens ein Fünftel der Pension bleibt auch im Heim (`gsvg_heim_mindestens_ein_fuenftel`).**

## Annahmen und Lesarten

* Der Ersatzanspruch des § 185 Abs 1 für Geldleistungen wird durch die Versicherungsleistung begrenzt, für Sachleistungen durch
  die Kosten, die dem Versicherungsträger selbst entstünden.
* § 187 nennt für den Vorrang die §§ 325 und 326 ASVG; wie dort liegt die Bestattung bei der Unfallversicherung.

## Mutation

Geprüft am 31. Dezember 2026 mit tools/mutiere.py. Die importierten Regeln tragen keine eigenen Mutanten. Die Überlebenden sind gleichwertig:
`ersatz185` (Minimum vertauscht), `uebergang185` (ohne Angehörige zählt der Richtsatz nicht), `ersatzAusKv` (Gleichheit ist
symmetrisch) und `abzug188` (die Zustimmung ändert nach § 188 nichts).

## Nicht modelliert

* @nicht-modelliert p184/t1: Vorbehalt: die Pflichten der Sozialhilfe bleiben unberührt.
* @nicht-modelliert p185/abs4/satz2: Zahlung direkt an die Einrichtung möglich (`ASVG.Sozialhilfeersatz324.direktAnEinrichtungMoeglich`).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 184 bis 189 GSVG | `gsvg_heim_mindestens_ein_fuenftel`

set_option autoImplicit false

namespace AustrianLawLean.GSVG.Sozialhilfeersatz

open AustrianLawLean.AVG.Fristen (Datum)
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.ASVG (Richtsatz293.Pensionsart)
open AustrianLawLean.ASVG.Sozialhilfeersatz324

/-! ## Ersatz aus der Versicherungsleistung (§ 185 Abs 1 und 2) -/

/-- Art der Unterstützung. -/
inductive Unterstuetzung where
  | geld (waehrendVerfahren verspaeteteAuszahlungNachgewiesen : Bool)
  | sachleistung
  deriving DecidableEq, Repr

/-- § 185 Abs 1 und 2: Wie viel ersetzt der Versicherungsträger? `anspruchInDerZeit`: Anspruch auf die Versicherungsleistung für die
    Zeit der Unterstützung; `leistung`: ihre Höhe (bei Sachleistungen die Kosten, die dem Versicherungsträger entstünden); `angehoerige`:
    bei Unterstützung von Angehörigen der darauf entfallende Teil des Anspruchs (Cent).
    @key 10008422/p185/abs1/satz1
    @key 10008422/p185/abs1/satz2
    @key 10008422/p185/abs2 -/
def ersatz185 (anspruchInDerZeit : Bool) (art : Unterstuetzung) (geleistet leistung : Nat)
    (angehoerigeUnterstuetzt : Option Nat) : Nat :=
  if !anspruchInDerZeit then 0
  else
    let deckel := match angehoerigeUnterstuetzt with
      | some teil => deckelBeiAngehoerigen true leistung teil
      | none => leistung
    match art with
    | .geld w v => if ersatzNichtGesperrt324Abs2 true w v then ersatzGeld geleistet deckel else 0
    | .sachleistung => min geleistet deckel

/-! ## Die Pension im Heim (§ 185 Abs 3 und 4) -/

/-- Richtsatz für eine alleinstehende Person nach § 150 Abs 1 lit a sublit bb GSVG (`none`: Jahr nicht bekannt). -/
def richtsatz185 (jahr : Nat) : Option Nat := GSVG.PvAusgleichszulage.grundrichtsatz jahr (.eigene false)

/-- § 185 Abs 3: der auf den Kostenträger übergehende Teil der Pension samt Zulagen (Cent); `angehoerige` je Unterhaltsberechtigtem
    (verbleibender Teil der Pension, sonstiges Nettoeinkommen). `none`: Richtsatz des Jahres nicht bekannt und Angehörige da.
    @key 10008422/p185/abs3/satz1
    @key 10008422/p185/abs3/satz2
    @key 10008422/p185/abs3/satz3 -/
def uebergang185 (l : Lesart) (jahr pension verpflegskosten : Nat) (angehoerige : List (Nat × Nat)) : Option Nat :=
  if angehoerige.isEmpty then some (uebergang324 l pension verpflegskosten [] 0)
  else (richtsatz185 jahr).map (fun r => uebergang324 l pension verpflegskosten angehoerige r)

/-- Was dem Pensionsberechtigten samt Angehörigen von der Pension bleibt. -/
def restPension185 (l : Lesart) (jahr pension verpflegskosten : Nat) (angehoerige : List (Nat × Nat)) : Option Nat :=
  (uebergang185 l jahr pension verpflegskosten angehoerige).map (pension - ·)

/-- § 185 Abs 3 Satz 4: Die für Angehörige belassenen Beträge können unmittelbar an sie gezahlt werden.
    @key 10008422/p185/abs3/satz4 -/
def direktAnAngehoerige185 (belassen : Nat) : Wertung := direktAnAngehoerigeMoeglich belassen

/-- § 185 Abs 3 und 4: Wem der übergehende Teil gebührt (wie § 324 Abs 3 und 4 ASVG; die Rundumbetreuung des Abs 4 ist Analogie zu
    RS0133876). `none`: kein Übergang.
    @key 10008422/p185/abs4/satz1 -/
def empfaenger185 (u : Unterbringung) (rundumbetreuung : Bool) : Option Empfaenger := empfaenger u rundumbetreuung

/-! ## Aus welchem Zweig (§§ 186, 187) -/

/-- § 186 Abs 1: Aus den Leistungen der Krankenversicherung nur, wenn die Sozialhilfe wegen derselben Krankheit oder
    Mutterschaft gewährt wurde, auf die sich der Anspruch gründet.
    @key 10008422/p186/abs1 -/
def ersatzAusKv (sozialhilfeWegenFall anspruchAusFall : Nat) : Bool := ersatzAusSelbemGrund sozialhilfeWegenFall anspruchAusFall

/-- § 186 Abs 2 und § 187 Satz 1: Leistungen wegen Krankheit oder Mutterschaft aus der Krankenversicherung; sonst, soweit kein
    Ersatzanspruch gegen Kranken- oder Unfallversicherung besteht, aus der Pensionsversicherung.
    @key 10008422/p186/abs2
    @key 10008422/p187/t1/satz1 -/
def zweig187 (art : Sozialhilfeleistung) (anspruchKvOderUv : Bool) : Zweig := ersatzAus art anspruchKvOderUv

/-- Leistungen der Pensionsversicherung nach dem GSVG. -/
inductive PvLeistung where
  | pension
  /-- Als Pension behandelt (Analogie zu RS0125165). -/
  | ausgleichszulage
  | uebergangsgeld164
  | andere
  deriving DecidableEq, Repr

/-- § 187 Satz 2: Nur Pensionen und das Übergangsgeld nach § 164 werden herangezogen.
    @key 10008422/p187/t1/satz2 -/
def heranziehbar187 : PvLeistung → Bool
  | .andere => false
  | _ => true

/-! ## Abzug und Fristen (§§ 188, 189) -/

/-- § 188: Der Träger zieht die aufgewendeten Beträge von den Geldleistungen ab, bei wiederkehrenden Geldleistungen der
    Pensionsversicherung nie mehr als die Hälfte; ohne Zustimmung.
    @key 10008422/p188/t1/satz1
    @key 10008422/p188/t1/satz2 -/
def abzug188 (offenerBetrag leistung : Nat) (wiederkehrend ausPensionsversicherung zugestimmt : Bool) : Nat :=
  abzug329 offenerBetrag leistung (wiederkehrend && ausPensionsversicherung) zugestimmt

/-- § 189 Abs 1: Sachleistungsersatz spätestens sechs Monate nach Ablauf der Leistung der Sozialhilfe.
    @key 10008422/p189/abs1 -/
def sachErsatzRechtzeitig189 (leistungsende geltend : Datum) : Wertung := sachErsatzRechtzeitig leistungsende geltend

/-- § 189 Abs 2: Für Geldleistungen Anzeige binnen 14 Tagen (bei späterer Kenntnis des Anspruchs ab dieser) und Geltendmachung
    binnen zwei Monaten nach Benachrichtigung vom Anfall.
    @key 10008422/p189/abs2/satz1
    @key 10008422/p189/abs2/z1
    @key 10008422/p189/abs2/z2 -/
def geldErsatzRechtzeitig189 (zuerkennung : Datum) (kenntnis : Option Datum) (anzeige benachrichtigung geltend : Datum) : Wertung :=
  geldErsatzRechtzeitig zuerkennung kenntnis anzeige benachrichtigung geltend

/-- § 189 Abs 3: Kein Ersatz für eine Zeit, für die eine Geldleistung schon fällig war, wenn der Sozialhilfeträger nach seiner
    Anzeige vom Anfall benachrichtigt wurde.
    @key 10008422/p189/abs3 -/
def ausgeschlossen189 (angezeigt benachrichtigt leistungFaellig : Bool) : Bool :=
  ausgeschlossen330Abs3 angezeigt benachrichtigt leistungFaellig

/-! ## Sätze -/

/-- § 185 Abs 3: Bei jeder Lesart, Angehörigenzahl und jedem Jahr gehen mindestens ein Fünftel der Pension nicht über. -/
theorem gsvg_heim_mindestens_ein_fuenftel (l : Lesart) (jahr p v : Nat) (a : List (Nat × Nat)) (x : Nat)
    (h : restPension185 l jahr p v a = some x) : p - p * 80 / 100 ≤ x := by
  unfold restPension185 uebergang185 at h
  split at h
  · simp only [Option.map_some, Option.some.injEq] at h
    subst h
    exact rest_mindestens_ein_fuenftel l p v [] 0
  · cases hr : richtsatz185 jahr with
    | none => simp [hr] at h
    | some r =>
      simp only [hr, Option.map_some, Option.some.injEq] at h
      subst h
      exact rest_mindestens_ein_fuenftel l p v a r

/-! ## Beispiele -/

/-- Kein Anspruch, Geld nur im Verfahren oder bei Verzug, Angehörigenanteil, Sachleistung. -/
example : ersatz185 false (.geld true false) 90000 70000 none = 0 ∧
    ersatz185 true (.geld true false) 90000 70000 none = 70000 ∧ ersatz185 true (.geld false true) 50000 70000 none = 50000 ∧
    ersatz185 true (.geld false false) 50000 70000 none = 0 ∧ ersatz185 true (.geld true false) 90000 70000 (some 20000) = 20000 ∧
    ersatz185 true .sachleistung 500 400 none = 400 ∧ ersatz185 true .sachleistung 300 400 none = 300 := by decide

/-- Pension 1 500 Euro, Heimkosten 3 000 Euro: ohne Angehörige bleiben 300 Euro, unabhängig vom Jahr; mit einem Angehörigen
    zählt der Richtsatz (2026 1 308,39 Euro), für andere Jahre ist er nicht bekannt. -/
example : restPension185 .grenze 2030 150000 300000 [] = some 30000 ∧
    uebergang185 .grenze 2026 150000 300000 [(75000, 90000)] = some 75000 ∧
    uebergang185 .grenze 2026 150000 300000 [(75000, 40000)] = some 59161 ∧
    uebergang185 .grenze 2030 150000 300000 [(75000, 40000)] = none ∧ richtsatz185 2027 ≠ none ∧ richtsatz185 2025 = none := by
  decide +kernel

/-- Empfänger und Zahlung an Angehörige. -/
example : empfaenger185 .sozialhilfe false = some .sozialhilfetraeger ∧ empfaenger185 .massnahmenvollzugBund false = none ∧
    empfaenger185 .massnahmenvollzugBund true = some .bund ∧ empfaenger185 .sonstige true = none ∧
    direktAnAngehoerige185 100 = offen ∧ direktAnAngehoerige185 0 = nein := by decide

/-- §§ 186, 187: Zweig und heranziehbare Leistungen. -/
example : ersatzAusKv 7 7 = true ∧ ersatzAusKv 7 8 = false ∧ zweig187 .wegenKrankheit true = .krankenversicherung ∧
    zweig187 .sonstige false = .pensionsversicherung ∧ zweig187 .wegenArbeitsunfall true = .unfallversicherung ∧
    heranziehbar187 .pension = true ∧ heranziehbar187 .uebergangsgeld164 = true ∧ heranziehbar187 .ausgleichszulage = true ∧
    heranziehbar187 .andere = false := by decide

/-- § 188: Hälftengrenze nur für wiederkehrende Geldleistungen der Pensionsversicherung. -/
example : abzug188 1000 1500 true true false = 750 ∧ abzug188 1000 1500 true false false = 1000 ∧
    abzug188 2000 1500 false true true = 1500 ∧ abzug188 500 1500 true true true = 500 := by decide

/-- § 189: sechs Monate für Sachleistungen; 14 Tage und zwei Monate für Geldleistungen; Fälligkeit nach Anzeige. -/
example : sachErsatzRechtzeitig189 ⟨2026, 3, 2⟩ ⟨2026, 9, 2⟩ = ja ∧ sachErsatzRechtzeitig189 ⟨2026, 3, 2⟩ ⟨2026, 9, 3⟩ = nein ∧
    geldErsatzRechtzeitig189 ⟨2026, 3, 2⟩ none ⟨2026, 3, 16⟩ ⟨2026, 4, 1⟩ ⟨2026, 6, 1⟩ = ja ∧
    geldErsatzRechtzeitig189 ⟨2026, 3, 2⟩ none ⟨2026, 3, 17⟩ ⟨2026, 4, 1⟩ ⟨2026, 6, 1⟩ = nein ∧
    geldErsatzRechtzeitig189 ⟨2026, 3, 2⟩ none ⟨2026, 3, 16⟩ ⟨2026, 4, 1⟩ ⟨2026, 6, 2⟩ = nein ∧
    ausgeschlossen189 true true true = true ∧ ausgeschlossen189 true false true = false := by decide +kernel

end AustrianLawLean.GSVG.Sozialhilfeersatz
