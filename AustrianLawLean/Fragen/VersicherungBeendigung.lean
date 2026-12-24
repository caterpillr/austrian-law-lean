import AustrianLawLean.VersVG.BeendigungAllaussagen

/-!
# Fragen: Rücktritt und Kündigung im Versicherungsvertrag

Beispielfragen zu `VersVG.Beendigung` und `VersVG.BeendigungAllaussagen` (§§ 5c, 8, 96 VersVG). Die Antworten gelten im Modell (Dateikopf der Module);
die Wertung, ob eine Belehrung ordnungsgemäß ist, steht als Annahme in der Frage. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.VersicherungBeendigung

open AustrianLawLean.VersVG.Beendigung

/-- **Frage:** Ich habe meinen Versicherungsvertrag am 5. Oktober 2026 abgeschlossen und am 20. Oktober 2026 den Versicherungsschein samt ordnungsgemäßer Rücktrittsbelehrung bekommen, die Versicherungsbedingungen
    habe ich bis heute nicht erhalten. Kann ich am 10. Dezember 2026 noch (mit Absendung der Erklärung an diesem Tag) vom Vertrag zurücktreten? **Antwort:** Nein: Das Rücktrittsrecht erlischt spätestens einen
    Monat nach Zugang des Versicherungsscheins einschließlich einer Belehrung (§ 5c Abs 5 VersVG), auch wenn die 14-Tage-Frist wegen der fehlenden
    Bedingungen nie zu laufen begann. Im Modell wäre es am Freitag, 20. November 2026 noch gegangen (ein Werktag, die Antwort hängt nicht an einer Verschiebung). Zeitlicher Anwendungsbereich: Der Vertrag ist nach dem 30. September 2026 geschlossen, es gilt
    also die Fassung von § 5c Abs 7 ab 1. Oktober 2026 (§ 191c Abs 25 VersVG); für Verträge davor gilt Abs 7 in der früheren Fassung, und das Modul zitiert nur die neue (Abs 1 bis 5 gelten für Verträge nach dem 31. Dezember 2018, § 191c Abs 22 Satz 3; eine frühere Fassung ist nicht geprüft). Annahmen: Die Belehrung war ordnungsgemäß (Abs 3 letzter Satz); der Vertrag
    ist kein Großrisiko und nicht im Fernabsatz geschlossen (Abs 7); der Monat des Abs 5 endet hier an einem Werktag (20. November 2026; sonst rückte das Ende nach § 903 ABGB, Art 5 EuFrÜb auf den nächsten Werktag), und wie für die Frist nach Abs 4 zählt auch für das Erlöschen der Tag der Absendung (Lesart des Moduls `VersVG.Beendigung`; Abs 5 sagt das nicht
    ausdrücklich). Das Nein zum 10. Dezember hängt von den beiden letzten Annahmen nicht ab. -/
theorem frage_ruecktritt_ohne_bedingungen :
    let r : Ruecktritt :=
      { grossrisiko := false, fernabsatzVerbraucher := false, zustandegekommen := ⟨2026, 10, 5⟩, scheinMitBelehrung := some ⟨2026, 10, 20⟩, abgesendet := ⟨2026, 12, 10⟩ }
    status r = .verfristet ∧ status { r with abgesendet := ⟨2026, 11, 20⟩ } = .fristLaeuftNicht := by
  decide +kernel

/-- **Frage:** Ich bin Verbraucher und habe am 1. März 2026 eine Versicherung auf fünf Jahre abgeschlossen. Kann ich sie zum 1. März 2028 kündigen? **Antwort:**
    Nein, nicht nach § 8 Abs 3 Satz 1 VersVG; andere Kündigungsrechte sind nicht geprüft (etwa nach dem Versicherungsfall, § 96, ein Sonderkündigungsrecht oder eine vertragliche Vereinbarung). Ein Verbraucher kann einen Vertrag, den er für mehr als drei Jahre eingegangen ist, zum Ende des dritten Jahres oder jedes darauffolgenden Jahres mit einer
    Frist von einem Monat kündigen (§ 8 Abs 3 Satz 1 VersVG); diese Befugnis nennt einen Weg zur Kündigung, sie schließt keinen anderen aus. Nach der Annahme des Modells ist der erste Termin dieses Weges der 1. März 2029 (Erklärung spätestens am 1. Februar 2029),
    für jeden Beginn nie vor dem dritten Jahrestag (`VersVG.BeendigungAllaussagen.verbraucher_termin_nicht_vor_drei_jahren`). Annahmen des Modells: „Ende des dritten Jahres“ ist der dritte
    Jahrestag des Versicherungsbeginns (gültiges Datum ab 2000), und die Monatsfrist wird vom Termin zurückgerechnet: Fällt ihr letzter Tag auf einen Sonntag oder Feiertag, ist nur die Erklärung bis zum vorangehenden Werktag sicher rechtzeitig, die Tage bis zum Ende der Frist sind `offen`. -/
theorem frage_verbraucher_kuendigung_zwei_jahre :
    verbraucherKuendigungZulaessig true 60 ⟨2026, 3, 1⟩ ⟨2028, 3, 1⟩ ⟨2028, 2, 1⟩ = .nein ∧
    verbraucherKuendigungZulaessig true 60 ⟨2026, 3, 1⟩ ⟨2029, 3, 1⟩ ⟨2029, 2, 1⟩ = .ja := by
  decide +kernel

/-- **Frage:** Der Versicherer hat meinen Schaden reguliert, die Verhandlungen über die Entschädigung waren am 10. März 2026 abgeschlossen. Kann ich am 10. April 2026
    noch kündigen, am 11. April 2026 auch noch? **Antwort:** Ja bis einschließlich 10. April, Nein ab 11. April (Annahmen: der Versicherungsfall ist eingetreten, § 96 Abs 1, und es ist keine abweichende Vereinbarung getroffen): Die Kündigung ist nur bis zum Ablauf eines Monats seit dem
    Abschluss der Verhandlungen über die Entschädigung zulässig (§ 96 Abs 2 Satz 1 VersVG). Das Fristende ist hier Freitag, der 10. April (ein Werktag); fiele es auf einen Samstag, Sonntag oder Feiertag, genügte der
    nächste Werktag (§ 903 ABGB, Art 5 EuFrÜb). Maßgeblich ist der Zugang der Kündigung (RS0122645). -/
theorem frage_kuendigung_nach_schaden :
    kuendigungNachFallZulaessig ⟨2026, 3, 10⟩ ⟨2026, 4, 10⟩ = .ja ∧
    kuendigungNachFallZulaessig ⟨2026, 3, 10⟩ ⟨2026, 4, 11⟩ = .nein := by
  decide +kernel

/-- **Frage:** Die Verhandlungen über die Entschädigung waren am 10. September 2026 abgeschlossen, der Monat endet also an einem
    Samstag. Kann meine Kündigung noch am Montag, 12. Oktober 2026, beim Versicherer einlangen?
    **Antwort:** Ja: Fällt der letzte Tag auf einen Samstag, Sonntag oder Feiertag, genügt der nächste Werktag (§ 903 ABGB, Art 5 EuFrÜb), am 13. Oktober
    wäre es zu spät. Angenommen: Der Versicherungsfall ist eingetreten (§ 96 Abs 1), es ist keine abweichende Vereinbarung getroffen, maßgeblich ist der Zugang, und die allgemeine Regel über das
    Fristende gilt für § 96 Abs 2 (keine Entscheidung zum VersVG dazu gefunden). -/
theorem frage_kuendigung_nach_schaden_samstag :
    kuendigungNachFallZulaessig ⟨2026, 9, 10⟩ ⟨2026, 10, 12⟩ = .ja ∧
    kuendigungNachFallZulaessig ⟨2026, 9, 10⟩ ⟨2026, 10, 13⟩ = .nein := by
  decide +kernel

end AustrianLawLean.Fragen.VersicherungBeendigung
