import AustrianLawLean.TKBG.Oeffnungszeiten
import AustrianLawLean.TKBG.Inklusion
import AustrianLawLean.TKBG.Flexibel
import AustrianLawLean.TKBG.Tagesbetreuung

/-!
# Fragen: Kinderbetreuung in Tirol (Öffnungszeiten, Stützstunden, Waldkindergarten, Tagesmütter)

Beispielfragen an die Module zu §§ 11, 18, 21, 21a, 31a, 43 und 44 des Tiroler Kinderbildungs- und
Kinderbetreuungsgesetzes. Die Antworten gelten im Modell (siehe Dateiköpfe). Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.KinderbildungInklusion

open AustrianLawLean.Grundlagen

open AustrianLawLean.TKBG.Oeffnungszeiten in
/-- **Frage:** Muss ein Kindergarten in Tirol, der um 13.00 Uhr schließt, ein Mittagessen anbieten?
    **Antwort:** Nein, nach § 11 Abs 2 besteht keine Pflicht: Die Bestimmung verlangt das Mittagessen bei einer
    Tagesöffnungszeit nach 13.00 Uhr. -/
theorem frage_mittagessen : mittagessenPflicht (13 * 60) = false ∧ mittagessenPflicht (13 * 60 + 1) = true := by
  decide

open AustrianLawLean.TKBG.Oeffnungszeiten in
/-- **Frage:** Darf ein Tiroler Kindergarten am 27. Dezember 2026 öffnen?
    **Antwort:** Nein. Der 27. Dezember 2026 ist ein Sonntag; an Sonntagen und gesetzlichen Feiertagen ist geschlossen
    zu halten. -/
theorem frage_kindergarten_sonntag : geschlossenZuHalten ⟨2026, 12, 27⟩ = true := by decide

open AustrianLawLean.TKBG.Inklusion in
/-- **Frage:** Reicht in Tirol eine außergewöhnlich belastende Gruppe allein für Stützstunden, wenn die Analyse
    befürwortet und keine anderen Maßnahmen möglich sind, der Bildungsauftrag aber auch so erfüllbar wäre?
    **Antwort:** Offen. Ob „sonst nicht erfüllbar“ auch die belastende Konstellation meint, sagt der Satzbau nicht. -/
theorem frage_stuetzstunden :
    stuetzstundenPflicht
      { analyseBefuerwortend := true, belastendeKonstellation := .ja, integrationNurMitStunden := .nein,
        auftragSonstUnerfuellbar := .nein, keineAnderenMassnahmen := .ja } = .offen := by
  decide

open AustrianLawLean.TKBG.Inklusion in
/-- **Frage:** Ein Erhalter in Tirol hat am 1. September 2026 die Gruppe mit erhöhtem Unterstützungsbedarf vollständig angezeigt
    und bis 11. November 2026 nichts gehört. Gilt sie als genehmigt?
    **Antwort:** Ja. Die zehn Wochen sind am 10. November abgelaufen. Das gilt für die Gruppe. Für Stützstunden verlangt
    § 18 Abs 1 eine befürwortende Analyse des Landes; ob die Genehmigung sie ersetzt, sagt der Text nicht. -/
theorem frage_stuetzstunden_fiktion : anzeigeStand ⟨2026, 9, 1⟩ none false ⟨2026, 11, 11⟩ = some .genehmigt := by decide

open AustrianLawLean.TKBG.Inklusion in
/-- **Frage:** Darf in Tirol jemand ohne pädagogische Fachausbildung mit Sprachdiplom C1, aber ohne den Lehrgang, in der
    frühen sprachlichen Förderung eingesetzt werden?
    **Antwort:** Nein. § 31a verlangt neben den Deutschkenntnissen auch die Qualifikation entsprechend dem Lehrgang. -/
theorem frage_sprachfoerderung_ohne_lehrgang : sprachfoerderungErlaubt false .diplom false = .nein := by decide

open AustrianLawLean.TKBG.Flexibel in
/-- **Frage:** Darf ein zweijähriges Kind in eine Tiroler Waldkindergartengruppe?
    **Antwort:** Nein. Eine Alterserweiterung ist dort nur mit schulpflichtigen Kindern zulässig. -/
theorem frage_wald_zweijaehrige : waldAufnahmeZulaessig .krippenalter = false := by decide

open AustrianLawLean.TKBG.Flexibel in
/-- **Frage:** Darf eine Tiroler Waldkindergartengruppe (keine Integrationsgruppe) 18 Kinder haben, wenn eine dritte Betreuungsperson da ist?
    **Antwort:** Ja. Bis zu 20 Kinder mit dritter Person ab dem 17. Kind; ohne sie höchstens 16. -/
theorem frage_wald_achtzehn : waldKinderzahl true false 18 = .ja ∧ waldKinderzahl false false 18 = .nein := by decide

open AustrianLawLean.TKBG.Tagesbetreuung in
/-- **Frage:** Kann eine Tagesmutter in Tirol ohne Risikoanalyse eine Genehmigung verlangen, wenn auch keine Bedingung
    oder Auflage die Erfüllung sicherstellen kann?
    **Antwort:** Nein. Die Pflicht zur Erteilung setzt nach § 43 Abs 1 eine verordnungsgemäße Risikoanalyse voraus
    (Lesart: ohne sie besteht kein Anspruch aus diesem Satz). -/
theorem frage_risikoanalyse : genehmigungZuErteilen .ja false .nein = .nein := by decide

open AustrianLawLean.TKBG.Tagesbetreuung in
/-- **Frage:** Fördert das Land Tirol eine Tagesbetreuung, für die die Eltern nichts zahlen?
    **Antwort:** Nein. Ohne Elternbeitrag darf die Förderung nicht gewährt werden. -/
theorem frage_elternbeitrag : foerderungGewaehrbar false = .nein := by decide

end AustrianLawLean.Fragen.KinderbildungInklusion
