import AustrianLawLean.TMSG.Sonstige
import AustrianLawLean.TMSG.Verfahren
import AustrianLawLean.TMSG.Kostentragung

/-!
# Fragen: Tiroler Mindestsicherung, sonstige Leistungen, Verfahren und Gemeindebeiträge

Beispielfragen an `TMSG.Sonstige`, `TMSG.Verfahren` und `TMSG.Kostentragung` (Fassung Stand 26. Dezember 2026). Die Antworten gelten
für Tirol und, wo nichts anderes steht, für Anlässe ab 1. Juli 2026. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.TirMindestsicherungVerfahren

open AustrianLawLean.Grundlagen.Wertung.Wertung

open AustrianLawLean.TMSG.Sonstige in
/-- **Frage:** Zahlt die Tiroler Mindestsicherung das ganze Begräbnis meiner Mutter, wenn sie 2 000 Euro hinterlassen hat?
    **Antwort:** Nein, nicht das ganze, und wie viel, lässt der Text offen. Übernommen werden höchstens die Kosten eines einfachen
    Begräbnisses, soweit der Nachlass sie nicht deckt. Ob
    die 2 000 Euro zuerst von der tatsächlichen Rechnung oder vom Betrag des einfachen Begräbnisses abgezogen werden, lässt der Text
    offen (Annahme im Beispiel: Rechnung 5 000, einfaches Begräbnis 4 000 Euro: zwischen 2 000 und 3 000 Euro). -/
theorem frage_begraebnis :
    bestattungskosten ⟨2027, 1, 1⟩ 500000 200000 400000 = some ⟨200000, 300000⟩ := by
  decide

open AustrianLawLean.TMSG.Sonstige in
/-- **Frage:** Ich beziehe Mindestsicherung und habe nur eine Krankenversicherung mit Selbstbehalt. Zahlt das Land den Selbstbehalt für
    eine notwendige Behandlung?
    **Antwort:** Ja, bei einer Pflichtleistung der gesetzlichen Krankenversicherung und medizinischer Notwendigkeit (§ 7 Abs 2; VwGH
    Ro 2020/10/0030). -/
theorem frage_tmsg_selbstbehalt : selbstbehalt ⟨2027, 1, 1⟩ true ja = some ja := by
  decide

open AustrianLawLean.TMSG.Sonstige in
/-- **Frage:** Bekommt mein Arbeitgeber in Tirol dauerhaft einen Zuschuss zu meinen Lohnkosten?
    **Antwort:** Nein. Die Hilfe zur Arbeit gibt es nur für arbeitsfähige und arbeitswillige Bezieher einer Grundleistung vor dem
    Regelpensionsalter (§ 11 Abs 2), und höchstens zwölf Monate, 20 Prozent der Lohnkosten und nicht mehr als 75 Prozent des Ausgangsbetrags (§ 11 Abs 1;
    Beispiel: 2 000 Euro Lohnkosten, 1 000 Euro Ausgangsbetrag angenommen: 400 Euro). -/
theorem frage_lohnzuschuss :
    lohnzuschuss ⟨2027, 1, 1⟩ 200000 100000 12 = some 40000 ∧ lohnzuschuss ⟨2027, 1, 1⟩ 200000 100000 13 = some 0 := by
  decide

open AustrianLawLean.TMSG.Verfahren in
/-- **Frage:** Ich habe den Antrag auf Mindestsicherung bei der Gemeinde meines Hauptwohnsitzes abgegeben. Zählt der Tag bei der Gemeinde?
    **Antwort:** Ja. Ein Antrag bei der Gemeinde des Hauptwohnsitzes (ohne Hauptwohnsitz: des Aufenthalts) gilt als ursprünglich richtig
    eingebracht
    (§ 29 Abs 2). -/
theorem frage_gemeinde :
    einbringungstag ⟨2027, 1, 4⟩ (some ⟨2027, 1, 4⟩) ⟨2027, 1, 20⟩ = some ⟨2027, 1, 4⟩ := by
  decide

open AustrianLawLean.TMSG.Verfahren in
/-- **Frage:** Ich habe am 30. November 2026 einen Antrag auf Grundleistungen gestellt. Endet die Höchstfrist von drei Monaten noch im
    Februar 2027?
    **Antwort:** Nein. Die Behörde muss ohne unnötigen Aufschub entscheiden; die Höchstfrist von drei Monaten laufen bis Sonntag, 28. Februar 2027, und verschieben sich auf Montag, 1. März 2027 (§ 30 Abs 1;
    §§ 32, 33 AVG). -/
theorem frage_entscheidung :
    entscheidungEnde ⟨2026, 11, 30⟩ .grundleistung = some (.am (AustrianLawLean.Grundlagen.Datum.toTag ⟨2027, 3, 1⟩)) := by
  decide +kernel

open AustrianLawLean.TMSG.Verfahren in
/-- **Frage:** Kann ich im Antrag auf Mindestsicherung auf eine Beschwerde verzichten?
    **Antwort:** Nein. Ein Beschwerdeverzicht ist im Verfahren über die Gewährung nicht zulässig (§ 31 Abs 1). -/
theorem frage_tmsg_verzicht : verzichtWirksam ⟨2027, 1, 1⟩ = some false := by
  decide

open AustrianLawLean.TMSG.Verfahren in
/-- **Frage:** Ich bin 16, lebe mit keinem Erziehungsberechtigten im gemeinsamen Haushalt und bin nicht in der Obsorge der Kinder- und Jugendhilfe. Kann ich selbst
    Mindestsicherung beantragen?
    **Antwort:** Ja. Mündige Minderjährige dürfen das in diesem Fall im eigenen Namen (§ 29 Abs 5). -/
theorem frage_selbstantrag :
    selbstantrag ⟨2027, 1, 1⟩ ⟨2010, 6, 1⟩ false false = some .jaImEigenenNamen := by
  decide +kernel

open AustrianLawLean.TMSG.Verfahren in
/-- **Frage:** Ich habe eine Änderung vom 10. Dezember 2026 erst am 29. Dezember gemeldet. War das rechtzeitig?
    **Antwort:** Nein, gemessen an den Regeln des § 33 AVG: Die zwei Wochen enden am 24. Dezember und verschieben sich auf Montag, 28.
    Dezember (§ 32; Annahmen: Frist ab der Änderung, Verschiebung nach § 33 AVG). -/
theorem frage_tmsg_anzeige : anzeigeRechtzeitig .avg33 ⟨2026, 12, 10⟩ ⟨2026, 12, 29⟩ = some nein := by
  decide +kernel

open AustrianLawLean.TMSG.Kostentragung in
/-- **Frage:** Unsere Gemeinde muss einen Vorschuss am 23. Dezember 2026 zahlen. Kommt ein Zuschlag, wenn sie erst am 4. Jänner 2027
    zahlt?
    **Antwort:** Nein. Die fünf Tage zählen ohne Wochenenden, Feiertage und den 24. Dezember; der fünfte Werktag ist der 4. Jänner
    (§ 21 Abs 9). -/
theorem frage_saeumnis :
    saeumniszuschlag ⟨2026, 12, 23⟩ ⟨2027, 2, 1⟩ (some ⟨2027, 1, 4⟩) 100000 = some 0 := by
  decide +kernel

open AustrianLawLean.TMSG.Kostentragung in
/-- **Frage:** Reichen sieben Mitglieder des Mindestsicherungsbeirats für die Beschlussfähigkeit?
    **Antwort:** Nein. Der Beirat hat fünfzehn Mitglieder, mindestens die Hälfte sind acht (§ 40 Abs 3 und 10). -/
theorem frage_tmsg_beirat : beschlussfaehig ⟨2027, 1, 1⟩ true true 7 = some false := by
  decide

end AustrianLawLean.Fragen.TirMindestsicherungVerfahren
