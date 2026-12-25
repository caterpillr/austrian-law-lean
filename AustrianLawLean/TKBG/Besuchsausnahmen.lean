import AustrianLawLean.TKBG.Besuchspflicht
import AustrianLawLean.Grundlagen.Urlaubswochen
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

Fassung LTI40051531. Die frühere Fassung LTI40047735 (Stichtag 1. Jänner 2023) unterscheidet sich nur darin, dass sie die
‚Wohnsitzgemeinde‘ statt der ‚Hauptwohnsitzgemeinde‘ nennt. §§ 28 und 48 stehen in LTI40047737 und LTI40053195; die Höchststrafe
für Eltern (440 Euro) nannte auch die Fassung LTI40047753 (dort lit q). Die Entscheidungen LVwG-2020/32/1462-1 und LVwG-2022/17/1410-2 zitieren § 26
Abs 7 mit ‚höchstens drei Wochen‘ Urlaub: Die fünf Wochen gelten im Modell ab dem 1. Jänner 2023, frühere Tage sind nicht
modelliert.

## Lesart

* **Ende Februar** ist der letzte Tag des Februar (28. oder 29.). Fällt er auf einen freien Tag, ist offen, ob die Frist nach
  § 33 Abs 2 AVG auf den nächsten Werktag rückt; das Modell führt beide Enden.
* **Verspätete Anzeige.** Der Wortlaut nennt keine Folge. Nach dem Landesverwaltungsgericht ist die Frist materiell-rechtlich und
  die verspätete Anzeige zurückzuweisen (Rechtsprechung). Die Gegenmeinung (Ordnungsfrist, keine Folge ohne Verständigung nach
  Abs 3) war Beschwerdevorbringen und blieb ohne Erfolg.
* **Vollständigkeit.** Die Sechswochenfrist läuft erst ab der vollständigen Anzeige. Wird eine rechtzeitig eingebrachte Anzeige erst
  nach Ende Februar vervollständigt, ist das Ergebnis `offen`: Sie wäre zurückzuweisen; hat die Behörde eine Frist zur Verbesserung
  eingeräumt, darf das nach LVwG-2022/17/1410-2 nicht schaden.
* **Genehmigungsfiktion** (Abs 6). Die Frist läuft sechs Wochen (42 Tage) ab dem Einlangen der vollständigen Anzeige; ob ihr
  Ende an einem freien Tag verschoben wird, ist offen. Ein innerhalb der Frist erlassener Versagungsbescheid verhindert die
  Ausnahme; nach Ablauf gilt sie als genehmigt, auch wenn die Voraussetzungen fehlen.
* **Fünf Wochen Urlaub:** am Stück 35 Kalendertage; bei einzelnen Tagen zwei Zählungen, dazwischen `offen`
  (`Grundlagen.Urlaubswochen`).
* **„insbesondere“** (Abs 7): andere Gründe als die genannten bleiben `offen`.

## Rechtsprechung

Abfrage: LVwG, Suchworte ‚Kindergarten UND Besuchspflicht‘, 20 Treffer; VwGH und VfGH: keine Entscheidung zur Frist gefunden.

* LVwG Tirol LVwG-2021/32/2114-1, 14.09.2021 (ECLI:AT:LVWGTI:2021:LVwG.2021.32.2114.1): »Da die materiell-rechtliche Frist zur Einbringung der Anzeige versäumt wurde, war der behördliche Spruch insofern zu korrigieren, wonach die Anzeige als verspätet zurückzuweisen ist.«
* LVwG Tirol LVwG-2021/27/1335-1, 09.06.2021 (ECLI:AT:LVWGTI:2021:LVwG.2021.27.1335.1): ebenso materiell-rechtlich, auch wenn die Gemeinde nicht verständigt hatte.
* LVwG Tirol LVwG-2021/27/1657-5 (unvollständige Anzeige ohne Sprachstandsnachweis: keine Sechswochenfrist) und LVwG-2022/17/1410-2 (Vervollständigung nach eingeräumter Verbesserungsfrist).

## Nicht modelliert

* § 26 Abs 5 Satz 2 und 3 (Begründung und Unterlagen, Sprachstandsnachweis bei lit e): Was zur Vollständigkeit gehört, wird nicht
  geprüft; der Tag der Vollständigkeit ist Eingabe.
* § 24 (Suspendierung eines Kindes wegen Eigen- oder Fremdgefährdung).
* § 26 Abs 6 Satz 1 (Weiterleitung) und Satz 3 (Kenntnisnahme), § 26 Abs 8 (Besuchszeiten durch den Erhalter).
* § 40 Abs 2 (Pauschalersatz an den Erhalter): Zahlung zwischen Land und Erhalter.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 26 Abs 2 bis 7 TKBG (Tirol): Ausnahmegründe, Anzeige bis Ende Februar, verspätete und unvollständige Anzeige, Sechswochenfrist mit Genehmigungsfiktion, Informationspflicht, Fernbleiben | `ausnahmegrund`, `anzeigeRechtzeitig`, `ausnahmeStand`, `fernbleibenGerechtfertigt`

namespace AustrianLawLean.TKBG.Besuchsausnahmen

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende
open AustrianLawLean.Grundlagen.Urlaubswochen (Urlaub fuenfWochen)

/-- Ab diesem Tag ist der Wortlaut gelesen; die früheren Fassungen sind nicht modelliert (`ausnahmeStand` gibt dort `offen`). -/
def modellBeginn : Datum := ⟨2023, 1, 1⟩

/-- Ab dem ersten Tag des Modells wird gerechnet. -/
def zaehlbar (d : Datum) : Bool := !Datum.lt d modellBeginn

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
`ja`; fällt er auf einen freien Tag, bis zum nächsten Werktag `offen`; danach `nein`. Da das Landesverwaltungsgericht die Frist als materiell-rechtlich sieht, ist fraglich, ob § 33 Abs 2 AVG oder Art 5
EuFrÜb die Verschiebung trägt; auch deshalb `offen`. Endet die Frist vor dem 1. Jänner 2023 (vor der gelesenen Fassung):
`offen`. -/
def anzeigeRechtzeitig (jahr : Nat) (eingebracht : Datum) : Wertung :=
  if !zaehlbar (endeFebruar jahr) then .offen else rechtzeitigMitOderOhneVerschiebung (endeFebruar jahr) eingebracht

/-! ## Abs 6: Sechswochenfrist -/

/-- Der Stand einer Ausnahme. -/
inductive Stand where
  /-- Die Ausnahme gilt als genehmigt. -/
  | genehmigt
  /-- Die Ausnahme ist versagt. -/
  | versagt
  /-- Die Frist läuft noch. -/
  | schwebend
  /-- Die Anzeige ist verspätet und zurückzuweisen (Abs 5, Rechtsprechung). -/
  | verspaetet
  /-- Die Anzeige ist noch nicht vollständig: Die Sechswochenfrist läuft nicht. -/
  | unvollstaendig
  /-- Das Ergebnis hängt an einer offenen Frage. -/
  | offen
  deriving DecidableEq, Repr

/-- Die Tatsachen zur Anzeige. -/
structure Anzeige where
  /-- Die Anzeige betrifft das Kindergartenjahr, das im September `jahr` beginnt. -/
  jahr : Nat
  /-- Tag des Einlangens bei der Gemeinde. -/
  eingebracht : Datum
  /-- Tag, an dem die Anzeige vollständig vorliegt; `none`, solange etwas fehlt. -/
  vollstaendig : Option Datum

/-- § 26 Abs 6 ab dem Einlangen der vollständigen Anzeige: Versagung innerhalb der sechs Wochen (Ende als Spanne zwischen dem
rechnerischen und dem nach § 33 Abs 2 AVG verschobenen Tag) oder Genehmigungsfiktion. Vor dem 1. Jänner 2023: `offen`. -/
def standAbVollstaendig (einlangen : Datum) (versagung : Option Datum) (heute : Datum) : Stand :=
  if !zaehlbar einlangen then .offen else
  let r := einlangen.plusTage 42
  let e := Ende.aus r.toTag (fristendeAvg33 r).toTag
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

/-- Ist die Rechtzeitigkeit offen, so gibt es doch keine Ausnahme, wenn innerhalb der Frist versagt wurde: Verspätet wie
rechtzeitig ist dann nichts genehmigt. Sonst `offen`. -/
def nurVersagt (vollstaendig versagung : Option Datum) (heute : Datum) : Stand :=
  match vollstaendig with
  | some v => if standAbVollstaendig v versagung heute = .versagt then .versagt else .offen
  | none => .offen

/-- § 26 Abs 5 und 6: der Stand am Tag `heute`; `versagung` ist der Tag, an dem der Versagungsbescheid erlassen wurde. -/
def ausnahmeStand (a : Anzeige) (versagung : Option Datum) (heute : Datum) : Stand :=
  if Datum.lt a.eingebracht modellBeginn then .offen
  else match anzeigeRechtzeitig a.jahr a.eingebracht with
  | .nein => .verspaetet
  | .offen => nurVersagt a.vollstaendig versagung heute
  | .ja =>
    match a.vollstaendig with
    | none => .unvollstaendig
    | some v =>
      if anzeigeRechtzeitig a.jahr v = .ja then standAbVollstaendig v versagung heute
      else nurVersagt a.vollstaendig versagung heute

/-! ## Abs 3: Information, Abs 2: Zeiten ohne Pflicht -/

/-- § 26 Abs 3: Die Information ist rechtzeitig, wenn sie spätestens am 31. Dezember vor dem Kindergartenjahr erfolgt, das im
September `jahr` beginnt; ist dieser Tag frei, ist der nächste Werktag `offen`. Liegt der 31. Dezember vor 2023: `offen`. -/
def informationRechtzeitig (jahr : Nat) (informiert : Datum) : Wertung :=
  if !zaehlbar ⟨jahr - 1, 12, 31⟩ then .offen else rechtzeitigMitOderOhneVerschiebung ⟨jahr - 1, 12, 31⟩ informiert

/-- § 26 Abs 2 Satz 2: Gilt die Besuchspflicht an diesem Tag? Nur im Kindergartenjahr, nicht bei Unbenützbarkeit des Gebäudes
oder einem Grund nach § 8 Abs 8 Schulzeitgesetz 1985. `none` vor dem 1. Jänner 2023. -/
def pflichtAmTag (stichtag : Datum) (imKindergartenjahr gebaeudeUnbenuetzbar grundNachSchulzeitgesetz : Bool) : Option Bool :=
  if !zaehlbar stichtag then none else some (imKindergartenjahr && !gebaeudeUnbenuetzbar && !grundNachSchulzeitgesetz)

/-! ## Abs 7: Fernbleiben -/

/-- Die Gründe des Fernbleibens. -/
inductive Grund where
  /-- Erkrankung des Kindes oder der Eltern. -/
  | erkrankung
  /-- Urlaub; `u` erfasst den gesamten Urlaub im Kindergartenjahr einschließlich dieses Urlaubs. -/
  | urlaub (u : Urlaub)
  /-- Außergewöhnliches Ereignis. -/
  | aussergewoehnlich
  /-- Ein anderer Grund. -/
  | sonstiger
  deriving DecidableEq, Repr

/-- § 26 Abs 7: Ist das Fernbleiben am `stichtag` gerechtfertigt? Vor dem 1. Jänner 2023 `offen`: Die frühere Fassung nannte nur
drei Wochen Urlaub. -/
def fernbleibenGerechtfertigt (stichtag : Datum) (g : Grund) : Wertung :=
  if !zaehlbar stichtag then .offen else
  match g with
  | .erkrankung => .ja
  | .urlaub u => fuenfWochen u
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

/-- § 26 Abs 6: Anzeige am 1. Februar 2027 eingebracht, vollständig am 15. Februar: Die sechs Wochen enden am 29. März 2027
(Ostermontag, verschoben 30. März). Bis 29. März schwebt die Ausnahme, am 30. ist offen, am 31. gilt sie als genehmigt. Ein
Versagungsbescheid am 29. März wirkt, am 31. nicht mehr. -/
theorem sechs_wochen_grenzen :
    let a : Anzeige := ⟨2027, ⟨2027, 2, 1⟩, some ⟨2027, 2, 15⟩⟩
    ausnahmeStand a none ⟨2027, 3, 29⟩ = .schwebend ∧ ausnahmeStand a none ⟨2027, 3, 30⟩ = .offen ∧
    ausnahmeStand a none ⟨2027, 3, 31⟩ = .genehmigt ∧ ausnahmeStand a (some ⟨2027, 3, 29⟩) ⟨2027, 5, 1⟩ = .versagt ∧
    ausnahmeStand a (some ⟨2027, 3, 31⟩) ⟨2027, 5, 1⟩ = .genehmigt := by
  decide +kernel

/-- § 26 Abs 5 und 6: Eine verspätete Anzeige führt nie zur Genehmigung, weder durch Schweigen noch bei Vollständigkeit. -/
theorem verspaetet_nie_genehmigt (a : Anzeige) (v : Option Datum) (heute : Datum)
    (hm : Datum.lt a.eingebracht modellBeginn = false) (h : anzeigeRechtzeitig a.jahr a.eingebracht = .nein) :
    ausnahmeStand a v heute = .verspaetet := by
  simp [ausnahmeStand, hm, h]

example : ausnahmeStand ⟨2027, ⟨2027, 9, 6⟩, some ⟨2027, 9, 6⟩⟩ none ⟨2027, 11, 1⟩ = .verspaetet := by decide +kernel

/-- § 26 Abs 5 und 6: ohne vollständige Anzeige keine Frist; Vervollständigung nach Ende Februar ist offen. -/
theorem unvollstaendig_keine_fiktion :
    ausnahmeStand ⟨2027, ⟨2027, 2, 1⟩, none⟩ none ⟨2028, 1, 1⟩ = .unvollstaendig ∧
    ausnahmeStand ⟨2027, ⟨2027, 2, 1⟩, some ⟨2027, 3, 15⟩⟩ none ⟨2028, 1, 1⟩ = .offen ∧
    ausnahmeStand ⟨2027, ⟨2027, 2, 1⟩, some ⟨2027, 3, 15⟩⟩ (some ⟨2027, 4, 1⟩) ⟨2028, 1, 1⟩ = .versagt ∧
    ausnahmeStand ⟨2022, ⟨2022, 2, 1⟩, some ⟨2022, 2, 1⟩⟩ none ⟨2023, 1, 1⟩ = .offen := by
  decide +kernel

/-- § 26 Abs 3: für 2029/30 ist der 31. Dezember 2028 ein Sonntag und an ihm rechtzeitig, der 2. Jänner 2029 offen, der 3. zu
spät; 2026 ist der 31. Dezember ein Werktag. -/
theorem information_grenzen :
    informationRechtzeitig 2029 ⟨2028, 12, 31⟩ = .ja ∧ informationRechtzeitig 2029 ⟨2029, 1, 2⟩ = .offen ∧
    informationRechtzeitig 2029 ⟨2029, 1, 3⟩ = .nein ∧ informationRechtzeitig 2027 ⟨2027, 1, 1⟩ = .nein ∧
    informationRechtzeitig 2023 ⟨2022, 1, 1⟩ = .offen ∧ informationRechtzeitig 2024 ⟨2023, 12, 31⟩ = .ja ∧
    anzeigeRechtzeitig 2022 ⟨2022, 1, 1⟩ = .offen ∧ anzeigeRechtzeitig 2023 ⟨2023, 1, 2⟩ = .ja := by
  decide +kernel

/-- § 26 Abs 2: Die Pflicht gilt an einem Tag nur im Kindergartenjahr ohne einen der beiden Ausnahmegründe. -/
theorem pflichtAmTag_gdw (s : Datum) (hs : zaehlbar s = true) (a b c : Bool) :
    pflichtAmTag s a b c = some true ↔ a = true ∧ b = false ∧ c = false := by
  cases a <;> cases b <;> cases c <;> simp [pflichtAmTag, hs]

example : pflichtAmTag modellBeginn true false false = some true ∧ pflichtAmTag ⟨2022, 12, 31⟩ true false false = none := by decide

/-- § 26 Abs 7: Urlaub am Stück bis 35 Kalendertage gerechtfertigt, darüber nach dem Wortlaut offen („insbesondere“), ebenso
einzelne Tage zwischen den Zählungen und andere Gründe. -/
theorem fernbleiben_grenzen :
    fernbleibenGerechtfertigt modellBeginn (.urlaub (.amStueck 35)) = .ja ∧
    fernbleibenGerechtfertigt modellBeginn (.urlaub (.amStueck 36)) = .offen ∧
    fernbleibenGerechtfertigt modellBeginn (.urlaub (.einzelneTage 20 4)) = .ja ∧
    fernbleibenGerechtfertigt modellBeginn (.urlaub (.einzelneTage 30 4)) = .offen ∧
    fernbleibenGerechtfertigt modellBeginn .erkrankung = .ja ∧ fernbleibenGerechtfertigt modellBeginn .sonstiger = .offen ∧
    fernbleibenGerechtfertigt ⟨2022, 12, 31⟩ (.urlaub (.amStueck 35)) = .offen := by
  decide

/-! ## §§ 28, 48: Strafe -/

/-- Ergebnis zum Strafrahmen. -/
inductive Strafe where
  /-- Keine Übertretung nach diesem Tatbestand. -/
  | keine
  /-- Geldstrafe bis zu `cent`. -/
  | bis (cent : Nat)
  /-- Offen, weil die Rechtfertigung des Fernbleibens offen ist. -/
  | offen
  deriving DecidableEq, Repr

/-- § 48 Abs 1 lit r und Abs 2 lit b: Höchststrafe für Eltern, die nicht für die Erfüllung der Besuchspflicht sorgen; Tattag vor dem 1. Jänner 2023: `offen`. -/
def hoechststrafe (tattag : Datum) (besuchspflichtig pflichtErfuellt : Bool) (fernbleiben : Wertung) : Strafe :=
  if !zaehlbar tattag then .offen
  else if !besuchspflichtig || pflichtErfuellt then .keine
  else match fernbleiben with
  | .ja => .keine
  | .nein => .bis 44000
  | .offen => .offen

/-- § 48 Abs 2 lit b: 440 Euro, nur wenn die Pflicht besteht, nicht erfüllt ist und kein Rechtfertigungsgrund vorliegt. -/
theorem strafe_faelle :
    hoechststrafe modellBeginn true false .nein = .bis 44000 ∧ hoechststrafe modellBeginn true true .nein = .keine ∧
    hoechststrafe modellBeginn false false .nein = .keine ∧ hoechststrafe modellBeginn true false .ja = .keine ∧
    hoechststrafe modellBeginn true false .offen = .offen ∧ hoechststrafe ⟨2022, 12, 31⟩ true false .nein = .offen := by
  decide

example : fernbleibenGerechtfertigt modellBeginn .aussergewoehnlich = .ja := by decide

end AustrianLawLean.TKBG.Besuchsausnahmen
