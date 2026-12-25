import AustrianLawLean.AktG.ErwerbFinanzierung
import AustrianLawLean.GmbHG.Verschmelzung96
import AustrianLawLean.UmgrStG.Gesellschaftsrecht
import AustrianLawLean.Grundlagen.DatumZurueck
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.AktG.AblaufStimmrecht
import AustrianLawLean.AktG.Grundzuege
import AustrianLawLean.AktG.Kapitalerhoehung149

/-!
# Aktiengesellschaft: Verschmelzung, Hauptversammlung (§§ 221 bis 222 AktG)

Bevor eine Verschmelzung wirkt, muss die **Hauptversammlung** jeder Gesellschaft dem Vertrag mit mindestens drei Vierteln des vertretenen Grundkapitals zustimmen; gibt es mehrere Gattungen stimmberechtigter Aktien,
auch jede Gattung für sich. Vorher sind Unterlagen mindestens einen Monat lang bereitzustellen und der Vertrag bei Gericht oder in der Ediktsdatei zu veröffentlichen; der Vertrag braucht die Form eines Notariatsakts.
Jede Funktion bekommt den Tag, für den sie antworten soll; vor dem Beginn der gelesenen Fassung ist die Antwort `none`. Rückwärts gerechnete Fristen („mindestens einen Monat vor“) rechnen wie die anderen
Fristen des Repositorys (`Grundlagen.Fristende`, `Fristfunktion.rueckwaerts`: zwischen dem rechnerischen Ende und dem vorangehenden Werktag offen).

Neben der Kapitalmehrheit braucht der Beschluss die einfache Stimmenmehrheit (§ 121 Abs 2 AktG, `AktG.Grundzuege.einfacheMehrheit`); bei Sonderbeschlüssen der Gattungen ist sie Teil der Eingabe `stimmenmehrheit`.

Die Kapitalmehrheit rechnet mit dem gemeinsamen Baustein `AktG.Kapitalerhoehung149.kapitalErreicht` (`kapital221`), die Zustimmungen und die Form wie `GmbHG.Verschmelzung96` (`vertragWirksam96`, `formVertrag96`, `zwischenbilanzNoetig97`).

Fassung: RIS, geltende Fassung am 25. Dezember 2026, AktG (Gesetzesnummer `10002070`): § 221 (`NOR40109366`), seit 1. August 2009, § 221a (`NOR40194646`), seit 3. Jänner 2018, § 222 (`NOR12038728`), seit 1. Juli 1996.
Die Vorfassungen werden nicht gerechnet.

Zitate:
* **§ 221 AktG:**
  * § 221 Abs 1 AktG: „Der Verschmelzungsvertrag wird nur wirksam, wenn die Hauptversammlung jeder Gesellschaft ihm zustimmt.“
  * § 221 Abs 2 Satz 1 AktG: „Der Beschluß der Hauptversammlung bedarf einer Mehrheit, die mindestens drei Viertel des bei der Beschlußfassung vertretenen Grundkapitals umfaßt.“
  * § 221 Abs 2 Satz 2 AktG: „Die Satzung kann eine größere Kapitalmehrheit und weitere Erfordernisse bestimmen.“
  * § 221 Abs 3 AktG: „Sind mehrere Gattungen von stimmberechtigten Aktien vorhanden, so bedarf der Beschluss der Hauptversammlung zu seiner Wirksamkeit eines in gesonderter Abstimmung gefassten Beschlusses der Aktionäre jeder Gattung; für diesen gilt Abs. 2.“
  * § 221 Abs 4 AktG: „Der Verschmelzungsvertrag (dessen Entwurf) ist in die Niederschrift über den Beschluß aufzunehmen oder dieser als Anlage beizufügen.“
* **§ 221a AktG:**
  * § 221a Abs 1 Satz 1 AktG: „Die Vorstände der beteiligten Gesellschaften haben mindestens einen Monat vor dem Tag der Hauptversammlung, die über die Zustimmung zur Verschmelzung beschließen soll, den Verschmelzungsvertrag oder dessen Entwurf nach Prüfung durch den jeweiligen Aufsichtsrat bei den Gerichten, in deren Sprengel die beteiligten Gesellschaften ihren Sitz haben, einzureichen und einen Hinweis auf diese Einreichung gemäß § 18 zu veröffentlichen.“
  * § 221a Abs 1 Satz 2 AktG: „In dieser Veröffentlichung sind die Aktionäre auf ihre Rechte gemäß Abs. 2 hinzuweisen.“
  * § 221a Abs 1a Satz 1 AktG: „Die Einreichung des Verschmelzungsvertrags oder dessen Entwurfs bei Gericht und die Veröffentlichung des Hinweises auf die Einreichung gemäß Abs. 1 sind nicht erforderlich, wenn die Gesellschaft den Verschmelzungsvertrag oder dessen Entwurf sowie den Hinweis gemäß Abs. 1 zweiter Satz spätestens einen Monat vor der Hauptversammlung, die über die Zustimmung zur Verschmelzung beschließen soll, in elektronischer Form in der Ediktsdatei (§ 89j GOG) veröffentlicht.“
  * § 221a Abs 1a Satz 2 AktG: „Die Bundesministerin für Justiz kann die technischen Details der Vorgangsweise bei der Veröffentlichung durch Verordnung regeln.“
  * § 221a Abs 2 Satz 1 AktG: „Bei jeder der beteiligten Gesellschaften sind mindestens während eines Monats vor dem Tag der Hauptversammlung, die über die Zustimmung zur Verschmelzung beschließen soll, gemäß § 108 Abs. 3 bis 5 bereit zu stellen:“
  * § 221a Abs 2 Z 1 AktG: „der Verschmelzungsvertrag oder dessen Entwurf (§ 220 Abs. 1 und 2);“
  * § 221a Abs 2 Z 2 AktG: „die Jahresabschlüsse und die Lageberichte sowie gegebenenfalls die Corporate Governance-Berichte der an der Verschmelzung beteiligten Gesellschaften für die letzten drei Geschäftsjahre, weiters die Schlußbilanz (§ 220 Abs. 3), wenn der Verschmelzungsstichtag vom Stichtag des letzten Jahresabschlusses abweicht und die Schlußbilanz bereits in geprüfter Form vorliegt;“
  * § 221a Abs 2 Z 3 AktG: „falls sich der letzte Jahresabschluß auf ein Geschäftsjahr bezieht, das mehr als sechs Monate vor dem Abschluß des Verschmelzungsvertrages oder der Aufstellung des Entwurfs abgelaufen ist, eine Bilanz auf einen Stichtag, der nicht vor dem ersten Tag des dritten Monats liegt, welcher dem Monat des Abschlusses oder der Aufstellung vorausgeht (Zwischenbilanz);“
  * § 221a Abs 2 Z 4 AktG: „die Verschmelzungsberichte (§ 220a);“
  * § 221a Abs 2 Z 5 AktG: „die Prüfungsberichte (§ 220b);“
  * § 221a Abs 2 Z 6 AktG: „die Berichte der Aufsichtsräte (§ 220c).“
  * § 221a Abs 3 Satz 1 AktG: „Die Zwischenbilanz (Abs. 2 Z 3) ist nach den Vorschriften aufzustellen, die auf die letzte Jahresbilanz der Gesellschaft angewendet worden sind.“
  * § 221a Abs 3 Satz 2 AktG: „Eine körperliche Bestandsaufnahme ist nicht erforderlich.“
  * § 221a Abs 3 Satz 3 AktG: „Die Wertansätze der letzten Jahresbilanz dürfen übernommen werden.“
  * § 221a Abs 3 Satz 4 AktG: „Abschreibungen, Wertberichtigungen und Rückstellungen sowie wesentliche, aus den Büchern nicht ersichtliche Veränderungen der wirklichen Werte von Vermögensgegenständen bis zum Stichtag der Zwischenbilanz sind jedoch zu berücksichtigen.“
  * § 221a Abs 4 Satz 1 AktG: „Die Zwischenbilanz (Abs. 2 Z 3) muss nicht aufgestellt werden, wenn die Gesellschaft seit dem letzten Jahresabschluss einen Halbjahresfinanzbericht nach §§ 125 und 126 BörseG 2018 oder nach den vom Aufnahmemitgliedstaat gemäß Art. 5 der Transparenz-Richtlinie 2004/109/EG erlassenen Vorschriften veröffentlicht hat.“
  * § 221a Abs 4 Satz 2 AktG: „In diesem Fall tritt der Halbjahresfinanzbericht bei der Vorbereitung der Hauptversammlung an die Stelle der Zwischenbilanz.“
  * § 221a Abs 5 Satz 1 AktG: „In der Hauptversammlung sind die in Abs. 2 bezeichneten Unterlagen aufzulegen.“
  * § 221a Abs 5 Satz 2 AktG: „Der Vorstand hat den Verschmelzungsvertrag oder dessen Entwurf zu Beginn der Verhandlung mündlich zu erläutern.“
  * § 221a Abs 5 Satz 3 AktG: „Der Vorstand hat die Aktionäre vor der Beschlussfassung über jede wesentliche Veränderung der Vermögens- oder Ertragslage einer der an der Verschmelzung beteiligten Gesellschaften, die zwischen der Aufstellung des Verschmelzungsvertrags oder dessen Entwurf und dem Zeitpunkt der Beschlussfassung eingetreten ist, zu unterrichten; dies gilt insbesondere, wenn die Veränderung ein anderes Umtauschverhältnis rechtfertigen würde.“
  * § 221a Abs 5 Satz 4 AktG: „Zu diesem Zweck hat der Vorstand der Gesellschaft, bei der es zu einer solchen Veränderung der Vermögens- oder Ertragslage gekommen ist, den Vorstand der anderen beteiligten Gesellschaft(en) darüber unverzüglich zu unterrichten.“
  * § 221a Abs 6 Satz 1 AktG: „Jedem Aktionär ist auf Verlangen in der Hauptversammlung Auskunft auch über alle für die Verschmelzung wesentlichen Angelegenheiten der anderen beteiligten Gesellschaften zu geben.“
  * § 221a Abs 6 Satz 2 AktG: „§ 118 Abs. 3 ist sinngemäß anzuwenden.“
* **§ 222 AktG:**
  * § 222 AktG: „Der Verschmelzungsvertrag bedarf der notariellen Beurkundung.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfragen (24. Dezember 2026), `--gericht Justiz`, Rechtssätze: ‚AktG §221‘, ‚§221a‘ und ‚§222‘ je ein Treffer (alle gelesen).

* **OGH RS0113709** (8Ob327/99t, `ECLI:AT:OGH0002:2000:RS0113709`): »Im AktG ist ausdrücklich normiert, dass nur die im Gesetz ausdrücklich genannten Rechtsgeschäfte, wie zum Beispiel Verschmelzungsverträge, Verpachtung eines Unternehmens, Gewinngemeinschaften etc, ohne Zustimmung der Hauptversammlung unwirksam sind. Alle anderen Rechtsgeschäfte beziehungsweise Rechtshandlungen des Vorstands sind gemäß § 71 AktG wirksam, gleichgültig, ob die intern nötige Zustimmung der Hauptversammlung oder eines anderen Organs, zum Beispiel des Aufsichtsrates, eingeholt wurde oder nicht.«
  Der Verschmelzungsvertrag gehört zu den zustimmungsbedürftigen Geschäften (`wirksam221`).
* **OGH RS0116195** (5Ob137/01k, `ECLI:AT:OGH0002:2001:RS0116195`): »Die in § 221a Abs 2 Z 3 AktG enthaltene Frist muss nach dem Wortlaut dieser Bestimmung als Rückberechnungsfrist verstanden werden. Ausgehend vom Zeitpunkt und Gesichtspunkt des Abschlusses des Umwandlungsvertrages muss ein Jahresabschluss vorliegen, der sich auf ein Geschäftsjahr bezieht, das nicht mehr als sechs Monate abgelaufen ist (ansonsten ist eine Zwischenbilanz zu erstellen).«
  Gerechnet in `GmbHG.Verschmelzung96.zwischenbilanzNoetig97`.
* **OGH RS0129327** (6Ob21/14b, `ECLI:AT:OGH0002:2014:RS0129327`): »Gemäß § 222 AktG bedarf der Verschmelzungsvertrag der "notariellen Beurkundung", wobei "notarielle Beurkundung" im Sinne einer Notariatsaktspflicht zu verstehen ist. Die Errichtung eines Notariatsaktes ist Wirksamkeitsvoraussetzung des Verschmelzungsvertrags.«
  Deshalb genügt eine bloße Beglaubigung nicht (`form222`).

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **Monat bei der Veröffentlichung (§ 221a Abs 1):** Gelesen wird, dass Einreichung und Hinweis mindestens einen Monat vor der Versammlung liegen müssen.
* **Freier Tag:** Fällt der letzte Tag der Rückrechnung auf einen Sonntag oder Feiertag, ist offen, ob schon der vorangehende Werktag der letzte ist.

## Befunde

* **Ohne die Zustimmung jeder Hauptversammlung ist der Vertrag nicht wirksam (`beschluss221_beispiele`).** Bei der vereinfachten Verschmelzung (§ 231) braucht die übernehmende Gesellschaft keine; das rechnet dieses Modul nicht.
* **Drei Viertel des Kapitals genügen nicht ohne die Mehrheit der Stimmen (`beschluss221_beispiele`).**
* **Der Vorstand darf eine Auskunft verweigern, wenn sie erheblich schaden oder strafbar wäre (`auskunft221a_beispiele`).**
* **Bei mehreren Gattungen braucht jede ihre eigene Mehrheit (`beschluss221_beispiele`).**
* **Die Unterlagen und der Hinweis müssen einen Monat vor der Versammlung bereitstehen; die Ediktsdatei ersetzt die Einreichung bei Gericht (`vorbereitung221a_beispiele`).**
* **Eine Zwischenbilanz braucht es nur, wenn der letzte Abschluss zu alt ist und kein Halbjahresfinanzbericht vorliegt (`unterlagen221a_beispiele`).**
* **Der Vorstand muss vor der Abstimmung jede wesentliche Änderung der Lage mitteilen (`unterrichtung221a_beispiele`).**
* **Ein Vertrag ohne Notariatsakt ist unwirksam, bis die Eintragung ihn heilt (`form222_beispiele`).**

**Annahmen:** (1) Kodierung: `besteht` = Pflicht, Recht oder Folge besteht, `ausgeschlossen` = sie ist ausgeschlossen oder nicht gewahrt, `nichtGeregelt` = der Text sagt nichts (bei einer Bedingung: erfüllt), `offen` = Wertung oder Lesart fehlt. (2) ‚Weitere Erfordernisse‘ der Satzung sind eine Wertung.

## Nicht modelliert

* Die Aufstellung der Zwischenbilanz (§ 221a Abs 3), die technische Verordnung zur Ediktsdatei und das Entfallen der Zustimmung der übernehmenden Gesellschaft nach § 231 (Paket 7b).
* @nicht-modelliert 10002070/p221a/abs1a/satz2: Verordnungsermächtigung, keine Fallregel.
* @nicht-modelliert 10002070/p221a/abs3/satz1: Bewertungsvorschriften für die Zwischenbilanz.
* @nicht-modelliert 10002070/p221a/abs3/satz2: Keine körperliche Bestandsaufnahme (Aufstellungsregel).
* @nicht-modelliert 10002070/p221a/abs3/satz3: Übernahme der Wertansätze (Aufstellungsregel).
* @nicht-modelliert 10002070/p221a/abs3/satz4: Abschreibungen und wesentliche Veränderungen (Aufstellungsregel).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 221, 221a, 222 AktG, OGH RS0116195 und RS0129327 | `beschluss221_beispiele`, `vorbereitung221a_beispiele`, `unterlagen221a_beispiele`, `unterrichtung221a_beispiele`, `auskunft221a_beispiele`, `form222_beispiele`

namespace AustrianLawLean.AktG.HauptversammlungVerschmelzung221

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (Fristkalender Fristfunktion argKalender)
open AustrianLawLean.Grundlagen.DatumZurueck (monateZurueck)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)
open AustrianLawLean.ZPO.Revisionszulaessigkeit502 (folgeWenn notwendigeBedingung)
open AustrianLawLean.ZPO.UebergangRegel (KalenderTag kt)
open AustrianLawLean.AktG.ErwerbFinanzierung (giltAb)

/-- Erster Tag der gelesenen Fassung des § 221. -/
def ab221 : Datum := ⟨2009, 8, 1⟩
/-- Erster Tag der gelesenen Fassung des § 221a. -/
def ab221a : Datum := ⟨2018, 1, 3⟩
/-- Erster Tag der gelesenen Fassung des § 222. -/
def ab222 : Datum := ⟨1996, 7, 1⟩

/-! ## Beschluss (§ 221) -/

/-- **§ 221 Abs 1:** Wird der Vertrag wirksam? Nur, wenn die Hauptversammlung jeder Gesellschaft zustimmt (je eine Wertung); weniger als zwei Gesellschaften: `none`. Rechnet wie `vertragWirksam96`. Vorbehalt: Bei der vereinfachten
    Verschmelzung (§ 231 Abs 1) ist die Zustimmung der übernehmenden Gesellschaft nicht erforderlich; diesen Fall rechnet die Funktion nicht.
    * @key 10002070/p221/abs1 -/
def wirksam221 (tag : Datum) (zustimmungen : List Wertung) : Option Ausgang :=
  (AustrianLawLean.GmbHG.Verschmelzung96.vertragWirksam96 zustimmungen).bind fun a => giltAb ab221 tag a

/-- Die Kapitalmehrheit des § 221 Abs 2: drei Viertel, die Satzung kann sie nur durch eine größere (`satzungProzent`) ersetzen; eine kleinere
    Angabe ist unbeachtlich, eine über 100 Prozent gibt `offen`. Mehr zustimmendes als vertretenes Kapital: `none`. -/
def kapital221 (zustimmend vertreten satzungProzent : Nat) : Option Wertung :=
  AktG.Kapitalerhoehung149.kapitalErreicht (AktG.Kapitalerhoehung149.nurGroesser (.bruch satzungProzent 100)) zustimmend vertreten

/-- **§ 221 Abs 2:** Kommt der Beschluss zustande? Die einfache Mehrheit der abgegebenen Stimmen (§ 121 Abs 2; `stimmenmehrheit`), mindestens drei Viertel des vertretenen Grundkapitals
    (`kapital221`; `satzungProzent` eine größere Mehrheit der Satzung) und die weiteren Erfordernisse der Satzung (Wertung). `besteht`, wenn er zustande kommt, sonst
    `ausgeschlossen`. Mehr zustimmendes als vertretenes Kapital: `none`.
    * @key 10002070/p221/abs2/satz1
    * @key 10002070/p221/abs2/satz2 -/
def beschluss221 (tag : Datum) (zustimmend vertreten satzungProzent : Nat) (stimmenmehrheit weitereErfordernisse : Wertung) : Option Ausgang :=
  (kapital221 zustimmend vertreten satzungProzent).bind fun kapital =>
    giltAb ab221 tag (match Wertung.und kapital (Wertung.und stimmenmehrheit weitereErfordernisse) with
      | .ja => .besteht
      | .nein => .ausgeschlossen
      | .offen => .offen)

/-- **§ 221 Abs 3:** Mit den Sonderbeschlüssen der Gattungen: Gibt es mehrere Gattungen stimmberechtigter Aktien (`gattungen`: je Gattung zustimmendes und vertretenes Kapital), braucht es neben dem Beschluss
    der Hauptversammlung für jede einen gesonderten Beschluss mit den Mehrheiten des Abs 2 (`kapital221`). Die Stimmenmehrheit der gesonderten Beschlüsse ist Teil der Eingabe `stimmenmehrheit`. Mehr zustimmendes als vertretenes Kapital: `none`.
    * @key 10002070/p221/abs3 -/
def beschlussMitGattungen221 (tag : Datum) (zustimmend vertreten satzungProzent : Nat) (stimmenmehrheit weitereErfordernisse : Wertung) (gattungen : List (Nat × Nat)) : Option Ausgang :=
  if gattungen.any (fun g => g.2 < g.1) then none
  else (beschluss221 tag zustimmend vertreten satzungProzent stimmenmehrheit weitereErfordernisse).bind fun h =>
    if gattungen.length < 2 then some h
    else (gattungen.mapM (fun g => kapital221 g.1 g.2 satzungProzent)).map fun ws =>
      match ws.foldl Wertung.und .ja with
      | .ja => h
      | .nein => .ausgeschlossen
      | .offen => if h = .ausgeschlossen then h else .offen

/-- **§ 221 Abs 4:** Ist die Niederschrift in Ordnung? Der Vertrag (Entwurf) steht in der Niederschrift oder ist als Anlage beigefügt.
    * @key 10002070/p221/abs4 -/
def niederschrift221 (tag : Datum) (aufgenommen alsAnlage : Bool) : Option Ausgang :=
  giltAb ab221 tag (notwendigeBedingung (Wertung.ofBool (aufgenommen || alsAnlage)))

/-! ## Vorbereitung (§ 221a) -/

/-- Ist `tag` mindestens einen Monat vor der Versammlung am `versammlung`? Zurückberechnet (`Fristfunktion.rueckwaerts`). -/
def einMonatVorher221a (k : Fristkalender) (versammlung tag : KalenderTag) : Wertung :=
  (Fristfunktion.rueckwaerts.ende k (monateZurueck versammlung.val 1).toTag).rechtzeitig tag.val.toTag

/-- Wie der Vertrag bekanntgemacht wurde. -/
inductive Bekanntmachung221a where
  /-- Bei Gericht eingereicht (`einreichung`) nach Prüfung durch den Aufsichtsrat, Hinweis nach § 18 veröffentlicht (`hinweis`). -/
  | gericht (einreichung hinweis : KalenderTag) (aufsichtsratGeprueft : Bool)
  /-- Vertrag und Hinweis auf die Rechte in der Ediktsdatei veröffentlicht (`veroeffentlichung`). -/
  | ediktsdatei (veroeffentlichung : KalenderTag)

/-- **§ 221a Abs 1 und 1a:** Ist die Bekanntmachung gewahrt? Mindestens einen Monat vor der Versammlung: Einreichung nach der Prüfung durch den Aufsichtsrat und Hinweis mit den Rechten der Aktionäre,
    oder stattdessen Veröffentlichung in der Ediktsdatei. `besteht` als Bedingung heißt ‚nicht geregelt‘ (gewahrt).
    * @key 10002070/p221a/abs1/satz1
    * @key 10002070/p221a/abs1/satz2
    * @key 10002070/p221a/abs1a/satz1 -/
def bekanntmachung221a (k : Fristkalender) (versammlung : KalenderTag) (b : Bekanntmachung221a) (hinweisAufRechte : Bool) : Option Ausgang :=
  giltAb ab221a versammlung.val (notwendigeBedingung (Wertung.und (Wertung.ofBool hinweisAufRechte) (match b with
    | .gericht e h ar => Wertung.und (Wertung.ofBool ar) (Wertung.und (einMonatVorher221a k versammlung e) (einMonatVorher221a k versammlung h))
    | .ediktsdatei v => einMonatVorher221a k versammlung v)))

/-- **§ 221a Abs 2 (Einleitung):** Stehen die Unterlagen mindestens einen Monat vor der Versammlung bereit?
    * @key 10002070/p221a/abs2/satz1 -/
def bereitstellung221a (k : Fristkalender) (versammlung bereit : KalenderTag) : Option Ausgang :=
  giltAb ab221a versammlung.val (notwendigeBedingung (einMonatVorher221a k versammlung bereit))

/-- **§ 221a Abs 2 Z 3:** Ist der Stichtag der Zwischenbilanz zulässig? Nicht vor dem ersten Tag des dritten Monats, der dem Monat des Abschlusses (oder der Aufstellung) vorausgeht.
    * @key 10002070/p221a/abs2/z3 -/
def stichtagZwischenbilanz221a (abschluss stichtag : KalenderTag) : Option Ausgang :=
  let d := monateZurueck abschluss.val 3
  giltAb ab221a abschluss.val (notwendigeBedingung (Wertung.ofBool (decide ((Datum.mk d.jahr d.monat 1).toTag ≤ stichtag.val.toTag))))

/-- **§ 221a Abs 2 Z 3 und Abs 4:** Ist eine Zwischenbilanz aufzustellen? Wenn das letzte Geschäftsjahr mehr als sechs Monate vor dem Abschluss abgelaufen ist (`zwischenbilanzNoetig97`, OGH RS0116195) und die
    Gesellschaft seitdem keinen Halbjahresfinanzbericht veröffentlicht hat.
    * @key 10002070/p221a/abs2/z3
    * @key 10002070/p221a/abs4/satz1 -/
def zwischenbilanzNoetig221a (geschaeftsjahrEnde abschluss : KalenderTag) (halbjahresfinanzbericht : Bool) : Option Bool :=
  giltAb ab221a abschluss.val (AustrianLawLean.GmbHG.Verschmelzung96.zwischenbilanzNoetig97 geschaeftsjahrEnde abschluss && !halbjahresfinanzbericht)

/-- Eine Unterlage des § 221a Abs 2. -/
inductive Unterlage221a where
  | vertrag
  | jahresabschluesseUndLageberichte
  | corporateGovernanceBerichte
  | schlussbilanz
  | zwischenbilanz
  | halbjahresfinanzbericht
  | verschmelzungsberichte
  | pruefungsberichte
  | aufsichtsratsberichte
  deriving DecidableEq, Repr

/-- **§ 221a Abs 2 Z 1 bis 6 und Abs 4:** Welche Unterlagen sind bereitzustellen? Die Schlussbilanz nur, wenn der Verschmelzungsstichtag vom Stichtag des letzten Jahresabschlusses abweicht und sie schon geprüft
    vorliegt; CG-Berichte nur, soweit es sie gibt; statt der Zwischenbilanz tritt der Halbjahresfinanzbericht, wenn eine nötig wäre; Berichte nach §§ 220a bis 220c nur, soweit erstattet.
    * @key 10002070/p221a/abs2/z1
    * @key 10002070/p221a/abs2/z2
    * @key 10002070/p221a/abs2/z4
    * @key 10002070/p221a/abs2/z5
    * @key 10002070/p221a/abs2/z6
    * @key 10002070/p221a/abs4/satz2 -/
def unterlagen221a (tag : Datum) (cgBerichte stichtagWeichtAb schlussbilanzGeprueft zuAlt halbjahresfinanzbericht bericht pruefung aufsichtsrat : Bool) : Option (List Unterlage221a) :=
  giltAb ab221a tag ([.vertrag, .jahresabschluesseUndLageberichte] ++ (if cgBerichte then [.corporateGovernanceBerichte] else []) ++
    (if stichtagWeichtAb && schlussbilanzGeprueft then [.schlussbilanz] else []) ++
    (if zuAlt then (if halbjahresfinanzbericht then [.halbjahresfinanzbericht] else [.zwischenbilanz]) else []) ++
    (if bericht then [.verschmelzungsberichte] else []) ++ (if pruefung then [.pruefungsberichte] else []) ++ (if aufsichtsrat then [.aufsichtsratsberichte] else []))

/-- **§ 221a Abs 5 Satz 1 und 2:** Was geschieht in der Versammlung? Die Unterlagen aufzulegen; der Vorstand erläutert den Vertrag zu Beginn mündlich.
    * @key 10002070/p221a/abs5/satz1
    * @key 10002070/p221a/abs5/satz2 -/
def inDerVersammlung221a (tag : Datum) (unterlagenAufgelegt muendlichErlaeutert : Bool) : Option Ausgang :=
  giltAb ab221a tag (notwendigeBedingung (Wertung.ofBool (unterlagenAufgelegt && muendlichErlaeutert)))

/-- **§ 221a Abs 5 Satz 3:** Muss der Vorstand die Aktionäre unterrichten? Über jede wesentliche Veränderung der Vermögens- oder Ertragslage zwischen der Aufstellung des Vertrags und dem
    Beschluss; wesentlich ist insbesondere, was ein anderes Umtauschverhältnis rechtfertigt (beides Wertungen). Außerhalb dieses Zeitraums sagt der Satz nichts.
    * @key 10002070/p221a/abs5/satz3 -/
def unterrichtung221a (aufstellung aenderung beschluss : KalenderTag) (wesentlich rechtfertigtAnderesVerhaeltnis : Wertung) : Option Ausgang :=
  giltAb ab221a beschluss.val (folgeWenn (Wertung.und
    (Wertung.ofBool (decide (aufstellung.val.toTag ≤ aenderung.val.toTag ∧ aenderung.val.toTag ≤ beschluss.val.toTag)))
    (Wertung.oder wesentlich rechtfertigtAnderesVerhaeltnis)))

/-- **§ 221a Abs 5 Satz 4:** Muss der Vorstand dieser Gesellschaft die Vorstände der anderen unterrichten? Wenn es bei ihr (`veraenderungHier`) zu der Veränderung nach Satz 3 gekommen ist.
    * @key 10002070/p221a/abs5/satz4 -/
def vorstaendeUnterrichten221a (aufstellung aenderung beschluss : KalenderTag) (wesentlich rechtfertigtAnderesVerhaeltnis : Wertung) (veraenderungHier : Bool) : Option Ausgang :=
  (unterrichtung221a aufstellung aenderung beschluss wesentlich rechtfertigtAnderesVerhaeltnis).map fun a => if veraenderungHier then a else .nichtGeregelt

/-- **§ 221a Abs 6:** Hat der Aktionär in der Versammlung ein Auskunftsrecht über die anderen Gesellschaften, und darf die Auskunft verweigert werden? Auf Verlangen über alle für die Verschmelzung
    wesentlichen Angelegenheiten; § 118 Abs 3 gilt sinngemäß (erheblicher Nachteil oder Strafbarkeit: `ausgeschlossen`, gerechnet wie `AktG.AblaufStimmrecht.auskunft118`). Ohne Verlangen, außerhalb der
    Versammlung oder zu nicht Wesentlichem sagt Satz 1 nichts.
    * @key 10002070/p221a/abs6/satz1
    * @key 10002070/p221a/abs6/satz2 -/
def auskunft221a (tag : Datum) (verlangt inDerHauptversammlung : Bool) (wesentlich erheblicherNachteil strafbar : Wertung) : Option Ausgang :=
  if !(verlangt && inDerHauptversammlung) || wesentlich = .nein then giltAb ab221a tag .nichtGeregelt
  else (AustrianLawLean.AktG.AblaufStimmrecht.auskunft118 tag .angelegenheitDerGesellschaft false wesentlich erheblicherNachteil strafbar none false 0).bind (giltAb ab221a tag)

/-! ## Form (§ 222) -/

/-- Die Form des Verschmelzungsvertrags. -/
inductive Form222 where
  | notariatsakt
  /-- Nur eine notarielle Beglaubigung oder eine andere Beurkundung. -/
  | nurBeglaubigt
  | keine
  deriving DecidableEq, Repr

/-- **§ 222 (OGH RS0129327, § 225a Abs 3 Z 4):** Genügt die Form? Nur der Notariatsakt; die Eintragung heilt den Mangel. Rechnet wie `formVertrag96`.
    * @key 10002070/p222/t1 -/
def form222 (tag : Datum) (f : Form222) (eingetragen : Bool) : Option Ausgang :=
  giltAb ab222 tag (AustrianLawLean.GmbHG.Verschmelzung96.formVertrag96 (decide (f = .notariatsakt)) eingetragen)

/-! ## Sätze -/

/-- **§ 221:** Jede Gesellschaft stimmt zu; 75 von 100 genügen, 74 nicht; die Satzung mit 80 Prozent verlangt mehr, eine mit 50 Prozent senkt das gesetzliche Mindestmaß von drei Vierteln nicht; zwei Gattungen: verfehlt eine die drei Viertel, scheitert der Beschluss. -/
theorem beschluss221_beispiele :
    wirksam221 ⟨2026, 12, 25⟩ [.ja, .ja] = some .nichtGeregelt ∧ wirksam221 ⟨2026, 12, 25⟩ [.ja, .nein] = some .ausgeschlossen ∧
    wirksam221 ⟨2026, 12, 25⟩ [.ja, .offen] = some .offen ∧ wirksam221 ⟨2026, 12, 25⟩ [.ja] = none ∧
    beschluss221 ⟨2026, 12, 25⟩ 75 100 75 .ja .ja = some .besteht ∧ beschluss221 ⟨2026, 12, 25⟩ 74 100 75 .ja .ja = some .ausgeschlossen ∧
    beschluss221 ⟨2026, 12, 25⟩ 75 100 80 .ja .ja = some .ausgeschlossen ∧ beschluss221 ⟨2026, 12, 25⟩ 80 100 80 .ja .nein = some .ausgeschlossen ∧
    beschluss221 ⟨2026, 12, 25⟩ 80 100 75 .ja .offen = some .offen ∧
    beschluss221 ⟨2026, 12, 25⟩ 60 100 50 .ja .ja = some .ausgeschlossen ∧
    beschlussMitGattungen221 ⟨2026, 12, 25⟩ 100 140 75 .ja .ja [(80, 100), (20, 40)] = some .ausgeschlossen ∧
    beschlussMitGattungen221 ⟨2026, 12, 25⟩ 110 140 75 .ja .ja [(80, 100), (30, 40)] = some .besteht ∧
    beschlussMitGattungen221 ⟨2026, 12, 25⟩ 80 100 75 .ja .ja [(80, 100)] = some .besteht ∧
    niederschrift221 ⟨2026, 12, 25⟩ false true = some .nichtGeregelt ∧ niederschrift221 ⟨2026, 12, 25⟩ false false = some .ausgeschlossen := by decide

/-- **§ 221 Abs 2:** Ohne einfache Stimmenmehrheit kein Beschluss, offen bleibt offen; mehr Zustimmung als vertretenes Kapital ist keine Frage. -/
theorem stimmenmehrheit221_beispiele :
    beschluss221 ⟨2026, 12, 25⟩ 100 100 75 .ja .ja = some .besteht ∧ beschlussMitGattungen221 ⟨2026, 12, 25⟩ 100 100 75 .ja .ja [(60, 60), (40, 40)] = some .besteht ∧
    beschluss221 ⟨2026, 12, 25⟩ 90 100 75 .nein .ja = some .ausgeschlossen ∧ beschluss221 ⟨2026, 12, 25⟩ 90 100 75 .offen .ja = some .offen ∧
    beschluss221 ⟨2026, 12, 25⟩ 101 100 75 .ja .ja = none ∧ beschluss221 ⟨2026, 12, 25⟩ 80 100 120 .ja .ja = some .offen ∧ beschluss221 ⟨2026, 12, 25⟩ 74 100 120 .nein .ja = some .ausgeschlossen ∧
    beschlussMitGattungen221 ⟨2026, 12, 25⟩ 90 100 120 .ja .ja [(60, 60), (40, 40)] = some .offen ∧
    beschlussMitGattungen221 ⟨2026, 12, 25⟩ 90 100 120 .nein .ja [(60, 60), (40, 40)] = some .ausgeschlossen ∧ beschluss221 ⟨2026, 12, 25⟩ 74 100 0 .ja .ja = some .ausgeschlossen ∧ beschluss221 ⟨2026, 12, 25⟩ 799 1000 80 .ja .ja = some .ausgeschlossen ∧ beschluss221 ⟨2026, 12, 25⟩ 800 1000 80 .ja .ja = some .besteht ∧ beschlussMitGattungen221 ⟨2026, 12, 25⟩ 90 100 75 .ja .ja [(101, 100), (50, 50)] = none := by decide

/-- **§ 221a Abs 1 und 1a:** Versammlung am 15. April 2026: letzter Tag 15. März, ein Sonntag: bis Freitag, 13. März, gewahrt, am 16. März nicht, dazwischen offen. Ohne Aufsichtsratsprüfung oder Rechtshinweis nicht. -/
theorem vorbereitung221a_beispiele :
    bekanntmachung221a argKalender (kt 2026 4 15) (.ediktsdatei (kt 2026 3 13)) true = some .nichtGeregelt ∧
    bekanntmachung221a argKalender (kt 2026 4 15) (.ediktsdatei (kt 2026 3 15)) true = some .offen ∧
    bekanntmachung221a argKalender (kt 2026 4 15) (.ediktsdatei (kt 2026 3 16)) true = some .ausgeschlossen ∧
    bekanntmachung221a argKalender (kt 2026 4 15) (.gericht (kt 2026 3 2) (kt 2026 3 10) true) true = some .nichtGeregelt ∧
    bekanntmachung221a argKalender (kt 2026 4 15) (.gericht (kt 2026 3 2) (kt 2026 3 20) true) true = some .ausgeschlossen ∧
    bekanntmachung221a argKalender (kt 2026 4 15) (.gericht (kt 2026 3 2) (kt 2026 3 10) false) true = some .ausgeschlossen ∧
    bekanntmachung221a argKalender (kt 2026 4 15) (.ediktsdatei (kt 2026 3 2)) false = some .ausgeschlossen ∧
    bereitstellung221a argKalender (kt 2026 4 15) (kt 2026 3 13) = some .nichtGeregelt ∧
    bereitstellung221a argKalender (kt 2026 4 15) (kt 2026 3 17) = some .ausgeschlossen := by decide +kernel

/-- **§ 221a Abs 2 und 4:** Abschluss am 31. August 2026: Geschäftsjahresende 28. Februar 2026 noch nicht zu alt, 27. Februar schon; der Halbjahresbericht ersetzt die Zwischenbilanz. Abschluss am 10. Februar 2026:
    Stichtag der Zwischenbilanz frühestens 1. November 2025. -/
theorem unterlagen221a_beispiele :
    zwischenbilanzNoetig221a (kt 2026 2 28) (kt 2026 8 31) false = some false ∧ zwischenbilanzNoetig221a (kt 2026 2 27) (kt 2026 8 31) false = some true ∧
    zwischenbilanzNoetig221a (kt 2026 2 27) (kt 2026 8 31) true = some false ∧
    stichtagZwischenbilanz221a (kt 2026 2 10) (kt 2025 11 1) = some .nichtGeregelt ∧ stichtagZwischenbilanz221a (kt 2026 2 10) (kt 2025 10 31) = some .ausgeschlossen ∧
    unterlagen221a ⟨2026, 12, 25⟩ false false true false false true true true = some [.vertrag, .jahresabschluesseUndLageberichte, .verschmelzungsberichte, .pruefungsberichte, .aufsichtsratsberichte] ∧
    unterlagen221a ⟨2026, 12, 25⟩ true true true true false false false false = some [.vertrag, .jahresabschluesseUndLageberichte, .corporateGovernanceBerichte, .schlussbilanz, .zwischenbilanz] ∧
    unterlagen221a ⟨2026, 12, 25⟩ false true false true true false false false = some [.vertrag, .jahresabschluesseUndLageberichte, .halbjahresfinanzbericht] ∧
    unterlagen221a ⟨2018, 1, 2⟩ false false false false false false false false = none := by decide +kernel

/-- **§ 221a Abs 5 und 6:** Unterrichtung bei wesentlicher Änderung zwischen Aufstellung (1. März) und Beschluss (15. April); vor der Aufstellung nicht; ein anderes Umtauschverhältnis genügt. -/
theorem unterrichtung221a_beispiele :
    unterrichtung221a (kt 2026 3 1) (kt 2026 3 20) (kt 2026 4 15) .ja .nein = some .besteht ∧
    unterrichtung221a (kt 2026 3 1) (kt 2026 3 20) (kt 2026 4 15) .nein .ja = some .besteht ∧
    unterrichtung221a (kt 2026 3 1) (kt 2026 3 20) (kt 2026 4 15) .nein .nein = some .nichtGeregelt ∧
    unterrichtung221a (kt 2026 3 1) (kt 2026 2 20) (kt 2026 4 15) .ja .ja = some .nichtGeregelt ∧
    unterrichtung221a (kt 2026 3 1) (kt 2026 4 16) (kt 2026 4 15) .ja .ja = some .nichtGeregelt ∧
    inDerVersammlung221a ⟨2026, 12, 25⟩ true false = some .ausgeschlossen ∧ inDerVersammlung221a ⟨2026, 12, 25⟩ true true = some .nichtGeregelt ∧
    auskunft221a ⟨2026, 12, 25⟩ true true .ja .nein .nein = some .besteht ∧ auskunft221a ⟨2026, 12, 25⟩ false true .ja .nein .nein = some .nichtGeregelt ∧
    auskunft221a ⟨2026, 12, 25⟩ true false .ja .nein .nein = some .nichtGeregelt := by decide +kernel

/-- **§ 221a Abs 5 Satz 4 und Abs 6:** Unterrichten muss der Vorstand der Gesellschaft, bei der sich die Lage geändert hat; die Auskunft darf wegen Nachteil oder Strafbarkeit verweigert werden. -/
theorem auskunft221a_beispiele :
    vorstaendeUnterrichten221a (kt 2026 3 1) (kt 2026 3 20) (kt 2026 4 15) .ja .nein true = some .besteht ∧
    vorstaendeUnterrichten221a (kt 2026 3 1) (kt 2026 3 20) (kt 2026 4 15) .ja .nein false = some .nichtGeregelt ∧
    vorstaendeUnterrichten221a (kt 2026 3 1) (kt 2026 2 20) (kt 2026 4 15) .ja .ja true = some .nichtGeregelt ∧
    auskunft221a ⟨2026, 12, 25⟩ true true .ja .ja .nein = some .ausgeschlossen ∧ auskunft221a ⟨2026, 12, 25⟩ true true .ja .nein .ja = some .ausgeschlossen ∧
    auskunft221a ⟨2026, 12, 25⟩ true true .ja .offen .nein = some .offen ∧ auskunft221a ⟨2026, 12, 25⟩ true true .offen .nein .nein = some .offen ∧
    auskunft221a ⟨2026, 12, 25⟩ true true .nein .nein .nein = some .nichtGeregelt := by decide +kernel

/-- **§ 222:** Nur der Notariatsakt genügt; die Eintragung heilt. -/
theorem form222_beispiele :
    form222 ⟨2026, 12, 25⟩ .notariatsakt false = some .nichtGeregelt ∧ form222 ⟨2026, 12, 25⟩ .nurBeglaubigt false = some .ausgeschlossen ∧
    form222 ⟨2026, 12, 25⟩ .keine false = some .ausgeschlossen ∧ form222 ⟨2026, 12, 25⟩ .keine true = some .nichtGeregelt ∧
    form222 ⟨1996, 6, 30⟩ .keine false = none := by decide

/-- **Fassungsgrenzen (§§ 221 bis 222):** Am Tag vor dem Beginn der Fassung keine Antwort, am ersten Tag eine. -/
theorem fassung221_grenzen :
    wirksam221 ⟨2009, 7, 31⟩ [.ja, .ja] = none ∧ wirksam221 ⟨2009, 8, 1⟩ [.ja, .ja] = some .nichtGeregelt ∧
    beschluss221 ⟨2009, 7, 31⟩ 75 100 75 .ja .ja = none ∧ beschluss221 ⟨2009, 8, 1⟩ 75 100 75 .ja .ja = some .besteht ∧
    niederschrift221 ⟨2009, 7, 31⟩ true true = none ∧ niederschrift221 ⟨2009, 8, 1⟩ true true = some .nichtGeregelt ∧
    bekanntmachung221a argKalender (kt 2018 1 2) (.ediktsdatei (kt 2017 11 1)) true = none ∧
    (bekanntmachung221a argKalender (kt 2018 1 3) (.ediktsdatei (kt 2017 11 1)) true).isSome ∧
    bereitstellung221a argKalender (kt 2018 1 2) (kt 2017 11 1) = none ∧ (bereitstellung221a argKalender (kt 2018 1 3) (kt 2017 11 1)).isSome ∧
    stichtagZwischenbilanz221a (kt 2018 1 2) (kt 2017 11 1) = none ∧ (stichtagZwischenbilanz221a (kt 2018 1 3) (kt 2017 11 1)).isSome ∧
    zwischenbilanzNoetig221a (kt 2017 1 1) (kt 2018 1 2) false = none ∧ (zwischenbilanzNoetig221a (kt 2017 1 1) (kt 2018 1 3) false).isSome ∧
    unterlagen221a ⟨2018, 1, 3⟩ false false false false false false false false ≠ none ∧
    inDerVersammlung221a ⟨2018, 1, 2⟩ true true = none ∧ inDerVersammlung221a ⟨2018, 1, 3⟩ true true = some .nichtGeregelt ∧
    unterrichtung221a (kt 2017 12 1) (kt 2017 12 2) (kt 2018 1 2) .ja .ja = none ∧ unterrichtung221a (kt 2017 12 1) (kt 2017 12 2) (kt 2018 1 3) .ja .ja = some .besteht ∧
    auskunft221a ⟨2018, 1, 2⟩ true true .ja .nein .nein = none ∧ auskunft221a ⟨2018, 1, 2⟩ false false .nein .nein .nein = none ∧ auskunft221a ⟨2018, 1, 3⟩ true true .ja .nein .nein = some .besteht ∧
    form222 ⟨1996, 7, 1⟩ .notariatsakt false = some .nichtGeregelt := by decide +kernel

/-- **§ 221 Abs 3 und § 221a Abs 5:** Eine einzige Gattung braucht keinen Sonderbeschluss; zwei brauchen ihn auch dann, wenn die Hauptversammlung zustimmt; die Grenztage der Unterrichtung zählen mit. -/
theorem gattungen221_randfaelle :
    beschlussMitGattungen221 ⟨2026, 12, 25⟩ 110 140 75 .ja .ja [(0, 100)] = some .besteht ∧
    beschlussMitGattungen221 ⟨2026, 12, 25⟩ 110 140 75 .ja .ja [(80, 100), (20, 40)] = some .ausgeschlossen ∧
    unterrichtung221a (kt 2026 3 1) (kt 2026 3 1) (kt 2026 4 15) .ja .nein = some .besteht ∧
    unterrichtung221a (kt 2026 3 1) (kt 2026 4 15) (kt 2026 4 15) .ja .nein = some .besteht := by decide +kernel

end AustrianLawLean.AktG.HauptversammlungVerschmelzung221
