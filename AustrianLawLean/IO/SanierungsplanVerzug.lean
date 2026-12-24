import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.IO.SanierungsplanInhalt
import AustrianLawLean.ZPO.FristenFestsetzung

/-!
# Der Schuldner zahlt die Quote nicht: Mahnung, Wiederaufleben, vorläufige Feststellung (§§ 156a, 156b IO)

Fassung: RIS, Insolvenzordnung (Gesetzesnummer `10001736`), geltende Fassung am 24. Dezember 2026, CC BY 4.0. § 156a (`NOR40117983`), § 156b (`NOR40118033`).

Benachbarte Bestimmungen, hier nur als Eingabe oder Rechengröße: Entscheidung über das Stimmrecht (§ 93) in `IO.Glaeubigerversammlung`, Sicherstellung bestrittener Forderungen (§ 150 Abs 3 und 4) und Pfandgläubiger (§ 149) in `IO.SanierungsplanInhalt`.

* **§ 156a Abs 1:** Der Nachlass wird für die Gläubiger „hinfällig“, denen gegenüber der Schuldner in Verzug gerät.
* **§ 156a Abs 2:** Dafür braucht es eine fällige Schuld und eine „schriftlichen Mahnung“ mit „einer mindestens vierzehntägigen Nachfrist“. Bei Privaten mit Raten über mehr als ein Jahr muss die Rate „seit mindestens sechs Wochen“ fällig sein.
* **§ 156a Abs 3:** Was schon bezahlt ist, zählt im Verhältnis zur Quote.
* **§ 156a Abs 4:** Der Plan darf davon „nicht zum Nachteil des Schuldners“ abweichen, mit einer Ausnahme nach einem früheren Plan.
* **§ 156b:** Ist die Höhe strittig, stellt das Gericht sie auf Antrag „vorläufig“ fest. Wer danach zahlt oder erlegt, ist vor den Folgen des Verzugs geschützt.

## Rechtsprechung

Abfrage am 24. Dezember 2026 nach Norm (Justiz), IO/KO: § 156a 0/12, § 156b 0/0; VwGH zur IO: § 156a 3, § 156b 0; VfGH je 0. Dazu die Rechtssätze zu § 156 KO, wo der Verzug bis 30. Juni 2010 stand, und Suche in den Entscheidungstexten. Rechtssätze zu Konkursordnung (KO) und Ausgleichsordnung (AO) sind so gekennzeichnet. Im Volltext gelesen: 17 Ob 10/22b, 8 Ob 53/08i, 3 Ob 41/10s, 10 Ob 47/15g, 3 Ob 104/14m, 3 Ob 13/91, 3 Ob 168/21h, OLG Wien 4 R 137/24g.

* **OGH 17 Ob 10/22b** (2022), **RS0065338** (zur KO): Die Mahnung muss den Plan nennen, den Betrag, die richtige Nachfrist und das drohende Wiederaufleben. Sie muss die richtige Leistung verlangen; wer Zahlung fordert, obwohl nur zu hinterlegen ist, mahnt falsch.
* **OGH 8 Ob 53/08i, RS0123578** (zur KO, 2008): Vor der Rechtskraft der Aufhebung gibt es keinen Verzug, eine Mahnung davor ist wirkungslos. Sie muss an den Schuldner selbst gehen; sein Anwalt im Verfahren genügt nur mit einer passenden Vollmacht.
* **OGH 3 Ob 41/10s, 10 Ob 47/15g, RS0125834** (zum Zahlungsplan nach der KO): Kommt die Mahnung bei langen Raten vor dem Ende der sechs Wochen an und weist sie darauf nicht hin, ist sie unwirksam.
* **OGH 3 Ob 104/14m** (2014): Schriftlich heißt unterschrieben; ein einfaches E-Mail genügt nicht.
* **VwGH Ra 2017/08/0132** (2018, nur die Rechtssätze gelesen): Die Mahnung muss klar sagen, bis wann der Schuldner was tun muss; es genügt nicht, bloß 14 Tage abzuwarten.
* **OGH RS0065349** (3 Ob 13/91, zur KO, 1991): Hat der Verwalter genug Geld bekommen und soll er auszahlen, ist »der Masseverwalter und nicht der Ausgleichsschuldner zu mahnen«. **RS0001237** (3 Ob 61/87, zur KO): Verzug tritt auch ein, wenn der Verwalter zahlen sollte und nicht zahlt.
* **OGH 3 Ob 168/21h** (2021): Wer den strittigen Ausfall nicht feststellen lässt und nur weniger zahlt, riskiert das Wiederaufleben.
* **OLG Wien 4 R 137/24g** (2024): Der Erlag nach § 156b gibt dem Gläubiger kein Pfandrecht am hinterlegten Geld.
* **OGH RS0065581** (zur KO): Auch wer die Klagefrist im Verfahren versäumt hat, kann die Quote und das Wiederaufleben noch geltend machen.

**Materialien** (Auslegungshilfe): ErläutRV 612 BlgNR XXIV. GP: Nach einem Plan in den letzten fünf Jahren kann der neue vorsehen, dass auch schon voll bezahlte Forderungen ganz wieder aufleben.

## Befunde

* **Ohne richtige Mahnung lebt nichts auf** (`io_plan_mahnung`): Jede der verlangten Angaben ist nötig.
* **Es lebt weniger auf, als viele meinen** (`io_plan_wiederaufleben`): Wer die halbe Quote gezahlt hat, hat die halbe Schuld getilgt.
* **Bei Streit schützt der Weg zum Gericht** (`io_plan_schutz`).

## Auslegung

* **14 Tage Nachfrist:** Gerechnet ab dem Zugang. Sieht der Plan eine längere vor, gilt diese (17 Ob 10/22b). Endet sie an einem Samstag, Sonntag oder Feiertag, genügt die Zahlung am nächsten Werktag; dasselbe gilt für den Zahlungstermin des Plans (`Grundlagen.Fristende`).
* **Sechs Wochen:** Nach dem Wortlaut sind sie eine Dauer („seit mindestens sechs Wochen fällige“), kein Zahlungstermin; dann verschiebt ein freier Tag ihr Ende nicht. OGH 3 Ob 41/10s nennt sie aber eine dem Schuldner »konkret offen stehende« Frist, die nach § 125 ZPO zu berechnen ist und mit dem Ablauf ihres letzten Tages endet. Kommt die Mahnung am letzten Tag an, oder an einem freien Tag am Ende oder am Werktag danach, antwortet das Modell daher `offen`.
* **Mahnung mit Hinweis vor Ablauf der sechs Wochen:** Über sie ist nicht entschieden; das Modell antwortet `offen`.
* **Tag der Fälligkeit:** Die Mahnung muss nach dem letzten Tag zugehen, an dem noch rechtzeitig gezahlt werden kann. Fällig wird frühestens mit der Rechtskraft der Bestätigung.
* **Geld beim Verwalter:** Die beiden Rechtssätze passen nicht ganz zusammen. Lag genug Geld bei ihm, antwortet das Modell `offen`.
* **Rundung:** Der getilgte Teil wird auf ganze Cent abgerundet.

## Zeitlicher Bereich

* §§ 156a und 156b gelten so, wenn der Antrag auf einen Sanierungsplan nach dem 30. Juni 2010 eingelangt ist (§ 273 Abs 5, `NOR40118062`; `IO.SanierungsplanAntrag.neuesRecht`). Davor stand der Verzug in § 156 Abs 4 KO (`NOR12037261`); § 156a KO (`NOR12023400`) betraf die Exekution. Die Funktionen kennen diesen Stichtag nicht.

## Nicht modelliert

* Zinsen, Verzug bei anderen Leistungen als Geld, Verzug, solange ein Sachwalter oder Treuhänder für den Schuldner zahlt (RS0001113, zur AO und KO: »Während der Tätigkeit des Sachwalters« kein Verzug nach § 7 Abs 2 EO), Klage auf Feststellung für den Fall des Wiederauflebens.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 156a, 156b IO (Mahnung, Verzug, Wiederaufleben, vorläufige Feststellung), OGH 17 Ob 10/22b, 8 Ob 53/08i, 3 Ob 41/10s, 3 Ob 168/21h | `io_plan_mahnung`, `io_plan_verzug_frist`, `io_plan_verzug_freier_tag`, `io_plan_faelligkeit_freier_tag`, `io_plan_verzug_privat`, `io_plan_geld_beim_verwalter`, `io_plan_wiederaufleben`, `io_plan_verzug_klausel`, `io_plan_vorlaeufig`, `io_plan_schutz`, `io_plan_nachzahlung`

namespace AustrianLawLean.IO.SanierungsplanVerzug

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Fristende (Ende Fristfunktion argKalender)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.IO.SanierungsplanInhalt (quoteCent)
open AustrianLawLean.ZPO.FristenFestsetzung (befugnis)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)

/-! ## Mahnung und Verzug (§ 156a Abs 1 und 2) -/

/-- Eine Mahnung des Gläubigers. -/
structure Mahnung where
  /-- Tag, an dem sie dem Schuldner zugeht. -/
  zugang : Datum
  /-- Letzter Tag der Nachfrist, die sie setzt. -/
  nachfristBis : Datum
  /-- Schriftlich und unterschrieben. -/
  schriftlich : Bool
  /-- An den Schuldner selbst oder an jemanden mit passender Vollmacht. -/
  anSchuldner : Bool
  /-- Sie nennt den Sanierungsplan und den geforderten Betrag. -/
  planUndBetrag : Bool
  /-- Sie droht an, dass die ganze Forderung wieder auflebt. -/
  droht : Bool
  /-- Sie verlangt die geschuldete Leistung, bei bestrittenen Forderungen also den Erlag und nicht die Zahlung. -/
  richtigeLeistung : Bool
  /-- Sie weist auf die Frist von sechs Wochen hin. -/
  hinweisSechsWochen : Bool
  deriving DecidableEq, Repr

/-- § 156a Abs 2 mit 17 Ob 10/22b, 8 Ob 53/08i, 3 Ob 104/14m: Hat die Mahnung den nötigen Inhalt und die nötige Form? `nachfristTage`: Nachfrist nach dem Plan; unter 14 Tage geht sie nie. -/
def Mahnung.inOrdnung (m : Mahnung) (nachfristTage : Nat) : Bool :=
  m.schriftlich && m.anSchuldner && m.planUndBetrag && m.droht && m.richtigeLeistung && Datum.le (m.zugang.plusTage (max 14 nachfristTage)) m.nachfristBis

/-- Eine vollständige Mahnung, zugegangen am 1. September 2027, Nachfrist bis 15. September. -/
def musterMahnung : Mahnung := ⟨⟨2027, 9, 1⟩, ⟨2027, 9, 15⟩, true, true, true, true, true, false⟩

/-- Fehlt nur eines, ist sie wirkungslos. -/
theorem io_plan_mahnung :
    let m := musterMahnung
    m.inOrdnung 14 = true ∧ m.inOrdnung 7 = true ∧ m.inOrdnung 28 = false ∧ { m with nachfristBis := ⟨2027, 9, 14⟩ }.inOrdnung 14 = false ∧ { m with nachfristBis := ⟨2027, 9, 14⟩ }.inOrdnung 7 = false ∧ { m with nachfristBis := ⟨2027, 9, 29⟩ }.inOrdnung 28 = true ∧ { m with schriftlich := false }.inOrdnung 14 = false ∧ { m with anSchuldner := false }.inOrdnung 14 = false ∧
    { m with planUndBetrag := false }.inOrdnung 14 = false ∧ { m with droht := false }.inOrdnung 14 = false ∧ { m with richtigeLeistung := false }.inOrdnung 14 = false := by
  decide +kernel

/-- Eine Rate oder die ganze Quote. -/
structure Rate where
  /-- Tag, an dem sie nach dem Plan zu zahlen ist. -/
  faelligLautPlan : Datum
  /-- Tag, an dem die Bestätigung rechtskräftig wurde. -/
  rechtskraft : Datum
  /-- Tag, an dem sie ganz bezahlt wurde. -/
  bezahlt : Option Datum
  deriving DecidableEq, Repr

/-- Letzter Tag, an dem der Schuldner sie rechtzeitig zahlen kann. Fällt der Termin des Plans auf einen Samstag, Sonntag oder Feiertag, ist es der nächste Werktag. -/
def Rate.letzterTag (r : Rate) : Ende := Fristfunktion.zivilrecht.ende (argKalender .offen) r.faelligLautPlan.toTag

/-- 8 Ob 53/08i: War sie vor diesem Tag schon fällig? Nie vor der Rechtskraft der Bestätigung. -/
def Rate.faelligVor (r : Rate) (tag : Datum) : Wertung := (Wertung.ofBool (Datum.lt r.rechtskraft tag)).und (r.letzterTag.rechtzeitig tag.toTag).nicht

/-- § 156a Abs 2 Satz 2: War sie an diesem Tag „seit mindestens sechs Wochen“ fällig? `offen` am letzten Tag der sechs Wochen und, wenn er auf einen freien Tag fällt, bis zum nächsten Werktag. -/
def Rate.sechsWochen (r : Rate) (tag : Datum) : Wertung :=
  let ende := fun t : Nat => max t r.rechtskraft.toTag + 42
  if tag.toTag < ende r.letzterTag.frueh then .nein
  else if (Fristfunktion.zivilrecht.ende (argKalender .offen) (ende r.letzterTag.spaet)).spaet < tag.toTag then .ja else .offen

/-- Letzter Tag, an dem der Schuldner nach dieser Mahnung noch rechtzeitig zahlt. -/
def Mahnung.letzterTag (m : Mahnung) : Ende := Fristfunktion.zivilrecht.ende (argKalender .offen) m.nachfristBis.toTag

/-- § 156a Abs 1 und 2: Ist der Schuldner an diesem Tag so in Verzug, dass der Nachlass hinfällig wird? `privatMitLangenRaten`: Er ist eine natürliche Person ohne Unternehmen, und die Raten laufen länger als ein Jahr.
    * @key p156a/abs1
    * @key p156a/abs2/satz1
    * @key p156a/abs2/satz2 -/
def verzug (r : Rate) (m : Mahnung) (nachfristTage : Nat) (privatMitLangenRaten : Bool) (heute : Datum) : Wertung :=
  let nichtGezahlt : Wertung := match r.bezahlt with
    | none => .ja
    | some tag => (m.letzterTag.rechtzeitig tag.toTag).nicht
  let lange : Wertung := if !privatMitLangenRaten then .ja else match r.sechsWochen m.zugang with
    | .nein => if m.hinweisSechsWochen then .offen else .nein
    | w => w
  (Wertung.ofBool (m.inOrdnung nachfristTage)).und ((r.faelligVor m.zugang).und ((m.letzterTag.rechtzeitig heute.toTag).nicht.und (nichtGezahlt.und lange)))

/-- Fällig am 1. Juli 2027, gemahnt am 1. September, Nachfrist bis 15. September. Zahlt der Schuldner am 15., ist alles gut, am 16. ist es zu spät. Eine Mahnung vor der Rechtskraft wirkt nicht. -/
theorem io_plan_verzug_frist :
    let r : Rate := ⟨⟨2027, 7, 1⟩, ⟨2027, 6, 1⟩, none⟩
    let v := fun r heute => verzug r musterMahnung 14 false heute
    v r ⟨2027, 9, 15⟩ = .nein ∧ v r ⟨2027, 9, 16⟩ = .ja ∧ v { r with bezahlt := some ⟨2027, 9, 15⟩ } ⟨2027, 9, 20⟩ = .nein ∧ v { r with bezahlt := some ⟨2027, 9, 16⟩ } ⟨2027, 9, 20⟩ = .ja ∧ v { r with rechtskraft := ⟨2027, 9, 1⟩ } ⟨2027, 9, 20⟩ = .nein ∧ v { r with rechtskraft := ⟨2027, 8, 31⟩ } ⟨2027, 9, 20⟩ = .ja ∧ v { r with faelligLautPlan := ⟨2027, 9, 1⟩ } ⟨2027, 9, 20⟩ = .nein ∧ verzug r { musterMahnung with droht := false } 14 false ⟨2027, 9, 20⟩ = .nein := by
  decide +kernel

/-- Die Nachfrist endet am Samstag, 18. September 2027: Zahlen kann der Schuldner noch am Montag, dem 20. Endet sie am Sonntag, dem 19., ebenso. Endet sie am Dienstag, 26. Oktober, dem Nationalfeiertag, zählt noch der Mittwoch. Am Karfreitag, 26. März 2027, ist offen, ob die Zahlung am Dienstag nach Ostern noch rechtzeitig ist. -/
theorem io_plan_verzug_freier_tag :
    let v := fun bis zahlung => verzug ⟨⟨2027, 1, 4⟩, ⟨2026, 6, 1⟩, some zahlung⟩ { musterMahnung with zugang := ⟨2027, 2, 1⟩, nachfristBis := bis } 14 false ⟨2027, 12, 1⟩
    v ⟨2027, 9, 18⟩ ⟨2027, 9, 20⟩ = .nein ∧ v ⟨2027, 9, 18⟩ ⟨2027, 9, 21⟩ = .ja ∧ v ⟨2027, 9, 19⟩ ⟨2027, 9, 20⟩ = .nein ∧ v ⟨2027, 10, 26⟩ ⟨2027, 10, 27⟩ = .nein ∧ v ⟨2027, 10, 26⟩ ⟨2027, 10, 28⟩ = .ja ∧
    v ⟨2027, 3, 26⟩ ⟨2027, 3, 26⟩ = .nein ∧ v ⟨2027, 3, 26⟩ ⟨2027, 3, 30⟩ = .offen ∧ v ⟨2027, 3, 26⟩ ⟨2027, 3, 31⟩ = .ja := by
  decide +kernel

/-- Eine Rate, die am Samstag, 28. August 2027, zu zahlen wäre, kann noch am Montag, dem 30., gezahlt werden. Eine Mahnung, die an diesem Montag ankommt, ist zu früh. Bei einer Rate vom Karfreitag, 26. März 2027, ist es für eine Mahnung am Dienstag nach Ostern offen. -/
theorem io_plan_faelligkeit_freier_tag :
    let r : Rate := ⟨⟨2027, 8, 28⟩, ⟨2027, 6, 1⟩, none⟩
    r.faelligVor ⟨2027, 8, 30⟩ = .nein ∧ r.faelligVor ⟨2027, 8, 31⟩ = .ja ∧ (⟨⟨2027, 3, 26⟩, ⟨2026, 6, 1⟩, none⟩ : Rate).faelligVor ⟨2027, 3, 30⟩ = .offen := by
  decide +kernel

/-- Privater Schuldner mit Raten über mehrere Jahre: Bei einer Rate vom 21. Juli 2027 enden die sechs Wochen am 1. September. Eine Mahnung, die am 2. ankommt, zählt; am 1. ist es offen, davor zählt sie nicht. Bei einer Rate vom 24. Juli, einem Samstag, enden sie ab Montag, dem 26., gerechnet am 6. September. Bei einer Rate vom 14. September enden sie am Nationalfeiertag; am Tag danach ist es noch offen. -/
theorem io_plan_verzug_privat :
    let v := fun faellig zugang hinweis => verzug ⟨faellig, ⟨2026, 1, 1⟩, none⟩ { musterMahnung with zugang := zugang, nachfristBis := ⟨2027, 11, 30⟩, hinweisSechsWochen := hinweis } 14 true ⟨2027, 12, 20⟩
    v ⟨2027, 7, 21⟩ ⟨2027, 9, 2⟩ false = .ja ∧ v ⟨2027, 7, 21⟩ ⟨2027, 9, 1⟩ false = .offen ∧ v ⟨2027, 7, 21⟩ ⟨2027, 8, 31⟩ false = .nein ∧ v ⟨2027, 7, 21⟩ ⟨2027, 8, 31⟩ true = .offen ∧ v ⟨2027, 7, 24⟩ ⟨2027, 9, 5⟩ false = .nein ∧ v ⟨2027, 7, 24⟩ ⟨2027, 9, 6⟩ false = .offen ∧ v ⟨2027, 7, 24⟩ ⟨2027, 9, 7⟩ false = .ja ∧
    v ⟨2027, 9, 14⟩ ⟨2027, 10, 27⟩ false = .offen ∧ v ⟨2027, 9, 14⟩ ⟨2027, 10, 28⟩ false = .ja ∧ (⟨⟨2026, 1, 5⟩, ⟨2027, 7, 21⟩, none⟩ : Rate).sechsWochen ⟨2027, 8, 31⟩ = .nein := by
  decide +kernel

/-- RS0065349 und RS0001237 (beide zur KO): Der Insolvenzverwalter soll die Quote auszahlen, tut es aber nicht. Trifft eine Mahnung an den Schuldner diesen? `genugGeldDort`: Beim Verwalter liegt genug Geld für alle Quoten. -/
def verwalterZahltNicht (genugGeldDort : Bool) : Ausgang := if genugGeldDort then .offen else .besteht

/-- Liegt das Geld bereit, sollte man auch den Verwalter mahnen. -/
theorem io_plan_geld_beim_verwalter : verwalterZahltNicht true = .offen ∧ verwalterZahltNicht false = .besteht := by
  decide

/-! ## Wiederaufleben (§ 156a Abs 3 und 4) -/

/-- § 156a Abs 3 Satz 1: Was der Gläubiger bei Verzug noch verlangen kann, in Cent. `forderung`: ursprüngliche Forderung. `gezahlt`: was er zur Zeit der eingetretenen Säumnis auf Grund des Plans bekommen hatte.
    * @key p156a/abs3/satz1
    * @nicht-modelliert p156a/abs3/satz2: Rechte aus dem Plan bleiben bestehen. -/
def restNachVerzugCent (forderung promille gezahlt : Nat) : Nat :=
  let plan := quoteCent forderung promille
  if plan ≤ gezahlt then 0 else forderung - forderung * gezahlt / plan

/-- 10.000 Euro, Quote 2.000 Euro. Nichts bezahlt: 10.000 Euro. 1.000 Euro bezahlt: Die halbe Schuld ist getilgt, 5.000 bleiben. Alles bezahlt: nichts. Bei 4 Cent Forderung rundet die Quote auf null, dann lebt nichts auf. -/
theorem io_plan_wiederaufleben : restNachVerzugCent 1000000 200 0 = 1000000 ∧ restNachVerzugCent 1000000 200 100000 = 500000 ∧ restNachVerzugCent 1000000 200 199999 = 5 ∧ restNachVerzugCent 1000000 200 200000 = 0 ∧ restNachVerzugCent 4 200 0 = 0 := by
  decide

/-- Was eine Klausel im Plan zum Verzug regelt. -/
inductive Klausel where
  /-- Sie ist für den Schuldner günstiger, etwa mit einer längeren Nachfrist. -/
  | guenstiger
  /-- Auch bezahlte Forderungen oder Teile leben ganz wieder auf (Abweichung von Abs 3 Satz 1). `frueherAbgeschlossen`: Tag, an dem zuletzt ein früherer Sanierungsplan abgeschlossen wurde. -/
  | allesLebtAuf (frueherAbgeschlossen : Option Datum)
  /-- Sonst ungünstiger, etwa Verzug ohne Mahnung. -/
  | unguenstiger
  deriving DecidableEq, Repr

/-- § 156a Abs 4: Gilt sie? `eroeffnung`: Tag, an dem dieses Insolvenzverfahren eröffnet wurde.
    * @key p156a/abs4 -/
def klauselGilt (eroeffnung : Datum) : Klausel → Ausgang
  | .guenstiger => .besteht
  | .allesLebtAuf frueher => befugnis (Wertung.ofBool (frueher.any fun f => Datum.le f eroeffnung && Datum.le eroeffnung (f.plusJahre 5)))
  | .unguenstiger => .ausgeschlossen

/-- Wer binnen fünf Jahren wieder insolvent wird, muss mit der strengen Klausel rechnen. -/
theorem io_plan_verzug_klausel :
    let k := klauselGilt ⟨2027, 3, 1⟩
    k .guenstiger = .besteht ∧ k .unguenstiger = .ausgeschlossen ∧ k (.allesLebtAuf none) = .ausgeschlossen ∧ k (.allesLebtAuf (some ⟨2022, 3, 1⟩)) = .besteht ∧ k (.allesLebtAuf (some ⟨2022, 2, 28⟩)) = .ausgeschlossen ∧ k (.allesLebtAuf (some ⟨2027, 3, 1⟩)) = .besteht ∧ k (.allesLebtAuf (some ⟨2027, 3, 2⟩)) = .ausgeschlossen := by
  decide

/-! ## Strittige Höhe (§ 156b) -/

/-- § 156b Abs 1: Muss das Gericht die Höhe vorläufig feststellen? `strittig`: Bestand, Höhe oder Ausfall sind strittig. `schonEntschieden`: Es gibt dazu eine Entscheidung nach § 93. `beantragt`: Schuldner oder Gläubiger beantragt es.
    * @key p156b/abs1/satz1
    * @nicht-modelliert p156b/abs1/satz2: Kein Rechtsmittel. -/
def vorlaeufigFeststellen (strittig schonEntschieden beantragt : Bool) : Ausgang := if strittig && !schonEntschieden && beantragt then .besteht else .nichtGeregelt

/-- Von selbst tut das Gericht nichts. -/
theorem io_plan_vorlaeufig : vorlaeufigFeststellen true false true = .besteht ∧ vorlaeufigFeststellen true false false = .nichtGeregelt ∧ vorlaeufigFeststellen true true true = .nichtGeregelt ∧ vorlaeufigFeststellen false false true = .nichtGeregelt := by
  decide

/-- Was der Schuldner bis zur endgültigen Klärung getan hat, in Cent. -/
inductive Leistung where
  /-- Bestrittene Forderung: bei Gericht erlegt. -/
  | erlag (cent : Nat)
  /-- Teilweise gedeckte Forderung: an den Gläubiger gezahlt. -/
  | zahlung (cent : Nat)
  deriving DecidableEq, Repr

/-- § 156b Abs 2: Schützt ihn das vor den Folgen des Verzugs? `bestritten`: Die Forderung selbst ist bestritten, sonst nur die Höhe des Ausfalls. `festgesetzt`: Betrag nach der Entscheidung des Gerichts. `faelligPromille`: der bisher fällige Teil der Quote.
    * @key p156b/abs2/satz1
    * @key p156b/abs2/z1
    * @key p156b/abs2/z2 -/
def geschuetzt (bestritten : Bool) (festgesetzt : Option Nat) (faelligPromille : Nat) (l : Leistung) : Ausgang :=
  match festgesetzt, bestritten, l with
  | some f, true, .erlag c | some f, false, .zahlung c => if quoteCent f faelligPromille ≤ c then .besteht else .nichtGeregelt
  | _, _, _ => .nichtGeregelt

/-- Das Gericht nimmt vorläufig 30.000 Euro an, 10 Prozent sind fällig: 3.000 Euro genügen. Ohne Entscheidung des Gerichts gibt es diesen Schutz nicht. -/
theorem io_plan_schutz :
    geschuetzt true (some 3000000) 100 (.erlag 300000) = .besteht ∧ geschuetzt true (some 3000000) 100 (.erlag 299999) = .nichtGeregelt ∧ geschuetzt true none 100 (.erlag 300000) = .nichtGeregelt ∧ geschuetzt true (some 3000000) 100 (.zahlung 300000) = .nichtGeregelt ∧ geschuetzt false (some 3000000) 100 (.zahlung 300000) = .besteht ∧ geschuetzt false (some 3000000) 100 (.erlag 300000) = .nichtGeregelt ∧ geschuetzt false (some 3000000) 100 (.zahlung 299999) = .nichtGeregelt := by
  decide

/-- § 156b Abs 3 und 4: Nach der endgültigen Klärung, in Cent: was der Schuldner auf die fälligen Teile nachzahlen muss, und was er zurückverlangen kann. Zurück gibt es nur, was über die ganze Quote hinausgeht, auch über die noch nicht fällige. Für die Nachzahlung braucht der Verzug wieder eine Mahnung mit 14 Tagen Nachfrist, siehe `verzug`.
    * @key p156b/abs3
    * @key p156b/abs4/satz2
    * @nicht-modelliert p156b/abs4/satz1: Neue Mahnung, siehe `verzug`. -/
def nachKlaerung (endgueltig faelligPromille ganzePromille gezahlt : Nat) : Nat × Nat := (quoteCent endgueltig faelligPromille - gezahlt, gezahlt - quoteCent endgueltig ganzePromille)

/-- Gezahlt sind 3.000 Euro, 10 von 20 Prozent sind fällig. Endgültig 50.000 Euro: 2.000 nachzahlen. Endgültig 20.000: Die ganze Quote ist 4.000, er bekommt nichts zurück. Endgültig 10.000: 1.000 zurück. -/
theorem io_plan_nachzahlung : nachKlaerung 5000000 100 200 300000 = (200000, 0) ∧ nachKlaerung 2000000 100 200 300000 = (0, 0) ∧ nachKlaerung 1000000 100 200 300000 = (0, 100000) := by
  decide

end AustrianLawLean.IO.SanierungsplanVerzug
