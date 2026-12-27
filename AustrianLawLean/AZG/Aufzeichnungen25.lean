import AustrianLawLean.AZG.Uebergang29
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.MaterielleFrist
import AustrianLawLean.Grundlagen.Wertung

/-!
# Aushang, Arbeitszeitaufzeichnungen und Auskunft (§§ 25 bis 27 AZG)

Fassung: RIS, geltende Fassung vom 27. Dezember 2026, CC BY 4.0, AZG (Gesetzesnummer `10008238`): § 25 (`NOR40034231`), § 26
(`NOR40206209`), § 27 (`NOR40177207`). § 26 Abs 3, 5, 5a, 8 und 9 gelten in dieser Gestalt seit 1. Jänner 2015 (§ 34 Abs 27). Für frühere Tage antworten
`aufzeichnungsUmfang`, `pausenaufzeichnungEntfaellt` und `uebermittlungGeschuldet` mit `none`; `hemmungZ1` rechnet nur
Fristen, die ab diesem Tag zu laufen beginnen. Die Hemmung wegen fehlender Aufzeichnungen (heute Abs 9 Z 2, vorher Abs 8; gelesen
in der RIS-Fassung zum 1. Jänner 2010) gilt nur für Verfallsfristen, die ab dem 1. Jänner 2008 zu laufen beginnen (§ 34
Abs 21 Satz 2, `AZG.Uebergang29.hemmungUebergang`).

Zitate:
* **§ 25 AZG:**
  * § 25 Abs 1: „Der Arbeitgeber hat an geeigneter, für den Arbeitnehmer leicht zugänglicher Stelle in der Betriebsstätte einen Aushang über den Beginn und das Ende der Normalarbeitszeit sowie Zahl und Dauer der Ruhepausen sowie der wöchentlichen Ruhezeit gut sichtbar anzubringen oder den Arbeitnehmern mittels eines sonstigen Datenträgers samt Ablesevorrichtung, durch geeignete elektronische Datenverarbeitung oder durch geeignete Telekommunikationsmittel zugänglich zu machen.“
  * § 25 Abs 2: „Bei gleitender Arbeitszeit hat der Aushang abweichend von Abs. 1 den Gleitzeitrahmen, allfällige Übertragungsmöglichkeiten sowie Dauer und Lage der wöchentlichen Ruhezeit zu enthalten.“
  * § 25 Abs 3: „Ist die Lage der Ruhepausen generell festgesetzt, ist diese in den Aushang aufzunehmen.“
* **§ 26 AZG:**
  * § 26 Abs 1 Satz 1: „Der Arbeitgeber hat zur Überwachung der Einhaltung der in diesem Bundesgesetz geregelten Angelegenheiten in der Betriebsstätte Aufzeichnungen über die geleisteten Arbeitsstunden zu führen.“
  * § 26 Abs 1 Satz 2: „Der Beginn und die Dauer eines Durchrechnungszeitraumes sind festzuhalten.“
  * § 26 Abs 2 Satz 1: „Ist – insbesondere bei gleitender Arbeitszeit – vereinbart, daß die Arbeitszeitaufzeichnungen vom Arbeitnehmer zu führen sind, so hat der Arbeitgeber den Arbeitnehmer zur ordnungsgemäßen Führung dieser Aufzeichnungen anzuleiten.“
  * § 26 Abs 2 Satz 2: „Nach Ende der Gleitzeitperiode hat der Arbeitgeber sich diese Aufzeichnungen aushändigen zu lassen und zu kontrollieren.“
  * § 26 Abs 2 Satz 3: „Werden die Aufzeichnungen vom Arbeitgeber durch Zeiterfassungssystem geführt, so ist dem Arbeitnehmer nach Ende der Gleitzeitperiode auf Verlangen eine Abschrift der Arbeitszeitaufzeichnungen zu übermitteln, andernfalls ist ihm Einsicht zu gewähren.“
  * § 26 Abs 2a Satz 1: „Wird in Saisonbetrieben eine Verkürzung der Ruhezeit im Sinne des § 12 Abs. 2a in Anspruch genommen, ist die Führung der Arbeitszeitaufzeichnungen durch die Arbeitnehmerin bzw. den Arbeitnehmer nach Abs. 2 nicht zulässig.“
  * § 26 Abs 2a Satz 2: „Die Arbeitgeberin bzw. der Arbeitgeber hat in den Arbeitszeitaufzeichnungen die Inanspruchnahme des § 12 Abs. 2a sowie den Beginn und das Ende der Saison zu vermerken.“
  * § 26 Abs 3: „Für Arbeitnehmerinnen/Arbeitnehmer, die die Lage ihrer Arbeitszeit und ihren Arbeitsort weitgehend selbst bestimmen können oder ihre Tätigkeit überwiegend in ihrer Wohnung ausüben, sind ausschließlich Aufzeichnungen über die Dauer der Tagesarbeitszeit zu führen.“
  * § 26 Abs 4 Satz 1: „Durch Betriebsvereinbarungen kann festgesetzt werden, daß Arbeitnehmer gemäß Abs. 3 die Aufzeichnungen selbst zu führen haben.“
  * § 26 Abs 4 Satz 2: „In diesem Fall hat der Arbeitgeber den Arbeitnehmer zur ordnungsgemäßen Führung der Aufzeichnungen anzuleiten, sich die Aufzeichnungen regelmäßig aushändigen zu lassen und zu kontrollieren.“
  * § 26 Abs 5 Satz 1: „Die Verpflichtung zur Führung von Aufzeichnungen über die Ruhepausen gemäß § 11 entfällt, wenn“
  * § 26 Abs 5 Z 1 Satz 1: „durch Betriebsvereinbarung, in Betrieben ohne Betriebsrat durch schriftliche Einzelvereinbarung“
  * § 26 Abs 5 Z 1 lit a: „Beginn und Ende der Ruhepausen festgelegt werden oder“
  * § 26 Abs 5 Z 1 lit b: „es den Arbeitnehmern/Arbeitnehmerinnen überlassen wird, innerhalb eines festgelegten Zeitraumes die Ruhepausen zu nehmen, und“
  * § 26 Abs 5 Z 2: „von dieser Vereinbarung nicht abgewichen wird.“
  * § 26 Abs 5a: „Bei Arbeitnehmerinnen/Arbeitnehmern mit einer schriftlich festgehaltenen fixen Arbeitszeiteinteilung haben die Arbeitgeberinnen/Arbeitgeber lediglich deren Einhaltung zumindest am Ende jeder Entgeltzahlungsperiode sowie auf Verlangen des Arbeitsinspektorates zu bestätigen und sind nur Abweichungen von dieser Einteilung laufend aufzuzeichnen.“
  * § 26 Abs 6: „Die Arbeitgeber haben dem Arbeitsinspektorat die erforderlichen Auskünfte zu erteilen und auf Verlangen Einsicht in die Aufzeichnungen über die geleisteten Arbeitsstunden zu geben.“
  * § 26 Abs 7: „In der Abrechnung gemäß § 78 Abs. 5 EStG 1988 sind die geleisteten Überstunden auszuweisen.“
  * § 26 Abs 8: „Arbeitnehmerinnen/Arbeitnehmer haben einmal monatlich Anspruch auf kostenfreie Übermittlung ihrer Arbeitszeitaufzeichnungen, wenn sie nachweislich verlangt werden.“
  * § 26 Abs 9 Satz 1: „Verfallsfristen werden gehemmt,“
  * § 26 Abs 9 Z 1: „solange den Arbeitnehmerinnen/Arbeitnehmern die Übermittlung gemäß Abs. 8 verwehrt wird, oder“
  * § 26 Abs 9 Z 2: „wenn wegen des Fehlens von Aufzeichnungen über die geleisteten Arbeitsstunden die Feststellung der tatsächlich geleisteten Arbeitszeit unzumutbar ist.“
* **§ 27 AZG:**
  * § 27 Abs 1: „Die nach den Bestimmungen dieses Bundesgesetzes den Arbeitsinspektoraten zustehenden Aufgaben und Befugnisse sind in den vom Wirkungsbereich der Arbeitsinspektion ausgenommenen Betrieben von den zur Wahrung des Arbeitnehmerschutzes sonst berufenen Behörden wahrzunehmen.“
  * § 27 Abs 2: „Bescheide nach den Bestimmungen dieses Bundesgesetzes sind zu widerrufen, wenn die entsprechenden Voraussetzungen weggefallen sind.“
  * § 27 Abs 3: „Meldungen nach § 7 Abs. 4 und § 20 Abs. 2 sind von Stempel- und Rechtsgebühren des Bundes befreit.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 27. Dezember 2026: Justiz unter ‚AZG §25‘ (1 Treffer), ‚AZG §26‘ (15 Treffer, nicht alle gelesen), ‚AZG §27‘ (0); VwGH in
den Rechtssätzen zu ‚AZG §26‘ (64 Treffer, erste 50 angesehen, nicht alle gelesen). Gelesen und eingeordnet:

* **RS0051981** (`ECLI:AT:OGH0002:1988:RS0051981`): »Bei § 26 AZG handelt es sich um eine Bestimmung, die nur der Sicherstellung der
  Kontrolle der Einhaltung der Bestimmungen des AZG dient und nur den AG bindet; selbst ein Verstoß gegen diese
  Aufzeichnungsverpflichtung könnte den Anspruch des Arbeitnehmers auf Entlohnung für geleistete Überstunden nicht berühren.«
* **RS0051582** (`ECLI:AT:OGH0002:1978:RS0051582`): »Es ist Sache des Arbeitgebers, sich die Kenntnis jener Umstände vom Arbeitnehmer zu
  verschaffen, die für die Führung der Überstundenaufzeichnungen erforderlich sind.«
* **RS0051985** (`ECLI:AT:OGH0002:1986:RS0051985`): Der Pflicht ist auch entsprochen, »wenn die notwendigen Angaben aus anderen Unterlagen
  ersichtlich sind.«
* **RS0051988** (`ECLI:AT:OGH0002:1988:RS0051988`): »§ 26 AZG legt eine bestimmten Form für die Aufzeichnung von Überstunden nicht fest;
  durch die Aufzeichnung in einem Kalender wird der Vorschrift durchaus Rechnung getragen, soweit die Übersichtlichkeit gewahrt ist.«
* **RS0134817** (`ECLI:AT:OGH0002:2024:RS0134817`): »Auf den Anspruch auf Übermittlung von Arbeitszeitaufzeichnungen sind
  kollektivvertragliche Verfallsklauseln grundsätzlich anwendbar.«
* **OGH 8ObA9/23s** (`ECLI:AT:OGH0002:2024:008OBA00009.23S.0322.000`, 22. März 2024): Eine bereits abgelaufene kollektivvertragliche
  Verfallsfrist wird durch ein späteres Verlangen nicht mehr gehemmt. (`hemmungZ1`)
* **OGH 9ObA103/18i** (`ECLI:AT:OGH0002:2018:009OBA00103.18I.1128.000`, 28. November 2018): gibt die ErläutRV 319 BlgNR 25. GP 3, 20
  wieder, wonach die Hemmung ‚solange andauern soll, als die Übermittlung verwehrt wird‘. (`hemmungZ1`)
* **RS0132479** (`ECLI:AT:OGH0002:2018:RS0132479`): § 26 Abs 8 idF ASRÄG 2014 wirkt »allein für Abrechnungsperioden ab dem
  Inkrafttreten.« Der Anspruch ist durch eine formell vollständige Aufzeichnung erfüllt.
* **OLG Wien 7Ra11/26b** (`ECLI:AT:OLG0009:2026:0070RA00011.26B.0511.000`, 11. Mai 2026, zweite Instanz): Fehlende Aufzeichnungen
  hemmen nach Abs 9 Z 2 nur, wenn die Feststellung der Arbeitszeit unzumutbar ist. (`hemmungZ2`)
* **RS0051974** (`ECLI:AT:OGH0002:1985:RS0051974`): Es gibt keinen allgemeinen Satz, dass sich der Arbeitgeber wegen eigener Verstöße
  nicht auf den Verfall berufen kann (Wortlaut siehe RIS). **RS0097759** (`ECLI:AT:OGH0002:1996:RS0097759`): Fehlende Aufzeichnungen
  ändern nichts am Lauf der Verfallsfrist nach dem dort beurteilten Kollektivvertrag. Beide stammen aus der Zeit vor Abs 9 oder gelten
  Kollektivverträgen; Abs 9 geht vor.
* **RS0051543** (`ECLI:AT:OGH0002:1974:RS0051543`): Pflicht des Dienstgebers zu laufenden Aufzeichnungen nach dem dort beurteilten
  Kollektivvertrag.
* **VwGH 93/11/0107** (`ECLI:AT:VWGH:1997:1993110107.X01`): Ungeeignete Aufzeichnungen ohne tatsächliche Zeiten und Pausen erfüllen
  § 26 Abs 1 nicht (sinngemäß).
* **VwGH 99/11/0383** (`ECLI:AT:VWGH:2000:1999110383.X01`): Die Aufzeichnungen müssen in der Betriebsstätte eingesehen werden können
  (sinngemäß).
* **EuGH C-55/18** (`CELEX 62018CJ0055`): Die Art 3, 5 und 6 der Richtlinie 2003/88/EG stehen einer Regelung entgegen, die ‚die
  Arbeitgeber nicht verpflichtet, ein System einzurichten, mit dem die von einem jeden Arbeitnehmer geleistete tägliche Arbeitszeit
  gemessen werden kann‘.

## Spannungen

### Nur Dauer oder nur Abweichungen
**Art:** Unionsrecht
§ 26 Abs 3 verlangt nur die Dauer der Tagesarbeitszeit, Abs 5a bei fixer Einteilung nur die Abweichungen. EuGH C-55/18 verlangt ein
System, mit dem die tägliche Arbeitszeit gemessen werden kann. Ob beide Erleichterungen dem genügen, wird nicht entschieden.

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):
* Trifft auf eine Person beides zu, ‚ausschließlich‘ Dauer (Abs 3) und ‚nur Abweichungen‘ (Abs 5a), sagt der Text nicht, was gilt;
  `AZG.Aufzeichnungen25.aufzeichnungsUmfang` antwortet dann `none`.
* § 26 Abs 2 Satz 3: ‚andernfalls‘ kann ‚ohne Zeiterfassungssystem‘ oder ‚ohne Verlangen‘ heißen. Das Modell liest ‚ohne
  Zeiterfassungssystem‘: Mit System gibt es nur auf Verlangen eine Abschrift, ob auch Einsicht, ist offen; ohne System Einsicht. Vor
  Ende der Gleitzeitperiode sagt der Satz nichts zur Einsicht.

**Befunde:**

* Wer überwiegend in der eigenen Wohnung arbeitet, für den ist nur die Dauer je Tag aufzuzeichnen (`azg_aufz_umfang`).
* Verwehrt der Arbeitgeber die Aufzeichnungen, läuft eine Verfallsfrist erst danach weiter (`azg_aufz_hemmung`).

**Annahmen:**

* Die Hemmung nach Abs 9 ist eine Fortlaufshemmung (so die ErläutRV, oben): Die Tage, an denen die Übermittlung verwehrt ist, zählen
  nicht, soweit sie in die laufende Frist fallen; das Ende rückt um so viele Tage hinaus. Der Tag der Übermittlung zählt nicht mehr als
  verwehrt.
* Fällt das Ende auf einen freien Tag, ist offen, ob es zum nächsten Werktag rückt: Der bloße Zeitablauf rückt nicht, die
  Geltendmachung ist aber eine Erklärung (§ 903 ABGB, Art 5 EuFrÜb). Das Ergebnis trägt dann beide Enden.
* Beginnt die Verweigerung nach dem rechnerischen Ende, aber noch vor dem verschobenen, bleibt ebenfalls offen, ob gehemmt wird.
* ‚Überwiegend‘ und ‚weitgehend selbst‘ sind Wertungen des Aufrufers.

## Nicht modelliert

* @nicht-modelliert p26/abs1/satz2: Vermerkpflicht zu Beginn und Dauer des Durchrechnungszeitraums.
* @nicht-modelliert p26/abs2a/satz2: Vermerkpflicht zu § 12 Abs 2a und zur Saison.
* @nicht-modelliert p26/abs6: Auskunfts- und Einsichtspflicht gegenüber dem Arbeitsinspektorat.
* @nicht-modelliert p26/abs7: Ausweis der Überstunden in der Lohnabrechnung.
* @nicht-modelliert p27/abs1: Zuständigkeit anderer Arbeitsschutzbehörden.
* @nicht-modelliert p27/abs2: Widerruf von Bescheiden bei weggefallenen Voraussetzungen.
* @nicht-modelliert p27/abs3: Gebührenbefreiung von Meldungen.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 25 bis 27 AZG, OGH RS0051981, RS0134817, RS0132479 | `azg_aufz_umfang`, `azg_aufz_fuehrung`, `azg_aufz_hemmung`

set_option autoImplicit false

namespace AustrianLawLean.AZG.Aufzeichnungen25

open Grundlagen (Datum)
open Grundlagen.Fristende
open Grundlagen.Wertung (Wertung)

/-! ## § 25: Aushang -/

/-- Was der Aushang enthält. -/
inductive Punkt where
  | beginnUndEndeNormalarbeitszeit
  | zahlUndDauerPausen
  | wochenruheDauer
  | gleitzeitrahmen
  | uebertragung
  | wochenruheDauerUndLage
  | lagePausen
  deriving DecidableEq, Repr

/-- § 25: Inhalt des Aushangs: ohne Gleitzeit Beginn und Ende der Normalarbeitszeit, Zahl und Dauer der Ruhepausen und der wöchentlichen
    Ruhezeit (Abs 1); bei Gleitzeit stattdessen Gleitzeitrahmen, Übertragungsmöglichkeiten sowie Dauer und Lage der wöchentlichen
    Ruhezeit (Abs 2). Liegt die Lage der Pausen allgemein fest, gehört sie dazu (Abs 3).
    @key p25/abs1
    @key p25/abs2
    @key p25/abs3 -/
def aushangInhalt (gleitzeit pausenLageFest : Bool) : List Punkt :=
  (if gleitzeit then [.gleitzeitrahmen, .uebertragung, .wochenruheDauerUndLage]
   else [.beginnUndEndeNormalarbeitszeit, .zahlUndDauerPausen, .wochenruheDauer]) ++
    (if pausenLageFest then [.lagePausen] else [])

/-! ## § 26: Aufzeichnungen -/

/-- Was für die Person aufzuzeichnen ist. -/
inductive Umfang where
  /-- Alle geleisteten Stunden; `mitPausen`: auch die Ruhepausen. -/
  | stunden (mitPausen : Bool)
  /-- Abs 3: ausschließlich die Dauer der Tagesarbeitszeit. -/
  | dauerDerTagesarbeitszeit
  /-- Abs 5a: Abweichungen laufend, Einhaltung je Entgeltzahlungsperiode bestätigen. -/
  | abweichungenUndBestaetigung
  deriving DecidableEq, Repr

/-- Ab diesem Tag gelten § 26 Abs 3, 5, 5a, 8 und 9 in der geltenden Fassung. -/
def neuAb : Datum := ⟨2015, 1, 1⟩

/-- § 26 Abs 5: Entfallen die Aufzeichnungen über die Ruhepausen? Betriebsvereinbarung oder, ohne Betriebsrat, schriftliche
    Einzelvereinbarung, die Beginn und Ende festlegt (lit a) oder die Lage in einem Zeitraum freistellt (lit b), und von der nicht
    abgewichen wird (Z 2). `tag`: Tag der Aufzeichnung; vor 2015 `none`.
    @key p26/abs5/satz1
    @key p26/abs5/z1/satz1
    @key p26/abs5/z1/lita
    @key p26/abs5/z1/litb
    @key p26/abs5/z2 -/
def pausenaufzeichnungEntfaellt (tag : Datum) (betriebsvereinbarung betriebsrat schriftlicheEinzelvereinbarung beginnUndEndeFest
    zeitraumFest abgewichen : Bool) : Option Bool :=
  if Datum.lt tag neuAb then none
  else some ((betriebsvereinbarung || (!betriebsrat && schriftlicheEinzelvereinbarung)) && (beginnUndEndeFest || zeitraumFest) &&
    !abgewichen)

/-- § 26 Abs 1, 3, 5, 5a: Umfang der Aufzeichnungen. `selbstbestimmtOderWohnung`: kann Lage und Ort weitgehend selbst bestimmen oder
    arbeitet überwiegend in der Wohnung. `tag`: Tag der Aufzeichnung; vor 2015 `none`. Bei offener Wertung oder wenn Abs 3 und Abs 5a zugleich zutreffen: `none`.
    @key p26/abs1/satz1
    @key p26/abs3
    @key p26/abs5a -/
def aufzeichnungsUmfang (tag : Datum) (selbstbestimmtOderWohnung : Wertung) (schriftlichFixeEinteilung pausenEntfallen : Bool) :
    Option Umfang :=
  if Datum.lt tag neuAb then none
  else match selbstbestimmtOderWohnung with
  | .offen => none
  | .ja => if schriftlichFixeEinteilung then none else some .dauerDerTagesarbeitszeit
  | .nein => some (if schriftlichFixeEinteilung then .abweichungenUndBestaetigung else .stunden (!pausenEntfallen))

/-- Wer die Aufzeichnungen führt. -/
inductive Fuehrt where
  | arbeitgeber
  | arbeitnehmer
  deriving DecidableEq, Repr

/-- § 26 Abs 2, 2a, 4: Die Arbeitnehmerin oder der Arbeitnehmer führt sie, wenn das nach Abs 2 vereinbart ist (nicht bei Verkürzung nach
    § 12 Abs 2a) oder wenn eine Betriebsvereinbarung es für Personen nach Abs 3 festsetzt. Verantwortlich bleibt der Arbeitgeber.
    @key p26/abs2/satz1
    @key p26/abs2a/satz1
    @key p26/abs4/satz1 -/
def fuehrtAufzeichnungen (vereinbart saisonVerkuerzung personNachAbs3 betriebsvereinbarungAbs4 : Bool) : Fuehrt :=
  if (vereinbart && !saisonVerkuerzung) || (personNachAbs3 && betriebsvereinbarungAbs4) then .arbeitnehmer else .arbeitgeber

/-- Pflichten des Arbeitgebers, wenn die Person selbst führt. -/
inductive Pflicht where
  | anleiten
  | aushaendigenLassenNachGleitzeitperiode
  | aushaendigenLassenRegelmaessig
  | kontrollieren
  deriving DecidableEq, Repr

/-- § 26 Abs 2 und 4: anleiten, aushändigen lassen und kontrollieren; bei Gleitzeit nach Ende der Periode, bei Abs 4 regelmäßig.
    @key p26/abs2/satz2
    @key p26/abs4/satz2 -/
def pflichtenBeiSelbstaufzeichnung (nachBetriebsvereinbarungAbs4 : Bool) : List Pflicht :=
  [.anleiten, if nachBetriebsvereinbarungAbs4 then .aushaendigenLassenRegelmaessig else .aushaendigenLassenNachGleitzeitperiode,
    .kontrollieren]

/-- Recht auf eine Abschrift und auf Einsicht. -/
structure Zugang where
  abschrift : Bool
  einsicht : Wertung
  deriving DecidableEq, Repr

/-- § 26 Abs 2 Satz 3: Führt der Arbeitgeber die Aufzeichnungen durch Zeiterfassungssystem, gibt es nach Ende der Gleitzeitperiode auf
    Verlangen eine Abschrift (ob daneben Einsicht, ist offen); ohne System (‚andernfalls‘, Lesart im Dateikopf) Einsicht. Vor Ende der
    Periode (ohne Gleitzeit gibt es keine) keine Abschrift, Einsicht offen.
    @key p26/abs2/satz3 -/
def zugangGleitzeit (zeiterfassungssystem periodeZuEnde verlangt : Bool) : Zugang :=
  if !periodeZuEnde then ⟨false, .offen⟩
  else if zeiterfassungssystem then ⟨verlangt, .offen⟩
  else ⟨false, .ja⟩

/-! ## § 26 Abs 8 und 9 -/

/-- § 26 Abs 8: Gibt es die kostenlose Übermittlung? Einmal je Monat, wenn sie nachweislich verlangt wird. `periodeBeginn`: erster Tag
    der Abrechnungsperiode, zu der die Aufzeichnungen gehören; Abs 8 gilt nur für Perioden ab 2015 (RS0132479), sonst `none`.
    @key p26/abs8 -/
def uebermittlungGeschuldet (periodeBeginn : Datum) (nachweislichVerlangt diesenMonatSchonUebermittelt : Bool) : Option Bool :=
  if Datum.lt periodeBeginn neuAb then none else some (nachweislichVerlangt && !diesenMonatSchonUebermittelt)

/-- Der letzte Tag, bis zu dem eine Verschiebung des rechnerischen Endes `d` auf einen Werktag reichen kann. -/
def verschoben (k : Fristkalender) (d : Datum) : AVG.Fristen.Tag := (Regel.zivilrecht.ende k d.toTag).spaet

/-- § 26 Abs 9 Z 1: Neues Ende einer Verfallsfrist. `beginn`: erster Tag des Laufs, `ablauf`: rechnerisches Ende, `verwehrtAb`: erster
    Tag, an dem die verlangte Übermittlung verwehrt ist, `uebermittelt`: Tag, an dem sie nachgeholt wird (`none`: noch nicht). Gezählt
    werden nur die verwehrten Tage innerhalb der laufenden Frist, also frühestens ab `beginn`. Eine schon abgelaufene Frist wird nicht
    mehr gehemmt (OGH 8ObA9/23s). Fällt ein Ende auf einen freien Tag, trägt das Ergebnis beide Enden. `none`: Frist vor 2015 begonnen,
    unmögliche Reihenfolge (Ende vor Beginn, Übermittlung vor der Verweigerung) oder noch kein Ende bestimmbar. Gerechnet wird ein
    Zeitraum der Verweigerung; bei einem weiteren ruft man mit dem neuen Ende erneut auf (bei zwei möglichen Enden mit beiden).
    @key p26/abs9/satz1
    @key p26/abs9/z1 -/
def hemmungZ1 (k : Fristkalender) (beginn ablauf verwehrtAb : Datum) (uebermittelt : Option Datum) : Option Ende :=
  if Datum.lt beginn neuAb || Datum.lt ablauf beginn || uebermittelt.any (fun u => Datum.lt u verwehrtAb) then none
  else if verschoben k ablauf < verwehrtAb.toTag then some (Ende.aus ablauf.toTag (verschoben k ablauf))
  else match uebermittelt with
    | none => none
    | some u =>
      let ab := if Datum.lt verwehrtAb beginn then beginn else verwehrtAb
      let neu := ablauf.plusTage (u.toTag - ab.toTag)
      let unten := if Datum.lt ablauf verwehrtAb then ablauf else neu
      some (Ende.aus unten.toTag (verschoben k neu))

/-- § 26 Abs 9 Z 2: Werden Verfallsfristen wegen fehlender Aufzeichnungen gehemmt? Nur wenn dadurch die Feststellung der tatsächlichen
    Arbeitszeit unzumutbar ist, und nur für Fristen, die ab 2008 zu laufen beginnen (§ 34 Abs 21 Satz 2). Wie lange, sagt der Text nicht.
    @key p26/abs9/z2 -/
def hemmungZ2 (fristBeginn : Datum) (aufzeichnungenFehlen : Bool) (feststellungUnzumutbar : Wertung) : Wertung :=
  if !Uebergang29.hemmungUebergang fristBeginn || !aufzeichnungenFehlen then .nein else feststellungUnzumutbar

/-! ## Sätze -/

/-- Aushang: mit und ohne Gleitzeit, mit festgelegten Pausen. -/
theorem azg_aushang :
    aushangInhalt false false = [.beginnUndEndeNormalarbeitszeit, .zahlUndDauerPausen, .wochenruheDauer] ∧
    aushangInhalt true false = [.gleitzeitrahmen, .uebertragung, .wochenruheDauerUndLage] ∧
    aushangInhalt false true = [.beginnUndEndeNormalarbeitszeit, .zahlUndDauerPausen, .wochenruheDauer, .lagePausen] ∧
    aushangInhalt true true = [.gleitzeitrahmen, .uebertragung, .wochenruheDauerUndLage, .lagePausen] := by decide

/-- Umfang der Aufzeichnungen und Entfall der Pausen, mit dem Stichtag 1. Jänner 2015. -/
theorem azg_aufz_umfang :
    aufzeichnungsUmfang ⟨2026, 3, 2⟩ .ja false false = some .dauerDerTagesarbeitszeit ∧
    aufzeichnungsUmfang ⟨2026, 3, 2⟩ .ja true false = none ∧
    aufzeichnungsUmfang ⟨2026, 3, 2⟩ .nein true false = some .abweichungenUndBestaetigung ∧
    aufzeichnungsUmfang ⟨2026, 3, 2⟩ .nein false false = some (.stunden true) ∧
    aufzeichnungsUmfang ⟨2026, 3, 2⟩ .nein false true = some (.stunden false) ∧
    aufzeichnungsUmfang ⟨2026, 3, 2⟩ .offen false false = none ∧
    aufzeichnungsUmfang ⟨2015, 1, 1⟩ .ja false false = some .dauerDerTagesarbeitszeit ∧
    aufzeichnungsUmfang ⟨2014, 12, 31⟩ .ja false false = none ∧
    pausenaufzeichnungEntfaellt ⟨2015, 1, 1⟩ true true false true false false = some true ∧
    pausenaufzeichnungEntfaellt ⟨2014, 12, 31⟩ true true false true false false = none ∧
    pausenaufzeichnungEntfaellt ⟨2026, 3, 2⟩ false false true false true false = some true ∧
    pausenaufzeichnungEntfaellt ⟨2026, 3, 2⟩ false true true true false false = some false ∧
    pausenaufzeichnungEntfaellt ⟨2026, 3, 2⟩ true false false false false false = some false ∧
    pausenaufzeichnungEntfaellt ⟨2026, 3, 2⟩ true false false true false true = some false ∧
    pausenaufzeichnungEntfaellt ⟨2026, 3, 2⟩ false false false true true false = some false := by decide +kernel

/-- Wer führt, mit welchen Pflichten. -/
theorem azg_aufz_fuehrung :
    fuehrtAufzeichnungen true false false false = .arbeitnehmer ∧ fuehrtAufzeichnungen true true false false = .arbeitgeber ∧
    fuehrtAufzeichnungen false false true true = .arbeitnehmer ∧ fuehrtAufzeichnungen false false true false = .arbeitgeber ∧
    fuehrtAufzeichnungen false false false true = .arbeitgeber ∧ fuehrtAufzeichnungen false false false false = .arbeitgeber ∧
    pflichtenBeiSelbstaufzeichnung false = [.anleiten, .aushaendigenLassenNachGleitzeitperiode, .kontrollieren] ∧
    pflichtenBeiSelbstaufzeichnung true = [.anleiten, .aushaendigenLassenRegelmaessig, .kontrollieren] ∧
    zugangGleitzeit true true true = ⟨true, .offen⟩ ∧ zugangGleitzeit true true false = ⟨false, .offen⟩ ∧
    zugangGleitzeit false true false = ⟨false, .ja⟩ ∧ zugangGleitzeit false true true = ⟨false, .ja⟩ ∧
    zugangGleitzeit true false true = ⟨false, .offen⟩ ∧ zugangGleitzeit false false false = ⟨false, .offen⟩ := by decide

/-- Einmal im Monat auf nachweisliches Verlangen, für Abrechnungsperioden ab 2015. -/
theorem azg_aufz_uebermittlung :
    uebermittlungGeschuldet ⟨2015, 1, 1⟩ true false = some true ∧ uebermittlungGeschuldet ⟨2026, 3, 1⟩ true true = some false ∧
    uebermittlungGeschuldet ⟨2026, 3, 1⟩ false false = some false ∧ uebermittlungGeschuldet ⟨2014, 12, 1⟩ true false = none := by
  decide +kernel

/-- Verweigerung vor, genau am und nach dem Fristbeginn (Frist 1. April bis 30. September 2026): Nur die Tage in der Frist zählen.
    Vollständig vor Fristbeginn verwehrt: nichts ändert sich; ein Tag vor Beginn zählt nicht. -/
theorem azg_aufz_hemmung :
    hemmungZ1 argKalender ⟨2026, 4, 1⟩ ⟨2026, 9, 30⟩ ⟨2026, 1, 1⟩ (some ⟨2026, 3, 1⟩) = some (.am (Datum.mk 2026 9 30).toTag) ∧
    hemmungZ1 argKalender ⟨2026, 4, 1⟩ ⟨2026, 9, 30⟩ ⟨2026, 3, 1⟩ (some ⟨2026, 4, 8⟩) = some (.am (Datum.mk 2026 10 7).toTag) ∧
    hemmungZ1 argKalender ⟨2026, 4, 1⟩ ⟨2026, 9, 30⟩ ⟨2026, 4, 1⟩ (some ⟨2026, 4, 8⟩) = some (.am (Datum.mk 2026 10 7).toTag) ∧
    hemmungZ1 argKalender ⟨2026, 4, 1⟩ ⟨2026, 9, 30⟩ ⟨2026, 4, 2⟩ (some ⟨2026, 4, 8⟩) = some (.am (Datum.mk 2026 10 6).toTag) ∧
    hemmungZ1 argKalender ⟨2026, 4, 1⟩ ⟨2026, 9, 30⟩ ⟨2026, 9, 30⟩ (some ⟨2026, 10, 5⟩) = some (.am (Datum.mk 2026 10 5).toTag) ∧
    hemmungZ1 argKalender ⟨2026, 4, 1⟩ ⟨2026, 9, 30⟩ ⟨2026, 10, 1⟩ (some ⟨2026, 10, 9⟩) = some (.am (Datum.mk 2026 9 30).toTag) ∧
    hemmungZ1 argKalender ⟨2026, 4, 1⟩ ⟨2026, 9, 30⟩ ⟨2026, 10, 1⟩ none = some (.am (Datum.mk 2026 9 30).toTag) := by
  decide +kernel

/-- Ende am freien Tag: beide Enden (31. März bis Ende der Frist: Samstag 3. Oktober 2026 rückt auf Montag 5.); noch verwehrt,
    unmögliche Reihenfolge und Fristen vor 2015: kein Ende. -/
theorem azg_aufz_hemmung_frei :
    hemmungZ1 argKalender ⟨2026, 4, 1⟩ ⟨2026, 9, 30⟩ ⟨2026, 4, 1⟩ (some ⟨2026, 4, 4⟩) =
      some (.offen (Datum.mk 2026 10 3).toTag (Datum.mk 2026 10 5).toTag) ∧
    hemmungZ1 argKalender ⟨2026, 4, 1⟩ ⟨2026, 10, 3⟩ ⟨2026, 10, 4⟩ (some ⟨2026, 10, 9⟩) =
      some (.offen (Datum.mk 2026 10 3).toTag (Datum.mk 2026 10 8).toTag) ∧
    hemmungZ1 argKalender ⟨2026, 4, 1⟩ ⟨2026, 10, 3⟩ ⟨2026, 10, 5⟩ (some ⟨2026, 10, 9⟩) =
      some (.offen (Datum.mk 2026 10 3).toTag (Datum.mk 2026 10 7).toTag) ∧
    hemmungZ1 argKalender ⟨2026, 4, 1⟩ ⟨2026, 10, 3⟩ ⟨2026, 10, 6⟩ (some ⟨2026, 10, 9⟩) =
      some (.offen (Datum.mk 2026 10 3).toTag (Datum.mk 2026 10 5).toTag) ∧
    hemmungZ1 argKalender ⟨2026, 4, 1⟩ ⟨2026, 9, 30⟩ ⟨2026, 9, 1⟩ none = none ∧
    hemmungZ1 argKalender ⟨2026, 4, 1⟩ ⟨2026, 9, 30⟩ ⟨2026, 9, 2⟩ (some ⟨2026, 9, 1⟩) = none ∧
    hemmungZ1 argKalender ⟨2026, 4, 1⟩ ⟨2026, 3, 31⟩ ⟨2026, 3, 1⟩ (some ⟨2026, 3, 2⟩) = none ∧
    hemmungZ1 argKalender ⟨2015, 1, 1⟩ ⟨2015, 3, 31⟩ ⟨2015, 3, 31⟩ (some ⟨2015, 3, 31⟩) = some (.am (Datum.mk 2015 3 31).toTag) ∧
    hemmungZ1 argKalender ⟨2015, 1, 1⟩ ⟨2015, 1, 1⟩ ⟨2015, 1, 1⟩ (some ⟨2015, 1, 2⟩) = some (.am (Datum.mk 2015 1 2).toTag) ∧
    hemmungZ1 argKalender ⟨2014, 12, 31⟩ ⟨2015, 3, 31⟩ ⟨2015, 3, 1⟩ (some ⟨2015, 4, 1⟩) = none := by
  decide +kernel

/-- Fehlende Aufzeichnungen hemmen nur bei Unzumutbarkeit und nur Fristen ab 2008. -/
theorem azg_aufz_hemmung_fehlen :
    hemmungZ2 ⟨2008, 1, 1⟩ true .ja = .ja ∧ hemmungZ2 ⟨2026, 1, 1⟩ true .nein = .nein ∧ hemmungZ2 ⟨2026, 1, 1⟩ true .offen = .offen ∧
    hemmungZ2 ⟨2026, 1, 1⟩ false .ja = .nein ∧ hemmungZ2 ⟨2007, 12, 31⟩ true .ja = .nein := by
  decide +kernel

end AustrianLawLean.AZG.Aufzeichnungen25
