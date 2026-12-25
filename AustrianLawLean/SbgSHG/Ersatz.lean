/-!
# Salzburg: Ersatz von Sozialhilfeleistungen (§§ 43 bis 45 Salzburger Sozialhilfegesetz)

Fassung: RIS, Stand 15. Dezember 2026, CC BY 4.0. Salzburger Sozialhilfegesetz (S.SHG, LGBl. Nr. 19/1975, Gesetzesnummer 10000242).
Dokumentnummern: § 43 `LSB40028127` (Fassung ab 1. Juni 2024), § 44 `LSB40009622` (ab 1. Juli 2008), § 45
`LSB40024120` (ab 18. Juli 2020), § 17 `LSB40028717` (ab 1. Jänner 2025), jeweils laut RIS.

Zitate (wörtlich, Auszüge):
* **§ 43 Abs 1 Satz 1:** „Der Sozialhilfeempfänger ist zum Ersatz der für ihn aufgewendeten Kosten verpflichtet, wenn
  nachträglich bekannt wird, dass er zur Zeit der Hilfeleistung hinreichendes Einkommen hatte, auch wenn er über
  dieses zum Zeitpunkt der Entscheidung über den Kostenersatz nicht mehr verfügt.“
* **§ 43 Abs 1 Satz 3:** „Ein entsprechender Kostenersatz darf dabei nur verlangt werden, wenn das nachträglich
  hervorgekommene Einkommen einem Zeitraum zugerechnet werden kann, in dem Sozialhilfe gewährt wurde.“
* **§ 43 Abs 1 Satz 4:** „Der Ersatz darf insoweit nicht verlangt werden, als dadurch der Erfolg der Hilfeleistung
  gefährdet würde.“
* **§ 43 Abs 2 Satz 2:** „Die Erben haften jedoch stets nur bis zur Höhe des Wertes des Nachlasses.“
* **§ 44 Abs 2:** „Der Kostenersatz im Rahmen der Sozialhilfe entfällt: a) für Kinder gegenüber Eltern, b) für Eltern
  gegenüber großjährigen Kindern.“
* **§ 45 Abs 1 Satz 1:** „Die Ersatzansprüche nach den §§ 43 und 44 sind von der Behörde bei der Hilfegewährung nach
  § 17 längstens innerhalb von fünf Jahren nach Ablauf des Kalenderjahres, in dem die Hilfe gewährt worden ist,
  geltend zu machen.“
* **§ 45 Abs 2:** „Die Geltendmachung der Ersatzansprüche gegenüber unterhaltspflichtigen Personen darf die
  wirtschaftliche Existenz der Ersatzpflichtigen und den Unterhalt der Angehörigen sowie des Lebensgefährten nicht
  gefährden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Geltungsbeginn

Die zitierten §§ 43 und 45 gelten in dieser Fassung seit 1. Juni 2024 (§ 43) und 18. Juli 2020 (§ 45); die Funktionen dieses Moduls
rechnen mit Jahreszahlen und prüfen das nicht. Frühere Fassungen und die Wahl nach dem Datum stehen in `SbgSHG.Ansprueche`.

## Rechtsprechung

Abgefragt (15. 12. 2026, RIS): `judikatur "Sozialhilfe Kostenersatz Verjährung" --gericht Vwgh` (0 Treffer), `judikatur "Sozialhilfe Ersatzanspruch Erben" --gericht Justiz` (0 Treffer), `judikatur "Sozialhilfe Kostenersatz Erben Nachlass" --gericht Lvwg` (0 Treffer), `judikatur "Sozialhilfe" --gericht Vwgh` (72 Treffer, davon 10 gezeigt). Unter den gezeigten Treffern ist ein Rechtssatz zum Kostenersatz, der die Ländervereinbarung über den Kostenersatz in Angelegenheiten der Sozialhilfe betrifft (VwGH Ra 2019/10/0085, ECLI:AT:VWGH:2021:RA2019100085.L01). Er betrifft den Kostenausgleich zwischen den Ländern und nicht die Fristen oder Ausnahmen dieses Gesetzes; er ist deshalb kein Rechtssatz zu den hier modellierten Regeln.
Die Regeln selbst sind Wortlaut; eine Auslegung ist hier nicht behauptet.

## Befunde

* **Fünfjahresfrist bei der Hilfegewährung nach § 17, sonst `offen` (`frist_grenze_heim`, `ausserhalb_heim_offen`,
  `lesarten_ausserhalb_heim`):** § 45 Abs 1 Satz 1 nennt die Frist „bei der Hilfegewährung nach § 17“ (Unterbringung in Anstalten
  oder Heimen). Für diese Hilfe ist die Frist Wortlaut. Ob sie für andere Hilfen nicht gilt (Umkehrschluss: ‚nur dort‘) oder ob
  ‚bei der Hilfegewährung nach § 17‘ nur die zuständige Stelle meint und die Frist für alle Ersatzansprüche gilt, sagt der Text nicht;
  das Modell entscheidet das nicht und gibt außerhalb von § 17 `Fristlage.offen`. Die zwei Lesarten sind als `geltendmachungsfristEng`
  (keine Frist) und `geltendmachungsfristWeit` (Frist für jede Hilfe) ausgeführt, `lesarten_ausserhalb_heim` zeigt, dass sie
  verschieden ausgehen.
* **Eine noch offene Frist war in jedem früheren Jahr offen (`frist_frueher_nie_spaeter`):** Ist die Frist im Jahr `k` noch offen,
  war sie es in jedem früheren Jahr `k'` ebenfalls (auch vor dem Hilfejahr, die Rechnung kennt dort keine Einschränkung). Das ist
  eine Monotonie der Rechnung `jahrGeltend ≤ jahrHilfe + 5`, kein Satz des Gesetzes über Fristbeginn oder Rückwirkung.
* **Kinder und Eltern (`kostenersatz_entfaellt_eltern_kind`):** Der Kostenersatz entfällt nach § 44 Abs 2 lit a für Kinder gegenüber Eltern
  (Lesart der Richtung: wer Ersatz leisten soll, ist das Kind; mit vertauschten Rollen ginge es anders aus,
  `richtung_ist_lesart`) und nach lit b für Eltern, wenn das Kind großjährig ist
  (`kostenersatz_entfaellt_eltern_grenze`). Für alle anderen Verhältnisse entfällt er nach Abs 2 nicht; ob er sonst besteht, ist hier nicht
  entschieden.
* **Zeitraum der Hilfe (`zurechenbar_grenze`):** Als Monatsintervall gerechnet (`einkommenImHilfezeitraum`), liegt Einkommen von außerhalb
  des Hilfezeitraums nicht darin. Das ist nur eine der Voraussetzungen des Ersatzes (`voraussetzungenErfuellt` nennt alle modellierten);
  der Satz beweist die Intervallgrenzen, nicht schon ‚kein Ersatz‘. ‚Zugerechnet werden kann‘ (§ 43 Abs 1 Satz 3) ist im Text eine
  Wertung; das Modell setzt sie mit ‚liegt im Monatsintervall‘ gleich (Lesart, `zurechenbar_lesart_enger`: ein Einkommen kurz vor dem
  Hilfezeitraum, dem der Text es zurechnen könnte, wäre hier ‚nein‘). ‚Nachträglich bekannt wird‘ (§ 43 Abs 1 Satz 1) ist Eingang
  `nachtraeglichBekannt` von `voraussetzungenErfuellt`; das Modell nimmt einen zusammenhängenden Hilfezeitraum an (bei unterbrochener
  Hilfe sagt der Text nichts).
* **Erbenhaftung nach dem Nachlass (`erbenhaftung_min`):** Die Erben haften höchstens bis zum Nachlasswert und
  höchstens bis zur Höhe der Kosten.

**Annahmen:** Die Frist wird jahresgenau gezählt (Lesart wie in den Nachbarländern: Im fünften Jahr nach dem Hilfejahr
ist die Geltendmachung noch zulässig). Die Monatszählung des § 43 ist Lesart: Ein Einkommensmonat zählt zum Zeitraum,
wenn er zwischen dem ersten und dem letzten Monat der Hilfe liegt. „Insoweit“ in § 43 Abs 1 Satz 4 wird hier als
Ganz-oder-nichts gelesen, siehe „Nicht modelliert“.

## Nicht modelliert

* § 43 Abs 1 Satz 2 (Bemessung nach Kalendermonaten unter Berücksichtigung des zur Zeit der Hilfeleistung zur Verfügung stehenden
  Einkommens): nicht modelliert.
* Die Hemmung und Unterbrechung der Frist (§ 45 Abs 1 Satz 2 verweist auf die §§ 1494 bis 1497 ABGB und auf das
  Parteiengehör nach § 45 Abs 3 AVG) rechnet dieses Modul nicht; `SbgSHG.Ansprueche.fristEnde` nimmt sie als Eingabe.
* Der Begriff „hinreichendes Einkommen“ (§ 43 Abs 1) und der Begriff der „Unterhaltspflicht“ (§ 44 Abs 1); beides geht
  als Tatsache ein, die Schwelle selbst ist nicht im Modell.
* Der Teil „insoweit“ des § 43 Abs 1 Satz 4 (teilweiser Verzicht auf den Ersatz) und die Schutzregel des § 43 Abs 2
  Satz 3 für Eltern, Kinder und Ehegatten als Erben (Abwägung, keine Rechenregel).
* Die Existenzschutzregel des § 45 Abs 2 (Geltendmachung darf die wirtschaftliche Existenz der Ersatzpflichtigen
  nicht gefährden) ist nicht modelliert; die Funktion `voraussetzungenErfuellt` prüft sie nicht.
* Die Ersatzansprüche Dritter gegenüber dem Sozialhilfeträger (§ 47, durch LGBl. Nr. 64/2010 entfallen) und
  § 17 im Einzelnen (Zustimmung, Anstalten); die Frist ist an die Hilfe nach § 17 gebunden, deren Voraussetzungen nicht
  geprüft werden.
* Die Entscheidung im Verwaltungsweg (§ 46) und die Schadenersatzansprüche wegen unrechtmäßigen Bezuges (§ 43 Abs 3).

## Pflegeregress

Seit 1. Jänner 2018 ist der Zugriff auf das Vermögen von in stationären Pflegeeinrichtungen aufgenommenen Personen, deren Angehörigen,
Erben und Geschenknehmern zur Abdeckung der Pflegekosten unzulässig (§§ 330a, 707a Abs 2 ASVG, `NOR40196124`, `NOR40196132`), auch für
ältere Kosten (VwGH Ra 2018/10/0100, OGH RS0132059). `erbenhaftung` rechnet das; die Fristfunktionen sagen nur etwas zur Zeit, nicht
dazu. Einkommen bleibt heranziehbar.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 43 bis 45 S.SHG (Ersatz, Angehörige, Fünfjahresfrist bei Unterbringung) | `frist_grenze_heim`, `frist_frueher_nie_spaeter`, `kostenersatz_entfaellt_eltern_grenze`, `zurechenbar_grenze`

namespace AustrianLawLean.SbgSHG.Ersatz

/-- Ergebnis der Fristprüfung nach § 45 Abs 1. `nichtGeregelt` (nur in der engen Lesart) heißt: Diese Vorschrift setzt für die Hilfe
    keine Frist, andere Vorschriften (etwa zur Verjährung) sind hier nicht modelliert. `offen` heißt: Ob die Frist für die Hilfe
    gilt, lässt der Text offen. Kein Wert bedeutet „verjährt“. -/
inductive Fristlage where
  /-- Die Frist läuft noch. -/
  | laeuft
  /-- Die Frist ist abgelaufen. -/
  | abgelaufen
  /-- Enge Lesart: § 45 Abs 1 setzt für diese Hilfe keine Frist (Umkehrschluss). Nur in `geltendmachungsfristEng`. -/
  | nichtGeregelt
  /-- Ob § 45 Abs 1 für diese Hilfe eine Frist setzt, ist nicht entschieden. -/
  | offen
  deriving DecidableEq, Repr

/-- Verhältnis zwischen der Person, die Hilfe erhält, und der Person, die Ersatz leisten soll (§ 44 Abs 2). -/
inductive Verhaeltnis where
  /-- Kind gegenüber seinen Eltern (§ 44 Abs 2 lit a). -/
  | kindGegenueberEltern
  /-- Eltern gegenüber ihrem Kind (§ 44 Abs 2 lit b, wenn das Kind großjährig ist). -/
  | elternGegenueberKind
  /-- Alle anderen Verhältnisse. -/
  | sonstige
  deriving DecidableEq, Repr

/-- § 45 Abs 1 Satz 1: Fünfjahresfrist für Ersatzansprüche nach den §§ 43 und 44, bei der Hilfegewährung nach § 17.
    `heim` ist die Tatsache, dass die Hilfe nach § 17 gewährt wurde. Jahresgenau: `jahrHilfe` ist das Jahr der Hilfe,
    `jahrGeltend` das Jahr der Geltendmachung. Lesart der Zählung: Im fünften Jahr nach dem Hilfejahr ist noch rechtzeitig.
    **Außerhalb von § 17 ist das Ergebnis `offen`:** Ob die Frist dort nicht gilt (Umkehrschluss, `geltendmachungsfristEng`) oder
    für jede Hilfe gilt (`geltendmachungsfristWeit`), entscheidet der Wortlaut nicht (`lesarten_ausserhalb_heim`). -/
def geltendmachungsfrist (heim : Bool) (jahrHilfe jahrGeltend : Nat) : Fristlage :=
  if heim then
    if jahrGeltend ≤ jahrHilfe + 5 then .laeuft else .abgelaufen
  else
    .offen

/-- Weite Lesart zu § 45 Abs 1: ‚bei der Hilfegewährung nach § 17‘ nennt nur die zuständige Stelle, die Fünfjahresfrist gilt für
    jede Hilfe. -/
def geltendmachungsfristWeit (jahrHilfe jahrGeltend : Nat) : Fristlage :=
  if jahrGeltend ≤ jahrHilfe + 5 then .laeuft else .abgelaufen

/-- Enge Lesart zu § 45 Abs 1 (Umkehrschluss): Die Frist gilt nur bei der Hilfegewährung nach § 17, sonst gibt es nach dieser
    Vorschrift keine (`nichtGeregelt`). -/
def geltendmachungsfristEng (heim : Bool) (jahrHilfe jahrGeltend : Nat) : Fristlage :=
  if heim then geltendmachungsfristWeit jahrHilfe jahrGeltend else .nichtGeregelt

/-- § 44 Abs 2: Der Kostenersatz entfällt für Kinder gegenüber Eltern und für Eltern gegenüber großjährigen Kindern.
    `kindGrossjaehrig` ist eine Tatsache und hat keine Voreinstellung. **Lesart der Richtung:** ‚Kinder gegenüber Eltern‘ heißt hier,
    das Kind soll Ersatz für Hilfe an die Eltern leisten (und umgekehrt bei lit b); mit vertauschten Rollen
    (`kostenersatzEntfaelltGegenlesart`) ginge der Fall verschieden aus (`richtung_ist_lesart`). -/
def kostenersatzEntfaellt (v : Verhaeltnis) (kindGrossjaehrig : Bool) : Bool :=
  match v with
  | .kindGegenueberEltern => true
  | .elternGegenueberKind => kindGrossjaehrig
  | .sonstige => false

/-- Gegenlesart zu `kostenersatzEntfaellt`: die Rollen von lit a und lit b vertauscht (nur zum Vergleich, nicht das Modell). -/
def kostenersatzEntfaelltGegenlesart (v : Verhaeltnis) (kindGrossjaehrig : Bool) : Bool :=
  match v with
  | .kindGegenueberEltern => kindGrossjaehrig
  | .elternGegenueberKind => true
  | .sonstige => false

/-- § 43 Abs 1 Satz 3: Liegt das nachträglich bekannt gewordene Einkommen des Monats `monat` im Zeitraum, in dem Sozialhilfe
    gewährt wurde (Monate `hilfeVon` bis `hilfeBis`, fortlaufende Nummern)? **Lesart:** Der Text sagt ‚zugerechnet werden kann‘ (eine
    Wertung); das Modell setzt sie mit ‚liegt im Monatsintervall‘ gleich (`zurechenbar_lesart_enger`). `true` heißt hier nur ‚im
    Intervall‘, nicht ‚Ersatz zulässig‘. -/
def einkommenImHilfezeitraum (monat hilfeVon hilfeBis : Nat) : Bool :=
  decide (hilfeVon ≤ monat ∧ monat ≤ hilfeBis)

/-- § 43 Abs 2 Satz 2: Die Erben haften nur bis zum Wert des Nachlasses, höchstens bis zur Höhe der Kosten. Bei Pflegekosten in einer
    stationären Pflegeeinrichtung (`pflegekostenStationaer`) ist der Zugriff auf das Vermögen der Erben unzulässig (§ 330a ASVG, seit
    1. Jänner 2018): 0. -/
def erbenhaftung (pflegekostenStationaer : Bool) (nachlass kosten : Nat) : Nat :=
  if pflegekostenStationaer then 0 else min nachlass kosten

/-- § 43 Abs 1 Satz 1, 3 und 4: Die Tatsachen für den Ersatz (Einkommen hinreichend, nachträglich bekannt geworden, dem Hilfezeitraum
    zurechenbar, kein Gefährden des Erfolgs der Hilfe) sind alle erfüllt; `true` heißt ‚alle modellierten Voraussetzungen‘. Die Schwelle
    „hinreichend“ und die Wertung „insoweit“ sind nicht modelliert. -/
def voraussetzungenErfuellt (einkommenHinreichend nachtraeglichBekannt zurechenbar erfolgNichtGefaehrdet : Bool) : Bool :=
  einkommenHinreichend && nachtraeglichBekannt && zurechenbar && erfolgNichtGefaehrdet

/-! ## Beispiele und Sätze -/

/-- § 45 Abs 1 Satz 1: Die Fünfjahresfrist bei Unterbringung, Grenze beidseitig. Hilfe 2020: im Jahr 2025 noch
    rechtzeitig, im Jahr 2026 nicht mehr. -/
theorem frist_grenze_heim :
    geltendmachungsfrist true 2020 2025 = .laeuft ∧
    geltendmachungsfrist true 2020 2026 = .abgelaufen := by
  decide

/-- Außerhalb der Hilfegewährung nach § 17 lässt der Text offen, ob § 45 Abs 1 eine Frist setzt: Das Modell sagt `offen`, für jedes
    Hilfe- und Geltendmachungsjahr. -/
theorem ausserhalb_heim_offen (j k : Nat) :
    geltendmachungsfrist false j k = .offen := by
  simp [geltendmachungsfrist]

/-- Die zwei Lesarten außerhalb von § 17 gehen verschieden aus (deshalb ist `offen` die ehrliche Antwort): Hilfe 2020, Geltendmachung
    2030. Enge Lesart: keine Frist (`nichtGeregelt`); weite Lesart: abgelaufen. Innerhalb von § 17 stimmen beide mit dem Modell überein. -/
theorem lesarten_ausserhalb_heim :
    geltendmachungsfristEng false 2020 2030 = .nichtGeregelt ∧ geltendmachungsfristWeit 2020 2030 = .abgelaufen ∧
    geltendmachungsfrist false 2020 2030 = .offen ∧
    geltendmachungsfristEng true 2020 2030 = geltendmachungsfrist true 2020 2030 ∧
    geltendmachungsfristWeit 2020 2030 = geltendmachungsfrist true 2020 2030 := by
  decide

/-- Die Grenze der weiten Lesart liegt wie die des Modells im fünften Jahr nach dem Hilfejahr (beidseitig): 2020 → 2025 läuft, 2026 abgelaufen;
    ein Jahr vor dem Hilfejahr (`jahrGeltend < jahrHilfe`) läuft die Frist. -/
theorem weite_lesart_grenze :
    geltendmachungsfristWeit 2020 2025 = .laeuft ∧ geltendmachungsfristWeit 2020 2026 = .abgelaufen ∧
    geltendmachungsfristWeit 2020 2024 = .laeuft ∧ geltendmachungsfristWeit 2020 2019 = .laeuft := by
  decide

/-- Beispiel: Eine Hilfe nach § 17 aus dem Jahr 2025 kann 2030 noch, 2031 nicht mehr geltend gemacht werden. -/
example : geltendmachungsfrist true 2025 2030 = .laeuft ∧
    geltendmachungsfrist true 2025 2031 = .abgelaufen := by
  decide

/-- Befund `frist_frueher_nie_spaeter`: Eine im Jahr `k` noch laufende Frist lief in jedem früheren Jahr `k'` (`k' ≤ k`, auch vor dem
    Hilfejahr `j`; die Rechnung kennt dort keine Einschränkung) ebenfalls. Monotonie der Rechnung, kein Satz des Gesetzes. -/
theorem frist_frueher_nie_spaeter (j k k' : Nat) (h : k' ≤ k)
    (hl : geltendmachungsfrist true j k = .laeuft) :
    geltendmachungsfrist true j k' = .laeuft := by
  unfold geltendmachungsfrist at hl ⊢
  simp only [ite_true] at hl ⊢
  by_cases hk : k ≤ j + 5
  · have hk' : k' ≤ j + 5 := by omega
    simp [hk']
  · simp [hk] at hl

/-- § 44 Abs 2 lit a: Kinder sind gegenüber ihren Eltern nicht zum Ersatz heranzuziehen, unabhängig von der
    Volljährigkeit des Kindes (der Parameter `kindGrossjaehrig` gilt nur für lit b). -/
theorem kostenersatz_entfaellt_eltern_kind (g : Bool) :
    kostenersatzEntfaellt .kindGegenueberEltern g = true := by
  rfl

/-- § 44 Abs 2 lit b: Eltern müssen nur bei großjährigen Kindern nicht zahlen. Beide Seiten der Grenze: bei einem
    minderjährigen Kind bleibt der Ersatz; bei einem großjährigen entfällt er. -/
theorem kostenersatz_entfaellt_eltern_grenze :
    kostenersatzEntfaellt .elternGegenueberKind false = false ∧
    kostenersatzEntfaellt .elternGegenueberKind true = true := by
  decide

/-- Beispiel: Für einen sonstigen Unterhaltspflichtigen entfällt der Kostenersatz nach § 44 Abs 2 nicht. -/
example : kostenersatzEntfaellt .sonstige true = false := by decide

/-- Die Richtung in § 44 Abs 2 ist eine Lesart: Beim minderjährigen Kind gegenüber den Eltern entfällt der Ersatz nach dem Modell,
    nach der Gegenlesart nicht; beim minderjährigen Kind als Hilfeempfänger (Eltern ersatzpflichtig) umgekehrt. -/
theorem richtung_ist_lesart :
    kostenersatzEntfaellt .kindGegenueberEltern false = true ∧ kostenersatzEntfaelltGegenlesart .kindGegenueberEltern false = false ∧
    kostenersatzEntfaellt .elternGegenueberKind false = false ∧ kostenersatzEntfaelltGegenlesart .elternGegenueberKind false = true ∧
    kostenersatzEntfaellt .sonstige true = false ∧ kostenersatzEntfaelltGegenlesart .sonstige true = false := by
  decide

/-- § 43 Abs 1 Satz 3: Zurechenbarkeit mit beiden Grenzen. Hilfe von Monat 200 bis 211: Monat 200 und 211 gehören
    noch dazu, Monat 199 und 212 nicht. -/
theorem zurechenbar_grenze :
    einkommenImHilfezeitraum 200 200 211 = true ∧ einkommenImHilfezeitraum 211 200 211 = true ∧
    einkommenImHilfezeitraum 199 200 211 = false ∧ einkommenImHilfezeitraum 212 200 211 = false := by
  decide

/-- Das Intervall ist eine Lesart von ‚zugerechnet werden kann‘: Einkommen des Monats 199, einen Monat vor dem Hilfezeitraum, ist im
    Modell nicht zurechenbar, auch wenn die Behörde es dem Zeitraum zurechnen könnte (Satz 3 sagt ‚kann‘). Der Text lässt diese
    Zurechnung offen; das Modell ist hier enger als der Wortlaut. -/
theorem zurechenbar_lesart_enger :
    einkommenImHilfezeitraum 199 200 211 = false ∧ voraussetzungenErfuellt true true false true = false := by
  decide

/-- § 43 Abs 2 Satz 2: Die Erben haften höchstens bis zum Nachlasswert und höchstens bis zur Höhe der Kosten. -/
theorem erbenhaftung_min (p : Bool) (nachlass kosten : Nat) :
    erbenhaftung p nachlass kosten ≤ nachlass ∧ erbenhaftung p nachlass kosten ≤ kosten := by
  unfold erbenhaftung
  cases p
  · exact ⟨Nat.min_le_left _ _, Nat.min_le_right _ _⟩
  · exact ⟨Nat.zero_le _, Nat.zero_le _⟩

/-- Beispiel: Nachlass 2 000 €, Kosten 7 000 €: die Erben haften bis 2 000 € (200 000 Cent). -/
example : erbenhaftung false 200000 700000 = 200000 := by decide

/-- Beispiel: Nachlass 7 000 €, Kosten 2 000 €: die Erben haften bis zu den Kosten, 2 000 €. -/
example : erbenhaftung false 700000 200000 = 200000 ∧ erbenhaftung true 700000 200000 = 0 := by decide

/-- § 43 Abs 1: Alle drei Tatsachen müssen erfüllt sein. Beispiel: Ist der Erfolg der Hilfe gefährdet, scheidet
    der Ersatz aus, auch wenn das Einkommen hinreichend und zurechenbar war. -/
example : voraussetzungenErfuellt true true true true = true ∧
    voraussetzungenErfuellt true true true false = false := by
  decide

/-- § 43 Abs 1 Satz 1: Wurde das Einkommen nicht nachträglich bekannt, entsteht kein Ersatz nach dieser Vorschrift. -/
example : voraussetzungenErfuellt true false true true = false := by decide

end AustrianLawLean.SbgSHG.Ersatz
