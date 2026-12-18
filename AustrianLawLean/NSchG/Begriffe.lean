import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.WertungSchnittstelle

/-!
# Nachtschwerarbeitsgesetz: Nachtarbeit und Nachtschwerarbeit (Art. VII NSchG)

Quelle: Nachtschwerarbeitsgesetz (NSchG), BGBl. Nr. 354/1981, Gesetzesnummer 10008502, RIS, Fassung vom 13. Dezember 2026,
CC BY 4.0. Die Artikel des Gesetzes sind römisch nummeriert (im RIS „Art. 7“ für Art. VII); dieses Modul zitiert wie das
Gesetz selbst („Art. VII“). Art. VII gilt in dieser Fassung seit 11. Jänner 2013 (kein späterer Fassungsbeginn kundgemacht,
Abfrage mit `--datum 2028-01-01`).

* **Art. VII Abs. 1 NSchG** (`NOR40144613`): „Nachtarbeit im Sinne dieses Bundesgesetzes leistet ein Arbeitnehmer, der in der
  Zeit zwischen 22 Uhr und 6 Uhr mindestens sechs Stunden arbeitet, sofern nicht in die Arbeitszeit regelmäßig und in
  erheblichem Umfang Arbeitsbereitschaft fällt.“
* **Art. VII Abs. 2 NSchG** (`NOR40144613`, gekürzt): „Nachtschwerarbeit leistet ein Arbeitnehmer im Sinne des Abs. 1, der unter
  einer der folgenden Bedingungen arbeitet: 1. a) in Bergbaubetrieben ausschließlich oder überwiegend unter Tage, […] 2. bei
  den Organismus besonders belastender Hitze. […] 3. bei überwiegendem Aufenthalt in begehbaren Kühlräumen, wenn die
  Raumtemperatur niedriger als –21 Grad Celsius ist, oder wenn der Arbeitsablauf einen ständigen Wechsel zwischen solchen
  Kühlräumen und sonstigen Arbeitsräumen erfordert; 4. bei andauernd starkem Lärm, sofern ein Schallpegelwert von 85 dB (A),
  oder bei nicht andauerndem Lärm, sofern ein wirkungsäquivalenter Pegelwert überschritten wird; 5. bei Verwendung von
  Arbeitsgeräten, Maschinen und Fahrzeugen, die durch gesundheitsgefährdende Erschütterung auf den Körper einwirken; 6. wenn
  regelmäßig und mindestens während vier Stunden der Arbeitszeit Atemschutzgeräte (Atemschutz-, Filter- oder Behältergeräte)
  oder während zwei Stunden Tauchgeräte getragen werden müssen; 7. bei Arbeit an Bildschirmarbeitsplätzen […], sofern die
  Arbeit mit dem Bildschirmgerät und die Arbeitszeit an diesem Gerät für die gesamte Tätigkeit bestimmend sind. […]
  8. bei ständigem gesundheitsschädlichen Einwirken von inhalativen Schadstoffen, die zu einer Berufskrankheit im Sinne der
  Anlage 1 zum Allgemeinen Sozialversicherungsgesetz führen können; 9. feuerungstechnische Spezial-Bauarbeiten in heißen
  Öfen; 10. wenn schwere körperliche Arbeit bei gleichzeitiger besonders belastender Hitzeexposition geleistet wird, […].
  Schwere körperliche Arbeit ist gegeben, wenn bei einer achtstündigen Arbeitszeit mindestens 2000 Arbeitskilokalorien
  verbraucht werden; 11. bei der optischen Endkontrolle der angeregten Bildröhre, sofern diese Tätigkeit für die
  Gesamttätigkeit bestimmend ist.“
* **Art. VII Abs. 4 NSchG** (`NOR40144613`): „Nachtschwerarbeit leisten auch Arbeitnehmer/innen der Feuerwehr, die in der Zeit
  zwischen 22 Uhr und 6 Uhr mindestens sechs Stunden Einsätze oder Arbeitsbereitschaft für Einsätze im Schichtdienst leisten,
  wenn es sich dabei um die Haupttätigkeit der Arbeitnehmer/innen handelt. Dies gilt abweichend von Abs. 1 auch dann, wenn in
  die Arbeitszeit regelmäßig und in erheblichem Umfang Arbeitsbereitschaft fällt.“

## Rechtsprechung

Abgefragt (RIS, 13. 12. 2026): `NSchG ArtVII`, `NSchG ArtX`, `NSchG ArtXI` bei Justiz und Vwgh, jeweils mit Text der Rechtssätze.

* **VwGH Ra 2019/11/0191, 8. 10. 2020** (`ECLI:AT:VWGH:2020:RA2019110191.L02`): »Gemäß Art. VII Abs. 4 NSchG 1981 (insbesondere
  dessen zweiten Satz) sind auch Zeiten der Arbeitsbereitschaft sowohl für die Berechnung der sechsstündigen Tätigkeit
  zwischen 22 Uhr und 6 Uhr als auch für die Frage, ob die Tätigkeit im Rahmen der Feuerwehr als Haupttätigkeit anzusehen
  ist, zu berücksichtigen. Dabei hat die (bloße) Rufbereitschaft […] nach den Materialien […] außer Betracht zu bleiben.«
  Im Modell zählt die Eingabe `feuerwehrNachtschwerarbeit` die Minuten des Dienstplans (Einsatz und Arbeitsbereitschaft),
  nicht die Rufbereitschaft; das ist die Umsetzung der Aussage, kein eigener Satz.
* **VwGH Ra 2019/11/0191** (`ECLI:AT:VWGH:2020:RA2019110191.L01`): Ob es um die Haupttätigkeit geht, ist bei nur einem
  Arbeitsverhältnis danach zu beurteilen, »in welchem Verhältnis die Tätigkeiten für die Feuerwehr zu den anderen Tätigkeiten
  im Rahmen dieser Beschäftigung standen«. Die Haupttätigkeit ist daher im Modell eine Wertung (`Wertung`), keine Zahl.
* **VwGH Ra 2019/11/0191** (`ECLI:AT:VWGH:2020:RA2019110191.L03`): Es kommt nicht darauf an, ob die Arbeitsbereitschaft
  »permanent« gegeben war, sondern in welchem Ausmaß sie im Rahmen der Feuerwehr (fallbezogen nach 22:00 Uhr) bestand.
* **OGH RS0125486** (10ObS128/09k; `ECLI:AT:OGH0002:2009:RS0125486`): »Im Hinblick darauf, dass der „Arbeitsablauf“ einen
  „ständigen“ Wechsel erfordern muss, damit Schwerarbeit gegeben ist, bedeutet dies, dass der Wechsel zwischen
  Tiefkühlräumen und sonstigen Arbeitsräumen bestimmend für den Arbeitsablauf ist, also zumindest sehr häufig vorkommt.«
  (Zu Z 3; Anlass war § 4 Abs 3 APG, daher „Schwerarbeit“.) Im Modell ist der „ständige Wechsel“ Eingabe der Wertung
  `Belastungen.z3Kuehlraum`.
* **OGH RS0051351** (8ObA225/94 u. a.; `ECLI:AT:OGH0002:1994:RS0051351`): »Arbeitsbereitschaft ist der Aufenthalt an einem vom
  Arbeitgeber bestimmten Ort mit der Bereitschaft zur jederzeitigen Aufnahme der Arbeitsleistung im Bedarfsfall.« Quelle für
  den Begriff der Arbeitsbereitschaft in Abs 1; ob sie „regelmäßig und in erheblichem Umfang“ in die Arbeitszeit fällt, sagt
  der Rechtssatz nicht, das ist die Wertung `bereitschaftErheblich`.
* **VwGH 2011/11/0196, 24. 7. 2013** (`ECLI:AT:VWGH:2013:2011110196.X02`): »Die Beurteilung, ob Nachtschwerarbeit vorliegt,
  setzt im Einzelfall detaillierte Feststellungen voraus, aus denen sich die zu beurteilende Tätigkeit sowohl quantitativ
  als auch qualitativ einschätzen lässt.« (Zu Z 7 Bildschirmarbeit.) Darum sind Z 7 und die übrigen Belastungen ohne Zahl
  Wertungen des Aufrufers.

## Befunde

* **Eine Schicht unter sechs Stunden ist nie Nachtarbeit (`unter_sechs_stunden_keine_nachtarbeit`):** Für jeden Beginn und jede
  Dauer unter 360 Minuten liefert `nachtarbeit` `nein`, gleich wie die Wertung der Arbeitsbereitschaft ausfällt. Die
  Nachtminuten einer Schicht sind höchstens so viele wie ihre Dauer (`nachtMinuten_le`) und wiederholen sich mit dem Tag
  (`nachtMinuten_beginn_periodisch`).
* **Auf die Minute genau (`nachtarbeit_grenzen`):** Eine Schicht von 0:00 bis 6:00 Uhr (360 Nachtminuten) ist Nachtarbeit, eine
  von 0:01 bis 6:01 Uhr (359 Nachtminuten) nicht; 20:00 bis 4:00 Uhr (360) ja, 20:00 bis 3:59 Uhr (359) nein.
* **Feuerwehr: feststehende Mängel schlagen die offene Haupttätigkeit (`feuerwehr_grenzen`):** Unter 360 Dienstminuten oder
  ohne Schichtdienst ist das Ergebnis `nein`, auch wenn die Haupttätigkeit offen ist; Arbeitsbereitschaft schadet bei der Feuerwehr
  nicht (`feuerwehr_ohne_abs1_bereitschaft`).
* **Feststehend schlägt offen (`nachtschwerarbeit_ohne_nachtarbeit_nein`):** Steht fest, dass keine Nachtarbeit vorliegt, ist
  das Ergebnis `nein`, auch wenn alle Belastungen offen sind. Die Verknüpfung ist monoton (`nachtschwerarbeit_monoton`).
* **Kühlraum: zwei Lesarten (`kuehlraum_eng_impliziert_weit`, `kuehlraum_weit_nicht_eng`):** Der Wortlaut von Z 3 lässt offen, ob der
  ‚ständige Wechsel zwischen solchen Kühlräumen und sonstigen Arbeitsräumen‘ nur Kühlräume unter –21 Grad meint (enge Lesart:
  Temperatur und (überwiegender Aufenthalt oder ständiger Wechsel)) oder irgendwelche begehbaren Kühlräume (weite Lesart:
  (überwiegender Aufenthalt und Temperatur) oder ständiger Wechsel). Die enge Lesart zieht stets die weite nach sich; die weite
  allein kann gelten, wo die enge nicht gilt. Beide verneinen Z 3 bei einem Kühlraum von –21 Grad ohne Wechsel.

## Spannungen

### Z 3 (Kühlräume): Bezug von „solchen“ im Wortlaut nicht eindeutig
**Art:** Ergänzung

**Wortlaut:** Art. VII Abs. 2 Z 3 NSchG: „bei überwiegendem Aufenthalt in begehbaren Kühlräumen, wenn die Raumtemperatur
niedriger als –21 Grad Celsius ist, oder wenn der Arbeitsablauf einen ständigen Wechsel zwischen solchen Kühlräumen und
sonstigen Arbeitsräumen erfordert“ (`NOR40144613`)

**Rechtsprechung:** OGH RS0125486 (`ECLI:AT:OGH0002:2009:RS0125486`) sagt nur, was „ständiger Wechsel“ bedeutet (siehe oben:
»Wechsel zwischen Tiefkühlräumen und sonstigen Arbeitsräumen«); ob die Kühlräume des Wechsels unter –21 Grad liegen müssen,
sagt der Rechtssatz nicht, und die Abfrage hat keine weitere Entscheidung ergeben.

**Modell:** Zwei Lesarten, beide als Funktion der Tatsachen (`kuehlraumEng`, `kuehlraumWeit`). Eng: „solchen“ nimmt die
Temperaturbedingung mit, der Wechsel gilt nur zwischen Kühlräumen unter –21 Grad. Weit: „solchen“ meint begehbare
Kühlräume, der Wechsel ist von der Temperatur unabhängig. Das Modell entscheidet nicht zwischen ihnen; `kuehlraum_weit_nicht_eng`
zeigt den Fall (ständiger Wechsel ohne Kühlraum unter –21 Grad), in dem sie sich unterscheiden.

## Nicht modelliert

* **Die Zahlenwerte der Belastungen außer Z 3, Z 4, Z 6, Z 10:** Z 1 (Bergbau, Erschütterung und Lärm mit
  Grenzwerten der Verordnung), Z 2 (Hitze: 30 Grad und 50 % relative Luftfeuchtigkeit, Verordnung nach Abs 3 Z 1), Z 5
  (Erschütterung, Verordnung nach Abs 3 Z 2), Z 7 (Bildschirmarbeit), Z 8 (Schadstoffe, Verordnung nach Abs 3 Z 3), Z 9
  und Z 11 sind Wertungen des Aufrufers (`Belastungen`). Die Verordnungen nach Abs 3 (Gesetzesnummer 10008841
  ‚Nachtschwerarbeitsgesetz - Belastungen‘) sind nicht gelesen.
* **Z 4 (Lärm):** Das Modell liest „überschritten wird“ als „mehr als 85 dB (A)“ (Lesart, siehe `laermZ4`); eine Entscheidung dazu
  wurde nicht gefunden. Der wirkungsäquivalente Pegel bei nicht andauerndem Lärm ist nicht modelliert.
* **Abs 5 und Abs 6:** der Bescheid des Krankenversicherungsträgers im Einzelfall (Abs 5) und die Gleichstellung sonstiger
  Arbeiten durch Kollektivvertrag (Abs 6) sind nicht modelliert. Die Kollektivvertrags-Fälle gehen als Wertung in
  `Belastungen` ein, wenn der Aufrufer sie bejaht.
* **Rufbereitschaft, Arbeitsbereitschaft:** Der Eingabewert „Minuten in der Nacht“ ist vom Aufrufer zu bestimmen; das Modell
  entscheidet nicht, ob eine Zeit Arbeit, Arbeitsbereitschaft oder Rufbereitschaft ist. Ob Arbeitsbereitschaft in Abs 1 als
  „arbeitet“ zählt, sagt der Wortlaut nicht; das Modell zählt nur die ihm gemeldeten Arbeitsminuten (Lesart).
* **Schichten über mehrere Tage und die Frage, auf welche Nacht sich die sechs Stunden beziehen:** Das Modell prüft eine
  einzelne Schicht von höchstens einem Tag.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Art. VII NSchG, VwGH Ra 2019/11/0191, OGH RS0125486 | `unter_sechs_stunden_keine_nachtarbeit`, `nachtschwerarbeit_ohne_nachtarbeit_nein`, `kuehlraum_eng_impliziert_weit`

namespace AustrianLawLean.NSchG.Begriffe

open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-! ## Art. VII Abs. 1: Nachtarbeit -/

/-- Art. VII Abs. 1: Liegt der Beginn der Minute `m` (Minuten seit Mitternacht, beliebig groß, gerechnet modulo 24 Stunden)
    in der Zeit zwischen 22 Uhr und 6 Uhr? Die Zeit „zwischen 22 Uhr und 6 Uhr“ ist im Modell der Zeitraum von 22:00 Uhr
    einschließlich bis 6:00 Uhr ausschließlich (Lesart: jede Minute zählt ganz oder gar nicht; die Gesamtdauer von acht
    Stunden ist dieselbe wie bei geschlossenen Grenzen). -/
def istNachtMinute (m : Nat) : Bool := m % 1440 < 360 || 1320 ≤ m % 1440

/-- Art. VII Abs. 1: Zahl der Minuten einer Schicht, die in der Zeit zwischen 22 Uhr und 6 Uhr liegen. `beginn` ist der
    Beginn der Schicht in Minuten seit Mitternacht, `dauer` ihre Dauer in Minuten. -/
def nachtMinuten (beginn dauer : Nat) : Nat :=
  ((List.range dauer).filter (fun i => istNachtMinute (beginn + i))).length

/-- Art. VII Abs. 1: Die Grenze von sechs Stunden in Minuten. -/
def sechsStunden : Nat := 360

/-- **Art. VII Abs. 1 (Lesart: dreiwertig):** Nachtarbeit leistet, wer in der Zeit zwischen 22 Uhr und 6 Uhr mindestens sechs
    Stunden arbeitet, „sofern nicht in die Arbeitszeit regelmäßig und in erheblichem Umfang Arbeitsbereitschaft fällt“.
    Das Zeitmaß ist ausgerechnet (`nachtMinuten`); die Arbeitsbereitschaft ist die Wertung `bereitschaftErheblich`
    (`ja`: fällt regelmäßig und in erheblichem Umfang in die Arbeitszeit). Bei weniger als sechs Nachtstunden steht Nein fest,
    bei sechs und mehr verneint `ja` bei der Bereitschaft die Nachtarbeit, `offen` lässt sie offen. -/
def nachtarbeit (beginn dauer : Nat) (bereitschaftErheblich : Wertung) : Wertung :=
  if nachtMinuten beginn dauer < sechsStunden then .nein else Wertung.nicht bereitschaftErheblich

/-- **Satz (Nachtminuten höchstens die Dauer, `nachtMinuten_le`):** Eine Schicht hat nie mehr Nachtminuten als Minuten. -/
theorem nachtMinuten_le (beginn dauer : Nat) : nachtMinuten beginn dauer ≤ dauer := by
  unfold nachtMinuten
  calc _ ≤ (List.range dauer).length := List.length_filter_le _ _
    _ = dauer := List.length_range

/-- **Satz (Wiederholung mit dem Tag, `nachtMinuten_beginn_periodisch`):** Beginnt eine Schicht genau einen Tag später, hat
    sie dieselben Nachtminuten. -/
theorem nachtMinuten_beginn_periodisch (beginn dauer : Nat) :
    nachtMinuten (beginn + 1440) dauer = nachtMinuten beginn dauer := by
  unfold nachtMinuten
  congr 1
  apply List.filter_congr
  intro i _
  have h : beginn + 1440 + i = (beginn + i) + 1440 := by omega
  rw [h]
  unfold istNachtMinute
  rw [Nat.add_mod_right]

/-- **Satz (unter sechs Stunden keine Nachtarbeit, `unter_sechs_stunden_keine_nachtarbeit`):** Für jeden Beginn und jede
    Dauer unter 360 Minuten, gleich wie die Wertung der Arbeitsbereitschaft ausfällt, steht fest, dass keine Nachtarbeit
    vorliegt. -/
theorem unter_sechs_stunden_keine_nachtarbeit (beginn dauer : Nat) (h : dauer < 360) (w : Wertung) :
    nachtarbeit beginn dauer w = .nein := by
  have := nachtMinuten_le beginn dauer
  unfold nachtarbeit sechsStunden
  have h2 : nachtMinuten beginn dauer < 360 := by omega
  simp [h2]

/-- **Satz (Monotonie, `nachtarbeit_monoton`):** Entscheidet man die Wertung der Arbeitsbereitschaft, verfeinert sich das
    Ergebnis. -/
theorem nachtarbeit_monoton (beginn dauer : Nat) {w w' : Wertung} (h : Wertung.Verfeinert w w') :
    Wertung.Verfeinert (nachtarbeit beginn dauer w) (nachtarbeit beginn dauer w') := by
  unfold nachtarbeit
  split
  · exact Wertung.verfeinert_refl _
  · exact Wertung.nicht_mono h

/-- **Beispiele (Grenzen auf die Minute, `nachtarbeit_grenzen`):** 0:00 bis 6:00 Uhr sind 360 Nachtminuten, 0:01 bis 6:01 Uhr
    359; 20:00 bis 4:00 Uhr 360, 20:00 bis 3:59 Uhr (479 Minuten) 359. Mit entschiedener Bereitschaft (`nein`) ergibt das `ja` bzw. `nein`. -/
theorem nachtarbeit_grenzen :
    nachtMinuten 0 360 = 360 ∧ nachtMinuten 1 360 = 359 ∧
    nachtMinuten (20 * 60) 480 = 360 ∧ nachtMinuten (20 * 60) 479 = 359 ∧
    nachtarbeit 0 360 .nein = .ja ∧ nachtarbeit 1 360 .nein = .nein ∧
    nachtarbeit (20 * 60) 480 .nein = .ja ∧ nachtarbeit (20 * 60) 479 .nein = .nein := by
  decide +kernel

/-- **Beispiel (Bereitschaft entscheidet, `nachtarbeit_bereitschaft`):** Bei einer Nachtschicht mit acht Nachtstunden
    verneint eine regelmäßige, erhebliche Arbeitsbereitschaft die Nachtarbeit, bleibt sie offen, bleibt es offen. -/
theorem nachtarbeit_bereitschaft :
    nachtarbeit (22 * 60) 480 .ja = .nein ∧ nachtarbeit (22 * 60) 480 .offen = .offen ∧
    nachtarbeit (22 * 60) 480 .nein = .ja := by
  decide +kernel

/-! ## Art. VII Abs. 2: Belastungen -/

/-- Art. VII Abs. 2 Z 3, erste Voraussetzung: Raumtemperatur „niedriger als –21 Grad Celsius“ (strenger Vergleich). -/
def kuehlraumTemperaturZ3 (grad : Int) : Bool := grad < -21

/-- Art. VII Abs. 2 Z 3, enge Lesart: Die Raumtemperatur liegt unter –21 Grad, und es besteht überwiegender Aufenthalt in
    Kühlräumen oder ein ständiger Wechsel zwischen „solchen“ Kühlräumen (unter –21 Grad) und sonstigen Arbeitsräumen. -/
def kuehlraumEng (ueberwiegend temperatur wechsel : Bool) : Bool := temperatur && (ueberwiegend || wechsel)

/-- Art. VII Abs. 2 Z 3, weite Lesart: (überwiegender Aufenthalt in Kühlräumen und Temperatur unter –21 Grad) oder ständiger
    Wechsel zwischen Kühlräumen und sonstigen Arbeitsräumen, unabhängig von der Temperatur. -/
def kuehlraumWeit (ueberwiegend temperatur wechsel : Bool) : Bool := (ueberwiegend && temperatur) || wechsel

/-- **Satz (enge Lesart enger als weite, `kuehlraum_eng_impliziert_weit`):** Was nach der engen Lesart Nachtschwerarbeit begründet,
    tut es auch nach der weiten. -/
theorem kuehlraum_eng_impliziert_weit (u t w : Bool) : kuehlraumEng u t w = true → kuehlraumWeit u t w = true := by
  cases u <;> cases t <;> cases w <;> decide

/-- **Beispiel (weit weiter als eng, `kuehlraum_weit_nicht_eng`):** Wer nicht überwiegend im Kühlraum ist und dessen
    Temperatur nicht unter –21 Grad liegt, aber ständig zwischen Kühlraum und Arbeitsraum wechselt, erfüllt die weite Lesart,
    nicht die enge. Bei überwiegendem Aufenthalt in einem Kühlraum von –21 Grad ohne Wechsel erfüllt keine Lesart Z 3. -/
theorem kuehlraum_weit_nicht_eng :
    kuehlraumWeit false false true = true ∧ kuehlraumEng false false true = false ∧
    kuehlraumWeit true false false = false ∧ kuehlraumEng true false false = false := by decide

/-- **Beispiele (Grenze –21 Grad, `kuehlraum_temperatur_grenze`):** –22 Grad genügt, –21 Grad nicht („niedriger als“). -/
theorem kuehlraum_temperatur_grenze :
    kuehlraumTemperaturZ3 (-22) = true ∧ kuehlraumTemperaturZ3 (-21) = false := by decide

/-- Art. VII Abs. 2 Z 4 (Lesart): Lärm über 85 dB (A) bei andauernd starkem Lärm; „überschritten wird“ gilt im Modell auch
    für den Wert von 85 dB (A). Der wirkungsäquivalente Pegel bei nicht andauerndem Lärm ist nicht modelliert. -/
def laermZ4 (dB : Nat) : Bool := 85 < dB

/-- **Beispiele (Grenze 85 dB, `laerm_grenze`):** 86 dB genügt, 85 dB nach der Lesart nicht. -/
theorem laerm_grenze : laermZ4 86 = true ∧ laermZ4 85 = false := by decide

/-- Art. VII Abs. 2 Z 6 (Lesart): „regelmäßig und mindestens während vier Stunden“ Atemschutzgeräte oder „während zwei
    Stunden“ Tauchgeräte; `regelmaessig` gilt im Modell für beide Alternativen. Die Minuten gelten je Arbeitstag. -/
def atemschutzZ6 (regelmaessig : Bool) (atemschutzMin tauchMin : Nat) : Bool :=
  regelmaessig && (240 ≤ atemschutzMin || 120 ≤ tauchMin)

/-- **Beispiele (Grenzen Z 6, `atemschutz_grenzen`):** vier Stunden Atemschutz genügen, 239 Minuten nicht; zwei Stunden
    Tauchgeräte genügen, 119 Minuten nicht; ohne Regelmäßigkeit genügt auch das nicht. -/
theorem atemschutz_grenzen :
    atemschutzZ6 true 240 0 = true ∧ atemschutzZ6 true 239 0 = false ∧
    atemschutzZ6 true 0 120 = true ∧ atemschutzZ6 true 0 119 = false ∧ atemschutzZ6 false 240 0 = false ∧
    atemschutzZ6 false 0 120 = false := by decide

/-- Art. VII Abs. 2 Z 10 Satz 2: „Schwere körperliche Arbeit ist gegeben, wenn bei einer achtstündigen Arbeitszeit mindestens 2000
    Arbeitskilokalorien verbraucht werden“ (`kcal` bezogen auf acht Stunden). Das ist nur die Schwere der Arbeit; Z 10 Satz 1
    verlangt zugleich „bei gleichzeitiger besonders belastender Hitzeexposition“ (mit einem um 10 vH abgesenkten Grenzwert der Z 2), die dieser Wert nicht
    prüft. -/
def schwereArbeitZ10 (kcal : Nat) : Bool := 2000 ≤ kcal

/-- **Beispiele (Grenze 2000 kcal, `schwere_arbeit_grenze`):** 2000 genügen, 1999 nicht. -/
theorem schwere_arbeit_grenze : schwereArbeitZ10 2000 = true ∧ schwereArbeitZ10 1999 = false := by decide

/-- Die Belastungen des Art. VII Abs. 2 Z 1 bis 11, je als Wertung des Aufrufers (Voreinstellung `offen`: nicht entschieden,
    nie „liegt vor“ und nie „liegt nicht vor“). Die Zahlenwerte der Z 3, 4, 6 und 10 rechnen `kuehlraumEng` oder `kuehlraumWeit`, `laermZ4`,
    `atemschutzZ6` und `schwereArbeitZ10` aus; der Aufrufer übernimmt das Ergebnis mit `Wertung.ofBool`. Bei Z 10 gehört
    zur Schwere der Arbeit (`schwereArbeitZ10`) die gleichzeitige besonders belastende Hitzeexposition (Satz 1); sie bringt der
    Aufrufer mit `Wertung.und` hinzu. Auch ein
    Kollektivvertrag nach Abs 6 kann hier als `ja` eingetragen werden (nicht geprüft). -/
structure Belastungen where
  /-- Z 1: Bergbau (unter Tage, Erschütterung und Lärm, Stollen- und Tunnelbau, Bohrlochbergbau). -/
  z1Bergbau : Wertung := .offen
  /-- Z 2: den Organismus besonders belastende Hitze. -/
  z2Hitze : Wertung := .offen
  /-- Z 3: Kühlräume. -/
  z3Kuehlraum : Wertung := .offen
  /-- Z 4: andauernd starker Lärm. -/
  z4Laerm : Wertung := .offen
  /-- Z 5: gesundheitsgefährdende Erschütterung. -/
  z5Erschuetterung : Wertung := .offen
  /-- Z 6: Atemschutz- oder Tauchgeräte. -/
  z6Atemschutz : Wertung := .offen
  /-- Z 7: Bildschirmarbeitsplätze. -/
  z7Bildschirm : Wertung := .offen
  /-- Z 8: inhalative Schadstoffe. -/
  z8Schadstoffe : Wertung := .offen
  /-- Z 9: feuerungstechnische Spezial-Bauarbeiten in heißen Öfen. -/
  z9Ofenbau : Wertung := .offen
  /-- Z 10: schwere körperliche Arbeit bei besonders belastender Hitze. -/
  z10SchwereArbeit : Wertung := .offen
  /-- Z 11: optische Endkontrolle der angeregten Bildröhre. -/
  z11Bildroehre : Wertung := .offen

/-- Art. VII Abs. 2: „unter einer der folgenden Bedingungen“, also das Oder der elf Belastungen (nach Kleene: ein `ja`
    entscheidet, sonst nur `nein` bei lauter `nein`). -/
def Belastungen.irgendeine (b : Belastungen) : Wertung :=
  Wertung.oder b.z1Bergbau <| Wertung.oder b.z2Hitze <| Wertung.oder b.z3Kuehlraum <| Wertung.oder b.z4Laerm <|
    Wertung.oder b.z5Erschuetterung <| Wertung.oder b.z6Atemschutz <| Wertung.oder b.z7Bildschirm <|
      Wertung.oder b.z8Schadstoffe <| Wertung.oder b.z9Ofenbau <| Wertung.oder b.z10SchwereArbeit b.z11Bildroehre

/-- **Art. VII Abs. 2:** Nachtschwerarbeit leistet ein Arbeitnehmer „im Sinne des Abs. 1“ (`nacht`: Ergebnis von
    `nachtarbeit`), der unter einer der Belastungen arbeitet. Und nach Kleene: Steht fest, dass keine Nachtarbeit vorliegt
    (`nein`), ist das Ergebnis `nein`, auch wenn Belastungen offen sind. -/
def nachtschwerarbeit (nacht : Wertung) (b : Belastungen) : Wertung := Wertung.und nacht b.irgendeine

/-- **Satz (feststehend schlägt offen, `nachtschwerarbeit_ohne_nachtarbeit_nein`):** Ohne Nachtarbeit keine Nachtschwerarbeit,
    gleich wie die Belastungen ausfallen. -/
theorem nachtschwerarbeit_ohne_nachtarbeit_nein (b : Belastungen) : nachtschwerarbeit .nein b = .nein := rfl

/-- **Satz (Nachtarbeit `ja`, Belastung Z 6 `ja`, `nachtschwerarbeit_atemschutz_ja`):** Ist die Nachtarbeit entschieden `ja`
    und die Belastung Z 6 (Atemschutz) `ja`, ist die Nachtschwerarbeit `ja`, gleich wie die übrigen zehn Belastungen ausfallen
    (für die anderen Belastungen gilt dasselbe, ist aber nicht einzeln bewiesen). -/
theorem nachtschwerarbeit_atemschutz_ja (b : Belastungen) (h : b.z6Atemschutz = .ja) :
    nachtschwerarbeit .ja b = .ja := by
  have h1 : ∀ a : Wertung, Wertung.oder a .ja = .ja := by intro a; cases a <;> rfl
  have h2 : ∀ a : Wertung, Wertung.oder .ja a = .ja := fun _ => rfl
  unfold nachtschwerarbeit Belastungen.irgendeine
  rw [h, h2]
  simp only [h1]
  rfl

/-- **Satz (Monotonie, `nachtschwerarbeit_monoton`):** Entscheidet man die Nachtarbeit, verfeinert sich das Ergebnis. Dasselbe
    gilt, wenn man die Belastungen entscheidet, ohne die Nachtarbeit zu ändern, soweit `irgendeine` sich verfeinert. -/
theorem nachtschwerarbeit_monoton {n n' : Wertung} {b b' : Belastungen} (hn : Wertung.Verfeinert n n')
    (hb : Wertung.Verfeinert b.irgendeine b'.irgendeine) :
    Wertung.Verfeinert (nachtschwerarbeit n b) (nachtschwerarbeit n' b') :=
  Wertung.und_mono hn hb

/-- **Beispiel (Nicht-Leerheit, `nachtschwerarbeit_beispiele`):** Alle drei Ausgänge werden erreicht: Eine Nachtschicht mit
    Atemschutz ist `ja`, eine Nachtschicht ohne jede entschiedene Belastung `offen`, eine Schicht unter sechs Stunden
    mit Atemschutz `nein`. -/
theorem nachtschwerarbeit_beispiele :
    nachtschwerarbeit (nachtarbeit (22 * 60) 480 .nein) { z6Atemschutz := .ja } = .ja ∧
    nachtschwerarbeit (nachtarbeit (22 * 60) 480 .nein) {} = .offen ∧
    nachtschwerarbeit (nachtarbeit (22 * 60) 300 .nein) { z6Atemschutz := .ja } = .nein := by
  decide +kernel

/-! ## Art. VII Abs. 4: Feuerwehr -/

/-- **Art. VII Abs. 4:** Arbeitnehmer der Feuerwehr leisten Nachtschwerarbeit, wenn sie in der Zeit zwischen 22 Uhr und 6 Uhr
    mindestens sechs Stunden Einsätze oder Arbeitsbereitschaft für Einsätze im Schichtdienst leisten und das die
    Haupttätigkeit ist. `dienstMinuten` sind die Minuten von Einsatz und Arbeitsbereitschaft nach dem Dienstplan in dieser
    Zeit (Rufbereitschaft zählt nicht, VwGH Ra 2019/11/0191), `schichtdienst` ist eine Tatsache, `haupttaetigkeit` die
    Wertung des Aufrufers (Verhältnis zu den übrigen Tätigkeiten, VwGH Ra 2019/11/0191). Abs 1 ist abgewandelt: Arbeitsbereitschaft
    schließt die Nachtschwerarbeit nicht aus (Satz 2). Feststehende Mängel (zu wenig Minuten, kein Schichtdienst) schlagen
    die offene Haupttätigkeit. -/
def feuerwehrNachtschwerarbeit (dienstMinuten : Nat) (schichtdienst : Bool) (haupttaetigkeit : Wertung) : Wertung :=
  if dienstMinuten < sechsStunden || !schichtdienst then .nein else haupttaetigkeit

/-- **Beispiele (Grenzen und Ausgänge, `feuerwehr_grenzen`):** 360 Minuten im Schichtdienst mit bejahter Haupttätigkeit sind
    Nachtschwerarbeit, 359 Minuten nicht (auch bei bejahter Haupttätigkeit), ohne Schichtdienst nicht; bei 360 Minuten und
    offener Haupttätigkeit bleibt es offen. -/
theorem feuerwehr_grenzen :
    feuerwehrNachtschwerarbeit 360 true .ja = .ja ∧ feuerwehrNachtschwerarbeit 359 true .ja = .nein ∧
    feuerwehrNachtschwerarbeit 360 false .ja = .nein ∧ feuerwehrNachtschwerarbeit 360 true .offen = .offen ∧
    feuerwehrNachtschwerarbeit 360 true .nein = .nein ∧ feuerwehrNachtschwerarbeit 359 true .offen = .nein ∧
    feuerwehrNachtschwerarbeit 360 false .offen = .nein := by decide

/-- **Satz (Feuerwehr, Arbeitsbereitschaft nach Abs 4 Satz 2, `feuerwehr_ohne_abs1_bereitschaft`):** Eine erhebliche
    Arbeitsbereitschaft, die nach Abs 1 die Nachtarbeit verneint, ändert bei der Feuerwehr nichts: Dieselbe Schicht ist nach
    Abs 1 nicht Nachtarbeit, nach Abs 4 aber Nachtschwerarbeit. -/
theorem feuerwehr_ohne_abs1_bereitschaft :
    nachtarbeit (22 * 60) 480 .ja = .nein ∧ feuerwehrNachtschwerarbeit 480 true .ja = .ja := by decide +kernel

/-- **Satz (Monotonie, `feuerwehr_monoton`):** Entscheidet man die Haupttätigkeit, verfeinert sich das Ergebnis. -/
theorem feuerwehr_monoton (m : Nat) (s : Bool) {w w' : Wertung} (h : Wertung.Verfeinert w w') :
    Wertung.Verfeinert (feuerwehrNachtschwerarbeit m s w) (feuerwehrNachtschwerarbeit m s w') := by
  unfold feuerwehrNachtschwerarbeit
  split
  · exact Wertung.verfeinert_refl _
  · exact h

end AustrianLawLean.NSchG.Begriffe
