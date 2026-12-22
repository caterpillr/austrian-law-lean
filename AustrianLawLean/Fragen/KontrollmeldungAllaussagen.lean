import AustrianLawLean.AlVG.KontrollmeldungAuszahlungAllaussagen

/-!
# Fragen: Kontrollmeldung, Anspruchsverlust und Auszahlung (§§ 49, 50, 51 AlVG)

Beispielfragen an `AlVG.KontrollmeldungAuszahlung` und `AlVG.KontrollmeldungAuszahlungAllaussagen`. Die Antworten gelten im Modell (siehe Dateikopf der Module); die Tageszahlen sind fortlaufende Tageszahlen.
Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.KontrollmeldungAllaussagen

open AustrianLawLean.AlVG.KontrollmeldungAuszahlung
open AustrianLawLean.AlVG.KontrollmeldungAuszahlungAllaussagen
open AustrianLawLean.AVG.Fristen (kalender2026 tagNr)
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- **Frage:** Ich habe eine Kontrollmeldung trotz Belehrung ohne triftigen Grund versäumt und mache den Fortbezug (Geltendmachung) genau 62 Tage danach geltend: Gibt es einen Zeitraum über 62 Tage?
    **Antwort:** Nein, nach dem Modell: Es zählt den Tag der versäumten Meldung mit, den der Geltendmachung nicht; bei 62 Tagen Unterschied ist der übersteigende Zeitraum (§ 49 Abs 2 Satz 2) null, bei 63 ein Tag
    (`ueber62_null_gdw`). Nach der Gegenlesart ohne beide Randtage wäre es erst bei 64 Tagen ein Tag (`lesarten_ueber62_gdw`); eine Lesart, in der beide Tage zählen, ist nicht modelliert, nach ihr wäre die Antwort anders.
    Annahme: „Geltendmachung des Fortbezuges“ ist der Tag, an dem ich mich wieder melde. Wie Satz 2 zum Anspruchsverlust nach Satz 1 steht, lässt der Text offen. -/
theorem frage_62_tage :
    ohneAnspruchUeber62 100 162 = some 0 ∧ ohneAnspruchUeber62 100 163 = some 1 ∧
    ohneAnspruchUeber62OhneRandtage 100 163 = some 0 ∧ ohneAnspruchUeber62OhneRandtage 100 164 = some 1 ∧
    ohneAnspruchUeber62 100 164 = some 2 := by decide

/-- **Frage:** Ich wurde nie über die Folgen belehrt und habe eine Kontrollmeldung versäumt. Verliere ich den Anspruch, wenn offen ist, ob ein triftiger Grund vorlag?
    **Antwort:** Nein: Der Anspruchsverlust nach § 49 Abs 2 Satz 1 setzt die Belehrung voraus; fehlt sie, ist das Ergebnis `nein`, auch wenn der triftige Grund offen bleibt
    (`verlust_nein_unbelehrt`, für jede Eingabe). Mit Belehrung und Unterlassen, aber offenem triftigem Grund wäre es dagegen offen. -/
theorem frage_unbelehrt :
    verlustTritt ⟨false, true, .offen⟩ = .nein ∧ verlustTritt ⟨true, true, .offen⟩ = .offen := by decide

/-- **Frage:** Eine Wohnungsänderung ist am Dienstag, 1. Dezember 2026, eingetreten; ich gebe sie am Mittwoch, 9. Dezember 2026, zur Post. Rechtzeitig?
    **Antwort:** Ja, vorausgesetzt ‚ohne Verzug‘ ist erfüllt und die Übergabe an die Post wahrt die Frist, weil die Postlaufzeit nach § 33 Abs 3 AVG nicht eingerechnet wird (Annahmen; das Modell wendet auch § 33 Abs 2 AVG an): Die Wochenfrist des § 50 Abs 1 Satz 2 endet rechnerisch am Dienstag, 8. Dezember 2026 (Feiertag) und verschiebt sich
    nach § 33 Abs 2 AVG auf Mittwoch, den 9. Dezember 2026 (Modell: `anzeigeFristEnde`, Verfahren vor dem Arbeitsmarktservice). Am 10. Dezember wäre es zu spät, auch wenn „ohne Verzug“ offen ist
    (`aenderung_verspaetet_nein`). Am siebten Tag nach dem Ereignis ist die Übergabe in jedem Kalender rechtzeitig (`aenderung_siebter_tag`). -/
theorem frage_wohnungsaenderung :
    aenderungRechtzeitig kalender2026 (tagNr 2026 12 1) (tagNr 2026 12 9) .ja = .ja ∧
    aenderungRechtzeitig kalender2026 (tagNr 2026 12 1) (tagNr 2026 12 10) .offen = .nein := by decide +kernel

/-- **Frage:** Wird meine Leistung für November 2026 noch im November ausgezahlt? **Antwort:** Nein, im Modell erst im Dezember 2026 (monatlich im Nachhinein, `auszahlungsmonat_folgemonat`);
    für Dezember im Jänner des Folgejahres. Ist der Einbehalt höher als der Betrag: Übersteigen Gebühr und Service-Entgelt den Betrag, sagt § 51 Abs 4 nichts: das Modell gibt keinen Betrag (`none`, nicht „unzulässig“); bei 1 600 Cent Betrag und 1 600 Cent Einbehalt bleibt null. -/
theorem frage_auszahlung :
    auszahlungsmonat 2026 11 = (2026, 12) ∧ auszahlungsmonat 2026 12 = (2027, 1) ∧
    auszahlungNachEinbehalt 1600 600 1000 = some 0 ∧ auszahlungNachEinbehalt 1599 600 1000 = none := by decide

end AustrianLawLean.Fragen.KontrollmeldungAllaussagen
