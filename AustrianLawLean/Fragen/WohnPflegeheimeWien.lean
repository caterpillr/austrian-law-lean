import AustrianLawLean.WrWWPG.Personal
import AustrianLawLean.WrWWPG.Konzepte
import AustrianLawLean.WrWWPG.Betriebspflichten
import AustrianLawLean.WrWWPG.Aufsicht

/-!
# Fragen zu Wohn- und Pflegeheimen in Wien

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.WohnPflegeheimeWien

open AustrianLawLean

open WrWWPG.Personal in
/-- **Frage:** Braucht ein Wiener Wohnheim für alte Menschen, das nicht pflegt, eine Pflegedienstleitung?
    **Antwort:** Nein, nach diesem Gesetz nicht. Sie ist für Pflegeheime und Pflegestationen vorgeschrieben. Direktion,
    ärztliche Verantwortung, Hygienefachkraft und Sicherheitsbeauftragten braucht jedes Heim. -/
theorem frage_pflegedienstleitung :
    zuBestellen .wohnheim .pflegedienstleitung = false ∧ zuBestellen .pflegeheim .pflegedienstleitung = true ∧
      zuBestellen .wohnheim .hygienefachkraft = true ∧ zuBestellen .wohnheim .direktion = true ∧
      zuBestellen .wohnheim .medizinischerVerantwortlicher = true ∧ zuBestellen .wohnheim .sicherheitsbeauftragter = true := by decide

open WrWWPG.Personal in
/-- **Frage:** Kann eine diplomierte Krankenpflegerin ohne Weiterbildung in Personalführung in Wien Pflegedienstleiterin eines
    Pflegeheims werden?
    **Antwort:** Nein. Neben der diplomierten Ausbildung braucht sie durch Weiterbildung hinreichende Kenntnisse in
    Organisation und Personalführung. -/
theorem frage_leitung_ohne_weiterbildung :
    geeignet { musterPflegeleitung with organisationPersonalfuehrung := .nein } .pflegedienstleitung = .nein ∧
      geeignet musterPflegeleitung .pflegedienstleitung = .ja := by decide

open WrWWPG.Betriebspflichten in
/-- **Frage:** Darf das Wiener Pflegeheim Ihrer Tante ohne deren Zustimmung sagen, wie es ihr geht?
    **Antwort:** Nein, nicht allein deshalb, weil Sie verwandt sind. Die Verschwiegenheit entfällt nur aus den Gründen des
    Gesetzes, etwa wenn Ihre Tante zustimmt oder eine gesetzliche Auskunftspflicht besteht. Gemeint ist: Es liegt keiner dieser
    Gründe vor; andere Gesetze sind nicht geprüft. Geht es um die Verständigung Ihrer Tante als namhaft gemachter
    Vertrauensperson in wesentlichen Belangen (§ 4 Abs 2 Z 7), ist die Antwort offen. -/
theorem frage_auskunft_angehoerige :
    befreit musterOhneGrund = .nein ∧ befreit { musterOhneGrund with entbunden := true } = .ja ∧
      befreit { musterOhneGrund with vertrauenspersonWesentlich := true } = .offen := by decide

open WrWWPG.Aufsicht in
/-- **Frage:** Ein Wiener Pflegeheim hat schwere Mängel, die es nicht beheben will. Muss der Magistrat den Betrieb untersagen?
    **Antwort:** Ja, ganz oder teilweise. Bloß leichte Mängel ohne unmittelbar drohende Gefahr reichen dafür nicht. -/
theorem frage_untersagung :
    zuUntersagen { musterLeichteMaengel with schwerwiegend := .ja, bereit := .nein } = .ja ∧
      zuUntersagen musterLeichteMaengel = .nein ∧
      zuUntersagen { musterLeichteMaengel with unmittelbareGefahr := .ja } = .ja := by decide

open WrWWPG.Aufsicht in
/-- **Frage:** Wie oft wird ein Wiener Pflegeheim von Amts wegen überprüft? Ist die Prüfung nach dem 2. März 2026 am 3. März
    2027 überfällig?
    **Antwort:** Ja, mindestens jährlich ist zu prüfen, bei Beschwerden unverzüglich. Am 3. März 2027 ist das Jahr überschritten, am
    2. März 2027 noch nicht (Lesart: kein Verschieben, weil beide Tage Werktage sind). -/
theorem frage_ueberpruefung :
    ueberpruefungUeberfaellig ⟨2026, 3, 2⟩ ⟨2027, 3, 3⟩ = .ja ∧ ueberpruefungUeberfaellig ⟨2026, 3, 2⟩ ⟨2027, 3, 2⟩ = .nein := by
  decide +kernel

open WrWWPG.Konzepte in
/-- **Frage:** Muss ein Wiener Pflegeheim sein Personalkonzept auf seiner Homepage veröffentlichen?
    **Antwort:** Nein. Veröffentlicht werden müssen die Betriebs- und Leistungsbeschreibung und die Heimordnung, und nur auf
    einer Homepage, die es gibt. -/
theorem frage_homepage :
    homepagePflicht .personalkonzept true = false ∧ homepagePflicht .heimordnung true = true ∧
      homepagePflicht .heimordnung false = false := by decide

end AustrianLawLean.Fragen.WohnPflegeheimeWien
