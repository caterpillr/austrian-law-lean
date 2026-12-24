import AustrianLawLean.IO.Unternehmensfortfuehrung

/-!
# Verwaltung und Verkauf der Masse: Äußerung, Mitteilung, Genehmigung, Gehör des Schuldners (§§ 114, 116, 117, 118 IO)

Fassung: RIS, Insolvenzordnung (Gesetzesnummer `10001736`), geltende Fassung am 24. Dezember 2026, CC BY 4.0. § 114 (`NOR40237145`), § 116 (`NOR40118492`), § 117 (`NOR40181497`), § 118 (`NOR40117952`).

Benachbarte Bestimmungen, hier nur als Eingabe oder Rechengröße: § 90 und die Zustimmung nach § 117 Abs 1 in `IO.Glaeubigerausschuss` (`genehmigt`), die Wirkung nach außen (§ 83) in `IO.Verwalterpflichten` (`wirkung`), Rechtsmittel in `IO.AusschussBeschluesse` (`rekurs`).

* **§ 114 Abs 1:** Der Verwalter hat das Vermögen „zu verwalten und zu verwerten“ und Geld, das er für Masseforderungen nicht braucht, „unverzüglich sicher und bestmöglich fruchtbringend anzulegen“. „Bei allen wichtigen Vorkehrungen“ holt er „die Äußerung des Gläubigerausschusses“ ein.
* **§ 116:** Vergleiche, das Anerkenntnis strittiger Ansprüche, Anfechtungsklagen und die Entscheidung über beiderseits offene Verträge teilt er dem Gericht „mindestens acht Tage im Vorhinein“ mit; nicht, „wenn der Wert 100 000 Euro nicht übersteigt“.
* **§ 117 Abs 1:** Das Unternehmen, das gesamte bewegliche Anlage- und Umlaufvermögen und Liegenschaften kann er nur mit „Genehmigung des Gläubigerausschusses und des Insolvenzgerichts“ verkaufen oder verpachten, „ohne Rücksicht auf den Wert“.
* **§ 117 Abs 2 und 3:** Er macht das vorher öffentlich bekannt, „insbesondere durch Aufnahme in die Ediktsdatei für 14 Tage“. Seit Beginn der Bekanntmachung müssen „mindestens 14 Tage, oder wenn bei Aufschub der Genehmigung das Verkaufsobjekt beträchtlich an Wert verlieren würde, acht Tage vergangen“ sein.
* **§ 118:** Der Verwalter gibt dem Schuldner Gelegenheit, sich zu äußern, und meldet das Ergebnis; soweit noch geboten, tut es auch das Gericht.

## Rechtsprechung

Abfrage am 24. Dezember 2026 nach Norm (Justiz), IO/KO: § 114 2/12, § 116 2/25, § 117 3/16, § 118 1/1; VwGH: § 114 20 zur IO (davon die 10 jüngsten gelesen, alle zu Abgaben und Beiträgen), § 116 6 zur IO; VfGH zur IO: je 0. Je Norm sind höchstens die 20 jüngsten Rechtssätze gelesen. Das Gesetz hieß bis 30. Juni 2010 Konkursordnung (KO); Rechtssätze zur KO sind so gekennzeichnet. Im Volltext gelesen: 8 Ob 89/14t, 8 Ob 6/25b, 5 Ob 123/70, 8 Ob 140/99t, 8 Ob 259/00x, 5 Ob 71/06m.

* **OGH 8 Ob 89/14t, RS0129874** (2014): Gibt es keinen Ausschuss, geht seine Äußerungsbefugnis nach § 114 »nicht im Sinn des § 90 Satz 1 IO auf das Insolvenzgericht über«. Der Verwalter kann das Gericht aber um eine Weisung bitten.
* **OGH 8 Ob 6/25b, RS0142719** (2025): Dem Schuldner sind »Informationen über die wesentlichen Punkte des konkret beabsichtigten Geschäfts zu geben«. Nötig ist, dass er »unter Setzung einer Frist zur Äußerung über das konkrete Vorhaben aufgefordert wird«. Hat der Verwalter das versäumt, muss das Gericht den Schuldner hören oder dem Verwalter eine Weisung geben; sonst ist die Genehmigung mangelhaft.
* **OGH RS0065202** (zur KO, zuletzt 2010): Der Schuldner kann die Verletzung seiner Anhörungsrechte »im Rechtsmittelwege geltend machen«.
* **OGH 4 Ob 607/88, RS0065157** (zur KO, 1989): Fehlt die Genehmigung für eine Anfechtungsklage, macht das die Klage »weder unzulässig noch unschlüssig«.
* **OGH 8 Ob 573/78, RS0065178** (zur KO, 1979): Der Ausschuss kann den tatsächlich geschlossenen Vertrag auch nachträglich genehmigen, wenn ihm zuerst ein anderer Inhalt vorlag.
* **OGH 5 Ob 71/06m, RS0120967** (zur KO, zuletzt 2022): Der freihändige Verkauf durch den Verwalter »bewirkt keinen Vorkaufsfall«; das Vorkaufsrecht erlischt »jedenfalls mit der Rechtskraft des Beschlusses über die Genehmigung des Kaufvertrages«.
* **OGH 5 Ob 123/70** (1970) und **8 Ob 140/99t** (1999), beide zu § 116 KO in der Fassung vor dem 1. Juli 2002: Damals musste der Ausschuss solche Geschäfte noch genehmigen, und ohne Ausschuss entschied das Gericht. Als Vergleich zählt auch der außergerichtliche und der über einen Anfechtungsanspruch; das ist auf die heutige Fassung übertragbar.
* **OLG Linz 2 R 178/21s, RL0000217** (2021): Hängt der Verkauf einer Liegenschaft von einem Vergleich im Prüfungsprozess ab, genehmigt das Gericht nur den Verkauf, nicht den Vergleich.

**Materialien** (Auslegungshilfe): ErläutRV 988 BlgNR XXI. GP: Geschäfte unter der Wertgrenze des § 116 bleiben ‚nach § 114‘ Sache des Ausschusses, wenn sie wichtig sind; der Verstoß gegen § 116 wirkt nicht nach außen. Wird in Zeitungen bekannt gemacht, ‚ist eine einmalige Einschaltung ausreichend‘.

## Befunde

* **Drei Stufen der Kontrolle** (`io_verwertung_stufen`): bei wichtigen Schritten fragen, bei großen vorher melden, beim Verkauf des Unternehmens oder einer Liegenschaft um Genehmigung bitten.
* **Ohne Gläubigerausschuss entfällt die erste Stufe** (`io_verwertung_stufen`); das Gericht rückt hier nicht nach.
* **Ein Haus kann nicht über Nacht verkauft werden** (`io_verkauf_wartefrist`): zwei Wochen öffentliche Bekanntmachung sind das Minimum, acht Tage bei drohendem Wertverlust.
* **Der Schuldner muss das konkrete Geschäft kennen** (`io_schuldner_gehoer`), nicht nur, dass verkauft werden soll.

## Auslegung

* **Genehmigung und Wartefrist** (§ 117 Abs 3): „vergangen“ ist die Frist sicher erst am Tag nach ihrem letzten Tag. Für den 14. (oder 8.) Tag selbst ist das Ergebnis `offen`.
* **Ohne Ausschuss bei § 116:** Eine Äußerung, die beizulegen wäre, gibt es dann nicht; die Mitteilung an das Gericht bleibt. 8 Ob 89/14t sagt das nur für § 114; für § 116 ist es daraus gefolgert.
* **Vermieten und Verpachten:** § 117 nennt nur „Verpachtung“; ob eine bloße Vermietung darunter fällt, beantwortet das Modell nicht.
* **Unwesentliche Vorkehrung:** Ob etwas „wichtig“ ist, ist eine Wertung. Bei den Beispielen des Gesetzes ist es das immer.

## Zeitlicher Bereich

* Die Regeln gelten so für Verfahren ab 1. Juli 2010 (§ 273 Abs 1, `NOR40118062`). Der Verweis auf § 189a Z 2 UGB in § 117 Abs 1 Z 1 gilt seit 14. Juni 2016; davor verwies die Bestimmung (`NOR40118493`) auf § 228 HGB. Das heutige System der §§ 116 bis 118 galt schon in der KO für Geschäfte nach dem 30. Juni 2002. Die Funktionen kennen diese Stichtage nicht.

## Nicht modelliert

* Rekurs eines überstimmten Ausschussmitglieds gegen Beschlüsse nach § 117 (RS0065186, zur KO; in `IO.AusschussBeschluesse`). Es muss in der Regel eine bessere Verwertung aufzeigen (RS0107284, zur KO).
* Welche Anlage „sicher und bestmöglich fruchtbringend“ ist, wann ein Teil des Vermögens „für den Betrieb notwendig“ ist, Verkauf an Mitglieder des Ausschusses (in `IO.AusschussBeschluesse`).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 114, 116, 117, 118 IO (Verwaltung und Verkauf der Masse: Äußerung, Mitteilung, Genehmigung, Bekanntmachung, Gehör des Schuldners, Vorkaufsrecht), OGH 8 Ob 89/14t, 8 Ob 6/25b, 5 Ob 71/06m | `io_verwertung_stufen`, `io_masse_geld_anlegen`, `io_mitteilung_frist`, `io_verkauf_wartefrist`, `io_verkauf_genehmigung`, `io_schuldner_gehoer`, `io_vorkaufsrecht_insolvenz`

namespace AustrianLawLean.IO.Verwertungsgeschaefte

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.IO.Glaeubigerausschuss (Vorhaben genehmigt)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)
open AustrianLawLean.ZPO.Revisionszulaessigkeit502 (folgeWenn)

/-! ## Wer mitredet (§§ 114, 116, 117) -/

/-- Was der Verwalter vorhat. -/
inductive Geschaeft where
  /-- § 116 Abs 1 Z 1: ein Vergleich. -/
  | vergleich
  /-- § 116 Abs 1 Z 2: Anerkenntnis eines Aussonderungs-, Absonderungs- oder Aufrechnungsanspruchs oder einer Masseforderung. `strittig`: Der Anspruch ist strittig. -/
  | anerkenntnis (strittig : Bool)
  /-- § 116 Abs 1 Z 3: Anfechtungsklage oder Eintritt in einen anhängigen Anfechtungsprozess. -/
  | anfechtung
  /-- § 116 Abs 1 Z 4: Erfüllung oder Aufhebung eines Vertrags, den beide Seiten noch nicht voll erfüllt haben (§ 21); nicht Miet- und Arbeitsverträge. -/
  | offenerVertrag
  /-- § 117 Abs 1: Verkauf oder Verpachtung; `keines` heißt, dass keiner der drei Fälle vorliegt. -/
  | verkauf (v : Vorhaben)
  /-- § 114 Abs 1: freiwilliger Verkauf anderer beweglicher Sachen. `durchFortfuehrung`: Er gehört zum laufenden Betrieb. -/
  | beweglicheSache (durchFortfuehrung : Bool)
  /-- § 114 Abs 1: Klage auf eine Forderung. `zweifelhaft`: Es ist zweifelhaft, ob sie einbringlich ist. -/
  | forderungsklage (zweifelhaft : Bool)
  /-- § 114 Abs 1: Aufnahme eines Darlehens oder Kredits. -/
  | kredit
  /-- Etwas anderes. -/
  | anderes
  deriving DecidableEq, Repr

/-- Wen der Verwalter vorher einbeziehen muss. -/
inductive Stufe where
  /-- Niemanden. -/
  | allein
  /-- Er holt die Äußerung des Gläubigerausschusses ein. -/
  | aeusserung
  /-- Er teilt es mit dieser Äußerung dem Gericht mindestens acht Tage vorher mit. -/
  | mitteilung
  /-- Ausschuss und Gericht müssen genehmigen. -/
  | genehmigung
  /-- Hängt davon ab, ob die Vorkehrung wichtig ist. -/
  | offen
  deriving DecidableEq, Repr

/-- Fällt das Geschäft unter § 116 Abs 1? -/
def Geschaeft.nach116 : Geschaeft → Bool
  | .vergleich | .anfechtung | .offenerVertrag => true
  | .anerkenntnis strittig => strittig
  | _ => false

/-- Nennt § 114 Abs 1 Satz 3 es ausdrücklich als wichtige Vorkehrung? -/
def Geschaeft.beispiel114 : Geschaeft → Bool
  | .anfechtung | .kredit => true
  | .beweglicheSache durchFortfuehrung => !durchFortfuehrung
  | .forderungsklage zweifelhaft => zweifelhaft
  | _ => false

/-- §§ 114, 116, 117: Wen muss der Verwalter einbeziehen? `wertCent`: Wert des Geschäfts. `wichtig`: Es ist sonst eine wichtige Vorkehrung. `ausschuss`: Ein Gläubigerausschuss ist bestellt (RS0129874).
    * @key p114/abs1/satz3
    * @key p116/abs1/z1
    * @key p116/abs1/z2
    * @key p116/abs1/z3
    * @key p116/abs1/z4
    * @key p116/abs2
    * @key p117/abs1/z1
    * @key p117/abs1/z2
    * @key p117/abs1/z3
    * @nicht-modelliert p114/abs1/satz1: Verwalten und verwerten als allgemeine Aufgabe. -/
def stufe (g : Geschaeft) (wertCent : Nat) (wichtig : Wertung) (ausschuss : Bool) : Stufe :=
  let nach114 : Stufe := if !ausschuss then .allein else match (Wertung.ofBool g.beispiel114).oder wichtig with
    | .ja => .aeusserung
    | .nein => .allein
    | .offen => .offen
  match g with
  | .verkauf .unternehmen | .verkauf .gesamtesVermoegen | .verkauf .liegenschaft => .genehmigung
  | _ => if g.nach116 && decide (10000000 < wertCent) then .mitteilung else nach114

/-- Vergleich über 100.000 Euro: dem Gericht erst ab dem ersten Cent darüber. Liegenschaft: immer Genehmigung. Ohne Ausschuss entscheidet der Verwalter bei den übrigen Vorkehrungen allein. -/
theorem io_verwertung_stufen :
    stufe .vergleich 10000001 .nein true = .mitteilung ∧ stufe .vergleich 10000000 .ja true = .aeusserung ∧ stufe .vergleich 10000000 .nein true = .allein ∧ stufe .vergleich 10000001 .ja false = .mitteilung ∧ stufe (.anerkenntnis true) 20000000 .nein true = .mitteilung ∧ stufe (.anerkenntnis false) 20000000 .nein true = .allein ∧
    stufe .anfechtung 20000000 .nein true = .mitteilung ∧ stufe .anfechtung 500000 .nein true = .aeusserung ∧ stufe .offenerVertrag 20000000 .nein true = .mitteilung ∧ stufe (.verkauf .liegenschaft) 100 .nein true = .genehmigung ∧ stufe (.verkauf .liegenschaft) 100 .nein false = .genehmigung ∧ stufe (.verkauf .unternehmen) 100 .nein true = .genehmigung ∧ stufe (.verkauf .gesamtesVermoegen) 100 .nein true = .genehmigung ∧ stufe (.verkauf .keines) 20000000 .nein true = .allein ∧
    stufe .kredit 100 .nein true = .aeusserung ∧ stufe .kredit 100 .nein false = .allein ∧ stufe (.beweglicheSache false) 100 .nein true = .aeusserung ∧ stufe (.beweglicheSache true) 100 .nein true = .allein ∧ stufe (.forderungsklage true) 100 .nein true = .aeusserung ∧ stufe (.forderungsklage false) 100 .nein true = .allein ∧ stufe .anderes 100 .offen true = .offen ∧ stufe .anderes 100 .ja true = .aeusserung := by
  decide

/-- § 114 Abs 1 Satz 4 und Abs 2: Muss der Schuldner zu einer wichtigen Vorkehrung gehört werden? `rechtzeitigMoeglich`: Es geht noch rechtzeitig. `gestattet`: Das Gericht hat in einem dringenden Fall erlaubt, darauf zu verzichten.
    * @key p114/abs1/satz4
    * @key p114/abs2 -/
def schuldnerVernehmen (rechtzeitigMoeglich : Wertung) (gestattet : Bool) : Ausgang := if gestattet then .nichtGeregelt else folgeWenn rechtzeitigMoeglich

/-- § 114 Abs 1 Satz 2: Welchen Betrag muss der Verwalter anlegen? In Cent.
    * @key p114/abs1/satz2 -/
def anzulegenCent (geld fuerMasseforderungen : Nat) : Nat := geld - fuerMasseforderungen

/-- Von 50.000 Euro werden 20.000 Euro für Masseforderungen gebraucht. -/
theorem io_masse_geld_anlegen :
    anzulegenCent 5000000 2000000 = 3000000 ∧ anzulegenCent 1000000 2000000 = 0 ∧ schuldnerVernehmen .ja false = .besteht ∧ schuldnerVernehmen .ja true = .nichtGeregelt ∧ schuldnerVernehmen .nein false = .nichtGeregelt ∧ schuldnerVernehmen .offen false = .offen := by
  decide

/-- § 116 Abs 1: Ist die Mitteilung früh genug? `aeusserung`: Die Äußerung des Gläubigerausschusses liegt bei; `none`, wenn keiner bestellt ist.
    * @key p116/abs1/satz1 -/
def mitteilungRichtig (mitteilung geschaeft : Datum) (aeusserung : Option Bool) : Bool := Datum.le (mitteilung.plusTage 8) geschaeft && aeusserung.getD true

/-- Mitteilung am 1. Juni 2027: Abschluss ab 9. Juni. -/
theorem io_mitteilung_frist :
    mitteilungRichtig ⟨2027, 6, 1⟩ ⟨2027, 6, 9⟩ (some true) = true ∧ mitteilungRichtig ⟨2027, 6, 1⟩ ⟨2027, 6, 8⟩ (some true) = false ∧ mitteilungRichtig ⟨2027, 6, 1⟩ ⟨2027, 6, 9⟩ (some false) = false ∧ mitteilungRichtig ⟨2027, 6, 1⟩ ⟨2027, 6, 9⟩ none = true := by
  decide +kernel

/-! ## Verkauf mit Genehmigung (§ 117) -/

/-- § 117 Abs 2 und 3: Ist seit Beginn der öffentlichen Bekanntmachung genug Zeit vergangen? `bekannt`: ihr erster Tag, `none`, wenn sie fehlt. `wertverlust`: Bei Aufschub würde das Objekt beträchtlich an Wert verlieren.
    * @key p117/abs2
    * @key p117/abs3 -/
def wartefristVorbei (bekannt : Option Datum) (genehmigung : Datum) (wertverlust : Wertung) : Wertung :=
  match bekannt with
  | none => .nein
  | some b =>
    let vergangen := fun (n : Nat) => if Datum.lt (b.plusTage n) genehmigung then Wertung.ja else if genehmigung = b.plusTage n then .offen else .nein
    (vergangen 14).oder (wertverlust.und (vergangen 8))

/-- Bekannt gemacht am 1. Juni 2027: sicher ab 16. Juni, bei drohendem Wertverlust ab 10. Juni. -/
theorem io_verkauf_wartefrist :
    let w := wartefristVorbei (some ⟨2027, 6, 1⟩)
    w ⟨2027, 6, 14⟩ .nein = .nein ∧ w ⟨2027, 6, 15⟩ .nein = .offen ∧ w ⟨2027, 6, 16⟩ .nein = .ja ∧ w ⟨2027, 6, 8⟩ .ja = .nein ∧ w ⟨2027, 6, 9⟩ .ja = .offen ∧ w ⟨2027, 6, 10⟩ .ja = .ja ∧ w ⟨2027, 6, 10⟩ .offen = .offen ∧ wartefristVorbei none ⟨2027, 9, 1⟩ .ja = .nein := by
  decide +kernel

/-- § 117: Ist der Verkauf oder die Verpachtung ordnungsgemäß genehmigt? Zustimmung wie in `IO.Glaeubigerausschuss.genehmigt`, dazu die Wartefrist. Für `keines` ist nichts zu genehmigen.
    * @key p117/abs1/satz1
    * @key p117/abs1/z1
    * @key p117/abs1/z2
    * @key p117/abs1/z3
    * @key p117/abs3 -/
def ordnungsgemaessGenehmigt (v : Vorhaben) (ausschuss : Option Bool) (gericht : Bool) (bekannt : Option Datum) (genehmigung : Datum) (wertverlust : Wertung) : Wertung :=
  if v = .keines then .ja else (genehmigt v ausschuss gericht).und (wartefristVorbei bekannt genehmigung wertverlust)

/-- Ein Haus: Gericht allein genügt, wenn es keinen Ausschuss gibt; ohne Bekanntmachung genügt auch beides nicht. -/
theorem io_verkauf_genehmigung :
    let o := fun v a g b => ordnungsgemaessGenehmigt v a g b ⟨2027, 6, 16⟩ .nein
    o .liegenschaft none true (some ⟨2027, 6, 1⟩) = .ja ∧ o .liegenschaft (some true) true none = .nein ∧ o .liegenschaft (some false) true (some ⟨2027, 6, 1⟩) = .nein ∧ o .liegenschaft (some true) true (some ⟨2027, 6, 5⟩) = .nein ∧ o .unternehmen none true (some ⟨2027, 6, 1⟩) = .offen ∧ o .unternehmen (some true) true (some ⟨2027, 6, 1⟩) = .ja ∧ o .keines none false none = .ja := by
  decide +kernel

/-! ## Gehör des Schuldners (§ 118) -/

/-- Wie der Verwalter den Schuldner einbezogen hat. -/
structure Anhoerung where
  /-- Er hat ihm die wesentlichen Punkte des konkreten Geschäfts genannt. -/
  wesentlichePunkte : Wertung
  /-- Er hat ihn aufgefordert, sich bis zu einer Frist zu äußern. -/
  aufgefordertMitFrist : Bool
  /-- Er wurde zur Sitzung des Gläubigerausschusses verständigt, mit dem Hinweis, dass er teilnehmen kann (§ 89 Abs 3); `none`: Es gibt keinen Ausschuss. -/
  zurSitzung : Option Bool
  /-- Eine Äußerung war nicht möglich, etwa weil der Aufenthalt unbekannt ist. -/
  hindernis : Wertung
  /-- Er hat das Ergebnis oder das Hindernis dem Ausschuss und dem Gericht mitgeteilt. -/
  gemeldet : Bool
  deriving DecidableEq, Repr

/-- § 118 Abs 1 mit § 89 Abs 3 und 8 Ob 6/25b: Hat der Verwalter den Schuldner bei einem Geschäft nach § 117 richtig einbezogen? Zur Sitzung des Ausschusses ist er auch dann zu verständigen, wenn er sich schon geäußert hat (Rz 17).
    * @key p118/abs1 -/
def Anhoerung.richtig (a : Anhoerung) : Wertung := (Wertung.ofBool a.gemeldet).und (a.hindernis.oder (a.wesentlichePunkte.und (Wertung.ofBool (a.aufgefordertMitFrist && a.zurSitzung.getD true))))

/-- § 118 Abs 2: Muss das Gericht dem Schuldner selbst Gelegenheit zur Äußerung geben, oder den Verwalter dazu anweisen? `rechtzeitigMoeglich`: Es geht noch rechtzeitig. Auch nach richtiger Anhörung kann das Gericht es noch für geboten halten: `sonstGeboten`.
    * @key p118/abs2 -/
def gerichtHoertSchuldner (a : Anhoerung) (rechtzeitigMoeglich sonstGeboten : Wertung) : Ausgang := folgeWenn (rechtzeitigMoeglich.und (a.richtig.nicht.oder sonstGeboten))

/-- Nur eine Kopie des Antrags zu schicken genügt nicht. -/
theorem io_schuldner_gehoer :
    let a : Anhoerung := ⟨.ja, true, some true, .nein, true⟩
    a.richtig = .ja ∧ { a with zurSitzung := none }.richtig = .ja ∧ { a with zurSitzung := some false }.richtig = .nein ∧ { a with aufgefordertMitFrist := false }.richtig = .nein ∧ { a with wesentlichePunkte := .nein }.richtig = .nein ∧ { a with wesentlichePunkte := .offen }.richtig = .offen ∧ { a with gemeldet := false }.richtig = .nein ∧ ({ wesentlichePunkte := .nein, aufgefordertMitFrist := false, zurSitzung := none, hindernis := .ja, gemeldet := true } : Anhoerung).richtig = .ja ∧
    gerichtHoertSchuldner { a with aufgefordertMitFrist := false } .ja .nein = .besteht ∧ gerichtHoertSchuldner { a with aufgefordertMitFrist := false } .nein .nein = .nichtGeregelt ∧ gerichtHoertSchuldner a .ja .nein = .nichtGeregelt ∧ gerichtHoertSchuldner a .ja .ja = .besteht := by
  decide

/-! ## Vorkaufsrecht -/

/-- Wie das Vorkaufsrecht nach dem Verkauf steht. -/
inductive Vorkaufsrecht where
  /-- Es besteht, kann wegen dieses Verkaufs aber nicht ausgeübt werden. -/
  | nichtAusuebbar
  /-- Es ist erloschen. -/
  | erloschen
  deriving DecidableEq, Repr

/-- RS0120967: Was wird aus einem Vorkaufsrecht, wenn der Verwalter freihändig an jemand anderen verkauft? `genehmigungRechtskraeftig`: Der Beschluss über die Genehmigung ist rechtskräftig. -/
def nachFreihandverkauf (genehmigungRechtskraeftig : Bool) : Vorkaufsrecht := if genehmigungRechtskraeftig then .erloschen else .nichtAusuebbar

/-- In keinem Fall kann der Berechtigte einsteigen. -/
theorem io_vorkaufsrecht_insolvenz : nachFreihandverkauf false = .nichtAusuebbar ∧ nachFreihandverkauf true = .erloschen := by
  decide

end AustrianLawLean.IO.Verwertungsgeschaefte
