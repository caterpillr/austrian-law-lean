import AustrianLawLean.EO.Mitwirkung27a
import AustrianLawLean.ZPO.UnterbrechungVerfahren
import AustrianLawLean.EO.Zustaendigkeit5b
import AustrianLawLean.EO.Vollzug16

/-!
# Verbindung und Trennung der Exekutionsverfahren, Tod des Verpflichteten (§§ 33, 34 EO)

Das Modul erfasst die Pflicht, alle Exekutionsverfahren auf das bewegliche Vermögen wegen einer Geldforderung gegen einen Verpflichteten zu verbinden, samt Übersendung des Verbindungsbeschlusses und den Kosten des Abs 3 (§ 33 Abs 1 und 3), die Trennung nach der Bewilligung (§ 33 Abs 2 und 4) und die Fortführung der Exekution nach dem Tod des Verpflichteten mit Erbantrittserklärung, Verlassenschaftskurator oder einstweiligem Vertreter des Nachlasses (§ 34). Tage als `ZPO.UebergangRegel.KalenderTag`; der Baustein `Mitwirkung27a.zuvor27a` kommt aus `Mitwirkung27a`, die Sichten aus `Zustaendigkeit5b` (`Zustaendigkeit5b.Sicht5b`, `Zustaendigkeit5b.beide5b`), die Empfänger des Verbindungsbeschlusses aus der Aufzählung der Organe `Vollzug16.Organ16`. § 34 wird mit der Unterbrechung des Prozesses durch den Tod einer Partei verglichen (§ 155 ZPO, `ZPO.UnterbrechungVerfahren`).

Fassung: RIS, geltende Fassung vom 20. Dezember 2026, CC BY 4.0, EO (Gesetzesnummer `10001700`): § 33 (`NOR40233547`), § 34 (`NOR40237067`).

Zitate:
* **§ 33 EO:**
  * § 33 Abs 1 Satz 1: „Alle Exekutionsverfahren auf das bewegliche Vermögen zur Hereinbringung einer Geldforderung gegen einen Verpflichteten sind zu verbinden.“
  * § 33 Abs 1 Satz 2: „Ein nach Erteilung des Vollzugsauftrags ergehender Verbindungsbeschluss ist dem Verwalter und dem Vollstreckungsorgan zu übersenden.“
  * § 33 Abs 2: „Wird eine Exekution nach Abs. 1 mit einem Antrag auf Exekution auf das unbewegliche Vermögen zur Hereinbringung einer Geldforderung verbunden, so sind die Verfahren nach der Exekutionsbewilligung zu trennen.“
  * § 33 Abs 3: „Abs. 1 gilt auch für die Hereinbringung der Kosten bei einer Exekution zur Erwirkung von Handlungen, Duldungen oder Unterlassungen, bei der Räumungsexekution erst nach Durchführung der Räumung.“
  * § 33 Abs 4: „Wird die Exekution gegen mehr als einen Verpflichteten bewilligt, so sind die Verfahren nach der Exekutionsbewilligung zu trennen.“
* **§ 34 EO:**
  * § 34 Abs 1 Satz 1: „Stirbt der Verpflichtete nach Bewilligung der Exekution, so kann diese, sobald eine Erbantrittserklärung angebracht oder ein Verlassenschaftskurator ernannt ist, in Ansehung des hinterlassenen Vermögens ohne neuerliche Bewilligung in Vollzug gesetzt oder fortgeführt werden.“
  * § 34 Abs 1 Satz 2: „Sonst muss der betreibende Gläubiger zu diesem Behufe die Bestellung eines einstweiligen Vertreters des Nachlasses beantragen.“
  * § 34 Abs 1 Satz 3: „Der Antrag kann bei dem zur Abhandlung des Nachlasses oder bei dem zur Bewilligung der Exekution zuständigen Gericht gestellt werden.“
  * § 34 Abs 2: „Eine bei Lebzeiten des Verpflichteten begonnene Exekution auf Liegenschaften kann ohne vorherige Bestellung eines einstweiligen Nachlassvertreters fortgeführt werden, wenn die zur Einleitung der Zwangsverwaltung oder Zwangsversteigerung notwendige bücherliche Anmerkung noch vor dem Tode des Verpflichteten erfolgt ist.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 20. Dezember 2026, Justiz, mit Text, erste 10 Treffer: § 33 (2 Treffer), § 34 (8 Treffer); alle Treffer gelesen. Nicht abgefragt: VwGH und VfGH. Rechtssätze im Wortlaut:
* § 33, OGH **RS0032983** (`ECLI:AT:OGH0002:1994:RS0032983`, 3Ob15/94; 1Ob58/13f; 2013-05-21): »Ist das Exekutionsgericht vom Bewilligungsgericht verschieden, hat der Exekutionsvollzug erst dann begonnen, wenn die Ausfertigungen bei dem vom Bewilligungsgericht als Exekutionsgericht bezeichneten Gericht eingetroffen sind, mag dieses Gericht auch für den Exekutionsvollzug unzuständig gewesen sein.« Einordnung: Betrifft eine frühere Fassung des § 33 (Ersuchen um Vollzug an ein anderes Gericht); für den geltenden § 33 nicht einschlägig, nicht modelliert.
* § 33, OGH **RS0000689** (`ECLI:AT:OGH0002:1966:RS0000689`, 3Ob6/66; 3Ob61/89; 1989-06-28): »Schon die Übersendung des Bewilligungsbeschlusses schließt ein solches Ersuchen im Sinne des § 33 EO in sich; denn gerade zum Zwecke des Vollzuges wird der Beschluß übersendet.« Einordnung: Ebenfalls zur früheren Fassung (Ersuchen um Vollzug); nicht einschlägig, nicht modelliert.
* § 34, OGH **RS0000690** (`ECLI:AT:OGH0002:1952:RS0000690`, 2Ob79/52; 3Ob120/68; 3Ob129/20x; 2021-01-20): »Ist der Verpflichtete nach Schaffung des Exekutionstitels, jedoch vor Einleitung des Exekutionsverfahrens gestorben, so ist § 34 EO analog anzuwenden.« Einordnung: Als Sicht der Rechtsprechung in `fortfuehrung34` (siehe Spannungen); die Berichtigung der Parteibezeichnung nach § 6 ZPO ist nicht modelliert.
* § 34, OGH **RS0000311** (`ECLI:AT:OGH0002:1977:RS0000311`, 3Ob110/77; 3Ob111/77; 3Ob17/83; 3Ob324/02x; 3Ob14/11x; 2011-03-22): »Der Parteiwechsel tritt erst mit dem Zeitpunkt der Eintrittserklärung des neuen Gläubigers ein.« Einordnung: Wechsel auf der Seite des Gläubigers durch Abtretung; nicht Gegenstand des § 34, nicht modelliert.
* § 34, OGH **RS0000321** (`ECLI:AT:OGH0002:1955:RS0000321`, 7Ob431/55; 3Ob118/76; 3Ob130/82; 1982-10-06): »Das gegen eine "Verlassenschaft bzw deren Erben" eingeleitete Exekutionsverfahren ist nichtig, wenn zur Zeit der Erlassung der Exekutionsbewilligung schon eingeantwortet war. Die Exekution kann nur gegen die Erben als selbständige Rechtssubjekte geführt werden.« Einordnung: `gegenNachlass34` (`ausgeschlossen` nach der Einantwortung).
* § 34, OGH **RS0000692** (`ECLI:AT:OGH0002:1974:RS0000692`, 5Ob35/74; 1974-04-17): »Wenn noch keine Erbserklärung abgegeben und kein Verlassenschaftskurator bestellt worden ist, kann der betreibende Gläubiger in sinngemäßer Anwendung des § 811 ABGB und des § 34 Abs 1 EO die Bestellung eines Verwalters beim Abhandlungsgericht, in dringenden Fällen beim Exekutionsgericht beantragen.« Einordnung: Als Sicht der Rechtsprechung in `antragsgericht34` (siehe Spannungen); der zweite Satz (Exekution gegen die Verlassenschaft mit Kurator) bestätigt `fortfuehrung34`.
* § 34, OGH **RS0000693** (`ECLI:AT:OGH0002:1974:RS0000693`, 5Ob35/74; 1974-04-17): »Bis zur Einantwortung haftet für Nachlaßverbindlichkeiten nur der Nachlaß. Auf den Nachlaß kann nur wegen Nachlaßschulden Exekution geführt werden.« Einordnung: Notwendige Bedingung in `gegenNachlass34`.
* § 34, OGH **RS0000350** (`ECLI:AT:OGH0002:1961:RS0000350`, 3Ob34/61; 1961-01-25): »Stirbt der betreibende Gläubiger, so treten sein Nachlaß und nach der Einantwortung sein Erbe in das Exekutionsverfahren ein.« Einordnung: Tod des Gläubigers, nicht des Verpflichteten; nicht modelliert.
* § 34, OGH **RS0000694** (`ECLI:AT:OGH0002:1959:RS0000694`, 3Ob71/59; 1959-03-03): »Wurde eine Exekution auf ein gebundenes Gewerbe des Verpflichteten zu dessen Lebzeiten bewilligt, so kann diese Exekution trotz Deszendentenfortbetriebes durch die Witwe und die Kinder auch nach dem Tode des Verpflichteten weitergeführt werden, soferne die Voraussetzungen des § 34 Abs 1 EO erfüllt sind.« Einordnung: Bestätigt `fortfuehrung34`; der Fortbetrieb ist keine Eingabe.
* § 34, OGH **RS0000054** (`ECLI:AT:OGH0002:1953:RS0000054`, 2Ob84/53; 1953-02-11): »Es fehlt an dem auch für das Exekutionsverfahren begriffsnotwendigen Zweiparteienverhältnis« (Exekution gegen einen Verstorbenen bzw. seinen längst eingeantworteten Nachlass); »Das Verfahren wurde daher gegen eine nicht existente Rechtspersönlichkeit eingeleitet und ist aus diesem Grunde nichtig.« Einordnung: Wie RS0000321 (`gegenNachlass34`).

## Spannungen

### Tod vor Einleitung des Exekutionsverfahrens
**Art:** Analogie

**Wortlaut:** § 34 Abs 1 Satz 1 EO: „Stirbt der Verpflichtete nach Bewilligung der Exekution, so kann diese, sobald eine Erbantrittserklärung angebracht oder ein Verlassenschaftskurator ernannt ist, in Ansehung des hinterlassenen Vermögens ohne neuerliche Bewilligung in Vollzug gesetzt oder fortgeführt werden.“ (`NOR40237067`)

**Rechtsprechung:** OGH RS0000690, zuletzt 2021: »Ist der Verpflichtete nach Schaffung des Exekutionstitels, jedoch vor Einleitung des Exekutionsverfahrens gestorben, so ist § 34 EO analog anzuwenden.«

**Modell:** `fortfuehrung34` rechnet beide Sichten: Tod vor der Bewilligung nach dem Wortlaut ‚nicht geregelt‘, nach der Rechtsprechung wie nach der Bewilligung; `fortfuehrungBeide34` gibt dort `offen` (`fortfuehrung34_sichten`). Für einen Tod nach der Bewilligung stimmen die Sichten für alle Eingaben überein (`fortfuehrung34_nach_bewilligung_gleich`).

### Antrag beim Exekutionsgericht in dringenden Fällen
**Art:** Einschränkung

**Wortlaut:** § 34 Abs 1 Satz 3 EO: „Der Antrag kann bei dem zur Abhandlung des Nachlasses oder bei dem zur Bewilligung der Exekution zuständigen Gericht gestellt werden.“ (`NOR40237067`)

**Rechtsprechung:** OGH RS0000692, Entscheidung von 1974: »Wenn noch keine Erbserklärung abgegeben und kein Verlassenschaftskurator bestellt worden ist, kann der betreibende Gläubiger in sinngemäßer Anwendung des § 811 ABGB und des § 34 Abs 1 EO die Bestellung eines Verwalters beim Abhandlungsgericht, in dringenden Fällen beim Exekutionsgericht beantragen.«

**Modell:** `antragsgericht34` rechnet beide Sichten: beim Bewilligungsgericht nach dem Wortlaut `besteht`; nach der Rechtsprechung ist die Dringlichkeit (Wertung) notwendige Bedingung, ohne sie `ausgeschlossen` (Folgerung aus der Gegenüberstellung ‚beim Abhandlungsgericht, in dringenden Fällen beim Exekutionsgericht‘); beim Abhandlungsgericht in beiden `besteht`. `antragsgerichtBeide34` gibt ohne Dringlichkeit `offen` (`antragsgericht34_sichten`). Der Rechtssatz ist von 1974; ob er zur geltenden Fassung des Satzes 3 noch trägt, ist nicht geprüft.

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **Tod am Tag der Bewilligung (§ 34 Abs 1 Satz 1):** ‚nach Bewilligung‘ verlangt eine Reihenfolge; am selben Tag kennt das Modell die Uhrzeit nicht (`offen`).
* **Mit dem einstweiligen Vertreter (§ 34 Abs 1 Satz 2):** Dass nach seiner Bestellung fortgeführt werden kann, folgt aus ‚zu diesem Behufe‘; der Satz sagt es nicht ausdrücklich (`fortfuehrung34`).
* **Gleicher Tag (§ 33 Abs 1 Satz 2):** Ergeht der Verbindungsbeschluss am Tag des Vollzugsauftrags, ist offen, ob er ‚nach Erteilung‘ ergeht (`uebersendung33`).
* **Kosten des Abs 3:** Das Modell nimmt an, dass die Kosten aus dem beweglichen Vermögen hereingebracht werden (`erfasst33`).

## Befunde

Das Modul `Verbindung33` bildet §§ 33 und 34 in Definitionen und Sätzen ab; alle Sätze sind vollständig bewiesen.

* **Symmetrie (`verbinden33_symm`):** Für alle Verfahren ist die Verbindungspflicht symmetrisch.
* **Abs 1 und 4 (`trennung33_keine_verbindung`):** Für alle Verfahren gegen mehrere Verpflichtete gibt es keine Verbindungspflicht nach Abs 1, nur die Trennung nach Abs 4.
* **Übersendung (`uebersendung33_grenze`):** Vollzugsauftrag am 7. 12. 2026: Beschluss am 8. 12. zu übersenden, am 7. 12. `offen`, am 6. 12. ‚nicht geregelt‘.
* **Abweichung von § 155 ZPO (`fortfuehrung34_und_155ZPO`):** Für jede Vertretung durch einen Rechtsanwalt unterbricht im Prozess der Tod der Partei das Verfahren nicht (`ZPO.UnterbrechungVerfahren.unterbrechungBeiTodWortlaut`); im Exekutionsverfahren kann für jeden Tod nach der Bewilligung ohne Erbantrittserklärung, Kurator oder einstweiligen Vertreter nicht fortgeführt werden (Folgerung aus ‚Sonst muss … beantragen‘ und ‚zu diesem Behufe‘). § 34 kennt die Vertretung nicht als Voraussetzung; das gilt daher auch bei anwaltlicher Vertretung. Mit dem Kurator stimmen beide überein (`ZPO.UnterbrechungVerfahren.unterbrechungDauert`). § 34 ist eine andere Anordnung im Sinn des § 78 Abs 1 EO.
* **Verschiedene Verpflichtete (`verbinden33_beispiele`):** Räumungskosten vor der Räumung schließen die Verbindung nur gegen denselben Verpflichteten aus; gegen verschiedene oder mehrere Verpflichtete sagt Abs 1 nichts.

**Annahmen:**

* **Übergangsrecht:** § 33 Abs 1 gilt auch für ältere Verfahren, wenn sie beim selben Gericht anhängig sind (§ 502 Abs 2 EO, `Uebergang502.verbindung502`), auch nach einer Überweisung nach § 502 Abs 4. Für § 33 Abs 2 ff und § 34 ist angenommen, dass der Exekutionsantrag nach dem 30. Juni 2021 bei Gericht eingelangt ist (§ 502 Abs 1 Satz 2). Für ältere Verfahren gilt die frühere Fassung, soweit die Gesamtreform 2021 die Bestimmungen geändert hat; dieses Modul rechnet sie nicht.
* Kodierung: Pflicht oder Befugnis = `besteht`; ausdrücklich ausgeschlossen (‚erst nach Durchführung der Räumung‘, ‚nur gegen die Erben‘, ‚nur wegen Nachlaßschulden‘) = `ausgeschlossen`; ‚Norm schweigt‘ = ‚nicht geregelt‘. ‚kann‘ in § 34 ist eine Befugnis.
* Verpflichtete und Gerichte sind Nummern; ein Verfahren ohne Verpflichteten ist eine unmögliche Eingabe (`none`).
* Tage als `KalenderTag`; die Reihenfolge innerhalb eines Tages ist keine Eingabe.
* Wer Vollstreckungsorgan oder Verwalter ist (§ 24 EO, `Vollstreckungsorgan24.vollstreckungsorgan24`), ist hier keine Eingabe; die Empfänger des Beschlusses sind die Organe der Aufzählung `Vollzug16.Organ16`.

## Mutationstest

Erster Lauf (`tools/mutiere.py`, `-j 1`, vor dem Review): 28 Mutanten, 22 gültig, 22 getötet, 0 überlebt, 6 ungültig; Handmutanten für `erfasst33` brechen den Bau.

Nachlauf nach dem Review (nur `verbinden33`, `uebersendung33`, `antragsgericht34`, `antragsgerichtBeide34`, `fortfuehrungBeide34`): 15 Mutanten, 9 gültig, 9 getötet, 0 überlebt, 6 ungültig. Ohne gültigen Mutanten des Werkzeugs: `uebersendung33`, `antragsgericht34`, `antragsgerichtBeide34`; sieben Handmutanten (Kopien unter dem Scratch-Verzeichnis: Übersendung an das Gericht `besteht`, `notwendigeBedingung` statt `folgeWenn`, ohne Dringlichkeit ‚nicht geregelt‘, mit Dringlichkeit ‚nicht geregelt‘, anderes Gericht `ausgeschlossen`, beide Sichten nur Wortlaut, nur Rechtsprechung) brechen alle den Bau.

## Nicht modelliert

Alle Stellen der §§ 33 und 34 sind zugeordnet. Ferner nicht abgebildet: die Bestellung des einstweiligen Vertreters selbst (§ 811 ABGB), die Nichtigkeit als Verfahrensfolge, die Berichtigung der Parteibezeichnung (§ 6 ZPO, RS0000690), der Parteiwechsel auf Gläubigerseite (RS0000311), der Tod des Gläubigers (RS0000350) und die beiden Rechtssätze zur früheren Fassung des § 33 (RS0032983, RS0000689).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 33, 34 EO, OGH RS0000690, RS0000692, RS0000321, RS0000693 | `verbinden33_symm`, `trennung33_keine_verbindung`, `fortfuehrung34_sichten`, `fortfuehrung34_nach_bewilligung_gleich`, `fortfuehrung34_und_155ZPO`, `antragsgericht34_sichten`

namespace AustrianLawLean.EO.Verbindung33

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)
open AustrianLawLean.ZPO.Revisionszulaessigkeit502 (ausschlussWenn folgeWenn notwendigeBedingung)
open AustrianLawLean.ZPO.UebergangRegel (KalenderTag kt)
open AustrianLawLean.EO.Mitwirkung27a (zuvor27a)
open AustrianLawLean.EO.Zustaendigkeit5b (Sicht5b beide5b)

/-! ## Verbindung (§ 33) -/

/-- Worauf die Exekution geführt wird (§ 33). -/
inductive Gegenstand33 where
  | beweglich
  | unbeweglich
  deriving DecidableEq, Repr

/-- Wozu die Exekution geführt wird (§ 33 Abs 1 und 3). -/
inductive Zweck33 where
  /-- Hereinbringung einer Geldforderung (Abs 1). -/
  | geldforderung
  /-- Hereinbringung der Kosten bei einer Exekution zur Erwirkung von Handlungen, Duldungen oder Unterlassungen (Abs 3). -/
  | kostenHandlungDuldungUnterlassung
  /-- Hereinbringung der Kosten bei der Räumungsexekution; `durchgefuehrt`: die Räumung ist durchgeführt (Abs 3). -/
  | kostenRaeumung (durchgefuehrt : Bool)
  /-- Ein anderer Zweck. -/
  | anderer
  deriving DecidableEq, Repr

/-- Ein Exekutionsverfahren: Gegenstand, Zweck und die Verpflichteten (als Nummern). -/
structure Verfahren33 where
  gegenstand : Gegenstand33
  zweck : Zweck33
  verpflichtete : List Nat
  deriving DecidableEq, Repr

/-- **§ 33 Abs 1 Satz 1 und Abs 3 (Erfassung):** Fällt das Verfahren unter die Verbindungspflicht? Exekution auf das bewegliche Vermögen zur Hereinbringung einer Geldforderung `besteht`; Abs 3: ‚gilt auch für die Hereinbringung der Kosten bei einer Exekution zur Erwirkung von Handlungen, Duldungen oder Unterlassungen‘ (`besteht`), ‚bei der Räumungsexekution erst nach Durchführung der Räumung‘ (vorher `ausgeschlossen`). Unbewegliches Vermögen und andere Zwecke: ‚nicht geregelt‘. Annahme: Die Kosten des Abs 3 werden aus dem beweglichen Vermögen hereingebracht.
    * @key p33/abs1/satz1
    * @key p33/abs3 -/
def erfasst33 (v : Verfahren33) : Ausgang :=
  match v.gegenstand, v.zweck with
  | .beweglich, .geldforderung => .besteht
  | .beweglich, .kostenHandlungDuldungUnterlassung => .besteht
  | .beweglich, .kostenRaeumung true => .besteht
  | .beweglich, .kostenRaeumung false => .ausgeschlossen
  | _, _ => .nichtGeregelt

/-- **§ 33 Abs 1 Satz 1:** ‚Alle Exekutionsverfahren auf das bewegliche Vermögen zur Hereinbringung einer Geldforderung gegen einen Verpflichteten sind zu verbinden‘: Richten sich beide gegen denselben einen Verpflichteten, `besteht` die Pflicht, wenn beide erfasst sind (`erfasst33`), und ist sie `ausgeschlossen`, wenn eines vor der Räumung steht (Abs 3: ‚erst nach Durchführung der Räumung‘). Verschiedene Verpflichtete oder mehrere in einem Verfahren: Abs 1 sagt nichts, auch nicht vor der Räumung (‚nicht geregelt‘, kein Umkehrschluss; für mehrere gilt Abs 4, `trennung33`). Ein Verfahren ohne Verpflichteten: `none`.
    * @key p33/abs1/satz1 -/
def verbinden33 (a b : Verfahren33) : Option Ausgang :=
  if a.verpflichtete = [] ∨ b.verpflichtete = [] then none
  else match a.verpflichtete, b.verpflichtete with
    | [x], [y] =>
      if x = y then
        if erfasst33 a = .ausgeschlossen ∨ erfasst33 b = .ausgeschlossen then some .ausgeschlossen
        else if erfasst33 a = .besteht ∧ erfasst33 b = .besteht then some .besteht
        else some .nichtGeregelt
      else some .nichtGeregelt
    | _, _ => some .nichtGeregelt

/-- **§ 33 Abs 1 Satz 2:** ‚Ein nach Erteilung des Vollzugsauftrags ergehender Verbindungsbeschluss ist dem Verwalter und dem Vollstreckungsorgan zu übersenden‘: Liegt der Vollzugsauftrag vor dem Beschluss (`zuvor27a`), `besteht` die Pflicht gegenüber beiden; am selben Tag `offen`; ein früherer Beschluss: ‚nicht geregelt‘. Empfänger nach der Aufzählung der Organe `Vollzug16.Organ16`; dem Gericht gegenüber ‚nicht geregelt‘.
    * @key p33/abs1/satz2 -/
def uebersendung33 (vollzugsauftrag : Option KalenderTag) (beschluss : KalenderTag) (e : Vollzug16.Organ16) : Ausgang :=
  match e with
  | .gericht => .nichtGeregelt
  | _ => folgeWenn (zuvor27a vollzugsauftrag beschluss)

/-- **§ 33 Abs 2 und 4:** Sind die Verfahren nach der Exekutionsbewilligung zu trennen? Abs 2: eine Exekution nach Abs 1, die mit einem Antrag auf Exekution auf das unbewegliche Vermögen zur Hereinbringung einer Geldforderung verbunden wird; Abs 4: die Exekution ‚gegen mehr als einen Verpflichteten bewilligt‘. Nach der Bewilligung `besteht`; vor ihr ‚nicht geregelt‘ (‚nach der Exekutionsbewilligung‘). Keine Verpflichteten: `none`.
    * @key p33/abs2
    * @key p33/abs4 -/
def trennung33 (v : Verfahren33) (mitAntragAufUnbeweglichesVerbunden bewilligt : Bool) : Option Ausgang :=
  if v.verpflichtete = [] then none
  else
    let abs2 := erfasst33 v = .besteht ∧ mitAntragAufUnbeweglichesVerbunden
    let abs4 := 1 < v.verpflichtete.length
    some (if bewilligt ∧ (abs2 ∨ abs4) then .besteht else .nichtGeregelt)

/-! ## Tod des Verpflichteten (§ 34) -/

/-- Wer den Nachlass vertritt oder für ihn eingetreten ist (§ 34 Abs 1). -/
inductive Stand34 where
  /-- Eine Erbantrittserklärung ist angebracht. -/
  | erbantrittserklaerung
  /-- Ein Verlassenschaftskurator ist ernannt. -/
  | verlassenschaftskurator
  /-- Ein einstweiliger Vertreter des Nachlasses ist auf Antrag des Gläubigers bestellt (Satz 2). -/
  | einstweiligerVertreter
  /-- Nichts davon. -/
  | keiner
  deriving DecidableEq, Repr

/-- **§ 34 Abs 1 und 2 (je Sicht):** Kann die Exekution nach dem Tod des Verpflichteten in Ansehung des hinterlassenen Vermögens ohne neuerliche Bewilligung in Vollzug gesetzt oder fortgeführt werden? Voraussetzung ist der Tod ‚nach Bewilligung der Exekution‘ (Tod am Tag der Bewilligung: `offen`). Mit Erbantrittserklärung oder Verlassenschaftskurator `besteht` (Satz 1); ‚sonst‘ muss der Gläubiger ‚zu diesem Behufe‘ die Bestellung eines einstweiligen Vertreters beantragen (Satz 2: ohne ihn `ausgeschlossen`, mit ihm `besteht`, Folgerung aus ‚zu diesem Behufe‘); Abs 2: eine bei Lebzeiten begonnene Liegenschaftsexekution, deren bücherliche Anmerkung vor dem Tod erfolgt ist, kann ohne vorherige Bestellung fortgeführt werden (`besteht`). Anderes Vermögen als das hinterlassene: ‚nicht geregelt‘. Tod vor der Bewilligung: nach dem **Wortlaut** ‚nicht geregelt‘; nach der **Rechtsprechung** (OGH RS0000690, ausdrücklich analog) wie nach der Bewilligung.
    * @key p34/abs1/satz1
    * @key p34/abs1/satz2
    * @key p34/abs2 -/
def fortfuehrung34 (s : Sicht5b) (bewilligung tod : KalenderTag) (hinterlassenesVermoegen : Bool) (stand : Stand34)
    (liegenschaftAngemerktVorTod : Bool) : Ausgang :=
  let kern : Ausgang :=
    if !hinterlassenesVermoegen then .nichtGeregelt
    else match stand with
      | .keiner => if liegenschaftAngemerktVorTod then .besteht else .ausgeschlossen
      | _ => .besteht
  if Datum.lt bewilligung.val tod.val then kern
  else match s with
    | .rechtsprechung => kern
    | .wortlaut => if bewilligung.val = tod.val ∧ kern ≠ .nichtGeregelt then .offen else .nichtGeregelt

/-- **§ 34 Abs 1 (beide Sichten):** gleich, dann dieser Ausgang; sonst `offen`.
    * @key p34/abs1/satz1 -/
def fortfuehrungBeide34 (bewilligung tod : KalenderTag) (hinterlassenesVermoegen : Bool) (stand : Stand34) (liegenschaftAngemerktVorTod : Bool) : Ausgang :=
  beide5b (fortfuehrung34 .wortlaut bewilligung tod hinterlassenesVermoegen stand liegenschaftAngemerktVorTod)
    (fortfuehrung34 .rechtsprechung bewilligung tod hinterlassenesVermoegen stand liegenschaftAngemerktVorTod)

/-- **§ 34 Abs 1 Satz 2 und Abs 2:** Muss der Gläubiger die Bestellung eines einstweiligen Vertreters beantragen? ‚Sonst‘ (weder Erbantrittserklärung noch Kurator noch Vertreter) `besteht` das Erfordernis, außer bei der vor dem Tod angemerkten Liegenschaftsexekution (Abs 2: ‚ohne vorherige Bestellung‘, `ausgeschlossen`). Sonst ‚nicht geregelt‘.
    * @key p34/abs1/satz2
    * @key p34/abs2 -/
def vertreterZuBeantragen34 (stand : Stand34) (liegenschaftAngemerktVorTod : Bool) : Ausgang :=
  match stand with
  | .keiner => if liegenschaftAngemerktVorTod then .ausgeschlossen else .besteht
  | _ => .nichtGeregelt

/-- **§ 34 Abs 1 Satz 3 (je Sicht):** Bei welchem Gericht kann der Antrag gestellt werden? Nach dem **Wortlaut** ‚bei dem zur Abhandlung des Nachlasses oder bei dem zur Bewilligung der Exekution zuständigen Gericht‘ (`besteht`; ein anderes ‚nicht geregelt‘). Nach der **Rechtsprechung** (OGH RS0000692, 1974) beim Abhandlungsgericht, ‚in dringenden Fällen beim Exekutionsgericht‘ (hier das Bewilligungsgericht): Dringlichkeit (Wertung) ist eine notwendige Bedingung, ohne sie `ausgeschlossen` (Folgerung aus der Gegenüberstellung der beiden Gerichte; das Wort ‚nur‘ steht nicht im Rechtssatz). Ist sie erfüllt, gibt Satz 3 die Befugnis (`besteht`).
    * @key p34/abs1/satz3 -/
def antragsgericht34 (s : Sicht5b) (abhandlungsgericht bewilligungsgericht g : Nat) (dringend : Wertung) : Ausgang :=
  if g = abhandlungsgericht then .besteht
  else if g = bewilligungsgericht then
    match s with
    | .wortlaut => .besteht
    | .rechtsprechung =>
      match dringend with
      | .ja => .besteht
      | .nein => .ausgeschlossen
      | .offen => .offen
  else .nichtGeregelt

/-- **§ 34 Abs 1 Satz 3 (beide Sichten):** gleich, dann dieser Ausgang; sonst `offen`.
    * @key p34/abs1/satz3 -/
def antragsgerichtBeide34 (abhandlungsgericht bewilligungsgericht g : Nat) (dringend : Wertung) : Ausgang :=
  beide5b (antragsgericht34 .wortlaut abhandlungsgericht bewilligungsgericht g dringend)
    (antragsgericht34 .rechtsprechung abhandlungsgericht bewilligungsgericht g dringend)

/-- **OGH RS0000321, RS0000054 und RS0000693 (zu § 34):** Exekution gegen die Verlassenschaft: War bei der Bewilligung schon eingeantwortet, ist das Verfahren nichtig, die Exekution kann ‚nur gegen die Erben‘ geführt werden (`ausgeschlossen`). Bis zur Einantwortung ‚kann nur wegen Nachlaßschulden Exekution geführt werden‘ (notwendige Bedingung, Wertung).
    * Keine Stelle des Gesetzes; Rechtssätze zu § 34. -/
def gegenNachlass34 (eingeantwortetBeiBewilligung : Bool) (nachlassschuld : Wertung) : Ausgang :=
  if eingeantwortetBeiBewilligung then .ausgeschlossen else notwendigeBedingung nachlassschuld

/-! ## Sätze -/

/-- Muster: ein Verfahren gegen einen Verpflichteten. -/
def musterVerfahren33 (g : Gegenstand33) (z : Zweck33) (p : Nat) : Verfahren33 := ⟨g, z, [p]⟩

/-- **§ 33 Abs 1 und 3:** Zwei Fahrnisexekutionen wegen Geld gegen denselben Verpflichteten: verbinden; gegen verschiedene ‚nicht geregelt‘; Kosten einer Unterlassungsexekution: verbinden; Räumungskosten vor der Räumung gegen denselben Verpflichteten `ausgeschlossen`, gegen einen anderen oder neben einem Verfahren gegen mehrere ‚nicht geregelt‘, nach der Räumung verbinden; Liegenschaft ‚nicht geregelt‘; ohne Verpflichteten `none`. -/
theorem verbinden33_beispiele :
    verbinden33 (musterVerfahren33 .beweglich .geldforderung 1) (musterVerfahren33 .beweglich .geldforderung 1) = some .besteht ∧
    verbinden33 (musterVerfahren33 .beweglich .geldforderung 1) (musterVerfahren33 .beweglich .geldforderung 2) = some .nichtGeregelt ∧
    verbinden33 (musterVerfahren33 .beweglich .geldforderung 1) (musterVerfahren33 .beweglich .kostenHandlungDuldungUnterlassung 1) = some .besteht ∧
    verbinden33 (musterVerfahren33 .beweglich .geldforderung 1) (musterVerfahren33 .beweglich (.kostenRaeumung false) 1) = some .ausgeschlossen ∧
    verbinden33 (musterVerfahren33 .beweglich .geldforderung 1) (musterVerfahren33 .beweglich (.kostenRaeumung false) 2) = some .nichtGeregelt ∧
    verbinden33 (musterVerfahren33 .beweglich (.kostenRaeumung false) 1) ⟨.beweglich, .geldforderung, [1, 2]⟩ = some .nichtGeregelt ∧
    verbinden33 (musterVerfahren33 .beweglich (.kostenRaeumung false) 1) (musterVerfahren33 .unbeweglich .geldforderung 1) = some .ausgeschlossen ∧
    verbinden33 (musterVerfahren33 .beweglich .geldforderung 1) (musterVerfahren33 .beweglich (.kostenRaeumung true) 1) = some .besteht ∧
    verbinden33 (musterVerfahren33 .beweglich .geldforderung 1) (musterVerfahren33 .unbeweglich .geldforderung 1) = some .nichtGeregelt ∧
    verbinden33 (musterVerfahren33 .beweglich .geldforderung 1) (musterVerfahren33 .beweglich .anderer 1) = some .nichtGeregelt ∧
    verbinden33 (musterVerfahren33 .beweglich .geldforderung 1) ⟨.beweglich, .geldforderung, [1, 2]⟩ = some .nichtGeregelt ∧
    verbinden33 (musterVerfahren33 .beweglich .geldforderung 1) ⟨.beweglich, .geldforderung, []⟩ = none := by
  decide

/-- **Satz (§ 33 Abs 1, für alle Verfahren):** Die Verbindungspflicht ist symmetrisch. -/
theorem verbinden33_symm (a b : Verfahren33) : verbinden33 a b = verbinden33 b a := by
  obtain ⟨ga, za, pa⟩ := a
  obtain ⟨gb, zb, pb⟩ := b
  unfold verbinden33
  rcases pa with _ | ⟨x, _ | ⟨x', xs⟩⟩ <;> rcases pb with _ | ⟨y, _ | ⟨y', ys⟩⟩ <;>
    simp only [List.cons_ne_nil, false_or, or_self, ite_true, ite_false, or_comm, and_comm, eq_comm]

/-- **Grenze (§ 33 Abs 1 Satz 2):** Vollzugsauftrag am 7. 12. 2026: Beschluss am 8. 12. zu übersenden (an Verwalter und Organ), am 7. 12. `offen`, am 6. 12. ‚nicht geregelt‘; ohne Vollzugsauftrag ‚nicht geregelt‘. -/
theorem uebersendung33_grenze :
    uebersendung33 (some (kt 2026 12 7)) (kt 2026 12 8) .verwalter = .besteht ∧
    uebersendung33 (some (kt 2026 12 7)) (kt 2026 12 8) .vollstreckungsorgan = .besteht ∧
    uebersendung33 (some (kt 2026 12 7)) (kt 2026 12 8) .gericht = .nichtGeregelt ∧
    uebersendung33 (some (kt 2026 12 7)) (kt 2026 12 7) .verwalter = .offen ∧
    uebersendung33 (some (kt 2026 12 7)) (kt 2026 12 6) .verwalter = .nichtGeregelt ∧
    uebersendung33 none (kt 2026 12 6) .verwalter = .nichtGeregelt := by
  decide

/-- **§ 33 Abs 2 und 4:** Nach der Bewilligung trennen bei zwei Verpflichteten oder bei Verbindung mit einem Antrag auf das unbewegliche Vermögen; vor der Bewilligung ‚nicht geregelt‘; ein Verpflichteter ohne Liegenschaftsantrag ‚nicht geregelt‘. -/
theorem trennung33_beispiele :
    trennung33 ⟨.beweglich, .geldforderung, [1, 2]⟩ false true = some .besteht ∧
    trennung33 ⟨.beweglich, .geldforderung, [1, 2]⟩ false false = some .nichtGeregelt ∧
    trennung33 (musterVerfahren33 .beweglich .geldforderung 1) true true = some .besteht ∧
    trennung33 (musterVerfahren33 .beweglich .geldforderung 1) false true = some .nichtGeregelt ∧
    trennung33 (musterVerfahren33 .beweglich .anderer 1) true true = some .nichtGeregelt ∧
    trennung33 ⟨.unbeweglich, .anderer, [1, 2]⟩ false true = some .besteht ∧
    trennung33 ⟨.beweglich, .geldforderung, []⟩ true true = none := by
  decide

/-- **Satz (§ 33 Abs 1 und 4, für alle Verfahren):** Wo nach Abs 4 zu trennen ist, gibt es keine Verbindungspflicht nach Abs 1. -/
theorem trennung33_keine_verbindung (a b : Verfahren33) (h : 1 < a.verpflichtete.length) :
    verbinden33 a b ≠ some .besteht := by
  obtain ⟨ga, za, pa⟩ := a
  obtain ⟨gb, zb, pb⟩ := b
  unfold verbinden33
  rcases pa with _ | ⟨x, _ | ⟨x', xs⟩⟩
  · simp at h
  · simp at h
  · rcases pb with _ | ⟨y, _ | ⟨y', ys⟩⟩ <;> simp only [List.cons_ne_nil, or_false, false_or, ite_true, ite_false] <;> (try split) <;> simp

/-- **§ 34, Tod nach der Bewilligung:** Bewilligung am 1. 12. 2026, Tod am 8. 12. 2026: mit Erbantrittserklärung, Kurator oder einstweiligem Vertreter `besteht`; ohne `ausgeschlossen`, außer bei der vor dem Tod angemerkten Liegenschaftsexekution; anderes Vermögen ‚nicht geregelt‘. Antrag auf den Vertreter nötig, außer bei der angemerkten Liegenschaft. -/
theorem fortfuehrung34_beispiele :
    fortfuehrungBeide34 (kt 2026 12 1) (kt 2026 12 8) true .erbantrittserklaerung false = .besteht ∧
    fortfuehrungBeide34 (kt 2026 12 1) (kt 2026 12 8) true .verlassenschaftskurator false = .besteht ∧
    fortfuehrungBeide34 (kt 2026 12 1) (kt 2026 12 8) true .einstweiligerVertreter false = .besteht ∧
    fortfuehrungBeide34 (kt 2026 12 1) (kt 2026 12 8) true .keiner false = .ausgeschlossen ∧
    fortfuehrungBeide34 (kt 2026 12 1) (kt 2026 12 8) true .keiner true = .besteht ∧
    fortfuehrungBeide34 (kt 2026 12 1) (kt 2026 12 8) false .erbantrittserklaerung false = .nichtGeregelt ∧
    vertreterZuBeantragen34 .keiner false = .besteht ∧ vertreterZuBeantragen34 .keiner true = .ausgeschlossen ∧
    vertreterZuBeantragen34 .verlassenschaftskurator false = .nichtGeregelt := by
  decide

/-- **Spannung, Tod vor der Bewilligung (Rechtssatz im Kopf):** Tod am 30. 11. 2026, Bewilligung am 1. 12. 2026, Erbantrittserklärung: nach dem Wortlaut ‚nicht geregelt‘, nach der Rechtsprechung (analog) `besteht`; beide zusammen `offen`. Tod am Tag der Bewilligung: Wortlaut `offen`. -/
theorem fortfuehrung34_sichten :
    fortfuehrung34 .wortlaut (kt 2026 12 1) (kt 2026 11 30) true .erbantrittserklaerung false = .nichtGeregelt ∧
    fortfuehrung34 .rechtsprechung (kt 2026 12 1) (kt 2026 11 30) true .erbantrittserklaerung false = .besteht ∧
    fortfuehrungBeide34 (kt 2026 12 1) (kt 2026 11 30) true .erbantrittserklaerung false = .offen ∧
    fortfuehrung34 .wortlaut (kt 2026 12 1) (kt 2026 12 1) true .erbantrittserklaerung false = .offen ∧
    fortfuehrung34 .wortlaut (kt 2026 12 1) (kt 2026 12 1) false .erbantrittserklaerung false = .nichtGeregelt ∧
    fortfuehrung34 .rechtsprechung (kt 2026 12 1) (kt 2026 11 30) true .keiner false = .ausgeschlossen := by
  decide

/-- **Spannung (RS0000692):** Abhandlungsgericht 1, Bewilligungsgericht 2: Antrag beim Bewilligungsgericht nach dem Wortlaut `besteht`, nach der Rechtsprechung in dringenden Fällen `besteht`, sonst `ausgeschlossen`, offene Dringlichkeit `offen`; beide Sichten zusammen ohne Dringlichkeit `offen`, mit ihr `besteht`; beim Abhandlungsgericht in beiden `besteht`; bei Gericht 3 ‚nicht geregelt‘. Sind Abhandlungs- und Bewilligungsgericht dasselbe, `besteht` auch ohne Dringlichkeit. -/
theorem antragsgericht34_sichten :
    antragsgericht34 .wortlaut 1 2 2 .nein = .besteht ∧ antragsgericht34 .rechtsprechung 1 2 2 .nein = .ausgeschlossen ∧
    antragsgericht34 .rechtsprechung 1 2 2 .ja = .besteht ∧ antragsgericht34 .rechtsprechung 1 2 2 .offen = .offen ∧
    antragsgericht34 .rechtsprechung 1 2 1 .nein = .besteht ∧ antragsgericht34 .wortlaut 1 2 3 .ja = .nichtGeregelt ∧
    antragsgericht34 .rechtsprechung 1 2 3 .ja = .nichtGeregelt ∧ antragsgericht34 .rechtsprechung 2 2 2 .nein = .besteht ∧
    antragsgerichtBeide34 1 2 2 .nein = .offen ∧ antragsgerichtBeide34 1 2 2 .ja = .besteht ∧ antragsgerichtBeide34 1 2 2 .offen = .offen ∧
    antragsgerichtBeide34 1 2 1 .nein = .besteht ∧ antragsgerichtBeide34 1 2 3 .ja = .nichtGeregelt := by
  decide

/-- **RS0000321, RS0000054, RS0000693:** Schon eingeantwortet: `ausgeschlossen`; vorher nur wegen Nachlassschulden. -/
theorem gegenNachlass34_beispiele :
    gegenNachlass34 true .ja = .ausgeschlossen ∧ gegenNachlass34 false .nein = .ausgeschlossen ∧
    gegenNachlass34 false .ja = .nichtGeregelt ∧ gegenNachlass34 false .offen = .offen := by
  decide

/-- **Abweichung von `ZPO.UnterbrechungVerfahren` (§ 155 ZPO, über § 78 Abs 1 EO; für jede Vertretung durch einen Rechtsanwalt und jeden Tod nach der Bewilligung):** Für jede Vertretung `v` der verstorbenen Partei mit Rechtsanwalt unterbricht im Prozess ihr Tod das Verfahren nicht (`ausgeschlossen`); im Exekutionsverfahren kann nach § 34 ohne Erbantrittserklärung, Kurator oder einstweiligen Vertreter nicht fortgeführt werden (`ausgeschlossen`; Folgerung aus ‚Sonst muss … beantragen‘ und ‚zu diesem Behufe‘). Die Vertretung ist keine Eingabe von `fortfuehrung34`: § 34 unterscheidet nicht danach, darum gilt der zweite Teil für jede Vertretung, auch die anwaltliche (§ 34 ist eine andere Anordnung im Sinn des § 78 Abs 1). Gleich ist das Ende durch den Kurator: Im Prozess endet die Unterbrechung mit der Aufnahme durch den früh beantragten Kurator, im Exekutionsverfahren kann mit dem Kurator fortgeführt werden. -/
theorem fortfuehrung34_und_155ZPO (v : ZPO.UnterbrechungVerfahren.Vertretung) (hv : v.rechtsanwalt = true) (b t : KalenderTag)
    (h : Datum.lt b.val t.val = true) :
    ZPO.UnterbrechungVerfahren.unterbrechungBeiTodWortlaut v = .ausgeschlossen ∧
    fortfuehrungBeide34 b t true .keiner false = .ausgeschlossen ∧
    ZPO.UnterbrechungVerfahren.unterbrechungDauert true true .durchKurator = .ausgeschlossen ∧
    fortfuehrungBeide34 b t true .verlassenschaftskurator false = .besteht := by
  refine ⟨?_, ?_, rfl, ?_⟩
  · simp [ZPO.UnterbrechungVerfahren.unterbrechungBeiTodWortlaut, ZPO.UnterbrechungVerfahren.Vertretung.vertreten, hv]
  · simp [fortfuehrungBeide34, fortfuehrung34, h, beide5b]
  · simp [fortfuehrungBeide34, fortfuehrung34, h, beide5b]

/-- **Satz (§ 34, für alle Eingaben):** Die Sichten weichen nur ab, wenn der Verpflichtete nicht nach der Bewilligung gestorben ist. -/
theorem fortfuehrung34_nach_bewilligung_gleich (b t : KalenderTag) (h : Datum.lt b.val t.val = true) (v : Bool) (st : Stand34) (l : Bool) :
    fortfuehrung34 .wortlaut b t v st l = fortfuehrung34 .rechtsprechung b t v st l := by
  simp [fortfuehrung34, h]

end AustrianLawLean.EO.Verbindung33
