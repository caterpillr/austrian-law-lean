import AustrianLawLean.BUAG.Urlaubsentgelt
import AustrianLawLean.AVG.Fristen
import AustrianLawLean.Grundlagen.Fristende

/-!
# Bauarbeiter-Urlaubs- und Abfertigungsgesetz: Abfertigung (§§ 13a, 13b, 13c, 13d, 13e, 13g BUAG)

Fassung: RIS, geltende Fassung am 9. Dezember 2026, CC BY 4.0. Bauarbeiter-Urlaubs- und Abfertigungsgesetz (Gesetzesnummer 10008275), § 13a (`NOR40194415`), § 13b (`NOR40040270`), § 13c (`NOR40270682`), § 13d (`NOR40279651`), § 13e (`NOR40040273`), § 13g (`NOR40040275`). Eine Abfrage mit `--datum 2027-06-01` liefert für diese Bestimmungen dieselben
Dokumentnummern; eine kundgemachte künftige Fassung gibt es nicht.

Zitate:
* **§ 13a Abs 1 BUAG:** „Arbeitnehmer haben bei Auflösung des Arbeitsverhältnisses und Erfüllung der Voraussetzungen gemäß §§ 13b und 13c Anspruch auf Abfertigung: 1. Männer nach Vollendung des 65. Lebensjahres, Frauen nach Vollendung des 60. Lebensjahres;“ Und Z 6: „wenn der Arbeitnehmer nach Beendigung des letzten Arbeitsverhältnisses
  mindestens zwölf Monate in keinem Arbeitsverhältnis mehr steht, auf das die Abfertigungsbestimmungen dieses Bundesgesetzes anzuwenden sind und er in diesem Zeitraum kein Überbrückungsgeld gemäß § 13l bezieht“.
* **§ 13a Abs 2 BUAG:** „Arbeitnehmerinnen haben bei Erfüllung der Voraussetzungen gemäß § 13b und Vorliegen von mindestens 260 Beschäftigungswochen Anspruch auf die Hälfte der zustehenden Abfertigung (§§ 13b Abs. 7, 13d), höchstens jedoch auf drei Monatsentgelte“. **Abs 4:** „Ein Abfertigungsanspruch gebührt nicht, wenn der männliche Arbeitnehmer
  seinen Austritt im Sinne des Abs. 3 erklärt, nachdem der gemeinsame Haushalt mit dem Kind aufgehoben oder die überwiegende Betreuung des Kindes beendet wurde.“
* **§ 13b Abs 1 BUAG:** „Voraussetzung für den Erwerb eines Anspruches auf Abfertigung ist 1. das Vorliegen eines ununterbrochenen Arbeitsverhältnisses im Ausmaß von drei Jahren (156 Beschäftigungswochen; §§ 5 und 6) bei einem Arbeitgeber oder 2. das Vorliegen von mindestens 92 Beschäftigungswochen innerhalb eines Zeitraumes von 156 Wochen“ und
  „sofern zwischen den Beschäftigungswochen jeweils keine Unterbrechungen von mehr als 22 Wochen liegen und am Ende des Zeitraumes von 156 Wochen ein Arbeitsverhältnis zu einem dieser Arbeitgeber besteht.“
* **§ 13b Abs 2 BUAG:** „Die Voraussetzung des Abs. 1 Z 2 ist auch dann erfüllt, wenn der Arbeitnehmer nach Vorliegen von mindestens 92 Beschäftigungswochen während der letzten 22 Wochen des Zeitraumes von 156 Wochen gekündigt wird und der Arbeitgeber“ in den Fällen der Z 1 (schriftliche Zusage auf Wiedereinstellung, der der Arbeitnehmer zeitgerecht nachkommt),
  Z 2 (Nichteinstellung entgegen der Zusage) und Z 3 (keine Zusage).
* **§ 13b Abs 8 und 9 BUAG:** „Beschäftigungszeiten nach diesem Bundesgesetz, die gemäß § 23 Abs. 1 Angestelltengesetz, BGBl. Nr. 292/1921, in der jeweils geltenden Fassung für eine Abfertigung nach dem Angestelltengesetz berücksichtigt werden, sind für die Erfüllung der Anspruchsvoraussetzungen gemäß Abs. 1 sowie für die Anrechnung gemäß § 13c
  nicht heranzuziehen.“ Und Abs 9: „Beschäftigungszeiten nach diesem Bundesgesetz, die nicht gemäß § 23 Abs. 1 Angestelltengesetz für eine Abfertigung berücksichtigt werden, sind einem Anspruch auf Abfertigung nach diesem Bundesgesetz zugrunde zu legen.“
* **§ 13c Abs 2 BUAG:** „Zeiten des Grundwehr- oder Ausbildungs- oder ordentlichen Zivildienstes sind jedoch sowohl für die Erfüllung der Voraussetzung des § 13b als auch für die Anrechnung gemäß Abs. 1 nur heranzuziehen, wenn der Grundwehr- oder Ausbildungs- oder ordentliche Zivildienst während eines aufrechten Arbeitsverhältnisses geleistet wurde
  und die Art der Auflösung dieses Arbeitsverhältnisses nicht gemäß Abs. 4 Z 1 bis 4 erfolgte.“
* **§ 13c Abs 4 BUAG:** „Beschäftigungszeiten aus einem Arbeitsverhältnis bleiben sowohl für die Erfüllung der Voraussetzungen des § 13b als auch bei der Anrechnung gemäß Abs. 1 unberücksichtigt, wenn dieses Arbeitsverhältnis durch 1. Einvernehmen zwischen Arbeitgeber und Arbeitnehmer, 2. Kündigung seitens des Arbeitnehmers, 3. vorzeitigen Austritt des
  Arbeitnehmers ohne wichtigen Grund oder 4. Entlassung aus Verschulden des Arbeitnehmers aufgelöst wird, soweit im folgenden nicht anderes bestimmt ist.“
* **§ 13c Abs 5 BUAG:** „Endet ein Arbeitsverhältnis in den Fällen des § 13a Abs. 1 Z 1 bis 5 sowie 7 bis 12 durch Kündigung seitens des Arbeitnehmers, so sind die Beschäftigungszeiten aus diesem Arbeitsverhältnis sowohl für die Erfüllung der Voraussetzung des § 13b als auch bei der Anrechnung gemäß Abs. 1 zu berücksichtigen.“ Und: „Dasselbe gilt,
  wenn das Arbeitsverhältnis wegen Inanspruchnahme des Überbrückungsgeldes durch Kündigung seitens des Arbeitnehmers oder durch Einvernehmen zwischen Arbeitgeber und Arbeitnehmer endet.“
* **§ 13c Abs 6 BUAG:** „Zeiten eines Lehrverhältnisses sind dann zu berücksichtigen, wenn die Zahl der Beschäftigungswochen einschließlich der Lehrzeit 364 Beschäftigungswochen beträgt.“
* **§ 13c Abs 8 BUAG:** „Bestreitet der Arbeitnehmer die vom Arbeitgeber der Urlaubs- und Abfertigungskasse bekannt gegebene Beendigungsart, so hat er dies binnen drei Jahren ab Beendigung des Arbeitsverhältnisses gegenüber der Urlaubs- und Abfertigungskasse geltend zu machen.“ Und: „Die gerichtliche Geltendmachung der unrichtigen Beendigungsart
  ist binnen vier Jahren ab Beendigung des Arbeitsverhältnisses zulässig.“
* **§ 13d Abs 1 BUAG:** „Der Abfertigungsanspruch beträgt nach 156 Beschäftigungswochen 2 Monatsentgelte, nach 260 Beschäftigungswochen 3 Monatsentgelte, nach 520 Beschäftigungswochen 4 Monatsentgelte, nach 780 Beschäftigungswochen 6 Monatsentgelte, nach 1040 Beschäftigungswochen 9 Monatsentgelte, nach 1300 Beschäftigungswochen 12 Monatsentgelte.“
  Und: „Insgesamt darf bei mehrmaliger Geltendmachung von Ansprüchen der Höchstanspruch von zwölf Monatsentgelten nicht überschritten werden.“
* **§ 13d Abs 2 BUAG:** „Die Grundlage für die Berechnung der Monatsentgelte ist unabhängig vom Zeitpunkt der Geltendmachung der im Zeitpunkt der Entstehung des Anspruches (§ 13a) für den Arbeitnehmer in den letzten 52 Wochen vor Beendigung des letzten Arbeitsverhältnisses geltende kollektivvertragliche Stundenlohn zuzüglich eines Zuschlages von 20 vH.“
* **§ 13d Abs 4 BUAG:** „Für die Berechnung des Monatsentgelts sind ferner die anteiligen gesetzlichen oder kollektivvertraglichen Sonderzahlungen heranzuziehen.“
* **§ 13e BUAG:** „Wird ein Anspruch auf Abfertigung durch Auszahlung abgegolten, so sind für den Erwerb eines neuen Anspruches die Anspruchsvoraussetzungen des § 13b neuerlich zu erfüllen.“ Und Abs 2: „Übersteigen bei Abgeltung eines Abfertigungsanspruches die erworbenen anrechenbaren Beschäftigungszeiten die Zahl der für diesen Abfertigungsanspruch
  erforderlichen Beschäftigungswochen (§ 13d Abs. 1), so sind diese Beschäftigungszeiten bei der Bemessung eines neuen Anspruchs zu berücksichtigen, sofern sich dieser auf Grund von mindestens 260 neuerlichen Beschäftigungswochen ergibt.“
* **§ 13g BUAG:** „Der Abfertigungsanspruch verfällt innerhalb von drei Jahren nach Fälligkeit, es sei denn, der Arbeitnehmer nimmt innerhalb dieser Frist neuerlich eine Beschäftigung in einem diesem Bundesgesetz unterliegenden Arbeitsverhältnis auf.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur "BUAG §13b" --gericht Justiz --text` (sechs Rechtssätze), `"BUAG §13d"` (keine Treffer).
* **RS0052540** (OGH 9 ObA 116/90, 23.5.1990, zu § 13b): »Werden aber die Beschäftigungszeiten aus einem den Abfertigungsbestimmungen des BUAG unterliegenden Arbeitsverhältnis bei der Übernahme ins Angestelltenverhältnis als Vordienstzeiten gemäß § 23 Abs 1 AngG angerechnet und in die Berechnung der Angestelltenabfertigung einbezogen,
  so können sie nicht mehr für die Berechnung einer Abfertigung nach dem BUAG herangezogen werden.« (in `zaehltFuerBuag` modelliert)
* **RS0029058** (OGH 9 ObA 182/94 u. a., zu § 13b): »Die Zeiten der Aussetzung der Arbeitspflicht und Entgeltpflicht während der Winterszeit sind für den Erwerb eines Abfertigungsanspruches nicht anzurechnen« (nicht modelliert: betrifft Zeiten vor dem 1.10.1987, Art V Abs 4).
* **RS0052529** (OGH 9 ObA 103/94, 13.7.1994, zu § 13g): »§ 13 g BUAG enthält eine abschließende Regelung über den Verfall und stellt - anders als § 11 Abs 2 BUAG - auf gerichtliche Geltendmachung ab.« Der Rechtssatz erging zu einer älteren
  Fassung; dass er für die Fassung seit 2001 weiter gilt, ist eine Fortschreibung. `abfertigungVerfallen` nimmt die Geltendmachung als Eingabe
  (`Geltendmachung`); ist sie unbekannt, bleibt es `offen`, wo es darauf ankommt.
* **RS0106134** (OGH 8 ObA 2313/96x, 14.11.1996, zu § 13c Abs 7 und 4): betrifft Mitteilungspflichten des Arbeitgebers, keine Frist (nicht modelliert).
Zu §§ 13a und 13d keine Rechtssätze gefunden; kein Praxisfall (kein gefestigter Rechtssatz mit Zahlen).

## Annahmen (Lesart)

* **Ein Arbeitsverhältnis:** `pruefe` prüft Anlass, Wartezeit und Beendigungsart des letzten Arbeitsverhältnisses und nimmt die anrechenbaren Beschäftigungswochen als Zahl (Parameter). Die Anrechnung früherer Arbeitsverhältnisse (§ 13c Abs 1), die Konzernzurechnung (§ 13b Abs 6), Personalbereitstellung und Mischbetriebe (Abs 7) sind nicht modelliert.
* **Unterbrechung:** In `wartezeit` ist die längste Unterbrechung zwischen den Beschäftigungswochen Parameter; die Zählung der Wochen selbst (§§ 5, 6) ist nicht modelliert.
* **Beendigungsart (§ 13c Abs 4, 5):** Die Auflösung gilt entweder als unschädlich (Zeiten zählen) oder nicht. Das Gesetz sagt nur, die Zeiten „bleiben unberücksichtigt“; das Modell macht daraus: ohne anrechenbare Zeiten kein Anspruch (`Mangel.beendigungsart`). Die Teilpension des Abs 5 Satz 3 ist als Kündigung durch den Arbeitnehmer mit Teilpension beim anderen Arbeitgeber modelliert.
* **Lehrzeit (§ 13c Abs 6):** „364 Beschäftigungswochen beträgt“ wird als „erreicht mindestens 364“ gelesen.
* **Monatsentgelt (§ 13d):** Stundenlohn mal 1,2 mal Stunden je Monat plus anteilige Sonderzahlungen, kaufmännisch gerundet auf Cent. Die Stunden je Monat (Abs 3) und die Sonderzahlungen (Abs 4) sind Parameter, weil das Gesetz sie nicht beziffert.
* **Hälfte der Abfertigung (§ 13a Abs 2):** Die Hälfte wird kaufmännisch auf den Cent gerundet.
* **Fristen (§ 13c Abs 8, § 13g):** Drei oder vier Jahre nach § 902 Abs 2 ABGB (`plusJahre`). Fällt das Ende auf einen Samstag, Sonntag oder
  anerkannten Feiertag, rückt es auf den nächsten Werktag (§ 903 Satz 3 ABGB, Art 5 EuFrÜb; `Grundlagen.Fristende`, `Regel.zivilrecht`); am
  Karfreitag ist es bei offener Notifikation `offen`. Das ist eine **Anwendung**: OGH 1 Ob 55/13i (zur Verjährung nach § 1489 ABGB) wendet das auf alle
  materiellrechtlichen Fristen des Privatrechts an; eine Entscheidung zu § 13c Abs 8 oder § 13g BUAG wurde nicht gefunden (RIS-Judikatur zur Norm,
  24. Dezember 2026: ein Rechtssatz zu § 13g, RS0052529, zwei zu § 13c, keiner zum Fristende). Das BUAG verweist nicht auf das AVG. Beide Paragraphen
  wurden in der heute geltenden Fassung gelesen; § 13g gilt seit 1. Jänner 2001, § 13c Abs 8 nennt seit 1. April 2021 dieselben Fristen (ältere
  Fassungen nicht gelesen). Die Fristenhemmung im Frühjahr 2020 ist nicht modelliert.
  Liegt die Beendigung oder Fälligkeit vor dem Jahr 2000, geben `bestreitungRechtzeitig` und `abfertigungVerfallen` `offen`.
  Ob der Arbeitsantritt (§ 13g) eine Handlung ist, für die die Verschiebung über freie Tage gilt, ist offen: Ein Antritt nach dem rechnerischen
  Ende, aber bis zum verschobenen, gibt `offen`.

## Befunde

* § 13a Abs 1 Z 1 knüpft noch an das ungleiche Pensionsalter von Männern (65) und Frauen (60) an; der Wortlaut ist so modelliert, wie er lautet (`anlaesse`).
* § 13a Abs 1 Z 6 verlangt zwölf Monate ohne Arbeitsverhältnis und ohne Bezug von Überbrückungsgeld; wer in dieser Zeit Überbrückungsgeld bezieht, hat aus Z 6 keinen Anlass (`kein_anlass_ohne_gruende`).
* Die Staffel steigt nie und übersteigt nie zwölf Monatsentgelte (`monatsentgelte_monoton`, `monatsentgelte_hoechstens_zwoelf`); unter 156 Beschäftigungswochen gibt es nichts (`unter_156_keine_monatsentgelte`).
* Bei mehrmaliger Geltendmachung bleibt die Summe aller Monatsentgelte bei höchstens zwölf (`restanspruch_hoechstens_zwoelf`).
* Die Abfertigung der Mutter ist nie höher als drei Monatsentgelte (`eltern_hoechstens_drei_monatsentgelte`); der Vater verliert den Anspruch, wenn er erst nach Aufhebung des gemeinsamen Haushalts austritt (`vater_nach_haushaltsaufloesung_nichts`).
* Ein Anspruch besteht nur mit Anlass, Wartezeit und unschädlicher Beendigungsart (`anspruch_voraussetzungen`).
* § 13e Abs 2: Überhangszeiten gehen nur in einen neuen Anspruch ein, wenn dieser auf mindestens 260 neuen Wochen beruht (`neue_wochen_ohne_260`, `neue_wochen_mit_260`).

## Nicht modelliert

* § 13a Abs 1a (Alterspension nach Überbrückungsgeld), Abs 5 (Teilzeit nach MSchG oder VKG), Abs 3 im Einzelnen (Karenz nach VKG: nur als Parameter); die Fristen des Austritts nach Abs 2 (Schutzfrist, acht Wochen, drei Monate vor Ende der Karenz) sind in `Austritt` nur als Ergebnis (fristgerecht oder nicht) abgebildet.
* § 13b Abs 3 (zeitgerechte Wiederaufnahme: nur als Fallgruppe in `Wiedereinstellung`), Abs 4 (Beschäftigungszeiten bei anderen Arbeitgebern in Unterbrechungen), Abs 5 (Meldung), Abs 6 (Konzern), Abs 7 (Personalbereitstellung, Mischbetriebe), Abs 8 (Refundierung an den Arbeitgeber, Bemessung).
* § 13c Abs 1 (Anrechnung der nachfolgenden Zeiten, acht Zuschlagszeiträume), Abs 3 (Kalenderwoche als Beschäftigungswoche), Abs 6 Satz 2 bis 4 (nach der Lehrzeit muss die Wartezeit des § 13b erfüllt werden, Vorzeiten beim selben Arbeitgeber, § 13e Abs 2 sinngemäß), Abs 7.
* § 13d Abs 2 Satz 2 und 3 (überwiegende Einstufung, Lohnerhöhung, vereinbarter Stundenlohn), Abs 3, 3a und 3b (Stundenzahl bei Teilzeit, Teilpension), Abs 4 Satz 2 und 3 (kollektivvertragliche Regelung der Sonderzahlungen).
* § 13e Abs 3 (Insolvenz des Arbeitgebers), § 13g Satz 2 und 3 (Verlust der Zeiten nach dem Verfall), § 13f (Zahlung), die Verwaltung der Auszahlung durch die Kasse.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 13a bis 13e, 13g BUAG (Anlässe, Wartezeit, Beendigungsart, Staffel, Eltern, Überhang, Fristen, Verfall), OGH RS0052540, RS0029058 | `kein_anlass_ohne_gruende`, `wartezeit_z1`, `lange_unterbrechung_schadet`, `andere_immer_beruecksichtigt`, `monatsentgelte_monoton`, `monatsentgelte_hoechstens_zwoelf`, `unter_156_keine_monatsentgelte`, `restanspruch_hoechstens_zwoelf`, `eltern_hoechstens_drei_monatsentgelte`, `vater_nach_haushaltsaufloesung_nichts`, `neue_wochen_ohne_260`, `neue_wochen_mit_260`, `bestreitung_bis_rechnerisch`, `bis_rechnerisch_nicht_verfallen`, `neue_beschaeftigung_verhindert_verfall`, `vierjahresfrist_grenze`, `fristen_vor_2000`, `anspruch_voraussetzungen`

namespace AustrianLawLean.BUAG.Abfertigung

open AustrianLawLean.AVG.Fristen (Tag Datum plusJahre)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (Fristkalender Regel Ende argKalender)
open AustrianLawLean.BUAG.Urlaubsentgelt (runde)

/-! ## § 13a: Anlässe -/

/-- Das Geschlecht, auf das § 13a Abs 1 Z 1 und Abs 3 abstellen. -/
inductive Geschlecht where
  | mann
  | frau
  deriving DecidableEq, Repr

/-- Die Anlässe des § 13a Abs 1 (Z 11 und 12 sind aufgehoben). -/
inductive Anlass where
  /-- Z 1: Alter (Männer 65, Frauen 60). -/
  | alter
  /-- Z 2: vorzeitige Alterspension bei langer Versicherungsdauer. -/
  | vorzeitigeAlterspension
  /-- Z 3: Sonderruhegeld nach dem Nachtschicht-Schwerarbeitsgesetz. -/
  | sonderruhegeld
  /-- Z 4: Sonderunterstützung. -/
  | sonderunterstuetzung
  /-- Z 5: Invaliditätspension (§ 254 ASVG). -/
  | invaliditaetspension
  /-- Z 6: mindestens zwölf Monate in keinem Arbeitsverhältnis mehr, ohne Überbrückungsgeld. -/
  | zwoelfMonateOhneArbeitsverhaeltnis
  /-- Z 7: Alterspension nach § 4 Abs 2 APG. -/
  | alterspensionApg2
  /-- Z 8: Alterspension nach § 4 Abs 3 APG. -/
  | alterspensionApg3
  /-- Z 9: voraussichtlich mindestens sechs Monate andauernde Invalidität (§ 367 Abs 4 ASVG). -/
  | invaliditaetFestgestellt
  /-- Z 10: Arbeitsverhinderung nach Ende der Entgeltfortzahlung und des Krankengeldes während eines Leistungsstreitverfahrens über Invalidität. -/
  | leistungsstreit
  deriving DecidableEq, Repr

/-- Die Lage des Arbeitnehmers bei Auflösung des Arbeitsverhältnisses, soweit § 13a Abs 1 daran anknüpft. -/
structure Lage where
  geschlecht : Geschlecht
  alterJahre : Nat
  vorzeitigeAlterspension : Bool
  sonderruhegeld : Bool
  sonderunterstuetzung : Bool
  invaliditaetspension : Bool
  /-- Volle Monate seit Beendigung des letzten Arbeitsverhältnisses ohne ein dem BUAG unterliegendes Arbeitsverhältnis. -/
  monateOhneArbeitsverhaeltnis : Nat
  /-- Ob in diesem Zeitraum Überbrückungsgeld (§ 13l) bezogen wurde. -/
  ueberbrueckungsgeldBezogen : Bool
  alterspensionApg2 : Bool
  alterspensionApg3 : Bool
  invaliditaetFestgestellt : Bool
  leistungsstreit : Bool

/-- § 13a Abs 1 Z 1 bis 10: Alle Anlässe, die auf die Lage zutreffen. Eine leere Liste heißt: kein Anlass. -/
def anlaesse (l : Lage) : List Anlass :=
  (if (l.geschlecht == .mann && decide (65 ≤ l.alterJahre)) || (l.geschlecht == .frau && decide (60 ≤ l.alterJahre)) then [Anlass.alter] else []) ++
  (if l.vorzeitigeAlterspension then [Anlass.vorzeitigeAlterspension] else []) ++
  (if l.sonderruhegeld then [Anlass.sonderruhegeld] else []) ++
  (if l.sonderunterstuetzung then [Anlass.sonderunterstuetzung] else []) ++
  (if l.invaliditaetspension then [Anlass.invaliditaetspension] else []) ++
  (if decide (12 ≤ l.monateOhneArbeitsverhaeltnis) && !l.ueberbrueckungsgeldBezogen then [Anlass.zwoelfMonateOhneArbeitsverhaeltnis] else []) ++
  (if l.alterspensionApg2 then [Anlass.alterspensionApg2] else []) ++
  (if l.alterspensionApg3 then [Anlass.alterspensionApg3] else []) ++
  (if l.invaliditaetFestgestellt then [Anlass.invaliditaetFestgestellt] else []) ++
  (if l.leistungsstreit then [Anlass.leistungsstreit] else [])

/-- Eine Lage ganz ohne Anlass: 64 Jahre alter Mann, nichts davon. -/
def lageOhneAnlass : Lage :=
  { geschlecht := .mann, alterJahre := 64, vorzeitigeAlterspension := false, sonderruhegeld := false, sonderunterstuetzung := false,
    invaliditaetspension := false, monateOhneArbeitsverhaeltnis := 0, ueberbrueckungsgeldBezogen := false, alterspensionApg2 := false,
    alterspensionApg3 := false, invaliditaetFestgestellt := false, leistungsstreit := false }

/-- Befund (§ 13a Abs 1): Wer nur Überbrückungsgeld bezieht und sonst nichts erfüllt, hat keinen Anlass; ohne Überbrückungsgeld nach zwölf Monaten schon (Z 6). Ein Mann mit 64 hat noch keinen Altersanlass, mit 65 schon; eine Frau schon mit 60. -/
theorem kein_anlass_ohne_gruende :
    anlaesse lageOhneAnlass = [] ∧
    anlaesse { lageOhneAnlass with monateOhneArbeitsverhaeltnis := 12, ueberbrueckungsgeldBezogen := true } = [] ∧
    anlaesse { lageOhneAnlass with monateOhneArbeitsverhaeltnis := 12 } = [.zwoelfMonateOhneArbeitsverhaeltnis] ∧
    anlaesse { lageOhneAnlass with monateOhneArbeitsverhaeltnis := 11 } = [] ∧
    anlaesse { lageOhneAnlass with alterJahre := 65 } = [.alter] ∧
    anlaesse { lageOhneAnlass with geschlecht := .frau, alterJahre := 60 } = [.alter] ∧
    anlaesse { lageOhneAnlass with geschlecht := .frau, alterJahre := 59 } = [] := by
  decide

/-! ## § 13b: Wartezeit -/

/-- Was der Arbeitgeber einem in den letzten 22 Wochen des Zeitraums gekündigten Arbeitnehmer zugesagt hat (§ 13b Abs 2). -/
inductive Wiedereinstellung where
  /-- Z 1: schriftliche Zusage; der Arbeitnehmer kommt der Aufforderung zeitgerecht nach (oder nur deshalb nicht, weil ihn das Arbeitsamt vermittelt hat). -/
  | zusageUndAufnahme
  /-- Z 2: Zusage, aber der Arbeitgeber stellt entgegen der Zusage ohne Verschulden des Arbeitnehmers nicht mehr ein. -/
  | zusageNichtEingehalten
  /-- Z 3: keine Zusage. -/
  | keineZusage
  /-- Zusage, der Arbeitnehmer kommt der Aufforderung aber aus eigenem Grund nicht zeitgerecht nach (keine der Fallgruppen Z 1 bis 3). -/
  | zusageNichtGefolgt
  deriving DecidableEq, Repr

/-- Die Zahlen und Umstände für die Wartezeit nach § 13b Abs 1 und 2. -/
structure Wartelage where
  /-- Ununterbrochenes Arbeitsverhältnis bei einem Arbeitgeber in Beschäftigungswochen (Z 1). -/
  ununterbrochenWochen : Nat
  /-- Beschäftigungswochen innerhalb eines Zeitraums von 156 Wochen (Z 2). -/
  wochenImZeitraum : Nat
  /-- Längste Unterbrechung zwischen den Beschäftigungswochen in Wochen (Z 2). -/
  laengsteUnterbrechung : Nat
  /-- Ob am Ende des Zeitraums von 156 Wochen ein Arbeitsverhältnis zu einem dieser Arbeitgeber besteht. -/
  arbeitsverhaeltnisAmEnde : Bool
  /-- Ob der Arbeitnehmer in den letzten 22 Wochen gekündigt wurde, und was zugesagt wurde (Abs 2). -/
  gekuendigtInLetzten22 : Option Wiedereinstellung

/-- Durch welche Ziffer des § 13b Abs 1 die Wartezeit erfüllt ist. -/
inductive Wartezeit where
  /-- Z 1: 156 Beschäftigungswochen ununterbrochen. -/
  | durchZ1
  /-- Z 2 (auch über Abs 2): mindestens 92 Beschäftigungswochen innerhalb von 156 Wochen. -/
  | durchZ2
  /-- Nicht erfüllt. -/
  | nichtErfuellt
  deriving DecidableEq, Repr

/-- § 13b Abs 2: Ob die Voraussetzung des Abs 1 Z 2 auch ohne Arbeitsverhältnis am Ende des Zeitraums erfüllt ist: bei Kündigung in den letzten 22 Wochen in den Fällen der Z 1, 2 und 3. -/
def ausnahmeAbsatz2 : Option Wiedereinstellung → Bool
  | some .zusageUndAufnahme => true
  | some .zusageNichtEingehalten => true
  | some .keineZusage => true
  | _ => false

/-- § 13b Abs 1 und 2: Die Wartezeit. -/
def wartezeit (w : Wartelage) : Wartezeit :=
  if 156 ≤ w.ununterbrochenWochen then .durchZ1
  else if 92 ≤ w.wochenImZeitraum && decide (w.laengsteUnterbrechung ≤ 22) && (w.arbeitsverhaeltnisAmEnde || ausnahmeAbsatz2 w.gekuendigtInLetzten22) then .durchZ2
  else .nichtErfuellt

/-- Befund (§ 13b Abs 1): 156 ununterbrochene Wochen genügen (155 zeigt `beispiele_wartezeit`, dort nur zusammen mit den übrigen Voraussetzungen von Z 2). (Definitionssatz, ausgewiesen: wertet die Definition aus, die Aussage steckt im Wortlaut und in der Definition.) -/
theorem wartezeit_z1 (w : Wartelage) (h : 156 ≤ w.ununterbrochenWochen) : wartezeit w = .durchZ1 := by
  simp [wartezeit, h]

/-- Befund (§ 13b Abs 1 Z 2): Eine Unterbrechung über 22 Wochen schadet Z 2 (bei weniger als 156 ununterbrochenen Wochen). (Definitionssatz, ausgewiesen: wertet die Definition aus, die Aussage steckt im Wortlaut und in der Definition.) -/
theorem lange_unterbrechung_schadet (w : Wartelage) (h1 : w.ununterbrochenWochen < 156) (h2 : 22 < w.laengsteUnterbrechung) :
    wartezeit w = .nichtErfuellt := by
  unfold wartezeit
  have h3 : ¬ 156 ≤ w.ununterbrochenWochen := by omega
  have h4 : ¬ w.laengsteUnterbrechung ≤ 22 := by omega
  simp [h3, h4]

/-- Beispiele (§ 13b): 156 ununterbrochene Wochen; 100 Wochen in 156 mit kurzen Unterbrechungen und Arbeitsverhältnis am Ende; dasselbe ohne Arbeitsverhältnis am Ende, aber nach Kündigung in den letzten 22 Wochen ohne Zusage (Abs 2 Z 3) beziehungsweise bei Zusage, der der Arbeitnehmer nicht folgt; nur 91 Wochen. -/
theorem beispiele_wartezeit :
    wartezeit ⟨156, 156, 0, true, none⟩ = .durchZ1 ∧
    wartezeit ⟨155, 100, 20, true, none⟩ = .durchZ2 ∧
    wartezeit ⟨155, 100, 20, false, none⟩ = .nichtErfuellt ∧
    wartezeit ⟨155, 100, 20, false, some .keineZusage⟩ = .durchZ2 ∧
    wartezeit ⟨155, 100, 20, false, some .zusageNichtGefolgt⟩ = .nichtErfuellt ∧
    wartezeit ⟨155, 91, 20, true, none⟩ = .nichtErfuellt ∧
    wartezeit ⟨155, 100, 23, true, none⟩ = .nichtErfuellt := by
  decide

/-! ## § 13b Abs 8 und 9: Abgrenzung zum Angestelltengesetz -/

/-- § 13b Abs 8 und 9 mit RS0052540: Beschäftigungszeiten nach dem BUAG zählen für die BUAG-Abfertigung nur, wenn sie nicht für eine Abfertigung nach dem Angestelltengesetz (§ 23 Abs 1 AngG) berücksichtigt werden. -/
def zaehltFuerBuag (fuerAngGBeruecksichtigt : Bool) : Bool := !fuerAngGBeruecksichtigt

/-! ## § 13c: Beendigungsart und Anrechnung -/

/-- Die Art der Auflösung des Arbeitsverhältnisses (§ 13c Abs 4). -/
inductive Beendigungsart where
  /-- Einvernehmen zwischen Arbeitgeber und Arbeitnehmer (Z 1). -/
  | einvernehmen
  /-- Kündigung seitens des Arbeitnehmers (Z 2). -/
  | kuendigungArbeitnehmer
  /-- Vorzeitiger Austritt des Arbeitnehmers ohne wichtigen Grund (Z 3). -/
  | austrittOhneWichtigenGrund
  /-- Entlassung aus Verschulden des Arbeitnehmers (Z 4). -/
  | entlassungVerschuldet
  /-- Jede andere Auflösung (Kündigung durch den Arbeitgeber, begründeter Austritt, unverschuldete Entlassung, Zeitablauf und anderes). -/
  | andere
  deriving DecidableEq, Repr

/-- § 13c Abs 4: Ob die Auflösung zu den vier schädlichen Arten gehört. -/
def schaedlich : Beendigungsart → Bool
  | .andere => false
  | _ => true

/-- Die Umstände der Beendigung, die § 13c Abs 5 beachtet. -/
structure Beendigungsfall where
  art : Beendigungsart
  /-- Ob das Arbeitsverhältnis wegen Inanspruchnahme des Überbrückungsgeldes endet (Abs 5 Satz 2). -/
  wegenUeberbrueckungsgeld : Bool
  /-- Ob der Arbeitnehmer kündigt, um bei einem anderen Arbeitgeber eine Teilpension nach § 4a APG in Anspruch zu nehmen (Abs 5 Satz 3). -/
  fuerTeilpensionBeiAnderem : Bool

/-- § 13c Abs 4 und 5: Ob die Beschäftigungszeiten trotz der Beendigungsart berücksichtigt werden. Ohne schädliche Art zählen sie immer. Bei schädlicher Art zählen sie nur bei Kündigung durch den Arbeitnehmer in den Fällen des § 13a Abs 1 Z 1 bis 5 und 7 bis 10 (Satz 1), bei Beendigung wegen Überbrückungsgeld durch Kündigung oder Einvernehmen (Satz 2) und bei Kündigung für eine Teilpension beim anderen Arbeitgeber (Satz 3). -/
def beruecksichtigt (b : Beendigungsfall) (as : List Anlass) : Bool :=
  !schaedlich b.art ||
  (b.art == .kuendigungArbeitnehmer && as.any (fun a => a != .zwoelfMonateOhneArbeitsverhaeltnis)) ||
  ((b.art == .kuendigungArbeitnehmer || b.art == .einvernehmen) && b.wegenUeberbrueckungsgeld) ||
  (b.art == .kuendigungArbeitnehmer && b.fuerTeilpensionBeiAnderem)

/-- § 13c Abs 2: Zeiten des Grundwehr-, Ausbildungs- oder ordentlichen Zivildienstes zählen nur, wenn der Dienst während eines aufrechten Arbeitsverhältnisses geleistet wurde und dieses nicht durch eine der Arten des Abs 4 Z 1 bis 4 aufgelöst wurde. -/
def dienstzeitZaehlt (waehrendArbeitsverhaeltnis : Bool) (art : Beendigungsart) : Bool :=
  waehrendArbeitsverhaeltnis && !schaedlich art

/-- § 13c Abs 6 Satz 1: Zeiten eines Lehrverhältnisses sind zu berücksichtigen, wenn die Zahl der Beschäftigungswochen einschließlich der Lehrzeit 364 erreicht (Lesart: mindestens 364). -/
def lehrzeitBeruecksichtigt (wochenInklusiveLehre : Nat) : Bool := decide (364 ≤ wochenInklusiveLehre)

/-- Befund (§ 13c Abs 4): Eine Kündigung durch den Arbeitnehmer ohne besonderen Anlass lässt die Zeiten unberücksichtigt; mit einem Alters- oder Pensionsanlass (Abs 5 Satz 1) zählen sie; der Anlass allein aus Z 6 genügt nicht. Bei einer Kündigung des Arbeitgebers zählen sie immer. -/
theorem beendigung_beispiele :
    beruecksichtigt ⟨.kuendigungArbeitnehmer, false, false⟩ [] = false ∧
    beruecksichtigt ⟨.kuendigungArbeitnehmer, false, false⟩ [.alter] = true ∧
    beruecksichtigt ⟨.kuendigungArbeitnehmer, false, false⟩ [.zwoelfMonateOhneArbeitsverhaeltnis] = false ∧
    beruecksichtigt ⟨.einvernehmen, false, false⟩ [.alter] = false ∧
    beruecksichtigt ⟨.einvernehmen, true, false⟩ [] = true ∧
    beruecksichtigt ⟨.austrittOhneWichtigenGrund, true, false⟩ [] = false ∧
    beruecksichtigt ⟨.entlassungVerschuldet, false, false⟩ [.alter] = false ∧
    beruecksichtigt ⟨.kuendigungArbeitnehmer, false, true⟩ [] = true ∧
    beruecksichtigt ⟨.andere, false, false⟩ [] = true := by
  decide

/-- Befund (§ 13c Abs 4): Bei einer Auflösung, die keine der vier schädlichen Arten ist, zählen die Zeiten immer. (Definitionssatz, ausgewiesen: wertet die Definition aus, die Aussage steckt im Wortlaut und in der Definition.) -/
theorem andere_immer_beruecksichtigt (b : Beendigungsfall) (as : List Anlass) (h : b.art = .andere) : beruecksichtigt b as = true := by
  simp [beruecksichtigt, schaedlich, h]

/-- Beispiele (§ 13c Abs 2 und 6): Ein Zivildienst während des Arbeitsverhältnisses zählt, nach Einvernehmen nicht; 363 Wochen mit Lehre zählen nicht, 364 schon. -/
theorem beispiele_dienst_lehre :
    dienstzeitZaehlt true .andere = true ∧ dienstzeitZaehlt true .einvernehmen = false ∧ dienstzeitZaehlt false .andere = false ∧
    lehrzeitBeruecksichtigt 363 = false ∧ lehrzeitBeruecksichtigt 364 = true ∧ zaehltFuerBuag true = false ∧ zaehltFuerBuag false = true := by
  decide

/-! ## § 13d: Höhe -/

/-- § 13d Abs 1: Die Zahl der Monatsentgelte nach `wochen` Beschäftigungswochen. -/
def monatsentgelte (wochen : Nat) : Nat :=
  if 1300 ≤ wochen then 12
  else if 1040 ≤ wochen then 9
  else if 780 ≤ wochen then 6
  else if 520 ≤ wochen then 4
  else if 260 ≤ wochen then 3
  else if 156 ≤ wochen then 2
  else 0

/-- Befund (§ 13d Abs 1): Mit mehr Beschäftigungswochen sind es nie weniger Monatsentgelte. -/
theorem monatsentgelte_monoton {a b : Nat} (h : a ≤ b) : monatsentgelte a ≤ monatsentgelte b := by
  unfold monatsentgelte
  repeat' split
  all_goals omega

/-- Befund (§ 13d Abs 1): Nie mehr als zwölf Monatsentgelte. -/
theorem monatsentgelte_hoechstens_zwoelf (w : Nat) : monatsentgelte w ≤ 12 := by
  unfold monatsentgelte
  repeat' split
  all_goals omega

/-- Befund (§ 13d Abs 1): Unter 156 Beschäftigungswochen gibt es nichts. -/
theorem unter_156_keine_monatsentgelte (w : Nat) (h : w < 156) : monatsentgelte w = 0 := by
  unfold monatsentgelte
  repeat' split
  all_goals omega

/-- Beispiele (§ 13d Abs 1): die Stufen an den Rändern. -/
theorem beispiele_staffel :
    monatsentgelte 155 = 0 ∧ monatsentgelte 156 = 2 ∧ monatsentgelte 259 = 2 ∧ monatsentgelte 260 = 3 ∧ monatsentgelte 520 = 4 ∧
    monatsentgelte 780 = 6 ∧ monatsentgelte 1039 = 6 ∧ monatsentgelte 1040 = 9 ∧ monatsentgelte 1300 = 12 ∧ monatsentgelte 2000 = 12 := by
  decide

/-- § 13d Abs 1 Satz 2 und 3: Was bei der nächsten Geltendmachung noch zusteht, wenn insgesamt gesamtWochen Beschäftigungswochen anrechenbar sind und `bisherMonate` Monatsentgelte schon abgegolten wurden: die Zahl der Monatsentgelte aus den Gesamtzeiten, höchstens zwölf, abzüglich der bisherigen. -/
def restanspruch (gesamtWochen bisherMonate : Nat) : Nat :=
  min 12 (monatsentgelte gesamtWochen) - bisherMonate

/-- Befund (§ 13d Abs 1): Die Summe aller Monatsentgelte bei mehrmaliger Geltendmachung bleibt bei höchstens zwölf (soweit die bisherigen nicht schon darüber lagen). -/
theorem restanspruch_hoechstens_zwoelf (g b : Nat) (h : b ≤ 12) : b + restanspruch g b ≤ 12 := by
  unfold restanspruch
  omega

/-- Befund (§ 13d Abs 1 Satz 2): Die Summe bleibt auch unter der Zahl, die sich aus allen Zeiten ergibt (soweit die bisherigen nicht schon darüber lagen). -/
theorem restanspruch_hoechstens_gesamt (g b : Nat) (h : b ≤ monatsentgelte g) : b + restanspruch g b ≤ monatsentgelte g := by
  unfold restanspruch
  omega

/-- § 13d Abs 2 bis 4: Das Monatsentgelt in Cent: der um 20 % erhöhte Stundenlohn (stundenlohnCent mal 1,2) mal die Stunden je Monat plus die anteiligen Sonderzahlungen, kaufmännisch auf Cent gerundet. Stunden je Monat und Sonderzahlungen sind Parameter. -/
def monatsentgeltCent (stundenlohnCent stundenJeMonat sonderzahlungenCent : Nat) : Nat :=
  runde (stundenlohnCent * 12 * stundenJeMonat) 10 + sonderzahlungenCent

/-- § 13d Abs 1: Der Abfertigungsanspruch in Cent: Zahl der Monatsentgelte mal Monatsentgelt. -/
def abfertigungCent (wochen monatsentgelt : Nat) : Nat := monatsentgelte wochen * monatsentgelt

/-- Befund (§ 13d Abs 2): Ein höherer Stundenlohn bringt nie ein niedrigeres Monatsentgelt. -/
theorem monatsentgelt_monoton (h s s' sz : Nat) (hs : s ≤ s') : monatsentgeltCent s h sz ≤ monatsentgeltCent s' h sz := by
  unfold monatsentgeltCent
  have : runde (s * 12 * h) 10 ≤ runde (s' * 12 * h) 10 := by
    apply Urlaubsentgelt.runde_mono
    exact Nat.mul_le_mul_right _ (Nat.mul_le_mul_right _ hs)
  omega

/-- Beispiel (§ 13d): Stundenlohn 20,00 Euro, 169 Stunden je Monat, Sonderzahlungen 500,00 Euro je Monat: Monatsentgelt 4 556,00 Euro. Nach 800 Beschäftigungswochen (6 Monatsentgelte) sind das 27 336,00 Euro; nach 155 Wochen nichts. -/
theorem beispiel_abfertigung :
    monatsentgeltCent 2000 169 50000 = 455600 ∧ abfertigungCent 800 455600 = 2733600 ∧ abfertigungCent 155 455600 = 0 := by
  decide

/-- § 13a Abs 2 und 3: Wer vorzeitig austritt. -/
inductive Austritt where
  /-- Der Austritt wurde in der Frist des Abs 2 (Schutzfrist, acht Wochen, drei Monate vor Ende der Karenz) erklärt. -/
  | fristgerecht
  /-- Der Austritt wurde nicht fristgerecht erklärt. -/
  | verspaetet
  /-- Der Vater erklärt den Austritt, nachdem der gemeinsame Haushalt mit dem Kind aufgehoben oder die überwiegende Betreuung beendet wurde (Abs 4). -/
  | nachHaushaltsaufloesung
  deriving DecidableEq, Repr

/-- Der Anspruch auf Abfertigung in Cent oder keiner. -/
inductive Anspruch where
  | cent (betrag : Nat)
  | keiner
  deriving DecidableEq, Repr

/-- § 13a Abs 2 bis 4: Die halbe Abfertigung bei vorzeitigem Austritt wegen Geburt, Annahme oder Pflege eines Kindes: für Arbeitnehmerinnen (Abs 2), für Väter in Karenz (Abs 3, inKarenz), je mit mindestens 260 Beschäftigungswochen; die Hälfte der Abfertigung, höchstens drei Monatsentgelte. -/
def elternAbfertigung (g : Geschlecht) (inKarenz : Bool) (austritt : Austritt) (wochen monatsentgelt : Nat) : Anspruch :=
  if 260 ≤ wochen && austritt == .fristgerecht && (g == .frau || inKarenz) then
    .cent (min (runde (abfertigungCent wochen monatsentgelt) 2) (3 * monatsentgelt))
  else .keiner

/-- Befund (§ 13a Abs 2): Die Abfertigung der Mutter ist nie höher als drei Monatsentgelte. -/
theorem eltern_hoechstens_drei_monatsentgelte (g : Geschlecht) (k : Bool) (a : Austritt) (w me b : Nat)
    (h : elternAbfertigung g k a w me = .cent b) : b ≤ 3 * me := by
  unfold elternAbfertigung at h
  split at h
  · cases h
    exact Nat.min_le_right _ _
  · cases h

/-- Befund (§ 13a Abs 4): Ein Vater, der erst nach Aufhebung des gemeinsamen Haushalts austritt, hat keinen Anspruch. (Definitionssatz, ausgewiesen: wertet die Definition aus, die Aussage steckt im Wortlaut und in der Definition.) -/
theorem vater_nach_haushaltsaufloesung_nichts (k : Bool) (w me : Nat) : elternAbfertigung .mann k .nachHaushaltsaufloesung w me = .keiner := by
  simp [elternAbfertigung]

/-- Beispiele (§ 13a Abs 2 und 3): Eine Frau mit 260 Wochen und einem Monatsentgelt von 4 556,00 Euro: 3 Monatsentgelte, die Hälfte also 6 834,00 Euro; mit 800 Wochen: Hälfte von 27 336,00 Euro wäre 13 668,00 Euro, gedeckelt auf 13 668,00 Euro (drei Monatsentgelte); verspätet nichts; ein Vater ohne Karenz nichts, mit Karenz dasselbe wie die Frau. -/
theorem beispiele_eltern :
    elternAbfertigung .frau false .fristgerecht 260 455600 = .cent 683400 ∧
    elternAbfertigung .frau false .fristgerecht 800 455600 = .cent 1366800 ∧
    elternAbfertigung .frau false .verspaetet 800 455600 = .keiner ∧
    elternAbfertigung .frau false .fristgerecht 259 455600 = .keiner ∧
    elternAbfertigung .mann false .fristgerecht 800 455600 = .keiner ∧
    elternAbfertigung .mann true .fristgerecht 260 455600 = .cent 683400 := by
  decide

/-! ## § 13e: neuer Anspruch nach Auszahlung -/

/-- § 13d Abs 1, § 13e Abs 2: Die Zahl der Wochen der höchsten Stufe, die `wochen` erreicht (null unter 156). -/
def schwelle (wochen : Nat) : Nat :=
  if 1300 ≤ wochen then 1300
  else if 1040 ≤ wochen then 1040
  else if 780 ≤ wochen then 780
  else if 520 ≤ wochen then 520
  else if 260 ≤ wochen then 260
  else if 156 ≤ wochen then 156
  else 0

/-- § 13e Abs 2: Die Überhangszeiten, die über die für den abgegoltenen Anspruch erforderlichen Wochen hinausgehen. Gedacht für einen abgegoltenen Anspruch, also `156 ≤ wochen`; darunter gab es keinen Anspruch und § 13e greift nicht (das Ergebnis `wochen` ist dort bedeutungslos). -/
def ueberhang (wochen : Nat) : Nat := wochen - schwelle wochen

/-- § 13e Abs 1 und 2: Die für einen neuen Anspruch anrechenbaren Wochen nach Auszahlung eines Anspruchs aus `alt` Wochen, wenn danach `neu` Wochen zurückgelegt wurden: nur `neu` (die abgegoltenen Zeiten dürfen nicht mehr zugerechnet werden), mit dem Überhang nur, wenn sich der neue Anspruch auf mindestens 260 neuen Wochen gründet. Nur für `156 ≤ alt` gedacht (ein abgegoltener Anspruch); wurde nichts abgegolten, gilt § 13e nicht und alle Wochen zählen. -/
def neueWochen (alt neu : Nat) : Nat := if 260 ≤ neu then ueberhang alt + neu else neu

/-- Befund (§ 13e Abs 2): Der Überhang ist höchstens die Zahl der Wochen. -/
theorem ueberhang_le (w : Nat) : ueberhang w ≤ w := by
  unfold ueberhang
  omega

/-- Befund (§ 13e Abs 1): Nach Abgeltung eines Anspruchs (`156 ≤ alt`) zählt unter 260 neuen Wochen kein Überhang. -/
theorem neue_wochen_ohne_260 (alt neu : Nat) (_hab : 156 ≤ alt) (h : neu < 260) : neueWochen alt neu = neu := by
  unfold neueWochen
  have : ¬ 260 ≤ neu := by omega
  simp [this]

/-- Befund (§ 13e Abs 2): Nach Abgeltung eines Anspruchs (`156 ≤ alt`) zählt ab 260 neuen Wochen der Überhang dazu. -/
theorem neue_wochen_mit_260 (alt neu : Nat) (_hab : 156 ≤ alt) (h : 260 ≤ neu) : neueWochen alt neu = ueberhang alt + neu := by
  simp [neueWochen, h]

/-- Beispiel (§ 13e Abs 2): Ausgezahlt nach 800 Wochen (Stufe 780): Überhang 20 Wochen; nach 259 neuen Wochen zählen 259, nach 260 neuen Wochen 280; bei genau 156 abgegoltenen Wochen gibt es keinen Überhang. -/
theorem beispiel_ueberhang : ueberhang 800 = 20 ∧ neueWochen 800 259 = 259 ∧ neueWochen 800 260 = 280 ∧ ueberhang 156 = 0 := by
  decide

/-! ## Fristen: § 13c Abs 8 und § 13g -/

/-- § 13c Abs 8, § 13g, § 902 Abs 2 ABGB: Das Ende einer Frist von `jahre` Jahren ab dem Tag `beginn` nach dem bloßen Wortlaut (derselbe Tag, sonst der letzte Tag des Monats). -/
def fristendeWortlaut (beginn : Datum) (jahre : Nat) : Tag := (plusJahre beginn jahre).toTag

/-- § 13c Abs 8, § 13g mit § 903 Satz 3 ABGB und Art 5 EuFrÜb (`Regel.zivilrecht`, Anwendung): das Ende einer Frist von `jahre` Jahren. -/
def fristEnde (k : Fristkalender) (beginn : Datum) (jahre : Nat) : Ende := Regel.zivilrecht.ende k (fristendeWortlaut beginn jahre)

/-- § 13c Abs 8: Ist die Bestreitung der Beendigungsart am Tag `tag` gegenüber der Kasse (drei Jahre, `gericht := false`) oder gerichtlich (vier Jahre,
    `gericht := true`) rechtzeitig? `offen`, wenn das Ende am Karfreitag liegt und es darauf ankommt, und bei einer Beendigung vor dem
    Jahr 2000 (Beginn der Tageszählung). -/
def bestreitungRechtzeitig (beendigung : Datum) (gericht : Bool) (tag : Tag) (k : Fristkalender := argKalender) : Wertung :=
  if beendigung.jahr < 2000 then .offen else (fristEnde k beendigung (if gericht then 4 else 3)).rechtzeitig tag

/-- Ob der Anspruch gerichtlich geltend gemacht wurde (§ 13g mit OGH RS0052529). -/
inductive Geltendmachung where
  /-- Nicht bekannt. -/
  | unbekannt
  /-- Es wurde nicht geklagt. -/
  | keine
  /-- Die Klage langte am Tag `tag` bei Gericht ein. -/
  | geklagt (tag : Tag)
  deriving DecidableEq, Repr

/-- § 13g: Ist der Abfertigungsanspruch am Tag `heute` verfallen? Ja nach Ablauf von drei Jahren ab der Fälligkeit, außer der Arbeitnehmer hat
    in der Frist wieder eine BUAG-Beschäftigung aufgenommen (`neueBeschaeftigung`: Tag der Aufnahme) oder den Anspruch rechtzeitig
    gerichtlich geltend gemacht (`klage`; OGH RS0052529, zu einer älteren Fassung). Eine Aufnahme nach dem rechnerischen Ende, aber bis zum
    verschobenen Ende ist `offen`: Ob der Arbeitsantritt eine Handlung im Sinn des § 903 Satz 3 ABGB und des Art 5 EuFrÜb ist, sagt keine
    gelesene Quelle. Die Klage ist eine solche Handlung (OGH 1 Ob 55/13i betrifft eine Klage). Fälligkeit vor dem Jahr 2000: `offen`. -/
def abfertigungVerfallen (faelligkeit : Datum) (neueBeschaeftigung : Option Tag) (heute : Tag)
    (klage : Geltendmachung := .unbekannt) (k : Fristkalender := argKalender) : Wertung :=
  if faelligkeit.jahr < 2000 then .offen else
  let ende := fristEnde k faelligkeit 3
  Wertung.und (Wertung.nicht (ende.rechtzeitig heute))
    (Wertung.und
      (match neueBeschaeftigung with
        | none => .ja
        | some t =>
          if t ≤ fristendeWortlaut faelligkeit 3 then .nein
          else if ende.rechtzeitig t = .nein then .ja else .offen)
      (match klage with
        | .unbekannt => .offen
        | .keine => .ja
        | .geklagt t => Wertung.nicht (ende.rechtzeitig t)))

/-- Befund (§ 13c Abs 8): Bis zum rechnerischen Tag ist die Bestreitung in jedem Kalender rechtzeitig (Beendigung ab 2000); die Verschiebung
    über freie Tage verlängert die Frist nur. -/
theorem bestreitung_bis_rechnerisch (k : Fristkalender) (b : Datum) (g : Bool) (tag : Tag) (h2000 : 2000 ≤ b.jahr)
    (h : tag ≤ fristendeWortlaut b (if g then 4 else 3)) : bestreitungRechtzeitig b g tag k = .ja := by
  have hj : ¬ b.jahr < 2000 := Nat.not_lt.mpr h2000
  simp only [bestreitungRechtzeitig, hj, ite_false]
  exact Grundlagen.Fristende.rechtzeitig_ja_wenn_le_frueh _ _
    (Nat.le_trans h (Grundlagen.Fristende.ende_frueh_nie_frueher _ _ _))

/-- Anwendung: Beendigung am 14. März 2024, Bestreitung gegenüber der Kasse am 1. März 2027. -/
example : bestreitungRechtzeitig ⟨2024, 3, 14⟩ false (⟨2027, 3, 1⟩ : Datum).toTag = .ja :=
  bestreitung_bis_rechnerisch _ _ _ _ (by decide) (by decide +kernel)

/-- Befund (§ 13g): Bis zum rechnerischen Ende der drei Jahre ist der Anspruch nie verfallen (Fälligkeit ab 2000). -/
theorem bis_rechnerisch_nicht_verfallen (k : Fristkalender) (f : Datum) (n : Option Tag) (heute : Tag) (kl : Geltendmachung)
    (h2000 : 2000 ≤ f.jahr) (h : heute ≤ fristendeWortlaut f 3) : abfertigungVerfallen f n heute kl k = .nein := by
  have hj : ¬ f.jahr < 2000 := Nat.not_lt.mpr h2000
  have he : (fristEnde k f 3).rechtzeitig heute = .ja :=
    Grundlagen.Fristende.rechtzeitig_ja_wenn_le_frueh _ _
      (Nat.le_trans h (Grundlagen.Fristende.ende_frueh_nie_frueher _ _ _))
  simp [abfertigungVerfallen, hj, he, Wertung.nicht, Wertung.und]

/-- Anwendung: Fälligkeit am 14. März 2024, Stand 1. März 2027, Klage unbekannt. -/
example : abfertigungVerfallen ⟨2024, 3, 14⟩ none (⟨2027, 3, 1⟩ : Datum).toTag = .nein :=
  bis_rechnerisch_nicht_verfallen _ _ _ _ _ (by decide) (by decide +kernel)

/-- Befund (§ 13g): Wer spätestens am rechnerischen Ende wieder in einem BUAG-Arbeitsverhältnis steht, verliert den Anspruch zu keinem
    späteren Tag (Fälligkeit ab 2000). -/
theorem neue_beschaeftigung_verhindert_verfall (k : Fristkalender) (f : Datum) (t heute : Tag) (kl : Geltendmachung)
    (h2000 : 2000 ≤ f.jahr) (h : t ≤ fristendeWortlaut f 3) : abfertigungVerfallen f (some t) heute kl k = .nein := by
  have hj : ¬ f.jahr < 2000 := Nat.not_lt.mpr h2000
  simp only [abfertigungVerfallen, hj, ite_false, h, ite_true]
  cases (fristEnde k f 3).rechtzeitig heute <;> rfl

/-- Anwendung: neue Beschäftigung am 1. März 2027, Stand 1. Juni 2027. -/
example : abfertigungVerfallen ⟨2024, 3, 14⟩ (some (⟨2027, 3, 1⟩ : Datum).toTag) (⟨2027, 6, 1⟩ : Datum).toTag = .nein :=
  neue_beschaeftigung_verhindert_verfall _ _ _ _ _ (by decide) (by decide +kernel)

/-- Beispiele zum Wochenende: Beendigung und Fälligkeit am 13. März 2024, drei Jahre später ist der 13. März 2027 ein Samstag: Die Frist endet
    am Montag, 15. März. Am 16. März ist die Bestreitung zu spät und der nicht eingeklagte Anspruch verfallen. Eine neue Beschäftigung am
    13. März verhindert den Verfall, am 15. März ist das offen, am 16. März nicht mehr. Eine Klage am 15. März hält den Anspruch, am 16. März
    nicht; ist die Klage unbekannt, bleibt es offen. -/
theorem beispiele_fristen :
    bestreitungRechtzeitig ⟨2024, 3, 13⟩ false (⟨2027, 3, 15⟩ : Datum).toTag = .ja ∧
    bestreitungRechtzeitig ⟨2024, 3, 13⟩ false (⟨2027, 3, 16⟩ : Datum).toTag = .nein ∧
    bestreitungRechtzeitig ⟨2024, 3, 13⟩ true (⟨2027, 3, 16⟩ : Datum).toTag = .ja ∧
    abfertigungVerfallen ⟨2024, 3, 13⟩ none (⟨2027, 3, 15⟩ : Datum).toTag = .nein ∧
    abfertigungVerfallen ⟨2024, 3, 13⟩ none (⟨2027, 3, 16⟩ : Datum).toTag .keine = .ja ∧
    abfertigungVerfallen ⟨2024, 3, 13⟩ none (⟨2027, 3, 16⟩ : Datum).toTag = .offen ∧
    abfertigungVerfallen ⟨2024, 3, 13⟩ none (⟨2027, 6, 1⟩ : Datum).toTag (.geklagt (⟨2027, 3, 15⟩ : Datum).toTag) = .nein ∧
    abfertigungVerfallen ⟨2024, 3, 13⟩ none (⟨2027, 6, 1⟩ : Datum).toTag (.geklagt (⟨2027, 3, 16⟩ : Datum).toTag) = .ja ∧
    abfertigungVerfallen ⟨2024, 3, 13⟩ (some (⟨2027, 3, 13⟩ : Datum).toTag) (⟨2027, 6, 1⟩ : Datum).toTag .keine = .nein ∧
    abfertigungVerfallen ⟨2024, 3, 13⟩ (some (⟨2027, 3, 15⟩ : Datum).toTag) (⟨2027, 6, 1⟩ : Datum).toTag .keine = .offen ∧
    abfertigungVerfallen ⟨2024, 3, 13⟩ (some (⟨2027, 3, 16⟩ : Datum).toTag) (⟨2027, 6, 1⟩ : Datum).toTag .keine = .ja := by
  decide +kernel

/-- **Vierjahresfrist:** Beendigung am 13. März 2024, die gerichtliche Geltendmachung ist bis Montag, 13. März 2028 rechtzeitig, am 14. März
    nicht. -/
theorem vierjahresfrist_grenze :
    bestreitungRechtzeitig ⟨2024, 3, 13⟩ true (⟨2028, 3, 13⟩ : Datum).toTag = .ja ∧
    bestreitungRechtzeitig ⟨2024, 3, 13⟩ true (⟨2028, 3, 14⟩ : Datum).toTag = .nein := by
  decide +kernel

/-- **Vor 2000:** Beendigung oder Fälligkeit am 31. Dezember 1999 ist `offen`; am 1. Jänner 2000 wird gerechnet (Ende 1. Jänner 2003 ist ein
    Feiertag, die Frist läuft bis 2. Jänner). -/
theorem fristen_vor_2000 :
    bestreitungRechtzeitig ⟨1999, 12, 31⟩ false (⟨2003, 1, 2⟩ : Datum).toTag = .offen ∧
    abfertigungVerfallen ⟨1999, 12, 31⟩ none (⟨2010, 1, 1⟩ : Datum).toTag .keine = .offen ∧
    bestreitungRechtzeitig ⟨2000, 1, 1⟩ false (⟨2003, 1, 2⟩ : Datum).toTag = .ja ∧
    abfertigungVerfallen ⟨2000, 1, 1⟩ none (⟨2003, 1, 3⟩ : Datum).toTag .keine = .ja := by
  decide +kernel

/-- **Karfreitag:** Fälligkeit am 26. März 2024, drei Jahre später ist der Karfreitag, 26. März 2027. Am Dienstag nach Ostern, 30. März, sind
    Rechtzeitigkeit und Verfall `offen`; am 31. März ist die Bestreitung zu spät und der Anspruch verfallen. -/
theorem fristen_karfreitag :
    bestreitungRechtzeitig ⟨2024, 3, 26⟩ false (⟨2027, 3, 30⟩ : Datum).toTag = .offen ∧
    bestreitungRechtzeitig ⟨2024, 3, 26⟩ false (⟨2027, 3, 31⟩ : Datum).toTag = .nein ∧
    abfertigungVerfallen ⟨2024, 3, 26⟩ none (⟨2027, 3, 30⟩ : Datum).toTag .keine = .offen ∧
    abfertigungVerfallen ⟨2024, 3, 26⟩ none (⟨2027, 3, 31⟩ : Datum).toTag .keine = .ja := by
  decide +kernel

/-! ## Gesamtprüfung -/

/-- Warum kein Anspruch besteht. -/
inductive Mangel where
  /-- Kein Anlass nach § 13a Abs 1. -/
  | keinAnlass
  /-- Wartezeit nach § 13b nicht erfüllt. -/
  | wartezeitFehlt
  /-- Die Beendigungsart schließt die Zeiten aus (§ 13c Abs 4). -/
  | beendigungsart
  deriving DecidableEq, Repr

/-- Ergebnis der Prüfung. -/
inductive Ergebnis where
  /-- Anspruch auf die angegebene Zahl der Monatsentgelte (§ 13d Abs 1) aus den angegebenen Anlässen. -/
  | anspruch (monate : Nat) (gruende : List Anlass)
  /-- Kein Anspruch aus dem angegebenen Grund. -/
  | keinAnspruch (grund : Mangel)
  deriving DecidableEq, Repr

/-- § 13a Abs 1 bis § 13d Abs 1: Die Prüfung der Abfertigung des letzten Arbeitsverhältnisses: Anlass, Wartezeit, Beendigungsart, dann Zahl der Monatsentgelte aus den anrechenbaren Wochen `wochen`. -/
def pruefe (l : Lage) (w : Wartelage) (b : Beendigungsfall) (wochen : Nat) : Ergebnis :=
  if (anlaesse l).isEmpty then .keinAnspruch .keinAnlass
  else if wartezeit w = .nichtErfuellt then .keinAnspruch .wartezeitFehlt
  else if !beruecksichtigt b (anlaesse l) then .keinAnspruch .beendigungsart
  else .anspruch (monatsentgelte wochen) (anlaesse l)

/-- Befund (§ 13a Abs 1): Ohne Anlass kein Anspruch. (Definitionssatz, ausgewiesen: wertet die Definition aus, die Aussage steckt im Wortlaut und in der Definition.) -/
theorem ohne_anlass_kein_anspruch (l : Lage) (w : Wartelage) (b : Beendigungsfall) (n : Nat) (h : anlaesse l = []) :
    pruefe l w b n = .keinAnspruch .keinAnlass := by
  simp [pruefe, h]

/-- Befund (§ 13a, § 13b, § 13c): Ein Anspruch besteht nur mit Anlass, erfüllter Wartezeit und unschädlicher Beendigungsart. -/
theorem anspruch_voraussetzungen (l : Lage) (w : Wartelage) (b : Beendigungsfall) (n m : Nat) (gs : List Anlass)
    (h : pruefe l w b n = .anspruch m gs) :
    gs = anlaesse l ∧ anlaesse l ≠ [] ∧ wartezeit w ≠ .nichtErfuellt ∧ beruecksichtigt b (anlaesse l) = true := by
  unfold pruefe at h
  split at h
  · cases h
  · split at h
    · cases h
    · split at h
      · cases h
      · rename_i h1 h2 h3
        cases h
        refine ⟨rfl, ?_, h2, ?_⟩
        · intro hl
          apply h1
          simp [hl]
        · simpa using h3

/-- Beispiele (§§ 13a bis 13d): Mann mit 65 nach 800 Wochen, Kündigung durch den Arbeitgeber: 6 Monatsentgelte aus Z 1; derselbe mit Kündigung durch ihn selbst: ebenfalls (Abs 5 Satz 1); Mann mit 64: kein Anlass; Wartezeit fehlt; Einvernehmen schadet; Frau mit 60 nach 156 Wochen: 2 Monatsentgelte. -/
theorem beispiele_pruefung :
    pruefe { lageOhneAnlass with alterJahre := 65 } ⟨800, 800, 0, true, none⟩ ⟨.andere, false, false⟩ 800 = .anspruch 6 [.alter] ∧
    pruefe { lageOhneAnlass with alterJahre := 65 } ⟨800, 800, 0, true, none⟩ ⟨.kuendigungArbeitnehmer, false, false⟩ 800 = .anspruch 6 [.alter] ∧
    pruefe lageOhneAnlass ⟨800, 800, 0, true, none⟩ ⟨.andere, false, false⟩ 800 = .keinAnspruch .keinAnlass ∧
    pruefe { lageOhneAnlass with alterJahre := 65 } ⟨80, 80, 0, true, none⟩ ⟨.andere, false, false⟩ 80 = .keinAnspruch .wartezeitFehlt ∧
    pruefe { lageOhneAnlass with alterJahre := 65 } ⟨800, 800, 0, true, none⟩ ⟨.einvernehmen, false, false⟩ 800 = .keinAnspruch .beendigungsart ∧
    pruefe { lageOhneAnlass with geschlecht := .frau, alterJahre := 60 } ⟨156, 156, 0, true, none⟩ ⟨.andere, false, false⟩ 156 = .anspruch 2 [.alter] := by
  decide

end AustrianLawLean.BUAG.Abfertigung
