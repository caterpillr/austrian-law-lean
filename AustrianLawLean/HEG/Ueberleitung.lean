import AustrianLawLean.HEG.Entschaedigung
import AustrianLawLean.Grundlagen.Vollendung
import AustrianLawLean.KOVG.Ruhen
import AustrianLawLean.KOVG.Krankenversicherung

/-!
# Heeresentschädigungsgesetz: Überleitung aus dem Heeresversorgungsgesetz, Dauerleistungen, Einkommensprüfung, Heilfürsorge
(§§ 11, 13, 14, 16, 18, 19, 22 bis 26, 28 bis 30, 38, 39, 43a HEG)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, geltende Fassung am 29. Dezember 2026, Gesetzesnummer 20009440, CC BY 4.0. Dokumentnummern (seit 1. Juli 2016):
§ 11 `NOR40178399`, § 13 `NOR40178401`, § 14 `NOR40178402`, § 16 `NOR40178404`, § 18 `NOR40178406`, § 19 `NOR40178407`,
§ 22 `NOR40178410`, § 23 `NOR40178411`, § 24 `NOR40178412`, § 25 `NOR40178413`, § 26 `NOR40178414`, § 28 `NOR40178416`,
§ 30 `NOR40178418`, § 38 `NOR40178426`, § 39 `NOR40178427`, § 43a `NOR40190441`; § 29 `NOR40210621` (seit 1. Jänner 2020,
davor `NOR40178417`; geändert ist nur der Träger im letzten Satz).

Verwiesen wird auf das Kriegsopferversorgungsgesetz 1957 (Gesetzesnummer 10008166): § 29 (`NOR40035573`) für das Ruhen der
Pflege- und Blindenzulage (`KOVG.Ruhen`) und die Beiträge der freiwillig Versicherten (§ 74, `NOR40210399`, `KOVG.Krankenversicherung`).

Zitate (Wortlaut des RIS):
* **§ 14:** „geht die Verpflichtung zur Leistungsanweisung mit Beginn des dritten Kalendermonates nach der Entscheidung des
  Bundesamtes für Soziales und Behindertenwesen von diesem auf die Allgemeine Unfallversicherungsanstalt über.“
* **§ 22:** „längstens bis zur Vollendung des 27. Lebensjahres nur dann“.
* **§ 25 Abs 4:** „Die Einstellung wird mit dem Beginn des auf den Ablauf dieses Zeitraumes folgenden Kalendermonates wirksam.“
* **§ 25 Abs 5:** „Von einer Einkommensprüfung ist abzusehen, wenn der Leistungsbezieher das Regelpensionsalter erreicht hat
  oder eine Pension aus Altersgründen bezieht.“
* **§ 29 Satz 3:** „einen Versicherungsbeitrag in Höhe von 4 vH des jeweiligen Betrages der Hinterbliebenenrente“.

## Geltungsbeginn

Die Überleitung setzt mit dem 1. Juli 2016 ein (§ 46 Abs 1). Bestehende Ansprüche und anhängige Verfahren sind an den Stichtag
30. Juni 2016 geknüpft (§§ 10, 11, 13, 25, 28, 30, 39, 43a). Die meisten Funktionen mit einem Tag liefern davor `none`;
`zustaendig` (anhängige Verfahren), `bundesamtUmfang`, `fuenfzigVollendet` und `sterbegeldZustaendig` antworten auch zu Daten davor,
`einstellungAbMonat` prüft den Stichtag nicht.

## Lesarten (nicht im Wortlaut entschieden)

* **Sechs Monate (§ 25 Abs 2).** „für die Dauer von sechs Monaten“ als sechs aufeinander folgende Monate. „übersteigt“ heißt
  strikt mehr als der Richtsatz. Die Richtsätze (§ 293 ASVG) sind Eingaben.
* **§ 22 an der Altersgrenze.** Ob das 27. Lebensjahr mit Ablauf des Tages vor dem Geburtstag oder am Geburtstag vollendet ist,
  entscheiden zwei Erkenntnisse verschieden (`Grundlagen.Vollendung`): am Geburtstag selbst ist es `offen`.
* **§ 18 Abs 3 an der Altersgrenze.** Wer am 30. Juni 2016 das 50. Lebensjahr vollendet hat: geboren bis 30. Juni 1966. Geboren
  am 1. Juli 1966 ist `offen` (Vollendung mit Ablauf des 30. Juni oder erst am Geburtstag).
* **§§ 28 Abs 2, 30.** „ohne Anspruch aus der gesetzlichen Krankenversicherung zum 30. Juni 2016“ gilt für beide Gruppen (90 vH
  und Erhöhungsbetrag).
* **§ 39.** „nach dem 1. Juli 2016“: der 1. Juli selbst ist mitgerechnet.
* **§ 22 und § 252 ASVG.** § 15 Abs 1 HEG macht die übergeleitete Rente zur Waisenrente nach dem ASVG; § 252 Abs 2 Z 1 ASVG
  (`NOR40264354`) kennt keinen Stichtag für das Studium. Nach den Materialien (ErlRV 900 BlgNR XXV. GP, zu § 22: ‚bei einem vor dem
  30. Juni 2016 begonnenen Studium … wie bisher nach den Bestimmungen des HVG‘) wahrt § 22 die alte Regel für laufende Studien;
  dass für spätere Studien gar keine Rente gebührt, sagt weder § 22 noch die Erläuterung sicher. Darum `offen`, soweit das
  27. Lebensjahr nicht vollendet ist. Die Erläuterung nennt den 30. Juni, der Text „vor dem Inkrafttreten“ (1. Juli); gerechnet ist der
  Text.
* **§ 29 Satz 4.** Die Beiträge 2027 (70,80 € und 13,30 €) stehen in der Verordnung in der Kriegsopferversorgung
  (BGBl. II Nr. 409/2026, ausgegeben am 30. 12. 2026); für 2028 gibt `beitragFreiwillig` `none`.
* **§ 39 letzter Satz.** Ob der Ersatz für alle Leiden auch bei Beziehern ohne Anspruch aus der Krankenversicherung mit dem
  Ende einer Erwerbsunfähigkeit wegfällt, sagt der Text nicht sicher: `offen`.

## Nicht modelliert

* @nicht-modelliert 20009440/p13/abs2/satz2: Gilt auch für sonstige Dauerleistungen und einkommensabhängige Leistungen; diese sind hier nicht gesondert gerechnet.
* @nicht-modelliert 20009440/p18/abs1/satz1: Gerechnet in HEG.Entschaedigung.
* @nicht-modelliert 20009440/p18/abs1/satz2: Gerechnet in HEG.Entschaedigung.
* @nicht-modelliert 20009440/p18/abs2: Gerechnet in HEG.Entschaedigung.
* @nicht-modelliert 20009440/p18/abs4/satz1: Berufskundliche Einschätzung; bei ihr gelten Abs 1 bis 3, gesondert zu prüfen.
* @nicht-modelliert 20009440/p18/abs4/satz2: Wegfall der berufskundlichen Einschätzung nach Besserung; das Modell führt sie nicht.
* @nicht-modelliert 20009440/p18/abs4/satz3: Keine berufskundlichen Nachprüfungen; das Modell sieht keine vor.
* @nicht-modelliert 20009440/p22/t1/satz2: Familienzuschläge für studierende Kinder: die Regel für Waisen gilt sinngemäß, gesondert zu prüfen.
* @nicht-modelliert 20009440/p23/abs1: Anpassung mit dem Faktor nach dem ASVG; der Betrag bleibt offen.
* @nicht-modelliert 20009440/p23/abs3/satz2: Prüfmaßstab nach dem alten Recht; das HVG ist nicht modelliert.
* @nicht-modelliert 20009440/p23/abs3/satz3: Mitwirkung des Bundesamts; kein Ergebnis für die betroffene Person.
* @nicht-modelliert 20009440/p23/abs3/satz4: Keine weiteren Nachuntersuchungen; `neufeststellungZulaessig` prüft nur den Zeitpunkt des Termins, nicht die Zahl.
* @nicht-modelliert 20009440/p23/abs3/satz5: Verweis auf § 56 HVG; Einstellung, Herabsetzung und Erhöhung nach Nachuntersuchung bleiben offen.
* @nicht-modelliert 20009440/p23/abs5: § 16 gilt auch für sonstige Dauerleistungen; `bundesamtUmfang` ist nur für Renten beschrieben.
* @nicht-modelliert 20009440/p25/abs1/satz1: Anpassung der einkommensabhängigen Leistungen; die Beträge bleiben Eingaben.
* @nicht-modelliert 20009440/p25/abs1/satz2: Keine Neufeststellungen; das Modell berechnet keine.
* @nicht-modelliert 20009440/p25/abs6: § 16 gilt auch hier; kein eigener Rechenschritt.
* @nicht-modelliert 20009440/p28/abs1/satz2: Sonstige unentgeltliche Heilfürsorge nach dem HVG bleibt; ihr Umfang ist offen.
* @nicht-modelliert 20009440/p28/abs3: Es gibt keine neuen Zuteilungen; wer noch keine hatte, bekommt keine.
* @nicht-modelliert 20009440/p29/t1/satz5: Die AUVA behält die Beiträge von der Rente ein; die Auszahlung wird nicht gerechnet.
* @nicht-modelliert 20009440/p29/t1/satz6: Kostenersatz des Bundes an die Gesundheitskasse; betrifft die versicherte Person nicht.
* @nicht-modelliert 20009440/p38/t1/satz2: Anrechnung des Sterbevierteljahrs; das Bundesamt entscheidet, Betrag offen.
* § 10, § 15, § 27, § 31 bis § 33, § 35, § 36, § 40 bis § 42: Wahrung der Ansprüche, Überleitung der Renten, Zuständigkeit für
  Altfälle und Verfahren des Übergangsrechts.
* Rechtsfolgen, noch nicht modelliert: § 12 Abs 1, § 17, § 20, § 21, § 22 Satz 2 (Familienzuschlag), § 34, § 43.
* § 13 Abs 2 Satz 2. § 18 Abs 4 (berufskundliche Einschätzung). § 23 Abs 1: die Anpassung selbst (Faktor nach dem ASVG),
  § 23 Abs 3 Satz 4 (§ 56 Abs 3 Z 3 lit c HVG), § 23 Abs 5. § 25 Abs 1 (Anpassung, keine Neufeststellungen) und Abs 6.
  § 38 Satz 2 (Anrechnung des Sterbevierteljahres).
* § 25 Abs 2: die Höhe der Richtsätze.
* § 23 Abs 4: Ob auch § 29 Abs 2 KOVG (Einstellung von Diätzuschuss, Kleiderpauschale und Zusatzrente) „sinngemäß“ gilt, sagt der
  Text nicht; gerechnet sind Ruhen und Weiterzahlung der Zulage (§ 29 Abs 1 KOVG). Folge: Diese anderen Leistungen können
  bei längerer Behandlung ebenfalls eingestellt werden.

## Rechtsprechung

Zu den §§ 11 bis 43a HEG wurde kein Rechtssatz gefunden, der eine der modellierten Regeln entscheidet.
Suche am 31. Dezember 2026: RIS Justiz nach Norm ‚HEG §1‘ und ‚HEG‘ ohne Treffer; Volltext ‚Heeresentschädigungsgesetz‘ (Justiz) vier
Entscheidungen, keine zu diesen Regeln (etwa OLG Linz 12 Rs 78/25i: Wiedereinsetzung gegen eine Klagsfrist); Titelsuche bei VwGH,
LVwG und VfGH am 29. Dezember 2026 ohne Rechtssatz. Volltext bei VwGH (9 Entscheidungen) und BVwG (87, davon die zehn neuesten
durchsucht) am 31. Dezember 2026: keine legt eine hier modellierte Regel aus.

## Spannungen

### Waisenrente bei Studienbeginn ab dem 1. Juli 2016
* **Art:** Auslegung
* **Wortlaut:** § 22 gewährt die Waisenrente studierenden Waisen „nur dann“, wenn das Studium vor dem Inkrafttreten begonnen wurde; § 15
  Abs 1 macht die übergeleitete Rente zur Waisenrente nach dem ASVG, dessen § 252 Abs 2 Z 1 keinen solchen Stichtag kennt.
* **Rechtsprechung:** Keine gefunden.
* **Modell:** `offen` bis zur Vollendung des 27. Lebensjahres (`waisenrenteStudium`).

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: §§ 11, 13, 14, 16, 18, 19, 22 bis 26, 28 bis 30, 38, 39, 43a HEG, Überleitung und Dauerleistungen | `leistungsanweisung_dritter_monat`, `einkommenspruefung_grenze`, `waise_nach_27`

namespace AustrianLawLean.HEG.Ueberleitung

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.HEG.Entschaedigung (inkrafttreten erhoehungVerlangtEinstellung)

/-- Wer entscheidet. -/
inductive Behoerde where
  /-- Das Bundesamt für Soziales und Behindertenwesen (bisherige Rechtslage nach dem HVG). -/
  | bundesamt
  /-- Die Allgemeine Unfallversicherungsanstalt. -/
  | auva
  deriving DecidableEq, Repr

/-- § 11: Ein am 30. Juni 2016 anhängiges Verfahren wird nach der bisherigen Rechtslage zu Ende geführt. Ein ab dem 1. Juli 2016
    eingebrachter Antrag, der Leistungen vor diesem Tag, Wiederaufnahme, Wiedereinsetzung oder Abänderung und Aufhebung zu
    Sachverhalten aus der Zeit davor betrifft (`altsachverhalt`), bleibt bei den Behörden nach dem HVG. Sonst entscheidet die AUVA,
    „sofern in diesem Bundesgesetz nicht anders angeordnet ist“ (`andereAnordnung`, etwa §§ 13 Abs 2, 27, 38: dann `none`).
    Anhängig und zugleich erst ab dem 1. Juli eingebracht ist unmöglich: `none`.
    @key 20009440/p11/t1/satz1
    @key 20009440/p11/t1/satz2
    @key 20009440/p11/t1/satz3
    @key 20009440/p11/t1/satz4 -/
def zustaendig (anhaengigAm30Juni : Bool) (eingebracht : Datum) (altsachverhalt andereAnordnung : Bool) : Option Behoerde :=
  if anhaengigAm30Juni then if eingebracht.lt inkrafttreten then some .bundesamt else none
  else if eingebracht.lt inkrafttreten then none
  else if altsachverhalt then some .bundesamt else if andereAnordnung then none else some .auva

/-- Wie ein Rentenantrag zu einer noch vom HVG erfassten Schädigung behandelt wird (§ 13). -/
inductive RentenantragHvg where
  /-- § 13 Abs 2: Bundesamt, rückwirkend ab dem vor dem 1. Juli 2016 normierten Anfallszeitpunkt. -/
  | bundesamtRueckwirkend
  /-- § 13 Abs 1: nach dem dritten Teil des ASVG unter Bedachtnahme auf § 1 Abs 7. -/
  | nachAsvg
  deriving DecidableEq, Repr

/-- § 13: Antrag „erst nach dem 30. Juni 2016“. Ist zum Antragszeitpunkt die Frist des § 55 HVG noch offen, gilt Abs 2; sonst
    Abs 1. Bis 30. Juni 2016 eingebracht: `none` (nicht Gegenstand des § 13). Ob die Frist des § 55 HVG offen ist, ist eine
    Eingabe (das HVG ist nicht modelliert).
    @key 20009440/p13/t1/satz1
    @key 20009440/p13/abs2/satz1 -/
def rentenantragHvg (antrag : Datum) (fristHvgOffen : Wertung) : Option (Option RentenantragHvg) :=
  if antrag.lt inkrafttreten then none
  else some <| match fristHvgOffen with
    | .ja => some .bundesamtRueckwirkend
    | .nein => some .nachAsvg
    | .offen => none

/-- § 14: Die Leistungsanweisung geht „mit Beginn des dritten Kalendermonates nach der Entscheidung“ auf die AUVA über:
    erster Tag des Monats, der drei Monate nach dem Monat der Entscheidung liegt. Entscheidung vor dem Inkrafttreten: `none`.
    @key 20009440/p14/t1 -/
def leistungsanweisungAb (entscheidung : Datum) : Option Datum :=
  if entscheidung.lt inkrafttreten then none
  else
    let m := entscheidung.monat + 3
    some (if m ≤ 12 then ⟨entscheidung.jahr, m, 1⟩ else ⟨entscheidung.jahr + 1, m - 12, 1⟩)

/-- Worüber das Bundesamt nach § 16 noch zu entscheiden hat. -/
inductive Umfang where
  /-- Abs 1: über den ganzen Leistungszeitraum. -/
  | ganzerZeitraum
  /-- Abs 2: auch über die Minderung oder Erhöhung. -/
  | auchAenderung
  | offen
  deriving DecidableEq, Repr

/-- § 16 Abs 1: Ist die zuzuerkennende Rente mit Wirkung nach dem 31. Juli 2016 einzustellen, entscheidet das Bundesamt über den
    ganzen Leistungszeitraum. Abs 2: Wäre sie ab dem 1. Juli 2016 zu mindern oder zu erhöhen, entscheidet es auch darüber.
    @key 20009440/p16/abs1
    @key 20009440/p16/abs2 -/
def bundesamtUmfang (einstellungAb : Option Datum) (aenderungAb : Option Datum) : Umfang :=
  if (einstellungAb.map (fun d => Datum.lt ⟨2016, 7, 31⟩ d)).getD false then .ganzerZeitraum
  else if (aenderungAb.map (fun d => !d.lt inkrafttreten)).getD false then .auchAenderung
  else .offen

/-- § 18 Abs 3 Alter: hat, wer an `geburt` geboren ist, am 30. Juni 2016 das 50. Lebensjahr vollendet? -/
def fuenfzigVollendet (geburt : Datum) : Wertung :=
  if geburt.le ⟨1966, 6, 30⟩ then .ja
  else if decide (geburt = ⟨1966, 7, 1⟩) then .offen
  else .nein

/-- § 18 Abs 3: Ist die Herabsetzung der Minderung der Erwerbsfähigkeit unzulässig? Alter (siehe `fuenfzigVollendet`) und die
    Rentenbezugsdauer nach § 56 Abs 5 HVG (`bezugsdauerErfuellt`, das HVG ist nicht modelliert) müssen beide vorliegen. `nein`
    heißt nur: Abs 3 sperrt nicht.
    @key 20009440/p18/abs3 -/
def herabsetzungUnzulaessig (geburt : Datum) (bezugsdauerErfuellt : Wertung) : Wertung :=
  Wertung.und (fuenfzigVollendet geburt) bezugsdauerErfuellt

/-- § 19: Bei Neufeststellung einer Rente mit einer Minderung von mindestens 70 vH ist über eine Zusatzrente nach § 205a
    Abs 1 Z 2 ASVG zu entscheiden. Unter 70 vH verlangt diese Vorschrift nichts: `offen` (das ASVG kann anderes ergeben).
    @key 20009440/p19/t1 -/
def zusatzrentePruefen (mde : Nat) : Wertung := if decide (70 ≤ mde) then .ja else .offen

/-- Ergebnis einer Schranke, die nur eine notwendige Bedingung nennt. -/
inductive Schranke where
  /-- Die Leistung ist jedenfalls ausgeschlossen. -/
  | ausgeschlossen
  /-- Diese Vorschrift steht nicht entgegen; die übrigen Voraussetzungen sind zu prüfen. -/
  | stehtNichtEntgegen
  | offen
  deriving DecidableEq, Repr

/-- § 22: Waisen, die eine Einrichtung nach § 3 StudFG 1992 besuchen (`besuchtEinrichtung`), gebührt die Waisenrente „längstens
    bis zur Vollendung des 27. Lebensjahres nur dann“, wenn sie ein ordentliches Studium (`ordentlichesStudium`), das vor dem
    1. Juli 2016 begonnen wurde, ernsthaft und zielstrebig betreiben. `tag` ist der Tag des Bezugs. § 22 steht im Übergangsrecht (Lesart: er
    gilt für übergeleitete Waisenrenten nach dem HVG, `uebergeleitet`; für andere ist es `offen`). Ohne eine solche Einrichtung oder
    vor dem 18. Geburtstag (Lesart: dort gelten die Altersregeln des ASVG) ist es `offen`. Nach dem 27. Lebensjahr ist die Rente
    ausgeschlossen. Fehlt darunter eine der Voraussetzungen (etwa Studienbeginn ab dem 1. Juli 2016), ist es `offen`, weil auch die
    allgemeine Regel für Studierende in § 252 Abs 2 Z 1 ASVG (über § 15 Abs 1 HEG) in Betracht kommt (siehe Spannungen).
    @key 20009440/p22/t1/satz1 -/
def waisenrenteStudium (geburt tag : Datum) (uebergeleitet besuchtEinrichtung ordentlichesStudium : Bool) (studienbeginn : Datum)
    (ernsthaft : Wertung) : Option Schranke :=
  if tag.lt inkrafttreten then none
  else
    let bis := AustrianLawLean.Grundlagen.Vollendung.einig (fun l => tag.le (AustrianLawLean.Grundlagen.Vollendung.tag l geburt 27))
    some <|
      if !uebergeleitet || !besuchtEinrichtung || tag.lt (AustrianLawLean.Grundlagen.Datum.geburtstag geburt 18) then .offen
      else if bis = .nein then .ausgeschlossen
      else if !ordentlichesStudium || !studienbeginn.lt inkrafttreten || decide (bis = .offen) || decide (ernsthaft ≠ .ja) then .offen
      else .stehtNichtEntgegen

/-- Die Gründe einer Neufeststellung von Dauerleistungen (§ 23 Abs 2 und 3). -/
inductive NeufeststellungsGrund where
  | gesundheitsaenderung
  | wegfallDerVoraussetzungen
  /-- Amtswegige Nachuntersuchung bei Pflege- oder Blindenzulage, vom Bundesamt „für nach dem 1. Juli 2016 festgesetzt“. -/
  | nachuntersuchung (termin : Datum) (pflegeOderBlindenzulage : Bool)
  deriving DecidableEq, Repr

/-- § 23 Abs 2 und 3: Neufeststellungen der sonstigen Dauerleistungen sind nicht mehr zulässig, auch nicht wegen geändertem
    Gesundheitszustand; ausgenommen Nachuntersuchungen nach Abs 3 und der Wegfall der Voraussetzungen.
    @key 20009440/p23/abs2/satz1
    @key 20009440/p23/abs2/satz2
    @key 20009440/p23/abs3/satz1 -/
def neufeststellungZulaessig : NeufeststellungsGrund → Bool
  | .gesundheitsaenderung => false
  | .wegfallDerVoraussetzungen => true
  | .nachuntersuchung termin pflege => pflege && Datum.lt inkrafttreten termin

/-- Die Einstellungstatbestände des § 24. -/
structure Dauerleistungslage where
  /-- Ist die Beschädigten- oder Hinterbliebenenrente, zu der die Leistung gewährt wird, weggefallen? -/
  renteWeggefallen : Bool
  /-- Sind die Voraussetzungen der Leistung selbst weggefallen (§ 23 Abs 2 Satz 2)? -/
  voraussetzungenWeggefallen : Bool
  /-- Sind die Voraussetzungen des § 26 HVG weggefallen (Altersgrenze, Ausbildungsende)? -/
  familienzuschlagVoraussetzungWeg : Bool
  /-- Ist die Pflege- oder Blindenzulage weggefallen? -/
  pflegeOderBlindenzulageWeg : Bool
  /-- Ist der Erhöhungsbetrag oder die Zusatzrente nach §§ 33 Abs 2, 41 Abs 2, 44 HVG weggefallen? -/
  erhoehungOderZusatzrenteWeg : Bool
  deriving DecidableEq, Repr

/-- Die Dauerleistungen mit eigener Regel in § 24. -/
inductive Dauerleistung where
  | familienzuschlag
  | schwerstbeschaedigtenzulage
  | diaetzuschuss
  | sonstige
  deriving DecidableEq, Repr

/-- § 24: Ist die Dauerleistung einzustellen? Abs 1 bei Wegfall der Rente (alle); bei Wegfall der Voraussetzungen der Leistung
    (§ 23 Abs 2 Satz 2); Abs 2 Familienzuschlag, Abs 3 Schwerstbeschädigtenzulage (Minderung sinkt unter 90 vH, oder Pflege- oder
    Blindenzulage fällt weg; war die Minderung schon vorher unter 90 vH: `offen` wie bei § 26 Abs 2), Abs 4 Diätzuschuss. Für die
    übrigen Leistungen nennt § 24 keine eigene Regel: `offen` (etwa nach einer Nachuntersuchung, § 23 Abs 3).
    @key 20009440/p24/abs1
    @key 20009440/p24/abs2/satz1
    @key 20009440/p24/abs3
    @key 20009440/p24/abs4 -/
def einstellen (l : Dauerleistung) (lage : Dauerleistungslage) (mdeVorher mdeJetzt : Nat) : Wertung :=
  if lage.renteWeggefallen || lage.voraussetzungenWeggefallen then .ja
  else match l with
    | .familienzuschlag => if lage.familienzuschlagVoraussetzungWeg then .ja else .nein
    | .schwerstbeschaedigtenzulage =>
      if lage.pflegeOderBlindenzulageWeg then .ja
      else if decide (90 ≤ mdeJetzt) then .nein
      else if decide (90 ≤ mdeVorher) then .ja else .offen
    | .diaetzuschuss => if lage.erhoehungOderZusatzrenteWeg then .ja else .nein
    | .sonstige => .offen

/-- § 24 Abs 2 Satz 2: Bei Bezug eines Familienzuschlages für ein Kind ist kein Kinderzuschuss nach § 207 ASVG zu erbringen.
    @key 20009440/p24/abs2/satz2 -/
def kinderzuschussAusgeschlossen (familienzuschlagFuerKind : Bool) : Wertung :=
  if familienzuschlagFuerKind then .ja else .offen

/-- Die einkommensabhängigen Leistungen und ihr Richtsatz (§ 25 Abs 2). -/
inductive Richtsatz where
  /-- § 293 Abs 1 lit a bb ASVG: Erhöhungsbetrag, Witwenzusatzrente, Eltern ohne gemeinsamen Haushalt. -/
  | litAbb
  /-- § 293 Abs 1 lit a aa ASVG: Eltern im gemeinsamen Haushalt. -/
  | litAaa
  /-- § 293 Abs 1 lit c bb erste Fallgruppe: einfach verwaiste Waisen. -/
  | litCbbEinfach
  /-- § 293 Abs 1 lit c bb zweite Fallgruppe: Doppelwaisen. -/
  | litCbbDoppel
  deriving DecidableEq, Repr

inductive Einkommensleistung where
  | erhoehungsbetrag
  | witwenzusatzrente
  | waisenzusatzrente (doppelwaise : Bool)
  | elternrente (gemeinsamerHaushalt : Bool)
  deriving DecidableEq, Repr

/-- § 25 Abs 2: Welcher Richtsatz ist maßgeblich?
    @key 20009440/p25/abs2/strich1
    @key 20009440/p25/abs2/strich2
    @key 20009440/p25/abs2/strich3 -/
def richtsatzFuer : Einkommensleistung → Richtsatz
  | .erhoehungsbetrag => .litAbb
  | .witwenzusatzrente => .litAbb
  | .waisenzusatzrente false => .litCbbEinfach
  | .waisenzusatzrente true => .litCbbDoppel
  | .elternrente true => .litAaa
  | .elternrente false => .litAbb

/-- Ein Monat der Einkommensprüfung: monatliches Einkommen und der für diesen Monat maßgebliche Richtsatz (Cent, die Richtsätze
    ändern sich jährlich) sowie ob das Regelpensionsalter erreicht ist oder eine Alterspension bezogen wird (§ 25 Abs 5). -/
structure Monat where
  einkommen : Nat
  richtsatz : Nat
  alterspension : Bool
  deriving DecidableEq, Repr

/-- Der Index des letzten Monats des ersten Zeitraums von sechs aufeinander folgenden Monaten, in denen das Einkommen über dem
    Richtsatz liegt; `anzahl` zählt die bisher ununterbrochenen Monate, `i` den laufenden Index. Ab dem ersten Monat mit
    Regelpensionsalter oder Alterspension wird nicht mehr geprüft (Abs 5).
    @key 20009440/p25/abs5 -/
def sechsUeber : List Monat → Nat → Nat → Option Nat
  | [], _, _ => none
  | m :: r, anzahl, i =>
    if m.alterspension then none
    else if decide (m.richtsatz < m.einkommen) then
      if decide (anzahl + 1 = 6) then some i else sechsUeber r (anzahl + 1) (i + 1)
    else sechsUeber r 0 (i + 1)

/-- § 25 Abs 2 und 4: Die Einstellung wird mit dem Beginn des auf den Ablauf des Sechsmonatszeitraums folgenden Kalendermonats
    wirksam. `monate` beginnen mit dem Monat `startIndex` (Monate seit Jahr 0: Jahr × 12 + Monat − 1). Ergebnis: Monatsindex, ab
    dem die Einstellung wirkt; `none`: keine sechs Monate in Folge vor dem Pensionsalter.
    @key 20009440/p25/abs2/satz1
    @key 20009440/p25/abs2/s1
    @key 20009440/p25/abs3/satz1
    @key 20009440/p25/abs4 -/
def einstellungAbMonat (monate : List Monat) (startIndex : Nat) : Option Nat :=
  (sechsUeber monate 0 0).map (fun i => startIndex + i + 1)

/-- § 25 Abs 3 Satz 2: Bei der Zulage nach § 34 HVG gelten die Witwenrente und die übergeleitete Witwenzusatzrente als Einkommen.
    Die Summe ist je Monat mit der angepassten Einkommensgrenze (Feld `richtsatz` in `Monat`) zu vergleichen; das Ergebnis folgt
    dann `einstellungAbMonat`.
    @key 20009440/p25/abs3/satz2 -/
def einkommenWitwe (sonstiges witwenrente zusatzrente : Nat) : Nat := sonstiges + witwenrente + zusatzrente

/-- § 26 Abs 1: Die einkommensabhängigen Leistungen sind bei Wegfall der Grundrentenleistung einzustellen. Abs 2 (Erhöhungsbetrag
    bei Minderung unter 50 vH) ist `Entschaedigung.erhoehungVerlangtEinstellung`; dessen `nein` sagt nur, dass § 26 Abs 2 nichts verlangt,
    darum bleibt es hier `offen` (etwa Einstellung wegen des Einkommens nach § 25 Abs 2).
    @key 20009440/p26/abs1
    @key 20009440/p26/abs2 -/
def einkommensleistungEinstellen (grundrenteWeg : Bool) (mdeVorher mdeJetzt : Nat) (l : Einkommensleistung) : Wertung :=
  if grundrenteWeg then .ja
  else match l with
    | .erhoehungsbetrag => match erhoehungVerlangtEinstellung mdeVorher mdeJetzt with
      | .ja => .ja
      | _ => .offen
    | _ => .offen

example : einkommensleistungEinstellen false 60 60 .erhoehungsbetrag = .offen ∧ einkommensleistungEinstellen true 60 60 .erhoehungsbetrag = .ja := by
  decide

/-- Rechte aus der Zeit vor dem 1. Juli 2016, an die §§ 28 und 30 knüpfen. -/
structure Heilfuersorgelage where
  /-- Minderung der Erwerbsfähigkeit von mindestens 90 vH (Rentenbezieher). -/
  mde90 : Bool
  /-- Bezug eines Erhöhungsbetrages nach § 23 Abs 5 HVG. -/
  erhoehungsbetrag : Bool
  /-- Am 30. Juni 2016 kein Anspruch aus der gesetzlichen Krankenversicherung. -/
  ohneKrankenversicherung30Juni : Bool
  /-- Sind die grundsätzlichen Voraussetzungen seither weggefallen (letzter Satz von § 28 Abs 2 und § 30)? -/
  weggefallen : Bool
  deriving DecidableEq, Repr

/-- §§ 28 Abs 2, 30: Besteht der Anspruch für alle Gesundheitsstörungen?
    @key 20009440/p28/abs2/satz2
    @key 20009440/p30/t1/satz1
    @key 20009440/p30/t1/satz3 -/
def fuerAlleLeiden (l : Heilfuersorgelage) : Bool :=
  (l.mde90 || l.erhoehungsbetrag) && l.ohneKrankenversicherung30Juni && !l.weggefallen

/-- Wer übernimmt Kostenbeteiligungen der Krankenversicherung (§ 28)? -/
inductive Kostentraeger where
  | auva
  | bundesamt
  | nichtGeregelt
  deriving DecidableEq, Repr

/-- § 28 Abs 1 und 2: Kostenbeteiligungen ab dem 1. Juli 2016 für am 30. Juni 2016 anerkannte Dienstbeschädigungen übernimmt die
    AUVA; für akausale Störungen der in Abs 2 Genannten das Bundesamt.
    @key 20009440/p28/abs1/satz1
    @key 20009440/p28/abs2/satz1 -/
def kostenbeteiligung (tag : Datum) (anerkanntBis30Juni kausal : Bool) (l : Heilfuersorgelage) : Option Kostentraeger :=
  if tag.lt inkrafttreten then none
  else some <|
    if kausal && anerkanntBis30Juni then .auva
    else if !kausal && fuerAlleLeiden l then .bundesamt
    else .nichtGeregelt

/-- § 30: Orthopädische Versorgung als Hilfsmittelversorgung durch die AUVA: für alle Gesundheitsstörungen der in §§ 28 Abs 2
    Genannten, sonst für die anerkannten Dienstbeschädigungen (`kausal`). Andere Fälle: `offen`.
    @key 20009440/p30/t1/satz2 -/
def hilfsmittelAuva (tag : Datum) (kausal : Bool) (l : Heilfuersorgelage) : Option Wertung :=
  if tag.lt inkrafttreten then none
  else some (if fuerAlleLeiden l || kausal then .ja else .offen)

/-- § 29 Satz 3: Der Versicherungsbeitrag der Pflichtversicherten in der Krankenversicherung für Hinterbliebene: 4 vH der
    Hinterbliebenenrente (Cent) je Monat. Nur für Pflichtversicherte nach § 47 HVG (`pflichtversichert`). Keine Rundungsregel:
    nur ganze Cent, sonst `none`.
    @key 20009440/p29/t1/satz3 -/
def beitragHinterbliebene (tag : Datum) (pflichtversichert : Bool) (rente : Nat) : Option Nat :=
  if tag.lt inkrafttreten || !pflichtversichert then none
  else if decide (rente * 4 % 100 = 0) then some (rente * 4 / 100) else none

/-- § 29 Satz 1: Bestehende Zuteilungen gelten, solange kein Anspruch auf Leistungen der gesetzlichen Krankenversicherung
    besteht. Ohne Zuteilung am 30. Juni 2016: nicht geregelt (`offen`).
    @key 20009440/p29/t1/satz1 -/
def zuteilungGilt (zugeteilt30Juni gesetzlicheKv : Bool) : Wertung :=
  if !zugeteilt30Juni then .offen else if gesetzlicheKv then .nein else .ja

/-- § 29 Satz 2: Eine gesetzliche Krankenversicherung ist der AUVA „umgehend“ zu melden. Der Satz steht bei den übergeleiteten
    Zuteilungen (Satz 1): mit Zuteilung am 30. Juni 2016 `ja`, ohne sie `offen`; ohne gesetzliche Krankenversicherung ist nichts
    zu melden. Wer melden muss, sagt der Text nicht.
    @key 20009440/p29/t1/satz2 -/
def kvMeldepflicht (tag : Datum) (zugeteilt30Juni gesetzlicheKv : Bool) : Option Wertung :=
  if tag.lt inkrafttreten then none
  else some (if !gesetzlicheKv then .nein else if zugeteilt30Juni then .ja else .offen)

/-- § 29 Satz 4: Monatlicher Beitrag des Beschädigten für die freiwillig Versicherten (§ 48 HVG) in der Krankenversicherung für
    Hinterbliebene, in Cent: der mit Verordnung in der Kriegsopferversorgung festgesetzte Betrag
    (`KOVG.Krankenversicherung.beitragFreiwilligCent`; `haupt`: Haupt- oder Zusatzversicherte). `none`: vor dem 1. Juli 2016, für
    andere Personen, oder für ein Jahr ohne Betrag im Modell.
    @key 20009440/p29/t1/satz4 -/
def beitragFreiwillig (tag : Datum) (freiwilligVersichert haupt : Bool) : Option Nat :=
  if tag.lt inkrafttreten || !freiwilligVersichert then none
  else AustrianLawLean.KOVG.Krankenversicherung.beitragFreiwilligCent tag haupt

/-- § 23 Abs 4 (sinngemäß § 29 Abs 1 KOVG): Ruht die Pflege- oder Blindenzulage am Tag `tag`? `beginn` und `ende` (letzter Tag,
    `none`: läuft) einer Heilbehandlung; sie zählt nur, wenn sie mit voller Verpflegung verbunden ist (`volleVerpflegung`).
    Ruhen beginnt am Tag nach Beginn (`KOVG.Ruhen.ruht`). `none`: vor dem 1. Juli 2016.
    @key 20009440/p23/abs4 -/
def zulageRuht (tag beginn : Datum) (ende : Option Datum) (volleVerpflegung : Bool) : Option Bool :=
  if tag.lt inkrafttreten then none
  else some (volleVerpflegung && AustrianLawLean.KOVG.Ruhen.ruht beginn ende tag)

/-- § 23 Abs 4 (sinngemäß § 29 Abs 1 Z 1 und 2 KOVG): Wird die ruhende Zulage auf Antrag weiter geleistet? `monat` ist der
    wievielte angefangene Monat der Behandlung. -/
def zulageWeiter (tag : Datum) (w : AustrianLawLean.KOVG.Ruhen.Weiterzahlung) (monat : Nat) : Option Wertung :=
  if tag.lt inkrafttreten then none else some (AustrianLawLean.KOVG.Ruhen.weiter w monat)

/-- § 39 Satz 3: Den Ersatz der Rezeptgebühren erbringt das Bundesamt für Soziales und Behindertenwesen, nicht die AUVA.
    @key 20009440/p39/t1/satz3 -/
def rezeptgebuehrErsatzStelle : Behoerde := .bundesamt

example : rezeptgebuehrErsatzStelle = .bundesamt := rfl

/-- § 38 Satz 1: Anträge auf Sterbegeld und Gebührnisse für das Sterbevierteljahr zu Sterbefällen vor dem 1. Juli 2016 entscheidet
    das Bundesamt, auch wenn der Antrag nach dem Inkrafttreten gestellt ist. Spätere Sterbefälle sind nicht geregelt.
    @key 20009440/p38/t1/satz1 -/
def sterbegeldZustaendig (todestag : Datum) : Option Behoerde :=
  if todestag.lt inkrafttreten then some .bundesamt else none

/-- § 39: Bezieher eines Erhöhungsbetrages am 30. Juni 2016: Werden die Rezeptgebühren ersetzt? `kausal`: wegen der anerkannten
    Dienstbeschädigung angefallen (Satz 1); für alle Leiden bei Erwerbsunfähigen und Beziehern ohne Anspruch aus der
    Krankenversicherung (Satz 2). Ohne Erhöhungsbetrag (heute) entfällt die Leistungspflicht. Ist bei einem Bezieher ohne
    Krankenversicherung eine frühere Erwerbsunfähigkeit weggefallen (`erwerbsunfaehigkeitWeggefallen`), ist es `offen`.
    @key 20009440/p39/t1/satz1
    @key 20009440/p39/t1/satz2
    @key 20009440/p39/t1/satz4 -/
def rezeptgebuehrErsatz (tag : Datum) (erhoehungsbetrag30Juni erhoehungHeute kausal erwerbsunfaehig ohneKv
    erwerbsunfaehigkeitWeggefallen : Bool) : Option Wertung :=
  if tag.lt inkrafttreten then none
  else some <|
    if !erhoehungsbetrag30Juni then .offen
    else if !erhoehungHeute then .nein
    else if kausal then .ja
    else if erwerbsunfaehig then .ja
    else if ohneKv then if erwerbsunfaehigkeitWeggefallen then .offen else .ja
    else .nein

/-- § 43a Abs 1 und 2: Nach dem Tod eines Schwerbeschädigten, der nicht mit der Dienstbeschädigung zusammenhängt, haben die
    Personen, für die am 30. Juni 2016 ein Familienzuschlag bezogen wurde, „unter den gesetzlich normierten Voraussetzungen“
    Anspruch auf Witwen(Witwer)- bzw. Waisenrente nach dem ASVG. Ohne Familienzuschlag oder bei Zusammenhang: `offen`
    (andere Vorschriften können eine Rente geben).
    @key 20009440/p43a/abs1/satz1
    @key 20009440/p43a/abs1/satz2
    @key 20009440/p43a/abs2 -/
def renteNach43a (familienzuschlag30Juni todMitDienstbeschaedigung : Bool) : Schranke :=
  if familienzuschlag30Juni && !todMitDienstbeschaedigung then .stehtNichtEntgegen else .offen

/-- § 43a Abs 1 Satz 3: Eine bereits geleistete Witwen(Witwer)beihilfe ist auf die Witwen(Witwer)rente anzurechnen; die
    Rente sinkt nicht unter null (Lesart); ob ein Rest auf spätere Monate angerechnet wird, ist nicht modelliert. Beträge in Cent.
    @key 20009440/p43a/abs1/satz3 -/
def nachAnrechnung (rente beihilfe : Nat) : Nat := rente - beihilfe

/-! ## Sätze -/

/-- § 14: Entscheidung im Jänner: Übergang am 1. April; Entscheidung im November: am 1. Februar des nächsten Jahres. -/
theorem leistungsanweisung_dritter_monat :
    leistungsanweisungAb ⟨2017, 1, 31⟩ = some ⟨2017, 4, 1⟩ ∧ leistungsanweisungAb ⟨2017, 1, 1⟩ = some ⟨2017, 4, 1⟩ ∧
    leistungsanweisungAb ⟨2017, 9, 15⟩ = some ⟨2017, 12, 1⟩ ∧ leistungsanweisungAb ⟨2017, 10, 15⟩ = some ⟨2018, 1, 1⟩ ∧
    leistungsanweisungAb ⟨2017, 11, 30⟩ = some ⟨2018, 2, 1⟩ ∧ leistungsanweisungAb ⟨2016, 6, 30⟩ = none := by
  decide

/-- Ein Monat mit Richtsatz 1 000 Euro ohne Pensionsalter. -/
def beispielMonat (e : Nat) : Monat := ⟨e, 100000, false⟩

/-- § 25 Abs 2 und 5: Sechs Monate über dem Richtsatz stellen die Leistung ein, fünf nicht; ein Monat mit genau dem Richtsatz
    unterbricht; ab dem Pensionsalter wird nicht geprüft. Ein höherer Richtsatz im neuen Jahr unterbricht ebenso. -/
theorem einkommenspruefung_grenze :
    einstellungAbMonat (List.replicate 6 (beispielMonat 100001)) 24204 = some 24210 ∧
    einstellungAbMonat (List.replicate 5 (beispielMonat 100001)) 24204 = none ∧
    einstellungAbMonat (List.replicate 3 (beispielMonat 100001) ++ beispielMonat 100000 ::
      List.replicate 3 (beispielMonat 100001)) 24204 = none ∧
    einstellungAbMonat (⟨200000, 100000, true⟩ :: List.replicate 6 (beispielMonat 100001)) 24204 = none ∧
    einstellungAbMonat (List.replicate 3 (beispielMonat 100001) ++ ⟨100001, 100001, false⟩ ::
      List.replicate 3 (beispielMonat 100001)) 24204 = none := by
  decide

/-- Liegt kein Monat über seinem Richtsatz, wird nie eingestellt, wie lange die Reihe auch ist. -/
theorem sechs_nie_ohne_ueberschreitung (l : List Monat) (h : ∀ m ∈ l, m.einkommen ≤ m.richtsatz) (n i : Nat) :
    sechsUeber l n i = none := by
  induction l generalizing n i with
  | nil => rfl
  | cons m t ih =>
    have hm : ¬ m.richtsatz < m.einkommen := Nat.not_lt.mpr (h m (List.mem_cons_self ..))
    have ht := ih (fun x hx => h x (List.mem_cons_of_mem _ hx))
    simp only [sechsUeber, decide_eq_true_eq, hm, ite_false]
    split
    · rfl
    · exact ht 0 (i + 1)

example : sechsUeber [beispielMonat 100000, beispielMonat 5] 0 0 = none :=
  sechs_nie_ohne_ueberschreitung _ (by decide) _ _

/-- § 22: Nach dem 27. Geburtstag ist die Waisenrente nach dieser Vorschrift ausgeschlossen, am Geburtstag selbst ist es offen, am
    Tag davor steht sie (bei rechtzeitig begonnenem, ernsthaft betriebenem Studium) nicht entgegen. -/
theorem waise_nach_27 :
    waisenrenteStudium ⟨1995, 3, 10⟩ ⟨2022, 3, 9⟩ true true true ⟨2015, 10, 1⟩ .ja = some .stehtNichtEntgegen ∧
    waisenrenteStudium ⟨1995, 3, 10⟩ ⟨2022, 3, 10⟩ true true true ⟨2015, 10, 1⟩ .ja = some .offen ∧
    waisenrenteStudium ⟨1995, 3, 10⟩ ⟨2022, 3, 11⟩ true true true ⟨2015, 10, 1⟩ .ja = some .ausgeschlossen ∧
    waisenrenteStudium ⟨1996, 2, 29⟩ ⟨2023, 2, 27⟩ true true true ⟨2015, 10, 1⟩ .ja = some .stehtNichtEntgegen ∧
    waisenrenteStudium ⟨1996, 2, 29⟩ ⟨2023, 3, 2⟩ true true true ⟨2015, 10, 1⟩ .ja = some .ausgeschlossen ∧
    waisenrenteStudium ⟨1995, 3, 10⟩ ⟨2017, 3, 9⟩ true true true ⟨2016, 7, 1⟩ .ja = some .offen ∧
    waisenrenteStudium ⟨1995, 3, 10⟩ ⟨2017, 3, 9⟩ true true true ⟨2016, 6, 30⟩ .ja = some .stehtNichtEntgegen ∧
    waisenrenteStudium ⟨1995, 3, 10⟩ ⟨2017, 3, 9⟩ true true true ⟨2015, 10, 1⟩ .offen = some .offen ∧
    waisenrenteStudium ⟨1995, 3, 10⟩ ⟨2017, 3, 9⟩ true true true ⟨2015, 10, 1⟩ .nein = some .offen ∧
    waisenrenteStudium ⟨1995, 3, 10⟩ ⟨2017, 3, 9⟩ true true false ⟨2015, 10, 1⟩ .ja = some .offen ∧
    waisenrenteStudium ⟨1995, 3, 10⟩ ⟨2017, 3, 9⟩ true false false ⟨2016, 10, 1⟩ .ja = some .offen ∧
    waisenrenteStudium ⟨2005, 3, 10⟩ ⟨2022, 1, 10⟩ true true true ⟨2021, 10, 1⟩ .ja = some .offen ∧
    waisenrenteStudium ⟨2004, 3, 10⟩ ⟨2023, 3, 10⟩ true true true ⟨2021, 10, 1⟩ .ja = some .offen ∧
    waisenrenteStudium ⟨2000, 3, 10⟩ ⟨2022, 1, 10⟩ false true true ⟨2016, 10, 1⟩ .ja = some .offen ∧
    waisenrenteStudium ⟨1995, 3, 10⟩ ⟨2016, 6, 30⟩ true true true ⟨2015, 10, 1⟩ .ja = none := by
  decide

theorem heg_kv_grenze :
    kvMeldepflicht ⟨2016, 7, 1⟩ true true = some .ja ∧ kvMeldepflicht ⟨2016, 7, 1⟩ false true = some .offen ∧
    kvMeldepflicht ⟨2016, 7, 1⟩ true false = some .nein ∧ kvMeldepflicht ⟨2016, 6, 30⟩ true true = none ∧
    beitragFreiwillig ⟨2026, 1, 1⟩ true true = some 6850 ∧ beitragFreiwillig ⟨2026, 1, 1⟩ true false = some 1290 ∧
    beitragFreiwillig ⟨2026, 1, 1⟩ false true = none ∧ beitragFreiwillig ⟨2016, 6, 30⟩ true true = none ∧
    beitragFreiwillig ⟨2026, 12, 31⟩ true true = some 6850 ∧ beitragFreiwillig ⟨2027, 1, 1⟩ true true = some 7080 ∧
    beitragFreiwillig ⟨2027, 1, 1⟩ true false = some 1330 ∧ beitragFreiwillig ⟨2028, 1, 1⟩ true true = none := by
  decide

theorem heg_zulage_grenze :
    zulageRuht ⟨2026, 3, 11⟩ ⟨2026, 3, 10⟩ none true = some true ∧ zulageRuht ⟨2026, 3, 10⟩ ⟨2026, 3, 10⟩ none true = some false ∧
    zulageRuht ⟨2026, 3, 11⟩ ⟨2026, 3, 10⟩ none false = some false ∧
    zulageRuht ⟨2026, 3, 21⟩ ⟨2026, 3, 10⟩ (some ⟨2026, 3, 20⟩) true = some false ∧
    zulageRuht ⟨2016, 6, 30⟩ ⟨2016, 6, 1⟩ none true = none ∧
    zulageWeiter ⟨2026, 3, 11⟩ ⟨true, true, .nein, .nein⟩ 3 = some .ja ∧
    zulageWeiter ⟨2026, 3, 11⟩ ⟨false, true, .ja, .ja⟩ 1 = some .nein ∧
    zulageWeiter ⟨2016, 6, 30⟩ ⟨true, true, .ja, .ja⟩ 1 = none := by
  decide

-- Der 18. Geburtstag und die beiden Vorfragen (übergeleitet, Einrichtung).
example : waisenrenteStudium ⟨2004, 3, 10⟩ ⟨2022, 3, 9⟩ true true true ⟨2015, 10, 1⟩ .ja = some .offen ∧
    waisenrenteStudium ⟨2004, 3, 10⟩ ⟨2022, 3, 10⟩ true true true ⟨2015, 10, 1⟩ .ja = some .stehtNichtEntgegen ∧
    waisenrenteStudium ⟨2000, 3, 10⟩ ⟨2022, 1, 10⟩ false true true ⟨2015, 10, 1⟩ .ja = some .offen ∧
    waisenrenteStudium ⟨2000, 3, 10⟩ ⟨2022, 1, 10⟩ true false true ⟨2015, 10, 1⟩ .ja = some .offen := by
  decide

theorem heg_zustaendigkeit_grenze :
    zustaendig true ⟨2016, 5, 1⟩ false false = some .bundesamt ∧ zustaendig true ⟨2016, 7, 1⟩ false false = none ∧
    zustaendig false ⟨2016, 7, 1⟩ false false = some .auva ∧ zustaendig false ⟨2016, 7, 1⟩ true false = some .bundesamt ∧
    zustaendig false ⟨2016, 7, 1⟩ false true = none ∧ zustaendig false ⟨2016, 6, 30⟩ false false = none ∧
    rentenantragHvg ⟨2016, 7, 1⟩ .ja = some (some .bundesamtRueckwirkend) ∧
    rentenantragHvg ⟨2016, 7, 1⟩ .nein = some (some .nachAsvg) ∧ rentenantragHvg ⟨2016, 7, 1⟩ .offen = some none ∧
    rentenantragHvg ⟨2016, 6, 30⟩ .ja = none ∧
    sterbegeldZustaendig ⟨2016, 6, 30⟩ = some .bundesamt ∧ sterbegeldZustaendig ⟨2016, 7, 1⟩ = none := by
  decide

theorem bundesamt_umfang_grenze :
    bundesamtUmfang (some ⟨2016, 8, 1⟩) none = .ganzerZeitraum ∧ bundesamtUmfang (some ⟨2016, 7, 31⟩) none = .offen ∧
    bundesamtUmfang none (some ⟨2016, 7, 1⟩) = .auchAenderung ∧ bundesamtUmfang none (some ⟨2016, 6, 30⟩) = .offen ∧
    bundesamtUmfang none none = .offen := by
  decide

theorem herabsetzung_alter_grenze :
    fuenfzigVollendet ⟨1966, 6, 30⟩ = .ja ∧ fuenfzigVollendet ⟨1966, 7, 1⟩ = .offen ∧ fuenfzigVollendet ⟨1966, 7, 2⟩ = .nein ∧
    herabsetzungUnzulaessig ⟨1960, 1, 1⟩ .ja = .ja ∧ herabsetzungUnzulaessig ⟨1960, 1, 1⟩ .nein = .nein ∧
    herabsetzungUnzulaessig ⟨1970, 1, 1⟩ .ja = .nein ∧ zusatzrentePruefen 70 = .ja ∧ zusatzrentePruefen 69 = .offen := by
  decide

/-- Ein geänderter Gesundheitszustand erlaubt nie eine Neufeststellung der Dauerleistungen, der Wegfall der Voraussetzungen
    immer. -/
theorem neufeststellung_grenze :
    neufeststellungZulaessig .gesundheitsaenderung = false ∧ neufeststellungZulaessig .wegfallDerVoraussetzungen = true ∧
    neufeststellungZulaessig (.nachuntersuchung ⟨2016, 7, 2⟩ true) = true ∧
    neufeststellungZulaessig (.nachuntersuchung ⟨2016, 7, 1⟩ true) = false ∧
    neufeststellungZulaessig (.nachuntersuchung ⟨2018, 1, 1⟩ false) = false := by
  decide

/-- Fällt die Rente weg, ist jede Dauerleistung einzustellen. -/
theorem ohne_rente_alles_weg (l : Dauerleistung) (lage : Dauerleistungslage) (a b : Nat) (h : lage.renteWeggefallen = true) :
    einstellen l lage a b = .ja := by
  simp [einstellen, h]

example : einstellen .diaetzuschuss ⟨true, false, false, false, false⟩ 0 0 = .ja := by decide

theorem dauerleistung_grenze :
    einstellen .schwerstbeschaedigtenzulage ⟨false, false, false, false, false⟩ 90 89 = .ja ∧
    einstellen .schwerstbeschaedigtenzulage ⟨false, false, false, false, false⟩ 90 90 = .nein ∧
    einstellen .schwerstbeschaedigtenzulage ⟨false, false, false, false, false⟩ 80 85 = .offen ∧
    einstellen .schwerstbeschaedigtenzulage ⟨false, false, false, true, false⟩ 100 100 = .ja ∧
    einstellen .familienzuschlag ⟨false, false, true, false, false⟩ 0 0 = .ja ∧
    einstellen .familienzuschlag ⟨false, false, false, true, true⟩ 0 0 = .nein ∧
    einstellen .diaetzuschuss ⟨false, false, false, false, true⟩ 0 0 = .ja ∧
    einstellen .diaetzuschuss ⟨false, false, true, true, false⟩ 0 0 = .nein ∧
    einstellen .sonstige ⟨false, false, true, true, true⟩ 0 0 = .offen ∧
    einstellen .sonstige ⟨false, true, false, false, false⟩ 0 0 = .ja ∧
    kinderzuschussAusgeschlossen true = .ja ∧ kinderzuschussAusgeschlossen false = .offen := by
  decide

theorem richtsatz_grenze :
    richtsatzFuer .erhoehungsbetrag = .litAbb ∧ richtsatzFuer .witwenzusatzrente = .litAbb ∧
    richtsatzFuer (.waisenzusatzrente false) = .litCbbEinfach ∧ richtsatzFuer (.waisenzusatzrente true) = .litCbbDoppel ∧
    richtsatzFuer (.elternrente true) = .litAaa ∧ richtsatzFuer (.elternrente false) = .litAbb ∧
    einkommenWitwe 30000 50000 20000 = 100000 ∧
    einkommensleistungEinstellen true 80 80 .witwenzusatzrente = .ja ∧
    einkommensleistungEinstellen false 60 45 .erhoehungsbetrag = .ja ∧
    einkommensleistungEinstellen false 60 45 .witwenzusatzrente = .offen := by
  decide

theorem heilfuersorge_grenze :
    fuerAlleLeiden ⟨true, false, true, false⟩ = true ∧ fuerAlleLeiden ⟨false, true, true, false⟩ = true ∧
    fuerAlleLeiden ⟨true, true, false, false⟩ = false ∧ fuerAlleLeiden ⟨false, false, true, false⟩ = false ∧
    fuerAlleLeiden ⟨true, true, true, true⟩ = false ∧
    kostenbeteiligung ⟨2016, 7, 1⟩ true true ⟨false, false, false, false⟩ = some .auva ∧
    kostenbeteiligung ⟨2016, 7, 1⟩ true false ⟨true, false, true, false⟩ = some .bundesamt ∧
    kostenbeteiligung ⟨2016, 7, 1⟩ true false ⟨true, false, false, false⟩ = some .nichtGeregelt ∧
    kostenbeteiligung ⟨2016, 7, 1⟩ false true ⟨true, true, true, false⟩ = some .nichtGeregelt ∧
    kostenbeteiligung ⟨2016, 6, 30⟩ true true ⟨true, true, true, false⟩ = none ∧
    hilfsmittelAuva ⟨2020, 1, 1⟩ false ⟨true, false, true, false⟩ = some .ja ∧
    hilfsmittelAuva ⟨2020, 1, 1⟩ true ⟨false, false, false, false⟩ = some .ja ∧
    hilfsmittelAuva ⟨2020, 1, 1⟩ false ⟨false, false, true, false⟩ = some .offen ∧
    hilfsmittelAuva ⟨2016, 6, 30⟩ true ⟨true, true, true, false⟩ = none := by
  decide

theorem heg_beitrag_grenze :
    beitragHinterbliebene ⟨2016, 7, 1⟩ true 100000 = some 4000 ∧ beitragHinterbliebene ⟨2016, 7, 1⟩ true 100001 = none ∧
    beitragHinterbliebene ⟨2016, 7, 1⟩ false 100000 = none ∧ beitragHinterbliebene ⟨2016, 6, 30⟩ true 100000 = none ∧
    zuteilungGilt true false = .ja ∧ zuteilungGilt true true = .nein ∧ zuteilungGilt false false = .offen := by
  decide

theorem rezeptgebuehr_grenze :
    rezeptgebuehrErsatz ⟨2018, 1, 1⟩ true true true false false false = some .ja ∧
    rezeptgebuehrErsatz ⟨2018, 1, 1⟩ true true false true false false = some .ja ∧
    rezeptgebuehrErsatz ⟨2018, 1, 1⟩ true true false false true false = some .ja ∧
    rezeptgebuehrErsatz ⟨2018, 1, 1⟩ true true false false true true = some .offen ∧
    rezeptgebuehrErsatz ⟨2018, 1, 1⟩ true true false false false false = some .nein ∧
    rezeptgebuehrErsatz ⟨2018, 1, 1⟩ true false true true true false = some .nein ∧
    rezeptgebuehrErsatz ⟨2018, 1, 1⟩ false true true true true false = some .offen ∧
    rezeptgebuehrErsatz ⟨2016, 6, 30⟩ true true true true true false = none := by
  decide

theorem witwenrente_grenze :
    renteNach43a true false = .stehtNichtEntgegen ∧ renteNach43a true true = .offen ∧ renteNach43a false false = .offen ∧
    nachAnrechnung 50000 20000 = 30000 ∧ nachAnrechnung 10000 20000 = 0 := by
  decide

end AustrianLawLean.HEG.Ueberleitung
