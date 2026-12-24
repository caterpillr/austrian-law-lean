import AustrianLawLean.KSchG.Geltungsbereich
import AustrianLawLean.KSchG.Ruecktritt
import AustrianLawLean.KSchG.Reihenfolge
import AustrianLawLean.KSchG.Klauseln
import AustrianLawLean.KSchG.Wiederkehrend
import AustrianLawLean.KSchG.Gerichtsstand

/-!
# Fragen: Konsumentenschutz

Beispielfragen an die Module von AP 45. Die Antworten gelten im Modell (siehe Dateikopf der
Module). Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Konsumentenschutz

/-! ## Konsumentenschutz: Rücktritt, Klauseln, Abo und Gerichtsstand -/

open KSchG.Ruecktritt in
/-- **Frage:** Ein Vertreter hat mir an der Haustür um 800 Euro einen Staubsauger verkauft. Ich habe den
    Kontakt nicht gesucht, und es gab keine Urkunde mit Rücktrittsbelehrung. Kann ich auch nach einem halben
    Jahr noch zurücktreten, wenn der Vertrag nicht unter das Fern- und Auswärtsgeschäfte-Gesetz fällt?
    **Antwort:** Ja, im Modell nach § 3 Abs 1 KSchG: Ohne ausgefolgte Urkunde läuft die Frist zwölf Monate
    und 14 Tage (im Modell 379 Tage ab Vertragsabschluss, bei Waren ab der Besitzerlangung); nach 180 Tagen ist der Rücktritt noch rechtzeitig. Mit
    einer Urkunde am Vertragstag wäre die Frist nach 14 Tagen abgelaufen. -/
theorem frage_haustuer_nach_halbem_jahr :
    hatRuecktrittsrecht { verbrauchergeschaeft := true, ort := .ausserhalb, entgeltCent := 80000 } = true ∧
    rechtzeitig { vertragstag := 0 } 180 = true ∧
    rechtzeitig { vertragstag := 0, urkundeTag := some 0 } 180 = false := by
  decide

open KSchG.Ruecktritt in
/-- **Frage:** Ich habe in einem Geschäftslokal, ohne Werbefahrt und ohne Gewerbeordnungsverstoß, eine Küche
    gekauft und mich anders besonnen. Habe ich nach § 3 KSchG ein Rücktrittsrecht?
    **Antwort:** Nein, im Modell nicht. Wer seine Vertragserklärung in den dauernd benützten Geschäftsräumen des
    Unternehmers abgibt, hat kein Rücktrittsrecht nach § 3 Abs 1 und 2 KSchG. Anders ist es, wenn man ihn auf
    einer Werbefahrt dorthin gebracht hat. -/
theorem frage_geschaeftslokal_kein_ruecktritt :
    hatRuecktrittsrecht { verbrauchergeschaeft := true, ort := .geschaeftsraeume } = false ∧
    hatRuecktrittsrecht { verbrauchergeschaeft := true, ort := .werbefahrt } = true := by
  decide

open KSchG.Klauseln in
/-- **Frage:** In den AGB eines Händlers stehen Verzugszinsen von 14 Prozent, der Vertragszins ist 8 Prozent.
    Sind diese Verzugszinsen für mich als Verbraucher verbindlich?
    **Antwort:** Nein, nach § 6 Abs 1 Z 13 KSchG sind Verzugszinsen unverbindlich, die den Zinssatz bei
    vertragsgemäßer Zahlung um mehr als fünf Prozentpunkte pro Jahr übersteigen (hier sechs). Bei 13 Prozent
    wäre die Grenze genau eingehalten; dann greift § 6 nicht, was nicht heißt, dass die Klausel sonst zulässig
    wäre. -/
theorem frage_verzugszinsen_14_prozent :
    befund (.verzugszinsen 800 1400) { verbrauchergeschaeft := true } = .unverbindlichAbs1 ∧
    befund (.verzugszinsen 800 1300) { verbrauchergeschaeft := true } = .keinTatbestandKSchG6 := by
  decide

open KSchG.Wiederkehrend in
/-- **Frage:** Ich habe ein Zeitschriften-Abo auf unbestimmte Zeit und kündige im 14. Monat nach
    Vertragsbeginn. Wirkt meine Kündigung erst zum Monat 18 und nicht schon sofort?
    **Antwort:** Ja. Im Modell wirkt die Kündigung nach § 15 Abs 1 und 4 KSchG
    zum Monat 18, weil die Frist von zwei Monaten im Monat 16 abläuft und der nächste halbjährliche Termin der
    Monat 18 ist. Kündige ich im 17. Monat, wird es erst der Monat 24. -/
theorem frage_abo_kuendigung_monat_14 :
    anwendbar { verbrauchergeschaeft := true, lieferungOderWerkleistung := true,
                wiederholteGeldzahlungen := true, dauerMonate := none } = true ∧
    wirksamZum regelAbs1 14 = 18 ∧ wirksamZum regelAbs1 17 = 24 := by
  decide

open KSchG in
/-- **Frage:** Ich wohne in Graz und habe bei einem Wiener Unternehmen gekauft. In den AGB steht Wien als
    Gerichtsstand und Erfüllungsort. Kann mich das Unternehmen für eine Zahlungsklage in Wien klagen, bevor es
    überhaupt Streit gibt?
    **Antwort:** Nein, nach § 14 Abs 1 KSchG kann die Zuständigkeit eines Gerichts gegen den Verbraucher durch
    Vereinbarung nur im Sprengel von Wohnsitz, Aufenthalt oder Beschäftigungsort begründet werden. Im Modell
    bleibt nur Graz (nach der JN allein wäre Wien möglich). -/
theorem frage_wiener_gerichtsstand :
    let l : JN.Zustaendigkeit.Gerichtsstandslage :=
      { wohnsitze := [8010], erfuellungsort := some 1010, erfuellungsortUrkundlich := true,
        vereinbart := some 1010, vereinbartUrkundlich := true, vereinbartBestimmt := true }
    1010 ∈ JN.Zustaendigkeit.moeglicheGerichte l false true true ∧
    Gerichtsstand.moeglicheGerichteGegenVerbraucher l {} false true true = [8010] := by
  decide

open KSchG.Ruecktritt KSchG.Reihenfolge in
/-- **Frage:** Ich habe an der Haustür am 17. Februar 2023 einen Vertrag geschlossen, eine Urkunde mit Rücktrittsbelehrung
    gab es nie. Das Gesetz gibt „zwölf Monate und 14 Tage“. Endet die Frist an einem festen Tag, egal ob man erst die
    Monate und dann die Tage zählt oder umgekehrt?
    **Antwort:** Nein, in diesem Fall nicht: Erst die Monate gerechnet endet die Frist am 2. März 2024, erst die Tage
    gerechnet am 3. März 2024 (ein Tag Unterschied, weil 2024 ein Schaltjahr ist). Welche Reihenfolge das Gesetz meint,
    ist nicht entschieden (Lesart, Issue #400). Beide Daten sind rechnerische Enden und fallen auf ein Wochenende: Zum Absenden
    genügt in beiden Lesarten Montag, der 4. März (`KSchG.RuecktrittFristende.lesarten_im_wochenende_gleich`, Anwendung von Art 5
    EuFrÜb). -/
theorem frage_reihenfolge_schaltjahr :
    langesEnde .monateZuerst ⟨2023, 2, 17⟩ = AVG.Fristen.tagNr 2024 3 2 ∧
    langesEnde .tageZuerst ⟨2023, 2, 17⟩ = AVG.Fristen.tagNr 2024 3 3 := by
  decide

open KSchG.Ruecktritt KSchG.Reihenfolge in
/-- **Frage:** Ich habe an der Haustür am 3. Juni 2025 einen Vertrag ohne Urkunde mit Rücktrittsbelehrung geschlossen.
    Macht die Reihenfolge von Monaten und Tagen („zwölf Monate und 14 Tage“) für das Fristende einen Unterschied?
    **Antwort:** Nein, im Modell nicht: Die Reihenfolge wirkt sich nur aus, wenn die Frist vom 15. bis 28. Februar beginnt
    und das Beginnjahr oder das Folgejahr ein Schaltjahr ist (`abweichung_iff`); für den 3. Juni 2025 enden beide Lesarten
    am selben Tag. -/
theorem frage_reihenfolge_juni :
    langesEnde .tageZuerst ⟨2025, 6, 3⟩ = langesEnde .monateZuerst ⟨2025, 6, 3⟩ :=
  gleich_ausser_spaetfebruar ⟨2025, 6, 3⟩ (by decide) (by decide) (by decide)

end AustrianLawLean.Fragen.Konsumentenschutz
