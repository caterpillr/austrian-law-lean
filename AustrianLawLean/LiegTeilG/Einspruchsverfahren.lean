import AustrianLawLean.LiegTeilG.Aufforderung
import AustrianLawLean.LiegTeilG.Uebergangsrecht

/-!
# Liegenschaftsteilungsgesetz: Einspruch, Hemmung, Unwirksamerklärung und Wiederherstellung (§§ 7 bis 12, 14, 20)

Fassung: RIS, geltende Fassung am 22. Dezember 2026, CC BY 4.0. Liegenschaftsteilungsgesetz (Gesetzesnummer `10001787`): § 7 (`NOR12023813`), § 8 (`NOR12023814`), § 9 (`NOR12023815`), § 10 (`NOR12023816`), § 11 (`NOR12023817`),
§ 12 (`NOR12023818`), § 14 (`NOR40099958`), § 20 (`NOR40138415`).

Ergänzt `Aufforderung` (§§ 4 bis 6, 14 Abs 1 Satz 1, 20 Abs 1 Satz 1 und 2, Abs 2 Satz 2 und 3) um die Folgen eines Einspruchs: Form, Bestätigung, Hemmung, Zahlung, Unwirksamerklärung, Entscheidung und
Wiederherstellung sowie die Haftung des Antragstellers nach § 16.

Zitate:
* **§ 7 Abs 1 Satz 1:** „Der Einspruch ist bei dem Grundbuchsgerichte mündlich oder schriftlich anzubringen.“
* **§ 7 Abs 1 Satz 2:** „Von einem Einspruch ist der Antragsteller zu verständigen.“
* **§ 8:** „Wurde ein Einspruch rechtzeitig nicht erhoben, so ist hierüber auf Antrag eine Bestätigung unter Anführung der Aufgefordeten, die Einspruch nicht erhoben haben, auszustellen.“
* **§ 9 Abs 1:** „Ein rechtzeitig erhobener Einspruch hemmt die beabsichtigte Abschreibung; der Angabe von Gründen im Einspruche bedarf es nicht.“
* **§ 9 Abs 2 Satz 1:** „Durch Zahlung der Schuld oder durch einen gerichtlichen Beschluß, der den Einspruch zurückweist (§ 7, Absatz 2) oder für unwirksam erklärt (§ 11), wird die Hemmung behoben.“
* **§ 9 Abs 2 Satz 2:** „Die Zahlung muß durch eine den Erfordernissen einer Einverleibung entsprechende Urkunde nachgewiesen werden.“
* **§ 10:** „Buchberechtigte, die Einspruch erhoben haben, müssen, wenn ihre Forderung mit einem dem Betrage nach bestimmten Kapital eingetragen ist, die Zahlung selbst dann annehmen, wenn die Forderung noch nicht fällig ist; doch bleibt ihnen das persönliche Recht auf Schadenersatz wegen des durch die vorzeitige Zahlung etwa erlittenen Nachteiles vorbehalten.“
* **§ 11 Abs 1 Satz 1:** „Der Einspruch eines Buchberechtigten ist auf Antrag für unwirksam zu erklären,“
* **§ 11 Abs 1 Z 1:** „wenn er gegen die Vornahme eines Tausches von Grundstücken gerichtet ist, die der Landwirtschaft gewidmet sind, und wenn der Tausch geeignet ist, entweder eine Arrondierung oder eine bessere Bewirtschaftung der Besitztümer der Tauschenden zu bewirken, und wenn“
* **§ 11 Abs 1 Z 2:** „in beiden Fällen die Sicherheit der Forderung, wegen welcher Einspruch erhoben wurde, nach den Bestimmungen des § 1374 a. b. G. B. nicht gefährdet erscheint.“
* **§ 11 Abs 2 Satz 1:** „Der Nachweis, daß durch den Grundtausch eine Arrondierung bewirkt wird, kann durch die Katastralmappe, durch ein amtliches Zeugnis der Agrarbehörde oder des Gemeindevorstandes der Gemeinde, in deren Gemarkung die Grundstücke gelegen sind, oder auf andere glaubwürdige Art geführt werden.“
* **§ 11 Abs 2 Satz 2:** „Wege oder Bäche heben den Zusammenhang von Grundstücken nicht auf.“
* **§ 11 Abs 3:** „Der Nachweis, daß der Tausch geeignet ist, ein bessere Bewirtschaftung zu bewirken, ist durch Beibringung eines amtlichen Zeugnisses der Agrarbehörde zu führen.“
* **§ 12 Satz 1:** „Über Anträge auf Unwirksamerklärung eines Einspruches hat das Gericht nach den Grundsätzen des Verfahrens außer Streitsachen die erforderlichen Erhebungen durchzuführen, wobei eine Einigung unter den Beteiligten anzustreben ist.“
* **§ 12 Satz 2:** „Wird keine Einigung erzielt, so ist über den Antrag auf Unwirksamerklärung des Einspruches durch Beschluß zu entscheiden.“
* **§ 14 Abs 1 Satz 1:** „Ein Buchberechtigter kann gegen die lastenfreie Abschreibung innerhalb 30 Tagen vom Tag der Zustellung des bewilligenden Beschlusses an Einspruch erheben, wenn er behauptet, dass eine der Voraussetzungen für die Zulässigkeit der Abschreibung gemäß § 13 Abs. 4 nicht gegeben ist und er der lastenfreien Abschreibung nicht zugestimmt hat.“
* **§ 14 Abs 1 Satz 2:** „Über den Einspruch hat das Gericht von Amts wegen nach den Grundsätzen des Verfahrens außer Streitsachen die erforderlichen Erhebungen zu pflegen, wobei eine Einigung unter den Beteiligten anzustreben ist.“
* **§ 14 Abs 1 Satz 3:** „Wird keine Einigung erzielt, so ist über den Einspruch durch Beschluß zu entscheiden.“
* **§ 14 Abs 1 Satz 4:** „Wird ihm stattgegeben, so ist nach Rechtskraft des Beschlusses der frühere Grundbuchsstand von Amts wegen wiederherzustellen.“
* **§ 14 Abs 1 Satz 5:** „Die Bestimmungen des § 6 Abs. 2 und der §§ 7 und 10 sind sinngemäß anzuwenden.“
* **§ 14 Abs 2 Satz 1:** „Wurde das Trennstück einem andern Grundbuchskörper zugeschrieben oder wurde aus ihm ein neuer Grundbuchsköper gebildet, so ist der Einspruch in der Einlage dieses Grundbuchskörpers anzumerken.“
* **§ 14 Abs 2 Satz 2:** „Die Anmerkung hat die Wirkung, daß der Abschreibung nachfolgende Eintragungen die Wiederherstellung des früheren Grundbuchsstandes nicht hindern, wenn dem Einspruche stattgegeben wird.“
* **§ 14 Abs 2 Satz 3:** „Sie ist nach rechtskräftiger Erledigung des Einspruches von Amts wegen zu löschen.“
* **§ 20 Abs 1 Satz 3:** „§ 14 Abs. 1 zweiter bis fünfter Satz und Abs. 2 gelten für den Einspruch des Eigentümers oder eines Buchberechtigten nach dieser Bestimmung sinngemäß.“
* **§ 20 Abs 1 Satz 4:** „Wird dem Einspruch stattgegeben, so ist nach Rechtskraft des Beschlusses der frühere Grundbuchsstand von Amts wegen nur hinsichtlich des Grundstücks wiederherzustellen, an dem die bücherlichen Rechte desjenigen bestehen, der den Einspruch erhoben hat.“
* **§ 20 Abs 2 Satz 1:** „Wer einen Antrag nach § 16 stellt, ohne dass zuvor das Einvernehmen über eine Rechtsabtretung oder einen Rechtsverlust hergestellt oder ein förmliches Enteignungsverfahren durchgeführt wurde, haftet dem in seinen bücherlichen Rechten Verletzten für den Schaden, der durch die bücherliche Durchführung der Veränderungen entstanden ist.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 22. Dezember 2026 (RIS Justiz: `"LiegTeilG §6"`, `§8`, `§9`, `§10`, `§14` je null Treffer, `§11` 3, `§12` 1, `§20` 15).

* **OGH RS0060745** (`ECLI:AT:OGH0002:1976:RS0060745`, 5Ob22/76): »Für die Anfechtung des Beschlusses, mit welchem gemäß § 11 LiegTeilG ein Einspruch für unwirksam erklärt wird, finden nicht die Bestimmungen der §§ 122 ff GBG, sondern gemäß § 32 zweiter Satz LiegTeilG die Bestimmungen über Rechtsmittel im Verfahren Außerstreitsachen Anwendung (vgl Sattler, Rechtsmittel im Grundbuchsverfahren, NZ 1949,18 f sowie GMA des GBG 2.Auflage, Seite 319, Anmerkung 1 zu § 12 LiegTeilG).«
* **OGH RS0018220** (`ECLI:AT:OGH0002:1976:RS0018220`, 5Ob22/76): »Durch § 11 LiegTeilG, welcher hinsichtlich der Voraussetzungen für die Unwirksamerklärung eines Einspruches unter anderem darauf abstellt, dass "die Sicherheit der Forderung, wegen welcher Einspruch erhoben wurde nach den Bestimmungen des § 1374 ABGB nicht gefährdet erscheint", wird die dem materiellen Recht angehörige Bestimmung des § 364 c ABGB nicht berührt.«
* **OGH RS0129844** (`ECLI:AT:OGH0002:2014:RS0129844`, 5Ob126/14m; 5Ob153/16k): »Nach den Zielsetzungen der GB‑Nov 2008, die den Rechtsschutz betroffener Grundeigentümer und sonstiger Buchberechtigter im Sonderverfahren nach den §§ 15 ff LiegTeilG verbessern wollte, steht Grundeigentümern und Buchberechtigten im Einspruchsverfahren nach § 20 LiegTeilG auch der Einwand offen, ein Einvernehmen läge deshalb nicht vor, weil eine getroffene Vereinbarung mangels erforderlicher Genehmigung des Gemeinderats rechtsunwirksam sei. Für eine Anfechtung nach den §§ 870 ff ABGB ist das Einspruchsverfahren nicht vorgesehen, weil es auf eine Frage beschränkt ist: Wurde das Einvernehmen erzielt oder nicht.«
* **OGH RS0130630** (`ECLI:AT:OGH0002:2016:RS0130630`, 5Ob63/15y): »Im Einspruchsverfahren nach § 20 LiegTeilG hat das Grundbuchsgericht infolge des Verweises auf § 14 LiegTeilG nach den Grundsätzen des Verfahrens außer Streitsachen vorzugehen, sodass keine Beschränkung auf den Urkundenbeweis besteht.«
* **OGH RS0066358** (`ECLI:AT:OGH0002:1977:RS0066358`, 7Ob626/77): »Da sich die im § 20 LiegTeilG geregelte Verpflichtung nach den Grundsätzen des Schadenersatzrechtes bestimmt, muß ein Verschulden des Ersatzpflichtigen vorliegen.«

Zu § 20 in Fassungen vor 2009 (Ausschlussfrist, alte Verjährung) siehe `Aufforderung`; nicht übertragen.

## Spannungen

* **§ 20 Abs 2 Satz 1 gegen OGH RS0066358:** Nach dem Gesetzestext haftet, wer ohne Einvernehmen oder Enteignung beantragt; der Text nennt kein Verschulden. Der Rechtssatz von 1977 verlangt eines, legt aber den damaligen § 20 aus,
  der auf die Regeln des Schadenersatzrechts verwies. Ob heute ein Verschulden nötig ist, ist nicht entschieden (neuere Entscheidung nicht gefunden). Die Funktion sagt deshalb bei Verschulden ‚ja‘ und sonst ‚offen‘, nie ‚nein‘.

## Befunde

* **Der Einspruch eines Buchberechtigten fällt unter § 11 nur, wenn Tausch, Zweck und Sicherheit zusammentreffen (`unwirksam_nur_zusammen`).**
* **Die Wiederherstellung im Sonderverfahren beschränkt sich auf das Grundstück des Einsprechenden (`umfang_der_wiederherstellung`).**

## Annahmen

* Die Zulässigkeit des Einspruchs nach § 14 wird nur mit der Behauptung eines Mangels nach § 13 Abs 4 und fehlender Zustimmung geprüft (`Aufforderung.einspruch14Statthaft`).
* Die Sicherheit nach § 1374 ABGB ist eine Wertung.

## Nicht modelliert

* Die Verständigung des Antragstellers vom Einspruch (§ 7 Abs 1 Satz 2).
* Die Sicherheit nach § 1374 ABGB (dort prüfbar), die Katastralmappe und die Zeugnisse selbst.
* Die Anfechtung nach den §§ 870 ff ABGB (RS0129844: nicht im Einspruchsverfahren).

**Mutation (23. 12. 2026), geänderte Definitionen `haftet`:** 11 Mutanten, 11 gültig, 11 getötet.

Keine Rechtsauskunft. Siehe README.
-/

/-! @nicht-modelliert 10001787/p7@NOR12023813/abs1/satz2: Verständigungspflicht ohne eigene Rechtsfolge. -/

-- Modultabelle: §§ 7 bis 12, 14, 20 LiegTeilG, OGH RS0060745, RS0129844, RS0130630, RS0066358 | `unwirksam_nur_zusammen`, `umfang_der_wiederherstellung`, `hemmung_behoben_nur_so`, `bestaetigung_nur_ohne_einspruch`

namespace AustrianLawLean.LiegTeilG.Einspruchsverfahren

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.LiegTeilG

/-! ## §§ 7 bis 9: Anbringen, Bestätigung, Hemmung -/

/-- Bei welcher Stelle ein Einspruch angebracht wird. -/
inductive Stelle where
  | grundbuchsgericht
  | andere
  deriving DecidableEq, Repr

/-- § 7 Abs 1 Satz 1: Ist der Einspruch richtig angebracht? Beim Grundbuchsgericht mündlich oder schriftlich; bei einer anderen Stelle sagt § 7 nichts.
    @key 10001787/p7@NOR12023813/abs1/satz1 -/
def richtigAngebracht (s : Stelle) : Wertung := match s with | .grundbuchsgericht => .ja | .andere => .offen

/-- § 8: Die Bestätigung führt die Aufgeforderten an, die nicht rechtzeitig Einspruch erhoben haben. Nur auf Antrag; `rechtzeitigErhoben` offen: nicht angeführt.
    @key 10001787/p8@NOR12023814/t1 -/
def bestaetigung (antrag : Bool) (aufgeforderte : List (Nat × Wertung)) : Option (List Nat) :=
  if !antrag then none else some ((aufgeforderte.filter (fun a => a.2 == .nein)).map (·.1))

/-- Ohne Antrag keine Bestätigung; mit Antrag nur die, die sicher nicht rechtzeitig Einspruch erhoben haben. -/
theorem bestaetigung_nur_ohne_einspruch :
    bestaetigung false [(1, .nein)] = none ∧ bestaetigung true [(1, .nein), (2, .ja), (3, .offen), (4, .nein)] = some [1, 4] ∧
    richtigAngebracht .grundbuchsgericht = .ja ∧ richtigAngebracht .andere = .offen := by decide

/-- § 9 Abs 1: Hemmt der Einspruch die Abschreibung? Wenn er rechtzeitig erhoben wurde, ja, auch ohne Gründe; für verspätete sagt Abs 1 nichts (§ 7 Abs 2 weist sie zurück).
    @key 10001787/p9/abs1 -/
def hemmt (rechtzeitig : Wertung) : Wertung := match rechtzeitig with | .ja => .ja | _ => .offen

/-- Wie die Hemmung wegfallen kann. -/
inductive Behebung where
  | zahlung (urkundeEinverleibungsfaehig : Bool)
  | zurueckweisung
  | unwirksamerklaerung
  | sonstiges
  deriving DecidableEq, Repr

/-- § 9 Abs 2: Wird die Hemmung behoben? Durch Zahlung mit einverleibungsfähiger Urkunde, Zurückweisung (§ 7 Abs 2) oder Unwirksamerklärung (§ 11); Zahlung ohne solche Urkunde nicht; anderes regelt Abs 2 nicht.
    @key 10001787/p9/abs2/satz1
    @key 10001787/p9/abs2/satz2 -/
def hemmungBehoben : Behebung → Wertung
  | .zahlung u => Wertung.ofBool u
  | .zurueckweisung | .unwirksamerklaerung => .ja
  | .sonstiges => .offen

/-- **Satz:** Die Zahlung genügt nur mit der Urkunde. -/
theorem hemmung_behoben_nur_so :
    hemmt .ja = .ja ∧ hemmt .nein = .offen ∧ hemmt .offen = .offen ∧
    hemmungBehoben (.zahlung true) = .ja ∧ hemmungBehoben (.zahlung false) = .nein ∧ hemmungBehoben .zurueckweisung = .ja ∧
    hemmungBehoben .unwirksamerklaerung = .ja ∧ hemmungBehoben .sonstiges = .offen := by decide

/-! ## § 10: vorzeitige Zahlung -/

/-- Was für die angebotene Zahlung gilt. -/
structure ZahlungFolge where
  mussAnnehmen : Wertung
  ersatzVorbehalten : Wertung
  deriving DecidableEq, Repr

/-- § 10: Muss ein Einsprechender die Zahlung annehmen? Ja, wenn die Forderung mit einem bestimmten Kapital eingetragen ist, auch vor Fälligkeit; bei vorzeitiger Zahlung bleibt das persönliche Recht auf Ersatz des Nachteils.
    @key 10001787/p10/t1 -/
def vorzeitigeZahlung (einspruchErhoben kapitalBestimmt faellig : Bool) : ZahlungFolge :=
  if einspruchErhoben && kapitalBestimmt then ⟨.ja, if faellig then .offen else .ja⟩ else ⟨.offen, .offen⟩

/-- Die Fälle des § 10. -/
theorem zahlung_vor_faelligkeit :
    vorzeitigeZahlung true true false = ⟨.ja, .ja⟩ ∧ vorzeitigeZahlung true true true = ⟨.ja, .offen⟩ ∧
    vorzeitigeZahlung true false false = ⟨.offen, .offen⟩ ∧ vorzeitigeZahlung false true false = ⟨.offen, .offen⟩ := by decide

/-! ## §§ 11 und 12: Unwirksamerklärung -/

/-- Die Tatsachen zu § 11. -/
structure Tausch where
  antrag : Bool
  einspruchEinesBuchberechtigten : Bool
  landwirtschaftlich : Bool
  arrondierung : Wertung
  bessereBewirtschaftung : Wertung
  sicherheitNichtGefaehrdet : Wertung
  deriving DecidableEq, Repr

/-- § 11 Abs 1: Ist der Einspruch nach § 11 für unwirksam zu erklären? Auf Antrag, wenn ein Tausch landwirtschaftlicher Grundstücke zur Arrondierung oder besseren Bewirtschaftung geeignet ist und die Sicherheit nach § 1374 ABGB nicht gefährdet erscheint.
    @key 10001787/p11/abs1/satz1
    @key 10001787/p11/abs1/z1
    @key 10001787/p11/abs1/z2 -/
def faelltUnter11 (t : Tausch) : Wertung :=
  Wertung.und (Wertung.ofBool (t.antrag && t.einspruchEinesBuchberechtigten && t.landwirtschaftlich))
    (Wertung.und (Wertung.oder t.arrondierung t.bessereBewirtschaftung) t.sicherheitNichtGefaehrdet)

/-- **Satz:** Fehlt eines, fällt der Einspruch nicht unter § 11; offene Wertungen lassen die Antwort offen. -/
theorem unwirksam_nur_zusammen :
    faelltUnter11 ⟨true, true, true, .ja, .nein, .ja⟩ = .ja ∧ faelltUnter11 ⟨true, true, true, .nein, .ja, .ja⟩ = .ja ∧
    faelltUnter11 ⟨true, true, true, .nein, .nein, .ja⟩ = .nein ∧ faelltUnter11 ⟨true, true, true, .ja, .ja, .nein⟩ = .nein ∧
    faelltUnter11 ⟨true, true, true, .ja, .ja, .offen⟩ = .offen ∧ faelltUnter11 ⟨false, true, true, .ja, .ja, .ja⟩ = .nein ∧
    faelltUnter11 ⟨true, false, true, .ja, .ja, .ja⟩ = .nein ∧ faelltUnter11 ⟨true, true, false, .ja, .ja, .ja⟩ = .nein := by decide

/-- Womit die Arrondierung nachgewiesen wird. -/
inductive Nachweis where
  | katastralmappe
  | zeugnisAgrarbehoerde
  | zeugnisGemeindevorstand
  | andere (glaubwuerdig : Wertung)
  deriving DecidableEq, Repr

/-- § 11 Abs 2 Satz 1: Taugt das Mittel zum Nachweis der Arrondierung?
    @key 10001787/p11/abs2/satz1 -/
def taugtFuerArrondierung : Nachweis → Wertung
  | .katastralmappe | .zeugnisAgrarbehoerde | .zeugnisGemeindevorstand => .ja
  | .andere g => g

/-- § 11 Abs 3: Die bessere Bewirtschaftung ist nur durch ein amtliches Zeugnis der Agrarbehörde nachzuweisen.
    @key 10001787/p11/abs3 -/
def taugtFuerBewirtschaftung : Nachweis → Bool
  | .zeugnisAgrarbehoerde => true
  | _ => false

/-- Trennelemente zwischen Grundstücken. -/
inductive Trennung where
  | weg
  | bach
  | sonstiges
  deriving DecidableEq, Repr

/-- § 11 Abs 2 Satz 2: Wege und Bäche heben den Zusammenhang nicht auf; über anderes sagt der Satz nichts.
    @key 10001787/p11/abs2/satz2 -/
def zusammenhangBleibt : Trennung → Wertung
  | .weg | .bach => .ja
  | .sonstiges => .offen

/-- **Satz:** Für die Bewirtschaftung genügt nur das Zeugnis der Agrarbehörde, für die Arrondierung jedes glaubwürdige Mittel. -/
theorem nachweise_11 :
    taugtFuerArrondierung .katastralmappe = .ja ∧ taugtFuerArrondierung (.andere .nein) = .nein ∧
    taugtFuerBewirtschaftung .zeugnisAgrarbehoerde = true ∧ taugtFuerBewirtschaftung .zeugnisGemeindevorstand = false ∧
    taugtFuerBewirtschaftung .katastralmappe = false ∧ taugtFuerBewirtschaftung (.andere .ja) = false ∧
    zusammenhangBleibt .weg = .ja ∧ zusammenhangBleibt .bach = .ja ∧ zusammenhangBleibt .sonstiges = .offen := by decide

/-- Der Stand eines Verfahrens nach den Erhebungen. -/
inductive Schritt where
  | einigungAnstreben
  | durchBeschluss
  | nichtGeregelt
  deriving DecidableEq, Repr

/-- § 12 und § 14 Abs 1 Satz 2 und 3 (sinngemäß § 20 Abs 1 Satz 3): Solange offen, ist die Einigung anzustreben; kommt keine zustande, entscheidet Beschluss. Was bei Einigung folgt, sagt das Gesetz nicht.
    @key 10001787/p12/t1/satz1
    @key 10001787/p12/t1/satz2
    @key 10001787/p14/abs1/satz2
    @key 10001787/p14/abs1/satz3
    @key 10001787/p20/abs1/satz3 -/
def verfahrensschritt : Option Bool → Schritt
  | none => .einigungAnstreben
  | some false => .durchBeschluss
  | some true => .nichtGeregelt

/-- Die drei Stände. -/
theorem schritte : verfahrensschritt none = .einigungAnstreben ∧ verfahrensschritt (some false) = .durchBeschluss ∧
    verfahrensschritt (some true) = .nichtGeregelt := by decide

/-! ## §§ 14 und 20: Einspruch, Anmerkung, Wiederherstellung -/

/-- § 14 Abs 1 Satz 1 und 5: Ist der Einspruch eines Buchberechtigten gegen die Abschreibung nach § 13 erhoben und rechtzeitig? Statthaft nur mit der Behauptung eines Mangels und ohne Zustimmung; die 30 Tage
    ab Zustellung des Beschlusses rechnet `Aufforderung.einspruchRechtzeitig` (§ 6 Abs 2 sinngemäß). Ist die Zustimmung strittig, bleibt ein
    rechtzeitiger Einspruch `offen`; ein verspäteter ist in jedem Fall `nein`.
    @key 10001787/p14/abs1/satz1
    @key 10001787/p14/abs1/satz5 -/
def einspruch14Wirksam (behauptet : Bool) (zugestimmt karfreitag : Wertung) (zustellung erhoben : Datum) : Wertung :=
  Wertung.und (Aufforderung.einspruch14Statthaft behauptet zugestimmt)
    (Aufforderung.einspruchRechtzeitig karfreitag zustellung erhoben)

/-- Beispiele zu § 14 Abs 1: rechtzeitig ohne Zustimmung, mit Zustimmung, bei strittiger Zustimmung; ohne Behauptung; verspätet, auch
    bei strittiger Zustimmung. -/
theorem einspruch14_beispiele :
    einspruch14Wirksam true .nein .offen ⟨2026, 3, 2⟩ ⟨2026, 3, 16⟩ = .ja ∧ einspruch14Wirksam true .ja .offen ⟨2026, 3, 2⟩ ⟨2026, 3, 16⟩ = .nein ∧
    einspruch14Wirksam true .offen .offen ⟨2026, 3, 2⟩ ⟨2026, 3, 16⟩ = .offen ∧
    einspruch14Wirksam false .nein .offen ⟨2026, 3, 2⟩ ⟨2026, 3, 16⟩ = .nein ∧
    einspruch14Wirksam true .nein .offen ⟨2026, 3, 2⟩ ⟨2026, 4, 15⟩ = .nein ∧
    einspruch14Wirksam true .offen .offen ⟨2026, 3, 2⟩ ⟨2026, 4, 15⟩ = .nein := by decide +kernel

/-- § 14 Abs 1 Satz 4 (sinngemäß § 20 Abs 1 Satz 4): Ist der frühere Stand wiederherzustellen? Nach Rechtskraft eines stattgebenden Beschlusses.
    @key 10001787/p14/abs1/satz4 -/
def wiederherstellen (stattgegeben rechtskraeftig : Bool) : Wertung := if stattgegeben && rechtskraeftig then .ja else .offen

/-- § 14 Abs 2 Satz 1 und 3: Muss die Anmerkung des Einspruchs in der Einlage des neuen Körpers stehen? Wurde das Trennstück zugeschrieben oder ein neuer Körper gebildet, ja bis zur rechtskräftigen Erledigung; danach ist sie zu löschen.
    @key 10001787/p14/abs2/satz1
    @key 10001787/p14/abs2/satz3 -/
def anmerkungBesteht (zugeschrieben erledigt : Bool) : Wertung :=
  if erledigt then .nein else if zugeschrieben then .ja else .offen

/-- § 14 Abs 2 Satz 2: Hindert eine nachfolgende Eintragung die Wiederherstellung? Nein, wenn angemerkt, nachfolgend und dem Einspruch stattgegeben.
    @key 10001787/p14/abs2/satz2 -/
def nachfolgendeHindert (angemerkt nachfolgend stattgegeben : Bool) : Wertung :=
  if angemerkt && nachfolgend && stattgegeben then .nein else .offen

/-- Die Anmerkung und ihre Wirkung. -/
theorem anmerkung14 :
    anmerkungBesteht true false = .ja ∧ anmerkungBesteht true true = .nein ∧ anmerkungBesteht false false = .offen ∧
    nachfolgendeHindert true true true = .nein ∧ nachfolgendeHindert true true false = .offen ∧ nachfolgendeHindert true false true = .offen ∧
    nachfolgendeHindert false true true = .offen ∧ wiederherstellen true true = .ja ∧ wiederherstellen true false = .offen ∧
    wiederherstellen false true = .offen := by decide

/-- Nach welcher Bestimmung dem Einspruch stattgegeben wurde. -/
inductive Einspruchsweg where
  | paragraf14
  | sonderverfahren
  deriving DecidableEq, Repr

/-- Was wiederherzustellen ist. -/
inductive Umfang where
  | frueherStand
  | grundstueckDesEinsprechenden
  | grundbuchskoerperDesEinsprechenden
  deriving DecidableEq, Repr

/-- § 14 Abs 1 Satz 4 und § 20 Abs 1 Satz 4: Umfang der Wiederherstellung. Im Sonderverfahren seit 1. 5. 2012 nur das Grundstück mit den Rechten des Einsprechenden, 2009 bis 2012 der Grundbuchskörper; vor 2009 `none`.
    @key 10001787/p20/abs1/satz4
    @key 10001787/p32/t1/satz2 -/
def umfang (weg : Einspruchsweg) (tag : Datum) : Option Umfang :=
  match weg with
  | .paragraf14 => some .frueherStand
  | .sonderverfahren =>
    match Uebergangsrecht.fassungGilt .p20 tag with
    | .vorher => none
    | .novelle2008 => some .grundbuchskoerperDesEinsprechenden
    | _ => some .grundstueckDesEinsprechenden

/-- **Satz:** Die Grenztage der Wiederherstellung. -/
theorem umfang_der_wiederherstellung :
    umfang .sonderverfahren ⟨2012, 5, 1⟩ = some .grundstueckDesEinsprechenden ∧ umfang .sonderverfahren ⟨2012, 4, 30⟩ = some .grundbuchskoerperDesEinsprechenden ∧
    umfang .sonderverfahren ⟨2008, 12, 31⟩ = none ∧ umfang .paragraf14 ⟨2026, 1, 1⟩ = some .frueherStand := by decide

/-! ## § 20: Vereinbarung und Haftung -/

/-- OGH RS0129844: Trägt eine Vereinbarung das Einvernehmen? Fehlt eine nötige Genehmigung (des Gemeinderats), nicht; sonst sagt der Rechtssatz nichts. -/
def vereinbarungTraegtEinvernehmen (genehmigungNoetig genehmigt : Bool) : Wertung :=
  if genehmigungNoetig && !genehmigt then .nein else .offen

/-- § 20 Abs 2 Satz 1: Haftet der Antragsteller für den Schaden? Er haftet, wenn er einen Antrag nach § 16 ohne Einvernehmen oder Enteignungsverfahren stellte und ihn ein Verschulden trifft. Ohne Verschulden ist die Haftung offen
    (der Wortlaut nennt kein Verschulden, RS0066358 zur alten Fassung verlangt eines). Sonst sagt Abs 2 nichts.
    @key 10001787/p20/abs2/satz1 -/
def haftet (antrag16 einvernehmen enteignungsverfahren : Bool) (verschulden : Wertung) : Wertung :=
  if antrag16 && !einvernehmen && !enteignungsverfahren && verschulden == .ja then .ja else .offen

/-- **Satz:** Die Haftung ist nur bei Antrag ohne Einvernehmen, ohne Enteignung und mit Verschulden sicher; ohne Verschulden bleibt sie offen. -/
theorem haftung_ausgaenge :
    haftet true false false .ja = .ja ∧ haftet true false false .offen = .offen ∧ haftet true false false .nein = .offen ∧
    haftet true true false .ja = .offen ∧ haftet true false true .ja = .offen ∧ haftet false false false .ja = .offen ∧
    vereinbarungTraegtEinvernehmen true false = .nein ∧ vereinbarungTraegtEinvernehmen true true = .offen ∧
    vereinbarungTraegtEinvernehmen false false = .offen := by decide

end AustrianLawLean.LiegTeilG.Einspruchsverfahren
