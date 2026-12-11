import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.StVWien.Minderheitenrechte
import AustrianLawLean.VoGrG.Topographie

/-!
# Praxisfall 33: Zweisprachige Ortsbezeichnung Eberndorf (VfGH V124/10 ua)

Der VfGH hebt am 25. Februar 2011 die Topographieverordnung-Kärnten (BGBl. II Nr. 245/2006) und Ortsbezeichnungen in Verordnungen der Bezirkshauptmannschaften Villach und Völkermarkt (darunter „Eberndorf“) als gesetzwidrig auf, weil die Ortschaften nach Art 7 Z 3 zweiter Satz des Staatsvertrags von Wien
zweisprachig zu bezeichnen sind: Sie sind, „über einen längeren Zeitraum betrachtet“, „Verwaltungsbezirke mit gemischter Bevölkerung“. Der Fall rechnet nach, was das Modell (`StVWien/Minderheitenrechte.lean`, `VoGrG/Topographie.lean`) mit den Wertungen des Gerichts ergibt, und die Zahlen der Entscheidung (Prozentsätze der Volkszählungen,
Frist der Aufhebung). **Das gilt für die Rechtslage vor der Novelle BGBl. I Nr. 46/2011** (Verfassungsbestimmungen in § 12 Abs 1 bis 3 und Anlage 1 VoGrG ab 27. 7. 2011); es ist keine Aussage über die heutige Rechtslage der Ortstafeln, und die Zahlen sind die der Volkszählungen 1961 bis 2001.

## Entscheidung

* **Gericht, Geschäftszahl, Datum:** VfGH V124/10 ua, 25. 2. 2011 (ein Freitag)
* **ECLI:** ECLI:AT:VFGH:2011:V124.2010
* **RIS-Dokumentnummer:** JFT_09889775_10V00124_00 (Rechtssatz: JFR_09889775_10V00124_01)
* **Angewandter Rechtssatz (RIS):** „Die genannten Ortschaften weisen - über einen längeren Zeitraum betrachtet - einen Minderheitenprozentsatz von jedenfalls mehr als 10% auf; sie sind daher als Verwaltungsbezirke mit gemischter Bevölkerung iSd Art7 Z3 zweiter Satz StV Wien zu qualifizieren.“
* **Tragende Stellen (Volltext):** Zu Eberndorf, wiedergegeben aus dem Prüfungsbeschluss: „Die Ortschaft Eberndorf wies bei der Volkszählung 2001 einen Anteil von 11,1% österreichischer Staatsbürger mit slowenischer Umgangssprache auf; bei den vorhergehenden Volkszählungen hat dieser Anteil bzw. der Anteil slowenisch Sprechender an der Wohnbevölkerung insgesamt, soweit dem Verfassungsgerichtshof ortschaftsweise Auswertungen vorliegen, 6,1% (1961), 9,3% (1971), 10,5% (1981) und 14,4% (1991) betragen.“
  Zu Gösselsdorf, ebenso: „Die Ortschaft Gösselsdorf wies bei der Volkszählung 2001 einen Anteil von 14,4% österreichischer Staatsbürger mit slowenischer Umgangssprache auf; […] 16,8% (1961), 15,2% (1971), 11,8% (1981) und 12,1% (1991)“.
* **Spruch:** „Die Verordnung der Bundesregierung über die Bestimmung von Gebietsteilen, in denen topographische Bezeichnungen und Aufschriften sowohl in deutscher als auch in slowenischer Sprache anzubringen sind (Topographieverordnung-Kärnten), BGBl. II Nr. 245/2006, wird als gesetzwidrig aufgehoben. Die Aufhebung tritt mit Ablauf des 30. September 2011 in Kraft.“

## Sachverhalt

Nach der Entscheidung (Abschnitt III, Eberndorf): Die Ortschaft Eberndorf liegt im politischen Bezirk Völkermarkt und weist bei den Volkszählungen die oben genannten Anteile der Personen mit slowenischer Umgangssprache auf. Die Ortsbezeichnung „Eberndorf“ in § 1 Abschnitt B) der Verordnung der Bezirkshauptmannschaft Völkermarkt vom 1. Oktober 2004 wird aufgehoben (Spruch II.1.1). Das Gericht hat die Verordnungen in Prüfung gezogen
(Anlassfälle laut Rechtssatz: Verwaltungsstrafen wegen Geschwindigkeitsüberschreitungen im Ortsgebiet; die Beteiligten werden hier nicht genannt). Die Aufhebung der Topographieverordnung-Kärnten setzt es mit Ablauf des 30. September 2011 in Kraft, damit der Verordnungsgeber Ersatzregelungen erlassen kann (Leitsatz: „Setzung einer Frist […]“).

## Wertungen des Gerichts

* **Bezugsgröße (V124/10):** Für Art 7 Z 3 zweiter Satz ist „Verwaltungsbezirk“ die Ortschaft (`Bezugsgroesse.ortschaft`); die Kombination mit der gemeindebezogenen Auslegung des ersten Satzes ist nicht zulässig.
* **Datenbasis:** Volkszählungen genügen als „vergröberte statistische Erfassung“ („Statistische Erhebungen im Rahmen der Volkszählungen geeignet zur Feststellung "gemischter Bevölkerung"").
* **Mehr als 10 Prozent über einen längeren Zeitraum (Wertung des VfGH):** Eberndorf und Gösselsdorf erfüllen das; die Wertung „längerer Zeitraum“ ist `ja`. Das Gericht stellt fest, die Ortschaften wiesen „jedenfalls mehr als 10%“ auf (Tatsachenfeststellung, kein Schwellensatz); G213/01 (VfSlg 16404/2001) nennt „mehr als 10%“ über einen längeren Zeitraum als hinreichend („ist noch“ erfasst). Dass es nicht notwendig ist, ist ein Schluss des Modells.

## Ergebnis

Spruch: Die Topographieverordnung-Kärnten wird aufgehoben, die Aufhebung tritt mit Ablauf des 30. 9. 2011 in Kraft. Das Modell kommt mit der Wertung des Gerichts für Art 7 Z 3 Satz 2 zum selben Ergebnis für die Ortschaft: `StVWien.Minderheitenrechte.TopographieErgebnis.zweisprachigZuVerfassen` (`ergebnis_nach_v124`). Das heißt **nur**: Mit der Wertung des VfGH für diese Ortschaften und den Verhältnissen der Volkszählungen bis 2001.
Ohne die Wertung („nein“ oder „offen“) ändert sich das Ergebnis zu `offen`, nie zu „keine zweisprachige Aufschrift“ (`gegenprobe`): die Marke von 10 % ist als hinreichend gelesen (G213/01), dass sie nicht notwendig ist, ist ein Schluss des Modells, kein Rechtssatz. Die Prozentsätze 1961 und 1971 liegen für Eberndorf **unter** 10 Prozent (6,1 und 9,3), 1981, 1991 und 2001 darüber (10,5, 14,4, 11,1): Das Gericht verlangt also nicht, dass **jede** Volkszählung über 10 Prozent liegt (`eberndorf_zahlen`);
das Modell rechnet keinen Mindestzeitraum aus und nimmt die Wertung vom Gericht.

## Verwendete Module

* `AustrianLawLean.StVWien.Minderheitenrechte`: `pruefeTopographie`, `mehrAlsZehnProzent`, `amtssprachBezug`, `topographieBezug`
* `AustrianLawLean.VoGrG.Topographie`: `gemeindeMussZweisprachig`
* `AustrianLawLean.Grundlagen.Datum`: `toTag`, `wochentag`, `lt`

## Nicht nachgerechnet

* Die anderen aufgehobenen Ortsbezeichnungen (Sittersdorf, Hart, Frög, Lauchenholz, Gablern, St. Primus-Nageltschach, Bad Eisenkappel, Loibach, Edling, Mökriach) und die Zahlen der Kärntner Landesregierung (die Äußerung nennt abweichende Anteile; das Gericht hält sie für nicht entscheidungsrelevant).
* Die Prozentsätze stammen aus dem im Erkenntnis wiedergegebenen **Prüfungsbeschluss** („dürfte … zu qualifizieren sein“); die Sonderauswertung der Statistik Austria (Jänner 2011), auf die sich das Erkenntnis für die übrigen Ortschaften stützt, ist nicht gelesen.
* Die Rechtslage seit BGBl. I Nr. 46/2011 (§ 12 und Anlage 1 VoGrG, Topographieverordnungen außer Kraft nach § 24 Abs 6) und die Frage, ob Art 7 Z 3 Satz 2 darüber hinaus gilt; EGMR; die Anlassfälle im Einzelnen.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Praxisfaelle.OrtstafelEberndorf

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.StVWien.Minderheitenrechte

/-- Die Entscheidung (Freitag, 25. 2. 2011) und das Ende der Frist der Aufhebung (Freitag, 30. 9. 2011). -/
theorem wochentage :
    (Datum.mk 2011 2 25).wochentag = 4 ∧ (Datum.mk 2011 9 30).wochentag = 4 := by
  decide

/-- Die Zahlen: Von der Entscheidung bis zum Ablauf des 30. 9. 2011 sind es 217 Tage (der Tag der Entscheidung selbst nicht mitgezählt). Grenzen: Die Aufhebung tritt mit Ablauf des 30. 9. 2011 in Kraft; der 30. 9. liegt noch vor, der 1. 10. 2011 nach dem Fristende. -/
theorem frist :
    (Datum.mk 2011 9 30).toTag - (Datum.mk 2011 2 25).toTag = 217 ∧
    Datum.lt ⟨2011, 9, 30⟩ ⟨2011, 10, 1⟩ = true ∧ Datum.lt ⟨2011, 9, 29⟩ ⟨2011, 9, 30⟩ = true := by
  decide

/-- Die Volkszählungen für Eberndorf (Jahr, Anteil in Promille): 1961 6,1 %, 1971 9,3 %, 1981 10,5 %, 1991 14,4 %, 2001 11,1 % (nach dem Prüfungsbeschluss, im Erkenntnis wiedergegeben). -/
def eberndorf : List (Nat × Nat) := [(1961, 61), (1971, 93), (1981, 105), (1991, 144), (2001, 111)]

/-- Die Volkszählungen für Gösselsdorf: 1961 16,8 %, 1971 15,2 %, 1981 11,8 %, 1991 12,1 %, 2001 14,4 %. -/
def goesselsdorf : List (Nat × Nat) := [(1961, 168), (1971, 152), (1981, 118), (1991, 121), (2001, 144)]

/-- **Das Gericht verlangt nicht, dass jede Volkszählung über 10 Prozent liegt:** Bei Eberndorf liegen 1961 und 1971 darunter, 1981 bis 2001 darüber (drei von fünf); bei Gösselsdorf liegen alle fünf darüber. -/
theorem eberndorf_zahlen :
    eberndorf.map (fun p => mehrAlsZehnProzent p.2) = [false, false, true, true, true] ∧
    (eberndorf.filter (fun p => mehrAlsZehnProzent p.2)).length = 3 ∧
    goesselsdorf.map (fun p => mehrAlsZehnProzent p.2) = [true, true, true, true, true] := by
  decide

/-- Die letzten drei Volkszählungen Eberndorfs (1981, 1991, 2001) liegen alle über 10 Prozent; die ersten beiden nicht. Grenze: 10,5 % (105 Promille) ist „mehr als 10%“, 10,0 % (100 Promille) wäre es nicht. -/
theorem eberndorf_grenze :
    (eberndorf.drop 2).all (fun p => mehrAlsZehnProzent p.2) = true ∧ (eberndorf.take 2).all (fun p => mehrAlsZehnProzent p.2) = false ∧
    mehrAlsZehnProzent 105 = true ∧ mehrAlsZehnProzent 100 = false := by
  decide

/-- Die Bezugsgröße nach V124/10: für Satz 2 die Ortschaft, für Satz 1 die Gemeinde. -/
theorem bezugsgroesse : topographieBezug = .ortschaft ∧ amtssprachBezug = .gemeinde := by decide

/-- **Ergebnis nach V124/10:** Mit der Wertung des Gerichts (`ja`) ist die Ortsbezeichnung zweisprachig zu verfassen (Slowenisch, Kärnten). -/
theorem ergebnis_nach_v124 :
    pruefeTopographie .slowenisch .kaernten .ja = .zweisprachigZuVerfassen ∧
    VoGrG.Topographie.gemeindeMussZweisprachig .gebietskoerperschaft .nein .slowenisch .kaernten .ja = .ja := by
  decide

/-- **Gegenprobe:** Ohne die Wertung (`nein` oder `offen`) bleibt es `offen`, nie „keine zweisprachige Aufschrift“; für eine andere Sprache oder ein anderes Land ist Art 7 Z 3 nicht eröffnet. -/
theorem gegenprobe :
    pruefeTopographie .slowenisch .kaernten .nein = .offen ∧ pruefeTopographie .slowenisch .kaernten .offen = .offen ∧
    pruefeTopographie .andere .kaernten .ja = .nichtErfasst ∧ pruefeTopographie .slowenisch .anderes .ja = .nichtErfasst := by
  decide

end AustrianLawLean.Praxisfaelle.OrtstafelEberndorf
