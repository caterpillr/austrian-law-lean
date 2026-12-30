import AustrianLawLean.IGL.Grenzwerte
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.Grundlagen.Wertung

/-!
# IG-L 2027: Grenzwerte, Ozon, Exposition, Alarm- und Informationsschwellen (§§ 3, 36, 37, 38, Anlagen 1 bis 5 und 7)

Fassung: RIS, geltende Fassung am 30. Dezember 2026, CC BY 4.0. Immissionsschutzgesetz – Luft 2027 (IG-L 2027, BGBl. I Nr. 125/2026, Gesetzesnummer `20013372`): § 3 (`NOR40283347`), § 5 Abs 1 (`NOR40283349`), § 36 (`NOR40283380`), § 37 (`NOR40283381`), § 38 (`NOR40283382`), Anl. 1 (`NOR40283400`), Anl. 2 (`NOR40283401`), Anl. 3 (`NOR40283402`), Anl. 4 (`NOR40283403`), Anl. 5 (`NOR40283404`), Anl. 7 (`NOR40283406`). Kundgemacht am 28. Dezember 2026, in Kraft seit 29. Dezember 2026 (§ 54 Abs 1).

Geltung: seit 29. Dezember 2026. Die Tabelle 1.2 ist bis zum 1. Jänner 2030 zu erreichen, die Verpflichtungen der Anlage 3 gelten ab 2030. Für Tage davor gilt das alte IG-L (`IGL.Grenzwerte.altesRechtGilt`).

Zitate:
* **§ 3 Abs 2 IG-L 2027:** „Für PM 2,5 und Stickstoffdioxid gelten in allen Gebietseinheiten für die durchschnittliche Exposition die in Anlage 3 Punkt 2 festgelegten Verpflichtungen zur Verringerung der durchschnittlichen Exposition und die in Anlage 3 Punkt 3 festgelegten Ziele für die durchschnittliche Expositionskonzentration.“
* **Anlage 1:** „Als Immissionsgrenzwert der Konzentration zum dauerhaften Schutz der menschlichen Gesundheit gelten im gesamten Bundesgebiet die Werte in nachfolgenden Tabellen.“ Punkt 1.1 heißt ‚Bis zum 11. Dezember 2026 zu erreichende Immissionsgrenzwerte‘, Punkt 1.2 ‚Bis zum 1. Jänner 2030 zu erreichende Immissionsgrenzwerte‘. Fußnote **** zum Stickstoffdioxid-Jahresmittel von 30 µg/m³ (Tabelle 1.1): „Der Immissionsgrenzwert von 30 µg/m 3 ist einzuhalten.“ „Die Toleranzmarge beträgt 5 µg/m 3.“
* **Anlage 7 lit a:** „Eine Überschreitung einer Luftqualitätsnorm liegt unter Berücksichtigung der festgelegten Überschreitungsmöglichkeiten dann vor, wenn bei einer Luftqualitätsnorm auch nur ein Messwert oder ein errechneter Wert numerisch größer als die Luftqualitätsnorm ist.“ „Ein Messwert ist dann größer als die Luftqualitätsnorm, wenn die letzte Stelle der Luftqualitätsnorm um die Ziffer „1“ überschritten wird; sind die Messwerte um eine Stelle genauer angegeben, ist die Luftqualitätsnorm überschritten, wenn diese Stelle größer/gleich der Ziffer „5“ ist.“
* **Anlage 2 Fußnote **:** „Bis zum 1. Januar 2030 darf der Wert von 120 μg/m 3 an höchstens 25 Tagen im Kalenderjahr überschritten werden, gemittelt über drei Jahre.“
* **Anlage 3:** „Ab dem Jahr 2030 darf der AEI folgende Werte nicht überschreiten:“ für PM2,5 „wenn der 10 Jahre zuvor errechnete AEI < 10,0 μg/m 3 betrug: einen Wert, der 10% niedriger ist als der 10 Jahre zuvor errechnete AEI, oder 8,5 μg/m 3, je nachdem, welcher Wert niedriger ist, es sei denn, der AEI entspricht bereits maximal dem Ziel für die durchschnittliche Expositionskonzentration gegenüber PM 2,5 gemäß Punkt 3 Z 1;“ und für NO2 „wenn der 10 Jahre zuvor errechnete AEI < 20,0 μg/m 3 betrug: einen Wert, der 15% niedriger ist als der 10 Jahre zuvor errechnete AEI, oder 15,0 μg/m 3, je nachdem, welcher Wert niedriger ist, es sei denn, der AEI entspricht bereits maximal dem Ziel für die durchschnittliche Expositionskonzentration gegenüber NO 2 gemäß Punkt 3 Z 2;“. Die Ziele des Punktes 3 sind „PM 2,5: 5 µg/m 3;“ und „NO 2: 10 µg/m 3.“
* **Anlage 4:** „Die Werte für Schwefeldioxid und Stickstoffdioxid sind als MW1 über drei aufeinanderfolgende Stunden und die Werte für PM 10 und PM 2,5 als Tagesmittelwerte an drei aufeinanderfolgenden Tagen an Standorten zu messen, die für die Luftqualität in einem Bereich von mindestens 100 km 2 oder im gesamten Gebiet repräsentativ sind, je nachdem, welche Fläche kleiner ist.“ „Die Werte für Ozon sind über eine Stunde zu messen; für die Zwecke der Durchführung von § 37 muss die Überschreitung des Schwellenwerts drei aufeinanderfolgende Stunden lang gemessen oder vorhergesagt werden.“
* **§ 36 Abs 1 Satz 1:** „Der Landeshauptmann hat bei Überschreitung einer Alarm- oder Informationsschwelle gemäß Anlage 4 oder, wenn aufgrund von Modellierungsanwendungen oder anderen Prognoseinstrumenten von einer Überschreitung auszugehen ist, die Bevölkerung unverzüglich über das Vorliegen oder die Vorhersage dieser Überschreitung zu informieren.“
* **§ 37 Abs 1:** „Besteht in einem Untersuchungsgebiet die Gefahr, dass die Luftschadstoffwerte die in Anlage 4 festgelegten Alarmschwellen überschreiten, hat“ 1. „für PM 2,5, PM 10 oder Ozon der Landeshauptmann,“ 2. „für Schwefeldioxid oder Stickstoffdioxid der Bundesminister für Land- und Forstwirtschaft, Klima- und Umweltschutz, Regionen und Wasserwirtschaft“ einen Aktionsplan festzulegen. **Abs 4:** „Von der Erstellung eines Aktionsplans gemäß Abs. 1 für Ozon kann abgesehen werden, wenn unter Berücksichtigung der geografischen, meteorologischen und wirtschaftlichen Bedingungen kein nennenswertes Potenzial zur Minderung der Gefahr, der Dauer oder des Ausmaßes einer Überschreitung der Alarmschwelle für Ozon besteht.“
* **§ 38 Abs 1:** „Im Falle der Überschreitung einer Alarmschwelle gemäß Anlage 4 oder, wenn aufgrund von Modellierungsanwendungen oder anderen Prognoseinstrumenten von einer Überschreitung auszugehen ist, hat der Landeshauptmann die entsprechend dem Ausmaß der Belastung erforderlichen Maßnahmen eines Aktionsplans gemäß § 37 durch Verordnung oder Bescheid in Kraft zu setzen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfrage am 30. Dezember 2026 (`tools/ris.py judikatur`, Norm und Suchworte ‚IG-L 2027‘): VwGH und VfGH, nur Rechtssätze, je 0 Treffer; LVwG Norm 0, Suchworte 4 Treffer, alle vor dem Inkrafttreten entschieden und nicht ausgewertet; OGH nicht abgefragt.

Das Gesetz ist seit 29. Dezember 2026 in Kraft. Zu seinen Grenzwerten, Schwellen und Aktionsplänen ist keine Entscheidung ausgewertet; die Rundungsregel der Anlage 7 lit a gleicht im Wortlaut jener der Anlage 6 lit a des alten IG-L (dort ‚Immissionsgrenzwert‘ und ‚Toleranzmargen‘, hier ‚Luftqualitätsnorm‘), dafür übernimmt das Modell `IGL.Grenzwerte.ueberschreitet`.

## Spannungen

### Toleranzmarge beim Stickstoffdioxid-Jahresmittel
**Art:** Ergänzung.
**Wortlaut:** Anlage 1 Punkt 1.1 Fußnote ****: der Grenzwert von 30 µg/m³ ist einzuhalten, die Toleranzmarge beträgt 5 µg/m³; Anlage 7 lit a nennt nur noch die Überschreitungsmöglichkeiten, keine Toleranzmargen, und § 2 definiert die Toleranzmarge nicht.
**Rechtsprechung:** Keine zum neuen Gesetz ausgewertet.
**Modell:** `IGL2027.Grenzwerte.no2Jahresmittel` sagt bis 30 `nein`, über 35 `ja`, dazwischen `offen`. Ab 2030 ist die Marge ohne Bedeutung, weil der Wert von 20 der Tabelle 1.2 strenger ist.

**Weitere Wortlautfragen:**
* Nach dem 1. Jänner 2030 nennt Anlage 1 beide Tabellen. Beim Schwefeldioxid-Tagesmittel erlaubt Tabelle 1.2 an 18 Tagen über 50 µg/m³, Tabelle 1.1 keinen Tag über 120 µg/m³. Ob beide gelten (ein erreichter Grenzwert darf nach § 2 Abs 10 nicht mehr überschritten werden) oder 1.2 die Tabelle 1.1 ersetzt, sagt der Text nicht; verletzt ein Wert nur 1.1, gibt das Modell `offen`.
* Während einer Fristerstreckung nach § 5 sagt das Gesetz nicht, was an die Stelle des Wertes der Tabelle 1.2 tritt; verletzt ein Wert nur diesen, gibt das Modell `offen`.
* Anlage 4 verlangt für Ozon drei aufeinanderfolgende Stunden nur ‚für die Zwecke der Durchführung von § 37‘; ob das auch für § 38 gilt, sagt der Text nicht.
* § 2 Abs 9 zählt auch die Verpflichtungen zur Verringerung der Exposition zu den Luftqualitätsnormen. Wie die Rundungsregel der Anlage 7 auf einen errechneten AEI-Höchstwert anzuwenden ist, sagt der Text nicht; das Modell vergleicht die Zahlen ungerundet.

## Befunde

* **Ein Messwert genau auf dem Grenzwert überschreitet nicht (`igl27_gleich_keine_ueberschreitung`).**
* **Die Alarmschwelle verlangt Dauer (`igl27_alarm_dauer`):** bei Schwefel- und Stickstoffdioxid drei aufeinanderfolgende Stunden, bei Feinstaub drei aufeinanderfolgende Tage; die Informationsschwelle schon einen Wert. Wer eine Alarmschwelle überschreitet, hat auch die Informationsschwelle überschritten (`igl27_alarm_impliziert_information`).
* **Ab 2030 zählt beim Stickstoffdioxid-Jahresmittel der Wert 20 (`igl27_no2_jahresmittel`).**

**Annahmen:** (1) Messwerte sind Eingaben in der Einheit der letzten Stelle des Grenzwerts, um eine Stelle genauere in Zehnteln dieser Einheit. (2) Die Zahl der Überschreitungen je Kalenderjahr wird je Tabelle als Eingabe gezählt, weil die Schwellen verschieden sind. (3) Bei den Ozonzielwerten liefert der Aufrufer die Werte der letzten aufeinanderfolgenden gültigen Jahre; bis 2029 gilt die Zahl 25 (‚bis zum 1. Januar 2030‘, Lesart: nach dem letzten Jahr des Mittels). (4) Für die Jahre 2030 bis 2032 darf beim Referenz-AEI das Jahr 2020 ausgenommen werden; der Referenzwert ist Eingabe in Zehntel µg/m³. (5) Die Werte zu den Alarm- und Informationsschwellen sind ganze µg/m³ und überschreiten erst, wenn sie größer als die Schwelle sind; die Rundungsregel für genauere Messwerte wird dort nicht angewendet. (6) Ob eine Fristerstreckung nach § 5 gewährt ist und das Jahr umfasst, ist Eingabe.

## Mutationstest

Geprüft am 30. Dezember 2026 mit `tools/mutiere.py`: 412 gültige Mutanten, 403 getötet, 9 überlebt, alle ohne Wirkung: an den Stufengrenzen des AEI (10,0, 12,0 und 20,0 µg/m³) liefern beide Zweige denselben Wert, und jeder Kennwert der Tabelle 1.1 steht auch in Tabelle 1.2. `messwertUeber`, `kritischUeber` und `igl27_gleich_keine_ueberschreitung` haben keinen gültigen Mutanten (sie reichen an `IGL.Grenzwerte.ueberschreitet` durch).

## Nicht modelliert

* Die Beurteilungsschwellen der Anlage 6: Sie bestimmen nur, mit welchem Verfahren gemessen wird (Verordnung nach § 6). Die Berechnung des AEI selbst und der Abzug natürlicher Quellen (Anlage 3 Punkt 1), die langfristigen Ozonziele bis 2050 (Anlage 2 Punkt 3), die Mittelungsregeln der Anlage 7 lit b und c (Messtechnik), die §§ 1, 2 (Ziele, Begriffe), 4 (Pflichten der Behörden), das Verfahren der Fristerstreckung nach § 5 (nur die gewährte Erstreckung ist Eingabe), 6 bis 9, 14, 15, 39, 40, 42 (Messnetz, Daten, Berichte), 36 Abs 2 bis 4, 37 Abs 5 bis 8, 38 Abs 2 und 3 (Inhalt, Verfahren, Information).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 3, 36, 37, 38 und Anlagen 1 bis 5 und 7 IG-L 2027 | `igl27_alarm_impliziert_information`, `igl27_alarm_dauer`, `igl27_no2_jahresmittel`, `igl27_gleich_keine_ueberschreitung`, `igl27_aei_grenzen`

namespace AustrianLawLean.IGL2027.Grenzwerte

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.IGL.Grenzwerte (Genauigkeit ueberschreitet)
open AustrianLawLean.Grundlagen.Fristende (Ende endeAvgOderArt5)

/-- Die Kennwerte der Anlage 1 (Schadstoff und Mittelungszeitraum).

@key anl1/s1/satz1
@key anl1/s1/satz2 -/
inductive Kennwert where
  | so2Mw1 | so2Tmw | so2Jmw
  | coMw8 | coTmw
  | no2Mw1 | no2Tmw | no2Jmw
  | pm10Tmw | pm10Jmw
  | pm25Tmw | pm25Jmw
  | bleiJmw | benzolJmw | arsenJmw | cadmiumJmw | nickelJmw | bapJmw
  deriving DecidableEq, Repr

/-- Ein Grenzwert: Zahl in der Einheit der letzten angegebenen Stelle (`zehntel`: die Einheit ist ein Zehntel der Tabelleneinheit) und die im Kalenderjahr zulässigen Überschreitungen. -/
structure Grenzwert where
  zahl : Nat
  zehntel : Bool
  zulaessig : Nat
  deriving DecidableEq, Repr

/-- Tabelle 1.1 (bis zum 11. Dezember 2026 zu erreichen); `none`: die Tabelle nennt für diesen Kennwert nichts.

@key anl1/s1/satz3 -/
def tabelle11 : Kennwert → Option Grenzwert
  | .so2Mw1 => some ⟨350, false, 24⟩
  | .so2Tmw => some ⟨120, false, 0⟩
  | .coMw8 => some ⟨10, false, 0⟩
  | .no2Mw1 => some ⟨200, false, 18⟩
  | .no2Jmw => some ⟨30, false, 0⟩
  | .pm10Tmw => some ⟨50, false, 25⟩
  | .pm10Jmw => some ⟨40, false, 0⟩
  | .pm25Jmw => some ⟨25, false, 0⟩
  | .bleiJmw => some ⟨5, true, 0⟩
  | .benzolJmw => some ⟨5, false, 0⟩
  | .arsenJmw => some ⟨6, false, 0⟩
  | .cadmiumJmw => some ⟨5, false, 0⟩
  | .nickelJmw => some ⟨20, false, 0⟩
  | .bapJmw => some ⟨1, false, 0⟩
  | .so2Jmw => none
  | .coTmw => none
  | .no2Tmw => none
  | .pm25Tmw => none

/-- Tabelle 1.2 (bis zum 1. Jänner 2030 zu erreichen): Die Spalte MW1 erlaubt drei, die Spalte TMW 18 Überschreitungen im Kalenderjahr.

@key anl1/s1/satz5 -/
def tabelle12 : Kennwert → Option Grenzwert
  | .so2Mw1 => some ⟨350, false, 3⟩
  | .so2Tmw => some ⟨50, false, 18⟩
  | .so2Jmw => some ⟨20, false, 0⟩
  | .coMw8 => some ⟨10, false, 0⟩
  | .coTmw => some ⟨4, false, 18⟩
  | .no2Mw1 => some ⟨200, false, 3⟩
  | .no2Tmw => some ⟨50, false, 18⟩
  | .no2Jmw => some ⟨20, false, 0⟩
  | .pm10Tmw => some ⟨45, false, 18⟩
  | .pm10Jmw => some ⟨20, false, 0⟩
  | .pm25Tmw => some ⟨25, false, 18⟩
  | .pm25Jmw => some ⟨10, false, 0⟩
  | .bleiJmw => some ⟨5, true, 0⟩
  | .benzolJmw => some ⟨34, true, 0⟩
  | .arsenJmw => some ⟨60, true, 0⟩
  | .cadmiumJmw => some ⟨50, true, 0⟩
  | .nickelJmw => some ⟨20, false, 0⟩
  | .bapJmw => some ⟨10, true, 0⟩

/-- Anlage 7 lit a: Ist der Messwert größer als der Grenzwert? `m` in der Einheit der letzten Stelle des Grenzwerts (bei `.eineStelleMehr` in Zehnteln davon).

@key anl7/lita/satz1
@key anl7/lita/satz2 -/
def messwertUeber (w : Grenzwert) (m : Nat) (gen : Genauigkeit) : Bool := ueberschreitet w.zahl m gen

/-- Die Kennwerte, die einen Jahresmittelwert meinen: Die Zahl der Überschreitungen ist dort 0 oder 1. -/
def istJahresmittel : Kennwert → Bool
  | .so2Jmw => true
  | .no2Jmw => true
  | .pm10Jmw => true
  | .pm25Jmw => true
  | .bleiJmw => true
  | .benzolJmw => true
  | .arsenJmw => true
  | .cadmiumJmw => true
  | .nickelJmw => true
  | .bapJmw => true
  | _ => false

/-- § 5 Abs 1: Für PM 2,5, PM 10, Stickstoffdioxid, Benzol und Benzo(a)pyren der Tabelle 1.2 kann die Frist auf Antrag erstreckt werden. -/
def erstreckbar : Kennwert → Bool
  | .pm25Tmw => true
  | .pm25Jmw => true
  | .pm10Tmw => true
  | .pm10Jmw => true
  | .no2Mw1 => true
  | .no2Tmw => true
  | .no2Jmw => true
  | .benzolJmw => true
  | .bapJmw => true
  | _ => false

/-- Sind die Zahlen möglich? Ein Jahresmittel überschreitet höchstens einmal im Jahr. Wo beide Tabellen einen Wert nennen, ist der der Tabelle 1.2 nie höher: Jede Überschreitung des Wertes aus 1.1 ist auch eine des Wertes aus 1.2 (`ueber11 ≤ ueber12`). -/
def eingabenMoeglich (kw : Kennwert) (ueber11 ueber12 : Nat) : Bool :=
  (!istJahresmittel kw || (decide (ueber11 ≤ 1) && decide (ueber12 ≤ 1))) &&
    (!((tabelle11 kw).isSome && (tabelle12 kw).isSome) || decide (ueber11 ≤ ueber12))

/-- Ist im Kalenderjahr `jahr` ein Grenzwert der Anlage 1 überschritten? `ueber11` und `ueber12` sind die Zahlen der Überschreitungen der Werte der jeweiligen Tabelle im Jahr (bei Jahresmittelwerten 0 oder 1). `fristErstreckt`: Die Europäische Kommission hat für Schadstoff und Gebiet eine Fristerstreckung gewährt, die das Jahr umfasst (§ 5).

Ab 2030 ist das Ergebnis `offen`, wenn nur der Wert der Tabelle 1.1 verletzt ist (die Lesarten ‚beide Tabellen‘ und ‚1.2 ersetzt 1.1‘ gehen auseinander) oder wenn die Frist erstreckt ist und nur der Wert der Tabelle 1.2 verletzt ist.

`none`: unmögliche Zahlen (`eingabenMoeglich`); für den Kennwert gilt in diesem Jahr kein Wert; Jahre vor 2027 (vom 29. bis 31. Dezember 2026 gilt schon das neue Gesetz, ein Jahreswert 2026 wird hier nicht beurteilt); oder es ist der Stickstoffdioxid-Jahresmittelwert, den `no2Jahresmittel` beurteilt.

@key p5/abs1 -/
def jahrUeberschritten (jahr : Nat) (kw : Kennwert) (ueber11 ueber12 : Nat) (fristErstreckt : Bool) : Option Wertung :=
  if jahr < 2027 || kw = .no2Jmw || !eingabenMoeglich kw ueber11 ueber12 then none
  else
    let a := (tabelle11 kw).map fun w => decide (w.zulaessig < ueber11)
    if jahr < 2030 then a.map Wertung.ofBool
    else
      let erstreckt := fristErstreckt && erstreckbar kw
      let nur12 : Wertung := if erstreckt then .offen else .ja
      match a, (tabelle12 kw).map fun w => decide (w.zulaessig < ueber12) with
      | some true, some true => some .ja
      | some true, some false => some .offen
      | some false, some true => some nur12
      | some false, some false => some .nein
      | some x, none => some (Wertung.ofBool x)
      | none, some true => some nur12
      | none, some false => some .nein
      | none, none => none

/-- Der Jahresmittelwert von Stickstoffdioxid in µg/m³: In den Jahren 2027 bis 2029 ist bei mehr als 30 und höchstens 35 µg/m³ offen, ob die Toleranzmarge die Überschreitung ausschließt; ab 2030 gilt der strengere Wert 20 der Tabelle 1.2. Ist die Frist erstreckt (§ 5), ist ab 2030 bei mehr als 20 und höchstens 35 µg/m³ offen.

@key anl1/s1/satz4 -/
def no2Jahresmittel (jahr m : Nat) (gen : Genauigkeit) (fristErstreckt : Bool) : Option Wertung :=
  if jahr < 2027 then none
  else if jahr < 2030 then
    some (if ueberschreitet 35 m gen then .ja else if ueberschreitet 30 m gen then .offen else .nein)
  else if fristErstreckt then
    some (if ueberschreitet 35 m gen then .ja else if ueberschreitet 20 m gen then .offen else .nein)
  else some (if ueberschreitet 20 m gen then .ja else .nein)

/-- Anlage 2 Punkt 2 (Zielwert für Ozon zum Schutz der Gesundheit): `tage` sind die Zahlen der Tage mit höchstem MW8 über 120 µg/m³ der letzten ein bis drei Jahre bis `letztesJahr`; eingehalten, wenn der Mittelwert höchstens 25 (bis 2029) bzw. 18 beträgt. `none`: keine oder mehr als drei Jahreswerte, oder vor 2027.

@key anl2/t1/satz2
@key anl2/t1/satz3
@key anl2/strich1
@key anl2/s1/satz1 -/
def ozonGesundheitEingehalten (letztesJahr : Nat) (tage : List Nat) : Option Bool :=
  if letztesJahr < 2027 || tage.length = 0 || 3 < tage.length then none
  else some (decide (tage.sum ≤ (if letztesJahr < 2030 then 25 else 18) * tage.length))

/-- Anlage 2 Punkt 2 (Zielwert zum Schutz der Vegetation): `aot40` sind die AOT40-Werte (µg/m³ × Stunden) von Mai bis Juli der letzten drei bis fünf Jahre; eingehalten bei einem Mittel von höchstens 18 000. `none` bei weniger als drei oder mehr als fünf Jahreswerten.

@key anl2/strich2
@key anl2/t1/satz1 -/
def ozonVegetationEingehalten (aot40 : List Nat) : Option Bool :=
  if aot40.length < 3 || 5 < aot40.length then none
  else some (decide (aot40.sum ≤ 18000 * aot40.length))

/-- Anlage 2 Punkt 3: Ist das langfristige Ziel für Ozon (bis 1. Jänner 2050) in einem Kalenderjahr erreicht? `tageUeber100`: Tage mit höchstem MW8 über 100 µg/m³; `aot40`: AOT40 von Mai bis Juli (µg/m³ × Stunden).

@key anl2/s1/satz2
@key anl2/s1/satz3 -/
def langfristzielErreicht (tageUeber100 aot40 : Nat) : Bool := decide (tageUeber100 ≤ 3) && decide (aot40 ≤ 6000)

/-- Die beiden Schadstoffe der Anlage 3. -/
inductive Expositionsstoff where
  | pm25
  | no2
  deriving DecidableEq, Repr

/-- Ziel für die durchschnittliche Expositionskonzentration (Anlage 3 Punkt 3), in Zehntel µg/m³.

@key anl3/z1/satz1
@key anl3/z2/satz1
@key anl3/z2/litb/satz3 -/
def Expositionsstoff.ziel : Expositionsstoff → Nat
  | .pm25 => 50
  | .no2 => 100

/-- Anlage 3 Punkt 2: der höchste zulässige AEI in Tausendstel µg/m³, errechnet aus dem AEI von vor zehn Jahren (`ref`, Zehntel µg/m³).

@key anl3/z1/lita
@key anl3/z1/litb
@key anl3/z1/litc
@key anl3/z2/lita
@key anl3/z2/litb/satz1 -/
def aeiHoechstwert : Expositionsstoff → Nat → Nat
  | .pm25, ref => if ref < 100 then min (ref * 90) 8500 else if ref < 120 then min (ref * 85) 9000 else ref * 75
  | .no2, ref => if ref < 200 then min (ref * 85) 15000 else ref * 75

/-- Ist die Verpflichtung zur Verringerung der durchschnittlichen Exposition eingehalten? `aktuell` und `ref` (der zehn Jahre zuvor errechnete AEI) in Zehntel µg/m³. Vor 2030 (`none`) besteht sie noch nicht. Ist der AEI unter dem Ziel, gilt nach lit a die Ausnahme ‚es sei denn‘.

@key 20013372/anl3/t1/satz5
@key anl3/t1/satz6
@key p3/abs2 -/
def aeiEingehalten (jahr : Nat) (s : Expositionsstoff) (ref aktuell : Nat) : Option Bool :=
  if jahr < 2030 then none
  else some (decide (aktuell ≤ s.ziel) || decide (aktuell * 100 ≤ aeiHoechstwert s ref))

/-- Anlage 3 Punkt 1: der Jahresmittelwert ohne die Beiträge natürlicher Quellen (Zehntel µg/m³).

@key anl3/t1/satz4 -/
def ohneNatuerlicheQuellen (jahresmittel natuerlich : Nat) : Nat := jahresmittel - natuerlich

/-- Wie `aeiEingehalten`, aber aus den Jahresmitteln des Jahres und der beiden Vorjahre (Zehntel µg/m³, natürliche Quellen abgezogen): Der AEI ist ihr Mittelwert; verglichen wird die Summe mit dem Dreifachen, also ohne Rundung.

@key anl3/t1/satz3 -/
def aeiAusJahresmitteln (jahr : Nat) (s : Expositionsstoff) (ref vorvorjahr vorjahr laufend : Nat) : Option Bool :=
  if jahr < 2030 then none
  else
    let summe := vorvorjahr + vorjahr + laufend
    some (decide (summe ≤ 3 * s.ziel) || decide (summe * 100 ≤ 3 * aeiHoechstwert s ref))

/-- Kritische Werte der Anlage 5 (in µg/m³): Schwefeldioxid im Kalenderjahr und im Winterhalbjahr, Stickstoffoxide im Kalenderjahr. -/
inductive KritischerKennwert where
  | so2Jahr | so2Winter | noxJahr
  deriving DecidableEq, Repr

/-- Anlage 5.

@key anl5/t1/satz1
@key anl5/z1
@key anl5/z2 -/
def kritischerWert : KritischerKennwert → Nat
  | .so2Jahr => 20
  | .so2Winter => 20
  | .noxJahr => 30

/-- Ist der kritische Wert überschritten? Messwert wie bei `messwertUeber`. -/
def kritischUeber (k : KritischerKennwert) (m : Nat) (gen : Genauigkeit) : Bool := ueberschreitet (kritischerWert k) m gen

/-- Die Schadstoffe der Anlage 4. -/
inductive Alarmstoff where
  | so2 | no2 | pm25 | pm10 | ozon
  deriving DecidableEq, Repr

/-- Alarmschwelle der Anlage 4 (µg/m³): Schwefeldioxid und Stickstoffdioxid Stundenmittel, Feinstaub Tagesmittel, Ozon Stundenmittel.

@key anl4/t1/satz3 -/
def alarmschwelle : Alarmstoff → Nat
  | .so2 => 350
  | .no2 => 200
  | .pm25 => 50
  | .pm10 => 90
  | .ozon => 240

/-- Informationsschwelle der Anlage 4.

@key anl4/t1/satz5
@key anl4/t1/satz6 -/
def informationsschwelle : Alarmstoff → Nat
  | .so2 => 275
  | .no2 => 150
  | .pm25 => 50
  | .pm10 => 90
  | .ozon => 180

/-- Wie viele aufeinanderfolgende Messwerte (Stunden bzw. Tage) die Alarmschwelle verlangt; bei Ozon einen.

@key anl4/t1/satz1
@key anl4/t1/satz2 -/
def alarmDauer : Alarmstoff → Nat
  | .ozon => 1
  | _ => 3

/-- Gibt es in der Reihe `n` aufeinanderfolgende Werte über `schwelle`? -/
def folgeUeber (schwelle n : Nat) : List Nat → Bool
  | [] => n == 0
  | w :: ws => (decide (n ≤ (w :: ws).length) && ((w :: ws).take n).all (fun x => decide (schwelle < x))) || folgeUeber schwelle n ws

/-- Ist die Alarmschwelle überschritten? `werte` ist die zeitlich geordnete Reihe der Stundenmittel (SO₂, NO₂, Ozon) oder Tagesmittel (Feinstaub). -/
def alarmUeberschritten (s : Alarmstoff) (werte : List Nat) : Bool := folgeUeber (alarmschwelle s) (alarmDauer s) werte

/-- Die Überschreitung für die Zwecke des § 37: bei Ozon drei aufeinanderfolgende Stunden, sonst wie `alarmUeberschritten`.

@key anl4/t1/satz2 -/
def alarmFuerAktionsplan (s : Alarmstoff) (werte : List Nat) : Bool := folgeUeber (alarmschwelle s) 3 werte

/-- Ist die Informationsschwelle überschritten? Ein Wert über der Schwelle genügt.

@key anl4/t1/satz4 -/
def informationUeberschritten (s : Alarmstoff) (werte : List Nat) : Bool := werte.any (fun w => decide (informationsschwelle s < w))

/-- § 36 Abs 1: Der Landeshauptmann informiert bei Überschreitung einer Alarm- oder Informationsschwelle oder deren Vorhersage. Die Alarmschwelle ist nie niedriger als die Informationsschwelle, deshalb genügt die Prüfung der zweiten (Satz `igl27_alarm_impliziert_information`).

@key p36/abs1/satz1 -/
def informationsPflicht (s : Alarmstoff) (werte : List Nat) (vorhergesagt : Bool) : Bool :=
  informationUeberschritten s werte || vorhergesagt

/-- § 36 Abs 1 Satz 2: Sobald die Schwellen nicht mehr überschritten werden, ist darüber zu informieren; `true` je Messstelle heißt: dort noch überschritten.

@key p36/abs1/satz2 -/
def entwarnung (nochUeberschritten : List Bool) : Bool := nochUeberschritten.all (fun b => !b)

/-- § 37 Abs 1: Wer den Aktionsplan festzulegen hat. -/
inductive Behoerde where
  | landeshauptmann
  | bundesminister
  deriving DecidableEq, Repr

/-- § 37 Abs 1 Z 1 und 2.

@key p37/abs1/z1
@key p37/abs1/z2 -/
def aktionsplanZustaendig : Alarmstoff → Behoerde
  | .so2 => .bundesminister
  | .no2 => .bundesminister
  | _ => .landeshauptmann

/-- § 37 Abs 3: Müssen die betroffenen Landeshauptleute einen gemeinsamen Aktionsplan erstellen? Nur wo der Landeshauptmann zuständig ist und das Untersuchungsgebiet mehrere Länder umfasst.

@key p37/abs3 -/
def aktionsplanGemeinsam (s : Alarmstoff) (mehrereLaender : Bool) : Bool :=
  decide (aktionsplanZustaendig s = .landeshauptmann) && mehrereLaender

/-- § 37 Abs 7: Ende der sechs Wochen für Stellungnahmen zum Entwurf eines Aktionsplans (auch einer Aktualisierung).

@key p37/abs7/satz2
@key p37/abs7/satz5 -/
def aktionsplanStellungnahmeEnde (veroeffentlicht : Datum) : Ende := endeAvgOderArt5 (Datum.plusTage veroeffentlicht 42)

/-- Folge der Gefahr einer Überschreitung einer Alarmschwelle. -/
inductive Aktionsplanfolge where
  | festzulegen
  | kannAbsehen
  | offen
  | nichtGeregelt
  deriving DecidableEq, Repr

/-- § 37 Abs 1 und 4: Bei Gefahr ist ein Aktionsplan festzulegen; für Ozon kann davon abgesehen werden, wenn kein nennenswertes Potenzial besteht. Ohne Gefahr regelt § 37 nichts.

@key p37/abs1/satz1
@key p37/abs1/s1
@key p37/abs4 -/
def aktionsplan (s : Alarmstoff) (gefahr : Wertung) (keinPotenzial : Wertung) : Aktionsplanfolge :=
  match gefahr with
  | .nein => .nichtGeregelt
  | .offen => .offen
  | .ja =>
    if s = .ozon then
      match keinPotenzial with
      | .ja => .kannAbsehen
      | .nein => .festzulegen
      | .offen => .offen
    else .festzulegen

/-- § 38 Abs 1: Sind Maßnahmen eines Aktionsplans in Kraft zu setzen? Bei Überschreitung oder Vorhersage einer Alarmschwelle. Gibt es keinen Aktionsplan, ist offen, was gilt. Für Ozon ist offen, ob eine Stunde genügt (nur drei Stunden stehen fest).

@key p38/abs1 -/
def notfallmassnahmen (s : Alarmstoff) (werte : List Nat) (vorhergesagt aktionsplanVorhanden : Bool) : Wertung :=
  if alarmFuerAktionsplan s werte || vorhergesagt then (if aktionsplanVorhanden then .ja else .offen)
  else if alarmUeberschritten s werte then .offen
  else .nein

/-! ## Sätze -/

/-- Genau der Grenzwert ist keine Überschreitung, ein Zähler darüber schon; mit einer Stelle mehr ab der Ziffer 5. -/
theorem igl27_gleich_keine_ueberschreitung :
    messwertUeber ⟨50, false, 25⟩ 50 .gleich = false ∧ messwertUeber ⟨50, false, 25⟩ 51 .gleich = true ∧
    messwertUeber ⟨50, false, 25⟩ 504 .eineStelleMehr = false ∧ messwertUeber ⟨50, false, 25⟩ 505 .eineStelleMehr = true ∧
    messwertUeber ⟨34, true, 0⟩ 34 .gleich = false ∧ messwertUeber ⟨34, true, 0⟩ 35 .gleich = true := by decide

/-- Die Werte der beiden Tabellen (Auswahl), mit Zahl der zulässigen Überschreitungen. -/
theorem igl27_tabellen :
    tabelle11 .no2Jmw = some ⟨30, false, 0⟩ ∧ tabelle12 .no2Jmw = some ⟨20, false, 0⟩ ∧
    tabelle11 .pm10Tmw = some ⟨50, false, 25⟩ ∧ tabelle12 .pm10Tmw = some ⟨45, false, 18⟩ ∧
    tabelle11 .so2Mw1 = some ⟨350, false, 24⟩ ∧ tabelle12 .so2Mw1 = some ⟨350, false, 3⟩ ∧
    tabelle11 .no2Mw1 = some ⟨200, false, 18⟩ ∧ tabelle12 .no2Mw1 = some ⟨200, false, 3⟩ ∧
    tabelle11 .coTmw = none ∧ tabelle11 .so2Jmw = none := by decide

/-- PM10 im Tagesmittel: 25 Überschreitungen sind 2029 noch zulässig, 26 nicht; ab 2030 sind es nur 18 (Tabelle 1.2, Zählung über 45 µg/m³). -/
theorem igl27_jahr_pm10 :
    jahrUeberschritten 2029 .pm10Tmw 25 40 false = some .nein ∧ jahrUeberschritten 2029 .pm10Tmw 26 26 false = some .ja ∧
    jahrUeberschritten 2030 .pm10Tmw 0 18 false = some .nein ∧ jahrUeberschritten 2030 .pm10Tmw 0 19 false = some .ja ∧
    jahrUeberschritten 2030 .pm10Tmw 26 26 false = some .ja ∧ jahrUeberschritten 2027 .pm10Tmw 26 26 false = some .ja ∧
    jahrUeberschritten 2026 .pm10Tmw 99 99 false = none ∧ jahrUeberschritten 2029 .so2Jmw 1 1 false = none ∧
    jahrUeberschritten 2030 .so2Jmw 0 1 false = some .ja ∧ jahrUeberschritten 2030 .so2Jmw 0 0 false = some .nein := by decide

/-- Fristerstreckung nach § 5: Ist nur der Wert der Tabelle 1.2 verletzt, ist das Ergebnis offen; beim Wert der Tabelle 1.1 und bei Stoffen ohne Erstreckung ändert sie nichts. -/
theorem igl27_fristerstreckung :
    jahrUeberschritten 2030 .pm10Tmw 0 19 true = some .offen ∧ jahrUeberschritten 2030 .pm10Tmw 26 26 true = some .ja ∧
    jahrUeberschritten 2030 .pm25Tmw 0 19 true = some .offen ∧ jahrUeberschritten 2030 .so2Jmw 0 1 true = some .ja ∧
    jahrUeberschritten 2029 .pm10Tmw 25 40 true = some .nein ∧ jahrUeberschritten 2030 .pm10Tmw 0 18 true = some .nein ∧
    no2Jahresmittel 2030 21 .gleich true = some .offen ∧ no2Jahresmittel 2030 36 .gleich true = some .ja ∧
    no2Jahresmittel 2030 35 .gleich true = some .offen ∧ no2Jahresmittel 2030 20 .gleich true = some .nein := by decide

/-- Unmögliche Zahlen ergeben kein Ergebnis: mehr Tage über dem höheren als über dem niedrigeren Wert, oder ein Jahresmittel mit mehr als einer Überschreitung. -/
theorem igl27_unmoegliche_eingaben :
    jahrUeberschritten 2030 .pm10Tmw 26 0 false = none ∧ jahrUeberschritten 2027 .pm10Tmw 26 0 false = none ∧
    jahrUeberschritten 2030 .pm10Jmw 0 2 false = none ∧ jahrUeberschritten 2029 .pm25Jmw 2 2 false = none ∧
    jahrUeberschritten 2030 .so2Tmw 1 1 false = some .offen := by decide

/-- Welche Kennwerte Jahresmittel sind und bei welchen die Frist erstreckt werden kann, Wert für Wert. -/
theorem igl27_jahresmittel_erstreckbar :
    [Kennwert.so2Jmw, .no2Jmw, .pm10Jmw, .pm25Jmw, .bleiJmw, .benzolJmw, .arsenJmw, .cadmiumJmw, .nickelJmw, .bapJmw].all istJahresmittel = true ∧
    [Kennwert.so2Mw1, .so2Tmw, .coMw8, .coTmw, .no2Mw1, .no2Tmw, .pm10Tmw, .pm25Tmw].any istJahresmittel = false ∧
    [Kennwert.pm25Tmw, .pm25Jmw, .pm10Tmw, .pm10Jmw, .no2Mw1, .no2Tmw, .no2Jmw, .benzolJmw, .bapJmw].all erstreckbar = true ∧
    [Kennwert.so2Mw1, .so2Tmw, .so2Jmw, .coMw8, .coTmw, .bleiJmw, .arsenJmw, .cadmiumJmw, .nickelJmw].any erstreckbar = false ∧
    eingabenMoeglich .pm25Jmw 1 1 = true ∧ eingabenMoeglich .pm25Jmw 0 1 = true ∧ eingabenMoeglich .pm25Jmw 2 2 = false ∧
    eingabenMoeglich .pm25Jmw 0 2 = false ∧ eingabenMoeglich .coTmw 1 0 = true := by decide

/-- Nur der Wert der Tabelle 1.1 verletzt (ein Tag mit mehr als 120 µg/m³ Schwefeldioxid, 1.2 erlaubt 18 Tage über 50): ab 2030 offen. -/
theorem igl27_so2_beide_tabellen :
    jahrUeberschritten 2030 .so2Tmw 1 1 false = some .offen ∧ jahrUeberschritten 2030 .so2Tmw 0 18 false = some .nein ∧
    jahrUeberschritten 2030 .so2Tmw 1 19 false = some .ja ∧ jahrUeberschritten 2029 .so2Tmw 0 40 false = some .nein := by decide

/-- Stickstoffdioxid-Jahresmittel 30: nein, 31 bis 35: offen, 36: ja (2029); ab 2030: 20 nein, 21 ja. -/
theorem igl27_no2_jahresmittel :
    no2Jahresmittel 2029 30 .gleich false = some .nein ∧ no2Jahresmittel 2029 31 .gleich false = some .offen ∧
    no2Jahresmittel 2029 35 .gleich false = some .offen ∧ no2Jahresmittel 2029 36 .gleich false = some .ja ∧
    no2Jahresmittel 2030 20 .gleich false = some .nein ∧ no2Jahresmittel 2030 21 .gleich false = some .ja ∧
    no2Jahresmittel 2027 31 .gleich true = some .offen ∧ no2Jahresmittel 2026 99 .gleich false = none := by decide

/-- Ozonzielwert: 25 Tage im Mittel bis 2029, 18 ab 2030; bei nur einem Jahr genügt dieses. -/
theorem igl27_ozon :
    ozonGesundheitEingehalten 2029 [25, 25, 25] = some true ∧ ozonGesundheitEingehalten 2029 [25, 25, 26] = some false ∧
    ozonGesundheitEingehalten 2030 [18, 18, 18] = some true ∧ ozonGesundheitEingehalten 2030 [18, 18, 19] = some false ∧
    ozonGesundheitEingehalten 2030 [18] = some true ∧ ozonGesundheitEingehalten 2030 [] = none ∧
    ozonGesundheitEingehalten 2030 [1, 1, 1, 1] = none ∧ ozonGesundheitEingehalten 2026 [1] = none ∧
    ozonVegetationEingehalten [18000, 18000, 18000] = some true ∧ ozonVegetationEingehalten [18000, 18000, 18001] = some false ∧
    ozonVegetationEingehalten [1, 1] = none ∧ ozonVegetationEingehalten [1, 1, 1, 1, 1, 1] = none := by decide

/-- Die AEI-Höchstwerte an den Stufengrenzen (Tausendstel µg/m³): PM2,5 bei 9,9 → 8,5 (die Deckelung greift), bei 10,0 → 8,5, bei 11,9 → 9,0, bei 12,0 → 9,0; NO₂ bei 19,9 → 15,0, bei 20,0 → 15,0. -/
theorem igl27_aei_grenzen :
    aeiHoechstwert .pm25 99 = 8500 ∧ aeiHoechstwert .pm25 80 = 7200 ∧ aeiHoechstwert .pm25 100 = 8500 ∧
    aeiHoechstwert .pm25 119 = 9000 ∧ aeiHoechstwert .pm25 120 = 9000 ∧ aeiHoechstwert .pm25 200 = 15000 ∧
    aeiHoechstwert .no2 199 = 15000 ∧ aeiHoechstwert .no2 160 = 13600 ∧ aeiHoechstwert .no2 200 = 15000 := by decide

/-- Die Verpflichtung gilt ab 2030; die Ausnahme ‚es sei denn‘ wirkt, wenn der AEI schon beim Ziel liegt. -/
theorem igl27_aei_eingehalten :
    aeiEingehalten 2029 .pm25 80 72 = none ∧ aeiEingehalten 2030 .pm25 80 72 = some true ∧
    aeiEingehalten 2030 .pm25 80 73 = some false ∧ aeiEingehalten 2030 .pm25 53 50 = some true ∧
    aeiEingehalten 2030 .pm25 53 51 = some false ∧ aeiEingehalten 2030 .no2 160 136 = some true ∧
    aeiEingehalten 2030 .no2 160 137 = some false ∧ aeiEingehalten 2030 .no2 110 100 = some true := by decide

/-- Kritische Werte: Schwefeldioxid 20, Stickstoffoxide 30. -/
theorem igl27_kritisch :
    kritischUeber .so2Jahr 20 .gleich = false ∧ kritischUeber .so2Winter 21 .gleich = true ∧
    kritischUeber .noxJahr 30 .gleich = false ∧ kritischUeber .noxJahr 31 .gleich = true := by decide

/-- Alarm erst nach drei Werten in Folge (SO₂, NO₂, Feinstaub), bei Ozon nach einem, für § 37 nach drei. -/
theorem igl27_alarm_dauer :
    alarmUeberschritten .no2 [201, 201] = false ∧ alarmUeberschritten .no2 [201, 201, 201] = true ∧
    alarmUeberschritten .no2 [201, 201, 200, 201] = false ∧ alarmUeberschritten .so2 [351, 351, 351] = true ∧
    alarmUeberschritten .pm10 [91, 91, 91] = true ∧ alarmUeberschritten .pm25 [51, 51, 50] = false ∧
    alarmUeberschritten .ozon [241] = true ∧ alarmUeberschritten .ozon [240] = false ∧
    alarmFuerAktionsplan .ozon [241] = false ∧ alarmFuerAktionsplan .ozon [241, 241, 241] = true ∧
    informationUeberschritten .pm10 [91] = true ∧ informationUeberschritten .pm10 [90] = false ∧
    informationUeberschritten .no2 [151] = true ∧ informationUeberschritten .so2 [275] = false ∧
    informationUeberschritten .ozon [181] = true ∧ informationUeberschritten .pm25 [51] = true := by decide

/-- Langfristiges Ozonziel: höchstens 3 Tage und AOT40 höchstens 6 000. -/
theorem igl27_langfristziel :
    langfristzielErreicht 3 6000 = true ∧ langfristzielErreicht 4 0 = false ∧ langfristzielErreicht 0 6001 = false := by decide

/-- AEI aus drei Jahresmitteln: 70, 72, 74 ergeben 72; natürliche Beiträge werden vorher abgezogen. Vor 2030 keine Pflicht. -/
theorem igl27_aei_mittel :
    aeiAusJahresmitteln 2030 .pm25 80 70 72 74 = some true ∧ aeiAusJahresmitteln 2030 .pm25 80 70 72 75 = some false ∧
    aeiAusJahresmitteln 2029 .pm25 80 70 72 74 = none ∧ aeiAusJahresmitteln 2030 .pm25 53 50 50 50 = some true ∧
    aeiAusJahresmitteln 2030 .pm25 53 50 50 51 = some false ∧ ohneNatuerlicheQuellen 90 15 = 75 := by decide

/-- Gemeinsamer Aktionsplan nur bei Zuständigkeit des Landeshauptmanns und mehreren Ländern; die Stellungnahmefrist endet 42 Tage nach der Veröffentlichung. -/
theorem igl27_aktionsplan_verfahren :
    aktionsplanGemeinsam .pm10 true = true ∧ aktionsplanGemeinsam .pm10 false = false ∧ aktionsplanGemeinsam .no2 true = false ∧
    aktionsplanStellungnahmeEnde ⟨2029, 3, 1⟩ = .am (Datum.toTag ⟨2029, 4, 12⟩) := by decide +kernel

/-- Beide Tabellen der Anlage 1 vollständig, Wert für Wert. -/
theorem igl27_tabellen_vollstaendig :
    tabelle11 .so2Mw1 = some ⟨350, false, 24⟩ ∧
    tabelle11 .so2Tmw = some ⟨120, false, 0⟩ ∧
    tabelle11 .coMw8 = some ⟨10, false, 0⟩ ∧
    tabelle11 .no2Mw1 = some ⟨200, false, 18⟩ ∧
    tabelle11 .no2Jmw = some ⟨30, false, 0⟩ ∧
    tabelle11 .pm10Tmw = some ⟨50, false, 25⟩ ∧
    tabelle11 .pm10Jmw = some ⟨40, false, 0⟩ ∧
    tabelle11 .pm25Jmw = some ⟨25, false, 0⟩ ∧
    tabelle11 .bleiJmw = some ⟨5, true, 0⟩ ∧
    tabelle11 .benzolJmw = some ⟨5, false, 0⟩ ∧
    tabelle11 .arsenJmw = some ⟨6, false, 0⟩ ∧
    tabelle11 .cadmiumJmw = some ⟨5, false, 0⟩ ∧
    tabelle11 .nickelJmw = some ⟨20, false, 0⟩ ∧
    tabelle11 .bapJmw = some ⟨1, false, 0⟩ ∧
    tabelle11 .so2Jmw = none ∧
    tabelle11 .coTmw = none ∧
    tabelle11 .no2Tmw = none ∧
    tabelle11 .pm25Tmw = none ∧
    tabelle12 .so2Mw1 = some ⟨350, false, 3⟩ ∧
    tabelle12 .so2Tmw = some ⟨50, false, 18⟩ ∧
    tabelle12 .so2Jmw = some ⟨20, false, 0⟩ ∧
    tabelle12 .coMw8 = some ⟨10, false, 0⟩ ∧
    tabelle12 .coTmw = some ⟨4, false, 18⟩ ∧
    tabelle12 .no2Mw1 = some ⟨200, false, 3⟩ ∧
    tabelle12 .no2Tmw = some ⟨50, false, 18⟩ ∧
    tabelle12 .no2Jmw = some ⟨20, false, 0⟩ ∧
    tabelle12 .pm10Tmw = some ⟨45, false, 18⟩ ∧
    tabelle12 .pm10Jmw = some ⟨20, false, 0⟩ ∧
    tabelle12 .pm25Tmw = some ⟨25, false, 18⟩ ∧
    tabelle12 .pm25Jmw = some ⟨10, false, 0⟩ ∧
    tabelle12 .bleiJmw = some ⟨5, true, 0⟩ ∧
    tabelle12 .benzolJmw = some ⟨34, true, 0⟩ ∧
    tabelle12 .arsenJmw = some ⟨60, true, 0⟩ ∧
    tabelle12 .cadmiumJmw = some ⟨50, true, 0⟩ ∧
    tabelle12 .nickelJmw = some ⟨20, false, 0⟩ ∧
    tabelle12 .bapJmw = some ⟨10, true, 0⟩ := by decide

/-- Die Schwellen der Anlage 4, die kritischen Werte und die Ziele der Anlage 3. -/
theorem igl27_schwellen_vollstaendig :
    alarmschwelle .so2 = 350 ∧ alarmschwelle .no2 = 200 ∧ alarmschwelle .pm25 = 50 ∧ alarmschwelle .pm10 = 90 ∧ alarmschwelle .ozon = 240 ∧
    informationsschwelle .so2 = 275 ∧ informationsschwelle .no2 = 150 ∧ informationsschwelle .pm25 = 50 ∧ informationsschwelle .pm10 = 90 ∧
    informationsschwelle .ozon = 180 ∧ kritischerWert .so2Jahr = 20 ∧ kritischerWert .so2Winter = 20 ∧ kritischerWert .noxJahr = 30 ∧
    Expositionsstoff.ziel .pm25 = 50 ∧ Expositionsstoff.ziel .no2 = 100 ∧ alarmFuerAktionsplan .ozon [241, 241] = false := by decide

/-- Grenzen der Stufen und der Jahre: AEI 10,1 und 20,1 fallen in die obere Stufe; Ozonziel ab 2027, Vegetation auch über fünf Jahre. -/
theorem igl27_grenzjahre :
    aeiHoechstwert .pm25 101 = 8585 ∧ aeiHoechstwert .pm25 121 = 9075 ∧ aeiHoechstwert .no2 201 = 15075 ∧
    ozonGesundheitEingehalten 2027 [25] = some true ∧ ozonVegetationEingehalten [1, 1, 1, 1, 1] = some true := by decide

private theorem folgeUeber_mem (t n : Nat) (hn : 0 < n) : ∀ l, folgeUeber t n l = true → ∃ x ∈ l, t < x := by
  intro l
  induction l with
  | nil => simp [folgeUeber]; omega
  | cons w ws ih =>
    intro h
    simp only [folgeUeber, Bool.or_eq_true, Bool.and_eq_true, List.all_eq_true, decide_eq_true_eq] at h
    rcases h with ⟨_, h2⟩ | h
    · refine ⟨w, List.mem_cons_self, h2 w ?_⟩
      cases n with
      | zero => omega
      | succ k => simp
    · obtain ⟨x, hx, ht⟩ := ih h
      exact ⟨x, List.mem_cons_of_mem _ hx, ht⟩

/-- Wer eine Alarmschwelle überschreitet, überschreitet auch die Informationsschwelle. -/
theorem igl27_alarm_impliziert_information (s : Alarmstoff) (werte : List Nat)
    (h : alarmUeberschritten s werte = true) : informationUeberschritten s werte = true := by
  obtain ⟨x, hx, ht⟩ := folgeUeber_mem (alarmschwelle s) (alarmDauer s) (by cases s <;> decide) werte h
  unfold informationUeberschritten
  rw [List.any_eq_true]
  refine ⟨x, hx, decide_eq_true ?_⟩
  have : informationsschwelle s ≤ alarmschwelle s := by cases s <;> decide
  omega

/-- Information auch bei bloßer Vorhersage; Entwarnung erst, wenn keine Messstelle mehr überschreitet. -/
theorem igl27_information :
    informationsPflicht .so2 [] true = true ∧ informationsPflicht .so2 [276] false = true ∧
    informationsPflicht .so2 [275] false = false ∧
    entwarnung [false, false] = true ∧ entwarnung [false, true] = false := by decide

/-- Aktionsplan: SO₂ und NO₂ der Bundesminister, sonst der Landeshauptmann; nur für Ozon gibt es das Absehen. -/
theorem igl27_aktionsplan :
    aktionsplanZustaendig .so2 = .bundesminister ∧ aktionsplanZustaendig .no2 = .bundesminister ∧
    aktionsplanZustaendig .pm10 = .landeshauptmann ∧ aktionsplanZustaendig .ozon = .landeshauptmann ∧
    aktionsplan .pm10 .ja .ja = .festzulegen ∧ aktionsplan .ozon .ja .ja = .kannAbsehen ∧
    aktionsplan .ozon .ja .nein = .festzulegen ∧ aktionsplan .ozon .ja .offen = .offen ∧
    aktionsplan .no2 .nein .offen = .nichtGeregelt ∧ aktionsplan .no2 .offen .offen = .offen := by decide

/-- Notfallmaßnahmen: bei drei Stunden Ozon und vorhandenem Plan ja, bei nur einer Stunde offen, ohne Überschreitung und Vorhersage nein. -/
theorem igl27_notfall :
    notfallmassnahmen .ozon [241, 241, 241] false true = .ja ∧ notfallmassnahmen .ozon [241] false true = .offen ∧
    notfallmassnahmen .no2 [201, 201, 201] false false = .offen ∧ notfallmassnahmen .no2 [] true true = .ja ∧
    notfallmassnahmen .no2 [200, 200, 200] false true = .nein := by decide

/-! ## Stellen ohne Rechenregel

@nicht-modelliert p5/abs2: Vorbereitung und Übermittlung des Antrags; die Fristen (31. Jänner 2029 und 2034) binden die Behörden
@nicht-modelliert p5/abs3: Pflichten der Behörde nach gewährter Erstreckung ohne rechenbares Ergebnis
@nicht-modelliert p5/abs4: Zuständigkeit bei nur einem Untersuchungsgebiet
@nicht-modelliert p5/abs5: Mitteilungen an die Europäische Kommission
@nicht-modelliert p3/abs1: Verweis auf die Anlagen; deren Werte sind hier gerechnet, die Beurteilungsschwellen (Z 5) bestimmen nur das Messverfahren
@nicht-modelliert p3/abs3: Überwachung der Einhaltung nach der Messnetzverordnung (§ 6)
@nicht-modelliert p3/abs4: Beurteilung der Indikatoren; die Berechnung ist in `aeiAusJahresmitteln`, die Messstellen sind Messtechnik
@nicht-modelliert anl3/t1/satz1-2: Auswahl der Probenahmestellen und Mittel über die Stationen (Messtechnik); Eingabe sind die Jahresmittel der Gebietseinheit
@nicht-modelliert anl3/z2/litb/satz2: Wahlrecht, das Jahr 2020 beim Referenzwert auszunehmen; der Referenz-AEI ist Eingabe
@nicht-modelliert anl7/litb: Abkürzungen der Mittelungszeiträume
@nicht-modelliert anl7/litc: Bildung der Achtstundenwerte aus Messreihen (Messtechnik); Eingabe sind die MW8
@nicht-modelliert p36/abs2: Inhalt der Information richtet sich nach der Verordnung gemäß § 6
@nicht-modelliert p36/abs3: Verbreitungswege der Information
@nicht-modelliert p36/abs4: Berichts-, Informations- und Veröffentlichungspflichten ohne Zahl oder Frist, die ein Ergebnis hier ändert
@nicht-modelliert p37/abs2: Unterstützung durch die Länder und Ermächtigung (‚kann‘), den Plan als Verordnung zu erlassen
@nicht-modelliert p37/abs5: Inhalt des Aktionsplans (‚in Betracht zu ziehen‘, ‚gegebenenfalls‘)
@nicht-modelliert p37/abs6: ‚kann‘: Schwerpunktsetzung im Inhalt des Plans
@nicht-modelliert p37/abs7/satz1: Veröffentlichung des Entwurfs; Eingabe ist der Veröffentlichungstag
@nicht-modelliert p37/abs7/satz3-4: Berichts-, Informations- und Veröffentlichungspflichten ohne Zahl oder Frist, die ein Ergebnis hier ändert
@nicht-modelliert p37/abs8: Berichts-, Informations- und Veröffentlichungspflichten ohne Zahl oder Frist, die ein Ergebnis hier ändert
@nicht-modelliert p38/abs2: Berichts-, Informations- und Veröffentlichungspflichten ohne Zahl oder Frist, die ein Ergebnis hier ändert
@nicht-modelliert p38/abs3: Zuständigkeit zur Überwachung und sinngemäße Anwendung der Befugnisse des § 27
-/

end AustrianLawLean.IGL2027.Grenzwerte
