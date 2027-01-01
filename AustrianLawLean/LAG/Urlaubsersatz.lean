import AustrianLawLean.UrlG.Ersatzleistung
import AustrianLawLean.LAG.Urlaub

/-!
# Landarbeitsgesetz 2021: Ersatzleistung für Urlaub bei Beendigung (§ 105 LAG)

Fassung: RIS, geltende Fassung am 9. Dezember 2026, Landarbeitsgesetz 2021 (LAG, Gesetzesnummer `20011524`) § 105 (`NOR40247602`), CC BY 4.0. Die Fassung vom 1. Jänner 2027
ist gleich; eine kundgemachte künftige Fassung gibt es nicht. Das LAG ist kein Grundsatzgesetz (Begründung im Dateikopf von `LAG.Arbeitszeit`).

Zitate:
* **§ 105 Abs 1 LAG:** „Der Arbeitnehmerin bzw. dem Arbeitnehmer gebührt für das Urlaubsjahr, in dem das Arbeitsverhältnis endet, zum Zeitpunkt der
  Beendigung des Arbeitsverhältnisses eine Ersatzleistung als Abgeltung für den der Dauer der Dienstzeit in diesem Urlaubsjahr im Verhältnis zum
  gesamten Urlaubsjahr entsprechenden Urlaub. Bereits verbrauchter Jahresurlaub ist auf das aliquote Urlaubsausmaß anzurechnen. Urlaubsentgelt für
  einen über das aliquote Ausmaß hinaus verbrauchten Jahresurlaub ist nicht rückzuerstatten, außer bei Beendigung des Arbeitsverhältnisses durch 1.
  unberechtigten vorzeitigen Austritt oder 2. verschuldete Entlassung. Der Erstattungsbetrag hat dem für den zu viel verbrauchten Urlaub zum
  Zeitpunkt des Urlaubsverbrauchs erhaltenen Urlaubsentgelt zu entsprechen.“
* **§ 105 Abs 2 LAG:** „Abweichend von Abs. 1 gebührt im Fall eines unberechtigten vorzeitigen Austritts keine Ersatzleistung für die fünfte und sechste
  Woche des Anspruchs auf Urlaub aus dem laufenden Urlaubsjahr.“
* **§ 105 Abs 3 LAG:** „Für nicht verbrauchten Urlaub aus vorangegangenen Urlaubsjahren gebührt anstelle des noch ausständigen Urlaubsentgelts eine
  Ersatzleistung in vollem Ausmaß des noch ausständigen Urlaubsentgelts, soweit der Urlaubsanspruch noch nicht verjährt ist.“
* **§ 105 Abs 5 LAG:** „Bei Tod der Arbeitnehmerin bzw. des Arbeitnehmers gebührt die Ersatzleistung im Sinne der Abs. 1, 3 und 4 den gesetzlichen
  Erben, zu deren Erhaltung die Erblasserin bzw. der Erblasser gesetzlich verpflichtet war.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur "LAG"` (Justiz): keine Entscheidung zu § 105 LAG 2021. Die Rechtsprechung zu § 10 UrlG (RS0133974, RS0134421; siehe
`UrlG.Ersatzleistung`) betrifft das UrlG; ob sie für § 105 LAG gilt, ist offen (Analogie, nicht modelliert). Der Rechtssatz RS0063938 (OGH, 4 Ob 72/82, 1982) nennt
„§ 68 Abs 2 LAG“ neben § 9 Abs 2 UrlG als Urlaubsentschädigung der Erben; das ist das vor dem LAG 1984 geltende (frühere) Landarbeitsgesetz (der § 68 des LAG 1984 regelt etwas anderes: Anrechnungsbestimmungen), nicht § 105 LAG 2021.

## Befunde

* **Wortlaut wie § 10 UrlG (`laufendes_jahr_wie_urlg`):** Abs 1 bis 3 stimmen mit § 10 Abs 1 bis 3 UrlG überein; das Modell rechnet daher mit
  `UrlG.Ersatzleistung` (Bruch, einmal abgerundet; Abs 2 gelesen als Aliquotierung von höchstens 24 Werktagen, Lesart des UrlG-Moduls).
* **Erben nur mit Unterhaltspflicht (`erben_nur_unterhaltsberechtigte`):** Anders als § 10 Abs 5 UrlG („den Erben“) gebührt die Ersatzleistung nach § 105 Abs 5 nur
  den gesetzlichen Erben, zu deren Erhaltung die Erblasserin bzw. der Erblasser gesetzlich verpflichtet war. Ob die Ersatzleistung sonst in den Nachlass
  fällt, sagt § 105 nicht (`ErbeRecht.nichtGeregelt`).
* **Vorjahre nach dem LAG-Fristablauf (`vorjahre_grenzen`):** Der Anspruch aus einem Vorjahr zählt nur, wenn er am Tag der Beendigung noch nicht nach § 100 Abs 7
  LAG verjährt ist (`LAG.Urlaub.verjaehrt`, Kalendertage mit freiem letzten Tag, Karenz und Hemmung); steht das nicht fest, gibt es keine Zahl (`none`), etwa wenn der
  Betrieb nie auf die Verjährung hingewiesen hat. Bei einer Beendigung vor dem 1. 7. 2021 galt § 105 noch nicht: auch dann `none`.

## Annahmen und Lesarten

1. Die Aliquotierung geschieht wie in `UrlG.Ersatzleistung` nach Tagen; das Urlaubsentgelt je Werktag ist Parameter.
2. Zeitpunkt der Verjährungsprüfung ist der Beendigungstag (gefragt ist, ob eine Klage an diesem Tag noch rechtzeitig wäre, wie in `UrlG.Ersatzleistung`); die Verjährung der Ersatzleistung selbst ist nicht modelliert.
3. Eine Karenz steht bei dem Rest, dessen Frist sie verlängert (wie `UrlG.Ersatzleistung`, Annahme 5 dort).
4. „Gesetzlich verpflichtet“ ist als Eingabe `unterhaltspflichtigGewesen` gegeben; wer das ist (§§ 231 ff ABGB), prüft das Modell nicht.

## Nicht modelliert

* Form und Zeitpunkt des Hinweises auf die Verjährung und der Mindesturlaub nach Art 7 der Richtlinie 2003/88/EG (siehe
  `AngG.Arbeitsvertrag`), die Verjährung der Ersatzleistung selbst, die Rechtsnachfolge bei mehreren Erben und die Frage, ob nicht unterhaltsberechtigte
  Erben anderes bekommen.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 105 LAG (Ersatzleistung für Urlaub; Erben nur mit Unterhaltspflicht) | `laufendes_jahr_wie_urlg`, `vorjahre_grenzen`, `vorjahre_erst_ab_juli_2021`, `erben_nur_unterhaltsberechtigte`

namespace AustrianLawLean.LAG.Urlaubsersatz

open AustrianLawLean.Grundlagen
open UrlG.Ersatzleistung

/-- § 105 Abs 1 und 2 LAG: Ersatzleistung für das laufende Urlaubsjahr in Cent; Wortlaut wie § 10 Abs 1 und 2 UrlG.
    @key 20011524/p105/abs1/satz1
    @key 20011524/p105/abs1/satz2
    @key 20011524/p105/abs2 -/
def ersatzCent (b : Beendigung) (u : Urlaubsjahr) (tagessatz : Nat) : Nat := UrlG.Ersatzleistung.ersatzCent b u tagessatz

/-- § 105 Abs 1 Satz 3 und 4 LAG: Rückzahlung in Cent, nur bei unberechtigtem Austritt und verschuldeter Entlassung.
    @key 20011524/p105/abs1/s1
    @key 20011524/p105/abs1/z1
    @key 20011524/p105/abs1/z2
    @key 20011524/p105/abs1/satz3 -/
def rueckzahlungCent (b : Beendigung) (u : Urlaubsjahr) (tagessatz : Nat) : Nat :=
  UrlG.Ersatzleistung.rueckzahlungCent b u tagessatz

/-- Befund (§ 105 Abs 1, 2): Dieselbe Rechnung wie im UrlG-Modell (Delegation, keine eigene Regel): Ausmaß 30, 182 von 365 Tagen, 10 Werktage
    verbraucht, Tagessatz 100 Euro: 495,89 Euro bei Kündigung durch die Arbeitnehmerin bzw. den Arbeitnehmer, 196,71 Euro beim unberechtigten Austritt. -/
theorem laufendes_jahr_wie_urlg :
    ersatzCent .kuendigungArbeitnehmer ⟨30, 182, 365, 10⟩ 10000 = 49589 ∧
    ersatzCent .unberechtigterAustritt ⟨30, 182, 365, 10⟩ 10000 = 19671 ∧
    ersatzCent .kuendigungArbeitnehmer ⟨30, 182, 365, 10⟩ 10000 =
      UrlG.Ersatzleistung.ersatzCent .kuendigungArbeitnehmer ⟨30, 182, 365, 10⟩ 10000 := by decide

/-- Befund (§ 105 Abs 1, 2): Beim unberechtigten Austritt nie mehr als bei jeder anderen Beendigung (Satz des UrlG-Moduls, übertragen). -/
theorem austritt_nie_mehr (b : Beendigung) (u : Urlaubsjahr) :
    ersatzZaehler .unberechtigterAustritt u ≤ ersatzZaehler b u := UrlG.Ersatzleistung.austritt_nie_mehr b u

/-- § 105 Abs 3 LAG: Werktage aus Vorjahren, die am Tag der `beendigung` noch nicht nach § 100 Abs 7 LAG verjährt sind (je Rest `LAG.Urlaub.verjaehrt`).
    `none`: Es steht nicht fest, ob ein Rest verjährt ist, oder die Beendigung lag vor dem 1. 7. 2021 (§ 105 LAG 2021 galt noch nicht). Wortlaut wie § 10 Abs 3 UrlG.
    @key 20011524/p105/abs3 -/
def vorjahreWerktage (k : Fristende.Fristkalender) (reste : List Rest) (beendigung : Datum) (hemmungBehauptet arbeitgeberHinweisErfolgt : Bool) : Option Nat :=
  if Datum.lt beendigung ⟨2021, 7, 1⟩ then none
  else summeBeitraege (reste.map (fun r =>
    beitragRest (LAG.Urlaub.verjaehrt k r.ende beendigung r.karenz hemmungBehauptet arbeitgeberHinweisErfolgt) r.werktage 0))

/-- Befund (§ 105 Abs 3, beidseitig), mit Hinweis des Betriebs: Urlaubsjahr 2026 (8 Werktage offen) und 2024 (12 offen). Die Frist für 2026 endet am Sonntag, 31. 12. 2028,
    wegen Neujahr also am 2. 1. 2029: Bei Beendigung am 2. 1. 2029 zählt 2026, am 3. 1. nicht mehr, mit zwölf Monaten Karenz schon. 2024 (Frist bis Donnerstag, 31. 12.
    2026) zählt bei Beendigung am 31. 12. 2026, am 1. 1. 2027 nicht mehr; ohne Hinweis steht die Zahl dann nicht fest. -/
theorem vorjahre_grenzen :
    vorjahreWerktage (Fristende.argKalender .offen) [⟨⟨2026, 12, 31⟩, 8, none⟩, ⟨⟨2024, 12, 31⟩, 12, none⟩] ⟨2029, 1, 2⟩ false true = some 8 ∧
    vorjahreWerktage (Fristende.argKalender .offen) [⟨⟨2026, 12, 31⟩, 8, none⟩, ⟨⟨2024, 12, 31⟩, 12, none⟩] ⟨2029, 1, 3⟩ false true = some 0 ∧
    vorjahreWerktage (Fristende.argKalender .offen) [⟨⟨2026, 12, 31⟩, 8, some ⟨12, false, 365, none⟩⟩, ⟨⟨2024, 12, 31⟩, 12, none⟩] ⟨2029, 1, 3⟩ false true = some 8 ∧
    vorjahreWerktage (Fristende.argKalender .offen) [⟨⟨2026, 12, 31⟩, 8, none⟩, ⟨⟨2024, 12, 31⟩, 12, none⟩] ⟨2026, 12, 31⟩ false true = some 20 ∧
    vorjahreWerktage (Fristende.argKalender .offen) [⟨⟨2026, 12, 31⟩, 8, none⟩, ⟨⟨2024, 12, 31⟩, 12, none⟩] ⟨2027, 1, 1⟩ false true = some 8 ∧
    vorjahreWerktage (Fristende.argKalender .offen) [⟨⟨2026, 12, 31⟩, 8, none⟩, ⟨⟨2024, 12, 31⟩, 12, none⟩] ⟨2026, 12, 31⟩ false false = some 20 ∧
    vorjahreWerktage (Fristende.argKalender .offen) [⟨⟨2026, 12, 31⟩, 8, none⟩, ⟨⟨2024, 12, 31⟩, 12, none⟩] ⟨2027, 1, 1⟩ false false = none ∧
    vorjahreWerktage (Fristende.argKalender .offen) [⟨⟨2026, 12, 31⟩, 8, none⟩, ⟨⟨2024, 12, 31⟩, 12, none⟩] ⟨2027, 1, 1⟩ true true = none := by
  decide +kernel

/-- Befund (Geltungsbeginn): Bei Beendigung am 30. 6. 2021 gibt das Modell keine Zahl, auch nicht ohne Reste; am 1. 7. 2021 zählt der Rest aus 2019, der aus 2018 ist verjährt. -/
theorem vorjahre_erst_ab_juli_2021 :
    vorjahreWerktage (Fristende.argKalender .offen) [⟨⟨2019, 12, 31⟩, 8, none⟩] ⟨2021, 6, 30⟩ false true = none ∧
    vorjahreWerktage (Fristende.argKalender .offen) [] ⟨2021, 6, 30⟩ false true = none ∧
    vorjahreWerktage (Fristende.argKalender .offen) [⟨⟨2019, 12, 31⟩, 8, none⟩, ⟨⟨2018, 12, 31⟩, 5, none⟩] ⟨2021, 7, 1⟩ false true = some 8 := by
  decide +kernel

/-- Wem gebührt die Ersatzleistung bei Tod nach § 105 Abs 5 LAG? -/
inductive ErbeRecht where
  /-- Gesetzlicher Erbe, zu dessen Erhaltung die Erblasserin bzw. der Erblasser gesetzlich verpflichtet war: gebührt nach Abs 5. -/
  | gebuehrt
  /-- Anderer Erbe oder nicht unterhaltsberechtigt: Abs 5 gibt ihm keinen Anspruch; ob andere Bestimmungen (Nachlass) etwas geben, sagt § 105 nicht. -/
  | nichtGeregelt
  deriving DecidableEq, Repr

/-- § 105 Abs 5 LAG: Ersatzleistung bei Tod. Nur für gesetzliche Erben, zu deren Erhaltung die Erblasserin bzw. der Erblasser verpflichtet war.
    @key 20011524/p105/abs5 -/
def erbeRecht (gesetzlicherErbe unterhaltspflichtigGewesen : Bool) : ErbeRecht :=
  if gesetzlicherErbe && unterhaltspflichtigGewesen then .gebuehrt else .nichtGeregelt

/-- Befund (§ 105 Abs 5, alle vier Fälle): Nur die Kombination „gesetzlicher Erbe“ und „Unterhaltspflicht“ gibt einen Anspruch nach Abs 5. -/
theorem erben_nur_unterhaltsberechtigte :
    erbeRecht true true = .gebuehrt ∧ erbeRecht true false = .nichtGeregelt ∧
    erbeRecht false true = .nichtGeregelt ∧ erbeRecht false false = .nichtGeregelt := by decide

/-- Befund (§ 105 Abs 5 gegen § 10 Abs 5 UrlG): Wo das UrlG „den Erben“ nennt, ist das LAG enger: Aus `erbeRecht = gebuehrt` folgt beides. -/
theorem erbeRecht_gebuehrt_iff (e u : Bool) : erbeRecht e u = .gebuehrt ↔ e = true ∧ u = true := by
  cases e <;> cases u <;> simp [erbeRecht]

/-- § 105 Abs 4 LAG: Endet das Verhältnis während Teilzeit nach §§ 44, 45 oder 51 durch unverschuldete Entlassung, begründeten Austritt, Kündigung der Arbeitgeberseite oder einvernehmlich, zählt die überwiegend geleistete Arbeitszeit des Urlaubsjahres, in dem der Anspruch entstand; sonst die aktuelle.
    @key 20011524/p105/abs4/satz1
    @key 20011524/p105/abs4/s1
    @key 20011524/p105/abs4/z1
    @key 20011524/p105/abs4/z2
    @key 20011524/p105/abs4/z3
    @key 20011524/p105/abs4/z4 -/
def ersatzArbeitszeit (elternteilzeit einerDerVierBeendigungsarten : Bool) (ueberwiegendImUrlaubsjahrMinuten aktuellMinuten : Nat) : Nat :=
  if elternteilzeit && einerDerVierBeendigungsarten then ueberwiegendImUrlaubsjahrMinuten else aktuellMinuten

/-- Befund (§ 105 Abs 4): Nur Teilzeit und eine der vier Beendigungsarten führen zur früheren Arbeitszeit. -/
theorem lag_ersatz_arbeitszeit :
    ersatzArbeitszeit true true 2400 1200 = 2400 ∧ ersatzArbeitszeit true false 2400 1200 = 1200 ∧ ersatzArbeitszeit false true 2400 1200 = 1200 := by decide

end AustrianLawLean.LAG.Urlaubsersatz
