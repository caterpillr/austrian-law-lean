import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.WertungSchnittstelle

/-!
# Abzüge vom Arbeitslohn vor dem Lohnsteuertarif und Nettolohnvereinbarung (§§ 62 und 62a EStG 1988)

Fassung: RIS, geltende Fassung seit 1. Jänner 2027, CC BY 4.0, EStG 1988 (Gesetzesnummer `10004570`): § 62 (`NOR40280836`; Vorfassung `NOR40274893`), § 62a (`NOR40190138`).

Seit 1. Jänner 2027 gilt § 62 in der Fassung `NOR40280836` (RIS, abgerufen am 15. Dezember 2026 mit Stichtag 1. Jänner 2027): Der
Text bis Z 11 ist gleich, dazu kommt als Z 12 „ein gemäß § 105a zustehender Aktivitätsfreibetrag, wenn der Steuerpflichtige erklärt, dass die
Voraussetzungen vorliegen und entsprechende Nachweise vorlegt“; Z 12 steht in `Aktivitaetsfreibetrag.lohnabzugCent`, die Rechenkette der Z 1 bis 11 bleibt gleich.

§ 62 zählt auf, was beim Steuerabzug vom Arbeitslohn **vor Anwendung des Lohnsteuertarifes** (`Lohnsteuertarif`) abzuziehen ist
(Z 1 bis 11); § 62a lässt in bestimmten Fällen einen Nettoarbeitslohn als vereinbart gelten. Die Freibeträge aus dem Bescheid
(Z 8, § 63) stehen in `Freibetragsbescheid`, die festen Steuersätze der sonstigen Bezüge (§ 67) in `Sonderzahlungen`. Die Pakete 1 und 2
(§§ 16, 18, 25, 35, 103, 105) liegen in anderen Worktrees und werden nur genannt.

Zitate:
* **§ 62 EStG 1988:**
  * § 62 Satz 1: „Beim Steuerabzug vom Arbeitslohn sind vor Anwendung des Lohnsteuertarifes (§ 66) vom Arbeitslohn abzuziehen:“
  * § 62 Z 1: „Der Pauschbetrag für Werbungskosten (§ 16 Abs. 3),“
  * § 62 Z 2: „der Pauschbetrag für Sonderausgaben (§ 18 Abs. 2),“
  * § 62 Z 3: „Pflichtbeiträge zu gesetzlichen Interessenvertretungen auf öffentlich-rechtlicher Grundlage, soweit sie nicht auf Bezüge entfallen, die mit einem festen Steuersatz im Sinne des § 67 zu versteuern sind, und vom Arbeitgeber einbehaltene Beiträge für die freiwillige Mitgliedschaft bei Berufsverbänden und Interessenvertretungen,“
  * § 62 Z 4: „vom Arbeitgeber einbehaltene Beiträge im Sinne des § 16 Abs. 1 Z 4, soweit sie nicht auf Bezüge entfallen, die mit einem festen Steuersatz im Sinne des § 67 zu versteuern sind,“
  * § 62 Z 5: „der entrichtete Wohnbauförderungsbeitrag im Sinne des § 16 Abs. 1 Z 5, soweit er nicht auf Bezüge entfällt, die mit einem festen Steuersatz im Sinne des § 67 zu versteuern sind,“
  * § 62 Z 6: „der sich gemäß § 16 Abs. 1 Z 6 ergebende Pauschbetrag und Kostenbeiträge gemäß § 16 Abs. 1 Z 6 lit. i sublit. aa,“
  * § 62 Z 7: „die Erstattung (Rückzahlung) von Arbeitslohn gemäß § 16 Abs. 2 zweiter Satz,“
  * § 62 Z 8: „Freibeträge auf Grund eines Freibetragsbescheides (§ 63),“
  * § 62 Z 9: „ein gemäß § 103 Abs. 1a gewährter Zuzugsfreibetrag,“
  * § 62 Z 10 Satz 1: „Freibeträge gemäß den §§ 35 und 105 von jenem Arbeitgeber, der Bezüge aus einer gesetzlichen Sozialversicherung oder Ruhegenussbezüge einer Gebietskörperschaft im Sinne des § 25 Abs. 1 Z 1, 3 oder 4 bei Vorliegen einer diesbezüglichen Bescheinigung auszahlt, sofern keine Mitteilung gemäß § 63 vorgelegt wurde.“
  * § 62 Z 10 Satz 2: „Hat der Steuerpflichtige keinen Anspruch auf den Alleinverdienerabsetzbetrag, sind die Freibeträge gemäß § 35 für den (Ehe-)Partner nur zu berücksichtigen, wenn der Steuerpflichtige erklärt, dass die Voraussetzungen im Sinne des § 35 Abs. 1 dritter Teilstrich vorliegen.“
  * § 62 Z 10 Satz 3: „Bei mehreren Pensions- oder Ruhegenussbezügen darf die Bescheinigung nur einer auszahlenden Stelle vorgelegt werden.“
  * § 62 Z 11: „Der Pauschbetrag für Werbungskosten gemäß § 17 Abs. 6 iVm § 1 Z 11 der Verordnung des Bundesministers für Finanzen über die Aufstellung von Durchschnittssätzen für Werbungskosten, BGBl. II Nr. 382/2001.“
* **§ 62a EStG 1988:**
  * § 62a Abs 1 Satz 1: „In folgenden Fällen gilt ein Nettoarbeitslohn als vereinbart:“
  * § 62a Abs 1 Z 1: „Der Arbeitgeber hat die Anmeldeverpflichtung des § 33 ASVG nicht erfüllt und die Lohnsteuer nicht vorschriftsmäßig einbehalten und abgeführt.“
  * § 62a Abs 1 Z 2: „Der Arbeitgeber hat den gezahlten Arbeitslohn (einschließlich sonstiger Bezüge und Vorteile im Sinne des § 25) nicht im Lohnkonto (§ 76) erfasst, die Lohnsteuer nicht oder nicht vollständig einbehalten und abgeführt, obwohl er weiß oder wissen musste, dass dies zu Unrecht unterblieben ist, und er kann eine Bruttolohnvereinbarung nicht nachweisen.“
  * § 62a Abs 1 Z 3: „Der Arbeitnehmer wird gemäß § 83 Abs. 3 unmittelbar als Steuerschuldner in Anspruch genommen.“
  * § 62a Abs 2 Satz 1: „Die Annahme einer Nettolohnvereinbarung gilt nicht,“
  * § 62a Abs 2 Strich 1: „wenn für die erhaltenen Bezüge die Meldepflichten gemäß den §§ 119 ff BAO oder § 18 GSVG erfüllt wurden“
  * § 62a Abs 2 Strich 2: „für geldwerte Vorteile gemäß § 15 Abs. 2.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 15. Dezember 2026, Justiz, mit Text, erste 10 Treffer: §§ 62 und 62a je „EStG 1988 §<Nr>“: 0 Treffer (heißt nur: unter dieser Zitierung ist
im RIS Justiz nichts verzeichnet). VwGH und VfGH: nicht abgefragt. Zur Zuordnung der Sozialversicherungsbeiträge auf laufende und sonstige Bezüge siehe
den Hinweis im Modul `Sonderzahlungen` (VwGH Ra 2024/15/0019, dort gelesen).

## Spannungen

Keine belegten Spannungen zwischen Wortlaut und Rechtsprechung (keine Rechtsprechung gefunden).

## Befunde

* **Feste Bezüge zählen nicht doppelt (`feste_bezuege_nicht_doppelt`):** Beiträge nach Z 3 bis 5 werden nur abgezogen, soweit sie nicht
  auf Bezüge mit festem Steuersatz entfallen; was auf diese entfällt, zieht § 67 Abs 12 ab. Beide Teile zusammen ergeben genau den
  Gesamtbeitrag.
* **Bei Z 3 trifft die Einschränkung nur die Pflichtbeiträge (Wortlautfrage):** „soweit sie nicht auf Bezüge entfallen, die mit einem festen
  Steuersatz im Sinne des § 67 zu versteuern sind, und vom Arbeitgeber einbehaltene Beiträge für die freiwillige Mitgliedschaft“: das
  Modell bezieht „sie“ auf die Pflichtbeiträge, die freiwilligen Beiträge werden ungekürzt abgezogen (`abzugZ3`). Die andere Lesart (die
  Kürzung auch bei den freiwilligen) ist nicht modelliert.
* **Der Partnerfreibetrag braucht Anspruch oder Erklärung (`z10_partner_ohne_anspruch`):** Ohne Anspruch auf den Alleinverdienerabsetzbetrag
  zählt der Freibetrag nach § 35 für den (Ehe-)Partner nur mit Erklärung.
* **Feststehend schlägt offen (`nettolohn_ausnahme_schlaegt_offen`):** Sind die Meldepflichten für die erhaltenen Bezüge erfüllt, gilt
  kein Nettoarbeitslohn, auch wenn die Wertung „weiß oder wissen musste“ (Z 2) offen ist.
* **Welche Posten sich auf das ganze Jahr beziehen** (§ 66 Abs 2 Satz 2), sagt weder § 62 noch § 66; das Modell weist die Posten nicht zu
  (Aufrufer).

**Annahmen:** Beträge in Cent. Die Pauschbeträge, Beiträge und Freibeträge sind Eingaben (ihre Höhe regeln §§ 16, 18, 35, 103, 105 und die
Verordnung BGBl. II Nr. 382/2001, nicht gelesen). Übersteigen die Abzüge den Arbeitslohn, schneidet das Modell die Bemessungsgrundlage bei null
ab; das Gesetz sagt dazu nichts (`bemessungsgrundlage`). § 62a Z 1 „nicht vorschriftsmäßig einbehalten und abgeführt“ ist eine Tatsache der Eingabe.

## Nicht modelliert

* Die Höhe der in Z 1, 2, 6, 9, 11 genannten Beträge (Verweise auf andere Bestimmungen).
* § 62a: Wie hoch der Bruttolohn bei einem Nettoarbeitslohn ist (Hochrechnung), nennt der Text nicht; das Modell sagt nur, ob die Fiktion gilt.

## Mutationstest

`tools/mutiere.py`: 44 Mutanten, 41 gültig, 38 getötet. Überlebende (3), äquivalent: `abzugZ4` und `abzugZ5` sind gleich gebaut (§ 62 Z 4 und Z 5 haben dieselbe Struktur: Abzug nur, soweit sie nicht auf Bezüge mit festem Steuersatz entfallen); ihre Vertauschung ändert kein Ergebnis.
`nettolohnZ3` hat keinen gültigen Mutanten (Typfehler bei jeder Änderung).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 62, 62a EStG 1988 (Abzugsposten, Nettolohnvereinbarung) | `nettolohn_monoton`, `nettolohn_ausnahme_schlaegt_offen`

namespace AustrianLawLean.EStG.LohnsteuerAbzugsposten

open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.WertungSchnittstelle

/-! ## § 62 Z 3 bis 5: Beiträge ohne die Teile auf feste Bezüge -/

/-- Der abziehbare Teil eines Beitrags (Z 3 Pflichtbeiträge, Z 4 und Z 5): der Gesamtbetrag, soweit er nicht auf Bezüge entfällt, die mit
    einem festen Steuersatz im Sinne des § 67 zu versteuern sind. Entfällt mehr als der Gesamtbetrag auf feste Bezüge (unmöglich), ist es null. -/
def ohneFesteBezuege (gesamtCent aufFesteBezuegeCent : Nat) : Nat := gesamtCent - aufFesteBezuegeCent

/-- Die abziehbaren Teile und der Teil auf feste Bezüge (Abzug nach § 67 Abs 12) ergeben zusammen den Gesamtbeitrag. -/
theorem feste_bezuege_nicht_doppelt (gesamt fest : Nat) (h : fest ≤ gesamt) :
    ohneFesteBezuege gesamt fest + fest = gesamt := by
  unfold ohneFesteBezuege
  omega

/-- Z 3: Pflichtbeiträge zu gesetzlichen Interessenvertretungen (ohne den Teil auf feste Bezüge) und vom Arbeitgeber einbehaltene Beiträge
    für die freiwillige Mitgliedschaft bei Berufsverbänden und Interessenvertretungen (ungekürzt, Wortlautfrage siehe Befunde).
    @key p62/z3 -/
def abzugZ3 (pflichtbeitraegeCent pflichtAufFesteBezuegeCent freiwilligeBeitraegeCent : Nat) : Nat :=
  ohneFesteBezuege pflichtbeitraegeCent pflichtAufFesteBezuegeCent + freiwilligeBeitraegeCent

/-- Z 4: Vom Arbeitgeber einbehaltene Beiträge im Sinne des § 16 Abs 1 Z 4, soweit sie nicht auf Bezüge mit festem Steuersatz entfallen.
    @key p62/z4 -/
def abzugZ4 (beitraegeCent aufFesteBezuegeCent : Nat) : Nat := ohneFesteBezuege beitraegeCent aufFesteBezuegeCent

/-- Z 5: Der entrichtete Wohnbauförderungsbeitrag im Sinne des § 16 Abs 1 Z 5, soweit er nicht auf Bezüge mit festem Steuersatz entfällt.
    @key p62/z5 -/
def abzugZ5 (beitragCent aufFesteBezuegeCent : Nat) : Nat := ohneFesteBezuege beitragCent aufFesteBezuegeCent

/-! ## § 62 Z 10: Freibeträge bei Pensions- und Ruhegenussbezügen -/

/-- Die Angaben für Z 10. -/
structure Z10Lage where
  /-- Der Arbeitgeber zahlt Bezüge aus einer gesetzlichen Sozialversicherung oder Ruhegenussbezüge einer Gebietskörperschaft im Sinne des
      § 25 Abs 1 Z 1, 3 oder 4. -/
  zahltBezugAusSozialversicherungOderRuhegenuss : Bool
  /-- Eine diesbezügliche Bescheinigung liegt vor. -/
  bescheinigungLiegtVor : Bool
  /-- Eine Mitteilung gemäß § 63 wurde vorgelegt. -/
  mitteilungParagraph63Vorgelegt : Bool
  /-- Freibetrag des Steuerpflichtigen nach § 35 in Cent. -/
  freibetragParagraph35Cent : Nat
  /-- Freibetrag nach § 105 in Cent. -/
  freibetragParagraph105Cent : Nat
  /-- Freibetrag nach § 35 für den (Ehe-)Partner in Cent. -/
  partnerFreibetragParagraph35Cent : Nat
  /-- Der Steuerpflichtige hat Anspruch auf den Alleinverdienerabsetzbetrag. -/
  anspruchAlleinverdienerabsetzbetrag : Bool
  /-- Der Steuerpflichtige erklärt, dass die Voraussetzungen des § 35 Abs 1 dritter Teilstrich vorliegen. -/
  erklaertVoraussetzungParagraph35 : Bool

/-- Z 10 Satz 2: Der Partnerfreibetrag nach § 35 zählt, wenn Anspruch auf den Alleinverdienerabsetzbetrag besteht oder die Erklärung vorliegt.
    @key p62/z10/satz2 -/
def partnerFreibetragZaehlt (l : Z10Lage) : Bool := l.anspruchAlleinverdienerabsetzbetrag || l.erklaertVoraussetzungParagraph35

/-- Z 10 Satz 1: Der Abzug der Freibeträge nach §§ 35 und 105 durch den Arbeitgeber, der die Bezüge auszahlt, bei vorliegender Bescheinigung
    und ohne vorgelegte Mitteilung nach § 63; der Partnerfreibetrag nach Satz 2. In allen anderen Fällen ist dieser Posten null.
    @key p62/z10/satz1 -/
def abzugZ10 (l : Z10Lage) : Nat :=
  if l.zahltBezugAusSozialversicherungOderRuhegenuss && l.bescheinigungLiegtVor && !l.mitteilungParagraph63Vorgelegt then
    l.freibetragParagraph35Cent + l.freibetragParagraph105Cent +
      (if partnerFreibetragZaehlt l then l.partnerFreibetragParagraph35Cent else 0)
  else 0

/-- Z 10 Satz 3: Bei mehreren Pensions- oder Ruhegenussbezügen darf die Bescheinigung nur einer auszahlenden Stelle vorgelegt werden.
    @key p62/z10/satz3 -/
def bescheinigungsvorlageZulaessig (anzahlStellenMitVorlage : Nat) : Bool := decide (anzahlStellenMitVorlage ≤ 1)

/-- Muster: Pensionsauszahlung mit Bescheinigung, keine Mitteilung, Freibeträge 100, 20 und Partnerfreibetrag 3 (Cent-Werte zur
    Unterscheidung), kein Anspruch auf den Alleinverdienerabsetzbetrag, keine Erklärung. -/
def musterZ10 : Z10Lage where
  zahltBezugAusSozialversicherungOderRuhegenuss := true
  bescheinigungLiegtVor := true
  mitteilungParagraph63Vorgelegt := false
  freibetragParagraph35Cent := 100
  freibetragParagraph105Cent := 20
  partnerFreibetragParagraph35Cent := 3
  anspruchAlleinverdienerabsetzbetrag := false
  erklaertVoraussetzungParagraph35 := false

/-- Der Partnerfreibetrag zählt nur mit Anspruch oder Erklärung. -/
theorem z10_partner_ohne_anspruch :
    abzugZ10 musterZ10 = 120 ∧ abzugZ10 { musterZ10 with anspruchAlleinverdienerabsetzbetrag := true } = 123 ∧
    abzugZ10 { musterZ10 with erklaertVoraussetzungParagraph35 := true } = 123 := by
  decide

/-- Ohne Bescheinigung, mit Mitteilung nach § 63 oder ohne die genannten Bezüge ist der Posten null. -/
theorem z10_voraussetzungen :
    abzugZ10 { musterZ10 with bescheinigungLiegtVor := false } = 0 ∧
    abzugZ10 { musterZ10 with mitteilungParagraph63Vorgelegt := true } = 0 ∧
    abzugZ10 { musterZ10 with zahltBezugAusSozialversicherungOderRuhegenuss := false } = 0 ∧
    bescheinigungsvorlageZulaessig 0 = true ∧ bescheinigungsvorlageZulaessig 1 = true ∧ bescheinigungsvorlageZulaessig 2 = false := by
  decide

/-! ## § 62: Die Summe der Abzüge -/

/-- Alle Eingaben zu § 62 Z 1 bis 11 in Cent. -/
structure Abzuege where
  /-- Z 1: Pauschbetrag für Werbungskosten (§ 16 Abs 3). -/
  werbungskostenPauschbetragCent : Nat
  /-- Z 2: Pauschbetrag für Sonderausgaben (§ 18 Abs 2). -/
  sonderausgabenPauschbetragCent : Nat
  /-- Z 3: Pflichtbeiträge zu gesetzlichen Interessenvertretungen. -/
  pflichtbeitraegeCent : Nat
  /-- Z 3: Davon auf Bezüge mit festem Steuersatz entfallend. -/
  pflichtAufFesteBezuegeCent : Nat
  /-- Z 3: Freiwillige Beiträge, vom Arbeitgeber einbehalten. -/
  freiwilligeBeitraegeCent : Nat
  /-- Z 4: Beiträge im Sinne des § 16 Abs 1 Z 4. -/
  beitraegeZ4Cent : Nat
  /-- Z 4: Davon auf Bezüge mit festem Steuersatz entfallend. -/
  z4AufFesteBezuegeCent : Nat
  /-- Z 5: Wohnbauförderungsbeitrag. -/
  wohnbaufoerderungCent : Nat
  /-- Z 5: Davon auf Bezüge mit festem Steuersatz entfallend. -/
  z5AufFesteBezuegeCent : Nat
  /-- Z 6: Pauschbetrag nach § 16 Abs 1 Z 6 und Kostenbeiträge nach lit i sublit aa. -/
  z6Cent : Nat
  /-- Z 7: Erstattung (Rückzahlung) von Arbeitslohn nach § 16 Abs 2 zweiter Satz. -/
  rueckzahlungCent : Nat
  /-- Z 8: Freibeträge aus einem Freibetragsbescheid (§ 63). -/
  freibetragsbescheidCent : Nat
  /-- Z 9: Zuzugsfreibetrag nach § 103 Abs 1a. -/
  zuzugsfreibetragCent : Nat
  /-- Z 10: Die Lage zu den Freibeträgen bei Pensions- und Ruhegenussbezügen. -/
  z10 : Z10Lage
  /-- Z 11: Pauschbetrag für Werbungskosten aus der Verordnung BGBl. II Nr. 382/2001. -/
  z11Cent : Nat

/-- Die Summe aller Abzüge vor Anwendung des Lohnsteuertarifs: Z 1 bis 11.
    @key p62/t1/satz1
    @key p62/z1
    @key p62/z2
    @key p62/z6
    @key p62/z7
    @key p62/z8
    @key p62/z9
    @key p62/z11 -/
def abzugssumme (a : Abzuege) : Nat :=
  a.werbungskostenPauschbetragCent + a.sonderausgabenPauschbetragCent +
  abzugZ3 a.pflichtbeitraegeCent a.pflichtAufFesteBezuegeCent a.freiwilligeBeitraegeCent +
  abzugZ4 a.beitraegeZ4Cent a.z4AufFesteBezuegeCent + abzugZ5 a.wohnbaufoerderungCent a.z5AufFesteBezuegeCent +
  a.z6Cent + a.rueckzahlungCent + a.freibetragsbescheidCent + a.zuzugsfreibetragCent + abzugZ10 a.z10 + a.z11Cent

/-- Der Arbeitslohn eines Zeitraums nach den Abzügen (null, wenn die Abzüge den Lohn übersteigen; Annahme). **Nur für Zeiträume, in denen alle Abzüge auf den Zeitraum bezogen sind:** Nach § 66 Abs 2 Satz 2 sind auf das ganze Jahr
    bezogene Beträge erst nach der Hochrechnung abzuziehen; sie gehören in `Lohnsteuertarif.lohnsteuerCent` (Parameter `jahresbetraegeCent`), nicht hierher. Wer diese Summe als `arbeitslohnCent` in `lohnsteuerCent` einsetzt und jahresbezogene Posten darin hat, rechnet um den Hochrechnungsfaktor falsch. -/
def bemessungsgrundlage (arbeitslohnCent : Nat) (a : Abzuege) : Nat := arbeitslohnCent - abzugssumme a

/-- Muster mit Zweierpotenzen, damit jede Vertauschung der Posten auffällt: Z 1 = 1, Z 2 = 2, Z 3 = 4 + 8 (Pflicht 5 abzüglich 1 fest, freiwillig 8),
    Z 4 = 16 (17 abzüglich 1), Z 5 = 32 (35 abzüglich 3), Z 6 = 64, Z 7 = 128, Z 8 = 256, Z 9 = 512, Z 10 = 120, Z 11 = 1024. -/
def musterAbzuege : Abzuege where
  werbungskostenPauschbetragCent := 1
  sonderausgabenPauschbetragCent := 2
  pflichtbeitraegeCent := 5
  pflichtAufFesteBezuegeCent := 1
  freiwilligeBeitraegeCent := 8
  beitraegeZ4Cent := 17
  z4AufFesteBezuegeCent := 1
  wohnbaufoerderungCent := 35
  z5AufFesteBezuegeCent := 3
  z6Cent := 64
  rueckzahlungCent := 128
  freibetragsbescheidCent := 256
  zuzugsfreibetragCent := 512
  z10 := musterZ10
  z11Cent := 1024

/-- Die Summe: 1 + 2 + 12 + 16 + 32 + 64 + 128 + 256 + 512 + 120 + 1024 = 2167. -/
theorem abzugssumme_muster : abzugssumme musterAbzuege = 2167 := by
  decide

/-- Jeder Posten wirkt: Erhöht man ihn um eins, steigt die Summe um eins (Ausnahmen: der Anteil auf feste Bezüge senkt sie). -/
theorem jeder_posten_wirkt :
    abzugssumme { musterAbzuege with werbungskostenPauschbetragCent := 2 } = 2168 ∧
    abzugssumme { musterAbzuege with sonderausgabenPauschbetragCent := 3 } = 2168 ∧
    abzugssumme { musterAbzuege with pflichtbeitraegeCent := 6 } = 2168 ∧
    abzugssumme { musterAbzuege with pflichtAufFesteBezuegeCent := 2 } = 2166 ∧
    abzugssumme { musterAbzuege with freiwilligeBeitraegeCent := 9 } = 2168 ∧
    abzugssumme { musterAbzuege with beitraegeZ4Cent := 18 } = 2168 ∧
    abzugssumme { musterAbzuege with z4AufFesteBezuegeCent := 2 } = 2166 ∧
    abzugssumme { musterAbzuege with wohnbaufoerderungCent := 36 } = 2168 ∧
    abzugssumme { musterAbzuege with z5AufFesteBezuegeCent := 4 } = 2166 ∧
    abzugssumme { musterAbzuege with z6Cent := 65 } = 2168 ∧
    abzugssumme { musterAbzuege with rueckzahlungCent := 129 } = 2168 ∧
    abzugssumme { musterAbzuege with freibetragsbescheidCent := 257 } = 2168 ∧
    abzugssumme { musterAbzuege with zuzugsfreibetragCent := 513 } = 2168 ∧
    abzugssumme { musterAbzuege with z11Cent := 1025 } = 2168 := by
  decide

/-- Die Bemessungsgrundlage: Arbeitslohn 3 000 Cent minus 2 167 ergibt 833; bei Abzügen über dem Lohn null. -/
theorem bemessung_beispiele :
    bemessungsgrundlage 3000 musterAbzuege = 833 ∧ bemessungsgrundlage 2167 musterAbzuege = 0 ∧
    bemessungsgrundlage 2166 musterAbzuege = 0 ∧ bemessungsgrundlage 2168 musterAbzuege = 1 := by
  decide

/-- Die Bemessungsgrundlage übersteigt nie den Arbeitslohn. -/
theorem bemessung_hoechstens (lohn : Nat) (a : Abzuege) : bemessungsgrundlage lohn a ≤ lohn := by
  unfold bemessungsgrundlage
  omega

/-! ## § 62a: Nettoarbeitslohn -/

/-- Die Angaben zu § 62a. -/
structure Nettolohnlage where
  /-- Z 1: Der Arbeitgeber hat die Anmeldeverpflichtung des § 33 ASVG nicht erfüllt. -/
  anmeldungNichtErfuellt : Bool
  /-- Z 1: Er hat die Lohnsteuer nicht vorschriftsmäßig einbehalten und abgeführt. -/
  lohnsteuerNichtVorschriftsmaessig : Bool
  /-- Z 2: Der Arbeitgeber hat den gezahlten Arbeitslohn (einschließlich sonstiger Bezüge und Vorteile) nicht im Lohnkonto (§ 76) erfasst. -/
  nichtImLohnkonto : Bool
  /-- Z 2: Er hat die Lohnsteuer nicht oder nicht vollständig einbehalten und abgeführt. -/
  lohnsteuerNichtOderUnvollstaendig : Bool
  /-- Z 2: Er weiß oder muss wissen, dass dies zu Unrecht unterblieben ist (Wertung). -/
  weissOderMussteWissen : Wertung
  /-- Z 2: Er kann eine Bruttolohnvereinbarung nachweisen. -/
  bruttolohnvereinbarungNachweisbar : Bool
  /-- Z 3: Der Arbeitnehmer wird gemäß § 83 Abs 3 unmittelbar als Steuerschuldner in Anspruch genommen. -/
  unmittelbarSteuerschuldnerParagraph83 : Bool
  /-- Abs 2 Strich 1: Für die erhaltenen Bezüge wurden die Meldepflichten nach §§ 119 ff BAO oder § 18 GSVG erfüllt. -/
  meldepflichtenErfuellt : Bool
  /-- Abs 2 Strich 2: Es handelt sich um geldwerte Vorteile gemäß § 15 Abs 2. -/
  geldwerterVorteilParagraph15Abs2 : Bool

/-- Z 1: Anmeldung nicht erfüllt und Lohnsteuer nicht vorschriftsmäßig einbehalten und abgeführt (beides). -/
def nettolohnZ1 (l : Nettolohnlage) : Wertung := Wertung.ofBool (l.anmeldungNichtErfuellt && l.lohnsteuerNichtVorschriftsmaessig)

/-- Z 2: Nicht im Lohnkonto erfasst, Lohnsteuer nicht (voll) einbehalten, weiß oder muss wissen, und keine nachweisbare Bruttolohnvereinbarung. -/
def nettolohnZ2 (l : Nettolohnlage) : Wertung :=
  Wertung.und (Wertung.ofBool l.nichtImLohnkonto) (Wertung.und (Wertung.ofBool l.lohnsteuerNichtOderUnvollstaendig)
    (Wertung.und l.weissOderMussteWissen (Wertung.ofBool (!l.bruttolohnvereinbarungNachweisbar))))

/-- Z 3: Der Arbeitnehmer wird unmittelbar als Steuerschuldner in Anspruch genommen. -/
def nettolohnZ3 (l : Nettolohnlage) : Wertung := Wertung.ofBool l.unmittelbarSteuerschuldnerParagraph83

/-- § 62a Abs 2: Die Annahme einer Nettolohnvereinbarung gilt nicht, wenn für die erhaltenen Bezüge die Meldepflichten erfüllt wurden
    (Strich 1) oder für geldwerte Vorteile gemäß § 15 Abs 2 (Strich 2).
    @key p62a/abs2/satz1
    @key p62a/abs2/strich1
    @key p62a/abs2/strich2 -/
def nettolohnAusnahme (l : Nettolohnlage) : Bool := l.meldepflichtenErfuellt || l.geldwerterVorteilParagraph15Abs2

/-- § 62a Abs 1: Ein Nettoarbeitslohn gilt als vereinbart, wenn Z 1, Z 2 oder Z 3 zutrifft und keine Ausnahme nach Abs 2 besteht. Eine
    feststehende Ausnahme geht der offenen Wertung der Z 2 vor.
    @key p62a/abs1/satz1
    @key p62a/abs1/z1
    @key p62a/abs1/z2
    @key p62a/abs1/z3 -/
def nettolohnGilt (l : Nettolohnlage) : Wertung :=
  Wertung.und (Wertung.oder (nettolohnZ1 l) (Wertung.oder (nettolohnZ2 l) (nettolohnZ3 l))) (Wertung.nicht (Wertung.ofBool (nettolohnAusnahme l)))

/-- Muster: Z 1 trifft zu, sonst nichts. -/
def musterNettolohn : Nettolohnlage where
  anmeldungNichtErfuellt := true
  lohnsteuerNichtVorschriftsmaessig := true
  nichtImLohnkonto := false
  lohnsteuerNichtOderUnvollstaendig := false
  weissOderMussteWissen := .nein
  bruttolohnvereinbarungNachweisbar := false
  unmittelbarSteuerschuldnerParagraph83 := false
  meldepflichtenErfuellt := false
  geldwerterVorteilParagraph15Abs2 := false

/-- Jeder der drei Fälle begründet die Fiktion für sich; beide Teile der Z 1 sind nötig; die Ausnahmen heben sie auf. -/
theorem nettolohn_faelle :
    nettolohnGilt musterNettolohn = .ja ∧
    nettolohnGilt { musterNettolohn with lohnsteuerNichtVorschriftsmaessig := false } = .nein ∧
    nettolohnGilt { musterNettolohn with anmeldungNichtErfuellt := false } = .nein ∧
    nettolohnGilt { musterNettolohn with anmeldungNichtErfuellt := false, unmittelbarSteuerschuldnerParagraph83 := true } = .ja ∧
    nettolohnGilt { musterNettolohn with meldepflichtenErfuellt := true } = .nein ∧
    nettolohnGilt { musterNettolohn with geldwerterVorteilParagraph15Abs2 := true } = .nein := by
  decide

/-- Z 2 mit allen Teilen: Nur wenn alle zutreffen (und keine Bruttolohnvereinbarung nachweisbar ist), gilt die Fiktion; fehlt ein Teil, nicht. -/
theorem nettolohn_z2 :
    let z2 : Nettolohnlage := { musterNettolohn with anmeldungNichtErfuellt := false, nichtImLohnkonto := true, lohnsteuerNichtOderUnvollstaendig := true, weissOderMussteWissen := .ja }
    nettolohnGilt z2 = .ja ∧ nettolohnGilt { z2 with nichtImLohnkonto := false } = .nein ∧
    nettolohnGilt { z2 with lohnsteuerNichtOderUnvollstaendig := false } = .nein ∧
    nettolohnGilt { z2 with weissOderMussteWissen := .nein } = .nein ∧
    nettolohnGilt { z2 with weissOderMussteWissen := .offen } = .offen ∧
    nettolohnGilt { z2 with bruttolohnvereinbarungNachweisbar := true } = .nein := by
  decide

/-- Feststehend schlägt offen: Mit erfüllten Meldepflichten gilt keine Fiktion, auch wenn „weiß oder muss wissen“ offen ist. -/
theorem nettolohn_ausnahme_schlaegt_offen :
    nettolohnGilt { musterNettolohn with anmeldungNichtErfuellt := false, nichtImLohnkonto := true, lohnsteuerNichtOderUnvollstaendig := true, weissOderMussteWissen := .offen, meldepflichtenErfuellt := true } = .nein := by
  decide

/-- **Monotonie:** Entscheidet man „weiß oder muss wissen“, ändert das ein entschiedenes Ergebnis nicht. -/
theorem nettolohn_monoton (l : Nettolohnlage) :
    Monoton (fun w : Wertung => nettolohnGilt { l with weissOderMussteWissen := w }) := by
  intro w w' h
  have h' : Wertung.Verfeinert w w' := h
  have hz2 : Wertung.Verfeinert (nettolohnZ2 { l with weissOderMussteWissen := w }) (nettolohnZ2 { l with weissOderMussteWissen := w' }) :=
    Wertung.und_mono (Wertung.verfeinert_refl _) (Wertung.und_mono (Wertung.verfeinert_refl _)
      (Wertung.und_mono h' (Wertung.verfeinert_refl _)))
  exact Wertung.und_mono (Wertung.oder_mono (Wertung.verfeinert_refl _) (Wertung.oder_mono hz2 (Wertung.verfeinert_refl _)))
    (Wertung.verfeinert_refl _)

end AustrianLawLean.EStG.LohnsteuerAbzugsposten
