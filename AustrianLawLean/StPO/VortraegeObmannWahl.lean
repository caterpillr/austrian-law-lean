import AustrianLawLean.StPO.SchlussvortraegeBeratung
import AustrianLawLean.StPO.SachlicheZustaendigkeit
import AustrianLawLean.StPO.Verfahrensstellen

/-!
# Geschworenengericht: Vorträge der Parteien, Schluss der Verhandlung, Wahl des Obmanns (§§ 318, 319, 320 StPO)

Fassung: RIS, geltende Fassung vom 21. Dezember 2026, CC BY 4.0, StPO (Gesetzesnummer `10002326`): § 318 (`NOR12030640`), § 319 (`NOR12030641`), § 320 (`NOR12036957`).

Das Modul rechnet, **in welcher Reihenfolge die Parteien nach der Verlesung der Fragen gehört werden** (§ 318 Abs 1, über die Reihenfolge des § 255), **was die Schlussvorträge behandeln müssen** (Abs 2), **wann und wie die Verhandlung geschlossen wird und der verhaftete Angeklagte abgeführt wird** (§ 319, über § 257 Satz 2), **wie die Geschworenen den Obmann wählen** (§ 320 Abs 1 Satz 1: einfache Stimmenmehrheit; die Lesart des Wortes ‚einfach‘ ist Eingabe), **dass sich der Schwurgerichtshof zurückzieht** (Satz 2) und **wer im Beratungszimmer anwesend sein darf** (Abs 2). Brücken: `StPO.SchlussvortraegeBeratung` (die Reihenfolge `sprichtVor` des § 255 und die Abführung `abfuehrungDesAngeklagten` des § 257 Satz 2) und `StPO.SachlicheZustaendigkeit` (die Zahl der Geschworenen der Gerichtsbesetzung).

* **§ 318 StPO:**
  * § 318 Abs 1: „Nach Verlesung der Fragen werden der Ankläger und der Privatbeteiligte, der Angeklagte und sein Verteidiger in der im § 255 bezeichneten Reihenfolge gehört.“
  * § 318 Abs 2: „In den Schlußvorträgen sind alle im Urteile zu entscheidenden Punkte zu behandeln.“
* **§ 319 StPO:**
  * § 319: „Hierauf erklärt der Vorsitzende die Verhandlung für geschlossen; der Angeklagte wird, wenn er verhaftet ist, einstweilen aus dem Sitzungssaal abgeführt.“
* **§ 320 StPO:**
  * § 320 Abs 1 Satz 1: „Die Geschworenen begeben sich hierauf in das für sie bestimmte Beratungszimmer und wählen einen Obmann aus ihrer Mitte mit einfacher Stimmenmehrheit.“
  * § 320 Abs 1 Satz 2: „Der Schwurgerichtshof zieht sich indessen in sein Beratungszimmer zurück.“
  * § 320 Abs 2: „Der Ersatzrichter und die Ersatzgeschworenen dürfen im Beratungszimmer nur anwesend sein, sofern sie vor Schluß der Verhandlung an die Stelle eines verhinderten Mitgliedes des Geschworenengerichtes getreten sind.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 21. Dezember 2026 (RIS, Justiz, mit Text, erste 10 Treffer): § 318: 2 Treffer, § 319: 0 Treffer (nur: unter der Norm ‚StPO §319‘ ist im RIS nichts verzeichnet; ob es Rechtsprechung gibt, die die Bestimmung anders zitiert, ist nicht geprüft), § 320: 3 Treffer; alle gelesen. Nicht abgefragt: VwGH und VfGH.
* **OGH RS0119221** (`ECLI:AT:OGH0002:2004:RS0119221`, 11Os47/04; 15Os27/16h; 13Os145/18z; 13Os126/21k; 13Os18/22d; 13Os1/23f; 14Os43/23i; 13Os100/23i; 15Os45/24t; 14Os21/25g; 14Os66/25z (14Os67/25x); 13Os51/26p; 12Os56/26s (12Os57/26p); 2026-09-15; zu § 318): »Der Schlussvortrag des Verteidigers bedarf keiner Erörterung im Urteil und kann nicht Gegenstand der Rüge aus § 281 Abs 1 Z 5 StPO sein. Der Inhalt des Schlussvortrags des Verteidigers ist weder Teil der Vernehmung des Angeklagten noch kommt ihm sonst Beweismittelcharakter zu.« Gerechnet in `erOerterungImUrteil`.
* **OGH RS0100990** (`ECLI:AT:OGH0002:1981:RS0100990`, 9Os188/80; 15Os49/24f; 2024-06-26; zu § 320): »Wenn nach Schluß der Verhandlung ein Geschworner ersetzt werden muß, ist die Verhandlung zu diesem Zweck wieder zu eröffnen. Das Unterbleiben einer solchen förmlichen Wiedereröffnung begründet jedoch keine Nichtigkeit.« Gerechnet in `wiedereroeffnungBeiErsetzung` und `nichtigkeitWegenUnterbliebenerWiedereroeffnung`.
* **OGH RS0100988** (`ECLI:AT:OGH0002:1991:RS0100988`, 14Os58/91; 1991-10-01; zu § 320): »Eine Verletzung des § 320 StPO ist - wie sich schon aus dem Vergleich der in § 345 Abs 1 Z 4 StPO erschöpfend aufgezählten gesetzlichen Vorschriften ergibt - nicht mit Nichtigkeit bedroht; ein bekämpfbares Zwischenerkenntnis (Z 5) hinwieder, durch welches Grundsätze des Verfahrens hintangesetzt worden wäre, ist nicht ergangen.« Gerechnet in `nichtigkeitWegenVerletzungVonParagraph320`.
* **OGH RS0100989** (`ECLI:AT:OGH0002:1986:RS0100989`, 13Os64/86; 1986-07-17; zu § 320): »Eine gegen § 320 Abs 2 StPO verstoßende bloße Anwesenheit von Ersatzgeschwornen im Beratungszimmer während der Beratung (nicht während der Abstimmung: §§ 329, 345 Abs 1 Z 4 StPO) bewirkt keine Nichtigkeit.« Gerechnet in `nichtigkeitWegenAnwesenheitDerErsatzleute`.

Gelesen und nicht übernommen:
* RS0098220 (OGH, `ECLI:AT:OGH0002:1924:RS0098220`, 4Os349/24; 1924-10-24; zu § 318): »Keine Begrenzung der Parteienvorträge nach §§ 255, 324 und 473 StPO.« Ein Stichwort aus einer Entscheidung von 1924 ohne Ausführung: Ob eine Begrenzung durch das Gesetz oder durch das Gericht gemeint ist, sagt der Rechtssatz nicht, und die Zählung der genannten §§ 324 und 473 ist nicht auf die geltende Fassung geprüft. Das Modell macht daraus keine Rechenregel (eine Funktion ‚Begrenzung ist unzulässig‘ würde mehr behaupten als der Rechtssatz).

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **‚einfacher Stimmenmehrheit‘ (§ 320 Abs 1 Satz 1):** Der Text sagt nicht, ob es auf mehr als die Hälfte der abgegebenen Stimmen (absolute Mehrheit) oder auf die meisten Stimmen (relative Mehrheit) ankommt; das Modell nimmt die Lesart als Eingabe (`Mehrheitsbegriff`).
* **‚in der im § 255 bezeichneten Reihenfolge‘ (§ 318 Abs 1):** § 255 nennt den Staatsanwalt und den Privatankläger zuerst, dann den Privatbeteiligten, dann den Angeklagten und seinen Verteidiger; der Subsidiarankläger kommt in § 255 und § 318 nicht vor (`sprichtVor` gibt für ihn ‚nicht geregelt‘).
* **‚Hierauf‘ (§ 319, § 320 Abs 1 Satz 1):** Die Pflichten folgen auf den Schluss der Verhandlung; das Modell rechnet sie nur nach einer Erklärung des Vorsitzenden, dass die Verhandlung geschlossen ist, sonst sagen die Sätze nichts (‚nicht geregelt‘).
* **‚sofern sie … an die Stelle eines verhinderten Mitgliedes … getreten sind‘ (§ 320 Abs 2):** ‚nur … sofern‘ ist eine notwendige Bedingung; ob die Ersatzleute danach im Beratungszimmer anwesend sein müssen, sagt der Text nicht.

## Befunde

* **Vorträge und Schluss (`vortraege_beispiele_318_319`):** Die Parteien werden nach Verlesung der Fragen in der Reihenfolge des § 255 gehört (RS0098220, ein Stichwort von 1924, ist nicht übernommen); die Verhandlung wird erst danach geschlossen; der verhaftete Angeklagte wird abgeführt.
* **Obmann und Beratungszimmer (`obmann_beispiele`):** Bei 8 Geschworenen gewinnt ein Kandidat mit 5 Stimmen nach beiden Lesarten, einer mit 4 gegen 3 nur nach der relativen; kein Verstoß gegen § 320 führt zur Nichtigkeit; die Anwesenheit der Ersatzleute nach dem Schluss der Verhandlung ist nur nach Eintritt für ein verhindertes Mitglied zulässig.

**Annahmen:** Alle Wertungen und Tatsachen sind Eingaben (Voreinstellung nur ‚offen‘). Die Zahl der Geschworenen ist die der Gerichtsbesetzung des Schwurgerichts (`StPO.SachlicheZustaendigkeit`) und begrenzt die Stimmen der Obmannwahl; unmögliche Stimmenzahlen geben ‚nicht geregelt‘.

## Mutationstest

Endstand (`tools/mutiere.py`, `-j 2`, 21. Dezember 2026, nach dem Fix): 38 Mutanten, 38 gültig, 38 getötet, 0 überlebt, 0 ungültig.

## Nicht modelliert

Keine Stelle dieses Moduls ist ausgenommen; alle Sätze sind einer Funktion zugeordnet.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 318, 319, 320 StPO, OGH RS0119221, RS0100990, RS0100988, RS0100989 | `vortraege_beispiele_318_319`, `obmann_beispiele`

namespace AustrianLawLean.StPO.VortraegeObmannWahl

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.StPO.VorbereitungHauptverhandlung (Rolle)
open AustrianLawLean.StPO.SchlussvortraegeBeratung (sprichtVor abfuehrungDesAngeklagten)
open AustrianLawLean.StPO.SachlicheZustaendigkeit (Gerichtsbesetzung)
open AustrianLawLean.StPO.Verfahrensstellen
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)

/-! ## § 318: Vorträge der Parteien -/

/-- § 318 Abs 1 (Brücke zu § 255, `StPO.SchlussvortraegeBeratung.sprichtVor`): Nach Verlesung der Fragen werden der Ankläger und der Privatbeteiligte, der Angeklagte und sein Verteidiger in der im § 255 bezeichneten Reihenfolge gehört: Sind die Fragen verlesen, richtet sich die Reihenfolge nach der Rechnung des § 255; vorher sagt der Satz nichts (`nichtGeregelt`).
    * @key p318/abs1 -/
def reihenfolgeDerVortraege (fragenVerlesen : Bool) (a b : Rolle) : Ausgang :=
  if fragenVerlesen then sprichtVor a b else .nichtGeregelt

/-- § 318 Abs 2: In den Schlussvorträgen sind alle im Urteil zu entscheidenden Punkte zu behandeln: Sind alle Punkte behandelt, ist die Vorschrift erfüllt (`besteht`), sonst nicht (`ausgeschlossen`); eine Rechtsfolge nennt der Text nicht.
    * @key p318/abs2 -/
def alleUrteilspunkteBehandelt (allePunkteBehandelt : Bool) : Ausgang :=
  if allePunkteBehandelt then .besteht else .ausgeschlossen

/-- Rechtsprechung (RS0119221) zu § 318: Der Schlussvortrag des Verteidigers bedarf keiner Erörterung im Urteil und kann nicht Gegenstand der Rüge aus § 281 Abs 1 Z 5 sein, weil sein Inhalt weder Teil der Vernehmung des Angeklagten ist noch sonst Beweismittelcharakter hat: Beim Schlussvortrag des Verteidigers ist die Erörterung im Urteil nicht erforderlich (`ausgeschlossen`); für anderes sagt der Rechtssatz nichts (`nichtGeregelt`).
    * Rechtsprechung zu § 318. -/
def erOerterungImUrteil (r : Rolle) : Ausgang :=
  if r = .verteidiger then .ausgeschlossen else .nichtGeregelt

/-! ## § 319: Schluss der Verhandlung -/

/-- § 319, erster Teil: Hierauf erklärt der Vorsitzende die Verhandlung für geschlossen: Nach den Vorträgen besteht die Erklärung (`besteht`); vorher sagt der Satz nichts (`nichtGeregelt`).
    * @key p319/t1 -/
def verhandlungFuerGeschlossenZuErklaeren (vortraegeGehoert : Bool) : Ausgang :=
  if vortraegeGehoert then .besteht else .nichtGeregelt

/-- § 319, zweiter Teil (Brücke zu § 257 Satz 2, `StPO.SchlussvortraegeBeratung.abfuehrungDesAngeklagten`): Der Angeklagte wird, wenn er verhaftet ist, einstweilen aus dem Sitzungssaal abgeführt: Nach der Erklärung des Schlusses der Verhandlung richtet sich die Abführung nach der Rechnung des § 257; vorher sagt der Satz nichts (`nichtGeregelt`).
    * @key p319/t1 -/
def abfuehrungNachSchluss (verhandlungFuerGeschlossenErklaert verhaftet : Bool) : Ausgang :=
  if verhandlungFuerGeschlossenErklaert then abfuehrungDesAngeklagten verhaftet else .nichtGeregelt

/-- Beispiele zu §§ 318 und 319, einschließlich der Brücken zu den §§ 255 und 257. -/
theorem vortraege_beispiele_318_319 :
    reihenfolgeDerVortraege true .staatsanwaltschaft .angeklagter = .besteht ∧
    reihenfolgeDerVortraege true .angeklagter .staatsanwaltschaft = .ausgeschlossen ∧
    reihenfolgeDerVortraege true .staatsanwaltschaft .privatbeteiligter = .besteht ∧
    reihenfolgeDerVortraege true .verteidiger .angeklagter = .nichtGeregelt ∧
    reihenfolgeDerVortraege true .subsidiaranklaeger .angeklagter = .nichtGeregelt ∧
    reihenfolgeDerVortraege false .staatsanwaltschaft .angeklagter = .nichtGeregelt ∧
    alleUrteilspunkteBehandelt true = .besteht ∧ alleUrteilspunkteBehandelt false = .ausgeschlossen ∧
    erOerterungImUrteil .verteidiger = .ausgeschlossen ∧ erOerterungImUrteil .staatsanwaltschaft = .nichtGeregelt ∧
    verhandlungFuerGeschlossenZuErklaeren true = .besteht ∧ verhandlungFuerGeschlossenZuErklaeren false = .nichtGeregelt ∧
    abfuehrungNachSchluss true true = .besteht ∧ abfuehrungNachSchluss true false = .nichtGeregelt ∧
    abfuehrungNachSchluss false true = .nichtGeregelt := by
  decide

/-! ## § 320: Obmann und Beratungszimmer -/

/-- Wie ‚einfache Stimmenmehrheit‘ gelesen wird: mehr als die Hälfte der abgegebenen Stimmen (absolut) oder mehr Stimmen als jeder andere Kandidat (relativ). -/
inductive Mehrheitsbegriff where
  | absolut
  | relativ
  deriving DecidableEq, Repr

/-- § 320 Abs 1 Satz 1, zweiter Teil: Die Geschworenen wählen einen Obmann aus ihrer Mitte mit einfacher Stimmenmehrheit. Eingaben: die Lesart, die Stimmen für den Kandidaten, die meisten Stimmen für einen anderen Kandidaten und die Zahl der abgegebenen Stimmen. Nach der absoluten Lesart ist gewählt, wer mehr als die Hälfte der abgegebenen Stimmen hat, nach der relativen, wer mehr Stimmen hat als jeder andere (`besteht`); sonst ist er nicht gewählt (`ausgeschlossen`). Die Zahl der Geschworenen ist die der Besetzung des Schwurgerichts (`StPO.SachlicheZustaendigkeit.Gerichtsbesetzung.laien`, acht) und begrenzt die Eingaben: Mehr abgegebene Stimmen als Geschworene oder mehr Stimmen für zwei Kandidaten zusammen als abgegeben sind keine mögliche Wahl; dazu sagt der Satz nichts (`nichtGeregelt`).
    * @key p320/abs1/satz1 -/
def obmannGewaehlt (l : Mehrheitsbegriff) (stimmenFuerKandidat hoechsteStimmenzahlEinesAnderen abgegebeneStimmen : Nat) : Ausgang :=
  if abgegebeneStimmen ≤ Gerichtsbesetzung.laien .schwurgericht && stimmenFuerKandidat + hoechsteStimmenzahlEinesAnderen ≤ abgegebeneStimmen then
    match l with
    | .absolut => if abgegebeneStimmen < 2 * stimmenFuerKandidat then .besteht else .ausgeschlossen
    | .relativ => if hoechsteStimmenzahlEinesAnderen < stimmenFuerKandidat then .besteht else .ausgeschlossen
  else .nichtGeregelt

/-- § 320 Abs 1 Satz 1, erster Teil: Die Geschworenen begeben sich hierauf in das für sie bestimmte Beratungszimmer: Nach dem Schluss der Verhandlung besteht die Pflicht (`besteht`); vorher sagt der Satz nichts (`nichtGeregelt`).
    * @key p320/abs1/satz1 -/
def begebenSichInBeratungszimmer (verhandlungFuerGeschlossenErklaert : Bool) : Ausgang :=
  if verhandlungFuerGeschlossenErklaert then .besteht else .nichtGeregelt

/-- § 320 Abs 1 Satz 2: Der Schwurgerichtshof zieht sich indessen in sein Beratungszimmer zurück: Während sich die Geschworenen begeben (nach dem Schluss der Verhandlung), besteht der Rückzug (`besteht`); vorher sagt der Satz nichts (`nichtGeregelt`).
    * @key p320/abs1/satz2 -/
def schwurgerichtshofZiehtSichZurueck (verhandlungFuerGeschlossenErklaert : Bool) : Ausgang :=
  if verhandlungFuerGeschlossenErklaert then .besteht else .nichtGeregelt

/-- § 320 Abs 2: Der Ersatzrichter und die Ersatzgeschworenen dürfen im Beratungszimmer nur anwesend sein, sofern sie vor Schluss der Verhandlung an die Stelle eines verhinderten Mitgliedes des Geschworenengerichts getreten sind (notwendige Bedingung, ‚nur‘): Sind sie nicht vor Schluss der Verhandlung an die Stelle eines verhinderten Mitglieds getreten, ist die Anwesenheit ausgeschlossen (`ausgeschlossen`); sind sie es, folgt daraus allein nichts (`nichtGeregelt`).
    * @key p320/abs2 -/
def anwesenheitImBeratungszimmer (vorSchlussDerVerhandlungAnDieStelleGetreten : Bool) : Ausgang :=
  if vorSchlussDerVerhandlungAnDieStelleGetreten then .nichtGeregelt else .ausgeschlossen

/-- Rechtsprechung (RS0100990) zu § 320: Wenn nach Schluss der Verhandlung ein Geschworener ersetzt werden muss, ist die Verhandlung zu diesem Zweck wieder zu eröffnen: Muss nach dem Schluss ein Geschworener ersetzt werden, ist die Wiedereröffnung geboten (`besteht`); sonst sagt der Rechtssatz nichts (`nichtGeregelt`).
    * Rechtsprechung zu § 320. -/
def wiedereroeffnungBeiErsetzung (geschworenerNachSchlussDerVerhandlungZuErsetzen : Bool) : Ausgang :=
  if geschworenerNachSchlussDerVerhandlungZuErsetzen then .besteht else .nichtGeregelt

/-- Rechtsprechung (RS0100990) zu § 320: Das Unterbleiben einer solchen förmlichen Wiedereröffnung begründet keine Nichtigkeit: Ist nach dem Schluss ein Geschworener ersetzt worden und unterblieb die förmliche Wiedereröffnung, ist die Nichtigkeit ausgeschlossen (`ausgeschlossen`); sonst sagt der Rechtssatz nichts (`nichtGeregelt`).
    * Rechtsprechung zu § 320. -/
def nichtigkeitWegenUnterbliebenerWiedereroeffnung (geschworenerNachSchlussErsetzt foermlicheWiedereroeffnungUnterblieben : Bool) : Ausgang :=
  if geschworenerNachSchlussErsetzt && foermlicheWiedereroeffnungUnterblieben then .ausgeschlossen else .nichtGeregelt

/-- Rechtsprechung (RS0100988) zu § 320: Eine Verletzung des § 320 ist nicht mit Nichtigkeit bedroht, wie sich aus dem Vergleich mit den in § 345 Abs 1 Z 4 erschöpfend aufgezählten gesetzlichen Vorschriften ergibt: Bei einer Verletzung ist die Nichtigkeit ausgeschlossen (`ausgeschlossen`); sonst sagt der Rechtssatz nichts (`nichtGeregelt`).
    * Rechtsprechung zu § 320. -/
def nichtigkeitWegenVerletzungVonParagraph320 (paragraph320Verletzt : Bool) : Ausgang :=
  if paragraph320Verletzt then .ausgeschlossen else .nichtGeregelt

/-- Rechtsprechung (RS0100989) zu § 320 Abs 2: Eine gegen § 320 Abs 2 verstoßende bloße Anwesenheit von Ersatzgeschworenen im Beratungszimmer während der Beratung bewirkt keine Nichtigkeit; ausgenommen ist die Anwesenheit während der Abstimmung (§§ 329, 345 Abs 1 Z 4): Bei Anwesenheit nur während der Beratung ist die Nichtigkeit ausgeschlossen (`ausgeschlossen`); bei Anwesenheit während der Abstimmung sagt der Rechtssatz nichts (`nichtGeregelt`; die Regel steht in § 329).
    * Rechtsprechung zu § 320. -/
def nichtigkeitWegenAnwesenheitDerErsatzleute (auchWaehrendDerAbstimmung : Bool) : Ausgang :=
  if auchWaehrendDerAbstimmung then .nichtGeregelt else .ausgeschlossen

/-- Beispiele zu § 320, mit der Zahl der Geschworenen des Schwurgerichts (8). Der Kandidat mit 4 von 8 Stimmen gegen 3 hat nur nach der relativen Lesart die Mehrheit; bei 4 gegen 4 hat er sie nach keiner. Unmögliche Eingaben (9 Stimmen für den Kandidaten bei 8 Geschworenen, 9 abgegebene Stimmen, 5 und 5 Stimmen bei 8 abgegebenen) geben ‚nicht geregelt‘. -/
theorem obmann_beispiele :
    Gerichtsbesetzung.laien .schwurgericht = 8 ∧
    obmannGewaehlt .absolut 5 3 Gerichtsbesetzung.schwurgericht.laien = .besteht ∧ obmannGewaehlt .relativ 5 3 8 = .besteht ∧
    obmannGewaehlt .absolut 4 3 Gerichtsbesetzung.schwurgericht.laien = .ausgeschlossen ∧ obmannGewaehlt .relativ 4 3 8 = .besteht ∧
    obmannGewaehlt .absolut 4 4 8 = .ausgeschlossen ∧ obmannGewaehlt .relativ 4 4 8 = .ausgeschlossen ∧
    obmannGewaehlt .absolut 9 0 8 = .nichtGeregelt ∧ obmannGewaehlt .relativ 9 0 9 = .nichtGeregelt ∧
    obmannGewaehlt .absolut 5 5 8 = .nichtGeregelt ∧ obmannGewaehlt .relativ 5 4 8 = .nichtGeregelt ∧
    obmannGewaehlt .relativ 5 3 9 = .nichtGeregelt ∧ obmannGewaehlt .absolut 8 0 8 = .besteht ∧ obmannGewaehlt .relativ 4 4 8 = .ausgeschlossen ∧
    begebenSichInBeratungszimmer true = .besteht ∧ begebenSichInBeratungszimmer false = .nichtGeregelt ∧
    schwurgerichtshofZiehtSichZurueck true = .besteht ∧ schwurgerichtshofZiehtSichZurueck false = .nichtGeregelt ∧
    anwesenheitImBeratungszimmer true = .nichtGeregelt ∧ anwesenheitImBeratungszimmer false = .ausgeschlossen ∧
    wiedereroeffnungBeiErsetzung true = .besteht ∧ wiedereroeffnungBeiErsetzung false = .nichtGeregelt ∧
    nichtigkeitWegenUnterbliebenerWiedereroeffnung true true = .ausgeschlossen ∧
    nichtigkeitWegenUnterbliebenerWiedereroeffnung true false = .nichtGeregelt ∧
    nichtigkeitWegenUnterbliebenerWiedereroeffnung false true = .nichtGeregelt ∧
    nichtigkeitWegenVerletzungVonParagraph320 true = .ausgeschlossen ∧ nichtigkeitWegenVerletzungVonParagraph320 false = .nichtGeregelt ∧
    nichtigkeitWegenAnwesenheitDerErsatzleute false = .ausgeschlossen ∧ nichtigkeitWegenAnwesenheitDerErsatzleute true = .nichtGeregelt := by
  decide

end AustrianLawLean.StPO.VortraegeObmannWahl
