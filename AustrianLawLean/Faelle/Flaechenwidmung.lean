import AustrianLawLean.Raumordnung.Zulaessigkeit
import AustrianLawLean.Raumordnung.Befristung
import AustrianLawLean.Raumordnung.Vorbehalt
import AustrianLawLean.Raumordnung.Mobilisierung

/-!
# Fall: Darf ich auf meinem Grundstück bauen, und was kostet das Warten?

**Fiktiver Fall.** Alle Personen, Gemeinden, Grundstücke und Zahlen sind erfunden; es gibt keinen Bezug zu einem wirklichen Fall.
Der Fall spielt in einer fiktiven, nicht an die Stadt Salzburg angrenzenden Gemeinde des Salzburger Flachgaus (Tarif 3 nach § 77b Abs 5 Salzburger Raumordnungsgesetz 2009). Stichtag ist der
9. Dezember 2026. Die Fristen sind nach den Regeln der Module gerechnet (siehe die Dateiköpfe von `Raumordnung.Befristung` und `Raumordnung.Vorbehalt`;
das Fristende ist eine Lesart).

## Sachverhalt

**Teil A (Darf ich bauen?).** Anna besitzt ein unbebautes Grundstück mit 1.500 m². Der Flächenwidmungsplan der Gemeinde weist es seit 2015 unbefristet als Bauland aus; es ist weder Aufschließungsgebiet noch Vorbehaltsfläche, und es gibt keine Bausperre. Anna will ein freistehendes Gartenhaus
mit 10 m² Grundfläche, 2,50 m Höhe und einer längsten Seite von 3 m errichten (zunächst), später eines mit 5 m längster Seite. Fragen:

1. Steht die Widmung dem Vorhaben entgegen, und welches Verfahren verlangt das Baupolizeirecht für das kleinere Gartenhaus? Und für das größere?
2. Was wäre, wenn das Grundstück als Grünland gewidmet wäre und das Vorhaben nicht zu dieser Widmung passt?

**Teil B (Was kostet das Warten?).** Anna lässt das Grundstück unbebaut. Sie kann für 600 m² einen Eigenbedarf geltend machen (Eingabe: Das Gesetz bestimmt den Eigenbedarf durch Wohnbedürfnisse, die der Fall als gegeben annimmt). Die Fläche ist seit 2015 als Bauland ausgewiesen; die Abgabe zählt erst ab dem 1. Jänner 2018 (für 2026: 108 Monate, ohne Ausnahmezeiten, also mehr als fünf Jahre), und das ganze Jahr 2026 ist unbebaut. Der Abzug des Eigenbedarfs gilt nur in den ersten 15 Jahren der Widmung (§ 77b Abs 4); 2026 liegt die Widmung von 2015 erst elf Jahre zurück, der Abzug ist daher möglich (das Modell prüft die Frist nicht). Fragen:

3. Wie hoch ist der Infrastruktur-Bereitstellungsbeitrag für 2026 mit dem Eigenbedarf, und wie hoch ohne?
4. Gilt dasselbe für ein befristetes Grundstück?

**Teil C (Befristung).** Annas Nachbar Bernd hat ein Grundstück, das die Gemeinde am 15. März 2021 neu als Bauland gewidmet und auf zehn Jahre befristet hat (Beginn: Rechtswirksamkeit). Fragen:

5. Wie ist der Stand der Befristung am 9. Dezember 2026, und wann endet sie?
6. Bernd will die Frist um fünf Jahre verlängern lassen: Bis wann muss er den Antrag stellen? Ist der Antrag am 16. September 2030 noch rechtzeitig?
7. Was geschieht, wenn Bernd bis zum Fristende nicht zu bauen begonnen hat, und was, wenn er rechtzeitig beginnt?

**Teil D (Vorbehaltsfläche).** Claras Grundstück ist seit dem 1. März 2024 als Vorbehaltsfläche für einen Kindergarten gekennzeichnet. Fragen:

8. Darf Clara am 9. Dezember 2026 die Einlösung verlangen? Wann frühestens, und wie viel Zeit hat die Gemeinde dann?
9. Wann endet der Vorbehalt, wenn niemand erwirbt?
10. Darf Clara bis dahin trotzdem bauen? Was sagt das Modell?

## Was der Fall zeigt

* **Widmung und Verfahren (Teil A, Fragen 1 und 2):** Im Bauland ohne Kennzeichnung steht die Widmung dem Gartenhaus nicht entgegen; das kleinere (längste Seite 3 m) braucht in Salzburg nichts (`Verfahren.frei`), das größere (5 m) eine Baubewilligung. Als Grünland wäre das Vorhaben verboten, wenn es (wie angenommen) nicht zur Widmung passt
  (`teil_a_gartenhaus`).
* **Infrastruktur-Bereitstellungsbeitrag (Teil B, Fragen 3 und 4):** Nach Abzug von 600 m² Eigenbedarf bleiben 900 m², Tarif 3 gibt 1.120 Euro im Jahr, also 112.000 Cent; ohne Eigenbedarf wären es 1.500 m², 2.240 Euro (224.000 Cent). Befristetes Bauland ist ausgenommen
  (`teil_b_beitrag`; VwGH Ro 2025/13/0042, Rechtssatz 4).
* **Befristung (Teil C, Fragen 5 bis 7):** Die Frist läuft bis zum 15. März 2031 (Lesart: Jahrestag); der Verlängerungsantrag ist bis zum 15. September 2030 möglich (sechs Monate vor Fristende), am 16. September zu spät; die verlängerte Frist endet am 15. März 2036. Ohne
  Bebauungsbeginn tritt am 16. März 2031 die Folgewidmung ein, mit rechtzeitigem Beginn bleibt die Befristung folgenlos (`teil_c_befristung`).
* **Vorbehaltsfläche (Teil D, Fragen 8 bis 10):** Clara darf erst nach Ablauf von drei Jahren verlangen, also frühestens am 2. März 2027; am 9. Dezember 2026 ist es zu früh. Die Gemeinde hat dann bis 2. März 2028 Zeit; schweigt sie, ist das Einlösungsverfahren durchzuführen. Der Vorbehalt endet nach fünf Jahren, am 1. März 2029
  (danach zu löschen), außer es wird erworben oder verlängert (`teil_d_vorbehalt`). Ob Clara auf der Vorbehaltsfläche bauen darf, sagt das Modell für Salzburg nicht: `Antwort.offen` (`teil_d_bauen`).

## Verwendete Normen

RIS, geltende Fassung am 9. Dezember 2026, CC BY 4.0. Salzburger Raumordnungsgesetz 2009 §§ 29 (`LSB40019978`), 41 (`LSB40010273`) und 77b (`LSB40029645`); der Wortlaut und die Dokumentnummern der übrigen gelesenen Bestimmungen
(Widmung als Voraussetzung der Baubewilligung, Baupolizeirecht) stehen in den Dateiköpfen von `Raumordnung.Zulaessigkeit`, `Raumordnung.Befristung`, `Raumordnung.Vorbehalt` und `Raumordnung.Mobilisierung`.
Rechtsprechung: VwGH Ro 2025/13/0042 (26. 2. 2026), Rechtssatz 4 (`ECLI:AT:VWGH:2026:RO2025130042.J04`): „Die nach der neuen Rechtslage befristeten baulandgewidmeten Flächen unterliegen im Zeitraum dieser Frist keiner Abgabe, unabhängig davon, ob in diesem Zeitraum bereits eine Bebauung konkret geplant ist.“

## Nicht modelliert

* Das Wohnhaus selbst: `Bauordnung.verfahren` kennt nur die kleinen Vorhaben (Gartenhaus, Schwimmbecken, Photovoltaik, Carport, Einfriedung); die Baubewilligung eines Wohnhauses, Bebauungsplan, Bauplatz, Abstände, Aufschließung und Bauklassen sind nicht Teil dieses Falls.
* Die Wirkung der Vorbehaltskennzeichnung auf die Baubewilligung in Salzburg (§ 42 Abs 3 und § 41 Abs 3: Veränderungen bedürfen der Bewilligung der Gemeinde): im Modell nur für Niederösterreich und Tirol gelesen.
* Der Eigenbedarf (§ 5 Z 2) und die Zeiten, die in die Fünfjahresfrist nicht einzurechnen sind (Eingaben); der Planungskostenbeitrag (§ 77a), die Abgabenerklärung, die Anpassung der Beträge durch Verordnung (§ 77b Abs 5a, nicht gefunden).
* Rechtsprechung zur Praxis: Ein gefestigter Rechtssatz mit Zahlen, der sich als Praxisfall mit Zahlen eignet, wurde nicht gefunden. Der Fall ist erfunden.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Faelle.Flaechenwidmung

open AustrianLawLean.Grundlagen AustrianLawLean.Grundlagen.Bauen
open AustrianLawLean.Raumordnung

/-- Annas Grundstück nach der Widmung: Bauland, das Vorhaben passt, keine Kennzeichnung, keine Bausperre. -/
def annaWidmung : Zulaessigkeit.Sachverhalt := ⟨.bauland, true, false, false, false, false⟩

/-- Annas Grundstück als Grünland (das Wohnhaus passt nicht zur Widmung). -/
def annaGruenland : Zulaessigkeit.Sachverhalt := ⟨.gruenland, false, false, false, false, false⟩

/-- Teil A: Das Gartenhaus mit 10 m² und längster Seite 3 m ist in Salzburg frei, mit 5 m braucht es eine Baubewilligung; als Grünland ist das Vorhaben verboten. -/
theorem teil_a_gartenhaus :
    Zulaessigkeit.antwort .salzburg annaWidmung (.gartenhaus (qm 10) 250 300 true) Lage.hausgarten =
      .verfahren .frei ∧
    Zulaessigkeit.antwort .salzburg annaWidmung (.gartenhaus (qm 10) 250 500 true) Lage.hausgarten =
      .verfahren .bewilligung ∧
    Zulaessigkeit.antwort .salzburg annaGruenland (.gartenhaus (qm 10) 250 300 true) Lage.hausgarten =
      .verboten .widerspruch := by
  decide

/-- Teil B: Infrastruktur-Bereitstellungsbeitrag 2026 (Tarif 3, 108 Monate seit 1. 1. 2018, 12 Monate unbebaut): mit Eigenbedarf von 600 m² 112.000 Cent, ohne 224.000 Cent; für ein befristetes Grundstück keine Abgabe. -/
theorem teil_b_beitrag :
    Mobilisierung.berechne (.salzburg ⟨.t3, 1500, 600, 108, 12, false, false⟩) = .betrag 112000 ∧
    Mobilisierung.berechne (.salzburg ⟨.t3, 1500, 0, 108, 12, false, false⟩) = .betrag 224000 ∧
    Mobilisierung.berechne (.salzburg ⟨.t3, 1500, 600, 108, 12, true, false⟩) = .keinGegenstand .befristet := by
  decide

/-- Teil C: Bernds Grundstück, Widmung 15. 3. 2021, zehn Jahre: Am 9. 12. 2026 läuft die Frist (Ende 15. 3. 2031); der Antrag auf Verlängerung um fünf Jahre ist bis 15. 9. 2030 rechtzeitig, am 16. 9. zu spät; ohne Bebauung tritt am 16. 3. 2031 die Folgewidmung ein, mit Bebauungsbeginn am 1. 6. 2030 bleibt die Befristung folgenlos. -/
theorem teil_c_befristung :
    Befristung.stand .salzburg ⟨2021, 3, 15⟩ ⟨2026, 12, 9⟩ 10 none = some .laeuft ∧
    Befristung.fristEnde .tagZaehltNicht ⟨2021, 3, 15⟩ 10 = ⟨2031, 3, 15⟩ ∧
    Befristung.verlaengerung .salzburg ⟨2021, 3, 15⟩ 10 5 ⟨2030, 9, 15⟩ =
      some (.gewaehrbar ⟨2036, 3, 15⟩) ∧
    Befristung.verlaengerung .salzburg ⟨2021, 3, 15⟩ 10 5 ⟨2030, 9, 16⟩ = some .zuSpaet ∧
    Befristung.stand .salzburg ⟨2021, 3, 15⟩ ⟨2031, 3, 16⟩ 10 none =
      some (.abgelaufen .folgewidmungTritt) ∧
    Befristung.stand .salzburg ⟨2021, 3, 15⟩ ⟨2031, 3, 16⟩ 10 (some ⟨2030, 6, 1⟩) = some .bebaut := by
  decide

/-- Teil D: Vorbehalt gekennzeichnet am 1. 3. 2024: Am 9. 12. 2026 darf Clara noch nicht verlangen (frühestens 2. 3. 2027); ein Verlangen am 2. 3. 2027 ohne Reaktion der Gemeinde führt am 3. 3. 2028 zum Einlösungsverfahren; der Vorbehalt endet am 1. 3. 2029 und ist am 2. 3. 2029 zu löschen. -/
theorem teil_d_vorbehalt :
    Vorbehalt.einloesung .salzburg ⟨2024, 3, 1⟩ ⟨2026, 12, 9⟩ ⟨2026, 12, 9⟩ .keine = some .zuFrueh ∧
    Vorbehalt.einloesung .salzburg ⟨2024, 3, 1⟩ ⟨2027, 3, 2⟩ ⟨2027, 6, 1⟩ .keine = some (.wartet ⟨2028, 3, 2⟩) ∧
    Vorbehalt.einloesung .salzburg ⟨2024, 3, 1⟩ ⟨2027, 3, 2⟩ ⟨2028, 3, 3⟩ .keine =
      some (.abgelaufen .verfahrenDurchzufuehren) ∧
    Vorbehalt.ablaufStand .salzburg false ⟨2024, 3, 1⟩ ⟨2029, 3, 1⟩ false 0 = some .besteht ∧
    Vorbehalt.ablaufStand .salzburg false ⟨2024, 3, 1⟩ ⟨2029, 3, 2⟩ false 0 = some .zuLoeschen := by
  decide

/-- Teil D: Ob Clara auf der Vorbehaltsfläche bauen darf, sagt das Modell für Salzburg nicht: `Antwort.offen`; in Tirol wäre ein Vorhaben gegen den Vorbehaltszweck verboten. -/
theorem teil_d_bauen :
    Zulaessigkeit.antwort .salzburg ⟨.bauland, true, false, true, false, false⟩ (.gartenhaus (qm 10) 250 300 true)
      Lage.hausgarten = .offen .nichtModelliert ∧
    Zulaessigkeit.antwort .tirol ⟨.bauland, true, false, true, false, false⟩ (.gartenhaus (qm 10) 250 300 true)
      Lage.hausgarten = .verboten .vorbehaltsflaeche := by
  decide

end AustrianLawLean.Faelle.Flaechenwidmung
