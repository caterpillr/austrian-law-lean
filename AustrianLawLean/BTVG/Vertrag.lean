import AustrianLawLean.BTVG.Treuhaender
import AustrianLawLean.Grundlagen.Fristende

/-!
# Bauträgervertrag: Begriffe, Form, Vertragsinhalt, Preis, Rücktritt des Bauträgers (§§ 1 bis 4, 6 BTVG)

Fassung: RIS, geltende Fassung am 22. Dezember 2026, CC BY 4.0. Bauträgervertragsgesetz (BTVG, Gesetzesnummer `10003474`):
§ 1 (`NOR40097176`) ab 1. 7. 2008, § 2 (`NOR12039316`), § 3 (`NOR12039317`), § 4 (`NOR40097178`) ab 1. 7. 2008,
§ 6 (`NOR40097182`) ab 1. 7. 2008.

Gerechnet wird das Recht für Bauträgerverträge, die nach dem 30. Juni 2008 abgeschlossen werden (§ 18 Abs 6 BTVG,
`BTVG.Uebergang.regime`); §§ 2 und 3 sind seit 1997 unverändert. Die Schwelle des § 1 Abs 1 Satz 1 steht in
`BTVG.Ratenplan.anwendbar`, der Haftrücklass (§ 4 Abs 4) in `BTVG.Ratenplan`, die Rücktrittsrechte des Erwerbers (§ 5) in
`BTVG.Ruecktritt`.

Zitate:
* **§ 1 Abs 1 Satz 1 BTVG:** „Dieses Bundesgesetz ist auf Bauträgerverträge anzuwenden, bei denen der Erwerber vor der Fertigstellung vereinbarungsgemäß Zahlungen von mehr als 150 Euro pro Quadratmeter Nutzfläche (§ 2 Abs. 7 und § 7 WEG 2002) an den Bauträger oder an Dritte entrichten muss.“
* **§ 1 Abs 1 Satz 2 BTVG:** „Dabei sind auch solche Zahlungen an den Bauträger oder an Dritte zu berücksichtigen, die der Erwerber für vom Bauträger angebotene oder vorgegebene Sonder- oder Zusatzleistungen entrichten muss.“
* **§ 1 Abs 2 Satz 1 BTVG:** „Andere Vorschriften, die für den Erwerber günstiger sind, bleiben unberührt.“
* **§ 1 Abs 2 Satz 2 BTVG:** „Die Bestimmungen dieses Bundesgesetzes können nicht zum Nachteil des Erwerbers abbedungen werden, wenn dieser Verbraucher (§ 1 Abs. 1 Z 2 KSchG) ist.“
* **§ 2 Abs 1 BTVG:** „Ein Bauträgervertrag ist ein Vertrag über den Erwerb des Eigentums, des Wohnungseigentums, des Baurechts, des Bestandrechts oder eines sonstigen Nutzungsrechts einschließlich Leasings an zu errichtenden oder durchgreifend zu erneuernden Gebäuden, Wohnungen oder Geschäftsräumen.“
* **§ 2 Abs 2 BTVG:** „Bauträger ist, wer sich verpflichtet, einem Erwerber die in Abs. 1 genannten Rechte einzuräumen.“
* **§ 2 Abs 3 BTVG:** „Erwerber ist, wem Ansprüche auf den Erwerb der in Abs. 1 genannten Rechte gegen den Bauträger zustehen sollen.“
* **§ 2 Abs 4 BTVG:** „Ein Bauträgervertrag (Abs. 1) liegt auch dann vor, wenn zwar der Erwerber sein Recht an der Liegenschaft von einem Dritten erwirbt, dieser Vertrag aber mit dem Vertrag über die Errichtung oder durchgreifende Erneuerung des Gebäudes, der Wohnung oder des Geschäftsraums eine wirtschaftliche Einheit bildet.“
* **§ 3 Abs 1 BTVG:** „Der Bauträgervertrag bedarf der Schriftform.“
* **§ 3 Abs 2 BTVG:** „Auf den Mangel der Form kann sich nur der Erwerber bis zum Ende der Sicherungspflicht (§ 7 Abs. 5) berufen.“
* **§ 4 Abs 1 Satz 1 BTVG:** „Der Bauträgervertrag muss jedenfalls folgende Punkte enthalten:“
* **§ 4 Abs 1 Z 1 BTVG:** „das Gebäude, die Wohnung oder den Geschäftsraum samt Zugehör (eigentlicher Vertragsgegenstand) und die vom Erwerber gewöhnlich nutzbaren Teile der Gesamtanlage, wobei das Ausmaß, die Lage und die Widmung des eigentlichen Vertragsgegenstandes und der Anlage jeweils bestimmt zu bezeichnen und aussagekräftige Pläne, Baubeschreibungen sowie eine Beschreibung der Ausstattung und ihres Zustandes zu Grunde zu legen und zu übergeben sind;“
* **§ 4 Abs 1 Z 2 BTVG:** „den Hinweis, dass der eigentliche Vertragsgegenstand oder die Gesamtanlage in einer wildbach- oder lawinenbedingten Gefahrenzone oder einem Hochwasserabflussgebiet liegt oder die betreffende Liegenschaft im Verdachtsflächenkataster geführt oder im Altlastenatlas ausgewiesen wird;“
* **§ 4 Abs 1 Z 3 BTVG:** „den Preis und die vom Erwerber jeweils für Sonder- und Zusatzleistungen zu entrichtenden Beträge (§ 1 Abs. 1), wobei über alle damit verbundenen Abgaben und Steuern sowie die Kosten der Vertragserrichtung und -abwicklung zu informieren ist;“
* **§ 4 Abs 1 Z 4 BTVG:** „die Fälligkeit der Zahlungen des Erwerbers;“
* **§ 4 Abs 1 Z 5 BTVG:** „den spätesten Termin der Übergabe des eigentlichen Vertragsgegenstandes und der Fertigstellung der vom Erwerber gewöhnlich nutzbaren Teile der Gesamtanlage;“
* **§ 4 Abs 1 Z 6 BTVG:** „vom Erwerber allenfalls zu übernehmende dingliche oder obligatorische Lasten;“
* **§ 4 Abs 1 Z 7 BTVG:** „die Art der Sicherung des Erwerbers (§ 7);“
* **§ 4 Abs 1 Z 8 BTVG:** „das Konto des Bauträgers, auf das der Erwerber die Zahlungen bei einer Sicherung durch Garantie oder Versicherung zu entrichten hat, wobei der Erwerber über die damit verbundenen Rechtsfolgen (§ 8 Abs. 5) zu informieren ist, sowie“
* **§ 4 Abs 1 Z 9 BTVG:** „den Treuhänder, sofern ein solcher zu bestellen ist (§ 12).“
* **§ 4 Abs 2 BTVG:** „Liegt bei Abschluß des Bauträgervertrags noch keine rechtskräftige Baubewilligung vor, so kann vereinbart werden, daß den Bauträger aus der verspäteten Übergabe keine Verzugsfolgen treffen und der Erwerber an den Vertrag gebunden bleibt, sofern die Verzögerung auf die für den Bauträger nicht vorhersehbare und durch ihn nicht abwendbare lange Dauer des baubehördlichen Verfahrens zurückzuführen ist und ein Jahr nicht übersteigt.“
* **§ 4 Abs 3 Satz 1 BTVG:** „Ist der Preis nicht als Fixpreis bestimmt, so kann – ausgehend von einem Basispreis – ein von bestimmten Kostenfaktoren abhängiger Preis vereinbart werden.“
* **§ 4 Abs 3 Satz 2 BTVG:** „Eine solche Vereinbarung ist nur wirksam, wenn die Kostenfaktoren genau festgelegt sind und eine Obergrenze bestimmt ist oder diese Festlegung des Preises nach dem Wohnungsgemeinnützigkeitsgesetz zulässig ist.“
* **§ 4 Abs 3 Satz 3 BTVG:** „Ist die Vereinbarung unwirksam, so gilt der Basispreis als Preis.“
* **§ 6 Abs 1 Satz 1 BTVG:** „Ein Recht des Bauträgers, vom Vertrag zurückzutreten, kann nur für den Fall vereinbart werden, daß“
* **§ 6 Abs 1 Z 1 BTVG:** „Bauträgerverträge über eine bestimmte Mindestanzahl von eigentlichen Vertragsgegenständen desselben Vorhabens oder über einen bestimmten Anteil der Gesamtnutzfläche nicht zustande kommen; dieses Rücktrittsrecht steht dem Bauträger längstens sechs Monate nach der Vertragsschließung mit dem Erwerber zu;“
* **§ 6 Abs 1 Z 2 BTVG:** „der Erwerber entgegen seiner vertraglichen Verpflichtung nicht innerhalb der von den Parteien festgelegten oder sonst einer angemessenen Frist ein Förderungsansuchen stellt, Erklärungen vor Behörden abgibt, Finanzierungszusagen, Sicherheiten oder Urkunden beibringt oder Unterschriften leistet.“
* **§ 6 Abs 2 BTVG:** „Das Rücktrittsrecht nach Abs. 1 Z 2 kann nur ausgeübt werden, wenn der Erwerber schriftlich zur Vornahme der betreffenden Handlung unter Setzung einer Frist von mindestens einem Monat aufgefordert worden ist und dieser Aufforderung nicht rechtzeitig nachkommt.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: OGH (`Justiz`) zu `BTVG §1` (0 Treffer; das heißt nur, dass unter dieser Norm nichts verzeichnet ist), `§2` (4), `§3` (0 Treffer),
`§4` (5) und `§6` (1), 22. 12. 2026. VwGH und VfGH (22. 12. 2026): keine Rechtssätze zum Suchwort ‚BTVG‘; Entscheidungstexte: VfGH 0,
VwGH 9 (eine mit BTVG-Normen, die übrigen nicht gelesen): VwGH 5. 3. 2021, Ra 2018/04/0175 (ECLI:AT:VWGH:2021:RA2018040175.L00), ist eine
Gewerbe-Strafsache (Anbieten von Wohnungen während des Ruhens der Bauträgerberechtigung, Revision zurückgewiesen); § 2 Abs 1 und 4 BTVG
werden nur aus dem Erkenntnis des Verwaltungsgerichts wiedergegeben, der VwGH legt sie nicht aus. Für dieses Modell nicht einschlägig.

* **OGH RS0127269** (5 Ob 64/11i, ECLI:AT:OGH0002:2011:RS0127269): »Die Errichtung eines Gebäudes auf eigenem Grund führt dagegen zu keinem
  Bauträgervertrag (so schon 6 Ob 89/04p).« Weiter: »Eine „wirtschaftliche Einheit“ zwischen den Verträgen kann nur dann angenommen werden,
  wenn in vertraglicher, zumindest aber in organisatorischer Hinsicht eine so enge geschäftliche Verflechtung zwischen dem Bauträger und dem
  Liegenschaftseigentümer besteht, dass für den Erwerber der objektiv begründete Eindruck einer praktisch wechselseitigen Bedingtheit beider
  Verträge entsteht.« Die wirtschaftliche Einheit ist Wertung (`bautraegervertrag`).
* **OGH RS0119701** (8 Ob 113/04g, ECLI:AT:OGH0002:2005:RS0119701): »Als weiterer Anhaltspunkt für eine ‚durchgreifende Erneuerung‘ können die
  Kosten der Renovierung herangezogen werden: Erreichen diese die Hälfte der gesamten Neuherstellungskosten, so wird der Vertrag als
  Bauträgervertrag zu qualifizieren sein.« Die durchgreifende Erneuerung bleibt Wertung; die Hälfte ist nur ein Anhaltspunkt
  (`kostenAnhaltspunkt`).
* **OGH RS0134871** (10 Ob 29/24y, ECLI:AT:OGH0002:2024:RS0134871): »Ein entgeltlicher Optionsvertrag, der auf den Erwerb von
  (Wohnungs-)Eigentum gerichtet ist, ist ein Bauträgervertrag im Sinn des § 2 Abs 1 BTVG.«
* **OGH RS0130712** (9 Ob 12/16d, ECLI:AT:OGH0002:2016:RS0130712): »Selbst bei Annahme einer wirtschaftlichen Einheit des Errichtungs- mit dem
  Liegenschaftskaufvertrag iSd § 2 Abs 4 BTVG, ist der Liegenschaftsveräußerer selbst nicht als (weiterer) „Bauträger“ im Sinne des BTVG
  anzusehen.« Nicht modelliert (wer Bauträger ist, ist Begriffsbestimmung).
* **OGH RS0130554** (7 Ob 93/15z, ECLI:AT:OGH0002:2015:RS0130554): »Eine dem § 4 Abs 3 BTVG widersprechende Klausel ist auch dann unwirksam,
  wenn sie nach § 6 Abs 1 Z 5 KSchG zulässig wäre.«
* **OGH RS0130553** (7 Ob 93/15z, ECLI:AT:OGH0002:2015:RS0130553): Eine Preisanpassung, die allein an behördlich genehmigte Gesamtbaukosten,
  Nutzwertberechnung oder förderbare Nutzfläche anknüpft, »ist daher keine nach dieser Bestimmung zulässige Preisanpassungsklausel.« Passt zur
  Wertung ‚genau festgelegte Kostenfaktoren‘ (`gleitklauselWirksam`).
* **OGH RS0117758** (1 Ob 101/03i, ECLI:AT:OGH0002:2003:RS0117758, zur Vorfassung des § 4): zum Entgelt (heute § 4 Abs 1 Z 3 und Abs 3);
  an Dritte zu zahlende Aufschließungskosten fallen nicht unter den Entgeltsbegriff. Nicht modelliert.
* **OGH RS0118389** (2 Ob 270/03z, ECLI:AT:OGH0002:2003:RS0118389, zur Vorfassung des § 4): »Ohne Angabe einer Obergrenze kann von ihm keine
  Erhöhung verlangt werden. Der Vertrag kommt dann mit dem als Fixpreis bezeichneten Betrag wirksam zustande.« Entspricht § 4 Abs 3 Satz 3
  (`preis`).
* **OGH RS0119702** (8 Ob 113/04g, ECLI:AT:OGH0002:2005:RS0119702, zur Vorfassung): »Fehlen im Kaufvertrag Angaben über die Art der Sicherung des
  Erwerbers, so handelt es sich jedenfalls nur um eine vom Erwerber geltend zu machende relative Nichtigkeit, die analog § 3 BTVG mit Ende der
  Sicherungspflicht heilt.« Analogie zu § 3 Abs 2, nicht auf andere Angaben übertragen.
* **OGH RS0130921** (5 Ob 84/16p, ECLI:AT:OGH0002:2016:RS0130921): »§ 6 BTVG schränkt das Recht des Bauträgers ein, vertraglich Rücktrittsrechte
  zu vereinbaren; gesetzliche Rücktrittsrechte, etwa wegen Verzugs des Erwerbers, bleiben unberührt.« (`vertraglicherRuecktritt` betrifft nur
  vertragliche Rechte.)

## Befunde

* **Auch Sonderleistungen zählen zur Schwelle** (`sonderleistungen_zaehlen`): Ein Vertrag kann allein durch Sonderleistungen unter das BTVG
  fallen.
* **Die Klausel für die Bewilligungsverzögerung deckt höchstens ein Jahr** (`verzug_hoechstens_ein_jahr`).
* **Ohne Obergrenze (und ohne WGG-Zulässigkeit) gilt der Basispreis** (`basispreis_ohne_obergrenze`).
* **Der Bauträger kann sich auf einen Formmangel nie berufen** (`bautraeger_nie_formmangel`).

## Lesarten

* **§ 4 Abs 2 bei mehr als einem Jahr:** Die Klausel setzt voraus, dass die Verzögerung „ein Jahr nicht übersteigt“; bei mehr trägt sie im Modell
  nicht (ganz). Die Gegenlesart, nur das erste Jahr sei entschuldigt, steht nicht im Text.
* **§ 4 Abs 3 Satz 2 „ist nur wirksam“:** Beides ist notwendig: genau festgelegte Kostenfaktoren und eine Obergrenze oder die Zulässigkeit nach
  dem WGG. Der Preis, der daraus folgt, wird an der Obergrenze gekappt, wenn eine bestimmt ist.
* **§ 6 Abs 2, Ablauf der Frist:** „nicht rechtzeitig nachkommt“ setzt voraus, dass die Frist abgelaufen ist, also nach ihrem letzten
  Tag. Das Modell behandelt die gesetzte Frist wie eine Erklärungs- oder Leistungsfrist: Endet sie an einem Samstag, Sonntag oder
  Feiertag, rückt das Ende auf den nächsten Werktag (`Grundlagen.Fristende.Regel.zivilrecht`; Karfreitag nach der Wertung). Eine
  Entscheidung zum BTVG dazu ist nicht gefunden (Abfrage siehe oben).
* **§ 6 Abs 1:** „nur für den Fall vereinbart werden“: Die Fälle sind notwendige Bedingungen des vertraglichen Rücktrittsrechts, nicht
  hinreichende; das Recht muss vereinbart sein.

## Mutationstest

`tools/mutiere.py`, `-j 1`, 22. Dezember 2026, nach der Behebung der Review-Befunde nur die dabei geänderten Definitionen: `vertraglicherRuecktritt`: 20 gültige Mutanten, alle getötet.

## Nicht modelliert

* § 1 Abs 2 Satz 1 (günstigere Vorschriften): Vergleich zweier Regelungen; das Modell nimmt keinen Günstigkeitsvergleich vor. Die
  Fälligkeitssperre des § 37 Abs 1 WEG 2002, die neben dem BTVG zugunsten des Erwerbers wirkt, rechnet `BTVG.Ratenplan.pruefen`.
* § 2 Abs 2 und 3: wer Bauträger und Erwerber ist, ist Begriffsbestimmung ohne eigene Rechtsfolge.
* Ob eine Angabe inhaltlich den Anforderungen genügt (etwa Pläne und Baubeschreibung nach Z 1, Information über Abgaben nach Z 3).
* Die Kostenfaktoren selbst, das WGG (Fixpreis nach §§ 15a, 15d WGG, siehe die WGG-Module), § 6 Abs 1 Z 5 KSchG.
* Die Rechtsfolgen einer fehlenden Angabe nach § 4 Abs 1 (Rücktritt: `BTVG.Ruecktritt`; Strafe: `BTVG.Haftung`).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 1, 2, 3, 4 Abs 1 bis 3, 6 BTVG, OGH RS0127269, RS0119701, RS0130921 | `sonderleistungen_zaehlen`, `mitwirkung_fristende_frei`, `pflichtangaben_bedingt`, `basispreis_ohne_obergrenze`, `verzug_hoechstens_ein_jahr`, `bautraeger_nie_formmangel`

namespace AustrianLawLean.BTVG.Vertrag

open Grundlagen (Datum)
open Grundlagen.Wertung (Wertung)
open BTVG.Sicherung (Recht)
open BTVG.Treuhaender (Bestellung)

/-! ## Geltungsbereich (§ 1) -/

/-- § 1 Abs 1 Satz 1 und 2: Zu den Zahlungen vor der Fertigstellung zählen auch die für „vom Bauträger angebotene oder
    vorgegebene Sonder- oder Zusatzleistungen“. zahlungenCent: die Zahlungen nach Satz 1; sonderCent: die für solche Sonderleistungen.
    @key p1/abs1/satz2 -/
def anwendbarMitSonderleistungen (zahlungenCent sonderCent nutzflaecheHundertstelM2 : Nat) : Bool :=
  BTVG.Ratenplan.anwendbar (zahlungenCent + sonderCent) nutzflaecheHundertstelM2

/-- § 1 Abs 1 Satz 2: Bei 80 m² liegen 12 000 € Zahlungen nicht über der Schwelle, mit 0,01 € Sonderleistungen schon. -/
theorem sonderleistungen_zaehlen :
    anwendbarMitSonderleistungen 1200000 0 8000 = false ∧ anwendbarMitSonderleistungen 1200000 1 8000 = true ∧
    anwendbarMitSonderleistungen 0 1200001 8000 = true := by decide

/-- § 1 Abs 2 Satz 2: Zum Nachteil eines Verbrauchers kann nicht abbedungen werden (`some false`); in allen anderen Fällen sagt der Satz
    nichts (`none`).
    @key p1/abs2/satz2
    @nicht-modelliert 10003474/p1/abs2/satz1: Günstigkeitsvergleich mit anderen Vorschriften, ohne eigene Rechtsfolge im Modell. -/
def abbedingungWirksam (erwerberVerbraucher zumNachteil : Bool) : Option Bool :=
  if erwerberVerbraucher && zumNachteil then some false else none

/-- § 1 Abs 2: Ausgeschlossen nur beim Verbraucher und nur zum Nachteil; zugunsten oder gegenüber Unternehmern nicht geregelt. -/
theorem abbedingung_nur_verbraucher :
    abbedingungWirksam true true = some false ∧ abbedingungWirksam true false = none ∧
    abbedingungWirksam false true = none := by decide

/-! ## Begriff (§ 2) -/

/-- § 2 Abs 1: was errichtet oder erneuert wird. -/
inductive Objektzustand where
  /-- „zu errichtende“ Gebäude, Wohnungen oder Geschäftsräume. -/
  | zuErrichten
  /-- Sanierung; ob „durchgreifend“, ist Wertung (RS0119701). -/
  | erneuerung (durchgreifend : Wertung)
  /-- Bestehendes Objekt ohne Errichtung oder Erneuerung. -/
  | bestehend
  deriving DecidableEq, Repr

/-- § 2 Abs 1 und 4: die Lage des Vertrags. -/
structure Vertragslage where
  /-- Das Recht, das erworben werden soll; `none`: keines (etwa Errichtung eines Hauses auf eigenem Grund, RS0127269). -/
  recht : Option Recht
  objekt : Objektzustand
  /-- § 2 Abs 4: Das Recht an der Liegenschaft wird von einem Dritten erworben. -/
  rechtVomDritten : Bool
  /-- § 2 Abs 4: Beide Verträge bilden eine wirtschaftliche Einheit (Wertung); nur bei Erwerb vom Dritten bedeutsam. -/
  wirtschaftlicheEinheit : Wertung
  deriving DecidableEq, Repr

/-- § 2 Abs 1 und 4: Liegt ein Bauträgervertrag vor? Ohne zu erwerbendes Recht oder bei bloßem Bestand nein; bei Erwerb vom Dritten
    zusätzlich die wirtschaftliche Einheit.
    @key p2/abs1
    @key p2/abs4
    @nicht-modelliert 10003474/p2/abs2: Begriffsbestimmung des Bauträgers ohne eigene Rechtsfolge.
    @nicht-modelliert 10003474/p2/abs3: Begriffsbestimmung des Erwerbers ohne eigene Rechtsfolge. -/
def bautraegervertrag (v : Vertragslage) : Wertung :=
  let objekt : Wertung :=
    match v.recht, v.objekt with
    | none, _ => .nein
    | _, .zuErrichten => .ja
    | _, .erneuerung d => d
    | _, .bestehend => .nein
  if v.rechtVomDritten then objekt.und v.wirtschaftlicheEinheit else objekt

/-- Eine zu errichtende Eigentumswohnung vom Bauträger. -/
def musterVertrag : Vertragslage :=
  { recht := some .wohnungseigentum, objekt := .zuErrichten, rechtVomDritten := false, wirtschaftlicheEinheit := .offen }

/-- § 2 Abs 1 und 4: ohne Dritten zählt die Einheit nicht, mit ihm ist sie nötig; feststehend schlägt offen. -/
theorem vertrag_ausgaenge :
    bautraegervertrag musterVertrag = .ja ∧
    bautraegervertrag { musterVertrag with rechtVomDritten := true } = .offen ∧
    bautraegervertrag { musterVertrag with rechtVomDritten := true, wirtschaftlicheEinheit := .ja } = .ja ∧
    bautraegervertrag { musterVertrag with rechtVomDritten := true, wirtschaftlicheEinheit := .nein } = .nein ∧
    bautraegervertrag { musterVertrag with recht := none } = .nein ∧
    bautraegervertrag { musterVertrag with objekt := .bestehend, rechtVomDritten := true } = .nein ∧
    bautraegervertrag { musterVertrag with objekt := .erneuerung .offen } = .offen := by decide

/-- RS0119701: Kosten der Renovierung mindestens halb so hoch wie die Neuherstellung sind ein Anhaltspunkt für eine durchgreifende
    Erneuerung, sonst sagt der Rechtssatz nichts. -/
def kostenAnhaltspunkt (renovierungCent neubauCent : Nat) : Bool := decide (neubauCent ≤ 2 * renovierungCent)

/-- Die Hälfte genügt für den Anhaltspunkt, ein Cent weniger nicht. -/
theorem kosten_haelfte : kostenAnhaltspunkt 50 100 = true ∧ kostenAnhaltspunkt 49 100 = false := by decide

/-! ## Form (§ 3) -/

/-- Wer sich auf den Formmangel beruft. -/
inductive Partei where
  | erwerber
  | bautraeger
  | dritter
  deriving DecidableEq, Repr

/-- § 3 Abs 1 und 2: Kann sich die Partei auf den Mangel der Form berufen? Nur der Erwerber, und nur bis zum Ende der Sicherungspflicht
    (§ 7 Abs 5, `BTVG.Sicherung.sicherungspflichtBeendet`); ein schriftlicher Vertrag hat keinen Mangel.
    @key p3/abs1
    @key p3/abs2 -/
def formmangelGeltend (schriftlich : Bool) (p : Partei) (fertigUebergeben rechtsstellungGesichert : Bool) : Bool :=
  !schriftlich && decide (p = .erwerber) &&
  !BTVG.Sicherung.sicherungspflichtBeendet fertigUebergeben rechtsstellungGesichert

/-- **Befund (§ 3 Abs 2):** Der Bauträger und Dritte können sich nie auf den Formmangel berufen. -/
theorem bautraeger_nie_formmangel (s u r : Bool) :
    formmangelGeltend s .bautraeger u r = false ∧ formmangelGeltend s .dritter u r = false := by
  cases s <;> cases u <;> cases r <;> decide

/-- § 3: mündlich kann der Erwerber bis zum Ende der Sicherungspflicht rügen, danach nicht; schriftlich nie. -/
theorem formmangel_bis_ende :
    formmangelGeltend false .erwerber true false = true ∧ formmangelGeltend false .erwerber true true = false ∧
    formmangelGeltend true .erwerber false false = false := by decide

/-! ## Vertragsinhalt (§ 4 Abs 1) -/

/-- § 4 Abs 1 Z 1 bis 9: die Punkte, die der Vertrag „jedenfalls“ enthalten muss. -/
inductive Angabe where
  /-- Z 1: Vertragsgegenstand samt Plänen, Baubeschreibung, Ausstattung. -/
  | gegenstand
  /-- Z 2: Gefahrenzone, Hochwasserabflussgebiet, Verdachtsflächenkataster, Altlastenatlas. -/
  | gefahrenhinweis
  /-- Z 3: Preis und Sonderleistungsbeträge, Information über Abgaben und Vertragskosten. -/
  | preis
  /-- Z 4: Fälligkeit der Zahlungen. -/
  | faelligkeit
  /-- Z 5: spätester Übergabe- und Fertigstellungstermin. -/
  | uebergabetermin
  /-- Z 6: vom Erwerber allenfalls zu übernehmende Lasten. -/
  | lasten
  /-- Z 7: Art der Sicherung. -/
  | sicherungsart
  /-- Z 8: Konto des Bauträgers bei Sicherung durch Garantie oder Versicherung, mit Information über § 8 Abs 5. -/
  | konto
  /-- Z 9: Treuhänder, sofern einer zu bestellen ist. -/
  | treuhaender
  deriving DecidableEq, Repr

/-- Die Umstände, von denen die bedingten Punkte abhängen. -/
structure Lage where
  /-- Z 2: Gegenstand oder Anlage liegt in einer Gefahrenzone, einem Abflussgebiet oder die Liegenschaft ist im Kataster bzw. Atlas. -/
  gefahrenlage : Bool
  /-- Z 6: Der Erwerber soll Lasten übernehmen. -/
  lastenZuUebernehmen : Bool
  /-- Z 8: Sicherung durch Garantie oder Versicherung. -/
  garantieOderVersicherung : Bool
  /-- Z 9: Alle Rückforderungsansprüche sind schuldrechtlich gesichert (§ 12 Abs 1 Satz 2). -/
  alleSchuldrechtlichGesichert : Bool
  deriving DecidableEq, Repr

/-- § 4 Abs 1: Ist der Punkt in dieser Lage Pflicht? Z 2 und 6 (nur, wenn vorhanden), Z 8 (Garantie oder Versicherung) und Z 9 (Treuhänder
    nach § 12) sind bedingt.
    @key p4/abs1/satz1
    @key p4/abs1/z1-9 -/
def pflicht (l : Lage) : Angabe → Bool
  | .gefahrenhinweis => l.gefahrenlage
  | .lasten => l.lastenZuUebernehmen
  | .konto => l.garantieOderVersicherung
  | .treuhaender => decide (BTVG.Treuhaender.treuhaenderBestellung l.alleSchuldrechtlichGesichert = .erforderlich)
  | _ => true

/-- Alle neun Punkte in der Reihenfolge des Gesetzes. -/
def alleAngaben : List Angabe :=
  [.gegenstand, .gefahrenhinweis, .preis, .faelligkeit, .uebergabetermin, .lasten, .sicherungsart, .konto, .treuhaender]

/-- Die Pflichtpunkte, die im Vertrag fehlen. -/
def fehlende (l : Lage) (enthalten : List Angabe) : List Angabe := alleAngaben.filter fun a => pflicht l a && !enthalten.contains a

/-- Gefahrenlage und Lasten nein, grundbücherliche Sicherung mit Treuhänder. -/
def musterLage : Lage :=
  { gefahrenlage := false, lastenZuUebernehmen := false, garantieOderVersicherung := false, alleSchuldrechtlichGesichert := false }

/-- § 4 Abs 1: Die bedingten Punkte sind genau dann Pflicht, wenn ihr Umstand vorliegt; die übrigen immer. -/
theorem pflichtangaben_bedingt :
    fehlende musterLage [] = [.gegenstand, .preis, .faelligkeit, .uebergabetermin, .sicherungsart, .treuhaender] ∧
    fehlende ⟨true, true, true, true⟩ [] =
      [.gegenstand, .gefahrenhinweis, .preis, .faelligkeit, .uebergabetermin, .lasten, .sicherungsart, .konto] ∧
    fehlende musterLage [.gegenstand, .preis, .faelligkeit, .uebergabetermin, .sicherungsart, .treuhaender] = [] := by decide

/-! ## Verzögerung wegen fehlender Baubewilligung (§ 4 Abs 2) -/

/-- § 4 Abs 2: die vereinbarte Klausel und der Verlauf. -/
structure Verzoegerung where
  /-- Eine Klausel im Sinn des Abs 2 ist vereinbart. -/
  klauselVereinbart : Bool
  /-- Bei Vertragsabschluss lag noch keine rechtskräftige Baubewilligung vor. -/
  ohneBewilligungBeiAbschluss : Bool
  /-- Die Verzögerung geht auf die nicht vorhersehbare und nicht abwendbare lange Dauer des Baubehördenverfahrens zurück (Wertung). -/
  verfahrensdauerNichtVorhersehbar : Wertung
  /-- Vereinbarter Übergabetermin. -/
  uebergabeVereinbart : Datum
  /-- Tatsächliche Übergabe. -/
  uebergabeTatsaechlich : Datum
  deriving Repr

/-- § 4 Abs 2: Sind Verzugsfolgen ausgeschlossen und bleibt der Erwerber gebunden? Nur mit Klausel und ohne Bewilligung bei Abschluss; bei
    mehr als einem Jahr Verzögerung nicht; `none`: Bewilligung lag vor, dafür sagt der Absatz nichts.
    @key p4/abs2 -/
def verzugsfolgenAusgeschlossen (v : Verzoegerung) : Option Wertung :=
  if !v.ohneBewilligungBeiAbschluss then none else
  some (if !v.klauselVereinbart || Datum.lt (Datum.plusJahre v.uebergabeVereinbart 1) v.uebergabeTatsaechlich then .nein
        else v.verfahrensdauerNichtVorhersehbar)

/-- Klausel, keine Bewilligung bei Abschluss, Übergabe ursprünglich am 1. Juni 2027. -/
def musterVerzoegerung : Verzoegerung :=
  { klauselVereinbart := true, ohneBewilligungBeiAbschluss := true, verfahrensdauerNichtVorhersehbar := .ja,
    uebergabeVereinbart := ⟨2027, 6, 1⟩, uebergabeTatsaechlich := ⟨2028, 6, 1⟩ }

/-- § 4 Abs 2: genau ein Jahr ist noch gedeckt, ein Tag mehr nicht; ohne Klausel nie; offene Wertung bleibt offen. -/
theorem verzug_hoechstens_ein_jahr :
    verzugsfolgenAusgeschlossen musterVerzoegerung = some .ja ∧
    verzugsfolgenAusgeschlossen { musterVerzoegerung with uebergabeTatsaechlich := ⟨2028, 6, 2⟩ } = some .nein ∧
    verzugsfolgenAusgeschlossen { musterVerzoegerung with klauselVereinbart := false } = some .nein ∧
    verzugsfolgenAusgeschlossen { musterVerzoegerung with verfahrensdauerNichtVorhersehbar := .offen } = some .offen ∧
    verzugsfolgenAusgeschlossen { musterVerzoegerung with ohneBewilligungBeiAbschluss := false } = none := by decide

/-! ## Preis (§ 4 Abs 3) -/

/-- § 4 Abs 3: Vereinbarung eines von Kostenfaktoren abhängigen Preises. -/
structure Gleitklausel where
  /-- Basispreis in Cent. -/
  basispreisCent : Nat
  /-- „Kostenfaktoren genau festgelegt“ (Wertung, RS0130553). -/
  faktorenGenau : Wertung
  /-- Bestimmte Obergrenze. -/
  obergrenzeCent : Option Nat
  /-- Diese Festlegung des Preises ist nach dem WGG zulässig (Wertung). -/
  wggZulaessig : Wertung
  deriving DecidableEq, Repr

/-- § 4 Abs 3 Satz 2: Wirksam nur mit genau festgelegten Faktoren und Obergrenze oder WGG-Zulässigkeit.
    @key p4/abs3/satz1
    @key p4/abs3/satz2 -/
def gleitklauselWirksam (g : Gleitklausel) : Wertung :=
  g.faktorenGenau.und (match g.obergrenzeCent with
    | some _ => .ja
    | none => g.wggZulaessig)

/-- § 4 Abs 3 Satz 3: Der Preis. errechnetCent: was die Kostenfaktoren ergeben; bei Wirksamkeit an der Obergrenze gekappt, bei
    Unwirksamkeit der Basispreis, sonst `none` (offen).
    @key p4/abs3/satz3 -/
def preis (g : Gleitklausel) (errechnetCent : Nat) : Option Nat :=
  match gleitklauselWirksam g with
  | .ja => some (match g.obergrenzeCent with
    | some o => min errechnetCent o
    | none => errechnetCent)
  | .nein => some g.basispreisCent
  | .offen => none

/-- Genaue Faktoren, Obergrenze 330 000 €, Basispreis 300 000 €. -/
def musterGleit : Gleitklausel :=
  { basispreisCent := 30000000, faktorenGenau := .ja, obergrenzeCent := some 33000000, wggZulaessig := .nein }

/-- **Befund (§ 4 Abs 3):** Ohne Obergrenze und ohne WGG-Zulässigkeit gilt der Basispreis, mit Obergrenze wird gekappt; offene Faktoren
    ergeben keinen Preis, außer die Klausel scheitert schon an der Obergrenze. -/
theorem basispreis_ohne_obergrenze :
    preis musterGleit 32000000 = some 32000000 ∧ preis musterGleit 35000000 = some 33000000 ∧
    preis { musterGleit with obergrenzeCent := none } 32000000 = some 30000000 ∧
    preis { musterGleit with obergrenzeCent := none, wggZulaessig := .ja } 35000000 = some 35000000 ∧
    preis { musterGleit with faktorenGenau := .offen } 32000000 = none ∧
    preis { musterGleit with faktorenGenau := .offen, obergrenzeCent := none } 32000000 = some 30000000 := by decide

/-! ## Vertragliche Rücktrittsrechte des Bauträgers (§ 6) -/

/-- § 6 Abs 1 Z 1 und 2: die einzigen zulässigen Fälle. -/
inductive Ruecktrittsfall where
  /-- Z 1: Mindestzahl bzw. Anteil der Gesamtnutzfläche nicht erreicht; „längstens sechs Monate nach der Vertragsschließung“. -/
  | mindestabsatzVerfehlt (vertragsschluss ruecktritt : Datum)
  /-- Z 2: Der Erwerber unterlässt die geschuldete Handlung in der vereinbarten oder sonst angemessenen Frist; Abs 2: schriftliche
      Aufforderung mit Frist von mindestens einem Monat, nicht rechtzeitig nachgekommen. -/
  | mitwirkungUnterlassen (fristUeberschritten : Wertung) (schriftlichAufgefordert : Bool) (aufforderung fristEnde : Datum)
      (nachgekommen : Bool) (erklaerung : Datum) (karfreitag : Wertung)
  /-- Jeder andere Grund. -/
  | anderes
  deriving Repr

/-- § 6 Abs 1 und 2: Darf der Bauträger ein vertraglich vereinbartes Rücktrittsrecht ausüben? vereinbart: im Vertrag vorgesehen.
    Alle anderen Gründe sind ausgeschlossen („nur“). Bei Z 2: `nachgekommen`: rechtzeitig nachgekommen; `erklaerung`: Tag der
    Rücktrittserklärung, erst nach Ablauf der Frist; `karfreitag`: Wertung zum Karfreitag (Lesart zum Fristende im Kopf).
    @key p6/abs1/satz1
    @key p6/abs1/z1
    @key p6/abs1/z2
    @key p6/abs2 -/
def vertraglicherRuecktritt (vereinbart : Bool) (f : Ruecktrittsfall) : Wertung :=
  if !vereinbart then .nein else
  match f with
  | .mindestabsatzVerfehlt schluss r => if Datum.le r (Datum.plusMonate schluss 6) then .ja else .nein
  | .mitwirkungUnterlassen u aufgef aufforderung ende nach erklaerung w =>
    if !aufgef || nach || !Datum.le (Datum.plusMonate aufforderung 1) ende then .nein else
    u.und ((Grundlagen.Fristende.Regel.zivilrecht.ende (Grundlagen.Fristende.argKalender w) ende.toTag).rechtzeitig erklaerung.toTag).nicht
  | .anderes => .nein

/-- § 6 Abs 1 Z 1: sechs Monate nach dem 10. Jänner 2027 noch am 10. Juli, nicht am 11. Juli. -/
theorem mindestabsatz_sechs_monate :
    vertraglicherRuecktritt true (.mindestabsatzVerfehlt ⟨2027, 1, 10⟩ ⟨2027, 7, 10⟩) = .ja ∧
    vertraglicherRuecktritt true (.mindestabsatzVerfehlt ⟨2027, 1, 10⟩ ⟨2027, 7, 11⟩) = .nein ∧
    vertraglicherRuecktritt false (.mindestabsatzVerfehlt ⟨2027, 1, 10⟩ ⟨2027, 2, 1⟩) = .nein ∧
    vertraglicherRuecktritt true .anderes = .nein := by decide

/-- § 6 Abs 2: Aufforderung mit genau einem Monat Frist genügt, ein Tag weniger nicht; nachgeholt oder nicht schriftlich nie. Der
    Rücktritt ist am letzten Tag der Frist noch nicht möglich, am Tag danach schon. -/
theorem mitwirkung_nachfrist :
    vertraglicherRuecktritt true (.mitwirkungUnterlassen .ja true ⟨2027, 3, 5⟩ ⟨2027, 4, 5⟩ false ⟨2027, 4, 6⟩ .offen) = .ja ∧
    vertraglicherRuecktritt true (.mitwirkungUnterlassen .ja true ⟨2027, 3, 5⟩ ⟨2027, 4, 5⟩ false ⟨2027, 4, 5⟩ .offen) = .nein ∧
    vertraglicherRuecktritt true (.mitwirkungUnterlassen .ja true ⟨2027, 3, 5⟩ ⟨2027, 4, 4⟩ false ⟨2027, 4, 6⟩ .offen) = .nein ∧
    vertraglicherRuecktritt true (.mitwirkungUnterlassen .ja true ⟨2027, 3, 5⟩ ⟨2027, 4, 5⟩ true ⟨2027, 4, 6⟩ .offen) = .nein ∧
    vertraglicherRuecktritt true (.mitwirkungUnterlassen .ja false ⟨2027, 3, 5⟩ ⟨2027, 4, 5⟩ false ⟨2027, 4, 6⟩ .offen) = .nein ∧
    vertraglicherRuecktritt true (.mitwirkungUnterlassen .offen true ⟨2027, 3, 5⟩ ⟨2027, 4, 5⟩ false ⟨2027, 4, 6⟩ .offen) = .offen ∧
    vertraglicherRuecktritt true (.mitwirkungUnterlassen .offen true ⟨2027, 3, 5⟩ ⟨2027, 4, 5⟩ false ⟨2027, 4, 5⟩ .offen) = .nein := by
  decide

/-- § 6 Abs 2 mit freiem Tag: Frist bis Samstag, 8. Mai 2027, endet am Montag, 10. Mai; bis Karfreitag, 26. März 2027, ist bis zum
    Dienstag nach Ostern offen, solange die Notifikation offen ist. -/
theorem mitwirkung_fristende_frei :
    vertraglicherRuecktritt true (.mitwirkungUnterlassen .ja true ⟨2027, 4, 8⟩ ⟨2027, 5, 8⟩ false ⟨2027, 5, 10⟩ .offen) = .nein ∧
    vertraglicherRuecktritt true (.mitwirkungUnterlassen .ja true ⟨2027, 4, 8⟩ ⟨2027, 5, 8⟩ false ⟨2027, 5, 11⟩ .offen) = .ja ∧
    vertraglicherRuecktritt true (.mitwirkungUnterlassen .ja true ⟨2027, 2, 26⟩ ⟨2027, 3, 26⟩ false ⟨2027, 3, 29⟩ .offen) = .offen ∧
    vertraglicherRuecktritt true (.mitwirkungUnterlassen .ja true ⟨2027, 2, 26⟩ ⟨2027, 3, 26⟩ false ⟨2027, 3, 29⟩ .ja) = .nein ∧
    vertraglicherRuecktritt true (.mitwirkungUnterlassen .ja true ⟨2027, 2, 26⟩ ⟨2027, 3, 26⟩ false ⟨2027, 3, 27⟩ .nein) = .ja := by
  decide

end AustrianLawLean.BTVG.Vertrag
