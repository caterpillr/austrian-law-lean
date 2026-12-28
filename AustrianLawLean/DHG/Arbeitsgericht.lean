import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.ZPO.Prozessfaehigkeit

/-!
# Arbeitsrechtssachen und örtliche Zuständigkeit (§ 50 Abs 1 und § 4 Abs 1 ASGG)

Fassung: RIS, geltende Fassung am 28. Dezember 2026, CC BY 4.0. Arbeits- und Sozialgerichtsgesetz (Gesetzesnummer `10000813`), § 4 (`NOR40214642`) und § 50 (`NOR40214644`). Eine Abfrage mit `--datum 2027-06-01` liefert für § 4 und § 50 dieselben
Dokumentnummern.

Die alle Ziffern wiedergebenden Funktionen (`arbeitsrechtssache50`, `gerichtsstaende4`, `entsendungsGerichtsstand`) antworten für
Ziffern, deren Wortlaut später dazugekommen ist, erst ab dem Tag nach § 98 (Z 5a ab 1. Mai 1996, Z 6 und 7 ab 2003, Z 8 ab 2006, Z 9
ab 2017, Z 1 lit e für Sachverhalte ab 2000); davor `offen`. Vor 2020 hieß die Kasse der Z 8 ‚Gebietskrankenkasse‘ (Fassung vom 31. Dezember 2019).

Zum 1. Jänner 2027 geändert ist nur § 7 ASGG (Sozialrechtssachen, `NOR40279872`; dort in `ASGG.Wohnsitzausland7`).

Dieses Modul gehört zu den Streitigkeiten, die aus dem Dienstnehmerhaftpflichtgesetz (`DHG.Haftung`, `DHG.Rueckgriff`, `DHG.Fristen`) und dem Bauarbeiter-Urlaubs- und Abfertigungsgesetz (`BUAG.Urlaub`, `BUAG.Abfertigung`) entstehen: Wohin gehört der Streit,
und welches Gericht ist örtlich zuständig? Das ASGG enthält in den gelesenen Bestimmungen (§§ 1, 2, 4, 7, 36 bis 44, 49, 50) keine Frist, die Zuständigkeit ist sein Gegenstand; Fristen stehen im DHG und BUAG (siehe `DHG.Fristen` und `BUAG.Abfertigung`).

Zitate:
* **§ 50 Abs 1 ASGG** (Auszug): „Arbeitsrechtssachen sind bürgerliche Rechtsstreitigkeiten 1. zwischen Arbeitgebern und Arbeitnehmern im Zusammenhang mit dem Arbeitsverhältnis oder mit dessen Anbahnung; […] 3. zwischen Arbeitnehmern im Zusammenhang mit der gemeinsamen Arbeit; […]
  5. über Ansprüche nach dem Bauarbeiter-Urlaubsgesetz 1972, BGBl. Nr. 414, zwischen der Urlaubskasse und Arbeitgebern oder Arbeitnehmern mit Ausnahme des im § 25 des Bauarbeiter-Urlaubsgesetzes 1972 geregelten Verfahrens; […]
  7. zwischen Arbeitnehmern und der Mitarbeitervorsorgekasse (MV-Kasse) oder gleichartigen Leistungsträgern im Zusammenhang mit gesetzlichen Abfertigungsansprüchen; […]“
* **§ 4 Abs 1 ASGG** (Auszug): „Für die im § 50 Abs. 1 genannten Rechtsstreitigkeiten ist nach Wahl des Klägers örtlich zuständig 1. in den Fällen der Z 1 bis 3 auch das Gericht, in dessen Sprengel a) der Arbeitnehmer seinen Wohnsitz oder gewöhnlichen Aufenthalt
  während des Arbeitsverhältnisses hat oder wo er ihn im Zeitpunkt der Beendigung des Arbeitsverhältnisses hatte, b) das Unternehmen seinen Sitz hat, c) regelmäßig wenigstens ein Teil der Arbeit zu leisten ist oder, sofern das Arbeitsverhältnis beendet ist, zuletzt zu leisten war,
  d) das Entgelt zu zahlen ist oder, sofern das Arbeitsverhältnis beendet ist, zuletzt zu zahlen war oder […]; […] 3. in den Fällen der Z 5 bis 7 nur das Gericht, in dessen Sprengel a) die Bauarbeiter-Urlaubs- und Abfertigungskasse, die Gehaltskasse, die Betriebliche Vorsorgekasse (BV-Kasse)
  oder der gleichartige Leistungsträger ihren Sitz oder b) der Kläger seinen Wohnsitz oder gewöhnlichen Aufenthalt hat; […]“

* **§ 50 Abs 2 ASGG** (`NOR40214644`): „Ferner sind Arbeitsrechtssachen Streitigkeiten über Rechte oder Rechtsverhältnisse, die sich aus dem II., V., VI., VII. oder VIII. Teil des ArbVG (betriebsverfassungsrechtliche Streitigkeiten), oder aus gleichartigen österreichischen Rechtsvorschriften ergeben.“
* **§ 4 Abs 1 Z 1 lit e ASGG** (`NOR40214642`): „bei grenzüberschreitender Entsendung oder Arbeitskräfteüberlassung aus EWR-Mitgliedstaaten die Arbeit zu leisten ist oder war“.

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur "ASGG §50" --gericht Justiz --text` (die zehn ersten Rechtssätze) und `"ASGG §4"` (sieben Rechtssätze). Aus dem Wortlaut der Rechtssätze:
* **OGH RS0086019** (Norm ASGG § 50 Abs 1): »Die in § 50 Abs 1 ASGG aufgezählten Rechtsstreitigkeiten müssen jedoch, um Arbeitsrechtssachen im Sinne dieser Gesetzesstelle zu sein, bürgerliche Rechtsstreitigkeiten, also Streitigkeiten des Privatrechtes, sein; Streitigkeiten aus dem
  öffentlich-rechtlichen Dienstverhältnis von Beamten sind daher im Verwaltungsweg auszutragen.« Das Modell kennt diese Voraussetzung als Parameter (Feld buergerlicheRechtsstreitigkeit von `Streit`).
* **OGH RS0128408** (Norm ASGG § 4; nö LVBG § 1 Abs 4): »Das ASGG begründet mit § 4 eine besondere Zuständigkeitsordnung, die neben der allgemeinen Zuständigkeitsordnung der JN besteht. Die besonderen Gerichtsstände des § 4 Abs 1 Z 1 ASGG sind keine Zwangsgerichtsstände. Sie können neben den
  in der JN normierten Gerichtsständen (gleichrangig) in Anspruch genommen werden und werden nur durch gesetzliche Zwangsgerichtsstände verdrängt.« Im Modell tritt der allgemeine Gerichtsstand der JN als weiterer Anknüpfungspunkt hinzu (Feld allgemeinerGerichtsstand von `Anknuepfung`), nur nicht in den Fällen der Z 5 bis 7 („nur“).
* **OGH RS0085475** (Norm ASGG § 4 Abs 1 Z 1 lit a): »Der besondere Gerichtsstand nach § 4 Abs 1 Z 1 lit a ASGG nimmt auf die Interessen der Arbeitnehmer Bedacht und soll die Rechtsdurchsetzung in Arbeitsrechtssachen für Arbeitnehmer erleichtern.«

Zahlen: keine; kein Praxisfall.

## Annahmen (Lesart)

* **Zwei Ebenen:** `einordnung` und `zustaendig` rechnen den Streit der Beteiligten zu den Ziffern 1, 3, 5 und 7 (für DHG und BUAG); `arbeitsrechtssache50` und `gerichtsstaende4` geben alle Ziffern des § 50 und alle Gerichtsstände des § 4 Abs 1 wieder. Dort gibt der Aufrufer an, welcher Tatbestand vorliegt.
* **Streit nach Abs 2:** § 4 Abs 1 gilt nur für die in § 50 Abs 1 genannten Streitigkeiten; für die nach Abs 2 (auch die der Z 2,
  die darunter fallen) nennt § 5 ASGG (`NOR12011265`, `ASGG.Gerichtsstand5`) den Gerichtsstand: Sitz des Unternehmens beim
  Zentralbetriebsrat, sonst der Betrieb.
* **Z 9:** § 4 Abs 1 nennt für die Z 9 (Haftung nach dem LSD-BG) keinen Gerichtsstand; `gerichtsstaende4` gibt `none`. Ob das LSD-BG selbst einen nennt, wurde nicht geprüft.
* **Sprengel:** Die Sprengel stehen als Nummern (Nat), das Modell kennt weder die Gerichtsorganisation noch das Arbeits- und Sozialgericht Wien (§ 2 Abs 2 ASGG). Welcher Sprengel zu welchem Ort gehört, ist Parameter.
* **Vergleich mit dem Wortlaut:** Die Urlaubskasse und das „Bauarbeiter-Urlaubsgesetz 1972“ in Z 5 sind die heutige Urlaubs- und Abfertigungskasse und das Bauarbeiter-Urlaubs- und Abfertigungsgesetz (Gesetzesnummer 10008275); § 4 Abs 1 Z 3 nennt die Bauarbeiter-Urlaubs- und Abfertigungskasse ausdrücklich. Das Modell liest Z 5 so, dass es das heutige BUAG meint (Lesart).

## Befunde

* Ein Streit zwischen Dienstgeber und Dienstnehmer um Ersatz nach dem DHG ist Arbeitsrechtssache nach Z 1 (`dhg_streit_arbeitsrechtssache`); das gilt ebenso für Rückgriff und Vergütung nach §§ 3 und 4 DHG, solange es um das Arbeitsverhältnis geht.
* Ein Streit des Arbeitnehmers gegen die Urlaubs- und Abfertigungskasse über Urlaubsentgelt oder Abfertigung ist Arbeitsrechtssache nach Z 5, das Verfahren der Zuschlagsvorschreibung nach § 25 BUAG nicht (`buak_streit_arbeitsrechtssache`, `zuschlagsverfahren_keine_arbeitsrechtssache`);
  der Streit des Arbeitgebers mit der Kasse um Zuschläge liegt also im Verwaltungsverfahren (Bezirksverwaltungsbehörde, nicht modelliert).
* Für Ansprüche gegen die Kasse ist nur der Sprengel der Kasse oder der Wohnsitz des Klägers zuständig, nicht der Arbeitsort (`kasse_nur_sitz_oder_wohnsitz`); bei Ansprüchen gegen den Arbeitgeber gibt es fünf Anknüpfungen (Wohnsitz des Arbeitnehmers, Unternehmenssitz, Arbeitsort,
  Zahlungsort, allgemeiner Gerichtsstand) und der Kläger wählt (`arbeitgeber_fuenf_wahlgerichtsstaende`).

## Nicht modelliert

* Die Gerichtsorganisation (§§ 2, 3 ASGG: Arbeits- und Sozialgericht Wien, Gerichtshöfe erster Instanz), die sachliche Zuständigkeit und der Instanzenzug (§§ 44, 46), die Vertretung (§ 40, `ASGG.Vertretung40`) und die besonderen Verfahrensbestimmungen (§ 39).
* Sozialrechtssachen (§§ 65 ff, § 7 ASGG; § 7 hat zum 1. Jänner 2027 eine neue Fassung `NOR40279872`; Ort der Klage in `ASGG.Zustaendigkeit` und `ASGG.Wohnsitzausland7`), ob eine Streitigkeit sich aus den genannten Teilen des ArbVG ergibt, Streitigkeiten der Länder- und Gemeindebediensteten und der Beamten (RS0086019 trennt bürgerlich und öffentlich-rechtlich; die Einordnung ist Parameter).
* Fristen: Das ASGG enthält in den gelesenen Bestimmungen keine Frist zur Klageerhebung; die Fristen der ZPO gelten über § 2 Abs 1 ASGG und sind nicht modelliert.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 4, 50 ASGG (Arbeitsrechtssachen und Gerichtsstände für DHG- und BUAG-Streit), OGH RS0086019, RS0128408 | `dhg_streit_arbeitsrechtssache`, `buak_streit_arbeitsrechtssache`, `zuschlagsverfahren_keine_arbeitsrechtssache`, `oeffentlich_keine_arbeitsrechtssache`, `kasse_nur_sitz_oder_wohnsitz`, `arbeitgeber_fuenf_wahlgerichtsstaende`, `nichtModelliert_keine_aussage`, `einordnung_grenzen`, `asgg_alle_ziffern50`, `asgg_stichtage50`, `asgg_gerichtsstaende4`, `asgg_gerichtsstaende4_listen`

namespace AustrianLawLean.DHG.Arbeitsgericht

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)

/-- Die Beteiligten eines Streits für § 50 Abs 1 ASGG. -/
inductive Partei where
  | arbeitgeber
  | arbeitnehmer
  /-- Urlaubs- und Abfertigungskasse (Bauarbeiter-Urlaubs- und Abfertigungskasse). -/
  | urlaubskasse
  /-- Mitarbeitervorsorgekasse oder gleichartiger Leistungsträger. -/
  | mvKasse
  /-- Jemand anderer (Dritte, Behörde). -/
  | sonstige
  deriving DecidableEq, Repr

/-- Ein Streit, soweit für § 50 Abs 1 ASGG von Belang. -/
structure Streit where
  /-- Wer klagt. -/
  klaeger : Partei
  /-- Wer geklagt wird. -/
  beklagter : Partei
  /-- Ob der Streit im Zusammenhang mit dem Arbeitsverhältnis steht (Z 1), mit der gemeinsamen Arbeit (Z 3), mit Ansprüchen nach dem BUAG (Z 5) bzw. mit gesetzlichen Abfertigungsansprüchen (Z 7). -/
  imZusammenhang : Bool
  /-- Ob es eine bürgerliche Rechtsstreitigkeit ist (RS0086019); Parameter. -/
  buergerlicheRechtsstreitigkeit : Bool
  /-- Ob es das Verfahren nach § 25 BUAG (Vorschreibung und Entrichtung der Zuschläge) ist, das § 50 Abs 1 Z 5 ausnimmt. -/
  zuschlagsverfahrenParagraph25 : Bool

/-- Die Einordnung eines Streits nach § 50 Abs 1. -/
inductive Einordnung where
  /-- Arbeitsrechtssache nach der Ziffer z des § 50 Abs 1 (1, 3, 5 oder 7). -/
  | arbeitsrechtssache (z : Nat)
  /-- Keine bürgerliche Rechtsstreitigkeit: nicht Sache der Arbeitsgerichte (RS0086019). -/
  | keineBuergerlicheRechtsstreitigkeit
  /-- Das Verfahren nach § 25 BUAG: von § 50 Abs 1 Z 5 ausgenommen. -/
  | ausgenommenZuschlagsverfahren
  /-- Keine der modellierten Ziffern trifft zu; ob eine andere Ziffer oder Abs 2 zutrifft, sagt das Modell nicht. -/
  | nichtModelliert
  deriving DecidableEq, Repr

/-- § 50 Abs 1 Z 1, 3, 5 und 7 ASGG: Die Einordnung. Zuerst die Voraussetzung „bürgerliche Rechtsstreitigkeit“ (Einleitungssatz, RS0086019), dann die Ziffern. -/
def einordnung (s : Streit) : Einordnung :=
  if !s.buergerlicheRechtsstreitigkeit then .keineBuergerlicheRechtsstreitigkeit
  else if s.klaeger = .urlaubskasse || s.beklagter = .urlaubskasse then
    if s.zuschlagsverfahrenParagraph25 then .ausgenommenZuschlagsverfahren
    else if s.imZusammenhang && (s.klaeger = .arbeitgeber || s.klaeger = .arbeitnehmer || s.beklagter = .arbeitgeber || s.beklagter = .arbeitnehmer) then .arbeitsrechtssache 5
    else .nichtModelliert
  else if (s.klaeger = .arbeitnehmer && s.beklagter = .mvKasse) || (s.klaeger = .mvKasse && s.beklagter = .arbeitnehmer) then
    if s.imZusammenhang then .arbeitsrechtssache 7 else .nichtModelliert
  else if (s.klaeger = .arbeitgeber && s.beklagter = .arbeitnehmer) || (s.klaeger = .arbeitnehmer && s.beklagter = .arbeitgeber) then
    if s.imZusammenhang then .arbeitsrechtssache 1 else .nichtModelliert
  else if s.klaeger = .arbeitnehmer && s.beklagter = .arbeitnehmer then
    if s.imZusammenhang then .arbeitsrechtssache 3 else .nichtModelliert
  else .nichtModelliert

/-- Die Anknüpfungspunkte des Streits als Nummern der Sprengel (§ 4 Abs 1). -/
structure Anknuepfung where
  /-- Lit a der Z 1 bis 3: Sprengel des Wohnsitzes oder gewöhnlichen Aufenthalts des Arbeitnehmers während des Arbeitsverhältnisses oder bei dessen Beendigung. -/
  wohnsitzArbeitnehmer : Nat
  /-- Lit b: Sprengel des Unternehmenssitzes. -/
  unternehmenssitz : Nat
  /-- Lit c: Sprengel, in dem regelmäßig wenigstens ein Teil der Arbeit zu leisten ist (zuletzt war). -/
  arbeitsort : Nat
  /-- Lit d: Sprengel, in dem das Entgelt zu zahlen ist (zuletzt war). -/
  zahlungsort : Nat
  /-- Der allgemeine Gerichtsstand der JN (RS0128408): neben den Gerichtsständen des § 4 gleichrangig. -/
  allgemeinerGerichtsstand : Nat
  /-- Z 3 lit a: Sprengel des Sitzes der Urlaubs- und Abfertigungskasse (der Gehaltskasse, der BV-Kasse). -/
  sitzKasse : Nat
  /-- Z 3 lit b: Sprengel des Wohnsitzes oder gewöhnlichen Aufenthalts des Klägers. -/
  wohnsitzKlaeger : Nat

/-- § 4 Abs 1 ASGG: Ob das Gericht im Sprengel `g` örtlich zuständig ist, wenn die Einordnung des Streits `e` ist. In den Fällen der Z 1 bis 3: auch jedes der Gerichte nach lit a bis d (und der allgemeine Gerichtsstand, RS0128408);
    in den Fällen der Z 5 bis 7: nur Sitz der Kasse oder Wohnsitz des Klägers. Sonst `none`: das Modell sagt nichts. -/
def zustaendig (e : Einordnung) (a : Anknuepfung) (g : Nat) : Option Bool :=
  match e with
  | .arbeitsrechtssache z =>
      if z = 1 || z = 3 then
        some (g == a.wohnsitzArbeitnehmer || g == a.unternehmenssitz || g == a.arbeitsort || g == a.zahlungsort || g == a.allgemeinerGerichtsstand)
      else if z = 5 || z = 7 then some (g == a.sitzKasse || g == a.wohnsitzKlaeger)
      else none
  | _ => none

/-! ### Sätze -/

/-- Befund (Z 1): Ein Streit zwischen Dienstgeber und Dienstnehmer im Zusammenhang mit dem Arbeitsverhältnis (etwa um Ersatz nach dem DHG) ist Arbeitsrechtssache nach Z 1, wenn er bürgerlich ist. (Definitionssatz, ausgewiesen: wertet die Definition aus, die Aussage steckt im Wortlaut und in der Definition.) -/
theorem dhg_streit_arbeitsrechtssache (s : Streit) (h1 : s.klaeger = .arbeitgeber) (h2 : s.beklagter = .arbeitnehmer) (h3 : s.imZusammenhang = true) (h4 : s.buergerlicheRechtsstreitigkeit = true) :
    einordnung s = .arbeitsrechtssache 1 := by
  simp [einordnung, h1, h2, h3, h4]

/-- Befund (Z 5): Ein Streit des Arbeitnehmers gegen die Urlaubs- und Abfertigungskasse um BUAG-Ansprüche (Urlaubsentgelt, Abfertigung) ist Arbeitsrechtssache nach Z 5, nicht aber das Zuschlagsverfahren nach § 25 BUAG. (Definitionssatz, ausgewiesen: wertet die Definition aus, die Aussage steckt im Wortlaut und in der Definition.) -/
theorem buak_streit_arbeitsrechtssache (s : Streit) (h1 : s.klaeger = .arbeitnehmer) (h2 : s.beklagter = .urlaubskasse) (h3 : s.imZusammenhang = true) (h4 : s.buergerlicheRechtsstreitigkeit = true)
    (h5 : s.zuschlagsverfahrenParagraph25 = false) : einordnung s = .arbeitsrechtssache 5 := by
  simp [einordnung, h1, h2, h3, h4, h5]

/-- Befund (Z 5 Ausnahme): Das Verfahren nach § 25 BUAG ist nie Arbeitsrechtssache nach Z 5. (Definitionssatz, ausgewiesen: wertet die Definition aus, die Aussage steckt im Wortlaut und in der Definition.) -/
theorem zuschlagsverfahren_keine_arbeitsrechtssache (s : Streit) (h1 : s.beklagter = .urlaubskasse ∨ s.klaeger = .urlaubskasse) (h4 : s.buergerlicheRechtsstreitigkeit = true)
    (h5 : s.zuschlagsverfahrenParagraph25 = true) : einordnung s = .ausgenommenZuschlagsverfahren := by
  rcases h1 with h1 | h1 <;> simp [einordnung, h1, h4, h5]

/-- Befund (RS0086019): Was nicht bürgerlich ist, ist nie Arbeitsrechtssache. (Definitionssatz, ausgewiesen: wertet die Definition aus, die Aussage steckt im Wortlaut und in der Definition.) -/
theorem oeffentlich_keine_arbeitsrechtssache (s : Streit) (h : s.buergerlicheRechtsstreitigkeit = false) : einordnung s = .keineBuergerlicheRechtsstreitigkeit := by
  simp [einordnung, h]

/-- Befund (§ 4 Abs 1 Z 3 „nur“): Bei Ansprüchen gegen die Kasse (Z 5) ist der Arbeitsort kein Gerichtsstand: Ist der Sprengel nicht der der Kasse und nicht der Wohnsitz des Klägers, ist das Gericht unzuständig, auch wenn es das Gericht des Arbeitsortes ist. (Definitionssatz, ausgewiesen: wertet die Definition aus, die Aussage steckt im Wortlaut und in der Definition.) -/
theorem kasse_nur_sitz_oder_wohnsitz (a : Anknuepfung) (g : Nat) (hk : g ≠ a.sitzKasse) (hw : g ≠ a.wohnsitzKlaeger) :
    zustaendig (.arbeitsrechtssache 5) a g = some false := by
  simp [zustaendig, hk, hw]

/-- Befund (§ 4 Abs 1 Z 1): Bei Ansprüchen aus dem Arbeitsverhältnis (Z 1) sind der Wohnsitz des Arbeitnehmers, der Unternehmenssitz, der Arbeitsort, der Zahlungsort und der allgemeine Gerichtsstand zuständig; keine dieser Anknüpfungen schließt eine andere aus. (Definitionssatz, ausgewiesen: wertet die Definition aus, die Aussage steckt im Wortlaut und in der Definition.) -/
theorem arbeitgeber_fuenf_wahlgerichtsstaende (a : Anknuepfung) :
    zustaendig (.arbeitsrechtssache 1) a a.wohnsitzArbeitnehmer = some true ∧ zustaendig (.arbeitsrechtssache 1) a a.unternehmenssitz = some true ∧
    zustaendig (.arbeitsrechtssache 1) a a.arbeitsort = some true ∧ zustaendig (.arbeitsrechtssache 1) a a.zahlungsort = some true ∧
    zustaendig (.arbeitsrechtssache 1) a a.allgemeinerGerichtsstand = some true := by
  simp [zustaendig]

/-- Befund: Außerhalb der modellierten Ziffern sagt das Modell nichts (`none`). (Definitionssatz, ausgewiesen: wertet die Definition aus, die Aussage steckt im Wortlaut und in der Definition.) -/
theorem nichtModelliert_keine_aussage (a : Anknuepfung) (g : Nat) : zustaendig .nichtModelliert a g = none := rfl

/-- Beispiele (Nicht-Leerheit): Ein Arbeiter wohnt im Sprengel 1, das Unternehmen hat seinen Sitz im Sprengel 2, gearbeitet wird im Sprengel 3, das Entgelt wird im Sprengel 2 gezahlt, der allgemeine Gerichtsstand des Beklagten ist 2;
    die Kasse sitzt im Sprengel 9. Für den Streit mit dem Dienstgeber sind die Sprengel 1, 2 und 3 zuständig, der Sprengel 4 nicht; für den Streit gegen die Kasse nur 1 (Wohnsitz) und 9 (Sitz der Kasse), der Arbeitsort 3 nicht. -/
theorem beispiele_zustaendigkeit :
    let a : Anknuepfung :=
      { wohnsitzArbeitnehmer := 1, unternehmenssitz := 2, arbeitsort := 3, zahlungsort := 2, allgemeinerGerichtsstand := 2, sitzKasse := 9, wohnsitzKlaeger := 1 }
    let dhg : Streit := { klaeger := .arbeitgeber, beklagter := .arbeitnehmer, imZusammenhang := true, buergerlicheRechtsstreitigkeit := true, zuschlagsverfahrenParagraph25 := false }
    let kasse : Streit := { klaeger := .arbeitnehmer, beklagter := .urlaubskasse, imZusammenhang := true, buergerlicheRechtsstreitigkeit := true, zuschlagsverfahrenParagraph25 := false }
    einordnung dhg = .arbeitsrechtssache 1 ∧ einordnung kasse = .arbeitsrechtssache 5 ∧
    zustaendig (einordnung dhg) a 1 = some true ∧ zustaendig (einordnung dhg) a 3 = some true ∧ zustaendig (einordnung dhg) a 4 = some false ∧
    zustaendig (einordnung kasse) a 1 = some true ∧ zustaendig (einordnung kasse) a 9 = some true ∧ zustaendig (einordnung kasse) a 3 = some false ∧
    einordnung { kasse with zuschlagsverfahrenParagraph25 := true } = .ausgenommenZuschlagsverfahren ∧
    einordnung { dhg with buergerlicheRechtsstreitigkeit := false } = .keineBuergerlicheRechtsstreitigkeit ∧
    einordnung { dhg with klaeger := .arbeitnehmer, beklagter := .arbeitgeber } = .arbeitsrechtssache 1 ∧
    einordnung { klaeger := .arbeitnehmer, beklagter := .arbeitnehmer, imZusammenhang := true, buergerlicheRechtsstreitigkeit := true, zuschlagsverfahrenParagraph25 := false } = .arbeitsrechtssache 3 ∧
    einordnung { klaeger := .arbeitnehmer, beklagter := .mvKasse, imZusammenhang := true, buergerlicheRechtsstreitigkeit := true, zuschlagsverfahrenParagraph25 := false } = .arbeitsrechtssache 7 ∧
    einordnung { dhg with imZusammenhang := false } = .nichtModelliert ∧
    zustaendig .nichtModelliert a 1 = none := by
  decide

/-- **Satz (Grenzen der Einordnung):** Ohne Zusammenhang oder mit anderen Beteiligten ist nichts eingeordnet, und bei anderen Ziffern
    als 1, 3, 5 und 7 sagt `zustaendig` nichts. -/
theorem einordnung_grenzen :
    let s : Partei → Partei → Bool → Einordnung := fun k b z => einordnung ⟨k, b, z, true, false⟩
    [s .arbeitgeber .urlaubskasse true, s .urlaubskasse .arbeitgeber true, s .urlaubskasse .arbeitnehmer true,
      s .mvKasse .arbeitnehmer true] =
      [.arbeitsrechtssache 5, .arbeitsrechtssache 5, .arbeitsrechtssache 5, .arbeitsrechtssache 7] ∧
    [s .sonstige .urlaubskasse true, s .arbeitgeber .urlaubskasse false, s .sonstige .arbeitnehmer true, s .arbeitnehmer .sonstige true,
      s .mvKasse .arbeitnehmer false, s .arbeitnehmer .arbeitnehmer false] =
      [.nichtModelliert, .nichtModelliert, .nichtModelliert, .nichtModelliert, .nichtModelliert, .nichtModelliert] ∧
    [Einordnung.arbeitsrechtssache 2, .arbeitsrechtssache 4, .arbeitsrechtssache 6, .arbeitsrechtssache 8, .nichtModelliert].map
      (fun e => zustaendig e ⟨1, 2, 3, 4, 5, 6, 7⟩ 1) = [none, none, none, none, none] := by decide

/-! ## Alle Ziffern des § 50 und die Gerichtsstände des § 4 -/

/-- Die Tatbestände des § 50. Die Parteien und Gegenstände sind mit dem Namen gemeint; die Bedingungen, die die Ziffer noch nennt,
    stehen als Parameter dabei. -/
inductive Tatbestand where
  /-- Z 1: Arbeitgeber und Arbeitnehmer im Zusammenhang mit dem Arbeitsverhältnis oder mit dessen Anbahnung. -/
  | z1
  /-- Z 2: gegen Mitglieder von Organen der Arbeitnehmerschaft oder den Betriebsratsfonds; `abs2`: Streit nach Abs 2. -/
  | z2 (abs2 : Bool)
  | z3
  /-- Z 4: Einrichtung für Ruhe- und Versorgungsgenüsse; `traeger`: sie ist Sozialversicherungsträger. -/
  | z4 (traeger : Bool)
  /-- Z 5: Urlaubskasse; `verfahren25`: Verfahren nach § 25 BUAG. -/
  | z5 (verfahren25 : Bool)
  | z5a | z6 | z7 | z8 | z9
  /-- Abs 2: Rechte oder Rechtsverhältnisse aus dem II. oder V. bis VIII. Teil des ArbVG oder gleichartigen Vorschriften. -/
  | abs2
  deriving DecidableEq, Repr

/-- Der Tag, ab dem das Modell eine Ziffer rechnet, deren Wortlaut nicht von Anfang an galt: § 98 Abs 3 (Z 5a), Abs 11 (Z 6 und 7),
    Abs 15 (Z 8), Abs 30 (Z 9). `none`: kein späterer Tag. -/
def stichtag50 : Tatbestand → Option Datum
  | .z5a => some ⟨1996, 5, 1⟩
  | .z6 | .z7 => some ⟨2003, 1, 1⟩
  | .z8 => some ⟨2006, 1, 1⟩
  | .z9 => some ⟨2017, 1, 1⟩
  | _ => none

/-- Liegt der Tag vor dem Stichtag der Ziffer? -/
def vorStichtag (tag : Datum) (t : Tatbestand) : Bool :=
  match stichtag50 t with
  | some s => Datum.lt tag s
  | none => false

/-- Die Antworten auf ‚Arbeitsrechtssache?‘. -/
inductive Rechtssache50 where
  | nachAbs1
  /-- Arbeitsrechtssache nach Abs 2, auch wenn eine Ziffer des Abs 1 sie ausnimmt (Z 2). -/
  | ueberAbs2
  | keine
  /-- Für diesen Tag ist die Fassung nicht gelesen. -/
  | offen
  deriving DecidableEq, Repr

/-- § 50: Ist es eine Arbeitsrechtssache? Die Ziffern des Abs 1 setzen eine bürgerliche Rechtsstreitigkeit voraus (RS0086019);
    Abs 2 nennt diese Voraussetzung nicht. Ein Streit der Z 2, der unter Abs 2 fällt, ist Arbeitsrechtssache über Abs 2. `tag` ist der
    Tag, für den gefragt wird.
    * @key 10000813/p50/abs1/satz1
    * @key 10000813/p50/abs1/z1
    * @key 10000813/p50/abs1/z2
    * @key 10000813/p50/abs1/z3
    * @key 10000813/p50/abs1/z4
    * @key 10000813/p50/abs1/z5
    * @key 10000813/p50/abs1/z5a
    * @key 10000813/p50/abs1/z6
    * @key 10000813/p50/abs1/z7
    * @key 10000813/p50/abs1/z8
    * @key 10000813/p50/abs1/z9
    * @key 10000813/p50/abs2 -/
def arbeitsrechtssache50 (tag : Datum) (buergerlich : Bool) (t : Tatbestand) : Rechtssache50 :=
  if vorStichtag tag t then .offen
  else match t with
    | .abs2 | .z2 true => .ueberAbs2
    | .z4 true | .z5 true => .keine
    | _ => if buergerlich then .nachAbs1 else .keine

/-- Die Gerichtsstände des § 4 Abs 1. -/
inductive Sprengelgrund where
  | wohnsitzArbeitnehmer | unternehmenssitz | arbeitsort | zahlungsort
  | sitzJuristischePerson | auszahlungsortRuhegenuss | wohnsitzKlaeger | sitzKasse | sitzGesundheitskasse
  deriving DecidableEq, Repr

/-- § 4 Abs 1: die Gerichtsstände je Ziffer. Der erste Teil des Ergebnisses heißt ‚nur‘: `false`, wenn sie ‚auch‘ neben dem
    allgemeinen Gerichtsstand gelten (Z 1 bis 3), `true`, wenn nur sie gelten (Z 4 bis 8). `none`: § 4 Abs 1 nennt keinen (Z 9 und
    Abs 2, auch Z 2 unter Abs 2 sowie die ausgenommenen Fälle der Z 4 und 5), oder die Ziffer galt am `tag` noch nicht.
    * @key 10000813/p4/abs1/z1
    * @key 10000813/p4/abs1/z1/lita
    * @key 10000813/p4/abs1/z1/litb
    * @key 10000813/p4/abs1/z1/litc
    * @key 10000813/p4/abs1/z1/litd
    * @key 10000813/p4/abs1/z2
    * @key 10000813/p4/abs1/z2/lita
    * @key 10000813/p4/abs1/z2/litb
    * @key 10000813/p4/abs1/z2/litc
    * @key 10000813/p4/abs1/z3
    * @key 10000813/p4/abs1/z3/lita
    * @key 10000813/p4/abs1/z3/litb
    * @key 10000813/p4/abs1/z4
    * @key 10000813/p4/abs1/z4/lita
    * @key 10000813/p4/abs1/z4/litb
    * @key 10000813/p4/abs1/satz1 -/
def gerichtsstaende4 (tag : Datum) (t : Tatbestand) : Option (Bool × List Sprengelgrund) :=
  if vorStichtag tag t then none
  else match t with
    | .z1 | .z2 false | .z3 => some (false, [.wohnsitzArbeitnehmer, .unternehmenssitz, .arbeitsort, .zahlungsort])
    | .z4 false => some (true, [.sitzJuristischePerson, .auszahlungsortRuhegenuss, .wohnsitzKlaeger])
    | .z5 false | .z5a | .z6 | .z7 => some (true, [.sitzKasse, .wohnsitzKlaeger])
    | .z8 => some (true, [.sitzGesundheitskasse, .wohnsitzArbeitnehmer])
    | .z2 true | .z4 true | .z5 true | .z9 | .abs2 => none

/-- § 4 Abs 1 Z 1 lit e ist auf Sachverhalte ab diesem Tag anzuwenden (§ 98 Abs 8). -/
def litEAb : Datum := ⟨2000, 1, 1⟩

/-- § 4 Abs 1 Z 1 lit e: Kann auch am Arbeitsort in Österreich geklagt werden? Bei Entsendung oder Überlassung aus einem EWR-Staat
    für Ansprüche aus der Zeit der Arbeit in Österreich. `tag` ist der Tag des Sachverhalts; vor 2000 `offen`.
    * @key 10000813/p4/abs1/z1/lite -/
def entsendungsGerichtsstand (tag : Datum) (t : Tatbestand) (entsendungAusEwr anspruchAusArbeitInOesterreich : Bool) : Ausgang :=
  if Datum.lt tag litEAb then .offen
  else if (t = .z1 || t = .z3 || t = .z2 false) && entsendungAusEwr && anspruchAusArbeitInOesterreich then .besteht else .nichtGeregelt

/-- § 4 Abs 2: Besteht das Wahlrecht auch, wenn eine Person nach § 52 den Streit führt? Ja, wo Abs 1 ein Wahlrecht gibt; sonst sagt
    Abs 2 nichts. Vor dem Stichtag der Ziffer `offen`.
    * @key 10000813/p4/abs2 -/
def wahlrechtBeiPersonNach52 (tag : Datum) (t : Tatbestand) : Ausgang :=
  if vorStichtag tag t then .offen
  else if (gerichtsstaende4 tag t).isSome then .besteht else .nichtGeregelt

/-- Ein Tag, an dem alle Ziffern schon galten. -/
def musterTag : Datum := ⟨2027, 1, 15⟩

/-- **Befund (Abs 2, `asgg_alle_ziffern50`):** Ein Streit der Z 2, der sich aus der Betriebsverfassung ergibt, bleibt Arbeitsrechtssache,
    über Abs 2. -/
theorem asgg_alle_ziffern50 :
    [Tatbestand.z1, .z2 false, .z3, .z4 false, .z5 false, .z5a, .z6, .z7, .z8, .z9].map (arbeitsrechtssache50 musterTag true) =
      [.nachAbs1, .nachAbs1, .nachAbs1, .nachAbs1, .nachAbs1, .nachAbs1, .nachAbs1, .nachAbs1, .nachAbs1, .nachAbs1] ∧
    [Tatbestand.abs2, .z2 true, .z4 true, .z5 true].map (arbeitsrechtssache50 musterTag true) = [.ueberAbs2, .ueberAbs2, .keine, .keine] ∧
    arbeitsrechtssache50 musterTag false .z1 = .keine ∧ arbeitsrechtssache50 musterTag false .abs2 = .ueberAbs2 ∧
    arbeitsrechtssache50 musterTag false (.z2 true) = .ueberAbs2 := by decide

/-- **Satz (Stichtage der Ziffern):** Vor dem Tag, ab dem eine Ziffer gilt, ist die Antwort offen, ab ihm die der Ziffer. -/
theorem asgg_stichtage50 :
    [(Tatbestand.z5a, (⟨1996, 4, 30⟩ : Datum)), (.z6, ⟨2002, 12, 31⟩), (.z7, ⟨2002, 12, 31⟩), (.z8, ⟨2005, 12, 31⟩), (.z9, ⟨2016, 12, 31⟩)].map
      (fun x => arbeitsrechtssache50 x.2 true x.1) = [.offen, .offen, .offen, .offen, .offen] ∧
    [(Tatbestand.z5a, (⟨1996, 5, 1⟩ : Datum)), (.z6, ⟨2003, 1, 1⟩), (.z7, ⟨2003, 1, 1⟩), (.z8, ⟨2006, 1, 1⟩), (.z9, ⟨2017, 1, 1⟩)].map
      (fun x => arbeitsrechtssache50 x.2 true x.1) = [.nachAbs1, .nachAbs1, .nachAbs1, .nachAbs1, .nachAbs1] ∧
    arbeitsrechtssache50 ⟨1990, 1, 1⟩ true .z1 = .nachAbs1 ∧ gerichtsstaende4 ⟨2002, 12, 31⟩ .z6 = none ∧
    (gerichtsstaende4 ⟨2003, 1, 1⟩ .z6).map (·.2) = some [.sitzKasse, .wohnsitzKlaeger] ∧
    entsendungsGerichtsstand ⟨1999, 12, 31⟩ .z1 true true = .offen ∧ entsendungsGerichtsstand ⟨2000, 1, 1⟩ .z1 true true = .besteht ∧
    wahlrechtBeiPersonNach52 ⟨2002, 12, 31⟩ .z6 = .offen := by decide

/-- **Satz (Gerichtsstände):** Vier Wahlgerichtsstände bei Z 1 bis 3 neben dem allgemeinen, sonst ausschließlich; Z 9, Abs 2 und die
    ausgenommenen Fälle haben keinen; bei Entsendung zusätzlich der Arbeitsort; das Wahlrecht auch für Personen nach § 52. -/
theorem asgg_gerichtsstaende4 :
    (gerichtsstaende4 musterTag .z1).map (fun x => (x.1, x.2.length)) = some (false, 4) ∧
    (gerichtsstaende4 musterTag .z3).map (·.1) = some false ∧
    (gerichtsstaende4 musterTag (.z4 false)).map (fun x => (x.1, x.2.length)) = some (true, 3) ∧
    (gerichtsstaende4 musterTag .z7).map (fun x => (x.1, x.2.length)) = some (true, 2) ∧
    (gerichtsstaende4 musterTag (.z5 false)).map (·.1) = some true ∧
    (gerichtsstaende4 musterTag .z8).map (fun x => (x.1, x.2)) = some (true, [.sitzGesundheitskasse, .wohnsitzArbeitnehmer]) ∧
    [Tatbestand.z2 true, .z4 true, .z5 true, .z9, .abs2].map (gerichtsstaende4 musterTag) = [none, none, none, none, none] ∧
    entsendungsGerichtsstand musterTag .z1 true true = .besteht ∧ entsendungsGerichtsstand musterTag .z1 true false = .nichtGeregelt ∧
    entsendungsGerichtsstand musterTag .z1 false true = .nichtGeregelt ∧
    entsendungsGerichtsstand musterTag .z7 true true = .nichtGeregelt ∧
    wahlrechtBeiPersonNach52 musterTag .z1 = .besteht ∧ wahlrechtBeiPersonNach52 musterTag .z9 = .nichtGeregelt := by decide

/-- **Satz (Listen):** Die Gerichtsstände der Z 1 bis 3 und 4 im Einzelnen; lit e nur bei Z 1 bis 3. -/
theorem asgg_gerichtsstaende4_listen :
    (gerichtsstaende4 musterTag .z1).map (·.2) = some [.wohnsitzArbeitnehmer, .unternehmenssitz, .arbeitsort, .zahlungsort] ∧
    (gerichtsstaende4 musterTag (.z4 false)).map (·.2) = some [.sitzJuristischePerson, .auszahlungsortRuhegenuss, .wohnsitzKlaeger] ∧
    (gerichtsstaende4 musterTag .z5a).map (·.2) = some [.sitzKasse, .wohnsitzKlaeger] ∧
    [Tatbestand.z1, .z2 false, .z2 true, .z3, .z4 false, .z5a, .abs2].map (entsendungsGerichtsstand musterTag · true true) =
      [.besteht, .besteht, .nichtGeregelt, .besteht, .nichtGeregelt, .nichtGeregelt, .nichtGeregelt] := by decide

end AustrianLawLean.DHG.Arbeitsgericht
