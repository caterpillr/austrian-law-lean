import AustrianLawLean.IO.Abschoepfung
import AustrianLawLean.IO.Forderungsanmeldung
import AustrianLawLean.IO.SanierungsplanVerzug
import AustrianLawLean.IO.SanierungsplanWirkung

/-!
# Zahlungsplan: vergessene Forderungen und ein neuer Plan (§§ 197, 198 IO)

Fassung: RIS, Insolvenzordnung (Gesetzesnummer `10001736`), geltende Fassung am 24. Dezember 2026, CC BY 4.0. § 197 (`NOR40236982`), § 198 (`NOR40236983`).

Benachbarte Bestimmungen, hier nur als Eingabe oder Rechengröße: Anmeldung vor der Abstimmung in `IO.Forderungsanmeldung` (`vorAbstimmung`), voller Betrag bei Alleinverschulden des Schuldners (§ 156 Abs 4) in `IO.SanierungsplanWirkung` (`vollerBetrag`), Verzug nach Mahnung (§ 156a) in `IO.SanierungsplanVerzug` (`verzug`), Einkommenslage (§ 194 Abs 1) in `IO.Schuldenregulierung` (`einkommensMonate`), Dauer der Abtretung (§ 199 Abs 2) in `IO.Abschoepfung` (`Plan.laufzeitJahre`).

* **§ 197 Abs 1:** Wer seine Forderung „bei Abstimmung über den Zahlungsplan nicht angemeldet“ hat, bekommt die Quote nur, wenn er „nicht von der Eröffnung des Insolvenzverfahrens verständigt“ wurde, „nur für die Restlaufzeit“, „mindestens aber bis zum Ablauf von drei Jahren ab der Annahme“, und nur, soweit sie „der Einkommens- und Vermögenslage des Schuldners entspricht“. „§ 156 Abs. 4 bleibt unberührt.“
* **§ 197 Abs 2:** Darüber entscheidet das Insolvenzgericht „auf Antrag vorläufig“.
* **§ 197 Abs 3:** Exekution gibt es „nur so weit“, „als ein Beschluss nach Abs. 2 ergangen ist“. Eine trotzdem bewilligte Exekution ist „von Amts wegen oder auf Antrag“ einzustellen.
* **§ 198 Abs 1:** Verschlechtert sich die Lage des Schuldners „ohne dessen Verschulden“, kann er „binnen 14 Tagen nach Mahnung durch den Gläubiger“ eine neue Abstimmung und ein Abschöpfungsverfahren beantragen. Die Zeit, „während derer Zahlungen geleistet wurden“, zählt zur Hälfte.
* **§ 198 Abs 2:** Die Forderungen „leben erst“ auf, wenn der neue Plan nicht bestätigt „und“ der Antrag auf das Abschöpfungsverfahren abgewiesen wird.

## Rechtsprechung

Abfrage am 24. Dezember 2026 nach Norm (Justiz), IO/KO: § 197 5/19, § 198 1/5; VwGH IO/KO: § 197 3/2, § 198 0/0; VfGH je 0. Dazu Suche in den Entscheidungstexten. Das Gesetz hieß bis 30. Juni 2010 Konkursordnung (KO); Rechtssätze zur KO sind so gekennzeichnet. Im Volltext gelesen: 8 Ob 146/09t, 3 Ob 215/11f, 3 Ob 189/14m, 8 Ob 50/19i, 17 Ob 5/21s, 8 Ob 53/21h, 8 Ob 67/22v, 3 Ob 104/24a, OLG Wien 11 R 103/25k, 6 R 338/25g, OLG Innsbruck 25 Rs 35/26x.

* **OLG Wien 6 R 338/25g** (2025): Verständigt ist, wer vom Gericht »individuelle« Nachricht hatte. Dort fehlte auch jede andere Kenntnis; ob sie geschadet hätte, war nicht zu entscheiden. **OLG Innsbruck 25 Rs 35/26x** (2026): Dass er nicht verständigt wurde, muss der Gläubiger behaupten.
* **OGH 8 Ob 45/08p, RS0123466** (zur KO, 2008): Eine verspätete Anmeldung, die noch vor der Abstimmung einlangt, genügt.
* **OGH RS0115517** (zur KO, 2001), **RS0123467** (zur KO, 2008): Dem Schuldner bleibt das Existenzminimum. Das Gericht kann weniger als die Quote festsetzen, nie mehr.
* **OGH 17 Ob 5/21s, RS0133624** (2021): Im Prozess muss der Schuldner einwenden und beweisen, dass er die Quote nicht zahlen kann.
* **OGH 3 Ob 104/24a** (2024), **OLG Wien 11 R 103/25k** (2025): Den vollen Betrag bekommt nur, wer behauptet und beweist, dass allein der Schuldner schuld ist. Dass dieser ihn nicht selbst verständigt hat, genügt nicht; das ist Aufgabe des Gerichts.
* **OGH 8 Ob 117/06y, RS0121654, RS0121657** (zur KO, 2006): Klagt der Gläubiger erst nach der Aufhebung, wird die Lage des Schuldners im Prozess geprüft; ein Beschluss nach Abs 2 ist dann nicht nötig. Bei Bescheiden der Behörden schon. **3 Ob 215/11f, RS0127555** (zur KO, 2011): Das gilt auch für einen Rückstandsausweis, der erst nach der Aufhebung entstanden ist.
* **OGH RS0123468** (zur KO, 2008): Den Antrag nach Abs 2 können Gläubiger und Schuldner stellen, auch nach der Aufhebung. **8 Ob 146/09t, RS0126236** (zur KO, 2010): Ist die Zahlungsfrist schon vorbei, wird kein neuer, längerer Plan unterstellt; es zählt, was der Schuldner im »Zeitpunkt der Entscheidung« aufbringen kann. **8 Ob 53/21h, RS0133695** (2021): Unanfechtbar ist nur ein Beschluss, der über die Einkommenslage entscheidet.
* **OGH 3 Ob 189/14m, RS0130058, RS0130060** (2015): Auch wer behauptet, die ganze Forderung sei wieder aufgelebt, braucht den Beschluss. Ohne ihn geht es nur mit einem schlüssigen Vorbringen zu § 156 Abs 4.
* **OGH RS0118047** (zur KO, 2003): Verglichen wird mit der Lage bei der Annahme des Plans. »Bedacht genommen« ist, wenn der Plan für diesen Fall eine niedrigere Quote vorsieht.
* **OGH 8 Ob 92/03t, RS0117905** (zur KO, 2003): Der Antrag muss binnen 14 Tagen nach der Mahnung kommen; erst wenn beides scheitert, leben die Forderungen auf. **8 Ob 50/19i, RS0132741** (2019, zur Übergangsregel des § 281): Ist eine Forderung schon aufgelebt, ist es zu spät. Nebenbei gesagt: Der Schuldner darf den Antrag auch vor einer Mahnung stellen, wenn er absieht, dass er nicht zahlen kann, und nach dem Scheitern ein neues Insolvenzverfahren beantragen; so auch LG Klagenfurt RKL0000042 (zur KO, 2008).
* **OGH RS0115292** (zur KO, 2001): Hat das Gericht eine rechtzeitige Anmeldung falsch abgelegt, ist sie »analog § 198 KO zu berücksichtigen«.
* **OGH 8 Ob 67/22v** (2022): Die Zeit des Zahlungsplans verkürzt nicht zusätzlich die Übergangsfrist des § 280.

**Materialien** (Auslegungshilfe): ErläutRV 950 BlgNR XXVII. GP: ‚Die öffentliche Bekanntmachung alleine ist keine ausreichende Verständigung.‘ Die drei Jahre sind für Pläne mit einer Einmalzahlung gedacht. Bei der Anrechnung sind Zahlungen an Absonderungsgläubiger ‚nicht erfasst‘. ErläutRV 1218 BlgNR XVIII. GP: Der Antrag nach § 198 ist auch schon vor einer Mahnung möglich.

## Befunde

* **Verständigt und nicht angemeldet: nichts** (`io_vergessen_anspruch`). Die Bekanntmachung in der Insolvenzdatei allein nimmt den Anspruch noch nicht.
* **Drei Jahre mindestens** (`io_vergessen_zeit`): Auch wenn der Plan schon nach einem Monat erfüllt ist, kann sich noch jemand melden.
* **Wer nichts einwendet, zahlt die volle Quote** (`io_vergessen_betrag`).
* **Keine Exekution ohne Beschluss** (`io_vergessen_exekution`): mit Ausnahmen, vor allem für neue Urteile.
* **14 Tage ab der ersten Mahnung, solange die Rate offen ist** (`io_neuer_plan_frist`): Der Schuldner sollte nicht warten; er darf den Antrag schon vorher stellen.
* **Bezahlte Zeit zählt halb** (`io_neuer_plan_anrechnung`).
* **Erst wenn beides scheitert** (`io_neuer_plan_aufleben`), leben die alten Schulden wieder auf.

## Auslegung

* **Restlaufzeit:** Für welchen Tag sie zu bestimmen ist, sagt § 197 Abs 1 nicht. Das Modell nimmt den Tag, an dem der Gläubiger die Quote verlangt, und den der Entscheidung; liegt das Ende dazwischen, ist es `offen`. Ob schon vergangene Raten noch zu zahlen sind, ist nach dem Wortlaut („nur für die Restlaufzeit“) zu verneinen; das Modell rechnet nur mit der Quote, die auf die restliche Zeit entfällt.
* **Andere Kenntnis:** Erfährt der Gläubiger vom Verfahren nicht durch das Gericht, sondern sonst, ist die Antwort `offen`.
* **Was der Schuldner übrig hat:** das pfändbare Einkommen der restlichen Zeit, vermindert um die Raten an die anderen Gläubiger.
* **Mehrere Mahnungen:** Die erste, deren Rate noch offen ist, zählt (8 Ob 50/19i). Ist die Rate rechtzeitig nachgezahlt, steht die Mahnung einem späteren Antrag nicht im Weg: Die 14 Tage sollen verhindern, dass die Forderung auflebt, und dazu kann es dann nicht mehr kommen. Ist sie schon aufgelebt, ist es zu spät. Fällt der 14. Tag auf einen freien Tag, endet die Frist am nächsten Werktag, weil es eine Frist für einen Antrag bei Gericht ist (§ 126 ZPO mit § 252 IO).
* **Nur eines beantragt:** § 198 Abs 1 sieht den neuen Plan und das Abschöpfungsverfahren zusammen vor, Abs 2 verlangt, dass beides scheitert. Hat der Schuldner nur eines beantragt und scheitert es, ist nicht entschieden, ob die Forderungen aufleben, also `offen`.
* **Monate mit Zahlungen:** Bei Jahres- oder Quartalsraten zählt die ganze Zeit, für die gezahlt wurde; das muss der Aufrufer umrechnen.

## Spannungen

### 14 Tage nach der Mahnung, aber auch vorher
**Art:** Ergänzung

**Wortlaut:** § 198 Abs 1 (`NOR40236983`): „binnen 14 Tagen nach Mahnung durch den Gläubiger“.

**Rechtsprechung:** OGH 8 Ob 50/19i, nebenbei: »Allerdings ist eine frühere Antragstellung – bereits vor der Mahnung eines Gläubigers – zulässig, wenn für den Schuldner absehbar ist, dass er fällige Zahlungsplanraten nicht werde erfüllen können«.

**Modell:** `neuerAntrag` lässt den Antrag vor jeder Mahnung zu (`io_neuer_plan_frist`).

### Neuer Titel ohne Beschluss
**Art:** Einschränkung

**Wortlaut:** § 197 Abs 3 (`NOR40236982`): „nur so weit stattfinden, als ein Beschluss nach Abs. 2 ergangen ist“.

**Rechtsprechung:** OGH RS0121654 (zur KO): »§ 197 Abs 3 KO bezieht sich nicht auf den Fall, dass der Gläubiger erst nach Konkursaufhebung einen Exekutionstitel erwirkt«. RS0121657 nimmt davon Titel aus, bei denen die Einkommenslage nicht geprüft wird, etwa solche der Abgabenbehörden.

**Modell:** `exekution` verlangt den Beschluss bei neuen gerichtlichen Titeln nicht, bei Bescheiden schon (`io_vergessen_exekution`).

## Zeitlicher Bereich

* § 197: Kam der Antrag auf Annahme des Plans nach dem 16. Juli 2021 an, gilt die neue Fassung (§ 283 Abs 4, `NOR40237003`). Davor schadete eine Verständigung nicht, und drei Jahre gab es nicht (`NOR40118017`); `anspruch` kennt den Stichtag (so auch 3 Ob 104/24a).
* § 198: Kam der Antrag auf neuerliche Abstimmung nach dem 16. Juli 2021 an, zählen nur Zeiten mit Zahlungen (§ 283 Abs 5). Davor zählte die ganze abgelaufene Frist (`NOR12037279`, `NOR40195866`, `NOR40218030`); `anrechnung` kennt den Stichtag.

## Nicht modelliert

* Verfahren nach § 156b (Erlag, Nachzahlung), siehe `IO.SanierungsplanVerzug`; Klagen gegen den vorläufigen Beschluss (RS0121656); Umstieg nach § 281 für Pläne, die am 1. November 2017 liefen, siehe `IO.InsolvenzUebergang`.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 197, 198 IO (nicht angemeldete Forderungen, Exekution, Änderung des Zahlungsplans), OGH 17 Ob 5/21s, 3 Ob 104/24a, 3 Ob 189/14m, 3 Ob 215/11f, 8 Ob 50/19i, OLG Wien 6 R 338/25g | `io_vergessen_anspruch`, `io_vergessen_altes_recht`, `io_vergessen_zeit`, `io_vergessen_betrag`, `io_vergessen_beschluss`, `io_vergessen_exekution`, `io_neuer_plan_voraussetzungen`, `io_neuer_plan_frist`, `io_neuer_plan_anrechnung`, `io_neuer_plan_aufleben`

namespace AustrianLawLean.IO.ZahlungsplanAenderung

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Fristende (argKalender)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.IO.Forderungsanmeldung (vorAbstimmung)
open AustrianLawLean.IO.SanierungsplanWirkung (vollerBetrag)
open AustrianLawLean.IO.Schuldenregulierung (einkommensMonate)
open AustrianLawLean.ZPO.Bevollmaechtigte34 (tagesfristEnde)
open AustrianLawLean.ZPO.FristenFestsetzung (befugnis)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)

/-! ## Vergessene Forderungen (§ 197 Abs 1) -/

/-- Woher der Gläubiger von der Eröffnung wusste. -/
inductive Kenntnis where
  /-- Das Gericht hat ihn einzeln verständigt. -/
  | verstaendigt
  /-- Er hat es anders erfahren, etwa vom Schuldner. -/
  | anderswoher
  /-- Er wusste nichts. Dass die Eröffnung in der Insolvenzdatei stand, ändert daran nichts. -/
  | keine
  deriving DecidableEq, Repr

/-- Was einem Gläubiger nach dem Zahlungsplan zusteht. -/
inductive Anspruch where
  /-- Die ganze Forderung. -/
  | voll
  /-- Die Quote wie allen anderen. -/
  | quote
  /-- Die Quote, soweit der Schuldner sie nach seinem Einkommen und Vermögen zahlen kann. -/
  | quoteNachEinkommen
  /-- Nichts. -/
  | nichts
  /-- Nicht geklärt. -/
  | offen
  deriving DecidableEq, Repr

/-- Ein Plan und die Zeit, in der sich ein Gläubiger meldet. -/
structure Plan where
  /-- Tag, an dem der Antrag auf Annahme bei Gericht eingelangt ist. -/
  antrag : Datum
  /-- Tag der Abstimmung, bei der er angenommen wurde. -/
  annahme : Datum
  /-- Letzter Tag seiner Laufzeit. -/
  ende : Datum
  deriving DecidableEq, Repr

/-- § 283 Abs 4: Gilt § 197 in der neuen Fassung? -/
def Plan.neuesRecht (p : Plan) : Bool := Datum.lt ⟨2021, 7, 16⟩ p.antrag

/-- § 197 Abs 1: Ist noch Zeit? Es genügt, wenn Verlangen und Entscheidung in die Laufzeit oder in die drei Jahre ab der Annahme fallen. -/
def Plan.nochZeit (p : Plan) (verlangt entschieden : Datum) : Wertung :=
  let bis := fun tag => Datum.le tag p.ende || Datum.le tag (p.annahme.plusJahre 3)
  if !p.neuesRecht || bis entschieden then .ja else if bis verlangt then .offen else .nein

/-- § 197 Abs 1 mit OLG Wien 6 R 338/25g und 8 Ob 45/08p: Was steht dem Gläubiger zu? `anmeldung`: Tag, an dem seine Anmeldung bei Gericht eingelangt ist. `schuldner`, `glaeubiger`: Verschulden daran, dass die Forderung im Plan fehlt, siehe `vollerBetrag`. `nochZeit`: siehe `Plan.nochZeit`.
    * @key p197/abs1/satz1
    * @key p197/abs1/satz2 -/
def anspruch (p : Plan) (anmeldung : Option Datum) (k : Kenntnis) (schuldner glaeubiger nochZeit : Wertung) : Anspruch :=
  let angemeldet : Wertung := match anmeldung with
    | none => .nein
    | some tag => vorAbstimmung p.annahme tag
  let frei : Wertung := if !p.neuesRecht then .ja else match k with
    | .verstaendigt => .nein
    | .anderswoher => .offen
    | .keine => .ja
  match angemeldet, vollerBetrag schuldner glaeubiger true with
  | .ja, _ => .quote
  | .offen, _ => .offen
  | .nein, .besteht => .voll
  | .nein, .offen => .offen
  | .nein, _ => match frei.und nochZeit with
    | .ja => .quoteNachEinkommen
    | .nein => .nichts
    | .offen => .offen

/-- Beispiel: Antrag am 4. Jänner 2027, angenommen am 1. Juni 2027, Laufzeit bis 1. Juni 2032. -/
def beispiel : Plan := ⟨⟨2027, 1, 4⟩, ⟨2027, 6, 1⟩, ⟨2032, 6, 1⟩⟩

/-- Wer vom Gericht verständigt wurde und nichts tut, geht leer aus. Nur wenn allein der Schuldner schuld ist, gibt es die ganze Forderung. -/
theorem io_vergessen_anspruch :
    let a := anspruch beispiel
    a none .keine .nein .nein .ja = .quoteNachEinkommen ∧ a none .verstaendigt .nein .ja .ja = .nichts ∧ a none .anderswoher .nein .nein .ja = .offen ∧ a none .keine .nein .nein .nein = .nichts ∧ a none .keine .nein .nein .offen = .offen ∧ a none .keine .ja .nein .nein = .voll ∧ a none .keine .ja .ja .ja = .quoteNachEinkommen ∧ a none .keine .ja .offen .ja = .offen ∧
    a (some ⟨2027, 5, 31⟩) .verstaendigt .nein .ja .ja = .quote ∧ a (some ⟨2027, 6, 1⟩) .keine .nein .nein .ja = .offen ∧ a (some ⟨2027, 6, 2⟩) .keine .nein .nein .ja = .quoteNachEinkommen := by
  decide

/-- Bei einem Antrag auf Annahme bis 16. Juli 2021 schadet die Verständigung nicht, und die drei Jahre spielen keine Rolle. -/
theorem io_vergessen_altes_recht :
    let alt : Plan := ⟨⟨2021, 7, 16⟩, ⟨2021, 9, 1⟩, ⟨2022, 9, 1⟩⟩
    let neu : Plan := ⟨⟨2021, 7, 17⟩, ⟨2021, 9, 1⟩, ⟨2022, 9, 1⟩⟩
    anspruch alt none .verstaendigt .nein .ja .ja = .quoteNachEinkommen ∧ anspruch neu none .verstaendigt .nein .ja .ja = .nichts ∧ alt.nochZeit ⟨2027, 1, 4⟩ ⟨2027, 2, 1⟩ = .ja ∧ neu.nochZeit ⟨2027, 1, 4⟩ ⟨2027, 2, 1⟩ = .nein := by
  decide

/-- Plan über fünf Jahre: Es ist Zeit bis zu seinem Ende. Einmalzahlung am 1. Juli 2027: Es ist trotzdem Zeit bis 1. Juni 2030. -/
theorem io_vergessen_zeit :
    let einmal : Plan := { beispiel with ende := ⟨2027, 7, 1⟩ }
    beispiel.nochZeit ⟨2032, 4, 1⟩ ⟨2032, 6, 1⟩ = .ja ∧ beispiel.nochZeit ⟨2032, 6, 1⟩ ⟨2032, 6, 2⟩ = .offen ∧ beispiel.nochZeit ⟨2032, 6, 2⟩ ⟨2032, 7, 1⟩ = .nein ∧ einmal.nochZeit ⟨2030, 5, 1⟩ ⟨2030, 6, 1⟩ = .ja ∧ einmal.nochZeit ⟨2030, 6, 1⟩ ⟨2030, 6, 2⟩ = .offen ∧ einmal.nochZeit ⟨2030, 6, 2⟩ ⟨2030, 7, 1⟩ = .nein := by
  decide

/-- RS0123467 und 17 Ob 5/21s: Was muss der Schuldner auf die Quote zahlen, in Cent? `quote`: was nach dem Plan auf die restliche Zeit entfällt. `einwand`: was er im Prozess beweist, sein pfändbares Einkommen dieser Zeit und die Raten an die anderen; `none`, wenn er nichts einwendet. -/
def zuZahlenCent (quote : Nat) (einwand : Option (Nat × Nat)) : Nat :=
  match einwand with
  | none => quote
  | some (pfaendbar, raten) => min quote (pfaendbar - raten)

/-- Quote 1.000 Euro. Pfändbar sind 5.000 Euro, 4.600 gehen an die anderen: Es bleiben 400 Euro. Hat er genug, zahlt er die Quote und nicht mehr. -/
theorem io_vergessen_betrag : zuZahlenCent 100000 (some (500000, 460000)) = 40000 ∧ zuZahlenCent 100000 (some (900000, 460000)) = 100000 ∧ zuZahlenCent 100000 (some (300000, 460000)) = 0 ∧ zuZahlenCent 100000 none = 100000 := by
  decide

/-! ## Beschluss und Exekution (§ 197 Abs 2 und 3) -/

/-- Was der Gläubiger gegen den Schuldner in der Hand hat. -/
inductive Titel where
  /-- Nichts Vollstreckbares. -/
  | keiner
  /-- Einen Titel aus der Zeit vor der Eröffnung. -/
  | alt
  /-- Ein Urteil aus einem Prozess nach der Aufhebung; dort konnte der Schuldner seine Lage einwenden. -/
  | neuesUrteil
  /-- Einen Bescheid oder Rückstandsausweis einer Behörde nach der Aufhebung. -/
  | neuerBescheid
  deriving DecidableEq, Repr

/-- Wer den Beschluss beantragt. -/
inductive Antragsteller where
  /-- Der Gläubiger, der nicht angemeldet hat. -/
  | glaeubiger
  /-- Der Schuldner. -/
  | schuldner
  /-- Niemand. -/
  | niemand
  deriving DecidableEq, Repr

/-- § 197 Abs 2 mit RS0123468 und RS0121657: Entscheidet das Insolvenzgericht vorläufig über die Einkommenslage?
    * @key p197/abs2 -/
def vorlaeufig (t : Titel) (a : Antragsteller) : Ausgang :=
  if a = .niemand then .nichtGeregelt else if t = .neuesUrteil then .ausgeschlossen else .besteht

/-- Auch der Schuldner kann das klären lassen. -/
theorem io_vergessen_beschluss : vorlaeufig .alt .glaeubiger = .besteht ∧ vorlaeufig .alt .schuldner = .besteht ∧ vorlaeufig .keiner .glaeubiger = .besteht ∧ vorlaeufig .neuerBescheid .glaeubiger = .besteht ∧ vorlaeufig .neuesUrteil .glaeubiger = .ausgeschlossen ∧ vorlaeufig .alt .niemand = .nichtGeregelt := by
  decide

/-- § 197 Abs 3 mit 3 Ob 189/14m, 3 Ob 215/11f, RS0121654: Darf Exekution bewilligt werden? Wenn nicht, ist eine schon bewilligte einzustellen. `beschluss`: Es gibt einen vollstreckbaren Beschluss nach Abs 2. `angemeldet`: Der Gläubiger legt dar, dass er die Forderung angemeldet hat. `nurSchuldner`: Er bringt schlüssig vor, dass allein der Schuldner schuld ist (§ 156 Abs 4).
    * @key p197/abs3/satz1
    * @key p197/abs3/satz2
    * @key p197/abs3/satz3 -/
def exekution (t : Titel) (beschluss angemeldet nurSchuldner : Bool) : Ausgang :=
  if t = .keiner then .ausgeschlossen
  else if t = .neuesUrteil || beschluss || angemeldet || nurSchuldner then .besteht else .ausgeschlossen

/-- Mit einem alten Urteil allein geht nichts. -/
theorem io_vergessen_exekution :
    exekution .alt false false false = .ausgeschlossen ∧ exekution .alt true false false = .besteht ∧ exekution .alt false true false = .besteht ∧ exekution .alt false false true = .besteht ∧ exekution .neuerBescheid false false false = .ausgeschlossen ∧ exekution .neuerBescheid true false false = .besteht ∧ exekution .neuesUrteil false false false = .besteht ∧ exekution .keiner true false false = .ausgeschlossen := by
  decide

/-! ## Ein neuer Plan (§ 198) -/

/-- Warum der Schuldner nicht mehr zahlen kann. Verglichen wird mit dem Tag der Annahme (RS0118047). -/
structure Grund where
  /-- Er kann fällige Raten nicht zahlen, weil sich Einkommen oder Vermögen verschlechtert haben. -/
  verschlechtert : Wertung
  /-- Er ist daran schuld. -/
  verschuldet : Wertung
  /-- Der Plan sieht für diesen Fall schon eine niedrigere Quote vor. -/
  imPlanGeregelt : Wertung
  deriving DecidableEq, Repr

/-- Eine Mahnung wegen einer fälligen Rate. -/
structure Ratenmahnung where
  /-- Tag, an dem sie dem Schuldner zugegangen ist. -/
  zugang : Datum
  /-- Die gemahnte Rate ist am Tag des Antrags noch nicht bezahlt. -/
  nochOffen : Bool
  deriving DecidableEq, Repr

/-- § 198 Abs 1: Kommt der Antrag binnen 14 Tagen nach dieser Mahnung, oder steht sie ihm nicht mehr im Weg, weil die Rate inzwischen bezahlt ist? -/
def Ratenmahnung.hindertNicht (m : Ratenmahnung) (antrag : Datum) : Bool := !m.nochOffen || decide (antrag.toTag ≤ tagesfristEnde (argKalender .offen) m.zugang.toTag 14)

/-- § 198 Abs 1 mit 8 Ob 50/19i: Kann der Schuldner eine neue Abstimmung und das Abschöpfungsverfahren beantragen? `aufgelebt`: Eine Forderung ist schon wieder aufgelebt, auch nur zum Teil. `mahnungen`: alle Mahnungen bis zum Antrag, auch erledigte.
    * @key p198/abs1/satz1 -/
def neuerAntrag (g : Grund) (aufgelebt : Wertung) (mahnungen : List Ratenmahnung) (antrag : Datum) : Ausgang :=
  befugnis ((g.verschlechtert.und (g.verschuldet.nicht.und g.imPlanGeregelt.nicht)).und (aufgelebt.nicht.und (Wertung.ofBool (mahnungen.all (·.hindertNicht antrag)))))

/-- Arbeitslos ohne eigene Schuld: ja. Selbst verschuldet oder im Plan schon bedacht: nein. -/
theorem io_neuer_plan_voraussetzungen :
    let n := fun g => neuerAntrag g .nein [⟨⟨2028, 9, 4⟩, true⟩] ⟨2028, 9, 11⟩
    n ⟨.ja, .nein, .nein⟩ = .besteht ∧ n ⟨.ja, .ja, .nein⟩ = .ausgeschlossen ∧ n ⟨.ja, .nein, .ja⟩ = .ausgeschlossen ∧ n ⟨.nein, .nein, .nein⟩ = .ausgeschlossen ∧ n ⟨.ja, .offen, .nein⟩ = .offen := by
  decide +kernel

/-- Mahnung am Montag, 4. September 2028: Zeit bis 18. September. Mahnung am Samstag, dem 2.: Der 14. Tag ist wieder ein Samstag, also auch bis Montag, 18. Eine spätere zweite Mahnung hilft nicht. Vor jeder Mahnung geht es auch, ebenso nach einer Mahnung, deren Rate rechtzeitig nachgezahlt ist. Ist eine Forderung schon aufgelebt, geht es nicht mehr. -/
theorem io_neuer_plan_frist :
    let n := neuerAntrag ⟨.ja, .nein, .nein⟩ .nein
    let m := fun (d : Datum) => (⟨d, true⟩ : Ratenmahnung)
    n [m ⟨2028, 9, 4⟩] ⟨2028, 9, 18⟩ = .besteht ∧ n [m ⟨2028, 9, 4⟩] ⟨2028, 9, 19⟩ = .ausgeschlossen ∧ n [m ⟨2028, 9, 2⟩] ⟨2028, 9, 18⟩ = .besteht ∧ n [m ⟨2028, 9, 2⟩] ⟨2028, 9, 19⟩ = .ausgeschlossen ∧ n [m ⟨2028, 9, 4⟩, m ⟨2028, 9, 15⟩] ⟨2028, 9, 25⟩ = .ausgeschlossen ∧ n [] ⟨2028, 9, 1⟩ = .besteht ∧
    n [⟨⟨2028, 9, 4⟩, false⟩] ⟨2029, 3, 1⟩ = .besteht ∧ n [⟨⟨2028, 9, 4⟩, false⟩, m ⟨2029, 2, 1⟩] ⟨2029, 3, 1⟩ = .ausgeschlossen ∧ neuerAntrag ⟨.ja, .nein, .nein⟩ .ja [] ⟨2028, 9, 11⟩ = .ausgeschlossen ∧ neuerAntrag ⟨.ja, .nein, .nein⟩ .offen [] ⟨2028, 9, 11⟩ = .offen := by
  decide +kernel

/-- § 198 Abs 1 Z 1 und 2 mit § 283 Abs 5: Um wie viele halbe Monate verkürzt sich die Zeit? `mitZahlung`: Monate des alten Plans, für die der Schuldner an Insolvenzgläubiger gezahlt hat; Zahlungen an Absonderungsgläubiger zählen nicht. `ohneZahlung`: die übrigen vergangenen Monate. -/
def anrechnung (antrag : Datum) (mitZahlung ohneZahlung : Nat) : Nat := if Datum.lt ⟨2021, 7, 16⟩ antrag then mitZahlung else mitZahlung + ohneZahlung

/-- § 198 Abs 1 Z 1: Einkommen welcher Zeit muss der neue Plan mindestens bieten, in halben Monaten?
    * @key p198/abs1/satz2
    * @key p198/abs1/z1 -/
def bemessung (antrag : Datum) (mitZahlung ohneZahlung : Nat) : Nat := 2 * einkommensMonate antrag - anrechnung antrag mitZahlung ohneZahlung

/-- § 198 Abs 1 Z 2: Wie lange muss der Schuldner im Abschöpfungsverfahren noch abtreten, in halben Monaten? Er „kann“ anrechnen, muss aber nicht. `none` bei Anträgen bis 16. Juli 2021.
    * @key p198/abs1/z2 -/
def abtretung (antrag : Datum) (p : Abschoepfung.Plan) (mitZahlung : Nat) (rechnetAn : Bool) : Option Nat :=
  if Datum.lt ⟨2021, 7, 16⟩ antrag then some (24 * p.laufzeitJahre - if rechnetAn then mitZahlung else 0) else none

/-- Der alte Plan lief 24 Monate, 20 davon wurde gezahlt: 10 Monate werden angerechnet. Statt 36 zählen 26 Monate Einkommen, die Abtretung dauert 50 statt 60 Monate. Nach altem Recht zählten alle 24 Monate, aber von 60. -/
theorem io_neuer_plan_anrechnung :
    bemessung ⟨2028, 9, 11⟩ 20 4 = 2 * 26 ∧ bemessung ⟨2021, 7, 17⟩ 20 4 = 2 * 26 ∧ bemessung ⟨2021, 7, 16⟩ 20 4 = 2 * 48 ∧ abtretung ⟨2028, 9, 11⟩ .abschoepfungsplan 20 true = some (2 * 50) ∧ abtretung ⟨2028, 9, 11⟩ .abschoepfungsplan 20 false = some (2 * 60) ∧ abtretung ⟨2028, 9, 11⟩ .tilgungsplan 20 true = some (2 * 26) ∧ abtretung ⟨2021, 7, 17⟩ .abschoepfungsplan 20 true = some (2 * 50) ∧ abtretung ⟨2021, 7, 16⟩ .abschoepfungsplan 20 true = none := by
  decide

/-- Was aus einem Antrag geworden ist. -/
inductive Ergebnis where
  /-- Noch nicht entschieden. -/
  | laeuft
  /-- Bestätigt oder eingeleitet. -/
  | erfolgreich
  /-- Versagt oder abgewiesen. -/
  | gescheitert
  deriving DecidableEq, Repr

/-- Was der Schuldner zulässig und rechtzeitig beantragt hat, siehe `neuerAntrag`. -/
inductive Beantragt where
  /-- Nichts, oder zu spät. -/
  | nichts
  /-- Nur eine neue Abstimmung über einen Zahlungsplan. -/
  | nurPlan (e : Ergebnis)
  /-- Nur das Abschöpfungsverfahren. -/
  | nurAbschoepfung (e : Ergebnis)
  /-- Beides, wie es § 198 Abs 1 vorsieht. -/
  | beides (plan abschoepfung : Ergebnis)
  deriving DecidableEq, Repr

/-- § 198 Abs 2 mit 8 Ob 92/03t: Leben die alten Forderungen auf? `verzug`: Nach § 156a wären sie es, siehe `SanierungsplanVerzug.verzug`.
    * @key p198/abs2 -/
def auflebt (verzug : Wertung) (b : Beantragt) : Wertung :=
  verzug.und (match b with
    | .nichts | .beides .gescheitert .gescheitert => .ja
    | .nurPlan .gescheitert | .nurAbschoepfung .gescheitert => .offen
    | _ => .nein)

/-- Mahnung vom 4. September 2028 mit Nachfrist bis 18. September, nichts bezahlt. Ohne rechtzeitigen Antrag leben die Forderungen am 19. auf. Mit Antrag erst, wenn beides gescheitert ist. Hat der Schuldner nur eines beantragt und scheitert es, ist es offen. -/
theorem io_neuer_plan_aufleben :
    let m : SanierungsplanVerzug.Mahnung := ⟨⟨2028, 9, 4⟩, ⟨2028, 9, 18⟩, true, true, true, true, true, false⟩
    let v := SanierungsplanVerzug.verzug ⟨⟨2028, 7, 3⟩, ⟨2027, 7, 15⟩, none⟩ m 14 true
    auflebt (v ⟨2028, 9, 19⟩) .nichts = .ja ∧ auflebt (v ⟨2028, 9, 18⟩) .nichts = .nein ∧ auflebt (v ⟨2028, 9, 19⟩) (.beides .laeuft .laeuft) = .nein ∧ auflebt .ja (.beides .gescheitert .laeuft) = .nein ∧ auflebt .ja (.beides .gescheitert .erfolgreich) = .nein ∧ auflebt .ja (.beides .laeuft .gescheitert) = .nein ∧ auflebt .ja (.beides .gescheitert .gescheitert) = .ja ∧
    auflebt .ja (.nurPlan .gescheitert) = .offen ∧ auflebt .ja (.nurPlan .laeuft) = .nein ∧ auflebt .ja (.nurPlan .erfolgreich) = .nein ∧ auflebt .ja (.nurAbschoepfung .gescheitert) = .offen ∧ auflebt .ja (.nurAbschoepfung .laeuft) = .nein ∧ auflebt .ja (.nurAbschoepfung .erfolgreich) = .nein := by
  decide +kernel

end AustrianLawLean.IO.ZahlungsplanAenderung
