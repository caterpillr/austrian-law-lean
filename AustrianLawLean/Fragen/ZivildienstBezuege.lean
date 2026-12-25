import AustrianLawLean.ZDG.Bezuege
import AustrianLawLean.ZDG.Pflichten
import AustrianLawLean.ZDG.Vertretung

/-!
# Fragen: Zivildienst, Geld, Pflichten und Vertrauensperson

Beispielfragen zu Bezügen, Pflichten, Haftung, Beschwerde und Vertrauenspersonen nach dem Zivildienstgesetz. Die Antworten gelten im Modell
(siehe Dateikopf der Module) und für die am 25. Dezember 2026 geltende Fassung. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.ZivildienstBezuege

open AustrianLawLean.Grundlagen.Fristende (Regel kalender2026)

/-! ## Geld -/

open ZDG.Bezuege in
/-- **Frage:** Beträgt die monatliche Grundvergütung im ordentlichen Zivildienst im September 2026 625,60 Euro? **Antwort:** Ja, im Modell 625,60 Euro je vollem
    Monat (kundgemacht ab 1. Juli 2026); wer erst ab dem 6. antritt, bekommt im ersten
    Monat nur je Tag ein Dreißigstel. (§§ 25a, 26 ZDG) -/
theorem frage_grundverguetung_september :
    pauschalverguetung .ordentlich ⟨2026, 9, 1⟩ = some 62560 := by
  decide

open ZDG.Bezuege in
/-- **Frage:** Sie treten am 6. eines Monats mit 31 Tagen an. Gibt es die volle Vergütung? **Antwort:** Nein, 26 Dreißigstel; bei Antritt
    bis zum 5. wäre es der volle Monat. (§ 25a Abs 3 ZDG) -/
theorem frage_antritt_am_sechsten : dreissigstelAntritt 6 31 = 26 ∧ dreissigstelAntritt 5 31 = 30 := by
  decide

open ZDG.Bezuege in
/-- **Frage:** Ihre Hin- und Rückfahrt mit öffentlichen Verkehrsmitteln dauert zusammen genau zwei Stunden. Muss die Einrichtung für eine
    Unterkunft sorgen? **Antwort:** Nein, solange die Art des Dienstes nichts anderes erfordert; erst bei mehr als zwei Stunden. (§ 27 ZDG) -/
theorem frage_zwei_stunden : unterbringungPflicht ⟨2026, 1, 1⟩ 120 .nein = .nein ∧ fahrtkostenZ7 ⟨2026, 1, 1⟩ 120 .nein = .ja := by
  decide

open ZDG.Bezuege in
/-- **Frage:** Verfällt der Fahrtkostenersatz für die Heimreise am Ende des Zivildienstes, wenn Sie den Beleg nicht binnen drei Tagen
    abgeben? **Antwort:** Nein, außerhalb schlecht angebundener Gebiete: § 31 Abs 5 nennt diese Reise nicht; das sagt nichts darüber, ob der Anspruch anders befristet ist. -/
theorem frage_heimreise_beleg :
    erloschen .rueckkehrEnde false false .art5 kalender2026 ⟨2026, 6, 1⟩ ⟨2026, 9, 1⟩ = .nein := by
  decide

open ZDG.Bezuege in
/-- **Frage:** Sie haben zu viel Geld bekommen und das gutgläubig für richtig gehalten. Müssen Sie es zurückzahlen? **Antwort:** Nein,
    wenn das Gutgläubigsein feststeht: § 32 Abs 5 verweist auf § 55 HGG 2001, und dessen Abs 1 nimmt in gutem Glauben empfangene Beträge
    aus. -/
theorem frage_zdg_guter_glaube : uebergenussErsatz true .ja = .nein := by
  decide

/-! ## Pflichten, Haftung, Beschwerde -/

open ZDG.Pflichten in
/-- **Frage:** Bekommen Sie ein neues Zivildienstabzeichen kostenlos, wenn Sie es nach dem Dienst verloren haben? **Antwort:** Nein, ein
    neuer kostenloser Anspruch setzt voraus, dass es während des Zivildienstes passiert ist. (§ 23 Abs 4 ZDG) -/
theorem frage_abzeichen : neuesAbzeichenKostenlos ⟨2026, 1, 1⟩ false .ja = .nein := by
  decide

open ZDG.Pflichten in
/-- **Frage:** Sie verursachen beim Dienst bei einem Verein (keine Einrichtung des Bundes) einen Schaden am Eigentum des Bundes,
    außerhalb der Vollziehung. Haften Sie nach dem Dienstnehmerhaftpflichtgesetz? **Antwort:** Nein, nach dem Organhaftpflichtgesetz. (§ 24 Abs 2 ZDG) -/
theorem frage_schaden_bund : haftung ⟨2026, 1, 1⟩ true .bund .nein false = some .organhaftpflicht := by
  decide

open ZDG.Pflichten in
/-- **Frage:** Die Streitschlichtung ist gescheitert, Sie kennen den Grund seit 1. Juni 2026. Können Sie sich noch am 1. Juni 2027 an den
    Unabhängigen Beirat wenden? **Antwort:** Ja, wenn der Beschwerdegrund nicht schon zwei Jahre weggefallen ist; hier ist er noch nicht
    weggefallen. (§ 37 ZDG) -/
theorem frage_beschwerde_jahr :
    beschwerdeRechtzeitig .art5 kalender2026 true ⟨2026, 6, 1⟩ none ⟨2027, 6, 1⟩ = some .ja := by
  decide +kernel

/-! ## Vertrauensperson -/

open ZDG.Vertretung in
/-- **Frage:** Werden die Vertrauenspersonen heute gewählt? **Antwort:** Nein, sie ergeben sich aus dem Alter: Bei fünf oder mehr Personen im
    ordentlichen Zivildienst ist bei der erstmaligen Bestellung die älteste, die annimmt, Vertrauensperson, die nächstälteste vertritt sie
    (ab 20 gibt es zwei Stellvertreter); wer amtiert, bleibt bis zum Erlöschen. (§§ 37b, 37d Abs 1 ZDG) -/
theorem frage_zdg_wahl :
    rangfolge ⟨2026, 1, 1⟩ [⟨⟨2003, 1, 1⟩, true⟩, ⟨⟨2004, 1, 1⟩, true⟩, ⟨⟨2005, 1, 1⟩, true⟩, ⟨⟨2006, 1, 1⟩, true⟩,
      ⟨⟨2007, 1, 1⟩, true⟩] = some [⟨⟨2003, 1, 1⟩, true⟩, ⟨⟨2004, 1, 1⟩, true⟩] := by
  decide

open ZDG.Vertretung in
/-- **Frage:** Reichen elf von 30 Zivildienern, um eine Abstimmung über die Abberufung zu erzwingen? **Antwort:** Ja, das ist mehr als ein
    Drittel; zehn reichten nicht. (§ 37d Abs 2 ZDG) -/
theorem frage_abstimmung :
    abstimmungNoetig ⟨2026, 1, 1⟩ 11 30 = some true ∧ abstimmungNoetig ⟨2026, 1, 1⟩ 10 30 = some false := by
  decide

end AustrianLawLean.Fragen.ZivildienstBezuege
