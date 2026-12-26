import AustrianLawLean.EKEG.Eigenkapitalersatz

/-!
# Eigenkapitalersatz: Wen das Gesetz als Gesellschafter behandelt (§§ 5 bis 13 EKEG)

Fassung: RIS, Eigenkapitalersatz-Gesetz (Gesetzesnummer `20002949`), geltende Fassung am 26. Dezember 2026, CC BY 4.0. § 5 (`NOR40045361`), § 6 (`NOR40118816`), § 7 (`NOR40045363`), § 8 (`NOR40045364`), § 9 (`NOR40045365`), § 10 (`NOR40045366`), § 11 (`NOR40045367`), § 12 (`NOR40045368`), § 13 (`NOR40045369`).

* **Ein Viertel oder Kontrolle.** Wer so stark beteiligt ist und seiner Firma in der Krise Geld leiht, bekommt es erst zurück, wenn sie wieder gesund ist.
* **Umwege helfen meist nicht.** Absprachen, Treuhänder, Konzernfirmen und stille Beteiligungen sind mitgeregelt.
* **Offenlegen hilft.** Wer nur Treuhänder ist, muss das schriftlich im Kreditvertrag sagen.
* **Wer zur Rettung einsteigt,** ist mit seinen neuen Krediten geschützt, wenn es ein taugliches Konzept gibt.

## Rechtsprechung

Abfrage am 26. Dezember 2026 nach Norm zu §§ 1 bis 19 EKEG (Justiz, VwGH, VfGH), gelesen als Rechtssätze.

* **OGH RS0133188** (ECLI:AT:OGH0002:2020:RS0133188, 17 Ob 1/20a): Es zählt der Tag, an dem der Kredit gewährt wird. Ein bloß möglicher späterer Einstieg genügt nicht.
* **OGH RS0132906** (ECLI:AT:OGH0002:2019:RS0132906, 12 Os 42/19x, 17 Ob 1/20a): Wer den Einstieg schon konkret geplant hatte, kann erfasst sein.
* **OGH RS0133096** (ECLI:AT:OGH0002:2020:RS0133096, 6 Ob 154/19v): Die Weisung im Konzern muss nicht ausdrücklich sein. Sie muss nach außen erkennbar sein und den Spielraum der Kreditgeberin einengen. Bloßes Billigen genügt nicht.
* **OGH RS0133097** (ECLI:AT:OGH0002:2020:RS0133097, 6 Ob 154/19v): Die Weisung muss für den Kredit zumindest mitursächlich sein.
* **OGH RS0133098** (ECLI:AT:OGH0002:2020:RS0133098, 6 Ob 154/19v): Die Weisung muss beweisen, wer klagt.
* **OGH RS0133095** (ECLI:AT:OGH0002:2020:RS0133095, 6 Ob 154/19v): Der Anspruch auf Erstattung besteht auch, wenn der Kredit im Konzern von oben nach unten fließt.
* **OGH RS0131722** (ECLI:AT:OGH0002:2017:RS0131722, 6 Ob 204/16t): Die Einlage eines erfassten stillen Gesellschafters ersetzt Eigenkapital, wenn sie in der Krise geleistet wurde. In der Insolvenz ist sie nachrangig.
* **OGH RS0131724** (ECLI:AT:OGH0002:2017:RS0131724, 6 Ob 204/16t): Für stille Beteiligungen, die vor 2004 erworben wurden, gilt das Gesetz nicht.
* **OGH RS0132905** (ECLI:AT:OGH0002:2019:RS0132905, 12 Os 42/19x): Das Sanierungsprivileg setzt voraus, dass der Kreditgeber in der Krise einsteigt, dabei schon sanieren will und ein taugliches Konzept hat.
* **VwGH Ra 2018/15/0055** (ECLI:AT:VWGH:2018:RA2018150055.L03), 13. September 2018: Bei der Treuhand ist der Treugeber wirtschaftlicher Eigentümer des Anteils.

**Materialien** (124 BlgNR XXII. GP, Erläuterungen, zu §§ 5 bis 13): Kleine Gesellschafter geben Kredite meist nicht aus ihrer Rolle als Gesellschafter. Der Maßstab für die mittelbare Kontrolle ist § 5 Abs 2. Bei mittelbaren Beteiligungen liegt die Schwelle höher, weil der Einfluss schwächer sein kann. Zu § 7 (S. 16 f): Der Treuhänder muss ‚spätestens bei Gewährung eines Kredits‘ im Kreditvertrag offenlegen. Zugerechnet wird dem Kreditgeber nur der Teil des Kredits, ‚der wirtschaftlich auf seine Rechnung vergeben wurde‘, also auf die des Treugebers.

## Befunde

* **Zusammen über der Schwelle** (`ekeg_absprache`): Drei Geschwister mit je 10 Prozent werden erfasst, wenn sie den Kredit gemeinsam geben. Bei nahen Angehörigen wird die Absprache vermutet.
* **Ein Satz im Kreditvertrag entscheidet** (`ekeg_treuhand`): Der Treuhänder gilt neben dem Treugeber als Gesellschafter, wenn er die Treuhand der Gesellschaft nicht schriftlich im Kreditvertrag offenlegt.
* **Über Töchter braucht es ein Drittel** (`ekeg_mittelbar`): Direkt genügen 25 Prozent. Ohne Kontrolle braucht man mittelbar 33.

## Spannungen

### Wer erst Gesellschafter werden soll, kann schon erfasst sein
**Art:** Ergänzung

**Wortlaut:** § 1 EKEG erfasst einen Kredit, „den eine Gesellschafterin oder ein Gesellschafter der Gesellschaft in der Krise gewährt“ (`NOR40045357`).

**Rechtsprechung:** OGH RS0132906 (12 Os 42/19x), 7. November 2019: Es reicht, »wenn zum Zeitpunkt der Kreditgewährung der Beteiligungserwerb bereits konkret geplant war«. OGH RS0133188 (17 Ob 1/20a), 28. Mai 2020: »Ausnahmsweise kann es genügen«, wenn die Beteiligung schon vereinbart ist und der Kredit unmittelbar damit zusammenhängt.

**Modell:** `beimKredit` fragt nach der Sicht. Den Unterschied zeigt `ekeg_kuenftiger_gesellschafter`.

### Nach den Erläuterungen schützt das Sanierungsprivileg nur Neue
**Art:** Materialien

**Wortlaut:** § 13 EKEG sagt nur: „Erwirbt jemand an einer in der Krise befindlichen Gesellschaft eine Beteiligung zum Zweck der Überwindung der Krise“ (`NOR40045369`). Ob er schon Gesellschafter war, fragt er nicht.

**Materialien:** 124 BlgNR XXII. GP, zu § 13: Gemeint sei ein Kreditgeber, ‚der bisher nicht erfasster Gesellschafter nach den §§ 5 ff war‘.

**Modell:** `sanierungsprivileg` fragt nach der Sicht. Den Unterschied zeigt `ekeg_privileg_altgesellschafter`.

## Auslegung

* **§ 5 Abs 1 Z 3, Abs 2 Z 5:** Ob jemand einen beherrschenden Einfluss hat, ist eine Eingabe. `offen` heißt: nicht geklärt.
* **§ 5 Abs 2 Z 5 und § 6 Satz 2:** Die Vermutung gilt, bis das Gegenteil feststeht.
* **§ 6 Satz 1:** Erfasst werden „die Kredit gebenden Gesellschafter“. Wer selbst nicht Gesellschafter ist, wird durch eine Absprache keiner. Ob er nach § 5 Abs 1 Z 3 erfasst ist, bleibt davon unberührt.
* **§ 7 Abs 1:** Schweigt der Treuhänder im Kreditvertrag, gelten beide als Gesellschafter.
* **§ 8 Z 2:** Wie man Anteile über mehrere Firmen rechnet, sagt das Gesetz nicht. Der mittelbare Anteil ist eine Eingabe.
* **§ 9 Abs 1 Satz 4:** Die fünf Jahre rechnet das Modell wie bei § 14 Abs 3 (`Eigenkapitalersatz.kurzVerjaehrt`). Vor 2004 ist das Ergebnis `offen`.
* **§ 10 Abs 2:** ‚Handelsgewerbe‘ meint seit 2007 das Unternehmen nach § 179 UGB.
* **§ 12 Z 1:** Das Beteiligungsfondsgesetz ist seit 2013 aufgehoben (`NOR12032798`, BGBl. I Nr. 135/2013). Das Modell lässt die Ziffer stehen, wie sie im Gesetz steht.
* **§ 12 Z 4:** Das Gesetz heißt seit 2008 Betriebliches Mitarbeiter- und Selbständigenvorsorgegesetz (`BMSVG`).

## Zeitlicher Bereich

Das Gesetz gilt für Sachverhalte ab 1. Jänner 2004 (§ 18). `stillerErfasst` verneint die Erfassung für ältere Beteiligungen (RS0131724), `erstattungVerjaehrt` gibt für ältere Kredite `offen`. `ersetztEigenkapital` hat für ältere Kredite kein Ergebnis. Die übrigen Funktionen haben kein Datum und sind auf Vorgänge vor 2004 nicht anzuwenden.

## Nicht modelliert

* Wann Unternehmen einen Konzern bilden (`GmbHG`, `AktG`) und wer naher Angehöriger ist (§ 32 IO).
* Den Rang in der Insolvenz rechnet `IO.Insolvenzforderungen`.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 5 bis 13 EKEG, OGH RS0133188, RS0132906, RS0133096, RS0133097, RS0131722, RS0131724, RS0132905 (kontrollierende Beteiligung, Absprachen, Treuhand, mittelbare Beteiligung, Konzern und Erstattung, stille Gesellschaft, Kommanditist, ausgenommene Beteiligungen, Sanierungsprivileg) | `ekeg_viertel`, `ekeg_kontrolle`, `ekeg_kuenftiger_gesellschafter`, `ekeg_absprache`, `ekeg_treuhand`, `ekeg_treuhandkredit`, `ekeg_mittelbar`, `ekeg_konzern`, `ekeg_erstattung`, `ekeg_stille`, `ekeg_kommanditist`, `ekeg_ausnahmen`, `ekeg_privileg`, `ekeg_privileg_altgesellschafter`, `ekeg_ergebnis`, `ekeg_wie_beteiligung`

namespace AustrianLawLean.EKEG.Gesellschafter

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (Fristkalender argKalender)
open AustrianLawLean.EKEG.Eigenkapitalersatz (Gesellschaftsart Kreditart Gesellschaftslage Erkennbarkeit Beteiligung gesellschaftErfasst gesellschafterErfasst kreditInDerKrise ersetzend kurzVerjaehrt)

/-! ## Ein Viertel oder Kontrolle (§ 5) -/

/-- **§ 5 Abs 1 Z 2:** Gehört ihm mindestens ein Viertel? Bei der Kapitalgesellschaft am Nennkapital, bei der Genossenschaft am Geschäftsanteilskapital, bei der Personengesellschaft am Gesellschaftsvermögen. Mehr Anteile als alles, oder nichts zu verteilen: kein Ergebnis.
    * @key p5/abs1/z2 -/
def viertel (anteil gesamt : Nat) : Option Bool :=
  if gesamt == 0 || decide (gesamt < anteil) then none else some (decide (gesamt ≤ 4 * anteil))

/-- Was dem Gesellschafter Kontrolle gibt. -/
structure Kontrolle where
  /-- Z 1: Mehrheit der Stimmrechte. -/
  stimmenmehrheit : Bool
  /-- Z 2: Er bestellt oder beruft die Mehrheit des Leitungs- oder Aufsichtsorgans ab. -/
  bestelltOrgane : Bool
  /-- Z 3: Er hat das Sonderrecht, selbst in der Leitung zu sitzen. -/
  sitzInDerLeitung : Bool
  /-- Z 4: Ein Vertrag gibt ihm die Entscheidung, wie die Stimmen anderer bei der Bestellung der Organe ausgeübt werden, soweit er sie zur Mehrheit braucht. -/
  stimmbindung : Bool
  /-- Z 5: Seine Beteiligung ermöglicht beherrschenden Einfluss. -/
  beherrschend : Wertung
  deriving DecidableEq, Repr

/-- **§ 5 Abs 2 Z 5:** Wird der beherrschende Einfluss vermutet? Mindestens ein Viertel der Stimmrechte, und kein anderer hat gleich viel oder mehr. Unmögliche Zahlen: kein Ergebnis.
    * @key p5/abs2/z5 -/
def einflussVermutet (stimmen staerksterAnderer alleStimmen : Nat) : Option Bool :=
  if alleStimmen == 0 || decide (alleStimmen < stimmen + staerksterAnderer) then none
  else some (decide (alleStimmen ≤ 4 * stimmen) && decide (staerksterAnderer < stimmen))

/-- Eine Vermutung gilt, solange nichts anderes feststeht. -/
def mitVermutung (feststellung : Wertung) (vermutet : Bool) : Wertung := if feststellung = .offen && vermutet then .ja else feststellung

/-- **§ 5 Abs 1 Z 1, Abs 2 Z 1 bis 5:** Ist die Beteiligung kontrollierend?
    * @key p5/abs1/z1
    * @key p5/abs2/satz1
    * @key p5/abs2/z1
    * @key p5/abs2/z2
    * @key p5/abs2/z3
    * @key p5/abs2/z4
    * @key p5/abs2/z5 -/
def kontrollierend (k : Kontrolle) (vermutet : Bool) : Wertung :=
  if k.stimmenmehrheit || k.bestelltOrgane || k.sitzInDerLeitung || k.stimmbindung then .ja else mitVermutung k.beherrschend vermutet

/-- **§ 5 Abs 1 Z 3:** Herrscht jemand wie ein Gesellschafter mit Stimmenmehrheit, auch ohne Beteiligung? Rechte und Sicherheiten, wie sie Kreditverträge üblicherweise vorsehen, zählen nicht.
    * @key p5/abs1/z3 -/
def herrschtOhneAnteil (einfluss : Wertung) (nurUeblicheKreditrechte : Bool) : Wertung := if nurUeblicheKreditrechte then .nein else einfluss

/-- **§ 5 Abs 1:** Ist er schon nach § 5 allein ein erfasster Gesellschafter? Einer der drei Gründe genügt. Bei `nein` können ihn noch die §§ 6 bis 10 erfassen.
    * @key p5/abs1/satz1
    * @key p5/abs1/z1
    * @key p5/abs1/z2
    * @key p5/abs1/z3 -/
def erfasst (kontrolle : Wertung) (hatViertel : Bool) (herrscht : Wertung) : Wertung := Wertung.oder kontrolle (Wertung.oder (Wertung.ofBool hatViertel) herrscht)

/-- Wie weit der Einstieg war, als der Kredit gewährt wurde. -/
inductive Einstieg where
  /-- Er war schon Gesellschafter. -/
  | vollzogen
  /-- Vereinbart, der Kredit hängt unmittelbar damit zusammen. -/
  | vereinbart
  /-- Konkret geplant, aber noch nicht vereinbart. -/
  | geplant
  /-- Nur eine Möglichkeit. -/
  | moeglich
  deriving DecidableEq, Repr

/-- Wonach sich richtet, ob ein künftiger Gesellschafter zählt. -/
inductive Sicht where
  | wortlaut
  | rechtsprechung
  deriving DecidableEq, Repr

/-- **§ 1, OGH RS0133188, RS0132906:** Zählt er beim Kredit schon als Gesellschafter? Eine vereinbarte Beteiligung kann nach dem OGH ausnahmsweise genügen (`offen`). Beim bloß geplanten Einstieg sind die beiden Entscheidungen verschieden streng, daher auch `offen`. -/
def beimKredit (s : Sicht) (e : Einstieg) : Wertung :=
  match e, s with
  | .vollzogen, _ => .ja
  | .moeglich, _ => .nein
  | _, .wortlaut => .nein
  | _, .rechtsprechung => .offen

/-! ## Absprachen und Treuhand (§§ 6, 7) -/

/-- **§ 6:** Ist dieser Kreditgeber erfasst, weil er sich mit anderen abgesprochen hat? Dann zählen die Anteile aller Beteiligten zusammen. Bei nahen Angehörigen und im Konzern wird die Absprache vermutet. Wer keinen Kredit gibt oder selbst nicht Gesellschafter ist, wird nach § 6 nicht erfasst. `anteile`: der eigene und die der anderen.
    * @key p6/t1/satz1
    * @key p6/t1/satz2 -/
def durchAbsprache (gibtKredit istGesellschafter : Bool) (absprache : Wertung) (angehoerigOderKonzern : Bool) (anteile : List Nat) (gesamt : Nat) (gemeinsameKontrolle : Wertung) : Option Wertung :=
  (viertel anteile.sum gesamt).map fun v =>
    Wertung.und (Wertung.ofBool (gibtKredit && istGesellschafter)) (Wertung.und (mitVermutung absprache angehoerigOderKonzern) (Wertung.oder (Wertung.ofBool v) gemeinsameKontrolle))

/-- Rollen bei der Treuhand am Anteil. -/
inductive Rolle where
  | treugeber
  | treuhaender
  deriving DecidableEq, Repr

/-- **§ 7 Abs 1:** Wer gilt als Gesellschafter, wenn ein Treuhänder den Anteil hält? Der Treugeber immer. Der Treuhänder auch, außer die Treuhand steht schriftlich im Kreditvertrag mit der Gesellschaft, nach den Erläuterungen spätestens bei der Gewährung des Kredits.
    * @key p7/abs1/satz1
    * @key p7/abs1/satz2 -/
def giltAlsGesellschafter (r : Rolle) (imKreditvertragOffengelegt : Bool) : Bool :=
  match r with
  | .treugeber => true
  | .treuhaender => !imKreditvertragOffengelegt

/-- **§ 7 Abs 2:** Ein Dritter gibt den Kredit als Treuhänder für einen Gesellschafter. Gilt er als erfasster Gesellschafter? Ja, wenn der Treugeber einer ist. Die Stellung des Treugebers wird ihm zugerechnet, aber nur für das Geld des Treugebers (`zugerechneterTeil`).
    * @key p7/abs2 -/
def kreditTreuhaenderErfasst (selbstErfasst treugeberErfasst : Wertung) : Wertung := Wertung.oder selbstErfasst treugeberErfasst

/-- **§ 7 Abs 2:** Ein Dritter, der selbst nicht erfasst ist, gibt einen Kredit, zum Teil als Treuhänder für einen Gesellschafter. Für welchen Betrag gilt er als erfasst? Nach den Erläuterungen nur für den Teil auf Rechnung des Treugebers, und nur, wenn dieser erfasst ist. Mehr für ihn als der ganze Kredit: kein Ergebnis.
    * @key p7/abs2 -/
def zugerechneterTeil (kredit fuerTreugeber : Nat) (treugeberErfasst : Bool) : Option Nat :=
  if kredit < fuerTreugeber then none else some (if treugeberErfasst then fuerTreugeber else 0)

/-- **§ 7 Abs 2:** Weiß er im Sinn des Gesetzes von der Krise? Das Wissen des Treugebers wird ihm zugerechnet.
    * @key p7/abs2 -/
def wissenDesTreuhaenders (eigenes desTreugebers : Wertung) : Wertung := Wertung.oder eigenes desTreugebers

/-- **§ 7 Abs 3:** Ein erfasster Gesellschafter gibt in der Krise einen Kredit, zum Teil als Treuhänder für einen Dritten. Welcher Betrag ersetzt Eigenkapital? Der Teil des Dritten nicht, wenn die Treuhand schriftlich im Kreditvertrag steht. Mehr für den Dritten als der ganze Kredit: kein Ergebnis.
    * @key p7/abs3 -/
def ersetzenderTeil (kredit fuerDritten : Nat) (imKreditvertragOffengelegt : Bool) : Option Nat :=
  if kredit < fuerDritten then none else some (if imKreditvertragOffengelegt then kredit - fuerDritten else kredit)

/-! ## Verbundene Unternehmen und Konzern (§§ 8, 9) -/

/-- **§ 8 Z 1 bis 3:** Gilt er als Gesellschafter, obwohl er nur mittelbar beteiligt ist? Drei Wege: mittelbare Kontrolle, mittelbar mindestens 33 Prozent, oder er kontrolliert eine Gesellschaft, der mindestens ein Viertel gehört. Unmögliche Zahlen: kein Ergebnis.
    * @key p8/t1
    * @key p8/z1
    * @key p8/z2
    * @key p8/z3 -/
def mittelbarErfasst (kontrolliertMittelbar : Wertung) (anteilMittelbar : Nat) (kontrolliertZwischengesellschaft : Wertung) (anteilZwischengesellschaft gesamt : Nat) : Option Wertung :=
  if gesamt < anteilMittelbar then none
  else (viertel anteilZwischengesellschaft gesamt).map fun v =>
    Wertung.oder kontrolliertMittelbar (Wertung.oder (Wertung.ofBool (decide (33 * gesamt ≤ 100 * anteilMittelbar))) (Wertung.und kontrolliertZwischengesellschaft (Wertung.ofBool v)))

/-- **§ 9 Abs 1 Satz 1, OGH RS0133096, RS0133097:** Liegt eine Weisung vor? Sie muss nach außen erkennbar sein, den Spielraum der Kreditgeberin einengen und für den Kredit zumindest mitursächlich sein.
    * @key p9/abs1/satz1 -/
def weisung (erkennbar engtSpielraumEin mitursaechlich : Wertung) : Wertung := Wertung.und erkennbar (Wertung.und engtSpielraumEin mitursaechlich)

/-- **§ 9 Abs 1 Satz 1, Abs 2:** Gilt die Kreditgeberin als erfasst, weil sie auf Weisung handelt? Beide Firmen gehören zum selben Konzern, oder an beiden ist dieselbe Person oder Gruppe entsprechend beteiligt. Wer anweist, kontrolliert die Kreditgeberin und ist selbst erfasster Gesellschafter der Kreditnehmerin.
    * @key p9/abs1/satz1
    * @key p9/abs1/z1
    * @key p9/abs1/z2
    * @key p9/abs2 -/
def durchKonzern (selberKonzern dieselbePerson weisungErteilt kontrolliertGeberin erfasstBeiNehmerin : Wertung) : Wertung :=
  Wertung.und (Wertung.oder selberKonzern dieselbePerson) (Wertung.und weisungErteilt (Wertung.und kontrolliertGeberin erfasstBeiNehmerin))

/-- Wem die Kreditforderung gegen die Gesellschaft zusteht. -/
inductive Glaeubiger where
  | kreditgeberin
  /-- Das Konzernmitglied, das die Weisung gegeben hat. -/
  | anweisende
  deriving DecidableEq, Repr

/-- **§ 9 Abs 1 Satz 2:** Wie viel muss die Anweisende der Kreditgeberin ersetzen? Die ganze Kreditsumme, aber nur, wenn der Kredit nach § 9 erfasst ist und Eigenkapital ersetzt.
    * @key p9/abs1/s1/satz1 -/
def erstattung (konzernfall ersetzend : Bool) (kredit : Nat) : Nat := if konzernfall && ersetzend then kredit else 0

/-- **§ 9 Abs 1 Satz 3:** Wem gehört die Forderung gegen die Gesellschaft? Mit der Erstattung der Anweisenden.
    * @key p9/abs1/s1/satz2 -/
def forderungBei (erstattet : Bool) : Glaeubiger := if erstattet then .anweisende else .kreditgeberin

/-- **§ 9 Abs 1 Satz 4:** Ist der Anspruch auf Erstattung verjährt? Fünf Jahre ab dem Kredit.
    * @key p9/abs1/s1/satz3 -/
def erstattungVerjaehrt (k : Fristkalender) (kreditGewaehrt klage : Datum) (hemmungBehauptet : Bool) : Wertung := kurzVerjaehrt k kreditGewaehrt klage false hemmungBehauptet

/-! ## Stille Gesellschaft, Kommanditist, Ausnahmen (§§ 10 bis 12) -/

/-- **§ 10 Abs 1, OGH RS0131722:** Ersetzt die stille Einlage Eigenkapital? Wie ein Kredit: Der Stille ist erfasst, und ein Kredit wäre an diesem Tag Eigenkapital ersetzend gewesen.
    * @key p10/abs1
    * @key p10/abs2/s1 -/
def einlageErsetzt (erfassterGesellschafter kreditWaereErsetzend : Wertung) : Wertung := Wertung.und erfassterGesellschafter kreditWaereErsetzend

/-- **§ 10 Abs 2 Satz 1, OGH RS0131724:** Ist ein stiller Gesellschafter erfasst, der sonst nicht beteiligt ist? Der Inhaber ist eine Gesellschaft nach § 4. Der Stille ist mit mindestens einem Viertel am Wert des Unternehmens beteiligt und darf mitbestimmen wie ein Kommanditist, oder er beherrscht sie. Beteiligungen aus der Zeit vor 2004 sind nicht erfasst.
    * @key p10/abs2/satz1
    * @key p10/abs2/z1
    * @key p10/abs2/z2 -/
def stillerErfasst (inhaber : Gesellschaftsart) (erworben : Datum) (anteilAmWert wert : Nat) (mitbestimmung beherrscht : Wertung) : Option Wertung :=
  (viertel anteilAmWert wert).map fun v =>
    if Datum.lt erworben ⟨2004, 1, 1⟩ || !gesellschaftErfasst inhaber then .nein
    else Wertung.oder (Wertung.und (Wertung.ofBool v) mitbestimmung) beherrscht

/-- An wen ein Kommanditist den Kredit gibt. -/
inductive Empfaenger where
  | kommanditgesellschaft
  | komplementaergesellschaft
  deriving DecidableEq, Repr

/-- **§ 11:** Wird der Kredit des Kommanditisten behandelt, als hätte er ihn der Kommanditgesellschaft gegeben? Auch ein Kredit an die Komplementärgesellschaft, wenn kein Mensch unbeschränkt haftet.
    * @key p11/t1 -/
def wieAnDieKG (e : Empfaenger) (menschHaftetUnbeschraenkt : Bool) : Bool :=
  match e with
  | .kommanditgesellschaft => true
  | .komplementaergesellschaft => !menschHaftetUnbeschraenkt

/-- In welchem Rahmen eine Beteiligung gehalten wird. -/
inductive Rahmen where
  /-- Z 1. -/
  | beteiligungsfonds
  /-- Z 2. -/
  | investmentfonds
  /-- Z 3. -/
  | pensionskasse
  /-- Z 4. -/
  | vorsorgekasse
  /-- Z 5: Mittelstandsfinanzierung nach § 6b KStG. -/
  | mittelstandsfinanzierung
  | sonst
  deriving DecidableEq, Repr

/-- **§ 12:** Zählt die Beteiligung überhaupt?
    * @key p12/t1
    * @key p12/z1
    * @key p12/z2
    * @key p12/z3
    * @key p12/z4
    * @key p12/z5 -/
def zaehlt : Rahmen → Bool
  | .sonst => true
  | _ => false

/-! ## Einstieg zur Sanierung (§ 13) -/

/-- Wonach sich richtet, wen § 13 schützt. -/
inductive Sicht13 where
  | wortlaut
  | materialien
  deriving DecidableEq, Repr

/-- **§ 13, OGH RS0132905:** Ist der neue Kredit geschützt? Der Kreditgeber ist in der Krise eingestiegen, wollte dabei schon sanieren, das Konzept war aus damaliger Sicht tauglich, und der Kredit gehört dazu. Nach den Erläuterungen darf er vorher kein erfasster Gesellschafter gewesen sein.
    * @key p13/t1 -/
def sanierungsprivileg (s : Sicht13) (vorherErfasst : Bool) (inDerKriseEingestiegen sanierungszweck tauglichesKonzept neuerKreditImKonzept : Wertung) : Wertung :=
  if s = .materialien && vorherErfasst then .nein
  else Wertung.und inDerKriseEingestiegen (Wertung.und sanierungszweck (Wertung.und tauglichesKonzept neuerKreditImKonzept))

/-- **§§ 1 bis 13:** Ersetzt der Kredit Eigenkapital? Wie `Eigenkapitalersatz.ersetzend`, aber mit allen Wegen, erfasst zu sein (`gesellschafter`), und mit dem Sanierungsprivileg. `eigenmittelregelVerletzt` nur bei Gesellschaften mit besonderen gesetzlichen Eigenmittelregeln (§ 2 Abs 3). Kredit vor dem 1. Jänner 2004: kein Ergebnis (§ 18 Abs 1).
    * @key p18/abs1/satz2 -/
def ersetztEigenkapital (gewaehrt : Datum) (a : Gesellschaftsart) (gesellschafter : Wertung) (k : Kreditart) (vorKriseGewaehrt : Bool) (g : Gesellschaftslage) (e : Erkennbarkeit) (eigenmittelregelVerletzt : Option Bool) (privileg : Wertung) : Option Wertung :=
  if Datum.lt gewaehrt ⟨2004, 1, 1⟩ then none
  else some (Wertung.und (Wertung.ofBool (kreditInDerKrise a k vorKriseGewaehrt g e eigenmittelregelVerletzt)) (Wertung.und gesellschafter privileg.nicht))

/-! ## Beispiele und Sätze -/

/-- **§ 5 Abs 1 Z 2:** 25 von 100 Anteilen genügen, 24 nicht. Auch 2.499 von 10.000 sind zu wenig. -/
theorem ekeg_viertel :
    viertel 25 100 = some true ∧ viertel 24 100 = some false ∧ viertel 2499 10000 = some false ∧ viertel 0 0 = none ∧ viertel 101 100 = none ∧ viertel 100 100 = some true ∧
    erfasst .nein true .nein = .ja ∧ erfasst .nein false .nein = .nein ∧ erfasst .ja false .nein = .ja ∧ erfasst .nein false .ja = .ja ∧ erfasst .nein false .offen = .offen ∧
    herrschtOhneAnteil .ja false = .ja ∧ herrschtOhneAnteil .ja true = .nein := by
  decide

/-- **§ 5 Abs 2:** Jeder der ersten vier Gründe genügt für sich. Mit einem Viertel der Stimmen wird der Einfluss vermutet, außer ein anderer hat gleich viele. Steht das Gegenteil fest, hilft die Vermutung nicht. -/
theorem ekeg_kontrolle :
    kontrollierend ⟨true, false, false, false, .nein⟩ false = .ja ∧ kontrollierend ⟨false, true, false, false, .nein⟩ false = .ja ∧ kontrollierend ⟨false, false, true, false, .nein⟩ false = .ja ∧ kontrollierend ⟨false, false, false, true, .nein⟩ false = .ja ∧
    kontrollierend ⟨false, false, false, false, .offen⟩ true = .ja ∧ kontrollierend ⟨false, false, false, false, .offen⟩ false = .offen ∧ kontrollierend ⟨false, false, false, false, .nein⟩ true = .nein ∧ kontrollierend ⟨false, false, false, false, .ja⟩ false = .ja ∧
    einflussVermutet 25 24 100 = some true ∧ einflussVermutet 24 10 100 = some false ∧ einflussVermutet 30 30 100 = some false ∧ einflussVermutet 60 41 100 = none ∧ einflussVermutet 60 40 100 = some true ∧ einflussVermutet 0 0 0 = none := by
  decide

/-- **§ 1, OGH RS0132906, RS0133188:** Wer den Einstieg erst vereinbart hat, ist nach dem Wortlaut kein Gesellschafter, nach dem OGH kann er es sein. -/
theorem ekeg_kuenftiger_gesellschafter (s : Sicht) :
    beimKredit .wortlaut .vereinbart = .nein ∧ beimKredit .rechtsprechung .vereinbart = .offen ∧ beimKredit .wortlaut .geplant = .nein ∧ beimKredit .rechtsprechung .geplant = .offen ∧
    beimKredit s .vollzogen = .ja ∧ beimKredit s .moeglich = .nein := by
  cases s <;> decide

/-- **§ 6:** Drei Geschwister mit je 10 von 100 Anteilen geben gemeinsam Kredit: erfasst, weil die Absprache vermutet wird. Bei Fremden muss sie feststehen. Wer nur beteiligt ist und nichts leiht, ist nicht erfasst, und auch nicht, wer mit ihnen abgesprochen Geld leiht, aber keinen Anteil hat. -/
theorem ekeg_absprache :
    durchAbsprache true true .offen true [10, 10, 10] 100 .nein = some .ja ∧ durchAbsprache true true .offen false [10, 10, 10] 100 .nein = some .offen ∧ durchAbsprache true true .nein true [10, 10, 10] 100 .nein = some .nein ∧
    durchAbsprache true true .ja false [10, 10] 100 .nein = some .nein ∧ durchAbsprache true true .ja false [10, 10] 100 .ja = some .ja ∧ durchAbsprache false true .ja false [10, 10, 10] 100 .nein = some .nein ∧ durchAbsprache true false .ja false [10, 10, 10] 100 .nein = some .nein ∧ durchAbsprache true true .ja false [60, 50] 100 .nein = none := by
  decide

/-- **§ 7 Abs 1:** Der Treugeber ist immer erfasst. Der Treuhänder entkommt nur mit einem Satz im Kreditvertrag. -/
theorem ekeg_treuhand (o : Bool) :
    giltAlsGesellschafter .treugeber o = true ∧ giltAlsGesellschafter .treuhaender true = false ∧ giltAlsGesellschafter .treuhaender false = true := by
  cases o <;> decide

/-- **§ 7 Abs 2 und 3:** Von 100.000 Euro stammen 40.000 von einem Dritten: Offengelegt ersetzen nur 60.000 Euro Eigenkapital, sonst alles. Leiht umgekehrt ein Fremder das Geld eines erfassten Gesellschafters, zählt er wie dieser, aber nur mit dem Teil, der von diesem kommt. -/
theorem ekeg_treuhandkredit :
    ersetzenderTeil 100000 40000 true = some 60000 ∧ ersetzenderTeil 100000 40000 false = some 100000 ∧ ersetzenderTeil 100000 100000 true = some 0 ∧ ersetzenderTeil 100000 100001 true = none ∧
    zugerechneterTeil 100000 40000 true = some 40000 ∧ zugerechneterTeil 100000 40000 false = some 0 ∧ zugerechneterTeil 100000 100000 true = some 100000 ∧ zugerechneterTeil 100000 100001 true = none ∧
    kreditTreuhaenderErfasst .nein .ja = .ja ∧ kreditTreuhaenderErfasst .nein .nein = .nein ∧ kreditTreuhaenderErfasst .ja .nein = .ja ∧
    wissenDesTreuhaenders .nein .ja = .ja ∧ wissenDesTreuhaenders .ja .nein = .ja ∧ wissenDesTreuhaenders .nein .nein = .nein := by
  decide

/-- **§ 8:** Mittelbar braucht es 33 Prozent. Mit 32 ist man nur erfasst, wenn man eine Firma kontrolliert, der ein Viertel gehört, oder mittelbar das Ganze kontrolliert. -/
theorem ekeg_mittelbar :
    mittelbarErfasst .nein 33 .nein 0 100 = some .ja ∧ mittelbarErfasst .nein 32 .nein 32 100 = some .nein ∧ mittelbarErfasst .nein 20 .ja 25 100 = some .ja ∧ mittelbarErfasst .nein 20 .ja 24 100 = some .nein ∧
    mittelbarErfasst .ja 0 .nein 0 100 = some .ja ∧ mittelbarErfasst .nein 101 .nein 0 100 = none ∧ mittelbarErfasst .nein 0 .ja 101 100 = none ∧ mittelbarErfasst .nein 100 .nein 0 100 = some .ja ∧
    mittelbarErfasst .nein 327 .nein 0 1000 = some .nein ∧ mittelbarErfasst .nein 330 .nein 0 1000 = some .ja := by
  decide

/-- **§ 9 Abs 1 und 2:** Eine Schwesterfirma leiht auf Weisung der Mutter. Fehlt eine der Voraussetzungen, ist sie nicht erfasst. Hat die Mutter nur zugestimmt, liegt keine Weisung vor. -/
theorem ekeg_konzern :
    durchKonzern .ja .nein .ja .ja .ja = .ja ∧ durchKonzern .nein .ja .ja .ja .ja = .ja ∧ durchKonzern .nein .nein .ja .ja .ja = .nein ∧ durchKonzern .ja .nein .nein .ja .ja = .nein ∧
    durchKonzern .ja .nein .ja .nein .ja = .nein ∧ durchKonzern .ja .nein .ja .ja .nein = .nein ∧ durchKonzern .ja .nein .offen .ja .ja = .offen ∧
    weisung .ja .ja .ja = .ja ∧ weisung .ja .nein .ja = .nein ∧ weisung .nein .ja .ja = .nein ∧ weisung .ja .ja .nein = .nein := by
  decide

/-- **§ 9 Abs 1 Satz 2 bis 4:** Die Mutter ersetzt der Schwester den ganzen Kredit und bekommt dafür die Forderung. Kredit vom 10. Juni 2022: einklagbar bis 10. Juni 2027. -/
theorem ekeg_erstattung :
    erstattung true true 100000 = 100000 ∧ erstattung true false 100000 = 0 ∧ erstattung false true 100000 = 0 ∧ forderungBei true = .anweisende ∧ forderungBei false = .kreditgeberin ∧
    erstattungVerjaehrt (argKalender .offen) ⟨2022, 6, 10⟩ ⟨2027, 6, 10⟩ false = .nein ∧ erstattungVerjaehrt (argKalender .offen) ⟨2022, 6, 10⟩ ⟨2027, 6, 11⟩ false = .ja ∧ erstattungVerjaehrt (argKalender .offen) ⟨2022, 6, 10⟩ ⟨2027, 6, 11⟩ true = .offen ∧
    erstattungVerjaehrt (argKalender .offen) ⟨2003, 12, 31⟩ ⟨2027, 6, 11⟩ false = .offen := by
  decide +kernel

/-- **§ 10:** Ein stiller Gesellschafter mit einem Viertel am Unternehmenswert ist nur erfasst, wenn er auch mitbestimmen darf. Beherrscht er die Gesellschaft, kommt es auf den Anteil nicht an. Beteiligungen von vor 2004 bleiben frei. -/
theorem ekeg_stille :
    stillerErfasst .kapitalgesellschaft ⟨2020, 1, 2⟩ 25 100 .ja .nein = some .ja ∧ stillerErfasst .kapitalgesellschaft ⟨2020, 1, 2⟩ 25 100 .nein .nein = some .nein ∧ stillerErfasst .kapitalgesellschaft ⟨2020, 1, 2⟩ 24 100 .ja .nein = some .nein ∧
    stillerErfasst .kapitalgesellschaft ⟨2020, 1, 2⟩ 5 100 .nein .ja = some .ja ∧ stillerErfasst .sonstige ⟨2020, 1, 2⟩ 25 100 .ja .ja = some .nein ∧
    stillerErfasst .kapitalgesellschaft ⟨2003, 12, 31⟩ 25 100 .ja .ja = some .nein ∧ stillerErfasst .kapitalgesellschaft ⟨2004, 1, 1⟩ 25 100 .ja .ja = some .ja ∧ stillerErfasst .kapitalgesellschaft ⟨2020, 1, 2⟩ 101 100 .ja .ja = none ∧
    einlageErsetzt .ja .ja = .ja ∧ einlageErsetzt .ja .nein = .nein ∧ einlageErsetzt .nein .ja = .nein := by
  decide

/-- **§ 11:** Bei der GmbH & Co KG hilft es nicht, das Geld der GmbH zu leihen. Haftet ein Mensch unbeschränkt, gilt das nicht. -/
theorem ekeg_kommanditist (m : Bool) :
    wieAnDieKG .komplementaergesellschaft false = true ∧ wieAnDieKG .komplementaergesellschaft true = false ∧ wieAnDieKG .kommanditgesellschaft m = true := by
  cases m <;> decide

/-- **§ 12:** Beteiligungen von Fonds, Pensions- und Vorsorgekassen zählen nicht. -/
theorem ekeg_ausnahmen :
    zaehlt .beteiligungsfonds = false ∧ zaehlt .investmentfonds = false ∧ zaehlt .pensionskasse = false ∧ zaehlt .vorsorgekasse = false ∧ zaehlt .mittelstandsfinanzierung = false ∧ zaehlt .sonst = true := by
  decide

/-- **§ 13:** Fehlt eine der vier Voraussetzungen, gibt es keinen Schutz. -/
theorem ekeg_privileg (s : Sicht13) :
    sanierungsprivileg s false .ja .ja .ja .ja = .ja ∧ sanierungsprivileg s false .nein .ja .ja .ja = .nein ∧ sanierungsprivileg s false .ja .nein .ja .ja = .nein ∧ sanierungsprivileg s false .ja .ja .nein .ja = .nein ∧
    sanierungsprivileg s false .ja .ja .ja .nein = .nein ∧ sanierungsprivileg s false .ja .ja .offen .ja = .offen := by
  cases s <;> decide

/-- **§ 13:** Stockt ein Gesellschafter mit 30 Prozent in der Krise auf und gibt dazu Kredit, schützt ihn der Wortlaut. Nach den Erläuterungen ist er nicht gemeint. -/
theorem ekeg_privileg_altgesellschafter : sanierungsprivileg .wortlaut true .ja .ja .ja .ja = .ja ∧ sanierungsprivileg .materialien true .ja .ja .ja .ja = .nein := by
  decide

/-- **§§ 1 bis 13:** Ein erfasster Gesellschafter leiht der zahlungsunfähigen GmbH für zwei Jahre Geld: Das ersetzt Eigenkapital, außer § 13 schützt ihn. Bei einer Bank genügt es, dass sie ihre Eigenmittelregeln verletzt. Für Kredite von vor 2004 gibt es kein Ergebnis. -/
theorem ekeg_ergebnis :
    let zahlungsunfaehig : Gesellschaftslage := ⟨true, false, false, false⟩
    let gesund : Gesellschaftslage := ⟨false, false, false, false⟩
    let kredit := fun a ges k vor g regel => ersetztEigenkapital ⟨2026, 3, 2⟩ a ges k vor g ⟨false, false, false⟩ regel
    kredit .kapitalgesellschaft .ja (.geld 730) false zahlungsunfaehig none .nein = some .ja ∧ kredit .kapitalgesellschaft .ja (.geld 730) false zahlungsunfaehig none .ja = some .nein ∧
    kredit .kapitalgesellschaft .nein (.geld 730) false zahlungsunfaehig none .nein = some .nein ∧ kredit .kapitalgesellschaft .offen (.geld 730) false zahlungsunfaehig none .nein = some .offen ∧
    kredit .kapitalgesellschaft .ja (.geld 60) false zahlungsunfaehig none .nein = some .nein ∧ kredit .kapitalgesellschaft .ja (.geld 730) false gesund none .nein = some .nein ∧
    kredit .kapitalgesellschaft .ja (.geld 730) false gesund (some true) .nein = some .ja ∧ kredit .kapitalgesellschaft .ja (.geld 730) false gesund (some false) .nein = some .nein ∧
    kredit .sonstige .ja (.geld 730) false zahlungsunfaehig none .nein = some .nein ∧ kredit .kapitalgesellschaft .ja (.geld 730) true zahlungsunfaehig none .nein = some .nein ∧
    ersetztEigenkapital ⟨2003, 12, 31⟩ .kapitalgesellschaft .ja (.geld 730) false zahlungsunfaehig ⟨false, false, false⟩ none .nein = none ∧
    ersetztEigenkapital ⟨2004, 1, 1⟩ .kapitalgesellschaft .ja (.geld 730) false zahlungsunfaehig ⟨false, false, false⟩ none .nein = some .ja := by
  decide

/-- **§ 5 Abs 1:** Dieses Modul und `Eigenkapitalersatz` geben immer dieselbe Antwort, wenn man den Anteil in Promille angibt: beim Viertel, bei der Frage, ob jemand nach § 5 erfasst ist, und beim Ergebnis für den Kredit ohne das Sanierungsprivileg. -/
theorem ekeg_wie_beteiligung (b : Beteiligung) (hb : b.anteilPromille ≤ 1000) (gewaehrt : Datum) (hd : Datum.lt gewaehrt ⟨2004, 1, 1⟩ = false)
    (a : Gesellschaftsart) (k : Kreditart) (v : Bool) (g : Gesellschaftslage) (e : Erkennbarkeit) (r : Option Bool) :
    viertel b.anteilPromille 1000 = some (decide (250 ≤ b.anteilPromille)) ∧
    erfasst (.ofBool b.kontrollierend) (decide (250 ≤ b.anteilPromille)) (.ofBool b.beherrschenderEinfluss) = .ofBool (gesellschafterErfasst b) ∧
    ersetztEigenkapital gewaehrt a (.ofBool (gesellschafterErfasst b)) k v g e r .nein = some (.ofBool (ersetzend a b k v g e r)) := by
  refine ⟨?_, ?_, ?_⟩
  · have h1 : ¬ 1000 < b.anteilPromille := by omega
    have h2 : (1000 ≤ 4 * b.anteilPromille) = (250 ≤ b.anteilPromille) := propext (by omega)
    simp [viertel, h1, h2]
  · unfold erfasst gesellschafterErfasst
    cases b.kontrollierend <;> cases b.beherrschenderEinfluss <;> cases decide (250 ≤ b.anteilPromille) <;> rfl
  · unfold ersetztEigenkapital ersetzend
    rw [hd]
    cases gesellschafterErfasst b <;> cases kreditInDerKrise a k v g e r <;> rfl

end AustrianLawLean.EKEG.Gesellschafter
