import AustrianLawLean.JN.Uebergangsartikel
import AustrianLawLean.JN.Zustaendigkeit
import AustrianLawLean.KSchG.Gerichtsstand

/-!
# Bezirksgerichtssachen, Wohnsitz, Faktura und Gerichtsstandsvereinbarung (§§ 49, 54, 66, 81, 88, 104 JN)

Fassung: RIS, geltende Fassung am 23. Dezember 2026, Jurisdiktionsnorm (Gesetzesnummer 10001697).
§ 49 (`NOR40229287`), § 54 (`NOR12020833`), § 66 (`NOR12020845`), § 81 (`NOR12020863`), § 88 (`NOR40070368`),
§ 104 (`NOR40283013`). Ergänzt `JN.Zustaendigkeit`.

Zitate:
* **§ 49 Abs 2 Z 2 JN:** „Streitigkeiten über den aus dem Gesetz gebührenden Unterhalt, mit Ausnahme der Angelegenheiten des gesetzlichen
  Unterhalts zwischen in gerader Linie verwandten Personen;“
* **§ 49 Abs 2 Z 4 JN:** „Streitigkeiten wegen Besitzstörung, wenn das Klagebegehren nur auf den Schutz und die Wiederherstellung des
  letzten thatsächlichen Besitzstandes gerichtet ist;“
* **§ 49 Abs 3 JN:** „Die im Abs. 2 Z 1 bis 2d begründete Zuständigkeit besteht auch in Fällen, in denen der Rechtsstreit vom Rechtsnachfolger
  einer Partei oder von einer Person geführt wird, die kraft Gesetzes anstelle der ursprünglichen Person hiezu befugt ist.“
* **§ 49 Abs 4 JN** (Satz 1): „Zum Wirkungskreise der Bezirksgerichte gehören auch die Verfügungen über gerichtliche Aufkündigungen von
  Bestandverträgen über die in Z 5 bezeichneten Gegenstände, die Erlassung von Aufträgen zur Übernahme solcher Bestandgegenstände und die
  Aufnahme der Seeverklarung.“
* **§ 54 Abs 1 JN:** „Für die Berechnung des für die Zuständigkeit maßgebenden Wertes des Streitgegenstandes ist der Zeitpunkt der
  Anbringung der Klage entscheidend.“
* **§ 66 Abs 1 und 2 JN** (Auszug): „Der Wohnsitz einer Person ist an dem Orte begründet, an welchem sie sich in der erweislichen oder aus den
  Umständen hervorgehenden Absicht niedergelassen hat, daselbst ihren bleibenden Aufenthalt zu nehmen.“ „Der Aufenthalt einer Person bestimmt
  sich ausschließlich nach tatsächlichen Umständen; er hängt weder von der Erlaubtheit noch von der Freiwilligkeit des Aufenthalts ab.“
* **§ 81 Abs 2 JN:** „Betrifft die Klage eine Grunddienstbarkeit oder eine Reallast, so ist die Lage des dienenden oder belasteten
  Grundstückes entscheidend.“
* **§ 88 Abs 2 JN:** „Unter Unternehmern wird der Gerichtsstand des Erfüllungsortes auch durch die Annahme einer zugleich mit der Ware oder
  schon vor ihrem Einlangen übersendeten Faktura begründet, welche mit dem Vermerke versehen ist, daß die Zahlung an einem bestimmten Orte
  zu leisten ist und daß an demselben Orte die Klagen aus dem Geschäfte angebracht werden können, es sei denn, daß dieser Vermerk oder die
  Faktura im allgemeinen als vertragswidrig beanständet oder die Faktura ohne Bemerkung zurückgestellt oder die fakturierte Sendung als
  nicht bestellt zurückgewiesen wird.“
* **§ 104 Abs 1, 4 und 5 JN** (Auszug): „Die Parteien können sich durch ausdrückliche Vereinbarung unterwerfen: 1. der inländischen
  Gerichtsbarkeit;“ „In Rechtssachen nach den §§ 81, 83, 83b und 92d kann die inländische Gerichtsbarkeit nach den Abs. 1 oder 3 nicht
  begründet werden.“ „Die Abs. 1 bis 4 sind insoweit zur Gänze oder zum Teil nicht anzuwenden, als nach Völkerrecht oder besonderen
  gesetzlichen Anordnungen ausdrücklich anderes bestimmt ist.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 23. Dezember 2026, Justiz: ‚JN §104‘ und Volltextsuchen zu §§ 49, 66, 81 und 88 Abs 2. Zu § 49 Abs 3 und 4 keine
einschlägige Entscheidung gefunden. VwGH und VfGH: nicht abgefragt.

* § 66 Abs 1, OGH **RS0046680** (`ECLI:AT:OGH0002:1960:RS0046680`): »Ein Aufenthalt von über einem Jahr am gleichen Ort aus beruflichen Gründen
  stellt einen bleibenden Aufenthalt im Sinne des § 66 Abs 1 JN dar und kann den allgemeinen Gerichtsstand an diesem Ort begründen.«
  Einordnung: Die Absicht ist eine Wertung (`wohnsitzBegruendet`); der Wert ist eine Eingabe, keine Jahresregel im Modell.
* § 66 Abs 1, OGH **RS0117220** (`ECLI:AT:OGH0002:2002:RS0117220`, zum Wohnsitz der StPO, der mit § 66 JN übereinstimmt): »Die polizeiliche
  An- oder Abmeldung in einer Stadt bildet keinen hinreichenden Beweis für das Begründen oder Aufheben eines Wohnsitzes« Einordnung: Die Meldung
  ist deshalb keine Eingabe.
* § 81, OGH **RS0108060** (`ECLI:AT:OGH0002:1997:RS0108060`): »Die Vorschrift des § 81 JN betrifft auch den Streit um das Bestehen einer
  Grunddienstbarkeit.« Einordnung: Gerechnet mit `lage81`.
* § 88 Abs 2, OGH **RS0046860** (`ECLI:AT:OGH0002:1987:RS0046860`): »Es genügt vollkommen, daß die Faktura vom Verkäufer einem Empfangsboten
  des Käufers ausgehändigt wird« Einordnung: Zur ‚Annahme‘; `angenommen` ist in diesem Sinn zu verstehen.
* § 104 Abs 1, OGH **RS0122413** (`ECLI:AT:OGH0002:2007:RS0122413`): »Der in § 104 Abs 1 JN geforderte urkundliche Nachweis ist keine
  Formvorschrift, sondern eine Beweisregel.« Einordnung: `urkundlich` ist der Nachweis, nicht die Schriftform.
* § 104 Abs 1, OGH **RS0046687** (`ECLI:AT:OGH0002:1951:RS0046687`): »Sowohl § 88 Abs 1 JN als auch § 104 JN erfordern, dass in der
  Vereinbarung der Ort des Gerichtsstandes bzw des Erfüllungsortes namentlich angeführt ist.« Einordnung: Das Gericht ist als Sprengel Eingabe.
* § 104 Abs 3, OGH **RS0109437** (`ECLI:AT:OGH0002:1998:RS0109437`): »Im bezirksgerichtlichen Mahnverfahren ist der schriftliche Einspruch der
  beklagten Partei gegen den Zahlungsbefehl, selbst wenn er bereits ein Sachgegenvorbringen enthält, noch keine Streiteinlassung im Sinne
  des § 104 Abs 3 JN« Einordnung: Ob eingelassen wurde, ist eine Eingabe.
* § 104 Abs 3, OGH **RS0046874** (`ECLI:AT:OGH0002:1994:RS0046874`): »Eine Heilung der unprorogablen Unzuständigkeit nach § 104 Abs 3 JN idF
  der ZVN 1983 kommt bei einer a limine Zurückweisung nicht in Betracht.« Einordnung: Die Zurückweisung vor jeder Einlassung ist der Fall
  `eingelassen = false`.

### § 104 Abs 4: Zitat „92b“ statt des Gerichtsstands der Gesellschaft

**Art:** Novelle

**Wortlaut:** § 104 Abs 4 (`NOR12039784`, bis 23. Dezember 2026) nannte „§§ 81, 83, 83b und 92b“; seit 24. Dezember 2026 (`NOR40283013`) „§§ 81, 83, 83b und 92d“. ErläutRV 720 BlgNR 28. GP, ‚Zu Art. 1 Z 3‘: ein Redaktionsversehen der Zivilverfahrens-Novelle 2022; gemeint war der Gerichtsstand aus dem Gesellschaftsverhältnis, der damals die Bezeichnung § 92c erhielt.

**Rechtsprechung:** Keine gefunden.

**Modell:** `abs4Gesperrt` sperrt den Gerichtsstand der Gesellschaft (`par92d`); für Klagen vor dem 24. Dezember 2026 ist die Lesart nach dem Wortlaut (Persönlichkeitsrecht im Netz) nicht gerechnet.

## Befunde

* § 49 Abs 3 nennt nur die Z 1 bis 2d. Die übrigen Ziffern knüpfen an den Gegenstand des Streits an; eine Rechtsnachfolge ändert dort
  nach dem Wortlaut nichts, aber auch Abs 3 begründet dafür nichts.
* § 88 Abs 2 verlangt, dass der Vermerk für Zahlung und Klage denselben Ort nennt; verschiedene Orte begründen den Gerichtsstand nicht
  (`faktura_orte_verschieden`).
* § 104 Abs 4 sperrt in den Sachen der §§ 81, 83, 83b und 92d auch die Heilung durch Einlassung, nicht nur die Vereinbarung
  (`abs4_sperrt_einlassung`).

**Annahmen:**
* Die rechtlichen Einordnungen (Besitzstörung nur zum letzten Besitzstand, Gegenstand nach § 560 ZPO, Würdigung von Dauer und Beständigkeit)
  sind Eingaben des Aufrufers. § 49 Abs 1 betrifft vermögensrechtliche Ansprüche; `sachlich49` setzt das voraus, der Wert anderer Ansprüche
  steht in §§ 55 ff.
* Faktura vor dem 1. Jänner 2007 (Art. 32 Abs 2 HaRÄG): die frühere Fassung ist nicht gelesen, die Antwort ist `offen`.
* Gegen Verbraucher ist die Lage zuerst mit `KSchG.Gerichtsstand.lageGegenVerbraucher` zu beschränken (§ 14 KSchG). Unter Unternehmern
  (§ 88 Abs 2) greift § 14 nicht.
* Vorrang von Unionsrecht (EuGVVO) und Staatsverträgen ist die Eingabe `anders` bzw `unionsrecht`; ihr Inhalt wird hier nicht gerechnet.

## Nicht modelliert

* § 49 Abs 4 Satz 2 (aufgehobener Abs 5). Die Handelsgerichte (§ 51), Streitgenossen und Zusammenrechnung (§§ 55, 56).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 49, 54, 66, 81, 88 Abs 2, 104 JN, OGH RS0046680, RS0046860, RS0122413 | `faktura_orte_verschieden`, `abs4_sperrt_einlassung`, `aufenthalt_ohne_erlaubtheit`

namespace AustrianLawLean.JN.ZustaendigkeitErgaenzung

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.JN.Zustaendigkeit

/-! ## § 49 -/

/-- Die Fälle des § 49 Abs 2 Z 1 bis 8 mit dem, was der Text verlangt. -/
inductive Streit49 where
  | pflichtenVaterUnehelich
  | gesetzlicherUnterhalt (geradeLinie : Bool)
  | eheStatus
  | eheVerhaeltnis
  | partnerschaftStatus
  | partnerschaftVerhaeltnis
  | grenzenWohnrechtAusgedinge
  | besitzstoerung (nurLetzterBesitzstand : Bool)
  /-- Bestandvertrag, genossenschaftlicher Nutzungsvertrag oder Vertrag nach § 1103 ABGB; `sache560`: über Sachen nach § 560 ZPO. -/
  | bestand (sache560 : Bool)
  | verboteneAbloese
  | paragraph549
  | reiseUndVerkehr
  | viehmaengel
  deriving DecidableEq, Repr

/-- Ergebnis der Zuordnung zu § 49 Abs 2. -/
inductive Zuordnung49 where
  | absZwei (s : Sonderzuweisung)
  /-- Keine Ziffer trifft zu; es gilt die Wertregel. -/
  | keineZiffer
  /-- Unterhalt in gerader Linie: von Z 2 ausgenommen; § 49 sagt nicht, welches Verfahren gilt. -/
  | ausgenommen
  deriving DecidableEq, Repr

/-- § 49 Abs 2: Welche Ziffer trifft zu?
@key 10001697/p49/abs2/satz1
@key 10001697/p49/abs2/z1
@key 10001697/p49/abs2/z2
@key 10001697/p49/abs2/z2a
@key 10001697/p49/abs2/z2b
@key 10001697/p49/abs2/z2c
@key 10001697/p49/abs2/z2d
@key 10001697/p49/abs2/z3
@key 10001697/p49/abs2/z4
@key 10001697/p49/abs2/z5
@key 10001697/p49/abs2/z6
@key 10001697/p49/abs2/z7
@key 10001697/p49/abs2/z8 -/
def zuordnung49 : Streit49 → Zuordnung49
  | .pflichtenVaterUnehelich => .absZwei .sonstige
  | .gesetzlicherUnterhalt gerade => if gerade then .ausgenommen else .absZwei .unterhalt
  | .eheStatus => .absZwei .ehesache
  | .eheVerhaeltnis => .absZwei .ehesache
  | .partnerschaftStatus => .absZwei .sonstige
  | .partnerschaftVerhaeltnis => .absZwei .sonstige
  | .grenzenWohnrechtAusgedinge => .absZwei .grenzen
  | .besitzstoerung nur => if nur then .absZwei .besitzstoerung else .keineZiffer
  | .bestand sache => if sache then .absZwei .bestand else .keineZiffer
  | .verboteneAbloese => .absZwei .bestand
  | .paragraph549 => .absZwei .sonstige
  | .reiseUndVerkehr => .absZwei .sonstige
  | .viehmaengel => .absZwei .sonstige

/-- § 49 Abs 1 und 2 für einen zugeordneten Streit. `none`: ausgenommen (Unterhalt in gerader Linie). -/
def sachlich49 (s : Streit49) (gerichtshofZugewiesen : Bool) (wert : Nat) : Option Gerichtsart :=
  match zuordnung49 s with
  | .absZwei z => some (sachlichZustaendig (some z) gerichtshofZugewiesen wert)
  | .keineZiffer => some (sachlichZustaendig none gerichtshofZugewiesen wert)
  | .ausgenommen => none

/-- § 49 Abs 3: Besteht die Zuständigkeit der Z 1 bis 2d auch, wenn an Stelle der ursprünglichen Person ein Rechtsnachfolger oder kraft
Gesetzes Befugter den Streit führt? `false`: Abs 3 begründet dafür nichts.
@key 10001697/p49/abs3 -/
def abs3Erfasst : Streit49 → Bool
  | .pflichtenVaterUnehelich => true
  | .gesetzlicherUnterhalt gerade => !gerade
  | .eheStatus => true
  | .eheVerhaeltnis => true
  | .partnerschaftStatus => true
  | .partnerschaftVerhaeltnis => true
  | _ => false

/-- Die Verfügungen des § 49 Abs 4; `gegenstandZ5`: über einen in Z 5 bezeichneten Gegenstand. -/
inductive Verfuegung49 where
  | aufkuendigung (gegenstandZ5 : Bool)
  | uebernahmeauftrag (gegenstandZ5 : Bool)
  | seeverklarung
  deriving DecidableEq, Repr

/-- § 49 Abs 4: Gehört die Verfügung in den Wirkungskreis der Bezirksgerichte? `none`: Abs 4 nennt sie nicht.
@key 10001697/p49/abs4/satz1
@nicht-modelliert 10001697/p49/abs4/satz2: nur die Anmerkung zum aufgehobenen Abs 5 -/
def gericht49Abs4 : Verfuegung49 → Option Gerichtsart
  | .aufkuendigung z5 => if z5 then some .bezirksgericht else none
  | .uebernahmeauftrag z5 => if z5 then some .bezirksgericht else none
  | .seeverklarung => some .bezirksgericht

/-! ## § 54 Abs 1 -/

/-- § 54 Abs 1: Maßgebender Wert ist der am Tag der Anbringung der Klage; `verlauf` gibt den Wert zu jedem Tag an.
@key 10001697/p54/abs1 -/
def wertFuerZustaendigkeit (verlauf : Datum → Nat) (klageAm : Datum) : Nat := verlauf klageAm

/-! ## § 66 -/

/-- § 66 Abs 1 Satz 2: Wohnsitz durch Niederlassung in der (erweislichen oder aus den Umständen hervorgehenden) Absicht bleibenden
Aufenthalts.
@key 10001697/p66/abs1/satz2 -/
def wohnsitzBegruendet (niedergelassen absichtBleibend : Wertung) : Wertung := niedergelassen.und absichtBleibend

/-- § 66 Abs 2 Satz 2 und 3: Ob der Aufenthalt ein gewöhnlicher ist, ergibt die Würdigung (`gesamtbild`: Dauer, Beständigkeit und andere
persönliche oder berufliche Umstände). Erlaubtheit und Freiwilligkeit ändern daran nichts.
@key 10001697/p66/abs2/satz2
@key 10001697/p66/abs2/satz3 -/
def gewoehnlicherAufenthalt (gesamtbild : Wertung) (_erlaubt _freiwillig : Bool) : Wertung := gesamtbild

/-! ## § 81 Abs 2 -/

/-- § 81 Abs 1 und 2: Sprengel, der für die Klage maßgebend ist. Bei Grunddienstbarkeit oder Reallast zählt das dienende oder belastete
Grundstück, sonst das unbewegliche Gut.
@key 10001697/p81/abs2 -/
def lage81 (grunddienstbarkeitOderReallast : Bool) (gut dienendOderBelastet : Option Nat) : Option Nat :=
  if grunddienstbarkeitOderReallast then dienendOderBelastet else gut

/-! ## § 88 Abs 2 -/

structure Faktura88 where
  unterUnternehmern : Bool
  /-- Die Faktura wurde angenommen (OGH RS0046860: Aushändigung an einen Empfangsboten genügt). -/
  angenommen : Bool
  angenommenAm : Datum
  /-- Zugleich mit der Ware oder schon vor ihrem Einlangen übersendet. -/
  spaetestensMitWare : Bool
  /-- Ort, an dem nach dem Vermerk zu zahlen ist. -/
  zahlungsort : Option Nat
  /-- Ort, an dem nach dem Vermerk geklagt werden kann. -/
  klagsort : Option Nat
  alsVertragswidrigBeanstandet : Bool
  ohneBemerkungZurueckgestellt : Bool
  alsNichtBestelltZurueckgewiesen : Bool
  deriving DecidableEq, Repr

/-- Ergebnis des § 88 Abs 2. -/
inductive Fakturagerichtsstand where
  | begruendet (ort : Nat)
  | nicht
  /-- Vor dem 1. Jänner 2007 angenommen: frühere Fassung. -/
  | offen
  /-- Unionsrecht geht vor; die JN entscheidet nicht. -/
  | nachUnionsrecht
  deriving DecidableEq, Repr

/-- § 88 Abs 2: Begründet die angenommene Faktura den Gerichtsstand?
@key 10001697/p88/abs2 -/
def faktura88 (unionsrecht : Bool) (f : Faktura88) : Fakturagerichtsstand :=
  if unionsrecht then .nachUnionsrecht
  else if JN.Uebergangsartikel.fakturaNeueFassung f.unterUnternehmern f.angenommenAm = some false then .offen
  else if !(f.unterUnternehmern && f.angenommen && f.spaetestensMitWare) then .nicht
  else if f.alsVertragswidrigBeanstandet || f.ohneBemerkungZurueckgestellt || f.alsNichtBestelltZurueckgewiesen then .nicht
  else match f.zahlungsort, f.klagsort with
    | some z, some k => if z = k then .begruendet z else .nicht
    | _, _ => .nicht

/-- Wie `moeglicheGerichte`, ergänzt um den Fakturengerichtsstand (nur Vertragsklagen, keine dinglichen Klagen). -/
def moeglicheGerichteMitFaktura (l : Gerichtsstandslage) (f : Fakturagerichtsstand) (dinglich vertragsklage prorogationOk : Bool) :
    List Nat :=
  moeglicheGerichte l dinglich vertragsklage prorogationOk ++
    (match f with
      | .begruendet g => if vertragsklage && !dinglich then [g] else []
      | _ => [])

/-! ## § 104 -/

/-- Wirkung einer Vereinbarung oder Einlassung nach § 104. -/
inductive Antwort104 where
  | wirksam
  | unwirksam
  /-- § 104 Abs 5: Nach Völkerrecht oder besonderer Anordnung ist ausdrücklich anderes bestimmt. -/
  | nachAnderemRecht
  | offen
  deriving DecidableEq, Repr

/-- § 104 Abs 5: Die Abs 1 bis 4 gelten nur, soweit nichts anderes bestimmt ist. `anders`: es ist anderes bestimmt.
@key 10001697/p104/abs5 -/
def abs5 (anders : Wertung) (sonst : Antwort104) : Antwort104 :=
  match anders with
  | .ja => .nachAnderemRecht
  | .nein => sonst
  | .offen => .offen

/-- Die Rechtssachen des § 104 Abs 4 und alle übrigen. -/
inductive Sachart104 where
  | par81
  | par83
  | par83b
  | par92d
  | sonstige
  deriving DecidableEq, Repr

/-- § 104 Abs 4: In diesen Sachen wird die inländische Gerichtsbarkeit weder nach Abs 1 noch nach Abs 3 begründet. -/
def abs4Gesperrt : Sachart104 → Bool
  | .sonstige => false
  | _ => true

/-- § 104 Abs 1 Z 1: Unterwerfung unter die inländische Gerichtsbarkeit. `ausdruecklich`, `urkundlich` nachgewiesen, `bestimmt`
(Abs 2 Satz 1).
@key 10001697/p104/abs1/satz1
@key 10001697/p104/abs1/z1
@key 10001697/p104/abs4 -/
def inlandVereinbart (anders : Wertung) (sache : Sachart104) (ausdruecklich urkundlich bestimmt : Bool) : Antwort104 :=
  abs5 anders (if ausdruecklich && urkundlich && bestimmt && !abs4Gesperrt sache then .wirksam else .unwirksam)

/-- § 104 Abs 1 Z 2 und Abs 2: Vereinbarung eines Gerichts. `entzogen`: Die Angelegenheit ist den ordentlichen Gerichten überhaupt
entzogen (Abs 2 Satz 2 erster Fall). -/
def gerichtVereinbart (anders : Wertung) (l : Gerichtsstandslage) (ausdruecklich entzogen : Bool) (gewaehlt sachlich : Gerichtsart)
    (ausschliesslichGerichtshof : Bool) : Antwort104 :=
  abs5 anders (if ausdruecklich && !entzogen && prorogationWirksam l gewaehlt sachlich ausschliesslichGerichtshof then .wirksam
    else .unwirksam)

/-- § 104 Abs 3 mit Abs 4: Wird die fehlende inländische Gerichtsbarkeit durch Einlassung geheilt? -/
def inlandDurchEinlassung (anders : Wertung) (sache : Sachart104)
    (eingelassen einredeErhoben anwaltOderNotar belehrtUndProtokolliert : Bool) : Antwort104 :=
  abs5 anders (if einlassungHeilt eingelassen einredeErhoben anwaltOderNotar belehrtUndProtokolliert && !abs4Gesperrt sache then .wirksam
    else .unwirksam)

/-! ## Sätze -/

/-- § 49 Abs 2 Z 2: Unterhalt in gerader Linie ist ausgenommen, sonst Bezirksgericht ohne Rücksicht auf den Wert. -/
theorem unterhalt_gerade_ausgenommen (g : Bool) (w : Nat) :
    sachlich49 (.gesetzlicherUnterhalt true) g w = none ∧ sachlich49 (.gesetzlicherUnterhalt false) g w = some .bezirksgericht := by
  cases g <;> simp [sachlich49, zuordnung49, sachlichZustaendig]

/-- § 49 Abs 2 Z 4: Geht das Begehren weiter als bis zum letzten Besitzstand, gilt die Wertregel. -/
theorem besitzstoerung_mehr_als_besitzstand :
    sachlich49 (.besitzstoerung false) false 1500001 = some .gerichtshofErsterInstanz ∧
    sachlich49 (.besitzstoerung true) false 1500001 = some .bezirksgericht := by decide

/-- § 49 Abs 3 erfasst keine Ziffer nach Z 2d. -/
theorem abs3_nur_personenstand :
    abs3Erfasst .grenzenWohnrechtAusgedinge = false ∧ abs3Erfasst (.bestand true) = false ∧ abs3Erfasst .viehmaengel = false ∧
    abs3Erfasst .eheStatus = true := by decide

/-- § 54 Abs 1: Wertänderungen an anderen Tagen als dem der Klage sind gleichgültig. -/
theorem spaetere_wertaenderung_egal (v w : Datum → Nat) (k : Datum) (h : v k = w k) :
    wertFuerZustaendigkeit v k = wertFuerZustaendigkeit w k := h

/-- § 66 Abs 2 Satz 2: Erlaubtheit und Freiwilligkeit ändern das Ergebnis nicht. -/
theorem aufenthalt_ohne_erlaubtheit (w : Wertung) (e f e' f' : Bool) :
    gewoehnlicherAufenthalt w e f = gewoehnlicherAufenthalt w e' f' := rfl

/-- § 88 Abs 2: Zahlungsort und Klagsort müssen übereinstimmen. -/
theorem faktura_orte_verschieden (u : Bool) (f : Faktura88) (z k : Nat) (hz : f.zahlungsort = some z) (hk : f.klagsort = some k)
    (h : z ≠ k) : ∀ g, faktura88 u f ≠ .begruendet g := by
  intro g
  unfold faktura88
  repeat' split
  all_goals simp_all

/-- § 104 Abs 4: Weder Vereinbarung noch Einlassung begründen in diesen Sachen die inländische Gerichtsbarkeit. -/
theorem abs4_sperrt_einlassung (s : Sachart104) (h : abs4Gesperrt s = true) (a u b e1 e2 e3 e4 : Bool) :
    inlandVereinbart .nein s a u b = .unwirksam ∧ inlandDurchEinlassung .nein s e1 e2 e3 e4 = .unwirksam := by
  simp [inlandVereinbart, inlandDurchEinlassung, abs5, h]

/-- § 104 Abs 2 Satz 2 erster Fall: Entzogene Angelegenheiten kommen nicht vor die ordentlichen Gerichte. -/
theorem entzogen_unwirksam (l : Gerichtsstandslage) (a x : Bool) (g s : Gerichtsart) :
    gerichtVereinbart .nein l a true g s x = .unwirksam := by
  simp [gerichtVereinbart, abs5]

/-! ## Beispiele (jeder Ausgang) -/

/-- Eine Faktura unter Unternehmern mit Vermerk „Zahlung und Klage in 7“, angenommen 2020. -/
def musterFaktura : Faktura88 :=
  ⟨true, true, ⟨2020, 3, 1⟩, true, some 7, some 7, false, false, false⟩

example : faktura88 false musterFaktura = .begruendet 7 := by decide
example : faktura88 true musterFaktura = .nachUnionsrecht := by decide
example : faktura88 false { musterFaktura with angenommenAm := ⟨2006, 12, 31⟩ } = .offen := by decide
example : faktura88 false { musterFaktura with angenommenAm := ⟨2007, 1, 1⟩ } = .begruendet 7 := by decide
example : faktura88 false { musterFaktura with unterUnternehmern := false } = .nicht := by decide
example : faktura88 false { musterFaktura with angenommen := false } = .nicht := by decide
example : faktura88 false { musterFaktura with spaetestensMitWare := false } = .nicht := by decide
example : faktura88 false { musterFaktura with alsVertragswidrigBeanstandet := true } = .nicht := by decide
example : faktura88 false { musterFaktura with ohneBemerkungZurueckgestellt := true } = .nicht := by decide
example : faktura88 false { musterFaktura with alsNichtBestelltZurueckgewiesen := true } = .nicht := by decide
example : faktura88 false { musterFaktura with klagsort := some 8 } = .nicht := by decide
example : faktura88 false { musterFaktura with klagsort := none } = .nicht := by decide
example : faktura88 false { musterFaktura with zahlungsort := none } = .nicht := by decide

example : moeglicheGerichteMitFaktura { wohnsitze := [2] } (.begruendet 7) false true false = [2, 7] := by decide
example : moeglicheGerichteMitFaktura { wohnsitze := [2] } (.begruendet 7) false false false = [2] := by decide
example : moeglicheGerichteMitFaktura { liegenschaft := some 3 } (.begruendet 7) true true false = [3] := by decide
example : moeglicheGerichteMitFaktura { wohnsitze := [2] } .nicht false true false = [2] := by decide

example : sachlich49 .pflichtenVaterUnehelich false 99999999 = some .bezirksgericht := by decide
example : sachlich49 (.bestand true) false 99999999 = some .bezirksgericht := by decide
example : sachlich49 (.bestand false) false 99999999 = some .gerichtshofErsterInstanz := by decide
example : sachlich49 .verboteneAbloese false 99999999 = some .bezirksgericht := by decide
example : zuordnung49 .eheStatus = .absZwei .ehesache ∧ zuordnung49 .eheVerhaeltnis = .absZwei .ehesache := by decide
example : zuordnung49 .grenzenWohnrechtAusgedinge = .absZwei .grenzen := by decide
example : [Streit49.partnerschaftStatus, .partnerschaftVerhaeltnis, .paragraph549, .reiseUndVerkehr, .viehmaengel].all
    (fun s => zuordnung49 s == .absZwei .sonstige) = true := by decide
example : [Streit49.pflichtenVaterUnehelich, .gesetzlicherUnterhalt false, .eheStatus, .eheVerhaeltnis, .partnerschaftStatus,
    .partnerschaftVerhaeltnis].all abs3Erfasst = true := by decide
example : abs3Erfasst (.gesetzlicherUnterhalt true) = false := by decide

example : gericht49Abs4 (.aufkuendigung true) = some .bezirksgericht ∧ gericht49Abs4 (.aufkuendigung false) = none := by decide
example : gericht49Abs4 (.uebernahmeauftrag true) = some .bezirksgericht ∧ gericht49Abs4 (.uebernahmeauftrag false) = none := by decide
example : gericht49Abs4 .seeverklarung = some .bezirksgericht := by decide

/-- Der Wert steigt nach der Klage am 2. März; maßgebend bleibt der Wert am Klagetag. -/
example : wertFuerZustaendigkeit (fun d => if Datum.le d ⟨2026, 3, 2⟩ then 100 else 9999999) ⟨2026, 3, 2⟩ = 100 := by decide

example : wohnsitzBegruendet .ja .ja = .ja ∧ wohnsitzBegruendet .ja .nein = .nein ∧ wohnsitzBegruendet .nein .ja = .nein ∧
    wohnsitzBegruendet .ja .offen = .offen := by decide
example : gewoehnlicherAufenthalt .ja false false = .ja := by decide

example : lage81 true (some 1) (some 2) = some 2 ∧ lage81 false (some 1) (some 2) = some 1 := by decide

example : inlandVereinbart .nein .sonstige true true true = .wirksam := by decide
example : inlandVereinbart .nein .sonstige false true true = .unwirksam := by decide
example : inlandVereinbart .nein .sonstige true false true = .unwirksam := by decide
example : inlandVereinbart .nein .sonstige true true false = .unwirksam := by decide
example : [Sachart104.par81, .par83, .par83b, .par92d].all abs4Gesperrt = true := by decide
example : inlandVereinbart .ja .par81 true true true = .nachAnderemRecht := by decide
example : inlandVereinbart .offen .sonstige true true true = .offen := by decide
example : inlandDurchEinlassung .nein .sonstige true false true false = .wirksam := by decide
example : inlandDurchEinlassung .nein .sonstige true true true false = .unwirksam := by decide
example : inlandDurchEinlassung .nein .par81 true false true false = .unwirksam := by decide

def musterVereinbarung : Gerichtsstandslage :=
  { vereinbart := some 4, vereinbartUrkundlich := true, vereinbartBestimmt := true }

example : gerichtVereinbart .nein musterVereinbarung true false .bezirksgericht .bezirksgericht false = .wirksam := by decide
example : gerichtVereinbart .nein musterVereinbarung false false .bezirksgericht .bezirksgericht false = .unwirksam := by decide
example : gerichtVereinbart .ja musterVereinbarung true false .bezirksgericht .bezirksgericht false = .nachAnderemRecht := by decide

/-- § 14 Abs 1 KSchG: Gegen den Verbraucher mit Wohnsitz in 2 wirkt die Vereinbarung von 4 nicht; die Lage wird zuerst beschränkt. -/
example : gerichtVereinbart .nein
    (KSchG.Gerichtsstand.lageGegenVerbraucher { musterVereinbarung with wohnsitze := [2] } {}) true false
    .bezirksgericht .bezirksgericht false = .unwirksam := by decide

example : zuordnung49 (.besitzstoerung true) = .absZwei .besitzstoerung := by decide
example : sachlich49 (.bestand false) false 100 = some .bezirksgericht ∧
    sachlich49 (.bestand false) true 100 = some .gerichtshofErsterInstanz := by decide

/-- Erfüllungsort und vereinbartes Gericht bleiben neben dem Fakturengerichtsstand erhalten. -/
example : moeglicheGerichteMitFaktura
    { wohnsitze := [2], erfuellungsort := some 3, erfuellungsortUrkundlich := true, vereinbart := some 4 }
    (.begruendet 7) false true true = [2, 3, 4, 7] := by decide

example : inlandDurchEinlassung .nein .sonstige true false false true = .wirksam := by decide

end AustrianLawLean.JN.ZustaendigkeitErgaenzung
