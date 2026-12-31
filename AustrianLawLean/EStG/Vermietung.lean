import AustrianLawLean.KStG.Koerperschaftsteuer

/-!
# Einkünfte aus Vermietung und Gebäude-AfA (EStG § 28, § 16 Abs 1 Z 8, § 8 Abs 1 und 1a)

Fassung: RIS, geltende Fassung am 30. Dezember 2026. EStG 1988 § 28 (`NOR40261067`), § 16
(`NOR40282686`), § 8 (`NOR40225594`), § 124b (`NOR40282710`); KStG 1988 § 7 (`NOR40254334`; ab 1. Jänner 2027 `NOR40282424`).
Zitate ohne Änderungsvermerk wurden am 4. Dezember 2026 gelesen, damals: § 16 `NOR40274823`, § 124b `NOR40280839`.

Zitate:
* **§ 28 Abs 1 Z 1 EStG:** „Folgende Einkünfte sind, soweit sie nicht zu den Einkünften im Sinne des
  § 2 Abs. 3 Z 1 bis 5 gehören, Einkünfte aus Vermietung und Verpachtung: 1. Einkünfte aus der
  Vermietung und Verpachtung von unbeweglichem Vermögen und von Rechten, die den Vorschriften des
  bürgerlichen Rechts über Grundstücke unterliegen.“
* **§ 28 Abs 2 EStG** (gekürzt): „Bei Gebäuden, die Wohnzwecken dienen, gilt hinsichtlich der
  Instandsetzungsaufwendungen folgendes: […] – Soweit Instandsetzungsaufwendungen nicht durch
  steuerfreie Subventionen gedeckt sind, sind sie gleichmäßig auf fünfzehn Jahre verteilt
  abzusetzen. […] Bei Übertragung des Gebäudes auf eine andere Person gilt Folgendes: – Bei
  entgeltlicher Übertragung können ab dem der Übertragung folgenden Kalenderjahr restliche
  Fünfzehntelbeträge nicht mehr abgezogen werden. – Bei unentgeltlicher Übertragung können ab dem der
  Übertragung folgenden Kalenderjahr restliche Fünfzehntelbeträge vom Rechtsnachfolger fortgesetzt
  werden.“
* **§ 16 Abs 1 Z 8 lit b, d und e EStG:** „Gehört ein abnutzbares Wirtschaftsgut (insbesondere
  Gebäude) nicht zu einem Betriebsvermögen, gilt für die Bemessung der Absetzung für Abnutzung oder
  Substanzverringerung Folgendes: […] b) Wird ein Wirtschaftsgut unentgeltlich erworben, ist die
  Absetzung für Abnutzung des Rechtsvorgängers fortzusetzen. […] d) Bei Gebäuden, die der Erzielung
  von Einkünften aus Vermietung und Verpachtung dienen, können ohne Nachweis der Nutzungsdauer
  jährlich 1,5% der Bemessungsgrundlage (lit. a bis c) als Absetzung für Abnutzung geltend gemacht
  werden. Ohne Nachweis eines anderen Aufteilungsverhältnisses sind von den Anschaffungskosten eines
  bebauten Grundstückes 40% als Anteil des Grund und Bodens auszuscheiden. Dies gilt nicht, wenn die
  tatsächlichen Verhältnisse offenkundig erheblich davon abweichen. […] e) Im Jahr der erstmaligen
  Berücksichtigung der Absetzung für Abnutzung beträgt diese abweichend von lit. d höchstens das
  Dreifache und im darauffolgenden Jahr höchstens das Zweifache des Prozentsatzes gemäß lit. d. § 7
  Abs. 2 ist nicht anzuwenden.“
* **§ 8 Abs 1 und 1a EStG:** „Von den Anschaffungs- oder Herstellungskosten der Gebäude beträgt die
  Absetzung für Abnutzung ohne Nachweis der Nutzungsdauer bis zu 2,5%. Davon abweichend beträgt bei
  für Wohnzwecke überlassenen Gebäuden die Absetzung für Abnutzung ohne Nachweis der Nutzungsdauer
  bis zu 1,5%.“ und „Im Jahr der erstmaligen Berücksichtigung der Absetzung für Abnutzung beträgt
  diese abweichend von Abs. 1 höchstens das Dreifache und im darauffolgenden Jahr höchstens das
  Zweifache des jeweiligen Prozentsatzes gemäß Abs. 1.“
* **§ 124b Z 357 EStG:** „§ 8 Abs. 1a und § 16 Abs. 1 Z 8 lit. e, jeweils in der Fassung BGBl. I Nr.
  96/2020, sind erstmalig auf nach dem 30. Juni 2020 angeschaffte oder hergestellte Gebäude
  anzuwenden.“
* **§ 7 Abs 3 Satz 1 KStG:** „Bei Steuerpflichtigen, die auf Grund der Rechtsform nach
  unternehmensrechtlichen Vorschriften zur Rechnungslegung verpflichtet sind, […] sind alle Einkünfte
  (§ 2 Abs. 3 des Einkommensteuergesetzes 1988) den Einkünften aus Gewerbebetrieb (§ 23 Z 1 des
  Einkommensteuergesetzes 1988) zuzurechnen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

**Verwaltungspraxis (Richtlinie, kein Gesetz):**
* **EStR 2000 Rz 6443a** (BMF-Findok, Fassung 24 ab 21. 4. 2026, GZ 2026-0.265.879; Abschnitt 21.2.3.1, Kapitelfassung ab 21. 4. 2026; abgerufen am 14. 12. 2026; Register-Id `bmf-findok/estr-2000/rz-6443a`; Quelle: Bundesministerium für Finanzen, Findok): „Im Jahr, in dem die AfA erstmalig zu berücksichtigen ist, beträgt die AfA von den Anschaffungs- oder Herstellungskosten höchstens das Dreifache des jeweiligen Prozentsatzes des § 16 Abs. 1 Z 8 lit. d EStG 1988 (4,5%), im darauffolgenden Jahr höchstens das Zweifache (3%).“ Und: „Auch im darauffolgenden Jahr kann der AfA-Satz grundsätzlich frei gewählt werden, dieser darf jedoch nicht höher sein als der AfA-Satz im Jahr der erstmaligen Geltendmachung der AfA und nicht niedriger als der einfache AfA-Satz.“ Verhältnis zum modellierten Gesetz (§ 16 Abs 1 Z 8 lit e EStG 1988, `NOR40274823`): **deckt** die Obergrenzen von 4,5 % und 3 % für nach dem 30. Juni 2020 angeschaffte oder fertiggestellte Gebäude, ist aber beim Wahlrecht im zweiten Jahr **enger** als der reine Gesetzeswortlaut, der nur die Höchstgrenze („höchstens das Zweifache“) und keine Bindung an den im ersten Jahr gewählten niedrigeren Satz nennt.
* **LRL 2012 Rz 58, 77 und 90a** (BMF-Findok, Fassung 4 ab 24. 6. 2025, GZ 2025-0.445.567; Abschnitte 3.8, 4.4.1, Kapitelfassung ab 1. 1. 2012, und 4.5.2, Kapitelfassung ab 24. 6. 2025; abgerufen am 14. 12. 2026; Register-Ids `bmf-findok/lrl-2012/rz-58`, `bmf-findok/lrl-2012/rz-77` und `bmf-findok/lrl-2012/rz-90a`; Quelle: Bundesministerium für Finanzen, Findok):
  * **LRL 2012 Rz 58:** „Unter § 2 Abs. 3 LVO fällt jede (unmittelbare oder mittelbare) Überlassung von Gebäuden, die nicht unter § 1 Abs. 2 Z 3 LVO fällt“. Verhältnis zum Gesetz (§ 28 Abs 1 Z 1 EStG 1988 iVm § 2 Abs 3 LVO, `NOR40261130`): **ergänzt** die Abgrenzung zur großen Vermietung (und wendet § 2 Abs 3 LVO analog auf unbebauten Grund und Boden an); Liebhaberei ist im Modul nicht modelliert (`offen`).
  * **LRL 2012 Rz 77:** „Die Einordnung unter § 1 Abs. 2 Z 3 LVO erfolgt ausschließlich nach der Art des Wohnraumes. Die Anzahl der bewirtschafteten Objekte ist unmaßgeblich“. Verhältnis zum Gesetz (§ 1 Abs 2 Z 3 LVO, `NOR40261129`): **ergänzt** die Einordnung von Eigenheimen und Eigentumswohnungen (kleine Vermietung); im Modul nicht modelliert (`offen`).
  * **LRL 2012 Rz 90a:** „Beginnt die Betätigung iSd § 1 Abs. 2 Z 3 LVO nach dem 31.12.2023, oder fallen ab diesem Zeitpunkt bei späterem Betätigungsbeginn erstmalig Aufwendungen an, beträgt der absehbare Zeitraum 25 Jahre ab dem Beginn der entgeltlichen Überlassung bzw. 28 Jahre ab dem erstmaligen Anfallen der Aufwendungen (§ 8 Abs. 4 LVO idF BGBl. II Nr. 89/2024).“ Und: „Das Ausmaß des absehbaren Zeitraumes errechnet sich stichtagsbezogen.“ Verhältnis zum Gesetz (§ 2 Abs 4 und § 8 Abs 4 LVO, `NOR40261130`, `NOR40261133`): **deckt** die ab 1. Jänner 2024 verlängerten Zeiträume (25 bzw. 28 Jahre) und **ergänzt** um die stichtagsbezogene Berechnung; im Modul nicht modelliert (`offen`).

## Rechtsprechung

Abfrage: `ris.py judikatur "EStG 1988 §28" --gericht Vwgh` (435 Treffer, die ersten zehn gesehen).
* **VwGH 2. 3. 2026, Ra 2024/15/0085** (ECLI:AT:VWGH:2026:RA2024150085.L03, Stammrechtssatz zu Ro 2020/15/0017): »Bei Gebäuden, die der Vermietung dienen, wird die AfA aber nicht erst ab der
  tatsächlichen Überlassung an Mieter angesetzt, sondern schon ab der in der Vermietungsabsicht
  erfolgten Bereitstellung des Gebäudes, […]«. Das Modell setzt das in `afaBeginnMoeglich` um.

## Befunde

* **Ein Zinshaus wird ohne Nachweis mit 1,5 Prozent abgeschrieben (`afa_drei_jahre`):** Bei einem
  Gebäudeanteil von 540 000 Euro sind es im ersten Jahr höchstens 24 300 Euro (das Dreifache,
  4,5 Prozent), im zweiten höchstens 16 200 Euro (3 Prozent) und ab dem dritten Jahr höchstens
  8 100 Euro (1,5 Prozent). Das sind Höchstbeträge, die Absetzung darf auch niedriger sein.
* **Die AfA steigt nie (`afa_steigt_nie`):** Vom ersten Jahr an ist der Höchstbetrag im folgenden Jahr
  nie höher, bei sonst gleichen Angaben (das Dreifache, dann das Zweifache, dann der Normalsatz; in den
  ersten drei Jahren sinkt er also, danach bleibt er gleich). Bei einem vor dem 1. Juli 2020
  angeschafften Gebäude gibt es keine Dreifach- und Zweifachregel (`afa_altbestand`).
* **Wohnzweck bedeutet weniger (`wohnzweck_nie_mehr_als_sonst`):** Im Betriebsvermögen ist der
  Prozentsatz bei Gebäuden, die Wohnzwecken überlassen werden, nie höher als sonst (1,5 statt
  2,5 Prozent).
* **Eine GmbH hat keine Einkünfte aus Vermietung (`gmbh_gewerbebetrieb`):** Weil die GmbH nach
  unternehmensrechtlichen Vorschriften zur Rechnungslegung verpflichtet ist, sind alle ihre Einkünfte
  Einkünfte aus Gewerbebetrieb; § 28 EStG gilt für die Vermietung durch die GmbH nicht, die AfA richtet
  sich nach § 8 EStG, nicht nach § 16.
* **Unentgeltlich erworben, AfA des Vorgängers (`unentgeltlich_setzt_fort`):** Wer ein Gebäude
  geschenkt bekommt, setzt die Bemessung des Rechtsvorgängers fort, die eigenen (nicht anfallenden)
  Anschaffungskosten ändern nichts.

**Annahmen:** (1) Beträge in Cent, Prozentsätze in Promille (1,5 Prozent = 15), abgerundet. (2) Die
Aufteilung 40 : 60 gilt, wenn kein anderes Verhältnis nachgewiesen ist; der Grundanteil wird
abgerundet. (3) Die Dreifach- und Zweifachregel gilt nur für Gebäude, die nach dem 30. Juni 2020
angeschafft oder hergestellt wurden (§ 124b Z 357); das ist der Parameter `neuregel` von `jahresFaktor`
und `afaHoechstbetrag` (`false`: immer der einfache Normalsatz). (4) Ob ein Gebäude „für Wohnzwecke
überlassen“ wird (bei gemischt genutzten Gebäuden), ist Eingabe.

## Nicht modelliert

* Die Einnahmen und Werbungskosten im Einzelnen (§§ 15, 16 EStG), die Zehntelregel für Mietrechtsgesetz
  und Denkmalschutz (§ 28 Abs 3 und 4), Zuwendungen aus öffentlichen Mitteln (Abs 6).
* Die Halbjahresregel (§ 7 Abs 2), sie ist hier ausgeschlossen (§ 8 Abs 1a Satz 2); die tatsächliche
  Nutzungsdauer bei Nachweis; Absetzungen für außergewöhnliche Abnutzung (§ 8 Abs 4).
* Liebhaberei bei der Vermietung (LiebhabereiV, VwGH Ra 2024/13/0076), Verlustausgleich und
  Verlustvortrag, der Tarif (siehe `EStG.Tarif`) und die Körperschaftsteuer (siehe
  `KStG.Koerperschaftsteuer`).
* Die Besteuerung einer Privatstiftung (§ 13 Abs 3 und § 22 Abs 2 KStG).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 28, § 16 Abs 1 Z 8, § 8 Abs 1 und 1a EStG, § 7 Abs 3 KStG, VwGH Ra 2024/15/0085 | `afa_drei_jahre`, `afa_steigt_nie`, `afa_altbestand`, `gmbh_gewerbebetrieb`, `unentgeltlich_setzt_fort`

namespace AustrianLawLean.EStG.Vermietung

/-! ## Einkunftsart -/

/-- Die Einkunftsart einer Vermietung. `nichtGeklaert` heißt: das Modell ordnet nicht ein (etwa die
    Vermietung im Betriebsvermögen einer natürlichen Person oder Vermietung beweglicher Sachen). -/
inductive Einkunftsart where
  /-- § 28 Abs 1 Z 1: Vermietung und Verpachtung von unbeweglichem Vermögen. -/
  | vermietungVerpachtung
  /-- § 7 Abs 3 KStG iVm § 23 Z 1 EStG: Einkünfte aus Gewerbebetrieb. -/
  | gewerbebetrieb
  /-- Vom Modell nicht eingeordnet. -/
  | nichtGeklaert
  deriving DecidableEq, Repr

/-- Einkunftsart der Vermietung eines Grundstücks. Eine Körperschaft, die nach ihrer Rechtsform zur
    Rechnungslegung verpflichtet ist (GmbH), hat nach § 7 Abs 3 KStG nur Einkünfte aus Gewerbebetrieb.
    Eine natürliche Person im Privatvermögen hat Einkünfte nach § 28 Abs 1 Z 1 EStG, im
    Betriebsvermögen hängt es vom Betrieb ab (`nichtGeklaert`). -/
def einkunftsart (rechnungslegungspflichtigeKoerperschaft betriebsvermoegen : Bool) : Einkunftsart :=
  if rechnungslegungspflichtigeKoerperschaft then .gewerbebetrieb
  else if betriebsvermoegen then .nichtGeklaert
  else .vermietungVerpachtung

/-- § 2 Abs 4 Z 2 EStG: Überschuss der Einnahmen über die Werbungskosten, in Cent (negativ bei
    Verlust). -/
def ueberschuss (einnahmen werbungskosten : Nat) : Int := (einnahmen : Int) - werbungskosten

/-! ## Absetzung für Abnutzung bei Gebäuden -/

/-- Wo das Gebäude steht: im Privatvermögen (§ 16 Abs 1 Z 8) oder im Betriebsvermögen (§ 8 Abs 1);
    bei Letzterem, ob es Wohnzwecken überlassen wird. -/
inductive Bestand where
  /-- Gebäude im Privatvermögen, das der Vermietung dient (§ 16 Abs 1 Z 8 lit d). -/
  | privatvermoegen
  /-- Gebäude im Betriebsvermögen; `true`: für Wohnzwecke überlassen (§ 8 Abs 1 Satz 2). -/
  | betriebsvermoegen (wohnzwecke : Bool)
  deriving DecidableEq, Repr

/-- Der Normalsatz in Promille: 15 (1,5 Prozent) im Privatvermögen (§ 16 Abs 1 Z 8 lit d) und bei
    Wohnzwecken im Betriebsvermögen (§ 8 Abs 1 Satz 2), sonst 25 (2,5 Prozent, § 8 Abs 1 Satz 1). -/
def normalsatz : Bestand → Nat
  | .privatvermoegen => 15
  | .betriebsvermoegen true => 15
  | .betriebsvermoegen false => 25

/-- § 16 Abs 1 Z 8 lit e und § 8 Abs 1a: Im ersten Jahr der AfA höchstens das Dreifache, im zweiten das
    Zweifache, danach das Einfache des Normalsatzes (`n` zählt die Jahre ab 1). `neuregel` ist
    `true` für nach dem 30. Juni 2020 angeschaffte oder hergestellte Gebäude (§ 124b Z 357); sonst
    gilt immer das Einfache. -/
def jahresFaktor (neuregel : Bool) (n : Nat) : Nat :=
  if neuregel then (if n = 1 then 3 else if n = 2 then 2 else 1) else 1

/-- Höchstbetrag der AfA (Cent) im `n`-ten Jahr (`n ≥ 1`) bei der Bemessungsgrundlage `basis`, ohne
    Nachweis der Nutzungsdauer; `neuregel` wie bei `jahresFaktor`. -/
def afaHoechstbetrag (neuregel : Bool) (b : Bestand) (basis n : Nat) : Nat :=
  basis * (normalsatz b * jahresFaktor neuregel n) / 1000

/-- § 16 Abs 1 Z 8 lit d Satz 2: Ohne Nachweis sind 40 Prozent der Anschaffungskosten des bebauten
    Grundstücks als Grund und Boden auszuscheiden; das ist der Gebäudeanteil (Cent). -/
def gebaeudeanteil (anschaffungskosten : Nat) : Nat :=
  anschaffungskosten - anschaffungskosten * 40 / 100

/-- § 16 Abs 1 Z 8 lit a und b: Bemessungsgrundlage. Entgeltlich erworben: die eigenen Anschaffungs-
    kosten (des Gebäudes); unentgeltlich erworben: die Bemessungsgrundlage des Rechtsvorgängers. -/
def basisBeiErwerb (entgeltlich : Bool) (eigeneAnschaffungskosten vorgaengerBasis : Nat) : Nat :=
  if entgeltlich then eigeneAnschaffungskosten else vorgaengerBasis

/-- Rechtsprechung (VwGH Ra 2024/15/0085): Die AfA kann ab der in Vermietungsabsicht erfolgten
    Bereitstellung des Gebäudes angesetzt werden, nicht erst ab der Überlassung an den Mieter. -/
def afaBeginnMoeglich (bereitgestelltInVermietungsabsicht tatsaechlichVermietet : Bool) : Bool :=
  bereitgestelltInVermietungsabsicht || tatsaechlichVermietet

/-! ## Verteilung von Instandsetzungsaufwendungen (§ 28 Abs 2) -/

/-- Eine Übertragung des Gebäudes. -/
inductive Uebertragung where
  | entgeltlich
  | unentgeltlich
  deriving DecidableEq, Repr

/-- § 28 Abs 2: Jährlicher Fünfzehntelbetrag (Cent) für Instandsetzungsaufwendungen bei
    Wohngebäuden, soweit nicht durch steuerfreie Subventionen gedeckt. -/
def fuenfzehntel (aufwand : Nat) : Nat := aufwand / 15

/-- § 28 Abs 2 letzte Sätze: Können restliche Fünfzehntelbeträge nach der Übertragung (ab dem
    folgenden Kalenderjahr) vom Rechtsnachfolger fortgesetzt werden? Bei entgeltlicher Übertragung
    nicht, bei unentgeltlicher ja. -/
def restFortsetzbar : Uebertragung → Bool
  | .entgeltlich => false
  | .unentgeltlich => true

/-! ## Sätze -/

/-- Befund: Die GmbH hat Einkünfte aus Gewerbebetrieb, die natürliche Person im Privatvermögen aus
    Vermietung und Verpachtung, im Betriebsvermögen bleibt es offen. -/
theorem gmbh_gewerbebetrieb :
    einkunftsart true false = .gewerbebetrieb ∧ einkunftsart true true = .gewerbebetrieb ∧
    einkunftsart false false = .vermietungVerpachtung ∧ einkunftsart false true = .nichtGeklaert := by
  decide

/-- Hilfssatz: Vom ersten Jahr an steigt der Faktor nie (3, 2, 1, 1, …; er sinkt anfangs). -/
theorem jahresFaktor_steigt_nie (neuregel : Bool) (n : Nat) (h : 1 ≤ n) :
    jahresFaktor neuregel (n + 1) ≤ jahresFaktor neuregel n := by
  cases neuregel
  · simp [jahresFaktor]
  · match n, h with
    | 1, _ => decide
    | 2, _ => decide
    | n + 3, _ => simp [jahresFaktor]

/-- Hilfssatz: Der Faktor ist nie größer als 3. -/
theorem jahresFaktor_le_drei (neuregel : Bool) (n : Nat) : jahresFaktor neuregel n ≤ 3 := by
  cases neuregel
  · simp [jahresFaktor]
  · unfold jahresFaktor
    by_cases h1 : n = 1 <;> by_cases h2 : n = 2 <;> simp [h1, h2]

/-- Befund: Der Höchstbetrag der AfA steigt vom ersten Jahr an nie (er bleibt gleich oder wird
    kleiner), bei gleicher Bemessungsgrundlage. -/
theorem afa_steigt_nie (neuregel : Bool) (b : Bestand) (basis n : Nat) (h : 1 ≤ n) :
    afaHoechstbetrag neuregel b basis (n + 1) ≤ afaHoechstbetrag neuregel b basis n := by
  unfold afaHoechstbetrag
  apply Nat.div_le_div_right
  apply Nat.mul_le_mul_left
  apply Nat.mul_le_mul_left
  exact jahresFaktor_steigt_nie neuregel n h

/-- Befund: Bei Wohnzwecken im Betriebsvermögen ist der Normalsatz nie höher als sonst. -/
theorem wohnzweck_nie_mehr_als_sonst :
    normalsatz (.betriebsvermoegen true) ≤ normalsatz (.betriebsvermoegen false) := by decide

/-- Der Höchstbetrag ist nie höher als das Dreifache des Normalsatzes der Bemessungsgrundlage. -/
theorem afa_hoechstens_dreifach (neuregel : Bool) (b : Bestand) (basis n : Nat) :
    afaHoechstbetrag neuregel b basis n ≤ basis * (normalsatz b * 3) / 1000 := by
  unfold afaHoechstbetrag
  apply Nat.div_le_div_right
  apply Nat.mul_le_mul_left
  apply Nat.mul_le_mul_left
  exact jahresFaktor_le_drei neuregel n

/-- Befund (Beispiel zur Frage): Ein Zinshaus im Privatvermögen, Anschaffungskosten 900 000 Euro:
    540 000 Euro Gebäudeanteil, AfA höchstens 24 300 Euro im ersten, 16 200 Euro im zweiten, 8 100 Euro
    ab dem dritten Jahr. Im Betriebsvermögen bei gewerblicher Nutzung (2,5 Prozent) wären es im
    dritten Jahr 13 500 Euro. -/
theorem afa_drei_jahre :
    gebaeudeanteil 90000000 = 54000000 ∧
    afaHoechstbetrag true .privatvermoegen 54000000 1 = 2430000 ∧
    afaHoechstbetrag true .privatvermoegen 54000000 2 = 1620000 ∧
    afaHoechstbetrag true .privatvermoegen 54000000 3 = 810000 ∧
    afaHoechstbetrag true (.betriebsvermoegen true) 54000000 3 = 810000 ∧
    afaHoechstbetrag true (.betriebsvermoegen false) 54000000 3 = 1350000 := by
  decide

/-- Befund: Bei einem vor dem 1. Juli 2020 angeschafften Gebäude (`neuregel = false`) gilt schon im
    ersten und zweiten Jahr nur der Normalsatz: im Privatvermögen höchstens 8 100 Euro statt
    24 300 Euro im ersten Jahr. -/
theorem afa_altbestand :
    afaHoechstbetrag false .privatvermoegen 54000000 1 = 810000 ∧
    afaHoechstbetrag false .privatvermoegen 54000000 2 = 810000 ∧
    afaHoechstbetrag false (.betriebsvermoegen false) 54000000 1 = 1350000 := by
  decide

/-- Befund: Unentgeltlich erworben gilt die Bemessung des Rechtsvorgängers, unabhängig von den
    eigenen Anschaffungskosten; entgeltlich die eigenen. -/
theorem unentgeltlich_setzt_fort (ak vb : Nat) :
    basisBeiErwerb false ak vb = vb ∧ basisBeiErwerb true ak vb = ak := by
  simp [basisBeiErwerb]

/-- Rechtsprechung: AfA schon ab Bereitstellung in Vermietungsabsicht; weder bereitgestellt noch
    vermietet: nein. -/
example : afaBeginnMoeglich true false = true ∧ afaBeginnMoeglich false true = true ∧
    afaBeginnMoeglich false false = false := by decide

/-- Beispiele zu § 28 Abs 2: 90 000 Euro Instandsetzung ergeben 6 000 Euro jährlich; nach einem
    Verkauf fällt der Rest weg, nach einer Schenkung geht er auf den Rechtsnachfolger über. Der
    Überschuss kann auch negativ sein. -/
example : fuenfzehntel 9000000 = 600000 ∧ restFortsetzbar .entgeltlich = false ∧
    restFortsetzbar .unentgeltlich = true ∧
    ueberschuss 6000000 1100000 = 4900000 ∧ ueberschuss 100000 250000 = -150000 := by decide

end AustrianLawLean.EStG.Vermietung
