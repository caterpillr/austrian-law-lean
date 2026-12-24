import AustrianLawLean.IO.Eigenverwaltung
import AustrianLawLean.IO.SanierungsplanUeberwachung
import AustrianLawLean.IO.Verwalterpflichten

/-!
# Der Sanierungsverwalter bei Eigenverwaltung (§§ 172, 176 bis 179 IO)

Fassung: RIS, Insolvenzordnung (Gesetzesnummer `10001736`), geltende Fassung am 24. Dezember 2026, CC BY 4.0. § 172 (`NOR40118006`), § 176 (`NOR40118010`), § 177 (`NOR40118011`), § 178 (`NOR40118012`), § 179 (`NOR40118013`).

Benachbarte Bestimmungen, hier nur als Eingabe oder Rechengröße: was der Schuldner selbst darf (§ 171) in `IO.Eigenverwaltung`, Haftung (§ 81) in `IO.Verwalterpflichten`, Entlohnung (§§ 82 ff) in `IO.Entlohnung`, besondere Geschäfte (§§ 116, 117) in `IO.Verwertungsgeschaefte`, Post des Schuldners (§ 78, `NOR40222709`).

* **§ 172 Abs 1:** Sieben Aufgaben bleiben beim Sanierungsverwalter, darunter Anfechtung, Forderungsprüfung und Verkauf des Unternehmens.
* **§ 172 Abs 2 und 3:** Das Gericht kann dem Schuldner einzelne Handlungen verbieten, „soweit dies notwendig ist, um Nachteile für die Gläubiger zu vermeiden“. „In dringenden Fällen“ kann es der Sanierungsverwalter. „Zur Verwertung bedarf der Sanierungsverwalter der Zustimmung des Schuldners.“
* **§ 176:** Der Schuldner bekommt seine Post, ein Inventar ist nicht zu errichten, und Rechnung legt der Sanierungsverwalter nur für das, was er selbst tut.
* **§ 177:** Befugnisse gegenüber Dritten, Sorgfalt und Entlohnung.
* **§ 178:** Er überwacht den Schuldner und berichtet spätestens bis zur ersten Gläubigerversammlung oder Berichtstagsatzung.
* **§ 179:** Diese findet „in der Regel innerhalb von 3 Wochen“ statt. Vor der Abstimmung muss der Schuldner auf Verlangen unterschreiben, dass sein Vermögensverzeichnis stimmt.

## Rechtsprechung

Abfrage am 24. Dezember 2026 nach Norm: §§ 172, 176, 177, 178 und 179 IO in Justiz, VwGH und VfGH je 0. Die Suche in den Entscheidungstexten brachte keine Entscheidung, die eine dieser Bestimmungen auslegt; 3 Ob 243/11y und OLG Wien 3 R 179/25b betreffen §§ 171 und 173 (`IO.Eigenverwaltung`).

**Materialien** (Auslegungshilfe): ErläutRV 612 BlgNR XXIV. GP 31 bis 33. Zur Anordnung des Verwalters in dringenden Fällen: ‚insbesondere bis zur Entscheidung des Gerichts über die Beschränkung‘. Zu § 176 Z 4: Sonst ist er nicht verpflichtet, ‚weil er kein fremdes Vermögen verwaltet‘.

## Befunde

* **Verkaufen darf der Sanierungsverwalter nur mit dem Willen des Schuldners** (`io_sanierungsverwalter_vorbehalte`): Die Verwertung ist ihm vorbehalten, braucht aber die Zustimmung.
* **Ein Verweis geht ins Leere** (§ 176 Z 1): § 78 Abs 4, der dort ausgeschlossen wird, betraf die Sperre von Konten und Schließfächern und ist seit 5. April 2020 aufgehoben (BGBl I 24/2020; davor `NOR40117936`). Issue #1354, `site/fehler/io-176-z-1-verweis-78-abs-4.md`.

## Auslegung

* **Verwertung** (§ 172 Abs 3 Satz 2): Dazu zählt das Modell den Abschluss der Geschäfte nach § 117 und die Veräußerung nach §§ 119 und 120. Für die übrigen Vorbehalte braucht es keine Zustimmung. Verbietet das Gericht dem Schuldner ein anderes Geschäft, handelt der Verwalter an seiner Stelle; ist es eine Verwertung, braucht er auch dann die Zustimmung.
* **Auskunft trotz fehlender Zustimmung** (§ 178 Abs 4): Satz 2 sagt nur, wann das Gericht die Zustimmung nicht ersetzen darf („darf nur ersetzt werden, wenn“). Dass es sie sonst ersetzen kann, und nur „auf Antrag des Sanierungsverwalters“, folgt aus Satz 1. Ob es trotz glaubhaftem Interesse ablehnen darf, ist nicht gesagt.
* **Drei Wochen** (§ 179 Abs 1): eine Vorgabe an das Gericht mit dem Zusatz „in der Regel“. Das Modell sagt nur, ob der Termin im üblichen Rahmen liegt, für beide möglichen Anfangstage.
* **Bericht** (§ 178 Abs 2): Der Tag der Versammlung selbst zählt noch als rechtzeitig („bis zur“).

## Zeitlicher Bereich

* §§ 172 und 176 bis 179 gelten für Verfahren, die nach dem 30. Juni 2010 eröffnet oder wieder aufgenommen wurden (§ 273 Abs 1, `NOR40118062`; `IO.Sanierungsverfahren.geltendesRecht`). Die Funktionen kennen diesen Stichtag nicht.

## Nicht modelliert

* Höhe der Entlohnung für die Überwachung der Fortführung (§ 82 Abs 3), Bekanntmachung und Anmerkung von Beschränkungen, Übersendung der Berichte.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 172, 176, 177, 178, 179 IO (Sanierungsverwalter: Vorbehalte, Verbote, Befugnisse, Bericht, Tagsatzung) | `io_sanierungsverwalter_vorbehalte`, `io_sanierungsverwalter_verbot`, `io_sanierungsverwalter_sonderregeln`, `io_sanierungsverwalter_rechnung`, `io_sanierungsverwalter_dritte`, `io_sanierungsverwalter_haftung`, `io_sanierungsverwalter_lohnfrist`, `io_sanierungsverwalter_bericht`, `io_sanierungsverwalter_auskunft`, `io_sanierungsverwalter_tagsatzung`, `io_sanierungsverwalter_unterschrift`

namespace AustrianLawLean.IO.Sanierungsverwalter

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.IO.Eigenverwaltung (Vertreter)
open AustrianLawLean.IO.SanierungsplanUeberwachung (gegenueberDritten)
open AustrianLawLean.IO.Unternehmensfortfuehrung (beideTage)
open AustrianLawLean.IO.Verwalterpflichten (haftung)
open AustrianLawLean.ZPO.FristenFestsetzung (befugnis)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)
open AustrianLawLean.ZPO.Revisionszulaessigkeit502 (folgeWenn)

/-! ## Vorbehalte und Verbote (§ 172) -/

/-- Aufgaben im Sanierungsverfahren mit Eigenverwaltung. -/
inductive Aufgabe where
  /-- Z 1: Anfechtung nach §§ 27 bis 43. -/
  | anfechtung
  /-- Z 2: Prüfung der Forderungen. -/
  | forderungspruefung
  /-- Z 3: Mitteilung der Geschäfte nach § 116. -/
  | mitteilung116
  /-- Z 4: Abschluss der Geschäfte nach § 117, etwa Verkauf des Unternehmens. -/
  | abschluss117
  /-- Z 5: gerichtliche Veräußerung nach § 119. -/
  | veraeusserung119
  /-- Z 6: Verkauf verpfändeter Sachen nach § 120. -/
  | pfandsache120
  /-- Z 7: Aufschiebung einer Exekution nach § 120a. -/
  | aufschiebung120a
  /-- Alles andere. `verwertung`: Dabei wird Vermögen der Masse verwertet. -/
  | sonstige (verwertung : Bool)
  deriving DecidableEq, Repr

/-- § 172 Abs 1: Wer erledigt das?
    * @key p172/abs1/satz1
    * @key p172/abs1/z1
    * @key p172/abs1/z2
    * @key p172/abs1/z3
    * @key p172/abs1/z4
    * @key p172/abs1/z5
    * @key p172/abs1/z6
    * @key p172/abs1/z7 -/
def zustaendig : Aufgabe → Vertreter
  | .sonstige _ => .schuldner
  | .anfechtung | .forderungspruefung | .mitteilung116 | .abschluss117 | .veraeusserung119 | .pfandsache120 | .aufschiebung120a => .verwalter

/-- § 172 Abs 3: Darf der Sanierungsverwalter das für die Masse tun? `verboten`: Dem Schuldner ist diese Handlung nach Abs 2 verboten, dann handelt der Verwalter an seiner Stelle. `zustimmung`: Der Schuldner stimmt zu; das braucht es für jede Verwertung, auch für eine, die dem Schuldner verboten ist. Genehmigungen von Gläubigerausschuss und Gericht (§ 117) kommen dazu.
    * @key p172/abs3/satz1
    * @key p172/abs3/satz2 -/
def verwalterDarf (a : Aufgabe) (verboten zustimmung : Bool) : Ausgang := match a with
  | .abschluss117 | .veraeusserung119 | .pfandsache120 => befugnis (Wertung.ofBool zustimmung)
  | .anfechtung | .forderungspruefung | .mitteilung116 | .aufschiebung120a => .besteht
  | .sonstige verwertung => befugnis (Wertung.ofBool (verboten && (!verwertung || zustimmung)))

/-- Anfechten kann er allein, verkaufen nur mit Zustimmung; das Tagesgeschäft ist Sache des Schuldners. -/
theorem io_sanierungsverwalter_vorbehalte :
    zustaendig (.sonstige false) = .schuldner ∧ zustaendig (.sonstige true) = .schuldner ∧ ([Aufgabe.anfechtung, .forderungspruefung, .mitteilung116, .abschluss117, .veraeusserung119, .pfandsache120, .aufschiebung120a].all fun a => zustaendig a = .verwalter) = true ∧
    ([Aufgabe.abschluss117, .veraeusserung119, .pfandsache120].all fun a => verwalterDarf a true false = .ausgeschlossen && verwalterDarf a false true = .besteht) = true ∧ ([Aufgabe.anfechtung, .forderungspruefung, .mitteilung116, .aufschiebung120a].all fun a => verwalterDarf a false false = .besteht) = true ∧
    verwalterDarf (.sonstige false) false true = .ausgeschlossen ∧ verwalterDarf (.sonstige false) true false = .besteht ∧ verwalterDarf (.sonstige true) true false = .ausgeschlossen ∧ verwalterDarf (.sonstige true) true true = .besteht ∧ verwalterDarf (.sonstige true) false true = .ausgeschlossen := by
  decide

/-- Wer dem Schuldner etwas verbietet. -/
inductive Anordnender where
  /-- Das Insolvenzgericht. -/
  | gericht
  /-- Der Sanierungsverwalter. -/
  | sanierungsverwalter
  deriving DecidableEq, Repr

/-- § 172 Abs 2: Darf er dem Schuldner eine bestimmte Handlung ganz oder ohne Zustimmung verbieten? `notwendig`: Das ist nötig, um Nachteile für die Gläubiger zu vermeiden. `dringend`: Es kann nicht auf das Gericht gewartet werden.
    * @key p172/abs2/satz1
    * @key p172/abs2/satz3
    * @nicht-modelliert p172/abs2/satz2: Bekanntmachung und Anmerkung in Registern. -/
def verbieten (a : Anordnender) (notwendig dringend : Wertung) : Ausgang := match a with
  | .gericht => befugnis notwendig
  | .sanierungsverwalter => befugnis (notwendig.und dringend)

/-- Der Verwalter springt nur ein, wenn es eilt. -/
theorem io_sanierungsverwalter_verbot : verbieten .gericht .ja .nein = .besteht ∧ verbieten .gericht .nein .ja = .ausgeschlossen ∧ verbieten .sanierungsverwalter .ja .ja = .besteht ∧ verbieten .sanierungsverwalter .ja .nein = .ausgeschlossen ∧ verbieten .sanierungsverwalter .nein .ja = .ausgeschlossen ∧ verbieten .sanierungsverwalter .ja .offen = .offen := by
  decide

/-! ## Sonderregeln und Befugnisse (§§ 176, 177) -/

/-- Allgemeine Regeln des Insolvenzverfahrens. -/
inductive Regel176 where
  /-- § 78 Abs 2: Die Post des Schuldners geht an den Verwalter. -/
  | postsperre
  /-- § 96: Inventar der Masse. -/
  | inventar
  /-- § 8: Lehnt der Verwalter einen Prozess ab, fällt der Anspruch aus der Masse. `eigenverwaltung`: Es ist eine Angelegenheit der Eigenverwaltung. -/
  | prozessablehnung (eigenverwaltung : Bool)
  deriving DecidableEq, Repr

/-- § 176 Z 1 bis 3: Gilt diese Regel auch bei Eigenverwaltung?
    * @key p176/t1/satz1
    * @key p176/z1
    * @key p176/z2
    * @key p176/z3 -/
def giltTrotzdem : Regel176 → Ausgang
  | .postsperre | .inventar => .ausgeschlossen
  | .prozessablehnung eigenverwaltung => if eigenverwaltung then .ausgeschlossen else .besteht

/-- Der Schuldner öffnet seine Post selbst. -/
theorem io_sanierungsverwalter_sonderregeln : giltTrotzdem .postsperre = .ausgeschlossen ∧ giltTrotzdem .inventar = .ausgeschlossen ∧ giltTrotzdem (.prozessablehnung true) = .ausgeschlossen ∧ giltTrotzdem (.prozessablehnung false) = .besteht := by
  decide

/-- § 176 Z 4: Muss der Sanierungsverwalter über eine Handlung Rechnung legen? `selbst`: Er hat sie selbst vorgenommen und nicht nur überwacht.
    * @key p176/z4 -/
def rechnungLegen (selbst : Bool) : Ausgang := if selbst then .besteht else .ausgeschlossen

/-- Wer nur zusieht, legt keine Rechnung. -/
theorem io_sanierungsverwalter_rechnung : rechnungLegen true = .besteht ∧ rechnungLegen false = .ausgeschlossen := by
  decide

/-- § 177 Abs 1: Geschäfte des Sanierungsverwalters mit Dritten sind gleich geregelt wie beim Treuhänder (§ 157b Abs 2); es rechnet `IO.SanierungsplanUeberwachung.gegenueberDritten`. Eine Beschränkung zählt nur, wenn sie dem Dritten bekanntgegeben wurde.
    * @key p177/abs1 -/
theorem io_sanierungsverwalter_dritte : gegenueberDritten .ja true true = .ausgeschlossen ∧ gegenueberDritten .ja true false = .besteht ∧ gegenueberDritten .nein false false = .ausgeschlossen := by
  decide

/-- § 177 Abs 2 mit § 81 Abs 3: Er haftet wie ein Masseverwalter (`IO.Verwalterpflichten.haftung`), wenn er eine Pflicht als Sanierungsverwalter verletzt, etwa die Überwachung.
    * @key p177/abs2 -/
theorem io_sanierungsverwalter_haftung : haftung .ja .ja .ja .glaeubiger = .besteht ∧ haftung .nein .ja .ja .glaeubiger = .nichtGeregelt ∧ haftung .ja .ja .ja (.prozessgegner true) = .ausgeschlossen := by
  decide

/-- Tagsatzung, bis zu der die Entlohnung zu beantragen ist. -/
inductive Tagsatzung where
  /-- Schlussrechnungstagsatzung (§ 125 Abs 1). -/
  | schlussrechnung
  /-- Sanierungsplantagsatzung. -/
  | sanierungsplan
  deriving DecidableEq, Repr

/-- § 177 Abs 3 Satz 3: Nach welcher Tagsatzung richtet sich die Frist für den Entlohnungsantrag? `rechnungspflicht`: Er muss Rechnung legen. `schlussrechnungstagsatzung`: Eine solche findet statt.
    * @key p177/abs3/satz3
    * @nicht-modelliert p177/abs3/satz1: Umsatzsteuer und Barauslagen.
    * @nicht-modelliert p177/abs3/satz2: Verweise auf §§ 82 bis 82d, 125 und 125a; besondere Entlohnung für die Überwachung. -/
def lohnantragBis (rechnungspflicht schlussrechnungstagsatzung : Bool) : Tagsatzung := if !rechnungspflicht && !schlussrechnungstagsatzung then .sanierungsplan else .schlussrechnung

/-- Wer nur überwacht hat, muss früher daran denken. -/
theorem io_sanierungsverwalter_lohnfrist : lohnantragBis false false = .sanierungsplan ∧ lohnantragBis true false = .schlussrechnung ∧ lohnantragBis false true = .schlussrechnung := by
  decide

/-! ## Bericht, Auskunft, Tagsatzung (§§ 178, 179) -/

/-- § 178 Abs 2: Kommt der Bericht rechtzeitig? `ersteVersammlung`: Tag einer gesonderten ersten Gläubigerversammlung, `none` ohne sie; dann zählt die Berichtstagsatzung.
    * @key p178/abs2
    * @nicht-modelliert p178/abs1: Prüfung der Lage sofort nach der Bestellung, Überwachung.
    * @nicht-modelliert p178/abs3: Übersendung der Berichte. -/
def berichtRechtzeitig (bericht : Datum) (ersteVersammlung : Option Datum) (berichtstagsatzung : Datum) : Bool := Datum.le bericht (ersteVersammlung.getD berichtstagsatzung)

/-- Gibt es vorher eine eigene erste Gläubigerversammlung, muss er bis dahin fertig sein. -/
theorem io_sanierungsverwalter_bericht : berichtRechtzeitig ⟨2027, 3, 20⟩ none ⟨2027, 3, 20⟩ = true ∧ berichtRechtzeitig ⟨2027, 3, 21⟩ none ⟨2027, 3, 20⟩ = false ∧ berichtRechtzeitig ⟨2027, 3, 18⟩ (some ⟨2027, 3, 15⟩) ⟨2027, 3, 20⟩ = false := by
  decide

/-- § 178 Abs 4: Darf ein Dritter dem Sanierungsverwalter die Auskunft mit Hinweis auf eine Pflicht zur Verschwiegenheit gegenüber dem Schuldner verweigern, etwa die Bank oder die Steuerberatung? `zugestimmt`: Der Schuldner ist mit der Auskunft einverstanden. `ersetzt`: Das Gericht hat die fehlende Zustimmung ersetzt.
    * @key p178/abs4/satz1 -/
def verweigern (zugestimmt ersetzt : Bool) : Ausgang := if zugestimmt || ersetzt then .ausgeschlossen else .nichtGeregelt

/-- § 178 Abs 4 Satz 2: Darf das Gericht die Zustimmung ersetzen? Dass es das auf Antrag kann, folgt aus Satz 1; Satz 2 nennt die Bedingung dafür. Dagegen gibt es kein Rechtsmittel. `antrag`: Der Sanierungsverwalter beantragt es. `interesse`: Er macht ein rechtliches Interesse glaubhaft.
    * @key p178/abs4/satz2
    * @nicht-modelliert p178/abs4/satz3: Kein Rechtsmittel gegen die Ersetzung. -/
def ersetzen (antrag : Bool) (interesse : Wertung) : Ausgang := befugnis ((Wertung.ofBool antrag).und interesse)

/-- Stimmt der Schuldner nicht zu, hilft das Gericht. -/
theorem io_sanierungsverwalter_auskunft : verweigern true false = .ausgeschlossen ∧ verweigern false true = .ausgeschlossen ∧ verweigern false false = .nichtGeregelt ∧ ersetzen true .ja = .besteht ∧ ersetzen true .nein = .ausgeschlossen ∧ ersetzen false .ja = .ausgeschlossen ∧ ersetzen true .offen = .offen := by
  decide

/-- § 179 Abs 1: Liegt die erste Gläubigerversammlung oder Berichtstagsatzung im üblichen Rahmen von drei Wochen? Ein späterer Termin ist damit nicht verboten.
    * @key p179/abs1 -/
def terminUeblich (bekanntmachung termin : Datum) : Wertung := beideTage bekanntmachung fun d => Datum.le termin (d.plusTage 21)

/-- Bekanntmachung am 1. März 2027: bis 22. März. -/
theorem io_sanierungsverwalter_tagsatzung : terminUeblich ⟨2027, 3, 1⟩ ⟨2027, 3, 22⟩ = .ja ∧ terminUeblich ⟨2027, 3, 1⟩ ⟨2027, 3, 23⟩ = .offen ∧ terminUeblich ⟨2027, 3, 1⟩ ⟨2027, 3, 24⟩ = .nein := by
  decide +kernel

/-- § 179 Abs 2: Muss der Schuldner vor der Abstimmung bei Gericht unterschreiben, dass sein Vermögensverzeichnis richtig und vollständig ist? Verlangen können es der Sanierungsverwalter, jeder Gläubiger und das Gericht.
    * @key p179/abs2 -/
def unterschreiben (verwalter glaeubiger gericht : Bool) : Ausgang := folgeWenn (Wertung.ofBool (verwalter || glaeubiger || gericht))

/-- Ein einziger Gläubiger genügt. -/
theorem io_sanierungsverwalter_unterschrift : unterschreiben true false false = .besteht ∧ unterschreiben false true false = .besteht ∧ unterschreiben false false true = .besteht ∧ unterschreiben false false false = .nichtGeregelt := by
  decide

end AustrianLawLean.IO.Sanierungsverwalter
