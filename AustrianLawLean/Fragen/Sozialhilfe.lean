import AustrianLawLean.SHGG.Bezug2027
import AustrianLawLean.SHGG.Saetze2027
import AustrianLawLean.SHGG.Pflichten2027
import AustrianLawLean.LWAG.Zuwendungen
import AustrianLawLean.SHGG.Hoechstsaetze
import AustrianLawLean.WMG.Mindeststandards
import AustrianLawLean.WMG.Anrechnung
import AustrianLawLean.WMG.Gesamtleistung
import AustrianLawLean.WWBG.Wohnbeihilfe

/-!
# Fragen: Sozialhilfe und Wohnbeihilfe

Beispielfragen an die Module von AP 37. Die Antworten gelten im Modell (siehe Dateikopf der Module).
Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Sozialhilfe

/-! ## Neue Regeln ab 2027: Was ändert sich? -/

open SHGG.Bezug2027 in
/-- **Frage:** Ich beziehe in Österreich Sozialhilfe. Seit 30. Dezember 2026 gibt es ein neues Bundesgesetz.
    Ändert sich ab 1. Jänner 2027 mein Geld?
    **Antwort:** Nein, vorerst nicht: Das Gesetz gibt nur den Ländern Grundsätze vor, und diese haben zwölf Monate für ihr eigenes Gesetz.
    Bis dahin gilt das bisherige Recht Ihres Landes. Danach bleiben laufende Bescheide höchstens noch zwölf Monate bestehen. Fragen Sie
    bei Ihrer Sozialbehörde, ob Ihr Land sein Gesetz schon erlassen hat. -/
theorem frage_shgg_aendert_sich_ab_2027 :
    massgeblich { ausfuehrungsgesetz := none, antrag := ⟨2026, 11, 1⟩, zuerkannt := true } ⟨2027, 1, 1⟩
      = .bisherigesLandesrecht ∧
    massgeblich { ausfuehrungsgesetz := some ⟨2027, 7, 1⟩, antrag := ⟨2026, 11, 1⟩, zuerkannt := true } ⟨2028, 7, 2⟩
      = .neuesAusfuehrungsgesetz := by
  decide +kernel

open SHGG.Bezug2027 in
/-- **Frage:** Ich komme aus Serbien, habe eine Niederlassungsbewilligung und lebe seit vier Jahren rechtmäßig in Österreich. Bekomme
    ich Sozialhilfe, sobald es fünf Jahre sind?
    **Antwort:** Das ist offen, die fünf Jahre allein genügen nicht. Nach fünf Jahren dauerhaftem, rechtmäßigem Aufenthalt gehören dauerhaft niedergelassene Fremde zum Kreis der
    Berechtigten, vorher nur, wenn EU- oder Völkerrecht es zwingend verlangt und das im Einzelfall festgestellt wurde. Das sagt der neue
    Grundsatz seit 30. Dezember 2026 wie schon der alte. Es braucht außerdem eine soziale Notlage und die übrigen Voraussetzungen des
    Landesgesetzes. Erkundigen Sie sich bei der Sozialbehörde Ihres Landes. -/
theorem frage_vier_jahre_niedergelassen :
    personenkreis { muster with status := .fremder true 48 false } = .nichtImKreis ∧
    personenkreis { muster with status := .fremder true 60 false } = .imPersonenkreis := by
  decide

open SHGG.Bezug2027 in
/-- **Frage:** Ich habe in Österreich Antrag auf internationalen Schutz gestellt, das Verfahren läuft noch. Kann ich Sozialhilfe
    beantragen?
    **Antwort:** Nein, wer den Antrag gestellt hat, ist nach dem Grundsatzgesetz auszuschließen (§ 4 Abs 3 Z 2). Das galt schon vorher
    so für Asylwerber. Für Sie gibt es die Grundversorgung. -/
theorem frage_asylwerber :
    personenkreis { muster with status := .antragstellerSchutz } = .ausgeschlossen := by
  decide

open SHGG.Saetze2027 WMG.Mindeststandards in
/-- **Frage:** Ich habe ein Kind in Wien und beziehe Mindestsicherung. Wie viel soll ein Kind künftig bringen?
    **Antwort:** Nach dem neuen Grundsatz höchstens 25 Prozent des Richtsatzes je Kind für die ersten vier, bei einem Kind genau
    25 Prozent. Wien zahlt heute 27 Prozent, und das bleibt so, bis Wien sein Gesetz geändert hat (Frist zwölf Monate ab
    30. Dezember 2026). Danach wird Wien nicht mehr als 25 Prozent vorsehen dürfen. Prüfen Sie Ihren nächsten Bescheid. -/
theorem frage_shgg_kinder_wien :
    hoechstKinder 1 = 2500 ∧ mindestKinder 1 = 2500 ∧ Konstellation.minderjaehrig.promille * 10 = 2700 ∧
    hoechstKinder 5 = 11200 := by
  decide

open SHGG.Saetze2027 in
/-- **Frage:** Ich bin Österreicherin, lebe in Österreich, bin 30 Jahre alt, arbeitsfähig und habe in meinem Leben erst 25 Wochen
    vollversichert gearbeitet. Bekomme ich künftig weniger Sozialhilfe?
    **Antwort:** Nach dem neuen Grundsatz ja: Ihr Land soll Ihnen nur die Grundleistung von 82,6 statt 100 Prozent des Richtsatzes
    geben. Mit 26 Wochen, oder wenn Sie gerade vollversichert arbeiten, gilt das nicht, ebenso wenn Sie vom Arbeitseinsatz ausgenommen
    sind. Eine Maßnahme des AMS von mindestens drei Monaten mit halber Arbeitszeit bringt den Rest dazu. Heute ändert sich noch nichts,
    bis Ihr Land sein Gesetz erlassen hat. -/
theorem frage_shgg_oesterreicherin_wenig_gearbeitet :
    bemessung .nein false (erwerbsIntegriert false 25 30) = .grundOhneIntegrationspflicht ∧
    bemessung .nein false (erwerbsIntegriert false 26 30) = .allgemein ∧
    bemessung .ja false (erwerbsIntegriert false 25 30) = .allgemein ∧
    grundOhne .allein + zuschlagErwerb .allein = 10000 := by
  decide

open SHGG.Pflichten2027 in
/-- **Frage:** Ich beziehe in Österreich Sozialhilfe und bekomme vom AMS eine Stelle angeboten. Muss ich sie annehmen?
    **Antwort:** Nach dem Grundsatz ja, wenn sie für Sie zumutbar ist und Sie nicht ausgenommen sind; etwa bei Regelpensionsalter,
    Pflege naher Angehöriger, Invalidität, einer Ausbildung oder einem Kind unter zwei Jahren ohne Betreuungsplatz. Bei schuldhafter
    Weigerung soll die Leistung um mindestens 25 Prozent gekürzt werden. Für Sie gilt derzeit das Gesetz Ihres Landes. Fragen Sie vor
    einer Ablehnung bei der Sozialbehörde oder einer Beratungsstelle nach. -/
theorem frage_shgg_stelle_annehmen :
    bereitschaftGeschuldet keineGruende = .ja ∧
    bereitschaftGeschuldet { keineGruende with kindUnterZwei := true, keineBetreuungsmoeglichkeit := .ja } = .nein ∧
    mindestkuerzung true true = some 25 := by
  decide

open LWAG.Zuwendungen in
/-- **Frage:** Wir leben in Österreich. Gibt es ab 2027 für mein Schulkind 300 Euro vom Bund?
    **Antwort:** Ja, möglich für Kinder von 6 bis 17 mit Familienbeihilfe, wenn Ihr Einkommen unter den Grenzen liegt oder Sie etwa
    Ausgleichszulage oder Schülerbeihilfe beziehen; einen Rechtsanspruch gibt es nicht. Leben Sie in einem Haushalt mit Sozialhilfe,
    gibt es stattdessen das Schulstartpaket von 300 Euro. Es sind Sachleistungen, beantragen kann ein Elternteil oder das Kind ab 14.
    Informieren Sie sich beim Sozialministeriumservice. -/
theorem frage_lwag_300_euro_schulkind :
    betrag3c = 30000 ∧ schulstartpaketCent = 30000 ∧
    pruefen3c muster = .voraussetzungenErfuellt ∧
    pruefen3c { muster with erfuellt3b := true } = .keineZuwendung := by
  decide

/-! ## Mindestsicherung in Wien -/

open WMG.Mindeststandards WMG.Anrechnung in
/-- **Frage:** Ich bin 30, lebe allein in Wien, habe weder Einkommen noch Vermögen und erfülle alle
    Voraussetzungen. Wie viel Wiener Mindestsicherung bekomme ich 2027 im Monat?
    **Antwort:** Ja, Sie haben Anspruch auf den Mindeststandard von 1 270,48 Euro im Monat; darin steckt ein
    Grundbetrag für das Wohnen von 317,62 Euro (WMG-VO 2027). -/
theorem frage_wien_alleinstehend :
    vo2027 .alleinstehend = 127048 ∧ grundbetrag2027 .alleinstehend = 31762 ∧
    anspruch vermoegensfreibetrag2027 {} (vo2027 .alleinstehend) 0 1 0 = .monatlich 127048 := by
  decide

open WMG.Mindeststandards WMG.Anrechnung in
/-- **Frage:** Ich bin 2027 alleinstehend in Wien und habe 8 000 Euro auf dem Sparbuch. Bekomme ich Wiener
    Mindestsicherung?
    **Antwort:** Nein, nicht sofort: Der Vermögensfreibetrag beträgt 7 622,88 Euro (das Sechsfache des
    Mindeststandards, WMG-VO 2027); die übersteigenden 377,12 Euro sind vorrangig einzusetzen (§ 12 WMG). -/
theorem frage_wien_ersparnisse :
    anspruch vermoegensfreibetrag2027 {} (vo2027 .alleinstehend) 0 1 800000 = .vermoegenUeberFreibetrag 37712 := by
  decide

open WMG.Mindeststandards WMG.Gesamtleistung in
/-- **Frage:** Ich lebe allein in Wien und bekomme 2027 Mindestsicherung. Mein angerechnetes Einkommen liegt 4,99 Euro unter
    dem Mindeststandard von 1 270,48 Euro, Mietbeihilfe steht mir keine zu. Bekomme ich die 4,99 Euro?
    **Antwort:** Nein, ein Anspruch besteht erst ab einem errechneten Mindestbetrag von fünf Euro im Monat (§ 4 Abs 2 WMG). Liegt
    Ihr Einkommen genau fünf Euro unter dem Mindeststandard, bekommen Sie die fünf Euro. An dieser Schwelle kostet ein Cent
    mehr Einkommen 4,99 Euro. -/
theorem frage_wien_unter_fuenf_euro :
    ergebnis (vo2027 .alleinstehend) 126549 0 .offen = .keineLeistung ∧
    ergebnis (vo2027 .alleinstehend) 126548 0 .offen = .leistung 500 0 := by
  decide

open WMG.Mindeststandards WMG.Gesamtleistung in
/-- **Frage:** Ich lebe allein in Wien, mein angerechnetes Einkommen ist 1 265,48 Euro im Monat, meine Restmiete 700 Euro. Ich
    bekomme 2027 5,00 Euro Mindestsicherung und 360,47 Euro Mietbeihilfe. Verliere ich die Mietbeihilfe, wenn mein Einkommen um
    fünf Euro auf 1 270,48 Euro steigt?
    **Antwort:** Ja, nach dem Wortlaut: Die Mietbeihilfe ist die Obergrenze von 678,09 Euro minus der Grundbetrag von 317,62
    Euro. Mit 1 270,48 Euro erreicht Ihr Einkommen den Mindeststandard 2027; es gibt keine Leistung nach § 8 Abs 1 WMG und damit
    nach § 9 Abs 2 WMG (`LWI40017912`: „Anspruchsberechtigt sind Bedarfsgemeinschaften, die eine Leistung nach § 8 Abs. 1
    erhalten.“) auch keine Mietbeihilfe. Das Landesverwaltungsgericht Wien hat am 3. April 2026 so für ein Einkommen über dem
    Mindeststandard entschieden (VGW-141/086/2746/2026); für ein Einkommen genau in Höhe des Mindeststandards, wie hier, ist das
    keine Entscheidung, und ein Höchstgericht hat es nicht entschieden; es folgt aus dem Wortlaut und wird von § 4 Abs 1 WWBG
    („erreicht oder übersteigt“) mit den Erläuterungen dazu gestützt: Wer ein Einkommen genau in Höhe des Mindeststandards
    hat, soll statt der Mietbeihilfe Wohnbeihilfe beziehen. Dafür kommt Wohnbeihilfe in Frage (§ 4 Abs 1 WWBG; ob
    sie zusteht, hängt vom Haushaltseinkommen nach § 7 WWBG ab, das anders definiert ist als das angerechnete Einkommen). Zusammen mit dem
    Einkommen sind das 1 270,48 statt 1 630,95 Euro. -/
theorem frage_wien_mietbeihilfe_weg :
    WMG.Mietbeihilfe.mietbeihilfeAm ⟨2027, 1, 1⟩ true 70000 1 .alleinstehend [.alleinstehend] = some 36047 ∧
    ergebnis (vo2027 .alleinstehend) 126548 36047 .offen = .leistung 500 36047 ∧
    ergebnis (vo2027 .alleinstehend) 127048 36047 .offen = .keineLeistung := by
  decide

open WMG.Mindeststandards WMG.Gesamtleistung in
/-- **Frage:** Ich lebe allein in Wien, mein angerechnetes Einkommen liegt 3,89 Euro unter dem Mindeststandard 2027, meine
    Mietbeihilfe würde 282,38 Euro betragen. Bekomme ich die 3,89 Euro und die Mietbeihilfe?
    **Antwort:** Das ist offen. § 4 Abs 2 WMG (`LWI40012397`) lässt den Anspruch ab einem errechneten Mindestbetrag von fünf Euro
    „einschließlich Mietbeihilfe“ entstehen; zählt die Summe, gibt es 286,27 Euro. Verlangt man, dass schon die Leistung nach § 8
    Abs 1 allein fünf Euro erreicht, damit eine Mietbeihilfe nach § 9 Abs 2 zusteht, gibt es nichts. Eine Entscheidung dazu ist
    nicht gefunden. -/
theorem frage_wien_mietbeihilfe_offen :
    WMG.Mietbeihilfe.mietbeihilfeAm ⟨2027, 1, 1⟩ true 60000 1 .alleinstehend [.alleinstehend] = some 28238 ∧
    ergebnis (vo2027 .alleinstehend) 126659 28238 .offen = .offen ∧
    (ergebnis (vo2027 .alleinstehend) 126659 28238 .ja).betrag = some 28627 ∧
    (ergebnis (vo2027 .alleinstehend) 126659 28238 .nein).betrag = some 0 := by
  decide

/-! ## Wohnbeihilfe in Wien -/

open WWBG.Wohnbeihilfe in
/-- **Frage:** Ich lebe allein in einer 50 Quadratmeter großen Wiener Mietwohnung (Hauptmietzins samt
    Betriebskosten und Steuer 650 Euro) und habe 2027 1 500 Euro netto im Monat. Bekomme ich Wohnbeihilfe?
    **Antwort:** Ja. Mit dem Richtwert von 6,67 Euro gerechnet sind es 194,41 Euro im Monat. Ob stattdessen der seit 1. April
    2026 verlautbarte Wert von 6,74 Euro gilt, ist offen, weil das Wiener Gesetz auf das Richtwertgesetz in der Fassung vom
    1. Jänner 2025 verweist. Mit 6,74 Euro wären es rund 199 bis 200 Euro (§§ 6, 7 und 17 Wiener Wohnbeihilfegesetz). -/
theorem frage_wohnbeihilfe_allein :
    (WMG.Mindeststandards.mindeststandardAm ⟨2027, 1, 1⟩ .alleinstehend).map (fun ms =>
      (wohnbeihilfe {} {} { aufwand := 65000, flaeche := 50 } ms 667 200 150000 false,
       wohnbeihilfe {} {} { aufwand := 65000, flaeche := 50 } ms 674 200 150000 false,
       wohnbeihilfe {} {} { aufwand := 65000, flaeche := 50 } ms 674 202 150000 false)) =
      some (.beihilfe 19441, .beihilfe 19861, .beihilfe 19981) := by
  decide +kernel

open WWBG.Wohnbeihilfe in
/-- **Frage:** Ich bekomme Wiener Mindestsicherung. Kann ich daneben Wohnbeihilfe beantragen?
    **Antwort:** Nein, für Zeiträume, in denen Leistungen nach dem Wiener Mindestsicherungsgesetz bezogen
    werden, besteht kein Anspruch auf Wohnbeihilfe (§ 3 Abs 5 WWBG); die Mietbeihilfe der Mindestsicherung
    deckt den Wohnbedarf ab. -/
theorem frage_wohnbeihilfe_neben_mindestsicherung :
    wohnbeihilfe { keinHeimKeinMindestsicherungsbezug := false } {} { aufwand := 65000, flaeche := 50 }
      127048 667 200 150000 false = .nichtAnspruchsberechtigt := by
  decide +kernel

/-! ## Höchstgrenze für Haushalte -/

open SHGG.Hoechstsaetze in
/-- **Frage:** Drei Erwachsene wohnen in Österreich in einer Haushaltsgemeinschaft und beziehen Sozialhilfe. Darf das Land
    ihnen zusammen mehr als 175 Prozent des Netto-Ausgleichszulagenrichtsatzes für Alleinstehende
    auszahlen?
    **Antwort:** Grundsätzlich nein, die Geldleistungen an die Volljährigen einer Haushaltsgemeinschaft sind mit 175 Prozent begrenzt
    (heute § 5 Abs 5 SH-GG); die Sätze von 70, 70 und 45 Prozent ergäben 185 Prozent und werden anteilig gekürzt. Ausgenommen von der
    Kürzung sind bis zu 20 Prozent je Person und Leistungen an Menschen mit Behinderung oder Befreite. Für Sie gilt derzeit das
    Gesetz Ihres Landes. -/
theorem frage_drei_erwachsene_deckel :
    promilleErwachsene 3 = 1850 ∧ gedeckelt 100000 (hoechstsatz 100000 3 false 0 0) = 175000 := by
  decide

end AustrianLawLean.Fragen.Sozialhilfe
