import AustrianLawLean.AktG.Verteilung212
import AustrianLawLean.NO.Amtsantritt
import AustrianLawLean.PSG.Aenderung
import AustrianLawLean.PSG.Organe
import AustrianLawLean.UGB.RechnungslegungFristen

/-!
# Das Ende der Privatstiftung: Auflösung, Abwicklung und Löschung (§§ 35 bis 37 PSG)

Fassung: RIS, Privatstiftungsgesetz (Gesetzesnummer `10003154`), geltende Fassung am 25. Dezember 2026, CC BY 4.0. § 35 (`NOR40119948`), § 36 (`NOR12037042`), § 37 (`NOR12037043`). Dazu § 43 AußStrG (`NOR40046671`).

* **Auflösen kann nur der Vorstand oder das Gericht,** nicht der Stifter selbst. Ein zulässiger Widerruf zwingt den Vorstand aber dazu.
* **Eine Familienstiftung läuft nach 100 Jahren aus,** wenn die Letztbegünstigten sie nicht einstimmig verlängern.
* **Danach wird abgewickelt:** Gläubiger aufrufen, Schulden zahlen, ein Jahr warten, den Rest übertragen.
* **Der Rest gehört dem Letztbegünstigten.** Gibt es keinen und auch keine andere Regelung, bekommt ihn die Republik.
* **Erst mit der Löschung im Firmenbuch** ist die Privatstiftung zu Ende.

Zum Vergleich mit früher dient § 35 (`NOR12037041`); bis Juli 2010 nannte er in Abs 1 Z 2 und 3 den Konkurs mit anderen Worten.

## Rechtsprechung

Abfrage am 25. Dezember 2026 nach Norm und im Volltext zu §§ 35 bis 37 (Justiz), gelesen als Rechtssätze.

* **OGH RS0133891:** Unerreichbar ist der Zweck, »wenn nach menschlichem Ermessen auf längere Sicht keine Umstände eintreten werden, die ihn erreichbar machen«.
* **OGH RS0126530:** Ist der Kreis möglicher Begünstigter extrem weit, kann nicht jeder daraus vor Gericht gehen.
* **OGH RS0124484:** Hebt das Gericht einen Auflösungsbeschluss auf, besteht die Privatstiftung weiter, und der Stifter bekommt nichts.
* **OGH RS0130134:** Zur Löschung braucht es die Unbedenklichkeitsbescheinigung des Finanzamts. Ende der Abwicklung und Löschung werden gemeinsam eingetragen.
* **OGH RS0119233:** Wer Letztbegünstigter ist, stellt in der Abwicklung der Vorstand fest.

**Materialien** (Auslegungshilfe): ErläutRV 1132 BlgNR XVIII. GP zu §§ 35 bis 37.

## Befunde

* **Eine Gegenstimme verhindert die Auflösung** (`psg_einstimmig`). Dann bleibt der Weg zum Gericht. Bei einer Enthaltung ist es offen.
* **Eine Sanierung löst nicht auf** (`psg_aufloesungsgruende`): Das Gesetz nennt nur das Konkursverfahren.
* **Ein Jahr Wartezeit ab einem einzigen Aufruf** (`psg_verteilung`): Bei der Aktiengesellschaft zählt der dritte Aufruf, hier gibt es nur einen.
* **Nach einem Widerruf bekommt der Stifter alles zurück** (`psg_restvermoegen`), außer er hat es anders geregelt.

## Auslegung

* **§ 35 Abs 2 Z 3:** Die 100 Jahre zählen ab dem Entstehen, also ab der Eintragung. Am Jahrestag selbst ist es `offen`. Eine Verlängerung um mehr als 100 Jahre auf einmal ist unzulässig;
  ob sie wenigstens für 100 Jahre gilt, sagt das Gesetz nicht (`none`).
* **§ 35 Abs 2:** Ob alle Mitglieder zustimmen müssen oder nur alle, die abstimmen, sagt das Gesetz nicht, und die Erläuterungen widersprechen sich: Zu § 28 verlangen sie einen einstimmigen Beschluss
  ‚aller Mitglieder‘, zu § 35 zählen sie Enthaltungen nicht mit. Enthält sich jemand oder fehlt er, ist das Ergebnis offen.
* **§ 36 Abs 1:** Das Gesetz nennt das „Amtsblatt zur Wiener Zeitung“. Seit 1. Juli 2023 wird stattdessen auf der Plattform EVI veröffentlicht (§ 12 Abs 2 WZEVI-Gesetz, siehe `NO.Amtsantritt.kundmachungsort16`).
* **§ 35 Abs 1 Z 5:** Der Beschluss des Gerichts löst erst auf, wenn er rechtskräftig ist; erst dann ändert er die Rechtslage (§ 43 Abs 1 AußStrG).
* **§ 36 Abs 1 und 2:** Was mit der Forderung geschieht, wenn sich ein Gläubiger zu spät meldet, sagt § 36 nicht. Kennt die Privatstiftung ihn, muss sie den Betrag für ihn hinterlegen, wenn ein Recht dazu besteht
  (§ 213 Abs 2 AktG, `fuerGlaeubigerHinterlegen`).
* **§ 36 Abs 2:** § 213 AktG ist aus `AktG.Verteilung212` übernommen; dort ist er ab 1. August 2009 gerechnet, vorher `none`.
* **§ 36 Abs 3:** Lehnt nur einer von mehreren Letztbegünstigten ab, regelt das Gesetz nicht, wohin sein Teil geht.

## Zeitlicher Bereich

§§ 36 und 37 gelten unverändert seit 1. September 1993, § 35 mit den heutigen Worten seit 1. August 2010.
Die Fristen dieses Moduls sind keine Gerichtsfristen; die Hemmung im Frühjahr 2020 betrifft sie nicht.

## Nicht modelliert

* Das Konkursverfahren über die Privatstiftung (`IO`), und ob der Zweck erreicht oder unerreichbar ist (Wertung).
* Die Steuern bei der Auflösung.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 35, 36 und 37 PSG, OGH RS0133891, RS0126530, RS0124484, RS0130134 (Auflösungsgründe, Pflicht zum Auflösungsbeschluss, 100 Jahre, Gericht, Gläubigeraufruf, Restvermögen, Löschung) | `psg_aufloesungsgruende`, `psg_aufloesungspflicht`, `psg_hundert_jahre`, `psg_einstimmig`, `psg_aufloesung_gericht`, `psg_glaeubigeraufruf`, `psg_verteilung`, `psg_hinterlegung`, `psg_restvermoegen`, `psg_loeschung`

namespace AustrianLawLean.PSG.Aufloesung

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Wertung.Wertung (und oder nicht ofBool)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)
open AustrianLawLean.ZPO.Revisionszulaessigkeit502 (folgeWenn)
open AustrianLawLean.ZPO.UebergangRegel (KalenderTag kt)

/-! ## Auflösungsgründe (§ 35 Abs 1, 5 und 6) -/

/-- Was geschehen ist. -/
inductive Grund where
  /-- Z 1: Die Dauer laut Stiftungserklärung ist abgelaufen. -/
  | dauerAbgelaufen
  /-- Z 2. -/
  | konkursEroeffnet
  /-- Z 3: Ein Insolvenzverfahren wurde mangels Vermögens nicht eröffnet, und das ist rechtskräftig. -/
  | mangelsVermoegensNichtEroeffnet
  /-- Z 4: einstimmiger Beschluss des Vorstands. -/
  | beschlussDesVorstands
  /-- Z 5. -/
  | beschlussDesGerichts
  /-- Nicht genannt. -/
  | sanierungsverfahrenEroeffnet
  /-- Nicht genannt: Der Widerruf wirkt erst über den Beschluss des Vorstands. -/
  | widerrufDesStifters
  deriving DecidableEq, Repr

/-- **§ 35 Abs 1 und 5:** Ist die Privatstiftung aufgelöst? Bei Z 1 und 4 erst mit der Eintragung im Firmenbuch, bei Z 2 und 3 sofort,
    bei Z 5 mit der Rechtskraft des Gerichtsbeschlusses (§ 43 Abs 1 AußStrG). `gerichtsbeschlussRechtskraeftig` zählt nur bei Z 5.
    * @key 20003047/p43/abs1
    * @key p35/abs1/satz1
    * @key p35/abs1/z1
    * @key p35/abs1/z2
    * @key p35/abs1/z3
    * @key p35/abs1/z4
    * @key p35/abs1/z5
    * @key p35/abs5/satz2 -/
def Grund.aufgeloest (g : Grund) (eingetragen gerichtsbeschlussRechtskraeftig : Bool) : Ausgang :=
  match g with
  | .dauerAbgelaufen | .beschlussDesVorstands => folgeWenn (ofBool eingetragen)
  | .beschlussDesGerichts => folgeWenn (ofBool gerichtsbeschlussRechtskraeftig)
  | .konkursEroeffnet | .mangelsVermoegensNichtEroeffnet => .besteht
  | .sanierungsverfahrenEroeffnet | .widerrufDesStifters => .nichtGeregelt

/-- Wie die Auflösung ins Firmenbuch kommt. -/
inductive Eintragungsweg where
  | anmeldungDurchVorstand
  /-- Das Gericht verständigt das Firmenbuchgericht, und dieses trägt von sich aus ein. -/
  | vonAmtsWegen
  deriving DecidableEq, Repr

/-- **§ 35 Abs 5 und 6:** Wer sorgt für die Eintragung? `none`: keine Auflösung.
    * @key p35/abs5/satz1
    * @key p35/abs6/satz1
    * @key p35/abs6/satz2 -/
def Grund.eintragungsweg : Grund → Option Eintragungsweg
  | .dauerAbgelaufen | .beschlussDesVorstands => some .anmeldungDurchVorstand
  | .konkursEroeffnet | .mangelsVermoegensNichtEroeffnet | .beschlussDesGerichts => some .vonAmtsWegen
  | .sanierungsverfahrenEroeffnet | .widerrufDesStifters => none

/-! ## Wann der Vorstand auflösen muss (§ 35 Abs 2) -/

/-- **§ 35 Abs 2 Z 3:** Wann laufen die 100 Jahre ab? `verlaengerungen`: Jahre jeder Verlängerung, die alle Letztbegünstigten einstimmig beschlossen haben. `none`, wenn eine
    davon 100 Jahre übersteigt.
    * @key p35/abs2/z3 -/
def ablauf100 (entstandenAm : KalenderTag) (verlaengerungen : List Nat) : Option Datum :=
  if verlaengerungen.any (100 < ·) then none else some (entstandenAm.1.plusJahre (100 + verlaengerungen.sum))

/-- **§ 35 Abs 2 Z 3:** Sind die 100 Jahre am Tag `tag` vorbei? Am Jahrestag `offen`. Mit einer zu langen Verlängerung bis zum Ablauf der übrigen Zeit `nein`, danach `offen`.
    * @key p35/abs2/z3 -/
def hundertJahreVorbei (entstandenAm : KalenderTag) (verlaengerungen : List Nat) (tag : KalenderTag) : Wertung :=
  let vergleiche (e : Datum) : Wertung := if Datum.lt tag.1 e then .nein else if tag.1 = e then .offen else .ja
  match ablauf100 entstandenAm verlaengerungen with
  | some e => vergleiche e
  | none => und (vergleiche (entstandenAm.1.plusJahre (100 + (verlaengerungen.takeWhile (· ≤ 100)).sum))) .offen

/-- Die Lage der Privatstiftung. -/
structure Lage where
  /-- Ein Widerruf ist dem Vorstand zugegangen; ob er zulässig ist, sagt `PSG.Privatstiftung.widerrufZulaessig`. -/
  widerruf : Option Privatstiftung.Lage
  /-- Z 2: Der Zweck ist erreicht oder nicht mehr erreichbar. -/
  zweckErreichtOderUnerreichbar : Wertung
  gemeinnuetzig : Bool
  /-- Z 3: Der überwiegende Zweck ist die Versorgung von natürlichen Personen. -/
  ueberwiegendVersorgung : Wertung
  entstandenAm : KalenderTag
  verlaengerungen : List Nat
  /-- Z 4: Ein anderer Grund aus der Stiftungserklärung ist gegeben. -/
  andererGrund : Wertung
  deriving DecidableEq, Repr

/-- **§ 35 Abs 2:** Gibt es einen Grund, die Privatstiftung aufzulösen?
    * @key p35/abs2/z1
    * @key p35/abs2/z2
    * @key p35/abs2/z3
    * @key p35/abs2/z4 -/
def Lage.aufloesungsgrund (l : Lage) (tag : KalenderTag) : Wertung :=
  oder (ofBool (l.widerruf.any Privatstiftung.widerrufZulaessig)) (oder l.zweckErreichtOderUnerreichbar
    (oder (und (ofBool (!l.gemeinnuetzig)) (und l.ueberwiegendVersorgung (hundertJahreVorbei l.entstandenAm l.verlaengerungen tag))) l.andererGrund))

/-- **§ 35 Abs 2:** Muss der Vorstand die Auflösung beschließen?
    * @key p35/abs2/satz1 -/
def Lage.vorstandMussAufloesen (l : Lage) (tag : KalenderTag) : Ausgang := folgeWenn (l.aufloesungsgrund tag)

/-- **§ 35 Abs 1 Z 4 und Abs 2:** Ist der Beschluss einstimmig? Eine Gegenstimme genügt zum Nein. Haben nicht alle Mitglieder dafür gestimmt und keines dagegen, ist es
    offen (siehe Auslegung). `none` bei unmöglichen Zahlen.
    * @key p35/abs1/z4
    * @key p35/abs2/satz1 -/
def einstimmig (a : Organe.Abstimmung) : Option Wertung :=
  if !a.moeglich then none
  else some (if a.dafuer = 0 || 0 < a.dagegen then .nein else if a.dafuer = a.mitglieder then .ja else .offen)

/-! ## Das Gericht (§ 35 Abs 3 und 4) -/

/-- Wer sich an das Gericht wendet. -/
inductive Antragsteller where
  | mitgliedEinesOrgans
  | begunstigter
  /-- Gehört nur zu einem Kreis möglicher Begünstigter; `sehrWeit`: Der Kreis ist extrem weit und kaum umschrieben. -/
  | moeglicherBegunstigter (sehrWeit : Bool)
  | letztbegunstigter
  | stifter
  /-- In der Stiftungserklärung dazu ermächtigt. -/
  | ermaechtigter
  | andere
  deriving DecidableEq, Repr

/-- **§ 35 Abs 3 Satz 1, OGH RS0126530:** Kann er den Antrag stellen?
    * @key p35/abs3/satz1
    * @key p35/abs4 -/
def Antragsteller.berechtigt : Antragsteller → Wertung
  | .mitgliedEinesOrgans | .begunstigter | .letztbegunstigter | .stifter | .ermaechtigter => .ja
  | .moeglicherBegunstigter sehrWeit => if sehrWeit then .nein else .offen
  | .andere => .nein

/-- **§ 35 Abs 3 Satz 1:** Löst das Gericht auf Antrag auf? Wenn ein Grund da ist und der Vorstand trotzdem nicht beschließt.
    * @key p35/abs3/satz1 -/
def gerichtLoestAuf (a : Antragsteller) (aufloesungsgrund : Wertung) (vorstandHatBeschlossen : Bool) : Ausgang :=
  folgeWenn (und a.berechtigt (und aufloesungsgrund (ofBool (!vorstandHatBeschlossen))))

/-- **§ 35 Abs 3 Satz 2:** Muss das Gericht von sich aus auflösen? Wenn die Privatstiftung etwas Verbotenes tut (§ 1 Abs 2, siehe `PSG.Privatstiftung.verstossGegenVerbote`) und trotz
    rechtskräftiger Anordnung in angemessener Frist nicht aufhört.
    * @key p35/abs3/satz2 -/
def gerichtLoestWegenVerbotsAuf (verstoss anordnungRechtskraeftig nachgekommen : Bool) (fristAbgelaufen : Wertung) : Ausgang :=
  folgeWenn (und (ofBool (verstoss && anordnungRechtskraeftig && !nachgekommen)) fristAbgelaufen)

/-- **§ 35 Abs 4, OGH RS0124484:** Hebt das Gericht einen einstimmigen Auflösungsbeschluss auf Antrag auf? Wenn es keinen Grund für ihn gab.
    * @key p35/abs4 -/
def gerichtHebtAuf (a : Antragsteller) (aufloesungsgrund : Wertung) : Ausgang := folgeWenn (und a.berechtigt (nicht aufloesungsgrund))

/-! ## Abwicklung (§ 36) -/

/-- **§ 36 Abs 1 Satz 2 mit § 12 Abs 2 WZEVI-Gesetz:** Wo der Aufruf an die Gläubiger erscheint.
    * @key p36/abs1/satz2 -/
def aufrufErscheintIn (tag : KalenderTag) : NO.Amtsantritt.Kundmachungsort := (NO.Amtsantritt.kundmachungsort16 tag.1).getD .amtsblattZurWienerZeitung

/-- **§ 36 Abs 1 Satz 1:** Hat sich der Gläubiger rechtzeitig gemeldet? Ein Monat ab der Veröffentlichung.
    * @key p36/abs1/satz1 -/
def rechtzeitigAngemeldet (veroeffentlicht gemeldet : KalenderTag) : Wertung := UGB.RechnungslegungFristen.rechtzeitigBis (veroeffentlicht.1.plusMonate 1) gemeldet.1

/-- **§ 36 Abs 2 Satz 1 mit § 213 AktG:** Darf das Vermögen am Tag `tag` übertragen werden? Erst ein Jahr nach dem Aufruf, und für strittige oder noch nicht zahlbare Schulden nur gegen
    Sicherheit. ‚Nicht geregelt‘: Von hier aus steht nichts entgegen.
    * @key p36/abs2/satz1 -/
def uebertragungErlaubt (aufruf : Option KalenderTag) (tag : KalenderTag) (nochNichtZahlbar strittig : Wertung) (sicherheitGeleistet : Bool) : Option Ausgang :=
  AktG.Verteilung212.verteilungZulaessig213 (Grundlagen.Fristende.argKalender .offen) aufruf tag nochNichtZahlbar strittig sicherheitGeleistet

/-- **§ 36 Abs 2 Satz 1 mit § 213 Abs 2 AktG:** Muss der geschuldete Betrag für diesen Gläubiger hinterlegt werden? Wenn die Privatstiftung ihn kennt, er sich nicht meldet und ein Recht
    zur Hinterlegung besteht (§ 1425 ABGB; Wertung). `none` vor dem 1. August 2009.
    * @key p36/abs2/satz1 -/
def fuerGlaeubigerHinterlegen (tag : KalenderTag) (bekannt meldetSich : Bool) (rechtZurHinterlegung : Wertung) : Option Ausgang :=
  AktG.Verteilung212.hinterlegung213 tag.1 bekannt meldetSich rechtZurHinterlegung

/-- Wer den Rest bekommt. -/
inductive Empfaenger where
  | stifter
  | letztbegunstigter
  /-- Wen die Stiftungserklärung für diesen Fall sonst vorsieht. -/
  | nachStiftungserklaerung
  | republikOesterreich
  deriving DecidableEq, Repr

/-- Wovon abhängt, wer den Rest bekommt. -/
structure Rest where
  /-- Die Privatstiftung wurde wegen eines Widerrufs aufgelöst. -/
  wegenWiderruf : Bool
  /-- Die Stiftungserklärung sieht für den Widerruf etwas anderes vor als den Stifter. -/
  widerrufAndersGeregelt : Bool
  /-- Es gibt einen Letztbegünstigten nach der Stiftungserklärung. -/
  letztbegunstigterVorhanden : Bool
  /-- Wer an der Reihe ist, will das Vermögen übernehmen. -/
  willUebernehmen : Bool
  /-- Aus der Stiftungserklärung ergibt sich sonst eine Regelung. -/
  sonstGeregelt : Bool
  deriving DecidableEq, Repr

/-- **§ 36 Abs 2 Satz 2, Abs 3 und 4:** Wer bekommt, was nach Zahlung der Schulden bleibt?
    * @key p36/abs2/satz2
    * @key p36/abs3
    * @key p36/abs4 -/
def Rest.empfaenger (r : Rest) : Empfaenger :=
  let stifterDran := r.wegenWiderruf && !r.widerrufAndersGeregelt
  if (stifterDran || r.letztbegunstigterVorhanden) && r.willUebernehmen then (if stifterDran then .stifter else .letztbegunstigter)
  else if r.sonstGeregelt then .nachStiftungserklaerung
  else .republikOesterreich

/-- **§ 36 Abs 5:** Wie viel bekommt jeder von mehreren Letztbegünstigten (Cent), wenn die Stiftungserklärung nichts anderes sagt? Dazu der unteilbare Rest in Cent. `none` ohne
    Letztbegünstigten.
    * @key p36/abs5 -/
def gleicheTeile (vermoegen anzahl : Nat) : Option (Nat × Nat) := if anzahl = 0 then none else some (vermoegen / anzahl, vermoegen % anzahl)

/-! ## Löschung (§ 37) -/

/-- **§ 37 Abs 1 Satz 1:** Muss der Vorstand den Schluss der Abwicklung anmelden?
    * @key p37/abs1/satz1 -/
def schlussAnmelden (abwicklungBeendet schlussrechnungGelegt : Bool) : Ausgang := folgeWenn (ofBool (abwicklungBeendet && schlussrechnungGelegt))

/-- **§ 37 Abs 1 Satz 2, OGH RS0130134:** Wird die Privatstiftung gelöscht? Nur mit Anmeldung und Unbedenklichkeitsbescheinigung des Finanzamts.
    * @key p37/abs1/satz2 -/
def loeschen (abwicklungBeendet schlussrechnungGelegt angemeldet unbedenklichkeitsbescheinigung : Bool) : Ausgang :=
  Aenderung.erlaubtWenn (ofBool (abwicklungBeendet && schlussrechnungGelegt && angemeldet && unbedenklichkeitsbescheinigung))

/-- **§ 37 Abs 2:** Müssen Bücher und Schriften noch aufbewahrt werden? Sieben Jahre ab der Hinterlegung, der Jahrestag noch eingeschlossen. `none` vor der Hinterlegung.
    * @key p37/abs2 -/
def aufzubewahren (hinterlegt tag : KalenderTag) : Option Ausgang :=
  if Datum.lt tag.1 hinterlegt.1 then none else some (if Datum.lt (hinterlegt.1.plusJahre 7) tag.1 then .nichtGeregelt else .besteht)

/-- Wer nachträglich noch abwickelt. -/
inductive Nachabwickler where
  | bisherigerStiftungsvorstand
  | abwickler
  deriving DecidableEq, Repr

/-- **§ 37 Abs 3:** Wen kann das Gericht bestellen, wenn sich später zeigt, dass noch etwas abzuwickeln ist? Eine leere Liste: niemanden, weil nichts nötig ist.
    * @key p37/abs3 -/
def nachtragsabwicklung (weitereMassnahmenNoetig : Bool) : List Nachabwickler :=
  if weitereMassnahmenNoetig then [.bisherigerStiftungsvorstand, .abwickler] else []

/-! ## Sätze und Beispiele -/

/-- **§ 35 Abs 1, 5 und 6:** Der Beschluss des Vorstands wirkt erst mit der Eintragung, der Konkurs sofort, der Beschluss des Gerichts mit der Rechtskraft. Ein Sanierungsverfahren und der Widerruf allein lösen nicht auf. -/
theorem psg_aufloesungsgruende :
    Grund.beschlussDesVorstands.aufgeloest false true = .nichtGeregelt ∧ Grund.beschlussDesVorstands.aufgeloest true false = .besteht ∧
    Grund.dauerAbgelaufen.aufgeloest false true = .nichtGeregelt ∧ Grund.dauerAbgelaufen.aufgeloest true false = .besteht ∧ Grund.konkursEroeffnet.aufgeloest false false = .besteht ∧
    Grund.mangelsVermoegensNichtEroeffnet.aufgeloest false false = .besteht ∧ Grund.beschlussDesGerichts.aufgeloest false true = .besteht ∧
    Grund.beschlussDesGerichts.aufgeloest true false = .nichtGeregelt ∧
    Grund.sanierungsverfahrenEroeffnet.aufgeloest true true = .nichtGeregelt ∧ Grund.widerrufDesStifters.aufgeloest true true = .nichtGeregelt ∧
    Grund.beschlussDesVorstands.eintragungsweg = some .anmeldungDurchVorstand ∧ Grund.dauerAbgelaufen.eintragungsweg = some .anmeldungDurchVorstand ∧
    Grund.konkursEroeffnet.eintragungsweg = some .vonAmtsWegen ∧ Grund.mangelsVermoegensNichtEroeffnet.eintragungsweg = some .vonAmtsWegen ∧
    Grund.beschlussDesGerichts.eintragungsweg = some .vonAmtsWegen ∧ Grund.sanierungsverfahrenEroeffnet.eintragungsweg = none ∧
    Grund.widerrufDesStifters.eintragungsweg = none := by
  decide

/-- Eine Familienstiftung, eingetragen am 2. März 1994, ohne Grund zur Auflösung. -/
def familienstiftung : Lage := ⟨none, .nein, false, .ja, kt 1994 3 2, [], .nein⟩

/-- **§ 35 Abs 2:** Ein zulässiger Widerruf verpflichtet den Vorstand, ein unzulässiger nicht. Dasselbe gilt für einen unerreichbaren Zweck und Gründe aus der Stiftungserklärung. -/
theorem psg_aufloesungspflicht :
    familienstiftung.vorstandMussAufloesen (kt 2026 3 2) = .nichtGeregelt ∧
    { familienstiftung with widerruf := some ⟨true, true, false, false, false, true⟩ }.vorstandMussAufloesen (kt 2026 3 2) = .besteht ∧
    { familienstiftung with widerruf := some ⟨true, false, false, false, false, true⟩ }.vorstandMussAufloesen (kt 2026 3 2) = .nichtGeregelt ∧
    { familienstiftung with zweckErreichtOderUnerreichbar := .ja }.vorstandMussAufloesen (kt 2026 3 2) = .besteht ∧
    { familienstiftung with zweckErreichtOderUnerreichbar := .offen }.vorstandMussAufloesen (kt 2026 3 2) = .offen ∧
    { familienstiftung with andererGrund := .ja }.vorstandMussAufloesen (kt 2026 3 2) = .besteht := by
  decide +kernel

/-- **§ 35 Abs 2 Z 3:** Die Familienstiftung von 1994 läuft 2094 aus, mit einer Verlängerung um 50 Jahre 2144. Für gemeinnützige Stiftungen und andere Zwecke gilt das nicht. -/
theorem psg_hundert_jahre :
    familienstiftung.vorstandMussAufloesen (kt 2094 3 1) = .nichtGeregelt ∧ familienstiftung.vorstandMussAufloesen (kt 2094 3 2) = .offen ∧
    familienstiftung.vorstandMussAufloesen (kt 2094 3 3) = .besteht ∧ { familienstiftung with verlaengerungen := [50] }.vorstandMussAufloesen (kt 2094 3 3) = .nichtGeregelt ∧
    { familienstiftung with verlaengerungen := [50] }.vorstandMussAufloesen (kt 2144 3 3) = .besteht ∧
    { familienstiftung with gemeinnuetzig := true }.vorstandMussAufloesen (kt 2094 3 3) = .nichtGeregelt ∧
    { familienstiftung with ueberwiegendVersorgung := .nein }.vorstandMussAufloesen (kt 2094 3 3) = .nichtGeregelt ∧
    ablauf100 (kt 1994 3 2) [100, 100] = some ⟨2294, 3, 2⟩ ∧ ablauf100 (kt 1994 3 2) [101] = none ∧
    hundertJahreVorbei (kt 1994 3 2) [101] (kt 2094 3 1) = .nein ∧ hundertJahreVorbei (kt 1994 3 2) [101] (kt 2094 3 3) = .offen ∧
    hundertJahreVorbei (kt 1994 3 2) [100, 101] (kt 2194 3 1) = .nein ∧ hundertJahreVorbei (kt 1994 3 2) [100, 101] (kt 2194 3 3) = .offen := by
  decide +kernel

/-- **§ 35 Abs 2:** Stimmen alle drei dafür, ist der Beschluss einstimmig. Zwei dafür und eine dagegen genügen nicht, und nur Enthaltungen auch nicht. Bei
    zwei dafür und einer Enthaltung ist es offen. -/
theorem psg_einstimmig :
    einstimmig ⟨3, 3, 0, 0⟩ = some .ja ∧ einstimmig ⟨3, 2, 0, 1⟩ = some .offen ∧ einstimmig ⟨3, 1, 0, 0⟩ = some .offen ∧ einstimmig ⟨1, 1, 0, 0⟩ = some .ja ∧
    einstimmig ⟨3, 2, 1, 0⟩ = some .nein ∧ einstimmig ⟨3, 0, 0, 3⟩ = some .nein ∧ einstimmig ⟨3, 4, 0, 0⟩ = none := by
  decide

/-- **§ 35 Abs 3 und 4:** Bleibt der Vorstand untätig, kann schon ein einziger Begünstigter zum Gericht gehen. Umgekehrt kann er eine grundlose Auflösung bekämpfen. -/
theorem psg_aufloesung_gericht :
    gerichtLoestAuf .begunstigter .ja false = .besteht ∧ gerichtLoestAuf .stifter .ja false = .besteht ∧ gerichtLoestAuf .letztbegunstigter .ja false = .besteht ∧
    gerichtLoestAuf .mitgliedEinesOrgans .ja false = .besteht ∧ gerichtLoestAuf .ermaechtigter .ja false = .besteht ∧ gerichtLoestAuf .andere .ja false = .nichtGeregelt ∧
    gerichtLoestAuf (.moeglicherBegunstigter true) .ja false = .nichtGeregelt ∧ gerichtLoestAuf (.moeglicherBegunstigter false) .ja false = .offen ∧
    gerichtLoestAuf .stifter .nein false = .nichtGeregelt ∧ gerichtLoestAuf .stifter .ja true = .nichtGeregelt ∧
    gerichtHebtAuf .stifter .nein = .besteht ∧ gerichtHebtAuf .stifter .ja = .nichtGeregelt ∧ gerichtHebtAuf .andere .nein = .nichtGeregelt ∧
    gerichtLoestWegenVerbotsAuf true true false .ja = .besteht ∧ gerichtLoestWegenVerbotsAuf true true false .nein = .nichtGeregelt ∧
    gerichtLoestWegenVerbotsAuf true true true .ja = .nichtGeregelt ∧ gerichtLoestWegenVerbotsAuf true false false .ja = .nichtGeregelt ∧
    gerichtLoestWegenVerbotsAuf false true false .ja = .nichtGeregelt := by
  decide

/-- **§ 36 Abs 1:** Nach einem Aufruf vom 2. März 2026 haben die Gläubiger bis 2. April Zeit. Er erscheint seit Juli 2023 auf EVI. -/
theorem psg_glaeubigeraufruf :
    rechtzeitigAngemeldet (kt 2026 3 2) (kt 2026 4 2) = .ja ∧ rechtzeitigAngemeldet (kt 2026 3 2) (kt 2026 4 3) = .nein ∧
    aufrufErscheintIn (kt 2023 6 30) = .amtsblattZurWienerZeitung ∧ aufrufErscheintIn (kt 2023 7 1) = .evi ∧ aufrufErscheintIn (kt 1999 1 4) = .amtsblattZurWienerZeitung := by
  decide +kernel

/-- **§ 36 Abs 2:** Nach dem Aufruf vom 3. März 2025 darf erst ab 4. März 2026 übertragen werden. Ist eine Schuld strittig, braucht es dazu eine Sicherheit.
    Endet das Jahr am Karfreitag, ist der nächste Tag offen. -/
theorem psg_verteilung :
    uebertragungErlaubt (some (kt 2025 3 3)) (kt 2026 3 3) .nein .nein false = some .ausgeschlossen ∧
    uebertragungErlaubt (some (kt 2025 3 3)) (kt 2026 3 4) .nein .nein false = some .nichtGeregelt ∧
    uebertragungErlaubt (some (kt 2025 3 3)) (kt 2026 3 4) .nein .ja false = some .ausgeschlossen ∧
    uebertragungErlaubt (some (kt 2025 3 3)) (kt 2026 3 4) .nein .ja true = some .nichtGeregelt ∧
    uebertragungErlaubt (some (kt 2025 3 3)) (kt 2026 3 4) .ja .nein false = some .ausgeschlossen ∧
    uebertragungErlaubt (some (kt 2025 4 3)) (kt 2026 4 4) .nein .nein false = some .offen ∧
    uebertragungErlaubt none (kt 2026 3 4) .nein .nein true = some .ausgeschlossen := by
  decide +kernel

/-- **§ 36 Abs 2 mit § 213 Abs 2 AktG:** Meldet sich ein Gläubiger nicht, den die Privatstiftung kennt, hinterlegt sie den Betrag für ihn, wenn sie das Recht dazu hat. -/
theorem psg_hinterlegung :
    fuerGlaeubigerHinterlegen (kt 2026 3 4) true false .ja = some .besteht ∧ fuerGlaeubigerHinterlegen (kt 2026 3 4) true false .nein = some .nichtGeregelt ∧
    fuerGlaeubigerHinterlegen (kt 2026 3 4) true false .offen = some .offen ∧ fuerGlaeubigerHinterlegen (kt 2026 3 4) false false .ja = some .nichtGeregelt ∧
    fuerGlaeubigerHinterlegen (kt 2026 3 4) true true .ja = some .nichtGeregelt ∧ fuerGlaeubigerHinterlegen (kt 2009 7 31) true false .ja = none := by
  decide

/-- **§ 36 Abs 2 bis 5:** Ohne Letztbegünstigten und ohne andere Regelung geht der Rest an die Republik, nach einem Widerruf an den Stifter. Mehrere teilen gleich. -/
theorem psg_restvermoegen :
    let r : Rest := ⟨false, false, true, true, false⟩
    r.empfaenger = .letztbegunstigter ∧ { r with letztbegunstigterVorhanden := false }.empfaenger = .republikOesterreich ∧
    { r with willUebernehmen := false }.empfaenger = .republikOesterreich ∧ { r with willUebernehmen := false, sonstGeregelt := true }.empfaenger = .nachStiftungserklaerung ∧
    { r with sonstGeregelt := true }.empfaenger = .letztbegunstigter ∧ { r with wegenWiderruf := true }.empfaenger = .stifter ∧
    { r with wegenWiderruf := true, letztbegunstigterVorhanden := false }.empfaenger = .stifter ∧
    { r with wegenWiderruf := true, widerrufAndersGeregelt := true }.empfaenger = .letztbegunstigter ∧
    gleicheTeile 100000000 3 = some (33333333, 1) ∧ gleicheTeile 100000000 1 = some (100000000, 0) ∧ gleicheTeile 100000000 0 = none := by
  decide

/-- **§ 37:** Ohne Bescheinigung des Finanzamts keine Löschung. Die Bücher bleiben sieben Jahre an einem sicheren Ort. -/
theorem psg_loeschung :
    schlussAnmelden true true = .besteht ∧ schlussAnmelden true false = .nichtGeregelt ∧ schlussAnmelden false true = .nichtGeregelt ∧
    loeschen true true true true = .besteht ∧ loeschen true true true false = .ausgeschlossen ∧ loeschen true true false true = .ausgeschlossen ∧
    loeschen true false true true = .ausgeschlossen ∧ loeschen false true true true = .ausgeschlossen ∧
    aufzubewahren (kt 2026 3 2) (kt 2033 3 2) = some .besteht ∧ aufzubewahren (kt 2026 3 2) (kt 2033 3 3) = some .nichtGeregelt ∧
    aufzubewahren (kt 2026 3 2) (kt 2026 3 2) = some .besteht ∧ aufzubewahren (kt 2026 3 2) (kt 2026 3 1) = none ∧
    nachtragsabwicklung true = [.bisherigerStiftungsvorstand, .abwickler] ∧ nachtragsabwicklung false = [] := by
  decide

end AustrianLawLean.PSG.Aufloesung
