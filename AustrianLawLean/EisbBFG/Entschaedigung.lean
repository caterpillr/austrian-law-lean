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

Unionsrecht (Vergleich, kein Teil der Rechnung): Verordnung (EU) 2021/782 (CELEX 32021R0782), **am Wortlaut aus
CELLAR geprüft, 10. Dezember 2026** (Abruf wie im Kopf von `EisbBFG.Geltung`). Die Bagatellgrenze dieses Moduls ist
die nationale aus § 9 Abs 3 Satz 2 EisbBFG („unter vier Euro pro Person“, dort für die Erstattung des Fahrpreises,
über § 5 Satz 3 sinngemäß auch für Zeitfahrkarten von ein bis fünf Monaten), **nicht** die der VO. Die VO regelt sie
in Art 19 Abs 8 Satz 2 und 3: „Die Eisenbahnunternehmen dürfen Mindestbeträge festlegen, unterhalb deren keine
Entschädigungszahlungen vorgenommen werden. Dieser Mindestbetrag darf höchstens 4 EUR pro Fahrkarte betragen.“ Das
ist eine Möglichkeit des Unternehmens („dürfen“), eine Obergrenze für dessen Mindestbetrag (nicht eine feste
Schwelle) und bezogen auf die Fahrkarte; „Fahrkarte“ bestimmt Art 3 Nr 7 als „einen in beliebiger Form vorliegenden,
gültigen Nachweis über den Abschluss eines Beförderungsvertrags“, eine „Zeitfahrkarte“ Art 3 Nr 19 als „eine für
eine unbegrenzte Anzahl von Fahrten gültige Fahrkarte“. Von einer Summe aller Ansprüche einer Fahrt, einem
Anspruchsgegner, einer Einreichung oder einem Zeitkartenmonat sagt der Wortlaut nichts. Art 19 Abs 8 gilt im
Vorort- und Regionalverkehr nach § 2 Abs 2 Satz 1 EisbBFG nicht (dort gilt die nationale Grenze), im Fernverkehr
unmittelbar. Für Zeitfahrkarten sagt Art 19 Abs 2 nur: „Wenn diesen Fahrgästen während der
Gültigkeitsdauer ihrer Zeitfahrkarte wiederholt Verspätungen oder Zugausfälle widerfahren, haben sie Anspruch auf
eine angemessene Entschädigung gemäß den Entschädigungsbedingungen des Eisenbahnunternehmens.“ (Näheres in
Annahme 6.)

## Rechtsprechung

Abgefragt am 10. Dezember 2026 (`ris.py judikatur`): Zu `EisbBFG` gibt es beim VwGH, bei der Justiz und beim
VfGH keinen Treffer, also keine Entscheidung eines Höchstgerichts. Beim BVwG (kein Höchstgericht, bindet nicht)
liegen zum Pünktlichkeitsgrad nach § 4 EisbBFG zwei Entscheidungstexte vor: W271 2144103-1 (11. 3. 2020,
Beschluss; die Beschwerde gegen einen Bescheid der Schienen-Control Kommission, die vom Unternehmen einen
höheren Pünktlichkeitsgrad nach § 4 Abs 1 EisbBFG verlangt hatte, wird zurückgewiesen) und W158 2234338-1
(16. 12. 2022, Beschluss; das Verfahren über die Beschwerde gegen einen Bescheid, der einen Pünktlichkeitsgrad
von 90,01 % für unwirksam erklärt hatte, wird eingestellt). Beide sagen über die Rechnung dieses Moduls nichts;
sie zeigen, dass die Schienen-Control Kommission bekanntgegebene Pünktlichkeitsgrade überprüft (§ 4 Abs 1 Z 2:
„nicht unangemessen und unzumutbar“). Das Modell setzt den Gesetzeswortlaut um.

## Befunde

* **Stückweise 50-Cent-Rundung (§ 4 Abs 1 Z 5 Satz 3, `runde50Cent_grenzen`):** Beträge mit Rest
  1 bis 25 Cent über dem letzten 50-Cent-Schritt werden abgerundet, Rest 26 bis 49 Cent aufgerundet:
  25 Cent wird zu 0, 26 Cent zu 50, 75 Cent zu 50 und 76 Cent zu 100 Cent; alle Ergebnisse sind
  stets durch 50 teilbar (`runde50Cent_durch_50_teilbar`) und monoton (`runde50Cent_monoton`).
* **Jahreskarte und 6-Monats-Karte unaufgefordert, 1–5 Monate nur auf Antrag
  (`zeitkarte_schwellen_grenze`):** Zeitfahrkarten von 1 bis 5 Monaten fallen unter § 5: keine
  unaufgeforderte Auszahlung, die Entschädigung wird nach Ende der Geltungsdauer geltend gemacht, und das
  Unternehmen kann Beträge unter 4 Euro von der Auszahlung ausschließen (§ 9 Abs 3 Satz 2 „gilt sinngemäß“;
  `0` im Ergebnis heißt „Auszahlung ausgeschlossen“, der Anspruch bleibt dem Grunde nach). Ab 6 Monaten
  greift § 4 Abs 5 samt unaufgeforderter Auszahlung.
* **Mindestens 95 % Pünktlichkeitsgrad gilt nur im Vorort- und Regionalverkehr (`puenktlichkeit_grenze`):**
  Der vom Unternehmen im Vorhinein bekanntzugebende Grad darf dort nicht unter 95 % liegen (§ 4 Abs 1 Z 3
  Satz 4); für andere Züge nennt das Gesetz keine Zahl, das Modell liefert dort `none`.
* **Jahresfrist (`jahresfrist_erloeschen_grenze`), Lesart:** Die Ansprüche erlöschen, wenn sie nicht binnen
  eines Jahres geltend gemacht werden; die Frist beginnt mit dem Tag nach dem Geltungsende. Das Modell zählt
  diesen Tag als ersten Tag und lässt die Frist am Tag gleicher Zahl wie das Geltungsende ein Jahr später
  enden (§ 902 Abs 2 ABGB, Annahme 7).
* **4-Euro-Schwelle und 50-%-Stornogebühr entfallen bei Verschulden der Bahn
  (`unternehmen_schuldet_auch_unter_400_cent`, `reservierung_storno_frist_grenze`):** Muss die Bahn
  die Nichtausnutzung vertreten (§ 9 Abs 4), wird auch ein Betrag unter 400 Cent voll und ohne
  Reservierungsgebühr (sonst bis 50 % bei Storno weniger als 10 Tage vor Geltungstag) erstattet.
* **Mindestens 90 % Nachlass auf erhöhten Fahrpreis (`erhoehter_fahrpreis_nachlass_beispiel`):** Wer
  nachträglich einen im Kontrollzeitpunkt gültigen persönlichen Fahrausweis nachweist, schuldet
  höchstens noch 10 % des erhöhten Fahrpreises (auf Cent abgerundet).

**Annahmen:** (1) Alle Geldbeträge in ganzen Cent (`Nat`), Monatsanteil einer Jahreskarte als
ganzzahlig abgerundeter Centbetrag (`preisCent / laufzeitMonate`). (2) Die Beförderungsbedingungen
legen konkrete Erstattungsquoten fest (hier als Parameter übergeben, sofern § 9 Abs 1 einschlägig).
(3) **Mindestbetrag:** § 4 Abs 1 Z 5 verlangt „mindestens 10 %“ und lässt das Unternehmen die Höhe im
Vorhinein bekanntgeben; das Modell rechnet den gesetzlichen Mindestbetrag, nie einen höheren. Die Rundung auf
50 Cent kann den Betrag unter 10 % drücken; das ordnet Z 5 selbst an („jedenfalls“).
(4) **Doppeltes Abrunden:** Erst der Monatsanteil, dann die 10 % werden auf ganze Cent abgerundet; bei
Bruchteilen eines Cent kann das Modell abrunden, wo eine genaue Rechnung bei „alle anderen Beträge aufgerundet
werden“ aufrunden würde. Das Gesetz sagt zu Bruchteilen nichts (Lesart).
(5) **Verfehlte Monate:** `verfehlteMonate` ist eine Eingabe; ob der Pünktlichkeitsgrad in einem Monat erreicht
wurde (Z 4, monatlich), ist nicht modelliert. Der 95-%-Satz betrifft den vom Unternehmen bekanntzugebenden
Grad, nicht das tatsächlich erreichte. Bei Zeitkarten bis fünf Monate (§ 5) zählt nur die Summe der verfehlten
Monate in der Geltungsdauer.
(6) **Unter vier Euro:** § 9 Abs 3 Satz 2 sagt „können … ausgeschlossen werden“; ob und für welche Summe das
Unternehmen die Grenze anwendet, ist Parameter (`bagatellGrenzeAngewandt`, `minBetragAusgeschlossen`); „unter
vier Euro pro Person“ wird auf die Gesamtsumme der Entschädigung bezogen, nicht auf den einzelnen Monat (Lesart).
Der Wortlaut des § 9 Abs 3 trägt „pro Person“, das Modell rechnet je Zeitfahrkarte (`Zeitkarte`); das fällt
auseinander, wenn eine Person mehrere Zeitfahrkarten hat (nicht modelliert). Der Wortlaut des Art 19 Abs 8 VO („pro
Fahrkarte“, siehe Kopf) stützt die Rechnung je Zeitfahrkarte und nicht je Monat, entscheidet die Frage für § 9 Abs 3
aber nicht, weil die VO dort nicht gilt; ob die Grenze bei mehreren Verspätungen derselben Fahrkarte (Art 19 Abs 2)
auf die Summe oder je Verspätung zu beziehen ist, sagt der Wortlaut nicht.
(7) **Jahresfrist (Lesart):** § 4 Abs 4 und § 9 Abs 7 sagen, die Frist „beginnt mit dem auf den Ablauf der
Geltungsdauer … folgenden Tag“, rechnen das Ende aber nicht selbst aus. Das Modell lässt sie am Tag gleicher
Zahl wie das Geltungsende ein Jahr später enden (31. 12. 2026 → 31. 12. 2027, Fristbeginn 1. 1. 2027 zählt mit,
§ 902 Abs 2 ABGB); nach der Gegenlesart (der Folgetag ist Ereignistag) endete sie einen Tag später, am
1. 1. 2028. Rechtsprechung dazu: keine gefunden.
(8) **Definitionssätze:** `puenktlichkeit_grenze`, `reservierung_storno_frist_grenze`,
`unternehmen_schuldet_auch_unter_400_cent` und `erhoehter_fahrpreis_nachlass_beispiel` entfalten nur die
jeweilige Definition und prüfen die Schwellen an beiden Seiten; Gehalt hat die Zuordnung zum Wortlaut.

## Nicht modelliert

* Aufteilung von Netz-Jahreskarten auf mehrere Eisenbahnunternehmen und Dienstqualitätsnormen nach
  § 4 Abs 2 und 3 EisbBFG sowie die konkrete Zumutbarkeit bei Zugüberfüllung (§ 8 Abs 2).
* Abweichungen in gerichtlichen Mahn- und Inkassoverfahren (§ 15 Abs 1 und 4) und die Einspruchsfrist von
  einem Monat (§ 15 Abs 2).
* § 8 Abs 1 EisbBFG (Verlängerung der Geltungsdauer, Höherwertigkeit, Rückbeförderung) ist nur zitiert, nicht
  modelliert; ebenso die Zahlungsfrist von 30 Tagen (§ 9 Abs 5), der Wahlweg Gutschein oder Geld (§ 4 Abs 1 Z 3
  Satz 2) und die Erstattung nach § 9 Abs 1 selbst (die Höhe kommt als Parameter).
* Die Frist des § 4 Abs 1 Z 4 (Pünktlichkeit je Monat) und ob der Grad im Monat erreicht wurde.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.EisbBFG.Entschaedigung

open AustrianLawLean.AVG.Fristen
open AustrianLawLean.EisbBFG.Geltung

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
  /-- Geltungsdauer auf Haupt- oder vernetzten Nebenbahnen außerhalb des Stadtverkehrs (§ 3); der Aufrufer
      prüft das mit `Geltung.zeitfahrkartenGelten`, der Standard `true` unterstellt es. -/
  anwendbarNachParagraph3 : Bool := true
  deriving DecidableEq, Repr

/-- §§ 4 Abs 1 Z 5, Abs 5 und § 5 EisbBFG: Gesetzlicher Mindestbetrag der Entschädigung je verfehltem Monat
    (10 % des auf den Monat entfallenden Bahnanteils, auf 50 Cent gerundet; Annahmen 3 und 4). -/
def monatsEntschaedigungCent (z : Zeitkarte) : Nat :=
  if z.laufzeitMonate = 0 || !z.anwendbarNachParagraph3 then 0
  else
    let monatspreis := z.bahnanteilCent / z.laufzeitMonate
    let zehnProzent := monatspreis / 10
    runde50Cent zehnProzent

/-- §§ 4, 5 EisbBFG: Mindestbetrag der Gesamtentschädigung (das Unternehmen kann im Vorhinein höhere Beträge
    bekanntgeben) und Art der Auszahlung: `true` = unaufgeforderte Auszahlung (ab sechs Monaten); `false` =
    auf Antrag nach Ende der Geltungsdauer (ein bis fünf Monate), dann mit dem Ausschluss unter 400 Cent
    (§ 5 Satz 3 iVm § 9 Abs 3 Satz 2, die nationale Grenze, nicht Art 19 Abs 8 VO), wenn das Unternehmen ihn
    anwendet; `0` heißt dann „Auszahlung ausgeschlossen“, nicht „kein Anspruch“. Die 400 Cent werden mit der
    Gesamtsumme über alle verfehlten Monate der Zeitfahrkarte verglichen, nicht je Monat (Annahme 6). -/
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

/-- § 4 Abs 1 Z 3 Satz 4 EisbBFG: Darf der vom Unternehmen im Vorhinein bekanntzugebende Pünktlichkeitsgrad
    so niedrig sein? Für Züge im Vorort- und Regionalverkehr muss er mindestens 95 % betragen. Für andere
    Züge nennt Z 3 keine Zahl, dort gilt nur Z 2 („nicht unangemessen und unzumutbar“): `none` (nicht durch
    eine Zahl geregelt), nicht „zulässig“. -/
def puenktlichkeitZulaessig (va : Verkehrsart) (gradProzent : Nat) : Option Bool :=
  match va with
  | .vorortverkehr | .regionalverkehr => some (decide (95 ≤ gradProzent))
  | .stadtverkehr | .fernverkehr => none

/-- § 4 Abs 1 Z 3 Satz 4 (Definitionssatz, ausgewiesen): Beidseitige Grenzabsicherung im Regionalverkehr:
    94 % unzulässig, 95 % zulässig; außerhalb des Vorort- und Regionalverkehrs `none`. -/
theorem puenktlichkeit_grenze :
    puenktlichkeitZulaessig .regionalverkehr 94 = some false ∧
    puenktlichkeitZulaessig .regionalverkehr 95 = some true ∧
    puenktlichkeitZulaessig .vorortverkehr 95 = some true ∧
    puenktlichkeitZulaessig .fernverkehr 80 = none := by
  decide

/-- §§ 4 Abs 4, 9 Abs 7 EisbBFG: Erlöschen nach Ablauf eines Jahres. **Lesart (Annahme 7):** Das Gesetz sagt,
    die Frist „beginnt mit dem auf den Ablauf der Geltungsdauer … folgenden Tag“, rechnet ihr Ende aber nicht
    selbst aus. Das Modell zählt den Folgetag als ersten Tag der Frist; sie endet am Tag gleicher Zahl wie das
    Geltungsende ein Jahr später (`plusJahre geltungEnde 1`, nach § 902 Abs 2 ABGB; fehlt der Tag im
    Zielmonat, am letzten Tag des Monats). Nach der Gegenlesart (der Folgetag ist der Ereignistag) endete sie
    einen Tag später; Rechtsprechung dazu: keine gefunden. -/
def anspruchFristgerecht (geltungEnde : Datum) (eingereichtTag : Tag) : Bool :=
  decide (eingereichtTag ≤ (plusJahre geltungEnde 1).toTag)

/-- §§ 4 Abs 4, 9 Abs 7 EisbBFG, Lesart: Beidseitige Grenze der Jahresfrist bei Geltungsende 31. 12. 2026
    (Fristbeginn 1. 1. 2027, Fristende 31. 12. 2027; am 1. 1. 2028 erloschen). -/
theorem jahresfrist_erloeschen_grenze :
    anspruchFristgerecht ⟨2026, 12, 31⟩ (tagNr 2027 12 31) = true ∧
    anspruchFristgerecht ⟨2026, 12, 31⟩ (tagNr 2028 1 1) = false := by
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

/-- § 7 EisbBFG (Definitionssatz, ausgewiesen: bloße Verneinung): Versäumt der Fahrgast selbst die Abfahrt,
    gibt es keinen Entschädigungsanspruch (`false`), vorbehaltlich einer Erstattung nach den
    Beförderungsbedingungen; `true` heißt nur, dass § 7 dem Anspruch nicht entgegensteht, nicht, dass er
    besteht. -/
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

/-- Nicht-Leerheit: § 7 (beide Ausgänge), der Ausschluss der Stornogebühr bei Bahnverschulden und die
    Auszahlung unaufgefordert bei einer Zwölfmonatskarte. Gutschein oder Geld, die Zahlungsfrist (§ 9 Abs 5) und
    § 8 sind nicht modelliert. -/
example :
    entschaedigungNachAbfahrtsversaeumnis true = false ∧
    entschaedigungNachAbfahrtsversaeumnis false = true ∧
    maxReservierungsGebuehrProzent 5 true = 0 ∧
    zeitkartenEntschaedigung ⟨12, 120000, 2, true⟩ false = (true, 2000) := by
  decide

end AustrianLawLean.EisbBFG.Entschaedigung
