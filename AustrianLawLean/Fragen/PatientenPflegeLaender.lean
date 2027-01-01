import AustrianLawLean.AerzteG.Verjaehrungshemmung
import AustrianLawLean.KrntPPAG.Anwaltschaft
import AustrianLawLean.StmkPPOG.Vertretung
import AustrianLawLean.WrPPAG.Anwaltschaft

/-!
# Fragen: Patientenschutz und Pflegeanwaltschaften in Kärnten, der Steiermark und Wien

Keine Rechtsauskunft. Siehe README.

Die Antworten gelten für die Fassungen, die am 1. Jänner 2027 in Kraft sind, mit den Stichtagen der Module (Kärnten § 1 und § 4 seit
1. September 2025, § 8 seit 1. Mai 2014, Steiermark § 1 und § 2 Abs 1 seit 21. März 2019, Wien seit 19. August 2011,
§ 58a ÄrzteG seit 1. Dezember 2016).
Vor diesen Tagen ist die Antwort `offen`, weil die frühere Fassung nicht gelesen ist.
-/

namespace AustrianLawLean.Fragen.PatientenPflegeLaender

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-! ## Wer ist zuständig? -/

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

/-- **Frage (Kärnten):** Sie brauchen Pflege, leben zu Hause und wollen sich über einen mobilen Pflegedienst beschweren. Ist die Kärntner
Pflegeanwaltschaft dafür zuständig?
    **Antwort:** Ja. Sie behandelt Beschwerden in Angelegenheiten der Pflege, auch über mobile Dienste (§ 6 Abs 1 Z 2 des Kärntner
    Patienten- und Pflegeanwaltschaftsgesetzes). Anders ist es bei Menschen mit Behinderung nach dem Kärntner Chancengleichheitsgesetz
    und bei Pflege nach dem Kärntner Jugendwohlfahrtsgesetz: Diese sind ausgenommen (§ 4 Abs 2). -/
theorem frage_ktn_mobile_dienste :
    KrntPPAG.Anwaltschaft.pflegeBeschwerdeZustaendig ⟨2026, 12, 29⟩ .ja .ja .nein .nein .nein = .ja := by
  decide +kernel

/-- **Frage (Kärnten):** Sie wollen sich über eine niedergelassene Ärztin in Kärnten beschweren. Ist die Kärntner Patientenanwaltschaft
zuständig?
    **Antwort:** Ja, wenn die Ärztin der Ärztekammer für Kärnten angehört; dasselbe gilt für Mitglieder der Landeszahnärztekammer für
    Kärnten (§ 1 Abs 1). Bringen Sie Ihre Beschwerde mit den Unterlagen zur Behandlung bei der Patientenanwaltschaft vor. -/
theorem frage_ktn_niedergelassen :
    KrntPPAG.Anwaltschaft.patientenZustaendig ⟨2026, 12, 29⟩ .arzt = .ja := by
  decide +kernel

/-- **Frage (Steiermark):** Sie wollen sich in der Steiermark über einen mobilen Dienst beschweren. Nimmt sich die Patienten- und
Pflegevertretung darum an?
    **Antwort:** Ja, wenn es ein mobiler Dienst nach dem Steiermärkischen Sozialhilfegesetz ist, der nicht stationär erbracht wird (§ 1
    Abs 4 und § 2 Abs 1 des steirischen Gesetzes). Offensichtlich mutwillige Anbringen werden nicht behandelt. -/
theorem frage_stmk_mobile_dienste :
    StmkPPOG.Vertretung.aufgabeZustaendig ⟨2026, 12, 29⟩ .mobilerDienst .ja .nein .nein = .ja := by
  decide +kernel

/-- **Frage (Wien):** Sie wollen sich über die Pflege Ihres Vaters in einem Wiener Pflegeheim beschweren. Ist die Wiener Pflege-,
Patientinnen- und Patientenanwaltschaft zuständig?
    **Antwort:** Ja. Sie ist für Beschwerden in allen Angelegenheiten des Gesundheitswesens und des Pflegebereichs in Wien zuständig
    (Art. 1 § 1 und § 2 Z 1 des Wiener Gesetzes). -/
theorem frage_wr_pflegeheim :
    WrPPAG.Anwaltschaft.zustaendig ⟨2026, 12, 29⟩ .ja .ja = .ja := by
  decide +kernel

/-! ## Kosten und Verjährung -/

/-- **Frage (Kärnten):** Kostet es etwas, sich an die Kärntner Patientenanwaltschaft oder Pflegeanwaltschaft zu wenden?
    **Antwort:** Nein. Die Inanspruchnahme ist kostenlos, und es fallen auch keine Landesverwaltungsabgaben an (§ 8 Abs 1 und 2 des
    Kärntner Gesetzes). Das steiermärkische Gesetz sagt zu den Kosten nichts. -/
theorem frage_ktn_kosten :
    KrntPPAG.Anwaltschaft.kostenlos ⟨2026, 12, 29⟩ = .ja := by
  decide +kernel

/-- **Frage (Wien):** Müssen Sie Landesverwaltungsabgaben zahlen, wenn Sie sich an die Wiener Pflege-, Patientinnen- und
Patientenanwaltschaft wenden?
    **Antwort:** Nein. Landesverwaltungsabgaben sind nicht zu entrichten (Art. 1 § 8 des Wiener Gesetzes). Ob sonst Kosten anfallen
    können, sagt das Gesetz nicht. -/
theorem frage_wr_abgaben :
    WrPPAG.Anwaltschaft.verwaltungsabgabeFaellig ⟨2026, 12, 29⟩ = .nein := by
  decide +kernel

/-- **Frage:** Sie haben von einem Arzt in Österreich schriftlich Schadenersatz verlangt oder wollen das tun und ersuchen am 2. März 2027
die Patientenanwaltschaft schriftlich um Vermittlung. Läuft die Verjährung während der Vermittlung weiter?
    **Antwort:** Nein. Sie ist ab dem Tag gehemmt, an dem Ihr schriftliches Ersuchen einlangt, bis jemand Berechtigter schriftlich erklärt,
    dass die Verhandlungen gescheitert sind, höchstens aber 18 Monate (§ 58a Abs 2 und 3 Ärztegesetz 1998). Das gilt für Forderungen
    gegen Ärztinnen und Ärzte; ein mündliches Ersuchen reicht nicht. Erklärt die Gegenseite die Verhandlungen für gescheitert, zählt das
    laut Oberstem Gerichtshof erst, wenn es Ihnen zugeht. Lassen Sie sich den Eingang bestätigen. -/
theorem frage_aerzte_vermittlung :
    AerzteG.Verjaehrungshemmung.beginnDurchVermittlung true true .patientenanwaltschaft ⟨2027, 3, 2⟩ = .ab ⟨2027, 3, 2⟩ ∧
      AerzteG.Verjaehrungshemmung.hemmungEnde ⟨2027, 3, 2⟩ none = ⟨2028, 9, 2⟩ := by
  decide +kernel

end AustrianLawLean.Fragen.PatientenPflegeLaender
