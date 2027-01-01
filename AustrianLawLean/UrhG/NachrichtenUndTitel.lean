import AustrianLawLean.Grundlagen.Wertung

/-!
# Nachrichtenschutz und Titelschutz (§§ 79, 80 UrhG)

Fassung: RIS, Urheberrechtsgesetz (Gesetzesnummer `10001848`), geltende Fassung am 1. Jänner 2027, CC BY 4.0. § 79 (`NOR12024486`), § 80 (`NOR12024487`).

* **Nachrichten (§ 79):** Einfache Berichte aus entgeltlichen Zeitungskorrespondenzen dürfen Zeitungen erst zwölf Stunden nach der ersten erlaubten Veröffentlichung wiedergeben.
* **Titel (§ 80):** Titel, sonstige Bezeichnung oder Ausstattung eines Werkes dürfen im geschäftlichen Verkehr nicht für ein anderes Werk verwechslungsfähig verwendet werden.

* **Geltung:** Heutige Fassung (§ 79 seit 1. Juli 1982); ältere Fälle sind nicht geprüft. Wer überhaupt geschützt ist (§§ 97 bis 99c), ist nicht gerechnet.

Zitate:
* **§ 79 Abs 1 UrhG:** „Presseberichte der im § 44 Abs. 3 bezeichneten Art, die in Zeitungskorrespondenzen oder anderen der entgeltlichen Vermittlung von Nachrichten an Zeitungen oder
  Zeitschriften dienenden Mitteilungen enthalten sind, dürfen in Zeitungen oder Zeitschriften erst dann wiedergegeben werden, wenn seit ihrer Verlautbarung in einer vom Nachrichtensammler
  dazu ermächtigten Zeitung oder Zeitschrift mindestens 12 Stunden verstrichen sind.“
* **§ 80 Abs 1 UrhG:** „Im geschäftlichen Verkehr darf weder der Titel oder die sonstige Bezeichnung eines Werkes der Literatur oder Kunst noch die äußere Ausstattung von Werkstücken für
  ein anderes Werk auf eine Weise verwendet werden, die geeignet ist, Verwechslungen hervorzurufen.“

Quelle: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

`ris.py judikatur "UrhG §79"` (Justiz, 1 Treffer) und `"UrhG §80"` (47 Treffer, alle mit Text geholt), nur als Rechtssatz:
* **RS0123374:** »Berichte, die bloß einfache Mitteilungen sind, wie Tagesneuigkeiten oder vermischte Nachrichten, genießen nach § 44 Abs 3 UrhG keinen Urheberrechtsschutz; sie sind (nur)
  nach § 79 UrhG sowie durch die Bestimmungen des Lauterkeitsrechts geschützt.«
* **RS0077217:** »Der Titelschutz nach § 80 UrhG setzt Unterscheidungskraft des Titels voraus.«
* **RS0077036:** »Absolut schutzunfähig sind nach der neueren Rechtsprechung des OGH solche Zeichen, die zur Bezeichnung bestimmter Gattungen von Waren oder Dienstleistungen im Verkehr
  allgemein gebräuchlich sind (§ 4 Abs 1 Z 3 MSchG)«.
* **RS0077151:** »Der Begriff der Verwendung, des Handels im geschäftlichen Verkehr im Sinne des § 80 UrhG ist ebenso wie nach dem UWG auszulegen.«
* **RS0077047:** »Für die Beurteilung, ob zwei Titel verwechselbar ähnlich sind, genügt nicht allein die Prüfung, ob die Titel dem Wortlaut nach gleich oder ähnlich sind; vielmehr ist auf den
  Gesamteindruck abzustellen.«

## Spannungen

### Unterscheidungskraft des Titels
**Art:** Einschränkung
**Wortlaut:** Das Verbot nennt Titel und Bezeichnung ohne weitere Voraussetzung.
**Rechtsprechung:** RS0077217 verlangt Unterscheidungskraft; gattungsmäßige Bezeichnungen sind nicht geschützt. Fehlt sie von Haus aus, kann sie durch Verkehrsgeltung ersetzt werden (RS0077066, „Fernsehwoche“; 4 Ob 1031/95 zu
beschreibenden Zeichen, dort zu § 9 Abs 1 UWG ausgesprochen).
**Modell:** `titelVerboten` rechnet Unterscheidungskraft oder Verkehrsgeltung als Eingaben; ohne beides greift das Verbot nicht. Für die Ausstattung ist sie nicht verlangt, weil kein Rechtssatz dazu gelesen ist.

## Befunde

* **Kein Urheberrecht nötig:** Der Titelschutz gilt auch für Werke, die urheberrechtlich nicht mehr geschützt sind.

## Nicht modelliert

* @nicht-modelliert 10001848/p79/abs2/satz2: Weitersendung: § 59a gilt entsprechend; gerechnet ist sie in `UrhG.SchalltraegerUndRundfunk`.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 79, 80 UrhG: Nachrichtensperre, Titelschutz, OGH RS0123374, RS0077217, RS0077151 | `agentur_stunden`, `titelschutz_faelle`

namespace AustrianLawLean.UrhG.NachrichtenUndTitel

open AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung

/-- § 79 Abs 1 und Abs 2 Satz 1: Ist die Wiedergabe durch diesen Empfänger nach § 79 noch gesperrt? `empfaengerZeitungOderNachrichtendienst`: Zeitung, Zeitschrift oder eine andere Einrichtung mit periodischer
    Verbreitung von Nachrichten an jedermann. `stundenSeitErlaubterVerlautbarung`: volle Stunden seit der Verlautbarung in einer ermächtigten Zeitung, `none`, wenn noch keine. `nein` heißt nur: § 79 sperrt nicht.
    * @key 10001848/p79/abs1
    * @key 10001848/p79/abs2/satz1 -/
def nachrichtenSperre (einfacherBericht entgeltlicheNachrichtenvermittlung empfaengerZeitungOderNachrichtendienst : Wertung) (stundenSeitErlaubterVerlautbarung : Option Nat) : Wertung :=
  und (und einfacherBericht entgeltlicheNachrichtenvermittlung) (und empfaengerZeitungOderNachrichtendienst
    (ofBool (match stundenSeitErlaubterVerlautbarung with | some h => decide (h < 12) | none => true)))

/-- **Agenturmeldung:** Elf Stunden nach der ersten Verlautbarung noch gesperrt, mit zwölf nicht mehr. Ein Blog ohne periodische Nachrichtenverbreitung ist nicht gemeint. -/
theorem agentur_stunden :
    nachrichtenSperre ja ja ja (some 11) = ja ∧ nachrichtenSperre ja ja ja (some 12) = nein ∧ nachrichtenSperre ja ja ja none = ja ∧ nachrichtenSperre ja ja nein (some 1) = nein ∧
    nachrichtenSperre nein ja ja (some 1) = nein ∧ nachrichtenSperre ja nein ja (some 1) = nein ∧ nachrichtenSperre Wertung.offen ja ja (some 1) = Wertung.offen := by decide

/-- Was verwendet wird. -/
inductive Gegenstand where
  | titelOderBezeichnung
  | aeussereAusstattung
  deriving DecidableEq, Repr

/-- § 80 Abs 1 und 2: Ist die Verwendung für ein anderes Werk verboten? Im geschäftlichen Verkehr, für ein anderes Werk, verwechslungsfähig; beim Titel zusätzlich Unterscheidungskraft oder ersatzweise Verkehrsgeltung (Rechtsprechung).
    Auf den Urheberrechtsschutz des Werkes kommt es nicht an (Abs 2), deshalb ist er keine Eingabe.
    * @key 10001848/p80/abs1
    * @key 10001848/p80/abs2 -/
def titelVerboten (g : Gegenstand) (imGeschaeftlichenVerkehr fuerAnderesWerk verwechslungsfaehig unterscheidungskraeftig verkehrsgeltung : Wertung) : Wertung :=
  und (und imGeschaeftlichenVerkehr fuerAnderesWerk) (und verwechslungsfaehig (match g with | .titelOderBezeichnung => oder unterscheidungskraeftig verkehrsgeltung | .aeussereAusstattung => ja))

/-- **Titel:** Verwechslungsfähig und unterscheidungskräftig im Geschäftsverkehr: verboten; eine Gattungsbezeichnung ist als Titel nicht geschützt. -/
theorem titelschutz_faelle :
    titelVerboten .titelOderBezeichnung ja ja ja ja nein = ja ∧ titelVerboten .titelOderBezeichnung ja ja ja nein nein = nein ∧ titelVerboten .titelOderBezeichnung ja ja ja nein ja = ja ∧
    titelVerboten .titelOderBezeichnung ja ja ja nein Wertung.offen = Wertung.offen ∧ titelVerboten .aeussereAusstattung ja ja ja nein nein = ja ∧
    titelVerboten .titelOderBezeichnung nein ja ja ja ja = nein ∧ titelVerboten .titelOderBezeichnung ja nein ja ja ja = nein ∧ titelVerboten .titelOderBezeichnung ja ja nein ja ja = nein ∧
    titelVerboten .titelOderBezeichnung ja ja Wertung.offen ja ja = Wertung.offen := by decide

end AustrianLawLean.UrhG.NachrichtenUndTitel
