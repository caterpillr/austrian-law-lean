import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.EStG.Tarif
import AustrianLawLean.EStG.Abzugsteuer

/-!
# Veranlagung beschränkt Steuerpflichtiger: wann, wie und mit welchem Tarif (§ 102 EStG 1988)

Fassung: RIS, geltende Fassung vom 15. Dezember 2026, CC BY 4.0, EStG 1988 (Gesetzesnummer `10004570`): § 102 (`NOR40274903`); die Fußnote nennt den Wert für 2027 (Verordnung BGBl. II Nr. 260/2026).

Ergänzt `EStG.Abzugsteuer` (Abzugsteuer §§ 98 bis 101 und die Frage der Veranlagung nach Abs 1 Z 2 lit a und Z 3, `Abzugsteuer.veranlagung`, `Abzugsteuer.antragBis`). Dieses Modul bildet
die ganze Vorschrift ab: die Fälle der Veranlagung (Abs 1 Z 1 bis 4 samt der Schwellen der Z 2 lit b), die Besonderheiten bei der Veranlagung (Abs 2: Ausgaben, Sonderausgaben, Verlustabzug, ausgeschlossene
Vorschriften) und den Tarif (Abs 3: Hinzurechnung eines Betrages zum Einkommen). Die Fälle, die `Abzugsteuer.veranlagung` schon kennt, werden dort nicht neu entschieden; ein Satz
(`veranlagung_wie_abzugsteuer`) zeigt, dass die beiden Modelle übereinstimmen.

Zitate:
* **§ 102 EStG 1988:**
  * § 102 Abs 1 Satz 1: „Zur Einkommensteuer sind zu veranlagen:“
  * § 102 Abs 1 Z 1: „Einkünfte eines beschränkt Steuerpflichtigen, von denen kein Steuerabzug vom Arbeitslohn, vom Kapitalertrag oder nach den §§ 99 bis 101 vorzunehmen ist.“
  * § 102 Abs 1 Z 2 lit a Satz 1: „Steuerabzugspflichtige Einkünfte eines beschränkt Steuerpflichtigen, die“
  * § 102 Abs 1 Z 2 lit a Strich 1: „zu den Betriebseinnahmen eines inländischen Betriebes,“
  * § 102 Abs 1 Z 2 lit a Strich 2: „zu den Einkünften aus der Beteiligung an einem Unternehmen als stiller Gesellschafter oder“
  * § 102 Abs 1 Z 2 lit a Strich 3: „zu den Gewinnanteilen gemäß § 99 Abs. 1 Z 2“
  * § 102 Abs 1 Z 2 lit a Schlussteil: „gehören.“
  * § 102 Abs 1 Z 2 lit b Satz 1: „Lohnsteuerpflichtige Einkünfte gemäß § 70 Abs. 2 Z 1, wenn“
  * § 102 Abs 1 Z 2 lit b Strich 1: „andere veranlagungspflichtige Einkünfte bezogen wurden, deren Gesamtbetrag 730 Euro übersteigt,“
  * § 102 Abs 1 Z 2 lit b Strich 2: „im Kalenderjahr zumindest zeitweise gleichzeitig zwei oder mehrere lohnsteuerpflichtige Einkünfte, die beim Lohnsteuerabzug gesondert versteuert wurden, bezogen worden sind,“
  * § 102 Abs 1 Z 2 lit b Strich 3: „beim Lohnsteuerabzug der Alleinverdienerabsetzbetrag, der Alleinerzieherabsetzbetrag oder der Familienbonus Plus berücksichtigt wurden.“
  * § 102 Abs 1 Z 2 lit b Schlussteil: „§ 39 Abs. 5 ist dabei sinngemäß anzuwenden.“
  * § 102 Abs 1 Z 3 Satz 1: „Nicht unter Z 2 lit. b fallende lohnsteuerpflichtige Einkünfte oder Einkünfte, von denen eine Abzugsteuer nach § 99 Abs. 1 Z 1, 3, 4, 5, oder 6 zu erheben ist, über Antrag des beschränkt Steuerpflichtigen Dabei dürfen in den Fällen des § 70 Abs. 2 Z 2 Werbungskosten sowie in den Fällen des § 99 Abs. 1 Z 1 Betriebsausgaben nicht abgezogen werden, wenn sie ohne Beibringung eines inländischen Besteuerungsnachweises an Personen geleistet wurden, die hiemit der beschränkten Steuerpflicht unterliegen und die nicht in einem Mitgliedstaat der Europäischen Union oder des Europäischen Wirtschaftsraumes gegenüber der Republik Österreich ansässig sind.“
  * § 102 Abs 1 Z 3 Satz 2: „Der Antrag kann innerhalb von fünf Jahren ab dem Ende des Veranlagungszeitraumes gestellt werden.“
  * § 102 Abs 1 Z 4: „Einkünfte aus privaten Grundstücksveräußerungen im Sinne des § 30, für die keine Immobilienertragsteuer gemäß § 30c Abs. 2 entrichtet wurde, oder wenn keine Abgeltung gemäß § 30b Abs. 2 gegeben ist.“
  * § 102 Abs 1 Schlussteil Satz 1: „Erfolgt eine Veranlagung nach den Z 1 bis 4, bleiben jene Einkünfte aus nichtselbständiger Arbeit bei der Veranlagung außer Ansatz, von denen Lohnsteuer gemäß § 70 Abs. 2 Z 2 einzubehalten war, sofern nicht ein Antrag auf Veranlagung dieser Einkünfte nach Z 3 gestellt worden ist.“
  * § 102 Abs 1 Schlussteil Satz 2: „Bei der Veranlagung der steuerabzugspflichtigen Einkünfte nach Z 2 und 3 sind die durch Steuerabzug einbehaltenen Beträge anzurechnen.“
  * § 102 Abs 2 Satz 1: „Bei der Veranlagung beschränkt Steuerpflichtiger gilt folgendes:“
  * § 102 Abs 2 Z 1: „Betriebsausgaben (§ 4 Abs. 4) oder Werbungskosten (§ 16) dürfen nur insoweit berücksichtigt werden, als sie mit diesen Einkünften in wirtschaftlichem Zusammenhang stehen.“
  * § 102 Abs 2 Z 2 Satz 1: „Sonderausgaben (§ 18) sind abzugsfähig, wenn sie sich auf das Inland beziehen.“
  * § 102 Abs 2 Z 2 Satz 2: „Der Verlustabzug (§ 18 Abs. 6) steht nur für Verluste zu, die in inländischen Betriebsstätten entstanden sind, die der Erzielung von Einkünften im Sinne von § 2 Abs. 3 Z 1 bis 3 dienen, oder für Verluste, die aus unbeweglichem Vermögen im Sinne des ersten Satzes des § 98 Abs. 1 Z 3 stammen.“
  * § 102 Abs 2 Z 2 Satz 3: „Er kann nur insoweit berücksichtigt werden, als er die nicht der beschränkten Steuerpflicht unterliegenden Einkünfte überstiegen hat.“
  * § 102 Abs 2 Z 3: „Die §§ 34, 35, 38, 41 und 105 sind nicht anwendbar.“
  * § 102 Abs 3 Satz 1: „Die Einkommensteuer ist bei beschränkt Steuerpflichtigen gemäß § 33 Abs. 1 mit der Maßgabe zu berechnen, dass dem Einkommen ein Betrag von 11 077 Euro … hinzuzurechnen ist.“
  * § 102 Abs 3 Satz 2: „Beim Steuerabzug vom Arbeitslohn angesetzte Absetzbeträge sind zu berücksichtigen, soweit deren Berücksichtigung nicht nach § 70 Abs. 2 Z 1 ausgeschlossen ist.“
  * § 102 Abs 3 Satz 3: „(___________________ Anm. 1: gemäß BGBl. II Nr. 260/2026 für 2027: 11 329 Euro)“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 15. Dezember 2026, Justiz, mit Text, erste 10 Treffer: § 102 (0 Treffer; 0 Treffer heißt nur: unter der Norm „EStG 1988 §102“ ist im RIS (Justiz) nichts verzeichnet). Nicht abgefragt: VwGH und VfGH.
Für die Anrechnung der Abzugsteuer (Abs 1 Schlussteil Satz 2) steht der Rechtssatz VwGH Ra 2020/13/0089 (RS L06, `ECLI:AT:VWGH:2021:RA2020130089.L06`) im Modul `EStG.Abzugsteuer`; er wird hier nicht noch einmal ausgewertet.

## Spannungen

Keine belegte Spannung zwischen Wortlaut und Rechtsprechung (keine Rechtsprechung zu § 102 gelesen).

**Wortlautfragen:**
* Abs 1 Z 2 lit b nennt drei Fälle (Strich 1 bis 3) ohne Bindewort. Das Modell rechnet beide Lesarten („oder“: jeder Fall genügt; „und“: alle drei zugleich) und gibt nur dann `ja` oder `nein`, wenn beide übereinstimmen, sonst `offen` (`lohnVeranlagungspflicht`, Veranlagungsart `lesartOffen`).
  Der Satz `pflicht_oder_ist_weiter_als_und` zeigt, dass die Lesart „und“ die Pflicht auf eine Teilmenge einschränkt. Ein Beleg für eine der beiden Lesarten wurde nicht gelesen.
* Abs 1 Z 3 Satz 1 hat einen Satzbruch („über Antrag des beschränkt Steuerpflichtigen Dabei dürfen …“). Das Modell liest den Teil nach „Dabei“ als eigenen Satz (Ausschluss des Ausgabenabzugs, `ausgabenAbziehbar`).
* Abs 1 Z 4: „für die keine Immobilienertragsteuer gemäß § 30c Abs. 2 entrichtet wurde, oder wenn keine Abgeltung gemäß § 30b Abs. 2 gegeben ist“: Das Modell liest „oder“ als Alternative (eine genügt).
  Sind beide Voraussetzungen nicht erfüllt, sagt Z 4 nichts (`Veranlagungsart.nichtGeregelt`).
* Abs 2 Z 2 Satz 3: „Er kann nur insoweit berücksichtigt werden, als er die nicht der beschränkten Steuerpflicht unterliegenden Einkünfte überstiegen hat.“ Das Modell liest: Berücksichtigt wird der Teil des Verlustes, der diese Einkünfte übersteigt (`beruecksichtigungsfaehigerVerlust`).
* Abs 3 nennt 11 077 Euro ohne Jahr; die Fußnote nennt 11 329 Euro für 2027. Das Modell ordnet 11 077 Euro dem Jahr 2026 zu (die am 15. Dezember 2026 geltende Fassung) und lässt andere Jahre offen.

## Befunde

* **Die Veranlagung beschränkt Steuerpflichtiger folgt `Abzugsteuer.veranlagung` (`veranlagung_wie_abzugsteuer`):** Gewinnanteile, stille Beteiligung und Betriebseinnahmen eines inländischen Betriebes: Pflicht; die übrigen Tatbestände nur auf Antrag.
* **Abs 3 verschiebt den Tarif, nicht die Steuer (`steuer_beschraenkt_2026`):** Wer 2026 beschränkt steuerpflichtig ist, zahlt auf ein Einkommen von 4 999,50 Euro dieselbe Steuer wie ein unbeschränkt Steuerpflichtiger auf 16 076,50 Euro (also
  508 Euro nach Rundung); der Hinzurechnungsbetrag nimmt dem Eingangsbereich des Tarifs die Wirkung (`steuer_beschraenkt_nie_weniger`).
* **Der Antrag nach Z 3 ist bis zum Ende des fünften Jahres nach dem Veranlagungszeitraum möglich (`antragsfrist_wie_abzugsteuer`).**

**Annahmen:**
* Beträge in Cent. Die Zuordnung der Einkünfte zu einem Fall (`Einkunftsfall`) ist Eingabe. Der Tarif ist `Tarif.tarif2026` und `Tarif.tarif2027`; andere Jahre gibt das Modell nicht her (`none`).
* Die Frist des Antrags rechnet mit dem Kalenderjahr wie `Abzugsteuer.antragBis`.

## Mutationstest

`tools/mutiere.py`, Stand 15. Dezember 2026 (nach der Korrekturrunde): 120 Mutanten, 112 gültig, 107 getötet, 5 überlebt (8 ungültig). Sätze ohne brechenden Mutanten und Definitionen ohne Killer: keine. Die fünf Überlebenden sind äquivalente Mutanten: Vertauschte Argumente bei den symmetrischen Verknüpfungen `||` und `&&` (`lohnVeranlagungspflicht` Zeilen 144 und 145, `veranlagungsart` bei `lohnsteuerZ1` und `grundstueck`: die beiden Bool-Umstände stehen jeweils nur in `||`/`&&`), sowie `Wertung.ofBool (… Oder …)` gegen `… Und …` im Zweig, der nur betreten wird, wenn beide Lesarten gleich sind (also gleiche Werte).

## Nicht modelliert

* @nicht-modelliert p102/abs1/z2/litb/s1: Verweis: § 39 Abs 5 ist sinngemäß anzuwenden (Veranlagung nach Lohnsteuerabzug); § 39 gehört nicht zu diesem Paket

**Ab 1. Jänner 2027** (`NOR40282690`, § 124b Z 505): § 102 Abs 3 nennt 11 329 Euro selbst (wie im Modell für 2027).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 102 EStG 1988 | `veranlagung_wie_abzugsteuer`, `veranlagungsart_beispiele`, `ausgaben_ausschluss_genau`

namespace AustrianLawLean.EStG.VeranlagungBeschraenkt

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.EStG

/-! ## Abs 1: Fälle der Veranlagung -/

/-- Wie die Einkünfte nach § 102 Abs 1 behandelt werden. -/
inductive Veranlagungsart where
  /-- Zwingend zu veranlagen. -/
  | pflicht
  /-- Nur auf Antrag zu veranlagen (sonst bleibt es beim Steuerabzug). -/
  | aufAntrag
  /-- Von Abs 1 nicht erfasst; die Vorschrift sagt dazu nichts. -/
  | nichtGeregelt
  /-- Ob zu veranlagen ist, hängt von der Lesart der drei Striche in Z 2 lit b ab (nicht alle, aber mindestens einer liegt vor). -/
  | lesartOffen
  deriving DecidableEq, Repr

/-- Die Einkünfte eines beschränkt Steuerpflichtigen, nach den Fällen des Abs 1 eingeteilt. -/
inductive Einkunftsfall where
  /-- Z 1: Einkünfte, von denen kein Steuerabzug vom Arbeitslohn, vom Kapitalertrag oder nach den §§ 99 bis 101 vorzunehmen ist. -/
  | ohneSteuerabzug
  /-- Z 2 lit a Strich 1: steuerabzugspflichtige Einkünfte, die zu den Betriebseinnahmen eines inländischen Betriebes gehören. -/
  | betriebseinnahmeInlandsbetrieb
  /-- Z 2 lit a Strich 2: Einkünfte aus der Beteiligung als stiller Gesellschafter. -/
  | stilleBeteiligung
  /-- Z 2 lit a Strich 3: Gewinnanteile nach § 99 Abs 1 Z 2. -/
  | gewinnanteile
  /-- Z 2 lit b: lohnsteuerpflichtige Einkünfte nach § 70 Abs 2 Z 1, mit den Umständen der Striche 1 bis 3. -/
  | lohnsteuerZ1 (andereEinkuenfte : Nat) (gleichzeitigeBezuege absetzbetraegeBeruecksichtigt : Bool)
  /-- Z 3: lohnsteuerpflichtige Einkünfte außerhalb der Z 2 lit b (etwa nach § 70 Abs 2 Z 2). -/
  | lohnsteuerSonst
  /-- Z 3: Einkünfte mit Abzugsteuer nach § 99 Abs 1 Z 1, 3, 4, 5 oder 6. -/
  | abzugsteuerZ1Bis6
  /-- Z 4: Einkünfte aus privaten Grundstücksveräußerungen (§ 30), mit den beiden Umständen der Z 4. -/
  | grundstueck (immoEStEntrichtet abgeltungNach30b : Bool)
  deriving DecidableEq, Repr

/-- § 102 Abs 1 Z 2 lit b Strich 1: andere veranlagungspflichtige Einkünfte, deren Gesamtbetrag 730 Euro übersteigt (in Cent: mehr als 73 000). -/
def schwelleAndereEinkuenfte : Nat := 73000

/-- § 102 Abs 1 Z 2 lit b: Veranlagung lohnsteuerpflichtiger Einkünfte nach § 70 Abs 2 Z 1, wenn andere veranlagungspflichtige Einkünfte von mehr als 730 Euro bezogen wurden (Strich 1), oder zumindest zeitweise gleichzeitig zwei oder
    mehrere lohnsteuerpflichtige Einkünfte, die beim Lohnsteuerabzug gesondert versteuert wurden, bezogen wurden (Strich 2), oder beim Lohnsteuerabzug der Alleinverdiener-, der Alleinerzieherabsetzbetrag oder der Familienbonus Plus
    berücksichtigt wurde (Strich 3). Lesart „oder“: jeder Fall genügt (siehe Wortlautfragen); `lohnVeranlagungspflicht` bildet beide Lesarten ab.
    -/
def lohnVeranlagungspflichtOder (andereEinkuenfte : Nat) (gleichzeitigeBezuege absetzbetraegeBeruecksichtigt : Bool) : Bool :=
  schwelleAndereEinkuenfte < andereEinkuenfte || gleichzeitigeBezuege || absetzbetraegeBeruecksichtigt

/-- Die Lesart „und“ (alle drei Umstände zugleich). -/
def lohnVeranlagungspflichtUnd (andereEinkuenfte : Nat) (gleichzeitigeBezuege absetzbetraegeBeruecksichtigt : Bool) : Bool :=
  schwelleAndereEinkuenfte < andereEinkuenfte && gleichzeitigeBezuege && absetzbetraegeBeruecksichtigt

/-- § 102 Abs 1 Z 2 lit b: Ob lohnsteuerpflichtige Einkünfte nach § 70 Abs 2 Z 1 zu veranlagen sind. Die drei Striche stehen ohne Bindewort; `ja`, wenn die Lesarten „oder“ und „und“ übereinstimmen und die Pflicht bejahen (alle drei Umstände), `nein`, wenn sie übereinstimmen und sie verneinen (kein Umstand),
    sonst `offen` (ein oder zwei Umstände: nach „oder“ Pflicht, nach „und“ nicht). Der Schlussteil (§ 39 Abs 5 sinngemäß) ist nicht modelliert.
    @key p102/abs1/z2/litb/satz1
    @key p102/abs1/z2/litb/strich1
    @key p102/abs1/z2/litb/strich2
    @key p102/abs1/z2/litb/strich3 -/
def lohnVeranlagungspflicht (andereEinkuenfte : Nat) (gleichzeitigeBezuege absetzbetraegeBeruecksichtigt : Bool) : Wertung :=
  if lohnVeranlagungspflichtOder andereEinkuenfte gleichzeitigeBezuege absetzbetraegeBeruecksichtigt =
      lohnVeranlagungspflichtUnd andereEinkuenfte gleichzeitigeBezuege absetzbetraegeBeruecksichtigt
  then Wertung.ofBool (lohnVeranlagungspflichtOder andereEinkuenfte gleichzeitigeBezuege absetzbetraegeBeruecksichtigt) else .offen

/-- **Satz (Lesarten ehrlich abgebildet):** Alle drei Umstände: Pflicht; kein Umstand: keine Pflicht; ein oder zwei Umstände (auch nur die überschrittene 730-Euro-Grenze): offen. -/
theorem lohn_pflicht_lesarten :
    lohnVeranlagungspflicht 73001 true true = .ja ∧ lohnVeranlagungspflicht 0 false false = .nein ∧ lohnVeranlagungspflicht 73000 false false = .nein ∧
    lohnVeranlagungspflicht 73001 false false = .offen ∧ lohnVeranlagungspflicht 0 true false = .offen ∧ lohnVeranlagungspflicht 0 false true = .offen ∧
    lohnVeranlagungspflicht 73001 true false = .offen ∧ lohnVeranlagungspflicht 73000 true true = .offen := by decide

/-- **Satz (Grenze 730 Euro und die Lesarten):** Genau 730 Euro andere Einkünfte lösen die Pflicht nicht aus, 730,01 Euro schon; jeder der beiden anderen Umstände genügt allein;
    die Lesart „und“ ist enger als die Lesart „oder“. -/
theorem pflicht_oder_ist_weiter_als_und (a : Nat) (g b : Bool) :
    (lohnVeranlagungspflichtUnd a g b = true → lohnVeranlagungspflichtOder a g b = true) ∧
    lohnVeranlagungspflichtOder 73000 false false = false ∧ lohnVeranlagungspflichtOder 73001 false false = true ∧
    lohnVeranlagungspflichtOder 0 true false = true ∧ lohnVeranlagungspflichtOder 0 false true = true ∧
    lohnVeranlagungspflichtUnd 73001 true false = false := by
  refine ⟨?_, by decide, by decide, by decide, by decide, by decide⟩
  unfold lohnVeranlagungspflichtUnd lohnVeranlagungspflichtOder
  cases g <;> cases b <;> simp

/-- § 102 Abs 1 Z 4: Einkünfte aus privaten Grundstücksveräußerungen sind zu veranlagen, wenn keine Immobilienertragsteuer nach § 30c Abs 2 entrichtet wurde oder keine Abgeltung nach § 30b Abs 2 gegeben ist.
    @key p102/abs1/z4 -/
def grundstueckZuVeranlagen (immoEStEntrichtet abgeltungNach30b : Bool) : Bool := !immoEStEntrichtet || !abgeltungNach30b

/-- Die Veranlagungsart der Einkünfte nach den Fällen des Abs 1. Z 1, Z 2 lit a und lit b (bei Vorliegen der Umstände) sind zu veranlagen; die übrigen lohnsteuer- und abzugsteuerpflichtigen Einkünfte (Z 3) auf Antrag;
    private Grundstücksveräußerungen nach Z 4 zu veranlagen, wenn eine der beiden Voraussetzungen vorliegt, sonst ist nichts geregelt.
    @key p102/abs1/satz1
    @key p102/abs1/z1
    @key p102/abs1/z2/lita/satz1
    @key p102/abs1/z2/lita/strich1
    @key p102/abs1/z2/lita/strich2
    @key p102/abs1/z2/lita/strich3
    @key p102/abs1/z2/lita/s1
    @key p102/abs1/z3/satz1 -/
def veranlagungsart : Einkunftsfall → Veranlagungsart
  | .ohneSteuerabzug => .pflicht
  | .betriebseinnahmeInlandsbetrieb => .pflicht
  | .stilleBeteiligung => .pflicht
  | .gewinnanteile => .pflicht
  | .lohnsteuerZ1 a g b =>
    match lohnVeranlagungspflicht a g b with
    | .ja => .pflicht
    | .nein => .aufAntrag
    | .offen => .lesartOffen
  | .lohnsteuerSonst => .aufAntrag
  | .abzugsteuerZ1Bis6 => .aufAntrag
  | .grundstueck e a => if grundstueckZuVeranlagen e a then .pflicht else .nichtGeregelt

/-- Der Fall des Moduls `Abzugsteuer` als Einkunftsfall: Gehören die Einkünfte zu den Betriebseinnahmen eines inländischen Betriebes, ist es Z 2 lit a Strich 1; sonst nach dem Tatbestand (Gewinnanteile, stille Beteiligung, die übrigen als Z 3). -/
def ausTatbestand (t : Abzugsteuer.Tatbestand) (inlandBetrieb : Bool) : Einkunftsfall :=
  if inlandBetrieb then .betriebseinnahmeInlandsbetrieb
  else match t with
    | .gewinnanteile => .gewinnanteile
    | .stilleBeteiligung => .stilleBeteiligung
    | _ => .abzugsteuerZ1Bis6

/-- **Satz (übereinstimmend mit `Abzugsteuer.veranlagung`):** Für jeden Tatbestand des § 99 Abs 1 und jede Angabe zum inländischen Betrieb ergibt `veranlagungsart` dasselbe wie `Abzugsteuer.veranlagung`. -/
theorem veranlagung_wie_abzugsteuer (t : Abzugsteuer.Tatbestand) (b : Bool) :
    veranlagungsart (ausTatbestand t b) =
      (match Abzugsteuer.veranlagung t b with | .pflicht => .pflicht | .aufAntrag => .aufAntrag) := by
  cases t <;> cases b <;> decide

/-- **Satz (Grenzfälle der Fälle):** Lohn mit Absetzbetrag: Pflicht, ohne den Umstand nur auf Antrag; Grundstück: eine fehlende Voraussetzung genügt, sind beide erfüllt, ist nichts geregelt. -/
theorem veranlagungsart_beispiele :
    veranlagungsart .ohneSteuerabzug = .pflicht ∧ veranlagungsart (.lohnsteuerZ1 0 false true) = .lesartOffen ∧ veranlagungsart (.lohnsteuerZ1 73001 true true) = .pflicht ∧
    veranlagungsart (.lohnsteuerZ1 73000 false false) = .aufAntrag ∧ veranlagungsart .lohnsteuerSonst = .aufAntrag ∧
    veranlagungsart (.grundstueck false true) = .pflicht ∧ veranlagungsart (.grundstueck true false) = .pflicht ∧
    veranlagungsart (.grundstueck false false) = .pflicht ∧ veranlagungsart (.grundstueck true true) = .nichtGeregelt := by decide

/-- § 102 Abs 1 Z 3 Satz 2: Der Antrag kann innerhalb von fünf Jahren ab dem Ende des Veranlagungszeitraumes (Kalenderjahr `jahr`) gestellt werden; letzter Tag ist der 31. Dezember des fünften Folgejahres.
    @key p102/abs1/z3/satz2 -/
def antragFristEnde (jahr : Nat) : Datum := ⟨jahr + 5, 12, 31⟩

/-- **Satz (wie `Abzugsteuer.antragBis`):** Das Jahr des Fristendes ist `Abzugsteuer.antragBis`; für 2022 endet die Frist am 31. Dezember 2027. -/
theorem antragsfrist_wie_abzugsteuer (jahr : Nat) :
    (antragFristEnde jahr).jahr = Abzugsteuer.antragBis jahr ∧ antragFristEnde 2022 = ⟨2027, 12, 31⟩ := ⟨rfl, rfl⟩

/-- Fälle der Ausgaben im Zusammenhang mit der Antragsveranlagung (Z 3 Satz 1, zweiter Teil). -/
inductive Ausgabenfall where
  /-- Werbungskosten in den Fällen des § 70 Abs 2 Z 2. -/
  | werbungskostenLohnZ2
  /-- Betriebsausgaben in den Fällen des § 99 Abs 1 Z 1. -/
  | betriebsausgabenZ1
  /-- Andere Ausgaben. -/
  | andere
  deriving DecidableEq, Repr

/-- § 102 Abs 1 Z 3 Satz 1, zweiter Teil: In den Fällen des § 70 Abs 2 Z 2 dürfen Werbungskosten und in den Fällen des § 99 Abs 1 Z 1 Betriebsausgaben nicht abgezogen werden, wenn sie ohne Beibringung eines inländischen
    Besteuerungsnachweises an Personen geleistet wurden, die hiermit der beschränkten Steuerpflicht unterliegen und nicht in einem Mitgliedstaat der EU oder des EWR gegenüber Österreich ansässig sind. Sonst sagt der Satz nichts: `none`.
    @key p102/abs1/z3/satz1 -/
def ausgabenAbziehbar (fall : Ausgabenfall) (ohneBesteuerungsnachweis empfaengerBeschraenktSteuerpflichtig empfaengerInEuEwr : Bool) : Option Bool :=
  if fall != .andere && ohneBesteuerungsnachweis && empfaengerBeschraenktSteuerpflichtig && !empfaengerInEuEwr then some false else none

/-- **Satz (nur der genannte Fall ist ausgeschlossen):** Der Abzug ist nur ausgeschlossen, wenn alle vier Umstände zusammentreffen; in den übrigen Fällen sagt der Satz nichts (`none`), nicht „abziehbar“. -/
theorem ausgaben_ausschluss_genau :
    ausgabenAbziehbar .werbungskostenLohnZ2 true true false = some false ∧ ausgabenAbziehbar .betriebsausgabenZ1 true true false = some false ∧
    ausgabenAbziehbar .andere true true false = none ∧ ausgabenAbziehbar .betriebsausgabenZ1 false true false = none ∧
    ausgabenAbziehbar .betriebsausgabenZ1 true false false = none ∧ ausgabenAbziehbar .betriebsausgabenZ1 true true true = none := by decide

/-- § 102 Abs 1 Schlussteil Satz 1: Erfolgt eine Veranlagung nach den Z 1 bis 4, bleiben die Einkünfte aus nichtselbständiger Arbeit, von denen Lohnsteuer nach § 70 Abs 2 Z 2 einzubehalten war, außer Ansatz, sofern nicht ein Antrag auf Veranlagung dieser
    Einkünfte nach Z 3 gestellt worden ist. Für andere Einkünfte sagt der Satz nichts (`none`).
    @key p102/abs1/s1/satz1 -/
def ausserAnsatz (lohnsteuerNachAbs2Z2 antragNachZ3 : Bool) : Option Bool :=
  if lohnsteuerNachAbs2Z2 then some !antragNachZ3 else none

/-- § 102 Abs 1 Schlussteil Satz 2: Bei der Veranlagung der steuerabzugspflichtigen Einkünfte nach Z 2 und 3 sind die durch Steuerabzug einbehaltenen Beträge anzurechnen. Für Z 1 und Z 4 sagt der Satz nichts (`none`).
    @key p102/abs1/s1/satz2 -/
def anzurechnen (art : Einkunftsfall) (einbehalten : Nat) : Option Nat :=
  match art with
  | .betriebseinnahmeInlandsbetrieb | .stilleBeteiligung | .gewinnanteile | .lohnsteuerZ1 _ _ _ | .lohnsteuerSonst | .abzugsteuerZ1Bis6 => some einbehalten
  | .ohneSteuerabzug | .grundstueck _ _ => none

/-- **Satz (Außeransatz und Anrechnung):** Lohn nach § 70 Abs 2 Z 2 bleibt außer Ansatz, außer auf Antrag; die einbehaltenen Beträge werden bei Z 2 und Z 3 angerechnet, bei Z 1 und Z 4 sagt der Text nichts. -/
theorem ausseransatz_und_anrechnung :
    ausserAnsatz true false = some true ∧ ausserAnsatz true true = some false ∧ ausserAnsatz false false = none ∧
    anzurechnen .gewinnanteile 500 = some 500 ∧ anzurechnen .lohnsteuerSonst 500 = some 500 ∧ anzurechnen .ohneSteuerabzug 500 = none ∧
    anzurechnen (.grundstueck true true) 500 = none := by decide

/-! ## Abs 2: Besonderheiten bei der Veranlagung -/

/-- Eine Ausgabe in Cent mit der Angabe, ob sie mit den inländischen Einkünften im wirtschaftlichen Zusammenhang steht. -/
structure Ausgabe where
  /-- Betrag in Cent. -/
  betrag : Nat
  /-- Wirtschaftlicher Zusammenhang mit den Einkünften. -/
  imZusammenhang : Bool
  deriving DecidableEq, Repr

/-- § 102 Abs 2 Z 1: Betriebsausgaben und Werbungskosten dürfen nur insoweit berücksichtigt werden, als sie mit diesen Einkünften in wirtschaftlichem Zusammenhang stehen. Die Summe der berücksichtigten Ausgaben.
    @key p102/abs2/satz1
    @key p102/abs2/z1 -/
def beruecksichtigteAusgaben : List Ausgabe → Nat
  | [] => 0
  | a :: as => (if a.imZusammenhang then a.betrag else 0) + beruecksichtigteAusgaben as

/-- **Satz (nur der Zusammenhang zählt):** Von 1 000 Euro im Zusammenhang und 400 Euro ohne Zusammenhang werden nur 1 000 Euro berücksichtigt; nie mehr als die Summe aller Ausgaben. -/
theorem ausgaben_nur_im_zusammenhang :
    beruecksichtigteAusgaben [⟨100000, true⟩, ⟨40000, false⟩] = 100000 ∧ beruecksichtigteAusgaben [] = 0 ∧
    beruecksichtigteAusgaben [⟨5, false⟩] = 0 := by decide

/-- § 102 Abs 2 Z 2 Satz 1: Sonderausgaben (§ 18) sind abzugsfähig, wenn sie sich auf das Inland beziehen. Ohne Inlandsbezug sagt der Satz nichts (`none`).
    @key p102/abs2/z2/satz1 -/
def sonderausgabeAbzugsfaehig (inlandsbezug : Bool) : Option Bool := if inlandsbezug then some true else none

/-- Woher ein Verlust stammt (für den Verlustabzug nach § 18 Abs 6). -/
inductive Verlustherkunft where
  /-- Aus inländischen Betriebsstätten, die der Erzielung von Einkünften nach § 2 Abs 3 Z 1 bis 3 dienen. -/
  | inlandBetriebsstaette
  /-- Aus unbeweglichem Vermögen im Sinne des ersten Satzes des § 98 Abs 1 Z 3. -/
  | unbeweglichesVermoegen
  /-- Aus anderen Quellen. -/
  | andere
  deriving DecidableEq, Repr

/-- § 102 Abs 2 Z 2 Satz 2: Der Verlustabzug steht **nur** für Verluste zu, die in inländischen Betriebsstätten entstanden sind (§ 2 Abs 3 Z 1 bis 3) oder aus unbeweglichem Vermögen stammen.
    @key p102/abs2/z2/satz2 -/
def verlustabzugZulaessig : Verlustherkunft → Bool
  | .inlandBetriebsstaette => true
  | .unbeweglichesVermoegen => true
  | .andere => false

/-- § 102 Abs 2 Z 2 Satz 3: Der Verlustabzug kann nur insoweit berücksichtigt werden, als er die nicht der beschränkten Steuerpflicht unterliegenden Einkünfte überstiegen hat (Lesart: Berücksichtigt wird der übersteigende Teil).
    @key p102/abs2/z2/satz3 -/
def beruecksichtigungsfaehigerVerlust (verlust nichtBeschraenkteEinkuenfte : Nat) : Nat := verlust - nichtBeschraenkteEinkuenfte

/-- **Satz (Verlustabzug):** Nur Betriebsstätten- und Immobilienverluste; der berücksichtigungsfähige Teil ist nie größer als der Verlust und entfällt, wenn die übrigen Einkünfte den Verlust erreichen. -/
theorem verlustabzug_grenzen :
    verlustabzugZulaessig .inlandBetriebsstaette = true ∧ verlustabzugZulaessig .unbeweglichesVermoegen = true ∧
    verlustabzugZulaessig .andere = false ∧ beruecksichtigungsfaehigerVerlust 100000 30000 = 70000 ∧
    beruecksichtigungsfaehigerVerlust 100000 100000 = 0 ∧ beruecksichtigungsfaehigerVerlust 100000 100001 = 0 ∧
    (∀ v n : Nat, beruecksichtigungsfaehigerVerlust v n ≤ v) := by
  refine ⟨by decide, by decide, by decide, by decide, by decide, by decide, ?_⟩
  intro v n
  unfold beruecksichtigungsfaehigerVerlust
  omega

/-- Die Vorschriften, die bei der Veranlagung beschränkt Steuerpflichtiger nicht anwendbar sind (§ 102 Abs 2 Z 3). -/
def nichtAnwendbareParagraphen : List Nat := [34, 35, 38, 41, 105]

/-- § 102 Abs 2 Z 3: Die §§ 34, 35, 38, 41 und 105 sind nicht anwendbar. Für andere Paragraphen sagt die Ziffer nichts (`none`).
    @key p102/abs2/z3 -/
def paragraphAnwendbar (nr : Nat) : Option Bool := if nr ∈ nichtAnwendbareParagraphen then some false else none

/-- **Satz (genau fünf Vorschriften):** § 34, § 35, § 38, § 41 und § 105 sind ausgeschlossen; § 33 und § 36 sagt die Ziffer nichts. -/
theorem paragraphen_ausgeschlossen :
    paragraphAnwendbar 34 = some false ∧ paragraphAnwendbar 35 = some false ∧ paragraphAnwendbar 38 = some false ∧
    paragraphAnwendbar 41 = some false ∧ paragraphAnwendbar 105 = some false ∧ paragraphAnwendbar 33 = none ∧
    paragraphAnwendbar 36 = none := by decide

/-! ## Abs 3: Tarif -/

/-- § 102 Abs 3 Satz 1 und Fußnote: der Betrag, der dem Einkommen hinzuzurechnen ist, in Cent: 11 077 Euro (Fassung 2026), 11 329 Euro für 2027 (BGBl. II Nr. 260/2026); andere Jahre: `none`.
    @key p102/abs3/satz3 -/
def hinzurechnung : Nat → Option Nat
  | 2026 => some 1107700
  | 2027 => some 1132900
  | _ => none

/-- § 102 Abs 3 Satz 1: Die Einkommensteuer beschränkt Steuerpflichtiger ist nach § 33 Abs 1 mit der Maßgabe zu berechnen, dass dem Einkommen der Hinzurechnungsbetrag hinzuzurechnen ist. Das Ergebnis ist die festgesetzte
    Steuer in vollen Euro nach `Tarif.festgesetzt` (Tarif des Jahres); `none` für Jahre ohne Tarif oder Hinzurechnungsbetrag.
    @key p102/abs3/satz1 -/
def steuerBeschraenkt (jahr einkommen : Nat) : Option Nat :=
  match jahr, hinzurechnung jahr with
  | 2026, some h => some (Tarif.festgesetzt Tarif.tarif2026 (einkommen + h))
  | 2027, some h => some (Tarif.festgesetzt Tarif.tarif2027 (einkommen + h))
  | _, _ => none

/-- § 102 Abs 3 Satz 2: Beim Steuerabzug vom Arbeitslohn angesetzte Absetzbeträge sind zu berücksichtigen, soweit deren Berücksichtigung nicht nach § 70 Abs 2 Z 1 ausgeschlossen ist. Die Steuer nach Absetzbeträgen (nicht unter null).
    @key p102/abs3/satz2 -/
def steuerNachAbsetzbetraegen (steuer beruecksichtigteAbsetzbetraege : Nat) : Nat := steuer - beruecksichtigteAbsetzbetraege

/-- **Satz (Rechenbeispiele für 2026 und 2027):** Einkommen 0: keine Steuer (der Hinzurechnungsbetrag liegt unter dem Eingangsbetrag). Einkommen 4 999,50 Euro: wie ein Einkommen von 16 076,50 Euro, 508 Euro (507,50 gerundet); 4 999 Euro: 507,40, also
    507 Euro; 20 000 Euro: 4 416 Euro (2026) und 4 380 Euro (2027, höhere Grenzbeträge, aber höhere Hinzurechnung). Für 2025 kein Wert. -/
theorem steuer_beschraenkt_2026 :
    steuerBeschraenkt 2026 0 = some 0 ∧ steuerBeschraenkt 2026 499950 = some 508 ∧ steuerBeschraenkt 2026 499900 = some 507 ∧
    steuerBeschraenkt 2026 2000000 = some 4416 ∧ steuerBeschraenkt 2027 2000000 = some 4380 ∧ steuerBeschraenkt 2025 2000000 = none ∧
    hinzurechnung 2026 = some 1107700 ∧ hinzurechnung 2027 = some 1132900 ∧ hinzurechnung 2028 = none := by decide

/-- **Satz (die Hinzurechnung schadet nie):** Die Steuer beschränkt Steuerpflichtiger ist nie niedriger als die Steuer nach dem Tarif ohne Hinzurechnung (Beispielwerte 2026 und 2027). -/
theorem steuer_beschraenkt_nie_weniger :
    (steuerBeschraenkt 2026 499950).all (fun s => decide (Tarif.festgesetzt Tarif.tarif2026 499950 ≤ s)) = true ∧
    (steuerBeschraenkt 2026 2000000).all (fun s => decide (Tarif.festgesetzt Tarif.tarif2026 2000000 ≤ s)) = true ∧
    (steuerBeschraenkt 2027 2000000).all (fun s => decide (Tarif.festgesetzt Tarif.tarif2027 2000000 ≤ s)) = true := by decide

/-- Beispiel zu Satz 2: 508 Euro Steuer, 400 Euro berücksichtigte Absetzbeträge: 108 Euro; Absetzbeträge über der Steuer ergeben null. -/
theorem absetzbetraege_beispiel : steuerNachAbsetzbetraegen 508 400 = 108 ∧ steuerNachAbsetzbetraegen 300 400 = 0 := by decide

/-- **Satz (Lesart „und“ im Grenzfall):** Nur wenn alle drei Umstände zugleich vorliegen, und die Schwelle überschritten ist; genau 730 Euro genügen auch dann nicht. -/
theorem lesart_und_grenzfaelle :
    lohnVeranlagungspflichtUnd 73001 true true = true ∧ lohnVeranlagungspflichtUnd 73000 true true = false ∧
    lohnVeranlagungspflichtUnd 73001 false true = false ∧ lohnVeranlagungspflichtUnd 73001 true false = false := by decide

/-- **Satz (Fälle aus dem Tatbestand):** Mit inländischem Betrieb immer Z 2 lit a Strich 1; sonst Gewinnanteile und stille Beteiligung je für sich. -/
theorem fall_aus_tatbestand :
    ausTatbestand .gewinnanteile true = .betriebseinnahmeInlandsbetrieb ∧ ausTatbestand .gewinnanteile false = .gewinnanteile ∧
    ausTatbestand .stilleBeteiligung false = .stilleBeteiligung ∧ ausTatbestand .stilleBeteiligung true = .betriebseinnahmeInlandsbetrieb := by decide

/-- **Satz (Summe der Ausgaben):** Zwei Ausgaben im Zusammenhang werden addiert. -/
theorem ausgaben_summe : beruecksichtigteAusgaben [⟨100000, true⟩, ⟨40000, true⟩] = 140000 ∧ beruecksichtigteAusgaben [⟨100000, true⟩, ⟨40000, false⟩, ⟨7, true⟩] = 100007 := by decide

/-- **Satz (Sonderausgaben):** Mit Inlandsbezug abzugsfähig; ohne ist nichts geregelt. -/
theorem sonderausgaben_inlandsbezug : sonderausgabeAbzugsfaehig true = some true ∧ sonderausgabeAbzugsfaehig false = none := by decide

end AustrianLawLean.EStG.VeranlagungBeschraenkt
