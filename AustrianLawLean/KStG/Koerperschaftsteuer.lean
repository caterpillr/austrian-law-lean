import AustrianLawLean.GmbHG.Gruendung

/-!
# Körperschaftsteuer: Steuerpflicht, Einkommen, Steuersatz, Mindeststeuer (§§ 1, 7, 22, 24 KStG 1988)

Fassung: RIS, geltende Fassung am 4. Dezember 2026. KStG 1988 § 1 (`NOR40254333`), § 7
(`NOR40254334`; ab 1. Jänner 2027 `NOR40282424`, die Umsatzschwelle für Betriebe gewerblicher Art in Abs 3 steigt von 700 000 auf
1 000 000 Euro (§ 26c Z 104: erstmals Veranlagung 2027, auch die Umsätze 2025 und 2026 zählen; `NOR40282426`), hier nicht gerechnet), § 22 (`NOR40269396`), § 24 (`NOR40269397`).
Ab 1. Jänner 2028 gilt § 24 in der Fassung `NOR40279876` (BGBl. I Nr. 62/2026; § 26c Z 102 lit a und c, `NOR40282426`):
Der hier zitierte Abs 4 ist unverändert; neu sind Abs 2a (der Steuerabzug gilt unter einer Bedingung nicht als
abgegolten) und in Abs 7 Z 1 die Abzugsteuer von 7,75 % statt 7,5 %, beides nicht modelliert.

Zitate:
* **§ 1 Abs 1 und Abs 2 KStG:** „Körperschaftsteuerpflichtig sind nur Körperschaften.“ „Unbeschränkt
  steuerpflichtig sind Körperschaften, die im Inland ihre Geschäftsleitung oder ihren Sitz (§ 27 der
  Bundesabgabenordnung) haben. Als Körperschaften gelten: 1. Inländische juristische Personen des
  privaten Rechts und diesen vergleichbare ausländische Rechtsgebilde.“ „Die unbeschränkte
  Steuerpflicht erstreckt sich auf alle in- und ausländischen Einkünfte im Sinne des § 2 des
  Einkommensteuergesetzes 1988.“
* **§ 7 Abs 1 KStG:** „Der Körperschaftsteuer ist das Einkommen zugrunde zu legen, das der
  unbeschränkt Steuerpflichtige innerhalb eines Kalenderjahres bezogen hat.“
* **§ 7 Abs 2 Satz 1 KStG:** „Einkommen ist der Gesamtbetrag der Einkünfte aus den im § 2 Abs. 3 des
  Einkommensteuergesetzes 1988 aufgezählten Einkunftsarten nach Ausgleich mit Verlusten, die sich aus
  den einzelnen Einkunftsarten ergeben, und nach Abzug der Sonderausgaben (§ 8 Abs. 4) und des
  Freibetrages für begünstigte Zwecke (§ 23).“
* **§ 7 Abs 3 Satz 1 KStG:** „Bei Steuerpflichtigen, die auf Grund der Rechtsform nach
  unternehmensrechtlichen Vorschriften zur Rechnungslegung verpflichtet sind, […] sind alle Einkünfte
  (§ 2 Abs. 3 des Einkommensteuergesetzes 1988) den Einkünften aus Gewerbebetrieb (§ 23 Z 1 des
  Einkommensteuergesetzes 1988) zuzurechnen.“
* **§ 22 Abs 1 KStG:** „Die Körperschaftsteuer vom Einkommen (§ 7 Abs. 2) oder vom Gesamtbetrag der
  Einkünfte beschränkt Steuerpflichtiger im Sinne des § 21 beträgt für das Kalenderjahr 2023 24% und
  für die Kalenderjahre ab 2024 23%.“
* **§ 24 Abs 4 Z 1 KStG:** „Für unbeschränkt steuerpflichtige inländische Kapitalgesellschaften und
  diesen vergleichbaren unbeschränkt steuerpflichtigen ausländischen Körperschaften gilt Folgendes: 1.
  Es ist für jedes volle Kalendervierteljahr des Bestehens der unbeschränkten Steuerpflicht eine
  Mindeststeuer in Höhe von 5% eines Viertels der gesetzlichen Mindesthöhe des Grund- oder
  Stammkapitals (§ 7 des Aktiengesetzes 1965, § 6 des GmbH-Gesetzes und Art. 4 der Verordnung (EG) Nr.
  2157/2001 über das Statut der Europäischen Gesellschaft (SE), ABl. Nr. L 294 vom 10.11.2001 S. 1) zu
  entrichten.“
* **§ 24 Abs 4 Z 2 KStG:** „Abweichend von Z 1 beträgt die Mindeststeuer für unbeschränkt
  steuerpflichtige Kreditinstitute und Versicherungsunternehmen in der Rechtsform einer
  Kapitalgesellschaft für jedes volle Kalendervierteljahr 1 363 Euro.“
* **§ 24 Abs 4 Z 4 KStG:** „Die Mindeststeuer ist in dem Umfang, in dem sie die tatsächliche
  Körperschaftsteuerschuld übersteigt, wie eine Vorauszahlung im Sinne des § 45 des
  Einkommensteuergesetzes 1988 anzurechnen. Die Anrechnung ist mit jenem Betrag begrenzt, mit dem die
  im Veranlagungsjahr oder in den folgenden Veranlagungszeiträumen entstehende tatsächliche
  Körperschaftsteuerschuld den sich aus den Z 1 und 2 für diesen Veranlagungszeitraum ergebenden
  Betrag übersteigt.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

**Verwaltungspraxis (Richtlinie, kein Gesetz):** KStR 2013 Rz 399, 1514, 1563 und 1567 (BMF-Findok, Fassung 9 ab 31. 1. 2025, GZ 2025-0.080.711; Abschnitte 3.3.1, 28.1, 29.2.2.3.1 und 29.2.2.5.1, Kapitelfassung jeweils ab 5. 11. 2021; abgerufen am 14. 12. 2026; Register-Ids `bmf-findok/kstr-2013/rz-399`, `bmf-findok/kstr-2013/rz-1514`, `bmf-findok/kstr-2013/rz-1563` und `bmf-findok/kstr-2013/rz-1567`; Quelle: Bundesministerium für Finanzen, Findok):
* **KStR 2013 Rz 399:** „Bei Körperschaften, die auf Grund ihrer Rechtsform nach unternehmensrechtlichen Vorschriften zur Rechnungslegung verpflichtet sind […], sind gemäß § 7 Abs. 3 KStG 1988 alle Einkünfte im Sinne des EStG 1988 den Einkünften aus dem Gewerbebetrieb zuzurechnen. Dies gilt unabhängig davon, ob die Körperschaften operativ oder nur vermögensverwaltend tätig sind.“ Verhältnis zum modellierten Gesetz (§ 7 Abs 3 KStG 1988): **deckt** die Zurechnung aller Einkünfte zum Gewerbebetrieb (die Aufzählung der Rechtsformen aus der Kapitelfassung 2021 nennt die erst 2024 geschaffene FlexKapG noch nicht).
* **KStR 2013 Rz 1514:** „Der Grundsatz der Einfachbesteuerung der von Körperschaften erzielten Gewinne wird dadurch erreicht, dass das KStG 1988 in der ersten Ebene die Besteuerung des Einkommens der Körperschaft selbst mit einem fixen Steuersatz von 25% unabhängig davon erfasst, ob der Gewinn ausgeschüttet oder thesauriert wird.“ Verhältnis zum modellierten Gesetz (§ 22 Abs 1 KStG 1988, `NOR40269396`): **weicht ab** (überholte Kapitelfassung vom 5. 11. 2021) — das geltende Gesetz setzt den Steuersatz für 2023 auf 24 % und ab 2024 auf 23 % fest (ab 2028 Staffel 23 % / 24 % über 1 000 000 Euro, `NOR40279875`).
* **KStR 2013 Rz 1563:** „In § 24 Abs. 4 Z 3 KStG 1988 ist ein ermäßigter Mindestkörperschaftsteuersatz für nach dem 30.6.2013 neu gegründete Gesellschaften mit beschränkter Haftung vorgesehen. Für die ersten fünf Jahre ab Eintritt in die unbeschränkte Steuerpflicht beträgt die Mindestkörperschaftsteuer 500 Euro, also pro volles Kalendervierteljahr 125 Euro. Für die folgenden fünf Jahre beträgt die Mindestkörperschaftsteuer 1.000 Euro, also pro volles Kalendervierteljahr 250 Euro.“ Verhältnis zum modellierten Gesetz (§ 24 Abs 4 KStG 1988, `NOR40269397`): **weicht ab** (überholte Kapitelfassung vom 5. 11. 2021) — § 24 Abs 4 Z 3 KStG 1988 wurde durch BGBl. I Nr. 200/2023 aufgehoben; nach dem geltenden § 24 Abs 4 Z 1 gilt der Betrag von 125 Euro je vollem Kalendervierteljahr (500 Euro jährlich) einheitlich für alle GmbH unabhängig vom Gründungsjahr.
* **KStR 2013 Rz 1567:** „Die Mindestkörperschaftsteuer ist zeitlich unbegrenzt auf die tatsächliche Körperschaftsteuer späterer Jahre wie eine Vorauszahlung im Sinne des § 45 EStG 1988 anzurechnen.“ Und: „Die Anrechnung ist auch im Anrechnungsjahr selbst begrenzt und darf nur insoweit erfolgen, als im Anrechnungsjahr eine die Mindestkörperschaftsteuer übersteigende Körperschaftsteuer anfällt.“ Verhältnis zum modellierten Gesetz (§ 24 Abs 4 Z 4 KStG 1988): **deckt** die unbefristete Vortrags- und Anrechnungsmechanik (die Rechenbeispiele in Rz 1567 verwenden mangels Aktualisierung allerdings noch 1 750 Euro Mindeststeuer und 25 % Tarifsteuer).

## Rechtsprechung

Abfrage: `ris.py judikatur "KStG 1988 §24 Abs4" --gericht Vwgh` (26 Treffer, die ersten zehn
gesehen) und `"KStG 1988 §22"`.
* VwGH 22.4.2022, Ro 2021/13/0015, ECLI:AT:VWGH:2022:RO2021130015.J03: »Der VwGH teil die
  Rechtsansicht, wonach die bisher noch nicht verrechneten Mindeststeuern iSd § 24 Abs. 4 KStG 1988 im
  Zuge einer dem UmgrStG 1991 unterliegenden Verschmelzung auf den Rechtsnachfolger übergehen.« (Das
  Modell kennt den Vortrag der Mindeststeuer; Umgründungen sind nicht modelliert.)
* VwGH 20.10.2016, Ro 2014/13/0007, ECLI:AT:VWGH:2016:RO2014130007.J01: Vorauszahlungen beruhen auf
  § 24 Abs 3 KStG iVm § 45 EStG; bei der Berechnung gilt die Mindeststeuer nach § 24 Abs 4 Z 1 und 3.

## Befunde

* **Auch im Verlustjahr gibt es eine Steuer (`verlustjahr_zahlt_mindeststeuer`):** Ist das Einkommen
  null oder negativ, beträgt die Körperschaftsteuer null, die GmbH zahlt aber trotzdem die Mindeststeuer
  von 125 Euro je Kalendervierteljahr, das sind 500 Euro im Jahr.
* **Mindeststeuer ist ein Vorschuss, keine Zusatzsteuer (`zahlung_plus_vortrag`):** Was in einem Jahr
  über die tatsächliche Körperschaftsteuer hinaus gezahlt wird, kommt in den Vortrag und wird in
  späteren Jahren angerechnet, soweit die tatsächliche Steuer die Mindeststeuer übersteigt. Über die
  Jahre zahlt die GmbH so nie mehr als die tatsächliche Steuer plus offenen Vortrag.
* **Nie weniger als die Mindeststeuer (`zahlung_mindestens_mindeststeuer`).**
* **Der Grundsatz ist ab 2024 gleich 23 % (`satz_ab_2024`)**, 2023 waren es 24 %. **Ab dem
  Veranlagungsjahr 2028 (BGBl. I Nr. 62/2026) gilt das nur noch bis 1 000 000 Euro Einkommen**, für
  Einkommensteile darüber 24 % (`satzObere`, `steuerJahr`); diese Fassung (`NOR40279875`) ist am
  6. Dezember 2026 noch nicht in Kraft. **Vereinfachung:** Das Gesetz knüpft nicht an das Veranlagungsjahr an,
  sondern an den Beginn des Wirtschaftsjahres (§ 26c Z 102 lit a: Wirtschaftsjahre, die nach dem 31. Dezember
  2027 beginnen); das Modell setzt die Staffel beim Jahr `jahr ≥ 2028` an. Gegenbeispiel: Ein abweichendes
  Wirtschaftsjahr vom 1. 7. 2027 bis 30. 6. 2028 wird beim Kalenderjahr 2028 erfasst (§ 2 Abs 5 EStG), beginnt aber
  vor dem 1. 1. 2028; für es gilt noch der Satz von 23 % ohne Staffel, `steuerJahr 2028` rechnet die Staffel.

**Annahmen:** Beträge in Cent, Steuer auf volle Cent abgerundet (das Gesetz nennt hier keine Rundung;
der Bescheid rundet nach § 39 Abs 3 EStG auf volle Euro, nicht modelliert). Das Einkommen ist eine
ganze Zahl; ein Verlust ist negativ. Das Verlustjahr bringt keinen Verlustvortrag (§ 8 Abs 4 KStG
nicht modelliert). Das GmbH-Mindeststammkapital ist das aus `GmbHG.Gruendung`.

## Nicht modelliert

* Beschränkte Steuerpflicht (§ 1 Abs 3, § 21), Befreiungen (§ 5), Betriebe gewerblicher Art (§ 2),
  Privatstiftungen (§ 22 Abs 2: 27,5 % ab 2026, § 24 Abs 5), der Zuschlag nach § 22 Abs 3 (25 % von
  Beträgen, deren Empfänger nicht genannt werden), Gruppenbesteuerung (§ 9), Beteiligungserträge
  (§ 10), Verlustvortrag, die Ermittlung des Einkommens selbst (hier eine Eingabe), Vorauszahlungen im
  Einzelnen, Vierteljahre bei Gründung und Rechtsformwechsel (Anzahl der vollen Vierteljahre ist ein
  Parameter), Umgründungen.
* Die Mindeststeuer für Kreditinstitute und Versicherungen steht als Konstante (`mindestKredit`),
  ohne Satz.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 1, 7, 22, 24 KStG 1988, VwGH Ro 2021/13/0015 | `verlustjahr_zahlt_mindeststeuer`, `zahlung_plus_vortrag`, `zahlung_mindestens_mindeststeuer`

namespace AustrianLawLean.KStG.Koerperschaftsteuer

/-! ## Steuerpflicht (§ 1) -/

/-- Die Merkmale einer Körperschaft für § 1 Abs 2. -/
structure Koerperschaft where
  /-- § 1 Abs 2 Z 1: eine inländische juristische Person des privaten Rechts (etwa GmbH, AG,
      Verein). -/
  juristischePersonPrivat : Bool
  /-- § 1 Abs 2: Geschäftsleitung oder Sitz im Inland (§ 27 BAO). -/
  inlandSitzOderLeitung : Bool
  deriving DecidableEq, Repr

/-- Art der Steuerpflicht. Was das Modell nicht einordnet, ist nicht „steuerfrei“, sondern
    `nichtGeklaert` bzw. `beschraenktNichtModelliert`. -/
inductive Pflicht where
  /-- § 1 Abs 2: unbeschränkt, alle in- und ausländischen Einkünfte. -/
  | unbeschraenkt
  /-- § 1 Abs 3 Z 1: Sitz und Geschäftsleitung im Ausland; nicht modelliert (Inlandseinkünfte
      nach § 21). -/
  | beschraenktNichtModelliert
  /-- Keine juristische Person des privaten Rechts: andere Körperschaftsarten (§ 1 Abs 2 Z 2 und 3)
      sind nicht modelliert. -/
  | nichtGeklaert
  deriving DecidableEq, Repr

/-- § 1 Abs 2 und 3: Art der Steuerpflicht einer Körperschaft. -/
def pflicht (k : Koerperschaft) : Pflicht :=
  if k.juristischePersonPrivat then
    if k.inlandSitzOderLeitung then .unbeschraenkt else .beschraenktNichtModelliert
  else .nichtGeklaert

/-! ## Einkommen (§ 7) -/

/-- § 7 Abs 2 Satz 1: Einkommen ist der Gesamtbetrag der Einkünfte nach Verlustausgleich und nach
    Abzug von Sonderausgaben und Freibetrag. Hier: Einkünfte minus Abzüge, in Cent, ein Verlust ist
    negativ. -/
def einkommen (einkuenfte abzuege : Int) : Int := einkuenfte - abzuege

/-! ## Steuersatz (§ 22) -/

/-- § 22 Abs 1 Satz 1: der Grundsatz in Prozent. 2023: 24 %, ab 2024: 23 %. Für frühere Jahre gibt das
    Modell `none` (nicht modelliert). Für Wirtschaftsjahre, die nach dem 31. Dezember 2027 beginnen,
    gilt dieser Satz nur noch bis 1 000 000 Euro Einkommen (`satzObere`, BGBl. I Nr. 62/2026). -/
def satz (jahr : Nat) : Option Nat :=
  if jahr = 2023 then some 24 else if 2024 ≤ jahr then some 23 else none

/-- § 22 Abs 1 Satz 2 idF BGBl. I Nr. 62/2026 (Wirtschaftsjahre, die nach dem 31. Dezember 2027 beginnen;
    vereinfacht als Jahr ab 2028 angesetzt, abweichende Wirtschaftsjahre nicht modelliert): Für Einkommensteile
    über 1 000 000 Euro erhöht sich der Satz auf 24 %. Vorher gibt es nur den Grundsatz. -/
def satzObere (jahr : Nat) : Option Nat :=
  if 2028 ≤ jahr then some 24 else satz jahr

/-- Die Grenze des Grundsatzes ab 2028: 1 000 000 Euro, in Cent. -/
def obergrenze : Nat := 100000000

/-- Die Körperschaftsteuer in Cent im Jahr `jahr` mit der Staffel ab 2028 (23 % bis 1 000 000 Euro,
    darüber 24 %); `none` für Jahre vor 2023. Ein negatives Einkommen ergibt null. -/
def steuerJahr (jahr : Nat) (einkommen : Int) : Option Nat :=
  match satz jahr, satzObere jahr with
  | some a, some b =>
      some ((min einkommen.toNat obergrenze) * a / 100 + (einkommen.toNat - obergrenze) * b / 100)
  | _, _ => none

/-- Ab 2028 sind bei 2 000 000 Euro Einkommen 470 000 Euro Steuer fällig (230 000 Euro auf die ersten
    Millionen, 240 000 Euro auf die zweite), 2027 waren es 460 000 Euro. -/
example : steuerJahr 2028 200000000 = some 47000000 ∧ steuerJahr 2027 200000000 = some 46000000 := by
  decide

/-- § 22 Abs 1: die Körperschaftsteuer in Cent bei einem Satz von `s` Prozent. Ein negatives oder
    verschwindendes Einkommen ergibt keine Steuer. -/
def steuer (s : Nat) (einkommen : Int) : Nat := (einkommen.toNat * s) / 100

/-! ## Mindeststeuer (§ 24 Abs 4) -/

/-- § 24 Abs 4 Z 1: Mindeststeuer je volles Kalendervierteljahr in Cent: 5 % eines Viertels des
    gesetzlichen Mindeststammkapitals (§ 6 GmbHG: 10 000 Euro, in Cent). -/
def mindeststeuerViertel : Nat := GmbHG.Gruendung.mindestStammkapital / 4 * 5 / 100

/-- § 24 Abs 4 Z 2: Mindeststeuer je volles Vierteljahr für Kreditinstitute und
    Versicherungsunternehmen (1 363 Euro, in Cent). -/
def mindestKredit : Nat := 136300

/-- Die Mindeststeuer für `n` volle Kalendervierteljahre des Bestehens der unbeschränkten
    Steuerpflicht. -/
def mindeststeuer (n : Nat) : Nat := n * mindeststeuerViertel

/-- Eine GmbH mit dem Mindeststammkapital zahlt je Vierteljahr 125 Euro, im vollen Jahr 500 Euro. -/
example : mindeststeuerViertel = 12500 ∧ mindeststeuer 4 = 50000 := by decide

/-! ## Jahresabrechnung mit Anrechnung (§ 24 Abs 4 Z 4) -/

/-- Ergebnis eines Jahres: Zahlung in diesem Jahr und Vortrag der noch nicht angerechneten
    Mindeststeuer. -/
structure Jahr where
  /-- Gezahlte Körperschaftsteuer (inklusive Mindeststeuer) nach Anrechnung, in Cent. -/
  zahlung : Nat
  /-- Noch anrechenbarer Vortrag am Jahresende, in Cent. -/
  vortrag : Nat
  deriving DecidableEq, Repr

/-- § 24 Abs 4 Z 4: Anrechnung. `ist` ist die tatsächliche Körperschaftsteuer, `mind` die
    Mindeststeuer, `vor` der Vortrag. Angerechnet wird höchstens der Betrag, um den `ist` die
    Mindeststeuer übersteigt, und höchstens der Vortrag. Die Zahlung ist das Größere von `ist` und
    `mind`, abzüglich der Anrechnung; was die Mindeststeuer über `ist` hinaus kostet, geht in den
    Vortrag. -/
def abrechnung (ist mind vor : Nat) : Jahr where
  zahlung := max ist mind - min vor (ist - mind)
  vortrag := vor - min vor (ist - mind) + (mind - ist)

/-- Das Verlustjahr: Die tatsächliche Körperschaftsteuer ist null, es bleibt die Mindeststeuer,
    gleichgültig, wie hoch der Vortrag ist. -/
theorem verlustjahr_zahlt_mindeststeuer (mind vor : Nat) :
    (abrechnung 0 mind vor).zahlung = mind := by
  unfold abrechnung; simp

/-- Die Zahlung ist nie niedriger als die Mindeststeuer. -/
theorem zahlung_mindestens_mindeststeuer (ist mind vor : Nat) :
    mind ≤ (abrechnung ist mind vor).zahlung := by
  unfold abrechnung; simp only; omega

/-- Erhaltung: Zahlung plus bisheriger Vortrag sind die tatsächliche Steuer plus der neue Vortrag.
    Die Mindeststeuer ist also nur ein Vorschuss: Aus ihr entsteht keine zusätzliche Belastung, die
    nicht als Vortrag wieder anrechenbar wäre. -/
theorem zahlung_plus_vortrag (ist mind vor : Nat) :
    (abrechnung ist mind vor).zahlung + vor = ist + (abrechnung ist mind vor).vortrag := by
  unfold abrechnung; simp only; omega

/-- Der Satz ist ab 2024 gleich 23 %. -/
theorem satz_ab_2024 (jahr : Nat) (h : 2024 ≤ jahr) : satz jahr = some 23 := by
  have h1 : jahr ≠ 2023 := by omega
  simp [satz, h1, h]

/-! ## Beispiele -/

/-- Eine GmbH mit Sitz in Wien ist unbeschränkt steuerpflichtig; mit Sitz und Geschäftsleitung im
    Ausland gilt § 1 Abs 3 Z 1 (nicht modelliert); ein Nicht-Rechtsträger ist offen. -/
example : pflicht ⟨true, true⟩ = .unbeschraenkt ∧ pflicht ⟨true, false⟩ = .beschraenktNichtModelliert ∧
    pflicht ⟨false, true⟩ = .nichtGeklaert := by decide

example : satz 2023 = some 24 ∧ satz 2026 = some 23 ∧ satz 2022 = none := by decide

/-- 100 000 Euro Einkommen im Jahr 2026: 23 000 Euro Körperschaftsteuer. Verlust: null. -/
example : steuer 23 (einkommen 10000000 0) = 2300000 ∧ steuer 23 (einkommen 0 500000) = 0 := by
  decide

/-- Gewinnjahr nach Verlustjahr: Mindeststeuer 500 Euro, tatsächliche Steuer 3 000 Euro, Vortrag
    von 500 Euro: 500 Euro werden angerechnet, es sind 2 500 Euro zu zahlen. -/
example : abrechnung 300000 50000 50000 = ⟨250000, 0⟩ := by decide

/-- Verlustjahr, Vortrag 0: 500 Euro zahlen, 500 Euro Vortrag. -/
example : abrechnung 0 50000 0 = ⟨50000, 50000⟩ := by decide

/-- Die Anrechnung ist auf den Betrag über der Mindeststeuer begrenzt: Steuer 600 Euro, Mindeststeuer
    500 Euro, Vortrag 1 000 Euro: angerechnet werden nur 100 Euro; zu zahlen sind 500 Euro. -/
example : abrechnung 60000 50000 100000 = ⟨50000, 90000⟩ := by decide

end AustrianLawLean.KStG.Koerperschaftsteuer
