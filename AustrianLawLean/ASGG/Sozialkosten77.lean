import AustrianLawLean.ZPO.Prozessfaehigkeit
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum

/-!
# Sozialrechtssachen: Kosten, Ersatz für das Erscheinen, Gebührenfreiheit (§§ 77, 79, 80 ASGG)

Wer gegen den Versicherungsträger klagt und verliert, muss dessen Kosten nicht zahlen, außer er hat sie mutwillig verursacht.

Fassung: RIS, geltende Fassung am 28. Dezember 2026, CC BY 4.0, ASGG (Gesetzesnummer `10000813`): § 77 (`NOR40021318`), § 79
(`NOR12015054`), § 80 (`NOR12011340`).

Zitate:
* **§ 77 Abs 1 Z 1 ASGG** (`NOR40021318`): „der Versicherungsträger die Kosten, die ihm durch das Verfahren erwachsen sind, ohne Rücksicht auf dessen Ausgang selbst zu tragen“.
* **§ 77 Abs 1 Z 2 ASGG** (`NOR40021318`): „dem Grunde und der Höhe nach nur nach Billigkeit, wenn er zur Gänze unterliegt“.
* **§ 77 Abs 2 ASGG** (`NOR40021318`): „bei der Festsetzung seines Kostenersatzanspruchs von einem Betrag von 3 600 Euro auszugehen.“
* **§ 77 Abs 3 ASGG** (`NOR40021318`): „durch Mutwillen, Verschleppung oder Irreführung Verfahrenskosten verursacht“.
* **§ 79 Abs 1 ASGG** (`NOR12015054`): „in sinngemäßer Anwendung der für Zeugen geltenden Bestimmungen des GebAG 1975“.
* **§ 80 ASGG** (`NOR12011340`): „Schriften, Amtshandlungen und Vollmachten sind von den Gerichts-, Justizverwaltungs- und Stempelgebühren befreit.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 28. Dezember 2026 (`ris.py judikatur "ASGG §77" --gericht Justiz`, 52 Treffer).

* **RS0134770** (`ECLI:AT:OGH0002:2024:RS0134770`; 2026-09-15): »Eine wiederkehrende Leistung iSd § 77 Abs 2 ASGG liegt auch vor, wenn diese für einen bestimmten, auch vergangenen Zeitraum begehrt wird.«
* **RS0085754** (`ECLI:AT:OGH0002:1988:RS0085754`; 2021-02-26): »Rechtsstreitigkeiten, die nur die Pflicht des Klägers zum Rückersatz einer unbestrittenermaßen zu Unrecht empfangenen Versicherungsleistung zum Gegenstand haben, werden nicht über einen Anspruch auf wiederkehrende Versicherungsleistungen geführt.«
* **RI0100183** (`ECLI:AT:OLG0819:2023:RI0100183`; OLG Graz; 2023-08-30): »Nach § 77 Abs 1 Z 2 lit b ASGG setzt ein Kostenersatz nach Billigkeit voraus, dass sowohl tatsächliche oder rechtliche Schwierigkeiten des Verfahrens vorliegen, als auch dass die Einkommens- und Vermögensverhältnisse des Versicherten einen Kostenersatz nahelegen.«

## Befunde

* **Wer verliert, trägt die Kosten des Versicherungsträgers nicht (`asgg_kosten_bei_unterliegen`).**
* **Bei Ansprüchen auf wiederkehrende Leistungen zählen 3 600 Euro**, auch beim bloß teilweisen Erfolg (`asgg_bemessung`).

## Annahmen

* RI0100183 ist Rechtsprechung eines Oberlandesgerichts; danach braucht der Ersatz bei vollem Unterliegen beides, Schwierigkeiten und
  Einkommens- und Vermögensverhältnisse.

## Nicht modelliert

* Die Höhe der Kosten nach dem RATG; § 79 Abs 1 nennt nur die Anspruchsgründe, die Beträge stehen im GebAG.
* § 77 vor 2002: `offen`.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 77, 79, 80 ASGG, OGH RS0134770, RS0085754, RI0100183 | `asgg_kosten_bei_unterliegen`, `asgg_bemessung`, `asgg_erscheinen`

namespace AustrianLawLean.ASGG.Sozialkosten77

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)

/-- Wie der Versicherte abgeschnitten hat. -/
inductive Erfolg where
  | zurGaenze
  | teilweise
  | gar
  deriving DecidableEq, Repr

/-- § 77 Abs 1 Z 1 und Abs 3: Muss der Versicherte dem Versicherungsträger dessen Kosten ersetzen? Nur die durch Mutwillen, Verschleppung
    oder Irreführung verursachten, nach Billigkeit; sonst trägt der Träger seine Kosten selbst, wie immer das Verfahren ausgeht.
    * @key 10000813/p77/abs1/satz1
    * @key 10000813/p77/abs1/z1
    * @key 10000813/p77/abs3 -/
def versicherterErsetztTraegerkosten (mutwillenVerschleppungIrrefuehrung : Bool) : Ausgang :=
  if mutwillenVerschleppungIrrefuehrung then .besteht else .ausgeschlossen

/-- § 77 Abs 1 Z 2: Hat der Versicherte Anspruch auf Ersatz seiner Verfahrenskosten? Beim Erfolg (ganz oder teilweise) nach dem Wert des
    Ersiegten; verliert er zur Gänze, nur nach Billigkeit: nach RI0100183 braucht es Schwierigkeiten des Verfahrens und dafür sprechende
    Einkommens- und Vermögensverhältnisse (dann `offen`, Ermessen).
    * @key 10000813/p77/abs1/z2/satz1
    * @key 10000813/p77/abs1/z2/lita
    * @key 10000813/p77/abs1/z2/litb -/
def versicherterErhaeltKosten (e : Erfolg) (schwierigkeiten einkommenSpricht : Bool) : Wertung :=
  match e with
  | .zurGaenze | .teilweise => .ja
  | .gar => if schwierigkeiten && einkommenSpricht then .offen else .nein

/-- § 77 Abs 2: die Bemessungsgrundlage in Euro, wenn der Streit eine Feststellung oder eine wiederkehrende Leistung betrifft und der
    Versicherte wenigstens teilweise obsiegt; sonst (`none`) gilt der Wert des Ersiegten. Fassung seit 2002.
    * @key 10000813/p77/abs2 -/
def bemessungsgrundlage (stichtag : Datum) (wiederkehrendOderFeststellung : Bool) (e : Erfolg) : Option Nat :=
  if Datum.le ⟨2002, 1, 1⟩ stichtag && wiederkehrendOderFeststellung && e != .gar then some 3600 else none

/-! ## § 79: Ersatz für das Erscheinen -/

/-- § 79 Abs 1: Bekommt der Versicherte Reisekosten und Entschädigung für die Zeitversäumnis wie ein Zeuge, auch für entgangenes
    Krankengeld oder Arbeitslosengeld? Wenn er ohne Mitteilung, er werde nicht gebraucht, erschienen ist, trotz der Mitteilung erschienen
    ist und gebraucht wurde (darüber entscheidet der Vorsitzende, Abs 2) oder auf Anordnung anderswo erschienen ist.
    * @key 10000813/p79/abs1/satz1
    * @key 10000813/p79/abs1/z1
    * @key 10000813/p79/abs1/z2
    * @key 10000813/p79/abs1/z3
    * @key 10000813/p79/abs2 -/
def ersatzFuerErscheinen (erschienenBeiVerhandlung mitteilungNichtErforderlich erscheinenWarErforderlich aufAnordnungAnderswo : Bool) : Ausgang :=
  if aufAnordnungAnderswo || (erschienenBeiVerhandlung && (!mitteilungNichtErforderlich || erscheinenWarErforderlich)) then .besteht
  else .nichtGeregelt

/-! ## § 80: Gebührenfreiheit -/

/-- § 80: Fallen für eine Schrift oder Vollmacht im Verfahren Gerichts-, Justizverwaltungs- oder Stempelgebühren an? Nein, aber
    Stempelgebühren, wenn außerhalb des Verfahrens davon Gebrauch gemacht wird.
    * @key 10000813/p80/t1/satz1
    * @key 10000813/p80/t1/satz2 -/
def gebuehrenfrei (ausserhalbVerwendet : Bool) : Bool := !ausserhalbVerwendet

/-! ## Sätze und Beispiele -/

/-- **Satz (Unterliegen):** Ohne Mutwillen zahlt der Versicherte die Kosten des Trägers nicht; eigene Kosten gibt es nur nach Billigkeit,
    ohne Schwierigkeiten gar nicht. -/
theorem asgg_kosten_bei_unterliegen :
    versicherterErsetztTraegerkosten false = .ausgeschlossen ∧ versicherterErsetztTraegerkosten true = .besteht ∧
    versicherterErhaeltKosten .gar false true = .nein ∧ versicherterErhaeltKosten .gar true true = .offen ∧
    versicherterErhaeltKosten .teilweise false false = .ja := by
  decide

/-- **Satz (3 600 Euro):** Beim teilweisen Erfolg um eine wiederkehrende Leistung zählen 3 600 Euro, beim vollen Unterliegen nicht. -/
theorem asgg_bemessung :
    bemessungsgrundlage ⟨2027, 1, 1⟩ true .teilweise = some 3600 ∧
    bemessungsgrundlage ⟨2027, 1, 1⟩ true .gar = none ∧
    bemessungsgrundlage ⟨2027, 1, 1⟩ false .zurGaenze = none ∧
    bemessungsgrundlage ⟨2001, 1, 1⟩ true .zurGaenze = none := by
  decide +kernel

/-- **Satz (Erscheinen):** Wer ohne Abladung kommt oder trotz Abladung gebraucht wurde, bekommt Ersatz; wer abgeladen war und nicht
    gebraucht wurde, für den regelt § 79 nichts. -/
theorem asgg_erscheinen :
    ersatzFuerErscheinen true false false false = .besteht ∧
    ersatzFuerErscheinen true true true false = .besteht ∧
    ersatzFuerErscheinen true true false false = .nichtGeregelt ∧
    ersatzFuerErscheinen false false false true = .besteht := by
  decide

/-- **Satz (Stichtag und Gebühren):** 3 600 Euro seit 2002; außerhalb des Verfahrens gebraucht sind Stempelgebühren fällig. -/
theorem asgg_stichtag77 :
    bemessungsgrundlage ⟨2001, 12, 31⟩ true .zurGaenze = none ∧ bemessungsgrundlage ⟨2002, 1, 1⟩ true .zurGaenze = some 3600 ∧
    gebuehrenfrei true = false ∧ gebuehrenfrei false = true := by
  decide +kernel

end AustrianLawLean.ASGG.Sozialkosten77
