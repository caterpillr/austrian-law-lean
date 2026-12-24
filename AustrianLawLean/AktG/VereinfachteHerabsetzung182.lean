import AustrianLawLean.GmbHG.VereinfachteHerabsetzung59
import AustrianLawLean.AktG.PruefungAnmeldung
import AustrianLawLean.AktG.Grundzuege

/-!
# Vereinfachte Kapitalherabsetzung und Rückwirkung (§§ 182, 183, 184, 185, 186, 187, 188, 189, 190, 191 AktG)

Fassung: RIS, geltende Fassung vom 24. Dezember 2026, CC BY 4.0, AktG (Gesetzesnummer `10002070`): § 182 (`NOR40109303`), § 183 (`NOR40109304`), § 184 (`NOR40109305`), § 185 (`NOR12039587`), § 186 (`NOR40070156`), § 187 (`NOR40119926`), § 188 (`NOR40109309`), § 189 (`NOR40109310`), § 190 (`NOR12039590`), § 191 (`NOR40109312`).

Zitate:
* **§ 182 AktG:**
  * § 182 Abs 1 Satz 1: „Eine Herabsetzung des Grundkapitals, die dazu dienen soll, einen sonst auszuweisenden Bilanzverlust zu decken und allenfalls Beträge in die gebundene Kapitalrücklage einzustellen, kann in vereinfachter Form vorgenommen werden.“
  * § 182 Abs 1 Satz 2: „Im Beschluß ist festzusetzen, daß die Herabsetzung zu diesen Zwecken stattfindet.“
  * § 182 Abs 2 Satz 1: „§ 175 Abs. 1, 2 und 4, §§ 176, 177, 179 bis 181 über die ordentliche Kapitalherabsetzung gelten sinngemäß.“
  * § 182 Abs 2 Satz 2: „Daneben gelten die Vorschriften dieses Unterabschnitts.“
* **§ 183 AktG:**
  * § 183: „Die vereinfachte Kapitalherabsetzung ist nur zulässig, nachdem der zehn vom Hundert des nach der Herabsetzung verbleibenden Grundkapitals übersteigende Teil der gebundenen Rücklagen (§ 229 UGB) und alle nicht gebundenen Kapitalrücklagen sowie alle satzungsmäßigen und andere Gewinnrücklagen vorweg aufgelöst sind.“
* **§ 184 AktG:**
  * § 184 Satz 1: „Die Beträge, die aus der Auflösung der Rücklagen und aus der Kapitalherabsetzung gewonnen werden, dürfen nicht zu Zahlungen an die Aktionäre und nicht dazu verwendet werden, die Aktionäre von der Verpflichtung zur Leistung von Einlagen zu befreien.“
  * § 184 Satz 2: „Diese Beträge dürfen nur zur Abdeckung eines sonst auszuweisenden Bilanzverlustes und allenfalls zur Einstellung von Beträgen in die gebundene Kapitalrücklage verwendet werden; dies ist nur zulässig, soweit die Einstellung im Beschluß als Zweck der Herabsetzung angegeben ist.“
* **§ 185 AktG:**
  * § 185: „Ergibt sich bei Aufstellung des Jahresabschlusses für das Geschäftsjahr, in dem der Beschluß über die Kapitalherabsetzung gefaßt wurde, oder für eines der beiden folgenden Geschäftsjahre, daß die Verluste in der bei der Beschlußfassung angenommenen Höhe tatsächlich nicht eingetreten oder ausgeglichen waren, so ist der Unterschiedsbetrag in die gebundene Kapitalrücklage einzustellen.“
* **§ 186 AktG:**
  * § 186 Satz 1: „Die Beträge, die aus der Auflösung der Rücklagen und aus der Kapitalherabsetzung gewonnen werden, dürfen in die gebundenen Rücklagen nur eingestellt werden, soweit diese zehn vom Hundert des Grundkapitals nicht übersteigen; als Grundkapital gilt dabei der Nennbetrag, der sich durch die Herabsetzung ergibt, mindestens aber der nach § 7 zulässige Mindestnennbetrag.“
  * § 186 Satz 2: „Bei der Bemessung der zulässigen Höhe bleiben Beträge, die nach der Beschlußfassung über die Kapitalherabsetzung nach § 229 Abs. 2 Z 2 bis 4 UGB in die gebundenen Rücklagen einzustellen sind, auch dann außer Betracht, wenn ihre Zahlung auf einem Beschluß beruht, der zugleich mit dem Beschluß über die Kapitalherabsetzung gefaßt wird.“
* **§ 187 AktG:**
  * § 187 Abs 1: „Gewinn darf nicht ausgeschüttet werden, bevor die gebundenen Rücklagen zehn vom Hundert des Grundkapitals erreicht haben; als Grundkapital gilt dabei der Nennbetrag, der sich durch die Herabsetzung ergibt, mindestens aber der nach § 7 zulässige Mindestnennbetrag.“
  * § 187 Abs 2 Satz 1: „Die Zahlung eines Gewinnanteils von mehr als vier vom Hundert des Grundkapitals ist erst für ein Geschäftsjahr zulässig, das später als zwei Jahre nach der Beschlußfassung über die Kapitalherabsetzung beginnt.“
  * § 187 Abs 2 Satz 2: „Dies gilt nicht, wenn die Gläubiger, deren Forderungen vor der Veröffentlichung der Eintragung des Beschlusses begründet worden waren, befriedigt oder sichergestellt sind, soweit sie sich binnen sechs Monaten nach der Veröffentlichung des Jahresabschlusses, auf Grund dessen die Gewinnverteilung beschlossen ist, zu diesem Zweck gemeldet haben; einer Sicherstellung von Gläubigern bedarf es nicht, denen im Insolvenzverfahren ein Recht auf vorzugsweise Befriedigung aus einer nach gesetzlicher Vorschrift zu ihrem Schutz errichteten und staatlich überwachten Deckungsmasse zusteht.“
  * § 187 Abs 2 Satz 3: „Die Gläubiger sind in der Veröffentlichung des Jahresabschlusses oder in einer gesonderten Bekanntmachung gemäß § 18 auf das Recht, Befriedigung oder Sicherstellung zu verlangen, hinzuweisen.“
  * § 187 Abs 3: „Die Beträge, die aus der Auflösung von Rücklagen und aus der Kapitalherabsetzung gewonnen sind, dürfen auch nach diesen Vorschriften nicht als Gewinn ausgeschüttet werden.“
* **§ 188 AktG:**
  * § 188 Abs 1: „Im Jahresabschluß für das letzte vor der Beschlußfassung über die Kapitalherabsetzung abgelaufene Geschäftsjahr können Grundkapital und Rücklagen in der Höhe ausgewiesen werden, wie sie nach der Kapitalherabsetzung bestehen sollen.“
  * § 188 Abs 2 Satz 1: „In diesem Fall stellt die Hauptversammlung den Jahresabschluss fest.“
  * § 188 Abs 2 Satz 2: „Der Beschluss über die Feststellung des Jahresabschlusses ist zugleich mit dem Beschluss über die Kapitalherabsetzung zu fassen.“
  * § 188 Abs 3: „Die Beschlüsse sind nichtig, wenn der Beschluß über die Kapitalherabsetzung nicht binnen drei Monaten nach der Beschlußfassung in das Firmenbuch eingetragen worden ist; der Lauf der Frist ist gehemmt, solange eine Anfechtungs- oder Nichtigkeitsklage anhängig ist oder eine zur Kapitalherabsetzung beantragte behördliche Genehmigung noch nicht erteilt ist.“
* **§ 189 AktG:**
  * § 189 Abs 1 Satz 1: „Wird im Fall des § 188 zugleich mit der Kapitalherabsetzung eine Erhöhung des Grundkapitals beschlossen, so kann auch die Kapitalerhöhung in dem Jahresabschluß als vollzogen berücksichtigt werden.“
  * § 189 Abs 1 Satz 2: „Die Beschlußfassung ist nur zulässig, wenn die neuen Aktien gezeichnet, keine Sacheinlagen bedungen sind und wenn auf jede Aktie die Einzahlung geleistet ist, die nach § 155 Abs. 2 zur Zeit der Anmeldung der Durchführung der Kapitalerhöhung bewirkt sein muß.“
  * § 189 Abs 1 Satz 3: „Die Zahlung kann auch auf ein Bankkonto des Zeichners geleistet werden, wenn sich die Bank für die Dauer der Verbindlichkeit der Zeichnung (§ 152 Abs. 1 Z 4) unwiderruflich verpflichtet, den eingezahlten Betrag (samt Zinsen) bei Nachweis der Eintragung der Kapitalerhöhung zur freien Verfügung der Gesellschaft zu stellen; über dieses Guthaben kann der Zeichner vor Ablauf der Frist des Abs. 2 nicht verfügen.“
  * § 189 Abs 1 Satz 4: „Davon ausgenommen sind Verfügungen des Zeichners zur Deckung von Abgaben, Gebühren und Kosten der Kapitalerhöhung.“
  * § 189 Abs 1 Satz 5: „Das Guthaben ist nicht pfändbar.“
  * § 189 Abs 1 Satz 6: „Der Nachweis der Zeichnung und der Einzahlung ist dem Notar zu erbringen, der den Beschluß über die Erhöhung des Grundkapitals beurkundet.“
  * § 189 Abs 1 Satz 7: „Der Zeitpunkt, mit dem der Zeichnungsschein unverbindlich wird (§ 152 Abs. 1 Z 4), darf frühestens für den sechzigsten Tag nach der Zeichnung festgesetzt werden.“
  * § 189 Abs 2 Satz 1: „Sämtliche Beschlüsse sind nichtig, wenn die Beschlüsse über die Kapitalherabsetzung und die Kapitalerhöhung und die Durchführung der Erhöhung nicht binnen drei Monaten nach der Beschlußfassung in das Firmenbuch eingetragen worden sind; der Lauf der Frist ist gehemmt, solange eine Anfechtungs- oder Nichtigkeitsklage anhängig ist oder eine zur Kapitalherabsetzung oder Kapitalerhöhung beantragte behördliche Genehmigung noch nicht erteilt ist.“
  * § 189 Abs 2 Satz 2: „Die Beschlüsse und die Durchführung der Erhöhung des Grundkapitals sind gemeinsam in das Firmenbuch einzutragen.“
* **§ 190 AktG:**
  * § 190: „In den Fällen der §§ 188, 189 sind in der Gewinn- und Verlustrechnung die aus der Kapitalherabsetzung gewonnenen Beträge und allfällige Zuweisungen zu gebundenen Kapitalrücklagen gesondert auszuweisen.“
* **§ 191 AktG:**
  * § 191: „Die Veröffentlichung des Jahresabschlusses nach § 277 UGB darf im Fall des § 188 erst nach Eintragung des Beschlusses über die Kapitalherabsetzung, im Fall des § 189 erst ergehen, nachdem die Beschlüsse über die Kapitalherabsetzung und Kapitalerhöhung und die Durchführung der Kapitalerhöhung eingetragen worden sind.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 24. Dezember 2026, Justiz, Rechtssätze: ‚AktG §182‘ und ‚§183‘ (je 1, derselbe Rechtssatz), ‚§184‘ bis ‚§191‘ (0). VwGH und VfGH: nicht abgefragt.

* §§ 182 und 183, OGH **RS0130088** (`ECLI:AT:OGH0002:2015:RS0130088`, 6Ob90/14z; 27. April 2015): »Die Rechtsfolge der Gesetzwidrigkeit einer nicht entsprechend § 183 AktG durchgeführten vereinfachten Kapitalherabsetzung ist nicht die Nichtigkeit, sondern die bloße Anfechtbarkeit.« Verwendet in `AktG/Nichtigkeit199`: kein Nichtigkeitsgrund nach § 199.

## Spannungen

**Wortlautfragen (§§ 183, 187, 188 und 189):**

* **Mindestnennbetrag:** § 186 und § 187 Abs 1 rechnen mindestens mit 70 000 Euro, § 183 nennt nur das verbleibende Grundkapital. Darum sind bei einem Grundkapital unter 70 000 Euro mehr Rücklagen aufzulösen, als § 186 wieder einzustellen erlaubt (`mindestbetrag_nicht_in_183`).
* **Freies Ende (§§ 188 Abs 3 und 189 Abs 2):** Ob die Eintragungsfrist über einen freien Tag verschoben wird, sagt der Text nicht; die Funktionen geben zwischen den Enden `offen`.
* **Grundkapital bei Gewinnanteilen (§ 187 Abs 2):** Satz 1 sagt nicht, ob das alte oder das herabgesetzte Grundkapital zählt; `gewinnanteil187AG` nimmt den Betrag als Eingabe.

## Befunde

Die vereinfachte Kapitalherabsetzung dient nur dazu, einen Bilanzverlust zu beseitigen und allenfalls die gebundene Rücklage aufzufüllen. Geld an die Aktionäre fließt dabei nicht, dafür gibt es keinen Aufschub für die Gläubiger wie bei der ordentlichen Herabsetzung.

* **Erst die Rücklagen (`vereinfacht_erst_nach_aufloesen183`, `aufloesen_vor_herabsetzen`):** Nur zulässig, wenn vorher die freien Rücklagen aufzulösen und von der gebundenen Rücklage alles, was zehn Prozent des verbleibenden Grundkapitals übersteigt, aufgelöst sind. Beispiel: Bei 500 000 Euro verbleibendem Grundkapital und 80 000 Euro gebundener Rücklage sind 30 000 Euro davon aufzulösen.
* **Kein Geld an die Aktionäre:** Die gewonnenen Beträge dürfen weder ausgezahlt noch zum Erlass von Einlagen verwendet werden (`verwendung184`).
* **Gewinnsperre (`gewinnsperre_bis_zehn_prozent187`):** Gewinn gibt es erst wieder, wenn die gebundene Rücklage zehn Prozent des Grundkapitals (mindestens 7 000 Euro) erreicht; mehr als vier Prozent Gewinnanteil erst für ein Geschäftsjahr, das später als zwei Jahre nach dem Beschluss beginnt, außer die Gläubiger sind befriedigt oder sichergestellt.
* **Drei Monate Frist (`rueckwirkung_dreimonatig188`):** Wird die Herabsetzung rückwirkend im letzten Jahresabschluss gezeigt (sonst regeln §§ 188 Abs 3 und 189 Abs 2 nichts), sind die Beschlüsse nichtig, wenn nicht binnen drei Monaten eingetragen wird.
* **Gleichzeitige Erhöhung:** Sie kann mit ausgewiesen werden, wenn die Aktien gezeichnet, keine Sacheinlagen vereinbart und die Einzahlungen geleistet sind.
* **Ohne Anfechtung wirksam (`AktG/Nichtigkeit199`):** Wurde § 183 verletzt, ist der Beschluss nur anfechtbar, nicht nichtig.

**Annahmen:** (1) Beträge in Cent. (2) Die Beträge sind die nach der vorweg erfolgten Auflösung. (3) Die Vorschriften, auf die § 182 Abs 2 verweist, gelten in den Modulen der ordentlichen Herabsetzung. (4) Die Berechnungen nach §§ 184 bis 191 stimmen mit denen des GmbH-Rechts überein; das Modul ruft sie auf und setzt das AG-Mindestgrundkapital ein. (4a) Die Änderungen des Aktienrechts-Änderungsgesetzes 2009 an § 183 und § 188 Abs 2 gelten nicht für Hauptversammlungen, die vor dem 1. August 2009 einberufen wurden (§ 262 Abs 16); den Tag der Einberufung kennt das Modul nicht. (5) Gelesen sind die Fassungen: §§ 182 bis 184, 188, 189, 191 ab 1. August 2009, §§ 185 und 190 ab 1. Oktober 1997, § 186 ab 1. Jänner 2007, § 187 ab 1. August 2010.

## Nicht modelliert

* @nicht-modelliert p189/abs1/satz6: Nachweis von Zeichnung und Einzahlung gegenüber dem beurkundenden Notar; Verfahrenspflicht ohne Rechenregel.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 182–191 AktG, OGH RS0130088 | `aufloesen_vor_herabsetzen`, `mindestbetrag_nicht_in_183`, `gewinnsperre_bis_zehn_prozent187`, `rueckwirkung_dreimonatig188`

namespace AustrianLawLean.AktG.VereinfachteHerabsetzung182

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (Fristkalender kalender2026)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)
open AustrianLawLean.AktG.Grundzuege (mindestGrundkapital)
open AustrianLawLean.GmbHG.VereinfachteHerabsetzung59

/-- Erster Tag der gelesenen Fassungen der §§ 182 bis 184, 188, 189 und 191. -/
def ab182 : Datum := ⟨2009, 8, 1⟩

/-- Erster Tag der gelesenen Fassungen der §§ 185 und 190. -/
def ab185 : Datum := ⟨1997, 10, 1⟩

/-- Erster Tag der gelesenen Fassung des § 186. -/
def ab186 : Datum := ⟨2007, 1, 1⟩

/-- Erster Tag der gelesenen Fassung des § 187. -/
def ab187 : Datum := ⟨2010, 8, 1⟩

private def ab {α : Type} (grenze tag : Datum) (x : α) : Option α := if Datum.lt tag grenze then none else some x

/-! ## Die vereinfachte Form (§ 182) -/

/-- **§ 182 Abs 1:** Darf in vereinfachter Form herabgesetzt werden? Nur, um einen sonst auszuweisenden Bilanzverlust zu decken (und
    allenfalls Beträge in die gebundene Kapitalrücklage einzustellen), mit diesem Zweck im Beschluss.
    @key 10002070/p182/abs1/satz1
    @key 10002070/p182/abs1/satz2 -/
def vereinfachtZulaessig182 (tag : Datum) (bilanzverlustZuDecken zweckImBeschlussFestgesetzt : Bool) : Option Ausgang :=
  ab ab182 tag (if bilanzverlustZuDecken && zweckImBeschlussFestgesetzt then .nichtGeregelt else .ausgeschlossen)

/-- Vorschriften über die ordentliche Kapitalherabsetzung. -/
inductive Vorschrift182 where
  | p175abs1
  | p175abs2
  | p175abs3
  | p175abs4
  | p176
  | p177
  | p178
  | p179
  | p180
  | p181
  deriving DecidableEq

/-- **§ 182 Abs 2:** Gilt die Vorschrift der ordentlichen Herabsetzung sinngemäß? Genannt sind § 175 Abs 1, 2 und 4, §§ 176, 177 und
    179 bis 181; nicht § 175 Abs 3 und nicht der Gläubigerschutz des § 178. Daneben gelten die §§ 182 bis 191.
    @key 10002070/p182/abs2/satz1
    @key 10002070/p182/abs2/satz2 -/
def giltSinngemaess182 (tag : Datum) (v : Vorschrift182) : Option Bool :=
  ab ab182 tag (decide (v ≠ .p175abs3 ∧ v ≠ .p178))

/-! ## Rücklagen auflösen und verwenden (§§ 183, 184) -/

/-- **§ 183:** Wie viel ist vorweg aufzulösen? Alle nicht gebundenen Kapitalrücklagen und alle Gewinnrücklagen und von den gebundenen
    der zehn Prozent des verbleibenden Grundkapitals (abgerundet auf den Cent) übersteigende Teil. Ein Mindestnennbetrag ist nicht genannt.
    @key 10002070/p183/t1 -/
def aufzuloesen183 (tag : Datum) (grundkapitalNachHerabsetzung gebunden nichtGebundeneKapitalruecklagen gewinnruecklagen : Nat) :
    Option Nat :=
  ab ab182 tag ((gebunden - grundkapitalNachHerabsetzung / 10) + nichtGebundeneKapitalruecklagen + gewinnruecklagen)

/-- **§ 183:** ‚nur zulässig, nachdem‘ die Rücklagen vorweg aufgelöst sind: Die Beträge sind die nach der Auflösung verbleibenden.
    Die Rechnung ist die des GmbH-Rechts (`voraussetzung183`): Ist die Voraussetzung nicht erfüllt, ist die vereinfachte
    Herabsetzung ausgeschlossen, sonst sagt § 183 nichts weiter.
    @key 10002070/p183/t1 -/
def zulaessig183 (tag : Datum) (grundkapitalNachHerabsetzung gebunden nichtGebundeneKapitalruecklagen gewinnruecklagen : Nat) :
    Option Ausgang :=
  ab ab182 tag (voraussetzung183 grundkapitalNachHerabsetzung gebunden nichtGebundeneKapitalruecklagen gewinnruecklagen)

/-- **§ 184:** Ist die Verwendung der gewonnenen Beträge zulässig? Die Rechnung ist die des GmbH-Rechts (`verwendung59`): keine
    Zahlungen an die Aktionäre, keine Befreiung von Einlagen, Verlustdeckung, Einstellung in die gebundene Kapitalrücklage nur als
    im Beschluss angegebener Zweck. Auch eine Gewinnausschüttung ist ausgeschlossen (§ 187 Abs 3).
    @key 10002070/p184/t1/satz1
    @key 10002070/p184/t1/satz2
    @key 10002070/p187/abs3 -/
def verwendung184 (tag : Datum) (v : Verwendung59) (einstellungImBeschlussAlsZweckAngegeben : Bool) : Option Ausgang :=
  ab ab182 tag (verwendung59 v einstellungImBeschlussAlsZweckAngegeben)

/-! ## Nachträglicher Unterschiedsbetrag und Einstellung (§§ 185, 186) -/

/-- **§ 185:** Stellt sich im Jahr des Beschlusses oder in einem der zwei folgenden Geschäftsjahre heraus, dass der angenommene Verlust
    nicht eingetreten oder ausgeglichen war, ist der Unterschied in die gebundene Kapitalrücklage einzustellen: der Betrag, sonst 0.
    Vor dem Jahr des Beschlusses: `none`.
    @key 10002070/p185/t1 -/
def einzustellen185 (tag : Datum) (jahrDesBeschlusses jahr angenommenerVerlust tatsaechlicherVerlust : Nat) : Option Nat :=
  if Datum.lt tag ab185 then none else
    (einstellung185 jahrDesBeschlusses jahr angenommenerVerlust tatsaechlicherVerlust).map
      (fun a => if a = .besteht then unterschiedsbetrag185 angenommenerVerlust tatsaechlicherVerlust else 0)

/-- **§ 186:** Wie viel darf höchstens in die gebundenen Rücklagen eingestellt werden? So viel, dass sie zehn Prozent des
    herabgesetzten Grundkapitals, mindestens aber des Mindestnennbetrags von 70 000 Euro, nicht übersteigen; nach dem Beschluss nach
    § 229 Abs 2 Z 2 bis 4 UGB einzustellende Beträge bleiben außer Betracht.
    @key 10002070/p186/t1/satz1
    @key 10002070/p186/t1/satz2 -/
def hoechsteEinstellung186AG (tag : Datum) (grundkapitalNachHerabsetzung gebunden davonNach229 : Nat) : Option Nat :=
  if Datum.lt tag ab186 then none
  else hoechsteEinstellung186 (max grundkapitalNachHerabsetzung mindestGrundkapital) gebunden davonNach229

/-! ## Gewinnausschüttung (§ 187) -/

/-- **§ 187 Abs 1:** Vor zehn Prozent gebundener Rücklage (vom herabgesetzten Grundkapital, mindestens von 70 000 Euro) kein Gewinn.
    @key 10002070/p187/abs1 -/
def gewinnausschuettung187AG (tag : Datum) (grundkapitalNachHerabsetzung gebunden : Nat) : Option Ausgang :=
  ab ab187 tag (gewinnausschuettung187 (max grundkapitalNachHerabsetzung mindestGrundkapital) gebunden)

/-- **§ 187 Abs 2 Satz 1:** Ein Gewinnanteil über vier Prozent des Grundkapitals nur für ein Geschäftsjahr, das später als zwei Jahre
    nach dem Beschluss beginnt, außer die Gläubiger sind befriedigt oder sichergestellt (`ausnahme`, siehe `ausnahme187`).
    @key 10002070/p187/abs2/satz1 -/
def gewinnanteil187AG (tag : Datum) (grundkapital gewinnanteil : Nat) (beschluss geschaeftsjahrsbeginn : Datum) (ausnahme : Wertung) :
    Option Ausgang :=
  ab ab187 tag (gewinnanteil187 grundkapital gewinnanteil beschluss geschaeftsjahrsbeginn ausnahme)

/-- **§ 187 Abs 2 Satz 2:** Zählt ein Gläubiger für die Ausnahme? Forderung vor der Veröffentlichung der Eintragung begründet und
    Meldung binnen sechs Monaten nach der Veröffentlichung des Jahresabschlusses. Befriedigung oder Sicherstellung prüft `ausnahme187`.
    @key 10002070/p187/abs2/satz2 -/
def glaeubigerZaehlt187 (k : Fristkalender) (begruendet veroeffentlichungEintragung veroeffentlichungJahresabschluss meldung : Datum) :
    Option Wertung :=
  if Datum.lt veroeffentlichungJahresabschluss ab187 then none
  else (meldungRechtzeitig187 k veroeffentlichungJahresabschluss meldung).map
    (fun w => Wertung.und (Wertung.ofBool (forderungErfasst187 begruendet veroeffentlichungEintragung)) w)

/-- **§ 187 Abs 2 Satz 3:** Ist auf das Recht hingewiesen worden? In der Veröffentlichung des Jahresabschlusses oder in einer
    gesonderten Bekanntmachung nach § 18; eine unmittelbare Verständigung wie bei der GmbH verlangt das AktG nicht.
    @key 10002070/p187/abs2/satz3 -/
def glaeubigerHingewiesen187 (tag : Datum) (inVeroeffentlichungDesJahresabschlusses gesonderteBekanntmachung : Bool) : Option Bool :=
  ab ab187 tag (inVeroeffentlichungDesJahresabschlusses || gesonderteBekanntmachung)

/-! ## Rückwirkung im Jahresabschluss (§§ 188, 189) -/

/-- **§ 188 Abs 1:** Dürfen Grundkapital und Rücklagen schon im Abschluss für das letzte vor dem Beschluss abgelaufene Geschäftsjahr in
    der neuen Höhe ausgewiesen werden? `some .besteht`, wenn der Beschluss im folgenden Geschäftsjahr gefasst wird.
    @key 10002070/p188/abs1 -/
def rueckwirkung188AG (geschaeftsjahrsende folgendesGeschaeftsjahrsende beschluss : Datum) : Option Ausgang :=
  if Datum.lt beschluss ab182 then none else rueckwirkung188 geschaeftsjahrsende folgendesGeschaeftsjahrsende beschluss

/-- Was bei der Rückwirkung über den Abschluss zu beschließen ist. -/
structure Feststellung188 where
  /-- Die Hauptversammlung stellt den Jahresabschluss fest (nicht wie sonst der Aufsichtsrat). -/
  durchHauptversammlung : Bool
  /-- Beide Beschlüsse sind gleichzeitig gefasst. -/
  gleichzeitig : Bool
  deriving DecidableEq

/-- **§ 188 Abs 2:** Gilt nur bei Rückwirkung (`none` sonst).
    @key 10002070/p188/abs2/satz1
    @key 10002070/p188/abs2/satz2 -/
def feststellung188 (rueckwirkung : Bool) (feststellung herabsetzung : Datum) : Option Feststellung188 :=
  if !rueckwirkung || Datum.lt herabsetzung ab182 then none
  else some { durchHauptversammlung := true, gleichzeitig := zugleichGefasst188 feststellung herabsetzung }

/-- **§ 188 Abs 3:** Nichtig, wenn die Herabsetzung bei Rückwirkung nicht binnen drei Monaten eingetragen ist.
    @key 10002070/p188/abs3 -/
def nichtig188AG (k : Fristkalender) (rueckwirkung : Bool) (beschluss eintragung : Datum) (hemmungstage : Nat) : Option Ausgang :=
  if Datum.lt beschluss ab182 then none else nichtig188 k rueckwirkung beschluss eintragung hemmungstage

/-- **§ 189 Abs 1 Satz 1:** Darf auch die zugleich beschlossene Erhöhung als vollzogen ausgewiesen werden?
    @key 10002070/p189/abs1/satz1 -/
def erhoehungAlsVollzogen189 (tag : Datum) (rueckwirkung erhoehungZugleichBeschlossen : Bool) : Option Ausgang :=
  ab ab182 tag (erhoehungAlsVollzogen60 rueckwirkung erhoehungZugleichBeschlossen)

/-- **§ 189 Abs 1 Satz 2:** Darf die Erhöhung so beschlossen werden? Aktien gezeichnet, keine Sacheinlagen, je Aktie die Einzahlung
    nach § 155 Abs 2 geleistet (`eingezahltJeAktie`, Prüfung wie § 28a). `none` bei einem Ausgabebetrag unter dem geringsten.
    @key 10002070/p189/abs1/satz2 -/
def erhoehungsBeschlussZulaessig189 (tag : Datum) (gezeichnet sacheinlagenBedungen : Bool)
    (geringsterAusgabebetrag ausgabebetrag eingezahltJeAktie : Nat) : Option Ausgang :=
  if Datum.lt tag ab182 then none else
    (AktG.PruefungAnmeldung.eingeforderterBetragGenuegt28a tag geringsterAusgabebetrag ausgabebetrag eingezahltJeAktie).map
      (fun b => if gezeichnet && !sacheinlagenBedungen && b then .nichtGeregelt else .ausgeschlossen)

/-- **§ 189 Abs 1 Satz 3 bis 5:** Zahlung auf ein Bankkonto des Zeichners und Verfügungen über dieses Guthaben; die Rechnung ist die
    des § 60 GmbHG (`verfuegung60`, Frist drei Monate; `zahlungAufBankkonto60` für die Voraussetzung).
    @key 10002070/p189/abs1/satz3
    @key 10002070/p189/abs1/satz4
    @key 10002070/p189/abs1/satz5 -/
def verfuegung189 (k : Fristkalender) (v : Verfuegung60) (bankUnwiderruflichVerpflichtet : Bool) (beschluss tag : Datum)
    (hemmungstage : Nat) : Option Ausgang :=
  if Datum.lt beschluss ab182 then none else verfuegung60 k v bankUnwiderruflichVerpflichtet beschluss tag hemmungstage

/-- **§ 189 Abs 1 Satz 7:** Der Zeitpunkt, mit dem der Zeichnungsschein unverbindlich wird, darf frühestens auf den sechzigsten Tag nach
    der Zeichnung festgesetzt werden.
    @key 10002070/p189/abs1/satz7 -/
def zeitpunktZulaessig189 (k : Fristkalender) (zeichnung festgesetzt : Datum) : Option Wertung :=
  if Datum.lt zeichnung ab182 then none else zeitpunktZulaessig60 k zeichnung festgesetzt

/-- **§ 189 Abs 2 Satz 1:** Alle Beschlüsse sind nichtig, wenn Herabsetzung, Erhöhung und Durchführung nicht binnen drei Monaten
    eingetragen sind (maßgebend ist der späteste Eintragungstag). § 189 setzt nach Abs 1 die Rückwirkung voraus (‚Wird im Fall des
    § 188 …‘): Ohne Rückwirkung oder ohne zugleich beschlossene Erhöhung regelt der Satz nichts.
    @key 10002070/p189/abs2/satz1 -/
def nichtig189 (k : Fristkalender) (rueckwirkung erhoehungZugleich : Bool) (beschluss eintragungHerabsetzung eintragungErhoehung eintragungDurchfuehrung : Datum)
    (hemmungstage : Nat) : Option Ausgang :=
  if Datum.lt beschluss ab182 then none else
    unwirksam60 k (rueckwirkung && erhoehungZugleich) beschluss eintragungHerabsetzung
      (if Datum.lt eintragungErhoehung eintragungDurchfuehrung then eintragungDurchfuehrung else eintragungErhoehung) hemmungstage

/-- **§ 189 Abs 2 Satz 2:** Beschlüsse und Durchführung sind gemeinsam einzutragen.
    @key 10002070/p189/abs2/satz2 -/
def gemeinsamEingetragen189 (eintragungHerabsetzung eintragungErhoehung eintragungDurchfuehrung : Datum) : Option Bool :=
  ab ab182 eintragungHerabsetzung
    (gemeinsamEingetragen60 eintragungHerabsetzung eintragungErhoehung && gemeinsamEingetragen60 eintragungHerabsetzung eintragungDurchfuehrung)

/-! ## Ausweis und Veröffentlichung (§§ 190, 191) -/

/-- **§ 190:** Sind die gewonnenen Beträge und Zuweisungen in der Gewinn- und Verlustrechnung gesondert auszuweisen (bei Rückwirkung)?
    @key 10002070/p190/t1 -/
def gesonderterAusweis190AG (tag : Datum) (rueckwirkung : Bool) : Option Ausgang :=
  ab ab185 tag (gesonderterAusweis190 rueckwirkung)

/-- **§ 191:** Darf der Jahresabschluss am Tag `veroeffentlichung` veröffentlicht werden? Im Fall des § 188 (Rückwirkung) erst nach
    Eintragung der Herabsetzung, im Fall des § 189 (mit Erhöhung) erst nach Eintragung auch der Erhöhung und ihrer Durchführung.
    Ohne Rückwirkung regelt § 191 nichts.
    @key 10002070/p191/t1 -/
def veroeffentlichungZulaessig191AG (rueckwirkung mitErhoehung : Bool) (eintragungHerabsetzung eintragungErhoehung eintragungDurchfuehrung : Option Datum)
    (veroeffentlichung : Datum) : Option Ausgang :=
  let erhoehung := match eintragungErhoehung, eintragungDurchfuehrung with
    | some e, some d => some (if Datum.lt e d then d else e)
    | _, _ => none
  ab ab182 veroeffentlichung
    (if !rueckwirkung then .nichtGeregelt
     else veroeffentlichungZulaessig191 (if mitErhoehung then .mitErhoehung60 else .rueckwirkung188) eintragungHerabsetzung erhoehung
      veroeffentlichung)

/-! ## Befunde als Sätze -/

/-- Nichts aufzulösen ist genau dann, wenn die Voraussetzung des § 183 erfüllt ist. -/
theorem aufloesen_vor_herabsetzen (n geb ng gw : Nat) :
    aufzuloesen183 ⟨2026, 1, 2⟩ n geb ng gw = some 0 ↔ voraussetzung183 n geb ng gw = .nichtGeregelt := by
  have h : Datum.lt ⟨2026, 1, 2⟩ ab182 = false := by decide
  have h10 : (10 * geb ≤ n) ↔ geb ≤ n / 10 := by omega
  by_cases a : 10 * geb ≤ n <;> by_cases b : ng = 0 <;> by_cases c : gw = 0 <;>
    simp [aufzuloesen183, ab, h, voraussetzung183, ZPO.Revisionszulaessigkeit502.notwendigeBedingung, Wertung.ofBool, a, b, c] <;> omega

/-- Von 80 000 Euro gebundener Rücklage bei 500 000 Euro verbleibendem Grundkapital sind 30 000 Euro aufzulösen. -/
theorem beispiel_aufloesen183 :
    aufzuloesen183 ⟨2026, 1, 2⟩ 50000000 8000000 0 0 = some 3000000 := by decide

/-- Unter dem Mindestnennbetrag zählt für § 183 das verbleibende Grundkapital, für § 186 aber 70 000 Euro. -/
theorem mindestbetrag_nicht_in_183 :
    aufzuloesen183 ⟨2026, 1, 2⟩ 5000000 700000 0 0 = some 200000 ∧
      hoechsteEinstellung186AG ⟨2026, 1, 2⟩ 5000000 0 0 = some 700000 := by decide

/-- Zehn Prozent genau reichen, ein Cent weniger sperrt die Ausschüttung; bei kleinem Grundkapital zählen 7 000 Euro. -/
theorem gewinnsperre_bis_zehn_prozent187 :
    gewinnausschuettung187AG ⟨2026, 1, 2⟩ 50000000 5000000 = some .nichtGeregelt ∧
      gewinnausschuettung187AG ⟨2026, 1, 2⟩ 50000000 4999999 = some .ausgeschlossen ∧
      gewinnausschuettung187AG ⟨2026, 1, 2⟩ 5000000 699999 = some .ausgeschlossen ∧
      gewinnausschuettung187AG ⟨2026, 1, 2⟩ 5000000 700000 = some .nichtGeregelt := by decide

/-- Beschluss am 5. März 2026: Eintragung am 5. Juni ist rechtzeitig, am 8. Juni nicht mehr. -/
theorem rueckwirkung_dreimonatig188 :
    nichtig188AG kalender2026 true ⟨2026, 3, 5⟩ ⟨2026, 6, 5⟩ 0 = some .nichtGeregelt ∧
      nichtig188AG kalender2026 true ⟨2026, 3, 5⟩ ⟨2026, 6, 9⟩ 0 = some .besteht := by decide

/-- Beide Grenztage der gelesenen Fassungen (§ 185: 1. Oktober 1997, § 186: 2007, § 187: 1. August 2010, sonst 1. August 2009). -/
theorem fassung_grenztage182 :
    (vereinfachtZulaessig182 ⟨2009, 8, 1⟩ true true).isSome ∧ (vereinfachtZulaessig182 ⟨2009, 7, 31⟩ true true).isNone ∧
    (giltSinngemaess182 ⟨2009, 8, 1⟩ .p176).isSome ∧ (giltSinngemaess182 ⟨2009, 7, 31⟩ .p176).isNone ∧
    (aufzuloesen183 ⟨2009, 8, 1⟩ 1 1 1 1).isSome ∧ (aufzuloesen183 ⟨2009, 7, 31⟩ 1 1 1 1).isNone ∧
    (verwendung184 ⟨2009, 8, 1⟩ .andere true).isSome ∧ (verwendung184 ⟨2009, 7, 31⟩ .andere true).isNone ∧
    (einzustellen185 ⟨1997, 10, 1⟩ 2025 2026 2 1).isSome ∧ (einzustellen185 ⟨1997, 9, 30⟩ 2025 2026 2 1).isNone ∧
    (hoechsteEinstellung186AG ⟨2007, 1, 1⟩ 1 0 0).isSome ∧ (hoechsteEinstellung186AG ⟨2006, 12, 31⟩ 1 0 0).isNone ∧
    (gewinnausschuettung187AG ⟨2010, 8, 1⟩ 1 0).isSome ∧ (gewinnausschuettung187AG ⟨2010, 7, 31⟩ 1 0).isNone ∧
    (gewinnanteil187AG ⟨2010, 8, 1⟩ 100 1 ⟨2010, 8, 1⟩ ⟨2011, 1, 1⟩ .nein).isSome ∧
    (gewinnanteil187AG ⟨2010, 7, 31⟩ 100 1 ⟨2010, 8, 1⟩ ⟨2011, 1, 1⟩ .nein).isNone ∧
    (glaeubigerZaehlt187 kalender2026 ⟨2010, 1, 1⟩ ⟨2010, 2, 1⟩ ⟨2010, 8, 1⟩ ⟨2010, 8, 2⟩).isSome ∧
    (glaeubigerZaehlt187 kalender2026 ⟨2010, 1, 1⟩ ⟨2010, 2, 1⟩ ⟨2010, 7, 31⟩ ⟨2010, 8, 2⟩).isNone ∧
    (glaeubigerHingewiesen187 ⟨2010, 8, 1⟩ true true).isSome ∧ (glaeubigerHingewiesen187 ⟨2010, 7, 31⟩ true true).isNone := by
  decide

/-- Beide Grenztage bei den Funktionen zur Rückwirkung, Erhöhung und Veröffentlichung. -/
theorem fassung_grenztage188 :
    (rueckwirkung188AG ⟨2008, 12, 31⟩ ⟨2009, 12, 31⟩ ⟨2009, 8, 1⟩).isSome ∧
    (rueckwirkung188AG ⟨2008, 12, 31⟩ ⟨2009, 12, 31⟩ ⟨2009, 7, 31⟩).isNone ∧
    (feststellung188 true ⟨2009, 8, 1⟩ ⟨2009, 8, 1⟩).isSome ∧ (feststellung188 true ⟨2009, 7, 31⟩ ⟨2009, 7, 31⟩).isNone ∧
    (nichtig188AG kalender2026 true ⟨2009, 8, 1⟩ ⟨2009, 8, 2⟩ 0).isSome ∧
    (nichtig188AG kalender2026 true ⟨2009, 7, 31⟩ ⟨2009, 8, 2⟩ 0).isNone ∧
    (erhoehungAlsVollzogen189 ⟨2009, 8, 1⟩ true true).isSome ∧ (erhoehungAlsVollzogen189 ⟨2009, 7, 31⟩ true true).isNone ∧
    (erhoehungsBeschlussZulaessig189 ⟨2009, 8, 1⟩ true false 100 100 100).isSome ∧
    (erhoehungsBeschlussZulaessig189 ⟨2009, 7, 31⟩ true false 100 100 100).isNone ∧
    (verfuegung189 kalender2026 .pfaendung true ⟨2009, 8, 1⟩ ⟨2009, 8, 2⟩ 0).isSome ∧
    (verfuegung189 kalender2026 .pfaendung true ⟨2009, 7, 31⟩ ⟨2009, 8, 2⟩ 0).isNone ∧
    (zeitpunktZulaessig189 kalender2026 ⟨2009, 8, 1⟩ ⟨2009, 8, 2⟩).isSome ∧
    (zeitpunktZulaessig189 kalender2026 ⟨2009, 7, 31⟩ ⟨2009, 8, 2⟩).isNone ∧
    (nichtig189 kalender2026 true true ⟨2009, 8, 1⟩ ⟨2009, 8, 2⟩ ⟨2009, 8, 2⟩ ⟨2009, 8, 2⟩ 0).isSome ∧
    (nichtig189 kalender2026 true true ⟨2009, 7, 31⟩ ⟨2009, 8, 2⟩ ⟨2009, 8, 2⟩ ⟨2009, 8, 2⟩ 0).isNone ∧
    (gemeinsamEingetragen189 ⟨2009, 8, 1⟩ ⟨2009, 8, 1⟩ ⟨2009, 8, 1⟩).isSome ∧
    (gemeinsamEingetragen189 ⟨2009, 7, 31⟩ ⟨2009, 7, 31⟩ ⟨2009, 7, 31⟩).isNone ∧
    (gesonderterAusweis190AG ⟨1997, 10, 1⟩ true).isSome ∧ (gesonderterAusweis190AG ⟨1997, 9, 30⟩ true).isNone ∧
    (veroeffentlichungZulaessig191AG true false none none none ⟨2009, 8, 1⟩).isSome ∧
    (veroeffentlichungZulaessig191AG true false none none none ⟨2009, 7, 31⟩).isNone := by decide

/-- Zulässigkeit, verwiesene Vorschriften, Rücklagen und Verwendung. -/
theorem zulaessigkeit_und_ruecklagen182 :
    vereinfachtZulaessig182 ⟨2026, 1, 2⟩ true true = some .nichtGeregelt ∧
    vereinfachtZulaessig182 ⟨2026, 1, 2⟩ false true = some .ausgeschlossen ∧
    vereinfachtZulaessig182 ⟨2026, 1, 2⟩ true false = some .ausgeschlossen ∧
    giltSinngemaess182 ⟨2026, 1, 2⟩ .p175abs1 = some true ∧ giltSinngemaess182 ⟨2026, 1, 2⟩ .p175abs3 = some false ∧
    giltSinngemaess182 ⟨2026, 1, 2⟩ .p178 = some false ∧
    aufzuloesen183 ⟨2026, 1, 2⟩ 100 30 5 7 = some 32 ∧
    verwendung184 ⟨2026, 1, 2⟩ .zahlungAnGesellschafter true = some .ausgeschlossen ∧
    verwendung184 ⟨2026, 1, 2⟩ .einstellungInGebundeneKapitalruecklage false = some .ausgeschlossen ∧
    verwendung184 ⟨2026, 1, 2⟩ .einstellungInGebundeneKapitalruecklage true = some .nichtGeregelt := by decide

/-- § 185 und § 186: Betrag und Höchstbetrag. -/
theorem betraege185_186 :
    einzustellen185 ⟨2026, 1, 2⟩ 2025 2026 100 40 = some 60 ∧ einzustellen185 ⟨2026, 1, 2⟩ 2025 2028 100 40 = some 0 ∧
    einzustellen185 ⟨2026, 1, 2⟩ 2025 2024 100 40 = none ∧ einzustellen185 ⟨2026, 1, 2⟩ 2025 2026 40 100 = some 0 ∧
    hoechsteEinstellung186AG ⟨2026, 1, 2⟩ 50000000 1000000 0 = some 4000000 := by decide

/-- § 187: Gewinnanteil, Gläubiger und Hinweis. -/
theorem gewinn_und_glaeubiger187 :
    gewinnanteil187AG ⟨2026, 1, 2⟩ 100 5 ⟨2024, 1, 1⟩ ⟨2027, 1, 1⟩ .nein = some .nichtGeregelt ∧
    gewinnanteil187AG ⟨2026, 1, 2⟩ 100 5 ⟨2024, 1, 1⟩ ⟨2025, 1, 1⟩ .nein = some .ausgeschlossen ∧
    gewinnanteil187AG ⟨2026, 1, 2⟩ 100 5 ⟨2024, 1, 1⟩ ⟨2025, 1, 1⟩ .ja = some .nichtGeregelt ∧
    glaeubigerZaehlt187 kalender2026 ⟨2026, 1, 2⟩ ⟨2026, 2, 3⟩ ⟨2026, 3, 4⟩ ⟨2026, 3, 5⟩ = some .ja ∧
    glaeubigerZaehlt187 kalender2026 ⟨2026, 2, 3⟩ ⟨2026, 2, 3⟩ ⟨2026, 3, 4⟩ ⟨2026, 3, 5⟩ = some .nein ∧
    glaeubigerZaehlt187 kalender2026 ⟨2026, 1, 2⟩ ⟨2026, 2, 3⟩ ⟨2026, 3, 4⟩ ⟨2026, 9, 9⟩ = some .nein ∧
    glaeubigerHingewiesen187 ⟨2026, 1, 2⟩ true false = some true ∧ glaeubigerHingewiesen187 ⟨2026, 1, 2⟩ false true = some true ∧
    glaeubigerHingewiesen187 ⟨2026, 1, 2⟩ false false = some false := by decide

/-- Rückwirkung und Feststellung. -/
theorem feststellung_und_rueckwirkung188 :
    rueckwirkung188AG ⟨2025, 12, 31⟩ ⟨2026, 12, 31⟩ ⟨2026, 3, 5⟩ = some .besteht ∧
    rueckwirkung188AG ⟨2025, 12, 31⟩ ⟨2026, 12, 31⟩ ⟨2027, 1, 1⟩ = some .nichtGeregelt ∧
    feststellung188 false ⟨2026, 3, 5⟩ ⟨2026, 3, 5⟩ = none ∧
    feststellung188 true ⟨2026, 3, 5⟩ ⟨2026, 3, 5⟩ = some { durchHauptversammlung := true, gleichzeitig := true } ∧
    feststellung188 true ⟨2026, 3, 6⟩ ⟨2026, 3, 5⟩ = some { durchHauptversammlung := true, gleichzeitig := false } ∧
    erhoehungAlsVollzogen189 ⟨2026, 1, 2⟩ true false = some .nichtGeregelt ∧
    erhoehungAlsVollzogen189 ⟨2026, 1, 2⟩ false true = some .nichtGeregelt ∧
    erhoehungAlsVollzogen189 ⟨2026, 1, 2⟩ true true = some .besteht := by decide

/-- Zeichnung, Sacheinlagen und Einzahlung bei der zugleich beschlossenen Erhöhung. -/
theorem erhoehungsbeschluss189 :
    erhoehungsBeschlussZulaessig189 ⟨2026, 1, 2⟩ true false 100 200 125 = some .nichtGeregelt ∧
    erhoehungsBeschlussZulaessig189 ⟨2026, 1, 2⟩ true false 100 200 124 = some .ausgeschlossen ∧
    erhoehungsBeschlussZulaessig189 ⟨2026, 1, 2⟩ false false 100 100 100 = some .ausgeschlossen ∧
    erhoehungsBeschlussZulaessig189 ⟨2026, 1, 2⟩ true true 100 100 100 = some .ausgeschlossen ∧
    erhoehungsBeschlussZulaessig189 ⟨2026, 1, 2⟩ true false 100 99 100 = none := by decide

/-- Maßgebend ist der spätere der beiden Eintragungstage der Erhöhung; gemeinsam heißt alle am selben Tag. -/
theorem eintragungstage189 :
    nichtig189 kalender2026 true true ⟨2026, 3, 5⟩ ⟨2026, 4, 1⟩ ⟨2026, 4, 1⟩ ⟨2026, 9, 9⟩ 0 = some .besteht ∧
    nichtig189 kalender2026 true true ⟨2026, 3, 5⟩ ⟨2026, 4, 1⟩ ⟨2026, 9, 9⟩ ⟨2026, 4, 1⟩ 0 = some .besteht ∧
    nichtig189 kalender2026 true true ⟨2026, 3, 5⟩ ⟨2026, 4, 1⟩ ⟨2026, 4, 1⟩ ⟨2026, 4, 1⟩ 0 = some .nichtGeregelt ∧
    gemeinsamEingetragen189 ⟨2026, 4, 1⟩ ⟨2026, 4, 1⟩ ⟨2026, 4, 1⟩ = some true ∧
    gemeinsamEingetragen189 ⟨2026, 4, 1⟩ ⟨2026, 4, 2⟩ ⟨2026, 4, 1⟩ = some false ∧
    gemeinsamEingetragen189 ⟨2026, 4, 1⟩ ⟨2026, 4, 1⟩ ⟨2026, 4, 2⟩ = some false := by decide

/-- Ausweis und Veröffentlichung: mit Erhöhung zählt auch deren spätere Eintragung. -/
theorem ausweis_und_veroeffentlichung190 :
    gesonderterAusweis190AG ⟨2026, 1, 2⟩ false = some .nichtGeregelt ∧ gesonderterAusweis190AG ⟨2026, 1, 2⟩ true = some .besteht ∧
    veroeffentlichungZulaessig191AG true false (some ⟨2026, 3, 2⟩) none none ⟨2026, 6, 1⟩ = some .nichtGeregelt ∧
    veroeffentlichungZulaessig191AG true true (some ⟨2026, 3, 2⟩) none none ⟨2026, 6, 1⟩ = some .ausgeschlossen ∧
    veroeffentlichungZulaessig191AG true true (some ⟨2026, 3, 2⟩) (some ⟨2026, 4, 1⟩) (some ⟨2026, 5, 4⟩) ⟨2026, 6, 1⟩
      = some .nichtGeregelt ∧
    veroeffentlichungZulaessig191AG true true (some ⟨2026, 3, 2⟩) (some ⟨2026, 4, 1⟩) (some ⟨2026, 5, 4⟩) ⟨2026, 4, 15⟩
      = some .ausgeschlossen ∧
    veroeffentlichungZulaessig191AG true true (some ⟨2026, 3, 2⟩) (some ⟨2026, 5, 4⟩) (some ⟨2026, 4, 1⟩) ⟨2026, 4, 15⟩
      = some .ausgeschlossen ∧
    veroeffentlichungZulaessig191AG false false none none none ⟨2026, 4, 15⟩ = some .nichtGeregelt ∧
    veroeffentlichungZulaessig191AG false true (some ⟨2026, 3, 2⟩) none none ⟨2026, 4, 15⟩ = some .nichtGeregelt := by decide

/-- Ohne Rückwirkung oder ohne zugleich beschlossene Erhöhung macht die späte Eintragung nichts nichtig. -/
theorem nichtig189_nur_bei_rueckwirkung :
    nichtig189 kalender2026 false true ⟨2026, 3, 5⟩ ⟨2026, 9, 9⟩ ⟨2026, 9, 9⟩ ⟨2026, 9, 9⟩ 0 = some .nichtGeregelt ∧
    nichtig189 kalender2026 true false ⟨2026, 3, 5⟩ ⟨2026, 9, 9⟩ ⟨2026, 9, 9⟩ ⟨2026, 9, 9⟩ 0 = some .nichtGeregelt := by decide

/-- Vereinfacht herabsetzen darf nur, wer die Rücklagen vorher aufgelöst hat. -/
theorem vereinfacht_erst_nach_aufloesen183 :
    zulaessig183 ⟨2026, 1, 2⟩ 50000000 5000000 0 0 = some .nichtGeregelt ∧
      zulaessig183 ⟨2026, 1, 2⟩ 50000000 5000001 0 0 = some .ausgeschlossen ∧
      zulaessig183 ⟨2026, 1, 2⟩ 50000000 5000000 0 1 = some .ausgeschlossen ∧
      zulaessig183 ⟨2009, 7, 31⟩ 50000000 0 0 0 = none := by decide

/-- Die Verfügungssperre hängt am Guthaben, das die Bank unwiderruflich zugesagt hat. -/
theorem verfuegung_nur_bei_guthaben189 :
    verfuegung189 kalender2026 .pfaendung true ⟨2026, 3, 5⟩ ⟨2026, 4, 1⟩ 0 = some .ausgeschlossen ∧
    verfuegung189 kalender2026 .pfaendung false ⟨2026, 3, 5⟩ ⟨2026, 4, 1⟩ 0 = some .nichtGeregelt := by decide

end AustrianLawLean.AktG.VereinfachteHerabsetzung182
