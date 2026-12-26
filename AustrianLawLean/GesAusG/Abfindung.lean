import AustrianLawLean.GesAusG.Vorbereitung
import AustrianLawLean.UmwG.Ablauf

/-!
# Gesellschafterausschluss: Abfindung, Eintragung und Rechtsschutz (§§ 2, 5, 6 und 7 Abs 3 GesAusG)

Fassung: RIS, Gesellschafter-Ausschlussgesetz (Gesetzesnummer `20004778`), geltende Fassung am 26. Dezember 2026, CC BY 4.0. § 2 (`NOR40109031`), § 5 (`NOR40078149`), § 6 (`NOR40078150`), § 7 (`NOR40109033`).

* **Mit der Eintragung im Firmenbuch** sind die Anteile weg. Sie gehören dann dem Hauptgesellschafter, und Aktienurkunden verbriefen nur mehr das Recht auf Geld.
* **Das Geld ist zwei Monate später fällig.** Zinsen laufen schon ab dem Tag nach dem Beschluss. Wird zu spät gezahlt, kommen Verzugszinsen dazu.
* **Wer den Preis zu niedrig findet,** kann den Beschluss deshalb nicht bekämpfen. Das Gericht prüft den Preis in einem eigenen Verfahren, und den Antrag muss man in einem Monat stellen. Das geht auch, wenn man zugestimmt hat.
* **Nach einem Übernahmeangebot** ist der höchste Preis des Angebots die Untergrenze.

## Rechtsprechung

Abfrage am 26. Dezember 2026 nach Norm zu §§ 1 bis 11 GesAusG (Justiz, VwGH), gelesen als Rechtssätze. VfGH G 30/2017 steht in `GesAusG.Voraussetzungen`.

* **OGH RS0124449** (6 Ob 91/08p, 6 Ob 210/12v): Klagen gegen den Beschluss sind möglich, nur nicht wegen der Höhe der Abfindung. Fehlen Unterlagen oder Angaben darin, schließt § 6 Abs 1 die Klage nicht aus.
* **OGH RS0132653** (6 Ob 209/18f): Hat eine GmbH keinen Aufsichtsrat, obwohl sie einen haben müsste, und fehlt deshalb sein Bericht, kann man den Beschluss anfechten.
* **OGH RS0133134** (6 Ob 56/20h): »Barabfindungsbezogene Informationsmängel« in den Berichten sind kein Grund für eine Anfechtung. Der Satz betrifft die Information vor der Hauptversammlung. Für die Information in der Hauptversammlung sagt § 195 Abs 4 Satz 2 AktG (`NOR40109316`) das Gleiche.
* **OGH RS0124448** (6 Ob 91/08p, 6 Ob 210/12v, 6 Ob 56/20h): Der Beschluss braucht keine sachliche Rechtfertigung. Missbrauch zählt nur, wenn gerade die Voraussetzungen des Ausschlusses missbräuchlich herbeigeführt wurden.
* **OGH RS0133623** (6 Ob 246/20z; in 6 Ob 148/21i offen gelassen): Für den Betrag, den das Gericht zuspricht (»Zuzahlungsbetrag«), gelten nach der Fälligkeit die Verzugszinsen des § 1000 Abs 1 ABGB, also 4 Prozent.
* **OGH RS0133622** (6 Ob 246/20z, 6 Ob 113/21t, 6 Ob 148/21i): Im Verfahren über die Höhe spricht das Gericht niemandem einen bestimmten Betrag zu. Auch über die Zinsen muss es nichts sagen.
* **OGH RS0125718** (6 Ob 221/09g): Für die Überprüfung sind österreichische Gerichte zuständig, auch wenn der Hauptaktionär in einem anderen EU-Staat sitzt.
* **OGH RS0134322** (6 Ob 71/22t): Ein Nachbesserungszertifikat bringt nur die Zuzahlung aus der Überprüfung, keinen Schadenersatz.
* **OGH RS0135535** (6 Ob 183/24s): § 7 Abs 3 lässt sich nicht ohne Weiteres auf den Ausschluss nach § 1 übertragen. Käufe in zeitlicher Nähe können aber ein Hinweis auf den Wert sein.
* **OGH RS0119155** (6 Ob 197/18s): Wer ausgeschlossen wurde, kann eine frühere Anfechtungsklage nur fortsetzen, wenn der bekämpfte Beschluss seine Rechtsstellung verschlechtern kann.

**Materialien** (1334 BlgNR XXII. GP, Erläuterungen zu BGBl. I Nr. 75/2006): Anteile verbundener Unternehmen gehen nicht über. Der Hauptgesellschafter muss bei der Anmeldung nicht mitwirken. Die Vermutung des § 7 Abs 3 ‚ist widerleglich‘. ‚Der Zinssatz nach der Fälligkeit richtet sich hingegen nach den allgemeinen Bestimmungen.‘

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

* **§ 2 Abs 2 Satz 1, letzter Tag:** Fällt die Fälligkeit auf einen Sonntag oder Feiertag, genügt die Zahlung am nächsten Werktag (§ 903 Satz 3 ABGB). Beim Samstag ist das `offen`, weil § 903 ihn nicht nennt, Art 5 des Europäischen Fristenübereinkommens aber schon (`letzterZahltag`).
* **§ 2 Abs 2 Satz 1, Verjährung:** Das Gesetz sagt nicht, ab wann die drei Jahre laufen. Das Modell rechnet ab der Fälligkeit, weil die Verjährung nach § 1478 ABGB ein Recht voraussetzt, das „an sich schon hätte ausgeübt werden können“ (`NOR12019224`). So auch bei der Umwandlung, deren Gesetz denselben Satz hat (`UmwG.Umwandlung.abfindungVerjaehrt`). Verschiebt sich der letzte Tag für die Zahlung, sind die Tage dazwischen `offen`; `UmwG` rechnet dort ohne Verschiebung.
* **§ 2 Abs 2 Satz 2:** Das Jahr hat 365 Tage, der Zinssatz bleibt im ganzen Zeitraum gleich, und gerundet wird auf ganze Cent abwärts.
* **Zinsen nach der Fälligkeit:** Das Gesetz regelt sie nicht. RS0133623 spricht nur über die Zuzahlung. Für die Abfindung selbst rechnet das Modell ebenso mit 4 Prozent, als Lesart nach den Erläuterungen, die auf die allgemeinen Regeln verweisen. Verzug setzt voraus, dass der Hauptgesellschafter säumig ist. Wer seine Aktienurkunden nicht zur Übergabe anbietet, bekommt keine Verzugszinsen (§ 5 Abs 4 Satz 3).
* **§ 5 Abs 3 mit § 3 Abs 10:** Verzichten alle auf den Treuhänder, gibt es vielleicht keinen, der etwas anzeigen könnte. Ob das Gericht dann eintragen darf, sagt das Gesetz nicht (`offen`).
* **§ 5 Abs 5 mit § 6 Abs 2:** Ob auch Inhaber von Optionen die Überprüfung beantragen können, ist `offen`. Das Gesetz nennt nur ausgeschlossene Gesellschafter.
* **§ 6 Abs 2 mit § 225e Abs 2 AktG, zweite Runde:** Hat das Gericht den Antrag eines anderen bekannt gemacht, gibt § 225e Abs 2 Satz 3 AktG einen weiteren Monat. Er meint Aktionäre nach § 225c Abs 3 Z 1 AktG, und gerade diese Stelle nimmt § 6 Abs 2 aus. Ob Ausgeschlossene, die den ersten Monat versäumt haben, noch nachziehen können, ist deshalb `offen` (wie `UmwG.Ablauf`).
* **§ 7 Abs 3 Satz 2:** Die Vermutung gilt auch für eine höhere Abfindung als den Angebotspreis.

## Zeitlicher Bereich

`verjaehrt` gilt für Beschlüsse ab 20. Mai 2006, `klagefreiErklaerung` für Beschlüsse und `ueberpruefungRechtzeitig` für Eintragungen ab 1. August 2009; davor kein Ergebnis. Für Eintragungen bis 30. November 2022 braucht es den Tag der Bekanntmachung in der Ediktsdatei. Fristen im Frühjahr 2020 rechnen die drei mit der Hemmung. Das Fristenübereinkommen (`letzterZahltag`) gilt in Österreich seit 1983. Die übrigen Funktionen haben kein Datum.

## Nicht modelliert

* @nicht-modelliert p2/abs1/satz1: Wie hoch eine angemessene Abfindung ist, ist eine Frage der Bewertung.
* @nicht-modelliert p2/abs1/satz2: Bewertet wird zum Tag des Beschlusses.
* @nicht-modelliert p2/abs1/satz3: Entzogene Sonderrechte sind bei der Bewertung zu berücksichtigen.
* @nicht-modelliert p2/abs2/satz3: Die Kosten trägt der Hauptgesellschafter; zu rechnen ist nichts.
* @nicht-modelliert p7/abs3/satz4: Kauft der Bieter in den neun Monaten nach der Annahmefrist teurer, zählt der höhere Preis (§ 16 Abs 7 ÜbG, `NOR40195747`). Das Modell prüft das nicht; einzugeben ist der erhöhte Betrag.
* Das Verfahren vor dem Gremium (`AktG.Gremium225g`).
* Ob der Ausgeschlossene eine frühere Klage gegen einen anderen Beschluss fortsetzen kann (RS0119155).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 2, 5, 6, 7 Abs 3 GesAusG, OGH RS0124449, RS0133134, RS0124448, RS0132653, RS0133623 (Fälligkeit, Zinsen und Verjährung der Barabfindung, Anmeldung, Übergang der Anteile, Wertpapiere, Optionen, Klagen gegen den Beschluss, Überprüfung der Abfindung, Preis nach einem Übernahmeangebot) | `gesausg_faellig`, `gesausg_zinsen`, `gesausg_verzugszinsen`, `gesausg_verjaehrung`, `gesausg_beilagen`, `gesausg_eintragung`, `gesausg_uebergang_der_anteile`, `gesausg_auszahlung`, `gesausg_optionen`, `gesausg_klage`, `gesausg_nichtigkeit`, `gesausg_antrag_wer`, `gesausg_antrag_frist`, `gesausg_angebotspreis`

namespace AustrianLawLean.GesAusG.Abfindung

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (Ende Fristkalender argKalender)
open AustrianLawLean.AktG.VerschmelzungEintragung223 (Klagestand225 Vorlageform225)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)
open AustrianLawLean.ZPO.UebergangRegel (KalenderTag kt)

/-! ## Fälligkeit, Zinsen und Verjährung (§ 2 Abs 2) -/

/-- **§ 2 Abs 2 Satz 1, § 6 Abs 2 Satz 3:** Wann ist die Barabfindung fällig? Zwei Monate nach der Bekanntmachung der Eintragung. Für eine Zuzahlung aus der Überprüfung gilt dasselbe.
    * @key p2/abs2/satz1
    * @key p6/abs2/satz3 -/
def faelligkeit (bekanntmachung : Datum) : Datum := UmwG.Umwandlung.faelligkeit bekanntmachung

/-- **§ 2 Abs 2 Satz 1 mit § 903 ABGB:** Bis wann kann ohne Verzug gezahlt werden? Bis zum Tag der Fälligkeit, an einem Sonntag oder Feiertag bis zum nächsten Werktag. Beim Samstag gibt es zwei mögliche Tage. -/
def letzterZahltag (k : Fristkalender) (bekanntmachung : Datum) : Ende :=
  GmbHG.Kapitalherabsetzung54.rahmenOffen54 .abgb903 .art5 k (faelligkeit bekanntmachung).toTag

/-- **§ 2 Abs 2 Satz 2, § 6 Abs 2 Satz 3:** Die Zinsen in Cent vom Tag nach dem Beschluss bis zur Fälligkeit: zwei Prozentpunkte über dem Basiszinssatz (in Basispunkten). Bekanntmachung vor dem Beschluss: kein Ergebnis.
    * @key p2/abs2/satz2
    * @key p6/abs2/satz3 -/
def zinsen (abfindung basiszinssatzBp : Nat) (beschluss bekanntmachung : Datum) : Option Nat :=
  if Datum.lt bekanntmachung beschluss then none else some (UmwG.Umwandlung.zinsen abfindung basiszinssatzBp beschluss bekanntmachung)

/-- **§ 1000 Abs 1 ABGB, OGH RS0133623:** Die Verzugszinsen in Cent, wenn erst am Tag `zahlung` gezahlt wird, mindestens und höchstens: 4 Prozent ab dem Tag nach dem letzten Zahltag. Die beiden Werte unterscheiden sich nur, wenn dieser Tag nicht feststeht. Für die Abfindung selbst ist das eine Lesart (siehe Auslegung). Wer seine Aktienurkunden nicht zur Übergabe anbietet, bekommt nichts. -/
def verzugszinsen (k : Fristkalender) (betrag : Nat) (bekanntmachung zahlung : Datum) (wertpapiereAusgegeben uebergabeAngeboten : Bool) : Nat × Nat :=
  if wertpapiereAusgegeben && !uebergabeAngeboten then (0, 0)
  else
    let ab := fun (letzterTag : Nat) => betrag * 400 * (zahlung.toTag - letzterTag) / (365 * 10000)
    (ab (letzterZahltag k bekanntmachung).spaet, ab (letzterZahltag k bekanntmachung).frueh)

/-- **§ 2 Abs 2 Satz 1:** Ist der Anspruch verjährt, wenn am Tag `klage` geklagt wird? Drei Jahre ab der Fälligkeit, wie bei der Umwandlung. Verschiebt sich der letzte Zahltag, sind die Tage dazwischen `offen`.
    * @key p2/abs2/satz1 -/
def verjaehrt (k : Fristkalender) (beschluss eintragung : Datum) (ediktsdatei : Option Datum) (klage : Datum) (hemmungBehauptet : Bool) : Option Wertung :=
  (UmwG.Umwandlung.abfindungVerjaehrt k beschluss eintragung ediktsdatei klage hemmungBehauptet).bind fun a =>
    (UGB.FirmenbuchFuehrung.bekanntmachungstag10 eintragung ediktsdatei).map fun b =>
      let spaeter := Datum.ofTag (letzterZahltag k b).spaet
      if ABGB.VerjaehrungKlage.verjaehrtBeiKlage k spaeter (spaeter.plusJahre 3) klage hemmungBehauptet = a then a else .offen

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
    * @key p5/abs1/z1
    * @key p5/abs1/z2
    * @key p5/abs1/z3 -/
def beilagen (aktiengesellschaft genehmigungNoetig : Bool) : List Beilage :=
  [.niederschriftDesBeschlusses] ++ (if genehmigungNoetig then [.genehmigung] else []) ++ (if aktiengesellschaft then [.nachweisDerVeroeffentlichung] else [])

/-- **§ 5 Abs 1 Satz 2:** Genügt die Form der Beilage? Urschrift, Ausfertigung oder beglaubigte Abschrift, wie bei der Umwandlung.
    * @key p5/abs1/satz2 -/
def beilagenformGenuegt (f : Vorlageform225) : Bool := UmwG.Ablauf.beilagenformGenuegt f

/-- **§ 5 Abs 2 Satz 1:** Kann der Vorstand am Tag `tag` erklären, dass nicht geklagt wurde? Dieselbe Regel wie bei der Umwandlung.
    * @key p5/abs2/satz1 -/
def klagefreiErklaerung (k : Fristkalender) (beschluss tag : KalenderTag) (klage : Klagestand225) (alleVerzichtenNotariell : Bool) : Option Wertung :=
  UmwG.Ablauf.klagefreiErklaerung k beschluss tag klage alleVerzichtenNotariell

/-- **§ 5 Abs 2 Satz 2:** Geht das Gericht nach § 19 FBG vor, wartet also etwa den Prozess ab?
    * @key p5/abs2/satz2 -/
def vorgehen19 (erklaerungVorlegbar : Wertung) : Ausgang := UmwG.Ablauf.vorgehen19 erklaerungVorlegbar

/-- **§ 5 Abs 3:** Hindert es die Eintragung, dass eine Anzeige des Treuhänders fehlt? Er muss dem Gericht angezeigt haben, dass er das ganze Geld oder eine Garantie hat. Haben alle auf den Treuhänder verzichtet, ist es `offen`. `nein` heißt nur, dass dieser Punkt nicht im Weg steht; die übrigen Voraussetzungen bleiben.
    * @key p5/abs3 -/
def anzeigeFehlt (treuhaenderHatAngezeigt alleVerzichten : Bool) : Wertung :=
  if treuhaenderHatAngezeigt then .nein else if alleVerzichten then .offen else .ja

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
  /-- Der Bericht des Aufsichtsrats fehlt, weil es entgegen dem Gesetz keinen Aufsichtsrat gibt. -/
  | aufsichtsratFehlt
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

/-- **§ 6 Abs 1, OGH RS0124449, RS0133134, RS0124448, RS0132653:** Kann die Klage auf diesen Grund gestützt werden? `offen` heißt: § 6 Abs 1 schließt den Grund nicht aus, aber ob er genügt, steht damit nicht fest. Fehlende Unterlagen etwa zählen bei der AG nur, wenn ein objektiv urteilender Aktionär sie als wesentlich angesehen hätte (§ 195 Abs 4 Satz 1 AktG).
    * @key p6/abs1 -/
def klageMoeglich (s : Sicht) (a : Klageart) (g : Klagegrund) : Wertung :=
  match g with
  | .abfindungZuNiedrig | .erlaeuterungMangelhaft => if a = .anfechtung ∨ s = .rechtsprechung then .nein else .offen
  | .keineRechtfertigung => .nein
  | .unterlagenFehlen => .offen
  | .aufsichtsratFehlt | .voraussetzungenErschlichen => if a = .anfechtung then .ja else .offen

/-! ## Überprüfung der Abfindung (§ 6 Abs 2) -/

/-- **§ 6 Abs 2 Satz 1 und 2:** Kann er die Überprüfung beantragen? Jeder ausgeschlossene Gesellschafter, auch wenn er zugestimmt hat. Der Antrag richtet sich gegen den Hauptgesellschafter.
    * @key p6/abs2/satz1
    * @key p6/abs2/satz2 -/
def antragUeberpruefung (a : UmwG.Ablauf.Antragsteller) (wirksamVerzichtet : Bool) : Ausgang := UmwG.Ablauf.antragUeberpruefung a wirksamVerzichtet

/-- **§ 6 Abs 2 Satz 1 mit § 225e Abs 2 AktG:** Ist der Antrag rechtzeitig? Ein Monat ab der Bekanntmachung der Eintragung. Nach dem Antrag eines anderen (`andererAntrag`) ist ein weiterer Monat `offen` (siehe Auslegung).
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

/-- **§ 7 Abs 3:** Ist die Abfindung für diese Aktiengattung angemessen? `hoechsteGegenleistung` ist der Wert der höchsten Gegenleistung je Aktie, schon erhöht nach § 16 Abs 7 ÜbG. `erworben` von `betroffenen` Aktien der Gattung hat der Bieter mit dem Angebot oder im Zusammenhang damit bekommen. Mehr erworben als betroffen: kein Ergebnis.
    * @key p7/abs3/satz1
    * @key p7/abs3/satz2
    * @key p7/abs3/satz3 -/
def preisNachAngebot (abfindungJeAktie hoechsteGegenleistung erworben betroffen : Nat) : Option Preis :=
  if betroffen < erworben then none
  else some (if abfindungJeAktie < hoechsteGegenleistung then .zuNiedrig else if 9 * betroffen < 10 * erworben then .vermutetAngemessen else .zuBewerten)

/-! ## Beispiele und Sätze -/

/-- **§ 2 Abs 2 Satz 1:** Bekannt gemacht am 4. März 2026, fällig am Montag, dem 4. Mai 2026. Einen Tag früher bekannt gemacht, fällt die Fälligkeit auf einen Sonntag, und Montag genügt. Am 2. Mai, einem Samstag, ist es `offen`, ob Montag genügt. -/
theorem gesausg_faellig :
    faelligkeit ⟨2026, 3, 4⟩ = ⟨2026, 5, 4⟩ ∧ letzterZahltag (argKalender .offen) ⟨2026, 3, 4⟩ = .am (Datum.mk 2026 5 4).toTag ∧ faelligkeit ⟨2026, 3, 3⟩ = ⟨2026, 5, 3⟩ ∧ letzterZahltag (argKalender .offen) ⟨2026, 3, 3⟩ = .am (Datum.mk 2026 5 4).toTag ∧
    faelligkeit ⟨2026, 3, 2⟩ = ⟨2026, 5, 2⟩ ∧ letzterZahltag (argKalender .offen) ⟨2026, 3, 2⟩ = .offen (Datum.mk 2026 5 2).toTag (Datum.mk 2026 5 4).toTag := by
  decide +kernel

/-- **§ 2 Abs 2 Satz 2:** Eine Million Euro, Basiszinssatz 3 Prozent, Beschluss am 1. Jänner, Bekanntmachung am 11. Februar 2026: 13.698,63 Euro bis zur Fälligkeit am 11. April. -/
theorem gesausg_zinsen :
    zinsen 100000000 300 ⟨2026, 1, 1⟩ ⟨2026, 2, 11⟩ = some 1369863 ∧ zinsen 100000000 300 ⟨2026, 2, 12⟩ ⟨2026, 2, 11⟩ = none ∧ (zinsen 100000000 300 ⟨2026, 2, 11⟩ ⟨2026, 2, 11⟩).isSome = true := by
  decide

/-- **§ 1000 Abs 1 ABGB, OGH RS0133623:** Eine Million Euro, letzter Zahltag am 4. Mai 2026: Wird erst 73 Tage später gezahlt, kommen 8.000 Euro dazu. Wer seine Aktienurkunden nicht anbietet, bekommt nichts dazu. War die Fälligkeit am Samstag, dem 2. Mai, sind es zwischen 8.000 und 8.219,17 Euro. -/
theorem gesausg_verzugszinsen :
    verzugszinsen (argKalender .offen) 100000000 ⟨2026, 3, 4⟩ ⟨2026, 7, 16⟩ false false = (800000, 800000) ∧ verzugszinsen (argKalender .offen) 100000000 ⟨2026, 3, 4⟩ ⟨2026, 7, 16⟩ true true = (800000, 800000) ∧
    verzugszinsen (argKalender .offen) 100000000 ⟨2026, 3, 4⟩ ⟨2026, 7, 16⟩ true false = (0, 0) ∧ verzugszinsen (argKalender .offen) 100000000 ⟨2026, 3, 4⟩ ⟨2026, 5, 4⟩ false false = (0, 0) ∧
    verzugszinsen (argKalender .offen) 100000000 ⟨2026, 3, 3⟩ ⟨2026, 5, 4⟩ false false = (0, 0) ∧ verzugszinsen (argKalender .offen) 100000000 ⟨2026, 3, 2⟩ ⟨2026, 7, 16⟩ false false = (800000, 821917) := by
  decide +kernel

/-- **§ 2 Abs 2 Satz 1:** Eingetragen am 4. März 2026: einklagbar bis 4. Mai 2029. Bei Eintragung am 2. März fällt die Fälligkeit auf einen Samstag; der 3. und 4. Mai 2029 sind dann `offen`. -/
theorem gesausg_verjaehrung :
    verjaehrt (argKalender .offen) ⟨2026, 2, 2⟩ ⟨2026, 3, 4⟩ none ⟨2029, 5, 4⟩ false = some .nein ∧ verjaehrt (argKalender .offen) ⟨2026, 2, 2⟩ ⟨2026, 3, 4⟩ none ⟨2029, 5, 5⟩ false = some .ja ∧
    verjaehrt (argKalender .offen) ⟨2026, 2, 2⟩ ⟨2026, 3, 2⟩ none ⟨2029, 5, 2⟩ false = some .nein ∧ verjaehrt (argKalender .offen) ⟨2026, 2, 2⟩ ⟨2026, 3, 2⟩ none ⟨2029, 5, 4⟩ false = some .offen ∧ verjaehrt (argKalender .offen) ⟨2026, 2, 2⟩ ⟨2026, 3, 2⟩ none ⟨2029, 5, 5⟩ false = some .ja ∧
    verjaehrt (argKalender .offen) ⟨2026, 2, 2⟩ ⟨2026, 3, 4⟩ none ⟨2029, 5, 5⟩ true = some .offen ∧
    verjaehrt (argKalender .offen) ⟨2006, 5, 19⟩ ⟨2006, 7, 3⟩ (some ⟨2006, 7, 10⟩) ⟨2009, 9, 11⟩ false = none := by
  decide +kernel

/-- **§ 5 Abs 1:** Bei der GmbH genügt meist die Niederschrift, aber nicht als einfache Kopie. -/
theorem gesausg_beilagen :
    beilagen false false = [.niederschriftDesBeschlusses] ∧ beilagen true false = [.niederschriftDesBeschlusses, .nachweisDerVeroeffentlichung] ∧ beilagen true true = [.niederschriftDesBeschlusses, .genehmigung, .nachweisDerVeroeffentlichung] ∧
    beilagenformGenuegt .einfacheKopie = false ∧ beilagenformGenuegt .beglaubigteAbschrift = true := by
  decide

/-- **§ 5 Abs 2, 3 und 6:** Beschluss am 2. Februar 2026: Ohne Klage geht die Erklärung ab 3. März. Ohne Anzeige des Treuhänders wird nicht eingetragen. -/
theorem gesausg_eintragung :
    klagefreiErklaerung (argKalender .offen) (kt 2026 2 2) (kt 2026 3 2) .keine false = some .nein ∧ klagefreiErklaerung (argKalender .offen) (kt 2026 2 2) (kt 2026 3 3) .keine false = some .ja ∧ klagefreiErklaerung (argKalender .offen) (kt 2026 2 2) (kt 2026 2 3) .keine true = some .ja ∧
    vorgehen19 .nein = .besteht ∧ vorgehen19 .ja = .nichtGeregelt ∧ anzeigeFehlt true false = .nein ∧ anzeigeFehlt false false = .ja ∧ anzeigeFehlt false true = .offen ∧ anzeigeFehlt true true = .nein ∧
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

/-- **§ 6 Abs 1:** Wegen eines zu niedrigen Preises kann man den Beschluss nicht anfechten. Fehlt ein vorgeschriebener Aufsichtsrat samt Bericht, geht es. Fehlen andere Unterlagen, kommt es darauf an, wie wichtig sie waren. -/
theorem gesausg_klage (s : Sicht) :
    klageMoeglich s .anfechtung .abfindungZuNiedrig = .nein ∧ klageMoeglich s .anfechtung .erlaeuterungMangelhaft = .nein ∧ klageMoeglich s .anfechtung .unterlagenFehlen = .offen ∧ klageMoeglich s .anfechtung .aufsichtsratFehlt = .ja ∧ klageMoeglich s .nichtigkeit .aufsichtsratFehlt = .offen ∧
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

/-- **§ 6 Abs 2:** Eingetragen am 2. März 2026: Der Antrag muss bis 2. April 2026 bei Gericht sein. Hat ein anderer rechtzeitig einen Antrag gestellt, den das Gericht am 4. Mai bekannt macht, ist ein Antrag am 2. Juni `offen`. -/
theorem gesausg_antrag_frist :
    ueberpruefungRechtzeitig (argKalender .offen) (kt 2026 3 2) none none (kt 2026 4 2) (kt 2026 4 2) true = some .ja ∧ ueberpruefungRechtzeitig (argKalender .offen) (kt 2026 3 2) none none (kt 2026 4 7) (kt 2026 4 7) true = some .nein ∧
    ueberpruefungRechtzeitig (argKalender .offen) (kt 2026 3 2) none none (kt 2026 4 1) (kt 2026 4 7) true = some .offen ∧
    ueberpruefungRechtzeitig (argKalender .offen) (kt 2026 3 2) none (some (kt 2026 5 4)) (kt 2026 6 2) (kt 2026 6 2) true = some .offen := by
  decide +kernel

/-- **§ 7 Abs 3:** Angebot 50 Euro je Aktie: 49,99 Euro sind immer zu wenig. 50 Euro gelten als angemessen, wenn der Bieter mehr als 90 von 100 betroffenen Aktien erworben hat. -/
theorem gesausg_angebotspreis :
    preisNachAngebot 4999 5000 95 100 = some .zuNiedrig ∧ preisNachAngebot 5000 5000 91 100 = some .vermutetAngemessen ∧ preisNachAngebot 5000 5000 90 100 = some .zuBewerten ∧ preisNachAngebot 5100 5000 91 100 = some .vermutetAngemessen ∧
    preisNachAngebot 5000 5000 101 100 = none ∧ preisNachAngebot 5000 5000 100 100 = some .vermutetAngemessen := by
  decide

end AustrianLawLean.GesAusG.Abfindung
