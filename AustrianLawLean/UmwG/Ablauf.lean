import AustrianLawLean.GesAusG.Vorbereitung
import AustrianLawLean.UmwG.Umwandlung
import AustrianLawLean.AktG.Glaeubiger226
import AustrianLawLean.AktG.Verschmelzung219
import AustrianLawLean.AktG.VerschmelzungEintragung223
import AustrianLawLean.UGB.FirmaFortfuehrung

/-!
# Umwandlungsgesetz: Ablauf der Umwandlung, Rechte der Minderheit, Eintragung (§§ 2 bis 4 UmwG)

Wer eine GmbH oder AG auf ihren Hauptgesellschafter umwandelt, braucht einen **Umwandlungsvertrag**, einen Bericht, meist eine Prüfung, einen notariell beurkundeten Beschluss und die Eintragung ins Firmenbuch. Die anderen Gesellschafter scheiden aus und bekommen Geld, die **Barabfindung**. Für die meisten Schritte verweist das Gesetz auf die Regeln über die Verschmelzung im Aktiengesetz und im GmbH-Gesetz.

Fassung: RIS, Umwandlungsgesetz (Gesetzesnummer `10003417`), geltende Fassung am 25. Dezember 2026, CC BY 4.0. § 2 (`NOR40254320`), § 3 (`NOR40109014`), § 4 (`NOR40070273`).

Verwendet werden auch § 2 Abs 3 (`NOR40109031`) und § 3 Abs 10 (`NOR40109032`) des Gesellschafter-Ausschlussgesetzes (GesAusG, `20004778`).

* **Eintragung:** Mit ihr geht das ganze Vermögen samt Schulden über, und die Kapitalgesellschaft ist erloschen.
* **Überprüfung:** Jeder ausgeschiedene Gesellschafter kann die Barabfindung vom Gericht prüfen lassen, auch wenn er für die Umwandlung gestimmt hat. Dafür hat er einen Monat ab der Bekanntmachung.
* **Anmeldung:** Der Vorstand oder die Geschäftsführung und der Hauptgesellschafter melden gemeinsam an und legen bis zu acht Urkunden bei.
* **Sicherheit für das Geld:** Ein Treuhänder muss die Barabfindungen oder eine Bankgarantie schon haben, bevor zur Versammlung eingeladen wird.

## Rechtsprechung

Abfrage am 25. Dezember 2026 nach Norm zu §§ 1 bis 6 UmwG (Justiz und VwGH), gelesen als Rechtssätze.

* **OGH RS0113262** (6 Ob 31/00b, 6 Ob 170/01w, 6 Ob 161/05b): »Demgegenüber rechtfertigt das zwingende Ausscheiden der Minderheitsgesellschafter im Fall einer verschmelzenden Umwandlung die Einräumung des Antragsrechts zur Überprüfung des Barabfindungsangebotes an alle Gesellschafter, unabhängig davon, ob sie der Umwandlung zugestimmt haben.« So `antragUeberpruefung`.
* **OGH RS0133048** (6 Ob 210/19d): Nach der Eintragung können Mängel »nicht zur Rückgängigmachung einer einmal wirksam gewordenen Umwandlung (Verschmelzung) führen«. Nach **RS0133049** gilt das »unabhängig von der Schwere des Mangels«, nach **RS0133050** auch für Beschlüsse, die die Umwandlung nur vorbereiten. So `klageNachEintragung`.
* **OGH RS0117284** (6 Ob 111/02w): »Beide Gesellschaften haben sich somit zwingend am Eintragungsverfahren zu beteiligen.« So `anmeldungVonAllen`.
* **OGH RS0131366** (6 Ob 25/17w): Die Umwandlung ist »sowohl bei der übertragenden Kapitalgesellschaft als auch beim übernehmenden Hauptgesellschafter (sofern dieser eingetragen oder einzutragen ist) zum Firmenbuch anzumelden und einzutragen«. So `eintragungsorte`.
* **OGH RS0108210** (6 Ob 124/97x), zur alten Rechtslage: Kommt die Anmeldung später als neun Monate nach dem Stichtag der Schlussbilanz an, »darf die Umwandlung nicht in das Firmenbuch eingetragen werden«. Nach **RS0108209** zählt das Einlangen. Heute steht die Frist in § 220 Abs 3 AktG, auf den § 2 Abs 3 verweist; gerechnet wird sie in `AktG.Verschmelzung219.schlussbilanzFrist220`.
* **OGH RS0109700** (6 Ob 335/97a, 7 Ob 38/98h, 6 Ob 76/17w), zu § 5 in der früheren Fassung: »Rechtsmissbrauch liegt nicht schon dann vor, wenn das Motiv für die Umwandlung der Ausschluss des Minderheitsgesellschafters war.« Nach **RS0109699** braucht der Beschluss keine sachliche Rechtfertigung.
* **OGH RS0123026** (6 Ob 235/07p, 6 Ob 236/07k, 6 Ob 267/08w, 6 Ob 203/20a): Gläubiger sind über § 226 AktG geschützt. Sie können Sicherheit verlangen, wenn sich ihre Lage verschlechtert (`AktG.Glaeubiger226.sicherheit226`).

**Materialien:** Erläuterungen zu 32 BlgNR XX. GP: Hält der Hauptgesellschafter alle Anteile, kann die Prüfung entfallen (§ 232 AktG). Bei der GmbH entfällt der Bericht, wenn alle Gesellschafter darauf verzichten (§ 100 GmbHG). Hauptgesellschafter kann auch ein Verein, eine Stiftung oder ein Mensch sein.

## Befunde

* **Wer zugestimmt hat, kann das Geld trotzdem prüfen lassen** (`umwg_antrag_wer`). Das unterscheidet die Umwandlung von der Spaltung. Eine Mindestbeteiligung gibt es nicht.
* **Nach der Eintragung ist es zu spät, die Umwandlung zu bekämpfen** (`umwg_nach_eintragung`), auch bei schweren Fehlern. Übrig bleiben Schadenersatz und die Überprüfung der Barabfindung.
* **Die Eintragung heilt den fehlenden Notar** (`umwg_wirkungen`): Ohne notarielle Beurkundung ist der Beschluss mangelhaft, mit der Eintragung nicht mehr.

## Spannungen

### Nach der Eintragung schließt der OGH jede neue Klage aus
**Art:** Höchstgericht

**Wortlaut:** § 2 Abs 3 verweist auf § 230 AktG (`NOR12038749`). Dessen Abs 1 lautet: „Nach der Eintragung der Verschmelzung in das Firmenbuch ist eine Anfechtung des Verschmelzungsbeschlusses der übertragenden Gesellschaft gegen die übernehmende Gesellschaft zu richten.“ Das klingt, als gäbe es die Klage noch. Abs 2 sagt aber: „Mängel der Verschmelzung lassen die Wirkungen der Eintragung gemäß § 225a Abs. 3 unberührt.“ Darauf stützt sich der OGH.

**Rechtsprechung:** OGH RS0133049 (6 Ob 210/19d), 19. Dezember 2019: »Nach der Eintragung der Umwandlung (Verschmelzung) in das Firmenbuch kann selbst bei schwersten Mängeln keine Anfechtungs- oder Nichtigkeitsklage erhoben werden«.

**Modell:** `klageNachEintragung` fragt nach der Sicht. Nach der Rechtsprechung ist die Klage ausgeschlossen, nach dem Wortlaut ist es nicht geregelt.

## Auslegung

* **Zweite Runde bei der Überprüfung:** Nach § 225e Abs 2 AktG können andere binnen eines weiteren Monats nach der Bekanntmachung eines Antrags nachziehen, wenn sie die Voraussetzungen des § 225c Abs 3 AktG erfüllen. Gerade diesen Absatz nimmt § 2 Abs 3 UmwG aus. Außerdem müsste man bis zum Antrag beteiligt gewesen sein (§ 225c Abs 3 Z 1 AktG), und mit der Eintragung ist die Gesellschaft erloschen. Ob ein Ausgeschiedener nachziehen kann, ist daher `offen`. Eine mögliche Lesart: Es genügt, bis zur Eintragung beteiligt gewesen zu sein.
* **Beschluss durch eine Straftat:** Ob die Umwandlung auch dann nach der Eintragung bestehen bleibt, lässt der OGH ausdrücklich offen (6 Ob 210/19d, 6 Ob 73/24i). Das Modell rechnet diesen Fall nicht.
* **Wer Optionen oder Bezugsrechte hat,** bekommt nach § 2 Abs 2 Z 3 auch eine Barabfindung. Vom Antrag auf Überprüfung spricht das Gesetz nur bei Gesellschaftern. Das Modell sagt `offen`.
* **GmbH ohne Aufsichtsrat:** § 2 Abs 3 Z 4 verlangt einen Antrag des Aufsichtsrats. Gibt es keinen, stellt ihn nach § 100 Abs 2 GmbHG die Geschäftsführung.
* **Treuhänder ohne Minderheit:** Bekommt niemand eine Barabfindung, hat der Treuhänder nichts zu tun. Das Gesetz macht dafür keine Ausnahme. Das Modell sagt `offen`.
* **Erklärung des Vorstands (§ 3 Abs 1 Z 7):** Bei der GmbH gibt sie die Geschäftsführung ab.

## Zeitlicher Bereich

`klagefreiErklaerung` gilt für Beschlüsse ab 1. August 2009, `ueberpruefungRechtzeitig` für Eintragungen ab 1. August 2009. Davor geben beide kein Ergebnis. Fristen im Frühjahr 2020 rechnen beide mit der Hemmung des § 2 1. COVID-19-JuBG. `billigkeit` und `klageNachEintragung` gelten ab 1. Juli 1996. Alle anderen Funktionen fragen nicht nach dem Datum und geben das heutige Recht wieder; das Übergangsrecht steht in `UmwG.Uebergang`.

## Nicht modelliert

* @nicht-modelliert p1/t1: Was eine Umwandlung ist. Die Wege stehen in § 2 und § 5.
* @nicht-modelliert p2/abs3/z2: Den Umwandlungsvertrag schließen die Gesellschaft und der Hauptgesellschafter; statt des Umtauschverhältnisses steht die Abfindung im Vertrag. Zu rechnen ist nichts.
* @nicht-modelliert p2/abs3/z4/satz2: Was der Prüfer prüft: ob die Barabfindung angemessen ist.
* @nicht-modelliert p2/abs2/z3/satz2: Bewertung; Stichtag ist der Tag des Beschlusses.
* @nicht-modelliert p2/abs2/z3/satz3: Bewertung entzogener Sonderrechte.
* @nicht-modelliert p2/abs2/z3/satz6: Die Kosten trägt der Hauptgesellschafter; zu rechnen ist nichts.
* Die Einzelheiten zur Bankgarantie (`GesAusG.Vorbereitung.sicherungGenuegt`) und die Verfahrensregeln der §§ 225f bis 225m AktG (`AktG.Gremium225g`).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 2 bis 4 UmwG (Wirkungen der Eintragung; welche Regeln der Verschmelzung gelten; Antrag auf Überprüfung der Barabfindung; Umwandlungsprüfer, Auskunft und Treuhänder; Anmeldung mit Beilagen; Firma), OGH RS0113262, RS0117284, RS0131366, RS0133049 | `umwg_wirkungen`, `umwg_nach_eintragung`, `umwg_verweisung`, `umwg_antrag_wer`, `umwg_antrag_frist`, `umwg_zweite_runde`, `umwg_pruefer`, `umwg_auskunft`, `umwg_treuhaender`, `umwg_anmeldung`, `umwg_beilagen`, `umwg_klagefrei`, `umwg_firma`

namespace AustrianLawLean.UmwG.Ablauf

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (Fristkalender argKalender)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)
open AustrianLawLean.ZPO.UebergangRegel (KalenderTag kt)
open AustrianLawLean.ZPO.Revisionszulaessigkeit502 (folgeWenn)
open AustrianLawLean.AktG.VerschmelzungEintragung223 (Klagestand225 klagefreiStand225 Vorlageform225 billigkeit225a)
open AustrianLawLean.AktG.Glaeubiger226 (Sicht230 neueKlageNachEintragung230)
open AustrianLawLean.UGB.FirmaFortfuehrung (Fortfuehrung fortfuehrungErwerb)

/-! ## Wirkungen der Eintragung (§ 2 Abs 2 und 4) -/

/-- Was mit der Eintragung eintritt. -/
inductive Wirkung where
  /-- Vermögen und Schulden sind auf den Hauptgesellschafter übergegangen (Z 1). -/
  | vermoegenUebergegangen
  /-- Die Kapitalgesellschaft ist erloschen, ohne eigene Löschung (Z 2). -/
  | gesellschaftErloschen
  /-- Die anderen haben Anspruch auf die Barabfindung (Z 3). -/
  | anspruchAufBarabfindung
  deriving DecidableEq, Repr

/-- **§ 2 Abs 2:** Welche Wirkungen sind am Tag `tag` eingetreten? Vor der Eintragung bei der umgewandelten Gesellschaft keine, ab diesem Tag alle drei zugleich.
    * @key p2/abs2/satz1
    * @key p2/abs2/z1/satz1
    * @key p2/abs2/z2
    * @key p2/abs2/z3/satz1 -/
def wirkungen (eintragung : Option KalenderTag) (tag : KalenderTag) : List Wirkung :=
  if eintragung.any (fun e => Datum.le e.val tag.val) then [.vermoegenUebergegangen, .gesellschaftErloschen, .anspruchAufBarabfindung] else []

/-- **§ 2 Abs 4 und Abs 2 Z 4:** Ist die Form des Beschlusses in Ordnung? Er muss notariell beurkundet sein; die Eintragung heilt den Mangel.
    * @key p2/abs2/z4
    * @key p2/abs4 -/
def formInOrdnung (notariellBeurkundet eingetragen : Bool) : Bool := notariellBeurkundet || eingetragen

/-- Vor der Eintragung ist nichts übergegangen, ab diesem Tag alles. Ohne Notar hilft nur die Eintragung. -/
theorem umwg_wirkungen :
    wirkungen (some (kt 2026 3 2)) (kt 2026 3 1) = [] ∧ wirkungen (some (kt 2026 3 2)) (kt 2026 3 2) = [.vermoegenUebergegangen, .gesellschaftErloschen, .anspruchAufBarabfindung] ∧
    wirkungen none (kt 2026 3 2) = [] ∧
    formInOrdnung false false = false ∧ formInOrdnung false true = true ∧ formInOrdnung true false = true := by
  decide

/-- **§ 2 Abs 2 Z 1 Satz 2:** Richtet sich der Umfang von Lieferpflichten nach Billigkeit? Dieselbe Regel wie bei der Verschmelzung (`billigkeit225a`): Verträge, die noch keine Seite ganz erfüllt hat, bringen Pflichten zusammen, die unvereinbar sind oder zusammen den Hauptgesellschafter unbillig schwer treffen.
    * @key p2/abs2/z1/satz2 -/
def billigkeit (tag : Datum) (vonKeinerSeiteErfuellt treffenZusammen : Bool) (unvereinbar schwereUnbilligkeit : Wertung) : Option Ausgang :=
  billigkeit225a tag vonKeinerSeiteErfuellt treffenZusammen unvereinbar schwereUnbilligkeit

/-- **§ 2 Abs 3 mit § 230 AktG, OGH RS0133049:** Kann man den Beschluss nach der Eintragung noch mit einer neuen Klage bekämpfen? -/
def klageNachEintragung (tag : Datum) (s : Sicht230) (eingetragen : Bool) : Option Ausgang := neueKlageNachEintragung230 tag s eingetragen

/-- Nach der Eintragung ist eine neue Klage nach der Rechtsprechung ausgeschlossen. Unvereinbare Lieferpflichten werden nach Billigkeit bemessen, wenn der Vertrag noch auf beiden Seiten offen war. -/
theorem umwg_nach_eintragung :
    klageNachEintragung ⟨2026, 3, 3⟩ .rechtsprechung true = some .ausgeschlossen ∧
    klageNachEintragung ⟨2026, 3, 3⟩ .wortlaut true = some .nichtGeregelt ∧
    klageNachEintragung ⟨2026, 3, 1⟩ .rechtsprechung false = some .nichtGeregelt ∧
    billigkeit ⟨2026, 3, 3⟩ true true .ja .nein = some .besteht ∧ billigkeit ⟨2026, 3, 3⟩ true true .nein .ja = some .besteht ∧
    billigkeit ⟨2026, 3, 3⟩ false true .ja .nein = some .nichtGeregelt ∧ billigkeit ⟨2026, 3, 3⟩ true false .ja .nein = some .nichtGeregelt := by
  decide

/-! ## Welche Regeln der Verschmelzung gelten (§ 2 Abs 3) -/

/-- Regeln über die Verschmelzung im Aktiengesetz und im GmbH-Gesetz. -/
inductive Vorschrift where
  /-- §§ 220 bis 221a AktG: Vertrag, Bericht, Prüfung, Aufsichtsrat, Beschluss, Vorbereitung der Versammlung. -/
  | aktg220bis221a
  /-- §§ 222 bis 224 AktG: Nachgründung, Kapitalerhöhung, Gewährung von Aktien. -/
  | aktg222bis224
  /-- § 225 AktG: Anmeldung. Dafür hat das UmwG den § 3. -/
  | aktg225
  /-- § 225a Abs 2 AktG: Treuhänder als Voraussetzung der Eintragung. -/
  | aktg225aAbs2
  /-- § 225a Abs 1 und 3 AktG: Eintragung und Wirkungen. Dafür hat das UmwG § 2 Abs 2 und § 3. -/
  | aktg225aAbs1und3
  /-- §§ 225b bis 225m AktG ohne die drei Ausnahmen: Überprüfung durch das Gericht. -/
  | aktg225bbis225m
  /-- § 225c Abs 3 und 4 AktG: Einschränkung, wer den Antrag stellen darf. -/
  | aktg225cAbs3und4
  /-- § 225e Abs 3 zweiter Satz AktG: Aktien statt Geld. -/
  | aktg225eAbs3Satz2
  /-- § 225j AktG: zusätzliche Aktien. -/
  | aktg225j
  /-- §§ 226 bis 232 AktG: Gläubigerschutz, Schadenersatz, Anfechtung, vereinfachtes Verfahren. -/
  | aktg226bis232
  /-- §§ 97, 98 und 100 GmbHG: Vorbereitung, Beschluss, Bericht und Prüfung. -/
  | gmbhg97und98und100
  /-- §§ 99 und 101 GmbHG: besondere Zustimmungen, Kapitalerhöhung. -/
  | gmbhg99und101
  deriving DecidableEq, Repr

/-- **§ 2 Abs 3 (Einleitung):** Gilt die Vorschrift sinngemäß für die umzuwandelnde Gesellschaft? `besteht`: ja. `ausgeschlossen`: ausdrücklich ausgenommen. `nichtGeregelt`: nicht genannt.
    * @key p2/abs3/satz1 -/
def verweisung : Vorschrift → Ausgang
  | .aktg220bis221a | .aktg225aAbs2 | .aktg225bbis225m | .aktg226bis232 | .gmbhg97und98und100 => .besteht
  | .aktg225cAbs3und4 | .aktg225eAbs3Satz2 | .aktg225j => .ausgeschlossen
  | .aktg222bis224 | .aktg225 | .aktg225aAbs1und3 | .gmbhg99und101 => .nichtGeregelt

/-- Der Gläubigerschutz gilt, die Einschränkung des Antragsrechts ausdrücklich nicht, und die besonderen Zustimmungen des § 99 GmbHG nennt das Gesetz nicht. -/
theorem umwg_verweisung :
    verweisung .aktg226bis232 = .besteht ∧ verweisung .aktg225cAbs3und4 = .ausgeschlossen ∧ verweisung .aktg225j = .ausgeschlossen ∧
    verweisung .aktg225eAbs3Satz2 = .ausgeschlossen ∧ verweisung .gmbhg99und101 = .nichtGeregelt ∧ verweisung .aktg225 = .nichtGeregelt ∧
    verweisung .gmbhg97und98und100 = .besteht ∧ verweisung .aktg220bis221a = .besteht ∧ verweisung .aktg225aAbs2 = .besteht ∧
    verweisung .aktg225bbis225m = .besteht ∧ verweisung .aktg222bis224 = .nichtGeregelt ∧ verweisung .aktg225aAbs1und3 = .nichtGeregelt := by
  decide

/-! ## Überprüfung der Barabfindung (§ 2 Abs 3 Z 3) -/

/-- Wer die Barabfindung prüfen lassen will. -/
inductive Antragsteller where
  /-- Ausgeschiedener Gesellschafter; `zugestimmt`: hat für die Umwandlung gestimmt. -/
  | gesellschafter (zugestimmt : Bool)
  /-- Hat ein Options-, Umtausch- oder Bezugsrecht. -/
  | bezugsberechtigt
  /-- Der Hauptgesellschafter oder ein Außenstehender. -/
  | anderer
  deriving DecidableEq, Repr

/-- **§ 2 Abs 3 Z 3 Satz 2, OGH RS0113262:** Kann er den Antrag auf Überprüfung stellen? Jeder ausgeschiedene Gesellschafter, auch wenn er zugestimmt hat. Wer schriftlich oder zur Niederschrift verzichtet hat (§ 225d AktG), kann es nicht.
    * @key p2/abs3/z3/satz2 -/
def antragUeberpruefung (a : Antragsteller) (wirksamVerzichtet : Bool) : Ausgang :=
  match a with
  | .anderer => .nichtGeregelt
  | .gesellschafter _ => if wirksamVerzichtet then .ausgeschlossen else .besteht
  | .bezugsberechtigt => if wirksamVerzichtet then .ausgeschlossen else .offen

/-- Ob ein Gesellschafter zugestimmt hat, ändert nichts. Nur ein Verzicht nimmt ihm den Antrag. -/
theorem umwg_antrag_wer (zugestimmt verzichtet : Bool) :
    antragUeberpruefung (.gesellschafter zugestimmt) verzichtet = antragUeberpruefung (.gesellschafter false) verzichtet ∧
    antragUeberpruefung (.gesellschafter zugestimmt) false = .besteht ∧ antragUeberpruefung (.gesellschafter zugestimmt) true = .ausgeschlossen ∧
    antragUeberpruefung .bezugsberechtigt false = .offen ∧ antragUeberpruefung .bezugsberechtigt true = .ausgeschlossen ∧
    antragUeberpruefung .anderer false = .nichtGeregelt := by
  cases zugestimmt <;> cases verzichtet <;> decide

/-- **§ 2 Abs 3 Z 3 Satz 2 mit § 225e Abs 2 AktG:** Kommt der Antrag rechtzeitig? Ein Monat ab der Bekanntmachung der Eintragung. Hat das Gericht schon einen anderen Antrag bekannt gemacht (`andererAntrag`), gibt es ab dann einen weiteren Monat; siehe Auslegung zu `durchgehendBeteiligt`. `ediktsdatei` ist nur für Eintragungen bis 30. November 2022 nötig.
    * @key p2/abs3/z3/satz2 -/
def ueberpruefungRechtzeitig (k : Fristkalender) (eintragung : KalenderTag) (ediktsdatei andererAntrag : Option KalenderTag)
    (aufgabe einlangen : KalenderTag) (richtigesGericht : Bool) : Option Wertung :=
  AustrianLawLean.AktG.Ueberpruefung225c.antragRechtzeitig225e k eintragung ediktsdatei andererAntrag .offen
    aufgabe.val.toTag einlangen.val.toTag richtigesGericht

/-- Eingetragen am Montag, dem 2. März 2026: Der Antrag kann bis Donnerstag, 2. April 2026, gestellt werden. Sicher ist das nur, wenn er dann schon bei Gericht ist. Ob es genügt, ihn rechtzeitig an das richtige Gericht abzuschicken, ist `offen`. -/
theorem umwg_antrag_frist :
    ueberpruefungRechtzeitig (argKalender .offen) (kt 2026 3 2) none none (kt 2026 4 2) (kt 2026 4 2) true = some .ja ∧
    ueberpruefungRechtzeitig (argKalender .offen) (kt 2026 3 2) none none (kt 2026 4 7) (kt 2026 4 7) true = some .nein ∧
    ueberpruefungRechtzeitig (argKalender .offen) (kt 2026 3 2) none none (kt 2026 4 1) (kt 2026 4 7) true = some .offen ∧
    ueberpruefungRechtzeitig (argKalender .offen) (kt 2026 3 2) none none (kt 2026 4 1) (kt 2026 4 7) false = some .nein ∧
    ueberpruefungRechtzeitig (argKalender .offen) (kt 2009 7 31) (some (kt 2009 8 3)) none (kt 2009 8 4) (kt 2009 8 4) true = none := by
  decide +kernel

/-- Ob jemand, der den ersten Monat versäumt hat, nach der Bekanntmachung eines fremden Antrags nachziehen kann, ist `offen`. Nach dem weiteren Monat ist es sicher zu spät. -/
theorem umwg_zweite_runde :
    ueberpruefungRechtzeitig (argKalender .offen) (kt 2026 3 2) none (some (kt 2026 5 4)) (kt 2026 6 2) (kt 2026 6 2) true = some .offen ∧
    ueberpruefungRechtzeitig (argKalender .offen) (kt 2026 3 2) none (some (kt 2026 5 4)) (kt 2026 4 2) (kt 2026 4 2) true = some .ja ∧
    ueberpruefungRechtzeitig (argKalender .offen) (kt 2026 3 2) none (some (kt 2026 5 4)) (kt 2026 6 8) (kt 2026 6 8) true = some .nein := by
  decide +kernel

/-! ## Vertrag, Bericht, Prüfung, Auskunft, Treuhänder (§ 2 Abs 3 Z 2 und 4 bis 7) -/

/-- Was der Umwandlungsbericht enthalten muss. -/
inductive Berichtspunkt where
  /-- Die voraussichtlichen Folgen der Umwandlung (§ 220a AktG). -/
  | folgen
  /-- Der Umwandlungsvertrag (§ 220a AktG). -/
  | vertrag
  /-- Die Maßnahmen für Inhaber von Schuldverschreibungen und Genussrechten (§§ 220a, 226 Abs 3 AktG). -/
  | massnahmenNach226Abs3
  /-- Warum die Barabfindung angemessen ist. -/
  | angemessenheit
  /-- Besondere Schwierigkeiten bei der Bewertung. -/
  | bewertungsschwierigkeiten
  /-- Hinweis, dass jeder Minderheitsgesellschafter eine angemessene Abfindung bekommt. -/
  | hinweisAufAbfindung
  /-- Hinweis auf den Antrag auf Überprüfung und die Frist von einem Monat. -/
  | hinweisAufUeberpruefung
  deriving DecidableEq, Repr

/-- **§ 2 Abs 3 Z 3 mit § 220a AktG:** Welche der Punkte, die das Gesetz nennt, fehlen im Umwandlungsbericht? `massnahmen`: Es gibt Schuldverschreibungen oder Genussrechte, für die § 226 Abs 3 AktG Maßnahmen verlangt. Ob der Bericht ausführlich genug ist, ist eine Wertung.
    * @key p2/abs3/z3/satz1
    * @key p2/abs3/z3/satz2 -/
def berichtFehlt (massnahmen besondereSchwierigkeiten : Bool) (enthalten : List Berichtspunkt) : List Berichtspunkt :=
  let noetig : List Berichtspunkt :=
    [.folgen, .vertrag, .angemessenheit, .hinweisAufAbfindung, .hinweisAufUeberpruefung] ++ (if massnahmen then [.massnahmenNach226Abs3] else []) ++
      (if besondereSchwierigkeiten then [.bewertungsschwierigkeiten] else [])
  noetig.filter (fun p => !enthalten.contains p)

/-- Wer für die Gesellschaft den Antrag auf Bestellung des Prüfers stellt. -/
inductive AntragDerGesellschaft where
  /-- Der Aufsichtsrat. -/
  | aufsichtsrat
  /-- Die Geschäftsführung oder der Vorstand; `aufsichtsratVorhanden`: Es gibt einen Aufsichtsrat. -/
  | geschaeftsfuehrung (aufsichtsratVorhanden : Bool)
  /-- Niemand. -/
  | niemand
  deriving DecidableEq, Repr

/-- **§ 2 Abs 3 Z 4 Satz 1 und 2, für die GmbH ohne Aufsichtsrat § 100 Abs 2 GmbHG:** Kann das Gericht den Umwandlungsprüfer bestellen? Nur auf gemeinsamen Antrag der Gesellschaft und des Hauptgesellschafters. Er prüft dann vor allem, ob die Barabfindung angemessen ist.
    * @key p2/abs3/z4/satz1 -/
def prueferBestellbar (g : AntragDerGesellschaft) (hauptgesellschafterBeantragt : Bool) : Bool :=
  hauptgesellschafterBeantragt && match g with
    | .aufsichtsrat => true
    | .geschaeftsfuehrung aufsichtsratVorhanden => !aufsichtsratVorhanden
    | .niemand => false

/-- Es braucht beide Seiten. Die Geschäftsführung kann den Antrag nur stellen, wenn es keinen Aufsichtsrat gibt. Ein Bericht, der nur die Angemessenheit begründet, ist unvollständig. -/
theorem umwg_pruefer :
    prueferBestellbar .aufsichtsrat true = true ∧ prueferBestellbar .aufsichtsrat false = false ∧ prueferBestellbar .niemand true = false ∧
    prueferBestellbar (.geschaeftsfuehrung false) true = true ∧ prueferBestellbar (.geschaeftsfuehrung true) true = false ∧
    berichtFehlt false false [] = [.folgen, .vertrag, .angemessenheit, .hinweisAufAbfindung, .hinweisAufUeberpruefung] ∧
    berichtFehlt false false [.angemessenheit] = [.folgen, .vertrag, .hinweisAufAbfindung, .hinweisAufUeberpruefung] ∧
    berichtFehlt true true [.folgen, .vertrag, .angemessenheit, .hinweisAufAbfindung, .hinweisAufUeberpruefung] = [.massnahmenNach226Abs3, .bewertungsschwierigkeiten] ∧
    berichtFehlt false false [.folgen, .vertrag, .angemessenheit, .hinweisAufAbfindung, .hinweisAufUeberpruefung] = [] := by
  decide

/-- Wer vom Hauptgesellschafter etwas wissen will. -/
inductive Fragender where
  /-- Der Umwandlungsprüfer. -/
  | pruefer
  /-- Ein Gesellschafter in der Versammlung. -/
  | gesellschafterInVersammlung
  /-- Ein Gesellschafter einer GmbH außerhalb der Versammlung. -/
  | gmbhGesellschafterAusserhalb
  /-- Ein Aktionär außerhalb der Versammlung. -/
  | aktionaerAusserhalb
  deriving DecidableEq, Repr

/-- **§ 2 Abs 3 Z 4 Satz 3 und Z 6:** Muss er Auskunft über den Hauptgesellschafter bekommen? Gesellschafter nur über Wesentliches und nicht, wenn ein Grund nach § 118 Abs 3 AktG vorliegt, die Auskunft zu verweigern. Der Prüfer hat sein eigenes Auskunftsrecht.
    * @key p2/abs3/z4/satz3
    * @key p2/abs3/z6/satz1
    * @key p2/abs3/z6/satz2
    * @key p2/abs3/z6/satz3 -/
def auskunft (f : Fragender) (wesentlich verweigerungsgrund : Wertung) : Ausgang :=
  match f with
  | .pruefer => .besteht
  | .aktionaerAusserhalb => .nichtGeregelt
  | _ => folgeWenn (Wertung.und wesentlich (Wertung.nicht verweigerungsgrund))

/-- **§ 2 Abs 3 Z 6 Satz 3:** Fehlt in der Einberufung der Hinweis auf das Recht auf Auskunft? Nötig ist er nur bei der GmbH.
    * @key p2/abs3/z6/satz3 -/
def auskunftshinweisFehlt (gmbh hinweisEnthalten : Bool) : Bool := gmbh && !hinweisEnthalten

/-- **§ 2 Abs 3 Z 5:** Muss ein Gutachten über die Barabfindung vorgelegt werden? Ja, außer es gibt einen Grund nach § 118 Abs 3 AktG.
    * @key p2/abs3/z5 -/
def gutachtenVorlegen (vorhanden : Bool) (verweigerungsgrund : Wertung) : Ausgang :=
  folgeWenn (Wertung.und (Wertung.ofBool vorhanden) (Wertung.nicht verweigerungsgrund))

/-- Bei der GmbH darf man auch vor der Versammlung fragen, bei der AG nur dort. -/
theorem umwg_auskunft :
    auskunft .gmbhGesellschafterAusserhalb .ja .nein = .besteht ∧ auskunft .aktionaerAusserhalb .ja .nein = .nichtGeregelt ∧
    auskunft .gesellschafterInVersammlung .ja .nein = .besteht ∧ auskunft .gesellschafterInVersammlung .ja .ja = .nichtGeregelt ∧
    auskunft .gesellschafterInVersammlung .nein .nein = .nichtGeregelt ∧ auskunft .gesellschafterInVersammlung .ja .offen = .offen ∧
    auskunft .pruefer .nein .ja = .besteht ∧ auskunftshinweisFehlt true false = true ∧ auskunftshinweisFehlt true true = false ∧ auskunftshinweisFehlt false false = false ∧
    gutachtenVorlegen true .nein = .besteht ∧ gutachtenVorlegen true .ja = .nichtGeregelt ∧ gutachtenVorlegen false .nein = .nichtGeregelt := by
  decide

/-- **§ 2 Abs 3 Z 7 mit § 3 Abs 10 GesAusG:** Muss der Hauptgesellschafter einen Treuhänder bestellen? Nicht, wenn alle Gesellschafter schriftlich oder in der Niederschrift verzichten. Ohne Abzufindende `offen`.
    * @key p2/abs3/z7 -/
def treuhaenderNoetig (alleVerzichten jemandAbzufinden : Bool) : Wertung :=
  if !GesAusG.Vorbereitung.vorbereitungNoetig alleVerzichten then .nein else if jemandAbzufinden then .ja else .offen

/-- **§ 2 Abs 3 Z 7 mit § 2 Abs 3 GesAusG:** Ist die Sicherheit rechtzeitig beim richtigen Treuhänder? Er muss Sitz, Wohnsitz oder gewöhnlichen Aufenthalt im EWR haben und das Geld oder die Bankgarantie vor der Einberufung bekommen. Am selben Tag kommt es auf die Stunde an (`offen`).
    * @key p2/abs3/z7 -/
def rechtzeitigHinterlegt (treuhaenderImEWR : Bool) (uebergeben einberufung : KalenderTag) : Wertung :=
  Wertung.und (Wertung.ofBool treuhaenderImEWR) (GesAusG.Vorbereitung.vorEinberufung uebergeben einberufung)

/-- Der Treuhänder ist Pflicht, sobald jemand Geld bekommt und nicht alle verzichten. Lädt die Gesellschaft am 2. März ein, ist man mit dem Geld beim Treuhänder am 1. März sicher. Am 3. ist es zu spät. -/
theorem umwg_treuhaender :
    rechtzeitigHinterlegt true (kt 2026 3 1) (kt 2026 3 2) = .ja ∧ rechtzeitigHinterlegt true (kt 2026 3 2) (kt 2026 3 2) = .offen ∧ rechtzeitigHinterlegt true (kt 2026 3 3) (kt 2026 3 2) = .nein ∧ rechtzeitigHinterlegt false (kt 2026 3 1) (kt 2026 3 2) = .nein ∧
    treuhaenderNoetig false true = .ja ∧ treuhaenderNoetig true true = .nein ∧ treuhaenderNoetig false false = .offen ∧ treuhaenderNoetig true false = .nein := by
  decide

/-! ## Anmeldung und Eintragung (§ 3) -/

/-- **§ 3 Abs 1 Satz 1, OGH RS0117284:** Haben alle angemeldet, die es müssen? Die Vertretung der Gesellschaft und der Hauptgesellschafter.
    * @key p3/abs1/satz1 -/
def anmeldungVonAllen (vertretungDerGesellschaft hauptgesellschafter : Bool) : Bool := vertretungDerGesellschaft && hauptgesellschafter

/-- Bei wem die Umwandlung eingetragen wird. -/
inductive Eintragungsort where
  | kapitalgesellschaft
  | hauptgesellschafter
  deriving DecidableEq, Repr

/-- **§ 3 Abs 1 und 2, OGH RS0131366:** Wo wird die Umwandlung eingetragen? Bei der Gesellschaft immer, beim Hauptgesellschafter, wenn er im Firmenbuch steht oder als Nachfolger dorthin muss.
    * @key p3/abs1/satz1
    * @key p3/abs2/satz1 -/
def eintragungsorte (stehtImFirmenbuch mussInsFirmenbuch : Bool) : List Eintragungsort :=
  .kapitalgesellschaft :: (if stehtImFirmenbuch || mussInsFirmenbuch then [.hauptgesellschafter] else [])

/-- **§ 3 Abs 2 Satz 1:** Sind auch die Unterlagen für die erste Eintragung des Hauptgesellschafters beizulegen?
    * @key p3/abs2/satz1 -/
def unterlagenFuerNachfolger (stehtImFirmenbuch mussInsFirmenbuch : Bool) : Bool := !stehtImFirmenbuch && mussInsFirmenbuch

/-- Was das Gericht der Gesellschaft tut, wenn der Nachfolger seinen Sitz in einem anderen Sprengel hat. -/
inductive Gerichtsakt where
  /-- Die Umwandlung eintragen, und den Nachfolger, wenn er ins Firmenbuch gehört (`eintragungsorte`). -/
  | eintragen
  /-- Aussprechen, dass seine Zuständigkeit endet. -/
  | zustaendigkeitBeenden
  /-- Das dem anderen Gericht mitteilen. -/
  | mitteilen
  /-- Die Urkunden übersenden. -/
  | urkundenUebersenden
  deriving DecidableEq, Repr

/-- **§ 3 Abs 2 Satz 2 und 3:** Was tut das Gericht am Sitz der Gesellschaft?
    * @key p3/abs2/satz2
    * @key p3/abs2/satz3 -/
def gerichtsakte (andererSprengel : Bool) : List Gerichtsakt :=
  .eintragen :: (if andererSprengel then [.zustaendigkeitBeenden, .mitteilen, .urkundenUebersenden] else [])

/-- Beide melden an. Ein Mensch ohne Eintragung im Firmenbuch wird eingetragen, wenn er dazu verpflichtet ist, etwa wegen seines Umsatzes. -/
theorem umwg_anmeldung :
    anmeldungVonAllen true true = true ∧ anmeldungVonAllen true false = false ∧ anmeldungVonAllen false true = false ∧
    eintragungsorte false false = [.kapitalgesellschaft] ∧ eintragungsorte true false = [.kapitalgesellschaft, .hauptgesellschafter] ∧
    eintragungsorte false true = [.kapitalgesellschaft, .hauptgesellschafter] ∧
    unterlagenFuerNachfolger false true = true ∧ unterlagenFuerNachfolger true true = false ∧ unterlagenFuerNachfolger false false = false ∧
    gerichtsakte false = [.eintragen] ∧ gerichtsakte true = [.eintragen, .zustaendigkeitBeenden, .mitteilen, .urkundenUebersenden] := by
  decide

/-- Die Beilagen der Anmeldung (§ 3 Abs 1 Z 1 bis 8). -/
inductive Beilage where
  /-- Z 1. -/
  | umwandlungsvertrag
  /-- Z 2. -/
  | niederschriftDesBeschlusses
  /-- Z 3. -/
  | genehmigung
  /-- Z 4. -/
  | umwandlungsbericht
  /-- Z 5. -/
  | pruefungsbericht
  /-- Z 6. -/
  | schlussbilanz
  /-- Z 7: Erklärung, dass nicht geklagt wurde. -/
  | klagefreiErklaerung
  /-- Z 8: Erklärung des Treuhänders. -/
  | treuhaendererklaerung
  deriving DecidableEq, Repr

/-- **§ 3 Abs 1 Satz 2:** Welche Beilagen braucht die Anmeldung? Alle acht, außer die Genehmigung ist nicht nötig, Bericht oder Prüfung entfallen (§§ 232 AktG, 100 GmbHG) oder es braucht keinen Treuhänder.
    * @key p3/abs1/z1
    * @key p3/abs1/z2
    * @key p3/abs1/z3
    * @key p3/abs1/z4
    * @key p3/abs1/z5
    * @key p3/abs1/z6
    * @key p3/abs1/z7
    * @key p3/abs1/z8/satz1 -/
def beilagen (genehmigungNoetig berichtEntfaellt pruefungEntfaellt treuhaender : Bool) : List Beilage :=
  [.umwandlungsvertrag, .niederschriftDesBeschlusses] ++ (if genehmigungNoetig then [.genehmigung] else []) ++
    (if berichtEntfaellt then [] else [.umwandlungsbericht]) ++ (if pruefungEntfaellt then [] else [.pruefungsbericht]) ++
    [.schlussbilanz, .klagefreiErklaerung] ++ (if treuhaender then [.treuhaendererklaerung] else [])

/-- **§ 3 Abs 1 Satz 2:** Genügt die Form der Beilage? Urschrift, Ausfertigung oder beglaubigte Abschrift, wie bei der Verschmelzung.
    * @key p3/abs1/satz2 -/
def beilagenformGenuegt (f : Vorlageform225) : Bool := f != .einfacheKopie

/-- Mit Minderheit sind es sieben Beilagen, mit Genehmigung acht. Bei einem Alleingesellschafter bleiben mindestens vier. -/
theorem umwg_beilagen :
    beilagen false false false true = [.umwandlungsvertrag, .niederschriftDesBeschlusses, .umwandlungsbericht, .pruefungsbericht, .schlussbilanz,
      .klagefreiErklaerung, .treuhaendererklaerung] ∧
    (beilagen true false false true).length = 8 ∧ (beilagen true false false true).contains .genehmigung = true ∧
    beilagen false true true false = [.umwandlungsvertrag, .niederschriftDesBeschlusses, .schlussbilanz, .klagefreiErklaerung] ∧
    beilagenformGenuegt .einfacheKopie = false ∧ beilagenformGenuegt .beglaubigteAbschrift = true ∧ beilagenformGenuegt .urschrift = true ∧ beilagenformGenuegt .ausfertigung = true := by
  decide

/-- **§ 3 Abs 1 Z 7:** Kann der Vorstand am Tag `tag` erklären, dass nicht geklagt wurde? Ja, wenn alle notariell auf die Klage verzichtet haben, oder wenn der Monat nach dem Beschluss vorbei ist und in ihm keine Klage erhoben oder jede zurückgenommen wurde. Vorher könnte noch jemand klagen. Gerechnet wird wie bei der Verschmelzung (`klagefreiStand225`). `none` für Beschlüsse vor dem 1. August 2009 und Tage vor dem Beschluss.
    * @key p3/abs1/z7 -/
def klagefreiErklaerung (k : Fristkalender) (beschluss tag : KalenderTag) (klage : Klagestand225) (alleVerzichtenNotariell : Bool) : Option Wertung :=
  if Datum.lt beschluss.val ⟨2009, 8, 1⟩ ∨ tag.val.toTag < beschluss.val.toTag then none
  else some (klagefreiStand225 k beschluss tag klage alleVerzichtenNotariell)

/-- **§ 3 Abs 1 letzter Satz:** Geht das Gericht nach § 19 FBG vor, wartet also etwa den Prozess ab? Wenn die Erklärung nicht vorgelegt werden kann.
    * @key p3/abs1/z8/satz2 -/
def vorgehen19 (erklaerungVorlegbar : Wertung) : Ausgang := folgeWenn (Wertung.nicht erklaerungVorlegbar)

/-- Beschluss am 2. Februar 2026: Ohne Klage geht die Erklärung ab 3. März 2026, mit Verzicht aller sofort. Eine Klage im ersten Monat hindert sie, bis sie zurückgenommen ist, und auch dann muss der Monat vorbei sein. -/
theorem umwg_klagefrei :
    klagefreiErklaerung (argKalender .offen) (kt 2026 2 2) (kt 2026 3 2) .keine false = some .nein ∧
    klagefreiErklaerung (argKalender .offen) (kt 2026 2 2) (kt 2026 3 3) .keine false = some .ja ∧
    klagefreiErklaerung (argKalender .offen) (kt 2026 2 2) (kt 2026 2 2) .keine true = some .ja ∧
    klagefreiErklaerung (argKalender .offen) (kt 2026 2 2) (kt 2026 5 4) (.anhaengig (kt 2026 3 2)) false = some .nein ∧
    klagefreiErklaerung (argKalender .offen) (kt 2026 2 2) (kt 2026 5 4) (.anhaengig (kt 2026 3 3)) false = some .ja ∧
    klagefreiErklaerung (argKalender .offen) (kt 2026 2 2) (kt 2026 3 2) (.anhaengig (kt 2026 3 3)) false = some .nein ∧
    klagefreiErklaerung (argKalender .offen) (kt 2026 2 2) (kt 2026 2 20) .zurueckgezogen false = some .nein ∧
    klagefreiErklaerung (argKalender .offen) (kt 2026 2 2) (kt 2026 3 3) .zurueckgezogen false = some .ja ∧
    klagefreiErklaerung (argKalender .offen) (kt 2009 7 31) (kt 2009 9 30) .keine false = none ∧
    klagefreiErklaerung (argKalender .offen) (kt 2009 8 1) (kt 2009 9 30) .keine false = some .ja ∧
    klagefreiErklaerung (argKalender .offen) (kt 2026 2 2) (kt 2026 2 1) .keine true = none ∧
    vorgehen19 .nein = .besteht ∧ vorgehen19 .ja = .nichtGeregelt ∧ vorgehen19 .offen = .offen := by
  decide +kernel

/-! ## Firma (§ 4) und Schlussbilanz -/

/-- **§ 4 mit § 22 UGB:** Darf der Hauptgesellschafter die alte Firma, also den Namen des Unternehmens, weiterführen? Nur wenn er das Unternehmen weiterführt, und dann unter den Voraussetzungen des § 22 UGB (`fortfuehrungErwerb`): mit ausdrücklicher Einwilligung.
    * @key p4/t1 -/
def firmaWeiterfuehren (fuehrtUnternehmenWeiter einwilligung nameInDerFirma : Bool) : Fortfuehrung :=
  if fuehrtUnternehmenWeiter then fortfuehrungErwerb .unterLebenden einwilligung nameInDerFirma else .keineAussageDerNorm

/-- Mit Einwilligung darf er die Firma behalten, wenn er das Unternehmen weiterführt. -/
theorem umwg_firma :
    firmaWeiterfuehren true true true = .befugt ∧ firmaWeiterfuehren true false true = .keineAussageDerNorm ∧
    firmaWeiterfuehren true false false = .offen ∧ firmaWeiterfuehren false true true = .keineAussageDerNorm := by
  decide

/-- **§ 2 Abs 3 mit § 220 Abs 3 AktG:** Schlussbilanz zum 31. Dezember 2025: Die Anmeldung muss bis 30. September 2026 beim Gericht sein. -/
theorem umwg_schlussbilanz :
    AustrianLawLean.AktG.Verschmelzung219.schlussbilanzFrist220 (argKalender .offen) (kt 2025 12 31) (kt 2026 9 30) false = some .nichtGeregelt ∧
    AustrianLawLean.AktG.Verschmelzung219.schlussbilanzFrist220 (argKalender .offen) (kt 2025 12 31) (kt 2026 10 1) false = some .ausgeschlossen := by
  decide +kernel

end AustrianLawLean.UmwG.Ablauf
