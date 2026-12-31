import AustrianLawLean.KrntPPAG.Anwaltschaft
import AustrianLawLean.StmkPPOG.Vertretung
import AustrianLawLean.WrPPAG.Anwaltschaft

/-!
# Fragen: Patientenschutz und Pflegeanwaltschaften in Kärnten, der Steiermark und Wien

Keine Rechtsauskunft. Siehe README.

Die Antworten gelten für die Fassungen, die am 1. Jänner 2027 in Kraft sind, mit den Stichtagen der Module (Kärnten § 1 und § 4 seit
1. September 2025, Steiermark § 2 Abs 4a seit 21. März 2019 und § 3 Abs 7 seit 1. Jänner 2014, Wien seit 19. August 2011).
Vor diesen Tagen ist die Antwort `offen`, weil die frühere Fassung nicht gelesen ist.
-/

namespace AustrianLawLean.Fragen.PatientenPflegeLaender

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- **Frage (Kärnten):** Sie wurden in einem Kärntner Krankenhaus behandelt und sind mit der Behandlung unzufrieden. Ist die Kärntner
Patientenanwaltschaft für Ihre Beschwerde zuständig?
    **Antwort:** Ja. Die Patientenanwaltschaft nimmt Beschwerden über Krankenanstalten entgegen (§ 1 Abs 1 des Kärntner Patienten- und
    Pflegeanwaltschaftsgesetzes). Für Beschwerden, die vor dem 1. September 2025 vorgebracht wurden, ist die Antwort offen. -/
theorem frage_ktn_krankenhaus_beschwerde :
    KrntPPAG.Anwaltschaft.patientenZustaendig ⟨2026, 12, 29⟩ .krankenanstalt = .ja := by
  decide +kernel

/-- **Frage (Kärnten):** Ihre pflegebedürftige Mutter liegt in einem Kärntner Krankenhaus. Ist für ihre Pflege dort die Kärntner Pflegeanwaltschaft zuständig?
    **Antwort:** Nein. Die Pflege von Personen in Krankenanstalten ist von der Zuständigkeit der Pflegeanwaltschaft ausgenommen (§ 4 Abs 2).
    Beschwerden über die Behandlung im Krankenhaus gehören zur Patientenanwaltschaft (§ 1 Abs 1). -/
theorem frage_ktn_pflege_krankenhaus :
    KrntPPAG.Anwaltschaft.pflegeanwaltZustaendig ⟨2026, 12, 29⟩ .ja .ja .nein .nein = .nein := by
  decide +kernel

/-- **Frage (Kärnten):** Der Kärntner Pflegeanwalt wird im Jahr 2027 65 Jahre alt. Muss er sein Amt schon am Geburtstag abgeben?
    **Antwort:** Nein. Die Bestellung endet mit Ablauf des Jahres, in dem er das 65. Lebensjahr vollendet (§ 5 Abs 4 lit c). Durch das Alter ist sie am
    31. Dezember 2027 noch nicht beendet, am 1. Jänner 2028 schon. -/
theorem frage_ktn_pflegeanwalt_alter :
    KrntPPAG.Anwaltschaft.pflegeanwaltAltersEnde ⟨2027, 12, 31⟩ ⟨1962, 6, 1⟩ = .nein ∧
      KrntPPAG.Anwaltschaft.pflegeanwaltAltersEnde ⟨2028, 1, 1⟩ ⟨1962, 6, 1⟩ = .ja := by
  decide +kernel

/-- **Frage (Steiermark):** Die Patientenombudsschaft kündigt am 1. März eine Sprechstunde in einem steirischen Pflegeheim für den
15. März an. Ist die Ankündigung rechtzeitig?
    **Antwort:** Ja. Die Sprechstunden sind spätestens 14 Tage im Voraus bekannt zu geben (§ 2 Abs 4a Z 2 des steirischen Gesetzes). -/
theorem frage_stmk_sprechstunde :
    StmkPPOG.Vertretung.sprechstundeRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 3, 15⟩ = .ja := by
  decide +kernel

/-- **Frage (Steiermark):** Eine steirische Krankenanstalt gibt der Patientenvertretung trotz nachweislicher Aufforderung mit angemessener
Frist keine Auskünfte. Ist das strafbar?
    **Antwort:** Ja, als Verwaltungsübertretung mit einer Geldstrafe bis zu 5 000 Euro (§ 4a Abs 1). Die Strafe befreit nicht von der
    Auskunftspflicht (§ 4a Abs 2). -/
theorem frage_stmk_ombud_strafe :
    StmkPPOG.Vertretung.strafbarkeit ⟨2026, 12, 29⟩ .ja .nein .ja .ja = .ja ∧
      StmkPPOG.Vertretung.strafrahmenSteht ⟨2026, 12, 29⟩ 500000 = .ja := by
  decide +kernel

/-- **Frage (Steiermark):** Darf die Landesregierung die Patientenombudsfrau abberufen, wenn sie gesundheitlich ihre Funktion nicht mehr
ausüben kann?
    **Antwort:** Ja, sie darf: Das ist ein wichtiger Grund (§ 3 Abs 7 Z 3). Ob sie abberufen wird, entscheidet die Landesregierung mit Bescheid. -/
theorem frage_stmk_ombud_abberufung :
    StmkPPOG.Vertretung.abberufungWichtigerGrund ⟨2026, 12, 29⟩ .nein .nein .ja .nein = .ja := by
  decide +kernel

/-- **Frage (Wien):** Die Leitung der Wiener Pflege-, Patientinnen- und Patientenanwaltschaft will zurücktreten. Ihre schriftliche Verzichtserklärung geht am 10. Mai 2027
bei der Landesregierung ein. Ab wann ist die Person nicht mehr im Amt?
    **Antwort:** Ab dem 11. Mai 2027. Der Verzicht wird mit dem Ablauf des Tages des Einlangens wirksam (Art. 1 § 4 Abs 2 Satz 2). -/
theorem frage_wr_verzicht :
    WrPPAG.Anwaltschaft.verzichtImAmt ⟨2027, 5, 10⟩ ⟨2027, 5, 11⟩ = .nein := by
  decide +kernel

/-- **Frage (Wien):** Muss die Wiener Pflege-, Patientinnen- und Patientenanwaltschaft ihren Bericht über das Vorjahr bis zum 30. September abgeben?
    **Antwort:** Ja, spätestens bis 30. September jeden Jahres (Art. 1 § 6). Fällt der 30. September auf einen Samstag oder Sonntag, ist offen,
    ob der folgende Montag noch genügt. -/
theorem frage_wr_bericht :
    WrPPAG.Anwaltschaft.berichtRechtzeitig ⟨2026, 9, 30⟩ 2026 = .ja ∧
      WrPPAG.Anwaltschaft.berichtRechtzeitig ⟨2026, 10, 1⟩ 2026 = .nein := by
  decide +kernel

end AustrianLawLean.Fragen.PatientenPflegeLaender
