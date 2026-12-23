import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.ZPO.Prozessfaehigkeit
import AustrianLawLean.AussStrG.Geltung
import AustrianLawLean.ABGB.TestamentVermaechtnis

/-!
# Überlassung an Zahlungs statt (§§ 154 und 155 AußStrG)

Voraussetzungen, Verteilung in drei Rängen und Verständigung der Gläubiger bei Überschuldung.

Fassung: RIS, geltende Fassung vom 23. Dezember 2026, CC BY 4.0, AußStrG (Gesetzesnummer `20003047`): § 154 (`NOR40214097`), § 155 (`NOR40173155`). Gilt ab: § 154 Abs 1 für Todesfälle ab 17. August 2015 (österreichisches Erbrecht), § 154 Abs 2 in der Fassung seit dem 1. Juli 2018 (`verteile`, für Verteilungen ab diesem Tag in einem dann anhängigen Verfahren, auch einem früher begonnenen, § 207m Abs 1; vom 1. Juli 2018 bis 22. Mai 2019 nannte Z 2 den gerichtlichen Erwachsenenvertreter); bis 30. Juni 2018 lautete Z 2 auf den Sachwalter und die Beträge für das letzte Jahr, was nicht modelliert ist. § 155 für Verfahren, die nach dem 31. Dezember 2016 anhängig wurden, davor mit 4 000 und 20 000 Euro.

Vorfassungen, mit denen verglichen wurde: § 154 (`NOR40046782`), § 154 (`NOR40118870`), § 154 (`NOR40120170`), § 154 (`NOR40173154`), § 154 (`NOR40192643`), § 155 (`NOR40046783`).

Zitate:
* **§ 154 AußStrG:**
  * § 154 Abs 1: „Ist auf die Rechtsnachfolge von Todes wegen österreichisches Recht anzuwenden, so hat das Gericht die Aktiven einer überschuldeten Verlassenschaft auf Antrag den Gläubigern zu überlassen, wenn nicht schon eine unbedingte Erbantrittserklärung oder ein Antrag auf Überlassung als erblos vorliegt und kein Verlassenschaftsinsolvenzverfahren eröffnet wurde.“
  * § 154 Abs 2 Satz 1: „Das Vermögen ist zu verteilen:“
  * § 154 Abs 2 Z 1: „zunächst in sinngemäßer Anwendung der §§ 46 und 47 IO;“
  * § 154 Abs 2 Z 2: „sodann an den gesetzlichen Vertreter des Verstorbenen, soweit ihm beschlussmäßig Beträge zuerkannt wurden;“
  * § 154 Abs 2 Z 3: „schließlich an alle übrigen Gläubiger, jeweils im Verhältnis der Höhe ihrer unbestrittenen oder durch unbedenkliche Urkunden bescheinigten Forderungen.“
* **§ 155 AußStrG:**
  * § 155 Abs 1: „Übersteigt der Wert der Aktiven voraussichtlich 5 000 Euro, so hat der Gerichtskommissär vor der Überlassung an Zahlungs statt die aktenkundigen Gläubiger und jene aktenkundigen Personen, die als Erben oder Pflichtteilberechtigte in Frage kommen, zu verständigen, soweit deren Aufenthalt bekannt ist, und ihnen Gelegenheit zur Äußerung zu geben.“
  * § 155 Abs 2: „Übersteigt der Wert der Aktiven voraussichtlich 25 000 Euro, so sind die Verlassenschaftsgläubiger aufzufordern (§ 174).“
  * § 155 Abs 3 Satz 1: „Der Beschluss auf Überlassung an Zahlungs statt hat zu enthalten:“
  * § 155 Abs 3 Z 1: „die Gegenstände, die übergeben werden;“
  * § 155 Abs 3 Z 2: „Vor- und Familiennamen sowie Anschrift der Personen, denen die Gegenstände an Zahlungs statt überlassen werden;“
  * § 155 Abs 3 Z 3: „welche Forderungen dadurch berichtigt werden sollen;“
  * § 155 Abs 3 Z 4: „allenfalls zur bücherlichen Durchführung erforderliche sonstige Angaben.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 23. Dezember 2026, Justiz (Rechtssätze, alle Treffer): § 154 (25), § 155 (2). VfGH zu § 154: keine Treffer. VwGH nicht abgefragt.

* § 154, OGH **RS0131901** (`ECLI:AT:OGH0002:2017:RS0131901`, 2Ob66/17w; 2020-06-29): »Für die Überlassung an Zahlungs statt ist ein ausdrücklicher Antrag des Gläubigers, dem die Aktiven einer überschuldeten Verlassenschaft überlassen werden sollen, jedenfalls dann erforderlich, wenn mit den überlassenen Vermögenswerten auch Belastungen verbunden sein können. Eine ohne (aufrechten) Antrag erfolgte Überlassung an Zahlungs statt ist ersatzlos aufzuheben.« Einordnung: in `ueberlassung154` (Antrag).
* § 154, OGH **RS0135437** (`ECLI:AT:OGH0002:2025:RS0135437`, 2Ob4/25i; 2025-04-29): »Nach Überlassung an Zahlungs statt ist die Abgabe einer Erbantrittserklärung nur bei Fortsetzung des Verfahrens aufgrund des Bekanntwerdens weiterer Vermögenswerte (§ 183 AußStrG) zulässig.« Einordnung: in `erbantrittNachUeberlassung`.
* § 154, OGH **RS0130449** (`ECLI:AT:OGH0002:2015:RS0130449`, 8Ob71/15x; 2015-07-30): »Der rechtskräftige Überlassungsbeschluss verschafft noch nicht unmittelbar Eigentum an den überlassenen Sachen. Vielmehr bedarf es für den Eigentumserwerb noch der Übergabe der Sachen. Bei unbeweglichen Sachen ist dafür die Einverleibung im Grundbuch erforderlich. Der rechtskräftige Überlassungsbeschluss stellt damit (nur) eine taugliche öffentliche Titelurkunde für die Verbücherung im Sinn des § 33 Abs 1 lit d GBG dar.« Einordnung: Eigentumserwerb erst mit Übergabe; nicht modelliert.
* § 154, OGH **RS0121032** (`ECLI:AT:OGH0002:2006:RS0121032`, 6Ob108/06k; 2006-05-24): »Die Einleitung eines Verfahrens zur kridamäßigen Verteilung des Nachlassvermögens gemäß „§154 AußStrG2005" bzw §73 AußStrG 1854 führt zu keiner im Konkursverfahren vorgesehenen Prozesssperre (§§ 6, 7 KO). Für eine analoge Anwendung der §§ 6, 7 KO fehlt jede Grundlage.« Einordnung: keine Prozesssperre; nicht modelliert.
* § 154, OGH **RS0121033** (`ECLI:AT:OGH0002:2006:RS0121033`, 6Ob108/06k; 2006-05-24): »Die Unzulänglichkeit der Verlassenschaft führt nicht zu einer Beschränkung ihrer Haftung. Im Titelverfahren ist die Verlassenschaft vielmehr zur Zahlung der geschuldeten Forderung in voller Höhe zu verurteilen.« Einordnung: Haftung im Titelverfahren; nicht modelliert.
* § 154, OGH **RS0007636** (`ECLI:AT:OGH0002:1975:RS0007636`, 1Ob290/75; 2012-10-11): »Als Masseforderungen kommen, zumal der Begriff dem Außerstreitgesetz fremd ist, bei sinngemäßer Anwendung des § 46 KO nur die dort aufgezählten Forderungen in Betracht.« Einordnung: Masseforderungen im früheren § 73 AußStrG; die heutige Z 1 verweist auf §§ 46 und 47 IO.
* § 155, LG Salzburg **RSA0000041** (`ECLI:AT:LG00569:2006:RSA0000041`, 21R394/06x; 2006-10-18): »Die in § 155 Abs 1 AußStrG angeordnete Verständigung der aktenkundigen Gläubiger und jener aktenkundigen Personen, die als Erben oder Noterben in Frage kommen, obliegt alleine dem Gerichtskommissär und kann nicht wirksam durch andere Verfahrensbeteiligte, etwa den Erbenmachthaber, vorgenommen werden.« Einordnung: Verständigung nur durch den Gerichtskommissär; wer verständigt, ist nicht modelliert.

Nicht übernommen: die übrigen Treffer zu § 154 betreffen den früheren § 73 AußStrG (Überlassung an Zahlungs statt alten Rechts), Gebühren, Urheberrechte, Versicherungsbezug, die Kridamäßige Verteilung und Fragen außerhalb der Voraussetzungen.

## Befunde

* § 154 Abs 2 Z 1 verweist auf die Rangordnung der §§ 46 und 47 IO. § 47 Abs 2 IO (in Verbindung mit § 46 IO) ordnet sechs Gruppen; innerhalb einer Gruppe wird nach Verhältnis befriedigt. Die Aufteilung innerhalb einer Gruppe auf mehrere Gläubiger ist nicht modelliert: Jede Gruppe ist ein Betrag.

## Annahmen

* § 205 AußStrG (`AussStrG.Geltung.anwendbar205`) prüfen die Funktionen nicht; die Datumsgrenzen setzen voraus, dass er erfüllt ist.
* Zwischen dem 1. Juli 2018 und dem 22. Mai 2019 nannte Z 2 den gerichtlichen Erwachsenenvertreter; in diesem Zeitraum ist als Betrag des Vertreters nur dessen Betrag einzugeben.
* Die Beträge der Massekosten, die zuerkannten Beträge des Vertreters und die Forderungen samt Beleg sind Eingaben.
* Bei Z 3 wird abgerundet; der Rest bleibt unverteilt (Annahme).
* Überschuldung heißt: die Schulden übersteigen die Aktiven.

## Nicht modelliert

* Die Aufteilung innerhalb einer Gruppe des § 47 Abs 2 IO auf mehrere Gläubiger (verhältnismäßige Befriedigung).
* Die Anfechtung, der Eigentumserwerb und der Vollzug der Überlassung.
* Das Verfahren der Aufforderung nach § 174 (Gläubigerkonvokation).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 154, 155 AußStrG, OGH RS0131901, RS0135437 (Überlassung an Zahlungs statt) | `ausstr_verteilung_hoechstens_masse`, `ausstr_ueberlassung154`

namespace AustrianLawLean.AussStrG.ZahlungsStatt

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)

/-! ## Voraussetzungen (§ 154 Abs 1) -/

/-- Ist die Verlassenschaft überschuldet? Die Schulden übersteigen die Aktiven; bei Gleichstand nicht. -/
def ueberschuldet (aktivenCent passivenCent : Nat) : Bool := decide (aktivenCent < passivenCent)

/-- **§ 154 Abs 1:** Hat das Verlassenschaftsgericht die Aktiven den Gläubigern an Zahlungs statt zu überlassen? Nur auf Antrag (RS0131901) und bei Überschuldung, wenn weder eine unbedingte Erbantrittserklärung
    noch ein Antrag auf Überlassung als erblos vorliegt, kein Verlassenschaftsinsolvenzverfahren eröffnet wurde und österreichisches Erbrecht anzuwenden ist (seit dem 17. August 2015). Fehlt eine
    Voraussetzung, ist die Überlassung ausgeschlossen. Ohne Ergebnis vor 2005.
    * @key 20003047/p154/abs1 -/
def ueberlassung154 (todestag : Datum) (antrag : Bool) (aktivenCent passivenCent : Nat) (unbedingteErklaerung antragErblos oesterreichischesRecht insolvenzverfahrenEroeffnet : Bool) : Option Ausgang :=
  if todestag.lt Geltung.inkrafttreten then none
  else
    let rechtOk := if Geltung.stand 154 1 todestag = .geltendeFassung then oesterreichischesRecht else true
    some (if antrag && ueberschuldet aktivenCent passivenCent && !unbedingteErklaerung && !antragErblos && rechtOk && !insolvenzverfahrenEroeffnet then .besteht
      else .ausgeschlossen)

/-- **§ 154 nach OGH RS0135437:** Ist nach der Überlassung an Zahlungs statt noch eine Erbantrittserklärung zulässig? Nur, wenn das Verfahren fortgesetzt wird, weil weitere Vermögenswerte bekannt werden (§ 183). -/
def erbantrittNachUeberlassung (verfahrenFortgesetztWegenWeiteremVermoegen : Bool) : Ausgang :=
  if verfahrenFortgesetztWegenWeiteremVermoegen then .besteht else .ausgeschlossen

/-! ## Verteilung (§ 154 Abs 2) -/

/-- Die Gruppen des § 47 Abs 2 IO (Masseforderungen bei Massearmut): zuerst Z 1, dann Z 2 … Z 6. -/
structure Massekosten where
  /-- Z 1: die unter § 46 Z 1 fallenden, vom Verwalter vorschussweise bestrittenen Barauslagen. -/
  auslagen : Nat
  /-- Z 2: die übrigen Kosten des Verfahrens nach § 46 Z 1. -/
  uebrigeKosten : Nat
  /-- Z 3: der von Dritten erlegte Kostenvorschuss, soweit er zur Deckung der Verfahrenskosten benötigt wurde. -/
  vorschuesse : Nat
  /-- Z 4: Forderungen der Arbeitnehmer auf laufendes Entgelt, soweit sie nicht nach dem IESG gesichert sind. -/
  arbeitnehmer : Nat
  /-- Z 5: Beendigungsansprüche der Arbeitnehmer, soweit sie nicht nach dem IESG gesichert sind. -/
  beendigungsansprueche : Nat
  /-- Z 6: die übrigen Masseforderungen (§ 46 IO, etwa die Kosten einer einfachen Bestattung). -/
  uebrige : Nat
  deriving DecidableEq, Repr

/-- Die Beträge in der Rangfolge. -/
def Massekosten.rangfolge (m : Massekosten) : List Nat := [m.auslagen, m.uebrigeKosten, m.vorschuesse, m.arbeitnehmer, m.beendigungsansprueche, m.uebrige]

/-- Bezahlt die Beträge der Reihe nach aus `masse`; reicht es in einer Gruppe nicht, erhält sie den Rest. Ergebnis: Zahlungen je Gruppe und was übrig bleibt. -/
def nacheinander : Nat → List Nat → List Nat × Nat
  | masse, [] => ([], masse)
  | masse, b :: bs =>
    let r := nacheinander (masse - min masse b) bs
    (min masse b :: r.1, r.2)

/-- Eine Forderung eines Gläubigers. -/
structure Forderung where
  cent : Nat
  /-- Unbestritten oder durch unbedenkliche Urkunden bescheinigt. -/
  belegt : Bool
  deriving DecidableEq, Repr

/-- Ergebnis der Verteilung in der Reihenfolge des § 154 Abs 2. -/
structure Verteilung where
  /-- Z 1, je Gruppe des § 47 Abs 2 IO. -/
  massekosten : List Nat
  /-- Z 2. -/
  vertreter : Nat
  /-- Z 3, je belegter Forderung. -/
  glaeubiger : List Nat
  deriving DecidableEq, Repr

/-- Ab wann Z 2 die beschlussmäßig zuerkannten Beträge nennt (§ 207m Abs 1). -/
def fassungAbVertreter154 : Datum := ⟨2018, 7, 1⟩

/-- Die Rechnung des § 154 Abs 2 in der Fassung seit dem 1. Juli 2018. -/
def verteileNeu (masse : Nat) (kosten : Massekosten) (vertreter : Nat) (forderungen : List Forderung) : Verteilung :=
  let r := nacheinander masse kosten.rangfolge
  let v := min r.2 vertreter
  let rest := r.2 - v
  let belegt := (forderungen.filter (·.belegt)).map (·.cent)
  let summe := belegt.sum
  { massekosten := r.1
    vertreter := v
    glaeubiger := if summe ≤ rest then belegt else ABGB.TestamentVermaechtnis.anteile rest summe belegt }

/-- **§ 154 Abs 2:** Die Aktiven werden in drei Rängen verteilt: Z 1 die in §§ 46 und 47 IO bezeichneten Forderungen in der dort bestimmten Rangordnung, Z 2 der gesetzliche Vertreter des Verstorbenen mit den ihm beschlussmäßig
    zuerkannten Beträgen, Z 3 alle anderen Gläubiger nach dem Verhältnis, soweit die Forderungen unbestritten oder bescheinigt sind. Gerundet wird bei Z 3 nach unten
    (Annahme), sodass nie mehr als die Masse verteilt wird. `tag`: Tag der Verteilung (Entscheidung im anhängigen Verfahren), nicht der Tag, an dem das Verfahren begann; § 207m Abs 1: „auf Verfahren anzuwenden, die nach dem 30. Juni 2018 anhängig sind oder anhängig werden“. Ohne Ergebnis für Verteilungen vor dem 1. Juli 2018 (davor lautete Z 2 auf den Sachwalter und die
    Beträge für das letzte Jahr, nicht modelliert).
    * @key 20003047/p154/abs2/satz1
    * @key 20003047/p154/abs2/z1
    * @key 20003047/p154/abs2/z2
    * @key 20003047/p154/abs2/z3 -/
def verteile (tag : Datum) (masse : Nat) (kosten : Massekosten) (vertreter : Nat) (forderungen : List Forderung) : Option Verteilung :=
  Geltung.nurAb fassungAbVertreter154 tag (verteileNeu masse kosten vertreter forderungen)

/-- Alles, was verteilt wird. -/
def Verteilung.gesamt (v : Verteilung) : Nat := v.massekosten.sum + v.vertreter + v.glaeubiger.sum

/-! ## Verfahren bei Überschuldung (§ 155) -/

/-- Was § 155 Abs 1 und 2 verlangt. -/
structure Verstaendigung where
  /-- Abs 1: Die aktenkundigen Gläubiger und in Frage kommenden Erben sind zu verständigen. -/
  verstaendigen : Ausgang
  /-- Abs 2: Die Verlassenschaftsgläubiger sind aufzufordern (§ 174). -/
  auffordern : Ausgang
  deriving DecidableEq, Repr

/-- **§ 155 Abs 1 und 2:** Vor der Überlassung: Übersteigen die Aktiven voraussichtlich 5 000 Euro, sind die aktenkundigen Gläubiger und die als Erben oder Pflichtteilsberechtigte in Frage kommenden Personen
    zu verständigen und zur Äußerung zuzulassen, soweit ihr Aufenthalt bekannt ist; über 25 000 Euro sind die Verlassenschaftsgläubiger aufzufordern (§ 174). Die Grenzen gelten für Verfahren, die nach dem
    31. Dezember 2016 anhängig wurden; davor 4 000 und 20 000 Euro. Unter der Grenze sagt § 155 nichts.
    * @key 20003047/p155/abs1
    * @key 20003047/p155/abs2 -/
def verstaendigung155 (anhaengig : Datum) (ueberlassungBeantragt : Bool) (aktivenCent : Nat) (aufenthaltBekannt : Bool) : Option Verstaendigung :=
  if anhaengig.lt Geltung.inkrafttreten then none
  else
    let neu := Geltung.stand 155 1 anhaengig = .geltendeFassung
    let g1 := if neu then 500000 else 400000
    let g2 := if neu then 2500000 else 2000000
    some
      { verstaendigen := if ueberlassungBeantragt && aufenthaltBekannt && decide (g1 < aktivenCent) then .besteht else .nichtGeregelt
        auffordern := if ueberlassungBeantragt && decide (g2 < aktivenCent) then .besteht else .nichtGeregelt }

/-- Der Inhalt des Überlassungsbeschlusses (§ 155 Abs 3). -/
structure BeschlussInhalt where
  /-- Z 1: die Gegenstände, die übergeben werden. -/
  gegenstaende : Bool
  /-- Z 2: Name und Anschrift der Personen, denen sie überlassen werden. -/
  personen : Bool
  /-- Z 3: welche Forderungen dadurch berichtigt werden sollen. -/
  forderungen : Bool
  /-- Z 4: allenfalls zur bücherlichen Durchführung erforderliche sonstige Angaben. -/
  buchangaben : Bool
  deriving DecidableEq, Repr

/-- **§ 155 Abs 3:** Ist der Beschluss vollständig? Die Angaben zur bücherlichen Durchführung braucht es nur, soweit sie erforderlich sind.
    * @key 20003047/p155/abs3 -/
def beschlussVollstaendig (b : BeschlussInhalt) (buchangabenErforderlich : Bool) : Bool :=
  b.gegenstaende && b.personen && b.forderungen && (!buchangabenErforderlich || b.buchangaben)

/-! ## Sätze -/

/-- **§ 154 Abs 1:** alle Voraussetzungen; bei Gleichstand keine Überschuldung; österreichisches Erbrecht erst ab 17. August 2015 erforderlich. -/
theorem ausstr_ueberlassung154 :
    ueberlassung154 ⟨2026, 1, 1⟩ true 100 101 false false true false = some .besteht ∧ ueberlassung154 ⟨2026, 1, 1⟩ true 100 100 false false true false = some .ausgeschlossen ∧
    ueberlassung154 ⟨2026, 1, 1⟩ false 100 101 false false true false = some .ausgeschlossen ∧ ueberlassung154 ⟨2026, 1, 1⟩ true 100 101 true false true false = some .ausgeschlossen ∧
    ueberlassung154 ⟨2026, 1, 1⟩ true 100 101 false true true false = some .ausgeschlossen ∧ ueberlassung154 ⟨2026, 1, 1⟩ true 100 101 false false false false = some .ausgeschlossen ∧
    ueberlassung154 ⟨2026, 1, 1⟩ true 100 101 false false true true = some .ausgeschlossen ∧
    ueberlassung154 ⟨2015, 8, 16⟩ true 100 101 false false false false = some .besteht ∧ ueberlassung154 ⟨2015, 8, 17⟩ true 100 101 false false false false = some .ausgeschlossen ∧
    ueberlassung154 ⟨2004, 12, 31⟩ true 100 101 false false true false = none := by decide

/-- **§ 154 nach RS0135437:** Nach der Überlassung nur bei Fortsetzung wegen weiterer Vermögenswerte. -/
theorem ausstr_erbantritt_nach_ueberlassung :
    erbantrittNachUeberlassung true = .besteht ∧ erbantrittNachUeberlassung false = .ausgeschlossen := by decide

/-- **§ 154 Abs 2:** Die höheren Ränge gehen vor, gleichrangige Gläubiger nach dem Verhältnis, unbelegte bekommen nichts. -/
theorem ausstr_verteilung_beispiel :
    verteile ⟨2018, 7, 1⟩ 1000 ⟨100, 200, 0, 0, 0, 200⟩ 100 [⟨300, true⟩, ⟨500, false⟩, ⟨900, true⟩] =
      some ⟨[100, 200, 0, 0, 0, 200], 100, [100, 300]⟩ ∧
    verteile ⟨2018, 6, 30⟩ 1000 ⟨100, 200, 0, 0, 0, 200⟩ 100 [⟨300, true⟩] = none ∧
    verteileNeu 250 ⟨100, 200, 50, 0, 0, 200⟩ 100 [⟨300, true⟩] = ⟨[100, 150, 0, 0, 0, 0], 0, [0]⟩ ∧
    verteileNeu 2000 ⟨0, 0, 0, 0, 0, 0⟩ 100 [⟨300, true⟩, ⟨200, true⟩] = ⟨[0, 0, 0, 0, 0, 0], 100, [300, 200]⟩ ∧
    verteileNeu 1000 ⟨0, 0, 0, 0, 0, 0⟩ 0 [⟨1000, true⟩, ⟨1, true⟩, ⟨1, true⟩] = ⟨[0, 0, 0, 0, 0, 0], 0, [998, 0, 0]⟩ ∧
    (verteileNeu 1000 ⟨100, 200, 0, 0, 0, 200⟩ 100 [⟨300, true⟩, ⟨500, false⟩, ⟨900, true⟩]).gesamt = 1000 := by decide

theorem ausstr_nacheinander_erhaelt_masse (m : Nat) (bs : List Nat) : (nacheinander m bs).1.sum + (nacheinander m bs).2 = m := by
  induction bs generalizing m with
  | nil => simp [nacheinander]
  | cons b bs ih =>
    simp only [nacheinander, List.sum_cons]
    have := ih (m - min m b)
    omega

/-- **§ 154 Abs 2:** Es wird nie mehr verteilt als die Aktiven. -/
theorem ausstr_verteilung_hoechstens_masse (masse : Nat) (kosten : Massekosten) (vertreter : Nat) (fs : List Forderung) :
    (verteileNeu masse kosten vertreter fs).gesamt ≤ masse := by
  have h1 := ausstr_nacheinander_erhaelt_masse masse kosten.rangfolge
  unfold verteileNeu Verteilung.gesamt
  dsimp only
  split
  · omega
  · next h =>
    have h2 := ABGB.TestamentVermaechtnis.beitraege_summe_hoechstens_leistung
      ((nacheinander masse kosten.rangfolge).2 - min (nacheinander masse kosten.rangfolge).2 vertreter)
      ((fs.filter (·.belegt)).map (·.cent)).sum ((fs.filter (·.belegt)).map (·.cent)) (by omega) (Nat.le_refl _)
    omega

/-- **§ 155:** Schwellen 5 000 € und 25 000 € ab 2017, davor 4 000 € und 20 000 €; der Antrag ist Voraussetzung, der unbekannte Aufenthalt nimmt nur die Verständigung weg. -/
theorem ausstr_verstaendigung155 :
    verstaendigung155 ⟨2017, 1, 1⟩ true 500000 true = some ⟨.nichtGeregelt, .nichtGeregelt⟩ ∧ verstaendigung155 ⟨2017, 1, 1⟩ true 500001 true = some ⟨.besteht, .nichtGeregelt⟩ ∧
    verstaendigung155 ⟨2017, 1, 1⟩ true 2500000 true = some ⟨.besteht, .nichtGeregelt⟩ ∧ verstaendigung155 ⟨2017, 1, 1⟩ true 2500001 true = some ⟨.besteht, .besteht⟩ ∧
    verstaendigung155 ⟨2017, 1, 1⟩ true 2500001 false = some ⟨.nichtGeregelt, .besteht⟩ ∧
    verstaendigung155 ⟨2016, 12, 31⟩ true 400001 true = some ⟨.besteht, .nichtGeregelt⟩ ∧ verstaendigung155 ⟨2016, 12, 31⟩ true 400000 true = some ⟨.nichtGeregelt, .nichtGeregelt⟩ ∧
    verstaendigung155 ⟨2016, 12, 31⟩ true 2000001 true = some ⟨.besteht, .besteht⟩ ∧ verstaendigung155 ⟨2016, 12, 31⟩ true 2000000 true = some ⟨.besteht, .nichtGeregelt⟩ ∧
    verstaendigung155 ⟨2026, 1, 1⟩ false 9000000 true = some ⟨.nichtGeregelt, .nichtGeregelt⟩ ∧ verstaendigung155 ⟨2004, 12, 31⟩ true 900000 true = none := by decide

/-- **§ 155 Abs 3:** Z 1 bis 3 immer, Z 4 nur wenn erforderlich. -/
theorem ausstr_beschluss_inhalt :
    beschlussVollstaendig ⟨true, true, true, false⟩ false = true ∧ beschlussVollstaendig ⟨true, true, true, false⟩ true = false ∧
    beschlussVollstaendig ⟨true, true, true, true⟩ true = true ∧ beschlussVollstaendig ⟨false, true, true, true⟩ false = false ∧
    beschlussVollstaendig ⟨true, false, true, true⟩ false = false ∧ beschlussVollstaendig ⟨true, true, false, true⟩ false = false := by decide

end AustrianLawLean.AussStrG.ZahlungsStatt
