import AustrianLawLean.EMRK.Schutzgueter
import AustrianLawLean.EMRK.Eheschliessung
import AustrianLawLean.BVG.Kinderrechte
import AustrianLawLean.BVG.KinderrechteAnspruch

/-!
# Fall 7.18: Heirat mit siebzehn und das Kind (fiktiver Fall)

**Dieser Fall ist erfunden.** Personen, Orte und Ereignisse sind nicht echt, und es gibt keine Aktenzahl und keine Entscheidung dazu. Er zeigt nur, wie `EMRK.Eheschliessung` (Art 12 EMRK, § 1 EheG),
`EMRK.Schutzgueter` (Art 8 Abs 1 EMRK), `EMRK.Eingriff` (Art 8 Abs 2 EMRK), `BVG.Kinderrechte` (Art 1 und 7 BVG über die Rechte von Kindern) und `BVG.KinderrechteAnspruch` (Art 2 und 5 BVG)
an einem Sachverhalt zusammenspielen. Alle Wertungen unten sind **Annahmen des Falls**, keine Aussagen über die Rechtslage.

## Sachverhalt

Person A ist 17 Jahre alt, Person B 20. Beide leben in einem gemeinsamen Haushalt und haben ein gemeinsames Kind C (zwei Jahre alt). A und B wollen heiraten; die Personenstandsbehörde lehnt die Eheschließung ab, weil A minderjährig ist.
Später trennen sich A und B. C lebt bei A. B verlangt regelmäßigen Kontakt zu C.

Varianten: (B) Die Beteiligten regeln die Kontakte einvernehmlich, oder das Gericht regelt sie, ohne sie einzuschränken (das Wohl des Kindes steht nicht entgegen). (C) Es steht fest, dass B gegen C Gewalt angewendet hat; das Gericht untersagt den Kontakt.
(D) Es ist offen, ob das Wohl des Kindes dem Kontakt entgegensteht. (E) Ein Gesetz beschränkt den Kontakt allein zum „Schutz der Moral“. (F) A ohrfeigt C zur Strafe.

Durfte die Behörde die Ehe verweigern, und was gilt für den Kontakt?

## Was der Fall zeigt

* **Die Ehe (`haupt_ehe`):** Nach § 1 EheG ist ehefähig, wer volljährig und entscheidungsfähig ist; A (17) ist es nie. Art 12 EMRK ist auf A nach dem Modell nicht anwendbar (`nichtAnwendbar`, Schluss aus dem Rechtssatz VfGH G81/2026, siehe `EMRK.Eheschliessung.pruefe`); die Altersgrenze selbst hält mit den Wertungen des VfGH (`gewahrt`). Für B (20) gilt Art 12; ohne entschiedene Wertungen zur Beschränkung bleibt das `offen`.
* **Familienleben (`familienleben`, `art8_ehe_verweigert`):** A, B und C sind eine Lebensgemeinschaft im gemeinsamen Haushalt: Familienleben nach Art 8 Abs 1 EMRK (G16/2013 ua, B1405/10), C ist auf Grund der Geburt Teil davon (G230/2021). Eine Beschränkung wie die Verweigerung der Ehe wird nach der Eingriffsschablone geprüft: mit den
  **Annahmen** (gesetzliche Grundlage `ja`, Ziel „Schutz der Rechte anderer“ (Einordnung des Falls, nicht Wortlaut des VfGH), Zielverfolgung `ja`) und `ja` bei der Verhältnismäßigkeit `gerechtfertigt`; ist sie offen, bleibt es `offen`.
* **Der Kontakt (`kontakt_ausgaenge`):** Art 2 Abs 1 BVG gibt dem Kind Anspruch auf Kontakt zu beiden Elternteilen, „es sei denn, dies steht seinem Wohl entgegen“. Mit einvernehmlicher oder gerichtlicher Regelung bleibt der Kontakt unbeschränkt (B); ist er untersagt (C), trägt das die Ausnahme, wenn das Wohl entgegensteht;
  ist offen, ob es entgegensteht (D), ist der Anspruch `offen`.
* **Die Schranke des Art 7 (`moral_variante_e`):** Beschränkt ein Gesetz den Kontakt allein zum Schutz der Moral, ist das nach Art 7 BVG kein legitimes Ziel (`verletzt`, `keinLegitimesZiel`), während Art 8 Abs 2 EMRK die Moral als Ziel nennt (`gerechtfertigt`). Das ist der Unterschied der Kataloge, nicht eine Aussage, ob eine solche Regelung
  zulässig wäre: Beide Prüfungen laufen nebeneinander (Art 8 EMRK und Art 2 BVG).
* **Die Ohrfeige (`ohrfeige`):** Körperliche Bestrafung ist nach Art 5 Abs 1 BVG verboten. Dass die Ohrfeige zur Strafe eine „körperliche Bestrafung“ ist, ist die Einordnung des Falls; der Satz ist eine **Setzung** (die Zuordnung steht in `Handlung.wirkung`), kein Beweis.

## Verwendete Normen

RIS, 11. Dezember 2026, CC BY 4.0. Wortlaut und Rechtsprechung stehen in den Modulen `EMRK/Eheschliessung.lean` (Art 12 EMRK, `NOR12016943`; § 1 EheG, `NOR40270601`), `EMRK/Schutzgueter.lean` (Art 8 Abs 1 EMRK, `NOR12016939`), `EMRK/Eingriff.lean` (Art 8 Abs 2),
`BVG/Kinderrechte.lean` (Art 1 und 7, `NOR40126405`, `NOR40126411`) und `BVG/KinderrechteAnspruch.lean` (Art 2 und 5, `NOR40126406`, `NOR40126409`). Judikatur (in den Modulen zitiert): VfGH G81/2026, G16/2013 ua, G230/2021, B1405/10, G18/2014.

## Nicht modelliert

* Das Verfahren der Personenstandsbehörde und Rechtsmittel gegen die Ablehnung, die Obsorge für C, der Unterhalt, das internationale Privatrecht, die Verwandtschaft von A und B.
* Ob die Wertungen (öffentliches Interesse, Verhältnismäßigkeit, entgegenstehendes Wohl) tatsächlich vorliegen: Annahmen des Falls.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Faelle.HeiratMitSiebzehn

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.EMRK
open AustrianLawLean.BVG

/-- Die Ehe: A (17) ist nicht ehefähig und fällt nicht unter Art 12 EMRK; die Altersgrenze hält mit den Wertungen von G81/2026 (**Annahmen**); für B (20) ohne entschiedene Wertungen bleibt es offen. -/
theorem haupt_ehe :
    EheG.Ehefaehigkeit.ehefaehig 17 true = false ∧
    Eheschliessung.pruefe 17 Eheschliessung.g81_2026 = .nichtAnwendbar ∧
    Eheschliessung.pruefeRegelung Eheschliessung.g81_2026 = .gewahrt ∧
    Eheschliessung.pruefe 20 {} = .offen := by
  decide

/-- Das Familienleben: Lebensgemeinschaft im gemeinsamen Haushalt, Kind C ist Teil davon. -/
theorem familienleben :
    Schutzgueter.Lebensform.deFactoPartnerschaftImHaushalt.bereich.schutzbereich = .ja ∧
    Schutzgueter.Lebensform.kindAusFamilienleben.bereich.schutzbereich = .ja := by
  decide

/-- Die Verweigerung der Ehe nach Art 8 Abs 2 EMRK: mit den Annahmen des Falls (Ziel „Rechte anderer“ als Einordnung des Falls) gerechtfertigt; ist die Verhältnismäßigkeit offen, bleibt es offen; ist sie feststehend nicht gegeben, ist es verletzt. -/
theorem art8_ehe_verweigert :
    Eingriff.pruefe Eingriff.art8
      (Schutzgueter.Lebensform.deFactoPartnerschaftImHaushalt.bereich.sachverhalt true (some .rechteAnderer) .ja .ja .ja) = .gerechtfertigt ∧
    Eingriff.pruefe Eingriff.art8
      (Schutzgueter.Lebensform.deFactoPartnerschaftImHaushalt.bereich.sachverhalt true (some .rechteAnderer) .ja .ja .offen) = .offen .verhaeltnismaessigkeit ∧
    Eingriff.pruefe Eingriff.art8
      (Schutzgueter.Lebensform.deFactoPartnerschaftImHaushalt.bereich.sachverhalt true (some .rechteAnderer) .ja .ja .nein) = .verletzt .unverhaeltnismaessig := by
  decide

/-- Der Kontakt in den Varianten B, C und D: einvernehmlich oder gerichtlich geregelt (B), untersagt wegen Gewalt (C: `kontakt false true`), Wohl offen (D). -/
theorem kontakt_ausgaenge :
    BVG.KinderrechteAnspruch.Deckung.von (ABGB.Obsorge.kontakt true false) .nein = .keineBeschraenkung ∧
    BVG.KinderrechteAnspruch.Deckung.von (ABGB.Obsorge.kontakt false false) .nein = .keineBeschraenkung ∧
    ABGB.Obsorge.kontakt false true = .eingeschraenktOderUntersagt ∧
    BVG.KinderrechteAnspruch.Deckung.von (ABGB.Obsorge.kontakt false true) .ja = .durchAusnahme ∧
    BVG.KinderrechteAnspruch.Deckung.von (ABGB.Obsorge.kontakt false true) .offen = .offen ∧
    BVG.KinderrechteAnspruch.kontaktAnspruch .offen = .offen := by
  decide

/-- Variante E: Ein Gesetz beschränkt den Kontakt allein zum Schutz der Moral: nach Art 8 Abs 2 EMRK ein Ziel (`gerechtfertigt`, bei sonst bejahten Wertungen), nach Art 7 BVG kein Ziel (`verletzt`, `keinLegitimesZiel`). -/
theorem moral_variante_e :
    Eingriff.pruefe Eingriff.art8 (Eingriff.vollstaendig .moral) = .gerechtfertigt ∧
    BVG.Kinderrechte.Massnahme.pruefe
      { kindBetroffen := .ja, beeintraechtigt := true, gesetzlicheGrundlage := .ja, ziel := some .moral, zielVerfolgt := .ja,
        verhaeltnismaessig := .ja } = .verletzt .keinLegitimesZiel := by
  decide

/-- Variante F: Die Ohrfeige als Strafe ist eine körperliche Bestrafung (Einordnung des Falls): verboten (Art 5 Abs 1 BVG). **Setzung:** Der Satz folgt aus der Definition von `Handlung.wirkung` und beweist keine Rechtsfrage. -/
theorem ohrfeige :
    BVG.KinderrechteAnspruch.Handlung.koerperlicheBestrafung.wirkung = .verboten := by
  decide

end AustrianLawLean.Faelle.HeiratMitSiebzehn
