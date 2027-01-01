import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Fassungsstichtag
import AustrianLawLean.Grundlagen.Lebensalter

/-!
# Sperrgebietsgesetz 2002: Sperrgebiet, Betreten, Fotografieren, Verwaltungsübertretung (§§ 1 bis 6a, 7 Abs 1)

Keine Rechtsauskunft. Siehe README.

Bund, Gesetzesnummer 20001749 (SperrGG 2002). Modelliert ist der am 1. Jänner 2027 geltende Wortlaut (Abruf 2026-12-31; Gesamttext). Die Fassungsstichtage (`stichtagPar…`) sind die Tage, ab denen der Wortlaut der aktuellen Dokumentnummer gilt. Davor antwortet
jede Funktion mit `offen`, weil die früheren Fassungen nicht gelesen sind (`Fassungsstichtag.seit`).

Dokumentnummern der aktuellen Fassungen: § 1 `NOR40218222` (seit 2019-12-01), § 2 `NOR40218223` (seit 2019-12-01), § 3 `NOR40155553`
(seit 2014-01-01), § 4 `NOR40155554` (seit 2014-01-01), § 5 `NOR40155555` (seit 2014-01-01), § 6a `NOR40218224` (seit 2019-12-01), § 7 `NOR40218225`
(seit 2019-10-26).

## Modelliert

* § 1 Abs 1 Z 1 lit a bis c und Z 2, Schlussteil (Erklärung „nach Maßgabe militärischer Erfordernisse“, Gebiet „zur Verfügung“): `erklaerungZulaessig`.
* § 1 Abs 2 (der Zeitraum einer Z-2-Erklärung darf nicht über die Verfügbarkeit des Gebiets hinausgehen): `zeitraumZulaessig`.
* § 2 Abs 2 (Z 2: gilt als kundgemacht mit Ablauf des Tages des Anschlags): `z2WirksamAb`, `z2GiltAm`.
* § 2 Abs 1 (Z 1: sechs Monate Anschlag): `anschlagLaeuft`. Der Text knüpft an den Anschlag keine Rechtsfolge; er ist eine Ordnungsvorschrift
  und kein Ausschlussgrund für die Verordnung.
* § 3 Abs 1, 2 und 4 (Betreten und Befahren; Ausnahmen; Gestattung): `betretenErgebnis`.
* § 4 Abs 1 bis 3 (Fotografieren, Filmen, zeichnerische Darstellung): `fotografierenErgebnis`.
* § 5 Abs 1 bis 3 (Verwaltungsübertretung, Strafrahmen, Versuch, Verfall): `uebertretung`, `strafart`, `versuchStrafbar`, `gegenstandVerfaellt`,
  `geraetVerfaellt`.
* § 6a Abs 1 (Zuständigkeit des Militärkommandos): `bescheidZustaendig`.
* § 7 Abs 1 (Vollziehungsmaßnahmen vor dem Inkrafttreten, außenwirksame Maßnahmen erst mit dem Inkrafttreten): `vollziehungDarf`,
  `aussenwirkungDarf`.

## Nicht modelliert

@nicht-modelliert 20001749/p1/abs3: Zuständigkeit des Bundesministers; keine Folge für Verbot oder Strafe.
@nicht-modelliert 20001749/p1/abs4: Befugnis zur Datenverarbeitung; keine Folge für Verbot oder Strafe.
@nicht-modelliert 20001749/p1/abs5: Sprachregel.
@nicht-modelliert 20001749/p2/abs2/s1/satz2: Vermerk des Tages auf dem Anschlag; Ordnungsvorschrift ohne Folge.
@nicht-modelliert 20001749/p2/abs2/s1/satz3: keine Kundmachung im Bundesgesetzblatt nötig; ändert den Wirkungstag nicht.
@nicht-modelliert 20001749/p2/abs3: Inhalt der Verordnung und Auflage der Pläne; Folge ohne Rechtsfolge für das Verbot.
@nicht-modelliert 20001749/p2/abs4: Kennzeichnung in der Natur; der Text knüpft an ihr Fehlen keine Folge.
@nicht-modelliert 20001749/p3/abs3: Verständigungspflicht der Organe; Folge für das Betretungsrecht nicht angeordnet.
@nicht-modelliert 20001749/p3/abs5: Feststellung mit Bescheid; Verfahrensrecht.
@nicht-modelliert 20001749/p3/abs6: Zuständigkeit der militärischen Dienststelle; die Zustimmung ist Eingabe.
@nicht-modelliert 20001749/p4/abs4: Feststellung mit Bescheid; Verfahrensrecht.
@nicht-modelliert 20001749/p6a/abs2: Eintritt des Ministers im Verfahren vor dem Bundesverwaltungsgericht; Verfahrensrecht.
@nicht-modelliert 20001749/p6a/abs3: Revisionsrecht des Ministers; Verfahrensrecht.

* § 1 Abs 3 (Erklärung durch den Bundesminister): Organisation, keine eigene Frist oder Zahl.
* § 1 Abs 4 (Datenverarbeitung) und § 1 Abs 5 (Geschlechter der Ausdrücke): eine Befugnis der Behörden bzw. eine Sprachregel, ohne Rechtsfolge.
* § 3 Abs 5 und § 4 Abs 4 (Feststellung der Gestattung mit Bescheid): Verfahrensrecht; die Gestattung gilt nach dem Modell
  schon ab der Zustimmung (Lesart), auch vor einem Bescheid.
* § 2 Abs 3 und 4 (Anschlagstellen, Planunterlagen, Kennzeichnung): Ordnungsvorschriften.
* § 3 Abs 3 (Verständigung der militärischen Dienststelle durch Organe): eine Pflicht ohne Rechtsfolge für das Betreten.
* § 3 Abs 6 und § 6a Abs 2 und 3 (zuständige militärische Dienststelle, Eintritt des Ministers, Revisionsrecht): Zuständigkeit und
  Verfahren; nur § 6a Abs 1 hat ein Ergebnis, das hier gerechnet wird.
* Das Fotografierverbot des § 4 Abs 1 knüpft an das Objekt an (Sperrgebiet, Teil davon, militärische Einrichtung darin), nicht an den Standort
  der Person; es gilt nach dem Wortlaut auch für Aufnahmen von außen und mit einer Drohne. Das Luftfahrtrecht daneben ist nicht geprüft.
* Zutrittsrechte aus anderem Recht (etwa der Volksanwaltschaft) sind nicht geprüft; das Modell gibt für sie `verboten` aus.
* § 5 Abs 1 Satz 1, Schlussteil (Zuständigkeit der Bezirksverwaltungsbehörde oder der Landespolizeidirektion): Zuständigkeit ohne Ergebnis
  für die Strafbarkeit; Verfolgungsverjährung und das allgemeine Verwaltungsstrafrecht (VStG) gelten daneben und sind nicht gerechnet.
* § 6 (Verweisungen auf die jeweils geltende Fassung) und § 9 (Vollziehung): keine eigene Rechtsfolge.
* § 7 Abs 2 bis 8 (Inkrafttreten einzelner Fassungen): nur als Stichtage oben, nicht als eigene Funktionen.
* § 8 (Verordnungen und Bescheide nach dem früheren Recht gelten als nach diesem Bundesgesetz erlassen): Übergangsregel, bestehende
  Verordnungen sind Eingaben und hier nicht geprüft.

## Geltungsbeginn

Die Funktionen mit einem Datum geben `offen` vor dem Stichtag ihrer Vorschrift; die Bool-Funktionen ohne Fassungsstichtag (`anschlagLaeuft`, `vollziehungDarf`, `aussenwirkungDarf`) rechnen nur den Wortlaut. Die Vorfassungen (2002, 2009, 2012, 2014, 2019) sind nicht gelesen,
außer dass die Stichtage der Übergangsbestimmungen (§ 7 Abs 2 bis 8) angegeben sind.

## Rechtsprechung

Suche im RIS am 2027-01-01 (Rechtssätze): „Sperrgebiet“ ohne Treffer (Justiz). Der Index der Suche (Vwgh, Lvwg, Vfgh) findet unter dem Titel
‚Sperrgebietsgesetz‘ keinen Rechtssatz. Ohne Rechtsprechung sind die Lesarten dieses Moduls nicht bestätigt.

## Befunde

* Ein Verbot ohne Sperrgebiet gibt es nicht (`betretenErgebnis` mit `false` ist `nichtSperrgebiet`).
* Die Ausnahme des § 3 Abs 2 Z 2 (Rechnungshof, Arbeitsinspektion, Land- und Forstwirtschaftsinspektion) gilt für das Betreten, nicht für das
  Fotografieren: § 4 Abs 2 Z 2 nennt diese Stellen nicht. Die Liste ist als abschließend gelesen (Lesart, siehe unten).
* Eine Gestattung zum Fotografieren, die befristet ist, endet am letzten Tag der Befristung. Die Verletzung der Befristung ist nach § 5 Abs 1
  Z 3 eine Verwaltungsübertretung (`uebertretung` mit `auflageVerletzt`).

## Lesarten

* Die Listen der Ausnahmen in § 3 Abs 2 und § 4 Abs 2 sind abschließend, weil sie als Ausnahmen vom Verbot formuliert sind (Abs 2: „Das Verbot nach Abs. 1 gilt nicht“).
* Zustimmung und Widerruf einer Gestattung sind Tatsachen zum geprüften Tag; ein Beginn der Gestattung ist nicht modelliert.
* Die Erklärung nach § 1 Abs 1 setzt voraus, dass das Gebiet dem Bundesheer zur Verfügung steht (Tatsache, Eingabe `verfuegbar`).
* Das Truppenstatut der Partnerschaft für den Frieden (BGBl. III Nr. 136/1998) gilt nach § 4 des Truppenaufenthaltsgesetzes unberührt; das SperrGG kennt keinen Vorbehalt dafür. Die Eingaben dieses Moduls sind davon unabhängig.
* „Bis“ bei der Befristung und beim Zeitraum des § 1 Abs 2 zählt den letzten Tag mit.
* § 2 Abs 2: die Verordnung gilt als kundgemacht mit Ablauf des Tages des Anschlags; sie wirkt ab dem folgenden Tag.
* § 2 Abs 1 (sechs Monate): der Anschlag läuft bis vor dem gleichen Tag des sechsten Monats danach; für den Monatsschluss gilt die Klemmregel
  von `Datum.plusMonate` (31. August 2027 plus sechs Monate ist der 29. Februar 2028), die der Text nicht ausdrücklich nennt. Gegenlesart:
  Der gleiche Tag des sechsten Monats zählt noch mit.
* § 5 Abs 1: „oder“ zwischen Geld- und Freiheitsstrafe heißt, dass eine von beiden verhängt wird; nur bei überwiegenden erschwerenden Umständen
  beide nebeneinander.
* „Sechs Wochen“ in § 5 Abs 1 sind 42 Tage.
* **Strafmündigkeit (§ 4 Abs 1 VStG):** Wer zur Tatzeit das 14. Lebensjahr noch nicht vollendet hat, ist nicht strafbar. Gerechnet wird
  tagesgenau nach VwGH 84/03/0354 (`Grundlagen.Datum.vollendetNachAblauf`): am 14. Geburtstag selbst noch nicht.

## Zitate

* § 3 Abs 1: „Das Betreten und Befahren eines Sperrgebietes ist verboten.“
* § 5 Abs 1 (Ausschnitt): „mit Geldstrafe bis zu 2 200 Euro oder mit Freiheitsstrafe bis zu sechs Wochen zu bestrafen“.
* § 5 Abs 1 (Ausschnitt): „Überwiegen erschwerende Umstände, so sind Geld- und Freiheitsstrafen nebeneinander zu verhängen.“
* § 7 Abs 1 (Ausschnitt): „dürfen bereits von dem Tag an gesetzt werden, der der Kundmachung der durchzuführenden Gesetzesbestimmung folgt“.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 1 bis 6a SperrGG 2002 (Erklärung, Zeitraum, Anschlag, Betreten, Fotografieren, Strafrahmen, Verfall, Zuständigkeit) | `sperrg_rechnungshof_betreten_ja_fotografieren_nein`, `sperrg_strafart_nebeneinander_nur_erschwerend`

set_option autoImplicit false

namespace AustrianLawLean.SperrG

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Wertung.Wertung (und ofBool)
open AustrianLawLean.Grundlagen.Fassungsstichtag (seit)

/-! ## Fassungsstichtage -/

/-- § 1 (`NOR40218222`), seit 1. Dezember 2019. -/
def stichtagPar1 : Datum := ⟨2019, 12, 1⟩

/-- § 2 (`NOR40218223`), seit 1. Dezember 2019. -/
def stichtagPar2 : Datum := ⟨2019, 12, 1⟩

/-- § 3 (`NOR40155553`), seit 1. Jänner 2014. -/
def stichtagPar3 : Datum := ⟨2014, 1, 1⟩

/-- § 4 (`NOR40155554`), seit 1. Jänner 2014. -/
def stichtagPar4 : Datum := ⟨2014, 1, 1⟩

/-- § 5 (`NOR40155555`), seit 1. Jänner 2014 (Vorfassung seit 1. September 2012, nicht gelesen). -/
def stichtagPar5 : Datum := ⟨2014, 1, 1⟩

/-- § 6a (`NOR40218224`), seit 1. Dezember 2019. -/
def stichtagPar6a : Datum := ⟨2019, 12, 1⟩

/-! ## § 1: Sperrgebiet und Erklärung -/

/-- Die Gebietsarten des § 1 Abs 1: Z 1 (ständig) mit lit a bis c, Z 2 (vorübergehend, scharfer Schuss). -/
inductive Gebietsart where
  /-- Z 1 lit a: militärisches Übungsgelände (Truppenübungsplatz). -/
  | uebungsgelaende
  /-- Z 1 lit b: Gebiet zur Errichtung oder Erhaltung militärischer Anlagen. -/
  | anlagenGebiet
  /-- Z 1 lit c: militärischer Bereich, sofern der Aufenthalt in ihm mit Gefahr für Leben oder Gesundheit von Personen verbunden ist. -/
  | gefahrenBereich
  /-- Z 2: vorübergehend zur Durchführung militärischer Übungen mit scharfem Schuss. -/
  | scharferSchuss
  deriving DecidableEq, Repr

/-- Erfasst die Gebietsart den Tatbestand des § 1 Abs 1? Nur lit c hängt an einer Tatsache (der Gefahr für Leben oder Gesundheit).
    Die Gefahr ist eine Eingabe, keine Voreinstellung.

    @key 20001749/p1/abs1/z1 -/
def erfasstFeststehend (art : Gebietsart) (gefahr : Bool) : Bool :=
  match art with
  | .gefahrenBereich => gefahr
  | _ => true

/-- § 1 Abs 1 (Schlussteil): ein erfasstes Gebiet „kann nach Maßgabe militärischer Erfordernisse durch Verordnung zum Sperrgebiet erklärt
    werden“. Gebiet, das dem Bundesheer nicht zur Verfügung steht (`verfuegbar`, Tatsache, § 1 Abs 1 Satz 1), ist `nein`. Ist die Gebietsart
    nicht erfasst, ist die Erklärung ebenfalls `nein`, auch wenn das Erfordernis offen ist (feststehend schlägt offen).
    Sonst hängt die Antwort am Erfordernis (Wertung ohne Voreinstellung). Ab dem Stichtag der Fassung, davor `offen`.

    @key 20001749/p1/abs1/satz1
    @key 20001749/p1/abs1/z2
    @key 20001749/p1/abs1/s1 -/
def erklaerungZulaessig (art : Gebietsart) (gefahr verfuegbar : Bool) (erfordernis : Wertung) (tag : Datum) : Wertung :=
  seit stichtagPar1 tag (if !verfuegbar then .nein else if erfasstFeststehend art gefahr then erfordernis else .nein)

/-- § 1 Abs 2: der Zeitraum einer Erklärung nach Z 2 darf nicht über den Zeitraum hinausgehen, für den das Gebiet dem Bundesheer zur Verfügung
    steht. Lesart: Beginn und Ende beider Zeiträume zählen mit (der letzte Tag darf noch im Zeitraum liegen).

    @key 20001749/p1/abs2 -/
def zeitraumZulaessig (verfuegbarVon verfuegbarBis erklaertVon erklaertBis tag : Datum) : Wertung :=
  seit stichtagPar1 tag (if erklaertBis.lt erklaertVon then .offen
    else ofBool (verfuegbarVon.le erklaertVon && erklaertBis.le verfuegbarBis))

/-! ## § 2: Anschlag und Kundmachung -/

/-- § 2 Abs 2 Satz 2 (Schlussteil): eine Verordnung nach Z 2 „gilt als kundgemacht mit Ablauf des Tages“, an dem sie an der Amtstafel des
    Bundesministeriums für Landesverteidigung angeschlagen wird. Lesart: Sie wirkt ab dem folgenden Tag (der Text sagt nur „kundgemacht“).

    @key 20001749/p2/abs2/s1/satz1 -/
def z2WirksamAb (anschlag : Datum) : Datum := anschlag.folgetag

/-- § 2 Abs 2 (Z 2): die Verordnung gilt am Tag, wenn sie schon wirkt, der Tag im Zeitraum der Erklärung liegt (`von` bis `bis`, eingeschlossen; Lesart).

    @key 20001749/p2/abs2/satz1
    @key 20001749/p2/abs2/z1
    @key 20001749/p2/abs2/z2 -/
def z2GiltAm (anschlag von bis tag : Datum) : Wertung :=
  seit stichtagPar2 tag (ofBool ((z2WirksamAb anschlag).le tag && von.le tag && tag.le bis))

/-- § 2 Abs 1 (Z 1): die Verordnung ist „für die Dauer von sechs Monaten anzuschlagen“. Lesart: der Anschlag läuft vom Tag des Anschlags an bis vor
    dem gleichen Tag des sechsten Monats danach; `plusMonate` klemmt den Monatstag (aus dem 31. August 2027 wird der
    29. Februar 2028). Gegenlesart: Der gleiche Tag des sechsten Monats zählt noch mit. Der Text knüpft an den Anschlag
    keine Rechtsfolge, daher ist es eine Ordnungsvorschrift und kein Ausschlussgrund für die Verordnung.

    @key 20001749/p2/abs1 -/
def anschlagLaeuft (anschlag tag : Datum) : Bool :=
  anschlag.le tag && tag.lt (anschlag.plusMonate 6)

/-! ## § 3 und § 4: Betreten, Befahren, Fotografieren -/

/-- Ergebnis des Verbots nach § 3 Abs 1 (Betreten, Befahren) oder § 4 Abs 1 (Fotografieren, Filmen, zeichnerische Darstellung). -/
inductive Verbot where
  /-- Das Verbot gilt: keine Ausnahme nach Abs 2 steht fest und keine Gestattung gilt. -/
  | verboten
  /-- Das Verbot gilt nicht, weil eine Ausnahme nach Abs 2 feststeht. -/
  | ausgenommen
  /-- Die Gestattung nach Abs 4 bzw. Abs 3 gilt an dem Tag. -/
  | gestattet
  /-- Kein Sperrgebiet betroffen: das Verbot hat hier keinen Gegenstand. -/
  | nichtSperrgebiet
  /-- Nicht entschieden: die Ausnahme Z 1 hängt an einer offenen Wertung. -/
  | offen
  deriving DecidableEq, Repr

/-- Eine Person, soweit die Ausnahmen des § 3 Abs 2 und des § 4 Abs 2 sie betreffen. Keine Felder mit Voreinstellung: jede Tatsache ist anzugeben. -/
structure Person where
  /-- Österreichische Staatsbürgerschaft (Tatsache). -/
  oesterreichischerStaatsbuerger : Bool
  /-- „in Wahrnehmung militärischer Angelegenheiten“ (§ 3 Abs 2 Z 1, § 4 Abs 2 Z 1): eine Wertung, ob die Tätigkeit dazu gehört. -/
  militaerischeAngelegenheit : Wertung
  /-- Organ einer Stelle nach § 3 Abs 2 Z 2 (Rechnungshof, Gerichte, Staatsanwaltschaften, Sicherheits-, Finanzstraf- und Abgabenbehörden,
      Arbeitsinspektion, Land- und Forstwirtschaftsinspektion), das dort eine Amtshandlung vorzunehmen hat (Tatsache). -/
  organBetreten : Bool
  /-- Organ einer Stelle nach § 4 Abs 2 Z 2 (Gerichte, Staatsanwaltschaften, Sicherheits-, Finanzstraf- und Abgabenbehörden) im Zusammenhang
      mit einer Amtshandlung (Tatsache). Die Arbeitsinspektion, die Land- und Forstwirtschaftsinspektion und der Rechnungshof fehlen hier. -/
  organFotografieren : Bool

/-- Eine Gestattung nach § 3 Abs 4 bzw. § 4 Abs 3 (Tatsachen): Zustimmung der zuständigen militärischen Dienststelle, ob sie widerrufen ist, und
    ob sie befristet ist. -/
structure Gestattung where
  /-- Die Zustimmung der zuständigen militärischen Dienststelle liegt vor. -/
  zustimmung : Bool
  /-- Die Gestattung ist widerrufen (§ 3 Abs 4 Satz 3, § 4 Abs 3 Satz 3). -/
  widerrufen : Bool
  /-- Letzter Tag der Befristung (eingeschlossen, Lesart); `none` heißt: nicht befristet. -/
  befristetBis : Option Datum

/-- Die Gestattung gilt am Tag: Zustimmung da, nicht widerrufen, und der Tag liegt nicht nach der Befristung. Lesart: der Text nennt keinen
    Beginn; Zustimmung und Widerruf sind Tatsachen zum geprüften Tag, ein Beginn ist nicht modelliert. -/
def Gestattung.giltAm (g : Gestattung) (tag : Datum) : Bool :=
  g.zustimmung && !g.widerrufen && (match g.befristetBis with
    | none => true
    | some bis => tag.le bis)

/-- Auswertung des Verbots für Betreten (§ 3) und Fotografieren (§ 4) mit demselben Aufbau. Reihenfolge: Feststehendes schlägt Offenes.
    1. Vor dem Stichtag `offen`. 2. Kein Sperrgebiet: `nichtSperrgebiet`. 3. Ein Organ mit Amtshandlung: `ausgenommen`.
    4. Ein Staatsbürger in militärischer Angelegenheit (Wertung ja): `ausgenommen`. 5. Eine gültige Gestattung: `gestattet`.
    6. Ist die Ausnahme Z 1 offen: `offen`. 7. Sonst `verboten`. -/
def verbotAuswerten (stichtag : Datum) (sperrgebiet organ : Bool) (p : Person) (g : Option Gestattung) (tag : Datum) : Verbot :=
  if tag.lt stichtag then .offen
  else if !sperrgebiet then .nichtSperrgebiet
  else if organ then .ausgenommen
  else
    let z1 := und (ofBool p.oesterreichischerStaatsbuerger) p.militaerischeAngelegenheit
    let gestattet : Bool := match g with
      | some x => x.giltAm tag
      | none => false
    match z1 with
    | .ja => .ausgenommen
    | _ => if gestattet then .gestattet else if z1 = .offen then .offen else .verboten

/-- § 3 Abs 1, 2 und 4: Betreten oder Befahren eines Sperrgebietes. `sperrgebiet` ist die Tatsache, dass die Stelle in einem wirksamen
    Sperrgebiet liegt. Ab dem Stichtag der Fassung (2014), davor `offen`.

    @key 20001749/p3/abs1
    @key 20001749/p3/abs2
    @key 20001749/p3/abs4 -/
def betretenErgebnis (sperrgebiet : Bool) (p : Person) (g : Option Gestattung) (tag : Datum) : Verbot :=
  verbotAuswerten stichtagPar3 sperrgebiet p.organBetreten p g tag

/-- § 4 Abs 1, 2 und 3: Fotografieren, Filmen oder zeichnerische Darstellung eines Sperrgebietes, eines Teiles davon oder einer militärischen
    Einrichtung darin. Es gilt dieselbe Auswertung, aber mit der kürzeren Organliste des § 4 Abs 2 Z 2.

    @key 20001749/p4/abs1
    @key 20001749/p4/abs2
    @key 20001749/p4/abs3 -/
def fotografierenErgebnis (sperrgebiet : Bool) (p : Person) (g : Option Gestattung) (tag : Datum) : Verbot :=
  verbotAuswerten stichtagPar4 sperrgebiet p.organFotografieren p g tag

/-! ## § 5: Verwaltungsübertretung, Strafrahmen, Verfall -/

/-- Ausgewiesene Konstante. § 5 Abs 1 Satz 1: Geldstrafe bis 2 200 Euro, in Cent (Fassung seit 2014). -/
def geldstrafeHoechstCent : Nat := 220000

/-- Ausgewiesene Konstante. § 5 Abs 1 Satz 1: Freiheitsstrafe bis sechs Wochen, in Tagen (Lesart: sechs mal sieben Tage). -/
def freiheitsstrafeHoechstTage : Nat := 42

/-- Die Art der Strafe nach § 5 Abs 1. -/
inductive Strafart where
  /-- Geldstrafe oder Freiheitsstrafe, nicht beide (Lesart des „oder“ im ersten Satz). -/
  | eineVonBeiden
  /-- Geld- und Freiheitsstrafe nebeneinander (zweiter Satz, bei überwiegenden erschwerenden Umständen). -/
  | beideNebeneinander
  /-- Nicht entschieden. -/
  | offen
  deriving DecidableEq, Repr

/-- § 5 Abs 1 Satz 2: „Überwiegen erschwerende Umstände, so sind Geld- und Freiheitsstrafen nebeneinander zu verhängen.“ Die Wertung
    `erschwerend` hat keine Voreinstellung.

    @key 20001749/p5/abs1/s1 -/
def strafart (erschwerend : Wertung) (tag : Datum) : Strafart :=
  if tag.lt stichtagPar5 then .offen
  else match erschwerend with
    | .ja => .beideNebeneinander
    | .nein => .eineVonBeiden
    | .offen => .offen

/-- § 4 Abs 1 VStG: Wer am Tattag das 14. Lebensjahr noch nicht vollendet hat (`geburt`, Geburtsdatum), ist nicht strafbar
    (tagesgenau, am 14. Geburtstag noch nicht, VwGH 84/03/0354). -/
def strafmuendig (geburt tat : Datum) : Bool := Datum.vollendetNachAblauf geburt tat 14

/-- § 5 Abs 1 (Z 1 bis 3): eine Verwaltungsübertretung liegt vor, wenn jemand ein Sperrgebiet unbefugt betreten oder befahren hat
    (`betretenGetan`, Tatsache, und das Verbot gilt) oder unbefugt fotografiert, gefilmt oder gezeichnet hat (`fotoGetan`, Tatsache, und das
    Verbot gilt), oder wenn eine Befristung oder Verhaltensaufforderung nach § 3 Abs 4 bzw. § 4 Abs 3 verletzt ist (`auflageVerletzt`,
    Tatsache; sie setzt eine Gestattung voraus, die der Aufrufer festgestellt hat; wo weder Betreten noch Fotografieren ein Sperrgebiet
    betrifft, gibt es keine Gestattung und die Eingabe zählt nicht). Ein Verbot, das gilt, ohne dass die Handlung stattfand, begründet keine Übertretung. Ist die Handlung getan und das Verbot offen,
    `offen`; sonst `nein`.

    @key 20001749/p5/abs1/satz1
    @key 20001749/p5/abs1/z1
    @key 20001749/p5/abs1/z2
    @key 20001749/p5/abs1/z3 -/
def uebertretung (geburt : Datum) (betretenGetan fotoGetan : Bool) (betreten fotografieren : Verbot) (auflageVerletzt : Bool) (tag : Datum) :
    Wertung :=
  if tag.lt stichtagPar5 then .offen
  else if !strafmuendig geburt tag then .nein
  else if auflageVerletzt = true ∧ ¬(betreten = .nichtSperrgebiet ∧ fotografieren = .nichtSperrgebiet) then .ja
  else if (betretenGetan = true ∧ betreten = .verboten) ∨ (fotoGetan = true ∧ fotografieren = .verboten) then .ja
  else if (betretenGetan = true ∧ betreten = .offen) ∨ (fotoGetan = true ∧ fotografieren = .offen) then .offen
  else .nein

/-- § 5 Abs 2: „Der Versuch ist strafbar.“ Der Versuch bezieht sich auf die unbefugte Handlung nach Abs 1: Er ist strafbar, wenn das Verbot
    gilt (`verboten`); hängt das Verbot an einer offenen Frage, `offen`; sonst `nein`. Die vollendete Tat beurteilt `uebertretung`.

    @key 20001749/p5/abs2 -/
def versuchStrafbar (geburt : Datum) (versucht : Bool) (verbot : Verbot) (tag : Datum) : Wertung :=
  seit stichtagPar5 tag (if !versucht || !strafmuendig geburt tag then .nein else match verbot with
    | .verboten => .ja
    | .offen => .offen
    | _ => .nein)

/-- § 5 Abs 3 Satz 1: unbefugt hergestellte Fotografien, Filme und zeichnerische Darstellungen „sind für verfallen zu erklären“. Die Tatsache der
    unbefugten Herstellung ist eine Eingabe.

    @key 20001749/p5/abs3/satz1 -/
def gegenstandVerfaellt (unbefugtHergestellt : Bool) (tag : Datum) : Wertung :=
  seit stichtagPar5 tag (ofBool unbefugtHergestellt)

/-- § 5 Abs 3 Satz 2: bei erschwerenden Umständen auch die Geräte, mit denen die Gegenstände unbefugt hergestellt worden sind oder werden sollten.
    Ohne diesen Zweck gibt es keinen Verfall der Geräte (`nein`); sonst entscheidet die Wertung über die erschwerenden Umstände.

    @key 20001749/p5/abs3/satz2 -/
def geraetVerfaellt (zurUnbefugtenHerstellung : Bool) (erschwerendGeraet : Wertung) (tag : Datum) : Wertung :=
  seit stichtagPar5 tag (if zurUnbefugtenHerstellung then erschwerendGeraet else .nein)

/-! ## § 6a und § 7: Zuständigkeit, Vollziehung -/

/-- Wie das Sperrgebiet zu den Militärkommandos liegt (§ 6a Abs 1). -/
inductive Lage where
  /-- Zur Gänze oder überwiegend im Gebiet dieses Militärkommandos. -/
  | diesesKommando
  /-- Zur Gänze oder überwiegend im Gebiet eines anderen Militärkommandos. -/
  | anderesKommando
  /-- In keinem Militärkommandogebiet zur Gänze oder überwiegend. -/
  | keinesUeberwiegt
  deriving DecidableEq, Repr

/-- § 6a Abs 1: Bescheide erlässt das Militärkommando, in dessen Gebiet das Sperrgebiet zur Gänze oder überwiegend liegt. Liegt es so in einem
    anderen Kommando, ist dieses nicht zuständig. Überwiegt keines, sagt der Text nicht, wer zuständig ist: `offen`.

    @key 20001749/p6a/abs1 -/
def bescheidZustaendig (lage : Lage) (tag : Datum) : Wertung :=
  seit stichtagPar6a tag (match lage with
    | .diesesKommando => .ja
    | .anderesKommando => .nein
    | .keinesUeberwiegt => .offen)

/-- § 7 Abs 1 Satz 1: Vollziehungsmaßnahmen dürfen „von dem Tag an gesetzt werden, der der Kundmachung der durchzuführenden Gesetzesbestimmung folgt“,
    also an jedem Tag nach der Kundmachung. -/
def vollziehungDarf (kundmachung tag : Datum) : Bool := kundmachung.lt tag

/-- § 7 Abs 1 Satz 2: außenwirksame Vollziehungsmaßnahmen dürfen „frühestens mit dem In-Kraft-Treten“ der Bestimmung in Kraft gesetzt werden. -/
def aussenwirkungDarf (inKraft tag : Datum) : Bool := inKraft.le tag

/-! ## Beispiele und Sätze -/

/-- Ein Gebiet nach lit c ohne die Gefahr für Leben oder Gesundheit ist nicht erklärbar, auch wenn das militärische Erfordernis bejaht ist. -/
theorem sperrg_lit_c_ohne_gefahr (e : Wertung) :
    erklaerungZulaessig .gefahrenBereich false true e ⟨2027, 1, 1⟩ = .nein := by
  cases e <;> decide

/-- Ein Gebiet, das dem Bundesheer nicht zur Verfügung steht, ist am 1. Jänner 2027 bei keiner Gebietsart erklärbar. -/
theorem sperrg_nicht_verfuegbar_nie_erklaerbar (art : Gebietsart) (gefahr : Bool) (e : Wertung) :
    erklaerungZulaessig art gefahr false e ⟨2027, 1, 1⟩ = .nein := by
  cases art <;> cases gefahr <;> cases e <;> decide

/-- Vor dem Stichtag der Fassung ist keine Erklärung ausgewiesen; die Antwort ist `offen`, nicht `nein`. -/
theorem sperrg_erklaerung_vor_fassung_offen (art : Gebietsart) (gefahr verf : Bool) (e : Wertung) :
    erklaerungZulaessig art gefahr verf e ⟨2019, 11, 30⟩ = .offen := by
  cases art <;> cases gefahr <;> cases verf <;> cases e <;> decide

example : zeitraumZulaessig ⟨2027, 3, 1⟩ ⟨2027, 3, 31⟩ ⟨2027, 3, 5⟩ ⟨2027, 3, 31⟩ ⟨2027, 2, 1⟩ = .ja := by decide

example : zeitraumZulaessig ⟨2027, 3, 1⟩ ⟨2027, 3, 31⟩ ⟨2027, 3, 5⟩ ⟨2027, 4, 1⟩ ⟨2027, 2, 1⟩ = .nein := by decide

-- Eine Verordnung nach Z 2 ist am Anschlagstag noch nicht wirksam, am folgenden Tag schon.
example : z2GiltAm ⟨2027, 3, 10⟩ ⟨2027, 3, 10⟩ ⟨2027, 3, 31⟩ ⟨2027, 3, 10⟩ = .nein := by decide

-- Vor dem Beginn des Zeitraums nicht, auch wenn die Verordnung schon wirkt.
example : z2GiltAm ⟨2027, 3, 10⟩ ⟨2027, 3, 15⟩ ⟨2027, 3, 31⟩ ⟨2027, 3, 12⟩ = .nein := by decide

example : z2GiltAm ⟨2027, 3, 10⟩ ⟨2027, 3, 10⟩ ⟨2027, 3, 31⟩ ⟨2027, 3, 11⟩ = .ja := by decide

example : z2GiltAm ⟨2027, 3, 10⟩ ⟨2027, 3, 10⟩ ⟨2027, 3, 31⟩ ⟨2027, 4, 1⟩ = .nein := by decide

/-- Ausgewiesen (entfaltet nur `plusMonate`). Die Klemmregel: sechs Monate nach dem 31. August 2027 ist der 29. Februar 2028 (Schaltjahr). -/
theorem sperrg_anschlag_klemmt_31_august : (⟨2027, 8, 31⟩ : Datum).plusMonate 6 = ⟨2028, 2, 29⟩ := by decide

example : anschlagLaeuft ⟨2027, 8, 31⟩ ⟨2028, 2, 28⟩ = true := by decide

example : anschlagLaeuft ⟨2027, 8, 31⟩ ⟨2028, 2, 29⟩ = false := by decide

/-- Am 1. Jänner 2027 gilt: ohne Sperrgebiet ist das Betreten nie verboten, unabhängig von der Person. -/
theorem sperrg_betreten_ohne_sperrgebiet (p : Person) (g : Option Gestattung) :
    betretenErgebnis false p g ⟨2027, 1, 1⟩ = .nichtSperrgebiet := by
  rfl

/-- Ohne österreichische Staatsbürgerschaft ist niemand nach § 3 Abs 2 Z 1 ausgenommen, auch wenn die militärische Angelegenheit bejaht ist. -/
theorem sperrg_ausnahme_braucht_staatsbuergerschaft (m : Wertung) :
    betretenErgebnis true ⟨false, m, false, false⟩ none ⟨2027, 1, 1⟩ ≠ .ausgenommen := by
  cases m <;> decide

-- Die positive Seite: ein Staatsbürger in militärischer Angelegenheit ist ausgenommen; offen bleibt offen.
example : betretenErgebnis true ⟨true, .ja, false, false⟩ none ⟨2027, 1, 1⟩ = .ausgenommen := by decide

example : betretenErgebnis true ⟨true, .offen, false, false⟩ none ⟨2027, 1, 1⟩ = .offen := by decide

/-- Ein Organ des Rechnungshofes darf nach § 3 Abs 2 Z 2 das Sperrgebiet betreten, nach § 4 Abs 2 Z 2 aber nicht fotografieren. -/
theorem sperrg_rechnungshof_betreten_ja_fotografieren_nein :
    betretenErgebnis true ⟨false, .nein, true, false⟩ none ⟨2027, 1, 1⟩ = .ausgenommen ∧
      fotografierenErgebnis true ⟨false, .nein, true, false⟩ none ⟨2027, 1, 1⟩ = .verboten := by
  decide

-- Eine befristete Gestattung zum Fotografieren gilt bis zum letzten Tag und nicht danach.
example : fotografierenErgebnis true ⟨false, .nein, false, false⟩ (some ⟨true, false, some ⟨2027, 3, 31⟩⟩) ⟨2027, 3, 31⟩ = .gestattet := by
  decide

example : fotografierenErgebnis true ⟨false, .nein, false, false⟩ (some ⟨true, false, some ⟨2027, 3, 31⟩⟩) ⟨2027, 4, 1⟩ = .verboten := by
  decide

-- Unbefugtes Betreten ist eine Verwaltungsübertretung; ein Gebiet ohne Sperrgebiet verletzt nichts.
example : uebertretung ⟨2000, 1, 1⟩ true false .verboten .nichtSperrgebiet false ⟨2027, 1, 1⟩ = .ja := by decide

-- Ein Rechnungshof-Organ betritt befugt und fotografiert nicht: keine Übertretung, auch wenn das Fotografieren verboten ist.
example : uebertretung ⟨2000, 1, 1⟩ true false .ausgenommen .verboten false ⟨2027, 1, 1⟩ = .nein := by decide

example : uebertretung ⟨2000, 1, 1⟩ false false .verboten .verboten false ⟨2027, 1, 1⟩ = .nein := by decide

example : uebertretung ⟨2000, 1, 1⟩ false false .gestattet .gestattet true ⟨2027, 1, 1⟩ = .ja := by decide
example : uebertretung ⟨2000, 1, 1⟩ false false .nichtSperrgebiet .nichtSperrgebiet true ⟨2027, 1, 1⟩ = .nein := by decide

example : versuchStrafbar ⟨2000, 1, 1⟩ true .verboten ⟨2027, 1, 1⟩ = .ja := by decide

example : versuchStrafbar ⟨2000, 1, 1⟩ true .ausgenommen ⟨2027, 1, 1⟩ = .nein := by decide

example : gegenstandVerfaellt true ⟨2027, 1, 1⟩ = .ja := by decide

example : geraetVerfaellt false .ja ⟨2027, 1, 1⟩ = .nein := by decide

/-- Geld- und Freiheitsstrafe werden nur nebeneinander verhängt, wenn die erschwerenden Umstände überwiegen. -/
theorem sperrg_strafart_nebeneinander_nur_erschwerend (w : Wertung) (tag : Datum)
    (h : strafart w tag = .beideNebeneinander) : w = .ja := by
  unfold strafart at h
  split at h
  · cases h
  · cases w <;> simp_all

example : bescheidZustaendig .keinesUeberwiegt ⟨2027, 1, 1⟩ = .offen := by decide

example : bescheidZustaendig .anderesKommando ⟨2027, 1, 1⟩ = .nein := by decide

example : bescheidZustaendig .diesesKommando ⟨2027, 1, 1⟩ = .ja := by decide

example : vollziehungDarf ⟨2027, 1, 1⟩ ⟨2027, 1, 1⟩ = false := by decide

example : vollziehungDarf ⟨2027, 1, 1⟩ ⟨2027, 1, 2⟩ = true := by decide

example : aussenwirkungDarf ⟨2027, 1, 1⟩ ⟨2026, 12, 31⟩ = false := by decide

/-- Strafmündig erst am Tag nach dem 14. Geburtstag (§ 4 Abs 1 VStG): Geboren am 10. März 2013, Tat am 10. März 2027 straflos, am 11. März 2027
    strafbar, und der Versuch ebenso. -/
theorem sperrg_strafmuendig_grenze :
    uebertretung ⟨2013, 3, 10⟩ true false .verboten .nichtSperrgebiet false ⟨2027, 3, 10⟩ = .nein ∧
    uebertretung ⟨2013, 3, 10⟩ true false .verboten .nichtSperrgebiet false ⟨2027, 3, 11⟩ = .ja ∧
    versuchStrafbar ⟨2013, 3, 10⟩ true .verboten ⟨2027, 3, 10⟩ = .nein ∧
    versuchStrafbar ⟨2013, 3, 10⟩ true .verboten ⟨2027, 3, 11⟩ = .ja := by
  decide

/-- Übertretung und Versuch an den Grenzen: eine offene Verbotsfrage bleibt offen, ohne die Handlung keine Übertretung; vor 2014 nicht
    gerechnet, 2015 schon. -/
theorem sperrg_uebertretung_offen_grenzen :
    uebertretung ⟨2000, 1, 1⟩ true false .offen .verboten false ⟨2027, 1, 1⟩ = .offen ∧
    uebertretung ⟨2000, 1, 1⟩ false true .verboten .offen false ⟨2027, 1, 1⟩ = .offen ∧
    uebertretung ⟨2000, 1, 1⟩ false false .offen .offen false ⟨2027, 1, 1⟩ = .nein ∧
    uebertretung ⟨2000, 1, 1⟩ false true .nichtSperrgebiet .verboten false ⟨2027, 1, 1⟩ = .ja ∧
    uebertretung ⟨2000, 1, 1⟩ true false .verboten .verboten false ⟨2013, 12, 31⟩ = .offen ∧
    uebertretung ⟨2000, 1, 1⟩ true false .verboten .verboten false ⟨2015, 1, 1⟩ = .ja ∧
    versuchStrafbar ⟨2000, 1, 1⟩ true .offen ⟨2027, 1, 1⟩ = .offen ∧
    versuchStrafbar ⟨2000, 1, 1⟩ true .verboten ⟨2015, 1, 1⟩ = .ja := by
  decide

end AustrianLawLean.SperrG
