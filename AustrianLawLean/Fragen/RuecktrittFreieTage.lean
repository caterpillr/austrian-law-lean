import AustrianLawLean.KSchG.RuecktrittFristende

/-!
# Fragen: Rücktritt, wenn die Frist an einem freien Tag endet

Beispielfragen zu `KSchG.RuecktrittFristende`. Die Antworten gelten im Modell; dass ein Ende am Wochenende auf den nächsten Werktag
rückt, ist eine Anwendung von Art 5 EuFrÜb und der Rechtsprechung dazu auf §§ 3 und 3a KSchG. Sie gelten für Verträge ab dem
1. Jänner 2019 (§ 41a Abs 33 KSchG).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.RuecktrittFreieTage

open AustrianLawLean.KSchG.RuecktrittFristende

/-- **Frage:** Ein Vertreter war bei mir an der Haustür. Vertrag und Belehrung habe ich am Samstag, 10. Juli 2027 bekommen, der
    14. Tag ist wieder ein Samstag. Genügt es, den Rücktritt am Montag, 26. Juli abzusenden?
    **Antwort:** Ja. Das Ende rückt auf den Montag; der Dienstag wäre zu spät. Vorausgesetzt ist, dass ein Rücktrittsrecht nach § 3
    KSchG besteht (also kein Vertrag nach dem FAGG, § 3 Abs 3 Z 4), die Urkunde vollständig ist und es um eine Dienstleistung geht; bei Waren läuft die Frist frühestens ab der
    Lieferung. -/
theorem frage_montag_nach_samstag :
    rechtzeitig ⟨2027, 7, 10⟩ .keineWare (some ⟨2027, 7, 10⟩) ⟨2027, 7, 26⟩ = some .ja ∧
    rechtzeitig ⟨2027, 7, 10⟩ .keineWare (some ⟨2027, 7, 10⟩) ⟨2027, 7, 27⟩ = some .nein := by decide +kernel

/-- **Frage:** Ich habe Vertrag und Belehrung am Montag, 12. Juli 2027 bekommen. Kann ich den Rücktritt auch noch am Dienstag,
    27. Juli absenden?
    **Antwort:** Nein. Der 14. Tag ist Montag, der 26. Juli, ein Werktag; hier rückt nichts. Vorausgesetzt ist wie oben eine
    Dienstleistung mit Rücktrittsrecht nach § 3 KSchG und vollständiger Urkunde; kommt eine Ware erst später, läuft die Frist ab
    der Lieferung. -/
theorem frage_einen_tag_zu_spaet :
    rechtzeitig ⟨2027, 7, 12⟩ .keineWare (some ⟨2027, 7, 12⟩) ⟨2027, 7, 27⟩ = some .nein := by decide +kernel

/-- **Frage:** Bei einer Dienstleistung: Meine 14 Tage enden am Karfreitag, 26. März 2027. Reicht der Dienstag nach Ostern?
    **Antwort:** Offen. Es hängt davon ab, ob der Karfreitag noch als Tag gilt, der wie ein Feiertag behandelt wird; das ist nicht
    entschieden. Wer spätestens am Karfreitag absendet, ist jedenfalls rechtzeitig. -/
theorem frage_karfreitag :
    rechtzeitig ⟨2027, 3, 12⟩ .keineWare (some ⟨2027, 3, 12⟩) ⟨2027, 3, 30⟩ = some .offen ∧
    rechtzeitig ⟨2027, 3, 12⟩ .keineWare (some ⟨2027, 3, 12⟩) ⟨2027, 3, 26⟩ = some .ja := by decide +kernel

/-- **Frage:** Die Förderung, mit der der Verkäufer geworben hat, kommt nicht. Das weiß ich seit Samstag, 3. Juli 2027, an dem ich
    auch schriftlich belehrt wurde. Ist der Rücktritt am Montag, 12. Juli noch rechtzeitig?
    **Antwort:** Ja. Die Woche endet am Samstag, 10. Juli, und rückt auf Montag. Angenommen ist, dass die Voraussetzungen des § 3a
    KSchG erfüllt sind und der Vertrag noch nicht seit einem Monat vollständig erfüllt ist. -/
theorem frage_foerderung_woche :
    rechtzeitig3a ⟨2027, 6, 1⟩ ⟨2027, 7, 3⟩ (some ⟨2027, 7, 3⟩) none ⟨2027, 7, 12⟩ = some .ja := by decide +kernel

end AustrianLawLean.Fragen.RuecktrittFreieTage
