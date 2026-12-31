import AustrianLawLean.Kammern.Disziplinarfristen
import AustrianLawLean.TAeKG.Disziplinar

/-!
# Verfolgungsverjährung und Tilgung der Disziplinarstrafen der Apothekerkammer (§§ 40, 67 ApoKG)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Apothekerkammergesetz 2001 (ApoKG, Gesetzesnummer 20001533), geltende Fassung am 31. Dezember 2026. Dokumentnummern:
§ 40 (`NOR40179682`, Fassung vom 18. Jänner 2016), § 67 (`NOR40023386`, Fassung vom 1. September 2001; das RIS führt dafür keine
spätere Fassung). Frühere Fassungen von § 40 (bis 17. Jänner 2016) sind nicht modelliert; die datierten Funktionen geben dafür `none`.

Zitate (wörtlich, Auszug):
* § 40 Abs 1 Z 3: „innerhalb von zehn Jahren nach der Beendigung eines disziplinären Verhaltens kein Disziplinarerkenntnis gefällt worden ist“
* § 40 Abs 1, Schlussteil (zu allen Punkten davor): „Ist ein zum Tatbestand gehörender Erfolg erst nach Beendigung des disziplinären Verhaltens eingetreten, läuft die Frist erst ab diesem Zeitpunkt.“
* § 67 Abs 4 Z 1: „bei einem schriftlichen Verweis zwei Jahre ab Rechtskraft des Disziplinarerkenntnisses“
* § 67 Abs 4 Z 3: „bei befristeter Entziehung des Rechtes auf Ausbildung von Aspiranten, des aktiven oder passiven Wahlrechtes zur Apothekerkammer oder des Rechtes zur Leitung einer Apotheke fünf Jahre ab Rechtskraft des Disziplinarerkenntnisses“
* § 67 Abs 4 Z 4: „bei Verbot der Ausübung des Apothekerberufes 15 Jahre ab Rechtskraft des Disziplinarerkenntnisses“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Geltungsbeginn

§ 40 gilt in der geltenden Fassung seit 18. Jänner 2016; Abs 5 (Hemmung durch das Ausscheiden) ist dort seit diesem Tag in
Kraft (§ 82 Abs 15 ApoKG). § 67 gilt seit 1. September 2001 (§ 82 Abs 1 ApoKG, Kundmachung). Die datierten Funktionen (`…Am`)
geben für frühere Tage `none`, ebenso für Verfolgungen und Strafen, deren Beginn vor dem Tag der jeweiligen Fassung liegt
(Übergang: § 82 Abs 7 ApoKG, anhängige Verfahren nach dem Apothekerkammergesetz 1947, nur für die Verfahrensbestimmungen).

## Rechtsprechung

Abgefragt am 31. Dezember 2026 im RIS: Justiz, VwGH, VfGH und LVwG zu „Apothekerkammergesetz 2001“ (Rechtssätze und
Entscheidungstexte) und zu „ApoKG“ und „Apothekerkammer“ mit „Disziplinar“ oder „Verjährung“: je 0 Treffer. Der Zwischenspeicher
des Gesetzes enthält keine Entscheidung zu § 40 oder § 67; die Treffer zur Verjährung betreffen das VStG. Die Modelle folgen dem
Wortlaut.

## Fristen des Verfahrens (§ 70 Abs 1 ApoKG)

§ 70 Abs 1 ApoKG erklärt für die Berechnung von Fristen die Bestimmungen der Strafprozessordnung sinngemäß für anwendbar. Die
Verschiebung auf den nächsten Werktag nach § 84 Abs 1 Z 5 StPO ist deshalb die Regel `Regel.zpo126` der Bausteine. Ob sie
die Verjährung nach § 40 und die Tilgung nach § 67 erfasst, ist Lesart (Annahme 2 der Bausteine): zwischen dem rechnerischen und
dem verschobenen Tag gibt das Modell `offen`. § 70 Abs 3 nennt außerdem das AVG sinngemäß; das ist hier nicht gerechnet.

## Befunde

* **Ein Schlussteil, der nur für den Beginn zählt (`beginnMitErfolg`):** Tritt der Erfolg nach der Beendigung ein, beginnt die Frist
  der Z 2 und Z 3 erst dann (Beispiel: Beendigung 1. März 2016, Erfolg 1. Juni 2016; der Einleitungsbeschluss am 1. April 2021 ist
  rechtzeitig, ohne den Schlussteil wäre er es nicht, `z2`).
* **Verweis: zwei Jahre Tilgung, anders als in der Tierärztekammer:** § 67 Abs 4 Z 1 nennt zwei Jahre, § 65 Abs 2 Z 1 TÄKG ein
  Jahr (`AustrianLawLean.TAeKG.Disziplinar.Strafe.jahre`).
* **Wahlrecht- und Ausbildungsentzug mit fünf Jahren, Verbot mit fünfzehn Jahren:** Die Fristen sind nicht die Fristen des TÄKG
  (dort Untersagung zehn Jahre, Streichung fünfzehn Jahre); die Kammergesetze sind nicht gleich gebaut.
* **Hemmung durch die Mitgliedschaft:** Eine Unterbrechung der Mitgliedschaft hemmt nach Abs 2 nur Z 1 und Z 2; nach Abs 5 hemmt
  das Ausscheiden die Verjährung (`verfolgbarApo`: Z 3 nur bei Ausscheiden).

## Annahmen (Lesarten)

(1) Die Fristen rechnen nach den gemeinsamen Bausteinen (`Kammern/Disziplinarfristen`, Annahme 1). (2) Die Verschiebung nach
§ 84 StPO über § 70 Abs 1 ApoKG ist eine Lesart, wie oben. (3) Der Schlussteil gilt, wie sein Wortlaut sagt, für alle Punkte davor.
Für Z 1 ist der Beginn die Kenntnis des Disziplinaranwalts, die hier als Eingabe steht; ob der Schlussteil auch den Beginn der Z 1
verschiebt, ist eine Lesart, die das Modell nicht trifft (Z 1 läuft ab der Kenntnis). (4) Die Hemmung ist eine Zahl von Tagen, die der
Aufrufer aus den Verfahren und den Zeiten der Mitgliedschaft ermittelt. (5) Abs 5 (Ausscheiden) gilt nach seinem Wortlaut für „die
Verjährung“; das Modell wendet das auch auf Z 3 an. Gegenlesart: Abs 2 Satz 2 nennt nur Z 1 und Z 2 für die Unterbrechung der
Mitgliedschaft, und Abs 5 könnte auf Z 1 und Z 2 beschränkt sein. Wo beide Lesarten verschieden ausgehen, ist die Antwort in
`verfolgbarApo` die mit dem Ausscheiden. (6) Jede Strafe ist eine Verurteilung (siehe TÄKG-Modul, Annahme 4). Fehlt der Beginn einer
Geldstrafe, ist das Ende `none`. (7) COVID-19 (22. März bis 30. April 2020): nicht geprüft, offen (Annahme 5 der Bausteine).

## Nicht modelliert

* § 40 Abs 3: Ist die strafrechtliche Verjährungsfrist länger als die Fristen der Z 2 und Z 3, tritt sie an deren Stelle (eigene
  Eingabe, folgt mit dem StGB). `verfolgbarApo` gilt deshalb nur, wenn diese Frist nicht eingreift.
* § 40 Abs 4: Wiederholt sich das Vergehen innerhalb der Frist, bleibt die Verfolgung bis zum Ende der späteren Frist zulässig.
* § 41 Abs 2: Strafen können nebeneinander verhängt werden. Das Modell kennt keine Verknüpfung zu einem einzigen Erkenntnis (Annahme 6).
* § 41 Strafarten und Höchstbeträge; § 67 Abs 3: der Feststellungsantrag beim Disziplinarrat; § 67 Abs 2: Verwertungsverbot getilgter
  Strafen (als Hinweis, nicht als Frist).
* § 41 Z 3 (dauernde Entziehung, Wahlrecht, Ausbildung, Leitung): § 67 Abs 4 nennt dafür keine Tilgungsfrist; die Strafart fehlt
  im Modell, und die gemeinsame Tilgung nach Abs 5 ist für sie nicht berechnet.
* Frühere Fassung von § 40 (bis 17. Jänner 2016).

## Lean

Die gemeinsamen Bausteine stehen in `AustrianLawLean.Kammern.Disziplinarfristen`; hier stehen nur die Fristen des ApoKG.
-/

-- Modultabelle: §§ 40 und 67 ApoKG (Verjährung, Tilgung der Disziplinarstrafen) | `verfolgbarApo`, `getilgtAm`

namespace AustrianLawLean.ApoKG.Disziplinar

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Kammern.Disziplinarfristen

/-- § 40 gilt seit dem 18. Jänner 2016 in der geltenden Fassung. -/
def fassungVerjaehrungAb : Datum := ⟨2016, 1, 18⟩

/-- § 67 gilt seit dem 1. September 2001 in der geltenden Fassung. -/
def fassungTilgungAb : Datum := ⟨2001, 9, 1⟩

/-- Die Verschiebungsregel: § 84 Abs 1 Z 5 StPO über § 70 Abs 1 ApoKG (Annahme 2). -/
def regel : Fristende.Regel := .zpo126

/-! ## Verfolgungsverjährung (§ 40 Abs 1 bis 5) -/

/-- § 40 Abs 1 Z 1: Frist ein Jahr ab Kenntnis des Disziplinaranwalts; die Hemmung steht in `hemmung`. -/
def z1 (kenntnis : Datum) (hemmung : Nat) (verfolgung : Option Datum) (heute : Datum) : Wertung :=
  rechtzeitig regel (fristEnde kenntnis 1 hemmung) verfolgung heute

/-- § 40 Abs 1 Z 2: Frist fünf Jahre ab der Beendigung, mit dem Schlussteil ab einem späteren Erfolg (`beginn`). -/
def z2 (beginn : Datum) (hemmung : Nat) (einleitung : Option Datum) (heute : Datum) : Wertung :=
  rechtzeitig regel (fristEnde beginn 5 hemmung) einleitung heute

/-- § 40 Abs 1 Z 3: Frist zehn Jahre ab der Beendigung (mit dem Schlussteil); das Ereignis ist das Disziplinarerkenntnis. -/
def z3 (beginn : Datum) (hemmung : Nat) (erkenntnis : Option Datum) (heute : Datum) : Wertung :=
  rechtzeitig regel (fristEnde beginn 10 hemmung) erkenntnis heute

/-- § 40 Abs 1 bis 5: Die Verfolgung ist ausgeschlossen, wenn Z 1, Z 2 oder Z 3 eintritt; verfolgbar nur, wenn alle drei Fristen
    halten. Die Hemmung `verfahren` gilt für alle drei; `mitgliedschaft` (Unterbrechung) hemmt Z 1 und Z 2 (Abs 2). Z 3 hemmt
    die Mitgliedschaftszeit nur, wenn das Mitglied ausgeschieden ist (Abs 5; Lesart, Annahme 5). Nicht berücksichtigt sind die
    Fälle des Abs 3 und 4 (siehe Nicht modelliert). -/
def verfolgbarApo (kenntnis beendigung : Datum) (erfolg : Option Datum) (verfahren mitgliedschaft : Nat)
    (ausgeschieden : Bool) (verfolgung einleitung erkenntnis : Option Datum) (heute : Datum) : Wertung :=
  let beginn := beginnMitErfolg beendigung erfolg
  let h12 := verfahren + mitgliedschaft
  let h3 := verfahren + (if ausgeschieden then mitgliedschaft else 0)
  Wertung.und (Wertung.und (z1 kenntnis h12 verfolgung heute) (z2 beginn h12 einleitung heute))
    (z3 beginn h3 erkenntnis heute)

/-- Die Antwort zur Verfolgung für den Tag `stichtag`; `none`, wenn Kenntnis oder Beendigung vor dem 18. Jänner 2016 liegen
    oder der Stichtag davor liegt (Übergang, siehe Kopf). -/
def verfolgbarAm (stichtag kenntnis beendigung : Datum) (erfolg : Option Datum) (verfahren mitgliedschaft : Nat)
    (ausgeschieden : Bool) (verfolgung einleitung erkenntnis : Option Datum) (heute : Datum) : Option Wertung :=
  if Datum.le fassungVerjaehrungAb kenntnis && Datum.le fassungVerjaehrungAb beendigung then
    inFassung fassungVerjaehrungAb stichtag
      (verfolgbarApo kenntnis beendigung erfolg verfahren mitgliedschaft ausgeschieden verfolgung einleitung erkenntnis heute)
  else none

/-- Beispiel (Schlussteil): Beendigung am 1. März 2016, Einleitungsbeschluss am 1. April 2021. Ohne Erfolg nach der Beendigung
    endet die Z 2 am 1. März 2021, der Beschluss ist zu spät. -/
example : z2 ⟨2016, 3, 1⟩ 0 (some ⟨2021, 4, 1⟩) ⟨2021, 4, 1⟩ = .nein := by decide +kernel

/-- Beispiel (Schlussteil): Tritt der Erfolg am 1. Juni 2016 ein, beginnt die Z 2 erst dann, und der Beschluss vom 1. April 2021
    ist rechtzeitig. -/
example : z2 (beginnMitErfolg ⟨2016, 3, 1⟩ (some ⟨2016, 6, 1⟩)) 0 (some ⟨2021, 4, 1⟩) ⟨2021, 4, 1⟩ = .ja := by decide +kernel

/-- Beispiel (Wochenende): Das Ende der Z 3 fällt auf den Sonntag, 1. März 2026; am Montag, 2. März, ist die Antwort `offen`. -/
example : z3 ⟨2016, 3, 1⟩ 0 none ⟨2026, 3, 2⟩ = .offen := by decide +kernel

/-- Beispiel (Hemmung): Ohne Hemmung wäre die Z 1 am 3. März 2027 verstrichen; mit 30 Hemmungstagen endet sie am 2. April 2027. -/
example : z1 ⟨2026, 3, 3⟩ 30 (some ⟨2027, 4, 2⟩) ⟨2027, 4, 2⟩ = .ja := by decide +kernel

/-- Beispiel (Hemmung Z 3): Beendigung am 1. März 2016, Erkenntnis am 1. Juni 2026, 200 Tage Unterbrechung der Mitgliedschaft.
    Scheidet das Mitglied aus (Abs 5), hemmt das auch die Z 3, und das Erkenntnis ist rechtzeitig. Ohne Ausscheiden endet
    die Z 3 am Sonntag, 1. März 2026 (verschoben: Montag, 2. März); das Erkenntnis am 1. Juni 2026 ist zu spät: `nein`. -/
example : verfolgbarApo ⟨2016, 3, 1⟩ ⟨2016, 3, 1⟩ none 0 200 true (some ⟨2016, 6, 1⟩) (some ⟨2016, 6, 1⟩)
    (some ⟨2026, 6, 1⟩) ⟨2026, 6, 1⟩ = .ja := by
  decide +kernel

example : verfolgbarApo ⟨2016, 3, 1⟩ ⟨2016, 3, 1⟩ none 0 200 false (some ⟨2016, 6, 1⟩) (some ⟨2016, 6, 1⟩)
    (some ⟨2026, 6, 1⟩) ⟨2026, 6, 1⟩ = .nein := by
  decide +kernel

/-- Beispiel: Vor dem 18. Jänner 2016 gibt es keine Antwort. -/
example : verfolgbarAm ⟨2016, 1, 17⟩ ⟨2016, 1, 1⟩ ⟨2016, 1, 1⟩ none 0 0 false none none none ⟨2016, 1, 17⟩ = none := by
  decide +kernel

/-! ## Tilgung der Disziplinarstrafen (§ 67 Abs 4 und 5) -/

/-- Die Disziplinarstrafen nach § 41 ApoKG, soweit § 67 Abs 4 sie als Tilgungsfrist nennt. -/
inductive Strafe where
  /-- Schriftlicher Verweis: Tilgung nach zwei Jahren (§ 67 Abs 4 Z 1). -/
  | verweis
  /-- Geldstrafe: Tilgung nach fünf Jahren ab vollständiger Zahlung (§ 67 Abs 4 Z 2). -/
  | geldstrafe
  /-- Befristete Entziehung von Ausbildungsrecht, Wahlrecht oder Leitungsrecht: fünf Jahre (§ 67 Abs 4 Z 3). -/
  | entziehung
  /-- Verbot der Ausübung des Apothekerberufs: fünfzehn Jahre (§ 67 Abs 4 Z 4). -/
  | verbot
  deriving DecidableEq, Repr

/-- Die Tilgungsfrist in Jahren nach § 67 Abs 4 Z 1 bis 4. -/
def Strafe.jahre : Strafe → Nat
  | .verweis => 2
  | .geldstrafe => 5
  | .entziehung => 5
  | .verbot => 15

/-- Rechnerisches Tilgungsende der unge tilgten Strafen (§ 67 Abs 4 und 5); der Beginn ist die Rechtskraft, bei einer Geldstrafe
    die vollständige Zahlung oder die Feststellung der Uneinbringlichkeit. `none`, wenn ein Beginn fehlt. -/
def tilgungsEndeApo (strafen : List (Strafe × Option Datum)) : Option Datum :=
  tilgungsEnde Strafe.jahre strafen

/-- Die Tilgung am Tag `tag`; `none`, wenn der Stichtag vor dem 1. September 2001 liegt oder eine Strafe davor rechtskräftig
    wurde (Übergang, siehe Kopf). -/
def getilgtAm (stichtag tag : Datum) (strafen : List (Strafe × Option Datum)) : Option Wertung :=
  if strafen.all (fun sb => match sb.2 with | some d => Datum.le fassungTilgungAb d | none => false)
      && Datum.le fassungTilgungAb stichtag then
    (tilgungsEndeApo strafen).map (fun e => getilgt regel e tag)
  else none

/-- Beispiel: Ein Verweis, rechtskräftig am 6. September 2021 (Montag), ist am 6. September 2023 noch nicht getilgt. -/
example : getilgtAm ⟨2026, 1, 1⟩ ⟨2023, 9, 6⟩ [(.verweis, some ⟨2021, 9, 6⟩)] = some .nein := by decide +kernel

/-- Beispiel: Am 8. September 2023 (Freitag) ist der Verweis getilgt. -/
example : getilgtAm ⟨2026, 1, 1⟩ ⟨2023, 9, 8⟩ [(.verweis, some ⟨2021, 9, 6⟩)] = some .ja := by decide +kernel

/-- Beispiel: Die Verbotsfrist ist fünfzehn Jahre. -/
example : tilgungsEndeApo [(.verbot, some ⟨2020, 5, 4⟩)] = some ⟨2035, 5, 4⟩ := by decide +kernel

/-- Beispiel (Abs 5): Ein Verweis und ein Verbot zusammen: das späteste Einzelende 2035 plus zwei Jahre. -/
example : tilgungsEndeApo [(.verweis, some ⟨2020, 5, 4⟩), (.verbot, some ⟨2020, 5, 4⟩)] = some ⟨2037, 5, 4⟩ := by decide +kernel

/-- Beispiel: Fällt das Ende des Verbots auf Samstag, 5. Mai 2035, wird es auf Montag, 7. Mai, verschoben: am 6. Mai ist die
    Tilgung `offen`, am 8. Mai `ja`. -/
example : getilgtAm ⟨2036, 1, 1⟩ ⟨2035, 5, 6⟩ [(.verbot, some ⟨2020, 5, 5⟩)] = some .offen := by decide +kernel
example : getilgtAm ⟨2036, 1, 1⟩ ⟨2035, 5, 8⟩ [(.verbot, some ⟨2020, 5, 5⟩)] = some .ja := by decide +kernel

/-- Beispiel: Vor dem 1. September 2001 gibt es keine Antwort. -/
example : getilgtAm ⟨2001, 8, 31⟩ ⟨2023, 9, 8⟩ [(.verweis, some ⟨2021, 9, 6⟩)] = none := by decide +kernel

/-- Beispiel: Fehlt der Zahlungstag einer Geldstrafe, ist das Tilgungsende insgesamt `none`. -/
example : tilgungsEndeApo [(.geldstrafe, none), (.verweis, some ⟨2020, 5, 4⟩)] = none := by decide +kernel

/-- Verweis: die Apothekerkammer tilgt nach zwei Jahren, die Tierärztekammer nach einem (§ 65 Abs 2 Z 1 TÄKG). Konstantenvergleich, ausgewiesen. -/
theorem apo_verweis_tilgung_laenger_als_takg :
    AustrianLawLean.TAeKG.Disziplinar.Strafe.jahre .verweis < Strafe.jahre .verweis := by decide +kernel

end AustrianLawLean.ApoKG.Disziplinar
