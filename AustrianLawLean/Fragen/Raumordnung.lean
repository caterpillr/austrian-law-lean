import AustrianLawLean.Raumordnung.Zulaessigkeit
import AustrianLawLean.Raumordnung.Befristung
import AustrianLawLean.Raumordnung.Vorbehalt
import AustrianLawLean.Raumordnung.Mobilisierung

/-!
# Fragen: Raumordnung und Flächenwidmung

Beispielfragen an die Module von AP 137 (`Raumordnung.Zulaessigkeit`, `Raumordnung.Befristung`,
`Raumordnung.Vorbehalt`, `Raumordnung.Mobilisierung`). Die Antworten gelten im Modell (siehe Dateikopf der
Module). Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Raumordnung

open AustrianLawLean.Grundlagen AustrianLawLean.Grundlagen.Bauen

/-! ## Widmung und Bauen -/

open AustrianLawLean.Raumordnung.Zulaessigkeit in
/-- **Frage:** Mein Grundstück in Oberösterreich ist als Grünland gewidmet. Darf ich dort ein Wohnhaus errichten (das nicht zu einem land- oder forstwirtschaftlichen Betrieb gehört)?
    **Antwort:** Nein, die Widmung Grünland passt nicht zu einem solchen Wohnhaus (im Grünland dürfen nur Bauwerke errichtet werden, die nötig sind, es bestimmungsgemäß zu nutzen, § 30 Abs 5 Oö. ROG 1994); das Modell antwortet mit Verbot
    (`Pruefung.widerspruch`), nicht mit einem Bewilligungsverfahren. In Oberösterreich ist ein Antrag, bei dem sich schon aus dem Antrag oder dem Bauplan der Widerspruch zum Flächenwidmungsplan ergibt, ohne Durchführung einer Bauverhandlung abzuweisen (§ 30 Abs 6 Oö. Bauordnung 1994, siehe Dateikopf `Raumordnung.Zulaessigkeit`). Der Weg zum Bauland
    führt über eine Änderung des Flächenwidmungsplanes durch die Gemeinde, nicht über den Bauantrag. -/
theorem frage_gruenland_wohnhaus :
    antwort .oberoesterreich wohnhausAufGruenland (.gartenhaus (qm 10) 250 300 true) Lage.hausgarten =
      .verboten .widerspruch := by
  decide

/-! ## Befristung -/

open AustrianLawLean.Raumordnung.Befristung in
/-- **Frage:** Meine Gemeinde in Niederösterreich hat bei der Erstwidmung meines Grundstücks als Bauland eine Befristung auf acht Jahre festgelegt.
    Ist das zulässig? **Antwort:** Nein, nach § 17 Abs 2 NÖ Raumordnungsgesetz 2014 darf die Befristung „maximal sieben Jahre“ betragen; acht Jahre sind zu lang, sieben noch zulässig.
    Eine einmalige Verlängerung um höchstens drei Jahre ist nur auf Anregung des Grundeigentümers möglich und nur, wenn der rechtzeitige Baubeginn aus nicht von ihm zu vertretenden Gründen nicht möglich oder unzumutbar war. -/
theorem frage_noe_befristung_acht_jahre :
    (regel .niederoesterreich).map (·.dauer.zulaessig 8) = some false ∧
    (regel .niederoesterreich).map (·.dauer.zulaessig 7) = some true := by
  decide

/-! ## Vorbehaltsfläche -/

open AustrianLawLean.Raumordnung.Vorbehalt in
/-- **Frage:** Meine Grundfläche in Tirol ist seit dem 1. März 2020 als Vorbehaltsfläche für den Gemeinbedarf gewidmet. Ich habe am 2. März 2023 die Einlösung verlangt,
    und die Gemeinde hat bis zum 3. März 2024 weder zugestimmt noch den Vorbehalt aufgehoben. Gilt die Zustimmung der Gemeinde zur Einlösung als gegeben? **Antwort:** Ja, in Tirol gilt die Zustimmung der Gemeinde nach einem Jahr
    ohne Vereinbarung und ohne Aufhebung als gegeben (§ 52 Abs 5 Tiroler Raumordnungsgesetz 2022); in Oberösterreich würde der Vorbehalt dagegen nach zwei Jahren aufzuheben sein (`aufhebungPflicht`), nicht als Einlösung gelten.
    Am 1. März 2023 hätte ich noch nicht verlangen dürfen (Wartefrist von drei Jahren). Die Höhe der Vergütung ist damit noch nicht geklärt; sie wird vereinbart oder festgesetzt (im Modell nicht gerechnet). -/
theorem frage_tirol_schweigen :
    einloesung .tirol ⟨2020, 3, 1⟩ ⟨2023, 3, 2⟩ ⟨2024, 3, 3⟩ .keine = some (.abgelaufen .zustimmungGilt) ∧
    einloesung .tirol ⟨2020, 3, 1⟩ ⟨2023, 3, 1⟩ ⟨2024, 3, 3⟩ .keine = some .zuFrueh ∧
    (einloesungsRegel .oberoesterreich).map (·.folge) = some .aufhebungPflicht := by
  decide

/-! ## Abgaben für unbebautes Bauland -/

open AustrianLawLean.Raumordnung.Mobilisierung in
/-- **Frage:** Mein unbebautes Baulandgrundstück in einer sonstigen Gemeinde des Salzburger Flachgaus (Tarif 3) hat 480 m² und ist seit zehn Jahren (120 Monaten) als Bauland gewidmet, nicht befristet.
    Muss ich für 2026 den Infrastruktur-Bereitstellungsbeitrag zahlen? **Antwort:** Nein, bis 500 m² (nach Abzug eines Eigenbedarfs) fällt in Salzburg keine Abgabe an (§ 77b Abs 5 Salzburger Raumordnungsgesetz 2009).
    Bei 501 m² im Tarif 3 wären es 1.120 Euro im Jahr (112.000 Cent): Die Stufe ab 501 m² ist der erste Betrag der Tabelle. -/
theorem frage_sbg_480_m2 :
    sbg ⟨.t3, 480, 0, 120, 12, false, false⟩ = .keinGegenstand .unterGrenze ∧
    sbg ⟨.t3, 501, 0, 120, 12, false, false⟩ = .betrag 112000 := by
  decide

open AustrianLawLean.Raumordnung.Mobilisierung in
/-- **Frage:** Ich bin 40 und besitze im Burgenland ein unbebautes, nicht befristetes Baulandgrundstück mit 1.500 m², dessen Widmung vor zehn Jahren (120 Monaten) festgelegt wurde.
    Muss ich die Baulandmobilisierungsabgabe zahlen? **Antwort:** Nein, solange Sie das 45. Lebensjahr nicht vollendet haben, besteht für ein Baulandgrundstück bis 2.300 m² kein Abgabenanspruch (§ 24a Abs 2 Z 9 lit. a Burgenländisches Raumplanungsgesetz 2019;
    pro Person nur ein Grundstück). Wären Sie 45 oder älter, wären das bei 100 Euro Quadratmeterpreis 3.000 Euro im Jahr (2 % von 150.000 Euro; der Preis ist hier angenommen, die Verordnung wurde im RIS nicht gefunden). -/
theorem frage_bgld_unter_45 :
    bgld ⟨1500, true, 10000, none, 120, 12, false, false, true, false⟩ = .keinGegenstand .ausnahmeZ9 ∧
    bgld ⟨1500, true, 10000, none, 120, 12, false, false, false, false⟩ = .betrag 300000 := by
  decide

end AustrianLawLean.Fragen.Raumordnung
