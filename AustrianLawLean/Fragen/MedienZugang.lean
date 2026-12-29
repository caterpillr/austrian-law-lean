import AustrianLawLean.FernsehExklG.Exklusivrechte
import AustrianLawLean.ZugKG.Zugangskontrolle

/-!
# Fragen: Fernsehübertragung, Kurzbericht und Zugangskontrolle

Beispielfragen an das Fernseh-Exklusivrechtegesetz und das Zugangskontrollgesetz, für die geltende Fassung am 29. 12. 2026.
Lesarten und Grenzen: siehe die Dateiköpfe der Module. Nicht für den Einzelfall. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.MedienZugang

open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.FernsehExklG
open AustrianLawLean.ZugKG

/-- **Frage:** Ihr Sender hat die Rechte an einem Ereignis, das in der Verordnung nach § 4 genannt ist. Frei empfangbar ist es für
65 von 100 Personen, die den ORF-Beitrag zahlen oder davon befreit sind. Reicht das?
**Antwort:** Nein. Es sind mindestens 70 vH nötig (§ 3 Abs 1 Fernseh-Exklusivrechtegesetz). Ob eine Ausnahme nach § 3 Abs 5 greift,
weil der Sender es zumutbar versucht hat, ist hier nicht geprüft. -/
theorem frage_fernseh_reichweite_65_von_100 :
    reichweiteAusreichend 65 100 = some false := by
  decide

/-- **Frage:** Ihr Sender will für eine Nachrichtensendung einen Kurzbericht von 90 Sekunden aus dem Signal des Veranstalters
übernehmen, ohne eine andere Vereinbarung. Ist das zulässig?
**Antwort:** Die Obergrenze von 90 Sekunden ist eingehalten. Ob diese Dauer für die Nachricht nötig ist, ist eine Wertung und bleibt
offen (§ 5 Abs 3 Z 4 Fernseh-Exklusivrechtegesetz). -/
theorem frage_kurzbericht_90_sekunden :
    kurzberichtObergrenze 90 none = some true := by
  decide

/-- **Frage:** Ihr Sender stellt die Nachrichtensendung mit dem Kurzbericht nach der Ausstrahlung unverändert im Abruf bereit. Wie
lange darf sie dort bleiben?
**Antwort:** Bis zu sieben Tage nach der Ausstrahlung ist es zulässig, gerechnet ab dem Beginn der Ausstrahlung (168 Stunden). Der
achte Tag ist offen, ob er ganz mitzählt; danach nicht mehr (§ 5 Abs 5 Fernseh-Exklusivrechtegesetz). -/
theorem frage_bereitstellung_sieben_tage :
    bereitstellungFrist (7 * 24) = .ja ∧ bereitstellungFrist (7 * 24 + 1) = .offen := by
  decide

/-- **Frage:** Eine Privatperson bestellt aus dem Ausland eine Karte, mit der sie Pay-TV ohne Entgelt schaut, und sie nutzt sie
ausschließlich für sich. Macht sie sich strafbar?
**Antwort:** Nein. Wer Umgehungsvorrichtungen ausschließlich zum privaten Gebrauch einführt, erwirbt oder sich sonst verschafft, ist
nicht als Beteiligter zu bestrafen (§ 10 Abs 3 Zugangskontrollgesetz). -/
theorem frage_zugang_privater_erwerb_nein :
    strafbar { tat := .privat, ausschliesslichPrivat := true, umgehung := .ja, gewerblich := .ja, vorsatzWeitergabe := .ja, verlangt := .ja, ausnahme := .nein } = .nein := by
  decide

/-- **Frage:** Ihr Geschäft verkauft solche Karten gewerbsmäßig. Der Diensteanbieter hat bisher keine Verfolgung verlangt. Ist das
strafbar?
**Antwort:** Offen. Ohne das Verlangen des verletzten Diensteanbieters wird nicht verfolgt, er kann es aber noch stellen
(§ 10 Abs 1 und 5 Zugangskontrollgesetz). -/
theorem frage_zugang_verkauf_ohne_verlangen_offen :
    strafbar { tat := .vertrieb, ausschliesslichPrivat := false, umgehung := .ja, gewerblich := .ja, verlangt := .nein, ausnahme := .nein } = .offen := by
  decide

end AustrianLawLean.Fragen.MedienZugang
