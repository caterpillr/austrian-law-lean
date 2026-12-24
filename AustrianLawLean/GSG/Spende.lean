import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum

/-!
# Gewebesicherheit: Geltungsbereich (autologe Verwendung) und Gewinnverbot bei Spenden (§§ 1 Abs 3 Z 1, 4 Abs 6 und 7 GSG)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, geltende Fassung am 24. Dezember 2026, CC BY 4.0, Gewebesicherheitsgesetz (GSG), Gesetzesnummer `20005698`:
§ 1 (`NOR40107316`), § 2 (`NOR40203829`), § 4 (`NOR40203830`), § 37a (`NOR40203837`), StF BGBl. I Nr. 49/2008.

Die Titelliste nennt den 20. März 2008 für § 0 und den 25. Mai 2018 für § 4;
§ 37a Abs 1 setzt die Änderung von § 1 Abs 3 Z 1 (BGBl. I Nr. 105/2016) mit 29. April 2017 in Kraft. Frühere Fassungen dieser Paragraphen sind nicht gelesen; die Regeln gelten deshalb ab dem
jeweiligen Datum, davor gibt `…ZurZeit` `none`.
Für § 1 nennt die Titelliste den 16. Juli 2009, obwohl § 37a Abs 1 die Änderung seiner Z 1 mit 29. April 2017 in Kraft setzt;
das Modell nimmt das spätere Datum und sagt über die Zeit davor nichts.

Zitate (RIS, geltende Fassung):
* **§ 1 Abs 3 Z 1 GSG:** Dieses Bundesgesetz gilt nicht für (Z 1) „Zellen und Gewebe, die innerhalb ein und desselben
  medizinischen Eingriffs als autologes Transplantat verwendet werden,“
* **§ 2 Z 17 GSG:** „autologe Verwendung: die Entnahme von Zellen oder Geweben und ihre Rückübertragung auf ein und dieselbe
  Person;“
* **§ 4 Abs 6 GSG:** „Es ist verboten, Spendern von Zellen oder Geweben oder dritten Personen für eine Spende einen finanziellen
  Gewinn oder vergleichbaren Vorteil zukommen zu lassen oder zu versprechen. Rechtsgeschäfte die gegen dieses Verbot verstoßen
  sind nichtig.“
* **§ 4 Abs 7 GSG:** „Abs. 6 steht der Gewährung einer angemessenen Entschädigung lebender Spender für Verdienstentgang und
  andere angemessene Ausgaben, die durch die Entnahme und die damit verbundenen medizinischen Maßnahmen verursacht werden, und
  der Gewährung von Schadenersatz im Falle des Eintritts eines Schadens in Folge der Entnahme und der sonstigen damit in
  Zusammenhang stehenden medizinischen Maßnahmen nicht entgegen.“

## Rechtsprechung

OGH 6 Ob 230/23a (6. November 2024, Dokumentnummer `JJT_20241106_OGH0002_0060OB00230_23A0000_000`,
ECLI:AT:OGH0002:2024:0060OB00230.23A.1106.000), Entscheidungstext, Rn 32
(Abschnitt 3.2.3): »Daran hat auch das Gewebesicherheitsgesetz, das – von der hier nicht relevanten Ausnahme des § 1 Abs 3
Z 1 GSG abgesehen – auch auf die autologe Verwendung, also die Entnahme von Zellen oder Geweben und ihre (spätere)
Rückübertragung auf ein und dieselbe Person (§ 2 Z 17 GSG), anzuwenden ist …«. Der Satz steht in der Begründung, mit der der OGH nach österreichischem Recht (Rn 26) verneint, dass der Kläger sein
Eigentum verloren hat; deutsches Recht gilt für den Herausgabeanspruch (Rn 28, 41). Er ist Quelle für die Lesart in `erfasst`,
kein Rechtssatz.
Der OGH stellt in Rn 33 außerdem fest, dass das Eigentum an den Stammzellen beim Kläger verblieben ist (Vertragsauslegung im
Einzelfall, kein Rechtssatz zum GSG). Die Entscheidung stellt zudem fest, dass das GSG 2004 noch nicht in Kraft war (Rn 31).
Abfrage am 24. Dezember 2026 (`Justiz`, Suchworte ‚Gewebesicherheitsgesetz‘): ein Treffer, dieser. `Justiz` nach der Norm ‚GSG‘: keine
Treffer. `Vwgh`: keine Treffer. `Vfgh`: zwei Treffer (G 8/2017, G 49/2016), die das Gesetz nur im Wortlaut des § 57b
Arzneimittelgesetz nennen.

## Geltungsbeginn

Gelesen: § 37 (Übergang: Meldung oder Antrag binnen sechs Monaten nach Inkrafttreten für Betriebe, die zum Inkrafttreten
schon Zellen gewinnen oder Gewebebanken betreiben), § 37a Abs 1 (die Änderung von § 1 Abs 3 Z 1 zusammen mit anderen
Bestimmungen durch BGBl. I Nr. 105/2016 tritt am 29. April 2017 in Kraft). Das Datum des Inkrafttretens des GSG selbst steht
nicht im Abruf; die Titelliste nennt den 20. März 2008 für § 0. Die Funktion `erfasstZurZeit` nimmt den Stichtag und
gibt vor dem 29. April 2017 `none`; `zahlungZurZeit` vor dem 25. Mai 2018.

## Befunde

* Eine autologe Verwendung innerhalb desselben Eingriffs fällt nicht unter das Gesetz, eine autologe Verwendung außerhalb
  desselben Eingriffs (etwa eingelagerte Stammzellen für später) fällt darunter (`eingriff_ausnahme_eng`). Der Wortlaut ist
  hier eindeutig; der OGH liest ihn ebenso (ohne Rechtssatz).
* Ein finanzieller Gewinn für eine Spende ist nichtig, unabhängig von der Entschädigung (`gewinn_nichtig`).
* Der Verdienstentgang und die Auslagen eines lebenden Spenders sind nicht verboten, wenn sie angemessen sind (§ 4 Abs 7).
  Schadenersatz für einen Schaden aus der Entnahme ist nach § 4 Abs 7, zweiter Teil, nicht an die Angemessenheit gebunden.
  Angemessen ist eine Wertung, die das Modell nicht festlegt: Ist sie nicht festgestellt, bleibt das Ergebnis offen
  (`angemessen_offen`). Auch bei `nein` bleibt es `offen` (Lesart): § 4 Abs 7 sagt nur, was Abs 6 nicht hindert, nicht dass
  eine unangemessene Zahlung ein Gewinn ist (`angemessen_nein_offen`).

## Nicht modelliert

* § 3 Abs 9 (Verbot, die Spende mit einem Gewinn zu bewerben) und § 3 Abs 1a (Gewinnung bei unvorhergesehenem Bedarf).

* Die Einwilligung des Lebendspenders (§ 4 Abs 3) und die Aufklärung (Schriftform, Datum): Tatsachen, die sonst eingegeben
  werden müssen, hier nicht modelliert.
* Die Entnahme bei Verstorbenen (§ 4 Abs 5 und 5a, Widerspruchsregister nach dem Organtransplantationsgesetz): siehe
  `OTPG/Verstorbene.lean`.
* Schadenersatz im Sinne von § 4 Abs 7, zweiter Teil (Haftung): nur als Zweck geführt, nicht berechnet.
* § 1 Abs 1 Satz 2 (Ausnahme für Arzneimittel, Prüfpräparate und Medizinprodukte), § 1 Abs 3 Z 2 (Blut nach § 3 BSG,
  siehe `BSG/Spende.lean`) und Z 3 (Organe): nicht modelliert; für Organe gilt das OTPG.
* Die Zahlung an Dritte nach § 4 Abs 6: nicht modelliert; `zahlung` setzt eine Zahlung an den Spender voraus.
* Die Fassungen der Paragraphen vor 2017 und 2018 (nicht gelesen): `…ZurZeit` gibt `none`.
* Der Begriff des ‚vergleichbaren Vorteils‘: eine Wertung, die der Wortlaut nicht festlegt.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 1 Abs 3 Z 1, 4 Abs 6 und 7 GSG: autologe Verwendung, Gewinnverbot und Entschädigung | `nichtig_gdw_gewinn`

namespace AustrianLawLean.GSG.Spende

open AustrianLawLean.Grundlagen

/-- Verwendung von Zellen oder Geweben, nach § 1 Abs 3 Z 1 und § 2 Z 17 GSG. -/
inductive Verwendung where
  /-- Autolog, innerhalb desselben medizinischen Eingriffs: nicht erfasst (§ 1 Abs 3 Z 1). -/
  | autologInEingriff
  /-- Autolog, aber außerhalb desselben Eingriffs (eingelagerte Zellen, spätere Rückübertragung): erfasst. -/
  | autologAusserhalb
  /-- Allogen (für andere Personen): erfasst. -/
  | allogen
  deriving DecidableEq, Repr

/-- Zweck einer Zahlung im Zusammenhang mit einer Spende, so wie er feststeht (nicht bloß wie ihn der Vertrag nennt).
`verdienstentgang` und `auslagen` setzen voraus, dass sie durch die Entnahme und die damit verbundenen medizinischen Maßnahmen
verursacht sind; `schaden` setzt voraus, dass ein Schaden in Folge dieser Maßnahmen eingetreten ist und die Zahlung sein Ersatz ist
(§ 4 Abs 7). Ohne diese Voraussetzung ist der Zweck `sonst`. -/
inductive Zweck where
  | verdienstentgang
  | auslagen
  | schaden
  | gewinn
  | sonst
  deriving DecidableEq, Repr

/-- Ergebnis für eine Zahlung nach § 4 Abs 6 und 7. `offen` ist keine Antwort ‚zulässig‘ oder ‚verboten‘. -/
inductive Ergebnis where
  /-- Finanzieller Gewinn oder vergleichbarer Vorteil: verboten und nichtig (§ 4 Abs 6 Satz 2). -/
  | nichtig
  /-- Von Abs 6 nicht verboten: angemessene Entschädigung oder Schadenersatz eines lebenden Spenders (§ 4 Abs 7). -/
  | erlaubt
  /-- Die Wertung (Angemessenheit) oder der Zweck ist nicht festgestellt. -/
  | offen
  deriving DecidableEq, Repr

/-- Ist die Verwendung nach dem Gesetz erfasst? § 1 Abs 3 Z 1: nur die autologe Verwendung innerhalb desselben Eingriffs fällt
heraus. Die übrigen Ausnahmen (§ 1 Abs 1 Satz 2, Abs 3 Z 2 und 3: Blut, Organe) prüft die Funktion nicht. -/
def erfasst : Verwendung → Bool
  | .autologInEingriff => false
  | .autologAusserhalb => true
  | .allogen => true

/-- Die Ausnahme des § 1 Abs 3 Z 1 in der Fassung ab dem 29. April 2017 (§ 37a Abs 1). Davor ist sie nicht gelesen: `none`. -/
def erfasstZurZeit (stichtag : Datum) (v : Verwendung) : Option Bool :=
  if Datum.le { jahr := 2017, monat := 4, tag := 29 } stichtag then some (erfasst v) else none

/-- Das Ergebnis nach § 4 Abs 6 und 7 für eine Zahlung. `lebend` ist Pflicht: Abs 7 spricht nur von ‚lebender Spender‘.
`angemessen` ist die Wertung der Angemessenheit (`ja`, `nein`, `offen`). Ein Gewinn ist immer nichtig, auch wenn der Zweck
sonst erlaubt wäre (Abs 6 vor Abs 7). Annahmen: Das Gesetz ist auf die Spende anzuwenden (§ 1; hier nicht geprüft), und die Zahlung
geht an den Spender selbst; eine Zahlung an Dritte deckt Abs 7 nicht. Bei einem anderen Zweck und, außer beim
Gewinn, bei Verstorbenen ist das Ergebnis `offen`. -/
def zahlung (lebend : Bool) (zweck : Zweck) (angemessen : Wertung.Wertung) : Ergebnis :=
  match zweck with
  | .gewinn => .nichtig
  | .sonst => .offen
  | .schaden => if lebend then .erlaubt else .offen
  | _ =>
    if lebend then
      (match angemessen with
        | .ja => .erlaubt
        | .nein => .offen
        | .offen => .offen)
    else .offen

/-- Die Zahlung nach § 4 Abs 6 und 7 ab dem 25. Mai 2018 (Titelliste). Vorher: `none`. -/
def zahlungZurZeit (stichtag : Datum) (lebend : Bool) (zweck : Zweck) (angemessen : Wertung.Wertung) : Option Ergebnis :=
  if Datum.le { jahr := 2018, monat := 5, tag := 25 } stichtag then some (zahlung lebend zweck angemessen) else none

/-! ## Sätze -/

/-- Die Ausnahme des § 1 Abs 3 Z 1 ist eng: nur die autologe Verwendung innerhalb desselben Eingriffs fällt heraus. -/
theorem eingriff_ausnahme_eng :
    erfasst .autologInEingriff = false ∧ erfasst .autologAusserhalb = true ∧ erfasst .allogen = true := by
  decide

/-- `nichtig` genau dann, wenn der Zweck ein Gewinn ist, für jeden Spender und jede Wertung (§ 4 Abs 6 und 7). -/
theorem nichtig_gdw_gewinn (lebend : Bool) (zweck : Zweck) (angemessen : Wertung.Wertung) :
    zahlung lebend zweck angemessen = .nichtig ↔ zweck = .gewinn := by
  cases lebend <;> cases zweck <;> cases angemessen <;> decide

/-- Ausgewiesen: Ein finanzieller Gewinn ist nichtig, gleichgültig ob der Spender lebt und wie die Angemessenheit steht (§ 4 Abs 6). -/
theorem gewinn_nichtig (lebend : Bool) (angemessen : Wertung.Wertung) :
    zahlung lebend .gewinn angemessen = .nichtig := by
  simp [zahlung]

/-- Ausgewiesen: Angemessene Entschädigung eines lebenden Spenders für Verdienstentgang ist erlaubt (§ 4 Abs 7). -/
theorem angemessen_erlaubt :
    zahlung true .verdienstentgang .ja = .erlaubt := by
  decide

/-- Ausgewiesen: Ist die Angemessenheit nicht festgestellt, bleibt das Ergebnis offen (keine Ausgabe als „erlaubt“). -/
theorem angemessen_offen :
    zahlung true .auslagen .offen = .offen := by
  decide

/-- Ausgewiesen: Bei einer Spende von Verstorbenen deckt Abs 7 die Zahlung nicht (er spricht nur von lebenden Spendern);
das Ergebnis ist `offen`. -/
theorem verstorben_nicht_erlaubt :
    zahlung false .verdienstentgang .ja = .offen := by
  decide

/-- Nicht-Leerheit: „erlaubt“ und „nichtig“ treten beide auf. -/
example : zahlung true .auslagen .ja = .erlaubt ∧ zahlung true .gewinn .ja = .nichtig := by
  decide

/-- Die Zeitgrenze des § 1 Abs 3 Z 1: am 28. April 2017 ist die Fassung nicht gelesen, am 29. April 2017 gilt sie. -/
theorem erfasst_zeitgrenze :
    erfasstZurZeit { jahr := 2017, monat := 4, tag := 28 } .autologInEingriff = none ∧
    erfasstZurZeit { jahr := 2017, monat := 4, tag := 29 } .autologInEingriff = some false := by
  decide

/-- Schadenersatz eines lebenden Spenders ist nicht an die Angemessenheit gebunden (§ 4 Abs 7, zweiter Teil). -/
theorem schaden_erlaubt :
    zahlung true .schaden .offen = .erlaubt := by
  decide

/-- Ausgewiesen: Unangemessen, sonstiger Zweck und Schadenersatz an Nicht-Lebende bleiben `offen`. -/
theorem angemessen_nein_offen :
    zahlung true .auslagen .nein = .offen ∧ zahlung true .sonst .ja = .offen ∧ zahlung false .schaden .ja = .offen := by
  decide

/-- Zeitgrenze des § 4: am 24. Mai 2018 nicht festgestellt, am 25. Mai 2018 gilt die gelesene Fassung (Gewinn `nichtig`,
angemessene Auslagen eines lebenden Spenders `erlaubt`). -/
theorem zahlung_zeitgrenze :
    zahlungZurZeit { jahr := 2018, monat := 5, tag := 24 } true .gewinn .ja = none ∧
    zahlungZurZeit { jahr := 2018, monat := 5, tag := 25 } true .gewinn .ja = some .nichtig ∧
    zahlungZurZeit { jahr := 2018, monat := 5, tag := 25 } true .auslagen .ja = some .erlaubt := by
  decide

end AustrianLawLean.GSG.Spende
