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
/-- **Frage:** Ihre Mutter ist in Tirol gestorben und hat 2 000 Euro hinterlassen. Zahlt die Tiroler Mindestsicherung
    das ganze Begräbnis?
    **Antwort:** Nein. In Tirol werden höchstens die Kosten eines einfachen Begräbnisses übernommen, soweit der
    Nachlass sie nicht deckt. Wie viel genau, ist offen. Kostet das Begräbnis 5 000 Euro und ein einfaches 4 000 Euro,
    sind es zwischen 2 000 und 3 000 Euro. -/
theorem frage_begraebnis :
    bestattungskosten ⟨2027, 1, 1⟩ 500000 200000 400000 = some ⟨200000, 300000⟩ := by
  decide

open AustrianLawLean.TMSG.Sonstige in
/-- **Frage:** Sie beziehen in Tirol Mindestsicherung und haben eine Krankenversicherung mit Selbstbehalt. Übernimmt
    die Tiroler Mindestsicherung den Selbstbehalt für eine notwendige Behandlung?
    **Antwort:** Ja, in Tirol, wenn es eine Pflichtleistung der gesetzlichen Krankenversicherung ist und die
    Behandlung medizinisch notwendig ist. So hat es auch der österreichische Verwaltungsgerichtshof gesehen. -/
theorem frage_tmsg_selbstbehalt : selbstbehalt ⟨2027, 1, 1⟩ true ja = some ja := by
  decide

open AustrianLawLean.TMSG.Sonstige in
/-- **Frage:** Sie arbeiten in Tirol und beziehen Mindestsicherung. Bekommt Ihr Arbeitgeber dauerhaft einen Zuschuss
    zu Ihren Lohnkosten?
    **Antwort:** Nein. In Tirol läuft der Zuschuss höchstens zwölf Monate. Er beträgt 20 Prozent der Lohnkosten, aber
    höchstens 75 Prozent des Ausgangsbetrags. Es gibt ihn nur für arbeitsfähige und arbeitswillige Personen mit
    Grundleistung vor dem Regelpensionsalter. Bei 2 000 Euro Lohnkosten und 1 000 Euro Ausgangsbetrag sind es 400 Euro
    im Monat. -/
theorem frage_lohnzuschuss :
    lohnzuschuss ⟨2027, 1, 1⟩ 200000 100000 12 = some 40000 ∧ lohnzuschuss ⟨2027, 1, 1⟩ 200000 100000 13 = some 0 := by
  decide

open AustrianLawLean.TMSG.Verfahren in
/-- **Frage:** Sie geben in Tirol den Antrag auf Mindestsicherung bei der Gemeinde Ihres Hauptwohnsitzes ab. Zählt
    dieser Tag?
    **Antwort:** Ja. In Tirol gilt ein Antrag bei dieser Gemeinde als richtig eingebracht. Haben Sie keinen
    Hauptwohnsitz, gilt das für die Gemeinde Ihres Aufenthalts. -/
theorem frage_gemeinde :
    einbringungstag ⟨2027, 1, 4⟩ (some ⟨2027, 1, 4⟩) ⟨2027, 1, 20⟩ = some ⟨2027, 1, 4⟩ := by
  decide

open AustrianLawLean.TMSG.Verfahren in
/-- **Frage:** Ihr Antrag auf Grundleistungen der Mindestsicherung ist in Tirol am 30. November 2026 eingelangt. Endet
    die Höchstfrist für die Entscheidung noch im Februar 2027?
    **Antwort:** Nein. Die Behörde in Tirol muss ohne unnötigen Aufschub entscheiden, spätestens in drei Monaten.
    Diese enden rechnerisch am Sonntag, 28. Februar 2027, daher ist Montag, der 1. März, der letzte Tag. Für
    Grundleistungen an bestimmte Fremde gilt diese Frist nicht. -/
theorem frage_entscheidung :
    entscheidungEnde ⟨2026, 11, 30⟩ .grundleistung = some (.am (AustrianLawLean.Grundlagen.Datum.toTag ⟨2027, 3, 1⟩)) := by
  decide +kernel

open AustrianLawLean.TMSG.Verfahren in
/-- **Frage:** Können Sie in Tirol im Antrag auf Mindestsicherung auf eine Beschwerde verzichten?
    **Antwort:** Nein. In Tirol ist ein Verzicht auf die Beschwerde im Verfahren über die Mindestsicherung nicht
    zulässig. -/
theorem frage_tmsg_verzicht : verzichtWirksam ⟨2027, 1, 1⟩ = some false := by
  decide

open AustrianLawLean.TMSG.Verfahren in
/-- **Frage:** Sie sind 16, leben in Tirol ohne Erziehungsberechtigte im Haushalt und sind nicht in der Obsorge der
    Kinder- und Jugendhilfe. Können Sie selbst Mindestsicherung beantragen?
    **Antwort:** Ja. In Tirol dürfen Sie das in diesem Fall ab 14 Jahren in eigenem Namen. -/
theorem frage_selbstantrag :
    selbstantrag ⟨2027, 1, 1⟩ ⟨2010, 6, 1⟩ false false = some .jaImEigenenNamen := by
  decide +kernel

open AustrianLawLean.TMSG.Verfahren in
/-- **Frage:** Sie beziehen in Tirol Mindestsicherung, und am 10. Dezember 2026 ändert sich etwas Wichtiges. Sie geben
    die Meldung am 29. Dezember zur Post. War das rechtzeitig?
    **Antwort:** Nein, wenn die Frist am Tag der Änderung beginnt. In Tirol haben Sie zwei Wochen Zeit. Diese enden am
    24. Dezember und verschieben sich auf Montag, den 28. Dezember. -/
theorem frage_tmsg_anzeige : anzeigeRechtzeitig .avg33 ⟨2026, 12, 10⟩ ⟨2026, 12, 29⟩ = some nein := by
  decide +kernel

open AustrianLawLean.TMSG.Kostentragung in
/-- **Frage:** Sie führen in Tirol eine Gemeinde und zahlen einen am 23. Dezember 2026 fälligen Vorschuss erst am 4.
    Jänner 2027. Kommt ein Säumniszuschlag dazu?
    **Antwort:** Nein. In Tirol zählen bei den fünf Tagen Wochenenden, Feiertage und der 24. Dezember nicht mit. Der
    fünfte Werktag ist der 4. Jänner 2027. -/
theorem frage_saeumnis :
    saeumniszuschlag ⟨2026, 12, 23⟩ ⟨2027, 2, 1⟩ (some ⟨2027, 1, 4⟩) 100000 = some 0 := by
  decide +kernel

open AustrianLawLean.TMSG.Kostentragung in
/-- **Frage:** Sie sitzen im Tiroler Mindestsicherungsbeirat. Reichen sieben anwesende Mitglieder für die
    Beschlussfähigkeit?
    **Antwort:** Nein. In Tirol muss mindestens die Hälfte der Mitglieder anwesend sein. Sind für Mindestsicherung,
    Finanzen und Gemeinden drei verschiedene Mitglieder der Landesregierung zuständig, hat der Beirat fünfzehn
    Mitglieder, und es braucht acht. -/
theorem frage_tmsg_beirat : beschlussfaehig ⟨2027, 1, 1⟩ true true 7 = some false := by
  decide

end AustrianLawLean.Fragen.TirMindestsicherungVerfahren
