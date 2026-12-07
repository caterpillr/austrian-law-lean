import AustrianLawLean.Einfuhr.Einfuhrabgaben
import AustrianLawLean.PakStG.Verfahren
import AustrianLawLean.FlugAbgG.Schuld

/-!
# Fragen: Zoll, Einfuhrumsatzsteuer, Paketsteuer und Flugabgabe

Beispielfragen an die Module von AP 120 (`Einfuhr`, `PakStG`, `FlugAbgG`). Die Antworten gelten im Modell (siehe Dateikopf der Module); der Pauschalzoll beruht auf Art. 2 der Verordnung (EU) 2026/382
(im Amtsblatt gelesen, nicht im RIS). Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Einfuhrabgaben

open AustrianLawLean

/-- **Frage:** Ich bestelle im Dezember 2026 ein T-Shirt für 5 Euro bei einem Händler in einem Drittland (Postsendung). Früher war doch alles unter 150 Euro zollfrei. Zahle ich jetzt Zoll?
    **Antwort:** Ja. Bis 30. Juni 2026 waren Sendungen bis 150 Euro zollfrei; für Zollschulden ab 1. Juli 2026 gilt (nach Art. 2 der Verordnung (EU) 2026/382) ein Pauschalzoll von 3 Euro je Ware, unabhängig vom Wert.
    Das T-Shirt kostet daher 3 Euro Zoll (der Regelzoll von 12 Prozent wären 0,60 Euro). Dazu kommt die Einfuhrumsatzsteuer, wenn die Händlerin nicht an der Sonderregelung für den Fernverkauf aus dem Drittland teilnimmt (sonst ist die Einfuhr steuerfrei, § 6 Abs 4 Z 9 UStG, und die Umsatzsteuer steht schon im Preis); weil der Zoll in ihre Bemessungsgrundlage fällt, steigt sie: Bei 20 Prozent und ohne Nebenkosten
    zahlen Sie insgesamt 4,60 Euro (3 Euro Zoll und 1,60 Euro Einfuhrumsatzsteuer) statt vorher 1,00 Euro (nur Einfuhrumsatzsteuer). -/
theorem frage_tshirt_pauschale :
    Einfuhr.Zoll.zoll .pauschale Einfuhr.Zoll.tshirt = 300 ∧ Einfuhr.Zoll.zoll .befreiungBis150 Einfuhr.Zoll.tshirt = 0 ∧
    Einfuhr.Zoll.regelzoll Einfuhr.Zoll.tshirt = 60 ∧
    Einfuhr.Einfuhrabgaben.gesamt .pauschale Einfuhr.Zoll.tshirt ⟨0, 0, 0, .normal⟩ false = 460 ∧
    Einfuhr.Einfuhrabgaben.gesamt .befreiungBis150 Einfuhr.Zoll.tshirt ⟨0, 0, 0, .normal⟩ false = 100 := by
  decide

/-- **Frage:** Meine Uhr kostet 150,01 Euro, die meiner Freundin 149 Euro. Zahlt sie wirklich weniger Zoll, obwohl der Unterschied nur 1,01 Euro beträgt?
    **Antwort:** Ja. Die Wertgrenze liegt bei 150 Euro („nicht übersteigt“): Genau 150 Euro sind noch darunter, 150,01 Euro darüber. Die Uhr Ihrer Freundin trägt die Pauschale von 3 Euro, Ihre Uhr den Regelzoll
    von 4,5 Prozent, 6,75 Euro. Mit der Einfuhrumsatzsteuer (20 Prozent, auf den Zoll erhoben, ohne Nebenkosten und ohne Sonderregelung der Händlerin) zahlt Ihre Freundin 33,40 Euro, Sie 38,10 Euro. -/
theorem frage_grenze_150 :
    Einfuhr.Zoll.unterGrenze { Einfuhr.Zoll.uhr with rechnungspreis := some 15000 } = true ∧
    Einfuhr.Zoll.unterGrenze { Einfuhr.Zoll.uhr with rechnungspreis := some 15001 } = false ∧
    Einfuhr.Zoll.zoll .pauschale { Einfuhr.Zoll.uhr with rechnungspreis := some 15001, zollwert := 15001 } = 675 ∧
    Einfuhr.Einfuhrabgaben.gesamt .pauschale Einfuhr.Zoll.uhr ⟨0, 0, 0, .normal⟩ false = 3340 ∧
    Einfuhr.Einfuhrabgaben.gesamt .pauschale { Einfuhr.Zoll.uhr with rechnungspreis := some 15001, zollwert := 15001 } ⟨0, 0, 0, .normal⟩ false = 3810 := by
  decide

/-- **Frage:** Ich komme aus den USA zurück, mein Sohn (16 Jahre) hat eine Stange Zigaretten (200 Stück) im Gepäck. Sind sie bei der Einfuhrumsatzsteuer befreit? Und bis zu welchem Wert darf ich als Flugreisender andere Waren mitbringen?
    **Antwort:** Nein, für Ihren Sohn nicht: Die Befreiungen für Tabak, Alkohol, Wein und Bier gelten nicht für Reisende unter 17 Jahren (§ 6 Abs 5 UStG); für Sie wären 200 Zigaretten genau 100 Prozent der Höchstmenge und befreit,
    ein Gramm Rauchtabak dazu nicht mehr. Andere Waren sind für Flugreisende bis 430 Euro befreit, für Reisende unter 15 Jahren bis 150 Euro. Wer mit Waren im Wert von 430 Euro und 1 Cent kommt, dem könnte nach einer Lesart alles
    steuerpflichtig sein, nach der anderen nur die Ware, die über der Grenze liegt (offen, ob die Waren der Reihe nach befreit werden). Die Zollbefreiung des Unionsrechts für Reisende ist nicht modelliert. -/
theorem frage_reisefreimengen :
    Einfuhr.Befreiungen.mengenBefreit 16 true = false ∧ Einfuhr.Befreiungen.mengenBefreit 40 true = true ∧
    Einfuhr.Befreiungen.tabakBefreit false ⟨200, 0, 0, 0⟩ = true ∧ Einfuhr.Befreiungen.tabakBefreit false ⟨200, 0, 0, 1⟩ = false ∧
    Einfuhr.Befreiungen.schwelle 40 true = 43000 ∧ Einfuhr.Befreiungen.schwelle 14 true = 15000 ∧
    Einfuhr.Befreiungen.andereWarenBefreit ⟨true, true, true⟩ 40 true [43000] = true ∧
    Einfuhr.Befreiungen.andereWarenBefreit ⟨true, true, true⟩ 40 true [43001] = false := by
  decide

/-- **Frage:** Ein großer Onlinehändler schickt mir zwei Pakete. Muss ich die neue Paketsteuer von 2 Euro je Paket zahlen?
    **Antwort:** Nein, die Paketsteuer schuldet der Versandhändler (§ 4 PakStG), und nur, wenn er Versandhändler im Sinn des Gesetzes ist: wenn seine Versandhandelsumsätze mit Paketen im Inland im Vorjahr 100 Millionen Euro überschritten haben
    (genau 100 Millionen Euro genügen nicht). Er kann statt je Paket je Bestellung rechnen; zwei Pakete einer Bestellung kosten dann 2 Euro statt 4 Euro. Maßgeblich ist, ob die Steuerschuld (Annahme der Zahlung) nach dem 30. September 2026
    entstanden ist. -/
theorem frage_paketsteuer :
    PakStG.Steuer.steuerschuldner .empfaenger = false ∧ PakStG.Steuer.steuerschuldner .versandhaendler = true ∧
    PakStG.Steuer.versandhaendler true PakStG.Steuer.schwelleCent 0 = false ∧ PakStG.Steuer.versandhaendler true (PakStG.Steuer.schwelleCent + 1) 0 = true ∧
    PakStG.Steuer.steuer .jePaket [2] = 400 ∧ PakStG.Steuer.steuer .jeBestellung [2] = 200 ∧
    PakStG.Steuer.anwendbar (Einfuhr.Zoll.monat 2026 9) = false ∧ PakStG.Steuer.anwendbar (Einfuhr.Zoll.monat 2026 10) = true := by
  decide

/-- **Frage:** Ich fliege im Jänner 2027 von Wien nach Prag (rund 250 km) mit meinem 11 Monate alten Kind, das auf meinem Schoß sitzt. Fällt für das Kind Flugabgabe an, und wie viel für mich?
    **Antwort:** Nein, für das Kind nicht: Ein Kind unter zwei Jahren ohne eigenen Sitzplatz ist befreit. Für Sie fallen 30 Euro an: Seit 1. September 2020 beträgt die Flugabgabe 12 Euro je Passagier, bei einer Entfernung von weniger als 350 km 30 Euro
    (bei genau 350 km wären es 12 Euro). Schuldner ist der Luftfahrzeughalter, nicht Sie; ob sie im Ticketpreis weitergegeben wird, regelt das Gesetz nicht. Fällig ist sie für einen Flug im Jänner 2027 am 15. März 2027. -/
theorem frage_flugabgabe :
    FlugAbgG.Abgabe.abgabe .ab2020 .kurz 250000 FlugAbgG.Abgabe.linienflug [⟨400, true, false, none⟩, ⟨11, false, false, none⟩] = some 3000 ∧
    FlugAbgG.Abgabe.abgabe .ab2020 .kurz 350000 FlugAbgG.Abgabe.linienflug [⟨400, true, false, none⟩, ⟨11, false, false, none⟩] = some 1200 ∧
    FlugAbgG.Abgabe.abgabe .ab2020 .kurz 250000 FlugAbgG.Abgabe.linienflug [⟨400, true, false, none⟩, ⟨11, true, false, none⟩] = some 6000 ∧
    FlugAbgG.Schuld.schuldner .luftfahrzeughalter = true ∧ FlugAbgG.Schuld.schuldner .passagier = false ∧
    FlugAbgG.Schuld.faelligMonat (FlugAbgG.Schuld.mz 2027 1) = FlugAbgG.Schuld.mz 2027 3 := by
  decide

end AustrianLawLean.Fragen.Einfuhrabgaben
