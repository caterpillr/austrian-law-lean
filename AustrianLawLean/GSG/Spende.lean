import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum

/-!
# Gewebesicherheit: Geltungsbereich (autologe Verwendung) und Gewinnverbot bei Spenden (§§ 1 Abs 3 Z 1, 4 Abs 6 und 7 GSG)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, geltende Fassung am 24. Dezember 2026, CC BY 4.0, Gewebesicherheitsgesetz (GSG), Gesetzesnummer `20005698`:
§ 1 (`NOR40107316`), § 2 (`NOR40203829`), § 4 (`NOR40203830`), § 37a (`NOR40203837`), StF BGBl. I Nr. 49/2008.

Frühere Fassungen, im Volltext gelesen am 24. Dezember 2026: § 1 (`NOR40096668`, Fassung vom 1. Juni 2008) und § 4
(`NOR40096671`, Fassung vom 1. Juni 2008; `NOR40143496`, Fassung vom 1. Juni 2014). § 1 Abs 3 Z 1 lautet dort und heute
gleich, § 4 Abs 6 und 7 ebenso. Die Regeln gelten deshalb ab dem Inkrafttreten des GSG, das RIS nennt dafür den 20. März 2008;
davor gibt `…ZurZeit` `none`. § 37a Abs 1 nennt ‚§ 1 Abs. 3 Z 1‘ unter den am 29. April 2017 in Kraft tretenden
Änderungen (BGBl. I Nr. 105/2016); eine Änderung des Wortlauts dieser Ziffer zeigen die gelesenen Fassungen nicht.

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
Zu § 1 Abs 3 Z 1 außerdem VwGH 24. April 2019, Ra 2015/11/0113 (ECLI:AT:VWGH:2019:RA2015110113.L00), in einem Verfahren nach
dem Ärztegesetz 1998, Rn 44: Für Zellen und Gewebe, die innerhalb desselben Eingriffs autolog verwendet werden, gilt das GSG
nicht, »weswegen auch keine Genehmigung danach hätte erteilt werden können« (ECLI:AT:VWGH:2019:RA2015110113.L00, Fassung BGBl. I Nr. 63/2009).

Suchweg am 24. Dezember 2026: Suchwort ‚Gewebesicherheitsgesetz‘ bei `Justiz`, `Vwgh`, `Vfgh`, `Lvwg` und `Bvwg`, je in den
Rechtssätzen und in den Entscheidungstexten; `Justiz` außerdem nach der Norm ‚GSG‘ (keine Treffer). Zu § 4 Abs 6 und 7 ergab
sich keine Entscheidung. Die VfGH-Treffer (G 8/2017, G 49/2016) nennen das GSG nur im Wortlaut des § 57b
Arzneimittelgesetz; die BVwG-Treffer (Sperre, Bewilligung, Gebühr) enthalten nach Stichwortsuche nichts zu §§ 1 Abs 3 und 4
und sind nicht vollständig gelesen.

## Geltungsbeginn

Gelesen: § 37 (Übergang: Meldung oder Antrag binnen sechs Monaten nach Inkrafttreten für Betriebe, die zum Inkrafttreten
schon Zellen gewinnen oder Gewebebanken betreiben) und § 37a. Eine eigene Inkrafttretensbestimmung für die Stammfassung enthält
das GSG nicht; das Modell nimmt den 20. März 2008 (RIS). `erfasstZurZeit` und `zahlungZurZeit` geben davor `none`.

## Befunde

* Eine autologe Verwendung innerhalb desselben Eingriffs fällt nicht unter das Gesetz, eine autologe Verwendung außerhalb
  desselben Eingriffs (etwa eingelagerte Stammzellen für später) fällt darunter (`eingriff_ausnahme_eng`). Der Wortlaut ist
  hier eindeutig; der OGH liest ihn ebenso (ohne Rechtssatz).
* Ein finanzieller Gewinn oder vergleichbarer Vorteil für eine Spende ist verboten; Rechtsgeschäfte, die gegen das Verbot
  verstoßen, sind nichtig (§ 4 Abs 6). Die Angemessenheit ändert daran nichts (`gewinn_nichtig`).
* Der Verdienstentgang und die Auslagen eines lebenden Spenders sind nicht verboten, wenn sie angemessen sind (§ 4 Abs 7).
  Schadenersatz für einen Schaden aus der Entnahme ist nach § 4 Abs 7, zweiter Teil, nicht an die Angemessenheit gebunden.
  Angemessen ist eine Wertung, die das Modell nicht festlegt: Ist sie nicht festgestellt, bleibt das Ergebnis offen
  (`angemessen_offen`). Auch bei `nein` bleibt es `offen` (Lesart): § 4 Abs 7 sagt nur, was Abs 6 nicht hindert, nicht dass
  eine unangemessene Zahlung ein Gewinn ist (`angemessen_nein_offen`).
* `erlaubt` gibt es nur für lebende Spender und nie für einen Gewinn; ohne festgestellte Angemessenheit nur für
  Schadenersatz (`zahlung_erlaubt_nur_lebend`).

## Nicht modelliert

* § 3 Abs 9 (Verbot, die Spende mit einem Gewinn zu bewerben). § 3 Abs 1a (Gewinnung bei unvorhergesehenem Bedarf) steht in
  `GSG/Einrichtung.lean`.

* Die Einwilligung des Lebendspenders (§ 4 Abs 3) und die Aufklärung (Schriftform, Datum): Tatsachen, die sonst eingegeben
  werden müssen, hier nicht modelliert.
* Die Entnahme bei Verstorbenen (§ 4 Abs 5 und 5a, Widerspruchsregister nach dem Organtransplantationsgesetz): siehe
  `OTPG/Verstorbene.lean`.
* Schadenersatz im Sinne von § 4 Abs 7, zweiter Teil (Haftung): nur als Zweck geführt, nicht berechnet.
* § 1 Abs 1 Satz 2 (Ausnahme für Arzneimittel, Prüfpräparate und Medizinprodukte), § 1 Abs 3 Z 2 (Blut nach § 3 BSG,
  siehe `BSG/Spende.lean`) und Z 3 (Organe): nicht modelliert; für Organe gilt das OTPG.
* Die Zahlung an Dritte nach § 4 Abs 6: nicht modelliert; `zahlung` setzt eine Zahlung an den Spender voraus.
* Die Zeit vor dem 20. März 2008: `…ZurZeit` gibt `none`.
* Der Begriff des ‚vergleichbaren Vorteils‘: eine Wertung, die der Wortlaut nicht festlegt.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 1 Abs 3 Z 1, 4 Abs 6 und 7 GSG: autologe Verwendung, Gewinnverbot und Entschädigung | `zahlung_erlaubt_nur_lebend`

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
  /-- Finanzieller Gewinn oder vergleichbarer Vorteil: verboten (§ 4 Abs 6 Satz 1), Rechtsgeschäfte dagegen nichtig (Satz 2). -/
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

/-- Inkrafttreten des GSG nach dem RIS (20. März 2008). -/
def inKraft : Datum := { jahr := 2008, monat := 3, tag := 20 }

/-- Die Ausnahme des § 1 Abs 3 Z 1 ab dem Inkrafttreten des GSG (die Fassungen lauten gleich, Dateikopf); davor `none`. -/
def erfasstZurZeit (stichtag : Datum) (v : Verwendung) : Option Bool :=
  if Datum.le inKraft stichtag then some (erfasst v) else none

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

/-- Die Zahlung nach § 4 Abs 6 und 7 ab dem Inkrafttreten des GSG (die Fassungen lauten gleich, Dateikopf); davor `none`. -/
def zahlungZurZeit (stichtag : Datum) (lebend : Bool) (zweck : Zweck) (angemessen : Wertung.Wertung) : Option Ergebnis :=
  if Datum.le inKraft stichtag then some (zahlung lebend zweck angemessen) else none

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

/-- Die Zeitgrenze: am 19. März 2008 ist das GSG nicht in Kraft, am 20. März 2008 gilt die Ausnahme. -/
theorem erfasst_zeitgrenze :
    erfasstZurZeit { jahr := 2008, monat := 3, tag := 19 } .autologInEingriff = none ∧
    erfasstZurZeit { jahr := 2008, monat := 3, tag := 20 } .autologInEingriff = some false := by
  decide

/-- Schadenersatz eines lebenden Spenders ist nicht an die Angemessenheit gebunden (§ 4 Abs 7, zweiter Teil). -/
theorem schaden_erlaubt :
    zahlung true .schaden .offen = .erlaubt := by
  decide

/-- Ausgewiesen: Unangemessen, sonstiger Zweck und Schadenersatz an Nicht-Lebende bleiben `offen`. -/
theorem angemessen_nein_offen :
    zahlung true .auslagen .nein = .offen ∧ zahlung true .sonst .ja = .offen ∧ zahlung false .schaden .ja = .offen := by
  decide

/-- Zeitgrenze des § 4: am 19. März 2008 nicht festgestellt, am 20. März 2008 gilt das Verbot (Gewinn `nichtig`, angemessene
Auslagen eines lebenden Spenders `erlaubt`). -/
theorem zahlung_zeitgrenze :
    zahlungZurZeit { jahr := 2008, monat := 3, tag := 19 } true .gewinn .ja = none ∧
    zahlungZurZeit { jahr := 2008, monat := 3, tag := 20 } true .gewinn .ja = some .nichtig ∧
    zahlungZurZeit { jahr := 2008, monat := 3, tag := 20 } true .auslagen .ja = some .erlaubt := by
  decide

/-- `erlaubt` gibt es nur für einen lebenden Spender, nie für einen Gewinn, und ohne festgestellte Angemessenheit nur für
Schadenersatz (§ 4 Abs 6 und 7). -/
theorem zahlung_erlaubt_nur_lebend (lebend : Bool) (zweck : Zweck) (angemessen : Wertung.Wertung)
    (h : zahlung lebend zweck angemessen = .erlaubt) :
    lebend = true ∧ zweck ≠ .gewinn ∧ (angemessen ≠ .ja → zweck = .schaden) := by
  cases lebend <;> cases zweck <;> cases angemessen <;> simp [zahlung] at h ⊢

end AustrianLawLean.GSG.Spende
