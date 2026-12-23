import AustrianLawLean.Grundlagen.Wertung

/-!
# Beitrag zum Unterhalt der Kinder, Wiederverheiratung des Verpflichteten, Unterhaltsverträge (§§ 76, 79, 80, 107 EheG)

§§ 76 und 79 gelten in Österreich nicht. Geschiedene Ehegatten können den Unterhalt nach der Scheidung vereinbaren.

Fassung: RIS, geltende Fassung vom 23. Dezember 2026, CC BY 4.0, EheG (Gesetzesnummer `10001871`): § 76 (`NOR12024817`), § 79
(`NOR12024820`), § 80 (`NOR12024821`), § 107 (`NOR40046951`, seit 1. Jänner 2005; davor `NOR12024848`: „Die §§ 45, 76 und 79 sind
nicht anzuwenden.“).

Zitate:
* **§ 76 EheG** (`NOR12024817`): „Bei Wiederverheiratung des Verpflichteten finden die Vorschriften des § 1604 des Bürgerlichen Gesetzbuchs über den Einfluß des Güterstandes auf die Unterhaltspflicht entsprechende Anwendung.“
* **§ 79 EheG** (`NOR12024820`): „(1) Hat ein geschiedener Ehegatte einem gemeinschaftlichen Kinde Unterhalt zu gewähren, so hat ihm der andere aus den Einkünften seines Vermögens und den Erträgnissen seiner Erwerbstätigkeit einen angemessenen Beitrag zu den Unterhaltskosten zu leisten, soweit diese nicht durch die Nutznießung am Kindesvermögen gedeckt werden. Der Anspruch ist nicht übertragbar. (2) Steht dem beitragspflichtigen Ehegatten Sorge für die Person des Kindes zu, so kann er den Beitrag zur eigenen Verwendung für den Unterhalt des Kindes zurückbehalten.“
* **§ 80 EheG** (`NOR12024821`): „Die Ehegatten können über die Unterhaltspflicht für die Zeit nach der Scheidung der Ehe Vereinbarungen treffen. Ist eine Vereinbarung dieser Art vor Rechtskraft des Scheidungsurteils getroffen worden, so ist sie nicht schon deshalb nichtig, weil sie die Scheidung erleichtert oder ermöglicht hat; sie ist jedoch nichtig, wenn die Ehegatten im Zusammenhang mit der Vereinbarung einen nicht oder nicht mehr bestehenden Scheidungsgrund geltend gemacht hatten oder wenn sich anderweitig aus dem Inhalt der Vereinbarung oder aus sonstigen Umständen des Falles ergibt, daß sie den guten Sitten widerspricht.“
* **§ 107 EheG** (`NOR40046951`): „Die §§ 76 und 79 sind nicht anzuwenden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 23. Dezember 2026 (Justiz): § 76 und § 79: 0 Treffer, § 80: 23 Treffer.
* **OGH RS0057522** (`ECLI:AT:OGH0002:1988:RS0057522`, 5Ob620/88): »Überschreitet der in einer Unterhaltsvereinbarung zugebilligte Unterhalt den gesetzlichen Rahmen (§ 68 EheG), so ist dieser als rein vertraglicher Anspruch im Sinne des § 80 EheG anzusehen, was zur Folge hat, dass diese (Unterhaltsverpflichtung) Verpflichtung des Erblassers als Nachlassverbindlichkeit auf die Erben übergeht.«
* **OGH RS0057510** (`ECLI:AT:OGH0002:1957:RS0057510`, 3Ob274/57): »Ein für den Fall des rechtskräftigen Scheidungsausspruches abgeschlossener Vergleich wäre nach § 80 EheG nur dann nichtig, wenn dadurch Scheidung einer Ehe ermöglicht worden wäre, die nicht hätte geschieden werden können, oder wenn er sonst gegen die guten Sitten verstieße. Kein Notariatszwang für Unterhaltsvergleich nach § 80 EheG.«

Einordnung: RS0057522: was über den gesetzlichen Rahmen hinaus vereinbart ist, ist rein vertraglich und geht auf die Erben über (siehe
`UnterhaltAndereGruende.vertraglicherTeil`). RS0057510: kein Notariatszwang; ein Vergleich für den Scheidungsfall ist nichtig, wenn er
eine sonst nicht mögliche Scheidung ermöglicht hat oder sittenwidrig ist.

## Spannungen

Keine zwischen Wortlaut und den gelesenen Rechtssätzen gefunden.

Offene Wortfragen (Lesarten des Modells):
* § 80 Satz 2 sagt nur etwas über Vereinbarungen vor Rechtskraft des Scheidungsurteils; danach richtet sich die Nichtigkeit nach
  allgemeinem Recht (§ 879 ABGB, nicht modelliert).

## Annahmen

* Ob ein nicht oder nicht mehr bestehender Scheidungsgrund geltend gemacht wurde und ob die Vereinbarung sittenwidrig ist, sind
  Feststellungen.

## Nicht modelliert

* §§ 76 und 79: nach § 107 nicht anzuwenden; ihr Inhalt wird nicht gerechnet.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 76, 79, 80, 107 EheG (nicht anwendbare Regeln, Unterhaltsverträge) | `ehegKeinBeitragNach79`, `ehegScheingrundNichtig`

namespace AustrianLawLean.EheG.UnterhaltKindUndVertrag

open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- § 107: Ist der Paragraph des EheG nicht anzuwenden? Die §§ 76 und 79.
    * @key 10001871/p107/t1
    * @nicht-modelliert 10001871/p76/t1: nach § 107 nicht anzuwenden
    * @nicht-modelliert 10001871/p79/abs1/satz1: nach § 107 nicht anzuwenden
    * @nicht-modelliert 10001871/p79/abs1/satz2: nach § 107 nicht anzuwenden
    * @nicht-modelliert 10001871/p79/abs2: nach § 107 nicht anzuwenden -/
def nichtAnzuwenden107 (paragraph : Nat) : Bool := paragraph == 76 || paragraph == 79

/-- § 80 Satz 2: Ist eine vor Rechtskraft des Scheidungsurteils getroffene Vereinbarung nichtig? `scheingrund`: die Ehegatten
    haben im Zusammenhang mit ihr einen nicht oder nicht mehr bestehenden Scheidungsgrund geltend gemacht; `sittenwidrig`:
    sonst. Dass sie die Scheidung erleichtert hat, schadet nicht. `none`: nach Rechtskraft getroffen, § 80 Satz 2 sagt nichts.
    * @key 10001871/p80/t1/satz1
    * @key 10001871/p80/t1/satz2 -/
def vereinbarungNichtig80 (vorRechtskraft : Bool) (scheingrund sittenwidrig : Wertung) : Option Wertung :=
  if vorRechtskraft then some (Wertung.oder scheingrund sittenwidrig) else none

/-- Die §§ 76 und 79 gelten nicht, die Unterhaltsverträge nach § 80 schon. -/
theorem ehegKeinBeitragNach79 :
    nichtAnzuwenden107 76 = true ∧ nichtAnzuwenden107 79 = true ∧ nichtAnzuwenden107 80 = false ∧
    nichtAnzuwenden107 78 = false ∧ nichtAnzuwenden107 45 = false := by decide

/-- Ein vorgeschobener Scheidungsgrund macht nichtig; ohne beides nicht; nach Rechtskraft sagt § 80 nichts. -/
theorem ehegScheingrundNichtig :
    vereinbarungNichtig80 true .ja .nein = some .ja ∧ vereinbarungNichtig80 true .nein .ja = some .ja ∧
    vereinbarungNichtig80 true .nein .nein = some .nein ∧ vereinbarungNichtig80 true .offen .nein = some .offen ∧
    vereinbarungNichtig80 false .ja .ja = none := by decide

end AustrianLawLean.EheG.UnterhaltKindUndVertrag
