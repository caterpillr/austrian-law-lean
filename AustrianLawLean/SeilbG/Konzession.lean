/-!
# Seilbahn-Konzession: Fristen, Verlängerung, Betriebseinstellung und Generalrevision (SeilbG 2003)

Fassung: RIS, Gesamtfassung des Seilbahngesetzes 2003 (Gesetzesnummer 20002994), Stand 21. Dezember 2026.
Dokumentnummern der Paragraphen aus der Titelsuche des RIS (`NOR…`): § 25 `NOR40209219`, § 26 `NOR40209220`,
§ 27 `NOR40209221`, § 28 `NOR40209291`, § 43 `NOR40209233`, § 49a `NOR40209295`, Kopf § 0 `NOR30003262`.
CC BY 4.0, Quelle: Rechtsinformationssystem des Bundes (RIS).

**Inkrafttreten (§ 122 Abs 4 Z 2 SeilbG):** Danach treten § 28 Abs 2 und 3 sowie § 49a Abs 1 bis 7 in der Fassung von BGBl. I
Nr. 79/2018 „gleichzeitig mit der gemäß § 49a Abs. 8 erlassenen Verordnung in Kraft“ (Anmerkung: vgl. BGBl. II Nr. 224/2024, die
Seilbahn-Generalrevisionsverordnung, SeilGV; dieser Satz steht in § 122, nicht in § 28 oder § 49a). Nach deren § 19 tritt die
SeilGV „am 1. November 2024 in Kraft“ (Zitat aus der SeilGV, nicht aus dem SeilbG). Die Rechtslage
(Stand 21. Dezember 2026) ist also: die Regeln gelten. Die Funktionen nehmen das trotzdem als Eingabe
(`inKraft`), damit ein künftiger Stichtag nicht still durchschlägt; ist die Eingabe `false`, liefern sie `false` bzw. `none`,
nicht „nein“.

Zitate (Wortlaut RIS):
* **§ 25 Abs 2:** „In der Konzession sind eine dem Zweck der Seilbahn angepasste, höchstens dreijährige, Betriebseröffnungsfrist sowie die betriebspflichtigen Zeiträume festzulegen.“
* **§ 27 Z 2:** „bei zeitlich begrenzter Betriebseinstellung der öffentliche Verkehr nicht binnen drei Monaten nach Ablauf der Einstellungsfrist aufgenommen wird; eine einmalige Verlängerung dieser Frist ist über begründeten Antrag zulässig“
* **§ 28 Abs 1:** „Eine Verlängerung der Konzession ist zulässig. Ein Antrag hiefür ist spätestens ein Jahr vor Ablauf der Konzession bei der Behörde einzubringen, andernfalls ist der Antrag zulässig, gilt aber als verspätet eingebracht.“
* **§ 28 Abs 3:** „Wird über einen rechtzeitig eingebrachten Antrag nicht spätestens sechs Monate vor Ablauf der Konzessionsdauer entschieden, so gilt, sofern die Fristüberschreitung nicht auf das Verhalten des Antragstellers zurückzuführen ist, diese als auf ein Jahr verlängert.“
* **§ 28 Abs 4:** „Ein Antrag auf Verlängerung der Konzession kann frühestens drei Jahre vor Ablauf der Konzession gestellt werden.“
* **§ 43 Abs 2:** „In der Baugenehmigung ist eine angemessene, höchstens jedoch dreijährige Frist vorzuschreiben, innerhalb welcher der Bau auszuführen ist.“
* **§ 49a Abs 2:** „Die Generalrevision hat spätestens 40 Jahre nach Erteilung der erstmaligen Betriebsbewilligung für die Seilbahn, sodann wiederkehrend alle 30 Jahre zu erfolgen.“
* **§ 25 Abs 1:** „Die Konzession wird unter Bedachtnahme auf das öffentliche Interesse in der Regel auf eine Dauer von 50 Jahren verliehen.“ (Regelwert, kein Anspruch; nicht als Festwert modelliert.)

## Rechtsprechung

Abgefragt: VwGH, Norm „SeilbG“ (RIS-Liste, zwanzig Treffer, alle im Sachgebiet „93 Eisenbahn“). Volltexte zu den
Rechtssätzen zu den Fristen wurden nicht gelesen; daher **keine Rechtsprechungssätze in diesem Modul**. Die Liste
nennt u. a. Ra 2025/03/0060 (27. 6. 2025) und Ra 2019/03/0154 (25. 2. 2020); ob sie Fristen betreffen, ist ungeprüft.

## Befunde

* **Verlängerungsantrag mit Fenster (`verlaengerungsAntrag_gdw`):** Ein Antrag ist genau dann rechtzeitig, wenn er
  zwischen 36 und 12 Monate vor Ablauf eingeht (beide Grenzen eingeschlossen). Früher als 36 Monate vorher ist er
  nicht zulässig (§ 28 Abs 4), weniger als 12 Monate vorher ist er verspätet (§ 28 Abs 1 Satz 2).
* **Feststehend schlägt offen (`einstellung_rechtzeitig_nie_entzug`):** Nimmt der Betreiber den Betrieb binnen
  drei Monaten nach Ende der Einstellung wieder auf, gibt es keine Entziehung nach § 27 Z 2, auch wenn eine
  Verlängerung beantragt ist. Die Entziehung nach § 27 Z 1 und 3 ist davon nicht berührt (nicht modelliert).
  Eine Verlängerung ist nur dann offen, wenn die Wiederaufnahme später kommt.
* **Verlängerung um ein Jahr (`entscheidungSpaetVerlaengert`):** Kommt die Entscheidung über einen rechtzeitigen
  Antrag weniger als sechs Monate vor Ablauf, gilt die Konzession als um ein Jahr verlängert (§ 28 Abs 3 **Satz 2**),
  sofern der Antragsteller die Verzögerung nicht verursacht hat. Das gilt nur, wenn die Verordnung nach § 49a Abs 8 in
  Kraft ist.
* **Generalrevision, gesetzliche Grundfrist (`generalrevisionFrist`, `generalrevision_erste_frist`):** Nach § 49a Abs 2 läuft die erste Frist 40 Jahre
  (480 Monate) ab der erstmaligen Betriebsbewilligung, jede weitere 30 Jahre (360 Monate) später. Die SeilGV setzt in
  § 4 Abs 2 und 3 für bestimmte Seilbahnen (verlängerte Konzession, grundlegende Erneuerung, wiederaufgestellte Anlagen,
  Übergangsfristen für bestehende Seilbahnen) **abweichende Fälligkeiten**. Die Funktion gibt deshalb nur die Grundfrist
  des Gesetzes, nicht die maßgebliche Fälligkeit im Einzelfall; diese ist nicht modelliert.

**Annahmen:** (1) Zeitpunkte sind ganze Monate seit einem gemeinsamen Nullpunkt. „Ein Jahr“ und „drei Jahre“ sind
12 und 36 Monate; die tagesgenaue Zählung ist nicht modelliert. (2) Die Monatsgrenzen („spätestens“, „frühestens“)
sind als Schwellen gelesen, die noch eingehalten werden, wenn sie genau erreicht sind (Lesart, am Grenzfall getestet).
(3) Die Verlängerungsdauer nach § 27 Z 2 (einmalige Verlängerung der Wiederaufnahmefrist) steht nicht im Gesetz; deshalb
liefert die Funktion dann `offen`. (4) Ein Antrag nach dem Ablauf gilt als verspätet und zulässig (wie § 28 Abs 1 Satz 2);
der Text sagt dazu nichts ausdrücklich (Lesart).

## Nicht modelliert

* Die Festlegung der Konzessionsdauer („in der Regel 50 Jahre“, § 25 Abs 1) ist ein Regelwert und nicht als Recht
  modelliert; ebenso die Betriebspflicht (§ 25 Abs 2 zweiter Teil), die Konzessionsentziehung nach § 27 Z 1 und 3.
* Der Verlängerungszeitraum nach § 28 Abs 3 Satz 1 („im Einzelfall unter Berücksichtigung der öffentlichen Interessen“)
  und die Verlängerung bis zur Entscheidung nach § 28 Abs 3 Satz 3.
* Die Fälligkeit nach der SeilGV (BGBl. II Nr. 224/2024): § 4 Abs 2 (Verlängerung der Konzession um mehr als 30 Jahre,
  grundlegende Erneuerung, Wiederaufstellung, nicht öffentliche Seilbahnen) und § 4 Abs 3 (Übergangsfristen für
  bestehende Seilbahnen, 3 bis 7 Jahre nach Inkrafttreten je nach Erteilungsdatum der Betriebsbewilligung).
* Die Änderung des Generalrevisions-Zeitpunkts nach einer grundlegenden Erneuerung (§ 49a Abs 3) sowie die
  Ausnahmen für Schlepplifte (§ 49a Abs 1) und vor dem 3. Mai 2004 in Betrieb genommene Seilbahnen (§ 49a Abs 8).
* Die wiederkehrenden Überprüfungen nach § 49 (fünfjährige Zeitabstände) und die Abtragung (§ 52).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 27 Z 2, 28 Abs 1, 3, 4, 49a Abs 2 SeilbG | `verlaengerungsAntrag_gdw`, `einstellung_rechtzeitig_nie_entzug`, `entscheidung_spaet_verlaengert_grenze`, `generalrevision_erste_frist`

namespace AustrianLawLean.SeilbG.Konzession

/-- Ergebnis der Prüfung eines Verlängerungsantrags nach § 28 Abs 1 und 4 SeilbG. -/
inductive VerlaengerungsAntrag where
  /-- § 28 Abs 4: früher als drei Jahre (36 Monate) vor Ablauf nicht zulässig. -/
  | zuFrueh
  /-- § 28 Abs 1 Satz 1: spätestens ein Jahr (12 Monate) vor Ablauf eingebracht. -/
  | rechtzeitig
  /-- § 28 Abs 1 Satz 2: zulässig, gilt aber als verspätet eingebracht. -/
  | verspaetet
  deriving DecidableEq, Repr

/-- § 28 Abs 1 und 4 SeilbG: Eingabe `eingang` und Ablauf `ablauf` in Monaten seit demselben Nullpunkt.
Vor Ablauf liegen `ablauf - eingang` Monate; ist der Antrag erst nach Ablauf eingegangen, liegen 0 Monate davor
(Lesart: dann gilt § 28 Abs 1 Satz 2, zulässig, aber verspätet). -/
def verlaengerungsAntrag (ablauf eingang : Nat) : VerlaengerungsAntrag :=
  let vorAblauf := ablauf - eingang
  if 36 < vorAblauf then .zuFrueh
  else if 12 ≤ vorAblauf then .rechtzeitig
  else .verspaetet

/-- Satz zum Verlängerungsfenster: Der Antrag ist genau dann rechtzeitig, wenn er nicht vor dem Ablauf
36 Monate vorher und nicht erst weniger als 12 Monate vorher eingeht (eingang ≤ ablauf). -/
theorem verlaengerungsAntrag_gdw (ablauf eingang : Nat) (h : eingang ≤ ablauf) :
    verlaengerungsAntrag ablauf eingang = .rechtzeitig ↔
      ablauf ≤ eingang + 36 ∧ eingang + 12 ≤ ablauf := by
  unfold verlaengerungsAntrag
  dsimp only
  by_cases h1 : 36 < ablauf - eingang <;> by_cases h2 : 12 ≤ ablauf - eingang <;> simp [h1, h2] <;> omega

/-- Grenzen des Fensters (§ 28 Abs 1 und 4): 36 Monate vorher noch zulässig, 37 nicht mehr;
12 Monate vorher rechtzeitig, 11 Monate vorher verspätet. Ablauf bei 100 Monaten. -/
theorem verlaengerung_grenzen :
    verlaengerungsAntrag 100 64 = .rechtzeitig ∧ verlaengerungsAntrag 100 63 = .zuFrueh ∧
    verlaengerungsAntrag 100 88 = .rechtzeitig ∧ verlaengerungsAntrag 100 89 = .verspaetet := by
  decide

/-- Beispiel: alle drei Ausgänge kommen vor. -/
example : verlaengerungsAntrag 100 50 = .zuFrueh ∧ verlaengerungsAntrag 100 70 = .rechtzeitig ∧
    verlaengerungsAntrag 100 95 = .verspaetet := by decide

/-- Ergebnis der Betriebseinstellung nach § 27 Z 2 SeilbG. -/
inductive EinstellungsFolge where
  /-- Die Wiederaufnahme erfolgt binnen drei Monaten nach Ende der Einstellungsfrist. -/
  | keineEntziehung
  /-- Die Konzession ist zu entziehen (keine Verlängerung nach § 27 Z 2 zweiter Halbsatz). -/
  | entziehung
  /-- Die Wiederaufnahme ist verspätet, aber die einmalige Verlängerung ist beantragt; ihre Dauer steht
  nicht im Gesetz, deshalb offen. -/
  | offen
  deriving DecidableEq, Repr

/-- § 27 Z 2 SeilbG: `ende` ist das Ende der Einstellungsfrist, `wiederaufnahme` der Tag der Wiederaufnahme
(beides in Monaten), `verlaengert` ob die einmalige Verlängerung über begründeten Antrag gewährt wurde.
Feststehend schlägt offen: Liegt die Wiederaufnahme innerhalb von drei Monaten, gibt es keine Entziehung,
gleichgültig welche Verlängerung beantragt ist. -/
def einstellungsFolge (ende wiederaufnahme : Nat) (verlaengert : Bool) : EinstellungsFolge :=
  if wiederaufnahme ≤ ende + 3 then .keineEntziehung
  else if verlaengert then .offen
  else .entziehung

/-- Feststehend schlägt offen: Wird binnen drei Monaten wieder aufgenommen, gibt es keine Entziehung nach § 27 Z 2,
unabhängig von einer Verlängerung (die Entziehung nach Z 1 und 3 ist hier nicht geprüft). -/
theorem einstellung_rechtzeitig_nie_entzug (ende wiederaufnahme : Nat) (v : Bool)
    (h : wiederaufnahme ≤ ende + 3) :
    einstellungsFolge ende wiederaufnahme v = .keineEntziehung := by
  unfold einstellungsFolge
  simp [h]

/-- Beispiel: drei Monate nach Ende ist es noch rechtzeitig, vier Monate nicht mehr; mit Verlängerung offen. -/
example : einstellungsFolge 10 13 false = .keineEntziehung ∧
    einstellungsFolge 10 14 false = .entziehung ∧
    einstellungsFolge 10 14 true = .offen := by decide

/-- § 28 Abs 3 Satz 2 SeilbG (Rechtsfolge der späten Entscheidung): Kommt die Entscheidung über einen rechtzeitigen
Antrag weniger als sechs Monate vor Ablauf (`entscheid + 6 > ablauf`), gilt die Konzession als um ein Jahr verlängert,
außer die Fristüberschreitung geht auf das Verhalten des Antragstellers zurück. `antrag` ist das Ergebnis von
`verlaengerungsAntrag` (nur `rechtzeitig` zählt, § 28 Abs 3 nennt nur den rechtzeitigen Antrag). `inKraft` ist die
Verordnung nach § 49a Abs 8 (Eingabe, siehe Dateikopf); `antragstellerVerursacht` ist eine Tatsache (Eingabe ohne
Voreinstellung). Der Rückgabewert `false` heißt nur „tritt nicht ein“, nicht „nein“ in der Sache. -/
def entscheidungSpaetVerlaengert (inKraft : Bool) (antrag : VerlaengerungsAntrag) (ablauf entscheid : Nat)
    (antragstellerVerursacht : Bool) : Bool :=
  inKraft && decide (antrag = .rechtzeitig) && decide (ablauf < entscheid + 6) && !antragstellerVerursacht

/-- Grenzfall: eine Entscheidung genau sechs Monate vor Ablauf verlängert nichts, einen Monat später schon. -/
theorem entscheidung_spaet_verlaengert_grenze :
    entscheidungSpaetVerlaengert true .rechtzeitig 100 94 false = false ∧
    entscheidungSpaetVerlaengert true .rechtzeitig 100 95 false = true := by decide

/-- Beispiel für die Sperre: Ohne Verordnung entsteht keine Verlängerung, auch bei spätem Bescheid. -/
example : entscheidungSpaetVerlaengert false .rechtzeitig 100 99 false = false := by decide

/-- Rechtsfolge nur für verspätete Entscheidung, die der Antragsteller nicht verursacht hat. -/
example : entscheidungSpaetVerlaengert true .rechtzeitig 100 99 true = false ∧
    entscheidungSpaetVerlaengert true .verspaetet 100 99 false = false := by decide

/-- Gesetzliche Grundfrist der k-ten Generalrevision (k = 0 die erste) nach § 49a Abs 2 SeilbG, ab der erstmaligen
Betriebsbewilligung `bewilligung` in Monaten: 480 Monate (40 Jahre) für die erste, danach jeweils 360 Monate (30 Jahre)
mehr. Nicht die Fälligkeit nach § 4 SeilGV (siehe Befunde). Ist die Verordnung nach § 49a Abs 8 nicht in Kraft
(`inKraft = false`), gibt es keinen Wert (`none`, nicht „keine Frist“). -/
def generalrevisionFrist (inKraft : Bool) (bewilligung k : Nat) : Option Nat :=
  if inKraft then some (bewilligung + 480 + 360 * k) else none

/-- Beispiele: erste und zweite Generalrevision, und ohne Verordnung kein Wert. -/
example : generalrevisionFrist true 0 0 = some 480 ∧ generalrevisionFrist true 0 1 = some 840 ∧
    generalrevisionFrist false 0 0 = none := by decide

/-- Satz (ausgewiesen: entfaltet nur die Definition): Die Fristen folgen einander im Abstand von genau 30 Jahren. -/
theorem generalrevision_frist_abstand (bewilligung k : Nat) :
    generalrevisionFrist true bewilligung (k + 1) = some (bewilligung + 480 + 360 * k + 360) := by
  have h : bewilligung + 480 + 360 * (k + 1) = bewilligung + 480 + 360 * k + 360 := by omega
  rw [← h]
  rfl

/-- Satz (ausgewiesen: entfaltet nur die Definition): Die erste Generalrevision liegt 40 Jahre nach der Betriebsbewilligung. -/
theorem generalrevision_erste_frist (bewilligung : Nat) :
    generalrevisionFrist true bewilligung 0 = some (bewilligung + 480) := by
  simp [generalrevisionFrist]

end AustrianLawLean.SeilbG.Konzession
