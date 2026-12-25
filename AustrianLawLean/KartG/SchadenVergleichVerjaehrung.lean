import AustrianLawLean.AHG.Haftung
import AustrianLawLean.KartG.Schadenersatz
import AustrianLawLean.ABGB.VerjaehrungSchadenersatz
import AustrianLawLean.AussStrG.Stillstand
import AustrianLawLean.Grundlagen.MaterielleFrist

/-!
# Vergleich, Verjährung und Bindung an die Kartellentscheidung (§§ 37g bis 37i KartG)

Fassung: RIS, Kartellgesetz 2005 (Gesetzesnummer `20004174`), geltende Fassung am 25. Dezember 2026, CC BY 4.0. § 37g (`NOR40192522`), § 37h (`NOR40192523`), § 37i (`NOR40192524`).

* **Vergleich mit einem Beteiligten:** Der Anspruch gegen die anderen sinkt um dessen Anteil an der Verantwortung, nicht um den Betrag, den er zahlt. Wer sich zu billig vergleicht, verliert Geld.
* **Verjährung:** Fünf Jahre, sobald man Schädiger, Schaden, Verhalten und den Verstoß kennt oder kennen müsste, sonst zehn Jahre ab dem Schaden. Solange der Verstoß andauert, läuft keine Frist.
* **Frühjahr 2020:** Die 40 Tage vom 22. März bis 30. April 2020 zählen in einer laufenden Frist nicht mit.
* **Verfahren der Wettbewerbsbehörde** halten die Verjährung auf, und zwar bis ein Jahr nach ihrem Ende.
* **Hat die Behörde einen Verstoß rechtskräftig festgestellt,** ist das Zivilgericht daran gebunden.

## Rechtsprechung

Abfrage am 25. Dezember 2026 nach Norm und im Volltext zu §§ 37g, 37h und 37i (Justiz, VwGH, VfGH). 4 Ob 24/24v, 16 Ok 1/22s, LG für ZRS Wien 34 R 23/25x und die zwei Urteile des EuGH sind im Volltext gelesen.

* **OGH RS0135537** (4 Ob 24/24v): Vor dem Gesetz BGBl. I Nr. 56/2017 verjährten solche Ansprüche »uneingeschränkt gemäß § 1489 ABGB«.
* **OGH RS0135538** (zur alten Rechtslage): Wer ein verbotenes System aufrecht hält, schädigt fortgesetzt; es verjähren nicht schon mit der ersten Kenntnis »alle sich in Zukunft daraus ergebenden Ansprüche«.
* **LG für ZRS Wien 34 R 23/25x** (22. Dezember 2025): Ein Missbrauch von 2014 bis 1. Februar 2023; auch für die Schäden ab 2014 begann »die Verjährungsfrist erst mit 1.2.2023 zu laufen«.
* **OGH 16 Ok 1/22s:** § 37i ordnet »keine Bindung an Entscheidungen von Wettbewerbsbehörden und Gerichten an, die das Vorliegen einer Gesetzesverletzung verneinen«. Der OGH sagt das zur Frage, ob Geschädigte im Bußgeldverfahren Partei sind.
* **EuGH C-267/20** (Volvo und DAF Trucks, 22. Juni 2022): Die Verjährungsregel der Richtlinie 2014/104 (Art. 10) ist materielles Recht (Rn 47). Schon nach allgemeinem EU-Recht darf die Frist nicht beginnen, »bevor die Zuwiderhandlung beendet ist« und der Geschädigte vom Schaden und vom Rechtsverletzer weiß oder wissen müsste (Rn 61).
* **EuGH C-605/21** (Heureka, 18. April 2024): Eine Frist von drei Jahren, die vor dem Ende des Verstoßes beginnt und während der Untersuchung der Kommission »weder gehemmt noch unterbrochen werden kann« (Rn 62), ist mit EU-Recht unvereinbar (Rn 81 und 89). Das ging um tschechisches Recht, trifft aber auch § 1489 ABGB, siehe Zeitlicher Bereich.
* **OGH 4 Ob 24/24v** (zur alten Rechtslage): Aus einem Spruch des Kartellgerichts ohne Aussage zum Grad des Verschuldens folgt kein »grobes Verschulden«.

**Materialien** (Auslegungshilfe): ErläutRV 1522 BlgNR XXV. GP zu §§ 37g bis 37i. Von dort stammt das Beispiel zum Vergleich; nach gescheiterten Vergleichsgesprächen seien etwa drei Monate angemessen.

## Befunde

* **Ein schlechter Vergleich kostet** (`kartg_vergleich_restanspruch`): 200 Schaden, Vergleich um 80 mit dem Beteiligten, der die Hälfte verantwortet. Von den anderen gibt es noch 100, zusammen 180.
* **Wer sich verglichen hat, haftet für diesen Geschädigten nur noch, wenn die anderen nicht zahlen können** (`kartg_vergleich_haftung`), und auch das lässt sich ausschließen.
* **Ein laufendes Kartell verjährt nicht** (`kartg_verjaehrung_beginn`).
* **Bei Vergleichsgesprächen zählt Schnelligkeit:** Nach dem Abbruch muss man in angemessener Zeit klagen (`kartg_verjaehrung_vergleich`).
* **Ein Freispruch bindet nicht** (`kartg_bindung`): Sieht die Behörde keinen Verstoß, kann das Zivilgericht anders entscheiden.

## Auslegung

* **§ 37g Abs 3:** Das Gesetz sagt nur, dass frühere Zahlungen „anteilig zu berücksichtigen“ sind. Gerechnet ist das Beispiel der Erläuterungen: Wer sich verglichen hat, zahlt im Ganzen nicht mehr als seinen Anteil am Gesamtschaden. Hat er sich billig verglichen, steigt sein Rückersatz dadurch nicht.
* **§ 37h Abs 2: Was heißt „gehemmt“?** Es gibt zwei Lesarten. Entweder endet die Frist nur nicht vor dem Ende der Hemmung (so klingen die Erläuterungen: Der „Ablauf der Frist“ wird gehemmt). Oder die Zeit der Hemmung wird an die Frist angehängt. Für die erste spricht auch, dass die Richtlinie 2014/104 (Art. 10 Abs. 4) nur verlangt, dass die Hemmung frühestens ein Jahr nach dem Ende des Verfahrens endet (EuGH C-605/21, Rn 91); für die zweite, dass sie die Verjährung „gehemmt“ oder unterbrochen haben will. Eine Entscheidung dazu ist nicht bekannt. Klagt man, bevor auch die kürzere Rechnung abläuft, ist es `ja`; dazwischen `offen`; nach der längeren `nein`.
* **Frühjahr 2020:** Nach § 2 des 1. COVID-19-Justiz-Begleitgesetzes (`NOR40221458`) wird die Zeit vom Inkrafttreten (22. März 2020, § 12, `NOR40221468`) bis zum Ablauf des 30. April 2020 in die Zeit, in der eine Klage zu erheben ist, „nicht eingerechnet“. Lief die Frist damals, endet sie bis zu 40 Tage später (so OGH 1 Ob 87/23k zur Amtshaftung, siehe `AHG.Haftung`). Tage, die auch eine Hemmung nach § 37h erfasst, zählen nur einmal. Reicht die Frist nur wegen einer Hemmung nach § 37h in diese Zeit, gelten die zusätzlichen Tage nur in der zweiten Lesart.
* **Ende an einem freien Tag:** Fällt das Ende auf einen Samstag, Sonntag oder Feiertag, kann man noch am nächsten Werktag klagen (§ 903 ABGB, Art. 5 des Europäischen Übereinkommens über die Berechnung von Fristen; Nachweise bei `Grundlagen.Fristende`).
* **§ 37h Abs 1:** Die Tage, an denen man alles wusste oder wissen musste, sind eine Eingabe. Nach den Erläuterungen ist das in der Praxis oft erst der Tag der rechtskräftigen Kartellentscheidung.
* **§ 37h Abs 3:** Diese Hemmung hilft nur gegen einen Kronzeugen und nur Geschädigten, die nicht seine Abnehmer oder Lieferanten sind.
* **§ 37i Abs 2:** Ob auch gebunden ist, dass der Verstoß schuldhaft war, stand in der Fassung von 2013 ausdrücklich im Gesetz, jetzt nicht mehr; das ist `offen`.

## Zeitlicher Bereich

* § 37g gilt für Schäden ab 27. Dezember 2016 (§ 86 Abs 9 Satz 1), davor `none`.
* § 37h gilt auch für ältere Ansprüche, die am 26. Dezember 2016 noch nicht verjährt waren. War das alte Recht für den Geschädigten günstiger, gilt dieses (§ 86 Abs 9 Satz 2, `verjaehrungAlterSchaden`). Das alte Recht rechnet `ABGB.VerjaehrungSchadenersatz`; bei Verstößen ab 1. März 2013 war die Verjährung schon damals während eines Kartellverfahrens und sechs Monate danach gehemmt.
* **Altes Recht und EU-Recht:** Verletzt der Verstoß auch Art. 101 oder 102 AEUV, darf die alte Frist von drei Jahren nicht vor dem Ende des Verstoßes beginnen und muss während einer Untersuchung der Kommission stillstehen (EuGH C-605/21). `ABGB.VerjaehrungSchadenersatz` rechnet das nicht. Wer damit zu ‚verjährt‘ kommt, muss für `altVerjaehrt` prüfen, ob das auch nach diesen Regeln stimmt; sonst ist `offen` einzugeben.
* § 37i ist am 27. Dezember 2016 in Kraft getreten; eine eigene Übergangsregel fehlt.

## Nicht modelliert

* Ob jemand etwas „vernünftigerweise hätte erlangen müssen“; der Tag ist eine Eingabe.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 37g bis 37i KartG, § 2 1. COVID-19-JuBG, EuGH C-267/20, C-605/21, OGH RS0135537, RS0135538, 16 Ok 1/22s, 4 Ob 24/24v, LG für ZRS Wien 34 R 23/25x (Vergleich mit einem Beteiligten, Verjährung und Hemmung, Unterbrechung, Bindung an die Kartellentscheidung) | `kartg_vergleich_restanspruch`, `kartg_vergleich_haftung`, `kartg_vergleich_rueckersatz`, `kartg_vergleich_innehalten`, `kartg_verjaehrung_beginn`, `kartg_verjaehrung_zehn_jahre`, `kartg_verjaehrung_fruehjahr_2020`, `kartg_verjaehrung_hemmung`, `kartg_verjaehrung_zwei_hemmungen`, `kartg_verjaehrung_kronzeuge`, `kartg_verjaehrung_vergleich`, `kartg_verjaehrung_alter_schaden`, `kartg_verjaehrung_altes_recht_guenstiger`, `kartg_bindung`

namespace AustrianLawLean.KartG.SchadenVergleichVerjaehrung

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Wertung.Wertung (und oder nicht ofBool)
open AustrianLawLean.Grundlagen.Fristende (Fristkalender argKalender)
open AustrianLawLean.Grundlagen.MaterielleFrist (inFrist)
open AustrianLawLean.AHG.Haftung (covidTage covidVon covidBis)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)
open AustrianLawLean.ZPO.UebergangRegel (KalenderTag kt)
open AustrianLawLean.ZPO.Revisionszulaessigkeit502 (folgeWenn)

/-! ## Vergleich mit einem Beteiligten (§ 37g Abs 1 bis 3) -/

/-- § 37g Abs 1: Wie viel der Geschädigte nach dem Vergleich noch von den anderen verlangen kann. `anteil`: die Verantwortung dessen, der sich verglichen hat, in Prozent. `none`: Schaden vor dem 27. Dezember 2016 oder mehr als 100 %.
    * @key p37g/abs1 -/
def restanspruchCent (schaden : KalenderTag) (schadenCent anteil : Nat) : Option Nat :=
  if schaden.val.lt (kt 2016 12 27).val || decide (100 < anteil) then none else some (schadenCent - schadenCent * anteil / 100)

/-- Das Beispiel der Erläuterungen: A verantwortet 50 %. X hat 200 Euro Schaden und vergleicht sich mit A um 80 Euro. Von B und C kann X noch 100 Euro verlangen, nicht 120. Zahlt A im Vergleich mehr, ändert das am Rest nichts. -/
theorem kartg_vergleich_restanspruch :
    restanspruchCent (kt 2020 5 4) 20000 50 = some 10000 ∧ restanspruchCent (kt 2016 12 27) 20000 100 = some 0 ∧ restanspruchCent (kt 2020 5 4) 20000 0 = some 20000 ∧ restanspruchCent (kt 2020 5 4) 20000 101 = none ∧ restanspruchCent (kt 2016 12 26) 20000 50 = none := by
  decide

/-- § 37g Abs 2 Satz 2 und 3: Wie viel derjenige, der sich verglichen hat, dem Geschädigten noch schuldet. `uneinbringlichCent`: was bei den anderen nicht zu holen ist. `abbedungen`: Der Vergleich schließt diese Haftung aus. `none`: Schaden vor dem 27. Dezember 2016.
    * @key p37g/abs2/satz2, p37g/abs2/satz3 -/
def ausfallCent (schaden : KalenderTag) (restanspruch uneinbringlichCent : Nat) (abbedungen : Bool) : Option Nat :=
  if schaden.val.lt (kt 2016 12 27).val then none else some (if abbedungen then 0 else min restanspruch uneinbringlichCent)

/-- Wer sich verglichen hat, muss dem Geschädigten nur nachzahlen, was bei den anderen nicht zu holen ist, und nur bis zum Restanspruch. Steht im Vergleich, dass damit alles erledigt ist, zahlt er nichts mehr. -/
theorem kartg_vergleich_haftung :
    ausfallCent (kt 2020 5 4) 10000 0 false = some 0 ∧ ausfallCent (kt 2016 12 27) 10000 4000 false = some 4000 ∧ ausfallCent (kt 2020 5 4) 10000 15000 false = some 10000 ∧ ausfallCent (kt 2020 5 4) 10000 4000 true = some 0 ∧ ausfallCent (kt 2016 12 26) 10000 4000 false = none := by
  decide

/-- Wem die anderen Beteiligten Ersatz gezahlt haben, bevor sie sich an den halten, der sich verglichen hat. -/
inductive Empfaenger where
  /-- Dem Geschädigten, mit dem er sich verglichen hat. -/
  | vergleichspartner
  /-- Einem anderen Geschädigten. `gezahltCent`: was die anderen ihm gezahlt haben, `gesamtschadenCent`: der Schaden aller Geschädigten, `ausVergleichCent`: was aus dem Vergleich schon gezahlt wurde. -/
  | andererGeschaedigter (gezahltCent gesamtschadenCent ausVergleichCent : Nat)
  deriving DecidableEq, Repr

/-- § 37g Abs 2 Satz 1 und Abs 3: Wie viel können die anderen Beteiligten von dem zurückverlangen, der sich verglichen hat? `anteil`: seine Verantwortung in Prozent. Für Abs 3 gilt der Rechenweg der Erläuterungen (siehe Auslegung). `none`: Schaden vor dem 27. Dezember 2016 oder mehr als 100 %.
    * @key p37g/abs2/satz1, p37g/abs3 -/
def rueckersatzCent (schaden : KalenderTag) (anteil : Nat) (e : Empfaenger) : Option Nat :=
  if schaden.val.lt (kt 2016 12 27).val || decide (100 < anteil) then none else
  some (match e with
  | .vergleichspartner => 0
  | .andererGeschaedigter gezahlt gesamt ausVergleich => min (gezahlt * anteil / 100) (gesamt * anteil / 100 - ausVergleich))

/-- Das Beispiel der Erläuterungen, zweiter Teil: A hat X 150 Euro gezahlt, obwohl sein Anteil 100 gewesen wäre. Die anderen zahlen Y 300 Euro. Von A bekommen sie nicht 150, sondern nur 100 Euro: So trägt er im Ganzen 250, die Hälfte von 500. Für Zahlungen an X selbst bekommen sie nichts. Hatte A sich mit X um nur 80 verglichen, bleibt es bei 150. -/
theorem kartg_vergleich_rueckersatz :
    rueckersatzCent (kt 2020 5 4) 50 (.andererGeschaedigter 30000 50000 15000) = some 10000 ∧ rueckersatzCent (kt 2020 5 4) 50 .vergleichspartner = some 0 ∧ rueckersatzCent (kt 2020 5 4) 50 (.andererGeschaedigter 30000 50000 8000) = some 15000 ∧
    rueckersatzCent (kt 2016 12 27) 100 (.andererGeschaedigter 30000 50000 60000) = some 0 ∧ rueckersatzCent (kt 2020 5 4) 101 .vergleichspartner = none ∧ rueckersatzCent (kt 2016 12 26) 50 .vergleichspartner = none := by
  decide

/-! ## Innehalten mit dem Prozess (§ 37g Abs 4) -/

/-- § 37g Abs 4: Darf das Gericht mit dem Verfahren innehalten? `einigungErwartet`: Eine einvernehmliche Regelung ist zu erwarten. `bisherMonate`, `neueMonate`: schon angeordnete und nun beabsichtigte Dauer; zusammen höchstens zwei Jahre. `none`: Schaden vor dem 27. Dezember 2016.
    * @key p37g/abs4/satz1, p37g/abs4/satz2 -/
def innehalten (schaden : KalenderTag) (einigungErwartet : Wertung) (bisherMonate neueMonate : Nat) : Option Ausgang :=
  if schaden.val.lt (kt 2016 12 27).val then none else some <| if 24 < bisherMonate + neueMonate then .ausgeschlossen else folgeWenn einigungErwartet

/-- Zwei Jahre sind möglich, im Außerstreitverfahren sonst nur sechs Monate. Wie dort sind inzwischen nur dringende Schritte erlaubt, und das Verfahren geht vorher weiter, wenn keine Einigung mehr zu erwarten ist. -/
theorem kartg_vergleich_innehalten :
    innehalten (kt 2016 12 27) .ja 0 24 = some .besteht ∧ innehalten (kt 2020 5 4) .ja 12 13 = some .ausgeschlossen ∧ innehalten (kt 2020 5 4) .nein 0 6 = some .nichtGeregelt ∧ innehalten (kt 2020 5 4) .offen 0 6 = some .offen ∧ innehalten (kt 2016 12 26) .ja 0 6 = none ∧ AussStrG.Stillstand.innehaltenDauer 0 24 = .ausgeschlossen ∧
    AussStrG.Stillstand.handlungWaehrendInnehalten true = .besteht ∧ AussStrG.Stillstand.handlungWaehrendInnehalten false = .ausgeschlossen ∧ AussStrG.Stillstand.fortsetzungVorAblauf .ja = .besteht := by
  decide

/-! ## Verjährung (§ 37h) -/

/-- Was die Verjährung hemmt. -/
inductive Grund where
  /-- Abs 2 Z 1: Verfahren, das auf eine Entscheidung der Wettbewerbsbehörde gegen den Verstoß gerichtet ist. -/
  | behoerdenverfahren
  /-- Abs 2 Z 2: Untersuchung der Wettbewerbsbehörde, zum Beispiel eine Hausdurchsuchung. -/
  | untersuchung
  /-- Abs 3: Klage und Exekution gegen die anderen Beteiligten; wirkt nur gegen den Kronzeugen und nur für Geschädigte, die nicht seine Abnehmer oder Lieferanten sind. -/
  | gegenAndereBeteiligte
  deriving DecidableEq, Repr

/-- Eine Hemmung. -/
structure Hemmung where
  grund : Grund
  /-- Erster Tag. -/
  von : KalenderTag
  /-- Tag der rechtskräftigen Entscheidung oder des sonstigen Endes, bei Abs 3 des letzten erfolglosen Exekutionsversuchs. `none`: dauert noch an. -/
  bis : Option KalenderTag
  deriving DecidableEq, Repr

/-- Ein Schaden, für den Ersatz verlangt wird. -/
structure Fall where
  /-- Tag des Schadens. -/
  schaden : KalenderTag
  /-- Tag, an dem der Geschädigte Schädiger, Schaden, Verhalten und Verstoß kannte oder kennen musste. `none`: noch nicht. -/
  kenntnis : Option KalenderTag
  /-- Tag, an dem der Verstoß endete. `none`: dauert noch an. -/
  beendet : Option KalenderTag
  /-- Der Beklagte ist Kronzeuge und der Geschädigte weder sein Abnehmer noch sein Lieferant. -/
  fremderKundeGegenKronzeugen : Bool
  /-- Hemmungen in beliebiger Reihenfolge. -/
  hemmungen : List Hemmung
  deriving DecidableEq, Repr

/-- § 37h Abs 2 Schlussteil Satz 1 und Abs 3 Satz 2: Die Hemmung endet ein Jahr nach dem Ende des Verfahrens. Dauert sie bei der Klage noch an, reicht sie bis dahin.
    * @key p37h/abs2/satz1, p37h/abs2/z1, p37h/abs2/z2, p37h/abs2/s1/satz1, p37h/abs3/satz1, p37h/abs3/satz2 -/
def Hemmung.ende (h : Hemmung) (klage : KalenderTag) : Nat :=
  match h.bis with
  | some b => (b.val.plusJahre 1).toTag
  | none => klage.val.toTag

/-- Das Ende liegt vor dem Anfang; das kann nicht sein. -/
def Hemmung.unmoeglich (h : Hemmung) : Bool := match h.bis with
  | some b => b.val.lt h.von.val
  | none => false

/-- Ein Zeitraum, in dem die Frist stillsteht. -/
structure Pause where
  /-- Erster Tag. Die Pause wirkt nur, wenn die Frist da noch läuft. -/
  ab : Datum
  /-- Gezählt werden die Tage nach diesem Tag. -/
  nach : Nat
  /-- Letzter gezählter Tag. -/
  bis : Nat

/-- Die Pause des § 2 1. COVID-19-JuBG: 22. März bis 30. April 2020, 40 Tage. -/
def fruehjahr2020 : Pause := ⟨(kt 2020 3 22).val, covidVon - 1, covidBis⟩

/-- Setzt eine Pause an die richtige Stelle einer zeitlich geordneten Liste. -/
def einordnen (p : Pause) : List Pause → List Pause
  | [] => [p]
  | q :: qs => if p.ab.le q.ab then p :: q :: qs else q :: einordnen p qs

/-- Das früheste und das späteste mögliche Ende der Frist nach den zwei Lesarten der Hemmung (siehe Auslegung), beide mit den Tagen des Frühjahrs 2020. Eine Hemmung, die erst nach dem Ablauf beginnt, wirkt nicht; endet die Frist an einem freien Tag, läuft sie erst am nächsten Werktag ab. -/
def spanne (k : Fristkalender) (hs : List Hemmung) (beginn : Datum) (jahre : Nat) (klage : KalenderTag) : Nat × Nat :=
  let ohne := (beginn.plusJahre jahre).toTag
  let pausen := (hs.map fun h => (⟨h.von.val, h.von.val.toTag, h.ende klage⟩ : Pause)).foldr einordnen []
  let frueh := pausen.foldl (fun ende p => if inFrist k (Datum.ofTag ende) p.ab = .ja then max ende p.bis else ende) (ohne + covidTage .zivilrecht k false false beginn.toTag ohne)
  let (spaet, _) := (einordnen fruehjahr2020 pausen).foldl
    (fun (ende, gezaehlt) p => if inFrist k (Datum.ofTag ende) p.ab = .nein then (ende, gezaehlt) else (ende + (p.bis - max p.nach gezaehlt), max gezaehlt p.bis)) (ohne, beginn.toTag)
  (frueh, spaet)

/-- § 37h Abs 1: Ist die Klage in der Frist von `jahre` Jahren ab `beginn`, aber nie vor dem Ende des Verstoßes? `beginn = none`: Die Frist hat noch nicht begonnen. Endet eine Hemmung vor ihrem Anfang, ist die Angabe unmöglich und das Ergebnis `offen`.
    * @key p37h/abs1/satz3 -/
def Fall.inFristAb (f : Fall) (k : Fristkalender) (beginn : Option KalenderTag) (jahre : Nat) (klage : KalenderTag) : Wertung :=
  match beginn, f.beendet with
  | some b, some e =>
    let start := if b.val.le e.val then e.val else b.val
    let hs := f.hemmungen.filter fun h => h.grund != .gegenAndereBeteiligte || f.fremderKundeGegenKronzeugen
    let (frueh, spaet) := spanne k hs start jahre klage
    if hs.any (·.unmoeglich) then .offen else if inFrist k (Datum.ofTag frueh) klage.val = .ja then .ja else if inFrist k (Datum.ofTag spaet) klage.val = .nein then .nein else .offen
  | _, _ => .ja

/-- § 37h Abs 1 bis 3: Ist die Klage rechtzeitig? Beide Fristen müssen eingehalten sein: fünf Jahre ab Kenntnis und zehn Jahre ab dem Schaden. Gilt für Schäden ab 27. Dezember 2016 unmittelbar, für ältere nur über `verjaehrungAlterSchaden`.
    * @key p37h/abs1/satz1, p37h/abs1/satz2 -/
def Fall.rechtzeitig (f : Fall) (k : Fristkalender) (klage : KalenderTag) : Wertung :=
  und (f.inFristAb k f.kenntnis 5 klage) (f.inFristAb k (some f.schaden) 10 klage)

/-- Schaden am 4. Mai 2017, das Kartell endete am 1. März 2018, am 10. Februar 2019 wusste der Kunde alles. Kein Kartellverfahren. -/
def kunde : Fall := ⟨kt 2017 5 4, some (kt 2019 2 10), some (kt 2018 3 1), false, []⟩

/-- Fünf Jahre nach der Kenntnis ist Schluss. Weil die Frist im Frühjahr 2020 lief, kommen 40 Tage dazu: Aus dem 10. Februar 2024 wird Donnerstag, 21. März 2024. Wusste der Kunde schon vor dem Ende des Kartells alles, zählt erst das Ende; der letzte Tag ist dann der 11. April 2023, weil der 10. April 2023 Ostermontag war. Dauert der Verstoß noch an, läuft keine Frist. -/
theorem kartg_verjaehrung_beginn :
    kunde.rechtzeitig (argKalender .nein) (kt 2024 3 21) = .ja ∧ kunde.rechtzeitig (argKalender .nein) (kt 2024 3 22) = .nein ∧
    { kunde with kenntnis := some (kt 2017 6 1) }.rechtzeitig (argKalender .nein) (kt 2023 4 11) = .ja ∧ { kunde with kenntnis := some (kt 2017 6 1) }.rechtzeitig (argKalender .nein) (kt 2023 4 12) = .nein ∧ { kunde with beendet := none }.rechtzeitig (argKalender .nein) (kt 2040 1 2) = .ja := by
  decide +kernel

/-- Weiß der Kunde nichts, hat er zehn Jahre ab dem Schaden, frühestens ab dem Ende des Verstoßes: mit den 40 Tagen des Frühjahrs 2020 bis 10. April 2028. Erfährt er erst 2027 davon, verlängert das die zehn Jahre nicht. -/
theorem kartg_verjaehrung_zehn_jahre :
    { kunde with kenntnis := none }.rechtzeitig (argKalender .nein) (kt 2028 4 10) = .ja ∧ { kunde with kenntnis := none }.rechtzeitig (argKalender .nein) (kt 2028 4 11) = .nein ∧ { kunde with kenntnis := some (kt 2027 9 1) }.rechtzeitig (argKalender .nein) (kt 2028 4 11) = .nein ∧
    { kunde with kenntnis := none, schaden := kt 2018 6 4 }.rechtzeitig (argKalender .nein) (kt 2028 7 14) = .ja ∧ { kunde with kenntnis := none, schaden := kt 2018 6 4 }.rechtzeitig (argKalender .nein) (kt 2028 7 17) = .nein := by
  decide +kernel

/-- Die 40 Tage gibt es nur, soweit die Frist damals lief. Erfuhr der Kunde am 15. April 2020 alles, sind es 15 Tage, am 30. April 2020 keiner. Endete die Frist am 20. März 2020, war sie schon vorbei. Endete sie am Samstag, 21. März 2020, konnte er am Montag jedenfalls noch klagen; ob ihm die 40 Tage helfen, ist offen. -/
theorem kartg_verjaehrung_fruehjahr_2020 :
    { kunde with kenntnis := some (kt 2020 4 15) }.rechtzeitig (argKalender .nein) (kt 2025 4 30) = .ja ∧ { kunde with kenntnis := some (kt 2020 4 15) }.rechtzeitig (argKalender .nein) (kt 2025 5 2) = .nein ∧ { kunde with kenntnis := some (kt 2020 4 30) }.rechtzeitig (argKalender .nein) (kt 2025 4 30) = .ja ∧ { kunde with kenntnis := some (kt 2020 4 30) }.rechtzeitig (argKalender .nein) (kt 2025 5 2) = .nein ∧
    spanne (argKalender .nein) [] ⟨2015, 3, 20⟩ 5 (kt 2020 4 6) = ((kt 2020 3 20).val.toTag, (kt 2020 3 20).val.toTag) ∧ spanne (argKalender .nein) [] ⟨2015, 3, 21⟩ 5 (kt 2020 4 6) = ((kt 2020 3 21).val.toTag, (kt 2020 4 30).val.toTag) ∧ spanne (argKalender .nein) [] ⟨2015, 3, 22⟩ 5 (kt 2020 4 6) = ((kt 2020 5 1).val.toTag, (kt 2020 5 1).val.toTag) := by
  decide +kernel

/-- Ein Bußgeldverfahren vom 3. Juni 2019 bis 29. September 2023. -/
def verfahren : Hemmung := ⟨.behoerdenverfahren, kt 2019 6 3, some (kt 2023 9 29)⟩

/-- Läuft inzwischen ein Bußgeldverfahren, kann der Kunde jedenfalls bis ein Jahr nach dessen Ende klagen, hier bis Montag, 30. September 2024. Ob er danach noch Zeit hat, ist nicht geklärt: Hängt man die Hemmung an, reicht die Frist bis 8. Juni 2029. Beginnt das Verfahren am letzten Tag der Frist, hilft es noch, danach nicht mehr. Dauert es noch an, ist die Klage rechtzeitig. -/
theorem kartg_verjaehrung_hemmung :
    { kunde with hemmungen := [verfahren] }.rechtzeitig (argKalender .nein) (kt 2024 9 30) = .ja ∧ { kunde with hemmungen := [verfahren] }.rechtzeitig (argKalender .nein) (kt 2024 10 1) = .offen ∧ { kunde with hemmungen := [verfahren] }.rechtzeitig (argKalender .nein) (kt 2029 6 8) = .offen ∧ { kunde with hemmungen := [verfahren] }.rechtzeitig (argKalender .nein) (kt 2029 6 11) = .nein ∧
    { kunde with hemmungen := [⟨.untersuchung, kt 2024 3 21, some (kt 2024 6 3)⟩] }.rechtzeitig (argKalender .nein) (kt 2025 6 3) = .ja ∧ { kunde with hemmungen := [⟨.untersuchung, kt 2024 3 22, some (kt 2024 6 3)⟩] }.rechtzeitig (argKalender .nein) (kt 2024 7 1) = .nein ∧ { kunde with hemmungen := [⟨.untersuchung, kt 2023 6 5, none⟩] }.rechtzeitig (argKalender .nein) (kt 2027 6 7) = .ja := by
  decide +kernel

/-- Eine Hausdurchsuchung mit kurzer Untersuchung im März 2019. -/
def durchsuchung : Hemmung := ⟨.untersuchung, kt 2019 3 4, some (kt 2019 3 5)⟩

/-- Zuerst eine Hausdurchsuchung, dann das Verfahren: Die Zeit, in der sich Hemmungen überschneiden, wird nur einmal gezählt, auch die Tage im Frühjahr 2020. In welcher Reihenfolge man sie angibt, ist egal. Endet eine Hemmung vor ihrem Anfang, stimmt die Angabe nicht, und es gibt kein Ergebnis. -/
theorem kartg_verjaehrung_zwei_hemmungen :
    let beide := ((kt 2024 9 29).val.toTag, (kt 2024 2 10).val.toTag + ((kt 2024 9 29).val.toTag - (kt 2019 3 4).val.toTag))
    spanne (argKalender .nein) [durchsuchung, verfahren] (kt 2019 2 10).val 5 (kt 2030 1 2) = beide ∧ spanne (argKalender .nein) [verfahren, durchsuchung] (kt 2019 2 10).val 5 (kt 2030 1 2) = beide ∧
    spanne (argKalender .nein) [durchsuchung] (kt 2019 2 10).val 5 (kt 2030 1 2) = ((kt 2024 3 21).val.toTag, (kt 2024 2 10).val.toTag + 367 + 40) ∧
    spanne (argKalender .nein) [⟨.untersuchung, kt 2019 3 4, some (kt 2019 4 5)⟩] (kt 2019 2 10).val 5 (kt 2030 1 2) = ((kt 2024 3 21).val.toTag, (kt 2024 2 10).val.toTag + ((kt 2020 4 30).val.toTag - (kt 2019 3 4).val.toTag)) ∧
    { kunde with hemmungen := [⟨.untersuchung, kt 2022 6 7, some (kt 2022 6 6)⟩] }.rechtzeitig (argKalender .nein) (kt 2024 1 8) = .offen := by
  decide +kernel

/-- Eine Kundin eines anderen Kartellmitglieds klagt zuerst dieses; die Exekution bleibt am 14. Mai 2025 erfolglos. Gegen den Kronzeugen kann sie noch ein Jahr danach klagen. Wer beim Kronzeugen selbst gekauft hat, hat diesen Aufschub nicht. -/
theorem kartg_verjaehrung_kronzeuge :
    { kunde with fremderKundeGegenKronzeugen := true, hemmungen := [⟨.gegenAndereBeteiligte, kt 2022 3 7, some (kt 2025 5 14)⟩] }.rechtzeitig (argKalender .nein) (kt 2026 5 13) = .ja ∧
    { kunde with hemmungen := [⟨.gegenAndereBeteiligte, kt 2022 3 7, some (kt 2025 5 14)⟩] }.rechtzeitig (argKalender .nein) (kt 2026 5 13) = .nein := by
  decide +kernel

/-- § 37h Abs 2 Z 3 und Schlussteil Satz 2: Ist die Klage nach Vergleichsgesprächen rechtzeitig? `ohneGespraeche`: das Ergebnis von `Fall.rechtzeitig`. `begonnenInFrist`: Die Gespräche begannen vor dem Ablauf. `laufenNoch`: Sie sind bei der Klage noch nicht abgebrochen. `rechtzeitigDanach`: Die Klage wurde nach dem Abbruch in angemessener Frist eingebracht und gehörig fortgesetzt. Das gilt nur zwischen denen, die verhandelt haben.
    * @key p37h/abs2/z3, p37h/abs2/s1/satz2 -/
def nachVergleichsgespraechen (ohneGespraeche begonnenInFrist : Wertung) (laufenNoch : Bool) (rechtzeitigDanach : Wertung) : Wertung :=
  oder ohneGespraeche (und begonnenInFrist (oder (ofBool laufenNoch) rechtzeitigDanach))

/-- Wer bis zuletzt verhandelt und nach dem Abbruch rasch klagt, ist nicht zu spät. Wer nach dem Abbruch lange wartet oder erst nach Ablauf der Frist zu verhandeln beginnt, schon. -/
theorem kartg_verjaehrung_vergleich :
    nachVergleichsgespraechen .nein .ja false .ja = .ja ∧ nachVergleichsgespraechen .nein .ja true .nein = .ja ∧ nachVergleichsgespraechen .nein .ja false .nein = .nein ∧ nachVergleichsgespraechen .nein .nein false .ja = .nein ∧ nachVergleichsgespraechen .ja .nein false .nein = .ja ∧ nachVergleichsgespraechen .nein .ja false .offen = .offen := by
  decide

/-- § 86 Abs 9 Satz 2: Ist die Klage wegen eines Schadens vor dem 27. Dezember 2016 rechtzeitig? `altVerjaehrt`: Der Anspruch war am 26. Dezember 2016 nach altem Recht schon verjährt. `neu`, `alt`: ob die Klage nach § 37h und nach dem alten Recht rechtzeitig ist; es gilt das günstigere. -/
def verjaehrungAlterSchaden (altVerjaehrt neu alt : Wertung) : Wertung := und (nicht altVerjaehrt) (oder neu alt)

/-- Ein Missbrauch von 2014 bis 1. Februar 2023: Der Kunde kannte die Preise von Anfang an. Nach § 37h läuft die Frist trotzdem erst ab dem Ende. Was Ende 2016 schon verjährt war, lebt nicht wieder auf. -/
theorem kartg_verjaehrung_alter_schaden :
    verjaehrungAlterSchaden .nein ((⟨kt 2014 9 22, some (kt 2014 10 1), some (kt 2023 2 1), false, []⟩ : Fall).rechtzeitig (argKalender .nein) (kt 2024 6 14)) .nein = .ja ∧
    verjaehrungAlterSchaden .ja .ja .ja = .nein ∧ verjaehrungAlterSchaden .nein .nein .ja = .ja ∧ verjaehrungAlterSchaden .nein .nein .nein = .nein ∧ verjaehrungAlterSchaden .offen .ja .nein = .offen := by
  decide +kernel

/-- Die dreißig Jahre des alten Rechts können günstiger sein: Schaden und Ende des Verstoßes im Jahr 2010, der Geschädigte erfährt erst am 3. April 2023 davon und klagt 2025. Nach § 37h sind die zehn Jahre vorbei, nach § 1489 ABGB nicht. -/
theorem kartg_verjaehrung_altes_recht_guenstiger :
    let alt : ABGB.VerjaehrungSchadenersatz.Fall := { handlung := ⟨2010, 5, 3⟩, schadenseintritt := ⟨2010, 5, 3⟩, schaden := ⟨some ⟨2023, 4, 3⟩, none⟩, schaediger := ⟨some ⟨2023, 4, 3⟩, none⟩, ursache := ⟨some ⟨2023, 4, 3⟩, none⟩, geburt := .volljaehrig, hindernis := .keines }
    (⟨kt 2010 5 3, some (kt 2023 4 3), some (kt 2010 5 3), false, []⟩ : Fall).rechtzeitig (argKalender .nein) (kt 2025 3 3) = .nein ∧
    verjaehrungAlterSchaden .nein .nein (ABGB.VerjaehrungSchadenersatz.klageRechtzeitig (argKalender .nein) alt ⟨2025, 3, 3⟩ false) = .ja := by
  decide +kernel

/-! ## Verfahren der Wettbewerbsbehörde und Zivilprozess (§ 37i) -/

/-- § 37i Abs 1: Kann das Zivilgericht den Prozess unterbrechen? Solange eine Wettbewerbsbehörde über den Verstoß verhandelt, ja; es muss aber nicht.
    * @key p37i/abs1 -/
def unterbrechungMoeglich (verfahrenAnhaengig : Bool) : Ausgang := if verfahrenAnhaengig then .besteht else .nichtGeregelt

/-- Was in der Entscheidung der Wettbewerbsbehörde oder des Gerichts im Instanzenzug steht. -/
inductive Aussage where
  /-- Es gab einen Verstoß. -/
  | verstoss
  /-- Der Verstoß war schuldhaft. -/
  | verschulden
  /-- Der Verstoß war grob schuldhaft, ohne dass die Entscheidung das ausspricht. -/
  | grobesVerschuldenNichtAusgesprochen
  /-- Es gab keinen Verstoß. -/
  | keinVerstoss
  deriving DecidableEq, Repr

/-- § 37i Abs 2: Ist das Zivilgericht an diese Aussage gebunden?
    * @key p37i/abs2 -/
def Aussage.bindet (a : Aussage) (rechtskraeftig : Bool) : Ausgang :=
  if !rechtskraeftig then .nichtGeregelt else match a with
  | .verstoss => .besteht
  | .verschulden => .offen
  | .grobesVerschuldenNichtAusgesprochen | .keinVerstoss => .nichtGeregelt

/-- Ein rechtskräftig festgestelltes Kartell muss im Zivilprozess nicht noch einmal bewiesen werden. Hat die Behörde keinen Verstoß gesehen, bindet das nicht. -/
theorem kartg_bindung :
    Aussage.verstoss.bindet true = .besteht ∧ Aussage.verstoss.bindet false = .nichtGeregelt ∧ Aussage.keinVerstoss.bindet true = .nichtGeregelt ∧ Aussage.verschulden.bindet true = .offen ∧ Aussage.grobesVerschuldenNichtAusgesprochen.bindet true = .nichtGeregelt ∧
    unterbrechungMoeglich true = .besteht ∧ unterbrechungMoeglich false = .nichtGeregelt := by
  decide

end AustrianLawLean.KartG.SchadenVergleichVerjaehrung
