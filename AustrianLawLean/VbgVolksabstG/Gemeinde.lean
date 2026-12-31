import AustrianLawLean.VbgVolksabstG.Abstimmung

/-!
# Vorarlberger Landes-Volksabstimmungsgesetz: Volksbegehren und Volksabstimmung nach dem Gemeindegesetz

Keine Rechtsauskunft. Siehe README.

Quelle: RIS, Landes-Volksabstimmungsgesetz Vorarlberg (Gesetzesnummer 20000076), Gesamtfassung in Kraft am 29. Dezember 2026, abgerufen am
29. Dezember 2026, CC BY 4.0. Fassung: § 24 (`LVB40001060`), § 25 (`LVB40001061`), § 26 (`LVB40035775`), § 28 (`LVB40042147`),
§ 29 (`LVB40001065`), § 58 (`LVB40042394`), § 59 (`LVB40042395`), § 60 (`LVB40042396`), § 61 (`LVB40042397`), § 62 (`LVB40042398`),
§ 64 (`LVB40041157`), § 66 (`LVB40042399`), § 69a (`LVB40042401`).

Wortlaut (Auszug):

* § 25 Abs 1: „Gleichzeitig mit der Überreichung des Antrages nach § 24 ist ein Betrag von 360 Euro zu hinterlegen, widrigenfalls der Antrag als
  nicht eingebracht gilt.“
* § 26 Abs 1: „… spätestens innerhalb von vier Wochen nach Überreichung zu entscheiden.“
* § 28 Abs 6: „… ob das Volksbegehren von wenigstens 25 % der Stimmberechtigten der Gemeinde gestellt wurde.“
* § 29 Abs 2: „… spätestens innerhalb von drei Monaten nach Einlangen unter einem eigenen Tagesordnungspunkt behandelt wird.“
* § 59 Abs 1: „Gleichzeitig mit der Überreichung des Antrages nach § 58 ist ein Betrag von 360 Euro zu hinterlegen“.
* § 60 Abs 2: „… eine Frist von zehn Wochen festzusetzen …“; „Die Frist ist so festzusetzen, dass sie spätestens zwei Wochen nach der Entscheidung
  beginnt.“
* § 61 Abs 1: „a) für die ersten bis zu 1.500 Stimmberechtigten: 20 % davon;“, „b) für die nächsten bis zu 1.500 Stimmberechtigten: 15 % davon;“,
  „c) für die darüber hinausgehende Anzahl von Stimmberechtigten: 10 % davon.“
* § 61 Abs 3: „Sie sind nur gültig, wenn sie innerhalb der ersten acht Wochen der nach § 60 Abs. 2 festgesetzten Frist unterschrieben wurden.“
* § 62 Abs 2: „Der Bevollmächtigte kann innerhalb eines Monats nach der Verständigung neue Unterstützungserklärungen derselben Personen samt der
  Bestätigung des Bürgermeisters vorlegen.“
* § 62 Abs 5: „Die Abstimmung darf einmal auf die folgende Sitzung der Gemeindevertretung vertagt werden.“
* § 64 Abs 4: „Der Abstimmungstag ist auf einen Sonntag festzusetzen.“ „… darf kein längerer Zeitraum als zwölf Wochen liegen.“
* § 66 Abs 3: „… mindestens zwei Wochen vor dem Abstimmungstag jedem Stimmberechtigten zuzustellen.“
* § 69a Abs 1: „… bis zum zehnten Tag vor dem Tag der Abstimmung bei der Gemeindewahlbehörde beantragen, dass die Volksabstimmung nicht
  durchgeführt wird.“

## Geltungsbeginn

Die modellierten Fassungen der §§ 58 bis 62 und 64 gelten nach § 98 Abs 1 (LGBl. Nr. 5/2022) seit 1. Jänner 2022, § 28 und § 69a in der
heutigen Fassung seit 1. Juli 2022. Der Kundmachungstag des LGBl. Nr. 5/2022 ist nicht gelesen; deshalb antworten die `…Ab`-Funktionen erst ab dem
1. Juli 2022 (`fassungGemeinde`) und davor mit `none`. Die übrigen Funktionen rechnen für jedes Datum. Nach § 97 Abs 2 sind vor dem 1. Juli 2022
begonnene Kundmachungen nach altem Recht zu beenden; Kundmachungen sind hier nicht modelliert. Die Hemmung im Frühjahr 2020 betrifft keine
Verfahren nach diesen Fassungen.

## Lesarten

* **Fristen (§ 6 Abs 1 und 2, § 7):** Wie in `Abstimmung`: Der Tag des Ereignisses zählt nicht mit; ob das Ende an einem Sonntag oder dienstfreien
  Tag auf den nächsten Werktag rückt, sagt der Text für andere als Rechtsmittelfristen nicht, deshalb dazwischen `offen`. Bei Wochenfristen, die mit
  einem Beginntag laufen (zehn Wochen, acht Wochen), ist bis zum 69. beziehungsweise 55. Tag nach dem Beginn `ja`; ob sie erst am gleichnamigen
  Wochentag enden (§ 32 Abs 2 AVG, ein Tag später), ist offen.
  Maßgeblich ist der Tag des Einlangens (§ 6 Abs 1 Satz 2 rechnet den Postenlauf ein).
* **Zwei Wochen nach der Entscheidung (§ 60 Abs 2):** „spätestens zwei Wochen nach der Entscheidung“ sind 14 Tage danach.
* **§ 61 Abs 1:** Die Staffel ist als Grenzbetrag gelesen: Die 20 % gelten für die ersten 1 500, die 15 % für die nächsten 1 500, die 10 % für den
  Rest. Weil „mindestens“ eine Zahl an Personen verlangt, ist die erforderliche Zahl der aufgerundete Wert.
* **Rückwärtsfristen (§ 66 Abs 3, § 69a Abs 1):** Sie sind mit `Fristfunktion.rueckwaerts` gerechnet: Ist der letzte Tag dienstfrei, ist er samt
  den freien Tagen davor bis zum vorangehenden Werktag `offen`; der nächste Werktag ist keine Lesart.
* **Parteistellung (§ 60):** Der Rechtssatz des LVwG (unten) erging zu einer raumplanungsrechtlichen Frage (Flächenwidmung) und zur Fassung vor
  dem 1. Jänner 2022. Für andere Personen und Gegenstände ist `offen`.

## Rechtsprechung

* Landesverwaltungsgericht Vorarlberg, 21. Februar 2020, LVwG-375-1/2020-R11 (ECLI:AT:LVWGVO:2020:LVwG.375.1.2020.R11): In einem Verfahren über die
  Zulässigkeit eines Antrags auf Volksabstimmung nach dem Gemeindegesetz über raumplanungsrechtliche Regelungen »haben die Eigentümer der betroffenen
  Grundstücke keine Parteistellung«. Die Entscheidung erging zur damals geltenden Fassung des § 60 Abs 1.
* VfGH 6. Oktober 2020, G166/2020 ua (ECLI:AT:VFGH:2020:G166.2020): betrifft die Gemeindeebene (§§ 58 bis 64); die Entscheidung ist hier nicht
  im Volltext ausgewertet. Die §§ 58 bis 64 sind seit 1. Jänner 2022 neu gefasst, und § 63 ist nach der Anmerkung des RIS durch LGBl. Nr. 67/2020
  als verfassungswidrig aufgehoben.
* Abfragen (29. Dezember 2026): Norm ‚VAbstG Vlbg 1987‘ bei Vwgh 0, Lvwg 2, Vfgh 0, Justiz 0 Treffer.

## Befunde

* **Unterstützer bei der Volksabstimmung (§ 61 Abs 1):** Die Zahl ist gestaffelt: wenigstens 10 % und höchstens 20 %, aufgerundet auf ganze Personen, und sie
  sinkt nie, wenn die Zahl der Stimmberechtigten steigt (`vbgGem_unterstuetzer_grenzen`, `vbgGem_unterstuetzer_monoton`). Bei 1 500 Stimmberechtigten
  sind es 300, bei 3 000 sind es 525.
* **Ablehnung durch die Gemeindevertretung (§ 62 Abs 5):** Lehnt sie die Volksabstimmung ab, so findet statt ihrer eine Volksbefragung statt
  (§ 86 Abs 1 lit d); die Abstimmung darf nur einmal vertagt werden.
* **Zwölf Wochen (§ 64 Abs 4):** Die Frist läuft ab der Kenntnis des Bürgermeisters; 84 Tage sind erfüllt, der 85. Tag ist `offen`.

## Nicht modelliert

* § 24 (Inhalt und Form des Antrags), § 25 Abs 3 (Verfall), § 26 Abs 2 (Zusammenfassung mehrerer Anträge) und Abs 3 (Eintragungsfrist nach § 11,
  siehe `eintragungsfristZulaessig`), § 27 (Eintragungsverfahren),
  § 28 Abs 1 bis 5 und 7, § 29 Abs 1 Voraussetzung (Feststellung nach § 28 Abs 6) und Abs 3 (Anhörung).
* § 58 (Inhalt, Form und Zulässigkeit der Frage), § 59 Abs 3, § 60 Abs 3 (Veröffentlichung), § 61 Abs 2, Abs 4 (Bestätigung binnen zwei Wochen, lit b und c), Abs 5, § 62 Abs 1 Satz 3 (Entscheidung binnen zwei Wochen), Abs 3, 4 und
  Abs 5 Satz 1 und 2 (Tagesordnung, Anhörung).
* § 69a Abs 1 Voraussetzung der wesentlich geänderten Lage und Entscheidungsfrist von drei Tagen, § 64 Abs 1 (Anordnung binnen einer Woche; lit a: obligatorische Volksabstimmung nach dem Gemeindegesetz, nicht gelesen), Abs 2 und 3, Abs 5 nur als Eingabe
  `ausserordentlich`; § 65 (nicht in Kraft), § 66 Abs 1 und 2, §§ 67 bis 69.
* @nicht-modelliert 20000076/p28/abs1: Ermittlung der Summen aus Wählerkartei und Eintragungen (Zählvorgang).
* @nicht-modelliert 20000076/p28/abs2: Ungültigkeit von Eintragungen nach § 14 Abs 2 sinngemäß (nicht gelesen).
* @nicht-modelliert 20000076/p28/abs3: Versiegelung und Aufbewahrung der Eintragungen.
* @nicht-modelliert 20000076/p28/abs4: Einsicht des Bevollmächtigten.
* @nicht-modelliert 20000076/p28/abs5: Niederschrift.
* @nicht-modelliert 20000076/p28/abs6/satz1: Die Entscheidung selbst; gerechnet ist nur das Viertel (Satz 2).
* @nicht-modelliert 20000076/p28/abs7: Kundmachung der Entscheidung und Zustellung.
* @nicht-modelliert 20000076/p29/abs1: Weiterleitung an die Gemeindevertretung nach Feststellung.
* @nicht-modelliert 20000076/p29/abs3: Anhörungsrecht des Bevollmächtigten.
* @nicht-modelliert 20000076/p60/abs3: Veröffentlichung und Einsicht nach Zulassung.
* @nicht-modelliert 20000076/p61/abs2: Stimmberechtigung im Zeitpunkt der Entscheidung (Voraussetzung der gezählten Erklärungen).
* @nicht-modelliert 20000076/p61/abs5: Auskunft des Bürgermeisters.
* @nicht-modelliert 20000076/p62/abs3: Zustellung und Kundmachung des Bescheids.
* @nicht-modelliert 20000076/p62/abs4: Zusammenfassung gleichartiger Anträge.
* @nicht-modelliert 20000076/p64/abs1: Anordnung durch Verordnung binnen einer Woche.
* @nicht-modelliert 20000076/p64/abs2: Inhalt der Verordnung.
* @nicht-modelliert 20000076/p64/abs3: Unwesentliche Textänderungen.
* @nicht-modelliert 20000076/p25/abs3: Verfall der nicht zurückerstatteten Kaution.
* @nicht-modelliert 20000076/p59/abs3: Verfall wie bei § 25 Abs 3.
* @nicht-modelliert 20000076/p66/abs1: Stimmzettel und Abstimmungsverfahren.
* @nicht-modelliert 20000076/p66/abs2: Inhalt der Abstimmungsbroschüre.
* @nicht-modelliert 20000076/p69a/abs2/satz4: Fassungsvermerk (LGBl.), kein Normtext.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 25, 26, 28, 29, 59 bis 62, 64, 66, 69a Vbg LVolksabstG (Gemeindeebene), ein Rechtssatz des LVwG Vorarlberg | `vbgGem_unterstuetzer_monoton`, `vbgGem_fristen_grenze`, `vbgGem_absage_grenze`

namespace AustrianLawLean.VbgVolksabstG

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (Fristfunktion argKalender rechtzeitigMitOderOhneVerschiebung)

/-- Ab diesem Tag antworten die `…Ab`-Funktionen der Gemeindeebene (siehe Geltungsbeginn). -/
def fassungGemeinde : Datum := ⟨2022, 7, 1⟩

/-! ## Volksbegehren nach dem Gemeindegesetz -/

/-- § 25 Abs 1 und § 59 Abs 1: Kaution der Gemeindeebene in Euro.
    @key 20000076/p25/abs1
    @key 20000076/p59/abs1 -/
def kautionGemeinde : Nat := 360

/-- § 25 Abs 2: Rückerstattung beim Volksbegehren (der Verweis auf § 28 Abs 2 ist wörtlich übernommen, obwohl nach § 28 Abs 6
    entschieden wird): ganz, wenn ein Volksbegehren nach § 28 Abs 2 vorliegt (`vorliegt`) oder der Antrag
    zurückgezogen wird, halb bei Abweisung oder wenigstens der Hälfte der erforderlichen Eintragungen (`halbe`, aus `halbeErreicht`), sonst nichts.
    @key 20000076/p25/abs2 -/
def kautionErstattungGemeinde (vorliegt zurueckgezogen abgewiesen halbe : Bool) : Nat :=
  if vorliegt || zurueckgezogen then kautionGemeinde
  else if abgewiesen || halbe then kautionGemeinde / 2
  else 0

/-- § 28 Abs 6 Satz 2: wenigstens 25 % der Stimmberechtigten der Gemeinde.
    @key 20000076/p28/abs6/satz2 -/
def viertelErreicht (stimmberechtigte eintragungen : Nat) : Bool := decide (stimmberechtigte ≤ 4 * eintragungen)

/-- § 29 Abs 2 und § 89 Abs 5: Behandlung in der Gemeindevertretung innerhalb von drei Monaten nach dem Ereignis (Einlangen beziehungsweise
    Veröffentlichung), eine Frist des Organs.
    @key 20000076/p29/abs2 -/
def behandlungInDreiMonaten (ereignis behandlung : Datum) : Wertung :=
  AustrianLawLean.Grundlagen.GrundverkehrFrist.behoerdenfrist ereignis (Datum.plusMonate ereignis 3) behandlung

/-! ## Unterstützungserklärungen zur Volksabstimmung -/

/-- § 61 Abs 1: die Staffel in Hundertsteln einer Person (20 % der ersten 1 500, 15 % der nächsten 1 500, 10 % des Rests). -/
def unterstuetzerHundertstel (stimmberechtigte : Nat) : Nat :=
  20 * min stimmberechtigte 1500 + 15 * min (stimmberechtigte - 1500) 1500 + 10 * (stimmberechtigte - 3000)

/-- § 61 Abs 1: die erforderliche Zahl an Unterstützern, aufgerundet (Lesart „mindestens“).
    @key 20000076/p61/abs1 -/
def unterstuetzerErforderlich (stimmberechtigte : Nat) : Nat := (unterstuetzerHundertstel stimmberechtigte + 99) / 100

/-- § 61 Abs 1 und § 62 Abs 1: Genügt die Zahl der bestätigten Unterstützungserklärungen? -/
def unterstuetzungGenuegt (stimmberechtigte vorgelegt : Nat) : Bool := decide (unterstuetzerErforderlich stimmberechtigte ≤ vorgelegt)

/-- Die Zahl genügt genau dann, wenn sie die ungerundete Staffel erreicht. -/
theorem vbgGem_genuegt_gdw (n v : Nat) : unterstuetzungGenuegt n v = true ↔ unterstuetzerHundertstel n ≤ 100 * v := by
  unfold unterstuetzungGenuegt unterstuetzerErforderlich
  simp only [decide_eq_true_eq]
  omega

example : unterstuetzungGenuegt 2000 375 = true := (vbgGem_genuegt_gdw 2000 375).2 (by decide)

/-- § 61 Abs 1: Die erforderliche Zahl liegt zwischen 10 % und 20 % (aufgerundet) der Stimmberechtigten. -/
theorem vbgGem_unterstuetzer_grenzen (n : Nat) :
    n ≤ 10 * unterstuetzerErforderlich n ∧ 5 * unterstuetzerErforderlich n ≤ n + 4 := by
  unfold unterstuetzerErforderlich unterstuetzerHundertstel
  omega

example : 1234 ≤ 10 * unterstuetzerErforderlich 1234 := (vbgGem_unterstuetzer_grenzen 1234).1

/-- § 61 Abs 1: Mehr Stimmberechtigte verlangen nie weniger Unterstützer. -/
theorem vbgGem_unterstuetzer_monoton (n m : Nat) (h : n ≤ m) : unterstuetzerErforderlich n ≤ unterstuetzerErforderlich m := by
  unfold unterstuetzerErforderlich unterstuetzerHundertstel
  omega

example : unterstuetzerErforderlich 1500 ≤ unterstuetzerErforderlich 1501 := vbgGem_unterstuetzer_monoton 1500 1501 (by omega)

/-- § 61 Abs 1: Eine stimmberechtigte Person mehr verlangt höchstens eine Unterstützung mehr. -/
theorem vbgGem_unterstuetzer_schritt (n : Nat) : unterstuetzerErforderlich (n + 1) ≤ unterstuetzerErforderlich n + 1 := by
  unfold unterstuetzerErforderlich unterstuetzerHundertstel
  omega

example : unterstuetzerErforderlich 3001 ≤ unterstuetzerErforderlich 3000 + 1 := vbgGem_unterstuetzer_schritt 3000

/-- § 61 Abs 1: die Eckwerte der Staffel: 1 500 → 300, 3 000 → 525, 10 000 → 1 225, und die Aufrundung bei 1 501 (300,15 → 301). -/
theorem vbgGem_unterstuetzer_werte :
    unterstuetzerErforderlich 1500 = 300 ∧ unterstuetzerErforderlich 1501 = 301 ∧ unterstuetzerErforderlich 3000 = 525 ∧
      unterstuetzerErforderlich 10000 = 1225 ∧ unterstuetzerErforderlich 0 = 0 := by decide

/-- § 59 Abs 2 und § 69a Abs 2 Satz 2: Rückerstattung bei der Volksabstimmung: ganz, wenn die Gemeindewahlbehörde nach § 62 festgestellt hat,
    dass die erforderliche Zahl samt Bestätigung vorliegt (`festgestellt`; dazu zählen auch nach § 62 Abs 2 Satz 3 Nachgereichte), der Antrag
    zurückgezogen wird oder dem Antrag auf Absage nach § 69a stattgegeben wird (`abgesagt`), halb, wenn der Antrag für unzulässig erklärt wird oder
    innerhalb der Frist des § 60 Abs 2 wenigstens die Hälfte der erforderlichen Erklärungen vorgelegt wurde, sonst nichts. `vorgelegtInFrist` sind
    nur die innerhalb dieser Frist vorgelegten Erklärungen; sie tragen die volle Kaution nie. Ein für unzulässig erklärter Antrag, zu dem zugleich
    die erforderliche Zahl festgestellt oder eine Absage bewilligt wäre, ist eine widersprüchliche Eingabe (`none`).
    @key 20000076/p59/abs2
    @key 20000076/p69a/abs2/satz2 -/
def kautionErstattungAbstimmungGemeinde (stimmberechtigte vorgelegtInFrist : Nat) (festgestellt zurueckgezogen unzulaessig abgesagt : Bool) :
    Option Nat :=
  if unzulaessig && (festgestellt || abgesagt) then none
  else some (if festgestellt || zurueckgezogen || abgesagt then kautionGemeinde
    else if unzulaessig || halbeErreicht (unterstuetzerErforderlich stimmberechtigte) vorgelegtInFrist then kautionGemeinde / 2
    else 0)

/-- § 59 Abs 2 und 3: bei 2 000 Stimmberechtigten (375 erforderlich) gibt es mit 188 rechtzeitigen Erklärungen die Hälfte, mit 187 nichts. Die volle
    Kaution hängt an der Feststellung, nicht an der Zahl der rechtzeitigen. -/
theorem vbgGem_kaution_grenze :
    kautionErstattungAbstimmungGemeinde 2000 375 false false false false = some 180 ∧
      kautionErstattungAbstimmungGemeinde 2000 188 false false false false = some 180 ∧
      kautionErstattungAbstimmungGemeinde 2000 187 false false false false = some 0 ∧
      kautionErstattungAbstimmungGemeinde 2000 375 true false false false = some 360 ∧
      kautionErstattungAbstimmungGemeinde 2000 0 false true false false = some 360 ∧
      kautionErstattungAbstimmungGemeinde 2000 0 false false true false = some 180 ∧
      kautionErstattungAbstimmungGemeinde 2000 0 false false false true = some 360 := by decide

/-- § 62 Abs 2 Satz 3 mit § 59 Abs 2: 2 000 Stimmberechtigte, 371 gültige Erklärungen in der Frist, 5 nachgereicht: Stellt die Gemeindewahlbehörde
    nach § 62 fest, dass die 375 vorliegen, gibt es die ganze Kaution (360 Euro), ohne Feststellung die Hälfte. -/
theorem vbgGem_kaution_nachreichung :
    kautionErstattungAbstimmungGemeinde 2000 371 true false false false = some 360 ∧
      kautionErstattungAbstimmungGemeinde 2000 371 false false false false = some 180 := by decide

/-- Unzulässig und zugleich festgestellt oder abgesagt: keine Antwort; unzulässig und zurückgezogen: die ganze Kaution. -/
theorem vbgGem_kaution_widerspruch :
    kautionErstattungAbstimmungGemeinde 2000 375 true false true false = none ∧
      kautionErstattungAbstimmungGemeinde 2000 375 false false true true = none ∧
      kautionErstattungAbstimmungGemeinde 2000 0 false true true false = some 360 := by decide

/-! ## Fristen der Unterstützungserklärungen -/

/-- § 60 Abs 2 Satz 2: Die Zehn-Wochen-Frist beginnt spätestens zwei Wochen nach der Entscheidung und nicht vor ihr.
    @key 20000076/p60/abs2 -/
def beginnUnterstuetzungZulaessig (entscheidung beginn : Datum) : Wertung :=
  if Datum.lt beginn entscheidung then .nein
  else AustrianLawLean.Grundlagen.GrundverkehrFrist.behoerdenfrist entscheidung (Datum.plusTage entscheidung 14) beginn

/-- Frist nach Wochen ab einem Beginntag: Bis `sicher` Tage nach dem Beginn ist es jedenfalls rechtzeitig. § 32 Abs 2 AVG ließe eine Wochenfrist
    wörtlich am gleichnamigen Wochentag enden, also einen Tag später; von diesem Tag (samt Verschiebung) ist `offen`. Vor dem Beginn `nein`. -/
def wochenfrist (beginn tag : Datum) (sicher : Nat) : Wertung :=
  if Datum.lt tag beginn then .nein
  else if Datum.le tag (Datum.plusTage beginn sicher) then .ja
  else match rechtzeitigMitOderOhneVerschiebung (Datum.plusTage beginn (sicher + 1)) tag with
    | .nein => .nein
    | _ => .offen

/-- § 60 Abs 2 und § 62 Abs 1: Die Vorlage der Erklärungen samt Bestätigung erfolgt innerhalb von zehn Wochen ab Fristbeginn (sicher bis zum 69.,
    `offen` am 70. Tag nach dem Beginn).
    @key 20000076/p62/abs1/satz1 -/
def vorlageRechtzeitig (beginn vorlage : Datum) : Wertung := wochenfrist beginn vorlage 69

/-- § 61 Abs 3: Eine Erklärung zählt nur, wenn sie innerhalb der ersten acht Wochen der Frist unterschrieben wurde (sicher bis zum 55., `offen` am
    56. Tag nach dem Beginn).
    @key 20000076/p61/abs3 -/
def unterschriftGueltig (beginn unterschrift : Datum) : Wertung := wochenfrist beginn unterschrift 55

/-- § 61 Abs 4 lit a: Die Bestätigung setzt voraus, dass die Erklärung während der ersten acht Wochen eingelangt ist.
    @key 20000076/p61/abs4 -/
def einlangenRechtzeitig (beginn einlangen : Datum) : Wertung := wochenfrist beginn einlangen 55

/-- § 62 Abs 2 Satz 3: neue Erklärungen derselben Personen innerhalb eines Monats nach der Verständigung über die Ungültigkeit.
    @key 20000076/p62/abs2/satz3 -/
def nachreichungRechtzeitig (verstaendigung vorlage : Datum) : Wertung :=
  if Datum.lt vorlage verstaendigung then .nein
  else rechtzeitigMitOderOhneVerschiebung (Datum.plusMonate verstaendigung 1) vorlage

/-- § 62 Abs 1 und 2: Feststellung, wenn die Zahl erreicht ist und rechtzeitig vorgelegt wurde. `vorlage` ist der Tag der ersten Vorlage;
    `vorgelegt` zählt alle gültigen Erklärungen samt rechtzeitig nachgereichter. Fehlt die Zahl, weil Erklärungen ungültig sind, und
    ist die Nachreichung des Abs 2 noch möglich (`nachreichungMoeglich`), ist `offen`; die Frist der Nachreichung läuft ab der
    Verständigung und kann nach den zehn Wochen enden (`nachreichungRechtzeitig`). Sonst ist der Antrag abzuweisen (`nein`).
    @key 20000076/p62/abs1
    @key 20000076/p62/abs2 -/
def durchfuehrungFestzustellen (stimmberechtigte vorgelegt : Nat) (beginn vorlage : Datum) (nachreichungMoeglich : Bool) : Wertung :=
  if !unterstuetzungGenuegt stimmberechtigte vorgelegt && nachreichungMoeglich then .offen
  else Wertung.und (Wertung.ofBool (unterstuetzungGenuegt stimmberechtigte vorgelegt)) (vorlageRechtzeitig beginn vorlage)

/-- § 60 Abs 2 Satz 2: Entscheidung am 1. März 2027; die Frist beginnt spätestens am 15. März 2027. -/
theorem vbgGem_beginn_grenze :
    beginnUnterstuetzungZulaessig ⟨2027, 3, 1⟩ ⟨2027, 3, 15⟩ = .ja ∧ beginnUnterstuetzungZulaessig ⟨2027, 3, 1⟩ ⟨2027, 3, 16⟩ = .nein ∧
      beginnUnterstuetzungZulaessig ⟨2027, 3, 1⟩ ⟨2027, 2, 28⟩ = .nein := by decide +kernel

/-- § 60 Abs 2, § 61 Abs 3: Beginn Montag 8. März 2027. Unterschrift bis Sonntag 2. Mai (55. Tag) `ja`, Montag 3. Mai `offen`, ab Dienstag `nein`.
    Vorlage bis Sonntag 16. Mai (69. Tag) `ja`; der 17. Mai ist Pfingstmontag, deshalb bis 18. Mai `offen`. -/
theorem vbgGem_fristen_grenze :
    unterschriftGueltig ⟨2027, 3, 8⟩ ⟨2027, 5, 2⟩ = .ja ∧ unterschriftGueltig ⟨2027, 3, 8⟩ ⟨2027, 5, 3⟩ = .offen ∧
      unterschriftGueltig ⟨2027, 3, 8⟩ ⟨2027, 5, 4⟩ = .nein ∧ unterschriftGueltig ⟨2027, 3, 8⟩ ⟨2027, 3, 7⟩ = .nein ∧
      einlangenRechtzeitig ⟨2027, 3, 8⟩ ⟨2027, 5, 4⟩ = .nein ∧ vorlageRechtzeitig ⟨2027, 3, 8⟩ ⟨2027, 5, 16⟩ = .ja ∧
      vorlageRechtzeitig ⟨2027, 3, 8⟩ ⟨2027, 5, 18⟩ = .offen ∧ vorlageRechtzeitig ⟨2027, 3, 8⟩ ⟨2027, 5, 19⟩ = .nein := by decide +kernel

/-- § 62 Abs 2: Verständigung am 1. März 2027: neue Erklärungen bis 1. April, am 2. April nicht mehr. -/
theorem vbgGem_nachreichung_grenze :
    nachreichungRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 4, 1⟩ = .ja ∧ nachreichungRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 4, 2⟩ = .nein := by decide +kernel

/-- § 62 Abs 1 und 2: Zu wenige Erklärungen ohne Nachreichung oder zu späte Vorlage führen zur Abweisung (`nein`); läuft die Nachreichung, ist
    `offen`. -/
theorem vbgGem_durchfuehrung :
    durchfuehrungFestzustellen 2000 375 ⟨2027, 3, 8⟩ ⟨2027, 5, 10⟩ false = .ja ∧
      durchfuehrungFestzustellen 2000 374 ⟨2027, 3, 8⟩ ⟨2027, 5, 10⟩ false = .nein ∧
      durchfuehrungFestzustellen 2000 374 ⟨2027, 3, 8⟩ ⟨2027, 5, 10⟩ true = .offen ∧
      durchfuehrungFestzustellen 2000 374 ⟨2027, 3, 8⟩ ⟨2027, 6, 1⟩ true = .offen ∧
      durchfuehrungFestzustellen 2000 375 ⟨2027, 3, 8⟩ ⟨2027, 6, 1⟩ false = .nein := by decide +kernel

/-! ## Gemeindevertretung und Abstimmung -/

/-- § 62 Abs 5: Beschlüsse der Gemeindevertretung über die Durchführung. -/
inductive GvBeschluss where
  | durchfuehren
  | ablehnen
  | vertagen
  deriving DecidableEq, Repr

/-- § 62 Abs 5: die Folge des Beschlusses. -/
inductive GvFolge where
  /-- Der Bürgermeister ordnet die Volksabstimmung an (§ 64 Abs 1 lit b). -/
  | volksabstimmungAnzuordnen
  /-- Statt der Volksabstimmung findet eine Volksbefragung statt (§ 86 Abs 1 lit d); die Ablehnung ist zu begründen und zu veröffentlichen. -/
  | volksbefragungStattdessen
  /-- Die Abstimmung wird auf die folgende Sitzung vertagt. -/
  | naechsteSitzung
  /-- Ein zweites Vertagen erlaubt der Text nicht. -/
  | vertagungUnzulaessig
  deriving DecidableEq, Repr

/-- § 62 Abs 5: Folge des Beschlusses; `schonVertagt`, wenn die Sache schon einmal vertagt wurde.
    @key 20000076/p62/abs5 -/
def gvFolge (schonVertagt : Bool) : GvBeschluss → GvFolge
  | .durchfuehren => .volksabstimmungAnzuordnen
  | .ablehnen => .volksbefragungStattdessen
  | .vertagen => if schonVertagt then .vertagungUnzulaessig else .naechsteSitzung

/-- Ausgewiesene Entfaltung von `gvFolge`. § 62 Abs 5: Vertagt wird höchstens einmal; bei Ablehnung tritt immer die Volksbefragung an die Stelle, auch nach Vertagung. -/
theorem vbgGem_vertagung :
    gvFolge false .vertagen = .naechsteSitzung ∧ gvFolge true .vertagen = .vertagungUnzulaessig ∧
      (∀ v, gvFolge v .ablehnen = .volksbefragungStattdessen) ∧ (∀ v, gvFolge v .durchfuehren = .volksabstimmungAnzuordnen) :=
  ⟨rfl, rfl, fun _ => rfl, fun _ => rfl⟩

/-- § 64 Abs 4 bis 6: Der Abstimmungstag ist ein Sonntag, nicht vor der Kenntnis des Bürgermeisters vom Beschluss und höchstens 84 Tage danach, am
    85. Tag `offen`; nicht am Tag einer Wahl zu einem allgemeinen Vertretungskörper oder zum Europäischen Parlament (`wahltag`). Bei
    außerordentlichen Verhältnissen (Abs 5, `ausserordentlich` nicht `.nein`) ist die Grenze offen.
    @key 20000076/p64/abs4
    @key 20000076/p64/abs5
    @key 20000076/p64/abs6 -/
def abstimmungstagGemeinde (kenntnis tag : Datum) (wahltag ausserordentlich : Wertung) : Wertung :=
  let sonntag := Wertung.ofBool (decide (tag.wochentag = 6))
  let imRahmen : Wertung :=
    if !Datum.le kenntnis tag then .nein
    else if Datum.le tag (Datum.plusTage kenntnis 84) then .ja
    else if decide (tag = Datum.plusTage kenntnis 85) then .offen
    else .nein
  match ausserordentlich with
  | .nein => Wertung.und sonntag (Wertung.und imRahmen (Wertung.nicht wahltag))
  | _ => Wertung.und (Wertung.und sonntag (Wertung.nicht wahltag))
      (if !Datum.le kenntnis tag then .nein else Wertung.oder imRahmen .offen)

/-- § 64 Abs 4: Kenntnis am Sonntag 3. Jänner 2027: Sonntag 28. März (84. Tag) zulässig, Sonntag 4. April (91. Tag) nicht. -/
theorem vbgGem_abstimmungstag_grenze :
    abstimmungstagGemeinde ⟨2027, 1, 3⟩ ⟨2027, 3, 28⟩ .nein .nein = .ja ∧ abstimmungstagGemeinde ⟨2027, 1, 3⟩ ⟨2027, 4, 4⟩ .nein .nein = .nein ∧
      abstimmungstagGemeinde ⟨2027, 1, 2⟩ ⟨2027, 3, 28⟩ .nein .nein = .offen ∧ abstimmungstagGemeinde ⟨2027, 1, 3⟩ ⟨2027, 4, 4⟩ .nein .ja = .offen ∧
      abstimmungstagGemeinde ⟨2027, 1, 3⟩ ⟨2027, 3, 28⟩ .ja .nein = .nein ∧ abstimmungstagGemeinde ⟨2027, 1, 3⟩ ⟨2027, 3, 27⟩ .nein .nein = .nein := by
  decide +kernel

/-- § 66 Abs 3 (auch § 87 Abs 3, Volksbefragung): Die Abstimmungsbroschüre ist mindestens zwei Wochen vor dem Abstimmungstag zuzustellen. Die
    Frist ist zurückberechnet (`Fristfunktion.rueckwaerts`; vor 2000 `offen`, weil die Tageszählung dort nicht gilt): Weil der 14. Tag davor ein Sonntag ist, ist zwischen dem Freitag davor und ihm `offen`.
    @key 20000076/p66/abs3 -/
def broschuereRechtzeitig (abstimmung zustellung : Datum) : Wertung :=
  if Datum.lt abstimmung ⟨2000, 1, 1⟩ then .offen
  else (Fristfunktion.rueckwaerts.ende argKalender (abstimmung.toTag - 14)).rechtzeitig zustellung.toTag

/-- § 66 Abs 3: Abstimmungstag Sonntag 28. März 2027: Zustellung bis Freitag 12. März `ja`, Samstag und Sonntag `offen`, ab Montag `nein`. -/
theorem vbgGem_broschuere_grenze :
    broschuereRechtzeitig ⟨2027, 3, 28⟩ ⟨2027, 3, 12⟩ = .ja ∧ broschuereRechtzeitig ⟨2027, 3, 28⟩ ⟨2027, 3, 14⟩ = .offen ∧
      broschuereRechtzeitig ⟨2027, 3, 28⟩ ⟨2027, 3, 15⟩ = .nein := by decide +kernel

/-- § 69a Abs 1: Antrag auf Absage wegen wesentlich geänderter Sach- oder Rechtslage bis zum zehnten Tag vor der Abstimmung; zurückberechnet
    (`Fristfunktion.rueckwaerts`; vor 2000 `offen`): Ist der zehnte Tag davor dienstfrei, ist er `offen`, und später ist es zu spät.
    @key 20000076/p69a/abs1 -/
def absageAntragRechtzeitig (abstimmung antrag : Datum) : Wertung :=
  if Datum.lt abstimmung ⟨2000, 1, 1⟩ then .offen
  else (Fristfunktion.rueckwaerts.ende argKalender (abstimmung.toTag - 10)).rechtzeitig antrag.toTag

/-- § 69a Abs 1: Abstimmungstag Sonntag 28. März 2027: Antrag bis Donnerstag 18. März `ja`, am Freitag `nein`. Abstimmungstag 6. Juni 2027: Der
    zehnte Tag davor ist Fronleichnam (27. Mai); am Mittwoch `ja`, am Feiertag `offen`, am Freitag `nein`. -/
theorem vbgGem_absage_grenze :
    absageAntragRechtzeitig ⟨2027, 3, 28⟩ ⟨2027, 3, 18⟩ = .ja ∧ absageAntragRechtzeitig ⟨2027, 3, 28⟩ ⟨2027, 3, 19⟩ = .nein ∧
      absageAntragRechtzeitig ⟨2027, 6, 6⟩ ⟨2027, 5, 26⟩ = .ja ∧ absageAntragRechtzeitig ⟨2027, 6, 6⟩ ⟨2027, 5, 27⟩ = .offen ∧
      absageAntragRechtzeitig ⟨2027, 6, 6⟩ ⟨2027, 5, 28⟩ = .nein := by
  decide +kernel

/-- Was nach der Entscheidung über den Antrag auf Absage geschieht. -/
inductive AbsageFolge where
  /-- Keine weiteren Verfahrensschritte nach den §§ 61 bis 69. -/
  | keineWeiterenSchritte
  /-- Keine weiteren Schritte, und der Bürgermeister sagt die schon mit Verordnung angeordnete Abstimmung mit Verordnung ab. -/
  | absageDurchVerordnung
  /-- Der Antrag wurde nicht bewilligt: Für diesen Fall ordnet § 69a Abs 2 nichts an. -/
  | nichtGeregelt
  deriving DecidableEq, Repr

/-- § 69a Abs 2 Satz 1 und 3: Wird dem Antrag auf Absage stattgegeben, finden keine weiteren Verfahrensschritte nach den §§ 61 bis 69 statt; war die
    Abstimmung schon mit Verordnung nach § 64 angeordnet (`angeordnet`), hat der Bürgermeister sie unverzüglich mit Verordnung abzusagen. (Die
    Rückerstattung der Kaution, Satz 2, rechnet `kautionErstattungAbstimmungGemeinde`.)
    @key 20000076/p69a/abs2/satz1
    @key 20000076/p69a/abs2/satz3 -/
def absageFolge (stattgegeben angeordnet : Bool) : AbsageFolge :=
  if !stattgegeben then .nichtGeregelt
  else if angeordnet then .absageDurchVerordnung
  else .keineWeiterenSchritte

/-- § 69a Abs 2: nach bewilligtem Antrag nichts mehr, bei schon angeordneter Abstimmung zusätzlich die Absage; ohne Bewilligung schweigt der Absatz. -/
theorem vbgGem_absage_folge :
    absageFolge true false = .keineWeiterenSchritte ∧ absageFolge true true = .absageDurchVerordnung ∧
      absageFolge false false = .nichtGeregelt ∧ absageFolge false true = .nichtGeregelt := by decide

/-! ## Parteistellung im Zulässigkeitsverfahren -/

/-- Personen rund um einen Antrag auf Volksabstimmung nach dem Gemeindegesetz. -/
inductive Beteiligter where
  | bevollmaechtigter
  /-- Eigentümer eines Grundstücks, das eine raumplanungsrechtliche Frage (Flächenwidmung) betrifft. -/
  | eigentuemerBeiWidmungsfrage
  | sonstige
  deriving DecidableEq, Repr

/-- § 60 Abs 1: Grundstückseigentümer bei einer Widmungsfrage haben nach dem Rechtssatz zu LVwG-375-1/2020-R11 keine Parteistellung. Für den
    Bevollmächtigten stützt sich `ja` auf § 60 Abs 1 (Zustellung des Bescheids an ihn) und die Begründung der Entscheidung, nicht auf den
    Rechtssatz; für andere ist es offen.
    @key 20000076/p60/abs1 -/
def parteistellungZulaessigkeit : Beteiligter → Wertung
  | .bevollmaechtigter => .ja
  | .eigentuemerBeiWidmungsfrage => .nein
  | .sonstige => .offen

/-- **Rechtsprechungssatz** (LVwG-375-1/2020-R11, ECLI:AT:LVWGVO:2020:LVwG.375.1.2020.R11): Betroffene Grundeigentümer sind trotz der Wirkung auf
    ihr Grundstück keine Parteien. Der Wortlaut des § 60 sagt über Eigentümer nichts. -/
theorem vbgGem_eigentuemer_keine_partei :
    parteistellungZulaessigkeit .eigentuemerBeiWidmungsfrage = .nein ∧ parteistellungZulaessigkeit .bevollmaechtigter = .ja ∧
      parteistellungZulaessigkeit .sonstige = .offen := by decide

/-! ## Fassungsgrenze -/

/-- § 61 Abs 1 in der Fassung seit 1. Jänner 2022 (ab `fassungGemeinde`). -/
def unterstuetzerErforderlichAb (stichtag : Datum) (stimmberechtigte : Nat) : Option Nat :=
  mitFassung fassungGemeinde stichtag (unterstuetzerErforderlich stimmberechtigte)

/-- § 62 Abs 5 ab `fassungGemeinde`. -/
def gvFolgeAb (stichtag : Datum) (schonVertagt : Bool) (b : GvBeschluss) : Option GvFolge :=
  mitFassung fassungGemeinde stichtag (gvFolge schonVertagt b)

/-- § 64 Abs 4 ab `fassungGemeinde`. -/
def abstimmungstagGemeindeAb (stichtag kenntnis tag : Datum) (wahltag ausserordentlich : Wertung) : Option Wertung :=
  mitFassung fassungGemeinde stichtag (abstimmungstagGemeinde kenntnis tag wahltag ausserordentlich)

/-- Vor dem 1. Juli 2022 gibt die Fassungsfunktion keine Antwort. -/
theorem vbgGem_fassung_grenze :
    unterstuetzerErforderlichAb ⟨2022, 6, 30⟩ 2000 = none ∧ unterstuetzerErforderlichAb ⟨2022, 7, 1⟩ 2000 = some 375 ∧
      gvFolgeAb ⟨2022, 6, 30⟩ false .ablehnen = none := by decide +kernel

/-- § 25 Abs 2: Kaution 360 Euro, ganz bei Volksbegehren oder Rückzug, halb bei Abweisung oder halber Eintragung. -/
theorem vbgGem_begehren_kaution :
    kautionErstattungGemeinde true false false false = 360 ∧ kautionErstattungGemeinde false true false false = 360 ∧
      kautionErstattungGemeinde false false true false = 180 ∧ kautionErstattungGemeinde false false false true = 180 ∧
      kautionErstattungGemeinde false false false false = 0 := by decide

/-- § 28 Abs 6: bei 1 000 Stimmberechtigten sind 250 Eintragungen ein Viertel, 249 nicht. -/
theorem vbgGem_viertel_grenze : viertelErreicht 1000 250 = true ∧ viertelErreicht 1000 249 = false := by decide

/-- § 29 Abs 2: Einlangen am 1. März 2027: Behandlung bis 1. Juni, am 2. Juni nicht mehr. -/
theorem vbgGem_behandlung_grenze :
    behandlungInDreiMonaten ⟨2027, 3, 1⟩ ⟨2027, 6, 1⟩ = .ja ∧ behandlungInDreiMonaten ⟨2027, 3, 1⟩ ⟨2027, 6, 2⟩ = .nein := by decide +kernel

/-- § 26 Abs 1 und § 60 Abs 1: Entscheidung innerhalb von vier Wochen (Antrag am 1. März 2027). Das rechnerische Ende, der 29. März 2027, ist
    Ostermontag; am folgenden Dienstag ist deshalb `offen`, am Mittwoch `nein`. -/
example : entscheidungInnerhalb ⟨2027, 3, 1⟩ ⟨2027, 3, 29⟩ 28 = .ja ∧ entscheidungInnerhalb ⟨2027, 3, 1⟩ ⟨2027, 3, 30⟩ 28 = .offen ∧
    entscheidungInnerhalb ⟨2027, 3, 1⟩ ⟨2027, 3, 31⟩ 28 = .nein := by
  decide +kernel

end AustrianLawLean.VbgVolksabstG
