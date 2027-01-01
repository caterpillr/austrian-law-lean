import AustrianLawLean.BgldKraehenG.Erlegung
import AustrianLawLean.KrntAWSG.Wolf
import AustrianLawLean.SbgKlaerschlamm.Verwendung

/-!
# Fragen: Krähen, Wölfe und Klärschlamm (Burgenland, Kärnten, Salzburg)

Beispielfragen an die Module zum Burgenländischen Krähenvögelgesetz 2024, zum Kärntner Alm- und Weideschutz-Gesetz und zur
Salzburger Klärschlamm-Bodenschutzverordnung. Die Antworten gelten im Modell (siehe Dateikopf der Module), in der Fassung
vom 1. Jänner 2027. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.FeldschutzBodenRest

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-! ## Burgenland: Krähenvögelgesetz 2024 -/

open AustrianLawLean.BgldKraehenG in
/-- **Frage:** Sie sind Jagdausübungsberechtigter im Burgenland und möchten am 16. März eine Aaskrähe erlegen. Dürfen Sie das?
**Antwort:** Nein, nicht nach diesem Gesetz: Es erlaubt die Erlegung nur vom 1. August bis 15. März (§ 2 Abs 1
Burgenländisches Krähenvögelgesetz 2024). Das übrige Jagd- und Artenschutzrecht ist nicht geprüft. -/
theorem frage_bgld_kraehen_16_maerz :
    imEingriffszeitraum ⟨2027, 3, 16⟩ = false := by decide

open AustrianLawLean.BgldKraehenG in
/-- **Frage:** Im Burgenland möchten Sie Elstern in einer Lebendfalle fangen, ohne Bescheid der Landesregierung. Ist das erlaubt?
**Antwort:** Nein. Lebendfallen sind nur mit einem Bescheid zulässig, und andere Fallen sind grundsätzlich verboten (§ 3 Abs 3). -/
theorem frage_bgld_kraehen_falle_ohne_bescheid :
    methodeZulaessig (.falle .kleinerElsterfang nein) = nein := rfl

/-! ## Kärnten: Alm- und Weideschutz-Gesetz -/

open AustrianLawLean.KrntAWSG in
/-- **Frage:** Sie sind in Kärnten Jagdausübungsberechtigter, Jagdschutzorgan oder haben einen Jagderlaubnisschein. Am 1. Juni 2027 hat
ein Wolf auf einer Weide oder in einem Almschutzgebiet Nutztiere gerissen. Dürfen Sie den Wolf am 15. Juni abschießen, wenn er die Tiere
gerade nicht angreift?
**Antwort:** Nur wenn alles Folgende zutrifft: Die Landesregierung hat die Jägerschaft zu genau diesem Vorfall verständigt (Ihre eigene
Meldung genügt nicht), und Sie schießen weidgerecht mit einer Schusswaffe. Der Wolf hält sich in dem Jagdgebiet des Vorfalls oder in einem
Jagdgebiet auf, das zumindest teilweise im Umkreis von zehn Kilometern liegt, und nichts spricht offensichtlich dagegen, dass er der
Schadwolf ist. Für diesen Vorfall steht keine Bekanntmachung auf der Homepage des Landes, und keine Verordnung hat die Abschüsse beendet.
Melden Sie den Abschuss sofort der Landesregierung und halten Sie den Wolf 24 Stunden bereit. Im Zweifel schießen Sie nicht, sondern fragen
bei der Landesregierung; das übrige Jagd- und Artenschutzrecht ist nicht geprüft (§§ 5 bis 8 Kärntner Alm- und Weideschutz-Gesetz). -/
theorem frage_krnt_awsg_entnahme_frist :
    entnahmeZulaessig ja ja nein (nachSchaden ⟨2027, 6, 1⟩ ⟨2027, 6, 15⟩ ja ja (.aktenvermerk ⟨2027, 6, 2⟩) nein) nein = ja ∧
    entnahmeZulaessig ja ja nein (nachSchaden ⟨2027, 6, 1⟩ ⟨2027, 6, 15⟩ ja ja .nichtErfolgt nein) nein = nein := by
  decide +kernel

open AustrianLawLean.KrntAWSG in
/-- **Frage:** In Kärnten möchten Sie auf einer Weide einen Wolf mit einem Warnschuss vertreiben. Sie haben keine gültige Kärntner
Jagdkarte. Ist das erlaubt?
**Antwort:** Nein. Den Warn- oder Schreckschuss mit einer Schusswaffe dürfen nur Besitzer einer gültigen Kärntner Jagdkarte abgeben. Sie
dürfen den Wolf aber mit optischen oder akustischen Signalen vertreiben, solange Sie niemanden gefährden; melden Sie das sofort der
Landesregierung (§ 4 Kärntner Alm- und Weideschutz-Gesetz). -/
theorem frage_krnt_awsg_warnschuss_ohne_jagdkarte :
    vergraemungErlaubt ja nein (.schuss nein) = nein := rfl

/-! ## Salzburg: Klärschlamm-Bodenschutzverordnung -/

open AustrianLawLean.SbgKlaerschlamm in
/-- **Frage:** Sie möchten im Dezember Klärschlammkompost auf Ihrer Wiese im Land Salzburg ausbringen. Ist das erlaubt?
**Antwort:** Nein. Die Verwendung von Klärschlammkompost ist vom 1. November bis 31. März verboten (§ 4 Z 1 Klärschlamm-Bodenschutzverordnung). -/
theorem frage_sbg_klaerschlamm_dezember :
    kompostErlaubt ⟨2026, 12, 1⟩ nein nein ja = nein := by decide

open AustrianLawLean.SbgKlaerschlamm in
/-- **Frage:** Sie bekommen im Juli Qualitätsklärschlammkompost der Klasse A direkt vom Hersteller für Ihr Ackerland in Salzburg.
Die Höchstmengen halten Sie ein, auf dem Feld werden weder jetzt noch in den folgenden vier Jahren Nahrungsmittel oder Futter
erzeugt, der Ort fällt unter kein Verbot des § 4 Z 3, und keine andere Vorschrift verbietet es. Dürfen Sie das ausbringen? **Antwort:** Ja
(§ 5 Abs 1 Klärschlamm-Bodenschutzverordnung), wenn alle diese Angaben stimmen. -/
theorem frage_sbg_klaerschlamm_juli :
    kompostErlaubt ⟨2026, 7, 1⟩ nein nein (zulaessigLandwirtschaft ja ja ja nein nein) = ja := by decide

open AustrianLawLean.SbgKlaerschlamm in
/-- **Frage:** Sie möchten rohen Klärschlamm, nicht Kompost, auf einen Acker in Salzburg aufbringen. Ist das verboten?
**Antwort:** Ja, außer eine Ausnahme des § 3 Abs 2 trifft zu. Klärschlamm und Klärschlammmischungen dürfen auf Böden nicht
verwendet werden (§ 3 Abs 1); die Ausnahmen betreffen nur Klärgruben und Hausabwasser des eigenen landwirtschaftlichen Betriebes sowie Einzelobjekte in Extremlagen. -/
theorem frage_sbg_klaerschlamm_roh_verboten :
    klaerschlammVerboten nein nein = ja := by decide

end AustrianLawLean.Fragen.FeldschutzBodenRest
