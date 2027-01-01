import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Kärntner Grundstücksteilungsgesetz (K-GTG): Genehmigungspflicht, Versagung, Grundabtretung, Rückübereignung

Keine Rechtsauskunft. Siehe README.

Fassung: § 1 (`LKT40009286`), § 2 (`LKT40015871`), § 3 (`LKT12000980`), § 3a (`LKT40009287`), § 4 (`LKT12000981`). Gesetzesnummer 10000102,
RIS, Landesrecht Kärnten, geltende Fassung am 1. Jänner 2027 (Abruf am 31. Dezember 2026 über den Zwischenspeicher
`GF_LrK_10000102_2027-01-01`). Die Fassungen gelten: § 1 und § 3a seit 1. Jänner 2014, § 2 seit 1. Jänner 2022, § 3 und § 4
seit 29. September 2010. § 6 (`LKT40009288`, seit 1. Jänner 2014) verweist auf LiegTeilG und VermG und ist nicht modelliert.

Zitate (wörtlich, gekürzt):
* **§ 1 Abs 1:** „Die Teilung eines Grundstückes bedarf der Genehmigung der Gemeinde.“
* **§ 1 Abs 6:** „Wird ein Plan nicht innerhalb einer Frist von drei Jahren nach Rechtskraft der Genehmigung grundbücherlich
  durchgeführt oder wird keine Bescheinigung des Vermessungsamtes gemäß § 39 Abs. 3 VermG erteilt, tritt die Genehmigung außer Kraft.“
* **§ 2 Einleitung:** „Die Genehmigung der Teilung eines Grundstückes (§ 1 Abs. 1) ist nicht zu erteilen;“
* **§ 2 Z 3 lit b:** „offensichtlich unbehebbare Hindernisse einer Verbindung mit einer öffentlichen Fahrstraße bestehen;“
* **§ 3 Abs 3:** „Die Grundabtretung darf in einem Ausmaß bis zu höchstens 20 v. H. des zu teilenden Grundstückes aufgetragen werden.“
* **§ 3 Abs 5:** „so darf die Grundabtretung höchstens bis zur Hälfte des Ausmaßes der notwendigen Verbreiterung im Bereich des zu
  teilenden Grundstückes aufgetragen werden.“
* **§ 3a Abs 1:** „binnen fünf Jahren nach Ablauf dieser Frist die Rückübereigung von der Gemeinde zu begehren.“
* **§ 4:** „Die grundbücherliche Einverleibung einer Teilung ist nur zulässig, wenn die Teilung genehmigt wurde.“

Annahmen (Lesarten, im Modell ausdrücklich):
* **Zählweise der Fristen (`durchfuehrungsEnde`, `rueckuebereignungsEnde`, `erloeschenFrist`):** Der Text sagt „innerhalb von
  fünf Jahren nach …“ ohne Zählweise. Das Modell rechnet den Jahrestag (`Datum.plusJahre`, 29. Februar wird 28. Februar).
* **Verschiebung von Fristenden (`sicherNach`, `sicherVor`):** Das K-GTG sagt nicht, ob ein Fristende auf einen Samstag, Sonntag oder
  Feiertag rückt. Das Modell nimmt als Obergrenze der Verschiebung sieben Tage an (eigene Rechnung mit `Datum.plusTage`, nicht der
  Kalender aus `Grundlagen/Fristende`). Zwischen dem rechnerischen Ende und diesem Tag ist das Ergebnis `offen`.
* **Frühjahr 2020:** Berührt das Fenster für das Begehren die Zeit vom 22. März bis 30. April 2020, ist nach dem Ende noch
  bis zu 47 Tage `offen` (40 nicht eingerechnete Tage nach dem COVID-19-VwBG und sieben Tage Verschiebung), weil nicht entschieden ist,
  ob das Begehren ein solcher Antrag ist. Die Erlöschensfrist des § 1 Abs 6 ist als Frist des materiellen Rechts ohne Hemmung
  gerechnet (Lesart).
* **Verlängerung (§ 3a Abs 1 zweiter Satz):** Die Verlängerung „höchstens um weitere fünf Jahre“ ist eine Eingabe in ganzen Jahren
  (`verlaengerung`); Werte über fünf wirken wie fünf (`min verlaengerung 5`). Eine Verlängerung in Monaten ist nicht modelliert.
* **Bescheinigung nach § 39 Abs 3 VermG (§ 1 Abs 6 zweiter Teil):** Der Text setzt keine Frist für die Bescheinigung. Fehlt sie,
  ist das Erlöschen `offen`.
* **Alternativen der Buchstaben in § 2 Z 3 (a, b, c):** Der Text verbindet sie nicht ausdrücklich. Das Modell liest sie als
  alternativ (eine genügt), weil die Struktur der Ziffer dafür spricht. Lesart, im Kopf von `z3` ausgewiesen.
* **Ausnahme in § 2 Z 2 (`nurAbstandImBestand`):** Die Ausnahme nimmt den Widerspruch nur dann aus, wenn er allein in der
  Verringerung von Mindestabständen besteht und im vorhandenen Baubestand bereits Abstände verwirklicht sind. Besteht der Widerspruch
  auch in anderem, bleibt Z 2 bestehen. Der Aufrufer gibt die Tatsache als eine Eingabe an.
* **Öffentliche Interessen (§ 2 Z 4):** „sonst öffentliche Interessen … wie solche …“ nennt Raumordnung und Besiedelung als Beispiele.
  Das Feld `oeffentlicheInteressen` ist deshalb eine Wertung für jedes öffentliche Interesse; die Erhöhung der Effektivität der
  Planungsmaßnahmen ist darin enthalten und nicht getrennt modelliert.
* **Begonnene Arbeiten (§ 3a Abs 1):** Ein Anspruch nach Abs 1 entsteht, wenn bis zum Ablauf der Durchführungsfrist nicht begonnen
  wurde. Ein Beginn nach dem Ablauf ändert einen entstandenen Anspruch nach dem Wortlaut nicht; das Modell verlangt deshalb den Beginn
  vor dem Ablauf (`begonnenVorAblauf`). Beginn vor dem Ablauf ergibt `offen` (Abs 3 bei Teilverwendung ist nicht modelliert), nicht `nein`.
* **Lage einer neuen oder verbreiterten Straße (§ 3 Abs 4 bis 8):** Ob auf der anderen Straßenseite Aufschließungsvorteile zu erwarten
  sind, ist eine Wertung des Aufrufers und bestimmt den Fall (`Lage`). Ein Fall, der mehrere Lagen trifft (Abs 8 und Abs 4), ist
  nicht geregelt und wird vom Aufrufer gewählt.
* **Die Flächen (§ 3 Abs 3 bis 8):** Alle Flächen sind ganze Quadratmeter als natürliche Zahlen. Das Aufrunden von Bruchteilen sagt
  der Text nicht; das Modell rundet nicht und verlangt ganze Eingaben.
* **Abs 2 (Voraussetzungen der Grundabtretung):** „verkehrsgerechte Aufschließung … nicht gegeben erscheint“ ist eine Wertung
  (`aufschliessungFehlt`); die Festlegung der Straße ist eine Tatsache (`festgelegt`).
* **Antragsberechtigung (§ 1 Abs 3):** Eigentümer oder Rechtsnachfolger von Todes wegen; keine Eingabe des Modells, weil sie die
  Zulässigkeit des Antrags und nicht die Genehmigung betrifft.

## Geltungsbeginn

Die Regeln gelten für Teilungen nach der geltenden Fassung. Frühere Fassungen von § 1 (LKT12000978, bis 31. Dezember 2013),
§ 2 (LKT40011709, 2017 bis 2021; LKT12000979, 2010 bis 2017) und § 3a (LKT12001273, bis 2013) sind nicht gelesen.
Übergangsrecht im Kopf des RIS-Textes, nicht gerechnet: Für Verfahren, die beim Inkrafttreten der Novelle LGBl Nr 66/2010 anhängig waren, und
für damals noch nicht im Geschäftsregister gespeicherte Pläne gelten §§ 1 und 4 in der älteren Fassung; für Anträge auf Rückübereignung, die
am 1. November 1997 anhängig waren oder binnen sechs Monaten nach der Kundmachung des Gesetzes LGBl Nr 93/1997 anhängig wurden, gelten die Fristen
des § 3a Abs 1 und 3 nicht.
`fassungW` liefert für einen Stichtag vor dem 1. Jänner 2022 `offen`. Die übrigen Funktionen prüfen den Stichtag nicht und rechnen
auch für ältere Daten nach dem geltenden Wortlaut: Wer einen älteren Fall beurteilt, muss zuerst `fassungW` fragen.

## Rechtsprechung

Nicht gelesen und deshalb nicht als Beleg zitiert. Eine Abfrage zu diesem Gesetz ergab Treffer bei VwGH, LVwG und VfGH (darunter
LVwG Kärnten KLVwG-1335/8/2021); keiner ist ausgewertet.

## Befunde

* Die Grenzen der Grundabtretung nach § 3 Abs 3 bis 8 sind ganzzahlig und exakt; Beispiele an der Grenze gibt es für die neue Straße und die Verbreiterung mit Vorteil.
* § 3a: Der Anspruch auf Rückübereignung endet bei fünf Jahren nach dem Ablauf der Durchführungsfrist, die sich um höchstens fünf
  Jahre verlängern lässt. Die Verschiebung dieser Enden ist nicht geregelt und bleibt als Bereich `offen`.

## Nicht modelliert

@nicht-modelliert 10000102/p1/abs3: Antragsberechtigte; betrifft die Zulässigkeit des Antrags, nicht die Genehmigung.
@nicht-modelliert 10000102/p1/abs4/satz1: Form und Inhalt des Antrags; Verfahrensrecht.
@nicht-modelliert 10000102/p1/abs4/satz2: Bestätigung des Planverfassers; Verfahrensrecht.
@nicht-modelliert 10000102/p1/abs5: fehlende Belege nach § 13 Abs 3 AVG; Verfahrensrecht.
@nicht-modelliert 10000102/p2@LKT40015871/z4/litc: weggefallener Buchstabe.
@nicht-modelliert 10000102/p3@LKT12000980/t1/satz1: Überschrift.
@nicht-modelliert 10000102/p3@LKT12000980/abs1/satz1: Auflage der Grundabtretung ist eine Ermessensentscheidung der Gemeinde.
@nicht-modelliert 10000102/p3@LKT12000980/abs1/satz2: Übereignung unentgeltlich und möglichst lastenfrei; Inhalt der Übereignung ohne eigene Rechnung.
@nicht-modelliert 10000102/p3a/abs1/satz3: Pflicht der Gemeinde zur Rückübereignung auf ihre Kosten; Folge des Anspruchs aus Satz 1.
@nicht-modelliert 10000102/p3a/abs1/satz4: Zustand der Rückstellung; Tatfrage.
@nicht-modelliert 10000102/p3a/abs1/satz5: Geldersatz ohne Bemessungsregel.
@nicht-modelliert 10000102/p3a/abs1/satz6: Grundbuch; Aufgabe der Gemeinde.
@nicht-modelliert 10000102/p3a/abs2/satz1: Zuständigkeit der Gemeinde für Streit.
@nicht-modelliert 10000102/p3a/abs2/satz2: Zuständigkeit der Gerichte für vermögensrechtliche Ansprüche.
@nicht-modelliert 10000102/p3a/abs3: Teilverwendung: die Frist beginnt mit Fertigstellung; die Folge ist, dass `rueckuebereignungW` bei Beginn vor dem Ablauf `offen` liefert.
@nicht-modelliert 10000102/p6/t1/satz1: Verweisungsregel.
@nicht-modelliert 10000102/p6/lita: Fassung des LiegTeilG.
@nicht-modelliert 10000102/p6/litb: Fassung des VermG.

* § 5 (eigener Wirkungsbereich der Gemeinde) ist eine Zuständigkeitsregel.

-/
-- Modultabelle: §§ 1 bis 4 Kärntner Grundstücksteilungsgesetz (Genehmigungspflicht, Versagung, Grundabtretung, Erlöschen, Rückübereignung) | `gtg_beispiel_zwanzig_prozent`, `gtg_z4_allein_versagt`

namespace AustrianLawLean.KrntGTG

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-- Geltung der Fassung zum Stichtag: Die Fassung des § 2 gilt seit dem 1. Jänner 2022; für einen früheren Stichtag ist das
Ergebnis `offen`, weil die früheren Fassungen nicht gelesen sind. -/
def fassungW (stichtag : Datum) : Wertung :=
  if (⟨2022, 1, 1⟩ : Datum).le stichtag then .ja else .offen

theorem gtg_fassung_vor_2022 : fassungW ⟨2021, 12, 31⟩ = .offen := by decide

theorem gtg_fassung_ab_2022 : fassungW ⟨2022, 1, 1⟩ = .ja := by decide

/-! ## § 1: Genehmigungspflicht und Ausnahmen -/

/-- Lage des Teilungsfalls nach § 1 Abs 2 (Tatsache, aus dem Verfahren zu entnehmen). -/
inductive Ausnahme where
  /-- Keine der Ausnahmen des § 1 Abs 2 liegt vor. -/
  | keine
  /-- § 1 Abs 2 lit a: im Zuge eines Enteignungsverfahrens zugunsten einer Gebietskörperschaft. -/
  | enteignung
  /-- § 1 Abs 2 lit b: im Zuge eines Agrarverfahrens. -/
  | agrarverfahren
  /-- § 1 Abs 2 lit c: Anmeldungsbogen über die Verbücherung von Straßen-, Wege-, Eisenbahn- und Wasserbauanlagen (§§ 15 bis 22 LiegTeilG). -/
  | anmeldungsbogen
  /-- § 1 Abs 2 lit d: Waldflächen im Sinne des § 1 Abs 1 K-LFG 1979. -/
  | waldflaeche
  deriving DecidableEq, Repr

/-- § 1 Abs 2: „Den Bestimmungen dieses Gesetzes unterliegen nicht Teilungen …“. Liegt eine der Ausnahmen vor, gilt das Gesetz nicht.

    @key 10000102/p1/abs2/satz1
    @key 10000102/p1/abs2/lita
    @key 10000102/p1/abs2/litb
    @key 10000102/p1/abs2/litc
    @key 10000102/p1/abs2/litd -/
def unterliegtGesetz : Ausnahme → Bool
  | .keine => true
  | _ => false

/-- Ausgewiesen: Ein Fall unter einer Ausnahme braucht keine Genehmigung nach diesem Gesetz (dieselbe Funktion wie `unterliegtGesetz`).

    @key 10000102/p1/abs1 -/
def brauchtGenehmigung (a : Ausnahme) : Bool := unterliegtGesetz a

theorem gtg_keine_ausnahme_unterliegt : unterliegtGesetz .keine = true := rfl

theorem gtg_enteignung_unterliegt_nicht : unterliegtGesetz .enteignung = false := rfl

/-- § 1 Abs 6 (Erlöschen): Die Frist, bis zu der der Plan grundbücherlich durchgeführt sein muss (drei Jahre nach Rechtskraft). -/
def erloeschenFrist (rechtskraft : Datum) : Datum := rechtskraft.plusJahre 3

/-! ## Fristen: sichere Seite und Verschiebungsbereich -/

/-- Ist der Tag `heute` nach dem Fristende `E` sicher abgelaufen? Bis sieben Tage nach `E` ist das Ergebnis `offen` (Verschiebung). -/
def sicherNach (E heute : Datum) : Wertung :=
  if heute.le E then .nein
  else if heute.le (E.plusTage 7) then .offen
  else .ja

/-- Ist der Tag `heute` innerhalb der Frist mit Ende `E`? Bis sieben Tage nach `E` ist das Ergebnis `offen`, danach `nein`. -/
def sicherVor (E heute : Datum) : Wertung :=
  if heute.le E then .ja
  else if (E.plusTage 7).lt heute then .nein
  else .offen

/-- § 1 Abs 6 erster Teil: Die Genehmigung erlischt, wenn der Plan nicht innerhalb von drei Jahren nach Rechtskraft grundbücherlich
durchgeführt ist. `durchgefuehrtAm` ist der Tag der Durchführung (`none`: bis `heute` nicht durchgeführt). Die Durchführung innerhalb der
Frist verhindert das Erlöschen (`nein`); danach gilt das Erlöschen nach der Lesart der Verschiebung (`offen` bis sieben Tage nach dem Ende,
danach `ja`). Ist bis `heute` nicht durchgeführt, gilt dasselbe für `heute`. -/
def erloeschenGrundbuchW (rechtskraft heute : Datum) (durchgefuehrtAm : Option Datum) : Wertung :=
  let E := erloeschenFrist rechtskraft
  match durchgefuehrtAm with
  | some d => if heute.lt d then nicht (sicherVor E heute) else nicht (sicherVor E d)
  | none => nicht (sicherVor E heute)

/-- § 1 Abs 6 zweiter Teil: „keine Bescheinigung des Vermessungsamtes“. Der Text setzt keine Frist; fehlt die Bescheinigung, ist
der Zeitpunkt des Erlöschens `offen`. -/
def erloeschenBescheinigungW (bescheinigt : Bool) : Wertung :=
  if bescheinigt then .nein else .offen

/-- § 1 Abs 6: Die Genehmigung tritt außer Kraft, wenn einer der beiden Fälle eintritt.

    @key 10000102/p1/abs6 -/
def erloschenW (rechtskraft heute : Datum) (durchgefuehrtAm : Option Datum) (bescheinigt : Bool) : Wertung :=
  oder (erloeschenGrundbuchW rechtskraft heute durchgefuehrtAm) (erloeschenBescheinigungW bescheinigt)

/-- Beispiel: Rechtskraft 1. März 2020, nicht durchgeführt, heute 1. März 2023: die Genehmigung ist noch nicht erloschen. -/
theorem gtg_erloschen_noch_nicht :
    erloeschenGrundbuchW ⟨2020, 3, 1⟩ ⟨2023, 3, 1⟩ none = .nein := by decide

/-- Beispiel: Rechtskraft 1. März 2020, nicht durchgeführt, heute 20. März 2023 (nach dem Verschiebungsbereich): erloschen. -/
theorem gtg_erloschen_nach_frist :
    erloeschenGrundbuchW ⟨2020, 3, 1⟩ ⟨2023, 3, 20⟩ none = .ja := by decide

/-! ## § 2: Versagung der Genehmigung -/

/-- Die Tatsachen und Wertungen, die § 2 Z 1 bis 5 benennt. Jede Voraussetzung ist eine Eingabe; eine Wertung hat keine
Voreinstellung. -/
structure Versagungsfakten where
  /-- § 2 Z 1: Aus Größe, Lage oder Beschaffenheit ist schlüssig anzunehmen, dass eine dem Flächenwidmungsplan widersprechende
  Verwendung eintreten wird (Wertung). -/
  widmungswidrig : Wertung
  /-- § 2 Z 2: Widerspruch zu einem Bebauungsplan (Wertung). -/
  bebauungsplanWiderspruch : Wertung
  /-- § 2 Z 2, Ausnahme: Der Widerspruch besteht allein in der Verringerung von Mindestabständen, und im vorhandenen Baubestand
  sind Abstände bereits verwirklicht, die vom Bebauungsplan abweichen (Tatsache). -/
  nurAbstandImBestand : Bool
  /-- § 2 Z 3: Grundstück ist im Flächenwidmungsplan als Bauland festgelegt (Tatsache). -/
  bauland : Bool
  /-- § 2 Z 3 lit a: bei der Teilung ist nicht auf die künftige Erschließung und Bebauung des gesamten Grundstückes Bedacht genommen (Wertung). -/
  erschliessungUnbedacht : Wertung
  /-- § 2 Z 3 lit b: offensichtlich unbehebbare Hindernisse einer Verbindung mit einer öffentlichen Fahrstraße (Wertung). -/
  hindernisUnbehebbar : Wertung
  /-- § 2 Z 3 lit c: kein rechtswirksamer Bebauungsplan (Tatsache). -/
  keinBebauungsplan : Bool
  /-- § 2 Z 4: öffentliche Interessen stehen entgegen, etwa der Raumordnung oder der Besiedelung (Wertung; die Beispiele sind
  im Kopf erläutert). -/
  oeffentlicheInteressen : Wertung
  /-- § 2 Z 5: Eine befristete Bausperre nach § 46 K-ROG 2021 läuft (Tatsache). -/
  bausperre : Bool
  /-- § 2 Z 5: Die Umsetzung konkreter Planungsabsichten wird wesentlich erschwert oder ihre Wirkungen beeinträchtigt (Wertung). -/
  planungGestoert : Wertung

/-- § 2 Z 1.

    @key 10000102/p2@LKT40015871/t1/satz1
    @key 10000102/p2@LKT40015871/z1 -/
def z1 (f : Versagungsfakten) : Wertung := f.widmungswidrig

/-- § 2 Z 2: Widerspruch zum Bebauungsplan, ausgenommen der Fall, dass er allein in der Verringerung von Mindestabständen im Bestand besteht.

    @key 10000102/p2@LKT40015871/z2 -/
def z2 (f : Versagungsfakten) : Wertung :=
  und f.bebauungsplanWiderspruch (nicht (ofBool f.nurAbstandImBestand))

/-- § 2 Z 3: nur bei Bauland. Die Buchstaben a bis c sind als alternativ gelesen (Lesart, siehe Kopf).

    @key 10000102/p2@LKT40015871/z3/satz1
    @key 10000102/p2@LKT40015871/z3/lita
    @key 10000102/p2@LKT40015871/z3/litb
    @key 10000102/p2@LKT40015871/z3/litc -/
def z3 (f : Versagungsfakten) : Wertung :=
  und (ofBool f.bauland)
    (oder f.erschliessungUnbedacht (oder f.hindernisUnbehebbar (ofBool f.keinBebauungsplan)))

/-- § 2 Z 4.

    @key 10000102/p2@LKT40015871/z4/satz1
    @key 10000102/p2@LKT40015871/z4/lita
    @key 10000102/p2@LKT40015871/z4/litb -/
def z4 (f : Versagungsfakten) : Wertung := f.oeffentlicheInteressen

/-- § 2 Z 5: nur während einer befristeten Bausperre und wenn die Planung wesentlich gestört würde.

    @key 10000102/p2@LKT40015871/z5 -/
def z5 (f : Versagungsfakten) : Wertung :=
  und (ofBool f.bausperre) f.planungGestoert

/-- § 2 (‚ist nicht zu erteilen, wenn …‘): Die Versagung tritt ein, wenn eine der Ziffern zutrifft. -/
def versagung (f : Versagungsfakten) : Wertung :=
  oder (oder (oder (oder (z1 f) (z2 f)) (z3 f)) (z4 f)) (z5 f)

/-- Kein Versagungsgrund nach § 2 (Gegenstück zu `versagung`); Antragsberechtigung, Form und Auflagen sind damit nicht geprüft. -/
def erteilbar (f : Versagungsfakten) : Wertung := nicht (versagung f)

/-- § 2 Z 2 Ausnahme: Besteht der Widerspruch allein in der Verringerung im Bestand, kann Z 2 die Versagung nicht tragen. -/
theorem gtg_z2_ausnahme_nein (f : Versagungsfakten) (h : f.nurAbstandImBestand = true) : z2 f = .nein := by
  unfold z2
  rw [h]
  cases f.bebauungsplanWiderspruch <;> rfl

/-- Ohne Bauland scheidet Z 3 aus, gleichgültig welche Wertungen der Buchstaben a bis c gelten. -/
theorem gtg_z3_ohne_bauland (f : Versagungsfakten) (h : f.bauland = false) : z3 f = .nein := by
  unfold z3
  rw [h]
  rfl

/-- Kleene-Hilfssatz: Ein `ja` rechts macht ein `oder` zu `ja`. -/
theorem gtg_oder_ja_rechts (x : Wertung) : oder x .ja = .ja := by
  cases x <;> rfl

/-- § 2 Z 4 allein: Steht ein öffentliches Interesse fest entgegen, ist die Versagung `ja`, auch wenn die übrigen Ziffern offen sind. -/
theorem gtg_z4_allein_versagt (f : Versagungsfakten) (h : f.oeffentlicheInteressen = .ja) : versagung f = .ja := by
  unfold versagung z4
  rw [h, gtg_oder_ja_rechts]
  rfl

/-- Beispiel: Nur der Widerspruch zum Bebauungsplan besteht, und er betrifft allein verringerte Abstände im Bestand: keine Versagung nach Z 2. -/
def gtg_muster_abstand : Versagungsfakten :=
  { widmungswidrig := .nein
    bebauungsplanWiderspruch := .ja
    nurAbstandImBestand := true
    bauland := false
    erschliessungUnbedacht := .nein
    hindernisUnbehebbar := .nein
    keinBebauungsplan := false
    oeffentlicheInteressen := .nein
    bausperre := false
    planungGestoert := .nein }

theorem gtg_muster_abstand_z2 : z2 gtg_muster_abstand = .nein :=
  gtg_z2_ausnahme_nein gtg_muster_abstand rfl

/-- Ein Antrag, gegen den kein Versagungsgrund spricht. -/
def gtg_muster_keinGrund : Versagungsfakten :=
  { gtg_muster_abstand with bebauungsplanWiderspruch := .nein }

/-! ## § 3: Grundabtretung -/

/-- Lage der neuen oder verbreiterten Straße (§ 3 Abs 4 bis 8). Der Aufrufer bestimmt, welcher Fall vorliegt. -/
inductive Lage where
  /-- Abs 4: neue Straße, Aufschließungsvorteile auch für die Grundstücke auf der anderen Seite. -/
  | neuMitVorteil
  /-- Abs 5: zu verbreiternde Straße, Aufschließungsvorteile auch auf der anderen Seite. -/
  | verbreiterungMitVorteil
  /-- Abs 6: neue Straße, keine Aufschließungsvorteile auf der anderen Seite. -/
  | neuOhneVorteil
  /-- Abs 7: zu verbreiternde Straße, keine Aufschließungsvorteile auf der anderen Seite. -/
  | verbreiterungOhneVorteil
  /-- Abs 8: neue Straße durchschneidet das Grundstück. -/
  | durchschneidet
  deriving DecidableEq, Repr

/-- Ist die Straße neu anzulegen (§ 3 Abs 2 zweiter Satz gilt nur für neue Straßen)? -/
def Lage.neu : Lage → Bool
  | .neuMitVorteil => true
  | .neuOhneVorteil => true
  | .durchschneidet => true
  | _ => false

/-- Die Flächen eines Teilungsfalls, alle in ganzen Quadratmetern. -/
structure Flaechen where
  /-- Fläche des zu teilenden Grundstückes (Bezugsgröße des Abs 3). -/
  grundstueck : Nat
  /-- Abs 4: Ausmaß bis zur Achse der neuen Straße. -/
  bisAchse : Nat
  /-- Abs 5 und Abs 7: notwendige Verbreiterung im Bereich des zu teilenden Grundstückes. -/
  verbreiterung : Nat
  /-- Abs 6 und Abs 8: ganze Breite der Straße im Bereich des zu teilenden Grundstückes. -/
  ganzeBreite : Nat

/-- § 3 Abs 3: Ausmaß „bis zu höchstens 20 v. H. des zu teilenden Grundstückes“, ganzzahlig: `5 · a ≤ g`.

    @key 10000102/p3@LKT12000980/abs3 -/
def imRahmen (f : Flaechen) (a : Nat) : Bool := decide (5 * a ≤ f.grundstueck)

/-- § 3 Abs 4 bis 8: die Obergrenze je Lage, ganzzahlig und ohne Rundung.

    @key 10000102/p3@LKT12000980/abs4
    @key 10000102/p3@LKT12000980/abs5
    @key 10000102/p3@LKT12000980/abs6
    @key 10000102/p3@LKT12000980/abs7
    @key 10000102/p3@LKT12000980/abs8 -/
def lageGrenze : Lage → Flaechen → Nat → Bool
  | .neuMitVorteil, f, a => decide (a ≤ f.bisAchse)
  | .verbreiterungMitVorteil, f, a => decide (2 * a ≤ f.verbreiterung)
  | .neuOhneVorteil, f, a => decide (a ≤ f.ganzeBreite)
  | .verbreiterungOhneVorteil, f, a => decide (a ≤ f.verbreiterung)
  | .durchschneidet, f, a => decide (a ≤ f.ganzeBreite)

/-- § 3 Abs 2 (Voraussetzungen): Die Grundabtretung setzt voraus, dass eine verkehrsgerechte Aufschließung nicht gegeben erscheint
(Wertung `aufschliessungFehlt`); für neue Straßen zusätzlich, dass sie im Flächenwidmungsplan, Bebauungsplan oder nach § 11
K-StrG 1991 als öffentliche Straßen festgelegt sind (Tatsache `festgelegt`, eine Eingabe, die die drei Fälle zusammenfasst).

    @key 10000102/p3@LKT12000980/abs2/satz1
    @key 10000102/p3@LKT12000980/abs2/satz2
    @key 10000102/p3@LKT12000980/abs2/lita
    @key 10000102/p3@LKT12000980/abs2/litb
    @key 10000102/p3@LKT12000980/abs2/litc -/
def abs2W (l : Lage) (festgelegt : Bool) (aufschliessungFehlt : Wertung) : Wertung :=
  und aufschliessungFehlt (ofBool (!l.neu || festgelegt))

/-- Die Grundabtretung nach § 3 insgesamt: Abs 2, Abs 3 und die Obergrenze der Lage. -/
def abtretungW (l : Lage) (f : Flaechen) (a : Nat) (festgelegt : Bool) (aufschliessungFehlt : Wertung) : Wertung :=
  und (abs2W l festgelegt aufschliessungFehlt)
    (und (ofBool (imRahmen f a)) (ofBool (lageGrenze l f a)))

/-- Beispiel: Grundstück 100 m², neue Straße mit Vorteil bis zur Achse 10 m². Zehn m² sind zulässig, elf nicht (Abs 4). -/
def gtg_beispielFlaechen : Flaechen := { grundstueck := 100, bisAchse := 10, verbreiterung := 0, ganzeBreite := 30 }

theorem gtg_beispiel_achse_zehn : lageGrenze .neuMitVorteil gtg_beispielFlaechen 10 = true := by decide
theorem gtg_beispiel_achse_elf : lageGrenze .neuMitVorteil gtg_beispielFlaechen 11 = false := by decide

/-- Zwanzig-Prozent-Grenze: 20 m² sind bei 100 m² zulässig, 21 m² nicht (Abs 3). -/
theorem gtg_beispiel_zwanzig_prozent : imRahmen gtg_beispielFlaechen 20 = true ∧ imRahmen gtg_beispielFlaechen 21 = false := by
  decide

/-- Abs 5: Bei einer Verbreiterung von zehn m² höchstens fünf m² (Hälfte), sechs m² nicht. -/
theorem gtg_beispiel_verbreiterung_halb :
    lageGrenze .verbreiterungMitVorteil { gtg_beispielFlaechen with verbreiterung := 10 } 5 = true ∧
    lageGrenze .verbreiterungMitVorteil { gtg_beispielFlaechen with verbreiterung := 10 } 6 = false := by
  decide

/-- Feststehend schlägt offen: Eine neue Straße ohne Festlegung scheidet aus, auch wenn die Wertung offen ist. -/
theorem gtg_abs2_ohne_festlegung_nein (l : Lage) (h : l.neu = true) (w : Wertung) : abs2W l false w = .nein := by
  cases l <;> simp [Lage.neu] at h <;> cases w <;> simp [abs2W, und, ofBool, Lage.neu]

/-- Ausgewiesen (entfaltet nur `imRahmen`): Eine nach Abs 3 zulässige Abtretung beträgt höchstens zwanzig Prozent des Grundstückes. -/
theorem gtg_abtretung_hoechstens_zwanzig (f : Flaechen) (a : Nat) (h : imRahmen f a = true) :
    5 * a ≤ f.grundstueck := by
  simpa [imRahmen] using h

/-- Beispiel zu Abs 4 bei festgelegter Straße und fehlender Aufschließung: 10 m² bis zur Achse dürfen aufgetragen werden, 11 m² nicht,
obwohl der Zwanzig-Prozent-Rahmen 20 m² zuließe. -/
theorem gtg_beispiel_abtretung_achse :
    abtretungW .neuMitVorteil gtg_beispielFlaechen 10 true .ja = .ja ∧
    abtretungW .neuMitVorteil gtg_beispielFlaechen 11 true .ja = .nein := by decide

/-! ## § 3a: Rückübereignung -/

/-- Ende der Durchführungsfrist (§ 3a Abs 1 erster Satz): fünf Jahre nach Rechtskraft, verlängerbar um höchstens fünf Jahre durch
Bescheid. Die Verlängerung ist eine Eingabe in Jahren; über fünf Jahre hinaus wirkt sie nicht.

    @key 10000102/p3a/abs1/satz2 -/
def durchfuehrungsEnde (rechtskraft : Datum) (verlaengerung : Nat) : Datum :=
  rechtskraft.plusJahre (5 + min verlaengerung 5)

/-- Ende des Zeitraums, binnen dessen die Rückübereignung zu begehren ist (§ 3a Abs 1): fünf Jahre nach Ablauf der Durchführungsfrist. -/
def rueckuebereignungsEnde (rechtskraft : Datum) (verlaengerung : Nat) : Datum :=
  (durchfuehrungsEnde rechtskraft verlaengerung).plusJahre 5

/-- § 3a Abs 1: Der Anspruch besteht, wenn bis zum Ablauf der Durchführungsfrist nicht begonnen wurde (`begonnenVorAblauf = false`),
und `heute` liegt nach dem Ablauf und binnen fünf Jahren danach. Beginn vor dem Ablauf: `offen`, weil Abs 3 (Teilverwendung) nicht
modelliert ist.

    @key 10000102/p3a/abs1/satz1 -/
def rueckuebereignungW (begonnenVorAblauf : Bool) (rechtskraft heute : Datum) (verlaengerung : Nat) : Wertung :=
  if begonnenVorAblauf then .offen
  else
    let anfang := durchfuehrungsEnde rechtskraft verlaengerung
    let ende := rueckuebereignungsEnde rechtskraft verlaengerung
    let beruehrt2020 : Bool := anfang.le ⟨2020, 4, 30⟩ && Datum.le ⟨2020, 3, 22⟩ ende
    let bisEnde : Wertung :=
      if beruehrt2020 && ende.lt heute && heute.le (ende.plusTage 47) then .offen else sicherVor ende heute
    und (sicherNach anfang heute) bisEnde

/-- Beispiel: Rechtskraft am 1. März 2020, ohne Verlängerung. Durchführungsfrist bis 1. März 2025, Zeitraum bis 1. März 2030. -/
theorem gtg_beispiel_rueckuebereignung_ja :
    rueckuebereignungW false ⟨2020, 3, 1⟩ ⟨2025, 6, 1⟩ 0 = .ja := by decide

/-- Vor dem Ablauf der Durchführungsfrist (hier am 1. Februar 2025) gibt es noch keinen Anspruch. -/
theorem gtg_beispiel_rueckuebereignung_vor_ablauf :
    rueckuebereignungW false ⟨2020, 3, 1⟩ ⟨2025, 2, 1⟩ 0 = .nein := by decide

/-- Drei Tage nach dem Ablauf (4. März 2025) liegt noch in den sieben Tagen, die das Modell für eine Verschiebung offen lässt. -/
theorem gtg_beispiel_rueckuebereignung_verschiebung :
    rueckuebereignungW false ⟨2020, 3, 1⟩ ⟨2025, 3, 4⟩ 0 = .offen := by decide

/-- Beginn vor dem Ablauf schließt den Anspruch nach Abs 1 nicht mit `nein` aus, sondern lässt ihn `offen` (Abs 3). -/
theorem gtg_begonnen_offen (rk heute : Datum) (v : Nat) : rueckuebereignungW true rk heute v = .offen := by
  simp [rueckuebereignungW]

/-- Nach dem Zeitraum (hier am 1. Jänner 2031) ist der Anspruch erloschen. -/
theorem gtg_beispiel_rueckuebereignung_abgelaufen :
    rueckuebereignungW false ⟨2020, 3, 1⟩ ⟨2031, 1, 1⟩ 0 = .nein := by decide

/-- Eine Verlängerung um fünf Jahre schiebt den Beginn des Anspruchs um fünf Jahre hinaus: Am 1. Juni 2026 ist mit Verlängerung
noch kein Anspruch da. -/
theorem gtg_beispiel_rueckuebereignung_verlaengert :
    rueckuebereignungW false ⟨2020, 3, 1⟩ ⟨2026, 6, 1⟩ 5 = .nein := by decide

/-- Fristende 1. März 2024, das Fenster berührt das Frühjahr 2020: am 1. April 2024 `offen`, am 1. Juni 2024 `nein`. -/
theorem gtg_beispiel_rueckuebereignung_2020 :
    rueckuebereignungW false ⟨2014, 3, 1⟩ ⟨2024, 4, 1⟩ 0 = .offen ∧
    rueckuebereignungW false ⟨2014, 3, 1⟩ ⟨2024, 6, 1⟩ 0 = .nein := by decide

example : erloschenW ⟨2027, 3, 1⟩ ⟨2028, 1, 1⟩ (some ⟨2027, 6, 1⟩) true = .nein := by decide
example : erteilbar gtg_muster_keinGrund = .ja := by decide

/-! ## § 4: Grundbuch -/

/-- § 4: „Die grundbücherliche Einverleibung einer Teilung ist nur zulässig, wenn die Teilung genehmigt wurde.“ Die Genehmigung ist
notwendige Bedingung. Ohne Genehmigung und mit Genehmigungspflicht: `nein`. Ist die Genehmigung nicht nötig (§ 1 Abs 2), regelt § 4
den Fall nicht: `offen`.

    @key 10000102/p4/t1 -/
def einverleibungW (genehmigt : Bool) (a : Ausnahme) : Wertung :=
  if genehmigt then .offen
  else if brauchtGenehmigung a then .nein
  else .offen

theorem gtg_einverleibung_ohne_genehmigung : einverleibungW false .keine = .nein := by decide

theorem gtg_einverleibung_ausnahme_offen : einverleibungW false .enteignung = .offen := by decide

end AustrianLawLean.KrntGTG
