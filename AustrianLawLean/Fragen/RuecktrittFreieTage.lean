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

/-- **Frage:** Jemand von einer Kinderbetreuung stand unangemeldet vor meiner Tür, und ich habe zu Hause unterschrieben. Vertrag
    und Belehrung habe ich am Samstag, 10. Juli 2027 bekommen, der 14. Tag ist wieder ein Samstag. Genügt es, den Rücktritt am
    Montag, 26. Juli abzusenden?
    **Antwort:** Ja, das Ende rückt auf den Montag; der Dienstag wäre zu spät. Das setzt voraus, dass Sie ein Rücktrittsrecht
    haben (für Kinderbetreuung gilt das Fern- und Auswärtsgeschäfte-Gesetz nicht, sondern das Konsumentenschutzgesetz) und
    die Belehrung vollständig war. Dass das Ende rückt, ist zu diesem Gesetz noch nicht entschieden: Am sichersten senden
    Sie bis Samstag, 24. Juli ab. -/
theorem frage_montag_nach_samstag :
    rechtzeitig ⟨2027, 7, 10⟩ .keineWare (some ⟨2027, 7, 10⟩) ⟨2027, 7, 26⟩ = some .ja ∧
    rechtzeitig ⟨2027, 7, 10⟩ .keineWare (some ⟨2027, 7, 10⟩) ⟨2027, 7, 27⟩ = some .nein := by decide +kernel

/-- **Frage:** Gleicher Fall, aber Vertrag und Belehrung habe ich am Montag, 12. Juli 2027 bekommen. Kann ich den Rücktritt
    auch noch am Dienstag, 27. Juli absenden?
    **Antwort:** Nein. Der 14. Tag ist Montag, der 26. Juli, ein Werktag; hier rückt nichts. Am sichersten senden Sie
    spätestens an diesem Tag ab. Bei einem Warenkauf läuft die Frist erst, wenn Sie die Ware haben. -/
theorem frage_einen_tag_zu_spaet :
    rechtzeitig ⟨2027, 7, 12⟩ .keineWare (some ⟨2027, 7, 12⟩) ⟨2027, 7, 27⟩ = some .nein := by decide +kernel

/-- **Frage:** Ich habe zu Hause nach einem unangemeldeten Besuch eine Kinderbetreuung vereinbart und die vollständige
    Belehrung am 12. März 2027 bekommen. Meine 14 Tage enden am Karfreitag, 26. März. Reicht der Dienstag nach Ostern?
    **Antwort:** Offen. Es ist nicht entschieden, ob der Karfreitag noch wie ein Feiertag zählt. Am sichersten senden Sie
    spätestens am Karfreitag ab; dann sind Sie jedenfalls rechtzeitig. -/
theorem frage_karfreitag :
    rechtzeitig ⟨2027, 3, 12⟩ .keineWare (some ⟨2027, 3, 12⟩) ⟨2027, 3, 30⟩ = some .offen ∧
    rechtzeitig ⟨2027, 3, 12⟩ .keineWare (some ⟨2027, 3, 12⟩) ⟨2027, 3, 26⟩ = some .ja := by decide +kernel

/-- **Frage:** Der Verkäufer hat eine Förderung als wahrscheinlich dargestellt, sie kommt nicht. Das weiß ich seit Samstag,
    3. Juli 2027, an dem ich auch schriftlich belehrt wurde. Ist der Rücktritt am Montag, 12. Juli noch rechtzeitig?
    **Antwort:** Ja. Die Woche endet am Samstag, 10. Juli, und rückt auf Montag. Angenommen ist, dass Sie nach diesem Gesetz
    zurücktreten dürfen und der Vertrag noch nicht seit einem Monat von beiden Seiten vollständig erfüllt ist (bei
    Bankverträgen über mehr als ein Jahr zählt der Monat ab dem Abschluss). Am sichersten senden Sie bis 10. Juli ab. -/
theorem frage_foerderung_woche :
    rechtzeitig3a ⟨2027, 6, 1⟩ ⟨2027, 7, 3⟩ (some ⟨2027, 7, 3⟩) none ⟨2027, 7, 12⟩ = some .ja := by decide +kernel

end AustrianLawLean.Fragen.RuecktrittFreieTage
