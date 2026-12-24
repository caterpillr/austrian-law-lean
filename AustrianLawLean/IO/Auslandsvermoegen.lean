import AustrianLawLean.IO.AuskunftSchuldner
import AustrianLawLean.IO.InsolvenzAnwendbaresRecht
import AustrianLawLean.IO.Verteilung

/-!
# Österreichische Insolvenz mit Vermögen im Ausland (§§ 236 bis 239 IO)

Fassung: RIS, Insolvenzordnung (Gesetzesnummer `10001736`), geltende Fassung am 24. Dezember 2026, CC BY 4.0. § 236 (`NOR40118537`), § 237 (`NOR40194038`), § 238 (`NOR40166914`), § 239 (`NOR40118540`).

Benachbarte Bestimmungen, hier nur als Eingabe oder Rechengröße: Anmeldung der Forderungen (§ 102) in `IO.Forderungsanmeldung`, Haft und Vorführung (§ 101) in `IO.AuskunftSchuldner`, Verteilung nach einer Quote im Ausland (§ 128 Abs 2a) in `IO.Verteilung`, Pfand und Eigentumsvorbehalt im Ausland (§§ 222, 224) in `IO.InsolvenzAnwendbaresRecht`, internationale Zuständigkeit für Banken und Versicherungen (§ 244) in `IO.InsolvenzBanken`.

Diese Paragraphen gelten, wenn die europäische Insolvenzverordnung (EuInsVO) nicht gilt.

* **§ 236:** Jeder Gläubiger kann seine Forderung anmelden, auch aus dem Ausland.
* **§ 237 Abs 1:** Eine österreichische Insolvenz erfasst „auch“ das „im Ausland gelegene“ Vermögen. Ausgenommen ist es nur, wenn drei Dinge zusammenkommen: Der Mittelpunkt der Interessen „liegt in einem anderen Staat“, dort läuft ein Insolvenzverfahren, und dieses Verfahren bezieht das Vermögen ein.
* **§ 237 Abs 2:** Der Schuldner muss dem Verwalter bei der Verwertung helfen. „§ 101 ist anzuwenden“, das Gericht kann also Haft verhängen.
* **§ 237 Abs 3:** Wer als Gläubiger nach der Eröffnung auf das Vermögen im Ausland greift, muss „das Erlangte“ herausgeben, abzüglich der notwendigen Kosten.
* **§ 238:** Der Verwalter kann Vertreter für das Ausland bestellen.
* **§ 239:** Gericht oder Verwalter müssen den ausländischen Verwalter „unverzüglich“ informieren, seine Vorschläge anhören und ihm einen Sanierungsplan zur Stellungnahme schicken.

## Rechtsprechung

Abfrage am 24. Dezember 2026 nach Norm (Justiz, VwGH, VfGH), IO/KO: §§ 236 bis 239 je 0. Dazu Suche in den Entscheidungstexten. Das Gesetz hieß bis 30. Juni 2010 Konkursordnung (KO). Im Volltext gelesen: 8 Ob 129/24i, 14 Os 167/13k, 15 Os 176/11p, OLG Wien 6 R 162/25z.

* **OGH 8 Ob 129/24i** (2024): § 236 stellt nur klar, dass ausländische Gläubiger gleich behandelt werden. Sie können auch die Eröffnung beantragen.
* **OGH 15 Os 176/11p** (2012, Strafsache, nebenbei gesagt): Nach § 237 erstreckt sich die österreichische Insolvenz grundsätzlich auch auf Vermögen im Ausland. In **14 Os 167/13k** (2014, Strafsache) verweist der OGH auf § 237, weist den Einwand, ausländisches Vermögen sei nicht erfasst, aber schon aus Verfahrensgründen zurück. Eine tragende Entscheidung dazu ist nicht gefunden.
* **OLG Wien 6 R 162/25z** (2025, russisches Verfahren): Auch für den ausländischen Verwalter läuft die Rekursfrist ab der Bekanntmachung, außer die Einsicht in die Insolvenzdatei war ihm tatsächlich unmöglich (Art 6 EMRK). Nebenbei gesagt: § 239 Abs 1 verpflichtet das Gericht nicht, ihn von der Eröffnung einzeln zu verständigen.

**Materialien** (Auslegungshilfe): ErläutRV 33 BlgNR XXII. GP: Die frühere Rechtsprechung (7 Ob 663/85) nahm Vermögen im Ausland aus. Seit 2003 ist es erfasst, egal nach welchem Punkt des § 63 das Gericht zuständig ist. Der Schuldner muss dem Verwalter etwa eine Vollmacht geben. Wer in einer ausländischen Insolvenz eine Quote bekommen hat, behält sie, sie wird ihm aber angerechnet. ErläutRV 1588 BlgNR XXV. GP: Der Verweis auf § 101 stellt nur klar, was schon galt.

## Befunde

* **Das Ferienhaus im Ausland gehört dazu** (`io_auslandsvermoegen_umfang`), solange nicht dort das Hauptverfahren läuft.
* **Schneller sein lohnt sich nicht** (`io_auslandsvermoegen_herausgabe`): Wer im Ausland pfändet, während in Österreich die Insolvenz läuft, darf nur seine notwendigen Kosten behalten.
* **Die Quote aus dem Ausland bleibt, zählt aber mit** (`io_auslandsvermoegen_quote`).

## Auslegung

* **Erfasst das österreichische Verfahren das Vermögen nicht** (Abs 1 Z 1 bis 3), verlangt das Modell auch keine Mitwirkung und keine Herausgabe.
* **Weigerung, eine Vollmacht zu geben:** § 101 spricht von der Pflicht zur Auskunft. Weil § 237 Abs 2 ihn für anwendbar erklärt, setzt das Modell die verweigerte Mitwirkung an deren Stelle: Haft gibt es, wenn die Weigerung beharrlich ist und keinen hinreichenden Grund hat. Unabhängig davon genügt, dass Haft zur Sicherung der Masse oder gegen schädliche Umtriebe notwendig ist (§ 101 Abs 1). Ist das Vermögen nicht erfasst, sagt § 237 zur Haft nichts.
* **Kosten über dem Erlös:** Dann ist nichts herauszugeben. Zurück bekommt der Gläubiger den Fehlbetrag nach § 237 nicht.

## Zeitlicher Bereich

* §§ 236 bis 239 gelten für Verfahren, die nach dem 30. Juni 2003 eröffnet wurden (Art VI BGBl I 36/2003, `NOR40041896`). Die Funktionen fragen das nicht ab, sie setzen ein solches Verfahren voraus. Der Verweis auf § 101 steht seit 1. August 2017 im Gesetz, nach den Materialien nur zur Klarstellung.

## Nicht modelliert

* Welches Vermögen das ausländische Verfahren einbezieht, wie der Verwalter im Ausland zu seinem Recht kommt und wer dort Vertreter sein kann.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 236 bis 239 IO (Auslandsvermögen in der österreichischen Insolvenz: Umfang, Mitwirkung, Herausgabe, Zusammenarbeit), OGH 8 Ob 129/24i, 14 Os 167/13k, OLG Wien 6 R 162/25z | `io_auslandsvermoegen_umfang`, `io_auslandsvermoegen_mitwirkung`, `io_auslandsvermoegen_herausgabe`, `io_auslandsvermoegen_nie_mehr_als_erlangt`, `io_auslandsvermoegen_quote`, `io_auslandsverwalter_information`

namespace AustrianLawLean.IO.Auslandsvermoegen

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.IO.InsolvenzAnwendbaresRecht (Recht)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)
open AustrianLawLean.ZPO.Revisionszulaessigkeit502 (folgeWenn)

/-! ## Umfang (§ 237 Abs 1) -/

/-- Ein Vermögen im Ausland und der Staat, in dem der Schuldner den Mittelpunkt seiner Interessen haben könnte. -/
structure Ausland where
  /-- Der Mittelpunkt der hauptsächlichen Interessen liegt in einem anderen Staat als Österreich. -/
  mittelpunktDort : Wertung
  /-- In diesem Staat wurde ein Insolvenzverfahren eröffnet. -/
  verfahrenDort : Wertung
  /-- Dieses Verfahren bezieht das Vermögen ein. -/
  einbezogen : Wertung
  deriving DecidableEq, Repr

/-- § 237 Abs 1: Erfasst die österreichische Insolvenz das Vermögen im Ausland?
    * @key p237/abs1/satz1
    * @key p237/abs1/z1
    * @key p237/abs1/z2
    * @key p237/abs1/z3
    * @nicht-modelliert p236/t1: Jeder Gläubiger kann anmelden, egal woher er kommt.
    * @nicht-modelliert p238/t1: Der Verwalter kann Vertreter für das Ausland bestellen. -/
def Ausland.erfasst (a : Ausland) : Wertung := (a.mittelpunktDort.und (a.verfahrenDort.und a.einbezogen)).nicht

/-- Ein Wiener mit Haus in Montenegro: Es gehört zur Masse. Nur wenn sein Lebensmittelpunkt dort ist und dort schon ein Verfahren über das Haus läuft, nicht. -/
theorem io_auslandsvermoegen_umfang :
    (⟨.nein, .nein, .nein⟩ : Ausland).erfasst = .ja ∧ (⟨.ja, .ja, .ja⟩ : Ausland).erfasst = .nein ∧ (⟨.ja, .nein, .nein⟩ : Ausland).erfasst = .ja ∧ (⟨.ja, .ja, .nein⟩ : Ausland).erfasst = .ja ∧ (⟨.nein, .ja, .ja⟩ : Ausland).erfasst = .ja ∧ (⟨.offen, .ja, .ja⟩ : Ausland).erfasst = .offen := by
  decide

/-! ## Mitwirkung (§ 237 Abs 2) -/

/-- § 237 Abs 2 mit § 101: Darf das Gericht den Schuldner in Haft nehmen, weil er bei der Verwertung nicht mitwirkt, etwa dem Verwalter keine Vollmacht gibt, oder weil sonst Vermögen verschwindet? `sicherungNotwendig`: Haft ist notwendig, um die Masse zu sichern oder schädliche Umtriebe zu verhindern. Bei Vermögen, das nicht erfasst ist, gilt § 237 Abs 2 nicht.
    * @key p237/abs2/satz1
    * @key p237/abs2/satz2 -/
def Ausland.haft (a : Ausland) (verweigert beharrlich grund sicherungNotwendig : Wertung) : Ausgang := match a.erfasst with
  | .ja => AuskunftSchuldner.haft ⟨verweigert, beharrlich, grund, .nein, sicherungNotwendig⟩
  | .nein => .nichtGeregelt
  | .offen => .offen

/-- Wer die Vollmacht für das Konto in Dubai trotz Aufforderungen verweigert, riskiert Haft. Ein einmaliges Zögern genügt nicht, und ein guter Grund schützt. Räumt der Schuldner das Konto gerade leer, ist Haft auch ohne beharrliche Weigerung möglich. -/
theorem io_auslandsvermoegen_mitwirkung :
    let a : Ausland := ⟨.nein, .nein, .nein⟩
    a.haft .ja .ja .nein .nein = .besteht ∧ a.haft .ja .nein .nein .nein = .ausgeschlossen ∧ a.haft .ja .ja .ja .nein = .ausgeschlossen ∧ a.haft .nein .ja .nein .nein = .ausgeschlossen ∧ a.haft .ja .nein .nein .ja = .besteht ∧ a.haft .ja .nein .nein .offen = .offen ∧ (⟨.ja, .ja, .ja⟩ : Ausland).haft .ja .ja .nein .ja = .nichtGeregelt ∧ (⟨.ja, .ja, .offen⟩ : Ausland).haft .ja .ja .nein .nein = .offen := by
  decide

/-! ## Herausgabe (§ 237 Abs 3) -/

/-- Wie der Gläubiger im Ausland zu Geld gekommen ist. -/
inductive Weg where
  /-- Er hat selbst verwertet, etwa durch eine Pfändung. -/
  | verwertung
  /-- Er hat ein Recht an einer Sache genutzt, die bei der Eröffnung in einem anderen Staat war (§ 222). -/
  | sicherheit (r : Recht)
  /-- Er hat seine Rechte aus einem Eigentumsvorbehalt genutzt; die Sache war bei der Eröffnung in einem anderen Staat (§ 224). -/
  | eigentumsvorbehalt
  /-- Er hat in einem ausländischen Insolvenzverfahren eine Quote bekommen. -/
  | quote
  deriving DecidableEq, Repr

/-- § 237 Abs 3 mit §§ 222, 224: Darf der Gläubiger das Erlangte behalten? -/
def Weg.darfBehalten : Weg → Bool
  | .verwertung => false
  | .sicherheit r => r.dinglich
  | .eigentumsvorbehalt | .quote => true

/-- § 237 Abs 3: Wie viel muss er an die Masse herausgeben, in Cent? `nachEroeffnung`: Er hat es nach der Eröffnung bekommen. `kosten`: was er zur Rechtsverfolgung aufwenden musste, soweit es notwendig war. `none`: Es ist nicht geklärt, ob das Vermögen erfasst ist.
    * @key p237/abs3 -/
def Ausland.herausgeben (a : Ausland) (w : Weg) (nachEroeffnung : Bool) (erlangt kosten : Nat) : Option Nat :=
  if w.darfBehalten || !nachEroeffnung then some 0 else match a.erfasst with
    | .ja => some (erlangt - kosten)
    | .nein => some 0
    | .offen => none

/-- 10.000 Euro aus einer Pfändung in der Schweiz, 1.500 Euro notwendige Kosten: 8.500 Euro gehen an die Masse. Mit einem Pfandrecht darf der Gläubiger alles behalten, ebenso, was er vor der Eröffnung bekommen hat. -/
theorem io_auslandsvermoegen_herausgabe :
    let a : Ausland := ⟨.nein, .nein, .nein⟩
    a.herausgeben .verwertung true 1000000 150000 = some 850000 ∧ a.herausgeben .verwertung true 100000 150000 = some 0 ∧ a.herausgeben .verwertung false 1000000 150000 = some 0 ∧ a.herausgeben (.sicherheit .verwerten) true 1000000 150000 = some 0 ∧ a.herausgeben (.sicherheit .nurForderung) true 1000000 150000 = some 850000 ∧ a.herausgeben .eigentumsvorbehalt true 1000000 150000 = some 0 ∧ a.herausgeben .quote true 1000000 0 = some 0 ∧
    (⟨.ja, .ja, .ja⟩ : Ausland).herausgeben .verwertung true 1000000 150000 = some 0 ∧ (⟨.ja, .ja, .offen⟩ : Ausland).herausgeben .verwertung true 1000000 150000 = none := by
  decide

/-- Nie muss er mehr herausgeben, als er bekommen hat. -/
theorem io_auslandsvermoegen_nie_mehr_als_erlangt (a : Ausland) (w : Weg) (n : Bool) (erlangt kosten x : Nat) (h : a.herausgeben w n erlangt kosten = some x) : x ≤ erlangt := by
  unfold Ausland.herausgeben at h
  split at h
  · simp at h; omega
  · split at h <;> simp at h <;> omega

/-- Zwei Gläubiger mit je 10.000 Euro. Der eine hat in der Schweiz schon 1.000 Euro Quote bekommen und darf sie behalten. Aus 3.000 Euro österreichischer Masse bekommt er deshalb nur 1.000, der andere 2.000 Euro. -/
theorem io_auslandsvermoegen_quote :
    (⟨.nein, .nein, .nein⟩ : Ausland).herausgeben .quote true 100000 0 = some 0 ∧ Verteilung.mitVorherigerQuote 300000 [⟨1000000, 100000⟩, ⟨1000000, 0⟩] = [100000, 200000] := by
  decide

/-! ## Zusammenarbeit (§ 239) -/

/-- Was der ausländische Verwalter erfahren oder bekommen soll. -/
inductive Mitteilung where
  /-- Ein Umstand. `bedeutung`: Er kann für das ausländische Verfahren wichtig sein. -/
  | umstand (bedeutung : Wertung)
  /-- Die Gelegenheit, Vorschläge zur Verwertung des Vermögens in Österreich zu machen. -/
  | vorschlaege
  /-- Ein Sanierungsplan zur Stellungnahme. -/
  | sanierungsplan
  /-- Der Beschluss über die Eröffnung in Österreich, einzeln zugestellt. -/
  | eroeffnungsbeschluss
  deriving DecidableEq, Repr

/-- § 239 mit OLG Wien 6 R 162/25z: Verlangt § 239 das von Gericht oder Verwalter?
    * @key p239/abs1
    * @key p239/abs2/satz1
    * @key p239/abs2/satz2 -/
def Mitteilung.noetig : Mitteilung → Ausgang
  | .umstand bedeutung => folgeWenn bedeutung
  | .vorschlaege | .sanierungsplan => .besteht
  | .eroeffnungsbeschluss => .nichtGeregelt

/-- Eine eigene Verständigung vom Eröffnungsbeschluss verlangt § 239 nach dem OLG Wien nicht. Die Rekursfrist läuft ab der Bekanntmachung, außer die Einsicht in die Insolvenzdatei war unmöglich. -/
theorem io_auslandsverwalter_information : (Mitteilung.umstand .ja).noetig = .besteht ∧ (Mitteilung.umstand .nein).noetig = .nichtGeregelt ∧ (Mitteilung.umstand .offen).noetig = .offen ∧ Mitteilung.vorschlaege.noetig = .besteht ∧ Mitteilung.sanierungsplan.noetig = .besteht ∧ Mitteilung.eroeffnungsbeschluss.noetig = .nichtGeregelt := by
  decide

end AustrianLawLean.IO.Auslandsvermoegen
