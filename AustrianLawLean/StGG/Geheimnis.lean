import AustrianLawLean.Grundlagen.Wertung

/-!
# Briefgeheimnis und Fernmeldegeheimnis (Art 10 und Art 10a StGG)

Fassung: RIS, geltende Fassung am 11. Dezember 2026, CC BY 4.0.

Zitate (wörtlich):

* **Art 10 StGG** (`NOR12000050`): „Das Briefgeheimniß darf nicht verletzt und die Beschlagnahme von Briefen, außer dem Falle einer gesetzlichen Verhaftung oder Haussuchung, nur in Kriegsfällen oder auf Grund eines richterlichen Befehles in Gemäßheit bestehender Gesetze vorgenommen werden.“
* **Art 10a StGG** (`NOR12007934`): „Das Fernmeldegeheimnis darf nicht verletzt werden. Ausnahmen von der Bestimmung des vorstehenden Absatzes sind nur auf Grund eines richterlichen Befehles in Gemäßheit bestehender Gesetze zulässig.“

## Rechtsprechung

Gelesen am 11. 12. 2026 im RIS (Rechtssätze; die Entscheidungen selbst nicht):

* **VfGH B1031/11, 29. 6. 2012** (ECLI:AT:VFGH:2012:B1031.2011, VfSlg 19657; Rechtssatz JFR_09879371_11B01031_01): „Beim Fernmeldegeheimnis handelt es sich um ein dem Briefgeheimnis verwandtes Recht, das die Vertraulichkeit aller nicht für die Öffentlichkeit bestimmten, im Wege des Fernmeldeverkehrs übermittelten Nachrichten oder Mitteilungen schützt. Der Schutz ist nicht auf Telefonate und Telegramme beschränkt, sondern bezieht sich nunmehr auf alle Arten der Telekommunikation, einschließlich des Nachrichtenaustausches über das Internet.“ „Art10a StGG gewährleistet die Vertraulichkeit der Telekommunikation, schützt also jedenfalls den Inhalt einer auf diesem Weg weitergegebenen Nachricht, nicht aber sämtliche anderen damit zusammenhängenden Daten; Gegenstand des Fernmeldegeheimnisses sind somit alle Inhaltsdaten, nicht aber der gesamte Telekommunikationsverkehr schlechthin.“ Dort auch: „Richterliche Genehmigung staatlicher Überwachungsmaßnahmen durch Art8 EMRK nicht geboten“.
* **VfGH G223/2016, 29. 11. 2017** (ECLI:AT:VFGH:2017:G223.2016, Rechtssatz JFR_20171129_16G00223_01): „Telefonnummern, statische oder dynamische IP-Adressen, Zeitpunkt und Dauer der Kommunikation, die Stammdaten uä“ seien „nicht solche, die als eine von Art10a StGG geschützte Kommunikation zu qualifizieren sind (vgl VfSlg 19657/2012)“; die Ermittlung von Verkehrs-, Zugangs- und Standortdaten greife aber „in das verfassungsgesetzlich gewährleistete Recht auf Datenschutz gem §1 Abs1 DSG 2000 iVm Art8 EMRK“ ein.
* **OGH RS0075214** (13Os161/95 ua): „Ein Eingriff in den Schutz des Fernmeldegeheimnisses bedarf gemäß Art 10 a StGG eines auf Grund innerstaatlicher Rechtsvorschriften erlassenen gerichtlichen Befehls. Darüber hinaus muß die Maßnahme einem anerkannten (legitimen) Ziel sowie einem zwingenden sozialen Bedürfnis entsprechen und verhältnismäßig sein. Die entsprechende gesetzliche Ausnahmeregelung wurde durch § 149 a ff StPO geschaffen.“ (§ 149a ff StPO ist die alte Nummerierung; heute §§ 134 ff, siehe `StPO.Ueberwachung`.)
* **OGH RS0120087** (11Os57/05z ua): „Stammdaten unterliegen nicht dem im Art 10a StGG verankerten Grundrecht des Kommunikationsgeheimnisses (§ 93 Abs 1 Satz 1 TKG 2003 e contrario).“
* **OGH RS0116695** (8ObA288/01p ua, Arbeitgeberkontrolle; die Normenzeile nennt Art 10a StGG, der Rechtssatztext nicht): „Der Konflikt zwischen widerstreitenden Persönlichkeitsrechten stellt sich aus der Warte der Grundrechte betrachtet regelmäßig auch als Grundrechtskonflikt mit Drittwirkungseffekten dar. In solchen Fällen geht die Rechtsprechung von einer grundrechtlich verankerten Pflicht zur umfassenden Interessenabwägung aus.“ „Kontrolle an sich verstößt gegen kein Persönlichkeitsgut des Arbeitnehmers.“ Der Dienstgeber sei verpflichtet, „Eingriffe in Persönlichkeitsrechte auf die schonendste noch zielführende Art vorzunehmen“.

## Modell

* **Schutzbereich (`schutz`):** Art 10 schützt den Brief (Wortlaut). Art 10a schützt den Inhalt einer übermittelten Nachricht (`ja`, VfGH B1031/11) und nicht die Verkehrs-, Zugangs- und Stammdaten (`nein`, VfGH G223/2016, OGH RS0120087). Offen ist, ob Art 10a Standortdaten und auf dem Gerät **gespeicherte** Nachrichten (nicht in Übermittlung) erfasst: Die gelesenen Rechtssätze sagen es nicht (`offen`); der Leitsatz von G223/2016 nennt zwar „Verkehrs-, Zugangs- und Standortdaten“ und „kein Eingriff in das Fernmeldegeheimnis“, der Rechtssatztext zählt aber nur Telefonnummern, IP-Adressen, Zeitpunkt und Dauer sowie Stammdaten auf. Das Modell bleibt deshalb bei `offen` (vorsichtig).
* **Richtervorbehalt (`pruefe`):** Art 10a: Ausnahmen nur „auf Grund eines richterlichen Befehles in Gemäßheit bestehender Gesetze“: Befehl (Tatsache) und gesetzliche Grundlage (Wertung `gesetzlicheGrundlage`) verlangt. Art 10: zusätzlich zwei Ausnahmen, „gesetzlichen Verhaftung oder Haussuchung“ (Tatsache `verhaftungOderHaussuchung` und Wertung, ob sie gesetzlich war) und Kriegsfälle (`kriegsfall`).
  **Lesart:** Ob die Anordnung der Staatsanwaltschaft auf Grund einer gerichtlichen Bewilligung der StPO ein „richterlicher Befehl“ ist, bestimmt der Aufrufer über `richterlicherBefehl` (die StPO-Seite steht in `StPO.Ueberwachung.befehlAusStPO`).
* **Nicht Gegenstand des Modells:** Die Frage, ob eine Maßnahme verhältnismäßig ist (Art 8 EMRK, § 1 Abs 2 DSG; siehe `EMRK.Eingriff` und `DSG.Beschraenkung`). Art 10a nennt keine Verhältnismäßigkeit; sie folgt nach RS0075214 aus Art 8 EMRK.
* **Private (`Akteur.privater`):** Art 10 und 10a nennen den Handelnden nicht. Handelt kein Staatsorgan (etwa der Arbeitgeber), ist nach OGH RS0116695 eine umfassende Interessenabwägung nötig; das Modell entscheidet sie nicht: Das Ergebnis ist immer `offen` (`privater_offen`). Dass der Rechtssatz Art 10a nicht ausdrücklich nennt, ist zu beachten; die Antwort „offen“ behauptet weder, dass der Arbeitgeber lesen darf, noch dass er es nicht darf.

## Wertungen und Offen-Ausgang (AGENTS.md 3.2)

* `gesetzlicheGrundlage`, `verhaftungGesetzlich` und die Schutzbereichs-Wertungen der Datenarten (`Datenart.schutz`) sind `Wertung`; Voreinstellung `offen`. **Offen ist nie zulässig:** `Ergebnis.zulaessigFestgestellt` ist nur bei `zulaessig` wahr (`offen_nie_zulaessig`). Ein fehlender richterlicher Befehl (Tatsache) ist ein feststehender Mangel und schlägt die Offenheit der Rechtsgrundlage (`ohne_befehl_fehlt`).

## Befunde

* **Verkehrsdaten haben nach der Rechtsprechung keinen Schutz des Art 10a, aber den der StPO und des Datenschutzes (`verkehrsdaten_nicht_art10a`):** Das Modell sagt für sie „nicht betroffen“, das bedeutet nicht „frei zugänglich“: Die StPO verlangt auch dafür eine gerichtliche Bewilligung (§ 135 Abs 2, § 137 Abs 1) und das Datenschutzgrundrecht gilt (siehe unten).
* **Art 10 kennt zwei Ausnahmen mehr als Art 10a:** Verhaftung oder Haussuchung und Kriegsfälle (Wortlaut). Bei Art 10a gibt es nur den richterlichen Befehl (`art10a_nur_befehl`).

## Nicht modelliert

* Der Schutz der Sendungen im Postverkehr und im Betrieb (PostG), das Fernmeldegeheimnis nach dem TKG (§ 5 TKG 2021 nicht gelesen), die Einwilligung des Betroffenen und der Schutz zwischen Privaten.
* Die Frage, ob eine bereits zugestellte oder gespeicherte E-Mail (Postfach, Handy) noch Art 10a unterliegt (Spannung, nicht entschieden).

## Spannungen

### Fernmeldegeheimnis: Wortlaut ohne Einschränkung auf Inhaltsdaten
**Art:** Einschränkung

**Wortlaut:** Art 10a Satz 1 StGG: „Das Fernmeldegeheimnis darf nicht verletzt werden.“ Der Text nennt weder Inhalt noch Verkehrsdaten.

**Rechtsprechung:** VfGH B1031/11: geschützt ist „jedenfalls den Inhalt“ einer weitergegebenen Nachricht, „nicht aber sämtliche anderen damit zusammenhängenden Daten“; VfGH G223/2016: Telefonnummern, IP-Adressen, Zeitpunkt und Dauer der Kommunikation sowie Stammdaten seien keine von Art 10a geschützte Kommunikation. Die Verkehrsdaten fallen unter § 1 Abs 1 DSG iVm Art 8 EMRK.

**Modell:** `Datenart.schutz` bildet die Rechtsprechung ab (Inhalt `ja`, Verkehrs-, Zugangs- und Stammdaten `nein`); Standortdaten und gespeicherte Nachrichten sind `offen`, weil die gelesenen Rechtssätze sie nicht ausdrücklich nennen (`standort_offen`, `gespeichert_offen`).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.StGG.Geheimnis

open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- Welches Geheimnis ist berührt? -/
inductive Geheimnis where
  /-- Briefgeheimnis (Art 10). -/
  | brief
  /-- Fernmeldegeheimnis (Art 10a). -/
  | fernmelde
  deriving DecidableEq, Repr

/-- Die Art der Daten, auf die zugegriffen wird. -/
inductive Datenart where
  /-- Der Brief, das Telegramm oder die andere Sendung (Art 10). -/
  | brief
  /-- Der Inhalt einer im Wege der Telekommunikation übermittelten Nachricht (Inhaltsdaten). -/
  | nachrichtInhalt
  /-- Verkehrsdaten (Telefonnummern, IP-Adressen, Zeitpunkt und Dauer der Kommunikation). -/
  | verkehrsdaten
  /-- Zugangsdaten. -/
  | zugangsdaten
  /-- Stammdaten. -/
  | stammdaten
  /-- Standortdaten: von den gelesenen Rechtssätzen nicht ausdrücklich genannt. -/
  | standortdaten
  /-- Auf dem Gerät gespeicherte Nachricht (nicht in Übermittlung): nicht entschieden. -/
  | gespeicherteNachricht
  deriving DecidableEq, Repr

/-- Schützt Art 10 (bei `brief`) oder Art 10a (sonst) diese Daten? Nach VfGH B1031/11 und G223/2016 und OGH RS0120087. -/
def Datenart.schutz : Datenart → Wertung
  | .brief => .ja
  | .nachrichtInhalt => .ja
  | .verkehrsdaten => .nein
  | .zugangsdaten => .nein
  | .stammdaten => .nein
  | .standortdaten => .offen
  | .gespeicherteNachricht => .offen

/-- Welches Geheimnis ist für die Datenart einschlägig? Briefe: Art 10; alles andere: Art 10a. -/
def Datenart.geheimnis : Datenart → Geheimnis
  | .brief => .brief
  | _ => .fernmelde

/-- Wer greift ein? -/
inductive Akteur where
  /-- Ein Staatsorgan (Gericht, Staatsanwaltschaft, Polizei, Behörde). -/
  | staat
  /-- Eine Privatperson oder ein Unternehmen (etwa der Arbeitgeber). -/
  | privater
  deriving DecidableEq, Repr

/-- Die Lage eines Eingriffs in das Brief- oder Fernmeldegeheimnis. -/
structure Lage where
  /-- Wer greift ein? -/
  akteur : Akteur
  /-- Welche Daten sind betroffen? -/
  daten : Datenart
  /-- Es liegt ein richterlicher Befehl vor (Tatsache; Lesart für die StPO siehe `StPO.Ueberwachung.befehlAusStPO`). -/
  richterlicherBefehl : Bool := false
  /-- Der Befehl ergeht „in Gemäßheit bestehender Gesetze“ (der Befehl hat eine gesetzliche Grundlage und hält sie ein). -/
  gesetzlicheGrundlage : Wertung := .offen
  /-- Art 10: Die Beschlagnahme geschieht anlässlich einer Verhaftung oder Haussuchung (Tatsache). -/
  verhaftungOderHaussuchung : Bool := false
  /-- Art 10: Die Verhaftung oder Haussuchung ist „gesetzlich“. -/
  verhaftungGesetzlich : Wertung := .offen
  /-- Art 10: Es liegt ein Kriegsfall vor (Tatsache). -/
  kriegsfall : Bool := false
  deriving DecidableEq, Repr

/-- Der Weg, auf dem der Eingriff zulässig wäre. -/
inductive Weg where
  /-- Richterlicher Befehl in Gemäßheit bestehender Gesetze (Art 10 und Art 10a). -/
  | richterlicherBefehl
  /-- Gesetzliche Verhaftung oder Haussuchung (nur Art 10). -/
  | verhaftungOderHaussuchung
  /-- Kriegsfall (nur Art 10). -/
  | krieg
  deriving DecidableEq, Repr

/-- Ergebnis der Prüfung. -/
inductive Ergebnis where
  /-- Die Daten sind von keinem der beiden Grundrechte geschützt (Wertung `nein`); das heißt nicht, dass jeder Zugriff erlaubt wäre. -/
  | nichtBetroffen
  /-- Der Eingriff trägt einen Weg des Verfassungstextes. -/
  | zulaessig (weg : Weg)
  /-- Weder Befehl noch Ausnahme: Verletzung. -/
  | verletzt
  /-- Nicht entschieden: weder zulässig noch verletzt. -/
  | offen
  deriving DecidableEq, Repr

/-- Der Weg über den richterlichen Befehl: Befehl (Tatsache) und gesetzliche Grundlage (Wertung). -/
def befehlsweg (l : Lage) : Wertung :=
  if l.richterlicherBefehl = true then l.gesetzlicheGrundlage else .nein

/-- Der Weg über die Verhaftung oder Haussuchung (nur beim Brief, Art 10). -/
def verhaftungsweg (l : Lage) : Wertung :=
  if l.daten = .brief ∧ l.verhaftungOderHaussuchung = true then l.verhaftungGesetzlich else .nein

/-- Der Weg über den Kriegsfall (nur beim Brief, Art 10). -/
def kriegsweg (l : Lage) : Wertung :=
  if l.daten = .brief ∧ l.kriegsfall = true then .ja else .nein

/-- Die Prüfung nach Art 10 und 10a: Handelt kein Staatsorgan, ist das Ergebnis `offen` (Interessenabwägung, siehe Modulkopf). Sonst: Ist der Schutz `nein`, ist nichts betroffen; `offen`, wenn offen; sonst gilt der erste tragende Weg, `verletzt` wenn alle Wege feststehend nicht tragen, sonst `offen`. -/
def pruefe (l : Lage) : Ergebnis :=
  match l.akteur with
  | .privater => .offen
  | .staat =>
    match l.daten.schutz with
    | .nein => .nichtBetroffen
    | .offen => .offen
    | .ja =>
      match befehlsweg l, verhaftungsweg l, kriegsweg l with
      | .ja, _, _ => .zulaessig .richterlicherBefehl
      | _, .ja, _ => .zulaessig .verhaftungOderHaussuchung
      | _, _, .ja => .zulaessig .krieg
      | .nein, .nein, .nein => .verletzt
      | _, _, _ => .offen

/-- Steht fest, dass der Eingriff einen Weg des Verfassungstextes trägt? `false` heißt nur: nicht festgestellt. -/
def Ergebnis.zulaessigFestgestellt : Ergebnis → Bool
  | .zulaessig _ => true
  | _ => false

/-! ## Sätze -/

/-- **Satz (Offen ist nie zulässig):** Ist das Ergebnis `offen`, steht die Zulässigkeit nicht fest. Das ist eine Setzung des Modells (folgt aus der Definition), kein Befund aus dem Gesetz. -/
theorem offen_nie_zulaessig (l : Lage) (h : pruefe l = .offen) : (pruefe l).zulaessigFestgestellt = false := by
  rw [h]; rfl

/-- **Satz (kein Befehl, keine Ausnahme: verletzt):** Ist die Datenart geschützt (`ja`) und gibt es weder einen Befehl noch eine Verhaftung oder Haussuchung noch einen Kriegsfall, ist das Brief- oder Fernmeldegeheimnis verletzt, auch wenn die gesetzliche Grundlage `offen` ist. -/
theorem ohne_befehl_fehlt (l : Lage) (ha : l.akteur = .staat) (hs : l.daten.schutz = .ja) (hb : l.richterlicherBefehl = false)
    (hv : l.verhaftungOderHaussuchung = false) (hk : l.kriegsfall = false) : pruefe l = .verletzt := by
  simp [pruefe, ha, hs, befehlsweg, verhaftungsweg, kriegsweg, hb, hv, hk]

/-- **Satz (Art 10a nur Befehl):** Beim Fernmeldegeheimnis (Inhalt einer Nachricht) gibt es nur den Weg des richterlichen Befehls, auch bei Verhaftung oder im Kriegsfall. -/
theorem art10a_nur_befehl (l : Lage) (ha : l.akteur = .staat) (h : l.daten = .nachrichtInhalt) (hb : l.richterlicherBefehl = false)
    (_hv : l.verhaftungOderHaussuchung = true) (_hg : l.verhaftungGesetzlich = .ja) (_hk : l.kriegsfall = true) :
    pruefe l = .verletzt := by
  simp [pruefe, ha, h, Datenart.schutz, befehlsweg, verhaftungsweg, kriegsweg, hb]

/-- **Satz (Art 10 hat die Ausnahme der Verhaftung):** Beim Brief genügt die gesetzliche Verhaftung oder Haussuchung ohne Befehl. -/
theorem brief_verhaftung (l : Lage) (ha : l.akteur = .staat) (h : l.daten = .brief) (hb : l.richterlicherBefehl = false)
    (hv : l.verhaftungOderHaussuchung = true) (hg : l.verhaftungGesetzlich = .ja) :
    pruefe l = .zulaessig .verhaftungOderHaussuchung := by
  simp [pruefe, ha, h, Datenart.schutz, befehlsweg, verhaftungsweg, kriegsweg, hb, hv, hg]

/-- **Satz (Verkehrsdaten nicht von Art 10a erfasst):** Verkehrs-, Zugangs- und Stammdaten sind nach der Rechtsprechung nicht betroffen, gleich ob ein Befehl vorliegt. -/
theorem verkehrsdaten_nicht_art10a (l : Lage) (ha : l.akteur = .staat) (h : l.daten = .verkehrsdaten ∨ l.daten = .zugangsdaten ∨ l.daten = .stammdaten) :
    pruefe l = .nichtBetroffen := by
  rcases h with h | h | h <;> simp [pruefe, ha, h, Datenart.schutz]

/-- **Satz (Standortdaten sind offen):** Das Modell entscheidet nicht, ob Art 10a Standortdaten schützt. -/
theorem standort_offen (l : Lage) (ha : l.akteur = .staat) (h : l.daten = .standortdaten) : pruefe l = .offen := by
  simp [pruefe, ha, h, Datenart.schutz]

/-- **Satz (gespeicherte Nachrichten sind offen):** Das Modell entscheidet nicht, ob Art 10a eine auf dem Gerät gespeicherte Nachricht schützt. -/
theorem gespeichert_offen (l : Lage) (ha : l.akteur = .staat) (h : l.daten = .gespeicherteNachricht) : pruefe l = .offen := by
  simp [pruefe, ha, h, Datenart.schutz]

/-- **Satz (Private: offen):** Handelt kein Staatsorgan, entscheidet das Modell nicht, gleich was sonst vorliegt. -/
theorem privater_offen (l : Lage) (h : l.akteur = .privater) : pruefe l = .offen := by
  simp [pruefe, h]

/-- **Satz (Brief ist Art 10, alles andere Art 10a):** Die Zuordnung der Datenarten zu den beiden Geheimnissen. -/
theorem geheimnis_zuordnung (d : Datenart) : d.geheimnis = .brief ↔ d = .brief := by
  cases d <;> simp [Datenart.geheimnis]

/-! ## Beispiele -/

/-- Beispiel (Fernmeldegeheimnis): Inhalt einer Nachricht mit richterlichem Befehl und gesetzlicher Grundlage: zulässig; ohne Befehl: verletzt; Befehl, Grundlage offen: offen. -/
example :
    pruefe { akteur := .staat, daten := .nachrichtInhalt, richterlicherBefehl := true, gesetzlicheGrundlage := .ja } = .zulaessig .richterlicherBefehl ∧
    pruefe { akteur := .staat, daten := .nachrichtInhalt } = .verletzt ∧
    pruefe { akteur := .staat, daten := .nachrichtInhalt, richterlicherBefehl := true } = .offen ∧
    pruefe { akteur := .staat, daten := .nachrichtInhalt, richterlicherBefehl := true, gesetzlicheGrundlage := .nein } = .verletzt := by decide

/-- Beispiel (Briefgeheimnis): Beschlagnahme im Kriegsfall ohne Befehl: zulässig; bei gesetzlicher Haussuchung: zulässig; bei offener Gesetzlichkeit der Haussuchung: offen. -/
example :
    pruefe { akteur := .staat, daten := .brief, kriegsfall := true } = .zulaessig .krieg ∧
    pruefe { akteur := .staat, daten := .brief, verhaftungOderHaussuchung := true, verhaftungGesetzlich := .ja } = .zulaessig .verhaftungOderHaussuchung ∧
    pruefe { akteur := .staat, daten := .brief, verhaftungOderHaussuchung := true } = .offen := by decide

/-- Beispiel (Nicht betroffen und offen): Verkehrsdaten: nicht betroffen; Standortdaten und gespeicherte Nachricht: offen. -/
example :
    pruefe { akteur := .staat, daten := .verkehrsdaten } = .nichtBetroffen ∧ pruefe { akteur := .staat, daten := .standortdaten } = .offen ∧
    pruefe { akteur := .staat, daten := .gespeicherteNachricht, richterlicherBefehl := true, gesetzlicheGrundlage := .ja } = .offen := by decide

end AustrianLawLean.StGG.Geheimnis
