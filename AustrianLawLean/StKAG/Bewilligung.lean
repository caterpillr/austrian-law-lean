import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.OoeKAG.Bewilligung

/-!
# Steiermärkisches Krankenanstaltengesetz 2012: Errichtungs- und Betriebsbewilligung, Zurücknahme, Haftpflichtversicherung (§§ 4, 6, 15, 17 StKAG)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, geltende Fassung am 28. Dezember 2026 (Gesetzesnummer 20000106): § 4 (`LST40033302`, seit 1. Jänner 2024), § 6 (`LST40025293`, seit 10. Dezember 2019), § 15 (`LST40022176`, seit
9. Jänner 2018), § 16 (`LST40033313`, seit 15. November 2024; modelliert in `StKAG.Betrieb`), § 17 (`LST40001616`, seit 7. Dezember 2012), § 117 (`LST40022198`, seit 9. Jänner 2018). Quelle: Rechtsinformationssystem des
Bundes (RIS), CC BY 4.0.

* **§ 4 Abs 8 Satz 1:** „Ist der Rechtsträger der Krankenanstalt ein Krankenversicherungsträger, so bedarf es zur Errichtung einer bettenführenden Krankenanstalt keiner Bewilligung.“
* **§ 15 Abs 4:** „Die Landesregierung kann eine unerstreckbare Frist von höchstens einem Jahr zur Behebung des Mangels einräumen.“
* **§ 17 Abs 2 Z 1:** „Die Mindestversicherungssumme für jeden Versicherungsfall muss 2 000 000 Euro betragen,“

## Geltungsbeginn

§ 4 ab 1. Jänner 2024, § 6 ab 10. Dezember 2019, § 15 ab 9. Jänner 2018, § 17 mit dem Gesetz (7. Dezember
2012; § 117 Abs 5: sechs Monate für schon bewilligte Anstalten). Die Funktionen mit Stichtag geben davor `none`.

## Rechtsprechung

* VwGH 29. 6. 2023, Ra 2020/11/0113, ECLI:AT:VWGH:2023:RA2020110113.L02: Bedenken bestehen nach § 4 Abs 7 Z 1 StKAG auch bei
  »sonstige Umstände«, die die Eignung ausschließen; solche Gründe sind verhältnismäßig anzuwenden. Im Modell eine Wertung.
* VwGH 13. 12. 2023, Ra 2020/11/0117, ECLI:AT:VWGH:2023:RA2020110117.L01: Die Eingriffe des § 15 in rechtskräftige Bescheide »gründen sich
  auf die dem Materiengesetzgeber durch § 68 Abs. 6 AVG eingeräumte Ermächtigung«.
* LVwG Steiermark 11. 12. 2015, LVwG 48.11-1464/2015 (zweite Instanz, zu § 4 Abs 5 in einer früheren Fassung): Der Bedarf galt als gegeben,
  wenn das Vorhaben dem Landeskrankenanstaltenplan entsprach; siehe die Lesart zu Abs 5 unten. Die Entscheidung betraf Fondskrankenanstalten; § 4 Abs 5 wandte das Gericht für die
  Großgeräte mangels Planangaben nicht an.

## Annahmen und Lesarten

* Bedarf, Eignung des Gebäudes und Bedenken sind Wertungen.
* § 4 Abs 5: Der VwGH hat zu den ähnlichen Regeln Oberösterreichs und Wiens ausgesprochen, dass die Prüfung der Übereinstimmung mit den
  Verordnungen die Bedarfsprüfung selbst darstellt (12. 6. 2025, Ra 2024/11/0024). Für die Steiermark ist das eine **Analogie**.
* § 15 Abs 2 Z 2 erste Alternative: Ob das Jahr an einem freien Tag weiterläuft, sagt der Text nicht (`offen`).
* Die Fristenunterbrechungen des Jahres 2020 (COVID-19) sind nicht berücksichtigt.

## Nicht modelliert

* Selbstständige Ambulatorien (§§ 7 bis 9), Bedarfsplanung (§ 5), Veränderung, Verpachtung und Sperre (§§ 12 bis 14).
* Das Erlöschen der Errichtungsbewilligung (§ 16): siehe `StKAG.Betrieb`.
* Militärische Krankenanstalten (§ 109): Sie brauchen zur Errichtung keine Bewilligung; die Funktionen setzen eine nicht militärische Anstalt voraus.
* Die Anzeige vor Baubeginn in den Fällen ohne Bewilligungspflicht (§ 4 Abs 8 Satz 2), Verfahren.
-/

-- Modultabelle: §§ 4, 6, 15, 17 StKAG (Errichtung, Betrieb, Zurücknahme, Haftpflicht) | `nichtaufnahme_grenze`, `errichtung_lesart`

namespace AustrianLawLean.StKAG.Bewilligung

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.Grundlagen.Fristende
open AustrianLawLean.OoeKAG.Bewilligung (fassungAb Vergabe Errichtung Traeger Folge)
open AustrianLawLean.OoeKAG.Bewilligung (vertragGenuegtGeltend durchgriffGeltend)

/-- § 4 Abs 2 Z 1 bis 4, Abs 4, 5 und 9 StKAG; Abs 7: `ohneBedenken`. -/
structure Antrag where
  bedarf : Wertung
  nurNichtErstattungsfaehig : Bool
  anlageGesichert : Bool
  gebaeudeGeeignet : Wertung
  ohneBedenken : Wertung
  /-- § 4 Abs 5: Der Leistungsumfang ist in den Verordnungen nach § 23 oder § 24 G-ZG geregelt. `bedarf` steht dann für die
      Übereinstimmung mit diesen Verordnungen. -/
  inGzgVerordnungGeregelt : Bool
  /-- § 4 Abs 9: Hygiene und Wissenschaften, technische und wirtschaftliche Anforderungen, Barrierefreiheit. -/
  bauanforderungenErfuellt : Wertung
  vergabe : Vergabe

/-- § 4 Abs 2, 4, 5 und 9. Zu Abs 5 stehen zwei Lesarten nebeneinander: Nach dem Wortlaut entfällt die Bedarfsprüfung; nach der anderen
    tritt die Übereinstimmung mit den Verordnungen an ihre Stelle. Fehlt diese, ist das Ergebnis `offen`. -/
def bedarfsteil (a : Antrag) : Wertung :=
  if a.nurNichtErstattungsfaehig then .ja
  else if a.inGzgVerordnungGeregelt then oder a.bedarf .offen
  else a.bedarf

/-- Die Voraussetzungen des § 4. -/
def voraussetzungen (a : Antrag) : Wertung :=
  und (bedarfsteil a) <|
  und (ofBool a.anlageGesichert) <| und a.gebaeudeGeeignet <| und a.ohneBedenken a.bauanforderungenErfuellt

/-- Lesart ‚gebundene Entscheidung‘: § 4 Abs 2 letzter Satz: Bei einem Vergabeverfahren der Sozialversicherung braucht es die Vertragszusage. Eine Unterbrechung ordnet
    der Text nicht an; solange das Ergebnis aussteht, ist offen, was geschieht. -/
def errichtungGebunden (a : Antrag) : Errichtung :=
  match voraussetzungen a, a.vergabe with
  | .nein, _ => .versagen
  | _, .keineZusage => .versagen
  | .ja, .keines | .ja, .zusage => .erteilen
  | _, _ => .offen

/-- Der Wortlaut sagt nur „nur erteilt werden, wenn“ (notwendige Bedingungen). Liegen alle Voraussetzungen vor, folgt daraus allein noch nicht, dass zu
    erteilen ist. -/
def nachWortlaut : Errichtung → Errichtung
  | .erteilen => .offen
  | e => e

/-- Die Antwort nach dem Wortlaut: Eine fehlende Voraussetzung führt zum Versagen, sind alle erfüllt, bleibt es `offen`. Die Lesart, dass
    dann zu erteilen ist, steht getrennt in `errichtungGebunden`. -/
def errichtungGeltend (a : Antrag) : Errichtung := nachWortlaut (errichtungGebunden a)

def musterAntrag : Antrag :=
  { bedarf := .ja, nurNichtErstattungsfaehig := false, anlageGesichert := true, gebaeudeGeeignet := .ja, ohneBedenken := .ja,
    inGzgVerordnungGeregelt := false, bauanforderungenErfuellt := .ja, vergabe := .keines }

theorem errichtung_faelle :
    errichtungGebunden musterAntrag = .erteilen
    ∧ errichtungGebunden { musterAntrag with bedarf := .nein } = .versagen
    ∧ errichtungGebunden { musterAntrag with bedarf := .nein, nurNichtErstattungsfaehig := true } = .erteilen
    ∧ errichtungGebunden { musterAntrag with anlageGesichert := false } = .versagen
    ∧ errichtungGebunden { musterAntrag with gebaeudeGeeignet := .nein } = .versagen
    ∧ errichtungGebunden { musterAntrag with ohneBedenken := .offen } = .offen
    ∧ errichtungGebunden { musterAntrag with vergabe := .ohneErgebnis } = .offen
    ∧ errichtungGebunden { musterAntrag with vergabe := .keineZusage } = .versagen
    ∧ errichtungGebunden { musterAntrag with vergabe := .zusage } = .erteilen
    ∧ errichtungGebunden { musterAntrag with bedarf := .nein, inGzgVerordnungGeregelt := true } = .offen
    ∧ errichtungGebunden { musterAntrag with inGzgVerordnungGeregelt := true } = .erteilen
    ∧ errichtungGebunden { musterAntrag with bauanforderungenErfuellt := .nein } = .versagen := by decide

/-- § 4 Abs 8: Ein Krankenversicherungsträger braucht zur Errichtung einer bettenführenden Krankenanstalt keine Bewilligung. -/
def bewilligungNoetigGeltend (krankenversicherungstraeger : Bool) : Bool := !krankenversicherungstraeger

theorem versicherungstraeger_ohne_bewilligung : bewilligungNoetigGeltend true = false ∧ bewilligungNoetigGeltend false = true := by decide

/-- § 6 Abs 1 Z 1 bis 7. -/
structure Betriebsantrag where
  errichtungsbewilligungUndAuflagenErfuellt : Wertung
  /-- § 6 Abs 1 Z 2: Ausstattung und Betriebsanlage entsprechen den sicherheits- und gesundheitspolizeilichen Vorschriften, und die Vorgaben
      der Verordnungen nach §§ 23 oder 24 G-ZG bzw. des Landeskrankenanstaltenplans sind erfüllt. -/
  ausstattungSicher : Wertung
  benuetzungsbewilligungErforderlich : Bool
  benuetzungsbewilligungLiegtVor : Bool
  anstaltsordnungUnbedenklich : Wertung
  personalUndLeitungen : Wertung
  strukturqualitaetErfuellt : Wertung
  versicherungErforderlich : Bool
  versicherungNachgewiesen : Bool

/-- § 6 Abs 1 und 2: Ein Sozialversicherungsträger braucht nur Z 2 bis 6. -/
def betriebGeltend (sozialversicherungstraeger : Bool) (a : Betriebsantrag) : Wertung :=
  let kern := und a.ausstattungSicher <|
    und (ofBool (!a.benuetzungsbewilligungErforderlich || a.benuetzungsbewilligungLiegtVor)) <|
    und a.anstaltsordnungUnbedenklich <| und a.personalUndLeitungen a.strukturqualitaetErfuellt
  if sozialversicherungstraeger then kern
  else und a.errichtungsbewilligungUndAuflagenErfuellt <| und kern (ofBool (!a.versicherungErforderlich || a.versicherungNachgewiesen))

def musterBetrieb : Betriebsantrag :=
  { errichtungsbewilligungUndAuflagenErfuellt := .ja, ausstattungSicher := .ja, benuetzungsbewilligungErforderlich := true,
    benuetzungsbewilligungLiegtVor := true, anstaltsordnungUnbedenklich := .ja, personalUndLeitungen := .ja,
    strukturqualitaetErfuellt := .ja, versicherungErforderlich := true, versicherungNachgewiesen := true }

theorem betrieb_faelle :
    betriebGeltend false musterBetrieb = .ja
    ∧ betriebGeltend false { musterBetrieb with errichtungsbewilligungUndAuflagenErfuellt := .nein } = .nein
    ∧ betriebGeltend true { musterBetrieb with errichtungsbewilligungUndAuflagenErfuellt := .nein, versicherungNachgewiesen := false } = .ja
    ∧ betriebGeltend false { musterBetrieb with versicherungNachgewiesen := false } = .nein
    ∧ betriebGeltend false { musterBetrieb with benuetzungsbewilligungLiegtVor := false } = .nein
    ∧ betriebGeltend false { musterBetrieb with benuetzungsbewilligungErforderlich := false, benuetzungsbewilligungLiegtVor := false } = .ja
    ∧ betriebGeltend true { musterBetrieb with ausstattungSicher := .nein } = .nein
    ∧ betriebGeltend true { musterBetrieb with anstaltsordnungUnbedenklich := .nein } = .nein
    ∧ betriebGeltend true { musterBetrieb with personalUndLeitungen := .offen } = .offen
    ∧ betriebGeltend true { musterBetrieb with strukturqualitaetErfuellt := .nein } = .nein := by decide

/-- Inkrafttreten des StKAG 2012 (7. Dezember 2012). -/
def versicherungAb : Datum := ⟨2012, 12, 7⟩

/-- § 17 Abs 1 und § 117 Abs 5: versicherungspflichtig sind Träger, die weder Gebietskörperschaft noch Körperschaft öffentlichen Rechts
    noch deren Eigengesellschaft sind; wer beim Inkrafttreten schon eine Betriebsbewilligung hatte, hatte sechs Monate Zeit.
    `none`: Tag vor dem Inkrafttreten, oder der Tag liegt zwischen dem rechnerischen Ende der sechs Monate und dem nächsten
    Werktag. -/
def versicherungPflichtig (tag : Datum) (t : Traeger) (bewilligtVorBeginn : Bool) : Option Bool :=
  if Datum.lt tag versicherungAb then none
  else if t != .sonstiger then some false
  else if bewilligtVorBeginn then
    match rechtzeitigMitOderOhneVerschiebung (versicherungAb.plusMonate 6) tag with
    | .ja => some false
    | .nein => some true
    | .offen => none
  else some true

/-- § 15 Abs 2 Z 2: Die Betriebsbewilligung ist zurückzunehmen, wenn der Betrieb nicht innerhalb eines Jahres nach ihrer Erteilung
    aufgenommen worden ist. `ja`: zurückzunehmen. `aufgenommen = none`: bis `heute` nicht aufgenommen. Ob das Jahr an einem freien Tag
    weiterläuft, sagt der Text nicht (`offen`). -/
def zuruecknahmeWegenNichtaufnahmeGeltend (erteilung heute : Datum) (aufgenommen : Option Datum) : Wertung :=
  nicht (rechtzeitigMitOderOhneVerschiebung (erteilung.plusJahre 1) (aufgenommen.getD heute))

theorem nichtaufnahme_grenze :
    zuruecknahmeWegenNichtaufnahmeGeltend ⟨2026, 3, 9⟩ ⟨2028, 1, 1⟩ (some ⟨2027, 3, 9⟩) = .nein
    ∧ zuruecknahmeWegenNichtaufnahmeGeltend ⟨2026, 3, 9⟩ ⟨2027, 3, 10⟩ none = .ja
    ∧ zuruecknahmeWegenNichtaufnahmeGeltend ⟨2026, 3, 9⟩ ⟨2027, 3, 9⟩ none = .nein := by decide +kernel

/-- § 15 Abs 2 Z 1, Z 2 und Abs 3. -/
def betriebsbewilligungGeltend (voraussetzungWeg mangelNachtraeglich nichtAufgenommenOderUnterbrochen schwererMangelNichtBehoben : Bool) : Folge :=
  if voraussetzungWeg || mangelNachtraeglich || nichtAufgenommenOderUnterbrochen then .zuruecknehmen
  else if schwererMangelNichtBehoben then .darfZuruecknehmen
  else .keine

theorem zuruecknahme_faelle :
    betriebsbewilligungGeltend true false false false = .zuruecknehmen
    ∧ betriebsbewilligungGeltend false true false false = .zuruecknehmen
    ∧ betriebsbewilligungGeltend false false true false = .zuruecknehmen
    ∧ betriebsbewilligungGeltend false false false true = .darfZuruecknehmen
    ∧ betriebsbewilligungGeltend false false false false = .keine := by decide

/-- § 15 Abs 4: Die unerstreckbare Frist zur Behebung beträgt höchstens ein Jahr. -/
def behebungsfristZulaessigGeltend (monate : Nat) : Bool := decide (monate ≤ 12)

theorem behebungsfrist_grenze : behebungsfristZulaessigGeltend 12 = true ∧ behebungsfristZulaessigGeltend 13 = false := by decide

/-- Die sechs Monate enden am Freitag, 7. Juni 2013. -/
theorem versicherung_uebergang :
    versicherungPflichtig ⟨2012, 12, 6⟩ .sonstiger false = none
    ∧ versicherungPflichtig ⟨2012, 12, 7⟩ .sonstiger false = some true
    ∧ versicherungPflichtig ⟨2013, 6, 7⟩ .sonstiger true = some false
    ∧ versicherungPflichtig ⟨2013, 6, 8⟩ .sonstiger true = some true
    ∧ versicherungPflichtig ⟨2026, 1, 1⟩ .gebietskoerperschaft false = some false := by decide +kernel

/-- § 15 Abs 1: Die Errichtungsbewilligung ist abzuändern oder zurückzunehmen, wenn eine vorgeschriebene Voraussetzung weggefallen ist oder ein
    ursprünglich bestandener, noch fortdauernder Mangel nachträglich hervorkommt. `zuruecknehmen` steht für „abzuändern oder
    zurückzunehmen“. -/
def errichtungsbewilligungEingriffGeltend (voraussetzungWeg mangelNachtraeglich : Bool) : Folge :=
  if voraussetzungWeg || mangelNachtraeglich then .zuruecknehmen else .keine

theorem eingriff_faelle :
    errichtungsbewilligungEingriffGeltend true false = .zuruecknehmen
    ∧ errichtungsbewilligungEingriffGeltend false true = .zuruecknehmen
    ∧ errichtungsbewilligungEingriffGeltend false false = .keine := by decide

theorem errichtung_lesart :
    errichtungGebunden musterAntrag = .erteilen ∧ errichtungGeltend musterAntrag = .offen
    ∧ errichtungGeltend { musterAntrag with anlageGesichert := false } = .versagen := by decide

/-! ## Mit Stichtag

Die Funktionen mit der Endung `Geltend` rechnen die heute geltende Fassung; die folgenden nehmen den Stichtag und sagen vor deren Beginn
nichts (`none`). -/

/-- `errichtungGeltend` ab dem 1. 1. 2024. -/
def errichtung (stichtag : Datum) (a : Antrag) : Option Errichtung :=
  fassungAb ⟨2024, 1, 1⟩ stichtag (errichtungGeltend a)

/-- `bewilligungNoetigGeltend` ab dem 1. 1. 2024. -/
def bewilligungNoetig (stichtag : Datum) (krankenversicherungstraeger : Bool) : Option Bool :=
  fassungAb ⟨2024, 1, 1⟩ stichtag (bewilligungNoetigGeltend krankenversicherungstraeger)

/-- `betriebGeltend` ab dem 10. 12. 2019. -/
def betrieb (stichtag : Datum) (sozialversicherungstraeger : Bool) (a : Betriebsantrag) : Option Wertung :=
  fassungAb ⟨2019, 12, 10⟩ stichtag (betriebGeltend sozialversicherungstraeger a)

/-- `betriebsbewilligungGeltend` ab dem 9. 1. 2018. -/
def betriebsbewilligung (stichtag : Datum) (voraussetzungWeg mangelNachtraeglich nichtAufgenommenOderUnterbrochen schwererMangelNichtBehoben : Bool) : Option Folge :=
  fassungAb ⟨2018, 1, 9⟩ stichtag (betriebsbewilligungGeltend voraussetzungWeg mangelNachtraeglich nichtAufgenommenOderUnterbrochen schwererMangelNichtBehoben)

/-- `behebungsfristZulaessigGeltend` ab dem 9. 1. 2018. -/
def behebungsfristZulaessig (stichtag : Datum) (monate : Nat) : Option Bool :=
  fassungAb ⟨2018, 1, 9⟩ stichtag (behebungsfristZulaessigGeltend monate)

/-- `errichtungsbewilligungEingriffGeltend` ab dem 9. 1. 2018. -/
def errichtungsbewilligungEingriff (stichtag : Datum) (voraussetzungWeg mangelNachtraeglich : Bool) : Option Folge :=
  fassungAb ⟨2018, 1, 9⟩ stichtag (errichtungsbewilligungEingriffGeltend voraussetzungWeg mangelNachtraeglich)

/-- § 17 Abs 2: derselbe Mindestinhalt wie § 27a Abs 2 Oö. KAG, ab dem 7. 12. 2012. -/
def vertragGenuegt (stichtag : Datum) (versichererBerechtigt : Bool) (jeFallCent : Nat) (jeJahrCent : Option Nat) (nachhaftungBeschraenkt : Bool) : Option Bool :=
  fassungAb versicherungAb stichtag (vertragGenuegtGeltend versichererBerechtigt jeFallCent jeJahrCent nachhaftungBeschraenkt)

/-- § 17 Abs 1 Satz 2: Durchgriff bei der Eigengesellschaft ohne entsprechende Versicherung, ab dem 7. 12. 2012. -/
def durchgriff (stichtag : Datum) (t : Traeger) (versichert : Bool) : Option Bool :=
  fassungAb versicherungAb stichtag (durchgriffGeltend t versichert)

theorem vertrag_stichtag :
    vertragGenuegt ⟨2026, 1, 1⟩ true 200000000 (some 1000000000) false = some true
    ∧ vertragGenuegt ⟨2026, 1, 1⟩ true 199999999 none false = some false
    ∧ durchgriff ⟨2026, 1, 1⟩ .eigengesellschaft false = some true
    ∧ durchgriff ⟨2026, 1, 1⟩ .eigengesellschaft true = some false := by decide +kernel

/-- `zuruecknahmeWegenNichtaufnahmeGeltend` für einen Tag `heute` ab dem 9. 1. 2018; davor `none`. -/
def zuruecknahmeWegenNichtaufnahme (erteilung heute : Datum) (aufgenommen : Option Datum) : Option Wertung :=
  fassungAb ⟨2018, 1, 9⟩ heute (zuruecknahmeWegenNichtaufnahmeGeltend erteilung heute aufgenommen)

/-- Vor dem Beginn der Fassung keine Antwort der Fristfunktion. -/
theorem frist_stichtag (heute : Datum) (h : Datum.lt heute ⟨2018, 1, 9⟩ = true) (e : Datum) (b : Option Datum) :
    zuruecknahmeWegenNichtaufnahme e heute b = none := by
  simp [zuruecknahmeWegenNichtaufnahme, fassungAb, h]

/-- Für alle Eingaben: am Tag vor dem Beginn der Fassung keine Antwort, ab dem Beginn die der geltenden Fassung. -/
theorem fassung_grenzen :
    (∀ (a : Antrag), errichtung ⟨2023, 12, 31⟩ a = none
      ∧ errichtung ⟨2024, 1, 1⟩ a = some (errichtungGeltend a)) ∧
    (∀ (krankenversicherungstraeger : Bool), bewilligungNoetig ⟨2023, 12, 31⟩ krankenversicherungstraeger = none
      ∧ bewilligungNoetig ⟨2024, 1, 1⟩ krankenversicherungstraeger = some (bewilligungNoetigGeltend krankenversicherungstraeger)) ∧
    (∀ (sozialversicherungstraeger : Bool) (a : Betriebsantrag), betrieb ⟨2019, 12, 9⟩ sozialversicherungstraeger a = none
      ∧ betrieb ⟨2019, 12, 10⟩ sozialversicherungstraeger a = some (betriebGeltend sozialversicherungstraeger a)) ∧
    (∀ (voraussetzungWeg mangelNachtraeglich nichtAufgenommenOderUnterbrochen schwererMangelNichtBehoben : Bool), betriebsbewilligung ⟨2018, 1, 8⟩ voraussetzungWeg mangelNachtraeglich nichtAufgenommenOderUnterbrochen schwererMangelNichtBehoben = none
      ∧ betriebsbewilligung ⟨2018, 1, 9⟩ voraussetzungWeg mangelNachtraeglich nichtAufgenommenOderUnterbrochen schwererMangelNichtBehoben = some (betriebsbewilligungGeltend voraussetzungWeg mangelNachtraeglich nichtAufgenommenOderUnterbrochen schwererMangelNichtBehoben)) ∧
    (∀ (monate : Nat), behebungsfristZulaessig ⟨2018, 1, 8⟩ monate = none
      ∧ behebungsfristZulaessig ⟨2018, 1, 9⟩ monate = some (behebungsfristZulaessigGeltend monate)) := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> intros <;> exact ⟨rfl, rfl⟩

end AustrianLawLean.StKAG.Bewilligung
