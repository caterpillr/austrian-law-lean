import AustrianLawLean.Grundlagen.Wertung

/-!
# Gewerbeordnung: Schlussvorschriften, Anmerkungsartikel und Anlagen (§§ 0, 67, 294, 295, 381, Art 1, 5, 25, Anlagen 1, 4, 6 bis 9)

Am Ende der Gewerbeordnung stehen Vollziehung, Hinweise auf umgesetzte Richtlinien und Anlagen. Die Anlagen nennen Stoffe,
Kriterien und Anzeichen, die bei Entscheidungen zu berücksichtigen sind, oder Lerninhalte. Das Modul führt den Rahmen: was eine
nicht abschließende Aufzählung bedeutet. Die Listen selbst stehen im RIS.

Fassung: RIS, geltende Fassung am 25. Dezember 2026, CC BY 4.0, Gewerbeordnung 1994 (Gesetzesnummer `10007517`): § 0
(`NOR11007641`), § 67 (`NOR12082322`), § 294 (`NOR12082557`), § 295 (`NOR12082558`), § 381 (`NOR40246242`), Art. 1
(`NOR40090179`), Art. 1 (`NOR40123854`), Art. 1 (`NOR40195235`), Art. 1 (`NOR40168761`), Art. 5 (`NOR40095900`), Art. 25
(`NOR40182044`), Anl. 1 (`NOR40096391`), Anl. 4 (`NOR40152953`), Anl. 6 (`NOR40152955`), Anl. 7 (`NOR40224742`), Anl. 8
(`NOR40224743`), Anl. 9 (`NOR40212643`).

Zitate:
* **§ 294 GewO:** „Veterinärrechtliche Vorschriften werden durch die Bestimmungen des III. Hauptstückes nicht berührt.“
* **§ 295 GewO:** „§§ 295 bis 332 entfallen.“
* **Anlage 4 GewO:** „die Liste ist demonstrativ und nach den jeweiligen betrieblichen Bedingungen anzuwenden“
* **Anlage 7 GewO:** „Die nachstehende Liste ist eine nicht erschöpfende Aufzählung von Faktoren und möglichen Anzeichen für ein potenziell geringes Risiko nach § 365r Abs. 4 und Abs. 5:“
* **Anlage 8 GewO:** „Die nachstehende Liste ist eine nicht erschöpfende Aufzählung von Faktoren und möglichen Anzeichen für ein potenziell erhöhtes Risiko nach § 365s Abs. 5 und Abs. 6:“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Nicht abgefragt.

## Spannungen

Keine geführt, weil keine Rechtsprechung gelesen wurde.

## Befunde

* **Ein fehlendes Anzeichen heißt nicht ‚kein Risiko‘ (`nicht_in_der_liste_ist_offen`).** Die Listen der Anlagen 4, 7 und 8 sind
  ausdrücklich nicht abschließend.

## Annahmen

* Ob ein Umstand in einer Liste steht, ist Eingabe.

## Nicht modelliert

* @nicht-modelliert 10007517/p0: Kopfdokument mit Titel, Fundstelle und Änderungsliste.
* @nicht-modelliert 10007517/p67/t1: Ermächtigung des Bundesministers, durch Verordnung Vorschriften zur äußeren Geschäftsbezeichnung zu erlassen.
* @nicht-modelliert 10007517/p294/t1: Vorbehalt der veterinärrechtlichen Vorschriften.
* @nicht-modelliert 10007517/p381: Vollziehungsklausel.
* @nicht-modelliert 10007517/p295/t1: Vermerk, dass die §§ 295 bis 332 entfallen.
* @nicht-modelliert 10007517/art1@NOR40090179/t1: Hinweis auf umgesetztes Unionsrecht oder Notifikation; keine Rechtsfolge für Betroffene.
* @nicht-modelliert 10007517/art1@NOR40123854/t1: Hinweis auf umgesetztes Unionsrecht oder Notifikation; keine Rechtsfolge für Betroffene.
* @nicht-modelliert 10007517/art1@NOR40168761/t1: Hinweis auf umgesetztes Unionsrecht oder Notifikation; keine Rechtsfolge für Betroffene.
* @nicht-modelliert 10007517/art1@NOR40195235/t1: Hinweis auf umgesetztes Unionsrecht oder Notifikation; keine Rechtsfolge für Betroffene.
* @nicht-modelliert 10007517/art1@NOR40195235/z1: Hinweis auf umgesetztes Unionsrecht oder Notifikation; keine Rechtsfolge für Betroffene.
* @nicht-modelliert 10007517/art1@NOR40195235/z2: Hinweis auf umgesetztes Unionsrecht oder Notifikation; keine Rechtsfolge für Betroffene.
* @nicht-modelliert 10007517/art1@NOR40195235/z3: Hinweis auf umgesetztes Unionsrecht oder Notifikation; keine Rechtsfolge für Betroffene.
* @nicht-modelliert 10007517/art5/t1: Hinweis auf umgesetztes Unionsrecht oder Notifikation; keine Rechtsfolge für Betroffene.
* @nicht-modelliert 10007517/art25/t1: Hinweis auf umgesetztes Unionsrecht oder Notifikation; keine Rechtsfolge für Betroffene.
* Anlage 1 (Liste von Richtlinien), Anlage 6 (Kriterien für den Stand der Technik) und Anlage 9 (Mindestkenntnisse) werden nicht als Listen abgetippt.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 0, 67, 294, 295, 381, Art 1, 5, 25 und Anlagen 1, 4, 6 bis 9 GewO | `nicht_in_der_liste_ist_offen`

namespace AustrianLawLean.GewO.SchlussUndAnlagen

open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- Für die Listen der Anlagen 4, 7 und 8, die ausdrücklich nicht abschließend sind: Steht ein Umstand (Stoff, Anzeichen)
    darin, ist er erfasst; steht er nicht darin, ist die Frage offen. -/
def vonListeErfasst (stehtInDerListe : Bool) : Wertung := if stehtInDerListe then .ja else .offen

/-- **Befund (nicht abschließend):** Ein fehlender Umstand ist nicht ausgeschlossen. -/
theorem nicht_in_der_liste_ist_offen : vonListeErfasst false = .offen ∧ vonListeErfasst true = .ja := by decide

end AustrianLawLean.GewO.SchlussUndAnlagen
