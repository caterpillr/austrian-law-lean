import AustrianLawLean.GemeindeOrdnung.Sitzungsfristen
import AustrianLawLean.GemeindeOrdnung.Beschluss

/-!
# Burgenländische Gemeindeordnung 2003: Volksbefragung, Bürgerinitiative und Volksabstimmung in der Gemeinde

Keine Rechtsauskunft. Siehe README.

Quelle: RIS, Burgenländische Gemeindeordnung 2003, Gesetzesnummer `20000221`, Fassung vom 26. Dezember 2026, CC BY 4.0.
Fassung: § 52 (`LBG40004156`), § 53 (`LBG40028321`), § 54 (`LBG40004158`), § 56 (`LBG40028816`).

Zitate (wörtlich, Auszüge):

* **§ 52 Abs 2 Z 3:** „von mindestens 20 % der zum Gemeinderat Wahlberechtigten;“ (Z 4: „für einen Ortsverwaltungsteil von
  mindestens 20 %, jedoch nicht weniger als 50 der im Ortsverwaltungsteil zum Gemeinderat Wahlberechtigten,“)
* **§ 53 Abs 4:** „Der Antragsteller einer Bürgerinitiative, die von mindestens 10 % der zum Gemeinderat Wahlberechtigten
  unterstützt wird, kann verlangen, dass der Bürgermeister über das Vorhaben, auf das sich die Initiative bezieht, Auskünfte
  erteilt. Einem solchen Verlangen ist innerhalb von vier Wochen zu entsprechen, sofern nicht überwiegende
  Geheimhaltungsgründe gemäß Art. 22a Abs. 2 B-VG entgegenstehen.“
* **§ 54 Abs 3:** „Haben an der Volksabstimmung mindestens 40 % der zum Gemeinderat Wahlberechtigten teilgenommen und lautet
  mehr als die Hälfte der abgegebenen gültigen Stimmen auf „Nein”, wird der der Volksabstimmung unterzogene Beschluss des
  Gemeinderats nicht wirksam.“

Aus dem Burgenländischen Gemeindevolksrechtegesetz (Gesetz nach § 56 Abs 2; `LBG12006119`, `LBG12006120`, `LBG12006125`):

* **§ 51 Abs 1:** „Die Einbringung eines Antrages auf Durchführung einer Volksabstimmung (§ 52) ist von mindestens fünf v.H. der
  zum Gemeinderat Wahlberechtigten innerhalb einer Woche nach Kundmachung des Gemeinderatsbeschlusses (§ 50 Abs. 3) dem
  Gemeinderat anzuzeigen.“
* **§ 52 Abs 1:** „Der Antrag auf Durchführung einer Volksabstimmung ist an den Gemeinderat zu richten und innerhalb von zwei
  Monaten nach Kundmachung des Gemeinderatsbeschlusses (§ 50 Abs. 3) beim Gemeindeamt (Magistrat) einzubringen.“
* **§ 61 Abs 2:** „Liegt nach Abschluß des Verfahrens ein Abstimmungsergebnis gemäß Abs. 1 nicht vor, erlangt der der
  Volksabstimmung unterzogene Beschluß des Gemeinderates frühestens“ nach Ablauf der Einspruchsfrist bzw. nach der Kundmachung
  der Einspruchsentscheidung „Geltung.“

## Geltungsbeginn

§§ 52 und 54 gelten ab 13. August 2003. § 53 gilt in der heutigen Fassung ab 1. September 2025; davor (`LBG40004157`) war
Auskunft binnen sechs Wochen zu geben, ausgenommen Gründe der Amtsverschwiegenheit. § 56 gilt in der heutigen Fassung ab
12. Dezember 2025; davor (`LBG40004160`) waren Volksabstimmungen selbst nicht als ausgeschlossener Gegenstand genannt.

## Rechtsprechung

Abfragen am 26. Dezember 2026 (RIS-API, VwGH und VfGH): Norm ‚Bgld GdO 2003‘ und ‚GdO Bgld 2003‘ §§ 52 bis 54: 0 Treffer;
Suchworte ‚Burgenländische Gemeindeordnung Volksabstimmung‘: 0 Treffer. Zum Gemeindevolksrechtegesetz sieht der VfGH
(1. 3. 2023, E 3130/2022, angeführt in VwGH Ra 2026/01/0047) Verletzungen als Eingriff in das Recht auf Volksbefragung; das
Verfahren ist nicht modelliert.

Beim LVwG ergab die Suche in den Entscheidungstexten einen Treffer, LVwG Burgenland 7. 10. 2022, E 248/09/2022.002/005
(Gemeindevolksrechtegesetz § 8 Abs 1 und Raumplanung): zu den hier modellierten Regeln nichts Einschlägiges.

## Befunde

* Lautet bei genau 40 % Teilnahme mehr als die Hälfte auf „Nein“, wird der Beschluss nicht wirksam; bei weniger Teilnahme
  wird er durch dieses Nein nicht aufgehoben (`quorum_vierzig`): Er erlangt nach § 61 Abs 2 Gemeindevolksrechtegesetz Geltung
  (nach Ablauf der Einspruchsfrist bzw. der Entscheidung über den Einspruch; der Zeitpunkt ist nicht modelliert).
* Verlangen die Gemeindemitglieder die Volksabstimmung, genügen 25 % nur, wenn 5 % sie binnen einer Woche angezeigt haben und
  der Antrag binnen zwei Monaten eingebracht ist (§§ 51 und 52 Gemeindevolksrechtegesetz).

## Lesarten

* § 53 Abs 3: Die Jahresfrist läuft ab der Einbringung der Initiative (der Text nennt keinen Beginn).
* „mindestens 20 % …“: `5 · n ≥ w`. „jedoch nicht weniger als 50 der … Wahlberechtigten“: die höhere der beiden Zahlen.
* Die 10 % für die Auskunft beziehen sich nach dem Wortlaut auf alle zum Gemeinderat Wahlberechtigten, auch wenn die
  Initiative nur einen Ortsverwaltungsteil betrifft.
* Unter dem Quorum oder ohne Mehrheit „Nein“ sagt § 54 Abs 3 nichts; § 61 Abs 2 Gemeindevolksrechtegesetz gibt die Antwort.

## Nicht modelliert

* Die COVID-19-Sondergesetze vom Frühjahr 2020 (Unterbrechung und Verlängerung von Fristen) sind nicht berücksichtigt: Für
  Fristen, die zwischen 16. März und 1. Mai 2020 laufen, gibt das Modell keine verlässliche Antwort.
* @nicht-modelliert p52/abs3: Das Ergebnis ist zum Gegenstand der Beratung zu machen.
* @nicht-modelliert p53/abs1: Umschreibung des Rechts und der Ebene (ganze Gemeinde oder Ortsverwaltungsteil).
* @nicht-modelliert p53/abs2: Hoheits- und Privatwirtschaftsverwaltung.
* @nicht-modelliert p54/abs1: Umschreibung des Rechts; § 26 Abs 1 und 2 bleibt unberührt.
* @nicht-modelliert p56/abs2: Verweis auf das Gemeindevolksrechtegesetz.
* §§ 51 und 55 (Gemeindeversammlung, Petitionen): keine Zahl oder Frist. Die näheren Bestimmungen stehen im Burgenländischen
  Gemeindevolksrechtegesetz, LGBl. Nr. 55/1988 (§ 56 Abs 2), das nicht modelliert ist.
-/

-- Modultabelle: §§ 52 bis 54, 56 Bgld GemO | `quorum_vierzig`

namespace AustrianLawLean.BgldGO.Volksrechte

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.GemeindeOrdnung.Sitzungsfristen
open AustrianLawLean.GemeindeOrdnung.Beschluss

def beginnAlt : Datum := ⟨2003, 8, 13⟩
def beginn53neu : Datum := ⟨2025, 9, 1⟩
def beginn56neu : Datum := ⟨2025, 12, 12⟩

/-- 20 % der Wahlberechtigten, im Ortsverwaltungsteil mindestens 50 Personen. -/
def zwanzigProzent (ortsteil : Bool) (n w : Nat) : Wertung :=
  pruefeZahl n w (decide (w ≤ 5 * n) && (!ortsteil || decide (50 ≤ n)))

theorem zwanzigProzent_grenzen : zwanzigProzent false 200 1000 = .ja ∧ zwanzigProzent false 199 1000 = .nein ∧
    zwanzigProzent true 49 200 = .nein ∧ zwanzigProzent true 50 200 = .ja ∧ zwanzigProzent false 49 200 = .ja := by decide

/-! ## § 56 Abs 1: ausgeschlossene Gegenstände -/

/-- § 56 Abs 1: Wahlen der Gemeindeorgane, konkrete Personalfragen, Gemeindeabgaben, Tarife, Angelegenheiten, die Bescheide
erfordern, seit 12. Dezember 2025 auch Volksabstimmungen (für die Zeit davor `offen`). Befragung, Initiative und Abstimmung
gibt es nur im eigenen Wirkungsbereich (§ 52 Abs 1, § 53 Abs 1, § 54 Abs 1).
@key 20000221/p56/abs1 -/
def gegenstandZulaessig (eigenerBereich organwahl personal abgabenTarife bescheidSache volksabstimmung : Bool)
    (stichtag : Datum) : Option Wertung :=
  seit beginnAlt stichtag <|
    Wertung.und (Wertung.ofBool (eigenerBereich && !organwahl && !personal && !abgabenTarife && !bescheidSache))
      (if !volksabstimmung then .ja else if Datum.le beginn56neu stichtag then .nein else .offen)

/-! ## § 52: Volksbefragung -/

/-- § 52 Abs 2 Z 1 bis 4: durchzuführen, wenn vom Gemeinderat, vom Bürgermeister oder von 20 % verlangt.
@key 20000221/p52/abs2 -/
def befragungDurchzufuehren (gemeinderat buergermeister ortsteil : Bool) (unterstuetzer w : Nat) (stichtag : Datum) :
    Option Wertung :=
  seit beginnAlt stichtag
    (Wertung.oder (Wertung.ofBool (gemeinderat || buergermeister)) (zwanzigProzent ortsteil unterstuetzer w))

/-- § 52 Abs 1: über grundsätzliche Fragen der Gemeindevollziehung, Planungen und Projektierungen im eigenen Wirkungsbereich.
@key 20000221/p52/abs1 -/
def befragungThemaZulaessig (eigenerBereich : Bool) (grundsatzfrageOderPlanung : Wertung) (stichtag : Datum) : Option Wertung :=
  seit beginnAlt stichtag (Wertung.und (Wertung.ofBool eigenerBereich) grundsatzfrageOderPlanung)

/-! ## § 53: Bürgerinitiative -/

/-- § 53 Abs 3 Satz 1: Entscheidung binnen eines Jahres, wenn 20 % unterstützen.
@key 20000221/p53/abs3 -/
def initiativeZuEntscheiden (ortsteil : Bool) (unterstuetzer w : Nat) (stichtag : Datum) : Option Wertung :=
  seit beginnAlt stichtag (zwanzigProzent ortsteil unterstuetzer w)

/-- § 53 Abs 3: Entscheidung binnen eines Jahres. Den Beginn nennt der Text nicht; **Lesart:** ab der Einbringung.
-/
def initiativeEntscheidungRechtzeitig (einbringung entscheidung : Datum) : Option Wertung :=
  seit beginnAlt einbringung (binnenMonaten einbringung entscheidung 12)

/-- § 53 Abs 4 Satz 1: Auskunftsverlangen mit 10 %.
@key 20000221/p53/abs4 -/
def auskunftVerlangbar (unterstuetzer w : Nat) (stichtag : Datum) : Option Wertung :=
  seit beginnAlt stichtag (pruefeZahl unterstuetzer w (decide (w ≤ 10 * unterstuetzer)))

/-- § 53 Abs 4 Satz 2: Auskunft binnen vier Wochen, vor dem 1. September 2025 binnen sechs Wochen, außer bei entgegenstehenden
Geheimhaltungsgründen (dann `offen`: keine Frist verletzt, aber auch kein Anspruch festgestellt).
@key 20000221/p53/abs4 -/
def auskunftRechtzeitig (verlangen auskunft : Datum) (geheimhaltungsgrund : Bool) : Option Wertung :=
  seit beginnAlt verlangen <|
    if geheimhaltungsgrund then .offen
    else binnenTagen verlangen auskunft (if Datum.le beginn53neu verlangen then 28 else 42)

/-! ## § 54: Volksabstimmung -/

/-- § 51 Abs 1 Gemeindevolksrechtegesetz: Anzeige von mindestens 5 % innerhalb einer Woche nach Kundmachung des Beschlusses. -/
def anzeigeRechtzeitig (kundmachung anzeige : Datum) (unterschriften w : Nat) : Option Wertung :=
  seit beginnAlt kundmachung <|
    Wertung.und (pruefeZahl unterschriften w (decide (w ≤ 20 * unterschriften))) (binnenTagen kundmachung anzeige 7)

/-- § 52 Abs 1 Gemeindevolksrechtegesetz: Antrag innerhalb von zwei Monaten nach Kundmachung des Beschlusses. -/
def antragRechtzeitig (kundmachung antrag : Datum) : Option Wertung :=
  seit beginnAlt kundmachung (binnenMonaten kundmachung antrag 2)

/-- § 54 Abs 2: durchzuführen, wenn vom Gemeinderat beim Beschluss, schriftlich vom Bürgermeister oder schriftlich von 25 %
verlangt. Für das Verlangen der Gemeindemitglieder müssen Anzeige und Antrag nach §§ 51 und 52 Gemeindevolksrechtegesetz
fristgerecht sein (`anzeige`, `antrag`).
@key 20000221/p54/abs2 -/
def abstimmungDurchzufuehren (gemeinderatBeiBeschluss buergermeisterSchriftlich schriftlich : Bool) (anzeige antrag : Wertung)
    (unterstuetzer w : Nat) (stichtag : Datum) : Option Wertung :=
  seit beginnAlt stichtag <|
    Wertung.oder (Wertung.ofBool (gemeinderatBeiBeschluss || buergermeisterSchriftlich))
      (Wertung.und (Wertung.und (Wertung.ofBool schriftlich) (Wertung.und anzeige antrag))
        (pruefeZahl unterstuetzer w (decide (w ≤ 4 * unterstuetzer))))

/-- § 54 Abs 3: Bei mindestens 40 % Teilnahme und mehr als der Hälfte „Nein“ wird der Beschluss nicht wirksam (`ja`); sonst
erlangt er nach § 61 Abs 2 Gemeindevolksrechtegesetz Geltung (`nein`; Verfahren abgeschlossen vorausgesetzt). Unmögliche Zahlen:
`offen`.
@key 20000221/p54/abs3 -/
def beschlussNichtWirksam (teilnehmer w nein gueltig : Nat) : Wertung :=
  if w = 0 ∨ w < teilnehmer ∨ gueltig = 0 ∨ teilnehmer < gueltig ∨ gueltig < nein then .offen
  else if 2 * w ≤ 5 * teilnehmer ∧ gueltig < 2 * nein then .ja else .nein

/-- Unter 40 % Teilnahme steht auch bei noch so vielen „Nein“ nicht fest, dass der Beschluss unwirksam ist. -/
theorem quorum_vierzig (teilnehmer w nein gueltig : Nat) (h : 5 * teilnehmer < 2 * w) :
    beschlussNichtWirksam teilnehmer w nein gueltig ≠ .ja := by
  unfold beschlussNichtWirksam
  split
  · decide
  · have hq : ¬ (2 * w ≤ 5 * teilnehmer ∧ gueltig < 2 * nein) := by omega
    simp [hq]

example : beschlussNichtWirksam 399 1000 399 399 ≠ .ja := quorum_vierzig 399 1000 399 399 (by decide)

example : gegenstandZulaessig true false false false false false ⟨2026, 12, 1⟩ = some .ja ∧
    gegenstandZulaessig false false false false false false ⟨2026, 12, 1⟩ = some .nein ∧
    gegenstandZulaessig true false false true false false ⟨2026, 12, 1⟩ = some .nein ∧
    gegenstandZulaessig true false false false false true ⟨2026, 12, 1⟩ = some .nein ∧
    gegenstandZulaessig true false false false false true ⟨2025, 12, 11⟩ = some .offen := by decide +kernel
example : befragungDurchzufuehren false false false 200 1000 ⟨2026, 12, 1⟩ = some .ja ∧
    befragungDurchzufuehren false false false 199 1000 ⟨2026, 12, 1⟩ = some .nein ∧
    befragungDurchzufuehren true false false 0 1000 ⟨2026, 12, 1⟩ = some .ja := by decide +kernel
example : befragungThemaZulaessig true .offen ⟨2026, 12, 1⟩ = some .offen ∧
    befragungThemaZulaessig false .ja ⟨2026, 12, 1⟩ = some .nein := by decide +kernel
example : initiativeZuEntscheiden true 50 200 ⟨2026, 12, 1⟩ = some .ja ∧
    initiativeZuEntscheiden true 49 200 ⟨2026, 12, 1⟩ = some .nein := by decide +kernel
example : initiativeEntscheidungRechtzeitig ⟨2026, 9, 1⟩ ⟨2027, 9, 1⟩ = some .ja ∧
    initiativeEntscheidungRechtzeitig ⟨2026, 9, 1⟩ ⟨2027, 9, 2⟩ = some .nein := by decide +kernel
example : auskunftVerlangbar 100 1000 ⟨2026, 12, 1⟩ = some .ja ∧ auskunftVerlangbar 99 1000 ⟨2026, 12, 1⟩ = some .nein := by
  decide +kernel
-- 30 Tage nach dem Verlangen: heute zu spät, vor September 2025 noch rechtzeitig
example : auskunftRechtzeitig ⟨2026, 9, 1⟩ ⟨2026, 10, 1⟩ false = some .nein ∧
    auskunftRechtzeitig ⟨2025, 6, 2⟩ ⟨2025, 7, 2⟩ false = some .ja ∧
    auskunftRechtzeitig ⟨2026, 9, 1⟩ ⟨2026, 9, 29⟩ false = some .ja ∧
    auskunftRechtzeitig ⟨2026, 9, 1⟩ ⟨2026, 12, 1⟩ true = some .offen := by decide +kernel
example : anzeigeRechtzeitig ⟨2026, 9, 1⟩ ⟨2026, 9, 8⟩ 50 1000 = some .ja ∧
    anzeigeRechtzeitig ⟨2026, 9, 1⟩ ⟨2026, 9, 9⟩ 50 1000 = some .nein ∧
    antragRechtzeitig ⟨2026, 9, 1⟩ ⟨2026, 11, 3⟩ = some .nein := by decide +kernel
example : abstimmungDurchzufuehren false false true .ja .ja 250 1000 ⟨2026, 12, 1⟩ = some .ja ∧
    abstimmungDurchzufuehren false false true .nein .ja 250 1000 ⟨2026, 12, 1⟩ = some .nein ∧
    abstimmungDurchzufuehren false false true .ja .ja 249 1000 ⟨2026, 12, 1⟩ = some .nein ∧
    abstimmungDurchzufuehren false false false .ja .ja 1000 1000 ⟨2026, 12, 1⟩ = some .nein := by decide +kernel
example : beschlussNichtWirksam 400 1000 201 400 = .ja ∧ beschlussNichtWirksam 400 1000 200 400 = .nein ∧
    beschlussNichtWirksam 399 1000 399 399 = .nein ∧ beschlussNichtWirksam 399 1000 399 400 = .offen := by decide

end AustrianLawLean.BgldGO.Volksrechte
