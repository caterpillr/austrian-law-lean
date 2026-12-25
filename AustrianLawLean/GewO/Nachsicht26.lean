import AustrianLawLean.GewO.Gewerbe
import AustrianLawLean.GewO.Ausnahmen3

/-!
# Gewerbeordnung: Nachsicht vom Gewerbeausschluss und die Ausschlussgründe nach § 13 Abs 4 bis 7 (§§ 13, 26, 27 und 28a GewO 1994)

Wer wegen einer Verurteilung oder einer Insolvenz kein Gewerbe ausüben darf (§ 13), kann die ‚Nachsicht‘ beantragen: die Behörde muss sie erteilen, wenn die Gründe nicht mehr zutreffen.
Manche Ausschlussgründe erfassen auch Personen, die bei einer Firma das Sagen haben (‚maßgebender Einfluss‘); diese Gründe fehlen in `Gewerbe` und sind hier ergänzt.

Fassung: RIS, geltende Fassung am 25. Dezember 2026, CC BY 4.0, Gewerbeordnung 1994 (Gesetzesnummer `10007517`): § 13 (`NOR40263411`) seit 23. Juli 2024, § 26 (`NOR40119997`) seit 1. August 2010, § 27 (`NOR40084833`) seit 1. Jänner 2007,
§ 28a (`NOR12082280`) seit 19. März 1994. Vor dem jeweiligen Beginn gibt das Modul keine Antwort.

Zitate:
* **§ 26 GewO** (`NOR40119997`):
  * § 26 Abs 1: „Die Behörde hat im Falle des Ausschlusses von der Gewerbeausübung gemäß § 13 Abs. 1 oder 2 die Nachsicht von diesem Ausschluß zu erteilen, wenn nach der Eigenart der strafbaren Handlung und nach der Persönlichkeit des Verurteilten die Begehung der gleichen oder einer ähnlichen Straftat bei Ausübung des Gewerbes nicht zu befürchten ist.“
  * § 26 Abs 2: „Die Behörde hat im Falle des Ausschlusses von der Gewerbeausübung gemäß § 13 Abs. 3 oder 4 die Nachsicht von diesem Ausschluß zu erteilen, wenn auf Grund der nunmehrigen wirtschaftlichen Lage des Rechtsträgers erwartet werden kann, daß er den mit der Gewerbeausübung verbundenen Zahlungspflichten nachkommen wird.“
  * § 26 Abs 3: „Die Behörde hat im Falle des Ausschlusses von der Gewerbeausübung gemäß § 13 Abs. 5 die Nachsicht von diesem Ausschluß zu erteilen, wenn auf Grund der Umstände, die zum Antrag auf Eröffnung des Insolvenzverfahrens geführt haben und nach der Persönlichkeit der natürlichen Person erwartet werden kann, daß sie den mit der Gewerbeausübung verbundenen Zahlungsverpflichtungen nachkommen wird.“
  * § 26 Abs 4: „Die Nachsicht gemäß Abs. 1, 2 oder 3 ist nicht zu erteilen, wenn andere Ausschlußgründe gemäß § 13 vorliegen als jene, für die die Nachsicht erteilt werden soll.“
* **§ 27 GewO** (`NOR40084833`):
  * § 27: „Die Behörde hat im Falle des Ausschlusses von der Gewerbeausübung gemäß § 13 Abs. 6 die Nachsicht von diesem Ausschluß zu erteilen, wenn sich natürliche Personen, in den Fällen von juristischen Personen und eingetragenen Personengesellschaften die im § 13 Abs. 7 genannten Personen, später durch längere Zeit einwandfrei verhalten haben.“
* **§ 13 Abs 4 Satz 1 GewO:** „Rechtsträger sind von der Begründung eines Gewerberechts, das Tätigkeiten der Versicherungsvermittlung oder der Kreditvermittlung beinhaltet, außer in den Fällen des Abs. 3 auch ausgeschlossen, wenn über ihr Vermögen das Insolvenzverfahren eröffnet wurde und der Zeitraum der Einsichtsgewährung in die Insolvenzdatei noch nicht abgelaufen ist.“
* **§ 13 Abs 4 Satz 3 GewO:** „Der Ausschlussgrund liegt nicht vor, wenn im Rahmen des Insolvenzverfahrens der Sanierungsplan vom Gericht bestätigt wurde und dieser erfüllt worden ist oder wenn im Rahmen des Insolvenzverfahrens das Gericht den Zahlungsplan des Schuldners bestätigt hat und der Zahlungsplan erfüllt worden ist oder nach Durchführung eines Abschöpfungsverfahrens die Restschuldbefreiung erteilt wurde und unwiderrufen geblieben ist.“
* **§ 13 Abs 5 Satz 1 GewO:** „Eine natürliche Person ist von der Ausübung des Gewerbes als Gewerbetreibender ausgeschlossen, wenn ihr ein maßgebender Einfluss auf den Betrieb der Geschäfte eines anderen Rechtsträgers als einer natürlichen Person zusteht oder zugestanden ist, bei dem der Ausschluss von der Gewerbeausübung gemäß Abs. 3 eintritt oder eingetreten ist.“
* **§ 13 Abs 5 Satz 2 GewO:** „Trifft auf den Rechtsträger ein Ausschlussgrund gemäß Abs. 4 zu, ist die natürliche Person nur von der Ausübung eines Gewerbes, das Tätigkeiten der Versicherungsvermittlung beinhaltet, ausgeschlossen.“
* **§ 13 Abs 6 Satz 1 GewO:** „Eine natürliche Person, die durch das Urteil eines Gerichtes eines Gewerbes verlustig erklärt wurde oder der eine Gewerbeberechtigung auf Grund des § 87 Abs. 1 Z 3 oder 4 entzogen worden ist, ist von der Ausübung eines Gewerbes ausgeschlossen, wenn durch die Ausübung dieses Gewerbes der Zweck der mit dem Gerichtsurteil ausgesprochenen Verlustigerklärung des Gewerbes oder der Entziehung auf Grund des § 87 Abs. 1 Z 3 oder 4 vereitelt werden könnte.“
* **§ 13 Abs 7 Satz 1 GewO:** „Andere Rechtsträger als natürliche Personen sind von der Ausübung des Gewerbes ausgeschlossen, wenn eine natürliche Person, der ein maßgebender Einfluss auf den Betrieb der Geschäfte des betreffenden Rechtsträgers zusteht, gemäß Abs. 1 bis 3, 5 oder 6 von der Gewerbeausübung ausgeschlossen ist.“
* **§ 13 Abs 1 Satz 2 GewO:** „Von der Ausübung eines Gastgewerbes sind natürliche Personen ausgeschlossen, wenn gegen sie eine nicht getilgte gerichtliche Verurteilung wegen Übertretung der §§ 28 bis 31a des Suchtmittelgesetzes, BGBl. I Nr. 112/1997, in der jeweils geltenden Fassung, vorliegt.“
* **§ 13 Abs 1 letzter Satz GewO:** „Die Bestimmungen dieses Absatzes gelten auch, wenn mit den angeführten Ausschlussgründen vergleichbare Tatbestände im Ausland verwirklicht wurden.“
* **§ 13 Abs 8 Satz 1 GewO:** „Natürliche Personen und andere Rechtsträger als natürliche Personen, denen die Gewerbeberechtigung gemäß § 87 Abs. 1 Z 3a entzogen oder betreffend die ein Feststellungsbescheid gemäß § 344a Abs. 1 oder 3 erlassen worden ist, sind von der Ausübung eines Gewerbes für die Dauer von fünf Jahren ab Rechtskraft der Entziehung der Gewerbeberechtigung gemäß § 87 Abs. 1 Z 3a oder des Feststellungsbescheides gemäß § 344a Abs. 1 oder 3 ausgeschlossen.“
* **§ 13 Abs 8 Satz 2 GewO:** „Dieser Ausschluss gilt auch für Personen, denen ein maßgebender Einfluss auf den Betrieb der Geschäfte eines gemäß dem ersten Satz ausgeschlossenen anderen Rechtsträgers als einer natürlichen Person zum Zeitpunkt des Eintritts der Wirksamkeit des Ausschlusses zugestanden ist.“
* **§ 13 Abs 8 Satz 3 GewO:** „Von diesem Ausschluss kann eine Nachsicht gemäß § 26 nicht erteilt werden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfrage (25. Dezember 2026, `--gericht Vwgh`): ‚GewO 1994 §26‘ 134 Treffer, 10 gezeigt.

* **VwGH Ra 2026/04/0064** (`ECLI:AT:VWGH:2026:RA2026040064.L01`), zu § 26 Abs 1: »Eine Nachsicht gemäß § 26 Abs. 1 GewO 1994 darf nur auf Antrag erteilt werden.«
* **VwGH Ra 2020/04/0123** (`ECLI:AT:VWGH:2023:RA2020040123.L02`), zu § 26 Abs 1: Die Nachsicht setzt voraus, dass die Befürchtung »gar nicht besteht«. Eine offene Prognose bleibt darum offen und wird nicht zur Nachsicht.

## Befunde

* **Die Nachsicht braucht einen Antrag (`ohne_antrag_nichts`) und wird versagt, wenn noch ein anderer Ausschlussgrund vorliegt (`anderer_grund_sperrt`).**
* **Von der fünfjährigen Sperre nach § 13 Abs 8 gibt es keine Nachsicht (`keine_nachsicht_abs8`).**
* **Wer wegen Suchtgift verurteilt ist, darf kein Gasthaus führen, andere Gewerbe schon (`gastgewerbe_suchtmittel`); nach bestimmten Entziehungen gilt fünf Jahre lang eine Sperre (`sperre_fuenf_jahre`).**
* **Ein maßgebender Einfluss auf eine insolvente Firma schließt die Person selbst aus, bei bloßer Versicherungsvermittlung nur von dieser (`einfluss_umfang`).**

## Annahmen

* Die Gründe, für die die Nachsicht beantragt wird, werden als Liste angegeben; Abs 4 verlangt dann, dass kein weiterer Grund vorliegt.
* Abs 7 ist kein eigener Nachsichtsgrund der §§ 26 und 27; die Nachsicht richtet sich dort nach der ausgeschlossenen Person.

## Nicht modelliert

* Das Verfahren über die Nachsicht.
* Ob die Sperre nach § 13 Abs 8 auch bei einer Rechtskraft vor dem 23. Juli 2024 gilt (Übergangsrecht nicht geprüft).
* @nicht-modelliert 10007517/p28a/t1: die Bestimmung ist entfallen.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 13, 26, 27, 28a GewO, VwGH Ra 2026/04/0064, Ra 2020/04/0123 | `ohne_antrag_nichts`, `anderer_grund_sperrt`, `keine_nachsicht_abs8`, `einfluss_umfang`

namespace AustrianLawLean.GewO.Nachsicht26

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.GewO.Ausnahmen3 (seit)
open AustrianLawLean.GewO
open AustrianLawLean.GewO.Gewerbe (Ausschluss Grund13 Umfang13 Sperre13 schliesstAus finanzAusschluss vergleichbar13)

/-- Beginn der gelesenen Fassung des § 13. -/
def fassung13 : Datum := ⟨2024, 7, 23⟩
/-- Beginn der gelesenen Fassung des § 26. -/
def fassung26 : Datum := ⟨2010, 8, 1⟩
/-- Beginn der gelesenen Fassung des § 27. -/
def fassung27 : Datum := ⟨2007, 1, 1⟩

/-! ## § 13 Abs 4 bis 7: weitere Ausschlussgründe -/

/-- Die Eingaben zu § 13 Abs 4. -/
structure Insolvenz13 where
  /-- Das Insolvenzverfahren wurde eröffnet. -/
  eroeffnet : Bool
  /-- Die Einsichtsfrist der Insolvenzdatei läuft noch. -/
  einsichtLaeuft : Bool
  sanierungsplanBestaetigtUndErfuellt : Bool
  zahlungsplanBestaetigtUndErfuellt : Bool
  restschuldbefreiungUnwiderrufen : Bool
  deriving DecidableEq, Repr

/-- **§ 13 Abs 4:** Ein Rechtsträger ist von Vermittlungsgewerben ausgeschlossen, wenn das Verfahren eröffnet ist und die Einsicht noch läuft, außer der Plan ist erfüllt oder die Restschuldbefreiung bleibt.
    * @key 10007517/p13/abs4/satz1
    * @key 10007517/p13/abs4/satz3 -/
def vermittlungsAusschluss13 (tag : Datum) (i : Insolvenz13) : Option Umfang13 :=
  seit fassung13 tag (
    if i.eroeffnet && i.einsichtLaeuft && !i.sanierungsplanBestaetigtUndErfuellt && !i.zahlungsplanBestaetigtUndErfuellt && !i.restschuldbefreiungUnwiderrufen
    then .versicherungsUndKreditvermittlung else .nichtAusDiesemAbsatz)

/-- **§ 13 Abs 5:** Natürliche Person mit maßgebendem Einfluss auf einen ausgeschlossenen Rechtsträger.
    * @key 10007517/p13/abs5/satz1
    * @key 10007517/p13/abs5/satz2 -/
def einflussAusschluss13 (tag : Datum) (massgebenderEinflussZustehtOderZugestanden rechtstraegerNachAbs3 rechtstraegerNachAbs4 : Bool) : Option Umfang13 :=
  seit fassung13 tag (
    if !massgebenderEinflussZustehtOderZugestanden then .nichtAusDiesemAbsatz
    else if rechtstraegerNachAbs3 then .jedesGewerbe
    else if rechtstraegerNachAbs4 then .nurVersicherungsvermittlung
    else .nichtAusDiesemAbsatz)

/-- **§ 13 Abs 6:** Nach Verlustigerklärung oder Entziehung (§ 87 Abs 1 Z 3 oder 4, auch Maßnahmen nach § 91) ausgeschlossen, wenn die Ausübung den Zweck vereiteln könnte.
    * @key 10007517/p13/abs6/satz1
    * @key 10007517/p13/abs6/satz2 -/
def zweckAusschluss13 (tag : Datum) (verlustigErklaertOderEntzogenOderP91 : Bool) (zweckVereitelbar : Wertung) : Option Wertung :=
  seit fassung13 tag (Wertung.und (Wertung.ofBool verlustigErklaertOderEntzogenOderP91) zweckVereitelbar)

/-- **§ 13 Abs 7:** Ein Rechtsträger ist ausgeschlossen, wenn eine Person mit maßgebendem Einfluss nach Abs 1 bis 3, 5 oder 6 ausgeschlossen ist.
    * @key 10007517/p13/abs7/satz1
    * @key 10007517/p13/abs7/satz2 -/
def rechtstraegerAusschluss13 (tag : Datum) (personNachAbs1bis3Abs5Oder6 personNachAbs4 : Bool) : Option Umfang13 :=
  seit fassung13 tag (
    if personNachAbs1bis3Abs5Oder6 then .jedesGewerbe
    else if personNachAbs4 then .nurVersicherungsvermittlung
    else .nichtAusDiesemAbsatz)

/-! ## § 13 Abs 1 Satz 2 und Abs 8 -/

/-- **§ 13 Abs 1 Satz 2:** Wer nach den §§ 28 bis 31a SMG verurteilt ist und dessen Verurteilung nicht getilgt ist, ist vom Gastgewerbe ausgeschlossen; eine ausländische Tat zählt, wenn sie vergleichbar ist.
    * @key 10007517/p13/abs1/s1/satz1
    * @key 10007517/p13/abs1/s1/satz5 -/
def gastgewerbeAusschluss13 (tag : Datum) (verurteiltNachP28bis31aSMG getilgt : Bool) (ausland : Option Wertung) : Option Sperre13 :=
  seit fassung13 tag ⟨.verurteilung, if verurteiltNachP28bis31aSMG && !getilgt then .gastgewerbe else .nichtAusDiesemAbsatz, vergleichbar13 ausland⟩

/-- **§ 13 Abs 8 Satz 1 und 2:** Fünf Jahre ab Rechtskraft der Entziehung nach § 87 Abs 1 Z 3a oder des Feststellungsbescheides nach § 344a Abs 1 oder 3 ausgeschlossen ist, wen die Entziehung oder
    der Bescheid betrifft, und jede Person, der beim Eintritt der Wirksamkeit ein maßgebender Einfluss auf den ausgeschlossenen Rechtsträger (keine natürliche Person) zugestanden ist.
    **Lesart:** Die fünf Jahre sind ein Zeitablauf, an dem keine Handlung hängt; der Tag mit gleicher Zahl zählt noch, ohne Verschiebung auf einen Werktag.
    * @key 10007517/p13/abs8/satz1
    * @key 10007517/p13/abs8/satz2 -/
def sperreAbs8 (tag rechtskraft : Datum) (selbstBetroffen massgebenderEinflussBeiWirksamkeit : Bool) : Option Sperre13 :=
  seit fassung13 tag ⟨.sperreAbs8,
    if (selbstBetroffen || massgebenderEinflussBeiWirksamkeit) && Datum.le rechtskraft tag && Datum.le tag (Datum.plusJahre rechtskraft 5) then .jedesGewerbe
    else .nichtAusDiesemAbsatz, .ja⟩

/-! ## §§ 26 und 27: Nachsicht -/

/-- Die feststehenden Gründe aus der Eingabe von `Gewerbe`: Verurteilung (Tage und Tilgung wie dort), Finanzstrafe, Insolvenz mangels Vermögens und die weiteren Ausschlüsse. Gründe mit offener Vergleichbarkeit
    stehen nicht darin; wer die Nachsicht beantragt, führt sie bei Bedarf selbst an.
    * @key 10007517/p13/abs1/satz1
    * @key 10007517/p13/abs1/z1/satz1
    * @key 10007517/p13/abs1/z1/lita
    * @key 10007517/p13/abs1/z1/litb
    * @key 10007517/p13/abs1/z2
    * @key 10007517/p13/abs1/s1/satz2
    * @key 10007517/p13/abs1/s1/satz3
    * @key 10007517/p13/abs1/s1/satz4
    * @key 10007517/p13/abs2/satz1
    * @key 10007517/p13/abs3/satz1
    * @key 10007517/p13/abs3/z1
    * @key 10007517/p13/abs3/z2
    * @key 10007517/p13/abs2/satz2
    * @key 10007517/p13/abs3/s1
    * @key 10007517/p13/abs4/satz2 -/
def gruendeAus (a : Ausschluss) : List Grund13 :=
  (if a.verurteilungen.any schliesstAus then [Grund13.verurteilung] else []) ++
  (if a.finanzvergehen.any finanzAusschluss then [.finanzstrafe] else []) ++
  (if a.insolvenzMangelsVermoegenUndEinsichtLaeuft then [.insolvenzRechtstraeger] else []) ++
  (a.weitere.filter fun s => decide (s.steht = .ja ∧ s.umfang ≠ .nichtAusDiesemAbsatz)).map (·.grund)

/-- Das Ergebnis eines Nachsichtsantrags. -/
inductive Nachsicht where
  | zuErteilen
  /-- Die Behörde darf nicht erteilen (§ 26 Abs 4, § 13 Abs 8). -/
  | nichtZuErteilen
  /-- Die Voraussetzung fehlt: die Bestimmung gibt keinen Anspruch. -/
  | keinAnspruch
  | offen
  /-- Kein Antrag. -/
  | keinAntrag
  /-- Die Bestimmung regelt diese Gründe nicht. -/
  | nichtGeregelt
  deriving DecidableEq, Repr

private def ausWertung : Wertung → Nachsicht
  | .ja => .zuErteilen
  | .nein => .keinAnspruch
  | .offen => .offen

/-- Ob § 26 Abs 1 bis 3 den Grund erfaßt. -/
def p26Erfasst : Grund13 → Bool
  | .verurteilung | .finanzstrafe | .insolvenzRechtstraeger | .insolvenzVermittlung | .massgebenderEinfluss => true
  | .entziehung | .sperreAbs8 => false

/-- Der Antrag nach § 26. -/
structure Antrag26 where
  antragGestellt : Bool
  /-- Die vorliegenden Ausschlussgründe. -/
  vorhanden : List Grund13
  /-- Die Gründe, für die Nachsicht beantragt wird. -/
  beantragt : List Grund13
  /-- Die Prognose je Grund: für Abs 1 nicht zu befürchten, für Abs 2 und 3 die Zahlungspflichten werden erfüllt. -/
  prognose : Grund13 → Wertung

/-- **§ 26:** Nach Antrag ist zu erteilen, wenn die Prognose für jeden beantragten Grund günstig ist (Abs 1 bis 3), aber nicht, wenn andere Ausschlussgründe vorliegen (Abs 4). Zur Sperre nach § 13 Abs 8 gibt es keine Nachsicht.
    * @key 10007517/p26/abs1
    * @key 10007517/p26/abs2
    * @key 10007517/p26/abs3
    * @key 10007517/p26/abs4
    * @key 10007517/p13/abs8/satz3 -/
def nachsicht26 (tag : Datum) (a : Antrag26) : Option Nachsicht :=
  seit fassung26 tag (
    if !a.antragGestellt then .keinAntrag
    else if a.beantragt.contains .sperreAbs8 then
      (if decide (fassung13.le tag) then .nichtZuErteilen else .nichtGeregelt)
    else if a.beantragt.isEmpty || !a.beantragt.all p26Erfasst then .nichtGeregelt
    else if a.vorhanden.any (fun g => !a.beantragt.contains g) then .nichtZuErteilen
    else ausWertung (a.beantragt.foldl (fun w g => Wertung.und w (a.prognose g)) .ja))

/-- **§ 27:** Nachsicht vom Ausschluss nach § 13 Abs 6, wenn sich die Personen (bei Gesellschaften jene nach Abs 7) später durch längere Zeit einwandfrei verhalten haben.
    * @key 10007517/p27/t1 -/
def nachsicht27 (tag : Datum) (antragGestellt : Bool) (laengereZeitEinwandfrei : Wertung) : Option Nachsicht :=
  seit fassung27 tag (if !antragGestellt then .keinAntrag else ausWertung laengereZeitEinwandfrei)

/-! ## Sätze -/

private def heute : Datum := ⟨2026, 12, 25⟩

private def antrag (vorhanden beantragt : List Grund13) (w : Wertung) : Antrag26 := ⟨true, vorhanden, beantragt, fun _ => w⟩

/-- **§§ 26, 27:** Ohne Antrag keine Nachsicht. -/
theorem ohne_antrag_nichts :
    nachsicht26 heute { antrag [.verurteilung] [.verurteilung] .ja with antragGestellt := false } = some .keinAntrag ∧
    nachsicht27 heute false .ja = some .keinAntrag ∧ nachsicht27 heute true .ja = some .zuErteilen ∧
    nachsicht27 heute true .nein = some .keinAnspruch ∧ nachsicht27 heute true .offen = some .offen ∧ nachsicht27 ⟨2006, 12, 31⟩ true .ja = none := by decide

/-- **§ 26 Abs 4:** Ein weiterer Grund sperrt, auch wenn die Prognose günstig ist; wird er mitbeantragt, sperrt er nicht. -/
theorem anderer_grund_sperrt :
    nachsicht26 heute (antrag [.verurteilung, .finanzstrafe] [.verurteilung] .ja) = some .nichtZuErteilen ∧
    nachsicht26 heute (antrag [.verurteilung, .finanzstrafe] [.verurteilung, .finanzstrafe] .ja) = some .zuErteilen ∧
    nachsicht26 heute (antrag [.verurteilung] [.verurteilung] .nein) = some .keinAnspruch ∧
    nachsicht26 heute (antrag [.insolvenzRechtstraeger] [.insolvenzRechtstraeger] .offen) = some .offen ∧
    nachsicht26 heute (antrag [.entziehung] [.entziehung] .ja) = some .nichtGeregelt ∧
    nachsicht26 heute (antrag [.verurteilung] [] .ja) = some .nichtGeregelt := by decide

/-- **§ 13 Abs 8:** Keine Nachsicht; vor dem 23. Juli 2024 regelt das Modul den Fall nicht. -/
theorem keine_nachsicht_abs8 :
    nachsicht26 heute (antrag [.sperreAbs8] [.sperreAbs8] .ja) = some .nichtZuErteilen ∧
    nachsicht26 ⟨2024, 7, 23⟩ (antrag [.sperreAbs8] [.sperreAbs8] .ja) = some .nichtZuErteilen ∧
    nachsicht26 ⟨2024, 7, 22⟩ (antrag [.sperreAbs8] [.sperreAbs8] .ja) = some .nichtGeregelt := by decide

private def insolvenz : Insolvenz13 :=
  { eroeffnet := true, einsichtLaeuft := true, sanierungsplanBestaetigtUndErfuellt := false, zahlungsplanBestaetigtUndErfuellt := false,
    restschuldbefreiungUnwiderrufen := false }

/-- **§ 13 Abs 4 bis 7:** Umfang des Ausschlusses je nach Grund. -/
theorem einfluss_umfang :
    einflussAusschluss13 heute true true false = some .jedesGewerbe ∧ einflussAusschluss13 heute true false true = some .nurVersicherungsvermittlung ∧
    einflussAusschluss13 heute true true true = some .jedesGewerbe ∧ einflussAusschluss13 heute false true true = some .nichtAusDiesemAbsatz ∧
    einflussAusschluss13 heute true false false = some .nichtAusDiesemAbsatz ∧
    rechtstraegerAusschluss13 heute true false = some .jedesGewerbe ∧ rechtstraegerAusschluss13 heute false true = some .nurVersicherungsvermittlung ∧
    rechtstraegerAusschluss13 heute false false = some .nichtAusDiesemAbsatz ∧
    vermittlungsAusschluss13 heute insolvenz = some .versicherungsUndKreditvermittlung ∧
    vermittlungsAusschluss13 heute { insolvenz with einsichtLaeuft := false } = some .nichtAusDiesemAbsatz ∧
    vermittlungsAusschluss13 heute { insolvenz with eroeffnet := false } = some .nichtAusDiesemAbsatz ∧
    vermittlungsAusschluss13 heute { insolvenz with sanierungsplanBestaetigtUndErfuellt := true } = some .nichtAusDiesemAbsatz ∧
    vermittlungsAusschluss13 heute { insolvenz with zahlungsplanBestaetigtUndErfuellt := true } = some .nichtAusDiesemAbsatz ∧
    vermittlungsAusschluss13 heute { insolvenz with restschuldbefreiungUnwiderrufen := true } = some .nichtAusDiesemAbsatz ∧
    zweckAusschluss13 heute true .ja = some .ja ∧ zweckAusschluss13 heute true .offen = some .offen ∧ zweckAusschluss13 heute false .ja = some .nein := by decide

/-- **§ 13 Abs 1 Satz 2:** Nur das Gastgewerbe ist gesperrt; getilgt oder nicht verurteilt sperrt nichts, eine ausländische Tat mit offener Vergleichbarkeit bleibt offen. -/
theorem gastgewerbe_suchtmittel :
    (gastgewerbeAusschluss13 heute true false none).map (fun s => Gewerbe.ausuebung (.reglementiertesGewerbe 26) { weitere := [s] } true true) = some .ausgeschlossen ∧
    (gastgewerbeAusschluss13 heute true false none).map (fun s => Gewerbe.ausuebung .freiesGewerbe { weitere := [s] } true true) = some .anmeldungBefaehigungUndKeinAusschluss ∧
    (gastgewerbeAusschluss13 heute true false (some .offen)).map (fun s => Gewerbe.ausuebung (.reglementiertesGewerbe 26) { weitere := [s] } true true) = some .ausschlussOffen ∧
    (gastgewerbeAusschluss13 heute true false (some .nein)).map (fun s => Gewerbe.ausuebung (.reglementiertesGewerbe 26) { weitere := [s] } true true) = some .anmeldungBefaehigungUndKeinAusschluss ∧
    (gastgewerbeAusschluss13 heute true true none).map (·.umfang) = some .nichtAusDiesemAbsatz ∧
    (gastgewerbeAusschluss13 heute false false none).map (·.umfang) = some .nichtAusDiesemAbsatz := by decide

/-- **§ 13 Abs 8:** Vom Tag der Rechtskraft bis zum Tag mit gleicher Zahl fünf Jahre danach; auch wer beim Wirksamwerden maßgebenden Einfluss hatte. -/
theorem sperre_fuenf_jahre :
    (sperreAbs8 ⟨2025, 3, 10⟩ ⟨2025, 3, 10⟩ true false).map (·.umfang) = some .jedesGewerbe ∧
    (sperreAbs8 ⟨2025, 3, 9⟩ ⟨2025, 3, 10⟩ true false).map (·.umfang) = some .nichtAusDiesemAbsatz ∧
    (sperreAbs8 ⟨2030, 3, 10⟩ ⟨2025, 3, 10⟩ true false).map (·.umfang) = some .jedesGewerbe ∧
    (sperreAbs8 ⟨2030, 3, 11⟩ ⟨2025, 3, 10⟩ true false).map (·.umfang) = some .nichtAusDiesemAbsatz ∧
    (sperreAbs8 ⟨2026, 1, 1⟩ ⟨2025, 3, 10⟩ false true).map (·.umfang) = some .jedesGewerbe ∧
    (sperreAbs8 ⟨2026, 1, 1⟩ ⟨2025, 3, 10⟩ false false).map (·.umfang) = some .nichtAusDiesemAbsatz ∧
    (sperreAbs8 ⟨2026, 1, 1⟩ ⟨2025, 3, 10⟩ true false).map (fun s => Gewerbe.ausuebung .freiesGewerbe { weitere := [s] } true true) = some .ausgeschlossen := by decide

/-- **§ 13 Abs 4 bis 7:** Mit dem Ergebnis dieser Absätze darf nicht ausgeübt werden; ohne Angabe, ob das Gewerbe vermittelt, bleibt es offen, ein Gewerbe ohne Vermittlung ist nicht gesperrt. -/
theorem weitere_sperren_binden :
    let v : Sperre13 := ⟨.insolvenzVermittlung, .versicherungsUndKreditvermittlung, .ja⟩
    let n : Sperre13 := ⟨.massgebenderEinfluss, .nurVersicherungsvermittlung, .ja⟩
    Gewerbe.ausuebung .freiesGewerbe { weitere := [v], vermittlungInhalt := some .kredit } true true = .ausgeschlossen ∧
    Gewerbe.ausuebung .freiesGewerbe { weitere := [v], vermittlungInhalt := some .keine } true true = .anmeldungBefaehigungUndKeinAusschluss ∧
    Gewerbe.ausuebung .freiesGewerbe { weitere := [v] } true true = .ausschlussOffen ∧
    Gewerbe.ausuebung .freiesGewerbe { weitere := [n], vermittlungInhalt := some .versicherung } true true = .ausgeschlossen ∧
    Gewerbe.ausuebung .freiesGewerbe { weitere := [n], vermittlungInhalt := some .kredit } true true = .anmeldungBefaehigungUndKeinAusschluss ∧
    Gewerbe.ausuebung .freiesGewerbe { weitere := [n], vermittlungInhalt := some .beides } true true = .ausgeschlossen ∧
    Gewerbe.ausuebung .freiesGewerbe { weitere := [⟨.entziehung, .jedesGewerbe, .offen⟩] } true true = .ausschlussOffen ∧
    Gewerbe.ausuebung .freiesGewerbe { weitere := [⟨.entziehung, .jedesGewerbe, .ja⟩] } true true = .ausgeschlossen ∧
    Gewerbe.ausuebung .freiesGewerbe { verurteilungen := [{ listendelikt := true, ausland := some .offen }] } true true = .ausschlussOffen ∧
    Gewerbe.ausuebung .freiesGewerbe { verurteilungen := [{ listendelikt := true, ausland := some .nein }] } true true = .anmeldungBefaehigungUndKeinAusschluss ∧
    Gewerbe.ausuebung .freiesGewerbe { verurteilungen := [{ listendelikt := true, ausland := some .ja }] } true true = .ausgeschlossen ∧
    Gewerbe.ausuebung .freiesGewerbe { finanzvergehen := [{ geldstrafeCent := 100000, jahreSeitBestrafung := 1, ausland := some .offen }] } true true = .ausschlussOffen ∧
    Gewerbe.ausuebung .freiesGewerbe { finanzvergehen := [{ geldstrafeCent := 100000, jahreSeitBestrafung := 1, ausland := some .ja }] } true true = .ausgeschlossen ∧
    gruendeAus { weitere := [v, ⟨.entziehung, .jedesGewerbe, .offen⟩, ⟨.verurteilung, .nichtAusDiesemAbsatz, .ja⟩] } = [.insolvenzVermittlung] := by decide

/-- **§ 13 Abs 1 bis 3:** Die Gründe kommen aus der Eingabe von `Gewerbe`. -/
theorem gruende_aus_eingabe :
    gruendeAus {} = [] ∧ gruendeAus { insolvenzMangelsVermoegenUndEinsichtLaeuft := true } = [.insolvenzRechtstraeger] ∧
    gruendeAus { finanzvergehen := [{ geldstrafeCent := 100000, jahreSeitBestrafung := 1 }] } = [.finanzstrafe] ∧
    gruendeAus { verurteilungen := [{ listendelikt := true }] } = [.verurteilung] := by decide

/-- Jede Funktion antwortet erst ab dem Beginn der gelesenen Fassung: beide Grenztage. -/
theorem stichtage_nachsicht26 :
    (((vermittlungsAusschluss13 ⟨2024, 7, 22⟩ insolvenz).isNone && (vermittlungsAusschluss13 ⟨2024, 7, 23⟩ insolvenz).isSome) &&
    ((einflussAusschluss13 ⟨2024, 7, 22⟩ true true true).isNone && (einflussAusschluss13 ⟨2024, 7, 23⟩ true true true).isSome) &&
    ((zweckAusschluss13 ⟨2024, 7, 22⟩ true .ja).isNone && (zweckAusschluss13 ⟨2024, 7, 23⟩ true .ja).isSome) &&
    ((rechtstraegerAusschluss13 ⟨2024, 7, 22⟩ true true).isNone && (rechtstraegerAusschluss13 ⟨2024, 7, 23⟩ true true).isSome) &&
    ((nachsicht26 ⟨2010, 7, 31⟩ (antrag [.verurteilung] [.verurteilung] .ja)).isNone && (nachsicht26 ⟨2010, 8, 1⟩ (antrag [.verurteilung] [.verurteilung] .ja)).isSome) &&
    ((nachsicht27 ⟨2006, 12, 31⟩ true .ja).isNone && (nachsicht27 ⟨2007, 1, 1⟩ true .ja).isSome) &&
    ((gastgewerbeAusschluss13 ⟨2024, 7, 22⟩ true false none).isNone && (gastgewerbeAusschluss13 ⟨2024, 7, 23⟩ true false none).isSome) &&
    ((sperreAbs8 ⟨2024, 7, 22⟩ ⟨2024, 1, 1⟩ true false).isNone && (sperreAbs8 ⟨2024, 7, 23⟩ ⟨2024, 1, 1⟩ true false).isSome)) = true := by decide

end AustrianLawLean.GewO.Nachsicht26
