import AustrianLawLean.ZDG.Bezuege
import AustrianLawLean.ZDG.Pflichten
import AustrianLawLean.ZDG.Vertretung

/-!
# Fragen: Zivildienst, Geld, Pflichten und Vertrauensperson

Beispielfragen zu Bezügen, Pflichten, Haftung, Beschwerde und Vertrauenspersonen nach dem Zivildienstgesetz. Die Antworten gelten im Modell
(siehe Dateikopf der Module) und für die am 25. Dezember 2026 geltende Fassung (Beträge 2027: Stand 1. Jänner 2027). Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.ZivildienstBezuege

open AustrianLawLean.Grundlagen.Fristende (Regel kalender2026)

/-! ## Geld -/

open ZDG.Bezuege in
/-- **Frage:** Bekommen Sie im März 2027 im ordentlichen Zivildienst eine Grundvergütung von 625,60 Euro im Monat? **Antwort:**
    Ja, für einen ganzen Monat; ab August 2027 steht der Betrag noch nicht fest. Treten Sie erst ab dem 6. eines Monats an, bekommen Sie für diesen Monat nur einen Teil. -/
theorem frage_grundverguetung_2027 :
    pauschalverguetung .ordentlich ⟨2027, 3, 1⟩ = some 62560 := by
  decide

open ZDG.Bezuege in
/-- **Frage:** Sie treten Ihren Zivildienst am 6. eines Monats mit 31 Tagen an. Bekommen Sie für diesen Monat die volle Vergütung?
    **Antwort:** Nein. Sie bekommen 26 Dreißigstel. Bei Antritt bis zum 5. wäre es der ganze Monat. -/
theorem frage_antritt_am_sechsten : dreissigstelAntritt 6 31 = some 26 ∧ dreissigstelAntritt 5 31 = some 30 := by
  decide

open ZDG.Bezuege in
/-- **Frage:** Ihre Hin- und Rückfahrt zum Zivildienst dauert zusammen genau zwei Stunden. Muss die Einrichtung für eine Unterkunft
    sorgen? **Antwort:** Nein, solange die Art Ihres Dienstes keine Unterbringung verlangt. Sonst muss die Einrichtung erst sorgen, wenn
    die Fahrt länger als zwei Stunden dauert. -/
theorem frage_zwei_stunden : unterbringungPflicht ⟨2026, 1, 1⟩ 120 .nein = .nein ∧ fahrtkostenZ7 ⟨2026, 1, 1⟩ 120 .nein = .ja := by
  decide

open ZDG.Bezuege in
/-- **Frage:** Sie wohnen in einem gut mit Bus und Bahn erschlossenen Gebiet. Verfällt Ihr Fahrtkostenersatz für die Heimreise am Ende
    des Zivildienstes, wenn Sie den Beleg nicht binnen drei Tagen abgeben? **Antwort:** Nein. Die Frist von drei Tagen nennt das Gesetz
    für diese Reise nicht. -/
theorem frage_heimreise_beleg :
    erloschen .rueckkehrEnde false false .art5 kalender2026 ⟨2026, 6, 1⟩ ⟨2026, 9, 1⟩ = .nein := by
  decide

open ZDG.Bezuege in
/-- **Frage:** Sie haben beim Zivildienst zu viel Geld bekommen und dachten, der Betrag stimmt. Müssen Sie es zurückzahlen?
    **Antwort:** Nein, aber nur, wenn Sie auch bei gewöhnlicher Sorgfalt keinen Zweifel haben mussten. Ihr eigenes Wissen allein reicht
    nicht. Hätten Sie zweifeln müssen, müssen Sie das Geld zurückzahlen. -/
theorem frage_zdg_guter_glaube : uebergenussErsatz true .ja = .nein ∧ uebergenussErsatz true .nein = .ja := by
  decide

/-! ## Pflichten, Haftung, Beschwerde -/

open ZDG.Pflichten in
/-- **Frage:** Sie haben Ihr Zivildienstabzeichen erst nach dem Dienst verloren. Bekommen Sie ein neues kostenlos? **Antwort:** Nein.
    Kostenlos gibt es ein neues nur, wenn es während des Zivildienstes ohne Ihr Verschulden unbrauchbar wurde oder wegkam. -/
theorem frage_abzeichen : neuesAbzeichenKostenlos ⟨2026, 1, 1⟩ false .ja = .nein := by
  decide

open ZDG.Pflichten in
/-- **Frage:** Sie beschädigen beim Zivildienst bei einem Verein etwas, das dem Bund gehört, und handeln dabei nicht behördlich. Haften
    Sie nach dem Dienstnehmerhaftpflichtgesetz? **Antwort:** Nein. Es gilt das Organhaftpflichtgesetz. -/
theorem frage_schaden_bund : haftung ⟨2026, 1, 1⟩ true .bund .nein false = some .organhaftpflicht := by
  decide

open ZDG.Pflichten in
/-- **Frage:** Die Streitschlichtung im Zivildienst ist gescheitert, und Sie kennen den Beschwerdegrund seit 1. Juni 2026. Können Sie
    sich noch am 1. Juni 2027 mit einer Beschwerde an den Beirat wenden? **Antwort:** Ja, es ist der letzte Tag. Sie haben ein Jahr ab
    der Kenntnis, solange der Grund noch besteht. Fällt er weg, ist spätestens zwei Jahre danach Schluss. -/
theorem frage_beschwerde_jahr :
    beschwerdeRechtzeitig .art5 kalender2026 true ⟨2026, 6, 1⟩ none ⟨2027, 6, 1⟩ = some .ja := by
  decide +kernel

/-! ## Vertrauensperson -/

open ZDG.Vertretung in
/-- **Frage:** Wird die Vertrauensperson der Zivildienstleistenden heute noch gewählt? **Antwort:** Nein, sie ergibt sich aus dem Alter.
    Ab fünf Personen im ordentlichen Zivildienst ist bei der ersten Bestellung die älteste, die annimmt, Vertrauensperson. Die
    nächstälteste vertritt sie. Wer im Amt ist, bleibt es, bis das Amt endet. -/
theorem frage_zdg_wahl :
    rangfolge ⟨2026, 1, 1⟩ [⟨⟨2003, 1, 1⟩, true⟩, ⟨⟨2004, 1, 1⟩, true⟩, ⟨⟨2005, 1, 1⟩, true⟩, ⟨⟨2006, 1, 1⟩, true⟩,
      ⟨⟨2007, 1, 1⟩, true⟩] = some [⟨⟨2003, 1, 1⟩, true⟩, ⟨⟨2004, 1, 1⟩, true⟩] := by
  decide

open ZDG.Vertretung in
/-- **Frage:** Reichen elf von 30 Zivildienstleistenden, damit über die Abberufung Ihrer Vertrauensperson abgestimmt wird?
    **Antwort:** Ja, das ist mehr als ein Drittel. Zehn würden nicht reichen. -/
theorem frage_abstimmung :
    abstimmungNoetig ⟨2026, 1, 1⟩ 11 30 = some true ∧ abstimmungNoetig ⟨2026, 1, 1⟩ 10 30 = some false := by
  decide

end AustrianLawLean.Fragen.ZivildienstBezuege
