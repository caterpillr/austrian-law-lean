import AustrianLawLean.HGG.Familienunterhalt
import AustrianLawLean.Grundlagen.Fristende

/-!
# Heeresgebühren: Entschädigung, Fortzahlung der Bezüge und Anträge bei Milizübungen und Einsatzpräsenzdienst (§§ 36 bis 43 HGG 2001)

Fassung: RIS, Gesamtfassung zum 24. Dezember 2026, CC BY 4.0. Heeresgebührengesetz 2001 (HGG 2001), BGBl. I Nr. 31/2001,
Gesetzesnummer `20001214`: § 36 (`NOR40218290`), § 37 (`NOR40262483`), § 39 (`NOR40017207`), § 40 (`NOR40079655`), § 41
(`NOR40155507`), § 42 (`NOR40218293`), § 43 (`NOR40155508`).

## Geltungsbeginn

Die hier gerechnete Fassung der §§ 36 und 42 gilt seit 1. 12. 2019 (§ 60 Abs 2t, BGBl. I Nr. 102/2019:
„Einkommensentgang“ statt „Verdienstentgang“). § 37 Abs 1 wurde zum 1. 9. 2024 neu gefasst (§ 60 Abs 2x:
„durchschnittliche monatliche Einkommen“ statt ‚ein Drittel des durchschnittlichen Einkommens‘); `grundbetrag` rechnet den
Durchschnitt, so wie auch die alte Formulierung gemeint sein dürfte (**Lesart**). §§ 40, 41 und 43 gelten seit 2006 bzw.
2014. Für Tage vor dem 1. 12. 2019 gibt `entschaedigung` `.fruehereFassung`.

Zitate:
* **§ 36 Abs 1 (Schluss) und Abs 2 (Satz 2):** „leisten, gebührt für die Dauer eines solchen Wehrdienstes eine
  Pauschalentschädigung in der Höhe von 48 vH des Bezugsansatzes pro Kalendermonat.“ „Diese Entschädigung gebührt in Summe
  mit der Pauschalentschädigung bis zu einem Betrag von 360 vH des Bezugsansatzes pro Kalendermonat.“
* **§ 39 (letzter Satz):** „Die Höchstgrenze für eine Entschädigung von 360 vH des Bezugsansatzes pro Kalendermonat gilt
  auch in diesen Fällen.“
* **§ 42 Abs 4 (Satz 1, Schluss):** „so gilt die diesen Betrag übersteigende Summe als Übergenuss aus dem Dienstverhältnis
  nach § 40 Abs. 1 Z 1.“
* **§ 41 Abs 1 (Satz 2):** „Dieser Anspruch fällt jedoch nur dann weg, wenn die Bezüge mindestens in einer Höhe
  fortgezahlt werden, die dem Ausmaß einer Entschädigung nach § 36 Abs. 2 entspricht.“
* **§ 43 Abs 1:** „Der Antrag des Anspruchsberechtigten auf Entschädigung nach § 36 Abs. 2 und § 42 Abs. 3 ist bis
  spätestens sechs Monate nach der Entlassung aus dem Wehrdienst zu stellen.“

Lesarten:
1. Alle Beträge sind für einen vollen Kalendermonat in Cent gerechnet; Teilmonate nach § 54 Abs 2 macht `HGG.Bezuege.anteil`.
2. § 36 Abs 2 Satz 3: „die für den jeweiligen Wehrdienst gebührende Entschädigung“ ist die Entschädigung des Abs 2 (nicht
   die Pauschalentschädigung dazu), verglichen nach Abzug der Lohnsteuer mit einem Viertel des Kleinbetrages (§ 242 BAO, als
   Eingabe).
3. § 39: Ob die Pauschalentschädigung bei zwei Einkommensarten von jeder Bemessung oder nur einmal abgezogen wird, sagt der
   Text nicht; beide Lesarten werden gerechnet (`entschaedigungGemischt`).
4. § 37 Abs 1 Satz 3: Bei einem Rechtsverhältnis unter drei Monaten ist der Grundbetrag der auf drei Monate umgerechnete
   Bezug, geteilt durch drei.
5. § 43: Nach § 33 Abs 3 AVG wird der Postlauf (Z 1) und die Übermittlungszeit beim elektronischen Verkehr (Z 2) in die Frist
   nicht eingerechnet; ob das für die Fristen des § 43 gilt, ist nicht entschieden. `lage` antwortet daher bei verspätetem
   Einlangen und rechtzeitiger Aufgabe `unklar`.

## Rechtsprechung

Abgefragt auf der RIS-Webseite (24. 12. 2026): VwGH, Norm HGG 2001 § 36 (5 Treffer, zwei Geschäftszahlen), § 37 (2 Treffer,
dieselbe wie § 36), § 43 (0 Treffer).

* **VwGH 28. 4. 2005, 2003/11/0303** (ECLI:AT:VWGH:2005:2003110303.X02): »Ein Anspruch auf Entschädigung nach § 36 Abs. 2
  HGG 2001 setzt somit voraus, dass während der Dauer der Waffenübung ein „entgangener Arbeitslohn“ aus nichtselbständiger
  Tätigkeit des Betreffenden vorliegt.« Im entschiedenen Fall (unbezahlter Urlaub) kein Anspruch. Das entspricht dem Wortlaut
  (`ohne_entgang_kein_zusatz`). Der Rechtssatz erging zur Fassung mit „Verdienstentgang“.
* **VwGH 4. 8. 2021, Ro 2020/11/0023** steht in der Trefferliste zu § 36; sein Rechtssatz betrifft § 34b ZDG (nicht übernommen).

## Befunde

* Die Entschädigung nach § 36 Abs 2 ist immer höchstens 312 vH des Bezugsansatzes (360 vH minus 48 vH); ein höherer
  Einkommensentgang bleibt offen (`zusatz_hoechstens`).
* Bei gemischtem Einkommen können die Lesarten zu § 39 um die volle Pauschalentschädigung auseinanderliegen
  (`gemischt_lesarten_beispiel`).
* Ein Arbeitgeber, der weniger als die Entschädigung fortzahlt, lässt den Anspruch nicht wegfallen; in welcher Höhe er dann
  besteht, sagt § 41 Abs 1 nicht (`anderer_arbeitgeber`).

## Nicht modelliert

* Welche Zeiten als voller Arbeitslohn zählen (§ 37 Abs 2): die ersetzten Monate sind Teil der Eingabe `einkommen`.
* Die Übernahme der Arbeiterkammerumlage (§ 37 Abs 7), die Rechtsfolge der Wiedereinsetzung (§ 43 Abs 3: nur die Zulässigkeit)
  und die weiteren Antragsberechtigten im Einsatzpräsenzdienst (§ 43 Abs 4 und folgende).
* Die Einkommensbemessung Selbständiger (§ 38) steht in `HGG.Einkommen`.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 36, 37, 39 bis 43 HGG 2001 | `zusatz_hoechstens`, `gemischt_lesarten_beispiel`, `entschaedigung_antragsfristen`

namespace AustrianLawLean.HGG.Entschaedigung

open Grundlagen Grundlagen.Datum Grundlagen.Wertung Grundlagen.Fristende
open GehG.Bezuege (rundeKaufm)
open HGG.Bezuege (betrag anteil)

/-- § 36 Abs 1: Pauschalentschädigung eines Kalendermonats, 48 vH des Bezugsansatzes `r`.
    @key 20001214/p36/abs1
    @nicht-modelliert 20001214/p37/abs7: der Bund übernimmt die Kammerumlagen; sie ändern keinen der hier gerechneten Ansprüche des Wehrpflichtigen.
    @nicht-modelliert 20001214/p43/abs4: weitere Antragsberechtigte im Einsatzpräsenzdienst; das Modell prüft nur den Antrag selbst, nicht wer ihn stellt.
    @nicht-modelliert 20001214/p43/abs5: Pflicht des Arbeitgebers zu Bestätigungen, ohne gerechnete Rechtsfolge.
    @nicht-modelliert 20001214/p43/abs6: keine aufschiebende Wirkung von Beschwerden; Verfahrensrecht außerhalb der Ansprüche. -/
def pauschal (r : Nat) : Nat := betrag 4800 r

/-- § 36 Abs 2 Satz 2: Höchstbetrag, 360 vH des Bezugsansatzes.
    @key 20001214/p36/abs2 -/
def hoechstbetrag (r : Nat) : Nat := betrag 36000 r

/-- § 36 Abs 2 Satz 1 und 2: zusätzliche Entschädigung bei einem Einkommensentgang `entgang` eines Monats (auf Antrag).
    @key 20001214/p36/abs2 -/
def zusatz (entgang r : Nat) : Nat := min entgang (hoechstbetrag r) - pauschal r

/-- § 36 Abs 2 Satz 3: Der Entschädigungsanspruch entfällt, wenn die Entschädigung nach Abzug der Lohnsteuer (`netto`) ein
    Viertel des Kleinbetrages nach § 242 BAO nicht übersteigt (Lesart 2).
    @key 20001214/p36/abs2 -/
def kleinbetragUeberschritten (netto kleinbetrag : Nat) : Bool := decide (kleinbetrag < 4 * netto)

/-- Der erste Tag, für den `entschaedigung` rechnet (§ 60 Abs 2t). -/
def beginnEntschaedigung : Datum := ⟨2019, 12, 1⟩

/-- Ergebnis: ein Betrag eines Monats, kein Anspruch nach § 36, oder ein Tag vor der gerechneten Fassung. -/
inductive Ergebnis where
  | betrag (cent : Nat)
  | kein
  | fruehereFassung
  deriving DecidableEq, Repr

/-- § 36 Abs 1 und 2: Pauschalentschädigung und Zusatz eines Monats. `nettoDesWehrdienstes`: die Entschädigung nach Abzug
    der Lohnsteuer für den jeweiligen Wehrdienst insgesamt (§ 36 Abs 2 Satz 3), nicht nur für den gerechneten Monat. `dienstNachAbs1`: Milizübung, freiwillige Waffenübung oder
    Funktionsdienst, außerordentliche Übung oder Einsatzpräsenzdienst (§ 36 Abs 1 Z 1 bis 4).
    @key 20001214/p36/abs1
    @key 20001214/p36/abs2 -/
def entschaedigung (stichtag : Datum) (dienstNachAbs1 antragGestellt : Bool) (entgang nettoDesWehrdienstes kleinbetrag r : Nat) :
    Ergebnis :=
  if lt stichtag beginnEntschaedigung then .fruehereFassung
  else if !dienstNachAbs1 then .kein
  else
    .betrag (pauschal r +
      if antragGestellt && kleinbetragUeberschritten nettoDesWehrdienstes kleinbetrag then zusatz entgang r else 0)

/-- Der Zusatz ist nie mehr als 360 vH minus 48 vH des Bezugsansatzes. -/
theorem zusatz_hoechstens (e r : Nat) : zusatz e r ≤ hoechstbetrag r - pauschal r := by
  unfold zusatz; omega

example : zusatz 500000 360000 ≤ hoechstbetrag 360000 - pauschal 360000 := zusatz_hoechstens 500000 360000

/-- Entschädigung und Pauschale zusammen nie mehr als der Höchstbetrag. -/
theorem entschaedigung_summe_hoechstens (e r : Nat) : pauschal r + zusatz e r ≤ hoechstbetrag r := by
  have h : pauschal r ≤ hoechstbetrag r := by
    unfold pauschal hoechstbetrag betrag rundeKaufm
    exact Nat.div_le_div_right (by omega)
  unfold zusatz; omega

example : pauschal 360000 + zusatz 500000 360000 ≤ hoechstbetrag 360000 :=
  entschaedigung_summe_hoechstens 500000 360000

/-- Deckt die Pauschale den Entgang, gibt es keinen Zusatz; darüber wächst er mit dem Entgang. -/
theorem zusatz_null_wenn_gedeckt (e r : Nat) (h : e ≤ pauschal r) : zusatz e r = 0 := by
  unfold zusatz; omega

example : zusatz 100 360000 = 0 := zusatz_null_wenn_gedeckt 100 360000 (by decide)

/-- Bezugsansatz 2026: Pauschale 1.690,73 €, Höchstbetrag 12.680,46 €; Grenzen an der Pauschale, am Höchstbetrag und am
    Kleinbetragsviertel (Kleinbetrag 1 € als Beispiel). -/
theorem entschaedigung_grenzen :
    pauschal 352235 = 169073 ∧ hoechstbetrag 352235 = 1268046 ∧
    entschaedigung ⟨2026, 7, 1⟩ true true 169073 26 100 352235 = .betrag 169073 ∧
    entschaedigung ⟨2026, 7, 1⟩ true true 169074 26 100 352235 = .betrag 169074 ∧
    entschaedigung ⟨2026, 7, 1⟩ true true 2000000 500000 100 352235 = .betrag 1268046 ∧
    entschaedigung ⟨2026, 7, 1⟩ true true 200000 25 100 352235 = .betrag 169073 ∧
    entschaedigung ⟨2026, 7, 1⟩ true false 200000 26 100 352235 = .betrag 169073 ∧
    entschaedigung ⟨2019, 11, 30⟩ true true 200000 26 100 352235 = .fruehereFassung ∧
    entschaedigung ⟨2026, 7, 1⟩ false true 200000 26 100 352235 = .kein := by decide

/-- § 36 Abs 2 Satz 3 vergleicht die Entschädigung des ganzen Wehrdienstes: zwei Monate zu je 200 € (zusammen 400 €) liegen bei
    einem als Beispiel angenommenen Kleinbetrag von 1.000 € über dem Viertel, ein Monat allein nicht. -/
theorem kleinbetrag_ganzer_wehrdienst :
    kleinbetragUeberschritten 40000 100000 = true ∧ kleinbetragUeberschritten 20000 100000 = false ∧
    entschaedigung ⟨2026, 7, 1⟩ true true 189073 40000 100000 352235 = .betrag 189073 ∧
    entschaedigung ⟨2026, 7, 1⟩ true true 189073 20000 100000 352235 = .betrag 169073 := by decide

/-- Ohne Einkommensentgang kein Zusatz, nur die Pauschale (Wortlaut; so auch VwGH 2003/11/0303). -/
theorem ohne_entgang_kein_zusatz (r : Nat) : zusatz 0 r = 0 := by
  unfold zusatz; omega

example : zusatz 0 360000 = 0 := ohne_entgang_kein_zusatz 360000

/-! ## § 37: Grundbetrag und Zuschläge der unselbständig Erwerbstätigen -/

/-- § 37 Abs 1 Satz 2 und 3: Grundbetrag eines Monats. `monate` sind die monatlichen Einkommen (drei, auf Antrag zwölf, nach
    Abs 2 ersetzt).
    @key 20001214/p37/abs1
    @key 20001214/p37/abs2 -/
def grundbetrag (monate : List Nat) : Nat := HGG.Familienunterhalt.grundbetrag monate

/-- § 37 Abs 1 Satz 4: Rechtsverhältnis unter drei Kalendermonaten: das bezogene Einkommen `einkommen` aus `tage` Tagen auf die
    `tageDreiMonate` Tage umgerechnet, je Monat (Lesart 4).
    @key 20001214/p37/abs1 -/
def grundbetragKurz (einkommen tage tageDreiMonate : Nat) : Nat := rundeKaufm (einkommen * tageDreiMonate) (3 * tage)

/-- § 37 Abs 5: Grundbetrag mit Zuschlag für die sonstigen Bezüge; die Stufen sind dieselben wie in § 26 Abs 5.
    @key 20001214/p37/abs5 -/
def bemessung (grund sonstige monatsbezug : Nat) : Nat :=
  HGG.Familienunterhalt.bemessungsgrundlageUnselbstaendig grund (HGG.Familienunterhalt.zuschlagSatz sonstige monatsbezug)

/-- § 37 Abs 1 und 5 an Zahlen: 300 000 ct aus 30 Tagen, auf drei
    Monate mit 92 Tagen umgerechnet, ergeben 306 667 ct je Monat; 4,25 vH
    Zuschlag. -/
theorem hgg_bemessung_beispiele :
    grundbetragKurz 900000 30 90 = 900000 ∧ grundbetragKurz 300000 30 92 = 306667 ∧
    bemessung 200000 0 200000 = 200000 ∧ bemessung 200000 100000 200000 = 208500 := by decide

/-- § 37 Abs 4: Familienbetrieb ohne Dienstnehmereigenschaft: ohne vergleichbaren Kollektivvertrag nur die Pauschale.
    @key 20001214/p37/abs4 -/
def familienbetriebZusatz (kvBezuege : Option Nat) (r : Nat) : Nat :=
  match kvBezuege with
  | none => 0
  | some e => zusatz e r

/-- § 37 Abs 3 Z 1: Zum Einkommen zählen alle steuerpflichtigen und steuerfreien Bezüge außer Familienbeihilfe und den sonstigen
    Bezügen (§ 67 EStG 1988), vermindert um die Beiträge des § 16 Abs 1 Z 3 lit a (ohne Betriebsratsumlagen), Z 4 und 5 EStG 1988, soweit
    sie nicht weiter zu entrichten sind.
    @key 20001214/p37/abs3 -/
def einkommen (laufend familienbeihilfe sonstigeBezuege beitraege : Nat) (beitraegeWeiter : Bool) : Nat :=
  laufend - familienbeihilfe - sonstigeBezuege - (if beitraegeWeiter then 0 else beitraege)

/-- § 37 Abs 3: weiter zu entrichtende Beiträge vermindern nicht. -/
theorem hgg_einkommen_beispiel :
    einkommen 300000 20000 10000 50000 false = 220000 ∧ einkommen 300000 20000 10000 50000 true = 270000 := by decide

/-- § 37 Abs 6 Satz 1: Für Unselbständige mit Einkommensteuerveranlagung gelten die Regeln der Selbständigen, wenn sie die
    Arbeitgeberbestätigungen ohne Verschulden nicht vorlegen können.
    @key 20001214/p37/abs6 -/
def wieSelbstaendig (veranlagt bestaetigungNichtVorlegbar : Bool) (verschuldet : Wertung) : Wertung :=
  Wertung.und (Wertung.ofBool (veranlagt && bestaetigungNichtVorlegbar)) verschuldet.nicht

/-! ## § 39: beide Einkommensarten -/

/-- § 39: Die Entschädigung wird je Einkommensart bemessen und summiert, höchstens 360 vH. Zwei Lesarten (Lesart 3):
    `jeArt` zieht die Pauschale bei jeder Art ab, `einmal` nur von der Summe. -/
structure Gemischt where
  jeArt : Nat
  einmal : Nat
  deriving DecidableEq, Repr

/-- @key 20001214/p39 -/
def entschaedigungGemischt (unselbstaendig selbstaendig r : Nat) : Gemischt :=
  { jeArt := min ((unselbstaendig - pauschal r) + (selbstaendig - pauschal r)) (hoechstbetrag r - pauschal r)
    einmal := zusatz (unselbstaendig + selbstaendig) r }

/-- Die Lesart mit Abzug je Art ergibt nie mehr als die mit einmaligem Abzug. -/
theorem gemischt_jeArt_le (u s r : Nat) : (entschaedigungGemischt u s r).jeArt ≤ (entschaedigungGemischt u s r).einmal := by
  simp only [entschaedigungGemischt, zusatz]; omega

example : (entschaedigungGemischt 200000 100000 360000).jeArt ≤ (entschaedigungGemischt 200000 100000 360000).einmal :=
  gemischt_jeArt_le 200000 100000 360000

/-- Je 3.000 € Entgang in beiden Arten: 2.618,54 € oder 4.309,27 € Zusatz; unterschiedlich um die Pauschale. -/
theorem gemischt_lesarten_beispiel :
    (entschaedigungGemischt 300000 300000 352235).jeArt = 261854 ∧
    (entschaedigungGemischt 300000 300000 352235).einmal = 430927 := by decide

/-! ## § 40: Fortzahlung beim Bund, § 41: andere Arbeitgeber -/

/-- § 40 Abs 1: Bedienstete des Bundes (und Landeslehrer) erhalten statt der Entschädigung die Fortzahlung der um Beiträge und
    Lohnsteuer verminderten Bezüge, soweit sie die Pauschale übersteigen, höchstens bis 360 vH mit ihr zusammen.
    @key 20001214/p40/abs1
    @key 20001214/p40/abs2 -/
def fortzahlung (verbleibend r : Nat) : Nat := zusatz verbleibend r

/-- § 40 Abs 1 und § 36 Abs 2 rechnen denselben Betrag (ausgewiesen: gleiche Definition); der Unterschied ist, was als
    Einkommen zählt. -/
theorem fortzahlung_wie_zusatz (v r : Nat) : fortzahlung v r = zusatz v r := rfl

example : fortzahlung 250000 360000 = zusatz 250000 360000 := fortzahlung_wie_zusatz 250000 360000

/-- § 40 Abs 2: Bezüge sind Monatsbezüge und regelmäßige Nebengebühren (Z 1) und der Durchschnitt der übrigen (Z 2); Belohnungen,
    Jubiläumszuwendungen und Reisegebühren nicht. `uebrige`: die übrigen der letzten drei oder zwölf Monate.
    @key 20001214/p40/abs2 -/
def bundesbezug (monatsbezug regelmaessig : Nat) (uebrige : List Nat) : Nat := monatsbezug + regelmaessig + grundbetrag uebrige

/-- § 40 Abs 2 Z 2: Durchschnitt über die übergebenen Monate. -/
theorem bundesbezug_beispiel : bundesbezug 300000 20000 [3000, 0, 0] = 321000 := by decide

/-- Ergebnis für den Anspruch nach § 36 Abs 2, wenn ein anderer Arbeitgeber als der Bund fortzahlt. -/
inductive Wegfall where
  | entfaellt
  | hoeheNichtGeregelt
  deriving DecidableEq, Repr

/-- § 41 Abs 1: Der Anspruch entfällt nur, wenn mindestens die Höhe der Entschädigung fortgezahlt wird.
    @key 20001214/p41/abs1 -/
def anderArbeitgeber (fortgezahlt entschaedigungsHoehe : Nat) : Wegfall :=
  if entschaedigungsHoehe ≤ fortgezahlt then .entfaellt else .hoeheNichtGeregelt

theorem anderer_arbeitgeber :
    anderArbeitgeber 200000 200000 = .entfaellt ∧ anderArbeitgeber 199999 200000 = .hoeheNichtGeregelt := by decide

/-- § 41 Abs 2 und 3: Kostenersatz an den Arbeitgeber auf Antrag, höchstens die Entschädigung und höchstens bis 360 vH mit
    der Pauschale, nicht unterhalb der Kleinbetragsgrenze. `nettoFortgezahltDesWehrdienstes` sind die Bezüge nach Lohnsteuer
    für den jeweiligen Wehrdienst insgesamt, nicht nur für den gerechneten Monat.
    @key 20001214/p41/abs2
    @key 20001214/p41/abs3 -/
def kostenersatz (antragGestellt : Bool) (fortgezahlt entschaedigungsHoehe nettoFortgezahltDesWehrdienstes kleinbetrag r : Nat) :
    Nat :=
  if antragGestellt && kleinbetragUeberschritten nettoFortgezahltDesWehrdienstes kleinbetrag then
    min (min fortgezahlt entschaedigungsHoehe) (hoechstbetrag r - pauschal r)
  else 0

/-- § 41 Abs 2: Der Ersatz ist nie höher als die fortgezahlten Bezüge oder die Entschädigung. -/
theorem kostenersatz_schranke (a : Bool) (f e n k r : Nat) : kostenersatz a f e n k r ≤ min f e := by
  unfold kostenersatz; split <;> omega

example : kostenersatz true 200000 150000 100000 50000 360000 ≤ min 200000 150000 :=
  kostenersatz_schranke true 200000 150000 100000 50000 360000

theorem kostenersatz_beispiel :
    kostenersatz true 500000 300000 500000 100 352235 = 300000 ∧ kostenersatz true 250000 300000 250000 100 352235 = 250000 ∧
    kostenersatz true 2000000 2000000 2000000 100 352235 = 1098973 ∧ kostenersatz true 500000 300000 25 100 352235 = 0 ∧
    kostenersatz false 500000 300000 500000 100 352235 = 0 := by decide

/-! ## § 42: Zusammenrechnung -/

/-- Die dem Bund erwachsenden Aufwendungen eines Monats (§ 42 Abs 1 Z 1 bis 4). -/
structure Aufwand where
  pauschale : Nat
  entschaedigung : Nat
  fortzahlung : Nat
  kostenersatz : Nat
  deriving DecidableEq, Repr

def Aufwand.summe (a : Aufwand) : Nat := a.pauschale + a.entschaedigung + a.fortzahlung + a.kostenersatz

/-- § 42 Abs 4 Satz 1: Was über 360 vH hinausgeht, gilt als Übergenuss aus dem Dienstverhältnis nach § 40 Abs 1 Z 1 (zum Bund).
    `dienstverhaeltnisBund`: Der Anspruchsberechtigte bekommt die Fortzahlung aus einem solchen Dienstverhältnis. Ohne ein solches
    `none`: Satz 1 ordnet dafür nichts an (nicht geregelt); Satz 2 betrifft nur nicht ersetzte Aufwendungen eines Arbeitgebers
    nach § 40 Abs 1 Z 2 (`uebergenussNichtErsetzt`).
    @key 20001214/p42/abs1
    @key 20001214/p42/abs4 -/
def uebergenussSumme (a : Aufwand) (dienstverhaeltnisBund : Bool) (r : Nat) : Option Nat :=
  if dienstverhaeltnisBund then some (a.summe - hoechstbetrag r) else none

/-- § 42 Abs 4 Satz 2: Nicht ersetzte Aufwendungen eines Arbeitgebers nach § 40 Abs 1 Z 2 aus der Fortzahlung sind Übergenuss des
    Anspruchsberechtigten aus dem Dienstverhältnis.
    @key 20001214/p42/abs4 -/
def uebergenussNichtErsetzt (aufwendungen ersetzt : Nat) : Nat := aufwendungen - ersetzt

/-- § 42 Abs 2: Wer Bezüge fortgezahlt bekommt und daneben Einkommen verliert, erhält Entschädigung, soweit die Summe der
    Leistungen 360 vH nicht erreicht; die Pauschale wird dabei nicht vom Entgang abgezogen.
    @key 20001214/p42/abs2 -/
def zusatzNebenFortzahlung (a : Aufwand) (entgang r : Nat) : Nat := min entgang (hoechstbetrag r - a.summe)

/-- § 42 Abs 3: Bei Fortzahlungen von mehr als einem Arbeitgeber in einem um die Pauschale verminderten Ausmaß eine
    Entschädigung in Höhe des `n`-Fachen der Pauschale, vermindert um die ausbezahlte Pauschale, in Summe höchstens 360 vH.
    @key 20001214/p42/abs3 -/
def mehrereArbeitgeber (antragGestellt : Bool) (n : Nat) (a : Aufwand) (r : Nat) : Nat :=
  if !antragGestellt || n < 2 then 0 else min (n * pauschal r - a.pauschale) (hoechstbetrag r - a.summe)

/-- § 42: Summe nach dem Zusatz nie über dem Höchstbetrag, wenn sie vorher darunter lag. -/
theorem zusatz_neben_fortzahlung_gedeckelt (a : Aufwand) (e r : Nat) (h : a.summe ≤ hoechstbetrag r) :
    a.summe + zusatzNebenFortzahlung a e r ≤ hoechstbetrag r := by
  unfold zusatzNebenFortzahlung; omega

example : (⟨1000, 2000, 0, 0⟩ : Aufwand).summe + zusatzNebenFortzahlung ⟨1000, 2000, 0, 0⟩ 500000 360000 ≤ hoechstbetrag 360000 :=
  zusatz_neben_fortzahlung_gedeckelt ⟨1000, 2000, 0, 0⟩ 500000 360000 (by decide)

theorem hgg_zusammenrechnung_beispiele :
    uebergenussSumme ⟨169073, 600000, 500000, 0⟩ true 352235 = some 1027 ∧
    uebergenussSumme ⟨169073, 0, 500000, 0⟩ true 352235 = some 0 ∧
    uebergenussSumme ⟨169073, 600000, 500000, 0⟩ false 352235 = none ∧
    zusatzNebenFortzahlung ⟨169073, 0, 500000, 0⟩ 900000 352235 = 598973 ∧
    mehrereArbeitgeber true 1 ⟨169073, 0, 0, 0⟩ 352235 = 0 ∧ mehrereArbeitgeber true 3 ⟨169073, 0, 0, 0⟩ 352235 = 338146 := by decide

/-! ## § 43: Antragsfristen -/

/-- § 43 Abs 1: letzter Tag für den Antrag auf Entschädigung, sechs Monate nach der Entlassung. Ob die Verschiebung nach
    § 33 Abs 2 AVG oder nach Art 5 EuFrÜb läuft, ist nicht entschieden.
    @key 20001214/p43/abs1 -/
def antragsEnde (entlassung : Datum) : Ende := endeAvgOderArt5 (plusMonate entlassung 6)

/-- § 43 Abs 2 Satz 1: letzter Tag für den Kostenersatzantrag des Arbeitgebers, der 30. Juni des Folgejahres.
    @key 20001214/p43/abs2 -/
def arbeitgeberEnde (entlassung : Datum) : Ende := endeAvgOderArt5 ⟨entlassung.jahr + 1, 6, 30⟩

/-- Wie der Antrag zur Behörde kam (§ 33 Abs 3 AVG). -/
inductive Versand where
  /-- Persönlich abgegeben oder sonst ohne Zustelldienst und ohne elektronische Versendung. -/
  | ohnePostlauf
  /-- Am Tag `tag` an einen Zustelldienst übergeben oder elektronisch versendet. -/
  | aufDemWeg (tag : Datum)
  deriving DecidableEq, Repr

/-- § 43 Abs 3: Gegen die Versäumung beider Fristen ist die Wiedereinsetzung nach § 71 AVG zulässig; ein verspäteter Antrag
    ist damit nicht endgültig verloren, wenn die Voraussetzungen des § 71 AVG vorliegen (nicht modelliert).
    @key 20001214/p43/abs3 -/
inductive AntragLage where
  | rechtzeitig
  | unklar
  | versaeumtWiedereinsetzungZulaessig
  deriving DecidableEq, Repr

def lage (e : Ende) (einlangen : Datum) (versand : Versand) : AntragLage :=
  if lt einlangen ⟨2000, 1, 1⟩ then .unklar else
  match e.rechtzeitig einlangen.toTag with
  | .ja => .rechtzeitig
  | .offen => .unklar
  | .nein =>
    match versand with
    | .ohnePostlauf => .versaeumtWiedereinsetzungZulaessig
    | .aufDemWeg tag =>
      match e.rechtzeitig tag.toTag with
      | .nein => .versaeumtWiedereinsetzungZulaessig
      | _ => .unklar

/-- Entlassung 30. 4. 2027: sechs Monate enden am Samstag 30. 10. 2027, verschoben auf Dienstag 2. 11. 2027 (1. 11. Feiertag).
    Einlangen am 3. 11.: unklar, wenn bis 2. 11. aufgegeben (Postlauf, Lesart 5), sonst versäumt. Arbeitgeberantrag nach
    Entlassung in 2027: 30. 6. 2028. -/
theorem entschaedigung_antragsfristen :
    lage (antragsEnde ⟨2027, 4, 30⟩) ⟨2027, 11, 2⟩ .ohnePostlauf = .rechtzeitig ∧
    lage (antragsEnde ⟨2027, 4, 30⟩) ⟨2027, 11, 3⟩ .ohnePostlauf = .versaeumtWiedereinsetzungZulaessig ∧
    lage (antragsEnde ⟨2027, 4, 30⟩) ⟨2027, 11, 3⟩ (.aufDemWeg ⟨2027, 11, 2⟩) = .unklar ∧
    lage (antragsEnde ⟨2027, 4, 30⟩) ⟨2027, 11, 4⟩ (.aufDemWeg ⟨2027, 11, 3⟩) = .versaeumtWiedereinsetzungZulaessig ∧
    lage (arbeitgeberEnde ⟨2027, 4, 30⟩) ⟨2028, 6, 30⟩ .ohnePostlauf = .rechtzeitig ∧
    lage (arbeitgeberEnde ⟨2027, 4, 30⟩) ⟨2028, 7, 1⟩ .ohnePostlauf = .versaeumtWiedereinsetzungZulaessig := by decide

/-- Grenzen von `lage`: vor dem 1. 1. 2000 `unklar`, ab dann gerechnet; Entlassung 24. 6. 2027: das Ende fällt auf den
    24. Dezember, zwischen den beiden Verschiebungsregeln ist der 27. 12. `unklar`. -/
theorem antragslage_grenzen :
    lage (antragsEnde ⟨1999, 8, 1⟩) ⟨1999, 12, 31⟩ .ohnePostlauf = .unklar ∧
    lage (antragsEnde ⟨1999, 8, 1⟩) ⟨2000, 1, 1⟩ .ohnePostlauf = .rechtzeitig ∧
    lage (antragsEnde ⟨2027, 6, 24⟩) ⟨2027, 12, 27⟩ .ohnePostlauf = .unklar := by decide

end AustrianLawLean.HGG.Entschaedigung
