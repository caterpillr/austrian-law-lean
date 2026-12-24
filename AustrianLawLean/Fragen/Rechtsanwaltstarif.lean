import AustrianLawLean.RATG.Tarif
import AustrianLawLean.RATG.Bemessungsgrundlage
import AustrianLawLean.RATG.Geltung
import AustrianLawLean.RATG.Zuschlaege
import AustrianLawLean.AussStrG.Unterhaltsverfahren

/-!
# Fragen: Rechtsanwaltstarif

Beispielfragen zum Rechtsanwaltstarifgesetz (§§ 2, 9, 10 und 15 RATG, § 101 AußStrG), Stand 24. Dezember 2026.
Die Antworten gelten im Modell (siehe Dateiköpfe der Module). Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Rechtsanwaltstarif

/-! ## Störung durch ein Auto -/

open RATG.Tarif in
/-- **Frage:** Ein Nachbar parkt mit seinem Auto dauernd auf meiner Einfahrt, und ich klage auf Besitzstörung. Er erkennt
    in der ersten Tagsatzung sofort an, noch bevor der Richter den Sachverhalt erörtert. Wird der Streitwert dann mit
    40 Euro bewertet?
    **Antwort:** Ja, nach § 10 Z 1a RATG (40 Euro) ist die Klage bewertet, weil die störende Handlung mittels eines
    Kraftfahrzeugs erfolgt und das Verfahren vor der Erörterung mit einem Anerkenntnisurteil oder einem Anerkenntnisendbeschluss endet. -/
theorem frage_anerkenntnis_fruh :
    bewertung ⟨true, true, true⟩ = some 4000 := by decide

open RATG.Tarif in
/-- **Frage:** Wie vorher, aber der Nachbar bestreitet die Störung, und der Fall wird erörtert. Bleibt es bei
    40 Euro?
    **Antwort:** Nein, dann gilt die Besitzstörungsklage nach § 10 Z 1 RATG mit 800 Euro, weil das Frühende fehlt. -/
theorem frage_streitig_800 :
    bewertung ⟨true, true, false⟩ = some 80000 := by decide

/-! ## Zeitliche Geltung -/

open RATG.Tarif in
/-- **Frage:** Ich klage am 1. Februar 2031. Ordnet § 26a Abs 8 Z 1 RATG für meine Klage die Anwendung der Fassung an,
    die 40 Euro für Kraftfahrzeug-Fälle vorsieht?
    **Antwort:** Nein, § 26a Abs 8 Z 1 RATG ordnet die Anwendung der Fassung BGBl. I Nr. 112/2025 nur für Klagen an, die
    nach dem 31. Dezember 2025 und vor dem 1. Jänner 2031 eingebracht werden. Welche Fassung dann gilt (die Fassung bleibt
    nach § 26a Abs 8 Z 2 bis Ende 2033 in Kraft), sagt das Modell nicht (siehe Dateikopf). -/
theorem frage_nach_2030 :
    fassung112Anwendbar ⟨2031, 2, 1⟩ = false := by decide

/-! ## Was kostet der Anwalt? -/

open RATG.Bemessungsgrundlage AussStrG.Unterhaltsverfahren in
/-- **Frage:** Ich beantrage für mein minderjähriges Kind 400 Euro Unterhalt im Monat, ohne Ende. Von welchem Betrag werden die
    Anwaltskosten berechnet, und zahlt sie der andere Elternteil?
    **Antwort:** Von einer Jahresleistung, also 4 800 Euro (§ 9 Abs 3 RATG; bei Versorgungsrenten wäre es das Dreifache). Das ist
    nur die Grundlage der Berechnung, nicht das Honorar. Unterhalt verlangt man nicht mit einer Klage, sondern mit einem Antrag beim
    Bezirksgericht (§§ 104a und 114 Abs 1 JN). Den Antrag können Sie auch ohne Anwalt stellen; nur wer sich vertreten lässt, braucht über
    5 000 Euro Streitwert einen Anwalt (§ 101 Abs 1 AußStrG). Die eigenen Anwaltskosten ersetzt Ihnen der andere Elternteil
    nicht (§ 101 Abs 2 AußStrG). -/
theorem frage_kindesunterhalt_grundlage :
    bewertung9 .kindesunterhalt (.neu (12 * 40000)) .unbefristet = .wert 480000 ∧
      kostenersatz101 ⟨2026, 12, 24⟩ true ⟨2018, 5, 1⟩ ⟨2026, 12, 24⟩ = some .ausgeschlossen := by decide

open RATG.Geltung in
/-- **Frage:** Ich habe mit meinem Anwalt 5 000 Euro vereinbart, der Tarif ergäbe 3 000 Euro. Ich gewinne. Zahlt der Gegner die
    5 000 Euro?
    **Antwort:** Nein. Wenn die Vereinbarung wirksam ist, schulden Sie Ihrem Anwalt 5 000 Euro (§ 2 Abs 1 RATG), der Gegner ersetzt
    aber höchstens den Tarif. Mindestens die 2 000 Euro Unterschied tragen Sie selbst. Ob und in welcher Höhe der Gegner überhaupt ersetzt, hängt
    vom Ausgang ab. -/
theorem frage_vereinbarung_und_gegner :
    entgelt .parteiUndAnwalt (some ⟨500000, .ja⟩) 300000 = .vereinbart 500000 ∧
      entgelt .kostenGegenGegner (some ⟨500000, .ja⟩) 300000 = .tarif 300000 := by decide

open RATG.Zuschlaege in
/-- **Frage:** Ich und zwei weitere Personen werden gemeinsam geklagt, ein Anwalt vertritt uns alle drei. Wird es teurer?
    **Antwort:** Nach dem Tarif ja: Der Anwalt bekommt um 15 Prozent mehr (§ 15 RATG), auf Verdienst samt Einheitssatz. Haben Sie
    etwas anderes vereinbart, gilt die Vereinbarung. Sind das zum Beispiel
    1 600 Euro, kommen 240 Euro dazu. Die Umsatzsteuer und Barauslagen sind hier nicht gerechnet. -/
theorem frage_drei_beklagte :
    zuschlagProzent 3 1 = some 15 ∧ streitgenossenzuschlag 3 1 100000 60000 false = .betrag 24000 := by decide +kernel

end AustrianLawLean.Fragen.Rechtsanwaltstarif
