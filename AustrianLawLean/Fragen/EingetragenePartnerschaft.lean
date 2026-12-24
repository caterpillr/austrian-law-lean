import AustrianLawLean.EPG.Begruendung
import AustrianLawLean.EPG.Aufloesung
import AustrianLawLean.EPG.Unterhalt
import AustrianLawLean.EPG.Aufteilung
import AustrianLawLean.EPG.GerichtlicheAnordnungen
import AustrianLawLean.EPG.Kredithaftung
import AustrianLawLean.MRG.Anwendungsbereich

/-!
# Fragen: Eingetragene Partnerschaft

Beispielfragen an die Module zum Eingetragene-Partnerschaft-Gesetz. Die Antworten gelten im Modell (siehe
Dateikopf der Module). Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.EingetragenePartnerschaft

/-! ## Begründung -/

open EPG.Begruendung in
/-- **Frage:** Meine Cousine und ich wollen im Jahr 2027 eine eingetragene Partnerschaft begründen. Wir sind
    Kinder von Geschwistern, also im vierten Grad der Seitenlinie verwandt. Ist das ein Hindernis?
    **Antwort:** Ja, im Modell: Seit 1. August 2025 darf eine eingetragene Partnerschaft nicht zwischen Verwandten
    bis zum vierten Grad der Seitenlinie begründet werden (§ 5 Abs 1 Z 2 EPG). Nach der Fassung bis 31. Juli 2025
    war das noch erlaubt; sie bleibt nur für Partnerschaften anwendbar, die vor dem 1. August 2025 begründet wurden
    (§ 45 Abs 5 Z 2 EPG). -/
theorem frage_cousine :
    hindernis (fassungNachBegruendung ⟨2027, 5, 14⟩) false (.seitenlinie 4) .keine = .verwandtschaft ∧
    hindernis .bisJuli2025 false (.seitenlinie 4) .keine = .keines := by
  decide

/-! ## Auflösung -/

open EPG.Aufloesung in
/-- **Frage:** Mein Partner und ich leben seit drei Jahren getrennt, er will die eingetragene Partnerschaft nicht
    auflösen. Kann ich die Auflösung durchsetzen, ohne ihm ein Verschulden nachzuweisen?
    **Antwort:** Ja, im Modell: Ist die häusliche Gemeinschaft seit drei Jahren aufgehoben, ist dem Begehren
    „jedenfalls“ stattzugeben (§ 15 Abs 3 EPG). Bei der Ehe gilt das erst nach sechs Jahren; dazwischen gibt es dort
    die Abweisung bei erwarteter Wiederherstellung (§ 55 EheG). Die Härteklausel des § 15 Abs 4 EPG betrifft nur
    die Fälle des Abs 2, und die Materialien sagen, dass § 55 Abs 3 EheG nicht übernommen werden soll. Vor Ablauf von drei Jahren gibt Abs 3 kein
    Klagerecht (andere Gründe bleiben unberührt). -/
theorem frage_drei_jahre :
    abs3 36 = .stattgeben ∧ abs3 35 = .zuFrueh ∧
    EheG.Scheidung.zerruettung 40 true false false false = .abweisen ∧ abs3 40 = .stattgeben := by
  decide

/-! ## Unterhalt nach der Auflösung -/

open EPG.Unterhalt in
/-- **Frage:** Unsere eingetragene Partnerschaft wird aufgelöst, das Urteil enthält keinen Schuldausspruch. Ich war
    es, die die Auflösung verlangt hat. Bin ich deshalb dem Grunde nach unterhaltspflichtig?
    **Antwort:** Ja, im Modell: Enthält das Urteil keinen Schuldausspruch, hat der Partner, der die Auflösung
    verlangt hat, dem anderen Unterhalt zu gewähren, aber nur wenn und soweit es der Billigkeit entspricht
    (§ 21 Abs 1 EPG); ob und wie viel, entscheidet das Gericht nach den Verhältnissen beider Teile. -/
theorem frage_ohne_schuldausspruch :
    zahler .keinSchuldausspruch = .antragstellerDerAufloesung ∧
    anspruchsarten .keinSchuldausspruch false = [.billigkeitsunterhalt] := by
  decide

/-! ## Aufteilung -/

open EPG.Aufteilung in
/-- **Frage:** Meine Partnerin hat die Wohnung, in der wir wohnen, von ihrer Tante geerbt. Bei der Auflösung wird
    sie nur aufgeteilt, wenn eine von zwei Ausnahmen vorliegt. Zählt dazu, dass ein gemeinsames Kind die Wohnung
    dringend braucht?
    **Antwort:** Nein, im Modell: § 25 Abs 2 EPG nennt nur die Vereinbarung und das Angewiesensein des anderen
    Teils; die dritte Ausnahme des § 82 Abs 2 EheG (berücksichtigungswürdiger Bedarf eines gemeinsamen Kindes) steht im
    EPG nicht. Ob § 43 Abs 1 Z 27 EPG die Lücke schließt, ist offen und nicht modelliert (die Erläuterungen nennen § 82 EheG als „relevant“, eine Entscheidung gibt es nicht). Ist der andere Teil auf
    die Wohnung angewiesen, wird sie dagegen aufgeteilt. -/
theorem frage_kind_wohnung :
    let w : EheG.Aufteilung.Sache :=
      { art := .ehewohnung, eingebrachtOderGeerbtOderGeschenkt := true, kindBedarf := true }
    aufteilbar w = false ∧ EheG.Aufteilung.aufteilbar w = true ∧
    aufteilbar { w with anderer_angewiesen := true } = true := by
  decide

open EPG.Aufteilung in
/-- **Frage:** Unsere eingetragene Partnerschaft ist seit dem 15. März 2027 rechtskräftig aufgelöst. Mein Antrag auf
    Aufteilung unseres Gebrauchsvermögens und der Ersparnisse langt am 20. April 2028 bei Gericht ein. Ist mein Anspruch dann
    erloschen?
    **Antwort:** Ja, im Modell, wenn die Frist nicht gehemmt oder unterbrochen war: Der Anspruch erlischt, wenn er nicht binnen einem Jahr nach Eintritt der Rechtskraft
    durch Vertrag oder Vergleich anerkannt oder gerichtlich geltend gemacht wird (§ 38 EPG); das Jahr endet im
    Modell am 15. März 2028. An diesem Tag wäre der Antrag noch rechtzeitig gewesen. Er muss bis dahin bei Gericht
    eingelangt sein, die Aufgabe bei der Post reicht nicht. Endet das Jahr an einem Samstag, Sonntag oder Feiertag, genügt
    noch der nächste Werktag; an einem Karfreitag ist das offen. Haben Vergleichsverhandlungen die Frist gehemmt oder
    war sie unterbrochen, kann der Anspruch noch bestehen; im Modell ist das dann offen. Zum EPG ist dazu keine Entscheidung
    gefunden, die Regeln stammen aus dem EheG mit dem gleichen Wortlaut: die zur Post aus OGH 4 Ob 285/04x (dort nicht
    tragend), die zum freien Tag aus § 903 ABGB, für den Sonntag entschieden in OGH 2 Ob 636/90, die zur Hemmung aus OGH
    RS0034613. -/
theorem frage_aufteilung_frist :
    anspruchBleibt Grundlagen.Fristende.argKalender ⟨2027, 3, 15⟩ ⟨2028, 4, 20⟩ true false = .nein ∧
    anspruchBleibt Grundlagen.Fristende.argKalender ⟨2027, 3, 15⟩ ⟨2028, 4, 20⟩ true true = .offen ∧
    anspruchBleibt Grundlagen.Fristende.argKalender ⟨2027, 3, 15⟩ ⟨2028, 3, 15⟩ true false = .ja ∧
    anspruchBleibt Grundlagen.Fristende.argKalender ⟨2025, 12, 8⟩ ⟨2026, 12, 9⟩ true false = .ja ∧
    anspruchBleibt Grundlagen.Fristende.argKalender ⟨2025, 4, 3⟩ ⟨2026, 4, 7⟩ true false = .offen := by
  decide +kernel

/-! ## Wohnung und Kredit -/

open EPG.GerichtlicheAnordnungen MRG.Anwendungsbereich in
/-- **Frage:** Wir trennen uns als eingetragene Partner. Wer bekommt die Wohnung?
    **Antwort:** Das können Sie zuerst selbst vereinbaren. Einigen Sie sich nicht, entscheidet auf Antrag das Gericht, wenn die Wohnung
    in die Aufteilung fällt; den Antrag stellen Sie binnen eines Jahres nach Rechtskraft der Auflösung. Gehört die Wohnung oder das
    Haus einem von Ihnen oder beiden, kann das Gericht zum Beispiel eine Miete für den anderen anordnen; das Eigentum überträgt es nur,
    wenn es anders nicht gerecht geht. Bei gemeinsamem Wohnungseigentum kann es nur den Anteil übertragen, keine Miete anordnen.
    Bei einer Mietwohnung sieht das EPG anders als bei Eheleuten nicht vor, dass das Gericht den anderen ohne Rücksicht auf den
    Mietvertrag einsetzt; ob ein Gericht § 87 Abs 2 EheG entsprechend anwendet, ist nicht entschieden. Wo das Mietrechtsgesetz voll
    gilt, kann der ausziehende Hauptmieter die Miete an den Partner abtreten, wenn dieser seit zwei Jahren mit dort wohnt, die
    Wohnung mit ihm bezogen hat oder seit Begründung der Partnerschaft dort wohnt; beide müssen das dem Vermieter anzeigen (§ 12 MRG).
    Bei vielen neueren Wohnungen und in Häusern mit höchstens zwei Wohnungen gibt es das nicht. Stand 24. Dezember 2026, keine
    Dienstwohnung. -/
theorem frage_epg_wohnung :
    zulaessigWohnung ⟨2027, 1, 1⟩ true false false false .schuldrechtlich .ja = some .ja ∧
    zulaessigWohnung ⟨2027, 1, 1⟩ true false false false .eigentumUebertragen .ja = some .nein ∧
    zulaessigWohnung ⟨2027, 1, 1⟩ true true false false .schuldrechtlich .nein = some .nein ∧
    zulaessigWohnung ⟨2027, 1, 1⟩ true true false false .eigentumUebertragen .nein = some .ja ∧
    zulaessigWohnung ⟨2027, 1, 1⟩ false false false false .eintritt .nein = none ∧
    gilt (bereich {}) .abtretung12 = some true ∧
    gilt (bereich { baubewilligungGebaeude := ⟨2008, 3, 1⟩ }) .abtretung12 = some false ∧
    gilt (bereich { selbstaendigeObjekte := 2 }) .abtretung12 = some false := by
  decide

open EPG.Kredithaftung in
/-- **Frage:** Wir haben gemeinsam einen Kredit und lösen die Partnerschaft auf. Hafte ich danach weiter?
    **Antwort:** Gegenüber der Bank zunächst ja, auch wenn Sie untereinander regeln, dass der andere zahlt. Stellen Sie beim Gericht
    innerhalb eines Jahres nach Rechtskraft der Auflösung den Antrag, Sie nur als Ausfallsbürgen zu belassen: Dann kann die Bank von Ihnen
    nur verlangen, was sie beim anderen trotz Exekution und Verwertung der Sicherheiten nicht bekommt, außer etwa bei dessen
    Insolvenz. Voraussetzung ist, dass das Gericht oder Sie beide im Zusammenhang mit der Auflösung (nicht schon im Voraus) geregelt haben,
    wer intern zahlt. Praktischer Weg: Antrag zugleich
    mit dem Aufteilungsantrag stellen und die Frist notieren. Annahmen: Stand 24. Dezember 2026, Auflösung am 15. März 2027
    rechtskräftig, Frist nicht gehemmt. -/
theorem frage_epg_kredit :
    ausspruch true true .vereinbarung = true ∧ ausspruch true false .vereinbarung = false ∧
    antragRechtzeitig Grundlagen.Fristende.argKalender ⟨2027, 3, 15⟩ ⟨2028, 3, 15⟩ false false = some .ja ∧
    antragRechtzeitig Grundlagen.Fristende.argKalender ⟨2027, 3, 15⟩ ⟨2028, 3, 16⟩ false false = some .nein ∧
    buergeBelangbar 10000 3000 .erledigt .erledigt .erledigt false = 7000 ∧
    buergeBelangbar 10000 3000 .offenGeblieben .erledigt .erledigt false = 0 := by
  decide +kernel

end AustrianLawLean.Fragen.EingetragenePartnerschaft
