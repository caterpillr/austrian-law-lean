import AustrianLawLean.AVG.Fristen
import AustrianLawLean.Grundlagen.WertungSchnittstelle

/-!
# Fund: verlorene und vergessene Sachen, Finderlohn, Schatz (§§ 388 bis 400 ABGB)

Fassung: RIS, geltende Fassung am 5. Dezember 2026. ABGB § 388 (`NOR40032794`), § 389
(`NOR40032795`), § 390 (`NOR40032796`), § 391 (`NOR40032797`), § 392 (`NOR40032798`), § 393
(`NOR40032799`), § 394 (`NOR40032800`), § 395 (`NOR40252007`), § 396 (`NOR40032802`), § 397
(`NOR40032803`), § 398 (`NOR12018126`), § 399 (`NOR40032804`), § 400 (`NOR12018128`). Eine Abfrage mit
`--datum 2029-01-01` liefert für §§ 388, 391, 393 und 395 dieselben Dokumentnummern wie heute; eine
angekündigte Änderung gibt es im RIS nicht.

Zitate:
* **§ 388 Abs 1 ABGB:** „Verloren sind bewegliche, in niemandes Gewahrsame stehende Sachen, die ohne
  den Willen des Inhabers aus seiner Gewalt gekommen sind.“
* **§ 388 Abs 2 ABGB:** „Vergessen sind bewegliche Sachen, die ohne den Willen des Inhabers an einem
  fremden, unter der Aufsicht eines anderen stehenden Ort zurückgelassen worden und dadurch in fremde
  Gewahrsame gekommen sind.“
* **§ 389 Abs 1 ABGB:** „Finder ist, wer eine verlorene oder vergessene Sache entdeckt und an sich
  nimmt.“
* **§ 390 ABGB:** „Der Finder hat den Fund unverzüglich der zuständigen Fundbehörde (§ 14 Abs. 5 SPG)
  unter Abgabe der gefundenen Sache anzuzeigen und über alle für die Ausforschung eines Verlustträgers
  maßgeblichen Umstände Auskunft zu geben.“
* **§ 391 ABGB:** „Die Pflichten nach § 390 bestehen nicht, wenn 1. der Finder die gefundene Sache einem
  Verlustträger vor der Anzeigeerstattung ausfolgt oder 2. der gemeine Wert der gefundenen Sache 10 Euro
  nicht übersteigt, es sei denn erkennbar, dass die Wiedererlangung der Sache für einen Verlustträger von
  erheblicher Bedeutung ist.“
* **§ 392 ABGB:** „Der Finder hat gegen den, dem der Fundgegenstand ausgefolgt wird, Anspruch auf
  Finderlohn und auf Ersatz des notwendig und zweckmäßig gemachten Aufwandes.“
* **§ 393 Abs 1 ABGB:** „Der Finderlohn beträgt bei verlorenen Sachen 10 vH, bei vergessenen Sachen 5 vH
  des gemeinen Wertes. Übersteigt der gemeine Wert 2 000 Euro, so beträgt der Finderlohn in Rücksicht des
  Übermaßes die Hälfte dieser Hundertersätze.“
* **§ 393 Abs 2 ABGB:** „Bei unschätzbaren Sachen und solchen, deren Wiedererlangung für den
  Verlustträger von erheblicher Bedeutung ist, ist der Finderlohn nach billigem Ermessen festzulegen;
  hierbei ist auf die Grundsätze des Abs. 1, auf die dem Finder entstandene Mühe und auf den dem
  Verlustträger durch die Wiedererlangung der gefundenen Sache verschafften Vorteil Bedacht zu nehmen.“
* **§ 394 ABGB:** „Ein Anspruch auf Finderlohn besteht nicht, wenn 1. die Sache von einer Person im
  Rahmen ihrer privat- oder öffentlich-rechtlichen, die Rettung der Sache umfassenden Pflicht gefunden
  worden ist oder 2. der Finder die in den §§ 390 und 391 enthaltenen Anordnungen schuldhaft verletzt hat
  oder 3. die vergessene Sache auch sonst ohne deren Gefährdung wiedererlangt worden wäre.“
* **§ 395 ABGB:** „Wird die Sache innerhalb eines Jahres oder, wenn der gemeine Wert der Sache im
  Zeitpunkt des Fundes 100 Euro nicht übersteigt, innerhalb eines halben Jahres von keinem Verlustträger
  angesprochen, so erwirbt der Finder das Eigentum an der in seiner Gewahrsame befindlichen Sache mit
  Ablauf der Frist, an der abgegebenen Sache mit ihrer Ausfolgung an ihn. Die Frist beginnt im Fall des
  § 391 Z 2 mit dem Zeitpunkt des Findens, sonst mit der Erstattung der Anzeige (§ 390).“
* **§ 396 ABGB:** „Wer eine verlorene oder vergessene Sache entdeckt, sie aber nicht an sich nehmen kann,
  hat Anspruch auf die Hälfte des im § 393 bestimmten Finderlohnes, wenn er die Entdeckung einer im § 390
  bezeichneten Stelle anzeigt und der Verlustträger die Sache dadurch wiedererlangt, es sei denn, dass
  dieser die Sache auch sonst ohne deren Gefährdung wiedererlangt hätte. § 394 Z 1 ist anzuwenden.“
* **§ 397 ABGB:** „(1) Werden vergrabene, eingemauerte oder sonst verborgene Sachen eines unbekannten
  Eigentümers entdeckt, so gilt sinngemäß das, was für die verlorenen Sachen bestimmt ist. (2) Der
  Finderlohn ist auch dann nicht zu entrichten, wenn die Sache auch sonst ohne deren Gefährdung
  wiedererlangt worden wäre.“
* **§ 398 ABGB:** „Bestehen die entdeckten Sachen in Geld, Schmuck oder andern Kostbarkeiten, die so
  lange im Verborgenen gelegen haben, daß man ihren vorigen Eigenthümer nicht mehr erfahren kann, dann
  heißen sie ein Schatz. Die Entdeckung eines Schatzes ist von der Obrigkeit der Landesstelle
  anzuzeigen.“
* **§ 399 ABGB:** „Von einem Schatz erhalten der Finder und der Eigentümer des Grundes je die Hälfte.“
* **§ 400 ABGB:** „Wer sich dabey einer unerlaubten Handlung schuldig gemacht; wer ohne Wissen und
  Willen des Nutzungseigenthümers den Schatz aufgesucht; oder den Fund verheimlichet hat; dessen Antheil
  soll dem Angeber; oder, wenn kein Angeber vorhanden ist, dem Staate zufallen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur "ABGB §388"` und `"ABGB §393"` beim OGH (Justiz); zu den übrigen Paragraphen
nicht eigens. Die Rechtssätze sind nach ihrem Datum teils älter als die geltende Fassung der §§ 388 ff;
ob sie zur heutigen Fassung noch passen, ist nicht geprüft.
* **OGH RS0012100** (Norm § 388): »Eine zur Zeit des Sommerräumungsverkaufes von einer Kundin auf einem
  Ladentisch eines Großkaufhauses vergessene Tasche, die einige Zeit später von einer Verkäuferin
  entdeckt und ins Fundbüro des Kaufhauses getragen wird, ist keine verlorene Sache i.S. der §§ 388 ff
  ABGB.« Wortlaut: eine in einem Geschäft vergessene Tasche ist keine verlorene Sache. **Anwendung** auf
  die Straßenbahn (Fall 4.13): ein Wagen, den ein Verkehrsunternehmen beaufsichtigt, ist ein fremder,
  unter der Aufsicht eines anderen stehender Ort im Sinn des § 388 Abs 2; die Sache gilt dann im Modell
  als vergessen (eine Annahme, die das Modell als Parameter `anFremdemOrtUnterAufsicht` führt).
* **OGH RS0011012, RS0011013** (Norm §§ 388 ff): Wer einen Fundgegenstand einem Liftwart oder einer
  Hotelrezeption übergibt, gibt ihn dem Unternehmer, nicht der Person; **Lehre** daraus für die
  Anzeige nach § 390: nicht modelliert.
* **OGH RS0011031** (Norm § 393): betrifft eine Ermessensentscheidung der Verwaltungsbehörde über die Art
  der Verwahrung im Amtshaftungsverfahren; für den Finderlohn nach § 393 selbst enthält die
  Rechtssatzdatenbank unter dieser Norm keinen Rechtssatz, daher keine eigene Rechtsprechung zum
  Finderlohn.

## Befunde

* **Vergessen zahlt halb so viel (`vergessen_hoechstens_halb`):** Bei gleichem gemeinen Wert ist der
  Finderlohn für eine vergessene Sache höchstens halb so hoch wie für eine verlorene (5 statt 10 vH,
  ohne Rundung genau die Hälfte). Dasselbe Modell zeigt die Straßenbahn-Geldbörse mit 300 Euro:
  15 Euro vergessen, 30 Euro verloren (`finderlohn_beispiele`).
* **Mehr Wert, nie weniger Finderlohn (`finderlohn_monoton`):** Wegen der Halbierung über 2 000 Euro
  steigt der Finderlohn mit dem Wert weiter, nur flacher.
* **Verletzung der Anzeigepflicht kostet den Finderlohn (`schuldhafte_verletzung_kein_lohn`); das
  Eigentum erwirbt nur, wer überhaupt anzeigt (`ohne_anzeige_kein_eigentum`):** § 394 Z 2 schließt nur den
  Finderlohn aus; § 395 knüpft den Eigentumserwerb nach dem Wortlaut nicht an die rechtzeitige Erfüllung
  der Pflichten, wohl aber an den Beginn der Frist, und die beginnt (außer bis 10 Euro, § 391 Z 2) „mit der
  Erstattung der Anzeige“. Wer eine Anzeige nur verspätet erstattet, verliert den Finderlohn, nicht das
  Eigentum (`erwerb_ohne_pflichtbezug`: die Funktion `eigentum` kennt keine Pflichtverletzung); wer nie
  anzeigt, bei dem beginnt die Frist nie, und es gibt keinen Eigentumserwerb nach § 395. Ob die
  Rechtsprechung dennoch einschränkt, ist hier nicht abgefragt.
* **Die Ausschlussgründe Z 2 und Z 3 sind Wertungen (`finderlohn_wertung_monoton`, `finderlohn_wertung_exakt`,
  `entdeckerlohn_wertung_exakt`, `finderlohn_offen_beispiele`):** Ob der Finder
  die Anordnungen der §§ 390 und 391 „schuldhaft“ verletzt hat (§ 394 Z 2; Verschulden, auch „unverzüglich“) und ob die
  vergessene Sache „auch sonst ohne deren Gefährdung wiedererlangt worden wäre“ (§ 394 Z 3, § 396, § 397 Abs 2; hypothetischer
  Verlauf und Gefährdung), sind unbestimmte Rechtsbegriffe und daher `Wertung`en (`ja`, `nein`, `offen`; Voreinstellung `offen`,
  seit AP 209c, früher stillschweigend `false`). Sind sie offen und steht kein anderer Ausschluss fest, ist der Finderlohn
  `ausschlussOffen`: weder ein Betrag noch Ermessen noch „keiner“. Was feststeht, schlägt die offene Wertung: kein Fund ergibt
  `keiner`, eine Rettungspflicht (Z 1) oder ein feststehender anderer Grund ebenso.
* **Zehn Euro und die Anzeigepflicht (`anzeigepflicht_beispiele`):** Bis 10 Euro (1 000 Cent) besteht
  keine Pflicht, außer es ist erkennbar, dass die Wiedererlangung für den Verlustträger von erheblicher
  Bedeutung ist; bei 10,01 Euro besteht sie.
* **Frist 6 oder 12 Monate (`kurze_frist_nur_bis_100_euro`):** Bis 100 Euro (10 000 Cent) gilt das halbe
  Jahr; ab 100,01 Euro ein Jahr. Wer sich innerhalb der Frist meldet, verhindert den Erwerb
  (`anspruch_haelt_eigentum_ab`).
* **Schatz (`schatz_summe`, `halbe_halbe`):** Finder und Grundeigentümer teilen je zur Hälfte; der
  Cent-Rest geht im Modell an den Grundeigentümer. Wer sich nach § 400 vergangen hat, verliert seinen
  Anteil an den Angeber oder, ohne Angeber, an den Staat; zusammen bleibt es immer der ganze Schatz.

**Annahmen:** (1) Beträge in Cent, der gemeine Wert ist Parameter. Der Finderlohn wird je Teil (bis
2 000 Euro und Übermaß) auf ganze Cent abgerundet; das Gesetz sagt nichts zur Rundung. (2) „Unverzüglich“
(§ 390) wird als Frage nach der Erstattung der Anzeige, nicht nach der Dauer, modelliert (der Aufrufer
setzt `schuldhaftPflichtverletzung`, eine `Wertung`). Die Beispiele und Fälle, die einen Finderlohn nennen, nehmen an, dass
kein Ausschlussgrund nach § 394 Z 2 und Z 3 vorliegt (`Fund.ohneAusschluss`: beide Wertungen `nein`, ausdrücklich gesetzt); bei
offener Wertung ist das Ergebnis `ausschlussOffen`. (3) Fristen rechnen mit der Datumsarithmetik des Repos
(`AVG.Fristen.plusMonate`); dass § 902 Abs 2 ABGB gleich rechnet, ist in `ABGB.Verjaehrung` ausgeführt.
(4) Der „Nutzungseigenthümer“ des § 400 wird als Eigentümer des Grundes gelesen (**Lehre/Anwendung**).

## Nicht modelliert

* Was „unverzüglich“ ist, Auskunftspflicht (§ 390), Aufwandsersatz (§ 392 zweiter Teil), Fundbehörde und
  ihre Verwahrung (§ 14 Abs 5 SPG; siehe `SPG.Behoerden`), Rechtsfolgen der Abgabe bei Dritten (Hotel, Lift).
* Billiges Ermessen des Finderlohns (§ 393 Abs 2): nur als Ergebnis `ermessen`, der Betrag ist
  Parameter des Aufrufers.
* Erkennbarkeit der erheblichen Bedeutung (§ 391 Z 2, § 393 Abs 2): Parameter.
* Fund auf Schiffen, Denkmalfund (DMSG, AP 86), Fundtiere (§ 383 ABGB), Fund durch Minderjährige,
  Verlustträger, die sich nicht ausweisen, Versteigerung, Rückgabe nach Eigentumserwerb.
* Der Schatz nach § 398 ist nur klassifiziert (Voraussetzungen als Bool), die Anzeige „von der Obrigkeit
  der Landesstelle“ nicht; Fund auf fremdem Grund und Erwerb vom Staat nach Verfall nicht.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 388 bis 400 ABGB (verloren, vergessen, Anzeige, Finderlohn mit den Ausschlussgründen schuldhafte Pflichtverletzung und Gefährdung als Wertung und Offen-Ausgang `ausschlussOffen`, Eigentumserwerb, Schatz), OGH RS0012100 | `vergessen_hoechstens_halb`, `finderlohn_monoton`, `schuldhafte_verletzung_kein_lohn`, `anspruch_haelt_eigentum_ab`, `kurze_frist_nur_bis_100_euro`, `schatz_summe`, `finderlohn_wie_bisher`, `finderlohn_wertung_monoton`, `finderlohn_wertung_exakt`, `finderlohn_offen_beispiele`

namespace AustrianLawLean.ABGB.Fund

open AustrianLawLean.AVG.Fristen

/-! ## Begriffe (§ 388, § 397) -/

/-- Art des Fundes: § 388 Abs 1 (verloren), § 388 Abs 2 (vergessen), § 397 (verborgen; sinngemäß wie
    verloren), oder kein Fund im Sinn der §§ 388 ff. -/
inductive Fundart where
  | verloren
  | vergessen
  | verborgen
  | keinFund
  deriving DecidableEq, Repr

/-- Sachverhalt zur Einordnung nach § 388. -/
structure Lage where
  /-- § 388 Abs 1 und 2: bewegliche Sache. -/
  beweglich : Bool
  /-- § 388 Abs 1 und 2: ohne den Willen des Inhabers aus seiner Gewalt gekommen bzw. zurückgelassen. -/
  ohneWillenDesInhabers : Bool
  /-- § 388 Abs 2: Die Sache liegt an einem fremden, unter der Aufsicht eines anderen stehenden Ort und
      ist dadurch in fremde Gewahrsame gekommen. Sonst steht sie in niemandes Gewahrsame
      (§ 388 Abs 1). -/
  anFremdemOrtUnterAufsicht : Bool
  deriving DecidableEq, Repr

/-- § 388: Einordnung. Eine bewegliche Sache, die ohne den Willen des Inhabers aus seiner Gewalt kam,
    ist vergessen, wenn sie an einem fremden, beaufsichtigten Ort liegt (Abs 2), sonst verloren (Abs 1).
    Sonst ist es kein Fund. Verborgene Sachen (§ 397) setzt der Aufrufer unmittelbar als `verborgen`. -/
def einordnung (l : Lage) : Fundart :=
  if l.beweglich && l.ohneWillenDesInhabers then
    if l.anFremdemOrtUnterAufsicht then .vergessen else .verloren
  else .keinFund

/-! ## Anzeigepflicht (§§ 390, 391) -/

/-- Zehn Euro in Cent (§ 391 Z 2). -/
def zehnEuro : Nat := 1000

/-- § 390 mit § 391: Der Finder muss unverzüglich der Fundbehörde anzeigen und die Sache abgeben, außer
    er hat sie einem Verlustträger vor der Anzeige ausgefolgt (Z 1) oder der gemeine Wert beträgt höchstens
    10 Euro und es ist nicht erkennbar, dass die Wiedererlangung für einen Verlustträger von erheblicher
    Bedeutung ist (Z 2). `wert` ist der gemeine Wert in Cent. -/
def anzeigepflicht (wert : Nat) (ausgefolgtVorAnzeige erheblicheBedeutung : Bool) : Bool :=
  !ausgefolgtVorAnzeige && (decide (zehnEuro < wert) || erheblicheBedeutung)

/-! ## Finderlohn (§§ 392 bis 397) -/

/-- Ergebnis der Finderlohnberechnung. Ermessen und „kein Anspruch“ sind eigene Ausgänge, nie ein Betrag
    von 0. -/
inductive Finderlohn where
  /-- § 393 Abs 1: fester Betrag in Cent. -/
  | betrag (cent : Nat)
  /-- § 393 Abs 2: unschätzbare Sache oder erhebliche Bedeutung der Wiedererlangung; Finderlohn nach
      billigem Ermessen (der Betrag ist nicht Teil des Modells). -/
  | ermessen
  /-- § 394 oder § 397 Abs 2: kein Anspruch auf Finderlohn (oder kein Fund). -/
  | keiner
  /-- Offen (AP 209c): Es liegt ein Fund vor, und kein Ausschlussgrund steht fest, aber ob der Finder die Anordnungen der
      §§ 390 und 391 schuldhaft verletzt hat (§ 394 Z 2) oder die Sache auch sonst ohne ihre Gefährdung wiedererlangt worden
      wäre (§ 394 Z 3, § 396, § 397 Abs 2), ist offen: weder ein Betrag noch Ermessen noch „keiner“. -/
  | ausschlussOffen
  deriving DecidableEq, Repr

/-- Der Fund, für den Finderlohn verlangt wird. -/
structure Fund where
  /-- Verloren, vergessen oder verborgen (§§ 388, 397). -/
  art : Fundart
  /-- Gemeiner Wert in Cent. -/
  wert : Nat
  /-- § 393 Abs 2: unschätzbare Sache oder Wiedererlangung von erheblicher Bedeutung. -/
  unschaetzbarOderBedeutend : Bool := false
  /-- § 394 Z 1: Gefunden im Rahmen einer die Rettung der Sache umfassenden Pflicht (privat- oder
      öffentlich-rechtlich). -/
  rettungspflicht : Bool := false
  /-- § 394 Z 2: Der Finder hat die Anordnungen der §§ 390 und 391 schuldhaft verletzt (Wertung: Verschulden; Voreinstellung
      `offen`, nicht entschieden; seit AP 209c `Wertung`, früher `Bool := false`). -/
  schuldhaftPflichtverletzung : Grundlagen.Wertung.Wertung := .offen
  /-- § 394 Z 3, § 397 Abs 2: Die Sache wäre auch sonst ohne ihre Gefährdung wiedererlangt worden (Wertung: hypothetischer
      Verlauf und Gefährdung; Voreinstellung `offen`; seit AP 209c `Wertung`, früher `Bool := false`). -/
  ohneGefaehrdungSonstWiedererlangt : Grundlagen.Wertung.Wertung := .offen
  deriving DecidableEq, Repr

/-- Ein Fund ohne Ausschlussgrund nach § 394 Z 2 und Z 3: **Annahme**, dass der Finder die Anzeigepflichten nicht schuldhaft
    verletzt hat und die Sache nicht auch sonst ohne Gefährdung wiedererlangt worden wäre (beide Wertungen ausdrücklich
    `nein`); die übrigen Felder haben ihre Voreinstellung (`unschaetzbarOderBedeutend` und `rettungspflicht` `false`). -/
def Fund.ohneAusschluss (art : Fundart) (wert : Nat) : Fund :=
  { art := art, wert := wert, schuldhaftPflichtverletzung := .nein, ohneGefaehrdungSonstWiedererlangt := .nein }

/-- Zwei Tausend Euro in Cent (§ 393 Abs 1 Satz 2). -/
def zweitausendEuro : Nat := 200000

/-- § 393 Abs 1 Satz 1: Hundertersatz des Finderlohns: 10 vH bei verlorenen, 5 vH bei vergessenen Sachen;
    verborgene Sachen sinngemäß wie verlorene (§ 397 Abs 1). Bei „kein Fund“ 0 (unbenutzt). -/
def hundertersatz : Fundart → Nat
  | .verloren => 10
  | .vergessen => 5
  | .verborgen => 10
  | .keinFund => 0

/-- § 393 Abs 1: Betrag nach den Hundertersätzen. Bis 2 000 Euro der volle Hundertersatz, für das
    Übermaß die Hälfte. Je Teil auf ganze Cent abgerundet. -/
def grundbetrag (art : Fundart) (wert : Nat) : Nat :=
  hundertersatz art * min wert zweitausendEuro / 100 + hundertersatz art * (wert - zweitausendEuro) / 200

/-- § 394 und § 397 Abs 2: Ausschluss des Finderlohns, als `Wertung`: Kleene-„oder“ aus der Rettungspflicht (Z 1; Tatsache), der
    schuldhaften Verletzung (Z 2; Wertung) und, nur bei vergessenen und verborgenen Sachen, dem Wiedererlangen ohne
    Gefährdung (Z 3, § 397 Abs 2; Wertung). Bei verlorenen Sachen schadet das Wiedererlangen auf anderem Weg nicht. Steht
    ein Grund fest, ist das Ergebnis `ja`, auch wenn der andere offen ist; sonst `nein` oder `offen`. -/
def ausschlussW (f : Fund) : Grundlagen.Wertung.Wertung :=
  Grundlagen.Wertung.Wertung.oder
    (Grundlagen.Wertung.Wertung.oder (Grundlagen.Wertung.Wertung.ofBool f.rettungspflicht) f.schuldhaftPflichtverletzung)
    (Grundlagen.Wertung.Wertung.und
      (Grundlagen.Wertung.Wertung.ofBool (decide (f.art = .vergessen) || decide (f.art = .verborgen)))
      f.ohneGefaehrdungSonstWiedererlangt)

/-- Finderlohn des Finders (§§ 392 bis 394, 397). Kein Fund ergibt `keiner` (auch bei offenen Wertungen), sonst entscheidet
    `ausschlussW`: `ja` ergibt `keiner`, `offen` den Ausgang `ausschlussOffen`, `nein` Ermessen oder den Betrag. Ob die Sache
    dem Verlustträger ausgefolgt wird (§ 392), setzt die Funktion voraus. -/
def finderlohn (f : Fund) : Finderlohn :=
  if f.art = .keinFund then .keiner
  else match ausschlussW f with
    | .ja => .keiner
    | .offen => .ausschlussOffen
    | .nein =>
      if f.unschaetzbarOderBedeutend then .ermessen
      else .betrag (grundbetrag f.art f.wert)

/-- § 396 mit § 394 Z 1: Ausschluss des Entdeckerlohns, als `Wertung`: Kleene-„oder“ aus den Tatsachen (kein Fund, nicht
    angezeigt, nicht wiedererlangt, Rettungspflicht) und der Wertung `ohneGefaehrdungSonstWiedererlangt` (auch sonst ohne
    Gefährdung wiedererlangt, bei jeder Art). Steht eine Tatsache fest, ist das Ergebnis `ja`, auch bei offener Wertung. -/
def entdeckerAusschlussW (f : Fund) (angezeigt wiedererlangt : Bool) : Grundlagen.Wertung.Wertung :=
  Grundlagen.Wertung.Wertung.oder
    (Grundlagen.Wertung.Wertung.ofBool
      (decide (f.art = .keinFund) || !angezeigt || !wiedererlangt || f.rettungspflicht))
    f.ohneGefaehrdungSonstWiedererlangt

/-- § 396: Der Entdecker, der die Sache nicht an sich nehmen kann, erhält die Hälfte des Finderlohns,
    wenn er die Entdeckung anzeigt und der Verlustträger die Sache dadurch wiedererlangt, außer die
    Sache wäre auch sonst ohne Gefährdung wiedererlangt worden; § 394 Z 1 gilt auch hier. `entdeckerAusschlussW`: `ja` ergibt
    `keiner`, `offen` den Ausgang `ausschlussOffen`, `nein` Ermessen oder die Hälfte des Betrags. -/
def entdeckerlohn (f : Fund) (angezeigt wiedererlangt : Bool) : Finderlohn :=
  match entdeckerAusschlussW f angezeigt wiedererlangt with
  | .ja => .keiner
  | .offen => .ausschlussOffen
  | .nein =>
    if f.unschaetzbarOderBedeutend then .ermessen
    else .betrag (grundbetrag f.art f.wert / 2)

/-- Befund: Bei gleichem Wert ist der Finderlohn für eine vergessene Sache höchstens halb so hoch wie
    für eine verlorene. -/
theorem vergessen_hoechstens_halb (w : Nat) :
    2 * grundbetrag .vergessen w ≤ grundbetrag .verloren w := by
  simp only [grundbetrag, hundertersatz, zweitausendEuro]
  omega

/-- Befund: Mehr gemeiner Wert gibt nie weniger Finderlohn (nach § 393 Abs 1, für jede Art). -/
theorem finderlohn_monoton (art : Fundart) (w w' : Nat) (h : w ≤ w') :
    grundbetrag art w ≤ grundbetrag art w' := by
  cases art <;> simp only [grundbetrag, hundertersatz, zweitausendEuro] <;> omega

/-- Befund (§ 394 Z 2): Wer die Anzeigepflicht schuldhaft verletzt hat, hat keinen Anspruch auf
    Finderlohn, was immer die Sache wert ist, außer es liegt kein Fund vor (dann ebenso keiner). -/
theorem schuldhafte_verletzung_kein_lohn (f : Fund) (h : f.schuldhaftPflichtverletzung = .ja) :
    finderlohn f = .keiner := by
  have h1 : ∀ x : Grundlagen.Wertung.Wertung, Grundlagen.Wertung.Wertung.oder x .ja = .ja := by
    intro x; cases x <;> rfl
  have h2 : ausschlussW f = .ja := by
    unfold ausschlussW
    rw [h, h1]
    rfl
  unfold finderlohn
  by_cases hk : f.art = .keinFund
  · simp [hk]
  · simp [hk, h2]

/-- Befund: Ein Betrag kommt nur vor, wenn feststeht, dass kein Ausschlussgrund vorliegt (`ausschlussW = nein`), und kein Ermessen. -/
theorem betrag_nur_ohne_ausschluss (f : Fund) (c : Nat) (h : finderlohn f = .betrag c) :
    ausschlussW f = .nein ∧ f.unschaetzbarOderBedeutend = false := by
  unfold finderlohn at h
  by_cases h1 : f.art = .keinFund
  · simp [h1] at h
  · simp only [h1, ↓reduceIte] at h
    cases h2 : ausschlussW f <;> simp only [h2] at h
    · simp at h
    · by_cases h3 : f.unschaetzbarOderBedeutend = true
      · simp [h3] at h
      · simp at h3
        exact ⟨rfl, h3⟩
    · simp at h

/-- Befund (§ 396): Der Entdeckerlohn ist nie höher als der Finderlohn nach § 393 Abs 1 (die Hälfte). -/
theorem entdeckerlohn_halb (f : Fund) (a w : Bool) (c : Nat)
    (h : entdeckerlohn f a w = .betrag c) : 2 * c ≤ grundbetrag f.art f.wert := by
  unfold entdeckerlohn at h
  cases h2 : entdeckerAusschlussW f a w <;> simp only [h2] at h
  · simp at h
  · by_cases h3 : f.unschaetzbarOderBedeutend = true
    · simp [h3] at h
    · simp only [h3, Bool.false_eq_true, ↓reduceIte, Finderlohn.betrag.injEq] at h
      omega
  · simp at h

/-- Beispiele (Fall 4.13): Geldbörse mit 300 Euro. Vergessen 15 Euro, verloren 30 Euro. Bei 3 000 Euro
    (Übermaß 1 000 Euro zur Hälfte): verloren 200 + 50 = 250 Euro, vergessen 100 + 25 = 125 Euro.
    Ausschluss: Rettungspflicht, schuldhafte Verletzung, vergessene Sache ohne Gefährdung ohnehin
    wiedererlangt; bei verlorener Sache schadet Letzteres nicht. Ermessen bei erheblicher Bedeutung. -/
theorem finderlohn_beispiele :
    finderlohn (Fund.ohneAusschluss .vergessen 30000) = .betrag 1500 ∧
    finderlohn (Fund.ohneAusschluss .verloren 30000) = .betrag 3000 ∧
    finderlohn (Fund.ohneAusschluss .verloren 300000) = .betrag 25000 ∧
    finderlohn (Fund.ohneAusschluss .vergessen 300000) = .betrag 12500 ∧
    finderlohn { Fund.ohneAusschluss .verloren 30000 with rettungspflicht := true } = .keiner ∧
    finderlohn { Fund.ohneAusschluss .verloren 30000 with schuldhaftPflichtverletzung := .ja } = .keiner ∧
    finderlohn { Fund.ohneAusschluss .vergessen 30000 with ohneGefaehrdungSonstWiedererlangt := .ja } = .keiner ∧
    finderlohn { Fund.ohneAusschluss .verloren 30000 with ohneGefaehrdungSonstWiedererlangt := .ja }
      = .betrag 3000 ∧
    finderlohn { Fund.ohneAusschluss .verloren 30000 with unschaetzbarOderBedeutend := true } = .ermessen ∧
    finderlohn (Fund.ohneAusschluss .keinFund 30000) = .keiner ∧
    entdeckerlohn (Fund.ohneAusschluss .verloren 30000) true true = .betrag 1500 ∧
    entdeckerlohn (Fund.ohneAusschluss .verloren 30000) true false = .keiner := by
  decide

/-- Beispiele zu § 388: Eine in der Straßenbahn liegen gelassene Börse ist vergessen, auf der Straße
    verloren, ein absichtlich weggelegter Gegenstand kein Fund, ein Grundstück keine bewegliche Sache. -/
example :
    einordnung ⟨true, true, true⟩ = .vergessen ∧ einordnung ⟨true, true, false⟩ = .verloren ∧
    einordnung ⟨true, false, false⟩ = .keinFund ∧ einordnung ⟨false, true, false⟩ = .keinFund := by
  decide

/-- Beispiele zu §§ 390, 391: Bis 10 Euro keine Pflicht, außer erhebliche Bedeutung; über 10 Euro Pflicht,
    außer die Sache wurde einem Verlustträger vor der Anzeige ausgefolgt. -/
theorem anzeigepflicht_beispiele :
    anzeigepflicht 1000 false false = false ∧ anzeigepflicht 1000 false true = true ∧
    anzeigepflicht 1001 false false = true ∧ anzeigepflicht 1001 true false = false ∧
    anzeigepflicht 1001 true true = false := by
  decide

/-! ## Eigentumserwerb des Finders (§ 395) -/

/-- Hundert Euro in Cent (§ 395). -/
def hundertEuro : Nat := 10000

/-- § 395 Satz 1: Frist in Monaten: ein Jahr, bei einem gemeinen Wert bis 100 Euro ein halbes Jahr. -/
def fristMonate (wert : Nat) : Nat := if wert ≤ hundertEuro then 6 else 12

/-- § 395 Satz 2: Beginn der Frist: im Fall des § 391 Z 2 (Wert höchstens 10 Euro, keine erhebliche
    Bedeutung) der Zeitpunkt des Findens, sonst die Erstattung der Anzeige. `none`, solange keine Anzeige
    erstattet wurde. -/
def fristBeginn (fund : Datum) (anzeige : Option Datum) (wert : Nat) (erheblicheBedeutung : Bool) :
    Option Datum :=
  if decide (wert ≤ zehnEuro) && !erheblicheBedeutung then some fund else anzeige

/-- Letzter Tag der Frist des § 395 (rechnet wie § 902 Abs 2 ABGB: derselbe Tag des Monats). Die
    Rechtsfolgen treten mit Ablauf dieses Tages ein (§ 903 Satz 2). -/
def fristEnde (beginn : Datum) (wert : Nat) : Tag := (plusMonate beginn (fristMonate wert)).toTag

/-- Ausgang des Eigentumserwerbs. -/
inductive Erwerb where
  /-- Ein Verlustträger hat die Sache innerhalb der Frist angesprochen: kein Erwerb nach § 395. -/
  | angesprochen
  /-- Die Frist läuft noch (oder hat mangels Anzeige nicht begonnen). -/
  | fristLaeuft
  /-- Der Finder erwirbt das Eigentum an der in seiner Gewahrsame befindlichen Sache mit Ablauf der
      Frist (§ 395 Satz 1). -/
  | eigentumMitAblauf
  /-- Frist abgelaufen, die Sache liegt bei der Behörde: Eigentum erst mit der Ausfolgung an den Finder
      (§ 395 Satz 1 letzter Teil). -/
  | eigentumErstMitAusfolgung
  /-- Abgegebene Sache und Ausfolgung an den Finder: Eigentum erworben. -/
  | eigentumMitAusfolgung
  deriving DecidableEq, Repr

/-- § 395: Eigentumserwerb am Tag `heute`. `angesprochen` ist der Tag, an dem sich ein Verlustträger
    meldete, `abgegeben` ob die Sache bei der Fundbehörde liegt, `ausgefolgt` ob sie dem Finder
    ausgefolgt wurde. Eine verspätete Anzeige nach §§ 390, 391 schadet dem Eigentumserwerb nach dem
    Wortlaut nicht (die Frist beginnt dann mit der Anzeige); die Funktion kennt die Pflichtverletzung
    daher nicht. `beginn = none` (keine Anzeige, Frist nie begonnen): kein Erwerb. -/
def eigentum (beginn : Option Datum) (wert : Nat) (angesprochen : Option Tag) (heute : Tag)
    (abgegeben ausgefolgt : Bool) : Erwerb :=
  match beginn with
  | none => .fristLaeuft
  | some b =>
    let ende := fristEnde b wert
    if (match angesprochen with | some a => decide (a ≤ ende) | none => false) then .angesprochen
    else if heute ≤ ende then .fristLaeuft
    else if abgegeben then (if ausgefolgt then .eigentumMitAusfolgung else .eigentumErstMitAusfolgung)
    else .eigentumMitAblauf

/-- Befund (§ 395): Frist 6 Monate bis einschließlich 100 Euro, sonst 12 Monate. -/
theorem kurze_frist_nur_bis_100_euro (w : Nat) :
    (fristMonate w = 6 ↔ w ≤ 10000) ∧ (fristMonate w = 12 ↔ 10000 < w) := by
  by_cases h : w ≤ 10000 <;> simp [fristMonate, hundertEuro, h] <;> omega

/-- Befund (§ 395): Wer sich innerhalb der Frist (bis zum Endtag) meldet, verhindert den Eigentumserwerb,
    zu welchem Zeitpunkt auch immer der Finder nachfragt. -/
theorem anspruch_haelt_eigentum_ab (b : Datum) (w : Nat) (a heute : Tag) (ab au : Bool)
    (h : a ≤ fristEnde b w) : eigentum (some b) w (some a) heute ab au = .angesprochen := by
  simp [eigentum, h]

/-- Befund: Bevor die Frist abgelaufen ist, erwirbt der Finder nie das Eigentum (weder mit Ablauf noch
    mit Ausfolgung), ohne dass jemand sich melden müsste. -/
theorem kein_erwerb_vor_ablauf (b : Datum) (w : Nat) (angespr : Option Tag) (heute : Tag) (ab au : Bool)
    (h : heute ≤ fristEnde b w) :
    eigentum (some b) w angespr heute ab au = .angesprochen ∨
    eigentum (some b) w angespr heute ab au = .fristLaeuft := by
  unfold eigentum
  simp only
  split <;> simp [h] <;> omega

/-- Befund: Die Funktion `eigentum` hängt nicht von der Erfüllung der Pflichten aus §§ 390 und 391 ab
    (sie hat keinen solchen Parameter): Eine Pflichtverletzung nimmt nur den Finderlohn (§ 394 Z 2),
    nicht den Eigentumserwerb. Formal: gleiche Eingaben, gleiches Ergebnis, auch wenn der Finderlohn
    ausgeschlossen ist. Beispiel: Anzeige erst am 1. März 2026 (verspätet, schuldhafte Verletzung), der
    Finderlohn entfällt, das Eigentum fällt mit Ablauf der Jahresfrist (1. März 2027) trotzdem zu. -/
theorem erwerb_ohne_pflichtbezug :
    finderlohn { Fund.ohneAusschluss .verloren 30000 with schuldhaftPflichtverletzung := .ja } = .keiner ∧
    eigentum (some ⟨2026, 3, 1⟩) 30000 none (tagNr 2027 3 2) false false = .eigentumMitAblauf := by
  decide

/-- Befund (§ 395 Satz 2): Wer eine Sache über 10 Euro (oder von erheblicher Bedeutung) nie anzeigt, bei dem
    beginnt die Frist nie (`fristBeginn = none`), und es gibt keinen Eigentumserwerb nach § 395, wann
    immer man fragt. -/
theorem ohne_anzeige_kein_eigentum (fund : Datum) (wert : Nat) (h : zehnEuro < wert) (a heute : Tag)
    (ab au : Bool) :
    fristBeginn fund none wert false = none ∧ eigentum none wert a heute ab au = .fristLaeuft := by
  refine ⟨?_, rfl⟩
  simp [fristBeginn, Nat.not_le.mpr h]

/-- Beispiele (Wert 80 Euro, Anzeige am 1. März 2026): Halbjahresfrist bis 1. September 2026; ab dem
    2. September gehört die Sache dem Finder (in seiner Gewahrsame mit Ablauf, bei der Behörde erst mit
    Ausfolgung); meldet sich ein Verlustträger am 1. September, kein Erwerb. Bei einem Wert von
    5 Euro beginnt die Frist mit dem Fund. -/
theorem eigentum_beispiele :
    eigentum (some ⟨2026, 3, 1⟩) 8000 none (tagNr 2026 9 1) false false = .fristLaeuft ∧
    eigentum (some ⟨2026, 3, 1⟩) 8000 none (tagNr 2026 9 2) false false = .eigentumMitAblauf ∧
    eigentum (some ⟨2026, 3, 1⟩) 8000 none (tagNr 2026 9 2) true false = .eigentumErstMitAusfolgung ∧
    eigentum (some ⟨2026, 3, 1⟩) 8000 none (tagNr 2026 9 2) true true = .eigentumMitAusfolgung ∧
    eigentum (some ⟨2026, 3, 1⟩) 8000 (some (tagNr 2026 9 1)) (tagNr 2026 9 2) false false
      = .angesprochen ∧
    eigentum (some ⟨2026, 3, 1⟩) 8000 (some (tagNr 2026 9 2)) (tagNr 2026 9 3) false false
      = .eigentumMitAblauf ∧
    eigentum (some ⟨2026, 3, 1⟩) 30000 none (tagNr 2026 9 2) false false = .fristLaeuft ∧
    eigentum none 30000 none (tagNr 2027 9 2) false false = .fristLaeuft ∧
    fristBeginn ⟨2026, 1, 5⟩ none 500 false = some ⟨2026, 1, 5⟩ ∧
    fristBeginn ⟨2026, 1, 5⟩ none 500 true = none ∧
    fristBeginn ⟨2026, 1, 5⟩ (some ⟨2026, 1, 6⟩) 30000 false = some ⟨2026, 1, 6⟩ := by
  decide

/-! ## Offene Ausschlussgründe: Verhaltenserhalt, Monotonie, Exaktheit (AP 209c) -/

/-- **Satz (Verhalten wie bisher):** Sind die beiden Wertungen der Ausschlussgründe entschieden (`ja` oder `nein`), rechnet
    `finderlohn` wie die frühere Bool-Fassung (`schuldhaftPflichtverletzung`, `ohneGefaehrdungSonstWiedererlangt` als `Bool`,
    `ja` als `true`): kein Fund ergibt `keiner`, ein Ausschlussgrund (Z 1, Z 2, bei vergessenen oder verborgenen Sachen Z 3)
    ergibt `keiner`, sonst Ermessen oder der Betrag. -/
theorem finderlohn_wie_bisher (f : Fund) (h1 : f.schuldhaftPflichtverletzung ≠ .offen)
    (h2 : f.ohneGefaehrdungSonstWiedererlangt ≠ .offen) :
    finderlohn f =
      if f.art = .keinFund then .keiner
      else if (f.rettungspflicht || decide (f.schuldhaftPflichtverletzung = .ja) ||
        ((decide (f.art = .vergessen) || decide (f.art = .verborgen)) &&
          decide (f.ohneGefaehrdungSonstWiedererlangt = .ja))) = true then .keiner
      else if f.unschaetzbarOderBedeutend then .ermessen
      else .betrag (grundbetrag f.art f.wert) := by
  unfold finderlohn ausschlussW
  by_cases hk : f.art = .keinFund
  · simp [hk]
  · simp only [hk, ↓reduceIte]
    cases f.art <;> cases f.rettungspflicht <;> cases hs : f.schuldhaftPflichtverletzung <;>
      cases hw : f.ohneGefaehrdungSonstWiedererlangt <;>
      simp_all [Grundlagen.Wertung.Wertung.oder, Grundlagen.Wertung.Wertung.und, Grundlagen.Wertung.Wertung.ofBool]

/-- **Satz (Verhalten wie bisher, Entdeckerlohn):** Ist `ohneGefaehrdungSonstWiedererlangt` entschieden, rechnet
    `entdeckerlohn` wie die frühere Bool-Fassung: kein Fund, nicht angezeigt, nicht wiedererlangt, Rettungspflicht oder sonst
    ohne Gefährdung wiedererlangt ergibt `keiner`, sonst Ermessen oder die Hälfte des Betrags. -/
theorem entdeckerlohn_wie_bisher (f : Fund) (a w : Bool) (h : f.ohneGefaehrdungSonstWiedererlangt ≠ .offen) :
    entdeckerlohn f a w =
      if (decide (f.art = .keinFund) || !a || !w || f.rettungspflicht ||
        decide (f.ohneGefaehrdungSonstWiedererlangt = .ja)) = true then .keiner
      else if f.unschaetzbarOderBedeutend then .ermessen
      else .betrag (grundbetrag f.art f.wert / 2) := by
  unfold entdeckerlohn entdeckerAusschlussW
  cases hb : (decide (f.art = .keinFund) || !a || !w || f.rettungspflicht) <;>
    cases hx : f.ohneGefaehrdungSonstWiedererlangt <;>
    simp_all [Grundlagen.Wertung.Wertung.oder, Grundlagen.Wertung.Wertung.ofBool]

/-- Der Fund als Eingabe: `f'` verfeinert `f`, wenn es sich nur in den beiden Wertungen unterscheidet und diese verfeinert;
    entschieden heißt: keine der beiden ist `offen`. -/
instance : Grundlagen.WertungSchnittstelle.Verfeinerbar Fund :=
  ⟨fun f f' => ∃ s w, f' = { f with schuldhaftPflichtverletzung := s, ohneGefaehrdungSonstWiedererlangt := w } ∧
      Grundlagen.Wertung.Wertung.Verfeinert f.schuldhaftPflichtverletzung s ∧
      Grundlagen.Wertung.Wertung.Verfeinert f.ohneGefaehrdungSonstWiedererlangt w,
   fun f => f.schuldhaftPflichtverletzung ≠ .offen ∧ f.ohneGefaehrdungSonstWiedererlangt ≠ .offen⟩

/-- Der Finderlohn als flacher Ergebnistyp mit dem Offen-Ausgang `Finderlohn.ausschlussOffen`. -/
instance : Grundlagen.WertungSchnittstelle.Verfeinerbar Finderlohn :=
  Grundlagen.WertungSchnittstelle.Verfeinerbar.flach Finderlohn.ausschlussOffen

/-- **Satz (Monotonie, `ausschlussW`):** Entscheidet man die beiden Wertungen, verfeinert sich die Wertung des Ausschlusses. -/
theorem ausschlussW_mono (f : Fund) (s w : Grundlagen.Wertung.Wertung)
    (hs : Grundlagen.Wertung.Wertung.Verfeinert f.schuldhaftPflichtverletzung s)
    (hw : Grundlagen.Wertung.Wertung.Verfeinert f.ohneGefaehrdungSonstWiedererlangt w) :
    Grundlagen.Wertung.Wertung.Verfeinert (ausschlussW f)
      (ausschlussW { f with schuldhaftPflichtverletzung := s, ohneGefaehrdungSonstWiedererlangt := w }) :=
  Grundlagen.Wertung.Wertung.oder_mono
    (Grundlagen.Wertung.Wertung.oder_mono (Grundlagen.Wertung.Wertung.verfeinert_refl _) hs)
    (Grundlagen.Wertung.Wertung.und_mono (Grundlagen.Wertung.Wertung.verfeinert_refl _) hw)

/-- **Satz (Monotonie, `entdeckerAusschlussW`):** Entscheidet man `ohneGefaehrdungSonstWiedererlangt`, verfeinert sich die
    Wertung des Ausschlusses. -/
theorem entdeckerAusschlussW_mono (f : Fund) (a w : Bool) (s v : Grundlagen.Wertung.Wertung)
    (hv : Grundlagen.Wertung.Wertung.Verfeinert f.ohneGefaehrdungSonstWiedererlangt v) :
    Grundlagen.Wertung.Wertung.Verfeinert (entdeckerAusschlussW f a w)
      (entdeckerAusschlussW { f with schuldhaftPflichtverletzung := s, ohneGefaehrdungSonstWiedererlangt := v } a w) :=
  Grundlagen.Wertung.Wertung.oder_mono (Grundlagen.Wertung.Wertung.verfeinert_refl _) hv

/-- **Satz (Monotonie, `finderlohn`, Schnittstelle):** Entscheidet man die Wertungen der Ausschlussgründe, verfeinert sich der
    Finderlohn: Ein offener Ausgang darf sich entscheiden, ein entschiedener bleibt gleich (`Monoton.bestimmt_bleibt`). -/
theorem finderlohn_wertung_monoton : Grundlagen.WertungSchnittstelle.Monoton finderlohn := by
  rintro f _ ⟨s, w, rfl, hs, hw⟩
  show finderlohn f = .ausschlussOffen ∨
    finderlohn f = finderlohn { f with schuldhaftPflichtverletzung := s, ohneGefaehrdungSonstWiedererlangt := w }
  have hm := ausschlussW_mono f s w hs hw
  unfold finderlohn
  by_cases hk : f.art = .keinFund
  · right; simp [hk]
  · simp only [hk, ↓reduceIte]
    cases hu : ausschlussW f with
    | offen => left; simp
    | ja =>
      have hu' : ausschlussW { f with schuldhaftPflichtverletzung := s, ohneGefaehrdungSonstWiedererlangt := w } = .ja :=
        (Grundlagen.Wertung.Wertung.gleich_wenn_bestimmt (by simpa [hu] using hm) (by decide)).symm
      right; simp [hu']
    | nein =>
      have hu' : ausschlussW { f with schuldhaftPflichtverletzung := s, ohneGefaehrdungSonstWiedererlangt := w } = .nein :=
        (Grundlagen.Wertung.Wertung.gleich_wenn_bestimmt (by simpa [hu] using hm) (by decide)).symm
      right; simp [hu']

/-- **Satz (Monotonie, `entdeckerlohn`, Schnittstelle):** Wie `finderlohn_wertung_monoton` für den Entdeckerlohn (§ 396). -/
theorem entdeckerlohn_wertung_monoton (a w : Bool) :
    Grundlagen.WertungSchnittstelle.Monoton (fun f => entdeckerlohn f a w) := by
  rintro f _ ⟨s, v, rfl, hs, hv⟩
  show entdeckerlohn f a w = .ausschlussOffen ∨
    entdeckerlohn f a w = entdeckerlohn { f with schuldhaftPflichtverletzung := s, ohneGefaehrdungSonstWiedererlangt := v } a w
  have hm := entdeckerAusschlussW_mono f a w s v hv
  unfold entdeckerlohn
  cases hu : entdeckerAusschlussW f a w with
  | offen => left; simp
  | ja =>
    have hu' : entdeckerAusschlussW { f with schuldhaftPflichtverletzung := s, ohneGefaehrdungSonstWiedererlangt := v } a w
        = .ja :=
      (Grundlagen.Wertung.Wertung.gleich_wenn_bestimmt (by simpa [hu] using hm) (by decide)).symm
    right; simp [hu']
  | nein =>
    have hu' : entdeckerAusschlussW { f with schuldhaftPflichtverletzung := s, ohneGefaehrdungSonstWiedererlangt := v } a w
        = .nein :=
      (Grundlagen.Wertung.Wertung.gleich_wenn_bestimmt (by simpa [hu] using hm) (by decide)).symm
    right; simp [hu']

/-- **Satz (Exaktheit, `finderlohn`, Schnittstelle):** Ist der Finderlohn `ausschlussOffen`, gibt es zwei Verfeinerungen der
    Wertungen mit entschiedenen, verschiedenen Ergebnissen: Das Entscheiden der offenen Wertungen auf `ja` ergibt `keiner`, auf
    `nein` Ermessen oder einen Betrag. Jede Wertung kommt im Ausdruck genau einmal vor (read-once). -/
theorem finderlohn_wertung_exakt : Grundlagen.WertungSchnittstelle.Exakt finderlohn := by
  intro f ho
  have ho' : finderlohn f = .ausschlussOffen := Decidable.of_not_not ho
  have hk : f.art ≠ .keinFund := by
    intro h; simp [finderlohn, h] at ho'
  have hx : ausschlussW f = .offen := by
    unfold finderlohn at ho'
    simp only [hk, ↓reduceIte] at ho'
    cases h : ausschlussW f with
    | offen => rfl
    | ja => simp [h] at ho'
    | nein =>
      simp only [h] at ho'
      split at ho' <;> simp at ho'
  let f1 : Fund := { f with
    schuldhaftPflichtverletzung := Grundlagen.WertungSchnittstelle.entscheideWertung f.schuldhaftPflichtverletzung .ja,
    ohneGefaehrdungSonstWiedererlangt := Grundlagen.WertungSchnittstelle.entscheideWertung f.ohneGefaehrdungSonstWiedererlangt .ja }
  let f2 : Fund := { f with
    schuldhaftPflichtverletzung := Grundlagen.WertungSchnittstelle.entscheideWertung f.schuldhaftPflichtverletzung .nein,
    ohneGefaehrdungSonstWiedererlangt := Grundlagen.WertungSchnittstelle.entscheideWertung f.ohneGefaehrdungSonstWiedererlangt .nein }
  have e1 : ausschlussW f1 = .ja := by
    unfold ausschlussW at hx ⊢
    cases hr : f.rettungspflicht <;> cases hs : f.schuldhaftPflichtverletzung <;>
      cases hw : f.ohneGefaehrdungSonstWiedererlangt <;> cases ha : decide (f.art = .vergessen) <;>
      cases hv : decide (f.art = .verborgen) <;>
      simp_all [f1, Grundlagen.WertungSchnittstelle.entscheideWertung, Grundlagen.Wertung.Wertung.oder,
        Grundlagen.Wertung.Wertung.und, Grundlagen.Wertung.Wertung.ofBool]
  have e2 : ausschlussW f2 = .nein := by
    unfold ausschlussW at hx ⊢
    cases hr : f.rettungspflicht <;> cases hs : f.schuldhaftPflichtverletzung <;>
      cases hw : f.ohneGefaehrdungSonstWiedererlangt <;> cases ha : decide (f.art = .vergessen) <;>
      cases hv : decide (f.art = .verborgen) <;>
      simp_all [f2, Grundlagen.WertungSchnittstelle.entscheideWertung, Grundlagen.Wertung.Wertung.oder,
        Grundlagen.Wertung.Wertung.und, Grundlagen.Wertung.Wertung.ofBool]
  have p1 : finderlohn f1 = .keiner := by
    have hk1 : f1.art ≠ .keinFund := hk
    simp [finderlohn, hk1, e1]
  have p2 : finderlohn f2 = .ermessen ∨ ∃ c, finderlohn f2 = .betrag c := by
    have hk2 : f2.art ≠ .keinFund := hk
    unfold finderlohn
    simp only [hk2, ↓reduceIte, e2]
    by_cases hu : f2.unschaetzbarOderBedeutend = true
    · left; simp [hu]
    · right; exact ⟨grundbetrag f2.art f2.wert, by simp [hu]⟩
  refine ⟨f1, f2,
    ⟨_, _, rfl, Grundlagen.WertungSchnittstelle.entscheideWertung_verfeinert _ _,
      Grundlagen.WertungSchnittstelle.entscheideWertung_verfeinert _ _⟩,
    ⟨_, _, rfl, Grundlagen.WertungSchnittstelle.entscheideWertung_verfeinert _ _,
      Grundlagen.WertungSchnittstelle.entscheideWertung_verfeinert _ _⟩, ?_, ?_, ?_⟩
  · show finderlohn f1 ≠ .ausschlussOffen
    rw [p1]; simp
  · show finderlohn f2 ≠ .ausschlussOffen
    rcases p2 with h | ⟨c, h⟩ <;> rw [h] <;> simp
  · show ¬ (finderlohn f1 = .ausschlussOffen ∨ finderlohn f1 = finderlohn f2)
    rw [p1]
    rcases p2 with h | ⟨c, h⟩ <;> rw [h] <;> simp

/-- **Satz (Monotonie und Exaktheit, `finderlohn`, Schnittstelle):** `finderlohn_wertung_monoton` und
    `finderlohn_wertung_exakt`; damit ist der Finderlohn offen genau dann, wenn zwei Verfeinerungen der Wertungen verschieden
    ausgehen (`Grundlagen.WertungSchnittstelle.offen_gdw`). -/
theorem finderlohn_wertung_monoton_exakt :
    Grundlagen.WertungSchnittstelle.Monoton finderlohn ∧ Grundlagen.WertungSchnittstelle.Exakt finderlohn :=
  ⟨finderlohn_wertung_monoton, finderlohn_wertung_exakt⟩

/-- **Satz (Exaktheit, `entdeckerlohn`, Schnittstelle):** Ist der Entdeckerlohn (§ 396) `ausschlussOffen`, gibt es zwei
    Verfeinerungen der Wertungen mit entschiedenen, verschiedenen Ergebnissen: `ohneGefaehrdungSonstWiedererlangt` auf `ja`
    ergibt `keiner`, auf `nein` Ermessen oder die Hälfte des Betrags. Die Wertung kommt in `entdeckerAusschlussW` genau
    einmal vor (read-once); bewiesen über `Grundlagen.WertungSchnittstelle.flach_monoton_exakt` und
    `Grundlagen.WertungSchnittstelle.Exakt.entscheide`. -/
theorem entdeckerlohn_wertung_exakt (a w : Bool) :
    Grundlagen.WertungSchnittstelle.Exakt (fun f => entdeckerlohn f a w) := by
  have hWe : Grundlagen.WertungSchnittstelle.Exakt (fun f => entdeckerAusschlussW f a w) :=
    Grundlagen.WertungSchnittstelle.Exakt.entscheide
      (fun pos f => { f with
        ohneGefaehrdungSonstWiedererlangt :=
          Grundlagen.WertungSchnittstelle.entscheideWertung f.ohneGefaehrdungSonstWiedererlangt
            (Grundlagen.Wertung.Wertung.ofBool pos) })
      (fun pos f => ⟨f.schuldhaftPflichtverletzung, _, rfl,
        Grundlagen.Wertung.Wertung.verfeinert_refl _,
        Grundlagen.WertungSchnittstelle.entscheideWertung_verfeinert _ _⟩)
      (fun pos f => by
        unfold entdeckerAusschlussW
        simp only
        cases (decide (f.art = .keinFund) || !a || !w || f.rettungspflicht) <;>
          cases f.ohneGefaehrdungSonstWiedererlangt <;> cases pos <;>
          rfl)
  exact (Grundlagen.WertungSchnittstelle.flach_monoton_exakt
    (F := fun f => entdeckerlohn f a w) Finderlohn.ausschlussOffen
    (fun f => entdeckerAusschlussW f a w)
    (fun _ => .keiner)
    (fun f => if f.unschaetzbarOderBedeutend then .ermessen else .betrag (grundbetrag f.art f.wert / 2))
    (fun f => by unfold entdeckerlohn; cases entdeckerAusschlussW f a w <;> rfl)
    (by rintro f _ ⟨s, v, rfl, _, hv⟩; exact entdeckerAusschlussW_mono f a w s v hv)
    hWe
    (fun _ _ _ => rfl)
    (by rintro f _ ⟨_, _, rfl, _, _⟩; rfl)
    (fun _ => by decide)
    (fun f => by by_cases h : f.unschaetzbarOderBedeutend <;> simp [h])
    (fun f _ => by by_cases h : f.unschaetzbarOderBedeutend <;> simp [h])).2

/-- **Satz (Monotonie und Exaktheit, `entdeckerlohn`, Schnittstelle):** `entdeckerlohn_wertung_monoton` und
    `entdeckerlohn_wertung_exakt`; damit ist der Entdeckerlohn (§ 396) offen genau dann, wenn zwei Verfeinerungen der
    Wertungen verschieden ausgehen (`Grundlagen.WertungSchnittstelle.offen_gdw`). -/
theorem entdeckerlohn_wertung_monoton_exakt (a w : Bool) :
    Grundlagen.WertungSchnittstelle.Monoton (fun f => entdeckerlohn f a w) ∧
    Grundlagen.WertungSchnittstelle.Exakt (fun f => entdeckerlohn f a w) :=
  ⟨entdeckerlohn_wertung_monoton a w, entdeckerlohn_wertung_exakt a w⟩

/-- Hilfssatz: Ein entschiedener `Fund` wird von keiner Verfeinerung geändert. -/
theorem Fund.verfeinert_gleich (f f' : Fund)
    (he : Grundlagen.WertungSchnittstelle.Verfeinerbar.Entschieden f)
    (hv : Grundlagen.WertungSchnittstelle.Verfeinerbar.Verfeinert f f') : f' = f := by
  rcases hv with ⟨s, w, rfl, hs, hw⟩
  have e1 := Grundlagen.Wertung.Wertung.gleich_wenn_bestimmt hs he.1
  have e2 := Grundlagen.Wertung.Wertung.gleich_wenn_bestimmt hw he.2
  rw [← e1, ← e2]

/-- **Satz (Vollständigkeit, `finderlohn`, Schnittstelle):** Sind beide Ausschluss-Wertungen entschieden, ist der
    Finderlohn nicht `ausschlussOffen` (`Grundlagen.WertungSchnittstelle.Exakt.vollstaendig`); das bindet zugleich
    `Entschieden` der Instanz für `Fund`. -/
theorem finderlohn_vollstaendig : Grundlagen.WertungSchnittstelle.Vollstaendig finderlohn :=
  Grundlagen.WertungSchnittstelle.Exakt.vollstaendig Fund.verfeinert_gleich finderlohn_wertung_exakt

/-- **Satz (Vollständigkeit, `entdeckerlohn`, Schnittstelle):** Wie `finderlohn_vollstaendig` für den Entdeckerlohn
    (§ 396 ABGB). -/
theorem entdeckerlohn_vollstaendig (a w : Bool) :
    Grundlagen.WertungSchnittstelle.Vollstaendig (fun f => entdeckerlohn f a w) :=
  Grundlagen.WertungSchnittstelle.Exakt.vollstaendig Fund.verfeinert_gleich (entdeckerlohn_wertung_exakt a w)

/-- Nicht-Leerheit von `Verfeinerbar.Entschieden` für `Fund` (`finderlohn_vollstaendig`, `entdeckerlohn_vollstaendig`). -/
example :
    let f : Fund := { art := .verloren, wert := 30000, schuldhaftPflichtverletzung := .nein,
                      ohneGefaehrdungSonstWiedererlangt := .nein }
    Grundlagen.WertungSchnittstelle.Verfeinerbar.Entschieden f ∧
    Grundlagen.WertungSchnittstelle.Verfeinerbar.Entschieden (finderlohn f) ∧
    Grundlagen.WertungSchnittstelle.Verfeinerbar.Entschieden (entdeckerlohn f false false) := by
  have h : Grundlagen.WertungSchnittstelle.Verfeinerbar.Entschieden
      ({ art := .verloren, wert := 30000, schuldhaftPflichtverletzung := .nein,
         ohneGefaehrdungSonstWiedererlangt := .nein } : Fund) := ⟨by decide, by decide⟩
  exact ⟨h, finderlohn_vollstaendig _ h, entdeckerlohn_vollstaendig false false _ h⟩

/-- **Beispiel (offene Ausschlussgründe, AP 209c):** Bei einem Fund mit offener schuldhafter Verletzung (die Voreinstellung)
    ist der Finderlohn `ausschlussOffen`, solange kein anderer Ausschluss feststeht; mit `ja` ist er `keiner`, mit `nein` bei
    einer verlorenen Sache ein Betrag (Z 3 gilt dort nicht, die offene Gefährdungsfrage ist ohne Belang). Bei einer
    vergessenen Sache bleibt er auch mit `nein` offen, solange die Gefährdungsfrage (Z 3) offen ist. Was feststeht, schlägt die offene Wertung: kein Fund und Rettungspflicht ergeben `keiner`. Der
    Entdeckerlohn (§ 396) kennt nur die Frage des Wiedererlangens ohne Gefährdung. -/
theorem finderlohn_offen_beispiele :
    let verloren : Fund := { art := .verloren, wert := 30000 }
    let vergessen : Fund := { art := .vergessen, wert := 30000 }
    verloren.schuldhaftPflichtverletzung = .offen ∧
    finderlohn verloren = .ausschlussOffen ∧
    finderlohn { verloren with schuldhaftPflichtverletzung := .ja } = .keiner ∧
    finderlohn { verloren with schuldhaftPflichtverletzung := .nein } = .betrag 3000 ∧
    finderlohn { verloren with schuldhaftPflichtverletzung := .nein, ohneGefaehrdungSonstWiedererlangt := .nein } = .betrag 3000 ∧
    finderlohn { verloren with schuldhaftPflichtverletzung := .nein, ohneGefaehrdungSonstWiedererlangt := .ja } = .betrag 3000 ∧
    finderlohn { vergessen with schuldhaftPflichtverletzung := .nein } = .ausschlussOffen ∧
    finderlohn { vergessen with schuldhaftPflichtverletzung := .nein, ohneGefaehrdungSonstWiedererlangt := .ja } = .keiner ∧
    finderlohn { vergessen with schuldhaftPflichtverletzung := .nein, ohneGefaehrdungSonstWiedererlangt := .nein } = .betrag 1500 ∧
    finderlohn { vergessen with schuldhaftPflichtverletzung := .ja } = .keiner ∧
    finderlohn { verloren with schuldhaftPflichtverletzung := .nein, ohneGefaehrdungSonstWiedererlangt := .nein,
                               unschaetzbarOderBedeutend := true } = .ermessen ∧
    finderlohn { verloren with unschaetzbarOderBedeutend := true } = .ausschlussOffen ∧
    finderlohn { verloren with art := .keinFund } = .keiner ∧
    finderlohn { verloren with rettungspflicht := true } = .keiner ∧
    entdeckerlohn verloren true true = .ausschlussOffen ∧
    entdeckerlohn { verloren with ohneGefaehrdungSonstWiedererlangt := .nein } true true = .betrag 1500 ∧
    entdeckerlohn { verloren with ohneGefaehrdungSonstWiedererlangt := .nein, unschaetzbarOderBedeutend := true } true true
      = .ermessen ∧
    entdeckerlohn { verloren with ohneGefaehrdungSonstWiedererlangt := .ja } true true = .keiner ∧
    entdeckerlohn verloren false true = .keiner ∧
    entdeckerlohn verloren true false = .keiner ∧
    entdeckerlohn { verloren with rettungspflicht := true } true true = .keiner ∧
    entdeckerlohn { verloren with art := .keinFund } true true = .keiner := by
  decide

/-! ## Schatz (§§ 398 bis 400) -/

/-- § 398: Ein Schatz besteht aus Geld, Schmuck oder anderen Kostbarkeiten, die so lange verborgen
    lagen, dass man den früheren Eigentümer nicht mehr erfahren kann. -/
def istSchatz (kostbar eigentuemerNichtMehrErfahrbar : Bool) : Bool :=
  kostbar && eigentuemerNichtMehrErfahrbar

/-- Sachverhalt der Schatzteilung. -/
structure Schatzfund where
  /-- Wert des Schatzes in Cent. -/
  wert : Nat
  /-- § 400: Der Finder hat sich dabei einer unerlaubten Handlung schuldig gemacht, den Schatz ohne
      Wissen und Willen des Nutzungseigentümers aufgesucht oder den Fund verheimlicht. -/
  finderVerwirkt : Bool := false
  /-- § 400: Dasselbe für den Grundeigentümer (Verheimlichen). -/
  grundeigentuemerVerwirkt : Bool := false
  /-- § 400: Es gibt einen Angeber. -/
  angeberVorhanden : Bool := false
  deriving DecidableEq, Repr

/-- Aufteilung des Schatzes in Cent. -/
structure Teilung where
  finder : Nat
  grundeigentuemer : Nat
  angeber : Nat
  staat : Nat
  deriving DecidableEq, Repr

/-- § 399 mit § 400: Finder und Grundeigentümer je die Hälfte (der Cent-Rest an den Grundeigentümer);
    der Anteil dessen, der sich nach § 400 vergangen hat, fällt dem Angeber, sonst dem Staat. -/
def schatzteilung (s : Schatzfund) : Teilung :=
  let halbF := s.wert / 2
  let halbG := s.wert - halbF
  let verfall := (if s.finderVerwirkt then halbF else 0) + (if s.grundeigentuemerVerwirkt then halbG else 0)
  { finder := if s.finderVerwirkt then 0 else halbF
    grundeigentuemer := if s.grundeigentuemerVerwirkt then 0 else halbG
    angeber := if s.angeberVorhanden then verfall else 0
    staat := if s.angeberVorhanden then 0 else verfall }

/-- Befund: Die Teile ergeben immer den ganzen Schatz, nichts geht verloren und nichts kommt hinzu. -/
theorem schatz_summe (s : Schatzfund) :
    let t := schatzteilung s
    t.finder + t.grundeigentuemer + t.angeber + t.staat = s.wert := by
  unfold schatzteilung
  cases s.finderVerwirkt <;> cases s.grundeigentuemerVerwirkt <;> cases s.angeberVorhanden <;>
    simp <;> omega

/-- Befund (§ 399): Ohne Verwirkung erhalten Finder und Grundeigentümer je die Hälfte; bei einer geraden
    Summe sind die Teile gleich, bei einer ungeraden bekommt der Grundeigentümer den Cent mehr. -/
theorem halbe_halbe (w : Nat) :
    (schatzteilung { wert := w }).finder = w / 2 ∧
    (schatzteilung { wert := w }).grundeigentuemer = w - w / 2 ∧
    (w % 2 = 0 → (schatzteilung { wert := w }).finder = (schatzteilung { wert := w }).grundeigentuemer) := by
  refine ⟨rfl, rfl, ?_⟩
  intro h
  simp [schatzteilung]
  omega

/-- Befund (§ 400): Wer sich vergangen hat, behält nichts. -/
theorem verwirkt_bekommt_nichts (s : Schatzfund) :
    (s.finderVerwirkt = true → (schatzteilung s).finder = 0) ∧
    (s.grundeigentuemerVerwirkt = true → (schatzteilung s).grundeigentuemer = 0) := by
  simp only [schatzteilung]
  constructor <;> intro h <;> simp [h]

/-- Beispiele: 10 000 Euro; ohne Verwirkung je 5 000 Euro; verheimlicht der Finder und gibt es einen
    Angeber, bekommt dieser die 5 000 Euro des Finders; ohne Angeber der Staat; ein Schatz braucht
    Kostbarkeit und Unauffindbarkeit des Eigentümers. -/
theorem schatz_beispiele :
    schatzteilung { wert := 1000000 } = ⟨500000, 500000, 0, 0⟩ ∧
    schatzteilung { wert := 1000000, finderVerwirkt := true, angeberVorhanden := true }
      = ⟨0, 500000, 500000, 0⟩ ∧
    schatzteilung { wert := 1000000, finderVerwirkt := true } = ⟨0, 500000, 0, 500000⟩ ∧
    schatzteilung { wert := 1000001 } = ⟨500000, 500001, 0, 0⟩ ∧
    istSchatz true true = true ∧ istSchatz true false = false ∧ istSchatz false true = false := by
  decide

end AustrianLawLean.ABGB.Fund
