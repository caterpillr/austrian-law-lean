import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.DatumZurueck
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.Grundlagen.GrundverkehrFrist
import AustrianLawLean.Grundlagen.Wertung

/-!
# Tiroler Jagdgesetz 2004: Aufsicht, Vollversammlung, Versteigerung und Abrechnung der Genossenschaftsjagd (§§ 14, 15, 22 bis 26)

Fassung: RIS, Landesrecht Tirol, geltende Fassung am 2. Jänner 2027, Gesetzesnummer 10000088. Dokumentnummern: § 14
`LTI40039530` (seit 31. März 2017), § 15 `LTI40047299` (seit 1. April 2022), § 22 `LTI40044008` (seit 18. April 2020), § 23
`LTI40028243` (seit 19. Februar 2010), § 24 `LTI40028244` (seit 1. Juli 2004), § 25 `LTI40037553` (seit 1. Oktober 2015), § 26
`LTI40047301` (seit 1. April 2022).

Zitate (wörtlich, gekürzt mit „[…]“):
* **§ 14 Abs 1:** „Der Antrag muss bei der Behörde binnen zwei Wochen nach dem Tag der Beschlussfassung, der Erlassung einer
  Verfügung oder der Durchführung einer Wahl eingebracht werden. Eine Aufhebung oder Ungültigerklärung von Amts wegen ist nach
  Ablauf von drei Jahren nach diesem Zeitpunkt nicht mehr zulässig.“
* **§ 15 Abs 1:** „[…] wobei auf Grundflächen von einem halben bis zwei Hektar eine Stimme, von mehr als zwei bis zehn Hektar zwei
  Stimmen und für je weitere angefangene zehn Hektar je eine weitere Stimme entfallen. Grundflächen, auf denen die Jagd ruht,
  sowie Gletscherflächen sind nicht mitzurechnen.“
* **§ 15 Abs 3:** „Die Vollversammlung ist beschlussfähig, wenn auf der Grundlage des nach § 17 Abs. 2 geführten
  Mitgliederverzeichnisses alle Mitglieder ordnungsgemäß eingeladen wurden und so viele Mitglieder anwesend sind, dass mehr als
  die Hälfte aller Stimmen vertreten sind. Ist zu der für den Versammlungsbeginn festgesetzten Zeit nicht die Hälfte aller
  Stimmen vertreten, so ist nach einer Wartezeit von einer halben Stunde die Vollversammlung ohne Rücksicht auf die Anzahl der
  vertretenen Stimmen beschlussfähig, wenn in der Einladung ausdrücklich darauf hingewiesen wurde.“
* **§ 15 Abs 4:** „Beschlüsse werden mit einfacher Mehrheit der durch die anwesenden Mitglieder vertretenen Stimmen gefasst. Für
  Beschlüsse nach Abs. 5 lit. b bedarf es jedoch einer Mehrheit von zwei Dritteln der durch die anwesenden Mitglieder
  vertretenen Stimmen.“
* **§ 22 Abs 1:** „Der Obmann hat zwei Monate vor Beginn der neuen Pachtperiode die von der Vollversammlung beschlossenen
  Versteigerungsbedingungen der Bezirksverwaltungsbehörde zur Genehmigung vorzulegen.“
* **§ 22 Abs 3:** „Der Obmann hat die Versteigerung der Genossenschaftsjagd mindestens vier Wochen vor dem Tag der Versteigerung
  ortsüblich, wenn aber keine Beschränkung nach § 21 Abs. 1 vorgesehen ist, außerdem in einer inländischen
  Jagdfachzeitschrift und in einer Tiroler Tages- oder Wochenzeitung kundzumachen.“
* **§ 23 Abs 1:** „[…] nur Personen, die das Vadium in der Mindesthöhe des Ausrufungspreises erlegt haben, zuzulassen.“
* **§ 24 Abs 2:** „Der Pächter hat der Jagdgenossenschaft binnen zwei Wochen nach erteiltem Zuschlag die ihr durch die
  Versteigerung erwachsenen Kosten zu ersetzen.“
* **§ 25 Abs 1:** „Beschlüsse der Jagdgenossenschaft über die Eigenbewirtschaftung oder die freihändige Vergabe (§ 15 Abs. 5
  lit. b Z 1 oder 2) sind der Bezirksverwaltungsbehörde innerhalb von zwei Wochen anzuzeigen.“
* **§ 26 Abs 3:** „Innerhalb von zwei Monaten nach Abschluss des Jagdjahres hat der Obmann die Abrechnung und Verteilung und ein
  Verzeichnis der auf die einzelnen Grundeigentümer entfallenden Erlösanteile oder Umlagen durch zwei Wochen im Gemeindeamt zur
  Einsichtnahme aufzulegen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0. Das Jagdjahr läuft vom 1. April bis 31. März
(§ 2 Abs 9 des Gesetzes).

## Geltungsbeginn

Jede Funktion mit Datum gibt `none` vor dem Beginn der modellierten Fassung. § 15 in der Fassung vom 19. November 2020
(`LTI40045009`) nannte die Annahme eines Pachtangebots nicht ausdrücklich; § 26 in der Fassung vom 1. Oktober 2015
(`LTI40037554`) unterschied sich nur in den Verweisen auf § 8. Bei § 14 (Fassung vom 1. Oktober
2015, `LTI40037545`) war nur ein Wort verdoppelt; § 22 (`LTI40037626`) hatte bis 17. April 2020 keinen Abs 5; § 23 (`LTI40046238`)
hatte bis 18. Februar 2010 einen Abs 4; § 25 (`LTI40028245`) verwies bis 30. September 2015 in Abs 2 anders. § 24 gilt seit 2004.
Für Fristen, die das Frühjahr 2020 berühren (§ 14), rechnet `GrundverkehrFrist` die Unterbrechung.

## Rechtsprechung

* Zu den §§ 14, 15 und 22 bis 26 in der Fassung `JagdG Tir 2004` haben Verwaltungsgerichtshof und Landesverwaltungsgericht
  keinen Rechtssatz (abgefragt am 2. Jänner 2027).
* Zur früheren Rechtslage (`JagdG Tir 1983` § 15): VwGH 90/19/0455 vom 28. Jänner 1991 (`ECLI:AT:VWGH:1991:1990190455.X01`):
  Werden auch nicht stimmberechtigte Mitglieder nicht eingeladen, fehlt die Beschlussfähigkeit (nach dem damaligen
  Musterstatut; `beschlussfaehig` verlangt nach dem heutigen Wortlaut die Einladung aller Mitglieder).

## Befunde

* **Genau die halbe Stimmenzahl fällt zwischen die Sätze (`halbe_offen`):** Beschlussfähig ist die Versammlung mit ‚mehr als
  der Hälfte‘; die Wartezeit greift aber nur, wenn ‚nicht die Hälfte‘ vertreten ist. Bei genau der Hälfte und abgelaufener
  Wartezeit gibt das Modell `offen` (Lesart).
* **Die zwei Drittel gelten für die Nutzung der Jagd, die einfache Mehrheit für Wahlen und Rechnung (`tirjagdg_mehrheit_grenzen`).**
* **Die Einspruchsfrist ist die Auflagefrist (`tirjagdg_einspruch_grenze`).** Ob eine Auflage, die innerhalb der zwei Monate beginnt,
  aber erst danach endet, genügt, sagt der Text nicht (`tirjagdg_auflage_grenze`).

## Nicht modelliert

* § 14 Abs 2 (Ersatzvornahme nach angemessener Frist) und Abs 3 (Streitigkeiten).
* § 15 Abs 4b (Umlaufbeschlüsse während der COVID-19-Einschränkungen), Abs 6 (Einsicht in den Pachtvertrag), § 15 Abs 2 Satz 3
  und 4 (Vertretung von Personenmehrheiten und juristischen Personen).
* § 22 Abs 5 (Wiederholung der Kundmachung im COVID-19-Zeitraum), § 23 Abs 2 (Verwahrung und Rückstellung der Vadien anderer
  Bieter), § 24 Abs 1 (Anzeige der Versteigerung).
* § 26 Abs 2: die Anwendung des § 8 Abs 7 zweiter und dritter Satz bei der Feststellung des anteiligen Pachtzinses, die rechtskräftige Feststellung des anteiligen
  Pachtzinses.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 14, 15, 22 bis 26 Tiroler Jagdgesetz 2004: Aufsichtsantrag in zwei Wochen, Stimmen nach Fläche, Beschlussfähigkeit und Mehrheiten, Versteigerungsbedingungen zwei Monate, Kundmachung vier Wochen vorher, Vadium, Kostenersatz, Abrechnung und Einspruch | `stimmen_grenzen`, `halbe_offen`, `tirjagdg_mehrheit_grenzen`, `tirjagdg_kundmachung_grenze`, `tirjagdg_auflage_grenze`

namespace AustrianLawLean.TirJagdG.Versteigerung

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.Grundlagen.Fristende
open AustrianLawLean.Grundlagen.GrundverkehrFrist (antragsfrist behoerdenfrist)
open AustrianLawLean.Grundlagen.DatumZurueck (monateZurueck)

/-- Beginn der modellierten Fassung des § 15.

    @nicht-modelliert 10000088/p14/abs2: Ersatzvornahme nach angemessener Frist, in diesem Paket nicht modelliert.
    @nicht-modelliert 10000088/p14/abs3: Zuständigkeit für Streitigkeiten aus dem Genossenschaftsverhältnis, nicht modelliert.
    @nicht-modelliert 10000088/p15/abs4b: Umlaufbeschlüsse nur während COVID-19-Einschränkungen, nicht modelliert.
    @nicht-modelliert 10000088/p15/abs6: Einsicht in den Pachtvertrag und Kopien, nicht modelliert.
    @nicht-modelliert 10000088/p22/abs5: Wiederholung der Kundmachung bei Termin im COVID-19-Zeitraum, nicht modelliert.
    @nicht-modelliert 10000088/p23/abs2/satz2: Verwahrung und Rückstellung der Vadien durch den Obmann, in diesem Paket nicht modelliert.
    @nicht-modelliert 10000088/p24/abs1: Anzeige der Versteigerung an die Bezirksverwaltungsbehörde ohne Frist, nicht modelliert.
    @nicht-modelliert 10000088/p26/abs2/satz4: Von diesem Satz rechnet `anteil` nur § 8 Abs 8 bei der Aufteilung des Reinerlöses; die Feststellung des anteiligen Pachtzinses (§ 8 Abs 7) ist nicht modelliert. -/
def giltAb15 : Datum := ⟨2022, 4, 1⟩

/-- Beginn der modellierten Fassung des § 22. -/
def giltAb22 : Datum := ⟨2020, 4, 18⟩

/-! ## Aufsicht (§ 14 Abs 1) -/

/-- Gegenstand der Aufsicht. -/
inductive Gegenstand where
  /-- Beschluss oder Verfügung. -/
  | beschluss
  /-- Wahl. -/
  | wahl
  deriving DecidableEq, Repr

/-- @key 10000088/p14/abs1/satz1 Ist aufzuheben oder für ungültig zu erklären? Rechtswidrigkeit muss erwiesen sein; bei
    Wahlen muss sie außerdem auf das Ergebnis von Einfluss gewesen sein (**Lesart:** die Klausel gehört zu den Wahlen). -/
def aufzuheben (g : Gegenstand) (erwiesen einfluss : Wertung) : Wertung :=
  match g with
  | .beschluss => erwiesen
  | .wahl => erwiesen.und einfluss

/-- @key 10000088/p14/abs1/satz2 Ist der Antrag eines Mitglieds vom Tag `antrag` noch binnen zwei Wochen nach dem
    Beschluss- oder Wahltag `am`? `none` vor dem 31. März 2017 oder bei einem Antrag vor dem Beschlusstag. -/
def antragRechtzeitig (am antrag : Datum) : Option Wertung :=
  if Datum.lt am ⟨2017, 3, 31⟩ || Datum.lt antrag am then none
  else some <| antragsfrist am (am.plusTage 14) antrag

/-- @key 10000088/p14/abs1/satz3 Ist eine amtswegige Aufhebung am Tag `heute` noch zulässig? Nur bis zum Ablauf von drei
    Jahren nach dem Beschluss- oder Wahltag. `none` vor dem 31. März 2017. -/
def amtswegigZulaessig (am heute : Datum) : Option Wertung :=
  if Datum.lt am ⟨2017, 3, 31⟩ then none
  else some <| behoerdenfrist am (am.plusJahre 3) heute

/-! ## Stimmrecht und Beschlüsse (§ 15) -/

/-- @key 10000088/p15/abs1 Stimmen für eine Grundfläche in Quadratmetern, nach Abzug der Flächen, auf denen die Jagd ruht,
    und der Gletscher. `none` unter einem halben Hektar (der Text gibt dort keine Stimme an) und vor dem 1. April 2022. -/
def stimmen (am : Datum) (quadratmeter : Nat) : Option Nat :=
  if Datum.lt am giltAb15 || quadratmeter < 5000 then none
  else if quadratmeter ≤ 20000 then some 1
  else if quadratmeter ≤ 100000 then some 2
  else some (2 + (quadratmeter - 100000 + 99999) / 100000)

/-- Fläche, die für die Stimmen zählt. -/
def zaehlFlaeche (gesamt ruhend gletscher : Nat) : Nat := gesamt - ruhend - gletscher

/-- @key 10000088/p15/abs2 Darf ein schriftlich Bevollmächtigter `mitglieder` Mitglieder vertreten? Höchstens zwei. -/
def vertretungZulaessig (schriftlich : Bool) (mitglieder : Nat) : Bool := schriftlich && mitglieder ≤ 2

/-- @key 10000088/p15/abs3 Ist die Vollversammlung beschlussfähig? `vertreten` und `gesamt` in Stimmen, nach einer Wartezeit der Stand zum festgesetzten Versammlungsbeginn; `gewartet`: eine
    halbe Stunde Wartezeit ist um; `hinweis`: die Einladung hat ausdrücklich darauf hingewiesen. Bei genau der Hälfte greift
    weder Satz 1 noch der Wortlaut von Satz 2 (`offen`). `none` vor dem 1. April 2022 oder wenn mehr Stimmen vertreten als
    vorhanden sind. -/
def beschlussfaehig (am : Datum) (alleEingeladen : Bool) (vertreten gesamt : Nat) (gewartet hinweis : Bool) : Option Wertung :=
  if Datum.lt am giltAb15 || gesamt < vertreten then none
  else some <|
    if !alleEingeladen then .nein
    else if gesamt < 2 * vertreten then .ja
    else if gewartet && hinweis then
      if 2 * vertreten < gesamt then .ja else .offen
    else .nein

/-- Gegenstand des Beschlusses. -/
inductive Beschluss where
  /-- Wahl nach Abs 5 lit a oder Rechnung nach lit c. -/
  | einfach
  /-- Nutzung des Jagdausübungsrechtes nach Abs 5 lit b. -/
  | nutzung
  deriving DecidableEq, Repr

/-- @key 10000088/p15/abs4
    @key 10000088/p15/abs5 Ist der Beschluss mit `dafuer` von `anwesend` Stimmen gefasst? Einfache Mehrheit heißt mehr als die
    Hälfte, die Nutzung braucht mindestens zwei Drittel. `none` vor dem 1. April 2022 oder wenn mehr Stimmen dafür als anwesend. -/
def angenommen (am : Datum) (b : Beschluss) (dafuer anwesend : Nat) : Option Bool :=
  if Datum.lt am giltAb15 || anwesend < dafuer then none
  else some <| match b with
    | .einfach => decide (anwesend < 2 * dafuer)
    | .nutzung => decide (2 * anwesend ≤ 3 * dafuer) && decide (0 < anwesend)

/-! ## Versteigerung (§§ 22 bis 24) -/

/-- Liegt `tag` höchstens am letzten Tag `spaetestens`, der von hinten gerechnet ist? Fällt er auf einen freien Tag, ist
    zwischen dem vorangehenden Werktag und ihm offen (**Lesart**: Rückwärtsfristen werden nicht still verschoben). Vor dem
    Jahr 2000 rechnet der Kalender nicht (`offen`). -/
def bisSpaetestens (spaetestens tag : Datum) : Wertung :=
  let w := vorangehenderWerktag (argKalender .offen) spaetestens.toTag
  if spaetestens.jahr < 2000 || tag.jahr < 2000 then .offen
  else if tag.toTag ≤ w then .ja else if tag.toTag ≤ spaetestens.toTag then .offen else .nein

/-- Beginnt `d` am letzten Tag eines Monats? -/
def monatsletzter (d : Datum) : Bool := d.tag == Datum.tageImMonat d.jahr d.monat

/-- @key 10000088/p22/abs1 Sind die Versteigerungsbedingungen zwei Monate vor Beginn der neuen Pachtperiode vorgelegt?
    Beginnt sie am Monatsletzten, ist zwischen dem gleichen Tag und dem letzten Tag des Zielmonats offen. `none` vor dem
    18. April 2020. -/
def vorlageRechtzeitig (beginn vorgelegt : Datum) : Option Wertung :=
  if Datum.lt vorgelegt giltAb22 || Datum.lt beginn giltAb22 then none
  else
    let a := monateZurueck beginn 2
    let b : Datum := ⟨a.jahr, a.monat, Datum.tageImMonat a.jahr a.monat⟩
    some <|
      if monatsletzter beginn && a != b && Datum.lt a vorgelegt && Datum.le vorgelegt b then .offen
      else bisSpaetestens a vorgelegt

/-- @key 10000088/p22/abs2 Liegt ein Grund vor, aus dem die Behörde die Genehmigung versagen darf (nur diese)? Kein
    ordnungsgemäßer Beschluss, gesetzwidrige Bedingungen oder ein Ausrufungspreis wesentlich unter dem Verkehrswert. -/
def versagungsgrund (am : Datum) (beschlussOrdnungsgemaess gesetzwidrig wesentlichUnterWert : Wertung) : Option Wertung :=
  if Datum.lt am giltAb22 then none
  else some <| beschlussOrdnungsgemaess.nicht.oder (gesetzwidrig.oder wesentlichUnterWert)

/-- @key 10000088/p22/abs3 Ist die Versteigerung am Tag `kundgemacht` rechtzeitig, mindestens vier Wochen vor `termin`,
    kundgemacht? `none` vor dem 18. April 2020. -/
def kundmachungRechtzeitig (kundgemacht termin : Datum) : Option Wertung :=
  if termin.jahr < 2000 || Datum.lt kundgemacht giltAb22 || Datum.lt termin giltAb22 then none
  else some <| bisSpaetestens (Datum.ofTag (termin.toTag - 28)) kundgemacht

/-- Orte der Kundmachung. -/
inductive Medium where
  /-- Ortsüblich. -/
  | ortsueblich
  /-- Inländische Jagdfachzeitschrift. -/
  | jagdzeitschrift
  /-- Tiroler Tages- oder Wochenzeitung. -/
  | tirolerZeitung
  deriving DecidableEq, Repr

/-- Fehlende Kundmachungsorte: ohne Beschränkung der Anbotsteller nach § 21 Abs 1 alle drei, sonst nur ortsüblich. -/
def fehlendeMedien (beschraenkt : Bool) (genutzt : List Medium) : List Medium :=
  (if beschraenkt then [.ortsueblich] else [.ortsueblich, .jagdzeitschrift, .tirolerZeitung]).filter
    (fun m => !genutzt.contains m)

/-- Pflichtangaben der Kundmachung (§ 22 Abs 4). -/
inductive Angabe where
  /-- Bezeichnung des Jagdgebiets. -/
  | bezeichnung
  /-- Größe. -/
  | groesse
  /-- Pachtzeit. -/
  | pachtzeit
  /-- Ort der Versteigerung. -/
  | ort
  /-- Zeitpunkt der Versteigerung. -/
  | zeitpunkt
  /-- Angemessener Wildbestand laut Abschussplan. -/
  | wildbestand
  /-- Abschuss des letzten Jahres. -/
  | abschuss
  /-- Ausrufungspreis. -/
  | ausrufungspreis
  /-- Vadium. -/
  | vadium
  deriving DecidableEq, Repr

/-- Alle Pflichtangaben. -/
def pflichtangaben : List Angabe :=
  [.bezeichnung, .groesse, .pachtzeit, .ort, .zeitpunkt, .wildbestand, .abschuss, .ausrufungspreis, .vadium]

/-- @key 10000088/p22/abs4 Die in der Kundmachung fehlenden Angaben. -/
def fehlendeAngaben (enthalten : List Angabe) : List Angabe :=
  pflichtangaben.filter (fun a => !enthalten.contains a)

/-- @key 10000088/p23/abs1 Darf jemand bieten? Zugelassen ist nur, wer das Vadium mindestens in Höhe des Ausrufungspreises
    erlegt hat und einer allfälligen Beschränkung nach § 21 Abs 1 entspricht (`imKreis`). Beträge in Cent. -/
def bieterZugelassen (imKreis : Bool) (vadium ausrufungspreis : Nat) : Bool := imKreis && ausrufungspreis ≤ vadium

/-- Ausgang der Versteigerung. -/
inductive Ausgang where
  /-- Zuschlag an den Meistbieter, damit ist der Pachtvertrag geschlossen. -/
  | zuschlag (gebot : Nat)
  /-- Ergebnislos geschlossen, Vadien zurück. -/
  | ergebnislos
  /-- Noch nicht mehrmals aufgefordert. -/
  | weiter
  deriving DecidableEq, Repr

/-- @key 10000088/p23/abs2/satz1
    @key 10000088/p23/abs3 Ausgang bei höchstem Angebot `hoechstgebot` (Cent; `none`: kein Angebot). Ein Angebot unter dem
    Ausrufungspreis zählt nicht. -/
def ausgang (hoechstgebot : Option Nat) (ausrufungspreis : Nat) (mehrmalsAufgefordert : Bool) : Ausgang :=
  match hoechstgebot.filter (fun g => ausrufungspreis ≤ g) with
  | some g => .zuschlag g
  | none => if mehrmalsAufgefordert then .ergebnislos else .weiter

/-- @key 10000088/p24/abs2/satz1 Hat der Pächter die Kosten binnen zwei Wochen nach dem Zuschlag ersetzt? `none` vor dem
    1. Juli 2004 oder bei einer Zahlung vor dem Zuschlag. -/
def kostenRechtzeitig (zuschlag gezahlt : Datum) : Option Wertung :=
  if Datum.lt zuschlag ⟨2004, 7, 1⟩ || Datum.lt gezahlt zuschlag then none
  else some <| rechtzeitigAvgOderArt5 (zuschlag.plusTage 14) gezahlt

/-- @key 10000088/p24/abs2/satz2 Ist das Vadium zurückzustellen? Erst nach Erlag der Kosten und des ersten Pachtzinses. -/
def vadiumZurueck (kostenErlegt pachtzinsErlegt : Bool) : Bool := kostenErlegt && pachtzinsErlegt

/-- @key 10000088/p25/abs1 Ist der Beschluss auf Eigenbewirtschaftung oder freihändige Vergabe vom `beschluss` am
    `angezeigt` binnen zwei Wochen angezeigt? `none` vor dem 1. Oktober 2015 oder bei einer Anzeige davor. -/
def anzeigeRechtzeitig (beschluss angezeigt : Datum) : Option Wertung :=
  if Datum.lt beschluss ⟨2015, 10, 1⟩ || Datum.lt angezeigt beschluss then none
  else some <| rechtzeitigAvgOderArt5 (beschluss.plusTage 14) angezeigt

/-- @key 10000088/p25/abs2 Muss die Jagd durch einen Jagdleiter ausgeübt werden? Verpachtung beschlossen, aber noch nicht
    durchgeführt, und die Verpachtung kann „vorerst nicht durchgeführt werden“ (Eingabe; solange die Versteigerung planmäßig läuft,
    trifft das nicht zu). -/
def jagdleiterUebergang (verpachtungBeschlossen durchgefuehrt vorerstNichtDurchfuehrbar : Bool) : Bool :=
  verpachtungBeschlossen && !durchgefuehrt && vorerstNichtDurchfuehrbar

/-! ## Abrechnung (§ 26) -/

/-- @key 10000088/p26/abs2/satz1
    @key 10000088/p26/abs2/satz2 Anteil einer Grundfläche am Reinerlös (oder Abgang, negativ) in Cent, im Verhältnis der
    Flächen. Nach Satz 4 in Verbindung mit § 8 Abs 8 zählen Flächen, auf denen die Jagd ruht, und Gletscher weder beim Anteil
    noch bei der Summe. `none`, wenn die zählende Fläche größer als die zählende gesamte ist, diese null ist oder der Anteil
    nicht auf ganze Cent aufgeht (der Text rundet nicht). -/
def anteil (am : Datum) (cent : Int) (flaeche ruhend gletscher gesamt gesamtRuhend gesamtGletscher : Nat) : Option Int :=
  let f := zaehlFlaeche flaeche ruhend gletscher
  let g := zaehlFlaeche gesamt gesamtRuhend gesamtGletscher
  if Datum.lt am ⟨2022, 4, 1⟩ || g == 0 || g < f then none
  else if (cent * f) % g ≠ 0 then none
  else some (cent * f / g)

/-- @key 10000088/p26/abs2/satz3 Kann die Genossenschaft die Feststellung des anteiligen Pachtzinses begehren? Angegliederte
    Fläche (Quadratmeter) größer als 50 ha, mehr als zur Hälfte Ödland oder Gewässer, und keine Einigung. -/
def feststellungBegehrbar (flaeche oedlandGewaesser : Nat) (einigung : Bool) : Bool :=
  500000 < flaeche && flaeche < 2 * oedlandGewaesser && !einigung

/-- @key 10000088/p26/abs3 Liegt die Auflage, die am `beginn` anfängt und zwei Wochen dauert, noch in den zwei Monaten nach
    Ende des Jagdjahres (31. März des Jahres `jahr`)? Beginnt sie innerhalb, endet aber danach, ist es `offen`. `none` für
    Jagdjahre, die vor 2023 enden, oder wenn `beginn` nicht nach dem Jagdjahr liegt. -/
def auflageRechtzeitig (jahr : Nat) (beginn : Datum) : Option Wertung :=
  if jahr < 2023 || Datum.le beginn ⟨jahr, 3, 31⟩ then none
  else
    let ende : Datum := ⟨jahr, 5, 31⟩
    some <| match rechtzeitigAvgOderArt5 ende (beginn.plusTage 13) with
      | .ja => .ja
      | _ => match rechtzeitigAvgOderArt5 ende beginn with
        | .nein => .nein
        | _ => .offen

/-- @key 10000088/p26/abs3 Ist der schriftliche Einspruch vom `tag` in der Auflagefrist ab `beginn`? Die zwei Wochen enden
    je nach Zählweise am Tag 13 oder 14 nach dem Beginn; beide Enden rücken nach § 33 Abs 2 AVG bzw. Art 5 EuFrÜb
    (`rechtzeitigAvgOderArt5`). Dazwischen `offen`. `none` vor Beginn der Auflage. -/
def einspruchInFrist (beginn tag : Datum) : Option Wertung :=
  if Datum.lt tag beginn || Datum.lt beginn ⟨2022, 4, 1⟩ then none
  else some <| match rechtzeitigAvgOderArt5 (beginn.plusTage 13) tag with
    | .ja => .ja
    | _ => match rechtzeitigAvgOderArt5 (beginn.plusTage 14) tag with
      | .nein => .nein
      | _ => .offen

/-- @key 10000088/p26/abs1
    @key 10000088/p26/abs4 Wer erstellt die Abrechnung, wer entscheidet über Einsprüche: der Jagdausschuss erstellt, die
    Vollversammlung entscheidet. -/
inductive Organ where
  /-- Jagdausschuss. -/
  | jagdausschuss
  /-- Vollversammlung. -/
  | vollversammlung
  deriving DecidableEq, Repr

/-- Zuständigkeit für die Abrechnung und die Einsprüche (ausgewiesen). -/
def zustaendig (einspruch : Bool) : Organ := if einspruch then .vollversammlung else .jagdausschuss

/-! ## Sätze -/

/-- **Stimmen nach Fläche:** 0,5 bis 2 ha eine, bis 10 ha zwei, dann je angefangene 10 ha eine mehr. -/
theorem stimmen_grenzen :
    stimmen ⟨2027, 1, 2⟩ 4999 = none ∧ stimmen ⟨2027, 1, 2⟩ 5000 = some 1 ∧ stimmen ⟨2027, 1, 2⟩ 20000 = some 1 ∧ stimmen ⟨2027, 1, 2⟩ 20001 = some 2 ∧
      stimmen ⟨2027, 1, 2⟩ 100000 = some 2 ∧ stimmen ⟨2027, 1, 2⟩ 100001 = some 3 ∧ stimmen ⟨2027, 1, 2⟩ 200000 = some 3 ∧ stimmen ⟨2027, 1, 2⟩ 200001 = some 4 ∧ stimmen ⟨2022, 3, 31⟩ 30000 = none := by
  decide

/-- **Mehr Fläche gibt nie weniger Stimmen.** -/
theorem stimmen_mono (am : Datum) (a b n : Nat) (h : a ≤ b) (ha : stimmen am a = some n) :
    ∃ m, stimmen am b = some m ∧ n ≤ m := by
  unfold stimmen at *
  cases hd : Datum.lt am giltAb15
  case true => simp [hd] at ha
  simp only [hd, Bool.false_or, decide_eq_true_eq] at *
  split at ha
  · simp at ha
  · have hb : ¬ b < 5000 := by omega
    rw [ite_eq_right hb]
    split at ha
    · obtain rfl := Option.some.inj ha
      repeat' split
      all_goals exact ⟨_, rfl, by omega⟩
    · split at ha
      · obtain rfl := Option.some.inj ha
        rw [ite_eq_right (by omega)]
        split
        all_goals exact ⟨_, rfl, by omega⟩
      · obtain rfl := Option.some.inj ha
        rw [ite_eq_right (by omega), ite_eq_right (by omega)]
        exact ⟨_, rfl, by omega⟩

example : ∃ m, stimmen ⟨2027, 1, 2⟩ 150000 = some m ∧ 2 ≤ m := stimmen_mono ⟨2027, 1, 2⟩ 30000 150000 2 (by decide) (by decide)

example : zaehlFlaeche 30000 12000 0 = 18000 ∧ stimmen ⟨2027, 1, 2⟩ (zaehlFlaeche 30000 12000 0) = some 1 := by decide

example : vertretungZulaessig true 2 = true ∧ vertretungZulaessig true 3 = false ∧ vertretungZulaessig false 1 = false := by
  decide

/-- **Genau die Hälfte:** ohne Wartezeit nein, nach Wartezeit mit Hinweis offen; darunter nach Wartezeit ja. -/
theorem halbe_offen :
    beschlussfaehig ⟨2027, 1, 2⟩ true 51 100 false false = some .ja ∧ beschlussfaehig ⟨2027, 1, 2⟩ true 50 100 false true = some .nein ∧
      beschlussfaehig ⟨2027, 1, 2⟩ true 50 100 true true = some .offen ∧ beschlussfaehig ⟨2027, 1, 2⟩ true 49 100 true true = some .ja ∧
      beschlussfaehig ⟨2027, 1, 2⟩ true 1 100 true true = some .ja ∧ beschlussfaehig ⟨2027, 1, 2⟩ true 49 100 true false = some .nein ∧
      beschlussfaehig ⟨2027, 1, 2⟩ false 100 100 true true = some .nein := by
  decide

/-- **Einfache Mehrheit und zwei Drittel.** -/
theorem tirjagdg_mehrheit_grenzen :
    angenommen ⟨2027, 1, 2⟩ .einfach 51 100 = some true ∧ angenommen ⟨2027, 1, 2⟩ .einfach 50 100 = some false ∧
      angenommen ⟨2027, 1, 2⟩ .nutzung 66 99 = some true ∧ angenommen ⟨2027, 1, 2⟩ .nutzung 66 100 = some false ∧
      angenommen ⟨2027, 1, 2⟩ .nutzung 67 100 = some true ∧ angenommen ⟨2027, 1, 2⟩ .nutzung 0 0 = some false ∧
      angenommen ⟨2027, 1, 2⟩ .einfach 101 100 = none := by
  decide

/-- **Aufsicht:** Bei Wahlen zählt zusätzlich der Einfluss auf das Ergebnis. -/
theorem tirjagdg_aufsicht_beispiele :
    aufzuheben .beschluss .ja .nein = .ja ∧ aufzuheben .wahl .ja .nein = .nein ∧ aufzuheben .wahl .ja .ja = .ja ∧
      antragRechtzeitig ⟨2027, 1, 4⟩ ⟨2027, 1, 18⟩ = some .ja ∧
      antragRechtzeitig ⟨2027, 1, 4⟩ ⟨2027, 1, 19⟩ = some .nein ∧
      antragRechtzeitig ⟨2017, 3, 30⟩ ⟨2027, 1, 19⟩ = none ∧
      amtswegigZulaessig ⟨2024, 1, 4⟩ ⟨2027, 1, 4⟩ = some .ja ∧
      amtswegigZulaessig ⟨2024, 1, 4⟩ ⟨2027, 1, 5⟩ = some .nein := by
  decide +kernel

/-- **Zwei Monate vor der Pachtperiode**, die am 1. April 2027 beginnt: bis 1. Februar 2027 (ein Montag). -/
theorem tirjagdg_vorlage_grenze :
    vorlageRechtzeitig ⟨2027, 4, 1⟩ ⟨2027, 2, 1⟩ = some .ja ∧
      vorlageRechtzeitig ⟨2027, 4, 1⟩ ⟨2027, 2, 2⟩ = some .nein ∧
      vorlageRechtzeitig ⟨2027, 4, 30⟩ ⟨2027, 2, 28⟩ = some .offen ∧
      vorlageRechtzeitig ⟨2027, 4, 1⟩ ⟨2020, 4, 17⟩ = none := by
  decide +kernel

/-- **Vier Wochen vor der Versteigerung** am Montag, dem 1. März 2027: bis 1. Februar. Fällt der späteste Tag auf einen
    Sonntag (Versteigerung am 28. Februar 2027), ist zwischen Freitag davor und Sonntag offen. -/
theorem tirjagdg_kundmachung_grenze :
    kundmachungRechtzeitig ⟨2027, 2, 1⟩ ⟨2027, 3, 1⟩ = some .ja ∧
      kundmachungRechtzeitig ⟨2027, 2, 2⟩ ⟨2027, 3, 1⟩ = some .nein ∧
      kundmachungRechtzeitig ⟨2027, 1, 29⟩ ⟨2027, 2, 28⟩ = some .ja ∧
      kundmachungRechtzeitig ⟨2027, 1, 31⟩ ⟨2027, 2, 28⟩ = some .offen ∧
      kundmachungRechtzeitig ⟨2027, 2, 1⟩ ⟨2027, 2, 28⟩ = some .nein := by
  decide +kernel

example : fehlendeMedien false [.ortsueblich] = [.jagdzeitschrift, .tirolerZeitung] ∧
    fehlendeMedien true [.ortsueblich] = [] ∧ fehlendeAngaben pflichtangaben = [] ∧
    (fehlendeAngaben [.bezeichnung]).length = 8 := by decide

example : versagungsgrund ⟨2027, 1, 2⟩ .ja .nein .nein = some .nein ∧ versagungsgrund ⟨2027, 1, 2⟩ .nein .nein .nein = some .ja ∧
    versagungsgrund ⟨2027, 1, 2⟩ .ja .ja .nein = some .ja ∧ versagungsgrund ⟨2027, 1, 2⟩ .ja .nein .ja = some .ja ∧
    versagungsgrund ⟨2027, 1, 2⟩ .ja .nein .offen = some .offen := by decide

example : bieterZugelassen true 100000 100000 = true ∧ bieterZugelassen true 99999 100000 = false ∧
    bieterZugelassen false 200000 100000 = false := by decide

/-- **Zuschlag erst ab dem Ausrufungspreis**, sonst nach mehrmaliger Aufforderung ergebnislos. -/
theorem tirjagdg_zuschlag_grenze :
    ausgang (some 100000) 100000 true = .zuschlag 100000 ∧ ausgang (some 99999) 100000 true = .ergebnislos ∧
      ausgang (some 99999) 100000 false = .weiter ∧ ausgang none 100000 true = .ergebnislos := by
  decide

/-- **Zwei Wochen** für den Kostenersatz nach dem Zuschlag und für die Anzeige nach § 25 Abs 1. -/
theorem tirjagdg_kosten_grenze : kostenRechtzeitig ⟨2027, 2, 1⟩ ⟨2027, 2, 15⟩ = some .ja ∧
    kostenRechtzeitig ⟨2027, 2, 1⟩ ⟨2027, 2, 16⟩ = some .nein ∧
    anzeigeRechtzeitig ⟨2027, 2, 1⟩ ⟨2027, 2, 15⟩ = some .ja ∧
    anzeigeRechtzeitig ⟨2027, 2, 1⟩ ⟨2027, 2, 16⟩ = some .nein ∧
    kostenRechtzeitig ⟨2027, 2, 1⟩ ⟨2027, 1, 31⟩ = none := by decide +kernel

example : vadiumZurueck true true = true ∧ vadiumZurueck true false = false ∧ jagdleiterUebergang true false true = true ∧
    jagdleiterUebergang true true true = false ∧ jagdleiterUebergang true false false = false := by decide

/-- **Reinerlös nach Fläche:** Ein Viertel der Fläche erhält ein Viertel, ein Abgang wird ebenso verteilt. -/
theorem tirjagdg_anteil_beispiele :
    anteil ⟨2027, 1, 2⟩ 400000 250 0 0 1000 0 0 = some 100000 ∧ anteil ⟨2027, 1, 2⟩ (-400000) 250 0 0 1000 0 0 = some (-100000) ∧
      anteil ⟨2027, 1, 2⟩ 400000 250 250 0 1000 250 0 = some 0 ∧ anteil ⟨2027, 1, 2⟩ 300000 250 0 0 1000 200 50 = some 100000 ∧
      anteil ⟨2027, 1, 2⟩ 100 1 0 0 3 0 0 = none ∧ anteil ⟨2027, 1, 2⟩ 100 4 0 0 3 0 0 = none ∧
      anteil ⟨2027, 1, 2⟩ 100 0 0 0 0 0 0 = none := by
  decide

example : feststellungBegehrbar 500001 250001 false = true ∧ feststellungBegehrbar 500000 400000 false = false ∧
    feststellungBegehrbar 600000 300000 false = false ∧ feststellungBegehrbar 600000 400000 true = false := by
  decide

/-- **Auflage zum Jagdjahr 2026/27** (Ende 31. März 2027, Frist 31. Mai 2027, ein Montag). -/
theorem tirjagdg_auflage_grenze :
    auflageRechtzeitig 2027 ⟨2027, 5, 18⟩ = some .ja ∧ auflageRechtzeitig 2027 ⟨2027, 5, 19⟩ = some .offen ∧
      auflageRechtzeitig 2027 ⟨2027, 5, 31⟩ = some .offen ∧ auflageRechtzeitig 2027 ⟨2027, 6, 1⟩ = some .nein ∧
      auflageRechtzeitig 2027 ⟨2027, 3, 31⟩ = none := by
  decide +kernel

/-- **Einspruch in den zwei Wochen der Auflage.** -/
theorem tirjagdg_einspruch_grenze :
    einspruchInFrist ⟨2027, 4, 6⟩ ⟨2027, 4, 20⟩ = some .offen ∧ einspruchInFrist ⟨2027, 4, 6⟩ ⟨2027, 4, 21⟩ = some .nein ∧
      einspruchInFrist ⟨2027, 5, 3⟩ ⟨2027, 5, 18⟩ = some .ja ∧ einspruchInFrist ⟨2027, 5, 3⟩ ⟨2027, 5, 19⟩ = some .nein ∧
      einspruchInFrist ⟨2027, 5, 3⟩ ⟨2027, 5, 2⟩ = none := by
  decide +kernel

end AustrianLawLean.TirJagdG.Versteigerung
