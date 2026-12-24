import AustrianLawLean.Grundlagen.Datum

/-!
# Geltungsbereich, Versprechen und Schlussbestimmungen (§§ 1, 3, 44, 46, 47 EPG)

Das Gesetz gilt seit 1. Jänner 2010. Bis Ende 2018 nur für gleichgeschlechtliche Paare, seit 1. Jänner 2019 für zwei Personen
gleich welchen Geschlechts. Aus dem Versprechen, eine Partnerschaft zu begründen, kann nicht geklagt werden.

Fassung: RIS, geltende Fassung am 24. Dezember 2026, CC BY 4.0, EPG (Gesetzesnummer `20006586`): § 1 (`NOR40199480`), § 3
(`NOR40112704`), § 44 (`NOR40112745`), § 46 (`NOR40112747`), § 47 (`NOR40112748`).

Daneben: die frühere Fassung des § 1 (`NOR40112702`, in Kraft 1. Jänner 2010 bis 31. Dezember 2018) und das Inkrafttreten nach
§ 45 Abs 1 (`NOR40270621`).

Zitate:
* **§ 1 EPG** (`NOR40199480`): „Dieses Bundesgesetz regelt die Begründung, die Wirkungen und die Auflösung der eingetragenen Partnerschaft (im Folgenden „eingetragene Partnerschaft“).“
* **§ 1 EPG, frühere Fassung** (`NOR40112702`): „Dieses Bundesgesetz regelt die Begründung, die Wirkungen und die Auflösung der eingetragenen Partnerschaft gleichgeschlechtlicher Paare (im Folgenden „eingetragene Partnerschaft“).“
* **§ 3 EPG** (`NOR40112704`): „Aus dem Versprechen, eine eingetragene Partnerschaft begründen zu wollen, kann nicht geklagt werden.“
* **§ 44 EPG** (`NOR40112745`): „Bei allen personenbezogenen Bezeichnungen gilt die gewählte Form für beide Geschlechter.“
* **§ 45 Abs 1 EPG** (`NOR40270621`): „Dieses Bundesgesetz tritt mit 1. Jänner 2010 in Kraft.“
* **§ 46 EPG** (`NOR40112747`): „Soweit in diesem Bundesgesetz auf andere Bundesgesetze verwiesen wird, sind diese in ihrer jeweils geltenden Fassung anzuwenden.“
* **§ 47 EPG** (`NOR40112748`): „Mit der Vollziehung dieses Bundesgesetzes ist die Bundesministerin für Justiz, hinsichtlich des § 6 im Einvernehmen mit der Bundesministerin für Inneres, betraut.“
* **§ 46 ABGB** (`NOR12017736`, Vergleich): „Nur bleibt dem Theile, von dessen Seite keine gegründete Ursache zu dem Rücktritte entstanden ist, der Anspruch auf den Ersatz des wirklichen Schadens vorbehalten, welchen er aus diesem Rücktritte zu leiden beweisen kann.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Materialien

ErläutRV 485 BlgNR XXIV. GP (www.parlament.gv.at, Dokument fnameorig_172332.html), gelesen am 24. Dezember 2026, nicht bindend. Zu § 3:
‚Aus dem Versprechen, eine eingetragene Partnerschaft begründen zu wollen, soll nicht geklagt werden können.‘ und ‚Auch andere
Ansprüche sind aus einem solchen Versprechen nicht ableitbar.‘

## Rechtsprechung

Abgefragt am 24. Dezember 2026 (Justiz): zu den §§ 1, 3, 44, 46 und 47 EPG je 0 Treffer. VfGH nicht eigens nach diesen Paragraphen.

## Spannungen

Keine zwischen Wortlaut und Rechtsprechung (keine Rechtssätze).

## Befunde

* **Befund:** Aus dem Versprechen, eine Partnerschaft zu begründen, kann nicht geklagt werden; anders als beim Verlöbnis bleibt kein
  Ersatzanspruch vorbehalten (`epgVersprechenOhneKlage`).
* **Befund:** Bis Ende 2018 galt das Gesetz nur für gleichgeschlechtliche Paare, seit 2019 für alle (`epgPaareImGeltungsbereich`).

Zum Versprechen: Die §§ 45 und 46 ABGB nennt § 43 EPG nicht. Ansprüche aus anderen Gründen (etwa Rückforderung eines Geschenks)
regelt § 3 nicht.

Zur Öffnung: Der Verfassungsgerichtshof hat die Worte „gleichgeschlechtlicher Paare“ in § 1 mit Erkenntnis vom 4. Dezember 2017,
G 258-259/2017, mit Ablauf des 31. Dezember 2018 aufgehoben (Kundmachung BGBl. I Nr. 161/2017). Eine eigene Übergangsregel für
bestehende Partnerschaften enthält § 45 dazu nicht.

**Annahmen:** (1) `tag` ist der Tag, an dem die Frage gestellt wird. (2) Vor dem 1. Jänner 2010 gibt es keine eingetragene
Partnerschaft; die Funktion antwortet dann nicht.

## Nicht modelliert

* § 44 (Geschlechterklausel, Auslegungsregel ohne prüfbares Merkmal), § 46 (dynamische Verweisung) und § 47 (Vollziehung).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 1, 3, 44, 46, 47 EPG (Geltungsbereich seit 2010, Öffnung 2019, keine Klage aus dem Versprechen) | `epgPaareImGeltungsbereich`, `epgVersprechenOhneKlage`

namespace AustrianLawLean.EPG.Geltung

open AustrianLawLean.Grundlagen (Datum)

/-- § 1 mit § 45 Abs 1 EPG: Gehört die Partnerschaft eines Paares am Tag `tag` zum Geltungsbereich? `none`: das Gesetz gilt noch
    nicht (vor dem 1. Jänner 2010). Bis 31. Dezember 2018 nur gleichgeschlechtliche Paare.
    * @key 20006586/p1/t1
    * @nicht-modelliert 20006586/p44/t1: Geschlechterklausel, Auslegungsregel ohne prüfbares Merkmal
    * @nicht-modelliert 20006586/p46/t1: dynamische Verweisung auf andere Bundesgesetze
    * @nicht-modelliert 20006586/p47/t1: Vollziehung -/
def imGeltungsbereich (tag : Datum) (gleichgeschlechtlich : Bool) : Option Bool :=
  if Datum.lt tag ⟨2010, 1, 1⟩ then none
  else some (gleichgeschlechtlich || Datum.le ⟨2019, 1, 1⟩ tag)

/-- § 3 EPG: Kann geklagt werden? `ausDemVersprechen`: die Klage stützt sich auf das Versprechen, eine eingetragene Partnerschaft
    begründen zu wollen (Erfüllung oder, nach den Erläuterungen, auch Schadenersatz). `some false`: nein; `none`: § 3 regelt die Klage
    nicht.
    * @key 20006586/p3/t1 -/
def klagbarNachVersprechen (ausDemVersprechen : Bool) : Option Bool :=
  if ausDemVersprechen then some false else none

/-- Grenztage: 31. Dezember 2009 kein Gesetz, 2010 bis 2018 nur gleichgeschlechtlich, ab 1. Jänner 2019 alle Paare. -/
theorem epgPaareImGeltungsbereich :
    imGeltungsbereich ⟨2009, 12, 31⟩ true = none ∧ imGeltungsbereich ⟨2010, 1, 1⟩ true = some true ∧
    imGeltungsbereich ⟨2010, 1, 1⟩ false = some false ∧ imGeltungsbereich ⟨2018, 12, 31⟩ false = some false ∧
    imGeltungsbereich ⟨2019, 1, 1⟩ false = some true ∧ imGeltungsbereich ⟨2026, 12, 24⟩ true = some true := by decide

/-- Aus dem Versprechen keine Klage, sonst keine Aussage. -/
theorem epgVersprechenOhneKlage :
    klagbarNachVersprechen true = some false ∧ klagbarNachVersprechen false = none := by decide

end AustrianLawLean.EPG.Geltung
