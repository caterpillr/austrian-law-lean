import AustrianLawLean.VbgBergfG.Bergfuehrer
import AustrianLawLean.SbgBSFG.Bergfuehrer
import AustrianLawLean.KtnBSFG.Bergfuehrer

/-!
# Fragen: Bergführer- und Bergsportführergesetze (Vorarlberg, Salzburg, Kärnten)

Beispielfragen an die Module `VbgBergfG.Bergfuehrer`, `SbgBSFG.Bergfuehrer` und `KtnBSFG.Bergfuehrer`. Die Antworten gelten im Modell
(siehe Dateikopf der Module), mit den dort genannten Annahmen. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Bergfuehrer

/-! ## Bergführer in Vorarlberg -/

open AustrianLawLean.VbgBergfG.Bergfuehrer in
/-- **Frage:** Ein Österreicher, der am 15. Juni 2018 achtzehn Jahre alt wird, hat die Prüfungen abgelegt und ist ärztlich geeignet,
    ist nicht verurteilt. Bekommt er in Vorarlberg die Konzession als Bergführer?
    **Antwort:** Ja, wenn die Verlässlichkeit bejaht wird (Annahme: `verlaesslichSonst` ist `ja`; ohne Verurteilung und Widerruf ist
    nach § 4 Abs 3 und 4 kein Ausschluss gegeben). -/
theorem frage_vbg_konzession_erwachsen :
    konzession { beispielAntrag with geburt := ⟨2000, 6, 15⟩, pruefung := ⟨2018, 6, 15⟩ } = .ja := by rfl

open AustrianLawLean.VbgBergfG.Bergfuehrer in
/-- **Frage:** Eine Person wurde wegen einer vorsätzlichen Körperverletzung verurteilt, die mit mehr als einjähriger Freiheitsstrafe
    bedroht ist. Die Verurteilung ist nicht getilgt und unterliegt nicht der beschränkten Auskunft. Kann sie in Vorarlberg eine
    Konzession bekommen?
    **Antwort:** Nein: nach § 4 Abs 3 gilt sie nicht als verlässlich. Dass die Verlässlichkeit damit feststeht, schlägt jede andere
    Wertung. (Annahme: die Verurteilung ist nicht getilgt und nicht beschränkt auskunftsfähig; sonst greift Abs 3 nicht, und die
    Verlässlichkeit ist zu werten.) -/
theorem frage_vbg_verurteilung_nein :
    konzession { beispielAntrag with verurteiltNachAbs3 := true, verlaesslichSonst := .ja } = .nein := by rfl

open AustrianLawLean.VbgBergfG.Bergfuehrer in
/-- **Frage:** Die Konzession wurde am 1. März 2020 nach § 18 Abs 2 lit b widerrufen. Schließt dieser Widerruf am 2. März 2030 die
    Verlässlichkeit nach § 4 Abs 4 noch aus?
    **Antwort:** Nein, nach § 4 Abs 4 nicht mehr: die zehn Jahre sind verstrichen (am 28. Februar 2030 bestand der Ausschluss noch; den
    Jahrestag selbst lässt das Modell offen). Ob eine neue Konzession erteilt wird, hängt von den übrigen Voraussetzungen ab. -/
theorem frage_vbg_widerruf_zehn_jahre :
    abs4Ausschluss { beispielAntrag with widerrufLitBC := some ⟨2020, 3, 1⟩, pruefung := ⟨2030, 3, 2⟩ } = false := by rfl

/-! ## Bergsportführer in Salzburg -/

open AustrianLawLean.SbgBSFG.Bergfuehrer in
/-- **Frage:** Eine Person wurde rechtskräftig wegen Betrugs verurteilt, der fremdes Vermögen schädigt. Die Verurteilung ist nicht getilgt.
    Darf ihr in Salzburg eine Berg- und Schiführerbewilligung erteilt werden?
    **Antwort:** Nein: § 13 Abs 3 nennt die Vermögensdelikte ausdrücklich. (Annahme: die Verurteilung ist nicht nach dem Tilgungsgesetz
    getilgt und unterliegt keiner beschränkten Auskunft.) -/
theorem frage_sbg_vermoegensdelikt_nein :
    erteilungsfaehig { beispielAntrag with verurteiltNachAbs3 := true, verlaesslichSonst := .ja } = .nein := by rfl

open AustrianLawLean.SbgBSFG.Bergfuehrer in
/-- **Frage:** Eine Person hat alle Voraussetzungen, aber keine Haftpflichtversicherung. Darf ihr die Berg- und Schiführerbewilligung erteilt werden?
    **Antwort:** Nein: die Versicherung ist nach § 13 Abs 1 Z 4 ein Merkmal, das feststehen muss, auch wenn die Verlässlichkeit offen
    ist. -/
theorem frage_sbg_haftpflicht_nein :
    erteilungsfaehig { beispielAntrag with haftpflichtVersichert := false, verlaesslichSonst := .offen } = .nein := by rfl

/-! ## Berg- und Schiführer in Kärnten -/

open AustrianLawLean.KtnBSFG.Bergfuehrer in
/-- **Frage:** Eine Person wurde wegen einer aus Gewinnsucht begangenen strafbaren Handlung verurteilt, die nicht getilgt ist, und die
    Auskunft aus dem Strafregister ist beschränkt. Darf ihr in Kärnten eine Genehmigung erteilt werden?
    **Antwort:** Nein: nach § 5 Abs 2 lit b ist die Verlässlichkeit nicht gegeben, und die Gewinnsucht nennt § 5 Abs 3 nicht. -/
theorem frage_ktn_gewinnsucht_nein :
    erteilungsfaehig { beispielAntrag with gewinnsucht := true, beschraenkt := true, verlaesslichSonst := .offen } = .nein := by rfl

open AustrianLawLean.KtnBSFG.Bergfuehrer in
/-- **Frage:** Eine Person wurde vorsätzlich verurteilt (mehr als einjährige Strafdrohung), die Verurteilung ist nicht getilgt, aber nur
    beschränkt auskunftsfähig. Darf ihr eine Genehmigung erteilt werden?
    **Antwort:** Offen: § 5 Abs 2 lit a verlangt „noch nicht getilgt“, § 5 Abs 3 nimmt die beschränkte Auskunft nur von seiner
    eigenen Regel aus. Ob das auf Abs 2 durchschlägt, entscheidet das Modell nicht. -/
theorem frage_ktn_beschraenkt_offen :
    erteilungsfaehig { beispielAntrag with vorsaetzlichSchwer := true, beschraenkt := true, verlaesslichSonst := .ja } = .offen := by rfl

end AustrianLawLean.Fragen.Bergfuehrer
