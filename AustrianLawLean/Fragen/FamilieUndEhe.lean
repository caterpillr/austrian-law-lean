import AustrianLawLean.EMRK.Schutzgueter
import AustrianLawLean.EMRK.Eheschliessung
import AustrianLawLean.BVG.Kinderrechte
import AustrianLawLean.BVG.KinderrechteAnspruch

import AustrianLawLean.ABGB.VerwandtschaftGrade
/-!
# Fragen: Ehe, Familie und Kinderrechte (Art 8 und 12 EMRK, BVG über die Rechte von Kindern)

Beispielfragen an die Module von AP 195 (Lauf B): `EMRK/Schutzgueter.lean`, `EMRK/Eheschliessung.lean`, `BVG/Kinderrechte.lean`, `BVG/KinderrechteAnspruch.lean`. Die Antworten gelten im Modell (siehe Dateikopf der Module); sie beginnen mit Ja, Nein oder Offen und sind Lean-Sätze, die bei jedem Bau geprüft werden. Siehe auch Fall 7.18 (`Faelle/HeiratMitSiebzehn.lean`) und die Praxisfälle 25 (`Praxisfaelle/EheMindestalter.lean`) und 26 (`Praxisfaelle/AdoptionAltersabstand.lean`). Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.FamilieUndEhe

/-! ## Darf der Staat die Ehe verweigern? -/

/-- **Frage:** Ich bin 17 und will heiraten. Darf der Staat mir die Ehe verweigern?
    **Antwort:** Ja, jedenfalls für Personen unter 18: Nach § 1 EheG ist ehefähig, „wer volljährig und entscheidungsfähig ist“. Der VfGH hat am 7. Oktober 2026 (G81/2026) die Wortfolge „volljährig und“ nicht aufgehoben: Art 12 EMRK gelte nur „mit Erreichung des heiratsfähigen Alters“ und verweise dafür auf die nationalen Gesetze; mit der Volljährigkeit lege der Gesetzgeber das heiratsfähige Alter fest, das öffentliche Interesse (Schutz Minderjähriger vor zu früher Heirat, Verhinderung von Kinder- und Zwangsheiraten) trage die Regelung. Für die 17-jährige Person ist Art 12 EMRK nach dem Modell nicht anwendbar (`nichtAnwendbar`; das ist ein Schluss aus dem Rechtssatz, der VfGH misst die Altersgrenze zugleich selbst am Maßstab des Art 12), für eine volljährige Person gilt er: Ob eine Beschränkung ihres Rechts (etwa wegen fehlender Entscheidungsfähigkeit) hält, hat der VfGH nicht entschieden, das Ergebnis bleibt `offen`, nie „zulässig“. Die Ehe der 17-jährigen Person ist nach dem Modell nicht schließbar (§ 1 EheG, `ehefaehig`). -/
theorem frage_ehe_verweigern :
    EheG.Ehefaehigkeit.ehefaehig 17 true = false ∧
    EMRK.Eheschliessung.pruefe 17 EMRK.Eheschliessung.g81_2026 = .nichtAnwendbar ∧
    EMRK.Eheschliessung.pruefeRegelung EMRK.Eheschliessung.g81_2026 = .gewahrt ∧
    EMRK.Eheschliessung.pruefe 18 {} = .offen := by
  decide

/-! ## Familienleben ohne Trauschein -/

/-- **Frage:** Gilt Art 8 EMRK auch für das Zusammenleben ohne Ehe?
    **Antwort:** Ja, soweit es eine Lebensgemeinschaft ist, die in einem gemeinsamen Haushalt gelebt wird: Der VfGH ordnet sie dem „Familienleben“ nach Art 8 Abs 1 EMRK zu (G16/2013 ua, G230/2021 für gleichgeschlechtliche, B1405/10 für zwei verschiedengeschlechtliche Personen). Kinder aus einem solchen Familienleben sind „auf Grund der Geburt und ab dieser“ Teil davon. Für jede andere Form des Zusammenlebens sagen die gelesenen Rechtssätze nichts: Das Ergebnis ist `offen`, nicht „nicht geschützt“. Ob ein Eingriff gerechtfertigt ist, prüft die Eingriffsschablone von Art 8 Abs 2 EMRK. -/
theorem frage_zusammenleben_ohne_ehe :
    EMRK.Schutzgueter.Lebensform.deFactoPartnerschaftImHaushalt.bereich.schutzbereich = .ja ∧
    EMRK.Schutzgueter.Lebensform.kindAusFamilienleben.bereich.schutzbereich = .ja ∧
    EMRK.Schutzgueter.Lebensform.sonstige.bereich.schutzbereich = .offen ∧
    EMRK.Eingriff.pruefe EMRK.Eingriff.art8
      (EMRK.Schutzgueter.Lebensform.sonstige.bereich.sachverhalt true (some .rechteAnderer) .ja .ja .ja) = .offen .schutzbereich := by
  decide

/-! ## Kindeswohl: absoluter Vorrang? -/

/-- **Frage:** Geht das Wohl des Kindes immer vor, wenn der Staat etwas anordnet?
    **Antwort:** Nein. Art 1 BVG über die Rechte von Kindern verlangt, dass das Wohl des Kindes bei allen Kinder betreffenden Maßnahmen „eine vorrangige Erwägung“ ist, nicht, dass es immer entscheidet. Der VfGH (G18/2014): Das Kindeswohl genieße „nicht absoluten Vorrang, sondern steht unter dem Vorbehalt von nach Art7 … zulässigen Beschränkungen“; eine Regelung, die das Kindeswohl beeinträchtigen könne, müsse „zur Erreichung der in Art7 genannten Ziele notwendig sein, mithin einem dieser Ziele dienen und verhältnismäßig sein“. Mit gesetzlicher Grundlage, einem Ziel des Art 7 (etwa dem Schutz der Gesundheit) und Verhältnismäßigkeit ist die Beschränkung gerechtfertigt. Die bloße Erwägung genügt nicht: Ist die Beschränkung feststehend unverhältnismäßig, ist die Maßnahme verletzt, auch wenn das Kindeswohl bedacht wurde. Ob die Beschränkung verhältnismäßig ist, ist eine Wertung und bleibt `offen`, solange sie nicht entschieden ist. -/
theorem frage_kindeswohl_vorrang :
    BVG.Kinderrechte.Massnahme.pruefe
      { kindBetroffen := .ja, beeintraechtigt := true, gesetzlicheGrundlage := .ja, ziel := some .gesundheit, zielVerfolgt := .ja,
        verhaeltnismaessig := .ja } = .gerechtfertigt ∧
    BVG.Kinderrechte.Massnahme.pruefe
      { kindBetroffen := .ja, beeintraechtigt := true, gesetzlicheGrundlage := .ja, ziel := some .gesundheit, zielVerfolgt := .ja,
        verhaeltnismaessig := .nein } = .verletzt .unverhaeltnismaessig ∧
    BVG.Kinderrechte.Massnahme.pruefe
      { kindBetroffen := .ja, beeintraechtigt := true, gesetzlicheGrundlage := .ja, ziel := some .gesundheit, zielVerfolgt := .ja } =
      .offen .verhaeltnismaessigkeit ∧
    BVG.Kinderrechte.vorrangigeErwaegung .ja .ja = .gewahrt := by
  decide

/-! ## Kontakt zu beiden Elternteilen -/

/-- **Frage:** Hat ein Kind nach der Trennung der Eltern ein Recht auf Kontakt zu beiden Elternteilen?
    **Antwort:** Ja, grundsätzlich: Art 2 Abs 1 BVG über die Rechte von Kindern gibt „Anspruch auf regelmäßige persönliche Beziehungen und direkte Kontakte zu beiden Elternteilen, es sei denn, dies steht seinem Wohl entgegen“. Steht das Wohl entgegen, besteht der Anspruch nicht (`nein`); steht es nicht fest, bleibt der Anspruch `offen`. Regeln die Beteiligten die Kontakte einvernehmlich oder das Gericht in einer dem Wohl entsprechenden Weise (§ 187 ABGB), wird der Kontakt nicht beschränkt. Ist der Kontakt eingeschränkt oder untersagt (§ 187 Abs 2 ABGB), trägt das die Ausnahme des Art 2 Abs 1 nur, wenn das Wohl entgegensteht; sonst käme nur die Schranke des Art 7 BVG in Betracht (Lesart des Modells, nicht entschieden). -/
theorem frage_kontakt_beide_elternteile :
    BVG.KinderrechteAnspruch.kontaktAnspruch .nein = .ja ∧
    BVG.KinderrechteAnspruch.kontaktAnspruch .ja = .nein ∧
    BVG.KinderrechteAnspruch.kontaktAnspruch .offen = .offen ∧
    BVG.KinderrechteAnspruch.Deckung.von .einvernehmlich .offen = .keineBeschraenkung ∧
    BVG.KinderrechteAnspruch.Deckung.von .eingeschraenktOderUntersagt .ja = .durchAusnahme ∧
    BVG.KinderrechteAnspruch.Deckung.von .eingeschraenktOderUntersagt .nein = .nurDurchArt7 := by
  decide

/-! ## Die Ohrfeige -/

/-- **Frage:** Darf ein Elternteil sein Kind zur Strafe ohrfeigen?
    **Antwort:** Nein. Art 5 Abs 1 BVG über die Rechte von Kindern gibt dem Kind „das Recht auf gewaltfreie Erziehung“ und bestimmt: „Körperliche Bestrafungen, die Zufügung seelischen Leides, sexueller Missbrauch und andere Misshandlungen sind verboten.“ Die Ohrfeige als Strafe ist eine körperliche Bestrafung. Dasselbe sagt § 137 Abs 2 ABGB einfachgesetzlich: „Die Anwendung jeglicher Gewalt und die Zufügung körperlichen oder seelischen Leides sind unzulässig.“ (Dass die körperliche Bestrafung unter „körperliches Leid“ fällt, ist eine Lesart.) Anders die Ausbeutung: Dort nennt der Wortlaut ein Schutzrecht, kein Verbot im Satz 2. Eine Schranke wie Art 7 nennt Art 5 nicht; was daraus für Ausnahmen folgt, ist nicht entschieden. -/
theorem frage_ohrfeige :
    BVG.KinderrechteAnspruch.Handlung.koerperlicheBestrafung.wirkung = .verboten ∧
    BVG.KinderrechteAnspruch.Handlung.wirtschaftlicheAusbeutung.wirkung = .schutzrecht ∧
    BVG.Kinderrechte.Artikel.art5.inArt7Genannt = false := by
  decide

/-! ## Grade der Verwandtschaft -/

/-- **Frage:** In welchem Grad sind Sie mit Ihrer Cousine verwandt?
    **Antwort:** Im vierten Grad der Seitenlinie. Man zählt die Zeugungen von Ihnen und von der Cousine bis zu den
    gemeinsamen Großeltern: je zwei (§ 41 ABGB). -/
theorem frage_cousine_grad : ABGB.VerwandtschaftGrade.grad 2 2 = .seite 4 := by decide

end AustrianLawLean.Fragen.FamilieUndEhe
