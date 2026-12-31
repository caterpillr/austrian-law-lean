import AustrianLawLean.ASVG.Auszahlung104
import AustrianLawLean.Grundlagen.Fristende

/-!
# Sozialhilfe und Sozialversicherung: Ersatz, Übergang der Pension im Heim (§§ 324 bis 331 ASVG)

Fassung: RIS, geltende Fassung vom 29. Dezember 2026, CC BY 4.0, ASVG (Gesetzesnummer `10008147`):
§ 324 (`NOR40256477`), § 325 (`NOR12093863`), § 326 (`NOR12093864`), § 327 (`NOR40276446`), § 328 (`NOR12093866`),
§ 329 (`NOR12093867`), § 330 (`NOR12093868`), § 330b (`NOR40196125`), § 331 (`NOR40276447`).

Zahlt die Sozialhilfe für jemanden, der einen Anspruch aus der Sozialversicherung hat, ersetzt ihr der Versicherungsträger
(§§ 324 bis 328) oder die Pension geht zum Teil auf sie über, wenn die Person in einem Heim verpflegt wird (§ 324 Abs 3).
Sonderzahlungen: § 105 Abs 2 (`ASVG.Auszahlung104`). § 330a (Pflegeregress-Verbot) ist in den Sozialhilfemodulen der Länder
gerechnet (etwa `SbgSHG.Ansprueche`). Eine Abfrage zum 1. Juli 2027 liefert für § 324 dieselbe Dokumentnummer.

Zitate:
* **§ 324 Abs 3 ASVG:** „so geht für die Zeit dieser Pflege der Anspruch auf Rente bzw. Pension (einschließlich allfälliger Zulagen
  und Zuschläge) bis zur Höhe der Verpflegskosten, höchstens jedoch bis zu 80 vH, wenn der Renten(Pensions)berechtigte aufgrund
  einer gesetzlichen Verpflichtung für den Unterhalt eines Angehörigen zu sorgen hat, bis zu 50 vH dieses Anspruches auf den Träger
  der Sozialhilfe […] über“.
* **§ 324 Abs 3 ASVG:** „Der vom Anspruchsübergang erfaßte Betrag vermindert sich für jeden weiteren unterhaltsberechtigten
  Angehörigen um je 10 v. H. dieses Anspruches.“
* **§ 329 ASVG:** „doch darf der Abzug bei wiederkehrenden Geldleistungen jeweils den halben Betrag der einzelnen fälligen
  Geldleistung nicht übersteigen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 29. 12. 2026, Justiz: § 324 (14 Treffer, 10 gelesen), § 327 (1), § 328 (7), § 329 (1), § 331 (1); §§ 325, 326, 330,
330b: je 0. VwGH und VfGH nicht abgefragt.
* RS0109544, RS0084938 (§ 324 Abs 3 und 4): Legalzession, kein Ersatzanspruch neben dem Pensionsanspruch. Das Modell rechnet
  `uebergang324` als Teil der Pension.
* RS0066396: Der nicht übergegangene Teil bleibt dem Berechtigten; unpfändbar ist nur dieser Rest nicht mehr.
* RS0125165 (10ObS76/08m): »Die Ausgleichszulage ist eine Pension im Sinn des § 327 ASVG.« Gesagt zu § 327; dass die Eingabe
  `pension` in § 324 Abs 3 sie enthalten kann, ist eine Analogie (dort spricht der Wortlaut von ‚Zulagen und Zuschlägen‘).
* RS0107691 (3Ob24/97v), zur Pfändung: »Liegt der Rang der Pfändung einer Invaliditätspension nach dem Eintritt der Legalzession
  nach § 324 Abs 3 ASVG, ist für die Berechnung des Existenzminimums die gesamte Pension und nicht nur der dem Verpflichteten
  verbleibende zwanzigprozentige Anteil (plus Sonderzahlung) zugrundezulegen.« Er setzt voraus, dass die Sonderzahlung neben
  dem Rest beim Pensionisten ist; zur Voraussetzung nach § 105 Abs 2 sagt er nichts.
* RS0133876 (3Ob113/21w), zu § 324 Abs 4: verlangt eine »24‑Stunden‑Rundumbetreuung«. Eingabe `rundumbetreuung`.
* RS0060135, RS0084933: Der Sozialhilfeträger kann wegen der nicht gedeckten Verpflegskosten gegen Pflegling und
  Unterhaltspflichtige vorgehen (alte Fürsorge); seit § 330a ist der Vermögenszugriff bei stationärer Pflege unzulässig, was hier
  nicht gerechnet wird.
* RS0127390 (3Ob45/11f): § 324 Abs 3 analog für kongruente Schadenersatzansprüche wegen vereitelter Pension (Analogie, nicht
  gerechnet).

## Spannungen

* **Kürzung für weitere Angehörige.** § 324 Abs 3 Satz 2 kürzt ‚den vom Anspruchsübergang erfassten Betrag‘ um je 10 Prozent des
  Anspruchs; Satz 1 nennt 50 Prozent als Höchstgrenze. Liegen die Verpflegskosten unter 50 Prozent, führt eine Kürzung der
  Höchstgrenze (`Lesart.grenze`) zu einem anderen Ergebnis als eine Kürzung des tatsächlich erfassten Betrags (`Lesart.betrag`).
  Kein Rechtssatz dazu; das Modell verlangt die Lesart.

## Befunde

* **Mindestens ein Fünftel der Pension geht nicht über (`rest_mindestens_ein_fuenftel`):** Der Übergang nach § 324 Abs 3 erfasst
  höchstens 80 Prozent. Die 13. und 14. Zahlung wird nach § 105 Abs 2 nur geleistet, wenn sie dem Berechtigten ungeschmälert
  zukommt (`ASVG.Auszahlung104`). Landesrecht kann weitere Beiträge aus dem Einkommen verlangen (nicht hier gerechnet; etwa
  `SbgSHG.Ansprueche`).

## Annahmen

1. ‚Unterhaltsberechtigte Angehörige‘ ist die Zahl derer, für die kraft Gesetzes Unterhalt zu leisten ist (Eingabe); mit dem
   ersten gilt 50 statt 80 Prozent, jeder weitere kürzt um 10 Prozentpunkte, nie unter null.
2. ‚Dem Angehörigen verbleibender Teil der Pension‘ (Satz 3) und das Nettoeinkommen (§ 292 Abs 3) sind Eingaben je Angehörigem, die
   Fehlbeträge werden addiert; der Richtsatz
   nach § 293 Abs 1 lit a sublit bb ist Eingabe.
3. Fristenden an Samstag, Sonntag oder Feiertag sind offen.
4. § 330 Abs 3 sagt nicht, ob die Benachrichtigung vor der Fälligkeit liegen muss; das Modell verlangt nur, dass beides geschehen ist.

Überlebender Mutant (`tools/mutiere.py`), ohne Unterschied: in `geldErsatzRechtzeitig` ist bei Kenntnis am Tag der
Zuerkennung beide Wahl derselbe Tag.

## Nicht modelliert

* Fristverlängerungen und Hemmungen des Frühjahrs 2020 (COVID-19); ob sie § 330 erfassen, ist nicht geprüft.
* § 324 Abs 1 (Grundversorgung des Bundes wird wie Sozialhilfe behandelt, keine eigene Eingabe); § 327: welche Leistungen nach § 325
  oder § 326 schon gedeckt sind, ist Eingabe.
* § 331: Bevorschussung nach dem AlVG, dort gerechnet (`AlVG.Pensionsleistungen`).
* § 13 BPGG (Übergang des Pflegegeldes im Heim) steht in `BPGG.AnrechnungRuhenRueckforderung`.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 324 bis 331 ASVG, OGH RS0125165, RS0133876 | `rest_mindestens_ein_fuenftel`, `uebergang_hoechstens_kosten`, `abzug329_hoechstens_haelfte`

namespace AustrianLawLean.ASVG.Sozialhilfeersatz324

open AustrianLawLean.AVG.Fristen (Datum)
open AustrianLawLean.Grundlagen.Fristende (rechtzeitigMitOderOhneVerschiebung)
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-! ## Ersatz an den Sozialhilfeträger (§ 324 Abs 1 und 2) -/

/-- § 324 Abs 2: Die Schranke des Abs 2 allein (kein Anspruch daraus): Ersatz für Geldleistungen nur, wenn sie während des Feststellungsverfahrens oder bei nachgewiesener verspäteter
    Auszahlung gewährt werden; für Sachleistungen ohne diese Schranke.
    @key 10008147/p324/abs2 -/
def ersatzNichtGesperrt324Abs2 (geldleistung waehrendVerfahren verspaeteteAuszahlungNachgewiesen : Bool) : Bool :=
  !geldleistung || waehrendVerfahren || verspaeteteAuszahlungNachgewiesen

/-- § 324 Abs 1 Satz 1: Bei Geldleistungen höchstens bis zur Höhe der Versicherungsleistung, auf die der Unterstützte in dieser
    Zeit Anspruch hat (Cent).
    @key 10008147/p324/abs1/satz1 -/
def ersatzGeld (sozialhilfe versicherungsleistung : Nat) : Nat := min sozialhilfe versicherungsleistung

/-- § 324 Abs 1 Satz 1, zweiter Halbsatz: Für Sachleistungen die erwachsenen Kosten, soweit dem Versicherungsträger selbst solche
    erwachsen wären; bei Abgeltung nach § 328 nicht. -/
def ersatzSachleistung (kostenSozialhilfe kostenVersicherungstraeger : Nat) (abgeltung328 : Bool) : Option Nat :=
  if abgeltung328 then none else some (min kostenSozialhilfe kostenVersicherungstraeger)

/-- § 324 Abs 1 Satz 2: Werden Angehörige unterstützt, haftet nur der Teil des Anspruchs, den der Berechtigte mit Rücksicht auf
    diese Angehörigen hat.
    @key 10008147/p324/abs1/satz2 -/
def deckelBeiAngehoerigen (unterstuetztIstAngehoeriger : Bool) (anspruch anteilFuerAngehoerige : Nat) : Nat :=
  if unterstuetztIstAngehoeriger then min anspruch anteilFuerAngehoerige else anspruch

/-! ## Die Pension im Heim (§ 324 Abs 3 und 4) -/

/-- § 324 Abs 3 Satz 1: Höchstanteil des Anspruchs in Prozent: 80 ohne gesetzliche Unterhaltspflicht, 50 mit einem Angehörigen;
    je weiterem um 10 Punkte weniger (Satz 2). -/
def grenzeProzent (angehoerige : Nat) : Nat :=
  if angehoerige = 0 then 80 else 50 - 10 * (angehoerige - 1)

/-- Wie die Kürzung für weitere Angehörige gelesen wird (§ 324 Abs 3 Satz 2). -/
inductive Lesart where
  /-- Die Höchstgrenze sinkt: erfasst ist min(Verpflegskosten, gekürzte Grenze). -/
  | grenze
  /-- Der erfasste Betrag sinkt: min(Verpflegskosten, 50 Prozent) abzüglich 10 Prozent des Anspruchs je weiterem. -/
  | betrag
  deriving DecidableEq, Repr

/-- § 324 Abs 3 Sätze 1 und 2 (Sozialhilfe, Jugendwohlfahrt, Behindertenhilfe des Landes): der auf den Kostenträger übergehende
    Teil der Pension (Cent) bei `verpflegskosten` und `angehoerige` Unterhaltsberechtigten. `pension` umfasst Zulagen und Zuschläge.
    @key 10008147/p324/abs3/satz1
    @key 10008147/p324/abs3/satz2 -/
def uebergangVorRichtsatz (l : Lesart) (pension verpflegskosten angehoerige : Nat) : Nat :=
  match l with
  | .grenze => min verpflegskosten (pension * grenzeProzent angehoerige / 100)
  | .betrag =>
    if angehoerige = 0 then min verpflegskosten (pension * 80 / 100)
    else min verpflegskosten (pension * 50 / 100) - pension * (10 * (angehoerige - 1)) / 100

/-- § 324 Abs 3 Satz 3: Der Übergang vermindert sich in dem Maß, als der dem Angehörigen verbleibende Teil der Pension samt
    dessen sonstigem Nettoeinkommen den Richtsatz nicht erreicht. `angehoerige` ist je Unterhaltsberechtigtem das Paar (verbleibender
    Teil, sonstiges Nettoeinkommen); ein Überschuss des einen gleicht den Fehlbetrag des anderen nicht aus.
    @key 10008147/p324/abs3/satz3 -/
def uebergang324 (l : Lesart) (pension verpflegskosten : Nat) (angehoerige : List (Nat × Nat)) (richtsatz : Nat) : Nat :=
  uebergangVorRichtsatz l pension verpflegskosten angehoerige.length - (angehoerige.map (fun a => richtsatz - (a.1 + a.2))).sum

/-- Was dem Berechtigten (und seinen Angehörigen) von der laufenden Pension bleibt. -/
def restPension (l : Lesart) (pension verpflegskosten : Nat) (angehoerige : List (Nat × Nat)) (richtsatz : Nat) : Nat :=
  pension - uebergang324 l pension verpflegskosten angehoerige richtsatz

/-- § 324 Abs 3 Satz 4: Die für Angehörige belassenen Beträge können unmittelbar an diese gezahlt werden (kein Anspruch darauf).
    @key 10008147/p324/abs3/satz4 -/
def direktAnAngehoerigeMoeglich (belassenFuerAngehoerige : Nat) : Wertung := if 0 < belassenFuerAngehoerige then offen else nein

/-- Wo und auf wessen Kosten jemand verpflegt wird (§ 324 Abs 3 und 4). -/
inductive Unterbringung where
  /-- Heim oder Pflegestelle auf Kosten eines Sozialhilfeträgers. -/
  | sozialhilfe
  /-- Auf Kosten eines Trägers der Jugendwohlfahrt. -/
  | jugendwohlfahrt
  /-- Auf Kosten eines Landes im Rahmen der Behindertenhilfe. -/
  | behindertenhilfe
  /-- § 324 Abs 4: forensisch-therapeutisches Zentrum oder Einrichtung nach § 21 Abs 1 StGB oder § 179a StVG auf Kosten des Bundes. -/
  | massnahmenvollzugBund
  /-- Keine dieser Unterbringungen, etwa auf eigene Kosten. -/
  | sonstige
  deriving DecidableEq, Repr

/-- Wem der übergegangene Teil gebührt. -/
inductive Empfaenger where
  | sozialhilfetraeger
  | jugendwohlfahrt
  | land
  | bund
  deriving DecidableEq, Repr

/-- § 324 Abs 3 und 4: Wem der Übergang zugutekommt. Abs 4 verlangt nach RS0133876 eine Rundumbetreuung; dort zählen auch
    Personen mit Anspruch auf Rehabilitationsgeld. `none`: kein Übergang nach diesen Absätzen.
    @key 10008147/p324/abs4/satz1 -/
def empfaenger (u : Unterbringung) (rundumbetreuung : Bool) : Option Empfaenger :=
  match u with
  | .sozialhilfe => some .sozialhilfetraeger
  | .jugendwohlfahrt => some .jugendwohlfahrt
  | .behindertenhilfe => some .land
  | .massnahmenvollzugBund => if rundumbetreuung then some .bund else none
  | .sonstige => none

/-- § 324 Abs 4 Satz 2: Der Versicherungsträger kann den Betrag direkt an die Einrichtung auszahlen.
    @key 10008147/p324/abs4/satz2 -/
def direktAnEinrichtungMoeglich (u : Unterbringung) : Wertung :=
  if u = .massnahmenvollzugBund then offen else nein

/-- § 105 Abs 2 für das Heim: Die Sonderzahlungen werden nur geleistet, wenn sie dem Berechtigten ungeschmälert zukommen
    (`ASVG.Auszahlung104.sonderzahlungAnDritte`). -/
def sonderzahlungImHeim (sonderzahlung : Nat) (anBerechtigte : Bool) : Nat :=
  Auszahlung104.sonderzahlungAnDritte sonderzahlung anBerechtigte

/-! ## Aus welchen Leistungen ersetzt wird (§§ 325 bis 327) -/

/-- § 325 Abs 1 und § 326 Abs 1: Aus Kranken- und Unfallversicherungsleistungen nur, wenn die Sozialhilfe wegen desselben
    Versicherungsfalls gewährt wurde, auf den sich der Anspruch gründet (Krankheit, Arbeitsunfähigkeit, Mutterschaft;
    Arbeitsunfall oder Berufskrankheit). Fälle werden durch Nummern unterschieden.
    @key 10008147/p325/abs1
    @key 10008147/p326/abs1 -/
def ersatzAusSelbemGrund (sozialhilfeWegenFall anspruchAusFall : Nat) : Bool := sozialhilfeWegenFall == anspruchAusFall

/-- Sozialversicherungszweig. -/
inductive Zweig where
  | krankenversicherung
  | unfallversicherung
  | pensionsversicherung
  deriving DecidableEq, Repr

/-- Art der Leistung der Sozialhilfe. -/
inductive Sozialhilfeleistung where
  /-- Kosten der Bestattung. -/
  | bestattung
  /-- Wegen Krankheit, Arbeitsunfähigkeit oder Mutterschaft. -/
  | wegenKrankheit
  /-- Wegen eines Arbeitsunfalls oder einer Berufskrankheit. -/
  | wegenArbeitsunfall
  /-- Sonstige Unterstützung. -/
  | sonstige
  deriving DecidableEq, Repr

/-- §§ 325 Abs 2, 326 Abs 2 und 327 Satz 1: Aus welchem Zweig die Sozialhilfeleistung zu ersetzen ist. Aus der Kranken- oder
    Unfallversicherung nur, wenn dort ein Ersatzanspruch nach § 325 bzw. § 326 besteht (`anspruch325oder326`, der Anspruch zur Art
    der Leistung; Bestattung: § 326 Abs 2 Z 1); sonst aus der Pensionsversicherung (§ 327 Satz 1).
    @key 10008147/p325/abs2
    @key 10008147/p326/abs2/satz1
    @key 10008147/p326/abs2/z1
    @key 10008147/p326/abs2/z2
    @key 10008147/p327/t1/satz1 -/
def ersatzAus (art : Sozialhilfeleistung) (anspruch325oder326 : Bool) : Zweig :=
  match art, anspruch325oder326 with
  | .bestattung, true => .unfallversicherung
  | .wegenKrankheit, true => .krankenversicherung
  | .wegenArbeitsunfall, true => .unfallversicherung
  | _, _ => .pensionsversicherung

/-- Leistungen der Pensionsversicherung. -/
inductive PvLeistung where
  | pension
  | ausgleichszulage
  | uebergangsgeld306
  | andere
  deriving DecidableEq, Repr

/-- § 327: Nur Pensionen (auch die Ausgleichszulage, RS0125165) und Übergangsgeld nach § 306, andere Leistungen nicht.
    @key 10008147/p327/t1/satz2 -/
def pvLeistungHeranziehbar : PvLeistung → Bool
  | .andere => false
  | _ => true

/-! ## Abgeltung, Abzug und Fristen (§§ 328 bis 330) -/

/-- § 328: Kosten einer mit Arbeitsunfähigkeit verbundenen Krankenbehandlung werden mit dem halben Krankengeld je Tag abgegolten
    (Cent, mit Bruchteilen); ohne Arbeitsunfähigkeit regelt § 328 nichts. Das Krankengeld schließt Erhöhungen ein (RS0083957).
    @key 10008147/p328/t1 -/
def abgeltung328 (arbeitsunfaehig : Bool) (tage krankengeld : Nat) : Option Rat :=
  if arbeitsunfaehig then some ((tage : Rat) * krankengeld / 2) else none

/-- § 329 Satz 1: Der Träger zieht die aufgewendeten Beträge von den Geldleistungen ab, bei wiederkehrenden Leistungen nie mehr als
    die Hälfte der einzelnen fälligen Leistung; Satz 2: ohne Zustimmung (`zugestimmt` ändert nichts).
    @key 10008147/p329/t1/satz1
    @key 10008147/p329/t1/satz2 -/
def abzug329 (offenerBetrag leistung : Nat) (wiederkehrend _zugestimmt : Bool) : Nat :=
  if wiederkehrend then min offenerBetrag (leistung / 2) else min offenerBetrag leistung

/-- § 330 Abs 1: Sachleistungsersatz spätestens sechs Monate nach Ablauf der Leistung der Sozialhilfe.
    @key 10008147/p330/abs1 -/
def sachErsatzRechtzeitig (leistungsende geltend : Datum) : Wertung :=
  rechtzeitigMitOderOhneVerschiebung (leistungsende.plusMonate 6) geltend

/-- § 330 Abs 2: Für Geldleistungen muss die Sozialhilfeleistung binnen 14 Tagen nach Zuerkennung (bei späterer Kenntnis des
    Versicherungsanspruchs binnen 14 Tagen danach) angezeigt und der Anspruch binnen zwei Monaten nach der Benachrichtigung vom
    Anfall geltend gemacht werden.
    @key 10008147/p330/abs2/satz1
    @key 10008147/p330/abs2/z1
    @key 10008147/p330/abs2/z2 -/
def geldErsatzRechtzeitig (zuerkennung : Datum) (kenntnis : Option Datum) (anzeige benachrichtigung geltend : Datum) : Wertung :=
  let ab := match kenntnis with
    | some k => if zuerkennung.toTag < k.toTag then k else zuerkennung
    | none => zuerkennung
  (rechtzeitigMitOderOhneVerschiebung (ab.plusTage 14) anzeige).und
    (rechtzeitigMitOderOhneVerschiebung (benachrichtigung.plusMonate 2) geltend)

/-- § 330 Abs 3: Ausgeschlossen ist der Geldleistungsersatz für eine Zeit, für die eine Geldleistung schon fällig war, wenn der
    Sozialhilfeträger nach seiner Anzeige vom Anfall benachrichtigt wurde.
    @key 10008147/p330/abs3 -/
def ausgeschlossen330Abs3 (angezeigt benachrichtigt leistungFaellig : Bool) : Bool := angezeigt && benachrichtigt && leistungFaellig

/-! ## Mittel für die Länder (§ 330b) und Bevorschussung (§ 331) -/

/-- § 330b: 100 Millionen Euro im Jahr an die Länder nach der Wohnbevölkerung (Cent, mit Bruchteilen), ab 2018; davor nicht
    belegt. `land` ≤ `gesamt`.
    @key 10008147/p330b/t1
    @nicht-modelliert p331/t1: reiner Verweis auf die Vorschüsse nach dem AlVG -/
def anteil330b (jahr land gesamt : Nat) : Option Rat :=
  if jahr < 2018 || gesamt = 0 || gesamt < land then none else some ((10000000000 : Rat) * land / gesamt)

/-! ## Sätze -/

/-- § 324 Abs 3: Bei jeder Lesart und jeder Angehörigenzahl gehen mindestens ein Fünftel der Pension nicht über. -/
theorem rest_mindestens_ein_fuenftel (l : Lesart) (p v : Nat) (a : List (Nat × Nat)) (r : Nat) :
    p - p * 80 / 100 ≤ restPension l p v a r := by
  have h : uebergangVorRichtsatz l p v a.length ≤ p * 80 / 100 := by
    unfold uebergangVorRichtsatz
    cases l
    · have : grenzeProzent a.length ≤ 80 := by unfold grenzeProzent; split <;> omega
      exact Nat.le_trans (Nat.min_le_right _ _) (Nat.div_le_div_right (Nat.mul_le_mul_left p this))
    · show (if a.length = 0 then _ else _) ≤ _
      split
      · exact Nat.min_le_right _ _
      · exact Nat.le_trans (Nat.sub_le _ _)
          (Nat.le_trans (Nat.min_le_right _ _) (Nat.div_le_div_right (Nat.mul_le_mul_left p (by decide))))
  have h2 : uebergang324 l p v a r ≤ uebergangVorRichtsatz l p v a.length := Nat.sub_le _ _
  unfold restPension; omega

/-- Der Übergang übersteigt nie die Verpflegskosten. -/
theorem uebergang_hoechstens_kosten (l : Lesart) (p v : Nat) (a : List (Nat × Nat)) (r : Nat) :
    uebergang324 l p v a r ≤ v := by
  have h : uebergangVorRichtsatz l p v a.length ≤ v := by
    unfold uebergangVorRichtsatz
    cases l
    · exact Nat.min_le_left _ _
    · show (if a.length = 0 then _ else _) ≤ _
      split
      · exact Nat.min_le_left _ _
      · exact Nat.le_trans (Nat.sub_le _ _) (Nat.min_le_left _ _)
  exact Nat.le_trans (Nat.sub_le _ _) h

/-- § 105 Abs 2: Die Sonderzahlung wird im Heim nur geleistet, wenn sie dem Berechtigten ganz zukommt, dann in voller Höhe. -/
theorem sonderzahlung_bleibt_im_heim (s : Nat) : sonderzahlungImHeim s true = s ∧ sonderzahlungImHeim s false = 0 := ⟨rfl, rfl⟩

/-- § 329: Bei wiederkehrenden Leistungen bleibt mindestens die Hälfte, mit oder ohne Zustimmung gleich. -/
theorem abzug329_hoechstens_haelfte (o l : Nat) (z : Bool) :
    abzug329 o l true z ≤ l / 2 ∧ abzug329 o l true true = abzug329 o l true false := by
  unfold abzug329; exact ⟨by simpa using Nat.min_le_right _ _, rfl⟩

/-! ## Beispiele -/

/-- Pension 1 500 Euro, Verpflegskosten 3 000 Euro: allein 1 200 Euro, mit einem Angehörigen 750, mit zweien 600; das Ergebnis
    ist in beiden Lesarten gleich. -/
example : uebergangVorRichtsatz .grenze 150000 300000 0 = 120000 ∧ uebergangVorRichtsatz .grenze 150000 300000 1 = 75000 ∧
    uebergangVorRichtsatz .grenze 150000 300000 2 = 60000 ∧ uebergangVorRichtsatz .betrag 150000 300000 2 = 60000 ∧
    uebergangVorRichtsatz .grenze 150000 300000 6 = 0 ∧ uebergangVorRichtsatz .betrag 150000 300000 7 = 0 := by decide

/-- Verpflegskosten unter der Grenze (500 Euro, zwei Angehörige): Die Lesarten trennen sich, 500 gegen 350 Euro. -/
example : uebergangVorRichtsatz .grenze 150000 50000 2 = 50000 ∧ uebergangVorRichtsatz .betrag 150000 50000 2 = 35000 := by
  decide

/-- Richtsatz 1 300 Euro: Bleiben dem Angehörigen 750 Euro und hat er 400 Euro netto, sinkt der Übergang um 150 Euro; reichen
    900 Euro Netto, bleibt er. Ohne Angehörige zählt der Richtsatz nicht. -/
example : uebergang324 .grenze 150000 300000 [(75000, 40000)] 130000 = 60000 ∧
    uebergang324 .grenze 150000 300000 [(75000, 90000)] 130000 = 75000 ∧
    uebergang324 .grenze 150000 300000 [] 130000 = 120000 ∧
    restPension .grenze 150000 300000 [] 0 = 30000 := by decide

/-- Zwei Angehörige: Der Überschuss des einen (200 Euro) gleicht den Fehlbetrag des anderen (150 Euro) nicht aus: 600 minus 150. -/
example : uebergang324 .grenze 150000 300000 [(75000, 40000), (75000, 75000)] 130000 = 45000 := by decide

/-- Empfänger je Unterbringung; der Maßnahmenvollzug braucht Rundumbetreuung. -/
example : empfaenger .sozialhilfe false = some .sozialhilfetraeger ∧ empfaenger .jugendwohlfahrt false = some .jugendwohlfahrt ∧
    empfaenger .behindertenhilfe false = some .land ∧ empfaenger .massnahmenvollzugBund true = some .bund ∧
    empfaenger .massnahmenvollzugBund false = none ∧ empfaenger .sonstige true = none ∧
    direktAnAngehoerigeMoeglich 100 = offen ∧ direktAnAngehoerigeMoeglich 1 = offen ∧ direktAnAngehoerigeMoeglich 0 = nein ∧
    direktAnEinrichtungMoeglich .massnahmenvollzugBund = offen ∧ direktAnEinrichtungMoeglich .sozialhilfe = nein := by decide

/-- § 324 Abs 1 und 2: Gelddeckel, Sachleistungen, Angehörigenanteil, nur während des Verfahrens oder bei Verzug. -/
example : ersatzGeld 90000 70000 = 70000 ∧ ersatzGeld 50000 70000 = 50000 ∧
    ersatzSachleistung 500 400 false = some 400 ∧ ersatzSachleistung 500 400 true = none ∧
    deckelBeiAngehoerigen true 1000 200 = 200 ∧ deckelBeiAngehoerigen false 1000 200 = 1000 ∧
    ersatzNichtGesperrt324Abs2 true false false = false ∧ ersatzNichtGesperrt324Abs2 true true false = true ∧ ersatzNichtGesperrt324Abs2 true false true = true ∧
    ersatzNichtGesperrt324Abs2 false false false = true := by decide

/-- §§ 325 bis 327: derselbe Grund, der Zweig, nur Pension und Übergangsgeld. -/
example : ersatzAusSelbemGrund 7 7 = true ∧ ersatzAusSelbemGrund 7 8 = false ∧
    ersatzAus .wegenKrankheit true = .krankenversicherung ∧ ersatzAus .wegenKrankheit false = .pensionsversicherung ∧
    ersatzAus .bestattung true = .unfallversicherung ∧ ersatzAus .bestattung false = .pensionsversicherung ∧
    ersatzAus .wegenArbeitsunfall true = .unfallversicherung ∧ ersatzAus .wegenArbeitsunfall false = .pensionsversicherung ∧
    ersatzAus .sonstige true = .pensionsversicherung ∧
    pvLeistungHeranziehbar .pension = true ∧ pvLeistungHeranziehbar .ausgleichszulage = true ∧
    pvLeistungHeranziehbar .uebergangsgeld306 = true ∧ pvLeistungHeranziehbar .andere = false := by decide

/-- §§ 328, 329: Abgeltung halbes Krankengeld je Tag; Abzug höchstens die Hälfte, bei einmaligen Leistungen bis zur Höhe. -/
example : abgeltung328 true 10 4000 = some 20000 ∧ abgeltung328 false 10 4000 = none ∧
    abzug329 1000 1500 true false = 750 ∧ abzug329 500 1500 true false = 500 ∧ abzug329 2000 1500 false false = 1500 := by
  decide +kernel

/-- § 330: sechs Monate für Sachleistungen; 14 Tage und zwei Monate für Geldleistungen; spätere Kenntnis verschiebt die
    Anzeigefrist. -/
example : sachErsatzRechtzeitig ⟨2026, 3, 2⟩ ⟨2026, 9, 2⟩ = ja ∧ sachErsatzRechtzeitig ⟨2026, 3, 2⟩ ⟨2026, 9, 3⟩ = nein ∧
    geldErsatzRechtzeitig ⟨2026, 3, 2⟩ none ⟨2026, 3, 16⟩ ⟨2026, 4, 1⟩ ⟨2026, 6, 1⟩ = ja ∧
    geldErsatzRechtzeitig ⟨2026, 3, 2⟩ none ⟨2026, 3, 17⟩ ⟨2026, 4, 1⟩ ⟨2026, 6, 1⟩ = nein ∧
    geldErsatzRechtzeitig ⟨2026, 3, 2⟩ (some ⟨2026, 3, 9⟩) ⟨2026, 3, 23⟩ ⟨2026, 4, 1⟩ ⟨2026, 6, 1⟩ = ja ∧
    geldErsatzRechtzeitig ⟨2026, 3, 2⟩ none ⟨2026, 3, 16⟩ ⟨2026, 4, 1⟩ ⟨2026, 6, 2⟩ = nein ∧
    ausgeschlossen330Abs3 true true true = true ∧ ausgeschlossen330Abs3 true false true = false := by decide +kernel

/-- § 330b: ein Land mit einem Zehntel der Bevölkerung bekommt 10 Millionen Euro; vor 2018 nichts Belegtes. -/
example : anteil330b 2026 100 1000 = some 1000000000 ∧ anteil330b 2017 100 1000 = none ∧ anteil330b 2026 0 0 = none ∧
    anteil330b 2026 11 10 = none ∧
    anteil330b 2018 10 10 = some 10000000000 := by decide +kernel

end AustrianLawLean.ASVG.Sozialhilfeersatz324
