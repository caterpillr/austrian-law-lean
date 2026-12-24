import AustrianLawLean.ZPO.Revisionszulaessigkeit502
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Aktiengesellschaft: Finanzierung des Erwerbs eigener Aktien und Kraftloserklärung von Aktienurkunden (§§ 66a bis 69 AktG)

Das Modul prüft erstens, ob ein Geschäft, mit dem die Gesellschaft den Erwerb ihrer Aktien durch andere mitfinanziert (Vorschuss, Darlehen oder
Sicherheit), verboten ist (§ 66a), und zweitens, was mit Aktienurkunden geschieht, deren Inhalt nicht mehr stimmt, die beschädigt sind oder deren
Gewinnanteilscheine neu auszugeben wären (§§ 67 bis 69). Jede Funktion bekommt den Tag, für den sie antworten soll, und antwortet nur ab dem Beginn
der gelesenen Fassung (sonst `none`).

Fassung: RIS, geltende Fassung am 24. Dezember 2026, AktG (Gesetzesnummer `10002070`): § 66a (`NOR40194165`), § 67 (`NOR40130136`), § 68 (`NOR40130137`), § 69 (`NOR40130138`).

Zitate:
* **§ 66a AktG:**
  * § 66a Satz 1: „Ein Rechtsgeschäft, das die Gewährung eines Vorschusses oder eines Darlehens oder die Leistung einer Sicherheit durch die Gesellschaft an einen anderen zum Zweck des Erwerbs von Aktien dieser Gesellschaft oder eines Mutterunternehmens (§ 189a Z 6 UGB) zum Gegenstand hat, ist unzulässig.“
  * § 66a Satz 2: „Dies gilt nicht für Rechtsgeschäfte im Rahmen des gewöhnlichen Betriebs von Kreditinstituten sowie für die Gewährung eines Vorschusses oder eines Darlehens oder für die Leistung einer Sicherheit zum Zweck des Erwerbs von Aktien durch oder für Arbeitnehmer der Gesellschaft oder eines mit ihr verbundenen Unternehmens.“
  * § 66a Satz 3: „Diese Rechtsgeschäfte sind jedoch unzulässig, wenn bei einem Erwerb der Aktien durch die Gesellschaft diese den Abzug vom Nennkapital und die Bildung der Rücklage gemäß § 229 Abs. 1a UGB nicht vornehmen könnte, ohne daß das Nettoaktivvermögen das Grundkapital und eine nach Gesetz oder Satzung gebundene Rücklage unterschreiten würde.“
  * § 66a Satz 4: „Die Rechtswirksamkeit des Geschäfts wird davon nicht berührt.“
* **§ 67 AktG:**
  * § 67 Abs 1 Satz 1: „Ist der Inhalt von Aktienurkunden durch eine Veränderung der rechtlichen Verhältnisse unrichtig geworden, so kann die Gesellschaft die Aktien, die trotz Aufforderung nicht zur Berichtigung oder zum Umtausch bei ihr eingereicht sind, mit Genehmigung des Gerichts für kraftlos erklären.“
  * § 67 Abs 1 Satz 2: „Beruht die Unrichtigkeit auf einer Änderung des Nennbetrags der Aktien, so können sie nur dann für kraftlos erklärt werden, wenn der Nennbetrag zur Herabsetzung des Grundkapitals herabgesetzt ist.“
  * § 67 Abs 1 Satz 3: „Namensaktien können nicht deshalb für kraftlos erklärt werden, weil die Bezeichnung des Aktionärs unrichtig geworden ist.“
  * § 67 Abs 1 Satz 4: „Das Gericht hat die Genehmigung zu erteilen, wenn die Kraftloserklärung den gesetzlichen Vorschriften entspricht.“
  * § 67 Abs 2 Satz 1: „Die Aufforderung zur Einreichung der Aktien hat die Kraftloserklärung anzudrohen und auf die Genehmigung des Gerichts hinzuweisen.“
  * § 67 Abs 2 Satz 2: „Die Kraftloserklärung kann nur erfolgen, wenn die Aufforderung nach § 58 Abs. 2 veröffentlicht worden ist.“
  * § 67 Abs 2 Satz 3: „Sie geschieht durch Veröffentlichung gemäß § 18.“
  * § 67 Abs 3 Satz 1: „Soweit der Anspruch des Aktionärs auf Verbriefung seines Anteils nicht durch Gesetz oder Satzung ausgeschlossen ist, sind anstelle der für kraftlos erklärten Aktien neue Aktien auszugeben und dem Berechtigten auszuhändigen oder, wenn ein Recht zur Hinterlegung besteht, zu hinterlegen.“
  * § 67 Abs 3 Satz 2: „Die Aushändigung oder Hinterlegung ist dem Gericht anzuzeigen.“
  * § 67 Abs 4: „Soweit zur Herabsetzung des Grundkapitals Aktien zusammengelegt werden, gilt § 179.“
* **§ 68 AktG:**
  * § 68 Satz 1: „Ist eine Aktie infolge einer Beschädigung oder einer Verunstaltung zum Umlauf nicht mehr geeignet, so kann der Berechtigte, wenn der wesentliche Inhalt und die Unterscheidungsmerkmale der Urkunde noch mit Sicherheit erkennbar sind, von der Gesellschaft die Erteilung einer neuen Urkunde gegen Aushändigung der alten verlangen.“
  * § 68 Satz 2: „Die Kosten hat er zu tragen und vorzuschießen.“
* **§ 69 AktG:**
  * § 69 Satz 1: „Neue Gewinnanteilscheine dürfen an den Inhaber des Erneuerungsscheins nicht ausgegeben werden, wenn der Besitzer der Aktie der Ausgabe widerspricht.“
  * § 69 Satz 2: „In diesem Fall sind die Scheine dem Besitzer der Aktie auszuhändigen, wenn er die Haupturkunde vorlegt.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfragen (24. Dezember 2026), `--gericht Justiz`, Rechtssätze je ‚AktG §N‘: § 66a ein Treffer, § 67 keiner, §§ 68 und 69 je zwei.

* **OGH RS0134737** (6Ob42/23d, `ECLI:AT:OGH0002:2024:RS0134737`), zu §§ 52, 66a AktG: »Bei der Prüfung des Verbots einer Einlagenrückgewähr im Zusammenhang mit einer Darlehensgewährung zum Zweck des (mittelbaren) Erwerbs eigener Aktien im Kontext eines Mitarbeiterbeteiligungsmodells ist kein "Fremdvergleich" mit außenstehenden Dritten anzustellen.«
  Im Modell: nicht gerechnet. Der Satz betrifft das Verbot der Einlagenrückgewähr (§ 52); § 66a lässt die Arbeitnehmerausnahme unabhängig davon prüfen (`finanzierungsverbot66a`).
* Die zwei Treffer zu §§ 68 und 69 (darunter RS0049274, 1981) betreffen vorläufige Urkunden unter dem AktG 1965 und nennen die Paragraphen nur am Rand; keiner ist gerechnet.

## Spannungen

### `finanzierungsverbot66a`: „Diese Rechtsgeschäfte“

§ 66a Satz 3 knüpft mit „Diese Rechtsgeschäfte“ an Satz 2 an. Das Modul liest beide Ausnahmen des Satzes 2 (Kreditinstitute im gewöhnlichen Betrieb, Arbeitnehmer) darunter:
Bei beiden fällt die Ausnahme weg, wenn die Gesellschaft bei eigenem Erwerb den Abzug vom Nennkapital und die Rücklage nicht ohne Unterschreitung bilden könnte.
Eine Lesart, die nur die Arbeitnehmerfälle erfasste, stützt der Wortlaut nicht.

## Befunde

* **Verboten, aber wirksam (`verbot66a_laesst_wirksam`):** Die Gesellschaft darf den Kauf ihrer Aktien nicht vorfinanzieren oder dafür bürgen. Ein verbotenes Geschäft bleibt trotzdem gültig; was das für die Beteiligten sonst bedeutet (Haftung, Rückforderung), regelt § 66a nicht.
* **Die Ausnahmen haben eine Grenze (`finanzierung66a_beispiele`):** Banken im gewöhnlichen Geschäft und Darlehen an Arbeitnehmer sind erlaubt, aber nur, wenn die Gesellschaft die Aktien auch selbst erwerben könnte, ohne dass ihr Nettovermögen unter Grundkapital und gebundene Rücklagen fällt. Genau bei Gleichstand ist es noch erlaubt.
* **Kraftloserklärung (`kraftlos67_beispiele`):** „Für kraftlos erklären“ heißt, dass die Gesellschaft die alte Urkunde entwertet, weil ihr Inhalt nicht mehr stimmt. Das geht nur mit Aufforderung (samt Drohung und Hinweis auf die Gerichtsgenehmigung), Nachfrist mit dreimaliger Veröffentlichung und Genehmigung des Gerichts, und erst die Veröffentlichung macht sie wirksam.
* **Nie wegen des Namens (`kraftlos67_name_nie`):** Dass auf einer Namensaktie ein falscher Name steht, genügt nie. Ein geänderter Nennbetrag genügt nur, wenn er zur Kapitalherabsetzung herabgesetzt wurde.
* **Beschädigte Aktie (`urkunde68_beispiele`):** Wer eine unbrauchbare, aber noch erkennbare Urkunde hat, bekommt gegen Rückgabe eine neue und zahlt die Kosten im Voraus.
* **Erneuerungsschein (`scheine69_beispiele`):** Der Erneuerungsschein ist der Abschnitt, gegen den man neue Gewinnanteilscheine (Dividendenscheine) holt. Widerspricht der Besitzer der Aktie, geht die Ausgabe an ihn, sobald er die Aktie selbst vorlegt.

**Annahmen:** (1) Beträge in Cent. (2) Beim Nettoaktivvermögen gibt der Fall an, was nach dem gedachten Erwerb (Abzug vom Nennkapital, Rücklage nach § 229 Abs 1a UGB) bliebe.
(3) Die Kraftloserklärung wird nur als Verfahren geprüft; ob die Nachfrist nach § 58 Abs 2 eingehalten ist, rechnet dieses Modul nicht (Eingabe).

## Nicht modelliert

* Die Kraftloserklärung unzulässig gewordener Inhaberaktien nach dem Übergangsrecht des Jahres 2011 (§ 262 Abs 29).
* Frühere Fassungen: § 66a vor 1. Jänner 2018, §§ 67 bis 69 vor 1. August 2011 (Ergebnis `none`).
* @nicht-modelliert p67/abs4: Verweis auf § 179 (Zusammenlegung bei Kapitalherabsetzung); gerechnet wird er dort, nicht hier.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 66a, 67, 68, 69 AktG, OGH RS0134737 | `verbot66a_laesst_wirksam`, `kraftlos67_name_nie`, `finanzierung66a_beispiele`

namespace AustrianLawLean.AktG.ErwerbFinanzierung

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)
open AustrianLawLean.ZPO.Revisionszulaessigkeit502 (folgeWenn notwendigeBedingung)

/-- Die Antwort `x` gilt nur, wenn `tag` nicht vor dem Beginn `beginn` der gelesenen Fassung liegt; sonst `none`. -/
def giltAb {α : Type} (beginn tag : Datum) (x : α) : Option α := if Datum.lt tag beginn then none else some x

/-- Beginn der gelesenen Fassung des § 66a (BGBl. I Nr. 105/2017). -/
def beginn66a : Datum := ⟨2018, 1, 1⟩

/-- Beginn der gelesenen Fassungen der §§ 67 bis 69 (GesRÄG 2011). -/
def beginn67 : Datum := ⟨2011, 8, 1⟩

/-! ## Finanzierung des Erwerbs (§ 66a) -/

/-- Wessen Aktien erworben werden sollen. -/
inductive Aktienart66a where
  /-- Aktien dieser Gesellschaft. -/
  | dieser
  /-- Aktien eines Mutterunternehmens (§ 189a Z 6 UGB). -/
  | desMutterunternehmens
  /-- Andere Aktien. -/
  | anderer
  deriving DecidableEq, Repr

/-- Ein Rechtsgeschäft, mit dem die Gesellschaft jemandem den Aktienerwerb finanzieren hilft. -/
structure Finanzierung66a where
  /-- Vorschuss, Darlehen oder Sicherheit der Gesellschaft an einen anderen. -/
  vorschussDarlehenOderSicherheit : Bool
  /-- Zweck ist der Erwerb von Aktien. -/
  zumErwerb : Bool
  /-- Wessen Aktien. -/
  aktien : Aktienart66a
  /-- Liegt das Geschäft im Rahmen des gewöhnlichen Betriebs eines Kreditinstituts? -/
  gewoehnlichKreditinstitut : Wertung
  /-- Erwerb durch oder für Arbeitnehmer der Gesellschaft oder eines verbundenen Unternehmens. -/
  fuerArbeitnehmer : Bool
  /-- Nettoaktivvermögen, das bei eigenem Erwerb nach Abzug vom Nennkapital und Rücklage bliebe (Cent; `none`: unbekannt). -/
  nettoaktivNachAbzug : Option Nat
  /-- Grundkapital in Cent. -/
  grundkapital : Nat
  /-- Nach Gesetz oder Satzung gebundene Rücklage in Cent. -/
  gebundeneRuecklage : Nat
  deriving DecidableEq, Repr

/-- Die Gesellschaft könnte den Abzug und die Rücklage nicht bilden, ohne dass das Nettoaktivvermögen Grundkapital und gebundene Rücklage
    unterschreiten würde (`none`: das Vermögen ist unbekannt). Gleichstand unterschreitet nicht. -/
def unterschreitet66a (g : Finanzierung66a) : Option Bool :=
  g.nettoaktivNachAbzug.map (fun n => decide (n < g.grundkapital + g.gebundeneRuecklage))

/-- Fällt das Geschäft unter Satz 1? -/
def erfasst66a (g : Finanzierung66a) : Bool :=
  g.vorschussDarlehenOderSicherheit && g.zumErwerb && (g.aktien != .anderer)

/-- Folge der Ausnahme des Satzes 2 mit ihrer Rückausnahme in Satz 3: erfüllt die Ausnahme (`ja`), entscheidet das Vermögen; nicht erfüllt, gilt das
    Verbot; offen, bleibt offen, außer das Vermögen schadet ohnehin (dann ist in beiden Fällen ausgeschlossen). -/
def ausnahme66a (ausnahme : Wertung) (unterschreitung : Option Bool) : Ausgang :=
  match ausnahme, unterschreitung with
  | .nein, _ => .ausgeschlossen
  | _, some true => .ausgeschlossen
  | .ja, some false => .nichtGeregelt
  | .ja, none => .offen
  | .offen, _ => .offen

/-- **§ 66a Satz 1 bis 3:** Ein Vorschuss, Darlehen oder eine Sicherheit zum Erwerb von Aktien der Gesellschaft oder ihrer Mutter ist unzulässig
    (`ausgeschlossen`), außer im gewöhnlichen Betrieb eines Kreditinstituts oder für Arbeitnehmer; diese Ausnahmen entfallen, wenn die Gesellschaft bei
    eigenem Erwerb Abzug und Rücklage nicht ohne Unterschreitung bilden könnte. `nichtGeregelt` heißt: § 66a verbietet das Geschäft nicht (andere Regeln
    wie § 52 bleiben unberührt).
    * @key p66a/t1/satz1
    * @key p66a/t1/satz2
    * @key p66a/t1/satz3 -/
def finanzierungsverbot66a (tag : Datum) (g : Finanzierung66a) : Option Ausgang :=
  giltAb beginn66a tag
    (if erfasst66a g then
      ausnahme66a (Wertung.oder g.gewoehnlichKreditinstitut (Wertung.ofBool g.fuerArbeitnehmer)) (unterschreitet66a g)
    else .nichtGeregelt)

/-- Ergebnis des § 66a samt Wirkung auf die Gültigkeit. -/
structure Folge66a where
  /-- Zulässigkeit nach Satz 1 bis 3. -/
  zulaessigkeit : Ausgang
  /-- Berührt § 66a die Rechtswirksamkeit des Geschäfts? -/
  wirksamkeitBeruehrt : Bool
  deriving DecidableEq, Repr

/-- **§ 66a Satz 4:** Die Rechtswirksamkeit wird vom Verbot nicht berührt; Verbot und Gültigkeit sind getrennt.
    * @key p66a/t1/satz4 -/
def folge66a (tag : Datum) (g : Finanzierung66a) : Option Folge66a :=
  (finanzierungsverbot66a tag g).map (fun a => ⟨a, false⟩)

/-! ## Kraftloserklärung (§ 67) -/

/-- Warum der Inhalt der Urkunde nicht mehr stimmt. -/
inductive Unrichtigkeit67 where
  /-- Eine Änderung der rechtlichen Verhältnisse, nicht nur Nennbetrag oder Name. -/
  | rechtlicheVerhaeltnisse
  /-- Der Nennbetrag der Aktien hat sich geändert; `zurKapitalherabsetzung`: er ist zur Herabsetzung des Grundkapitals herabgesetzt. -/
  | nennbetrag (zurKapitalherabsetzung : Bool)
  /-- Die Bezeichnung des Aktionärs auf einer Namensaktie ist unrichtig geworden. -/
  | bezeichnungDesAktionaers
  deriving DecidableEq, Repr

/-- Der Stand einer Kraftloserklärung. -/
structure Kraftlos67 where
  /-- Grund der Unrichtigkeit. -/
  grund : Unrichtigkeit67
  /-- Die Aktie ist trotz Aufforderung nicht zur Berichtigung oder zum Umtausch eingereicht. -/
  nichtEingereicht : Bool
  /-- Die Aufforderung droht die Kraftloserklärung an. -/
  angedroht : Bool
  /-- Die Aufforderung weist auf die Genehmigung des Gerichts hin. -/
  genehmigungHingewiesen : Bool
  /-- Die Aufforderung wurde nach § 58 Abs 2 veröffentlicht. -/
  veroeffentlicht58 : Bool
  /-- Das Gericht hat genehmigt. -/
  gerichtGenehmigt : Bool
  /-- Die Kraftloserklärung wurde nach § 18 veröffentlicht. -/
  erklaerungVeroeffentlicht : Bool
  deriving DecidableEq, Repr

/-- Reicht der Grund (§ 67 Abs 1 Satz 1 bis 3)? Nennbetragsänderung nur bei Herabsetzung zur Kapitalherabsetzung, der Name nie. -/
def grundTraegt67 : Unrichtigkeit67 → Bool
  | .rechtlicheVerhaeltnisse => true
  | .nennbetrag z => z
  | .bezeichnungDesAktionaers => false

/-- Die Voraussetzungen außer der Gerichtsgenehmigung und der Veröffentlichung der Erklärung: Grund, Nichteinreichung trotz Aufforderung,
    Androhung und Hinweis in der Aufforderung, deren Veröffentlichung. -/
def voraussetzungen67 (k : Kraftlos67) : Bool :=
  grundTraegt67 k.grund && k.nichtEingereicht && k.angedroht && k.genehmigungHingewiesen && k.veroeffentlicht58

/-- **§ 67 Abs 1 und 2:** Die Gesellschaft kann die Aktien nur mit Genehmigung des Gerichts für kraftlos erklären, nach Aufforderung mit Androhung
    und Hinweis, veröffentlicht nach § 58 Abs 2; die Erklärung geschieht durch Veröffentlichung nach § 18. `besteht`: die Aktien sind kraftlos;
    `ausgeschlossen`: eine Voraussetzung fehlt.
    * @key p67/abs1/satz1
    * @key p67/abs1/satz2
    * @key p67/abs1/satz3
    * @key p67/abs2/satz1
    * @key p67/abs2/satz2
    * @key p67/abs2/satz3 -/
def kraftlos67 (tag : Datum) (k : Kraftlos67) : Option Ausgang :=
  giltAb beginn67 tag
    (if voraussetzungen67 k && k.gerichtGenehmigt && k.erklaerungVeroeffentlicht then .besteht else .ausgeschlossen)

/-- **§ 67 Abs 1 Satz 4:** Entspricht die Kraftloserklärung den gesetzlichen Vorschriften, hat das Gericht die Genehmigung zu erteilen.
    * @key p67/abs1/satz4 -/
def genehmigungZuErteilen67 (tag : Datum) (k : Kraftlos67) : Option Ausgang :=
  giltAb beginn67 tag (folgeWenn (Wertung.ofBool (voraussetzungen67 k)))

/-- Was mit den neuen Aktien geschieht. -/
inductive Ersatz67 where
  /-- Der Anspruch auf Verbriefung ist ausgeschlossen: keine neuen Aktien. -/
  | keine
  /-- Neue Aktien sind auszugeben und dem Berechtigten auszuhändigen. -/
  | aushaendigen
  /-- Neue Aktien sind auszugeben und auszuhändigen oder, weil ein Recht zur Hinterlegung besteht, zu hinterlegen. -/
  | aushaendigenOderHinterlegen
  deriving DecidableEq, Repr

/-- **§ 67 Abs 3 Satz 1:** Neue Aktien statt der kraftlosen, soweit die Verbriefung nicht durch Gesetz oder Satzung ausgeschlossen ist.
    * @key p67/abs3/satz1 -/
def ersatz67 (tag : Datum) (verbriefungAusgeschlossen hinterlegungsrecht : Bool) : Option Ersatz67 :=
  giltAb beginn67 tag
    (if verbriefungAusgeschlossen then .keine
     else if hinterlegungsrecht then .aushaendigenOderHinterlegen else .aushaendigen)

/-- **§ 67 Abs 3 Satz 2:** Die Aushändigung oder Hinterlegung ist dem Gericht anzuzeigen.
    * @key p67/abs3/satz2 -/
def anzeigeAnDasGericht67 (tag : Datum) (verbriefungAusgeschlossen hinterlegungsrecht : Bool) : Option Bool :=
  (ersatz67 tag verbriefungAusgeschlossen hinterlegungsrecht).map (fun e => e != .keine)

/-! ## Beschädigte Urkunde (§ 68) und Gewinnanteilscheine (§ 69) -/

/-- **§ 68 Satz 1:** Ist die Urkunde durch Beschädigung oder Verunstaltung nicht mehr zum Umlauf geeignet, der wesentliche Inhalt und die
    Unterscheidungsmerkmale aber sicher erkennbar, kann der Berechtigte gegen Aushändigung der alten eine neue verlangen. Sonst folgt aus § 68 nichts
    (`nichtGeregelt`).
    * @key p68/t1/satz1 -/
def neueUrkunde68 (tag : Datum) (umlaufunfaehigDurchSchaden inhaltSicherErkennbar alteAusgehaendigt : Bool) : Option Ausgang :=
  giltAb beginn67 tag (folgeWenn (Wertung.ofBool (umlaufunfaehigDurchSchaden && inhaltSicherErkennbar && alteAusgehaendigt)))

/-- **§ 68 Satz 2:** Der Berechtigte trägt die Kosten und schießt sie vor: Ergebnis ist der Betrag (Cent), den er noch vorzuschießen hat.
    * @key p68/t1/satz2 -/
def nochVorzuschiessen68 (tag : Datum) (kosten vorgeschossen : Nat) : Option Nat :=
  giltAb beginn67 tag (kosten - vorgeschossen)

/-- Wem neue Gewinnanteilscheine auszugeben sind. -/
inductive Scheine69 where
  /-- Der Besitzer der Aktie widerspricht nicht: § 69 verbietet die Ausgabe an den Inhaber des Erneuerungsscheins nicht. -/
  | keinWiderspruch
  /-- Er widerspricht und legt die Haupturkunde vor: die Scheine sind ihm auszuhändigen. -/
  | anDenAktienbesitzer
  /-- Er widerspricht, legt die Haupturkunde aber nicht vor: nicht an den Inhaber des Erneuerungsscheins, und noch nicht an ihn. -/
  | nochNiemand
  deriving DecidableEq, Repr

/-- **§ 69:** Widerspricht der Besitzer der Aktie, dürfen neue Gewinnanteilscheine nicht an den Inhaber des Erneuerungsscheins ausgegeben werden; sie
    sind dem Aktienbesitzer auszuhändigen, wenn er die Haupturkunde vorlegt.
    * @key p69/t1/satz1
    * @key p69/t1/satz2 -/
def scheine69 (tag : Datum) (besitzerWiderspricht haupturkundeVorgelegt : Bool) : Option Scheine69 :=
  giltAb beginn67 tag
    (if !besitzerWiderspricht then .keinWiderspruch
     else if haupturkundeVorgelegt then .anDenAktienbesitzer else .nochNiemand)

/-! ## Sätze und Beispiele -/

/-- § 66a berührt die Wirksamkeit nie, auch wenn er das Geschäft verbietet. -/
theorem verbot66a_laesst_wirksam (tag : Datum) (g : Finanzierung66a) (f : Folge66a) (h : folge66a tag g = some f) :
    f.wirksamkeitBeruehrt = false := by
  unfold folge66a at h
  cases hf : finanzierungsverbot66a tag g <;> simp [hf] at h
  subst h
  rfl

/-- Die falsche Bezeichnung des Aktionärs trägt nie eine Kraftloserklärung. -/
theorem kraftlos67_name_nie (tag : Datum) (k : Kraftlos67) (hg : k.grund = .bezeichnungDesAktionaers) :
    kraftlos67 tag k ≠ some .besteht := by
  unfold kraftlos67 giltAb voraussetzungen67
  rw [hg]
  simp [grundTraegt67]

/-- Beispielgeschäft: Darlehen zum Erwerb eigener Aktien, Arbeitnehmer, Vermögen 1.000.000 gegen Kapital 700.000 und Rücklage 300.000. -/
private def darlehenArbeitnehmer : Finanzierung66a :=
  ⟨true, true, .dieser, .nein, true, some 1000000, 700000, 300000⟩

/-- Die Fälle des § 66a: ohne Ausnahme verboten, Arbeitnehmer bei Gleichstand erlaubt, ein Cent darunter verboten, Kreditinstitut ebenso, Mutter
    erfasst, fremde Aktien nicht, vor 2018 keine Antwort. -/
theorem finanzierung66a_beispiele :
    finanzierungsverbot66a ⟨2026, 12, 24⟩ darlehenArbeitnehmer = some .nichtGeregelt ∧
    finanzierungsverbot66a ⟨2026, 12, 24⟩ { darlehenArbeitnehmer with nettoaktivNachAbzug := some 999999 } = some .ausgeschlossen ∧
    finanzierungsverbot66a ⟨2026, 12, 24⟩ { darlehenArbeitnehmer with fuerArbeitnehmer := false } = some .ausgeschlossen ∧
    finanzierungsverbot66a ⟨2026, 12, 24⟩ { darlehenArbeitnehmer with fuerArbeitnehmer := false, gewoehnlichKreditinstitut := .ja } = some .nichtGeregelt ∧
    finanzierungsverbot66a ⟨2026, 12, 24⟩ { darlehenArbeitnehmer with fuerArbeitnehmer := false, gewoehnlichKreditinstitut := .ja, nettoaktivNachAbzug := some 0 } = some .ausgeschlossen ∧
    finanzierungsverbot66a ⟨2026, 12, 24⟩ { darlehenArbeitnehmer with fuerArbeitnehmer := false, gewoehnlichKreditinstitut := .offen } = some .offen ∧
    finanzierungsverbot66a ⟨2026, 12, 24⟩ { darlehenArbeitnehmer with nettoaktivNachAbzug := none } = some .offen ∧
    finanzierungsverbot66a ⟨2026, 12, 24⟩ { darlehenArbeitnehmer with fuerArbeitnehmer := false, aktien := .desMutterunternehmens } = some .ausgeschlossen ∧
    finanzierungsverbot66a ⟨2026, 12, 24⟩ { darlehenArbeitnehmer with fuerArbeitnehmer := false, aktien := .anderer } = some .nichtGeregelt ∧
    finanzierungsverbot66a ⟨2026, 12, 24⟩ { darlehenArbeitnehmer with fuerArbeitnehmer := false, zumErwerb := false } = some .nichtGeregelt ∧
    finanzierungsverbot66a ⟨2026, 12, 24⟩ { darlehenArbeitnehmer with fuerArbeitnehmer := false, vorschussDarlehenOderSicherheit := false } = some .nichtGeregelt ∧
    finanzierungsverbot66a ⟨2017, 12, 31⟩ darlehenArbeitnehmer = none ∧
    finanzierungsverbot66a ⟨2018, 1, 1⟩ darlehenArbeitnehmer = some .nichtGeregelt ∧
    folge66a ⟨2026, 12, 24⟩ { darlehenArbeitnehmer with fuerArbeitnehmer := false } = some ⟨.ausgeschlossen, false⟩ := by decide

/-- Beispiel einer vollständigen Kraftloserklärung. -/
private def volleKraftlos : Kraftlos67 := ⟨.rechtlicheVerhaeltnisse, true, true, true, true, true, true⟩

/-- Jede Voraussetzung der Kraftloserklärung fehlt einmal; Nennbetrag nur bei Kapitalherabsetzung; Ersatz und Anzeige. -/
theorem kraftlos67_beispiele :
    kraftlos67 ⟨2026, 12, 24⟩ volleKraftlos = some .besteht ∧
    kraftlos67 ⟨2026, 12, 24⟩ { volleKraftlos with grund := .nennbetrag true } = some .besteht ∧
    kraftlos67 ⟨2026, 12, 24⟩ { volleKraftlos with grund := .nennbetrag false } = some .ausgeschlossen ∧
    kraftlos67 ⟨2026, 12, 24⟩ { volleKraftlos with grund := .bezeichnungDesAktionaers } = some .ausgeschlossen ∧
    kraftlos67 ⟨2026, 12, 24⟩ { volleKraftlos with nichtEingereicht := false } = some .ausgeschlossen ∧
    kraftlos67 ⟨2026, 12, 24⟩ { volleKraftlos with angedroht := false } = some .ausgeschlossen ∧
    kraftlos67 ⟨2026, 12, 24⟩ { volleKraftlos with genehmigungHingewiesen := false } = some .ausgeschlossen ∧
    kraftlos67 ⟨2026, 12, 24⟩ { volleKraftlos with veroeffentlicht58 := false } = some .ausgeschlossen ∧
    kraftlos67 ⟨2026, 12, 24⟩ { volleKraftlos with gerichtGenehmigt := false } = some .ausgeschlossen ∧
    kraftlos67 ⟨2026, 12, 24⟩ { volleKraftlos with erklaerungVeroeffentlicht := false } = some .ausgeschlossen ∧
    genehmigungZuErteilen67 ⟨2026, 12, 24⟩ { volleKraftlos with gerichtGenehmigt := false } = some .besteht ∧
    genehmigungZuErteilen67 ⟨2026, 12, 24⟩ { volleKraftlos with angedroht := false } = some .nichtGeregelt ∧
    kraftlos67 ⟨2011, 7, 31⟩ volleKraftlos = none ∧
    ersatz67 ⟨2026, 12, 24⟩ true true = some .keine ∧
    ersatz67 ⟨2026, 12, 24⟩ false false = some .aushaendigen ∧
    ersatz67 ⟨2026, 12, 24⟩ false true = some .aushaendigenOderHinterlegen ∧
    anzeigeAnDasGericht67 ⟨2026, 12, 24⟩ false false = some true ∧
    anzeigeAnDasGericht67 ⟨2026, 12, 24⟩ true false = some false := by decide

/-- Neue Urkunde nur bei Umlaufunfähigkeit, Erkennbarkeit und Rückgabe; Kosten nach Vorschuss. -/
theorem urkunde68_beispiele :
    neueUrkunde68 ⟨2026, 12, 24⟩ true true true = some .besteht ∧
    neueUrkunde68 ⟨2026, 12, 24⟩ false true true = some .nichtGeregelt ∧
    neueUrkunde68 ⟨2026, 12, 24⟩ true false true = some .nichtGeregelt ∧
    neueUrkunde68 ⟨2026, 12, 24⟩ true true false = some .nichtGeregelt ∧
    nochVorzuschiessen68 ⟨2026, 12, 24⟩ 5000 2000 = some 3000 ∧
    nochVorzuschiessen68 ⟨2026, 12, 24⟩ 5000 5000 = some 0 ∧
    neueUrkunde68 ⟨2011, 7, 31⟩ true true true = none := by decide

/-- Widerspruch und Vorlage entscheiden, wem die neuen Scheine gehören. -/
theorem scheine69_beispiele :
    scheine69 ⟨2026, 12, 24⟩ false true = some .keinWiderspruch ∧
    scheine69 ⟨2026, 12, 24⟩ true true = some .anDenAktienbesitzer ∧
    scheine69 ⟨2026, 12, 24⟩ true false = some .nochNiemand ∧
    scheine69 ⟨2011, 7, 31⟩ true true = none := by decide

/-! ## Grenztage und Grenzfälle -/

/-- Die §§ 67 bis 69 antworten ab dem 1. August 2011, nicht davor. -/
theorem grenztage67_bis_69 :
    (kraftlos67 ⟨2011, 7, 31⟩ volleKraftlos).isNone ∧
    (kraftlos67 ⟨2011, 8, 1⟩ volleKraftlos).isSome ∧
    (genehmigungZuErteilen67 ⟨2011, 7, 31⟩ volleKraftlos).isNone ∧
    (genehmigungZuErteilen67 ⟨2011, 8, 1⟩ volleKraftlos).isSome ∧
    (ersatz67 ⟨2011, 7, 31⟩ false false).isNone ∧
    (ersatz67 ⟨2011, 8, 1⟩ false false).isSome ∧
    (anzeigeAnDasGericht67 ⟨2011, 7, 31⟩ false false).isNone ∧
    (anzeigeAnDasGericht67 ⟨2011, 8, 1⟩ false false).isSome ∧
    (neueUrkunde68 ⟨2011, 7, 31⟩ true true true).isNone ∧
    (neueUrkunde68 ⟨2011, 8, 1⟩ true true true).isSome ∧
    (nochVorzuschiessen68 ⟨2011, 7, 31⟩ 100 20).isNone ∧
    (nochVorzuschiessen68 ⟨2011, 8, 1⟩ 100 20).isSome ∧
    (scheine69 ⟨2011, 7, 31⟩ true true).isNone ∧
    (scheine69 ⟨2011, 8, 1⟩ true true).isSome := by decide

/-- Auch bei bloßem Hinterlegungsrecht ist anzuzeigen, bei ausgeschlossener Verbriefung nicht. -/
theorem anzeige67_hinterlegung :
    anzeigeAnDasGericht67 ⟨2026, 12, 24⟩ false true = some true ∧
    anzeigeAnDasGericht67 ⟨2026, 12, 24⟩ true true = some false := by decide

end AustrianLawLean.AktG.ErwerbFinanzierung
