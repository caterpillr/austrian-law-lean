import AustrianLawLean.ABGB.Aufrechnung
import AustrianLawLean.Grundlagen.DatumZurueck
import AustrianLawLean.IO.WirkungEroeffnung

/-!
# Aufrechnung im Insolvenzverfahren (§§ 19 und 20 IO)

Fassung: RIS, Insolvenzordnung (Gesetzesnummer `10001736`), geltende Fassung am 24. Dezember 2026, CC BY 4.0. § 19 (`NOR40236890`), § 20 (`NOR40236891`).

* **§ 19 Abs 1:** Forderungen, die bei der Eröffnung „bereits aufrechenbar waren, brauchen im Insolvenzverfahren nicht geltend gemacht zu werden“.
* **§ 19 Abs 2:** Es schadet nicht, dass eine der Forderungen „noch bedingt oder betagt“ oder die des Gläubigers „nicht auf eine Geldleistung gerichtet war“. Ist sie bedingt, kann das Gericht eine Sicherheit verlangen.
* **§ 20 Abs 1:** Unzulässig, wenn der Gläubiger „erst nach der Eröffnung des Insolvenzverfahrens Schuldner der Insolvenzmasse geworden“ ist oder seine Forderung erst danach erworben hat; ebenso, wenn er beim Erwerb von der Zahlungsunfähigkeit „Kenntnis hatte oder Kenntnis haben musste“.
* **§ 20 Abs 2:** Doch zulässig, wenn er die Forderung „früher als sechs Monate vor der Eröffnung des Insolvenzverfahrens erworben hat“ oder zur Übernahme verpflichtet war und bei Eingehung dieser Pflicht nichts wusste oder wissen musste.
* **§ 20 Abs 3:** Aufrechenbar sind auch Ansprüche, die nach der Eröffnung „auf Grund der §§ 21 bis 25 entstehen oder nach § 41, Absatz 2, wieder aufleben“.
* **§ 20 Abs 4:** Bei bestimmten Finanz- und Handelsgeschäften gilt eine Vereinbarung, dass bei Eröffnung „alle wechselseitigen Forderungen daraus aufzurechnen sind“.

## Rechtsprechung

Abfrage am 24. Dezember 2026 nach Norm (Justiz), IO/KO: § 19 6/51, § 20 8/66; VwGH: § 19 7/37, § 20 5/39; VfGH: § 20 0/0; je Norm sind höchstens die 20 bis 25 jüngsten Rechtssätze gelesen. Bis 30. Juni 2010 hieß das Gesetz Konkursordnung (KO).

* **OGH RS0017507** (zur KO, zuletzt 2026): Bedingt sind auch »gesetzlich bedingte Forderungen«, etwa der Rückgriff des Bürgen, wenn die Bürgschaft »schon vor Konkurseröffnung bestanden hat«; sonst wäre die Aufrechnung unzulässig. **RS0143780** (17 Ob 1/26k, zur IO): Der Rückzahlungsanspruch aus einem Sparbuch ist bedingt.
* **OGH RS0113488** (zur KO, zuletzt 2026): Unzulässig, wenn die Pflicht des Gläubigers »erst nach oder mit der Konkurseröffnung entstanden ist«.
* **OGH RS0033974** (zur KO, zuletzt 2023): Für die Aufrechnung mit Masseforderungen gelten »nicht die Vorschriften der §§ 19, 20 KO«, nur das ABGB. **RS0064310** (zur KO): Über die Sicherheit entscheidet »das Konkursgericht«; es zählen die Wahrscheinlichkeit der Bedingung und die Zahlungsfähigkeit.
* **OGH RS0112870** (zur KO, zuletzt 2017): Tritt der Verwalter vom Kauf zurück, kann der Verkäufer »ungeachtet des Konkurses« gegen den Anspruch auf Rückgabe des Kaufpreises aufrechnen (Abs 3).
* **LG Feldkirch RFE0100016** (3 R 232/12h, zur IO): Das Verbot nach § 20 Abs 1 wirkt im laufenden Abschöpfungsverfahren weiter (analoge Anwendung mit § 206 Abs 3).

* **OGH RS0064390** (zur KO, zuletzt 2015): Wird jemand erst nach der Eröffnung Schuldner der Masse, »nützt es ihm nichts«, dass seine Forderung älter als sechs Monate ist, weil sich § 20 Abs 2 »wohl nur auf den dritten Fall des § 20 Abs 1 KO bezieht«.
* **OGH RS0064257** (zur KO, zuletzt 2023): Wer aufrechnen darf, muss sich nicht mit der Quote begnügen, »gleichgültig, ob er seine Forderung im Konkurs angemeldet hat oder nicht«. **RS0064293** (zur KO): Zu erklären ist die Aufrechnung »gegenüber dem Masseverwalter«, formfrei und »ohne zeitliche Beschränkung« während des Verfahrens.
* **OGH 6 Ob 179/14p** (verstärkter Senat, 2015), ihm folgend **VwGH Ra 2020/15/0015** (zur IO): Ist ein Sanierungsplan rechtskräftig bestätigt, kann der Gläubiger nur noch bis zur Quote aufrechnen, weil sich »aus § 19 IO eine volle Aufrechnungsbefugnis nicht ableiten lässt«. Anders nur, wenn ihn ein Verschulden des Schuldners an der früheren Erklärung gehindert hat. RS0124179 (2008, zur KO und AO: volle Aufrechnung auch danach) ist damit überholt.
* **VwGH Ro 2023/11/0007** (zur IO, mit Verweis auf OGH 10 ObS 59/22g): Rechnet die Sozialversicherung gegen den unpfändbaren Teil einer Pension auf, werden »die Bestimmungen der Insolvenzordnung ausgeblendet«.
* **OGH RS0064281** (zur KO): Der Bürge kann den Rückgriff auch aufrechnen, wenn er erst nach der Eröffnung gezahlt hat, sofern er sich zu einer Zeit verpflichtet hat, in der er von der Zahlungsunfähigkeit »weder Kenntnis hatte noch Kenntnis haben musste«. **RS0051630** (zur KO): Ebenso der Besteller gegen den Werklohn, wenn das Werk erst danach fertig wird.
* **OGH RS0064236** (zur KO, zuletzt 2015): Die Regeln sind »zwingend«. **RS0064346** (zur KO): Eine unzulässige Aufrechnung hat »der Masse gegenüber keine Wirkung«.

## Befunde

* **Ein Tag entscheidet** (`io_aufrechnung_20`): Wer am Tag der Bekanntmachung noch Schuldner wird, kann aufrechnen, am Tag danach nicht mehr.
* **Kenntnis schadet nur beim Erwerb in den letzten sechs Monaten** (`io_aufrechnung_20`): Ist die Forderung älter, bleibt die Aufrechnung trotz Kenntnis zulässig.
* **Leichter als außerhalb der Insolvenz** (`io_aufrechnung_erleichtert`): Eine noch nicht fällige Forderung hindert nicht.

## Auslegung

* **Was Abs 2 aufhebt:** Der Wortlaut sagt nur, die Aufrechnung sei „jedoch zulässig“. Das Modell liest das als Ausnahme vom Verbot wegen Kenntnis (Abs 1 Satz 2). Wer erst nach der Eröffnung Schuldner der Masse wird, kann also auch mit einer alten Forderung nicht aufrechnen. Wörtlich genommen könnte Abs 2 auch Abs 1 Satz 1 verdrängen; dagegen RS0064390.
* **Ansprüche nach Abs 3 und neue Schuld:** Abs 3 erlaubt die Aufrechnung mit Ansprüchen, die nach der Eröffnung entstehen. Schuldet der Gläubiger der Masse erst seither etwas aus einem anderen Geschäft, kann man Abs 3 als Ausnahme auch davon lesen oder das Verbot nach Abs 1 Satz 1 daneben gelten lassen: `offen`. Bei Schulden aus demselben Rechtsverhältnis trägt RS0112870 das `ja`.
* **Nur Geld gegen Geld** (§ 19 Abs 2 Satz 2): Umgerechnet wird nur die Forderung des Gläubigers. Schuldet er der Masse Ware, fehlt danach die Gleichartigkeit, auch wenn er selbst Ware gleicher Art zu bekommen hatte. Das ist eine Folgerung aus dem Text; eine Entscheidung ist nicht gefunden.
* **Sechs Monate** (Abs 2): zurückgerechnet vom Tag der Bekanntmachung oder vom Beginn der Wirkung (§ 2 Abs 1). Fallen die Ergebnisse auseinander, `offen`.
* **Kein Anmelden** (§ 19 Abs 1): Der Text sagt es nur für Forderungen, die schon aufrechenbar waren. Zu anderen, etwa damals noch bedingten, sagt er nichts (`nichtGeregelt`). RS0064257 unterscheidet nicht und verlangt die Anmeldung von niemandem, der aufrechnen darf.

## Zeitlicher Bereich

* Beide Bestimmungen idF BGBl. I Nr. 147/2021 ab 27. Juli 2021. Ältere Fassungen sind nicht verglichen; das Modul prüft keinen Stichtag.

## Nicht modelliert

* Die Voraussetzungen der Aufrechnung nach §§ 1438 ff ABGB: `ABGB.Aufrechnung`. Wann ein Gläubiger die Zahlungsunfähigkeit kennen muss, ist eine Eingabe.
* Der Umfang der in Abs 4 genannten Geschäfte nach der Verordnung (EU) Nr. 575/2013, dem BWG und dem BörseG 2018.
* Anfechtung der Aufrechnungslage (§§ 27 ff). Aufrechnung nach dem Ende des Verfahrens, vor allem die Grenze der Quote nach einem Sanierungsplan (§ 156), und gegen Vermögen, das nicht zur Masse gehört.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 19, 20 IO (Aufrechnung im Insolvenzverfahren, Netting) | `io_aufrechnung_erleichtert`, `io_aufrechnung_19`, `io_aufrechnung_20`, `io_netting_faelle`

namespace AustrianLawLean.IO.Aufrechnung

open AustrianLawLean.ABGB.Aufrechnung (Aufrechnungslage)
open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.DatumZurueck (monateZurueck)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Wertung.Wertung (und oder nicht ofBool)
open AustrianLawLean.IO.WirkungEroeffnung (wirkungsbeginn nachEroeffnung)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)

/-! ## Erleichterungen (§ 19) -/

/-- § 19 Abs 2 Satz 1: Die Lage, wie sie im Insolvenzverfahren zu prüfen ist. Es schadet nicht, dass eine der Forderungen noch betagt war oder dass die Forderung des Gläubigers nicht auf Geld gerichtet war; sie wird nach §§ 14 und 15 in Geld umgerechnet. `gegenforderung…` ist die des Gläubigers. Danach ist sie Geld, und gleichartig ist sie nur, wenn auch die Forderung der Masse auf Geld lautet (`masseforderungInGeld`). Die übrigen Voraussetzungen der §§ 1438 und 1439 ABGB bleiben.
    * @key p19/abs2/satz1
    * @key p19/abs2/satz2 -/
def erleichtert (a : Aufrechnungslage) (glaeubigerforderungInGeld masseforderungInGeld : Bool) : Aufrechnungslage :=
  { a with gegenforderungFaellig := true, hauptforderungFaellig := true, gleichartig := if glaeubigerforderungInGeld then a.gleichartig else masseforderungInGeld }

/-- Eine noch nicht fällige Forderung des Gläubigers: außerhalb der Insolvenz keine Aufrechnung, nach § 19 Abs 2 schon. Fehlt die Gegenseitigkeit, hilft § 19 nicht. Eine Forderung des Gläubigers auf Ware gegen eine Geldforderung der Masse: aufrechenbar. Ware gegen Ware: nicht, auch wenn beide vorher gleichartig waren. -/
theorem io_aufrechnung_erleichtert :
    let l := ABGB.Aufrechnung.beispiel
    { l with gegenforderungFaellig := false }.tritt_ein .mitRechtsprechung = false ∧ (erleichtert { l with gegenforderungFaellig := false } true true).tritt_ein .mitRechtsprechung = true ∧ (erleichtert { l with hauptforderungFaellig := false } true true).tritt_ein .mitRechtsprechung = true ∧
    (erleichtert { l with gleichartig := false } false true).tritt_ein .mitRechtsprechung = true ∧ (erleichtert { l with gleichartig := false } false false).tritt_ein .mitRechtsprechung = false ∧ (erleichtert l false false).tritt_ein .mitRechtsprechung = false ∧ (erleichtert l true false).tritt_ein .mitRechtsprechung = true ∧
    (erleichtert { l with gleichartig := false } true false).tritt_ein .mitRechtsprechung = false ∧ (erleichtert { l with gegenseitig := false } true true).tritt_ein .mitRechtsprechung = false := by
  decide

/-- § 19 Abs 1: Muss der Gläubiger die Forderung im Insolvenzverfahren geltend machen, um aufrechnen zu können? Nicht, wenn sie bei der Eröffnung „bereits aufrechenbar“ war.
    * @key p19/abs1 -/
def ohneAnmeldung (beiEroeffnungAufrechenbar : Bool) : Ausgang := if beiEroeffnungAufrechenbar then .besteht else .nichtGeregelt

/-- § 19 Abs 2 Satz 3: Kann das Gericht die Aufrechnung von einer Sicherheit abhängig machen? Nur bei einer bedingten Forderung des Gläubigers. Gericht ist das Insolvenzgericht (RS0064310).
    * @key p19/abs2/satz3 -/
def sicherheitAuftragbar (glaeubigerforderungBedingt : Bool) : Ausgang := if glaeubigerforderungBedingt then .besteht else .nichtGeregelt

/-- Ohne Anmeldung und mit Sicherheit nur in den Fällen, die § 19 nennt. -/
theorem io_aufrechnung_19 : ohneAnmeldung true = .besteht ∧ ohneAnmeldung false = .nichtGeregelt ∧ sicherheitAuftragbar true = .besteht ∧ sicherheitAuftragbar false = .nichtGeregelt := by decide

/-! ## Verbote und Ausnahmen (§ 20) -/

/-- Ein Gläubiger will seine Forderung gegen eine Forderung der Masse aufrechnen. Keine Voreinstellung. -/
structure Fall where
  /-- Seit wann er der Masse (vorher: dem Schuldner) etwas schuldet. Bei bedingten Forderungen zählt der Tag des Rechtsgeschäfts oder Sachverhalts, der sie begründet hat (RS0017507); beim Werklohn zählt der Vertrag, nicht die Fertigstellung (RS0051630). -/
  schuldnerSeit : Datum
  /-- Wann er seine Forderung gegen den Schuldner erworben hat. Auch hier zählt bei bedingten Forderungen, wann sie begründet wurden: beim Rückgriff des Bürgen die Bürgschaft, nicht die Zahlung (RS0064281). -/
  erworben : Datum
  /-- Beim Erwerb kannte er die Zahlungsunfähigkeit oder musste sie kennen. -/
  kenntnisBeiErwerb : Wertung
  /-- War er zur Übernahme der Forderung verpflichtet? Wenn ja: ob er bei Eingehung der Pflicht die Zahlungsunfähigkeit kannte oder kennen musste. -/
  uebernahmepflicht : Option Wertung
  /-- Seine Forderung ist nach der Eröffnung nach §§ 21 bis 25 entstanden oder nach § 41 Abs 2 wieder aufgelebt (Abs 3). -/
  anspruchNachAbs3 : Bool
  /-- Stammen seine Schuld und seine Forderung aus demselben Rechtsverhältnis, etwa Rückgabe des Kaufpreises und Schadenersatz nach demselben Rücktritt (RS0112870)? Zählt nur bei Abs 3. -/
  dasselbeRechtsverhaeltnis : Wertung

/-- § 20 Abs 2: Hat er die Forderung „früher als sechs Monate vor der Eröffnung“ erworben? Zurückgerechnet vom Beginn der Wirkung und vom Tag der Bekanntmachung; fallen die Ergebnisse auseinander, `offen`.
    * @key p20/abs2 -/
def frueherAlsSechsMonate (bekanntmachung erworben : Datum) : Wertung :=
  if Datum.lt erworben (monateZurueck bekanntmachung 6) then .ja
  else if Datum.lt erworben (monateZurueck (wirkungsbeginn bekanntmachung) 6) then .offen else .nein

/-- § 20 Abs 1 Satz 1: Das Verbot, weil eine der Forderungen erst nach der Eröffnung dazukam.
    * @key p20/abs1/satz1 -/
def nachtraeglich (bekanntmachung : Datum) (f : Fall) : Bool := nachEroeffnung bekanntmachung f.schuldnerSeit || nachEroeffnung bekanntmachung f.erworben

/-- § 20 Abs 1 Satz 2 und Abs 2: Das Verbot wegen Kenntnis der Zahlungsunfähigkeit, mit seinen beiden Ausnahmen.
    * @key p20/abs1/satz2
    * @key p20/abs2 -/
def verdaechtig (bekanntmachung : Datum) (f : Fall) : Wertung :=
  f.kenntnisBeiErwerb.und ((frueherAlsSechsMonate bekanntmachung f.erworben).nicht.und (match f.uebernahmepflicht with | none => .ja | some k => k))

/-- § 20 Abs 1 bis 3: Ist die Aufrechnung zulässig, soweit es auf § 20 ankommt? Abs 3 erlaubt sie mit Ansprüchen des Gläubigers, die erst nach der Eröffnung entstanden sind. Schuldet auch er der Masse erst seither, sagt Abs 3 nicht, ob das Verbot nach Abs 1 Satz 1 bleibt (RS0064390): `ja` bei Schulden aus demselben Rechtsverhältnis (RS0112870), sonst `offen`.
    * @key p20/abs1-3 -/
def zulaessig (bekanntmachung : Datum) (f : Fall) : Wertung :=
  if f.anspruchNachAbs3 then (if nachEroeffnung bekanntmachung f.schuldnerSeit && f.dasselbeRechtsverhaeltnis ≠ .ja then .offen else .ja) else if nachtraeglich bekanntmachung f then .nein else (verdaechtig bekanntmachung f).nicht

/-- Bekanntmachung am 12. November 2026. -/
theorem io_aufrechnung_20 :
    let z := zulaessig ⟨2026, 11, 12⟩
    let f : Fall := ⟨⟨2026, 3, 2⟩, ⟨2026, 9, 1⟩, .nein, none, false, .nein⟩
    z f = .ja ∧ z { f with schuldnerSeit := ⟨2026, 11, 12⟩ } = .ja ∧ z { f with schuldnerSeit := ⟨2026, 11, 13⟩ } = .nein ∧ z { f with erworben := ⟨2026, 11, 13⟩ } = .nein ∧ z { f with erworben := ⟨2026, 11, 13⟩, anspruchNachAbs3 := true } = .ja ∧
    z { f with schuldnerSeit := ⟨2026, 11, 13⟩, anspruchNachAbs3 := true } = .offen ∧ z { f with schuldnerSeit := ⟨2026, 11, 13⟩, anspruchNachAbs3 := true, dasselbeRechtsverhaeltnis := .ja } = .ja ∧ z { f with schuldnerSeit := ⟨2026, 11, 13⟩, anspruchNachAbs3 := true, dasselbeRechtsverhaeltnis := .offen } = .offen ∧ z { f with schuldnerSeit := ⟨2026, 11, 13⟩, dasselbeRechtsverhaeltnis := .ja } = .nein ∧ z { f with schuldnerSeit := ⟨2026, 11, 12⟩, anspruchNachAbs3 := true } = .ja ∧
    z { f with kenntnisBeiErwerb := .ja } = .nein ∧ z { f with kenntnisBeiErwerb := .offen } = .offen ∧ z { f with kenntnisBeiErwerb := .ja, erworben := ⟨2026, 5, 11⟩ } = .ja ∧ z { f with kenntnisBeiErwerb := .ja, erworben := ⟨2026, 5, 12⟩ } = .offen ∧ z { f with kenntnisBeiErwerb := .ja, erworben := ⟨2026, 5, 13⟩ } = .nein ∧
    z { f with kenntnisBeiErwerb := .ja, uebernahmepflicht := some .nein } = .ja ∧ z { f with kenntnisBeiErwerb := .ja, uebernahmepflicht := some .ja } = .nein ∧ z { f with erworben := ⟨2026, 4, 1⟩, kenntnisBeiErwerb := .ja, schuldnerSeit := ⟨2026, 12, 1⟩ } = .nein := by
  decide

/-! ## Vertragliches Netting (§ 20 Abs 4) -/

/-- Die Geschäfte, die Abs 4 nennt. -/
inductive Geschaeft where
  /-- Z 1: Finanzgeschäfte nach Anhang II der Verordnung (EU) Nr. 575/2013, auch Kreditderivate. -/
  | derivat
  /-- Z 2: verkaufte Optionen auf Zinsen, Währungen, Edelmetalle, Rohstoffe, Wertpapiere oder Indizes. -/
  | verkaufteOption
  /-- Z 2a: Handel mit börsennotierten Waren und Rohstoffen; `eigenbedarf`: Er dient der Deckung des Eigenbedarfs. -/
  | warenhandel (eigenbedarf : Bool)
  /-- Z 3: Pensionsgeschäfte. -/
  | pensionsgeschaeft
  /-- Z 4: Wertpapierverleih und Wertpapierleihe. -/
  | wertpapierleihe
  /-- Ein anderer Vertrag. -/
  | anderes
  deriving DecidableEq, Repr

/-- Fällt das Geschäft unter Abs 4? Beim Warenhandel nur „reine Handelsgeschäfte“.
    * @key p20/abs4/z1
    * @key p20/abs4/z2
    * @key p20/abs4/z2a
    * @key p20/abs4/z3
    * @key p20/abs4/z4 -/
def Geschaeft.genannt : Geschaeft → Bool
  | .anderes | .warenhandel true => false
  | _ => true

/-- § 20 Abs 4: Sind die Forderungen aus dem Vertrag aufrechenbar? Er muss wegen der Eröffnung aufgelöst worden sein, und vereinbart sein muss beides: Auflösung (oder ein Auflösungsrecht) bei Eröffnung und Aufrechnung aller wechselseitigen Forderungen daraus. Sonst gelten die Absätze 1 bis 3.
    * @key p20/abs4/satz1
    * @key p20/abs4/s1 -/
def netting (g : Geschaeft) (aufgeloestWegenEroeffnung aufloesungVereinbart aufrechnungVereinbart : Bool) : Ausgang :=
  if g.genannt && aufgeloestWegenEroeffnung && aufloesungVereinbart && aufrechnungVereinbart then .besteht else .nichtGeregelt

/-- Jede Ziffer des Abs 4, ein anderer Vertrag und je eine fehlende Voraussetzung. -/
theorem io_netting_faelle :
    netting .derivat true true true = .besteht ∧ netting .verkaufteOption true true true = .besteht ∧ netting (.warenhandel false) true true true = .besteht ∧ netting (.warenhandel true) true true true = .nichtGeregelt ∧ netting .pensionsgeschaeft true true true = .besteht ∧ netting .wertpapierleihe true true true = .besteht ∧ netting .anderes true true true = .nichtGeregelt ∧
    netting .derivat false true true = .nichtGeregelt ∧ netting .derivat true false true = .nichtGeregelt ∧ netting .derivat true true false = .nichtGeregelt := by
  decide

end AustrianLawLean.IO.Aufrechnung
