import AustrianLawLean.AVG.Fristen
import AustrianLawLean.Grundlagen.FristendeWerktag

/-!
# Gerichtliche Kontrolle der Schubhaft (§ 22a BFA-VG)

Fassung: RIS, geltende Fassung am 9. Dezember 2026, CC BY 4.0. BFA-Verfahrensgesetz (BFA-VG) § 22a (`NOR40171261`). Eine Abfrage mit `--datum 2030-01-01` liefert dieselbe Dokumentnummer; eine kundgemachte künftige Fassung gibt es nicht.

Zitate:
* **§ 22a Abs 1 BFA-VG** (Einleitung und Z 3): „Der Fremde hat das Recht, das Bundesverwaltungsgericht mit der Behauptung der Rechtswidrigkeit des Schubhaftbescheides, der Festnahme oder der Anhaltung anzurufen, wenn […] 3. gegen ihn Schubhaft gemäß dem 8. Hauptstück des FPG angeordnet wurde.“
* **§ 22a Abs 2 BFA-VG:** „Die Entscheidung des Bundesverwaltungsgerichtes über die Fortsetzung der Schubhaft hat binnen einer Woche zu ergehen, es sei denn, die Anhaltung des Fremden hätte vorher geendet. Hat das Bundesverwaltungsgericht dem Beschwerdeführer gemäß § 13 Abs. 3 AVG aufgetragen,
  innerhalb bestimmter Frist einen Mangel der Beschwerde zu beheben, wird der Lauf der Entscheidungsfrist bis zur Behebung des Mangels oder bis zum fruchtlosen Ablauf der Frist gehemmt.“
* **§ 22a Abs 4 BFA-VG** (Sätze 1 bis 3): „Soll ein Fremder länger als vier Monate durchgehend in Schubhaft angehalten werden, so ist die Verhältnismäßigkeit der Anhaltung nach dem Tag, an dem das vierte Monat überschritten wurde, und danach alle vier Wochen vom Bundesverwaltungsgericht zu überprüfen. Das Bundesamt hat die Verwaltungsakten so rechtzeitig vorzulegen, dass dem Bundesverwaltungsgericht
  eine Woche zur Entscheidung vor den gegenständlichen Terminen bleibt. Mit Vorlage der Verwaltungsakten gilt die Beschwerde als für den in Schubhaft befindlichen Fremden eingebracht.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur "FPG 2005 §76" --gericht Vwgh --text` und `ris.py judikatur "FPG 2005 §80" --gericht Vwgh --text` (je die ersten zehn Rechtssätze). Zur Berechnung der Fristen des § 22a gibt es dort keinen Rechtssatz. Zum Prüfungsumfang: **VwGH Ra 2025/21/0094 (ECLI:AT:VWGH:2026:RA2025210094.L01, Stammrechtssatz)** sagt, das Verwaltungsgericht prüfe »(Erst) beim Ausspruch nach § 22a Abs. 3 BFA-VG 2014 […] die Zulässigkeit der Fortsetzung der Schubhaft nach allen
Richtungen«; das ist eine Aussage über den Umfang der Prüfung, nicht über Fristen, und bleibt hier außerhalb des Modells.

## Modellannahmen (Lesart)

* **Beginn der Wochenfrist des Abs 2.** Der Gesetzestext sagt nicht, wann die Woche beginnt. Das Modell nimmt den Tag der Einbringung der Beschwerde (bei der Überprüfung nach Abs 4 den Tag der Vorlage der Verwaltungsakten, denn damit „gilt die Beschwerde als … eingebracht“). Das ist eine Lesart; der Gesetzestext in § 81 Abs 1 Z 3 FPG nennt „Einbringung der Beschwerde oder Vorlage der Verwaltungsakten“ ausdrücklich.
* **Fristrechnung nach §§ 32, 33 AVG.** Die Wochenfrist rechnet das Modell nach den Regeln des AVG (der Tag der Einbringung zählt nicht mit; fällt das Ende auf einen Samstag, Sonntag, Feiertag, Karfreitag oder den 24. Dezember (seit 1. 3. 2013), verschiebt es sich); das ist Lesart nach § 17 VwGVG, siehe `VwGVG.Beschwerde`.
* **Beide Enden bei freiem Tag.** Die Woche begrenzt eine Haft, und § 22a sagt nichts zur Verschiebung. `entscheidungSpaetestens` gibt darum ein `Ende` zwischen dem unverschobenen Tag (`entscheidungRohEnde`, so auch `PersFrBVG.Verfahren` zu Art 6 PersFrBVG) und dem nach § 33 Abs 2 AVG verschobenen: Sicher rechtzeitig ist die Entscheidung nur bis zum unverschobenen Tag, nach dem verschobenen ist sie verspätet, dazwischen `offen`. VfGH E4272/2019 nennt die Woche eine »Obergrenze«; zu § 33 AVG sagt das Erkenntnis nichts.
* **Die Hemmung ist ein Parameter.** `gehemmteTage` sind die Tage zwischen Mängelbehebungsauftrag und Behebung (oder fruchtlosem Fristablauf); das Modell zählt sie einfach hinzu.
* **Die Termine der Überprüfung nach Abs 4.** Der erste Termin ist der Tag nach dem Ende des vierten Monats (`plusMonate` nach der Klemmregel, § 32 Abs 2 AVG sinngemäß) ab Beginn der Schubhaft: der „Tag, an dem das vierte Monat überschritten wurde“. Die folgenden Termine liegen je vier Wochen (28 Tage) später. Ob der „Termin“ dieser Tag oder der Tag davor ist, sagt das Gesetz nicht (Lesart, Issue-Kandidat). Beginn der
  Schubhaft ist der Beginn der Anhaltung; „durchgehend“ setzt der Aufrufer voraus.

## Befunde

* **Die Akten sind eine Woche vor jedem Termin vorzulegen (`vorlage_eine_woche_vor_termin`):** Das Modell rechnet jeden Termin minus sieben Tage; die Termine liegen genau 28 Tage auseinander (`termine_abstand_vier_wochen`).
* **Endet die Entscheidungsfrist an einem freien Tag, ist offen, bis wann entschieden werden muss (`entscheidung_beispiele`):** Eine Beschwerde, die am Freitag, 18. Dezember 2026, einlangt, hat rechnerisch den 25. Dezember (Feiertag) als Ende, nach § 33 Abs 2 AVG den Montag, 28. Dezember 2026. Sicher rechtzeitig ist eine Entscheidung nur bis zum 25.; am 26. bis 28. ist es `offen`.

## Nicht modelliert

* Der Inhalt der Überprüfung (Verhältnismäßigkeit, Fortsetzungsausspruch nach Abs 3), die Zuständigkeit, die Vorlagepflicht des Bundesamtes im Einzelnen (Darlegungspflicht, Satz 4), Abs 5 (keine Vorstellung), Beschwerden gegen Festnahme und Anhaltung nach § 39 FPG (§ 82 FPG), die Entscheidung nach Ende der Anhaltung.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 22a BFA-VG (Überprüfung der Schubhaft durch das Bundesverwaltungsgericht: Termine, Aktenvorlage) | `entscheidung_nie_frueher`, `termine_abstand_vier_wochen`, `vorlage_eine_woche_vor_termin`

namespace AustrianLawLean.BFAVG.Schubhaftkontrolle

open AustrianLawLean.AVG.Fristen

/-- § 22a Abs 2 Satz 1 ohne Verschiebung: Eine nach einer Woche bestimmte Frist endet am selben Wochentag, `einbringung + 7`, hier mit den gehemmten Tagen des Satzes 2 (`gehemmteTage`). -/
def entscheidungRohEnde (einbringung gehemmteTage : Tag) : Tag := einbringung + 7 + gehemmteTage

/-- § 22a Abs 2: Das Ende der Wochenfrist für die Entscheidung des Bundesverwaltungsgerichtes über die Fortsetzung der Schubhaft: zwischen dem rechnerischen Tag und dem nach §§ 32, 33 AVG verschobenen (auf den nächsten Tag, der nicht frei ist); fallen beide zusammen, steht der Tag fest. -/
def entscheidungSpaetestens (einbringung gehemmteTage : Tag) : AustrianLawLean.Grundlagen.Fristende.Ende :=
  AustrianLawLean.Grundlagen.Fristende.Ende.aus (entscheidungRohEnde einbringung gehemmteTage)
    (AustrianLawLean.Grundlagen.Fristende.werktagAvg (entscheidungRohEnde einbringung gehemmteTage))

/-- § 22a Abs 4 Satz 1: Der erste Termin der Überprüfung ist der Tag, an dem das vierte Monat überschritten wurde: der Tag nach dem Ende von vier Monaten ab Beginn der Schubhaft. -/
def ersterTermin (beginn : Datum) : Tag := (plusMonate beginn 4).toTag + 1

/-- § 22a Abs 4 Satz 1: Der `k`-te Termin (`k = 0` der erste): „danach alle vier Wochen“. -/
def termin (beginn : Datum) (k : Nat) : Tag := ersterTermin beginn + 28 * k

/-- § 22a Abs 4 Satz 2: Die Verwaltungsakten sind so rechtzeitig vorzulegen, dass dem Bundesverwaltungsgericht eine Woche zur Entscheidung vor dem Termin bleibt: spätestens sieben Tage davor. -/
def aktenvorlageSpaetestens (t : Tag) : Tag := t - 7

/-- Das Verschieben macht die Frist nie kürzer: Das frühere Ende ist das rechnerische, das spätere liegt nie davor. -/
theorem entscheidung_nie_frueher (e h : Tag) :
    (entscheidungSpaetestens e h).frueh = entscheidungRohEnde e h ∧ entscheidungRohEnde e h ≤ (entscheidungSpaetestens e h).spaet := by
  unfold entscheidungSpaetestens
  rw [AustrianLawLean.Grundlagen.Fristende.aus_frueh, AustrianLawLean.Grundlagen.Fristende.aus_spaet]
  exact ⟨rfl, AustrianLawLean.Grundlagen.Fristende.werktagAvg_nie_frueher _⟩

/-- Das Gericht hat nie weniger als eine Woche Zeit: Das Ende liegt mindestens sieben Tage nach dem Einbringungstag. -/
theorem entscheidung_nie_vor_einer_woche (e h : Tag) : e + 7 ≤ (entscheidungSpaetestens e h).frueh := by
  rw [(entscheidung_nie_frueher e h).1]; exact Nat.le_add_right (e + 7) h

/-- Aufeinanderfolgende Termine liegen genau vier Wochen (28 Tage) auseinander. -/
theorem termine_abstand_vier_wochen (b : Datum) (k : Nat) : termin b (k + 1) = termin b k + 28 := by
  unfold termin
  have h : ∀ x : Nat, x + 28 * (k + 1) = x + 28 * k + 28 := by intro x; omega
  exact h _

/-- Die Akten sind eine Woche vor jedem Termin vorzulegen: Vorlage und sieben Tage ergeben den Termin (der Termin liegt nie in der ersten Woche nach Tag 0). -/
theorem vorlage_eine_woche_vor_termin (t : Tag) (h : 7 ≤ t) : aktenvorlageSpaetestens t + 7 = t := by
  unfold aktenvorlageSpaetestens
  have h' : ∀ x : Nat, 7 ≤ x → x - 7 + 7 = x := by intro x hx; omega
  exact h' t h

/-- Beispiele: Beschwerde am Donnerstag, 14. Jänner 2027: Entscheidung spätestens Donnerstag, 21. Jänner; mit drei gehemmten Tagen rechnerisch Sonntag, 24. Jänner, verschoben Montag, 25. Jänner; Beschwerde am Freitag, 18. Dezember 2026: rechnerisch Freitag, 25. Dezember (Feiertag),
    verschoben auf Montag, 28. Dezember 2026: eine Entscheidung am 25. ist rechtzeitig, am 28. `offen`, am 29. verspätet. Schubhaft ab 11. Jänner 2027: erster Termin der Überprüfung Mittwoch, 12. Mai 2027 (der 11. Mai ist das Ende des vierten Monats), zweiter Termin Mittwoch, 9. Juni 2027; Vorlage der Akten spätestens am 5. Mai 2027. -/
theorem entscheidung_beispiele :
    entscheidungSpaetestens (tagNr 2027 1 14) 0 = .am (tagNr 2027 1 21) ∧
    entscheidungRohEnde (tagNr 2027 1 14) 3 = tagNr 2027 1 24 ∧
    entscheidungSpaetestens (tagNr 2027 1 14) 3 = .offen (tagNr 2027 1 24) (tagNr 2027 1 25) ∧
    entscheidungRohEnde (tagNr 2026 12 18) 0 = tagNr 2026 12 25 ∧
    entscheidungSpaetestens (tagNr 2026 12 18) 0 = .offen (tagNr 2026 12 25) (tagNr 2026 12 28) ∧
    (entscheidungSpaetestens (tagNr 2026 12 18) 0).rechtzeitig (tagNr 2026 12 25) = .ja ∧
    (entscheidungSpaetestens (tagNr 2026 12 18) 0).rechtzeitig (tagNr 2026 12 28) = .offen ∧
    (entscheidungSpaetestens (tagNr 2026 12 18) 0).rechtzeitig (tagNr 2026 12 29) = .nein ∧
    ersterTermin ⟨2027, 1, 11⟩ = tagNr 2027 5 12 ∧
    termin ⟨2027, 1, 11⟩ 1 = tagNr 2027 6 9 ∧
    aktenvorlageSpaetestens (ersterTermin ⟨2027, 1, 11⟩) = tagNr 2027 5 5 := by
  decide

/-- Auch nach 2027 zählen die Feiertage: Eine Woche ab dem 24. April 2028 endet rechnerisch am 1. Mai (Feiertag), verschoben am 2. Mai. -/
example : entscheidungSpaetestens (tagNr 2028 4 24) 0 = .offen (tagNr 2028 5 1) (tagNr 2028 5 2) := by decide

/-- Der 24. Dezember ist nach § 33 Abs 2 AVG frei: Eine Woche ab dem 17. Dezember 2029 endet zwischen dem 24. und dem 27. Dezember. -/
example : entscheidungSpaetestens (tagNr 2029 12 17) 0 = .offen (tagNr 2029 12 24) (tagNr 2029 12 27) := by decide

end AustrianLawLean.BFAVG.Schubhaftkontrolle
