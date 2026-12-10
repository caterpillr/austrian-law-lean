import AustrianLawLean.AVG.Feiertagskalender

/-!
# Fragen: Fristende an Feiertagen

Beispielfragen an das Modul `AVG.Feiertagskalender`. Die Antworten gelten im Modell (siehe Dateikopf des
Moduls) und nur für Fristen, auf die § 33 Abs 2 AVG anzuwenden ist. Wo eine Antwort auf den Tag der
Postaufgabe abstellt, setzt sie eine verfahrensrechtliche Frist voraus (§ 33 Abs 3 AVG, siehe Dateikopf von
`AVG.Fristen`). Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Feiertagskalender

/-! ## Fristende an Feiertagen, am Karfreitag und am 24. Dezember -/

open AVG.Fristen AVG.Feiertagskalender in
/-- **Frage:** Meine Rechtsmittelfrist von vier Wochen im Verwaltungsverfahren (eine verfahrensrechtliche
    Frist) hat am Freitag, dem 17. März 2028, begonnen. Vier Wochen später ist Karfreitag, der 14. April 2028. Ist mein Schreiben noch rechtzeitig,
    wenn ich es am Dienstag nach Ostern, dem 18. April 2028, zur Post gebe?
    **Antwort:** Ja, am Dienstag noch: Karfreitag, Samstag, Ostersonntag und Ostermontag sind Tage, die
    § 33 Abs 2 AVG nennt, letzter Tag der Frist ist deshalb Dienstag, der 18. April 2028. Am Mittwoch,
    dem 19. April 2028, wäre es verspätet. -/
theorem frage_frist_endet_karfreitag :
    fristEndeWochen (kalenderJahre 2028 1) (tagNr 2028 3 17) 4 = tagNr 2028 4 18 ∧
    rechtzeitigMitPostlauf (tagNr 2028 4 18) (tagNr 2028 4 18) = true ∧
    rechtzeitigMitPostlauf (tagNr 2028 4 18) (tagNr 2028 4 19) = false := by
  decide

open AVG.Fristen AVG.Feiertagskalender in
/-- **Frage:** Das Ende meiner Rechtsmittelfrist im Verwaltungsverfahren (eine verfahrensrechtliche Frist)
    fällt rechnerisch auf Mittwoch, den 24. Dezember 2025. Muss mein Schreiben noch vor Weihnachten zur Post?
    **Antwort:** Nein: Der 24. Dezember, die beiden Weihnachtsfeiertage, der Samstag und der Sonntag sind
    Tage, die § 33 Abs 2 AVG nennt. Letzter Tag der Frist ist Montag, der 29. Dezember 2025; am
    Dienstag, dem 30. Dezember 2025, wäre es verspätet. -/
theorem frage_frist_endet_heiliger_abend :
    verschiebe (kalenderJahre 2025 1) maxVerschiebung (tagNr 2025 12 24) = tagNr 2025 12 29 ∧
    rechtzeitigMitPostlauf (tagNr 2025 12 29) (tagNr 2025 12 29) = true ∧
    rechtzeitigMitPostlauf (tagNr 2025 12 29) (tagNr 2025 12 30) = false := by
  decide

open AVG.Fristen AVG.Feiertagskalender in
/-- **Frage:** Ist der Karfreitag ein gesetzlicher Feiertag nach dem Feiertagsruhegesetz?
    **Antwort:** Nein: Die Liste des Feiertagsruhegesetzes nennt den Karfreitag nicht (hier für 2028
    gerechnet, mit den dreizehn Tagen aus `ARG.Feiertage.feiertage`, die dieselben sind wie im
    Feiertagsruhegesetz). § 33 Abs 2 AVG nennt ihn aber eigens, deshalb verschiebt er trotzdem das Ende einer
    Frist. -/
theorem frage_karfreitag_gesetzlicher_feiertag :
    (ARG.Feiertage.feiertage 2028).contains (karfreitag 2028) = false ∧
    frei (kalenderJahre 2028 1) (karfreitag 2028) = true := by
  decide

end AustrianLawLean.Fragen.Feiertagskalender
