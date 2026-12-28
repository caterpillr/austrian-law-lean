import AustrianLawLean.ASchG.Geltung
import AustrianLawLean.ASchG.Arbeitgeberpflichten
import AustrianLawLean.ASchG.MehrereArbeitgeber
import AustrianLawLean.ASchG.Unterweisung
import AustrianLawLean.ASchG.Mitsprache
import AustrianLawLean.ASchG.Arbeitnehmerpflichten
import AustrianLawLean.ASchG.Arbeitsraeume
import AustrianLawLean.ASchG.Sozialraeume
import AustrianLawLean.ASchG.Nichtraucherschutz

/-!
# Fragen: sicher am Arbeitsplatz

Fragen von Beschäftigten und kleinen Betrieben in Österreich zu Gefahr, Unterweisung, Ersthelfern, Pausenraum und Rauchen (§§ 1 bis 32 ASchG). Die Antworten gelten im Modell, Einzelheiten stehen in den Modulen unter `ASchG/`. Helfen können in Österreich das Arbeitsinspektorat und die Arbeiterkammer.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.SicherAmArbeitsplatz

/-! ## Für Beschäftigte -/

open ASchG.Arbeitgeberpflichten in
/-- **Frage:** Mein Chef in Österreich will mir die Sicherheitsschuhe vom Lohn abziehen. Darf er das? **Antwort:** Nein, wenn die Schuhe zum Schutz bei der Arbeit nötig sind. Was der Sicherheit bei der Arbeit dient, zahlt der Arbeitgeber (§ 3 Abs 1 ASchG). -/
theorem frage_sicherheitsschuhe_bezahlen : beitragErlaubt true 8900 = .nein := by decide

open ASchG.Arbeitgeberpflichten in
/-- **Frage:** Auf der Baustelle droht ein Gerüst einzustürzen. Muss mich der Arbeitgeber gehen lassen? **Antwort:** Ja, bei ernster, unmittelbarer und nicht vermeidbarer Gefahr muss er dafür sorgen, dass Sie sofort aufhören und weggehen können. Weiter geht es grundsätzlich erst, wenn die Gefahr vorbei ist (§ 3 Abs 3 ASchG). -/
theorem frage_geruest_droht_einzustuerzen : weggehenErmoeglichen ⟨true, true, false⟩ = true ∧ weiterarbeiten true false = .nein := by decide

open ASchG.Unterweisung in
/-- **Frage:** Ich habe in Österreich an einer neuen Maschine angefangen, ohne dass sie mir jemand erklärt hat. Ist das erlaubt? **Antwort:** Nein, vor der ersten Arbeit und bei jeder neuen Maschine müssen Sie unterwiesen werden, in der Arbeitszeit und mit Nachweis (§ 14 ASchG). -/
theorem frage_neue_maschine_ohne_erklaerung : unterweisungNoetig .neuesArbeitsmittel = .ja ∧ unterweisungOk ⟨true, false, true, true, true, true⟩ = false := by decide

open ASchG.Unterweisung in
/-- **Frage:** Ich verstehe nur wenig Deutsch und musste die Sicherheitsregeln auf Deutsch unterschreiben. Genügt das in Österreich? **Antwort:** Nein, die Unterweisung muss in Ihrer Muttersprache oder in einer anderen Sprache sein, die Sie verstehen. Der Arbeitgeber muss sich davon überzeugen, dass Sie alles verstanden haben (§ 14 Abs 4 ASchG). -/
theorem frage_unterweisung_nur_deutsch : unterweisungOk ⟨true, true, false, false, true, true⟩ = false := by decide

open ASchG.Arbeitnehmerpflichten in
/-- **Frage:** Ich habe einmal den Helm vergessen. Bekomme ich in Österreich gleich eine Strafe von der Behörde? **Antwort:** Nein, erst wenn Sie nach einer Aufklärung und einer schriftlichen Aufforderung wieder ohne Helm arbeiten. Dann sind es bis zu 250 Euro, im Wiederholungsfall bis zu 413 Euro (§ 130 Abs 4 ASchG). Tragen müssen Sie den Helm aber von Anfang an. -/
theorem frage_helm_vergessen_strafe : strafbar .ohneSchutzausruestung true false = false ∧ verstoss .ohneSchutzausruestung = true := by decide

open ASchG.Arbeitnehmerpflichten in
/-- **Frage:** In der Werkstatt ist ein Regal umgefallen, verletzt wurde niemand. Muss ich das melden? **Antwort:** Ja, in Österreich müssen Sie auch einen Beinaheunfall sofort dem Vorgesetzten melden (§ 15 Abs 5 ASchG). -/
theorem frage_regal_umgefallen_melden : verstoss .beinaheunfallNichtGemeldet = true := by decide

open ASchG.Nichtraucherschutz in
/-- **Frage:** Darf mein Kollege in Österreich in unserem gemeinsamen Büro E-Zigarette rauchen, wenn ich Nichtraucher bin? **Antwort:** Nein, arbeitet im Gebäude ein Nichtraucher, ist das Rauchen verboten, auch mit der E-Zigarette. Ein Büro darf auch kein Raucherraum sein (§ 30 ASchG). -/
theorem frage_ezigarette_im_buero : rauchenVerboten .verwandtesErzeugnis true 1 (raucherraumOk .arbeitsraum true .ja .ja .nein) = .ja := by decide

open ASchG.MehrereArbeitgeber in
/-- **Frage:** Ich bin Leiharbeiter in Österreich. Wer muss für meine Sicherheit sorgen? **Antwort:** Solange Sie überlassen sind, der Betrieb, in dem Sie arbeiten. Ihre Leiharbeitsfirma muss Sie vorher schriftlich über die Gefahren dort informieren (§ 9 ASchG). -/
theorem frage_leiharbeiter_sicherheit : giltAlsArbeitgeber true = .beschaeftiger ∧ informiert true = .ueberlasser := by decide

/-! ## Für kleine Betriebe -/

open ASchG.Arbeitsraeume in
/-- **Frage:** Ich habe in Österreich eine Tischlerei mit 6 Leuten. Brauche ich einen Ersthelfer? **Antwort:** Ja, mindestens einen. Das können auch Sie selbst sein. Nötig ist ein Kurs von mindestens 16 Stunden und spätestens alle vier Jahre eine Auffrischung von acht Stunden (§ 26 Abs 3 ASchG, § 40 Arbeitsstättenverordnung). -/
theorem frage_ersthelfer_tischlerei : ersthelfer false 6 = (1, 1) := by decide

open ASchG.Arbeitsraeume in
/-- **Frage:** Wie viele Ersthelfer braucht ein Büro in Österreich mit 35 Leuten? **Antwort:** Zwei. In einer Werkstatt wären es bei 35 Leuten sicherheitshalber drei (§ 40 Arbeitsstättenverordnung). -/
theorem frage_ersthelfer_buero_35 : ersthelfer true 35 = (2, 2) ∧ (ersthelfer false 35).2 = 3 := by decide

open ASchG.Sozialraeume in
/-- **Frage:** Wir sind 8 Leute in einem kleinen Geschäft in Österreich. Müssen wir einen Pausenraum haben? **Antwort:** Nein, erst ab 13 Beschäftigten, außer Sicherheit oder Gesundheit erfordern ihn schon früher. Einen Platz mit Tisch und Lehnstuhl zum Essen und etwas zum Wärmen und Kühlen brauchen Sie aber immer (§ 28 ASchG). -/
theorem frage_pausenraum_acht_leute :
    noetig ⟨⟨8, 8⟩, ⟨0, 0⟩, .nein, .nein, .nein⟩ .pausenraum = .nein ∧ noetig ⟨⟨8, 8⟩, ⟨0, 0⟩, .nein, .nein, .nein⟩ .essplatz = .ja := by decide

open ASchG.Sozialraeume in
/-- **Frage:** Im Betrieb arbeiten 12 Männer und 3 Frauen. Brauche ich in Österreich getrennte Toiletten? **Antwort:** Nein, erst ab je fünf Männern und fünf Frauen. Eine Toilette genügt für bis zu 15 gleichzeitig Anwesende (§ 27 Abs 3 ASchG, § 33 Arbeitsstättenverordnung). -/
theorem frage_getrennte_toiletten : getrennt ⟨12, 12⟩ ⟨3, 3⟩ = .nein ∧ toilettzellen 15 = 1 := by decide

open ASchG.Arbeitnehmerpflichten in
/-- **Frage:** Mein Mitarbeiter war nach einem Arbeitsunfall eine Woche im Krankenstand. Muss ich das in Österreich aufschreiben? **Antwort:** Ja, ab mehr als drei Kalendertagen Ausfall. Heben Sie die Aufzeichnung mindestens fünf Jahre auf (§ 16 ASchG). Den Unfall auch der Unfallversicherung zu melden, ist eine eigene Pflicht, die hier nicht geprüft ist. -/
theorem frage_arbeitsunfall_aufschreiben : aufzeichnen (.verletzung 7) = .ja ∧ nochAufheben ⟨2027, 3, 10⟩ ⟨2032, 3, 9⟩ = some .ja := by decide +kernel

open ASchG.MehrereArbeitgeber in
/-- **Frage:** Eine Putzfirma reinigt unser Büro in Österreich. Muss ich deren Leute über Gefahren bei uns informieren? **Antwort:** Ja, soweit es nötig ist. Die Schutzmaßnahmen legen Sie gemeinsam mit der Putzfirma fest (§ 8 Abs 2 ASchG). -/
theorem frage_putzfirma_informieren : (pflichten ⟨.arbeitsstaette, true, true, false, false⟩).contains .fremdeInformieren = true := by decide

open ASchG.Mitsprache in
/-- **Frage:** Unsere Sicherheitsvertrauensperson hört am 30. Juni 2027 auf. Bis wann brauchen wir in Österreich eine neue? **Antwort:** Bis 25. August 2027, das sind acht Wochen (§ 7 der Verordnung über die Sicherheitsvertrauenspersonen). -/
theorem frage_neue_sicherheitsvertrauensperson : nachbesetzenBis ⟨2027, 6, 30⟩ false = ⟨2027, 8, 25⟩ := by decide +kernel

open ASchG.Geltung in
/-- **Frage:** Ich beschäftige eine Haushaltshilfe in meiner Wohnung in Österreich. Gilt für mich das ArbeitnehmerInnenschutzgesetz? **Antwort:** Nein, private Haushalte sind ausgenommen (§ 1 Abs 2 Z 4 ASchG). Andere Gesetze schützen auch Haushaltshilfen. -/
theorem frage_haushaltshilfe_arbeitnehmerschutz : gilt .privathaushalt = .nein := by decide

end AustrianLawLean.Fragen.SicherAmArbeitsplatz
