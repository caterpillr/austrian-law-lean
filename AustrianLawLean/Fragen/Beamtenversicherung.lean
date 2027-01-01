import AustrianLawLean.BKUVG.Beitraege
import AustrianLawLean.BKUVG.FreiwilligeVersicherung
import AustrianLawLean.BKUVG.Pflichtversicherung
import AustrianLawLean.BKUVG.Leistungen
import AustrianLawLean.BKUVG.Angehoerige
import AustrianLawLean.BKUVG.Kostenerstattung
import AustrianLawLean.BKUVG.Auszahlung
import AustrianLawLean.BKUVG.Ruhen
import AustrianLawLean.BKUVG.Versehrtenrente
import AustrianLawLean.BKUVG.Schadenersatz
import AustrianLawLean.BKUVG.VertragspartnerVerfahren
import AustrianLawLean.NVG.Beitrag
import AustrianLawLean.NVG.Pension

/-!
# Fragen: Sozialversicherung der Beamten und der Notare

Beispielfragen an die Module von AP 156 (Beamten-Kranken- und Unfallversicherungsgesetz, B-KUVG; Notarversorgungsgesetz, NVG 2020). Die Antworten gelten im Modell (siehe Dateikopf der Module); der Stand ist der 9. Dezember 2026 (die Abschnitte zu §§ 31 bis 61 und §§ 125 bis 129 B-KUVG und zu Versicherung und Weiterversicherung: 1. Jänner 2027).
Die Eurobeträge des NVG sind die Werte des Gesetzestextes von 2020; die jährlichen Anpassungsfaktoren stehen nicht im RIS und fehlen deshalb. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Beamtenversicherung

/-! ## B-KUVG: Beitrag, Frist, Versehrtenrente -/

open BKUVG.Beitraege in
/-- **Frage:** Ich bin Bundesbeamter, meine Beitragsgrundlage beträgt im Jahr 2026 4 000 Euro im Monat. Zahle ich für die Krankenversicherung nach dem B-KUVG 164,00 Euro im Monat selbst?
    **Antwort:** Ja, der allgemeine Beitrag beträgt 7,635 % der Beitragsgrundlage (§ 20 Abs 1 B-KUVG), das sind 305,40 Euro; davon tragen nach § 22 B-KUVG 4,1 % ich, das sind 164,00 Euro, und 3,535 % mein Dienstgeber, das sind 141,40 Euro. Die Beitragsgrundlage liegt unter der
    Höchstbeitragsgrundlage von 6 930 Euro (2026), sie wird also nicht gekappt. Für Versicherte nach § 1 Abs 1 Z 25 bis 28, 31 bis 33 und 37 gilt nach § 20 Abs 1a ein anderer Satz (7,65 %); die Rechnung gilt für den allgemeinen Beitrag. -/
theorem frage_beitrag_4000 :
    beitrag .allgemein (beitragsgrundlage ASVG.Beitragsgrundlage.hbgTag2026 beitragszeitraumTage 400000) = 30540 ∧
    anteile .allgemein false 400000 = { versicherter := 16400, dienstgeber := 14140 } := by
  decide

open BKUVG.Leistungen in
/-- **Frage:** Ich habe am 10. Jänner 2024 eine Wahlarztrechnung bezahlt. Kann ich die Kostenerstattung noch am 13. Juli 2027 beantragen?
    **Antwort:** Nein, der Anspruch auf Kostenerstattung ist bei sonstigem Verlust binnen 42 Monaten nach Inanspruchnahme der Leistung geltend zu machen (§ 43 Abs 2 B-KUVG); die Frist endet rechnerisch am Samstag, dem 10. Juli 2027;
    ob sie sich auf den Montag verschiebt, ist offen, am Dienstag ist der Anspruch jedenfalls verfallen. Ein Anspruch auf eine Sachleistung ist dagegen binnen zwei Jahren geltend zu machen (Abs 1). Wurde die Versicherungspflicht erst nachträglich festgestellt, verfällt der Anspruch frühestens zwei Jahre nach Rechtskraft dieser Feststellung. -/
theorem frage_kostenerstattung_42_monate :
    rechtzeitig .kostenerstattung ⟨2024, 1, 10⟩ none ⟨2027, 7, 12⟩ = .offen ∧ rechtzeitig .kostenerstattung ⟨2024, 1, 10⟩ none ⟨2027, 7, 13⟩ = .nein := by
  decide +kernel

open BKUVG.Versehrtenrente in
/-- **Frage:** Ich bin nach einem Dienstunfall auch nach drei Monaten noch um 40 v. H. in der Erwerbsfähigkeit gemindert, meine Bemessungsgrundlage beträgt 3 000 Euro. Bekomme ich auch eine Zusatzrente und einen Kinderzuschuss für meine zwei Kinder?
    **Antwort:** Nein, ich bekomme nur die Teilrente: 40 v. H. der Vollrente von 2 000 Euro (zwei Drittel der Bemessungsgrundlage), das sind 800 Euro (§ 103 Abs 2 B-KUVG). Zusatzrente (§ 104) und Kinderzuschuss (§ 105) gebühren nur Schwerversehrten, also ab einer Rente von 50 v. H.
    Bei 60 v. H. wären es 1 200 Euro Teilrente, 240 Euro Zusatzrente (20 %) und für die zwei Kinder 152,62 Euro (Lesart: je Kind höchstens 76,31 Euro; der Wortlaut lässt auch eine Obergrenze für alle Kinder zusammen zu); bei einer Minderung unter 20 v. H. (bei Berufskrankheiten nach § 92 Abs 3 unter 50 v. H.) gibt es gar keine Rente. -/
theorem frage_zusatzrente :
    berechne 300000 40 2 = { versehrtenrente := 80000, zusatzrente := 0, kinderzuschuesse := 0 } ∧
    berechne 300000 60 2 = { versehrtenrente := 120000, zusatzrente := 24000, kinderzuschuesse := 15262 } ∧
    entscheidung 300000 15 0 true false = .keineRente .minderungZuGering := by
  decide

/-! ## NVG: Beitrag und Alterspension der Notare -/

open NVG.Beitrag in
/-- **Frage:** Der Beitragssatz der Notarversorgung beträgt 14 %, meine Beitragsgrundlage im Monat 1 000 Euro. Zahle ich 140 Euro im Monat?
    **Antwort:** Nein, nach § 10 Abs 2 NVG ist mindestens der Mindestbeitrag zu entrichten; bei einem Beitragssatz über 10 % erhöht er sich je vollem Prozentpunkt darüber um 29,73 Euro: 297,43 Euro plus 4 mal 29,73 Euro sind 416,35 Euro (Beträge des Gesetzestextes von 2020 ohne
    die jährliche Anpassung mit dem Faktor nach § 23 NVG, die im RIS nicht steht). Bei einer Beitragsgrundlage von 5 000 Euro wären es 700 Euro, weil dann der Prozentsatz über dem Mindestbeitrag liegt. Der Beitragssatz selbst (14 %) ist hier angenommen, den setzt die Hauptversammlung fest. -/
theorem frage_notar_mindestbeitrag :
    beitrag 1400 100000 [] = 41635 ∧ beitrag 1400 500000 [] = 70000 := by
  decide

open NVG.Pension in
/-- **Frage:** Ich bin Notar, habe 280 anrechenbare Versorgungsmonate und eine durchschnittliche Beitragsgrundlage von 5 000 Euro, bin 67 Jahre alt, mein Amt ist erloschen, der Stichtag ist der 1. Oktober 2027. Erhalte ich meine vorzeitige Alterspension weiterhin
    mindestens in der Höhe von 2 955,17 Euro, dem Mindestbetrag der Berufsunfähigkeitspension?
    **Antwort:** Nein, nach der Fassung des § 57 NVG ab 1. Jänner 2027 (BGBl. I Nr. 50/2026) gebührt bei 240 bis 299 Versorgungsmonaten nur 80 % des Mindestbetrags, das sind 2 364,13 Euro (Zahlen des Gesetzestextes von 2020, ohne Anpassungsfaktoren). Nach der Fassung bis
    31. Dezember 2026 wäre es der volle Mindestbetrag von 2 955,17 Euro gewesen. Für meinen Stichtag am 1. Oktober 2027 gilt die neue Fassung; offen bleibt nur, ob sie auch für Stichtage vor 2027 gilt (§ 115 NVG nennt nur das Inkrafttreten), die alte Fassung steht deshalb zum Vergleich. Ab 360 Versorgungsmonaten ändert sich nichts. Mit 67 Jahren wird die Pension außerdem um 14,40 %
    gekürzt (36 Monate vor dem Regelpensionsalter von 70 Jahren, § 58 NVG): Die bemessene Pension von 2 699,54 Euro sinkt auf 2 310,81 Euro und liegt damit unter beiden Untergrenzen, deshalb gilt die Untergrenze. -/
theorem frage_alterspension_2027 :
    alterspensionBetrag .bis2026 .vorzeitigeAlter (betraege []) 280 0 500000 804 = 295517 ∧
    alterspensionBetrag .ab2027 .vorzeitigeAlter (betraege []) 280 0 500000 804 = 236413 ∧
    alterspension .ab2027 .vorzeitigeAlter (betraege []) 280 0 500000 804 ⟨2027, 10, 1⟩ = .betrag 236413 := by
  decide +kernel

/-! ## B-KUVG: wer versichert ist und wie lange -/

open BKUVG.Pflichtversicherung AustrianLawLean.Grundlagen.Wertung.Wertung in
/-- **Frage:** Ich bin Vertragsbedienstete oder Vertragsbediensteter des Bundes in Österreich. Bin ich bei der BVAEB versichert?
    **Antwort:** Das hängt vom Beginn ab: Ja, wenn das Dienstverhältnis nach dem 31. Dezember 1998 begründet wurde. Wurde es früher begründet, erfasst dieses Gesetz Sie nicht über diesen Tatbestand. -/
theorem frage_vertragsbedienstete_bund :
    erfasst { beispielPerson with nr := .z 17, begruendetJahr := 1999 } = ja ∧
    erfasst { beispielPerson with nr := .z 17, begruendetJahr := 1998 } = nein := by decide

open BKUVG.FreiwilligeVersicherung AustrianLawLean.Grundlagen.Wertung.Wertung in
/-- **Frage:** Meine Pflichtversicherung als Beamtin oder Beamter in Österreich ist zu Ende. Wie lange kann ich mich weiterversichern?
    **Antwort:** Sechs Monate ab der Zustellung der Verständigung der BVAEB. Fällt das Ausscheiden in eine Anstaltspflege, eine Pflege auf Kosten eines Trägers oder einen Präsenzdienst, beginnt die Frist erst mit deren Ende. Nötig sind außerdem Wohnsitz im Inland, keine andere Pflichtversicherung in der Krankenversicherung und vorher 26 Wochen in zwölf Monaten oder sechs Wochen durchgehend. -/
theorem frage_weiterversicherung_frist :
    antragsfristEnde ⟨2027, 1, 15⟩ none = ⟨2027, 7, 15⟩ ∧ antragsfristEnde ⟨2027, 1, 15⟩ (some ⟨2027, 3, 1⟩) = ⟨2027, 9, 1⟩ ∧
    weiterversicherbar ⟨true, true, false, 26, 0⟩ = true ∧ weiterversicherbar ⟨true, true, false, 25, 5⟩ = false := by decide +kernel

open BKUVG.FreiwilligeVersicherung AustrianLawLean.Grundlagen.Wertung.Wertung in
/-- **Frage:** Ich versichere mich 2027 nach dem Dienstaustritt in Österreich weiter. Von welchem Betrag wird der Beitrag bemessen?
    **Antwort:** Ohne Antrag von der Höchstbeitragsgrundlage, das sind 7 410 Euro im Monat. Auf Antrag kann sie herabgesetzt werden, wenn Ihre wirtschaftlichen Verhältnisse das rechtfertigen, aber nicht unter 1 134 Euro (30 mal 37,80 Euro). -/
theorem frage_weiterversicherung_grundlage :
    weiterGrundlage 2027 none ja = some 741000 ∧ weiterGrundlage 2027 (some 50000) ja = some 113400 ∧
    weiterGrundlage 2027 (some 300000) nein = some 741000 := by decide

/-! ## B-KUVG: Angehörige, Wahlarzt und Rückforderung -/

open BKUVG.Angehoerige in
/-- **Frage:** Mein Kind studiert in Österreich, ich bin Bundesbeamtin. Bleibt es bis zum 27. Geburtstag bei der BVAEB mitversichert?
    **Antwort:** Ja, wenn die Ausbildung seine Arbeitskraft überwiegend beansprucht und es nicht selbst krankenversichert ist. Mit 27 endet das. An bestimmten Hochschulen braucht es zusätzlich Familienbeihilfe oder ein ernsthaftes, zielstrebiges Studium. Wer im Ausland arbeitet, gilt nicht als Angehöriger. -/
theorem frage_bkuvg_kind_studium_mitversichert :
    anspruch { verhaeltnis := .kind, alter := 26, ausbildungAnerkannt := true, ausbildungImAusland := false, abs9Ausschluss := .nein, auslandsErwerbAbs10 := .nein } = .angehoeriger ∧
    anspruch { verhaeltnis := .kind, alter := 27, ausbildungAnerkannt := true, ausbildungImAusland := false, abs9Ausschluss := .nein, auslandsErwerbAbs10 := .nein } = .keinAngehoeriger .altersgrenze := by
  decide

open BKUVG.Angehoerige in
/-- **Frage:** Mein Sohn studiert im Ausland und lebt dort. Ist er in Österreich bei der BVAEB noch mitversichert?
    **Antwort:** Ja, im Rahmen der Altersgrenzen bleibt er Angehöriger, wenn die Ausbildung seine Arbeitskraft überwiegend beansprucht und er nicht selbst krankenversichert ist. Das gilt längstens bis 27. Ohne Ausbildung hilft der Auslandsaufenthalt nicht. -/
theorem frage_bkuvg_kind_studium_ausland :
    anspruch { verhaeltnis := .kind, alter := 22, aufenthaltInland := false, ausbildungAnerkannt := true, ausbildungImAusland := true, abs9Ausschluss := .nein, auslandsErwerbAbs10 := .nein } = .angehoeriger ∧
    anspruch { verhaeltnis := .kind, alter := 22, aufenthaltInland := false, ausbildungImAusland := false, abs9Ausschluss := .nein, auslandsErwerbAbs10 := .nein } = .keinAngehoeriger .aufenthaltAusland := by
  decide

open BKUVG.Kostenerstattung in
/-- **Frage:** Ich gehe in Österreich zum Wahlarzt. Wie viel ersetzt mir die BVAEB?
    **Antwort:** So viel, wie sie einem Vertragsarzt gezahlt hätte, ohne Behandlungsbeitrag. Waren Sie im selben Versicherungsfall schon bei einem Vertragspartner, gibt es nichts. Bei Kosten unter dem Vertragstarif ist die Höhe offen. Der Arzt muss als Wahlarzt tätig sein dürfen. -/
theorem frage_bkuvg_wahlarzt :
    kostenersatz true false true 12000 10000 2000 = .betrag 8000 ∧ kostenersatz true true true 12000 10000 2000 = .ausgeschlossen ∧
    kostenersatz true false true 9000 10000 0 = .offen := by
  decide

open BKUVG.Auszahlung AustrianLawLean.Grundlagen.Wertung.Wertung in
/-- **Frage:** Die österreichische BVAEB hat mir vor Jahren zu viel bezahlt. Kann sie das noch zurückfordern?
    **Antwort:** Das hängt davon ab, wann sie es erfahren hat und warum gezahlt wurde. Drei Jahre ab Kenntnis verjährt das Recht, im Streit nur auf Ihre Einwendung. Zurückgefordert wird nur bei falschen Angaben, verschwiegenen Tatsachen, verletzter Meldepflicht, wenn Sie den Fehler erkennen mussten, oder bei nachträglich festgestellter Weiterzahlung Ihrer Bezüge. -/
theorem frage_bkuvg_rueckforderung :
    rueckforderung .geld { bewusstUnwahr := nein, bewusstVerschwiegen := nein, meldevorschriftVerletzt := ja, musstErkennen := nein } nein nein ⟨2027, 3, 1⟩ ⟨2030, 3, 5⟩ = nein ∧
    rueckforderung .geld { bewusstUnwahr := nein, bewusstVerschwiegen := nein, meldevorschriftVerletzt := nein, musstErkennen := nein } nein nein ⟨2027, 3, 1⟩ ⟨2027, 4, 1⟩ = nein := by
  decide +kernel

open BKUVG.Ruhen AustrianLawLean.Grundlagen.Wertung.Wertung in
/-- **Frage:** Ich bekomme eine Versehrtenrente von der österreichischen BVAEB und ziehe ins Ausland. Wird sie eingestellt?
    **Antwort:** Nein, Versehrtenrenten und Hinterbliebenenrenten ruhen beim Auslandsaufenthalt nicht. Andere Geldleistungen ruhen, außer ein Abkommen oder die Zustimmung der BVAEB sieht anderes vor. Bei einer vorläufigen Versehrtenrente ist das offen. -/
theorem frage_bkuvg_versehrtenrente_ausland :
    auslandRuht .versehrtenrente true false nein nein nein nein = nein ∧ auslandRuht .geld true false nein nein nein nein = ja ∧
    auslandRuht .vorlaeufigeRente true false nein nein nein nein = offen := by
  decide

open BKUVG.Schadenersatz ASVG.Legalzession332 in
/-- **Frage:** Ein fremder Autofahrer hat mich in Österreich verletzt, und die BVAEB zahlt meine Behandlung. Bleibt mir das Schmerzengeld?
    **Antwort:** Ja, Schmerzengeld geht nicht auf die BVAEB über. Ihr Anspruch auf Ersatz der Behandlungskosten geht dagegen an die BVAEB, soweit sie leistet. Gegen den Dienstgeber gelten für Vertragsbedienstete und andere Dienstnehmer eigene Regeln. -/
theorem frage_bkuvg_schmerzengeld :
    uebergang125 true false .schmerzengeld 500000 200000 0 = some 0 ∧ uebergang125 true false .heilungskosten 500000 200000 0 = some 200000 := by
  decide

open BKUVG.Schadenersatz ASVG.Legalzession332 in
/-- **Frage:** Meine Kollegin aus derselben Dienststätte hat mich in Österreich leicht fahrlässig verletzt. Muss sie der BVAEB die Kosten ersetzen?
    **Antwort:** Nein, ohne Verkehrsmittel gibt es keinen Regress. Bei Vorsatz oder grober Fahrlässigkeit schon. Bei einem Verkehrsunfall haftet sie höchstens bis zur Haftpflichtsumme. -/
theorem frage_bkuvg_kollegin :
    regress125 true .leicht false 100000000 = .ausgeschlossen ∧ regress125 true .grob false 100000000 = .keineBeschraenkungNachAbs5 ∧
    regress125 true .leicht true 100000000 = .bisVersicherungssumme 100000000 := by
  decide

open BKUVG.VertragspartnerVerfahren Grundlagen.Wertung Grundlagen.Wertung.Wertung in
/-- **Frage:** Die BVAEB entscheidet in Österreich über meine Versehrtenrente. Muss ich einen Bescheid verlangen?
    **Antwort:** Nein, über die Versehrtenrente ist jedenfalls ein Bescheid zu erlassen. Bei einer abgelehnten Unfallheilbehandlung sollten Sie ihn verlangen: Ob er auch dort von selbst kommen muss, lässt § 129 B-KUVG offen. -/
theorem frage_bkuvg_bescheid_versehrtenrente :
    bescheid129 .versehrtenrente ⟨false, false, false⟩ = ja ∧ bescheid129 .unfallheilbehandlung ⟨false, true, false⟩ = nein ∧
    bescheid129 .unfallheilbehandlung ⟨false, true, true⟩ = ja := by
  decide

open BKUVG.VertragspartnerVerfahren Grundlagen.Wertung Grundlagen.Wertung.Wertung in
/-- **Frage:** Ich habe in Österreich am 4. Jänner 2027 einen Bescheid der BVAEB bekommen. Bis wann kann ich klagen?
    **Antwort:** Bis 1. Februar 2027, die Klagefrist beim Arbeits- und Sozialgericht beträgt vier Wochen. Steht in der Belehrung eine längere Frist, gilt diese. -/
theorem frage_bkuvg_klagefrist :
    klage129 ⟨⟨2027, 1, 4⟩, by decide⟩ ⟨2027, 2, 1⟩ none = ja ∧ klage129 ⟨⟨2027, 1, 4⟩, by decide⟩ ⟨2027, 2, 2⟩ none = nein := by
  decide +kernel

end AustrianLawLean.Fragen.Beamtenversicherung
