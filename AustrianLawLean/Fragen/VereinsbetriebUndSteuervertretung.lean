import AustrianLawLean.BAO.Befangenheit76
import AustrianLawLean.BAO.Datenschutz48e
import AustrianLawLean.BAO.Geschaeftsbetrieb45
import AustrianLawLean.BAO.Vertretung80
import AustrianLawLean.BAO.Zustaendigkeit49

/-!
# Fragen: Vereinsbetrieb und Vertretung vor dem Finanzamt

Beispielfragen an `BAO.Geschaeftsbetrieb45`, `BAO.Zustaendigkeit49`, `BAO.Vertretung80`, `BAO.Befangenheit76` und
`BAO.Datenschutz48e` (Fassung Stand 26. Dezember 2026). Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.VereinsbetriebUndSteuervertretung

open AustrianLawLean.BAO.Geschaeftsbetrieb45 in
/-- **Frage:** Ihr gemeinnütziger Verein ohne Untergliederungen feiert 2026 gesellige Feste, zusammen 73 Stunden. Gilt das
    noch als Vereinsfest?
    **Antwort:** Nein. Solche Feste dürfen zusammen höchstens 72 Stunden im Jahr dauern. -/
theorem frage_vereinsfest_stunden :
    geschaeftsbetriebVeranstaltung { musterFest with minutenImJahr := 73 * 60 } = .nein := by
  decide

open AustrianLawLean.BAO.Geschaeftsbetrieb45 in
/-- **Frage:** Ihr gemeinnütziger Verein hat 2026 aus Gewerbe-, land- und forstwirtschaftlichen und sonstigen
    Geschäftsbetrieben zusammen 90 000 Euro Umsatz, und die Überschüsse fließen in den Vereinszweck. Braucht er dafür einen
    eigenen Antrag beim Finanzamt?
    **Antwort:** Nein. Bis 100 000 Euro Umsatz im Jahr gilt die Ausnahmegenehmigung als erteilt. Die Betriebe selbst bleiben
    abgabepflichtig. -/
theorem frage_vereinsumsatz :
    bewilligungGilt 2026 9000000 .ja = some .ja ∧ bewilligungGilt 2023 9000000 .ja = some .nein := by
  decide

open AustrianLawLean.BAO.Zustaendigkeit49 in
/-- **Frage:** Ihre GmbH hatte in den beiden letzten Steuererklärungen je 11 Millionen Euro Umsatz, auch die Umsatzerlöse
    im Jahresabschluss liegen darunter, und sonst hat sie keine Besonderheit. Ist 2026 das Finanzamt für Großbetriebe zuständig?
    **Antwort:** Nein. Seit 2026 liegt die Grenze bei mehr als 12,5 Millionen Euro, davor bei mehr als 10 Millionen.
    Für die Körperschaftsteuer ist daher das Finanzamt Österreich zuständig. -/
theorem frage_grossbetrieb_gmbh :
    amt ⟨2026, 3, 1⟩ { musterPflichtiger with umsatz1 := 11000000, umsatz2 := 11000000 } false .allgemein =
      some .finanzamtOesterreich := by
  decide

open AustrianLawLean.BAO.Zustaendigkeit49 in
/-- **Frage:** Ihr Unternehmen gehört zum Finanzamt für Großbetriebe und kauft ein Grundstück. Erhebt dieses
    Finanzamt auch die Grunderwerbsteuer?
    **Antwort:** Nein. Die Grunderwerbsteuer ist ausdrücklich ausgenommen. Zuständig bleibt das Finanzamt
    Österreich. -/
theorem frage_grunderwerbsteuer_amt :
    amt ⟨2026, 3, 1⟩ musterGrossbetrieb false .grunderwerbsteuer = some .finanzamtOesterreich := by
  decide

open AustrianLawLean.BAO.Zustaendigkeit49 in
/-- **Frage:** Sie geben ein Schreiben an das Finanzamt für Großbetriebe noch innerhalb der Frist beim Finanzamt
    Österreich ab. Ist es rechtzeitig?
    **Antwort:** Ja, wenn es schriftlich ist und an das Finanzamt für Großbetriebe gerichtet ist. Es gilt dann als
    dort innerhalb der Frist eingebracht. -/
theorem frage_falsches_finanzamt :
    alsRechtzeitigBeimZielAmt ⟨2026, 3, 1⟩ .finanzamtGrossbetriebe false true true true = some true := by
  decide

open AustrianLawLean.BAO.Vertretung80 in
/-- **Frage:** Sie schicken dem Finanzamt 2026 eine Kopie der unterschriebenen Vollmacht per Post. Reicht das?
    **Antwort:** Ja, solange die Behörde nicht das Original verlangt. Das gilt auch für die persönliche Vorlage und
    die Übermittlung in der dafür vorgesehenen Funktion in FinanzOnline. -/
theorem frage_vollmacht_kopie : nachweis ⟨2026, 3, 1⟩ false .kopie = .erbracht := by
  decide

open AustrianLawLean.BAO.Datenschutz48e in
/-- **Frage:** Sie wollen nach der Datenschutz-Grundverordnung Auskunft über Daten, die in Ihrem Steuerakt stehen.
    Bekommen Sie diese Auskunft auf diesem Weg?
    **Antwort:** Nein. Für Daten in einem Akt gibt es nur die Akteneinsicht. Diese richtet sich nach der
    Bundesabgabenordnung. -/
theorem frage_auskunft_steuerakt : auskunft ⟨2026, 3, 1⟩ .nein true true = some .akteneinsicht := by
  decide

open AustrianLawLean.BAO.Befangenheit76 in
/-- **Frage:** Der Sachbearbeiter im Finanzamt hat Sie früher als Vertreter betreut. Darf er Ihre Sache bearbeiten?
    **Antwort:** Nein. Wer als Vertreter einer Partei bestellt war, ist befangen und muss seine Vertretung
    veranlassen. Nur bei Gefahr im Verzug und ohne sofortigen Ersatz macht er Unaufschiebbares selbst. -/
theorem frage_frueherer_berater :
    folge { musterLage with vertreterBestelltGewesen := true } false false false = .enthaelt := by
  decide

end AustrianLawLean.Fragen.VereinsbetriebUndSteuervertretung
