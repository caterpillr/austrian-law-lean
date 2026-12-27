import AustrianLawLean.BgldFLG.Wirkungen
import AustrianLawLean.KtnFLG.Wirkungen
import AustrianLawLean.OoeFLG.Wirkungen

/-!
# Fragen: Flurverfassung, Wirkungen des Verfahrens und Agrargemeinschaften (Burgenland, Kärnten und Oberösterreich)

Beispielfragen an die Module `BgldFLG.Wirkungen`, `KtnFLG.Wirkungen` und `OoeFLG.Wirkungen`. Die Antworten gelten im Modell und
für den 26. Dezember 2026 (siehe Dateikopf der Module). Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.FlurverfassungWirkungen

open AustrianLawLean.Grundlagen AustrianLawLean.Grundlagen.Wertung

open AustrianLawLean.KtnFLG.Wirkungen in
/-- **Frage:** Eine Agrargemeinschaft in Kärnten verkauft eine unbebaute Wiese mit 1 500 Quadratmetern. Muss die Agrarbehörde
    das genehmigen?
    **Antwort:** Nein. Bis 2 000 Quadratmeter genügt bei unbebauten Grundstücken, der Behörde den Verkauf bekannt zu geben. -/
theorem frage_ktn_wiese_verkauf : erfordernis ⟨2026, 12, 26⟩ .veraeusserung false 1500 = some .bekanntgabe := by decide

open AustrianLawLean.BgldFLG.Wirkungen in
/-- **Frage:** Dieselbe Wiese mit 1 500 Quadratmetern liegt im Burgenland. Muss der Verkauf genehmigt werden?
    **Antwort:** Ja. Im Burgenland sind nur Verkäufe bis 1 000 Quadratmeter frei. -/
theorem frage_bgld_verkauf : genehmigungNoetig ⟨2026, 12, 26⟩ .veraeusserung 1500 = some true := by decide

open AustrianLawLean.OoeFLG.Wirkungen in
/-- **Frage:** In Oberösterreich soll ein Wegerecht auf 50 Quadratmetern Gemeinschaftsgrund eingeräumt werden. Ist das ohne
    Genehmigung möglich?
    **Antwort:** Nein. Die Belastung braucht immer die Genehmigung, auch bei kleinen Flächen. -/
theorem frage_ooe_belastung : genehmigungNoetig ⟨2026, 12, 26⟩ .belastung 50 = some true := by decide

open AustrianLawLean.KtnFLG.Wirkungen in
/-- **Frage:** In Kärnten läuft eine Zusammenlegung. Die Verordnung beschränkt Pachtverträge. Braucht Ihr neuer
    Pachtvertrag über ein einbezogenes Grundstück die Genehmigung der Agrarbehörde?
    **Antwort:** Ja, wenn die Verordnung diese Beschränkung ausdrücklich angeordnet hat. -/
theorem frage_ktn_pacht : genehmigungNoetig ⟨2026, 12, 26⟩ ⟨false, false, true⟩ .pachtOderDinglichesRecht = some true := by decide

open AustrianLawLean.OoeFLG.Wirkungen in
/-- **Frage:** In Oberösterreich läuft eine Zusammenlegung. Braucht Ihr neuer Pachtvertrag die Bewilligung der Agrarbehörde?
    **Antwort:** Nein. Die bewilligungspflichtigen Vorhaben sind Nutzungsänderungen, Anlagen, das Entfernen von Boden und von
    Landschaftselementen. -/
theorem frage_ooe_pacht : bewilligungNoetig ⟨2026, 12, 26⟩ ⟨true, true, false⟩ .sonstiges = some false := by decide

open AustrianLawLean.OoeFLG.Wirkungen in
/-- **Frage:** Eine Agrargemeinschaft in Oberösterreich hat acht Berechtigte, zwei beantragen die Regulierung. Muss die Behörde
    das Verfahren einleiten, wenn die wirtschaftlichen Voraussetzungen vorliegen?
    **Antwort:** Ja. Ein Viertel der Berechtigten genügt. -/
theorem frage_ooe_regulierung : regulierungPflicht ⟨2026, 12, 26⟩ .ja 8 2 = some .ja := by decide

open AustrianLawLean.BgldFLG.Wirkungen in
/-- **Frage:** Im Burgenland stimmen für die Sonderteilung zwei von drei übrigen Mitgliedern, sie halten aber nur 40 von 100
    Anteilen. Reicht das?
    **Antwort:** Offen. Das Gesetz verlangt eine Zweidrittelmehrheit und sagt nicht, ob nach Köpfen oder nach Anteilen. -/
theorem frage_bgld_sonderteilung : sonderteilungZustimmung ⟨2026, 12, 26⟩ ⟨3, 2, 100, 40⟩ = some .offen := by decide

open AustrianLawLean.BgldFLG.Wirkungen in
/-- **Frage:** Sie wollen im Burgenland Ihr Anteilsrecht an ein anderes Mitglied verkaufen und zeigen das am 13. November 2026 an.
    Die Frist wurde nicht verlängert. Am 29. Dezember erklärt die Agrargemeinschaft, sie wolle selbst kaufen. Ist das noch rechtzeitig?
    **Antwort:** Nein. Die sechs Wochen endeten wegen der Feiertage am 28. Dezember. -/
theorem frage_bgld_vorkauf : vorkaufRechtzeitig ⟨2026, 11, 13⟩ ⟨2026, 12, 29⟩ none = some .nein := by decide +kernel

open AustrianLawLean.BgldFLG.Wirkungen in
/-- **Frage:** Die Agrargemeinschaft erklärt rechtzeitig, das angebotene Anteilsrecht selbst zu kaufen, bietet aber keine Zahlung an.
    Hat sie ihr Vorkaufsrecht ausgeübt?
    **Antwort:** Nein. Nach dem Verwaltungsgerichtshof braucht es auch ein rechtzeitiges, konkretes und echtes Zahlungsangebot. -/
theorem frage_bgld_zahlungsangebot : vorkaufAusgeuebt ⟨2026, 11, 13⟩ ⟨2026, 12, 1⟩ none none = some .nein := by decide +kernel

open AustrianLawLean.KtnFLG.Wirkungen in
/-- **Frage:** In Kärnten beschädigt jemand absichtlich Vermessungszeichen, und die Tat ist gerichtlich strafbar. Kommt noch eine
    Verwaltungsstrafe nach dem Flurverfassungsgesetz dazu?
    **Antwort:** Nein. Ist die Tat Sache der Gerichte, ist sie in Kärnten keine Verwaltungsübertretung nach diesem Gesetz. -/
theorem frage_ktn_gericht : strafe ⟨2026, 12, 26⟩ .zeichen true = some .gerichtlich := by decide

open AustrianLawLean.BgldFLG.Wirkungen in
/-- **Frage:** Im Burgenland beschädigt jemand absichtlich Vermessungszeichen, und die Tat ist gerichtlich strafbar. Kommt noch
    eine Verwaltungsstrafe nach dem Flurverfassungsgesetz dazu?
    **Antwort:** Nach dem Wortlaut ja: bis zu 2 200 Euro oder sechs Wochen Arrest, zusätzlich zur Strafe durch das Gericht. Ob Sie
    dafür tatsächlich zweimal bestraft werden dürfen, ist damit nicht gesagt. Lassen Sie das prüfen. -/
theorem frage_bgld_gericht : strafe ⟨2026, 12, 26⟩ .zeichen true = some (.uebertretung ⟨220000, 42⟩) := by decide

open AustrianLawLean.OoeFLG.Wirkungen in
/-- **Frage:** Jemand versetzt in Oberösterreich einen Grenzstein des laufenden Verfahrens, ohne dass die Tat vor ein
    Gericht gehört. Kann die Geldstrafe mehr als 1 000 Euro betragen?
    **Antwort:** Nein. Der Rahmen reicht bis 1 000 Euro. -/
theorem frage_ooe_strafe : strafe ⟨2026, 12, 26⟩ .markierung false = some (.uebertretung 100000) := by decide

end AustrianLawLean.Fragen.FlurverfassungWirkungen
