import AustrianLawLean.StmkKontrollG.Kontrollinitiative
import AustrianLawLean.TirLVAG.Landesvolksanwalt
import AustrianLawLean.BgldLUAG.Umweltanwaltschaft

/-!
# Fragen: Landeskontrolle, Landesvolksanwalt und Landesumweltanwaltschaft

Beispielfragen an die Module `StmkKontrollG` (Steiermärkisches Kontrollinitiativegesetz), `TirLVAG` (Tiroler Landesvolksanwaltsgesetz)
und `BgldLUAG` (Burgenländische Landesumweltanwaltschaft). Die Zahlen der Steiermark-Fragen sind Beispielzahlen, keine Wahlberechtigten-Zahlen
des Landes.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.LandeskontrolleOmbud

open AustrianLawLean.Grundlagen
open AustrianLawLean.StmkKontrollG
open AustrianLawLean.TirLVAG
open AustrianLawLean.BgldLUAG

/-- **Frage:** Sie möchten in der Steiermark eine Kontrollinitiative starten. Angenommen, 1 000 Personen sind zum Landtag wahlberechtigt.
    Reichen 20 gültige Unterstützungen?
    **Antwort:** Ja. Zwei Prozent von 1 000 sind 20 (Steiermärkisches Kontrollinitiativegesetz, § 1 Abs 3). -/
theorem frage_lkom_stmk_zwanzig : erreichtZweiProzent 1000 20 = true := by
  decide

/-- **Frage:** Sie haben sich in der Steiermark selbst zweimal in die Liste eingetragen. Zählt das doppelt?
    **Antwort:** Nein. Eine Person zählt einmal (§ 4 Abs 2). Bei 1 000 Wahlberechtigten brauchen Sie 20 verschiedene Unterstützer; 19 reichen nicht. -/
theorem frage_lkom_stmk_doppelt : erreichtZweiProzent 1000 19 = false ∧ erreichtZweiProzent 1000 20 = true := by
  decide

/-- **Frage:** Die Landesregierung in der Steiermark hat Ihren Antrag am 2. März 2026 erhalten. Muss sie bis Ende März entscheiden?
    **Antwort:** Ja, sie muss innerhalb von vier Wochen entscheiden, also bis 30. März 2026 (§ 5 Abs 1). Das Gesetz sagt nicht, ab wann die
    Frist läuft; hier ist es der Tag des Einlangens. -/
theorem frage_lkom_stmk_vier_wochen : entscheidungRechtzeitig ⟨2026, 3, 2⟩ ⟨2026, 3, 30⟩ = .ja := by
  decide

/-- **Frage:** Sie sind Landesvolksanwalt in Tirol und wurden am 2. März 1960 geboren. Dürfen Sie nach dem 31. März 2025 noch im Amt sein?
    **Antwort:** Nein. Das Amt endet mit dem Ablauf des Monats, in dem Sie 65 werden (Tiroler Landesvolksanwaltsgesetz, § 10 Abs 1 lit c). -/
theorem frage_lkom_tir_altersgrenze : amtNachAltersgrenze ⟨1960, 3, 2⟩ ⟨2025, 4, 1⟩ = .nein := by
  decide

/-- **Frage:** In Tirol geht eine Sache nur Ihre Nachbarn an, hat aber ein öffentliches Interesse. Muss der Landesvolksanwalt sie prüfen?
    **Antwort:** Ja. Bei einem öffentlichen Interesse ist die Prüfung jedenfalls durchzuführen (§ 3 Abs 1). -/
theorem frage_lkom_tir_oeffentlich : pruefungPflicht ⟨2026, 1, 1⟩ true false .ja = .ja := by
  decide

/-- **Frage:** In Tirol sind Sie weder betroffen, noch besteht ein öffentliches Interesse. Muss der Landesvolksanwalt Ihre Beschwerde prüfen?
    **Antwort:** Nein. Er muss nicht prüfen; es steht in seinem Ermessen (§ 3 Abs 1). -/
theorem frage_lkom_tir_ermessen : pruefungPflicht ⟨2026, 1, 1⟩ true false .nein = .nein := by
  decide

/-- **Frage:** Der Landesvolksanwalt in Tirol empfiehlt einer Landesstelle am 2. März 2026, einen Missstand abzustellen. Muss die Stelle
    spätestens bis 2. Juni 2026 reagieren?
    **Antwort:** Ja, spätestens bis 2. Juni 2026 muss sie der Empfehlung entsprechen oder schriftlich begründen, warum nicht (§ 3 Abs 3).
    Ob der Tag des Zugangs gilt, sagt das Gesetz nicht; das ist eine Lesart. -/
theorem frage_lkom_tir_empfehlung : empfehlungRechtzeitig ⟨2026, 3, 2⟩ ⟨2026, 6, 2⟩ = .ja := by
  decide

/-- **Frage:** Sie sind Landesumweltanwalt im Burgenland und wurden am 15. Jänner 2026 bestellt. Sind Sie am 14. Jänner 2031 noch im Amt?
    **Antwort:** Ja. Die Bestellung gilt für fünf Jahre (Gesetz über die Burgenländische Landesumweltanwaltschaft, § 8 Abs 3). Das Gesetz
    sagt nicht, ob der Jahrestag selbst noch zählt; die Rechnung setzt voraus, dass der Tag vorher das Ende ist. -/
theorem frage_lkom_bgld_amtszeit : amtszeitWertung ⟨2026, 1, 15⟩ ⟨2031, 1, 14⟩ = .ja := by
  decide

/-- **Frage:** Kann die Landesregierung im Burgenland den Landesumweltanwalt abberufen, wenn er seine Amtspflichten grob verletzt?
    **Antwort:** Ja, sie kann es, muss es aber nicht (§ 8 Abs 6a Z 3). Diese Befugnis gibt es seit der Fassung vom 2. Februar 2023. -/
theorem frage_lkom_bgld_abberufung : abberufungMoeglich ⟨2026, 1, 1⟩ .nein .nein .ja = .ja := by
  decide

/-- **Frage:** Der Landesumweltanwalt im Burgenland legt den Bericht für die Jahre 2026 und 2027 am Freitag, 27. Oktober 2028, vor. Ist das rechtzeitig?
    **Antwort:** Ja. Der Bericht ist bis spätestens 31. Oktober 2028 zu erstatten (§ 9 Abs 1); dass der Bericht alle zwei Jahre kommt, ist eine Lesart. -/
theorem frage_lkom_bgld_bericht : berichtRechtzeitig 2027 ⟨2028, 10, 27⟩ = .ja := by
  decide

end AustrianLawLean.Fragen.LandeskontrolleOmbud
