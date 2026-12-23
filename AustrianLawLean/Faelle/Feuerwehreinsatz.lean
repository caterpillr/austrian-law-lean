import AustrianLawLean.WrFwG.Mitglieder
import AustrianLawLean.WrFwG.Betrieb
import AustrianLawLean.TirLFG.Mitglieder
import AustrianLawLean.TirLFG.Kosten
import AustrianLawLean.SbgFwG.Mitglieder
import AustrianLawLean.SbgFwG.Kosten
import AustrianLawLean.BgldFwG.Mitglieder
import AustrianLawLean.BgldFwG.Kosten

/-!
# Fall 6.30: Zwei Beitrittswillige und ein Keller nach dem Unwetter in vier Ländern (fiktiver Fall)

**Dieser Fall ist erfunden.** Personen und Zahlen sind angenommen; es gibt keine Aktenzahl und keinen Bescheid dazu. Er stellt dieselben Tatsachen an die Feuerwehrgesetze von Wien, Tirol, Salzburg und dem Burgenland (je Gesetz die
Module `WrFwG`, `TirLFG`, `SbgFwG`, `BgldFwG`) und zeigt, wo die Länder Verschiedenes regeln.

## Sachverhalt

Person A ist am 15. Juni 2010 geboren und möchte am 13. Dezember 2026 einer Freiwilligen Feuerwehr beitreten. Person B ist am 1. Juni 1962 geboren und möchte dasselbe. Beide wohnen im Gebiet der Feuerwehr; keine Verurteilung, Eignung
und Leumund sind offen. Nach einem Unwetter steht in einem Keller Wasser; die Feuerwehr hat die unmittelbare Gefahr schon beseitigt und pumpt Stunden danach auf Wunsch der Hausbesitzerin den Keller aus. Eine Nachbarfeuerwehr in
25 Straßenkilometern Entfernung von der Gemeindegrenze wird um Hilfe gebeten.

Dürfen A und B beitreten, und wo? Wer zahlt das Auspumpen? Muss die Feuerwehr in 25 Kilometern Entfernung unentgeltlich kommen?

## Was der Fall zeigt

* **Mindestalter (`person_a_alter`):** Person A ist am Stichtag 16 Jahre alt. Das Mindestalter für den aktiven Dienst ist in Salzburg 15, im Burgenland 16, in Wien 17; A ist minderjährig und braucht im Burgenland (§ 41 Abs 2) wie in Wien die Zustimmung
  der gesetzlichen Vertretung (`WrFwG.Mitglieder.minderjaehrige_brauchen_zustimmung`): Die Altersvoraussetzung ist in Salzburg und im Burgenland erfüllt, in Wien nicht.
* **Höchstalter (`person_b_alter`):** Person B ist am Stichtag 64 Jahre alt. In Wien liegt sie über dem Höchstalter von 50 Jahren der Aufnahme, in Salzburg (Vollendung des 70. Lebensjahres) und im Burgenland (Übertritt in den Reservestand mit Ablauf des Monats nach der Vollendung des 70. Lebensjahres; B ist am Monatsersten geboren, daher je nach Lesart der Vollendung am 30. Juni oder am 31. Juli 2032, `person_b_alter`) ist sie
  aktiv geeignet; in Tirol endet der aktive Dienst mit dem Jahr, in dem das 65. Lebensjahr vollendet wird, also Ende 2027.
* **Kosten des Auspumpens (`keller_kosten`):** Im Burgenland sind bei Elementarereignissen nur die Erstmaßnahmen kostenfrei; das spätere Auspumpen ist Tätigkeit im Interesse der Hausbesitzerin, alle Kosten sind zu ersetzen (§ 64 Abs 1 Bgld. FwG 2019).
  In Tirol sind Einsätze bei Elementarereignissen kostenfrei (§ 26 Abs 3 LFG 2001); dass das spätere Auspumpen noch darunter fällt, ist als **Anwendung** angenommen. In Wien ist die Hilfeleistung bei Bränden und ‚anderen öffentlichen Notständen‘ kostenlos (§ 15 Abs 2 W-FWG); ob ein Unwetter, das einen Keller flutet, ein öffentlicher Notstand ist, ist
  hier als **Anwendung** angenommen (nach VwGH 83/05/0009 nur bei Gemeingefahr, etwa bei einer Überschwemmung, nicht bei einem einzelnen Keller ohne sie).
* **Hilfe über die Gemeindegrenze (`hilfe_25_km`):** In Tirol besteht die unentgeltliche Pflicht nur bis 20 Kilometer, es sei denn, die Landesregierung hat für die Feuerwehr bis zu 30 Kilometer angeordnet; in Salzburg gilt die Pflicht bis 30 Kilometer. Bei 25 Kilometern also
  Salzburg ja, Tirol nur bei Anordnung.

## Verwendete Normen

RIS, geltende Fassung am 13. Dezember 2026. Der Wortlaut steht in den importierten Modulen: Wien §§ 5, 12, 15; Tirol §§ 17, 23, 26; Salzburg §§ 7, 34; Burgenland §§ 41, 64.

## Nicht modelliert

* Alle übrigen Voraussetzungen der Aufnahme (Eignung, Leumund, Verfahren), die Frage, ob die Feuerwehr das Auspumpen als Hilfeleistung nach dem jeweiligen Gesetz überhaupt vornimmt, Tarif und Betrag der Kosten, Ermessen der Behörden.
* Kein Praxisfall: Sachverhalt und Zahlen sind erfunden. Die Köpfe der Module nennen die Rechtsprechung, soweit welche gefunden wurde.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Fall 6.30: Feuerwehrgesetze Wien, Tirol, Salzburg, Burgenland im Vergleich | `person_a_alter`, `keller_kosten`, `hilfe_25_km`

namespace AustrianLawLean.Faelle.Feuerwehreinsatz

open AustrianLawLean.Grundlagen

/-- **Frage:** Ist Person A (geboren am 15. Juni 2010) am 13. Dezember 2026 alt genug für den aktiven Dienst? **Antwort:** In Salzburg (15 Jahre) und im Burgenland (16 Jahre) ja, in Wien (17 Jahre) nein. -/
theorem person_a_alter :
    SbgFwG.Mitglieder.aktivalterErfuellt ⟨2010, 6, 15⟩ ⟨2026, 12, 13⟩ = .ja ∧
    BgldFwG.Mitglieder.aktivalterErfuellt ⟨2010, 6, 15⟩ ⟨2026, 12, 13⟩ = .ja ∧
    WrFwG.Mitglieder.aufnahmealterErfuellt ⟨2010, 6, 15⟩ ⟨2026, 12, 13⟩ = false := by
  decide

/-- **Frage:** Kann Person B (geboren am 1. Juni 1962) am 13. Dezember 2026 beitreten? **Antwort:** Nicht in Wien (Höchstalter 50), wohl in Salzburg und im Burgenland (dort bis zum Reservestand, je nach Lesart der Vollendung mit 30. Juni oder 31. Juli 2032);
    in Tirol ist der aktive Dienst bis Ende 2027 möglich. -/
theorem person_b_alter :
    WrFwG.Mitglieder.aufnahmealterErfuellt ⟨1962, 6, 1⟩ ⟨2026, 12, 13⟩ = false ∧
    SbgFwG.Mitglieder.aktivalterErfuellt ⟨1962, 6, 1⟩ ⟨2026, 12, 13⟩ = .ja ∧
    BgldFwG.Mitglieder.aktivalterErfuellt ⟨1962, 6, 1⟩ ⟨2026, 12, 13⟩ = .ja ∧
    BgldFwG.Mitglieder.reserveUebertrittMit .ablaufVortag ⟨1962, 6, 1⟩ = ⟨2032, 6, 30⟩ ∧
    BgldFwG.Mitglieder.reserveUebertrittMit .geburtstag ⟨1962, 6, 1⟩ = ⟨2032, 7, 31⟩ ∧
    TirLFG.Mitglieder.imAktivdienst ⟨1962, 6, 1⟩ ⟨2026, 12, 13⟩ = .ja ∧
    TirLFG.Mitglieder.imAktivdienst ⟨1962, 6, 1⟩ ⟨2028, 1, 1⟩ = .nein := by
  decide +kernel

/-- **Frage:** Wer zahlt das Auspumpen eines Kellers nach dem Unwetter, nachdem die unmittelbare Gefahr beseitigt ist? **Antwort:** Offen für Tirol und Wien, im Burgenland die Hausbesitzerin (alle Kosten). Rechnet man das Auspumpen in Tirol noch den
    Elementarereignissen und in Wien einem anderen öffentlichen Notstand zu, ist es dort kostenfrei (beides **Anwendung**); sonst ist es in Tirol zu ersetzen und
    kann in Wien eine Gebühr auslösen. Im Burgenland ist angenommen, dass das Auspumpen keine Erstmaßnahme mehr ist. -/
theorem keller_kosten :
    BgldFwG.Kosten.Anlass.elementarWeitere.kostenfolge = .alle ∧
    TirLFG.Kosten.Anlass.elementarereignis.kostenersatz = false ∧
    WrFwG.Betrieb.Hilfeleistung.kosten .andererNotstand = .kostenlos ∧
    TirLFG.Kosten.Anlass.sonstigesInteresse.kostenersatz = true ∧
    WrFwG.Betrieb.Hilfeleistung.kosten .sonstige = .gebuehrMoeglich := by
  decide

/-- **Frage:** Muss die Feuerwehr in 25 Straßenkilometern Entfernung unentgeltlich helfen? **Antwort:** In Salzburg ja (bis 30 km); in Tirol nur, wenn die Landesregierung für diese Feuerwehr eine Entfernung bis 30 km angeordnet hat (sonst bis 20 km);
    bei gefährdetem Schutz der eigenen Gemeinde in keinem der beiden Länder. -/
theorem hilfe_25_km :
    SbgFwG.Kosten.pflichtUnentgeltlich 25 .nein = .ja ∧
    TirLFG.Kosten.unentgeltlichePflicht 25 none .nein = .nein ∧ TirLFG.Kosten.unentgeltlichePflicht 25 (some 30) .nein = .ja ∧
    SbgFwG.Kosten.pflichtUnentgeltlich 25 .ja = .nein ∧ TirLFG.Kosten.unentgeltlichePflicht 25 (some 30) .ja = .nein := by
  decide

end AustrianLawLean.Faelle.Feuerwehreinsatz
