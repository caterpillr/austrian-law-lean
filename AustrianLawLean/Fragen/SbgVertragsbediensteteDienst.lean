import AustrianLawLean.SbgLVBG.Aufnahme
import AustrianLawLean.SbgLVBG.Dienstpflichten
import AustrianLawLean.SbgLVBG.Leistungsfeststellung
import AustrianLawLean.SbgLVBG.Zulagen

/-!
# Fragen: Salzburger Landes-Vertragsbedienstete (Aufnahme, Dienstpflichten, Leistungsfeststellung, Zulagen)

Nicht erfasst sind die nach § 1 Abs 3 L-VBG ausgenommenen Gruppen (etwa Landestheater, Mozarteum-Orchester, Landesapotheke,
Lehrlinge, Vertragslehrpersonen). Beispielfragen an `SbgLVBG.Aufnahme`, `SbgLVBG.Dienstpflichten`, `SbgLVBG.Leistungsfeststellung` und `SbgLVBG.Zulagen`. Die Antworten
gelten im Modell und für privatrechtlich Bedienstete des Landes Salzburg (nicht für Beamtinnen, Beamte und Gemeindebedienstete). Keine
Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.SbgVertragsbediensteteDienst

open AustrianLawLean.Grundlagen (Datum)

open AustrianLawLean.SbgLVBG.Aufnahme in
/-- **Frage:** Ich bin 17 und will beim Land Salzburg anfangen, in einer Stelle, für die das Mindestalter 18 gilt. Werde ich ganz normal
aufgenommen?
**Antwort:** Nein, im Regelfall verlangt das Land Salzburg 18 Jahre. Davon kann nur in begründeten Ausnahmefällen abgesehen werden, wenn
keine geeignete Bewerbung ab 18 vorliegt; einen Anspruch darauf haben Sie nicht (§ 8 Abs 1 Z 4 und Abs 3 L-VBG). -/
theorem frage_sbg_siebzehn : aufnahme ⟨2027, 1, 1⟩ muster = some .nurBeiAusnahme := by decide +kernel

open AustrianLawLean.SbgLVBG.Dienstpflichten in
/-- **Frage:** Ich arbeite beim Land Salzburg und bin vier Arbeitstage krank. Brauche ich dafür eine ärztliche Bestätigung?
**Antwort:** Ja. Wenn Sie dem Dienst länger als drei Arbeitstage fernbleiben, müssen Sie in Salzburg eine ärztliche Bescheinigung
vorlegen; bei kürzerer Abwesenheit nur, wenn es verlangt wird (§ 21 Abs 2 L-VBG). -/
theorem frage_sbg_bestaetigung : bescheinigungNoetig ⟨2027, 1, 1⟩ 4 false = some true ∧
    bescheinigungNoetig ⟨2027, 1, 1⟩ 3 false = some false := by decide +kernel

open AustrianLawLean.SbgLVBG.Dienstpflichten in
/-- **Frage:** Ich arbeite beim Land Salzburg, meine Arbeit eignet sich für Homeoffice, ich erfülle alle Bedingungen. Habe ich damit
einen Anspruch auf Telearbeit?
**Antwort:** Nein. Auch wenn alle Bedingungen erfüllt sind, gibt es in Salzburg keinen Anspruch; Telearbeit kann nur vereinbart
werden.
Regelmäßige Telearbeit wird jeweils für höchstens zwei Jahre vereinbart und kann verlängert werden (§ 16a L-VBG). -/
theorem frage_sbg_telearbeit :
    telearbeitVereinbar ⟨2027, 1, 1⟩ musterTele = some .ja ∧ dauerZulaessig true ⟨2027, 1, 1⟩ ⟨2029, 1, 1⟩ = some false := by decide +kernel

open AustrianLawLean.SbgLVBG.Leistungsfeststellung in
/-- **Frage:** Ich bin beim Land Salzburg und möchte im November eine Leistungsfeststellung über das vergangene Jahr beantragen. Geht das
noch?
**Antwort:** Nein. Der Antrag muss in Salzburg bis spätestens 31. Oktober gestellt werden; nur unmittelbar nach einem 31. Oktober am
Wochenende ist offen, ob der nächste Werktag noch reicht (§ 21d Abs 1 L-VBG). -/
theorem frage_sbg_november : anstossZulaessig ⟨2026, 11, 15⟩ muster = some .nein := by decide +kernel

open AustrianLawLean.SbgLVBG.Leistungsfeststellung in
/-- **Frage:** Ich kann beim Land Salzburg nicht mehr befördert werden, rücke nur noch vor. Kann ich selbst eine Leistungsfeststellung
beantragen?
**Antwort:** Nein, dann steht Ihnen dieser Antrag in Salzburg nicht offen (§ 21d Abs 1 L-VBG). -/
theorem frage_sbg_ohne_befoerderung :
    anstossZulaessig ⟨2027, 3, 1⟩ { muster with nurVorrueckung := true } = some .nein := by decide +kernel

open AustrianLawLean.SbgLVBG.Zulagen in
/-- **Frage:** Ich arbeite seit 2010 als Erzieherin oder Erzieher im Entlohnungsschema I beim Land Salzburg und habe nicht in das neue
Gehaltssystem gewechselt. Steht mir die Verwaltungsdienstzulage zu?
**Antwort:** Nein. In Salzburg bekommen sie Bedienstete mit Beginn vor 2016 ohne Wechsel in das neue System, und zwar im
Entlohnungsschema I ohne Erzieher und im Schema II; bei voller Beschäftigung sind es seit 1. Juli 2026 monatlich 295,20 Euro
(§§ 41c und 56 Abs 3 L-VBG). -/
theorem frage_sbg_verwaltungsdienstzulage :
    verwaltungsdienstzulage ⟨⟨2010, 1, 1⟩, false⟩ ⟨2027, 1, 1⟩ (.eins true) true = some 0 ∧
    verwaltungsdienstzulage ⟨⟨2010, 1, 1⟩, false⟩ ⟨2027, 1, 1⟩ (.eins false) true = some 29520 ∧
    verwaltungsdienstzulage ⟨⟨2020, 1, 1⟩, false⟩ ⟨2027, 1, 1⟩ (.eins false) true = none := by decide +kernel

open AustrianLawLean.SbgLVBG.Zulagen in
/-- **Frage:** Ich bin 1962 geboren und seit Jahren beim Land Salzburg. Bekomme ich die Pensionskassenzusage für Vertragsbedienstete?
**Antwort:** Nein. Die Zusage ist in Salzburg nur für ab dem 1. Jänner 1963 Geborene vorgesehen (§ 70b Abs 1 L-VBG). -/
theorem frage_sbg_pensionskasse : pensionskassenzusage ⟨2027, 1, 1⟩ ⟨1962, 12, 31⟩ 120 false = some false := by decide +kernel

open AustrianLawLean.SbgLVBG.Aufnahme in
/-- **Frage:** Das Land Salzburg zieht mich ohne meine Zustimmung von einer hoheitlichen Aufgabe ab, und ich werde dadurch schlechter
gestellt. Ein wichtiges dienstliches Interesse gibt es nicht. Darf es das?
**Antwort:** Nein. Ohne Ihre Zustimmung verlangt Salzburg dafür ein wichtiges dienstliches Interesse, außer die neue Verwendung ist nur
vorübergehend bis drei Monate oder Sie verlieren bloß eine vorläufige höhere Aufgabe (§ 14a Abs 2 und 4 L-VBG). -/
theorem frage_sbg_abberufung :
    abberufungNachAbs2 ⟨2027, 1, 1⟩ { musterAbberufung with wichtigesInteresse := .nein } = some .nein := by decide +kernel

end AustrianLawLean.Fragen.SbgVertragsbediensteteDienst
