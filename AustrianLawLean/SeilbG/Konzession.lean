import AustrianLawLean.Grundlagen.WertungSchnittstelle
import AustrianLawLean.Grundlagen.DatumZurueck
import AustrianLawLean.Grundlagen.MaterielleFrist

/-!
# Seilbahn-Konzession: Fristen, Verlängerung, Betriebseinstellung und Generalrevision (SeilbG 2003)

Fassung: RIS, Gesamtfassung des Seilbahngesetzes 2003 (Gesetzesnummer 20002994), Stand 21. Dezember 2026.
Dokumentnummern der Paragraphen aus der Titelsuche des RIS (`NOR…`): § 25 `NOR40209219`, § 26 `NOR40209220`,
§ 27 `NOR40209221`, § 28 `NOR40209291`, § 43 `NOR40209233`, § 49a `NOR40209295`, § 120 `NOR40209265`, § 121 `NOR40228890`, § 122 `NOR40209267`, Kopf § 0 `NOR30003262`.
CC BY 4.0, Quelle: Rechtsinformationssystem des Bundes (RIS).

**Inkrafttreten (§ 122 Abs 4 Z 2 SeilbG):** Danach treten § 28 Abs 2 und 3 sowie § 49a Abs 1 bis 7 in der Fassung von BGBl. I
Nr. 79/2018 gleichzeitig mit der Verordnung nach § 49a Abs 8 in Kraft. Diese Verordnung ist die Seilbahn-Generalrevisionsverordnung
(SeilGV, Gesetzesnummer 20012669, BGBl. II Nr. 224/2024; § 4 `NOR40264833`, § 16 `NOR40264845`, § 19 `NOR40264848`), die nach
ihrem § 19 mit 1. November 2024 in Kraft getreten ist. Das Modell rechnet mit dieser Rechtslage.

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

**Zu § 49a und § 4 SeilGV:** LVwG Tirol 14. 9. 2026, LVwG-2026/15/0885-5 (ECLI:AT:LVWGTI:2026:LVwG.2026.15.0885.5,
Volltext gelesen). Eine Doppelsesselbahn mit Betriebsbewilligung vom 6. März 1974 wurde 1995 umgebaut und in zwei Sektionen
geteilt. Nach dem Erkenntnis bleibt die Bewilligung von 1974 die erstmalige; die Behörde hatte festgestellt, dass die Generalrevision
bis spätestens 1. November 2028 abzuschließen ist (Beschwerde abgewiesen). Zur erstmaligen Betriebsbewilligung:

* ECLI:AT:LVWGTI:2026:LVwG.2026.15.0885.5: »zu welchem die wesentlichen Anlagenteile das erste Mal im Rahmen einer Betriebsbewilligung genehmigt wurden«

Die ordentliche Revision ist zugelassen; eine Entscheidung des VwGH dazu wurde am 22. Dezember 2026 nicht gefunden (Norm
‚SeilbG‘ § 49a, Rechtssätze und Entscheidungstexte, und Suchworte ‚Generalrevision Seilbahn‘: je kein Treffer). Ob die
Revision erhoben wurde, ist nicht bekannt.

VwGH, Rechtssätze zur Norm ‚SeilbG‘ (zwanzig Treffer, abgefragt am 21., gelesen am 22. Dezember 2026). Keiner
betrifft die hier modellierten Fristen der §§ 27 Z 2, 28 Abs 1, 3 und 4.

VwGH, Entscheidungstexte (22. Dezember 2026): Norm ‚SeilbG‘ 16 Treffer, Suchworte ‚Einstellungsfrist Seilbahn‘ kein
Treffer, ‚Verlängerung der Konzession Seilbahn‘ drei Treffer (zwei davon unter den 16, der dritte von 1975 zum
Eisenbahngesetz 1957). In den 16 wurde keine Aussage zu diesen Fristen gefunden; ein Teil wurde nur nach Stichworten
geprüft, nicht ganz gelesen. LVwG: nur die Norm ‚SeilbG‘ § 49a abgefragt. Andere Gerichte: nicht abgefragt.

Unter den Rechtssätzen betrifft eine Entscheidung das Verlängerungsverfahren nach § 28; es geht um die Parteistellung,
keine Frist, und ist nicht modelliert (VwGH 21. 1. 2019, Ra 2018/03/0118):

* ECLI:AT:VWGH:2019:RA2018030118.L02: »Aus § 40 SeilbG 2003, der eine Parteistellung von Eigentümern betroffener Liegenschaften oder daran dinglich Berechtigter lediglich für das seilbahnrechtliche Bauverfahren vorsieht, kann nicht abgeleitet werden, dass dem Eigentümer einer betroffenen Liegenschaft Parteistellung in einem Konzessionsverlängerungsverfahren betreffend die in Rede stehende Seilbahn zukäme.«

## Befunde

* **Verlängerungsantrag mit Fenster (`verlaengerungsAntrag_gdw`):** Rechtzeitig ist ein Antrag sicher zwischen dem Tag drei
  Jahre vor dem Ablauf und dem Tag ein Jahr davor. Früher kann er noch nicht gestellt werden (§ 28 Abs 4; welche Folge ein
  früherer Antrag hat, sagt der Text nicht), später ist er verspätet (§ 28 Abs 1 Satz 2). Fällt einer dieser Termine auf einen
  freien Tag, ist zwischen dem Werktag davor und dem danach offen. Für einen Antrag nach dem Ablauf gibt das Modell einen
  eigenen Ausgang (`nachAblauf`): nach § 26 Z 1 erlischt die Konzession mit Zeitablauf, und § 28 regelt diesen Antrag nicht
  ausdrücklich.
* **Die gewährte Verlängerung nach § 27 Z 2 hat zwei Lesarten (`einstellung_lesarten_offen`):** ‚dieser Frist‘ kann die
  Dreimonatsfrist oder die Einstellungsfrist meinen. Wo beide Lesarten dasselbe ergeben, ist das Ergebnis entschieden, sonst offen.
  Für die Einstellungsfrist spricht die Parallele in § 26 Z 2 (dort die bescheidmäßig festgesetzte Frist).
* **Verlängerung um ein Jahr (`entscheidung_spaet_verlaengert_gdw`):** Wird über einen rechtzeitigen Antrag nicht spätestens
  sechs Monate vor Ablauf entschieden, gilt die Konzession als um ein Jahr verlängert (§ 28 Abs 3 Satz 2), sofern die
  Fristüberschreitung nicht auf das Verhalten des Antragstellers zurückzuführen ist (Wertung). Ob das auch für einen zu
  früh gestellten Antrag gilt, ist offen. Der Text sagt ‚auf ein Jahr verlängert‘; das Modell liest das als ein weiteres Jahr
  ab dem Ablauf (Lesart; wann dieses Jahr beginnt, sagt der Text nicht ausdrücklich).
* **Generalrevision bestehender Seilbahnen (`generalrevisionFaellig`):** § 49a Abs 2 gibt 40 Jahre ab der erstmaligen
  Betriebsbewilligung, dann alle 30 Jahre. § 4 SeilGV ändert das in beide Richtungen: kürzer bei verlängerter Konzession
  oder Wiederaufstellung (Abs 2), länger durch die Übergangsfristen für am 1. November 2024 bestehende Anlagen (Abs 3), die
  je nach Bewilligungsdatum am 1. November 2027 bis 2031 enden. Die weiteren Generalrevisionen rechnen dann ab dem Ende der
  Übergangsfrist (`generalrevision_lvwg_tirol`).

**Annahmen:** (1) Alle Daten sind gültige Kalendertage; Fristenden ab 2000. (2) Monate und Jahre werden kalendarisch gerechnet
(§ 902 Abs 2 ABGB als Zählweise, Lesart: §§ 32, 33 AVG regeln Fristen im Verfahren), rückwärts mit derselben Zählweise; fehlt
der Tag im Monat, gilt der letzte. (3) Ob und wohin ein rückwärts gerechneter Termin vor dem Ablauf an einem freien Tag
(Samstag, Sonntag, Feiertag, Karfreitag, 24. Dezember) rückt, sagt kein Text: offen. (4) Fristen, in denen zu handeln ist
(Wiederaufnahme nach § 27 Z 2, Abschluss der Generalrevision), rücken nach § 903 ABGB und Art 5 EuFrÜb (Lesart; ob eine
Verschiebung auch für die Generalrevision gilt, ist nicht entschieden). (5) Ist eine Seilbahn am 1. November 2024 bestehend,
so ist ihre erstmalige Betriebsbewilligung davor erteilt worden. (6) Eine bereits vor dem 1. November 2024 abgelaufene
40-Jahr-Frist fällt unter § 4 Abs 3 Z 2 SeilGV (Lesart wie im Erkenntnis LVwG-2026/15/0885-5: 1974 bewilligt, neues Ende 2028).
(7) Anträge nach § 28 Abs 4 nach der Kundmachung von BGBl. I Nr. 79/2018.

## Nicht modelliert

* Die Festlegung der Konzessionsdauer („in der Regel 50 Jahre“, § 25 Abs 1) ist ein Regelwert und nicht als Recht
  modelliert; ebenso die Betriebspflicht (§ 25 Abs 2 zweiter Teil), die Konzessionsentziehung nach § 27 Z 1 und 3.
* Der Verlängerungszeitraum nach § 28 Abs 3 Satz 1 („im Einzelfall unter Berücksichtigung der öffentlichen Interessen“)
  und die Verlängerung bis zur Entscheidung nach § 28 Abs 3 Satz 3 (verspäteter Antrag, nicht vor Ablauf entschieden).
* § 4 Abs 4 SeilGV (Ersatztag, wenn die Behörde die Betriebsbewilligung nicht mehr feststellen kann: dafür den Tag der
  ersten Aufnahme des öffentlichen Betriebs eingeben), die Fristerstreckung und die Verlängerung bis zur Bestätigung nach
  Abs 5 und 6, und die nach altem § 28 weiterzuführenden Verfahren (§ 16 SeilGV).
* Die Betriebseröffnungsfrist (§ 25 Abs 2 erster Halbsatz), das Erlöschen nach § 26 Z 2 bis 6, die Baufrist (§ 43 Abs 2,
  nur zitiert), § 28 Abs 2 (öffentliches Interesse an der Verlängerung) und § 49a Abs 4 bis 7 (Durchführung, Folgen der
  versäumten Frist).
* Die Änderung des Zeitpunktes, von dem die Fristen laufen, nach einer grundlegenden Erneuerung (§ 49a Abs 3) und die
  Ausnahmen für vor dem 3. Mai 2004 in Betrieb genommene Seilbahnen (§ 49a Abs 8), soweit § 4 SeilGV sie nicht regelt.
* Die wiederkehrenden Überprüfungen nach § 49 stehen in `SeilbG.Betrieb`; die Abtragung (§ 52) ist nicht modelliert.
* Übergang: Nach § 120 Abs 1 gelten die beim Inkrafttreten des Gesetzes für bereits in Betrieb befindliche Seilbahnen erteilten
  Konzessionen als solche nach diesem Gesetz. Die Hemmung der Fristen der §§ 27 Z 2 und 28 Abs 1 und 3 in der COVID-19-Krise
  (§ 121: Fristen, die nach dem 13. März 2020 abgelaufen wären, bis 30. April 2020; eine Verlängerung durch Verordnung bis
  längstens 31. Dezember 2021 war möglich, nicht geprüft) ist nicht berücksichtigt; die Funktionen gelten nicht für
  Fristen, die davon betroffen sind.
* Anwendungsbereich und Arten (§§ 2, 3, 5, 6) stehen in `SeilbG.Anlage`: Was eine Seilbahn oder ein Schlepplift ist, ist
  in diesem Modul Eingabe.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 27 Z 2, 28 Abs 1, 3, 4, 49a Abs 2 SeilbG, § 4 SeilGV, LVwG-2026/15/0885-5 | `verlaengerungsAntrag_gdw`, `einstellung_lesarten_offen`, `entscheidung_spaet_verlaengert_gdw`, `generalrevision_lvwg_tirol`

namespace AustrianLawLean.SeilbG.Konzession

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.WertungSchnittstelle
open AustrianLawLean.Grundlagen.Fristende
open AustrianLawLean.AVG.Fristen (maxVerschiebung)
open AustrianLawLean.Grundlagen.DatumZurueck (monateZurueck)
open AustrianLawLean.Grundlagen.MaterielleFrist (inFrist)

/-- Ein rückwärts gerechneter Termin (‚vor Ablauf‘): Fällt er auf keinen freien Tag (Samstag, Sonntag, Feiertag, Karfreitag,
24. Dezember), steht er fest; sonst ist er zwischen dem Werktag davor und dem danach offen, weil kein Text sagt, ob und wohin
er rückt (Lesart, Kopf Annahme 3). -/
def terminRueckwaerts (t : Datum) : Ende :=
  if Regel.avg33.frei (argKalender .offen) true t.toTag then
    Ende.offen (rueckVerschiebeP (Regel.avg33.frei (argKalender .offen) true) maxVerschiebung t.toTag)
      (Regel.avg33.verschiebe (argKalender .offen) true t.toTag)
  else .am t.toTag

/-- Ein Freitag steht fest, ein Samstag ist vom Freitag bis Montag offen; Karfreitag (30. März 2029) und 24. Dezember zählen
zu den Tagen, an denen der Termin offen ist. -/
theorem termin_rueckwaerts_grenzen :
    terminRueckwaerts ⟨2029, 6, 15⟩ = .am (Datum.toTag ⟨2029, 6, 15⟩) ∧
    terminRueckwaerts ⟨2029, 12, 1⟩ = .offen (Datum.toTag ⟨2029, 11, 30⟩) (Datum.toTag ⟨2029, 12, 3⟩) ∧
    terminRueckwaerts ⟨2029, 3, 30⟩ = .offen (Datum.toTag ⟨2029, 3, 29⟩) (Datum.toTag ⟨2029, 4, 3⟩) ∧
    terminRueckwaerts ⟨2029, 12, 24⟩ = .offen (Datum.toTag ⟨2029, 12, 21⟩) (Datum.toTag ⟨2029, 12, 27⟩) := by
  decide +kernel

/-- Ergebnis der Prüfung eines Verlängerungsantrags nach § 28 Abs 1 und 4 SeilbG. -/
inductive VerlaengerungsAntrag where
  /-- § 28 Abs 4: kann noch nicht gestellt werden (mehr als drei Jahre vor Ablauf). -/
  | zuFrueh
  /-- § 28 Abs 1 Satz 2: spätestens ein Jahr vor Ablauf eingebracht (höchstens drei Jahre vorher, Abs 4). -/
  | rechtzeitig
  /-- § 28 Abs 1 Satz 2: zulässig, gilt aber als verspätet eingebracht. -/
  | verspaetet
  /-- Erst nach dem Ablauf eingebracht: nicht ausdrücklich geregelt (§ 26 Z 1: Erlöschen mit Zeitablauf). -/
  | nachAblauf
  /-- Am oder nahe einem freien Termin: Ob der Antrag zu früh oder verspätet ist, sagt der Text nicht. -/
  | offen
  deriving DecidableEq, Repr

/-- § 28 Abs 1 und 4 SeilbG: `ablauf` ist der letzte Tag der Konzession, `eingang` der Tag des Einlangens bei der Behörde.
‚Frühestens drei Jahre‘ und ‚spätestens ein Jahr vor Ablauf‘ sind kalendarisch zurückgerechnet (`monateZurueck`). -/
def verlaengerungsAntrag (ablauf eingang : Datum) : VerlaengerungsAntrag :=
  if Datum.lt ablauf eingang then .nachAblauf
  else if eingang.toTag < (terminRueckwaerts (monateZurueck ablauf 36)).frueh then .zuFrueh
  else if eingang.toTag < (terminRueckwaerts (monateZurueck ablauf 36)).spaet then .offen
  else match (terminRueckwaerts (monateZurueck ablauf 12)).rechtzeitig eingang.toTag with
    | .ja => .rechtzeitig
    | .nein => .verspaetet
    | .offen => .offen

/-- Der Antrag ist genau dann rechtzeitig, wenn er nicht nach dem Ablauf, nicht vor dem spätesten Termin ‚drei Jahre vorher‘ und
höchstens am frühesten Termin ‚ein Jahr vorher‘ eingeht. -/
theorem verlaengerungsAntrag_gdw (ablauf eingang : Datum) :
    verlaengerungsAntrag ablauf eingang = .rechtzeitig ↔
      Datum.lt ablauf eingang = false ∧ (terminRueckwaerts (monateZurueck ablauf 36)).frueh ≤ eingang.toTag ∧
      (terminRueckwaerts (monateZurueck ablauf 36)).spaet ≤ eingang.toTag ∧
      (terminRueckwaerts (monateZurueck ablauf 12)).rechtzeitig eingang.toTag = .ja := by
  unfold verlaengerungsAntrag
  cases h0 : Datum.lt ablauf eingang <;> simp only [↓reduceIte, Bool.false_eq_true, true_and]
  · by_cases h1 : eingang.toTag < (terminRueckwaerts (monateZurueck ablauf 36)).frueh
    · simp [h1, Nat.not_le.2 h1]
    · by_cases h2 : eingang.toTag < (terminRueckwaerts (monateZurueck ablauf 36)).spaet
      · simp [h1, h2, Nat.not_le.2 h2]
      · simp only [h1, h2, ↓reduceIte, Nat.not_lt.1 h1, Nat.not_lt.1 h2, true_and]
        cases (terminRueckwaerts (monateZurueck ablauf 12)).rechtzeitig eingang.toTag <;> simp
  · simp

/-- Beispiel zum Satz: Ablauf 15. Juni 2030, Antrag am 15. Juni 2029. -/
example : verlaengerungsAntrag ⟨2030, 6, 15⟩ ⟨2029, 6, 15⟩ = .rechtzeitig :=
  (verlaengerungsAntrag_gdw _ _).2 (by decide +kernel)

/-- Grenzen: Ablauf 15. Juni 2030: letzter Tag der 15. Juni 2029 (Freitag), der 20. ist verspätet; Ablauf 30. Juni 2030: frühestens
am 30. Juni 2027 (Mittwoch); am Ablauftag verspätet, danach eigener Ausgang. Ablauf 1. Juni 2030: ein Jahr vorher ist der Freitag
1. Juni 2029, drei Jahre vorher ist der Dienstag 1. Juni 2027. Ablauf 29. Februar 2028: ein Jahr vorher ist der 28. Februar 2027 (Sonntag, offen
zwischen Freitag, 26. Februar, und Montag, 1. März). -/
theorem verlaengerung_grenzen :
    verlaengerungsAntrag ⟨2030, 6, 15⟩ ⟨2029, 6, 15⟩ = .rechtzeitig ∧
    verlaengerungsAntrag ⟨2030, 6, 15⟩ ⟨2029, 6, 20⟩ = .verspaetet ∧
    verlaengerungsAntrag ⟨2030, 6, 30⟩ ⟨2027, 6, 1⟩ = .zuFrueh ∧
    verlaengerungsAntrag ⟨2030, 6, 30⟩ ⟨2027, 6, 29⟩ = .zuFrueh ∧
    verlaengerungsAntrag ⟨2030, 6, 30⟩ ⟨2027, 6, 30⟩ = .rechtzeitig ∧
    verlaengerungsAntrag ⟨2030, 6, 15⟩ ⟨2030, 6, 15⟩ = .verspaetet ∧
    verlaengerungsAntrag ⟨2030, 6, 15⟩ ⟨2030, 6, 16⟩ = .nachAblauf ∧
    verlaengerungsAntrag ⟨2028, 2, 29⟩ ⟨2027, 2, 26⟩ = .rechtzeitig ∧
    verlaengerungsAntrag ⟨2028, 2, 29⟩ ⟨2027, 2, 27⟩ = .offen ∧
    verlaengerungsAntrag ⟨2028, 2, 29⟩ ⟨2027, 3, 1⟩ = .offen ∧
    verlaengerungsAntrag ⟨2028, 2, 29⟩ ⟨2027, 3, 2⟩ = .verspaetet ∧
    -- Drei Jahre vor dem 2. Jänner 2031 ist der Sonntag, 2. Jänner 2028: offen vom Freitag, 31. Dezember 2027, an.
    verlaengerungsAntrag ⟨2031, 1, 2⟩ ⟨2027, 12, 30⟩ = .zuFrueh ∧
    verlaengerungsAntrag ⟨2031, 1, 2⟩ ⟨2027, 12, 31⟩ = .offen ∧
    verlaengerungsAntrag ⟨2031, 1, 2⟩ ⟨2028, 1, 3⟩ = .rechtzeitig := by
  decide +kernel

/-- Stand der einmaligen Verlängerung nach § 27 Z 2 zweiter Halbsatz SeilbG. -/
inductive Verlaengerung where
  /-- Kein Antrag, oder der Antrag wurde nicht bewilligt. -/
  | keine
  /-- Begründeter Antrag gestellt, noch nicht entschieden. -/
  | beantragt
  /-- Bewilligt; `neuesFristende` ist der im Bescheid genannte Tag. -/
  | gewaehrt (neuesFristende : Datum)
  deriving DecidableEq, Repr

/-- Ergebnis der Betriebseinstellung nach § 27 Z 2 SeilbG (nur Z 2; Z 1 und 3 werden nicht geprüft). -/
inductive EinstellungsFolge where
  | keineEntziehungNachZ2
  | entziehungNachZ2
  | offen
  /-- Das bewilligte neue Fristende liegt vor dem Ende der Einstellungsfrist: keine Verlängerung. -/
  | ungueltig
  deriving DecidableEq, Repr

/-- § 27 Z 2 SeilbG: `ende` ist der letzte Tag der Einstellungsfrist, `wiederaufnahme` der Tag der Wiederaufnahme. Die
Dreimonatsfrist ist eine Handlungsfrist (`inFrist`: § 903 ABGB, Art 5 EuFrÜb, Lesart). Feststehend schlägt offen: Liegt die
Wiederaufnahme in der Frist, kommt es auf die Verlängerung nicht an. Bei einer bewilligten Verlängerung bis `n` gibt es zwei
Lesarten von ‚dieser Frist‘: `n` ist das neue Ende der Dreimonatsfrist, oder `n` ist das neue Ende der Einstellungsfrist, an das
sich die drei Monate anschließen. Ein `n` vor `ende` ist keine Verlängerung: `ungueltig`. -/
def einstellungsFolge (ende wiederaufnahme : Datum) (verlaengerung : Verlaengerung) : EinstellungsFolge :=
  if inFrist (argKalender .offen) (ende.plusMonate 3) wiederaufnahme = .ja then .keineEntziehungNachZ2
  else match verlaengerung with
    | .keine => if inFrist (argKalender .offen) (ende.plusMonate 3) wiederaufnahme = .nein then .entziehungNachZ2 else .offen
    | .beantragt => .offen
    | .gewaehrt n =>
      if Datum.lt n ende then .ungueltig
      else if inFrist (argKalender .offen) n wiederaufnahme = .ja then .keineEntziehungNachZ2
      else if inFrist (argKalender .offen) (n.plusMonate 3) wiederaufnahme = .nein then .entziehungNachZ2
      else .offen

/-- Zwischen den beiden Lesarten der bewilligten Verlängerung ist das Ergebnis offen. -/
theorem einstellung_lesarten_offen (ende n w : Datum) (h0 : inFrist (argKalender .offen) (ende.plusMonate 3) w ≠ .ja)
    (h : Datum.lt n ende = false) (h1 : inFrist (argKalender .offen) n w ≠ .ja)
    (h2 : inFrist (argKalender .offen) (n.plusMonate 3) w ≠ .nein) :
    einstellungsFolge ende w (.gewaehrt n) = .offen := by
  simp [einstellungsFolge, h0, h, h1, h2]

/-- Beispiel zum Satz: Einstellungsfrist bis 1. Jänner 2030, Verlängerung bis 2. Mai 2030, Wiederaufnahme am 3. Juni 2030. -/
example : einstellungsFolge ⟨2030, 1, 1⟩ ⟨2030, 6, 3⟩ (.gewaehrt ⟨2030, 5, 2⟩) = .offen :=
  einstellung_lesarten_offen _ _ _ (by decide +kernel) (by decide) (by decide +kernel) (by decide +kernel)

/-- Alle Ausgänge und beide Seiten der Grenzen. Einstellungsfrist bis 1. Jänner 2030, Dreimonatsfrist bis Montag, 1. April 2030.
Endet die Frist am Samstag, 1. Juni 2030, genügt der Montag, 3. Juni. -/
theorem einstellung_grenzen :
    einstellungsFolge ⟨2030, 1, 1⟩ ⟨2030, 4, 1⟩ .keine = .keineEntziehungNachZ2 ∧
    einstellungsFolge ⟨2030, 1, 1⟩ ⟨2030, 4, 2⟩ .keine = .entziehungNachZ2 ∧
    einstellungsFolge ⟨2030, 1, 1⟩ ⟨2030, 4, 30⟩ .keine = .entziehungNachZ2 ∧
    einstellungsFolge ⟨2030, 1, 1⟩ ⟨2030, 4, 30⟩ .beantragt = .offen ∧
    einstellungsFolge ⟨2030, 1, 1⟩ ⟨2030, 5, 2⟩ (.gewaehrt ⟨2030, 5, 2⟩) = .keineEntziehungNachZ2 ∧
    einstellungsFolge ⟨2030, 1, 1⟩ ⟨2030, 8, 2⟩ (.gewaehrt ⟨2030, 5, 2⟩) = .offen ∧
    einstellungsFolge ⟨2030, 1, 1⟩ ⟨2030, 8, 3⟩ (.gewaehrt ⟨2030, 5, 2⟩) = .entziehungNachZ2 ∧
    einstellungsFolge ⟨2030, 1, 1⟩ ⟨2030, 4, 30⟩ (.gewaehrt ⟨2029, 12, 31⟩) = .ungueltig ∧
    einstellungsFolge ⟨2030, 1, 1⟩ ⟨2030, 4, 30⟩ (.gewaehrt ⟨2030, 1, 1⟩) = .entziehungNachZ2 ∧
    einstellungsFolge ⟨2030, 3, 1⟩ ⟨2030, 6, 3⟩ .keine = .keineEntziehungNachZ2 ∧
    einstellungsFolge ⟨2030, 1, 3⟩ ⟨2030, 4, 4⟩ .keine = .entziehungNachZ2 := by
  decide +kernel

/-- Rechtsfolge der späten Entscheidung nach § 28 Abs 3 Satz 2 SeilbG. -/
inductive SpaetFolge where
  | verlaengertUmEinJahr
  /-- Satz 2 greift nicht (über Satz 3 zum verspäteten Antrag sagt das nichts). -/
  | nichtNachSatz2
  | offen
  deriving DecidableEq, Repr

instance : Verfeinerbar SpaetFolge := Verfeinerbar.flach SpaetFolge.offen

/-- § 28 Abs 3 Satz 2 SeilbG: Wird über einen rechtzeitigen Antrag nicht spätestens sechs Monate vor Ablauf entschieden, gilt
die Konzession als um ein Jahr verlängert, sofern die Fristüberschreitung nicht auf das Verhalten des Antragstellers
zurückzuführen ist (`verursacht`, Wertung). `entscheid` ist der Tag der Entscheidung. Ob ein zu früh gestellter Antrag
(§ 28 Abs 4) als ‚rechtzeitig eingebracht‘ zählt, sagt der Text nicht: offen, außer wenn schon die Entscheidung in der Frist
oder das Verhalten des Antragstellers Satz 2 ausschließt. -/
def entscheidungSpaetVerlaengert (antrag : VerlaengerungsAntrag) (ablauf entscheid : Datum)
    (verursacht : Wertung := .offen) : SpaetFolge :=
  if antrag = .verspaetet ∨ antrag = .nachAblauf ∨
      (terminRueckwaerts (monateZurueck ablauf 6)).rechtzeitig entscheid.toTag = .ja then .nichtNachSatz2
  else match verursacht with
    | .ja => .nichtNachSatz2
    | .nein =>
      if antrag = .rechtzeitig ∧ (terminRueckwaerts (monateZurueck ablauf 6)).rechtzeitig entscheid.toTag = .nein then
        .verlaengertUmEinJahr
      else .offen
    | .offen => .offen

/-- Entscheidet man die offene Wertung, ändert sich nichts Entschiedenes. -/
theorem entscheidungSpaet_monoton (antrag : VerlaengerungsAntrag) (ablauf entscheid : Datum) :
    Monoton (fun w : Wertung => entscheidungSpaetVerlaengert antrag ablauf entscheid w) := by
  intro w w' h
  rcases h with h | h
  · subst h
    show entscheidungSpaetVerlaengert antrag ablauf entscheid .offen = .offen ∨
      entscheidungSpaetVerlaengert antrag ablauf entscheid .offen = entscheidungSpaetVerlaengert antrag ablauf entscheid w'
    unfold entscheidungSpaetVerlaengert
    by_cases hc : antrag = .verspaetet ∨ antrag = .nachAblauf ∨
        (terminRueckwaerts (monateZurueck ablauf 6)).rechtzeitig entscheid.toTag = .ja
    · exact Or.inr (by simp only [hc, ↓reduceIte])
    · exact Or.inl (by simp only [hc, ↓reduceIte])
  · subst h; exact Or.inr rfl

/-- Beispiel zum Satz: offene und entschiedene Wertung. -/
example := entscheidungSpaet_monoton .rechtzeitig ⟨2030, 6, 1⟩ ⟨2029, 12, 20⟩ .offen .ja (Or.inl rfl)

/-- Bei rechtzeitigem Antrag ohne Verursachung verlängert sich die Konzession genau dann um ein Jahr, wenn der Termin sechs
Monate vor Ablauf sicher versäumt ist. -/
theorem entscheidung_spaet_verlaengert_gdw (ablauf entscheid : Datum) :
    entscheidungSpaetVerlaengert .rechtzeitig ablauf entscheid .nein = .verlaengertUmEinJahr ↔
      (terminRueckwaerts (monateZurueck ablauf 6)).rechtzeitig entscheid.toTag = .nein := by
  unfold entscheidungSpaetVerlaengert
  cases h : (terminRueckwaerts (monateZurueck ablauf 6)).rechtzeitig entscheid.toTag <;> simp

/-- Beispiel zum Satz: Ablauf 1. Juni 2030 (Termin 1. Dezember 2029), Entscheidung am 20. Dezember 2029. -/
example : entscheidungSpaetVerlaengert .rechtzeitig ⟨2030, 6, 1⟩ ⟨2029, 12, 20⟩ .nein = .verlaengertUmEinJahr :=
  (entscheidung_spaet_verlaengert_gdw _ _).2 (by decide +kernel)

/-- Grenzen: Ablauf 1. Juni 2030, Termin am Samstag, 1. Dezember 2029: bis Freitag, 30. November, rechtzeitig entschieden,
nach Montag, 3. Dezember, zu spät, dazwischen offen. -/
theorem entscheidung_spaet_verlaengert_grenze :
    entscheidungSpaetVerlaengert .rechtzeitig ⟨2030, 6, 1⟩ ⟨2029, 11, 30⟩ .nein = .nichtNachSatz2 ∧
    entscheidungSpaetVerlaengert .rechtzeitig ⟨2030, 6, 1⟩ ⟨2029, 12, 1⟩ .nein = .offen ∧
    entscheidungSpaetVerlaengert .rechtzeitig ⟨2030, 6, 1⟩ ⟨2029, 12, 3⟩ .nein = .offen ∧
    entscheidungSpaetVerlaengert .rechtzeitig ⟨2030, 6, 1⟩ ⟨2029, 12, 4⟩ .nein = .verlaengertUmEinJahr := by
  decide +kernel

/-- Die übrigen Ausgänge: verursacht, ungeklärt, verspäteter oder nachträglicher Antrag, offener oder zu früher Antrag. -/
theorem entscheidung_spaet_uebrige :
    entscheidungSpaetVerlaengert .rechtzeitig ⟨2030, 6, 1⟩ ⟨2029, 12, 20⟩ .ja = .nichtNachSatz2 ∧
    entscheidungSpaetVerlaengert .rechtzeitig ⟨2030, 6, 1⟩ ⟨2029, 12, 20⟩ = .offen ∧
    entscheidungSpaetVerlaengert .verspaetet ⟨2030, 6, 1⟩ ⟨2029, 12, 20⟩ .nein = .nichtNachSatz2 ∧
    entscheidungSpaetVerlaengert .nachAblauf ⟨2030, 6, 1⟩ ⟨2029, 12, 20⟩ .nein = .nichtNachSatz2 ∧
    entscheidungSpaetVerlaengert .offen ⟨2030, 6, 1⟩ ⟨2029, 12, 20⟩ .nein = .offen ∧
    entscheidungSpaetVerlaengert .zuFrueh ⟨2030, 6, 1⟩ ⟨2029, 12, 20⟩ .nein = .offen ∧
    entscheidungSpaetVerlaengert .zuFrueh ⟨2030, 6, 1⟩ ⟨2029, 11, 30⟩ .nein = .nichtNachSatz2 ∧
    entscheidungSpaetVerlaengert .zuFrueh ⟨2030, 6, 1⟩ ⟨2029, 12, 20⟩ .ja = .nichtNachSatz2 := by
  decide +kernel

/-! ## Generalrevision (§ 49a SeilbG, § 4 SeilGV) -/

/-- Besonderheiten einer Seilbahn nach § 4 Abs 2 SeilGV. Verlängerungen sind solche nach § 28 in der Fassung vor dem
1. November 2024; bei nicht öffentlichen Seilbahnen mit beschränkt öffentlichem Verkehr (Z 4) ist es die Verlängerung der
Betriebsbewilligung. -/
inductive Sonderfall where
  /-- Keine Verlängerung nach altem Recht und keine Wiederaufstellung. -/
  | keiner
  /-- Nicht bekannt, ob ein Fall des Abs 2 vorliegt. -/
  | unbekannt
  /-- Z 1 lit a, Z 4 lit a: um höchstens 30 Jahre verlängert; `fristEnde` ist der Ablauf der verlängerten Frist. -/
  | verlaengertBis30 (fristEnde : Datum)
  /-- Z 1 lit b, Z 4 lit b: um mehr als 30 Jahre verlängert; `erteilung` ist der Tag, an dem die Verlängerung erteilt wurde. -/
  | verlaengertUeber30 (erteilung : Datum)
  /-- Z 2: wegen grundlegender Erneuerung verlängert; die Bewilligung ist die erstmalige der erneuerten Seilbahn. -/
  | erneuert (fristEnde : Datum)
  /-- Z 3: wiederaufgestellt; die Bewilligung ist die nach der Wiederaufstellung. -/
  | wiederaufgestellt
  deriving DecidableEq, Repr

/-- Eine Seilbahn: Tag der (erstmaligen) Betriebsbewilligung (`none`: nicht bekannt; kann ihn die Behörde nicht mehr
feststellen, gilt nach § 4 Abs 4 SeilGV die erste Aufnahme des öffentlichen Betriebs), Schlepplift, Sonderfall. -/
structure Anlage where
  bewilligung : Option Datum
  schlepplift : Bool
  sonderfall : Sonderfall
  deriving DecidableEq, Repr

/-- Letzter Tag, bis zu dem eine Generalrevision abzuschließen ist. -/
inductive Faelligkeit where
  | am (tag : Datum)
  | offen
  /-- § 49a Abs 1: Schlepplifte sind ausgenommen. -/
  | keine
  deriving DecidableEq, Repr

/-- Erste Frist nach § 49a Abs 2 in Verbindung mit § 4 Abs 2 SeilGV, ohne Übergangsfristen; `none`: unbekannter Sonderfall. -/
def ersteFristOhneUebergang (bewilligung : Datum) : Sonderfall → Option Datum
  | .keiner => some (bewilligung.plusJahre 40)
  | .unbekannt => none
  | .verlaengertBis30 e => some e
  | .verlaengertUeber30 e => some (e.plusJahre 30)
  | .erneuert e => some (if Datum.le e (bewilligung.plusJahre 40) then e else bewilligung.plusJahre 40)
  | .wiederaufgestellt => some (bewilligung.plusJahre 30)

/-- § 4 Abs 3 Z 2 SeilGV: Jahr, an dessen 1. November die Übergangsfrist nach dem Bewilligungsdatum endet (lit a bis e). -/
def uebergangsJahr (bewilligung : Datum) : Nat :=
  if Datum.le bewilligung ⟨1971, 12, 31⟩ then 2027
  else if Datum.le bewilligung ⟨1979, 12, 31⟩ then 2028
  else if Datum.le bewilligung ⟨1986, 12, 31⟩ then 2029
  else if Datum.le bewilligung ⟨1988, 12, 31⟩ then 2030
  else 2031

/-- § 4 Abs 3 Z 1 und 2 SeilGV: Frist der ersten Generalrevision einer am 1. November 2024 bestehenden Seilbahn; `bew` ist die
Bewilligung, `f` die Frist ohne Übergang. Z 1: Fällt `f` in die drei Jahre nach dem Inkrafttreten, endet sie am 1. November
2027. Z 2 nennt nur § 49a Abs 2 (40 Jahre): Fällt dieser Tag (bis 1. November 2031, auch vor 2024, Lesart) in seinen Bereich,
gilt das Datum nach der Bewilligung. Bei einem Sonderfall nach Abs 2 kann die wörtliche Lesart der Z 2 einen anderen Tag
ergeben als die Frist nach Abs 2: offen, wenn beide auseinandergehen. -/
def uebergang (bew f : Datum) (sonder : Bool) : Faelligkeit :=
  let z2 : Datum := ⟨uebergangsJahr bew, 11, 1⟩
  if Datum.le ⟨2024, 11, 1⟩ f && Datum.le f ⟨2027, 11, 1⟩ then .am ⟨2027, 11, 1⟩
  else if Datum.le (bew.plusJahre 40) ⟨2031, 11, 1⟩ then
    (if sonder && !(decide (f = z2)) then .offen else .am z2)
  else if Datum.lt f ⟨2024, 11, 1⟩ then .offen
  else .am f

/-- **Fälligkeit der (`k` + 1)-ten Generalrevision** (letzter Tag): § 49a Abs 1 und 2 SeilbG, § 4 Abs 2 und 3 SeilGV. Seilbahnen
mit Bewilligung vor dem 1. November 2024 gelten als beim Inkrafttreten bestehend. Die weiteren Fristen liegen je 30 Jahre nach der
ersten; bei bestehenden Seilbahnen rechnet Abs 3 Z 3 ab dem Ablauf der Übergangsfrist. -/
def generalrevisionFaellig (a : Anlage) (k : Nat) : Faelligkeit :=
  if a.schlepplift then .keine
  else match a.bewilligung with
    | none => .offen
    | some bew =>
      match ersteFristOhneUebergang bew a.sonderfall with
      | none => .offen
      | some f =>
        let erste := if Datum.lt bew ⟨2024, 11, 1⟩ then uebergang bew f (!(decide (a.sonderfall = .keiner))) else .am f
        match erste with
        | .am t => .am (t.plusJahre (30 * k))
        | x => x

/-- Ist der Abschluss am Tag `tag` noch rechtzeitig, wenn die Frist am Tag `ende` endet? Handlungsfrist (`inFrist`; ob sie
an einem freien Tag rückt, ist für die Generalrevision nicht entschieden: am rechnerischen Tag ist man sicher rechtzeitig). -/
def generalrevisionRechtzeitig (ende tag : Datum) : Wertung :=
  if Datum.le tag ende then .ja
  else if inFrist (argKalender .offen) ende tag = .nein then .nein else .offen

/-- Endet die Dreimonatsfrist am Karfreitag (19. April 2030), ist der Dienstag nach Ostern offen, der Mittwoch zu spät. -/
theorem einstellung_karfreitag :
    einstellungsFolge ⟨2030, 1, 19⟩ ⟨2030, 4, 23⟩ .keine = .offen ∧
    einstellungsFolge ⟨2030, 1, 19⟩ ⟨2030, 4, 24⟩ .keine = .entziehungNachZ2 := by
  decide +kernel

/-- Grenzen der Jahre in § 4 Abs 3 Z 2 SeilGV, auch wo Z 1 sie für gewöhnliche Anlagen überlagert. -/
theorem uebergangs_jahr_grenzen :
    uebergangsJahr ⟨1986, 12, 31⟩ = 2029 ∧ uebergangsJahr ⟨1987, 1, 1⟩ = 2030 := by
  decide

/-- Bewilligung am 1. November 1991: Die 40 Jahre enden am letzten Tag des Übergangs (1. November 2031), eine bis 2040
verlängerte Konzession gibt darum offen. Nach grundlegender Erneuerung gilt der frühere von Konzessionsfrist und 40 Jahren. -/
theorem generalrevision_sonderfall_grenzen :
    generalrevisionFaellig ⟨some ⟨1991, 11, 1⟩, false, .verlaengertBis30 ⟨2040, 12, 31⟩⟩ 0 = .offen ∧
    generalrevisionFaellig ⟨some ⟨2000, 1, 1⟩, false, .erneuert ⟨2040, 6, 1⟩⟩ 0 = .am ⟨2040, 1, 1⟩ ∧
    generalrevisionFaellig ⟨some ⟨2000, 1, 1⟩, false, .erneuert ⟨2039, 6, 1⟩⟩ 0 = .am ⟨2039, 6, 1⟩ := by
  decide +kernel

/-- Stichtag 1. November 2024 (Übergang nur für bestehende Anlagen) und Fristen ohne Übergang, die davor enden. -/
theorem generalrevision_stichtag :
    generalrevisionFaellig ⟨some ⟨2024, 10, 31⟩, false, .verlaengertBis30 ⟨2026, 1, 1⟩⟩ 0 = .am ⟨2027, 11, 1⟩ ∧
    generalrevisionFaellig ⟨some ⟨2024, 11, 1⟩, false, .verlaengertBis30 ⟨2026, 1, 1⟩⟩ 0 = .am ⟨2026, 1, 1⟩ ∧
    generalrevisionFaellig ⟨some ⟨2000, 1, 1⟩, false, .verlaengertBis30 ⟨2024, 10, 31⟩⟩ 0 = .offen := by
  decide +kernel

/-- Ein Muster ohne Sonderfall für die Beispiele: keine Verlängerung, kein Schlepplift. -/
def musterAnlage (bewilligung : Datum) : Anlage := ⟨some bewilligung, false, .keiner⟩

/-- **LVwG Tirol 14. 9. 2026, LVwG-2026/15/0885-5** (ECLI:AT:LVWGTI:2026:LVwG.2026.15.0885.5): Betriebsbewilligung am 6. März
1974, erste Generalrevision bis 1. November 2028, die nächste dann 2058 (§ 4 Abs 3 Z 3 SeilGV). -/
theorem generalrevision_lvwg_tirol :
    generalrevisionFaellig (musterAnlage ⟨1974, 3, 6⟩) 0 = .am ⟨2028, 11, 1⟩ ∧
    generalrevisionFaellig (musterAnlage ⟨1974, 3, 6⟩) 1 = .am ⟨2058, 11, 1⟩ := by
  decide +kernel

/-- Übergangsfristen an den Grenzen des § 4 Abs 3 SeilGV: Bewilligungsjahr und Frist. 1. Jänner 1972 ist schon lit b. -/
theorem generalrevision_uebergang_grenzen :
    generalrevisionFaellig (musterAnlage ⟨1971, 12, 31⟩) 0 = .am ⟨2027, 11, 1⟩ ∧
    generalrevisionFaellig (musterAnlage ⟨1972, 1, 1⟩) 0 = .am ⟨2028, 11, 1⟩ ∧
    generalrevisionFaellig (musterAnlage ⟨1979, 12, 31⟩) 0 = .am ⟨2028, 11, 1⟩ ∧
    generalrevisionFaellig (musterAnlage ⟨1980, 1, 1⟩) 0 = .am ⟨2029, 11, 1⟩ ∧
    generalrevisionFaellig (musterAnlage ⟨1984, 10, 31⟩) 0 = .am ⟨2029, 11, 1⟩ ∧
    generalrevisionFaellig (musterAnlage ⟨1984, 11, 1⟩) 0 = .am ⟨2027, 11, 1⟩ ∧
    generalrevisionFaellig (musterAnlage ⟨1987, 11, 1⟩) 0 = .am ⟨2027, 11, 1⟩ ∧
    generalrevisionFaellig (musterAnlage ⟨1987, 11, 2⟩) 0 = .am ⟨2030, 11, 1⟩ ∧
    generalrevisionFaellig (musterAnlage ⟨1988, 12, 31⟩) 0 = .am ⟨2030, 11, 1⟩ ∧
    generalrevisionFaellig (musterAnlage ⟨1989, 1, 1⟩) 0 = .am ⟨2031, 11, 1⟩ ∧
    generalrevisionFaellig (musterAnlage ⟨1991, 11, 1⟩) 0 = .am ⟨2031, 11, 1⟩ ∧
    generalrevisionFaellig (musterAnlage ⟨1991, 11, 2⟩) 0 = .am ⟨2031, 11, 2⟩ ∧
    generalrevisionFaellig (musterAnlage ⟨2025, 1, 15⟩) 0 = .am ⟨2065, 1, 15⟩ ∧
    generalrevisionFaellig (musterAnlage ⟨2025, 1, 15⟩) 1 = .am ⟨2095, 1, 15⟩ := by
  decide +kernel

/-- Die Sonderfälle des Abs 2, Schlepplift und Unbekanntes. -/
theorem generalrevision_sonderfaelle :
    generalrevisionFaellig ⟨some ⟨1974, 3, 6⟩, true, .keiner⟩ 0 = .keine ∧
    generalrevisionFaellig ⟨none, false, .keiner⟩ 0 = .offen ∧
    generalrevisionFaellig ⟨some ⟨2000, 1, 1⟩, false, .unbekannt⟩ 0 = .offen ∧
    -- wiederaufgestellt: 30 Jahre, ohne Übergang, wo die 40 Jahre erst nach 2031 ablaufen
    generalrevisionFaellig ⟨some ⟨2000, 6, 1⟩, false, .wiederaufgestellt⟩ 0 = .am ⟨2030, 6, 1⟩ ∧
    -- wiederaufgestellt, aber die 40 Jahre fallen in den Übergang: offen
    generalrevisionFaellig ⟨some ⟨1990, 1, 1⟩, false, .wiederaufgestellt⟩ 0 = .offen ∧
    -- Konzession bis 2040 verlängert, 40 Jahre seit 1974: offen; 40 Jahre erst nach 2031: die Konzessionsfrist
    generalrevisionFaellig ⟨some ⟨1974, 3, 6⟩, false, .verlaengertBis30 ⟨2040, 12, 31⟩⟩ 0 = .offen ∧
    generalrevisionFaellig ⟨some ⟨2000, 1, 1⟩, false, .verlaengertBis30 ⟨2040, 12, 31⟩⟩ 0 = .am ⟨2040, 12, 31⟩ ∧
    generalrevisionFaellig ⟨some ⟨2000, 1, 1⟩, false, .verlaengertUeber30 ⟨2010, 5, 5⟩⟩ 0 = .am ⟨2040, 5, 5⟩ ∧
    generalrevisionFaellig ⟨some ⟨2000, 1, 1⟩, false, .erneuert ⟨2050, 1, 1⟩⟩ 0 = .am ⟨2040, 1, 1⟩ ∧
    generalrevisionFaellig ⟨some ⟨2000, 1, 1⟩, false, .erneuert ⟨2035, 1, 1⟩⟩ 0 = .am ⟨2035, 1, 1⟩ ∧
    -- Frist nach Abs 2 innerhalb der drei Jahre: Z 1
    generalrevisionFaellig ⟨some ⟨1974, 3, 6⟩, false, .verlaengertBis30 ⟨2026, 12, 31⟩⟩ 0 = .am ⟨2027, 11, 1⟩ ∧
    -- abgelaufene Frist bei einem Sonderfall ohne Übergangsregel: offen
    generalrevisionFaellig ⟨some ⟨2000, 1, 1⟩, false, .verlaengertBis30 ⟨2020, 1, 1⟩⟩ 0 = .offen := by
  decide +kernel

/-- Die nächste Generalrevision folgt 30 Jahre später. -/
theorem generalrevision_frist_abstand :
    generalrevisionFaellig (musterAnlage ⟨1970, 6, 1⟩) 2 = .am ⟨2087, 11, 1⟩ := by
  decide +kernel

/-- Rechtzeitig bis zum Tag der Frist; am Feiertag 1. November 2028 kann der 2. November noch gehen (offen), der 3. nicht. -/
theorem generalrevision_rechtzeitig_grenze :
    generalrevisionRechtzeitig ⟨2028, 11, 1⟩ ⟨2028, 11, 1⟩ = .ja ∧
    generalrevisionRechtzeitig ⟨2028, 11, 1⟩ ⟨2028, 11, 2⟩ = .offen ∧
    generalrevisionRechtzeitig ⟨2028, 11, 1⟩ ⟨2028, 11, 3⟩ = .nein := by
  decide +kernel

end AustrianLawLean.SeilbG.Konzession
