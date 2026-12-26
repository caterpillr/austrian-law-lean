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
/-- **Frage:** Reicht in Tirol für eine Kleinkindergartengruppe im Jahr 2026 eine pädagogische Fachkraft ohne Assistenzkraft?
    **Antwort:** Ja, das ist der Mindesteinsatz (§ 29 Abs 4 Satz 2); in einer Kindergartengruppe braucht es zusätzlich eine
    Assistenzkraft. -/
theorem frage_kleinkindergarten :
    mindesteinsatz ⟨2026, 3, 1⟩ .kleinkindergarten = some ⟨1, 0⟩ ∧ mindesteinsatz ⟨2026, 3, 1⟩ .kindergarten = some ⟨1, 1⟩ := by
  decide

open AustrianLawLean.TKBG.Personal in
/-- **Frage:** Darf in Tirol die Assistenzkraft die kranke Gruppenführung sechs Öffnungstage lang allein vertreten?
    **Antwort:** Nein nach der Befugnis des § 29 Abs 9 (höchstens fünf aufeinanderfolgende Öffnungstage, auf Anordnung des
    Erhalters). Steht keine Fachkraft zur Vertretung zur Verfügung, ist es wegen Abs 11 Satz 3 offen. -/
theorem frage_vertretung :
    alleinvertretungZulaessig ⟨2026, 3, 1⟩ true true false false .krankheit 6 = some false ∧
      alleinvertretungZulaessig ⟨2026, 3, 1⟩ true true false false .krankheit 5 = some true ∧
      alleinvertretungZulaessig ⟨2026, 3, 1⟩ true true false true .krankheit 6 = none := by
  decide

open AustrianLawLean.TKBG.Personal in
/-- **Frage:** Muss in Tirol eine leitende pädagogische Fachkraft, die 2026 die Leitung neu übernimmt, den Lehrgang in
    Führungsmanagement schon bei der Übernahme absolviert haben?
    **Antwort:** Nein, sie hat fünf Jahre ab Aufnahme Zeit (§ 33 Abs 2), wenn sie die Anstellungserfordernisse und drei
    Jahre Praxis hat. -/
theorem frage_leitung :
    leitung ⟨2026, 9, 1⟩ ⟨2026, 9, 1⟩ ⟨true, 48, false, false, false⟩ = some (.mitNachholfrist ⟨2031, 9, 1⟩) := by
  decide

open AustrianLawLean.TKBG.Foerderung in
/-- **Frage:** Bekommt ein privater Erhalter in Tirol für die erste Kindergartengruppe mit 40 Wochenstunden im Herbst 2026
    140 v.H. des Referenzbetrags?
    **Antwort:** Ja, nach § 38a Abs 4 lit a (ohne Doppelbesetzung; die Leitung zählt eigens: 7 v.H.). Der Referenzbetrag ist
    bis 31. Dezember 2026 die Entlohnungsstufe 6, danach Stufe 8. -/
theorem frage_foerderung :
    beitragGruppe ⟨2026, 9, 1⟩ ⟨.kindergarten, 1, false, 40, 0⟩ = some 140 ∧ referenzStufe ⟨2026, 9, 1⟩ = some 6 ∧
      referenzStufe ⟨2027, 1, 1⟩ = some 8 := by
  decide

open AustrianLawLean.TKBG.Foerderung in
/-- **Frage:** Bekommt eine vom Land Tirol erhaltene Einrichtung diese Förderung?
    **Antwort:** Nein (§ 38 Abs 2). -/
theorem frage_land_erhalter :
    foerderungImKindergartenjahr ⟨2026, 9, 1⟩ .bundOderLand [⟨.krippe, 1, false, 40, 0⟩] = some 0 := by
  decide

open AustrianLawLean.TKBG.Errichtung in
/-- **Frage:** Genügt in Tirol ein Gruppenraum mit 48 m² für 20 Kinder?
    **Antwort:** Nein, es braucht mindestens 2,5 m² je Kind, also 50 m² (§ 12 Abs 2 lit a). -/
theorem frage_raum : flaecheReicht 4800 20 = false ∧ flaecheReicht 5000 20 = true := by decide

open AustrianLawLean.TKBG.Errichtung in
/-- **Frage:** Gilt die Errichtung am 5. Mai 2026 als genehmigt, wenn die Tiroler Landesregierung die vollständige Anzeige vom 2. März
    2026 bis dahin nicht bescheidmäßig erledigt hat?
    **Antwort:** Ja (§ 13 Abs 5). Das rechnerische Ende der zwei Monate, der 2. Mai 2026, ist ein Samstag; am 4. Mai ist es
    offen, weil die Frist dann nach § 33 Abs 2 AVG noch laufen kann. -/
theorem frage_fiktion :
    errichtungStand ⟨2026, 3, 2⟩ none false ⟨2026, 5, 4⟩ = some .offen ∧ errichtungStand ⟨2026, 3, 2⟩ none false ⟨2026, 5, 5⟩ = some .genehmigt := by
  decide

open AustrianLawLean.TKBG.Errichtung in
/-- **Frage:** Darf die Tiroler Landesregierung den Betrieb wegen eines unbehebbaren Mangels, der das Kindeswohl erheblich und
    unmittelbar gefährdet, befristet untersagen statt die Genehmigung zu entziehen?
    **Antwort:** Nein: Die Untersagung nach § 42 Abs 2 setzt einen behebbaren Mangel voraus, die Genehmigung ist zu entziehen
    (§ 42 Abs 3 lit d; so auch LVwG Tirol, LVwG-2014/32/2243-2). -/
theorem frage_unbehebbar :
    aufsichtsmassnahmen ⟨.nein, .ja, false, false, false, .nein⟩ = ⟨.nein, .nein, .ja⟩ := by
  decide

open AustrianLawLean.TKBG.Strafen in
/-- **Frage:** Droht in Tirol einem Erhalter, der ohne Genehmigung Tagesbetreuung ausübt, eine Strafe von mehr als 700 Euro?
    **Antwort:** Nein, höchstens 700 Euro (§ 48 Abs 2 lit a). -/
theorem frage_strafe : hoechststrafe ⟨2026, 3, 1⟩ .tagesbetreuung = some 70000 := by decide

end AustrianLawLean.Fragen.KinderbildungEinrichtung
