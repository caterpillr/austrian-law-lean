import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum

/-!
# Überwiegender Einfluss und Rechtsgeschäfte mit Organen (§§ 9, 9a, 9b WGG)

Fassung: RIS, geltende Fassung vom 22. Dezember 2026, CC BY 4.0, WGG (Gesetzesnummer `10011509`): § 9 (`NOR40177530`), § 9a (`NOR40244828`), § 9b (`NOR40177532`).

Zitate:
* **§ 9 WGG:**
  * § 9 Abs 1 Satz 1: „Die Bauvereinigung darf nicht unter dem überwiegenden Einfluß von Personen oder Personengesellschaften stehen, die“
  * § 9 Abs 1 Z 1: „ein Unternehmen des Baugewerbes, der Bauindustrie, der Baumaterialienerzeugung oder des Baumaterialienhandels oder sonstige Geschäfte für den Wohnungsbau betreiben,“
  * § 9 Abs 1 Z 2: „das Gewerbe eines Bauträgers, eines Immobilienmaklers, der Immobilienverwaltung oder der Personalkreditvermittlung im Sinne der Gewerbeordnung 1994 ausüben,“
  * § 9 Abs 1 Z 3: „an solchen Unternehmen oder Gewerben allein oder zusammen mit Personen, die ihnen gemäß § 9a Abs. 4 gleichzuhalten sind, zu mehr als einem Viertel beteiligt sind,“
  * § 9 Abs 1 Z 4: „Mitglieder eines Organes oder leitende Angestellte solcher Unternehmen oder Gewerbe sind, oder“
  * § 9 Abs 1 Z 5: „hauptberuflich auf einem einschlägigen Fachgebiet die Tätigkeit eines Ziviltechnikers im Sinne des Ziviltechnikergesetzes 1993, BGBl. Nr. 156/1994, ausüben.“
  * § 9 Abs 2: „Überwiegender Einfluß liegt insbesondere vor, falls Personen im Sinne des Abs. 1 in der General- oder Hauptversammlung sowie im Vorstand oder Aufsichtsrat der Bauvereinigung über mehr als ein Viertel der Stimmen verfügen.“
  * § 9 Abs 3: „Eine Bauvereinigung darf nicht unter dem überwiegenden Einfluß einer Privatstiftung stehen, die auf Grund der dem Stifter eingeräumten Rechte oder der Besetzung des Vorstandes oder Aufsichtsrates oder eines allfälligen Beirates unter dem überwiegenden Einfluß von Personen oder Personengesellschaften steht, die gemäß Abs. 1 und Abs. 2 ausgeschlossen sind; dies gilt auch für Personen im Sinne des § 9a Abs. 4 und Arbeitnehmer von Unternehmen des Baugewerbes als Mitglieder von Organen einer Privatstiftung.“
* **§ 9a WGG:**
  * § 9a Abs 1: „Rechtsgeschäfte einer Bauvereinigung im Rahmen der Vermögensverwaltung und gemäß § 7 mit Personen im Sinne des § 9 Abs. 1, die dem Vorstand (Geschäftsführung) oder dem Aufsichtsrat der Bauvereinigung angehören, sind rechtsunwirksam.“
  * § 9a Abs 2 Satz 1: „Rechtsgeschäfte einer Bauvereinigung gemäß Abs. 1“
  * § 9a Abs 2 Z 1: „mit anderen Mitgliedern ihres Vorstandes (Geschäftsführung) oder ihres Aufsichtsrates sowie“
  * § 9a Abs 2 Z 2: „mit Personen im Sinne des § 9 Abs. 1, die dem Vorstand (Geschäftsführung) oder dem Aufsichtsrat nicht angehören, aber an der Bauvereinigung mit Kapitaleinlagen beteiligt sind,“
  * § 9a Abs 2 Schlussteil: „dürfen, bei sonstiger Rechtsunwirksamkeit, nur abgeschlossen werden, wenn der Aufsichtsrat dem Vertragsabschluß einstimmig zugestimmt hat; dies gilt auch für deren nahe Angehörige im Sinn des Abs. 4 sowie bei gemeinsam finanzierten Rechtsgeschäften für alle beteiligten Bauvereinigungen.“
  * § 9a Abs 2a: „Rechtsgeschäfte von Gesellschaften gemäß § 7 Abs. 4 und 4b mit Mitgliedern des Vorstandes (Geschäftsführung) oder des Aufsichtsrates eines gemeinnützigen Mutterunternehmens sowie deren nahe Angehörige im Sinne des Abs. 4 dürfen, bei sonstiger Rechtsunwirksamkeit, nur abgeschlossen werden, wenn der Aufsichtsrat der Bauvereinigung dem Vertragsabschluss einstimmig zugestimmt hat.“
  * § 9a Abs 3 Satz 1: „Der Aufsichtsrat kann den Vorstand oder die Geschäftsführung einstimmig ermächtigen, innerhalb eines bestimmten Zeitraumes summenmäßig begrenzte Geschäfte nach Abs. 2 abzuschließen.“
  * § 9a Abs 3 Satz 2: „Der Beschluß ist nur so lange wirksam, als in den Aufsichtsrat kein neues Mitglied eintritt.“
  * § 9a Abs 4: „In Anwendung der vorstehenden Absätze sind einer natürlichen Person gemäß § 9 Abs. 1 ihr Ehegatte, ihr eingetragener Partner sowie mit ihr in gerader Linie oder im zweiten Grad der Seitenlinie Verwandte oder in gerader Linie Verschwägerte sowie Personen gleichzuhalten, die zu ihr im Verhältnis der Wahlkindschaft stehen oder mit ihr in einer in wirtschaftlicher Hinsicht gleich einer Ehe eingerichteten Haushaltsgemeinschaft leben.“
  * § 9a Abs 5: „Voraussetzung für eine Genehmigung von Rechtsgeschäften gemäß Abs. 2 und 2a über die Vergabe von Wohnungen ist ein geeigneter Nachweis, dass der Wohnungswerber aus dem Personenkreis gemäß Abs. 2 oder 2a die Wohnung zur regelmäßigen Deckung seines Wohnbedürfnisses oder seiner nahen Angehörigen verwendet.“
  * § 9a Abs 6: „Die nach Abs. 2 und 2a genehmigten Rechtsgeschäfte sind dem Revisionsverband anzuzeigen und in einem jährlichen … Compliance-Bericht … darzustellen, der den Auszügen gemäß § 28 Abs. 8 anzuschließen ist.“
* **§ 9b WGG:**
  * § 9b Satz 1: „Die Bestimmungen der §§ 9 und 9a gelten nicht für Bauvereinigungen von Unternehmen im Sinne des § 9 Abs. 1, die ihre Tätigkeit auf die Errichtung von Wohnungen für Dienstnehmer des eigenen Unternehmens beschränken.“
  * § 9b Satz 2: „Gemeinnützige Bauvereinigungen und deren Gesellschaften gemäß § 7 Abs. 4 und 4b, Gebietskörperschaften und juristische Personen, deren sich Gebietskörperschaften zur Verwaltung ihrer Beteiligungen bedienen, zählen nicht zum Personenkreis gemäß § 9 Abs. 1.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 22. Dezember 2026 (RIS Justiz): § 9 3 Treffer (RS0083869, RS0083295, RS0083289: Betriebskostenaufteilung nach WGG 1940 und Wirkung auf Verträge, nicht zu § 9), § 9a und § 9b je 0 Treffer unter dieser Norm (andere Zitierweisen sind nicht geprüft). VwGH und VfGH nicht abgefragt. Gerechnet ist kein Rechtssatz.

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):
* § 9 Abs 2: ‚sowie‘ zwischen Versammlung und Vorstand oder Aufsichtsrat; nur beide Organe zusammen sind sicher, sonst offen.
* § 9a Abs 1 mit Abs 4: Ob der Angehörige eines Organmitglieds nach § 9 Abs 1 unter die Unwirksamkeit des Abs 1 fällt, lässt der Wortlaut in zwei Lesarten zu (Eingabe mit Voreinstellung ‚offen‘). Dafür: Abs 4 stellt Angehörige ‚in Anwendung der vorstehenden Absätze‘ einer Person nach § 9 Abs 1 gleich, der Plural umfasst Abs 1, und Abs 2 und 2a nennen die Angehörigen ohnehin selbst. Dagegen: Abs 4 sagt nicht, dass die Gleichstellung auch die Zugehörigkeit zum Organ umfasst, und nur Abs 2 und 2a beziehen Angehörige ausdrücklich ein (`wirkung9a_angehoerige`, `angehoeriger_lesart_ja`).
* § 9a Abs 3 Satz 2: Ein Eintritt am Beschlusstag beendet die Ermächtigung nach dem Modell nicht.
* § 9b Satz 1 nennt ‚Bauvereinigungen von Unternehmen‘; ob eine bloße Beteiligung genügt, sagt der Text nicht (Eingabe).
* RS0083295 (früheres Recht) sagt, das WGG wirke nicht unmittelbar auf Verträge; § 9a ordnet die Unwirksamkeit ausdrücklich an.

## Befunde

* **Viertelgrenze (`personNach9_beispiele`):** mehr als ein Viertel, auch zusammen mit Gleichzuhaltenden.
* **Organgeschäfte (`abs1_zustimmung_hilft_nicht`, `wirkung9a_beispiele`):** Nach Abs 1 unwirksam trotz Zustimmung; nach Abs 2 nur mit einstimmiger Zustimmung oder gedeckt durch eine Ermächtigung nach Abs 3.
* **Ermächtigung (`ermaechtigung_grenzen`, `ermaechtigung_neueintritt`):** endet mit dem ersten Neueintritt in den Aufsichtsrat.

**Annahmen:** Anteile in Teilen eines Ganzen. Die Deckung durch eine Ermächtigung nach Abs 3 zählt wie die Zustimmung nach Abs 2. Die Genehmigung nach Abs 2 ist je beteiligter Bauvereinigung zu erteilen. Ohne Angabe einer Zustimmung gilt sie als nicht erteilt.

## Mutationstest

`tools/mutiere.py`, `-j 2`, 22. Dezember 2026: 106 Mutanten, 104 gültig, 102 getötet, 2 überlebt (Argumente von `Wertung.und` und die beiden addierten Beträge vertauscht, gleichwertig), 2 ungültig.

## Nicht modelliert

* Ob der Einfluss überwiegt, wenn die Stimmenregel des Abs 2 nicht greift (Wertung).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 9, 9a, 9b WGG | `personNach9_beispiele`, `abs1_zustimmung_hilft_nicht`, `wirkung9a_beispiele`, `ermaechtigung_neueintritt`

namespace AustrianLawLean.WGG.EinflussOrgane

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-! ## §§ 9 und 9b: Personenkreis und überwiegender Einfluss -/

/-- Art des Rechtsträgers für § 9b Satz 2. -/
inductive Traeger9 where
  | gemeinnuetzigeBauvereinigung
  /-- Gesellschaft nach § 7 Abs 4 oder 4b einer gemeinnützigen Bauvereinigung. -/
  | tochtergesellschaft7
  | gebietskoerperschaft
  /-- Juristische Person, deren sich eine Gebietskörperschaft zur Verwaltung ihrer Beteiligungen bedient. -/
  | beteiligungsverwaltungGebietskoerperschaft
  | anderer
  deriving DecidableEq, Repr

/-- Person oder Personengesellschaft. Anteile in Teilen eines Ganzen `beteiligungGesamt`. -/
structure Person9 where
  traeger : Traeger9
  /-- Z 1: betreibt ein Unternehmen des Baugewerbes, der Bauindustrie, der Baumaterialienerzeugung oder -handels oder sonstige Geschäfte für den Wohnungsbau. -/
  bauunternehmen : Bool
  /-- Z 2: übt das Gewerbe eines Bauträgers, Immobilienmaklers, der Immobilienverwaltung oder Personalkreditvermittlung aus. -/
  gewerbeImmobilien : Bool
  /-- Z 3: eigene Beteiligung an solchen Unternehmen oder Gewerben. -/
  eigeneBeteiligung : Nat
  /-- Z 3: Beteiligung der Personen, die ihnen nach § 9a Abs 4 gleichzuhalten sind. -/
  gleichzuhaltendeBeteiligung : Nat
  beteiligungGesamt : Nat
  /-- Z 4: Organmitglied oder leitender Angestellter eines solchen Unternehmens oder Gewerbes. -/
  organOderLeitend : Bool
  /-- Z 5: hauptberuflich Ziviltechniker auf einschlägigem Fachgebiet. -/
  ziviltechniker : Bool

/-- § 9 Abs 1 Z 3: allein oder zusammen mit Gleichzuhaltenden mehr als ein Viertel beteiligt.

    @key p9/abs1/z3 -/
def mehrAlsEinViertel (p : Person9) : Bool := decide (p.beteiligungGesamt < 4 * (p.eigeneBeteiligung + p.gleichzuhaltendeBeteiligung))

/-- § 9b Satz 2: Zählt der Rechtsträger zum Personenkreis des § 9 Abs 1?

    @key p9b/t1/satz2 -/
def zaehltZumKreis9 : Traeger9 → Bool
  | .anderer => true
  | _ => false

/-- § 9 Abs 1 Z 1 bis 5 mit § 9b Satz 2: Gehört die Person zum Personenkreis?

    @key p9/abs1/satz1
    @key p9/abs1/z1
    @key p9/abs1/z2
    @key p9/abs1/z4
    @key p9/abs1/z5 -/
def personNach9 (p : Person9) : Bool :=
  zaehltZumKreis9 p.traeger &&
    (p.bauunternehmen || p.gewerbeImmobilien || mehrAlsEinViertel p || p.organOderLeitend || p.ziviltechniker)

/-- Jede Ziffer allein; die Viertelgrenze beidseitig; der Ausschluss nach § 9b Satz 2 sticht alles. -/
theorem personNach9_beispiele :
    personNach9 ⟨.anderer, true, false, 0, 0, 100, false, false⟩ = true ∧
    personNach9 ⟨.anderer, false, true, 0, 0, 100, false, false⟩ = true ∧
    personNach9 ⟨.anderer, false, false, 26, 0, 100, false, false⟩ = true ∧
    personNach9 ⟨.anderer, false, false, 25, 0, 100, false, false⟩ = false ∧
    personNach9 ⟨.anderer, false, false, 20, 6, 100, false, false⟩ = true ∧
    personNach9 ⟨.anderer, false, false, 0, 0, 100, true, false⟩ = true ∧
    personNach9 ⟨.anderer, false, false, 0, 0, 100, false, true⟩ = true ∧
    personNach9 ⟨.anderer, false, false, 0, 0, 100, false, false⟩ = false ∧
    personNach9 ⟨.gemeinnuetzigeBauvereinigung, true, true, 100, 0, 100, true, true⟩ = false ∧
    personNach9 ⟨.tochtergesellschaft7, true, true, 100, 0, 100, true, true⟩ = false ∧
    personNach9 ⟨.gebietskoerperschaft, true, true, 100, 0, 100, true, true⟩ = false ∧
    personNach9 ⟨.beteiligungsverwaltungGebietskoerperschaft, true, true, 100, 0, 100, true, true⟩ = false := by decide

/-- Stimmen der Personen des § 9 Abs 1 in einem Organ. -/
structure Stimmenanteil where
  personen : Nat
  gesamt : Nat

/-- Mehr als ein Viertel der Stimmen. -/
def ueberEinViertel (s : Stimmenanteil) : Bool := decide (s.gesamt < 4 * s.personen)

/-- § 9 Abs 2: Liegt überwiegender Einfluss vor? „Insbesondere“ bei mehr als einem Viertel in der General- oder Hauptversammlung „sowie“ im Vorstand oder
    Aufsichtsrat. Ob „sowie“ beide verlangt oder jede Stelle genügt, sagt der Text nicht eindeutig: Beide Organe erfüllt, ist es nach beiden Lesarten `ja`;
    nur eines, offen; keines, offen (andere Gründe sind nicht ausgeschlossen). Nie `nein`.

    @key p9/abs2 -/
def ueberwiegenderEinfluss2 (versammlung leitungsorgan : Stimmenanteil) : Wertung :=
  if ueberEinViertel versammlung && ueberEinViertel leitungsorgan then .ja else .offen

/-- Nie verneint. -/
theorem ueberwiegenderEinfluss2_nie_nein (v l : Stimmenanteil) : ueberwiegenderEinfluss2 v l ≠ .nein := by
  unfold ueberwiegenderEinfluss2
  split <;> decide

/-- Genau ein Viertel reicht nicht, eines mehr schon; nur ein Organ genügt nach keiner sicheren Lesart. -/
theorem ueberwiegenderEinfluss2_grenzen :
    ueberwiegenderEinfluss2 ⟨26, 100⟩ ⟨2, 7⟩ = .ja ∧ ueberwiegenderEinfluss2 ⟨25, 100⟩ ⟨2, 7⟩ = .offen ∧
    ueberwiegenderEinfluss2 ⟨26, 100⟩ ⟨1, 4⟩ = .offen ∧ ueberwiegenderEinfluss2 ⟨0, 100⟩ ⟨0, 4⟩ = .offen := by decide

/-- Art der Ausnahme von §§ 9 und 9a. -/
structure Bauvereinigung9b where
  /-- Bauvereinigung von Unternehmen im Sinn des § 9 Abs 1. -/
  vonUnternehmenNach9 : Bool
  /-- Tätigkeit auf die Errichtung von Wohnungen für Dienstnehmer des eigenen Unternehmens beschränkt. -/
  nurDienstnehmerwohnungen : Bool

/-- § 9b Satz 1: Gelten die §§ 9 und 9a für die Bauvereinigung?

    @key p9b/t1/satz1 -/
def gelten9und9a (b : Bauvereinigung9b) : Bool := !(b.vonUnternehmenNach9 && b.nurDienstnehmerwohnungen)

/-- Nur mit beiden Merkmalen ausgenommen. -/
theorem gelten9und9a_beispiele :
    gelten9und9a ⟨true, true⟩ = false ∧ gelten9und9a ⟨true, false⟩ = true ∧ gelten9und9a ⟨false, true⟩ = true := by decide

/-- § 9 Abs 1 mit § 9b Satz 1: Steht die Bauvereinigung unter unzulässigem Einfluss? Der überwiegende Einfluss ist Wertung (mindestens nach Abs 2); für
    ausgenommene Bauvereinigungen nicht. `nein` heißt: kein Verstoß gegen Abs 1.

    @key p9/abs1/satz1 -/
def unzulaessigerEinfluss1 (b : Bauvereinigung9b) (ueberwiegendVonPersonenNach9 : Wertung) : Wertung :=
  if gelten9und9a b then ueberwiegendVonPersonenNach9 else .nein

/-- Die Ausnahme sticht die Wertung. -/
theorem einfluss1_ausnahme (w : Wertung) : unzulaessigerEinfluss1 ⟨true, true⟩ w = .nein := rfl

/-- Ohne Ausnahme entscheidet die Wertung. -/
theorem einfluss1_beispiele :
    unzulaessigerEinfluss1 ⟨false, false⟩ .ja = .ja ∧ unzulaessigerEinfluss1 ⟨false, false⟩ .offen = .offen ∧
    unzulaessigerEinfluss1 ⟨true, false⟩ .nein = .nein := by decide

/-- § 9 Abs 3: Ein Mitglied eines Organs der Privatstiftung. -/
structure Stiftungsorganmitglied where
  /-- Selbst nach Abs 1 oder 2 ausgeschlossen. -/
  personNach9Abs1 : Bool
  /-- Nach § 9a Abs 4 einer solchen Person gleichzuhalten. -/
  gleichzuhalten : Bool
  arbeitnehmerBaugewerbe : Bool

/-- § 9 Abs 3 zweiter Halbsatz: Zählt das Organmitglied wie eine ausgeschlossene Person?

    @key p9/abs3 -/
def zaehltInStiftungsorgan (m : Stiftungsorganmitglied) : Bool := m.personNach9Abs1 || m.gleichzuhalten || m.arbeitnehmerBaugewerbe

/-- Jede der drei Eigenschaften genügt. -/
theorem stiftungsorgan_beispiele :
    zaehltInStiftungsorgan ⟨true, false, false⟩ = true ∧ zaehltInStiftungsorgan ⟨false, true, false⟩ = true ∧
    zaehltInStiftungsorgan ⟨false, false, true⟩ = true ∧ zaehltInStiftungsorgan ⟨false, false, false⟩ = false := by decide

/-- § 9 Abs 3 erster Halbsatz: Gesperrt ist der überwiegende Einfluss einer Privatstiftung, die ihrerseits (durch Stifterrechte oder Besetzung der Organe)
    unter dem überwiegenden Einfluss ausgeschlossener Personen steht. Beide Einflüsse sind Wertungen.

    @key p9/abs3 -/
def stiftungsEinflussGesperrt (b : Bauvereinigung9b) (stiftungUeberBauvereinigung ausgeschlosseneUeberStiftung : Wertung) : Wertung :=
  if gelten9und9a b then Wertung.und stiftungUeberBauvereinigung ausgeschlosseneUeberStiftung else .nein

/-- Beide Einflüsse nötig; die Ausnahme nach § 9b sticht. -/
theorem stiftungsEinfluss_beispiele :
    stiftungsEinflussGesperrt ⟨false, false⟩ .ja .ja = .ja ∧ stiftungsEinflussGesperrt ⟨false, false⟩ .nein .ja = .nein ∧
    stiftungsEinflussGesperrt ⟨false, false⟩ .ja .nein = .nein ∧ stiftungsEinflussGesperrt ⟨false, false⟩ .ja .offen = .offen ∧
    stiftungsEinflussGesperrt ⟨true, true⟩ .ja .ja = .nein := by decide

/-! ## § 9a: Rechtsgeschäfte mit Organen -/

/-- § 9a Abs 4: Verhältnis zu einer natürlichen Person nach § 9 Abs 1. -/
inductive Verhaeltnis4 where
  | ehegatte
  | eingetragenerPartner
  | verwandtGeradeLinie
  /-- Grad in der Seitenlinie (Geschwister 2). -/
  | verwandtSeitenlinie (grad : Nat)
  | verschwaegertGeradeLinie
  | verschwaegertSeitenlinie
  | wahlkindschaft
  | haushaltsgemeinschaftWieEhe
  | sonstiges
  deriving DecidableEq, Repr

/-- § 9a Abs 4: Ist die Person gleichzuhalten? Seitenlinie nur bis zum zweiten Grad, Schwägerschaft nur in gerader Linie.

    @key p9a/abs4 -/
def gleichzuhaltenNach4 : Verhaeltnis4 → Bool
  | .ehegatte | .eingetragenerPartner | .verwandtGeradeLinie | .verschwaegertGeradeLinie | .wahlkindschaft | .haushaltsgemeinschaftWieEhe => true
  | .verwandtSeitenlinie grad => decide (grad ≤ 2)
  | .verschwaegertSeitenlinie | .sonstiges => false

/-- Die Gradgrenze beidseitig. -/
theorem gleichzuhalten_beispiele :
    gleichzuhaltenNach4 .ehegatte = true ∧ gleichzuhaltenNach4 .eingetragenerPartner = true ∧ gleichzuhaltenNach4 .verwandtGeradeLinie = true ∧
    gleichzuhaltenNach4 (.verwandtSeitenlinie 2) = true ∧ gleichzuhaltenNach4 (.verwandtSeitenlinie 3) = false ∧
    gleichzuhaltenNach4 .verschwaegertGeradeLinie = true ∧ gleichzuhaltenNach4 .verschwaegertSeitenlinie = false ∧
    gleichzuhaltenNach4 .wahlkindschaft = true ∧ gleichzuhaltenNach4 .haushaltsgemeinschaftWieEhe = true ∧
    gleichzuhaltenNach4 .sonstiges = false := by decide

/-- § 9a Abs 3: Ermächtigung des Vorstandes oder der Geschäftsführung. -/
structure Ermaechtigung9a3 where
  einstimmig : Bool
  beschlossenAm : Datum
  von : Datum
  bis : Datum
  summeCent : Nat
  /-- Eintrittstage neuer Aufsichtsratsmitglieder. -/
  neueMitglieder : List Datum

/-- § 9a Abs 3 Satz 1 und 2: Deckt die Ermächtigung ein Geschäft am Tag `tag`? Innerhalb des Zeitraumes, die Summe mit den früheren Geschäften nicht
    überschritten, und seit dem Beschluss ist kein neues Mitglied in den Aufsichtsrat eingetreten (Eintritt am Beschlusstag zählt nicht; Annahme).

    @key p9a/abs3/satz1
    @key p9a/abs3/satz2 -/
def gedecktDurchErmaechtigung (e : Ermaechtigung9a3) (tag : Datum) (bisherCent neuCent : Nat) : Bool :=
  e.einstimmig && Datum.le e.von tag && Datum.le tag e.bis && decide (bisherCent + neuCent ≤ e.summeCent) &&
    !e.neueMitglieder.any (fun m => Datum.lt e.beschlossenAm m && Datum.le m tag)

/-- Zeitraum und Summe beidseitig; ein Neueintritt beendet die Wirkung. -/
theorem ermaechtigung_grenzen :
    gedecktDurchErmaechtigung ⟨true, ⟨2026, 1, 5⟩, ⟨2026, 1, 10⟩, ⟨2026, 6, 30⟩, 100000, []⟩ ⟨2026, 1, 10⟩ 60000 40000 = true ∧
    gedecktDurchErmaechtigung ⟨true, ⟨2026, 1, 5⟩, ⟨2026, 1, 10⟩, ⟨2026, 6, 30⟩, 100000, []⟩ ⟨2026, 1, 9⟩ 0 1 = false ∧
    gedecktDurchErmaechtigung ⟨true, ⟨2026, 1, 5⟩, ⟨2026, 1, 10⟩, ⟨2026, 6, 30⟩, 100000, []⟩ ⟨2026, 6, 30⟩ 0 1 = true ∧
    gedecktDurchErmaechtigung ⟨true, ⟨2026, 1, 5⟩, ⟨2026, 1, 10⟩, ⟨2026, 6, 30⟩, 100000, []⟩ ⟨2026, 7, 1⟩ 0 1 = false ∧
    gedecktDurchErmaechtigung ⟨true, ⟨2026, 1, 5⟩, ⟨2026, 1, 10⟩, ⟨2026, 6, 30⟩, 100000, []⟩ ⟨2026, 2, 1⟩ 60000 40001 = false ∧
    gedecktDurchErmaechtigung ⟨false, ⟨2026, 1, 5⟩, ⟨2026, 1, 10⟩, ⟨2026, 6, 30⟩, 100000, []⟩ ⟨2026, 2, 1⟩ 0 1 = false := by decide

/-- Neueintritt nach dem Beschluss und bis zum Geschäftstag beendet die Wirkung; am Beschlusstag oder erst danach nicht. -/
theorem ermaechtigung_neueintritt :
    gedecktDurchErmaechtigung ⟨true, ⟨2026, 1, 5⟩, ⟨2026, 1, 10⟩, ⟨2026, 6, 30⟩, 100000, [⟨2026, 1, 6⟩]⟩ ⟨2026, 2, 1⟩ 0 1 = false ∧
    gedecktDurchErmaechtigung ⟨true, ⟨2026, 1, 5⟩, ⟨2026, 1, 10⟩, ⟨2026, 6, 30⟩, 100000, [⟨2026, 2, 1⟩]⟩ ⟨2026, 2, 1⟩ 0 1 = false ∧
    gedecktDurchErmaechtigung ⟨true, ⟨2026, 1, 5⟩, ⟨2026, 1, 10⟩, ⟨2026, 6, 30⟩, 100000, [⟨2026, 2, 2⟩]⟩ ⟨2026, 2, 1⟩ 0 1 = true ∧
    gedecktDurchErmaechtigung ⟨true, ⟨2026, 1, 5⟩, ⟨2026, 1, 10⟩, ⟨2026, 6, 30⟩, 100000, [⟨2026, 1, 5⟩]⟩ ⟨2026, 2, 1⟩ 0 1 = true := by decide

/-- Ein Geschäft im Rahmen einer Ermächtigung nach Abs 3: die Ermächtigung, der Tag des Geschäfts, die Summe der früheren Geschäfte und der Betrag. -/
structure Ermaechtigungsfall9a3 where
  ermaechtigung : Ermaechtigung9a3
  tag : Datum
  bisherCent : Nat
  neuCent : Nat

/-- Lage je beteiligter Bauvereinigung: einzelne einstimmige Zustimmung des Aufsichtsrates (Abs 2) und gegebenenfalls ein Geschäft im Rahmen einer
    Ermächtigung (Abs 3; `none`: keine). -/
structure Zustimmung9a where
  einzelnZugestimmt : Bool
  ermaechtigung : Option Ermaechtigungsfall9a3

/-- § 9a Abs 2 und 3: Liegt die Zustimmung für eine Bauvereinigung vor, einzeln oder durch eine das Geschäft deckende Ermächtigung?

    @key p9a/abs3/satz1 -/
def zugestimmt9a (z : Zustimmung9a) : Bool :=
  z.einzelnZugestimmt || z.ermaechtigung.any (fun f => gedecktDurchErmaechtigung f.ermaechtigung f.tag f.bisherCent f.neuCent)

/-- Einzelzustimmung oder deckende Ermächtigung genügt; eine nicht deckende nicht. -/
theorem zugestimmt9a_beispiele :
    zugestimmt9a ⟨true, none⟩ = true ∧ zugestimmt9a ⟨false, none⟩ = false ∧
    zugestimmt9a ⟨false, some ⟨⟨true, ⟨2026, 1, 5⟩, ⟨2026, 1, 10⟩, ⟨2026, 6, 30⟩, 100000, []⟩, ⟨2026, 2, 1⟩, 60000, 40000⟩⟩ = true ∧
    zugestimmt9a ⟨false, some ⟨⟨true, ⟨2026, 1, 5⟩, ⟨2026, 1, 10⟩, ⟨2026, 6, 30⟩, 100000, []⟩, ⟨2026, 2, 1⟩, 60000, 40001⟩⟩ = false ∧
    zugestimmt9a ⟨false, some ⟨⟨true, ⟨2026, 1, 5⟩, ⟨2026, 1, 10⟩, ⟨2026, 6, 30⟩, 100000, []⟩, ⟨2026, 7, 1⟩, 0, 1⟩⟩ = false ∧
    zugestimmt9a ⟨false, some ⟨⟨true, ⟨2026, 1, 5⟩, ⟨2026, 1, 10⟩, ⟨2026, 6, 30⟩, 100000, [⟨2026, 1, 6⟩]⟩, ⟨2026, 2, 1⟩, 0, 1⟩⟩ = false := by decide

/-- Der Vertragspartner der Bauvereinigung (selbst, nicht über eine Angehörigkeit). -/
structure Partner9a where
  /-- Person im Sinn des § 9 Abs 1. -/
  personNach9Abs1 : Bool
  /-- Mitglied des Vorstandes, der Geschäftsführung oder des Aufsichtsrates. -/
  organmitglied : Bool
  mitKapitaleinlageBeteiligt : Bool

/-- Die Beteiligten eines Geschäfts: direkt oder als naher Angehöriger eines anderen. -/
inductive Gegenpartei9a where
  | selbst (p : Partner9a)
  /-- `selbstMitKapitaleinlage`: Der Angehörige ist selbst mit Kapitaleinlagen beteiligt (dann nach Abs 4 auch als Person des § 9 Abs 1 erfasst). -/
  | angehoerig (v : Verhaeltnis4) (von : Partner9a) (selbstMitKapitaleinlage : Bool)

/-- Folge des § 9a. -/
inductive Wirkung9a where
  /-- Rechtsunwirksam. -/
  | unwirksam
  /-- Nach § 9a nicht unwirksam (andere Gründe unberührt). -/
  | nichtUnwirksamNach9a
  /-- § 9a erfasst das Geschäft nicht. -/
  | nichtErfasst
  /-- Ob der Angehörige unter Abs 1 fällt, ist nicht entschieden. -/
  | offen
  deriving DecidableEq, Repr

/-- Die Abs 2 Z 1 oder Z 2 erfassten Partner: Organmitglieder, die nicht Personen des § 9 Abs 1 sind, und Personen des § 9 Abs 1 mit Kapitaleinlage,
    die nicht Organmitglied sind. -/
def nachAbs2Erfasst (p : Partner9a) : Bool :=
  (p.organmitglied && !p.personNach9Abs1) || (p.personNach9Abs1 && !p.organmitglied && p.mitKapitaleinlageBeteiligt)

/-- § 9a Abs 1 bis 4: Wirkung eines Rechtsgeschäfts. `zustimmungen` je beteiligter Bauvereinigung (`zugestimmt9a`: Zustimmung nach Abs 2 oder
    Deckung durch Ermächtigung nach Abs 3). Abs 1: Person des § 9 Abs 1 im Organ: unwirksam, auch mit Zustimmung. Abs 2: nur mit Zustimmung bei allen.
    Abs 2 Schlussteil: auch für deren nahe Angehörige; nach Abs 4 ist ein Angehöriger einer Person des § 9 Abs 1 mit eigener Kapitaleinlage selbst
    erfasst. `angehoerigeWieOrganmitglied` ist die Lesart zu Abs 1 mit Abs 4 für den Angehörigen eines Organmitglieds nach § 9 Abs 1: `ja`, die
    Gleichstellung reicht in Abs 1 (unwirksam); `nein`, nur Abs 2; `offen` (Voreinstellung), offen, außer beide Lesarten ergeben unwirksam.

    @key p9a/abs1
    @key p9a/abs2/satz1
    @key p9a/abs2/z1
    @key p9a/abs2/z2
    @key p9a/abs2/s1 -/
def wirkung9a (gelten : Bool) (imRahmenVermoegensverwaltungOderParagraf7 : Bool) (g : Gegenpartei9a) (zustimmungen : List Zustimmung9a)
    (angehoerigeWieOrganmitglied : Wertung := .offen) : Wirkung9a :=
  if !gelten || !imRahmenVermoegensverwaltungOderParagraf7 then .nichtErfasst
  else
    let zugestimmt := !zustimmungen.isEmpty && zustimmungen.all zugestimmt9a
    let nachAbs2 : Wirkung9a := if zugestimmt then .nichtUnwirksamNach9a else .unwirksam
    match g with
    | .selbst p =>
      if p.personNach9Abs1 && p.organmitglied then .unwirksam
      else if nachAbs2Erfasst p then nachAbs2
      else .nichtErfasst
    | .angehoerig v p eigene =>
      if !gleichzuhaltenNach4 v then .nichtErfasst
      else
        let nurAbs2 : Wirkung9a := if nachAbs2Erfasst p || (p.personNach9Abs1 && eigene) then nachAbs2 else .nichtErfasst
        if p.personNach9Abs1 && p.organmitglied then
          match angehoerigeWieOrganmitglied with
          | .ja => .unwirksam
          | .nein => nurAbs2
          | .offen => if nurAbs2 = .unwirksam then .unwirksam else .offen
        else nurAbs2

/-- Abs 1: auch die Zustimmung hilft nicht. -/
theorem abs1_zustimmung_hilft_nicht (z : List Zustimmung9a) (w : Wertung) :
    wirkung9a true true (.selbst ⟨true, true, false⟩) z w = .unwirksam := by
  simp [wirkung9a]

/-- Mit der Lesart `ja` ist jeder gleichzuhaltende Angehörige eines Organmitglieds nach § 9 Abs 1 erfasst: unwirksam, auch mit Zustimmung. -/
theorem angehoeriger_lesart_ja (v : Verhaeltnis4) (k e : Bool) (z : List Zustimmung9a) (h : gleichzuhaltenNach4 v = true) :
    wirkung9a true true (.angehoerig v ⟨true, true, k⟩ e) z .ja = .unwirksam := by
  simp [wirkung9a, h]

/-- Die Fälle: Organmitglied ohne § 9 Abs 1, Kapitalbeteiligter, Außenstehender, gemeinsam finanziert, Ermächtigung, Ausnahme nach § 9b. -/
theorem wirkung9a_beispiele :
    wirkung9a true true (.selbst ⟨false, true, false⟩) [⟨true, none⟩] = .nichtUnwirksamNach9a ∧
    wirkung9a true true (.selbst ⟨false, true, false⟩) [⟨false, none⟩] = .unwirksam ∧
    wirkung9a true true (.selbst ⟨false, true, false⟩) [] = .unwirksam ∧
    wirkung9a true true (.selbst ⟨false, true, false⟩) [⟨true, none⟩, ⟨false, none⟩] = .unwirksam ∧
    wirkung9a true true (.selbst ⟨false, true, false⟩)
      [⟨false, some ⟨⟨true, ⟨2026, 1, 5⟩, ⟨2026, 1, 10⟩, ⟨2026, 6, 30⟩, 100000, []⟩, ⟨2026, 2, 1⟩, 0, 1⟩⟩] = .nichtUnwirksamNach9a ∧
    wirkung9a true true (.selbst ⟨true, false, true⟩) [⟨true, none⟩, ⟨true, none⟩] = .nichtUnwirksamNach9a ∧
    wirkung9a true true (.selbst ⟨true, false, false⟩) [] = .nichtErfasst ∧
    wirkung9a true true (.selbst ⟨false, false, true⟩) [] = .nichtErfasst ∧
    wirkung9a true false (.selbst ⟨true, true, false⟩) [] = .nichtErfasst ∧
    wirkung9a false true (.selbst ⟨true, true, false⟩) [] = .nichtErfasst := by decide

/-- Angehörige, auch mit den drei Lesarten zu Abs 1 mit Abs 4 und eigener Kapitaleinlage. -/
theorem wirkung9a_angehoerige :
    wirkung9a true true (.angehoerig .ehegatte ⟨false, true, false⟩ false) [⟨false, none⟩] = .unwirksam ∧
    wirkung9a true true (.angehoerig .ehegatte ⟨false, true, false⟩ false) [⟨true, none⟩] = .nichtUnwirksamNach9a ∧
    wirkung9a true true (.angehoerig (.verwandtSeitenlinie 3) ⟨false, true, false⟩ false) [⟨false, none⟩] = .nichtErfasst ∧
    wirkung9a true true (.angehoerig .wahlkindschaft ⟨true, true, false⟩ false) [⟨true, none⟩] = .offen ∧
    wirkung9a true true (.angehoerig .wahlkindschaft ⟨true, true, false⟩ false) [⟨true, none⟩] .ja = .unwirksam ∧
    wirkung9a true true (.angehoerig .wahlkindschaft ⟨true, true, false⟩ false) [⟨true, none⟩] .nein = .nichtErfasst ∧
    wirkung9a true true (.angehoerig .ehegatte ⟨true, true, false⟩ true) [⟨true, none⟩] .nein = .nichtUnwirksamNach9a ∧
    wirkung9a true true (.angehoerig .ehegatte ⟨true, true, false⟩ true) [⟨true, none⟩] = .offen ∧
    wirkung9a true true (.angehoerig .ehegatte ⟨true, true, false⟩ true) [⟨false, none⟩] = .unwirksam ∧
    wirkung9a true true (.angehoerig .ehegatte ⟨true, false, false⟩ true) [⟨false, none⟩] = .unwirksam ∧
    wirkung9a true true (.angehoerig .ehegatte ⟨true, false, false⟩ false) [] = .nichtErfasst ∧
    wirkung9a true true (.angehoerig .ehegatte ⟨false, false, false⟩ true) [] = .nichtErfasst := by decide

/-- § 9a Abs 2a: Geschäft einer Gesellschaft nach § 7 Abs 4 oder 4b mit einem Organmitglied des gemeinnützigen Mutterunternehmens oder dessen nahen
    Angehörigen: nur mit einstimmiger Zustimmung des Aufsichtsrates der Bauvereinigung.

    @key p9a/abs2a -/
def wirkung9a2a (tochterNach7Abs4oder4b organDerMutter : Bool) (angehoeriger : Option Verhaeltnis4) (aufsichtsratEinstimmig : Bool) : Wirkung9a :=
  if !tochterNach7Abs4oder4b || !organDerMutter then .nichtErfasst
  else
    let erfasst := match angehoeriger with
      | none => true
      | some v => gleichzuhaltenNach4 v
    if !erfasst then .nichtErfasst else if aufsichtsratEinstimmig then .nichtUnwirksamNach9a else .unwirksam

/-- Ohne Zustimmung unwirksam, mit ihr nicht. -/
theorem wirkung9a2a_beispiele :
    wirkung9a2a true true none false = .unwirksam ∧ wirkung9a2a true true none true = .nichtUnwirksamNach9a ∧
    wirkung9a2a true true (some .ehegatte) false = .unwirksam ∧ wirkung9a2a true true (some (.verwandtSeitenlinie 3)) false = .nichtErfasst ∧
    wirkung9a2a false true none false = .nichtErfasst ∧ wirkung9a2a true false none false = .nichtErfasst := by decide

/-- § 9a Abs 5: Voraussetzung der Genehmigung eines Geschäftes nach Abs 2 oder 2a über die Vergabe einer Wohnung an einen Wohnungswerber aus dem
    Personenkreis: ein geeigneter Nachweis der regelmäßigen Verwendung für das eigene Wohnbedürfnis oder das naher Angehöriger. Für andere Geschäfte
    verlangt der Absatz nichts.

    @key p9a/abs5 -/
def voraussetzung9a5 (vergabeVonWohnungen werberAusKreisDerAbs2oder2a : Bool) (geeigneterNachweis : Wertung) : Wertung :=
  if vergabeVonWohnungen && werberAusKreisDerAbs2oder2a then geeigneterNachweis else .ja

/-- Der Nachweis zählt nur bei Vergabe an den Personenkreis. -/
theorem voraussetzung5_beispiele :
    voraussetzung9a5 true true .nein = .nein ∧ voraussetzung9a5 true true .offen = .offen ∧ voraussetzung9a5 true true .ja = .ja ∧
    voraussetzung9a5 false true .nein = .ja ∧ voraussetzung9a5 true false .nein = .ja := by decide

/-- § 9a Abs 6: Pflichten für genehmigte Geschäfte. -/
inductive Pflicht9a6 where
  | anzeigeAnRevisionsverband
  | darstellungImComplianceBericht
  deriving DecidableEq, Repr

/-- § 9a Abs 6: Die nach Abs 2 und 2a genehmigten Geschäfte sind anzuzeigen und im jährlichen Compliance-Bericht (Anschluss an die Auszüge nach § 28
    Abs 8) darzustellen.

    @key p9a/abs6 -/
def pflichten9a6 (genehmigtNachAbs2oder2a : Bool) : List Pflicht9a6 :=
  if genehmigtNachAbs2oder2a then [.anzeigeAnRevisionsverband, .darstellungImComplianceBericht] else []

/-- Beide Pflichten oder keine. -/
theorem pflichten9a6_beispiele :
    pflichten9a6 true = [.anzeigeAnRevisionsverband, .darstellungImComplianceBericht] ∧ pflichten9a6 false = [] := by decide

end AustrianLawLean.WGG.EinflussOrgane
