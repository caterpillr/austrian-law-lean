import AustrianLawLean.AlkStG.Steuer
import AustrianLawLean.BierStG.SchaumweinWein
import AustrianLawLean.BierStG.Steuer
import AustrianLawLean.BierStG.Zwischenerzeugnisse
import AustrianLawLean.SchaumwStG.Aufhebung
import AustrianLawLean.TabMG.Handelsspanne
import AustrianLawLean.TabStG.Steuer

/-!
# Fragen: Tabaksteuer, Alkoholsteuer, Biersteuer, Wein und Schaumwein

Beispielfragen an die Module `TabStG.Steuer`, `AlkStG.Steuer`, `BierStG.Steuer`, `BierStG.SchaumweinWein`, `BierStG.Zwischenerzeugnisse` und
`SchaumwStG.Aufhebung` (AP 117). Die Antworten gelten im Modell (siehe Dateikopf der Module); Stand: geltende Fassung vom 7. Dezember 2026. Die Preise in den
Fragen sind erfunden. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Genussmittelsteuern

open TabStG.Steuer in
/-- **Frage:** Eine Packung Zigaretten (20 Stück) kostet 8,50 Euro. Wie viel Tabaksteuer steckt darin, und ändert sich das im Februar 2027?
    **Antwort:** Im Dezember 2026 und bis Jänner 2027 sind es 4,43 Euro (§ 4 Abs 1 Z 1 TabStG 2022: 32 Prozent des Kleinverkaufspreises und 85,50 Euro je
    1 000 Stück). Ab 1. Februar 2027 steigt der Stückbetrag auf 87,50 Euro je 1 000 Stück, bei gleichem Preis sind es 4,47 Euro. Die Tabaksteuer gehört zum
    Kleinverkaufspreis; die Mindeststeuer (181,8214 Euro je 1 000 Stück) greift bei diesem Preis nicht. Maßgeblich ist der Zeitpunkt der Steuerentstehung
    (Wegbringung der Ware aus dem Steuerlager), nicht der Kauf der Packung. Annahmen: Länge der Zigaretten bis 8 cm und der Durchschnittspreis von
    0,3126 Euro je Stück (Kundmachung 2026) auch ab Februar 2027; der Durchschnittspreis ist eine Eingabe. -/
theorem frage_zigaretten_packung :
    (zigaretteU (monat 2026 12) (kvpAusPackung20 850) 3126 80 20).map inCent = some 443 ∧
    (zigaretteU (monat 2027 1) (kvpAusPackung20 850) 3126 80 20).map inCent = some 443 ∧
    (zigaretteU (monat 2027 2) (kvpAusPackung20 850) 3126 80 20).map inCent = some 447 := by
  decide

open BierStG.Steuer in
/-- **Frage:** Wie viel Biersteuer steckt in einem Kasten Bier (20 Flaschen zu 0,5 l, Stammwürze 12 Grad Plato), und zahlt eine kleine Brauerei weniger?
    **Antwort:** 2,40 Euro (§ 3 Abs 1 BierStG 2022: 2 Euro je Hektoliter und Grad Plato; 0,1 hl mal 12 Grad mal 2 Euro). Eine kleine unabhängige Brauerei mit
    einer Gesamtjahreserzeugung von 10 000 hl zahlt zunächst ebenfalls 2,40 Euro und bekommt auf Antrag 0,96 Euro erstattet, ihre Steuer beträgt dann 60
    Prozent, also 1,44 Euro (§ 3 Abs 3 Z 1 und Abs 7). Der Antrag ist nur für volle Kalenderjahre zulässig und bis Ablauf des folgenden Kalenderjahres zu
    stellen. Maßgeblich ist der Stammwürzegehalt, nicht der Alkoholgehalt; Bruchteile eines Grades bleiben außer Betracht. -/
theorem frage_kasten_bier :
    inCent (steuerHc 100 10 12) = 240 ∧ inCent (erstattungHc kleineBrauerei true false 10 12) = 96 ∧
    inCent (ermaessigtHc kleineBrauerei true false 10 12) = 144 ∧ ganzeGrad 129 = 12 := by
  decide

open AlkStG.Steuer in
/-- **Frage:** Wie viel Alkoholsteuer steckt in einer Flasche Wodka (0,7 l, 40 % vol), und was ändert sich im Jänner 2027?
    **Antwort:** Bis 31. Dezember 2026 3,36 Euro (§ 2 Abs 1 AlkStG 2022: 1 200 Euro je 100 Liter reinen Alkohol; die Flasche enthält 0,28 l Alkohol),
    ab 1. Jänner 2027 4,37 Euro (1 560 Euro je 100 Liter reinen Alkohol, BGBl. I Nr. 62/2026; genau 4,368 Euro), also 30 Prozent mehr. Maßgeblich ist der
    Zeitpunkt der Steuerentstehung, nicht der Kauf. Zusätzlich fällt Umsatzsteuer an. -/
theorem frage_flasche_wodka :
    inCent (steuerU 2026 .regel 700 400) = 336 ∧ inCent (steuerU 2027 .regel 700 400) = 437 ∧
    regelsatzCent 2027 = regelsatzCent 2026 * 130 / 100 := by
  decide

open BierStG.SchaumweinWein in
/-- **Frage:** Zahle ich Steuer auf Sekt, Wein oder einen aufgespriteten Likörwein?
    **Antwort:** Auf Sekt (Schaumwein) und Wein nicht: Die Schaumweinsteuer und die Weinsteuer betragen 0 Euro je Hektoliter (§ 48 BierStG 2022). Ein
    Dessertwein mit 17 % vol ist Wein, wenn er ohne Anreicherung hergestellt wurde und der Alkohol nur aus der Gärung stammt (§ 47 Abs 4 Z 1 lit b); wird
    Alkohol zugesetzt, ist er nach der Lesart des Modells (Obergrenze 10 % vol in Z 2 auch für die Positionen 2204 und 2205, `SchaumweinWein` Lesart 1) ein
    Zwischenerzeugnis, und dafür gelten 80 Euro je Hektoliter, das sind 60 Cent für eine Flasche zu 0,75 l (§ 45); der Wortlaut lässt auch die Lesart zu, dass
    er Wein bleibt. Eine Alkoholsteuer fällt erst über 22 % vol an. -/
theorem frage_sekt_wein_likoerwein :
    klasse sekt = .schaumwein ∧ klasse stillwein = .wein ∧ klasse dessertwein = .wein ∧
    klasse { dessertwein with nurGaerung := false } = .zwischenerzeugnis ∧
    inCent (steuerMilliCent (klasse { dessertwein with nurGaerung := false }) 750) = 60 ∧
    klasse { dessertwein with zehntelVol := 221 } = .keine := by
  decide

open SchaumwStG.Aufhebung BierStG.SchaumweinWein in
/-- **Frage:** Das RIS führt das Schaumweinsteuergesetz 1995 noch auf. Gilt es?
    **Antwort:** Nein, nur noch für Altfälle: Nach § 48k SchaumwStG 1995 ist es mit Ablauf des 31. Dezember 2021 außer Kraft getreten und gilt weiter nur für
    Zwischenerzeugnisse, deren Steuerschuld davor entstanden ist, und für Schaumwein und Wein, die davor hergestellt, versandt, bezogen, eingeführt oder ausgeführt
    wurden. Die Regeln stehen seit 1. Jänner 2022 im Biersteuergesetz 2022 (Teil 2 und 3); die Sätze sind gleich (Schaumwein und Wein 0 Euro, Zwischenerzeugnisse
    80 Euro je Hektoliter), die Überleitung ändert keinen Betrag. -/
theorem frage_schaumweinsteuergesetz :
    gesetz 20211231 = .schaumwStG1995 ∧ gesetz 20220101 = .bierStG2022 ∧ gesetz 20261207 = .bierStG2022 ∧
    (∀ k, altSatzCentJeHl k = satzCentJeHl k) := by
  refine ⟨by decide, by decide, by decide, ?_⟩
  intro k
  exact saetze_gleich k

open TabStG.Steuer TabMG.Handelsspanne in
/-- **Frage:** Eine Packung Zigaretten (20 Stück) kostet 6,04 Euro. Bleibt dem Trafikanten dann mehr als die Mindestspanne, und wie ist es bei 6,05 Euro?
    **Antwort:** Nein bei 6,04 Euro, Ja bei 6,05 Euro (§ 38 Abs 3, 4 und 7 Z 1 TabMG 1996, Modell: Lesart für Zigaretten der Normallänge, Lieferung im Dezember 2026,
    gewichteter Durchschnittspreis 0,3126 Euro, der Wert der Kundmachung 2026; Abs 7 ersetzt als Lesart die Untergrenze des Abs 5). Bei 6,04 Euro (0,302 Euro je Stück) bekommt ein Tabakfachgeschäft (Spanne 53 Prozent des Nettopreises) wie eine
    Verkaufsstelle (28,75 Prozent) genau den Mindestbetrag je Stück: 0,0369 Euro bzw. 0,020 Euro. Erst ab 6,05 Euro (0,3025 Euro je Stück) kommt mehr heraus.
    Die Grenze liegt im Modell beim Fachgeschäft bei 0,3021 Euro, bei der Verkaufsstelle bei 0,3020 Euro je Stück. -/
theorem frage_spanne_schwelle :
    spanneAusKvp .tabakfachgeschaeft (monat 2026 12) (kvpAusPackung20 604) 3126 = some (369000 * 60000) ∧
    spanneAusKvp .tabakverkaufsstelle (monat 2026 12) (kvpAusPackung20 604) 3126 = some (200000 * 60000) ∧
    spanneAusKvp .tabakfachgeschaeft (monat 2026 12) (kvpAusPackung20 605) 3126 = some 22191100000 ∧
    spanneAusKvp .tabakverkaufsstelle (monat 2026 12) (kvpAusPackung20 605) 3126 = some 12037625000 ∧
    (369000 * 60000 : Int) < 22191100000 ∧ (200000 * 60000 : Int) < 12037625000 := by
  decide

end AustrianLawLean.Fragen.Genussmittelsteuern
