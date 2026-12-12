import AustrianLawLean.GlBG.Rechtsfolgen
import AustrianLawLean.AVG.Fristen

/-!
# Fristen zur Geltendmachung der Ansprüche (§ 15 und § 29 GlBG)

Fassung: RIS, geltende Fassung am 11. Dezember 2026, CC BY 4.0. Gleichbehandlungsgesetz (GlBG, Gesetzesnummer 20003395): § 15 (`NOR40151377`, in Kraft seit 1. 8. 2013), § 29 (`NOR40100145`, seit 1. 8. 2008). Eine künftige Fassung ist nicht kundgemacht.

Zitate:
* **§ 15 Abs 1 GlBG:** „Ansprüche nach § 12 Abs. 1 und 5 sind binnen sechs Monaten gerichtlich geltend zu machen. Die Frist zur Geltendmachung der Ansprüche nach § 12 Abs. 1 und 5 beginnt mit der Ablehnung der Bewerbung oder Beförderung. Ansprüche nach § 12 Abs. 11 wegen geschlechtsbezogener Belästigung sind binnen eines Jahres, Ansprüche nach § 12 Abs. 11 wegen sexueller Belästigung sind binnen drei Jahren gerichtlich geltend zu machen. Für Ansprüche nach § 12 Abs. 2, 3, 4, 6, 8, 9 und 10 gilt die dreijährige Verjährungsfrist gemäß § 1486 des Allgemeinen Bürgerlichen Gesetzbuches.“
* **§ 15 Abs 1a GlBG:** „Eine Kündigung, Entlassung oder Auflösung des Probearbeitsverhältnisses gemäß § 12 Abs. 7 ist binnen 14 Tagen ab ihrem Zugang bei Gericht anzufechten; eine Feststellungsklage nach § 12 Abs. 7 zweiter Satz ist binnen 14 Tagen ab Beendigung des Arbeitsverhältnisses durch Zeitablauf bei Gericht einzubringen. Ansprüche nach § 12 Abs. 7 letzter Satz sind binnen 6 Monaten ab Zugang der Kündigung, Entlassung oder Auflösung des Probearbeitsverhältnisses oder Beendigung des Arbeitsverhältnisses durch Zeitablauf gerichtlich geltend zu machen.“
* **§ 15 Abs 2 und 3 GlBG:** „(2) Die Einbringung eines Antrages auf Prüfung der Verletzung des Gleichbehandlungsgebotes oder ein amtswegiges Tätigwerden der Kommission zur Prüfung der Verletzung des Gleichbehandlungsgebotes bewirken die Hemmung der Fristen zur gerichtlichen Geltendmachung. (3) […] Nach der Zustellung steht dem/der Arbeitnehmer/in zur Erhebung der Klage zumindest noch eine Frist von drei Monaten offen. War die ursprüngliche Frist kürzer, so steht dem/der Arbeitnehmer/in nur diese offen.“
* **§ 15 Abs 4 GlBG:** „Ansprüche nach § 12, die neben einem in diesem Bundesgesetz erfassten Diskriminierungsgrund auch auf den Diskriminierungsgrund der Behinderung gestützt werden, können nur nach vorheriger Durchführung eines Schlichtungsverfahrens beim Bundesamt für Soziales und Behindertenwesen gerichtlich geltend gemacht werden.“
* **§ 29 Abs 1 GlBG (II. Teil):** „Ansprüche nach § 26 Abs. 1 und 5 sind binnen sechs Monaten gerichtlich geltend zu machen. Die Frist zur Geltendmachung der Ansprüche nach § 26 Abs. 1 und 5 beginnt mit der Ablehnung der Bewerbung oder Beförderung. Ansprüche nach § 26 Abs. 11 sind binnen eines Jahres gerichtlich geltend zu machen. Für Ansprüche nach § 26 Abs. 2, 3, 4, 6, 8, 9 und 10 gilt die dreijährige Verjährungsfrist gemäß § 1486 des Allgemeinen Bürgerlichen Gesetzbuches.“ (Abs 1a, 2, 3 und 4 entsprechen § 15; nur in Abs 2 kommt hinzu: „oder das Einlangen eines Verlangens eines Organs der Gleichbehandlungsanwaltschaft“.)
* **§ 902 Abs 1 und 2 ABGB** (`NOR12018626`): „Eine durch Vertrag oder Gesetz bestimmte Frist ist vorbehaltlich anderer Festsetzung so zu berechnen, daß bei einer nach Tagen bestimmten Frist der Tag nicht mitgezählt wird, in welchen das Ereignis fällt, von dem der Fristenlauf beginnt.“ und „Das Ende einer nach Wochen, Monaten oder Jahren bestimmten Frist fällt auf denjenigen Tag der letzten Woche oder des letzten Monats, welcher nach seiner Benennung oder Zahl dem Tage des Ereignisses entspricht, mit dem der Lauf der Frist beginnt, wenn aber dieser Tag in dem letzten Monat fehlt, auf den letzten Tag dieses Monats.“
* **§ 903 Satz 3 ABGB** (`NOR12018627`): „Fällt der für die Abgabe einer Erklärung oder für eine Leistung bestimmte letzte Tag auf einen Sonntag oder anerkannten Feiertag, so tritt an dessen Stelle, vorbehaltlich gegenteiliger Vereinbarung, der nächstfolgende Werktag.“
* **§ 126 Abs 2 ZPO** (`NOR40138482`): „Fällt das Ende einer Frist auf einen Samstag, Sonntag, Feiertag oder Karfreitag, so ist der nächste Tag, der nicht einer der vorgenannten Tage ist, als letzter Tag der Frist anzusehen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 11. 12. 2026: `ris.py judikatur "GlBG §15"` und `"GlBG §29"` (Justiz, alle gelesen). Wörtlich aus dem Rechtssatz:

* **OGH RS0128508** (ECLI:AT:OGH0002:2013:RS0128508, 8ObA76/12b; 1Ob218/14m): „Den allgemeinen schadenersatzrechtlichen Vorschriften des bürgerlichen Rechts wird durch die Bestimmungen des Gleichbehandlungsgesetzes derogiert. Dies gilt auch für die Klagefristen nach §§ 15 und 29 GlBG, die die allgemeinen Verjährungsvorschriften des ABGB verdrängen.“ Das Modell rechnet daher nur mit den Fristen des GlBG.
* **OGH RS0034343** (ECLI:AT:OGH0002:1982:RS0034343, 4Ob557/81 u. a., zuletzt 9ObA42/26f; zu § 15 Abs 1 GlBG): „Die Verjährung beginnt grundsätzlich mit dem Zeitpunkt zu laufen, in welchem das Recht "zuerst hätte ausgeübt werden können", seiner Geltendmachung also kein rechtliches Hindernis - zB mangelnde Fälligkeit - mehr entgegensteht […].“ Das gilt für die dreijährige Verjährung; der Beginn ist dort im Gesetz nicht geregelt (`fristbeginnGeregelt`). Dass die Regel auch für den Beginn der Belästigungsfristen (ein und drei Jahre) gilt, ist eine Übertragung des Modells (der Rechtssatz betrifft die Verjährung, kein Rechtssatz zu diesen Klagefristen wurde gelesen).
* **OGH RS0120846** (ECLI:AT:OGH0002:2006:RS0120846, 9ObA81/05k): Die 14-Tage-Frist der Anfechtung ist eine prozessuale Frist mit Wiedereinsetzung. Das steht in `GlBG.Beendigung`, nicht hier.

Keine Entscheidung zum GlBG nennt die Verschiebung des Fristendes bei Samstag, Sonntag oder Feiertag für diese Fristen. Zur Verschiebung nach § 903 ABGB gibt es aber eine Rechtsprechung des OGH, die die Frage der Wahl mitbestimmt (abgefragt am 11. 12. 2026: `ris.py judikatur "ABGB §903"`, `"ZPO §126"`, Justiz, Rechtssätze gelesen):

* **Fristenablauf-Hemmungsgesetz, BGBl. Nr. 37/1961 idF BGBl. Nr. 189/1963, § 1 Abs 1** (**nicht mehr in Kraft: aufgehoben mit Ablauf des 31. Dezember 2011 (BGBl. I Nr. 100/2011 Art 8 Abs 1 Z 2 und Abs 2 Z 2)**; steht nicht in den konsolidierten Gesetzen, nur in den älteren Rechtssätzen zitiert; Wortlaut aus dem Bundesgesetzblatt): „Soweit auf Grund bundesgesetzlicher Vorschriften der Ablauf einer Frist durch einen Sonntag oder einen gesetzlichen Feiertag gehemmt wird, tritt diese Hemmung auch dann ein, wenn das Ende der Frist auf einen Samstag oder den Karfreitag fällt.“
* **OGH RS0058980** (8Ob59/73): „Die Bestimmung des § 1 des Bundesgesetzes BGBl 1961/37 idF BGBl 1963/189 hat auch für materiellrechtliche Fristen Geltung.“
* **OGH RS0017537** (4Ob546/92; 1Ob37/93; 9ObA44/08y; 9ObA149/15z): § 903 Satz 3 ABGB (in Verbindung mit dem Fristenablauf-Hemmungsgesetz) bezieht sich auf Erklärungsfristen und Erklärungstermine.
* **OGH RS0017550** (1Ob37/93 u. a.): „Die Bestimmung des § 903 letzter Satz ABGB ist ausdehnend auch auf Verjährungsfristen anzuwenden (abweichend von 3 Ob 348/58)“.
* **OGH RS0017546** (3Ob348/58 bis 4Ob546/92): „§ 903 Satz 3 ABGB gilt nur für rechtsgeschäftliche Fristen oder Termine, nicht aber für Verjährungsfristen und Klagsausschlußfristen.“ Das widerspricht RS0017550; der Widerspruch ist im RIS nicht aufgelöst (siehe Spannungen).
* **OGH RS0038007** (1Ob37/93): Das Übersehen von § 903 Satz 3 ABGB in Verbindung mit dem Fristenablauf-Hemmungsgesetz bei der Prüfung der Verjährung ist unvertretbar.

Zu § 126 ZPO gibt es Rechtsprechung zu Verfahrensfristen; eine Entscheidung, die § 126 ZPO auf eine materiellrechtliche Klagefrist wie die des GlBG anwendet, wurde nicht gefunden. Die Wahl zwischen § 903 ABGB und § 126 ZPO ist im Modell ein Parameter (`Verschiebung`), nicht entschieden.

## Spannungen

### Verschiebt sich das Ende einer Klagefrist des GlBG nach § 903 ABGB (mit Samstag und Karfreitag), nach § 126 ZPO oder gar nicht?
**Art:** Gerichte

**Wortlaut:** § 903 Satz 3 ABGB: „Fällt der für die Abgabe einer Erklärung oder für eine Leistung bestimmte letzte Tag auf einen Sonntag oder anerkannten Feiertag, so tritt an dessen Stelle, vorbehaltlich gegenteiliger Vereinbarung, der nächstfolgende Werktag.“ (`NOR12018627`); § 15 und § 29 GlBG nennen keine Verschiebung.

**Rechtsprechung:** OGH RS0017546 („§ 903 Satz 3 ABGB gilt nur für rechtsgeschäftliche Fristen oder Termine, nicht aber für Verjährungsfristen und Klagsausschlußfristen.“) gegen RS0017550 („Die Bestimmung des § 903 letzter Satz ABGB ist ausdehnend auch auf Verjährungsfristen anzuwenden (abweichend von 3 Ob 348/58)“); dazu RS0058980 (das Fristenablauf-Hemmungsgesetz, heute aufgehoben, galt auch für materiellrechtliche Fristen). Ob die Klagefristen des GlBG (sechs Monate, ein Jahr, 14 Tage) Verjährungs- oder Ausschlussfristen sind und welche Linie auf sie passt, hat der OGH nach den gelesenen Rechtssätzen nicht entschieden.

**Modell:** Ein Parameter `Verschiebung`: `abgb903` rechnet nur nach dem Wortlaut des § 903 (Sonntag und anerkannter Feiertag; der Samstag ist Werktag), `zpo126` nach § 126 Abs 2 ZPO (auch Samstag, Karfreitag). Das Fristenablauf-Hemmungsgesetz (Samstag und Karfreitag als Hemmungstage) ist seit 1. 1. 2012 aufgehoben und kein Teil der Rechnung; ob stattdessen Art 5 des Europäischen Übereinkommens über die Berechnung von Fristen (BGBl. Nr. 254/1983; Samstag, Sonntag, gesetzlicher oder notifizierter Feiertag, Österreich hat den Karfreitag notifiziert) auf die Klagefristen des GlBG anzuwenden ist, ist hier **nicht** entschieden und nicht modelliert; diese dritte Rechnung liefe, wenn sie gilt, auf dasselbe Fristende wie `zpo126` hinaus (außer am 24. Dezember). Dass `samstag_unterschied` einen Unterschied zeigt, gilt daher nur für die Lesart „§ 903 ABGB nach seinem Wortlaut“.

## Befunde

* **Die Fristen sind je Anspruch verschieden (`Fristart.frist`):** sechs Monate für Einstellung und Beförderung (Abs 1 und 5), ein Jahr für geschlechtsbezogene Belästigung, drei Jahre für sexuelle Belästigung, drei Jahre für Entgelt, Sozialleistungen, Aus- und Weiterbildung, Arbeitsbedingungen und die sonstige Arbeitswelt, 14 Tage und sechs Monate für die Beendigung (aus `GlBG.Beendigung`).
* **Der II. Teil kennt nur ein Jahr für Belästigung (`belaestigung_teil_zwei_ein_jahr`):** Eine sexuelle Belästigung im Sinn des § 6 gibt es nur im I. Teil; § 29 Abs 1 nennt nur „binnen eines Jahres“.
* **Der Fristbeginn ist nur für Einstellung und Beförderung und die Beendigung bestimmt (`fristbeginnGeregelt`):** Für Belästigung und die dreijährige Verjährung nennt das Gesetz keinen Beginn; das Modell nimmt den Ereignistag als Parameter (kein Stand der Rechtsprechung zu § 15 GlBG für diese Beginne gelesen, nur die allgemeine Regel RS0034343).
* **Das Fristende (`ende`) rechnet nach § 902 ABGB:** Tage ohne den Ereignistag, Monate und Jahre auf den gleichnamigen Tag, fehlt er, auf den letzten Tag des Monats (`AVG.Fristen`-Arithmetik, geteilt über `Grundlagen.Datum`). Beidseitig geprüft: Der letzte Tag ist rechtzeitig, der Tag danach nicht (`grenzen_ablehnung`, `grenzen_kuendigung`).
* **Offen ist, ob § 903 ABGB oder § 126 ZPO die Frist verlängert, oder ob sie sich gar nicht verschiebt (`Verschiebung`):** Nach dem bloßen Wortlaut des § 903 verschiebt der Samstag nicht, nach § 126 ZPO schon (`samstag_unterschied`). Das Fristenablauf-Hemmungsgesetz (BGBl. Nr. 37/1961), das Samstag und Karfreitag zu Hemmungstagen machte, ist seit 1. 1. 2012 aufgehoben; ob § 903 auf Klagefristen anwendbar ist, entscheiden die einander widersprechenden Rechtssätze RS0017546 und RS0017550 nicht (siehe Spannungen), und ob Art 5 des Fristenübereinkommens (BGBl. Nr. 254/1983) sie verschiebt, ist ebenfalls nicht entschieden. Karfreitag und der 24. Dezember sind im Kalender des Aufrufers gekennzeichnet (der 24. Dezember zählt nach § 126 ZPO nicht). Das Modell verlangt vom Aufrufer die Wahl; die dritte Rechnung (Art 5 des Fristenübereinkommens) bildet es nicht ab.
* **Hemmung (`endeMitHemmung`):** Nach Abs 2 hemmt der Antrag bei der Kommission die Frist, nach Abs 3 endet die Hemmung mit der Zustellung, danach steht mindestens eine Frist von drei Monaten offen (`Beendigung.mindestRestfrist`). Das Modell nimmt als **Lesart** an: Das Fristende rückt um die Dauer der Hemmung (Antrag bis Zustellung) hinaus; die längere von Restfrist und Mindestfrist gilt. Der Wortlaut sagt nur „Hemmung“ und die Mindestfrist; die Rechnung ist eine Lesart (nicht aus einer Entscheidung belegt).
* **Schlichtung bei Behinderung (`klagbar`):** Wird der Anspruch auch auf Behinderung gestützt, ist die Klage erst nach dem Schlichtungsverfahren beim Sozialministeriumservice (BSB) zulässig (Abs 4); wer die Behinderung nicht mitstützt, ist frei; unentschieden bleibt `offen`.

**Annahmen:** Die Klage wird am Tag des Einlangens bei Gericht gerechnet (Postlaufregel nicht modelliert; weder § 89 GOG noch eine Entscheidung dazu gelesen). Jahre sind zwölf Monate. Die Verjährungsfrist des § 1486 ABGB steht im Gesetz mit drei Jahren (der Wortlaut des § 1486 ABGB wurde nicht gelesen; das Modell übernimmt nur die Zahl aus § 15 Abs 1).

## Nicht modelliert

* Die Zustellung des Ergebnisses im Einzelnen (Abs 3 Z 1 und 2), die Verfahren vor der Gleichbehandlungskommission, das Schlichtungsverfahren (§§ 7k, 7n, 7o BEinstG) im Einzelnen.
* Die Wiedereinsetzung (RS0120846, in `GlBG.Beendigung`), die Berechnung von Fristen nach Stunden, die Unterbrechung durch andere Verfahren.
* Die Verjährungseinrede (wer sie erheben muss) und der Verzicht.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.GlBG.Fristen

open Grundlagen.Wertung
open AVG.Fristen (Tag Kalender wtNr tagNr kalender2026)
open Belaestigung (Art)
open Beendigung (Frist)

/-- Welcher Anspruch eine Frist hat (§ 15 und § 29). -/
inductive Fristart where
  /-- § 12 Abs 1 und 5, § 26 Abs 1 und 5: Einstellung und beruflicher Aufstieg. -/
  | bewerbungOderBefoerderung
  /-- § 12 Abs 11, § 26 Abs 11: Belästigung. -/
  | belaestigung (art : Art)
  /-- § 12 Abs 2, 3, 4, 6, 8, 9 und 10, § 26 Abs 2, 3, 4, 6, 8, 9 und 10: Verjährungsfrist. -/
  | verjaehrung
  /-- § 12 Abs 7, § 26 Abs 7: Klage gegen die Beendigung (14 Tage). -/
  | beendigung (teil : Beendigung.Hauptstueck) (rechtsbehelf : Beendigung.Rechtsbehelf)
  /-- § 12 Abs 7 letzter Satz, § 26 Abs 7 letzter Satz: Schadenersatz bei Hinnahme der Beendigung (sechs Monate). -/
  | schadenersatzBeendigung
  deriving DecidableEq, Repr

/-- Die Frist des Anspruchs, wie sie im Gesetz steht. `none`: Das Gesetz nennt keine Frist (Beendigung ohne Anfechtungs- oder Feststellungsrechtsbehelf). -/
def Fristart.frist : Fristart → Option Frist
  | .bewerbungOderBefoerderung => some (.monate 6)
  | .belaestigung .sexuell => some (.monate 36)
  | .belaestigung .geschlechtsbezogen => some (.monate 12)
  | .belaestigung .andererGrund => some (.monate 12)
  | .verjaehrung => some (.monate 36)
  | .beendigung t r => Beendigung.fristNachHauptstueck t r
  | .schadenersatzBeendigung => some Beendigung.schadenersatzFrist

/-- Nennt das Gesetz den Beginn der Frist? Ja für Einstellung und Beförderung („mit der Ablehnung der Bewerbung oder Beförderung“) und für die Beendigung („ab ihrem Zugang“ bzw. „ab Beendigung“);
    nein für Belästigung und die dreijährige Verjährung. -/
def Fristart.fristbeginnGeregelt : Fristart → Bool
  | .bewerbungOderBefoerderung | .beendigung _ _ | .schadenersatzBeendigung => true
  | .belaestigung _ | .verjaehrung => false

/-- Die Frist in Tagen (zum Vergleichen; ein Monat gleich 30 Tage). -/
def Fristart.tage (a : Fristart) : Option Nat := a.frist.map Frist.inTagen

/-- Das rechnerische Ende ohne Verschiebung: Bei Tagen zählt der Ereignistag nicht mit (§ 902 Abs 1 ABGB); bei Monaten fällt das Ende auf den gleichnamigen Tag, fehlt er, auf den letzten Tag
    des Monats (§ 902 Abs 2 ABGB). -/
def rechnerischesEnde (f : Frist) (ereignis : Grundlagen.Datum) : Tag :=
  match f with
  | .tage n => ereignis.toTag + n
  | .monate n => (Grundlagen.Datum.plusMonate ereignis n).toTag

/-- Welche Verschiebung bei einem freien letzten Tag gilt: § 903 ABGB nach seinem Wortlaut (Sonntag oder anerkannter Feiertag; der Samstag nicht; das Fristenablauf-Hemmungsgesetz ist seit 2012 aufgehoben) oder
    § 126 ZPO (Samstag, Sonntag, Feiertag oder Karfreitag). Ob eine Frist des GlBG nach der einen, der anderen oder gar nicht verschoben wird, ist nicht entschieden (siehe Spannungen): Der Aufrufer wählt. -/
inductive Verschiebung where
  | abgb903
  | zpo126
  deriving DecidableEq, Repr

/-- Ist der Tag der 24. Dezember? Dieser Tag ist nach § 126 ZPO kein freier Tag (dort stehen nur Samstag, Sonntag, Feiertag und Karfreitag). -/
def istHeiligerAbend (t : Tag) : Bool :=
  let d := Grundlagen.Datum.ofTag t
  d.monat == 12 && d.tag == 24

/-- Ist der Tag nach der Regel frei? `abgb903`: Sonntag oder gesetzlicher Feiertag (der Samstag, Karfreitag und der 24. Dezember zählen nicht, wenn sie keine Feiertage sind: dafür ist die Liste
    `keineFeiertage` des Kalenders da). `zpo126`: Samstag, Sonntag, Feiertag oder Karfreitag, aber nicht der 24. Dezember. -/
def Verschiebung.frei (v : Verschiebung) (k : Kalender) (t : Tag) : Bool :=
  match v with
  | .abgb903 => !(AVG.Fristen.werktagMoSa k t)
  | .zpo126 => decide (5 ≤ wtNr t) || (k.freieTage.contains t && !istHeiligerAbend t)

/-- Das Ende nach der Verschiebung: der nächste Tag, der nicht frei ist (obere Grenze: 14 Tage). -/
def verschiebe (v : Verschiebung) (k : Kalender) : Nat → Tag → Tag
  | 0, t => t
  | n + 1, t => if v.frei k t then verschiebe v k n (t + 1) else t

/-- Das Ende der Frist `f` bei einem Ereignis am Tag `ereignis`, nach der Verschiebung `v`. -/
def ende (v : Verschiebung) (k : Kalender) (f : Frist) (ereignis : Grundlagen.Datum) : Tag :=
  verschiebe v k 14 (rechnerischesEnde f ereignis)

/-- Ist die Klage am Tag `klageTag` (Einlangen bei Gericht) rechtzeitig? -/
def rechtzeitig (v : Verschiebung) (k : Kalender) (f : Frist) (ereignis : Grundlagen.Datum) (klageTag : Tag) : Bool :=
  decide (klageTag ≤ ende v k f ereignis)

/-- Das Ende mit Hemmung (§ 15 Abs 2 und 3, § 29 Abs 2 und 3), **Lesart**: Wird der Antrag am Tag `antragTag` gestellt und das Ergebnis am Tag `zustellTag` zugestellt, so läuft die Frist ab der
    Zustellung mit dem Rest weiter, der am Tag des Antrags noch offen war; mindestens aber bleibt die Mindestfrist (drei Monate, bei kürzerer ursprünglicher Frist diese) ab der Zustellung. Kommt der
    Antrag nach dem Fristende, hemmt er nichts mehr. -/
def endeMitHemmung (v : Verschiebung) (k : Kalender) (f : Frist) (ereignis : Grundlagen.Datum) (antragTag zustellTag : Tag) : Tag :=
  let e := ende v k f ereignis
  if e < antragTag then e
  else
    let fortsetzung := zustellTag + (e - antragTag)
    let mindest := rechnerischesEnde (Beendigung.mindestRestfrist f) (Grundlagen.Datum.ofTag zustellTag)
    verschiebe v k 14 (max fortsetzung mindest)

/-- § 15 Abs 4, § 29 Abs 4: Ist die Klage zulässig, wenn der Anspruch auch auf Behinderung gestützt wird? Nur nach dem Schlichtungsverfahren beim Sozialministeriumservice; ohne Behinderung unabhängig davon;
    unentschiedene Wertungen bleiben offen. -/
def klagbar (auchBehinderung schlichtungDurchgefuehrt : Wertung) : Wertung :=
  Wertung.oder (Wertung.nicht auchBehinderung) schlichtungDurchgefuehrt

/-! ## Sätze -/

/-- **Die Fristen je Anspruch:** sechs Monate, ein Jahr, drei Jahre, 14 Tage und sechs Monate (Beendigung). -/
theorem fristen_je_anspruch :
    Fristart.bewerbungOderBefoerderung.frist = some (.monate 6) ∧
    (Fristart.belaestigung .geschlechtsbezogen).frist = some (.monate 12) ∧ (Fristart.belaestigung .sexuell).frist = some (.monate 36) ∧
    (Fristart.belaestigung .andererGrund).frist = some (.monate 12) ∧ Fristart.verjaehrung.frist = some (.monate 36) ∧
    (Fristart.beendigung .geschlecht .anfechtung).frist = some (.tage 14) ∧
    (Fristart.beendigung .andereGruende .feststellungUnbefristetesArbeitsverhaeltnis).frist = some (.tage 14) ∧
    (Fristart.beendigung .geschlecht .nichtGeregelt).frist = none ∧
    Fristart.schadenersatzBeendigung.frist = some (.monate 6) := by
  decide

/-- Im II. Teil gibt es für Belästigung nur ein Jahr (§ 29 Abs 1: „binnen eines Jahres“); drei Jahre nur bei sexueller Belästigung, die es nur im I. Teil gibt. -/
theorem belaestigung_teil_zwei_ein_jahr (a : Art) (h : a.teil = .andereGruende) :
    (Fristart.belaestigung a).frist = some (.monate 12) := by
  cases a <;> simp_all [Belaestigung.Art.teil, Fristart.frist]

/-- Die Beendigungsfristen stimmen mit `GlBG.Beendigung` überein: bei jedem Hauptstück 14 Tage für die Anfechtung. -/
theorem beendigung_wie_modul (t : Beendigung.Hauptstueck) :
    (Fristart.beendigung t .anfechtung).frist = Beendigung.fristNachHauptstueck t .anfechtung := rfl

/-- Der Fristbeginn ist nur für Einstellung und Beförderung und für die Beendigung geregelt. -/
theorem beginn_geregelt :
    Fristart.bewerbungOderBefoerderung.fristbeginnGeregelt = true ∧ (Fristart.belaestigung .sexuell).fristbeginnGeregelt = false ∧
    Fristart.verjaehrung.fristbeginnGeregelt = false ∧ Fristart.schadenersatzBeendigung.fristbeginnGeregelt = true := by
  decide

/-- Die kürzeste Frist ist die der Anfechtung (14 Tage), die längste die dreijährige Verjährung (zum Vergleich in Tagen). -/
theorem laengere_fristen :
    (Fristart.beendigung .geschlecht .anfechtung).tage = some 14 ∧ Fristart.bewerbungOderBefoerderung.tage = some 180 ∧
    Fristart.verjaehrung.tage = some 1080 := by
  decide

/-- Die Verschiebung rückt das Ende nie vor. -/
theorem verschiebe_nie_frueher (v : Verschiebung) (k : Kalender) : ∀ (n t : Nat), t ≤ verschiebe v k n t := by
  intro n
  induction n with
  | zero => intro t; exact Nat.le_refl t
  | succ n ih =>
    intro t
    unfold verschiebe
    split
    · exact Nat.le_trans (Nat.le_succ t) (ih (t + 1))
    · exact Nat.le_refl t

/-- Das Ende liegt nie vor dem rechnerischen Ende. -/
theorem ende_nicht_vor_rechnerischem (v : Verschiebung) (k : Kalender) (f : Frist) (e : Grundlagen.Datum) :
    rechnerischesEnde f e ≤ ende v k f e := verschiebe_nie_frueher v k 14 _

/-- **Beidseitige Grenze bei sechs Monaten (Einstellung):** Wird die Bewerbung am Montag, dem 15. März 2027, abgelehnt, endet die Frist mit Ablauf des 15. September 2027 (Mittwoch): Der Tag
    selbst ist rechtzeitig, der Tag danach nicht. -/
theorem grenzen_ablehnung :
    rechtzeitig .abgb903 kalender2026 (.monate 6) ⟨2027, 3, 15⟩ (tagNr 2027 9 15) = true ∧
    rechtzeitig .abgb903 kalender2026 (.monate 6) ⟨2027, 3, 15⟩ (tagNr 2027 9 16) = false ∧
    rechtzeitig .zpo126 kalender2026 (.monate 6) ⟨2027, 3, 15⟩ (tagNr 2027 9 15) = true ∧
    rechtzeitig .zpo126 kalender2026 (.monate 6) ⟨2027, 3, 15⟩ (tagNr 2027 9 16) = false := by
  decide

/-- **Beidseitige Grenze bei 14 Tagen (Anfechtung):** Wird die Kündigung am Donnerstag, dem 3. Dezember 2026, zugestellt, endet die Frist mit Ablauf des 17. Dezember 2026 (Donnerstag); der 18. Dezember
    ist zu spät. -/
theorem grenzen_kuendigung :
    rechtzeitig .abgb903 kalender2026 (.tage 14) ⟨2026, 12, 3⟩ (tagNr 2026 12 17) = true ∧
    rechtzeitig .abgb903 kalender2026 (.tage 14) ⟨2026, 12, 3⟩ (tagNr 2026 12 18) = false := by
  decide

/-- **Monatsende:** Die sechs Monate ab dem 31. August 2026 enden am 28. Februar 2027 (kein 31. Februar: letzter Tag des Monats, § 902 Abs 2 ABGB); der 28. Februar 2027 ist ein Sonntag, daher
    nach beiden Regeln am Montag, dem 1. März 2027. -/
theorem monatsende_februar :
    ende .abgb903 kalender2026 (.monate 6) ⟨2026, 8, 31⟩ = tagNr 2027 3 1 ∧
    ende .zpo126 kalender2026 (.monate 6) ⟨2026, 8, 31⟩ = tagNr 2027 3 1 := by
  decide

/-- **Der Samstag unterscheidet die Regeln:** Fällt das Ende einer 14-tägigen Frist auf Samstag, den 12. Dezember 2026 (Zugang am 28. November), gilt der Samstag nach § 903 ABGB als letzter Tag, nach
    § 126 ZPO der Montag, 14. Dezember 2026. Der Unterschied gilt nur für § 903 nach seinem Wortlaut: Nach Art 5 des Fristenübereinkommens (BGBl. Nr. 254/1983), falls es auf die Frist anzuwenden ist, wäre ebenfalls der Montag der letzte Tag (das früher dafür einschlägige Fristenablauf-Hemmungsgesetz ist seit 2012 aufgehoben).
    Welche Regel für Fristen des GlBG gilt, ist hier nicht entschieden. -/
theorem samstag_unterschied :
    ende .abgb903 kalender2026 (.tage 14) ⟨2026, 11, 28⟩ = tagNr 2026 12 12 ∧
    ende .zpo126 kalender2026 (.tage 14) ⟨2026, 11, 28⟩ = tagNr 2026 12 14 ∧
    wtNr (tagNr 2026 12 12) = 5 := by
  decide

/-- **Der 24. Dezember verlängert nach § 126 ZPO nicht:** Ein Fristende am Donnerstag, dem 24. Dezember 2026, bleibt dort (§ 126 ZPO nennt den 24. Dezember nicht; Zugang am 10. Dezember, 14 Tage). Im
    Kalender des Aufrufers ist der 24. Dezember zwar ein „freier Tag“, aber kein Feiertag. -/
theorem heiliger_abend :
    ende .zpo126 kalender2026 (.tage 14) ⟨2026, 12, 10⟩ = tagNr 2026 12 24 ∧
    ende .abgb903 kalender2026 (.tage 14) ⟨2026, 12, 10⟩ = tagNr 2026 12 24 := by
  decide

/-- **Die Hemmung verlängert nie:** Wird der Antrag vor dem Fristende gestellt und nach dem Antrag zugestellt, endet die Frist nie vor dem Ende ohne Hemmung. -/
theorem hemmung_verlaengert (v : Verschiebung) (k : Kalender) (f : Frist) (e : Grundlagen.Datum) (a z : Nat)
    (ha : a ≤ ende v k f e) (hz : a ≤ z) : ende v k f e ≤ endeMitHemmung v k f e a z := by
  unfold endeMitHemmung
  dsimp only
  obtain ⟨E, hE⟩ : ∃ E : Nat, E = ende v k f e := ⟨_, rfl⟩
  rw [← hE] at ha ⊢
  have h1 : ¬ (E < a) := Nat.not_lt.mpr ha
  simp only [h1, ite_false]
  refine Nat.le_trans ?_ (verschiebe_nie_frueher v k 14 _)
  refine Nat.le_trans ?_ (Nat.le_max_left _ _)
  omega

/-- **Hemmung, Beispiel:** Bewerbung am 1. März 2027 abgelehnt (Ende ohne Hemmung: 1. September 2027), Antrag bei der Kommission am 1. Juli 2027, Zustellung des Ergebnisses am 1. September 2027. Der Rest
    am Antragstag war 62 Tage; ab der Zustellung wären das 62 Tage (2. November 2027). Die Mindestfrist von drei Monaten (1. Dezember 2027, Mittwoch) ist länger und gilt. -/
theorem hemmung_beispiel :
    endeMitHemmung .abgb903 kalender2026 (.monate 6) ⟨2027, 3, 1⟩ (tagNr 2027 7 1) (tagNr 2027 9 1) = tagNr 2027 12 1 := by
  decide

/-- Ein Antrag nach dem Fristende hemmt nichts mehr. -/
theorem antrag_zu_spaet :
    endeMitHemmung .abgb903 kalender2026 (.monate 6) ⟨2027, 3, 1⟩ (tagNr 2027 9 20) (tagNr 2027 12 1) =
      ende .abgb903 kalender2026 (.monate 6) ⟨2027, 3, 1⟩ := by
  decide

/-- **Schlichtung bei Behinderung:** ohne Behinderung frei; mit Behinderung nur nach der Schlichtung; unentschieden bleibt offen. -/
theorem klagbar_ausgaenge :
    klagbar .nein .nein = .ja ∧ klagbar .nein .ja = .ja ∧ klagbar .ja .ja = .ja ∧ klagbar .ja .nein = .nein ∧
    klagbar .ja .offen = .offen ∧ klagbar .offen .nein = .offen ∧ klagbar .offen .ja = .ja ∧ klagbar .nein .offen = .ja := by
  decide

end AustrianLawLean.GlBG.Fristen
