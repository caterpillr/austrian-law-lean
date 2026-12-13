import AustrianLawLean.WWFSG.Eigenmittelersatz

/-!
# Finanzierungsbeitrag und Rückzahlung beim Auszug aus der geförderten Mietwohnung (§ 69 WWFSG)

Fassung: RIS, Landesrecht Wien, geltende Fassung am 13. Dezember 2026, CC BY 4.0. Wiener Wohnbauförderungs- und
Wohnhaussanierungsgesetz (WWFSG; Gesetzesnummer 20000049) § 69 (`LWI40016733`, in Kraft seit 1. März 2024), § 17
(`LWI40017125`) und § 18 (`LWI40017126`, beide in Kraft seit 1. Jänner 2025).

Zitate:
* **§ 69 Abs 1 Satz 1 WWFSG:** „Im Falle der Vermietung eines nach dem I. Hauptstück, ausgenommen nach § 15, geförderten
  Mietgegenstandes ist der Vermieter berechtigt, vom Mieter einen Baukostenbeitrag bis zum Ausmaß der auf den Mietgegenstand
  gemäß § 8 entfallenden Eigenmittel sowie die anteiligen Grundkosten zu begehren (Finanzierungsbeitrag).“
* **§ 69 Abs 2 WWFSG:** „Bei Auflösung eines Miet- oder sonstigen Nutzungsvertrages entsteht dem ausscheidenden Mieter bzw.
  Nutzungsberechtigten ein Anspruch auf Rückzahlung des von ihm gemäß Abs. 1 geleisteten Finanzierungsbeitrages, vermindert um
  1 vH pro Jahr, gerechnet ab Erteilung der baubehördlichen Benützungsbewilligung (Fertigstellungsanzeige gemäß § 128
  Bauordnung für Wien), bei allfälligem früheren Beziehen der Baulichkeit ab diesem Zeitpunkt.“
* **§ 69 Abs 3 WWFSG:** „Der Betrag gemäß Abs. 2 ist binnen 8 Wochen nach Räumung des Mietgegenstandes an den ausscheidenden
  Mieter auszuzahlen und kann in gleicher Höhe vom nachfolgenden Mieter begehrt werden.“
* **§ 69 Abs 5 WWFSG:** „Für Förderungswerber, auf welche das Wohnungsgemeinnützigkeitsgesetz anzuwenden ist, gelten die Abs. 2
  bis 4 nicht.“
* **§ 17 Abs 5 Satz 2 WWFSG:** „Die vom Darlehensnehmer und den Mitverpflichteten gegenüber dem Vermieter bestehenden
  Rückforderungsansprüche wegen der eingebrachten Eigenmitteln haben in Höhe der Aushaftung des Eigenmittelersatzdarlehens
  zugunsten des Landes Wien als abgetreten zu gelten.“
* **§ 18 Abs 4 WWFSG:** „Vor Gewährung des Eigenmittelersatzdarlehens ist eine Erklärung der Vermieterin oder des Vermieters
  abzugeben, im Falle einer Rückzahlung des Finanzierungsbeitrages vorerst das aushaftende Eigenmittelersatzdarlehen vom
  Finanzierungsbeitrag gemäß § 69 Abs. 1 erster und dritter Satz abzudecken.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Was modelliert ist

* **Höchstbetrag des Finanzierungsbeitrags** (`beitragZulaessig`, Abs 1 Satz 1): Eigenmittel plus anteilige Grundkosten.
* **Rückzahlung beim Auszug** (`rueckzahlung`, `anspruch`, Abs 2 und 5): Finanzierungsbeitrag, vermindert um 1 vH je Jahr ab
  Benützungsbewilligung oder früherem Bezug (`abrechnungsbeginn`, `volleJahre`); kein Anspruch nach Abs 2, wenn das
  Wohnungsgemeinnützigkeitsgesetz anzuwenden ist (Abs 5).
* **Auszahlung** (`auszahlungsfrist`, Abs 3): acht Wochen nach Räumung; derselbe Betrag kann der Vermieter vom nachfolgenden Mieter verlangen
  (`nachmieterBetrag`).
* **Eigenmittelersatzdarlehen** (`aufteilen`, § 17 Abs 5 Satz 2, § 18 Abs 4): Der Rückzahlungsanspruch gilt in Höhe der Aushaftung
  des Darlehens als an das Land abgetreten.

## Rechtsprechung

Abgefragt (RIS): Norm `Wohnbauförderungs- und WohnhaussanierungsG Wr 1989 §69` beim VwGH 2 Rechtssätze, bei der Justiz keine.
VwGH 93/12/0297 vom 19. 10. 1994 (ECLI:AT:VWGH:1994:1993120297.X02, Rechtssatz): „Der im § 69 Wr Wohnbauförderungs- und
WohnhaussanierungsG 1989 normierte Beitrag ist seinem Wesen nach eine Einmalzahlung.“ Er betrifft die Fassung nach LGBl. Nr.
39/1994 und die Wiener Dienstordnung 1966 (Entschädigung bei Wohnungswechsel), nicht die Rückzahlung; er geht im Modell in keinen
Satz ein und steht hier als Quelle. Zur Rückzahlung nach Abs 2 und zur Abtretung nach § 17 Abs 5 hat die Abfrage keinen
Rechtssatz ergeben: Suchworte `Finanzierungsbeitrag WWFSG` bei der Justiz und beim VwGH 0 Treffer, bei den Landesverwaltungsgerichten ein
Treffer (VGW-241/070/14242/2015/VOR vom 26. 8. 2016; nach den Normen zur Wohnbeihilfe, nicht zu § 69), Suchwort
`Eigenmittelersatzdarlehen` siehe `WWFSG/Eigenmittelersatz.lean`.

## Befunde

* **Mit jedem Jahr ein Hundertstel weniger, nie mehr als der Beitrag** (`rueckzahlung_le`, `rueckzahlung_fallend`): Die
  Rückzahlung ist nie größer als der Finanzierungsbeitrag und sinkt mit jedem vollen Jahr; nach 100 Jahren ist sie null
  (`rueckzahlung_hundert_jahre`).
* **Abzug abgerundet, Rückzahlung nie weniger als berechnet** (`rueckzahlung_untergrenze`): Das Modell rundet den Abzug auf den
  Cent ab (Lesart); die Rückzahlung ist daher nie kleiner als der genaue Betrag (Beitrag mal 100 minus Jahre, durch 100).
* **Tageweise oder volle Jahre** (`volleJahre_beispiele`): Das Modell zählt ganze Jahre ab Beginn; am Tag vor dem Jahrestag ist das
  Jahr noch nicht voll, am Jahrestag voll (Lesart, siehe unten).
* **Das Land bekommt zuerst** (`aufteilen_summe`, `aufteilen_mieter`): Von der Rückzahlung geht die Aushaftung des
  Eigenmittelersatzdarlehens ans Land, der Rest an die Mieterin oder den Mieter; übersteigt die Aushaftung die Rückzahlung, bleibt
  der Rest des Darlehens offen (`aufteilen_rest`).
* **Gemeinnützige Bauvereinigung: kein Anspruch nach Abs 2** (`anspruch_wgg`): Gilt das Wohnungsgemeinnützigkeitsgesetz, kennt
  Abs 2 bis 4 keinen Anspruch; das Ergebnis ist „nicht nach Abs 2“, nicht „null Euro“.

**Lesarten und Annahmen:** (1) *Lesart:* „vermindert um 1 vH pro Jahr“ bedeutet 1 vH des geleisteten Finanzierungsbeitrags je
volles Jahr, linear (nicht vom jeweils verbleibenden Betrag); das Gesetz nennt weder die Bezugsgröße noch die Behandlung
angefangener Jahre noch eine Rundung. (2) *Lesart:* Ein Jahr zählt, wenn es voll ist: ab dem Jahrestag des Beginns (Klemmregel
bei 29. Februar wie `Datum.plusJahre`). (3) *Lesart:* Das Ende der Verminderung ist der Tag der Auflösung des Vertrages; das
Gesetz sagt „bei Auflösung“, nicht, ob der Tag der Auflösung oder der der Räumung zählt. (4) *Anwendung:* Der Rückzahlungsanspruch
nach Abs 2 ist einer der „Rückforderungsansprüche wegen der eingebrachten Eigenmitteln“ des § 17 Abs 5 Satz 2. (5) *Lesart:* Die
Erklärung des § 18 Abs 4 und die Abtretung nach § 17 Abs 5 Satz 2 haben dieselbe Wirkung: Zuerst wird die Aushaftung abgedeckt.
(6) Die Fristen laufen wie in `WWFSG.Eigenmittelersatz` (Tag nach Benennung, 56 Tage).

## Nicht modelliert

* Der Finanzierungsbeitrag für Wohnungen nach § 15 und nach dem II. Hauptstück (§ 69 Abs 1 Satz 2 und 3: Betrag nach § 63 Abs 1,
  indexiert nach Abs 3 und 4), Abs 4 (Bauvorhaben mit Zusicherung nach dem Wohnbauförderungsgesetz 1968 und 1984).
* Der Anspruch des Vermieters gegen den nachfolgenden Mieter im Einzelnen (Abs 3 zweiter Halbsatz): Das Modul bildet nur die Höhe ab.
* Zahlungsverzug und Verzugszinsen, Zinsen auf die Rückzahlung, Rückzahlung bei Mietrechtsfortsetzung im Todesfall und
  Abtretung des Mietrechts (§ 18 Abs 3 Satz 2), Abwohnungsfaktor bei nachfolgenden Mietern (§ 18 Abs 2).
* Wann ein Beitrag „geleistet“ ist, sowie Ablöse und Investitionsersatz nach MRG.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.WWFSG.Finanzierungsbeitrag

open AustrianLawLean.Grundlagen (Datum)

/-! ## Höchstbetrag (Abs 1) -/

/-- § 69 Abs 1 Satz 1 WWFSG: Ist ein Finanzierungsbeitrag (Cent) zulässig? Höchstens die auf den Mietgegenstand entfallenden
    Eigenmittel (Baukostenbeitrag) zuzüglich der anteiligen Grundkosten (Lesart: Finanzierungsbeitrag = Baukostenbeitrag
    plus Grundkosten). -/
def beitragZulaessig (beitrag eigenmittel grundkosten : Nat) : Bool := decide (beitrag ≤ eigenmittel + grundkosten)

/-- **Satz (Grenze, beidseitig):** Bei 20 000 Euro Eigenmitteln und 3 000 Euro Grundkosten sind 23 000 Euro zulässig, ein Cent
    mehr nicht. -/
theorem beitrag_grenze :
    beitragZulaessig 2300000 2000000 300000 = true ∧ beitragZulaessig 2300001 2000000 300000 = false := by decide

/-! ## Rückzahlung (Abs 2 und 5) -/

/-- § 69 Abs 2 WWFSG: Beginn der Verminderung: der Tag der baubehördlichen Benützungsbewilligung, bei früherem Beziehen
    der Baulichkeit der Tag des Bezuges (`bezug`). -/
def abrechnungsbeginn (benuetzungsbewilligung : Datum) (bezug : Option Datum) : Datum :=
  match bezug with
  | some b => if Datum.lt b benuetzungsbewilligung then b else benuetzungsbewilligung
  | none => benuetzungsbewilligung

/-- § 69 Abs 2 WWFSG: Zahl der vollen Jahre vom Beginn bis zum Tag der Auflösung (Lesarten (2) und (3)); 0, wenn der Tag der
    Auflösung vor dem Beginn liegt. -/
def volleJahre (beginn aufloesung : Datum) : Nat :=
  if Datum.le beginn aufloesung then
    (if Datum.le (Datum.plusJahre beginn (aufloesung.jahr - beginn.jahr)) aufloesung then aufloesung.jahr - beginn.jahr
     else aufloesung.jahr - beginn.jahr - 1)
  else 0

/-- § 69 Abs 2 WWFSG: Rückzahlung in Cent: Finanzierungsbeitrag, vermindert um 1 vH je volles Jahr (Lesart (1): linear vom
    geleisteten Betrag; der Abzug ist auf einen Cent abgerundet). Nach 100 Jahren ist der Beitrag aufgebraucht. -/
def rueckzahlung (beitrag jahre : Nat) : Nat := beitrag - beitrag * min jahre 100 / 100

/-- Anspruch des ausscheidenden Mieters nach § 69 Abs 2 und 5 WWFSG. -/
inductive Anspruch where
  /-- Abs 5: Das Wohnungsgemeinnützigkeitsgesetz ist anzuwenden, Abs 2 bis 4 gelten nicht (kein Anspruch nach Abs 2; das
      sagt nichts über Ansprüche nach anderen Vorschriften). -/
  | keinNachAbs2
  /-- Anspruch auf Rückzahlung in Höhe von so vielen Cent. -/
  | betrag (cent : Nat)
  deriving DecidableEq, Repr

/-- § 69 Abs 2 und 5 WWFSG: Anspruch auf Rückzahlung bei Auflösung des Vertrages; `wgg` heißt, dass auf den Förderungswerber das
    Wohnungsgemeinnützigkeitsgesetz anzuwenden ist. -/
def anspruch (wgg : Bool) (beitrag jahre : Nat) : Anspruch :=
  if wgg then .keinNachAbs2 else .betrag (rueckzahlung beitrag jahre)

/-- **Satz (nie mehr als geleistet):** Die Rückzahlung übersteigt den Finanzierungsbeitrag nie. -/
theorem rueckzahlung_le (b j : Nat) : rueckzahlung b j ≤ b := Nat.sub_le _ _

/-- **Satz (je länger, desto weniger):** Mit jedem weiteren Jahr steigt die Rückzahlung nicht über die des früheren; sie wird nie
    größer. -/
theorem rueckzahlung_fallend (b j j' : Nat) (h : j ≤ j') : rueckzahlung b j' ≤ rueckzahlung b j := by
  unfold rueckzahlung
  have h1 : min j 100 ≤ min j' 100 := by omega
  have h2 : b * min j 100 / 100 ≤ b * min j' 100 / 100 :=
    Nat.div_le_div_right (Nat.mul_le_mul_left _ h1)
  have h3 : b * min j' 100 / 100 ≤ b := by
    calc b * min j' 100 / 100 ≤ b * 100 / 100 := Nat.div_le_div_right (Nat.mul_le_mul_left _ (by omega))
      _ = b := Nat.mul_div_cancel _ (by omega)
  omega

/-- **Satz (Untergrenze):** Die Rückzahlung (in Cent) mal 100 ist mindestens Beitrag mal (100 minus Jahre): Der abgerundete Abzug
    ergibt nie weniger als den genauen Betrag. Für Jahre bis 100. -/
theorem rueckzahlung_untergrenze (b j : Nat) (h : j ≤ 100) : b * (100 - j) ≤ rueckzahlung b j * 100 := by
  unfold rueckzahlung
  have hm : min j 100 = j := by omega
  rw [hm]
  have h1 : b * j / 100 * 100 ≤ b * j := Nat.div_mul_le_self _ _
  have h2 : b * j ≤ b * 100 := Nat.mul_le_mul_left _ h
  have h3 : b * (100 - j) = b * 100 - b * j := Nat.mul_sub _ _ _
  have h4 : b * j / 100 ≤ b := by
    calc b * j / 100 ≤ b * 100 / 100 := Nat.div_le_div_right h2
      _ = b := Nat.mul_div_cancel _ (by omega)
  have h5 : (b - b * j / 100) * 100 = b * 100 - b * j / 100 * 100 := Nat.sub_mul _ _ _
  omega

/-- **Satz (nach hundert Jahren nichts mehr):** Nach 100 Jahren und mehr bleibt von der Rückzahlung nichts. -/
theorem rueckzahlung_hundert_jahre (b j : Nat) (h : 100 ≤ j) : rueckzahlung b j = 0 := by
  unfold rueckzahlung
  have hm : min j 100 = 100 := by omega
  rw [hm, Nat.mul_div_cancel _ (by omega)]
  omega

/-- **Satz (Beispiele):** 20 000 Euro Finanzierungsbeitrag: nach 12 Jahren 17 600 Euro, nach 0 Jahren der volle Betrag, nach 99
    Jahren 200 Euro, nach 100 Jahren nichts; mit 33,33 Euro (3 333 Cent) nach 7 Jahren 3 100 Cent, weil der Abzug 233,31 auf 233 Cent abgerundet wird. -/
theorem rueckzahlung_beispiele :
    rueckzahlung 2000000 12 = 1760000 ∧ rueckzahlung 2000000 0 = 2000000 ∧ rueckzahlung 2000000 99 = 20000 ∧
    rueckzahlung 2000000 100 = 0 ∧
    rueckzahlung 3333 7 = 3100 := by decide

/-- **Satz (Wohnungsgemeinnützigkeit):** Bei einem Förderungswerber nach dem Wohnungsgemeinnützigkeitsgesetz gibt es nach Abs 2
    keinen Anspruch (und nicht „0 Euro“); sonst den Rückzahlungsbetrag. -/
theorem anspruch_wgg (b j : Nat) : anspruch true b j = .keinNachAbs2 ∧ anspruch false b j = .betrag (rueckzahlung b j) :=
  ⟨rfl, rfl⟩

/-- **Satz (Ausgänge von `anspruch`):** Beide Ausgänge werden erreicht und sind verschieden. -/
theorem anspruch_ausgaenge : anspruch true 2000000 12 ≠ anspruch false 2000000 12 := by decide

/-- **Satz (volle Jahre, beidseitig):** Beginn am 10. Mai 2014: Am 9. Mai 2026 sind es erst 11 volle Jahre, am 10. Mai 2026 zwölf;
    liegt der Auflösungstag vor dem Beginn, null. Beginn am 29. Februar 2020: Der Jahrestag 2021 ist der 28. Februar. -/
theorem volleJahre_beispiele :
    volleJahre ⟨2014, 5, 10⟩ ⟨2026, 5, 9⟩ = 11 ∧ volleJahre ⟨2014, 5, 10⟩ ⟨2026, 5, 10⟩ = 12 ∧
    volleJahre ⟨2014, 5, 10⟩ ⟨2014, 5, 9⟩ = 0 ∧ volleJahre ⟨2020, 2, 29⟩ ⟨2021, 2, 27⟩ = 0 ∧
    volleJahre ⟨2020, 2, 29⟩ ⟨2021, 2, 28⟩ = 1 := by decide

/-- **Satz (früherer Bezug):** Bezieht die Mieterin die Wohnung vor der Benützungsbewilligung, läuft die Verminderung ab dem
    Bezug; ein späterer Bezug ändert den Beginn nicht. -/
theorem abrechnungsbeginn_beispiele :
    abrechnungsbeginn ⟨2014, 5, 10⟩ (some ⟨2014, 4, 1⟩) = ⟨2014, 4, 1⟩ ∧
    abrechnungsbeginn ⟨2014, 5, 10⟩ (some ⟨2014, 6, 1⟩) = ⟨2014, 5, 10⟩ ∧
    abrechnungsbeginn ⟨2014, 5, 10⟩ none = ⟨2014, 5, 10⟩ := by decide

/-! ## Auszahlung (Abs 3) -/

/-- § 69 Abs 3 WWFSG: Letzter Tag der Auszahlungsfrist: 8 Wochen (56 Tage) nach der Räumung des Mietgegenstandes (Lesart (6)). -/
def auszahlungsfrist (raeumung : Datum) : Datum := Datum.plusTage raeumung 56

/-- Ausgewiesen: Die Auszahlungsfrist des § 69 Abs 3 ist dieselbe wie die Rückzahlungsfrist des § 18 Abs 3 Satz 1. -/
theorem auszahlungsfrist_gleich (d : Datum) : auszahlungsfrist d = Eigenmittelersatz.rueckzahlungsfrist d := rfl

/-- **Satz (Auszahlungsfrist, Beispiel):** Räumung am 30. Juni 2026: spätestens am 25. August 2026. -/
theorem auszahlungsfrist_beispiel : auszahlungsfrist ⟨2026, 6, 30⟩ = ⟨2026, 8, 25⟩ := by decide +kernel

/-- § 69 Abs 3 WWFSG: Der Betrag, den der Vermieter „in gleicher Höhe“ vom nachfolgenden Mieter begehren kann: derselbe wie die
    Rückzahlung. -/
def nachmieterBetrag (beitrag jahre : Nat) : Nat := rueckzahlung beitrag jahre

/-- Ausgewiesen: Der Betrag, den der Vermieter vom nachfolgenden Mieter begehren kann, ist gleich dem an den ausscheidenden Mieter
    auszuzahlenden. -/
theorem nachmieter_gleich (b j : Nat) : nachmieterBetrag b j = rueckzahlung b j := rfl

/-! ## Das Eigenmittelersatzdarlehen (§ 17 Abs 5 Satz 2, § 18 Abs 4) -/

/-- Aufteilung der Rückzahlung: Teil an das Land (Abtretung), Teil an den ausscheidenden Mieter, und was vom Darlehen
    nach der Abdeckung noch aushaftet. -/
structure Aufteilung where
  /-- Teil der Rückzahlung, der als abgetreten dem Land Wien zusteht (Cent). -/
  anLand : Nat
  /-- Teil der Rückzahlung, der der Mieterin oder dem Mieter bleibt (Cent). -/
  anMieter : Nat
  /-- Was vom Eigenmittelersatzdarlehen nach Abdeckung noch aushaftet (Cent). -/
  rest : Nat
  deriving DecidableEq, Repr

/-- § 17 Abs 5 Satz 2 und § 18 Abs 4 WWFSG: Die Rückzahlung `rz` (Cent) wird zuerst für die Aushaftung des
    Eigenmittelersatzdarlehens verwendet (Lesarten (4) und (5)). -/
def aufteilen (rz aushaftend : Nat) : Aufteilung :=
  { anLand := min rz aushaftend, anMieter := rz - min rz aushaftend, rest := aushaftend - min rz aushaftend }

/-- **Satz (nichts geht verloren):** Land und Mieter erhalten zusammen genau die Rückzahlung. -/
theorem aufteilen_summe (rz a : Nat) : (aufteilen rz a).anLand + (aufteilen rz a).anMieter = rz := by
  unfold aufteilen; simp only; omega

/-- **Satz (Mieter bekommt den Überschuss):** Reicht die Rückzahlung für die Aushaftung, bekommt die Mieterin oder der Mieter
    die Rückzahlung minus Aushaftung, und es bleibt nichts offen. -/
theorem aufteilen_mieter (rz a : Nat) (h : a ≤ rz) :
    (aufteilen rz a).anMieter = rz - a ∧ (aufteilen rz a).rest = 0 := by
  unfold aufteilen; simp only; omega

/-- **Satz (Rest bleibt offen):** Übersteigt die Aushaftung die Rückzahlung, bekommt das Land die ganze Rückzahlung, die Mieterin
    oder der Mieter nichts, und die Aushaftung bleibt um die Rückzahlung gekürzt. -/
theorem aufteilen_rest (rz a : Nat) (h : rz ≤ a) :
    (aufteilen rz a).anLand = rz ∧ (aufteilen rz a).anMieter = 0 ∧ (aufteilen rz a).rest = a - rz := by
  unfold aufteilen; simp only; omega

/-- **Satz (Beispiele, beidseitig):** Rückzahlung 17 600 Euro, Aushaftung 4 000 Euro: 4 000 Euro ans Land, 13 600 Euro an die
    Mieterin oder den Mieter; bei einer Aushaftung von 20 000 Euro 17 600 Euro ans Land, nichts an die Mieterin oder den Mieter
    und 2 400 Euro Rest; ohne Darlehen alles an die Mieterin oder den Mieter. -/
theorem aufteilen_beispiele :
    aufteilen 1760000 400000 = ⟨400000, 1360000, 0⟩ ∧ aufteilen 1760000 2000000 = ⟨1760000, 0, 240000⟩ ∧
    aufteilen 1760000 0 = ⟨0, 1760000, 0⟩ := by decide

end AustrianLawLean.WWFSG.Finanzierungsbeitrag
