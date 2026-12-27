import AustrianLawLean.HebG.Ausuebung
import AustrianLawLean.HebG.Gremium
import AustrianLawLean.HebG.Wahl

/-!
# Fragen: Berufsausübung der Hebamme und Österreichisches Hebammengremium

Beispielfragen an die Module `HebG.Ausuebung`, `HebG.Gremium` und `HebG.Wahl`. Stand der Vorschriften: 26. Dezember 2026.
Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Hebammengremium

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- **Frage:** Zwei Stunden nach der Geburt ist die Nachgeburt noch nicht da, es blutet aber nicht. Darf die Hebamme ohne Arzt
    weitermachen, wenn es kein Notfall ist?
    **Antwort:** Nein. Dann darf sie nur nach ärztlicher Anordnung und mit einer Ärztin oder einem Arzt arbeiten
    (§ 4 Abs 1 und Abs 3 Z 8 Hebammengesetz). Im Notfall beantwortet das Modell die Frage offen. -/
theorem frage_nachgeburt :
    HebG.Ausuebung.darfOhneArzt
      (HebG.Ausuebung.anordnungNoetig { HebG.Ausuebung.musterGeburt with minutenSeitGeburtDesKindes := 120 }) false
      = .nein := by decide

/-- **Frage:** Die Mutter will eine Nottaufe, der Vater nicht. Darf die Hebamme taufen?
    **Antwort:** Offen. Das Gesetz verlangt die Einwilligung der Eltern und sagt nicht, ob eine Stimme genügt (§ 6 Abs 6
    Hebammengesetz). Die Regeln der Obsorge sind nicht eingerechnet: Bei gemeinsamer Obsorge braucht etwa der Eintritt in eine
    Kirche die Zustimmung des anderen Elternteils (§ 167 Abs 2 ABGB). -/
theorem frage_nottaufe : HebG.Ausuebung.nottaufe ⟨2026, 12, 26⟩ 2 1 = some .offen := by decide +kernel

/-- **Frage:** Eine Hebamme aus Deutschland will vorübergehend in Österreich arbeiten. Ihr Abschluss muss nicht nachgeprüft
    werden, sie erfüllt die Voraussetzungen des § 21 Abs 1, kommt dafür nach Österreich und hat alles vollständig gemeldet. Muss sie noch auf eine Antwort warten?
    **Antwort:** Nein. Sie darf nach der vollständigen Meldung beginnen (§ 21 Abs 7 Z 2 Hebammengesetz). -/
theorem frage_gast :
    HebG.Ausuebung.darfBeginnen ⟨.ja, true, true, false, ⟨2026, 3, 2⟩, .keine⟩ ⟨2026, 3, 3⟩ = some .ja := by decide +kernel

/-- **Frage:** Darf eine Hebamme schon arbeiten, sobald sie sich zur Eintragung in das Hebammenregister angemeldet hat?
    **Antwort:** Nein. Erst wenn sie die Bestätigung über die Eintragung in das Hebammenregister bekommen hat (§ 42a Abs 6
    Hebammengesetz). -/
theorem frage_hebamme_anmeldung : HebG.Gremium.darfAufnehmen ⟨2026, 12, 26⟩ false = some .nein := by decide +kernel

/-- **Frage:** Zur Hauptversammlung kommen von 300 Wahlberechtigten außer der Vorsitzenden nur 99. Darf nach einer Stunde
    Warten trotzdem über die Tagesordnung beschlossen werden?
    **Antwort:** Ja. Nach einer Wartestunde dürfen die Erschienenen über die vorliegende Tagesordnung beschließen (§ 46 Abs 5
    Hebammengesetz). -/
theorem frage_wartestunde : HebG.Gremium.beschlussfaehig ⟨2026, 12, 26⟩ 99 300 true true = some true := by decide +kernel

/-- **Frage:** Ein Viertel der Mitglieder verlangt am 2. März 2026 eine außerordentliche Hauptversammlung. Reicht es, wenn sie
    am 17. März einberufen wird?
    **Antwort:** Nein. Sie ist innerhalb von vierzehn Tagen einzuberufen, das ist hier bis 16. März (§ 46 Abs 7
    Hebammengesetz). -/
theorem frage_einberufung :
    HebG.Gremium.einberufungRechtzeitig 400 100 ⟨2026, 3, 2⟩ ⟨2026, 3, 17⟩ = some .nein := by decide +kernel

/-- **Frage:** In einem Bundesland arbeiten 251 Hebammen. Wie viele Mandate hat das Land im Gremialvorstand: drei?
    **Antwort:** Ja. Zwei für die zweihundert, je eines auf hundert, und eines für den Rest von 51 (§ 48 Abs 2 Hebammengesetz). -/
theorem frage_mandate : HebG.Wahl.mandate 251 = 3 := by decide

/-- **Frage:** Bei der Wahl der Präsidentin hat eine Kandidatin 5 von 10 gültigen Stimmen. Ist sie gewählt?
    **Antwort:** Nein. Nötig sind mehr als die Hälfte; sonst kommt es zur Stichwahl (§ 49 Abs 1 und 2 Hebammengesetz). -/
theorem frage_praesidium : HebG.Wahl.imErstenWahlgang 5 10 = false := by decide

end AustrianLawLean.Fragen.Hebammengremium
