import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Fristende

/-!
# Mietzins der geförderten Wiener Wohnung (§§ 62 bis 66 WWFSG)

Fassung: RIS, Landesrecht Wien, geltende Fassung am 25. Dezember 2026, CC BY 4.0. Wiener Wohnbauförderungs- und
Wohnhaussanierungsgesetz (WWFSG; Gesetzesnummer 20000049) § 62 (`LWI40001239`, seit 1. Jänner 2014 im RIS), § 63
(`LWI40017134`, ab 1. Jänner 2025), § 63a (`LWI40017136`, ab 1. Jänner 2025), § 64 (`LWI40016732`, ab 1. März 2024),
§ 65 (`LWI40001242`), § 66 (`LWI40001243`).

Zitate:
* **§ 62 Abs 3 WWFSG:** „Als weiterer Hauptmietzinsbestandteil darf auf Förderungsdauer zur Finanzierung der Kosten künftiger
  Erhaltungs- oder Verbesserungsarbeiten im Sinne des Mietrechtsgesetzes monatlich ein Betrag eingehoben werden, der, sofern die
  Benützungsbewilligung des Gebäudes mindestens 10 Jahre zurückliegt, ein Drittel, ansonsten ein Fünftel des Mietzinses gemäß
  § 15 a Abs. 3 Z 2 des Mietrechtsgesetzes je Quadratmeter Nutzfläche der Wohnungen (Geschäftsräume) nicht übersteigen darf“.
* **§ 62 Abs 1 Z 4 WWFSG:** „aus einem Betrag von jährlich höchstens 6 vH der zum Zeitpunkt des Baubeginns geltenden nach dem
  Bodenwert ermittelten Einheitswertes, sofern die Grundkosten nicht gemäß § 69 Abs. 1 überwälzt wurden.“
* **§ 63 Abs 1 Satz 1 WWFSG:** „Bei nach §§ 12 und 15 geförderten Wohnungen und Geschäftsräumen darf für die Finanzierung der
  angemessenen Gesamtbaukosten nach § 4 Abs. 3 auf Förderungsdauer der Hauptmietzins höchstens mit einem Betrag von insgesamt
  4,97 Euro je Quadratmeter Nutzfläche und Monat begehrt werden, wenn in der Zusicherung nicht ein niedrigerer Betrag als
  höchstzulässig erklärt wurde.“
* **§ 63 Abs 1 Satz 2 und 3 WWFSG:** „Bei Wohnungen in Hochhäusern (§ 7f Bauordnung für Wien) erhöht sich die
  Mietzinsobergrenze um 1 Euro je Quadratmeter Nutzfläche. Wird einer Baugruppe im Sinne des § 2 Z 16 ein Nutzflächenzuschlag
  für Gemeinschaftsräume gewährt, kann auf Förderungsdauer der höchstzulässige Hauptmietzins um bis zu 25 vH erhöht werden.“
* **§ 63 Abs 2 WWFSG:** „Als weiterer Hauptmietzinsbestandteil darf abweichend von § 62 Abs. 3 auf Förderungsdauer zur
  Finanzierung künftiger Erhaltungs- und Verbesserungsarbeiten im Sinne des Mietrechtsgesetzes ein Betrag von höchstens 0,74 Euro
  je Quadratmeter Nutzfläche und Monat begehrt werden.“
* **§ 63 Abs 3 WWFSG:** „Die Beträge nach Abs. 1 erster Satz und Abs. 2 vermindern oder erhöhen sich in dem Maß, das sich aus
  dem Verhältnis des von der Statistik Austria verlautbarten Verbraucherpreisindex 2015 oder des an seine Stelle tretenden Index
  für Juni des laufenden Jahres zum Indexwert Juni 2018 ergibt. Die so veränderten Beträge gelten ab 1. Jänner des folgenden
  Jahres.“
* **§ 63 Abs 4 Satz 1 WWFSG:** „Der Hauptmietzins gemäß Abs. 1 ist auf die geförderten Wohnungen (Geschäftsräume) im Verhältnis
  des Nutzwertes der einzelnen geförderten Wohnungen (des Geschäftsraumes) im Sinne des § 8 des Wohnungseigentumsgesetz 2002
  zum Nutzwert aller geförderten Wohnungen (Geschäftsräume) aufzuteilen.“
* **§ 64 Abs 2 WWFSG (Auszug):** „Für die Dauer der Förderung nach dem zweiten Hauptstück ist bei Überlassung eines im
  Standard angehobenen Mietgegenstandes, der mit wohnungsinnenseitigen Sanierungsmaßnahmen gefördert wurde sowie bei
  Überlassung einer durch Dachgeschoßausbauten, Auf- und Zubauten neu geschaffenen Wohnung die Vereinbarung höchstens eines
  kostendeckenden Mietzinses (Deckungsmiete) zulässig.“ „Im Falle der Vereinbarung einer Deckungsmiete darf als weiterer
  Hauptmietzinsbestandteil auf Förderungsdauer zur Finanzierung künftiger Erhaltungs- und Verbesserungsarbeiten (§§ 3, 4 MRG) ein
  Betrag von höchstens 0,50 Euro je Quadratmeter und Nutzfläche vereinbart werden. Dieser Betrag valorisiert sich gemäß § 63
  Abs. 3 auf Basis des Indexwertes Juni 2009.“
* **§ 64 Abs 2 letzter Satz WWFSG:** „Für Miet- bzw. Nutzungsverträge, die dem WGG unterliegen, gelten die Entgeltbestimmungen
  dieses Bundesgesetzes.“
* **§ 64 Abs 3 WWFSG:** „Im Falle eines befristet abgeschlossenen Hauptmietvertrages im Sinne des § 29 Abs. 1 Z 3 MRG
  vermindert sich der Mietzins nach §§ 62, 63 und 64 Abs. 2 um 25 vH. Wird der befristete Hauptmietvertrag in einen Mietvertrag
  auf unbestimmte Zeit umgewandelt, so gilt die Verminderung ab dem Zeitpunkt der Umwandlung nicht mehr, sofern sie im
  Hauptmietvertrag ziffernmäßig durch Gegenüberstellung des für ein unbefristetes Mietverhältnis zulässigen und des für ein
  befristetes Mietverhältnis unter Berücksichtigung des Befristungsabschlages vereinbarten Hauptmietzinses schriftlich
  ausgewiesen wurde.“
* **§ 64 Abs 6 WWFSG:** „Mietzinsvereinbarungen sind insoweit unwirksam, als der vereinbarte Hauptmietzins den nach Abs. 2 bis 5
  zulässigen Betrag überschreitet. Die Unwirksamkeit ist binnen der jeweiligen Förderungsdauer geltend zu machen.“ „Der Anspruch
  auf Rückforderung der entgegen der Absätze 2 und 5 vereinnahmten Beträge verjährt in drei Jahren, bei befristeten
  Hauptmietverhältnissen beträgt die Verjährungsfrist zehn Jahre.“
* **§ 65 Abs 2 WWFSG:** „Die Zusicherung einer Förderung nach § 15 darf jedoch nur erfolgen, wenn sich der Vermieter
  verpflichtet, die Finanzierung von notwendigen Erhaltungsarbeiten über den in § 63 Abs. 2 genannten Betrag hinausgehend auf
  Dauer von 20 Jahren nicht auf die Mieter zu überwälzen.“
* **§ 66 Z 2 WWFSG (Auszug):** „wurden die Sanierungsmaßnahmen nach Abzug nichtrückzahlbarer Zuschüsse (§ 40 Abs. 1 Z 3) zur
  Gänze aus Eigenmitteln des Vermieters finanziert, kann darüber hinaus ein Betrag für die Tilgung unter Zugrundlegung eines
  Abstattungszeitraumes von mindestens 15 Jahren ausgewiesen werden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Geltungsbeginn

§ 63 hat im RIS vier Fassungen: bis 20. März 2019 (`LWI40001240`: 3,91 Euro und 0,58 Euro, Index Juni 2005, kein
Hochhauszuschlag), ab 21. März 2019 (`LWI40013186`: 4,97 und 0,74 Euro, Hochhauszuschlag), ab 1. März 2024
(`LWI40016731`) und ab 1. Jänner 2025 (`LWI40017134`: Baugruppenzuschlag). Modelliert sind die Beträge 4,97 und 0,74 Euro.
`hoechstmietzinsZulaessig` gibt `none`, wenn der Tag des begehrten Mietzinses oder der Tag der Zusicherung vor dem 21. März
2019 liegt: LGBl. für Wien Nr. 69/2018 Art. VII Abs 1 lässt für davor zugesicherte Förderungen die bisherigen Bestimmungen
gelten (gelesen am 25. Dezember 2026); die alten Beträge (3,91 und 0,58 Euro) rechnet das Modell nicht. LGBl. für Wien
Nr. 42/2024 hat den Baugruppensatz in § 63 Abs 1 und § 63a eingefügt; nach Art. II Abs 2 gelten für alle bei Inkrafttreten
(1. Jänner 2025) bereits zugesicherten Förderungen die bisherigen Bestimmungen. Der Baugruppenzuschlag gilt deshalb nur, wenn
Tag und Zusicherung ab dem 1. Jänner 2025 liegen, sonst nicht. § 64 Abs 2 bis 6 wurden in den gelesenen Fassungen seit dem
1. Juni 2015 gleich gefunden; davor antworten die Funktionen dazu nicht. § 62 steht seit dem 1. Jänner 2014 im RIS; davor
antworten `evbAltZulaessig` und `einheitswertBetragZulaessig` nicht.

## Rechtsprechung

Abgefragt (RIS, 25. Dezember 2026): Norm `WWFSG §63` (Justiz, VwGH) ohne Treffer, ebenso `WohnhaussanierungsG Wr 1989` mit
§§ 62 bis 64; Norm `WWFSG §64` bei der Justiz fünf Rechtssätze; Suchworte `WWFSG` bei Justiz und VwGH (die VwGH-Treffer betreffen
Einkommen, Wohnbeihilfe und Widmung, nicht den Mietzins).

* **OGH RS0119201** (5 Ob 149/04d; zu § 64 Abs 2 Satz 2): »Die Mietzinshöhe ist nur auf Förderungsdauer förderungsrechtlich
  beschränkt.« Das Modell verlangt deshalb `inFoerderungsdauer` und sagt für die Zeit danach nichts (`none`).
* **OGH RS0128965** (5 Ob 1/13b, ECLI:AT:OGH0002:2013:RS0128965): Bei einer geförderten Sanierung größeren Umfangs regeln die
  §§ 62 ff die Mietzinsbildung für die Förderungsdauer bindend; § 64 Abs 2 gilt auch für eine durch Dachgeschossausbau neu
  geschaffene Wohnung. Der Rechtssatz betrifft das Verhältnis zum Wohnungsgemeinnützigkeitsgesetz.
* **OGH RS0131182** (5 Ob 126/16i, ECLI:AT:OGH0002:2016:RS0131182): Die Einhebung eines Betrags für künftige Arbeiten nach
  § 64 Abs 2 braucht eine Vereinbarung: »setzt die Einhebung eines Betrags zur Finanzierung künftiger Erhaltungs- und
  Verbesserungsarbeiten eine entsprechende Vereinbarung voraus«; deshalb ist `vereinbart` in `evbSanierungZulaessig` Pflichtfeld.

## Befunde

* **Der Hochhauszuschlag wird nicht wertgesichert** (`hochhaus_nicht_wertgesichert`): § 63 Abs 3 nennt nur den ersten Satz
  des Abs 1 und Abs 2; der Euro des zweiten Satzes bleibt ein Euro, auch wenn der Index steigt.
* **Die Verjährung des § 64 Abs 6 steht nur für die Sanierungsförderung im Gesetz:** Sie nennt Beträge entgegen den Absätzen 2
  und 5 des § 64; für Überschreitungen nach §§ 62, 63 rechnet dieses Modul keine Frist.
* **Die Befristung mindert auch nach der Umwandlung, wenn der Abschlag nicht ausgewiesen wurde** (`abschlagGilt`).

**Beträge:** 4,97 und 0,74 Euro sind die Ausgangsbeträge aus dem Gesetz (Indexwert Juni 2018), nicht die heutigen; die Module
rechnen die Wertsicherung nur mit dem vom Aufrufer genannten Index. Die Stadt Wien nennt für das Jahr 2026 als Höchstwert
6,55 Euro je m² (zuzüglich 0,97 Euro Erhaltungsbeitrag), für SMART-Wohnungen 4,91 Euro (Seite ‚Miete in geförderten
Neubauten‘, wien.gv.at/wohnen/miete-in-gefoerderten-neubauten, abgerufen am 25. Dezember 2026, Stand der Seite 18. Februar
2026). Das sind gerundete Werte; `musterLage2026` nimmt 6,55 zu 4,97 als Verhältnis (**Lesart**).
`hoechstmietzinsZulaessig` prüft nur die Obergrenze des § 63, nicht die Kostenbindung des § 62 Abs 1.

**Lesarten und Annahmen:** (1) Offen gelassen ist, ob ein in der Zusicherung erklärter niedrigerer Betrag auch den
Hochhauszuschlag ausschließt, ob er wie die 4,97 Euro wertgesichert wird und ob der Baugruppenzuschlag auch auf ihn aufschlägt:
Das Modell rechnet die strengste und die weiteste Lesart und antwortet dazwischen `offen`. (2) *Lesart:* Der Zuschlag von bis zu
25 vH bezieht sich auf die Obergrenze des Abs 1 (mit Hochhauszuschlag), nicht auf den Betrag nach Abs 2. (3) Die
Wertsicherung rechnet das Modell mit dem vom Aufrufer genannten Index (Juni des Vorjahres und Juni 2018) und ohne Rundung.
(4) *Lesart:* Der Befristungsabschlag mindert den ganzen Hauptmietzins einschließlich des Betrags nach § 63 Abs 2 und jeden
seiner Bestandteile nach § 62 Abs 1, auch den aus dem Einheitswert (§ 64 Abs 3 nennt die §§ 62, 63 und 64 Abs 2; § 63a nennt er
nicht). (5) Der
Beginn der Verjährungsfrist steht nicht im Gesetz; er ist Eingabe. Fällt das Ende auf einen Samstag, Sonntag oder Feiertag, ist
die Verschiebung offen; war die Frist in der Zeit der Fristenunterbrechung von 2020 (1. COVID-19-Justiz-Begleitgesetz) offen,
antwortet das Modell knapp nach ihrem Ende `offen`, weil nicht geprüft ist, ob sie diesen Anspruch erfasst. (6) *Lesart:* Am
zwanzigsten Jahrestag der Sperre des § 65 Abs 2 ist offen. (7) Die Anteile nach § 63 Abs 4 und § 64 Abs 4 sind auf den Cent abgerundet.

## Spannungen

### Deckungsmiete bei Verträgen, die dem Wohnungsgemeinnützigkeitsgesetz unterliegen
**Art:** Höchstgericht

**Wortlaut:** § 64 Abs 2 letzter Satz WWFSG: „Für Miet- bzw. Nutzungsverträge, die dem WGG unterliegen, gelten die
Entgeltbestimmungen dieses Bundesgesetzes.“ (`LWI40016732`; in einem Landesgesetz ist mit dem Bundesgesetz das WGG zu verstehen,
*Lesart*)

**Rechtsprechung:** OGH 5 Ob 1/13b, RS0128965, 18. April 2013: »Diese förderungsrechtlichen Bestimmungen gehen für
Förderungsdauer als Spezialbestimmungen den Entgeltsbestimmungen des WGG vor.« Der Rechtssatz betrifft eine Sanierung größeren
Umfangs; ob der Satz des Gesetzes damals schon galt, ist nicht geprüft.

**Modell:** entscheidet nicht; `evbSanierungZulaessig` antwortet bei einem Vertrag, der dem WGG unterliegt, `none`.

## Nicht modelliert

* § 62 Abs 1 Z 1 bis 3 (Tilgung, Verzinsung, Bauzins: Beträge aus der Endabrechnung), Abs 4 (ortsübliches Ausmaß für
  Einstellplätze), Abs 5.
* § 63 Abs 1 Satz 4 (der Grundkostenanteil ist als Betrag `neben` Eingabe), die Ermittlung der Nutzwerte und des
  Aufteilungsschlüssels des Abs 4 (Eingaben), bei Heimen die Aufteilung (§ 63a Abs 2).
* § 64 Abs 5 (Vereinbarungen nach § 16 Abs 10 und 11 MRG), § 65 Abs 1 und 3, § 66 Z 1 und die Verzinsung nach § 44 Abs 2.
* § 29 Abs 4a: Für bestimmte Wohnungen ist in die Zusicherung die Bedingung aufzunehmen, dass sie auch nach Nichtinanspruchnahme
  oder vorzeitiger Rückzahlung der Förderung als gefördert gelten; `inFoerderungsdauer` muss dann der Aufrufer bejahen.
* § 64 Abs 6 Satz 3: Die Geltendmachung nach § 16 Abs 8 MRG bleibt unberührt, soweit sie den Mieter begünstigt; ein `nein` hier
  besagt nichts darüber.
* § 67 (Verfahren vor Gericht oder Schlichtungsstelle), § 68 (Altbauvorhaben nach WFG 1968 und 1984).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 62 bis 66 WWFSG (Mietzins der geförderten Wohnung) | `hoechstmietzins_monoton_miete`, `hochhaus_nicht_wertgesichert`, `anteile_summe_le`

namespace AustrianLawLean.WWFSG.Mietzins

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (rechtzeitigMitOderOhneVerschiebung)

/-! ## Höchstmietzins (§ 63 Abs 1 und 3, § 63a, § 64 Abs 3) -/

/-- Seit diesem Tag stehen 4,97 Euro und der Hochhauszuschlag im Gesetz (§ 63 Abs 1, `LWI40013186`). -/
def inkraft2019 : Datum := ⟨2019, 3, 21⟩

/-- Seit diesem Tag stehen die gelesenen Fassungen des § 62 im RIS. -/
def inkraft62 : Datum := ⟨2014, 1, 1⟩

/-- Ab diesem Tag sind die Absätze 2 bis 6 des § 64 in den gelesenen Fassungen gleich. -/
def inkraft64 : Datum := ⟨2015, 6, 1⟩

/-- Seit diesem Tag stehen der Baugruppenzuschlag, § 63a und die neuen Ausnahmen des § 13 Abs 2 Z 1 im Gesetz (LGBl. für Wien
    Nr. 42/2024 Art. II Abs 1); er trennt auch die bisherigen von den neuen Förderungszusicherungen (Abs 2). -/
def inkraft2025 : Datum := ⟨2025, 1, 1⟩

/-- Die Befristung eines Hauptmietvertrages nach § 64 Abs 3. -/
inductive Befristung where
  /-- Von Anfang an auf unbestimmte Zeit. -/
  | unbefristet
  /-- Befristet nach § 29 Abs 1 Z 3 MRG. -/
  | befristet
  /-- In einen unbefristeten Vertrag umgewandelt; `ausgewiesen`: der Abschlag stand schriftlich und ziffernmäßig im Vertrag. -/
  | umgewandelt (ausgewiesen : Bool)
  deriving DecidableEq, Repr

/-- § 64 Abs 3: Gilt der Abschlag von 25 vH? Nach der Umwandlung nur dann nicht mehr, wenn er ausgewiesen war. -/
def abschlagGilt : Befristung → Bool
  | .unbefristet => false
  | .befristet => true
  | .umgewandelt ausgewiesen => !ausgewiesen

/-- Die Tatsachen zum begehrten Mietzins einer nach §§ 12 oder 15 geförderten Wohnung (§ 63). Beträge in Cent, Nutzfläche in
    Hundertstel Quadratmetern. -/
structure Lage where
  /-- Tag, für den der Mietzins begehrt wird. -/
  tag : Datum
  /-- Tag der Zusicherung der Förderung. -/
  zusicherung : Datum
  /-- Die Förderung läuft noch (OGH RS0119201). -/
  inFoerderungsdauer : Bool
  /-- Gesamte Nutzfläche aller geförderten Wohnungen und Geschäftsräume in Hundertstel m² (§ 63 Abs 1 nennt einen Betrag
      „von insgesamt“). -/
  gesamtflaeche : Nat
  /-- Nutzwert dieser Wohnung (§ 63 Abs 4 Satz 1, § 8 WEG 2002); bei aufrechten Bestandverhältnissen nach Satz 2 ihr Gewicht
      nach dem Aufteilungsschlüssel der Liegenschaft. -/
  nutzwert : Nat
  /-- Summe der Nutzwerte (Gewichte) aller geförderten Wohnungen und Geschäftsräume. -/
  nutzwertSumme : Nat
  /-- Hauptmietzins je Monat (ohne den Betrag nach § 63 Abs 2) in Cent. -/
  miete : Nat
  /-- Verbraucherpreisindex für Juni des Jahres, das vor dem Jahr des Tages liegt (in beliebiger Einheit). -/
  indexNeu : Nat
  /-- Verbraucherpreisindex Juni 2018 in derselben Einheit. -/
  indexBasis : Nat
  /-- Hochhaus nach § 7f BO für Wien. -/
  hochhaus : Bool
  /-- Ein in der Zusicherung erklärter niedrigerer Höchstbetrag in Cent je m² und Monat. -/
  zusicherungsBetrag : Option Nat
  /-- Zuschlag für die Baugruppe in Prozent (§ 63 Abs 1 Satz 3); `none`: kein Nutzflächenzuschlag. -/
  baugruppenZuschlag : Option Nat
  /-- Zulässiger Betrag für den Grundkostenanteil in Cent je Monat (§ 63 Abs 1 Satz 4). -/
  neben : Nat
  /-- Befristung (§ 64 Abs 3). -/
  befristung : Befristung
  deriving Repr

/-- § 63 Abs 1 und 3: Obergrenze je m² als Bruch mit dem Nenner `indexBasis` (Cent mal Index), ohne Zusicherung. Der
    Hochhauszuschlag von 100 Cent wird nicht wertgesichert. -/
def obergrenzeZaehler (indexNeu indexBasis : Nat) (hochhaus : Bool) : Nat :=
  497 * indexNeu + (if hochhaus then 100 * indexBasis else 0)

/-- § 63 Abs 1: die strengste und die weiteste Lesart der Obergrenze (Zähler, Nenner `indexBasis`) bei einem in der Zusicherung
    erklärten niedrigeren Betrag: ob er wertgesichert wird und ob der Hochhauszuschlag hinzukommt. Ohne Erklärung oder bei nicht
    niedrigerem Betrag sind beide gleich. -/
def zaehlerLesarten (l : Lage) : Nat × Nat :=
  let ohne := obergrenzeZaehler l.indexNeu l.indexBasis l.hochhaus
  match l.zusicherungsBetrag with
  | none => (ohne, ohne)
  | some z =>
    let gesetz := 497 * l.indexNeu
    if z * l.indexBasis < gesetz then
      let fest := z * l.indexBasis
      let gesichert := min (z * l.indexNeu) gesetz
      (min fest gesichert, max fest gesichert + (if l.hochhaus then 100 * l.indexBasis else 0))
    else (ohne, ohne)

/-- § 63 Abs 1 Satz 3: Prozentsatz des Baugruppenzuschlags, der höchstens in Betracht kommt (bis 25, nur bei Tag und Zusicherung
    ab 2025; LGBl. für Wien Nr. 42/2024 Art. II Abs 2). -/
def zuschlagMoeglich (l : Lage) : Nat :=
  match l.baugruppenZuschlag with
  | some p => if Datum.le inkraft2025 l.tag && Datum.le inkraft2025 l.zusicherung then min p 25 else 0
  | none => 0

/-- § 63 Abs 1 Satz 3: Prozentsatz, der jedenfalls gilt: nicht auf einen erklärten niedrigeren Betrag (Lesart offen). -/
def zuschlagSicher (l : Lage) : Nat :=
  if (zaehlerLesarten l).1 ≠ obergrenzeZaehler l.indexNeu l.indexBasis l.hochhaus then 0
  else zuschlagMoeglich l

/-- Passt der begehrte Hauptmietzins unter eine Obergrenze je m² mit Zähler `n` und `p` vH Zuschlag? Nebenbetrag und
    Befristungsabschlag sind eingerechnet (ohne Rundung). § 63 Abs 4: Der Betrag je m² mal Gesamtfläche wird im Verhältnis
    `nutzwert` zu `nutzwertSumme` auf die Wohnung aufgeteilt. -/
def passt (l : Lage) (n p : Nat) : Bool :=
  let zaehler := n * (100 + p) * l.gesamtflaeche * l.nutzwert + l.neben * (l.indexBasis * 10000) * l.nutzwertSumme
  let faktor := if abschlagGilt l.befristung then 3 else 4
  decide (l.miete * (l.indexBasis * 10000) * 4 * l.nutzwertSumme ≤ zaehler * faktor)

/-- § 63 Abs 1 und 4: Liegt der begehrte Hauptmietzins nicht über der Obergrenze des § 63? Die Kostenbindung des § 62 Abs 1
    kann ihn niedriger begrenzen und ist nicht geprüft. `none`: außerhalb der modellierten Fassung oder der Förderungsdauer oder
    ohne brauchbare Nutzwerte. `offen`, wenn die strengste und die weiteste Lesart verschieden antworten. -/
def hoechstmietzinsZulaessig (l : Lage) : Option Wertung :=
  if Datum.lt l.tag inkraft2019 || Datum.lt l.zusicherung inkraft2019 then none
  else if !l.inFoerderungsdauer then none
  else if l.nutzwertSumme = 0 || l.nutzwertSumme < l.nutzwert then none
  else
    let (streng, weit) := zaehlerLesarten l
    some (if passt l streng (zuschlagSicher l) then .ja else if passt l weit (zuschlagMoeglich l) then .offen else .nein)

/-- Muster: eine einzige geförderte Wohnung mit 70 m² (Nutzwertanteil 1 von 1), Index unverändert, kein Zuschlag;
    70 · 4,97 Euro = 347,90 Euro. -/
def musterLage : Lage :=
  { tag := ⟨2026, 3, 1⟩, zusicherung := ⟨2020, 5, 1⟩, inFoerderungsdauer := true, gesamtflaeche := 7000, nutzwert := 1,
    nutzwertSumme := 1, miete := 34790,
    indexNeu := 1000, indexBasis := 1000, hochhaus := false, zusicherungsBetrag := none, baugruppenZuschlag := none,
    neben := 0, befristung := .unbefristet }

/-- Der Zuschlag kommt schon am 1. Jänner 2025 in Betracht. -/
example : zuschlagMoeglich { musterLage with
    tag := ⟨2025, 1, 1⟩, zusicherung := ⟨2025, 1, 1⟩, baugruppenZuschlag := some 25 } = 25 := by decide

/-- Das Muster mit dem von der Stadt Wien für 2026 veröffentlichten Höchstwert von 6,55 Euro je m² (siehe Kopf). -/
def musterLage2026 : Lage := { musterLage with indexNeu := 655, indexBasis := 497 }

/-- 70 m² mal 6,55 Euro sind 458,50 Euro; befristet 343,875 Euro. -/
example : hoechstmietzinsZulaessig { musterLage2026 with miete := 45850 } = some .ja ∧
    hoechstmietzinsZulaessig { musterLage2026 with miete := 45851 } = some .nein ∧
    hoechstmietzinsZulaessig { musterLage2026 with befristung := .befristet, miete := 34387 } = some .ja ∧
    hoechstmietzinsZulaessig { musterLage2026 with befristung := .befristet, miete := 34388 } = some .nein := by decide

/-- Beide Seiten der Grenze: 347,90 Euro zulässig, 347,91 nicht. -/
example : hoechstmietzinsZulaessig musterLage = some .ja ∧
    hoechstmietzinsZulaessig { musterLage with miete := 34791 } = some .nein := by decide

/-- Aufteilung nach Nutzwert: zwei Wohnungen mit zusammen 140 m², Nutzwerte 80 und 60: auf die erste entfallen bis zu
    397,60 Euro, auch wenn sie nur 70 m² hat. -/
example :
    let l := { musterLage with gesamtflaeche := 14000, nutzwert := 80, nutzwertSumme := 140 }
    hoechstmietzinsZulaessig { l with miete := 39760 } = some .ja ∧
    hoechstmietzinsZulaessig { l with miete := 39761 } = some .nein ∧
    hoechstmietzinsZulaessig { l with nutzwertSumme := 0 } = none := by decide

/-- Vor dem 21. März 2019 (Tag oder Zusicherung) und nach Ende der Förderung sagt das Modell nichts. -/
example : hoechstmietzinsZulaessig { musterLage with tag := ⟨2019, 3, 20⟩ } = none ∧
    hoechstmietzinsZulaessig { musterLage with zusicherung := ⟨2019, 3, 20⟩ } = none ∧
    hoechstmietzinsZulaessig { musterLage with inFoerderungsdauer := false } = none := by decide

/-- Befristet: ein Viertel weniger (347,90 · 3/4 = 260,925 Euro); umgewandelt ohne Ausweis bleibt es dabei. -/
example : hoechstmietzinsZulaessig { musterLage with befristung := .befristet, miete := 26092 } = some .ja ∧
    hoechstmietzinsZulaessig { musterLage with befristung := .befristet, miete := 26093 } = some .nein ∧
    hoechstmietzinsZulaessig { musterLage with befristung := .umgewandelt false, miete := 26093 } = some .nein ∧
    hoechstmietzinsZulaessig { musterLage with befristung := .umgewandelt true, miete := 34790 } = some .ja := by decide

/-- Hochhaus mit Zusicherung von 4,00 Euro: bis 280 Euro jedenfalls zulässig, über 350 Euro nicht, dazwischen offen. -/
example :
    let l := { musterLage with hochhaus := true, zusicherungsBetrag := some 400 }
    hoechstmietzinsZulaessig { l with miete := 28000 } = some .ja ∧
    hoechstmietzinsZulaessig { l with miete := 28001 } = some .offen ∧
    hoechstmietzinsZulaessig { l with miete := 35000 } = some .offen ∧
    hoechstmietzinsZulaessig { l with miete := 35001 } = some .nein := by decide

/-- Erklärte 4,00 Euro bei um 30 vH gestiegenem Index: bis 280 Euro jedenfalls, bis 364 Euro (wertgesichert) offen. -/
example :
    let l := { musterLage with indexNeu := 1300, zusicherungsBetrag := some 400 }
    hoechstmietzinsZulaessig { l with miete := 28000 } = some .ja ∧
    hoechstmietzinsZulaessig { l with miete := 36400 } = some .offen ∧
    hoechstmietzinsZulaessig { l with miete := 36401 } = some .nein := by decide

/-- Baugruppe 2026 mit 25 vH: 347,90 · 1,25 = 434,875 Euro; bei Zusicherung vor 2025 gilt der Zuschlag nicht. -/
example :
    let l := { musterLage with zusicherung := ⟨2025, 6, 1⟩, baugruppenZuschlag := some 40 }
    hoechstmietzinsZulaessig { l with miete := 43487 } = some .ja ∧
    hoechstmietzinsZulaessig { l with miete := 43488 } = some .nein ∧
    hoechstmietzinsZulaessig { l with zusicherung := ⟨2024, 12, 31⟩, miete := 34791 } = some .nein ∧
    hoechstmietzinsZulaessig { l with zusicherung := ⟨2024, 12, 31⟩, miete := 34790 } = some .ja ∧
    hoechstmietzinsZulaessig { l with zusicherung := ⟨2025, 1, 1⟩, miete := 43487 } = some .ja ∧
    hoechstmietzinsZulaessig { l with tag := ⟨2024, 12, 31⟩, miete := 34791 } = some .nein := by decide

/-- **Satz (je niedriger, desto eher):** Passt ein Mietzins unter eine Obergrenze (`passt`), so passt jeder niedrigere. -/
theorem hoechstmietzins_monoton_miete (l : Lage) (n p m : Nat) (hm : m ≤ l.miete) (h : passt l n p = true) :
    passt { l with miete := m } n p = true := by
  unfold passt at h ⊢
  simp only [decide_eq_true_eq] at h ⊢
  exact Nat.le_trans (Nat.mul_le_mul_right _ (Nat.mul_le_mul_right 4 (Nat.mul_le_mul_right _ hm))) h

example : passt { musterLage with miete := 30000 } 497000 0 = true :=
  hoechstmietzins_monoton_miete musterLage 497000 0 30000 (by decide) (by decide)

/-- **Satz (Hochhaus):** Der Unterschied zwischen Hochhaus und anderem Haus ist bei jedem Index genau ein Euro (in Zählereinheiten
    100 mal `indexBasis`): Der Zuschlag wächst nicht mit dem Index. -/
theorem hochhaus_nicht_wertgesichert (i b : Nat) :
    obergrenzeZaehler i b true = obergrenzeZaehler i b false + 100 * b := by
  simp [obergrenzeZaehler]

example : obergrenzeZaehler 1300 1000 true = obergrenzeZaehler 1300 1000 false + 100000 :=
  hochhaus_nicht_wertgesichert 1300 1000

/-- **Satz (Befristung bleibt), ausgewiesen** (entfaltet nur die Definition): Nach der Umwandlung ohne schriftlichen Ausweis gilt der Abschlag wie vor ihr. -/
theorem befristung_bleibt : abschlagGilt (.umgewandelt false) = abschlagGilt .befristet := rfl

/-! ## Heime (§ 63a) -/

/-- § 63a Abs 1: Höchstbetrag für Wohnheime nach § 12, je m² Nutzfläche (§ 2 Z 9a) und Monat: 4,97 Euro, nach § 63a Abs 2
    sinngemäß mit § 63 Abs 3 wertgesichert (Zähler je m² insgesamt; die Aufteilung nach Nutzwert ist für Heime nicht gerechnet). `none`: keine Förderungsdauer, Tag oder Zusicherung vor 2025, ein in der
    Zusicherung erklärter niedrigerer Betrag (dann gilt dieser, hier nicht gerechnet) oder ein Heim, in dem mindestens die Hälfte
    der Wohn- und Zimmereinheiten für Bewohner mit sozialer Betreuung vorgesehen ist (Satz 2). -/
def heimObergrenzeZaehler (tag zusicherung : Datum) (inFoerderungsdauer : Bool) (zusicherungsBetrag : Option Nat)
    (betreuteEinheiten alleEinheiten indexNeu indexBasis : Nat) : Option Nat :=
  if Datum.lt tag inkraft2025 || Datum.lt zusicherung inkraft2025 || !inFoerderungsdauer then none
  else if alleEinheiten ≤ 2 * betreuteEinheiten then none
  else if zusicherungsBetrag.any (fun z => decide (z * indexBasis < 497 * indexNeu)) then none
  else some (497 * indexNeu)

/-- Genau die Hälfte betreuter Einheiten schließt die Bestimmung aus, eine weniger nicht. -/
example : heimObergrenzeZaehler ⟨2026, 1, 1⟩ ⟨2025, 1, 1⟩ true none 50 100 1000 1000 = none ∧
    heimObergrenzeZaehler ⟨2026, 1, 1⟩ ⟨2025, 1, 1⟩ true none 49 100 1000 1000 = some 497000 ∧
    heimObergrenzeZaehler ⟨2026, 1, 1⟩ ⟨2024, 12, 31⟩ true none 0 100 1000 1000 = none ∧
    heimObergrenzeZaehler ⟨2026, 1, 1⟩ ⟨2025, 1, 1⟩ true (some 400) 0 100 1000 1000 = none := by decide

/-! ## Erhaltungs- und Verbesserungsbetrag (§ 62 Abs 3, § 63 Abs 2, § 64 Abs 2) -/

/-- § 64 Abs 3: Viertel des Höchstbetrags, das bleibt: 3 bei Befristungsabschlag, sonst 4. -/
def viertel (b : Befristung) : Nat := if abschlagGilt b then 3 else 4

/-- § 63 Abs 2 und 3: Betrag je Monat (Cent) für künftige Arbeiten bei Förderung nach §§ 12 und 15: höchstens 0,74 Euro je m²,
    wertgesichert, bei Befristung um 25 vH gemindert (§ 64 Abs 3). `none` außerhalb der Förderungsdauer oder vor dem 21. März
    2019 (Tag oder Zusicherung). -/
def evbNeubauZulaessig (tag zusicherung : Datum) (inFoerderungsdauer : Bool) (befristung : Befristung)
    (betrag flaeche indexNeu indexBasis : Nat) : Option Bool :=
  if Datum.lt tag inkraft2019 || Datum.lt zusicherung inkraft2019 || !inFoerderungsdauer then none
  else some (decide (betrag * (indexBasis * 100) * 4 ≤ 74 * indexNeu * flaeche * viertel befristung))

/-- 70 m²: 51,80 Euro zulässig, 51,81 nicht; befristet 38,85 Euro. -/
example : evbNeubauZulaessig ⟨2026, 1, 1⟩ ⟨2020, 1, 1⟩ true .unbefristet 5180 7000 1000 1000 = some true ∧
    evbNeubauZulaessig ⟨2026, 1, 1⟩ ⟨2020, 1, 1⟩ true .unbefristet 5181 7000 1000 1000 = some false ∧
    evbNeubauZulaessig ⟨2026, 1, 1⟩ ⟨2020, 1, 1⟩ true .befristet 3885 7000 1000 1000 = some true ∧
    evbNeubauZulaessig ⟨2026, 1, 1⟩ ⟨2020, 1, 1⟩ true .befristet 3886 7000 1000 1000 = some false := by decide

/-- § 62 Abs 3 (Förderung nach dem I. Hauptstück außerhalb der §§ 12 und 15): höchstens ein Drittel, wenn die
    Benützungsbewilligung mindestens zehn Jahre zurückliegt, sonst ein Fünftel des Mietzinses nach § 15a Abs 3 Z 2 MRG
    (`kategorieBetragBCent` je m² und Monat, Eingabe), bei Befristung gemindert. `none` außerhalb der Förderungsdauer und vor
    dem 1. Jänner 2014. -/
def evbAltZulaessig (benuetzungsbewilligung tag : Datum) (inFoerderungsdauer : Bool) (befristung : Befristung)
    (betrag flaeche kategorieBetragBCent : Nat) : Option Bool :=
  if Datum.lt tag inkraft62 || !inFoerderungsdauer then none
  else
    let teiler := if Datum.le (Datum.plusJahre benuetzungsbewilligung 10) tag then 3 else 5
    some (decide (teiler * betrag * 100 * 4 ≤ kategorieBetragBCent * flaeche * viertel befristung))

/-- Am zehnten Jahrestag gilt das Drittel, am Tag davor das Fünftel (100 m², 3,00 Euro je m²: 100 Euro bzw. 60 Euro). -/
example : evbAltZulaessig ⟨2000, 6, 1⟩ ⟨2013, 12, 31⟩ true .unbefristet 1 10000 300 = none ∧
    evbAltZulaessig ⟨2000, 6, 1⟩ ⟨2014, 1, 1⟩ true .unbefristet 1 10000 300 = some true ∧
    evbAltZulaessig ⟨2015, 6, 1⟩ ⟨2025, 6, 1⟩ true .unbefristet 10000 10000 300 = some true ∧
    evbAltZulaessig ⟨2015, 6, 1⟩ ⟨2025, 5, 31⟩ true .unbefristet 10000 10000 300 = some false ∧
    evbAltZulaessig ⟨2015, 6, 1⟩ ⟨2025, 5, 31⟩ true .unbefristet 6000 10000 300 = some true := by decide

/-- Einen Cent über dem Drittel und über dem Fünftel nicht mehr. -/
example : evbAltZulaessig ⟨2015, 6, 1⟩ ⟨2025, 6, 1⟩ true .unbefristet 10001 10000 300 = some false ∧
    evbAltZulaessig ⟨2015, 6, 1⟩ ⟨2025, 5, 31⟩ true .unbefristet 6001 10000 300 = some false := by decide

/-- § 62 Abs 1 Z 4: der Betrag aus dem Einheitswert, jährlich höchstens 6 vH, nur wenn die Grundkosten nicht nach § 69 Abs 1
    überwälzt wurden, auf Förderungsdauer; bei Befristung um 25 vH gemindert (§ 64 Abs 3). `none` außerhalb der Förderungsdauer
    und vor dem 1. Jänner 2014. -/
def einheitswertBetragZulaessig (tag : Datum) (inFoerderungsdauer grundkostenUeberwaelzt : Bool) (befristung : Befristung)
    (jahresbetrag einheitswert : Nat) : Option Bool :=
  if Datum.lt tag inkraft62 || !inFoerderungsdauer then none
  else if grundkostenUeberwaelzt then some (decide (jahresbetrag = 0))
  else some (decide (jahresbetrag * 100 * 4 ≤ 6 * einheitswert * viertel befristung))

example : einheitswertBetragZulaessig ⟨2026, 1, 1⟩ true false .unbefristet 60000 1000000 = some true ∧
    einheitswertBetragZulaessig ⟨2026, 1, 1⟩ true false .unbefristet 60001 1000000 = some false ∧
    einheitswertBetragZulaessig ⟨2026, 1, 1⟩ true false .befristet 45000 1000000 = some true ∧
    einheitswertBetragZulaessig ⟨2026, 1, 1⟩ true false .befristet 45001 1000000 = some false ∧
    einheitswertBetragZulaessig ⟨2026, 1, 1⟩ true false (.umgewandelt false) 45001 1000000 = some false ∧
    einheitswertBetragZulaessig ⟨2026, 1, 1⟩ true false (.umgewandelt true) 60000 1000000 = some true ∧
    einheitswertBetragZulaessig ⟨2026, 1, 1⟩ true true .unbefristet 1 1000000 = some false ∧
    einheitswertBetragZulaessig ⟨2026, 1, 1⟩ false false .unbefristet 1 1000000 = none ∧
    einheitswertBetragZulaessig ⟨2013, 12, 31⟩ true false .unbefristet 1 1000000 = none ∧
    einheitswertBetragZulaessig ⟨2014, 1, 1⟩ true false .unbefristet 1 1000000 = some true := by decide

/-- § 64 Abs 2 (Sanierungsförderung): Betrag für künftige Arbeiten bei vereinbarter Deckungsmiete: nur mit Vereinbarung
    (RS0131182), höchstens 0,50 Euro je m², wertgesichert ab Juni 2009, bei Befristung gemindert. `none` außerhalb der
    Förderungsdauer und ohne Deckungsmiete: Dazu sagt Abs 2 nichts (§§ 18 ff MRG und § 14 WGG bleiben unberührt). Ebenso `none`
    bei einem Miet- oder Nutzungsvertrag, der dem WGG unterliegt (`wggVertrag`; Abs 2 letzter Satz, Spannung im Kopf), und vor
    dem 1. Juni 2015. -/
def evbSanierungZulaessig (tag : Datum) (inFoerderungsdauer deckungsmiete wggVertrag vereinbart : Bool) (befristung : Befristung)
    (betrag flaeche indexNeu indexBasis2009 : Nat) : Option Bool :=
  if Datum.lt tag inkraft64 || !inFoerderungsdauer || !deckungsmiete || wggVertrag then none
  else if !vereinbart then some (decide (betrag = 0))
  else some (decide (betrag * (indexBasis2009 * 100) * 4 ≤ 50 * indexNeu * flaeche * viertel befristung))

example : evbSanierungZulaessig ⟨2026, 1, 1⟩ true true false true .unbefristet 3500 7000 1000 1000 = some true ∧
    evbSanierungZulaessig ⟨2026, 1, 1⟩ true true false true .unbefristet 3501 7000 1000 1000 = some false ∧
    evbSanierungZulaessig ⟨2026, 1, 1⟩ true true false true .befristet 2626 7000 1000 1000 = some false ∧
    evbSanierungZulaessig ⟨2026, 1, 1⟩ true true false false .unbefristet 1 7000 1000 1000 = some false ∧
    evbSanierungZulaessig ⟨2026, 1, 1⟩ true false false true .unbefristet 1 7000 1000 1000 = none ∧
    evbSanierungZulaessig ⟨2026, 1, 1⟩ true true true true .unbefristet 1 7000 1000 1000 = none ∧
    evbSanierungZulaessig ⟨2015, 5, 31⟩ true true false true .unbefristet 1 7000 1000 1000 = none ∧
    evbSanierungZulaessig ⟨2015, 6, 1⟩ true true false true .unbefristet 1 7000 1000 1000 = some true := by decide

/-! ## Unwirksamkeit und Rückforderung (§ 64 Abs 6) -/

/-- § 64 Abs 6 Satz 1: der Teil einer Vereinbarung, der den nach Abs 2 bis 5 zulässigen Betrag überschreitet. -/
def unwirksamCent (vereinbart zulaessig : Nat) : Nat := vereinbart - zulaessig

/-- **Satz:** Unwirksam ist nur der Überschuss: Vereinbart minus unwirksam ist nie mehr als zulässig. -/
theorem wirksam_le (v z : Nat) : v - unwirksamCent v z ≤ z := by
  unfold unwirksamCent; omega

example : unwirksamCent 50000 40000 = 10000 ∧ unwirksamCent 30000 40000 = 0 := by decide

/-- § 64 Abs 6 Satz 2: Ist die Unwirksamkeit binnen der Förderungsdauer geltend gemacht (Ende `foerderEnde`)? Am Tag nach einem
    Ende an einem freien Tag kann das offen sein. -/
def binnenFoerderungsdauer (foerderEnde geltendGemacht : Datum) : Wertung :=
  rechtzeitigMitOderOhneVerschiebung foerderEnde geltendGemacht

/-- § 64 Abs 6 Satz 4: drei, bei befristeten Hauptmietverhältnissen zehn Jahre ab `beginn` (Eingabe). -/
def verjaehrungsJahre (befristet : Bool) : Nat := if befristet then 10 else 3

/-- § 64 Abs 6 Satz 4: Ist die Rückforderung am Tag `geltend` noch nicht verjährt? Nur für Beträge entgegen § 64 Abs 2 und 5.
    Bei einem Beginn vor dem 1. Juni 2015 (ältere Fassungen nicht gelesen) `offen`. -/
def rueckforderungUnverjaehrt (beginn : Datum) (befristet : Bool) (geltend : Datum) : Wertung :=
  if Datum.lt beginn inkraft64 then .offen else
  let ende := Datum.plusJahre beginn (verjaehrungsJahre befristet)
  let r := rechtzeitigMitOderOhneVerschiebung ende geltend
  -- Frist lief während der Unterbrechung 2020 und ist knapp überschritten: offen (Lesart (5)).
  if r = .nein && Datum.le beginn ⟨2020, 4, 30⟩ && Datum.le ⟨2020, 3, 22⟩ ende && Datum.le geltend (Datum.plusTage ende 45) then .offen
  else r

/-- Beginn 2. Juni 2025 (ein Montag): unbefristet bis 2. Juni 2028, befristet bis 2035. -/
example : rueckforderungUnverjaehrt ⟨2025, 6, 2⟩ false ⟨2028, 6, 2⟩ = .ja ∧
    rueckforderungUnverjaehrt ⟨2025, 6, 2⟩ false ⟨2028, 6, 6⟩ = .nein ∧
    rueckforderungUnverjaehrt ⟨2025, 6, 2⟩ true ⟨2028, 6, 6⟩ = .ja := by decide

/-- Vor der gelesenen Fassung offen. -/
example : rueckforderungUnverjaehrt ⟨2015, 5, 31⟩ false ⟨2030, 1, 1⟩ = .offen ∧
    rueckforderungUnverjaehrt ⟨2015, 6, 1⟩ false ⟨2030, 1, 1⟩ = .nein := by decide

/-- Beginn 2. Jänner 2018, Ende 2. Jänner 2021: ein Monat später offen, ein Jahr später verjährt. -/
example : rueckforderungUnverjaehrt ⟨2018, 1, 2⟩ false ⟨2021, 2, 1⟩ = .offen ∧
    rueckforderungUnverjaehrt ⟨2018, 1, 2⟩ false ⟨2022, 1, 3⟩ = .nein := by decide +kernel

/-- Ränder der Lesart (5): Beginn bis 30. April 2020, Fristende ab 22. März 2020, höchstens 45 Tage darüber. -/
example : rueckforderungUnverjaehrt ⟨2020, 4, 30⟩ false ⟨2023, 5, 30⟩ = .offen ∧
    rueckforderungUnverjaehrt ⟨2020, 5, 1⟩ false ⟨2023, 5, 30⟩ = .nein ∧
    rueckforderungUnverjaehrt ⟨2017, 3, 22⟩ false ⟨2020, 4, 6⟩ = .offen ∧
    rueckforderungUnverjaehrt ⟨2017, 3, 21⟩ false ⟨2020, 4, 6⟩ = .nein ∧
    rueckforderungUnverjaehrt ⟨2018, 1, 2⟩ false ⟨2021, 2, 16⟩ = .offen ∧
    rueckforderungUnverjaehrt ⟨2018, 1, 2⟩ false ⟨2021, 2, 17⟩ = .nein := by decide +kernel

/-! ## Aufteilung nach Anteilen (§ 62 Abs 2, § 63 Abs 4, § 64 Abs 4) -/

/-- Anteil eines Mietobjekts an einem Gesamtbetrag nach dem Verhältnis `gewicht` zu `summe` (Baukostenanteil, Nutzwert oder
    Nutzfläche), auf den Cent abgerundet. `none`: keine Gewichte. -/
def anteil (gesamt gewicht summe : Nat) : Option Nat :=
  if summe = 0 then none else some (gesamt * gewicht / summe)

example : anteil 100000 70 210 = some 33333 ∧ anteil 100000 70 0 = none := by decide

/-- Hilfssatz: Die abgerundeten Quotienten summieren sich nie über den Quotienten der Summe. -/
theorem anteile_summe_le_aux (g s : Nat) (w : List Nat) :
    (w.map (fun x => g * x / s)).sum * s ≤ g * w.sum := by
  induction w with
  | nil => simp
  | cons a t ih =>
    simp only [List.map_cons, List.sum_cons, Nat.add_mul, Nat.mul_add]
    exact Nat.add_le_add (Nat.div_mul_le_self _ _) ih

/-- **Satz (nie mehr als das Ganze):** Teilt man einen Betrag auf Objekte mit den Gewichten `w` auf, so ist die Summe der
    abgerundeten Anteile nie größer als der Betrag. -/
theorem anteile_summe_le (g : Nat) (w : List Nat) (h : 0 < w.sum) :
    (w.map (fun x => g * x / w.sum)).sum ≤ g :=
  Nat.le_of_mul_le_mul_right (anteile_summe_le_aux g w.sum w) h

example : ([70, 70, 70].map (fun x => 100000 * x / [70, 70, 70].sum)).sum ≤ 100000 :=
  anteile_summe_le 100000 [70, 70, 70] (by decide)

/-! ## Erhaltungsarbeiten bei Förderung nach § 15 (§ 65 Abs 2) und Tilgung (§ 66 Z 2) -/

/-- § 65 Abs 2: Läuft am Tag `tag` noch die Sperre von 20 Jahren ab `beginn`, in der notwendige Erhaltungsarbeiten nicht über den
    Betrag des § 63 Abs 2 hinaus überwälzt werden? Beginn: Eingabe; am zwanzigsten Jahrestag offen. -/
def sperre20Jahre (beginn tag : Datum) : Wertung :=
  if Datum.lt tag beginn then .nein
  else if Datum.lt tag (Datum.plusJahre beginn 20) then .ja
  else if tag = Datum.plusJahre beginn 20 then .offen
  else .nein

example : sperre20Jahre ⟨2010, 3, 1⟩ ⟨2030, 2, 28⟩ = .ja ∧ sperre20Jahre ⟨2010, 3, 1⟩ ⟨2030, 3, 1⟩ = .offen ∧
    sperre20Jahre ⟨2010, 3, 1⟩ ⟨2030, 3, 2⟩ = .nein ∧ sperre20Jahre ⟨2010, 3, 1⟩ ⟨2009, 1, 1⟩ = .nein := by decide

/-- § 66 Z 2: Ein Betrag für die Tilgung der Eigenmittel darf nur ausgewiesen werden, wenn nach Abzug nichtrückzahlbarer Zuschüsse alles aus Eigenmitteln
    des Vermieters finanziert ist, und dann mit einem Abstattungszeitraum von mindestens 15 Jahren. -/
def tilgungAusweisbar (ganzAusEigenmitteln : Bool) (jahre : Nat) : Bool :=
  ganzAusEigenmitteln && decide (15 ≤ jahre)

example : tilgungAusweisbar true 15 = true ∧ tilgungAusweisbar true 14 = false ∧ tilgungAusweisbar false 20 = false := by
  decide

end AustrianLawLean.WWFSG.Mietzins
