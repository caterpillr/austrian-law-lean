import AustrianLawLean.KSchG.Ruecktrittsfolgen
import AustrianLawLean.ZPO.UebergangRegel
import AustrianLawLean.ZPO.Revisionszulaessigkeit502

/-!
# Schadenersatz nach einem Kartell oder Missbrauch (§§ 37a bis 37e KartG)

Fassung: RIS, Kartellgesetz 2005 (Gesetzesnummer `20004174`), geltende Fassung am 25. Dezember 2026, CC BY 4.0. § 37a (`NOR40236044`), § 37b (`NOR40192517`), § 37c (`NOR40192518`), § 37d (`NOR40192519`), § 37e (`NOR40192520`). Für alte Schäden wird auch § 37a in der Fassung vom 1. März 2013 (`NOR40146424`) gerechnet.

* **Wer schuldhaft gegen Wettbewerbsrecht verstößt,** muss den Schaden ersetzen, auch den entgangenen Gewinn und Zinsen ab dem Tag, an dem der Schaden eingetreten ist.
* **Bei einem Kartell zwischen Wettbewerbern** wird vermutet, dass es einen Schaden verursacht hat. Wie hoch er ist, muss das Gericht klären.
* **Alle Beteiligten haften gemeinsam.** Man kann von jedem den ganzen Schaden verlangen.
* **Zwei Ausnahmen:** Manche kleine und mittlere Unternehmen und der Kronzeuge haften nur ihren eigenen Abnehmern und Lieferanten.

Verjährung und Vergleich rechnet `KartG.SchadenVergleichVerjaehrung`, die Weitergabe des Schadens `KartG.Schadensueberwaelzung`, die Beweismittel `KartG.SchadenBeweismittel`.

## Rechtsprechung

Abfrage am 25. Dezember 2026 nach Norm und im Volltext zu §§ 37a bis 37e (Justiz, VwGH, VfGH). 3 Ob 76/26m, 4 Ob 24/24v, OLG Wien 5 R 191/23d und EuGH C-191/25 sind im Volltext gelesen.

* **OGH 3 Ob 76/26m** (2. Juni 2026, nach EuGH C-191/25): § 37d gilt für jede Klage ab dem 27. Dezember 2016, auch wenn der Schaden älter ist. Siehe Spannungen.
* **OGH RS0135540** (4 Ob 24/24v, zu § 37a in der Fassung von 2013): Das Gesetz nimmt »Teilnehmer an kartellrechtswidrigem Verhalten nicht kategorisch vom Schutzzweck der Norm aus«. Im Fall klagten Franchisenehmer die Franchisegeberin.
* **OGH 4 Ob 24/24v:** Das Kartellverbot ist ein Schutzgesetz. Wer es verletzt, muss beweisen, dass ihn kein leichtes Verschulden trifft; grobe Fahrlässigkeit muss beweisen, »der sich darauf beruft«.
* **OLG Linz 4 R 139/24z:** Die Vermutung des § 37c Abs 2 gilt »nur für den Ersatz von Schäden, die nach dem 26. Dezember 2016 entstanden sind«.
* **OLG Wien 5 R 191/23d** (zur Zulassung einer Nebenintervention): § 37e Abs 4 enthält »keinen generellen Ausschluss des Regressanspruches gegen den Kronzeugen, sondern lediglich eine Deckelung«.

**Materialien** (Auslegungshilfe): ErläutRV 1522 BlgNR XXV. GP zu §§ 37a bis 37e. Kronzeuge ist nur, wem die Geldbuße ganz erlassen wurde. Verstöße gegen die Regeln für Zusammenschlüsse sind ausgenommen.

## Spannungen

### Zinsen gibt es auch für alte Schäden schon ab dem Schaden, obwohl das Gesetz sie erst für Schäden ab 27. Dezember 2016 vorsieht
**Art:** Unionsrecht

**Wortlaut:** § 86 Abs 9: „Die §§ 37a bis 37g in der Fassung des Bundesgesetzes BGBl. I Nr. 56/2017 sind auf den Ersatz von Schäden anzuwenden, die nach dem 26. Dezember 2016 entstanden sind.“ (`NOR40277140`)

**Rechtsprechung:** OGH 3 Ob 76/26m, 2. Juni 2026: »Die nationalen Übergangsregelungen zum Inkrafttreten des § 37d Abs 2 KartG« haben »unangewendet zu bleiben«.

**Modell:** `zinsen37d` folgt der Rechtsprechung, wenn das Kartellrecht der EU verletzt ist und die Klage ab 27. Dezember 2016 eingebracht wurde. `kartg_zinsen_alte_schaeden` zeigt den Unterschied zum Wortlaut. Ob dasselbe gilt, wenn nur österreichisches Kartellrecht verletzt ist, ist `offen`.

### Den entgangenen Gewinn gibt es wohl auch für alte Schäden schon bei leichter Fahrlässigkeit, obwohl das Gesetz das erst für Schäden ab 27. Dezember 2016 vorsieht
**Art:** Unionsrecht

**Wortlaut:** § 86 Abs 9: „Die §§ 37a bis 37g in der Fassung des Bundesgesetzes BGBl. I Nr. 56/2017 sind auf den Ersatz von Schäden anzuwenden, die nach dem 26. Dezember 2016 entstanden sind.“ (`NOR40277140`) Für ältere Schäden gibt es den entgangenen Gewinn danach nur bei grobem Verschulden (§ 1324 ABGB).

**Rechtsprechung:** Entschieden ist das zum Gewinn nicht: OGH 3 Ob 76/26m betraf nur Zinsen. Der EuGH sagt in der Vorabentscheidung dazu (C-191/25, Rn 40 und 45), dass Art. 3 Abs. 2 der Richtlinie 2014/104 nur seine frühere Rechtsprechung festschreibt; diese umfasst »den Ersatz des entgangenen Gewinns«. Ein Übergangsrecht darf das nicht hinausschieben.

**Modell:** `gewinnErsetzt` überträgt das auf den Gewinn, wenn das Kartellrecht der EU verletzt ist und die Klage ab 27. Dezember 2016 eingebracht wurde. `kartg_gewinn_alte_schaeden` zeigt den Unterschied zum Wortlaut (`gewinnWortlaut`). Bei rein österreichischen Fällen ist es ohne grobes Verschulden `offen`.

## Befunde

* **Ein verbotener Zusammenschluss ist kein Verstoß im Sinn dieses Abschnitts** (`kartg_schaden_verstoss`).
* **Die Vermutung hilft nur beim Ob, nicht bei der Höhe,** und nur bei Kartellen zwischen Wettbewerbern (`kartg_schaden_vermutung`).
* **Die Ausnahme für kleine und mittlere Unternehmen ist eng** (`kartg_haftung_kmu`): Der Marktanteil muss immer unter 5 % gelegen sein, und die volle Haftung müsste das Unternehmen vernichten.
* **Der Kronzeuge muss trotzdem für alle zahlen,** wenn die anderen nicht vollständig zahlen können (`kartg_haftung_kronzeuge`).
* **Eine nur gemilderte Geldbuße macht nicht zum Kronzeugen** (`kartg_haftung_kronzeuge`).

## Auslegung

* **§ 37b Z 1:** Ausländisches Kartellrecht aus der EU und dem EWR zählt, wenn es dasselbe Ziel verfolgt wie Art. 101 und 102 AEUV und neben diesen angewandt wird. Strafnormen gegen Menschen zählen nicht, außer sie sollen die Regeln für Unternehmen durchsetzen.
* **§ 37c Abs 2:** Widerlegt ist die Vermutung erst, wenn das Kartellmitglied beweist, dass kein Schaden entstanden ist. Zweifel daran genügen nicht.
* **§ 37d Abs 2:** § 1333 ABGB führt zu den gesetzlichen Zinsen von 4 % im Jahr; sie laufen für jeden Schaden einzeln (3 Ob 76/26m).
* **§ 37e Abs 2 Z 1:** „weniger als 250 Personen“ schließt 250 aus, „höchstens 50 Mio. Euro“ schließt 50 Millionen ein. Die Zahlen sind für das Unternehmen im Sinn der Empfehlung 2003/361/EG einzugeben, also samt den Partnern und verbundenen Unternehmen, die dort mitzählen.
* **§ 37e Abs 4 Satz 3:** Die Grenze gilt nur für Schäden, die Abnehmern oder Lieferanten der Beteiligten entstanden sind. Für andere Geschädigte bleibt es bei der Verantwortung (Erläuterungen zu Abs 4).

## Zeitlicher Bereich

* §§ 37a bis 37g gelten für Schäden, die ab 27. Dezember 2016 entstanden sind (§ 86 Abs 9). Für ältere Schäden gibt es für jede Funktion ein eigenes Ergebnis: Den Ersatz selbst gab es schon vorher, die Vermutung, die Grenze für den Rückersatz und die Ausnahmen des § 37e nicht (`none`). Mehrere Schädiger haften dann nach dem ABGB (`ABGB.SchadenMehrere`).
* § 37a Abs 1 in der Fassung von 2013 gilt für Verstöße ab 1. März 2013, wenn der Schaden vor dem 27. Dezember 2016 entstanden ist (§ 86 Abs 4 und 9).

## Nicht modelliert

* @nicht-modelliert p37a/abs1: Umschreibt nur den Inhalt des Abschnitts.
* @nicht-modelliert p37a/abs2: Nennt nur die umgesetzte Richtlinie.
* @nicht-modelliert p37a/abs3: Verweist auf § 37k und § 37m; gerechnet in `KartG.SchadenBeweismittel`.
* @nicht-modelliert p37b/t1/satz1: Leitet nur die Begriffe ein.
* @nicht-modelliert p37b/z2: Rechtsverletzer ist der Unternehmer oder die Unternehmensvereinigung, die den Verstoß begangen hat.
* @nicht-modelliert p37b/z3, p37b/z4, p37b/z5: Was Wettbewerbsbehörde, Kronzeugenerklärung und Vergleichsausführung bedeuten; gebraucht in `KartG.SchadenBeweismittel` und `KartG.SchadenVergleichVerjaehrung`.
* @nicht-modelliert p37e/abs4/satz2: Welche Umstände die Verantwortung bestimmen; der Anteil ist eine Eingabe.
* Wie hoch der Schaden ist.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 37a bis 37e KartG, OGH 3 Ob 76/26m, EuGH C-191/25, OGH RS0135540, 4 Ob 24/24v, OLG Wien 5 R 191/23d, OLG Linz 4 R 139/24z (Schadenersatz nach Kartell oder Missbrauch, Vermutung, Zinsen, gemeinsame Haftung, Kronzeuge, Rückersatz) | `kartg_schaden_verstoss`, `kartg_abnehmer`, `kartg_schaden_haftung`, `kartg_schaden_vermutung`, `kartg_zinsen_ab_schaden`, `kartg_zinsen_alte_schaeden`, `kartg_entgangener_gewinn`, `kartg_gewinn_alte_schaeden`, `kartg_haftung_solidarisch`, `kartg_haftung_kmu`, `kartg_haftung_kronzeuge`, `kartg_rueckersatz_kronzeuge`, `kartg_rueckersatz_begrenzt`

namespace AustrianLawLean.KartG.Schadenersatz

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Wertung.Wertung (und oder nicht ofBool)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)
open AustrianLawLean.ZPO.UebergangRegel (KalenderTag kt)
open AustrianLawLean.ZPO.Revisionszulaessigkeit502 (folgeWenn)
open AustrianLawLean.KSchG.Ruecktrittsfolgen (gesetzlicheZinsenCent)

/-! ## Begriffe (§ 37b) -/

/-- Wogegen verstoßen wurde. -/
inductive Verstoss where
  /-- Kartellverbot (§ 1). -/
  | kartell
  /-- Missbrauch einer marktbeherrschenden Stellung (§ 5). -/
  | missbrauch
  /-- Verbotene Vergeltung (§ 6). -/
  | vergeltung
  /-- Art. 101 oder 102 AEUV. -/
  | unionsrecht
  /-- Recht eines Staats der EU oder des EWR. `gleichesZiel`: Es verfolgt überwiegend dasselbe Ziel wie Art. 101 und 102 AEUV. `parallel`: Es wird nach Art. 3 Abs. 1 der Verordnung (EG) Nr. 1/2003 neben dem EU-Recht angewandt. `strafnormGegenMenschen`: Es droht Menschen Strafen an. `dientUnternehmensregeln`: Diese Strafen sollen die Regeln für Unternehmen durchsetzen. -/
  | anderesRecht (gleichesZiel parallel strafnormGegenMenschen dientUnternehmensregeln : Wertung)
  /-- Regeln für Zusammenschlüsse, zum Beispiel das Verbot, sie vor der Freigabe durchzuführen (§ 17). -/
  | zusammenschluss
  deriving DecidableEq, Repr

/-- § 37b Z 1: Ist das eine Wettbewerbsrechtsverletzung im Sinn dieses Abschnitts?
    * @key p37b/z1 -/
def Verstoss.erfasst : Verstoss → Wertung
  | .kartell | .missbrauch | .vergeltung | .unionsrecht => .ja
  | .anderesRecht ziel parallel straf dient => und (und ziel parallel) (oder (nicht straf) dient)
  | .zusammenschluss => .nein

/-- Kartell, Missbrauch und verbotene Vergeltung zählen, ein vorzeitig durchgeführter Zusammenschluss nicht. Ausländisches Kartellrecht zählt nur, wenn beide Bedingungen erfüllt sind; Strafnormen gegen Menschen nur, wenn sie die Regeln für Unternehmen durchsetzen sollen. -/
theorem kartg_schaden_verstoss :
    [Verstoss.kartell, .missbrauch, .vergeltung, .unionsrecht].map (·.erfasst) = [.ja, .ja, .ja, .ja] ∧ Verstoss.zusammenschluss.erfasst = .nein ∧
    (Verstoss.anderesRecht .ja .ja .nein .nein).erfasst = .ja ∧ (Verstoss.anderesRecht .nein .ja .nein .nein).erfasst = .nein ∧ (Verstoss.anderesRecht .ja .nein .nein .nein).erfasst = .nein ∧
    (Verstoss.anderesRecht .ja .ja .ja .nein).erfasst = .nein ∧ (Verstoss.anderesRecht .ja .ja .ja .ja).erfasst = .ja ∧ (Verstoss.anderesRecht .ja .offen .nein .nein).erfasst = .offen := by
  decide

/-- Von wem jemand die Ware oder Dienstleistung hat. -/
inductive Bezug where
  /-- Unmittelbar von jemandem, der den Verstoß begangen hat. -/
  | vomRechtsverletzer
  /-- Von einem unmittelbaren Abnehmer oder von einem, der danach in der Kette kommt. -/
  | vonAbnehmer
  /-- Von jemand anderem, zum Beispiel von einem Konkurrenten, der am Verstoß nicht beteiligt war. -/
  | vonAnderem
  deriving DecidableEq, Repr

/-- Was jemand gekauft hat. -/
inductive Ware where
  /-- Die Ware oder Dienstleistung, um die es beim Verstoß ging. -/
  | betroffen
  /-- Etwas, das diese Ware enthält oder aus ihr entstanden ist. -/
  | enthaeltBetroffene
  /-- Etwas anderes. -/
  | andere
  deriving DecidableEq, Repr

/-- In welcher Beziehung ein Geschädigter zu den Beteiligten steht. -/
inductive Abnehmer where
  | unmittelbar
  | mittelbar
  | keiner
  | offen
  deriving DecidableEq, Repr

/-- § 37b Z 6 und 7: Ist jemand unmittelbarer oder mittelbarer Abnehmer? Verkauft ein Beteiligter selbst etwas, das die betroffene Ware enthält, passt keine der zwei Umschreibungen genau (`offen`).
    * @key p37b/z6, p37b/z7 -/
def Bezug.abnehmer : Bezug → Ware → Abnehmer
  | .vomRechtsverletzer, .betroffen => .unmittelbar
  | .vonAbnehmer, .betroffen | .vonAbnehmer, .enthaeltBetroffene => .mittelbar
  | .vomRechtsverletzer, .enthaeltBetroffene => .offen
  | _, _ => .keiner

/-- Wer den teuren Zement beim Kartellmitglied kauft, ist unmittelbarer Abnehmer. Wer beim Händler Zement oder daraus gemachten Beton kauft, ist mittelbarer Abnehmer. Wer bei einem unbeteiligten Hersteller kauft, ist keines von beiden. Verkauft das Kartellmitglied selbst Beton aus seinem Zement, ist es offen. -/
theorem kartg_abnehmer :
    Bezug.vomRechtsverletzer.abnehmer .betroffen = .unmittelbar ∧ Bezug.vonAbnehmer.abnehmer .betroffen = .mittelbar ∧ Bezug.vonAbnehmer.abnehmer .enthaeltBetroffene = .mittelbar ∧ Bezug.vonAbnehmer.abnehmer .andere = .keiner ∧
    Bezug.vonAnderem.abnehmer .betroffen = .keiner ∧ Bezug.vomRechtsverletzer.abnehmer .andere = .keiner ∧ Bezug.vomRechtsverletzer.abnehmer .enthaeltBetroffene = .offen := by
  decide

/-! ## Haftung (§ 37c) -/

/-- § 37c Abs 1, für ältere Schäden § 37a Abs 1 in der Fassung von 2013 und davor das allgemeine Schadenersatzrecht (4 Ob 24/24v): Muss jemand den Schaden ersetzen? `schuldhaft`: Leichte Fahrlässigkeit genügt; sie wird vermutet. `verursacht`: Der Verstoß hat den Schaden verursacht.
    * @key p37c/abs1 -/
def haftet (v : Verstoss) (schuldhaft verursacht : Wertung) : Ausgang := folgeWenn (und v.erfasst (und schuldhaft verursacht))

/-- Ersatz gibt es nur, wenn alles zusammenkommt: ein erfasster Verstoß, Verschulden und ein Schaden, der daraus entstanden ist. -/
theorem kartg_schaden_haftung :
    haftet .kartell .ja .ja = .besteht ∧ haftet .kartell .nein .ja = .nichtGeregelt ∧ haftet .missbrauch .ja .nein = .nichtGeregelt ∧ haftet .zusammenschluss .ja .ja = .nichtGeregelt ∧ haftet .unionsrecht .ja .offen = .offen := by
  decide

/-- § 37c Abs 2: Ist davon auszugehen, dass das Kartell einen Schaden verursacht hat? `zwischenWettbewerbern`: Die Beteiligten sind Wettbewerber. `gegenteilBewiesen`: Es steht fest, dass kein Schaden entstanden ist. `none`: Schaden vor dem 27. Dezember 2016; dafür gilt die Vermutung nicht.
    * @key p37c/abs2/satz1, p37c/abs2/satz2 -/
def schadenVermutet (schaden : KalenderTag) (kartell zwischenWettbewerbern gegenteilBewiesen : Wertung) : Option Ausgang :=
  if schaden.val.lt (kt 2016 12 27).val then none else some (folgeWenn (und (und kartell zwischenWettbewerbern) (nicht gegenteilBewiesen)))

/-- Haben Konkurrenten Preise abgesprochen, wird ein Schaden vermutet, bis das Gegenteil bewiesen ist. Bei einer Absprache zwischen Hersteller und Händler gilt die Vermutung nicht, ebenso wenig für Schäden bis 26. Dezember 2016. -/
theorem kartg_schaden_vermutung :
    schadenVermutet (kt 2016 12 27) .ja .ja .nein = some .besteht ∧ schadenVermutet (kt 2020 5 4) .ja .ja .ja = some .nichtGeregelt ∧ schadenVermutet (kt 2020 5 4) .ja .nein .nein = some .nichtGeregelt ∧ schadenVermutet (kt 2020 5 4) .nein .ja .nein = some .nichtGeregelt ∧
    schadenVermutet (kt 2020 5 4) .ja .ja .offen = some .offen ∧ schadenVermutet (kt 2016 12 26) .ja .ja .nein = none := by
  decide

/-! ## Entgangener Gewinn und Zinsen (§ 37d) -/

/-- Gilt § 37d? `eu`: Der Verstoß verletzt auch Art. 101 oder 102 AEUV. Dann genügt nach 3 Ob 76/26m, dass die Klage ab 27. Dezember 2016 eingebracht wurde. Sonst muss nach § 86 Abs 9 der Schaden ab diesem Tag entstanden sein; ob das bei rein österreichischen Fällen bleibt, ist `offen`. -/
def gilt37d (schaden klage : KalenderTag) (eu : Wertung) : Wertung :=
  if (kt 2016 12 27).val.le schaden.val then .ja
  else if klage.val.lt (kt 2016 12 27).val then .nein
  else match eu with | .ja => .ja | _ => .offen

/-- Ab wann die gesetzlichen Zinsen laufen. -/
inductive Zinsbeginn where
  /-- Ab dem Tag, an dem der Schaden eingetreten ist. -/
  | schadenseintritt
  /-- Nicht aus dem Kartellgesetz zu entnehmen. -/
  | nichtGeregelt
  | offen
  deriving DecidableEq, Repr

/-- § 37d Abs 2, für Verstöße ab 1. März 2013 ebenso § 37a Abs 1 Satz 4 in der damaligen Fassung: Ab wann ist zu verzinsen? `verstoss`: der Tag des Verstoßes.
    * @key p37d/abs2 -/
def zinsen37d (verstoss schaden klage : KalenderTag) (eu : Wertung) : Zinsbeginn :=
  if (kt 2013 3 1).val.le verstoss.val then .schadenseintritt
  else match gilt37d schaden klage eu with
    | .ja => .schadenseintritt
    | .nein => .nichtGeregelt
    | .offen => .offen

/-- Der Wortlaut der Übergangsregeln (§ 86 Abs 4 und 9), ohne die Rechtsprechung. -/
def zinsenWortlaut (verstoss schaden : KalenderTag) : Zinsbeginn :=
  if (kt 2013 3 1).val.le verstoss.val || (kt 2016 12 27).val.le schaden.val then .schadenseintritt else .nichtGeregelt

/-- Ein Lkw-Kartell bis 2011, Kauf 2008, Klage 2021: Der OGH sprach Zinsen schon ab dem Kauf zu, nach dem Wortlaut gäbe es sie dafür nicht. Bei einer Klage bis 26. Dezember 2016 hilft das nicht. War nur österreichisches Recht verletzt, ist es offen. -/
theorem kartg_zinsen_alte_schaeden :
    zinsen37d (kt 2008 4 1) (kt 2008 4 1) (kt 2021 1 13) .ja = .schadenseintritt ∧ zinsenWortlaut (kt 2008 4 1) (kt 2008 4 1) = .nichtGeregelt ∧
    zinsen37d (kt 2008 4 1) (kt 2008 4 1) (kt 2016 12 26) .ja = .nichtGeregelt ∧ zinsen37d (kt 2008 4 1) (kt 2008 4 1) (kt 2016 12 27) .ja = .schadenseintritt ∧
    zinsen37d (kt 2008 4 1) (kt 2008 4 1) (kt 2021 1 13) .nein = .offen ∧ zinsen37d (kt 2008 4 1) (kt 2008 4 1) (kt 2021 1 13) .offen = .offen ∧
    zinsen37d (kt 2013 2 28) (kt 2016 12 26) (kt 2016 12 26) .ja = .nichtGeregelt ∧ zinsen37d (kt 2013 3 1) (kt 2013 3 1) (kt 2016 12 26) .nein = .schadenseintritt ∧ zinsen37d (kt 2013 2 28) (kt 2016 12 27) (kt 2018 1 8) .nein = .schadenseintritt ∧
    zinsenWortlaut (kt 2013 3 1) (kt 2013 3 1) = .schadenseintritt ∧ zinsenWortlaut (kt 2013 2 28) (kt 2016 12 27) = .schadenseintritt ∧ zinsenWortlaut (kt 2013 2 28) (kt 2016 12 26) = .nichtGeregelt := by
  decide

/-- Wer am 2. März 2020 um 10.000 Euro zu viel bezahlt hat, bekommt bei Zahlung ein Jahr später 400 Euro Zinsen dazu, nach fünf Jahren 2.000 Euro. -/
theorem kartg_zinsen_ab_schaden :
    zinsen37d (kt 2020 3 2) (kt 2020 3 2) (kt 2023 6 1) .nein = .schadenseintritt ∧ gesetzlicheZinsenCent 1000000 365 = 40000 ∧ gesetzlicheZinsenCent 1000000 (5 * 365) = 200000 := by
  decide

/-- § 37d Abs 1: Ist auch der entgangene Gewinn zu ersetzen? Wenn § 37d nicht gilt, kommt es auf das allgemeine Recht an: Dort gibt es ihn bei grobem Verschulden (`grob`), das der Geschädigte beweisen muss (4 Ob 24/24v, zu Verträgen vor 2013).
    * @key p37d/abs1 -/
def gewinnErsetzt (schaden klage : KalenderTag) (eu grob : Wertung) : Ausgang :=
  match gilt37d schaden klage eu with
  | .ja => .besteht
  | .nein => folgeWenn grob
  | .offen => if grob = .ja then .besteht else .offen

/-- Den entgangenen Gewinn gibt es auch bei leichter Fahrlässigkeit. Für alte Schäden ohne § 37d braucht es grobes Verschulden. -/
theorem kartg_entgangener_gewinn :
    gewinnErsetzt (kt 2020 3 2) (kt 2023 6 1) .nein .nein = .besteht ∧ gewinnErsetzt (kt 2012 3 2) (kt 2021 1 13) .ja .nein = .besteht ∧ gewinnErsetzt (kt 2012 3 2) (kt 2015 6 1) .ja .nein = .nichtGeregelt ∧
    gewinnErsetzt (kt 2012 3 2) (kt 2015 6 1) .ja .ja = .besteht ∧ gewinnErsetzt (kt 2012 3 2) (kt 2021 1 13) .nein .nein = .offen ∧ gewinnErsetzt (kt 2012 3 2) (kt 2021 1 13) .nein .ja = .besteht := by
  decide

/-- Der Wortlaut des § 86 Abs 9, ohne die Rechtsprechung: Für Schäden vor dem 27. Dezember 2016 kommt es auf grobes Verschulden an. -/
def gewinnWortlaut (schaden : KalenderTag) (grob : Wertung) : Ausgang := if (kt 2016 12 27).val.le schaden.val then .besteht else folgeWenn grob

/-- Ein Schaden von 2012, Klage 2021, leichte Fahrlässigkeit: Nach dem Wortlaut gäbe es den entgangenen Gewinn nicht, nach der Rechtsprechung des EuGH zum gleichen Artikel der Richtlinie schon. -/
theorem kartg_gewinn_alte_schaeden :
    gewinnErsetzt (kt 2012 3 2) (kt 2021 1 13) .ja .nein = .besteht ∧ gewinnWortlaut (kt 2012 3 2) .nein = .nichtGeregelt ∧ gewinnWortlaut (kt 2016 12 26) .nein = .nichtGeregelt ∧ gewinnWortlaut (kt 2016 12 26) .ja = .besteht ∧ gewinnWortlaut (kt 2016 12 27) .nein = .besteht := by
  decide

/-! ## Mehrere Beteiligte (§ 37e) -/

/-- Größe und Marktanteil eines Unternehmens, wie sie § 37e Abs 2 abfragt. -/
structure Kmu where
  /-- Zahl der Beschäftigten. -/
  beschaeftigte : Nat
  /-- Jahresumsatz in Cent. -/
  umsatzCent : Nat
  /-- Jahresbilanzsumme in Cent. -/
  bilanzsummeCent : Nat
  /-- Höchster Marktanteil während des Verstoßes, in Hundertstel Prozent (500 sind 5 %). -/
  hoechsterMarktanteil : Nat
  /-- Die volle Haftung gefährdet die wirtschaftliche Lebensfähigkeit unwiederbringlich. -/
  lebensfaehigkeitGefaehrdet : Wertung
  /-- Sie entwertet auch das ganze Vermögen des Unternehmens. -/
  vermoegenEntwertet : Wertung
  /-- Das Unternehmen hat den Verstoß organisiert. -/
  organisiert : Wertung
  /-- Es hat andere gezwungen mitzumachen. -/
  andereGezwungen : Wertung
  /-- Eine Wettbewerbsbehörde hat schon früher einen anderen Verstoß festgestellt. -/
  wiederholt : Bool
  deriving DecidableEq, Repr

/-- § 37e Abs 2 Z 1: Ist es ein kleines oder mittleres Unternehmen?
    * @key p37e/abs2/z1 -/
def Kmu.klein (k : Kmu) : Bool := decide (k.beschaeftigte < 250) && (decide (k.umsatzCent ≤ 5000000000) || decide (k.bilanzsummeCent ≤ 4300000000))

/-- § 37e Abs 2: Haftet das Unternehmen nur den eigenen Abnehmern und Lieferanten?
    * @key p37e/abs2/z2, p37e/abs2/z3, p37e/abs2/satz1, p37e/abs2/s1 -/
def Kmu.beguenstigt (k : Kmu) : Wertung :=
  und (ofBool (k.klein && decide (k.hoechsterMarktanteil < 500) && !k.wiederholt)) (und (und k.lebensfaehigkeitGefaehrdet k.vermoegenEntwertet) (nicht (oder k.organisiert k.andereGezwungen)))

/-- Eine Tischlerei mit 40 Beschäftigten, 6 Millionen Euro Umsatz und 2 % Marktanteil, die der volle Schaden vernichten würde. -/
def tischlerei : Kmu := ⟨40, 600000000, 300000000, 200, .ja, .ja, .nein, .nein, false⟩

/-- Die Tischlerei haftet nur ihren eigenen Kunden und Lieferanten. Die Ausnahme fällt weg, sobald eine Bedingung fehlt: ab 250 Beschäftigten, wenn Umsatz und Bilanzsumme beide zu hoch sind, ab 5 % Marktanteil, wenn die volle Haftung verkraftbar ist, oder wenn sie das Kartell organisiert, andere gezwungen oder schon einmal gegen Kartellrecht verstoßen hat. -/
theorem kartg_haftung_kmu :
    tischlerei.beguenstigt = .ja ∧ { tischlerei with beschaeftigte := 249 }.beguenstigt = .ja ∧ { tischlerei with beschaeftigte := 250 }.beguenstigt = .nein ∧
    { tischlerei with umsatzCent := 5000000001 }.beguenstigt = .ja ∧ { tischlerei with bilanzsummeCent := 4300000001 }.beguenstigt = .ja ∧ { tischlerei with umsatzCent := 5000000001, bilanzsummeCent := 4300000001 }.beguenstigt = .nein ∧
    { tischlerei with umsatzCent := 5000000000, bilanzsummeCent := 4300000001 }.beguenstigt = .ja ∧ { tischlerei with umsatzCent := 5000000001, bilanzsummeCent := 4300000000 }.beguenstigt = .ja ∧
    { tischlerei with hoechsterMarktanteil := 499 }.beguenstigt = .ja ∧ { tischlerei with hoechsterMarktanteil := 500 }.beguenstigt = .nein ∧
    { tischlerei with lebensfaehigkeitGefaehrdet := .nein }.beguenstigt = .nein ∧ { tischlerei with vermoegenEntwertet := .nein }.beguenstigt = .nein ∧ { tischlerei with organisiert := .ja }.beguenstigt = .nein ∧ { tischlerei with andereGezwungen := .ja }.beguenstigt = .nein ∧ { tischlerei with wiederholt := true }.beguenstigt = .nein ∧ { tischlerei with andereGezwungen := .offen }.beguenstigt = .offen := by
  decide

/-- § 37e Abs 3: Ist jemand Kronzeuge? `geheimesKartell`: Es war ein geheimes Kartell zwischen Wettbewerbern. `freiwilligOffengelegt`: Er hat seine Kenntnis und seine Beteiligung freiwillig einer Wettbewerbsbehörde offengelegt. `ganzErlassen`: Dafür wurde ihm die Geldbuße ganz erlassen; eine Milderung genügt nicht.
    * @key p37e/abs3 -/
def kronzeuge (geheimesKartell freiwilligOffengelegt : Wertung) (ganzErlassen : Bool) : Wertung := und (und geheimesKartell freiwilligOffengelegt) (ofBool ganzErlassen)

/-- In welcher Rolle ein Beteiligter in Anspruch genommen wird. -/
inductive Rolle where
  /-- Weder Kronzeuge noch nach Abs 2 begünstigt. -/
  | gewoehnlich
  /-- Kleines oder mittleres Unternehmen; `beguenstigt` nach `Kmu.beguenstigt`. -/
  | kmu (beguenstigt : Wertung)
  /-- Kronzeuge; `istKronzeuge` nach `kronzeuge`. `andereZahlenNicht`: Der Geschädigte kann von den anderen keinen vollständigen Ersatz erlangen. -/
  | kronzeuge (istKronzeuge andereZahlenNicht : Wertung)
  deriving DecidableEq, Repr

/-- § 37e Abs 1 bis 3: Haftet dieser Beteiligte dem Geschädigten für den ganzen Schaden? `gemeinschaftlich`: Die Beteiligten haben den Verstoß gemeinsam begangen. `eigenerKunde`: Der Geschädigte ist sein eigener unmittelbarer oder mittelbarer Abnehmer oder Lieferant. `none`: Schaden vor dem 27. Dezember 2016.
    * @key p37e/abs1 -/
def Rolle.haftetVoll (r : Rolle) (schaden : KalenderTag) (gemeinschaftlich eigenerKunde : Wertung) : Option Ausgang :=
  if schaden.val.lt (kt 2016 12 27).val then none else
  some (match gemeinschaftlich with
  | .nein => .nichtGeregelt
  | .offen => .offen
  | .ja =>
    let ausnahme := match r with
      | .gewoehnlich => .nein
      | .kmu b => b
      | .kronzeuge ist andere => und ist (nicht andere)
    match und ausnahme (nicht eigenerKunde) with
    | .ja => .ausgeschlossen
    | .nein => .besteht
    | .offen => .offen)

/-- Jeder gewöhnliche Beteiligte haftet jedem Geschädigten für alles, auch wenn dieser bei einem anderen gekauft hat. Wer nicht gemeinsam mit anderen gehandelt hat, haftet nicht nach dieser Regel. Für Schäden bis 26. Dezember 2016 gilt § 37e nicht. -/
theorem kartg_haftung_solidarisch :
    Rolle.gewoehnlich.haftetVoll (kt 2016 12 27) .ja .nein = some .besteht ∧ Rolle.gewoehnlich.haftetVoll (kt 2020 5 4) .ja .ja = some .besteht ∧ Rolle.gewoehnlich.haftetVoll (kt 2020 5 4) .nein .ja = some .nichtGeregelt ∧ Rolle.gewoehnlich.haftetVoll (kt 2020 5 4) .offen .ja = some .offen ∧ Rolle.gewoehnlich.haftetVoll (kt 2016 12 26) .ja .ja = none ∧
    (Rolle.kmu tischlerei.beguenstigt).haftetVoll (kt 2020 5 4) .ja .nein = some .ausgeschlossen ∧ (Rolle.kmu tischlerei.beguenstigt).haftetVoll (kt 2020 5 4) .ja .ja = some .besteht ∧ (Rolle.kmu .nein).haftetVoll (kt 2020 5 4) .ja .nein = some .besteht := by
  decide

/-- Der Kronzeuge haftet fremden Kunden nur, wenn sie von den anderen nicht alles bekommen, seinen eigenen immer. Wem die Geldbuße nur gemildert wurde, der ist kein Kronzeuge und haftet allen. -/
theorem kartg_haftung_kronzeuge :
    kronzeuge .ja .ja true = .ja ∧ kronzeuge .ja .ja false = .nein ∧ kronzeuge .nein .ja true = .nein ∧ kronzeuge .ja .nein true = .nein ∧
    (Rolle.kronzeuge .ja .nein).haftetVoll (kt 2020 5 4) .ja .nein = some .ausgeschlossen ∧ (Rolle.kronzeuge .ja .ja).haftetVoll (kt 2020 5 4) .ja .nein = some .besteht ∧ (Rolle.kronzeuge .ja .nein).haftetVoll (kt 2020 5 4) .ja .ja = some .besteht ∧
    (Rolle.kronzeuge .nein .nein).haftetVoll (kt 2020 5 4) .ja .nein = some .besteht ∧ (Rolle.kronzeuge .ja .offen).haftetVoll (kt 2020 5 4) .ja .nein = some .offen := by
  decide

/-- § 37e Abs 4: Wie viel kann ein Beteiligter, der gezahlt hat, von einem anderen zurückverlangen? `anteil`: dessen Verantwortung in Prozent. `kronzeugeGrenze`: Ist der andere Kronzeuge, der Schaden, den er den eigenen Abnehmern und Lieferanten verursacht hat. `kundeEinesBeteiligten`: Der Geschädigte war Abnehmer oder Lieferant eines Beteiligten; nur dann gilt die Grenze. `none`: Schaden vor dem 27. Dezember 2016 oder mehr als 100 %.
    * @key p37e/abs4/satz1, p37e/abs4/satz3 -/
def rueckersatzCent (schaden : KalenderTag) (gezahltCent anteil : Nat) (kronzeugeGrenze : Option Nat) (kundeEinesBeteiligten : Bool) : Option Nat :=
  if schaden.val.lt (kt 2016 12 27).val || decide (100 < anteil) then none else
  let betrag := gezahltCent * anteil / 100
  some (match kronzeugeGrenze, kundeEinesBeteiligten with
  | some g, true => min betrag g
  | _, _ => betrag)

/-- Hat ein Beteiligter 1 Million Euro gezahlt und trägt der andere 40 % der Verantwortung, bekommt er 400.000 Euro zurück. Ist der andere Kronzeuge und hat er seinen eigenen Kunden nur 150.000 Euro Schaden zugefügt, sind es höchstens 150.000 Euro. Diese Grenze gilt nicht, wenn der Geschädigte bei keinem Beteiligten gekauft hat. -/
theorem kartg_rueckersatz_kronzeuge :
    rueckersatzCent (kt 2020 5 4) 100000000 40 none true = some 40000000 ∧ rueckersatzCent (kt 2020 5 4) 100000000 40 (some 15000000) true = some 15000000 ∧ rueckersatzCent (kt 2020 5 4) 100000000 40 (some 90000000) true = some 40000000 ∧
    rueckersatzCent (kt 2020 5 4) 100000000 40 (some 15000000) false = some 40000000 ∧ rueckersatzCent (kt 2016 12 27) 100000000 100 none true = some 100000000 ∧ rueckersatzCent (kt 2020 5 4) 100000000 101 none true = none ∧ rueckersatzCent (kt 2016 12 26) 100000000 40 none true = none := by
  decide

/-- Der Rückersatz ist nie höher als das, was gezahlt wurde, und beim Kronzeugen nie höher als seine Grenze. -/
theorem kartg_rueckersatz_begrenzt (s : KalenderTag) (gezahlt anteil g r : Nat) (h : rueckersatzCent s gezahlt anteil (some g) true = some r) : r ≤ gezahlt ∧ r ≤ g := by
  unfold rueckersatzCent at h
  split at h
  · cases h
  · rename_i hn
    have ha : anteil ≤ 100 := by simp at hn; omega
    have hb : gezahlt * anteil / 100 ≤ gezahlt := by
      have := Nat.mul_le_mul_left gezahlt ha
      omega
    simp only [Option.some.injEq] at h
    omega

end AustrianLawLean.KartG.Schadenersatz
