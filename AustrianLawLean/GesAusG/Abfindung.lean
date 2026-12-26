import AustrianLawLean.GesAusG.Vorbereitung
import AustrianLawLean.UmwG.Ablauf

/-!
# Gesellschafterausschluss: Abfindung, Eintragung und Rechtsschutz (§§ 2, 5, 6 und 7 Abs 3 GesAusG)

Fassung: RIS, Gesellschafter-Ausschlussgesetz (Gesetzesnummer `20004778`), geltende Fassung am 26. Dezember 2026, CC BY 4.0. § 2 (`NOR40109031`), § 5 (`NOR40078149`), § 6 (`NOR40078150`), § 7 (`NOR40109033`).

* **Mit der Eintragung im Firmenbuch** sind die Anteile weg. Sie gehören dann dem Hauptgesellschafter, und Aktienurkunden verbriefen nur mehr das Recht auf Geld.
* **Das Geld ist zwei Monate später fällig.** Zinsen laufen schon ab dem Tag nach dem Beschluss.
* **Wer den Preis zu niedrig findet,** kann den Beschluss deshalb nicht bekämpfen. Das Gericht prüft den Preis in einem eigenen Verfahren, und den Antrag muss man in einem Monat stellen. Das geht auch, wenn man zugestimmt hat.
* **Nach einem Übernahmeangebot** ist der höchste Preis des Angebots die Untergrenze.

## Rechtsprechung

Abfrage am 26. Dezember 2026 nach Norm zu §§ 1 bis 11 GesAusG (Justiz, VwGH, VfGH), gelesen als Rechtssätze.

* **OGH RS0124449** (6 Ob 91/08p, 6 Ob 210/12v): Klagen gegen den Beschluss sind möglich, nur nicht wegen der Höhe der Abfindung. Fehlen Unterlagen oder Angaben darin, kann man klagen.
* **OGH RS0133134** (6 Ob 56/20h): Mängel der Information über die Abfindung, etwa in den Berichten, sind kein Grund für eine Anfechtung.
* **OGH RS0124448** (6 Ob 91/08p, 6 Ob 210/12v, 6 Ob 56/20h): Der Beschluss braucht keine sachliche Rechtfertigung. Missbrauch zählt nur, wenn gerade die Voraussetzungen des Ausschlusses missbräuchlich herbeigeführt wurden.
* **OGH RS0133623** (6 Ob 246/20z; in 6 Ob 148/21i offen gelassen): Nach der Fälligkeit gelten die Verzugszinsen des § 1000 Abs 1 ABGB, also 4 Prozent.
* **OGH RS0133622** (6 Ob 246/20z, 6 Ob 113/21t, 6 Ob 148/21i): Im Verfahren über die Höhe spricht das Gericht niemandem einen bestimmten Betrag zu. Auch über die Zinsen muss es nichts sagen.
* **OGH RS0125718** (6 Ob 221/09g): Für die Überprüfung sind österreichische Gerichte zuständig, auch wenn der Hauptaktionär in einem anderen EU-Staat sitzt.
* **OGH RS0134322** (6 Ob 71/22t): Ein Nachbesserungszertifikat bringt nur die Zuzahlung aus der Überprüfung, keinen Schadenersatz.
* **OGH RS0135535** (6 Ob 183/24s): § 7 Abs 3 lässt sich nicht ohne Weiteres auf den Ausschluss nach § 1 übertragen. Käufe in zeitlicher Nähe können aber ein Hinweis auf den Wert sein.
* **OGH RS0119155** (6 Ob 197/18s): Wer ausgeschlossen wurde, kann eine frühere Anfechtungsklage nur fortsetzen, wenn der bekämpfte Beschluss seine Rechtsstellung verschlechtern kann.

**Materialien** (1334 BlgNR XXII. GP, Erläuterungen zu BGBl. I Nr. 75/2006): Anteile verbundener Unternehmen gehen nicht über. Der Hauptgesellschafter muss bei der Anmeldung nicht mitwirken. Die Vermutung des § 7 Abs 3 ‚ist widerleglich‘.

## Befunde

* **Zustimmen schadet nicht** (`gesausg_antrag_wer`): Auch wer für den Ausschluss gestimmt hat, kann den Preis überprüfen lassen. Nur ein Verzicht nimmt ihm das Recht.
* **Mehr als 90 Prozent** (`gesausg_angebotspreis`): Für die Vermutung reichen genau 90 von 100 Aktien nicht. Für den Ausschluss selbst reichen sie (`Voraussetzungen.gesausg_uebernahme`).

## Spannungen

### Auch Nichtigkeitsklagen wegen der Abfindung sind ausgeschlossen
**Art:** Höchstgericht

**Wortlaut:** § 6 Abs 1 GesAusG schließt nur aus, dass „Die Anfechtung des Beschlusses“ auf die Abfindung gestützt wird (`NOR40078150`). § 5 Abs 2 nennt Anfechtung und Nichtigkeit nebeneinander.

**Rechtsprechung:** OGH 6 Ob 210/12v, 31. Jänner 2013: Der Ausschluss bezieht sich »nicht nur auf Anfechtungsklagen im engeren Sinn, sondern auch auf Nichtigkeitsklagen« (Beisatz T3 zum Rechtssatz RS0124449).

**Modell:** `klageMoeglich` fragt nach der Sicht. Den Unterschied zeigt `gesausg_nichtigkeit`.

## Auslegung

* **§ 2 Abs 2 Satz 1:** Die drei Jahre der Verjährung laufen ab der Fälligkeit, wie bei der Umwandlung (`UmwG.Umwandlung.abfindungVerjaehrt`).
* **§ 2 Abs 2 Satz 2:** Das Jahr hat 365 Tage, der Zinssatz bleibt im ganzen Zeitraum gleich, und gerundet wird auf ganze Cent abwärts. Verzugszinsen laufen ab dem Tag nach der Fälligkeit.
* **§ 5 Abs 3 mit § 3 Abs 10:** Verzichten alle auf den Treuhänder, kann er auch nichts anzeigen. Ob das Gericht dann eintragen darf, sagt das Gesetz nicht (`offen`).
* **§ 5 Abs 5 mit § 6 Abs 2:** Ob auch Inhaber von Optionen die Überprüfung beantragen können, ist `offen`. Das Gesetz nennt nur ausgeschlossene Gesellschafter.
* **§ 7 Abs 3 Satz 2:** Die Vermutung gilt auch für eine höhere Abfindung als den Angebotspreis.
* **§ 7 Abs 3 Satz 4:** Zahlt der Bieter später mehr, erhöht das die Gegenleistung (§ 16 Abs 7 ÜbG). Eingegeben wird der erhöhte Betrag.

## Zeitlicher Bereich

`verjaehrt` gilt für Beschlüsse ab 20. Mai 2006, `klagefreiErklaerung` für Beschlüsse und `ueberpruefungRechtzeitig` für Eintragungen ab 1. August 2009; davor kein Ergebnis. Für Eintragungen bis 30. November 2022 braucht es den Tag der Bekanntmachung in der Ediktsdatei. Fristen im Frühjahr 2020 rechnen die drei mit der Hemmung. Die übrigen Funktionen haben kein Datum.

## Nicht modelliert

* @nicht-modelliert p2/abs1/satz1: Wie hoch eine angemessene Abfindung ist, ist eine Frage der Bewertung.
* @nicht-modelliert p2/abs1/satz2: Bewertet wird zum Tag des Beschlusses.
* @nicht-modelliert p2/abs1/satz3: Entzogene Sonderrechte sind bei der Bewertung zu berücksichtigen.
* @nicht-modelliert p2/abs2/satz3: Die Kosten trägt der Hauptgesellschafter; zu rechnen ist nichts.
* Das Verfahren vor dem Gremium (`AktG.Gremium225g`).
* Ob der Ausgeschlossene eine frühere Klage gegen einen anderen Beschluss fortsetzen kann (RS0119155).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 2, 5, 6, 7 Abs 3 GesAusG, OGH RS0124449, RS0133134, RS0124448, RS0133623 (Fälligkeit, Zinsen und Verjährung der Barabfindung, Anmeldung, Übergang der Anteile, Wertpapiere, Optionen, Klagen gegen den Beschluss, Überprüfung der Abfindung, Preis nach einem Übernahmeangebot) | `gesausg_faellig`, `gesausg_zinsen`, `gesausg_verjaehrung`, `gesausg_beilagen`, `gesausg_eintragung`, `gesausg_uebergang_der_anteile`, `gesausg_auszahlung`, `gesausg_optionen`, `gesausg_klage`, `gesausg_nichtigkeit`, `gesausg_antrag_wer`, `gesausg_antrag_frist`, `gesausg_angebotspreis`

namespace AustrianLawLean.GesAusG.Abfindung

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (Fristkalender argKalender)
open AustrianLawLean.AktG.VerschmelzungEintragung223 (Klagestand225)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)
open AustrianLawLean.ZPO.UebergangRegel (KalenderTag kt)

/-! ## Fälligkeit, Zinsen und Verjährung (§ 2 Abs 2) -/

/-- **§ 2 Abs 2 Satz 1, § 6 Abs 2 Satz 3:** Wann ist die Barabfindung fällig? Zwei Monate nach der Bekanntmachung der Eintragung. Für eine Zuzahlung aus der Überprüfung gilt dasselbe.
    * @key p2/abs2/satz1
    * @key p6/abs2/satz3 -/
def faelligkeit (bekanntmachung : Datum) : Datum := UmwG.Umwandlung.faelligkeit bekanntmachung

/-- **§ 2 Abs 2 Satz 2, § 6 Abs 2 Satz 3, OGH RS0133623:** Die Zinsen in Cent, wenn am Tag `zahlung` gezahlt wird. Bis zur Fälligkeit zwei Prozentpunkte über dem Basiszinssatz (in Basispunkten), danach 4 Prozent. Zahlung vor der Fälligkeit oder Bekanntmachung vor dem Beschluss: kein Ergebnis.
    * @key p2/abs2/satz2
    * @key p6/abs2/satz3 -/
def zinsen (abfindung basiszinssatzBp : Nat) (beschluss bekanntmachung zahlung : Datum) : Option Nat :=
  if Datum.lt bekanntmachung beschluss || Datum.lt zahlung (faelligkeit bekanntmachung) then none
  else some (UmwG.Umwandlung.zinsen abfindung basiszinssatzBp beschluss bekanntmachung +
    abfindung * 400 * (zahlung.toTag - (faelligkeit bekanntmachung).toTag) / (365 * 10000))

/-- **§ 2 Abs 2 Satz 1:** Ist der Anspruch verjährt, wenn am Tag `klage` geklagt wird? Drei Jahre ab der Fälligkeit, wie bei der Umwandlung.
    * @key p2/abs2/satz1 -/
def verjaehrt (k : Fristkalender) (beschluss eintragung : Datum) (ediktsdatei : Option Datum) (klage : Datum) (hemmungBehauptet : Bool) : Option Wertung :=
  UmwG.Umwandlung.abfindungVerjaehrt k beschluss eintragung ediktsdatei klage hemmungBehauptet

/-! ## Anmeldung und Eintragung (§ 5) -/

/-- Beilagen der Anmeldung nach § 5 Abs 1. -/
inductive Beilage where
  /-- Z 1. -/
  | niederschriftDesBeschlusses
  /-- Z 2. -/
  | genehmigung
  /-- Z 3: Nachweis, dass der Hinweis auf die Versammlung veröffentlicht wurde. -/
  | nachweisDerVeroeffentlichung
  deriving DecidableEq, Repr

/-- **§ 5 Abs 1:** Was legt der Vorstand der Anmeldung bei? Den Nachweis der Veröffentlichung nur bei der AG, eine Genehmigung nur, wenn es eine braucht.
    * @key p5/abs1/satz1
    * @key p5/abs1/satz2
    * @key p5/abs1/z1
    * @key p5/abs1/z2
    * @key p5/abs1/z3 -/
def beilagen (aktiengesellschaft genehmigungNoetig : Bool) : List Beilage :=
  [.niederschriftDesBeschlusses] ++ (if genehmigungNoetig then [.genehmigung] else []) ++ (if aktiengesellschaft then [.nachweisDerVeroeffentlichung] else [])

/-- **§ 5 Abs 2 Satz 1:** Kann der Vorstand am Tag `tag` erklären, dass nicht geklagt wurde? Dieselbe Regel wie bei der Umwandlung.
    * @key p5/abs2/satz1 -/
def klagefreiErklaerung (k : Fristkalender) (beschluss tag : KalenderTag) (klage : Klagestand225) (alleVerzichtenNotariell : Bool) : Option Wertung :=
  UmwG.Ablauf.klagefreiErklaerung k beschluss tag klage alleVerzichtenNotariell

/-- **§ 5 Abs 2 Satz 2:** Geht das Gericht nach § 19 FBG vor, wartet also etwa den Prozess ab?
    * @key p5/abs2/satz2 -/
def vorgehen19 (erklaerungVorlegbar : Wertung) : Ausgang := UmwG.Ablauf.vorgehen19 erklaerungVorlegbar

/-- **§ 5 Abs 3:** Genügt die Anzeige des Treuhänders für die Eintragung? Nur wenn der Treuhänder angezeigt hat, dass er das ganze Geld oder eine Garantie hat. Haben alle auf den Treuhänder verzichtet, ist das `offen`.
    * @key p5/abs3 -/
def anzeigeGenuegt (treuhaenderHatAngezeigt alleVerzichten : Bool) : Wertung :=
  if treuhaenderHatAngezeigt then .ja else if alleVerzichten then .offen else .nein

/-- **§ 5 Abs 6:** Ist die Beurkundung kein Mangel (mehr)? Fehlt sie, heilt das die Eintragung.
    * @key p5/abs6 -/
def beurkundungKeinMangel (notariellBeurkundet eingetragen : Bool) : Bool := UmwG.Ablauf.formInOrdnung notariellBeurkundet eingetragen

/-- Wem ein Anteil vor der Eintragung gehört. -/
inductive Inhaber where
  /-- Der Hauptgesellschafter, der den Ausschluss verlangt hat. -/
  | hauptgesellschafter
  /-- Ein Unternehmen, dessen Anteile ihm nach § 1 Abs 3 zählen. -/
  | verbundener
  | minderheit
  deriving DecidableEq, Repr

/-- **§ 5 Abs 4 Satz 1:** Wem gehört der Anteil danach? Anteile der Minderheit gehen mit der Eintragung an den Hauptgesellschafter, der den Ausschluss verlangt hat. Verbundene Unternehmen behalten ihre (Erläuterungen).
    * @key p5/abs4/satz1 -/
def inhaberDanach (eingetragen : Bool) : Inhaber → Inhaber
  | .minderheit => if eingetragen then .hauptgesellschafter else .minderheit
  | i => i

/-- **§ 5 Abs 4 Satz 2 und 3:** Muss die fällige Abfindung ausgezahlt werden? Gibt es Aktienurkunden, nur gegen deren Übergabe. Vor der Eintragung gibt es keinen Anspruch.
    * @key p5/abs4/satz2
    * @key p5/abs4/satz3 -/
def auszahlen (eingetragen faellig wertpapiereAusgegeben uebergeben : Bool) : Bool := eingetragen && faellig && (!wertpapiereAusgegeben || uebergeben)

/-- **§ 5 Abs 5:** Bekommt der Inhaber einer Option oder eines Umtausch- oder Bezugsrechts Geld vom Hauptgesellschafter? Ab der Eintragung, wenn die Gesellschaft das Recht begeben hat.
    * @key p5/abs5 -/
def abfindungFuerBezugsrecht (vonDerGesellschaftBegeben eingetragen : Bool) : Ausgang := if vonDerGesellschaftBegeben && eingetragen then .besteht else .nichtGeregelt

/-! ## Klage gegen den Beschluss (§ 6 Abs 1) -/

/-- Worauf jemand die Klage stützt. -/
inductive Klagegrund where
  /-- Die Abfindung ist zu niedrig. -/
  | abfindungZuNiedrig
  /-- Die Berichte erläutern die Abfindung nicht so, wie es das Gesetz verlangt. -/
  | erlaeuterungMangelhaft
  /-- Unterlagen oder Angaben darin fehlen. -/
  | unterlagenFehlen
  /-- Der Ausschluss sei nicht sachlich gerechtfertigt. -/
  | keineRechtfertigung
  /-- Die Voraussetzungen des Ausschlusses wurden missbräuchlich herbeigeführt. -/
  | voraussetzungenErschlichen
  deriving DecidableEq, Repr

/-- Welche Klage. -/
inductive Klageart where
  | anfechtung
  | nichtigkeit
  deriving DecidableEq, Repr

/-- Wonach sich richtet, was der Ausschluss des § 6 Abs 1 erfasst. -/
inductive Sicht where
  | wortlaut
  | rechtsprechung
  deriving DecidableEq, Repr

/-- **§ 6 Abs 1, OGH RS0124449, RS0133134, RS0124448:** Kann die Klage auf diesen Grund gestützt werden? `offen` heißt: Das Gesetz schließt den Grund nicht aus, sagt aber auch nicht, ob er für diese Klage genügt.
    * @key p6/abs1 -/
def klageMoeglich (s : Sicht) (a : Klageart) (g : Klagegrund) : Wertung :=
  match g with
  | .abfindungZuNiedrig | .erlaeuterungMangelhaft => if a = .anfechtung ∨ s = .rechtsprechung then .nein else .offen
  | .keineRechtfertigung => .nein
  | .unterlagenFehlen | .voraussetzungenErschlichen => if a = .anfechtung then .ja else .offen

/-! ## Überprüfung der Abfindung (§ 6 Abs 2) -/

/-- **§ 6 Abs 2 Satz 1 und 2:** Kann er die Überprüfung beantragen? Jeder ausgeschlossene Gesellschafter, auch wenn er zugestimmt hat. Der Antrag richtet sich gegen den Hauptgesellschafter.
    * @key p6/abs2/satz1
    * @key p6/abs2/satz2 -/
def antragUeberpruefung (a : UmwG.Ablauf.Antragsteller) (wirksamVerzichtet : Bool) : Ausgang := UmwG.Ablauf.antragUeberpruefung a wirksamVerzichtet

/-- **§ 6 Abs 2 Satz 1 mit § 225e Abs 2 AktG:** Ist der Antrag rechtzeitig? Ein Monat ab der Bekanntmachung der Eintragung.
    * @key p6/abs2/satz1 -/
def ueberpruefungRechtzeitig (k : Fristkalender) (eintragung : KalenderTag) (ediktsdatei andererAntrag : Option KalenderTag)
    (aufgabe einlangen : KalenderTag) (richtigesGericht : Bool) : Option Wertung :=
  UmwG.Ablauf.ueberpruefungRechtzeitig k eintragung ediktsdatei andererAntrag aufgabe einlangen richtigesGericht

/-! ## Preis nach einem Übernahmeangebot (§ 7 Abs 3) -/

/-- Was für die Höhe der Abfindung nach einem Übernahmeangebot gilt. -/
inductive Preis where
  /-- Jedenfalls nicht angemessen. -/
  | zuNiedrig
  /-- Die Angemessenheit wird vermutet; das Gegenteil kann bewiesen werden. -/
  | vermutetAngemessen
  /-- Keine Vermutung: Es kommt auf die Bewertung an. -/
  | zuBewerten
  deriving DecidableEq, Repr

/-- **§ 7 Abs 3:** Ist die Abfindung für diese Aktiengattung angemessen? `hoechsteGegenleistung` ist der Wert der höchsten Gegenleistung je Aktie samt Nachzahlungen. `erworben` von `betroffenen` Aktien der Gattung hat der Bieter mit dem Angebot oder im Zusammenhang damit bekommen. Mehr erworben als betroffen: kein Ergebnis.
    * @key p7/abs3/satz1
    * @key p7/abs3/satz2
    * @key p7/abs3/satz3
    * @key p7/abs3/satz4 -/
def preisNachAngebot (abfindungJeAktie hoechsteGegenleistung erworben betroffen : Nat) : Option Preis :=
  if betroffen < erworben then none
  else some (if abfindungJeAktie < hoechsteGegenleistung then .zuNiedrig else if 9 * betroffen < 10 * erworben then .vermutetAngemessen else .zuBewerten)

/-! ## Beispiele und Sätze -/

/-- **§ 2 Abs 2 Satz 1:** Bekannt gemacht am 2. März 2026, fällig am 2. Mai 2026. -/
theorem gesausg_faellig : faelligkeit ⟨2026, 3, 2⟩ = ⟨2026, 5, 2⟩ := by
  decide

/-- **§ 2 Abs 2 Satz 2, OGH RS0133623:** Eine Million Euro, Basiszinssatz 3 Prozent, Beschluss am 1. Jänner, Bekanntmachung am 11. Februar 2026: 13.698,63 Euro bis zur Fälligkeit am 11. April. Wird erst 73 Tage später gezahlt, kommen 8.000 Euro dazu. -/
theorem gesausg_zinsen :
    zinsen 100000000 300 ⟨2026, 1, 1⟩ ⟨2026, 2, 11⟩ ⟨2026, 4, 11⟩ = some 1369863 ∧ zinsen 100000000 300 ⟨2026, 1, 1⟩ ⟨2026, 2, 11⟩ ⟨2026, 6, 23⟩ = some 2169863 ∧
    zinsen 100000000 300 ⟨2026, 1, 1⟩ ⟨2026, 2, 11⟩ ⟨2026, 4, 10⟩ = none ∧ zinsen 100000000 300 ⟨2026, 2, 12⟩ ⟨2026, 2, 11⟩ ⟨2026, 6, 23⟩ = none ∧ (zinsen 100000000 300 ⟨2026, 2, 11⟩ ⟨2026, 2, 11⟩ ⟨2026, 6, 23⟩).isSome = true := by
  decide

/-- **§ 2 Abs 2 Satz 1:** Eingetragen am 2. März 2026: einklagbar bis 2. Mai 2029. -/
theorem gesausg_verjaehrung :
    verjaehrt (argKalender .offen) ⟨2026, 2, 2⟩ ⟨2026, 3, 2⟩ none ⟨2029, 5, 2⟩ false = some .nein ∧ verjaehrt (argKalender .offen) ⟨2026, 2, 2⟩ ⟨2026, 3, 2⟩ none ⟨2029, 5, 3⟩ false = some .ja ∧
    verjaehrt (argKalender .offen) ⟨2006, 5, 19⟩ ⟨2006, 7, 3⟩ (some ⟨2006, 7, 10⟩) ⟨2009, 9, 11⟩ false = none := by
  decide +kernel

/-- **§ 5 Abs 1:** Bei der GmbH genügt meist die Niederschrift. -/
theorem gesausg_beilagen :
    beilagen false false = [.niederschriftDesBeschlusses] ∧ beilagen true false = [.niederschriftDesBeschlusses, .nachweisDerVeroeffentlichung] ∧ beilagen true true = [.niederschriftDesBeschlusses, .genehmigung, .nachweisDerVeroeffentlichung] := by
  decide

/-- **§ 5 Abs 2, 3 und 6:** Beschluss am 2. Februar 2026: Ohne Klage geht die Erklärung ab 3. März. Ohne Anzeige des Treuhänders wird nicht eingetragen. -/
theorem gesausg_eintragung :
    klagefreiErklaerung (argKalender .offen) (kt 2026 2 2) (kt 2026 3 2) .keine false = some .nein ∧ klagefreiErklaerung (argKalender .offen) (kt 2026 2 2) (kt 2026 3 3) .keine false = some .ja ∧ klagefreiErklaerung (argKalender .offen) (kt 2026 2 2) (kt 2026 2 3) .keine true = some .ja ∧
    vorgehen19 .nein = .besteht ∧ vorgehen19 .ja = .nichtGeregelt ∧ anzeigeGenuegt true false = .ja ∧ anzeigeGenuegt false false = .nein ∧ anzeigeGenuegt false true = .offen ∧ anzeigeGenuegt true true = .ja ∧
    beurkundungKeinMangel false true = true ∧ beurkundungKeinMangel false false = false ∧ beurkundungKeinMangel true false = true := by
  decide +kernel

/-- **§ 5 Abs 4 Satz 1:** Nur die Anteile der Minderheit gehen über, und erst mit der Eintragung. -/
theorem gesausg_uebergang_der_anteile (e : Bool) :
    inhaberDanach true .minderheit = .hauptgesellschafter ∧ inhaberDanach false .minderheit = .minderheit ∧ inhaberDanach e .verbundener = .verbundener ∧ inhaberDanach e .hauptgesellschafter = .hauptgesellschafter := by
  cases e <;> decide

/-- **§ 5 Abs 4 Satz 3:** Wer seine Aktienurkunden nicht hergibt, bekommt noch kein Geld. -/
theorem gesausg_auszahlung :
    auszahlen true true true true = true ∧ auszahlen true true true false = false ∧ auszahlen true true false false = true ∧ auszahlen true false false false = false ∧ auszahlen false true false false = false := by
  decide

/-- **§ 5 Abs 5:** Auch wer nur eine Option hat, bekommt Geld statt Aktien. -/
theorem gesausg_optionen : abfindungFuerBezugsrecht true true = .besteht ∧ abfindungFuerBezugsrecht true false = .nichtGeregelt ∧ abfindungFuerBezugsrecht false true = .nichtGeregelt := by
  decide

/-- **§ 6 Abs 1:** Wegen eines zu niedrigen Preises kann man den Beschluss nicht anfechten, wegen fehlender Unterlagen schon. -/
theorem gesausg_klage (s : Sicht) :
    klageMoeglich s .anfechtung .abfindungZuNiedrig = .nein ∧ klageMoeglich s .anfechtung .erlaeuterungMangelhaft = .nein ∧ klageMoeglich s .anfechtung .unterlagenFehlen = .ja ∧
    klageMoeglich s .anfechtung .keineRechtfertigung = .nein ∧ klageMoeglich s .anfechtung .voraussetzungenErschlichen = .ja ∧ klageMoeglich s .nichtigkeit .unterlagenFehlen = .offen ∧ klageMoeglich s .nichtigkeit .voraussetzungenErschlichen = .offen := by
  cases s <;> decide

/-- **§ 6 Abs 1, OGH RS0124449:** Nach dem Wortlaut ist nur die Anfechtung ausgeschlossen, nach der Rechtsprechung auch die Klage auf Nichtigkeit. -/
theorem gesausg_nichtigkeit :
    klageMoeglich .wortlaut .nichtigkeit .abfindungZuNiedrig = .offen ∧ klageMoeglich .rechtsprechung .nichtigkeit .abfindungZuNiedrig = .nein ∧
    klageMoeglich .wortlaut .nichtigkeit .erlaeuterungMangelhaft = .offen ∧ klageMoeglich .rechtsprechung .nichtigkeit .erlaeuterungMangelhaft = .nein := by
  decide

/-- **§ 6 Abs 2:** Ob jemand zugestimmt hat, ändert am Antrag nichts. -/
theorem gesausg_antrag_wer (zugestimmt : Bool) :
    antragUeberpruefung (.gesellschafter zugestimmt) false = .besteht ∧ antragUeberpruefung (.gesellschafter zugestimmt) true = .ausgeschlossen ∧ antragUeberpruefung .bezugsberechtigt false = .offen := by
  cases zugestimmt <;> decide

/-- **§ 6 Abs 2:** Eingetragen am 2. März 2026: Der Antrag muss bis 2. April 2026 bei Gericht sein. -/
theorem gesausg_antrag_frist :
    ueberpruefungRechtzeitig (argKalender .offen) (kt 2026 3 2) none none (kt 2026 4 2) (kt 2026 4 2) true = some .ja ∧ ueberpruefungRechtzeitig (argKalender .offen) (kt 2026 3 2) none none (kt 2026 4 7) (kt 2026 4 7) true = some .nein ∧
    ueberpruefungRechtzeitig (argKalender .offen) (kt 2026 3 2) none none (kt 2026 4 1) (kt 2026 4 7) true = some .offen := by
  decide +kernel

/-- **§ 7 Abs 3:** Angebot 50 Euro je Aktie: 49,99 Euro sind immer zu wenig. 50 Euro gelten als angemessen, wenn mehr als 90 von 100 Aktien angeboten wurden. -/
theorem gesausg_angebotspreis :
    preisNachAngebot 4999 5000 95 100 = some .zuNiedrig ∧ preisNachAngebot 5000 5000 91 100 = some .vermutetAngemessen ∧ preisNachAngebot 5000 5000 90 100 = some .zuBewerten ∧ preisNachAngebot 5100 5000 91 100 = some .vermutetAngemessen ∧
    preisNachAngebot 5000 5000 101 100 = none ∧ preisNachAngebot 5000 5000 100 100 = some .vermutetAngemessen := by
  decide

end AustrianLawLean.GesAusG.Abfindung
