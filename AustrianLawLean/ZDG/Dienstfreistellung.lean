import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.ZDG.Verlaengerung

/-!
# Dienstfreistellung, Krankheit und vorzeitige Entlassung (§§ 15 Abs 2 Z 3, 16 Abs 3 und 4, 19a, 23a, 23b, 23c Abs 2 ZDG)

Fassung: RIS, geltende Fassung am 30. Dezember 2026, CC BY 4.0, Gesetzesnummer `10005603`. ZDG § 15 (`NOR40263252`), § 16 (`NOR40122083`),
§ 19a (`NOR40211682`), § 23a (`NOR40282461`), § 23b (`NOR40122089`), § 23c (`NOR40282462`). Zum Vergleich: §§ 23a und 23c in der bis 28. Dezember 2026 geltenden Fassung
(`NOR40263254`, `NOR40263255`).

Zitate:
* **§ 23a Abs 2 ZDG:** „Das Ausmaß der Freistellung beträgt zwei Wochen oder zwölf Arbeitstage, bei einer Fünftagewoche zehn Arbeitstage. Im
  Falle einer Dienstzeit von acht Monaten (§ 1 Abs. 5 Z 3) gebührt die Freistellung im halben Ausmaß.“ **Abs 3 Satz 2:** „Der
  Zivildienstleistende hat Anspruch, die Hälfte der Freistellung ungeteilt zu verbrauchen.“ **Satz 3** (seit 29. Dezember 2026):
  „Freistellungstage können auch in Halbtage geteilt und verbraucht werden.“ **Abs 4:** „Kommt eine Vereinbarung gemäß Abs. 3
  nicht zustande, so gebührt dem Zivildienstleistenden die Hälfte der Dienstfreistellung zu Beginn des siebenten Monats und der Rest am Ende
  des letzten Monats seiner Dienstleistung.“ **Abs 4a:** „Aus beruflichen Gründen oder aus Gründen der Ausbildung ist dem
  Zivildienstleistenden unbeschadet des Anspruches nach Abs. 1 eine Dienstfreistellung im Ausmaß von bis zu zwei Tagen, die auch stundenweise
  verbraucht werden kann, zu gewähren. Der Zivildienstleistende hat den Vorgesetzten zumindest eine Woche vor dem Termin darüber zu
  informieren und eine entsprechende Bestätigung vorzulegen.“ **Abs 5:** „Erkrankt der Zivildienstleistende während der Dienstfreistellung, so
  sind die Tage der Erkrankung nicht auf den Gesamtanspruch anzurechnen, wenn die Erkrankung länger als drei Kalendertage gedauert hat und den
  Bestimmungen dieses Bundesgesetzes über die Meldung und den Nachweis der Erkrankung entsprochen worden ist.“
* **§ 23a Abs 6 ZDG:** „Zivildienstpflichtige, die den ordentlichen Zivildienst leisten, haben auf ihr Verlangen Anspruch auf eine
  Dienstfreistellung für die Dauer von vier Wochen ab der Geburt ihres Kindes bis zum Ablauf von zwölf Wochen nach der Geburt des Kindes, sofern
  das Kind zum Haushalt des betreffenden Zivildienstleistenden gehört.“ und „Die Dienstfreistellung endet jedenfalls mit dem Ende der
  Dienstleistung.“ und „Der Zivildienstleistende hat den Vorgesetzten zumindest eine Woche vor dem Beginn der Dienstfreistellung darüber zu
  informieren.“
* **§ 23a Abs 7 ZDG:** „Zivildienstpflichtige, die einen außerordentlichen Zivildienst gemäß § 8a Abs. 6 oder § 21 Abs. 1 leisten, haben
  Anspruch auf eine Dienstfreistellung von 30 Werktagen für ein Jahr des außerordentlichen Zivildienstes. Für Bruchteile dieses Zeitraumes
  gebührt die Dienstfreistellung anteilsmäßig. Dabei gelten Bruchteile von Werktagen als volle Werktage.“
* **§ 23b ZDG:** „Dem Zivildienstleistenden kann vom Vorgesetzten in dringenden Fällen, insbesondere aus familiären oder sonstigen persönlichen
  Gründen, unbeschadet des Anspruches nach § 23a, eine Dienstfreistellung im unbedingt notwendigen Ausmaß, höchstens jedoch bis zu einer Woche,
  bewilligt werden.“
* **§ 23c Abs 2 Z 2 ZDG:** „sich spätestens am nächstfolgenden Werktag der Untersuchung durch einen Arzt zu unterziehen und die von ihm
  ausgestellte Bescheinigung über Art und voraussichtliche Dauer der Erkrankung spätestens am siebten Kalendertag nach Beginn der
  Dienstverhinderung der Einrichtung zu übermitteln“
* **§ 15 Abs 2 Z 3 ZDG:** „die Zeit einer unfall- oder krankheitsbedingten Abwesenheit, wenn die ärztliche Bestätigung nach § 23c Abs. 2 Z 2 dem
  Vorgesetzen nicht spätestens am siebten Kalendertag nach Beginn der unfall- oder krankheitsbedingten Abwesenheit übermittelt worden ist,
  obwohl dies dem Zivildienstpflichtigen zumutbar gewesen wäre;“ (wird nicht in die Zeit des ordentlichen Zivildienstes eingerechnet).
* **§ 19a Abs 2 ZDG:** „Zivildienstleistende, die insgesamt 24 Kalendertage aus gesundheitlichen Gründen dienstunfähig sind, gelten mit Ablauf
  des 24. Kalendertages der Dienstunfähigkeit als vorzeitig aus dem Zivildienst entlassen.“ **Abs 3:** „Ist die angeführte Dienstunfähigkeit
  nachweislich auf eine Gesundheitsschädigung infolge des Zivildienstes zurückzuführen, so ist dieser Zeitraum nicht in die Summe gemäß Abs. 2
  einzurechnen, es sei denn, der betroffene Zivildienstleistende ist damit einverstanden.“
* **§ 16 Abs 3 und 4 ZDG:** „kann die Zivildienstserviceagentur mit Bescheid dessen verbleibende Dienstzeit um bis zu drei Wochen verlängern“;
  „Eine Verlängerung des ordentlichen Zivildienstes kann mehrere Male erfolgen, sie darf jedoch insgesamt für nicht länger als drei Wochen
  angeordnet werden.“
* **§ 15 Abs 2 Z 1 ZDG:** „die Zeit einer Haft oder sonstigen behördlichen Anhaltung;“
* **§ 15 Abs 2 Z 2 ZDG:** „die Zeit, während der der Zivildienstpflichtige aus sonstigen Gründen, die er selbst vorsätzlich oder grob
  fahrlässig verschuldet hat, keinen Zivildienst geleistet hat;“
* **§ 15 Abs 2 Z 4 ZDG:** „die Zeit, in der der Zivildienstpflichtige sich in den Fällen der §§ 19 Abs. 2, 23c Abs. 2 Z 3 und Abs. 3 nicht
  einer Untersuchung durch einen Amts- oder Vertrauensarzt der Einrichtung unterzogen hat, obwohl ihm dies zumutbar gewesen wäre, bis er der
  Aufforderung nachkommt oder seinen Dienst wieder in dienstfähiger Verfassung antritt;“
* **§ 15 Abs 2 Z 5 ZDG:** „die Zeit, ab der sich der Zivildienstleistende nicht der Untersuchung durch einen / eine von der
  Zivildienstserviceagentur gemäß § 23c Abs. 4 beauftragten Facharzt oder Fachärztin unterzieht, obwohl ihm dies zumutbar gewesen wäre, bis
  er der Aufforderung nachkommt oder seinen Dienst antritt.“
* **§ 16 Abs 1 ZDG:** „Die Zivildienstserviceagentur kann einen Zivildienstleistenden vorzeitig aus dem Zivildienst entlassen, wenn der
  Betroffene trotz Aufforderung zur ordnungsgemäßen Dienstleistung durch den Vorgesetzten durch sein Verhalten zu erkennen gibt, dass er
  nicht gewillt ist, den Zivildienst ordnungsgemäß abzuleisten.“
* **§ 23c Abs 4 Satz 3 ZDG:** „Stellt der / die von der Zivildienstserviceagentur beauftragte Facharzt oder Fachärztin keine
  Dienstunfähigkeit iSd § 19a Abs. 1 fest bzw. unterzieht sich der Zivildienstleistende nicht der Untersuchung, ist die Zivildienstleistung
  zu erbringen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Geltungsbeginn

Wo die frühere Fassung anders war, geben die Funktionen für ältere Fälle `none`: § 23a Abs 6 und 7 seit 19. Juli 2024 (`NOR40222257`
hat beide nicht); § 23a Abs 4a (bis 18. Juli 2024 zwei Tage ‚auch getrennt‘ statt
‚auch stundenweise‘ zu verbrauchen, `NOR40222257`; ohne Wirkung auf die Funktion), § 23b (früher zwei Wochen mit Anrechnung, `NOR12065695`) und § 16 Abs 3 und 4 (früher andere Voraussetzungen,
`NOR40068162`) seit 1. November 2010; § 15 Abs 2 Z 3 seit 1. Oktober 2013 (davor der dritte Tag, `NOR40122082`); § 15 Abs 2 Z 1, 2, 4 und 5 und § 23c Abs 4 seit 19. Juli 2024 (`NOR40211681`, `NOR40211684`); § 16 Abs 1 seit 1. November 2010; § 19a Abs 2 für Dienstunfähigkeit
ab 1. Jänner 2019, auch bei früherem Antritt (§ 76b Abs 14; vom 1. November 2010 an zuvor durchgehend mehr als 18 Tage, `NOR40122084`, davor
eine andere Regel, `NOR40068166`). § 23a Abs 2 bis 5 standen in `NOR40068170`
gleich, Abs 1 gab den Anspruch dort erst ab dem siebenten Monat. Für vor dem 1. März 1997 angetretenen Dienst gilt § 76b Abs 1 (eine
Woche Freistellung; nicht modelliert).

**Zum Inkrafttreten der Novelle 2024:** § 76c Abs 39 nennt für BGBl. I Nr. 104/2024 als Tag ‚XX. XXXX 202X‘, so auch die Kundmachung
selbst. Ohne gültige Angabe wendet das Modell Art 49 Abs 1 B-VG (`NOR40152501`) an (**Annahme**, eigene Folgerung): Das Gesetz tritt mit Ablauf
des Tages seiner Kundmachung (18. Juli 2024) in Kraft, also ab dem 19. Juli 2024. Das ist auch das Datum, das das RIS den neuen Fassungen
gibt.

## Rechtsprechung

* VwGH 17. 11. 2023, Ro 2022/11/0016 (ECLI:AT:VWGH:2023:RO2022110016.J10): Die 24 Kalendertage des § 19a Abs 2 müssen nicht
  zusammenhängen; bei Erreichen gilt der Zivildienstleistende ex lege als entlassen. Dienstunfähig ist nur, wer zu jedem Zivildienst unfähig ist
  (ECLI:AT:VWGH:2023:RO2022110016.J02); die Dienstunfähigkeit ist darum Eingabe.
* VwGH 6. 10. 2023, Ra 2021/11/0064 (ECLI:AT:VWGH:2023:RA2021110064.L02): „Gesundheitsschädigung infolge des Zivildienstes“ umfasst auch
  Unfälle auf dem Weg zwischen Wohnung und Einrichtung (zum Feld `dienstbedingt`).
* VwGH 17. 11. 2023, Ro 2022/11/0016 (ECLI:AT:VWGH:2023:RO2022110016.J06): Eine Verletzung der Meldepflichten führt nicht zwingend zur
  Anwendung des § 15.

Abgefragt beim VwGH (nur Rechtssätze): „ZDG 1986 §15“ (14 Treffer), „§19a“ (20), „§23a“ (0), „§23c“ (10).

## Spannungen

* § 15 Abs 2 Z 4 nennt weiter den „Amts- oder Vertrauensarzt der Einrichtung“; § 23c Abs 2 Z 3 und Abs 3 sprechen seit BGBl. I Nr. 126/2026
  vom Arzt, den die Einrichtung bekannt gegeben hat. Das Modell liest beide als dieselbe Untersuchung.

## Befunde

* **Ohne Einigung, kein erster Teil bei kurzem Dienst (`halbeSiebenterMonat_nur_ab_sieben`).** Die Zuweisung der Hälfte „zu Beginn des
  siebenten Monats“ geht ins Leere, wenn der Dienst vor dem siebenten Monat endet (etwa nach angerechnetem Präsenzdienst); das Modell gibt dort
  `none`.
* **Halbe Freistellung nur bei acht Monaten durch die Kommission (`ausmass_halb_nur_kommission`).** § 23a Abs 2 kürzt nicht für die nach § 7
  Abs 2 verkürzten Dienstzeiten.
* **Außerordentlicher Dienst rundet immer auf (`werktage_aufgerundet`).**
* **Dienstbedingte Krankheit zählt nur mit Zustimmung (`dienstbedingt_zaehlt_nur_mit_zustimmung`).**

## Nicht modelliert

* Die Vereinbarung über den Verbrauch (§ 23a Abs 3 Satz 1), die Ansprüche während der Freistellung und die weiteren Regeln zum Verbrauch
  nach der Geburt (§ 23a Abs 6 Satz 2 bis 4, 6 und 7; zu den Ansprüchen siehe `ZDG.Bezuege`); die Bedeutung von „Arbeitstag“ und „Werktag“ bei unregelmäßiger Dienstverteilung.
* Die Meldepflichten im Krankheitsfall (§ 23c Abs 1, 1a, Abs 2 Z 1 und 3, Abs 3 und Abs 4 Satz 1 und 2), die Untersuchung durch
  den Amtsarzt, die Prüfung der Wehrtauglichkeit durch die Stellungskommission (§ 23c Abs 5, seit 29. Dezember 2026) und die Feststellung des Entlassungszeitpunkts (§ 19a Abs 2 Satz 2 und 3), § 19a Abs 4 und 5 (Strafe siehe `ZDG.Strafen`).
* Der Zeitraum der Zurückstellung nach § 16 Abs 2 (Ermessen), § 15 Abs 1 und 3.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 15 Abs 2, 16 Abs 1, 3 und 4, 19a, 23a, 23b, 23c Abs 4 ZDG | `halbeSiebenterMonat_nur_ab_sieben`, `werktage_aufgerundet`, `dienstbedingt_zaehlt_nur_mit_zustimmung`

namespace AustrianLawLean.ZDG.Dienstfreistellung

open Grundlagen
open Grundlagen.Datum
open Grundlagen.Wertung (Wertung)

/-! ## Ausmaß der Dienstfreistellung (§ 23a Abs 2 bis 4) -/

/-- § 23a Abs 2: Dienstwoche des Zivildienstleistenden. -/
inductive Dienstwoche where
  /-- Sechs Arbeitstage: zwölf Arbeitstage Freistellung. -/
  | sechsTage
  /-- Fünftagewoche: zehn Arbeitstage Freistellung. -/
  | fuenfTage
  deriving DecidableEq, Repr

/-- § 23a Abs 2 Satz 1 und 2: Ausmaß in Arbeitstagen; bei einer Dienstzeit von acht Monaten nach § 1 Abs 5 Z 3 (Kommission) die Hälfte.
    @key 10005603/p23a/abs2
    @key 10005603/p23a/abs1 -/
def ausmass (w : Dienstwoche) (achtMonateKommission : Bool) : Nat :=
  let voll := match w with | .sechsTage => 12 | .fuenfTage => 10
  if achtMonateKommission then voll / 2 else voll

/-- § 23a Abs 3 Satz 2 und 3: So viele **halbe** Arbeitstage darf der Zivildienstleistende mindestens ungeteilt verbrauchen: die Hälfte des
    Ausmaßes. Seit 29. Dezember 2026 lässt Satz 3 Halbtage zu; vorher sagt der Text bei ungeradem Ausmaß (fünf Tage bei Kommission und
    Fünftagewoche) nicht, wie halbe Tage zählen (`none`).
    @key 10005603/p23a/abs3/satz2
    @key 10005603/p23a/abs3/satz3
    @nicht-modelliert 10005603/p23a/abs3/satz1: Gebot, eine Vereinbarung zu treffen. -/
def ungeteiltHalbtage (stichtag : Datum) (w : Dienstwoche) (achtMonateKommission : Bool) : Option Nat :=
  if Datum.lt stichtag Verlaengerung.abNovelle2026 && ausmass w achtMonateKommission % 2 != 0 then none
  else some (ausmass w achtMonateKommission)

/-- § 23a Abs 4: Kommt keine Vereinbarung zustande, so gebührt die erste Hälfte zu Beginn des siebenten Monats. Endet der Dienst vorher,
    gibt es diesen Zeitpunkt nicht (`none`, nicht geregelt).
    Gezählt wird ab dem Monatsersten des Antrittsmonats (§ 11 Abs 2 Satz 2: bei Antritt nach dem Monatsersten gilt dieser als Beginn).
    @key 10005603/p23a/abs4 -/
def halbeSiebenterMonat (beginn dienstende : Datum) : Option Datum :=
  let siebter := plusMonate ⟨beginn.jahr, beginn.monat, 1⟩ 6
  if Datum.le siebter dienstende then some siebter else none

/-- § 23a Abs 4 zweiter Teil: Der Rest gebührt am Ende des letzten Monats der Dienstleistung. Endet der Dienst am letzten Tag eines
    Kalendermonats (gezählt wird ab einem Monatsersten, § 11 Abs 2 Satz 2), ist das der Tag `dienstende`. Endet er mitten im Monat oder
    vor dem siebenten Monat (dann gibt es auch keine erste Hälfte), ist der Zeitpunkt nicht geregelt (`none`).
    @key 10005603/p23a/abs4 -/
def restAmLetztenMonatsende (beginn dienstende : Datum) : Option Datum :=
  if (halbeSiebenterMonat beginn dienstende).isSome && dienstende.tag == tageImMonat dienstende.jahr dienstende.monat
  then some dienstende else none

/-- Befund: Eine halbe Freistellung gibt es genau bei acht Monaten durch die Kommission. -/
theorem ausmass_halb_nur_kommission (w : Dienstwoche) :
    ausmass w true * 2 = ausmass w false ∧ ausmass w true < ausmass w false := by
  cases w <;> decide

/-- Ausgewiesen (folgt aus der Definition): Die Hälfte zu Beginn des siebenten Monats gibt es genau dann nicht, wenn der Dienst vorher endet. -/
theorem halbeSiebenterMonat_nur_ab_sieben (b e : Datum) :
    halbeSiebenterMonat b e = none ↔ Datum.le (plusMonate ⟨b.jahr, b.monat, 1⟩ 6) e = false := by
  unfold halbeSiebenterMonat
  dsimp only
  cases h : Datum.le (plusMonate ⟨b.jahr, b.monat, 1⟩ 6) e <;> simp

example : halbeSiebenterMonat ⟨2027, 3, 3⟩ ⟨2027, 11, 30⟩ = some ⟨2027, 9, 1⟩ := by decide

/-- Beispiele zum Rest: Ende am 30. November 2027 ja; am 15. November nicht geregelt; Ende vor dem siebenten Monat (31. August) auch nicht. -/
example :
    restAmLetztenMonatsende ⟨2027, 3, 1⟩ ⟨2027, 11, 30⟩ = some ⟨2027, 11, 30⟩ ∧ restAmLetztenMonatsende ⟨2027, 3, 1⟩ ⟨2027, 11, 15⟩ = none ∧
    restAmLetztenMonatsende ⟨2027, 3, 1⟩ ⟨2027, 8, 31⟩ = none ∧ restAmLetztenMonatsende ⟨2027, 3, 1⟩ ⟨2027, 9, 30⟩ = some ⟨2027, 9, 30⟩ ∧
    restAmLetztenMonatsende ⟨2027, 9, 1⟩ ⟨2028, 5, 31⟩ = some ⟨2028, 5, 31⟩ := by
  decide

/-- Beispiele: zwölf bzw. zehn Arbeitstage, bei Kommission sechs bzw. fünf; die Hälfte von fünf Tagen sind fünf Halbtage (vor dem 29. Dezember 2026 nicht geregelt); Dienstbeginn 1. März
    2027: Der siebente Monat beginnt am 1. September (auch bei Antritt am 3. März); endet der Dienst am 31. August, gibt es ihn nicht. -/
example :
    ausmass .sechsTage false = 12 ∧ ausmass .fuenfTage false = 10 ∧ ausmass .sechsTage true = 6 ∧ ausmass .fuenfTage true = 5 ∧
    ungeteiltHalbtage ⟨2027, 3, 1⟩ .sechsTage false = some 12 ∧ ungeteiltHalbtage ⟨2027, 3, 1⟩ .fuenfTage true = some 5 ∧
    ungeteiltHalbtage ⟨2026, 12, 28⟩ .sechsTage true = some 6 ∧ ungeteiltHalbtage ⟨2026, 12, 28⟩ .fuenfTage true = none ∧
    halbeSiebenterMonat ⟨2027, 3, 1⟩ ⟨2027, 11, 30⟩ = some ⟨2027, 9, 1⟩ ∧ halbeSiebenterMonat ⟨2027, 3, 1⟩ ⟨2027, 9, 1⟩ = some ⟨2027, 9, 1⟩ ∧
    halbeSiebenterMonat ⟨2027, 3, 1⟩ ⟨2027, 8, 31⟩ = none := by
  decide +kernel

/-! ## Besondere Freistellungen (§ 23a Abs 4a, 5, 6, 7 und § 23b) -/

/-- § 23b gilt in der heutigen Gestalt und § 23a Abs 4a mit denselben Voraussetzungen und zwei Tagen seit dem 1. November 2010 (stundenweise
    erst seit dem 19. Juli 2024, davor ‚auch getrennt‘, `NOR40222257`; bis 31. Oktober 2010: § 23b mit zwei Wochen und
    Anrechnung, `NOR12065695`; kein Abs 4a, `NOR40068170`). -/
def abSonderfrei : Datum := ⟨2010, 11, 1⟩

/-- § 23a Abs 4a: Ist die Freistellung aus beruflichen oder Ausbildungsgründen zu gewähren? Bis zwei Tage zusätzlich zum Anspruch (das
    stundenweise Verbrauchen bleibt außer Betracht; `verbraucht`: schon gewährte Tage, Lesart: zwei Tage je Dienst). Satz 2 verlangt die
    Information mindestens eine Woche (sieben Tage) vorher und eine Bestätigung, nennt aber für keines der beiden eine Folge: Fehlt eines,
    ist die Antwort offen. `stichtag` ist der Termin; vor dem 1. November 2010 `none`.
    @key 10005603/p23a/abs4a -/
def zweiTageZuGewaehren (stichtag : Datum) (grund : Bool) (tage verbraucht vorlaufTage : Nat) (bestaetigung : Bool) : Option Wertung :=
  if Datum.lt stichtag abSonderfrei then none
  else some (if grund && decide (tage + verbraucht ≤ 2) then
    (if decide (7 ≤ vorlaufTage) && bestaetigung then .ja else .offen) else .nein)

/-- § 23a Abs 5: Werden die Tage einer Erkrankung während der Freistellung nicht auf den Anspruch angerechnet? Dauer länger als drei
    Kalendertage und Meldung und Nachweis eingehalten.
    @key 10005603/p23a/abs5 -/
def erkrankungNichtAngerechnet (krankheitsTage : Nat) (meldungUndNachweis : Bool) : Bool :=
  decide (3 < krankheitsTage) && meldungUndNachweis

/-- § 23a Abs 6: Verlangte Freistellung nach der Geburt des Kindes. `beginn` ist der erste Tag der Freistellung. -/
structure Geburtsurlaub where
  /-- Tag der Geburt. -/
  geburt : Datum
  /-- Erster Tag der verlangten Freistellung. -/
  beginn : Datum
  /-- Der Antragsteller leistet ordentlichen Zivildienst. -/
  ordentlich : Bool
  /-- Das Kind gehört zum Haushalt. -/
  imHaushalt : Bool
  /-- Tag, an dem der Vorgesetzte informiert wurde. -/
  informiert : Datum
  /-- Letzter Tag der Dienstleistung (§ 23a Abs 6 Satz 5). -/
  dienstende : Datum

/-- § 23a Abs 6 ist in dieser Fassung ab diesem Tag anwendbar (BGBl. I Nr. 104/2024; siehe Geltungsbeginn). -/
def abGeburtsurlaub : Datum := ⟨2024, 7, 19⟩

/-- § 23a Abs 6 Satz 5: der letzte Tag der Freistellung: 27 Tage nach dem Beginn, spätestens das Ende der Dienstleistung. Beginnt sie erst
    nach dem Dienstende, gibt es keinen (`none`).
    @key 10005603/p23a/abs6/satz5 -/
def geburtsEnde (beginn dienstende : Datum) : Option Datum :=
  if Datum.lt dienstende beginn then none
  else some (if Datum.le (plusTage beginn 27) dienstende then plusTage beginn 27 else dienstende)

/-- § 23a Abs 6 Satz 1 und 5: Anspruch auf vier Wochen (28 Tage) innerhalb der zwölf Wochen (84 Tage) nach der Geburt: Die Freistellung
    beginnt frühestens am Tag der Geburt und endet spätestens mit dem 84. Tag nach ihr (Lesart der Zählung: von `beginn` bis
    `beginn` + 27). Sie endet jedenfalls mit dem Dienst (`geburtsEnde`); maßgeblich für die zwölf Wochen ist das so gekürzte Ende. Ist
    nicht eine Woche vorher informiert worden (Satz 7), ist die Folge offen, denn der Text nennt keine. Vor dem Geltungsbeginn `none`.
    @key 10005603/p23a/abs6/satz1
    @key 10005603/p23a/abs6/satz7
    @nicht-modelliert 10005603/p23a/abs6/satz2-4: Ansprüche während der Freistellung und Abschluss begonnener Ausbildungen.
    @nicht-modelliert 10005603/p23a/abs6/satz6: Einrechnung in die Dienstdauer, keine eigene Rechnung. -/
def geburtsAnspruch (g : Geburtsurlaub) : Option Wertung :=
  if Datum.lt g.geburt abGeburtsurlaub then none
  else some (if g.ordentlich && g.imHaushalt && Datum.le g.geburt g.beginn &&
      (geburtsEnde g.beginn g.dienstende).any (fun e => decide (e.toTag ≤ g.geburt.toTag + 84)) then
    (if g.informiert.toTag + 7 ≤ g.beginn.toTag then .ja else .offen) else .nein)

/-- § 23a Abs 7: Werktage Freistellung im außerordentlichen Zivildienst: 30 je Jahr, anteilig nach Kalendertagen, angebrochene Werktage voll.
    `jahrTage` ist die Zahl der Tage des Jahres, an dem der Anteil gemessen wird (Lesart: der Text nennt keine Tageszählung). -/
def werktageAnteil (diensttage jahrTage : Nat) : Nat := (30 * diensttage + jahrTage - 1) / jahrTage

/-- § 23a Abs 7 (seit 19. Juli 2024): die Werktage für außerordentlichen Dienst, der am Tag `beginn` beginnt; früher `none`, ebenso bei
    einem Jahr ohne Tage (unmögliche Eingabe).
    @key 10005603/p23a/abs7/satz1-3
    @nicht-modelliert 10005603/p23a/abs7/satz4: Ohne Vereinbarung am Ende des letzten Monats; ein Zeitpunkt ohne Rechnung. -/
def werktageAusserordentlich (beginn : Datum) (diensttage jahrTage : Nat) : Option Nat :=
  if Datum.lt beginn abGeburtsurlaub || jahrTage == 0 then none else some (werktageAnteil diensttage jahrTage)

/-- § 23b: Kann eine Sonderfreistellung bewilligt werden? In dringenden Fällen, im unbedingt notwendigen Ausmaß, höchstens eine Woche
    (sieben Tage). `ja` heißt nur, dass die Grenzen eingehalten sind, ein Anspruch besteht nicht. Vor dem 1. November 2010 `none` (damals
    zwei Wochen mit Anrechnung).
    @key 10005603/p23b -/
def sonderfreistellungZulaessig (tag : Datum) (tage : Nat) (dringend notwendig : Wertung) : Option Wertung :=
  if Datum.lt tag abSonderfrei then none else some ((Wertung.ofBool (decide (tage ≤ 7))).und (dringend.und notwendig))

/-- Befund: Angebrochene Werktage zählen voll: Die Freistellung ist nie kleiner als der genaue Anteil. -/
theorem werktage_aufgerundet (d j : Nat) (hj : 0 < j) : 30 * d ≤ werktageAnteil d j * j := by
  unfold werktageAnteil
  have h := Nat.div_add_mod (30 * d + j - 1) j
  have h2 := Nat.mod_lt (30 * d + j - 1) hj
  rw [Nat.mul_comm j] at h
  omega

/-- Befund: Mehr als der aufgerundete Anteil ist es auch nicht. -/
theorem werktage_hoechstens_aufgerundet (d j : Nat) (hj : 0 < j) : werktageAnteil d j * j < 30 * d + j := by
  unfold werktageAnteil
  have h := Nat.div_add_mod (30 * d + j - 1) j
  rw [Nat.mul_comm j] at h
  omega

/-- Beispiele zu Abs 4a, 5, 7 und § 23b, je beidseitig an der Grenze und am Geltungsbeginn. -/
example :
    zweiTageZuGewaehren ⟨2027, 3, 1⟩ true 2 0 7 true = some .ja ∧ zweiTageZuGewaehren ⟨2027, 3, 1⟩ true 3 0 7 true = some .nein ∧
    zweiTageZuGewaehren ⟨2027, 3, 1⟩ true 1 2 7 true = some .nein ∧ zweiTageZuGewaehren ⟨2027, 3, 1⟩ true 1 1 7 true = some .ja ∧
    zweiTageZuGewaehren ⟨2027, 3, 1⟩ true 2 0 6 true = some .offen ∧ zweiTageZuGewaehren ⟨2027, 3, 1⟩ true 2 0 7 false = some .offen ∧
    zweiTageZuGewaehren ⟨2027, 3, 1⟩ false 2 0 7 true = some .nein ∧ zweiTageZuGewaehren ⟨2010, 10, 31⟩ true 2 0 7 true = none ∧
    erkrankungNichtAngerechnet 4 true = true ∧ erkrankungNichtAngerechnet 3 true = false ∧ erkrankungNichtAngerechnet 4 false = false ∧
    werktageAusserordentlich ⟨2027, 1, 1⟩ 365 365 = some 30 ∧ werktageAusserordentlich ⟨2027, 1, 1⟩ 73 365 = some 6 ∧
    werktageAusserordentlich ⟨2027, 1, 1⟩ 74 365 = some 7 ∧ werktageAusserordentlich ⟨2027, 1, 1⟩ 1 365 = some 1 ∧
    werktageAusserordentlich ⟨2027, 1, 1⟩ 0 365 = some 0 ∧ werktageAusserordentlich ⟨2027, 1, 1⟩ 73 0 = none ∧ werktageAusserordentlich ⟨2024, 7, 18⟩ 73 365 = none ∧
    sonderfreistellungZulaessig ⟨2027, 3, 1⟩ 7 .ja .ja = some .ja ∧ sonderfreistellungZulaessig ⟨2027, 3, 1⟩ 8 .ja .ja = some .nein ∧
    sonderfreistellungZulaessig ⟨2027, 3, 1⟩ 7 .ja .nein = some .nein ∧ sonderfreistellungZulaessig ⟨2027, 3, 1⟩ 3 .offen .ja = some .offen ∧
    sonderfreistellungZulaessig ⟨2010, 10, 31⟩ 3 .ja .ja = none := by
  decide

/-- Beispiele zu Abs 6: Geburt 1. März 2027, der 84. Tag danach ist der 24. Mai; Dienstende am 30. November. Beginn am 27. April (28 Tage bis
    24. Mai) geht, am 28. April nicht; vor der Geburt nicht; Information am 20. April für den 27. April reicht, am 21. ist die Folge offen; Fall
    vor dem Geltungsbeginn nicht entschieden. Endet der Dienst am 20. Mai, geht auch ein Beginn am 10. Mai (Freistellung bis 20. Mai), nach dem
    Dienstende nicht. -/
example :
    geburtsAnspruch ⟨⟨2027, 3, 1⟩, ⟨2027, 4, 27⟩, true, true, ⟨2027, 4, 20⟩, ⟨2027, 11, 30⟩⟩ = some .ja ∧
    geburtsAnspruch ⟨⟨2027, 3, 1⟩, ⟨2027, 4, 28⟩, true, true, ⟨2027, 4, 20⟩, ⟨2027, 11, 30⟩⟩ = some .nein ∧
    geburtsAnspruch ⟨⟨2027, 3, 1⟩, ⟨2027, 4, 27⟩, true, true, ⟨2027, 4, 21⟩, ⟨2027, 11, 30⟩⟩ = some .offen ∧
    geburtsAnspruch ⟨⟨2027, 3, 1⟩, ⟨2027, 3, 1⟩, true, true, ⟨2027, 2, 22⟩, ⟨2027, 11, 30⟩⟩ = some .ja ∧
    geburtsAnspruch ⟨⟨2027, 3, 1⟩, ⟨2027, 2, 28⟩, true, true, ⟨2027, 2, 1⟩, ⟨2027, 11, 30⟩⟩ = some .nein ∧
    geburtsAnspruch ⟨⟨2027, 3, 1⟩, ⟨2027, 4, 1⟩, false, true, ⟨2027, 3, 1⟩, ⟨2027, 11, 30⟩⟩ = some .nein ∧
    geburtsAnspruch ⟨⟨2027, 3, 1⟩, ⟨2027, 4, 1⟩, true, false, ⟨2027, 3, 1⟩, ⟨2027, 11, 30⟩⟩ = some .nein ∧
    geburtsAnspruch ⟨⟨2023, 3, 1⟩, ⟨2023, 4, 1⟩, true, true, ⟨2023, 3, 1⟩, ⟨2023, 11, 30⟩⟩ = none ∧
    geburtsAnspruch ⟨⟨2027, 3, 1⟩, ⟨2027, 5, 10⟩, true, true, ⟨2027, 5, 1⟩, ⟨2027, 5, 20⟩⟩ = some .ja ∧
    geburtsAnspruch ⟨⟨2027, 3, 1⟩, ⟨2027, 5, 21⟩, true, true, ⟨2027, 5, 1⟩, ⟨2027, 5, 20⟩⟩ = some .nein ∧
    geburtsAnspruch ⟨⟨2027, 3, 1⟩, ⟨2027, 5, 10⟩, true, true, ⟨2027, 5, 1⟩, ⟨2027, 5, 25⟩⟩ = some .nein ∧
    geburtsEnde ⟨2027, 4, 1⟩ ⟨2027, 12, 31⟩ = some ⟨2027, 4, 28⟩ ∧ geburtsEnde ⟨2027, 4, 1⟩ ⟨2027, 4, 15⟩ = some ⟨2027, 4, 15⟩ ∧ geburtsEnde ⟨2027, 5, 1⟩ ⟨2027, 4, 15⟩ = none := by
  decide +kernel

/-- Grenztage: die Geltungsbeginne selbst und ein Dienstende am Beginn bzw. am 27. Tag danach. -/
example :
    zweiTageZuGewaehren ⟨2010, 11, 1⟩ true 2 0 7 true = some .ja ∧
    geburtsEnde ⟨2027, 4, 1⟩ ⟨2027, 4, 1⟩ = some ⟨2027, 4, 1⟩ ∧ geburtsEnde ⟨2027, 4, 1⟩ ⟨2027, 4, 27⟩ = some ⟨2027, 4, 27⟩ ∧
    geburtsAnspruch ⟨⟨2024, 7, 19⟩, ⟨2024, 7, 19⟩, true, true, ⟨2024, 7, 1⟩, ⟨2024, 12, 31⟩⟩ = some .ja ∧
    werktageAusserordentlich ⟨2024, 7, 19⟩ 73 365 = some 6 := by
  decide +kernel

/-! ## Krankheit: Bestätigung, Nichteinrechnung, Entlassung -/

/-- § 15 Abs 2 Z 3 nennt den siebten Kalendertag seit dem 1. Oktober 2013 (die Fassung bis 30. September 2013, `NOR40122082`, nennt den
    dritten Tag). -/
def abSiebterTag : Datum := ⟨2013, 10, 1⟩

/-- § 23c Abs 2 Z 2 und § 15 Abs 2 Z 3: Wird die Zeit der Abwesenheit nicht in den ordentlichen Zivildienst eingerechnet? Die Bestätigung war
    nicht spätestens am siebten Kalendertag nach Beginn übermittelt, obwohl es zumutbar war. `uebermittelt = none`: bis zum Tag `heute` nicht
    übermittelt. Läuft die Frist am Tag `heute` noch, ist noch nichts versäumt: `offen`, außer die Übermittlung ist nicht zumutbar (`nein`).
    Vor dem 1. Oktober 2013 `none`.
    **Lesart:** Der siebte Kalendertag bleibt auch an einem freien Tag das Ende (der Text sagt „Kalendertag“; die Zumutbarkeit ist Eingabe);
    nach der Gegenlesart (§ 33 Abs 2 AVG) rückte er auf den nächsten Werktag.
    @key 10005603/p15/abs2/z3 -/
def nichtEingerechnet (beginn heute : Datum) (uebermittelt : Option Datum) (zumutbar : Wertung) : Option Wertung :=
  if Datum.lt beginn abSiebterTag then none
  else some (if uebermittelt.any (fun t => decide (t.toTag ≤ beginn.toTag + 7)) then .nein
    else if uebermittelt.isNone && decide (heute.toTag ≤ beginn.toTag + 7) then (if zumutbar = .nein then .nein else .offen)
    else zumutbar)

/-- Zeiten nach § 15 Abs 2 Z 1, 2, 4 und 5. -/
structure Abwesenheit where
  /-- Z 1: Haft oder sonstige behördliche Anhaltung. -/
  haft : Bool
  /-- Z 2: kein Dienst aus sonstigen, vorsätzlich oder grob fahrlässig selbst verschuldeten Gründen (Wertung). -/
  selbstVerschuldet : Wertung
  /-- Z 4 und 5: der verlangten Untersuchung (Amts- oder Vertrauensarzt, beauftragter Facharzt) nicht unterzogen und noch nicht
      nachgekommen oder wieder angetreten. -/
  untersuchungOffen : Bool
  /-- Z 4 und 5: Die Untersuchung war zumutbar (Wertung). -/
  zumutbar : Wertung

/-- § 15 Abs 2 Z 1, 2, 4 und 5: Wird die Zeit am Tag `tag` nicht eingerechnet? Vor dem 19. Juli 2024 `none` (Z 5 gab es nicht, Z 4 war
    anders gefasst, `NOR40211681`).
    @key 10005603/p15/abs2/satz1
    @key 10005603/p15/abs2/z1
    @key 10005603/p15/abs2/z2
    @key 10005603/p15/abs2/z4
    @key 10005603/p15/abs2/z5
    @nicht-modelliert 10005603/p15/abs1: Verweis auf die Zeiten im Zuweisungsbescheid.
    @nicht-modelliert 10005603/p15/abs3: Feststellung durch die Agentur, Verfahrensschritt. -/
def nichtEinzurechnen (tag : Datum) (a : Abwesenheit) : Option Wertung :=
  if Datum.lt tag abGeburtsurlaub then none
  else some ((Wertung.ofBool a.haft).oder (a.selbstVerschuldet.oder ((Wertung.ofBool a.untersuchungOffen).und a.zumutbar)))

/-- Beispiele zu § 15 Abs 2: Haft zählt nie; ohne Umstände wird eingerechnet; die versäumte Untersuchung nur, wenn sie zumutbar war. -/
example :
    nichtEinzurechnen ⟨2027, 3, 1⟩ ⟨true, .nein, false, .nein⟩ = some .ja ∧
    nichtEinzurechnen ⟨2027, 3, 1⟩ ⟨false, .nein, false, .ja⟩ = some .nein ∧
    nichtEinzurechnen ⟨2027, 3, 1⟩ ⟨false, .offen, false, .nein⟩ = some .offen ∧
    nichtEinzurechnen ⟨2027, 3, 1⟩ ⟨false, .nein, true, .ja⟩ = some .ja ∧
    nichtEinzurechnen ⟨2027, 3, 1⟩ ⟨false, .nein, true, .nein⟩ = some .nein ∧
    nichtEinzurechnen ⟨2024, 7, 18⟩ ⟨true, .nein, false, .nein⟩ = none := by
  decide

/-- § 23c Abs 4 Satz 3: Ist trotz ärztlicher Bescheinigung Dienst zu leisten, nachdem die Agentur eine Facharztuntersuchung angewiesen hat?
    Ja, wenn er sich nicht untersuchen lässt oder keine Dienstunfähigkeit festgestellt wird. Vor dem 19. Juli 2024 `none`.
    @key 10005603/p23c/abs4/satz3
    @nicht-modelliert 10005603/p23c/abs4/satz1-2: Befugnis der Agentur bei begründetem Zweifel und Kosten.
    @nicht-modelliert 10005603/p23c/abs1: Anzeige- und Glaubhaftmachungspflicht.
    @nicht-modelliert 10005603/p23c/abs1a: Meldepflicht.
    @nicht-modelliert 10005603/p23c/abs2: Pflichten bei Krankheit; die Folge der verspäteten Bestätigung steht in § 15 Abs 2 Z 3 (`nichtEingerechnet`).
    @nicht-modelliert 10005603/p23c/abs3: Befugnis des Vorgesetzten.
    @nicht-modelliert 10005603/p23c/abs5: Untersuchung der Wehrtauglichkeit bei Zweifeln, Verfahren vor der Stellungskommission. -/
def dienstNachFacharzt (tag : Datum) (untersucht unfaehigFestgestellt : Bool) : Option Bool :=
  if Datum.lt tag abGeburtsurlaub then none else some (!untersucht || !unfaehigFestgestellt)

/-- § 16 Abs 1: Kann der Zivildienstleistende vorzeitig entlassen werden? Trotz Aufforderung durch den Vorgesetzten zeigt sein Verhalten,
    dass er den Dienst nicht ordnungsgemäß ableisten will (Wertung). Eine Befugnis („kann“). Vor dem 1. November 2010 `none`.
    @key 10005603/p16/abs1
    @nicht-modelliert 10005603/p16/abs2: Festsetzung des Zeitraums der Zurückstellung, Ermessen.
    @nicht-modelliert 10005603/p16/abs5: Disziplinarrecht bleibt unberührt. -/
def entlassungMoeglich (tag : Datum) (aufgefordert : Bool) (unwillig : Wertung) : Option Wertung :=
  if Datum.lt tag abSonderfrei then none else some ((Wertung.ofBool aufgefordert).und unwillig)

/-- Beispiele zu § 23c Abs 4 und § 16 Abs 1. -/
example :
    dienstNachFacharzt ⟨2027, 3, 1⟩ true true = some false ∧ dienstNachFacharzt ⟨2027, 3, 1⟩ true false = some true ∧
    dienstNachFacharzt ⟨2027, 3, 1⟩ false true = some true ∧ dienstNachFacharzt ⟨2024, 7, 18⟩ true true = none ∧
    entlassungMoeglich ⟨2027, 3, 1⟩ true .ja = some .ja ∧ entlassungMoeglich ⟨2027, 3, 1⟩ false .ja = some .nein ∧
    entlassungMoeglich ⟨2027, 3, 1⟩ true .offen = some .offen ∧ entlassungMoeglich ⟨2010, 10, 31⟩ true .ja = none := by
  decide

/-- § 19a Abs 3: Wird ein Zeitraum der Dienstunfähigkeit in die 24 Tage eingerechnet? Dienstbedingte (auch Wegunfälle, VwGH Ra 2021/11/0064)
    nur mit Zustimmung.
    @key 10005603/p19a/abs3 -/
def zaehltTag (dienstbedingt zustimmung : Bool) : Bool := !dienstbedingt || zustimmung

/-- Ein Zeitraum der Dienstunfähigkeit aus gesundheitlichen Gründen. -/
structure Krankenstand where
  /-- Kalendertage. -/
  tage : Nat
  /-- § 19a Abs 3: nachweislich auf eine Gesundheitsschädigung infolge des Zivildienstes zurückzuführen. -/
  dienstbedingt : Bool
  /-- § 19a Abs 3: Der Zivildienstleistende ist mit der Einrechnung einverstanden. -/
  zustimmung : Bool

/-- § 19a Abs 2 und 3: die eingerechneten Kalendertage.
    @nicht-modelliert 10005603/p19a/abs1: Begriff der Dienstunfähigkeit; das Ergebnis ist Eingabe.
    @nicht-modelliert 10005603/p19a/abs4: Neue Zuweisung „sobald wie möglich“.
    @nicht-modelliert 10005603/p19a/abs5: Mitteilungspflicht (Strafe: § 66). -/
def gezaehlteTage (l : List Krankenstand) : Nat :=
  (l.filter fun k => zaehltTag k.dienstbedingt k.zustimmung).foldl (fun n k => n + k.tage) 0

/-- § 19a Abs 2 in dieser Fassung gilt ab dem 1. Jänner 2019, auch für früher Angetretene (§ 76b Abs 14: Tage davor werden eingerechnet). -/
def abEntlassung : Datum := ⟨2019, 1, 1⟩

/-- § 19a Abs 2 und § 76b Abs 14: Gilt der Zivildienstleistende als vorzeitig entlassen? Insgesamt 24 gezählte Kalendertage. `stichtag` ist
    der letzte Tag der Dienstunfähigkeit in der Liste; liegt er vor 2019, `none` (frühere Regel). Wer schon vor 2019 auf 24 Tage kam, gilt mit
    dem ersten Krankheitstag ab 2019 als entlassen.
    @key 10005603/p19a/abs2/satz1
    @nicht-modelliert 10005603/p19a/abs2/satz2-3: Untersuchung durch den Amtsarzt und Feststellung des Zeitpunkts. -/
def entlassen (stichtag : Datum) (l : List Krankenstand) : Option Bool :=
  if Datum.lt stichtag abEntlassung then none else some (decide (24 ≤ gezaehlteTage l))

/-- § 16 Abs 3 und 4: Darf die verbleibende Dienstzeit um `neu` Tage verlängert werden, wenn schon `bisher` Tage angeordnet sind? Insgesamt
    nicht länger als drei Wochen (21 Tage); die Voraussetzung (`verstoss`: weiterer schwerer Verstoß nach dem Verhalten, das zur
    disziplinären Entlassung führte) ist eine Eingabe. `tag` ist der Tag des Bescheids; vor dem 1. November 2010 `none` (andere
    Voraussetzungen, `NOR40068162`).
    @key 10005603/p16/abs4
    @key 10005603/p16/abs3 -/
def verlaengerungZulaessig (tag : Datum) (bisher neu : Nat) (verstoss : Bool) : Option Bool :=
  if Datum.lt tag abSonderfrei then none else some (verstoss && decide (bisher + neu ≤ 21))

/-- Ausgewiesen (folgt aus der Definition): Dienstbedingte Dienstunfähigkeit zählt nur mit Zustimmung. -/
theorem dienstbedingt_zaehlt_nur_mit_zustimmung (z : Bool) : zaehltTag true z = z := by simp [zaehltTag]

/-- Beispiele: 23 Tage nicht, 24 Tage entlassen; 20 eigene und 10 dienstbedingte ohne Zustimmung nicht, mit Zustimmung ja. -/
example :
    entlassen ⟨2027, 3, 1⟩ [⟨23, false, false⟩] = some false ∧ entlassen ⟨2027, 3, 1⟩ [⟨24, false, false⟩] = some true ∧
    entlassen ⟨2027, 3, 1⟩ [⟨20, false, false⟩, ⟨10, true, false⟩] = some false ∧
    entlassen ⟨2027, 3, 1⟩ [⟨20, false, false⟩, ⟨10, true, true⟩] = some true ∧
    entlassen ⟨2018, 12, 31⟩ [⟨30, false, false⟩] = none ∧ entlassen ⟨2019, 1, 1⟩ [⟨30, false, false⟩] = some true := by
  decide +kernel

/-- Beispiele zur Nichteinrechnung: Beginn 1. März, der siebte Kalendertag danach ist der 8. März; an diesem Tag ist noch nichts
    versäumt, am 9. schon. -/
example :
    nichtEingerechnet ⟨2027, 3, 1⟩ ⟨2027, 4, 1⟩ (some ⟨2027, 3, 8⟩) .ja = some .nein ∧
    nichtEingerechnet ⟨2027, 3, 1⟩ ⟨2027, 4, 1⟩ (some ⟨2027, 3, 9⟩) .ja = some .ja ∧
    nichtEingerechnet ⟨2027, 3, 1⟩ ⟨2027, 4, 1⟩ none .offen = some .offen ∧ nichtEingerechnet ⟨2027, 3, 1⟩ ⟨2027, 4, 1⟩ none .nein = some .nein ∧
    nichtEingerechnet ⟨2027, 3, 1⟩ ⟨2027, 3, 8⟩ none .ja = some .offen ∧ nichtEingerechnet ⟨2027, 3, 1⟩ ⟨2027, 3, 9⟩ none .ja = some .ja ∧
    nichtEingerechnet ⟨2027, 3, 1⟩ ⟨2027, 3, 3⟩ none .nein = some .nein ∧
    nichtEingerechnet ⟨2013, 9, 30⟩ ⟨2013, 11, 1⟩ none .ja = none ∧ nichtEingerechnet ⟨2013, 10, 1⟩ ⟨2013, 11, 1⟩ none .ja = some .ja := by
  decide +kernel

/-- Beispiele zur Verlängerung: 21 Tage insgesamt gehen, 22 nicht, ohne Verstoß nie. -/
example :
    verlaengerungZulaessig ⟨2027, 3, 1⟩ 14 7 true = some true ∧ verlaengerungZulaessig ⟨2027, 3, 1⟩ 14 8 true = some false ∧
    verlaengerungZulaessig ⟨2027, 3, 1⟩ 0 1 false = some false ∧ verlaengerungZulaessig ⟨2010, 10, 31⟩ 0 1 true = none := by
  decide

/-! Grenztage und Grenzzahlen (Gegenproben zur Mutationsprüfung). -/
example : ungeteiltHalbtage ⟨2026, 12, 29⟩ .fuenfTage true = some 5 ∧
    ungeteiltHalbtage ⟨2026, 12, 28⟩ .fuenfTage false = some 10 := by decide

end AustrianLawLean.ZDG.Dienstfreistellung
