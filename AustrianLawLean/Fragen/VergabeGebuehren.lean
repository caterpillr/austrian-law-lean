import AustrianLawLean.KtnVergRSG.Gebuehren
import AustrianLawLean.SbgVergKG.Gebuehren
import AustrianLawLean.BgldVergRSG.Gebuehren
import AustrianLawLean.StmkVergRSG.Gebuehren
import AustrianLawLean.VbgVergNG.Gebuehren

/-!
# Fragen: Was kostet die Nachprüfung einer Vergabe, und wer ersetzt die Gebühr? (Kärnten, Salzburg, Burgenland, Steiermark, Vorarlberg)

Beispielfragen an die Module `KtnVergRSG.Gebuehren`, `SbgVergKG.Gebuehren`, `BgldVergRSG.Gebuehren`, `StmkVergRSG.Gebuehren`,
`VbgVergNG.Gebuehren` und den gemeinsamen Rahmen `LandesVergabe.Gebuehren`. Die Antworten gelten im Modell, für 2026 eingeleitete
Vergabeverfahren von Land, Gemeinden und deren Einrichtungen. Die Höhe der Gebühren setzt jeweils die Landesregierung durch
Verordnung fest und ist nicht modelliert: Zahlen in den Fragen sind Beispiele. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.VergabeGebuehren

open AustrianLawLean.Grundlagen
open AustrianLawLean.LandesVergabe.Gebuehren

/-- **Frage:** Sie haben in Kärnten die Nachprüfung einer Vergabe beantragt, die Gebühr dafür ist zum Beispiel 3.000 Euro.
Kostet der zusätzliche Antrag auf einstweilige Verfügung noch einmal so viel?
**Antwort:** Nein. In Kärnten kostet er die Hälfte, im Beispiel 1.500 Euro. -/
theorem frage_ktn_einstweilige :
    KtnVergRSG.Gebuehren.gebuehr ⟨2026, 3, 2⟩ .einstweiligeVerfuegung false false 3000 = some 1500 := by decide +kernel

/-- **Frage:** Sie ziehen in Kärnten Ihren weiteren Nachprüfungsantrag vor der mündlichen Verhandlung zurück. Die festgesetzte
Gebühr ist 3.000 Euro, bezahlt haben Sie 2.400 Euro. Bekommen Sie Geld zurück?
**Antwort:** Ja. In Kärnten schulden Sie dann drei Viertel der ermäßigten 2.400 Euro, also 1.800 Euro. Sie bekommen 600 Euro
zurück. -/
theorem frage_ktn_zurueckziehen :
    KtnVergRSG.Gebuehren.gebuehr ⟨2026, 3, 2⟩ .nachpruefung true true 3000 = some 1800 ∧
    KtnVergRSG.Gebuehren.mehrbetrag 2400 1800 = 600 := by decide +kernel

/-- **Frage:** Sie ziehen in Salzburg Ihren Antrag zurück, nachdem die mündliche Verhandlung kundgemacht, aber noch nicht
durchgeführt ist. Zahlen Sie dann nur die halbe Gebühr?
**Antwort:** Nein. In Salzburg zahlen Sie dann 80 %, bei 3.000 Euro also 2.400 Euro. Die Hälfte gilt nur, wenn Sie vor der
Kundmachung zurückziehen. -/
theorem frage_sbg_zurueckziehen :
    SbgVergKG.Gebuehren.gebuehrCent ⟨2026, 3, 2⟩ .nachpruefung false .nachKundmachung 3000 = some 240000 := by decide +kernel

/-- **Frage:** In Salzburg hat der Auftraggeber wegen Ihres Antrags nachgegeben, obwohl Ihr Nachprüfungsantrag offenkundig
unzulässig war. Bekommen Sie die Gebühr ersetzt?
**Antwort:** Offen. In Salzburg muss das Gericht prüfen, ob die Gebühr nötig war, um Ihr Recht zu verfolgen. Dabei zählt
auch, dass der Antrag unzulässig war. Steht fest, dass die Gebühr nicht nötig war, gibt es keinen Ersatz. -/
theorem frage_sbg_klaglos_unzulaessig :
    SbgVergKG.Gebuehren.ersatz ⟨2026, 3, 2⟩ ⟨false, true, .ja, .offen⟩ = some .offen ∧
    SbgVergKG.Gebuehren.ersatz ⟨2026, 3, 2⟩ ⟨false, true, .ja, .nein⟩ = some .nein := by decide +kernel

/-- **Frage:** Sie haben in Kärnten eine Vergabe angefochten, und der Auftraggeber hat nachgegeben. Ob Ihr Antrag nötig war, ist
strittig. Bekommen Sie die Gebühr ersetzt?
**Antwort:** Offen. Nach dem Wortlaut genügt in Kärnten, dass der Auftraggeber nachgegeben hat. Für Salzburg verlangt der
Verwaltungsgerichtshof bei gleichem Wortlaut zusätzlich, dass Ihr Antrag nötig war. -/
theorem frage_ktn_klaglos :
    KtnVergRSG.Gebuehren.ersatz ⟨2026, 3, 2⟩ ⟨false, true, .offen, .offen⟩ = some .offen := by decide +kernel

/-- **Frage:** Sie haben in Vorarlberg eine Vergabe angefochten und teilweise obsiegt. Die Gebühr war 3.800 Euro. Bekommen Sie
sie ganz ersetzt?
**Antwort:** Nein. In Vorarlberg ersetzt der Auftraggeber nur die Hälfte, 1.900 Euro. Nichts gibt es, wenn das Gericht
feststellt, dass Sie auch bei rechtmäßigem Vorgehen keine echte Chance auf den Zuschlag gehabt hätten. -/
theorem frage_vbg_vergabe_haelfte :
    VbgVergNG.Gebuehren.ersatz ⟨2026, 3, 2⟩ ⟨false, true, false, .offen, .offen⟩ = some .ja ∧
    VbgVergNG.Gebuehren.haelfte 3800 = 190000 ∧
    VbgVergNG.Gebuehren.ersatz ⟨2026, 3, 2⟩ ⟨false, true, true, .offen, .offen⟩ = some .nein := by decide +kernel

/-- **Frage:** Darf die Gebühr für Ihren Nachprüfungsantrag in Vorarlberg 4.000 Euro betragen?
**Antwort:** Offen, wenn sie an den Verbraucherpreisindex angepasst wurde. In Vorarlberg darf die Gebühr höchstens 3.800 Euro
betragen, erlaubt ist aber auch eine solche Anpassung. Ohne Anpassung: nein. -/
theorem frage_vbg_hoechstbetrag :
    VbgVergNG.Gebuehren.haeltHoechstbetrag ⟨2026, 3, 2⟩ 4000 true = some .offen ∧
    VbgVergNG.Gebuehren.haeltHoechstbetrag ⟨2026, 3, 2⟩ 4000 false = some .nein := by decide +kernel

/-- **Frage:** Sie ziehen im Burgenland Ihren Antrag zurück, bevor das Gericht entschieden hat. Die Gebühr war 3.000 Euro. Ist die
ganze Gebühr verloren?
**Antwort:** Nein. Im Burgenland erstattet das Gericht die Hälfte, 1.500 Euro. -/
theorem frage_bgld_zurueckziehen :
    BgldVergRSG.Gebuehren.rueckerstattung ⟨2026, 3, 2⟩ true 3000 = some 150000 := by decide +kernel

/-- **Frage:** Im Burgenland hat der Auftraggeber nachgegeben, über Ihren Antrag auf einstweilige Verfügung wurde nicht
entschieden. Er wäre nur wegen der Interessenabwägung abgewiesen worden. Bekommen Sie die Gebühr dafür ersetzt?
**Antwort:** Nein. Im Burgenland wird ohne Entscheidung nur ersetzt, wenn dem Antrag stattzugeben gewesen wäre. In Kärnten
wäre auch dieser Fall ersetzt, wenn Ihr Antrag nötig war und das Nachgeben bewirkt hat. -/
theorem frage_bgld_einstweilige :
    BgldVergRSG.Gebuehren.ersatzEV ⟨2026, 3, 2⟩ ⟨.nicht, true, .nichtEntschieden, .ja, .ja, .nein, .ja⟩ = some .nein ∧
    KtnVergRSG.Gebuehren.ersatzEV ⟨2026, 3, 2⟩ ⟨.nicht, true, .nichtEntschieden, .ja, .ja, .nein, .ja⟩ = some .ja := by
  decide +kernel

/-- **Frage:** Sie haben in der Steiermark eine Vergabe angefochten und teilweise obsiegt. Bekommen Sie die Gebühr für Ihren
Nachprüfungsantrag ersetzt?
**Antwort:** Ja. In der Steiermark ersetzt sie der Auftraggeber, auch bei nur teilweisem Obsiegen. -/
theorem frage_stmk_obsiegt :
    StmkVergRSG.Gebuehren.ersatz ⟨2026, 3, 2⟩ ⟨true, false, .offen, .offen⟩ = some .ja := by decide +kernel

/-- **Frage:** Sie haben in Kärnten mutwillig die Nachprüfung eines Konzessionsauftrags über 3 Millionen Euro beantragt. Kann die
Strafe mehr als 20.000 Euro betragen?
**Antwort:** Nein. In Kärnten sind es höchstens 20.000 Euro, auch bei Konzessionen. In Salzburg wären es bis zu 30.000 Euro. -/
theorem frage_mutwillen_konzession :
    KtnVergRSG.Gebuehren.mutwillenHoechst ⟨2026, 3, 2⟩ .nachpruefung 300000000 = some 2000000 ∧
    SbgVergKG.Gebuehren.mutwillenHoechst ⟨2026, 3, 2⟩ .nachpruefung true 300000000 = some 3000000 := by decide +kernel

end AustrianLawLean.Fragen.VergabeGebuehren
