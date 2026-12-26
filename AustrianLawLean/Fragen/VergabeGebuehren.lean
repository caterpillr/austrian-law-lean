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

/-- **Frage:** Ich habe in Kärnten die Nachprüfung beantragt (Gebühr laut Verordnung zum Beispiel 3.000 Euro). Kostet der
zusätzliche Antrag auf einstweilige Verfügung noch einmal 3.000 Euro?
**Antwort:** Nein. Er kostet die Hälfte, im Beispiel 1.500 Euro (§ 11 Z 4). -/
theorem frage_ktn_einstweilige :
    KtnVergRSG.Gebuehren.gebuehr ⟨2026, 3, 2⟩ .einstweiligeVerfuegung false false 3000 = some 1500 := by decide +kernel

/-- **Frage:** Ich ziehe in Kärnten meinen weiteren Nachprüfungsantrag vor der mündlichen Verhandlung zurück (festgesetzte Gebühr
3.000 Euro). Bekomme ich Geld zurück, wenn ich 2.400 Euro bezahlt habe?
**Antwort:** Ja. Geschuldet sind nur 75 % der reduzierten 2.400 Euro, also 1.800 Euro; 600 Euro sind zurückzuerstatten. -/
theorem frage_ktn_zurueckziehen :
    KtnVergRSG.Gebuehren.gebuehr ⟨2026, 3, 2⟩ .nachpruefung true true 3000 = some 1800 ∧
    KtnVergRSG.Gebuehren.mehrbetrag 2400 1800 = 600 := by decide +kernel

/-- **Frage:** Ich ziehe in Salzburg meinen Antrag zurück, nachdem die mündliche Verhandlung kundgemacht, aber noch nicht
durchgeführt ist. Zahle ich dann nur die halbe Gebühr?
**Antwort:** Nein. Nach der Kundmachung der Verhandlung sind 80 % zu zahlen, die Hälfte nur bei Zurückziehung davor (§ 10 Z 6).
Bei 3.000 Euro also 2.400 statt 1.500 Euro. -/
theorem frage_sbg_zurueckziehen :
    SbgVergKG.Gebuehren.gebuehrCent ⟨2026, 3, 2⟩ .nachpruefung false .nachKundmachung 3000 = some 240000 := by decide +kernel

/-- **Frage:** In Salzburg hat der Auftraggeber während des Verfahrens nachgegeben, aber mein Nachprüfungsantrag war
offenkundig unzulässig. Bekomme ich die Gebühr trotzdem ersetzt?
**Antwort:** Nein, nicht ohne Weiteres. Das Gericht muss prüfen, ob die Gebühr zur zweckentsprechenden Rechtsverfolgung notwendig war
(VwGH Ro 2021/04/0036), obwohl der Wortlaut nur die Klaglosstellung verlangt. Steht fest, dass sie es nicht war, gibt es keinen
Ersatz. -/
theorem frage_sbg_klaglos_unzulaessig :
    SbgVergKG.Gebuehren.ersatz ⟨2026, 3, 2⟩ ⟨false, true, .ja, .nein⟩ = some .nein := by decide +kernel

/-- **Frage:** Dasselbe in Kärnten: Der Auftraggeber hat nachgegeben, ob mein Antrag notwendig war, ist strittig. Bekomme ich die
Gebühr ersetzt?
**Antwort:** Offen. Der Wortlaut ersetzt bei Klaglosstellung; eine höchstgerichtliche Entscheidung, ob die Salzburger
Rechtsprechung zur Notwendigkeit auch hier gilt, wurde nicht gefunden. -/
theorem frage_ktn_klaglos :
    KtnVergRSG.Gebuehren.ersatz ⟨2026, 3, 2⟩ ⟨false, true, .offen, .offen⟩ = some .offen := by decide +kernel

/-- **Frage:** Ich habe in Vorarlberg teilweise obsiegt (Gebühr 3.800 Euro). Bekomme ich die ganze Gebühr ersetzt?
**Antwort:** Nein. Der Auftraggeber ersetzt die Hälfte, 1.900 Euro, und nur, wenn das Gericht nicht festgestellt hat, dass Sie
auch bei rechtmäßigem Verhalten keine echte Chance auf den Zuschlag gehabt hätten (§ 24 Abs 4). -/
theorem frage_vbg_haelfte :
    VbgVergNG.Gebuehren.ersatz ⟨2026, 3, 2⟩ ⟨false, true, false, .offen, .offen⟩ = some .ja ∧
    VbgVergNG.Gebuehren.haelfte 3800 = 190000 ∧
    VbgVergNG.Gebuehren.ersatz ⟨2026, 3, 2⟩ ⟨false, true, true, .offen, .offen⟩ = some .nein := by decide +kernel

/-- **Frage:** Darf die Gebühr für einen Antrag in Vorarlberg 4.000 Euro betragen?
**Antwort:** Offen, wenn sie nach dem Verbraucherpreisindex angepasst ist: Das Gesetz nennt höchstens 3.800 Euro und erlaubt
daneben die Indexanpassung, ohne das Verhältnis zu regeln. Ohne Anpassung: nein. -/
theorem frage_vbg_hoechstbetrag :
    VbgVergNG.Gebuehren.gebuehrZulaessig 4000 true = .offen ∧ VbgVergNG.Gebuehren.gebuehrZulaessig 4000 false = .nein := by
  decide +kernel

/-- **Frage:** Im Burgenland gebe ich auf, bevor das Gericht entschieden hat (Gebühr 3.000 Euro). Ist die ganze Gebühr verloren?
**Antwort:** Nein. Das Gericht erstattet die Hälfte, 1.500 Euro (§ 23 Abs 1). -/
theorem frage_bgld_zurueckziehen :
    BgldVergRSG.Gebuehren.rueckerstattung ⟨2026, 3, 2⟩ true 3000 = some 150000 := by decide +kernel

/-- **Frage:** Im Burgenland wurde ich klaglos gestellt, über die einstweilige Verfügung wurde nicht entschieden, sie wäre nur
wegen der Interessenabwägung abgewiesen worden. Bekomme ich die Gebühr dafür ersetzt?
**Antwort:** Nein. Anders als in Kärnten und Salzburg nennt das Gesetz diesen Fall nicht. Wurde über den Eilantrag nicht
entschieden, wird im Burgenland nur ersetzt, wenn ihm stattzugeben gewesen wäre. Kärnten ersetzt hier, wenn auch feststeht, dass
der Antrag ursächlich und notwendig war. -/
theorem frage_bgld_einstweilige :
    BgldVergRSG.Gebuehren.ersatzEV ⟨2026, 3, 2⟩ ⟨.nicht, true, .nichtEntschieden, .ja, .ja, .nein, .ja⟩ = some .nein ∧
    KtnVergRSG.Gebuehren.ersatzEV ⟨2026, 3, 2⟩ ⟨.nicht, true, .nichtEntschieden, .ja, .ja, .nein, .ja⟩ = some .ja := by
  decide +kernel

/-- **Frage:** Ich habe in der Steiermark obsiegt. Bekomme ich die Pauschalgebühr ersetzt?
**Antwort:** Ja, vom Auftraggeber, auch wenn Sie nur teilweise obsiegt haben (§ 31 Abs 1). -/
theorem frage_stmk_obsiegt :
    StmkVergRSG.Gebuehren.ersatz ⟨2026, 3, 2⟩ ⟨true, false, .offen, .offen⟩ = some .ja := by decide +kernel

/-- **Frage:** Kann eine mutwillig beantragte Nachprüfung eines 3-Millionen-Konzessionsauftrags in Kärnten mehr als 20.000 Euro
Strafe kosten?
**Antwort:** Nein. Kärnten begrenzt die Mutwillensstrafe auf 20.000 Euro, auch bei Konzessionen; in Salzburg wären es bis zu
30.000 Euro (ein Prozent, höchstens 40.000 Euro). -/
theorem frage_mutwillen_konzession :
    KtnVergRSG.Gebuehren.mutwillenHoechst ⟨2026, 3, 2⟩ .nachpruefung 300000000 = some 2000000 ∧
    SbgVergKG.Gebuehren.mutwillenHoechst ⟨2026, 3, 2⟩ .nachpruefung true 300000000 = some 3000000 := by decide +kernel

end AustrianLawLean.Fragen.VergabeGebuehren
