import AustrianLawLean.KFG.Fahrschulbewilligung

/-!
# Betrieb einer Fahrschule: Preise, Autos, Leitung, Entzug (§§ 112, 113 und 115 KFG)

Fassung: RIS, Kraftfahrgesetz 1967 (Gesetzesnummer `10011384`), geltende Fassung am 28. Dezember 2026. § 112 (`NOR40279598`), § 113 (`NOR40279599`), § 115 (`NOR40251923`).

* **Preise im Internet:** Seit 30. Juli 2026 muss der vollständige Tarif mit allen Zuschlägen leicht auffindbar auf der Website der Fahrschule stehen. Vorher musste er neben der Eingangstür hängen.
* **Fahrschulauto:** Der Lehrer muss vom Beifahrersitz aus eingreifen und bremsen können.
* **Leitung:** Der Inhaber leitet selbst. Fehlt er länger als sechs Wochen, braucht es einen bewilligten Fahrschulleiter. Dieser trägt dann auch die Strafen nach dem Kraftfahrrecht.
* **Entzug:** etwa nach mehr als sechs Monaten Stillstand, bei Wegfall einer Voraussetzung, oder wenn die Fahrschule keine Schulung für Übungsfahrten anbietet.
* **Seit wann:** §§ 112 und 113 gelten in dieser Fassung seit 30. Juli 2026, § 113 inhaltlich gleich schon am Tag davor, § 115 seit 1. Jänner 2024. Schriftlicher Vertrag mit dem Leiter und die Regeln über Leihgesellschaften standen am 31. Dezember 2023 noch nicht im Gesetz. Für frühere Zeiten ist nur geprüft, wo die Preise stehen mussten.

## Rechtsprechung

Gesucht am 28. Dezember 2026 (nur Rechtssätze): VwGH `KFG 1967 §112` 5 Treffer, `§113` 11, `§115` 11, alle gelesen. VfGH `§112` 1, `§113` 1. OGH keine.

* **VwGH 91/11/0031, 24. 9. 1991** (`ECLI:AT:VWGH:1991:1991110031.X03`): Ist inzwischen ein Leiter bestellt und genehmigt, darf die Bewilligung nicht mehr wegen der fehlenden Leitung entzogen werden.
* **VwGH 98/11/0091, 24. 3. 1999** (`ECLI:AT:VWGH:1999:1998110091.X03`): Einzelne Mängel, etwa fehlende Nachtfahrten bei vier Schülern oder ein Unterrichtsraum im Keller, »rechtfertigen nach Art und Gewicht nicht die Entziehung«.
* **VwGH 2010/02/0237, 26. 11. 2010** (`ECLI:AT:VWGH:2010:2010020237.X01`): Nach dem damaligen Gesetz haftete der Fahrschulleiter nicht für Verwaltungsstrafen. Heute steht seine Verantwortung in Abs 1b.
* **VwGH Ra 2022/11/0149, 22. 9. 2022** (`ECLI:AT:VWGH:2022:RA2022110149.L01`): Der Inhaber musste so oft wie nötig in der Fahrschule sein. Die Worte des Gesetzes, auf die sich das stützt, stehen seit 2024 nicht mehr in § 113 Abs 1.

## Zweifel

* **Mehr als sechs Wochen:** Das Modell zählt Tage, also ab dem 43. Tag.
* **Umbau nach drei Wochen:** Was gilt, wenn die Behörde nach Beginn des Umbaus doch ablehnt, sagt das Gesetz nicht. Das Modell nimmt an, dass es dann nicht mehr erlaubt ist.
* **Lehrer oder Autos von anderen Firmen:** Abs 1a regelt nur Verträge mit einer eigens „dafür errichteten“ Gesellschaft. Was bei einem gewöhnlichen Leasing- oder Verleihunternehmen gilt, sagt er nicht (`offen`).
* **Wann die Preise leicht auffindbar sind,** ist Eingabe des Modells.

## Nicht modelliert

* @nicht-modelliert 10011384/p112/abs2/satz3: Verordnung über den Tarif.
* @nicht-modelliert 10011384/p112/abs4/satz2: Neue Schulfahrzeuge sind der Behörde zu melden.
* @nicht-modelliert 10011384/p112/abs4/satz3: Für diese Meldung ist keine Stempelgebühr zu zahlen.
* @nicht-modelliert 10011384/p112/abs5/satz2: Anmerkung des RIS zu einem Versehen der Novelle 2019.
* @nicht-modelliert 10011384/p112/abs5/satz3: Anmerkung des RIS.
* @nicht-modelliert 10011384/p113/abs1/satz3: Mit welchen Mitteln der Inhaber seine Aufsicht ausübt.
* @nicht-modelliert 10011384/p113/abs1a/satz2: Der Inhaber muss sich von einem unzuverlässigen Leiter trennen.
* @nicht-modelliert 10011384/p113/abs1a/satz3: Das Ende der Vertretung ist der Behörde zu melden.
* @nicht-modelliert 10011384/p113/abs4/satz3: Entzug der Bewilligung des Leiters, wenn der Anlass wegfällt.
* @nicht-modelliert 10011384/p115/abs4: Ausschluss einzelner Personen und Verbot bestimmter Tätigkeiten.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: §§ 112, 113 und 115 KFG: Betriebsgenehmigung, Preise auf der Website, Schulfahrzeuge, Fahrschulleiter, Entzug der Bewilligung | `fahrschule_preise_im_internet`, `fahrschule_schulfahrzeug`, `fahrschule_leiter`, `fahrschule_entzug`

namespace AustrianLawLean.KFG.Fahrschulbetrieb

open Grundlagen.Wertung (Wertung)
open Grundlagen (Datum)

/-! ### Preise und Name (§ 112) -/

/-- § 112 Abs 2 Satz 1 und 2: Sind die Preise am `tag` richtig veröffentlicht? Vollständig und mit allen Zuschlägen, seit 30. Juli 2026 an leicht auffindbarer Stelle auf der Website. Vorher zählte der Aushang neben oder nahe der Eingangstür, von außen lesbar. Vor 31. Dezember 2023 nicht geprüft (`offen`).
    * @key 10011384/p112/abs2/satz1
    * @key 10011384/p112/abs2/satz2 -/
def preiseRichtig (tag : Datum) (aushangBeimEingang aufWebsite vollstaendig zuschlaegeEingerechnet : Bool) (leichtZuFinden : Wertung) : Wertung :=
  let inhalt := Wertung.ofBool (vollstaendig && zuschlaegeEingerechnet)
  if Datum.le ⟨2026, 7, 30⟩ tag then Wertung.und inhalt (Wertung.und (Wertung.ofBool aufWebsite) leichtZuFinden)
  else if Datum.le ⟨2023, 12, 31⟩ tag then Wertung.und inhalt (Wertung.ofBool aushangBeimEingang)
  else .offen

/-- Wo der Name der Fahrschule steht. -/
inductive Namensort where
  /-- Vertrag, Rechnung, Briefe, E-Mails. -/
  | geschaeftsverkehr
  | schulfahrzeug
  | werbung
  deriving DecidableEq, Repr

/-- § 112 Abs 1 Satz 4 bis 6 und § 114 Abs 3 Satz 3: Muss der Familienname des Inhabers dabeistehen?
    * @key 10011384/p112/abs1/satz4
    * @key 10011384/p112/abs1/satz5
    * @key 10011384/p112/abs1/satz6 -/
def familiennameNoetig (o : Namensort) : Bool := o == .geschaeftsverkehr

/-! ### Genehmigung (§ 112) -/

/-- § 112 Abs 3: Ist das ein richtiges Schulfahrzeug? Es muss üblichen Fahrzeugen der Klasse entsprechen, außer für Schüler mit Behinderung. In Autos muss man vom Beifahrersitz aus eingreifen und bremsen können; davon gibt es keine Ausnahme.
    * @key 10011384/p112/abs3/satz1
    * @key 10011384/p112/abs3/satz2 -/
def schulfahrzeugRichtig (kraftwagen : Bool) (wieUeblich : Wertung) (fuerBehinderteSchueler eingriffUndBremse : Bool) : Wertung :=
  Wertung.und (Wertung.ofBool (!kraftwagen || eingriffUndBremse)) (Wertung.oder (Wertung.ofBool fuerBehinderteSchueler) wieUeblich)

/-- Eine Gesellschaft, die der Fahrschule Lehrer oder Autos überlässt. -/
structure Leihgesellschaft where
  /-- Eigens dafür errichtet und im Firmenbuch eingetragen. -/
  dafuerErrichtet : Bool
  /-- Mehr als die Hälfte der Anteile und der nötigen Stimmen gehört Inhabern von Fahrschulen. -/
  mehrheitBeiFahrschulen : Bool
  /-- Nur solche Inhaber führen die Geschäfte. -/
  geschaeftsfuehrungBeiFahrschulen : Bool
  deriving DecidableEq, Repr

/-- § 112 Abs 1, 1a: Wird der Betrieb genehmigt? Räume, Lehrmittel und Autos sind da und überprüft, das Personal ist gesichert. Kommen Lehrer oder Autos von einer eigens dafür errichteten Gesellschaft, muss diese in der Hand von Fahrschulen sein. Bei anderen Vertragspartnern ist es offen (siehe Zweifel).
    * @key 10011384/p112/abs1/satz1
    * @key 10011384/p112/abs1/satz2
    * @key 10011384/p112/abs1/satz3
    * @key 10011384/p112/abs1a -/
def betriebGenehmigen (vorhanden autosRichtig personalGesichert ueberprueft : Bool) (leihe : Option Leihgesellschaft) : Wertung :=
  Wertung.und (Wertung.ofBool (vorhanden && autosRichtig && personalGesichert && ueberprueft))
    (match leihe with
    | none => .ja
    | some g => if g.dafuerErrichtet then Wertung.ofBool (g.mehrheitBeiFahrschulen && g.geschaeftsfuehrungBeiFahrschulen) else .offen)

/-- Was die Behörde zu einem Umbau gesagt hat. -/
inductive Antwort where
  | zugestimmt
  | abgelehnt
  | keine
  deriving DecidableEq, Repr

/-- § 112 Abs 4 Satz 1: Darf die Fahrschule am `heute` Schulräume oder Übungsplatz ändern? Mit Zustimmung, oder vorläufig, wenn die Behörde drei Wochen lang nicht entschieden hat. Zwei Lesarten des Modells: Die drei Wochen sind 21 Tage ab dem Tag des Ansuchens, ohne Verlängerung an freien Tagen. Und eine spätere Ablehnung beendet das vorläufige Recht.
    * @key 10011384/p112/abs4/satz1 -/
def umbauErlaubt (antrag heute : Datum) (a : Antwort) : Bool :=
  match a with
  | .zugestimmt => true
  | .abgelehnt => false
  | .keine => Datum.lt (antrag.plusTage 21) heute

/-! ### Leitung (§ 113) -/

/-- Warum der Inhaber die Fahrschule nicht selbst leitet. -/
inductive Grund where
  /-- Er ist so viele Tage abwesend. `selbstGewaehlt`: Er hat das selbst zu vertreten, etwa bei einer Reise, anders als bei Krankheit. -/
  | abwesend (tage : Nat) (selbstGewaehlt : Bool)
  /-- Die Behörde hat ihm die Leitung untersagt (§ 115 Abs 3). -/
  | untersagt
  /-- Er führt die Fahrschule nach einem Todesfall fort. `erfuelltP109`: Er erfüllt selbst die Voraussetzungen. -/
  | fortfuehrung (erfuelltP109 : Bool)
  | keiner
  deriving DecidableEq, Repr

/-- § 113 Abs 1 Satz 1 und Abs 2: Ist ein Fahrschulleiter nötig? Bei Abwesenheit ab dem 43. Tag. Wer schuld an der Abwesenheit ist, spielt dafür keine Rolle.
    * @key 10011384/p113/abs1/satz1
    * @key 10011384/p113/abs2/satz1
    * @key 10011384/p113/abs2/z1
    * @key 10011384/p113/abs2/z2
    * @key 10011384/p113/abs2/z3
    * @key 10011384/p113/abs2/z4 -/
def leiterNoetig (g : Grund) : Bool :=
  match g with
  | .abwesend t _ => decide (42 < t)
  | .untersagt => true
  | .fortfuehrung e => !e
  | .keiner => false

/-- § 113 Abs 1a Satz 1, Abs 3, 3a und 4: Wird der Leiter bewilligt? Es braucht einen Anlass, eine geeignete Person mit höchstens einer anderen Fahrschule und einen schriftlichen Vertrag. Zwei Standorte dürfen höchstens 50 km auseinanderliegen (§ 111 Abs 1, `entfernungMeter`). `willSichEntziehen`: Der Inhaber will sich mit langen oder wiederholten Abwesenheiten der eigenen Leitung entziehen. Das zählt nur, wenn er die Abwesenheit selbst zu vertreten hat.
    * @key 10011384/p113/abs1a/satz1
    * @key 10011384/p113/abs3
    * @key 10011384/p113/abs3a/satz1
    * @key 10011384/p113/abs3a/satz2
    * @key 10011384/p113/abs4/satz1
    * @key 10011384/p113/abs4/satz2 -/
def leiterBewilligen (g : Grund) (weitererStandort erfuelltP109 schonLeiterBerechtigt : Bool) (andereFahrschulen entfernungMeter : Nat) (schriftlicherVertrag : Bool) (willSichEntziehen : Wertung) : Wertung :=
  let sperre : Wertung := match g with | .abwesend _ true => Wertung.nicht willSichEntziehen | _ => .ja
  Wertung.und (Wertung.ofBool ((leiterNoetig g || weitererStandort) && (erfuelltP109 || schonLeiterBerechtigt) && Fahrschulbewilligung.leitungMoeglich (andereFahrschulen + 1) entfernungMeter && schriftlicherVertrag))
    (if weitererStandort then .ja else sperre)

/-- Um welche Pflicht es geht. -/
inductive Pflicht where
  /-- Pflichten aus dem Kraftfahrrecht samt Strafen dafür, etwa die Aufsicht über den Unterricht. -/
  | kraftfahrrecht
  | wirtschaft
  deriving DecidableEq, Repr

/-- Wer dafür einsteht. -/
inductive Verantwortlich where
  | besitzer
  | leiter
  deriving DecidableEq, Repr

/-- § 113 Abs 1 Satz 2, Abs 1a Satz 1 und Abs 1b: Wer ist verantwortlich? Gibt es einen Leiter, trägt er das Kraftfahrrecht und die Strafen; das Geschäft bleibt beim Inhaber.
    * @key 10011384/p113/abs1/satz2
    * @key 10011384/p113/abs1b -/
def verantwortlich (leiterBestellt : Bool) (p : Pflicht) : Verantwortlich := if leiterBestellt && p == .kraftfahrrecht then .leiter else .besitzer

/-! ### Entzug (§§ 112 Abs 5, 115) -/

/-- § 115 Abs 1: Ist die Bewilligung zu entziehen, weil die Fahrschule nicht arbeitet? `begonnen`: letzter Tag mit Betrieb, `none`: noch nie. Mehr als ein Jahr ohne Beginn oder mehr als sechs Monate ohne Unterbrechung geschlossen.
    * @key 10011384/p115/abs1 -/
def ruhtZuLange (bewilligt : Datum) (zuletztOffen : Option Datum) (heute : Datum) : Bool :=
  match zuletztOffen with
  | none => Datum.lt (bewilligt.plusJahre 1) heute
  | some z => Datum.lt (z.plusMonate 6) heute

/-- Zustand der Fahrschule. -/
structure Zustand where
  /-- Der Inhaber erfüllt die Voraussetzungen des § 109 noch. Fehlt nur der Führerschein aus gesundheitlichen Gründen, zählt das hier nicht. -/
  persoenlichErfuellt : Bool
  /-- Räume, Übungsplatz und Mittel sind noch da (§ 110). -/
  sachlichErfuellt : Bool
  /-- So viele Tage ist die Fahrschule jetzt ohne verantwortliche Leitung. Ist inzwischen ein Leiter bewilligt, sind es 0 (VwGH 91/11/0031). -/
  tageOhneLeitung : Nat
  /-- Die Schulung für Übungsfahrten wird mindestens einmal im Vierteljahr angeboten (§ 114 Abs 6a). -/
  schulungAngeboten : Bool
  deriving DecidableEq, Repr

/-- § 115 Abs 2: Liegt ein Grund für den Entzug vor?
    * @key 10011384/p115/abs2/satz1
    * @key 10011384/p115/abs2/lita
    * @key 10011384/p115/abs2/litb
    * @key 10011384/p115/abs2/litc
    * @key 10011384/p115/abs2/litd -/
def entzugsgrund (z : Zustand) : Bool := !z.persoenlichErfuellt || !z.sachlichErfuellt || decide (42 < z.tageOhneLeitung) || !z.schulungAngeboten

/-- Was die Behörde nach § 115 Abs 2 und 3 tun muss oder darf. -/
inductive Folge where
  | nichts
  | entzug
  /-- Entzug, oder statt dessen nur ein befristetes Verbot, die Fahrschule selbst zu führen. Die Wahl liegt bei der Behörde. -/
  | entzugOderBefristetesVerbot
  deriving DecidableEq, Repr

/-- § 115 Abs 2 und 3: Welche Folge hat der Zustand? `baldWiederErfuellt`: Es ist zu erwarten, dass die Voraussetzungen in absehbarer Zeit wieder da sind.
    * @key 10011384/p115/abs3 -/
def folge (z : Zustand) (baldWiederErfuellt : Bool) : Folge :=
  if !entzugsgrund z then .nichts else if baldWiederErfuellt then .entzugOderBefristetesVerbot else .entzug

/-- § 112 Abs 5: Widerruft die Behörde die Betriebsgenehmigung? Zuerst muss sie eine angemessene Frist zur Behebung setzen.
    * @key 10011384/p112/abs5/satz1 -/
def genehmigungWiderrufen (mangel fristGesetzt fristAbgelaufen behoben : Bool) : Bool := mangel && fristGesetzt && fristAbgelaufen && !behoben

/-! ### Sätze -/

/-- **Preise:** vollständig, mit allen Zuschlägen, leicht zu finden auf der Website. Bis 29. Juli 2026 war der Aushang beim Eingang nötig; heute ersetzt er die Website nicht. -/
theorem fahrschule_preise_im_internet :
    preiseRichtig ⟨2026, 7, 30⟩ false true true true .ja = .ja ∧ preiseRichtig ⟨2026, 7, 30⟩ true false true true .ja = .nein ∧ preiseRichtig ⟨2026, 7, 30⟩ false true false true .ja = .nein ∧ preiseRichtig ⟨2026, 7, 30⟩ false true true false .ja = .nein ∧
    preiseRichtig ⟨2026, 7, 30⟩ false true true true .nein = .nein ∧ preiseRichtig ⟨2026, 7, 30⟩ false true true true .offen = .offen ∧ preiseRichtig ⟨2026, 7, 29⟩ false true true true .ja = .nein ∧ preiseRichtig ⟨2026, 7, 29⟩ true false true true .nein = .ja ∧
    preiseRichtig ⟨2026, 7, 29⟩ true false true false .nein = .nein ∧ preiseRichtig ⟨2023, 12, 31⟩ true false true true .nein = .ja ∧ preiseRichtig ⟨2023, 12, 30⟩ true true true true .ja = .offen ∧
    familiennameNoetig .geschaeftsverkehr = true ∧ familiennameNoetig .schulfahrzeug = false ∧ familiennameNoetig .werbung = false := by decide

/-- **Fahrschulauto:** Der Lehrer muss vom Beifahrersitz aus bremsen können, auch bei Umbauten für Schüler mit Behinderung. -/
theorem fahrschule_schulfahrzeug :
    schulfahrzeugRichtig true .ja false true = .ja ∧ schulfahrzeugRichtig true .ja false false = .nein ∧ schulfahrzeugRichtig true .nein true false = .nein ∧ schulfahrzeugRichtig true .nein true true = .ja ∧
    schulfahrzeugRichtig true .nein false true = .nein ∧ schulfahrzeugRichtig true .offen false true = .offen ∧ schulfahrzeugRichtig false .ja false false = .ja := by decide

/-- Beispiel: eine Gesellschaft, die Fahrschulen gehört und von ihnen geführt wird. -/
def fahrschulGmbH : Leihgesellschaft := ⟨true, true, true⟩

/-- **Genehmigung:** Alles muss da und überprüft sein. Eine eigens errichtete Leihgesellschaft muss in der Hand von Fahrschulen sein; bei einer gewöhnlichen Leasingfirma ist es offen. -/
theorem fahrschule_betriebsgenehmigung :
    betriebGenehmigen true true true true none = .ja ∧ betriebGenehmigen false true true true none = .nein ∧ betriebGenehmigen true false true true none = .nein ∧ betriebGenehmigen true true false true none = .nein ∧ betriebGenehmigen true true true false none = .nein ∧
    betriebGenehmigen true true true true (some fahrschulGmbH) = .ja ∧ betriebGenehmigen true true true true (some { fahrschulGmbH with mehrheitBeiFahrschulen := false }) = .nein ∧
    betriebGenehmigen true true true true (some { fahrschulGmbH with geschaeftsfuehrungBeiFahrschulen := false }) = .nein ∧ betriebGenehmigen true true true true (some { fahrschulGmbH with dafuerErrichtet := false }) = .offen := by decide

/-- **Umbau:** Schweigt die Behörde drei Wochen, darf die Fahrschule vorläufig umbauen, ab dem Tag danach. -/
theorem fahrschule_umbau_drei_wochen :
    umbauErlaubt ⟨2027, 3, 1⟩ ⟨2027, 3, 22⟩ .keine = false ∧ umbauErlaubt ⟨2027, 3, 1⟩ ⟨2027, 3, 23⟩ .keine = true ∧ umbauErlaubt ⟨2027, 3, 1⟩ ⟨2027, 3, 2⟩ .zugestimmt = true ∧ umbauErlaubt ⟨2027, 3, 1⟩ ⟨2027, 6, 1⟩ .abgelehnt = false := by decide

/-- **Fahrschulleiter:** nötig, wenn der Inhaber länger als sechs Wochen fehlt. Der Leiter haftet dann für das Kraftfahrrecht, der Inhaber weiter für das Geschäft. -/
theorem fahrschule_leiter :
    leiterNoetig (.abwesend 42 false) = false ∧ leiterNoetig (.abwesend 43 false) = true ∧ leiterNoetig (.abwesend 43 true) = true ∧ leiterNoetig .untersagt = true ∧ leiterNoetig (.fortfuehrung false) = true ∧ leiterNoetig (.fortfuehrung true) = false ∧ leiterNoetig .keiner = false ∧
    verantwortlich true .kraftfahrrecht = .leiter ∧ verantwortlich true .wirtschaft = .besitzer ∧ verantwortlich false .kraftfahrrecht = .besitzer ∧ verantwortlich false .wirtschaft = .besitzer := by decide

/-- **Bewilligung des Leiters:** nur mit Anlass, Eignung, schriftlichem Vertrag und höchstens einer anderen Fahrschule im Umkreis von 50 km. Wer sich nur drücken will, bekommt keinen; wer krank ist, schon. -/
theorem fahrschule_leiter_bewilligung :
    leiterBewilligen (.abwesend 60 true) false true false 0 0 true .nein = .ja ∧ leiterBewilligen (.abwesend 60 true) false true false 0 0 true .ja = .nein ∧ leiterBewilligen (.abwesend 60 true) false true false 0 0 true .offen = .offen ∧
    leiterBewilligen (.abwesend 30 true) false true false 0 0 true .nein = .nein ∧ leiterBewilligen .keiner true true false 0 0 true .nein = .ja ∧ leiterBewilligen (.abwesend 10 true) true true false 0 0 true .ja = .ja ∧ leiterBewilligen .untersagt false true false 0 0 true .ja = .ja ∧
    leiterBewilligen .untersagt false false true 1 0 true .nein = .ja ∧ leiterBewilligen .untersagt false false false 0 0 true .nein = .nein ∧ leiterBewilligen .untersagt false true false 2 0 true .nein = .nein ∧ leiterBewilligen .untersagt false true false 0 0 false .nein = .nein ∧
    leiterBewilligen (.abwesend 60 false) false true false 0 0 true .ja = .ja ∧ leiterBewilligen .untersagt false true false 1 50000 true .nein = .ja ∧ leiterBewilligen .untersagt false true false 1 50001 true .nein = .nein ∧ leiterBewilligen .untersagt false true false 0 90000 true .nein = .ja := by decide

/-- **Stillstand:** Nach einem Jahr ohne Beginn oder mehr als sechs Monaten Pause ist die Bewilligung weg. -/
theorem fahrschule_stillstand :
    ruhtZuLange ⟨2026, 1, 10⟩ none ⟨2027, 1, 10⟩ = false ∧ ruhtZuLange ⟨2026, 1, 10⟩ none ⟨2027, 1, 11⟩ = true ∧ ruhtZuLange ⟨2020, 1, 10⟩ (some ⟨2026, 7, 1⟩) ⟨2027, 1, 1⟩ = false ∧ ruhtZuLange ⟨2020, 1, 10⟩ (some ⟨2026, 7, 1⟩) ⟨2027, 1, 2⟩ = true := by decide

/-- Beispiel: Alles ist in Ordnung. -/
def inOrdnung : Zustand := ⟨true, true, 0, true⟩

/-- **Entzug:** Er droht auch, wenn die Fahrschule keine Schulung für Übungsfahrten anbietet. Geht es bald wieder, genügt der Behörde ein befristetes Verbot. -/
theorem fahrschule_entzug :
    folge inOrdnung false = .nichts ∧ folge { inOrdnung with persoenlichErfuellt := false } false = .entzug ∧ folge { inOrdnung with sachlichErfuellt := false } false = .entzug ∧
    folge { inOrdnung with tageOhneLeitung := 42 } false = .nichts ∧ folge { inOrdnung with tageOhneLeitung := 43 } false = .entzug ∧ folge { inOrdnung with schulungAngeboten := false } false = .entzug ∧
    folge { inOrdnung with persoenlichErfuellt := false } true = .entzugOderBefristetesVerbot ∧ folge inOrdnung true = .nichts ∧
    genehmigungWiderrufen true true true false = true ∧ genehmigungWiderrufen true false true false = false ∧ genehmigungWiderrufen true true false false = false ∧ genehmigungWiderrufen true true true true = false ∧ genehmigungWiderrufen false true true false = false := by decide

end AustrianLawLean.KFG.Fahrschulbetrieb
