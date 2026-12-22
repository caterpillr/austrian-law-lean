import AustrianLawLean.MRG.Verfahren
import AustrianLawLean.WEG.Frist
import AustrianLawLean.Grundlagen.Fristende

/-!
# Wohnungseigentumsrechtliches Außerstreitverfahren und Gerichtsgebühren (§§ 52, 53 WEG 2002)

Fassung: RIS, geltende Fassung vom 22. Dezember 2026, CC BY 4.0, WEG 2002 (Gesetzesnummer `20001921`): § 52 (`NOR40240622`), § 53 (`NOR40029938`).

Zitate:
* **§ 52 WEG 2002:**
  * § 52 Abs 1 Satz 1: „Über die Anträge in den folgenden Angelegenheiten entscheidet das für Zivilrechtssachen zuständige Bezirksgericht, in dessen Sprengel die Liegenschaft gelegen ist, im Verfahren außer Streitsachen:“
  * § 52 Abs 1 Z 1: „Nutzwertfestsetzung (§ 9 Abs. 2) und Nutzwertneufestsetzung (§ 9 Abs. 3);“
  * § 52 Abs 1 Z 2: „Zustimmung zu Änderungen (§ 16 Abs. 2 bis 5) und Duldung von Erhaltungsarbeiten einschließlich der Entschädigung eines dadurch beeinträchtigten Wohnungseigentümers (§ 16 Abs. 7);“
  * § 52 Abs 1 Z 3: „Minderheitsrechte des einzelnen Wohnungseigentümers (§ 30 Abs. 1 und 2) einschließlich der sonstigen Angelegenheiten der Wohnungseigentümer der Liegenschaft, über die nach dem 16. Hauptstück des Zweiten Teils des ABGB im Verfahren außer Streitsachen zu entscheiden ist, wie etwa Benützungsregelungen (§ 17);“
  * § 52 Abs 1 Z 4: „Rechtswirksamkeit eines Beschlusses der Eigentümergemeinschaft (§ 24 Abs. 6);“
  * § 52 Abs 1 Z 5: „Aufhebung eines Beschlusses der Eigentümergemeinschaft über eine zur außerordentlichen Verwaltung zählende Veränderung an den allgemeinen Teilen der Liegenschaft (§ 29);“
  * § 52 Abs 1 Z 6: „Durchsetzung der Pflichten des Verwalters mit Ausnahme der Herabsetzung des Entgelts (§ 20 Abs. 1 bis 8, § 31 Abs. 3);“
  * § 52 Abs 1 Z 7: „Festsetzung einer abweichenden Abrechnungsperiode (§ 34 Abs. 2);“
  * § 52 Abs 1 Z 8: „Bestellung eines vorläufigen Verwalters (§ 23), Rechtswirksamkeit einer Kündigung oder gerichtliche Auflösung des Verwaltungsvertrags (§ 21);“
  * § 52 Abs 1 Z 9: „Zulässigkeit eines vereinbarten oder Festsetzung eines abweichenden Aufteilungsschlüssels oder einer abweichenden Abrechnungs- oder Abstimmungseinheit (§ 32 Abs. 2, 5 und 6), verbrauchsabhängige Aufteilung von Aufwendungen (§ 32 Abs. 3), benützungsabhängige Einhebung von Energiekosten bei Gemeinschaftsanlagen (§ 32 Abs. 4);“
  * § 52 Abs 1 Z 10: „Zustimmung zur Nachfinanzierung (§ 41);“
  * § 52 Abs 1 Z 11: „Fortsetzung der Bauführung bei Insolvenz (§ 44).“
  * § 52 Abs 2 Satz 1: „In den in Abs. 1 angeführten Verfahren gelten die allgemeinen Bestimmungen über das gerichtliche Verfahren in Rechtsangelegenheiten außer Streitsachen mit den in § 37 Abs. 3 Z 1, 6, 8, 10 bis 19 sowie Abs. 4 MRG genannten und den folgenden Besonderheiten:“
  * § 52 Abs 2 Z 1: „Den Wohnungseigentümern und dem Verwalter kommt insoweit Parteistellung zu, als ihre Interessen durch die Entscheidung über den Antrag unmittelbar berührt werden können; dem Verwalter kommt überdies auch dann Parteistellung zu, wenn Gegenstand des Verfahrens ein Verhalten des Verwalters ist.“
  * § 52 Abs 2 Z 2: „In Verfahren nach Abs. 1 Z 1 kommt überdies - unbeschadet weiterer Rechte nach § 37 Abs. 5 - den Wohnungseigentumsbewerbern, die dem Gericht vom Antragsteller bekannt gegeben oder sonst bekannt wurden, Parteistellung zu.“
  * § 52 Abs 2 Z 3: „Für die Beiziehung von im Antrag nicht namentlich genannten Wohnungseigentümern reicht es aus, wenn sie zu einem Zeitpunkt, zu dem dies noch zulässig ist, Sachvorbringen erstatten können.“
  * § 52 Abs 2 Z 4 Satz 1: „Zustellungen an mehr als sechs Wohnungseigentümer können durch Anschlag im Sinne des § 24 Abs. 5 vorgenommen werden.“
  * § 52 Abs 2 Z 4 Satz 2: „Der Anschlag darf frühestens nach 30 Tagen abgenommen werden.“
  * § 52 Abs 2 Z 4 Satz 3: „Die Zustellung des verfahrenseinleitenden Antrags gilt mit Ablauf dieser Frist als vollzogen, spätere Zustellungen hingegen schon mit dem Anschlag.“
  * § 52 Abs 2 Z 4 Satz 4: „Die Gültigkeit der Zustellung wird dadurch, dass der Anschlag noch vor Ablauf dieser Frist abgerissen oder beschädigt wurde, nicht berührt.“
  * § 52 Abs 2 Z 4 Satz 5: „Der verfahrenseinleitende Antrag ist überdies einem vom Gericht zu bestimmenden Wohnungseigentümer mit Zustellnachweis zuzustellen.“
  * § 52 Abs 2 Z 4 Satz 6: „Die Zustellung an einen Ersatzempfänger ist zulässig.“
  * § 52 Abs 2 Z 5: „Einem Antrag auf gerichtliche Nutzwertfestsetzung (§ 9 Abs. 2) oder Nutzwertneufestsetzung (§ 9 Abs. 3) sind die Unterlagen beizufügen, aus denen sich die Notwendigkeit der Nutzwertfest- oder -neufestsetzung und - soweit dies urkundlich belegbar ist - die Rechtzeitigkeit des Antrags ergeben.“
  * § 52 Abs 2 Z 6 Satz 1: „In erster und zweiter Instanz können die Parteien selbst vor Gericht handeln und sich durch jede Person vertreten lassen, die volljährig und geschäftsfähig ist und für die in keinem Bereich ein gerichtlicher Erwachsenenvertreter bestellt oder eine gewählte oder gesetzliche Erwachsenenvertretung oder Vorsorgevollmacht wirksam ist.“
  * § 52 Abs 2 Z 6 Satz 2: „In dritter Instanz müssen sich die Parteien entweder durch einen Rechtsanwalt oder Notar oder durch einen Interessenvertreter vertreten lassen.“
  * § 52 Abs 2 Z 6 Satz 3: „Interessenvertreter ist ein Funktionär oder Angestellter eines Vereins, zu dessen satzungsmäßigen Zwecken der Schutz und die Vertretung der Interessen von Wohnungseigentümern und Wohnungseigentumsbewerbern gehören und der sich regelmäßig mit der Beratung seiner Mitglieder in Wohnungseigentumsangelegenheiten in mehr als zwei Bundesländern befasst; er ist zur Vertretung von Parteien in allen Instanzen befugt.“
  * § 52 Abs 3: „In den durch Kundmachung gemäß § 39 Abs. 2 und § 50 MRG bestimmten Gemeinden kann ein Verfahren auf Nutzwertfestsetzung (§ 9 Abs. 2) oder Nutzwertneufestsetzung (§ 9 Abs. 3) bei Gericht nur eingeleitet werden, wenn die Sache vorher bei der Gemeinde anhängig gemacht wurde; diesbezüglich gelten neben Abs. 2 auch § 39 Abs. 3 bis 5 und § 40 MRG.“
* **§ 53 WEG 2002:**
  * § 53: „Für die in § 52 Abs. 1 genannten Verfahren ist die in der Tarifpost 12 lit. c Z 6 GGG bestimmte Pauschalgebühr zu entrichten.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 22. Dezember 2026, Justiz (RIS), mit Text, erste 10 Treffer: § 52 (111 Treffer), § 53 (0 Treffer). Nicht abgefragt: VwGH und VfGH.
Gelesen und gerechnet:

* RS0118450 (§ 52 Abs 1 Z 4, zum Anschein eines Beschlusses): »Besteht der Anschein (Rechtsschein) eines Mehrheitsbeschlusses, ist eine fristgerechte Anfechtung erforderlich, bei deren Unterbleiben der Mangel heilt.«
* RS0117554 (zu § 26 Abs 1 Z 4 WEG 1975): »Nur dann, wenn nicht einmal der Anschein eines solchen Beschlusses besteht, kann eine entsprechende Antragstellung nicht erfolgen.«
* RS0122765 (§ 24 Abs 1): »Nur jene Fragen, die für das rechtswirksame Zustandekommen im Sinn des § 24 Abs 1 WEG erforderlich sind, müssen geklärt werden.«
* RS0108767 (zu §§ 26, 13b WEG 1975, Verwalterkündigung): »Dem Verwalter kommt in dem die Willensbildung der Wohnungseigentümergemeinschaft selbst betreffenden Verfahren«, in der Fortsetzung: keine Parteistellung; als Lesart geführt.
* RS0123011 (§ 52 Abs 2, § 37 Abs 3 MRG, § 78 AußStrG): »dann ist gemäß § 78 Abs 1 2. Satz AußStrG in Verbindung mit § 52 Abs 2 WEG 2002 und § 37 Abs 3 MRG ein Kostenvorbehalt zu machen.«

Nicht übernommen:
* RS0117159 (§ 828 ABGB, Ersetzung der Zustimmung): betrifft das Miteigentum, nicht § 52.
* RS0069653 und RS0070415 (Grenzen des Untersuchungsgrundsatzes im Außerstreitverfahren): Beweis- und Verfahrensführung, im Text des § 52 nicht angesprochen.
* RS0110769 (Anfechtung durch den Verwalter, WEG 1975): Antragsrecht des Verwalters, das § 52 Abs 2 nicht regelt.
* RS0006058 (keine einredeweise Gegenforderung im Außerstreitverfahren): allgemeines Verfahrensrecht ohne Bezug zum Text.
* Die übrigen der 111 Treffer sind nicht gelesen.

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):
* § 52 Abs 1 nennt das Bezirksgericht ohne ‚ausschließlich‘; dass ein anderes Gericht nie zuständig wäre, folgert das Modell nicht.
* § 52 Abs 2 Z 4 Satz 1: Für höchstens sechs Wohnungseigentümer sagt der Satz nichts.
* § 52 Abs 2 Z 4 Satz 2: ‚frühestens nach 30 Tagen‘; am 30. Tag selbst bleibt offen.
* § 52 Abs 2 Z 4 Satz 3: Die Frist ist ein Zeitablauf, keine Handlungsfrist (niemand hat in ihr etwas zu tun); das Ende wird nicht verschoben.
* § 52 Abs 2 Z 6 Satz 3: ‚von Wohnungseigentümern und Wohnungseigentumsbewerbern‘; nur eine der beiden Gruppen bleibt offen.
* § 52 Abs 3 mit § 40 Abs 1 MRG: Die vier Wochen rücken wie in `MRG.Verfahren.anrufungRechtzeitig` auf den nächsten Werktag; ob dort
  § 126 Abs 2 ZPO oder § 903 ABGB mit Art 5 EuFrÜb gilt, ist offen und wirkt nur am Karfreitag.

## Befunde

* **Katalog (`ziffer52_beispiele`):** Die Herabsetzung des Verwalterentgelts ist aus Z 6 ausgenommen und steht nicht im Katalog.
* **Verweis auf das MRG (`mrgVerweis52_beispiele`):** Die Vertretungs- und Anschlagsregeln (§ 37 Abs 3 Z 4 und 9 MRG) sind nicht übernommen; das WEG hat eigene.
* **Interessenvertreter (`vertretung52_beispiele`):** In allen Instanzen befugt (Satz 3), wie in `MRG.Verfahren.vertretungZulaessig`.

**Annahmen:** Zeitangaben in Tagen; die Zählweise der 30 Tage ist `WEG.Frist.Tag.mindestensTageVor` (Tage ab dem Jahr 2000).

## Mutationstest

`tools/mutiere.py`, `-j 2`, 22. Dezember 2026: 149 Mutanten, 139 gültig, 139 getötet, 10 ungültig. Gezielte Mutanten an `parteiEigentuemer52`
und `einzelzustellungErfuellt52` scheitern (Grundlage der Unabhängigkeitssätze).

## Nicht modelliert

* Die allgemeinen Bestimmungen des Außerstreitverfahrens (AußStrG) und die übernommenen Z des § 37 Abs 3 MRG, soweit sie in `MRG.Verfahren` stehen.
* Die Höhe der Gebühr nach TP 12 lit c Z 6 GGG: § 53 nennt sie nicht.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 52, 53 WEG 2002, OGH RS0118450, RS0108767, RS0123011, RS0122765 | `ziffer52_beispiele`, `mrgVerweis52_beispiele`, `vertretung52_beispiele`, `zustellung52_beispiele`, `gemeinde52_beispiele`, `gebuehr53_beispiele`

namespace AustrianLawLean.WEG.VerfahrenGebuehren

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (Fristkalender kalender2026)
open AustrianLawLean.MRG.Verfahren (Instanz Vertreter vertretungZulaessig istInteressenvertreter zustellungVollzogen gerichtsverfahrenEinleitbar
  anrufungRechtzeitig)

/-! ## § 52 Abs 1: Gegenstände und Zuständigkeit -/

/-- Die Angelegenheiten des § 52 Abs 1 nach den Ziffern, dazu die ausdrücklich ausgenommene Herabsetzung und alles übrige. -/
inductive Angelegenheit52 where
  | nutzwert | aenderungUndDuldung | minderheit | beschlussWirksamkeit | ausserordentlicheVeraenderung | verwalterpflichten
  | abrechnungsperiode | verwalterBestellungKuendigung | aufteilungsschluessel | nachfinanzierung | bauInsolvenz
  | herabsetzungVerwalterentgelt | andere
  deriving DecidableEq, Repr

/-- § 52 Abs 1: Die Ziffer der Angelegenheit; `none`, wenn sie nicht genannt ist (bei der Herabsetzung des Verwalterentgelts ausdrücklich
    ausgenommen).

    @key p52/abs1/satz1
    @key p52/abs1/z1
    @key p52/abs1/z2
    @key p52/abs1/z3
    @key p52/abs1/z4
    @key p52/abs1/z5
    @key p52/abs1/z6
    @key p52/abs1/z7
    @key p52/abs1/z8
    @key p52/abs1/z9
    @key p52/abs1/z10
    @key p52/abs1/z11 -/
def ziffer52 : Angelegenheit52 → Option Nat
  | .nutzwert => some 1
  | .aenderungUndDuldung => some 2
  | .minderheit => some 3
  | .beschlussWirksamkeit => some 4
  | .ausserordentlicheVeraenderung => some 5
  | .verwalterpflichten => some 6
  | .abrechnungsperiode => some 7
  | .verwalterBestellungKuendigung => some 8
  | .aufteilungsschluessel => some 9
  | .nachfinanzierung => some 10
  | .bauInsolvenz => some 11
  | .herabsetzungVerwalterentgelt => none
  | .andere => none

/-- Die Ziffern und die Ausnahme. -/
theorem ziffer52_beispiele :
    ziffer52 .nutzwert = some 1 ∧ ziffer52 .aenderungUndDuldung = some 2 ∧ ziffer52 .minderheit = some 3 ∧
    ziffer52 .beschlussWirksamkeit = some 4 ∧ ziffer52 .ausserordentlicheVeraenderung = some 5 ∧ ziffer52 .verwalterpflichten = some 6 ∧
    ziffer52 .abrechnungsperiode = some 7 ∧ ziffer52 .verwalterBestellungKuendigung = some 8 ∧ ziffer52 .aufteilungsschluessel = some 9 ∧
    ziffer52 .nachfinanzierung = some 10 ∧ ziffer52 .bauInsolvenz = some 11 ∧ ziffer52 .herabsetzungVerwalterentgelt = none ∧
    ziffer52 .andere = none := by decide

/-- § 52 Abs 1 Satz 1: Entscheidet im Außerstreitverfahren das für Zivilrechtssachen zuständige Bezirksgericht am Ort der Liegenschaft? Für die
    Angelegenheiten des Katalogs dort ja; sonst sagt der Satz nichts.

    @key p52/abs1/satz1 -/
def zustaendig52 (a : Angelegenheit52) (bezirksgerichtImSprengelDerLiegenschaft : Bool) : Wertung :=
  if (ziffer52 a).isSome ∧ bezirksgerichtImSprengelDerLiegenschaft then .ja else .offen

/-- Katalog und Sprengel zusammen. -/
theorem zustaendig52_beispiele :
    zustaendig52 .nutzwert true = .ja ∧ zustaendig52 .nutzwert false = .offen ∧ zustaendig52 .andere true = .offen := by decide

/-! ## § 52 Abs 2: Besonderheiten -/

/-- Die Stellen des § 37 MRG, auf die § 52 Abs 2 Satz 1 verweisen kann: eine Ziffer des Abs 3 oder der Abs 4. -/
inductive MrgStelle where
  | abs3Ziffer (z : Nat)
  | abs4
  deriving DecidableEq, Repr

/-- § 52 Abs 2 Satz 1: Gelten im wohnungseigentumsrechtlichen Außerstreitverfahren die in § 37 Abs 3 Z 1, 6, 8, 10 bis 19 und Abs 4 MRG genannten
    Besonderheiten? Die übrigen Ziffern nennt der Satz nicht.

    @key p52/abs2/satz1 -/
def mrgVerweis52 : MrgStelle → Bool
  | .abs3Ziffer z => z == 1 || z == 6 || z == 8 || (10 ≤ z && z ≤ 19)
  | .abs4 => true

/-- Die verwiesenen Ziffern und ihre Grenzen. -/
theorem mrgVerweis52_beispiele :
    mrgVerweis52 (.abs3Ziffer 1) = true ∧ mrgVerweis52 (.abs3Ziffer 2) = false ∧ mrgVerweis52 (.abs3Ziffer 4) = false ∧
    mrgVerweis52 (.abs3Ziffer 6) = true ∧ mrgVerweis52 (.abs3Ziffer 7) = false ∧ mrgVerweis52 (.abs3Ziffer 8) = true ∧
    mrgVerweis52 (.abs3Ziffer 9) = false ∧ mrgVerweis52 (.abs3Ziffer 10) = true ∧ mrgVerweis52 (.abs3Ziffer 19) = true ∧
    mrgVerweis52 (.abs3Ziffer 20) = false ∧ mrgVerweis52 .abs4 = true := by decide

/-- Die Parteistellung nach § 52 Abs 2 Z 1 und 2. -/
inductive Parteistellung52 where
  /-- Kommt zu. -/
  | partei
  /-- Nach diesen Ziffern nicht; anderes (§ 37 Abs 5, AußStrG) bleibt unberührt. -/
  | nichtAusDieserRegel
  /-- Unentschieden. -/
  | offen
  deriving DecidableEq, Repr

/-- Die Wertung als Parteistellung. -/
def ausWertung : Wertung → Parteistellung52
  | .ja => .partei
  | .nein => .nichtAusDieserRegel
  | .offen => .offen

/-- § 52 Abs 2 Z 1 erster Halbsatz: Wohnungseigentümer sind Partei, soweit ihre Interessen durch die Entscheidung über den Antrag unmittelbar berührt
    werden können.

    @key p52/abs2/z1 -/
def parteiEigentuemer52 (unmittelbarBeruehrt : Wertung) : Parteistellung52 := ausWertung unmittelbarBeruehrt

/-- § 52 Abs 2 Z 1: Parteistellung des Verwalters. Jedenfalls bei Verfahren über ein Verhalten des Verwalters, sonst wie bei Eigentümern. Geht es um die
    Willensbildung der Gemeinschaft über seine Kündigung, gibt ihm nach RS0108767 (zum WEG 1975) die Lesart `lesartRs0108767` keine Parteistellung.

    @key p52/abs2/z1 -/
def parteiVerwalter52 (unmittelbarBeruehrt : Wertung) (verhaltenDesVerwalters willensbildungUeberKuendigung : Bool)
    (lesartRs0108767 : Wertung := .offen) : Parteistellung52 :=
  if verhaltenDesVerwalters then .partei
  else if willensbildungUeberKuendigung then
    match lesartRs0108767 with
    | .ja => .nichtAusDieserRegel
    | .nein => ausWertung unmittelbarBeruehrt
    | .offen => if unmittelbarBeruehrt = .nein then .nichtAusDieserRegel else .offen
  else ausWertung unmittelbarBeruehrt

/-- Verhalten des Verwalters: immer Partei; sonst nach der Berührung; bei der Kündigung nach der Lesart. -/
theorem parteistellung52_beispiele :
    parteiEigentuemer52 .ja = .partei ∧ parteiEigentuemer52 .nein = .nichtAusDieserRegel ∧ parteiEigentuemer52 .offen = .offen ∧
    parteiVerwalter52 .nein true false = .partei ∧ parteiVerwalter52 .nein true true .ja = .partei ∧
    parteiVerwalter52 .ja false false = .partei ∧ parteiVerwalter52 .nein false false = .nichtAusDieserRegel ∧
    parteiVerwalter52 .ja false true .ja = .nichtAusDieserRegel ∧ parteiVerwalter52 .ja false true .nein = .partei ∧
    parteiVerwalter52 .ja false true = .offen ∧ parteiVerwalter52 .nein false true = .nichtAusDieserRegel := by decide

/-- § 52 Abs 2 Z 2: In den Nutzwertverfahren sind auch die Bewerber Partei, die der Antragsteller bekannt gegeben hat oder die sonst bekannt wurden.

    @key p52/abs2/z2 -/
def parteiBewerber52 (a : Angelegenheit52) (bekanntGegeben sonstBekannt : Bool) : Parteistellung52 :=
  if a = .nutzwert ∧ (bekanntGegeben ∨ sonstBekannt) then .partei else .nichtAusDieserRegel

/-- Nur im Nutzwertverfahren und nur, wenn bekannt. -/
theorem bewerber52_beispiele :
    parteiBewerber52 .nutzwert true false = .partei ∧ parteiBewerber52 .nutzwert false true = .partei ∧
    parteiBewerber52 .nutzwert false false = .nichtAusDieserRegel ∧ parteiBewerber52 .minderheit true true = .nichtAusDieserRegel := by decide

/-- § 52 Abs 2 Z 3: Für die Beiziehung eines im Antrag nicht genannten Wohnungseigentümers reicht es, wenn er zu einem Zeitpunkt, zu dem das noch
    zulässig ist, Sachvorbringen erstatten kann. Sonst offen.

    @key p52/abs2/z3 -/
def beiziehung52 (sachvorbringenMoeglich nochZulaessig : Bool) : Wertung := if sachvorbringenMoeglich ∧ nochZulaessig then .ja else .offen

/-- Beides zusammen reicht. -/
theorem beiziehung52_beispiele : beiziehung52 true true = .ja ∧ beiziehung52 true false = .offen ∧ beiziehung52 false true = .offen := by decide

/-- § 52 Abs 2 Z 4 Satz 1: Zustellungen an mehr als sechs Wohnungseigentümer können durch Anschlag vorgenommen werden.

    @key p52/abs2/z4/satz1 -/
def anschlagMoeglich52 (eigentuemer : Nat) : Wertung := if 6 < eigentuemer then .ja else .offen

/-- Sechs sind nicht mehr als sechs. -/
theorem anschlag52_beispiele : anschlagMoeglich52 7 = .ja ∧ anschlagMoeglich52 6 = .offen := by decide

/-- § 52 Abs 2 Z 4 Satz 2: Darf der Anschlag am Tag `heute` abgenommen werden? Vor Ablauf von 30 Tagen nein, danach ja, am 30. Tag offen.

    @key p52/abs2/z4/satz2 -/
def abnahmeZulaessig52 (anschlag heute : Datum) : Wertung :=
  if !WEG.Frist.Tag.mindestensTageVor anschlag heute 30 then .nein
  else if WEG.Frist.Tag.mindestensTageVor anschlag heute 31 then .ja
  else .offen

/-- Anschlag am 1. 3. 2026: am 30. 3. nein, am 31. 3. offen, am 1. 4. ja. -/
theorem abnahme52_beispiele :
    abnahmeZulaessig52 ⟨2026, 3, 1⟩ ⟨2026, 3, 30⟩ = .nein ∧ abnahmeZulaessig52 ⟨2026, 3, 1⟩ ⟨2026, 3, 31⟩ = .offen ∧
    abnahmeZulaessig52 ⟨2026, 3, 1⟩ ⟨2026, 4, 1⟩ = .ja := by decide +kernel

/-- § 52 Abs 2 Z 4 Satz 3: Wann die Zustellung durch Anschlag vollzogen ist: die des verfahrenseinleitenden Antrags mit Ablauf der 30 Tage, spätere mit
    dem Anschlag (wie `MRG.Verfahren.zustellungVollzogen`, gleicher Wortlaut).

    @key p52/abs2/z4/satz3 -/
def vollzogen52 (verfahrenseinleitend : Bool) (anschlag : Datum) : Datum := zustellungVollzogen verfahrenseinleitend anschlag

/-- Ein Anschlag im Haus. -/
structure Anschlag52 where
  /-- Er wurde angebracht. -/
  angebracht : Bool
  /-- Er wurde vor Ablauf der Frist abgerissen oder beschädigt. -/
  vorzeitigBeschaedigt : Bool
  deriving DecidableEq, Repr

/-- § 52 Abs 2 Z 4 Satz 4: Ein vorzeitiges Abreißen oder Beschädigen des Anschlags lässt die Gültigkeit der Zustellung unberührt. Ob die Zustellung
    sonst gültig ist (mehr als sechs Eigentümer, Einzelzustellung nach Satz 5 und das Übrige), ist die Eingabe `sonstGueltig`; war der Anschlag
    angebracht, bleibt es bei ihr. Ohne Anbringen sagt der Satz nichts.

    @key p52/abs2/z4/satz4 -/
def zustellungGueltig52 (a : Anschlag52) (sonstGueltig : Wertung := .offen) : Wertung := if a.angebracht then sonstGueltig else .offen

/-- Die Beschädigung ändert nichts. -/
theorem beschaedigung_ohne_einfluss52 (a : Anschlag52) (b : Bool) (s : Wertung) :
    zustellungGueltig52 { a with vorzeitigBeschaedigt := b } s = zustellungGueltig52 a s := rfl

/-- Verfahrenseinleitend nach 30 Tagen, sonst sofort; bei angebrachtem Anschlag entscheidet, ob sonst gültig zugestellt ist. -/
theorem zustellung52_beispiele :
    vollzogen52 true ⟨2026, 3, 1⟩ = ⟨2026, 3, 31⟩ ∧ vollzogen52 false ⟨2026, 3, 1⟩ = ⟨2026, 3, 1⟩ ∧
    zustellungGueltig52 ⟨true, true⟩ .ja = .ja ∧ zustellungGueltig52 ⟨true, true⟩ .nein = .nein ∧
    zustellungGueltig52 ⟨true, false⟩ = .offen ∧ zustellungGueltig52 ⟨false, false⟩ .ja = .offen := by decide +kernel

/-- Wer die Einzelzustellung erhält. -/
inductive Empfaenger52 where
  | bestimmter
  | ersatz
  deriving DecidableEq, Repr

/-- Die zusätzliche Zustellung an den bestimmten Wohnungseigentümer. -/
structure Einzelzustellung52 where
  /-- Mit Zustellnachweis. -/
  mitNachweis : Bool
  /-- Wem zugestellt wurde. -/
  an : Empfaenger52
  deriving DecidableEq, Repr

/-- § 52 Abs 2 Z 4 Satz 5 und 6: Der verfahrenseinleitende Antrag ist überdies einem vom Gericht bestimmten Wohnungseigentümer mit Zustellnachweis
    zuzustellen; an einen Ersatzempfänger ist das zulässig. Erfüllt ist das, wenn der Nachweis vorliegt.

    @key p52/abs2/z4/satz5
    @key p52/abs2/z4/satz6 -/
def einzelzustellungErfuellt52 (z : Einzelzustellung52) : Bool := z.mitNachweis

/-- Die Ersatzzustellung steht der Zustellung an den Bestimmten gleich. -/
theorem ersatzzustellung52 (z : Einzelzustellung52) (e : Empfaenger52) :
    einzelzustellungErfuellt52 { z with an := e } = einzelzustellungErfuellt52 z := rfl

/-- Ohne Nachweis nicht. -/
theorem einzelzustellung52_beispiele :
    einzelzustellungErfuellt52 ⟨true, .ersatz⟩ = true ∧ einzelzustellungErfuellt52 ⟨false, .bestimmter⟩ = false := by decide

/-- § 52 Abs 2 Z 5: Sind die Unterlagen beigefügt, die ein Antrag auf Nutzwert- oder Nutzwertneufestsetzung braucht (Notwendigkeit, und soweit
    urkundlich belegbar die Rechtzeitigkeit)?

    @key p52/abs2/z5 -/
def unterlagenVollstaendig52 (notwendigkeit rechtzeitigkeitBelegbar rechtzeitigkeitBeigefuegt : Bool) : Bool :=
  notwendigkeit && (!rechtzeitigkeitBelegbar || rechtzeitigkeitBeigefuegt)

/-- Belegbar, aber nicht beigefügt fehlt; nicht belegbar fehlt nichts. -/
theorem unterlagen52_beispiele :
    unterlagenVollstaendig52 true true true = true ∧ unterlagenVollstaendig52 true true false = false ∧
    unterlagenVollstaendig52 true false false = true ∧ unterlagenVollstaendig52 false false true = false := by decide

/-- § 52 Abs 2 Z 6 Satz 1 und 2: In erster und zweiter Instanz selbst handeln, in dritter nicht.

    @key p52/abs2/z6/satz1
    @key p52/abs2/z6/satz2 -/
def selbstHandeln52 : Instanz → Wertung
  | .erste => .ja
  | .zweite => .ja
  | .dritte => .nein

/-- § 52 Abs 2 Z 6: Vertretung wie `MRG.Verfahren.vertretungZulaessig` (Sätze 1 bis 3 haben in dem, was die Funktion rechnet, den Wortlaut des § 37
    Abs 3 Z 9 MRG; der Interessenvertreter ist in allen Instanzen befugt). Wer Interessenvertreter ist, sagt `interessenvertreter52`.

    @key p52/abs2/z6/satz1
    @key p52/abs2/z6/satz2
    @key p52/abs2/z6/satz3 -/
def vertretung52 (instanz : Instanz) (v : Vertreter) (volljaehrigGeschaeftsfaehigOhneVertretung : Bool) : Option Bool :=
  vertretungZulaessig instanz v volljaehrigGeschaeftsfaehigOhneVertretung

/-- Dritte Instanz nur Anwalt, Notar, Interessenvertreter; Interessenvertreter auch davor ohne Weiteres. -/
theorem vertretung52_beispiele :
    selbstHandeln52 .erste = .ja ∧ selbstHandeln52 .zweite = .ja ∧ selbstHandeln52 .dritte = .nein ∧
    vertretung52 .erste .interessenvertreter false = some true ∧ vertretung52 .erste .andere false = none ∧
    vertretung52 .zweite .andere true = some true ∧ vertretung52 .dritte .andere true = some false ∧
    vertretung52 .dritte .notar false = some true := by decide

/-- § 52 Abs 2 Z 6 Satz 3: Interessenvertreter ist ein Funktionär oder Angestellter eines Vereins, zu dessen Zwecken Schutz und Vertretung der
    Interessen von Wohnungseigentümern und Wohnungseigentumsbewerbern gehören und der sich in mehr als zwei Bundesländern regelmäßig mit der
    Beratung befasst (`MRG.Verfahren.istInteressenvertreter`). Nur eine der beiden Gruppen als Zweck: offen.

    @key p52/abs2/z6/satz3 -/
def interessenvertreter52 (funktionaerOderAngestellter schutzEigentuemer schutzBewerber : Bool) (bundeslaender : Nat) : Wertung :=
  if istInteressenvertreter funktionaerOderAngestellter (schutzEigentuemer && schutzBewerber) bundeslaender then .ja
  else if istInteressenvertreter funktionaerOderAngestellter (schutzEigentuemer || schutzBewerber) bundeslaender then .offen
  else .nein

/-- Zwei Bundesländer reichen nicht; eine Gruppe ist offen. -/
theorem interessenvertreter52_beispiele :
    interessenvertreter52 true true true 3 = .ja ∧ interessenvertreter52 true true true 2 = .nein ∧
    interessenvertreter52 true true false 3 = .offen ∧ interessenvertreter52 true false true 3 = .offen ∧
    interessenvertreter52 true false false 3 = .nein ∧ interessenvertreter52 false true true 3 = .nein := by decide

/-! ## § 52 Abs 3: Gemeinde vor Gericht -/

/-- § 52 Abs 3: In den durch Kundmachung bestimmten Gemeinden kann die Nutzwert- oder Nutzwertneufestsetzung bei Gericht nur eingeleitet werden, wenn
    die Sache vorher bei der Gemeinde anhängig war (`MRG.Verfahren.gerichtsverfahrenEinleitbar`); zu anderen Angelegenheiten sagt Abs 3 nichts.

    @key p52/abs3 -/
def gerichtsantrag52 (a : Angelegenheit52) (kundmachungsGemeinde vorherBeiGemeinde : Bool) : Wertung :=
  if a = .nutzwert then gerichtsverfahrenEinleitbar kundmachungsGemeinde vorherBeiGemeinde else .offen

/-- § 52 Abs 3 mit § 40 Abs 1 MRG: Ist die Anrufung des Gerichts nach der Entscheidung der Gemeinde rechtzeitig? Gerechnet wie
    `MRG.Verfahren.anrufungRechtzeitig` (vier Wochen, Ende an einem freien Tag rückt).

    @key p52/abs3 -/
def anrufung52 (k : Fristkalender) (zustellung anrufung : Datum) : Wertung := anrufungRechtzeitig k zustellung anrufung

/-- Zustellung am 14. 2. 2026: 14. 3. ist ein Samstag, der Montag 16. noch rechtzeitig, der 17. zu spät. Gemeinde nur beim Nutzwert. -/
theorem gemeinde52_beispiele :
    gerichtsantrag52 .nutzwert true false = .nein ∧ gerichtsantrag52 .nutzwert true true = .offen ∧
    gerichtsantrag52 .nutzwert false false = .offen ∧ gerichtsantrag52 .minderheit true false = .offen ∧
    anrufung52 kalender2026 ⟨2026, 2, 14⟩ ⟨2026, 3, 14⟩ = .ja ∧ anrufung52 kalender2026 ⟨2026, 2, 14⟩ ⟨2026, 3, 16⟩ = .ja ∧
    anrufung52 kalender2026 ⟨2026, 2, 14⟩ ⟨2026, 3, 17⟩ = .nein ∧ anrufung52 kalender2026 ⟨2026, 2, 10⟩ ⟨2026, 3, 11⟩ = .nein := by decide +kernel

/-! ## Rechtsprechung zu § 52 -/

/-- Wie ein Beschluss anzugreifen ist. -/
inductive Beschlussangriff where
  /-- Fristgerechte Anfechtung nötig, sonst Heilung. -/
  | anfechtung
  /-- Unheilbare Nichtigkeit, kein Antrag zur Bekämpfung. -/
  | nichtig
  deriving DecidableEq, Repr

/-- RS0118450 und RS0117554: Besteht der Anschein eines Mehrheitsbeschlusses, ist eine fristgerechte Anfechtung nötig, sonst heilt der Mangel; ohne
    Anschein ist unheilbare Nichtigkeit anzunehmen. -/
def beschlussangriff (anschein : Bool) : Beschlussangriff := if anschein then .anfechtung else .nichtig

/-- Mit und ohne Anschein. -/
theorem beschlussangriff_beispiele : beschlussangriff true = .anfechtung ∧ beschlussangriff false = .nichtig := by decide

/-- RS0122765: Nur die Fragen, die für das rechtswirksame Zustandekommen nach § 24 Abs 1 erforderlich sind, sind zu klären; die im
    Anfechtungsverfahren zu klärenden sind diesem vorbehalten. `ja`: als Vorfrage zu klären. -/
def vorfrageZuKlaeren (fuerZustandekommenErforderlich : Bool) : Wertung := if fuerZustandekommenErforderlich then .ja else .nein

/-- Erforderlich ja, sonst nein. -/
theorem vorfrage52_beispiele : vorfrageZuKlaeren true = .ja ∧ vorfrageZuKlaeren false = .nein := by decide

/-- RS0123011: Hebt der OGH im Revisionsrekurs auf und trägt dem Erstgericht die Einleitung des Verfahrens über den Sachantrag auf, ist ein
    Kostenvorbehalt zu machen. Zu anderen Verläufen sagt der Rechtssatz nichts. -/
def kostenvorbehalt (stattgebenderRevisionsrekurs aufgehobenUndAufgetragen : Bool) : Wertung :=
  if stattgebenderRevisionsrekurs ∧ aufgehobenUndAufgetragen then .ja else .offen

/-- Beides nötig. -/
theorem kostenvorbehalt_beispiele :
    kostenvorbehalt true true = .ja ∧ kostenvorbehalt true false = .offen ∧ kostenvorbehalt false true = .offen := by decide

/-! ## § 53: Gerichtsgebühren -/

/-- § 53: Für die Verfahren des § 52 Abs 1 ist die Pauschalgebühr nach TP 12 lit c Z 6 GGG zu entrichten; für andere sagt § 53 nichts.

    @key p53/t1 -/
def pauschalgebuehr53 (a : Angelegenheit52) : Wertung := if (ziffer52 a).isSome then .ja else .offen

/-- Katalog ja, sonst offen. -/
theorem gebuehr53_beispiele :
    pauschalgebuehr53 .nutzwert = .ja ∧ pauschalgebuehr53 .bauInsolvenz = .ja ∧
    pauschalgebuehr53 .herabsetzungVerwalterentgelt = .offen ∧ pauschalgebuehr53 .andere = .offen := by decide

end AustrianLawLean.WEG.VerfahrenGebuehren
