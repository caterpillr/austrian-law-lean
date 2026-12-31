import AustrianLawLean.ASVG.Traegerzustaendigkeit
import AustrianLawLean.ASVG.Erstattungsfaehigkeit30b
import AustrianLawLean.ASVG.Ecard31a
import AustrianLawLean.ASVG.Beitraege31c73

/-!
# Fragen: Krankenkasse, e-card und Medikamente

Beispielfragen an die Module `ASVG/Traegerzustaendigkeit.lean` (§§ 23 bis 29 ASVG), `ASVG/Erstattungsfaehigkeit30b.lean`
(§ 30b ASVG), `ASVG/Ecard31a.lean` (§ 31a ASVG) und `ASVG/Beitraege31c73.lean` (§ 31c ASVG). Wo der Text schweigt, ist die
Antwort offen. Keine Rechtsauskunft. Siehe README.
-/

set_option autoImplicit false

namespace AustrianLawLean.Fragen.Krankenkasse

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.ASVG

/-! ## Welche Kasse -/

/-- **Frage:** Sie sind in Österreich nach dem ASVG versichert und arbeiten im selben Job ein paar Wochen so, dass eigentlich eine andere Kasse zuständig wäre. Wechseln Sie?
    **Antwort:** Nein. Dauert das vorübergehend nicht länger als drei Monate, bleibt Ihr bisheriger Träger zuständig (§ 26 Abs 2 ASVG). Dauert es länger, hilft diese Regel nicht; dann zählt die neue Tätigkeit. -/
theorem frage_kurzer_wechsel :
    Traegerzustaendigkeit.abs2Haelt true ja ⟨2027, 3, 15⟩ ⟨2027, 6, 14⟩ = ja ∧
    Traegerzustaendigkeit.abs2Haelt true ja ⟨2027, 3, 15⟩ ⟨2027, 6, 15⟩ = nein ∧
    Traegerzustaendigkeit.kvTraeger = .oegk := by decide +kernel

/-! ## Unfallversicherung -/

/-- **Frage:** Sie sind in Österreich als Bäuerin oder Bauer pflichtversichert und verunglücken auf Ihrem Hof. Ist die AUVA für den Arbeitsunfall zuständig?
    **Antwort:** Nein, in der Regel die Sozialversicherungsanstalt der Selbständigen. Für Schüler, Studierende und Kinder im letzten Kindergartenjahr, die nur deshalb teilversichert sind, gilt das nicht. Ein Antrag bei der falschen Anstalt wird weitergeleitet und wahrt den Tag (§ 361 Abs 4 ASVG). Klagen müssen Sie gegen die zuständige Anstalt. Wenn Sie nebenbei angestellt sind und dort verunglücken, ist es anders. -/
theorem frage_unfall_landwirt :
    Traegerzustaendigkeit.uvTraeger (.bsvgPflicht false) = some .svs ∧
    Traegerzustaendigkeit.uvTraeger (.bsvgPflicht true) = some .auva ∧
    Traegerzustaendigkeit.klageGegenUv .svs .auva = nein := by decide

/-! ## Medikamente außerhalb des Erstattungskodex -/

/-- **Frage:** Ihr Medikament steht in Österreich nicht im Erstattungskodex. Kann die Kasse trotzdem zahlen?
    **Antwort:** Ja, im begründeten Einzelfall: Die Behandlung muss aus zwingenden therapeutischen Gründen nötig sein und darf mit Medikamenten aus dem Kodex nicht möglich sein. Es braucht dann die Bewilligung des ärztlichen Dienstes (§ 30b Abs 1 Z 4 ASVG). Ist das Mittel nicht notwendig, zahlt die Kasse nicht. Fehlen diese Gründe, ist es offen: Die Gerichte sehen den Kodex nicht als Grenze des Anspruchs auf notwendige Heilmittel. -/
theorem frage_ausserhalb_kodex :
    Erstattungsfaehigkeit30b.ausserhalbDesKodex ja ja ja = ja ∧
    Erstattungsfaehigkeit30b.bewilligungAusserhalb false = ja ∧
    Erstattungsfaehigkeit30b.ausserhalbDesKodex nein ja ja = offen ∧
    Erstattungsfaehigkeit30b.ausserhalbDesKodex ja ja nein = nein := by decide

/-! ## Kosten der e-card -/

/-- **Frage:** Was kostet die e-card in Österreich für das Jahr 2027, und wer zahlt nichts?
    **Antwort:** 28,10 Euro Service-Entgelt. Nichts zahlen zum Beispiel Bezieher einer Waisenpension und Personen, die nach den Richtlinien wegen sozialer Schutzbedürftigkeit befreit sind (§ 31c Abs 2 ASVG). Auch Pensionsbezieher zahlen, wenn kein Befreiungsgrund vorliegt. -/
theorem frage_ecard_entgelt :
    Beitraege31c73.serviceEntgelt 2027 none = some 2810 ∧
    Beitraege31c73.serviceEntgelt 2027 (some .waisenpension) = some 0 ∧
    Beitraege31c73.serviceEntgelt 2027 (some .richtlinien) = some 0 := by decide

/-! ## Foto auf der e-card -/

/-- **Frage:** Braucht Ihre neue e-card in Österreich ein Foto, und müssen Sie eines bringen?
    **Antwort:** Ab 14 kommt ein Foto auf die Karte. Liegt eines bei Pass, E-ID, Führerschein oder Fremdenregister vor, wird dieses verwendet. Sonst müssen Sie eines bringen (österreichische Staatsbürger zum Beispiel bei der Kasse, andere bei der Landespolizeidirektion). Befreit sind Sie, wenn Sie bis 2031 im Jahr der Ausgabe 70 werden oder schon sind, oder wenn es Ihnen aus schweren gesundheitlichen Gründen nicht möglich ist, etwa mit Pflegegeld ab Stufe 4 oder im Krankenhaus (§ 31a Abs 8, 9 und 12 ASVG, § 2 der Verordnung BGBl. II Nr. 231/2019). -/
theorem frage_ecard_foto :
    Ecard31a.lichtbildNoetig ⟨2027, 1, 1⟩ 14 none nein = ja ∧
    Ecard31a.lichtbildNoetig ⟨2027, 1, 1⟩ 75 (some .passbehoerden) ja = ja ∧
    Ecard31a.beibringungspflicht none 14 nein = ja ∧
    Ecard31a.beibringungspflicht none 75 (Ecard31a.befreitVomBeibringen ⟨2027, 1, 1⟩ 1952 nein) = nein ∧
    Ecard31a.gesundheitlichBefreit ⟨4, false, none, nein⟩ ⟨2027, 1, 1⟩ = ja ∧
    Ecard31a.beibringungsstelle true = .sozialversicherungstraeger ∧
    Ecard31a.beibringungsstelle false = .landespolizeidirektion := by decide +kernel

end AustrianLawLean.Fragen.Krankenkasse
