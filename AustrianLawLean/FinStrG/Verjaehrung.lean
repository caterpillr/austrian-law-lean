import AustrianLawLean.BAO.Fristen
import AustrianLawLean.BAO.Verjaehrung
import AustrianLawLean.FinStrG.Geltung

/-!
# Verjährung der Strafbarkeit (§ 31 FinStrG)

Fassung: RIS, geltende Fassung am 23. Dezember 2026, CC BY 4.0. FinStrG § 31 (`NOR40264216`). Die
Verjährung der Vollstreckbarkeit (§ 32) steht in `Vollstreckungsverjaehrung`.

Frühere Fassungen des Abs 2: § 49b zählt seit 15. August 2018 zu den drei Jahren (`NOR40205276`), die zehn Jahre gelten seit
22. Juli 2023 (`NOR40254859`). Davor galt für § 49b ein Jahr, für den Abgabenbetrug fünf Jahre. Die übrigen Erweiterungen
haben keine Tat mit kürzerer Frist getroffen: § 49a kam zugleich mit dem Tatbestand (1. August 2008, `NOR40099535`), §§ 49c und
49d (23. Oktober 2019, `NOR40218693`) und § 49e (`NOR40254859`) davor, § 51b zugleich (20. Juli 2024, `NOR40264216`); beim
Umsatzsteuerbetrug (§ 40, strafbar seit 23. Juli 2019) war am 22. Juli 2023 noch keine Frist von fünf Jahren abgelaufen. Für Taten
vor der Einführung des Tatbestands (`tatbestandAb`) ist das Ergebnis `offen`: Sie waren nach dieser Bestimmung nicht strafbar.

Zitate:
* **§ 31 Abs 1 FinStrG:** „Die Strafbarkeit eines Finanzvergehens erlischt durch Verjährung. Die
  Verjährungsfrist beginnt, sobald die mit Strafe bedrohte Tätigkeit abgeschlossen ist oder das mit Strafe
  bedrohte Verhalten aufhört. Gehört zum Tatbestand ein Erfolg, so beginnt die Verjährungsfrist erst mit dessen
  Eintritt zu laufen. Sie beginnt aber nie früher zu laufen als die Verjährungsfrist für die Festsetzung der
  Abgabe, gegen die sich die Straftat richtet.“
* **§ 31 Abs 2 FinStrG:** „Die Verjährungsfrist beträgt für den Abgabenbetrug (§ 39) mit einem 500 000 Euro
  übersteigenden strafbestimmenden Wertbetrag und für den grenzüberschreitenden Umsatzsteuerbetrug (§ 40) zehn
  Jahre, für Finanzordnungswidrigkeiten nach §§ 49 bis 49e und § 51b drei Jahre, für andere
  Finanzordnungswidrigkeiten ein Jahr und für die übrigen Finanzvergehen fünf Jahre.“
* **§ 31 Abs 3 FinStrG:** „Begeht der Täter während der Verjährungsfrist ein vorsätzliches Finanzvergehen, auf
  das § 25 oder § 191 StPO nicht anzuwenden ist, so tritt die Verjährung nicht ein, bevor auch für diese Tat die
  Verjährungsfrist abgelaufen ist.“
* **§ 31 Abs 4 FinStrG:** „In die Verjährungsfrist werden nicht eingerechnet: a) die Zeit, während der nach einer
  gesetzlichen Vorschrift die Verfolgung nicht eingeleitet oder fortgesetzt werden kann; b) die Zeit, während
  der wegen der Tat gegen den Täter ein Strafverfahren bei der Staatsanwaltschaft, bei Gericht, bei einer
  Finanzstrafbehörde oder beim Bundesfinanzgericht geführt wird; c) die Zeit von der Einbringung einer
  Beschwerde an den Verfassungsgerichtshof oder einer Revision an den Verwaltungsgerichtshof bezüglich des
  Finanzstrafverfahrens oder der mit diesem im Zusammenhang stehenden Abgaben- oder Monopolverfahren bis zur
  deren Erledigung; d) die Probezeit nach § 203 Abs. 1 StPO sowie die Fristen zur Zahlung eines Geldbetrages
  samt allfälliger Schadensgutmachung und zur Erbringung gemeinnütziger Leistungen samt allfälligem
  Tatfolgenausgleich (§§ 200 Abs. 2 und 3, 201 Abs. 1 und 3 StPO).“
* **§ 31 Abs 5 Satz 1 FinStrG:** „Bei Finanzvergehen, für deren Verfolgung die Finanzstrafbehörde zuständig ist,
  erlischt die Strafbarkeit jedenfalls, wenn seit dem Beginn der Verjährungsfrist zehn Jahre und gegebenenfalls
  die in Abs. 4 lit. c genannte Zeit verstrichen sind.“
* **§ 31 Abs 5 Satz 2 FinStrG:** „Bei Finanzvergehen nach § 49a FinStrG erlischt die Strafbarkeit jedenfalls, wenn
  dieser Zeitraum ab dem Ende der Anzeigefrist gemäß § 121a Abs. 4 BAO oder der Mitteilungsfrist nach § 109b Abs. 6
  EStG 1988 verstrichen ist.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfragen am 23. Dezember 2026 nach Norm § 31: VwGH 39 Treffer (die ersten zwanzig gelesen), Justiz 43 (die ersten zwanzig
gelesen), VfGH 2. Das Bundesfinanzgericht ist nicht durchsucht.
* **OGH RS0116876:** »Ob eine Tat verjährt ist, richtet sich grundsätzlich nach dem im Entscheidungszeitpunkt geltenden
  Recht, nach früherem Recht nur dann, wenn die Verjährung bereits unter dessen Geltung eingetreten war. Ein dem Ausscheiden einer
  Verjährungsnorm aus dem Rechtsbestand nachfolgender Zeitablauf hat bei dem die außer Kraft getretene Verjährungsbestimmung
  betreffenden Günstigkeitsvergleich gemäß § 4 Abs 2 FinStrG außer Betracht zu bleiben.« Darum rechnet
  `verjaehrt` jede Fassung des Abs 2 nur bis zu dem Tag, an dem sie gegolten hat.
* **OGH RS0133123:** Bleibt die Tat beim Versuch, beginnt die Frist auch bei Erfolgsdelikten nach Abs 1 Satz 2. **OGH
  RS0118617:** Beim Versuch der Abgabenverkürzung beginnt sie mit der Einreichung der Steuererklärung.
* **OGH RS0086462:** Ist die Abgabe bescheidmäßig festzusetzen, beginnt die Frist erst mit der Zustellung des Bescheides,
  der sie verkürzt festsetzt.
* **OGH RS0132862:** Abs 3 erfasst nur spätere vorsätzliche Finanzvergehen; andere strafbare Handlungen hemmen nicht.
  **OGH RS0128998:** Bei Tatmehrheit verjährt grundsätzlich jede Tat für sich.
* **OGH RS0132861, RS0133841:** Bei gerichtlich strafbaren Finanzvergehen hemmt erst das Verfahren, das die
  Staatsanwaltschaft oder das Gericht führt, nicht schon der Beginn des Strafverfahrens nach § 1 Abs 2 StPO.
* **VwGH 99/16/0090:** Beim Beginn der Frist ist stets auf § 208 BAO Bedacht zu nehmen.
* **VwGH 96/15/0167:** Bei einem fortgesetzten Delikt beginnt die Frist des Abs 5 erst mit dem Erfolg des letzten Teilakts;
  der VwGH schließt sich damit dem OGH (12 Os 35/91) ausdrücklich nicht an, der von Einzeldelikten ausgeht. Die Spannung
  bleibt offen: Welcher Tag das Ende der Tat ist, ist eine Eingabe.
* **VwGH 2000/14/0001** (ECLI:AT:VWGH:2005:2000140001.X02): »Für den durch das Ausbleiben des tatbildlichen
  Erfolges gekennzeichneten Versuch gilt - da es ja in seinem Wesen liegt, dass die Tat nicht mit einem Erfolg
  abschließt - uneingeschränkt die Regel, wonach die Verjährungsfrist beginnt, sobald die Straftat abgeschlossen
  ist oder das strafbare Verhalten aufhört« (`Tat.erfolgEintritt = none` beim Versuch).
* **VwGH 2007/15/0165** (ECLI:AT:VWGH:2007:2007150165.X01): »Nach ständiger Rechtsprechung des
  Verwaltungsgerichtshofes wird ein Finanzstrafverfahren bereits mit der ersten Verfolgungshandlung anhängig im
  Sinne des § 31 Abs. 4 lit. b FinStrG« (die Hemmung beginnt also mit der ersten Verfolgungshandlung; im Modell
  trägt der Aufrufer die Tage ein).
* **VwGH 2002/16/0149** (ECLI:AT:VWGH:2002:2002160149.X01): Beim Günstigkeitsvergleich nach § 4 Abs 2 »sind auch die
  Strafaufhebungsgründe miteinander zu vergleichen. Die Verjährung zählt zu den Strafaufhebungsgründen.« Zur kürzeren alten
  Frist führt das nur, wenn sie noch unter der alten Fassung abgelaufen ist (OGH RS0116876).
* **VwGH Ra 2025/13/0112** (ECLI:AT:VWGH:2026:RA2025130112.L02): Die Annahme der verlängerten Verjährungsfrist
  des § 207 Abs 2 BAO nach abgabenrechtlichen Maßstäben besagt nicht, dass nach finanzstrafrechtlichen
  Maßstäben eine hinterzogene Abgabe vorliegt. Die Verjährung der Abgabe und die der Strafe laufen darum
  getrennt (`strafe_kann_vor_abgabe_verjaehren`).

## Befunde

* **Strafe verjährt eher als die Abgabe (`strafe_kann_vor_abgabe_verjaehren`):** Bei einer Abgabenhinterziehung
  mit Erfolg am 30. Juni 2019 (Entstehung 31. Dezember 2018) ist die Strafbarkeit am 5. Dezember 2026 längst
  verjährt (fünf Jahre), das Recht, die hinterzogene Abgabe festzusetzen, besteht aber noch bis Ende 2028
  (zehn Jahre, § 207 Abs 2 Satz 2 BAO; Modul `BAO/Verjaehrung.lean`).
* **Beginn nie vor der Festsetzungsverjährung (`beginn_nie_vor_festsetzungsverjaehrung`):** Die Strafverjährung
  beginnt nie vor dem Ablauf des Entstehungsjahres der Abgabe (§ 208 Abs 1 lit a BAO).
* **Hemmung verlängert nie weniger (`hemmung_monoton`);** zehn Jahre sind bei der Finanzstrafbehörde die Obergrenze
  (plus Zeit der Beschwerde an den VfGH und Revision an den VwGH, `abs5_nie_ueber_zehn_jahre`), beim Gericht gibt es
  keine solche Grenze (`gericht_keine_obergrenze`).
* **Längere Fristen wirken nicht zurück (`frist_nach_fassung`):** Ein schwerer Abgabenbetrug mit Erfolg am 30. Juni 2018
  ist seit 1. Juli 2023 verjährt; einen Monat später begangen, ist er es erst nach dem 30. Juli 2028.
* **Folgetat (`folgetat_nie_kuerzer`):** Eine vorsätzliche weitere Tat während der Frist verlängert die
  Verjährung der ersten nie nach unten.
* **Fristlängen (`fristen_gestaffelt`):** ein Jahr, drei Jahre, fünf Jahre, zehn Jahre, aufsteigend.

**Annahmen:** Zeitpunkte sind Tageszahlen; „die Frist beginnt“ am Tag des Beginns, sie endet mit dem
gleichen Kalendertag nach den Jahren; verjährt ist, wer nach dem Ende gefragt wird (`ende < heute`). Die Dauer der
Hemmung (Abs 4) ist eine Eingabe in Tagen (alle Zeiträume zusammengerechnet; Überschneidungen zieht der Aufrufer
ab). Ob die
Folgetat ein vorsätzliches Finanzvergehen ist, auf das weder § 25 noch § 191 StPO anzuwenden ist, ist eine Wertung; ihr
eigenes Ende ist eine Eingabe. Für Entscheidungen vor 2008 ist sie nach der damaligen Fassung zu beurteilen (`NOR40051965`: ausgenommen
waren fahrlässige Finanzvergehen und solche nach § 25; § 191 StPO war noch nicht genannt).

**Lesarten:**
* Endet die alte Frist am letzten Tag der alten Fassung, ist die Verjährung noch unter ihr eingetreten. Gegenlesart: Sie tritt
  erst mit dem Ablauf dieses Tages ein, also schon unter der neuen Fassung; dann gälte die längere Frist
  (`frist_nach_fassung`, Tat vom 21. Juli 2018).
* Fällt der letzte Tag auf ein Wochenende oder einen Feiertag, bleibt es beim rechnerischen Tag: Die Strafbarkeit erlischt durch
  bloßen Zeitablauf, niemand muss an diesem Tag handeln. Gegenlesart: Verschiebung auf den nächsten Werktag.

Entscheidungen vor dem 5. Juni 2004
(andere Obergrenzen) und Taten vor dem 1. Jänner 2000 (die Tageszählung beginnt dort) bleiben `offen`.

## Nicht modelliert

* Was die Hemmungsgründe im Einzelnen sind und wann sie beginnen und enden (Abs 4), Abs 6 (Nebenbeteiligte,
  selbständiges Verfahren), das Wiederaufleben der Strafbarkeit nach einer Selbstanzeige (siehe `Selbstanzeige`),
  die Bestimmung des Erfolgs im Einzelnen (siehe `FinStrG/Tatbestand.lean`: Zeitpunkt der
  Verkürzung nach § 33 Abs 3).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 31 FinStrG, § 207 BAO, VwGH 2000/14/0001, 2007/15/0165, Ra 2025/13/0112, OGH RS0116876, RS0132862 | `frist_nach_fassung`, `strafe_kann_vor_abgabe_verjaehren`, `beginn_nie_vor_festsetzungsverjaehrung`, `abs5_nie_ueber_zehn_jahre`, `folgetat_nie_kuerzer`

namespace AustrianLawLean.FinStrG.Verjaehrung

open AustrianLawLean.AVG.Fristen (plusJahre tagNr)
open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.BAO.Verjaehrung (beginnJahr Anspruch festsetzungsrecht Festsetzung)

/-- Die Art des Finanzvergehens für die Länge der Frist (§ 31 Abs 2). -/
inductive Tatart where
  /-- Abgabenbetrug (§ 39); `ueber500k`: strafbestimmender Wertbetrag über 500 000 Euro. -/
  | abgabenbetrug (ueber500k : Bool)
  /-- Grenzüberschreitender Umsatzsteuerbetrug (§ 40). -/
  | ustBetrug
  /-- Finanzordnungswidrigkeit nach § 49. -/
  | p49
  /-- Finanzordnungswidrigkeit nach § 49a; Ende der Anzeigefrist (§ 121a Abs 4 BAO) oder Mitteilungsfrist (§ 109b Abs 6 EStG) für Abs 5 Satz 2. -/
  | p49a (anzeigefristEnde : Datum)
  /-- Finanzordnungswidrigkeit nach § 49b. -/
  | p49b
  /-- Finanzordnungswidrigkeit nach § 49c. -/
  | p49c
  /-- Finanzordnungswidrigkeit nach § 49d. -/
  | p49d
  /-- Finanzordnungswidrigkeit nach § 49e. -/
  | p49e
  /-- Finanzordnungswidrigkeit nach § 51b. -/
  | p51b
  /-- Andere Finanzordnungswidrigkeiten (etwa § 51 und § 51a). -/
  | andereFinanzordnungswidrigkeit
  /-- Übrige Finanzvergehen (Abgabenhinterziehung, grob fahrlässige Verkürzung, Schmuggel). -/
  | uebrige
  deriving DecidableEq, Repr

/-- § 31 Abs 2: Länge der Verjährungsfrist in Jahren nach der geltenden Fassung. -/
def fristJahre : Tatart → Nat
  | .abgabenbetrug true | .ustBetrug => 10
  | .p49 | .p49a _ | .p49b | .p49c | .p49d | .p49e | .p51b => 3
  | .andereFinanzordnungswidrigkeit => 1
  | .abgabenbetrug false | .uebrige => 5

/-- § 31 Abs 2 in früherer Fassung: Länge in Jahren und der erste Tag, an dem die geltende Länge galt. `none`: Keine Tat konnte unter einer kürzeren Frist verjähren. -/
def fruehereFrist : Tatart → Option (Nat × Datum)
  | .abgabenbetrug true => some (5, Geltung.Novelle.inkraft .verjaehrung2023)
  | .p49b => some (1, Geltung.Novelle.inkraft .milderung2018)
  | .abgabenbetrug false | .ustBetrug | .p49 | .p49a _ | .p49c | .p49d | .p49e | .p51b | .andereFinanzordnungswidrigkeit | .uebrige => none

/-- § 265: Ab welchem Tag es den Tatbestand gibt, soweit das nach 2000 war. -/
def tatbestandAb : Tatart → Option Datum
  | .abgabenbetrug _ => some (Geltung.Novelle.inkraft .novelle2011)
  | .ustBetrug => some (Geltung.Novelle.inkraft .umsatzsteuerbetrug2019)
  | .p49a _ => some (Geltung.Novelle.inkraft .schenkungsmeldung2008)
  | .p49b => some (Geltung.Novelle.inkraft .laenderbericht2016)
  | .p49c => some (Geltung.Novelle.inkraft .meldepflicht2020)
  | .p49d => some (Geltung.Novelle.inkraft .plattformen2020)
  | .p49e => some (Geltung.Novelle.inkraft .zahlungsdienstleister2024)
  | .p51b => some (Geltung.Novelle.inkraft .novelle2024)
  | .p49 | .andereFinanzordnungswidrigkeit | .uebrige => none

/-- Gab es den Tatbestand am Ende der Tat? -/
def tatbestandGilt (a : Tatart) (tatEnde : Datum) : Bool := match tatbestandAb a with
  | none => true
  | some d => Datum.le d tatEnde

/-- Befund: Die Fristen sind gestaffelt: ein, drei, fünf, zehn Jahre. -/
theorem fristen_gestaffelt :
    fristJahre .andereFinanzordnungswidrigkeit = 1 ∧
    [Tatart.p49, .p49a ⟨2024, 9, 30⟩, .p49b, .p49c, .p49d, .p49e, .p51b].map fristJahre = [3, 3, 3, 3, 3, 3, 3] ∧
    fristJahre .uebrige = 5 ∧ fristJahre (.abgabenbetrug false) = 5 ∧
    fristJahre (.abgabenbetrug true) = 10 ∧ fristJahre .ustBetrug = 10 := by
  decide

/-- **Satz:** Jede Änderung hat die Frist verlängert, keine verkürzt. -/
theorem frist_nur_verlaengert (a : Tatart) (n : Nat) (d : Datum) (h : fruehereFrist a = some (n, d)) : n < fristJahre a := by
  unfold fruehereFrist at h
  split at h <;> simp_all [fristJahre] <;> omega

/-- § 31 Abs 3: weitere Tat des Täters. -/
structure Folgetat where
  tag : Datum
  /-- Vorsätzliches Finanzvergehen, auf das § 25 und § 191 StPO nicht anzuwenden sind; vor 2008 nach der damaligen Fassung (siehe Kopf). -/
  sperrt : Wertung
  /-- Letzter Tag der Verjährungsfrist der weiteren Tat. -/
  ende : Datum
  deriving DecidableEq, Repr

/-- Die Tat und ihr Umfeld. -/
structure Tat where
  /-- Art (Länge der Frist). -/
  art : Tatart := .uebrige
  /-- § 31 Abs 1 Satz 2: Tag, an dem die Tätigkeit abgeschlossen ist oder das Verhalten aufhört. -/
  tatEnde : Datum
  /-- § 31 Abs 1 Satz 3: Tag des Erfolgseintritts, wenn zum Tatbestand ein Erfolg gehört und er eingetreten ist
      (bei der Abgabenhinterziehung: Bewirken der Verkürzung, § 33 Abs 3). Beim Versuch `none`. -/
  erfolgEintritt : Option Datum := none
  /-- § 31 Abs 1 Satz 4: Jahr der Entstehung des Abgabenanspruchs der Abgabe, gegen die sich die Tat richtet
      (§ 4 BAO), falls es eine gibt. -/
  anspruchEntstehungsJahr : Option Nat := none
  /-- § 31 Abs 4: Summe der nicht eingerechneten Tage (lit a bis d). -/
  hemmungTage : Nat := 0
  /-- Davon die Zeit nach Abs 4 lit c (Beschwerde an den VfGH, Revision an den VwGH). -/
  davonLitC : Nat := 0
  /-- § 31 Abs 5: Die Finanzstrafbehörde ist für die Verfolgung zuständig (nicht das Gericht). Auch wenn das Gericht nur wegen des Zusammenhangs nach § 53 Abs 3 oder 4 zuständig ist, ist hier `true` einzusetzen (OGH RS0086486, zur früheren Fassung). -/
  behoerdeZustaendig : Bool := true
  /-- § 31 Abs 3: weitere Tat, falls es eine gibt. -/
  folgetat : Option Folgetat := none
  deriving Repr

/-- § 31 Abs 1: Tag, an dem die Verjährungsfrist beginnt: Abschluss der Tat, bei Erfolg dessen Eintritt, nie
    vor dem Ablauf des Jahres der Entstehung des Abgabenanspruchs (der Verjährungsbeginn der Festsetzung,
    § 208 Abs 1 lit a BAO, über `beginnJahr`). -/
def beginn (t : Tat) : Nat :=
  let b := (t.erfolgEintritt.getD t.tatEnde).toTag
  match t.anspruchEntstehungsJahr with
  | none => b
  | some j => max b (tagNr (beginnJahr j none) 12 31)

/-- § 31 Abs 2 bis 4: Letzter Tag einer Frist von `n` Jahren ohne die Obergrenze des Abs 5: Beginn plus Jahre plus
    Hemmungstage. -/
def grundEnde (t : Tat) (n : Nat) : Nat :=
  (plusJahre (AustrianLawLean.AVG.Fristen.Datum.ofTag (beginn t)) n).toTag + t.hemmungTage

/-- § 31 Abs 5: Obergrenze bei der Finanzstrafbehörde: zehn Jahre plus Zeit nach Abs 4 lit c, ab dem Beginn der Frist,
    bei § 49a ab dem Ende der Anzeige- oder Mitteilungsfrist (Satz 2). -/
def absolutesEnde (t : Tat) : Nat :=
  let ab := match t.art with
    | .p49a e => e
    | _ => AustrianLawLean.AVG.Fristen.Datum.ofTag (beginn t)
  (plusJahre ab 10).toTag + t.davonLitC

/-- § 31 Abs 2 bis 5: Letzter Tag, bis zu dem die Tat bei einer Frist von `n` Jahren strafbar ist. `folge`: Die weitere
    Tat sperrt nach Abs 3, wenn sie in der Frist begangen ist. -/
def endeMit (t : Tat) (n : Nat) (folge : Bool) : Nat :=
  let g := match t.folgetat with
    | none => grundEnde t n
    | some f => if folge && decide (beginn t ≤ f.tag.toTag) && decide (f.tag.toTag ≤ grundEnde t n) then max (grundEnde t n) f.ende.toTag else grundEnde t n
  if t.behoerdeZustaendig then min g (absolutesEnde t) else g

/-- Verjährt am Tag `heute` bei gegebener Wirkung der weiteren Tat: nach der geltenden Frist abgelaufen, oder unter der
    früheren Fassung schon abgelaufen, solange sie galt (OGH RS0116876). Wird vor der Änderung entschieden, gilt nur die
    frühere Frist. -/
def verjaehrtMit (t : Tat) (heute : Datum) (folge : Bool) : Bool :=
  match fruehereFrist t.art with
  | none => decide (endeMit t (fristJahre t.art) folge < heute.toTag)
  | some (n, neu) =>
    if Datum.lt heute neu then decide (endeMit t n folge < heute.toTag)
    else decide (endeMit t n folge < neu.toTag) || decide (endeMit t (fristJahre t.art) folge < heute.toTag)

/-- § 31: Ist die Strafbarkeit am Tag `heute` (Tag der Entscheidung) verjährt? -/
def verjaehrt (t : Tat) (heute : Datum) : Wertung :=
  if !Geltung.seit .novelle2004 heute || Datum.lt (t.erfolgEintritt.getD t.tatEnde) ⟨2000, 1, 1⟩ || !tatbestandGilt t.art t.tatEnde then .offen else
  let mit := verjaehrtMit t heute true
  let ohne := verjaehrtMit t heute false
  match t.folgetat with
  | none => Wertung.ofBool ohne
  | some f => match f.sperrt with
    | .ja => Wertung.ofBool mit
    | .nein => Wertung.ofBool ohne
    | .offen => if mit = ohne then Wertung.ofBool ohne else .offen

/-- Befund (§ 31 Abs 1 Satz 4): Die Strafverjährung beginnt nie vor dem Ablauf des Entstehungsjahres der
    Abgabe (dem Beginn der Verjährung der Festsetzung nach § 208 Abs 1 lit a BAO). -/
theorem beginn_nie_vor_festsetzungsverjaehrung (t : Tat) (j : Nat) (h : t.anspruchEntstehungsJahr = some j) :
    tagNr j 12 31 ≤ beginn t := by
  simp only [beginn, h, beginnJahr]
  exact Nat.le_max_right _ _

/-- Befund: Der Beginn liegt nie vor dem Ende der Tat. -/
theorem beginn_nie_vor_tatende (t : Tat) (h : t.erfolgEintritt = none) :
    t.tatEnde.toTag ≤ beginn t := by
  unfold beginn
  split
  · simp [h]
  · simp only [h, Option.getD_none]
    exact Nat.le_max_left _ _

/-- Hilfssatz: Der Beginn hängt nicht von der Hemmung ab. -/
theorem beginn_hemmung (t : Tat) (k : Nat) : beginn { t with hemmungTage := k } = beginn t := rfl

/-- Hilfssatz: Der Beginn hängt nicht von der Folgetat ab. -/
theorem beginn_folgetat (t : Tat) (f : Option Folgetat) : beginn { t with folgetat := f } = beginn t := rfl

/-- Befund: Mehr Hemmung verkürzt die Strafbarkeit nie (ceteris paribus), auch nicht mit der Obergrenze des Abs 5. -/
theorem hemmung_monoton (t : Tat) (n k : Nat) (h : t.folgetat = none) (b : Bool) : endeMit t n b ≤ endeMit { t with hemmungTage := t.hemmungTage + k } n b := by
  have e : ∀ u : Tat, u.folgetat = none →
      endeMit u n b = if u.behoerdeZustaendig then min (grundEnde u n) (absolutesEnde u) else grundEnde u n := by
    intro u hu
    simp [endeMit, hu]
  have g : grundEnde { t with hemmungTage := t.hemmungTage + k } n = grundEnde t n + k := (Nat.add_assoc _ _ _).symm
  have a : absolutesEnde { t with hemmungTage := t.hemmungTage + k } = absolutesEnde t := rfl
  rw [e t h, e { t with hemmungTage := t.hemmungTage + k } h, g, a]
  show (if t.behoerdeZustaendig then _ else _) ≤ (if t.behoerdeZustaendig then _ else _)
  split <;> omega

/-- Befund (§ 31 Abs 5): Bei der Finanzstrafbehörde liegt das Ende nie über der Obergrenze, auch mit Folgetat. -/
theorem abs5_nie_ueber_zehn_jahre (t : Tat) (n : Nat) (b : Bool) (h : t.behoerdeZustaendig = true) : endeMit t n b ≤ absolutesEnde t := by
  simp only [endeMit, h, ite_true]
  exact Nat.min_le_right _ _

/-- Befund: Beim Gericht gibt es keine solche Obergrenze: Eine Hemmung von elf Jahren verschiebt das Ende
    über zehn Jahre hinaus (Beispiel: Tat 30. Juni 2010, Hemmung 4 000 Tage). -/
theorem gericht_keine_obergrenze :
    let t : Tat := { tatEnde := ⟨2010, 6, 30⟩, hemmungTage := 4000, behoerdeZustaendig := false }
    let b : Tat := { t with behoerdeZustaendig := true }
    endeMit t 5 false = grundEnde t 5 ∧ absolutesEnde t < endeMit t 5 false ∧ endeMit b 5 false = absolutesEnde b := by
  decide +kernel

/-- Befund (§ 31 Abs 3): Eine sperrende Folgetat macht das Ende nie früher als ohne ihre Wirkung. -/
theorem folgetat_nie_kuerzer (t : Tat) (n : Nat) : endeMit t n false ≤ endeMit t n true := by
  simp only [endeMit]
  repeat' split
  all_goals simp_all
  all_goals omega

/-- § 31 Abs 3: Hinterziehung mit Ende der Frist am 30. Juni 2025, weitere Tat am letzten Tag der Frist: Sie sperrt, wenn sie ein
    vorsätzliches Finanzvergehen ist; einen Tag später oder vor der ersten Tat begangen, sperrt sie nicht. Offen bleibt nur, was davon abhängt. Bei der
    Behörde endet auch die verlängerte Frist nach zehn Jahren, beim Gericht nicht. -/
theorem folgetat_faelle :
    let t (tag : Datum) (w : Wertung) : Tat := { tatEnde := ⟨2020, 6, 30⟩, folgetat := some ⟨tag, w, ⟨2031, 3, 1⟩⟩ }
    verjaehrt (t ⟨2025, 6, 30⟩ .ja) ⟨2026, 12, 5⟩ = .nein ∧ verjaehrt (t ⟨2025, 7, 1⟩ .ja) ⟨2026, 12, 5⟩ = .ja ∧ verjaehrt (t ⟨2020, 6, 29⟩ .ja) ⟨2026, 12, 5⟩ = .ja ∧
    verjaehrt (t ⟨2025, 6, 30⟩ .nein) ⟨2026, 12, 5⟩ = .ja ∧ verjaehrt (t ⟨2025, 6, 30⟩ .offen) ⟨2026, 12, 5⟩ = .offen ∧ verjaehrt (t ⟨2025, 6, 30⟩ .offen) ⟨2025, 6, 30⟩ = .nein ∧
    verjaehrt (t ⟨2025, 6, 30⟩ .ja) ⟨2030, 6, 30⟩ = .nein ∧ verjaehrt (t ⟨2025, 6, 30⟩ .ja) ⟨2030, 7, 1⟩ = .ja ∧
    verjaehrt { t ⟨2025, 6, 30⟩ .ja with behoerdeZustaendig := false } ⟨2031, 3, 1⟩ = .nein ∧ verjaehrt { t ⟨2025, 6, 30⟩ .ja with behoerdeZustaendig := false } ⟨2031, 3, 2⟩ = .ja := by
  decide +kernel

/-- **Befund (OGH RS0116876):** Schwerer Abgabenbetrug: Lief die alte Frist von fünf Jahren vor dem 22. Juli 2023 ab, bleibt es dabei; sonst gelten
    zehn Jahre. Dasselbe für § 49b mit einem Jahr und drei Jahren. Wird vor der Änderung entschieden, zählt die alte Frist. -/
theorem frist_nach_fassung :
    let b (d : Datum) : Tat := { art := .abgabenbetrug true, tatEnde := d, behoerdeZustaendig := false }
    let o (d : Datum) : Tat := { art := .p49b, tatEnde := d }
    verjaehrt (b ⟨2018, 6, 30⟩) ⟨2026, 12, 5⟩ = .ja ∧ verjaehrt (b ⟨2018, 7, 21⟩) ⟨2026, 12, 5⟩ = .ja ∧ verjaehrt (b ⟨2018, 7, 22⟩) ⟨2026, 12, 5⟩ = .nein ∧
    verjaehrt (b ⟨2018, 7, 30⟩) ⟨2028, 7, 30⟩ = .nein ∧ verjaehrt (b ⟨2018, 7, 30⟩) ⟨2028, 7, 31⟩ = .ja ∧
    verjaehrt (b ⟨2018, 6, 30⟩) ⟨2023, 6, 30⟩ = .nein ∧ verjaehrt (b ⟨2018, 6, 30⟩) ⟨2023, 7, 1⟩ = .ja ∧
    verjaehrt (o ⟨2017, 8, 14⟩) ⟨2019, 1, 1⟩ = .ja ∧ verjaehrt (o ⟨2017, 8, 15⟩) ⟨2019, 1, 1⟩ = .nein ∧ verjaehrt (o ⟨2017, 8, 15⟩) ⟨2020, 8, 16⟩ = .ja := by
  decide +kernel

/-- Jeder Tatbestand am ersten Tag und am Tag davor: Eine frühere Tat beurteilt das Modell nicht (`offen`). Drei Jahre bei § 49, zehn beim Umsatzsteuerbetrug, am letzten Tag und danach. -/
theorem tatbestand_grenztage :
    let o (a : Tatart) (d h : Datum) := verjaehrt { art := a, tatEnde := d, behoerdeZustaendig := false } h
    o (.p49a ⟨2008, 10, 31⟩) ⟨2008, 7, 31⟩ ⟨2008, 9, 1⟩ = .offen ∧ o (.p49a ⟨2008, 10, 31⟩) ⟨2008, 8, 1⟩ ⟨2008, 9, 1⟩ = .nein ∧ o .p49b ⟨2016, 8, 1⟩ ⟨2016, 9, 1⟩ = .offen ∧ o .p49b ⟨2016, 8, 2⟩ ⟨2016, 9, 1⟩ = .nein ∧
    o .p49c ⟨2020, 6, 30⟩ ⟨2020, 9, 1⟩ = .offen ∧ o .p49c ⟨2020, 7, 1⟩ ⟨2020, 9, 1⟩ = .nein ∧ o .p49d ⟨2019, 12, 31⟩ ⟨2020, 9, 1⟩ = .offen ∧ o .p49d ⟨2020, 1, 1⟩ ⟨2020, 9, 1⟩ = .nein ∧
    o .p49e ⟨2023, 12, 31⟩ ⟨2024, 9, 1⟩ = .offen ∧ o .p49e ⟨2024, 1, 1⟩ ⟨2024, 9, 1⟩ = .nein ∧ o .p51b ⟨2024, 7, 19⟩ ⟨2024, 9, 1⟩ = .offen ∧ o .p51b ⟨2024, 7, 20⟩ ⟨2024, 9, 1⟩ = .nein ∧
    o (.abgabenbetrug false) ⟨2010, 12, 31⟩ ⟨2012, 1, 1⟩ = .offen ∧ o (.abgabenbetrug false) ⟨2011, 1, 1⟩ ⟨2012, 1, 1⟩ = .nein ∧ o .ustBetrug ⟨2019, 7, 22⟩ ⟨2026, 1, 1⟩ = .offen ∧
    o .ustBetrug ⟨2019, 7, 23⟩ ⟨2029, 7, 23⟩ = .nein ∧ o .ustBetrug ⟨2019, 7, 23⟩ ⟨2029, 7, 24⟩ = .ja ∧ o .p49 ⟨2021, 5, 3⟩ ⟨2024, 5, 3⟩ = .nein ∧ o .p49 ⟨2021, 5, 3⟩ ⟨2024, 5, 4⟩ = .ja := by
  decide +kernel

/-- § 31 Abs 5 Satz 2: Bei § 49a zählen die zehn Jahre ab dem Ende der Anzeigefrist (30. September 2015), nicht ab der Tat; mit langer Hemmung endet die Strafbarkeit am 30. September 2025. -/
theorem obergrenze_p49a :
    let t : Tat := { art := .p49a ⟨2015, 9, 30⟩, tatEnde := ⟨2015, 12, 31⟩, hemmungTage := 4000 }
    verjaehrt t ⟨2025, 9, 30⟩ = .nein ∧ verjaehrt t ⟨2025, 10, 1⟩ = .ja ∧ verjaehrt { t with davonLitC := 31 } ⟨2025, 10, 31⟩ = .nein ∧ verjaehrt { t with davonLitC := 31 } ⟨2025, 11, 1⟩ = .ja := by
  decide +kernel

/-- Entscheidungen vor dem 5. Juni 2004 und Taten vor 2000 beurteilt das Modell nicht. -/
theorem alte_faelle_offen :
    verjaehrt { tatEnde := ⟨2000, 1, 1⟩, art := .andereFinanzordnungswidrigkeit } ⟨2004, 6, 4⟩ = .offen ∧ verjaehrt { tatEnde := ⟨2000, 1, 1⟩, art := .andereFinanzordnungswidrigkeit } ⟨2004, 6, 5⟩ = .ja ∧
    verjaehrt { tatEnde := ⟨1999, 12, 31⟩ } ⟨2010, 1, 1⟩ = .offen ∧ verjaehrt { tatEnde := ⟨1999, 12, 31⟩, erfolgEintritt := some ⟨2000, 1, 1⟩ } ⟨2010, 1, 1⟩ = .ja := by
  decide +kernel

/-- Befund: Strafe und Abgabe verjähren getrennt: Abgabenhinterziehung mit Erfolg am 30. Juni 2019,
    Entstehung am 31. Dezember 2018. Am 5. Dezember 2026 ist die Strafbarkeit verjährt (fünf Jahre ab
    30. Juni 2019, Ende 30. Juni 2024), das Recht auf Festsetzung der hinterzogenen Abgabe besteht aber noch
    (zehn Jahre); mit einem Jahr Hemmung ist die Strafbarkeit noch bis 30. Juni 2025 nicht verjährt, am
    5. Dezember 2026 aber auch verjährt. -/
theorem strafe_kann_vor_abgabe_verjaehren :
    let t : Tat := { tatEnde := ⟨2019, 6, 30⟩, erfolgEintritt := some ⟨2019, 6, 30⟩,
                     anspruchEntstehungsJahr := some 2018 }
    let a : Anspruch := { entstehung := ⟨2018, 12, 31⟩, hinterzogen := true }
    verjaehrt t ⟨2026, 12, 5⟩ = .ja ∧
    festsetzungsrecht a (tagNr 2026 12 5) = Festsetzung.moeglich ∧
    verjaehrt { t with hemmungTage := 365 } ⟨2025, 6, 30⟩ = .nein ∧
    verjaehrt { t with hemmungTage := 365 } ⟨2026, 12, 5⟩ = .ja ∧
    verjaehrt { t with art := .abgabenbetrug true } ⟨2026, 12, 5⟩ = .nein := by
  decide +kernel

/-- Nicht-Leerheit: Beispiele für jede Fristlänge und für den Beginn mit und ohne Erfolg. Eine Hinterziehung
    mit Tatende am 15. März 2021 und Erfolg am 1. Februar 2022 beginnt am 1. Februar 2022 (nicht am 15. März
    2021); eine versuchte (ohne Erfolg) am 15. März 2021; ein Entstehungsjahr 2023 verschiebt den Beginn auf
    den 31. Dezember 2023. -/
theorem beispiele_beginn :
    beginn { tatEnde := ⟨2021, 3, 15⟩, erfolgEintritt := some ⟨2022, 2, 1⟩ } = tagNr 2022 2 1 ∧
    beginn { tatEnde := ⟨2021, 3, 15⟩ } = tagNr 2021 3 15 ∧
    beginn { tatEnde := ⟨2021, 3, 15⟩, anspruchEntstehungsJahr := some 2023 } = tagNr 2023 12 31 := by
  decide

/-- § 31 Abs 3 am Rand: Eine weitere Tat am Tag, an dem die Frist beginnt, sperrt. Eine weitere Tat, die schon unter der alten Frist gesperrt hat, hält die Tat auch über die Verlängerung vom 22. Juli 2023 hinweg offen. -/
theorem folgetat_und_neue_frist :
    let f (e : Datum) (n : Datum) : Tat := { tatEnde := e, behoerdeZustaendig := false, folgetat := some ⟨n, .ja, ⟨2030, 1, 1⟩⟩ }
    let b : Tat := { f ⟨2018, 6, 30⟩ ⟨2020, 1, 1⟩ with art := .abgabenbetrug true }
    verjaehrt (f ⟨2020, 6, 30⟩ ⟨2020, 6, 30⟩) ⟨2026, 12, 5⟩ = .nein ∧ verjaehrt b ⟨2023, 7, 1⟩ = .nein ∧ verjaehrt b ⟨2026, 12, 5⟩ = .nein ∧ verjaehrt b ⟨2029, 1, 1⟩ = .nein ∧ verjaehrt b ⟨2030, 1, 2⟩ = .ja := by
  decide +kernel

end AustrianLawLean.FinStrG.Verjaehrung
