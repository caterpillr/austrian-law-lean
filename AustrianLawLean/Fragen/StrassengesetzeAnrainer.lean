import AustrianLawLean.TirStrG.Bausperre
import AustrianLawLean.TirStrG.Enteignung
import AustrianLawLean.SbgStrG.Einmuendungen
import AustrianLawLean.NOeStrG.Wiederherstellung
import AustrianLawLean.OoeStrG.Bauwerksverfahren

/-!
# Fragen: Bausperre, Rückübereignung, Zufahrten und Bauwerke an Straßen in Tirol, Salzburg, NÖ und OÖ

Beispielfragen an die Module `TirStrG.Bausperre`, `TirStrG.Enteignung`, `SbgStrG.Einmuendungen`, `NOeStrG.Wiederherstellung` und
`OoeStrG.Bauwerksverfahren`. Die Antworten gelten im Modell (siehe Dateiköpfe); Tatsachen und Wertungen gibt der Aufrufer an.
Stand: Landesgesetze laut RIS am 28. Dezember 2026, § 26 Sbg. LStG am 1. Jänner 2027. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.StrassengesetzeAnrainer

open AustrianLawLean.Grundlagen.Wertung.Wertung

/-! ## Tirol -/

open AustrianLawLean.TirStrG.Bausperre in
/-- **Frage:** Mein Grundstück in Tirol liegt in einer Bausperre für eine neue Landesstraße. Darf ich trotzdem anbauen, wenn der Zubau aus
    Gesundheitsgründen nötig ist, obwohl er den Straßenbau erheblich erschwert?
    **Antwort:** Ja, nach dem Straßengesetz aber erst mit der Bewilligung einer Ausnahme (Baubewilligung, Abstände und andere
    Vorschriften bleiben daneben nötig). Die Behörde hat sie auf Ihren Antrag zu bewilligen: Der Schutz des
    Lebens oder der Gesundheit genügt für sich (§ 60 Abs 4 lit b). Angenommen ist, dass das Erfordernis feststeht und die Ausführung nicht schon vor der Sperre begonnen
    wurde. -/
theorem frage_tir_zubau_gesundheit :
    zulassung { art := .zubau, vorherBegonnen := false, durchVerordnung := true, erschwert := ja, schutzErforderlich := ja } = .ausnahmeZuBewilligen := by
  decide

open AustrianLawLean.TirStrG.Bausperre in
/-- **Frage:** Eine Tiroler Bausperre wurde am 3. März 2025 wirksam, eine Straßenbaubewilligung gibt es noch nicht. Gilt sie am 4. März
    2030 noch?
    **Antwort:** Nein. Die Verordnung tritt spätestens nach fünf Jahren außer Kraft (§ 60 Abs 7). Am 3. März 2030 selbst antwortet das
    Modell `offen`. Trassen der Anlage 3 sind ausgenommen: Dort besteht die Sperre kraft Gesetzes. -/
theorem frage_tir_sperre_fuenf_jahre :
    verordnungGilt ⟨2025, 3, 3⟩ none ⟨2030, 3, 4⟩ = some nein ∧ verordnungGilt ⟨2025, 3, 3⟩ none ⟨2030, 3, 3⟩ = some offen := by
  decide

open AustrianLawLean.TirStrG.Enteignung in
/-- **Frage:** Mein in Tirol für eine Straße enteignetes Grundstück bekomme ich zurück. Leben die Rechte, die durch die Enteignung
    erloschen sind (etwa ein Fruchtgenuss eines Dritten), wieder auf?
    **Antwort:** Nein, nach dem Tiroler Straßengesetz leben bei der Rückübereignung des Eigentums (§ 73 Abs 1 lit a) die nach § 71
    Abs 4 erloschenen Rechte nicht wieder auf (§ 73 Abs 2). Angenommen ist ein Ausspruch ab dem 1. Juni 2015. -/
theorem frage_tir_rechte_leben_nicht_auf :
    erloscheneRechteLebenAuf ⟨2020, 1, 1⟩ .eigentum = some false := by
  decide

/-! ## Salzburg -/

open AustrianLawLean.SbgStrG.Einmuendungen in
/-- **Frage:** Ich will meine Zufahrt in eine Salzburger Landesstraße künftig für Lastwagen eines Betriebs nutzen, baulich ändert sich
    nichts. Brauche ich eine Zustimmung?
    **Antwort:** Ja, auch die Änderung der Art oder des Ausmaßes der Benutzung braucht die Zustimmung der Landesstraßenverwaltung (§ 26 Abs 1). Angenommen
    ist, dass dieser Wechsel die Art oder das Ausmaß der Benutzung ändert. Fassung seit 23. Dezember 2026. -/
theorem frage_sbg_zufahrt_nutzung :
    brauchtZustimmung ⟨2027, 1, 4⟩ .landesstrasse .benutzungAendern = some .landesstrassenverwaltung := by
  decide

open AustrianLawLean.SbgStrG.Einmuendungen in
/-- **Frage:** Gilt das auch für eine Zufahrt in eine Salzburger Gemeindestraße?
    **Antwort:** Nein, nicht nach § 26, solange die Landesregierung die Straße nicht durch Verordnung nach § 42 erfasst hat; dann
    wäre die Zustimmung der zuständigen Straßenverwaltung nötig. Andere Vorschriften (etwa zu Gemeindestraßen) bleiben unberührt. -/
theorem frage_sbg_gemeindestrasse :
    brauchtZustimmung ⟨2027, 1, 4⟩ (.andere false) .anlegen = none
      ∧ brauchtZustimmung ⟨2027, 1, 4⟩ (.andere true) .anlegen = some .zustaendigeStrassenverwaltung := by
  decide

/-! ## Niederösterreich -/

open AustrianLawLean.NOeStrG.Wiederherstellung in
/-- **Frage:** Darf der Straßenerhalter in Niederösterreich das enteignete Grundstück verkaufen, solange ich noch Rückübereignung
    verlangen kann?
    **Antwort:** Nein, die Veräußerung ist unzulässig und nichtig, solange Ihr Anspruch nicht erloschen ist und Sie nicht darauf
    verzichtet haben (§ 11a Abs 5 NÖ Straßengesetz). -/
theorem frage_noe_verkauf :
    veraeusserung ⟨2026, 12, 1⟩ nein false = some .nichtig := by
  decide

open AustrianLawLean.NOeStrG.Wiederherstellung in
/-- **Frage:** Kann ich heute durch langjährige Nutzung ein Wegerecht am Straßengrund einer niederösterreichischen Landesstraße neu
    ersitzen?
    **Antwort:** Nein, an niederösterreichischen Landesstraßen ist die Ersitzung von Rechten an Straßengrund ausgeschlossen
    (§ 13b Abs 5 NÖ Straßengesetz). Das Modell beurteilt Tage ab dem 1. Jänner 2026. Ob jemand
    ein Recht schon früher ersessen hat, beurteilt es nicht. -/
theorem frage_noe_ersitzung :
    ersitzungAusgeschlossen ⟨2026, 12, 1⟩ true .strassengrund = some true := by
  decide

/-! ## Oberösterreich -/

open AustrianLawLean.OoeStrG.Bauwerksverfahren in
/-- **Frage:** Mein alter, rechtmäßig errichteter Zaun an einer Straße in Oberösterreich war kaputt, ich habe ihn auf dem alten Sockel
    oberhalb des Sockels zur Gänze neu gebaut. Schützt mich der alte Bestand noch?
    **Antwort:** Nein. Eine solche Neuherstellung ist eine Neuerrichtung (VwGH 2006/05/0060). Fehlt die für den Neubau nötige Zustimmung, hat die
    Behörde auf Antrag der Straßenverwaltung die Beseitigung aufzutragen (§ 18 Abs 2). Angenommen ist, dass sie fehlt. -/
theorem frage_ooe_zaun_neu :
    beseitigungAufzutragen ⟨2026, 12, 1⟩ ja ja ja true = some ja := by
  decide

open AustrianLawLean.OoeStrG.Bauwerksverfahren in
/-- **Frage:** Ich habe in Oberösterreich schriftlich um Zustimmung für einen Zaun neben der Straße angesucht und seit über sechs
    Wochen keine Antwort. Ist jetzt die Behörde zuständig?
    **Antwort:** Ja, wenn für den Zaun überhaupt die Zustimmung nach § 18 Abs 1 Oö. Straßengesetz nötig ist (er liegt im geschützten
    Bereich neben der Straße, und der Bebauungsplan legt nichts anderes fest). Hat die Straßenverwaltung nicht binnen sechs Wochen
    zugestimmt, entscheidet die Behörde mit Bescheid.
    Beispiel: Antrag am 2. März 2026, Stand am 14. April 2026. -/
theorem frage_ooe_sechs_wochen :
    behoerdeEntscheidet ⟨2026, 3, 2⟩ none none ⟨2026, 4, 14⟩ = some ja := by
  decide +kernel

end AustrianLawLean.Fragen.StrassengesetzeAnrainer
