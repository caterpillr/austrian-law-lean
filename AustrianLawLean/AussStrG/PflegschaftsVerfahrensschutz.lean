import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Lebensalter
import AustrianLawLean.ZPO.Prozessfaehigkeit
import AustrianLawLean.AussStrG.Abaenderungsantrag
import AustrianLawLean.AussStrG.Geltung

/-!
# Zustellung, Kosten, Öffentlichkeit, Auskünfte in Pflegschaftssachen (§§ 139 bis 142 AußStrG)

Was in Verfahren über das Vermögen einer vertretenen Person für Zustellung, Kostenersatz und Abänderung gilt, wer an Verhandlungen teilnehmen und davon berichten darf, wem das Gericht Auskunft gibt und wie im gemeinschaftlichen
Akt zugestellt wird. **Ab wann:** in der heutigen Fassung seit 1. Juli 2018 (§ 207m Abs 1); § 139 Abs 2, § 140 Abs 2 und 3 und § 142 sind seit 1. Jänner 2005 unverändert. Für frühere Tage ‚none‘. § 116a selbst steht in `AussStrG.ErwachsenenschutzVerfahrensrechte`,
die Öffentlichkeit des allgemeinen Verfahrens in `AussStrG.Verhandlung`, die Akteneinsicht (§ 22 mit § 219 ZPO) in den Modulen zur Verfahrensführung.

Fassung: RIS, geltende Fassung vom 23. Dezember 2026, CC BY 4.0, AußStrG (Gesetzesnummer `20003047`): § 139 (`NOR40192639`), § 140 (`NOR40192640`), § 141 (`NOR40192641`), § 142 (`NOR40046770`).

Zitate:
* **§ 139 AußStrG:**
  * § 139 Abs 1 Satz 1: „Der vertretenen Person sind sämtliche Beschlüsse zuzustellen.“
  * § 139 Abs 1 Satz 2: „§ 116a Abs. 1, 3 und 4 AußStrG gilt sinngemäß, für minderjährige Personen ab Vollendung des 14. Lebensjahres.“
  * § 139 Abs 2: „Ein Kostenersatz und ein Abänderungsverfahren finden nicht statt.“
* **§ 140 AußStrG:**
  * § 140 Abs 1 Satz 1: „Mündliche Verhandlungen sind nicht öffentlich.“
  * § 140 Abs 1 Satz 2: „Das Gericht kann, wenn sich keine Partei dagegen ausspricht, die Öffentlichkeit herstellen, soweit keine Umstände des Privat- und Familienlebens erörtert werden und dies mit dem Wohl der vertretenen Person vereinbar ist.“
  * § 140 Abs 1 Satz 3: „An den nichtöffentlichen Teilen des Beweisverfahrens können neben den im § 19 Abs. 5 genannten Personen auch die gesetzlichen Vertreter des Minderjährigen sowie die Vertreter des Kinder- und Jugendhilfeträgers, der Familiengerichtshilfe und der Jugendgerichtshilfe teilnehmen.“
  * § 140 Abs 2: „Mitteilungen über Umstände des Privat- und Familienlebens, an deren Geheimhaltung ein begründetes Interesse einer Partei oder eines Dritten besteht, dürfen, soweit deren Kenntnis ausschließlich durch das Verfahren vermittelt wurde, nicht veröffentlicht werden (§ 301 Abs. 1 StGB).“
  * § 140 Abs 3 Satz 1: „Soweit es das Wohl eines Minderjährigen verlangt, hat das Gericht überdies Personen zur Geheimhaltung (§ 301 Abs. 2 zweiter Fall StGB) bestimmter Tatsachen, von denen sie ausschließlich durch das Verfahren Kenntnis erlangt haben, zu verpflichten.“
  * § 140 Abs 3 Satz 2: „Dieser Beschluss ist selbständig anfechtbar.“
* **§ 141 AußStrG:**
  * § 141 Abs 1 Satz 1: „Auskünfte über Einkommens- und Vermögensverhältnisse der vertretenen Person sowie Informationen zu deren Gesundheitszustand darf das Gericht nur dieser und ihrem gesetzlichen Vertreter erteilen.“
  * § 141 Abs 1 Satz 2: „Nach dem Tod der vertretenen Person dürfen Erben und erbantrittserklärten Personen (§ 157) Auskünfte über die Einkommens- und Vermögensverhältnisse der verstorbenen Person und – soweit dies der Durchsetzung ihres letzten Willens dient – über Informationen zu ihrem Gesundheitszustand erteilt werden.“
  * § 141 Abs 2 Satz 1: „Im Rahmen der Amtshilfe darf das Gericht Auskünfte über Einkommens- und Vermögensverhältnisse der vertretenen Person und Informationen zu deren Gesundheitszustand nur erteilen, wenn“
  * § 141 Abs 2 Z 1: „die Auskünfte zur Aufklärung einer vorsätzlich begangenen Straftat oder eines Vergehens, das in die Zuständigkeit des Landesgerichts fällt, erforderlich sind oder“
  * § 141 Abs 2 Z 2: „die vertretene Person gesetzlich zur Mitwirkung an einem behördlichen Verfahren verpflichtet ist, die gewünschten Auskünfte für die angegebenen Zwecke erforderlich sind und die Behörde die Informationen nicht mit zumutbarem Aufwand auf andere Weise erhalten kann.“
  * § 141 Abs 2 Schlussteil Satz 1: „Das ersuchte Gericht und die ersuchende Stelle haben das Geheimhaltungsinteresse der vertretenen Person zu wahren.“
  * § 141 Abs 2 Schlussteil Satz 2: „Das ersuchte Gericht hat die vertretene Person und ihren gesetzlichen Vertreter über die erteilten Auskünfte zu informieren.“
  * § 141 Abs 2 Schlussteil Satz 3: „Im Fall der Z 1 darf diese Verständigung solange unterbleiben, als sonst der Zweck der Ermittlungen gefährdet wäre.“
* **§ 142 AußStrG:**
  * § 142: „In Verfahren nach diesem Hauptstück, die in einem gemeinschaftlichen Gerichtsakt zusammengefasst sind, haben alle weiteren Zustellungen an einen als Bevollmächtigten namhaft gemachten Rechtsanwalt oder Notar zu geschehen, soweit die Bevollmächtigung nicht eindeutig beschränkt ist.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 23. Dezember 2026, Justiz, mit Text, alle Treffer geholt: § 139: 8, § 140: 2, § 141: 10, § 142: 2. VwGH nicht abgefragt; VfGH abgefragt (Rechtssätze je Norm, 23. Dezember 2026): keine Treffer, keine Aufhebung.
* § 139, OGH **RS0153208** (`ECLI:AT:OGH0002:2026:RS0153208`, 8Ob36/26s; 2026-05-20): »Es sind damit nach § 139 Abs 1 Satz 1 AußStrG jeder vertretenen Person ohne Berücksichtigung ihres Alters (und nicht nur dem Vertreter) alle Beschlüsse über die nach den §§ 132 bis 138 AußStrG getroffenen Maßnahmen zuzustellen« Einordnung: im Modell berücksichtigt in `zustellungAnVertretene`: ohne Altersgrenze an die vertretene Person.
* § 140, OGH **RS0118102** (`ECLI:AT:OGH0002:2003:RS0118102`, 7Ob217/03t; 1Ob63/10m (1Ob78/10t); 2017-06-28): »Die Bestimmung des § 182d AußStrG soll verhindern, dass Informationen, die erst durch ein Gerichtsverfahren vermittelt werden, gegen den Willen der betroffenen Personen weitergegeben werden. Es ist mit Art 6 MRK nicht in Einklang zu bringen, einem unmittelbar Verfahrensbeteiligten selbst durch die von der Rechtsmittelwerberin angestrebte Geheimhaltung gerade jene Argumente und Ausführungen verborgen zu halten, die er jedoch im Rahmen eines "fair trial" kennen und wissen muss, um seinerseits nicht bloß dagegen sachgerecht erwidern zu können, sondern auch seinen eigenen gestellten Antrag effektiv durchsetzen und ihm rechtsstaatlich einwandfrei zum Durchbruch verhelfen zu können.« Einordnung: gelesen (zu § 182d AußStrG 1854, früheres Recht).
* § 141, OGH **RS0133409** (`ECLI:AT:OGH0002:2020:RS0133409`, 6Ob243/20h; 2Ob70/24v; 2024-05-28): »§ 141 AußStrG ist betreffend die Akteneinsicht in Ehe-, Kindschafts- und Erwachsenenschutzverfahren gegenüber § 22 AußStrG iVm § 219 ZPO die speziellere Norm. Daraus folgt, dass in dem Verfahrensstadium, in dem die Notwendigkeit der Bestellung eines Erwachsenenvertreters erst geprüft wird, § 141 AußStrG (und nicht § 22 AußStrG iVm § 219 ZPO) anzuwenden ist.« Einordnung: gelesen, nicht gerechnet: für die Akteneinsicht in Ehe-, Kindschafts- und Erwachsenenschutzverfahren ist § 141 die speziellere Norm gegenüber § 22 mit § 219 ZPO.
* § 141, OGH **RS0133749** (`ECLI:AT:OGH0002:2021:RS0133749`, 3Ob87/21x; 3Ob130/24z; 2026-05-27): »Es ist Erben oder erbantrittserklärten Personen auch dann Einsicht in jene Aktenbestandteile zu gewähren, die sich auf den geistigen Gesundheitszustand des verstorbenen Betroffenen beziehen, wenn sie in einem gerichtlichen Verfahren aufzeigen wollen, dass vermögensmindernde Handlungen der betroffenen Person nicht deren wahren und unbeeinflussten Willen entsprochen haben.« Einordnung: gelesen: Erben und erbantrittserklärte Personen erhalten Einsicht auch in Aktenteile zum geistigen Gesundheitszustand, wenn sie in einem Gerichtsverfahren aufzeigen wollen, dass vermögensmindernde Handlungen nicht dem wahren Willen entsprachen.
* § 141, OGH **RS0125886** (`ECLI:AT:OGH0002:2010:RS0125886`, 3Ob17/10m; 1Ob98/12m; 2021-12-22): »Der Erbe des Betroffenen hat nach der maßgeblichen Rechtsnorm des § 219 Abs 1 ZPO iVm § 22 AußStrG, dem § 141 AußStrG nicht entgegen steht, ein Recht auf Akteneinsicht in den Sachwalterschaftsakt, soweit dieser Einkommens- und Vermögensangelegenheiten betrifft.« Einordnung: gelesen: der Erbe hat nach § 219 Abs 1 ZPO mit § 22 ein Recht auf Akteneinsicht, soweit der Akt Einkommen und Vermögen betrifft; § 141 steht dem nicht entgegen.
* § 141, OGH **RS0121744** (`ECLI:AT:OGH0002:2007:RS0121744`, 2Ob175/06h; 7Ob119/08p; 2014-12-15): »§ 141 AußStrG ist im Verlassenschaftsverfahren nicht anzuwenden und steht einer Akteneinsicht der Pensionsversicherungsanstalt im Rahmen der Amtshilfe nicht entgegen.« Einordnung: im Modell berücksichtigt in `auskunftErteilen`: die Beschränkung des § 141 gilt nicht im Verlassenschaftsverfahren.
* § 142, OGH **RS0127997** (`ECLI:AT:OGH0002:2012:RS0127997`, 4Ob74/12d; 2012-06-12): »Eine von einem Elternteil erteilte (uneingeschränkte) Bevollmächtigung eines namhaft gemachten Rechtsvertreters gilt jedenfalls in dem ‑ in einem Akt geführten ‑ Unterhaltsverfahren, so lange der Elternteil dem Gericht keine Auflösung des Vollmachtsverhältnisses mitgeteilt hat.« Einordnung: gelesen: eine uneingeschränkte Vollmacht eines Elternteils gilt jedenfalls im Unterhaltsverfahren desselben Aktes, solange dem Gericht keine Auflösung mitgeteilt ist; die Auflösung rechnet `zustellungAnBevollmaechtigten` nicht.
* § 139: gelesen und nicht übernommen (Wortlaut der älteren Fassung, anderer Gegenstand oder bloße Wiederholung): RS0134631, RS0124785, RS0129466, RS0007550, RS0007573, RS0008128, RS0004961.
* § 140: gelesen und nicht übernommen (Wortlaut der älteren Fassung, anderer Gegenstand oder bloße Wiederholung): RS0102064.
* § 141: gelesen und nicht übernommen (Wortlaut der älteren Fassung, anderer Gegenstand oder bloße Wiederholung): RS0037263, RS0133410, RS0130172, RS0132818, RS0123679, RFE0100027.
* § 142: gelesen und nicht übernommen (Wortlaut der älteren Fassung, anderer Gegenstand oder bloße Wiederholung): RFE0000170.

## Befunde

* **Der vertretenen Person sind alle Beschlüsse zuzustellen; § 116a Abs 1, 3 und 4 gilt sinngemäß, für Minderjährige erst ab dem 14. Lebensjahr (`ausstr_sinngemaess139`).**
* **Kostenersatz und Abänderung sind ausgeschlossen, übereinstimmend mit dem Abänderungsantrag (`ausstr_kosten_abaenderung139`).**
* **Auskünfte über Vermögen, Einkommen und Gesundheit bekommen nur die vertretene Person und ihr gesetzlicher Vertreter; nach dem Tod nur Erben und erbantrittserklärte Personen (`ausstr_auskunft141`).**
* **Die Amtshilfe verlangt entweder die Aufklärung einer Straftat oder alle drei Voraussetzungen der Z 2 (`ausstr_amtshilfe141`).**

## Annahmen

* Die Altersgrenze 14 ist der Anfang des 14. Geburtstags (§ 902 Abs 2 mit § 903 ABGB); ‚Minderjährig‘ endet mit dem 18. Geburtstag.
* ‚Vereinbar mit dem Wohl‘, ‚begründetes Interesse‘ an Geheimhaltung, die Durchsetzung des letzten Willens und die Gefährdung der Ermittlungen sind Wertungen.

## Nicht modelliert

* § 140 Abs 1 Satz 3 für die nach § 19 Abs 5 genannten Personen (Verweis), nur die zusätzlichen.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 139 bis 142 AußStrG, OGH RS0153208, RS0133409, RS0127997 (Zustellung, Kosten, Öffentlichkeit, Auskünfte) | `ausstr_sinngemaess139`, `ausstr_auskunft141`, `ausstr_oeffentlich140`

namespace AustrianLawLean.AussStrG.PflegschaftsVerfahrensschutz

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)
open AustrianLawLean.AussStrG.Abaenderungsantrag (abaenderungAusgeschlossen)
open AustrianLawLean.AussStrG.Geltung (nurAb nurGeltend fassungAb116a)

/-- **§ 139 Abs 1 Satz 1 (RS0153208):** Sind der vertretenen Person sämtliche Beschlüsse zuzustellen? Ja.
    * @key 20003047/p139/abs1/satz1 -/
def zustellungAnVertretene (tag : Datum) : Option Ausgang := nurGeltend 139 1 tag .besteht

/-- **§ 139 Abs 1 Satz 2:** Gilt § 116a Abs 1, 3 und 4 sinngemäß für diese Person? Für Volljährige ja, für Minderjährige ab dem 14. Geburtstag; davor nicht.
    * @key 20003047/p139/abs1/satz2 -/
def sinngemaessesVerfahrensrecht (tag geburtstag : Datum) : Option Ausgang :=
  nurGeltend 139 1 tag (if geburtstag.vollendetAmAnfang tag 14 then .besteht else .ausgeschlossen)

/-- **§ 139 Abs 2:** Findet ein Kostenersatz statt? Nein. -/
def kostenersatz139 (tag : Datum) : Option Ausgang := nurGeltend 139 2 tag .ausgeschlossen

/-- **§ 139 Abs 2:** Findet ein Abänderungsverfahren statt? Nein, wie es `Abaenderungsantrag.abaenderungAusgeschlossen` für diese Verfahren sagt.
    * @key 20003047/p139/abs2 -/
def abaenderung139 (tag : Datum) : Option Ausgang :=
  nurGeltend 139 2 tag (if abaenderungAusgeschlossen .vermoegensrechteGesetzlichVertretener then .ausgeschlossen else .nichtGeregelt)

/-- **§ 140 Abs 1:** Darf die Verhandlung öffentlich sein? Nicht öffentlich ist die Regel; das Gericht kann die Öffentlichkeit herstellen, wenn sich keine Partei dagegen ausspricht, keine Umstände des Privat- und Familienlebens erörtert werden
    und es mit dem Wohl vereinbar ist. Ohne eine der Voraussetzungen ausgeschlossen. Diese Sonderregel geht § 19 Abs 1 (`Verhandlung.oeffentlich`) vor.
    * @key 20003047/p140/abs1/satz1
    * @key 20003047/p140/abs1/satz2 -/
def oeffentlichkeitHerstellbar (tag : Datum) (keinWiderspruch keinePrivatOderFamilienumstaende : Bool) (vereinbarMitWohl : Wertung) : Option Ausgang :=
  nurGeltend 140 1 tag
    (if !(keinWiderspruch && keinePrivatOderFamilienumstaende) then .ausgeschlossen
     else match vereinbarMitWohl with | .ja => .besteht | .nein => .ausgeschlossen | .offen => .offen)

/-- Wer an den nichtöffentlichen Teilen des Beweisverfahrens zusätzlich zu § 19 Abs 5 teilnehmen darf. -/
inductive Teilnehmer140 where
  | gesetzlicherVertreterDesMinderjaehrigen
  | jugendhilfetraeger
  | familiengerichtshilfe
  | jugendgerichtshilfe
  | andere
  deriving DecidableEq, Repr

/-- **§ 140 Abs 1 Satz 3:** Darf diese Stelle teilnehmen? Die vier genannten ja; andere regelt der Satz nicht.
    * @key 20003047/p140/abs1/satz3 -/
def teilnahme140 (tag : Datum) : Teilnehmer140 → Option Ausgang
  | .andere => nurGeltend 140 1 tag .nichtGeregelt
  | _ => nurGeltend 140 1 tag .besteht

/-- **§ 140 Abs 2:** Darf eine Mitteilung über das Privat- oder Familienleben veröffentlicht werden? Nicht, wenn eine Partei oder ein Dritter ein begründetes Geheimhaltungsinteresse hat und die Kenntnis ausschließlich durch das Verfahren
    vermittelt wurde.
    * @key 20003047/p140/abs2 -/
def veroeffentlichung140 (tag : Datum) (begruendetesInteresse : Wertung) (kenntnisNurDurchVerfahren : Bool) : Option Ausgang :=
  nurGeltend 140 2 tag
    (if !kenntnisNurDurchVerfahren then .nichtGeregelt else match begruendetesInteresse with | .ja => .ausgeschlossen | .nein => .nichtGeregelt | .offen => .offen)

/-- **§ 140 Abs 3 Satz 1:** Hat das Gericht zur Geheimhaltung zu verpflichten? Soweit es das Wohl eines Minderjährigen verlangt, und nur über Tatsachen, von denen die Person „ausschließlich durch das Verfahren“ Kenntnis erlangt hat.
    * @key 20003047/p140/abs3/satz1 -/
def geheimhaltungVerpflichten (tag : Datum) (wohlVerlangt : Wertung) (kenntnisNurDurchVerfahren : Bool) : Option Ausgang :=
  nurGeltend 140 3 tag
    (if !kenntnisNurDurchVerfahren then .ausgeschlossen
     else match wohlVerlangt with | .ja => .besteht | .nein => .ausgeschlossen | .offen => .offen)

/-- **§ 140 Abs 3 Satz 2:** Ist der Geheimhaltungsbeschluss selbständig anfechtbar? Ja.
    * @key 20003047/p140/abs3/satz2 -/
def geheimhaltungsbeschlussAnfechtbar (tag : Datum) : Option Ausgang := nurGeltend 140 3 tag .besteht

/-- Wer Auskunft verlangt. -/
inductive Anfragender141 where
  | vertretenePerson
  | gesetzlicherVertreter
  | erbe
  /-- Erbantrittserklärte Person (§ 157). -/
  | erbantrittserklaerte
  | sonstige
  deriving DecidableEq, Repr

/-- Die Art der Auskunft. -/
inductive Auskunftsart where
  | einkommenUndVermoegen
  | gesundheit
  deriving DecidableEq, Repr

/-- **§ 141 Abs 1:** Darf das Gericht diese Auskunft erteilen (nicht im Weg der Amtshilfe)? Zu Lebzeiten „nur“ an die Person und den gesetzlichen Vertreter. Nach dem Tod nennt Satz 2 Erben und erbantrittserklärte Personen: Vermögen und
    Einkommen, Gesundheit nur, soweit dies der Durchsetzung des letzten Willens dient. Das Verlassenschaftsverfahren folgt eigenen Regeln (RS0121744).
    * @key 20003047/p141/abs1/satz1
    * @key 20003047/p141/abs1/satz2 -/
def auskunftErteilen (tag : Datum) (w : Anfragender141) (verstorben verlassenschaftsverfahren : Bool) (a : Auskunftsart) (dientLetztemWillen : Wertung) : Option Ausgang :=
  nurGeltend 141 1 tag
    (if verlassenschaftsverfahren then .nichtGeregelt
     else if !verstorben then
       match w with
       | .vertretenePerson | .gesetzlicherVertreter => .besteht
       | _ => .ausgeschlossen
     else
       match w with
       | .erbe | .erbantrittserklaerte =>
         match a with
         | .einkommenUndVermoegen => .besteht
         | .gesundheit => (match dientLetztemWillen with | .ja => .besteht | .nein => .ausgeschlossen | .offen => .offen)
       | _ => .ausgeschlossen)

/-- Das Ersuchen um Amtshilfe. -/
structure Amtshilfe141 where
  /-- Erforderlich zur Aufklärung einer vorsätzlichen Straftat oder eines Vergehens in Landesgerichtszuständigkeit (Z 1). -/
  straftatErforderlich : Wertung
  /-- Die Person ist gesetzlich zur Mitwirkung am Verfahren verpflichtet (Z 2). -/
  mitwirkungspflicht : Wertung
  /-- Die Auskünfte sind für die angegebenen Zwecke erforderlich. -/
  zweckErforderlich : Wertung
  /-- Die Behörde kann sie nicht mit zumutbarem Aufwand auf andere Weise erhalten. -/
  andersNichtZumutbar : Wertung

/-- **§ 141 Abs 2:** Darf die Auskunft im Weg der Amtshilfe erteilt werden? Bei Z 1 oder allen drei Voraussetzungen der Z 2.
    * @key 20003047/p141/abs2/satz1
    * @key 20003047/p141/abs2/z1
    * @key 20003047/p141/abs2/z2 -/
def amtshilfeZulaessig (tag : Datum) (e : Amtshilfe141) : Option Ausgang :=
  nurGeltend 141 2 tag
    (match Wertung.oder e.straftatErforderlich (Wertung.und e.mitwirkungspflicht (Wertung.und e.zweckErforderlich e.andersNichtZumutbar)) with
     | .ja => .besteht | .nein => .ausgeschlossen | .offen => .offen)

/-- Die Stellen beim Ersuchen um Amtshilfe. -/
inductive Stelle141 where
  | ersuchtesGericht
  | ersuchendeStelle
  | andere
  deriving DecidableEq, Repr

/-- **§ 141 Abs 2 Schlussteil Satz 1:** Hat diese Stelle das Geheimhaltungsinteresse der vertretenen Person zu wahren? Das ersuchte Gericht und die ersuchende Stelle.
    * @key 20003047/p141/abs2/s1/satz1 -/
def geheimhaltungsinteresseWahren (tag : Datum) : Stelle141 → Option Ausgang
  | .andere => nurGeltend 141 2 tag .nichtGeregelt
  | _ => nurGeltend 141 2 tag .besteht

/-- Wer über erteilte Auskünfte verständigt werden kann. -/
inductive Empfaenger141 where
  | vertretenePerson
  | gesetzlicherVertreter
  | andere
  deriving DecidableEq, Repr

/-- **§ 141 Abs 2 Schlussteil Satz 2:** Hat das ersuchte Gericht diese Person über die erteilten Auskünfte zu informieren? Die vertretene Person „und“ ihren gesetzlichen Vertreter.
    * @key 20003047/p141/abs2/s1/satz2 -/
def verstaendigungPflicht (tag : Datum) (auskunftErteilt : Bool) (e : Empfaenger141) : Option Ausgang :=
  nurGeltend 141 2 tag (if !auskunftErteilt || e == .andere then .nichtGeregelt else .besteht)

/-- **§ 141 Abs 2 Schlussteil Satz 3:** Darf die Verständigung jetzt unterbleiben? Nur im Fall der Z 1 und solange sonst der Zweck der Ermittlungen gefährdet wäre.
    * @key 20003047/p141/abs2/s1/satz3 -/
def verstaendigungUnterbleiben (tag : Datum) (fallZ1 : Bool) (zweckGefaehrdet : Wertung) : Option Ausgang :=
  nurGeltend 141 2 tag
    (if !fallZ1 then .ausgeschlossen else match zweckGefaehrdet with | .ja => .besteht | .nein => .ausgeschlossen | .offen => .offen)

/-- **§ 142:** Haben weitere Zustellungen im gemeinschaftlichen Akt an den namhaft gemachten Rechtsanwalt oder Notar zu geschehen? Ja, soweit die Vollmacht nicht eindeutig beschränkt ist.
    * @key 20003047/p142/t1 -/
def zustellungAnBevollmaechtigten (tag : Datum) (gemeinschaftlicherAkt anwaltOderNotarNamhaft vollmachtEindeutigBeschraenkt : Bool) : Option Ausgang :=
  nurGeltend 142 0 tag
    (if !(gemeinschaftlicherAkt && anwaltOderNotarNamhaft) then .nichtGeregelt else if vollmachtEindeutigBeschraenkt then .ausgeschlossen else .besteht)

theorem ausstr_sinngemaess139 :
    zustellungAnVertretene ⟨2026, 3, 1⟩ = some .besteht ∧ sinngemaessesVerfahrensrecht ⟨2026, 3, 1⟩ ⟨2012, 3, 1⟩ = some .besteht ∧
    sinngemaessesVerfahrensrecht ⟨2026, 3, 1⟩ ⟨2012, 3, 2⟩ = some .ausgeschlossen ∧ sinngemaessesVerfahrensrecht ⟨2026, 3, 1⟩ ⟨1950, 1, 1⟩ = some .besteht ∧
    zustellungAnVertretene ⟨2018, 6, 30⟩ = none := by decide +kernel

theorem ausstr_kosten_abaenderung139 :
    kostenersatz139 ⟨2026, 3, 1⟩ = some .ausgeschlossen ∧ abaenderung139 ⟨2026, 3, 1⟩ = some .ausgeschlossen := by decide

theorem ausstr_oeffentlich140 :
    oeffentlichkeitHerstellbar ⟨2026, 3, 1⟩ true true .ja = some .besteht ∧ oeffentlichkeitHerstellbar ⟨2026, 3, 1⟩ false true .ja = some .ausgeschlossen ∧
    oeffentlichkeitHerstellbar ⟨2026, 3, 1⟩ true false .ja = some .ausgeschlossen ∧ oeffentlichkeitHerstellbar ⟨2026, 3, 1⟩ true true .nein = some .ausgeschlossen ∧
    oeffentlichkeitHerstellbar ⟨2026, 3, 1⟩ true true .offen = some .offen ∧
    teilnahme140 ⟨2026, 3, 1⟩ .familiengerichtshilfe = some .besteht ∧ teilnahme140 ⟨2026, 3, 1⟩ .andere = some .nichtGeregelt ∧
    veroeffentlichung140 ⟨2026, 3, 1⟩ .ja true = some .ausgeschlossen ∧ veroeffentlichung140 ⟨2026, 3, 1⟩ .ja false = some .nichtGeregelt ∧
    veroeffentlichung140 ⟨2026, 3, 1⟩ .nein true = some .nichtGeregelt ∧ veroeffentlichung140 ⟨2026, 3, 1⟩ .offen true = some .offen ∧
    geheimhaltungVerpflichten ⟨2026, 3, 1⟩ .ja true = some .besteht ∧ geheimhaltungVerpflichten ⟨2026, 3, 1⟩ .nein true = some .ausgeschlossen ∧
    geheimhaltungVerpflichten ⟨2026, 3, 1⟩ .offen true = some .offen ∧ geheimhaltungVerpflichten ⟨2026, 3, 1⟩ .ja false = some .ausgeschlossen ∧
    geheimhaltungsbeschlussAnfechtbar ⟨2026, 3, 1⟩ = some .besteht := by decide

/-- Jede Gruppe des § 141 Abs 1, lebend und nach dem Tod. -/
theorem ausstr_auskunft141 :
    auskunftErteilen ⟨2026, 3, 1⟩ .vertretenePerson false false .gesundheit .nein = some .besteht ∧
    auskunftErteilen ⟨2026, 3, 1⟩ .gesetzlicherVertreter false false .einkommenUndVermoegen .nein = some .besteht ∧
    auskunftErteilen ⟨2026, 3, 1⟩ .erbe false false .einkommenUndVermoegen .nein = some .ausgeschlossen ∧
    auskunftErteilen ⟨2026, 3, 1⟩ .erbantrittserklaerte false false .einkommenUndVermoegen .nein = some .ausgeschlossen ∧
    auskunftErteilen ⟨2026, 3, 1⟩ .sonstige false false .gesundheit .ja = some .ausgeschlossen ∧
    auskunftErteilen ⟨2026, 3, 1⟩ .erbe true false .einkommenUndVermoegen .nein = some .besteht ∧
    auskunftErteilen ⟨2026, 3, 1⟩ .erbantrittserklaerte true false .einkommenUndVermoegen .nein = some .besteht ∧
    auskunftErteilen ⟨2026, 3, 1⟩ .erbe true false .gesundheit .ja = some .besteht ∧
    auskunftErteilen ⟨2026, 3, 1⟩ .erbantrittserklaerte true false .gesundheit .nein = some .ausgeschlossen ∧
    auskunftErteilen ⟨2026, 3, 1⟩ .erbe true false .gesundheit .offen = some .offen ∧
    auskunftErteilen ⟨2026, 3, 1⟩ .gesetzlicherVertreter true false .einkommenUndVermoegen .ja = some .ausgeschlossen ∧
    auskunftErteilen ⟨2026, 3, 1⟩ .vertretenePerson true false .einkommenUndVermoegen .ja = some .ausgeschlossen ∧
    auskunftErteilen ⟨2026, 3, 1⟩ .sonstige true false .einkommenUndVermoegen .ja = some .ausgeschlossen ∧
    auskunftErteilen ⟨2026, 3, 1⟩ .sonstige false true .gesundheit .nein = some .nichtGeregelt ∧
    auskunftErteilen ⟨2026, 3, 1⟩ .sonstige true true .einkommenUndVermoegen .nein = some .nichtGeregelt ∧
    auskunftErteilen ⟨2026, 3, 1⟩ .erbe true true .gesundheit .nein = some .nichtGeregelt := by decide

theorem ausstr_amtshilfe141 :
    amtshilfeZulaessig ⟨2026, 3, 1⟩ ⟨.ja, .nein, .nein, .nein⟩ = some .besteht ∧ amtshilfeZulaessig ⟨2026, 3, 1⟩ ⟨.nein, .ja, .ja, .ja⟩ = some .besteht ∧
    amtshilfeZulaessig ⟨2026, 3, 1⟩ ⟨.nein, .nein, .ja, .ja⟩ = some .ausgeschlossen ∧ amtshilfeZulaessig ⟨2026, 3, 1⟩ ⟨.nein, .ja, .nein, .ja⟩ = some .ausgeschlossen ∧
    amtshilfeZulaessig ⟨2026, 3, 1⟩ ⟨.nein, .ja, .ja, .nein⟩ = some .ausgeschlossen ∧ amtshilfeZulaessig ⟨2026, 3, 1⟩ ⟨.offen, .nein, .ja, .ja⟩ = some .offen ∧
    geheimhaltungsinteresseWahren ⟨2026, 3, 1⟩ .ersuchtesGericht = some .besteht ∧ geheimhaltungsinteresseWahren ⟨2026, 3, 1⟩ .ersuchendeStelle = some .besteht ∧
    geheimhaltungsinteresseWahren ⟨2026, 3, 1⟩ .andere = some .nichtGeregelt ∧
    verstaendigungPflicht ⟨2026, 3, 1⟩ true .vertretenePerson = some .besteht ∧ verstaendigungPflicht ⟨2026, 3, 1⟩ true .gesetzlicherVertreter = some .besteht ∧
    verstaendigungPflicht ⟨2026, 3, 1⟩ true .andere = some .nichtGeregelt ∧ verstaendigungPflicht ⟨2026, 3, 1⟩ false .vertretenePerson = some .nichtGeregelt ∧
    verstaendigungUnterbleiben ⟨2026, 3, 1⟩ true .ja = some .besteht ∧ verstaendigungUnterbleiben ⟨2026, 3, 1⟩ true .nein = some .ausgeschlossen ∧
    verstaendigungUnterbleiben ⟨2026, 3, 1⟩ false .ja = some .ausgeschlossen ∧ verstaendigungUnterbleiben ⟨2026, 3, 1⟩ true .offen = some .offen ∧
    zustellungAnBevollmaechtigten ⟨2026, 3, 1⟩ true true false = some .besteht ∧ zustellungAnBevollmaechtigten ⟨2026, 3, 1⟩ true true true = some .ausgeschlossen ∧
    zustellungAnBevollmaechtigten ⟨2026, 3, 1⟩ false true false = some .nichtGeregelt ∧
    zustellungAnBevollmaechtigten ⟨2026, 3, 1⟩ true false false = some .nichtGeregelt ∧
    zustellungAnBevollmaechtigten ⟨2005, 1, 1⟩ true true false = some .besteht := by decide

/-- Am Tag vor dem Beginn gibt keine Funktion ein Ergebnis (30. Juni 2018; §§ 139 Abs 2, 140 Abs 2 und 3 und 142 vor dem 1. Jänner 2005). -/
theorem ausstr_beginn139_142 :
    let d : Datum := ⟨2018, 6, 30⟩
    zustellungAnVertretene d = none ∧ sinngemaessesVerfahrensrecht d ⟨1950, 1, 1⟩ = none ∧ kostenersatz139 ⟨2004, 12, 31⟩ = none ∧ abaenderung139 ⟨2004, 12, 31⟩ = none ∧
    oeffentlichkeitHerstellbar d true true .ja = none ∧ teilnahme140 d .andere = none ∧ teilnahme140 d .jugendhilfetraeger = none ∧
    veroeffentlichung140 ⟨2004, 12, 31⟩ .ja true = none ∧ geheimhaltungVerpflichten ⟨2004, 12, 31⟩ .ja true = none ∧
    geheimhaltungsinteresseWahren d .andere = none ∧ geheimhaltungsinteresseWahren d .ersuchtesGericht = none ∧ verstaendigungPflicht d true .vertretenePerson = none ∧
    geheimhaltungsbeschlussAnfechtbar ⟨2004, 12, 31⟩ = none ∧
    auskunftErteilen d .vertretenePerson false false .gesundheit .nein = none ∧ amtshilfeZulaessig d ⟨.ja, .ja, .ja, .ja⟩ = none ∧
    verstaendigungUnterbleiben d true .ja = none ∧ zustellungAnBevollmaechtigten ⟨2004, 12, 31⟩ true true false = none := by decide

/-- Am ersten Geltungstag gibt jede Funktion ein Ergebnis (1. Juli 2018 oder, wo unverändert, 1. Jänner 2005). -/
theorem ausstr_erstertag139_142 :
    (zustellungAnVertretene ⟨2018, 7, 1⟩).isSome = true ∧ (sinngemaessesVerfahrensrecht ⟨2018, 7, 1⟩ ⟨1950, 1, 1⟩).isSome = true ∧ (kostenersatz139 ⟨2005, 1, 1⟩).isSome = true ∧
    (abaenderung139 ⟨2005, 1, 1⟩).isSome = true ∧ (oeffentlichkeitHerstellbar ⟨2018, 7, 1⟩ true true .ja).isSome = true ∧ (teilnahme140 ⟨2018, 7, 1⟩ .andere).isSome = true ∧
    (teilnahme140 ⟨2018, 7, 1⟩ .jugendhilfetraeger).isSome = true ∧ (veroeffentlichung140 ⟨2005, 1, 1⟩ .ja true).isSome = true ∧ (geheimhaltungVerpflichten ⟨2005, 1, 1⟩ .ja true).isSome = true ∧
    (geheimhaltungsinteresseWahren ⟨2018, 7, 1⟩ .andere).isSome = true ∧ (geheimhaltungsinteresseWahren ⟨2018, 7, 1⟩ .ersuchtesGericht).isSome = true ∧ (verstaendigungPflicht ⟨2018, 7, 1⟩ true .vertretenePerson).isSome = true ∧
    (geheimhaltungsbeschlussAnfechtbar ⟨2005, 1, 1⟩).isSome = true ∧ (auskunftErteilen ⟨2018, 7, 1⟩ .vertretenePerson false false .gesundheit .nein).isSome = true ∧ (amtshilfeZulaessig ⟨2018, 7, 1⟩ ⟨.ja, .ja, .ja, .ja⟩).isSome = true ∧
    (verstaendigungUnterbleiben ⟨2018, 7, 1⟩ true .ja).isSome = true ∧ (zustellungAnBevollmaechtigten ⟨2005, 1, 1⟩ true true false).isSome = true := by decide

end AustrianLawLean.AussStrG.PflegschaftsVerfahrensschutz
