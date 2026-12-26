import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum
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
* **Eine Regimefunktion für die Rückzahlung (`regime17_grenzen`, `rueckzahlung_wie_anspruch`):** Benützungsbewilligung und Bezug
  entscheiden, ob § 17 Abs 1 oder § 39 Abs 27 gilt; ohne bekannten Bezug ist es offen.
* **Vor 1955 (`vor1955_kein_anspruch`):** Bei Bezug ab dem 1. Juli 2000 gelten Abs 1 und 2 nicht; bei früherem Bezug ist offen, ob
  § 39 Abs 27 (‚abweichend von § 17 Abs. 1‘) auch solche Häuser erfasst. **Vor Baubeginn alles samt Zinsen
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
  Was der Nachfolgemieter bei einem Altbezug zahlen darf und was nach § 17a ersetzt werden kann, ist offen (`none`).
* § 17 Abs 2, zweite Alternative: die Ersetzung des Betrags beim Nachfolgemieter durch Eigen- oder Fremdmittel ist nicht gerechnet
  (`nachfolgerForderungOk` prüft nur die Forderung des Betrags).
* § 17a Abs 1 Satz 2: ‚§ 14 Abs. 1 sinngemäß‘ ist nur als Bekanntgabepflicht (§ 14 Abs 1 Satz 2) gerechnet
  (`bekanntgabeNachErsetzung`); die geänderte Entgeltberechnung selbst nicht.
* Tage: Fristen als ganze Tage seit Räumung, ohne Samstag, Sonntag, Feiertag (§ 903 ABGB).

## Mutationstest

Nach der Behebung der Review-Befunde (22. Dezember 2026, `tools/mutiere.py -j 1`, nur die geänderten Definitionen): 25 gültig, 25 getötet.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 17, 17a WGG, OGH RS0134344, RS0116682, RS0116683 | `rueckzahlung_mono`, `rueckzahlung_le`, `nachfolger_hoechstens`, `vor1955_kein_anspruch`

namespace AustrianLawLean.WGG.Finanzierungsbeitrag

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)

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

/-- Der Beitrag in Cent, vermindert um die Abschreibung: die reine Rechnung ohne die Frage, welches Recht gilt. -/
def restNachAbschreibung (beitragCent jahre : Nat) : Nat := beitragCent - abschreibung beitragCent jahre

/-- Welches Recht die Rückzahlung bestimmt. -/
inductive Regime17 where
  /-- § 17 Abs 1, 2 und 4 (Bezug ab 1. Juli 2000, Benützungsbewilligung ab 1955). -/
  | geltend
  /-- § 39 Abs 27 (Bezug vor dem 1. Juli 2000, Benützungsbewilligung ab 1955). -/
  | abs27
  /-- § 17 Abs 5: § 17 Abs 1 und 2 gelten nicht. -/
  | geltenNicht
  /-- Der Bezug ist nicht bekannt, oder die Baulichkeit ist vor 1955 bewilligt und vor dem 1. Juli 2000 bezogen: § 39 Abs 27 weicht nur
      von § 17 Abs 1 ab und sagt nicht, ob er auch die nach Abs 5 ausgenommenen Häuser erfasst. -/
  | offen
  deriving DecidableEq, Repr

/-- **Die eine Regimefunktion** für die Rückzahlung: Jahr der Benützungsbewilligung und Tag des Bezugs der Baulichkeit (`none`: nicht
    bekannt).

    @key p17/abs5 -/
def regime17 (bewilligungsjahr : Nat) (bezug : Option Datum) : Regime17 :=
  match bezug with
  | none => .offen
  | some b =>
    if Datum.lt b ⟨2000, 7, 1⟩ then (if vor1955 bewilligungsjahr then .offen else .abs27)
    else (if vor1955 bewilligungsjahr then .geltenNicht else .geltend)

/-- § 17 Abs 1 und 4: Rückzahlungsanspruch bei Auflösung in Cent. `none`, wenn § 17 Abs 1 den Betrag nicht bestimmt (`regime17`).

    @key p17/abs1 -/
def rueckzahlung (bewilligungsjahr : Nat) (bezug : Option Datum) (beitragCent jahre : Nat) : Option Nat :=
  match regime17 bewilligungsjahr bezug with
  | .geltend => some (restNachAbschreibung beitragCent jahre)
  | _ => none

/-- Ergebnis der Prüfung des Anspruchs bei Auflösung (Abs 1, 5). -/
inductive Anspruch where
  /-- Anspruch auf diesen Betrag in Cent (Abs 1). -/
  | betrag (cent : Nat)
  /-- Abs 5: Benützungsbewilligung vor 1955, Abs 1 und 2 gelten nicht. Das ist kein Betrag Null,
      sondern „Regel gilt nicht“. -/
  | geltenNicht
  /-- § 39 Abs 27: Altbezug; den Betrag rechnet `WGG.UebergangStichtage.rueckzahlung27`. -/
  | nachAbs27
  | offen
  deriving DecidableEq, Repr

/-- § 17 Abs 1, 4 und 5 mit § 39 Abs 27.

    @key p17/abs5 -/
def anspruch (bewilligungsjahr : Nat) (bezug : Option Datum) (beitragCent jahre : Nat) : Anspruch :=
  match regime17 bewilligungsjahr bezug with
  | .geltend => .betrag (restNachAbschreibung beitragCent jahre)
  | .abs27 => .nachAbs27
  | .geltenNicht => .geltenNicht
  | .offen => .offen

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
    dem Entgelt). Wo Abs 1 den Betrag nicht bestimmt (Abs 5, Altbezug, unbekannter Bezug), ist es offen.

    @key p17/abs2 -/
def nachfolgerForderungOk (bewilligungsjahr : Nat) (bezug : Option Datum) (forderungCent beitragCent jahre : Nat) : Wertung :=
  match rueckzahlung bewilligungsjahr bezug beitragCent jahre with
  | some r => Wertung.ofBool (decide (forderungCent ≤ r))
  | none => .offen

/-- § 17 Abs 6 Satz 1: Die Preisbasis liegt höchstens ein Jahr vor dem Vertragsabschluss (bis zum Jahrestag der Preisbasis;
    ein Zeitraum, ein freier Tag verschiebt nichts). Eine Preisbasis nach dem Abschluss liegt nicht zurück.

    @key p17/abs6/satz1 -/
def preisbasisOk (preisbasis vertragsabschluss : Datum) : Bool :=
  Datum.le preisbasis vertragsabschluss && Datum.le vertragsabschluss (Datum.plusJahre preisbasis 1)

/-- § 17 Abs 6 Satz 2: Bei Vertragsauflösung vor Baubeginn volle Rückerstattung samt Zinsen, jährlich
    verzinst (`zinsBp` = Zinsfuß nach § 14 Abs 1 Z 3 in Hundertstel Prozent, für ganze Jahre).

    @key p17/abs6/satz2 -/
def rueckerstattungVorBaubeginn (beitragCent zinsBp jahre : Nat) : Nat :=
  beitragCent + beitragCent * zinsBp * jahre / 10000

/-! ## § 17a: Ersetzung der Beiträge durch Eigen- oder Fremdmittel -/

/-- § 17a Abs 1 Satz 1: Wie viel der geleisteten Beiträge darf nachträglich durch Eigen- oder Fremdmittel ersetzt werden? Der
    gewünschte Betrag, höchstens der Rückzahlungsbetrag nach § 17 Abs 1. `none`, wo Abs 1 ihn nicht bestimmt (Abs 5, Altbezug nach
    § 39 Abs 27, unbekannter Bezug).

    @key p17a/abs1/satz1 -/
def ersetzbarCent (bewilligungsjahr : Nat) (bezug : Option Datum) (ersatzCent beitragCent jahre : Nat) : Option Nat :=
  (rueckzahlung bewilligungsjahr bezug beitragCent jahre).map (min ersatzCent)

/-- § 17a Abs 1 Satz 2: Die Änderung der Entgeltberechnung richtet sich sinngemäß nach § 14 Abs 1, also auch nach dessen
    Bekanntgabepflicht (`WGG.Entgelt.bekanntgabePflichtErfuellt`).

    @key p17a/abs1/satz2 -/
def bekanntgabeNachErsetzung (ersetzt schriftlich beiNaechsterVorschreibung : Bool) : Wertung :=
  WGG.Entgelt.bekanntgabePflichtErfuellt ersetzt schriftlich beiNaechsterVorschreibung

/-- § 17a Abs 2: Rückzahlungsanspruch bei Umfinanzierung: ‚insoweit‘, also in Höhe des ersetzten Betrags, fällig nach
    `umfinanzierungFaellig`, unabhängig von der Auflösung.

    @key p17a/abs2 -/
def umfinanzierungsAnspruchCent (bewilligungsjahr : Nat) (bezug : Option Datum) (ersatzCent beitragCent jahre : Nat) : Option Nat :=
  ersetzbarCent bewilligungsjahr bezug ersatzCent beitragCent jahre

/-- § 17a Abs 3: Dürfen die Beträge nach § 14 Abs 7 Z 1 für die eingesetzten Eigen- oder Fremdmittel verwendet werden? Ja;
    zu anderen Beträgen sagt der Absatz nichts.

    @key p17a/abs3 -/
def verwendungFuerUmfinanzierung (betraegeNachPar14Abs7Z1 : Bool) : Wertung := if betraegeNachPar14Abs7Z1 then .ja else .offen

/-- Ersetzt wird nie mehr als der Rückzahlungsbetrag. -/
theorem ersetzbar_hoechstens (bj : Nat) (bz : Option Datum) (e b j x : Nat) (h : ersetzbarCent bj bz e b j = some x) :
    ∃ r, rueckzahlung bj bz b j = some r ∧ x ≤ r := by
  unfold ersetzbarCent at h
  cases hr : rueckzahlung bj bz b j with
  | none => simp [hr] at h
  | some r =>
    simp [hr] at h
    exact ⟨r, rfl, by omega⟩

/-- § 17a an Beispielen: 14 000 Euro Beitrag nach 17 Jahren; gewünschte 20 000 Euro werden auf den Rückzahlungsbetrag begrenzt,
    5000 Euro bleiben ganz; vor 1955, bei Altbezug und unbekanntem Bezug keine Zahl. Ersetzung mit Bekanntgabe; ohne Änderung sagt
    § 14 Abs 1 nichts. -/
theorem par17a_faelle :
    ersetzbarCent 2009 (some ⟨2009, 1, 1⟩) 2000000 1400000 17 = some 1162000 ∧
    ersetzbarCent 2009 (some ⟨2009, 1, 1⟩) 500000 1400000 17 = some 500000 ∧
    umfinanzierungsAnspruchCent 2009 (some ⟨2009, 1, 1⟩) 500000 1400000 17 = some 500000 ∧
    ersetzbarCent 1954 (some ⟨2009, 1, 1⟩) 500000 1400000 17 = none ∧
    ersetzbarCent 1990 (some ⟨1990, 1, 1⟩) 500000 1400000 17 = none ∧
    ersetzbarCent 2009 none 500000 1400000 17 = none ∧ bekanntgabeNachErsetzung true true true = .ja ∧
    bekanntgabeNachErsetzung true false true = .nein ∧ bekanntgabeNachErsetzung false true true = .offen ∧
    verwendungFuerUmfinanzierung true = .ja ∧ verwendungFuerUmfinanzierung false = .offen := by decide +kernel

/-- Der Rest ist nie höher als der geleistete Beitrag. -/
theorem restNachAbschreibung_le (b j : Nat) : restNachAbschreibung b j ≤ b := by
  unfold restNachAbschreibung; omega

/-- Je mehr vollendete Jahre seit der Benützungsbewilligung, desto weniger (nie mehr) bleibt. -/
theorem restNachAbschreibung_mono (b : Nat) {j k : Nat} (h : j ≤ k) : restNachAbschreibung b k ≤ restNachAbschreibung b j := by
  unfold restNachAbschreibung abschreibung
  have : b * min 100 j / 100 ≤ b * min 100 k / 100 :=
    Nat.div_le_div_right (Nat.mul_le_mul_left _ (by omega))
  omega

/-- Nach hundert Jahren bleibt nichts. -/
theorem restNachAbschreibung_nach_100 (b j : Nat) (h : 100 ≤ j) : restNachAbschreibung b j = 0 := by
  unfold restNachAbschreibung abschreibung
  have : min 100 j = 100 := by omega
  simp [this]

/-- Eine Rückzahlung nach § 17 ist genau der Rest nach der Abschreibung; sie steht genau dann fest, wenn `anspruch` diesen Betrag
    nennt. -/
theorem rueckzahlung_wie_anspruch (bj : Nat) (bz : Option Datum) (b j r : Nat) :
    rueckzahlung bj bz b j = some r ↔ anspruch bj bz b j = .betrag r := by
  unfold rueckzahlung anspruch
  cases regime17 bj bz <;> simp

/-- Die Rückzahlung ist nie höher als der geleistete Beitrag. -/
theorem rueckzahlung_le (bj : Nat) (bz : Option Datum) (b j r : Nat) (h : rueckzahlung bj bz b j = some r) : r ≤ b := by
  unfold rueckzahlung at h
  split at h
  · simp only [Option.some.injEq] at h; subst h; exact restNachAbschreibung_le b j
  · exact absurd h (by simp)

/-- Je mehr vollendete Jahre, desto weniger (nie mehr) wird zurückgezahlt. -/
theorem rueckzahlung_mono (bj : Nat) (bz : Option Datum) (b : Nat) {j k r s : Nat} (h : j ≤ k)
    (hj : rueckzahlung bj bz b j = some r) (hk : rueckzahlung bj bz b k = some s) : s ≤ r := by
  unfold rueckzahlung at hj hk
  cases hr : regime17 bj bz <;> simp [hr] at hj hk
  subst hj hk
  exact restNachAbschreibung_mono b h

/-- Nach hundert Jahren ist nichts mehr zurückzuzahlen. -/
theorem rueckzahlung_nach_100 (bj : Nat) (bz : Option Datum) (b j r : Nat) (h : 100 ≤ j) (hr : rueckzahlung bj bz b j = some r) :
    r = 0 := by
  unfold rueckzahlung at hr
  split at hr
  · simp only [Option.some.injEq] at hr; subst hr; exact restNachAbschreibung_nach_100 b j h
  · exact absurd hr (by simp)

/-- Die Abschreibung ist linear: Bei einem Beitrag von `100 * k` Cent sind es genau `k` Cent, also 1 vH,
    je vollendetem Jahr (bis 100 Jahre). -/
theorem abschreibung_linear (k j : Nat) (h : j ≤ 100) : abschreibung (100 * k) j = k * j := by
  unfold abschreibung
  have : min 100 j = j := by omega
  rw [this]
  rw [Nat.mul_assoc]
  exact Nat.mul_div_cancel_left _ (by decide)

/-- Vor 1955 gibt es nach Abs 5 keinen Anspruch (die Regel gilt nicht), wenn der Bezug ab dem 1. Juli 2000 liegt, unabhängig von
    Beitrag und Jahren; bei früherem Bezug ist offen, ob § 39 Abs 27 etwas gibt. -/
theorem vor1955_kein_anspruch (jahr : Nat) (d : Datum) (b j : Nat) (h : jahr ≤ 1954) :
    anspruch jahr (some d) b j = (if Datum.lt d ⟨2000, 7, 1⟩ then .offen else .geltenNicht) := by
  cases hd : Datum.lt d ⟨2000, 7, 1⟩ <;> simp [anspruch, regime17, vor1955, h, hd]

/-- Ab 1955 und Bezug ab dem 1. Juli 2000 besteht der Anspruch in Höhe des Rests. -/
theorem ab1955_betrag (jahr : Nat) (d : Datum) (b j : Nat) (h : 1955 ≤ jahr) (hd : Datum.lt d ⟨2000, 7, 1⟩ = false) :
    anspruch jahr (some d) b j = .betrag (restNachAbschreibung b j) := by
  have : ¬ jahr ≤ 1954 := by omega
  simp [anspruch, regime17, vor1955, this, hd]

/-- Die vier Ausgänge der Regimefunktion, Grenztage 1954/1955 und 1. Juli 2000. -/
theorem regime17_grenzen :
    regime17 1955 (some ⟨2000, 7, 1⟩) = .geltend ∧ regime17 1955 (some ⟨2000, 6, 30⟩) = .abs27 ∧
    regime17 1954 (some ⟨2000, 7, 1⟩) = .geltenNicht ∧ regime17 1954 (some ⟨2000, 6, 30⟩) = .offen ∧
    regime17 1990 none = .offen ∧ anspruch 1990 none 100 1 = .offen ∧
    anspruch 1990 (some ⟨1990, 1, 1⟩) 100 1 = .nachAbs27 ∧ rueckzahlung 1990 (some ⟨1990, 1, 1⟩) 100 1 = none := by decide +kernel

/-- Der Nachfolger zahlt höchstens, was der Ausscheidende zurückbekommt: Eine Forderung über dem
    Rückzahlungsbetrag ist nicht gedeckt. -/
theorem nachfolger_hoechstens (bj : Nat) (bz : Option Datum) (f b j r : Nat) (h : rueckzahlung bj bz b j = some r) :
    nachfolgerForderungOk bj bz f b j = .ja ↔ f ≤ r := by
  by_cases hf : f ≤ r <;> simp [nachfolgerForderungOk, h, hf, Wertung.ofBool]

/-- Vor Baubeginn gibt es keine Abschreibung: Der Beitrag kommt ganz zurück, mit Zinsen mehr. -/
theorem vor_baubeginn_voll (b z j : Nat) : b ≤ rueckerstattungVorBaubeginn b z j := by
  unfold rueckerstattungVorBaubeginn; omega

/-! ## Beispiele (Nicht-Leerheit) -/

/-- Beitrag 14 000 Euro, 17 Jahre seit der Benützungsbewilligung: 17 vH (2380 Euro) werden
    abgeschrieben, 11 620 Euro sind zurückzuzahlen. Nach 30 Jahren bleiben 9800 Euro, nach 100 Jahren
    nichts. -/
theorem rueckzahlung_beispiele :
    abschreibung 1400000 17 = 238000 ∧ restNachAbschreibung 1400000 17 = 1162000 ∧
    restNachAbschreibung 1400000 30 = 980000 ∧ restNachAbschreibung 1400000 100 = 0 ∧ restNachAbschreibung 1400000 0 = 1400000 := by
  decide

/-- 14 000 Euro, Benützungsbewilligung Jänner 2009, Auszug Dezember 2026 (17 Jahre 11 Monate, also 215
    Monate): nach vollendeten Jahren 17 vH (2380 Euro), anteilig nach Monaten 2508,33 Euro (abgerundet). -/
example : abschreibung 1400000 17 = 238000 ∧ abschreibungNachMonaten 1400000 215 = 250833 := by decide

/-- Issue #65, beide Rechnungen im Vergleich (14 000 Euro, 17 Jahre 11 Monate): nach Jahren 17 vH, anteilig nach Monaten
    215/1200 des Beitrags, also mehr Abschreibung und weniger Rückzahlung; bei genau 18 Jahren (216 Monaten) sind beide gleich
    (18 vH = 252 000 Cent). -/
example : restNachAbschreibung 1400000 17 = 1162000 ∧ 1400000 - abschreibungNachMonaten 1400000 215 = 1149167 ∧
    abschreibung 1400000 18 = 252000 ∧ abschreibungNachMonaten 1400000 216 = 252000 := by decide

/-- Bewilligung 2009 (Betrag), Bewilligung 1954 mit Bezug nach dem 1. Juli 2000 (Regel gilt nicht). -/
example : anspruch 2009 (some ⟨2009, 1, 1⟩) 1400000 17 = .betrag 1162000 ∧ anspruch 1954 (some ⟨2001, 1, 1⟩) 1400000 70 = .geltenNicht ∧
    anspruch 1955 (some ⟨2001, 1, 1⟩) 1400000 70 = .betrag 420000 := by decide +kernel

/-- Frist: Räumung an Tag 100, fällig bis Tag 156; Tag 156 ist nicht verspätet, Tag 157 schon, außer es
    wurde verrechnet. -/
example : faelligBis 100 = 156 ∧ verspaetet 100 156 false = false ∧ verspaetet 100 157 false = true ∧
    verspaetet 100 157 true = false ∧ umfinanzierungFaellig 10 = 66 := by decide

/-- Nachfolger: 11 620 Euro dürfen verlangt werden, 12 000 Euro nicht. -/
example : nachfolgerForderungOk 2009 (some ⟨2009, 1, 1⟩) 1162000 1400000 17 = .ja ∧
    nachfolgerForderungOk 2009 (some ⟨2009, 1, 1⟩) 1200000 1400000 17 = .nein ∧
    nachfolgerForderungOk 1954 (some ⟨2009, 1, 1⟩) 1 1400000 17 = .offen ∧
    nachfolgerForderungOk 2009 none 1 1400000 17 = .offen := by
  decide +kernel

/-- Preisbasis am 13. 3. 2026: Abschluss bis 13. 3. 2027 (ein Samstag) ja, am 15. 3. 2027 nein; nach dem Abschluss nein. Vor Baubeginn: 1000 Euro bei 3,5 vH und 2 Jahren
    kommen mit 70 Euro Zinsen zurück. -/
example : preisbasisOk ⟨2026, 3, 13⟩ ⟨2027, 3, 13⟩ = true ∧ preisbasisOk ⟨2026, 3, 13⟩ ⟨2027, 3, 14⟩ = false ∧
    preisbasisOk ⟨2026, 3, 13⟩ ⟨2027, 3, 15⟩ = false ∧ preisbasisOk ⟨2027, 3, 13⟩ ⟨2027, 3, 12⟩ = false ∧
    rueckerstattungVorBaubeginn 100000 350 2 = 107000 ∧ rueckerstattungVorBaubeginn 10000000 350 1 = 10350000 := by decide

/-- § 17 Abs 6: Preisbasis und Abschluss am selben Tag sind zulässig. -/
example : preisbasisOk ⟨2026, 3, 13⟩ ⟨2026, 3, 13⟩ = true := by decide

end AustrianLawLean.WGG.Finanzierungsbeitrag
