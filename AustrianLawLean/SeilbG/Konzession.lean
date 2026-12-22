import AustrianLawLean.Grundlagen.WertungSchnittstelle

/-!
# Seilbahn-Konzession: Fristen, Verlängerung, Betriebseinstellung und Generalrevision (SeilbG 2003)

Fassung: RIS, Gesamtfassung des Seilbahngesetzes 2003 (Gesetzesnummer 20002994), Stand 21. Dezember 2026.
Dokumentnummern der Paragraphen aus der Titelsuche des RIS (`NOR…`): § 25 `NOR40209219`, § 26 `NOR40209220`,
§ 27 `NOR40209221`, § 28 `NOR40209291`, § 43 `NOR40209233`, § 49a `NOR40209295`, Kopf § 0 `NOR30003262`.
CC BY 4.0, Quelle: Rechtsinformationssystem des Bundes (RIS).

**Inkrafttreten (§ 122 Abs 4 Z 2 SeilbG):** Danach treten § 28 Abs 2 und 3 sowie § 49a Abs 1 bis 7 in der Fassung von BGBl. I
Nr. 79/2018 gleichzeitig mit der Verordnung nach § 49a Abs 8 in Kraft. Diese Verordnung ist die Seilbahn-Generalrevisionsverordnung
(SeilGV, BGBl. II Nr. 224/2024), die nach ihrem § 19 mit 1. November 2024 in Kraft getreten ist. Die Rechtslage (Stand 21. Dezember
2026) ist also: die Regeln gelten. Die Funktionen zu § 28 Abs 3 und § 49a Abs 2 nehmen das trotzdem als Eingabe (`inKraft`);
ist sie `false`, ist das Ergebnis offen bzw. `none` (die frühere Rechtslage ist nicht modelliert), nicht „nein“.

Zitate (Wortlaut RIS):
* **§ 25 Abs 2:** „In der Konzession sind eine dem Zweck der Seilbahn angepasste, höchstens dreijährige, Betriebseröffnungsfrist sowie die betriebspflichtigen Zeiträume festzulegen.“
* **§ 26 Z 1:** Die Konzession erlischt „mit Zeitablauf“.
* **§ 27 Z 2:** „bei zeitlich begrenzter Betriebseinstellung der öffentliche Verkehr nicht binnen drei Monaten nach Ablauf der Einstellungsfrist aufgenommen wird; eine einmalige Verlängerung dieser Frist ist über begründeten Antrag zulässig“
* **§ 28 Abs 1:** „Eine Verlängerung der Konzession ist zulässig. Ein Antrag hiefür ist spätestens ein Jahr vor Ablauf der Konzession bei der Behörde einzubringen, andernfalls ist der Antrag zulässig, gilt aber als verspätet eingebracht.“
* **§ 28 Abs 3:** „Wird über einen rechtzeitig eingebrachten Antrag nicht spätestens sechs Monate vor Ablauf der Konzessionsdauer entschieden, so gilt, sofern die Fristüberschreitung nicht auf das Verhalten des Antragstellers zurückzuführen ist, diese als auf ein Jahr verlängert.“
* **§ 28 Abs 4:** „Ein Antrag auf Verlängerung der Konzession kann frühestens drei Jahre vor Ablauf der Konzession gestellt werden.“
* **§ 43 Abs 2:** „In der Baugenehmigung ist eine angemessene, höchstens jedoch dreijährige Frist vorzuschreiben, innerhalb welcher der Bau auszuführen ist.“
* **§ 49a Abs 2:** „Die Generalrevision hat spätestens 40 Jahre nach Erteilung der erstmaligen Betriebsbewilligung für die Seilbahn, sodann wiederkehrend alle 30 Jahre zu erfolgen.“
* **§ 25 Abs 1:** „Die Konzession wird unter Bedachtnahme auf das öffentliche Interesse in der Regel auf eine Dauer von 50 Jahren verliehen.“ (Regelwert, kein Anspruch; nicht als Festwert modelliert.)

## Rechtsprechung

VwGH, Rechtssätze zur Norm ‚SeilbG‘ (zwanzig Treffer, abgefragt am 21., gelesen am 22. Dezember 2026). Keiner
betrifft die hier modellierten Fristen der §§ 27 Z 2, 28 Abs 1, 3 und 4 oder 49a.

VwGH, Entscheidungstexte (22. Dezember 2026): Norm ‚SeilbG‘ 16 Treffer, Suchworte ‚Einstellungsfrist Seilbahn‘ kein
Treffer, ‚Verlängerung der Konzession Seilbahn‘ drei Treffer (zwei davon unter den 16, der dritte von 1975 zum
Eisenbahngesetz 1957). In den 16 wurde keine Aussage zu diesen Fristen gefunden; ein Teil wurde nur nach Stichworten
geprüft, nicht ganz gelesen. Andere Gerichte: nicht abgefragt. **Keine Rechtsprechungssätze in diesem Modul.**

Unter diesen Rechtssätzen betrifft eine Entscheidung das Verlängerungsverfahren nach § 28; es geht um die Parteistellung,
keine Frist, und ist nicht modelliert (VwGH 21. 1. 2019, Ra 2018/03/0118):

* ECLI:AT:VWGH:2019:RA2018030118.L02: »Aus § 40 SeilbG 2003, der eine Parteistellung von Eigentümern betroffener Liegenschaften oder daran dinglich Berechtigter lediglich für das seilbahnrechtliche Bauverfahren vorsieht, kann nicht abgeleitet werden, dass dem Eigentümer einer betroffenen Liegenschaft Parteistellung in einem Konzessionsverlängerungsverfahren betreffend die in Rede stehende Seilbahn zukäme.«

## Befunde

* **Verlängerungsantrag mit Fenster (`verlaengerungsAntrag_gdw`):** Ein Antrag ist genau dann rechtzeitig, wenn er
  zwischen 36 und 12 Monate vor Ablauf eingeht (beide Grenzen eingeschlossen). Früher als 36 Monate vorher kann er noch nicht
  gestellt werden (§ 28 Abs 4; welche Folge ein früherer Antrag hat, sagt der Text nicht), weniger als 12 Monate vorher ist er
  verspätet (§ 28 Abs 1 Satz 2). Für einen Antrag nach dem Ablauf gibt das Modell einen eigenen Ausgang (`nachAblauf`): nach
  § 26 Z 1 erlischt die Konzession mit Zeitablauf, und § 28 regelt diesen Antrag nicht ausdrücklich.
* **Die gewährte Verlängerung nach § 27 Z 2 hat zwei Lesarten (`einstellung_lesarten_offen`):** ‚dieser Frist‘ kann die
  Dreimonatsfrist oder die Einstellungsfrist meinen. Wo beide Lesarten dasselbe ergeben, ist das Ergebnis entschieden, sonst offen.
* **Verlängerung um ein Jahr (`entscheidung_spaet_verlaengert_gdw`):** Wird über einen rechtzeitigen Antrag nicht spätestens
  sechs Monate vor Ablauf entschieden, gilt die Konzession als um ein Jahr verlängert (§ 28 Abs 3 Satz 2), sofern die
  Fristüberschreitung nicht auf das Verhalten des Antragstellers zurückzuführen ist (Wertung). Ob das auch für einen zu
  früh gestellten Antrag gilt, ist offen. Der Text sagt ‚auf ein Jahr verlängert‘; das Modell liest das als ein weiteres Jahr
  ab dem Ablauf (Lesart; wann dieses Jahr beginnt, sagt der Text nicht ausdrücklich).
* **Generalrevision (`generalrevisionGrundfrist`):** § 49a Abs 2 gibt nur die Grundfrist (40 Jahre, dann alle 30 Jahre). Die
  SeilGV setzt in § 4 für bestimmte Seilbahnen andere Fälligkeiten (verlängerte Konzession, grundlegende Erneuerung,
  Wiederaufstellung, Übergangsfristen für bestehende Anlagen, Fristerstreckung); diese sind nicht modelliert.

**Annahmen:** (1) Zeitpunkte sind ganze Monate seit einem gemeinsamen Nullpunkt. ‚Ein Jahr‘ und ‚drei Jahre‘ sind
12 und 36 Monate; die tagesgenaue Zählung ist nicht modelliert, auch nicht, ob sich ein Fristende an einem Samstag, Sonntag
oder Feiertag verschiebt (damit ist nicht gesagt, dass es sich nicht verschiebt). (2) Die Monatsgrenzen (‚spätestens‘, ‚frühestens‘, ‚binnen‘)
sind als Schwellen gelesen, die noch eingehalten werden, wenn sie genau erreicht sind (Lesart, am Grenzfall getestet).

## Nicht modelliert

* Die Festlegung der Konzessionsdauer („in der Regel 50 Jahre“, § 25 Abs 1) ist ein Regelwert und nicht als Recht
  modelliert; ebenso die Betriebspflicht (§ 25 Abs 2 zweiter Teil), die Konzessionsentziehung nach § 27 Z 1 und 3.
* Der Verlängerungszeitraum nach § 28 Abs 3 Satz 1 („im Einzelfall unter Berücksichtigung der öffentlichen Interessen“)
  und die Verlängerung bis zur Entscheidung nach § 28 Abs 3 Satz 3.
* Die Fälligkeit nach der SeilGV (BGBl. II Nr. 224/2024): § 4 Abs 2 (verlängerte Konzession, um höchstens oder mehr als 30 Jahre,
  grundlegende Erneuerung, Wiederaufstellung, nicht öffentliche Seilbahnen) und § 4 Abs 3 (Übergangsfristen für
  bestehende Seilbahnen, 3 bis 7 Jahre nach Inkrafttreten je nach Erteilungsdatum der Betriebsbewilligung).
* Die Fälligkeit nach § 4 Abs 4 bis 6 SeilGV (Ersatztag, Fristerstreckung, Verlängerung bis zur Bestätigung) und die nach altem
  § 28 weiterzuführenden Verfahren (§ 16 SeilGV).
* Die Betriebseröffnungsfrist (§ 25 Abs 2 erster Halbsatz), das Erlöschen nach § 26 Z 2 bis 6, die Baufrist (§ 43 Abs 2,
  nur zitiert), § 28 Abs 2 (öffentliches Interesse an der Verlängerung) und § 49a Abs 4 bis 7 (Durchführung, Folgen der
  versäumten Frist).
* Die Änderung des Generalrevisions-Zeitpunkts nach einer grundlegenden Erneuerung (§ 49a Abs 3) sowie die
  Ausnahmen für vor dem 3. Mai 2004 in Betrieb genommene Seilbahnen (§ 49a Abs 8).
* Die wiederkehrenden Überprüfungen nach § 49 (fünfjährige Zeitabstände) und die Abtragung (§ 52).
* Übergang: Nach § 120 Abs 1 gelten die beim Inkrafttreten des Gesetzes für bereits in Betrieb befindliche Seilbahnen erteilten
  Konzessionen als solche nach diesem Gesetz. Die Hemmung der Fristen der §§ 27 Z 2 und 28 Abs 1 und 3 in der COVID-19-Krise
  (§ 121: Fristen, die nach dem 13. März 2020 abgelaufen wären, bis 30. April 2020; eine Verlängerung durch Verordnung bis
  längstens 31. Dezember 2021 war möglich, nicht geprüft) ist nicht berücksichtigt; die Funktionen gelten nicht für
  Fristen, die davon betroffen sind.
* Anwendungsbereich und Begriffsbestimmungen (§§ 1 bis 3, darunter in § 2 die Schlepplifte): Was eine Seilbahn oder ein
  Schlepplift ist, ist Eingabe.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 27 Z 2, 28 Abs 1, 3, 4, 49a Abs 2 SeilbG | `verlaengerungsAntrag_gdw`, `einstellung_lesarten_offen`, `entscheidung_spaet_verlaengert_gdw`

namespace AustrianLawLean.SeilbG.Konzession

open AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.WertungSchnittstelle

/-- Ergebnis der Prüfung eines Verlängerungsantrags nach § 28 Abs 1 und 4 SeilbG. -/
inductive VerlaengerungsAntrag where
  /-- § 28 Abs 4: kann noch nicht gestellt werden (mehr als 36 Monate vor Ablauf). -/
  | zuFrueh
  /-- § 28 Abs 1 Satz 2: spätestens ein Jahr (12 Monate) vor Ablauf eingebracht (höchstens 36 Monate vorher, Abs 4). -/
  | rechtzeitig
  /-- § 28 Abs 1 Satz 2: zulässig, gilt aber als verspätet eingebracht. -/
  | verspaetet
  /-- Erst nach dem Ablauf eingebracht: nicht ausdrücklich geregelt (§ 26 Z 1: Erlöschen mit Zeitablauf). -/
  | nachAblauf
  deriving DecidableEq, Repr

/-- § 28 Abs 1 und 4 SeilbG: `ablauf` und `eingang` in Monaten seit demselben Nullpunkt. -/
def verlaengerungsAntrag (ablauf eingang : Nat) : VerlaengerungsAntrag :=
  if ablauf < eingang then .nachAblauf
  else if 36 < ablauf - eingang then .zuFrueh
  else if 12 ≤ ablauf - eingang then .rechtzeitig
  else .verspaetet

/-- Der Antrag ist genau dann rechtzeitig, wenn er höchstens 36 und mindestens 12 Monate vor dem Ablauf eingeht. -/
theorem verlaengerungsAntrag_gdw (ablauf eingang : Nat) :
    verlaengerungsAntrag ablauf eingang = .rechtzeitig ↔
      ablauf ≤ eingang + 36 ∧ eingang + 12 ≤ ablauf := by
  unfold verlaengerungsAntrag
  by_cases h0 : ablauf < eingang <;> by_cases h1 : 36 < ablauf - eingang <;>
    by_cases h2 : 12 ≤ ablauf - eingang <;> simp [h0, h1, h2] <;> omega

/-- Beispiel zum Satz: Ablauf im Monat 100, Antrag im Monat 70. -/
example : verlaengerungsAntrag 100 70 = .rechtzeitig :=
  (verlaengerungsAntrag_gdw 100 70).2 (by omega)

/-- Grenzen des Fensters (§ 28 Abs 1 und 4): 36 Monate vorher schon möglich, 37 noch nicht; 12 Monate vorher rechtzeitig,
11 Monate vorher verspätet; am Ablaufmonat verspätet, danach eigener Ausgang. Ablauf im Monat 100. -/
theorem verlaengerung_grenzen :
    verlaengerungsAntrag 100 64 = .rechtzeitig ∧ verlaengerungsAntrag 100 63 = .zuFrueh ∧
    verlaengerungsAntrag 100 88 = .rechtzeitig ∧ verlaengerungsAntrag 100 89 = .verspaetet ∧
    verlaengerungsAntrag 100 100 = .verspaetet ∧ verlaengerungsAntrag 100 101 = .nachAblauf := by
  decide

/-- Stand der einmaligen Verlängerung nach § 27 Z 2 zweiter Halbsatz SeilbG. -/
inductive Verlaengerung where
  /-- Kein Antrag, oder der Antrag wurde nicht bewilligt. -/
  | keine
  /-- Begründeter Antrag gestellt, noch nicht entschieden. -/
  | beantragt
  /-- Bewilligt; `neuesFristende` ist der im Bescheid genannte Monat. -/
  | gewaehrt (neuesFristende : Nat)
  deriving DecidableEq, Repr

/-- Ergebnis der Betriebseinstellung nach § 27 Z 2 SeilbG (nur Z 2; Z 1 und 3 werden nicht geprüft). -/
inductive EinstellungsFolge where
  | keineEntziehungNachZ2
  | entziehungNachZ2
  | offen
  /-- Das bewilligte neue Fristende liegt vor dem Ende der Einstellungsfrist: keine Verlängerung. -/
  | ungueltig
  deriving DecidableEq, Repr

/-- § 27 Z 2 SeilbG: `ende` ist das Ende der Einstellungsfrist, `wiederaufnahme` der Monat der Wiederaufnahme.
Feststehend schlägt offen: Liegt die Wiederaufnahme innerhalb von drei Monaten, kommt es auf die Verlängerung nicht an.
Bei einer bewilligten Verlängerung bis `n` gibt es zwei Lesarten von ‚dieser Frist‘: `n` ist das neue Ende der
Dreimonatsfrist, oder `n` ist das neue Ende der Einstellungsfrist, an das sich die drei Monate anschließen. Ein `n` vor `ende`
ist keine Verlängerung: `ungueltig`. -/
def einstellungsFolge (ende wiederaufnahme : Nat) (verlaengerung : Verlaengerung) : EinstellungsFolge :=
  if wiederaufnahme ≤ ende + 3 then .keineEntziehungNachZ2
  else match verlaengerung with
    | .keine => .entziehungNachZ2
    | .beantragt => .offen
    | .gewaehrt n =>
      if n < ende then .ungueltig
      else if wiederaufnahme ≤ n then .keineEntziehungNachZ2
      else if n + 3 < wiederaufnahme then .entziehungNachZ2
      else .offen

/-- Zwischen den beiden Lesarten der bewilligten Verlängerung ist das Ergebnis offen. -/
theorem einstellung_lesarten_offen (ende n w : Nat) (h : ende ≤ n) (h0 : ende + 3 < w) (h1 : n < w) (h2 : w ≤ n + 3) :
    einstellungsFolge ende w (.gewaehrt n) = .offen := by
  have a : ¬ w ≤ ende + 3 := by omega
  have d : ¬ n < ende := by omega
  have b : ¬ w ≤ n := by omega
  have c : ¬ n + 3 < w := by omega
  simp [einstellungsFolge, a, b, c, d]

/-- Beispiel zum Satz: Einstellungsfrist bis Monat 10, Verlängerung bis Monat 14, Wiederaufnahme im Monat 15. -/
example : einstellungsFolge 10 15 (.gewaehrt 14) = .offen :=
  einstellung_lesarten_offen 10 14 15 (by omega) (by omega) (by omega) (by omega)

/-- Alle Ausgänge und beide Seiten der Grenzen. -/
example : einstellungsFolge 10 13 .keine = .keineEntziehungNachZ2 ∧ einstellungsFolge 10 14 .keine = .entziehungNachZ2 ∧
    einstellungsFolge 10 14 .beantragt = .offen ∧ einstellungsFolge 10 14 (.gewaehrt 14) = .keineEntziehungNachZ2 ∧
    einstellungsFolge 10 17 (.gewaehrt 14) = .offen ∧ einstellungsFolge 10 18 (.gewaehrt 14) = .entziehungNachZ2 ∧
    einstellungsFolge 10 14 (.gewaehrt 9) = .ungueltig ∧ einstellungsFolge 10 14 (.gewaehrt 10) = .entziehungNachZ2 := by
  decide

/-- Rechtsfolge der späten Entscheidung nach § 28 Abs 3 Satz 2 SeilbG. -/
inductive SpaetFolge where
  | verlaengertUmEinJahr
  /-- Satz 2 greift nicht (über Satz 3 zum verspäteten Antrag sagt das nichts). -/
  | nichtNachSatz2
  | offen
  deriving DecidableEq, Repr

instance : Verfeinerbar SpaetFolge := Verfeinerbar.flach SpaetFolge.offen

/-- § 28 Abs 3 Satz 2 SeilbG: Wird über einen rechtzeitigen Antrag nicht spätestens sechs Monate vor Ablauf entschieden
(`ablauf < entscheid + 6`), gilt die Konzession als um ein Jahr verlängert, sofern die Fristüberschreitung nicht auf das
Verhalten des Antragstellers zurückzuführen ist (`verursacht`, Wertung). Ohne die Verordnung nach § 49a Abs 8
(`inKraft = false`) gilt die frühere, nicht modellierte Fassung: offen. Ob ein zu früh gestellter Antrag (§ 28 Abs 4) als
‚rechtzeitig eingebracht‘ zählt, sagt der Text nicht: offen, außer wenn schon die Entscheidung in der Frist oder das
Verhalten des Antragstellers Satz 2 ausschließt. -/
def entscheidungSpaetVerlaengert (inKraft : Bool) (antrag : VerlaengerungsAntrag) (ablauf entscheid : Nat)
    (verursacht : Wertung := .offen) : SpaetFolge :=
  if inKraft = false then .offen
  else if antrag = .verspaetet ∨ antrag = .nachAblauf ∨ entscheid + 6 ≤ ablauf then .nichtNachSatz2
  else match verursacht with
    | .ja => .nichtNachSatz2
    | .nein => if antrag = .rechtzeitig then .verlaengertUmEinJahr else .offen
    | .offen => .offen

/-- Entscheidet man die offene Wertung, ändert sich nichts Entschiedenes. -/
theorem entscheidungSpaet_monoton (inKraft : Bool) (antrag : VerlaengerungsAntrag) (ablauf entscheid : Nat) :
    Monoton (fun w : Wertung => entscheidungSpaetVerlaengert inKraft antrag ablauf entscheid w) := by
  intro w w' h
  rcases h with h | h
  · subst h
    show entscheidungSpaetVerlaengert inKraft antrag ablauf entscheid .offen = .offen ∨
      entscheidungSpaetVerlaengert inKraft antrag ablauf entscheid .offen =
        entscheidungSpaetVerlaengert inKraft antrag ablauf entscheid w'
    unfold entscheidungSpaetVerlaengert
    by_cases hk : inKraft = false
    · exact Or.inl (by simp [hk])
    · by_cases hc : antrag = .verspaetet ∨ antrag = .nachAblauf ∨ entscheid + 6 ≤ ablauf
      · exact Or.inr (by simp [hk, hc])
      · exact Or.inl (by simp [hk, hc])
  · subst h; exact Or.inr rfl

/-- Beispiel zum Satz: offene und entschiedene Wertung. -/
example := entscheidungSpaet_monoton true .rechtzeitig 100 99 .offen .ja (Or.inl rfl)

/-- Bei rechtzeitigem Antrag ohne Verursachung verlängert sich die Konzession genau dann um ein Jahr, wenn weniger als
sechs Monate vor Ablauf noch nicht entschieden war. -/
theorem entscheidung_spaet_verlaengert_gdw (ablauf entscheid : Nat) :
    entscheidungSpaetVerlaengert true .rechtzeitig ablauf entscheid .nein = .verlaengertUmEinJahr ↔
      ablauf < entscheid + 6 := by
  by_cases h : entscheid + 6 ≤ ablauf <;> simp [entscheidungSpaetVerlaengert, h] <;> omega

/-- Beispiel zum Satz: Ablauf im Monat 100, Entscheidung im Monat 97. -/
example : entscheidungSpaetVerlaengert true .rechtzeitig 100 97 .nein = .verlaengertUmEinJahr :=
  (entscheidung_spaet_verlaengert_gdw 100 97).2 (by omega)

/-- Zu früh gestellter Antrag: offen, außer die Entscheidung kam rechtzeitig oder die Verspätung ist verursacht. -/
example : entscheidungSpaetVerlaengert true .zuFrueh 100 99 .nein = .offen ∧
    entscheidungSpaetVerlaengert true .zuFrueh 100 94 .nein = .nichtNachSatz2 ∧
    entscheidungSpaetVerlaengert true .zuFrueh 100 99 .ja = .nichtNachSatz2 := by decide

/-- Grenzfall: eine Entscheidung genau sechs Monate vor Ablauf verlängert nichts, einen Monat später schon. -/
theorem entscheidung_spaet_verlaengert_grenze :
    entscheidungSpaetVerlaengert true .rechtzeitig 100 94 .nein = .nichtNachSatz2 ∧
    entscheidungSpaetVerlaengert true .rechtzeitig 100 95 .nein = .verlaengertUmEinJahr := by decide

/-- Die übrigen Ausgänge: verursacht, ungeklärt, verspäteter Antrag, ohne Verordnung. -/
example : entscheidungSpaetVerlaengert true .rechtzeitig 100 99 .ja = .nichtNachSatz2 ∧
    entscheidungSpaetVerlaengert true .rechtzeitig 100 99 = .offen ∧
    entscheidungSpaetVerlaengert true .verspaetet 100 99 .nein = .nichtNachSatz2 ∧
    entscheidungSpaetVerlaengert false .rechtzeitig 100 99 .nein = .offen := by decide

/-- Grundfrist der k-ten Generalrevision (k = 0 die erste) nach § 49a Abs 2 SeilbG, ab der erstmaligen
Betriebsbewilligung `bewilligung` in Monaten. Nicht die Fälligkeit nach § 4 SeilGV. Kein Wert (`none`) für Schlepplifte,
die § 49a Abs 1 ausnimmt, und ohne die Verordnung nach § 49a Abs 8 (frühere Rechtslage, nicht modelliert). -/
def generalrevisionGrundfrist (inKraft schlepplift : Bool) (bewilligung k : Nat) : Option Nat :=
  if inKraft && !schlepplift then some (bewilligung + 480 + 360 * k) else none

/-- Beispiele: erste und zweite Generalrevision, und ohne Verordnung kein Wert. -/
example : generalrevisionGrundfrist true false 0 0 = some 480 ∧ generalrevisionGrundfrist true false 0 1 = some 840 ∧
    generalrevisionGrundfrist false false 0 0 = none ∧ generalrevisionGrundfrist true true 0 0 = none := by decide

/-- Ausgewiesen (entfaltet nur die Definition): Die Grundfristen folgen im Abstand von 30 Jahren. -/
theorem generalrevision_frist_abstand (bewilligung k : Nat) :
    generalrevisionGrundfrist true false bewilligung (k + 1) = some (bewilligung + 480 + 360 * k + 360) := by
  have h : bewilligung + 480 + 360 * (k + 1) = bewilligung + 480 + 360 * k + 360 := by omega
  rw [← h]
  rfl

/-- Beispiel zum Satz. -/
example : generalrevisionGrundfrist true false 12 1 = some 852 := generalrevision_frist_abstand 12 0

end AustrianLawLean.SeilbG.Konzession
