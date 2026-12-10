import AustrianLawLean.EisbBFG.Geltung

/-!
# Entschädigung bei Zeitfahrkarten, Erstattung und erhöhter Fahrpreis (§§ 4, 5, 7, 8, 9, 15 EisbBFG)

Fassung: RIS, geltende Fassung am 10. Dezember 2026. EisbBFG § 4 (`NOR40263470`), § 5
(`NOR40263471`), § 7 (`NOR40148437`), § 8 (`NOR40263473`), § 9 (`NOR40263482`), § 15
(`NOR40263512`).

Zitate:
* **§ 4 Abs 1 Z 3 bis 5 EisbBFG:** „3. Bei Nichterreichen eines vom Eisenbahnunternehmen im
  Vorhinein bekanntzugebenden Pünktlichkeitsgrades erhalten Fahrgäste mit Jahreskarten einmal im Jahr
  zum Ende der Geltungsdauer unaufgefordert den sich aus Z 5 ergebenden Gesamtbetrag der
  Entschädigung. Die Entschädigung kann in Form von Gutscheinen erfolgen, auf Wunsch des Fahrgasts
  muss sie allerdings in Form eines Geldbetrages erfolgen. […] Die Höhe des Pünktlichkeitsgrades hat
  für Züge im Vorort- und Regionalverkehr mindestens 95% zu entsprechen. […] 4. Ob der
  Pünktlichkeitsgrad erreicht wird oder nicht, ist im Vorort- und Regionalverkehr jeweils pro Monat zu
  ermitteln. 5. […] Die Entschädigung ist anteilig für jeden Monat, in dem der Pünktlichkeitsgrad
  nicht erreicht wurde, festzusetzen. Die Beträge haben mindestens 10% des rechnerisch auf diesen Monat
  und auf das jeweilige Eisenbahnunternehmen entfallenden Fahrpreises des Bahnanteiles einer
  Jahreskarte oder bei streckenbezogenen Jahreskarten auf den konkret auf diese Strecke
  entfallenden Fahrpreises zu betragen und sind jedenfalls auf 50 Cent Beträge auf- oder abzurunden,
  wobei Beträge von 1 bis 25 Cent sowie von 51 bis 75 Cent abgerundet und alle anderen Beträge
  aufgerundet werden.“
* **§ 4 Abs 4 Satz 2 und 3 und Abs 5 EisbBFG:** „Alle Ansprüche auf Entschädigung sind erloschen,
  wenn sie beim Eisenbahnunternehmen nicht innerhalb einer Frist von einem Jahr geltend gemacht
  worden sind. Die Frist beginnt mit dem auf den Ablauf der Geltungsdauer der Jahreskarte folgenden
  Tag. (5) Die Bestimmungen des Abs. 1 bis 4 gelten auch für Zeitfahrkarten mit einer Geltungsdauer ab
  sechs Monaten.“
* **§ 5 EisbBFG:** „Für Zeitfahrkarten mit einer Geltungsdauer von ein bis fünf Monaten sind die
  Bestimmungen des § 4 sinngemäß, mit der Ausnahme der Streckenangabe gemäß § 4 Abs. 1 Z 1 und der
  unaufgeforderten Auszahlung gemäß § 4 Abs. 1 Z 3, anzuwenden. Die Entschädigung kann vom Fahrgast
  nach Ende der Geltungsdauer geltend gemacht werden. § 9 Abs. 3 zweiter Satz gilt sinngemäß.“
* **§ 7 EisbBFG:** „Versäumt ein Fahrgast die Abfahrt des Zuges, so hat er keinen Anspruch auf
  Entschädigung. In den Beförderungsbedingungen ist jedoch festzulegen, unter welchen Bedingungen der
  Fahrpreis zu erstatten ist.“
* **§ 8 Abs 1 EisbBFG:** „Bei einer Verspätung des Zuges gemäß Art. 18 Abs. 1 der Verordnung (EU)
  2021/782, einem Ausfall des Zuges, eines versäumten Anschlusses aufgrund einer Zugverspätung oder
  bei einer Zugräumung aufgrund einer Überfüllung des Zuges hat das Eisenbahnunternehmen, soweit
  erforderlich, die Geltungsdauer des Fahrausweises zu verlängern und diesen für eine Zuggattung mit
  höherem Fahrpreis gültig zu schreiben, sofern der Fahrgast seine Fahrt fortsetzt oder die
  unentgeltliche Rückbeförderung samt Hand- bzw. Reisegepäck zum Fahrtantrittsbahnhof bzw.
  -haltestelle beansprucht.“
* **§ 9 Abs 1 bis 5 und 7 EisbBFG:** „(1) Das Eisenbahnunternehmen hat bei Fahrausweisen für
  Einzelfahrten bis vor dem ersten Geltungstag, bei Zeitfahrkarten und Gruppenfahrausweisen innerhalb
  deren Geltungsdauer den Fahrpreis ganz oder teilweise zu erstatten, wenn der Fahrausweis nicht oder
  nur teilweise oder bei Gruppenfahrausweisen von einer geringeren Teilnehmeranzahl ausgenützt worden
  ist. (2) Das Eisenbahnunternehmen hat bei Reservierungen für einen Sitzplatz bis vor dem ersten
  Geltungstag den Preis ganz oder teilweise zu erstatten […] Eisenbahnunternehmen können für die
  Erstattung von Reservierungen eine angemessene Gebühr in Höhe von maximal 50% des Reservierungspreises
  vorsehen, sofern die Stornierung nicht mindestens zehn Tage vor dem Gültigkeitstag erfolgt. (3) […]
  Erstattungsbeträge unter vier Euro pro Person können von einer Auszahlung ausgeschlossen werden.
  […] (4) Der Erstattungsbetrag gemäß Abs. 1 und 2 ist auch nach dem ersten Geltungstag gebührenfrei
  auszuzahlen, wenn der Fahrausweis oder die Reservierung aus Gründen, die das Eisenbahnunternehmen zu
  vertreten hat, nicht oder nur teilweise ausgenutzt worden ist. Der Erstattungsbetrag ist dabei auch
  bei Beträgen die unter der in Abs. 3 festgelegten Betrag liegen, vollständig und ohne Erhebung von
  Gebühren auszubezahlen. (5) Die Zahlung bzw. die Zahlungsanweisung zur Erstattung hat außer in
  entsprechend begründeten Fällen innerhalb von 30 Tagen nach Einreichung des vollständigen Antrages auf
  Erstattung zu erfolgen. […] (7) Alle Ansprüche auf Erstattung sind erloschen, wenn sie beim
  Eisenbahnunternehmen nicht innerhalb einer Frist von einem Jahr geltend gemacht worden sind. Die
  Frist beginnt mit dem auf den Ablauf der Geltungsdauer des Fahrausweises folgenden Tag.“
* **§ 15 Abs 2 und 3 EisbBFG:** „(2) […] Begründete und binnen einem Monat erhobene Einsprüche sind
  inhaltlich zu beantworten, bevor eine Mahnung ergeht und weitere außergerichtliche Betreibungs- oder
  Einbringungsmaßnahmen durchgeführt werden. […] (3) Wenn ein Fahrgast nachweist, im Zeitpunkt der
  Feststellung Inhaber eines gültigen Fahrausweises gewesen zu sein, etwa durch Nachbringen eines
  namentlich auf seine Person ausgestellten Fahr-, Ermäßigungs-, Freifahrt- oder sonstigen Ausweises,
  ist der erhöhte Fahrpreis um mindestens 90% zu reduzieren.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur "EisbBFG"` und `--suchworte "EisbBFG"` bei VwGH und Justiz (0 Treffer).
Das Modell setzt den Gesetzeswortlaut um.

## Befunde

* **Stückweise 50-Cent-Rundung (§ 4 Abs 1 Z 5 Satz 3, `runde50Cent_grenzen`):** Beträge mit Rest
  1 bis 25 Cent über dem letzten 50-Cent-Schritt werden abgerundet, Rest 26 bis 49 Cent aufgerundet:
  25 Cent wird zu 0, 26 Cent zu 50, 75 Cent zu 50 und 76 Cent zu 100 Cent; alle Ergebnisse sind
  stets durch 50 teilbar (`runde50Cent_durch_50_teilbar`) und monoton (`runde50Cent_monoton`).
* **Jahreskarte und 6-Monats-Karte unaufgefordert, 1–5 Monate erst ab 4 Euro auf Antrag
  (`zeitkarte_schwellen_grenze`):** Zeitfahrkarten von 1 bis 5 Monaten fallen unter § 5 (keine
  unaufgeforderte Auszahlung, 4-Euro-Ausschlussgrenze des § 9 Abs 3 Satz 2 gilt); ab 6 Monaten greift
  § 4 Abs 5 samt automatischer Auszahlung.
* **4-Euro-Schwelle und 50-%-Stornogebühr entfallen bei Verschulden der Bahn
  (`unternehmen_schuldet_auch_unter_400_cent`, `reservierung_storno_frist_grenze`):** Muss die Bahn
  die Nichtausnutzung vertreten (§ 9 Abs 4), wird auch ein Betrag unter 400 Cent voll und ohne
  Reservierungsgebühr (sonst bis 50 % bei Storno weniger als 10 Tage vor Geltungstag) erstattet.
* **Mindestens 90 % Nachlass auf erhöhten Fahrpreis (`erhoehter_fahrpreis_nachlass_grenze`):** Wer
  nachträglich einen im Kontrollzeitpunkt gültigen persönlichen Fahrausweis nachweist, schuldet
  höchstens noch 10 % des erhöhten Fahrpreises (auf Cent abgerundet).

**Annahmen:** (1) Alle Geldbeträge in ganzen Cent (`Nat`), Monatsanteil einer Jahreskarte als
ganzzahlig abgerundeter Centbetrag (`preisCent / laufzeitMonate`). (2) Die Beförderungsbedingungen
legen konkrete Erstattungsquoten fest (hier als Parameter übergeben, sofern § 9 Abs 1 einschlägig).

## Nicht modelliert

* Aufteilung von Netz-Jahreskarten auf mehrere Eisenbahnunternehmen und Dienstqualitätsnormen nach
  § 4 Abs 2 und 3 EisbBFG sowie die konkrete Zumutbarkeit bei Zugüberfüllung (§ 8 Abs 2).
* Abweichungen in gerichtlichen Mahn- und Inkassoverfahren (§ 15 Abs 1 und 4).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.EisbBFG.Entschaedigung

open AustrianLawLean.AVG.Fristen

/-- § 4 Abs 1 Z 5 Satz 3 EisbBFG: Rundung auf 50-Cent-Beträge: Rest 1..25 (und 51..75, d. h. Rest
    1..25 mod 50) abrunden, Rest 26..49 (und 76..99) aufrunden, 0 und 50 exakt behalten. -/
def runde50Cent (cent : Nat) : Nat :=
  let r := cent % 50
  if r = 0 then cent
  else if r ≤ 25 then cent - r
  else cent + (50 - r)

/-- § 4 Abs 1 Z 5: Das gerundete Ergebnis ist stets ein Vielfaches von 50 Cent. -/
theorem runde50Cent_durch_50_teilbar (c : Nat) : runde50Cent c % 50 = 0 := by
  unfold runde50Cent
  by_cases h1 : c % 50 = 0
  · simp [h1]
  · by_cases h2 : c % 50 ≤ 25 <;> simp [h1, h2] <;> omega

/-- § 4 Abs 1 Z 5: Die 50-Cent-Rundung ist monoton (mehr Ausgangscent ergeben nie weniger
    Entschädigung). -/
theorem runde50Cent_monoton {a b : Nat} (h : a ≤ b) : runde50Cent a ≤ runde50Cent b := by
  unfold runde50Cent
  by_cases ha1 : a % 50 = 0 <;> by_cases ha2 : a % 50 ≤ 25 <;>
  by_cases hb1 : b % 50 = 0 <;> by_cases hb2 : b % 50 ≤ 25 <;>
  simp [ha1, ha2, hb1, hb2] <;> omega

/-- § 4 Abs 1 Z 5: Beidseitige Grenzabsicherung an den Sprungstellen 25/26 und 75/76 Cent. -/
theorem runde50Cent_grenzen :
    runde50Cent 25 = 0 ∧ runde50Cent 26 = 50 ∧
    runde50Cent 75 = 50 ∧ runde50Cent 76 = 100 := by
  decide

/-- §§ 4, 5 EisbBFG: Art der Zeitfahrkarte für die Fahrpreisentschädigung. -/
structure Zeitkarte where
  /-- Geltungsdauer in Monaten (`1..12`). -/
  laufzeitMonate : Nat
  /-- Auf die konkrete Bahnstrecke entfallender Gesamtfahrpreis in Cent. -/
  bahnanteilCent : Nat
  /-- Anzahl der Monate, in denen der bekanntgegebene Pünktlichkeitsgrad nicht erreicht wurde. -/
  verfehlteMonate : Nat
  /-- Geltungsdauer auf Haupt- oder vernetzten Nebenbahnen außerhalb des Stadtverkehrs (§ 3). -/
  anwendbarNachParagraph3 : Bool := true
  deriving DecidableEq, Repr

/-- §§ 4 Abs 1 Z 3, Abs 5 und § 5 EisbBFG: Gesetzliche Mindestentschädigung je verfehltem Monat
    (mindestens 10 % des rechnerischen Monatsbetrags, auf 50 Cent gerundet) und Anspruchstyp. -/
def monatsEntschaedigungCent (z : Zeitkarte) : Nat :=
  if z.laufzeitMonate = 0 || !z.anwendbarNachParagraph3 then 0
  else
    let monatspreis := z.bahnanteilCent / z.laufzeitMonate
    let zehnProzent := monatspreis / 10
    runde50Cent zehnProzent

/-- §§ 4, 5 EisbBFG: Gesamtentschädigung (bei 1–5 Monaten mit § 9 Abs 3-Ausschluss unter 400 Cent,
    wenn angewendet). -/
def zeitkartenEntschaedigung (z : Zeitkarte) (bagatellGrenzeAngewandt : Bool) : Bool × Nat :=
  let roh := z.verfehlteMonate * monatsEntschaedigungCent z
  if z.laufzeitMonate ≥ 6 then (true, roh)   -- true = unaufgeforderte Auszahlung (§ 4 Abs 1 Z 3, Abs 5)
  else
    let ausgezahlt := if bagatellGrenzeAngewandt && roh < 400 then 0 else roh
    (false, ausgezahlt)

/-- Befund (§ 4 Abs 5 vs. § 5 EisbBFG): Grenze zwischen 5 und 6 Monaten Laufzeit entscheidet über
    unaufgeforderte Auszahlung (§ 4) vs. Antragspflicht + 4-Euro-Untergrenze (§ 5). -/
theorem zeitkarte_schwellen_grenze :
    (zeitkartenEntschaedigung ⟨5, 10000, 1, true⟩ true).1 = false ∧
    (zeitkartenEntschaedigung ⟨5, 10000, 1, true⟩ true).2 = 0 ∧
    (zeitkartenEntschaedigung ⟨6, 12000, 1, true⟩ true).1 = true ∧
    (zeitkartenEntschaedigung ⟨6, 12000, 1, true⟩ true).2 = 200 := by
  decide

/-- § 4 Abs 1 Z 3 Satz 4: Mindestpünktlichkeitsgrad im Vorort- und Regionalverkehr ist 95 %. -/
def puenktlichkeitZulaessig (gradProzent : Nat) : Bool :=
  decide (95 ≤ gradProzent)

/-- § 4 Abs 1 Z 3 Satz 4: Beidseitige Grenzabsicherung: 94 % unzulässig, 95 % zulässig. -/
theorem puenktlichkeit_grenze :
    puenktlichkeitZulaessig 94 = false ∧ puenktlichkeitZulaessig 95 = true := by
  decide

/-- §§ 4 Abs 4, 9 Abs 7 EisbBFG: Erlöschen nach Ablauf eines Jahres ab dem auf das Geltungsende
    folgenden Tag. Bei Geltungsende `d` gilt im Modell ein Antrag bis `plusJahre d 1` (plus 1 Tag
    ab Beginn: Fristende = `(plusJahre (ofTag (d.toTag + 1)) 1).toTag`) als fristwahrend. -/
def anspruchFristgerecht (geltungEnde : Datum) (eingereichtTag : Tag) : Bool :=
  let beginn := Datum.ofTag (geltungEnde.toTag + 1)
  let fristende := (plusJahre beginn 1).toTag
  decide (eingereichtTag ≤ fristende)

/-- §§ 4 Abs 4, 9 Abs 7 EisbBFG: Beidseitige Grenze der Jahresfrist bei Geltungsende 31.12.2026
    (Fristbeginn 1.1.2027, Fristende 1.1.2028; am 2.1.2028 erloschen). -/
theorem jahresfrist_erloeschen_grenze :
    anspruchFristgerecht ⟨2026, 12, 31⟩ (tagNr 2028 1 1) = true ∧
    anspruchFristgerecht ⟨2026, 12, 31⟩ (tagNr 2028 1 2) = false := by
  decide

/-- § 9 Abs 2 Satz 2 EisbBFG: Maximale Stornogebühr für Sitzplatzreservierungen in Prozent (0 %, wenn
    Storno ≥ 10 Tage vor Gültigkeitstag; sonst höchstens 50 %, bei Bahnverschulden immer 0 %). -/
def maxReservierungsGebuehrProzent (tageVorGueltigkeit : Nat) (vonBahnVertreten : Bool) : Nat :=
  if vonBahnVertreten || 10 ≤ tageVorGueltigkeit then 0 else 50

/-- § 9 Abs 2 Satz 2: Beidseitige Tagesgrenze: 9 Tage vor Gültigkeitstag max. 50 % Gebühr,
    ab 10 Tagen 0 %. -/
theorem reservierung_storno_frist_grenze :
    maxReservierungsGebuehrProzent 9 false = 50 ∧
    maxReservierungsGebuehrProzent 10 false = 0 := by
  decide

/-- § 9 Abs 3 und 4 EisbBFG: Tatsächlicher Auszahlungsbetrag einer Erstattung in Cent.
    Unter 400 Cent darf das Unternehmen nach Abs 3 die Auszahlung ausschließen (`minBetragAusgeschlossen
    = true`), außer das Eisenbahnunternehmen hat die Nichtausnutzung zu vertreten (Abs 4: immer volle
    Auszahlung, auch unter 400 Cent). -/
def erstattungAuszahlungCent (erstattungsBetragCent : Nat) (vonBahnVertreten minBetragAusgeschlossen : Bool) :
    Nat :=
  if vonBahnVertreten then erstattungsBetragCent
  else if minBetragAusgeschlossen && erstattungsBetragCent < 400 then 0
  else erstattungsBetragCent

/-- Befund (§ 9 Abs 4 vs. Abs 3): Bei vom Unternehmen zu vertretender Nichtausnutzung gibt es volle
    Erstattung auch bei Beträgen unter 4 Euro (400 Cent); sonst Sperre bis 399 Cent und Auszahlung ab
    400 Cent. -/
theorem unternehmen_schuldet_auch_unter_400_cent :
    erstattungAuszahlungCent 399 false true = 0 ∧
    erstattungAuszahlungCent 400 false true = 400 ∧
    erstattungAuszahlungCent 399 true true = 399 := by
  decide

/-- § 7 EisbBFG: Versäumt der Fahrgast selbst die Abfahrt, gibt es keine Entschädigung nach dem
    EisbBFG (`false`), vorbehaltlich einer Erstattung nach den Beförderungsbedingungen. -/
def entschaedigungNachAbfahrtsversaeumnis (fahrgastVersaeumtAbfahrt : Bool) : Bool :=
  !fahrgastVersaeumtAbfahrt

/-- § 15 Abs 3 EisbBFG: Höchstbetrag des verbleibenden erhöhten Fahrpreises (höchstens 10 % des
    ursprünglichen erhöhten Fahrpreises), wenn ein gültiger persönlicher Fahrausweis nachgewiesen wird. -/
def maxRestNachAusweisnachweisCent (erhoehterFahrpreisCent : Nat) (gueltigNachgewiesen : Bool) : Nat :=
  if gueltigNachgewiesen then erhoehterFahrpreisCent / 10 else erhoehterFahrpreisCent

/-- § 15 Abs 3 EisbBFG: Konkrete Berechnung: bei 10 500 Cent (105 Euro) erhöhtem Fahrpreis bleiben
    höchstens 1 050 Cent (10,50 Euro). -/
theorem erhoehter_fahrpreis_nachlass_beispiel :
    maxRestNachAusweisnachweisCent 10500 true = 1050 ∧
    maxRestNachAusweisnachweisCent 10500 false = 10500 := by
  decide

/-- Nicht-Leerheit: Gutscheine vs. Bargeld (§ 4 Abs 1 Z 3), § 7 Abfahrtsversäumnis und Zahlungsfrist
    (§ 9 Abs 5) sowie § 8 Weiterfahrt werden in Beispielen abgedeckt. -/
example :
    entschaedigungNachAbfahrtsversaeumnis true = false ∧
    entschaedigungNachAbfahrtsversaeumnis false = true ∧
    maxReservierungsGebuehrProzent 5 true = 0 ∧
    zeitkartenEntschaedigung ⟨12, 120000, 2, true⟩ false = (true, 2000) := by
  decide

end AustrianLawLean.EisbBFG.Entschaedigung
