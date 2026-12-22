import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.WGG.Entgelt

/-!
# Finanzierungsbeitrag und Rückzahlung bei Auflösung (§ 17 WGG)

Fassung: RIS, geltende Fassung am 5. Dezember 2026 (§ 17a: 22. Dezember 2026), CC BY 4.0. WGG (Gesetzesnummer `10011509`): § 17
(`NOR40177541`), § 17a (`NOR40216882`).

Zitate:
* **§ 17 Abs 1 WGG:** „Bei Auflösung eines Miet- oder sonstigen Nutzungsvertrages entsteht dem
  ausscheidenden Mieter oder sonstigen Nutzungsberechtigten ein Anspruch auf Rückzahlung der von ihm zur
  Finanzierung des Bauvorhabens neben dem Entgelt geleisteten Beträge, vermindert um die ordnungsmäßige
  Absetzung für Abschreibung im gemäß Abs. 4 festgesetzten Ausmaß.“
* **§ 17 Abs 2 WGG:** „Vom Nachfolgemieter darf neben dem Entgelt der Betrag gemäß Abs. 1 verlangt oder
  unter sinngemäßer Anwendung des § 17a Abs. 1 ganz oder teilweise durch Eigen- oder Fremdmittel ersetzt
  werden.“
* **§ 17 Abs 3 WGG:** „Der Betrag gemäß Abs. 1 ist binnen acht Wochen nach Räumung des Miet- oder
  sonstigen Nutzungsgegenstandes an den ausscheidenden Mieter oder sonstigen Nutzungsberechtigten
  auszuzahlen, soweit er nicht zur Tilgung von berechtigten Forderungen des Vermieters aus dem
  Mietverhältnis herangezogen wird.“
* **§ 17 Abs 4 WGG:** „Die Beträge gemäß Abs. 1 sind mit 1 vH pro Jahr, gerechnet ab Erteilung der
  baubehördlichen Benützungsbewilligung, bei allfälligem früheren Beziehen der Baulichkeit ab diesem
  Zeitpunkt abzuschreiben.“
* **§ 17 Abs 5 WGG:** „Bei Baulichkeiten, für die die baubehördliche Benützungsbewilligung vor dem 1.
  Jänner 1955 erteilt wurde, finden die Bestimmungen der Abs. 1 und 2 keine Anwendung.“
* **§ 17 Abs 6 WGG:** „Sämtliche vom Mieter oder sonstigen Nutzungsberechtigten neben dem Entgelt zu
  erbringende Beträge haben auf einer Berechnungsgrundlage (Preisbasis) zu beruhen, die nicht länger als
  ein Jahr, gerechnet vom Vertragsabschluß, zurückliegt. Die geleisteten Beträge sind im Falle der
  Vertragsauflösung vor Baubeginn zurückzuerstatten und mit dem sich aus § 14 Abs. 1 Z 3 ergebenden
  Zinsfuß jährlich zu verzinsen.“
* **§ 17a Abs 1 WGG:** „Abweichend von § 13 Abs. 2 können vom Mieter oder sonstigen Nutzungsberechtigten neben dem
  Entgelt geleistete Grund- und Baukostenbeiträge nachträglich bis zum Ausmaß gemäß § 17 Abs. 1 unter sinngemäßer Anwendung des
  § 13 Abs. 2b durch Eigen- oder Fremdmittel ersetzt werden. Für die sich daraus ergebende Änderung der Entgeltberechnung ist
  § 14 Abs. 1 sinngemäß anzuwenden.“
* **§ 17a Abs 3 WGG:** „Für die von der Bauvereinigung zur Umfinanzierung eingesetzten Eigen- oder Fremdmittel können auch die
  Beträge gemäß § 14 Abs. 7 Z 1 verwendet werden.“
* **§ 17a Abs 2 WGG:** „Im Falle einer Umfinanzierung gemäß Abs. 1 hat der Mieter oder sonstige
  Nutzungsberechtigte – unabhängig von der Auflösung seines Miet- oder sonstigen Nutzungsvertrages – binnen acht
  Wochen insoweit einen Anspruch auf Rückzahlung gemäß § 17 Abs. 1.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur "WGG §17"` (Justiz). Nur was im Wortlaut steht:
* **OGH RS0134344** (`ECLI:AT:OGH0002:2023:RS0134344`): »Seit der WGG-Novelle 2016 (BGBl I 157/2015)
  entsteht der Anspruch auf Rückzahlung des Finanzierungsbeitrags nach § 17 Abs 1 WGG erst mit der
  Auflösung des Bestandvertrags. Erfolgt die Auflösung des Vertrags nach Insolvenzeröffnung, ist der
  Anspruch daher als Masseforderung anzusehen.« (Das Modell setzt den Anspruch daher erst mit der
  Auflösung an.)
* **OGH RS0116682** (`ECLI:AT:OGH0002:2002:RS0116682`): »Gegenüber der gemeinnützigen Bauvereinigung ist
  gemäß § 17 Abs 1 WGG der ausscheidende Mieter, also auch ein gemäß § 14 MRG eingetretener Mieter bzw
  dessen Erbe anspruchsberechtigt.« (Anspruchsberechtigter ist der Ausscheidende; das Modell fragt nicht,
  wer das ist.)
* **OGH 5 Ob 323/00m** (16. 1. 2001, `JJT_20010116_OGH0002_0050OB00323_00M0000_000`, zu § 17 Abs 4 **alter
  Fassung**: 2 vH pro Jahr mit Aufwertung, Rechtssatz RS0114791 zu einer anderen Frage): Der OGH hält es für „unvereinbar“, den Betrag (`ECLI:AT:OGH0002:2001:0050OB00323.00M.0116.000`) »nur für 261 Monate abzuwerten, obwohl vom Erstbezug der Wohnung (Ende November 1973) bis zur Auflösung des verfahrensgegenständlichen Mietverhältnisses (am 30. 8. 1998) 297 Monate (24,75 Jahre) vergangen sind«, und rechnet selbst „linear 2 % für 24,75 Jahre (297 Monate)“ (mit
  „abzuwerten“ ist nach dieser Rechnung die lineare Abschreibung gemeint; das ist ein Schluss aus dem
  Zusammenhang). Das ist eine **Analogie**, keine Entscheidung zur geltenden Fassung: Es betrifft die alte Fassung mit
  Aufwertung, und die Monatszählung steht in einer Vorbemerkung und einer Vergleichsrechnung des Gerichts,
  nicht in einem Rechtssatz (siehe Annahme 1).
* **OGH RS0116683** (`ECLI:AT:OGH0002:2002:RS0116683`): Herauszugeben ist die Zahlung der Bauvereinigung »in voller Höhe, wie sie gemäß § 17 Abs 4 WGG errechnet wurde« (Ausgleich zwischen Erben und
  eingetretenem Mieter nach § 1042 ABGB; nicht modelliert).

## Befunde

* **Ein Prozent pro Jahr, nie mehr als der Beitrag (`rueckzahlung_le`, `rueckzahlung_mono`):** Die
  Rückzahlung sinkt mit jedem vollendeten Jahr seit der Benützungsbewilligung und ist nie höher als der
  geleistete Beitrag. Nach hundert Jahren ist nichts mehr zurückzuzahlen (`rueckzahlung_nach_100`).
* **Die Abschreibung ist linear (`abschreibung_linear`):** Nach 30 Jahren (Ende der Frist des § 15c lit a
  WGG) bleiben 70 vH des Beitrags; die Abschreibung läuft ab der Benützungsbewilligung, nicht ab
  Vertragsbeginn. Wer später einzieht, bekommt von einem Beitrag, den er erst später bezahlt hat, nur den
  Rest nach der Gesamtdauer zurück.
* **Der Nachfolgemieter zahlt nie mehr als den Rückzahlungsbetrag (`nachfolger_hoechstens`):**
  Nach § 17 Abs 2 darf „der Betrag gemäß Abs. 1“ verlangt werden; das Modell prüft, dass die
  Forderung diesen Betrag nicht übersteigt.
* **Vor 1955 nichts (`vor1955_kein_anspruch`)** und **vor Baubeginn alles samt Zinsen
  (`vor_baubeginn_voll`):** Bei Auflösung vor Baubeginn gibt es keine Abschreibung, aber Zinsen nach
  dem Zinsfuß des § 14 Abs 1 Z 3.

**Annahmen:** (0) Die Zinsen vor Baubeginn (§ 17 Abs 6 Satz 2, „jährlich zu verzinsen“) sind einfache
Zinsen auf den Beitrag für ganze Jahre, nicht Zinseszinsen; der Wortlaut sagt dazu nichts.
(1) Die Abschreibung zählt vollendete Jahre. Ob § 17 Abs 4 auch Teiljahre anteilig
abschreibt („1 vH pro Jahr“), sagt der Wortlaut nicht. Zur geltenden Fassung wurde keine Entscheidung
gefunden; der OGH hat in 5 Ob 323/00m zur alten Fassung (2 vH pro Jahr) in Monaten gezählt (Analogie, siehe
„Rechtsprechung“). Die Alternative ist als `abschreibungNachMonaten` modelliert und liefert bei 17 Jahren und
11 Monaten mehr Abschreibung (`monate_ge_jahre`); `abschreibung` bleibt die Lesart nach vollendeten Jahren.
Issue #65, teilweise (Stand 9. 12. 2026): Die Normgeschichte
(`ris.py WGG § 17 --datum`) zeigt „pro Jahr“ in allen Fassungen: bis 30. 6. 2000 „2 v. H. pro Jahr“ mit Aufwertung, ab
1. 7. 2000 (BGBl I 36/2000) „1 vH pro Jahr“ ohne Aufwertung; eine Umstellung zwischen Jahren und Monaten gab es nicht. Die
Übergangsbestimmung § 39 Abs 27 WGG (NOR40268886) sagt für Baulichkeiten, die vor dem 1. Juli 2000 bezogen wurden: bis
31. Dezember 2000 Rückzahlung „im Ausmaß gemäß § 17 Abs. 4 in der bis 30. Juni 2000 geltenden Fassung“, „ab dem 1. Jänner 2001
vermindert um eine Abschreibung von 1 vH pro Jahr“ (`WGG.UebergangStichtage.rueckzahlung27`). Eine OGH-Entscheidung zur Zählung von Teiljahren in der
geltenden Fassung wurde nicht gefunden. Abgefragt: Justiz, Suchworte ‚Finanzierungsbeitrag‘ (12 Rechtssätze, keiner zur
Zählweise), ‚Abschreibung‘ mit Norm WGG § 17, ‚Benützungsbewilligung Abschreibung‘, ‚Finanzierungsbeitrag Monate
Abschreibung‘; Bvwg ‚Finanzierungsbeitrag Abschreibung‘ (ein Treffer, nicht gelesen). Beide Rechnungen am Beispiel 14 000 Euro,
17 Jahre 11 Monate stehen unten (Jahre: 2380 Euro, Monate: 2508,33 Euro Abschreibung).
(2) Cent; Abschreibung abgerundet, die Rückzahlung also zugunsten der Bauvereinigung höchstens einen Cent
zu niedrig. (3) Der Beitrag gilt als gleichbleibend (keine Aufwertung; die Wertsicherung nach § 17
Abs 4 Satz 2 und § 13 Abs 2 in älteren Fassungen ist nicht Teil des geltenden Wortlauts).

## Nicht modelliert

* Die Verrechnung mit Forderungen des Vermieters (§ 17 Abs 3 Halbsatz 2), der Verzug und die
  Verzinsung nach acht Wochen, die Höhe der Beträge selbst (Grund- und Baukostenbeiträge nach § 17 Abs 6
  Satz 1, Preisbasis wird nur als Alter geprüft), die sinngemäße Anwendung des § 13 Abs 2b bei der Ersetzung nach § 17a Abs 1
  (§§ 17b und 17c rechnet `WGG.Umfinanzierung`), Auswirkung der Insolvenz
  (RS0134344), mehrere Mieter und Erben, die Rückzahlung bei Eintritt (§ 14 MRG, RS0116682, RS0116683).
* Die Übergangsregel § 39 Abs 27 WGG für vor dem 1. Juli 2000 bezogene Baulichkeiten rechnet
  `WGG.UebergangStichtage.rueckzahlung27`; der Betrag nach der alten Fassung zum 31. Dezember 2000 ist dort Eingabe.
  `abschreibung` gilt nur für die reine 1-vH-Rechnung, also für Fälle ohne diese Übergangsregel.
* Tage: Fristen als ganze Tage seit Räumung, ohne Samstag, Sonntag, Feiertag (§ 903 ABGB).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 17, 17a WGG, OGH RS0134344, RS0116682, RS0116683 | `rueckzahlung_mono`, `rueckzahlung_le`, `nachfolger_hoechstens`, `vor1955_kein_anspruch`

namespace AustrianLawLean.WGG.Finanzierungsbeitrag

/-- § 17 Abs 5: Benützungsbewilligung vor dem 1. Jänner 1955 (Kalenderjahr der Erteilung höchstens
    1954): Abs 1 und 2 gelten nicht. -/
def vor1955 (bewilligungsjahr : Nat) : Bool := bewilligungsjahr ≤ 1954

/-- § 17 Abs 4: Abschreibung in Cent: 1 vH pro vollendetem Jahr ab Benützungsbewilligung (bei früherem
    Beziehen ab diesem Zeitpunkt), höchstens der ganze Beitrag.

    @key p17/abs4 -/
def abschreibung (beitragCent jahre : Nat) : Nat := beitragCent * (min 100 jahre) / 100

/-- § 17 Abs 4, **andere Lesart** (anteilig nach vollendeten Monaten, wie der OGH in 5 Ob 323/00m zur alten
    Fassung gezählt hat; Analogie): 1 vH pro Jahr, also 1/1200 des Beitrags je vollendetem Monat, höchstens der
    ganze Beitrag. -/
def abschreibungNachMonaten (beitragCent monate : Nat) : Nat := beitragCent * (min 1200 monate) / 1200

/-- Anteilig nach Monaten wird nie weniger abgeschrieben als nach vollendeten Jahren (bei gleicher Dauer). -/
theorem monate_ge_jahre (b j m : Nat) (h : 12 * j ≤ m) : abschreibung b j ≤ abschreibungNachMonaten b m := by
  unfold abschreibung abschreibungNachMonaten
  have h0 : min 100 j * 12 ≤ min 1200 m := by omega
  have h1 : b * (min 100 j * 12) ≤ b * min 1200 m := Nat.mul_le_mul_left b h0
  have h2 : b * (min 100 j * 12) / 1200 ≤ b * min 1200 m / 1200 := Nat.div_le_div_right h1
  have h3 : b * (min 100 j * 12) / 1200 = b * min 100 j / 100 := by
    have : b * (min 100 j * 12) = (b * min 100 j) * 12 := by rw [Nat.mul_assoc]
    omega
  omega

/-- § 17 Abs 1 und 4: Rückzahlungsanspruch bei Auflösung in Cent: der Beitrag, vermindert um die
    Abschreibung.

    @key p17/abs1 -/
def rueckzahlung (beitragCent jahre : Nat) : Nat := beitragCent - abschreibung beitragCent jahre

/-- Ergebnis der Prüfung des Anspruchs bei Auflösung (Abs 1, 5). -/
inductive Anspruch where
  /-- Anspruch auf diesen Betrag in Cent (Abs 1). -/
  | betrag (cent : Nat)
  /-- Abs 5: Benützungsbewilligung vor 1955, Abs 1 und 2 gelten nicht. Das ist kein Betrag Null,
      sondern „Regel gilt nicht“. -/
  | geltenNicht
  deriving DecidableEq, Repr

/-- § 17 Abs 1, 4 und 5 zusammen.

    @key p17/abs5 -/
def anspruch (bewilligungsjahr beitragCent jahre : Nat) : Anspruch :=
  if vor1955 bewilligungsjahr then .geltenNicht else .betrag (rueckzahlung beitragCent jahre)

/-- § 17 Abs 3: letzter Tag der Auszahlungsfrist, acht Wochen (56 Tage) nach der Räumung.

    @key p17/abs3 -/
def faelligBis (raeumungsTag : Nat) : Nat := raeumungsTag + 56

/-- § 17 Abs 3: Ist die Auszahlung am Tag `heute` verspätet (nach Ablauf der acht Wochen) und nicht
    verrechnet? -/
def verspaetet (raeumungsTag heute : Nat) (verrechnet : Bool) : Bool :=
  !verrechnet && faelligBis raeumungsTag < heute

/-- § 17a Abs 2: Bei Umfinanzierung binnen acht Wochen (56 Tage) fällig, unabhängig von der Auflösung.

    @key p17a/abs2 -/
def umfinanzierungFaellig (umfinanzierungsTag : Nat) : Nat := umfinanzierungsTag + 56

/-- § 17 Abs 2: Der Nachfolgemieter darf höchstens den Betrag nach Abs 1 zahlen müssen (Forderung neben
    dem Entgelt).

    @key p17/abs2 -/
def nachfolgerForderungOk (forderungCent beitragCent jahre : Nat) : Bool :=
  forderungCent ≤ rueckzahlung beitragCent jahre

/-- § 17 Abs 6 Satz 1: Die Preisbasis liegt höchstens ein Jahr (12 Monate) vor dem Vertragsabschluss.

    @key p17/abs6/satz1 -/
def preisbasisOk (monateVorVertragsabschluss : Nat) : Bool := monateVorVertragsabschluss ≤ 12

/-- § 17 Abs 6 Satz 2: Bei Vertragsauflösung vor Baubeginn volle Rückerstattung samt Zinsen, jährlich
    verzinst (`zinsBp` = Zinsfuß nach § 14 Abs 1 Z 3 in Hundertstel Prozent, für ganze Jahre).

    @key p17/abs6/satz2 -/
def rueckerstattungVorBaubeginn (beitragCent zinsBp jahre : Nat) : Nat :=
  beitragCent + beitragCent * zinsBp * jahre / 10000

/-! ## § 17a: Ersetzung der Beiträge durch Eigen- oder Fremdmittel -/

open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- § 17a Abs 1 Satz 1: Wie viel der geleisteten Beiträge darf nachträglich durch Eigen- oder Fremdmittel ersetzt werden? Der
    gewünschte Betrag, höchstens der Rückzahlungsbetrag nach § 17 Abs 1.

    @key p17a/abs1/satz1 -/
def ersetzbarCent (ersatzCent beitragCent jahre : Nat) : Nat := min ersatzCent (rueckzahlung beitragCent jahre)

/-- § 17a Abs 1 Satz 2: Die Änderung der Entgeltberechnung richtet sich sinngemäß nach § 14 Abs 1, also auch nach dessen
    Bekanntgabepflicht (`WGG.Entgelt.bekanntgabePflichtErfuellt`).

    @key p17a/abs1/satz2 -/
def bekanntgabeNachErsetzung (ersetzt schriftlich beiNaechsterVorschreibung : Bool) : Wertung :=
  WGG.Entgelt.bekanntgabePflichtErfuellt ersetzt schriftlich beiNaechsterVorschreibung

/-- § 17a Abs 2: Rückzahlungsanspruch bei Umfinanzierung: ‚insoweit‘, also in Höhe des ersetzten Betrags, fällig nach
    `umfinanzierungFaellig`, unabhängig von der Auflösung.

    @key p17a/abs2 -/
def umfinanzierungsAnspruchCent (ersatzCent beitragCent jahre : Nat) : Nat := ersetzbarCent ersatzCent beitragCent jahre

/-- § 17a Abs 3: Dürfen die Beträge nach § 14 Abs 7 Z 1 für die eingesetzten Eigen- oder Fremdmittel verwendet werden? Ja;
    zu anderen Beträgen sagt der Absatz nichts.

    @key p17a/abs3 -/
def verwendungFuerUmfinanzierung (betraegeNachPar14Abs7Z1 : Bool) : Wertung := if betraegeNachPar14Abs7Z1 then .ja else .offen

/-- Ersetzt wird nie mehr als der Rückzahlungsbetrag. -/
theorem ersetzbar_hoechstens (e b j : Nat) : ersetzbarCent e b j ≤ rueckzahlung b j := by
  unfold ersetzbarCent; omega

/-- § 17a an Beispielen: 14 000 Euro Beitrag nach 17 Jahren; gewünschte 20 000 Euro werden auf den Rückzahlungsbetrag begrenzt,
    5000 Euro bleiben ganz. Ersetzung mit Bekanntgabe; ohne Änderung sagt § 14 Abs 1 nichts. -/
theorem par17a_faelle :
    ersetzbarCent 2000000 1400000 17 = 1162000 ∧ ersetzbarCent 500000 1400000 17 = 500000 ∧
    umfinanzierungsAnspruchCent 500000 1400000 17 = 500000 ∧ bekanntgabeNachErsetzung true true true = .ja ∧
    bekanntgabeNachErsetzung true false true = .nein ∧ bekanntgabeNachErsetzung false true true = .offen ∧
    verwendungFuerUmfinanzierung true = .ja ∧ verwendungFuerUmfinanzierung false = .offen := by decide

/-- Die Rückzahlung ist nie höher als der geleistete Beitrag. -/
theorem rueckzahlung_le (b j : Nat) : rueckzahlung b j ≤ b := by
  unfold rueckzahlung; omega

/-- Je mehr vollendete Jahre seit der Benützungsbewilligung, desto weniger (nie mehr) wird zurückgezahlt. -/
theorem rueckzahlung_mono (b : Nat) {j k : Nat} (h : j ≤ k) : rueckzahlung b k ≤ rueckzahlung b j := by
  unfold rueckzahlung abschreibung
  have : b * min 100 j / 100 ≤ b * min 100 k / 100 :=
    Nat.div_le_div_right (Nat.mul_le_mul_left _ (by omega))
  omega

/-- Nach hundert Jahren ist nichts mehr zurückzuzahlen. -/
theorem rueckzahlung_nach_100 (b j : Nat) (h : 100 ≤ j) : rueckzahlung b j = 0 := by
  unfold rueckzahlung abschreibung
  have : min 100 j = 100 := by omega
  simp [this]

/-- Die Abschreibung ist linear: Bei einem Beitrag von `100 * k` Cent sind es genau `k` Cent, also 1 vH,
    je vollendetem Jahr (bis 100 Jahre). -/
theorem abschreibung_linear (k j : Nat) (h : j ≤ 100) : abschreibung (100 * k) j = k * j := by
  unfold abschreibung
  have : min 100 j = j := by omega
  rw [this]
  rw [Nat.mul_assoc]
  exact Nat.mul_div_cancel_left _ (by decide)

/-- Vor 1955 gibt es nach Abs 5 keinen Anspruch (die Regel gilt nicht), unabhängig von Beitrag und
    Jahren. -/
theorem vor1955_kein_anspruch (jahr b j : Nat) (h : jahr ≤ 1954) : anspruch jahr b j = .geltenNicht := by
  simp [anspruch, vor1955, h]

/-- Ab 1955 besteht der Anspruch in Höhe der Rückzahlung. -/
theorem ab1955_betrag (jahr b j : Nat) (h : 1955 ≤ jahr) : anspruch jahr b j = .betrag (rueckzahlung b j) := by
  have : ¬ jahr ≤ 1954 := by omega
  simp [anspruch, vor1955, this]

/-- Der Nachfolger zahlt höchstens, was der Ausscheidende zurückbekommt: Eine Forderung über dem
    Rückzahlungsbetrag ist nicht gedeckt. -/
theorem nachfolger_hoechstens (f b j : Nat) :
    nachfolgerForderungOk f b j = true ↔ f ≤ rueckzahlung b j := by
  simp [nachfolgerForderungOk]

/-- Vor Baubeginn gibt es keine Abschreibung: Der Beitrag kommt ganz zurück, mit Zinsen mehr. -/
theorem vor_baubeginn_voll (b z j : Nat) : b ≤ rueckerstattungVorBaubeginn b z j := by
  unfold rueckerstattungVorBaubeginn; omega

/-! ## Beispiele (Nicht-Leerheit) -/

/-- Beitrag 14 000 Euro, 17 Jahre seit der Benützungsbewilligung: 17 vH (2380 Euro) werden
    abgeschrieben, 11 620 Euro sind zurückzuzahlen. Nach 30 Jahren bleiben 9800 Euro, nach 100 Jahren
    nichts. -/
theorem rueckzahlung_beispiele :
    abschreibung 1400000 17 = 238000 ∧ rueckzahlung 1400000 17 = 1162000 ∧
    rueckzahlung 1400000 30 = 980000 ∧ rueckzahlung 1400000 100 = 0 ∧ rueckzahlung 1400000 0 = 1400000 := by
  decide

/-- 14 000 Euro, Benützungsbewilligung Jänner 2009, Auszug Dezember 2026 (17 Jahre 11 Monate, also 215
    Monate): nach vollendeten Jahren 17 vH (2380 Euro), anteilig nach Monaten 2508,33 Euro (abgerundet). -/
example : abschreibung 1400000 17 = 238000 ∧ abschreibungNachMonaten 1400000 215 = 250833 := by decide

/-- Issue #65, beide Rechnungen im Vergleich (14 000 Euro, 17 Jahre 11 Monate): nach Jahren 17 vH, anteilig nach Monaten
    215/1200 des Beitrags, also mehr Abschreibung und weniger Rückzahlung; bei genau 18 Jahren (216 Monaten) sind beide gleich
    (18 vH = 252 000 Cent). -/
example : rueckzahlung 1400000 17 = 1162000 ∧ 1400000 - abschreibungNachMonaten 1400000 215 = 1149167 ∧
    abschreibung 1400000 18 = 252000 ∧ abschreibungNachMonaten 1400000 216 = 252000 := by decide

/-- Beide Ausgänge des Anspruchs: Bewilligung 2009 (Betrag), Bewilligung 1954 (Regel gilt nicht). -/
example : anspruch 2009 1400000 17 = .betrag 1162000 ∧ anspruch 1954 1400000 70 = .geltenNicht ∧
    anspruch 1955 1400000 70 = .betrag 420000 := by decide

/-- Frist: Räumung an Tag 100, fällig bis Tag 156; Tag 156 ist nicht verspätet, Tag 157 schon, außer es
    wurde verrechnet. -/
example : faelligBis 100 = 156 ∧ verspaetet 100 156 false = false ∧ verspaetet 100 157 false = true ∧
    verspaetet 100 157 true = false ∧ umfinanzierungFaellig 10 = 66 := by decide

/-- Nachfolger: 11 620 Euro dürfen verlangt werden, 12 000 Euro nicht. -/
example : nachfolgerForderungOk 1162000 1400000 17 = true ∧ nachfolgerForderungOk 1200000 1400000 17 = false := by
  decide

/-- Preisbasis: 12 Monate ja, 13 Monate nein. Vor Baubeginn: 1000 Euro bei 3,5 vH und 2 Jahren
    kommen mit 70 Euro Zinsen zurück. -/
example : preisbasisOk 12 = true ∧ preisbasisOk 13 = false ∧
    rueckerstattungVorBaubeginn 100000 350 2 = 107000 ∧ rueckerstattungVorBaubeginn 10000000 350 1 = 10350000 := by decide

end AustrianLawLean.WGG.Finanzierungsbeitrag
