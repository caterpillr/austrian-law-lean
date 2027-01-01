import AustrianLawLean.SbgLVBG.Aufnahme
import AustrianLawLean.SbgLVBG.Dienstpflichten
import AustrianLawLean.SbgLVBG.Leistungsfeststellung

/-!
# Fragen: Salzburger Landes-Vertragsbedienstete (Aufnahme, Dienstpflichten, Leistungsfeststellung)

Nicht erfasst sind die nach § 1 Abs 3 L-VBG ausgenommenen Gruppen (etwa Landestheater, Mozarteum-Orchester, Landesapotheke,
Lehrlinge, Vertragslehrpersonen). Beispielfragen an `SbgLVBG.Aufnahme`, `SbgLVBG.Dienstpflichten` und `SbgLVBG.Leistungsfeststellung`. Die Antworten
gelten im Modell und für privatrechtlich Bedienstete des Landes Salzburg (nicht für Beamtinnen, Beamte und Gemeindebedienstete).
Rechtslage bis 30. Juni 2027. Keine
Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.SbgVertragsbediensteteDienst

open AustrianLawLean.Grundlagen (Datum)

open AustrianLawLean.SbgLVBG.Aufnahme in
/-- **Frage:** Ich bin 17 und will beim Land Salzburg anfangen, in einer Stelle, für die das Mindestalter 18 gilt. Werde ich ganz normal
aufgenommen? (Rechtslage bis 30. Juni 2027)
**Antwort:** Nein, im Regelfall verlangt das Land Salzburg 18 Jahre. Davon kann nur in begründeten Ausnahmefällen abgesehen werden, wenn
keine geeignete Bewerbung ab 18 vorliegt; einen Anspruch darauf haben Sie nicht. In den Entlohnungsgruppen e, d, p 5 und p 4 gilt ein
niedrigeres Alter (§ 8 Abs 1 Z 4 und Abs 3 L-VBG). -/
theorem frage_sbg_siebzehn : aufnahme ⟨2027, 1, 1⟩ muster = some .nurBeiAusnahme := by decide +kernel

open AustrianLawLean.SbgLVBG.Dienstpflichten in
/-- **Frage:** Ich arbeite beim Land Salzburg und bin krank. Wann muss ich Bescheid geben, und brauche ich eine ärztliche Bestätigung?
(Rechtslage bis 30. Juni 2027)
**Antwort:** Melden Sie es sofort Ihrer oder Ihrem Vorgesetzten. Eine ärztliche Bescheinigung brauchen Sie, wenn Sie länger als drei
Arbeitstage fehlen oder wenn sie verlangt wird. Wer sich nicht rechtzeitig meldet oder die Bescheinigung nicht bringt, verliert für
diese Zeit die Bezüge, außer er macht unabwendbare Hindernisse glaubhaft (§ 21 Abs 1, 2 und 5 L-VBG). -/
theorem frage_sbg_bestaetigung :
    bezuegeBeiAnzeige ⟨2027, 1, 1⟩ .nein .nein = some .nein ∧ bezuegeBeiAnzeige ⟨2027, 1, 1⟩ .nein .ja = some .ja ∧
    bescheinigungNoetig ⟨2027, 1, 1⟩ 4 false = some true ∧ bescheinigungNoetig ⟨2027, 1, 1⟩ 3 false = some false := by
  decide +kernel

open AustrianLawLean.SbgLVBG.Dienstpflichten in
/-- **Frage:** Ich arbeite beim Land Salzburg, meine Arbeit eignet sich für Homeoffice, ich erfülle alle Bedingungen. Habe ich damit
einen Anspruch auf Telearbeit? (Rechtslage bis 30. Juni 2027)
**Antwort:** Nein. Auch wenn alle Bedingungen erfüllt sind, kann Telearbeit nur vereinbart werden. Regen Sie sie an und kommt trotzdem
keine Vereinbarung zustande, muss das Land das schriftlich begründen. Regelmäßige Telearbeit wird jeweils für höchstens zwei Jahre
vereinbart und kann verlängert werden (§ 16a L-VBG). -/
theorem frage_sbg_telearbeit :
    telearbeitVereinbar ⟨2027, 1, 1⟩ musterTele = some .ja ∧ ablehnungZuBegruenden ⟨2027, 1, 1⟩ true false = some true ∧
    dauerZulaessig true ⟨2027, 1, 1⟩ ⟨2029, 1, 1⟩ = some false := by decide +kernel

open AustrianLawLean.SbgLVBG.Leistungsfeststellung in
/-- **Frage:** Ich bin beim Land Salzburg und möchte im November eine Leistungsfeststellung über das vergangene Jahr beantragen. Geht das
noch? (Rechtslage bis 30. Juni 2027)
**Antwort:** Nein. Stellen Sie den Antrag bis spätestens 31. Oktober; ist das ein Wochenende, ist offen, ob der nächste Werktag noch
reicht. Wer nur mehr vorrücken, aber nicht mehr befördert werden kann, hat diesen Antrag gar nicht (§ 21d Abs 1 L-VBG). Ab 1. Juli
2027 gilt eine neue Fassung, und zwar nur noch für das alte Gehaltssystem (§ 21c). -/
theorem frage_sbg_november : anstossZulaessig ⟨2026, 11, 15⟩ muster = some .nein := by decide +kernel

end AustrianLawLean.Fragen.SbgVertragsbediensteteDienst
