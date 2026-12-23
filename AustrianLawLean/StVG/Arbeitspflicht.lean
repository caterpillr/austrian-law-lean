import AustrianLawLean.StVG.PflichtenGefangener
import AustrianLawLean.StVG.Arbeitsverguetung

/-!
# Strafvollzug: Arbeitspflicht, Zuweisung, Berufsausbildung und Arbeitszeit (§§ 44 bis 50 StVG)

Fassung: RIS, geltende Fassung am 23. Dezember 2026, CC BY 4.0. Strafvollzugsgesetz (StVG), Gesetzesnummer `10002135`: § 44 (`NOR12028203`), § 45 (`NOR12028204`), § 46 (`NOR12037097`), § 47 (`NOR12028206`), § 48 (`NOR40007683`), § 49 (`NOR12037099`), § 50 (`NOR12028209`).
Als frühere Fassungen gelesen (historisch): § 48 `NOR12037098`.
**Ab wann:** §§ 44, 45, 47 und 50 im heutigen Wortlaut seit 1970 (ihre Funktionen haben keinen Stichtag), §§ 46 und 49 und § 48 Abs 1 und 2 seit 1. Jänner 1994 (Stichtag der Funktionen, davor keine Antwort), § 48 Abs 3 seit 1. Juni 2000. Die Vergütung für Lehrgänge rechnet mit den Beträgen seit 1. Juli 2026.

Zitate:
* **§ 44 StVG:**
  * § 44 Abs 1: „Jeder arbeitsfähige Strafgefangene ist verpflichtet, Arbeit zu leisten.“
  * § 44 Abs 2 Satz 1: „Zur Arbeit verpflichtete Strafgefangene haben die Arbeiten zu verrichten, die ihnen zugewiesen werden.“
  * § 44 Abs 2 Satz 2: „Zu Arbeiten, die für die Strafgefangenen mit einer Lebensgefahr oder Gefahr schweren Schadens an ihrer Gesundheit verbunden sind, dürfen sie nicht herangezogen werden.“
* **§ 45 StVG:**
  * § 45 Abs 1: „Es ist Vorsorge dafür zu treffen, daß jeder Strafgefangene nützliche Arbeit verrichten kann.“
  * § 45 Abs 2 Satz 1: „Alle im Betrieb der Anstalten zum Vollzug von Freiheitsstrafen anfallenden Arbeiten, die durch Strafgefangene verrichtet werden können, sind durch Strafgefangene zu besorgen.“
  * § 45 Abs 2 Satz 2: „Im übrigen sind die Strafgefangenen mit sonstigen Arbeiten für die öffentliche Verwaltung, mit gemeinnützigen Arbeiten oder mit der Erzeugung von Gegenständen zum Vertrieb sowie mit Arbeiten für Unternehmen der gewerblichen Wirtschaft oder für andere private Auftraggeber zu beschäftigen.“
* **§ 46 StVG:**
  * § 46 Abs 1: „Die Preise der von den Strafgefangenen erzeugten Gegenstände sind den für Gegenstände gleicher Art und Güte üblichen Preisen anzugleichen, die für die Arbeit Strafgefangener an die Anstalt zu zahlende Vergütung den für Arbeiten gleicher Art und Güte üblichen Löhnen.“
  * § 46 Abs 2 Satz 1: „Betriebe, die der Erzeugung von Gegenständen zum Vertrieb dienen oder in denen Arbeiten für Unternehmen der gewerblichen Wirtschaft erbracht werden, sind in den Anstalten zum Vollzug von Freiheitsstrafen nur soweit einzurichten, als dies volkswirtschaftlich gerechtfertigt ist.“
  * § 46 Abs 2 Satz 2: „Der Anstaltsleiter hat vor der Errichtung jedes solchen Betriebes eine Stellungnahme des Landesarbeitsamtes des Bundeslandes einzuholen, in dem die Anstalt gelegen ist.“
  * § 46 Abs 3: „Die Anstalten zum Vollzug von Freiheitsstrafen dürfen Verträge über Gefangenenarbeit für Unternehmen der gewerblichen Wirtschaft abschließen.“
  * § 46 Abs 4: „Beim Vertrieb von Gegenständen an Justizbedienstete und bei Arbeiten für diese Bediensteten sind die Preise und Vergütungen unter Berücksichtigung des Entfalles an Werbungs- und Verkaufskosten und der Verringerung des Unternehmerrisikos zu bemessen.“
* **§ 47 StVG:**
  * § 47 Abs 1 Satz 1: „Bei der Zuweisung der Arbeit ist auf den Gesundheitszustand, das Alter, die Kenntnisse und Fähigkeiten des Strafgefangenen, die Dauer der Strafe, das Verhalten des Strafgefangenen im Vollzuge und sein Fortkommen nach der Entlassung, endlich auch auf seine Neigungen angemessene Rücksicht zu nehmen.“
  * § 47 Abs 1 Satz 2: „Die Art der Beschäftigung darf nur geändert werden, wenn es zur sparsamen, wirtschaftlichen und zweckmäßigen Führung der Anstalt geboten ist.“
  * § 47 Abs 2: „Zu Hausarbeiten sind Strafgefangene heranzuziehen, die sich gut führen und von denen ein Mißbrauch dieser Stellung nicht zu befürchten ist.“
  * § 47 Abs 3: „Arbeiten, die Einblick in die persönlichen Verhältnisse anderer Personen oder in Personal-, Gerichts- oder Verwaltungsakten ermöglichen, dürfen Strafgefangenen nicht übertragen werden.“
  * § 47 Abs 4: „Zur Arbeit außerhalb einer Anstalt dürfen nur Strafgefangene herangezogen werden, von denen ein Mißbrauch der mit der Außenarbeit verbundenen Lockerung des Vollzuges nicht zu befürchten ist.“
* **§ 48 StVG:**
  * § 48 Abs 1 Satz 1: „Strafgefangene, die keinen Beruf erlernt haben oder im erlernten Beruf nicht beschäftigt werden können, sind in einem ihren Kenntnissen, Fähigkeiten und womöglich auch ihren Neigungen entsprechenden Beruf auszubilden, wenn und soweit dies unter Berücksichtigung der Möglichkeit einer Strafvollzugsortsänderung (§ 10) mit den Einrichtungen der in Betracht kommenden Anstalten innerhalb der Strafzeit möglich ist.“
  * § 48 Abs 1 Satz 2: „Zeugnisse über eine Berufsausbildung sind so auszufertigen, daß nicht erkennbar ist, daß die Prüfung oder Ausbildung im Strafvollzug stattgefunden hat.“
  * § 48 Abs 2 Satz 1: „Lehrgänge zur Berufsausbildung und -fortbildung dürfen auch in der zur Verrichtung von Arbeiten bestimmten Zeit abgehalten werden.“
  * § 48 Abs 2 Satz 2: „An solchen Lehrgängen außerhalb einer Anstalt teilzunehmen, darf nur Strafgefangenen gestattet werden, von denen ein Mißbrauch nicht zu befürchten ist.“
  * § 48 Abs 2 Satz 3: „Strafgefangene, die an Lehrgängen zur Berufsausbildung und -fortbildung teilnehmen, haben für die damit zugebrachte Zeit eine Arbeitsvergütung in der Höhe der mittleren (dritten) Vergütungsstufe zu erhalten.“
  * § 48 Abs 3: „Strafgefangenen, die arbeitstherapeutisch beschäftigt werden, ist monatlich im Nachhinein ein Betrag von acht vH der niedrigsten Arbeitsvergütung als Hausgeld gutzuschreiben.“
* **§ 49 StVG:**
  * § 49 Abs 1: „Die Arbeitsbetriebe sind zeitgemäß einzurichten.“
  * § 49 Abs 2: „Arbeiten mit stärkerer Staubentwicklung dürfen in Schlafräumen nicht verrichtet werden, andere Arbeiten nur, wenn davon keine gesundheitliche Gefährdung der Strafgefangenen zu besorgen ist.“
  * § 49 Abs 3: „Für die von den Strafgefangenen zu benützenden Arbeitseinrichtungen und zu verrichtenden Arbeitsvorgänge gelten die allgemeinen Vorschriften zum Schutz des Lebens, der Gesundheit und der körperlichen Sicherheit der Arbeitnehmer sinngemäß, soweit sich nicht aus diesen Vorschriften oder aus den Bestimmungen dieses Bundesgesetzes etwas anderes ergibt.“
* **§ 50 StVG:**
  * § 50 Abs 1 Satz 1: „Das Ausmaß der Arbeitszeit ist den in der gewerblichen Wirtschaft üblichen Verhältnissen, soweit es sich aber um land- und forstwirtschaftliche Arbeiten handelt, den in der Land- und Forstwirtschaft üblichen Verhältnissen möglichst anzugleichen.“
  * § 50 Abs 1 Satz 2: „Das Ausmaß der gesetzlich zulässigen Höchstarbeitszeit darf jedoch unbeschadet des im § 61 genannten Rechtes nicht überschritten werden.“
  * § 50 Abs 2: „Soweit es die Art der Arbeit zuläßt, hat der Anstaltsleiter unter Berücksichtigung der mittleren Leistung eines freien Arbeiters und der Arbeitsbedingungen in der Anstalt die Arbeitsleistung festzusetzen, die von einem Strafgefangenen an einem Arbeitstag zu erbringen ist.“
  * § 50 Abs 3 Satz 1: „An Sonntagen und an den gesetzlichen Feiertagen hat die Arbeit zu ruhen, soweit sie nicht für die Anstaltswirtschaft oder für sonstige Fälle unaufschiebbaren Bedarfes der Anstalt oder deshalb notwendig ist, weil die Arbeit ihrer Art nach keine Unterbrechung duldet.“
  * § 50 Abs 3 Satz 2: „Mit der gleichen Einschränkung dürfen Strafgefangene auch zu anderen Zeiten, für die nach ihrem Glaubensbekenntnis Arbeitsruhe geboten ist, nicht beschäftigt werden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 23. Dezember 2026 unter der Norm: Justiz (erste 30 Rechtssätze je Paragraph), VwGH und VfGH (je bis 50 Rechtssätze). Nur Rechtssätze, keine Volltextsuche in Entscheidungstexten. Eingeordnet sind die unten genannten Rechtssätze; die übrigen Treffer sind nicht einzeln eingeordnet. Trefferzahlen: Justiz § 44 2, § 49 1; VwGH § 44 6, § 45 1, § 47 5, § 48 7, § 50 1; VfGH § 44 2.

* **§ 44, VwGH 2006/06/0179:** Die §§ 44 ff gelten auch im Freigang; die Arbeitspflicht besteht und die Anordnung ist zu befolgen.
* **§ 44, OGH RS0104343:** Ein Dritter, dem Gefangene zur Arbeit zugewiesen werden, ist Organ im Sinn des Amtshaftungsgesetzes (nicht modelliert).
* **§ 47, VwGH 2006/06/0175:** Kein Recht auf ein bestimmtes Ausmaß der Arbeitsleistung.
* **§ 48 Abs 1, VwGH 97/20/0151:** »Durch § 48 Abs 1 und Abs 2 StVG iVm § 120 Abs 1 StVG wird dem Strafgefangenen ein subjektiv-öffentliches Recht auf Berufsausbildung und Berufsfortbildung eingeräumt«.
* **§ 48 Abs 2, VwGH 90/18/0171:** Die Vergütung gilt nur für Lehrgänge, die die Anstalt abhält; Fernlehrgänge sind Freizeit (§ 57).
* **§ 49, OGH RS0049813:** »dass Schutzvorkehrungen in Betrieben, in denen Strafgefangene tätig sind, jedenfalls jenem Standard zu entsprechen haben, wie er sonst von privaten Unternehmern zu gewährleisten ist.«

## Spannungen

**Wortlautfragen:**
* § 46 Abs 2 Satz 2 nennt noch das ‚Landesarbeitsamt‘; welche Stelle heute gemeint ist, wurde nicht geprüft.
* § 48 Abs 3 nennt ‚acht vH der niedrigsten Arbeitsvergütung‘ ohne Stunden- oder Monatsbezug.

## Befunde

* **Lebensgefahr oder schwere Gesundheitsgefahr beendet die Pflicht zur Arbeit (`stvgArbeitspflichtGrenzen`).**
* **Sonn- und Feiertagsarbeit nur aus drei Gründen (`stvgArbeitszeitGrenzen`).**

**Annahmen:** Die Höchstarbeitszeit ist Eingabe (Verweis auf die allgemeinen Vorschriften). Bei § 48 Abs 3 ist der Bezugsbetrag Eingabe und das Ergebnis auf den Cent abgerundet, wie bei § 54 Abs 3 in `StVG.Arbeitsverguetung` (Lesart: das Gesetz regelt die Rundung nicht).

## Nicht modelliert

* Arbeitnehmerschutzvorschriften (§ 49 Abs 3) und das Arbeitszeitrecht (§ 50 Abs 1).
* Die Arbeitslosenversicherung der Gefangenen (`AlVG.Strafgefangene66a`).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 44 bis 50 StVG (Arbeitspflicht und Grenzen, Zuweisung, Hausarbeit, Ausbildung, Arbeitszeit, Sonn- und Feiertage), OGH RS0049813 | `stvgArbeitspflichtGrenzen`, `stvgArbeitszuweisungGrenzen`, `stvgLehrgangUndTherapie`, `stvgArbeitszeitGrenzen`

namespace AustrianLawLean.StVG.Arbeitspflicht

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.StVG.PflichtenGefangener (Folge seit)
open AustrianLawLean.StVG.Arbeitsverguetung (verguetungCent)

/-- Ältester gelesener Stand der §§ 46, 49 und 48 Abs 1 und 2 (1. Jänner 1994). -/
def standP46 : Datum := ⟨1994, 1, 1⟩
/-- Ältester gelesener Stand des § 48 Abs 3 und der Vergütungsbeträge. -/
def standP48Abs3 : Datum := ⟨2000, 6, 1⟩
def standLehrgang : Datum := ⟨2026, 7, 1⟩

/-! ## §§ 44 und 45: Pflicht und Beschaffung -/

/-- § 44 Abs 1: Arbeitspflicht jedes arbeitsfähigen Strafgefangenen.
@key p44/abs1 -/
def arbeitspflichtig (strafgefangener : Bool) (arbeitsfaehig : Wertung) : Folge :=
  Folge.wenn (Wertung.und (Wertung.ofBool strafgefangener) arbeitsfaehig)

/-- § 44 Abs 2: Zugewiesene Arbeit ist zu verrichten; zu Arbeiten mit Lebensgefahr oder Gefahr schweren Gesundheitsschadens darf nicht herangezogen werden.
@key p44/abs2/satz1
@key p44/abs2/satz2 -/
def zugewieseneArbeitZuVerrichten (zurArbeitVerpflichtet zugewiesen : Bool) (lebensgefahr gefahrSchwererSchaden : Wertung) : Folge :=
  Folge.wenn (Wertung.und (Wertung.ofBool (zurArbeitVerpflichtet && zugewiesen)) (Wertung.nicht (Wertung.oder lebensgefahr gefahrSchwererSchaden)))

/-- § 45 Abs 2 Satz 1: Alle im Anstaltsbetrieb anfallenden Arbeiten, die Gefangene verrichten können, sind durch sie zu besorgen.
@key p45/abs2/satz1
@nicht-modelliert p45/abs1: Vorsorgeauftrag -/
def anstaltsarbeitDurchGefangene (faelltImBetriebAn : Bool) (durchGefangeneVerrichtbar : Wertung) : Folge :=
  Folge.wenn (Wertung.und (Wertung.ofBool faelltImBetriebAn) durchGefangeneVerrichtbar)

/-- Art der Arbeit. -/
inductive Arbeitsart where
  | anstaltsbetrieb
  | oeffentlicheVerwaltung
  | gemeinnuetzig
  | erzeugungZumVertrieb
  | gewerblicheWirtschaft
  | privaterAuftraggeber
  | andere
  deriving DecidableEq, Repr

/-- § 45 Abs 2 Satz 2: Gehört die Arbeit zu den dort bezeichneten sonstigen Arbeiten (auch Bezugspunkt des § 61)?
@key p45/abs2/satz2 -/
def artNachP45Abs2Satz2 : Arbeitsart → Bool
  | .anstaltsbetrieb => false
  | .andere => false
  | _ => true

/-! ## § 46: Volkswirtschaft -/

/-- § 46 Abs 2 Satz 1: Betriebe zur Erzeugung zum Vertrieb oder für die gewerbliche Wirtschaft sind nur einzurichten, soweit volkswirtschaftlich gerechtfertigt.
@key p46/abs2/satz1
@nicht-modelliert p46/abs1: Zielvorgabe zur Angleichung von Preisen und Vergütungen
@nicht-modelliert p46/abs2/satz2: Stellungnahmepflicht vor der Errichtung; der Wortlaut nennt noch das ‚Landesarbeitsamt‘
@nicht-modelliert p46/abs3: Ermächtigung zu Verträgen über Gefangenenarbeit
@nicht-modelliert p46/abs4: Bemessungsmaßstab für Preise an Justizbedienstete -/
def betriebEinzurichten (tag : Datum) (dientVertriebOderGewerblicherArbeit : Bool) (volkswirtschaftlichGerechtfertigt : Wertung) : Option Folge :=
  if !seit standP46 tag then none
  else some <| if dientVertriebOderGewerblicherArbeit then Folge.nurWenn volkswirtschaftlichGerechtfertigt else .nichtGeregelt

/-! ## § 47: Zuweisung -/

/-- § 47 Abs 1 Satz 2: Die Art der Beschäftigung darf nur geändert werden, wenn es zur sparsamen, wirtschaftlichen und zweckmäßigen Führung der Anstalt geboten ist.
@key p47/abs1/satz2
@nicht-modelliert p47/abs1/satz1: angemessene Rücksicht auf Person und Umstände, Abwägung ohne Schwelle -/
def artDerBeschaeftigungAendern (zurFuehrungGeboten : Wertung) : Folge := Folge.nurWenn zurFuehrungGeboten

/-- § 47 Abs 2: Zu Hausarbeiten sind Strafgefangene heranzuziehen, die sich gut führen und von denen kein Mißbrauch dieser Stellung zu befürchten ist. Der Satz enthält kein ‚nur‘: Wo die Merkmale fehlen, sagt er nichts (auch § 44 und § 47 Abs 1 enthalten keine Auffangregel dafür). Ob eine bestimmte Hausarbeit zugewiesen werden darf, hängt außerdem von § 44 Abs 2 und § 47 Abs 3 ab.
@key p47/abs2 -/
def hausarbeit (fuehrtSichGut missbrauchZuBefuerchten : Wertung) : Folge :=
  match Wertung.und fuehrtSichGut (Wertung.nicht missbrauchZuBefuerchten) with
  | .ja => .besteht
  | .nein => .nichtGeregelt
  | .offen => .offen

/-- § 47 Abs 3: Arbeiten mit Einblick in persönliche Verhältnisse anderer oder in Personal-, Gerichts- oder Verwaltungsakten dürfen nicht übertragen werden.
@key p47/abs3 -/
def vertraulicheArbeitUebertragbar (einblickInPersoenlicheVerhaeltnisseAnderer einblickInAkten : Bool) : Folge :=
  if einblickInPersoenlicheVerhaeltnisseAnderer || einblickInAkten then .ausgeschlossen else .nichtGeregelt

/-- § 47 Abs 4: Zur Außenarbeit nur, wenn kein Mißbrauch der damit verbundenen Lockerung zu befürchten ist (Aufsicht regelt `StVG.Verguenstigungen.aussenarbeitZulaessig`).
@key p47/abs4 -/
def aussenarbeitHeranziehen (missbrauchZuBefuerchten : Wertung) : Folge := Folge.nurWenn (Wertung.nicht missbrauchZuBefuerchten)

/-! ## § 48: Berufsausbildung -/

/-- § 48 Abs 1 Satz 1: Auszubilden, wer keinen Beruf erlernt hat oder im erlernten nicht beschäftigt werden kann, wenn und soweit dies innerhalb der Strafzeit möglich ist (VwGH 97/20/0151: subjektives Recht).
@key p48/abs1/satz1
@nicht-modelliert p48/abs1/satz2: Gestaltung der Zeugnisse, Pflicht ohne Voraussetzung
@nicht-modelliert p48/abs2/satz1: Ermächtigung, Lehrgänge während der Arbeitszeit abzuhalten -/
def berufsausbildungPflicht (tag : Datum) (keinBerufErlernt erlerntNichtBeschaeftigbar innerhalbDerStrafzeitMoeglich : Wertung) : Option Folge :=
  if !seit standP46 tag then none
  else some (Folge.wenn (Wertung.und (Wertung.oder keinBerufErlernt erlerntNichtBeschaeftigbar) innerhalbDerStrafzeitMoeglich))

/-- § 48 Abs 2 Satz 2: Teilnahme an Lehrgängen außerhalb der Anstalt nur ohne Mißbrauchsbefürchtung.
@key p48/abs2/satz2 -/
def lehrgangAusserhalbGestatten (tag : Datum) (missbrauchZuBefuerchten : Wertung) : Option Folge :=
  if !seit standP46 tag then none
  else some (Folge.nurWenn (Wertung.nicht missbrauchZuBefuerchten))

/-- Ergebnis für die Zeit eines Lehrgangs. -/
inductive Lehrgangsverguetung where
  /-- Kein Lehrgang der Anstalt: dieser Satz gibt keine Vergütung (VwGH 90/18/0171; Fernlehrgänge sind Freizeit). -/
  | nichtNachDiesemSatz
  /-- Vergütung in Cent. -/
  | betragCent (cent : Nat)
  deriving DecidableEq, Repr

/-- § 48 Abs 2 Satz 3: Vergütung für die Zeit eines Lehrganges: die mittlere (dritte) Stufe des § 52 (`StVG.Arbeitsverguetung`); nur für von der Anstalt durchgeführte Lehrgänge (VwGH 90/18/0171). `none`: Tag vor dem 1. Juli 2026, die Beträge sind dafür nicht gelesen.
@key p48/abs2/satz3 -/
def lehrgangVerguetungCent (tag : Datum) (vonDerAnstaltDurchgefuehrt : Bool) (minuten : Nat) : Option Lehrgangsverguetung :=
  if !seit standLehrgang tag then none
  else if !vonDerAnstaltDurchgefuehrt then some .nichtNachDiesemSatz
  else some (.betragCent (verguetungCent .handwerksgemaess minuten))

/-- § 48 Abs 3: Monatliches Hausgeld in Cent bei arbeitstherapeutischer Beschäftigung: acht vH der ‚niedrigsten Arbeitsvergütung‘ (Bezugsbetrag als Eingabe, da Stunden oder Monat offen), auf den Cent abgerundet wie beim § 54 Abs 3 in `StVG.Arbeitsverguetung`.
@key p48/abs3 -/
def arbeitstherapieHausgeldCent (tag : Datum) (niedrigsteArbeitsverguetungCent : Nat) : Option Nat :=
  if !seit standP48Abs3 tag then none
  else some (niedrigsteArbeitsverguetungCent * 8 / 100)

/-! ## § 49: Arbeitseinrichtungen -/

/-- § 49 Abs 2: In Schlafräumen keine Arbeiten mit stärkerer Staubentwicklung, andere nur ohne gesundheitliche Gefährdung.
@key p49/abs2
@nicht-modelliert p49/abs1: Auftrag zur zeitgemäßen Einrichtung der Betriebe
@nicht-modelliert p49/abs3: sinngemäßer Verweis auf das Arbeitnehmerschutzrecht (RS0049813) -/
def arbeitImSchlafraum (tag : Datum) (imSchlafraum staerkereStaubentwicklung : Bool) (gesundheitsgefaehrdungZuBesorgen : Wertung) : Option Folge :=
  if !seit standP46 tag then none
  else some <| if !imSchlafraum then .nichtGeregelt
    else if staerkereStaubentwicklung then .ausgeschlossen
    else Folge.nurWenn (Wertung.nicht gesundheitsgefaehrdungZuBesorgen)

/-! ## § 50: Arbeitszeit -/

/-- § 50 Abs 1 Satz 2: Die gesetzlich zulässige Höchstarbeitszeit (Verweis, als Eingabe) darf nicht überschritten werden; die Freizeitarbeit nach § 61 ist ausgenommen (‚unbeschadet‘).
@key p50/abs1/satz2
@nicht-modelliert p50/abs1/satz1: Angleichung an die üblichen Verhältnisse, Zielvorgabe
@nicht-modelliert p50/abs2: Festsetzung der Arbeitsleistung durch den Anstaltsleiter, Maßstab -/
def hoechstarbeitszeitEingehalten (stunden hoechststunden : Nat) (freizeitarbeitNachP61 : Bool) : Wertung :=
  if freizeitarbeitNachP61 then .offen else Wertung.ofBool (decide (stunden ≤ hoechststunden))

/-- Art des Tages oder der Zeit. -/
inductive Ruhezeit where
  | sonntagOderGesetzlicherFeiertag
  /-- Zeit, für die nach dem Glaubensbekenntnis Arbeitsruhe geboten ist. -/
  | religioeseRuhezeit
  | sonstige
  deriving DecidableEq, Repr

/-- § 50 Abs 3: An Sonn- und Feiertagen und religiösen Ruhezeiten ruht die Arbeit, soweit sie nicht für die Anstaltswirtschaft, sonst unaufschiebbaren Bedarf oder wegen nicht unterbrechbarer Art notwendig ist.
@key p50/abs3/satz1
@key p50/abs3/satz2 -/
def arbeitAnRuhezeit (r : Ruhezeit) (anstaltswirtschaftNotwendig unaufschiebbarerBedarf keineUnterbrechungMoeglich : Wertung) : Folge :=
  match r with
  | .sonstige => .nichtGeregelt
  | _ => Folge.nurWenn (Wertung.oder anstaltswirtschaftNotwendig (Wertung.oder unaufschiebbarerBedarf keineUnterbrechungMoeglich))

/-! ## Sätze -/

/-- §§ 44, 45: Arbeitsfähigkeit und Gefahr entscheiden. -/
theorem stvgArbeitspflichtGrenzen :
    arbeitspflichtig true .ja = .besteht ∧ arbeitspflichtig true .nein = .ausgeschlossen ∧ arbeitspflichtig false .ja = .ausgeschlossen
      ∧ arbeitspflichtig true .offen = .offen ∧ zugewieseneArbeitZuVerrichten true true .nein .nein = .besteht
      ∧ zugewieseneArbeitZuVerrichten true true .ja .nein = .ausgeschlossen ∧ zugewieseneArbeitZuVerrichten true true .nein .ja = .ausgeschlossen
      ∧ zugewieseneArbeitZuVerrichten false true .nein .nein = .ausgeschlossen ∧ zugewieseneArbeitZuVerrichten true false .nein .nein = .ausgeschlossen
      ∧ anstaltsarbeitDurchGefangene true .ja = .besteht ∧ anstaltsarbeitDurchGefangene false .ja = .ausgeschlossen
      ∧ [Arbeitsart.anstaltsbetrieb, .oeffentlicheVerwaltung, .gemeinnuetzig, .erzeugungZumVertrieb, .gewerblicheWirtschaft, .privaterAuftraggeber, .andere].map artNachP45Abs2Satz2
        = [false, true, true, true, true, true, false] := by decide

/-- §§ 46, 47, 49: Nur-Bedingungen und Verbote; Hausarbeit ohne Umkehrschluss. -/
theorem stvgArbeitszuweisungGrenzen :
    betriebEinzurichten ⟨2026, 11, 1⟩ true .nein = some .ausgeschlossen ∧ betriebEinzurichten ⟨2026, 11, 1⟩ true .ja = some .nichtAusgeschlossen
      ∧ betriebEinzurichten ⟨2026, 11, 1⟩ false .ja = some .nichtGeregelt
      ∧ artDerBeschaeftigungAendern .nein = .ausgeschlossen ∧ artDerBeschaeftigungAendern .ja = .nichtAusgeschlossen
      ∧ hausarbeit .ja .nein = .besteht ∧ hausarbeit .ja .ja = .nichtGeregelt ∧ hausarbeit .nein .nein = .nichtGeregelt
      ∧ hausarbeit .offen .nein = .offen
      ∧ vertraulicheArbeitUebertragbar true false = .ausgeschlossen ∧ vertraulicheArbeitUebertragbar false true = .ausgeschlossen
      ∧ vertraulicheArbeitUebertragbar false false = .nichtGeregelt
      ∧ aussenarbeitHeranziehen .ja = .ausgeschlossen ∧ lehrgangAusserhalbGestatten ⟨2026, 11, 1⟩ .nein = some .nichtAusgeschlossen
      ∧ arbeitImSchlafraum ⟨2026, 11, 1⟩ true true .nein = some .ausgeschlossen ∧ arbeitImSchlafraum ⟨2026, 11, 1⟩ true false .nein = some .nichtAusgeschlossen
      ∧ arbeitImSchlafraum ⟨2026, 11, 1⟩ true false .ja = some .ausgeschlossen ∧ arbeitImSchlafraum ⟨2026, 11, 1⟩ false true .nein = some .nichtGeregelt := by decide

/-- § 48: Vergütung nach der dritten Stufe, nur für Lehrgänge der Anstalt; acht vH abgerundet. -/
theorem stvgLehrgangUndTherapie :
    lehrgangVerguetungCent ⟨2026, 11, 1⟩ true 600 = some (.betragCent 9740) ∧ lehrgangVerguetungCent ⟨2026, 6, 30⟩ true 600 = none
      ∧ lehrgangVerguetungCent ⟨2026, 11, 1⟩ false 600 = some .nichtNachDiesemSatz ∧ arbeitstherapieHausgeldCent ⟨2026, 11, 1⟩ 10000 = some 800
      ∧ arbeitstherapieHausgeldCent ⟨2026, 11, 1⟩ 779 = some 62 ∧ arbeitstherapieHausgeldCent ⟨2000, 5, 31⟩ 10000 = none
      ∧ arbeitstherapieHausgeldCent ⟨2000, 6, 1⟩ 10000 = some 800
      ∧ berufsausbildungPflicht ⟨2026, 11, 1⟩ .ja .nein .ja = some .besteht ∧ berufsausbildungPflicht ⟨2026, 11, 1⟩ .nein .ja .ja = some .besteht
      ∧ berufsausbildungPflicht ⟨2026, 11, 1⟩ .nein .nein .ja = some .ausgeschlossen ∧ berufsausbildungPflicht ⟨2026, 11, 1⟩ .ja .ja .nein = some .ausgeschlossen := by decide

/-- § 50: Höchstarbeitszeit beidseitig; Ruhezeiten mit den drei Ausnahmen. -/
theorem stvgArbeitszeitGrenzen :
    hoechstarbeitszeitEingehalten 40 40 false = .ja ∧ hoechstarbeitszeitEingehalten 41 40 false = .nein ∧ hoechstarbeitszeitEingehalten 41 40 true = .offen
      ∧ arbeitAnRuhezeit .sonntagOderGesetzlicherFeiertag .nein .nein .nein = .ausgeschlossen
      ∧ arbeitAnRuhezeit .sonntagOderGesetzlicherFeiertag .ja .nein .nein = .nichtAusgeschlossen
      ∧ arbeitAnRuhezeit .religioeseRuhezeit .nein .ja .nein = .nichtAusgeschlossen
      ∧ arbeitAnRuhezeit .religioeseRuhezeit .nein .nein .ja = .nichtAusgeschlossen
      ∧ arbeitAnRuhezeit .sonstige .nein .nein .nein = .nichtGeregelt := by decide

/-- Stände: die Lehrgangsvergütung ab 1. Juli 2026, §§ 46, 48 Abs 1 und 2 und 49 ab 1. Jänner 1994. -/
theorem stvgLehrgangStichtag :
    (lehrgangVerguetungCent ⟨2026, 7, 1⟩ true 60).isSome = true ∧ lehrgangVerguetungCent ⟨2026, 6, 30⟩ true 60 = none
      ∧ betriebEinzurichten ⟨1994, 1, 1⟩ true .ja = some .nichtAusgeschlossen ∧ betriebEinzurichten ⟨1993, 12, 31⟩ true .ja = none
      ∧ berufsausbildungPflicht ⟨1994, 1, 1⟩ .ja .nein .ja = some .besteht ∧ berufsausbildungPflicht ⟨1993, 12, 31⟩ .ja .nein .ja = none
      ∧ lehrgangAusserhalbGestatten ⟨1994, 1, 1⟩ .nein = some .nichtAusgeschlossen ∧ lehrgangAusserhalbGestatten ⟨1993, 12, 31⟩ .nein = none
      ∧ arbeitImSchlafraum ⟨1994, 1, 1⟩ true true .nein = some .ausgeschlossen ∧ arbeitImSchlafraum ⟨1993, 12, 31⟩ true true .nein = none := by
  decide

end AustrianLawLean.StVG.Arbeitspflicht
