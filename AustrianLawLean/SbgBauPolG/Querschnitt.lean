import AustrianLawLean.Grundlagen.Bauen

/-!
# Salzburger Baupolizeigesetz 1997 (Querschnitt: Gartenhaus, Photovoltaik, Einfriedung)

Fassung: RIS, geltende Fassung am 4. Dezember 2026. § 2: LSB40029650. (Querschnitt: die übrigen
Bestimmungen sind in `stand.json` als `offen` vermerkt; § 3 und § 4 wurden abgefragt und enthalten
für diese Vorhaben nichts.)

**Photovoltaik:** Dieses Modell rechnet die Rechtslage bis 31. Dezember 2026. Ab 1. Jänner 2027 entscheidet das
Erneuerbaren-Ausbau-Beschleunigungsgesetz (`EABG.Verfahren.verfahren`; Anlagen auf Gebäuden sind in der Regel frei,
§ 13 Abs 4 EABG); `Bauordnung.verfahrenAm` gibt dann keine Antwort des Landes.

§ 2 Abs 1 Sbg BauPolG: „Soweit sich aus den Abs 2 und 3 nicht anderes ergibt, bedürfen folgende
Maßnahmen unbeschadet der nach anderen Rechtsvorschriften erforderlichen behördlichen Bewilligungen udgl
einer Bewilligung der Baubehörde: 1. die Errichtung von oberirdischen und unterirdischen Bauten
einschließlich der Zu- und Aufbauten; […] 7. die Errichtung und erhebliche Änderung von Einfriedungen
gegen öffentliche Verkehrsflächen sowie die Errichtung und erhebliche Änderung von Einfriedungen gegen
Nachbargrundstücke, wenn sie als Mauern, Holzwände oder gleichartig ausgebildet sind und eine Höhe von
1,5 m übersteigen; […] 9. die Errichtung und erhebliche Änderung von frei stehenden Solaranlagen.“

§ 2 Abs 2 Sbg BauPolG: „Keiner Baubewilligung bedürfen: 1. eingeschoßige Nebenanlagen zu Wohnbauten
(iS des § 10 Abs 4), ausgenommen Garagen, im Bauland oder auf Grundstücken, für die eine gleiche
Verwendung im Einzelfall zulässig ist, soweit a) deren überdachte Fläche 12 m², deren Seitenlänge 4 m
und deren höchster Punkt 2,5 m nicht übersteigt und b) von dieser Bestimmung für den betreffenden
Wohnbau noch nicht Gebrauch gemacht worden ist; […] 20. Solaranlagen nach Maßgabe des Abs 4; […]
24. Einfriedungen gegen öffentliche Verkehrsflächen im Bauland oder von Grundstücken, für die eine
gleiche Verwendung im Einzelfall zulässig ist (§§ 36 Abs 3, 40 Abs 4, 46, 47 und 48 des Salzburger
Raumordnungsgesetzes 2009 – ROG 2009) soweit sie sich innerhalb des Bauplatzes befinden, ihre
Sockelhöhe 0,8 m und Gesamthöhe 1,5 m nicht übersteigt und der über eine Höhe von 0,8 m hinausgehende
Teil nicht als Mauer, Holzwand oder gleichartig ausgebildet ist; […]“

§ 2 Abs 4 Sbg BauPolG: „Solaranlagen bedürfen keiner Bewilligung, wenn 1. sie bei Anbringung auf oder
an bestehenden Bauten […] b) auf geneigten Dächern in einem Abstand bis höchstens 30 cm, im rechten
Winkel zur Dachfläche gemessen, angebracht werden und die gegebene Höchsthöhe (First udgl) des Daches
nicht überschritten wird; […] Die Bewilligungsfreistellung gilt nicht im Schutzgebiet nach § 2 des
Salzburger Altstadterhaltungsgesetzes 1980 und in Ortsbildschutzgebieten nach § 11 Abs 1 und 2 des
Salzburger Ortsbildschutzgesetzes 1999.“

Quelle: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfrage beim VwGH (`ris.py judikatur "BauPolG 1997 §2" --gericht Vwgh`): 70 Treffer, die ersten
(etwa Ro 2021/06/0023, ECLI:AT:VWGH:2023:RO2021060023.J03, zu § 2 BauPolG und § 31b ROG) betreffen
andere Fragen als die modellierten Schwellenwerte und wurden nicht ausgewertet. Es wird keine
Rechtsprechung übernommen.

## Befunde

* **Gartenhaus (`gartenhaus_randfaelle`):** Frei ist eine eingeschoßige Nebenanlage zu einem Wohnbau
  im Bauland nur, wenn zugleich die überdachte Fläche höchstens 12 m², die Seitenlänge höchstens 4 m und
  der höchste Punkt höchstens 2,5 m beträgt und die Freistellung für diesen Wohnbau noch nicht genutzt
  ist; außerdem darf sie nur ein Geschoß haben (`gartenhaus_eingeschossig`). Jede der vier Bedingungen kippt das Ergebnis allein auf „Baubewilligung“
  (`gartenhaus_frei_nur_wenn`).
* **Schutzgebiet bei Photovoltaik (`pv_schutzgebiet_freistehend`):** Im Schutzgebiet nach dem
  Altstadterhaltungsgesetz und in Ortsbildschutzgebieten gilt die Freistellung für Solaranlagen nicht;
  eine freistehende Anlage braucht dort die Baubewilligung (§ 2 Abs 1 Z 9).
* **Einfriedung (`einfriedung_randfaelle`):** Gegen öffentliche Verkehrsflächen ist im Bauland nur
  eine Einfriedung mit höchstens 0,8 m Sockel und höchstens 1,5 m Gesamthöhe ohne Mauer über dem
  Sockel frei (bis 0,8 m Gesamthöhe darf sie gemauert sein); außerhalb des Baulands `none`. Gegen
  Nachbarn bedürfen nur Mauern und Holzwände über 1,5 m der Baubewilligung.

## Nicht modelliert

* Schwimmbecken und Carport: Das Gesetz nennt sie nicht ausdrücklich; ob sie „Bauten“ nach § 2 Abs 1
  Z 1 sind oder unter die Nebenanlagen fallen (Garagen sind ausgenommen), ist offen. Antwort `none`.
* Solaranlagen: Das Modell liest „Solaranlagen“ als Photovoltaik- und Solarthermieanlagen; die
  Begriffsbestimmung wurde nicht abgefragt (Annahme). Modelliert ist die Anbringung an Bauten (Abs 4 Z 1
  lit a bis d, `pv_flachdach_randfaelle`); freistehende Anlagen mit 45-Grad-Linie und 200 m², die
  Kennzeichnung im Flächenwidmungsplan und das Erhaltungsgebot ergeben `none` oder fehlen.
* Gartenhaus außerhalb des Baulands (Abs 2 Z 1 „oder auf Grundstücken, für die eine gleiche Verwendung
  im Einzelfall zulässig ist“) und Nebenanlagen im Zubehör-Wohnungseigentum (lit c).
* Die Befreiung des § 2 Abs 3 Z 4 (Anlagen nach dem Landeselektrizitätsgesetz mit Sonderfläche) gilt
  nach ihrem Wortlaut nicht für Photovoltaik- und Windkraftanlagen („ausgenommen Photovoltaik- und
  Windkraftanlagen“); sie ändert daher das Ergebnis der freistehenden Photovoltaik im Schutzgebiet nicht.
* Die Anzeigepflicht nach § 3 betrifft Z 17, 17a und 24a, nicht die fünf Vorhaben.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 2 Sbg. BauPolG 1997 | `gartenhaus_frei_nur_wenn`, `pv_schutzgebiet_freistehend`, `einfriedung_randfaelle`

namespace AustrianLawLean.SbgBauPolG

open Grundlagen.Bauen

/-- § 2 Abs 2 Z 1: eingeschoßige Nebenanlage im Bauland bis 12 m² überdachter Fläche, 4 m Seitenlänge
    und 2,5 m höchstem Punkt, wenn die Freistellung für den Wohnbau noch nicht genutzt wurde. -/
def nebenanlageFrei (flaeche hoehe seite : Nat) (l : Lage) : Bool :=
  l.widmung.istBauland && l.eingeschossig && flaeche ≤ qm 12 && seite ≤ meter 4 && hoehe ≤ 250 &&
    !l.erleichterungSchonGenutzt

/-- § 2 Abs 2 Z 24: Einfriedung gegen öffentliche Verkehrsflächen im Bauland, Sockel höchstens 0,8 m,
    Gesamthöhe höchstens 1,5 m, der Teil über 0,8 m nicht als Mauer oder Holzwand ausgebildet. Das Gesetz
    beschränkt nur den Teil über 0,8 m: Eine Einfriedung bis 0,8 m Gesamthöhe hat keinen solchen Teil
    und darf auch gemauert sein. -/
def einfriedungOeffentlichFrei (hoehe sockel : Nat) (mauerartig : Bool) (l : Lage) : Bool :=
  l.widmung.istBauland && sockel ≤ 80 && hoehe ≤ 150 && !(mauerartig && 80 < hoehe)

/-- § 2 Abs 4 Z 1: Anlagen auf oder an Bauten. lit a in die Fläche eingefügt; lit b auf geneigten Dächern
    und lit d an Wänden, Balkongeländern oder Brüstungen höchstens 30 cm entfernt (`dachparallel`, außerhalb
    des Flachdachs); lit c auf Flachdächern mindestens 1 m vom aufgehenden Mauerwerk zurückversetzt und
    höchstens 1 m hoch. Dass lit d auch die Hauswand erfasst, ist eine Lesart. -/
def solarFrei (p : Photovoltaik) (l : Lage) : Bool :=
  l.eingefuegt ||
    (if l.aufFlachdach then decide (100 ≤ l.mauerabstand) && decide (p.hoehe ≤ 100) else p.dachparallel)

/-- Was verlangt das Salzburger Baupolizeigesetz 1997? `none`: nicht modelliert (etwa die Einfriedung gegen öffentliche
    Verkehrsflächen außerhalb des Baulands: Abs 2 Z 24 kennt dort Grundstücke mit gleicher Verwendung im
    Einzelfall, die das Modell nicht prüft). -/
def verfahren (v : Vorhaben) (l : Lage) : Option Verfahren :=
  match v with
  | .gartenhaus f h seite _ =>
      if !l.widmung.istBauland then none
      else some (if nebenanlageFrei f h seite l then .frei else .bewilligung)
  | .schwimmbecken .. => none
  | .photovoltaik p =>
      if p.aufBauwerk then
        (if !l.schutzzone && solarFrei p l then some .frei else none)
      else (if l.schutzzone then some .bewilligung else none)
  | .carport .. => none
  | .einfriedung h sockel m =>
      if l.gegenOeffentlicheFlaeche then
        if !l.widmung.istBauland then none
        else some (if einfriedungOeffentlichFrei h sockel m l then .frei else .bewilligung)
      else some (if m && meter 1 + 50 < h then .bewilligung else .frei)

/-- Randfälle beim Gartenhaus im Hausgarten (Seitenlänge 4 m): 12 m² und 2,5 m sind frei; 1 dm² mehr
    Fläche, 1 cm mehr Höhe, 1 cm mehr Seitenlänge oder eine schon genutzte Freistellung machen es
    bewilligungspflichtig. -/
theorem gartenhaus_randfaelle :
    verfahren (.gartenhaus (qm 12) 250 400 true) Lage.hausgarten = some .frei ∧
    verfahren (.gartenhaus (qm 12 + 1) 250 400 true) Lage.hausgarten = some .bewilligung ∧
    verfahren (.gartenhaus (qm 12) 251 400 true) Lage.hausgarten = some .bewilligung ∧
    verfahren (.gartenhaus (qm 12) 250 401 true) Lage.hausgarten = some .bewilligung ∧
    verfahren (.gartenhaus (qm 12) 250 400 true)
      { Lage.hausgarten with erleichterungSchonGenutzt := true } = some .bewilligung := by
  decide

/-- Ein Gartenhaus ist nur frei, wenn alle Bedingungen des § 2 Abs 2 Z 1 zugleich erfüllt sind (Bauland,
    12 m², 4 m Seitenlänge, 2,5 m Höhe, Freistellung noch nicht genutzt). -/
theorem gartenhaus_frei_nur_wenn (f h s : Nat) (d : Bool) (l : Lage)
    (hv : verfahren (.gartenhaus f h s d) l = some .frei) :
    l.widmung.istBauland = true ∧ l.eingeschossig = true ∧ f ≤ qm 12 ∧ s ≤ meter 4 ∧ h ≤ 250 ∧
      l.erleichterungSchonGenutzt = false := by
  simp only [verfahren, nebenanlageFrei] at hv
  by_cases hb : (!l.widmung.istBauland) = true
  · simp [hb] at hv
  · by_cases hn : (l.widmung.istBauland && l.eingeschossig && decide (f ≤ qm 12) && decide (s ≤ meter 4) &&
        decide (h ≤ 250) && !l.erleichterungSchonGenutzt) = true
    · simp only [Bool.and_eq_true, decide_eq_true_eq, Bool.not_eq_true'] at hn
      obtain ⟨⟨⟨⟨⟨h1, h0⟩, h2⟩, h3⟩, h4⟩, h5⟩ := hn
      exact ⟨h1, h0, h2, h3, h4, h5⟩
    · simp [hb, hn] at hv

/-- Photovoltaik im Schutzgebiet: freistehend bewilligungspflichtig, auf einem Bauwerk `none` (die
    Freistellung gilt nicht, aber ob § 2 Abs 1 Z 3 greift, ist offen); außerhalb des Schutzgebiets ist
    die dachparallele Anbringung frei. -/
theorem pv_schutzgebiet_freistehend :
    verfahren (.photovoltaik ⟨kilowatt 5, false, 200, false⟩)
      { Lage.hausgarten with schutzzone := true } = some .bewilligung ∧
    verfahren (.photovoltaik ⟨kilowatt 5, true, 100, true⟩)
      { Lage.hausgarten with schutzzone := true } = none ∧
    verfahren (.photovoltaik ⟨kilowatt 5, true, 100, true⟩) Lage.hausgarten = some .frei ∧
    verfahren (.photovoltaik ⟨kilowatt 5, true, 100, false⟩) Lage.hausgarten = none ∧
    verfahren (.photovoltaik ⟨kilowatt 5, false, 200, false⟩) Lage.hausgarten = none := by
  decide

/-- Flachdach (§ 2 Abs 4 Z 1 lit c): eine parallel aufliegende Anlage am Rand ist nicht frei; 1 m zurück
    und 1 m hoch ist frei, 99 cm Abstand oder 1,01 m Höhe nicht; eingefügt ist auch dort frei. -/
theorem pv_flachdach_randfaelle :
    verfahren (.photovoltaik ⟨kilowatt 5, true, 30, true⟩)
      { Lage.hausgarten with aufFlachdach := true, mauerabstand := 0 } = none ∧
    verfahren (.photovoltaik ⟨kilowatt 5, true, 100, false⟩)
      { Lage.hausgarten with aufFlachdach := true, mauerabstand := 100 } = some .frei ∧
    verfahren (.photovoltaik ⟨kilowatt 5, true, 100, false⟩)
      { Lage.hausgarten with aufFlachdach := true, mauerabstand := 99 } = none ∧
    verfahren (.photovoltaik ⟨kilowatt 5, true, 101, false⟩)
      { Lage.hausgarten with aufFlachdach := true, mauerabstand := 100 } = none ∧
    verfahren (.photovoltaik ⟨kilowatt 5, true, 101, false⟩)
      { Lage.hausgarten with aufFlachdach := true, eingefuegt := true } = some .frei := by
  decide

/-- Ein Gartenhaus mit Keller oder Obergeschoß ist keine eingeschoßige Nebenanlage. -/
theorem gartenhaus_eingeschossig :
    verfahren (.gartenhaus (qm 10) 250 400 true) { Lage.hausgarten with eingeschossig := false }
      = some .bewilligung := by
  decide

/-- Randfälle bei Einfriedungen gegen öffentliche Verkehrsflächen (Sockel 0,8 m): 1,5 m ohne Mauer
    frei, 1,51 m oder gemauert bewilligungspflichtig; gegen Nachbarn ein 2-m-Zaun frei, eine 1,5-m-Mauer
    frei, eine 1,51-m-Mauer bewilligungspflichtig. -/
theorem einfriedung_randfaelle :
    verfahren (.einfriedung 150 80 false)
      { Lage.hausgarten with gegenOeffentlicheFlaeche := true } = some .frei ∧
    verfahren (.einfriedung 151 80 false)
      { Lage.hausgarten with gegenOeffentlicheFlaeche := true } = some .bewilligung ∧
    verfahren (.einfriedung 150 80 true)
      { Lage.hausgarten with gegenOeffentlicheFlaeche := true } = some .bewilligung ∧
    verfahren (.einfriedung 80 80 true)
      { Lage.hausgarten with gegenOeffentlicheFlaeche := true } = some .frei ∧
    verfahren (.einfriedung 81 80 true)
      { Lage.hausgarten with gegenOeffentlicheFlaeche := true } = some .bewilligung ∧
    verfahren (.einfriedung 100 30 false)
      { Lage.hausgarten with gegenOeffentlicheFlaeche := true, widmung := .gruenland } = none ∧
    verfahren (.einfriedung 200 30 false) Lage.hausgarten = some .frei ∧
    verfahren (.einfriedung 150 30 true) Lage.hausgarten = some .frei ∧
    verfahren (.einfriedung 151 30 true) Lage.hausgarten = some .bewilligung := by
  decide

/-- Schwimmbecken und Carport sind nicht modelliert: `none`, nie „frei“. -/
theorem pool_carport_nicht_modelliert (a b c d : Nat) (l : Lage) (f h : Nat) :
    verfahren (.schwimmbecken a b c d) l = none ∧ verfahren (.carport f h) l = none := by
  simp [verfahren]

/-- Randfälle beim Sockel an der Verkehrsfläche: 80 cm frei, 81 cm bewilligungspflichtig. -/
theorem einfriedung_strassensockel_randfaelle :
    verfahren (.einfriedung 150 80 false) { Lage.hausgarten with gegenOeffentlicheFlaeche := true } = some .frei ∧
    verfahren (.einfriedung 150 81 false) { Lage.hausgarten with gegenOeffentlicheFlaeche := true } = some .bewilligung := by
  decide

end AustrianLawLean.SbgBauPolG
