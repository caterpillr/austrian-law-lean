import AustrianLawLean.TKBG.Foerderung
import AustrianLawLean.TKBG.Personal
import AustrianLawLean.TKBG.Errichtung
import AustrianLawLean.TKBG.Strafen

/-!
# Fragen: Betrieb von Kinderbetreuungseinrichtungen in Tirol

Beispielfragen an die Module zum Tiroler Kinderbildungs- und Kinderbetreuungsgesetz: Personal, Förderung, Errichtung, Aufsicht
und Strafen. Die Antworten gelten im Modell und unter den genannten Annahmen. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.KinderbildungEinrichtung

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)

open AustrianLawLean.TKBG.Personal in
/-- **Frage:** Reicht in Tirol im Jahr 2026 für Ihre Kleinkindergartengruppe eine pädagogische Fachkraft ohne Assistenzkraft?
    **Antwort:** Ja. In Tirol ist das die Mindestbesetzung. Eine Kindergartengruppe braucht zusätzlich eine Assistenzkraft. -/
theorem frage_kleinkindergarten :
    mindesteinsatz ⟨2026, 3, 1⟩ .kleinkindergarten = some ⟨1, 0⟩ ∧ mindesteinsatz ⟨2026, 3, 1⟩ .kindergarten = some ⟨1, 1⟩ := by
  decide

open AustrianLawLean.TKBG.Personal in
/-- **Frage:** Ihre Gruppenleitung in Tirol ist 2026 krank, eine andere Fachkraft könnte vertreten. Darf stattdessen die
    Assistenzkraft Ihre Gruppe sechs Öffnungstage allein betreuen?
    **Antwort:** Nein. In Tirol darf sie das höchstens fünf aufeinanderfolgende Öffnungstage, und nur auf Anordnung des
    Erhalters. Steht keine Fachkraft als Vertretung zur Verfügung, ist es offen. -/
theorem frage_vertretung :
    alleinvertretungZulaessig ⟨2026, 3, 1⟩ true true false false .krankheit 6 = some false ∧
      alleinvertretungZulaessig ⟨2026, 3, 1⟩ true true false false .krankheit 5 = some true ∧
      alleinvertretungZulaessig ⟨2026, 3, 1⟩ true true false true .krankheit 6 = none := by
  decide

open AustrianLawLean.TKBG.Personal in
/-- **Frage:** Sie übernehmen 2026 in Tirol neu die Leitung einer Einrichtung. Müssen Sie den Lehrgang in Führungsmanagement
    schon bei der Übernahme haben?
    **Antwort:** Nein. In Tirol haben Sie dafür fünf Jahre ab der Übernahme Zeit. Voraussetzung ist, dass Sie die
    Anstellungserfordernisse und drei Jahre Praxis mitbringen. -/
theorem frage_leitung :
    leitung ⟨2026, 9, 1⟩ ⟨2026, 9, 1⟩ ⟨true, 48, false, false, false⟩ = some (.mitNachholfrist ⟨2031, 9, 1⟩) := by
  decide

open AustrianLawLean.TKBG.Foerderung in
/-- **Frage:** Bekommen Sie als privater Erhalter in Tirol im Herbst 2026 für Ihre erste Kindergartengruppe mit 40 Wochenstunden
    140 Prozent des Referenzbetrags?
    **Antwort:** Ja. In Tirol gibt es für diese Gruppe 140 Prozent. Die Leitung wird zusätzlich mit 7 Prozent gefördert. Der
    Referenzbetrag richtet sich 2026 nach der Entlohnungsstufe 6, ab 2027 nach Stufe 8. -/
theorem frage_foerderung :
    beitragGruppe ⟨2026, 9, 1⟩ ⟨.kindergarten, 1, false, 40, 0⟩ = some 140 ∧ beitragLeitung 1 = 7 ∧ referenzStufe ⟨2026, 9, 1⟩ = some 6 ∧
      referenzStufe ⟨2027, 1, 1⟩ = some 8 := by
  decide

open AustrianLawLean.TKBG.Foerderung in
/-- **Frage:** Sie arbeiten in Tirol in einer Kinderkrippe, die das Land erhält. Gibt es für deren Personal die Förderung des
    Personalaufwands?
    **Antwort:** Nein. In Tirol gibt es diese Förderung nicht für Einrichtungen, die der Bund oder das Land erhält. -/
theorem frage_land_erhalter :
    foerderungImKindergartenjahr ⟨2026, 9, 1⟩ .bundOderLand [⟨.krippe, 1, false, 40, 0⟩] = some 0 := by
  decide

open AustrianLawLean.TKBG.Errichtung in
/-- **Frage:** Reicht Ihnen in Tirol ein Gruppenraum mit 48 m² für 20 Kinder?
    **Antwort:** Nein. In Tirol braucht es mindestens 2,5 m² je Kind, für 20 Kinder also 50 m². -/
theorem frage_raum : flaecheReicht 4800 20 = false ∧ flaecheReicht 5000 20 = true := by decide

open AustrianLawLean.TKBG.Errichtung in
/-- **Frage:** Sie haben in Tirol am 2. März 2026 Ihre neue Kinderbetreuungseinrichtung vollständig angezeigt, und bis 5. Mai
    2026 kam kein Bescheid der Landesregierung. Gilt die Errichtung dann als genehmigt?
    **Antwort:** Ja. In Tirol gilt sie als genehmigt, wenn die Landesregierung nicht binnen zwei Monaten mit Bescheid
    entscheidet. Die Frist endet rechnerisch am Samstag, dem 2. Mai. Am Montag, dem 4. Mai, ist die Frage noch offen. -/
theorem frage_fiktion :
    errichtungStand ⟨2026, 3, 2⟩ none false ⟨2026, 5, 4⟩ = some .offen ∧ errichtungStand ⟨2026, 3, 2⟩ none false ⟨2026, 5, 5⟩ = some .genehmigt := by
  decide

open AustrianLawLean.TKBG.Errichtung in
/-- **Frage:** Ein Mangel in Ihrer Tiroler Kinderbetreuungseinrichtung ist unbehebbar und gefährdet das Kindeswohl erheblich und
    unmittelbar. Darf die Landesregierung den Betrieb dann bloß befristet untersagen?
    **Antwort:** Nein. In Tirol ist eine Untersagung auf Zeit nur bei behebbaren Mängeln vorgesehen. Hier ist die Genehmigung
    zu entziehen. -/
theorem frage_unbehebbar :
    aufsichtsmassnahmen ⟨.nein, .ja, false, false, false, .nein⟩ = ⟨.nein, .nein, .ja⟩ := by
  decide

open AustrianLawLean.TKBG.Strafen in
/-- **Frage:** Sie üben in Tirol ohne Genehmigung Tagesbetreuung aus. Droht Ihnen eine Strafe von mehr als 700 Euro?
    **Antwort:** Nein. In Tirol drohen dafür höchstens 700 Euro. -/
theorem frage_strafe : hoechststrafe ⟨2026, 3, 1⟩ .tagesbetreuung = some 70000 := by decide

end AustrianLawLean.Fragen.KinderbildungEinrichtung
