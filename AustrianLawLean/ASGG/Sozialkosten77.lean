import AustrianLawLean.ZPO.Prozessfaehigkeit
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Fassungsstichtag

/-!
# Sozialrechtssachen: Kosten, Ersatz für das Erscheinen, Gebührenfreiheit (§§ 77, 79, 80 ASGG)

Wer gegen den Versicherungsträger klagt und verliert, muss dessen Kosten nicht zahlen, außer er hat sie mutwillig verursacht.

Fassung: RIS, geltende Fassung am 28. Dezember 2026, CC BY 4.0, ASGG (Gesetzesnummer `10000813`): § 77 (`NOR40021318`), § 79
(`NOR12015054`), § 80 (`NOR12011340`).

Stichtag: § 77 in der gelesenen Fassung ab 1. Jänner 2002; `tag` ist der Tag der Kostenentscheidung. Davor ist die Antwort offen.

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

* **OGH 10 ObS 70/15i** (`ECLI:AT:OGH0002:2015:010OBS00070.15I.0730.000`; 2015-07-30): »Der Tarifansatz beträgt 3.600 EUR (§ 77 Abs 2 ASGG).«,
  zum Kostenersatz für den »zur Gänze unterlegenen Kläger«. Der Betrag gilt also auch beim vollen Unterliegen, wenn es überhaupt Ersatz
  gibt.

## Befunde

* **Befund:** Wer verliert, trägt die Kosten des Versicherungsträgers nicht (`asgg_kosten_bei_unterliegen`).
* **Befund:** Beim Streit um eine wiederkehrende Leistung wird der eigene Kostenersatz von 3 600 Euro aus gerechnet, wie immer der Streit
  ausgeht (`asgg_bemessung`).

## Annahmen

* RI0100183 ist Rechtsprechung eines Oberlandesgerichts; danach braucht der Ersatz bei vollem Unterliegen beides, Schwierigkeiten und
  Einkommens- und Vermögensverhältnisse.

## Nicht modelliert

* Die Höhe der Kosten nach dem RATG; § 79 Abs 1 nennt nur die Anspruchsgründe, die Beträge stehen im GebAG.
* § 77 vor 2002: `offen`.
* Ob es beim vollen Unterliegen überhaupt Ersatz gibt, sagt `versicherterErhaeltKosten`; die Höhe nach Billigkeit (oft die Hälfte,
  RS0085871) ist Ermessen.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 77, 79, 80 ASGG, OGH RS0134770, RS0085754, RI0100183 | `asgg_kosten_bei_unterliegen`, `asgg_bemessung`, `asgg_erscheinen`

namespace AustrianLawLean.ASGG.Sozialkosten77

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)
open AustrianLawLean.Grundlagen.Fassungsstichtag (seit abStichtag)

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
def versicherterErsetztTraegerkosten (tag : Datum) (mutwillenVerschleppungIrrefuehrung : Bool) : Option Ausgang :=
  abStichtag ⟨2002, 1, 1⟩ tag (if mutwillenVerschleppungIrrefuehrung then .besteht else .ausgeschlossen)

/-- § 77 Abs 1 Z 2: Hat der Versicherte Anspruch auf Ersatz seiner Verfahrenskosten? Beim Erfolg (ganz oder teilweise) nach dem Wert des
    Ersiegten; verliert er zur Gänze, nur nach Billigkeit: nach RI0100183 braucht es Schwierigkeiten des Verfahrens und dafür sprechende
    Einkommens- und Vermögensverhältnisse (dann `offen`, Ermessen).
    * @key 10000813/p77/abs1/z2/satz1
    * @key 10000813/p77/abs1/z2/lita
    * @key 10000813/p77/abs1/z2/litb -/
def versicherterErhaeltKosten (tag : Datum) (e : Erfolg) (schwierigkeiten einkommenSpricht : Bool) : Wertung :=
  seit ⟨2002, 1, 1⟩ tag <|
    match e with
    | .zurGaenze | .teilweise => .ja
    | .gar => if schwierigkeiten && einkommenSpricht then .offen else .nein

/-- § 77 Abs 2: die Bemessungsgrundlage in Euro, wenn der Streit eine Feststellung oder eine wiederkehrende Leistung betrifft. Der Satz
    knüpft an den Gegenstand an, nicht an den Erfolg („auch wenn er nur teilweise obsiegt“; beim vollen Unterliegen ebenso,
    OGH 10 ObS 70/15i). `none`: vor 2002 offen; `some none`: kein fester Betrag (Wert des Ersiegten).
    * @key 10000813/p77/abs2 -/
def bemessungsgrundlage (tag : Datum) (wiederkehrendOderFeststellung : Bool) : Option (Option Nat) :=
  abStichtag ⟨2002, 1, 1⟩ tag (if wiederkehrendOderFeststellung then some 3600 else none)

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
    versicherterErsetztTraegerkosten ⟨2027, 1, 1⟩ false = some .ausgeschlossen ∧
    versicherterErsetztTraegerkosten ⟨2027, 1, 1⟩ true = some .besteht ∧
    versicherterErsetztTraegerkosten ⟨2001, 12, 31⟩ false = none ∧
    versicherterErsetztTraegerkosten ⟨2002, 1, 1⟩ false = some .ausgeschlossen ∧
    versicherterErhaeltKosten ⟨2027, 1, 1⟩ .gar false true = .nein ∧ versicherterErhaeltKosten ⟨2027, 1, 1⟩ .gar true false = .nein ∧
    versicherterErhaeltKosten ⟨2027, 1, 1⟩ .gar true true = .offen ∧
    versicherterErhaeltKosten ⟨2027, 1, 1⟩ .teilweise false false = .ja ∧
    versicherterErhaeltKosten ⟨2027, 1, 1⟩ .zurGaenze false false = .ja ∧
    versicherterErhaeltKosten ⟨2001, 12, 31⟩ .zurGaenze false false = .offen ∧
    versicherterErhaeltKosten ⟨2002, 1, 1⟩ .zurGaenze false false = .ja := by
  decide +kernel

/-- **Satz (3 600 Euro):** Beim Streit um eine wiederkehrende Leistung zählen 3 600 Euro, ohne Rücksicht auf den Erfolg, also auch beim
    vollen Unterliegen mit Ersatz nach Billigkeit; sonst kein fester Betrag; vor 2002 offen. -/
theorem asgg_bemessung :
    bemessungsgrundlage ⟨2027, 1, 1⟩ true = some (some 3600) ∧
    bemessungsgrundlage ⟨2027, 1, 1⟩ false = some none ∧
    bemessungsgrundlage ⟨2001, 1, 1⟩ true = none := by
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
    bemessungsgrundlage ⟨2001, 12, 31⟩ true = none ∧ bemessungsgrundlage ⟨2002, 1, 1⟩ true = some (some 3600) ∧
    gebuehrenfrei true = false ∧ gebuehrenfrei false = true := by
  decide +kernel

end AustrianLawLean.ASGG.Sozialkosten77
