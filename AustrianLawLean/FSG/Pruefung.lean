import AustrianLawLean.FSG.Klassen
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum

/-!
# Fachliche Befähigung, Fahrprüfung und vorläufiger Führerschein (FSG §§ 10, 11, 12, 13)

Fassung: RIS, geltende Fassung am 10. Dezember 2026, CC BY 4.0. Führerscheingesetz, Gesetzesnummer 10012723: § 10 `NOR40172239`, § 11 `NOR40277401`, § 12 `NOR40277338`, § 13 `NOR40277339`.

§ 10 Abs 2 FSG: „Kandidaten sind zur theoretischen Fahrprüfung gemäß § 11 Abs. 2 nur zuzulassen, wenn sie 1. verkehrszuverlässig sind, 2. gesundheitlich geeignet sind und 3. die theoretische Ausbildung im
Rahmen einer Fahrschule absolviert haben. […] Zur praktischen Fahrprüfung sind Kandidaten nur zuzulassen, wenn sie den Nachweis gemäß § 3 Abs. 1 Z 5 und den Nachweis über die Absolvierung der gesamten jeweils
erforderlichen Ausbildung in der Fahrschule erbracht haben, wobei diese Ausbildung vor nicht länger als 18 Monaten abgeschlossen worden sein darf.“

§ 10 Abs 4 Sätze 1 und 2: „Der Nachweis der in Abs. 2 genannten Schulung entfällt ferner für Personen, deren Lenkberechtigung erloschen ist. Die Behörde hat außerdem bei Personen, deren Lenkberechtigung durch
Fristablauf oder Verzicht erloschen ist, von der Einholung eines Gutachtens über die fachliche Befähigung abzusehen, wenn 1. der Antrag auf Erteilung einer neuen Lenkberechtigung innerhalb von 18 Monaten seit dem
Erlöschen der Lenkberechtigung gestellt wurde, 2. die Lenkberechtigung für die gleiche Klasse von Kraftfahrzeugen beantragt wurde und 3. anzunehmen ist, dass der Antragsteller die fachliche Befähigung zum Lenken
von Kraftfahrzeugen noch besitzt.“

§ 11 Abs 3 Satz 1: „Die praktische Prüfung darf erst abgenommen werden, wenn die theoretische Prüfung mit Erfolg abgelegt worden ist.“

§ 11 Abs 4 Z 3 (Auszug): „Die praktische Prüfung hat zu umfassen: […] 3. eine Prüfungsfahrt auch auf Straßen mit starkem Verkehr von mindestens 25 Minuten für die Klassen A1, A2, A, B und BE und von mindestens
45 Minuten für die Klassen C(C1), CE(C1E), D(D1), DE(D1E).“

§ 11 Abs 4a Sätze 1 und 3: „Kandidaten für die Fahrprüfung für die Klasse C(C1) und/oder D(D1), die die Grundqualifikation gemäß § 19a Abs. 1 Güterbeförderungsgesetz 1995 […] erwerben wollen, können beantragen,
dass die in Abs. 4 Z 3 genannte Prüfungsfahrt um 45 Minuten auf insgesamt mindestens 90 Minuten ausgedehnt wird. […] Dabei gelten die ersten 45 Minuten dieser Prüfungsfahrt als die in Abs. 4 Z 3 genannte
Prüfungsfahrt für die Erteilung der Lenkberechtigung der jeweiligen Klasse und ist auch gesondert zu beurteilen.“

§ 11 Abs 6: „Wurde einer der beiden Prüfungsteile nicht bestanden, so darf dieser nicht vor Ablauf von zwölf Tagen wiederholt werden. Die theoretische Prüfung ist jedenfalls neuerlich abzulegen, wenn die
praktische Prüfung nicht innerhalb von 18 Monaten nach Bestehen der theoretischen Prüfung bestanden wurde. Kandidaten, die im Rahmen der theoretischen Fahrprüfung 1. unerlaubte technische Hilfsmittel
verwenden oder verwendet haben und 2. sich dabei der Unterstützung durch andere nicht im Prüfungsraum befindlicher Personen bedienen und 3. deren theoretische Fahrprüfung aus diesem Grund abgebrochen
und/oder negativ bewertet wurde, dürfen diese Prüfung nicht vor Ablauf von 18 Monaten wiederholen. […]“

§ 12 Abs 2: „Die Prüfung von Bewerbern um eine Lenkberechtigung, ausgenommen für die Klassen A1, A2, A und F, ist auf Fahrzeugen der angestrebten Klasse abzunehmen, die 1. den Bestimmungen des § 112 Abs. 3
KFG 1967 über Schulfahrzeuge entsprechen und nicht auch in eine andere Klasse fallen, 2. zur Verwendung im Rahmen von Übungsfahrten (§ 122 KFG 1967) oder Ausbildungsfahrten (§ 19 FSG) bestimmt waren. Die
Prüfung für die Klasse C1 kann auch auf einem Kraftfahrzeug der Klasse C und die Prüfung für die Klasse D1 kann auch auf einem Kraftfahrzeug der Klasse D abgelegt werden.“

§ 13 Abs 1 FSG: „Mit der erfolgreichen Absolvierung der praktischen Fahrprüfung gilt die Lenkberechtigung unbeschadet der Bestimmungen des Abs. 7, des § 18 Abs. 2 fünfter Satz, der § 18a Abs. 1 und 2 jeweils
vorletzter Satz und des § 20 Abs. 1 letzter Satz unter den gemäß § 5 Abs. 5 jeweils festgesetzten Befristungen, Beschränkungen oder Auflagen als erteilt. Nach der Fahrprüfung hat der Fahrprüfer dem Kandidaten
den vorläufigen Führerschein für die Klasse(n) auszuhändigen, für die er die praktische Fahrprüfung bestanden hat oder die er bereits besitzt. […] Wurde die Lenkberechtigung unter einer Befristung, Beschränkung
oder Auflage erteilt, kann der Kandidat binnen zwei Wochen nach Ablegung der praktischen Fahrprüfung beantragen, dass ein Feststellungsbescheid über die Erteilung der Lenkberechtigung erlassen wird. […]“

§ 13 Abs 2: „Der vorläufige Führerschein gilt bis zur Zustellung des Führerscheines, unbeschadet der Bestimmung des § 15 Abs. 1 jedoch längstens für die Dauer von vier Wochen ab Aushändigung und berechtigt
zum Lenken von Kraftfahrzeugen für die jeweilige Klasse innerhalb Österreichs. Die vierwöchige Frist kann nicht verlängert werden. Der vorläufige Führerschein ist nur in Verbindung mit einem gültigen,
amtlichen Lichtbildausweis gültig.“

§ 13 Abs 7: „Bei Lehrlingen für den Beruf „Berufskraftfahrer“, die gemäß § 6 Abs. 5 Z 3 die praktische Fahrprüfung für die Klasse C vor dem vollendeten 18. Lebensjahr ablegen, gilt die Lenkberechtigung nicht
mit bestandener Fahrprüfung als erteilt, sondern darf erst nach Vollendung des 18. Lebensjahres erteilt werden. […]“

Quelle: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: VwGH, Norm „FSG 1997 §10“ (10 von 22 gelesen), „FSG 1997 §11“ (6 Treffer, keiner zu Prüfungsfristen oder Prüfungsfahrt) und „FSG 1997 §13“ am 10. Dezember 2026.

* **VwGH 2000/11/0081** (11. April 2000, `ECLI:AT:VWGH:2000:2000110081.X01`): „Die Frist des § 10 Abs 4 Z 1 FSG 1997 ist demnach keine verfahrensrechtliche Frist. Eine Wiedereinsetzung in den vorigen Stand gegen
  ihre Versäumung ist daher unzulässig.“ Anwendung: `ohneGutachtenWiedererteilung` verliert nach 18 Monaten den Anspruch endgültig (Befund `wiedererteilung_grenzen`).
* **VwGH Ra 2015/11/0019** (10. Juni 2015, `ECLI:AT:VWGH:2015:RA2015110019.L05`): „[…] die Abs. 3 und 4 des § 10 FSG 1997 - dem Grundsatz folgend, wonach Ausnahmen im Zweifel restriktiv auszulegen sind - dahin zu
  verstehen, dass sich auf sie nur berufen kann, wer die darin umschriebenen Voraussetzungen erfüllt.“ Anwendung: Das Modell kennt nur die Fälle des Abs 4 (`ohneGutachtenWiedererteilung`); Besitzer ausländischer
  Lenkberechtigungen, deren Umschreibung scheiterte, fallen nicht darunter.
* **VwGH Ra 2020/11/0115** (11. September 2020, `ECLI:AT:VWGH:2020:RA2020110115.L02`): Einschränkungen aus dem amtsärztlichen Gutachten, „die - wie etwa eine Befristung derselben - nach der erfolgreichen Absolvierung
  der Fahrprüfung und der Aushändigung des vorläufigen Führerscheines fortbestehen (§ 13 Abs. 1 erster Satz FSG 1997)“, kann der Kandidat „im Wege des im 4. Satz dieser Bestimmung (ausdrücklich) vorgesehenen
  Feststellungsbegehrens“ bekämpfen. Anwendung: `feststellungsantragRechtzeitig`.

## Befunde

* **Die Prüfungsfahrt ist nach Klasse gestaffelt** (`pruefungsfahrt_grenzen`): mindestens 25 Minuten (A1, A2, A, B, BE), mindestens 45 Minuten (C1, C, CE, C1E, D1, D, DE, D1E), mit Antrag auf Grundqualifikation 90 Minuten (nur
  C(C1), D(D1), nicht E-Klassen). Für AM und F nennt § 11 Abs 4 Z 3 keine Mindestdauer (`none`; nicht „keine Fahrt“).
* **Zulassung und Reihenfolge** (`zulassung_theorie`, `zulassung_praxis_grenzen`): Theorie nur mit Verkehrszuverlässigkeit, gesundheitlicher Eignung und absolvierter theoretischer Ausbildung; Praxis nur nach bestandener Theorie,
  mit Nachweis nach § 3 Abs 1 Z 5 und Ausbildung, die höchstens 18 Monate zurückliegt (**Lesart** des letzten Tages: `Datum.plusMonate abschluss 18`).
* **Wiederholung nach zwölf Tagen** (`wiederholung_grenzen`). **Lesart**: Der Tag der nicht bestandenen Prüfung wird nicht mitgezählt (Zählweise von § 32 AVG, die Frist in Tagen); frühester Tag ist `t + 13`: Prüfung am 10. des
  Monats, Wiederholung frühestens am 23. des Monats. Das Gesetz sagt es nicht ausdrücklich; Rechtsprechung dazu nicht gefunden.
* **Die Theorie verfällt nach 18 Monaten** (`theorie_verfaellt_grenzen`): Besteht die praktische Prüfung nicht innerhalb von 18 Monaten nach der theoretischen, ist die theoretische Prüfung „jedenfalls neuerlich abzulegen“
  (Lesart des letzten Tages: `Datum.plusMonate theorie 18`).
* **Das Wiedererteilen ohne Gutachten hat drei Voraussetzungen** (`wiedererteilung_grenzen`): Antrag binnen 18 Monaten seit dem Erlöschen (Lesart der Monatszählung), gleiche Klasse, und die Annahme, dass die Befähigung noch besteht
  (Wertung); Erlöschen durch Entziehung zählt nicht (nur „Fristablauf oder Verzicht“).
* **Die Lenkberechtigung gilt mit bestandener Prüfung als erteilt** (`gilt_als_erteilt_faelle`), nicht erst mit Zustellung des Führerscheins; Ausnahmen: Berufskraftfahrer-Lehrling unter 18 in der Klasse C (Abs 7) und die in
  Abs 1 genannten Bestimmungen (Parameter `andereAusnahme`).
* **Der vorläufige Führerschein gilt längstens vier Wochen und nicht verlängerbar** (`vorlaeufig_grenzen`): **Lesart**: 28 Tage ab Aushändigung ohne den Tag der Aushändigung; am 28. Tag danach gilt er noch, am 29. nicht;
  nach Zustellung des Führerscheins erlischt er, und ohne Lichtbildausweis gilt er nie.
* **Feststellungsantrag binnen zwei Wochen** (`feststellungsantrag_grenzen`): nur, wenn die Lenkberechtigung unter Befristung, Beschränkung oder Auflage erteilt wurde; **Lesart**: 14 Tage ab dem Tag nach der Prüfung (letzter Tag
  `t + 14`). Das Gesetz sagt „binnen zwei Wochen nach Ablegung“; die Zählweise ist nicht ausdrücklich geregelt.
* **Prüfungsfahrzeug** (`pruefungsfahrzeug_klasse`): Klasse des Fahrzeugs gleich der angestrebten; Ausnahme: C1 auch auf C, D1 auch auf D (§ 12 Abs 2 Satz 2). Die Anforderungen des § 12 Abs 2 Z 1 und 2 (Schulfahrzeug) und der
  Verordnung nach Abs 4 sind nicht modelliert.

## Nicht modelliert

* § 10 Abs 1 (Fahrprüfung als Nachweis, Gutachten der Sachverständigen), Abs 3 (Entfall der Schulung bei Landwirtschaftsschulen, öffentlichen Dienststellen, Berufskraftfahrerlehrlingen und Inhabern einer Nicht-EWR-Lenkberechtigung),
  Abs 4 Satz 3 (Absehen von der theoretischen Prüfung bei längerem Erlöschen).
* § 11 Abs 1, 2 (Inhalt der theoretischen Prüfung), Abs 4 Z 1 und 2, Abs 4a Sätze 2 und 4 (Bewertung und Bestätigung), Abs 5 (Mitteilung des Ergebnisses), Abs 6 Sätze 4 ff, Abs 6a, 6b, 7 (Gebühren und Verordnung).
* § 12 Abs 1 (Beistellung des Fahrzeugs), Abs 2 Z 1 und 2 (Schulfahrzeug, Übungsfahrten), Abs 4 (Verordnung über Prüfungsfahrzeuge), § 13 Abs 3 bis 6, 8 (Eintragung im Register, Herstellung des Führerscheins, Neuausstellung).
* Dass ein Fahrprüfer das Ergebnis feststellt (Beweisfragen) und ob die Prüfung „bestanden“ ist.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.FSG.Pruefung

open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.FSG.Klassen (Klasse)

/-- § 11 Abs 4 Z 3: Mindestdauer der Prüfungsfahrt in Minuten je Klasse: 25 (A1, A2, A, B, BE), 45 (C1, C, CE, C1E, D1, D, DE, D1E). Für AM und F nennt die Bestimmung keine Mindestdauer (`none`). -/
def pruefungsfahrtMinuten : Klasse → Option Nat
  | .A1 | .A2 | .A | .B | .BE => some 25
  | .C1 | .C1E | .C | .CE | .D1 | .D1E | .D | .DE => some 45
  | .AM | .F => none

/-- § 11 Abs 4a: Mindestdauer der verlängerten Prüfungsfahrt (90 Minuten) für C(C1) und D(D1) bei beantragter Grundqualifikation; für andere Klassen gibt es sie nicht (`none`). -/
def pruefungsfahrtMitGrundqualifikation : Klasse → Option Nat
  | .C1 | .C | .D1 | .D => some 90
  | _ => none

/-- § 11 Abs 4 Z 3: Genügt die Prüfungsfahrt von `minuten` Minuten? „Wahr“ heißt für AM und F nur: Z 3 verlangt dort keine Mindestdauer (`pruefungsfahrtMinuten` ist `none`), nicht, dass die Prüfung sonst bestanden wäre. -/
def pruefungsfahrtGenuegt (k : Klasse) (minuten : Nat) : Bool :=
  match pruefungsfahrtMinuten k with
  | none => true
  | some m => m ≤ minuten

/-- § 11 Abs 4 Z 3 und Abs 4a an den Grenzen: 25 Minuten (B), 45 Minuten (C), 90 Minuten (C mit Grundqualifikation) genügen, eine Minute weniger nicht; die E-Klassen haben keine 90-Minuten-Fahrt; AM und F haben keine Mindestdauer. -/
theorem pruefungsfahrt_grenzen :
    pruefungsfahrtGenuegt .B 25 = true ∧ pruefungsfahrtGenuegt .B 24 = false ∧
    pruefungsfahrtGenuegt .BE 25 = true ∧ pruefungsfahrtGenuegt .C 45 = true ∧ pruefungsfahrtGenuegt .C 44 = false ∧
    pruefungsfahrtGenuegt .DE 44 = false ∧ pruefungsfahrtMitGrundqualifikation .C = some 90 ∧ pruefungsfahrtMitGrundqualifikation .CE = none ∧
    pruefungsfahrtMinuten .AM = none ∧ pruefungsfahrtMinuten .F = none := by
  decide

/-- § 10 Abs 2 Satz 1: Zulassung zur theoretischen Fahrprüfung: verkehrszuverlässig, gesundheitlich geeignet und theoretische Ausbildung in der Fahrschule absolviert; alles Wertungen. -/
def zulassungTheorie (verkehrszuverlaessig gesundheitlichGeeignet theorieAusbildung : Wertung) : Wertung :=
  und verkehrszuverlaessig (und gesundheitlichGeeignet theorieAusbildung)

/-- § 10 Abs 2: Fehlt eine Voraussetzung, keine Zulassung; ist eine nicht beurteilt, bleibt es offen. -/
theorem zulassung_theorie :
    zulassungTheorie .ja .ja .ja = .ja ∧ zulassungTheorie .ja .nein .ja = .nein ∧
    zulassungTheorie .ja .offen .ja = .offen ∧ zulassungTheorie .nein .offen .ja = .nein := by
  decide

/-- § 10 Abs 2 Satz 3 und § 11 Abs 3: Zulassung zur praktischen Fahrprüfung am Tag `heute`: Die theoretische Prüfung ist bestanden, der Nachweis nach § 3 Abs 1 Z 5 liegt vor (Wertung), und die gesamte erforderliche Ausbildung
    in der Fahrschule wurde nicht länger als 18 Monate vorher abgeschlossen (**Lesart**: letzter Tag `Datum.plusMonate abschluss 18`). -/
def zulassungPraxis (theorieBestanden : Bool) (unterweisungNachgewiesen : Wertung) (ausbildungAbgeschlossen heute : Datum) : Wertung :=
  und (ofBool (theorieBestanden && Datum.le heute (Datum.plusMonate ausbildungAbgeschlossen 18))) unterweisungNachgewiesen

/-- § 10 Abs 2, beidseitig: Ausbildung am 10. 6. 2025 abgeschlossen: Prüfung am 10. 12. 2026 (genau 18 Monate) zulässig, am 11. 12. 2026 nicht; ohne bestandene Theorie nie. -/
theorem zulassung_praxis_grenzen :
    zulassungPraxis true .ja ⟨2025, 6, 10⟩ ⟨2026, 12, 10⟩ = .ja ∧ zulassungPraxis true .ja ⟨2025, 6, 10⟩ ⟨2026, 12, 11⟩ = .nein ∧
    zulassungPraxis false .ja ⟨2026, 11, 1⟩ ⟨2026, 12, 10⟩ = .nein ∧ zulassungPraxis true .offen ⟨2026, 11, 1⟩ ⟨2026, 12, 10⟩ = .offen := by
  decide

/-- § 11 Abs 6 Satz 1: Frühester Tag der Wiederholung eines nicht bestandenen Prüfungsteils. **Lesart**: Zwölf Tage ab dem Tag nach der Prüfung (Zählweise des § 32 AVG); frühester Tag ist der dreizehnte Tag nach der Prüfung. -/
def wiederholungFruehestens (nichtBestanden : Datum) : Datum := Datum.plusTage nichtBestanden 13

/-- § 11 Abs 6 Satz 1: Darf der Prüfungsteil am Tag `heute` wiederholt werden? -/
def wiederholungErlaubt (nichtBestanden heute : Datum) : Bool :=
  Datum.le (wiederholungFruehestens nichtBestanden) heute

set_option maxRecDepth 100000 in
/-- § 11 Abs 6, beidseitig: Nicht bestanden am 10. 12. 2026: Am 22. 12. 2026 (12. Tag danach) noch nicht, am 23. 12. 2026 ja. -/
theorem wiederholung_grenzen :
    wiederholungErlaubt ⟨2026, 12, 10⟩ ⟨2026, 12, 22⟩ = false ∧ wiederholungErlaubt ⟨2026, 12, 10⟩ ⟨2026, 12, 23⟩ = true ∧
    wiederholungFruehestens ⟨2026, 12, 25⟩ = ⟨2027, 1, 7⟩ := by
  decide

/-- § 11 Abs 6 Satz 2: Gilt die bestandene theoretische Prüfung am Tag der praktischen Prüfung noch? **Lesart**: Der letzte Tag ist `Datum.plusMonate theorie 18`. -/
def theorieGiltNoch (theorieBestanden praxisTag : Datum) : Bool :=
  Datum.le praxisTag (Datum.plusMonate theorieBestanden 18)

/-- § 11 Abs 6 Satz 2, beidseitig: Theorie am 10. 6. 2025 bestanden: Praxis am 10. 12. 2026 noch, am 11. 12. 2026 muss die Theorie neu abgelegt werden. -/
theorem theorie_verfaellt_grenzen :
    theorieGiltNoch ⟨2025, 6, 10⟩ ⟨2026, 12, 10⟩ = true ∧ theorieGiltNoch ⟨2025, 6, 10⟩ ⟨2026, 12, 11⟩ = false := by
  decide

/-- § 11 Abs 6 Satz 3: Frühester Tag der Wiederholung der theoretischen Prüfung nach Abbruch oder negativer Bewertung wegen unerlaubter technischer Hilfsmittel mit Unterstützung Dritter: nicht vor Ablauf von 18 Monaten.
    **Lesart**: frühester Tag ist der Folgetag des Tages, der durch seine Zahl dem Tag des Abbruchs entspricht. -/
def taeuschungWiederholungFruehestens (abbruch : Datum) : Datum :=
  Datum.folgetag (Datum.plusMonate abbruch 18)

/-- § 11 Abs 6 Satz 3, beidseitig: Abbruch am 10. 6. 2025: frühestens am 11. 12. 2026. -/
theorem taeuschung_grenzen :
    taeuschungWiederholungFruehestens ⟨2025, 6, 10⟩ = ⟨2026, 12, 11⟩ := by
  decide

/-- § 10 Abs 4 Sätze 1 und 2: Ist von einem Gutachten über die fachliche Befähigung abzusehen? Die Lenkberechtigung muss durch Fristablauf oder Verzicht erloschen sein (nicht durch Entziehung), der Antrag innerhalb von
    18 Monaten seit dem Erlöschen gestellt (**Lesart**: letzter Tag `Datum.plusMonate erloschen 18`), für die gleiche Klasse, und die Befähigung noch anzunehmen (Wertung `befaehigungNochAnzunehmen`).
    **Lesart**: Ein Antrag vor dem Erlöschen (etwa ein Verlängerungsantrag vor Fristablauf) zählt hier als rechtzeitig, die Prüfung `erloschen ≤ antrag` fehlt; der Wortlaut „seit dem Erlöschen“ spricht für einen
    Antrag erst nach dem Erlöschen, ob die Erleichterung auch den früheren Antrag erfasst, ist offen (Issue-Kandidat im Review). Nach VwGH 2004/11/0203 (Rechtssatz X02) führt auch das auf einen rechtzeitigen Verlängerungsantrag eingeleitete Verfahren zur (Wieder)Erteilung. -/
def ohneGutachtenWiedererteilung (durchFristablaufOderVerzicht : Bool) (erloschen antrag : Datum) (gleicheKlasse : Bool) (befaehigungNochAnzunehmen : Wertung) : Wertung :=
  und (ofBool (durchFristablaufOderVerzicht && Datum.le antrag (Datum.plusMonate erloschen 18) && gleicheKlasse)) befaehigungNochAnzunehmen

/-- § 10 Abs 4, beidseitig: Erloschen am 12. 7. 2023: Antrag am 12. 1. 2025 (18 Monate) erleichtert, am 13. 1. 2025 nicht mehr (nach VwGH 2000/11/0081 ohne Wiedereinsetzung); nach Entziehung oder für eine andere Klasse nie;
    ist die Annahme der noch vorhandenen Befähigung offen, ist es offen. -/
theorem wiedererteilung_grenzen :
    ohneGutachtenWiedererteilung true ⟨2023, 7, 12⟩ ⟨2025, 1, 12⟩ true .ja = .ja ∧
    ohneGutachtenWiedererteilung true ⟨2023, 7, 12⟩ ⟨2025, 1, 13⟩ true .ja = .nein ∧
    ohneGutachtenWiedererteilung false ⟨2023, 7, 12⟩ ⟨2023, 8, 1⟩ true .ja = .nein ∧
    ohneGutachtenWiedererteilung true ⟨2023, 7, 12⟩ ⟨2023, 8, 1⟩ false .ja = .nein ∧
    ohneGutachtenWiedererteilung true ⟨2023, 7, 12⟩ ⟨2023, 8, 1⟩ true .offen = .offen := by
  decide

/-- § 13 Abs 1 Satz 1 und Abs 7: Gilt die Lenkberechtigung mit bestandener praktischer Fahrprüfung als erteilt? Nicht, wenn ein Lehrling für den Beruf „Berufskraftfahrer“ die Prüfung für die Klasse C vor dem vollendeten 18. Lebensjahr
    ablegt (Abs 7) oder eine der in Abs 1 genannten anderen Ausnahmen zutrifft (`andereAusnahme`: § 18 Abs 2 fünfter Satz, § 18a Abs 1 und 2 jeweils vorletzter Satz, § 20 Abs 1 letzter Satz). -/
def giltAlsErteilt (k : Klasse) (praxisBestanden : Bool) (alterJahre : Nat) (berufskraftfahrerLehrling andereAusnahme : Bool) : Bool :=
  praxisBestanden && !(berufskraftfahrerLehrling && k = .C && alterJahre < 18) && !andereAusnahme

/-- § 13 Abs 1 und 7: Mit bestandener Prüfung gilt die Lenkberechtigung als erteilt; für den Berufskraftfahrer-Lehrling mit 17 Jahren in Klasse C nicht, mit 18 Jahren ja; ohne bestandene Prüfung nie. -/
theorem gilt_als_erteilt_faelle :
    giltAlsErteilt .B true 18 false false = true ∧ giltAlsErteilt .C true 17 true false = false ∧
    giltAlsErteilt .C true 18 true false = true ∧ giltAlsErteilt .B true 17 true false = true ∧
    giltAlsErteilt .B false 18 false false = false ∧ giltAlsErteilt .B true 18 false true = false := by
  decide

/-- § 13 Abs 2: Letzter Tag der Geltung des vorläufigen Führerscheins längstens: vier Wochen (28 Tage) ab Aushändigung. **Lesart**: Der Tag der Aushändigung wird nicht mitgezählt. -/
def vorlaeufigLetzterTag (aushaendigung : Datum) : Datum := Datum.plusTage aushaendigung 28

/-- § 13 Abs 2: Gilt der vorläufige Führerschein am Tag `heute`? Ab Aushändigung, längstens bis `vorlaeufigLetzterTag`, solange der Führerschein nicht zugestellt ist, und nur mit gültigem amtlichen Lichtbildausweis. -/
def vorlaeufigGilt (aushaendigung heute : Datum) (fuehrerscheinZugestellt lichtbildausweis : Bool) : Bool :=
  Datum.le aushaendigung heute && Datum.le heute (vorlaeufigLetzterTag aushaendigung) && !fuehrerscheinZugestellt && lichtbildausweis

set_option maxRecDepth 100000 in
/-- § 13 Abs 2, beidseitig: Aushändigung am 10. 12. 2026: Am 7. 1. 2027 (28. Tag danach) gilt er noch, am 8. 1. 2027 nicht; nach Zustellung des Führerscheins oder ohne Lichtbildausweis nie. -/
theorem vorlaeufig_grenzen :
    vorlaeufigGilt ⟨2026, 12, 10⟩ ⟨2027, 1, 7⟩ false true = true ∧ vorlaeufigGilt ⟨2026, 12, 10⟩ ⟨2027, 1, 8⟩ false true = false ∧
    vorlaeufigGilt ⟨2026, 12, 10⟩ ⟨2026, 12, 20⟩ true true = false ∧ vorlaeufigGilt ⟨2026, 12, 10⟩ ⟨2026, 12, 20⟩ false false = false ∧
    vorlaeufigGilt ⟨2026, 12, 10⟩ ⟨2026, 12, 9⟩ false true = false := by
  decide

/-- § 13 Abs 1 Satz 4: Kann der Feststellungsantrag noch gestellt werden? Nur, wenn die Lenkberechtigung unter Befristung, Beschränkung oder Auflage erteilt wurde (`eingeschraenkt`), und binnen zwei Wochen nach Ablegung der
    praktischen Prüfung. **Lesart**: 14 Tage ab dem Tag nach der Prüfung, letzter Tag `Datum.plusTage pruefung 14`. -/
def feststellungsantragRechtzeitig (eingeschraenkt : Bool) (pruefung antrag : Datum) : Bool :=
  eingeschraenkt && Datum.le pruefung antrag && Datum.le antrag (Datum.plusTage pruefung 14)

set_option maxRecDepth 100000 in
/-- § 13 Abs 1 Satz 4, beidseitig: Prüfung am 10. 12. 2026: Antrag bis 24. 12. 2026 rechtzeitig, am 25. 12. 2026 zu spät; ohne Einschränkung gibt es den Antrag nicht. -/
theorem feststellungsantrag_grenzen :
    feststellungsantragRechtzeitig true ⟨2026, 12, 10⟩ ⟨2026, 12, 24⟩ = true ∧ feststellungsantragRechtzeitig true ⟨2026, 12, 10⟩ ⟨2026, 12, 25⟩ = false ∧
    feststellungsantragRechtzeitig false ⟨2026, 12, 10⟩ ⟨2026, 12, 11⟩ = false := by
  decide

/-- § 12 Abs 2 Satz 2: Ist die Klasse des Prüfungsfahrzeugs zulässig? Die angestrebte Klasse; die Prüfung für C1 auch auf C, die für D1 auch auf D. Für A1, A2, A und F verlangt § 12 Abs 2 die Klasse nicht ausdrücklich: Das Modell
    prüft hier nur die Klassenfrage. -/
def pruefungsfahrzeugKlasse (angestrebt fahrzeug : Klasse) : Bool :=
  fahrzeug = angestrebt || (angestrebt = .C1 && fahrzeug = .C) || (angestrebt = .D1 && fahrzeug = .D)

/-- § 12 Abs 2: Klasse gleich; C1 auf C und D1 auf D zulässig, nicht umgekehrt und nicht C auf B. -/
theorem pruefungsfahrzeug_klasse :
    pruefungsfahrzeugKlasse .B .B = true ∧ pruefungsfahrzeugKlasse .C1 .C = true ∧ pruefungsfahrzeugKlasse .D1 .D = true ∧
    pruefungsfahrzeugKlasse .C .C1 = false ∧ pruefungsfahrzeugKlasse .C .B = false ∧ pruefungsfahrzeugKlasse .D1 .C = false := by
  decide

end AustrianLawLean.FSG.Pruefung
