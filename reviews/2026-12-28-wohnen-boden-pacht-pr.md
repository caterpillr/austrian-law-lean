# Landpachtgesetz und Startwohnungsgesetz (§ 5 Abs 4, § 13 Abs 2): unabhängige Gegenprüfung (28. 12. 2026)

Umfang: `AustrianLawLean/LPachtG/Kern.lean`, `AustrianLawLean/StartWG/Kern.lean`, `AustrianLawLean/Fragen/WohnenBoden.lean`.
Vorgehen: zuerst Gesetzestext, Fragen und Signaturen gelesen und die Antworten selbst bestimmt, dann mit dem Modell verglichen.
Rechtsprechungssuche zu ‚StartWG § 5‘ wiederholt (zwei Rechtssätze RS0072988 und RS0072992, Wortlaut stimmt), dazu eine Suche zum
Pachtzins (keine Rechtssätze). Nicht gebaut.

## Klasse 1: falsches Ergebnis

1. **Frage zu den Gerichtsgebühren antwortet verkehrt herum** (`Fragen/WohnenBoden.lean`, `frage_startwohnung_gebuehr`).
   Gefragt ist „Muss ich … Gerichtsgebühren zahlen?“, geantwortet „Ja, wenn die Eingabe … veranlasst ist und die Nutzfläche höchstens
   90 m² beträgt“. Unter diesen Bedingungen ist man nach § 13 Abs 2 gerade **befreit**. Der Satz `befreitNachAbs2 .ja 9000 = .ja` sagt
   „befreit“. Außerdem ist die „Eintragung des Mietvertrags“ ein Beispiel, bei dem die Veranlassung durch die Finanzierung des Objekts
   fraglich ist.
   *Kleinste Reparatur:* Frage „Bin ich bei einer durch die Finanzierung veranlassten Eingabe von den Gerichtsgebühren befreit?“,
   Antwort „Nach § 13 Abs 2 ja, wenn die Nutzfläche 90 m² nicht übersteigt; bei 90,01 m² nicht“; ‚Eintragung des Mietvertrags‘ streichen.

2. **§ 6 Abs 4: `offen`, wo der Text „unzulässig“ sagt** (`weitereVerlaengerung`, Zweig `zeitErreicht || befristet`).
   Die Nummern 1 und 2 sind Alternativen, wie die Aufzählung in § 6 Abs 2 (ebenfalls ohne Bindewort). Das zeigt § 17 Abs 1 Z 1: Für
   Altverträge entfällt neben Abs 3 auch Abs 4 Z 1, als Erleichterung für die Verlängerung. Wären die Nummern kumulativ, würde der Wegfall
   der Z 1 die Sperre auf unbefristete Altverträge **ausdehnen**. Beispiel: auf 48 Monate befristet, Richtpachtzeit 60 Monate, einmal
   verlängert: Modell `offen`, Text „weitere Verlängerung unzulässig“ (Z 1). Ebenso unbefristet mit erreichter Richtpachtzeit (Z 2).
   *Kleinste Reparatur:* `else if zeitErreicht || befristet then .nein else .ja` (der Zweig mit `&&` entfällt), die zwei Erwartungen in
   `weitere_und_zulaessig` auf `.nein`, Docstrings, Lesart und „Was modelliert ist“ anpassen. Wer die kumulative Lesart als vertretbar
   hält, muss das Gegenargument aus § 17 im Kopf nennen; dann ist es Klasse 2.

## Klasse 2: irreführende oder nicht gedeckte Prosa

3. **§ 6 Abs 2 Z 1 bis 5 als bloße ‚Regelbeispiele‘, die nichts entscheiden** (Kopf LPachtG, „Lesarten“; Docstring
   `verlaengerungZulaessig`). Der Text sagt „Die Interessen des Pächters überwiegen insbesondere dann nicht, wenn …“: Liegt einer der
   Fälle vor, überwiegen sie nicht, und Abs 1 ist nicht erfüllt. „insbesondere“ heißt nur, dass die Liste nicht abschließend ist. § 8 Abs 1
   nennt Z 4 und 5 selbst Gründe, die eine Verlängerung „ausschließen“; § 7 Abs 2 Z 2 und § 16 Abs 1 Z 1 setzen dasselbe voraus.
   *Reparatur:* Die Lesart durch einen Eintrag unter „Nicht modelliert“ ersetzen: „Z 1 bis 5 schließen das Überwiegen aus; das Modell
   hat dafür keine Eingabe, `offen` berücksichtigt sie nicht.“ Im Docstring ebenso.

4. **Weingartenfrage** (`frage_weingarten_gesperrt`): „Kann ich nach Ablauf einen Antrag auf Verlängerung stellen?“ Nach § 10 Abs 1 Z 1
   muss der Antrag spätestens zwei Monate **vor** dem Ablauf gestellt sein. Die zehn Jahre Richtpachtzeit gelten zudem nur für ein
   einzelnes Grundstück; bei einem Weinbaubetrieb sind es 15 Jahre, und eine Befristung auf zehn Jahre sperrt nicht.
   *Reparatur:* „Ich habe ein einzelnes Weingartengrundstück, ausdrücklich auf zehn Jahre befristet. Kann das Gericht die Pacht
   verlängern?“

5. **Falsche Fundstelle zur Landesgeltung** (Kopf StartWG, Quelle): § 8 Abs 1 bis 5 gelten nach der RIS-Anmerkung gemäß Art II Abs 1
   Z 6 BGBl. Nr. 640/1987 als Landesgesetz, nicht nach Art VII Abs 2 Z 5 BGBl. Nr. 685/1988.
   *Reparatur:* „§ 8 Abs 1 bis 5“ in die erste Aufzählung verschieben.

6. **§ 13 Abs 2 StartWG neben § 13 Abs 1 GGG nicht angesprochen** (Kopf StartWG). § 13 Abs 1 GGG (`NOR40023411`) erklärt aus
   sachlichen Gründen gewährte Befreiungen in gesetzlichen Vorschriften für unwirksam; die dort genannten Ausnahmen enthalten das
   Startwohnungsgesetz nicht. Ob § 13 Abs 2 als spätere Fassung vorgeht, wurde hier nicht geklärt. `befreitNachAbs2` und die Frage
   sagen „befreit“ ohne Vorbehalt.
   *Reparatur:* Kundmachungsstand des § 13 Abs 2 gegen § 13 Abs 1 GGG prüfen; bis dahin im Kopf („Nicht modelliert“) und in der Frage
   sagen, dass das Verhältnis zu § 13 GGG nicht geprüft ist.

## Klasse 3: Kleinigkeiten

7. `frage_pacht_zu_hoch` und `pachtzins_anpassung`: angemessener Zins 10 000 Euro über dem Ertrag von 9 000 Euro passt nicht zu § 4
   (Anteil am Ertrag). *Reparatur:* `angemessen` in diesem Beispiel unter den Ertrag setzen (etwa 600000).
8. Kopf LPachtG, Rechtsprechung: „Der Wortlaut des § 11 damals ist nicht geprüft.“ Der Entscheidungstext 7 Ob 565/76 gibt § 11 Abs 1
   wörtlich wieder, er stimmt mit dem heutigen überein. *Reparatur:* Satz entsprechend ersetzen.
9. Kopf LPachtG, Art 10 § 2: „ab 31. Dezember 2004“ statt „nach dem 31. Dezember 2004“.
10. Kopf LPachtG, Zählweise: „Eine Zählung in vollen Monaten ab dem Antragstag führte zu einem Tag später“ ist nicht nachvollziehbar
    und durch nichts gezeigt. *Reparatur:* Satz streichen.
11. Docstring `uneingeschraenkt`: „Vor dem Inkrafttreten … gilt die Fassung nicht; das Modell rechnet solche Fälle als Lesart“ ist
    unklar (Verträge von vor 1970 erfasst § 17). *Reparatur:* streichen.
12. `gilt` (StartWG): „ab 1. Juli 1982 `ja`“ betrifft das Gesetz, nicht die heutige Fassung von § 5 Abs 4 oder § 13 Abs 2. Im Docstring
    so sagen.
13. `frage_startwohnung_kuendigung`: auf „Wann kann ich kündigen?“ beginnt die Antwort mit „Ja“. *Reparatur:* „Bei wichtigem Grund zum
    Monatsletzten …“.
14. Kopf der Fragendatei nennt nur das Modul LPachtG; `StartWG.Kern` ergänzen.

## Ohne Befund

Richtpachtzeiten und Verlängerungsdauern (§§ 5, 7 Abs 1), Gleichheit in § 6 Abs 3, die Grenztage zum 31. März 2027 (30. 1. rechtzeitig,
31. 1. offen, 1. 2. verspätet), die 14-Tage-Frist, die Grenze „mehr als die Hälfte“, die Kündigungsenden (31. 5. → 31. 8., 30. 11. →
Ende Februar, 1. 6. → 30. 9.) und die Grenze von 90 m² stimmen mit den selbst bestimmten Antworten überein.

## Erledigung

| Fund | Erledigt |
|---|---|
| 1 | Frage zur Gebühr neu gestellt („Bin ich befreit?“), ohne Eintragung des Mietvertrags. |
| 2 | Ergebnis bleibt `offen` (offene Lesart); das Gegenargument aus § 17 Abs 1 Z 1 steht im Kopf. |
| 3 | `verlaengerungZulaessig` hat die Eingabe `grundAbs2`: Ein Fall des § 6 Abs 2 Z 1 bis 5 ergibt `nein`; Lesarten und Beispiele angepasst. |
| 4 | Frage zum Weingarten neu gefasst (einzelnes Grundstück, Antrag auf Verlängerung). |
| 5 | Kopf von StartWG: § 8 Abs 1 bis 5 ist Art II Abs 1 Z 6 BGBl. Nr. 640/1987 zugeordnet. |
| 6 | § 13 Abs 1 GGG (`NOR40023411`) im Kopf genannt; `befreitNachAbs2` hat die Eingabe `vorrangVorGGG`, die Frage antwortet „Offen“. |
| 8, 9, 10, 13, 14 | Behoben. |
| 7, 11, 12 | Kleinigkeiten ohne Wirkung auf ein Ergebnis, unverändert. |
