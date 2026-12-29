import AustrianLawLean.BgldGlBG.Entschaedigung
import AustrianLawLean.KtnLGlBG.Entschaedigung
import AustrianLawLean.VbgADG.Entschaedigung
import AustrianLawLean.TirGlBG.Entschaedigung

/-!
# Fragen: Antidiskriminierung in Landesgesetzen (Burgenland, Kärnten, Vorarlberg, Tirol)

Beispielfragen an die Module `BgldGlBG.Entschaedigung`, `KtnLGlBG.Entschaedigung`, `VbgADG.Entschaedigung` und
`TirGlBG.Entschaedigung`. Die Antworten gelten im Modell (Fassung am 28. Dezember 2026; Beträge in Cent, Monatsbezüge und
Monatsentgelte sind Eingaben). Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.AntidiskriminierungLaender

/-- **Frage (Burgenland):** Eine Bewerberin wurde bei einer Landesstelle wegen ihres Alters nicht eingestellt. Bei
diskriminierungsfreier Auswahl hätte sie die Stelle erhalten; der Monatsbezug beträgt 3 000 Euro. Kann sie mindestens
9 000 Euro verlangen?
    **Antwort:** Ja, mindestens 9 000 Euro (§ 22 Abs 2 Ziffer 1 Bgld. GADG: drei Monatsbezüge). Ob die Entschädigung für die
    persönliche Beeinträchtigung darin schon enthalten ist oder dazukommt, sagt der Wortlaut nicht. Ob der Monatsbezug der Stelle oder der Betrag der
    Gehaltsstufe 2 gemeint ist, sagt der Wortlaut nicht (Lesart). Die Klage muss binnen sechs Monaten nach Kenntnis der Ablehnung
    erhoben werden (§ 32 Abs 1); ob eine Hemmung nach § 32 Abs 11 greift, ist nicht geprüft. -/
theorem frage_bgld_bewerbung :
    AustrianLawLean.BgldGlBG.ersatzBewerbung .haetteStelleErhalten 300000 120000 = .mindestens 900000 ∧
    AustrianLawLean.BgldGlBG.fristFuer .bewerbung = some (.monate 6) := by
  decide

/-- **Frage (Burgenland):** Ein Bediensteter wurde belästigt und hat nur einen Vermögensschaden von 800 Euro, keine
persönliche Beeinträchtigung. Hat er Anspruch auf 1 500 Euro Entschädigung?
    **Antwort:** Nein. Der Mindestbetrag von 1 500 Euro gilt nur, soweit der Nachteil nicht in einer Vermögenseinbuße besteht
    (§ 30 Abs 3 Bgld. GADG). Hat er aber auch eine persönliche Beeinträchtigung, gilt der Mindestbetrag. -/
theorem frage_bgld_belaestigung :
    AustrianLawLean.BgldGlBG.mindestEntschaedigung .belaestigungDienst .nein = .nichtFaellig ∧
    AustrianLawLean.BgldGlBG.mindestEntschaedigung .belaestigungDienst .ja = .cent 150000 := by
  decide

/-- **Frage (Kärnten):** Eine Bewerberin wäre wegen der besseren Eignung einer anderen Person auch ohne Diskriminierung nicht
eingestellt worden, wurde aber im Aufnahmeverfahren diskriminiert. Der Monatsbezug der Gehaltsstufe 2 der Dienstklasse V
beträgt 2 500 Euro. Hat sie Anspruch auf mindestens 2 500 Euro?
    **Antwort:** Ja, mindestens ein Monatsbezug dieser Gehaltsstufe (§ 18 Abs 2 Ziffer 2 K-LGlBG 2022). Die Frist von sechs
    Monaten gilt (§ 32 Abs 2 Ziffer 1). Die Entschädigung für die persönliche Beeinträchtigung hat nach § 30 mindestens
    1 000 Euro, wenn eine persönliche Beeinträchtigung vorliegt; ob sie neben dem Betrag des § 18 Abs 2 steht, ist
    offen. Die Beträge sind Eingaben. -/
theorem frage_ktn_bewerbung :
    AustrianLawLean.KtnLGlBG.ersatzBewerbungMindestCent .bessereEignungAnderer 0 250000 = 250000 ∧
    AustrianLawLean.KtnLGlBG.fristFuer .bewerbung = .monate 6 ∧
    AustrianLawLean.KtnLGlBG.mindestSchadenersatz .ja = .cent 100000 := by
  decide

/-- **Frage (Kärnten):** Kann eine vertragliche Dienstnehmerin in Kärnten eine Belästigung noch ein Jahr nach deren Ende gerichtlich geltend
machen?
    **Antwort:** Ja, ein Jahr ab Beendigung der Belästigung (§ 32 Abs 2 Ziffer 3, zweite Ziffer 3, für Ansprüche nach § 27).
    Für Beamtinnen gelten eigene Wege (§ 34), die hier nicht modelliert sind.
    Die Hemmung durch ein Gutachten der Gleichbehandlungskommission (§ 35) ist nicht berücksichtigt. -/
theorem frage_ktn_belaestigung :
    AustrianLawLean.KtnLGlBG.fristFuer .belaestigung = .monate 12 := by
  decide

/-- **Frage (Vorarlberg):** Eine Gemeinde hat eine Bewerberin für eine Gemeindestelle wegen ihrer Herkunft abgelehnt. Bei
diskriminierungsfreier Auswahl hätte sie die Stelle erhalten; das Monatsentgelt beträgt 3 000 Euro. Die Gemeinde kann nicht
nachweisen, dass nur die Verweigerung der Berücksichtigung einen Schaden verursacht hat. Muss sie mindestens 6 000 Euro zahlen?
    **Antwort:** Ja, nach § 9 Abs 1 lit a Vbg. ADG mindestens zwei Monatsentgelte (§ 9 gilt nur im Landes- und Gemeindedienst).
    Gelingt der Nachweis nach lit b, obwohl sie die Stelle erhalten hätte, sagt der Wortlaut nicht, welcher Betrag gilt: im Modell
    offen, ebenso, solange der Nachweis offen ist. -/
theorem frage_vbg_bewerbung :
    AustrianLawLean.VbgADG.bewerbungsersatz .ja .nein 300000 = .mindestens 600000 ∧
    AustrianLawLean.VbgADG.bewerbungsersatz .ja .ja 300000 = .offen ∧
    AustrianLawLean.VbgADG.bewerbungsersatz .ja .offen 300000 = .offen := by
  decide

/-- **Frage (Vorarlberg):** Kann eine Gemeindebedienstete (Vertragsverhältnis), die wegen ihrer Herkunft gekündigt wurde, die
Unwirksamkeit der Kündigung noch zwei Monate nach Kenntnis gerichtlich geltend machen?
    **Antwort:** Nein. Die Frist beträgt einen Monat ab Kenntnis von der Kündigung (§ 9 Abs 4 Satz 2 Vbg. ADG). Die Hemmung des
    § 7 Abs 7 Satz 2 gilt für diesen Anspruch nach dem Wortlaut nicht; das Modell rechnet sie nicht. -/
theorem frage_vbg_kuendigung :
    AustrianLawLean.VbgADG.fristFuer .kuendigung = .monate 1 := by
  decide

/-- **Frage (Tirol):** Eine Bewerberin wurde wegen ihres Geschlechts bei einer Landesstelle in Tirol nicht eingestellt; bei
diskriminierungsfreier Auswahl hätte sie die Stelle erhalten. Der Betrag der Gehaltsstufe 2 der Dienstklasse V beträgt
3 000 Euro. Kann sie mindestens 9 000 Euro verlangen?
    **Antwort:** Ja, mindestens drei Beträge dieser Gehaltsstufe (§ 12 Abs 2 lit a Tir. GlBG). Nach dem letzten Satz des § 12
    Abs 2 ist dieser Betrag in beiden Fällen maßgeblich, nicht der Monatsbezug der Stelle. Ob die Entschädigung für die
    persönliche Beeinträchtigung darin schon enthalten ist oder dazukommt, sagt der Wortlaut nicht. Die Frist ist sechs Monate ab Kenntnis (§ 23 Abs 1). -/
theorem frage_tirol_bewerbung :
    AustrianLawLean.TirGlBG.ersatzBewerbung .haetteStelleErhalten 300000 = .mindestens 900000 ∧
    AustrianLawLean.TirGlBG.fristFuer .bewerbung = some (.monate 6) := by
  decide

/-- **Frage (Tirol):** Eine Person wurde außerhalb eines Dienstverhältnisses belästigt. Der Nachteil besteht nur in einem
Vermögensschaden. Hat sie Anspruch auf eine Entschädigung von 1 000 Euro?
    **Antwort:** Nein, im Modell: Der Mindestbetrag von 1 000 Euro gilt nach § 67 Abs 2 nur, wenn der Nachteil nicht nur in einer
    Vermögenseinbuße besteht. Hat die Person eine persönliche Beeinträchtigung, ist die Entschädigung mindestens 1 000 Euro.
    Die Frist ist drei Jahre ab Beendigung der Belästigung (§ 69 Abs 2). -/
theorem frage_tirol_belaestigung :
    AustrianLawLean.TirGlBG.mindestEntschaedigung .belaestigungAllgemein .nein = .nichtFaellig ∧
    AustrianLawLean.TirGlBG.mindestEntschaedigung .belaestigungAllgemein .ja = .cent 100000 ∧
    AustrianLawLean.TirGlBG.fristFuer .belaestigungAllgemein = some (.jahre 3) := by
  decide

end AustrianLawLean.Fragen.AntidiskriminierungLaender
