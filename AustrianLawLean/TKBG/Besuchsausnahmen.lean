import AustrianLawLean.TKBG.Besuchspflicht
import AustrianLawLean.Grundlagen.Fristende

/-!
# Tiroler Kinderbildungs- und Kinderbetreuungsgesetz: Ausnahmen von der Besuchspflicht (§ 26 Abs 2 bis 7)

Wortlaut aus dem RIS, Dokumentnummer LTI40051531 (Gesetzesnummer 20000439), CC BY 4.0.

§ 26 Abs 2 Satz 2: „Die Besuchspflicht gilt während des Kindergartenjahres, ausgenommen bei einer allfälligen Unbenützbarkeit
des Gebäudes sowie bei Vorliegen der sonstigen im § 8 Abs. 8 des Schulzeitgesetzes 1985 angeführten Gründe.“

§ 26 Abs 3: „Die Gemeinde hat die Eltern der in Betracht kommenden Kinder spätestens im Dezember vor dem Beginn des
verpflichtenden Kindergartenjahres schriftlich über die Besuchspflicht zu informieren.“

§ 26 Abs 4: „Nach Anzeige durch die Eltern können Kinder von der Besuchspflicht nach Abs. 1 ausgenommen werden, wenn a) ihnen
aus medizinischen Gründen, aufgrund eines besonderen sonderpädagogischen Förderbedarfs, aufgrund schwieriger Wegverhältnisse
oder aufgrund der Entfernung zwischen ihrem Wohnort und der nächstgelegenen Kindergartengruppe der Besuch nicht zugemutet
werden kann, b) sie vorzeitig die Schule besuchen, c) sie einen Praxiskindergarten im Sinn des § 1 Abs. 2 lit. a besuchen,
d) sie eine sonstige Kinderbetreuungsgruppe besuchen und sichergestellt ist, dass die Bildungsaufgaben im Sinn des § 5
Abs. 1 und 2 dort entsprechend wahrgenommen werden, e) sie häuslich erzogen oder im Rahmen einer Tagesbetreuung betreut
werden und die Eltern schriftlich erklären, dass die Erfüllung der Bildungsaufgaben sowie die Werteerziehung gewährleistet
sind und die Kinder keiner Förderung in der Bildungssprache Deutsch bedürfen.“

§ 26 Abs 5: „Eine Anzeige nach Abs. 4 ist bis spätestens Ende Februar vor dem Beginn des Kindergartenjahres bei der Gemeinde,
in der das Kind seinen Hauptwohnsitz hat, schriftlich einzubringen.“

§ 26 Abs 6: „Liegen die Voraussetzungen für eine Ausnahme nicht vor, so hat die Bezirksverwaltungsbehörde den Eltern binnen
sechs Wochen ab dem Einlangen der vollständigen Anzeige die Ausnahme von der Besuchspflicht zu versagen. […] Lässt die
Bezirksverwaltungsbehörde die genannte Frist verstreichen, so gilt die Ausnahme von der Besuchspflicht als genehmigt.“

§ 26 Abs 7: „Besuchspflichtige Kinder dürfen der Kindergartengruppe nur im Fall einer gerechtfertigten Verhinderung
fernbleiben. Eine solche liegt insbesondere bei einer Erkrankung des Kindes oder der Eltern, bei Urlaub im Ausmaß von
höchstens fünf Wochen innerhalb des Kindergartenjahres sowie bei außergewöhnlichen Ereignissen vor.“

§ 28 Abs 4 letzter Satz (LTI40047737): „Die Eltern von besuchspflichtigen Kindern (§ 26) haben dafür zu sorgen, dass ihre Kinder
der Besuchspflicht nachkommen.“ § 48 Abs 1 lit r und Abs 2 lit b (LTI40053195): wer als Elternteil gegen diese Verpflichtung
verstößt, ist „mit einer Geldstrafe bis zu 440,- Euro“ zu bestrafen.

## Geltungsbeginn

Fassung LTI40051531. Die Funktionen mit `stichtag` rechnen ab dem 24. Dezember 2026 (Tag des Modells); für frühere Tage geben
sie `offen`, weil die früheren Fassungen nicht modelliert sind.

## Lesart

* **Ende Februar** ist der letzte Tag des Februar (28. oder 29.). Fällt er auf einen freien Tag, ist offen, ob die Frist nach
  § 33 Abs 2 AVG auf den nächsten Werktag rückt; das Modell führt beide Enden.
* **Verspätete Anzeige.** Der Wortlaut nennt keine Folge; das Modell gibt `offen`.
* **Genehmigungsfiktion** (Abs 6). Die Frist läuft sechs Wochen (42 Tage) ab dem Einlangen der vollständigen Anzeige; ob ihr
  Ende an einem freien Tag verschoben wird, ist offen. Ein innerhalb der Frist erlassener Versagungsbescheid verhindert die
  Ausnahme; nach Ablauf gilt sie als genehmigt, auch wenn die Voraussetzungen fehlen.
* **Fünf Wochen Urlaub** sind 35 Kalendertage.
* **„insbesondere“** (Abs 7): andere Gründe als die genannten bleiben `offen`.

## Rechtsprechung

Siehe `TKBG.Besuchspflicht`.

## Nicht modelliert

* § 26 Abs 5 Satz 2 und 3 (Begründung und Unterlagen, Sprachstandsnachweis bei lit e): Ordnungsvorschriften ohne genannte
  Rechtsfolge; die Behörde kann die Anzeige als nicht vollständig behandeln, das Datum der Vollständigkeit ist Eingabe.
* § 26 Abs 6 Satz 1 (Weiterleitung) und Satz 3 (Kenntnisnahme), § 26 Abs 8 (Besuchszeiten durch den Erhalter).
* § 40 Abs 2 (Pauschalersatz an den Erhalter): Zahlung zwischen Land und Erhalter.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 26 Abs 2 bis 7 TKBG (Tirol): Ausnahmegründe, Anzeige bis Ende Februar, Sechswochenfrist mit Genehmigungsfiktion, Informationspflicht, Fernbleiben | `ausnahmegrund`, `anzeigeRechtzeitig`, `ausnahmeStand`, `fernbleibenGerechtfertigt`

namespace AustrianLawLean.TKBG.Besuchsausnahmen

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende

/-- Ab diesem Tag rechnet das Modell; die früheren Fassungen sind nicht modelliert. -/
def modellBeginn : Datum := ⟨2026, 12, 24⟩

/-! ## Abs 4: die Ausnahmegründe -/

/-- Die Tatsachen und Wertungen zu den Gründen des § 26 Abs 4. -/
structure Lage where
  /-- Lit a: Der Besuch ist aus medizinischen Gründen, wegen sonderpädagogischen Förderbedarfs, Wegverhältnissen oder
  Entfernung nicht zumutbar. -/
  unzumutbar : Wertung := .offen
  /-- Lit b: Vorzeitiger Schulbesuch. -/
  vorzeitigSchule : Bool
  /-- Lit c: Besuch eines Praxiskindergartens. -/
  praxiskindergarten : Bool
  /-- Lit d: Besuch einer sonstigen Kinderbetreuungsgruppe. -/
  sonstigeGruppe : Bool
  /-- Lit d: Die Bildungsaufgaben sind dort sichergestellt. -/
  bildungsaufgabenSichergestellt : Wertung := .offen
  /-- Lit e: häusliche Erziehung oder Tagesbetreuung. -/
  haeuslichOderTagesbetreuung : Bool
  /-- Lit e: schriftliche Erklärung der Eltern (Bildungsaufgaben, Werteerziehung). -/
  elternErklaerung : Bool
  /-- Lit e: Das Kind braucht Förderung in der Bildungssprache Deutsch. -/
  brauchtDeutschfoerderung : Wertung := .offen

/-- § 26 Abs 4: Liegt ein Ausnahmegrund vor? (Ohne Anzeige und Verfahren.) -/
def ausnahmegrund (l : Lage) : Wertung :=
  (l.unzumutbar.oder (.ofBool (l.vorzeitigSchule || l.praxiskindergarten))).oder
    (((Wertung.ofBool l.sonstigeGruppe).und l.bildungsaufgabenSichergestellt).oder
      ((Wertung.ofBool (l.haeuslichOderTagesbetreuung && l.elternErklaerung)).und l.brauchtDeutschfoerderung.nicht))

/-! ## Abs 5: Anzeigefrist -/

/-- § 26 Abs 5: der letzte Tag des Februar des Jahres. -/
def endeFebruar (jahr : Nat) : Datum := ⟨jahr, 2, Datum.tageImMonat jahr 2⟩

/-- § 26 Abs 5: Ist die Anzeige für das Kindergartenjahr, das im September `jahr` beginnt, rechtzeitig? Bis zum letzten Februartag
`ja`; fällt er auf einen freien Tag, bis zum nächsten Werktag `offen`; danach `nein`. -/
def anzeigeRechtzeitig (jahr : Nat) (eingebracht : Datum) : Wertung :=
  rechtzeitigMitOderOhneVerschiebung (endeFebruar jahr) eingebracht

/-! ## Abs 6: Sechswochenfrist -/

/-- Der Stand einer Ausnahme. -/
inductive Stand where
  /-- Die Ausnahme gilt als genehmigt. -/
  | genehmigt
  /-- Die Ausnahme ist versagt. -/
  | versagt
  /-- Die Frist läuft noch. -/
  | schwebend
  /-- Das Ergebnis hängt an einer offenen Frage. -/
  | offen
  deriving DecidableEq, Repr

/-- Das Ende der Sechswochenfrist ab dem Einlangen der vollständigen Anzeige. -/
def fristEnde (einlangen : Datum) : Ende :=
  let r := einlangen.plusTage 42
  Ende.aus r.toTag (fristendeAvg33 r).toTag

/-- § 26 Abs 6: der Stand am Tag `heute`; `versagung` ist der Tag, an dem der Versagungsbescheid erlassen wurde. -/
def ausnahmeStand (einlangen : Datum) (versagung : Option Datum) (heute : Datum) : Stand :=
  let e := fristEnde einlangen
  match versagung with
  | some v =>
    match e.rechtzeitig v.toTag with
    | .ja => .versagt
    | .nein => .genehmigt
    | .offen => .offen
  | none =>
    if e.spaet < heute.toTag then .genehmigt
    else if heute.toTag ≤ e.frueh then .schwebend
    else .offen

/-! ## Abs 3: Information, Abs 2: Zeiten ohne Pflicht -/

/-- § 26 Abs 3: Die Information ist rechtzeitig, wenn sie spätestens am 31. Dezember vor dem Kindergartenjahr erfolgt, das im
September `jahr` beginnt. -/
def informationRechtzeitig (jahr : Nat) (informiert : Datum) : Bool :=
  Datum.le informiert ⟨jahr - 1, 12, 31⟩

/-- § 26 Abs 2 Satz 2: Gilt die Besuchspflicht an diesem Tag? Nur im Kindergartenjahr, nicht bei Unbenützbarkeit des Gebäudes
oder einem Grund nach § 8 Abs 8 Schulzeitgesetz 1985. -/
def pflichtAmTag (imKindergartenjahr gebaeudeUnbenuetzbar grundNachSchulzeitgesetz : Bool) : Bool :=
  imKindergartenjahr && !gebaeudeUnbenuetzbar && !grundNachSchulzeitgesetz

/-! ## Abs 7: Fernbleiben -/

/-- Die Gründe des Fernbleibens. -/
inductive Grund where
  /-- Erkrankung des Kindes oder der Eltern. -/
  | erkrankung
  /-- Urlaub; `tageImJahr` sind die Urlaubstage im Kindergartenjahr einschließlich dieses Urlaubs. -/
  | urlaub (tageImJahr : Nat)
  /-- Außergewöhnliches Ereignis. -/
  | aussergewoehnlich
  /-- Ein anderer Grund. -/
  | sonstiger
  deriving DecidableEq, Repr

/-- § 26 Abs 7: Ist das Fernbleiben gerechtfertigt? -/
def fernbleibenGerechtfertigt : Grund → Wertung
  | .erkrankung => .ja
  | .urlaub t => if t ≤ 35 then .ja else .offen
  | .aussergewoehnlich => .ja
  | .sonstiger => .offen

/-! ## Sätze -/

/-- Muster: ein Kind ohne jeden Ausnahmegrund. -/
def musterLage : Lage :=
  { unzumutbar := .nein, vorzeitigSchule := false, praxiskindergarten := false, sonstigeGruppe := false,
    bildungsaufgabenSichergestellt := .nein, haeuslichOderTagesbetreuung := false, elternErklaerung := false,
    brauchtDeutschfoerderung := .nein }

/-- § 26 Abs 4: ohne jeden Grund keine Ausnahme; vorzeitiger Schulbesuch und Praxiskindergarten genügen allein. -/
theorem gruende_beispiele :
    ausnahmegrund musterLage = .nein ∧
    ausnahmegrund { musterLage with vorzeitigSchule := true } = .ja ∧
    ausnahmegrund { musterLage with praxiskindergarten := true } = .ja ∧
    ausnahmegrund { musterLage with sonstigeGruppe := true } = .nein ∧
    ausnahmegrund { musterLage with sonstigeGruppe := true, bildungsaufgabenSichergestellt := .ja } = .ja ∧
    ausnahmegrund { musterLage with unzumutbar := .offen } = .offen := by
  decide

/-- § 26 Abs 4 lit e: Häusliche Erziehung mit Erklärung ist eine Ausnahme nur, wenn keine Deutschförderung nötig ist; ohne
Erklärung nicht. -/
theorem haeusliche_erziehung :
    ausnahmegrund { musterLage with haeuslichOderTagesbetreuung := true, elternErklaerung := true } = .ja ∧
    ausnahmegrund { musterLage with haeuslichOderTagesbetreuung := true, elternErklaerung := true, brauchtDeutschfoerderung := .ja } = .nein ∧
    ausnahmegrund { musterLage with haeuslichOderTagesbetreuung := true } = .nein := by
  decide

/-- § 26 Abs 4: Ein vorzeitiger Schulbesuch ist in jeder Lage ein Ausnahmegrund. -/
theorem vorzeitige_schule_genuegt (l : Lage) (h : l.vorzeitigSchule = true) : ausnahmegrund l = .ja := by
  unfold ausnahmegrund
  cases hu : l.unzumutbar <;> cases hb : l.bildungsaufgabenSichergestellt <;> cases hd : l.brauchtDeutschfoerderung <;>
    cases hs : l.sonstigeGruppe <;> cases hha : l.haeuslichOderTagesbetreuung <;> cases hee : l.elternErklaerung <;>
    simp [h, Wertung.oder, Wertung.und, Wertung.nicht, Wertung.ofBool]

example : ausnahmegrund { musterLage with vorzeitigSchule := true, unzumutbar := .offen } = .ja := by decide

/-- § 26 Abs 5: Für das Kindergartenjahr 2027/28 ist die Anzeige am 28. Februar 2027 (ein Sonntag) rechtzeitig, am 1. März offen,
am 2. März nicht. Im Schaltjahr 2028 ist der 29. Februar (ein Dienstag) der letzte Tag. -/
theorem anzeige_grenzen :
    anzeigeRechtzeitig 2027 ⟨2027, 2, 28⟩ = .ja ∧ anzeigeRechtzeitig 2027 ⟨2027, 3, 1⟩ = .offen ∧
    anzeigeRechtzeitig 2027 ⟨2027, 3, 2⟩ = .nein ∧ anzeigeRechtzeitig 2028 ⟨2028, 2, 29⟩ = .ja ∧
    anzeigeRechtzeitig 2028 ⟨2028, 3, 1⟩ = .nein := by
  decide +kernel

/-- § 26 Abs 6: Anzeige vollständig am 1. März 2027: Die sechs Wochen enden am 12. April 2027 (Montag). Bis dahin schwebt die
Ausnahme, am 13. April gilt sie als genehmigt. Ein Versagungsbescheid am 12. April wirkt, am 13. April nicht mehr. -/
theorem sechs_wochen_grenzen :
    ausnahmeStand ⟨2027, 3, 1⟩ none ⟨2027, 4, 12⟩ = .schwebend ∧
    ausnahmeStand ⟨2027, 3, 1⟩ none ⟨2027, 4, 13⟩ = .genehmigt ∧
    ausnahmeStand ⟨2027, 3, 1⟩ (some ⟨2027, 4, 12⟩) ⟨2027, 5, 1⟩ = .versagt ∧
    ausnahmeStand ⟨2027, 3, 1⟩ (some ⟨2027, 4, 13⟩) ⟨2027, 5, 1⟩ = .genehmigt := by
  decide +kernel

/-- § 26 Abs 3: am 31. Dezember 2026 für 2027/28 rechtzeitig, am 1. Jänner 2027 nicht. -/
theorem information_grenzen :
    informationRechtzeitig 2027 ⟨2026, 12, 31⟩ = true ∧ informationRechtzeitig 2027 ⟨2027, 1, 1⟩ = false := by
  decide

/-- § 26 Abs 2: Die Pflicht gilt an einem Tag nur im Kindergartenjahr ohne einen der beiden Ausnahmegründe. -/
theorem pflichtAmTag_gdw (a b c : Bool) : pflichtAmTag a b c = true ↔ a = true ∧ b = false ∧ c = false := by
  cases a <;> cases b <;> cases c <;> decide

example : pflichtAmTag true false false = true := by decide

/-- § 26 Abs 7: bis 35 Urlaubstage gerechtfertigt, darüber nach dem Wortlaut offen („insbesondere“), ebenso andere Gründe. -/
theorem fernbleiben_grenzen :
    fernbleibenGerechtfertigt (.urlaub 35) = .ja ∧ fernbleibenGerechtfertigt (.urlaub 36) = .offen ∧
    fernbleibenGerechtfertigt .erkrankung = .ja ∧ fernbleibenGerechtfertigt .sonstiger = .offen := by
  decide

/-! ## §§ 28, 48: Strafe -/

/-- § 48 Abs 1 lit r und Abs 2 lit b: Höchststrafe in Cent für Eltern, die nicht für die Erfüllung der Besuchspflicht sorgen;
`none`, wenn die Pflicht nicht besteht oder das Kind gerechtfertigt fernbleibt (keine Übertretung nach diesem Tatbestand),
und bei offener Rechtfertigung. -/
def hoechststrafe (besuchspflichtig pflichtErfuellt : Bool) (fernbleiben : Wertung) : Option Nat :=
  if besuchspflichtig && !pflichtErfuellt && fernbleiben == .nein then some 44000 else none

/-- § 48 Abs 2 lit b: 440 Euro, nur wenn die Pflicht besteht, nicht erfüllt ist und kein Rechtfertigungsgrund vorliegt. -/
theorem strafe_faelle :
    hoechststrafe true false .nein = some 44000 ∧ hoechststrafe true true .nein = none ∧
    hoechststrafe false false .nein = none ∧ hoechststrafe true false .ja = none ∧
    hoechststrafe true false .offen = none := by
  decide

end AustrianLawLean.TKBG.Besuchsausnahmen
