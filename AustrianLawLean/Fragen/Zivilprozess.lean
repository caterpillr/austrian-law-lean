import AustrianLawLean.JN.Zustaendigkeit
import AustrianLawLean.ZPO.Verfahrensgang
import AustrianLawLean.ZPO.Kosten
import AustrianLawLean.ZPO.Verfahrenshilfe
import AustrianLawLean.GGG.Pauschalgebuehr

/-!
# Fragen: Zivilprozess und Gerichtskosten

Beispielfragen an die Module von AP 31 (JN, ZPO, GGG). Die Antworten gelten im Modell (siehe Dateikopf
der Module). Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Zivilprozess

/-! ## Welches Gericht ist zuständig? -/

open JN.Zustaendigkeit in
/-- **Frage:** Ich klage meinen Nachbarn auf 12 000 Euro Schadenersatz und verlange dazu noch 3 500 Euro
    Zinsen. Kommt die Klage zum Bezirksgericht, obwohl das zusammen mehr als 15 000 Euro sind?
    **Antwort:** Ja, Zinsen und Kosten, die als Nebenforderungen geltend gemacht werden, bleiben bei der
    Berechnung des Streitwerts unberücksichtigt (§ 54 Abs 2 JN); es zählen 12 000 Euro, und bis
    einschließlich 15 000 Euro gehören vermögensrechtliche Streitigkeiten vor das Bezirksgericht (§ 49
    Abs 1 JN). Mit 15 000,01 Euro Hauptforderung wäre es ein Gerichtshof erster Instanz. -/
theorem zustaendigkeit_zinsen_zaehlen_nicht :
    sachlichZustaendig none false (streitwert 1200000 350000) = .bezirksgericht ∧
    sachlichZustaendig none false (streitwert 1500001 0) = .gerichtshofErsterInstanz := by
  decide

/-! ## Anwaltspflicht -/

open ZPO.Verfahrensgang in
/-- **Frage:** Ich will vor dem Bezirksgericht 4 800 Euro Werklohn einklagen. Muss ich einen Anwalt
    nehmen? Und wenn es 5 200 Euro wären?
    **Antwort:** Nein, bis einschließlich 5 000 Euro Streitwert besteht vor dem Bezirksgericht keine
    absolute Anwaltspflicht (§ 27 Abs 1 ZPO). Bei 5 200 Euro schon. Ob eine relative Anwaltspflicht nach
    § 29 ZPO besteht, ist nicht modelliert. -/
theorem anwalt_4800_oder_5200 :
    absoluteAnwaltspflicht .bezirksgericht { streitwert := 480000 } = false ∧
    absoluteAnwaltspflicht .bezirksgericht { streitwert := 520000 } = true := by
  decide

/-! ## Mahnverfahren und Fristen -/

open ZPO.Verfahrensgang in
/-- **Frage:** Ein Kunde schuldet mir 80 000 Euro. Kann ich ihn im Mahnverfahren klagen und bekomme ich
    dann ohne Verhandlung einen Zahlungsbefehl?
    **Antwort:** Nein, das Mahnverfahren gilt nur für Klagen, mit denen ausschließlich die Zahlung eines
    Geldbetrags von höchstens 75 000 Euro begehrt wird (§ 244 Abs 1 ZPO). Bei 75 000 Euro ginge es noch,
    sofern die Klage nicht unschlüssig ist und der Kunde seinen Wohnsitz im Inland hat (§ 244 Abs 2 ZPO). -/
theorem mahnklage_80000 :
    mahnverfahren { betrag := 8000000 } = .keinZahlungsbefehl .ueberGrenze ∧
    mahnverfahren { betrag := 7500000 } = .zahlungsbefehl := by
  decide

open ZPO.Verfahrensgang in
/-- **Frage:** Mir wurde am 3. Mai ein Zahlungsbefehl zugestellt. Kann ich noch am 1. Juni Einspruch
    erheben?
    **Antwort:** Nein, die Einspruchsfrist beträgt vier Wochen ab Zustellung und kann nicht verlängert
    werden (§ 248 Abs 2 ZPO); sie endet im Modell am 31. Mai. Fällt der letzte Tag auf einen Samstag,
    Sonntag oder Feiertag, kann sich das ändern (im Modell nicht berücksichtigt). -/
theorem einspruch_3_mai_bis_1_juni :
    rechtzeitig 3 31 = true ∧ rechtzeitig 3 32 = false := by
  decide

/-! ## Was kostet der Prozess? -/

open GGG.Pauschalgebuehr in
/-- **Frage:** Ich klage 4 800 Euro ein. Ist die Pauschalgebühr höher als 400 Euro, und was kostet sie,
    wenn ich die Klage zurückziehe, bevor sie dem Gegner zugestellt wurde?
    **Antwort:** Ja, nach Tarifpost 1 GGG (Beträge ab 1. August 2026) fallen für 3 500 bis 7 000 Euro
    Streitwert 436 Euro an; bei Rückzug vor Zustellung ermäßigt sie sich auf ein Viertel, also 109 Euro
    (Anmerkung 3). -/
theorem gebuehr_4800 :
    pauschalgebuehr .streitig 480000 .normal = 43600 ∧
    pauschalgebuehr .streitig 480000 .rueckzugVorZustellung = 10900 := by
  decide

open ZPO.Verfahrenshilfe in
/-- **Frage:** Ich habe 1 000 Euro verfügbar; meine Familie und ich brauchen davon 900 Euro für eine
    einfache Lebensführung. Der Prozess würde 1 500 Euro kosten. Bekomme ich Verfahrenshilfe?
    **Antwort:** Ja, zum Teil: 100 Euro sind frei verfügbar, die übrigen 1 400 Euro sind „einstweilen“
    befreit (§ 63 Abs 1, § 64 Abs 1 Z 1 ZPO), vorausgesetzt, die Rechtsverfolgung erscheint nicht offenbar
    mutwillig oder aussichtslos; sonst Nein. Der Betrag für den notwendigen Unterhalt ist im Modell ein
    Parameter. Später kann Nachzahlung auferlegt werden (§ 71 ZPO). -/
theorem verfahrenshilfe_teilweise :
    bewilligung (.natuerlich 100000 90000) 150000 false = .teilweise 140000 ∧
    bewilligung (.natuerlich 100000 90000) 150000 true = .versagt .mutwilligOderAussichtslos := by
  decide

end AustrianLawLean.Fragen.Zivilprozess
