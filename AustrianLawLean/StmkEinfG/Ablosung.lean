import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Einforstung.Gemeinsam

/-!
# Steiermark, Einforstungs-Landesgesetz 1983: Brennholz, Vorausbezug, Preis, Gegenleistung, Geldausgleich, Zustimmung, Ablösung in Geld (§§ 7, 11, 16, 22, 27, 30, 34, 37)

Steiermärkisches Einforstungs-Landesgesetz 1983 (Gesetzesnummer `20000917`), Wortlaut aus dem RIS, in Kraft am 30. Dezember 2026.

Fassungen (Dokumentnummern aus dem RIS-Text): § 7 `LST40013593` (seit 22. Jänner 1983), § 11 `LST40013597` (seit 28. August 2008),
§ 16 `LST40013601` (seit 22. Jänner 1983), § 22 `LST40013607` (seit 28. August 2008), § 27 `LST40013614` (seit 1. September 2007),
§ 30 `LST40013617` (seit 1. September 2007), § 34 `LST40013621` (seit 22. Jänner 1983), § 37 `LST40013623` (seit 22. Jänner 1983).

Wortlaut (Auszug, wörtlich aus dem RIS):

* § 7 Abs 1 Satz 1: „Kann die urkundenmäßig gebührende Menge an Brennholz … nicht gedeckt werden, so ist der Verpflichtete gehalten, auch
  höherwertiges Holz als Brennholz anzuweisen.“ Satz 2: „Sofern aus der Regulierungsurkunde nicht anderes hervorgeht, ist 1.7 Raummeter
  Brennholz einem Festmeter Nutzholz von 18 cm Zopfstärke aufwärts gleichzuhalten.“ Satz 3: „Eine solche Umrechnung ist jedoch unzulässig,
  wenn die Regulierungsurkunde ausdrücklich bestimmt, daß bei Fehlen der für Brennholzzwecke zu verwendenden Sortimente höherwertiges Holz
  abzugeben ist.“ Satz 4: „In diesem Fall erfolgt die Umrechnung von einem Festmeter Brennholz gleich einem Festmeter Nutzholz.“
* § 11 Abs 1 Satz 1: „Wird die Bedachung eines nutzungsberechtigten Objektes ganz oder teilweise feuersicher ausgeführt, so kann
  von der Agrarbehörde ein Vorausbezug an Dachholzgebühr … bis zu 20 Jahren bewilligt werden.“
* § 11 Abs 2 Satz 1: „Vorausbezüge an Holz- und Streugebühren können einem neuen Eigentümer der berechtigten Liegenschaft nur dann
  entgegengehalten werden, wenn sie nicht über den in der Regulierungsurkunde vorgesehenen Vorausbezugszeitraum hinaus geleistet
  wurden oder im Grundbuche bei der berechtigten Liegenschaft ersichtlich gemacht sind.“
* § 16 Satz 3: „Ein solcher Antrag kann jedoch, falls nicht eine Wertänderung um mehr als 15 % erfolgt ist, nur jeweils nach Ablauf
  von zehn Jahren gestellt werden.“
* § 22 Abs 2 Satz 1: „… dass ein Kreuzer österreichischer Währung zwei Cent gleichzustellen ist.“
* § 27 Abs 3 Satz 2: „Das Ablösungsgrundstück ist so auszuwählen, daß die allenfalls erforderliche Geldausgleichung ein Zehntel des
  Wertes des abgelösten Nutzungsrechtes nicht übersteigt, es sei denn, daß die Berechtigten einer höheren Geldausgleichung zustimmen.“
* § 30 Abs 4 Satz 1: „Die Zustimmung des Berechtigten zur Ablösung ist erforderlich, wenn die in Geld zu entschädigende Differenz den
  halben Wert des Nutzungsrechtes übersteigt.“ Satz 2: „Übersteigt der Wert der abzutretenden Grundflächen das Zweifache des Wertes
  der abzulösenden Nutzungsrechte, so ist eine Ablösung nur mit Zustimmung des Verpflichteten möglich.“
* § 34 Satz 1: „Die Ablösung der Nutzungsrechte in Geld ist nur dann zulässig, wenn und insoweit“, danach die Ziffern 1 bis 3 ohne
  ein Wort „oder“ vor Ziffer 3.
* § 37: „… nach dem im § 35 Abs. 2 angeführten Zinsfuße zu kapitalisieren ist.“ und davor „unter Berücksichtigung der Geldentwertung
  seit dem Jahre 1914“.

## Geltungsbeginn

Das Modell antwortet nur für Stichtage ab dem Beginn der modellierten Fassung: § 7 ab 22. Jänner 1983, § 11 und § 22 ab
28. August 2008, § 27 und § 30 ab 1. September 2007, § 16, § 34 und § 37 ab 22. Jänner 1983. Für frühere Stichtage antwortet es
`none` (Brennholz: `offen`). Die älteren Fassungen sind nicht verglichen; die Fassungsdaten stammen aus der Zuordnung der Dokumentnummern
im RIS-Verzeichnis und sind nicht aus den älteren Texten geprüft.

## Rechtsprechung

Gesucht am 30. Dezember 2026 (RIS, nach dem Gesetz). Die gelesenen Treffer:

* VwGH Ra 2015/07/0034 (29. Juli 2015, ECLI:AT:VWGH:2015:RA2015070034.L13), Ra 2020/07/0106 (9. März 2023,
  ECLI:AT:VWGH:2023:RA2020070106.L02) und Ro 2018/07/0046 (27. Juni 2019, ECLI:AT:VWGH:2019:RO2018070046.J01):
  Einforstungsrechte dienen der ordentlichen Bewirtschaftung. Ra 2015/07/0034 führt dabei den Wegfall der Erforderlichkeit und
  den dauernden Ersatz als zwei Fälle einer Ablösung an (»oder«); das stützt die Lesart zu § 34.
* VwGH Ra 2022/07/0004 (6. Februar 2023, ECLI:AT:VWGH:2023:RA2022070004.L01): zur Reihenfolge widerstreitender Ablöse- und
  Übertragungsanträge; über die modellierten Sätze entscheidet er nicht.
* VwGH Ra 2019/07/0065 (19. Mai 2022, ECLI:AT:VWGH:2022:RA2019070065.L10) zu § 30: die Bewertung nach dem Ertragswert; die
  Zustimmungsschwellen des Abs 4 sind darin nicht entschieden.

Nicht gelesen sind die übrigen Treffer, darunter Rechtssätze zu § 34 (Ra 2025/07/0012, Ro 2018/07/0046, Ra 2019/07/0065,
Ra 2017/07/0140) und Treffer zu §§ 7, 11, 16, 22, 27 und 37. Die Lesarten unten sind deshalb Lesarten.

## Annahmen

* Brennholz (§ 7 Abs 1): Die Festmeter sind Nutzholz ab 18 cm Zopfstärke (Eingabe). Die Voraussetzung „nicht gedeckt werden kann“ (Satz 1)
  ist eine Eingabe, das Modell prüft sie nicht. „Sofern aus der Regulierungsurkunde nicht anderes hervorgeht“ (Satz 2) ist eine
  Eingabe `urkundeAbweichend`: dann gibt das Modell `offen` statt 1,7 Raummeter.
* Brennholz, Satz 3 und 4: Die ausdrückliche Klausel der Urkunde geht der Eingabe `urkundeAbweichend` vor; dann gilt 1 zu 1 in
  Festmetern (Wortlaut des Satzes 4).
* § 11 Abs 1 Satz 1: „feuersicher“ ist eine Tatsache (Wertung), die Bewilligung ist eine Ermessensentscheidung der Behörde; die 20 Jahre
  sind die obere Grenze des Satzes, nicht ein fester Wert. Ohne feuersichere Bedachung sagt Satz 1 nichts; ob Satz 2 (ähnliche Fälle,
  Hartbauweise) greift, sagt der Text nicht: das Ergebnis ist dann `offen`.
* § 11 Abs 2: Der Vorausbezugszeitraum der Urkunde und die Ersichtlichmachung sind Wertungen (Eingaben).
* § 16: Die Wertänderung in Zehntelprozent und die Zeit in Monaten sind Eingaben. Die Zählung (vollendete Monate) und der Bezugspunkt der
  zehn Jahre (letzter Antrag oder Festsetzung des Preises) sind Annahmen; der Text nennt den Bezugspunkt nicht.
* § 22 Abs 2 und § 37: Der Zinsfuß ist eine Eingabe in Zehntelprozent (§ 35 Abs 2 nennt keine Zahl). Die Geldentwertung seit 1914 (§ 37) ist im
  Modell nicht gerechnet; ob der Kreuzer mit zwei Cent (§ 22 Abs 2) sie abdeckt, sagt der Text nicht (Lesart).
* § 27 Abs 3: Der Wert des abgelösten Rechtes und der Ausgleich sind Eingaben; „nicht übersteigt“ ist strikt.
* § 34: Die Lesart ist die der Parallelfassung von Salzburg § 32 Abs 1 („oder“ zwischen den drei Gründen). Der steirische Text hat kein
  „oder“; das Modell übernimmt die Lesart. Der gelesene Rechtssatz Ra 2015/07/0034 spricht für sie (siehe Rechtsprechung); aus dem
  Wortlaut der Steiermark allein ist sie nicht belegt.

## Befunde

* **Brennholz: 1,7 Raummeter, sonst 1 zu 1.** Ein Festmeter Nutzholz sind 1,7 Raummeter Brennholz; schließt die Urkunde die
  Umrechnung ausdrücklich aus, gilt Festmeter gleich Festmeter (`brennholzStmk`).
* **Vorausbezug über den Urkundszeitraum hinaus** kann einem neuen Eigentümer nur entgegengehalten werden, wenn er im
  Grundbuch ersichtlich gemacht ist. Eine feste Frist von zehn Jahren wie in Salzburg kennt dieser Absatz nicht
  (`vorausbezugEntgegenhaltbarStmk`).
* **Dachholz bis 20 Jahre**: über diesen Zeitraum hinaus gibt Satz 1 bei feuersicherer Bedachung keine Bewilligung (`dachholzVorausbezug`,
  `dachholz_ueber_zwanzig_nein`).
* **Preis: nach zehn Jahren, außer die Wertänderung ist größer als 15 %.** Der Grenzfall (genau 15 %) ist keine Ausnahme (`preisAntragStmk`).
* **Gegenleistung: ein Kreuzer gilt als zwei Cent**, und das Kapital ohne die Geldentwertung seit 1914 ist bei vier Prozent das
  25-fache des Jahresbetrags
  (`gegenleistungKapitalOhneEntwertungStmk`, `gegenleistung_ohne_entwertung_vier_prozent_stmk`).
* **Zustimmungsschwellen** (halber Wert des Berechtigten, Zweifaches beim Verpflichteten) sind dieselben wie in Salzburg; dazu kommt die
  Geldausgleichs-Schwelle eines Zehntels in § 27 Abs 3 (`geldausgleichZustimmung`).
* **Ablösung in Geld ist nie „ja“** (`abloesungInGeldStmk_nie_ja`, wie in Salzburg).

## Nicht modelliert

* § 1 bis § 6, § 8, § 9, § 10, § 12 bis § 15, § 17 bis § 21, § 23 bis § 26, § 28, § 29, § 31 bis § 33, § 35, § 36, § 38 bis § 67b:
  Gruppen, Bringung, Verpflockung, Holzbezüge, Gebühren, Verfahren, Behörden und Übergangsbestimmungen. Ein Teil dieser Bestimmungen hat
  eigene Zahlen (zum Beispiel § 3 Abs 2 mit 50 Jahren, § 4 Abs 2 mit 2 000 m², § 6 Abs 4 mit 30 Jahren, § 13 Abs 1 mit einem Drittel,
  § 17 mit zehn und 20 Jahren); sie sind nicht modelliert und nicht geprüft.
* § 7 Abs 2 (Sortimente zwischen den Parteien) und § 8 Abs 3 (Abrechnung innerhalb von 14 Tagen nach dem Abmaß): Fristen und Vereinbarungen
  ohne Fristende; nicht gerechnet.
* § 11 Abs 1 Satz 2 bis 4 (ähnliche Fälle, Veräußerung, Brennholz bis drei Jahre) und Abs 1a (Schadholz): Eingaben ohne Zahl.
  Abs 1a (Schadholz, Vorausbezüge aus dem Schadholz) und Abs 3 (Abzug bei Unzulänglichkeit): Eingaben und Wertung.
* § 16 Satz 1 und 2 (Anpassung des Preises, Antrag): Wertung ohne Maßstab in Zahlen.
* § 22 Abs 2 Satz 2 (Ablösung der Gegenleistung auf Antrag) und Abs 1 und 3: keine Zahl.
* § 27 Abs 1, 2 und 4 (Auswahl des Grundstücks): Wertung.
* § 30 Abs 1 bis 3 (Wert der Grundflächen, Bewertung, Einlösung): Eingaben ohne Zahl. § 30 Abs 4 Satz 3 (Geldentschädigung an den
  Verpflichteten): Zahlung.
* § 34 („insoweit“, teilweise Ablösung): nicht modelliert.
* § 37 (Zahlung der Gegenleistung in Geld, Naturalleistung): nur die Kapitalisierung ist modelliert, nicht die Geldentwertung.
* § 45 und § 46 (Elementarholz): Meldefrist von vier Wochen und Erlöschen zum Ende des folgenden Kalenderjahres. Fristen, die hier nicht
  gerechnet werden.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 7, 11, 16, 22, 27, 30, 34 und 37 Steiermärkisches Einforstungs-Landesgesetz 1983: Brennholz, Vorausbezug, Preis, Gegenleistung, Geldausgleich, Zustimmung, Ablösung in Geld | `gegenleistung_ohne_entwertung_vier_prozent_stmk`, `abloesungInGeldStmk_nie_ja`

namespace AustrianLawLean.StmkEinfG.Ablosung

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Einforstung (Zustimmung)

/-- § 7 Abs 1 gilt seit 22. Jänner 1983 (keine spätere Fassung in der Auswertung). -/
def modellBeginnBrennholz : Datum := ⟨1983, 1, 22⟩

/-- Beginn der geprüften Fassung von § 11 (28. August 2008); die älteren Fassungen sind nicht verglichen. -/
def modellBeginnVorausbezug : Datum := ⟨2008, 8, 28⟩

/-- § 16 gilt seit 22. Jänner 1983. -/
def modellBeginnPreis : Datum := ⟨1983, 1, 22⟩

/-- § 22 Abs 2 gilt seit 28. August 2008. -/
def modellBeginnGegenleistung : Datum := ⟨2008, 8, 28⟩

/-- § 27 Abs 3 gilt seit 1. September 2007. -/
def modellBeginnGeldausgleich : Datum := ⟨2007, 9, 1⟩

/-- § 30 Abs 4 gilt seit 1. September 2007. -/
def modellBeginnAblosung : Datum := ⟨2007, 9, 1⟩

/-- § 34 gilt seit 22. Jänner 1983. -/
def modellBeginnZulaessigkeit : Datum := ⟨1983, 1, 22⟩

/-- § 37 gilt seit 22. Jänner 1983. -/
def modellBeginnKapital : Datum := ⟨1983, 1, 22⟩

/-- Das Ergebnis der Brennholzumrechnung: Raummeter in Hundertsteln, Festmeter zu Festmeter oder `offen`. -/
inductive Brennholzumrechnung where
  | raummeter (hundertstel : Nat)
  | festmeterGleich (festmeter : Nat)
  | offen
  deriving DecidableEq, Repr

/-- Der Schlüssel 1,7 Raummeter je Festmeter, in Hundertsteln: 170. @key p7@LST40013593/abs1/satz2 -/
def schluesselStmk : Nat := 170

/-- § 7 Abs 1 Satz 2 bis 4: Umrechnung von `festmeter` Festmetern Nutzholz (18 cm Zopfstärke aufwärts) in Raummeter Brennholz (Satz 2,
Schlüssel 1,7). Ist die Umrechnung ausdrücklich ausgeschlossen (Satz 3, Eingabe `ausdruecklich`), gilt 1 Festmeter Brennholz gleich
1 Festmeter Nutzholz (Satz 4: 1 zu 1 in Festmetern). Die Eingabe `urkundeAbweichend` (Satz 2: „sofern … nicht anderes hervorgeht“)
ergibt `offen`. Vor dem Geltungsbeginn `offen`.
@key p7@LST40013593/abs1/satz2 @key p7@LST40013593/abs1/satz3 @key p7@LST40013593/abs1/satz4
@nicht-modelliert p7@LST40013593/abs1/satz1: Pflicht, auch höherwertiges Holz als Brennholz abzugeben; Voraussetzung „nicht gedeckt“ ist Eingabe, keine Zahl.
@nicht-modelliert p7@LST40013593/abs2: Vereinbarung der Brennholzsortimente und Entscheidung der Behörde. -/
def brennholzStmk (stichtag : Datum) (festmeter : Nat) (ausdruecklich urkundeAbweichend : Bool) : Brennholzumrechnung :=
  if Datum.le modellBeginnBrennholz stichtag then
    if ausdruecklich then .festmeterGleich festmeter
    else if urkundeAbweichend then .offen
    else .raummeter (festmeter * schluesselStmk)
  else .offen

example : brennholzStmk ⟨2010, 1, 1⟩ 10 false false = .raummeter 1700 := by decide
example : brennholzStmk ⟨2010, 1, 1⟩ 10 true false = .festmeterGleich 10 := by decide
example : brennholzStmk ⟨2010, 1, 1⟩ 10 false true = .offen := by decide
example : brennholzStmk ⟨1990, 1, 1⟩ 10 false false = .raummeter 1700 := by decide

/-- § 11 Abs 1 Satz 1: Bei feuersicherer Bedachung kann die Agrarbehörde einen Vorausbezug an Dachholzgebühr bis zu 20 Jahren
bewilligen. `nein`, wenn die Bedachung feuersicher ist und der Zeitraum 240 Monate übersteigt; sonst `offen` (Ermessen, oder Satz 2
bei ähnlichen Fällen; ob dort die 20 Jahre gelten, sagt der Text nicht ausdrücklich). Die Zeit ist in Monaten eingegeben. Ohne feuersichere Bedachung sagt Satz 1
nichts; Satz 2 (ähnliche Fälle) ist nicht ausgeschlossen: `offen`.
@key p11@LST40013597/abs1/satz1
@nicht-modelliert p11@LST40013597/abs1/satz2: „ähnliche Fälle“, ob mit derselben Grenze, ist nicht ausdrücklich gesagt; Hartbauweise; die Bewilligung ist eine Ermessensfrage.
@nicht-modelliert p11@LST40013597/abs1/satz3: Veräußerung der Vorausbezüge zur Deckung der Kosten.
@nicht-modelliert p11@LST40013597/abs1/satz4: Brennholz bis zu drei Jahren in besonders berücksichtigungswürdigen Fällen.
@nicht-modelliert p11@LST40013597/abs3: Abzug bei Unzulänglichkeit ohne Verschulden des Verpflichteten; Wertung. 
@nicht-modelliert p11@LST40013597/abs1/satz5: Vorausbezug aus Schadholz (Abs 1a); Eingaben ohne Zahl.
-/
def dachholzVorausbezug (stichtag : Datum) (feuersicher : Wertung) (monate : Nat) : Option Wertung :=
  if Datum.le modellBeginnVorausbezug stichtag then
    some (match feuersicher with
      | .ja => if monate ≤ 240 then .offen else .nein
      | _ => .offen)
  else none

/-- Über 20 Jahre (241 Monate und mehr) gibt Satz 1 bei feuersicherer Bedachung keinen Vorausbezug. -/
theorem dachholz_ueber_zwanzig_nein (s : Datum) (m : Nat) (h : 240 < m)
    (hs : Datum.le modellBeginnVorausbezug s = true) : dachholzVorausbezug s .ja m = some .nein := by
  have h' : ¬ m ≤ 240 := by omega
  unfold dachholzVorausbezug
  simp only [hs, ↓reduceIte]
  simp [h']

example : dachholzVorausbezug ⟨2024, 1, 1⟩ .ja 240 = some .offen := by decide
example : dachholzVorausbezug ⟨2024, 1, 1⟩ .ja 300 = some .nein := by decide
example : dachholzVorausbezug ⟨2024, 1, 1⟩ .nein 300 = some .offen := by decide

/-- § 11 Abs 2 Satz 1: Ein Vorausbezug kann einem neuen Eigentümer nur entgegengehalten werden, wenn er nicht über den Zeitraum der
Urkunde hinaus geleistet wurde oder im Grundbuch ersichtlich ist. Die beiden Tatsachen sind Eingaben. `nein` nur, wenn beide
`nein` sind; sonst `offen`.
@key p11@LST40013597/abs2/satz1
@nicht-modelliert p11@LST40013597/abs2/satz2: Ersichtlichmachung im Grundbuch auf Antrag des Verpflichteten. -/
def vorausbezugEntgegenhaltbarStmk (stichtag : Datum) (innerhalbUrkunde ersichtlich : Wertung) : Option Wertung :=
  if Datum.le modellBeginnVorausbezug stichtag then
    some (match innerhalbUrkunde, ersichtlich with
      | .nein, .nein => .nein
      | _, _ => .offen)
  else none

example : vorausbezugEntgegenhaltbarStmk ⟨2024, 1, 1⟩ .nein .nein = some .nein := by decide
example : vorausbezugEntgegenhaltbarStmk ⟨2024, 1, 1⟩ .nein .ja = some .offen := by decide

/-- § 16 Satz 3: Ein Antrag auf Änderung des Preises (§ 16 Satz 2) kann nur nach zehn Jahren gestellt werden, es sei denn, die
Wertänderung ist größer als 15 %. Eingaben: die Wertänderung in Zehntelprozent (`aenderungZehntel`, „mehr als 15 %“ heißt mehr als 150)
und die Monate seit dem Bezugspunkt (Lesart: letzter Antrag oder Festsetzung). `nein`, wenn der Antrag zu früh kommt; sonst `offen`.
@key p16@LST40013601/t1/satz3
@nicht-modelliert p16@LST40013601/t1/satz1: Anpassung des Preises an die Verhältnisse im Verfahren; Wertung ohne Maßstab in Zahlen.
@nicht-modelliert p16@LST40013601/t1/satz2: Antrag bei geänderten Verhältnissen als Recht der Berechtigten und des Verpflichteten. -/
def preisAntragStmk (stichtag : Datum) (aenderungZehntel monate : Nat) : Option Wertung :=
  if Datum.le modellBeginnPreis stichtag then
    some (if 150 < aenderungZehntel then .offen else if monate < 120 then .nein else .offen)
  else none

/-- Preisänderung: bei mehr als 15 % Wertänderung gibt es keine Sperre, auch vor zehn Jahren nicht (`offen`). -/
theorem preis_grosse_aenderung (s : Datum) (a m : Nat) (h : 150 < a) : preisAntragStmk s a m ≠ some .nein := by
  unfold preisAntragStmk
  split <;> simp_all

example : preisAntragStmk ⟨2024, 1, 1⟩ 100 48 = some .nein := by decide
example : preisAntragStmk ⟨2024, 1, 1⟩ 100 120 = some .offen := by decide
example : preisAntragStmk ⟨2024, 1, 1⟩ 151 0 = some .offen := by decide
example : preisAntragStmk ⟨2024, 1, 1⟩ 150 60 = some .nein := by decide

/-- § 22 Abs 2 Satz 1: Gegenleistungen werden mit der Maßgabe festgesetzt, dass ein Kreuzer österreichischer Währung zwei Cent
gleichzustellen ist. Ergebnis in Cent; `none` vor dem Geltungsbeginn.
@key p22@LST40013607/abs2/satz1
@nicht-modelliert p22@LST40013607/abs2/satz2: Ablösung der Gegenleistungen auf Antrag nach § 37; ein Verfahren. 
@nicht-modelliert p22@LST40013607/abs1: Gruppenbildung und Verweisung auf Teile des belasteten Gebietes; Zweckmäßigkeit, keine Zahl.
@nicht-modelliert p22@LST40013607/abs3/satz1: Kostenaufteilung nach dem Vorteil; Wertung.
@nicht-modelliert p22@LST40013607/abs3/satz2: Aufteilung nach dem Vorteil durch Übereinkommen; Wertung.
@nicht-modelliert p22@LST40013607/abs3/satz3: Aufteilung der Arbeitsleistung für die Verpflockung; Wertung.
@nicht-modelliert p22@LST40013607/abs3/satz4: Anmerkung zur Fassung, kein Normtext.
-/
def gegenleistungCentStmk (stichtag : Datum) (kreuzer : Nat) : Option Nat :=
  if Datum.le modellBeginnGegenleistung stichtag then some (kreuzer * 2) else none

/-- Kapital einer Gegenleistung in Cent (§ 22 Abs 2 mit § 37) **ohne** die nach § 37 zu berücksichtigende Geldentwertung seit
    1914, die nicht gerechnet ist; Zinsfuß in Zehntelprozent als Eingabe. Das ist nicht das Ablösekapital. -/
def gegenleistungKapitalOhneEntwertungStmk (stichtag : Datum) (kreuzer zinsZehntel : Nat) : Option Nat :=
  match gegenleistungCentStmk stichtag kreuzer with
  | some c => AustrianLawLean.Einforstung.kapital c zinsZehntel
  | none => none

/-- Bei vier Prozent ist das Kapital einer Gegenleistung von `k` Kreuzern das 50-fache von `k` (zwei Cent je Kreuzer, dann das
25-fache des Jahresbetrags). Zum Beispiel zehn Kreuzer: 500 Cent. -/
theorem gegenleistung_ohne_entwertung_vier_prozent_stmk (s : Datum) (k : Nat) (hs : Datum.le modellBeginnGegenleistung s = true) :
    gegenleistungKapitalOhneEntwertungStmk s k 40 = some (k * 2 * 25) := by
  unfold gegenleistungKapitalOhneEntwertungStmk gegenleistungCentStmk
  simp only [hs, ↓reduceIte]
  exact AustrianLawLean.Einforstung.kapital_vier_prozent (k * 2)

example : gegenleistungKapitalOhneEntwertungStmk ⟨2024, 1, 1⟩ 10 40 = some 500 := by decide

/-- § 27 Abs 3 Satz 2: Die Geldausgleichung darf ein Zehntel des Wertes des abgelösten Nutzungsrechtes nicht übersteigen, es sei denn,
die Berechtigten stimmen einer höheren zu. Ist die Ausgleichung größer als ein Zehntel, ist die Zustimmung der Berechtigten erforderlich
(`erforderlich`); sonst gibt der Satz nichts vor (`nichtGeregelt`). Beträge in Cent.
@key p27@LST40013614/abs3/satz3
@nicht-modelliert p27@LST40013614/abs3/satz2: Unvermeidbarer Unterschied wird in Geld ausgeglichen; Wertung der Höhe.
@nicht-modelliert p27@LST40013614/abs3/satz1: Verbindung der Abtretung mit der Abrundung der Güter; Wertung. 
@nicht-modelliert p27@LST40013614/abs1: Auswahl des Ablösungsgrundstücks aus dem belasteten Besitz; Wertung.
@nicht-modelliert p27@LST40013614/abs2: Auswahl aus dem nichtbelasteten Besitz gegen den Willen des Verpflichteten; Wertung.
@nicht-modelliert p27@LST40013614/abs4/satz1: Bewirtschaftung des Ablösungsgrundstücks; Wertung.
@nicht-modelliert p27@LST40013614/abs4/satz2: Anmerkung zur Fassung, kein Normtext.
-/
def geldausgleichZustimmung (stichtag : Datum) (ausgleich wert : Nat) : Option Zustimmung :=
  if Datum.le modellBeginnGeldausgleich stichtag then
    some (if wert < 10 * ausgleich then Zustimmung.erforderlich else Zustimmung.nichtGeregelt)
  else none

example : geldausgleichZustimmung ⟨2024, 1, 1⟩ 30 100 = some Zustimmung.erforderlich := by decide
example : geldausgleichZustimmung ⟨2024, 1, 1⟩ 10 100 = some Zustimmung.nichtGeregelt := by decide

/-- Zustimmung des Berechtigten zur Ablösung (§ 30 Abs 4 Satz 1). `none` vor dem Geltungsbeginn.
@key p30@LST40013617/abs4/satz1 -/
def zustimmungBerechtigterStmk (stichtag : Datum) (differenz wert : Nat) : Option Zustimmung :=
  if Datum.le modellBeginnAblosung stichtag then
    some (AustrianLawLean.Einforstung.zustimmungBerechtigter differenz wert)
  else none

/-- Ablösung nur mit Zustimmung des Verpflichteten, wenn die Grundflächen das Zweifache übersteigen (§ 30 Abs 4 Satz 2). Der
Text sagt „nur mit Zustimmung“; das Ergebnis `erforderlich` ist derselbe Fall wie in Salzburg.
@key p30@LST40013617/abs4/satz2
@nicht-modelliert p30@LST40013617/abs4/satz3: Geldentschädigung direkt an den Verpflichteten bei gemeinschaftlicher Ablösung; Zahlung ohne Zahl. 
@nicht-modelliert p30@LST40013617/abs1/satz1: Feststellung des Wertes der abzutretenden Grundflächen; Eingabe.
@nicht-modelliert p30@LST40013617/abs1/satz2: Differenz in Geld; Rechenschritt, Eingabe.
@nicht-modelliert p30@LST40013617/abs2/satz1: Bewertung nach Nutzungsmöglichkeiten und Ertragsfähigkeit; Wertung.
@nicht-modelliert p30@LST40013617/abs2/satz2: Ermittlung des Wertes der Nutzungsrechte nach § 35; Verweis.
@nicht-modelliert p30@LST40013617/abs3: Einlösung der Restfläche, wenn keine ordentliche Wirtschaft mehr möglich ist; Verlangen, keine Zahl.
@nicht-modelliert p30@LST40013617/abs4/satz4: Anmerkung zur Fassung, kein Normtext.
-/
def zustimmungVerpflichteterStmk (stichtag : Datum) (abgetreten wert : Nat) : Option Zustimmung :=
  if Datum.le modellBeginnAblosung stichtag then
    some (AustrianLawLean.Einforstung.zustimmungVerpflichteter abgetreten wert)
  else none

example : zustimmungVerpflichteterStmk ⟨2024, 1, 1⟩ 30000000 10000000 = some Zustimmung.erforderlich := by decide
example : zustimmungBerechtigterStmk ⟨2024, 1, 1⟩ 50 100 = some Zustimmung.nichtGeregelt := by decide

/-- Ablösung in Geld „nur dann zulässig, wenn und insoweit“ (§ 34 Satz 1). Die drei Gründe nach der Lesart der Einforstung; Ergebnis
`none` vor dem Geltungsbeginn.
@key p34@LST40013621/t1 
@key p34@LST40013621/z1/satz1
@key p34@LST40013621/z1/satz2
@key p34@LST40013621/z2
@key p34@LST40013621/z3
-/
def abloesungInGeldStmk (stichtag : Datum) (a b c : Wertung) : Option Wertung :=
  if Datum.le modellBeginnZulaessigkeit stichtag then
    some (AustrianLawLean.Einforstung.zulaessigkeitInGeld a b c)
  else none

/-- Nie `ja` (wie in Salzburg, notwendige Bedingungen). -/
theorem abloesungInGeldStmk_nie_ja (s : Datum) (a b c : Wertung) : abloesungInGeldStmk s a b c ≠ some .ja := by
  unfold abloesungInGeldStmk
  split
  · intro h
    exact AustrianLawLean.Einforstung.zulaessigkeit_nie_ja a b c (Option.some.inj h)
  · intro h
    cases h

/-- Kapital eines Jahresbetrags in Cent (§ 37): Zinsfuß in Zehntelprozent als Eingabe (§ 35 Abs 2). Geht die Division nicht auf, `none`.
Die Geldentwertung seit 1914 ist nicht gerechnet (siehe Dateikopf).
@key p37@LST40013623/t1 -/
def kapitalOhneEntwertungStmk (stichtag : Datum) (jahresbetragCent zinsZehntel : Nat) : Option Nat :=
  if Datum.le modellBeginnKapital stichtag then
    AustrianLawLean.Einforstung.kapital jahresbetragCent zinsZehntel
  else none

end AustrianLawLean.StmkEinfG.Ablosung
