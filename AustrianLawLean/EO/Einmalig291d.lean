import AustrianLawLean.EO.Freibetrag291a
import AustrianLawLean.EO.Zusammenrechnung292
import AustrianLawLean.EO.Edikt167

/-!
# Einmalige Leistungen, nicht wiederkehrende Vergütungen und sonstige Vergütungen (§§ 291d bis 291f EO)

Welcher Freibetrag von einmaligen Leistungen bei Beendigung des Arbeitsverhältnisses, von einmaligen Leistungen an Stelle wiederkehrender und vom Entlassungsgeld bleibt (§ 291d), was das Gericht von nicht wiederkehrenden Vergütungen zu belassen hat (§ 291e) und was von sonstigen Vergütungen und vom Abgabenguthaben aus der Arbeitnehmerveranlagung verbleibt (§ 291f). Freibeträge rechnet das Modul über `Existenzminimum.freibetrag`, `Existenzminimum.grundbetrag`, `Existenzminimum.hoechstgrundlage` und `Existenzminimum.steigerungssatz`, die Einordnung nach § 290a über `Forderungen289.katalog290a` und `Forderungen289.umfang290a`, die Rundung über `Forderungen289.Cent290c`, die Voraussetzungen der Zusammenrechnung über `Zusammenrechnung292.voraussetzung292`, die Sperre der Auszahlung über `Grundlagen.Fristende.Fristfunktion.zeitablauf` mit `Edikt167.Zaehlung175`.

Fassung: RIS, geltende Fassung vom 21. Dezember 2026, CC BY 4.0, EO (Gesetzesnummer `10001700`): § 291d (`NOR40234153`), § 291e (`NOR40234154`), § 291f (`NOR40233812`).

Zitierte Normen außerhalb der Fassung: EO § 290a (`NOR40234147`, in `Forderungen289`, über `katalog290a` und `umfang290a`), § 290b (`NOR40041590`, über das Merkmal Sonderzahlungen), § 291 Abs 2 (`NOR40041591`, in `Existenzminimum`, über `berechnungsgrundlage`), § 291a (`NOR40233792`, in `Existenzminimum` und `Freibetrag291a`), § 292 (`NOR40187912`, in `Zusammenrechnung292`, über `voraussetzung292`); § 175 (`NOR40234073`, in `Edikt167`, nur über `Edikt167.Zaehlung175`); ZPO § 273 (`NOR40030242`, nur im Zitat des § 291e Abs 1 Satz 3); StVG § 54 Abs 5 (`NOR40243571`), § 150 Abs 3 (`NOR40124611`) und § 156 Abs 3 (`NOR40269745`), nur im Zitat des § 291d Abs 4 (Tatsache); das BMSVG nur im Zitat (Tatsache).

Frühere Fassungen (Geltung nach RIS): §§ 291d und 291f gelten in der geltenden Fassung seit 1. 7. 2021. Am 19. 4. 2017 gab es § 291f nicht (Abfrage ohne Treffer), § 291e galt (`NOR12021225`).

Zitate:
* **§ 291d EO:**
  * § 291d Abs 1 Satz 1: „Von allen einmaligen Leistungen zusammen, die dem Verpflichteten bei Beendigung seines Arbeitsverhältnisses vom Arbeitgeber gebühren, insbesondere von der Abfertigung, aber mit Ausnahme der Kündigungsentschädigung, hat dem Verpflichteten ein unpfändbarer Freibetrag nach § 291a zu verbleiben, wobei der erhöhte allgemeine Grundbetrag nach § 291a Abs. 2 Z 1 maßgebend ist.“
  * § 291d Abs 1 Satz 2: „Die Höchstberechnungsgrundlage nach § 291a Abs. 3 vervielfacht sich mit der Anzahl der Monate, für die die Leistung zusteht.“
  * § 291d Abs 1 Satz 3: „Bei einer Abfertigung nach dem Betrieblichen Mitarbeitervorsorgegesetz erhöht sich die Höchstberechnungsgrundlage ab dem vierten Jahr pro Jahr um ein Drittel.“
  * § 291d Abs 1 Satz 4: „Auf Antrag des Verpflichteten hat ihm jenes Vielfache des unpfändbaren Freibetrags zu verbleiben, das der Anzahl der Monate entspricht, für die diese Leistungen nach dem Gesetz zustehen, wenn die Voraussetzungen für eine Zusammenrechnung nicht vorliegen.“
  * § 291d Abs 1 Satz 5: „Der pfändbare Betrag ist dem betreibenden Gläubiger erst nach vier Wochen auszuzahlen.“
  * § 291d Abs 2 Satz 1: „Von einmaligen Leistungen, die gewährt werden, wenn kein Anspruch auf eine wiederkehrende Leistung besteht, oder die kraft Gesetzes an die Stelle von wiederkehrenden Leistungen treten, wie insbesondere von“
  * § 291d Abs 2 Z 1: „der Abfindung für eine Hinterbliebenenpension,“
  * § 291d Abs 2 Z 2: „der Abfertigung für eine Witwer- oder Witwenpension,“
  * § 291d Abs 2 Z 3: „der Abfertigung für eine Witwer- oder Witwenrente,“
  * § 291d Abs 2 Z 4: „der Gesamtvergütung für eine vorläufige Versehrtenrente,“
  * § 291d Abs 2 Z 5: „dem Versehrtengeld aus der Unfallversicherung und“
  * § 291d Abs 2 Z 6: „dem Übergangsbetrag,“
  * § 291d Abs 2 Schlussteil: „hat dem Verpflichteten jenes Vielfache des unpfändbaren Freibetrags zu verbleiben, das der Anzahl der Monate, für die diese einmalige Leistung gewährt wird, entspricht, mindestens jedoch der unpfändbare Freibetrag für einen Monat.“
  * § 291d Abs 3: „Abs. 1 Satz 1 ist auch auf sonstige einmalige Leistungen anzuwenden, wenn diese beschränkt pfändbare Forderungen im Sinn des § 290a sind, die nicht von § 290a Abs. 2 erfasst werden.“
  * § 291d Abs 4: „Vom Anspruch auf Auszahlung des Entlassungsgeldes (§ 54 Abs. 5, § 150 Abs. 3 und § 156 Abs. 3 StVG) hat dem Verpflichteten das Sechsfache des unpfändbaren Freibetrags nach § 291a Abs. 2 zu verbleiben.“
* **§ 291e EO:**
  * § 291e Abs 1 Satz 1: „Ist eine nicht wiederkehrende Vergütung für persönlich geleistete Arbeiten, die die Erwerbstätigkeit des Verpflichteten vollständig oder zu einem wesentlichen Teil in Anspruch nehmen, gepfändet, so hat das Exekutionsgericht dem Verpflichteten auf seinen Antrag so viel zu belassen, wie er während eines angemessenen Zeitraums für seinen notwendigen Unterhalt sowie den Unterhalt der Personen, denen er gesetzlichen Unterhalt gewährt, bedarf.“
  * § 291e Abs 1 Satz 2: „Bei der Entscheidung sind die wirtschaftlichen Verhältnisse des Verpflichteten, insbesondere seine sonstigen Verdienstmöglichkeiten, frei zu würdigen.“
  * § 291e Abs 1 Satz 3: „Dem Verpflichteten ist nicht mehr zu belassen, als ihm nach freier Überzeugung im Sinn des § 273 ZPO verbleiben würde, wenn er Einkünfte im Sinn des § 290a in der Höhe der Vergütung hätte.“
  * § 291e Abs 1 Satz 4: „Der Antrag des Verpflichteten ist insoweit abzuweisen, als die Gefahr besteht, dass der betreibende Gläubiger dadurch schwer geschädigt werden könnte.“
  * § 291e Abs 2: „Abs. 1 gilt entsprechend für gepfändete Vergütungen, die dem Verpflichteten für die Gewährung einer Wohngelegenheit oder für die sonstige Benützung einer Sache geschuldet werden, aber zu einem nicht unwesentlichen Teil auch als Entgelt für Arbeitsleistungen, die vom Verpflichteten erbracht wurden, anzusehen sind.“
* **§ 291f EO:**
  * § 291f Abs 1 Satz 1: „Von sonstigen wiederkehrenden Vergütungen für Arbeitsleistungen aller Art, die die Erwerbstätigkeit des Verpflichteten weder vollständig noch zu einem wesentlichen Teil in Anspruch nehmen, sowie von dem Abgabenguthaben im Rahmen der Arbeitnehmerveranlagung haben dem Verpflichteten 30% und 10% für jede Person, der der Verpflichtete gesetzlichen Unterhalt gewährt, höchstens jedoch für fünf Personen, zu verbleiben.“
  * § 291f Abs 1 Satz 2: „Der pfändbare Betrag ist dem betreibenden Gläubiger erst nach vier Wochen auszuzahlen.“
  * § 291f Abs 2: „Auf Antrag des Verpflichteten ist der unpfändbare Betrag nach Abs. 1 zu erhöhen, soweit er die unpfändbaren Grundbeträge von einem anderen Bezug nicht erhalten hat.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 21. Dezember 2026, Justiz, mit Text, erste 10 Treffer: § 291d (1 Treffer), § 291e (0 Treffer), § 291f (0 Treffer). Nicht abgefragt: VwGH und VfGH. Rechtssätze im Wortlaut:
* § 291d, OGH **RS0129304** (`ECLI:AT:OGH0002:2014:RS0129304`, 9ObA14/14w; 2014-01-29): »Jubiläumsgelder, die aufgrund eines Arbeitsverhältnisses zu erbringen sind, gehören zu den beschränkt pfändbaren Forderungen gemäß § 290a Abs 1 Z 1 und Abs 2 EO. Sie sind keine einmaligen Leistungen mit Ersatzcharakter iSd § 291d EO.« Einordnung: Quelle: Jubiläumsgeld ist keine einmalige Leistung mit Ersatzcharakter (Wertung in `Ersatz291d.andere`); es ist nach § 290a Abs 1 Z 1 und Abs 2 erfasst, daher auch nicht nach Abs 3 (`sonstige291d`).

## Spannungen

Keine: Der einzige Rechtssatz (OGH RS0129304) ist Quelle.

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **‚ab dem vierten Jahr pro Jahr um ein Drittel‘ (§ 291d Abs 1 Satz 3):** drei Fragen lässt der Text offen, alle als Lesart gerechnet: ob nur volle oder auch angefangene Jahre der Beitragszeit zählen (`Jahre291d`), ob ‚um ein Drittel‘ die monatliche Höchstberechnungsgrundlage meint (linear) oder den schon erhöhten Betrag (aufgezinst, `Steigerung291d`), und ob auf Cent oder wie die Höchstberechnungsgrundlage auf 20 Euro gerundet wird (`Drittel291d`). Den Rahmen über die ersten beiden gibt `hoechstRahmen291d`; bei vollen vier Jahren fallen sie zusammen, nach 37 oder 49 Monaten und ab dem sechsten Jahr nicht (`freibetrag291d_beispiele`). Satz 2 (Monate) und Satz 3 (Jahre) gelten nebeneinander nicht: eine BMSVG-Abfertigung wird nur nach Satz 3 gerechnet (Annahme).
* **‚jenes Vielfache des unpfändbaren Freibetrags‘ (§ 291d Abs 1 Satz 4, Abs 2):** Freibetrag der auf die Monate verteilten Leistung mal die Monate, oder Freibetrag der ganzen Leistung mal die Monate: Lesart `Vielfaches291d` (`vielfaches291d_beispiele`, `vielfaches291d_hoechstens`).
* **‚erst nach vier Wochen‘ (§ 291d Abs 1 Satz 5, § 291f Abs 1 Satz 2):** Ab wann die vier Wochen laufen, sagt der Text nicht: der Beginn ist Eingabe. Ob am 28. Tag nach dem Beginn schon ausgezahlt werden darf (28 Tage Abstand) oder erst am 29. (vier volle Wochen), ist Lesart (`Edikt167.Zaehlung175`, `sperreEnde291d`); am 28. Tag gibt `auszahlung291d` ‚offen‘. Ein freier Tag verschiebt das Ende nicht, weil die Sperre durch bloßen Zeitablauf wirkt (`Grundlagen.Fristende.Fristfunktion.zeitablauf`; `vielfaches291d_beispiele` mit Randtag am Sonntag und am 8. Dezember).
* **Bruchteile eines Cent bei 30 und 10 Prozent (§ 291f Abs 1):** ab- oder aufgerundet: Lesart `Forderungen289.Cent290c` (`verbleib291f_grenzen`).

## Befunde

Das Modul `Einmalig291d` bildet §§ 291d bis 291f EO in Definitionen und Sätzen ab; alle Sätze sind vollständig bewiesen.

* **§ 291d Abs 1 mit `Existenzminimum` (`freibetrag291d_bruecke`):** Für alle Eingaben ist der Freibetrag für eine Leistung für einen Monat der von `Existenzminimum.freibetrag` mit dem erhöhten allgemeinen Grundbetrag.
* **§ 291d Abs 1 Satz 2 und 3 (`hoechstRahmen291d_monate`):** Für alle Eingaben hängt die Höchstberechnungsgrundlage einer Leistung für Monate von keiner Lesart des Satzes 3 ab.
* **§ 291d Abs 1 Satz 2 (`freibetrag291d_monoton`):** Für alle Eingaben geben mehr Monate nie einen kleineren Freibetrag, und der Freibetrag übersteigt nie die Berechnungsgrundlage.
* **§ 291d Abs 1 Satz 4 und Abs 2 (`vielfaches291d_hoechstens`):** Für alle Eingaben übersteigt das Vielfache in keiner Lesart die Leistung.
* **§ 291e (`belassen291e_grenzen`):** Für alle Eingaben übersteigt der belassene Betrag nie den Bedarf und nie den Freibetrag, der bei Einkünften in Höhe der Vergütung verbliebe; bei Gefahr ist der Antrag abzuweisen.
* **§ 291f mit § 290a (`anwendbar291f_ergaenzt`):** Für alle Wertungen fällt eine sonstige wiederkehrende Vergütung genau dann sicher unter § 291f, wenn sie sicher nicht unter § 290a Abs 1 Z 2 fällt.
* **§ 291f (`verbleib291f_grenzen`):** Für alle Eingaben liegen die Rundungen höchstens einen Cent auseinander; nach Abs 2 bleibt nie weniger als nach Abs 1 und nie mehr als der Betrag.
* **Abgabenguthaben und `Forderungen289`:** Seit 1. 7. 2021 bleibt vom Abgabenguthaben aus der Arbeitnehmerveranlagung ein Anteil nach § 291f Abs 1; `Forderungen289.nachzahlung290c` und die dortige Einordnung von LG Wiener Neustadt RWN0000027 (2017, vor § 291f) behandeln eine solche Gutschrift als Nachzahlung nach § 290c Abs 3.

**Annahmen:**

* **Übergangsrecht:** Der Exekutionsantrag ist nach dem 30. Juni 2021 bei Gericht eingelangt (§ 502 Abs 1 Satz 2 EO, `Uebergang502`). Für ältere Verfahren gilt die frühere Fassung, soweit die Gesamtreform 2021 die Bestimmungen geändert hat; dieses Modul rechnet sie nicht.
* Kodierung: Pflicht oder Rechtsfolge = ‚besteht‘; ‚erst‘ = notwendige Bedingung; ‚auf Antrag‘ = notwendige Bedingung (wie in `Zusammenrechnung292`); ‚ist abzuweisen‘ = ‚ausgeschlossen‘; Schweigen = ‚nicht geregelt‘.
* Beträge in Cent, Richtsatz monatlich als Eingabe. Die Rundung der Grundbeträge (Unterhaltsgrundbetrag je Person, 30. Teil auf Cent) ist wie in `Existenzminimum` (Abschnitt ‚Annahmen (Rundung …)‘) fest gewählt; `Freibetrag291a` führt sie als Lesarten und zeigt, dass sie bis 4 Euro (Monat) auseinanderliegen können (`Freibetrag291a.grundbetrag291a_rundung`); an Cent-Grenzen (`freibetrag291d`, `vielfaches291d`, `belassen291e`, `erhoehung291f`) kann das Ergebnis davon abhängen. Die Berechnungsgrundlage der einmaligen Leistungen ist Eingabe. Eine Leistung für null Monate zählt wie für einen Monat. Beim Vielfachen nach § 291d Abs 1 Satz 4 gilt der erhöhte allgemeine Grundbetrag aus Satz 1 (Merkmal Sonderzahlungen auf nein setzen); bei Abs 2 und 4 ist das Merkmal Eingabe.
* Art der Leistung, Monate, Beitragsmonate nach dem BMSVG, Antrag, Beginn der vier Wochen und erhaltene Grundbeträge sind Tatsachen; Ersatzcharakter, wesentliche Inanspruchnahme, Arbeitsanteil und Gefahr sind Wertungen; der Bedarf nach § 291e ist Eingabe (Würdigung nach Satz 1 und 2).

## Mutationstest

Werkzeug `tools/mutiere.py` mit `-j 1`, Verzeichnis `~/scratch/mut/eo/Einmalig291d`. Erster Lauf: 84 Mutanten, 82 gültig, 78 getötet, 4 überlebt, 2 ungültig (Fehler in einer Definition). Zwei Überlebende waren echt: ein Cent Abzug in `vielfaches291d` (Lesart `ganz`, sichtbar erst unter der Höchstberechnungsgrundlage) und die Grenze in `erhoehung291f` (es fehlt ein Cent); seither prüfen `vielfaches291d_beispiele` eine Leistung von 2 000 Euro und `verbleib291f_beispiele` den fehlenden Cent. Zweiter Lauf: 84 Mutanten, 83 gültig, 81 getötet, 2 überlebt, 1 ungültig. Die zwei Überlebenden sind gleichwertig: vertauschte Argumente von `Wertung.und` in `belassen291e` (symmetrisch) und Aufrunden mit 98 statt 99 in `verbleib291f` (der Steigerungssatz ist ein Vielfaches von 10, der Rest nach Division durch 100 nie 1).

Den Satz `anwendbar291f_ergaenzt` bricht kein Mutant des Werkzeugs. Handmutant (Kopie unter `~/scratch/eo/tmp-A16/`): `anwendbar291f` ohne die Verneinung von § 290a Abs 1 Z 2; bricht `anwendbar291f_ergaenzt` und `verbleib291f_beispiele`. Sonst ohne brechenden Mutanten ist nur der private Hilfssatz `kern291d`.

Review-Fix (Lesarten `Jahre291d` und `Steigerung291d` in `hoechst291d`, Rahmen `hoechstRahmen291d`, `freibetrag291d`; Sperre nach Zählweise `sperreEnde291d` und `auszahlung291d`), Werkzeug mit `-j 1` nur auf diese Definitionen, Verzeichnis `~/scratch/mut/eo/fix16/Einmalig291d`. Erster Lauf: 71 Mutanten, 66 gültig, 55 getötet, 11 überlebt, 5 ungültig. Vier Überlebende waren echt: Monate durch 11 statt 12 bei ganzen Jahren (47 Monate), und in `hoechstRahmen291d` die kleinste Lesart ersetzt oder die Minima vertauscht (61 Monate, ganze und angefangene Jahre verschieden); seither prüft sie `freibetrag291d_beispiele`. Zweiter Lauf: 71 Mutanten, 66 gültig, 59 getötet, 7 überlebt, 5 ungültig. Die sieben Überlebenden sind gleichwertig: In `hoechstRahmen291d` ist die Lesart ganze Jahre, linear stets die kleinste und angefangene Jahre, aufgezinst stets die größte (mehr Jahre geben nie weniger, aufgezinst nie weniger als linear; das ist nicht als Satz bewiesen, nur so begründet); Mutanten, die die beiden mittleren Werte ersetzen oder ein Minimum mit dem Maximum vertauschen, ändern den Rahmen darum nicht (sechs). In `sperreEnde291d` die Wertung des Kalenders: bei bloßem Zeitablauf liest `Grundlagen.Fristende.Fristfunktion.zeitablauf` den Kalender nicht (eins).

## Nicht modelliert

* Die Würdigung der wirtschaftlichen Verhältnisse nach § 291e Abs 1 Satz 2 (in der Eingabe des Bedarfs) und die freie Überzeugung nach Satz 3 (die Obergrenze ist mit dem Freibetrag gerechnet).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 291d, 291e, 291f EO, OGH RS0129304 | `freibetrag291d_bruecke`, `hoechstRahmen291d_monate`, `freibetrag291d_monoton`, `vielfaches291d_hoechstens`, `belassen291e_grenzen`, `anwendbar291f_ergaenzt`, `verbleib291f_grenzen`

namespace AustrianLawLean.EO.Einmalig291d

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (Ende Fristfunktion argKalender)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)
open AustrianLawLean.ZPO.Revisionszulaessigkeit502 (folgeWenn notwendigeBedingung)
open AustrianLawLean.ZPO.UebergangRegel (KalenderTag kt)
open AustrianLawLean.EO.Existenzminimum (Zeitraum berechnungsgrundlage freibetrag grundbetrag steigerungssatz
  hoechstgrundlage abrunden freibetrag_le)
open AustrianLawLean.EO.Forderungen289 (Leistung290a Cent290c katalog290a umfang290a)
open AustrianLawLean.EO.Zusammenrechnung292 (Bezug292 voraussetzung292)

/-! ## Einmalige Leistungen bei Beendigung des Arbeitsverhältnisses (§ 291d Abs 1) -/

/-- Eine einmalige Leistung, die bei Beendigung des Arbeitsverhältnisses vom Arbeitgeber gebührt (§ 291d Abs 1 Satz 1). -/
inductive Beendigung291d where
  /-- Die Abfertigung. -/
  | abfertigung
  /-- Die Kündigungsentschädigung (ausgenommen). -/
  | kuendigungsentschaedigung
  /-- Eine andere einmalige Leistung bei Beendigung (etwa eine Urlaubsersatzleistung). -/
  | andere
  deriving DecidableEq, Repr

/-- **§ 291d Abs 1 Satz 1:** Gehört die Leistung zu den zusammen behandelten einmaligen Leistungen? Alle außer der Kündigungsentschädigung (‚mit Ausnahme‘).
    * @key p291d/abs1/satz1 -/
def erfasst291d : Beendigung291d → Bool
  | .kuendigungsentschaedigung => false
  | _ => true

/-- Wofür die Höchstberechnungsgrundlage vervielfacht oder erhöht wird (§ 291d Abs 1 Satz 2 und 3). -/
inductive Grundlage291d where
  /-- Die Anzahl der Monate, für die die Leistung zusteht (Satz 2; null zählt wie ein Monat, Annahme). -/
  | monate (m : Nat)
  /-- Eine Abfertigung nach dem BMSVG mit der Beitragszeit in Monaten (Satz 3; Tatsache). Wie daraus Jahre werden, ist Lesart (`Jahre291d`). -/
  | bmsvg (beitragsmonate : Nat)
  deriving DecidableEq, Repr

/-- Wie die Erhöhung um ein Drittel je Jahr (§ 291d Abs 1 Satz 3) gerundet wird (Lesart, keine Voreinstellung). -/
inductive Drittel291d where
  /-- Auf Cent abgerundet. -/
  | cent
  /-- Nach § 291 Abs 2 auf 20 Euro abgerundet, wie die Höchstberechnungsgrundlage (§ 291a Abs 5). -/
  | schritt
  deriving DecidableEq, Repr

/-- Wie ‚ab dem vierten Jahr pro Jahr‘ (§ 291d Abs 1 Satz 3) die Jahre der Beitragszeit zählt (Wortlautfrage, keine Voreinstellung). -/
inductive Jahre291d where
  /-- Nur volle Jahre zählen (Beitragsmonate durch 12, abgerundet): das vierte Jahr erst nach 48 Monaten. -/
  | ganze
  /-- Jedes angefangene Jahr zählt: das vierte Jahr ab dem 37. Monat. -/
  | angefangene
  deriving DecidableEq, Repr

/-- Worauf sich ‚um ein Drittel‘ (§ 291d Abs 1 Satz 3) bezieht (Wortlautfrage, keine Voreinstellung). -/
inductive Steigerung291d where
  /-- Je Jahr um ein Drittel der monatlichen Höchstberechnungsgrundlage (linear). -/
  | linear
  /-- Je Jahr um ein Drittel des schon erhöhten Betrags (aufgezinst). -/
  | aufgezinst
  deriving DecidableEq, Repr

/-- **§ 291d Abs 1 Satz 2 und 3 (je Lesart):** Die Höchstberechnungsgrundlage (Cent) für die einmaligen Leistungen: die monatliche nach § 291a Abs 3 (`Existenzminimum.hoechstgrundlage`), vervielfacht mit der Anzahl der Monate; bei einer Abfertigung nach dem BMSVG ab dem vierten Jahr je Jahr um ein Drittel erhöht. Wie die Jahre zählen (`Jahre291d`), ob linear oder aufgezinst (`Steigerung291d`) und wie gerundet wird (`Drittel291d`), sind Lesarten; den Rahmen über die ersten beiden gibt `hoechstRahmen291d`.
    * @key p291d/abs1/satz2
    * @key p291d/abs1/satz3 -/
def hoechst291d (lj : Jahre291d) (ls : Steigerung291d) (ld : Drittel291d) (r : Nat) (a : Grundlage291d) : Nat :=
  let h := hoechstgrundlage Zeitraum.monat.schritt r
  match a with
  | .monate m => max m 1 * h
  | .bmsvg bm =>
    let j := match lj with
      | .ganze => bm / 12
      | .angefangene => (bm + 11) / 12
    let x := match ls with
      | .linear => h + h * (j - 3) / 3
      | .aufgezinst => h * 4 ^ (j - 3) / 3 ^ (j - 3)
    match ld with
    | .cent => x
    | .schritt => abrunden Zeitraum.monat.schritt x

/-- **§ 291d Abs 1 Satz 2 und 3 (Rahmen):** Kleinste und größte Höchstberechnungsgrundlage (Cent) über die Lesarten `Jahre291d` und `Steigerung291d`, bei gewählter Rundung (`Drittel291d`). Sind beide gleich, steht der Betrag fest; sonst lässt der Text ihn innerhalb des Rahmens offen.
    * @key p291d/abs1/satz3 -/
def hoechstRahmen291d (ld : Drittel291d) (r : Nat) (a : Grundlage291d) : Nat × Nat :=
  let w1 := hoechst291d .ganze .linear ld r a
  let w2 := hoechst291d .ganze .aufgezinst ld r a
  let w3 := hoechst291d .angefangene .linear ld r a
  let w4 := hoechst291d .angefangene .aufgezinst ld r a
  (min (min w1 w2) (min w3 w4), max (max w1 w2) (max w3 w4))

/-- **§ 291d Abs 1 Satz 1 bis 3:** Der unpfändbare Freibetrag (Cent) von allen einmaligen Leistungen zusammen (Berechnungsgrundlage in Cent): wie § 291a (`Existenzminimum.grundbetrag`, `Existenzminimum.steigerungssatz`) mit dem erhöhten allgemeinen Grundbetrag (wie ohne Sonderzahlungen) und der Höchstberechnungsgrundlage nach `hoechst291d` je Lesart. Rundung der Grundbeträge fest wie in `Existenzminimum` (Annahmen im Kopf).
    * @key p291d/abs1/satz1
    * @key p291d/abs1/satz2
    * @key p291d/abs1/satz3 -/
def freibetrag291d (lj : Jahre291d) (ls : Steigerung291d) (ld : Drittel291d) (r n : Nat) (a : Grundlage291d) (bg : Nat) :
    Nat :=
  let g := grundbetrag r false n
  let e := min bg (hoechst291d lj ls ld r a)
  if e ≤ g then e else g + (e - g) * steigerungssatz n / 100

/-- Wie ‚jenes Vielfache des unpfändbaren Freibetrags, das der Anzahl der Monate entspricht‘ (§ 291d Abs 1 Satz 4, Abs 2) zu lesen ist (Wortlautfrage, keine Voreinstellung). -/
inductive Vielfaches291d where
  /-- Die Leistung wird gleichmäßig auf die Monate verteilt; je Monat der Freibetrag nach § 291a, mal die Monate. -/
  | jeMonat
  /-- Der Freibetrag nach § 291a für die ganze Leistung, mal die Monate (höchstens die Leistung). -/
  | ganz
  deriving DecidableEq, Repr

/-- **§ 291d Abs 1 Satz 4 und Abs 2 Schlussteil (Betrag):** Das Vielfache (Cent) des monatlichen Freibetrags (`Existenzminimum.freibetrag`, Monat, mit dem Merkmal Sonderzahlungen) für die Leistung (Cent) und die Monate (mindestens einer), je Lesart `Vielfaches291d`; nie mehr als die Leistung. Rundung der Grundbeträge fest wie in `Existenzminimum` (Annahmen im Kopf).
    * @key p291d/abs1/satz4
    * @key p291d/abs2/s1 -/
def vielfaches291d (lv : Vielfaches291d) (r : Nat) (s : Bool) (n leistung m : Nat) : Nat :=
  let k := max m 1
  match lv with
  | .jeMonat => k * freibetrag .monat r s n (berechnungsgrundlage .monat (leistung / k) 0)
  | .ganz => min leistung (k * freibetrag .monat r s n (berechnungsgrundlage .monat leistung 0))

/-- **§ 291d Abs 1 Satz 4 (Pflicht):** Hat dem Verpflichteten das Vielfache zu verbleiben? Auf seinen Antrag (ohne ihn `ausgeschlossen`), wenn die Voraussetzungen für eine Zusammenrechnung nicht vorliegen (`Zusammenrechnung292.voraussetzung292` der Bezüge, mit denen zusammengerechnet werden könnte, verneint).
    * @key p291d/abs1/satz4 -/
def vielfachesPflicht291d (antragVerpflichteter : Bool) (bs : List Bezug292) : Ausgang :=
  if antragVerpflichteter then folgeWenn (Wertung.nicht (voraussetzung292 bs)) else .ausgeschlossen

/-- **§ 291d Abs 1 Satz 5 und § 291f Abs 1 Satz 2 (eine Zählweise):** Der letzte Tag, an dem nach dem Beginn der vier Wochen (Kalendertag, Tatsache) noch nicht ausgezahlt werden darf. ‚erst nach vier Wochen‘: nach der Zählweise `Edikt167.Zaehlung175.abstand` genügen 28 Tage Abstand (gesperrt bis zum 27. Tag nach dem Beginn), nach `Edikt167.Zaehlung175.volleTage` müssen vier volle Wochen nach dem Tag des Beginns vergangen sein (gesperrt bis zum 28. Tag). Die Sperre wirkt durch bloßen Zeitablauf (`Grundlagen.Fristende.Fristfunktion.zeitablauf`): bis zum Ende ist keine Handlung vorzunehmen, daher verschiebt ein Samstag, Sonntag oder Feiertag das Ende nicht (Art 5 EuFrÜb gilt bei bloßem Zeitablauf nicht, siehe `Grundlagen.Fristende`).
    * @key p291d/abs1/satz5
    * @key p291f/abs1/satz2 -/
def sperreEnde291d (z : Edikt167.Zaehlung175) (beginn : KalenderTag) : Ende :=
  let tage := match z with
    | .abstand => 27
    | .volleTage => 28
  Fristfunktion.zeitablauf.ende (argKalender .offen) (beginn.val.toTag + tage)

/-- **§ 291d Abs 1 Satz 5 und § 291f Abs 1 Satz 2 (beide Zählweisen):** Darf der pfändbare Betrag an einem Tag an den betreibenden Gläubiger ausgezahlt werden? ‚erst‘ ist notwendige Bedingung: solange der Tag nach beiden Zählweisen gesperrt ist (`sperreEnde291d`), ausgeschlossen; danach ‚nicht geregelt‘; am Randtag, an dem nur eine Zählweise sperrt, `offen`.
    * @key p291d/abs1/satz5
    * @key p291f/abs1/satz2 -/
def auszahlung291d (beginn tag : KalenderTag) : Ausgang :=
  let a := (sperreEnde291d .abstand beginn).rechtzeitig tag.val.toTag
  let b := (sperreEnde291d .volleTage beginn).rechtzeitig tag.val.toTag
  notwendigeBedingung (Wertung.nicht (if a = b then a else .offen))

/-! ## Einmalige Leistungen an Stelle wiederkehrender (§ 291d Abs 2 bis 4) -/

/-- Eine einmalige Leistung nach § 291d Abs 2: die genannten Beispiele (Z 1 bis 6) oder eine andere, mit der Wertung, ob sie gewährt wird, wenn kein Anspruch auf eine wiederkehrende Leistung besteht, oder kraft Gesetzes an deren Stelle tritt. -/
inductive Ersatz291d where
  | z1
  | z2
  | z3
  | z4
  | z5
  | z6
  | andere (ersatz : Wertung)
  deriving DecidableEq, Repr

/-- **§ 291d Abs 2 Satz 1 und Z 1 bis 6:** Ist die Leistung eine einmalige Leistung nach Abs 2? Die Beispiele (‚wie insbesondere‘): `ja`; sonst die Wertung (Jubiläumsgeld nicht, OGH RS0129304).
    * @key p291d/abs2/satz1
    * @key p291d/abs2/z1
    * @key p291d/abs2/z2
    * @key p291d/abs2/z3
    * @key p291d/abs2/z4
    * @key p291d/abs2/z5
    * @key p291d/abs2/z6 -/
def ersatz291d : Ersatz291d → Wertung
  | .andere w => w
  | _ => .ja

/-- **§ 291d Abs 2 Schlussteil:** Pflicht (`folgeWenn` der Einordnung) und Betrag (Cent): das Vielfache für die Monate, für die die Leistung gewährt wird, mindestens der Freibetrag für einen Monat (`vielfaches291d`).
    * @key p291d/abs2/s1 -/
def ersatzleistung291d (lv : Vielfaches291d) (l : Ersatz291d) (r : Nat) (s : Bool) (n leistung m : Nat) : Ausgang × Nat :=
  (folgeWenn (ersatz291d l), vielfaches291d lv r s n leistung m)

/-- **§ 291d Abs 3:** Ist Abs 1 Satz 1 auf eine sonstige einmalige Leistung anzuwenden? Wenn sie eine beschränkt pfändbare Forderung nach § 290a ist (`Forderungen289.katalog290a`) und nicht von § 290a Abs 2 erfasst wird (`Forderungen289.umfang290a` nicht `besteht`). Der Freibetrag ist dann `freibetrag291d` mit einem Monat.
    * @key p291d/abs3 -/
def sonstige291d (l : Leistung290a) (imRahmen vorteilAusTaetigkeit : Bool) : Ausgang :=
  folgeWenn (Wertung.und (katalog290a l) (Wertung.ofBool (decide (umfang290a l imRahmen vorteilAusTaetigkeit ≠ .besteht))))

/-- **§ 291d Abs 4:** Was vom Anspruch auf Auszahlung des Entlassungsgeldes (Cent) zu verbleiben hat: das Sechsfache des Betrags nach § 291a Abs 2 (`Existenzminimum.grundbetrag`, monatlich, mit dem Merkmal Sonderzahlungen), höchstens der Anspruch.
    * @key p291d/abs4 -/
def entlassungsgeld291d (r : Nat) (s : Bool) (n anspruch : Nat) : Nat :=
  min anspruch (6 * grundbetrag r s n)

/-! ## Nicht wiederkehrende Vergütungen (§ 291e) -/

/-- Welche gepfändete Vergütung vorliegt (§ 291e). -/
inductive Verguetung291e where
  /-- Abs 1: eine nicht wiederkehrende Vergütung für persönlich geleistete Arbeiten; ob sie die Erwerbstätigkeit ganz oder zu einem wesentlichen Teil in Anspruch nehmen (Wertung). -/
  | arbeit (wesentlich : Wertung)
  /-- Abs 2: eine Vergütung für eine Wohngelegenheit oder die Benützung einer Sache; ob sie zu einem nicht unwesentlichen Teil Entgelt für Arbeitsleistungen ist (Wertung). -/
  | sache (arbeitsanteil : Wertung)
  /-- Eine andere Vergütung. -/
  | andere
  deriving DecidableEq, Repr

/-- **§ 291e Abs 1 und 2 (Anwendung):** Abs 1 bei Arbeitsvergütungen, Abs 2 ‚entsprechend‘ bei Sachvergütungen mit Arbeitsanteil (je die Wertung); sonst nicht.
    * @key p291e/abs1/satz1
    * @key p291e/abs2 -/
def anwendbar291e : Verguetung291e → Wertung
  | .arbeit w | .sache w => w
  | .andere => .nein

/-- **§ 291e Abs 1 Satz 1 bis 4:** Pflicht und Betrag (Cent). Pflicht: auf Antrag des Verpflichteten (ohne ihn `ausgeschlossen`), wenn § 291e anzuwenden ist; besteht die Gefahr einer schweren Schädigung des Gläubigers, ist der Antrag abzuweisen (`ausgeschlossen`, Satz 4; offen bleibt offen). Betrag: der Bedarf für einen angemessenen Zeitraum (Cent; Würdigung nach Satz 1 und 2 ist Eingabe), höchstens was als Freibetrag verbliebe, wenn die Vergütung Einkünfte nach § 290a im Zeitraum wären (Satz 3, `Existenzminimum.freibetrag`; Rundung fest wie dort).
    * @key p291e/abs1/satz1
    * @key p291e/abs1/satz2
    * @key p291e/abs1/satz3
    * @key p291e/abs1/satz4
    * @key p291e/abs2 -/
def belassen291e (antragVerpflichteter : Bool) (v : Verguetung291e) (gefahr : Wertung) (z : Zeitraum) (r : Nat)
    (s : Bool) (n verguetung bedarf : Nat) : Ausgang × Nat :=
  let pflicht :=
    if !antragVerpflichteter || gefahr = .ja then .ausgeschlossen
    else folgeWenn (Wertung.und (anwendbar291e v) (Wertung.nicht gefahr))
  (pflicht, min bedarf (freibetrag z r s n (berechnungsgrundlage z verguetung 0)))

/-! ## Sonstige Vergütungen und Abgabenguthaben (§ 291f) -/

/-- Wovon nach § 291f ein Teil zu verbleiben hat. -/
inductive Art291f where
  /-- Eine sonstige wiederkehrende Vergütung für Arbeitsleistungen; ob sie die Erwerbstätigkeit ganz oder zu einem wesentlichen Teil in Anspruch nimmt (Wertung, wie `Forderungen289.Leistung290a.z2`). -/
  | verguetung (wesentlich : Wertung)
  /-- Das Abgabenguthaben im Rahmen der Arbeitnehmerveranlagung. -/
  | abgabenguthaben
  /-- Eine andere Forderung. -/
  | andere
  deriving DecidableEq, Repr

/-- **§ 291f Abs 1 Satz 1 (Anwendung):** Eine sonstige wiederkehrende Vergütung, wenn sie nicht unter § 290a Abs 1 Z 2 fällt (Verneinung von `Forderungen289.katalog290a`); das Abgabenguthaben stets; sonst nicht.
    * @key p291f/abs1/satz1 -/
def anwendbar291f : Art291f → Wertung
  | .verguetung w => Wertung.nicht (katalog290a (.z2 w))
  | .abgabenguthaben => .ja
  | .andere => .nein

/-- **§ 291f Abs 1 Satz 1 (Betrag):** Was dem Verpflichteten vom Betrag (Cent) verbleibt: 30 Prozent und 10 Prozent für jede unterhaltsberechtigte Person, höchstens fünf (`Existenzminimum.steigerungssatz`); Bruchteile eines Cent je Lesart `Forderungen289.Cent290c` ab- oder aufgerundet.
    * @key p291f/abs1/satz1 -/
def verbleib291f (lc : Cent290c) (n betrag : Nat) : Nat :=
  let x := betrag * steigerungssatz n
  match lc with
  | .abwaerts => x / 100
  | .aufwaerts => (x + 99) / 100

/-- **§ 291f Abs 2:** Pflicht und Betrag (Cent). Auf Antrag des Verpflichteten (ohne ihn `ausgeschlossen`) ist der Betrag nach Abs 1 zu erhöhen, soweit er die Grundbeträge (`Existenzminimum.grundbetrag` für den Zeitraum) von einem anderen Bezug nicht erhalten hat (erhaltene Grundbeträge in Cent): um den fehlenden Teil, höchstens bis zum ganzen Betrag. Hat er sie ganz erhalten, sagt Abs 2 nichts.
    * @key p291f/abs2 -/
def erhoehung291f (antragVerpflichteter : Bool) (lc : Cent290c) (z : Zeitraum) (r : Nat) (s : Bool)
    (n betrag erhalten : Nat) : Ausgang × Nat :=
  let fehlt := grundbetrag (z.basis r) s n - erhalten
  if antragVerpflichteter then
    (if 0 < fehlt then .besteht else .nichtGeregelt, min betrag (verbleib291f lc n betrag + fehlt))
  else (.ausgeschlossen, verbleib291f lc n betrag)

/-! ## Sätze -/

/-- Hilfssatz: Der Kern des § 291a Abs 3 (bis zum Grundbetrag alles, darüber ein Prozentsatz bis 100) nimmt mit der Grundlage nie ab und übersteigt sie nie. -/
private theorem kern291d (g k e1 e2 : Nat) (hk : k ≤ 100) (h : e1 ≤ e2) :
    (if e1 ≤ g then e1 else g + (e1 - g) * k / 100) ≤ (if e2 ≤ g then e2 else g + (e2 - g) * k / 100) ∧
    (if e2 ≤ g then e2 else g + (e2 - g) * k / 100) ≤ e2 := by
  have h1 : (e1 - g) * k / 100 ≤ (e2 - g) * k / 100 :=
    Nat.div_le_div_right (Nat.mul_le_mul_right k (by omega))
  have h2 : (e2 - g) * k / 100 ≤ (e2 - g) * 100 / 100 :=
    Nat.div_le_div_right (Nat.mul_le_mul_left _ hk)
  have h3 : (e2 - g) * 100 / 100 = e2 - g := Nat.mul_div_cancel _ (by decide)
  constructor <;> split <;> (try split) <;> omega

/-- **§ 291d Abs 1 mit `Existenzminimum` (für alle Eingaben):** Für eine Leistung für einen Monat (oder ohne Monate) ist der Freibetrag der von `Existenzminimum.freibetrag` mit dem erhöhten allgemeinen Grundbetrag (monatlich, ohne Sonderzahlungen), in allen Lesarten. -/
theorem freibetrag291d_bruecke (lj : Jahre291d) (ls : Steigerung291d) (ld : Drittel291d) (r n bg : Nat) :
    freibetrag291d lj ls ld r n (.monate 1) bg = freibetrag .monat r false n bg ∧
    freibetrag291d lj ls ld r n (.monate 0) bg = freibetrag .monat r false n bg := by
  constructor <;> simp [freibetrag291d, hoechst291d, freibetrag, Existenzminimum.freibetragAus, Zeitraum.basis] <;> rfl

/-- **§ 291d Abs 1 Satz 2 (für alle Eingaben):** Mehr Monate geben nie einen kleineren Freibetrag; der Freibetrag übersteigt nie die Berechnungsgrundlage. -/
theorem freibetrag291d_monoton (lj : Jahre291d) (ls : Steigerung291d) (ld : Drittel291d) (r n bg m m' : Nat)
    (h : m ≤ m') :
    freibetrag291d lj ls ld r n (.monate m) bg ≤ freibetrag291d lj ls ld r n (.monate m') bg ∧
    freibetrag291d lj ls ld r n (.monate m) bg ≤ bg := by
  have hk : steigerungssatz n ≤ 100 := by
    unfold steigerungssatz Existenzminimum.personen; omega
  have hm : max m 1 * hoechstgrundlage Zeitraum.monat.schritt r ≤ max m' 1 * hoechstgrundlage Zeitraum.monat.schritt r :=
    Nat.mul_le_mul_right _ (by omega)
  have he : min bg (max m 1 * hoechstgrundlage Zeitraum.monat.schritt r) ≤
      min bg (max m' 1 * hoechstgrundlage Zeitraum.monat.schritt r) := by omega
  simp only [freibetrag291d, hoechst291d]
  exact ⟨(kern291d _ _ _ _ hk he).1, Nat.le_trans (kern291d (grundbetrag r false n) _ _ _ hk (Nat.le_refl _)).2
    (Nat.min_le_left _ _)⟩

/-- **§ 291d Abs 1 Satz 2 und 3 (für alle Eingaben):** Bei einer Leistung für Monate (Satz 2) hängt die Höchstberechnungsgrundlage von keiner Lesart des Satzes 3 ab: der Rahmen ist bestimmt, die monatliche Höchstberechnungsgrundlage mal die Monate (mindestens einer). -/
theorem hoechstRahmen291d_monate (ld : Drittel291d) (r m : Nat) :
    hoechstRahmen291d ld r (.monate m) =
      (max m 1 * hoechstgrundlage Zeitraum.monat.schritt r, max m 1 * hoechstgrundlage Zeitraum.monat.schritt r) := by
  simp [hoechstRahmen291d, hoechst291d]

/-- **§ 291d Abs 1 Satz 1 bis 3 (Beispiele, Richtsatz 2026, ohne Unterhaltspflichten):** Abfertigung von 9 000 Euro für drei Monate: Freibetrag 3 768,20 Euro statt 2 634,20 Euro für einen Monat (erhöhter allgemeiner Grundbetrag 1 526 Euro). Kündigungsentschädigung ausgenommen. BMSVG bei einem Richtsatz von 1 300 Euro (Höchstberechnungsgrundlage 5 200 Euro): nach 36 Beitragsmonaten in jeder Lesart unverändert. Nach 37 Monaten zählt das vierte Jahr nur, wenn angefangene Jahre zählen: Rahmen 5 200 bis 6 933,33 Euro (auf Cent). Nach 48 Monaten in allen Lesarten 6 933,33 Euro auf Cent, 6 920 Euro auf 20 Euro gerundet: das Ergebnis 6 933,33 Euro gilt also nur für die Lesart auf Cent, ist aber bei vollen vier Jahren von der Zählweise der Jahre und von linear oder aufgezinst unabhängig. Nach 49 Monaten zählen ganze Jahre vier, angefangene fünf: Rahmen 6 933,33 bis 9 244,44 Euro. Nach 47 Monaten zählen ganze Jahre erst drei. Nach 61 Monaten (ganze fünf, angefangene sechs Jahre) reicht der Rahmen von 8 666,66 Euro (ganze Jahre, linear) bis 12 325,92 Euro (angefangene Jahre, aufgezinst). Nach 72 Monaten (sechstes Jahr) linear das Doppelte (10 400 Euro), aufgezinst 12 325,92 Euro. -/
theorem freibetrag291d_beispiele :
    freibetrag291d .ganze .linear .schritt Existenzminimum.richtsatz2026 0 (.monate 3) 900000 = 376820 ∧
    freibetrag291d .ganze .linear .schritt Existenzminimum.richtsatz2026 0 (.monate 1) 900000 = 263420 ∧
    erfasst291d .abfertigung = true ∧ erfasst291d .kuendigungsentschaedigung = false ∧
    erfasst291d .andere = true ∧
    hoechstRahmen291d .cent 130000 (.bmsvg 36) = (520000, 520000) ∧
    hoechst291d .ganze .linear .cent 130000 (.bmsvg 37) = 520000 ∧
    hoechst291d .angefangene .linear .cent 130000 (.bmsvg 37) = 693333 ∧
    hoechstRahmen291d .cent 130000 (.bmsvg 37) = (520000, 693333) ∧
    hoechstRahmen291d .cent 130000 (.bmsvg 48) = (693333, 693333) ∧
    hoechst291d .ganze .linear .schritt 130000 (.bmsvg 48) = 692000 ∧
    hoechst291d .ganze .linear .cent 130000 (.bmsvg 49) = 693333 ∧
    hoechst291d .angefangene .linear .cent 130000 (.bmsvg 49) = 866666 ∧
    hoechstRahmen291d .cent 130000 (.bmsvg 49) = (693333, 924444) ∧
    hoechst291d .ganze .linear .cent 130000 (.bmsvg 47) = 520000 ∧
    hoechstRahmen291d .cent 130000 (.bmsvg 61) = (866666, 1232592) ∧
    hoechst291d .ganze .linear .cent 130000 (.bmsvg 72) = 1040000 ∧
    hoechst291d .ganze .aufgezinst .cent 130000 (.bmsvg 72) = 1232592 ∧
    hoechstRahmen291d .schritt 130000 (.bmsvg 72) = (1040000, 1232000) ∧
    freibetrag291d .ganze .linear .cent 130000 0 (.bmsvg 72) 2000000 <
      freibetrag291d .ganze .aufgezinst .cent 130000 0 (.bmsvg 72) 2000000 ∧
    hoechst291d .ganze .linear .cent 130000 (.monate 2) = 1040000 := by
  decide

/-- **§ 291d Abs 1 Satz 4 und Abs 2 (für alle Eingaben):** Das Vielfache übersteigt in keiner Lesart die Leistung. -/
theorem vielfaches291d_hoechstens (lv : Vielfaches291d) (r : Nat) (s : Bool) (n leistung m : Nat) :
    vielfaches291d lv r s n leistung m ≤ leistung := by
  cases lv with
  | ganz => exact Nat.min_le_left _ _
  | jeMonat =>
    simp only [vielfaches291d]
    generalize max m 1 = k
    have h1 := freibetrag_le .monat r s n (berechnungsgrundlage .monat (leistung / k) 0)
    have h2 : berechnungsgrundlage .monat (leistung / k) 0 ≤ leistung / k := by
      unfold berechnungsgrundlage abrunden
      have := Nat.div_mul_le_self (leistung / k - 0) Zeitraum.monat.schritt
      omega
    have h3 : k * (leistung / k) ≤ leistung := Nat.mul_div_le leistung k
    have h4 := Nat.mul_le_mul_left k (Nat.le_trans h1 h2)
    omega

/-- **§ 291d Abs 1 Satz 4 und 5, Abs 2 (Beispiele, Richtsatz 2026, ohne Unterhaltspflichten, mit Sonderzahlungen):** Leistung 9 000 Euro für drei Monate: je Monat 3 000 Euro, Freibetrag dreimal 1 815,60 Euro = 5 446,80 Euro; oder dreimal der Freibetrag der ganzen Leistung (2 481,60 Euro) = 7 444,80 Euro; eine Leistung von 2 000 Euro für einen Monat: 1 515,60 Euro. Pflicht auf Antrag ohne mögliche Zusammenrechnung; mit möglicher Zusammenrechnung nichts; ohne Antrag ausgeschlossen. Auszahlung erst nach vier Wochen: Beginn 1. März 2026, am 28. März (und vor dem Beginn) ausgeschlossen; am 29. März, einem Sonntag, sperrt nur die Zählweise der vollen Wochen: offen; am 30. März nicht mehr gesperrt. Das Ende der Sperre wird nicht verschoben: Beginn 10. November 2026, Randtag 8. Dezember (Feiertag) offen, am 9. Dezember frei; Beginn 29. November 2026, volle Wochen enden am Sonntag, 27. Dezember, und bleiben dort. Abs 2: Abfindung einer Hinterbliebenenpension für 0 Monate: mindestens ein Monat. -/
theorem vielfaches291d_beispiele :
    vielfaches291d .jeMonat Existenzminimum.richtsatz2026 true 0 900000 3 = 544680 ∧
    vielfaches291d .ganz Existenzminimum.richtsatz2026 true 0 900000 3 = 744480 ∧
    vielfaches291d .ganz Existenzminimum.richtsatz2026 true 0 200000 1 = 151560 ∧
    vielfachesPflicht291d true [⟨1, .geld, .ja, false, 900000⟩] = .besteht ∧
    vielfachesPflicht291d true [⟨1, .geld, .ja, false, 900000⟩, ⟨2, .geld, .ja, false, 90000⟩] = .nichtGeregelt ∧
    vielfachesPflicht291d true [⟨1, .geld, .ja, false, 900000⟩, ⟨2, .geld, .ja, true, 90000⟩] = .offen ∧
    vielfachesPflicht291d false [⟨1, .geld, .ja, false, 900000⟩] = .ausgeschlossen ∧
    auszahlung291d (kt 2026 3 1) (kt 2026 3 28) = .ausgeschlossen ∧
    auszahlung291d (kt 2026 3 1) (kt 2026 2 20) = .ausgeschlossen ∧
    auszahlung291d (kt 2026 3 1) (kt 2026 3 29) = .offen ∧
    auszahlung291d (kt 2026 3 1) (kt 2026 3 30) = .nichtGeregelt ∧
    auszahlung291d (kt 2026 11 10) (kt 2026 12 8) = .offen ∧
    auszahlung291d (kt 2026 11 10) (kt 2026 12 9) = .nichtGeregelt ∧
    sperreEnde291d .volleTage (kt 2026 11 29) = .am (kt 2026 12 27).val.toTag ∧
    sperreEnde291d .abstand (kt 2026 11 29) = .am (kt 2026 12 26).val.toTag ∧
    ersatzleistung291d .jeMonat .z1 Existenzminimum.richtsatz2026 true 0 200000 0 = (.besteht, 151560) ∧
    ersatzleistung291d .jeMonat (.andere .nein) Existenzminimum.richtsatz2026 true 0 200000 0 =
      (.nichtGeregelt, 151560) := by
  decide

/-- **§ 291d Abs 3 und 4 (Beispiele):** Einmalige Ausgleichszahlung für eine Wettbewerbsbeschränkung (§ 290a Abs 1 Z 3), nicht von Abs 2 erfasst: Abs 1 Satz 1 anzuwenden (OGH RS0114055); vom Abs 2 erfasst: nicht geregelt; eine nicht genannte Leistung: nichts. Entlassungsgeld (Richtsatz 2026, mit Sonderzahlungen, ohne Unterhaltspflichten): bis 7 848 Euro unpfändbar. -/
theorem sonstige291d_beispiele :
    sonstige291d .z3 false false = .besteht ∧ sonstige291d .z3 true false = .nichtGeregelt ∧
    sonstige291d .andere false false = .nichtGeregelt ∧
    sonstige291d (.z2 .offen) false false = .offen ∧
    entlassungsgeld291d Existenzminimum.richtsatz2026 true 0 50000 = 50000 ∧
    entlassungsgeld291d Existenzminimum.richtsatz2026 true 0 1000000 = 784800 := by
  decide

/-- **§ 291e (für alle Eingaben):** Der zu belassende Betrag übersteigt nie den Bedarf und nie den Freibetrag, der bei Einkünften in Höhe der Vergütung verbliebe; besteht die Gefahr einer schweren Schädigung, ist der Antrag stets abzuweisen. -/
theorem belassen291e_grenzen (a : Bool) (v : Verguetung291e) (w : Wertung) (z : Zeitraum) (r : Nat) (s : Bool)
    (n verguetung bedarf : Nat) :
    (belassen291e a v w z r s n verguetung bedarf).2 ≤ bedarf ∧
    (belassen291e a v w z r s n verguetung bedarf).2 ≤
      freibetrag z r s n (berechnungsgrundlage z verguetung 0) ∧
    (belassen291e a v .ja z r s n verguetung bedarf).1 = .ausgeschlossen := by
  simp only [belassen291e]
  refine ⟨Nat.min_le_left _ _, Nat.min_le_right _ _, ?_⟩
  simp

/-- **§ 291e (Beispiele, Richtsatz 2026, Monat, mit Sonderzahlungen, ohne Unterhaltspflichten):** Honorar von 2 000 Euro, das die Erwerbstätigkeit ganz in Anspruch nimmt: auf Antrag ist der Bedarf von 1 500 Euro zu belassen; ein Bedarf von 1 600 Euro nur bis 1 515,60 Euro. Gefahr offen: offen; ohne Antrag oder bei Gefahr ausgeschlossen. Miete mit Arbeitsanteil: entsprechend. -/
theorem belassen291e_beispiele :
    belassen291e true (.arbeit .ja) .nein .monat Existenzminimum.richtsatz2026 true 0 200000 150000 = (.besteht, 150000) ∧
    belassen291e true (.arbeit .ja) .nein .monat Existenzminimum.richtsatz2026 true 0 200000 160000 = (.besteht, 151560) ∧
    (belassen291e true (.arbeit .ja) .offen .monat Existenzminimum.richtsatz2026 true 0 200000 150000).1 = .offen ∧
    (belassen291e false (.arbeit .ja) .nein .monat Existenzminimum.richtsatz2026 true 0 200000 150000).1 =
      .ausgeschlossen ∧
    (belassen291e true (.sache .ja) .nein .monat Existenzminimum.richtsatz2026 true 0 200000 150000).1 = .besteht ∧
    (belassen291e true .andere .nein .monat Existenzminimum.richtsatz2026 true 0 200000 150000).1 = .nichtGeregelt := by
  decide

/-- **§ 291f mit § 290a Abs 1 Z 2 (für alle Wertungen):** Eine sonstige wiederkehrende Vergütung fällt genau dann sicher unter § 291f, wenn sie sicher nicht unter § 290a Abs 1 Z 2 fällt; ist das eine offen, ist es auch das andere. -/
theorem anwendbar291f_ergaenzt (w : Wertung) :
    (anwendbar291f (.verguetung w) = .ja ↔ katalog290a (.z2 w) = .nein) ∧
    (anwendbar291f (.verguetung w) = .offen ↔ katalog290a (.z2 w) = .offen) := by
  cases w <;> decide

/-- **§ 291f (für alle Eingaben):** Aufgerundet bleibt höchstens ein Cent mehr als abgerundet; nie mehr als der Betrag. Mit Antrag nach Abs 2 bleibt nie weniger als nach Abs 1 und nie mehr als der Betrag. -/
theorem verbleib291f_grenzen (lc : Cent290c) (z : Zeitraum) (r : Nat) (s : Bool) (n betrag erhalten : Nat) :
    verbleib291f .abwaerts n betrag ≤ verbleib291f .aufwaerts n betrag ∧
    verbleib291f .aufwaerts n betrag ≤ verbleib291f .abwaerts n betrag + 1 ∧
    verbleib291f lc n betrag ≤ betrag ∧
    min betrag (verbleib291f lc n betrag) ≤ (erhoehung291f true lc z r s n betrag erhalten).2 ∧
    (erhoehung291f true lc z r s n betrag erhalten).2 ≤ betrag := by
  have hk : steigerungssatz n ≤ 100 := by
    unfold steigerungssatz Existenzminimum.personen; omega
  have hx : betrag * steigerungssatz n ≤ betrag * 100 := Nat.mul_le_mul_left _ hk
  have hle : verbleib291f lc n betrag ≤ betrag := by
    cases lc <;> simp only [verbleib291f] <;> omega
  refine ⟨?_, ?_, hle, ?_, ?_⟩
  · simp only [verbleib291f]; omega
  · simp only [verbleib291f]; omega
  · simp only [erhoehung291f, ↓reduceIte]; omega
  · simp only [erhoehung291f, ↓reduceIte]; omega

/-- **§ 291f (Beispiele, Richtsatz 2026, Monat, mit Sonderzahlungen):** Nebenjob von 10,01 Euro ohne Unterhaltspflichten: 3 Euro abgerundet, 3,01 Euro aufgerundet; Abgabenguthaben von 500 Euro bei zwei Unterhaltspflichten: 250 Euro. Auf Antrag ohne andere Grundbeträge: ein Nebenjob von 1 000 Euro bleibt ganz; nach 1 000 Euro erhaltenen Grundbeträgen 608 Euro; fehlt ein Cent: 300,01 Euro; nach den ganzen Grundbeträgen 300 Euro (nicht geregelt); ohne Antrag ausgeschlossen. -/
theorem verbleib291f_beispiele :
    anwendbar291f (.verguetung .nein) = .ja ∧ anwendbar291f (.verguetung .ja) = .nein ∧
    anwendbar291f .abgabenguthaben = .ja ∧ anwendbar291f .andere = .nein ∧
    verbleib291f .abwaerts 0 1001 = 300 ∧ verbleib291f .aufwaerts 0 1001 = 301 ∧
    verbleib291f .abwaerts 2 50000 = 25000 ∧
    erhoehung291f true .abwaerts .monat Existenzminimum.richtsatz2026 true 0 100000 0 = (.besteht, 100000) ∧
    erhoehung291f true .abwaerts .monat Existenzminimum.richtsatz2026 true 0 100000 100000 = (.besteht, 60800) ∧
    erhoehung291f true .abwaerts .monat Existenzminimum.richtsatz2026 true 0 100000 130800 = (.nichtGeregelt, 30000) ∧
    erhoehung291f true .abwaerts .monat Existenzminimum.richtsatz2026 true 0 100000 130799 = (.besteht, 30001) ∧
    erhoehung291f false .abwaerts .monat Existenzminimum.richtsatz2026 true 0 100000 0 = (.ausgeschlossen, 30000) := by
  decide

end AustrianLawLean.EO.Einmalig291d
