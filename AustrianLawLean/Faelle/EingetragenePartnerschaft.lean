import AustrianLawLean.ABGB.Name
import AustrianLawLean.EPG.Begruendung
import AustrianLawLean.EPG.Aufloesung
import AustrianLawLean.EPG.Unterhalt
import AustrianLawLean.EPG.Aufteilung

/-!
# Fall: Lena und Mira, von der Begründung bis zur Aufteilung

**Fiktiver Fall.** Alle Personen, Orte und Zahlen sind erfunden; es gibt keinen Bezug zu einem wirklichen Fall.
Die Fristen sind nach den Regeln der Module gerechnet (die Fristenden sind eine Lesart, siehe die Dateiköpfe der
Module); die Beträge sind Annahmen des Falls, das Gesetz gibt für den Unterhalt und die Aufteilung keine Formel.

## Sachverhalt

Lena Berger (31) und Mira Huber (29) sind nicht verwandt, ledig und entscheidungsfähig. Am 12. Februar 2027
begründen sie vor der zuständigen Behörde eine eingetragene Partnerschaft; beide sind persönlich und gleichzeitig
anwesend, das Protokoll wird unterschrieben, eine Bedingung gibt es nicht. Lena zieht in Miras Wohnung, die Mira
von ihrer Tante geerbt hat. Am 5. September 2027 verschenkt Mira ohne Lenas Zustimmung ein Sparbuch mit 8 000 Euro,
das beide für gemeinsame Anschaffungen angespart hatten. Seit 1. Dezember 2027 hat Mira ein Verhältnis (Geschlechtsverkehr) mit einer
anderen Frau; Lena erfährt das am 10. Jänner 2028. Die häusliche Gemeinschaft besteht weiter. Lena klagt am
3. Juli 2028 auf Auflösung wegen Verschuldens; Miras Verhalten wird als schwere Verfehlung gewertet, Lena hat selbst
keine Verfehlung begangen. Das Urteil wird am 15. Jänner 2029 rechtskräftig, Mira wird allein für schuldig erklärt.
Für den angemessenen Unterhalt nach den Lebensverhältnissen setzt das Gericht 2 400 Euro monatlich an, Lenas
zurechenbare Einkünfte betragen 900 Euro. Gemeinsam angeschafft waren ein Auto und Ersparnisse; nach der
Aufteilung bekommt Lena Sachen im Wert von 30 000 Euro, Mira Sachen im Wert von 90 000 Euro. Fragen:

1. War die Begründung am 12. Februar 2027 zulässig, und wie heißen Lena und Mira danach?
2. Ist die Klage am 3. Juli 2028 rechtzeitig? Und eine Klage am 11. Juli 2028?
3. Wie ist die Untreue im Wortlaut und in der Rechtsprechung eingeordnet, und was spricht das Urteil aus?
4. Wer schuldet welchen Unterhalt, wie viel im Monat, und wie viel, wenn die Zahlung Miras eigenen angemessenen
   Unterhalt gefährdet und der Billigkeit 800 Euro entsprechen?
5. Wird die geerbte Wohnung aufgeteilt, wenn Lena auf sie angewiesen ist, und wenn nicht?
6. Wird das Sparbuch (8 000 Euro) in die Aufteilung einbezogen, und wer zahlt wem welche Ausgleichszahlung bei
   halber Aufteilungsquote?
7. Bis wann muss Lena die Aufteilung beantragen, und ist ein Antrag am 10. Dezember 2029 oder am 20. Jänner 2030
   noch rechtzeitig?

## Was der Fall zeigt

* **Begründung und Name (Frage 1, `begruendung`):** Beide sind volljährig und entscheidungsfähig (§ 4), nicht
  verwandt, nicht verheiratet; Form und Behörde sind gewahrt: zulässig. Am 12. Februar 2027 gilt die Fassung des § 5
  seit 1. August 2025 (§ 45 Abs 5). Beide behalten ihren Namen (§ 7 EPG).
* **Frist der Verschuldensklage (Frage 2, `klagefrist`):** Die Sechsmonatsfrist ab Kenntnis (10. Jänner 2028) endet
  im Modell am 10. Juli 2028, einem Montag; die Klage am 3. Juli ist rechtzeitig, am 11. Juli wäre sie verfristet (eine
  Hemmung ist nicht behauptet). Die
  Zehnjahresgrenze ab Eintritt des Grundes (1. Dezember 2027) hindert nicht. Die häusliche Gemeinschaft besteht, die
  Frist ruht also nicht.
* **Untreue und Schuldausspruch (Frage 3, `einordnung_und_urteil`):** Untreue nennt der Wortlaut des § 15 Abs 1
  nicht, nach OGH RS0133880 kann sie ein Auflösungsgrund sein (`kannNachRechtsprechung`). Ohne Mitschuld Lenas wird
  Mira allein für schuldig erklärt (§ 17 Abs 1).
* **Unterhalt (Frage 4, `unterhalt`):** Als allein schuldiger Partner schuldet Mira den angemessenen Unterhalt
  (§ 20 Abs 1): 2 400 − 900 = 1 500 Euro im Monat; gefährdet das ihren eigenen angemessenen Unterhalt, braucht sie nur
  800 Euro zu leisten (§ 20 Abs 2). Der Unterhalt erlischt, wenn Lena eine Ehe schließt oder eine neue Partnerschaft
  begründet (§ 23 Abs 1; `besteht`).
* **Wohnung (Frage 5, `wohnung`):** Die geerbte Wohnung wird nur aufgeteilt, wenn dies vereinbart wurde oder Lena auf
  sie angewiesen ist (§ 25 Abs 2); sonst bleibt sie Miras (§ 25 Abs 1 Z 1).
* **Verringerung und Ausgleich (Frage 6, `ausgleich`):** Das verschenkte Sparbuch liegt weniger als zwei Jahre vor der
  Klage, geschah ohne Zustimmung und widerspricht der Gestaltung der Lebensverhältnisse: Die 8 000 Euro werden Mira
  zugerechnet (§ 34 Abs 1). Mit 30 000 Euro für Lena und 98 000 Euro für Mira zahlt Mira bei halber Quote
  34 000 Euro an Lena (§ 37 Abs 1).
* **Frist der Aufteilung (Frage 7, `aufteilungsfrist`):** Das Jahr nach der Rechtskraft am 15. Jänner 2029 endet im
  Modell am 15. Jänner 2030; der Antrag am 10. Dezember 2029 wahrt den Anspruch, der am 20. Jänner 2030 kommt zu spät
  (§ 38). Maßgebend ist der Tag, an dem der Antrag bei Gericht einlangt. Der 15. Jänner 2030 ist ein Dienstag; an einem
  Samstag, Sonntag oder Feiertag würde noch der nächste Werktag genügen (beides Folgerung aus § 95 EheG, siehe `EPG.Aufteilung`).
  Eine Hemmung, etwa durch Vergleichsverhandlungen, ist im Fall nicht behauptet; dann wäre das Ergebnis am 20. Jänner offen.

## Verwendete Normen

RIS, geltende Fassung am 9. Dezember 2026, CC BY 4.0. Der Wortlaut steht in den importierten Modulen: EPG §§ 4
(`NOR40192576`), 5 (`NOR40270619`), 6 (`NOR40112707`), 7 (`NOR40112708`), 15 (`NOR40192579`), 16
(`NOR40112717`), 17 (`NOR40112718`), 20 (`NOR40112721`), 23 (`NOR40112724`), 24 (`NOR40112725`), 25
(`NOR40112726`), 34 (`NOR40112735`), 37 (`NOR40112738`), 38 (`NOR40112739`), 45 (`NOR40270621`); OGH RS0133880.

## Nicht modelliert

* Ob Miras Verhalten eine schwere Verfehlung ist und die Partnerschaft schuldhaft so tief zerrüttet hat, dass die
  Wiederherstellung nicht erwartet werden kann (Wertung, als gegeben angenommen), und die Bemessung des
  Unterhalts und der Aufteilungsquote nach Billigkeit (angenommen: 2 400 Euro, 50 %).
* Die Bewertung der Sachen, die Übertragung der Wohnung nach §§ 29 und 30 EPG, der Schuldausspruch bei
  Mitschuld Lenas, Verzeihung und die Rechtsprechung zu den Fristenden.
* Eine Rechtsprechung zur Ausgleichszahlung bei Verringerungen; ein Praxisfall mit gefestigter Rechtsprechung und
  Zahlen wurde nicht gefunden.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Fiktiver Fall: Lena und Mira, von der Begründung über die Auflösung wegen Verschuldens bis zur Aufteilung (sieben Fragen mit Zahlen) | `begruendung`, `klagefrist`, `einordnung_und_urteil`, `unterhalt`, `wohnung`, `ausgleich`, `aufteilungsfrist`

namespace AustrianLawLean.Faelle.EingetragenePartnerschaft

open EPG

/-- Frage 1: zulässig, beide behalten den Namen. -/
theorem begruendung :
    Begruendung.pruefe 2 ⟨31, true, false⟩ ⟨29, true, false⟩
      (Begruendung.fassungNachBegruendung ⟨2027, 2, 12⟩) .keine .keine ⟨true, true, true, false⟩ = .zulaessig ∧
    Begruendung.fassungNachBegruendung ⟨2027, 2, 12⟩ = .seitAugust2025 ∧
    ABGB.Name.epgNamen ["Berger"] ["Huber"] = (["Berger"], ["Huber"]) := by
  decide

set_option maxRecDepth 100000 in
/-- Frage 2: Kenntnis 10. Jänner 2028, Eintritt 1. Dezember 2027, ohne Stillstand und Aufforderung. -/
theorem klagefrist :
    Aufloesung.verschuldensklageRechtzeitig (Grundlagen.Fristende.argKalender .offen) ⟨2028, 1, 10⟩ 0 none ⟨2027, 12, 1⟩ ⟨2028, 7, 3⟩ false = .ja ∧
    Aufloesung.verschuldensklageRechtzeitig (Grundlagen.Fristende.argKalender .offen) ⟨2028, 1, 10⟩ 0 none ⟨2027, 12, 1⟩ ⟨2028, 7, 10⟩ false = .ja ∧
    Aufloesung.verschuldensklageRechtzeitig (Grundlagen.Fristende.argKalender .offen) ⟨2028, 1, 10⟩ 0 none ⟨2027, 12, 1⟩ ⟨2028, 7, 11⟩ false = .nein := by
  decide +kernel

/-- Frage 3: Einordnung der Untreue und Schuldausspruch ohne Mitschuld der klagenden Partei. -/
theorem einordnung_und_urteil :
    Aufloesung.einordnung .untreue = .kannNachRechtsprechung ∧
    Aufloesung.schuldausspruch (Aufloesung.mitschuld false false false false false) .gleich =
      .beklagteSchuldig := by
  decide

/-- Frage 4: Anspruchsart, Zahler und Beträge in Cent (1 500 Euro, bei Gefährdung 800 Euro). -/
theorem unterhalt :
    Unterhalt.anspruchsarten .verpflichteterSchuldig false = [.angemessenerUnterhalt] ∧
    Unterhalt.zahler .verpflichteterSchuldig = .schuldigerPartner ∧
    Unterhalt.unterhaltsbetrag 240000 90000 false 80000 false = 150000 ∧
    Unterhalt.unterhaltsbetrag 240000 90000 true 80000 false = 80000 ∧
    Unterhalt.besteht true false false = false := by
  decide

/-- Frage 5: Die geerbte Wohnung wird nur aufgeteilt, wenn Lena auf sie angewiesen ist. -/
theorem wohnung :
    Aufteilung.aufteilbar
      { art := .ehewohnung, eingebrachtOderGeerbtOderGeschenkt := true, anderer_angewiesen := true } = true ∧
    Aufteilung.aufteilbar { art := .ehewohnung, eingebrachtOderGeerbtOderGeschenkt := true } = false := by
  decide

set_option maxRecDepth 100000 in
/-- Frage 6: Das Sparbuch wird einbezogen; Mira zahlt Lena 34 000 Euro (3 400 000 Cent). -/
theorem ausgleich :
    Aufteilung.verringerungEinzubeziehen ⟨2027, 9, 5⟩ ⟨2028, 7, 3⟩ false true = true ∧
    Aufteilung.ausgleichszahlungAnB 3000000 (9000000 + 800000) 50 = -3400000 := by
  decide

set_option maxRecDepth 100000 in
/-- Frage 7: Rechtskraft am 15. Jänner 2029. -/
theorem aufteilungsfrist :
    Aufteilung.anspruchBleibt Grundlagen.Fristende.argKalender ⟨2029, 1, 15⟩ ⟨2029, 12, 10⟩ true false = .ja ∧
    Aufteilung.anspruchBleibt Grundlagen.Fristende.argKalender ⟨2029, 1, 15⟩ ⟨2030, 1, 15⟩ true false = .ja ∧
    Aufteilung.anspruchBleibt Grundlagen.Fristende.argKalender ⟨2029, 1, 15⟩ ⟨2030, 1, 20⟩ true false = .nein := by
  decide +kernel

end AustrianLawLean.Faelle.EingetragenePartnerschaft
