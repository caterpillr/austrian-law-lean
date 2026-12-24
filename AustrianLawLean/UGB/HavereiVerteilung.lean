import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.UGB.HavereiSchadensberechnung

/-!
# Große Haverei: Beiträge und Verteilung des Schadens (§§ 716 bis 724 UGB)

Fassung: RIS, geltende Fassung vom 24. Dezember 2026, CC BY 4.0, UGB (Gesetzesnummer `10001702`): § 716 (`NOR12022253`), § 717 (`NOR12022254`), § 718 (`NOR12022255`), § 719 (`NOR12022256`), § 720 (`NOR12022257`), § 721 (`NOR12022258`), § 722 (`NOR12022259`), § 723 (`NOR12022260`), § 724 (`NOR12022261`).

Fünftes Buch ‚Seehandel‘, Siebenter Abschnitt ‚Haverei‘: wer mit welchem Wert zur großen Haverei beiträgt und wie der Schaden verteilt wird. Laut RIS in Kraft seit 1. 3. 1939, § 723 seit 1. 1. 1940 (zuletzt geändert durch dRGBl. I S 2501/1939); frühere Fassungen sind nicht gespeichert. **Geltung:** formell geltendes Recht, selten angewendet, so in OGH 7Ob116/17k, 7Ob212/10t und 6Ob295/98w (Paket 10; RIS-Anmerkung zu § 662: keine österreichischen Häfen). Beträge in Cent. Die Vergütungen selbst (§§ 710 bis 715) sind Eingaben.

Zitate:
* **§ 716 UGB:**
  * § 716: „Der gesamte Schaden, welcher die große Haverei bildet, wird über das Schiff, die Ladung und die Fracht nach dem Verhältnisse des Wertes des Schiffes und der Ladung und des Betrags der Fracht verteilt.“
* **§ 717 UGB:**
  * § 717 Abs 1 Satz 1: „Das Schiff nebst Zubehör trägt bei:“
  * § 717 Abs 1 Z 1: „mit dem Werte, welchen es in dem Zustand am Ende der Reise bei dem Beginne der Löschung hat;“
  * § 717 Abs 1 Z 2: „mit dem als große Haverei in Rechnung kommenden Schaden an Schiff und Zubehör.“
  * § 717 Abs 2: „Von dem im Abs. 1, Nr. 1, bezeichneten Werte ist der noch vorhandene Wert derjenigen Ausbesserungen und Anschaffungen abzuziehen, welche erst nach dem Havereifall erfolgt sind.“
* **§ 718 UGB:**
  * § 718 Satz 1: „Die Ladung trägt bei:“
  * § 718 Z 1: „mit den am Ende der Reise bei dem Beginne der Löschung noch vorhandenen Gütern oder, wenn die Reise durch den Verlust des Schiffes endet (§ 714), mit den in Sicherheit gebrachten Gütern, soweit in beiden Fällen diese Güter sich zur Zeit des Havereifalls an Bord des Schiffes oder eines Leichterfahrzeugs (§ 706, Nr. 2) befunden haben;“
  * § 718 Z 2: „mit den aufgeopferten Gütern (§ 711).“
* **§ 719 UGB:**
  * § 719 Satz 1: „Bei der Ermittelung des Beitrags kommt in Ansatz:“
  * § 719 Z 1: „für Güter, die unversehrt sind, der Marktpreis oder der durch Sachverständige zu ermittelnde Preis (§ 711), welchen sie am Ende der Reise bei dem Beginn und am Orte der Löschung des Schiffes oder, wenn die Reise durch Verlust des Schiffes endet (§ 714), zur Zeit und am Orte der Bergung haben, nach Abzug der Fracht, Zölle und sonstigen Kosten;“
  * § 719 Z 2: „für Güter, die während der Reise verdorben sind oder eine zur großen Haverei nicht gehörige Beschädigung erlitten haben, der durch Sachverständige zu ermittelnde Verkaufswert (§ 712), welchen die Güter im beschädigten Zustande zu der in Nr. 1 erwähnten Zeit und an dem dort bezeichneten Ort haben, nach Abzug der Fracht, Zölle und sonstigen Kosten;“
  * § 719 Z 3: „für Güter, die aufgeopfert worden sind, der Betrag, welcher dafür nach § 711 als große Haverei in Rechnung kommt;“
  * § 719 Z 4: „für Güter, die eine zur großen Haverei gehörige Beschädigung erlitten haben, der nach Nr. 2 zu ermittelnde Wert, welchen die Güter im beschädigten Zustande haben, und der Wertsunterschied, welcher nach § 712 für die Beschädigung als große Haverei in Rechnung kommt.“
* **§ 720 UGB:**
  * § 720: „Sind Güter geworfen, so haben sie zu der gleichzeitigen oder einer späteren großen Haverei im Falle ihrer Bergung nur beizutragen, wenn der Eigentümer eine Vergütung verlangt.“
* **§ 721 UGB:**
  * § 721 Abs 1 Satz 1: „Die Frachtgelder tragen bei mit zwei Dritteilen:“
  * § 721 Abs 1 Z 1: „des Bruttobetrags, welcher verdient ist;“
  * § 721 Abs 1 Z 2: „des Betrags, welcher nach § 715 als große Haverei in Rechnung kommt.“
  * § 721 Abs 2: „Überfahrtsgelder tragen bei mit dem Betrage, welcher im Falle des Verlustes des Schiffes eingebüßt wäre (§ 670), nach Abzug der Kosten, die alsdann erspart sein würden.“
* **§ 722 UGB:**
  * § 722: „Haftet auf einem beitragspflichtigen Gegenstand eine durch einen späteren Notfall begründete Forderung, so trägt der Gegenstand nur mit seinem Werte nach Abzug dieser Forderung bei.“
* **§ 723 UGB:**
  * § 723 Abs 1 Satz 1: „Zur großen Haverei tragen nicht bei:“
  * § 723 Abs 1 Z 1: „die Kriegs- und Mundvorräte des Schiffes;“
  * § 723 Abs 1 Z 2: „die Heuer und die Habe der Schiffsbesatzung;“
  * § 723 Abs 1 Z 3: „das Reisegut der Reisenden.“
  * § 723 Abs 2 Satz 1: „Sind Sachen dieser Art aufgeopfert oder haben sie eine zur großen Haverei gehörige Beschädigung erlitten, so wird dafür nach Maßgabe der §§ 711 bis 715 Vergütung gewährt: für Kostbarkeiten, Kunstgegenstände, Geld und Wertpapiere wird jedoch nur dann Vergütung gewährt, wenn sie dem Schiffer gehörig bezeichnet worden sind (§ 673, Abs. 2).“
  * § 723 Abs 2 Satz 2: „Sachen, für die eine Vergütung gewährt wird, tragen mit dem Werte oder dem Wertsunterschiede bei, welcher als große Haverei in Rechnung kommt.“
  * § 723 Abs 3: „Die im § 708 erwähnten Gegenstände sind beitragspflichtig, soweit sie gerettet sind.“
  * § 723 Abs 4: „Die Bodmereigelder sind nicht beitragspflichtig.“
* **§ 724 UGB:**
  * § 724 Abs 1: „Wenn nach dem Havereifall und bis zum Beginne der Löschung am Ende der Reise ein beitragspflichtiger Gegenstand ganz verlorengeht (§ 704) oder zu einem Teile verlorengeht oder im Werte verringert, insbesondere gemäß § 722 mit einer Forderung belastet wird, so tritt eine verhältnismäßige Erhöhung der von den übrigen Gegenständen zu entrichtenden Beiträge ein.“
  * § 724 Abs 2: „Ist der Verlust oder die Wertsverringerung erst nach dem Beginne der Löschung erfolgt, so geht der Beitrag, welcher auf den Gegenstand fällt, soweit dieser zur Berichtigung des Beitrags unzureichend geworden ist, den Vergütungsberechtigten verloren.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 24. Dezember 2026 (RIS-Judikatur, Justiz, Rechtssätze): je ‚UGB §N‘ und ‚HGB §N‘ für §§ 716 bis 724: 0 Treffer; außerdem die Suchworte ‚Haverei‘, ‚Havarei‘, ‚Havarie‘, ‚große Haverei‘, ‚Dispache‘, ‚Schiffszusammenstoß‘, ‚Zusammenstoß UND Schiffe‘, ‚Schiffskollision‘, ‚Bergelohn‘, ‚Hilfslohn‘, ‚Seenot‘ und ‚Hilfeleistung UND Seenot‘ in Rechtssätzen und Entscheidungstexten der Justiz, des VwGH und des VfGH (die Entscheidungstexte der Justiz ohne Normfilter). Zu den §§ 716 bis 724 wurde keine Entscheidung gefunden.

## Spannungen

Keine Spannung zwischen Wortlaut und Rechtsprechung belegt.

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):
* §§ 716, 724 Abs 1 erhöhen die Beiträge der übrigen verhältnismäßig, nennen aber keine Obergrenze beim Wert, und § 726 Abs 1 begründet keine persönliche Schuld. Liegt der Schaden über der Summe der Werte, übersteigt der Beitrag den Wert des Gegenstands; wer diesen Teil trägt, sagt § 724 nicht. Das Modell verlangt ihn nicht und streicht ihn nicht, sondern weist ihn als dritten Betrag (`verteile`) aus.
* § 716 sagt ‚nach dem Verhältnisse‘, aber nichts zur Rundung. Das Modell rundet jeden Beitrag ab und weist den Rest offen aus; wer ihn trägt, entscheidet es nicht.
* § 721 sagt ‚mit zwei Dritteilen‘; die Rundung bei Cent regelt er nicht, das Modell gibt die Spanne aus.
* § 723 Abs 2 sagt nicht, ob die ‚Sachen dieser Art‘ auch Wertsachen umfassen, die nicht Kriegsvorrat, Habe oder Reisegut sind; das Modell wendet die Bezeichnung nur bei Sachen der drei Arten des Abs 1 an.
* § 732 Abs 2 Satz 2 spricht von dem ‚Werte, durch welchen diese Vergütung bestimmt wird‘; das Modell nimmt ihn als Beitragswert, der als Eingabe übergeben wird.

## Befunde

* **Verteilung (`verteilung_716_summe`, `rest_kleiner_als_anzahl`, `beitrag_hoechstens_wert`):** Beiträge, Ausfälle, die den Wert übersteigenden Teile und der Rundungsrest ergeben den Schaden; der Rest ist kleiner als die Zahl der Beteiligten; niemand soll mehr als seinen Wert beitragen.
* **Schaden über allen Werten (`beitrag_ueber_wert_724`):** Ist der Schaden größer als alles, was beiträgt, wird der übersteigende Teil eigens ausgewiesen; wer ihn trägt, lässt das Gesetz offen.
* **Auch der Aufgeopferte trägt mit (`beispiel_verteilung`):** Die aufgeopferten Güter zählen zum Beitragswert.
* **Zeitpunkt des Verlusts (`verlust_vor_oder_nach_loeschungsbeginn`):** Geht ein Gegenstand vor Beginn der Löschung teilweise verloren, zahlen die anderen mehr; erst danach, so fällt der Ausfall den Vergütungsberechtigten zur Last.
* **Befreiungen (`befreit_723`):** Vorräte, Heuer, Habe und Reisegut tragen nicht bei, außer soweit sie aufgeopfert oder beschädigt und vergütet werden; Bodmereigelder nie.

**Annahmen:**
* Die Werte sind für den Zeitpunkt des Löschungsbeginns (bzw. der Bergung) ermittelt. ‚Sachverständige‘ und ihre Ermittlung sind Eingaben.
* Liegt kein Beitragswert vor (Summe null), werden keine Beiträge verteilt und der ganze Schaden bleibt als Rest.

## Nicht modelliert

* Anschlüsse ohne Rechnung: Der Schaden an Schiff und Zubehör nach § 717 Abs 1 Z 2 stammt aus § 709 (`HavereiSchadensberechnung.summeJePosten`) und § 710 (`HavereiVerguetung.verguetung710`); was beim Verlust des Schiffes vom Überfahrtsgeld noch geschuldet wird, regelt § 670 Abs 2 (`UeberfahrtsgeldRuecktritt`), der hier nicht nachgerechnet wird.
* Ermittlung der Werte und Preise, die Reise, die Löschung; die Frage, ob eine große Haverei vorliegt (§§ 700 ff.).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 716 bis 724 UGB (große Haverei: Beitragswerte von Schiff, Ladung, Fracht und Überfahrtsgeld, Befreiungen, Verteilung mit Ausfall) | `verteilung_716_summe`, `beitrag_hoechstens_wert`, `verlust_vor_oder_nach_loeschungsbeginn`, `befreit_723`, `beispiel_verteilung`

namespace AustrianLawLean.UGB.HavereiVerteilung

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.UGB.HavereiSchadensberechnung (Gut708 ausserAnsatz beispielGut)

/-! ## §§ 717 bis 721: Beitragswerte -/

/-- § 717: Beitragswert des Schiffes samt Zubehör: Wert im Zustand am Ende der Reise bei Beginn der Löschung, abzüglich des noch vorhandenen Werts der erst nach dem Havereifall erfolgten Ausbesserungen und Anschaffungen (Abs 2), zuzüglich des als große Haverei in Rechnung kommenden Schadens (Abs 1 Z 2).
    @key p717/abs1/satz1, p717/abs1/z1, p717/abs1/z2, p717/abs2 -/
def schiffBeitragswert (wertBeiLoeschungsbeginnCent nachtraeglicheAnschaffungenCent schadenGrosseCent : Nat) : Nat :=
  (wertBeiLoeschungsbeginnCent - nachtraeglicheAnschaffungenCent) + schadenGrosseCent

/-- Ein Stück der Ladung und wie es zu bewerten ist (§§ 718, 719, 732 Abs 2). Bei den noch vorhandenen Gütern ist auch anzugeben, ob sie zur Zeit des Havereifalls an Bord des Schiffes oder eines Leichterfahrzeugs waren. -/
inductive Ladungsgut where
  /-- Unversehrt: Marktpreis oder Sachverständigenpreis, Abzug von Fracht, Zöllen und Kosten. -/
  | unversehrt (anBord : Bool) (preisCent frachtCent zoelleCent kostenCent : Nat)
  /-- Verdorben oder besondere (nicht zur großen Haverei gehörige) Beschädigung: Verkaufswert im beschädigten Zustand, gleiche Abzüge. -/
  | verdorbenOderBesonders (anBord : Bool) (verkaufswertCent frachtCent zoelleCent kostenCent : Nat)
  /-- Aufgeopfert: der nach § 711 in Rechnung kommende Betrag. -/
  | aufgeopfert (verguetungCent : Nat)
  /-- Durch große Haverei beschädigt (§ 719 Z 4): Wert im beschädigten Zustand, wie nach Z 2 ermittelt, also nach Abzug der Fracht, Zölle und sonstigen Kosten, und der Wertunterschied des § 712. -/
  | havereibeschaedigt (anBord : Bool) (beschaedigtWertCent unterschied712Cent : Nat)
  /-- Nach § 732 verkauft: der Wert, durch welchen die Vergütung bestimmt wird. -/
  | verkauft732 (wertCent : Nat)
  deriving Repr

/-- §§ 718, 719 und § 732 Abs 2 Satz 2: Der Ansatz eines Stücks der Ladung. Noch vorhandene Güter zählen nur, wenn sie beim Havereifall an Bord waren; aufgeopferte und verkaufte zählen mit (§ 718 Z 2, § 732).
    @key p718/t1/satz1, p718/z1, p718/z2, p719/t1/satz1, p719/z1, p719/z2, p719/z3, p719/z4, p732/abs2/satz2 -/
def ladungsgutBeitragswert (g : Ladungsgut) : Nat :=
  match g with
  | .unversehrt a p f z k => if a then p - (f + z + k) else 0
  | .verdorbenOderBesonders a v f z k => if a then v - (f + z + k) else 0
  | .aufgeopfert v => v
  | .havereibeschaedigt a w u => if a then w + u else 0
  | .verkauft732 w => w

/-- § 721 Abs 1: Die Frachtgelder tragen mit zwei Dritteln des verdienten Bruttobetrags und des nach § 715 als große Haverei in Rechnung kommenden Betrags bei; als Spanne (abgerundet, aufgerundet), weil die Rundung nicht geregelt ist.
    @key p721/abs1/satz1, p721/abs1/z1, p721/abs1/z2 -/
def frachtBeitragswert (verdientBruttoCent verguetet715Cent : Nat) : Nat × Nat :=
  let s := 2 * (verdientBruttoCent + verguetet715Cent)
  (s / 3, (s + 2) / 3)

/-- § 721 Abs 2: Überfahrtsgelder tragen mit dem Betrag bei, der beim Verlust des Schiffes eingebüßt wäre (§ 670), abzüglich der dann ersparten Kosten.
    @key p721/abs2 -/
def ueberfahrtsgeldBeitragswert (eingebuesstBeiSchiffsverlustCent ersparteKostenCent : Nat) : Nat :=
  eingebuesstBeiSchiffsverlustCent - ersparteKostenCent

/-- § 720: Geworfene und dann geborgene Güter tragen zu einer gleichzeitigen oder späteren großen Haverei nur bei, wenn der Eigentümer eine Vergütung verlangt; ohne Bergung sagt § 720 nichts (`offen`).
    @key p720/t1 -/
def geworfeneGueterBeitragen (geborgen verguetungVerlangt : Wertung) : Wertung :=
  if geborgen = .ja then verguetungVerlangt else .offen

/-- § 722: Haftet auf dem Gegenstand eine durch einen späteren Notfall begründete Forderung, trägt er nur mit seinem Wert abzüglich dieser Forderung bei.
    @key p722/t1 -/
def wertNachSpaetererForderung (wertCent forderungCent : Nat) : Nat := wertCent - forderungCent

/-! ## § 723: Befreiungen -/

/-- § 723 Abs 2 Satz 1: Für Kriegs- und Mundvorräte, Heuer und Habe der Besatzung und Reisegut, die aufgeopfert oder durch große Haverei beschädigt sind, wird Vergütung gewährt; für Kostbarkeiten, Kunstgegenstände, Geld und Wertpapiere nur, wenn sie dem Schiffer gehörig bezeichnet worden sind (§ 673 Abs 2).
    @key p723/abs2/satz1 -/
def verguetetNach723 (aufgeopfertOderBeschaedigt : Wertung) (wertsache : Bool) (gehoerigBezeichnet : Wertung) : Wertung :=
  if wertsache then Wertung.und aufgeopfertOderBeschaedigt gehoerigBezeichnet else aufgeopfertOderBeschaedigt

/-- § 723 Abs 1 und Abs 2: Der Ansatz, mit dem Vorräte, Heuer und Habe der Besatzung und Reisegut zur großen Haverei beitragen: ohne Vergütung nichts, mit Vergütung mit dem in Rechnung kommenden Wert oder Wertunterschied. Ist die Vergütung offen, steht der Ansatz nur fest, wenn er null ist.
    @key p723/abs1/satz1, p723/abs1/z1, p723/abs1/z2, p723/abs1/z3, p723/abs2/satz2 -/
def beitragswert723 (aufgeopfertOderBeschaedigt : Wertung) (wertsache : Bool) (gehoerigBezeichnet : Wertung) (inRechnungCent : Nat) : Option Nat :=
  match verguetetNach723 aufgeopfertOderBeschaedigt wertsache gehoerigBezeichnet with
  | .ja => some inRechnungCent
  | .nein => some 0
  | .offen => if inRechnungCent = 0 then some 0 else none

/-- § 723 Abs 3: Die in § 708 erwähnten Gegenstände sind beitragspflichtig, soweit sie gerettet sind: der Beitragswert ist der gerettete Wert. Ob ein Gut zu § 708 gehört, sagt `HavereiSchadensberechnung.ausserAnsatz`; sonst (auch bei offener Einordnung) gibt Abs 3 keinen Ansatz (`none`).
    @key p723/abs3 -/
def beitragswert708 (grosseHaverei : Wertung) (g : Gut708) (geretteterWertCent : Nat) : Option Nat :=
  match ausserAnsatz grosseHaverei g with
  | .ausserAnsatz => some geretteterWertCent
  | .bleibtImAnsatz | .nichtGeregelt | .offen => none

/-- Gegenstände, die nie beitragen (§ 723 Abs 4). -/
inductive Geld723 where
  | bodmereigelder
  | andere
  deriving DecidableEq, Repr

/-- § 723 Abs 4: Die Bodmereigelder sind nicht beitragspflichtig; für andere sagt Abs 4 nichts.
    @key p723/abs4 -/
def beitragspflichtig723 (g : Geld723) : Wertung :=
  match g with
  | .bodmereigelder => .nein
  | .andere => .offen

/-! ## §§ 716 und 724: Die Verteilung -/

/-- Ein beitragspflichtiger Gegenstand: sein Wert, sein Restwert nach Verlust, Wertminderung oder Belastung bis zur Berichtigung, und ob das erst nach Beginn der Löschung geschah. -/
structure Anteil where
  wertCent : Nat
  restwertCent : Nat
  verlustNachBeginnDerLoeschung : Bool
  deriving Repr

/-- § 724: Der Wert, nach dem der Schaden verteilt wird: bei Verlust vor Beginn der Löschung der verringerte (die übrigen zahlen verhältnismäßig mehr), danach der unverringerte. -/
def verteilungswert (a : Anteil) : Nat :=
  if a.verlustNachBeginnDerLoeschung then a.wertCent else min a.restwertCent a.wertCent

def summe (ws : List Nat) : Nat := ws.foldr (· + ·) 0

/-- Der auf jeden Gegenstand entfallende Beitrag (abgerundet) bei der Summe aller Werte. -/
def quoten (schadenCent gesamtwertCent : Nat) (werte : List Nat) : List Nat :=
  werte.map fun w => schadenCent * w / gesamtwertCent

/-- Beitrag und Ausfall eines Gegenstands: Nach Beginn der Löschung geschehen, kommt ein Beitrag über den Restwert hinaus den Vergütungsberechtigten nicht mehr zu (§ 724 Abs 2).
    @key p724/abs2 -/
def zahlungUndAusfall (a : Anteil) (beitragCent : Nat) : Nat × Nat :=
  if a.verlustNachBeginnDerLoeschung then (min beitragCent a.restwertCent, beitragCent - min beitragCent a.restwertCent)
  else (beitragCent, 0)

/-- Der rechnerische Beitrag eines Gegenstands, geteilt in Zahlung, Ausfall und den Teil über seinem Wert. -/
def beitragMitUeberschuss (a : Anteil) (beitragCent : Nat) : Nat × Nat × Nat :=
  let z := zahlungUndAusfall a (min beitragCent (verteilungswert a))
  (z.1, z.2, beitragCent - verteilungswert a)

/-- §§ 716 und 724: Der Schaden der großen Haverei wird über alle beitragspflichtigen Gegenstände (Schiff, Ladung, Fracht) nach dem Verhältnis ihrer Werte verteilt; je Gegenstand (Beitrag bis zum Wert, Ausfall, Teil des Beitrags über dem Wert). Den dritten Betrag nennt § 724 nicht; wer ihn trägt, ist offen.
    @key p716/t1, p724/abs1 -/
def verteile (schadenCent : Nat) (anteile : List Anteil) : List (Nat × Nat × Nat) :=
  let werte := anteile.map verteilungswert
  anteile.map fun a => beitragMitUeberschuss a (schadenCent * verteilungswert a / summe werte)

/-- Der bei der Rundung offene Rest in Cent. -/
def rundungsrest (schadenCent : Nat) (anteile : List Anteil) : Nat :=
  let werte := anteile.map verteilungswert
  schadenCent - summe (quoten schadenCent (summe werte) werte)

theorem summe_quoten_mal_le (d g : Nat) (ws : List Nat) : summe (quoten d g ws) * g ≤ d * summe ws := by
  induction ws with
  | nil => simp [quoten, summe]
  | cons w ws ih =>
    have h : d * w / g * g ≤ d * w := Nat.div_mul_le_self _ _
    simp only [quoten, summe, List.map_cons, List.foldr_cons] at ih ⊢
    rw [Nat.add_mul, Nat.mul_add]
    omega

theorem summe_quoten_le (d : Nat) (ws : List Nat) : summe (quoten d (summe ws) ws) ≤ d := by
  by_cases h : summe ws = 0
  · have : ∀ l : List Nat, summe (quoten d 0 l) = 0 := by
      intro l
      induction l with
      | nil => rfl
      | cons w l ih => simp only [quoten, summe, List.map_cons, List.foldr_cons, Nat.div_zero] at ih ⊢; omega
    rw [h, this]; omega
  · exact Nat.le_of_mul_le_mul_right (summe_quoten_mal_le d (summe ws) ws) (Nat.pos_of_ne_zero h)

theorem beitragMitUeberschuss_summe (a : Anteil) (b : Nat) :
    (beitragMitUeberschuss a b).1 + (beitragMitUeberschuss a b).2.1 + (beitragMitUeberschuss a b).2.2 = b := by
  unfold beitragMitUeberschuss zahlungUndAusfall
  split <;> simp <;> omega

theorem summe_zahlung (d g : Nat) (l : List Anteil) :
    summe ((l.map fun a => beitragMitUeberschuss a (d * verteilungswert a / g)).map fun p => p.1 + p.2.1 + p.2.2) =
      summe (quoten d g (l.map verteilungswert)) := by
  induction l with
  | nil => rfl
  | cons a l ih =>
    have h := beitragMitUeberschuss_summe a (d * verteilungswert a / g)
    simp only [quoten, summe, List.map_cons, List.foldr_cons] at ih ⊢
    omega

/-- **Befund (§§ 716, 724):** Beiträge, Ausfälle, Teile über dem Wert und Rundungsrest ergeben zusammen den Schaden. -/
theorem verteilung_716_summe (schadenCent : Nat) (anteile : List Anteil) :
    summe ((verteile schadenCent anteile).map fun p => p.1 + p.2.1 + p.2.2) + rundungsrest schadenCent anteile = schadenCent := by
  unfold verteile rundungsrest
  have h := summe_zahlung schadenCent (summe (anteile.map verteilungswert)) anteile
  have h2 := summe_quoten_le schadenCent (anteile.map verteilungswert)
  simp only [] at h ⊢
  omega

theorem mal_le_summe_quoten (d g : Nat) (hg : 0 < g) (ws : List Nat) :
    d * summe ws ≤ summe (quoten d g ws) * g + ws.length * (g - 1) := by
  induction ws with
  | nil => simp [quoten, summe]
  | cons w ws ih =>
    have h1 := Nat.div_add_mod (d * w) g
    have h2 := Nat.mod_lt (d * w) hg
    simp only [quoten, summe, List.map_cons, List.foldr_cons, List.length_cons] at ih ⊢
    rw [Nat.mul_add, Nat.add_mul, Nat.add_mul, Nat.one_mul, Nat.mul_comm (d * w / g) g]
    omega

/-- **Befund (Rundung):** Gibt es einen Beitragswert, ist der Rest kleiner als die Zahl der Beteiligten. -/
theorem rest_kleiner_als_anzahl (schadenCent : Nat) (anteile : List Anteil)
    (h : 0 < summe (anteile.map verteilungswert)) : rundungsrest schadenCent anteile < anteile.length := by
  have h1 := mal_le_summe_quoten schadenCent _ h (anteile.map verteilungswert)
  have h2 := summe_quoten_le schadenCent (anteile.map verteilungswert)
  have hlen : (anteile.map verteilungswert).length = anteile.length := List.length_map _
  have hne : anteile ≠ [] := by
    intro he; simp [he, summe] at h
  have hl : 0 < anteile.length := List.length_pos_iff.mpr hne
  rw [hlen] at h1
  unfold rundungsrest
  simp only []
  refine Nat.lt_of_mul_lt_mul_right (a := summe (anteile.map verteilungswert)) ?_
  rw [Nat.sub_mul]
  have h3 : anteile.length * (summe (anteile.map verteilungswert) - 1) < anteile.length * summe (anteile.map verteilungswert) :=
    Nat.mul_lt_mul_of_pos_left (by omega) hl
  omega

/-- **Befund (§ 716):** Zahlung und Ausfall übersteigen nie den Wert, mit dem der Gegenstand zählt; liegt der Schaden nicht über der Summe der Werte, gibt es auch keinen Teil über dem Wert. -/
theorem beitrag_hoechstens_wert (schadenCent : Nat) (anteile : List Anteil) (a : Anteil) :
    let z := beitragMitUeberschuss a (schadenCent * verteilungswert a / summe (anteile.map verteilungswert))
    z.1 + z.2.1 ≤ verteilungswert a ∧ (schadenCent ≤ summe (anteile.map verteilungswert) → z.2.2 = 0) := by
  intro z
  refine ⟨?_, fun h => ?_⟩
  · have hz : z.1 + z.2.1 = min (schadenCent * verteilungswert a / summe (anteile.map verteilungswert)) (verteilungswert a) := by
      simp only [z, beitragMitUeberschuss, zahlungUndAusfall]
      split <;> simp <;> omega
    omega
  · have hq : schadenCent * verteilungswert a / summe (anteile.map verteilungswert) ≤ verteilungswert a := by
      by_cases hg : summe (anteile.map verteilungswert) = 0
      · rw [hg]; simp
      · apply Nat.div_le_of_le_mul
        exact Nat.mul_le_mul_right _ h
    simp only [z, beitragMitUeberschuss]
    omega

/-- Zahlenbeispiel: Schiff 420 000, Güter eines Beteiligten 200 000 (unversehrt), aufgeopferte Güter eines zweiten 90 000, Fracht 30 000 (zwei Drittel von 45 000); Schaden 148 000. -/
def beispielAnteile (schiffRest : Nat) (nachBeginn : Bool) : List Anteil :=
  [⟨schiffBeitragswert 400000 20000 40000, schiffRest, nachBeginn⟩,
   ⟨ladungsgutBeitragswert (.unversehrt true 210000 6000 4000 0), 200000, false⟩,
   ⟨ladungsgutBeitragswert (.aufgeopfert 90000), 90000, false⟩,
   ⟨(frachtBeitragswert 27000 18000).1, 30000, false⟩]

/-- Die Werte sind 420 000, 200 000, 90 000 und 30 000 (zusammen 740 000); jeder trägt ein Fünftel: 84 000, 40 000, 18 000 (auch der Aufgeopferte), 6 000. -/
theorem beispiel_verteilung :
    verteile 148000 (beispielAnteile 420000 false) = [(84000, 0, 0), (40000, 0, 0), (18000, 0, 0), (6000, 0, 0)] ∧
    rundungsrest 148000 (beispielAnteile 420000 false) = 0 ∧
    verteile 148001 (beispielAnteile 420000 false) = [(84000, 0, 0), (40000, 0, 0), (18000, 0, 0), (6000, 0, 0)] ∧
    rundungsrest 148001 (beispielAnteile 420000 false) = 1 := by decide

/-- **Befund (§ 724):** Verliert das Schiff vor Beginn der Löschung Wert (50 000 statt 420 000), zahlen die übrigen mehr; verliert es ihn erst danach, zahlen sie nicht mehr, und 34 000 fallen den Vergütungsberechtigten zur Last. -/
theorem verlust_vor_oder_nach_loeschungsbeginn :
    verteile 148000 (beispielAnteile 50000 false) = [(20000, 0, 0), (80000, 0, 0), (36000, 0, 0), (12000, 0, 0)] ∧
    verteile 148000 (beispielAnteile 50000 true) = [(50000, 34000, 0), (40000, 0, 0), (18000, 0, 0), (6000, 0, 0)] := by decide

/-- **Befund (§ 724):** Sinkt durch Verluste die Summe der Werte (90 000 und 30 000) unter den Schaden (148 000), steht der Teil über dem Wert gesondert: 111 000 sind 90 000 und 21 000 darüber. -/
theorem beitrag_ueber_wert_724 :
    verteile 148000 [⟨420000, 0, false⟩, ⟨200000, 0, false⟩, ⟨90000, 90000, false⟩, ⟨30000, 30000, false⟩] =
      [(0, 0, 0), (0, 0, 0), (90000, 0, 21000), (30000, 0, 7000)] ∧
    verteile 148000 [⟨90000, 40000, true⟩, ⟨30000, 30000, false⟩] = [(40000, 50000, 21000), (30000, 0, 7000)] := by decide

/-- **Befund (§ 723):** Vergütung für Wertsachen nur bei Bezeichnung; ohne Vergütung kein Beitrag; Bodmereigelder nie. -/
theorem befreit_723 (a g : Wertung) (w : Nat) :
    (verguetetNach723 a true g = .ja ↔ a = .ja ∧ g = .ja) ∧ (verguetetNach723 a false g = a) ∧
    (beitragswert723 .nein false g w = some 0) ∧ (beitragswert723 .ja false g w = some w) ∧
    (beitragswert723 .ja true .nein w = some 0) ∧ beitragspflichtig723 .bodmereigelder = .nein ∧
    beitragspflichtig723 .andere = .offen := by
  refine ⟨?_, ?_, ?_, ?_, ?_, rfl, rfl⟩ <;> cases a <;> cases g <;> simp [verguetetNach723, beitragswert723, Wertung.und]

theorem ladung_718_beispiele :
    ladungsgutBeitragswert (.unversehrt false 210000 6000 4000 0) = 0 ∧
    ladungsgutBeitragswert (.unversehrt true 1000 100 50 25) = 825 ∧ frachtBeitragswert 2 0 = (1, 2) ∧
    beitragswert723 .offen false .ja 100 = none ∧ beitragswert723 .offen false .ja 0 = some 0 ∧
    ladungsgutBeitragswert (.verdorbenOderBesonders true 1000 100 50 25) = 825 ∧
    ladungsgutBeitragswert (.verdorbenOderBesonders false 1000 0 0 0) = 0 ∧
    ladungsgutBeitragswert (.havereibeschaedigt true 600 300) = 900 ∧ ladungsgutBeitragswert (.havereibeschaedigt false 600 300) = 0 ∧
    ladungsgutBeitragswert (.verkauft732 500) = 500 ∧ frachtBeitragswert 100 0 = (66, 67) ∧ frachtBeitragswert 100 50 = (100, 100) ∧
    ueberfahrtsgeldBeitragswert 500 200 = 300 ∧ ueberfahrtsgeldBeitragswert 100 200 = 0 ∧
    schiffBeitragswert 100 200 50 = 50 ∧ wertNachSpaetererForderung 100 30 = 70 ∧ wertNachSpaetererForderung 100 130 = 0 ∧
    beitragswert708 .ja { beispielGut with unterDeck := .nein } 40 = some 40 ∧ beitragswert708 .ja beispielGut 40 = none ∧
    beitragswert708 .ja { beispielGut with unterDeck := .offen } 40 = none ∧ beitragswert708 .nein { beispielGut with unterDeck := .nein } 40 = none ∧
    beitragswert708 .offen { beispielGut with unterDeck := .nein } 40 = none := by decide

theorem geworfen_720 (g v : Wertung) :
    geworfeneGueterBeitragen .ja v = v ∧ geworfeneGueterBeitragen .nein v = .offen ∧ geworfeneGueterBeitragen .offen v = .offen := by
  cases g <;> cases v <;> decide

end AustrianLawLean.UGB.HavereiVerteilung
