import AustrianLawLean.UrhG.Geltungsbereich
import AustrianLawLean.UrhG.GeltungLeistungsschutz
import AustrianLawLean.UrhG.Uebergang

/-!
# Fragen: Wer ist geschützt, und gilt das neue Recht für alte Verträge?

Beispielfragen zum Anwendungsbereich (§§ 94 bis 100 UrhG) und zum Übergangsrecht (§ 116 UrhG). Die Antworten gelten unter den genannten Annahmen.
Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.UrheberrechtGeltung

open AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.MarkSchG.Ansprueche (Anspruchsfolge)

/-! ## Ausländerinnen und Ausländer -/

open UrhG.Geltungsbereich UrhG.GeltungLeistungsschutz in
/-- **Frage:** Ich bin Deutsche. Ist mein Foto in Österreich geschützt?
    **Antwort:** Ja, Angehörige anderer EU- und EWR-Staaten werden wie Österreicher behandelt (§§ 94, 98 UrhG, RS0121119). Das gilt auch, wenn das Foto nie in Österreich erschienen ist. Für Personen aus anderen Staaten zählt, ob das Foto in Österreich erschienen ist oder ein Staatsvertrag oder die Gegenseitigkeit den Schutz gibt. -/
theorem urhg_foto_als_deutsche :
    lichtbildGeschuetzt (.mensch .ewr) nein nein nein = ja ∧ lichtbildGeschuetzt (.mensch .drittstaat) nein nein nein = nein ∧ lichtbildGeschuetzt (.mensch .drittstaat) ja nein nein = ja ∧
    lichtbildGeschuetzt (.mensch .drittstaat) nein ja nein = ja ∧ lichtbildGeschuetzt (.mensch .drittstaat) nein nein ja = ja := by decide

open UrhG.Geltungsbereich in
/-- **Frage:** Ist ein Roman einer US-Autorin in Österreich geschützt?
    **Antwort:** Ja, wenn die Berner Übereinkunft greift: Die USA gehören ihr an, und das Werk war beim Beitritt im Ursprungsland noch nicht wegen Ablaufs der Schutzdauer frei. Förmlichkeiten wie eine Registrierung sind dafür nicht nötig. Beruht der Schutz nur auf dem Abkommen, endet er spätestens mit der Schutzdauer im Ursprungsland. Ist der Roman zuerst oder auch in Österreich erschienen, ist er schon deshalb geschützt. -/
theorem urhg_roman_aus_den_usa :
    werkGeschuetzt ⟨[.drittstaat], nein, nein, berneSchutz ja nein nein ja nein, nein⟩ = ja ∧ berneSchutz ja nein nein nein nein = nein ∧ werkGeschuetzt ⟨[.drittstaat], ja, nein, nein, nein⟩ = ja ∧
    endeNachVergleich 2040 2000 nein ja = ⟨2000, 2000⟩ ∧ endeNachVergleich 2040 2000 nein nein = ⟨2040, 2040⟩ := by decide

open UrhG.GeltungLeistungsschutz in
/-- **Frage:** Eine brasilianische Band spielt in Wien. Dürfen wir das Konzert mitschneiden und veröffentlichen, weil ihr Land nicht in der EU ist?
    **Antwort:** Nein, eine Darbietung in Österreich ist ohne Rücksicht auf die Staatsangehörigkeit der Künstler und des Veranstalters geschützt (§ 97 Abs 1 UrhG). Für Auftritte im Ausland kommt es dagegen auf Staatsbürgerschaft, Staatsvertrag oder Gegenseitigkeit an. -/
theorem urhg_konzert_in_wien :
    darbietungGeschuetzt ja .drittstaat nein nein = ja ∧ darbietungGeschuetzt nein .drittstaat nein nein = nein ∧ darbietungGeschuetzt nein .ewr nein nein = ja := by decide

open UrhG.GeltungLeistungsschutz in
/-- **Frage:** Ich wohne in der Schweiz und habe eine große Datenbank aufgebaut. Ist sie in Österreich geschützt?
    **Antwort:** Nein, nicht allein deshalb, weil Sie sie aufgebaut haben: Geschützt sind Hersteller mit österreichischer oder EWR-Staatsbürgerschaft oder mit gewöhnlichem Aufenthalt in Österreich, sonst nur nach Staatsverträgen (§ 99c UrhG). Auch die Anforderungen an die Datenbank selbst müssen erfüllt sein. -/
theorem urhg_datenbank_aus_der_schweiz :
    datenbankSchutzZugaenglich (.mensch .drittstaat nein nein) nein = nein ∧ datenbankSchutzZugaenglich (.mensch .drittstaat nein nein) ja = ja ∧
    datenbankSchutzZugaenglich (.mensch .drittstaat ja nein) nein = ja ∧ datenbankSchutzZugaenglich (.mensch .oesterreich nein nein) nein = ja := by decide

/-! ## Alte Verträge -/

open UrhG.Uebergang in
/-- **Frage:** Mein Verlag in Österreich hat 2010 eine bezahlte Lizenz erworben. Darf er das Werk auch während der 2013 verlängerten Schutzfrist nutzen?
    **Antwort:** Ja, aber nur gegen eine angemessene Vergütung, wenn Sie die Verlängerung nicht ausdrücklich mitverkauft haben (§ 116 Abs 3 UrhG). Im Zweifel ist die Verlängerung nicht mitübertragen. Bei einer unentgeltlich erworbenen Lizenz gibt es dieses Weiternutzen nicht. -/
theorem urhg_alte_lizenz_2010 :
    verlaengerungsverfuegung (vorVerlaengerung2013 ⟨2010, 1, 1⟩) (.werknutzung ja) nein = .gegenVerguetung ∧
    verlaengerungsverfuegung (vorVerlaengerung2013 ⟨2010, 1, 1⟩) (.werknutzung nein) nein = .nichtErfasst ∧
    verlaengerungsverfuegung (vorVerlaengerung2013 ⟨2010, 1, 1⟩) (.werknutzung ja) ja = .erfasst := by decide

open UrhG.Uebergang in
/-- **Frage:** Ich habe als Sängerin in Österreich 2005 alle Rechte an meinen Aufnahmen dem Label übertragen. Gilt das für die verlängerten 70 Jahre auch?
    **Antwort:** Ja, im Zweifel erstreckt sich die ausschließliche Einräumung an den Hersteller auch auf die Verlängerung, sofern nichts anderes vereinbart ist (§ 116 Abs 6 UrhG). Für Urheberinnen ist die Vermutung umgekehrt (§ 116 Abs 3 UrhG). -/
theorem urhg_label_2005 :
    darbietungsverfuegung true ja (.werknutzung ja) nein nein = .erfasst ∧ darbietungsverfuegung true ja (.werknutzung ja) nein ja = .nichtErfasst ∧
    verlaengerungsverfuegung true (.werknutzung nein) nein = .nichtErfasst := by decide

end AustrianLawLean.Fragen.UrheberrechtGeltung
