import AustrianLawLean.HDG.Strafrahmen

/-!
# Heeresdisziplinargesetz 2014: Strafen, Kostenbeitrag und Ersatzgeldstrafe (§§ 6, 38, 49, 50, 51, 52, 58, 80 HDG)

Keine Rechtsauskunft. Siehe README.

Bund, Gesetzesnummer 20008766. Ergänzt `HDG.Strafrahmen` (§§ 47 und 48) um die Strafen für die übrigen Soldaten, den
Kostenbeitrag, die Ersatzgeldstrafe und die Disziplinarhaft und den Disziplinararrest im Einsatz.

Fassung: RIS, Bundesrecht, Heeresdisziplinargesetz 2014, Gesetzesnummer `20008766`: § 6 (`NOR40160829`), § 38 (`NOR40262469`),
§ 49 (`NOR40160872`), § 54 (`NOR40160877`), § 57 (`NOR40160880`), § 50 (`NOR40218504`), § 51 (`NOR40160874`), § 52 (`NOR40235231`), § 58 (`NOR40160881`), § 77
(`NOR40235232`), § 80 (`NOR40160903`). Abgerufen am 31. Dezember 2026.

## Geltungsbeginn

Die Funktionen, die den Tag der Entscheidung (`stichtag`) nehmen, antworten vor dem 22. Jänner 2014 (`geltungsbeginn`) mit
`none` oder `offen`: Die Rechtslage nach dem HDG 2002 ist nicht gelesen. Die übrigen setzen das HDG 2014 voraus.

* **Wehrdienstreformgesetz (BGBl. I Nr. 127/2026), ab 1. Jänner 2027:** § 46 (`NOR40282401`) und § 51 (`NOR40282402`) zählen
  die Zeitsoldaten zur ersten Gruppe (keine Geldstrafe), § 54 Abs 3 (`NOR40282403`) nennt statt der Zeitsoldaten den
  Ausbildungsdienst ab dem zehnten Monat, § 80 Abs 2 Z 2 lit c (`NOR40282406`) und § 83 Abs 3 entfallen, § 83 Abs 1
  (`NOR40282407`) verlängert die erste Zeit des Ausbildungsdienstes von sechs auf neun Monate. Nach § 90 Abs 4 (`NOR40282409`)
  gilt für Pflichtverletzungen vor dem 1. Jänner 2027 die alte Fassung; die betroffenen Funktionen nehmen daher den Tag der
  Pflichtverletzung (`tatAm`).

* § 38 Abs 1: höchstens 360 Euro (`NOR40160861`, `NOR40215973`, bis 31. August 2024), höchstens 500 Euro seit 1. September
  2024 (§ 89 Abs 8). Eine Übergangsregel für Pflichtverletzungen vor diesem Tag enthält § 89 nicht. Liegt die Tat davor und die
  Entscheidung danach, gibt das Modell dort, wo die Deckel verschieden wirken, `none` (offen, welcher Deckel gilt).
* § 50: Abs 4 lautet in der Fassung bis 30. November 2019 (`NOR40160873`) gleich; geändert hat sich die Zuständigkeit in Abs 1.
* § 52 Abs 1 lautet in den Fassungen bis 31. Juli 2021 (`NOR40215980`) gleich; geändert hat sich Abs 4 (welche Einsatzbezüge zur
  Bemessungsgrundlage zählen), der nicht gerechnet wird.
* § 52 Abs 3 wurde mit 9. Juli 2019 geändert (§ 89 Abs 3). Die frühere Fassung
  (`NOR40160875`, seit 2014) hat denselben Abs 1 und in Abs 3 statt des Senatsverfahrens das Kommissionsverfahren; für dieses
  gilt `senatsverfahren = true` entsprechend.
* § 58 Abs 4 und § 80 Abs 8 stehen im RIS seit 2014 ohne spätere Fassung.

## Zitate

* **§ 6 Abs 3 HDG 2014:** „Im Falle eines Schuldspruches kann von der Verhängung einer Strafe abgesehen werden (Schuldspruch ohne
  Strafe), wenn 1. das Absehen ohne Verletzung dienstlicher Interessen möglich ist und 2. nach den Umständen des Falles und nach der
  Persönlichkeit des Beschuldigten angenommen werden kann, dass ein Schuldspruch allein genügen wird, den Beschuldigten von weiteren
  Pflichtverletzungen abzuhalten.“
* **§ 38 Abs 1 HDG 2014:** „Wurde im Senatsverfahren oder im Verfahren vor dem Bundesverwaltungsgericht gegen ein Erkenntnis der
  Bundesdisziplinarbehörde eine Geldbuße oder eine Geldstrafe verhängt, so hat der Bestrafte dem Bund einen Kostenbeitrag in Höhe von
  10 vH der festgesetzten Strafe, höchstens jedoch 500 € zu leisten.“
* **§ 50 Abs 4 HDG 2014:** „Die Ersatzgeldstrafe beträgt folgenden Hundertsatz der Bemessungsgrundlage für die Geldbuße nach § 47
  Abs. 2 und 3: 1. 10 vH, zuzüglich 0,7 vH für jede Stunde eines teilweisen Entzuges des Ausganges und 2. 10 vH, zuzüglich 5 vH für
  jeden Tag eines vollen Entzuges des Ausganges.“
* **§ 52 Abs 1 HDG 2014:** „Die Geldbuße ist höchstens mit 15 vH, die Geldstrafe mindestens mit einem höheren Betrag als 15 vH,
  höchstens mit 350 vH der Bemessungsgrundlage festzusetzen.“
* **§ 52 Abs 3 Satz 2 HDG 2014:** „Gebühren dem Bestraften die Dienstbezüge im maßgebenden Monat nicht für den vollen Monat, so gilt
  das Dreißigfache der für den maßgebenden Tag gebührenden Dienstbezüge als Bemessungsgrundlage.“
* **§ 58 Abs 2 HDG 2014:** „Die Geldstrafe ist höchstens mit 350 vH der Bemessungsgrundlage festzusetzen.“
* **§ 77 Abs 3 HDG 2014:** „Beträge nach diesem Bundesgesetz sind nötigenfalls auf ganze Cent kaufmännisch zu runden.“
* **§ 80 Abs 3 HDG 2014:** „Diese Strafe ist mindestens für einen Tag, höchstens für 14 Tage zu verhängen. Als Tag gilt dabei ein
  Zeitraum von 24 Stunden.“
* **§ 80 Abs 8 HDG 2014:** „Die Ersatzgeldstrafe beträgt folgenden Hundertsatz der jeweiligen Bemessungsgrundlage: 1. 30 vH,
  zuzüglich 10 vH für jeden Tag einer Disziplinarhaft und 2. 30 vH, zuzüglich 15 vH für jeden Tag eines Disziplinararrestes.“

## Rechtsprechung

* VwGH Ra 2024/09/0033, 14. Oktober 2024, ECLI:AT:VWGH:2024:RA2024090033.L02 (zu §§ 6, 51 Z 4 lit a HDG 2014): »Ergeben diese
  Grundsätze für die Strafbemessung, dass das Höchstausmaß einer Geldstrafe nicht ausreicht, dann (und nur dann) darf die Entlassung
  verhängt werden« (`entlassungZulaessig`).
* VwGH Ra 2024/09/0033, ECLI:AT:VWGH:2024:RA2024090033.L05: Generalprävention rechtfertigt für sich keine Strafe über das nach der
  Schuld Angemessene hinaus. Die Schuldangemessenheit ist eine Wertung und nicht gerechnet.

Abgefragt am 31. Dezember 2026 (Vwgh, Rechtssätze): `HDG 2014 §38` 1 Treffer (Ra 2026/09/0023, Kostenbeitrag beim Beamten nach
dem BDG mit Blick auf das HDG), `HDG 2014 §50`, `§52`, `§49`, `§58`, `§80` und `HDG 2002 §38` je 0 Treffer, `HDG 2014 §6` 6 Treffer.

## Befunde

* **Die Ersatzgeldstrafe übersteigt schnell den Höchstsatz der Geldbuße.** Für den vollen Entzug an zwei oder mehr Tagen ist sie höher
  als der Höchstsatz der Geldbuße außerhalb eines Einsatzes (15 vH; `ersatz_voll_ueber_geldbusse`). Die Grundlagen sind nicht
  gleich: Für die Ersatzgeldstrafe nennt § 50 Abs 4 nur § 47 Abs 2 und 3, nicht die Erhöhung nach Abs 3a. Ein Tag Arrest ergibt 45 vH, mehr als das Doppelte der höchsten Geldbuße im Einsatz (20 vH).
* **Teilweiser Entzug über mehrere Tage:** Die Stunden aller Tage werden zusammengezählt, die 10 vH fallen einmal an (gleich
  gebaut wie Z 2 für den vollen Entzug). Das ist eine Lesart.
* **Haft und Arrest nach dem Einsatz:** Ist eine im Einsatz verhängte Haft bis zu dessen Ende nicht vollstreckt, tritt nach § 82
  Abs 4 die Ersatzgeldstrafe an ihre Stelle. `lage = .einsatz` meint hier: die Strafe wurde im Einsatz verhängt.
* **Teilweise nicht vollstreckt:** Dass die Sätze auf die nicht vollstreckbaren Tage angewandt werden (§ 50 Abs 2, „an Stelle der
  voraussichtlich nicht vollstreckbaren Teile“), ist eine Lesart; `tage` ist die Zahl dieser Tage.
* Der Kostenbeitrag wird nach § 77 Abs 3 auf ganze Cent kaufmännisch gerundet.

## Nicht modelliert

* @nicht-modelliert 20008766/p6/abs1: Strafbemessung nach der Schwere der Pflichtverletzung (Wertungen; nur `entlassungZulaessig`)
* @nicht-modelliert 20008766/p38/abs2: Reisen des Beschuldigten als Dienstreisen, Zeugengebühren nach dem GebAG
* @nicht-modelliert 20008766/p38/abs4: Gebühren der Zeugen, Sachverständigen und Dolmetscher nach dem GebAG 1975
* @nicht-modelliert 20008766/p38/abs5: die Disziplinarbehörde statt der Gerichtsorgane
* @nicht-modelliert 20008766/p50/abs1/satz2-3: Zuständigkeit und Begründung des Bescheides
* @nicht-modelliert 20008766/p50/abs5: vorläufiger Einbehalt (‚können‘)
* @nicht-modelliert 20008766/p52/abs2: Zusammensetzung der Dienstbezüge (Eingabe)
* @nicht-modelliert 20008766/p52/abs4: Einbeziehung der Einsatzbezüge (Eingabe)
* @nicht-modelliert 20008766/p58/abs1: Aufzählung der Strafarten im Ruhestand (Eingabe)
* @nicht-modelliert 20008766/p58/abs3: Bemessungsgrundlage aus den Ruhebezügen (Eingabe)
* @nicht-modelliert 20008766/p80/abs3/satz1: Art der Anhaltung im Haftraum
* @nicht-modelliert 20008766/p80/abs4/satz1: Art der Anhaltung im Arrestraum
* @nicht-modelliert 20008766/p80/abs6: ärztliche Prüfung der Hafttauglichkeit und Bewegung im Freien
* @nicht-modelliert 20008766/p83/abs1: Zuordnung des Ausbildungsdienstes zu den Gruppen (Sache des Aufrufers)
* @nicht-modelliert 20008766/p83/abs2: Miliztätigkeit von Frauen
* @nicht-modelliert 20008766/p83/abs4: bereits eingeleitete Verfahren im Ausbildungsdienst
* **§ 6 Abs 1:** Die Strafbemessung im Einzelfall.
* **§ 52 Abs 3 Satz 3 und 4:** Rückgriff auf frühere Monate und fiktive Bezüge.
* @nicht-modelliert 20008766/p54/abs2-3: Auflösung des Dienstverhältnisses und vorzeitige Entlassung mit Rechtskraft (im Einsatz:
  `zusatzfolge`)
* **§§ 53, 55, 56:** nur § 53 Z 3 (Beförderungssperre nach Entlassung) über `befoerderungGesperrt`.
-/

-- Modultabelle: §§ 6 Abs 3, 38 Abs 1, 49, 50, 51, 52 Abs 1 und 3, 58, 80 HDG 2014 (Strafen, Kostenbeitrag, Ersatzgeldstrafe, Haft) | `ersatz_voll_ueber_geldbusse`, `kostenbeitrag_hoechstens`, `geldstrafe52_ja_gdw`

namespace AustrianLawLean.HDG.Disziplinarstrafen

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.HDG.Strafrahmen (Lage)

/-- Ab diesem Tag gelten die modellierten Fassungen. -/
def geltungsbeginn : Datum := ⟨2014, 1, 22⟩

/-- Seit diesem Tag beträgt der Deckel des Kostenbeitrages 500 Euro (§ 89 Abs 8). -/
def deckel500Ab : Datum := ⟨2024, 9, 1⟩

/-! ## Schuldspruch ohne Strafe (§ 6 Abs 3) -/

/-- Darf von der Strafe abgesehen werden? `ja` nur, wenn beide Voraussetzungen feststehen (‚kann ... wenn‘: eine Befugnis).
    @key 20008766/p6/abs3 -/
def schuldspruchOhneStrafeMoeglich (ohneVerletzungDienstlicherInteressen genuegtAllein : Wertung) : Wertung :=
  ohneVerletzungDienstlicherInteressen.und genuegtAllein

/-- Über mehrere Pflichtverletzungen desselben Beschuldigten, über die gemeinsam erkannt wird, ergeht nur eine Strafe.
    Ohne gemeinsames Erkenntnis regelt Abs 2 die Zahl nicht (`none`). @key 20008766/p6/abs2 -/
def zahlDerStrafen (gemeinsamErkannt : Bool) (pflichtverletzungen : Nat) : Option Nat :=
  if gemeinsamErkannt && decide (0 < pflichtverletzungen) then some 1 else none

/-! ## Arten der Strafen (§§ 51, 80 Abs 5) -/

/-- Ab diesem Tag begangene Pflichtverletzungen fallen unter das Wehrdienstreformgesetz (§ 90 Abs 4). -/
def wdrgAb : Datum := ⟨2027, 1, 1⟩

/-- Darf die Entlassung verhängt werden? Im Einsatz nicht (§ 80 Abs 1 nennt sie nicht). Sonst nur bei Soldaten auf Grund eines öffentlich-rechtlichen Dienstverhältnisses (§ 51 Z 4
    lit a) und nach VwGH Ra 2024/09/0033 nur, wenn die Höchstgeldstrafe nicht ausreicht.
    @key 20008766/p51 -/
def entlassungZulaessig (einsatz oeffentlichRechtlich : Bool) (hoechsteGeldstrafeReichtNicht : Wertung) : Wertung :=
  if einsatz then .nein
  else if oeffentlichRechtlich then hoechsteGeldstrafeReichtNicht else .nein

/-- Dürfen Disziplinarhaft oder Disziplinararrest verhängt werden? Nur im Einsatz (§ 80) und nur bei besonderer Schwere oder
    besonders erschwerenden Umständen; das sind notwendige Bedingungen (‚nur‘), mehr sagt der Text nicht.
    @key 20008766/p80/abs5 -/
def haftNichtAusgeschlossen (lage : Lage) (besondereSchwere erschwerendeUmstaende : Wertung) : Wertung :=
  match lage with
  | .einsatz => besondereSchwere.oder erschwerendeUmstaende
  | _ => .nein

/-- Liegt die Dauer von Haft oder Arrest im Rahmen von 1 bis 14 Tagen (je 24 Stunden)? Ob innerhalb des Rahmens auch Bruchteile
    eines Tages verhängt werden dürfen, sagt der Text nicht (`offen`).
    @key 20008766/p80/abs3/satz2
    @key 20008766/p80/abs3/satz3
    @key 20008766/p80/abs4/satz2
    @key 20008766/p80/abs4/satz3 -/
def haftDauerImRahmen (stunden : Nat) : Wertung :=
  if 24 ≤ stunden ∧ stunden ≤ 14 * 24 then (if stunden % 24 = 0 then .ja else .offen) else .nein

/-- Muss die Vollstreckung von Haft oder Arrest aufgeschoben oder unterbrochen werden?
    @key 20008766/p80/abs7 -/
def haftAufzuschieben (haftuntauglich haftraumFehlt einsatzSteheEntgegen : Wertung) : Wertung :=
  (haftuntauglich.oder haftraumFehlt).oder einsatzSteheEntgegen

/-! ## Beförderungssperre (§§ 49, 58 Abs 4) -/

/-- Die Dienstgrade, soweit § 49 sie unterscheidet. -/
inductive Dienstgrad where
  | rekrut
  | hoeher
  deriving DecidableEq, Repr

/-- Unfähigkeit zur Beförderung kann nur über Rekruten verhängt werden. @key 20008766/p49/abs1/satz1 -/
def unfaehigkeitVerhaengbar (d : Dienstgrad) : Bool := d == .rekrut

/-- Ist am Tag `tag` die Beförderung noch gesperrt (drei Jahre ab `beginn`; so auch nach §§ 53 Z 3, 54 Abs 1, 57 Abs 2)? Den Beginn nennt das Gesetz nicht; er ist eine
    Eingabe. Der Jahrestag zählt noch zur Sperre (Lesart).
    @key 20008766/p49/abs1/satz2
    @key 20008766/p49/abs2
    @key 20008766/p54/abs1
    @key 20008766/p57/abs2 -/
def befoerderungGesperrt (beginn tag : Datum) : Bool :=
  Datum.le beginn tag && Datum.le tag (Datum.plusJahre beginn 3)

/-- Die Folgen des Verlustes aller Rechte für Berufssoldaten des Ruhestandes. -/
inductive Ruhestandsfolge where
  /-- Zurücksetzung auf den Dienstgrad Rekrut und dreijährige Beförderungssperre. -/
  | rekrutMitSperre
  /-- Erlöschen des Rechtes, den letzten Dienstgrad weiterzuführen. -/
  | dienstgradErlischt
  deriving DecidableEq, Repr

/-- @key 20008766/p58/abs4 -/
def ruhestandsfolge (nochWehrpflichtig : Bool) : Ruhestandsfolge :=
  if nochWehrpflichtig then .rekrutMitSperre else .dienstgradErlischt

/-- Degradierung eines Wehrpflichtigen des Miliz- oder Reservestandes (seine einzige Disziplinarstrafe, § 57 Abs 1): nur auf
    einen früher geführten Dienstgrad, bis zum Rekruten. Dienstgrade als Stufen, Rekrut = 0.
    @key 20008766/p57/abs1 -/
def degradierungMilizZulaessig (jetzt ziel : Nat) (frueherGefuehrt : Bool) : Bool :=
  decide (ziel < jetzt) && (frueherGefuehrt || ziel == 0)

/-! ## Geldbuße und Geldstrafe außerhalb des Grundwehrdienstes (§§ 52, 58) -/

/-! `geldbusse52` und `geldstrafe52` gelten für die Soldaten des § 51, also nicht für den Grundwehrdienst (§ 46), nicht für
Wehrpflichtige des Miliz- und Reservestandes (§ 57) und nicht für Berufssoldaten des Ruhestandes (§ 58). Im Ausbildungsdienst gelten in den ersten sechs Monaten die Regeln des
Grundwehrdienstes (also nicht diese; für Pflichtverletzungen ab 2027 die ersten neun Monate), danach die für die Soldaten des
§ 51 (vor 2027: die für Zeitsoldaten), wobei in die Bemessungsgrundlage auch die Ausbildungsprämie
einzurechnen ist (§ 83 Abs 1); die Zuordnung ist Sache des Aufrufers. -/

/-- § 52 Abs 3 Satz 2: Gebühren die Bezüge im maßgebenden Monat nicht für den vollen Monat, ist die Bemessungsgrundlage das
    Dreißigfache der für den maßgebenden Tag gebührenden Bezüge. Beträge in Cent. @key 20008766/p52/abs3/satz2 -/
def bemessungsgrundlage52 (vollerMonat : Bool) (monatsbezug tagesbezug : Nat) : Nat :=
  if vollerMonat then monatsbezug else 30 * tagesbezug

/-- § 52 Abs 3 Satz 1: der Tag, dessen Bezüge maßgebend sind: im Senatsverfahren die Beschlussfassung, im Kommandantenverfahren
    die Verkündung, bei schriftlicher Entscheidung die Unterfertigung.
    @key 20008766/p52/abs3/satz1 -/
def massgebenderTag (senatsverfahren schriftlich : Bool) (beschlussfassung verkuendung unterfertigung : Datum) : Datum :=
  if senatsverfahren then beschlussfassung else if schriftlich then unterfertigung else verkuendung

/-- § 52 Abs 3 Satz 3 und 4: die Bezüge, aus denen die Bemessungsgrundlage gebildet wird: die des maßgebenden Monats oder Tages,
    sonst die letzten früheren derselben Wehrdienstleistung, sonst fiktive Bezüge des maßgebenden, sonst des letzten früheren
    ermittelbaren Monats oder Tages. `none`: nicht ermittelbar; das regelt der Text nicht.
    @key 20008766/p52/abs3/satz3
    @key 20008766/p52/abs3/satz4
    @key 20008766/p52/abs3/z1
    @key 20008766/p52/abs3/z2 -/
def bezuegeFuerBemessung (massgebend frueher fiktivMassgebend fiktivFrueher : Option Nat) : Option Nat :=
  massgebend.or (frueher.or (fiktivMassgebend.or fiktivFrueher))

/-- Die Geldbuße eines Soldaten außerhalb des Grundwehrdienstes und außerhalb eines Einsatzes (höchstens 15 vH). Ein Betrag, der
    nur die kaufmännisch gerundete Grenze einhält, ist `offen`. Zeitsoldaten fallen mit Pflichtverletzungen ab 2027 unter §§ 46
    und 47 mit anderer Grundlage (`offen`). @key 20008766/p52/abs1 -/
def geldbusse52 (stichtag tatAm : Datum) (zeitsoldat : Bool) (bemessung betrag : Nat) : Wertung :=
  if zeitsoldat && Datum.le wdrgAb tatAm then .offen
  else if Datum.le geltungsbeginn stichtag then
    if 100 * betrag ≤ 15 * bemessung then .ja
    else if 100 * betrag ≤ 15 * bemessung + 50 then .offen
    else .nein
  else .offen

/-- Die Geldstrafe: mehr als 15 vH, höchstens 350 vH. Zwischen exakter und gerundeter Grenze `offen`. Für
    Zeitsoldaten gibt es sie bei Pflichtverletzungen ab 2027 nicht (§ 46).
    @key 20008766/p52/abs1
    @key 20008766/p46 -/
def geldstrafe52 (stichtag tatAm : Datum) (zeitsoldat : Bool) (bemessung betrag : Nat) : Wertung :=
  if zeitsoldat && Datum.le wdrgAb tatAm then .nein
  else if Datum.le geltungsbeginn stichtag then
    if 100 * betrag ≤ 15 * bemessung then .nein
    else if 100 * betrag ≤ 15 * bemessung + 50 then .offen
    else if 100 * betrag ≤ 350 * bemessung then .ja
    else if 100 * betrag ≤ 350 * bemessung + 50 then .offen
    else .nein
  else .offen

/-- Die Geldstrafe eines Berufssoldaten des Ruhestandes: höchstens 350 vH, ohne Untergrenze im Text. @key 20008766/p58/abs2 -/
def geldstrafe58 (stichtag : Datum) (bemessung betrag : Nat) : Wertung :=
  if Datum.le geltungsbeginn stichtag then
    if 100 * betrag ≤ 350 * bemessung then .ja
    else if 100 * betrag ≤ 350 * bemessung + 50 then .offen
    else .nein
  else .offen

/-! ## Kostenbeitrag (§ 38 Abs 1) -/

/-- In welchem Verfahren die Strafe verhängt wurde. -/
inductive Verfahren where
  | kommandant
  | senat
  /-- Bundesverwaltungsgericht gegen ein Erkenntnis der Bundesdisziplinarbehörde. -/
  | gerichtGegenBehoerde
  deriving DecidableEq, Repr

/-- Die verhängte Strafe. -/
inductive Geldart where
  | geldbusse
  | geldstrafe
  | andere
  deriving DecidableEq, Repr

/-- 10 vH, kaufmännisch auf ganze Cent gerundet (§ 77 Abs 3). -/
def zehnVomHundert (strafe : Nat) : Nat := (strafe + 5) / 10

/-- Schuldet der Bestrafte einen Kostenbeitrag? Nur für Geldbuße oder Geldstrafe im Senatsverfahren oder vor dem Gericht gegen
    ein Erkenntnis der Bundesdisziplinarbehörde. @key 20008766/p38/abs1/satz2 -/
def beitragspflichtig (v : Verfahren) (art : Geldart) : Bool :=
  v != .kommandant && art != .andere

/-- Höhe des Kostenbeitrages in Cent. `none`: Rechtslage nicht gelesen oder der Deckel ist offen (Tat vor dem 1. September
    2024, Entscheidung danach, 10 vH über 360 Euro). `tatAm` ist der Tag der Pflichtverletzung.
    @key 20008766/p38/abs1/satz2 -/
def kostenbeitrag (tatAm entscheidung : Datum) (v : Verfahren) (art : Geldart) (strafe : Nat) : Option Nat :=
  if Datum.lt entscheidung geltungsbeginn then none
  else if !beitragspflichtig v art then some 0
  else if Datum.lt entscheidung deckel500Ab then some (min (zehnVomHundert strafe) 36000)
  else if Datum.lt tatAm deckel500Ab && decide (36000 < zehnVomHundert strafe) then none
  else some (min (zehnVomHundert strafe) 50000)

inductive Kostentraeger where
  | bund
  | beschuldigter
  deriving DecidableEq, Repr

/-- Die Kosten: Der Bund trägt die Verfahrenskosten, der Beschuldigte seinen Verteidiger und seine Vertrauensperson, außer bei
    bestelltem Verteidiger. Abs 3 spricht vom Verteidiger, den die Disziplinarbehörde bestellt; dass auch der im Senatsverfahren
    nach § 71 Z 1 vom Bundesminister bestellte den Beschuldigten nichts kostet, ist eine Lesart (`vonBehoerdeBestellt = true`).
    @key 20008766/p38/abs1/satz1
    @key 20008766/p38/abs3 -/
def verteidigerkosten (vonBehoerdeBestellt : Bool) : Kostentraeger :=
  if vonBehoerdeBestellt then .bund else .beschuldigter

/-! ## Ersatzgeldstrafe (§§ 50, 80 Abs 8) -/

/-- Welche Strafe nicht vollstreckt werden kann. -/
inductive Freiheitsstrafe where
  | ausgangVoll (tage : Nat)
  /-- Teilweiser Entzug: Zahl der Tage und Stunden je Tag. -/
  | ausgangTeil (tage stunden : Nat)
  | haft (tage : Nat)
  | arrest (tage : Nat)
  deriving DecidableEq, Repr

/-- Der Hundertsatz der Ersatzgeldstrafe in Zehntel vH (10 vH = 100). `none`: außerhalb des Höchstmaßes (§§ 48, 80), für die
    Lage nicht vorgesehen (Haft und Arrest nur, wenn sie im Einsatz verhängt wurden; § 82 Abs 4).
    @key 20008766/p50/abs4
    @key 20008766/p80/abs8 -/
def ersatzSatz (lage : Lage) : Freiheitsstrafe → Option Nat
  | .ausgangVoll tage =>
    match Strafrahmen.ausgangsHoechstTage lage with
    | some h => if 1 ≤ tage ∧ tage ≤ h then some (100 + 50 * tage) else none
    | none => none
  | .ausgangTeil tage stunden =>
    match Strafrahmen.ausgangsHoechstTage lage with
    | some h => if 1 ≤ tage ∧ tage ≤ h ∧ 1 ≤ stunden ∧ stunden ≤ 6 then some (100 + 7 * (tage * stunden)) else none
    | none => none
  | .haft tage => if lage = .einsatz ∧ 1 ≤ tage ∧ tage ≤ 14 then some (300 + 100 * tage) else none
  | .arrest tage => if lage = .einsatz ∧ 1 ≤ tage ∧ tage ≤ 14 then some (300 + 150 * tage) else none

/-- Die Ersatzgeldstrafe in Cent, kaufmännisch gerundet (§ 77 Abs 3). `grundlage` ist die Bemessungsgrundlage für die Geldbuße
    nach § 47 Abs 2 und 3, ohne die Erhöhung nach Abs 3a.
    @key 20008766/p50/abs4
    @key 20008766/p80/abs8 -/
def ersatzgeldstrafe (stichtag : Datum) (lage : Lage) (s : Freiheitsstrafe) (grundlage : Nat) : Option Nat :=
  if Datum.lt stichtag geltungsbeginn then none
  else (ersatzSatz lage s).map (fun p => (p * grundlage + 500) / 1000)

/-- Was geschieht mit einem Ausgangsverbot, das nicht (ganz) vollstreckt werden kann? -/
inductive Ersatzfall where
  /-- Das Ausgangsverbot wird vollstreckt. -/
  | ausgangsverbot
  /-- Schon in der Entscheidung wird für die nicht vollstreckbaren Teile eine Ersatzgeldstrafe verhängt (§ 50 Abs 2). -/
  | teilweiseInDerEntscheidung
  /-- Statt des Ausgangsverbotes eine Ersatzgeldstrafe in der Entscheidung (§ 50 Abs 3). -/
  | ganzInDerEntscheidung
  /-- Die Ersatzgeldstrafe tritt an die Stelle des nicht vollstreckten Verbotes; Bescheid (§ 50 Abs 1). -/
  | nachtraeglich
  deriving DecidableEq, Repr

/-- `nachEntlassung`: Die Entscheidung ist erst nach der Entlassung zu fällen. `absehbar`: Bei der Entscheidung ist abzusehen, dass
    nicht alles vollstreckt werden kann. `vollstreckbar`: Am Entlassungstag ist alles vollstreckt.
    @key 20008766/p50/abs1/satz1
    @key 20008766/p50/abs2
    @key 20008766/p50/abs3 -/
def ersatzfall (nachEntlassung absehbar vollstreckbar : Bool) : Ersatzfall :=
  if nachEntlassung then .ganzInDerEntscheidung
  else if absehbar then .teilweiseInDerEntscheidung
  else if vollstreckbar then .ausgangsverbot
  else .nachtraeglich

/-- Zusatzfolgen der Unfähigkeit zur Beförderung und der Degradierung im Einsatz nach dem Dienstverhältnis. -/
inductive Dienstart where
  | beamter
  | vertragsbediensteter
  | zeitsoldat
  /-- Ausbildungsdienst im siebenten bis neunten Monat. Vor 2027 galten ab dem siebenten Monat die Bestimmungen für
      Zeitsoldaten (§ 83 Abs 1 Z 2 alt), ausgenommen die Entlassung im Einsatz (§ 83 Abs 3 alt); seit 1. Jänner 2027 endet die
      erste Zeit erst mit dem neunten Monat (§ 83 Abs 1 neu). -/
  | ausbildungsdienstSiebenterBisNeunterMonat
  /-- Ausbildungsdienst ab dem zehnten Monat. -/
  | ausbildungsdienstAbZehntemMonat
  | sonstige
  deriving DecidableEq, Repr

inductive Zusatzfolge where
  | entlassungUndKeineAbfertigung
  | aufloesungUndErloeschenDerAnsprueche
  | vorzeitigeEntlassung
  | keine
  | offen
  deriving DecidableEq, Repr

/-- Außerhalb eines Einsatzes (§ 54 Abs 2 und 3) wird bei einem Dienstverhältnis dieses aufgelöst; im Einsatz gilt § 80 Abs 2 Z 2.
    Zeitsoldaten und Ausbildungsdienst richten sich nach dem Tag der Pflichtverletzung (§ 90 Abs 4). Für den Ausbildungsdienst
    im Einsatz bei Pflichtverletzungen ab 2027 nennt § 80 keine Folge, und ob § 54 Abs 3 daneben gilt, ist `offen`.
    @key 20008766/p54/abs2
    @key 20008766/p54/abs3
    @key 20008766/p80/abs2/z2 Vorfassung, im geltenden Text ohne Stelle. -/
def zusatzfolge (einsatz : Bool) (tatAm : Datum) : Dienstart → Zusatzfolge
  | .beamter => if einsatz then .entlassungUndKeineAbfertigung else .aufloesungUndErloeschenDerAnsprueche
  | .vertragsbediensteter => .aufloesungUndErloeschenDerAnsprueche
  | .zeitsoldat => if Datum.lt tatAm wdrgAb then .vorzeitigeEntlassung else .keine
  | .ausbildungsdienstAbZehntemMonat =>
    if Datum.lt tatAm wdrgAb then (if einsatz then .keine else .vorzeitigeEntlassung)
    else (if einsatz then .offen else .vorzeitigeEntlassung)
  | .ausbildungsdienstSiebenterBisNeunterMonat =>
    if Datum.lt tatAm wdrgAb && !einsatz then .vorzeitigeEntlassung else .keine
  | .sonstige => .keine

/-- Im Einsatz beginnt für noch wehrpflichtige Beamte und Vertragsbedienstete mit dem Ende des Dienstverhältnisses der
    Einsatzpräsenzdienst (§ 80 Abs 2 Z 2 lit d); bei Pflichtverletzungen vor 2027 (§ 90 Abs 4) auch für Zeitsoldaten mit dem
    Ende dieses Wehrdienstes (lit c und d alt). @key 20008766/p80/abs2/z2 -/
def einsatzpraesenzdienstBeginnt (einsatz nochWehrpflichtig : Bool) (tatAm : Datum) (d : Dienstart) : Bool :=
  einsatz && nochWehrpflichtig &&
    (d == .beamter || d == .vertragsbediensteter || (d == .zeitsoldat && Datum.lt tatAm wdrgAb))

example : zusatzfolge false ⟨2026, 12, 31⟩ .ausbildungsdienstSiebenterBisNeunterMonat = .vorzeitigeEntlassung := by decide
example : zusatzfolge true ⟨2026, 12, 31⟩ .ausbildungsdienstSiebenterBisNeunterMonat = .keine := by decide
example : zusatzfolge false ⟨2026, 12, 31⟩ .ausbildungsdienstAbZehntemMonat = .vorzeitigeEntlassung := by decide
example : zusatzfolge false ⟨2027, 1, 1⟩ .ausbildungsdienstSiebenterBisNeunterMonat = .keine := by decide
example : zusatzfolge false ⟨2027, 1, 1⟩ .ausbildungsdienstAbZehntemMonat = .vorzeitigeEntlassung := by decide
example : zusatzfolge true ⟨2027, 1, 1⟩ .ausbildungsdienstAbZehntemMonat = .offen := by decide
example : einsatzpraesenzdienstBeginnt true true ⟨2026, 12, 31⟩ .zeitsoldat = true := by decide
example : einsatzpraesenzdienstBeginnt true true ⟨2027, 1, 1⟩ .zeitsoldat = false := by decide

/-! ## Sätze -/

/-- Der Kostenbeitrag übersteigt nie 500 Euro, und vor dem 1. September 2024 nie 360 Euro. -/
theorem kostenbeitrag_hoechstens (t e : Datum) (v : Verfahren) (a : Geldart) (s b : Nat)
    (h : kostenbeitrag t e v a s = some b) : b ≤ 50000 ∧ (Datum.lt e deckel500Ab = true → b ≤ 36000) := by
  unfold kostenbeitrag at h
  split at h
  · cases h
  split at h
  · injection h with h; subst h; exact ⟨Nat.zero_le _, fun _ => Nat.zero_le _⟩
  split at h
  · injection h with h; subst h
    exact ⟨Nat.le_trans (Nat.min_le_right _ _) (by decide), fun _ => Nat.min_le_right _ _⟩
  rename_i hn
  split at h
  · cases h
  · injection h with h; subst h; exact ⟨Nat.min_le_right _ _, fun h' => absurd h' hn⟩

/-- Die Geldstrafe ist genau dann zulässig, wenn sie über 15 vH (auch gerundet) und höchstens 350 vH liegt. -/
theorem geldstrafe52_ja_gdw (st tat : Datum) (z : Bool) (bg b : Nat)
    (hz : (z && Datum.le wdrgAb tat) = false) :
    geldstrafe52 st tat z bg b = .ja ↔
      Datum.le geltungsbeginn st = true ∧ 15 * bg + 50 < 100 * b ∧ 100 * b ≤ 350 * bg := by
  unfold geldstrafe52
  simp only [hz, Bool.false_eq_true, ite_false]
  repeat' split
  all_goals simp_all
  all_goals omega

/-- Die Ersatzgeldstrafe für den vollen Entzug an mindestens zwei Tagen liegt immer über der höchsten Geldbuße außerhalb eines
    Einsatzes (15 vH = 150 Zehntel). -/
theorem ersatz_voll_ueber_geldbusse (tage s : Nat) (h2 : 2 ≤ tage) (h : ersatzSatz .grundwehr (.ausgangVoll tage) = some s) :
    150 < s := by
  simp only [ersatzSatz, Strafrahmen.ausgangsHoechstTage] at h
  split at h
  · injection h with h; omega
  · cases h

/-- Änderung durch das Wehrdienstreformgesetz: Für dieselbe Entscheidung entscheidet der Tag der Pflichtverletzung, ob ein
    Zeitsoldat eine Geldstrafe bekommen kann und ob ihn die Degradierung aus dem Wehrdienst entlässt. -/
theorem aenderung_wdrg_zeitsoldat :
    geldstrafe52 ⟨2027, 2, 1⟩ ⟨2026, 12, 31⟩ true 100000 20000 = .ja ∧
    geldstrafe52 ⟨2027, 2, 1⟩ ⟨2027, 1, 1⟩ true 100000 20000 = .nein ∧
    zusatzfolge true ⟨2026, 12, 31⟩ .zeitsoldat = .vorzeitigeEntlassung ∧
    zusatzfolge true ⟨2027, 1, 1⟩ .zeitsoldat = .keine := by decide

/-- Haft und Arrest gibt es als Ersatzstrafe nur, wenn sie im Einsatz verhängt wurden. -/
theorem haft_nur_einsatz (lage : Lage) (tage : Nat) (h : lage ≠ .einsatz) :
    ersatzSatz lage (.haft tage) = none ∧ ersatzSatz lage (.arrest tage) = none := by
  simp [ersatzSatz, h]

/-- Arrest wiegt bei gleicher Dauer schwerer als Haft. -/
theorem arrest_ueber_haft (tage h a : Nat) (hh : ersatzSatz .einsatz (.haft tage) = some h)
    (ha : ersatzSatz .einsatz (.arrest tage) = some a) : h < a := by
  simp only [ersatzSatz] at hh ha
  split at hh
  · split at ha
    · injection hh with hh; injection ha with ha; omega
    · rename_i h1 h2; exact absurd h1 h2
  · cases hh

/-- Ein Beispiel für jede Ausgangsart der Ersatzgeldstrafe (Bemessungsgrundlage 1.000 Euro). -/
theorem hdg_beispiel_ersatz :
    ersatzgeldstrafe ⟨2027, 1, 5⟩ .grundwehr (.ausgangVoll 14) 100000 = some 80000 ∧
    ersatzgeldstrafe ⟨2027, 1, 5⟩ .grundwehr (.ausgangVoll 15) 100000 = none ∧
    ersatzgeldstrafe ⟨2027, 1, 5⟩ .einsatz (.ausgangVoll 21) 100000 = some 115000 ∧
    ersatzgeldstrafe ⟨2027, 1, 5⟩ .grundwehr (.ausgangTeil 1 6) 100000 = some 14200 ∧
    ersatzgeldstrafe ⟨2027, 1, 5⟩ .grundwehr (.ausgangTeil 1 7) 100000 = none ∧
    ersatzgeldstrafe ⟨2027, 1, 5⟩ .grundwehr (.ausgangTeil 2 3) 100000 = some 14200 ∧
    ersatzgeldstrafe ⟨2027, 1, 5⟩ .grundwehr (.ausgangTeil 15 1) 100000 = none ∧
    ersatzgeldstrafe ⟨2027, 1, 5⟩ .einsatz (.haft 1) 100000 = some 40000 ∧
    ersatzgeldstrafe ⟨2027, 1, 5⟩ .einsatz (.arrest 14) 100000 = some 240000 ∧
    ersatzgeldstrafe ⟨2014, 1, 21⟩ .grundwehr (.ausgangVoll 1) 100000 = none := by decide

theorem beispiel_kostenbeitrag :
    kostenbeitrag ⟨2024, 1, 1⟩ ⟨2024, 8, 31⟩ .senat .geldstrafe 500000 = some 36000 ∧
    kostenbeitrag ⟨2024, 9, 1⟩ ⟨2024, 9, 1⟩ .senat .geldstrafe 500000 = some 50000 ∧
    kostenbeitrag ⟨2024, 9, 1⟩ ⟨2024, 9, 1⟩ .senat .geldstrafe 600000 = some 50000 ∧
    kostenbeitrag ⟨2024, 8, 31⟩ ⟨2024, 9, 1⟩ .senat .geldstrafe 500000 = none ∧
    kostenbeitrag ⟨2024, 8, 31⟩ ⟨2024, 9, 1⟩ .senat .geldstrafe 200000 = some 20000 ∧
    kostenbeitrag ⟨2027, 1, 1⟩ ⟨2027, 2, 1⟩ .kommandant .geldbusse 20000 = some 0 ∧
    kostenbeitrag ⟨2027, 1, 1⟩ ⟨2027, 2, 1⟩ .gerichtGegenBehoerde .geldbusse 20005 = some 2001 ∧
    kostenbeitrag ⟨2027, 1, 1⟩ ⟨2027, 2, 1⟩ .senat .andere 20000 = some 0 ∧
    kostenbeitrag ⟨2013, 1, 1⟩ ⟨2014, 1, 21⟩ .senat .geldstrafe 20000 = none := by decide

theorem beispiel_geld52 :
    geldbusse52 ⟨2027, 1, 5⟩ ⟨2027, 1, 5⟩ false 100000 15000 = .ja ∧ geldbusse52 ⟨2027, 1, 5⟩ ⟨2027, 1, 5⟩ false 100000 15001 = .nein ∧
    geldbusse52 ⟨2027, 1, 5⟩ ⟨2027, 1, 5⟩ false 10005 1501 = .offen ∧ geldbusse52 ⟨2013, 1, 5⟩ ⟨2013, 1, 5⟩ false 100000 1 = .offen ∧
    geldstrafe52 ⟨2027, 1, 5⟩ ⟨2027, 1, 5⟩ false 100000 15000 = .nein ∧ geldstrafe52 ⟨2027, 1, 5⟩ ⟨2027, 1, 5⟩ false 100000 15001 = .ja ∧
    geldstrafe52 ⟨2027, 1, 5⟩ ⟨2027, 1, 5⟩ false 100000 350000 = .ja ∧ geldstrafe52 ⟨2027, 1, 5⟩ ⟨2027, 1, 5⟩ false 100000 350001 = .nein ∧
    geldstrafe52 ⟨2027, 1, 5⟩ ⟨2027, 1, 5⟩ false 10005 1501 = .offen ∧ geldstrafe52 ⟨2027, 1, 5⟩ ⟨2027, 1, 5⟩ false 10001 35004 = .offen ∧
    geldstrafe58 ⟨2027, 1, 5⟩ 100000 1 = .ja ∧ geldstrafe58 ⟨2027, 1, 5⟩ 100000 350000 = .ja ∧
    geldstrafe58 ⟨2027, 1, 5⟩ 100000 350001 = .nein ∧ geldstrafe58 ⟨2027, 1, 5⟩ 10001 35004 = .offen ∧
    geldstrafe58 ⟨2013, 1, 5⟩ 100000 1 = .offen ∧
    bemessungsgrundlage52 true 300000 12000 = 300000 ∧ bemessungsgrundlage52 false 300000 12000 = 360000 ∧
    geldbusse52 ⟨2027, 1, 5⟩ ⟨2027, 1, 4⟩ true 100000 1 = .offen ∧ geldbusse52 ⟨2027, 1, 5⟩ ⟨2026, 1, 4⟩ true 100000 1 = .ja := by decide

theorem beispiel_sonstiges :
    schuldspruchOhneStrafeMoeglich .ja .ja = .ja ∧ schuldspruchOhneStrafeMoeglich .ja .nein = .nein ∧
    zahlDerStrafen true 3 = some 1 ∧ zahlDerStrafen false 3 = none ∧
    entlassungZulaessig false true .ja = .ja ∧ entlassungZulaessig false true .nein = .nein ∧
    entlassungZulaessig false false .ja = .nein ∧ entlassungZulaessig true true .ja = .nein ∧
    haftNichtAusgeschlossen .einsatz .nein .ja = .ja ∧ haftNichtAusgeschlossen .grundwehr .ja .ja = .nein ∧
    haftDauerImRahmen 24 = .ja ∧ haftDauerImRahmen 336 = .ja ∧ haftDauerImRahmen 360 = .nein ∧ haftDauerImRahmen 30 = .offen ∧
    haftDauerImRahmen 23 = .nein ∧
    haftAufzuschieben .nein .nein .nein = .nein ∧ haftAufzuschieben .nein .ja .nein = .ja ∧
    unfaehigkeitVerhaengbar .rekrut = true ∧ unfaehigkeitVerhaengbar .hoeher = false ∧
    befoerderungGesperrt ⟨2027, 3, 1⟩ ⟨2030, 3, 1⟩ = true ∧ befoerderungGesperrt ⟨2027, 3, 1⟩ ⟨2030, 3, 2⟩ = false ∧
    befoerderungGesperrt ⟨2027, 3, 1⟩ ⟨2027, 2, 28⟩ = false ∧
    ruhestandsfolge true = .rekrutMitSperre ∧ ruhestandsfolge false = .dienstgradErlischt ∧
    verteidigerkosten true = .bund ∧ verteidigerkosten false = .beschuldigter ∧
    ersatzfall true false false = .ganzInDerEntscheidung ∧ ersatzfall false true false = .teilweiseInDerEntscheidung ∧
    ersatzfall false false true = .ausgangsverbot ∧ ersatzfall false false false = .nachtraeglich ∧
    zusatzfolge true ⟨2027, 1, 4⟩ .beamter = .entlassungUndKeineAbfertigung ∧
    zusatzfolge false ⟨2027, 1, 4⟩ .beamter = .aufloesungUndErloeschenDerAnsprueche ∧
    zusatzfolge true ⟨2027, 1, 4⟩ .vertragsbediensteter = .aufloesungUndErloeschenDerAnsprueche ∧
    zusatzfolge false ⟨2027, 1, 4⟩ .ausbildungsdienstAbZehntemMonat = .vorzeitigeEntlassung ∧
    zusatzfolge true ⟨2027, 1, 4⟩ .ausbildungsdienstAbZehntemMonat = .offen ∧
    zusatzfolge true ⟨2026, 1, 4⟩ .ausbildungsdienstAbZehntemMonat = .keine ∧
    zusatzfolge false ⟨2027, 1, 4⟩ .sonstige = .keine ∧
    zusatzfolge false ⟨2026, 12, 31⟩ .ausbildungsdienstSiebenterBisNeunterMonat = .vorzeitigeEntlassung ∧
    zusatzfolge true ⟨2026, 12, 31⟩ .ausbildungsdienstSiebenterBisNeunterMonat = .keine ∧
    zusatzfolge false ⟨2027, 1, 1⟩ .ausbildungsdienstSiebenterBisNeunterMonat = .keine ∧
    einsatzpraesenzdienstBeginnt true true ⟨2026, 1, 4⟩ .ausbildungsdienstSiebenterBisNeunterMonat = false ∧
    einsatzpraesenzdienstBeginnt true true ⟨2027, 1, 4⟩ .beamter = true ∧
    einsatzpraesenzdienstBeginnt false true ⟨2027, 1, 4⟩ .beamter = false ∧
    einsatzpraesenzdienstBeginnt true false ⟨2027, 1, 4⟩ .vertragsbediensteter = false ∧
    einsatzpraesenzdienstBeginnt true true ⟨2027, 1, 4⟩ .zeitsoldat = false ∧
    einsatzpraesenzdienstBeginnt true true ⟨2026, 12, 31⟩ .zeitsoldat = true ∧
    degradierungMilizZulaessig 3 1 true = true ∧ degradierungMilizZulaessig 3 0 false = true ∧
    degradierungMilizZulaessig 3 1 false = false ∧ degradierungMilizZulaessig 3 3 true = false ∧
    massgebenderTag true true ⟨2027, 1, 4⟩ ⟨2027, 1, 5⟩ ⟨2027, 1, 8⟩ = ⟨2027, 1, 4⟩ ∧
    massgebenderTag false false ⟨2027, 1, 4⟩ ⟨2027, 1, 5⟩ ⟨2027, 1, 8⟩ = ⟨2027, 1, 5⟩ ∧
    massgebenderTag false true ⟨2027, 1, 4⟩ ⟨2027, 1, 5⟩ ⟨2027, 1, 8⟩ = ⟨2027, 1, 8⟩ ∧
    bezuegeFuerBemessung (some 4) (some 3) (some 2) (some 1) = some 4 ∧
    bezuegeFuerBemessung none (some 3) (some 2) (some 1) = some 3 ∧
    bezuegeFuerBemessung none none (some 2) (some 1) = some 2 ∧
    bezuegeFuerBemessung none none none (some 1) = some 1 ∧
    bezuegeFuerBemessung none none none none = none := by decide

example : (150 : Nat) < 200 :=
  ersatz_voll_ueber_geldbusse 2 200 (by decide) (by decide)
example : (400 : Nat) < 450 := arrest_ueber_haft 1 400 450 (by decide) (by decide)
example : ersatzSatz .grundwehr (.haft 3) = none := (haft_nur_einsatz .grundwehr 3 (by decide)).1
example : (36000 : Nat) ≤ 50000 :=
  (kostenbeitrag_hoechstens ⟨2024, 1, 1⟩ ⟨2024, 8, 31⟩ .senat .geldstrafe 500000 36000 (by decide)).1
example : geldstrafe52 ⟨2027, 1, 5⟩ ⟨2027, 1, 4⟩ false 100000 20000 = .ja :=
  (geldstrafe52_ja_gdw _ _ _ _ _ (by decide)).2 ⟨by decide, by decide, by decide⟩

end AustrianLawLean.HDG.Disziplinarstrafen
