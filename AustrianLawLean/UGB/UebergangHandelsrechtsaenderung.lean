import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.UGB.UebergangStichtage906
import AustrianLawLean.UGB.ZeitfrachtPfandrechtVerfrachter

/-!
# Übergang zum Unternehmensgesetzbuch (§ 907 UGB)

Fassung: RIS, geltende Fassung vom 24. Dezember 2026, CC BY 4.0, UGB (Gesetzesnummer `10001702`): § 907 (`NOR40098026`).

**Was heute noch wirkt:** für vor 2007 errichtete Personengesellschaften das alte Recht in der Liste des Abs 9 und bei § 142, für ältere Todesfälle, Einantwortungen, Bestellungen, Vereinbarungen und Geschäfte der jeweilige Stichtag, und die Sperre für Firmen ohne Rechtsformzusatz (Abs 4 Z 4). Abs 10 hat keinen Anwendungsfall mehr, der nach dem Ablauf des 31. Dezember 2014 liegt: § 136 ist damit außer Kraft (§ 906 Abs 26).

§ 907 regelt, wie die Rechtslage nach dem Handelsgesetzbuch in die neue ab 1. Jänner 2007 überging. Die zitierte Fassung gilt seit 8. Mai 2008; frühere Fassungen unterscheiden sich für die Zeit vor 2007 nicht im Modell.

**Lesarten.** ‚Altgesellschaft‘ ist eine vor 2007 errichtete Personengesellschaft. Nach Abs 11 Satz 2 bleibt für frühere Einantwortungen das bisherige Recht; gemeint ist die Zeit vor den drei Monaten vor dem 1. Jänner 2007. Der 1. Jänner 2010 war ein Feiertag: Ob die Anmeldefrist dadurch bis 4. Jänner lief, sagt § 907 nicht; dort ist die Antwort offen. Für Beobachtungszeiträume, die den 1. Jänner 2007 überlappen, ist sie ebenfalls offen.

Zitate:
* **§ 907 UGB:**
  * § 907 Abs 1: „Kaufleute im Sinne des Ersten Abschnitts des Ersten Buches des HGB gelten mit In-Kraft-Treten des Handelsrechts-Änderungsgesetzes, BGBl. I Nr. 120/2005, als Unternehmer im Sinne von § 1 in der Fassung dieses Gesetzes.“
  * § 907 Abs 2 Satz 1: „Vor dem 1. Jänner 2007 entstandene offene Handelsgesellschaften, offene Erwerbsgesellschaften und Kommanditerwerbsgesellschaften gelten unbeschadet der Abs. 8 bis 14 mit 1. Jänner 2007 als offene Gesellschaften bzw. Kommanditgesellschaften.“
  * § 907 Abs 2 Satz 2: „Sofern ihr Gegenstand auf eine unternehmerische Tätigkeit gerichtet ist, gelten sie ab diesem Zeitpunkt als Unternehmer im Sinne von § 1 in der Fassung des Handelsrechts-Änderungsgesetzes, BGBl. I Nr. 120/2005.“
  * § 907 Abs 3 Satz 1: „Vordrucke von Geschäftspapieren und Bestellscheinen sowie Webseiten haben bei Kapitalgesellschaften spätestens ab 1. Jänner 2007, bei anderen Unternehmern spätestens ab 1. Jänner 2010 den Bestimmungen des § 14 in der Fassung des Handelsrechts-Änderungsgesetzes, BGBl. I Nr. 120/2005, zu entsprechen.“
  * § 907 Abs 3 Satz 2: „Bis dahin finden ansonsten die bisher geltenden Bestimmungen Anwendung.“
  * § 907 Abs 4 Satz 1: „Vor dem 1. Jänner 2007 in das Firmenbuch eingetragene Firmen können mit folgender Maßgabe weitergeführt werden:“
  * § 907 Abs 4 Z 1: „Eingetragene Einzelunternehmer haben spätestens ab dem 1. Jänner 2010 im Geschäftsverkehr ihrer Firma den in § 19 Abs. 1 Z 1 in der Fassung des Handelsrechts-Änderungsgesetzes, BGBl. I Nr. 120/2005, bezeichneten Rechtsformzusatz beizufügen und die Änderung bis zu diesem Zeitpunkt zur Eintragung ins Firmenbuch anzumelden.“
  * § 907 Abs 4 Z 2 Satz 1: „Eingetragene Personengesellschaften haben spätestens ab dem 1. Jänner 2010 im Geschäftsverkehr ihrer Firma die in § 19 Abs. 1 Z 2 und 3 in der Fassung des Handelsrechts-Änderungsgesetzes, BGBl. I Nr. 120/2005, bezeichneten Rechtsformzusätze beizufügen und die Änderung bis zu diesem Zeitpunkt zur Eintragung im Firmenbuch anzumelden.“
  * § 907 Abs 4 Z 2 Satz 2: „Eine offene Handelsgesellschaft, die zum Zeitpunkt des In-Kraft-Tretens des Handelsrechts-Änderungsgesetzes, BGBl. I Nr. 120/2005, den Rechtsformzusatz … OHG … in ihrer Firma führt, kann diesen beibehalten.“
  * § 907 Abs 4 Z 3 Satz 1: „Auf Anmeldungen zur Eintragung in das Firmenbuch, die ausschließlich die Aufnahme der nach den § 19 Abs. 1 Z 1 bis 3 in der Fassung des Handelsrechts-Änderungsgesetzes, BGBl. I Nr. 120/2005, vorgeschriebenen Rechtsformzusätze in eine Firma zum Gegenstand haben, ist § 11 FBG anzuwenden.“
  * § 907 Abs 4 Z 3 Satz 2: „Solche Anmeldungen sowie Firmenbucheintragungen, die auf Grund dieser Anmeldungen vorgenommen werden, sind von den Gerichtsgebühren befreit, wenn die Anmeldung vor dem 1. Jänner 2010 beim Firmenbuchgericht eingelangt ist.“
  * § 907 Abs 4 Z 3 Satz 3: „Wird in der Eingabe, die die Anmeldung enthält, darüber hinaus noch die Vornahme weiterer Eintragungen begehrt, so ist für die Eingabe die Eingabengebühr nach Tarifpost 10 Z I lit. a GGG und sind für diese Eintragungen die Eintragungsgebühren nach Tarifpost 10 Z I lit. b oder c GGG zu entrichten; hingegen ist auch in diesen Fällen die Aufnahme des Rechtsformzusatzes in die Firma von der Eintragungsgebühr nach Tarifpost 10 Z I lit. b Z 1 GGG befreit.“
  * § 907 Abs 4 Z 4: „Entspricht der Unternehmer der genannten Verpflichtung nicht, werden ab dem 1. Jänner 2010 keine weiteren Eintragungen in das Firmenbuch vorgenommen.“
  * § 907 Abs 4 Z 5: „Bestehende Personengesellschaften, die nicht im Firmenbuch eingetragen sind, sind bis zum 1. Jänner 2010 unter Berücksichtigung von § 19 Abs. 1 Z 2 zur Eintragung in das Firmenbuch anzumelden.“
  * § 907 Abs 4 Z 6: „In der Eintragung ist auf die Anpassung an die Bestimmungen dieses Bundesgesetzes hinzuweisen.“
  * § 907 Abs 5 Satz 1: „Für neu einzutragende Firmenwortlaute gilt:“
  * § 907 Abs 5 Z 1: „Ein zur Eintragung in das Firmenbuch angemeldeter Firmenwortlaut, der nicht den Bestimmungen der §§ 18 ff. in der Fassung des Handelsrechts-Änderungsgesetzes, BGBl. I Nr. 120/2005, entspricht, kann nach In-Kraft-Treten dieses Bundesgesetzes nicht mehr in das Firmenbuch eingetragen werden.“
  * § 907 Abs 5 Z 2: „Ein vor In-Kraft-Treten des Handelsrechts-Änderungsgesetzes, BGBl. I Nr. 120/2005, zur Eintragung in das Firmenbuch angemeldeter Firmenwortlaut, der bereits den damit geänderten Bestimmungen der §§ 18 ff. entspricht, kann nach In-Kraft-Treten dieses Bundesgesetzes in das Firmenbuch eingetragen werden.“
  * § 907 Abs 6: „Die §§ 38 und 39 in der Fassung des Handelsrechts-Änderungsgesetzes, BGBl. I Nr. 120/2005, sind auf nach dem 31. Dezember 2006 vereinbarte Unternehmensübergänge anzuwenden.“
  * § 907 Abs 7: „§ 40 in der Fassung des Handelsrechts-Änderungsgesetzes, BGBl. I Nr. 120/2005, ist auf die Fortführung eines Unternehmens durch den Erben anzuwenden, wenn der Erbanfall nach dem 31. Dezember 2006 liegt.“
  * § 907 Abs 8: „Sofern in der Folge nichts anderes bestimmt wird, sind die Bestimmungen des Zweiten Buches in der Fassung des Handelsrechts-Änderungsgesetzes, BGBl. I Nr. 120/2005, auch auf Gesellschaften anzuwenden, die vor dem 1. Jänner 2007 errichtet wurden.“
  * § 907 Abs 9 Satz 1: „§ 123 in der Fassung des Handelsrechts-Änderungsgesetzes, BGBl. I Nr. 1202005, ist auf nach dem 31. Dezember 2006 errichtete Personengesellschaften anzuwenden.“
  * § 907 Abs 9 Satz 2: „Sofern unter den Gesellschaftern nichts anderes vereinbart wurde, gilt dies auch für die §§ 109, 119, 120, 121 Abs. 1 und 2, 122 Abs. 1, 124 Abs. 1, 137 Abs. 4, 141 Abs. 1 erster Satz, 154 Abs. 2, 155 Abs. 1 und 4 sowie 167 bis 169.“
  * § 907 Abs 9 Satz 3: „Auf vor diesem Zeitpunkt errichtete Gesellschaften sind die bisher geltenden Bestimmungen weiter anzuwenden.“
  * § 907 Abs 10 Satz 1: „§ 136 Abs. 1 in der Fassung des Handelsrechts-Änderungsgesetzes, BGBl. I Nr. 120/2005, ist auf die einstweilige Fortführung von Geschäften anzuwenden, wenn die Gesellschaft nach dem 31. Dezember 2006 durch den Tod eines Gesellschafters aufgelöst würde.“
  * § 907 Abs 10 Satz 2: „Liegt der Tod des Gesellschafters vor diesem Zeitpunkt, so ist die bisher geltende Bestimmung weiter anzuwenden.“
  * § 907 Abs 11 Satz 1: „§ 139 Abs. 3 in der Fassung des Handelsrechts-Änderungsgesetzes, BGBl. I Nr. 120/2005, ist auch auf Erben anzuwenden, denen die Verlassenschaft innerhalb von drei Monaten vor dem 1. Jänner 2007 eingeantwortet wurde.“
  * § 907 Abs 11 Satz 2: „Wurde die Verlassenschaft vor diesem Zeitpunkt eingeantwortet, so ist die bisher geltende Bestimmung weiter anzuwenden.“
  * § 907 Abs 12 Satz 1: „§ 149 in der Fassung des Handelsrechts-Änderungsgesetzes, BGBl. I Nr. 120/2005 ist auf Liquidatoren anzuwenden, die nach dem 31. Dezember 2006 bestellt werden.“
  * § 907 Abs 12 Satz 2: „Auf vor diesem Zeitpunkt bestellte Liquidatoren ist die bisher geltende Bestimmung weiter anzuwenden.“
  * § 907 Abs 13 Satz 1: „§ 160 in der Fassung des Handelsrechts-Änderungsgesetzes, BGBl. I Nr. 120/2005, ist auf vor dem 1. Jänner 2007 entstandene Verbindlichkeiten anzuwenden, wenn das Ausscheiden eines Gesellschafters oder sein Wechsel in die Rechtsstellung eines Kommanditisten nach diesem Zeitpunkt vereinbart wurde.“
  * § 907 Abs 13 Satz 2: „Auf vor diesem Zeitpunkt getroffene Vereinbarungen über das Ausscheiden eines Gesellschafters oder einen Wechsel in die Rechtsstellung eines Kommanditisten sind die bisher geltenden Bestimmungen weiter anzuwenden.“
  * § 907 Abs 14 Satz 1: „§ 176 in der Fassung des Handelsrechts-Änderungsgesetzes, BGBl. I Nr. 120/2005, ist auf nach dem 31. Dezember 2006 errichtete Kommanditgesellschaften anzuwenden.“
  * § 907 Abs 14 Satz 2: „Für die Haftung eines Kommanditisten einer vor diesem Zeitpunkt errichteten Kommanditgesellschaft ist die bisher geltende Bestimmung weiter anzuwenden.“
  * § 907 Abs 15: „§ 178 in der Fassung des Handelsrechts-Änderungsgesetzes, BGBl. I Nr. 120/2005, ist auf nach dem 31. Dezember 2006 vorgenommene rechtsgeschäftliche Handlungen im Namen einer unternehmerisch tätigen Gesellschaft bürgerlichen Rechts anzuwenden.“
  * § 907 Abs 16 Satz 1: „Für Unternehmer, die vor dem 1. Jänner 2007 nicht zur Rechnungslegung verpflichtet waren, sind ab diesem Stichtag die Beobachtungszeiträume des § 189 Abs. 2 für den Eintritt der Rechtsfolgen des § 189 Abs. 1 Z 2 maßgeblich.“
  * § 907 Abs 16 Satz 2: „Für Unternehmer, die vor dem 1. Jänner 2007 rechnungslegungspflichtig waren, sind für den Eintritt und den Entfall der Rechtsfolgen des § 189 Abs. 1 Z 2 auch Beobachtungszeiträume maßgeblich, die vor dem 1. Jänner 2007 liegen.“
  * § 907 Abs 16 Satz 3: „Für die Beurteilung der Rechnungslegungspflicht vor dem 1. Jänner 2007 sind im Zweifel die Umsatzgrenzen des § 125 Abs. 1 lit. a BAO in der bis 31. Dezember 2006 anzuwendenden Fassung heranzuziehen.“
  * § 907 Abs 17 Satz 1: „Vor dem 1. Jänner 2007 eingetragene Erwerbsgesellschaften und Kommanditerwerbsgesellschaften, bei denen kein unbeschränkt haftender Gesellschafter eine natürliche Person ist, sind erstmals für Geschäftsjahre gemäß § 189 Abs. 1 Z 1 rechnungslegungspflichtig, die nach dem 31. Dezember 2007 beginnen.“
  * § 907 Abs 17 Satz 2: „Zugleich beginnen die Beobachtungszeiträume gemäß § 221 Abs. 4 Z 1 und § 246 Abs. 2.“
  * § 907 Abs 18: „Die mit dem Handelsrechts-Änderungsgesetz, BGBl. I Nr. 120/2005, geänderten Bestimmungen des Vierten Buches (§§ 343 bis 450) sind auf nach dem 31. Dezember 2006 abgeschlossene Rechtsgeschäfte anzuwenden.“
  * § 907 Abs 19: „Auf vor dem 1. Jänner 2007 errichtete Reedereien sowie vereinbarte Verbodmungen sind die bisher geltenden Bestimmungen weiter anzuwenden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 24. Dezember 2026: ‚UGB §907‘ (Justiz) 4 Rechtssätze, ‚HGB §907‘ 0; Wortsuchen VwGH 1 Rechtssatz und 2 Entscheidungstexte (nicht ausgewertet).
* OGH 6Ob152/08h (RS0123943; in 6Ob78/17i wiederholt, dort nicht entscheidungstragend): »Nach § 907 Abs 9 UGB ist § 141 Abs 1 Satz 1 UGB auf Altgesellschaften nicht anwendbar.«; Satz 2 ist nicht selbstständig anwendbar; § 142 gilt nur im selben Umfang (siehe RS0123945 und die Spannung).
* OGH 6Ob152/08h (RS0123944, RS0123945): § 141 Abs 1 Satz 1 ist gegenüber früher nichts Neues; soweit § 142 die Ausschließungsklage ergänzt, ist seine Anwendung auf Altgesellschaften ‚wohl folgerichtig‘, die Erweiterung auf den Übergang ohne Ausschlussgrund gehört dagegen zur Reform.
* OGH 6Ob132/07s (RS0122802): Alte Firmen dürfen weitergeführt werden, »Dies gilt aber nur für nach der alten Rechtslage zulässigerweise geführte Firmen.« (Abs 4; das Modell rechnet die frühere Zulässigkeit nicht).

## Spannungen

### § 142 bei Altgesellschaften: nach dem Gesetz gilt das neue Zweite Buch, die Rechtsprechung schränkt ein
**Art:** Einschränkung

**Wortlaut:** § 907 Abs 8 „Sofern in der Folge nichts anderes bestimmt wird, sind die Bestimmungen des Zweiten Buches in der Fassung des Handelsrechts-Änderungsgesetzes, BGBl. I Nr. 120/2005, auch auf Gesellschaften anzuwenden, die vor dem 1. Jänner 2007 errichtet wurden.“ (`NOR40098026`); Abs 9 nennt § 142 nicht.

**Rechtsprechung:** OGH 6Ob152/08h, 7. August 2008, RS0123943: »Verneint man die Anwendbarkeit des § 141 Abs 1 UGB zur Gänze, muss dies auch für § 142 UGB gelten.« RS0123945 zum Fall einer Ergänzung zur Ausschließungsklage: »ist die Anwendbarkeit auch auf Altgesellschaften wohl durchaus folgerichtig.« In 6Ob78/17i (7. Juli 2017, dort nicht entscheidungstragend) beschränkt der OGH den Ausschluss auf den Übergang ohne Ausschlussgrund.

**Modell:** `zweitesBuch` gibt das alte Recht nur ohne Ausschlussgrund; mit Ausschlussgrund oder unbekannt ist die Antwort offen (`zweites_buch_907`).

## Befunde

* **Befund:** Wer früher Kaufmann war, ist Unternehmer; aus OHG und OEG wurde die OG, aus der KEG die KG (`altgesellschaften_907`).
* **Befund:** Alte Firmen dürfen bleiben, brauchen aber ab 2010 den Rechtsformzusatz; die ‚OHG‘ darf ihren Namen behalten (`firmenfortfuehrung_907`, `ohg_behalten_einstimmig`, `gebuehren_907`).
* **Befund:** Für Altgesellschaften gilt bei vielen Regeln im Gesellschaftsrecht weiter das frühere Recht oder ihr Vertrag (`zweites_buch_907`); bei Geschäften und Todesfällen entscheidet der Tag (`stichtage_907`).

**Annahmen:** Errichtungs-, Erklärungs- und Ereignistage sind Eingaben. Ob ein Firmenwortlaut den neuen Regeln entspricht, ist eine Wertung.

## Nicht modelliert

* @nicht-modelliert 10001702/p907/abs4/z3/satz1: Verweis auf § 11 FBG (vereinfachte Anmeldung).
* @nicht-modelliert 10001702/p907/abs4/z6: Inhalt der Eintragung.
* @nicht-modelliert 10001702/p907/abs16/satz3: Beweisregel für Zeiträume vor 2007.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 907 UGB (Übergang zum UGB: Gesellschaften, Firma, Stichtage) | `altgesellschaften_907`, `papiere_907`, `firmenfortfuehrung_907`, `ohg_behalten_einstimmig`, `gebuehren_907`, `firmeneintragung_907`, `stichtage_907`, `abs18_einstimmig`, `zweitesBuch_nie_widerspruch`, `zweites_buch_907`, `eigene_regeln_907`, `rechnungslegung_907`

namespace AustrianLawLean.UGB.UebergangHandelsrechtsaenderung

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.UGB.UebergangStichtage906 (GesbRFassung gesbrFassung)

/-- Der Tag, ab dem das Handelsrechts-Änderungsgesetz gilt. -/
def stichtag : Datum := ⟨2007, 1, 1⟩

/-- `true`: das Ereignis liegt vor dem 1. Jänner 2007. -/
def vorStichtag (d : Datum) : Bool := Datum.lt d stichtag

/-! ## Unternehmer, Gesellschaften, Geschäftspapiere (Abs 1 bis 3) -/

/-- § 907 Abs 1: Wer Kaufmann nach dem HGB war, gilt mit dem Inkrafttreten als Unternehmer; für andere sagt der Absatz nichts.

@key 10001702/p907/abs1 -/
def giltAlsUnternehmer (warKaufmannNachHgb : Wertung) : Wertung :=
  if warKaufmannNachHgb = .ja then .ja else .offen

inductive Altform where
  | ohg
  | oeg
  | keg
  deriving DecidableEq, Repr

inductive Neuform where
  | og
  | kg
  deriving DecidableEq, Repr

/-- § 907 Abs 2 Satz 1: Vor 2007 entstandene OHG, OEG und KEG gelten mit 1. Jänner 2007 als OG bzw. KG. `none`: erst 2007 oder später entstanden (keine Altgesellschaft).

@key 10001702/p907/abs2/satz1 -/
def alsNeueRechtsform (a : Altform) (entstanden : Datum) : Option Neuform :=
  if vorStichtag entstanden then
    some (match a with | .ohg | .oeg => .og | .keg => .kg)
  else none

/-- § 907 Abs 2 Satz 2: Ist der Gegenstand auf eine unternehmerische Tätigkeit gerichtet, gilt die Altgesellschaft als Unternehmer.

@key 10001702/p907/abs2/satz2 -/
def altgesellschaftUnternehmer (a : Altform) (entstanden : Datum) (gegenstandUnternehmerisch : Wertung) : Wertung :=
  match alsNeueRechtsform a entstanden with
  | some _ => if gegenstandUnternehmerisch = .ja then .ja else .offen
  | none => .offen

/-- Welches Recht für die Angaben auf Geschäftspapieren nach § 14 gilt. -/
inductive Papierrecht where
  | neuesRecht
  | bisherigesRecht
  deriving DecidableEq, Repr

/-- § 907 Abs 3: Vordrucke, Bestellscheine und Webseiten müssen bei Kapitalgesellschaften ab 1. Jänner 2007, sonst ab 1. Jänner 2010 § 14 neu entsprechen; bis dahin gilt das bisherige Recht.

@key 10001702/p907/abs3/satz1
@key 10001702/p907/abs3/satz2 -/
def papierrecht (kapitalgesellschaft : Bool) (tag : Datum) : Papierrecht :=
  if Datum.lt tag (if kapitalgesellschaft then ⟨2007, 1, 1⟩ else ⟨2010, 1, 1⟩) then .bisherigesRecht else .neuesRecht

/-! ## Firmen (Abs 4 und 5) -/

/-- Eintragungsgrenze der Anpassung. -/
def anpassungsfrist : Datum := ⟨2010, 1, 1⟩

/-- § 907 Abs 4 Satz 1, Z 1, Z 2: Eingetragene Firmen aus der Zeit vor 2007 (Einzelunternehmer und eingetragene Personengesellschaften) müssen ab 1. Jänner 2010 den neuen Rechtsformzusatz führen. Ausnahme (Z 2 Satz 2): die OHG, die am 1. Jänner 2007 ‚OHG‘ führte und ihn beibehält.

@key 10001702/p907/abs4/satz1
@key 10001702/p907/abs4/z1
@key 10001702/p907/abs4/z2/satz1 -/
def rechtsformzusatzPflicht (eingetragen : Datum) (einzelunternehmerOderPersonengesellschaft offeneHandelsgesellschaft fuehrteOhgBeimInkrafttreten : Wertung) (tag : Datum) : Wertung :=
  if vorStichtag eingetragen then
    Wertung.und einzelunternehmerOderPersonengesellschaft
      (Wertung.und (Wertung.ofBool (Datum.le anpassungsfrist tag)) (Wertung.und offeneHandelsgesellschaft fuehrteOhgBeimInkrafttreten).nicht)
  else .offen

/-- § 907 Abs 4 Z 2 Satz 2: Eine OHG, die am 1. Jänner 2007 ‚OHG‘ in der Firma führte, darf den Zusatz beibehalten; für andere sagt die Stelle nichts.

@key 10001702/p907/abs4/z2/satz2 -/
def darfOhgBeibehalten (offeneHandelsgesellschaft fuehrteOhgBeimInkrafttreten : Wertung) : Wertung :=
  if Wertung.und offeneHandelsgesellschaft fuehrteOhgBeimInkrafttreten = .ja then .ja else .offen

inductive Eintragungssperre where
  /-- Keine weiteren Eintragungen (§ 907 Abs 4 Z 4). -/
  | gesperrt
  | nichtGesperrt
  | offen
  deriving DecidableEq, Repr

/-- § 907 Abs 4 Z 4: Wer der Pflicht nicht entspricht, bekommt ab dem 1. Jänner 2010 keine weiteren Eintragungen.

@key 10001702/p907/abs4/z4 -/
def eintragungssperre (pflicht entsprochen : Wertung) (tag : Datum) : Eintragungssperre :=
  if Datum.lt tag anpassungsfrist then .nichtGesperrt
  else match pflicht, entsprochen with
    | .nein, _ => .nichtGesperrt
    | _, .ja => .nichtGesperrt
    | .ja, .nein => .gesperrt
    | _, _ => .offen

structure Gebuehren where
  /-- Die Anmeldung und die Eintragung sind ganz gebührenfrei. -/
  ganzFrei : Bool
  /-- Eingabengebühr (TP 10 Z I lit a GGG) und Eintragungsgebühren für weitere Eintragungen fallen an. -/
  eingabeUndWeitereGebuehrenpflichtig : Bool
  /-- Die Aufnahme des Rechtsformzusatzes ist von der Eintragungsgebühr frei. -/
  zusatzEintragungFrei : Bool
  deriving DecidableEq, Repr

/-- § 907 Abs 4 Z 3 Satz 2 und 3: Befreiung für Anmeldungen vor dem 1. Jänner 2010: ganz frei, wenn sie nur den Rechtsformzusatz betreffen; mit weiteren Begehren bleiben nur die Zusatzeintragung frei. `none`: eingelangt ab 2010 (keine Befreiung nach dieser Stelle).

@key 10001702/p907/abs4/z3/satz2
@key 10001702/p907/abs4/z3/satz3 -/
def gebuehren (nurRechtsformzusatz : Bool) (eingelangt : Datum) : Option Gebuehren :=
  if Datum.lt eingelangt anpassungsfrist then
    some (if nurRechtsformzusatz then ⟨true, false, true⟩ else ⟨false, true, true⟩)
  else none

/-- § 907 Abs 4 Z 5: Nicht eingetragene bestehende Personengesellschaften sind bis zum 1. Jänner 2010 zur Eintragung anzumelden. `ja`: bis zu diesem Tag angemeldet. Der Tag war ein Feiertag; ob die Frist auf den nächsten Werktag rückte (§ 903 ABGB, Art 5 EuFrÜb), sagt § 907 nicht, dort `offen`.

@key 10001702/p907/abs4/z5 -/
def anmeldungRechtzeitig (angemeldet : Datum) : Wertung :=
  if Datum.le angemeldet anpassungsfrist then .ja
  else match (AustrianLawLean.Grundlagen.Fristende.Fristfunktion.zivilrecht.ende (AustrianLawLean.Grundlagen.Fristende.argKalender .offen) anpassungsfrist.toTag).rechtzeitig angemeldet.toTag with
    | .nein => .nein
    | _ => .offen

inductive Firmeneintragung where
  | eintragbar
  | nichtEintragbar
  /-- Entscheidet sich nach den §§ 18 ff; Abs 5 sagt nichts. -/
  | nachParagraphen18ff
  | offen
  deriving DecidableEq, Repr

/-- § 907 Abs 5: Ein neu einzutragender Wortlaut, der den §§ 18 ff neu nicht entspricht, kann nach Inkrafttreten nicht mehr eingetragen werden; ein vor Inkrafttreten angemeldeter, der bereits entspricht, kann eingetragen werden. Ohne Eintragung nach dem Inkrafttreten (`tagEintragung` vor 2007) sagt Abs 5 nichts.

@key 10001702/p907/abs5/satz1
@key 10001702/p907/abs5/z1
@key 10001702/p907/abs5/z2 -/
def firmeneintragung (entsprichtNeu : Wertung) (angemeldet tagEintragung : Datum) : Firmeneintragung :=
  if vorStichtag tagEintragung then .nachParagraphen18ff
  else match entsprichtNeu with
    | .nein => .nichtEintragbar
    | .ja => if vorStichtag angemeldet then .eintragbar else .nachParagraphen18ff
    | .offen => .offen

/-! ## Vorgänge und Gesellschaften (Abs 6 bis 19) -/

inductive Recht where
  | neu
  | bisher
  | offen
  /-- Abweichende Vereinbarung geht vor. -/
  | vereinbarung
  /-- Eine eigene Übergangsregel entscheidet (Abs 10 bis 15), mit anderen Angaben (`rechtTod`, `rechtEinantwortung`, `rechtNachhaftung`, `rechtVorgang`). -/
  | eigeneRegel
  deriving DecidableEq, Repr

/-- § 907 Abs 6, 7, 12, 14, 15, 18, 19: Je Vorgang der maßgebende Tag: Vereinbarung (Abs 6), Erbanfall (Abs 7), Bestellung zum Liquidator (Abs 12), Errichtung der KG (Abs 14), Rechtshandlung namens der GesbR (Abs 15), Abschluss des Rechtsgeschäfts (Abs 18), Errichtung der Reederei oder Vereinbarung der Verbodmung (Abs 19). -/
inductive Vorgang where
  | unternehmensuebergang (vereinbart : Datum)
  | fortfuehrungDurchErben (erbanfall : Datum)
  | liquidatorBestellt (am : Datum)
  | kommanditgesellschaftErrichtet (am : Datum)
  | gesbrHandlung (am : Datum) (unternehmerischTaetig : Wertung)
  | rechtsgeschaeftViertesBuch (abgeschlossen : Datum)
  | reedereiOderVerbodmung (am : Datum)
  deriving DecidableEq, Repr

def Vorgang.tag : Vorgang → Datum
  | .unternehmensuebergang d | .fortfuehrungDurchErben d | .liquidatorBestellt d | .kommanditgesellschaftErrichtet d
  | .gesbrHandlung d _ | .rechtsgeschaeftViertesBuch d | .reedereiOderVerbodmung d => d

/-- Ab dem 1. Jänner 2007 gilt für den Vorgang das neue Recht, davor das bisherige (Abs 15 nach § 906 Abs 14 Satz 3). § 178 neu (Abs 15) erfasst nur Handlungen im Namen einer unternehmerisch tätigen Gesellschaft bürgerlichen Rechts; für andere sagt Abs 15 nichts (`offen`).

@key 10001702/p907/abs6
@key 10001702/p907/abs7
@key 10001702/p907/abs12/satz1
@key 10001702/p907/abs12/satz2
@key 10001702/p907/abs14/satz1
@key 10001702/p907/abs14/satz2
@key 10001702/p907/abs15
@key 10001702/p907/abs18
@key 10001702/p907/abs19 -/
def rechtVorgang (v : Vorgang) : Recht :=
  if vorStichtag v.tag then .bisher
  else match v with
    | .gesbrHandlung _ u => if u = .ja then .neu else .offen
    | _ => .neu

/-- § 907 Abs 10: § 136 Abs 1 neu (einstweilige Fortführung), wenn die Gesellschaft nach dem 31. Dezember 2006 durch den Tod eines Gesellschafters aufgelöst würde; Tod davor: bisher. § 136 ist seit dem Ablauf des 31. Dezember 2014 außer Kraft (§ 906 Abs 26).

@key 10001702/p907/abs10/satz1
@key 10001702/p907/abs10/satz2 -/
def rechtTod (todestag : Datum) : Recht := if vorStichtag todestag then .bisher else .neu

/-- § 907 Abs 11: § 139 Abs 3 neu auch für Erben, denen in den drei Monaten vor dem 1. Jänner 2007 eingeantwortet wurde; davor das bisherige. Lesart: Satz 2 meint die Zeit vor diesen drei Monaten. Ab 2007 gilt Abs 8.

@key 10001702/p907/abs11/satz1
@key 10001702/p907/abs11/satz2 -/
def rechtEinantwortung (eingeantwortet : Datum) : Recht :=
  if Datum.lt eingeantwortet ⟨2006, 10, 1⟩ then .bisher else .neu

/-- § 907 Abs 13: § 160 neu für vor 2007 entstandene Verbindlichkeiten, wenn Ausscheiden oder Rechtsstellungswechsel nach dem 31. Dezember 2006 vereinbart wurde; spätere Verbindlichkeiten fallen unter Abs 8.

@key 10001702/p907/abs13/satz1
@key 10001702/p907/abs13/satz2 -/
def rechtNachhaftung (verbindlichkeitEntstanden vereinbart : Datum) : Recht :=
  if !vorStichtag verbindlichkeitEntstanden then .neu
  else if vorStichtag vereinbart then .bisher else .neu

/-- Die Bestimmungen aus Abs 9 Satz 2 (§ und Absatz; Absatz 0: der ganze Paragraph). -/
def inAbs9Liste (par abs : Nat) : Bool :=
  [(109, 0), (119, 0), (120, 0), (121, 1), (121, 2), (122, 1), (124, 1), (137, 4), (141, 1), (154, 2), (155, 1), (155, 4), (167, 0), (168, 0), (169, 0)].any
    fun (p, a) => p == par && (a == 0 || a == abs)

/-- Die Paragraphen, für die Abs 10 bis 13 und 15 eigene Regeln mit anderen Angaben treffen (§ 136 Abs 1, § 139 Abs 3, §§ 149, 160, 178; Absatz 0: der ganze Paragraph). § 176 (Abs 14) rechnet `zweitesBuch` selbst. -/
def eigeneRegel (par abs : Nat) : Bool :=
  (par == 136 && (abs == 0 || abs == 1)) || (par == 139 && (abs == 0 || abs == 3)) || par == 149 || par == 160 || par == 178

/-- § 907 Abs 8, 9: Bestimmungen des Zweiten Buches gelten auch für Altgesellschaften, soweit nichts anderes bestimmt ist (Abs 8). Für § 123 und die Liste des Abs 9 gilt: neues Recht für ab 2007 errichtete (bei der Liste vorbehaltlich einer Vereinbarung), bisheriges für ältere. Für §§ 109, 119, 121 gilt bei Altgesellschaften daneben § 906 Abs 27 (GesbR-Fassung ab 2016 bzw. 2022), Tag und Erklärung bestimmen sie. § 176 folgt Abs 14 (`rechtVorgang`), bei den Paragraphen der Abs 10 bis 13 und 15 antwortet die Funktion ‚eigene Regel‘. § 142 steht nicht in der Liste: ohne Ausschlussgrund ist er nach OGH 6Ob152/08h (RS0123943) auf Altgesellschaften nicht anzuwenden, mit Ausschlussgrund ist es offen (RS0123945 nennt die Anwendung nur ‚folgerichtig‘).

@key 10001702/p907/abs8
@key 10001702/p907/abs9/satz1
@key 10001702/p907/abs9/satz2
@key 10001702/p907/abs9/satz3 -/
def zweitesBuch (par abs : Nat) (errichtet tag : Datum) (vereinbartAnderes : Wertung)
    (beibehaltungErklaertAm : Option Datum) (ausschlussgrund : Wertung) : Recht :=
  if eigeneRegel par abs then .eigeneRegel
  else if par = 176 then rechtVorgang (.kommanditgesellschaftErrichtet errichtet)
  else if par = 123 then (if vorStichtag errichtet then .bisher else .neu)
  else if par = 142 then
    (if vorStichtag errichtet then (if ausschlussgrund = .nein then .bisher else .offen) else .neu)
  else if inAbs9Liste par abs then
    if vorStichtag errichtet then
      if par = 109 ∨ par = 119 ∨ par = 121 then
        match gesbrFassung errichtet tag vereinbartAnderes beibehaltungErklaertAm with
        | .neu => .neu
        | .bisher => .bisher
        | .gesellschaftsvertrag => .vereinbarung
        | .nichtNachAbs27 => .bisher
        | .offen => .offen
      else .bisher
    else match vereinbartAnderes with
      | .ja => .vereinbarung
      | .nein => .neu
      | .offen => .offen
  else .neu

/-! ## Rechnungslegung (Abs 16, 17) -/

/-- § 907 Abs 16 Satz 1 und 2: Zählt ein Beobachtungszeitraum von `periodeBeginn` bis `periodeEnde` für § 189 Abs 1 Z 2? Bisher Pflichtige: auch frühere; sonst zählen die ab 1. Jänner 2007 begonnenen, ganz davor liegende nicht. Überlappt der Zeitraum den Stichtag, sagt der Text nicht, ob er ‚ab diesem Stichtag‘ liegt (`offen`).

@key 10001702/p907/abs16/satz1
@key 10001702/p907/abs16/satz2 -/
def beobachtungszeitraumZaehlt (warBisherRechnungslegungspflichtig : Bool) (periodeBeginn periodeEnde : Datum) : Wertung :=
  if warBisherRechnungslegungspflichtig || !vorStichtag periodeBeginn then .ja
  else if vorStichtag periodeEnde then .nein
  else .offen

/-- § 907 Abs 17 Satz 1: Eingetragene Erwerbsgesellschaften ohne natürliche Person als unbeschränkt Haftenden sind erstmals in Geschäftsjahren rechnungslegungspflichtig, die nach dem 31. Dezember 2007 beginnen.

@key 10001702/p907/abs17/satz1 -/
def erstePflichtErwerbsgesellschaft (eingetragen : Datum) (keineNatuerlichePersonUnbeschraenkt : Wertung) (gjBeginn : Datum) : Wertung :=
  if vorStichtag eingetragen then
    if keineNatuerlichePersonUnbeschraenkt = .ja then Wertung.ofBool (Datum.lt ⟨2007, 12, 31⟩ gjBeginn) else .offen
  else .offen

/-- § 907 Abs 17 Satz 2: ‚Zugleich‘ beginnen die Beobachtungszeiträume nach §§ 221 Abs 4 Z 1 und 246 Abs 2: beim ersten Geschäftsjahr aus der Reihe der Beginntage, das rechnungslegungspflichtig ist. `none`: keines oder die Voraussetzungen des Satzes 1 stehen nicht fest.

@key 10001702/p907/abs17/satz2 -/
def ersterBeobachtungszeitraum (eingetragen : Datum) (keineNatuerlichePersonUnbeschraenkt : Wertung) (gjBeginne : List Datum) : Option Datum :=
  gjBeginne.find? fun d => erstePflichtErwerbsgesellschaft eingetragen keineNatuerlichePersonUnbeschraenkt d = .ja

/-! ## Sätze -/

/-- **Befund (§ 907 Abs 1, 2):** Kaufleute gelten als Unternehmer, OHG und OEG als OG, KEG als KG, Unternehmer bei unternehmerischem Gegenstand. -/
theorem altgesellschaften_907 :
    giltAlsUnternehmer .ja = .ja ∧ giltAlsUnternehmer .nein = .offen ∧
      alsNeueRechtsform .ohg ⟨2006, 12, 31⟩ = some .og ∧ alsNeueRechtsform .oeg ⟨2006, 12, 31⟩ = some .og ∧
      alsNeueRechtsform .keg ⟨2006, 12, 31⟩ = some .kg ∧ alsNeueRechtsform .keg ⟨2007, 1, 1⟩ = none ∧
      altgesellschaftUnternehmer .ohg ⟨2000, 1, 1⟩ .ja = .ja ∧ altgesellschaftUnternehmer .ohg ⟨2000, 1, 1⟩ .nein = .offen ∧
      altgesellschaftUnternehmer .ohg ⟨2007, 1, 1⟩ .ja = .offen := by decide +kernel

/-- **Befund (§ 907 Abs 3):** Kapitalgesellschaften ab 2007, andere ab 2010. -/
theorem papiere_907 :
    papierrecht true ⟨2006, 12, 31⟩ = .bisherigesRecht ∧ papierrecht true ⟨2007, 1, 1⟩ = .neuesRecht ∧
      papierrecht false ⟨2009, 12, 31⟩ = .bisherigesRecht ∧ papierrecht false ⟨2010, 1, 1⟩ = .neuesRecht := by decide +kernel

/-- **Befund (§ 907 Abs 4):** Zusatzpflicht ab 2010, Sperre nur bei Verstoß; die OHG, die ‚OHG‘ führte, darf ihn behalten. -/
theorem firmenfortfuehrung_907 :
    rechtsformzusatzPflicht ⟨2000, 1, 1⟩ .ja .nein .ja ⟨2009, 12, 31⟩ = .nein ∧
      rechtsformzusatzPflicht ⟨2000, 1, 1⟩ .ja .nein .ja ⟨2010, 1, 1⟩ = .ja ∧
      rechtsformzusatzPflicht ⟨2000, 1, 1⟩ .ja .ja .nein ⟨2010, 1, 1⟩ = .ja ∧
      rechtsformzusatzPflicht ⟨2000, 1, 1⟩ .ja .ja .ja ⟨2010, 1, 1⟩ = .nein ∧
      rechtsformzusatzPflicht ⟨2000, 1, 1⟩ .ja .ja .offen ⟨2010, 1, 1⟩ = .offen ∧
      rechtsformzusatzPflicht ⟨2000, 1, 1⟩ .nein .nein .nein ⟨2010, 1, 1⟩ = .nein ∧
      rechtsformzusatzPflicht ⟨2007, 1, 1⟩ .ja .nein .nein ⟨2010, 1, 1⟩ = .offen ∧
      darfOhgBeibehalten .ja .ja = .ja ∧ darfOhgBeibehalten .ja .nein = .offen ∧ darfOhgBeibehalten .nein .ja = .offen ∧
      eintragungssperre .ja .nein ⟨2010, 1, 1⟩ = .gesperrt ∧ eintragungssperre .ja .nein ⟨2009, 12, 31⟩ = .nichtGesperrt ∧
      eintragungssperre .ja .ja ⟨2010, 1, 1⟩ = .nichtGesperrt ∧ eintragungssperre .nein .nein ⟨2010, 1, 1⟩ = .nichtGesperrt ∧
      eintragungssperre .offen .nein ⟨2010, 1, 1⟩ = .offen ∧ eintragungssperre .ja .offen ⟨2010, 1, 1⟩ = .offen := by decide +kernel

/-- **Befund (§ 907 Abs 4 Z 2):** Wer den Zusatz ‚OHG‘ beibehalten darf, den trifft die Zusatzpflicht nie. -/
theorem ohg_behalten_einstimmig (d t : Datum) (e o f : Wertung) (h : darfOhgBeibehalten o f = .ja) :
    rechtsformzusatzPflicht d e o f t ≠ .ja := by
  have h' : Wertung.und o f = .ja := by
    unfold darfOhgBeibehalten at h; split at h
    · assumption
    · cases h
  unfold rechtsformzusatzPflicht
  split
  · rw [h']; cases e <;> cases (Wertung.ofBool (Datum.le anpassungsfrist t)) <;> decide
  · decide

/-- **Befund (§ 907 Abs 4 Z 3, 5):** Gebührenfrei nur vor dem 1. Jänner 2010; die Anmeldung bis zu diesem Tag war rechtzeitig, die bis 4. Jänner ist offen. -/
theorem gebuehren_907 :
    gebuehren true ⟨2009, 12, 31⟩ = some ⟨true, false, true⟩ ∧ gebuehren false ⟨2009, 12, 31⟩ = some ⟨false, true, true⟩ ∧
      gebuehren true ⟨2010, 1, 1⟩ = none ∧ anmeldungRechtzeitig ⟨2010, 1, 1⟩ = .ja ∧
      anmeldungRechtzeitig ⟨2010, 1, 2⟩ = .offen ∧ anmeldungRechtzeitig ⟨2010, 1, 4⟩ = .offen ∧
      anmeldungRechtzeitig ⟨2010, 1, 5⟩ = .nein := by decide +kernel

/-- **Befund (§ 907 Abs 5):** Unvereinbare Wortlaute werden nach 2007 nicht mehr eingetragen; früher angemeldete passende schon. -/
theorem firmeneintragung_907 :
    firmeneintragung .nein ⟨2006, 6, 1⟩ ⟨2007, 1, 1⟩ = .nichtEintragbar ∧
      firmeneintragung .nein ⟨2007, 6, 1⟩ ⟨2007, 7, 1⟩ = .nichtEintragbar ∧
      firmeneintragung .ja ⟨2006, 6, 1⟩ ⟨2007, 1, 1⟩ = .eintragbar ∧
      firmeneintragung .ja ⟨2007, 6, 1⟩ ⟨2007, 7, 1⟩ = .nachParagraphen18ff ∧
      firmeneintragung .ja ⟨2006, 6, 1⟩ ⟨2006, 12, 31⟩ = .nachParagraphen18ff ∧
      firmeneintragung .offen ⟨2006, 6, 1⟩ ⟨2007, 1, 1⟩ = .offen := by decide +kernel

/-- **Befund (§ 907 Abs 6, 7, 10 bis 15, 18, 19):** Jeder Vorgang hat seinen eigenen Stichtag; die Einantwortung in den drei Monaten davor fällt schon unter das neue Recht. -/
theorem stichtage_907 :
    rechtVorgang (.unternehmensuebergang ⟨2006, 12, 31⟩) = .bisher ∧ rechtVorgang (.unternehmensuebergang ⟨2007, 1, 1⟩) = .neu ∧
      rechtVorgang (.fortfuehrungDurchErben ⟨2006, 12, 31⟩) = .bisher ∧ rechtVorgang (.liquidatorBestellt ⟨2007, 1, 1⟩) = .neu ∧
      rechtVorgang (.kommanditgesellschaftErrichtet ⟨2006, 12, 31⟩) = .bisher ∧ rechtVorgang (.gesbrHandlung ⟨2007, 1, 1⟩ .ja) = .neu ∧
      rechtVorgang (.gesbrHandlung ⟨2007, 1, 1⟩ .nein) = .offen ∧ rechtVorgang (.gesbrHandlung ⟨2007, 1, 1⟩ .offen) = .offen ∧
      rechtVorgang (.gesbrHandlung ⟨2006, 12, 31⟩ .nein) = .bisher ∧
      rechtVorgang (.rechtsgeschaeftViertesBuch ⟨2006, 12, 31⟩) = .bisher ∧ rechtVorgang (.reedereiOderVerbodmung ⟨2007, 1, 1⟩) = .neu ∧
      rechtTod ⟨2006, 12, 31⟩ = .bisher ∧ rechtTod ⟨2007, 1, 1⟩ = .neu ∧
      rechtEinantwortung ⟨2006, 9, 30⟩ = .bisher ∧ rechtEinantwortung ⟨2006, 10, 1⟩ = .neu ∧
      rechtEinantwortung ⟨2007, 1, 1⟩ = .neu ∧
      rechtNachhaftung ⟨2006, 1, 1⟩ ⟨2006, 12, 31⟩ = .bisher ∧ rechtNachhaftung ⟨2006, 1, 1⟩ ⟨2007, 1, 1⟩ = .neu ∧
      rechtNachhaftung ⟨2007, 1, 1⟩ ⟨2006, 1, 1⟩ = .neu := by decide +kernel

/-- **Befund (§ 907 Abs 18):** Die Funktion zum Verfrachterpfandrecht (§ 623 Abs 3) entscheidet nach demselben Stichtag. -/
theorem abs18_einstimmig (d : Datum) :
    ((AustrianLawLean.UGB.ZeitfrachtPfandrechtVerfrachter.gutglaubensGleichstellung d).2 =
        .paragraph366Abs3AlteFassung) = (rechtVorgang (.rechtsgeschaeftViertesBuch d) = .bisher) := by
  unfold AustrianLawLean.UGB.ZeitfrachtPfandrechtVerfrachter.gutglaubensGleichstellung rechtVorgang vorStichtag stichtag Vorgang.tag
  by_cases h : Datum.lt d ⟨2007, 1, 1⟩ = true <;> simp [h]

/-- **Befund (§ 907 Abs 8 bis 15):** `zweitesBuch` und die eigenen Regeln widersprechen einander nie: Bei §§ 136, 139, 149, 160, 178 verweist sie auf die eigene Regel, bei § 176 sagt sie dasselbe wie `rechtVorgang`. -/
theorem zweitesBuch_nie_widerspruch (abs : Nat) (errichtet tag : Datum) (v : Wertung) (e : Option Datum) (g : Wertung) :
    (∀ par, eigeneRegel par abs = true → zweitesBuch par abs errichtet tag v e g = .eigeneRegel) ∧
      zweitesBuch 176 abs errichtet tag v e g = rechtVorgang (.kommanditgesellschaftErrichtet errichtet) := by
  constructor
  · intro par h
    unfold zweitesBuch
    rw [ite_eq_left h]
  · unfold zweitesBuch
    have h : eigeneRegel 176 abs = false := by simp [eigeneRegel]
    simp [h]

/-- **Befund (§ 907 Abs 8, 9):** Altgesellschaften behalten für die Liste des Abs 9 das alte Recht, für die übrigen Bestimmungen gilt das neue. -/
theorem zweites_buch_907 :
    zweitesBuch 123 0 ⟨2006, 1, 1⟩ ⟨2026, 1, 1⟩ .nein none .nein = .bisher ∧
      zweitesBuch 123 0 ⟨2007, 1, 1⟩ ⟨2026, 1, 1⟩ .ja none .nein = .neu ∧
      zweitesBuch 120 0 ⟨2006, 1, 1⟩ ⟨2026, 1, 1⟩ .nein none .nein = .bisher ∧
      zweitesBuch 120 0 ⟨2007, 1, 1⟩ ⟨2026, 1, 1⟩ .nein none .nein = .neu ∧
      zweitesBuch 120 0 ⟨2007, 1, 1⟩ ⟨2026, 1, 1⟩ .ja none .nein = .vereinbarung ∧
      zweitesBuch 120 0 ⟨2007, 1, 1⟩ ⟨2026, 1, 1⟩ .offen none .nein = .offen ∧
      zweitesBuch 109 0 ⟨2006, 1, 1⟩ ⟨2016, 6, 30⟩ .nein none .nein = .bisher ∧
      zweitesBuch 109 0 ⟨2006, 1, 1⟩ ⟨2022, 1, 1⟩ .nein none .nein = .neu ∧
      zweitesBuch 119 0 ⟨2006, 1, 1⟩ ⟨2022, 1, 1⟩ .ja none .nein = .vereinbarung ∧
      zweitesBuch 121 1 ⟨2006, 1, 1⟩ ⟨2016, 7, 1⟩ .nein (some ⟨2016, 6, 30⟩) .nein = .bisher ∧
      zweitesBuch 121 3 ⟨2006, 1, 1⟩ ⟨2016, 7, 1⟩ .nein none .nein = .neu ∧
      zweitesBuch 105 0 ⟨2006, 1, 1⟩ ⟨2026, 1, 1⟩ .nein none .nein = .neu ∧
      inAbs9Liste 108 1 = false ∧
      inAbs9Liste 109 1 = true ∧
      inAbs9Liste 109 2 = true ∧
      inAbs9Liste 110 1 = false ∧
      inAbs9Liste 118 1 = false ∧
      inAbs9Liste 119 1 = true ∧
      inAbs9Liste 119 2 = true ∧
      inAbs9Liste 120 1 = true ∧
      inAbs9Liste 120 2 = true ∧
      inAbs9Liste 121 1 = true ∧
      inAbs9Liste 121 2 = true ∧
      inAbs9Liste 121 3 = false ∧
      inAbs9Liste 121 4 = false ∧
      inAbs9Liste 122 1 = true ∧
      inAbs9Liste 122 2 = false ∧
      inAbs9Liste 123 1 = false ∧
      inAbs9Liste 124 1 = true ∧
      inAbs9Liste 124 2 = false ∧
      inAbs9Liste 125 1 = false ∧
      inAbs9Liste 137 1 = false ∧
      inAbs9Liste 137 3 = false ∧
      inAbs9Liste 137 4 = true ∧
      inAbs9Liste 137 5 = false ∧
      inAbs9Liste 141 1 = true ∧
      inAbs9Liste 141 2 = false ∧
      inAbs9Liste 154 1 = false ∧
      inAbs9Liste 154 2 = true ∧
      inAbs9Liste 154 3 = false ∧
      inAbs9Liste 155 1 = true ∧
      inAbs9Liste 155 2 = false ∧
      inAbs9Liste 155 3 = false ∧
      inAbs9Liste 155 4 = true ∧
      inAbs9Liste 155 5 = false ∧
      inAbs9Liste 166 1 = false ∧
      inAbs9Liste 167 2 = true ∧
      inAbs9Liste 168 1 = true ∧ inAbs9Liste 168 2 = true ∧
      inAbs9Liste 169 2 = true ∧
      inAbs9Liste 170 1 = false ∧
      zweitesBuch 121 1 ⟨2006, 1, 1⟩ ⟨2026, 1, 1⟩ .nein none .nein = .neu ∧
      zweitesBuch 141 1 ⟨2006, 1, 1⟩ ⟨2026, 1, 1⟩ .nein none .nein = .bisher ∧
      zweitesBuch 142 1 ⟨2006, 1, 1⟩ ⟨2026, 1, 1⟩ .nein none .nein = .bisher ∧
      zweitesBuch 142 1 ⟨2006, 1, 1⟩ ⟨2026, 1, 1⟩ .nein none .ja = .offen ∧
      zweitesBuch 142 1 ⟨2006, 1, 1⟩ ⟨2026, 1, 1⟩ .nein none .offen = .offen ∧
      zweitesBuch 142 1 ⟨2007, 1, 1⟩ ⟨2026, 1, 1⟩ .nein none .ja = .neu := by decide +kernel

/-- **Befund (§ 907 Abs 10 bis 15):** Welche Paragraphen eigene Regeln haben, und § 176 und § 142 neben ihnen. -/
theorem eigene_regeln_907 :
      eigeneRegel 136 0 = true ∧ eigeneRegel 136 1 = true ∧ eigeneRegel 136 2 = false ∧
      eigeneRegel 139 0 = true ∧ eigeneRegel 139 3 = true ∧ eigeneRegel 139 1 = false ∧
      eigeneRegel 149 2 = true ∧ eigeneRegel 160 1 = true ∧ eigeneRegel 178 1 = true ∧ eigeneRegel 176 0 = false ∧
      zweitesBuch 176 0 ⟨2006, 1, 1⟩ ⟨2026, 1, 1⟩ .nein none .nein = .bisher ∧
      zweitesBuch 176 0 ⟨2007, 1, 1⟩ ⟨2026, 1, 1⟩ .nein none .nein = .neu ∧
      zweitesBuch 142 1 ⟨2007, 1, 1⟩ ⟨2026, 1, 1⟩ .nein none .nein = .neu := by decide +kernel

/-- **Befund (§ 907 Abs 16, 17):** Frühere Beobachtungszeiträume zählen nur für bisher Pflichtige; die Erwerbsgesellschaft ohne natürliche Person erst ab 2008. -/
theorem rechnungslegung_907 :
    beobachtungszeitraumZaehlt false ⟨2006, 1, 1⟩ ⟨2006, 12, 31⟩ = .nein ∧ beobachtungszeitraumZaehlt false ⟨2006, 7, 1⟩ ⟨2007, 6, 30⟩ = .offen ∧
      beobachtungszeitraumZaehlt false ⟨2007, 1, 1⟩ ⟨2007, 12, 31⟩ = .ja ∧ beobachtungszeitraumZaehlt true ⟨2006, 1, 1⟩ ⟨2006, 12, 31⟩ = .ja ∧
      erstePflichtErwerbsgesellschaft ⟨2006, 1, 1⟩ .ja ⟨2008, 1, 1⟩ = .ja ∧
      erstePflichtErwerbsgesellschaft ⟨2006, 1, 1⟩ .ja ⟨2007, 12, 31⟩ = .nein ∧
      erstePflichtErwerbsgesellschaft ⟨2006, 1, 1⟩ .nein ⟨2008, 1, 1⟩ = .offen ∧
      erstePflichtErwerbsgesellschaft ⟨2007, 1, 1⟩ .ja ⟨2008, 1, 1⟩ = .offen ∧
      ersterBeobachtungszeitraum ⟨2006, 1, 1⟩ .ja [⟨2007, 4, 1⟩, ⟨2008, 4, 1⟩, ⟨2009, 4, 1⟩] = some ⟨2008, 4, 1⟩ ∧
      ersterBeobachtungszeitraum ⟨2006, 1, 1⟩ .offen [⟨2008, 4, 1⟩] = none := by decide +kernel

end AustrianLawLean.UGB.UebergangHandelsrechtsaenderung
