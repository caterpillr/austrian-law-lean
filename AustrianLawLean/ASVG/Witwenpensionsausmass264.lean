import AustrianLawLean.ASVG.Witwenpension258
import AustrianLawLean.Grundlagen.Wertung

/-!
# Ausmaß der Witwen- und Witwerpension (§ 264 ASVG)

Fassung: RIS, geltende Fassung vom 29. Dezember 2026, CC BY 4.0, ASVG (Gesetzesnummer `10008147`): § 264 (`NOR40270818`); APG (Gesetzesnummer `20003831`): § 7 (`NOR40270639`). Verglichen mit der
Fassung vom 1. Jänner 2020: der Wortlaut ist gleich bis auf die neue Z 6 (Teilpension nach § 4a APG) und die Beträge der
Anmerkung. Das Modell rechnet Todesfälle ab 1. Jänner 2020; ältere Fassungen sind nicht gelesen.

Zum Geltungsbereich zitiert: APG § 1 (`NOR40247726`).

Zitate:
* **§ 264 Abs 1 ASVG:** „Das Ausmaß der Witwen(Witwer)pension ergibt sich aus einem Hundertsatz der Pension des (der) Versicherten.“
  „Zu der so bemessenen Witwen(Witwer)pension sind 60 vH des besonderen Steigerungsbetrages (§ 248) zuzuschlagen.“
* **§ 264 Abs 2 ASVG:** „Bei einem Anteil von 100% beträgt der Hundertsatz 40. Er erhöht oder vermindert sich für jeden Prozentpunkt des
  Anteiles, der 100 unterschreitet oder übersteigt, um 0,3.“ „Er ist jedoch nach unten hin mit Null und nach oben hin mit 60 begrenzt.“
  „Teile von Prozentpunkten des Anteiles sind verhältnismäßig zu berücksichtigen.“
* **§ 264 Abs 3 ASVG:** „ist das Einkommen nach Abs. 5 in den letzten zwei Kalenderjahren vor dem Zeitpunkt des Todes des (der)
  Versicherten, geteilt durch 24.“
* **§ 264 Abs 4 ASVG:** „Abweichend davon ist die Berechnungsgrundlage das Einkommen nach Abs. 5 der letzten vier Kalenderjahre vor dem
  Zeitpunkt des Todes, geteilt durch 48, wenn die Verminderung des Einkommens in den letzten beiden Kalenderjahren vor dem Tod des (der)
  Versicherten auf Krankheit oder Arbeitslosigkeit zurückzuführen ist oder in dieser Zeit die selbständige oder unselbständige
  Erwerbstätigkeit wegen Krankheit, Gebrechen oder Schwäche eingeschränkt wurde und dies für die Witwe (den Witwer) günstiger ist.“
* **§ 264 Abs 6 ASVG:** „so ist, solange diese Voraussetzung zutrifft, der Hundertsatz der Witwen(Witwer)pension soweit zu erhöhen, dass die
  Summe aus eigenem Einkommen und Witwen(Witwer)pension den genannten Betrag erreicht. Der so ermittelte Hundertsatz darf 60 nicht
  überschreiten.“
* **§ 264 Abs 6a ASVG:** „so ist – solange diese Voraussetzung zutrifft – der Hundertsatz der Witwen-(Witwer-)Pension so weit zu vermindern,
  dass die Summe aus eigenem Einkommen und Witwen-(Witwer-)Pension das 60fache der Höchstbeitragsgrundlage für das Kalenderjahr 2012 nicht
  überschreitet.“
* **§ 264 Abs 8 ASVG:** „Die Witwen(Witwer)pension nach § 258 Abs. 4 lit. a bis c darf den gegen den Versicherten (die Versicherte) zur Zeit
  seines (ihres) Todes bestehenden“ … „Anspruch auf Unterhalt (Unterhaltsbeitrag), vermindert um eine der (dem) Anspruchsberechtigten nach dem
  (der) Versicherten gemäß § 215 Abs. 3 gebührende Witwen(Witwer)rente, nicht übersteigen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0. Die Beträge zu Abs 6 stehen in der Anmerkung des RIS-Textes und
in BGBl. II Nr. 386/2026 (2027).

## Rechtsprechung

OGH (Justiz) abgefragt am 29. Dezember 2026 (‚ASVG §264‘, 25 Treffer, die ersten zehn gelesen). VwGH und VfGH nicht abgefragt.
* **OGH RS0128792** (`ECLI:AT:OGH0002:2013:RS0128792`): »Die Höhe der Witwen‑(Witwer‑)Pension beträgt seit dem Stichtag 1. 10. 2000 zwischen
  0 % und 60 % der (fiktiven) Pension des/der Verstorbenen.«
* **OGH RS0121584** (`ECLI:AT:OGH0002:2006:RS0121584`): Zu § 264 Abs 5 ASVG ist unter ‚Einkommen‘ bei Unselbständigen gemeint: »das aus einer unselbständigen
  Erwerbstätigkeit gebührende Bruttoentgelt gemäß § 49 ASVG inklusive Sonderzahlungen zu verstehen.«
* **OGH RS0121105** (`ECLI:AT:OGH0002:2006:RS0121105`): »Dem Gesetzgeber ist es daher unbenommen, bei der Ermittlung der Hinterbliebenenpension
  nur Einkommen aus unselbständiger bzw selbständiger Erwerbstätigkeit bzw Einkünfte aus der so genannten ersten Säule anzurechnen.« (Daraus:
  Betriebs- und Pensionskassenpensionen zählen nicht.)
* **OGH RS0142701** (`ECLI:AT:OGH0002:2025:RS0142701`): »Für die Prüfung der Schutzgrenze des § 264 Abs 6 ASVG greift § 264 Abs 5b ASVG nicht.«
* **OGH RS0131334** (`ECLI:AT:OGH0002:2017:RS0131334`): »Als „Pension“ iSd § 264 Abs 1 Z 3 ASVG, § 145 Abs 1 Z 3 GSVG gilt der monatlich
  zustehende Pensionsbetrag; anteilige Sonderzahlungen, die der verstorbene Versicherte erhalten hat (§ 105 ASVG, § 73 GSVG), sind nicht
  einzubeziehen.«

## Annahmen und Lesarten

* Beträge je Monat in Cent; die Ergebnisse sind rationale Zahlen, eine Rundung auf Cent regelt § 264 nicht.
* Der Hundertsatz wird aus dem Anteil ungerundet gebildet (‚verhältnismäßig‘); `PG1965.Hinterbliebene.witwensatz` rundet dagegen auf
  Hundertstelprozent.
* Der Höchstbetrag nach Abs 6a ist Eingabe: Die Höchstbeitragsgrundlage 2012 ist aus der Kundmachung für 2012 nicht belegt (BGBl. II
  Nr. 386/2026 ist die Kundmachung für 2027). Die 8 460 € in den Beispielen sind ein angenommener Wert ohne Beleg.
* **§ 7 APG** (`NOR40270639`, Gesetzesnummer `20003831`) wandelt § 264 ab. Für vor dem 1. Jänner 1955 Geborene ist das APG nicht anzuwenden,
  außer § 7 Z 3 (§ 1 Abs 3 APG). Z 1: Hatte die verstorbene Person noch keinen Pensionsanspruch, ist die `pension` bei ab 1955 Geborenen nach
  den §§ 5 und 6 APG zu berechnen; das ist eine Voraussetzung an die Eingabe. Z 2 (weitere Monate nach der Invaliditätspension, 0,25 % je
  Monat unter Anrechnung auf die Zurechnungsmonate), Z 3 (Neufeststellung nach Korridor-, Schwerarbeits- oder vorzeitiger Alterspension) und
  Z 3a (weggefallene Teilpension) rechnet das Modell nicht: `witwenpension` gibt dann `none` (`apgOffen`). Das Geburtsdatum ist das der
  verstorbenen Person.
* Die Sonderfälle nach Abs 1 Z 1 und 2 (fiktive Pension) hängen an der Frage, ob das 65. (Frauen: 60.) Lebensjahr vollendet ist; der
  Aufrufer sagt das.

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt): Abs 1 nennt für Frauen weiter das 60. Lebensjahr, obwohl das
Regelpensionsalter der Frauen seit 2024 schrittweise steigt; ob die Klammer mitwandert, sagt der Text nicht.

## Befunde

* **Für gleiches Einkommen 40 vH** (`asvg_hundertsatz_gleich`).
* **Der Schutzbetrag füllt nur bis 60 vH auf** (`asvg_schutz_hoechstens_sechzig`): Ist die Pension des Verstorbenen klein, bleibt die Summe
  unter dem Betrag.

## Mutationstest

`tools/mutiere.py` (29. Dezember 2026): Zwei Mutanten in `erhoehterSatz` und `verminderterSatz` (‚≤‘ statt ‚<‘) überleben und sind für Sätze
zwischen 0 und 60 gleichwertig: Bei Gleichheit liefern beide Zweige denselben Satz.

## Nicht modelliert

* @nicht-modelliert 20003831/p7/z1: Berechnung der fiktiven Pension nach §§ 5 und 6 APG; die `pension` ist Eingabe (Voraussetzung, siehe
  Annahmen).
* @nicht-modelliert 10008147/p264/abs1/z4/satz2: Die ‚entsprechende‘ Verminderung der Zurechnungsmonate nach § 261 Abs 3 ist im Text nicht
  berechenbar festgelegt.
* @nicht-modelliert 10008147/p264/abs7a/satz3: Verfahrensregel (amtswegige Wahrnehmung).
* @nicht-modelliert 10008147/p264/abs10/z3/litb/satz3: Anmerkung des RIS zu Abs 6 (Beträge), kein Normsatz; die Beträge stehen in
  `schutzbetrag`.
* @nicht-modelliert 10008147/p264/abs10/z3/s1: Anmerkung des RIS zu Abs 6 (Beträge), kein Normsatz; die Beträge stehen in `schutzbetrag`.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 264 ASVG (Hundertsatz, Berechnungsgrundlagen, Einkommen, Schutzbetrag, Obergrenze, Geschiedene), OGH RS0121105, RS0142701 | `asvg_hundertsatz_gleich`, `asvg_schutz_hoechstens_sechzig`

set_option autoImplicit false

namespace AustrianLawLean.ASVG.Witwenpensionsausmass264

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-- Ab diesem Todestag rechnet das Modell. -/
def fassungAb : Datum := ⟨2020, 1, 1⟩

/-! ## § 264 Abs 1: welche Pension zählt -/

/-- Stand der verstorbenen Person beim Tod. -/
inductive Stand where
  | ohnePension
  | pensionOhneWeitereZeiten
  | invaliditaetspensionMitWeiterenZeiten
  | alterspensionMitWeiterenZeiten
  | teilpensionApg
  deriving DecidableEq, Repr

/-- Die Pension, die als Bemessung dient. -/
inductive Basis where
  /-- Z 1: die Pension, auf die sie Anspruch gehabt hätte. -/
  | fiktivePension
  /-- Z 2: die Alterspension, auf die sie Anspruch gehabt hätte. -/
  | fiktiveAlterspension
  /-- Z 3: die bezogene Pension. -/
  | bezogenePension
  /-- Z 4: die um die weiteren Zeiten erhöhte Invaliditätspension. -/
  | erhoehteInvaliditaetspension
  /-- Z 5: die nach § 607 Abs 11 bzw. § 248c ermittelte Pension. -/
  | ermitteltNach607Oder248c
  /-- Z 6: die Pension nach § 4a Abs 8 APG. -/
  | nachApg4a
  deriving DecidableEq, Repr

/-- § 264 Abs 1 Z 1 bis 6. `alterVollendet`: das 65. (Frauen: 60.) Lebensjahr beim Tod vollendet, nur ohne Pension erheblich. `tod`: die
    Teilpension nach § 4a APG gibt es erst seit 2026, davor `none`.
    @key 10008147/p264/abs1/satz1
    @key 10008147/p264/abs1/satz2
    @key 10008147/p264/abs1/z1
    @key 10008147/p264/abs1/z2
    @key 10008147/p264/abs1/z3
    @key 10008147/p264/abs1/z4/satz1
    @key 10008147/p264/abs1/z5
    @key 10008147/p264/abs1/z6 -/
def bemessungsPension (tod : Datum) (stand : Stand) (alterVollendet : Bool) : Option Basis :=
  if tod.lt fassungAb then none
  else match stand with
    | .ohnePension => some (if alterVollendet then .fiktiveAlterspension else .fiktivePension)
    | .pensionOhneWeitereZeiten => some .bezogenePension
    | .invaliditaetspensionMitWeiterenZeiten => some .erhoehteInvaliditaetspension
    | .alterspensionMitWeiterenZeiten => some .ermitteltNach607Oder248c
    | .teilpensionApg => if tod.lt ⟨2026, 1, 1⟩ then none else some .nachApg4a

theorem asvg_bemessungspension_arten :
    bemessungsPension ⟨2026, 5, 1⟩ .ohnePension false = some .fiktivePension ∧
    bemessungsPension ⟨2026, 5, 1⟩ .ohnePension true = some .fiktiveAlterspension ∧
    bemessungsPension ⟨2026, 5, 1⟩ .pensionOhneWeitereZeiten true = some .bezogenePension ∧
    bemessungsPension ⟨2026, 5, 1⟩ .invaliditaetspensionMitWeiterenZeiten false = some .erhoehteInvaliditaetspension ∧
    bemessungsPension ⟨2026, 5, 1⟩ .alterspensionMitWeiterenZeiten true = some .ermitteltNach607Oder248c ∧
    bemessungsPension ⟨2026, 1, 1⟩ .teilpensionApg true = some .nachApg4a ∧
    bemessungsPension ⟨2025, 12, 31⟩ .teilpensionApg true = none ∧
    bemessungsPension ⟨2019, 12, 31⟩ .pensionOhneWeitereZeiten true = none ∧
    bemessungsPension ⟨2020, 1, 1⟩ .pensionOhneWeitereZeiten true = some .bezogenePension := by decide

/-- § 264 Abs 1 Z 4 Satz 3: Der erhöhte Steigerungsbetrag der Invaliditätspension (mit den weiteren Zeiten) darf 80 vH der höchsten
    Bemessungsgrundlage nicht übersteigen (Cent).
    @key 10008147/p264/abs1/z4/satz3 -/
def steigerungsbetragMitWeiteren (bisher zusaetzlich hoechsteBemessungsgrundlage : Nat) : Nat :=
  min (bisher + zusaetzlich) (hoechsteBemessungsgrundlage * 80 / 100)

theorem asvg_steigerung_deckel :
    steigerungsbetragMitWeiteren 100000 10000 200000 = 110000 ∧ steigerungsbetragMitWeiteren 150000 20000 200000 = 160000 ∧
    steigerungsbetragMitWeiteren 150000 10000 200000 = 160000 ∧ steigerungsbetragMitWeiteren 150000 9999 200000 = 159999 := by decide

/-! ## § 7 APG: Abwandlungen -/

/-- Lage nach § 7 Z 2 bis 3a APG: Hat die verstorbene Person nach dem Anfall ihrer Pension weitere Versicherungsmonate erworben? -/
inductive ApgLage where
  | ohneBesonderheit
  /-- Z 2: weitere Monate nach Invaliditäts-, Berufsunfähigkeits- oder Erwerbsunfähigkeitspension. -/
  | weitereMonateNachInvaliditaetspension
  /-- Z 3: weitere Monate nach Korridor-, Schwerarbeits- oder vorzeitiger Alterspension. -/
  | weitereMonateNachVorzeitigerPension
  /-- Z 3a: weggefallene Teilpension. -/
  | weggefalleneTeilpension
  deriving DecidableEq, Repr

/-- § 7 Z 2 bis 3a APG mit § 1 Abs 3 APG: Rechnet das Modell die Leistung nicht? Z 3 gilt auch für vor 1955 Geborene, Z 2 und 3a nicht.
    `geburt`: der verstorbenen Person.
    @key 20003831/p7/t1/satz1
    @key 20003831/p7/z2
    @key 20003831/p7/z3
    @key 20003831/p7/z3a -/
def apgOffen (geburt : Datum) : ApgLage → Bool
  | .ohneBesonderheit => false
  | .weitereMonateNachVorzeitigerPension => true
  | .weitereMonateNachInvaliditaetspension | .weggefalleneTeilpension => !Witwenpension258.altesAusmass geburt

theorem asvg_apg_lagen :
    apgOffen ⟨1955, 1, 1⟩ .ohneBesonderheit = false ∧ apgOffen ⟨1954, 12, 31⟩ .weitereMonateNachVorzeitigerPension = true ∧
    apgOffen ⟨1954, 12, 31⟩ .weitereMonateNachInvaliditaetspension = false ∧
    apgOffen ⟨1955, 1, 1⟩ .weitereMonateNachInvaliditaetspension = true ∧ apgOffen ⟨1954, 12, 31⟩ .weggefalleneTeilpension = false ∧
    apgOffen ⟨1955, 1, 1⟩ .weggefalleneTeilpension = true := by decide

/-! ## § 264 Abs 2: Anteil und Hundertsatz -/

/-- § 264 Abs 2 Satz 1: Anteil der Berechnungsgrundlage der Witwe an der der verstorbenen Person in Prozent; ohne Grundlage der
    verstorbenen Person nicht bildbar.
    @key 10008147/p264/abs2/satz1 -/
def anteil (witwe verstorben : Rat) : Option Rat := if verstorben = 0 then none else some (100 * witwe / verstorben)

/-- § 264 Abs 2 Satz 2 bis 4: Hundertsatz in Prozent: 40 bei gleichem Einkommen, je Prozentpunkt um 0,3 nach unten oder oben, Bruchteile
    anteilig, zwischen 0 und 60.
    @key 10008147/p264/abs2/satz2
    @key 10008147/p264/abs2/satz3
    @key 10008147/p264/abs2/satz4 -/
def hundertsatzAusAnteil (anteil : Rat) : Rat := max 0 (min 60 (40 - 3 / 10 * (anteil - 100)))

def hundertsatz (witwe verstorben : Rat) : Option Rat := (anteil witwe verstorben).map hundertsatzAusAnteil

theorem asvg_hundertsatz_gleich : hundertsatz 2000 2000 = some 40 ∧ hundertsatz 1 1 = some 40 := by decide +kernel

theorem asvg_hundertsatz_grenzen :
    hundertsatz 0 1000 = some 60 ∧ hundertsatz 1000 3000 = some 60 ∧ hundertsatz 1000 2000 = some 55 ∧
    hundertsatz 2000 1000 = some 10 ∧ hundertsatz 7 3 = some 0 ∧ hundertsatz 1005 1000 = some (797 / 20) ∧
    hundertsatz 1 0 = none := by decide +kernel

/-- Die Obergrenze 60 wird bei 33⅓ % Anteil erreicht, die Untergrenze 0 bei 233⅓ %. -/
theorem asvg_hundertsatz_deckel :
    hundertsatzAusAnteil (100 / 3) = 60 ∧ hundertsatzAusAnteil 34 = (598 / 10) ∧ hundertsatzAusAnteil (700 / 3) = 0 ∧
    hundertsatzAusAnteil 233 = (1 / 10) := by decide +kernel

/-! ## § 264 Abs 3 bis 5b: Berechnungsgrundlagen und Einkommen -/

/-- § 264 Abs 3: Berechnungsgrundlage der Witwe: Einkommen der letzten zwei Kalenderjahre vor dem Tod durch 24.
    @key 10008147/p264/abs3 -/
def grundlageWitwe (zweiJahre : Nat) : Rat := (zweiJahre : Rat) / 24

/-- § 264 Abs 4: Berechnungsgrundlage der verstorbenen Person: zwei Jahre durch 24; vier Jahre durch 48 nur, wenn die Verminderung auf
    Krankheit oder Arbeitslosigkeit zurückgeht oder die Erwerbstätigkeit wegen Krankheit, Gebrechen oder Schwäche eingeschränkt war
    (`grund`) und das für die Witwe günstiger ist (höhere Grundlage, höherer Hundertsatz). Ist `grund` offen und die vier Jahre günstiger,
    ist das Ergebnis offen (`none`).
    @key 10008147/p264/abs4 -/
def grundlageVerstorben (zweiJahre vierJahre : Nat) (grund : Wertung) : Option Rat :=
  let zwei : Rat := (zweiJahre : Rat) / 24
  let vier : Rat := (vierJahre : Rat) / 48
  if vier ≤ zwei then some zwei
  else match grund with
    | ja => some vier
    | nein => some zwei
    | offen => none

theorem asvg_grundlage_vier_jahre :
    grundlageWitwe 48000 = 2000 ∧ grundlageVerstorben 48000 144000 ja = some 3000 ∧
    grundlageVerstorben 48000 144000 nein = some 2000 ∧ grundlageVerstorben 48000 144000 offen = none ∧
    grundlageVerstorben 48000 96000 offen = some 2000 ∧ grundlageVerstorben 72000 96000 ja = some 3000 := by decide +kernel

/-- Art einer Einkunft. -/
inductive Einkunft where
  /-- § 264 Abs 5 Z 1: Erwerbseinkommen (§ 91 Abs 1 und 1a), brutto mit Sonderzahlungen (RS0121584). -/
  | erwerbseinkommen
  /-- Z 2 lit a: Geldleistung der Sozialversicherung, Arbeitslosenversicherung, Arbeitsmarktförderung, Sonderunterstützung. -/
  | sozialversicherungsleistung
  /-- Z 2 lit a und b, Ausnahme: Kinderzuschuss. -/
  | kinderzuschuss
  /-- Z 2 lit a, Ausnahme: besonderer Steigerungsbetrag nach § 248. -/
  | besondererSteigerungsbetrag
  /-- Z 2 lit b: Unfallfürsorge. -/
  | unfallfuersorge
  /-- Z 3 lit a bis l: Pensionen der Beamten, Bezügegesetze, Dienstordnungen, Pensionszusagen. -/
  | versorgungsbezug
  /-- Z 4: außerordentliche Versorgungsbezüge, Administrativpensionen, Überbrückungszahlungen auf Grund von Sozialplänen. -/
  | ueberbrueckung
  /-- Z 5: ausländische Pension, die keine Hinterbliebenenleistung aus demselben Versicherungsfall ist. -/
  | auslandspension
  /-- Z 5: ausländische Hinterbliebenenleistung aus demselben Versicherungsfall. -/
  | auslandHinterbliebenenpension
  /-- Betriebs- oder Pensionskassenpension (RS0121105, RS0121123). -/
  | betriebspension
  /-- Anderes, etwa Zinsen oder Mieten. -/
  | sonstige
  deriving DecidableEq, Repr

/-- § 264 Abs 5: Zählt die Einkunft als Einkommen? Die Liste nennt die Arten; was sie ausdrücklich ausnimmt, zählt nicht. Zu anderem
    sagt der Text nichts (`offen`).
    @key 10008147/p264/abs5/satz1
    @key 10008147/p264/abs5/z1
    @key 10008147/p264/abs5/z2/satz1
    @key 10008147/p264/abs5/z2/lita
    @key 10008147/p264/abs5/z2/litb
    @key 10008147/p264/abs5/z3/satz1
    @key 10008147/p264/abs5/z3/lita
    @key 10008147/p264/abs5/z3/litb
    @key 10008147/p264/abs5/z3/litc
    @key 10008147/p264/abs5/z3/litd
    @key 10008147/p264/abs5/z3/lite
    @key 10008147/p264/abs5/z3/litf
    @key 10008147/p264/abs5/z3/litg
    @key 10008147/p264/abs5/z3/lith
    @key 10008147/p264/abs5/z3/liti
    @key 10008147/p264/abs5/z3/litj/satz1
    @key 10008147/p264/abs5/z3/litj/strich1
    @key 10008147/p264/abs5/z3/litj/strich2
    @key 10008147/p264/abs5/z3/litk
    @key 10008147/p264/abs5/z3/litl
    @key 10008147/p264/abs5/z4
    @key 10008147/p264/abs5/z5 -/
def zaehltAlsEinkommen : Einkunft → Wertung
  | .erwerbseinkommen | .sozialversicherungsleistung | .unfallfuersorge | .versorgungsbezug | .ueberbrueckung | .auslandspension => ja
  | .kinderzuschuss | .besondererSteigerungsbetrag | .auslandHinterbliebenenpension | .betriebspension => nein
  | .sonstige => offen

theorem asvg_einkunft_arten :
    zaehltAlsEinkommen .erwerbseinkommen = ja ∧ zaehltAlsEinkommen .sozialversicherungsleistung = ja ∧
    zaehltAlsEinkommen .unfallfuersorge = ja ∧ zaehltAlsEinkommen .versorgungsbezug = ja ∧ zaehltAlsEinkommen .ueberbrueckung = ja ∧
    zaehltAlsEinkommen .auslandspension = ja ∧ zaehltAlsEinkommen .kinderzuschuss = nein ∧
    zaehltAlsEinkommen .besondererSteigerungsbetrag = nein ∧ zaehltAlsEinkommen .auslandHinterbliebenenpension = nein ∧
    zaehltAlsEinkommen .betriebspension = nein ∧ zaehltAlsEinkommen .sonstige = offen := by decide

/-- § 264 Abs 5a: Bei Selbst- oder Weiterversicherung, die seit mindestens einem Jahr besteht, tritt die höhere Summe der
    Beitragsgrundlagen an die Stelle des Einkommens (nur für die verstorbene Person).
    @key 10008147/p264/abs5a -/
def mitAbs5a (einkommen beitragsgrundlagen : Nat) (seitEinemJahr : Bool) : Nat :=
  if seitEinemJahr then max einkommen beitragsgrundlagen else einkommen

/-- § 264 Abs 5b: Eine höhere Summe der Beitragsgrundlagen nach § 44 Abs 1 Z 10 tritt an die Stelle des Einkommens, für die
    Berechnungsgrundlagen nach Abs 3 oder 4 (nicht für die Schutzgrenze des Abs 6, RS0142701).
    @key 10008147/p264/abs5b -/
def mitAbs5b (einkommen beitragsgrundlagen44 : Nat) : Nat := max einkommen beitragsgrundlagen44

theorem asvg_einkommen_ersatz :
    mitAbs5a 100 200 true = 200 ∧ mitAbs5a 100 200 false = 100 ∧ mitAbs5a 300 200 true = 300 ∧
    mitAbs5b 100 200 = 200 ∧ mitAbs5b 300 200 = 300 := by decide

/-! ## § 264 Abs 6 und 6a -/

/-- Schutzbetrag je Monat in Cent nach dem Kalenderjahr (RIS-Anmerkung, 2027 aus BGBl. II Nr. 386/2026); der Grundbetrag des Gesetzes
    ist 1 671,20 €. `none` für nicht belegte Jahre.
    @key 10008147/p264/abs6/satz4 -/
def schutzbetrag : Nat → Option Nat
  | 2017 => some 192532
  | 2018 => some 195613
  | 2019 => some 199525
  | 2020 => some 203116
  | 2021 => some 206163
  | 2022 => some 209874
  | 2023 => some 222047
  | 2024 => some 243586
  | 2025 => some 254791
  | 2026 => some 261670
  | 2027 => some 270567
  | _ => none

theorem asvg_schutzbetrag_jahre :
    schutzbetrag 2016 = none ∧ schutzbetrag 2017 = some 192532 ∧ schutzbetrag 2026 = some 261670 ∧
    schutzbetrag 2027 = some 270567 ∧ schutzbetrag 2028 = none := by decide

theorem asvg_schutzbetrag_tabelle :
    schutzbetrag 2018 = some 195613 ∧ schutzbetrag 2019 = some 199525 ∧ schutzbetrag 2020 = some 203116 ∧
    schutzbetrag 2021 = some 206163 ∧ schutzbetrag 2022 = some 209874 ∧ schutzbetrag 2023 = some 222047 ∧
    schutzbetrag 2024 = some 243586 ∧ schutzbetrag 2025 = some 254791 := by decide

/-- § 264 Abs 6: erhöhter Hundertsatz. `pension`: die Bemessungspension ohne besonderen Steigerungsbetrag, `eigenes`: eigenes Einkommen
    der Witwe im Monat (Cent); `betrag`: Schutzbetrag des Jahres. Überschreitet die mit 60 bemessene Pension den Betrag, tritt sie an seine
    Stelle. Reicht es schon, bleibt der Satz; sonst höchstens 60.
    @key 10008147/p264/abs6/satz1
    @key 10008147/p264/abs6/satz2
    @key 10008147/p264/abs6/satz3 -/
def erhoehterSatz (pension eigenes betrag satz : Rat) : Rat :=
  let grenze := max betrag (pension * 60 / 100)
  if pension = 0 then satz
  else if eigenes + pension * satz / 100 < grenze then min 60 ((grenze - eigenes) * 100 / pension) else satz

theorem asvg_schutz_beispiele :
    erhoehterSatz 200000 100000 261670 40 = 60 ∧ erhoehterSatz 200000 200000 261670 (1 / 2) = (6167 / 200) ∧
    erhoehterSatz 200000 181670 261670 40 = 40 ∧ erhoehterSatz 200000 181669 261670 40 = (80001 / 2000) ∧
    erhoehterSatz 0 100000 261670 40 = 40 := by decide +kernel

/-- Die Erhöhung geht nie über 60 hinaus und senkt den Satz nicht (Beispiele); ohne Raum bleibt die Summe unter dem Betrag. -/
theorem asvg_schutz_hoechstens_sechzig :
    erhoehterSatz 100000 0 261670 40 = 60 ∧ (0 : Rat) + 100000 * erhoehterSatz 100000 0 261670 40 / 100 < 261670 := by
  decide +kernel

/-- Liegt die mit 60 bemessene Pension über dem Schutzbetrag, wird auf sie aufgefüllt. -/
theorem asvg_schutz_hohe_pension :
    erhoehterSatz 600000 10000 261670 40 = (175 / 3) ∧ erhoehterSatz 600000 120000 261670 40 = 40 := by decide +kernel

/-- § 264 Abs 6a: verminderter Hundertsatz. `grenze`: das 60fache der Höchstbeitragsgrundlage 2012 (Cent).
    @key 10008147/p264/abs6a/satz1
    @key 10008147/p264/abs6a/z1
    @key 10008147/p264/abs6a/z2
    @key 10008147/p264/abs6a/s1/satz1
    @key 10008147/p264/abs6a/s1/satz2 -/
def verminderterSatz (pension eigenes grenze satz : Rat) : Rat :=
  if pension = 0 then satz
  else if grenze < eigenes + pension * satz / 100 then max 0 ((grenze - eigenes) * 100 / pension) else satz

theorem asvg_obergrenze_beispiele :
    verminderterSatz 100000 800000 846000 40 = 40 ∧ verminderterSatz 100000 820000 846000 40 = 26 ∧
    verminderterSatz 100000 806000 846000 40 = 40 ∧ verminderterSatz 100000 806001 846000 40 = (39999 / 1000) ∧
    verminderterSatz 100000 900000 846000 40 = 0 ∧ verminderterSatz 0 900000 846000 40 = 40 := by decide +kernel

/-- Knapp über dem Betrag bleibt der Satz; knapp unter der Obergrenze nach Abs 6a auch. -/
theorem asvg_schutz_und_obergrenze_knapp :
    erhoehterSatz 200000 181700 261670 40 = 40 ∧ verminderterSatz 100000 805900 846000 40 = 40 := by decide +kernel

/-- § 264 Abs 6 und 6a nacheinander. -/
def satzNachAbs6 (pension eigenes betrag obergrenze satz : Rat) : Rat :=
  verminderterSatz pension eigenes obergrenze (erhoehterSatz pension eigenes betrag satz)

/-- § 264 Abs 1 Schlussteil, Abs 2 bis 6a: Witwenpension je Monat in Cent. `pension`: Bemessungspension ohne Kinderzuschüsse und ohne
    besonderen Steigerungsbetrag; `besonderer`: besonderer Steigerungsbetrag (60 vH kommen dazu); `eigenes`: Einkommen nach Abs 5 im Monat.
    `none`: vor der Fassung, Jahr ohne belegten Schutzbetrag, ohne bildbaren Anteil oder bei einer Abwandlung nach § 7 Z 2 bis 3a APG.
    `geburt`: der verstorbenen Person. Bei ab 1955 Geborenen ohne Pensionsanspruch ist `pension` nach §§ 5 und 6 APG zu berechnen.
    @key 10008147/p264/abs1/s1/satz1
    @key 10008147/p264/abs1/s1/satz2 -/
def witwenpension (tod geburt : Datum) (lage : ApgLage) (jahr : Nat) (pension besonderer eigenes obergrenze : Rat) (grundlageWitwe grundlageVerstorben : Rat) :
    Option Rat :=
  if tod.lt fassungAb || apgOffen geburt lage then none
  else (hundertsatz grundlageWitwe grundlageVerstorben).bind (fun s => (schutzbetrag jahr).map (fun b =>
    pension * satzNachAbs6 pension eigenes (b : Rat) obergrenze s / 100 + besonderer * 60 / 100))

theorem asvg_witwenpension_beispiele :
    witwenpension ⟨2026, 3, 1⟩ ⟨1960, 1, 1⟩ .ohneBesonderheit 2026 200000 0 300000 846000 300000 300000 = some 80000 ∧
    witwenpension ⟨2026, 3, 1⟩ ⟨1960, 1, 1⟩ .ohneBesonderheit 2026 200000 1000 300000 846000 300000 300000 = some 80600 ∧
    witwenpension ⟨2026, 3, 1⟩ ⟨1960, 1, 1⟩ .ohneBesonderheit 2026 200000 0 0 846000 0 300000 = some 120000 ∧
    witwenpension ⟨2026, 3, 1⟩ ⟨1960, 1, 1⟩ .ohneBesonderheit 2026 200000 0 160000 846000 160000 200000 = some 101670 ∧
    witwenpension ⟨2019, 3, 1⟩ ⟨1960, 1, 1⟩ .ohneBesonderheit 2026 200000 0 0 846000 0 300000 = none ∧
    witwenpension ⟨2026, 3, 1⟩ ⟨1960, 1, 1⟩ .ohneBesonderheit 2030 200000 0 0 846000 0 300000 = none ∧
    witwenpension ⟨2020, 1, 1⟩ ⟨1960, 1, 1⟩ .ohneBesonderheit 2027 200000 0 0 846000 1 0 = none := by decide +kernel

/-- § 7 Z 2 APG: Mit weiteren Monaten nach der Invaliditätspension rechnet das Modell ab Jahrgang 1955 nicht, davor schon. -/
theorem asvg_witwenpension_apg :
    witwenpension ⟨2026, 3, 1⟩ ⟨1954, 12, 31⟩ .weitereMonateNachInvaliditaetspension 2026 200000 0 0 846000 0 300000 = some 120000 ∧
    witwenpension ⟨2026, 3, 1⟩ ⟨1955, 1, 1⟩ .weitereMonateNachInvaliditaetspension 2026 200000 0 0 846000 0 300000 = none := by
  decide +kernel

/-! ## § 264 Abs 7, 7a, 7b: Beginn, Ende und Reihenfolge -/

/-- § 264 Abs 7 Satz 2 und 5 und Abs 7a Satz 1: Erhöhung und Verminderung beginnen mit dem Ersten des Monats, in dem die Voraussetzungen
    erfüllt sind; dasselbe gilt für ein geringeres Ausmaß der Erhöhung.
    @key 10008147/p264/abs7/satz5
    @key 10008147/p264/abs7/satz2
    @key 10008147/p264/abs7a/satz1 -/
def beginn (erfuellt : Datum) : Datum := ⟨erfuellt.jahr, erfuellt.monat, 1⟩

/-- § 264 Abs 7 Satz 4 und Abs 7a Satz 4: Sie enden mit dem Ablauf des Monats, in dem die Voraussetzungen weggefallen sind.
    @key 10008147/p264/abs7/satz4
    @key 10008147/p264/abs7a/satz4 -/
def endeMit (weggefallen : Datum) : Datum := Witwenpension258.monatsletzter weggefallen 0

theorem asvg_beginn_ende :
    beginn ⟨2026, 3, 17⟩ = ⟨2026, 3, 1⟩ ∧ endeMit ⟨2026, 2, 5⟩ = ⟨2026, 2, 28⟩ ∧ endeMit ⟨2028, 2, 5⟩ = ⟨2028, 2, 29⟩ := by decide

/-- Auf welchem Antrag die Feststellung beruht. -/
inductive Antragsart where
  | pensionsantrag
  | besondererAntrag
  deriving DecidableEq, Repr

/-- § 264 Abs 7 Satz 1 und 3, Abs 7a Satz 2: Die erste Feststellung erfolgt auf Grund des Pensionsantrags, eine spätere (weitere) Erhöhung
    nur auf besonderen Antrag. `spaeter`: Voraussetzungen erst später erfüllt.
    @key 10008147/p264/abs7/satz1
    @key 10008147/p264/abs7/satz3
    @key 10008147/p264/abs7a/satz2 -/
def antragFuerFeststellung (spaeter : Bool) : Antragsart := if spaeter then .besondererAntrag else .pensionsantrag

/-- § 264 Abs 7 Satz 6 und 7: Die Erhöhung endet spätestens mit dem Monat vor einer Anpassung nach § 108h und ist aus diesem Anlass neu
    festzustellen. `anpassungImJahr`: Kalenderjahr, zu dessen 1. Jänner angepasst wird.
    @key 10008147/p264/abs7/satz6
    @key 10008147/p264/abs7/satz7 -/
def laengstensBis (anpassungImJahr : Nat) : Datum := ⟨anpassungImJahr - 1, 12, 31⟩

theorem asvg_feststellung_antrag : antragFuerFeststellung false = .pensionsantrag ∧ antragFuerFeststellung true = .besondererAntrag ∧
    laengstensBis 2027 = ⟨2026, 12, 31⟩ := by decide

/-- § 264 Abs 7b Satz 1: Neben einem Versorgungsgenuss (Abs 5 Z 3 und 4) gebührt die Erhöhung zuerst zur höheren Leistung.
    @key 10008147/p264/abs7b/satz1 -/
def erhoehungZuerstBei (witwenpension versorgungsgenuss : Nat) : Nat := max witwenpension versorgungsgenuss

/-- § 264 Abs 7b Satz 2: Bei mehreren Witwenpensionen wird zuerst bei der niedrigeren vermindert.
    @key 10008147/p264/abs7b/satz2 -/
def verminderungZuerstBei (a b : Nat) : Nat := min a b

theorem asvg_reihenfolge :
    erhoehungZuerstBei 1000 2000 = 2000 ∧ erhoehungZuerstBei 3000 2000 = 3000 ∧ verminderungZuerstBei 1000 2000 = 1000 ∧
    verminderungZuerstBei 3000 2000 = 2000 := by decide

/-! ## § 264 Abs 8 bis 10: Deckel für Geschiedene -/

/-- § 264 Abs 10 Z 1 bis 3: Unterhaltsdeckel entfallen: Ausspruch nach § 61 Abs 3 EheG, Ehe mindestens 15 Jahre und entweder 40 Jahre bei
    Rechtskraft, seit dann erwerbsunfähig oder eine Waisenpension für ein Kind der geschiedenen Ehe (Hausgemeinschaft; bei Nachgeborenen ohne
    sie).
    @key 10008147/p264/abs10/satz1
    @key 10008147/p264/abs10/z1
    @key 10008147/p264/abs10/z2
    @key 10008147/p264/abs10/z3/satz1
    @key 10008147/p264/abs10/z3/satz2
    @key 10008147/p264/abs10/z3/lita
    @key 10008147/p264/abs10/z3/litb/satz1
    @key 10008147/p264/abs10/z3/litb/satz2 -/
def deckelEntfaellt (ausspruch61 : Bool) (ehejahre : Nat) (vierzigBeiRechtskraft erwerbsunfaehigSeitRechtskraft waisenKind
    hausgemeinschaft nachgeboren : Bool) : Bool :=
  ausspruch61 && decide (15 ≤ ehejahre) &&
    (vierzigBeiRechtskraft || erwerbsunfaehigSeitRechtskraft || (waisenKind && (hausgemeinschaft || nachgeboren)))

theorem asvg_deckel_entfall :
    deckelEntfaellt true 15 true false false false false = true ∧ deckelEntfaellt false 30 true true true true true = false ∧
    deckelEntfaellt true 14 true true true true true = false ∧ deckelEntfaellt true 15 false true false false false = true ∧
    deckelEntfaellt true 15 false false true true false = true ∧ deckelEntfaellt true 15 false false true false true = true ∧
    deckelEntfaellt true 15 false false true false false = false ∧ deckelEntfaellt true 15 false false false true true = false := by decide

/-- § 264 Abs 8 und 9: Höchstens der Unterhalt, vermindert um die Witwenrente nach § 215 Abs 3. `unterhalt`: bei lit a bis c der
    aufgewertete Anspruch, bei lit d der durchschnittlich geleistete Unterhalt (höchstens drei Jahre); eine Erhöhung, die beim Tod noch kein
    Jahr alt ist, ist darin nicht enthalten. Entfällt der Deckel (Abs 10), bleibt die Pension.
    @key 10008147/p264/abs8/satz1
    @key 10008147/p264/abs8/satz2
    @key 10008147/p264/abs9/satz1
    @key 10008147/p264/abs9/satz2 -/
def geschiedenenPension (pension unterhalt witwenrente : Nat) (deckelWeg : Bool) : Nat :=
  if deckelWeg then pension else min pension (unterhalt - witwenrente)

theorem asvg_geschiedene_deckel :
    geschiedenenPension 100000 60000 0 false = 60000 ∧ geschiedenenPension 100000 60000 5000 false = 55000 ∧
    geschiedenenPension 100000 60000 70000 false = 0 ∧ geschiedenenPension 100000 160000 0 false = 100000 ∧
    geschiedenenPension 100000 60000 0 true = 100000 := by decide

end AustrianLawLean.ASVG.Witwenpensionsausmass264
