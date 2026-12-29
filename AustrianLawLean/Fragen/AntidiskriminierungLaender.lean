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

/-- **Frage (Burgenland):** Ich wurde bei einer Landesstelle im Burgenland wegen meines Alters nicht eingestellt, obwohl ich die
Stelle sonst bekommen hätte. Die Stelle bringt 3 000 Euro im Monat, die Gehaltsstufe 2 der Dienstklasse V 1 200 Euro. Wie
viel steht mir mindestens zu?
    **Antwort:** Mindestens 3 600 Euro, nicht 9 000 Euro. Im Burgenland zählt der Betrag der Gehaltsstufe 2 der Dienstklasse V,
    nicht der Monatsbezug der Stelle (§ 22 Abs 2 Bgld. GADG). Die Klage müssen Sie binnen sechs Monaten ab Ablauf des Tages
    einbringen, an dem Sie von der Ablehnung erfahren haben (§ 32 Abs 1). Ein Schlichtungsverfahren oder die Prüfung bei der
    Gleichbehandlungsbeauftragten oder -kommission hemmt diese Frist. -/
theorem frage_bgld_bewerbung :
    AustrianLawLean.BgldGlBG.ersatzBewerbung .haetteStelleErhalten 120000 = .mindestens 360000 ∧
    AustrianLawLean.BgldGlBG.fristFuer .bewerbung = some (.monate 6) ∧
    AustrianLawLean.BgldGlBG.beginnFuer .bewerbung = some .ablaufDesTagesDerKenntnis := by
  decide

/-- **Frage (Burgenland):** Ich wurde als Bedienstete im Burgenland belästigt und habe nur einen Geldschaden von 800 Euro, keine
persönliche Beeinträchtigung. Bekomme ich 1 500 Euro Entschädigung?
    **Antwort:** Nein. Die mindestens 1 500 Euro gibt es nur, soweit der Nachteil nicht in einem Vermögensschaden besteht
    (§ 30 Abs 3 Bgld. GADG). Sind Sie auch persönlich beeinträchtigt, stehen Ihnen mindestens 1 500 Euro zu. -/
theorem frage_bgld_belaestigung :
    AustrianLawLean.BgldGlBG.mindestEntschaedigung .belaestigungDienst .nein = .nichtFaellig ∧
    AustrianLawLean.BgldGlBG.mindestEntschaedigung .belaestigungDienst .ja = .cent 150000 := by
  decide

/-- **Frage (Kärnten):** Ich wurde in Kärnten im Aufnahmeverfahren diskriminiert, hätte die Stelle aber auch sonst nicht
bekommen, weil jemand anderes besser geeignet war. Die Gehaltsstufe 2 der Dienstklasse V beträgt 2 500 Euro. Bekomme ich
mindestens 2 500 Euro?
    **Antwort:** Ja, mindestens einen Monatsbezug dieser Gehaltsstufe (§ 18 Abs 2 K-LGlBG 2022). Die Klage müssen Sie binnen sechs
    Monaten ab Ablauf des Tages einbringen, an dem Sie von der Ablehnung erfahren haben. Ein Gutachtensantrag bei der
    Gleichbehandlungskommission hemmt diese Frist. Ob die mindestens 1 000 Euro für die persönliche Beeinträchtigung zusätzlich
    zustehen, sagt das Gesetz nicht. -/
theorem frage_ktn_bewerbung :
    AustrianLawLean.KtnLGlBG.ersatzBewerbungMindestCent .bessereEignungAnderer 250000 = 250000 ∧
    AustrianLawLean.KtnLGlBG.fristFuer .bewerbung = .monate 6 ∧
    AustrianLawLean.KtnLGlBG.mindestSchadenersatz .ja = .cent 100000 := by
  decide

/-- **Frage (Kärnten):** Meine Stelle bei einer Kärntner Gemeinde wurde gekündigt. Ab wann läuft die Frist, wenn ich Ersatz wegen
Diskriminierung verlange?
    **Antwort:** Ab dem Zugang der Kündigung, nicht erst ab dem Ende des Dienstverhältnisses. Bei einem befristeten
    Dienstverhältnis, das durch Zeitablauf endet, läuft sie ab diesem Ende. Für den Ersatz haben Sie sechs Monate, für die
    Anfechtung 14 Tage (§ 32 Abs 2 K-LGlBG 2022). -/
theorem frage_ktn_kuendigung_beginn :
    AustrianLawLean.KtnLGlBG.beginnFuer .kuendigungSonstige = .zugangOderZeitablauf ∧
    AustrianLawLean.KtnLGlBG.fristFuer .kuendigungSonstige = .monate 6 ∧
    AustrianLawLean.KtnLGlBG.fristFuer .anfechtungKuendigung = .tage 14 := by
  decide

/-- **Frage (Kärnten):** Ich bin Vertragsbedienstete in Kärnten und wurde belästigt. Kann ich ein Jahr nach dem Ende der
Belästigung noch klagen?
    **Antwort:** Ja, Sie haben ein Jahr ab dem Ende der Belästigung (§ 32 Abs 2 K-LGlBG 2022). Ein Gutachtensantrag bei der
    Gleichbehandlungskommission hemmt die Frist. Für Beamtinnen gelten andere Wege. -/
theorem frage_ktn_belaestigung :
    AustrianLawLean.KtnLGlBG.fristFuer .belaestigung = .monate 12 ∧
    AustrianLawLean.KtnLGlBG.beginnFuer .belaestigung = .beendigungDerBelaestigung := by
  decide

/-- **Frage (Vorarlberg):** Eine Vorarlberger Gemeinde hat meine Bewerbung wegen meiner Herkunft abgelehnt, obwohl ich die
Stelle sonst bekommen hätte. Das Monatsentgelt beträgt 3 000 Euro. Muss die Gemeinde mindestens 6 000 Euro zahlen?
    **Antwort:** Ja, mindestens zwei Monatsentgelte, wenn die Gemeinde nicht nachweist, dass nur die Ablehnung selbst einen
    Schaden verursacht hat (§ 9 Abs 1 Vbg. ADG). Die Regel gilt nur für Bewerbungen im Landes- und Gemeindedienst. Gelingt
    der Nachweis, obwohl Sie die Stelle bekommen hätten, sagt das Gesetz nicht, welcher Betrag gilt. -/
theorem frage_vbg_bewerbung :
    AustrianLawLean.VbgADG.bewerbungsersatz .ja .nein 300000 = .mindestens 600000 ∧
    AustrianLawLean.VbgADG.bewerbungsersatz .ja .ja 300000 = .offen ∧
    AustrianLawLean.VbgADG.bewerbungsersatz .ja .offen 300000 = .offen := by
  decide

/-- **Frage (Vorarlberg):** Ich bin Vertragsbedienstete einer Vorarlberger Gemeinde und wurde wegen meiner Herkunft gekündigt.
Kann ich die Kündigung zwei Monate später noch bei Gericht bekämpfen?
    **Antwort:** Nein. Sie haben nur einen Monat ab Kenntnis von der Kündigung (§ 9 Abs 4 Vbg. ADG). Die sechs Monate für den
    Schadenersatz gelten dafür nicht. -/
theorem frage_vbg_kuendigung :
    AustrianLawLean.VbgADG.fristFuer .kuendigung = .monate 1 ∧
    AustrianLawLean.VbgADG.beginnFuer .kuendigung = .kenntnis := by
  decide

/-- **Frage (Tirol):** Ich wurde bei einer Landesstelle in Tirol wegen meines Geschlechts nicht eingestellt, obwohl ich die
Stelle sonst bekommen hätte. Die Gehaltsstufe 2 der Dienstklasse V beträgt 3 000 Euro. Kann ich mindestens 9 000 Euro verlangen?
    **Antwort:** Ja, mindestens drei Beträge dieser Gehaltsstufe (§ 12 Abs 2 Tir. GlBG). Der Monatsbezug der Stelle spielt dafür
    keine Rolle. Sie müssen binnen sechs Monaten ab Ablauf des Tages klagen, an dem Sie von der Ablehnung erfahren haben
    (§ 23 Abs 1). Ein Schlichtungsverfahren oder die Prüfung bei der Gleichbehandlungskommission hemmt diese Frist. -/
theorem frage_tirol_bewerbung :
    AustrianLawLean.TirGlBG.ersatzBewerbung .haetteStelleErhalten 300000 = .mindestens 900000 ∧
    AustrianLawLean.TirGlBG.fristFuer .bewerbung = some (.monate 6) ∧
    AustrianLawLean.TirGlBG.beginnFuer .bewerbung = some .ablaufDesTagesDerKenntnis := by
  decide

/-- **Frage (Tirol):** Ich wurde in Tirol außerhalb eines Dienstverhältnisses belästigt und habe nur einen Geldschaden. Stehen
mir 1 000 Euro Entschädigung zu?
    **Antwort:** Nein. Die mindestens 1 000 Euro gibt es nur, soweit der Nachteil nicht in einem Vermögensschaden besteht
    (§ 67 Abs 2 Tir. GlBG). Den Vermögensschaden selbst können Sie trotzdem verlangen. Sie müssen binnen drei Jahren ab dem
    Ende der Belästigung klagen (§ 69 Abs 2). -/
theorem frage_tirol_belaestigung :
    AustrianLawLean.TirGlBG.mindestEntschaedigung .belaestigungAllgemein .nein = .nichtFaellig ∧
    AustrianLawLean.TirGlBG.mindestEntschaedigung .belaestigungAllgemein .ja = .cent 100000 ∧
    AustrianLawLean.TirGlBG.fristFuer .belaestigungAllgemein = some (.jahre 3) := by
  decide

end AustrianLawLean.Fragen.AntidiskriminierungLaender
