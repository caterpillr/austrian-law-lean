import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Vollendung

/-!
# Oberösterreichisches Sozialhilfegesetz 1998: Ersatz für geleistete soziale Hilfe (§§ 45 bis 49 und 52 Oö. SHG)

Fassung: RIS, Landesrecht Oberösterreich, Stand 25. Dezember 2026, CC BY 4.0. Gesetzesnummer 10000617. Dokumentnummern:
§ 45 `LOO40018742`, § 46 `LOO40018743`, § 47 `LOO40018744`, § 48 `LOO40018745`, § 49 `LOO40018746`, § 52 `LOO40018749`
(alle ab 1. Jänner 2018, LGBl. Nr. 39/2018).

Zitate (wörtlich, Auszüge):
* **§ 45:** „Für die Kosten von Leistungen sozialer Hilfe, auf die ein Rechtsanspruch besteht, haben Ersatz zu leisten, soweit
  hiefür nicht bereits Kostenbeiträge nach § 9 Abs. 2 geleistet wurden oder solche ausgeschlossen sind:“
* **§ 46:** „Die Empfängerin bzw. der Empfänger sozialer Hilfe ist zum Ersatz der für sie bzw. ihn aufgewendeten Kosten
  verpflichtet, wenn 1. sie bzw. er zu hinreichendem Einkommen (§ 9) gelangt; 2. nachträglich bekannt wird, dass sie bzw. er zur
  Zeit der Hilfeleistung hinreichendes Einkommen hatte.“
* **§ 47 Abs 1:** „Gesetzlich zum Unterhalt verpflichtete Angehörige der Empfängerin bzw. des Empfängers sozialer Hilfe haben im
  Rahmen ihrer Unterhaltspflicht Ersatz zu leisten. Eine Ersatzpflicht besteht nicht, wenn der Ersatz wegen des Verhaltens der
  Hilfeempfängerin bzw. des Hilfeempfängers gegenüber der unterhaltspflichtigen Person sittlich nicht gerechtfertigt wäre, oder
  wenn durch den Ersatz der Erfolg der Hilfe, insbesondere im Hinblick auf die nach § 2 zu beachtenden Grundsätze, gefährdet
  würde.“
* **§ 47 Abs 2:** „Nicht zum Ersatz nach Abs. 1 herangezogen werden dürfen: 1. Großeltern und Enkel des Hilfeempfängers;
  2. Minderjährige für soziale Hilfe, die ihren Eltern (einem Elternteil) geleistet wurde; 3. volljährige Kinder für soziale Hilfe,
  die ihren Eltern (einem Elternteil) in einer stationären Einrichtung geleistet wurde.“
* **§ 48:** „Eltern haben für soziale Hilfe, die ihrem Kind in stationären Einrichtungen und in spezifischen Wohnformen ab dem auf
  die Vollendung des 18. Lebensjahres folgenden Monat geleistet wird, in dem Ausmaß Ersatz zu leisten, als sie für dieses Kind auf
  Grund gesetzlicher, vertraglicher oder statutarischer Bestimmungen auch über diesen Zeitpunkt hinaus Anspruch auf Leistungen
  haben oder solche Leistungen geltend machen können .“
* **§ 49 Abs 1:** „Vertraglich oder gerichtlich festgesetzte Ansprüche der Empfängerin bzw. des Empfängers sozialer Hilfe gegen
  einen Dritten, die der Deckung jenes Bedarfes dienen, der die Leistung sozialer Hilfe erforderlich gemacht hat,“ … „gehen für den Zeitraum, in dem soziale Hilfe geleistet wurde, bis zur Höhe der aufgewendeten Kosten auf den
  Träger sozialer Hilfe über, sobald dieser dem Dritten hievon schriftlich Anzeige erstattet hat. Dies gilt nicht für Ansprüche auf
  laufende Ausgedingeleistungen gegenüber Kindern und Enkelkindern und deren jeweiligen Ehegatten oder eingetragenen Partnerinnen
  oder Partnern auf Grund eines Übergabsvertrages, sofern Hilfe in einer stationären Einrichtung oder nach Vollendung des
  60. Lebensjahres geleistet wurde.“
* **§ 49 Abs 2:** „Abs. 1 gilt auch für Schadenersatzansprüche, die der Empfängerin bzw. dem Empfänger sozialer Hilfe auf Grund
  eines Unfalls oder eines sonstigen Ereignisses zustehen, soweit es sich dabei nicht um Schmerzensgeld handelt.“
* **§ 52 Abs 1:** „Ansprüche gemäß §§ 45 bis 49 dürfen nicht geltend gemacht werden, wenn dadurch die wirtschaftliche Existenz der
  leistungspflichtigen Person und der ihr gegenüber unterhaltsberechtigten Angehörigen sowie der Lebensgefährtin oder des
  Lebensgefährten bzw. der Lebenspartnerin oder des Lebenspartners gefährdet wird.“
* **§ 52 Abs 5:** „Der Kostenersatz ist teilweise oder gänzlich nachzusehen, wenn 1. durch ihn der Erfolg sozialer Hilfe gefährdet
  wird, 2. er zu besonderen Härten für die kostenersatzpflichtige Person führt oder 3. das Verfahren mit einem Aufwand verbunden
  ist, der in keinem Verhältnis zu den Kosten der in Anspruch genommenen sozialen Hilfe steht.“

## Geltungsbeginn

Alle Funktionen mit Datum nehmen den Tag, an dem über den Ersatz entschieden wird (`entscheidung`), und antworten vor dem
1. Jänner 2018 mit `none`. Die frühere Fassung (bis 31. Dezember 2017, Dokumentnummern `LOO40011516` bis `LOO40011519`) kannte
zusätzlich Ersatzpflichten der Erben und der Beschenkten, verlangte Ersatz auch aus Vermögen und zog den Stichtag der Vollendung
beim Ersatz der Eltern bei 19 Jahren. **Lesart:** Dass der Entscheidungstag und nicht der Tag der Hilfeleistung die Fassung
bestimmt, folgt einem Rechtssatz, der zur früheren Fassung (§ 46 Abs 1 Z 3, Vermögensverwertung) ergangen ist (unten); er gilt nach
seinem Wortlaut für Kostenersatzpflichten überhaupt. Die Novelle LGBl. Nr. 39/2018 (kundgemacht am 30. Mai 2018) enthält
keine Übergangsbestimmung; ihr Art. III lautet: ‚Dieses Landesgesetz tritt mit 1. Jänner 2018 in Kraft.‘

**§ 330a ASVG** (Verfassungsbestimmung, seit 1. Jänner 2018) verbietet im Rahmen der Sozialhilfe den Zugriff auf das Vermögen von
Personen in stationären Pflegeeinrichtungen, ihrer Angehörigen, Erben und Geschenknehmer zur Abdeckung der Pflegekosten; § 707a
Abs 2 ASVG (`NOR40196132`, Verfassungsbestimmung) sagt: „Ab diesem Zeitpunkt dürfen Ersatzansprüche nicht mehr geltend gemacht
werden, laufende Verfahren sind einzustellen.“ Die §§ 46 bis 48 in der geltenden Fassung knüpfen an Einkommen, Unterhalt und Leistungen
an, nicht an Vermögen; ob einzelne nach § 49 übergehende Ansprüche ein unzulässiger Zugriff auf Vermögen sind, ist nicht modelliert
(`vermoegenszugriff` ist Eingabe).

## Rechtsprechung

Abfragen (RIS, 25. Dezember 2026): `judikatur "SHG Oö 1998 §45"`, `§46`, `§47`, `§49`, `§52` beim VwGH (3, 4, 0, 2 und 1
Rechtssätze, gelesen); Justiz, Entscheidungstexte (‚Oö. Sozialhilfegesetz UND Ersatz‘): 17 Treffer, die Liste gesichtet,
im Volltext gelesen nur 5 Ob 10/25v (unten).

* VwGH 30. 1. 2019, Ra 2018/10/0100 (ECLI:AT:VWGH:2019:RA2018100100.L02), zu § 45 Z 1 und § 46 Abs 1 Z 3, Stammrechtssatz
  Ra 2018/10/0044: »Im Falle der Kostenersatzpflicht nach den Sozialhilfebestimmungen ist die Sach- und Rechtslage im Zeitpunkt
  der Erlassung der angefochtenen Entscheidung maßgeblich«.
* VwGH 8. 10. 2014, 2013/10/0148 (ECLI:AT:VWGH:2014:2013100148.X01): »Voraussetzung für den Eintritt der in § 49 Abs. 1 OÖ SHG 1998
  normierten Legalzession ist eine diesbezügliche an den Dritten gerichtete schriftliche Anzeige durch den Träger sozialer Hilfe«.

* OGH 28. 6. 2007, 2 Ob 39/07k (RS0122268), zu § 49 Abs 2 in der früheren Fassung: »Für einen Übergang von
  Schadenersatzansprüchen gemäß § 49 Abs 2 Oö SHG auf den Träger sozialer Hilfe ist gemäß Abs 1 dieser Bestimmung auch erforderlich, dass sie vertraglich oder gerichtlich festgesetzt sind.«
* OGH 30. 7. 2026, 5 Ob 10/25v (ECLI:AT:OGH0002:2026:0050OB00010.25V.0730.000), Entscheidungstext: »Ein Unterhaltsanspruch, der in einem Vergleich nicht beziffert, sondern nur durch einen Prozentsatz des (betragsmäßig nicht angeführten) Nettoeinkommens angegeben ist, ist daher (noch) nicht iSd § 49 Abs 1 Oö SHG „festgesetzt“ und kann daher nicht Gegenstand einer Legalzession nach dieser Bestimmung sein.«
* Die Rechtssätze zu § 48 beim VwGH betreffen die frühere Regel für Geschenknehmer. Beim LVwG Oberösterreich zu den
  §§ 45 bis 49 und 52 je 0 Treffer (25. Dezember 2026).

## Spannungen

### Schadenersatzansprüche gehen erst über, wenn sie festgesetzt sind
**Art:** Ergänzung

**Wortlaut:** § 49 Abs 2 „Abs. 1 gilt auch für Schadenersatzansprüche, die der Empfängerin bzw. dem Empfänger sozialer Hilfe auf
Grund eines Unfalls oder eines sonstigen Ereignisses zustehen“ (`LOO40018746`)

**Rechtsprechung:** OGH 2 Ob 39/07k, 28. 6. 2007, RS0122268: »ist gemäß Abs 1 dieser Bestimmung auch erforderlich, dass sie vertraglich oder gerichtlich festgesetzt sind«

**Modell:** folgt dem OGH; ein zustehender, aber nicht festgesetzter Schadenersatzanspruch geht nicht über
(`schadenersatz_nur_festgesetzt`).

## Befunde

* **Vor 2018 ist nichts gerechnet (`vor_2018_none`).**
* **Als Angehörige nach § 47 zahlen Großeltern und Enkel nie (`grosseltern_enkel_nie`), volljährige Kinder nicht für das Heim der
  Eltern (`kinder_nie_fuer_heim`).** § 47 Abs 2 gilt nur für Abs 1: Vertraglich oder gerichtlich festgesetzte Ansprüche können nach § 49
  trotzdem übergehen (`gehtUeber`). Für ambulante Hilfe an die Eltern schließt der Wortlaut volljährige Kinder nicht aus.
* **Wo ein Kostenbeitrag ausgeschlossen ist (nach § 9 Abs 3 bei Beratung), ist nach § 45 auch nichts zu ersetzen** (ausgewiesen in
  `ersatzfaehigCent`).
* **Existenzgefährdung sperrt jede Geltendmachung (`existenz_sperrt`; ohne Gefährdung ist damit noch nichts erlaubt), die Härte verlangt
  Nachsicht (`haerte_nachsicht`):**
  § 52 Abs 5 sagt „ist … nachzusehen“, anders als die „kann“-Vorschrift des § 28 Abs 6 für die Rückerstattung.

## Nicht modelliert

* § 50 (Sozialversicherungsträger), § 52 Abs 2 bis 4 und 6 (Vergleich, Bescheid, Teilbeträge, Hinweis), die Verordnung nach § 52 Abs 1 Satz 2.
* Die Höhe der Unterhaltspflicht (Eingabe) und der Ansprüche nach § 48 (Eingabe).
* Ersatz nach den früheren Fassungen.
* Die Sozialhilfe zum Lebensunterhalt und Wohnen: Für sie gilt das Oö. Sozialhilfe-Ausführungsgesetz (Ersatz dort §§ 29 bis 34).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 45 bis 49 und 52 Oö. SHG 1998 (Ersatz, Übergang von Ansprüchen) | `grosseltern_enkel_nie`, `kinder_nie_fuer_heim`, `schadenersatz_nur_festgesetzt`

namespace AustrianLawLean.OoeSHG.Ersatz

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Vollendung (einig tag)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Wertung.Wertung (und oder nicht)

/-- Seit diesem Tag gelten die §§ 45 bis 52 in der Fassung LGBl. Nr. 39/2018. -/
def giltAb : Datum := ⟨2018, 1, 1⟩

/-! ## Umfang (§ 45) -/

/-- § 45: Ersatzfähig sind die Kosten von Leistungen mit Rechtsanspruch, soweit nicht schon ein Kostenbeitrag nach § 9 Abs 2 geleistet
    wurde; sind Kostenbeiträge ausgeschlossen (`beitragAusgeschlossen`), ist nichts zu ersetzen. Beträge in Cent. -/
def ersatzfaehigCent (rechtsanspruch beitragAusgeschlossen : Bool) (kosten beitrag : Nat) : Nat :=
  if rechtsanspruch && !beitragAusgeschlossen then kosten - beitrag else 0

/-- Ausgewiesen (entfaltet die Definition): Ist der Kostenbeitrag ausgeschlossen oder besteht kein Rechtsanspruch, ist nichts zu ersetzen. -/
theorem ohne_beitrag_kein_ersatz (r : Bool) (k b : Nat) :
    ersatzfaehigCent r true k b = 0 ∧ ersatzfaehigCent false r k b = 0 := by
  simp [ersatzfaehigCent]

example : ersatzfaehigCent true false 100000 30000 = 70000 ∧ ersatzfaehigCent true false 30000 100000 = 0 ∧
    ersatzfaehigCent true true 100000 0 = 0 ∧ ersatzfaehigCent false false 100000 0 = 0 := by decide

/-- § 45 und § 47 Abs 1 („im Rahmen ihrer Unterhaltspflicht“): Höchstens die ersatzfähigen Kosten und höchstens der Betrag, der im
    Rahmen der Unterhaltspflicht liegt (`unterhalt`, Eingabe). -/
def unterhaltsersatzCent (ersatzfaehig unterhalt : Nat) : Nat := min ersatzfaehig unterhalt

/-- **Nie mehr als die Kosten und nie mehr als der Unterhalt.** -/
theorem unterhaltsersatz_grenzen (k u : Nat) : unterhaltsersatzCent k u ≤ k ∧ unterhaltsersatzCent k u ≤ u := by
  unfold unterhaltsersatzCent; omega

example : unterhaltsersatzCent 100000 40000 = 40000 ∧ unterhaltsersatzCent 30000 40000 = 30000 := by decide
example : unterhaltsersatzCent 100000 40000 ≤ 100000 := (unterhaltsersatz_grenzen _ _).1

/-! ## Empfänger (§ 46) -/

/-- § 46: Der Empfänger ersetzt, wenn er zu hinreichendem Einkommen gelangt oder nachträglich bekannt wird, dass er während der Hilfe
    hinreichendes Einkommen hatte (beide Wege getrennt als Wertung, weil „hinreichend“ nach § 9 zu beurteilen ist). -/
def empfaengerGrund (gelangt hatteNachtraeglichBekannt : Wertung) : Wertung := oder gelangt hatteNachtraeglichBekannt

/-- § 46 mit dem Geltungsbeginn. Nur der Grund nach § 46; der Rechtsanspruch (§ 45) und die Existenzgefährdung (§ 52) sind
    gesondert. -/
def empfaengerPflicht (entscheidung : Datum) (gelangt hatte : Wertung) : Option Wertung :=
  if Datum.lt entscheidung giltAb then none else some (empfaengerGrund gelangt hatte)

example : empfaengerPflicht ⟨2017, 12, 31⟩ .ja .ja = none ∧ empfaengerPflicht ⟨2018, 1, 1⟩ .nein .nein = some .nein ∧
    empfaengerPflicht ⟨2026, 5, 1⟩ .ja .nein = some .ja ∧ empfaengerPflicht ⟨2026, 5, 1⟩ .nein .ja = some .ja ∧
    empfaengerPflicht ⟨2026, 5, 1⟩ .offen .nein = some .offen := by decide +kernel

/-! ## Angehörige (§ 47) -/

/-- Die Stellung der angehörigen Person zur Empfängerin oder zum Empfänger der Hilfe. -/
inductive Angehoerige where
  /-- Ehegatte oder eingetragene Partnerin, Partner. -/
  | ehegatte
  /-- Elternteil. -/
  | elternteil
  /-- Kind, `minderjaehrig`. -/
  | kind (minderjaehrig : Bool)
  | grosselternteil
  | enkel
  /-- Eine andere gesetzlich zum Unterhalt verpflichtete Person. -/
  | sonstige
deriving DecidableEq

/-- § 47 Abs 2: Wer nicht nach Abs 1 herangezogen werden darf. Bei `kind` ist angenommen, dass die Hilfe dem Elternteil geleistet wurde;
    `stationaer`: in einer stationären Einrichtung. -/
def ausgenommen (wer : Angehoerige) (stationaer : Bool) : Bool :=
  match wer with
  | .grosselternteil | .enkel => true
  | .kind true => true
  | .kind false => stationaer
  | _ => false

/-- § 47 Abs 1 und 2: Ersatzpflicht einer unterhaltspflichtigen Person. `unterhaltspflichtig`, `sittlichNichtGerechtfertigt`
    (wegen des Verhaltens der Empfängerin oder des Empfängers) und `erfolgGefaehrdet` sind Wertungen. `none` vor 2018. -/
def angehoerigePflicht (entscheidung : Datum) (wer : Angehoerige) (stationaer : Bool)
    (unterhaltspflichtig sittlichNichtGerechtfertigt erfolgGefaehrdet : Wertung) : Option Wertung :=
  if Datum.lt entscheidung giltAb then none
  else some (if ausgenommen wer stationaer then .nein
    else und unterhaltspflichtig (und (nicht sittlichNichtGerechtfertigt) (nicht erfolgGefaehrdet)))

/-- **Als Angehörige nach § 47 Abs 1 zahlen Großeltern und Enkel nie,** was immer die Wertungen sagen (ein festgesetzter Anspruch
    kann nach § 49 trotzdem übergehen). -/
theorem grosseltern_enkel_nie (s : Bool) (u g e : Wertung) (t : Datum) (h : ¬ Datum.lt t giltAb = true) :
    angehoerigePflicht t .grosselternteil s u g e = some .nein ∧ angehoerigePflicht t .enkel s u g e = some .nein := by
  simp [angehoerigePflicht, ausgenommen, h]

/-- **Als Angehörige nach § 47 Abs 1 zahlen Kinder für das Heim der Eltern nie,** ob minderjährig oder volljährig (§ 49 bleibt). -/
theorem kinder_nie_fuer_heim (m : Bool) (u g e : Wertung) (t : Datum) (h : ¬ Datum.lt t giltAb = true) :
    angehoerigePflicht t (.kind m) true u g e = some .nein := by
  cases m <;> simp [angehoerigePflicht, ausgenommen, h]

/-- Beispiel zu beiden Sätzen. -/
example : angehoerigePflicht ⟨2026, 5, 1⟩ (.kind false) true .ja .nein .nein = some .nein :=
  kinder_nie_fuer_heim false .ja .nein .nein ⟨2026, 5, 1⟩ (by decide +kernel)
example : angehoerigePflicht ⟨2026, 5, 1⟩ .enkel false .ja .nein .nein = some .nein :=
  (grosseltern_enkel_nie false .ja .nein .nein ⟨2026, 5, 1⟩ (by decide +kernel)).2

example : angehoerigePflicht ⟨2026, 5, 1⟩ (.kind false) false .ja .nein .nein = some .ja ∧
    angehoerigePflicht ⟨2026, 5, 1⟩ (.kind true) false .ja .nein .nein = some .nein ∧
    angehoerigePflicht ⟨2026, 5, 1⟩ .ehegatte true .ja .nein .nein = some .ja ∧
    angehoerigePflicht ⟨2026, 5, 1⟩ .elternteil true .ja .ja .nein = some .nein ∧
    angehoerigePflicht ⟨2026, 5, 1⟩ .elternteil true .ja .nein .ja = some .nein ∧
    angehoerigePflicht ⟨2026, 5, 1⟩ .sonstige false .nein .nein .nein = some .nein ∧
    angehoerigePflicht ⟨2026, 5, 1⟩ .ehegatte false .offen .nein .nein = some .offen ∧
    angehoerigePflicht ⟨2017, 12, 31⟩ .ehegatte false .ja .nein .nein = none := by decide +kernel

/-! ## Eltern volljähriger Personen (§ 48) -/

/-- § 48 (‚ab dem auf die Vollendung des 18. Lebensjahres folgenden Monat‘): Erfasst die Hilfe im Monat `jahr`/`monat`? Der Tag der
    Vollendung eines Lebensjahres ist bei Geburt am Monatsersten in zwei Lesarten um einen Tag verschieden
    (`Grundlagen.Vollendung`); wo beide dasselbe ergeben, steht die Antwort fest. -/
def monatErfasst (geburt : Datum) (jahr monat : Nat) : Wertung :=
  einig fun l =>
    let v := tag l geburt 18
    decide (v.jahr < jahr ∨ (v.jahr = jahr ∧ v.monat < monat))

/-- Betrag nach § 48 allein (`some 0` heißt: nach § 48 nichts; wie er sich zum Unterhaltsersatz nach § 47 verhält, sagt das Gesetz
    nicht). Ob die Kosten nach § 45 ersatzfähig sind (`ersatzfaehig`) und § 52 sind gesondert. § 48: Ersatz der Eltern in Höhe der Leistungen, die sie für das Kind noch beanspruchen können (`leistungen`, Eingabe, Cent), höchstens
    der ersatzfähigen Kosten, für Hilfe in stationären Einrichtungen und spezifischen Wohnformen (`heim`). `none` vor 2018 und wenn
    die Lebensalter-Lesart offen ist, außerdem bei unmöglichen Eingaben (Monat außerhalb 1 bis 12 oder Hilfe nach dem Monat der
    Entscheidung). -/
def elternersatzCent (entscheidung geburt : Datum) (jahr monat : Nat) (heim : Bool) (ersatzfaehig leistungen : Nat) : Option Nat :=
  if Datum.lt entscheidung giltAb then none
  else if monat < 1 || 12 < monat || decide (entscheidung.jahr < jahr ∨ (entscheidung.jahr = jahr ∧ entscheidung.monat < monat)) then none
  else if !heim then some 0
  else match monatErfasst geburt jahr monat with
    | .ja => some (min ersatzfaehig leistungen)
    | .nein => some 0
    | .offen => if min ersatzfaehig leistungen = 0 then some 0 else none

/-- **Ohne Leistungen für das Kind kein Ersatz:** Können die Eltern nichts mehr beanspruchen, ist nichts zu ersetzen. -/
theorem eltern_ohne_leistungen (t g : Datum) (j m k : Nat) (h : Bool) (ht : ¬ Datum.lt t giltAb = true)
    (hm : ¬ (decide (m < 1) || decide (12 < m) || decide (t.jahr < j ∨ (t.jahr = j ∧ t.monat < m))) = true) :
    elternersatzCent t g j m h k 0 = some 0 := by
  unfold elternersatzCent
  rw [ite_eq_right ht, ite_eq_right hm]
  split
  · rfl
  · cases monatErfasst g j m <;> simp

example : elternersatzCent ⟨2026, 5, 1⟩ ⟨2008, 3, 15⟩ 2026 4 true 100000 30000 = some 30000 ∧
    elternersatzCent ⟨2026, 5, 1⟩ ⟨2008, 3, 15⟩ 2026 3 true 100000 30000 = some 0 ∧
    elternersatzCent ⟨2026, 5, 1⟩ ⟨2008, 3, 15⟩ 2026 4 false 100000 30000 = some 0 ∧
    elternersatzCent ⟨2026, 5, 1⟩ ⟨2008, 3, 1⟩ 2026 3 true 100000 30000 = none ∧
    elternersatzCent ⟨2026, 5, 1⟩ ⟨2008, 3, 1⟩ 2026 4 true 100000 30000 = some 30000 ∧
    elternersatzCent ⟨2026, 5, 1⟩ ⟨2008, 3, 1⟩ 2026 2 true 100000 30000 = some 0 ∧
    elternersatzCent ⟨2017, 12, 31⟩ ⟨1990, 1, 1⟩ 2017 6 true 100000 30000 = none := by decide +kernel

/-- Beispiel: Anwendung von `eltern_ohne_leistungen`. -/
example : elternersatzCent ⟨2026, 5, 1⟩ ⟨2008, 3, 15⟩ 2026 4 true 100000 0 = some 0 :=
  eltern_ohne_leistungen _ _ _ _ _ _ (by decide +kernel) (by decide +kernel)

/-- **Unmögliche Eingaben:** Monat 0 oder 13 und Hilfe nach dem Monat der Entscheidung geben keine Antwort; der Monat der Entscheidung
    selbst zählt. -/
example : elternersatzCent ⟨2026, 5, 1⟩ ⟨2000, 1, 1⟩ 2026 0 true 100 100 = none ∧
    elternersatzCent ⟨2026, 5, 1⟩ ⟨2000, 1, 1⟩ 2025 13 true 100 100 = none ∧
    elternersatzCent ⟨2026, 5, 1⟩ ⟨2000, 1, 1⟩ 2025 12 true 100 100 = some 100 ∧
    elternersatzCent ⟨2026, 5, 1⟩ ⟨2000, 1, 1⟩ 2026 5 true 100 100 = some 100 ∧
    elternersatzCent ⟨2026, 5, 1⟩ ⟨2000, 1, 1⟩ 2026 6 true 100 100 = none ∧
    elternersatzCent ⟨2026, 5, 1⟩ ⟨2000, 1, 1⟩ 2027 1 false 100 100 = none := by decide +kernel

/-! ## Übergang von Ansprüchen (§ 49) -/

/-- Der Anspruch gegen den Dritten, der nach § 49 übergehen kann. -/
inductive Anspruchsart where
  /-- Vertraglich oder gerichtlich festgesetzter Anspruch, der denselben Bedarf deckt. ‚Festgesetzt‘ heißt ziffernmäßig bestimmt;
      ein Prozentsatz eines betragsmäßig nicht angeführten Nettoeinkommens genügt nicht (OGH 5 Ob 10/25v). -/
  | festgesetzt
  /-- Laufende Ausgedingeleistung aus einem Übergabsvertrag gegen Kinder, Enkel oder deren Ehegatten oder Partner. -/
  | ausgedinge
  /-- Schadenersatz aus Unfall oder sonstigem Ereignis, ohne Schmerzengeld; `festgesetzt`: vertraglich oder gerichtlich
      festgesetzt (OGH 2 Ob 39/07k). Vorausgesetzt ist, dass er denselben Bedarf deckt (Lesart: Abs 2 verweist auf Abs 1). -/
  | schadenersatz (festgesetzt : Bool)
  | schmerzengeld
  /-- Ein Anspruch, der weder festgesetzt noch Schadenersatz ist. -/
  | sonstiger
deriving DecidableEq

/-- § 49 Abs 1 und 2: Geht der Anspruch für den Zeitraum der Hilfe auf den Träger über? `angezeigt`: schriftliche Anzeige an den
    Dritten; `stationaer` und `nach60`: Hilfe in stationärer Einrichtung oder nach Vollendung des 60. Lebensjahres;
    `vermoegenszugriff`: ein nach § 330a ASVG unzulässiger Zugriff auf Vermögen bei stationärer Pflege (Eingabe; bei `offen` offen).
    `none` vor 2018. -/
def gehtUeber (entscheidung : Datum) (art : Anspruchsart) (angezeigt stationaer nach60 : Bool) (vermoegenszugriff : Wertung) :
    Option Wertung :=
  if Datum.lt entscheidung giltAb then none
  else
    let grund := angezeigt && match art with
      | .festgesetzt => true
      | .schadenersatz f => f
      | .ausgedinge => !(stationaer || nach60)
      | .schmerzengeld | .sonstiger => false
    some (if !grund then .nein else if stationaer then nicht vermoegenszugriff else .ja)

/-- **Ohne schriftliche Anzeige geht nichts über.** -/
theorem ohne_anzeige_kein_uebergang (t : Datum) (a : Anspruchsart) (s n : Bool) (v : Wertung) (h : ¬ Datum.lt t giltAb = true) :
    gehtUeber t a false s n v = some .nein := by
  simp [gehtUeber, h]

example : gehtUeber ⟨2026, 5, 1⟩ .festgesetzt false true true .nein = some .nein :=
  ohne_anzeige_kein_uebergang _ _ _ _ _ (by decide +kernel)

example : gehtUeber ⟨2026, 5, 1⟩ .festgesetzt true false false .nein = some .ja ∧
    gehtUeber ⟨2026, 5, 1⟩ .festgesetzt true true false .ja = some .nein ∧
    gehtUeber ⟨2026, 5, 1⟩ .festgesetzt true true false .offen = some .offen ∧
    gehtUeber ⟨2026, 5, 1⟩ .ausgedinge true false false .nein = some .ja ∧
    gehtUeber ⟨2026, 5, 1⟩ .ausgedinge true true false .nein = some .nein ∧
    gehtUeber ⟨2026, 5, 1⟩ .ausgedinge true false true .nein = some .nein ∧
    gehtUeber ⟨2026, 5, 1⟩ (.schadenersatz true) true false false .nein = some .ja ∧
    gehtUeber ⟨2026, 5, 1⟩ .schmerzengeld true false false .nein = some .nein ∧
    gehtUeber ⟨2026, 5, 1⟩ .sonstiger true false false .nein = some .nein ∧
    gehtUeber ⟨2017, 12, 31⟩ .festgesetzt true false false .nein = none := by decide +kernel

/-- **Ein nicht festgesetzter Schadenersatzanspruch geht nicht über** (OGH 2 Ob 39/07k), auch nicht nach der Anzeige. -/
theorem schadenersatz_nur_festgesetzt (t : Datum) (a s n : Bool) (v : Wertung) (h : ¬ Datum.lt t giltAb = true) :
    gehtUeber t (.schadenersatz false) a s n v = some .nein := by
  cases a <;> simp [gehtUeber, h]

example : gehtUeber ⟨2026, 5, 1⟩ (.schadenersatz false) true false false .nein = some .nein :=
  schadenersatz_nur_festgesetzt _ _ _ _ _ (by decide +kernel)

/-! ## Angehörige: alles zusammen (§§ 45, 47, 52 Abs 1) -/

/-- Schuldet eine angehörige Person Ersatz? `pflicht`: das Ergebnis von `angehoerigePflicht` (§ 47); dazu der Rechtsanspruch auf die
    Leistung und kein ausgeschlossener Kostenbeitrag (§ 45), keine Existenzgefährdung (§ 52 Abs 1). Die Nachsicht nach § 52 Abs 5, die
    Höhe und die Verjährung (§ 51, `Verjaehrung.verjaehrt`) bleiben gesondert: `ja` sagt nicht, dass noch geltend gemacht werden darf. -/
def angehoerigeSchuldet (rechtsanspruch beitragAusgeschlossen : Bool) (existenzGefaehrdet pflicht : Wertung) : Wertung :=
  und (Wertung.ofBool (rechtsanspruch && !beitragAusgeschlossen)) (und (nicht existenzGefaehrdet) pflicht)

example : angehoerigeSchuldet true false .nein .ja = .ja ∧ angehoerigeSchuldet false false .nein .ja = .nein ∧
    angehoerigeSchuldet true true .nein .ja = .nein ∧ angehoerigeSchuldet true false .ja .ja = .nein ∧
    angehoerigeSchuldet true false .offen .ja = .offen := by decide

/-! ## Geltendmachung und Nachsicht (§ 52) -/

/-- § 52 Abs 1: Die Geltendmachung ist verboten, wenn dadurch die wirtschaftliche Existenz der Ersatzpflichtigen, der
    Unterhaltsberechtigten oder der Lebenspartner gefährdet wird (Wertung). Ohne Gefährdung ist damit noch nichts erlaubt
    (Verjährung, die Grenzen der Verordnung nach Satz 2): `offen`, nie `ja`. -/
def geltendmachbar (existenzGefaehrdet : Wertung) : Wertung :=
  match existenzGefaehrdet with
  | .ja => .nein
  | .nein | .offen => .offen

/-- **Existenzgefährdung sperrt die Geltendmachung.** Ausgewiesen (entfaltet `geltendmachbar`). -/
theorem existenz_sperrt : geltendmachbar .ja = .nein ∧ geltendmachbar .nein = .offen ∧ geltendmachbar .offen = .offen := by decide

/-- § 52 Abs 5: Die Nachsicht ist zwingend (mindestens zum Teil), wenn eine der drei Voraussetzungen vorliegt. -/
inductive Nachsicht where
  /-- Mindestens teilweise nachzusehen; wie viel, sagt das Gesetz nicht. -/
  | zwingend
  | keine
  | offen
deriving DecidableEq

/-- § 52 Abs 5 Z 1 bis 3 (Wertungen: Erfolg gefährdet, besondere Härte, unverhältnismäßiger Verfahrensaufwand). -/
def nachsicht (erfolgGefaehrdet haerte aufwand : Wertung) : Nachsicht :=
  match oder erfolgGefaehrdet (oder haerte aufwand) with
  | .ja => .zwingend
  | .nein => .keine
  | .offen => .offen

/-- **Jede der drei Voraussetzungen genügt** für die zwingende Nachsicht; ohne alle drei gibt es keine nach Abs 5.
    Ausgewiesen (entfaltet `nachsicht`). -/
theorem haerte_nachsicht (a b : Wertung) :
    nachsicht .ja a b = .zwingend ∧ nachsicht a .ja b = .zwingend ∧ nachsicht a b .ja = .zwingend ∧
      nachsicht .nein .nein .nein = .keine := by
  cases a <;> cases b <;> decide

example : nachsicht .nein .ja .nein = .zwingend := (haerte_nachsicht .nein .nein).2.1
example : nachsicht .nein .offen .nein = .offen := by decide

/-! ## Geltungsbeginn -/

/-- **Vor dem 1. Jänner 2018 ist nichts gerechnet:** Die Funktionen mit Entscheidungstag antworten mit `none`. -/
theorem vor_2018_none (t : Datum) (h : Datum.lt t giltAb = true) (w w2 w3 : Wertung) (a : Angehoerige) (s : Bool) (g : Datum)
    (j m k l : Nat) (art : Anspruchsart) (x y z : Bool) :
    empfaengerPflicht t w w2 = none ∧ angehoerigePflicht t a s w w2 w3 = none ∧ elternersatzCent t g j m s k l = none ∧
      gehtUeber t art x y z w = none := by
  simp [empfaengerPflicht, angehoerigePflicht, elternersatzCent, gehtUeber, h]

example : empfaengerPflicht ⟨2017, 6, 30⟩ .ja .ja = none := (vor_2018_none _ (by decide +kernel) .ja .ja .ja .ehegatte false ⟨2000, 1, 1⟩ 2017 1 0 0 .festgesetzt false false false).1

end AustrianLawLean.OoeSHG.Ersatz
