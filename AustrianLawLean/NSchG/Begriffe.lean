import AustrianLawLean.Grundlagen.Wertung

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
  Im Modell zählt `feuerwehrNachtschwerarbeit` die Minuten des Dienstplans (Einsatz und Arbeitsbereitschaft, je eine
  Eingabe), nicht die Rufbereitschaft; das ist die Umsetzung der Aussage, kein eigener Satz.
* **VwGH Ra 2019/11/0191** (`ECLI:AT:VWGH:2020:RA2019110191.L01`): Ob es um die Haupttätigkeit geht, ist bei nur einem
  Arbeitsverhältnis danach zu beurteilen, »in welchem Verhältnis die Tätigkeiten für die Feuerwehr zu den anderen Tätigkeiten
  im Rahmen dieser Beschäftigung standen«. Die Haupttätigkeit ist daher im Modell eine Wertung (`Wertung`), keine Zahl.
* **VwGH Ra 2019/11/0191** (`ECLI:AT:VWGH:2020:RA2019110191.L03`): Es kommt nicht darauf an, ob die Arbeitsbereitschaft
  »permanent« gegeben war, sondern in welchem Ausmaß sie im Rahmen der Feuerwehr (fallbezogen nach 22:00 Uhr) bestand.
* **OGH RS0125486** (10ObS128/09k; `ECLI:AT:OGH0002:2009:RS0125486`): »Im Hinblick darauf, dass der „Arbeitsablauf“ einen
  „ständigen“ Wechsel erfordern muss, damit Schwerarbeit gegeben ist, bedeutet dies, dass der Wechsel zwischen
  Tiefkühlräumen und sonstigen Arbeitsräumen bestimmend für den Arbeitsablauf ist, also zumindest sehr häufig vorkommt.«
  (Zu Z 3; Anlass war § 4 Abs 3 APG, daher ‚Schwerarbeit‘.) Im Modell ist der ‚ständige Wechsel‘ die Eingabe `wechsel` von `kuehlraumZ3`.
* **OGH RS0051351** (8ObA225/94 u. a.; `ECLI:AT:OGH0002:1994:RS0051351`): »Arbeitsbereitschaft ist der Aufenthalt an einem vom
  Arbeitgeber bestimmten Ort mit der Bereitschaft zur jederzeitigen Aufnahme der Arbeitsleistung im Bedarfsfall.« Quelle für
  den Begriff der Arbeitsbereitschaft in Abs 1; ob sie „regelmäßig und in erheblichem Umfang“ in die Arbeitszeit fällt, sagt
  der Rechtssatz nicht, das ist die Wertung `bereitschaftErheblich`.
* **OGH RS0112284** (8ObA274/98x, 8. 7. 1999; `ECLI:AT:OGH0002:1999:RS0112284`): Art V § 2 Abs 1 der NSchG-Novelle 1992 setzt den
  Begriff der Nachtarbeit des Art VII Abs 1 voraus und umschreibt zusätzliche Erschwernisse eigens. Art V der Novelle ist nicht
  Gegenstand dieses Moduls; der Rechtssatz wird nicht verwendet.
* **VwGH 2011/11/0196, 24. 7. 2013** (`ECLI:AT:VWGH:2013:2011110196.X02`): »Die Beurteilung, ob Nachtschwerarbeit vorliegt,
  setzt im Einzelfall detaillierte Feststellungen voraus, aus denen sich die zu beurteilende Tätigkeit sowohl quantitativ
  als auch qualitativ einschätzen lässt.« (Zu Z 7 Bildschirmarbeit.) Dass das Modell Z 7 und die übrigen Belastungen ohne Zahl
  als Wertungen des Aufrufers führt, ist eine Modellentscheidung; der Rechtssatz ordnet sie nicht an.
* **VwGH 2012/11/0240, 16. 12. 2013** (`ECLI:AT:VWGH:2013:2012110240.X01`, `ECLI:AT:VWGH:2013:2012110240.X02`): zu Messungen der
  Lärmexposition nach Z 4 und zur Heranziehung von Messberichten aus dem Arbeitnehmerschutz; zur Grenze „überschritten“
  sagen die Rechtssätze nichts.
* **VwGH Ro 2022/12/0031, 15. 10. 2024** (`ECLI:AT:VWGH:2024:RO2022120031.J01`): nennt Art. VII Abs. 2 Z 5, 6 und 8 unter den
  Normen, betrifft aber Schwerarbeitsmonate nach der SchwerarbeitsV 2007; im Modell nicht verwendet.

## Befunde

* **Eine Schicht unter sechs Stunden ist nie Nachtarbeit (`unter_sechs_stunden_keine_nachtarbeit`):** Für jeden Beginn und jede
  Dauer unter 360 Minuten liefert `nachtarbeit` `nein`, gleich wie die Wertung der Arbeitsbereitschaft ausfällt. Die
  Nachtminuten einer Schicht sind höchstens so viele wie ihre Dauer (`nachtMinuten_le`) und wiederholen sich mit dem Tag
  (`nachtMinuten_beginn_periodisch`).
* **Auf die Minute genau (`nachtarbeit_grenzen_nschg`):** Ohne erhebliche Arbeitsbereitschaft ist eine Schicht von 0:00 bis 6:00 Uhr (360 Nachtminuten) Nachtarbeit, eine
  von 0:01 bis 6:01 Uhr (359 Nachtminuten) nicht; 20:00 bis 4:00 Uhr (360) ja, 20:00 bis 3:59 Uhr (359) nein.
* **Feuerwehr: feststehende Mängel schlagen die offene Haupttätigkeit (`feuerwehr_feststehend_nein`, ausgewiesen):** Für jede Minutenzahl
  unter 360 oder ohne Schichtdienst ist das Ergebnis `nein`, auch wenn die Haupttätigkeit offen ist. Minuten der
  Arbeitsbereitschaft zählen wie Einsatzminuten (ausgewiesen: `feuerwehr_bereitschaft_zaehlt_wie_einsatz`).
* **Entscheiden verfeinert (`nachtschwerarbeit_monoton`, `irgendeine_monoton`):** Wird die Nachtarbeit oder eine der elf
  Belastungen entschieden, kippt ein schon feststehendes Ergebnis nicht.
* **Kühlraum: zwei Lesarten (`kuehlraum_eng_impliziert_weit`, `kuehlraumZ3_ja_gdw`, `kuehlraumZ3_nein_gdw`, ausgewiesen):** Der Wortlaut von Z 3
  lässt offen, ob der ‚ständige Wechsel‘ nur Kühlräume unter –21 Grad meint (enge Lesart: Temperatur und (überwiegender
  Aufenthalt oder ständiger Wechsel)) oder irgendwelche begehbaren Kühlräume (weite Lesart: (überwiegender Aufenthalt und
  Temperatur) oder ständiger Wechsel). `kuehlraumZ3` sagt `ja`, wenn schon die enge Lesart gilt, `nein`, wenn auch die weite
  nicht gilt, und dazwischen `offen`.

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* Art. VII Abs. 2 Z 3 (`NOR40144613`): Ob die Kühlräume des ‚ständigen Wechsels‘ unter –21 Grad liegen müssen, sagt der Wortlaut
  („zwischen solchen Kühlräumen“) nicht eindeutig. OGH RS0125486 sagt nur, was ‚ständiger Wechsel‘ bedeutet; die Abfrage hat
  keine Entscheidung zur Temperatur ergeben. Dass er von ‚Tiefkühlräumen‘ spricht, ist ein Anhaltspunkt für die enge Lesart,
  entscheidet die Frage aber nicht. Das Modell gibt bei abweichenden Lesarten `offen` (`kuehlraumZ3`).

## Nicht modelliert

* **Die Zahlenwerte der Belastungen außer Z 3, Z 4, Z 6, Z 10:** Z 1 (Bergbau, Erschütterung und Lärm mit
  Grenzwerten der Verordnung), Z 2 (Hitze: 30 Grad und 50 % relative Luftfeuchtigkeit, Verordnung nach Abs 3 Z 1), Z 5
  (Erschütterung, Verordnung nach Abs 3 Z 2), Z 7 (Bildschirmarbeit), Z 8 (Schadstoffe, Verordnung nach Abs 3 Z 3), Z 9
  und Z 11 sind Wertungen des Aufrufers (`Belastungen`). Die Verordnungen nach Abs 3 (Gesetzesnummer 10008841
  ‚Nachtschwerarbeitsgesetz - Belastungen‘) sind nicht gelesen.
* **Z 4 (Lärm):** Das Modell liest „überschritten wird“ als „mehr als 85 dB (A)“ (Lesart, siehe `laermAndauerndZ4`); eine
  Entscheidung zur Grenze wurde nicht gefunden. Der wirkungsäquivalente Pegel bei nicht andauerndem Lärm ist nicht modelliert.
* **Zeitliche Geltung:** Art. XIV Abs. 7 (RIS, Fassung vom 13. Dezember 2026) setzt Abs 4 in der Fassung BGBl. I Nr. 3/2013 mit 1. Jänner 2013 in
  Kraft (das RIS führt das Dokument des Art. VII ab 11. Jänner 2013). Frühere Zeiten fallen nicht einfach heraus: VwGH Ra
  2019/11/0191 betraf in einem Verfahren über Sonderruhegeld den Zeitraum 1997 bis 2000, und Art. XIII Abs. 13 zählt für das
  Sonderruhegeld Feuerwehr-Monate vor dem 1. November 2012. Was für Meldung und Beitrag vor 2013 gilt und wie ältere Fassungen
  des Art. VII lauteten, ist nicht modelliert.
* **Abs 5 und Abs 6:** der Bescheid des Krankenversicherungsträgers im Einzelfall (Abs 5) und die Gleichstellung sonstiger
  Arbeiten durch Kollektivvertrag (Abs 6) sind nicht modelliert. Die Kollektivvertrags-Fälle gehen als Wertung in
  `Belastungen` ein, wenn der Aufrufer sie bejaht.
* **Rufbereitschaft, Arbeitsbereitschaft:** Der Eingabewert „Minuten in der Nacht“ ist vom Aufrufer zu bestimmen; das Modell
  entscheidet nicht, ob eine Zeit Arbeit, Arbeitsbereitschaft oder Rufbereitschaft ist. Ob Arbeitsbereitschaft in Abs 1 als
  „arbeitet“ zählt, sagt der Wortlaut nicht; das Modell zählt nur die ihm gemeldeten Arbeitsminuten (Lesart).
* **Schichten über mehrere Tage und die Frage, auf welche Nacht sich die sechs Stunden beziehen:** Das Modell prüft eine
  einzelne Schicht von höchstens einem Tag (bei längerer Dauer `offen`). Liegen in einer solchen Schicht Nachtminuten aus zwei
  Nächten, zählt das Modell sie zusammen (Lesart).
* **„begehbar“** (Z 3): dass der Kühlraum begehbar ist, wird vorausgesetzt und nicht geprüft.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Art. VII NSchG, VwGH Ra 2019/11/0191, OGH RS0125486 | `unter_sechs_stunden_keine_nachtarbeit`, `kuehlraumZ3_nein_gdw`, `feuerwehr_feststehend_nein`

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
    bei sechs und mehr verneint `ja` bei der Bereitschaft die Nachtarbeit, `offen` lässt sie offen. Eine `dauer` über einem Tag
    ist nicht modelliert (`offen`). -/
def nachtarbeit (beginn dauer : Nat) (bereitschaftErheblich : Wertung) : Wertung :=
  if 1440 < dauer then .offen
  else if nachtMinuten beginn dauer < sechsStunden then .nein else Wertung.nicht bereitschaftErheblich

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
  have h3 : ¬ 1440 < dauer := by omega
  simp [h2, h3]

/-- **Satz (Monotonie, `nachtarbeit_monoton`):** Entscheidet man die Wertung der Arbeitsbereitschaft, verfeinert sich das
    Ergebnis. -/
theorem nachtarbeit_monoton (beginn dauer : Nat) {w w' : Wertung} (h : Wertung.Verfeinert w w') :
    Wertung.Verfeinert (nachtarbeit beginn dauer w) (nachtarbeit beginn dauer w') := by
  unfold nachtarbeit
  split
  · exact Wertung.verfeinert_refl _
  split
  · exact Wertung.verfeinert_refl _
  · exact Wertung.nicht_mono h

/-- **Beispiele (Grenzen auf die Minute, `nachtarbeit_grenzen_nschg`):** 0:00 bis 6:00 Uhr sind 360 Nachtminuten, 0:01 bis 6:01 Uhr
    359; 20:00 bis 4:00 Uhr 360, 20:00 bis 3:59 Uhr (479 Minuten) 359. Mit entschiedener Bereitschaft (`nein`) ergibt das `ja` bzw. `nein`. -/
theorem nachtarbeit_grenzen_nschg :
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

/-- **Beispiel (länger als ein Tag):** Für eine Dauer von zwei Tagen gibt das Modell keine Antwort. -/
example : nachtarbeit (22 * 60) 2880 .nein = .offen := by decide +kernel

/-! ## Art. VII Abs. 2: Belastungen -/

/-- Art. VII Abs. 2 Z 3, erste Voraussetzung: Raumtemperatur „niedriger als –21 Grad Celsius“ (strenger Vergleich). Die Eingabe
    ist in Zehntelgrad, weil der Text auch –21,5 Grad von –21 Grad unterscheidet (–210 sind –21 Grad). -/
def kuehlraumTemperaturZ3 (zehntelGrad : Int) : Bool := zehntelGrad < -210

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

/-- **Beispiele (Grenze –21 Grad, `kuehlraum_temperatur_grenze`):** –21,1 Grad genügt, –21 Grad nicht („niedriger als“). -/
theorem kuehlraum_temperatur_grenze :
    kuehlraumTemperaturZ3 (-211) = true ∧ kuehlraumTemperaturZ3 (-210) = false := by decide

/-- Art. VII Abs. 2 Z 3 über beide Lesarten: `ja`, wenn schon die enge gilt; `nein`, wenn auch die weite nicht gilt; `offen`,
    wenn die Antwort an der Lesart von „solchen“ hängt. -/
def kuehlraumZ3 (ueberwiegend temperatur wechsel : Bool) : Wertung :=
  if kuehlraumEng ueberwiegend temperatur wechsel then .ja
  else if kuehlraumWeit ueberwiegend temperatur wechsel then .offen
  else .nein

/-- **Satz (`kuehlraumZ3_ja_gdw`):** Z 3 steht genau dann fest, wenn die Temperatur unter –21 Grad liegt und überwiegender
    Aufenthalt oder ständiger Wechsel besteht. -/
theorem kuehlraumZ3_ja_gdw (u t w : Bool) :
    kuehlraumZ3 u t w = .ja ↔ t = true ∧ (u = true ∨ w = true) := by
  cases u <;> cases t <;> cases w <;> decide

/-- **Satz (`kuehlraumZ3_nein_gdw`):** Z 3 ist genau dann nach beiden Lesarten nicht erfüllt, wenn kein ständiger Wechsel besteht
    und nicht zugleich überwiegender Aufenthalt und Temperatur unter –21 Grad vorliegen. -/
theorem kuehlraumZ3_nein_gdw (u t w : Bool) :
    kuehlraumZ3 u t w = .nein ↔ w = false ∧ ¬(u = true ∧ t = true) := by
  cases u <;> cases t <;> cases w <;> decide

/-- **Beispiel (offen, `kuehlraumZ3_offen`):** Ständiger Wechsel ohne Temperatur unter –21 Grad hängt an der Lesart. -/
theorem kuehlraumZ3_offen : kuehlraumZ3 false false true = .offen ∧ kuehlraumZ3 true true false = .ja ∧
    kuehlraumZ3 true false false = .nein := by decide

/-- Art. VII Abs. 2 Z 4, erste Alternative (Lesart): „bei andauernd starkem Lärm, sofern ein Schallpegelwert von 85 dB (A) …
    überschritten wird“, gelesen als mehr als 85 dB (A): bei genau 85 dB (A) ist die Voraussetzung im Modell nicht erfüllt. Die
    Eingabe ist der Pegel in Zehntel-dB (A). `false` heißt nur, dass diese Alternative nicht erfüllt ist; der wirkungsäquivalente
    Pegel bei nicht andauerndem Lärm ist nicht modelliert. -/
def laermAndauerndZ4 (zehntelDB : Nat) : Bool := 850 < zehntelDB

/-- **Beispiele (Grenze 85 dB, `laerm_grenze`):** 85,1 dB (A) genügt, 85 dB (A) nach der Lesart nicht. -/
theorem laerm_grenze : laermAndauerndZ4 851 = true ∧ laermAndauerndZ4 850 = false := by decide

/-- Art. VII Abs. 2 Z 6 (Lesart): „regelmäßig und mindestens während vier Stunden“ Atemschutzgeräte oder „während zwei
    Stunden“ Tauchgeräte; `regelmaessig` gilt im Modell für beide Alternativen, und auch die „zwei Stunden“ liest das Modell
    als „mindestens zwei Stunden“. Die Minuten gelten je Arbeitstag. -/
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
    nie „liegt vor“ und nie „liegt nicht vor“). Die Zahlenwerte der Z 3, 4, 6 und 10 rechnen `kuehlraumZ3`, `laermAndauerndZ4`,
    `atemschutzZ6` und `schwereArbeitZ10` aus; der Aufrufer übernimmt das Ergebnis mit `Wertung.ofBool` (bei Z 3 ist `kuehlraumZ3` schon eine `Wertung`; bei Z 4 begründet
    `false` kein Nein, weil die zweite Alternative nicht modelliert ist). Bei Z 10 gehört
    zur Schwere der Arbeit (`schwereArbeitZ10`) die gleichzeitige besonders belastende Hitzeexposition (Satz 1); sie bringt der
    Aufrufer mit `Wertung.und` hinzu. Eigene
    Felder für die Verordnung nach Abs 3 und den Kollektivvertrag nach Abs 6 gibt es nicht; der Aufrufer trägt eine dort
    erfasste Arbeit bei der passenden Ziffer als `ja` ein (nicht geprüft). -/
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
    gleich wie die Belastungen ausfallen (ausgewiesen: folgt aus der Definition von `Wertung.und`). -/
theorem nachtschwerarbeit_ohne_nachtarbeit_nein (b : Belastungen) : nachtschwerarbeit .nein b = .nein := rfl

/-- Eine Belastungsliste verfeinert eine andere, wenn das für jede der elf Wertungen gilt. -/
def Belastungen.Verfeinert (b b' : Belastungen) : Prop :=
  Wertung.Verfeinert b.z1Bergbau b'.z1Bergbau ∧ Wertung.Verfeinert b.z2Hitze b'.z2Hitze ∧
  Wertung.Verfeinert b.z3Kuehlraum b'.z3Kuehlraum ∧ Wertung.Verfeinert b.z4Laerm b'.z4Laerm ∧
  Wertung.Verfeinert b.z5Erschuetterung b'.z5Erschuetterung ∧ Wertung.Verfeinert b.z6Atemschutz b'.z6Atemschutz ∧
  Wertung.Verfeinert b.z7Bildschirm b'.z7Bildschirm ∧ Wertung.Verfeinert b.z8Schadstoffe b'.z8Schadstoffe ∧
  Wertung.Verfeinert b.z9Ofenbau b'.z9Ofenbau ∧ Wertung.Verfeinert b.z10SchwereArbeit b'.z10SchwereArbeit ∧
  Wertung.Verfeinert b.z11Bildroehre b'.z11Bildroehre

/-- **Satz (`irgendeine_monoton`):** Entscheidet man beliebige der elf Belastungen, verfeinert sich ihr Oder. -/
theorem irgendeine_monoton {b b' : Belastungen} (h : b.Verfeinert b') :
    Wertung.Verfeinert b.irgendeine b'.irgendeine := by
  obtain ⟨h1, h2, h3, h4, h5, h6, h7, h8, h9, h10, h11⟩ := h
  exact Wertung.oder_mono h1 <| Wertung.oder_mono h2 <| Wertung.oder_mono h3 <| Wertung.oder_mono h4 <|
    Wertung.oder_mono h5 <| Wertung.oder_mono h6 <| Wertung.oder_mono h7 <| Wertung.oder_mono h8 <|
      Wertung.oder_mono h9 <| Wertung.oder_mono h10 h11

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

/-- **Satz (Monotonie, `nachtschwerarbeit_monoton`):** Entscheidet man die Nachtarbeit oder beliebige Belastungen, verfeinert
    sich das Ergebnis. -/
theorem nachtschwerarbeit_monoton {n n' : Wertung} {b b' : Belastungen} (hn : Wertung.Verfeinert n n')
    (hb : b.Verfeinert b') : Wertung.Verfeinert (nachtschwerarbeit n b) (nachtschwerarbeit n' b') :=
  Wertung.und_mono hn (irgendeine_monoton hb)

/-- **Beispiel (Verfeinerung):** Wird bei offener Nachtarbeit und offenem Atemschutz beides mit `ja` entschieden, wird aus
    `offen` ein `ja`. -/
example : Wertung.Verfeinert (nachtschwerarbeit .offen {}) (nachtschwerarbeit .ja { z6Atemschutz := .ja }) :=
  nachtschwerarbeit_monoton (Or.inl rfl)
    ⟨Or.inr rfl, Or.inr rfl, Or.inr rfl, Or.inr rfl, Or.inr rfl, Or.inl rfl, Or.inr rfl, Or.inr rfl, Or.inr rfl, Or.inr rfl,
      Or.inr rfl⟩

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
    Haupttätigkeit ist. `einsatzMinuten` und `bereitschaftMinuten` sind die Minuten von Einsatz und von Arbeitsbereitschaft nach
    dem Dienstplan in dieser Zeit (Rufbereitschaft zählt nicht, VwGH Ra 2019/11/0191), `schichtdienst` ist eine Tatsache,
    `haupttaetigkeit` die Wertung des Aufrufers (Verhältnis zu den übrigen Tätigkeiten, VwGH Ra 2019/11/0191). Abs 1 ist
    abgewandelt: Arbeitsbereitschaft schließt die Nachtschwerarbeit nicht aus (Satz 2). Feststehende Mängel (zu wenig Minuten,
    kein Schichtdienst) schlagen die offene Haupttätigkeit. Mehr als 480 Minuten gibt es zwischen 22 und 6 Uhr in einer Nacht
    nicht; eine solche Eingabe beantwortet das Modell nicht (`offen`). -/
def feuerwehrNachtschwerarbeit (einsatzMinuten bereitschaftMinuten : Nat) (schichtdienst : Bool)
    (haupttaetigkeit : Wertung) : Wertung :=
  if einsatzMinuten + bereitschaftMinuten < sechsStunden || !schichtdienst then .nein
  else if 480 < einsatzMinuten + bereitschaftMinuten then .offen else haupttaetigkeit

/-- **Beispiele (Grenzen und Ausgänge, `feuerwehr_grenzen`):** 360 Minuten (Einsatz und Bereitschaft zusammen) im Schichtdienst
    mit bejahter Haupttätigkeit sind Nachtschwerarbeit, 359 Minuten nicht, ohne Schichtdienst nicht; bei 360 Minuten und offener
    Haupttätigkeit bleibt es offen. -/
theorem feuerwehr_grenzen :
    feuerwehrNachtschwerarbeit 100 260 true .ja = .ja ∧ feuerwehrNachtschwerarbeit 100 259 true .ja = .nein ∧
    feuerwehrNachtschwerarbeit 360 0 false .ja = .nein ∧ feuerwehrNachtschwerarbeit 360 0 true .offen = .offen ∧
    feuerwehrNachtschwerarbeit 360 0 true .nein = .nein ∧ feuerwehrNachtschwerarbeit 359 0 true .offen = .nein ∧
    feuerwehrNachtschwerarbeit 360 0 false .offen = .nein ∧ feuerwehrNachtschwerarbeit 500 500 true .ja = .offen := by decide

/-- **Satz (feststehende Mängel, `feuerwehr_feststehend_nein`):** Unter 360 Minuten oder ohne Schichtdienst ist das Ergebnis
    für jede Wertung der Haupttätigkeit `nein`. -/
theorem feuerwehr_feststehend_nein (e b : Nat) (s : Bool) (w : Wertung) (h : e + b < 360 ∨ s = false) :
    feuerwehrNachtschwerarbeit e b s w = .nein := by
  unfold feuerwehrNachtschwerarbeit sechsStunden
  cases h with
  | inl h => simp [h]
  | inr h => simp [h]

/-- **Beispiel:** Sechs Stunden minus eine Minute reichen auch bei bejahter Haupttätigkeit nicht. -/
example : feuerwehrNachtschwerarbeit 200 159 true .ja = .nein :=
  feuerwehr_feststehend_nein 200 159 true .ja (Or.inl (by decide))

/-- **Satz (Arbeitsbereitschaft zählt wie Einsatz, `feuerwehr_bereitschaft_zaehlt_wie_einsatz`):** Nur die Summe der Minuten
    entscheidet (Abs 4 Satz 1 „Einsätze oder Arbeitsbereitschaft“; ausgewiesen: folgt aus der Definition). -/
theorem feuerwehr_bereitschaft_zaehlt_wie_einsatz (e b : Nat) (s : Bool) (w : Wertung) :
    feuerwehrNachtschwerarbeit e b s w = feuerwehrNachtschwerarbeit (e + b) 0 s w := by
  unfold feuerwehrNachtschwerarbeit
  rw [Nat.add_zero]

/-- **Beispiel (Abweichung von Abs 1, `feuerwehr_ohne_abs1_bereitschaft`):** Eine Schicht, die wegen erheblicher
    Arbeitsbereitschaft nach Abs 1 keine Nachtarbeit ist, kann nach Abs 4 Nachtschwerarbeit sein. -/
theorem feuerwehr_ohne_abs1_bereitschaft :
    nachtarbeit (22 * 60) 480 .ja = .nein ∧ feuerwehrNachtschwerarbeit 0 480 true .ja = .ja := by decide +kernel

/-- **Satz (Monotonie, `feuerwehr_monoton`):** Entscheidet man die Haupttätigkeit, verfeinert sich das Ergebnis. -/
theorem feuerwehr_monoton (e b : Nat) (s : Bool) {w w' : Wertung} (h : Wertung.Verfeinert w w') :
    Wertung.Verfeinert (feuerwehrNachtschwerarbeit e b s w) (feuerwehrNachtschwerarbeit e b s w') := by
  unfold feuerwehrNachtschwerarbeit
  split
  · exact Wertung.verfeinert_refl _
  split
  · exact Wertung.verfeinert_refl _
  · exact h

end AustrianLawLean.NSchG.Begriffe
