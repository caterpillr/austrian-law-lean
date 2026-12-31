import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum

/-!
# Abtretung des Mietrechts und Eintritt nach dem Tod (§§ 12, 14 MRG)

Fassung: RIS, geltende Fassung am 4. Dezember 2026 (Wortlaut erneut geprüft am 11. Dezember 2026). MRG § 12
(`NOR40080533`), § 14 (`NOR40080536`). Gesetzesnummer 10002531.

Zitate:
* **§ 12 Abs 1 MRG:** „Der Hauptmieter einer Wohnung, der die Wohnung verläßt, darf seine Hauptmietrechte
  an der Wohnung seinem Ehegatten oder Verwandten in gerader Linie einschließlich der Wahlkinder oder
  Geschwister abtreten, falls der Ehegatte oder die Verwandten in gerader Linie einschließlich der
  Wahlkinder mindestens die letzten zwei Jahre, die Geschwister mindestens die letzten fünf Jahre mit dem
  Hauptmieter im gemeinsamen Haushalt in der Wohnung gewohnt haben. Dem mehrjährigen Aufenthalt in der
  Wohnung ist es gleichzuhalten, wenn der Angehörige die Wohnung seinerzeit mit dem bisherigen Mieter
  gemeinsam bezogen hat, beim Ehegatten auch, wenn er seit der Verehelichung, und bei Kindern auch, wenn
  sie seit ihrer Geburt in der Wohnung gewohnt haben, mag auch ihr Aufenthalt in der Wohnung noch nicht
  die vorgeschriebene Zeit gedauert haben.“
* **§ 12 Abs 3 MRG:** „Ist der Mietgegenstand eine Seniorenwohnung, wurde im Mietvertrag die
  Bereitstellung einer Grundversorgung des Hauptmieters mit sozialen Diensten der Altenhilfe vereinbart
  und hatte der Hauptmieter bei Abschluss des Mietvertrags das 60. Lebensjahr bereits vollendet, so steht
  ihm das Recht der Abtretung der Hauptmietrechte an Verwandte in absteigender Linie einschließlich der
  Wahlkinder nicht zu.“
* **§ 14 Abs 1 MRG:** „Durch den Tod des Vermieters oder des Mieters wird der Mietvertrag nicht
  aufgehoben.“
* **§ 14 Abs 2 Satz 1 MRG:** „Nach dem Tod des Hauptmieters einer Wohnung treten in den Mietvertrag mit
  Ausschluß anderer zur Erbfolge berufenen Personen die im Abs. 3 genannten eintrittsberechtigten Personen
  ein, sofern sie nicht binnen 14 Tagen nach dem Tod des Hauptmieters dem Vermieter bekanntgeben, daß sie
  das Mietverhältnis nicht fortsetzen wollen.“
* **§ 14 Abs 3 MRG:** „Eintrittsberechtigt nach Abs. 2 sind der Ehegatte, der Lebensgefährte, Verwandte in
  gerader Linie einschließlich der Wahlkinder und die Geschwister des bisherigen Mieters, sofern diese
  Personen ein dringendes Wohnbedürfnis haben und schon bisher im gemeinsamen Haushalt mit dem Mieter in
  der Wohnung gewohnt haben. Lebensgefährte im Sinne dieser Bestimmung ist, wer mit dem bisherigen Mieter
  bis zu dessen Tod durch mindestens drei Jahre hindurch in der Wohnung in einer in wirtschaftlicher
  Hinsicht gleich einer Ehe eingerichteten Haushaltsgemeinschaft gelebt hat; einem dreijährigen
  Aufenthalt des Lebensgefährten in der Wohnung ist es gleichzuhalten, wenn er die Wohnung seinerzeit mit
  dem bisherigen Mieter gemeinsam bezogen hat. In dem in § 12 Abs. 3 genannten Fall sind Verwandte in
  absteigender Linie einschließlich der Wahlkinder nicht eintrittsberechtigt.“

## Rechtsprechung

Abgefragt: `ris.py judikatur "MRG §14"`, `"MRG §14 Abs3"` und `"MRG §12"` (Justiz). Zu § 12 Abs 1 und 3
(Abtretung an Angehörige) ergab sich kein einschlägiger Rechtssatz; die Treffer betreffen die
Unternehmensveräußerung (§ 12a).
* **OGH RS0069664** (`ECLI:AT:OGH0002:1991:RS0069664`): »Bei der Bestimmung des § 14 MRG handelt es sich
  um eine durch Gesetz angeordnete Sonderrechtsnachfolge für Mietverhältnisse an einer Wohnung, die die
  allgemeine Erbfolge ausschließt.«
* **OGH RS0107188** (`ECLI:AT:OGH0002:1997:RS0107188`, Satz 1): »Bei der Beurteilung der Eintrittsvoraussetzung des
  gemeinsamen Haushaltes iS § 14 Abs 3 MRG ist auf die faktischen Verhältnisse abzustellen.« (Parameter
  `gemeinsamerHaushalt`).
* **OGH RS0069534** (`ECLI:AT:OGH0002:1986:RS0069534`): »Gemeinsamer Haushalt besteht in auf Dauer
  berechnetem gemeinsamen Wohnen und Wirtschaften. Der eintretende nahe Angehörige muß seinen
  Lebensschwerpunkt in der Wohnung gehabt haben. Entsprechend der besonderen familiären Situation können
  aber auch zwei Haushalte selbständige Schwerpunkte der Wirtschaftsführung gebildet haben.«
* **OGH RS0069759** (`ECLI:AT:OGH0002:1987:RS0069759`): »Gemeinsames Wirtschaften als Merkmal des
  "gemeinsamen Haushaltes" setzt voraus, dass die Bedürfnisse des täglichen Lebens auf gemeinsame Rechnung
  befriedigt werden; bei großen Einkommensunterschieden oder Altersunterschieden schließt aber den Umstand,
  dass ein Teil die gesamten Kosten trägt und der andere nichts dazu beiträgt, die Annahme gemeinsamer
  Wirtschaftsführung nicht aus.«
* **OGH RS0069705** (`ECLI:AT:OGH0002:1987:RS0069705`, Satz 1–2): »Auch bei längerer Abwesenheit muss nicht
  auf die Beendigung des gemeinsamen Haushalts geschlossen werden. Ob die Abwesenheit vorübergehend oder
  auf Dauer ist, bestimmt sich nicht bloß nach ihrer Dauer; ausschlaggebend ist vielmehr die Willensrichtung
  der Betroffenen.« (Ebenfalls Teil von `gemeinsamerHaushalt`).
* **OGH RS0107852** (`ECLI:AT:OGH0002:1997:RS0107852`, Satz 1): »Mit dem Beweis des Vorliegens der
  Eintrittsvoraussetzungen gemäß § 14 Abs 3 MRG ist derjenige belastet, der eintrittsberechtigt zu sein
  behauptet, oder auch derjenige, der vorbringt, der vom Vermieter geltend gemachte Kündigungsgrund des
  § 30 Abs 2 Z 5 MRG sei wegen eines eintrittsberechtigten Dritten nicht verwirklicht.«

## Eingetragene Partner und Verzicht

* **§ 43 Abs 1 Z 10 EPG** (`NOR40233249`, Gesetzesnummer 20006586): Die für Ehegatten maßgebenden Bestimmungen der
  §§ 12, 14 und 46 MRG sind auf eingetragene Partner sinngemäß anzuwenden. Eingetragene Partner werden daher als
  `ehegatte` eingegeben.
* **§ 1116a ABGB** für Mietverträge außerhalb des MRG steht in `ABGB.BestandErneuerung`.
* **§ 20 Abs 1 Z 1 lit c WGG** (`NOR40244831`): Bei Heim-, Betreuungs-, Pflege-, Sanierungs- und Gastverträgen einer Bauvereinigung gelten die §§ 12 bis 14 nicht
  (`paragraf12bis14Gilt`). **3 Ob 241/14h** (18. 3. 2015, gelesen): Mitmietrechte wachsen dem Mitmieter nicht zu; wer schon Mieter ist, tritt nicht ein (`eintrittsfrage`).
* Rechtsprechung im Volltext gelesen: 1 Ob 578/91 (18. 9. 1991): Ein Krankenhausaufenthalt beendet den gemeinsamen
  Haushalt nicht, solange die Rückkehr nicht ausgeschlossen und kein anderer Wille bekundet ist (Lebensgefährtin;
  `gemeinsamerHaushalt` ist eine Tatsache mit diesem Inhalt).

## Befunde

* **Der Lebensgefährte tritt ein, bekommt aber das Mietrecht nicht abgetreten:** § 14 Abs 3 nennt ihn,
  § 12 Abs 1 nicht (`lebensgefaehrte_eintritt_nicht_abtretung`). Bei gleichen Tatsachen und bejahten
  Wertungen (drei Jahre Haushaltsgemeinschaft, Wirtschaftsgemeinschaft, dringendes Wohnbedürfnis) ist er
  eintrittsberechtigt, aber nicht abtretungsberechtigt (`beispiel_lebensgefaehrte`).
* **In der Seniorenwohnung gibt es für Kinder weder Abtretung noch Eintritt:** Ist die Wohnung eine
  Seniorenwohnung mit vereinbarter Grundversorgung und war der Hauptmieter bei Abschluss mindestens 60,
  sind Verwandte in absteigender Linie (Kinder, Enkel) weder eintrittsberechtigt noch
  abtretungsberechtigt (`seniorenwohnung_absteigende_ausgeschlossen`, auch bei offenem Wohnbedürfnis).
* **Eintritt braucht immer dringendes Wohnbedürfnis und bisherigen gemeinsamen Haushalt:** Wer eines von
  beiden nicht hat, tritt nicht ein, gleich wie nah die Verwandtschaft ist
  (`eintritt_braucht_wohnbeduerfnis_und_haushalt`); ist das dringende Wohnbedürfnis offen, steht ein
  Eintrittsrecht nie als `ja` fest (`offenes_wohnbeduerfnis_nie_eintritt`).
* **Die Zwei- und Fünfjahresfristen der Abtretung:** Kinder und Ehegatte zwei, Geschwister fünf Jahre;
  das Kind, das seit der Geburt in der Wohnung wohnt, braucht keine Mindestzeit (`beispiel_abtretung`).

## Wertungen (AP 177)

Die beiden Wertungsfelder in `Person` sind `Grundlagen.Wertung.Wertung` (`ja`, `nein`, `offen`) mit
Voreinstellung `offen`:
* `Person.dringendesWohnbeduerfnis` (§ 14 Abs 3 Satz 1 MRG: „ein dringendes Wohnbedürfnis haben“; früher
  `Bool := true`, jetzt ohne stille Bejahung).
* `Person.wirtschaftsgemeinschaft` (§ 14 Abs 3 Satz 2 MRG: „in einer in wirtschaftlicher Hinsicht gleich
  einer Ehe eingerichteten Haushaltsgemeinschaft“; früher `Bool := false`; nach Modellierungsauslegung eine
  Wertung über die wirtschaftliche Einrichtung der Gemeinschaft, vgl. zum gemeinsamen Wirtschaften als
  Merkmal des gemeinsamen Haushalts RS0069759).

`istLebensgefaehrte`, `eintrittsberechtigt` und `trittEin` haben den Ergebnistyp
`Grundlagen.Wertung.Wertung` und verknüpfen Tatsachen (`ofBool`) und Wertungen nach Kleene (`Wertung.und`).
Steht ein Ausschluss- oder Ablehnungsgrund bereits fest (nicht genannte Person `.sonstige`, fehlender
gemeinsamer Haushalt, Seniorenwohnung nach § 12 Abs 3 für absteigende Verwandte, fehlende Dreijahresfrist
ohne gemeinsames Beziehen beim Lebensgefährten, Verzicht binnen 14 Tagen nach § 14 Abs 2 Satz 1), liefern
die Funktionen auch bei offenen Wertungen zwingend `nein`; hängt das Ergebnis an einer noch offenen
Wertung, liefern sie `offen`, nie `ja` oder `nein` (`istLebensgefaehrte_mono`,
`istLebensgefaehrte_bestimmt_bleibt`, `eintrittsberechtigt_mono`, `eintrittsberechtigt_bestimmt_bleibt`,
`trittEin_mono`, `trittEin_bestimmt_bleibt`). `eintretende` trennt in `Eintretende` ausdrücklich
`feststehend` eintretende und noch `offen` bleibende Personen.

**Verbleibende `Bool`-Felder und ihre Voreinstellungsrichtung:**
* `Person.gemeinsamerHaushalt : Bool := true` (Tatsachenparameter zu § 12 Abs 1 und § 14 Abs 3 Satz 1 MRG;
  nach RS0107188 ist auf die faktischen Verhältnisse abzustellen, bei längerer Abwesenheit nach RS0069705
  auf die Willensrichtung und nach RS0069534 auf auf Dauer berechnetes gemeinsames Wohnen und Wirtschaften,
  wobei entsprechend der besonderen familiären Situation auch zwei Haushalte selbständige Schwerpunkte der
  Wirtschaftsführung gebildet haben können; in Grenzfällen hat die Beurteilung wertende Anteile, im Modell
  als Tatsachen-`Bool` belassen; Voreinstellung `true` = permissiv zugunsten von Abtretung und Eintritt).
* `Person.gemeinsamBezogen : Bool := false` (Tatsachenparameter zu § 12 Abs 1 Satz 2, § 14 Abs 3 Satz 2;
  Voreinstellung `false` = streng gegen die Person, kein gemeinsames Beziehen angenommen).
* `Person.seitVerehelichung : Bool := false` (Tatsachenparameter zu § 12 Abs 1 Satz 2; Voreinstellung
  `false` = streng gegen den Ehegatten).
* `Person.seitGeburt : Bool := false` (Tatsachenparameter zu § 12 Abs 1 Satz 2; Voreinstellung `false` =
  streng gegen das Kind).
* `Person.verzichtetBinnen14Tagen : Bool := false` (Tatsachen- und Verfahrensparameter zu § 14 Abs 2 Satz 1;
  Voreinstellung `false` = permissiv für den Eintritt, kein Verzicht binnen 14 Tagen angenommen).
* `Wohnung.seniorenwohnung : Bool := false`, `Wohnung.grundversorgungVereinbart : Bool := false`,
  `Wohnung.hauptmieterBeiAbschlussMindestens60 : Bool := false` (Tatsachenparameter zu § 12 Abs 3 und § 14
  Abs 3 Satz 3; Voreinstellung `false` = streng gegen den Ausschluss absteigender Verwandter. Bei
  `seniorenwohnung` kann die gesetzliche Begriffsbestimmung in § 12 Abs 3 Satz 2 „eigens … für ein
  altengerechtes Wohnen ausgestattet“ im Einzelfall Abgrenzungsfragen aufwerfen).

## Nicht modelliert

* Das Verhältnis zu Erbfolge und Verlassenschaft (Abs 2 „mit Ausschluß“), der Innenausgleich unter mehreren
  Haftenden, Ansprüche, die erst nach dem Tod entstehen.
* Die Anzeigepflicht der Abtretung und die Rechtsfolgen ab dem folgenden Zinstermin (§ 12 Abs 2 MRG),
  der Eintritt nach §§ 87, 88 Ehegesetz (§ 12 Abs 1 Satz 3), die Abtretung bei Geschäftsräumlichkeiten
  (§ 12a MRG).
* Die Beweislast (RS0107852) und die Beurteilung des gemeinsamen Haushalts, des dringenden
  Wohnbedürfnisses und der wirtschaftlichen Gleichartigkeit einer Lebensgemeinschaft im Einzelfall
  (Parameter).
* Eintritt nach dem Tod des Hauptmieters einer Wohnung im Teilanwendungsbereich (§ 1 Abs 4 MRG nennt
  § 14; § 12 gilt dort nicht, siehe `MRG.Anwendungsbereich`).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 12, 14 MRG (Abtretung, Eintritt nach dem Tod), OGH RS0069664, RS0107188, RS0069534, RS0069759 | `lebensgefaehrte_eintritt_nicht_abtretung`, `seniorenwohnung_absteigende_ausgeschlossen`, `eintritt_braucht_wohnbeduerfnis_und_haushalt`, `offenes_wohnbeduerfnis_nie_eintritt`, `istLebensgefaehrte_bestimmt_bleibt`, `eintrittsberechtigt_bestimmt_bleibt`, `trittEin_bestimmt_bleibt` (verbleibende `Bool`-Voreinstellungen: `MRG.Eintritt.Person.gemeinsamerHaushalt` `true` = permissiv für Abtretung und Eintritt; `MRG.Eintritt.Person.verzichtetBinnen14Tagen` `false` = permissiv für den Eintritt; `MRG.Eintritt.Person.gemeinsamBezogen`, `MRG.Eintritt.Person.seitVerehelichung`, `MRG.Eintritt.Person.seitGeburt` `false` = streng gegen die Person; `MRG.Eintritt.Wohnung.seniorenwohnung`, `MRG.Eintritt.Wohnung.grundversorgungVereinbart`, `MRG.Eintritt.Wohnung.hauptmieterBeiAbschlussMindestens60` `false` = streng gegen den Ausschluss absteigender Verwandter)

namespace AustrianLawLean.MRG.Eintritt

/-- Verhältnis einer Person zum (bisherigen) Hauptmieter. -/
inductive Verhaeltnis
  /-- Ehegatte. -/
  | ehegatte
  /-- Lebensgefährte (nur § 14, nicht § 12). -/
  | lebensgefaehrte
  /-- Verwandter in aufsteigender gerader Linie (Eltern, Großeltern). -/
  | verwandterAufsteigend
  /-- Verwandter in absteigender gerader Linie einschließlich der Wahlkinder (Kinder, Enkel). -/
  | verwandterAbsteigend
  /-- Geschwister. -/
  | geschwister
  /-- Jede andere Person (nicht aufgezählt). -/
  | sonstige
  deriving DecidableEq, Repr

/-- Die für §§ 12 und 14 MRG erheblichen Tatsachen und Wertungen einer Person. Die beiden Wertungen
    (`dringendesWohnbeduerfnis`, `wirtschaftsgemeinschaft`) sind `Grundlagen.Wertung.Wertung` mit
    Voreinstellung `offen`; die Tatsachen-Voreinstellung beschreibt jemanden im gemeinsamen Haushalt
    (`gemeinsamerHaushalt := true`, `haushaltJahre := 0`, kein Verzicht binnen 14 Tagen). -/
structure Person where
  verhaeltnis : Verhaeltnis
  /-- Jahre im gemeinsamen Haushalt mit dem Hauptmieter in der Wohnung (bis zum Tod oder zur
      Abtretung; Tatsachenparameter). -/
  haushaltJahre : Nat := 0
  /-- Wohnt (schon bisher) im gemeinsamen Haushalt mit dem Mieter in der Wohnung (§ 12 Abs 1, § 14 Abs 3
      Satz 1; Tatsachenparameter (Einordnung des Modells; RS0107188: „auf die faktischen Verhältnisse
      abzustellen“), Voreinstellung `true` = permissiv für Abtretung und Eintritt). -/
  gemeinsamerHaushalt : Bool := true
  /-- Wohnung seinerzeit mit dem Mieter gemeinsam bezogen (§ 12 Abs 1 Satz 2, § 14 Abs 3 Satz 2;
      Tatsachenparameter, Voreinstellung `false` = streng gegen die Person). -/
  gemeinsamBezogen : Bool := false
  /-- Ehegatte: wohnt seit der Verehelichung in der Wohnung (§ 12 Abs 1 Satz 2; Tatsachenparameter,
      Voreinstellung `false` = streng gegen den Ehegatten). -/
  seitVerehelichung : Bool := false
  /-- Kind: wohnt seit der Geburt in der Wohnung (§ 12 Abs 1 Satz 2; Tatsachenparameter, Voreinstellung
      `false` = streng gegen das Kind). -/
  seitGeburt : Bool := false
  /-- Dringendes Wohnbedürfnis (§ 14 Abs 3 Satz 1; Wertung, Voreinstellung `offen`). -/
  dringendesWohnbeduerfnis : Grundlagen.Wertung.Wertung := .offen
  /-- Lebensgefährte: Haushaltsgemeinschaft in wirtschaftlicher Hinsicht gleich einer Ehe
      (§ 14 Abs 3 Satz 2; Wertung, Voreinstellung `offen`). -/
  wirtschaftsgemeinschaft : Grundlagen.Wertung.Wertung := .offen
  /-- Hat binnen 14 Tagen nach dem Tod dem Vermieter bekanntgegeben, das Mietverhältnis nicht
      fortzusetzen (§ 14 Abs 2 Satz 1; Tatsachen- und Verfahrensparameter, Voreinstellung `false` = kein
      Verzicht angenommen). -/
  verzichtetBinnen14Tagen : Bool := false
  deriving DecidableEq, Repr

/-- Informationsordnung auf `Person`: `p'` verfeinert `p`, wenn die beiden Wertungen verfeinert werden
    und alle Tatsachenfelder gleich bleiben. -/
def Person.Verfeinert (p p' : Person) : Prop :=
  p.verhaeltnis = p'.verhaeltnis ∧
  p.haushaltJahre = p'.haushaltJahre ∧
  p.gemeinsamerHaushalt = p'.gemeinsamerHaushalt ∧
  p.gemeinsamBezogen = p'.gemeinsamBezogen ∧
  p.seitVerehelichung = p'.seitVerehelichung ∧
  p.seitGeburt = p'.seitGeburt ∧
  Grundlagen.Wertung.Wertung.Verfeinert p.dringendesWohnbeduerfnis p'.dringendesWohnbeduerfnis ∧
  Grundlagen.Wertung.Wertung.Verfeinert p.wirtschaftsgemeinschaft p'.wirtschaftsgemeinschaft ∧
  p.verzichtetBinnen14Tagen = p'.verzichtetBinnen14Tagen

/-- Die für den Ausschluss der Nachkommen erheblichen Tatsachen der Wohnung (§ 12 Abs 3 MRG). -/
structure Wohnung where
  seniorenwohnung : Bool := false
  grundversorgungVereinbart : Bool := false
  /-- Der Hauptmieter hatte bei Abschluss des Mietvertrags das 60. Lebensjahr vollendet. -/
  hauptmieterBeiAbschlussMindestens60 : Bool := false
  deriving DecidableEq, Repr

/-- § 12 Abs 3 MRG, § 14 Abs 3 Satz 3 MRG: Sind Verwandte in absteigender Linie ausgeschlossen? -/
def absteigendeAusgeschlossen (w : Wohnung) : Bool :=
  w.seniorenwohnung && w.grundversorgungVereinbart && w.hauptmieterBeiAbschlussMindestens60

/-- § 12 Abs 1 MRG: Hat die Person lange genug mit dem Hauptmieter gewohnt? Zwei Jahre (Ehegatte,
    Verwandte in gerader Linie) bzw. fünf Jahre (Geschwister); gleichgehalten ist das gemeinsame
    Beziehen der Wohnung, beim Ehegatten das Wohnen seit der Verehelichung, bei Kindern das Wohnen seit
    der Geburt. -/
def wohndauerAbtretung (p : Person) : Bool :=
  p.gemeinsamerHaushalt &&
  match p.verhaeltnis with
  | .ehegatte => 2 ≤ p.haushaltJahre || p.gemeinsamBezogen || p.seitVerehelichung
  | .verwandterAufsteigend => 2 ≤ p.haushaltJahre || p.gemeinsamBezogen
  | .verwandterAbsteigend => 2 ≤ p.haushaltJahre || p.gemeinsamBezogen || p.seitGeburt
  | .geschwister => 5 ≤ p.haushaltJahre || p.gemeinsamBezogen
  | _ => false

/-- § 12 Abs 1 und 3 MRG: Darf der Hauptmieter, der die Wohnung verlässt, sein Hauptmietrecht an diese
    Person abtreten? Nur Ehegatte, Verwandte in gerader Linie (einschließlich Wahlkinder) und Geschwister;
    der Lebensgefährte ist nicht genannt. Die Person muss im gemeinsamen Haushalt in der Wohnung
    gewohnt haben und wohnen (`gemeinsamerHaushalt`, Satz 1 und 2: „im gemeinsamen Haushalt in der Wohnung
    gewohnt haben“, auch beim gemeinsamen Beziehen). Hängt an der Voreinstellung `gemeinsamerHaushalt := true`. -/
def abtretungBerechtigt (w : Wohnung) (p : Person) : Bool :=
  match p.verhaeltnis with
  | .ehegatte => wohndauerAbtretung p
  | .verwandterAufsteigend => wohndauerAbtretung p
  | .verwandterAbsteigend => wohndauerAbtretung p && !absteigendeAusgeschlossen w
  | .geschwister => wohndauerAbtretung p
  | .lebensgefaehrte => false
  | .sonstige => false

/-- § 14 Abs 3 Satz 2 MRG: Ist die Person Lebensgefährte im Sinn des Gesetzes? Mindestens drei Jahre
    in der Wohnung (oder gemeinsames Beziehen) in einer in wirtschaftlicher Hinsicht gleich einer Ehe
    eingerichteten Haushaltsgemeinschaft (`wirtschaftsgemeinschaft`, Kleene-„und“). Steht das Verhältnis
    oder die Zeitvoraussetzung negativ fest, liefert die Funktion auch bei offener
    `wirtschaftsgemeinschaft` `nein`. -/
def istLebensgefaehrte (p : Person) : Grundlagen.Wertung.Wertung :=
  Grundlagen.Wertung.Wertung.und
    (Grundlagen.Wertung.Wertung.ofBool
      (p.verhaeltnis == .lebensgefaehrte && (3 ≤ p.haushaltJahre || p.gemeinsamBezogen)))
    p.wirtschaftsgemeinschaft

/-- § 14 Abs 3 MRG: Ist die Person eintrittsberechtigt? Ehegatte, Lebensgefährte (im Sinn von Satz 2),
    Verwandte in gerader Linie und Geschwister, jeweils mit dringendem Wohnbedürfnis und bisherigem
    gemeinsamen Haushalt; Verwandte in absteigender Linie nicht im Fall des § 12 Abs 3. Rechnet nach
    Kleene: Feststehende Ausschlussgründe (fehlender gemeinsamer Haushalt, `.sonstige`, Seniorenwohnung
    für absteigende Verwandte, fehlende Zeitvoraussetzung beim Lebensgefährten) liefern auch bei offenen
    Wertungen `nein`; hängen die Voraussetzungen an einer offenen Wertung, liefert die Funktion `offen`.
    Hängt an der Tatsachen-Voreinstellung `gemeinsamerHaushalt := true`. -/
def eintrittsberechtigt (w : Wohnung) (p : Person) : Grundlagen.Wertung.Wertung :=
  let kreis : Grundlagen.Wertung.Wertung :=
    match p.verhaeltnis with
    | .ehegatte => .ja
    | .lebensgefaehrte => istLebensgefaehrte p
    | .verwandterAufsteigend => .ja
    | .verwandterAbsteigend => Grundlagen.Wertung.Wertung.ofBool (!absteigendeAusgeschlossen w)
    | .geschwister => .ja
    | .sonstige => .nein
  Grundlagen.Wertung.Wertung.und p.dringendesWohnbeduerfnis
    (Grundlagen.Wertung.Wertung.und (Grundlagen.Wertung.Wertung.ofBool p.gemeinsamerHaushalt) kreis)

/-- § 14 Abs 2 Satz 1 MRG: Die Person tritt in den Mietvertrag ein, wenn sie eintrittsberechtigt ist
    und nicht binnen 14 Tagen nach dem Tod die Fortsetzung abgelehnt hat. Bei Verzicht binnen 14 Tagen
    ergibt sich auch bei offenen Wertungen `nein`; hängt die Eintrittsberechtigung an einer offenen
    Wertung und liegt kein Verzicht vor, ergibt sich `offen`. Hängt an den Tatsachen-Voreinstellungen
    `gemeinsamerHaushalt := true` und `verzichtetBinnen14Tagen := false`. -/
def trittEin (w : Wohnung) (p : Person) : Grundlagen.Wertung.Wertung :=
  Grundlagen.Wertung.Wertung.und (eintrittsberechtigt w p)
    (Grundlagen.Wertung.Wertung.ofBool (!p.verzichtetBinnen14Tagen))

/-- § 14 Abs 2 Satz 1 MRG: Letzter Tag der 14-Tage-Frist zum Verzicht, ohne Verschiebung bei Samstag, Sonntag oder
    Feiertag: Das ist der früheste Endtag, der in Betracht kommt (§ 903 ABGB würde ihn höchstens verschieben). -/
def verzichtFristEnde (tod : Grundlagen.Datum) : Grundlagen.Datum := Grundlagen.Datum.plusTage tod 14

/-- **Satz (Beispiele):** Tod am 3. März 2027: Die Frist endet am 17. März; über den Jahreswechsel am 29. Dezember 2026
    endet sie am 12. Jänner 2027. -/
theorem verzichtFristEnde_beispiele :
    verzichtFristEnde ⟨2027, 3, 3⟩ = ⟨2027, 3, 17⟩ ∧ verzichtFristEnde ⟨2026, 12, 29⟩ = ⟨2027, 1, 12⟩ := by decide +kernel

/-- § 20 Abs 1 Z 1 lit c WGG (`NOR40244831`): Bei bestimmten Verträgen einer gemeinnützigen Bauvereinigung (Heim oder Beherbergung,
    sozialpädagogisch betreutes Wohnen, Betreuung oder Pflege, auch eines Angehörigen, vor einer Sanierung, Gastvertrag im
    Studentenheim) sind die §§ 12 bis 14 MRG nicht anzuwenden. `vertragLitC` sagt, ob der Vertrag einer davon ist. -/
def paragraf12bis14Gilt (bauvereinigung vertragLitC : Grundlagen.Wertung.Wertung) : Grundlagen.Wertung.Wertung :=
  Grundlagen.Wertung.Wertung.nicht (Grundlagen.Wertung.Wertung.und bauvereinigung vertragLitC)

/-- § 14 Abs 2 Satz 1 MRG: Ein Eintritt kommt nur nach dem Tod des Hauptmieters in Betracht und nur für jemanden, der nicht schon selbst
    im Vertrag steht (dessen Mietrecht bleibt; 3 Ob 241/14h: kein Anwachsen, kein Eintritt des Mitmieters). -/
def eintrittsfrage (verstorbenHauptmieter selbstSchonMieter : Grundlagen.Wertung.Wertung) : Grundlagen.Wertung.Wertung :=
  Grundlagen.Wertung.Wertung.und verstorbenHauptmieter (Grundlagen.Wertung.Wertung.nicht selbstSchonMieter)

/-- **Satz:** Nur ein Vertrag der Liste bei einer Bauvereinigung schließt die §§ 12 bis 14 aus; nur ein Nicht-Mieter nach dem Tod eines
    Hauptmieters wird gefragt. -/
theorem weitere_weichen_grenzen :
    paragraf12bis14Gilt .ja .ja = .nein ∧ paragraf12bis14Gilt .nein .ja = .ja ∧ paragraf12bis14Gilt .ja .nein = .ja ∧
    paragraf12bis14Gilt .ja .offen = .offen ∧ eintrittsfrage .ja .nein = .ja ∧ eintrittsfrage .nein .nein = .nein ∧
    eintrittsfrage .ja .ja = .nein := by decide

/-- § 14 Abs 2 Satz 2 und 3 MRG: Was die eintretende Person für die Mietzeit des Verstorbenen schuldet: den ganzen
    Rückstand an Mietzins und Verbindlichkeiten (bei mehreren jede für alles, zur ungeteilten Hand). Tritt sie nicht sicher
    ein, sagt Satz 2 nichts (`none`). -/
def haftungEintritt (tritt : Grundlagen.Wertung.Wertung) (rueckstandCent : Nat) : Option Nat :=
  if tritt = .ja then some rueckstandCent else none

/-- **Satz:** Die Haftung setzt den Eintritt voraus; bei offenem oder verneintem Eintritt sagt der Satz nichts. -/
theorem haftungEintritt_beispiele :
    haftungEintritt .ja 120000 = some 120000 ∧ haftungEintritt .nein 120000 = none ∧ haftungEintritt .offen 120000 = none := by
  decide

/-- Ergebnis der Eintrittsprüfung mehrerer Personen nach § 14 Abs 2 Satz 3 MRG: Wer feststehend eintritt
    (`trittEin w p = .ja`) und für wen der Eintritt wegen offener Wertungen noch offen ist
    (`trittEin w p = .offen`). Keine offene Person wird still mitgezählt oder still verneint (AP 177). -/
structure Eintretende where
  /-- Personen, deren Eintritt feststeht (`trittEin w p = .ja`). -/
  feststehend : List Person
  /-- Personen, deren Eintritt wegen einer offenen Wertung noch offen ist (`trittEin w p = .offen`). -/
  offen : List Person
  deriving DecidableEq, Repr

/-- § 14 Abs 2 Satz 3 MRG: Alle feststehend eintretenden Personen treten gemeinsam ein; Personen mit
    offener Wertung werden gesondert in `Eintretende.offen` ausgewiesen. -/
def eintretende (w : Wohnung) (ps : List Person) : Eintretende :=
  ⟨ps.filter (fun p => trittEin w p == .ja), ps.filter (fun p => trittEin w p == .offen)⟩

/-! ## Sätze -/

/-- **Satz (Monotonie von `istLebensgefaehrte`, AP 177).** -/
theorem istLebensgefaehrte_mono {p p' : Person} (h : p.Verfeinert p') :
    Grundlagen.Wertung.Wertung.Verfeinert (istLebensgefaehrte p) (istLebensgefaehrte p') := by
  obtain ⟨hv, hj, _, hb, _, _, _, hw, _⟩ := h
  unfold istLebensgefaehrte
  rw [← hv, ← hj, ← hb]
  exact Grundlagen.Wertung.Wertung.und_mono (Grundlagen.Wertung.Wertung.verfeinert_refl _) hw

/-- **Satz (bestimmt bleibt bestimmt, `istLebensgefaehrte`, AP 177).** -/
theorem istLebensgefaehrte_bestimmt_bleibt {p p' : Person} (h : p.Verfeinert p')
    (hb : istLebensgefaehrte p ≠ .offen) : istLebensgefaehrte p' = istLebensgefaehrte p :=
  (Grundlagen.Wertung.Wertung.gleich_wenn_bestimmt (istLebensgefaehrte_mono h) hb).symm

/-- **Satz (Monotonie von `eintrittsberechtigt`, AP 177).** -/
theorem eintrittsberechtigt_mono (w : Wohnung) {p p' : Person} (h : p.Verfeinert p') :
    Grundlagen.Wertung.Wertung.Verfeinert (eintrittsberechtigt w p) (eintrittsberechtigt w p') := by
  have hlg := istLebensgefaehrte_mono h
  obtain ⟨hv, _, hgh, _, _, _, hdw, _, _⟩ := h
  unfold eintrittsberechtigt
  rw [← hv, ← hgh]
  apply Grundlagen.Wertung.Wertung.und_mono hdw
  apply Grundlagen.Wertung.Wertung.und_mono (Grundlagen.Wertung.Wertung.verfeinert_refl _)
  cases p.verhaeltnis with
  | lebensgefaehrte => exact hlg
  | _ => exact Grundlagen.Wertung.Wertung.verfeinert_refl _

/-- **Satz (bestimmt bleibt bestimmt, `eintrittsberechtigt`, AP 177).** -/
theorem eintrittsberechtigt_bestimmt_bleibt (w : Wohnung) {p p' : Person} (h : p.Verfeinert p')
    (hb : eintrittsberechtigt w p ≠ .offen) : eintrittsberechtigt w p' = eintrittsberechtigt w p :=
  (Grundlagen.Wertung.Wertung.gleich_wenn_bestimmt (eintrittsberechtigt_mono w h) hb).symm

/-- **Satz (Monotonie von `trittEin`, AP 177).** -/
theorem trittEin_mono (w : Wohnung) {p p' : Person} (h : p.Verfeinert p') :
    Grundlagen.Wertung.Wertung.Verfeinert (trittEin w p) (trittEin w p') := by
  have he := eintrittsberechtigt_mono w h
  obtain ⟨_, _, _, _, _, _, _, _, hve⟩ := h
  unfold trittEin
  rw [← hve]
  exact Grundlagen.Wertung.Wertung.und_mono he (Grundlagen.Wertung.Wertung.verfeinert_refl _)

/-- **Satz (bestimmt bleibt bestimmt, `trittEin`, AP 177).** -/
theorem trittEin_bestimmt_bleibt (w : Wohnung) {p p' : Person} (h : p.Verfeinert p')
    (hb : trittEin w p ≠ .offen) : trittEin w p' = trittEin w p :=
  (Grundlagen.Wertung.Wertung.gleich_wenn_bestimmt (trittEin_mono w h) hb).symm

/-- § 14 Abs 3 Satz 1: Eintritt setzt dringendes Wohnbedürfnis (`ja`) und bisherigen gemeinsamen Haushalt
    voraus, bei jeder Art der Verwandtschaft. -/
theorem eintritt_braucht_wohnbeduerfnis_und_haushalt (w : Wohnung) (p : Person)
    (h : eintrittsberechtigt w p = .ja) :
    p.dringendesWohnbeduerfnis = .ja ∧ p.gemeinsamerHaushalt = true := by
  unfold eintrittsberechtigt at h
  generalize hk : (match p.verhaeltnis with
    | .ehegatte => Grundlagen.Wertung.Wertung.ja
    | .lebensgefaehrte => istLebensgefaehrte p
    | .verwandterAufsteigend => .ja
    | .verwandterAbsteigend => Grundlagen.Wertung.Wertung.ofBool (!absteigendeAusgeschlossen w)
    | .geschwister => .ja
    | .sonstige => .nein) = kreis at h
  cases hdw : p.dringendesWohnbeduerfnis <;> cases hgh : p.gemeinsamerHaushalt <;> cases kreis <;>
    simp [hdw, hgh, Grundlagen.Wertung.Wertung.und, Grundlagen.Wertung.Wertung.ofBool] at h
  exact ⟨rfl, rfl⟩

/-- **Satz (offenes Wohnbedürfnis ergibt nie Eintritt, AP 177):** Bleibt `dringendesWohnbeduerfnis` offen,
    liefert `eintrittsberechtigt` nie `ja` (sondern `offen` oder bei feststehendem Ausschluss `nein`). -/
theorem offenes_wohnbeduerfnis_nie_eintritt (w : Wohnung) (p : Person)
    (h : p.dringendesWohnbeduerfnis = .offen) : eintrittsberechtigt w p ≠ .ja := by
  intro he
  have ⟨hdw, _⟩ := eintritt_braucht_wohnbeduerfnis_und_haushalt w p he
  rw [h] at hdw
  cases hdw

/-- §§ 12 und 14 MRG: Der Lebensgefährte bekommt das Mietrecht nie nach § 12 abgetreten, auch wenn er
    nach § 14 eintrittsberechtigt wäre. -/
theorem lebensgefaehrte_eintritt_nicht_abtretung (w : Wohnung) (p : Person)
    (h : p.verhaeltnis = .lebensgefaehrte) : abtretungBerechtigt w p = false := by
  simp [abtretungBerechtigt, h]

/-- § 12 Abs 3, § 14 Abs 3 Satz 3 MRG: In der Seniorenwohnung mit Grundversorgung und Hauptmieter ab
    60 gibt es für Verwandte in absteigender Linie weder Abtretung noch Eintritt (auch bei offenem
    Wohnbedürfnis). -/
theorem seniorenwohnung_absteigende_ausgeschlossen (w : Wohnung) (p : Person)
    (hw : absteigendeAusgeschlossen w = true) (hp : p.verhaeltnis = .verwandterAbsteigend) :
    abtretungBerechtigt w p = false ∧ eintrittsberechtigt w p = .nein := by
  constructor
  · simp [abtretungBerechtigt, hw, hp]
  · unfold eintrittsberechtigt
    cases p.dringendesWohnbeduerfnis <;> cases p.gemeinsamerHaushalt <;>
      simp [hw, hp, Grundlagen.Wertung.Wertung.und, Grundlagen.Wertung.Wertung.ofBool]

/-- Wer binnen 14 Tagen ablehnt, tritt nicht ein (auch bei offenen Wertungen). -/
theorem ablehnung_verhindert_eintritt (w : Wohnung) (p : Person)
    (h : p.verzichtetBinnen14Tagen = true) : trittEin w p = .nein := by
  unfold trittEin
  cases eintrittsberechtigt w p <;>
    simp [h, Grundlagen.Wertung.Wertung.und, Grundlagen.Wertung.Wertung.ofBool]

/-! ## Beispiele (Nicht-Leerheit) -/

/-- Eine Tochter wohnt seit Geburt im gemeinsamen Haushalt der Mutter, hat dringendes Wohnbedürfnis:
    sie tritt ein, wenn sie nicht binnen 14 Tagen ablehnt; sie wäre auch abtretungsberechtigt. Bleibt das
    dringende Wohnbedürfnis offen, liefert `trittEin` `offen` (nie `ja`). -/
theorem beispiel_tochter :
    let tochter : Person :=
      { verhaeltnis := .verwandterAbsteigend, seitGeburt := true, dringendesWohnbeduerfnis := .ja }
    trittEin {} tochter = .ja ∧ abtretungBerechtigt {} tochter = true ∧
    trittEin {} { tochter with verzichtetBinnen14Tagen := true } = .nein ∧
    trittEin {} { tochter with dringendesWohnbeduerfnis := .nein } = .nein ∧
    trittEin {} { tochter with dringendesWohnbeduerfnis := .offen } = .offen ∧
    trittEin {} { tochter with gemeinsamerHaushalt := false } = .nein := by
  decide

/-- Lebensgefährte mit drei Jahren Haushaltsgemeinschaft und bejahter Wirtschaftsgemeinschaft:
    eintrittsberechtigt, aber nicht abtretungsberechtigt; mit zwei Jahren und ohne gemeinsames Beziehen
    nicht einmal eintrittsberechtigt (auch bei offenen Wertungen). Ist die Wirtschaftsgemeinschaft offen,
    liefern `istLebensgefaehrte` und `eintrittsberechtigt` `offen`. -/
theorem beispiel_lebensgefaehrte :
    let lg : Person :=
      { verhaeltnis := .lebensgefaehrte, haushaltJahre := 3,
        dringendesWohnbeduerfnis := .ja, wirtschaftsgemeinschaft := .ja }
    eintrittsberechtigt {} lg = .ja ∧ abtretungBerechtigt {} lg = false ∧
    eintrittsberechtigt {} { lg with haushaltJahre := 2 } = .nein ∧
    eintrittsberechtigt {} { lg with haushaltJahre := 2, wirtschaftsgemeinschaft := .offen } = .nein ∧
    eintrittsberechtigt {} { lg with haushaltJahre := 2, gemeinsamBezogen := true } = .ja ∧
    eintrittsberechtigt {} { lg with wirtschaftsgemeinschaft := .offen } = .offen := by
  decide

/-- Abtretung: Kind mit zwei Jahren Haushalt ja, mit einem Jahr nein; Geschwister brauchen fünf Jahre;
    Ehegatte seit Verehelichung ohne Mindestzeit; eine sonstige Person (etwa Onkel) nie. -/
theorem beispiel_abtretung :
    abtretungBerechtigt {} { verhaeltnis := .verwandterAbsteigend, haushaltJahre := 2 } = true ∧
    abtretungBerechtigt {} { verhaeltnis := .verwandterAbsteigend, haushaltJahre := 1 } = false ∧
    abtretungBerechtigt {} { verhaeltnis := .geschwister, haushaltJahre := 4 } = false ∧
    abtretungBerechtigt {} { verhaeltnis := .geschwister, haushaltJahre := 5 } = true ∧
    abtretungBerechtigt {} { verhaeltnis := .ehegatte, seitVerehelichung := true } = true ∧
    abtretungBerechtigt {} { verhaeltnis := .sonstige, haushaltJahre := 20 } = false ∧
    abtretungBerechtigt {}
      { verhaeltnis := .verwandterAbsteigend, haushaltJahre := 2, gemeinsamerHaushalt := false } = false := by
  decide

/-- Seniorenwohnung: Das Kind tritt nicht ein (selbst bei offenem Wohnbedürfnis); die Mutter als
    Verwandte in aufsteigender Linie mit dringendem Wohnbedürfnis schon (unter der permissiven
    Voreinstellung `gemeinsamerHaushalt := true`). -/
theorem beispiel_seniorenwohnung :
    let senioren : Wohnung :=
      { seniorenwohnung := true, grundversorgungVereinbart := true, hauptmieterBeiAbschlussMindestens60 := true }
    absteigendeAusgeschlossen senioren = true ∧
    eintrittsberechtigt senioren { verhaeltnis := .verwandterAbsteigend } = .nein ∧
    eintrittsberechtigt senioren
      { verhaeltnis := .verwandterAufsteigend, dringendesWohnbeduerfnis := .ja } = .ja ∧
    absteigendeAusgeschlossen { seniorenwohnung := true } = false := by
  decide

/-- Mehrere Personen: Ehegatte (Wohnbedürfnis `ja`) tritt feststehend ein, Geschwister mit offenem
    Wohnbedürfnis stehen unter `offen`, Kind (lehnt ab) und Onkel treten sicher nicht ein (alle unter
    der permissiven Voreinstellung `gemeinsamerHaushalt := true`). -/
theorem beispiel_mehrere :
    let ergebnis := eintretende {}
      [{ verhaeltnis := .ehegatte, dringendesWohnbeduerfnis := .ja },
       { verhaeltnis := .geschwister },
       { verhaeltnis := .verwandterAbsteigend, verzichtetBinnen14Tagen := true },
       { verhaeltnis := .sonstige }]
    ergebnis.feststehend.length = 1 ∧ ergebnis.offen.length = 1 := by
  decide

/-- Nicht-Leerheit von `istLebensgefaehrte_bestimmt_bleibt`: Bei zwei Jahren ohne gemeinsames Beziehen
    steht `nein` auch bei offener `wirtschaftsgemeinschaft` fest und bleibt bei Entscheidung `ja`. -/
example :
    let p : Person := { verhaeltnis := .lebensgefaehrte, haushaltJahre := 2 }
    let p' : Person := { p with wirtschaftsgemeinschaft := .ja }
    istLebensgefaehrte p' = istLebensgefaehrte p :=
  istLebensgefaehrte_bestimmt_bleibt
    ⟨rfl, rfl, rfl, rfl, rfl, rfl, Grundlagen.Wertung.Wertung.verfeinert_refl _,
     Grundlagen.Wertung.Wertung.offen_verfeinert _, rfl⟩ (by decide)

/-- Nicht-Leerheit von `eintrittsberechtigt_bestimmt_bleibt`: Bei fehlendem gemeinsamen Haushalt steht
    `nein` trotz offener Wertungen fest und bleibt bei Entscheidung `ja`. -/
example :
    let p : Person := { verhaeltnis := .ehegatte, gemeinsamerHaushalt := false }
    let p' : Person := { p with dringendesWohnbeduerfnis := .ja }
    eintrittsberechtigt {} p' = eintrittsberechtigt {} p :=
  eintrittsberechtigt_bestimmt_bleibt {}
    ⟨rfl, rfl, rfl, rfl, rfl, rfl, Grundlagen.Wertung.Wertung.offen_verfeinert _,
     Grundlagen.Wertung.Wertung.verfeinert_refl _, rfl⟩ (by decide)

/-- Nicht-Leerheit von `trittEin_bestimmt_bleibt`: Bei Verzicht binnen 14 Tagen steht `nein` trotz
    offenen Wohnbedürfnisses fest und bleibt bei Entscheidung `ja`. -/
example :
    let p : Person := { verhaeltnis := .ehegatte, verzichtetBinnen14Tagen := true }
    let p' : Person := { p with dringendesWohnbeduerfnis := .ja }
    trittEin {} p' = trittEin {} p :=
  trittEin_bestimmt_bleibt {}
    ⟨rfl, rfl, rfl, rfl, rfl, rfl, Grundlagen.Wertung.Wertung.offen_verfeinert _,
     Grundlagen.Wertung.Wertung.verfeinert_refl _, rfl⟩ (by decide)

/-- Nicht-Leerheit von `offenes_wohnbeduerfnis_nie_eintritt`. -/
example : eintrittsberechtigt {} { verhaeltnis := .ehegatte } ≠ .ja :=
  offenes_wohnbeduerfnis_nie_eintritt {} { verhaeltnis := .ehegatte } rfl

end AustrianLawLean.MRG.Eintritt
