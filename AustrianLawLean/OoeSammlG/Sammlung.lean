import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.DatumZurueck

/-!
# Oö. Sammlungsgesetz 1996: Bewilligung, Konkursausschluss und Strafrahmen (§ 2 Abs 3 bis 8, § 6)

Keine Rechtsauskunft. Siehe README.

Gesetz: Oö. Sammlungsgesetz 1996 (‚Oö. Sammlungsgesetz 1996‘), Gesetzesnummer 10000529, Landesrecht Oberösterreich.

Fassung: Gesetzesnummer 10000529, RIS, geltend am 1. Jänner 2027. § 1 (`LOO40022351`, seit 29. 6. 2021), § 2 (`LOO40022352`, seit 29. 6. 2021), § 6 (`LOO40022353`, seit 29. 6. 2021).
Ältere Fassungen, verglichen: § 2 Abs 3 bis 8 (`LOO12007535`, 1. 3. 1997 bis 28. 6. 2021), § 6 (`LOO12007539`, 1997 bis 2001;
`LOO40002030`, 2002 bis 2013; `LOO40014525`, 2014 bis 28. 6. 2021).

Zitate (RIS, CC BY 4.0):
* **§ 2 Abs 3 Satz 1:** „Die Bewilligung ist zu erteilen, wenn“ (Z 1: „die Sammlung nach den Angaben im Antrag ausschließlich
  gemeinnützigen oder mildtätigen Zwecken dienen soll“; Z 2: „die für die Durchführung einer Sammlung erforderliche Verläßlichkeit
  besitzt“).
* **§ 2 Abs 7:** „Die Bewilligung ist nicht zu erteilen, wenn“ (Z 1: „über das Vermögen des Veranstalters ein Ausgleichs- oder
  Konkursverfahren eröffnet wurde“; Z 2: „innerhalb der letzten drei Jahre ein Konkursverfahren rechtskräftig beendet wurde“;
  Z 3: „innerhalb der letzten drei Jahre ein rechtskräftiger Beschluß erlassen wurde, mit dem ein Antrag auf Eröffnung des
  Konkursverfahrens mangels kostendeckenden Vermögens abgewiesen wurde“).
* **§ 6 Abs 2:** „mit einer Geldstrafe bis zu 2.200 Euro zu bestrafen“ (Fassung 2002 bis 2013 und seit 2014 gleich).
* **§ 6 Abs 1 Eingangssatz, Fassung 2002 bis 31. 12. 2013** (`LOO40002030`): „Sofern die Tat nicht den Tatbestand einer in die Zuständigkeit der Gerichte fallenden strafbaren Handlung bildet oder nach anderen Vorschriften mit strengerer Strafe bedroht ist, begeht eine Verwaltungsübertretung, wer“.
* **§ 6 Abs 2, Fassung 1997 bis 2001** (`LOO12007539`): Geldstrafe in Schilling („S 30.000,-“), hier nicht in Euro gerechnet.

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfrage mit dem Titel ‚Oö. Sammlungsgesetz‘ (VwGH, LVwG, VfGH): kein Rechtssatz zu diesem Gesetz im RIS (Stand 1. Jänner 2027).
Die Auslegung der Erfordernisse steht damit allein im Wortlaut; das Modell setzt keine Rechtsprechung voraus.

## Geltungsbeginn

Das Gesetz gilt seit dem Ablauf des Tages seiner Kundmachung (§ 8 Abs 1), das Modell rechnet nach der am 1. Jänner 2027 geltenden Fassung. Die Fassung der Bestimmungen
wechselte am 1. Jänner 2002 (Euro), am 1. Jänner 2014 (Wegfall der Subsidiaritätsklausel in § 6 Abs 1) und am 29. Juni 2021
(§ 2 neu gefasst). `hoechststrafeEuro` gibt für Taten vor dem 1. Jänner 2002 `none` aus, weil die Strafe dann in Schilling
galt. `subsidiaritaetFrei` nimmt für Taten vor dem 1. Jänner 2014 die Subsidiaritätsklausel der Fassung 2002 bis 2013 ernst.
Die Bewilligungsfunktion `bewilligungAusgang` rechnet den Text ab 29. Juni 2021 (Abs 3 und 7 gleichlautend in beiden Fassungen,
verglichen mit `LOO12007535`).

## Annahmen

* **Anspruch (Lesart):** „ist zu erteilen, wenn“ in § 2 Abs 3 nennt die Voraussetzungen; ist alles erfüllt, wird die Bewilligung
  erteilt (`ja`). Die Befristung und die Auflagen des Abs 9 ändern das Ergebnis `ja` nicht.
* **Dreijahresfrist (Lesart):** „innerhalb der letzten drei Jahre“ rechnet vom Tag der Antragsprüfung zurück (`monateZurueck` mit 36
  Monaten, am Monatsende begrenzt). Ein Ereignis, das genau auf den Jahrestag fällt, ist `offen`: der Text sagt nicht, ob der
  Tag selbst noch zu „innerhalb“ gehört. Ein Ereignis nach dem Jahrestag ist innerhalb (`ja`), eines vor ihm nicht (`nein`).
* **Zurechnung (Abs 8):** Ist der Veranstalter eine natürliche Person und hat sie maßgeblichen Einfluss auf eine juristische Person
  mit Konkurs, gilt Abs 7 auch für sie; die Zurechnung trägt der Aufrufer in `konkursEroeffnet` (Z 1) und in den Daten der Z 2 und 3.
* **Tatsachen sind Eingaben:** Konkurs, Beendigung, Abweisung und Verurteilung sind Pflichtfelder ohne Voreinstellung. Ob der Zweck gemeinnützig oder
  mildtätig ist (Abs 4 und 5) und ob die Verlässlichkeit besteht (Abs 3 Z 2), ist eine Wertung (`Wertung`, Pflichteingabe).
  Verurteilung nach Abs 6 macht die Verlässlichkeit nicht anzunehmen: dann ist das Ergebnis `nein`.
  Der Zweck nach Z 1 in Abs 4 und 5 bleibt Eingabe.
* **Veranstalter (§ 1 Abs 2):** Z 1 (Bund, Land, Gemeinde, Gemeindeverband) nimmt ohne Zweckbindung aus. Z 2 bis 5 nehmen nur aus,
  wenn der Zweck der Sammlung die satzungsmäßigen oder gesetzlichen Aufgaben erfüllt; das ist eine Eingabe. Z 6 (Schulen) ist nicht
  modelliert, weil es auf den Ort der Veranstaltung ankommt.

## Mutationsprüfung

Die Mutationen der Definitionen in dieser Datei sind nicht eigens geprüft; die Sätze zu den Ausnahmen (Konkurs, Subsidiarität,
Strafrahmen) stehen unten mit Beispielen beider Seiten.

## Nicht modelliert

* § 1 Abs 1 (Begriff der Sammlung: Gegenleistung, Haus- und Straßensammlung) und § 1 Abs 2 Z 6 (Schulen nach § 46 SchUG).
* § 1 Abs 3 (Bundeskompetenz, keine eigene Wirkung).
* § 2 Abs 2 (Angaben im Antrag), Abs 9 (Befristung, Auflagen), Abs 4 und 5 (Auslegung von gemeinnützig und mildtätig).
* § 3 (Sammelbüchsen, Aufzeichnungen): Abs 1 sind Pflichten ohne Rechenregel; Abs 2 ordnet den Entzug der Bewilligung an, wenn ein Verstoß
  mit Wiederholungsgefahr vorliegt oder eine Voraussetzung wegfällt. Der Entzug ist nicht modelliert; das Ergebnis `bewilligungAusgang`
  gilt nur für die Erteilung.
* § 4 (Verwendung und Abrechnung; die Frist ist „angemessen“ und im Bescheid zu bestimmen, daher nicht berechenbar).
* § 5 (Behörde: Gemeinde, Bezirk oder Land nach der räumlichen Erstreckung der Sammlung), § 6 Abs 1 Z 1 bis 6 als Tatbestandsliste, § 6 Abs 3 (Verfall: Wertung ohne Maßstab),
  § 6 Abs 4 (Tatort), § 7 (Mitwirkung der Organe), § 8 Abs 2 und 3 (Übergang der Bewilligungen aus dem Gesetz von 1953).

## Befunde

* **Konkurs schließt die Bewilligung aus, auch wenn alles andere erfüllt ist (`eroeffnet_verhindert_bewilligung`):** Ein eröffnetes
  Ausgleichs- oder Konkursverfahren gibt `nein`, gleich welche Wertung die übrigen Erfordernisse tragen. Ob ein längst beendetes
  Verfahren unter Z 1 fällt, ist offen (Wortlaut ohne Frist); die Dreijahresregel gilt für Z 2 und 3.
* **Die Dreijahresfrist zählt vom Prüftag zurück (`dreiJahre_grenze`):** Die Grenze ist der Tag vor drei Jahren; am Tag selbst
  ist es `offen`, dahinter `ja` (innerhalb) oder `nein` (außerhalb).
* **Die Strafhöhe von 2 200 Euro gilt erst ab 1. Jänner 2002 (`strafe_schilling_ohne_euro`):** Für Taten davor gibt es keinen
  Eurobetrag im Modell; der Schillingbetrag wird nicht umgerechnet.
* **Die eigene Subsidiaritätsklausel fiel am 1. Jänner 2014 (`subsidiaritaet_bis_2013`):** Bis dahin steht auch eine strengere
  Strafdrohung anderswo entgegen, danach nicht mehr. Eine gerichtlich strafbare Tat bleibt nach § 22 Abs 1 VStG ausgeschlossen.

## Beispiele
-/
-- Modultabelle: §§ 1, 2, 6 Oö. Sammlungsgesetz 1996 (Ausnahmen, Bewilligung, Ausschluss, Höchststrafe) | `dreiJahre_grenze`, `strafe_seit_2002`

namespace AustrianLawLean.OoeSammlG.Sammlung

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.Grundlagen.DatumZurueck

/-- Veranstalter nach § 1 Abs 2 Z 1 bis 5 des Gesetzes (Z 6, Schulen, ist nicht modelliert). -/
inductive Veranstalter where
  /-- Z 1: Bund, Land, Gemeinde oder Gemeindeverband (ohne Zweckbindung). -/
  | oeffentlich
  /-- Z 2: politische Partei im Sinn des Parteiengesetzes 2012. -/
  | partei
  /-- Z 3: gesetzlich anerkannte Kirche oder Religionsgemeinschaft. -/
  | kirche
  /-- Z 4: anerkannte Rettungsorganisation im Sinn des Oö. Rettungsgesetzes 1988. -/
  | rettung
  /-- Z 5: eingetragene öffentliche Feuerwehr im Sinn des Oö. Feuerwehrgesetzes 2015. -/
  | feuerwehr
  /-- Jeder andere Veranstalter. -/
  | andere
  deriving DecidableEq, Repr

/-- **§ 1 Abs 2 (Ausnahme vom Begriff der Sammlung):** `ausgenommen v zweck` ist `ja`, wenn die Sammlung nicht als Sammlung im Sinn
    des Gesetzes gilt. Bei Z 1 ist der Zweck gleichgültig; bei Z 2 bis 5 nimmt der Zweck aus, wenn er die satzungsmäßigen oder
    gesetzlichen Aufgaben erfüllt (`zweck`, eine Eingabe); ein anderer Veranstalter fällt nicht unter die Ausnahme. -/
def ausgenommen : Veranstalter → Wertung → Wertung
  | .oeffentlich, _ => ja
  | .andere, _ => nein
  | _, zweck => zweck

/-- **§ 2 Abs 7 Z 2 und 3 (Dreijahresfrist „innerhalb der letzten drei Jahre“):** `dreiJahreInnerhalb stichtag ereignis` ist `ja`, wenn das
    Ereignis nach dem Tag vor drei Jahren liegt, `nein`, wenn es davor liegt oder fehlt, und `offen` am Tag selbst (Lesart, siehe
    Annahmen). `monateZurueck stichtag 36` rechnet die Grenze am Monatsende ab. -/
def dreiJahreInnerhalb (stichtag : Datum) (ereignis : Option Datum) : Wertung :=
  match ereignis with
  | none => nein
  | some e =>
    let grenze := monateZurueck stichtag 36
    if e == grenze then offen
    else if Datum.lt grenze e then ja
    else nein

/-- Tatsachen und Wertungen eines Antrags auf Bewilligung (§ 2 Abs 2 bis 8). Tatsachen sind Pflichtfelder ohne Voreinstellung.
    Wertungen sind ebenfalls Pflichteingaben. -/
structure Antrag where
  /-- § 2 Abs 3 Z 1, Abs 4 und 5: die Sammlung dient ausschließlich gemeinnützigen oder mildtätigen Zwecken. -/
  zweck : Wertung
  /-- § 2 Abs 3 Z 2 und Abs 6: die erforderliche Verläßlichkeit des Veranstalters; bei juristischen Personen die des namhaft gemachten
      Verantwortlichen mit maßgeblichem Einfluss (Teil dieser Wertung). -/
  verlaesslich : Wertung
  /-- § 2 Abs 7 Z 1 (mit Abs 8 zugerechnet): über das Vermögen des Veranstalters ist ein Ausgleichs- oder Konkursverfahren eröffnet.
      Der Wortlaut nennt dafür keine Frist; ob ein längst beendetes Verfahren noch unter Z 1 fällt, ist offen (Eingabe). -/
  konkursEroeffnet : Wertung
  /-- § 2 Abs 7 Z 2: Tag, an dem ein Konkursverfahren rechtskräftig beendet wurde (`none`: kein solches Ereignis). -/
  konkursBeendetAm : Option Datum
  /-- § 2 Abs 7 Z 3: Tag des rechtskräftigen Beschlusses über die Abweisung mangels kostendeckenden Vermögens (`none`: keiner). -/
  abweisungAm : Option Datum
  /-- § 2 Abs 6: rechtskräftig wegen einer vorsätzlichen Straftat verurteilt, die Strafe ist noch nicht getilgt (Pflichtfeld). -/
  verurteilt : Bool

/-- **§ 2 Abs 7 (Ausschluss):** `ja`, wenn ein Ausschluss feststeht, `nein`, wenn keiner vorliegt, sonst `offen`. -/
def ausschluss (a : Antrag) (stichtag : Datum) : Wertung :=
  oder a.konkursEroeffnet
    (oder (dreiJahreInnerhalb stichtag a.konkursBeendetAm) (dreiJahreInnerhalb stichtag a.abweisungAm))

/-- **§ 2 Abs 3 (Anspruch auf Bewilligung):** `ja`, wenn Zweck und Verlässlichkeit vorliegen und kein Ausschluss nach Abs 7 gilt;
    `nein`, wenn ein Erfordernis fehlt oder ein Ausschluss feststeht; sonst `offen`. Ein feststehender Ausschluss oder ein fehlendes
    Erfordernis schlägt also eine offene Wertung. -/
def bewilligungAusgang (a : Antrag) (stichtag : Datum) : Wertung :=
  und (nicht (ausschluss a stichtag)) (und (nicht (ofBool a.verurteilt)) (und a.zweck a.verlaesslich))

/-- **§ 6 Abs 2 (Höchststrafe):** die Geldstrafe bis zu 2 200 Euro gilt für Taten ab 1. Jänner 2002. Davor war die Strafe in Schilling
    festgesetzt (Fassung 1997 bis 2001), daher `none`. -/
def hoechststrafeEuro (tat : Datum) : Option Nat :=
  if Datum.lt tat ⟨2002, 1, 1⟩ then none else some 2200

/-- **§ 6 Abs 1 Eingangssatz (Subsidiarität):** gilt die Klausel „Sofern die Tat nicht den Tatbestand einer in die Zuständigkeit der Gerichte fallenden strafbaren Handlung bildet oder nach anderen Vorschriften mit strengerer Strafe bedroht ist“
    für die Tat? Ja für Taten bis 31. Dezember 2013, nein danach (Fassung `LOO40014525`). -/
def subsidiaritaetGilt (tat : Datum) : Bool :=
  Datum.lt tat ⟨2014, 1, 1⟩

/-- **§ 6 Abs 1 Eingangssatz (Subsidiarität, Ergebnis):** `ja`, wenn die Klausel der Verwaltungsübertretung nicht entgegensteht:
    bis 31. Dezember 2013 nur, wenn die Tat weder gerichtlich strafbar noch nach anderen Vorschriften strenger bedroht ist. Ab 1. Jänner
    2014 gilt für gerichtlich strafbare Taten die allgemeine Regel des § 22 Abs 1 VStG (`NOR40147707`); nur der Vorrang der strengeren
    Strafe entfällt. Vor dem 1. Jänner 2002 ist die Fassung nicht gerechnet (`offen`). Ein feststehender Gegengrund schlägt eine offene
    Wertung. -/
def subsidiaritaetFrei (tat : Datum) (gerichtlichStrafbar strengereStrafe : Wertung) : Wertung :=
  if Datum.lt tat ⟨2002, 1, 1⟩ then offen
  else if subsidiaritaetGilt tat then und (nicht gerichtlichStrafbar) (nicht strengereStrafe)
  else nicht gerichtlichStrafbar

/-! ## Sätze -/

/-- **Konkurs schließt aus (§ 2 Abs 7 Z 1):** Wurde ein Ausgleichs- oder Konkursverfahren eröffnet, ist die Bewilligung `nein`, gleich
    welche Wertungen Zweck und Verlässlichkeit tragen. -/
theorem eroeffnet_verhindert_bewilligung (a : Antrag) (stichtag : Datum) (h : a.konkursEroeffnet = ja) :
    bewilligungAusgang a stichtag = nein := by
  unfold bewilligungAusgang ausschluss
  simp [h, oder, nicht, und]

/-- **Eine feststehende Bewilligung braucht beides (§ 2 Abs 3):** Ist der Zweck nicht gemeinnützig oder mildtätig (`nein`), gibt es keine
    Bewilligung, auch wenn kein Ausschluss vorliegt. -/
theorem zweck_nein_verhindert_bewilligung (a : Antrag) (stichtag : Datum) (h : a.zweck = nein) :
    bewilligungAusgang a stichtag = nein := by
  unfold bewilligungAusgang
  rw [h]
  cases ausschluss a stichtag <;> cases a.verurteilt <;> simp [nicht, und, ofBool]

/-- **Die Strafe von 2 200 Euro gilt nicht für Taten vor 2002 (§ 6 Abs 2):** Für eine Tat im Jahr 2001 gibt es keinen Eurobetrag. -/
theorem strafe_schilling_ohne_euro : hoechststrafeEuro ⟨2001, 12, 31⟩ = none := by decide

/-- **Die Strafe seit 2002 (§ 6 Abs 2):** Für eine Tat am 1. Jänner 2002 gilt 2 200 Euro, auch nach 2014. -/
theorem strafe_seit_2002 : hoechststrafeEuro ⟨2002, 1, 1⟩ = some 2200 ∧ hoechststrafeEuro ⟨2020, 6, 1⟩ = some 2200 := by
  decide

/-- **Die eigene Klausel endet mit 2013 (§ 6 Abs 1):** Eine strengere Strafdrohung anderswo steht bis 31. Dezember 2013 entgegen, ab
    1. Jänner 2014 nicht mehr; eine gerichtlich strafbare Tat ist auch danach keine Verwaltungsübertretung (§ 22 Abs 1 VStG). -/
theorem subsidiaritaet_bis_2013 :
    subsidiaritaetFrei ⟨2013, 12, 31⟩ nein nein = ja ∧
    subsidiaritaetFrei ⟨2013, 12, 31⟩ ja nein = nein ∧
    subsidiaritaetFrei ⟨2014, 1, 1⟩ ja nein = nein ∧
    subsidiaritaetFrei ⟨2013, 12, 31⟩ nein ja = nein ∧
    subsidiaritaetFrei ⟨2014, 1, 1⟩ nein ja = ja := by
  decide

/-! ## Beispiele

Jeder Ausgang der Entscheidungsfunktionen wird an einem Beispiel erreicht, und die Grenze der Dreijahresfrist liegt an beiden Seiten. -/

/-- Ein Antrag ohne Konkurs; die Wertungen sind geklärt. -/
def beispielAntrag : Antrag :=
  { zweck := ja, verlaesslich := ja, konkursEroeffnet := nein, konkursBeendetAm := none, abweisungAm := none,
    verurteilt := false }

/-- Am 1. Jänner 2027 ist die Grenze der Dreijahresfrist der 1. Jänner 2024. -/
theorem dreiJahre_grenze :
    dreiJahreInnerhalb ⟨2027, 1, 1⟩ (some ⟨2024, 1, 1⟩) = offen ∧
    dreiJahreInnerhalb ⟨2027, 1, 1⟩ (some ⟨2024, 1, 2⟩) = ja ∧
    dreiJahreInnerhalb ⟨2027, 1, 1⟩ (some ⟨2023, 12, 31⟩) = nein ∧
    dreiJahreInnerhalb ⟨2027, 1, 1⟩ none = nein := by
  decide

/-- Die Bewilligung ist `ja`, wenn alles erfüllt ist (Beispiel; `konkursEroeffnet := nein` setzt voraus, dass auch kein früheres Verfahren
    unter Z 1 fällt). -/
example : bewilligungAusgang beispielAntrag ⟨2027, 1, 1⟩ = ja := by decide

/-- Ein offener Zweck gibt `offen`, kein `nein`. -/
example : bewilligungAusgang { beispielAntrag with zweck := offen } ⟨2027, 1, 1⟩ = offen := by decide

/-- Ein Konkurs, der am Jahrestag der Grenze beendet wurde, lässt die Bewilligung offen. -/
example :
    bewilligungAusgang { beispielAntrag with konkursBeendetAm := some ⟨2024, 1, 1⟩ } ⟨2027, 1, 1⟩ = offen := by decide

/-- Ein Konkurs, der zwei Tage vor der Grenze endete, schließt nach Z 2 nicht aus: die Bewilligung bleibt `ja`. Lesart des Beispiels: Z 1 erfasst ein beendetes
    Verfahren nicht (sonst wäre `konkursEroeffnet` `ja` oder `offen`). -/
example :
    bewilligungAusgang { beispielAntrag with konkursBeendetAm := some ⟨2023, 12, 30⟩ } ⟨2027, 1, 1⟩ = ja := by decide

/-- Eine Veranstaltung der Gemeinde ist ausgenommen, ohne Zweckprüfung. -/
example : ausgenommen .oeffentlich offen = ja := rfl

end AustrianLawLean.OoeSammlG.Sammlung
