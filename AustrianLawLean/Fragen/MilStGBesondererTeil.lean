import AustrianLawLean.MilStG.Entziehung
import AustrianLawLean.MilStG.Ordnung
import AustrianLawLean.MilStG.Dienstpflichten
import AustrianLawLean.MilStG.Vorgesetzte
import AustrianLawLean.MilStG.Einsatz

/-!
# Fragen: Militärstrafgesetz 1970 (Dienstentziehung, Ordnung, Wache, Vorgesetzte, Einsatz)

Beispielfragen an die Module `MilStG.Entziehung`, `MilStG.Ordnung`, `MilStG.Dienstpflichten`, `MilStG.Vorgesetzte` und
`MilStG.Einsatz` (Fassungen am 29. Dezember 2026). Die Strafrahmen gelten für Täter ab 21 Jahren, außer wo die Frage ein anderes Alter
nennt; die Geldstrafe in Tagessätzen ist nicht gerechnet. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.MilStGBesondererTeil

open AustrianLawLean.MilStG.Rahmen
open AustrianLawLean.MilStG.Entziehung
open AustrianLawLean.MilStG.Ordnung
open AustrianLawLean.MilStG.Dienstpflichten
open AustrianLawLean.MilStG.Vorgesetzte
open AustrianLawLean.MilStG.Einsatz

/-- **Frage:** Sie sind mindestens 21, Soldat in Österreich und machen sich absichtlich dienstuntauglich, um dem Dienst zu entgehen; Sie fehlen 30
    Stunden. Kann Ihnen eine Freiheitsstrafe drohen?
    **Antwort:** Ja. Schon bei mehr als 24 Stunden bis zu sechs Monate, bei mehr als acht Tagen bis zu einem Jahr
    (§ 10 Abs 1 MilStG). Bei mehr als 24 Stunden ist auch eine Geldstrafe möglich. -/
theorem frage_untauglich_30_stunden :
    untauglichkeitRahmen ⟨2026, 3, 1⟩ false true false true false 30 = .bisZu 6 ∧
      untauglichkeitRahmen ⟨2026, 3, 1⟩ false true false true false 24 = .keinTatbestand := by decide

/-- **Frage:** Sie sind mindestens 21, täuschen in Österreich eine Krankheit grob vor, um fünf Tage vom Dienst beim Bundesheer wegzubleiben, und wollen
    sich nicht dauerhaft entziehen. Ist schon die Täuschung gerichtlich strafbar?
    **Antwort:** Nein, für die Täuschung gibt es erst bei mehr als acht Tagen eine Strafe. Das vorsätzliche Fernbleiben von mehr als
    24 Stunden kann aber als unerlaubte Abwesenheit mit bis zu sechs Monaten bestraft werden (§§ 8 und 11 MilStG). -/
theorem frage_taeuschung_fuenf_tage :
    taeuschungRahmen ⟨2026, 3, 1⟩ false false true false .ja 5 = .keinTatbestand ∧
      AustrianLawLean.MilStG.Strafrahmen.abwesenheitRahmen ⟨2026, 3, 1⟩ true true false 120 = .bisZu 6 := by decide

/-- **Frage:** Sie sind mindestens 21, Soldat in Österreich, befolgen einen Befehl, greifen dabei aber Ihren Vorgesetzten absichtlich tätlich an, um ihn zu beleidigen. Kann das
    strafbar sein?
    **Antwort:** Ja. Ein tätlicher Angriff auf einen Vorgesetzten im Dienst wird mit bis zu einem Jahr bestraft, wenn keine strengere
    Bestimmung greift; wegen Ungehorsams werden Sie dagegen nicht bestraft (§ 22 MilStG). -/
theorem frage_taetlich_befolgt :
    angriffVorgesetzter ⟨2026, 3, 1⟩ true true true false false true .nein false = .bisZu 12 ∧
      AustrianLawLean.MilStG.Strafrahmen.ungehorsamRahmen ⟨2026, 3, 1⟩ false false false beispielBefehlOhneMangel = .keinTatbestand := by
  decide

/-- **Frage:** Sie sind mindestens 21, stehen als Wache im Einsatz und verlassen absichtlich Ihren Posten, ohne verwerflichen Beweggrund und ohne dass dadurch eine Gefahr entsteht oder die Truppe
    erheblich beeinträchtigt wird. Droht
    Ihnen in Österreich der strenge Rahmen von bis zu fünf Jahren?
    **Antwort:** Nein. Ohne konkrete Gefahr bleibt es bei bis zu einem Jahr. Mit Gefahr sind es im Einsatz sechs Monate bis fünf
    Jahre, im Einsatz zur militärischen Landesverteidigung sogar ein bis zehn Jahre (§§ 24 und 38 MilStG). -/
theorem frage_wache_einsatz :
    wachverfehlung ⟨2026, 3, 1⟩ .verlassen true true .nein true false = .bisZu 12 ∧
      wachverfehlung ⟨2026, 3, 1⟩ .verlassen true true .ja true false = .vonBis 6 60 ∧
      einsatzRahmen ⟨2026, 3, 1⟩ .litA .p24a2f2 .nein .ja true .nein false = .vonBis 12 120 := by decide

/-- **Frage:** Sie sind mindestens 21, Soldat und nehmen in einer österreichischen Kaserne einem anderen Soldaten eine Sache weg, die ihm gehört. Gilt für Sie ein
    eigener Strafrahmen beim Bundesheer?
    **Antwort:** Ja. Wer einen anderen Soldaten bestiehlt, also sich oder einen Dritten bereichern will, dem droht bis zu einem
    Jahr; musste er die Sache bewachen, bis zu drei Jahre (§ 31 MilStG). -/
theorem frage_kameradschaftsdiebstahl :
    militaerischerDiebstahl ⟨2026, 3, 1⟩ true false false true .nein false = .bisZu 12 ∧
      militaerischerDiebstahl ⟨2026, 3, 1⟩ true false true true .nein false = .bisZu 36 := by decide

/-- **Frage:** Sie sind Soldat in Österreich und erzählen nach dem Ende Ihrer Dienstzeit ein militärisches Geheimnis, das Sie beim
    Bundesheer erfahren haben. Können Sie dafür noch bestraft werden?
    **Antwort:** Ja. Wer das Geheimnis als Soldat erfahren hat, ist auch nach dem Ende der Dienstzeit zu bestrafen
    (§ 28 MilStG). -/
theorem frage_geheimnis_nach_dienst :
    preisgabe ⟨2026, 3, 1⟩ false true true .ja .nein .nein false = .bisZu 24 := by decide

/-- **Frage:** Sie sind als Vorgesetzter in Österreich grob nachlässig, und ein Untergebener erleidet dadurch nur eine leichte
    Verletzung. Ist das nach der Obsorgepflicht strafbar?
    **Antwort:** Nein. Erfasst sind nur eine schwere Verletzung, eine Verletzung mit Dauerfolgen oder der Tod eines Soldaten
    (§ 33 MilStG). -/
theorem frage_obsorge_leicht :
    obsorge ⟨2026, 3, 1⟩ true .ja .leichteVerletzung .nein false = .keinTatbestand := by decide

/-- **Frage:** Sie sind mindestens 21 und versuchen in Österreich, einen Rangniederen durch ein Versprechen davon abzubringen, sich über Sie zu
    beschweren. Ist das schon strafbar, obwohl er sich trotzdem beschwert?
    **Antwort:** Ja. Schon der Versuch, ihn dazu zu bewegen, wird mit bis zu sechs Monaten oder Geldstrafe bestraft, wenn keine
    strengere Bestimmung greift (§ 37 Abs 1 MilStG). -/
theorem frage_eingabe :
    eingabenUnterdrueckung ⟨2026, 3, 1⟩ .rangniederer true false .nein false = .bisZu 6 := by decide

/-- **Frage:** Sie sind mindestens 21 und handeln im Einsatz zur militärischen Landesverteidigung aus Angst vor Gefahr: Sie
    befolgen einen Befehl nicht und bleiben trotz Abmahnung dabei, obwohl Sie sich der Gefahr aussetzen müssten. Dadurch
    entsteht keine Gefahr, und die Truppe wird nicht erheblich beeinträchtigt. Wird das in Österreich strenger bestraft?
    **Antwort:** Ja. Die Furcht steht dann einem verwerflichen Beweggrund gleich. Im Einsatz ist der Ungehorsam schwerer Ungehorsam,
    und der Rahmen ist ein bis fünf Jahre statt sechs Monate bis fünf Jahre (§§ 14 und 38 Abs 2 und 6 MilStG). -/
theorem frage_einsatz_furcht :
    einsatzRahmen ⟨2026, 3, 1⟩ .litA .p12 (verwerflich .nein true .ja) .nein false .nein false = .vonBis 12 60 := by decide

/-- **Frage:** Sie verabreden sich in Österreich mit einem einzigen Kameraden zum gemeinsamen Ungehorsam. Ist diese Verabredung schon
    strafbar?
    **Antwort:** Nein. Für diese Verabredung braucht es mehrere andere Soldaten; bei der Verabredung zur Meuterei genügt dagegen
    einer (§§ 16 und 19 MilStG). -/
theorem frage_verabredung_zwei :
    verabredungUngehorsam ⟨2026, 3, 1⟩ true 1 beispielBefehlOhneMangel beispielKeineReue false = .keinTatbestand ∧
      verabredungMeuterei ⟨2026, 3, 1⟩ true 1 beispielKeineReue false = .bisZu 36 := by decide

/-- **Frage:** Sie sind Soldat in Österreich und noch keine 21 Jahre alt. Ändert das die Strafe, wenn Sie im Einsatz zur
    militärischen Landesverteidigung aus Angst vor Gefahr einen Befehl trotz Abmahnung nicht befolgen?
    **Antwort:** Ja. Von 18 bis 20 fällt die Mindeststrafe von einem Jahr weg, das Höchstmaß bleibt fünf Jahre. Unter 18 ist
    das Höchstmaß halbiert, hier zweieinhalb Jahre (§§ 5 und 19 Jugendgerichtsgesetz). Bei Taten gegen Leib und Leben mit
    mindestens fünf Jahren Höchststrafe bleibt für 18- bis 20-Jährige der Rahmen für Erwachsene. -/
theorem frage_unter_21 :
    jugendRahmen 19 ⟨2026, 3, 1⟩ ⟨2026, 6, 1⟩ .nein
        (einsatzRahmen ⟨2026, 3, 1⟩ .litA .p12 (verwerflich .nein true .ja) .nein false .nein false) = .bisZu 60 ∧
      jugendRahmen 17 ⟨2026, 3, 1⟩ ⟨2026, 6, 1⟩ .nein
        (einsatzRahmen ⟨2026, 3, 1⟩ .litA .p12 (verwerflich .nein true .ja) .nein false .nein false) = .bisZu 30 ∧
      jugendRahmen 19 ⟨2026, 3, 1⟩ ⟨2026, 6, 1⟩ .ja (.vonBis 12 120) = .vonBis 12 120 := by decide

end AustrianLawLean.Fragen.MilStGBesondererTeil
