import AustrianLawLean.AVG.Fristen
import AustrianLawLean.VwGVG.Beschwerde
import AustrianLawLean.VStG.Verjaehrung
import AustrianLawLean.Grundlagen.Wertung

/-!
# Strafverfügung, Einspruch, Anonymverfügung, Organstrafverfügung und allgemeine Regeln (§§ 5, 9, 16, 17, 19, 24, 47, 49, 49a, 50 VStG)

Fassung: RIS, geltende Fassung am 4. Dezember 2026. VStG § 19 (`NOR40147706`), § 47 (`NOR40280808`),
§ 49 (`NOR40205647`), § 49a (`NOR40280810`), § 50 (`NOR40280811`). COVID-19-VwBG (Gesetzesnummer `20011086`)
§ 2 Abs 2 (`NOR40222503`) für die Zahlungsfristen im Frühjahr 2020. § 31 und § 32 stehen in
`VStG/Verjaehrung.lean`. Aus den allgemeinen Bestimmungen: § 16 (`NOR12063098`),
§ 17 (`NOR12063099`), § 24 (`NOR40280807`); Stand 26. Dezember 2026. Zu §§ 5 und 9 (RIS-Texte vom selben
Stand) siehe auch `LMSVG/Verfolgung.lean`.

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

* **VwGH 2013/02/0219** (18. 12. 2015, ECLI:AT:VWGH:2015:2013020219.X01): »Der Auftraggeber ist daher gehalten, neben der
  richtigen Identifikationsnummer auch die "Überweisung des Strafbetrages", nämlich des vorgeschriebenen Strafbetrages,
  vorzunehmen.« Zur damaligen Fassung galt auch ein höherer Betrag nicht als fristgerecht; die heutige Fassung lässt den
  höheren Betrag ausdrücklich gelten (`zaehlendeGutschrift`).
* **VwGH 95/17/0422** (10. 11. 1995, ECLI:AT:VWGH:1995:1995170422.X01): »Dabei kommt es nicht darauf an, aus welchen Gründen
  die Einzahlung tatsächlich unterblieben ist.«
* **VwGH 92/02/0200** (21. 10. 1992, ECLI:AT:VWGH:1992:1992020200.X02): Wer nicht mit dem vorgesehenen Beleg zahlt, erhält die
  Vorteile der Anonymverfügung nicht (alte Fassung; heute zählt die Überweisung mit richtiger Identifikationsnummer).
* **VwGH Ra 2022/04/0026** (15. 4. 2026, ECLI:AT:VWGH:2026:RA2022040026.L11, Stammrechtssatz Ra 2024/12/0127): »Ist hingegen
  eine Rechtshandlung auf den Eintritt materieller Rechtswirkungen gerichtet, so ist die dafür vorgesehene Zeitspanne als
  materiell-rechtliche Frist zu qualifizieren.«

Suche zur Zahlungsfrist am freien Tag (26. Dezember 2026, VwGH, Norm- und Suchwortabfragen zu §§ 49a, 50 VStG und zu
»Anonymverfügung«, »Organstrafverfügung« mit »Samstag«, »§ 33 AVG« und »materiellrechtliche Frist«): kein Rechtssatz und kein
Entscheidungstext, der sagt, ob § 33 Abs 2 AVG die Zahlungsfrist verschiebt.

## Spannungen

### Ob die Zahlungsfrist der Anonymverfügung und des Organmandats auf den nächsten Werktag rückt
**Art:** Höchstgericht

**Wortlaut:** § 49a Abs 6 VStG: „Sie wird gegenstandslos, wenn der vorgeschriebene Strafbetrag nicht binnen vier Wochen nach
Ausfertigung gezahlt wird.“ § 24 VStG: „Soweit sich aus diesem Bundesgesetz nicht anderes ergibt, gilt das AVG auch im
Verwaltungsstrafverfahren.“ (§ 33 AVG ist nicht ausgenommen.)

**Lesarten:** Nach dem Wortlaut des § 24 VStG gilt § 33 Abs 2 AVG, das Ende rückt auf den nächsten Werktag. Dagegen: Ist die
Zahlungsfrist materiell-rechtlich (die Zahlung beendet die Verfolgung), rückt sie nach der Rechtsprechung zu
materiell-rechtlichen Fristen nicht ohne eigene Anordnung.

**Modell:** Die Lesart mit Verschiebung (`Strafverfahren.anonymStatus`, `Strafverfahren.organZahlungsfristEnde`,
`zahlungsfrist_freier_tag`). Wer sicher gehen will, sorgt für die Gutschrift am Kalendertag.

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

* Die Ermessensausübung nach § 19 (Wie viel Strafe im Rahmen?) und die Verordnungen der obersten Organe (welche Tatbestände
  Anonymverfügung, Organstrafverfügung oder Strafverfügung mit fester Strafe vorsehen, §§ 47 Abs 2, 49a Abs 1, 50 Abs 1),
  die Kosten (§ 64), Straferkenntnis und ordentliches Verfahren (§§ 44a, 45, 51), Vollstreckung (§ 54b), Kumulation (§ 22).
* Frühjahr 2020: Ob § 1 COVID-19-VwBG die Zahlungsfrist einer vor dem 22. März 2020 ausgefertigten Anonymverfügung oder
  übergebenen Organstrafverfügung unterbrach, ist nicht beurteilt: Wo es darauf ankommt, sagt das Modell `offen` oder
  nennt kein Fristende. Die Unterbrechung anhängiger Verfahren nach § 1 (also auch die Einspruchsfrist) ist nicht
  gerechnet.
* Beschwerde gegen das Straferkenntnis im Einzelnen (siehe `VwGVG/Beschwerde.lean`).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 5, 9, 16, 17, 19, 24, 47, 49, 49a, 50 VStG | `rechtsbehelf_nach_verfahrensart`, `straferkenntnis_nie_hoeher`, `anonymverfuegung_beispiele`, `fruehjahr2020_zahlungsfrist`, `abgekuerzte_verfahren_weniger_gruende`, `zahlungsfrist_freier_tag`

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
    Verwaltungsvorschrift (`none`, nicht „unbegrenzt“ im Sinne eines Rechts auf jede Höhe). Die 90 € gelten nur, soweit die Verwaltungsvorschriften nicht
    anderes bestimmen (§ 50 Abs 1 Satz 2; § 134 Abs 3c KFG: Organstrafverfügung mit 100 € beim Telefonieren am Steuer, `NOR40279612`); das bildet die Funktion nicht ab. -/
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

/-- § 49 Abs 1 Satz 2 VStG: „Der Einspruch kann auch mündlich erhoben werden.“
    * @key 10005770/p49/abs1/satz2 -/
def einspruchFormZulaessig : Einspruchsform → Bool
  | .schriftlich | .muendlich => true

/-- **Befund:** Den Einspruch gegen eine Strafverfügung kann man auch mündlich erheben. -/
theorem einspruch_auch_muendlich : einspruchFormZulaessig .muendlich = true ∧ einspruchFormZulaessig .schriftlich = true := by
  decide

/-- § 50 Abs 6, § 49a Abs 6, § 49 Abs 1 VStG, § 7 Abs 4 VwGVG: Rechtsbehelf gegen die Erledigung.
    * @key 10005770/p50/abs6/satz1
    * @key 10005770/p49a/abs6/satz2 -/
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
    Satz 1 VStG); zur Organstrafverfügung und zum Straferkenntnis sagt das Modell hier nichts (`none`).
    * @key 10005770/p49a/abs6/satz1 -/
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
    Geldstrafe bis 600 Euro.
    * @key 10005770/p47/abs1/satz1
    * @nicht-modelliert 10005770/p47/abs1/satz3: Verweis auf § 18a AVG (Erledigungen) ohne eigene Rechnung -/
def strafverfuegungMoeglich (g : Anzeigegrund) (strafeEuro : Nat) : Bool :=
  g != .sonstiges && decide (strafeEuro ≤ 600)

/-- § 49a Abs 1 und 2 VStG: Eine Anonymverfügung ist möglich für einen durch Verordnung bestimmten
    Tatbestand mit im Vorhinein festgesetzter Geldstrafe bis 365 Euro, wenn die Anzeige auf der
    dienstlichen Wahrnehmung eines Organs oder auf bildverarbeitender Verkehrsüberwachung beruht.
    * @key 10005770/p49a/abs1
    * @key 10005770/p49a/abs2/satz1
    * @nicht-modelliert 10005770/p49a/abs2/satz2: Verweis auf § 18a AVG ohne eigene Rechnung -/
def anonymverfuegungMoeglich (g : Anzeigegrund) (durchVerordnungBestimmt : Bool) (strafeEuro : Nat) : Bool :=
  durchVerordnungBestimmt && decide (strafeEuro ≤ 365) &&
    (g == .dienstlicheWahrnehmung || g == .bildverarbeitendeUeberwachung)

/-- § 50 Abs 1 VStG: Eine Organstrafverfügung ist möglich für einen durch Verordnung bestimmten
    Tatbestand mit im Vorhinein festgesetzter Geldstrafe bis 90 Euro, wenn das ermächtigte Organ die
    Übertretung selbst wahrgenommen hat oder sie vor ihm eingestanden wurde.
    * @key 10005770/p50/abs1/satz1
    * @key 10005770/p50/abs1/satz2
    * @nicht-modelliert 10005770/p50/abs5: Verordnungsermächtigung für Drucksorten und Gebarung -/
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
    der Status offen.
    * @key 10005770/p49a/abs6/satz3
    * @key 20011086/p2/abs2/z1
    * @key 20011086/p2/abs2/satz1
    * @nicht-modelliert 20011086/p2/abs2/s1: Verweisungen auf die Fristen der §§ 49a und 50 VStG gelten für die verlängerten Fristen -/
def anonymStatus (k : Kalender) (ausfertigung : Tag) (gutschrift : Option Tag) : AnonymStatus :=
  match gutschrift with
  | some g =>
    if g ≤ fristEndeWochen k ausfertigung (if imFruehjahr2020 ausfertigung then 6 else 4) then .bezahlt
    else if ausfertigung < tagNr 2020 3 22 ∧ tagNr 2020 3 22 ≤ fristEndeWochen k ausfertigung 4 ∧
        g ≤ fristEndeWochen k (tagNr 2020 5 1) 4 then .offen
    else .gegenstandslos
  | none => .gegenstandslos

/-- § 49a Abs 7 und Abs 9 Satz 2 VStG: Die Behörde unterlässt die Verfolgung, wenn gezahlt wurde oder
    der Betrag zwar verspätet, aber vor Einleitung der Nachforschungen eingeht.
    * @key 10005770/p49a/abs7
    * @key 10005770/p49a/abs9/satz2
    * @key 10005770/p50/abs7/satz2 -/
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

/-! ## Verfall, feste Strafen und Ersatzfreiheitsstrafe (§§ 16, 47) -/

/-- § 47 Abs 1 Satz 2 VStG: In der Strafverfügung kann auf den Verfall beschlagnahmter Sachen erkannt werden, wenn ihr Wert
    200 Euro nicht übersteigt. `false`: nicht in der Strafverfügung (ein Verfall im ordentlichen Verfahren bleibt möglich).
    * @key 10005770/p47/abs1/satz2 -/
def verfallInStrafverfuegung (beschlagnahmt : Bool) (wertEuro : Nat) : Bool := beschlagnahmt && decide (wertEuro ≤ 200)

/-- § 47 Abs 2 VStG: Die durch Verordnung im Vorhinein festgesetzte Geldstrafe der Strafverfügung beträgt höchstens 500 Euro.
    * @key 10005770/p47/abs2 -/
def festeStrafverfuegungZulaessig (durchVerordnungBestimmt : Bool) (strafeEuro : Nat) : Bool :=
  durchVerordnungBestimmt && decide (strafeEuro ≤ 500)

/-- § 16 Abs 1 VStG: Zur Geldstrafe ist zugleich eine Ersatzfreiheitsstrafe festzusetzen; die Anonymverfügung ergeht ohne sie
    (§ 49a Abs 2). Zur Organstrafverfügung (‚einheben‘) sagt das Modell nichts (`none`).
    * @key 10005770/p16/abs1
    * @nicht-modelliert 10005770/p16/abs2/satz3: Verweis auf die Regeln der Strafbemessung ohne Bedachtnahme auf § 12 -/
def ersatzfreiheitsstrafeFestzusetzen (v : Verfahrensart) (geldstrafe : Bool) : Option Bool :=
  match v with
  | .anonymverfuegung => some false
  | .strafverfuegung | .ordentlich => some geldstrafe
  | .organstrafverfuegung => none

theorem verfall_und_feste_strafe_beispiele :
    verfallInStrafverfuegung true 200 = true ∧ verfallInStrafverfuegung true 201 = false ∧
    verfallInStrafverfuegung false 10 = false ∧ festeStrafverfuegungZulaessig true 500 = true ∧
    festeStrafverfuegungZulaessig true 501 = false ∧ festeStrafverfuegungZulaessig false 100 = false ∧
    ersatzfreiheitsstrafeFestzusetzen .strafverfuegung true = some true ∧
    ersatzfreiheitsstrafeFestzusetzen .strafverfuegung false = some false ∧
    ersatzfreiheitsstrafeFestzusetzen .anonymverfuegung true = some false ∧
    ersatzfreiheitsstrafeFestzusetzen .organstrafverfuegung true = none := by
  decide

/-- § 16 Abs 2 VStG: Höchstmaß der Ersatzfreiheitsstrafe in Tagen. `angedrohtFreiheitsstrafe`: Höchstmaß der angedrohten
    Freiheitsstrafe; sonst was die Vorschrift anderes bestimmt, sonst zwei Wochen; nie über sechs Wochen.
    * @key 10005770/p16/abs2/satz1
    * @key 10005770/p16/abs2/satz2 -/
def ersatzfreiheitsstrafeHoechstTage (angedrohtFreiheitsstrafe andersBestimmt : Option Nat) : Nat :=
  min (angedrohtFreiheitsstrafe.getD (andersBestimmt.getD 14)) 42

/-- § 17 Abs 1 VStG: Verfallen dürfen nur Gegenstände, die dem Täter oder Mitschuldigen gehören oder ihnen trotz erkennbarer
    Verwendung überlassen wurden. `none`: die Verwaltungsvorschrift bestimmt anderes.
    * @key 10005770/p17/abs1 -/
def verfallGegenstandZulaessig (vorschriftBestimmtAnderes eigentumTaeterOderMitschuldiger : Bool)
    (ueberlassenTrotzErkennbarkeit : Wertung) : Option Wertung :=
  if vorschriftBestimmtAnderes then none
  else some (if eigentumTaeterOderMitschuldiger then .ja else ueberlassenTrotzErkennbarkeit)

/-- § 17 Abs 2 VStG: Ist ein Pfand- oder Zurückbehaltungsrecht eines Unbeteiligten nachgewiesen, ist der Verfall nur zulässig, wenn
    dieser fahrlässig beigetragen hat oder beim Erwerb von der Tat wusste oder wissen musste.
    * @key 10005770/p17/abs2 -/
def verfallTrotzRechtDritter (rechtNachgewiesen fahrlaessigBeigetragen wussteOderMusste : Wertung) : Wertung :=
  Grundlagen.Wertung.Wertung.oder (Grundlagen.Wertung.Wertung.nicht rechtNachgewiesen)
    (Grundlagen.Wertung.Wertung.oder fahrlaessigBeigetragen wussteOderMusste)

theorem verfall_und_ersatzfreiheitsstrafe_beispiele :
    ersatzfreiheitsstrafeHoechstTage none none = 14 ∧ ersatzfreiheitsstrafeHoechstTage (some 30) none = 30 ∧
    ersatzfreiheitsstrafeHoechstTage (some 90) none = 42 ∧ ersatzfreiheitsstrafeHoechstTage none (some 7) = 7 ∧
    ersatzfreiheitsstrafeHoechstTage none (some 60) = 42 ∧
    verfallGegenstandZulaessig true true .ja = none ∧ verfallGegenstandZulaessig false true .nein = some .ja ∧
    verfallGegenstandZulaessig false false .nein = some .nein ∧ verfallGegenstandZulaessig false false .ja = some .ja ∧
    verfallTrotzRechtDritter .nein .nein .nein = .ja ∧ verfallTrotzRechtDritter .ja .nein .nein = .nein ∧
    verfallTrotzRechtDritter .ja .ja .nein = .ja ∧ verfallTrotzRechtDritter .ja .nein .ja = .ja := by
  decide

/-! ## Anonymverfügung: Inhalt, Zustellung, Daten (§ 49a Abs 3 bis 10) -/

/-- § 49a Abs 3 VStG: Pflichtangaben der Anonymverfügung. -/
structure AnonymAngaben where
  behoerdeUndDatum : Bool
  tatZeitOrt : Bool
  verletzteVorschrift : Bool
  strafeUndBestimmung : Bool
  belehrung : Bool
  deriving DecidableEq, Repr

/-- § 49a Abs 3 VStG: Sind alle Pflichtangaben vorhanden? Die Folge eines Mangels regelt Abs 3 nicht.
    * @key 10005770/p49a/abs3/satz1
    * @key 10005770/p49a/abs3/z1
    * @key 10005770/p49a/abs3/z2
    * @key 10005770/p49a/abs3/z3
    * @key 10005770/p49a/abs3/z4
    * @key 10005770/p49a/abs3/z5 -/
def anonymAngabenVollstaendig (a : AnonymAngaben) : Bool :=
  a.behoerdeUndDatum && a.tatZeitOrt && a.verletzteVorschrift && a.strafeUndBestimmung && a.belehrung

/-- Zahlungsdaten (§ 49a Abs 4, § 50 Abs 2): als Text und als QR-Code. -/
structure Zahlungsdaten where
  empfaenger : Bool
  ibanUndBic : Bool
  identifikationsnummer : Bool
  alsText : Bool
  alsQrCode : Bool
  deriving DecidableEq, Repr

/-- § 49a Abs 4 und § 50 Abs 2 VStG: Sind die Zahlungsdaten vollständig?
    * @key 10005770/p49a/abs4/satz1
    * @key 10005770/p49a/abs4/z1
    * @key 10005770/p49a/abs4/z2
    * @key 10005770/p49a/abs4/z3
    * @nicht-modelliert 10005770/p49a/abs4/s1: sinngemäße Anwendung der Verordnungsermächtigung des § 50 Abs 5
    * @key 10005770/p50/abs2/satz2
    * @key 10005770/p50/abs2/z1
    * @key 10005770/p50/abs2/z2
    * @key 10005770/p50/abs2/z3 -/
def zahlungsdatenVollstaendig (d : Zahlungsdaten) : Bool :=
  d.empfaenger && d.ibanUndBic && d.identifikationsnummer && d.alsText && d.alsQrCode

/-- § 49a Abs 5 Satz 1 VStG: Zuzustellen an eine Person, die den Täter kennt oder leicht feststellen kann, oder für die ein nach
    § 9 verantwortliches Organ das kann; beides sind begründete Annahmen der Behörde (Wertungen des Aufrufers).
    * @key 10005770/p49a/abs5/satz1 -/
def anonymAdressatGeeignet (kenntSelbst organKennt : Wertung) : Wertung :=
  Grundlagen.Wertung.Wertung.oder kenntSelbst organKennt

/-- § 49a Abs 5 Satz 2 VStG: Die Behörde darf die Anzeige übermitteln, soweit keine Gründe des § 17 Abs 3 AVG entgegenstehen.
    * @key 10005770/p49a/abs5/satz2 -/
def anzeigeUebermittelbar (gruendeNach17Abs3AVG : Wertung) : Wertung := Grundlagen.Wertung.Wertung.nicht gruendeNach17Abs3AVG

/-- § 49a Abs 6 Satz 4 und 5 VStG, § 50 Abs 6 Satz 4, 6 und 7 VStG: Als Zahlung zählt eine Überweisung auf das angegebene Konto
    mit vollständiger und richtiger Identifikationsnummer und mindestens dem Strafbetrag (Cent); maßgebend ist der Tag der
    Gutschrift. `none`: keine zählende Zahlung.
    * @key 10005770/p49a/abs6/satz4
    * @key 10005770/p49a/abs6/satz5
    * @key 10005770/p50/abs6/satz6
    * @key 10005770/p50/abs6/satz7 -/
def zaehlendeGutschrift (ueberweisung idRichtigUndVollstaendig : Bool) (vorgeschriebenCent gezahltCent : Nat) (gutschrift : Tag) :
    Option Tag :=
  if ueberweisung && idRichtigUndVollstaendig && decide (vorgeschriebenCent ≤ gezahltCent) then some gutschrift else none

/-- § 49a Abs 6 Satz 6 VStG: Nach der Gegenstandslosigkeit ist der Sachverhalt zu klären und nachzuforschen.
    * @key 10005770/p49a/abs6/satz6 -/
def nachforschungenEinzuleiten : AnonymStatus → Wertung
  | .gegenstandslos => .ja
  | .bezahlt => .nein
  | .offen => .offen

/-- Verwendung von Daten der Anonymverfügung im elektronischen Verkehr (§ 49a Abs 8 Satz 2). -/
inductive Verknuepfung where
  | nachAbs5
  | nachAbs6
  | andere
  deriving DecidableEq, Repr

/-- § 49a Abs 8 Satz 2 VStG: Jede über Abs 5 und 6 hinausgehende Verknüpfung ist unzulässig.
    * @key 10005770/p49a/abs8/satz2
    * @nicht-modelliert 10005770/p49a/abs8/satz1: Verbot ohne Voraussetzung: keine Erwähnung in Auskünften, keine Berücksichtigung bei der Strafbemessung -/
def verknuepfungZulaessig (v : Verknuepfung) : Bool := v != .andere

/-- § 49a Abs 8 Satz 3 VStG: Physisch zu löschen spätestens sechs Monate nach Gegenstandslosigkeit oder Zahlung (`ereignis`). Ob
    das Ende auf den nächsten Werktag rückt, sagt das Gesetz nicht: dazwischen `offen`.
    * @key 10005770/p49a/abs8/satz3 -/
def loeschungRechtzeitig (k : Kalender) (ereignis : Datum) (geloescht : Tag) : Wertung :=
  if geloescht ≤ (plusMonate ereignis 6).toTag then .ja
  else if geloescht ≤ fristEndeMonate k ereignis 6 then .offen else .nein

/-- § 49a Abs 9 Satz 1 und § 50 Abs 7 Satz 1 VStG: Wurde nicht nach Abs 6 gezahlt und weist der Beschuldigte die Zahlung im
    Verwaltungsstrafverfahren nach, ist der Betrag zurückzuzahlen oder anzurechnen. `false`: nicht nach diesem Satz.
    * @key 10005770/p49a/abs9/satz1
    * @key 10005770/p50/abs7/satz1 -/
def erstattungOderAnrechnung (gemaessAbs6Gezahlt zahlungNachgewiesen : Bool) : Bool := !gemaessAbs6Gezahlt && zahlungNachgewiesen

/-- § 49a Abs 10 und § 50 Abs 7a VStG: Rückzahlung bei höherem Betrag, in Cent: Differenz abzüglich vier Euro. Unterschreitet oder
    erreicht die Differenz vier Euro, nichts. Ob sich ‚dieser Betrag‘ (nicht über vier Euro: keine Rückzahlung) auf den
    Rückzahlungsbetrag oder auf die Differenz bezieht, lässt der Text offen: bei einer Differenz über vier bis acht Euro `none`.
    * @key 10005770/p49a/abs10
    * @key 10005770/p50/abs7a -/
def rueckzahlungCent (vorgeschrieben gezahlt : Nat) : Option Nat :=
  let d := gezahlt - vorgeschrieben
  if d ≤ 400 then some 0 else if 800 < d then some (d - 400) else none

theorem anonym_inhalt_und_zahlung_beispiele :
    anonymAngabenVollstaendig ⟨true, true, true, true, true⟩ = true ∧
    anonymAngabenVollstaendig ⟨true, true, true, true, false⟩ = false ∧
    zahlungsdatenVollstaendig ⟨true, true, true, true, true⟩ = true ∧
    zahlungsdatenVollstaendig ⟨true, true, true, true, false⟩ = false ∧
    anonymAdressatGeeignet .nein .ja = .ja ∧ anonymAdressatGeeignet .nein .nein = .nein ∧
    anzeigeUebermittelbar .nein = .ja ∧ anzeigeUebermittelbar .ja = .nein ∧
    zaehlendeGutschrift true true 5000 5000 10 = some 10 ∧ zaehlendeGutschrift true true 5000 6000 10 = some 10 ∧
    zaehlendeGutschrift true true 5000 4999 10 = none ∧ zaehlendeGutschrift true false 5000 5000 10 = none ∧
    zaehlendeGutschrift false true 5000 5000 10 = none ∧
    nachforschungenEinzuleiten .gegenstandslos = .ja ∧ nachforschungenEinzuleiten .bezahlt = .nein ∧ nachforschungenEinzuleiten .offen = .offen ∧
    verknuepfungZulaessig .nachAbs5 = true ∧ verknuepfungZulaessig .nachAbs6 = true ∧ verknuepfungZulaessig .andere = false ∧
    erstattungOderAnrechnung false true = true ∧ erstattungOderAnrechnung true true = false ∧
    erstattungOderAnrechnung false false = false ∧
    rueckzahlungCent 5000 5400 = some 0 ∧ rueckzahlungCent 5000 5401 = none ∧ rueckzahlungCent 5000 5800 = none ∧
    rueckzahlungCent 5000 5801 = some 401 ∧ rueckzahlungCent 5000 4000 = some 0 := by
  decide

/-- **§ 49a Abs 8 Satz 3:** Anonymverfügung gezahlt am 26. Juni 2026: sechs Monate enden am 26. Dezember 2026 (Samstag, Feiertag);
    Löschung an diesem Tag rechtzeitig, am Montag 28. Dezember offen, am 29. Dezember verspätet. -/
theorem loeschung_am_freien_tag :
    loeschungRechtzeitig kalender2026 ⟨2026, 6, 26⟩ (tagNr 2026 12 26) = .ja ∧
    loeschungRechtzeitig kalender2026 ⟨2026, 6, 26⟩ (tagNr 2026 12 28) = .offen ∧
    loeschungRechtzeitig kalender2026 ⟨2026, 6, 26⟩ (tagNr 2026 12 29) = .nein := by
  decide

/-! ## Organstrafverfügung: Zahlung binnen zwei Wochen (§ 50 Abs 6) -/

/-- § 50 Abs 6 VStG: Letzter Tag der Zahlungsfrist von zwei Wochen; sie beginnt mit Ablauf des Tages der
    Übergabe oder des Hinterlassens am Tatort, endet also zwei Wochen später (§ 32 Abs 2 AVG). Bei Übergabe vom
    22. März bis 30. April 2020 vier Wochen (§ 2 Abs 2 Z 2 COVID-19-VwBG). `none`: vorher übergeben und die Frist reicht
    in diese Zeit.
    * @key 10005770/p50/abs6/satz4
    * @key 10005770/p50/abs6/satz5
    * @key 20011086/p2/abs2/z2 -/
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

/-! ## Organstrafverfügung: Übergabe, Verweigerung, Absehen (§ 50 Abs 2 bis 9) -/

/-- § 50 Abs 1 und 9 VStG: Ermächtigt ist, wen die Behörde ermächtigt; die Organe des öffentlichen Sicherheitsdienstes sind es
    schon nach dem Gesetz (Abs 1, 2 und 8).
    * @key 10005770/p50/abs9
    * @nicht-modelliert 10005770/p50/abs3: Entzug der Ermächtigung nach Ermessen der Behörde
    * @nicht-modelliert 10005770/p50/abs8/satz1: Ermächtigung zur Annahme fremder Währungen oder unbarer Zahlungsmittel
    * @nicht-modelliert 10005770/p50/abs8/satz2: Kostentragung durch den Berechtigten der Geldstrafe -/
def organErmaechtigt (oeffentlicherSicherheitsdienst behoerdlichErmaechtigt : Bool) : Bool :=
  oeffentlicherSicherheitsdienst || behoerdlichErmaechtigt

/-- Wohin die Zahlungsaufforderung kommt (§ 50 Abs 2 Satz 1). -/
inductive Uebergabeart where
  | uebergeben
  | amTatortHinterlassen
  deriving DecidableEq, Repr

/-- § 50 Abs 2 Satz 1 VStG: Dem Beanstandeten übergeben, ohne bestimmte Person am Tatort hinterlassen. `none`: das Organ ist zur
    Zahlungsaufforderung nicht ermächtigt.
    * @key 10005770/p50/abs2/satz1 -/
def zahlungsaufforderung (ermaechtigtZurAufforderung personBeanstandet : Bool) : Option Uebergabeart :=
  if !ermaechtigtZurAufforderung then none
  else if personBeanstandet then some .uebergeben else some .amTatortHinterlassen

/-- § 50 Abs 4 VStG: Angaben der Organstrafverfügung; wird eine Zahlungsaufforderung verwendet, sind auch die Daten für eine
    Anzeige festzuhalten.
    * @key 10005770/p50/abs4/satz1
    * @key 10005770/p50/abs4/satz2 -/
def organAngabenVollstaendig (tatZeitOrtBetragBehoerde zahlungsaufforderungVerwendet datenFuerAnzeige : Bool) : Bool :=
  tatZeitOrtBetragBehoerde && (!zahlungsaufforderungVerwendet || datenFuerAnzeige)

/-- § 50 Abs 5a Satz 1 VStG: Das Organ kann absehen (keine Anzeige), wenn Rechtsgut, Intensität der Beeinträchtigung und
    Verschulden gering sind (alle drei). `nein`: kein Absehen nach Abs 5a.
    * @key 10005770/p50/abs5a/satz1
    * @nicht-modelliert 10005770/p50/abs5a/satz2: Befugnis, auf die Rechtswidrigkeit aufmerksam zu machen, ohne Rechtsfolge -/
def absehenVomMandat (rechtsgutGering intensitaetGering verschuldenGering : Wertung) : Wertung :=
  Grundlagen.Wertung.Wertung.und (Grundlagen.Wertung.Wertung.und rechtsgutGering intensitaetGering) verschuldenGering

/-- § 50 Abs 6 Satz 2 bis 4 und 7 VStG: Status des Organmandats. Verweigerte Zahlung oder Annahme macht es gegenstandslos
    (Anzeige); sonst entscheidet die Gutschrift (`zaehlendeGutschrift`) binnen zwei Wochen (Satz 7: nicht rechtzeitig gezahlt gilt
    als verweigert). `offen` im Frühjahr 2020, wo die Frist selbst offen ist (`organZahlungsfristEnde`).
    * @key 10005770/p50/abs6/satz2
    * @key 10005770/p50/abs6/satz3 -/
def organStatus (k : Kalender) (uebergabe : Tag) (verweigert : Bool) (gutschrift : Option Tag) : AnonymStatus :=
  if verweigert then .gegenstandslos
  else match gutschrift, organZahlungsfristEnde k uebergabe with
    | none, _ => .gegenstandslos
    | some _, none => .offen
    | some g, some ende => if g ≤ ende then .bezahlt else .gegenstandslos

theorem organmandat_beispiele :
    organErmaechtigt true false = true ∧ organErmaechtigt false true = true ∧ organErmaechtigt false false = false ∧
    zahlungsaufforderung true true = some .uebergeben ∧ zahlungsaufforderung true false = some .amTatortHinterlassen ∧
    zahlungsaufforderung false true = none ∧
    organAngabenVollstaendig true false false = true ∧ organAngabenVollstaendig true true false = false ∧
    organAngabenVollstaendig true true true = true ∧ organAngabenVollstaendig false false true = false ∧
    absehenVomMandat .ja .ja .ja = .ja ∧ absehenVomMandat .ja .ja .nein = .nein ∧
    absehenVomMandat .nein .ja .ja = .nein ∧ absehenVomMandat .ja .nein .ja = .nein ∧
    organStatus kalender2026 (tagNr 2026 11 26) false (some (tagNr 2026 12 10)) = .bezahlt ∧
    organStatus kalender2026 (tagNr 2026 11 26) false (some (tagNr 2026 12 11)) = .gegenstandslos ∧
    organStatus kalender2026 (tagNr 2026 11 26) true (some (tagNr 2026 12 1)) = .gegenstandslos ∧
    organStatus kalender2026 (tagNr 2026 11 26) false none = .gegenstandslos ∧
    organStatus kalender2026 (tagNr 2020 3 9) false (some (tagNr 2020 3 20)) = .offen := by
  decide

/-- **§§ 24, 49a, 50 (Lesart der Spannung im Dateikopf):** Vier Wochen ab dem 4. Dezember 2026 enden rechnerisch am 1. Jänner 2027
    (Feiertag); das Modell rechnet bis Montag 4. Jänner. Nach der Gegenlesart (materiell-rechtliche Frist) wäre eine Gutschrift am
    4. Jänner verspätet. -/
theorem zahlungsfrist_freier_tag :
    frei kalender2026 (tagNr 2027 1 1) = true ∧ tagNr 2027 1 1 < tagNr 2027 1 4 ∧
    anonymStatus kalender2026 (tagNr 2026 12 4) (some (tagNr 2027 1 4)) = .bezahlt := by
  decide

/-! ## Allgemeine Bestimmungen (§§ 5, 9, 17, 24) -/

/-- § 5 Abs 1 Satz 1 VStG: Fahrlässigkeit genügt, wenn die Verwaltungsvorschrift nichts anderes bestimmt. `none`: die Vorschrift
    entscheidet. -/
def fahrlaessigkeitGenuegt (vorschriftBestimmtAnderes : Bool) : Option Bool :=
  if vorschriftBestimmtAnderes then none else some true

/-- § 9 Abs 2 Satz 1 und § 9 Abs 2 Satz 2 VStG: Aus dem Kreis der Vertretungsbefugten kann man für das ganze Unternehmen oder für abgegrenzte Bereiche
    bestellen; andere Personen nur für bestimmte räumlich oder sachlich abgegrenzte Bereiche. -/
def beauftragterKreisZulaessig (ausVertretungsberufenen bereichAbgegrenzt : Bool) : Bool :=
  ausVertretungsberufenen || bereichAbgegrenzt

/-- § 9 Abs 2 Satz 1 VStG: Zur Bestellung verpflichtet auf Verlangen der Behörde, soweit es sich als erforderlich erweist.
    Ohne Verlangen nur ein Recht. -/
def bestellungspflicht (behoerdeVerlangt : Bool) (erforderlich : Wertung) : Wertung :=
  if behoerdeVerlangt then erforderlich else .nein

/-- § 9 Abs 4 Satz 1 und § 9 Abs 4 Satz 2 VStG: Hauptwohnsitz im Inland, außer bei Staatsangehörigen eines EWR-Staates, wenn Zustellungen durch
    Staatsvertrag mit dem Wohnsitzstaat oder anders sichergestellt sind. -/
def hauptwohnsitzErfuellt (inland ewrStaatsangehoerig zustellungSichergestellt : Bool) : Bool :=
  inland || (ewrStaatsangehoerig && zustellungSichergestellt)

/-- § 17 Abs 3 Satz 1 VStG: Selbständiger Verfall, wenn keine bestimmte Person verfolgt oder bestraft werden kann und die übrigen
    Voraussetzungen vorliegen.
    * @key 10005770/p17/abs3/satz1
    * @nicht-modelliert 10005770/p17/abs3/satz2: zusätzliche Zustellmöglichkeit durch öffentliche Bekanntmachung -/
def selbstaendigerVerfall (niemandVerfolgbarOderStrafbar : Bool) (uebrigeVoraussetzungen : Wertung) : Wertung :=
  if niemandVerfolgbarOderStrafbar then uebrigeVoraussetzungen else .nein

/-- Die nach § 24 Satz 2 VStG im Verwaltungsstrafverfahren nicht anzuwendenden AVG-Bestimmungen. -/
def avgAusgenommen : List String :=
  ["2", "3", "4", "11", "12", "13 Abs 8", "14 Abs 3 Satz 2", "18a", "37 Satz 2", "39 Abs 3", "39 Abs 4", "39 Abs 5", "41", "42",
   "44a", "44b", "44c", "44d", "44e", "44f", "44g", "51", "57", "57a", "57b", "68 Abs 2", "68 Abs 3", "75", "78", "78a", "79", "81", "82"]

/-- § 24 VStG: Die AVG-Bestimmung `norm` (Schreibweise wie in `avgAusgenommen`) gilt, wenn das VStG nichts anderes bestimmt und sie
    nicht ausgenommen ist. Paragrafen außerhalb der Liste, die das VStG selbst abweichend regelt, gibt `vstgBestimmtAnderes` an.
    * @key 10005770/p24/t1/satz1
    * @key 10005770/p24/t1/satz2 -/
def avgGilt (norm : String) (vstgBestimmtAnderes : Bool) : Bool := !vstgBestimmtAnderes && !avgAusgenommen.contains norm

theorem allgemeine_regeln_beispiele :
    fahrlaessigkeitGenuegt false = some true ∧ fahrlaessigkeitGenuegt true = none ∧
    beauftragterKreisZulaessig true false = true ∧ beauftragterKreisZulaessig false true = true ∧
    beauftragterKreisZulaessig false false = false ∧
    bestellungspflicht true .ja = .ja ∧ bestellungspflicht true .nein = .nein ∧ bestellungspflicht false .ja = .nein ∧
    hauptwohnsitzErfuellt true false false = true ∧ hauptwohnsitzErfuellt false true true = true ∧
    hauptwohnsitzErfuellt false true false = false ∧ hauptwohnsitzErfuellt false false true = false ∧
    selbstaendigerVerfall true .ja = .ja ∧ selbstaendigerVerfall false .ja = .nein ∧ selbstaendigerVerfall true .nein = .nein ∧
    avgGilt "33" false = true ∧ avgGilt "33" true = false ∧ avgGilt "18a" false = false ∧ avgGilt "13 Abs 8" false = false := by
  decide

/-! ## Einspruch gegen die Strafverfügung (§ 49) -/

/-- § 49 Abs 1 VStG: Der Einspruch ist rechtzeitig, wenn er binnen zwei Wochen nach der Zustellung
    erhoben wird (§ 32 Abs 2 und § 33 Abs 2 AVG).
    * @key 10005770/p49/abs1/satz1
    * @nicht-modelliert 10005770/p49/abs1/satz3: Einbringungsstelle; die Folgen einer falschen Stelle regelt § 6 AVG -/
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

/-- § 49 Abs 2 und 3 VStG: Wirkung des Einspruchs.
    * @key 10005770/p49/abs2/satz1
    * @key 10005770/p49/abs2/satz3
    * @key 10005770/p49/abs2/satz4
    * @key 10005770/p49/abs3
    * @nicht-modelliert 10005770/p49/abs2/satz2: Fiktion, der Einspruch ersetzt die Rechtfertigung nach § 40; kein eigener Tatbestand zu prüfen -/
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
    (Euro): höchstens die der Strafverfügung.
    * @key 10005770/p49/abs2/satz5 -/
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
    Verfahren (§§ 40 bis 46)“.
    * @key 10005770/p19/abs1
    * @key 10005770/p19/abs2/satz1
    * @key 10005770/p19/abs2/satz2
    * @key 10005770/p19/abs2/satz4
    * @nicht-modelliert 10005770/p19/abs2/satz3: sinngemäße Anwendung der §§ 32 bis 35 StGB; die Gründe selbst stehen dort -/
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
