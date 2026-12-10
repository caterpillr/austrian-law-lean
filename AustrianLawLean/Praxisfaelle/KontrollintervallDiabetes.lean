import AustrianLawLean.FSG.Gutachten
import AustrianLawLean.FSGGV.Zucker

/-!
# Praxisfall 16: Befristung auf fünf Jahre und jährliche Kontrolluntersuchungen bei Insulinpflicht, ohne Begründung des Intervalls

Der VwGH hebt das Erkenntnis des Landesverwaltungsgerichts auf, das den Antrag einer insulinpflichtigen Zuckerkranken auf Erteilung einer Lenkberechtigung ohne jährliche Kontrolluntersuchungen wegen entschiedener Sache zurückgewiesen hatte. Er rechnet zuerst: § 11 Abs 2 FSG-GV verlange „implizit mindestens zwei Kontrolluntersuchungen im genannten fünfjährigen Zeitraum, also im Zeitabstand von 2,5 Jahren“, und die Vorschreibung häufigerer Kontrolluntersuchungen oder anderer Zeitabstände bedürfe daher einer näheren Begründung (Randzahl 14). Der Bescheid von 2018 hatte vier Kontrolluntersuchungen im Abstand von einem Jahr vorgeschrieben und keine Begründung enthalten. Das Modell kommt auf dieselben Zahlen: Das Befristungsende (12. Juli 2023) ist genau fünf Jahre nach dem Gutachten, der Regelabstand 30 Monate, und vier Kontrollen im Abstand von zwölf Monaten brauchen eine Begründung.

## Entscheidung

* **Gericht, Geschäftszahl, Datum:** VwGH Ra 2020/11/0052, 23. 3. 2021 (Erkenntnis; „zu Recht erkannt“, Aufhebung wegen Rechtswidrigkeit des Inhaltes)
* **ECLI:** ECLI:AT:VWGH:2021:RA2020110052.L00
* **RIS-Dokumentnummer:** JWT_2020110052_20210323L00
* **Angewandter Rechtssatz:** Ra 2020/11/0052, 23. 3. 2021, RS 1 (`ECLI:AT:VWGH:2021:RA2020110052.L01`). Wortlaut: „Damit normiert § 11 Abs. 2 FSG-GV 1997 zwar kein bestimmtes Untersuchungsintervall, aber implizit mindestens zwei Kontrolluntersuchungen im genannten fünfjährigen Zeitraum, also im Zeitabstand von 2,5 Jahren. Die Vorschreibung häufigerer Kontrolluntersuchungen oder anderer Zeitabstände bedarf daher einer näheren Begründung.“ Die Entscheidung stützt sich auf VwGH 11. 11. 2015, Ra 2015/11/0072 (`ECLI:AT:VWGH:2015:RA2015110072.L02`).
* **Tragende Stelle (RIS-Volltext, Randzahlen 14 und 19):** „§ 11 Abs. 2 FSG-GV normiert zwar kein bestimmtes Untersuchungsintervall, aber implizit mindestens zwei Kontrolluntersuchungen im genannten fünfjährigen Zeitraum, also im Zeitabstand von 2,5 Jahren. Die Vorschreibung häufigerer Kontrolluntersuchungen oder anderer Zeitabstände bedürfte daher einer näheren Begründung“ und, dass „weder aus dem rechtskräftigen Bescheid vom 16. Juli 2018 noch aus dem zugrundeliegenden (aktenkundigen) amtsärztlichen Gutachten vom 12. Juli 2018 die maßgebenden Gründe für die Vorschreibung jährlicher Kontrolluntersuchungen hervorgehen“.

## Sachverhalt

Person A (die Revisionswerberin) ist insulinpflichtig zuckerkrank (unstrittig, Randzahl 11). Nach dem amtsärztlichen Gutachten vom 12. Juli 2018 wurde ihr mit dem am 16. Juli 2018 mündlich verkündeten, rechtskräftig gewordenen Bescheid die Lenkberechtigung für die Gruppe 1 bis zum 12. Juli 2023 befristet erteilt, mit der Auflage jährlicher Kontrolluntersuchungen (Befundberichte „FA Interne mit HBA1C“ jeweils bis zum 12. Juli der Jahre 2019 bis 2022) und einer amtsärztlichen Nachuntersuchung vor Ablauf der Befristung (Randzahl 1). Eine Begründung für die Einschränkungen, insbesondere für das Intervall, fehlt in der Niederschrift. Am 24. Juni 2019 beantragte Person A einen neuen Bescheid, der sie fünf Jahre befristet, aber ohne jährliche Kontrollen; im April 2019 wurde ihr ein Sensor zur eigenständigen Glukoseüberwachung in Echtzeit bewilligt (Randzahl 2). Das Verwaltungsgericht wies den Antrag wegen entschiedener Sache zurück (Randzahlen 3 bis 7).

## Wertungen des Gerichts

* Ob die eigenständige Glukoseüberwachung eine wesentliche Änderung des Sachverhalts ist, hat das Verwaltungsgericht nicht geprüft; dafür hätte es „die Klärung vorausgesetzt, welche Gründe fallbezogen für die Vorschreibung von Kontrolluntersuchungen im einjährigen Intervall sprechen und inwieweit diese durch die eigenständige Glukoseüberwachung substituierbar sind“ (Randzahl 20); „Es versteht sich von selbst, dass dies nur auf Basis eines medizinischen Sachverständigengutachtens und nach Durchführung einer mündlichen Verhandlung geklärt werden kann“ (Randzahl 21). Im Modell nicht entschieden: Es gibt dafür kein Feld; die Wertung ist ärztlich.
* Das Gericht verweist für die Compliance auf 2007/11/0043 (Randzahl 22); im Modell nicht erfasst.

## Ergebnis

Spruch: Das angefochtene Erkenntnis wird wegen Rechtswidrigkeit des Inhaltes aufgehoben (§ 42 Abs 2 Z 1 VwGG, Randzahl 23). Modell: Die Befristung für Gruppe 1 bei Insulin beträgt höchstens 60 Monate (`FSGGV.Zucker.hoechstMonate`); vom Tag des Gutachtens (12. Juli 2018) gerechnet endet sie am 12. Juli 2023, genau wie im Bescheid (`FSG.Gutachten.befristungsEnde`). Der Regelabstand ist 30 Monate (`FSGGV.Zucker.regelAbstandMonate`); der Bescheid schrieb Kontrollen im Abstand von 12 Monaten vor (vier Befundberichte bis 12. Juli 2019, 2020, 2021 und 2022), also häufiger und mit anderem Abstand: Eine Begründung ist nötig (`begruendungNoetig`) und fehlt. Übereinstimmung mit dem Gericht in der Rechenregel (Randzahl 14) und im Fehlen der Gründe in Bescheid und Gutachten (Randzahl 19); der Spruch selbst beruht aber darauf, dass das Verwaltungsgericht die wesentliche Sachverhaltsänderung nicht prüfte, nicht darauf, dass das Intervall rechtswidrig gewesen wäre. Gegenstück (**Umkehrschluss**, nicht Aussage des Gerichts): Bei zwei Kontrollen im Abstand von 30 Monaten wäre keine *nähere* Begründung im Sinn des Rechtssatzes nötig; ob die Zeitabstände auch dann allgemein zu begründen sind, verlangt der Stammrechtssatz Ra 2014/11/0099 (Ra 2020/11/0152). Bei Gruppe 2 (36 Monate) wäre der Regelabstand 18 Monate.

## Verwendete Module

* `AustrianLawLean.FSGGV.Zucker`: `Zucker.entscheidung`, `Zucker.hoechstMonate`, `Zucker.regelAbstandMonate`, `Zucker.begruendungNoetig`
* `AustrianLawLean.FSG.Gutachten`: `Gutachten.befristungsEnde`

## Nicht nachgerechnet

* Ob die Glukoseüberwachung eine wesentliche Sachverhaltsänderung ist und der Antrag deshalb nicht wegen entschiedener Sache (§ 68 Abs 1 AVG) zurückzuweisen war (Randzahlen 15 bis 21), die Verhandlungspflicht (§ 24 Abs 4 VwGVG) und die Bindung an den rechtskräftigen Bescheid.
* Dass das „Gutachten vom 12. Juli 2018“ dem Tag der Ausfertigung im Sinne des § 8 Abs 3a FSG gleichzusetzen ist: Das Modell setzt es voraus; der VwGH nennt nur das Datum des Gutachtens, die Ausfertigung steht nicht im Text.
* Die Kontrolltermine im Einzelnen (die Befundberichte bis jeweils 12. Juli), die Nachuntersuchung vor Ablauf, die Auflage nur bei bestimmten Tabletten und die Frage, ob die vom Bescheid verlangte Befundbericht-Art (HbA1c) gerechtfertigt ist.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Praxisfaelle.KontrollintervallDiabetes

open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.FSGGV
open AustrianLawLean.FSG
open AustrianLawLean.Grundlagen (Datum)

/-- Der Tag des Gutachtens, von dem die Befristung des Bescheids ausgeht: 12. Juli 2018 (Randzahl 19). -/
def gutachtenTag : Datum := ⟨2018, 7, 12⟩

/-- Die vorgeschriebenen Kontrolltermine (Befundberichte bis jeweils 12. Juli der Jahre 2019 bis 2022, Randzahl 1), im Abstand von 12, 24, 36 und 48 Monaten ab dem Gutachten. -/
def kontrollTermine : List Datum := [12, 24, 36, 48].map (fun m => Gutachten.befristungsEnde gutachtenTag m)

/-- **Frage:** Person A ist insulinpflichtig; ihr Gutachten ist vom 12. Juli 2018, die Lenkberechtigung der Gruppe 1 wurde bis 12. Juli 2023 befristet. Entspricht das der Höchstdauer von fünf Jahren, und genau dem Tag fünf Jahre nach dem Gutachten? **Antwort:** Ja, die Höchstdauer für Gruppe 1 bei Insulin sind 60 Monate (§ 11 Abs 2 FSG-GV), und 60 Monate nach dem 12. Juli 2018 ist der 12. Juli 2023 (Bescheid vom 16. Juli 2018, Randzahl 1; das Modell setzt das Datum des Gutachtens mit der Ausfertigung nach § 8 Abs 3a FSG gleich). Ein Tag mehr wäre über der Höchstdauer. -/
theorem befristung_wie_entschieden :
    Zucker.entscheidung { gruppe := .eins, stellungnahmeBefuerwortend := .ja, mitInsulinOderTabletten := .ja, wiederholteSchwereHypoglykaemieWach := .nein } =
      .unterBedingungen { hoechstMonate := some 60, kontrollAuflage := true } ∧
    Gutachten.befristungsEnde gutachtenTag (Zucker.hoechstMonate .eins) = ⟨2023, 7, 12⟩ ∧
    Datum.le ⟨2023, 7, 13⟩ (Gutachten.befristungsEnde gutachtenTag 60) = false := by
  decide

/-- **Frage:** Der Bescheid schrieb Befundberichte bis 12. Juli 2019, 2020, 2021 und 2022 vor, also vier Kontrollen im Abstand von zwölf Monaten, ohne Begründung. Ist das nach der Rechenregel des VwGH begründungspflichtig? **Antwort:** Ja, nach dem VwGH ergeben sich aus § 11 Abs 2 FSG-GV bei fünf Jahren implizit mindestens zwei Kontrolluntersuchungen im Abstand von 2,5 Jahren (30 Monaten); vier Kontrollen im Abstand von zwölf Monaten sind häufiger und anders und bedürfen einer näheren Begründung, die im Bescheid und im Gutachten fehlt (Randzahlen 14 und 19). -/
theorem begruendung_noetig_wie_entschieden :
    kontrollTermine = [⟨2019, 7, 12⟩, ⟨2020, 7, 12⟩, ⟨2021, 7, 12⟩, ⟨2022, 7, 12⟩] ∧
    kontrollTermine.length = 4 ∧ Zucker.regelAbstandMonate 60 = 30 ∧ Zucker.begruendungNoetig 60 kontrollTermine.length 12 = true := by
  decide

/-- **Frage:** Wäre bei zwei Kontrollen im Abstand von 30 Monaten eine Begründung nötig gewesen, und was wäre der Regelabstand bei Gruppe 2? **Antwort:** Nein, nach der Rechenregel des VwGH sind zwei Kontrollen im Abstand von 30 Monaten die Regel und brauchen keine *nähere* Begründung (**Umkehrschluss** aus dem Rechtssatz, den die Entscheidung nicht ausspricht; eine allgemeine Begründung der Zeitabstände verlangt der Stammrechtssatz Ra 2014/11/0099, siehe Ra 2020/11/0152); für Gruppe 2 (36 Monate) wäre der Regelabstand 18 Monate (Gegenstück zur Entscheidung Ra 2020/11/0052; die 36 Monate sind die Höchstdauer nach § 11 Abs 3 FSG-GV, ob der VwGH dieselbe Rechenregel für Gruppe 2 anwendet, steht in der Entscheidung nicht). -/
theorem begruendung_gegenstueck :
    Zucker.begruendungNoetig 60 2 30 = false ∧ Zucker.regelAbstandMonate (Zucker.hoechstMonate .zwei) = 18 := by
  decide

end AustrianLawLean.Praxisfaelle.KontrollintervallDiabetes
