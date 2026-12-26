import AustrianLawLean.AVG.Fristen
import AustrianLawLean.VwGVG.Beschwerde
import AustrianLawLean.VStG.Verjaehrung
import AustrianLawLean.Grundlagen.Wertung

/-!
# Strafbemessung, Strafverfügung, Einspruch, Organstrafverfügung, Anonymverfügung (§§ 19, 47, 49, 49a, 50 VStG)

Fassung: RIS, geltende Fassung am 4. Dezember 2026. VStG § 19 (`NOR40147706`), § 47 (`NOR40280808`),
§ 49 (`NOR40205647`), § 49a (`NOR40280810`), § 50 (`NOR40280811`). COVID-19-VwBG (Gesetzesnummer `20011086`)
§ 2 Abs 2 (`NOR40222503`) für die Zahlungsfristen im Frühjahr 2020. § 31 und § 32 stehen in
`VStG/Verjaehrung.lean`.

Zitate:
* **§ 19 Abs 1 VStG:** „Grundlage für die Bemessung der Strafe sind die Bedeutung des strafrechtlich
  geschützten Rechtsgutes und die Intensität seiner Beeinträchtigung durch die Tat.“
* **§ 19 Abs 2 VStG:** „Im ordentlichen Verfahren (§§ 40 bis 46) sind überdies die nach dem Zweck der
  Strafdrohung in Betracht kommenden Erschwerungs- und Milderungsgründe, soweit sie nicht schon die
  Strafdrohung bestimmen, gegeneinander abzuwägen. Auf das Ausmaß des Verschuldens ist besonders Bedacht
  zu nehmen. Unter Berücksichtigung der Eigenart des Verwaltungsstrafrechtes sind die §§ 32 bis 35 des
  Strafgesetzbuches sinngemäß anzuwenden. Die Einkommens- und Vermögensverhältnisse und allfällige
  Sorgepflichten des Beschuldigten sind bei der Bemessung von Geldstrafen zu berücksichtigen.“
* **§ 47 Abs 1 Satz 1 VStG:** „Wenn von einem Gericht, einer Verwaltungsbehörde, einem Organ der
  öffentlichen Aufsicht oder einem militärischen Organ im Wachdienst auf Grund eigener dienstlicher
  Wahrnehmung oder eines vor ihnen abgelegten Geständnisses eine Verwaltungsübertretung angezeigt oder
  wenn das strafbare Verhalten auf Grund von Verkehrsüberwachung mittels bildverarbeitender technischer
  Einrichtungen festgestellt wird, dann kann die Behörde ohne weiteres Verfahren durch Strafverfügung
  eine Geldstrafe bis zu 600 Euro festsetzen.“
* **§ 49 Abs 1 VStG:** „Der Beschuldigte kann gegen die Strafverfügung binnen zwei Wochen nach deren
  Zustellung Einspruch erheben und dabei die seiner Verteidigung dienlichen Beweismittel vorbringen. Der
  Einspruch kann auch mündlich erhoben werden. Er ist bei der Behörde einzubringen, die die
  Strafverfügung erlassen hat.“
* **§ 49 Abs 2 VStG:** „Wenn der Einspruch rechtzeitig eingebracht und nicht binnen zwei Wochen
  zurückgezogen wird, ist das ordentliche Verfahren einzuleiten. Der Einspruch gilt als Rechtfertigung im
  Sinne des § 40. Wenn im Einspruch ausdrücklich nur das Ausmaß der verhängten Strafe oder die
  Entscheidung über die Kosten angefochten wird, dann hat die Behörde, die die Strafverfügung erlassen
  hat, darüber zu entscheiden. In allen anderen Fällen tritt durch den Einspruch, soweit er nicht binnen
  zwei Wochen zurückgezogen wird, die gesamte Strafverfügung außer Kraft. In dem auf Grund des
  Einspruches ergehenden Straferkenntnis darf keine höhere Strafe verhängt werden als in der
  Strafverfügung.“
* **§ 49 Abs 3 VStG:** „Wenn ein Einspruch nicht oder nicht rechtzeitig erhoben oder zurückgezogen wird,
  ist die Strafverfügung zu vollstrecken.“
* **§ 49a Abs 1 VStG:** „Das oberste Organ kann, soweit die Verwaltungsvorschriften nicht anderes
  bestimmen, durch Verordnung zur Verfahrensbeschleunigung einzelne Tatbestände von Verwaltungsübertretungen
  bestimmen, für die die Behörde durch Anonymverfügung eine unter Bedachtnahme auf § 19 Abs. 1 im
  Vorhinein festgesetzte Geldstrafe bis zu 365 Euro vorschreiben darf.“
* **§ 49a Abs 2 Satz 1 VStG:** „Hat das oberste Organ durch Verordnung gemäß Abs. 1 eine Geldstrafe im
  Vorhinein festgesetzt und beruht die Anzeige auf der dienstlichen Wahrnehmung eines Organs der
  öffentlichen Aufsicht oder auf Verkehrsüberwachung mittels bildverarbeitender technischer
  Einrichtungen, so kann die Behörde die Geldstrafe ohne Festsetzung einer Ersatzfreiheitsstrafe durch
  Anonymverfügung vorschreiben.“
* **§ 49a Abs 6 VStG:** „Die Anonymverfügung ist keine Verfolgungshandlung. Gegen sie ist kein
  Rechtsmittel zulässig. Sie wird gegenstandslos, wenn der vorgeschriebene Strafbetrag nicht binnen vier
  Wochen nach Ausfertigung gezahlt wird. […] Die Zahlung gilt als rechtzeitig, wenn der Strafbetrag oder
  ein höherer Betrag dem Konto des Überweisungsempfängers fristgerecht gutgeschrieben wird. Ist die
  Anonymverfügung gegenstandslos geworden, so hat die Behörde den Sachverhalt möglichst zu klären und
  Nachforschungen nach dem unbekannten Täter einzuleiten.“
* **§ 49a Abs 7 und Abs 9 Satz 2 VStG:** „Wird der Strafbetrag gemäß Abs. 6 gezahlt, so hat die Behörde
  von der Ausforschung des unbekannten Täters endgültig Abstand zu nehmen und jede Verfolgungshandlung zu
  unterlassen. […] Wird der Strafbetrag gemäß Abs. 6 nicht rechtzeitig, jedoch vor der Einleitung von
  Nachforschungen nach dem unbekannten Täter gezahlt, hat die Behörde die Verfolgung zu unterlassen.“
* **§ 50 Abs 1 Satz 1 und 2 VStG:** „Die Behörde kann besonders geschulte Organe der öffentlichen Aufsicht
  ermächtigen, wegen bestimmter von ihnen dienstlich wahrgenommener oder vor ihnen eingestandener
  Verwaltungsübertretungen mit Organstrafverfügung Geldstrafen einzuheben. Das oberste Organ kann, soweit
  die Verwaltungsvorschriften nicht anderes bestimmen, durch Verordnung zur Verfahrensbeschleunigung
  einzelne Tatbestände von Verwaltungsübertretungen bestimmen, für die durch Organstrafverfügung eine unter
  Bedachtnahme auf § 19 Abs. 1 im Vorhinein festgesetzte Geldstrafe bis zu 90 Euro eingehoben werden
  darf.“
* **§ 50 Abs 6 VStG:** „Gegen die Organstrafverfügung ist kein Rechtsmittel zulässig. Verweigert der
  Beanstandete die Zahlung des Strafbetrages oder die Entgegennahme der Zahlungsaufforderung (Abs. 2), so
  ist die Organstrafverfügung gegenstandslos. In diesem Fall hat das Organ (Abs. 1) Anzeige an die Behörde
  zu erstatten. […] ist der Strafbetrag […] binnen einer Frist von zwei Wochen zu zahlen. Der Lauf der
  Frist beginnt mit Ablauf des Tages, an dem das Organ die Zahlungsaufforderung dem Beanstandeten übergeben
  oder am Tatort hinterlassen hat.“

* **§ 2 Abs 2 COVID-19-VwBG:** „Die Frist für die Zahlung des Strafbetrages beträgt 1. bei in der Zeit vom 22. März
  bis zum Ablauf des 30. April 2020 ausgefertigten Anonymverfügungen, abweichend von § 49a Abs. 6 VStG, sechs Wochen
  und 2. bei Organstrafverfügungen, wenn ein Beleg gemäß § 50 Abs. 2 VStG verwendet und dieser in der Zeit vom
  22. März bis zum Ablauf des 30. April 2020 am Tatort hinterlassen oder dem Beanstandeten übergeben wird, abweichend
  von § 50 Abs. 6 VStG, vier Wochen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfrage: `ris.py judikatur "VwGVG §7" --gericht Vwgh` und `ris.py judikatur "ZustG §26" --gericht Vwgh`
(Strafverfügung); zur Kernbestimmung § 31 siehe `VStG/Verjaehrung.lean`.
* **VwGH Ra 2015/21/0081:** Wird gegen eine Strafverfügung die Zustellung bestritten, ist bei
  Hinterlegung der amtswegig zu ermittelnde Beginn der Abholfrist maßgeblich, nicht die Zustellfiktion
  des § 26 Abs 2 ZustG (ECLI:AT:VWGH:2015:RA2015210081.L02, Normen auch VStG § 49 Abs 1).
* **VwGH Ra 2026/17/0013:** Dauerdelikt: Bestrafung durch eine unbekämpft gebliebene
  Strafverfügung deckt die Einzeltathandlungen bis zur Zustellung des erstinstanzlichen Straferkenntnisses
  (ECLI:AT:VWGH:2026:RA2026170013.L02). Nicht modelliert.
* **VwGH Ra 2026/02/0092:** Für die Frage, ob sich ein Rechtsmittel nur gegen die Strafhöhe oder
  auch gegen die Bestrafung richtet, kommt es auf den Inhalt in seiner Gesamtheit an, nicht allein auf die
  Bezeichnung (ECLI:AT:VWGH:2026:RA2026020092.L02, zu VStG § 19 und VwGVG § 7 Abs 1). Im Modell ist
  „nur Ausmaß“ eine Eingabe.

## Befunde

* **Wer kann was anfechten (`rechtsbehelf_nach_verfahrensart`):** Gegen die Organstrafverfügung und gegen
  die Anonymverfügung ist kein Rechtsmittel zulässig; gegen die Strafverfügung der Einspruch (zwei
  Wochen), gegen das Straferkenntnis die Beschwerde an das Verwaltungsgericht (vier Wochen). Die
  Anonymverfügung kann man nur durch Nichtzahlen „erledigen“ (`anonymverfuegung_beispiele`): sie wird
  gegenstandslos, und die Behörde forscht nach dem Täter.
* **Betragsgrenzen (`hoechstbetrag_nach_verfahrensart`):** Organstrafverfügung höchstens 90 Euro,
  Anonymverfügung höchstens 365 Euro, Strafverfügung höchstens 600 Euro, das Straferkenntnis nur durch
  den Strafrahmen der Verwaltungsvorschrift begrenzt. Jede abgekürzte Erledigung mit Höchstbetrag
  (Organstrafverfügung, Anonymverfügung, Strafverfügung) ist nie höher als der Höchstbetrag der
  Strafverfügung, 600 Euro (`abgekuerzt_unter_strafverfuegung`).
* **Einspruch gegen die Strafverfügung (`einspruch_wirkung_beispiele`):** Rechtzeitig und nicht
  zurückgezogen führt er zum ordentlichen Verfahren; richtet er sich ausdrücklich nur gegen das
  Ausmaß oder die Kosten, entscheidet dieselbe Behörde. Fristversäumung oder Zurückziehung: die
  Strafverfügung ist zu vollstrecken.
* **Kein Nachteil durch den Einspruch (`straferkenntnis_nie_hoeher`):** Das Straferkenntnis nach dem
  Einspruch darf nicht höher sein als die Strafverfügung.
* **§ 19 (`abgekuerzte_verfahren_weniger_gruende`):** Im abgekürzten Verfahren (Organstrafverfügung,
  Anonymverfügung, Strafverfügung) sind nur Rechtsgut und Intensität der Beeinträchtigung
  Grundlage (Abs 1); Erschwerungs- und Milderungsgründe, Verschulden und Einkommensverhältnisse
  kommen nach dem Wortlaut erst im ordentlichen Verfahren (§§ 40 bis 46) dazu (Abs 2). Das ist der
  Wortlaut; ob die Strafverfügung sie in der Praxis ebenfalls beachten muss, ist nicht modelliert.
* **Verjährung (`strafverfuegung_unterbricht_anonymverfuegung_nicht`):** Die Strafverfügung ist eine
  Verfolgungshandlung, die Anonymverfügung nicht (verbunden mit `VStG/Verjaehrung.lean`).

## Nicht modelliert

* Die Ermessensausübung nach § 19 (Wie viel Strafe im Rahmen?), die Verordnungen des obersten Organs
  (welche Tatbestände Anonymverfügung, Organstrafverfügung und Strafverfügung mit fester Strafe
  vorsehen, Abs 2 von § 47), der Verfall (§ 47 Abs 1 Satz 2), die Ersatzfreiheitsstrafe, Kosten (§ 64),
  Rechtfertigung und Aufforderung (§ 40), Straferkenntnis und ordentliches Verfahren (§§ 44a, 45, 51),
  Vollstreckung (§ 54b), Kumulation (§ 22), Zahlungsaufforderung am Tatort nach § 50 Abs 2, Datenschutz-
  und Löschregeln der Anonymverfügung (§ 49a Abs 8), Rückzahlung bei höherem Betrag (Abs 10).
* Frühjahr 2020: Ob § 1 COVID-19-VwBG die Zahlungsfrist einer vor dem 22. März 2020 ausgefertigten Anonymverfügung oder
  übergebenen Organstrafverfügung unterbrach, ist nicht beurteilt: Wo es darauf ankommt, sagt das Modell `offen` oder
  nennt kein Fristende. Die Unterbrechung anhängiger Verfahren nach § 1 (also auch die Einspruchsfrist) ist nicht
  gerechnet.
* Die zwei Wochen zur Zurückziehung des Einspruchs (Abs 2) sind im Modell der Eingabewert „zurückgezogen“.
* Beschwerde gegen das Straferkenntnis im Einzelnen (siehe `VwGVG/Beschwerde.lean`).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 19, 47, 49, 49a, 50 VStG | `rechtsbehelf_nach_verfahrensart`, `straferkenntnis_nie_hoeher`, `anonymverfuegung_beispiele`, `fruehjahr2020_zahlungsfrist`, `abgekuerzte_verfahren_weniger_gruende`

namespace AustrianLawLean.VStG.Strafverfahren

open AustrianLawLean.Grundlagen.Wertung (Wertung)

open AustrianLawLean.AVG.Fristen
open AustrianLawLean.VwGVG
open AustrianLawLean.VStG

/-! ## Die Verfahrensarten -/

/-- Die Arten der Erledigung einer Verwaltungsübertretung. -/
inductive Verfahrensart where
  /-- Organstrafverfügung (§ 50). -/
  | organstrafverfuegung
  /-- Anonymverfügung (§ 49a). -/
  | anonymverfuegung
  /-- Strafverfügung (§ 47). -/
  | strafverfuegung
  /-- Ordentliches Verfahren mit Straferkenntnis (§§ 40 bis 46). -/
  | ordentlich
  deriving DecidableEq, Repr

/-- Höchstbetrag der Geldstrafe in Euro: § 50 Abs 1 (90), § 49a Abs 1 (365), § 47 Abs 1 (600). Im
    ordentlichen Verfahren gibt es keinen Höchstbetrag des VStG, nur den Strafrahmen der
    Verwaltungsvorschrift (`none`, nicht „unbegrenzt“ im Sinne eines Rechts auf jede Höhe). -/
def hoechstbetrag : Verfahrensart → Option Nat
  | .organstrafverfuegung => some 90
  | .anonymverfuegung => some 365
  | .strafverfuegung => some 600
  | .ordentlich => none

/-- Befund: Die Höchstbeträge steigen von der Organstrafverfügung über die Anonymverfügung zur
    Strafverfügung. -/
theorem hoechstbetrag_nach_verfahrensart :
    hoechstbetrag .organstrafverfuegung = some 90 ∧ hoechstbetrag .anonymverfuegung = some 365 ∧
    hoechstbetrag .strafverfuegung = some 600 ∧ hoechstbetrag .ordentlich = none := by
  decide

/-- Befund: Eine abgekürzte Erledigung ist nie höher als der Höchstbetrag der Strafverfügung. -/
theorem abgekuerzt_unter_strafverfuegung (v : Verfahrensart) (h : hoechstbetrag v ≠ none) :
    ∃ b, hoechstbetrag v = some b ∧ b ≤ 600 := by
  cases v <;> simp [hoechstbetrag] at h ⊢

/-- Das Rechtsmittel gegen die Erledigung. -/
inductive Rechtsbehelf where
  /-- Kein Rechtsmittel (§ 50 Abs 6 Satz 1, § 49a Abs 6 Satz 2). -/
  | keiner
  /-- Einspruch binnen zwei Wochen (§ 49 Abs 1). -/
  | einspruch
  /-- Beschwerde an das Verwaltungsgericht binnen vier Wochen (§ 7 Abs 4 VwGVG). -/
  | beschwerde
  deriving DecidableEq, Repr

/-- In welcher Form der Einspruch gegen die Strafverfügung erhoben wird. -/
inductive Einspruchsform where
  | schriftlich
  | muendlich
  deriving DecidableEq, Repr

/-- § 49 Abs 1 Satz 2 VStG: „Der Einspruch kann auch mündlich erhoben werden.“ -/
def einspruchFormZulaessig : Einspruchsform → Bool
  | .schriftlich | .muendlich => true

/-- **Befund:** Den Einspruch gegen eine Strafverfügung kann man auch mündlich erheben. -/
theorem einspruch_auch_muendlich : einspruchFormZulaessig .muendlich = true ∧ einspruchFormZulaessig .schriftlich = true := by
  decide

/-- § 50 Abs 6, § 49a Abs 6, § 49 Abs 1 VStG, § 7 Abs 4 VwGVG: Rechtsbehelf gegen die Erledigung. -/
def rechtsbehelf : Verfahrensart → Rechtsbehelf
  | .organstrafverfuegung => .keiner
  | .anonymverfuegung => .keiner
  | .strafverfuegung => .einspruch
  | .ordentlich => .beschwerde

/-- Frist des Rechtsbehelfs in Wochen: Einspruch zwei, Beschwerde vier (§ 7 Abs 4 VwGVG,
    Bescheid), sonst keine. -/
def rechtsbehelfsfristWochen : Rechtsbehelf → Option Nat
  | .keiner => none
  | .einspruch => some 2
  | .beschwerde => some (Beschwerde.beschwerdefristWochen .bescheid)

/-- Befund: Gegen Organstrafverfügung und Anonymverfügung gibt es keinen Rechtsbehelf. -/
theorem rechtsbehelf_nach_verfahrensart :
    rechtsbehelf .organstrafverfuegung = .keiner ∧ rechtsbehelf .anonymverfuegung = .keiner ∧
    rechtsbehelf .strafverfuegung = .einspruch ∧ rechtsbehelf .ordentlich = .beschwerde ∧
    rechtsbehelfsfristWochen (rechtsbehelf .strafverfuegung) = some 2 ∧
    rechtsbehelfsfristWochen (rechtsbehelf .ordentlich) = some 4 ∧
    rechtsbehelfsfristWochen (rechtsbehelf .anonymverfuegung) = none := by
  decide

/-- Die Amtshandlung, die die Verfahrensart darstellt, soweit sie eine ist (§ 32 Abs 2, § 49a Abs 6
    Satz 1 VStG); zur Organstrafverfügung und zum Straferkenntnis sagt das Modell hier nichts (`none`). -/
def Verfahrensart.amtshandlung? : Verfahrensart → Option Verjaehrung.Amtshandlung
  | .strafverfuegung => some .strafverfuegung
  | .anonymverfuegung => some .anonymverfuegung
  | _ => none

/-- Befund: Die Strafverfügung ist eine Verfolgungshandlung, die Anonymverfügung nicht. -/
theorem strafverfuegung_unterbricht_anonymverfuegung_nicht :
    (Verfahrensart.strafverfuegung.amtshandlung?).map (Verjaehrung.istVerfolgungshandlung · true)
      = some true ∧
    (Verfahrensart.anonymverfuegung.amtshandlung?).map (Verjaehrung.istVerfolgungshandlung · true)
      = some false := by
  decide

/-! ## Voraussetzungen der abgekürzten Verfahren -/

/-- Auf welcher Grundlage die Anzeige beruht. -/
inductive Anzeigegrund where
  /-- Eigene dienstliche Wahrnehmung eines Organs oder einer Behörde. -/
  | dienstlicheWahrnehmung
  /-- Ein vor ihnen abgelegtes Geständnis. -/
  | gestaendnis
  /-- Verkehrsüberwachung mittels bildverarbeitender technischer Einrichtungen. -/
  | bildverarbeitendeUeberwachung
  /-- Etwas anderes (etwa die Anzeige eines Privaten). -/
  | sonstiges
  deriving DecidableEq, Repr

/-- § 47 Abs 1 Satz 1 VStG: Eine Strafverfügung ist bei diesen Anzeigegründen möglich, mit einer
    Geldstrafe bis 600 Euro. -/
def strafverfuegungMoeglich (g : Anzeigegrund) (strafeEuro : Nat) : Bool :=
  g != .sonstiges && decide (strafeEuro ≤ 600)

/-- § 49a Abs 1 und 2 VStG: Eine Anonymverfügung ist möglich für einen durch Verordnung bestimmten
    Tatbestand mit im Vorhinein festgesetzter Geldstrafe bis 365 Euro, wenn die Anzeige auf der
    dienstlichen Wahrnehmung eines Organs oder auf bildverarbeitender Verkehrsüberwachung beruht. -/
def anonymverfuegungMoeglich (g : Anzeigegrund) (durchVerordnungBestimmt : Bool) (strafeEuro : Nat) : Bool :=
  durchVerordnungBestimmt && decide (strafeEuro ≤ 365) &&
    (g == .dienstlicheWahrnehmung || g == .bildverarbeitendeUeberwachung)

/-- § 50 Abs 1 VStG: Eine Organstrafverfügung ist möglich für einen durch Verordnung bestimmten
    Tatbestand mit im Vorhinein festgesetzter Geldstrafe bis 90 Euro, wenn das ermächtigte Organ die
    Übertretung selbst wahrgenommen hat oder sie vor ihm eingestanden wurde. -/
def organstrafverfuegungMoeglich (g : Anzeigegrund) (durchVerordnungBestimmt organErmaechtigt : Bool)
    (strafeEuro : Nat) : Bool :=
  durchVerordnungBestimmt && organErmaechtigt && decide (strafeEuro ≤ 90) &&
    (g == .dienstlicheWahrnehmung || g == .gestaendnis)

/-- Beispiele: alle Ausgänge der drei Entscheidungsfunktionen. -/
example :
    strafverfuegungMoeglich .dienstlicheWahrnehmung 600 = true ∧
    strafverfuegungMoeglich .dienstlicheWahrnehmung 601 = false ∧
    strafverfuegungMoeglich .sonstiges 100 = false ∧
    anonymverfuegungMoeglich .bildverarbeitendeUeberwachung true 365 = true ∧
    anonymverfuegungMoeglich .bildverarbeitendeUeberwachung true 366 = false ∧
    anonymverfuegungMoeglich .gestaendnis true 50 = false ∧
    anonymverfuegungMoeglich .dienstlicheWahrnehmung false 50 = false ∧
    organstrafverfuegungMoeglich .dienstlicheWahrnehmung true true 90 = true ∧
    organstrafverfuegungMoeglich .dienstlicheWahrnehmung true true 91 = false ∧
    organstrafverfuegungMoeglich .dienstlicheWahrnehmung true false 50 = false ∧
    organstrafverfuegungMoeglich .bildverarbeitendeUeberwachung true true 50 = false := by
  decide

/-! ## Anonymverfügung: Zahlung binnen vier Wochen (§ 49a Abs 6, 7, 9) -/

/-- Status der Anonymverfügung. -/
inductive AnonymStatus where
  /-- Binnen vier Wochen nach Ausfertigung gezahlt: die Behörde gibt die Verfolgung endgültig auf (Abs 7). -/
  | bezahlt
  /-- Nicht rechtzeitig gezahlt: gegenstandslos, die Behörde klärt den Sachverhalt und forscht nach (Abs 6). -/
  | gegenstandslos
  /-- Offen: Es kommt darauf an, ob die Frist im Frühjahr 2020 unterbrochen wurde. -/
  | offen
  deriving DecidableEq, Repr

/-- Liegt der Tag zwischen dem 22. März und dem 30. April 2020 (§ 2 Abs 2 COVID-19-VwBG)? -/
def imFruehjahr2020 (t : Tag) : Bool := decide (tagNr 2020 3 22 ≤ t ∧ t ≤ tagNr 2020 4 30)

/-- § 49a Abs 6 VStG: Die Anonymverfügung wird gegenstandslos, wenn der Strafbetrag nicht binnen vier
    Wochen nach Ausfertigung gezahlt wird; die Zahlung gilt als rechtzeitig, wenn der Betrag dem
    Konto fristgerecht gutgeschrieben wird. `gutschrift` ist der Tag der Gutschrift, falls gezahlt. Für Ausfertigungen vom
    22. März bis 30. April 2020 sechs Wochen (§ 2 Abs 2 Z 1 COVID-19-VwBG). Wurde vorher ausgefertigt, reicht die Frist
    in diese Zeit und liegt die Gutschrift nach ihrem Ende, aber noch innerhalb von vier Wochen ab dem 1. Mai 2020, ist
    der Status offen. -/
def anonymStatus (k : Kalender) (ausfertigung : Tag) (gutschrift : Option Tag) : AnonymStatus :=
  match gutschrift with
  | some g =>
    if g ≤ fristEndeWochen k ausfertigung (if imFruehjahr2020 ausfertigung then 6 else 4) then .bezahlt
    else if ausfertigung < tagNr 2020 3 22 ∧ tagNr 2020 3 22 ≤ fristEndeWochen k ausfertigung 4 ∧
        g ≤ fristEndeWochen k (tagNr 2020 5 1) 4 then .offen
    else .gegenstandslos
  | none => .gegenstandslos

/-- § 49a Abs 7 und Abs 9 Satz 2 VStG: Die Behörde unterlässt die Verfolgung, wenn gezahlt wurde oder
    der Betrag zwar verspätet, aber vor Einleitung der Nachforschungen eingeht. -/
def verfolgungUnterlassen (s : AnonymStatus) (verspaetetVorNachforschung : Bool) : Wertung :=
  if s = .bezahlt ∨ verspaetetVorNachforschung = true then .ja
  else if s = .offen then .offen else .nein

/-- Beispiele (Anonymverfügung): Ausfertigung am Freitag 4. Dezember 2026, vier Wochen enden am Freitag
    1. Jänner 2027 (Feiertag), also am Montag 4. Jänner 2027. Gutschrift am 4. Jänner: bezahlt; am
    5. Jänner oder gar nicht: gegenstandslos; aber verspätet vor den Nachforschungen verfolgt die Behörde
    nicht mehr. Gegen die Anonymverfügung gibt es keinen Rechtsbehelf. -/
theorem anonymverfuegung_beispiele :
    anonymStatus kalender2026 (tagNr 2026 12 4) (some (tagNr 2027 1 4)) = .bezahlt ∧
    anonymStatus kalender2026 (tagNr 2026 12 4) (some (tagNr 2027 1 5)) = .gegenstandslos ∧
    anonymStatus kalender2026 (tagNr 2026 12 4) none = .gegenstandslos ∧
    verfolgungUnterlassen .bezahlt false = .ja ∧
    verfolgungUnterlassen .gegenstandslos false = .nein ∧
    verfolgungUnterlassen .gegenstandslos true = .ja ∧
    verfolgungUnterlassen .offen false = .offen ∧ verfolgungUnterlassen .offen true = .ja ∧
    rechtsbehelf .anonymverfuegung = .keiner := by
  decide

/-! ## Organstrafverfügung: Zahlung binnen zwei Wochen (§ 50 Abs 6) -/

/-- § 50 Abs 6 VStG: Letzter Tag der Zahlungsfrist von zwei Wochen; sie beginnt mit Ablauf des Tages der
    Übergabe oder des Hinterlassens am Tatort, endet also zwei Wochen später (§ 32 Abs 2 AVG). Bei Übergabe vom
    22. März bis 30. April 2020 vier Wochen (§ 2 Abs 2 Z 2 COVID-19-VwBG). `none`: vorher übergeben und die Frist reicht
    in diese Zeit. -/
def organZahlungsfristEnde (k : Kalender) (uebergabe : Tag) : Option Tag :=
  if uebergabe < tagNr 2020 3 22 ∧ tagNr 2020 3 22 ≤ fristEndeWochen k uebergabe 2 then none
  else some (fristEndeWochen k uebergabe (if imFruehjahr2020 uebergabe then 4 else 2))

/-- Beispiele Frühjahr 2020, beidseitig: Ausfertigung am 30. April 2020 sechs Wochen (Zahlung am 10. Juni 2020 gilt), am
    1. Mai vier Wochen (Zahlung am 2. Juni ist zu spät); Organstrafverfügung vom 1. April: vier Wochen (29. April), vom
    1. Mai: zwei Wochen. Wurde vor dem 22. März ausgefertigt oder übergeben und reicht die Frist in die Sperrzeit, ist
    offen, ob sie unterbrochen war. -/
theorem fruehjahr2020_zahlungsfrist :
    anonymStatus kalender2026 (tagNr 2020 4 30) (some (tagNr 2020 6 10)) = .bezahlt ∧
    anonymStatus kalender2026 (tagNr 2020 5 1) (some (tagNr 2020 6 2)) = .gegenstandslos ∧
    organZahlungsfristEnde kalender2026 (tagNr 2020 4 1) = some (tagNr 2020 4 29) ∧
    organZahlungsfristEnde kalender2026 (tagNr 2020 5 1) = some (tagNr 2020 5 15) ∧
    organZahlungsfristEnde kalender2026 (tagNr 2020 3 2) = some (tagNr 2020 3 16) ∧
    organZahlungsfristEnde kalender2026 (tagNr 2020 3 9) = none ∧
    anonymStatus kalender2026 (tagNr 2020 3 2) (some (tagNr 2020 3 30)) = .bezahlt ∧
    anonymStatus kalender2026 (tagNr 2020 3 2) (some (tagNr 2020 3 31)) = .offen ∧
    anonymStatus kalender2026 (tagNr 2020 3 2) (some (tagNr 2020 5 29)) = .offen ∧
    anonymStatus kalender2026 (tagNr 2020 3 2) (some (tagNr 2020 5 30)) = .gegenstandslos ∧
    anonymStatus kalender2026 (tagNr 2020 3 2) none = .gegenstandslos ∧
    anonymStatus kalender2026 (tagNr 2020 2 3) (some (tagNr 2020 3 10)) = .gegenstandslos ∧
    organZahlungsfristEnde kalender2026 (tagNr 2020 3 21) = none ∧
    organZahlungsfristEnde kalender2026 (tagNr 2020 3 22) = some (tagNr 2020 4 20) ∧
    anonymStatus kalender2026 (tagNr 2020 4 30) (some (tagNr 2020 6 12)) = .gegenstandslos ∧
    anonymStatus kalender2026 (tagNr 2020 3 21) (some (tagNr 2020 5 10)) = .offen ∧
    anonymStatus kalender2026 (tagNr 2020 3 22) (some (tagNr 2020 5 10)) = .gegenstandslos ∧
    anonymStatus kalender2026 (tagNr 2020 2 17) (some (tagNr 2020 3 17)) = .gegenstandslos ∧
    anonymStatus kalender2026 (tagNr 2020 2 24) (some (tagNr 2020 3 24)) = .offen ∧
    imFruehjahr2020 (tagNr 2020 3 21) = false ∧ imFruehjahr2020 (tagNr 2020 3 22) = true := by
  decide

/-! ## Einspruch gegen die Strafverfügung (§ 49) -/

/-- § 49 Abs 1 VStG: Der Einspruch ist rechtzeitig, wenn er binnen zwei Wochen nach der Zustellung
    erhoben wird (§ 32 Abs 2 und § 33 Abs 2 AVG). -/
def einspruchRechtzeitig (k : Kalender) (zugestellt eingebracht : Tag) : Bool :=
  decide (eingebracht ≤ fristEndeWochen k zugestellt 2)

/-- Wirkung des Einspruchs. -/
inductive Wirkung where
  /-- Kein (rechtzeitiger, aufrechter) Einspruch: die Strafverfügung ist zu vollstrecken (Abs 3). -/
  | strafverfuegungVollstrecken
  /-- Nur das Ausmaß der Strafe oder die Kosten angefochten: die Behörde entscheidet darüber (Abs 2
      Satz 3). -/
  | behoerdeEntscheidetAusmass
  /-- Ordentliches Verfahren; die gesamte Strafverfügung tritt außer Kraft (Abs 2). -/
  | ordentlichesVerfahren
  deriving DecidableEq, Repr

/-- § 49 Abs 2 und 3 VStG: Wirkung des Einspruchs. -/
def wirkung (rechtzeitig zurueckgezogen nurAusmassOderKosten : Bool) : Wirkung :=
  if !rechtzeitig || zurueckgezogen then .strafverfuegungVollstrecken
  else if nurAusmassOderKosten then .behoerdeEntscheidetAusmass
  else .ordentlichesVerfahren

/-- Beispiele: alle Wirkungen. Strafverfügung hinterlegt am Freitag 18. Dezember 2026 (Zustellung an
    diesem Tag); der Einspruch ist am Montag 4. Jänner 2027 rechtzeitig, am 5. Jänner nicht. -/
theorem einspruch_wirkung_beispiele :
    einspruchRechtzeitig kalender2026 (tagNr 2026 12 18) (tagNr 2027 1 4) = true ∧
    einspruchRechtzeitig kalender2026 (tagNr 2026 12 18) (tagNr 2027 1 5) = false ∧
    wirkung true false false = .ordentlichesVerfahren ∧
    wirkung true false true = .behoerdeEntscheidetAusmass ∧
    wirkung true true false = .strafverfuegungVollstrecken ∧
    wirkung false false false = .strafverfuegungVollstrecken := by
  decide

/-- § 49 Abs 2 Satz 5 VStG: Die in einem auf den Einspruch ergehenden Straferkenntnis zulässige Strafe
    (Euro): höchstens die der Strafverfügung. -/
def strafeNachEinspruch (strafverfuegung neu : Nat) : Nat := min neu strafverfuegung

/-- Befund: Das Straferkenntnis nach dem Einspruch ist nie höher als die Strafverfügung; wollte die
    Behörde weniger, bleibt es dabei. -/
theorem straferkenntnis_nie_hoeher (sv neu : Nat) :
    strafeNachEinspruch sv neu ≤ sv ∧ (neu ≤ sv → strafeNachEinspruch sv neu = neu) := by
  unfold strafeNachEinspruch
  omega

/-- Beispiel (Nicht-Leerheit der Grenze): Strafverfügung über 150 Euro; die Behörde hielte 300 Euro für
    angemessen: es bleibt bei 150 Euro. Wäre sie bei 100 Euro, bleibt es bei 100. -/
example : strafeNachEinspruch 150 300 = 150 ∧ strafeNachEinspruch 150 100 = 100 := by decide

/-! ## Strafbemessung (§ 19) -/

/-- Die Gesichtspunkte der Strafbemessung. -/
inductive Bemessungsgrund where
  /-- Bedeutung des geschützten Rechtsgutes (Abs 1). -/
  | rechtsgut
  /-- Intensität der Beeinträchtigung durch die Tat (Abs 1). -/
  | intensitaet
  /-- Erschwerungs- und Milderungsgründe (Abs 2 Satz 1). -/
  | erschwerungMilderung
  /-- Ausmaß des Verschuldens (Abs 2 Satz 2). -/
  | verschulden
  /-- Einkommens- und Vermögensverhältnisse und Sorgepflichten (Abs 2 Satz 4, bei Geldstrafen). -/
  | einkommen
  deriving DecidableEq, Repr

/-- § 19 VStG: Grundlagen der Strafbemessung nach Verfahrensart. Abs 1 gilt immer; Abs 2 „im ordentlichen
    Verfahren (§§ 40 bis 46)“. -/
def bemessungsgruende : Verfahrensart → List Bemessungsgrund
  | .ordentlich => [.rechtsgut, .intensitaet, .erschwerungMilderung, .verschulden, .einkommen]
  | _ => [.rechtsgut, .intensitaet]

/-- Befund: Die Gründe der abgekürzten Verfahren sind in jenen des ordentlichen Verfahrens enthalten,
    das ordentliche Verfahren hat drei mehr. -/
theorem abgekuerzte_verfahren_weniger_gruende (v : Verfahrensart) :
    (∀ g, g ∈ bemessungsgruende v → g ∈ bemessungsgruende .ordentlich) ∧
    (bemessungsgruende .ordentlich).length = (bemessungsgruende .strafverfuegung).length + 3 := by
  constructor
  · intro g hg
    cases v <;> cases g <;> simp [bemessungsgruende] at hg ⊢
  · decide

/-- Die Strafe liegt im Strafrahmen der Verwaltungsvorschrift (Euro, von bis). Die Wahl innerhalb des
    Rahmens ist Ermessen und Parameter des Aufrufers (§ 19). -/
def imStrafrahmen (von bis strafe : Nat) : Bool := decide (von ≤ strafe) && decide (strafe ≤ bis)

/-- Beispiele: Geschwindigkeitsübertretung nach § 99 Abs 3 lit a StVO (bis 726 Euro). -/
example : imStrafrahmen 0 726 150 = true ∧ imStrafrahmen 0 726 727 = false ∧
    imStrafrahmen 300 3700 200 = false := by
  decide

end AustrianLawLean.VStG.Strafverfahren
