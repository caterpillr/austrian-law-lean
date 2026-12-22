import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.MRG.Verfahren
import AustrianLawLean.WGG.AnerkennungAufbau

/-!
# Verpflichtungen und Prüfung (§§ 27, 28 WGG)

Fassung: RIS, geltende Fassung vom 22. Dezember 2026, CC BY 4.0, WGG (Gesetzesnummer `10011509`): § 27 (`NOR40244833`), § 28 (`NOR40177550`).

Zitate:
* **§ 27 WGG:**
  * § 27 Satz 1: „Einer Bauvereinigung, die auf Grund der Bestimmungen dieses Bundesgesetzes als gemeinnützig anerkannt ist, obliegen folgende Verpflichtungen:“
  * § 27 Z 1: „Der Vorstand (Geschäftsführer) hat nach Ablauf jedes Geschäftsjahres der Landesregierung, der Finanzbehörde und dem Revisionsverband den Jahresabschluß des abgelaufenen Geschäftsjahres zusammen mit dem Lagebericht binnen vier Wochen nach Erstellung vorzulegen.“
  * § 27 Z 2: „Die Bauvereinigung hat sich den Prüfungen durch den Revisionsverband und den von der Landesregierung angeordneten Prüfungen zu unterziehen.“
  * § 27 Z 3 Satz 1: „Auf Verlangen der Landesregierung hat die Bauvereinigung eine Stellungnahme zu den Prüfungsberichten innerhalb einer von der Landesregierung festzusetzenden Frist vorzulegen.“
  * § 27 Z 3 Satz 2: „Sie ist weiters verpflichtet, der Landesregierung alle für die Ausübung des Aufsichtsrechtes (§ 29) erforderlichen Auskünfte zu erteilen und den von der Landesregierung erteilten Anordnungen nachzukommen.“
  * § 27 Z 4: „Die Bauvereinigung hat den in den Prüfungsberichten enthaltenen Beanstandungen innerhalb angemessener Frist durch geeignete Maßnahmen Rechnung zu tragen.“
  * § 27 Z 5 Satz 1: „Die Bauvereinigung ist verpflichtet, die Landesregierung so zeitgerecht von der Anberaumung einer General- oder Hauptversammlung zu verständigen, daß sie zu dieser einen Vertreter ohne Stimmrecht entsenden kann.“
  * § 27 Z 5 Satz 2: „Der Vertreter ist auf sein Verlangen zu hören.“
  * § 27 Z 6: „Die Auflösung der Bauvereinigung sowie jede Veränderung im Vorstand, in der Geschäftsführung und im Aufsichtsrat sowie jede Änderung des Genossenschaftsvertrages (Gesellschaftsvertrag, Satzung), das Bestehen von Verwandtschaftsverhältnissen im Sinne des § 9a Abs. 4 zwischen den Organwaltern und das Bestehen von Treuhandschaften, sind dem Revisionsverband und der Landesregierung unverzüglich bekanntzugeben.“
* **§ 28 WGG:**
  * § 28 Abs 1 Satz 1: „Für die Durchführung der Prüfung (§ 5) von Genossenschaften gilt das Genossenschaftsrevisionsgesetz 1997, BGBl. I Nr. 127, Art. I, mit den in den nachstehenden Absätzen sowie in den §§ 23 und 29 angeführten Ergänzungen und Abweichungen.“
  * § 28 Abs 1 Satz 2: „Auch bei Bauvereinigungen in der Rechtsform der Gesellschaft mit beschränkter Haftung oder der Aktiengesellschaft hat die Prüfung diesen Vorschriften zu entsprechen.“
  * § 28 Abs 2 Satz 1: „Der Leiter der Prüfungsstelle wird auf Vorschlag des Obmannes von der Generalversammlung bestellt.“
  * § 28 Abs 2 Satz 2: „Maßgebend für die Tätigkeit der Prüfer sind neben den Bestimmungen dieses Bundesgesetzes die einschlägigen Gesetze und sonstigen Vorschriften, die Prüfungsrichtlinien und der Genossenschaftsvertrag (Gesellschaftsvertrag, Satzung) der zu prüfenden Bauvereinigung.“
  * § 28 Abs 2 Satz 3: „Der Beginn und der Schluß der Prüfung ist vom Prüfer der für die zu prüfende Bauvereinigung zuständigen Landesregierung unverzüglich zu melden.“
  * § 28 Abs 3 Satz 1: „Die regelmäßige Prüfung ist in jedem Geschäftsjahr vor Feststellung des Jahresabschlusses durchzuführen.“
  * § 28 Abs 3 Satz 2: „Der Jahresabschluß ist unter Einbeziehung der Buchführung und des Lageberichtes zu prüfen und unter Anwendung der Vorschriften des § 274 UGB mit einem Bestätigungsvermerk zu versehen.“
  * § 28 Abs 3 Satz 3: „Hat keine Prüfung stattgefunden, so darf der Jahresabschluß nicht festgestellt werden; ein trotzdem festgestellter Jahresabschluß ist rechtsunwirksam.“
  * § 28 Abs 4: „Die Prüfung hat sich unter Bedachtnahme auf Artikel V § 2 Abs. 2 des Genossenschaftsrevisionsrechtsänderungsgesetzes 1997 auch auf die Einhaltung des § 1 Abs. 2 und der §§ 3 bis 27 zu erstrecken.“
  * § 28 Abs 5: „Der Revisionsverband hat, wenn er es für erforderlich hält oder wenn es die Landesregierung verlangt, auch außerordentliche Prüfungen durchzuführen.“
  * § 28 Abs 6: „Stellt die Bauvereinigung die in den Prüfungsberichten festgestellten Mängel innerhalb einer angemessenen Frist nicht ab, ist dies der Landesregierung mitzuteilen.“
  * § 28 Abs 7 Satz 1: „Die Prüfungsberichte sind vom Revisionsverband spätestens drei Monate nach Beendigung der Prüfung der Landesregierung und der zuständigen Finanzbehörde vorzulegen.“
  * § 28 Abs 7 Satz 2: „Wenn behördliche Maßnahmen dringend erforderlich erscheinen, ist das Prüfungsergebnis unverzüglich der Landesregierung und der zuständigen Finanzbehörde mitzuteilen.“
  * § 28 Abs 8 Satz 1: „Den Prüfungsberichten ist ein Auszug anzuschließen, der in übersichtlicher Form folgende Angaben über die geprüfte Bauvereinigung enthält:“
  * § 28 Abs 8 Z 1: „den letzten geprüften Jahresabschluß mit dem Bestätigungs- oder Prüfungsvermerk und dem Gebarungsvermerk,“
  * § 28 Abs 8 Z 2: „gegebenenfalls die Gründe, die zu einer Einschränkung oder Versagung des Bestätigungs- bzw. Prüfungsvermerkes oder des Gebarungsvermerkes geführt haben,“
  * § 28 Abs 8 Z 3: „die Namen der Mitglieder des Vorstandes bzw. der Geschäftsführer und die Namen der Mitglieder des Aufsichtsrates im Zeitpunkt der Prüfung,“
  * § 28 Abs 8 Z 4: „die Zahl der verwalteten Wohnungen zum Bilanzstichtag,“
  * § 28 Abs 8 Z 5: „die Zahl der im letzten Jahr, auf das sich die Prüfung bezieht, und in den beiden diesem vorangegangenen Jahren fertiggestellten Wohnungen,“
  * § 28 Abs 8 Z 7: „die Höhe des Eigenkapitalanteils, der sich gemäß § 7 Abs. 6 errechnet.“
  * § 28 Abs 9: „Die Kosten der Prüfungen durch den Revisionsverband einschließlich der Prüfungen gemäß § 29 Abs. 2 sind von der Bauvereinigung zu tragen.“

**§ 39 Abs 22 WGG** (`NOR40268886`):
* § 39 Abs 22: „§ 28 Abs. 3 ist für Bauvereinigungen in der Rechtsform einer Genossenschaft erstmals für die Prüfung von Geschäftsjahren anzuwenden, die nach dem 31. Dezember 1998 enden.“

## Rechtsprechung

Abgefragt am 22. Dezember 2026 (RIS Justiz): „WGG §27“ (0 Treffer), „WGG §28“ (1 Treffer, gelesen). 0 Treffer heißt nicht, dass es keine Rechtsprechung gibt. VwGH und VfGH nicht abgefragt.

Nicht übernommen:
* OGH **RS0128168** (unter § 28 geführt): betrifft die Rechnungslegung nach § 23 Abs 2, nicht die Prüfung nach § 28.

## Spannungen

**Wortlautfragen:**
* § 27 Z 3 nennt eine von der Landesregierung festzusetzende Frist, § 27 Z 4 und § 28 Abs 6 eine ‚angemessene‘ Frist.
* § 28 Abs 3 Satz 3 nennt nur das Fehlen der Prüfung; eine am selben Tag beendete Prüfung ist offen.
* § 28 Abs 9 nennt Prüfungen durch den Revisionsverband ‚einschließlich‘ jener nach § 29 Abs 2; ob darunter auch private Sachverständige fallen, ist offen.
* § 28 Abs 1 spricht von Genossenschaften und von GmbH und AG; andere Rechtsformen (§ 39 Abs 7) sind nicht genannt.

## Befunde

* **Feststellung ohne Prüfung (`unwirksam28_grenzen`):** rechtsunwirksam, für Genossenschaften erst ab Geschäftsjahren nach 1998.
* **Fristen (`vorlage27_grenzen`, `berichte28_grenzen`):** vier Wochen bzw. drei Monate, Verschiebung bei freien Tagen.

**Annahmen:** Zugangstage sind Eingaben; Fristenden nach Verfahrens- oder Zivilrechtsregel (offen bei Divergenz). Die Anerkennung der Gemeinnützigkeit ist Eingabe, ebenso der Stichtag (vor Fristende ist ein fehlender Zugang offen) und ob die Verpflichtung nach § 39 Abs 18 Z 5 besteht.

## Mutationstest

`tools/mutiere.py`, `-j 2`, 22. Dezember 2026: 139 Mutanten, 133 gültig, 127 getötet, 6 überlebt, 6 ungültig. Überlebt sind gleichwertige Vertauschungen in Und- und Oder-Verknüpfungen.

**§ 39 WGG** (`NOR40268886`), Zusatz zum Auszug für Baulichkeiten im Sinn des Abs 18:
* § 39 Abs 18 Z 8: „Die Einhaltung der Verpflichtung gemäß Z 5 erster Satz dieses Absatzes ist nach § 28 zu prüfen und eine Feststellung darüber abzugeben sowie diese Feststellung in den Auszug nach § 28 Abs. 8 aufzunehmen und nach § 29 Abs. 6 zugänglich zu machen.“

## Nicht modelliert

* @nicht-modelliert p28/abs2/satz2: Aufzählung der Maßstäbe der Prüfer (Gesetze, Vorschriften, Prüfungsrichtlinien, Genossenschaftsvertrag), ohne Rechenregel.
* Die Vorschriften des Genossenschaftsrevisionsgesetzes 1997 und des § 274 UGB selbst.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 27, 28 WGG | `vorlage27_grenzen`, `vorlage27_werktag`, `pflichten27_faelle`, `stellungnahme27_grenzen`, `bekanntgabe27_faelle`, `unwirksam28_grenzen`, `umfang28_grenzen`, `berichte28_grenzen`, `auszug28_felder`, `kosten28_faelle`

namespace AustrianLawLean.WGG.PflichtenPruefung

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Fristende (Ende Fristkalender argKalender)
open AustrianLawLean.MRG.Verfahren (endeZpoOderZivil)
open AustrianLawLean.WGG.AnerkennungAufbau (Rechtsform)

/-! ## § 27: Verpflichtungen einer anerkannten Bauvereinigung -/

/-- Die Empfänger des Jahresabschlusses nach Z 1. -/
structure Zugang27 where
  landesregierung : Option Datum
  finanzbehoerde : Option Datum
  revisionsverband : Option Datum
  deriving Repr

/-- § 27 Z 1: letzter Tag der vier Wochen ab Erstellung; Verfahrens- oder Zivilrechtsregel bleibt offen. -/
def vorlageEnde27 (k : Fristkalender) (erstellung : Datum) : Ende := endeZpoOderZivil k (Datum.plusTage erstellung 28)

/-- § 27 Z 1: ja: Jahresabschluss mit Lagebericht ist allen drei Empfängern rechtzeitig zugegangen. Ein fehlender Zugang ist am Stichtag nach
    dem Fristende nein, sonst offen. Nicht anerkannte Vereinigungen trifft die Pflicht nach § 27 nicht (offen).

    @key p27/t1/satz1 p27/z1 -/
def jahresabschlussVorlage27 (anerkannt : Bool) (k : Fristkalender) (erstellung : Datum) (z : Zugang27) (stichtag : Datum) : Wertung :=
  if !anerkannt then .offen
  else
    let r := fun (d : Option Datum) => match d with
      | some t => (vorlageEnde27 k erstellung).rechtzeitig (Datum.toTag t)
      | none => if (vorlageEnde27 k erstellung).rechtzeitig (Datum.toTag stichtag) = .nein then .nein else .offen
    Wertung.und (r z.landesregierung) (Wertung.und (r z.finanzbehoerde) (r z.revisionsverband))

/-- § 27 Z 2: Die Bauvereinigung hat sich den Prüfungen des Revisionsverbandes und den von der Landesregierung angeordneten zu unterziehen.

    @key p27/z2 -/
def pruefungDulden27 (anerkannt vonRevisionsverband vonLandesregierungAngeordnet : Bool) : Wertung :=
  if anerkannt && (vonRevisionsverband || vonLandesregierungAngeordnet) then .ja else .offen

/-- § 27 Z 3 Satz 1: Auf Verlangen der Landesregierung: Stellungnahme zu den Prüfungsberichten innerhalb der von ihr festgesetzten Frist.

    @key p27/z3/satz1 -/
def stellungnahme27 (anerkannt verlangt : Bool) (k : Fristkalender) (fristende vorgelegt : Datum) : Wertung :=
  if anerkannt && verlangt then (endeZpoOderZivil k fristende).rechtzeitig (Datum.toTag vorgelegt) else .offen

/-- § 27 Z 3 Satz 2: Auskünfte, die für die Aufsicht (§ 29) erforderlich sind, und Anordnungen der Landesregierung befolgen.

    @key p27/z3/satz2 -/
def mitwirkungspflicht27 (anerkannt fuerAufsichtErforderlich angeordnet : Bool) : Wertung :=
  if anerkannt && (fuerAufsichtErforderlich || angeordnet) then .ja else .offen

/-- § 27 Z 4: Beanstandungen ist innerhalb angemessener Frist durch geeignete Maßnahmen Rechnung zu tragen (beides Wertungen).

    @key p27/z4 -/
def beanstandungenRechnungGetragen27 (anerkannt : Bool) (binnenAngemessenerFrist geeigneteMassnahmen : Wertung) : Wertung :=
  if anerkannt then Wertung.und binnenAngemessenerFrist geeigneteMassnahmen else .offen

/-- § 27 Z 5 Satz 1: Die Landesregierung ist so zeitgerecht von der Versammlung zu verständigen, dass sie einen Vertreter entsenden kann.

    @key p27/z5/satz1 -/
def verstaendigungVersammlung27 (anerkannt : Bool) (zeitgerecht : Wertung) : Wertung := if anerkannt then zeitgerecht else .offen

/-- § 27 Z 5 Satz 2: Der Vertreter ist auf sein Verlangen zu hören (ohne Stimmrecht).

    @key p27/z5/satz2 -/
def vertreterZuHoeren27 (anerkannt verlangt : Bool) : Wertung := if anerkannt && verlangt then .ja else .offen

/-- Die in Z 6 genannten Vorgänge. -/
inductive Meldevorgang27 where
  | aufloesung
  | veraenderungVorstand
  | veraenderungGeschaeftsfuehrung
  | veraenderungAufsichtsrat
  | aenderungVertragSatzung
  | verwandtschaft9aAbs4
  | treuhandschaft
  deriving DecidableEq, Repr

/-- § 27 Z 6: Die genannten Vorgänge sind dem Revisionsverband und der Landesregierung unverzüglich bekanntzugeben (beides nötig); für andere
    Vorgänge sagt Z 6 nichts.

    @key p27/z6 -/
def bekanntgabe27 (anerkannt : Bool) (v : Option Meldevorgang27) (unverzueglichAnRevisionsverband unverzueglichAnLandesregierung : Wertung) :
    Wertung :=
  if anerkannt && v.isSome then Wertung.und unverzueglichAnRevisionsverband unverzueglichAnLandesregierung else .offen

/-! ## § 28: Prüfung -/

/-- § 28 Abs 1: Genossenschaften prüft man nach dem GenRevG 1997 mit den Ergänzungen der folgenden Absätze; bei GmbH und AG hat die Prüfung
    diesen Vorschriften zu entsprechen.

    @key p28/abs1/satz1 p28/abs1/satz2 -/
def pruefungNachGenRevG28 : Rechtsform → Wertung
  | .genossenschaft | .gmbh | .aktiengesellschaft => .ja
  | .sonstige => .offen

/-- § 28 Abs 2 Satz 1: Der Leiter der Prüfungsstelle wird auf Vorschlag des Obmannes von der Generalversammlung bestellt.

    @key p28/abs2/satz1 -/
def leiterBestellt28 (aufVorschlagDesObmanns vonDerGeneralversammlung : Bool) : Wertung :=
  if aufVorschlagDesObmanns && vonDerGeneralversammlung then .ja else .offen

/-- § 28 Abs 2 Satz 3: Beginn und Schluss der Prüfung meldet der Prüfer unverzüglich der zuständigen Landesregierung.

    @key p28/abs2/satz3 -/
def pruefzeitenGemeldet28 (beginnUnverzueglich schlussUnverzueglich : Wertung) : Wertung :=
  Wertung.und beginnUnverzueglich schlussUnverzueglich

/-- § 28 Abs 3 Satz 1 und 3 mit § 39 Abs 22: ja: rechtsunwirksam, weil keine Prüfung vor der Feststellung stattgefunden hat; nein: dieser
    Grund liegt nicht vor; offen: am selben Tag (Reihenfolge) oder bei einer Genossenschaft für Geschäftsjahre bis 31. Dezember 1998.

    @key p28/abs3/satz1 p28/abs3/satz3 -/
def feststellungUnwirksam28 (form : Rechtsform) (geschaeftsjahrEnde : Datum) (pruefung : Option Datum) (feststellung : Datum) : Wertung :=
  if form == .genossenschaft && !Datum.lt ⟨1998, 12, 31⟩ geschaeftsjahrEnde then .offen
  else match pruefung with
    | none => .ja
    | some p =>
      if Datum.lt p feststellung then .nein
      else if Datum.lt feststellung p then .ja
      else .offen

/-- § 28 Abs 3 Satz 2: Geprüft werden Jahresabschluss mit Buchführung und Lagebericht; er ist mit einem Bestätigungsvermerk zu versehen.

    @key p28/abs3/satz2 -/
def jahresabschlussPruefungVollstaendig28 (mitBuchfuehrung mitLagebericht bestaetigungsvermerk : Bool) : Bool :=
  mitBuchfuehrung && mitLagebericht && bestaetigungsvermerk

/-- § 28 Abs 4: Die Prüfung erstreckt sich auch auf die Einhaltung des § 1 Abs 2 und der §§ 3 bis 27.

    @key p28/abs4 -/
def imPruefungsumfang28 (paragraf : Nat) (absatz : Option Nat) : Wertung :=
  if (paragraf == 1 && absatz == some 2) || (3 ≤ paragraf && paragraf ≤ 27) then .ja else .offen

/-- § 28 Abs 5: Außerordentliche Prüfungen, wenn der Verband sie für erforderlich hält (Wertung) oder die Landesregierung sie verlangt.

    @key p28/abs5 -/
def ausserordentlichePruefungGeboten28 (verbandHaeltFuerErforderlich : Wertung) (landesregierungVerlangt : Bool) : Wertung :=
  match Wertung.oder verbandHaeltFuerErforderlich (Wertung.ofBool landesregierungVerlangt) with
  | .ja => .ja
  | _ => .offen

/-- § 28 Abs 6: Werden Mängel nicht innerhalb angemessener Frist abgestellt, ist das der Landesregierung mitzuteilen.

    @key p28/abs6 -/
def maengelMitteilen28 (abgestellt : Bool) (angemesseneFristAbgelaufen : Wertung) : Wertung :=
  if abgestellt then .offen else (match angemesseneFristAbgelaufen with | .ja => .ja | _ => .offen)

/-- § 28 Abs 7 Satz 1: letzter Tag der drei Monate nach Beendigung der Prüfung; Verfahrens- oder Zivilrechtsregel bleibt offen. -/
def berichtEnde28 (k : Fristkalender) (beendigung : Datum) : Ende := endeZpoOderZivil k (Datum.plusMonate beendigung 3)

/-- § 28 Abs 7 Satz 1: ja: die Berichte sind Landesregierung und Finanzbehörde rechtzeitig vorgelegt; ein fehlender Zugang ist am Stichtag
    nach dem Fristende nein, sonst offen.

    @key p28/abs7/satz1 -/
def berichteVorgelegt28 (k : Fristkalender) (beendigung : Datum) (landesregierung finanzbehoerde : Option Datum) (stichtag : Datum) :
    Wertung :=
  let r := fun (d : Option Datum) => match d with
    | some t => (berichtEnde28 k beendigung).rechtzeitig (Datum.toTag t)
    | none => if (berichtEnde28 k beendigung).rechtzeitig (Datum.toTag stichtag) = .nein then .nein else .offen
  Wertung.und (r landesregierung) (r finanzbehoerde)

/-- § 28 Abs 7 Satz 2: Bei dringend erforderlich erscheinenden behördlichen Maßnahmen (Wertung) ist das Ergebnis unverzüglich mitzuteilen.

    @key p28/abs7/satz2 -/
def ergebnisUnverzueglichMitteilen28 (dringend : Wertung) : Wertung := match dringend with | .ja => .ja | _ => .offen

/-- Der Auszug nach Abs 8: was er enthält. -/
structure Auszug28 where
  jahresabschlussMitVermerken : Bool
  /-- Der Vermerk wurde eingeschränkt oder versagt (dann sind die Gründe anzugeben). -/
  vermerkEingeschraenktOderVersagt : Bool
  gruendeAngegeben : Bool
  namenVorstandOderGeschaeftsfuehrung : Bool
  namenAufsichtsrat : Bool
  zahlVerwalteterWohnungen : Option Nat
  fertiggestelltLetztesJahr : Option Nat
  fertiggestelltVorjahr : Option Nat
  fertiggestelltVorvorjahr : Option Nat
  eigenkapitalanteil : Option Nat
  /-- Für die Baulichkeiten besteht die Verpflichtung nach § 39 Abs 18 Z 5 erster Satz (Altbau nach Abs 18; nicht ausgenommen nach Z 5
      Satz 2 oder Z 7). -/
  verpflichtung39Abs18Z5 : Bool
  /-- Die Feststellung zur Einhaltung dieser Verpflichtung ist im Auszug. -/
  feststellung39Abs18Z8 : Bool
  deriving Repr

/-- § 28 Abs 8 Z 1 bis 5 und 7 mit § 39 Abs 18 Z 8: Vollständigkeit des Auszugs; Z 6 ist aufgehoben.

    @key p28/abs8/satz1 p28/abs8/z1 p28/abs8/z2 p28/abs8/z3 p28/abs8/z4 p28/abs8/z5 p28/abs8/z7 -/
def auszugVollstaendig28 (a : Auszug28) : Bool :=
  a.jahresabschlussMitVermerken && (!a.vermerkEingeschraenktOderVersagt || a.gruendeAngegeben)
    && a.namenVorstandOderGeschaeftsfuehrung && a.namenAufsichtsrat && a.zahlVerwalteterWohnungen.isSome
    && a.fertiggestelltLetztesJahr.isSome && a.fertiggestelltVorjahr.isSome && a.fertiggestelltVorvorjahr.isSome
    && a.eigenkapitalanteil.isSome && (!a.verpflichtung39Abs18Z5 || a.feststellung39Abs18Z8)

/-- Wer eine Prüfung durchgeführt hat. -/
inductive Pruefungsart28 where
  | durchRevisionsverband
  | nach29Abs2DurchRevisionsverband
  | nach29Abs2DurchSachverstaendige
  deriving DecidableEq, Repr

/-- § 28 Abs 9: Die Kosten der Prüfungen durch den Revisionsverband, einschließlich der Prüfungen nach § 29 Abs 2, trägt die Bauvereinigung;
    ob das auch für private Sachverständige gilt, sagt der Satz nicht ausdrücklich (offen).

    @key p28/abs9 -/
def kostenTraegtBauvereinigung28 : Pruefungsart28 → Wertung
  | .durchRevisionsverband | .nach29Abs2DurchRevisionsverband => .ja
  | .nach29Abs2DurchSachverstaendige => .offen

/-! ## Sätze -/

/-- Beispiel: alle drei Empfänger am letzten Tag. -/
def musterZugang27 : Zugang27 := ⟨some ⟨2026, 4, 7⟩, some ⟨2026, 4, 7⟩, some ⟨2026, 4, 7⟩⟩

/-- Vier Wochen: Ende am Ostersonntag (5. April 2026) rückt über den Ostermontag auf den 7.; je Empfänger nötig; nur Anerkannte. -/
theorem vorlage27_grenzen :
    jahresabschlussVorlage27 true (argKalender .offen) ⟨2026, 3, 8⟩ musterZugang27 ⟨2027, 1, 1⟩ = .ja ∧
    jahresabschlussVorlage27 true (argKalender .offen) ⟨2026, 3, 8⟩ { musterZugang27 with landesregierung := some ⟨2026, 4, 8⟩ } ⟨2027, 1, 1⟩ = .nein ∧
    jahresabschlussVorlage27 true (argKalender .offen) ⟨2026, 3, 8⟩ { musterZugang27 with finanzbehoerde := none } ⟨2027, 1, 1⟩ = .nein ∧
    jahresabschlussVorlage27 true (argKalender .offen) ⟨2026, 3, 8⟩ { musterZugang27 with revisionsverband := some ⟨2026, 4, 8⟩ } ⟨2027, 1, 1⟩ = .nein ∧
    jahresabschlussVorlage27 true (argKalender .offen) ⟨2026, 3, 8⟩ { musterZugang27 with finanzbehoerde := some ⟨2026, 3, 9⟩ } ⟨2027, 1, 1⟩ = .ja ∧
    jahresabschlussVorlage27 false (argKalender .offen) ⟨2026, 3, 8⟩ musterZugang27 ⟨2027, 1, 1⟩ = .offen ∧
    jahresabschlussVorlage27 true (argKalender .offen) ⟨2026, 3, 8⟩ { musterZugang27 with finanzbehoerde := none } ⟨2026, 4, 7⟩ = .offen ∧
    jahresabschlussVorlage27 true (argKalender .offen) ⟨2026, 3, 8⟩ { musterZugang27 with landesregierung := none } ⟨2026, 4, 8⟩ = .nein ∧
    jahresabschlussVorlage27 true (argKalender .offen) ⟨2026, 3, 8⟩ ⟨none, none, none⟩ ⟨2026, 4, 7⟩ = .offen := by decide +kernel

/-- An einem Werktag (Mittwoch, 1. Juli 2026) enden die vier Wochen ab dem 3. Juni am rechnerischen Tag: nicht früher und nicht später. -/
theorem vorlage27_werktag :
    jahresabschlussVorlage27 true (argKalender .offen) ⟨2026, 6, 3⟩ ⟨some ⟨2026, 7, 1⟩, some ⟨2026, 7, 1⟩, some ⟨2026, 7, 1⟩⟩
      ⟨2027, 1, 1⟩ = .ja ∧
    jahresabschlussVorlage27 true (argKalender .offen) ⟨2026, 6, 3⟩ ⟨some ⟨2026, 7, 2⟩, some ⟨2026, 7, 1⟩, some ⟨2026, 7, 1⟩⟩
      ⟨2027, 1, 1⟩ = .nein := by
  decide +kernel

/-- Pflichten der Z 2 bis 5 mit ihren Voraussetzungen. -/
theorem pflichten27_faelle :
    pruefungDulden27 true true false = .ja ∧ pruefungDulden27 true false true = .ja ∧ pruefungDulden27 true false false = .offen ∧
    pruefungDulden27 false true true = .offen ∧ mitwirkungspflicht27 true true false = .ja ∧ mitwirkungspflicht27 true false true = .ja ∧
    mitwirkungspflicht27 true false false = .offen ∧ mitwirkungspflicht27 false true true = .offen ∧
    beanstandungenRechnungGetragen27 true .ja .ja = .ja ∧ beanstandungenRechnungGetragen27 true .nein .ja = .nein ∧
    beanstandungenRechnungGetragen27 true .ja .offen = .offen ∧ beanstandungenRechnungGetragen27 false .nein .nein = .offen ∧
    verstaendigungVersammlung27 true .nein = .nein ∧ verstaendigungVersammlung27 false .nein = .offen ∧
    vertreterZuHoeren27 true true = .ja ∧ vertreterZuHoeren27 true false = .offen ∧ vertreterZuHoeren27 false true = .offen := by decide

/-- Stellungnahme: festgesetzter Tag zählt, Samstag (2. Jänner 2027) rückt auf Montag; ohne Verlangen keine Pflicht. -/
theorem stellungnahme27_grenzen :
    stellungnahme27 true true (argKalender .offen) ⟨2027, 1, 2⟩ ⟨2027, 1, 4⟩ = .ja ∧
    stellungnahme27 true true (argKalender .offen) ⟨2027, 1, 2⟩ ⟨2027, 1, 5⟩ = .nein ∧
    stellungnahme27 true false (argKalender .offen) ⟨2027, 1, 2⟩ ⟨2027, 1, 5⟩ = .offen ∧
    stellungnahme27 false true (argKalender .offen) ⟨2027, 1, 2⟩ ⟨2027, 1, 5⟩ = .offen := by decide +kernel

/-- Z 6: genannte Vorgänge an beide Stellen; andere sind nicht geregelt. -/
theorem bekanntgabe27_faelle :
    bekanntgabe27 true (some .treuhandschaft) .ja .ja = .ja ∧ bekanntgabe27 true (some .aufloesung) .nein .ja = .nein ∧
    bekanntgabe27 true (some .veraenderungAufsichtsrat) .ja .nein = .nein ∧
    bekanntgabe27 true (some .verwandtschaft9aAbs4) .offen .ja = .offen ∧ bekanntgabe27 true none .nein .nein = .offen ∧
    bekanntgabe27 false (some .aufloesung) .nein .nein = .offen := by decide

/-- Rechtsform, Leiter und Meldung. -/
theorem pruefung28_grundregeln :
    pruefungNachGenRevG28 .genossenschaft = .ja ∧ pruefungNachGenRevG28 .gmbh = .ja ∧ pruefungNachGenRevG28 .aktiengesellschaft = .ja ∧
    pruefungNachGenRevG28 .sonstige = .offen ∧ leiterBestellt28 true true = .ja ∧ leiterBestellt28 false true = .offen ∧
    leiterBestellt28 true false = .offen ∧ pruefzeitenGemeldet28 .ja .ja = .ja ∧ pruefzeitenGemeldet28 .nein .ja = .nein ∧
    pruefzeitenGemeldet28 .ja .offen = .offen := by decide

/-- Feststellung ohne Prüfung oder mit späterer Prüfung ist unwirksam, früher geprüft nicht, am selben Tag offen; die Genossenschaft erst ab
    Geschäftsjahren, die nach dem 31. Dezember 1998 enden. -/
theorem unwirksam28_grenzen :
    feststellungUnwirksam28 .gmbh ⟨2025, 12, 31⟩ none ⟨2026, 6, 1⟩ = .ja ∧
    feststellungUnwirksam28 .gmbh ⟨2025, 12, 31⟩ (some ⟨2026, 5, 31⟩) ⟨2026, 6, 1⟩ = .nein ∧
    feststellungUnwirksam28 .gmbh ⟨2025, 12, 31⟩ (some ⟨2026, 6, 1⟩) ⟨2026, 6, 1⟩ = .offen ∧
    feststellungUnwirksam28 .gmbh ⟨2025, 12, 31⟩ (some ⟨2026, 6, 2⟩) ⟨2026, 6, 1⟩ = .ja ∧
    feststellungUnwirksam28 .genossenschaft ⟨1998, 12, 31⟩ none ⟨1999, 6, 1⟩ = .offen ∧
    feststellungUnwirksam28 .genossenschaft ⟨1999, 1, 1⟩ none ⟨1999, 6, 1⟩ = .ja ∧
    feststellungUnwirksam28 .gmbh ⟨1998, 12, 31⟩ none ⟨1999, 6, 1⟩ = .ja := by decide

/-- Umfang und Vollständigkeit der Jahresabschlussprüfung. -/
theorem umfang28_grenzen :
    imPruefungsumfang28 1 (some 2) = .ja ∧ imPruefungsumfang28 1 (some 3) = .offen ∧ imPruefungsumfang28 1 none = .offen ∧
    imPruefungsumfang28 2 (some 2) = .offen ∧ imPruefungsumfang28 3 none = .ja ∧ imPruefungsumfang28 27 none = .ja ∧
    imPruefungsumfang28 28 none = .offen ∧ jahresabschlussPruefungVollstaendig28 true true true = true ∧
    jahresabschlussPruefungVollstaendig28 false true true = false ∧ jahresabschlussPruefungVollstaendig28 true false true = false ∧
    jahresabschlussPruefungVollstaendig28 true true false = false := by decide

/-- Außerordentliche Prüfung, Mängelmitteilung, dringende Mitteilung. -/
theorem anlaesse28 :
    ausserordentlichePruefungGeboten28 .ja false = .ja ∧ ausserordentlichePruefungGeboten28 .nein true = .ja ∧
    ausserordentlichePruefungGeboten28 .nein false = .offen ∧ ausserordentlichePruefungGeboten28 .offen false = .offen ∧
    maengelMitteilen28 false .ja = .ja ∧ maengelMitteilen28 false .nein = .offen ∧ maengelMitteilen28 true .ja = .offen ∧
    ergebnisUnverzueglichMitteilen28 .ja = .ja ∧ ergebnisUnverzueglichMitteilen28 .nein = .offen ∧
    ergebnisUnverzueglichMitteilen28 .offen = .offen := by decide

/-- Drei Monate: Ende am Feiertag (14. Mai 2026) rückt auf den 15.; beide Empfänger nötig. -/
theorem berichte28_grenzen :
    berichteVorgelegt28 (argKalender .offen) ⟨2026, 2, 14⟩ (some ⟨2026, 5, 15⟩) (some ⟨2026, 5, 15⟩) ⟨2027, 1, 1⟩ = .ja ∧
    berichteVorgelegt28 (argKalender .offen) ⟨2026, 2, 14⟩ (some ⟨2026, 5, 16⟩) (some ⟨2026, 5, 15⟩) ⟨2027, 1, 1⟩ = .nein ∧
    berichteVorgelegt28 (argKalender .offen) ⟨2026, 2, 14⟩ (some ⟨2026, 5, 15⟩) (some ⟨2026, 5, 16⟩) ⟨2027, 1, 1⟩ = .nein ∧
    berichteVorgelegt28 (argKalender .offen) ⟨2026, 2, 14⟩ none (some ⟨2026, 5, 1⟩) ⟨2026, 5, 15⟩ = .offen ∧
    berichteVorgelegt28 (argKalender .offen) ⟨2026, 2, 14⟩ none (some ⟨2026, 5, 1⟩) ⟨2026, 5, 16⟩ = .nein ∧
    berichteVorgelegt28 (argKalender .offen) ⟨2026, 2, 14⟩ (some ⟨2026, 5, 1⟩) none ⟨2026, 5, 16⟩ = .nein := by decide +kernel

/-- Beispiel: vollständiger Auszug. -/
def musterAuszug28 : Auszug28 := ⟨true, true, true, true, true, some 100, some 1, some 2, some 3, some 4, true, true⟩

/-- Jede Angabe einzeln fehlend; Gründe nur bei eingeschränktem oder versagtem Vermerk. -/
theorem auszug28_felder :
    auszugVollstaendig28 musterAuszug28 = true ∧
    auszugVollstaendig28 { musterAuszug28 with jahresabschlussMitVermerken := false } = false ∧
    auszugVollstaendig28 { musterAuszug28 with gruendeAngegeben := false } = false ∧
    auszugVollstaendig28 { musterAuszug28 with vermerkEingeschraenktOderVersagt := false, gruendeAngegeben := false } = true ∧
    auszugVollstaendig28 { musterAuszug28 with namenVorstandOderGeschaeftsfuehrung := false } = false ∧
    auszugVollstaendig28 { musterAuszug28 with namenAufsichtsrat := false } = false ∧
    auszugVollstaendig28 { musterAuszug28 with zahlVerwalteterWohnungen := none } = false ∧
    auszugVollstaendig28 { musterAuszug28 with fertiggestelltLetztesJahr := none } = false ∧
    auszugVollstaendig28 { musterAuszug28 with fertiggestelltVorjahr := none } = false ∧
    auszugVollstaendig28 { musterAuszug28 with fertiggestelltVorvorjahr := none } = false ∧
    auszugVollstaendig28 { musterAuszug28 with eigenkapitalanteil := none } = false ∧
    auszugVollstaendig28 { musterAuszug28 with feststellung39Abs18Z8 := false } = false ∧
    auszugVollstaendig28 { musterAuszug28 with verpflichtung39Abs18Z5 := false, feststellung39Abs18Z8 := false } = true := by decide

/-- Kosten der Prüfungen. -/
theorem kosten28_faelle :
    kostenTraegtBauvereinigung28 .durchRevisionsverband = .ja ∧ kostenTraegtBauvereinigung28 .nach29Abs2DurchRevisionsverband = .ja ∧
    kostenTraegtBauvereinigung28 .nach29Abs2DurchSachverstaendige = .offen := by decide

end AustrianLawLean.WGG.PflichtenPruefung
