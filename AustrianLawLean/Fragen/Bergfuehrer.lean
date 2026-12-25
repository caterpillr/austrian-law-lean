import AustrianLawLean.VbgBergfG.Bergfuehrer
import AustrianLawLean.VbgBergfG.Befugnis
import AustrianLawLean.SbgBSFG.Bergfuehrer
import AustrianLawLean.SbgBSFG.Befugnis
import AustrianLawLean.KtnBSFG.Bergfuehrer
import AustrianLawLean.KtnBSFG.Befugnis

/-!
# Fragen: Bergführer- und Bergsportführergesetze (Vorarlberg, Salzburg, Kärnten)

Beispielfragen an die Module `VbgBergfG.Bergfuehrer`, `SbgBSFG.Bergfuehrer` und `KtnBSFG.Bergfuehrer` (Erteilung) sowie
`VbgBergfG.Befugnis`, `SbgBSFG.Befugnis` und `KtnBSFG.Befugnis` (Ausübung, Ende, Strafen). Die Antworten gelten im Modell
(siehe Dateikopf der Module), mit den dort genannten Annahmen. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Bergfuehrer

/-! ## Bergführer in Vorarlberg -/

open AustrianLawLean.VbgBergfG.Bergfuehrer in
/-- **Frage:** Ein Österreicher, der am 15. Juni 2021 achtzehn Jahre alt wird, hat die Prüfungen abgelegt und ist ärztlich geeignet,
    ist nicht verurteilt und hatte nie eine Konzession. Bekommt er in Vorarlberg die Konzession als Bergführer?
    **Antwort:** Ja, wenn die Verlässlichkeit bejaht wird (Annahme). Ohne Verurteilung und Widerruf ist nach § 4 Abs 3 und 4 kein
    Ausschluss gegeben. -/
theorem frage_vbg_konzession_erwachsen :
    konzession { beispielAntrag with geburt := ⟨2003, 6, 15⟩, pruefung := ⟨2021, 6, 15⟩ } = some .ja := by rfl

open AustrianLawLean.VbgBergfG.Bergfuehrer in
/-- **Frage:** Eine Person wurde wegen einer vorsätzlichen Körperverletzung verurteilt, die mit mehr als einjähriger Freiheitsstrafe
    bedroht ist. Die Verurteilung ist nicht getilgt und unterliegt nicht der beschränkten Auskunft. Kann sie in Vorarlberg eine
    Konzession bekommen (Entscheidung ab dem 1. März 2020)?
    **Antwort:** Nein: nach § 4 Abs 3 gilt sie nicht als verlässlich. Dass die Unverlässlichkeit feststeht, schlägt jede andere
    Wertung. (Annahme: die Verurteilung ist nicht getilgt und nicht beschränkt auskunftsfähig; sonst greift Abs 3 nicht, und die
    Verlässlichkeit ist zu werten.) -/
theorem frage_vbg_verurteilung_nein :
    konzession { beispielAntrag with verurteiltNachAbs3 := true, verlaesslichSonst := .ja } = some .nein := by rfl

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
    erteilungsfaehig { beispielAntrag with verurteiltNachAbs3 := true, verlaesslichSonst := .ja } = some .nein := by rfl

open AustrianLawLean.SbgBSFG.Bergfuehrer in
/-- **Frage:** Eine Person hat alle Voraussetzungen, aber keine Haftpflichtversicherung. Darf ihr die Berg- und Schiführerbewilligung erteilt werden?
    **Antwort:** Nein: die Versicherung ist nach § 13 Abs 1 Z 4 ein Merkmal, das feststehen muss, auch wenn die Verlässlichkeit offen
    ist. -/
theorem frage_sbg_haftpflicht_nein :
    erteilungsfaehig { beispielAntrag with haftpflichtVersichert := false, verlaesslichSonst := .offen } = some .nein := by rfl

/-! ## Berg- und Schiführer in Kärnten -/

open AustrianLawLean.KtnBSFG.Bergfuehrer in
/-- **Frage:** Eine Person wurde wegen einer aus Gewinnsucht begangenen strafbaren Handlung verurteilt, die nicht getilgt ist, und die
    Auskunft aus dem Strafregister ist beschränkt. Darf ihr in Kärnten eine Genehmigung erteilt werden (ab dem 9. August 2022)?
    **Antwort:** Nein: nach § 5 Abs 2 lit b ist die Verlässlichkeit nicht gegeben, und die Gewinnsucht nennt § 5 Abs 3 nicht. -/
theorem frage_ktn_gewinnsucht_nein :
    zuErteilen { beispielAntrag with gewinnsucht := true, beschraenkt := true, verlaesslichSonst := .offen } = some .nein := by rfl

open AustrianLawLean.KtnBSFG.Bergfuehrer in
/-- **Frage:** Eine Person erfüllt alle persönlichen Voraussetzungen, auch die Verlässlichkeit ist bejaht. Hat sie in Kärnten einen
    Anspruch auf die Genehmigung als Berg- und Schiführer (Entscheidung ab dem 9. August 2022)?
    **Antwort:** Ja: nach § 8 Abs 3 hat die Bezirksverwaltungsbehörde die Genehmigung dann zu erteilen. -/
theorem frage_ktn_anspruch : zuErteilen beispielAntrag = some .ja := by rfl

open AustrianLawLean.KtnBSFG.Bergfuehrer in
/-- **Frage:** Eine Person wurde vorsätzlich verurteilt (mehr als einjährige Strafdrohung), die Verurteilung ist nicht getilgt, aber nur
    beschränkt auskunftsfähig. Muss ihr in Kärnten eine Genehmigung erteilt werden?
    **Antwort:** Offen: § 5 Abs 2 lit a verlangt „noch nicht getilgt“, § 5 Abs 3 nimmt die beschränkte Auskunft nur von seiner
    eigenen Regel aus. Ob das auf Abs 2 durchschlägt, entscheidet das Modell nicht. -/
theorem frage_ktn_beschraenkt_offen :
    zuErteilen { beispielAntrag with vorsaetzlichSchwer := true, beschraenkt := true, verlaesslichSonst := .ja } = some .offen := by rfl

/-! ## Ausübung, Ende und Strafen -/

/-- **Frage:** Eine Berg- und Schiführerin in Kärnten hat sich nicht gegen Haftpflicht versichert. Muss die Bezirksverwaltungsbehörde
    die Genehmigung entziehen (Entscheidung am 1. Dezember 2026)?
    **Antwort:** Ja: § 10 Abs 2 lit d verlangt die Entziehung, wenn der Versicherungspflicht nach § 16 nicht nachgekommen wird. -/
theorem frage_ktn_versicherung_entzug :
    KtnBSFG.Befugnis.entzug { KtnBSFG.Befugnis.beispielLage with unversichert := true } = some .ja := by rfl

/-- **Frage:** Kann ein Kärntner Berg- und Schiführer, der am 1. Jänner 2026 erstmals unbefugt führt, mit 2 200 Euro bestraft werden?
    **Antwort:** Nein: die 2 200 Euro gelten nach § 41 Abs 3 nur im Wiederholungsfall, sonst höchstens 720 Euro. (Annahme: keine
    strengere andere Strafdrohung.) -/
theorem frage_ktn_erstmals_hoechstens_720 :
    KtnBSFG.Befugnis.strafrahmen ⟨2026, 1, 1⟩ .fuehrenBergtour false false = some 72000 := by rfl

/-- **Frage:** Die Salzburger Landesregierung entscheidet über einen am 14. Jänner 2026 eingelangten Antrag nicht. Gilt die
    Bergführerbewilligung am 15. April 2026 als erteilt?
    **Antwort:** Ja: nach § 14 Abs 3 gilt sie als erteilt, wenn binnen drei Monaten kein Bescheid erlassen wird. (Annahme: die Frist
    läuft ab diesem Einlangen.) -/
theorem frage_sbg_fiktion :
    SbgBSFG.Befugnis.antragsstand ⟨2026, 1, 14⟩ none ⟨2026, 4, 15⟩ = some .fingiert := by decide +kernel

/-- **Frage:** Ein Salzburger Bergsportführer hat zweimal an der Fortbildung nicht teilgenommen. Ist die Befugnis deshalb zu entziehen?
    **Antwort:** Nein: § 15 Abs 2 Z 2 verlangt „öfter als zweimal“. (Annahme: keine Voraussetzung der Bewilligung ist weggefallen.) -/
theorem frage_sbg_zweimal_versaeumt :
    SbgBSFG.Befugnis.entzug ⟨2026, 1, 1⟩ .nein 2 = some .nein := by rfl

/-- **Frage:** Eine Vorarlberger Bergführerin wurde wegen einer mit mehr als einjähriger Freiheitsstrafe bedrohten Tat im Zusammenhang
    mit dem Beruf verurteilt; die Verurteilung ist getilgt. Ist die Konzession nach § 18 Abs 2 lit b zu widerrufen?
    **Antwort:** Nein: lit b nimmt die getilgte Verurteilung aus. (Annahme: keine andere Voraussetzung ist weggefallen.) -/
theorem frage_vbg_getilgt_kein_widerruf :
    VbgBergfG.Befugnis.widerruf
      { VbgBergfG.Befugnis.beispielLage with verurteiltImZusammenhang := true, getilgtOderBeschraenkt := true } = some .nein := by rfl

/-- **Frage:** Ein außerhalb Vorarlbergs anerkannter Bergführer wirbt in Vorarlberg Gäste für Skitouren an, führt aber niemanden.
    Ist das eine Übertretung nach § 46 Abs 1 lit a?
    **Antwort:** Nein: nach LVwG Vorarlberg, LVwG-1-1062/2024, ist bloßes Anwerben nicht mit Strafe bedroht (Entscheidung des
    Landesverwaltungsgerichts). -/
theorem frage_vbg_anwerben :
    VbgBergfG.Befugnis.tatbestandFuehren ⟨2024, 2, 5⟩ .angeworben false .offen = some .nein := by rfl

/-- **Frage:** Die Konzession einer Vorarlberger Bergführerin ruht seit dem 1. Juli 2015. Ist sie am 1. Juli 2025 erloschen?
    **Antwort:** Nein: nach § 18 Abs 3 erlischt sie erst, wenn mehr als zehn Jahre verstrichen sind, also ab dem 2. Juli 2025. -/
theorem frage_vbg_zehnter_jahrestag :
    VbgBergfG.Befugnis.erloschen ⟨2015, 7, 1⟩ ⟨2025, 7, 1⟩ = some false := by rfl

end AustrianLawLean.Fragen.Bergfuehrer
