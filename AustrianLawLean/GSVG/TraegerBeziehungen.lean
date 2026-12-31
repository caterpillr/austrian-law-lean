import AustrianLawLean.ASVG.ErsatzVersicherungstraeger315
import AustrianLawLean.Grundlagen.Fristende

/-!
# GSVG: Kompetenzzentrum Begutachtung, Ansprüche zwischen den Trägern, KünstlerInnen-Servicezentrum (§§ 171a, 178 bis 183, 189a bis 189d)

Fassung: RIS, geltende Fassung am 31. Dezember 2026, CC BY 4.0. Gesetzesnummer `10008422`. GSVG § 171a (`NOR40278480`),
§ 178 (`NOR40122587`), § 179 (`NOR12098676`), § 180 (`NOR12098677`), § 181 (`NOR12098678`), § 182 (`NOR12098679`),
§ 182a (`NOR40178472`), § 182b (`NOR40146872`), § 183 (`NOR40215211`), § 189a (`NOR40210911`), § 189b
(`NOR40122591`), § 189c (`NOR40122592`), § 189d (`NOR40210912`). § 171a Abs 3a gilt seit 1. September 2026 (BGBl. I
Nr. 45/2026); davor galt die Fassung ohne Abs 3a. BGBl. I Nr. 147/2026 ändert diese Paragraphen nicht.

Personenkreis: Versicherte nach dem GSVG; für § 171a Abs 3a Untersuchte in den dort genannten Angelegenheiten ab dem
1. September 2026. Die §§ 178 bis 182b regeln, wer zwischen den Trägern die Kosten am Ende trägt. §§ 189a bis 189d betreffen
Kunstschaffende, § 189c solche, die ihre künstlerische Erwerbstätigkeit erstmals aufnehmen.

Gleich wie im ASVG (importiert) sind die Aufteilung nach Wochen (§ 315), der gedeckelte Ersatz ohne Arbeitsunfall (§ 316
Abs 2), die Frist der Einzelabrechnung (§ 319) und die Sechsjahresfrist (§ 320b). Anders ist das Ausmaß je Tag (§ 180 statt
§ 317); eine Ausnahme wie § 319a ASVG zwischen ÖGK und AUVA kennt das GSVG nicht.

Zitate:
* **§ 171a Abs 3a GSVG:** „ist in Angelegenheiten der Versicherungsfälle der geminderten Arbeitsfähigkeit und in den damit im
  Zusammenhang stehenden Angelegenheiten der beruflichen Rehabilitation bei der der Gutachtenserstellung zugrunde liegenden
  Untersuchung die Anwesenheit einer Person ihres Vertrauens zu ermöglichen. Hieraus entstehende Kosten werden nicht ersetzt.“
* **§ 178 GSVG:** „ab dem ersten Tag der fünften Woche nach dem Eintritt des Versicherungsfalles“
* **§ 179 Abs 1 GSVG:** „in den ersten vier Wochen nach dem Eintritt des Versicherungsfalles“
* **§ 180 Abs 1 GSVG:** „soweit jedoch zwischen den einzelnen ärztlichen Behandlungen mehr als 13 Kalendertage liegen, für jeden
  Behandlungstag ein Betrag in der Höhe von 25 v. H. des 360. Teiles“
* **§ 182 GSVG:** „bei sonstigem Verlust des Anspruches binnen sechs Jahren von dem Tag an, an dem der Versicherungsträger die
  letzte Leistung erbracht hat, geltend zu machen.“

* **§ 189c GSVG:** „auf Verlangen bei der Wahrnehmung ihrer Ansprüche und Erfüllung ihrer Pflichten aus der gesetzlichen
  Sozialversicherung und nach dem K-SVFG in besonderer Weise zu unterstützen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 31. Dezember 2026 (Justiz): `GSVG §182` 0 Treffer in den Rechtssätzen. §§ 171a, 178 bis 181, 183 und 189a bis 189d
nicht abgefragt; VwGH, VfGH und BVwG nicht abgefragt.

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz**
* § 171a Abs 3a nennt die ‚geminderte Arbeitsfähigkeit‘, Abs 2 und 4 desselben Paragraphen die ‚Erwerbsunfähigkeit‘, den
  Versicherungsfall des GSVG. Ob Abs 3a auch bei Erwerbsunfähigkeit gilt, ist offen.
* § 180 Abs 1 Satz 2 spricht von der Behandlung ‚am selben Wochentag der zweiten Woche‘, Satz 1 von ‚mehr als 13 Kalendertagen‘
  dazwischen; wie beide zusammenwirken, sagt der Text nicht. Gerechnet ist nur die Zahl der Tage dazwischen.

## Befunde

* **Vier Wochen Krankenversicherung, dann Unfallversicherung (`gsvg_wochen_aufteilung`).**

## Annahmen und Lesarten

* Tag 1 ist der Tag nach dem Eintritt des Versicherungsfalles (wie bei `ASVG.ErsatzVersicherungstraeger315`).
* § 179 Abs 1 nennt nur die Krankenbehandlung, § 178 alle Leistungen aus dem Versicherungsfall der Krankheit.
* Die Bemessungsgrundlage des § 181 Abs 1 ASVG und der Pflegegebührenersatz sind Eingaben.

## Mutation

Geprüft am 31. Dezember 2026 mit tools/mutiere.py. Die importierten Regeln tragen keine eigenen Mutanten. Der Überlebende in
`ersuchenZuEntsprechen183` (Argumente vertauscht) ist gleichwertig, beide Voraussetzungen werden verknüpft.

## Nicht modelliert

* @nicht-modelliert p171a/abs1: Einrichtung der Gesellschaft, keine Rechtsfolge für Versicherte.
* @nicht-modelliert p171a/abs2: Maßstab der Gutachten (Standards der Fachgesellschaften), kein Ergebnis.
* @nicht-modelliert p171a/abs3: Maßstab der Gutachten zur beruflichen Rehabilitation (Richtlinien des Dachverbandes).
* @nicht-modelliert p171a/abs3a/satz3: Informationspflicht gegenüber der versicherten Person; keine Folge genannt.
* @nicht-modelliert p171a/abs4: Aufbau einer Akademie, keine Rechtsfolge für Versicherte.
* @nicht-modelliert p180/abs1/litb/satz2: Verhältnis zur 13-Tage-Grenze unklar; gerechnet ist nur die Zahl der Tage dazwischen.
* @nicht-modelliert p180/abs2: Verrechnung durch Pauschbeträge aufgrund einer Vereinbarung; Höhe und Bestand liegen in der Vereinbarung.
* @nicht-modelliert p182a/t1: Verweis auf den Ausgleich des § 322a ASVG (`ASVG.ErsatzVersicherungstraeger315`); er gilt entsprechend.
* @nicht-modelliert p189a/t1: Einrichtung des Servicezentrums; die Leistungen stehen in §§ 189b und 189c.
* @nicht-modelliert p189d/t1/satz2: Inhalt des Berichts (Evaluierung), ohne Rechtsfolge für Kunstschaffende.
* @nicht-modelliert p182b/t1: Rechenkreis, Dokumentation und Berichte zwischen Träger und Unfallversicherung; kein Anspruch.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 171a, 178 bis 183, 189a bis 189d GSVG | `gsvg_wochen_aufteilung`

set_option autoImplicit false

namespace AustrianLawLean.GSVG.TraegerBeziehungen

open AustrianLawLean.AVG.Fristen (Datum)
open AustrianLawLean.Grundlagen.Fristende (rechtzeitigMitOderOhneVerschiebung)
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.ASVG.ErsatzVersicherungstraeger315

/-! ## Kompetenzzentrum Begutachtung (§ 171a) -/

/-- Worum es beim Gutachten geht. -/
inductive Angelegenheit where
  /-- Versicherungsfälle der geminderten Arbeitsfähigkeit. -/
  | gemindert
  /-- Damit zusammenhängende Angelegenheiten der beruflichen Rehabilitation. -/
  | rehabilitation
  /-- Erwerbsunfähigkeit (im GSVG der Versicherungsfall); Abs 3a nennt sie nicht. -/
  | erwerbsunfaehigkeit
  | andere
  deriving DecidableEq, Repr

/-- § 171a Abs 3a Sätze 1 und 3: Muss die Anwesenheit einer Vertrauensperson ermöglicht werden? Nur auf Wunsch (ohne ihn nein);
    bei geminderter Arbeitsfähigkeit und zugehöriger beruflicher Rehabilitation ja; bei Erwerbsunfähigkeit und anderem offen.
    Vor dem 1. September 2026 gab es Abs 3a nicht (offen, weil das Recht auf anderem beruhen kann).
    @key 10008422/p171a/abs3a/satz1 -/
def vertrauensperson (untersuchung : Datum) (wunsch : Bool) (art : Angelegenheit) : Wertung :=
  if untersuchung.toTag < (⟨2026, 9, 1⟩ : Datum).toTag then offen
  else if !wunsch then nein
  else match art with
  | .gemindert | .rehabilitation => ja
  | _ => offen

/-- § 171a Abs 3a Satz 2: Die Kosten der Vertrauensperson werden nicht ersetzt; aus dieser Regel folgt für die Zeit davor nichts.
    @key 10008422/p171a/abs3a/satz2 -/
def kostenVertrauenspersonErsetzt (untersuchung : Datum) : Wertung :=
  if untersuchung.toTag < (⟨2026, 9, 1⟩ : Datum).toTag then offen else nein

/-! ## Kranken- und Unfallversicherung (§§ 178 bis 180) -/

/-- §§ 178, 179 Abs 1: Wer die Aufwendungen am Ende trägt, wenn es zugleich ein Arbeitsunfall oder eine Berufskrankheit ist: bis
    Tag 28 die Krankenversicherung (§ 179 Abs 1), ab Tag 29 die Unfallversicherung (§ 178); sonst regeln die Bestimmungen nichts
    (`none`).
    @key 10008422/p178/t1/satz1
    @key 10008422/p178/t1/satz2
    @key 10008422/p179/abs1 -/
def traegtAmEnde (arbeitsunfallOderBK : Bool) (tag : Nat) : Option Traeger :=
  if arbeitsunfallOderBK then ASVG.ErsatzVersicherungstraeger315.traegtAmEnde false tag else none

/-- § 179 Abs 2: Stellt sich nachträglich heraus, dass es keine Folge eines Arbeitsunfalles ist, ersetzt der Versicherungsträger
    die Aufwendungen der Unfallversicherung höchstens bis zu den eigenen entsprechenden Leistungen der Krankenversicherung (Cent).
    @key 10008422/p179/abs2 -/
def ersatzOhneArbeitsunfall179 (aufwandUV entsprechendKV : Nat) : Nat := min aufwandUV entsprechendKV

/-- Ob eine Behandlung geschlossen bleibt: höchstens 13 Kalendertage zwischen zwei Behandlungen (§ 180 Abs 1 lit b). -/
def geschlossen (tageDazwischen : Nat) : Bool := tageDazwischen ≤ 13

/-- § 180 Abs 1: Ersatz je Behandlung (Cent, mit Bruchteilen): bei Anstaltspflege Pflegegebührenersatz und Transport (lit a),
    sonst 25 vH des 360. Teils der Bemessungsgrundlage je Kalendertag der Behandlungszeit, bei Abständen über 13 Tage je
    Behandlungstag (lit b).
    @key 10008422/p180/abs1/satz1
    @key 10008422/p180/abs1/lita
    @key 10008422/p180/abs1/litb/satz1 -/
def ersatz180 (anstaltspflege : Bool) (pflegegebuehr transport bemessung181 kalendertage behandlungstage tageDazwischen : Nat) :
    Rat :=
  if anstaltspflege then pflegegebuehr + transport
  else (bemessung181 : Rat) * (if geschlossen tageDazwischen then kalendertage else behandlungstage) / 1440

/-! ## Geltendmachung und Frist (§§ 181, 182) -/

/-- § 181: Bei Einzelabrechnung verfällt der Ersatzanspruch ohne Geltendmachung binnen sechs Monaten nach Ende der Leistungen;
    spätere schuldlose Kenntnis gibt zwei Wochen (wie § 319 ASVG). `none`: keine Einzelabrechnung.
    @key 10008422/p181/abs1
    @key 10008422/p181/abs2/satz1
    @key 10008422/p181/abs2/satz2 -/
def geltendmachung181 (einzelabrechnung : Bool) (leistungsende geltend : Datum) (kenntnis : Option Datum)
    (ohneVerschulden : Wertung) : Option Wertung :=
  geltendmachungRechtzeitig false einzelabrechnung leistungsende geltend kenntnis ohneVerschulden

/-- § 182: Sonstige Ansprüche der Träger untereinander verfallen sechs Jahre ab der letzten Leistung, soweit nichts anderes
    bestimmt ist (`sonderregel`: dann keine Antwort).
    @key 10008422/p182/t1 -/
def rechtzeitig182 (sonderregel : Bool) (letzteLeistung geltend : Datum) : Option Wertung :=
  rechtzeitig320b sonderregel letzteLeistung geltend

/-! ## Verwaltungshilfe (§ 183) -/

/-- § 183 Abs 1: Unterstützungspflicht der Träger untereinander (wie § 321 Abs 1 ASVG).
    @key 10008422/p183/abs1/satz1 -/
def ersuchenZuEntsprechen183 (zurAufgabenerfuellung inZustaendigkeit : Bool) : Wertung :=
  ersuchenZuEntsprechen zurAufgabenerfuellung inZustaendigkeit

/-- § 183 Abs 1 Satz 2: Die Hilfepflicht umfasst die automationsunterstützte Datenübermittlung für Melde- und Beitragsverfahren,
    Leistungen und Ersatzansprüche.
    @key 10008422/p183/abs1/satz2 -/
def datenumfasst183 (z : Zweck) : Wertung := datenuebermittlungUmfasst z

/-- § 183 Abs 2: Die Pensionsversicherung ist unverzüglich zu benachrichtigen, wenn die Unfallversicherung einem Pensionsbezieher
    Rente oder Anstaltspflege gewährt oder sich daran etwas ändert.
    @key 10008422/p183/abs2 -/
def pvZuBenachrichtigen183 (beziehtPension renteOderAnstaltspflege aenderung : Bool) : Bool :=
  pvZuBenachrichtigen beziehtPension renteOderAnstaltspflege aenderung

/-! ## KünstlerInnen-Servicezentrum (§§ 189b bis 189d) -/

/-- Worum die Anfrage beim Servicezentrum geht. -/
inductive Anliegen where
  /-- Auskunft nach Z 1 lit a bis g (Versicherungsverhältnisse, Beiträge, Service, Meldeverfahren, Anspruchsvoraussetzungen,
      Verfahren, Arbeitslosenversicherung). -/
  | auskunft
  /-- Unterstützung bei den Melde- und Auskunftspflichten nach §§ 18 bis 22 (Z 2). -/
  | meldepflichtHilfe
  /-- Entgegennahme und Weiterleitung eines Antrags auf Leistungen, freiwillige Versicherung, Erstattung, Differenzbeitrag,
      Versicherungszeiten oder Versicherungspflicht (Z 3) oder nach dem K-SVFG (Z 4). -/
  | antrag
  | anderes
  deriving DecidableEq, Repr

/-- § 189b: Gehört das Anliegen zu den Aufgaben? Die Aufzählung ist mit ‚insbesondere‘ offen.
    @key 10008422/p189b/t1/satz1
    @key 10008422/p189b/z1/satz1
    @key 10008422/p189b/z1/lita
    @key 10008422/p189b/z1/litb
    @key 10008422/p189b/z1/litc
    @key 10008422/p189b/z1/litd
    @key 10008422/p189b/z1/lite
    @key 10008422/p189b/z1/litf
    @key 10008422/p189b/z1/litg
    @key 10008422/p189b/z2
    @key 10008422/p189b/z3
    @key 10008422/p189b/z4 -/
def aufgabe189b : Anliegen → Wertung
  | .anderes => offen
  | _ => ja

/-- § 189c: Besondere Unterstützung für Personen, die erstmals ihre künstlerische Erwerbstätigkeit aufnehmen oder in absehbarer
    Zeit aufnehmen werden, auf Verlangen. Für andere sagt § 189c nichts (offen).
    @key 10008422/p189c/t1 -/
def besondereUnterstuetzung (erstmalig verlangt : Bool) : Wertung :=
  if !erstmalig then offen else if verlangt then ja else nein

/-- § 189d Satz 1: Bericht bis 30. Juni jedes Jahres, erstmals 2012 (`none`: davor keiner).
    @key 10008422/p189d/t1/satz1 -/
def monitoringRechtzeitig (jahr : Nat) (vorlage : Datum) : Option Wertung :=
  if jahr < 2012 then none else some (rechtzeitigMitOderOhneVerschiebung ⟨jahr, 6, 30⟩ vorlage)

/-! ## Sätze -/

/-- §§ 178, 179 Abs 1: Bis Tag 28 die Krankenversicherung, ab Tag 29 die Unfallversicherung. -/
theorem gsvg_wochen_aufteilung (tag : Nat) :
    (tag ≤ 28 → traegtAmEnde true tag = some .krankenversicherung) ∧
    (28 < tag → traegtAmEnde true tag = some .unfallversicherung) :=
  kv_traegt_bis_tag_28 tag

/-! ## Beispiele -/

/-- Vertrauensperson: Datum, Wunsch, Angelegenheit; Kosten. -/
example : vertrauensperson ⟨2026, 9, 1⟩ true .gemindert = ja ∧ vertrauensperson ⟨2026, 9, 1⟩ true .rehabilitation = ja ∧
    vertrauensperson ⟨2026, 8, 31⟩ true .gemindert = offen ∧ vertrauensperson ⟨2026, 9, 1⟩ false .gemindert = nein ∧
    vertrauensperson ⟨2026, 9, 1⟩ true .erwerbsunfaehigkeit = offen ∧ vertrauensperson ⟨2026, 9, 1⟩ true .andere = offen ∧
    kostenVertrauenspersonErsetzt ⟨2026, 9, 1⟩ = nein ∧ kostenVertrauenspersonErsetzt ⟨2026, 8, 31⟩ = offen := by decide +kernel

/-- Wochen; ohne Arbeitsunfall nichts geregelt; Deckel. -/
example : traegtAmEnde true 28 = some .krankenversicherung ∧ traegtAmEnde true 29 = some .unfallversicherung ∧
    traegtAmEnde false 29 = none ∧ ersatzOhneArbeitsunfall179 9000 7000 = 7000 ∧ ersatzOhneArbeitsunfall179 5000 7000 = 5000 := by
  decide

/-- Bemessung 144 000: je Tag 100; 13 Tage dazwischen zählen Kalendertage, 14 die Behandlungstage. -/
example : ersatz180 true 500 100 0 0 0 0 = 600 ∧ ersatz180 false 0 0 144000 30 3 13 = 3000 ∧
    ersatz180 false 0 0 144000 30 3 14 = 300 ∧ geschlossen 13 = true ∧ geschlossen 14 = false := by decide +kernel

/-- § 181 und § 182: Fristen (15. Juli 2026 Mittwoch). -/
example : geltendmachung181 true ⟨2026, 1, 15⟩ ⟨2026, 7, 15⟩ none nein = some ja ∧
    geltendmachung181 true ⟨2026, 1, 15⟩ ⟨2026, 7, 16⟩ none nein = some nein ∧
    geltendmachung181 false ⟨2026, 1, 15⟩ ⟨2026, 7, 15⟩ none nein = none ∧
    geltendmachung181 true ⟨2026, 1, 15⟩ ⟨2026, 9, 15⟩ (some ⟨2026, 9, 1⟩) ja = some ja ∧
    rechtzeitig182 false ⟨2020, 5, 4⟩ ⟨2026, 5, 4⟩ = some ja ∧ rechtzeitig182 false ⟨2020, 5, 4⟩ ⟨2026, 5, 5⟩ = some nein ∧
    rechtzeitig182 true ⟨2020, 5, 4⟩ ⟨2026, 5, 4⟩ = none := by decide +kernel

/-- § 183. -/
example : ersuchenZuEntsprechen183 true true = ja ∧ ersuchenZuEntsprechen183 true false = offen ∧
    datenumfasst183 .ersatzansprueche = ja ∧ datenumfasst183 .sonstiges = offen ∧
    pvZuBenachrichtigen183 true true false = true ∧ pvZuBenachrichtigen183 true false true = true ∧
    pvZuBenachrichtigen183 true false false = false ∧ pvZuBenachrichtigen183 false true true = false := by decide

/-- §§ 189b bis 189d (30. Juni 2026 Dienstag). -/
example : aufgabe189b .auskunft = ja ∧ aufgabe189b .meldepflichtHilfe = ja ∧ aufgabe189b .antrag = ja ∧
    aufgabe189b .anderes = offen ∧ besondereUnterstuetzung true true = ja ∧ besondereUnterstuetzung true false = nein ∧
    besondereUnterstuetzung false true = offen ∧ monitoringRechtzeitig 2011 ⟨2011, 6, 30⟩ = none ∧
    monitoringRechtzeitig 2012 ⟨2012, 6, 29⟩ = some ja ∧ monitoringRechtzeitig 2026 ⟨2026, 6, 30⟩ = some ja ∧
    monitoringRechtzeitig 2026 ⟨2026, 7, 1⟩ = some nein := by decide +kernel

end AustrianLawLean.GSVG.TraegerBeziehungen
