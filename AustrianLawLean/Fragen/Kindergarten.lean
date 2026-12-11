import AustrianLawLean.NOeKGG.Anschluss

/-!
# Fragen: Kindergarten

Beispielfragen an die Module von AP 65 (Verpflichtendes Kindergartenjahr nach dem NÖ Kindergartengesetz
2006 und die Vereinbarung nach Art. 15a B-VG). Die Antworten gelten im Modell (siehe Dateikopf der
Module). Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Kindergarten

/-! ## Kindergartenpflicht in Niederösterreich -/

open NOeKGG.Pflichtjahr in
/-- **Frage:** Unsere Tochter ist am 15. März 2021 geboren, wir wohnen mit Hauptwohnsitz in
    Niederösterreich. Müssen wir sie im Kindergartenjahr 2026/27 in den Kindergarten schicken?
    **Antwort:** Ja, sie hat bis zum 1. September 2026 den fünften Geburtstag und ist 2026 noch nicht
    schulpflichtig (die Schulpflicht beginnt am 1. September 2027), das Kindergartenjahr ist also ihr
    verpflichtendes Jahr nach § 19a NÖ KG 2006 (außer bei einer der vier Ausnahmen). **Annahme:** Keine Gefährdung anderer Kinder
    und keine unzumutbare Störung (Ausnahme Z 3, eine Wertung): `gefaehrdung := .nein`; offen ließe sie den Status offen. -/
theorem tochter_marz_2021 :
    status { geb := ⟨2021, 3, 15⟩, gefaehrdung := .nein } 2026 = .verpflichtet ∧
    schulbeginnJahr ⟨2021, 3, 15⟩ = 2027 := by
  decide

open NOeKGG.Pflichtjahr in
/-- **Frage:** Unser Sohn ist am 2. September 2021 geboren, wir wohnen in Niederösterreich. Ist er
    schon im Kindergartenjahr 2026/27 zum Kindergartenbesuch verpflichtet?
    **Antwort:** Nein, den fünften Geburtstag hat er erst am 2. September 2026, also nach dem
    1. September; verpflichtet ist er erst im Kindergartenjahr 2027/28, dem Jahr vor Schulbeginn. **Annahme:** Keine Gefährdung
    und keine unzumutbare Störung (Ausnahme Z 3, eine Wertung): `gefaehrdung := .nein`. -/
theorem sohn_2_september :
    status { geb := ⟨2021, 9, 2⟩, gefaehrdung := .nein } 2026 = .nochNichtImPflichtalter ∧
    status { geb := ⟨2021, 9, 2⟩, gefaehrdung := .nein } 2027 = .verpflichtet := by
  decide

open NOeKGG.Anschluss in
/-- **Frage:** Gilt für ein Kind, das genau am 1. September 2021 geboren ist, in Niederösterreich
    dieselbe Besuchspflicht wie nach der Vereinbarung zwischen Bund und Ländern?
    **Antwort:** Ja (nach der Lesart des Modells): Wer am 1. September fünf wird, hat das fünfte
    Lebensjahr mit Ablauf des 31. August vollendet und fällt unter „bis zum 31. August“ der
    Vereinbarung wie unter „bis inklusive 1. September“ des NÖ Gesetzes; das Kind ist ab 2026
    verpflichtet, die Schulpflicht beginnt 2027. Liest man „bis zum 31. August vollendet“ streng am
    Tag des 31. August, wäre es nach der Vereinbarung erst 2027 verpflichtet. -/
theorem kind_am_1_september :
    NOeKGG.Pflichtjahr.ersterPflichtjahr ⟨2021, 9, 1⟩ = 2026 ∧
    vereinbarungErsterJahr ⟨2021, 9, 1⟩ = 2026 ∧
    NOeKGG.Pflichtjahr.schulbeginnJahr ⟨2021, 9, 1⟩ = 2027 := by
  decide

/-! ## Ausmaß, Fernbleiben und Kosten -/

open NOeKGG.Besuch in
/-- **Frage:** Unser Kind im Pflichtjahr ist Montag bis Donnerstag jeweils nur während der
    Bildungszeit (vier Stunden täglich) im Kindergarten. Reicht das für die Pflicht?
    **Antwort:** Nein, das sind vier Tage mit 16 Stunden; verlangt sind mindestens vier Tage und
    mindestens 20 Stunden pro Woche (§ 19a Abs 5). Mit der Bildungszeit allein wäre es erst an fünf
    Tagen genug. -/
theorem vier_tage_bildungszeit :
    ausmassErfuellt 4 (bildungszeitStunden 4) = false ∧
    ausmassErfuellt 5 (bildungszeitStunden 5) = true := by
  decide

open NOeKGG.Besuch in
/-- **Frage:** Dürfen wir unser Kind im Pflichtjahr für sechs Wochen im Sommer aus dem Kindergarten
    nehmen, um zu verreisen, und die Leitung vorher informieren?
    **Antwort:** Nein, urlaubsbedingtes Fernbleiben ist nur bis zu fünf Wochen während der
    kindergartenpflichtigen Zeit gerechtfertigt (§ 19a Abs 6); bei fünf Wochen und Benachrichtigung
    wäre es zulässig. -/
theorem urlaub_sechs_wochen :
    verstoss { grund := .urlaub, urlaubswochen := 6 } = true ∧
    verstoss { grund := .urlaub, urlaubswochen := 5 } = false := by
  decide

open NOeKGG.Besuch in
/-- **Frage:** Unser Kind kommt Montag bis Freitag von 8.00 bis 13.00 Uhr. Müssen wir dafür
    Kindergartenbeitrag zahlen?
    **Antwort:** Nein, der Besuch ist Montag bis Freitag zwischen 7.00 und 13.00 Uhr kostenlos
    (§ 25 Abs 1 NÖ KG 2006, nicht nur im Pflichtjahr); für Anwesenheit davor oder danach (etwa bis
    15.00 Uhr) wird ein Beitrag eingehoben. -/
theorem kostenlos_bis_13_uhr :
    beitragsStundenWoche false
      [⟨.mo, 8, 13⟩, ⟨.di, 8, 13⟩, ⟨.mi, 8, 13⟩, ⟨.do, 8, 13⟩, ⟨.fr, 8, 13⟩] = 0 ∧
    beitragsStundenWoche false
      [⟨.mo, 8, 15⟩, ⟨.di, 8, 15⟩, ⟨.mi, 8, 15⟩, ⟨.do, 8, 15⟩, ⟨.fr, 8, 15⟩] = 10 := by
  decide

/-! ## Strafe -/

open NOeKGG.Strafe NOeKGG.Besuch NOeKGG.Pflichtjahr in
/-- **Frage:** Wir wollen unser Kind im verpflichtenden Kindergartenjahr zu Hause betreuen, haben
    das aber nirgends angezeigt. Kann das eine Verwaltungsstrafe nach sich ziehen?
    **Antwort:** Ja, bei häuslicher Erziehung ist die Anzeige bei der Landesregierung bis spätestens
    November vor Beginn des Pflichtjahres vorgeschrieben (§ 19a Abs 8); ein Verstoß ist nach § 37
    Abs 2 NÖ KG 2006 eine Verwaltungsübertretung (Geldstrafe bis 2.500 Euro). Mit rechtzeitiger
    Anzeige und ohne Sprachförderbedarf liegt keine Verletzung vor. -/
theorem haeuslich_ohne_anzeige :
    beurteile true { erfuellung := some .haeuslichOderTagesmutter }
      = .verwaltungsuebertretung [.p19a 8] ∧
    beurteile true { erfuellung := some .haeuslichOderTagesmutter,
                     haeuslich := { anzeigeMonat := some 10 } } = .keineVerletzung ∧
    hoechststrafeCent = 250000 := by
  decide

end AustrianLawLean.Fragen.Kindergarten
