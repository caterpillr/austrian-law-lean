import AustrianLawLean.PSG.Privatstiftung
import AustrianLawLean.PSG.Pruefung
import AustrianLawLean.PSG.Stiftungspruefer

/-!
# Auskunft für Begünstigte und Sonderprüfung (§§ 30 und 31 PSG)

Fassung: RIS, Privatstiftungsgesetz (Gesetzesnummer `10003154`), geltende Fassung am 25. Dezember 2026, CC BY 4.0. § 30 (`NOR12037036`), § 31 (`NOR12037037`).

* **Begünstigte dürfen fragen und nachsehen:** wie der Stiftungszweck erfüllt wird, und in Jahresabschluss, Lagebericht, Prüfungsbericht, Bücher und beide Stiftungsurkunden.
* **Antwortet die Privatstiftung nicht,** kann das Gericht die Einsicht anordnen.
* **Bei Verdacht auf Unredlichkeiten** kann jedes Mitglied eines Organs eine Sonderprüfung beantragen. Wer nur begünstigt ist, kann das nicht.

## Rechtsprechung

Abfrage am 25. Dezember 2026 nach Norm und im Volltext zu §§ 30 und 31 (Justiz), gelesen als Rechtssätze.

* **OGH RS0119643:** Wer erst unter einer Bedingung oder ab einem späteren Tag begünstigt ist, hat noch keinen Anspruch auf Auskunft.
* **OGH RS0120842** (6 Ob 19/06x): Letztbegünstigte haben »vor Beendigung der Liquidation nur insoweit« Rechte, »als sie ihm vom Stifter oder vom Gesetz eingeräumt werden«, etwa die Anträge nach § 35 Abs 3 und 4.
* **OGH RS0127007:** Gibt das Gericht dem Antrag statt, kann die Privatstiftung das »nicht« anfechten.
* **OGH RS0119642:** »Ein zu Unrecht bestelltes und bereits ausgeschiedenes Vorstandsmitglied hat kein Antragsrecht auf Anordnung einer Sonderprüfung.« Mitglieder eines Beirats, der Organ ist, haben es (6 Ob 209/12x).

**Materialien** (Auslegungshilfe): ErläutRV 1132 BlgNR XVIII. GP zu §§ 30 und 31.

## Befunde

* **Auch wer keinen Anspruch auf Geld hat, darf Auskunft verlangen** (`psg_auskunft`). Es genügt, begünstigt zu sein.
* **Wer erst am Ende den Rest bekommt, darf jetzt noch nicht nachsehen** (`psg_auskunft_letztbegunstigter`), außer er ist auch sonst begünstigt oder der Stifter hat es ihm erlaubt.
* **Über Pläne muss die Privatstiftung nichts sagen** (`psg_auskunft`): Die Auskunft betrifft nach den Erläuterungen nur Maßnahmen, die schon gesetzt sind.
* **Begünstigte und Stifter können keine Sonderprüfung beantragen** (`psg_sonderpruefung_antrag`), wenn sie nicht selbst in einem Organ sitzen.
* **Wer leichtsinnig eine Sonderprüfung beantragt, zahlt den Schaden** (`psg_sonderpruefung_haftung`), aber nur bei grober Fahrlässigkeit oder Vorsatz.

## Auslegung

* **§ 30 Abs 1:** Schikanöse Fragen muss die Privatstiftung nach den Erläuterungen nicht beantworten. Ob eine Frage schikanös ist, ist eine Wertung.
* **§ 30 Abs 1, Letztbegünstigte:** § 30 nennt nur Begünstigte, und § 6 behandelt Letztbegünstigte eigens. Dass sie als solche keine Auskunft verlangen können, ist aus RS0120842 gefolgert; über § 30 hat der OGH dort nicht entschieden.
* **§ 31 Abs 4:** Der Sonderprüfer haftet wie der Stiftungsprüfer (§ 21 Abs 2 mit § 275 UGB), auch mit derselben Obergrenze. Das Gesetz sagt „sinngemäß“; eine eigene Grenze nennt es nicht.
* **§ 31 Abs 1:** Ob ein früheres Mitglied, das richtig bestellt war, den Antrag stellen kann, ist `offen`; RS0119642 betrifft nur ein zu Unrecht bestelltes.
* **§ 31 Abs 2:** Es muss um Fehler von Stiftungsorganen gehen (Erläuterungen).
* **§ 31 Abs 3 Satz 2:** Wer die Kosten trägt, entscheidet das Gericht nach dem Ergebnis. Eine feste Zuordnung nennt das Gesetz nicht.

## Zeitlicher Bereich

§§ 30 und 31 gelten unverändert seit 1. September 1993.

## Nicht modelliert

* Wie lang eine Frist „angemessen“ ist, und wie hoch eine Sicherheit; das sind Wertungen.
* Die Kosten des Verfahrens über die Einsicht (§ 388 ZPO) und die Haftung der Privatstiftung für falsche Auskünfte (allgemeines Schadenersatzrecht).
* Welche Maßnahmen das Gericht nach einer Sonderprüfung setzt; die Abberufung steht in `PSG.Organe`.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 30 und 31 PSG, OGH RS0119643, RS0127007, RS0119642, RS0120842 (Auskunft und Einsicht der Begünstigten, Anordnung durch das Gericht, Sonderprüfung: Antrag, Kosten, Haftung, Folgen) | `psg_auskunft`, `psg_auskunft_letztbegunstigter`, `psg_auskunft_gericht`, `psg_sonderpruefung_antrag`, `psg_sonderpruefung_haftung`, `psg_sonderpruefung_ablauf`, `psg_sonderpruefer_haftung`

namespace AustrianLawLean.PSG.Auskunft

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Wertung.Wertung (und oder nicht ofBool)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)
open AustrianLawLean.ZPO.Revisionszulaessigkeit502 (folgeWenn)
open AustrianLawLean.ZPO.UebergangRegel (KalenderTag kt)

/-! ## Auskunft und Einsicht (§ 30) -/

/-- Was jemand wissen oder sehen will. -/
inductive Gegenstand where
  /-- Ob und wie der Stiftungszweck erfüllt wurde. -/
  | bisherigeErfuellungDesZwecks
  | kuenftigeMassnahmen
  | jahresabschluss
  | lagebericht
  | pruefungsbericht
  | buecher
  | stiftungsurkunde
  | stiftungszusatzurkunde
  /-- Etwa private Unterlagen eines Vorstandsmitglieds. -/
  | anderes
  deriving DecidableEq, Repr

/-- **§ 30 Abs 1:** Nennt das Gesetz diesen Gegenstand?
    * @key p30/abs1 -/
def Gegenstand.genannt : Gegenstand → Bool
  | .kuenftigeMassnahmen | .anderes => false
  | _ => true

/-- **§ 30 Abs 1:** Besteht der Anspruch? `begunstigt`: siehe `PSG.Privatstiftung.aktuellBegunstigt`.
    * @key p30/abs1 -/
def anspruch (begunstigt : Wertung) (g : Gegenstand) (schikanoes : Wertung) : Ausgang :=
  folgeWenn (und begunstigt (und (ofBool g.genannt) (nicht schikanoes)))

/-- **§ 30 Abs 1 mit OGH RS0120842:** Kann ein Letztbegünstigter vor dem Ende der Abwicklung Auskunft und Einsicht verlangen? Als solcher nicht, nur wenn er zugleich begünstigt ist oder
    der Stifter ihm dieses Recht gegeben hat (`vomStifterEingeraeumt`).
    * @key p30/abs1 -/
def anspruchDesLetztbegunstigten (zugleichBegunstigt vomStifterEingeraeumt : Wertung) (g : Gegenstand) (schikanoes : Wertung) : Ausgang :=
  folgeWenn (oder vomStifterEingeraeumt (und zugleichBegunstigt (und (ofBool g.genannt) (nicht schikanoes))))

/-- **§ 30 Abs 2 Satz 1:** Kann das Gericht die Einsicht anordnen? Auf Antrag, wenn der Anspruch besteht und die Privatstiftung in angemessener Frist nichts getan hat.
    * @key p30/abs2/satz1 -/
def gerichtKannAnordnen (antrag : Bool) (begunstigt : Wertung) (g : Gegenstand) (schikanoes fristErfolglosVerstrichen : Wertung) : Ausgang :=
  folgeWenn (und (ofBool antrag) (und fristErfolglosVerstrichen (und begunstigt (und (ofBool g.genannt) (nicht schikanoes)))))

/-- **§ 30 Abs 2 Satz 2 mit § 386 Abs 4 ZPO, OGH RS0127007:** Kann die Entscheidung angefochten werden? Die stattgebende nicht. Für die abweisende gilt das allgemeine Recht.
    * @key p30/abs2/satz2 -/
def anfechtung (stattgegeben : Bool) : Ausgang := if stattgegeben then .ausgeschlossen else .nichtGeregelt

/-! ## Sonderprüfung (§ 31) -/

/-- Wer die Sonderprüfung beantragt. -/
inductive Antragsteller where
  /-- Vorstand, Prüfer, Aufsichtsrat oder ein weiteres Organ. -/
  | stiftungsorgan
  | mitgliedEinesOrgans
  | frueheresMitglied (zuUnrechtBestellt : Bool)
  | begunstigter
  | stifter
  | andere
  deriving DecidableEq, Repr

/-- **§ 31 Abs 1 mit OGH RS0119642:** Kann er den Antrag stellen?
    * @key p31/abs1 -/
def Antragsteller.berechtigt : Antragsteller → Wertung
  | .stiftungsorgan | .mitgliedEinesOrgans => .ja
  | .frueheresMitglied zuUnrecht => if zuUnrecht then .nein else .offen
  | .begunstigter | .stifter | .andere => .nein

/-- Was behauptet wird. -/
inductive Vorwurf where
  | unredlichkeit
  | groberVerstoss
  | leichterVerstoss
  deriving DecidableEq, Repr

/-- **§ 31 Abs 1 und 2:** Muss das Gericht die Sonderprüfung anordnen? `durchOrgan`: Der Vorwurf betrifft ein Stiftungsorgan.
    * @key p31/abs1
    * @key p31/abs2 -/
def anordnen (a : Antragsteller) (dientDemStiftungszweck : Wertung) (v : Vorwurf) (durchOrgan : Bool) (glaubhaft : Wertung) : Ausgang :=
  folgeWenn (und a.berechtigt (und dientDemStiftungszweck (und (ofBool (v != .leichterVerstoss && durchOrgan)) glaubhaft)))

/-- **§ 31 Abs 3 Satz 1:** Kann das Gericht eine Sicherheit verlangen, bevor es den Sonderprüfer bestellt? Nur auf Antrag.
    * @key p31/abs3/satz1 -/
def sicherheitMoeglich (antragAufSicherheit : Bool) : Ausgang := folgeWenn (ofBool antragAufSicherheit)

/-- Wer die Kosten trägt. -/
inductive Kosten where
  | antragsteller
  | privatstiftung
  | aufgeteilt
  deriving DecidableEq, Repr

/-- **§ 31 Abs 3 Satz 2:** Was kann das Gericht über die Kosten entscheiden? Alle drei Lösungen sind möglich, aber nur auf Antrag.
    * @key p31/abs3/satz2 -/
def moeglicheKostenentscheidung (antragAufKosten : Bool) : List Kosten := if antragAufKosten then [.antragsteller, .privatstiftung, .aufgeteilt] else []

/-- Verschulden der Antragsteller. -/
inductive Verschulden where
  | keines
  | leichteFahrlaessigkeit
  | grobeFahrlaessigkeit
  | vorsatz
  deriving DecidableEq, Repr

/-- **§ 31 Abs 3 Satz 3:** Haften die Antragsteller der Privatstiftung für den Schaden aus der Sonderprüfung (mehrere als Gesamtschuldner)?
    * @key p31/abs3/satz3 -/
def antragstellerHaften (antragUnbegruendet : Bool) (v : Verschulden) (schadenDaraus : Bool) : Ausgang :=
  folgeWenn (ofBool (antragUnbegruendet && (v = .grobeFahrlaessigkeit || v = .vorsatz) && schadenDaraus))

/-- **§ 31 Abs 4 mit § 20 Abs 2 und 3:** Kann diese Person Sonderprüfer werden? Es gilt dasselbe wie für den Stiftungsprüfer.
    * @key p31/abs4/satz1 -/
def alsSonderprueferBestellbar (k : Stiftungspruefer.Kandidat) (konzernMitAktiengesellschaft : Bool) (tag : KalenderTag) : Option Wertung :=
  k.bestellbar konzernMitAktiengesellschaft tag

/-- **§ 31 Abs 4 mit § 21 Abs 2 und § 272 UGB:** Muss der Sonderprüfer schweigen? Wie der Stiftungsprüfer.
    * @key p31/abs4/satz1 -/
def sonderprueferMussSchweigen (g : Pruefung.Gegenueber) : Ausgang := Pruefung.mussSchweigen g

/-- **§ 31 Abs 4 Satz 2 mit § 272 UGB:** Was kann der Sonderprüfer vom Vorstand verlangen? Wie der Stiftungsprüfer.
    * @key p31/abs4/satz2 -/
def auskunftsrechtDesSonderpruefers (r : UGB.PruefungsberichtBestaetigungsvermerkHaftung.Recht) (notwendig : Wertung) : Option Wertung := Pruefung.auskunftsrecht r notwendig

/-- **§ 31 Abs 4 mit § 21 Abs 2 und § 275 UGB:** Haftet der Sonderprüfer der Privatstiftung? Wie der Stiftungsprüfer.
    * @key p31/abs4/satz1 -/
def sonderprueferHaftet (pflichtverletzung schuldhaft schadenDaraus : Wertung) : Ausgang := Pruefung.haftet pflichtverletzung schuldhaft schadenDaraus

/-- **§ 31 Abs 4 mit § 21 Abs 2 und § 275 Abs 2 UGB:** Bis zu welchem Betrag (Euro)?
    * @key p31/abs4/satz1 -/
def hoechstbetragDesSonderpruefers (groesse : UGB.Rechnungslegung.Merkmale) (nurFahrlaessig wussteVonBefangenheit : Bool) :
    UGB.PruefungsberichtBestaetigungsvermerkHaftung.Grenze :=
  Pruefung.Organmitglied.stiftungspruefer.hoechstbetrag groesse nurFahrlaessig wussteVonBefangenheit

/-- **§ 31 Abs 4 mit § 21 Abs 2 und § 275 Abs 5 UGB:** Ist der Anspruch gegen den Sonderprüfer verjährt? `beginn` wie bei `Pruefung.verjaehrtGegenPruefer`.
    * @key p31/abs4/satz1 -/
def verjaehrtGegenSonderpruefer (beginn tag : KalenderTag) : Wertung := Pruefung.verjaehrtGegenPruefer beginn tag

/-- Was das Gericht nach der Sonderprüfung tut. -/
inductive Schritt where
  /-- Feststellen, ob die Vorwürfe stimmen. -/
  | feststellung
  /-- Für die nötigen Maßnahmen sorgen. -/
  | massnahmen
  deriving DecidableEq, Repr

/-- **§ 31 Abs 5:** Was muss das Gericht am Ende tun? Festgestellt wird immer, Maßnahmen gibt es nur, wenn etwas vorgekommen ist.
    * @key p31/abs5 -/
def abschluss (vorgekommen : Bool) : List Schritt := if vorgekommen then [.feststellung, .massnahmen] else [.feststellung]

/-! ## Sätze und Beispiele -/

/-- **§ 30 Abs 1:** Begünstigte dürfen den Prüfungsbericht und auch die Zusatzurkunde sehen. Über Pläne erfahren sie nichts, und schikanöse Fragen bleiben unbeantwortet. -/
theorem psg_auskunft :
    anspruch .ja .bisherigeErfuellungDesZwecks .nein = .besteht ∧ anspruch .ja .stiftungszusatzurkunde .nein = .besteht ∧ anspruch .ja .pruefungsbericht .nein = .besteht ∧
    anspruch .ja .jahresabschluss .nein = .besteht ∧ anspruch .ja .lagebericht .nein = .besteht ∧ anspruch .ja .buecher .nein = .besteht ∧
    anspruch .ja .stiftungsurkunde .nein = .besteht ∧ anspruch .ja .kuenftigeMassnahmen .nein = .nichtGeregelt ∧ anspruch .ja .anderes .nein = .nichtGeregelt ∧
    anspruch .ja .buecher .ja = .nichtGeregelt ∧ anspruch .ja .buecher .offen = .offen ∧
    anspruch (Privatstiftung.aktuellBegunstigt .durchVorstand false) .buecher .nein = .besteht ∧
    anspruch (Privatstiftung.aktuellBegunstigt .inErklaerungBezeichnet true) .buecher .nein = .nichtGeregelt := by
  decide

/-- **OGH RS0120842:** Wer nur das Restvermögen bekommen soll, hat vor dem Ende der Abwicklung keinen Anspruch auf Einsicht. Ist er zugleich begünstigt oder hat der Stifter es ihm erlaubt, schon. -/
theorem psg_auskunft_letztbegunstigter :
    anspruchDesLetztbegunstigten .nein .nein .buecher .nein = .nichtGeregelt ∧ anspruchDesLetztbegunstigten .ja .nein .buecher .nein = .besteht ∧
    anspruchDesLetztbegunstigten .nein .ja .buecher .nein = .besteht ∧ anspruchDesLetztbegunstigten .ja .nein .kuenftigeMassnahmen .nein = .nichtGeregelt ∧
    anspruchDesLetztbegunstigten .ja .nein .buecher .ja = .nichtGeregelt ∧ anspruchDesLetztbegunstigten .offen .nein .buecher .nein = .offen := by
  decide

/-- **§ 30 Abs 2:** Vor Gericht geht es erst, wenn die Privatstiftung genug Zeit gehabt hat. Gewinnt der Begünstigte, bleibt es dabei. -/
theorem psg_auskunft_gericht :
    gerichtKannAnordnen true .ja .buecher .nein .ja = .besteht ∧ gerichtKannAnordnen true .ja .buecher .nein .nein = .nichtGeregelt ∧
    gerichtKannAnordnen false .ja .buecher .nein .ja = .nichtGeregelt ∧ gerichtKannAnordnen true .nein .buecher .nein .ja = .nichtGeregelt ∧
    gerichtKannAnordnen true .ja .kuenftigeMassnahmen .nein .ja = .nichtGeregelt ∧ gerichtKannAnordnen true .ja .buecher .ja .ja = .nichtGeregelt ∧
    gerichtKannAnordnen true .ja .buecher .nein .offen = .offen ∧ anfechtung true = .ausgeschlossen ∧ anfechtung false = .nichtGeregelt := by
  decide

/-- **§ 31 Abs 1 und 2:** Ein einzelnes Vorstandsmitglied genügt. Begünstigte, Stifter und leichte Verstöße genügen nicht. -/
theorem psg_sonderpruefung_antrag :
    anordnen .mitgliedEinesOrgans .ja .unredlichkeit true .ja = .besteht ∧ anordnen .stiftungsorgan .ja .groberVerstoss true .ja = .besteht ∧
    anordnen .mitgliedEinesOrgans .ja .leichterVerstoss true .ja = .nichtGeregelt ∧ anordnen .mitgliedEinesOrgans .ja .unredlichkeit false .ja = .nichtGeregelt ∧
    anordnen .mitgliedEinesOrgans .ja .unredlichkeit true .nein = .nichtGeregelt ∧ anordnen .mitgliedEinesOrgans .nein .unredlichkeit true .ja = .nichtGeregelt ∧
    anordnen .begunstigter .ja .unredlichkeit true .ja = .nichtGeregelt ∧ anordnen .stifter .ja .unredlichkeit true .ja = .nichtGeregelt ∧
    anordnen .andere .ja .unredlichkeit true .ja = .nichtGeregelt ∧ anordnen (.frueheresMitglied true) .ja .unredlichkeit true .ja = .nichtGeregelt ∧
    anordnen (.frueheresMitglied false) .ja .unredlichkeit true .ja = .offen := by
  decide

/-- **§ 31 Abs 3 Satz 3:** Bei leichter Fahrlässigkeit haften die Antragsteller nicht, und nie, wenn der Antrag berechtigt war. -/
theorem psg_sonderpruefung_haftung :
    antragstellerHaften true .grobeFahrlaessigkeit true = .besteht ∧ antragstellerHaften true .vorsatz true = .besteht ∧
    antragstellerHaften true .leichteFahrlaessigkeit true = .nichtGeregelt ∧ antragstellerHaften true .keines true = .nichtGeregelt ∧
    antragstellerHaften false .vorsatz true = .nichtGeregelt ∧ antragstellerHaften true .vorsatz false = .nichtGeregelt := by
  decide

/-- **§ 31 Abs 3 bis 5:** Sicherheit und Kosten nur auf Antrag. Sonderprüfer muss jemand vom Fach und unabhängig sein. Bestätigt sich der Verdacht, muss das Gericht handeln. -/
theorem psg_sonderpruefung_ablauf :
    sicherheitMoeglich true = .besteht ∧ sicherheitMoeglich false = .nichtGeregelt ∧ moeglicheKostenentscheidung true = [.antragsteller, .privatstiftung, .aufgeteilt] ∧
    moeglicheKostenentscheidung false = [] ∧ alsSonderprueferBestellbar Stiftungspruefer.unabhaengig false (kt 2026 3 2) = some .ja ∧
    alsSonderprueferBestellbar { Stiftungspruefer.unabhaengig with stellungen := [(.begunstigter, none)] } false (kt 2026 3 2) = some .nein ∧
    alsSonderprueferBestellbar { Stiftungspruefer.unabhaengig with beruf := .buchpruefer } true (kt 2026 3 2) = some .nein ∧
    sonderprueferMussSchweigen .anderesStiftungsorgan = .ausgeschlossen ∧ sonderprueferMussSchweigen .aussenstehender = .besteht ∧
    auskunftsrechtDesSonderpruefers .einsicht .nein = some .ja ∧ auskunftsrechtDesSonderpruefers .aufklaerung .offen = some .offen ∧
    abschluss true = [.feststellung, .massnahmen] ∧ abschluss false = [.feststellung] := by
  decide

/-- **§ 31 Abs 4 mit § 275 UGB:** Übersieht der Sonderprüfer einer kleinen Privatstiftung etwas aus Fahrlässigkeit, haftet er bis zwei Millionen Euro und fünf Jahre lang. -/
theorem psg_sonderpruefer_haftung :
    let klein : UGB.Rechnungslegung.Merkmale := { bilanzsumme := 1000000, umsatz := 1000000, arbeitnehmer := 5 }
    sonderprueferHaftet .ja .ja .ja = .besteht ∧ sonderprueferHaftet .nein .ja .ja = .nichtGeregelt ∧ sonderprueferHaftet .ja .nein .ja = .nichtGeregelt ∧
    sonderprueferHaftet .ja .ja .nein = .nichtGeregelt ∧ hoechstbetragDesSonderpruefers klein true false = .hoechstens 2000000 ∧
    hoechstbetragDesSonderpruefers klein false false = .unbeschraenkt ∧ hoechstbetragDesSonderpruefers klein true true = .unbeschraenkt ∧
    verjaehrtGegenSonderpruefer (kt 2021 3 2) (kt 2026 3 2) = .nein ∧ verjaehrtGegenSonderpruefer (kt 2021 3 2) (kt 2026 3 3) = .ja := by
  decide +kernel

end AustrianLawLean.PSG.Auskunft
