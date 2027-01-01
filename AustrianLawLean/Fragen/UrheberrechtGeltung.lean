import AustrianLawLean.UrhG.Geltungsbereich
import AustrianLawLean.UrhG.GeltungLeistungsschutz
import AustrianLawLean.UrhG.Uebergang
import AustrianLawLean.UrhG.FreieWerke
import AustrianLawLean.UrhG.SchalltraegerHersteller
import AustrianLawLean.UrhG.Datenbankwerke

/-!
# Fragen: Wer ist geschützt, und gilt das neue Recht für alte Verträge?

Beispielfragen zum Anwendungsbereich (§§ 94 bis 100 UrhG) und zum Übergangsrecht (§ 116 UrhG, Übergangsartikel). Die Antworten gelten unter den genannten Annahmen.
Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.UrheberrechtGeltung

open AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.MarkSchG.Ansprueche (Anspruchsfolge)

/-! ## Ausländerinnen und Ausländer -/

open UrhG.Geltungsbereich UrhG.GeltungLeistungsschutz in
/-- **Frage:** Ich bin Deutsche. Ist mein Foto in Österreich geschützt?
    **Antwort:** Ja, Angehörige anderer EU- und EWR-Staaten werden wie Österreicher behandelt (§§ 94, 98 UrhG, RS0121119), auch wenn das Foto nie in Österreich erschienen ist. Für Personen aus anderen Staaten zählt bei einem einfachen Lichtbild, ob es in Österreich erschienen ist oder ein Staatsvertrag oder die Gegenseitigkeit den Schutz gibt; ein schöpferisches Foto (Lichtbildwerk) ist ein Werk und kann daneben über die Berner Übereinkunft geschützt sein. -/
theorem urhg_foto_als_deutsche :
    lichtbildGeschuetzt (.mensch .ewr) nein nein nein = ja ∧ lichtbildGeschuetzt (.mensch .drittstaat) nein nein nein = nein ∧ lichtbildGeschuetzt (.mensch .drittstaat) ja nein nein = ja ∧
    lichtbildGeschuetzt (.mensch .drittstaat) nein ja nein = ja ∧ lichtbildGeschuetzt (.mensch .drittstaat) nein nein ja = ja := by decide

open UrhG.Geltungsbereich in
/-- **Frage:** Sind die Fotos einer Fotografin aus den USA oder China in Österreich geschützt?
    **Antwort:** Ist das Foto ein Lichtbildwerk (eigene geistige Schöpfung): in der Regel ja. Beide Staaten gehören der Berner Übereinkunft an; Voraussetzung ist, dass es beim Inkrafttreten im Ursprungsland noch nicht gemeinfrei und in Österreich nicht durch Fristablauf frei war. Ein einfaches Lichtbild (bloßer Schnappschuss) ist nach dem Wortlaut nur mit Erscheinen in Österreich, Staatsvertrag oder Gegenseitigkeit geschützt (§§ 94 bis 96, 98 UrhG); ob ein Staatsvertrag auch einfache Lichtbilder erfasst, ist nicht geprüft. -/
theorem urhg_foto_aus_usa_oder_china :
    werkGeschuetzt .harmonisiert ⟨[.drittstaat], nein, nein, berneSchutz ⟨ja, nein, nein, nein, ja, nein, nein⟩, nein⟩ = ja ∧
    AustrianLawLean.UrhG.GeltungLeistungsschutz.lichtbildGeschuetzt (.mensch .drittstaat) nein nein nein = nein := by decide

open UrhG.Geltungsbereich in
/-- **Frage:** Ist ein Roman einer US-Autorin in Österreich geschützt?
    **Antwort:** Ja, wenn die Berner Übereinkunft greift: Die USA gehören ihr an, das Werk war beim Inkrafttreten im Ursprungsland noch nicht gemeinfrei und in Österreich nicht durch Fristablauf frei. Eine Registrierung ist nicht nötig. Beruht der Schutz nur auf dem Abkommen, endet er spätestens mit der Schutzdauer im Ursprungsland. Ist der Roman zuerst in Österreich erschienen oder binnen 30 Tagen nach der ersten Veröffentlichung auch hier, ist er schon deshalb geschützt (§ 9 Abs 2, § 95 UrhG). -/
theorem urhg_roman_aus_den_usa :
    werkGeschuetzt .sonstiges ⟨[.drittstaat], nein, nein, berneSchutz ⟨ja, nein, nein, nein, ja, nein, nein⟩, nein⟩ = ja ∧ berneSchutz ⟨ja, nein, nein, nein, nein, nein, nein⟩ = nein ∧
    AustrianLawLean.UrhG.FreieWerke.zaehltNachAbs2 ⟨2027, 1, 30⟩ ⟨2027, 1, 1⟩ = ja ∧ AustrianLawLean.UrhG.FreieWerke.zaehltNachAbs2 ⟨2027, 6, 1⟩ ⟨2027, 1, 1⟩ = nein ∧
    werkGeschuetzt .sonstiges ⟨[.drittstaat], ja, nein, nein, nein⟩ = ja ∧ endeNachVergleich 2040 2000 nein ja ja = ⟨2000, 2000⟩ := by decide

open UrhG.Geltungsbereich in
/-- **Frage:** Ein Werk ist in seinem Herkunftsland schon frei. Darf ich es in Österreich nutzen?
    **Antwort:** Das kommt darauf an. Ist die Urheberin Österreicherin oder aus dem EWR, gilt allein die österreichische Dauer. Stammt das Werk aus einem Drittstaat und beruht der Schutz nur auf der Berner Übereinkunft oder dem Welturheberrechtsabkommen, endet er spätestens mit der Dauer im Ursprungsland. Beruht er auf dem Erscheinen in Österreich oder der Gegenseitigkeit, ist das nicht geklärt (RL 2006/116 Art 7 Abs 1 verlangt den Vergleich, im UrhG ist er nicht umgesetzt gefunden). -/
theorem urhg_im_herkunftsland_frei :
    endeNachVergleich 2040 2000 ja ja ja = ⟨2040, 2040⟩ ∧ endeNachVergleich 2040 2000 nein ja ja = ⟨2000, 2000⟩ ∧ endeNachVergleich 2040 2000 nein nein ja = ⟨2000, 2040⟩ := by decide

open UrhG.GeltungLeistungsschutz UrhG.Geltungsbereich in
/-- **Frage:** Eine brasilianische Band spielt in Wien. Dürfen wir das Konzert mitschneiden und veröffentlichen, weil ihr Land nicht in der EU ist?
    **Antwort:** Nein, eine Darbietung in Österreich ist ohne Rücksicht auf die Staatsangehörigkeit der Künstler und des Veranstalters geschützt (§ 97 Abs 1 UrhG). Man braucht die Erlaubnis der Band (gegebenenfalls auch des Veranstalters) und daneben der Urheber der gespielten Stücke. -/
theorem urhg_konzert_in_wien :
    darbietungGeschuetzt .sonstiges .kuenstler ja .drittstaat nein nein = ja ∧ darbietungGeschuetzt .sonstiges .veranstalter ja .drittstaat nein nein = ja := by decide

open UrhG.GeltungLeistungsschutz UrhG.Geltungsbereich in
/-- **Frage:** Ich bin Schweizer Staatsbürger, wohne in der Schweiz und habe eine große Datenbank aufgebaut. Ist sie in Österreich geschützt?
    **Antwort:** Nicht allein als Investition: Den Herstellerschutz (§ 99c UrhG) gibt es für Österreicher, EWR-Angehörige und Personen mit gewöhnlichem Aufenthalt in Österreich, sonst nur nach Staatsverträgen; Hersteller ist, wer die wesentliche Investition trägt, oft eine Firma. Daneben kann die Datenbank als Datenbankwerk (§ 40f) geschützt sein, wenn Auswahl oder Anordnung eine eigentümliche geistige Schöpfung sind; dann hilft die Berner Übereinkunft, der die Schweiz angehört. -/
theorem urhg_datenbank_aus_der_schweiz :
    datenbankSchutzZugaenglich (.mensch .drittstaat nein nein) nein = nein ∧ datenbankSchutzZugaenglich (.mensch .drittstaat nein nein) ja = ja ∧
    datenbankSchutzZugaenglich (.mensch .drittstaat ja nein) nein = ja ∧
    AustrianLawLean.UrhG.Datenbankwerke.istDatenbankwerk ja ja = ja ∧ werkGeschuetzt .sonstiges ⟨[.drittstaat], nein, nein, berneSchutz ⟨ja, nein, nein, nein, ja, nein, nein⟩, nein⟩ = ja := by decide

/-! ## Alte Verträge -/

open UrhG.Uebergang UrhG.Schutzdauer in
/-- **Frage:** Mein Großvater in Österreich hat den Text zu einem Lied geschrieben, Text und Musik eigens füreinander. Er starb 1950, der Komponist 1980. Ein Verlag hat 2010 eine bezahlte Lizenz erworben. Darf er das Lied über 2020 hinaus nutzen?
    **Antwort:** Ja, aber nur gegen eine angemessene Vergütung: 2013 wurde die Frist für Musik mit Text verlängert, sie endet 70 Jahre nach dem Tod des Letztlebenden, hier mit 2050 statt 2020 (§ 60 Abs 2, § 116 Abs 2 und 3 UrhG). Voraussetzung ist, dass am 1. November 2013 mindestens eines der Werke in einem EWR-Staat noch geschützt war und die Verlängerung nicht mitverkauft oder ausgeschlossen wurde. Für einen Roman, ein Bild oder ein Foto hat 2013 nichts verlängert. -/
theorem urhg_lied_alte_lizenz :
    werkverbindungEnde [1980] [1950] ja ja = .gemeinsam 2050 ∧ werkverbindungEnde [1980] [1950] ja nein = .getrennt 2050 2020 ∧
    verlaengerungsverfuegung .n2013 ⟨2010, 1, 1⟩ (.werknutzung ja) .keine nein = .gegenVerguetung ∧
    verlaengerungsverfuegung .n2013 ⟨2010, 1, 1⟩ (.werknutzung nein) .keine nein = .nichtErfasst := by decide

open UrhG.Uebergang UrhG.SchalltraegerHersteller in
/-- **Frage:** Ich habe als Sängerin in Österreich 2005 alle Rechte an meinen Aufnahmen dem Label übertragen. Gilt das für die verlängerten 70 Jahre auch, und komme ich je wieder heraus?
    **Antwort:** Ja, im Zweifel gilt es auch für die Verlängerung (§ 116 Abs 6), wenn die Aufnahme am 1. November 2013 noch geschützt war. Haben Sie die Verlängerung ausdrücklich ausgeschlossen, ist offen, ob das Label gegen Vergütung weiternutzen darf. Fünfzig Jahre nach dem ersten Erscheinen (sonst der ersten Wiedergabe) dürfen Sie den Vertrag aber lösen, wenn das Label die Aufnahme nicht ausreichend zum Kauf oder nicht zum Abruf anbietet und das nicht binnen eines Jahres nachholt (§ 76 Abs 7). Bei einem Pauschalentgelt gibt es ab dann jährlich eine zusätzliche Vergütung aus 20 % der Einnahmen, über eine Verwertungsgesellschaft (§ 76 Abs 8). Beides ist nicht abdingbar. Bei Musik mit Text ist die Vermutung für Urheberinnen umgekehrt: dort erfasst die alte Verfügung die Verlängerung im Zweifel nicht (§ 116 Abs 3). -/
theorem urhg_label_2005 :
    darbietungsverfuegung ⟨2005, 1, 1⟩ ja (.werknutzung ja) .keine = .erfasst ∧ darbietungsverfuegung ⟨2005, 1, 1⟩ ja (.werknutzung ja) .ausgeschlossen = .offen ∧
    verlaengerungsverfuegung .n2013 ⟨2005, 1, 1⟩ (.werknutzung nein) .keine nein = .nichtErfasst ∧
    schutzEnde 2004 (some 2005) none = some ⟨2075, 2075⟩ ∧ schutzEnde 1962 (some 1962) none = some ⟨2012, 2012⟩ ∧
    aufloesungsrechtBesteht 2004 (some 2005) none 2056 ja nein ja = ja ∧ aufloesungsrechtBesteht 2004 (some 2005) none 2055 ja nein ja = nein ∧
    zusatzverguetungFuerJahr 2004 (some 2005) none 2056 ja = ja ∧ zusatzTopfHundertstelCent 100000 = 2000000 := by decide

end AustrianLawLean.Fragen.UrheberrechtGeltung
