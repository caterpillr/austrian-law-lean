import AustrianLawLean.ErbStG.Altrecht
import AustrianLawLean.StiftEG.Fassungen
import AustrianLawLean.GGG.ErwerbVonTodesWegen
import AustrianLawLean.EStG.GeerbteWohnung
import AustrianLawLean.GGG.ExekutionVerlassenschaft

/-!
# Fragen: Erben und Stiften nach altem Recht, Steuern rund ums Erbe

Beispielfragen an die Module von AP 94. Die Antworten gelten im Modell (siehe Dateikopf der
Module). Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.ErbeUndStiften

/-! ## Erben und Stiften -/

open ErbStG.Altrecht in
/-- **Frage:** Mein Onkel ist am 10. Mai 2007 gestorben; ich, seine Nichte, erbe eine Wohnung (dreifacher
    Einheitswert 24 000 Euro), 60 000 Euro Geld, 3 000 Euro Hausrat und Wertpapiere für 150 000 Euro, abzugsfähig
    sind 6 000 Euro Kosten. Fiel damals Erbschaftssteuer an?
    **Antwort:** Ja, 19 824 Euro: Steuerklasse IV (Nichte), steuerpflichtiger Erwerb 79 540 Euro (Hausrat nur bis
    1 460 Euro frei, die Wertpapiere nach § 15 Abs 1 Z 17 ErbStG 1955 steuerfrei), nach dem Freibetrag von 440
    Euro der Tarif mit 18 984 Euro, dazu 3,5 vH vom Grundstückswert (840 Euro), § 8 Abs 4 lit b. -/
theorem frage_onkel_2007 :
    beurteile nichteErbt (.tod ⟨2007, 5, 10⟩) = .steuer 1982400 := by
  decide

open ErbStG.Altrecht in
/-- **Frage:** Fällt Erbschaftssteuer an, wenn der Erblasser am 1. August 2008 gestorben ist?
    **Antwort:** Nein. Der VfGH hat § 1 Abs 1 Z 1 ErbStG 1955 mit Ablauf des 31. Juli 2008 aufgehoben (G54/06 ua);
    für Erwerbe, deren Steuerschuld nach dem 31. Juli 2008 entsteht, gibt es keine Erbschaftssteuer. Der
    Anlassfall der Aufhebung ist ausgenommen (dann ist das Gesetz nicht mehr anzuwenden). -/
theorem frage_tod_august_2008 :
    beurteile nichteErbt (.tod ⟨2008, 8, 1⟩) = .nachNeuemRecht .aufgehoben := by
  decide

open ErbStG.Altrecht in
/-- **Frage:** Der Erblasser starb 2007; mein Pflichtteil wurde aber erst am 1. September 2008 geltend gemacht.
    Fällt noch Erbschaftssteuer an?
    **Antwort:** Nein, im Modell nicht: Die Steuerschuld entsteht beim Pflichtteil mit der Geltendmachung
    (§ 12 Abs 1 Z 1 lit b ErbStG 1955), also nach dem 31. Juli 2008. Das folgt aus dem Wortlaut und der
    Fristsetzung des VfGH; eine Entscheidung zu dieser Konstellation wurde nicht gefunden. -/
theorem frage_pflichtteil_spaet :
    beurteile { verhaeltnis := .kind, sonstigesCent := 10000000 }
      (.pflichtteilGeltendGemacht ⟨2008, 9, 1⟩) = .nachNeuemRecht .aufgehoben := by
  decide

open StiftEG.Fassungen in
/-- **Frage:** Zahlte man früher Stiftungseingangssteuer auf ein Grundstück, das man 2010 in eine Privatstiftung
    einbrachte (Wert 800 000 Euro)?
    **Antwort:** Ja, 48 000 Euro: 2,5 vH nach § 2 Abs 1 StiftEG und dazu 3,5 vH Zuschlag auf inländische
    Grundstücke nach § 2 Abs 2. Der Zuschlag ist mit Ablauf des 31. Dezember 2011 außer Kraft getreten (§ 5 Z 4),
    ab 2012 sind Grundstücke steuerfrei (§ 1 Abs 6 Z 5): Bei Einbringung 2013 fällt keine
    Stiftungseingangssteuer an (Grunderwerbsteuer schon). -/
theorem frage_grundstueck_stiftung :
    steuerAm ⟨2010, 5, 1⟩ 0 80000000 false = some 4800000 ∧
    steuerAm ⟨2013, 5, 1⟩ 0 80000000 false = some 0 := by
  decide

open GGG.ErwerbVonTodesWegen in
/-- **Frage:** Ich erbe von meinem Vater ein Haus (Wert 300 000 Euro, dreifacher Einheitswert 60 000 Euro) durch
    Einantwortung. Das Grundbuchsgesuch stellt die Ermäßigung nach § 26a GGG nicht an die Spitze; erst in der
    Vorstellung verlange ich sie. Bekomme ich sie, wenn der Zahlungsauftrag zur Eintragung vom 10. März 2021 stammt?
    **Antwort:** Nein, 3 300 Euro statt 660 Euro: Bis 30. April 2022 musste die Ermäßigung „eingangs der
    Eingabe“ verlangt werden (VwGH Ra 2024/16/0006, RS: in der Vorstellung verspätet). Bei Eintragung ab 1. Mai
    2022 gilt die Fassung, die die Vorstellung als spätesten Zeitpunkt nennt (Art VI Z 74); zu ihr gibt es keine
    Entscheidung. -/
theorem frage_vorstellung_2021 :
    gebuehr { verhaeltnis := .geradeLinie, geltend := .erstInVorstellung, eintragung := ⟨2021, 3, 10⟩,
              wertCent := 30000000, dreifacherEinheitswertCent := 6000000 } = 330000 := by
  decide

open EStG.GeerbteWohnung in
/-- **Frage:** Ich erbe von meiner Mutter, die die Wohnung 20 Jahre besaß, wohne zwölf Monate dort, gebe den
    Hauptwohnsitz auf und verkaufe am 31. März 2012. Bin ich von der Immobilienertragsteuer befreit?
    **Antwort:** Ja. Bis 31. 3. 2012 galt bei Erwerb von Todes wegen: „für die Fristenberechnung die Besitzzeiten
    zusammenzurechnen“ (§ 30 Abs 2 Z 1, Fassung `NOR40124303`). Für Verkäufe ab 1. April 2012 fehlt dieser Satz;
    ob die Besitzzeit der Mutter dann noch zählt, ist offen (keine Entscheidung gefunden, `EStG/GeerbteWohnung`). -/
theorem frage_besitzzeit_alt :
    beurteile .nurErbe { veraeusserung := ⟨2012, 3, 31⟩, erblasserBesitzMonate := 240,
                         erbeDurchgehendSeitErbfall := true, erbeMonateSeitErbfall := 12,
                         erbeLaengsterIn10Jahren := 12, aufgegeben := true } = .befreit .altesRecht := by
  decide

open GGG.ExekutionVerlassenschaft in
/-- **Frage:** Senken Pflichtteile und Vermächtnisse die Gerichtsgebühr für die Verlassenschaft?
    **Antwort:** Nein. Gerechnet wird mit dem reinen Wert des Vermögens am Todestag, und davon werden Pflichtteile, Vermächtnisse und die Kosten der Abhandlung nicht abgezogen. Wenn Sie die Gebühr zahlen, können Sie von den anderen den Teil verlangen, der auf ihr Vermögen entfällt. Das geht nicht, wenn Ihnen der Verstorbene die Gebühr auferlegt hat. -/
theorem frage_gebuehr_pflichtteil :
    reinerWert ⟨10000000, 1000000, 2000000, 3000000, 0, 0⟩ = reinerWert ⟨10000000, 1000000, 0, 0, 0, 0⟩ ∧
    ersatzforderung .erbe 90000 1 3 false = some 30000 ∧ ersatzforderung .erbe 90000 1 3 true = some 0 := by
  decide

end AustrianLawLean.Fragen.ErbeUndStiften
