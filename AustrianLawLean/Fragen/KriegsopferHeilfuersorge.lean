import AustrianLawLean.KOVG.Fassungen
import AustrianLawLean.KOVG.Rehabilitation
import AustrianLawLean.KOVG.Krankengeld
import AustrianLawLean.KOVG.Ruhen
import AustrianLawLean.KOVG.Orthopaedie

/-!
# Fragen: Kriegsopferversorgung, Ausbildung, Heilfürsorge und Hilfsmittel

Beispielfragen an die Module `KOVG/Rehabilitation.lean`, `KOVG/Heilfuersorge.lean`, `KOVG/Krankengeld.lean`,
`KOVG/Ruhen.lean` und `KOVG/Orthopaedie.lean`. Die Antworten gelten im Modell für den jeweils genannten Stichtag
(Annahmen und Lesarten im Dateikopf der Module) und betreffen das österreichische Kriegsopferversorgungsgesetz. Keine
Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.KriegsopferHeilfuersorge

open AustrianLawLean.KOVG AustrianLawLean.Grundlagen AustrianLawLean.Grundlagen.Wertung

/-- **Frage:** Sie sind nach dem österreichischen Kriegsopferversorgungsgesetz erwerbsunfähig. Bekommen Sie die Heilfürsorge
auch für eine Krankheit, die mit Ihrer Dienstbeschädigung nichts zu tun hat?
**Antwort:** Ja. Erwerbsunfähige haben in Österreich Anspruch auf Heilfürsorge bei jeder Gesundheitsstörung. -/
theorem frage_kovg_fremde_krankheit :
    Fassungen.gilt .p23 ⟨2026, 3, 1⟩ (Heilfuersorge.anspruch false .erwerbsunfaehig false true true) = some true := by decide

/-- **Frage:** Sie sind krankenversichert und haben wegen Ihrer Dienstbeschädigung schon 26 Wochen Krankengeld und Spitalspflege
von der Kasse bekommen. Beginnt die Dauer bei einer neuen Erkrankung aus derselben Dienstbeschädigung von vorne?
**Antwort:** Nein. Nach dem österreichischen Kriegsopferversorgungsgesetz sind die 26 Wochen dann für diese Dienstbeschädigung
verbraucht. Solange Ihnen nach den Kassenvorschriften ein Anspruch zusteht,
muss die Kasse trotzdem weiterleisten, gegen Ersatz ihrer Aufwendungen. -/
theorem frage_kovg_26_wochen :
    Fassungen.gilt .p26 ⟨2026, 3, 1⟩ (Heilfuersorge.kvTage 182 10) = some 0 ∧
    Fassungen.gilt .p26 ⟨2026, 3, 1⟩ (Heilfuersorge.kvTageGesamt 182 10 30) = some 10 := by decide

/-- **Frage:** Sie haben während einer Krankheit außer der Beschädigtenrente ein Einkommen, das genau so hoch ist wie Grund- und
Zusatzrente eines Erwerbsunfähigen samt Familienzulagen. Entfällt dadurch das Krankengeld?
**Antwort:** Nein. Nach dem österreichischen Kriegsopferversorgungsgesetz entfällt es erst, wenn das Einkommen diese Höhe
übersteigt; die übrigen Voraussetzungen sind hier als erfüllt angenommen. -/
theorem frage_kovg_einkommen_an_der_grenze : Fassungen.gilt .p28 ⟨2026, 3, 1⟩ (Krankengeld.anspruch ⟨.ja, true, false, 150000, 150000⟩) = some .ja := by decide

/-- **Frage:** Sie beziehen eine Pflegezulage nach dem österreichischen Kriegsopferversorgungsgesetz und werden am 10. März mit
voller Verpflegung ins Spital aufgenommen. Ruht die Zulage schon am Aufnahmetag?
**Antwort:** Nein. Sie ruht erst ab dem folgenden Tag; auf Antrag kann sie unter Voraussetzungen weiterbezahlt werden. -/
theorem frage_kovg_aufnahmetag : Fassungen.gilt .p29 ⟨2026, 3, 1⟩ (Ruhen.ruht ⟨2026, 3, 10⟩ none ⟨2026, 3, 10⟩) = some false := by decide

/-- **Frage:** Ihr Spitalsaufenthalt mit voller Verpflegung beginnt im März und dauert an. Wird Ihr Zuschuss für
Diätverpflegung im Juli noch bezahlt?
**Antwort:** Nein. Er ist in Österreich nach dem Kriegsopferversorgungsgesetz ab dem 1. Juli, dem vierten Folgemonat,
einzustellen. -/
theorem frage_kovg_diaet_juli : Fassungen.gilt .p29 ⟨2026, 3, 1⟩ (Ruhen.eingestellt .diaetzuschuss false ⟨2026, 3, 5⟩ none 2026 7) = some true := by decide

/-- **Frage:** Sie benötigen wegen Ihrer Dienstbeschädigung überwiegend einen Rollstuhl. Haben Sie einen Rechtsanspruch auf den
Zuschuss zur Wohnungsadaptierung nach § 22b?
**Antwort:** Nein. Die Behörde kann in Österreich einen Zuschuss bis 10 900,93 Euro gewähren; sie muss es nicht. Davon getrennt gibt es in
der orthopädischen Versorgung einen Kostenersatz für behinderungsgerechte Sanitärausstattung (§ 32). -/
theorem frage_kovg_wohnung : Fassungen.gilt .p22b ⟨2026, 3, 1⟩ (Rehabilitation.zusage .wohnung true 500000 0) = some .ermessen := by decide

/-- **Frage:** Sie machen eine vom Bundesamt bewilligte berufliche Ausbildung, die vier Monate dauern soll. Sind Sie dadurch nach
dem österreichischen Kriegsopferversorgungsgesetz arbeitslosenversichert?
**Antwort:** Nein. Dafür muss die Ausbildung mindestens fünf Monate dauern. -/
theorem frage_kovg_vier_monate : Fassungen.gilt .p22 ⟨2026, 3, 1⟩ (Rehabilitation.pflichtversichert .arbeitslosen false 4) = some false := by decide

/-- **Frage:** Sie fahren zu einer Vorladung der Versorgungsbehörde, und von Ihrer Wohnung sind es zweieinhalb Kilometer. Werden
Ihnen die Kosten für Bus oder Straßenbahn ersetzt?
**Antwort:** Ja. Bei mehr als zwei Kilometern zwischen Wohnung und Ziel sind sie in Österreich zu ersetzen, mit den
Tarifermäßigungen, die Ihnen zustehen. -/
theorem frage_kovg_nahverkehr : Fassungen.gilt .p49 ⟨2026, 3, 1⟩ (Orthopaedie.nahverkehr false 2500) = some true := by decide

end AustrianLawLean.Fragen.KriegsopferHeilfuersorge
