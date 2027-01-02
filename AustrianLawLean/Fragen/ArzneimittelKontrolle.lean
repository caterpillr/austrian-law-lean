import AustrianLawLean.AMG.Probennahme
import AustrianLawLean.AMG.Beschlagnahme
import AustrianLawLean.AMG.Verwaltungsdaten
import AustrianLawLean.AMG.Faelschung
import AustrianLawLean.AMG.Verwaltungsstraftaten
import AustrianLawLean.AMG.Aufhebung
import AustrianLawLean.AMG.Krise

/-!
# Fragen: Kontrolle, Beschlagnahme, Strafen und Krisen bei Arzneimitteln

Alltagsfragen zu §§ 76 bis 97 Arzneimittelgesetz. Die Antworten gelten im Modell (siehe Dateikopf der Module). Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.ArzneimittelKontrolle

/-! ## Kontrolle und Beschlagnahme -/

open AMG.Probennahme in
/-- **Frage:** Ein Kontrolleur des Bundesamts nimmt in meiner Apotheke in Österreich eine Probe. Bekomme ich dafür etwas zurück? **Antwort:** Ja, aber kein Geld: Hersteller oder Depositeur müssen Ihnen gleiche Stücke als Ersatz
    überlassen (§ 76 Abs 6 AMG). Ist die Probe teilbar, bleibt außerdem ein amtlich verschlossener Teil bei Ihnen. Fordern Sie den Ersatz beim Hersteller oder Depositeur an. -/
theorem frage_probe_apotheke_ersatz : ersatz false .kleinverkaeufer = .gleicheStuecke ∧ teilung false true true = .gegenprobe := by decide

open AMG.Beschlagnahme in
/-- **Frage:** Die Lebensmittelaufsicht des Landes (wegen Arzneimittel- oder Dopingverdachts) oder das Bundesamt für Sicherheit im Gesundheitswesen hat am 5. April 2027 Ware in meinem Betrieb in Österreich vorläufig beschlagnahmt, und es geht um eine Verwaltungsübertretung. Wie lange gilt das ohne Bescheid? **Antwort:** Das gilt höchstens vier Wochen:
    Am 4. Mai 2027 ist die Beschlagnahme erloschen, wenn bis dahin kein Beschlagnahmebescheid erlassen wurde (§§ 76b Abs 3 und 78a AMG). Fragen Sie bei der Bezirksverwaltungsbehörde nach. Bis dahin dürfen Sie die Ware nicht verändern oder wegbringen.
    Das Bundesamt kann daneben eigene Maßnahmen verfügen, etwa ein Verkaufsverbot (§§ 77, 78). -/
theorem frage_beschlagnahme_ohne_bescheid : beschlagnahmeAufrecht .verwaltungsuebertretung ⟨2027, 4, 5⟩ ⟨2027, 5, 4⟩ none = .nein := by decide +kernel

/-! ## Daten und Fälschungen -/

open AMG.Verwaltungsdaten in
/-- **Frage:** Kann ich vom Bundesamt für Sicherheit im Gesundheitswesen in Österreich die Löschung meiner Daten aus dem Arzneimittelverfahren verlangen? **Antwort:** Nein, das Löschungsrecht nach Art. 17 DSGVO ist für die Verarbeitung nach § 80 AMG ausgeschlossen, ebenso der
    Widerspruch nach Art. 21. Die Rechte auf Auskunft (Art. 15) und Berichtigung (Art. 16) schließt diese Bestimmung nicht aus. Beides beantragen Sie beim Bundesamt. -/
theorem frage_arzneimitteldaten_loeschen : dsgvoRechtAusgeschlossen 17 = true ∧ dsgvoRechtAusgeschlossen 21 = true ∧ dsgvoRechtAusgeschlossen 15 = false := by decide

open AMG.Faelschung in
/-- **Frage:** Ich habe mir in Österreich von jemandem gefälschte Tabletten für mich selbst besorgen lassen. Werde ich wegen Arzneimittelfälschung bestraft? **Antwort:** Nein, nach § 82b AMG nicht, wenn die gefälschten Arzneimittel bei Ihnen oder einem Angehörigen angewendet werden
    sollten (§ 82b Abs 8). Geben Sie sie an andere weiter oder verkaufen Sie sie, gilt das nicht. Andere Vorschriften, etwa zur Einfuhr aus dem Ausland, gelten daneben. Nehmen Sie die Tabletten nicht ein und fragen Sie in der Apotheke nach. -/
theorem frage_gefaelschte_tabletten_selbst : strafe .handeln ⟨false, false, false, false, false, true⟩ = .keineNach82b := by decide

/-! ## Strafen und Werbung -/

open AMG.Verwaltungsstraftaten in
/-- **Frage:** Ich verkaufe in meinem Geschäft in Österreich ein Arzneimittel, das eine Zulassung braucht und keine hat. Was droht? **Antwort:** Das Gesetz sieht eine Verwaltungsstrafe bis 25 000 Euro vor, im Wiederholungsfall bis 50 000 Euro, und die Ware kann für verfallen erklärt werden (§ 84 AMG). Ist die Tat gerichtlich
    strafbar, gilt statt dessen das Strafrecht. Prüfen Sie, ob eine Ausnahme oder eine Genehmigung für den Parallelimport besteht, und verkaufen Sie bis dahin nicht.
    Auch zugelassene Arzneimittel dürfen außerhalb von Apotheken nur in den Fällen des § 59 AMG verkauft werden. -/
theorem frage_strafe_ohne_zulassung :
    verwaltungsstrafeCent (.p84 .ohneZulassung) false false = some 2500000 ∧ verwaltungsstrafeCent (.p84 .ohneZulassung) false true = some 5000000 ∧
    verfallMoeglich (.p84 .ohneZulassung) = true ∧ verwaltungsstrafeCent (.p84 .ohneZulassung) true false = none := by decide

open AMG.Aufhebung in
/-- **Frage:** Ein Mitbewerber wirbt in Österreich unerlaubt für sein Arzneimittel. Darf ich als Unternehmer selbst nach dem Arzneimittelgesetz auf Unterlassung klagen? **Antwort:** Das ist offen: § 85a AMG nennt als Kläger bestimmte Einrichtungen wie Wirtschaftskammer, Arbeiterkammer
    oder Verein für Konsumenteninformation, nicht einzelne Mitbewerber. Ob Sie nach dem Gesetz gegen den unlauteren Wettbewerb klagen können, ist eigens zu prüfen. Wenden Sie sich an eine der genannten Einrichtungen. -/
theorem frage_konkurrent_klagt_werbung : klageberechtigt .andere true = .offen ∧ klageberechtigt .wirtschaftskammer true = .ja := by decide

/-! ## Krise -/

open AMG.Krise in
/-- **Frage:** Darf der Minister in Österreich in einer Pandemie per Verordnung die Regeln zur Zulassung von Arzneimitteln lockern, auch die zur Werbung? **Antwort:** Ja zur Zulassung, nein zur Werbung. Voraussetzung ist, dass die notwendige Versorgung
    sonst ernstlich und erheblich gefährdet wäre, die Ausnahme erforderlich ist und der Schutz von Leben und Gesundheit gewahrt bleibt. Die Verordnung darf von § 4 und den Abschnitten II, III, VI und VII abweichen, der Werbeabschnitt gehört nicht dazu
    (§ 94d Abs 1 AMG). Sie muss spätestens ein Jahr nach ihrem Inkrafttreten außer Kraft treten. Den geltenden Stand finden Sie im Bundesgesetzblatt. -/
theorem frage_pandemie_verordnung :
    ausnehmbar .abschnitt2 = true ∧ ausnehmbar .abschnitt5 = false ∧ ausnahmeVerordnungPflicht .ja .ja .ja .ja = .ja ∧
    ausnahmeVerordnungPflicht .ja .nein .ja .ja = .nein ∧ ausnahmeVerordnungPflicht .ja .ja .ja .nein = .nein := by decide

end AustrianLawLean.Fragen.ArzneimittelKontrolle
