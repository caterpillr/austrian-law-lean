import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.ArbVG.Betriebsvereinbarung

/-!
# Satzung, Mindestlohntarif und Lehrlingseinkommen (§§ 18 bis 28 ArbVG)

Fassung: RIS, geltende Fassung am 26. Dezember 2026, CC BY 4.0, Arbeitsverfassungsgesetz (ArbVG), Gesetzesnummer `10008329`: § 18 (`NOR40272250`), § 19 (`NOR12096987`), § 20 (`NOR12096988`), § 21 (`NOR40123087`), § 22 (`NOR40124819`), § 23 (`NOR12096991`), § 24 (`NOR12096992`), § 25 (`NOR12096993`), § 26 (`NOR40229427`), § 27 (`NOR40229112`), § 28 (`NOR40229113`).

§ 18 gilt seit 1. Jänner 2026 (Vorfassung `NOR12096986` ohne Abs 3a), §§ 26 bis 28 seit 1. Jänner 2021 (§ 272 Abs 35, `NOR40277168`; vorher Lehrlingsentschädigung, frühere Fassung nicht gelesen), § 22 seit 1. Juli 2011.

Zitate (wörtlich aus dem RIS, CC BY 4.0):
* **§ 18 ArbVG:**
  * § 18 Abs 1 Satz 1: „Das Bundeseinigungsamt hat auf Antrag einer kollektivvertragsfähigen Körperschaft, die Partei eines Kollektivvertrages ist, bei Vorliegen der in Abs. 3 angeführten Voraussetzungen diesem Kollektivvertrag durch Erklärung zur Satzung auch außerhalb seines räumlichen, fachlichen und persönlichen Geltungsbereiches rechtsverbindliche Wirkung zuzuerkennen.“
  * § 18 Abs 1 Satz 2: „Die in der Erklärung als rechtsverbindlich bezeichneten Bestimmungen des Kollektivvertrages bilden die Satzung.“
  * § 18 Abs 2: „Gegenstand des Antrages auf Erklärung eines Kollektivvertrages zur Satzung können alle oder auch einzelne Bestimmungen des Kollektivvertrages sein, die für die ihm unterliegenden Arbeitsverhältnisse rechtsverbindlich sind, doch dürfen einzelne Bestimmungen nicht aus einem unmittelbaren rechtlichen und sachlichen Zusammenhang gelöst werden.“
  * § 18 Abs 3 Satz 1: „Ein Kollektivvertrag oder ein Teil eines solchen darf nur zur Satzung erklärt werden, wenn“
  * § 18 Abs 3 Z 1: „der zu satzende Kollektivvertrag gehörig kundgemacht ist und in Geltung steht;“
  * § 18 Abs 3 Z 2: „der zu satzende Kollektivvertrag oder der Teil eines solchen überwiegende Bedeutung erlangt hat;“
  * § 18 Abs 3 Z 3: „die von der Satzung zu erfassenden Arbeitsverhältnisse im Verhältnis zu jenen, die dem Kollektivvertrag unterliegen, im wesentlichen gleichartig sind;“
  * § 18 Abs 3 Z 4: „die von der Satzung zu erfassenden Arbeitsverhältnisse unbeschadet des Abs. 4 nicht schon durch einen Kollektivvertrag erfaßt sind.“
  * § 18 Abs 3a Satz 1: „Ein Kollektivvertrag oder ein Teil eines solchen, der lediglich für Arbeitsverhältnisse gemäß § 1 Abs. 1 erster Satz gilt, darf für Vertragsverhältnisse nach § 1 Abs. 1 zweiter Satz nur hinsichtlich der Mindestentgelte und Mindestbeträge für den Ersatz von Auslagen gesatzt werden.“
  * § 18 Abs 3a Satz 2: „In einem solchen Fall gelten die kollektivvertraglichen Mindestentgelte für jene Arbeitsstunden, die zur Erfüllung des freien Dienstverhältnisses tatsächlich aufgewendet werden müssen.“
  * § 18 Abs 4: „Kollektivverträge, die sich auf die Regelung einzelner Arbeitsbedingungen beschränken und deren Wirkungsbereich sich fachlich auf die überwiegende Anzahl der Wirtschaftszweige und räumlich auf das ganze Bundesgebiet erstreckt, stehen der Erklärung eines Kollektivvertrages zur Satzung nicht entgegen.“
  * § 18 Abs 5: „Kollektivverträge im Sinne des Abs. 4 können auch dann zur Satzung erklärt werden, wenn die Voraussetzungen des Abs. 3 Z 3 nicht vorliegen.“
  * § 18 Abs 6: „Kollektivverträge, die von einem kollektivvertragsfähigen Verein (§ 4 Abs. 3) abgeschlossen wurden, können nicht zur Satzung erklärt werden.“
* **§ 19 ArbVG:**
  * § 19 Abs 1 Satz 1: „Die Bestimmungen der gehörig kundgemachten Satzung sind innerhalb ihres räumlichen, fachlichen und persönlichen Geltungsbereiches unmittelbar rechtsverbindlich.“
  * § 19 Abs 1 Satz 2: „§ 3 und § 11 Abs. 2 sind sinngemäß anzuwenden.“
  * § 19 Abs 2 Satz 1: „Kollektivverträge setzen für ihren Geltungsbereich eine bestehende Satzung außer Kraft.“
  * § 19 Abs 2 Satz 2: „Dies gilt nicht für Kollektivverträge im Sinne des § 18 Abs. 4.“
* **§ 20 ArbVG:**
  * § 20 Abs 1 Satz 1: „Das Verfahren auf Erklärung eines Kollektivvertrages zur Satzung wird auf Antrag eines gemäß § 18 Abs. 1 Berechtigten eingeleitet.“
  * § 20 Abs 1 Satz 2: „Der Antrag ist schriftlich unter Beischluß dieses Kollektivvertrages zu stellen.“
  * § 20 Abs 2: „Vor Erklärung eines Kollektivvertrages zur Satzung ist allen von ihr betroffenen kollektivvertragsfähigen Körperschaften der Arbeitgeber und der Arbeitnehmer Gelegenheit zu schriftlicher Stellungnahme sowie zur Äußerung in einer mündlichen Verhandlung zu geben.“
  * § 20 Abs 3 Satz 1: „Die Erklärung eines Kollektivvertrages zur Satzung hat ohne unnötigen Aufschub zu erfolgen.“
  * § 20 Abs 3 Satz 2: „In der Erklärung zur Satzung sind der Inhalt, der Geltungsbereich, der Beginn der Wirksamkeit und die Geltungsdauer der Satzung festzusetzen.“
  * § 20 Abs 4 Satz 1: „Die Vorschriften der Abs. 1 bis 3 sind auch auf das Verfahren wegen Änderung oder Aufhebung einer Satzung anzuwenden.“
* **§ 21 ArbVG:**
  * § 21 Abs 1 Satz 1: „Die Erklärung eines Kollektivvertrages zur Satzung ist im Bundesgesetzblatt II kundzumachen.“
  * § 21 Abs 1 Satz 2: „Die Satzung ist einem Kataster einzuverleiben.“
  * § 21 Abs 2: „Das Bundeseinigungsamt hat dem Bundesministerium für Arbeit, Soziales und Konsumentenschutz und jedem für Arbeits- und Sozialrechtssachen zuständigen Gerichtshof eine Ausfertigung der Satzung (Satzungserklärung und Wortlaut der Satzung) mit Angabe der Nummer und des Datums der Kundmachung im Bundesgesetzblatt II und der Katasterzahl zu übermitteln sowie das Erlöschen einer Satzung bekannt zu geben.“
* **§ 22 ArbVG:**
  * § 22 Abs 1 Satz 1: „Das Bundeseinigungsamt hat auf Antrag einer kollektivvertragsfähigen Körperschaft der Arbeitnehmer bei Vorliegen der im Abs. 3 angeführten Voraussetzungen Mindestentgelte und Mindestbeträge für den Ersatz von Auslagen festzusetzen.“
  * § 22 Abs 1 Satz 2: „Die in der Erklärung festgesetzten Mindestentgelte und Mindestbeträge für den Ersatz von Auslagen werden als Mindestlohntarif bezeichnet.“
  * § 22 Abs 3 Satz 1: „Ein Mindestlohntarif darf nur für Gruppen von Arbeitnehmern festgesetzt werden, für die ein Kollektivvertrag nicht abgeschlossen werden kann,“
  * § 22 Abs 3 Z 1: „weil kollektivvertragsfähige Körperschaften auf Arbeitgeberseite nicht bestehen und“
  * § 22 Abs 3 Z 2: „sofern eine Regelung von Mindestentgelten und Mindestbeträgen für den Ersatz von Auslagen durch die Erklärung eines Kollektivvertrages zur Satzung nicht erfolgt ist.“
* **§ 23 ArbVG:**
  * § 23 Satz 1: „Bei Festsetzung von Mindestentgelten und Mindestbeträgen für den Ersatz von Auslagen ist insbesondere auf deren Angemessenheit und die Entgeltbemessung in verwandten Wirtschaftszweigen Bedacht zu nehmen.“
  * § 23 Satz 2: „Liegen Mindestentgelte unter dem Mindestentgeltniveau in verwandten Wirtschaftszweigen, so ist bei der Neufestsetzung von Mindestentgelten überdies auf dieses Entgeltniveau Bedacht zu nehmen.“
* **§ 24 ArbVG:**
  * § 24 Abs 1: „Die Bestimmungen des gehörig kundgemachten Mindestlohntarifes sind innerhalb seines räumlichen, fachlichen und persönlichen Geltungsbereiches unmittelbar rechtsverbindlich.“
  * § 24 Abs 2 Satz 1: „Die Bestimmungen des Mindestlohntarifes können durch Betriebsvereinbarung oder Arbeitsvertrag weder aufgehoben noch beschränkt werden.“
  * § 24 Abs 2 Satz 2: „Sondervereinbarungen sind nur gültig, soweit sie für den Arbeitnehmer günstiger sind oder Ansprüche betreffen, die im Mindestlohntarif nicht geregelt sind.“
  * § 24 Abs 2 Satz 3: „§ 3 Abs. 2 und § 11 Abs. 2 sind sinngemäß anzuwenden.“
  * § 24 Abs 3 Satz 1: „Kollektivverträge und Satzungen setzen für ihren Geltungsbereich einen bestehenden Mindestlohntarif außer Kraft.“
  * § 24 Abs 3 Satz 2: „Ausgenommen von dieser Rechtswirkung sind Kollektivverträge im Sinne des § 18 Abs. 4 und Satzungen auf Grund solcher Kollektivverträge.“
  * § 24 Abs 4: „Die Rechtswirkungen des Mindestlohntarifes bleiben nach seinem Erlöschen für Arbeitsverhältnisse, die unmittelbar vor seinem Erlöschen durch ihn erfaßt waren, so lange aufrecht, als für diese Arbeitsverhältnisse nicht ein neuer Mindestlohntarif, ein Kollektivvertrag oder eine Satzung wirksam oder mit den betreffenden Arbeitnehmern eine neue Einzelvereinbarung abgeschlossen wird.“
* **§ 25 ArbVG:**
  * § 25 Abs 1: „Das Bundeseinigungsamt darf einen Mindestlohntarif nur für den Bereich eines oder mehrerer Bundesländer oder für das gesamte Bundesgebiet festsetzen.“
  * § 25 Abs 2 Satz 1: „Das Verfahren zur Festsetzung eines Mindestlohntarifes wird auf Antrag eines gemäß § 22 Abs. 1 Berechtigten eingeleitet.“
  * § 25 Abs 2 Satz 2: „Der Antrag ist schriftlich zu stellen und hat die zur Beurteilung der Notwendigkeit der Festsetzung eines Mindestlohntarifes erforderlichen Angaben sowie einen Vorschlag über die Höhe der festzusetzenden Mindestentgelte und Mindestbeträge für den Ersatz von Auslagen zu enthalten.“
  * § 25 Abs 3: „Das Bundeseinigungsamt hat vor der Festsetzung die nach dem räumlichen Geltungsbereich des beantragten Mindestlohntarifes örtlich zuständigen Landeshauptmänner zu hören.“
  * § 25 Abs 4 Satz 1: „Die Festsetzung eines Mindestlohntarifes hat ohne unnötigen Aufschub zu erfolgen.“
  * § 25 Abs 4 Satz 2: „Im Mindestlohntarif sind die Mindestentgelte und Mindestbeträge für den Ersatz von Auslagen, der Geltungsbereich und der Beginn der Wirksamkeit des Mindestlohntarifes festzusetzen.“
  * § 25 Abs 5: „Die Vorschriften der Abs. 1 bis 4 sind auch auf das Verfahren wegen Abänderung oder Aufhebung eines Mindestlohntarifes anzuwenden.“
  * § 25 Abs 6 Satz 1: „§ 21 ist sinngemäß anzuwenden.“
  * § 25 Abs 6 Satz 2: „Eine Abschrift des Mindestlohntarifes ist den örtlich zuständigen Landeshauptmännern (Abs. 3) zu übermitteln.“
* **§ 26 ArbVG:**
  * § 26 Abs 1: „Das Bundeseinigungsamt hat auf Antrag einer kollektivvertragsfähigen Körperschaft das Lehrlingseinkommen festzusetzen, wenn für den betreffenden Wirtschaftszweig kein Kollektivvertrag wirksam ist.“
  * § 26 Abs 2: „Kollektivverträge im Sinne des § 18 Abs. 4 stehen der Festsetzung eines Lehrlingseinkommens nicht entgegen.“
  * § 26 Abs 3: „Bei Festsetzung der Höhe des Lehrlingseinkommens ist auf die für gleiche, verwandte oder ähnliche Lehrberufe geltenden Regelungen, sofern solche nicht bestehen, auf den Ortsgebrauch Bedacht zu nehmen.“
* **§ 27 ArbVG:**
  * § 27 Abs 1 Satz 1: „Das Verfahren zur Festsetzung eines Lehrlingseinkommens wird auf Antrag eines gemäß § 26 Abs. 1 Berechtigten eingeleitet.“
  * § 27 Abs 1 Satz 2: „Der Antrag ist schriftlich einzubringen und hat die zur Beurteilung der Notwendigkeit der Festsetzung erforderlichen Angaben sowie einen Vorschlag über die Höhe des festzusetzenden Lehrlingseinkommens zu enthalten.“
  * § 27 Abs 1 Satz 3: „§ 25 Abs. 4 ist sinngemäß anzuwenden.“
  * § 27 Abs 2 Satz 1: „Die Festsetzung des Lehrlingseinkommens ist im Bundesgesetzblatt II kundzumachen.“
  * § 27 Abs 2 Satz 2: „Die Festsetzung des Lehrlingseinkommens ist einem Kataster einzuverleiben.“
  * § 27 Abs 3: „Abs. 1 und 2 sind auf das Verfahren wegen Abänderung oder Aufhebung des festgesetzten Lehrlingseinkommens sinngemäß anzuwenden.“
  * § 27 Abs 4: „§ 21 Abs. 2 ist sinngemäß anzuwenden.“
* **§ 28 ArbVG:**
  * § 28 Abs 1: „Das gehörig kundgemachte Lehrlingseinkommen ist innerhalb seines räumlichen, fachlichen und persönlichen Geltungsbereiches unmittelbar rechtsverbindlich.“
  * § 28 Abs 2 Satz 1: „Das festgesetzte Lehrlingseinkommen kann durch Betriebs- oder Einzelvereinbarung weder aufgehoben noch beschränkt werden.“
  * § 28 Abs 2 Satz 2: „Sondervereinbarungen über das Lehrlingseinkommen sind nur gültig, soweit sie für den Lehrling günstiger sind.“
  * § 28 Abs 3 Satz 1: „Kollektivverträge setzen für ihren Geltungsbereich ein festgesetztes Lehrlingseinkommen außer Kraft; Satzungen nur dann, wenn sie das Lehrlingseinkommen regeln.“
  * § 28 Abs 3 Satz 2: „Ausgenommen von dieser Rechtswirkung sind Kollektivverträge im Sinne des § 18 Abs. 4.“
  * § 28 Abs 3 Satz 3: „§ 24 Abs. 4 ist sinngemäß anzuwenden.“

## Rechtsprechung

Abgefragt am 26. Dezember 2026, Justiz (OGH und andere ordentliche Gerichte), erste 10 Treffer je Paragraph; VwGH und VfGH nicht abgefragt. Entscheidungen des Bundeseinigungsamts nicht abgefragt. § 18: 2 Treffer, §§ 19 bis 21, 23, 26 bis 28: 0, § 22: 7, § 24: 3, § 25: 1 (zu einem Disziplinarverfahren, nicht verwendet).
* **OGH RS0127854** (ECLI:AT:OGH0002:2012:RS0127854): »Gegen die Satzungserklärung zum Kollektivvertrag für Arbeitnehmerinnen, die bei Mitgliedern der Berufsvereinigung von Arbeitgebern für Gesundheits- und Sozialberufe beschäftigt sind (BAGS-KV) nach § 18 ArbVG bestehen keine verfassungsrechtlichen Bedenken.« Gegen eine Satzungserklärung (BAGS) keine verfassungsrechtlichen Bedenken.
* **OGH RS0117523** (ECLI:AT:OGH0002:2003:RS0117523): »Die Festsetzung des Mindestlohntarifs wird nicht bereits durch die Existenz einer kollektivvertragsfähigen Berufsvereinigung für den betroffenen Bereich ausgeschlossen, sondern erst dadurch, dass der Arbeitgeber auch Mitglied dieser Berufsvereinigung ist.« Zur Fassung vor 2011. Eine bloß bestehende Berufsvereinigung hindert den Tarif nach diesem Rechtssatz nicht.
* **OGH RS0122368** (ECLI:AT:OGH0002:2007:RS0122368): »Bereits der Bestand einer kollektivvertragsfähigen Körperschaft der Arbeitgeber ist (bei Mangel einer Satzung) ausschlaggebend dafür, dass eine Festsetzung von Mindestlohntarifen nicht mehr erfolgen kann, gleichgültig, ob tatsächlich ein Kollektivvertrag abgeschlossen wurde oder nicht.« Zur Fassung vor 2011. Der Bestand einer Körperschaft genügt für den Ausschluss.
* **OGH RS0115710** (ECLI:AT:OGH0002:2001:RS0115710): »Der Mindestlohntarif für im Haushalt Beschäftigte ist für Hauswirtschaftsarbeiten und Betreuungsarbeiten verrichtende Arbeitnehmer eines keinem Kollektivvertrag unterliegenden und - trotz Möglichkeit - keinem kollektivvertragsfähigen Verband angehörigen Seniorenpflegeheims anwendbar.« Anwendung des Haushalts-Mindestlohntarifs auf ein Seniorenpflegeheim ohne Verband; Beispiel.
* **OGH RS0008777** (ECLI:AT:OGH0002:1975:RS0008777): »Der Mindestlohntarif ist eine Verordnung. Die Auslegung hat nach den §§ 6, 7 ABGB zu erfolgen.« Der Mindestlohntarif ist eine Verordnung.
* **OGH RS0050929** (ECLI:AT:OGH0002:1989:RS0050929): »Der Mindestlohntarif ist nur eine ergänzende Rechtsquelle zum KollV.« Ergänzende Rechtsquelle zum Kollektivvertrag.
* **OGH RS0125134** (ECLI:AT:OGH0002:2009:RS0125134): »Der Mindestlohntarif für Arbeiternehmer/innen in Betrieben sozialer Dienste erfasst nicht Arbeitnehmer freiberuflicher Physiotherapeuten.« Geltungsbereich eines bestimmten Tarifs; nicht modelliert.

## Spannungen

### Bestehende Berufsvereinigung und Mindestlohntarif
**Art:** Höchstgericht

**Wortlaut:** § 22 Abs 3 Z 1 ArbVG: ein Tarif kommt in Betracht, weil „kollektivvertragsfähige Körperschaften auf Arbeitgeberseite nicht bestehen“ (`NOR40124819`); nach § 4 Abs 2 sind auch freiwillige Berufsvereinigungen kollektivvertragsfähig.

**Rechtsprechung:** OGH, RS0117523: Eine Berufsvereinigung schließt die Festsetzung erst aus, wenn der Arbeitgeber auch ihr Mitglied ist. RS0122368: Bereits der Bestand einer kollektivvertragsfähigen Körperschaft der Arbeitgeber genügt.

**Modell:** Ohne Körperschaft ja, mit Kammer oder mit einer Vereinigung, der der Arbeitgeber angehört, nein; mit einer Vereinigung ohne seine Mitgliedschaft offen.

## Befunde

* **Satzung (`arbvg_satzung_voraussetzungen`):** Alle Voraussetzungen des § 18 Abs 3 müssen vorliegen; dann muss das Amt zuerkennen. Ein Vertrag eines Vereins kann nie gesatzt werden.
* **Freie Dienstnehmer (`arbvg_satzung_freie`):** Ein Vertrag nur für Arbeitsverhältnisse darf für sie seit 2026 nur beim Entgelt und Auslagenersatz gesatzt werden.
* **Mindestlohntarif (`arbvg_mindestlohntarif_zulaessig`):** Er ist Lückenfüller, wenn keine Arbeitgeberkörperschaft da ist; Kollektivvertrag und Satzung setzen ihn außer Kraft.
* **Lehrlingseinkommen (`arbvg_lehrlingseinkommen`, `arbvg_lehrling_wirkung`):** Es kommt nur ohne wirksamen Kollektivvertrag; weniger ist ungültig.

**Annahmen:** Ob überwiegende Bedeutung oder Gleichartigkeit besteht, ist Wertung. Beträge nennt das Gesetz keine. Antrag und Verfahren sind Sachverhalt. Für die Wirkung von Satzung und Tarif gelten § 3 und § 11 Abs 2 sinngemäß (`ArbVG.KollektivvertragBegriff1`, `ArbVG.Kollektivvertragsangehoerigkeit8.wirksamAb`).

## Nicht modelliert

* @nicht-modelliert p20/abs3/satz1: „ohne unnötigen Aufschub“ ist ein Ordnungsgebot ohne Rechtsfolge.
* @nicht-modelliert p20/abs4/satz2: Nur die Anmerkung zur Aufhebung des Abs 5.
* @nicht-modelliert p21/abs1/satz1: Kundmachung im Bundesgesetzblatt II; eine Angabe ohne prüfbare Voraussetzung.
* @nicht-modelliert p21/abs1/satz2: Kataster; Verwaltungshandlung.
* @nicht-modelliert p21/abs2: Übermittlungspflichten des Amtes.
* @nicht-modelliert p22/abs1/satz3: Nur die Anmerkung zur Aufhebung des Abs 2.
* @nicht-modelliert p23/t1/satz1: Bedachtnahme auf Angemessenheit und verwandte Zweige ist Ermessen.
* @nicht-modelliert p25/abs4/satz1: „ohne unnötigen Aufschub“ ist ein Ordnungsgebot.
* @nicht-modelliert p25/abs6/satz1: Sinngemäße Anwendung des § 21 (Kundmachung).
* @nicht-modelliert p25/abs6/satz2: Abschrift an die Landeshauptmänner.
* @nicht-modelliert p27/abs1/satz3: Verweis auf § 25 Abs 4 (Aufschub und Inhalt der Festsetzung).
* @nicht-modelliert p27/abs2/satz1: Kundmachung im Bundesgesetzblatt II.
* @nicht-modelliert p27/abs2/satz2: Kataster; Verwaltungshandlung.
* @nicht-modelliert p27/abs3: Sinngemäße Anwendung auf Abänderung und Aufhebung.
* @nicht-modelliert p27/abs4: Sinngemäße Anwendung des § 21 Abs 2.
* Die Fassung der §§ 26 bis 28 vor 2021 und Rechtsprechung dazu.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 18 bis 28 ArbVG, OGH RS0117523, RS0122368 | `arbvg_satzung_voraussetzungen`, `arbvg_satzung_freie`, `arbvg_mindestlohntarif_zulaessig`, `arbvg_lehrling_wirkung`

namespace AustrianLawLean.ArbVG.SatzungMindestlohntarif18

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.ArbVG.Betriebsvereinbarung (einzelvereinbarungGilt)

/-! ## Satzung (§§ 18 bis 21) -/

/-- **Kollektivvertrag im Sinne des § 18 Abs 4:** regelt nur einzelne Arbeitsbedingungen, fachlich für die überwiegende Zahl der Wirtschaftszweige und räumlich
im ganzen Bundesgebiet.
@key p18/abs4 -/
def istAbs4Vertrag (nurEinzelne ueberwiegendeWirtschaftszweige bundesweit : Bool) : Bool :=
  nurEinzelne && ueberwiegendeWirtschaftszweige && bundesweit

/-- Voraussetzungen der Satzung. -/
structure Satzungsantrag where
  /-- Antragsteller ist kollektivvertragsfähig und Partei des Vertrags (Abs 1). -/
  antragstellerPartei : Bool
  /-- Z 1: Vertrag gehörig kundgemacht und in Geltung. -/
  kundgemachtUndInGeltung : Bool
  /-- Z 2: überwiegende Bedeutung erlangt. -/
  ueberwiegendeBedeutung : Wertung
  /-- Z 3: die zu erfassenden Arbeitsverhältnisse im Wesentlichen gleichartig. -/
  gleichartig : Wertung
  /-- Z 4: die zu erfassenden Verhältnisse sind nicht schon durch einen Kollektivvertrag erfasst (Verträge nach Abs 4 zählen nicht). -/
  nichtSchonErfasst : Wertung
  /-- Der Vertrag ist selbst einer nach Abs 4. -/
  abs4Vertrag : Bool
  /-- Von einem Verein nach § 4 Abs 3 abgeschlossen (Abs 6). -/
  vereinsVertrag : Bool
  /-- Einzelne Bestimmungen aus einem unmittelbaren rechtlichen und sachlichen Zusammenhang gelöst (Abs 2). -/
  zusammenhangZerrissen : Wertung

/-- **Darf (und muss) gesatzt werden? (§ 18 Abs 1 bis 3, 5, 6):** Liegen die Voraussetzungen vor, „hat“ das Bundeseinigungsamt zuzuerkennen. Bei einem Vertrag nach
Abs 4 entfällt die Gleichartigkeit (Abs 5).
@key p18/abs1/satz1
@key p18/abs1/satz2
@key p18/abs2
@key p18/abs3/satz1
@key p18/abs3/z1
@key p18/abs3/z2
@key p18/abs3/z3
@key p18/abs3/z4
@key p18/abs5
@key p18/abs6 -/
def satzungsfaehig (a : Satzungsantrag) : Wertung :=
  und (ofBool (a.antragstellerPartei && a.kundgemachtUndInGeltung && !a.vereinsVertrag))
    (und a.ueberwiegendeBedeutung
      (und (if a.abs4Vertrag then ja else a.gleichartig) (und a.nichtSchonErfasst (nicht a.zusammenhangZerrissen))))

/-- Was in einer Satzung für freie Dienstverträge stehen darf. -/
inductive Inhalt where
  | mindestentgelt
  | auslagenersatz
  | sonstiges
  deriving DecidableEq, Repr

/-- **Satzung für freie Dienstnehmer (§ 18 Abs 3a Satz 1, seit 1. 1. 2026):** Gilt der Vertrag nur für Arbeitsverhältnisse, darf er für freie Dienstverträge nur
wegen Mindestentgelten und Auslagenersatz gesatzt werden. Gilt er selbst auch für freie Dienstnehmer, sagt Abs 3a nichts (`offen`); vor 2026 gab es Abs 3a nicht.
@key p18/abs3a/satz1 -/
def satzbarFuerFreie (tag : Datum) (vertragNurFuerArbeitsverhaeltnisse : Bool) (i : Inhalt) : Wertung :=
  if Datum.lt tag ⟨2026, 1, 1⟩ then offen
  else if vertragNurFuerArbeitsverhaeltnisse then ofBool (i = .mindestentgelt || i = .auslagenersatz)
  else offen

/-- **Entgelt nach Stunden (§ 18 Abs 3a Satz 2):** Der Mindestsatz gilt für die tatsächlich aufzuwendenden Arbeitsstunden (Cent je Stunde mal Stunden).
@key p18/abs3a/satz2 -/
def entgeltFreie (centJeStunde stunden : Nat) : Nat := centJeStunde * stunden

/-- **Wirkung der Satzung (§ 19 Abs 1):** im Geltungsbereich unmittelbar verbindlich, wenn gehörig kundgemacht (§ 3 und § 11 Abs 2 sinngemäß: Günstigkeit und
Wirksamkeitsbeginn wie beim Kollektivvertrag).
@key p19/abs1/satz1
@key p19/abs1/satz2 -/
def satzungWirkt (kundgemacht : Bool) (imGeltungsbereich : Wertung) : Wertung := und (ofBool kundgemacht) imGeltungsbereich

/-- **Verdrängung (§ 19 Abs 2):** Ein Kollektivvertrag setzt die Satzung in seinem Geltungsbereich außer Kraft, ein Vertrag nach § 18 Abs 4 nicht.
@key p19/abs2/satz1
@key p19/abs2/satz2 -/
def satzungVerdraengt (imBereichDesKv : Wertung) (kvIstAbs4 : Bool) : Wertung := if kvIstAbs4 then nein else imBereichDesKv

/-- **Verfahren (§ 20 Abs 1 und 2):** Antrag einer Partei nach § 18 Abs 1, schriftlich mit dem Vertrag; vor der Erklärung schriftliche Stellungnahme **und** mündliche
Verhandlung für alle betroffenen Körperschaften. Die Regeln gelten auch für Änderung und Aufhebung (Abs 4).
@key p20/abs1/satz1
@key p20/abs1/satz2
@key p20/abs2
@key p20/abs4/satz1 -/
def verfahrenEingehalten (antragBerechtigt schriftlichMitVertrag schriftlicheStellungnahme muendlicheVerhandlung : Bool) : Bool :=
  antragBerechtigt && schriftlichMitVertrag && schriftlicheStellungnahme && muendlicheVerhandlung

/-- **Inhalt der Erklärung (§ 20 Abs 3 Satz 2):** Inhalt, Geltungsbereich, Beginn und Dauer sind festzusetzen.
@key p20/abs3/satz2 -/
def erklaerungVollstaendig (inhalt geltungsbereich beginn dauer : Bool) : Bool := inhalt && geltungsbereich && beginn && dauer

/-! ## Mindestlohntarif (§§ 22 bis 25) -/

/-- Welche kollektivvertragsfähigen Körperschaften gibt es auf der Arbeitgeberseite für diese Gruppe? -/
inductive Arbeitgeberseite where
  /-- Gar keine. -/
  | keine
  /-- Eine Körperschaft (etwa eine Kammer), für die nichts Näheres gesagt wird (RS0122368). -/
  | koerperschaft
  /-- Nur eine freiwillige Berufsvereinigung, deren Mitglied der Arbeitgeber nicht ist (RS0117523 gegen den Wortlaut, siehe Spannungen). -/
  | berufsvereinigungOhneMitgliedschaft
  /-- Eine freiwillige Berufsvereinigung, deren Mitglied der Arbeitgeber ist. -/
  | berufsvereinigungMitMitgliedschaft
  deriving DecidableEq, Repr

/-- **Darf ein Mindestlohntarif festgesetzt werden? (§ 22 Abs 1 und 3):** auf Antrag einer fähigen Arbeitnehmer-Körperschaft, wenn auf Arbeitgeberseite keine
fähige Körperschaft besteht **und** keine Satzung Mindestentgelte regelt.
@key p22/abs1/satz1
@key p22/abs1/satz2
@key p22/abs3/satz1
@key p22/abs3/z1
@key p22/abs3/z2 -/
def mindestlohntarifZulaessig (antragArbeitnehmerKoerperschaft : Bool) (seite : Arbeitgeberseite) (satzungRegeltMindestentgelt : Bool) : Wertung :=
  if !antragArbeitnehmerKoerperschaft || satzungRegeltMindestentgelt then nein else
  match seite with
  | .keine => ja
  | .koerperschaft => nein
  | .berufsvereinigungOhneMitgliedschaft => offen
  | .berufsvereinigungMitMitgliedschaft => nein

/-- **Niveau verwandter Zweige (§ 23 Satz 2):** Liegt das bisherige Mindestentgelt darunter, ist es bei der Neufestsetzung zusätzlich zu bedenken.
@key p23/t1/satz2 -/
def niveauZusaetzlichZuBedenken (bisher niveauVerwandt : Nat) : Bool := bisher < niveauVerwandt

/-- **Wirkung (§ 24 Abs 1 und Abs 2):** kundgemacht und im Geltungsbereich unmittelbar verbindlich; Sondervereinbarungen nur günstiger oder über Nichtgeregeltes,
wie bei der Betriebsvereinbarung (ohne Ausschlussklausel; § 3 Abs 2 und § 11 Abs 2 sinngemäß).
@key p24/abs1
@key p24/abs2/satz1
@key p24/abs2/satz2
@key p24/abs2/satz3 -/
def mltSondervereinbarungGueltig (guenstiger geregelt : Wertung) : Wertung := einzelvereinbarungGilt guenstiger geregelt

/-- Was den Mindestlohntarif außer Kraft setzen kann. -/
inductive Abloeser where
  | kollektivvertrag (abs4 : Bool)
  | satzung (beruhtAufAbs4 : Bool)

/-- **Außerkrafttreten (§ 24 Abs 3):** Kollektivvertrag und Satzung setzen ihn in ihrem Geltungsbereich außer Kraft, außer Verträge nach § 18 Abs 4 und Satzungen auf
ihrer Grundlage.
@key p24/abs3/satz1
@key p24/abs3/satz2 -/
def mltVerdraengt (a : Abloeser) (imBereich : Wertung) : Wertung :=
  match a with
  | .kollektivvertrag abs4 => if abs4 then nein else imBereich
  | .satzung abs4 => if abs4 then nein else imBereich

/-- **Nachwirkung (§ 24 Abs 4, für das Lehrlingseinkommen sinngemäß, § 28 Abs 3 Satz 3):** Nach dem Erlöschen gelten die Wirkungen für die unmittelbar davor erfassten
Verhältnisse weiter, bis ein neuer Tarif, Kollektivvertrag, eine Satzung oder eine Einzelvereinbarung wirkt.
@key p24/abs4
@key p28/abs3/satz3 -/
def tarifNachwirkt (erfasstDavor neueRegelungWirkt einzelvereinbarung : Bool) : Bool := erfasstDavor && !neueRegelungWirkt && !einzelvereinbarung

/-- Räumlicher Bereich eines Mindestlohntarifs. -/
inductive Raum where
  | laender (zahl : Nat)
  | bundesgebiet
  | teilEinesLandes
  deriving DecidableEq, Repr

/-- **Raum (§ 25 Abs 1):** nur für ein oder mehrere Länder oder das Bundesgebiet.
@key p25/abs1 -/
def raumZulaessig : Raum → Bool
  | .laender n => 1 ≤ n
  | .bundesgebiet => true
  | .teilEinesLandes => false

/-- **Antrag (§ 25 Abs 2):** von einem Berechtigten nach § 22 Abs 1, schriftlich, mit Angaben zur Notwendigkeit und Vorschlag zur Höhe. Für das Lehrlingseinkommen
verlangt § 27 Abs 1 dasselbe.
@key p25/abs2/satz1
@key p25/abs2/satz2
@key p27/abs1/satz1
@key p27/abs1/satz2 -/
def antragOrdnungsgemaess (berechtigt schriftlich notwendigkeitsAngaben hoehenVorschlag : Bool) : Bool :=
  berechtigt && schriftlich && notwendigkeitsAngaben && hoehenVorschlag

/-- **Anhörung und Inhalt (§ 25 Abs 3 und 4 Satz 2):** vor der Festsetzung die Landeshauptmänner hören; Mindestentgelte, Auslagensätze, Geltungsbereich und Beginn
festsetzen (Abs 5: auch bei Änderung).
@key p25/abs3
@key p25/abs4/satz2
@key p25/abs5 -/
def festsetzungVollstaendig (landeshauptmaennerGehoert betraege geltungsbereich beginn : Bool) : Bool :=
  landeshauptmaennerGehoert && betraege && geltungsbereich && beginn

/-! ## Lehrlingseinkommen (§§ 26 bis 28, Fassung seit 1. 1. 2021) -/

/-- **Festsetzung (§ 26 Abs 1 und 2):** auf Antrag einer fähigen Körperschaft, wenn für den Wirtschaftszweig kein Kollektivvertrag wirksam ist; ein Vertrag nach
§ 18 Abs 4 zählt dabei nicht.
@key p26/abs1
@key p26/abs2 -/
def lehrlingseinkommenFestzusetzen (antrag : Bool) (kvWirksam : Wertung) (nurAbs4Vertrag : Bool) : Wertung :=
  if !antrag then nein else if nurAbs4Vertrag then ja else nicht kvWirksam

/-- Woran sich die Höhe orientiert. -/
inductive Massstab where
  | verwandteLehrberufe
  | ortsgebrauch
  deriving DecidableEq, Repr

/-- **Maßstab (§ 26 Abs 3):** Regelungen für gleiche, verwandte oder ähnliche Lehrberufe, sonst der Ortsgebrauch.
@key p26/abs3 -/
def hoehenMassstab (regelungenBestehen : Bool) : Massstab := if regelungenBestehen then .verwandteLehrberufe else .ortsgebrauch

/-- **Wirkung (§ 28 Abs 1):** kundgemacht und im Geltungsbereich unmittelbar verbindlich. -/
def lehrlingseinkommenWirkt (kundgemacht : Bool) (imGeltungsbereich : Wertung) : Wertung := und (ofBool kundgemacht) imGeltungsbereich

/-- **Sondervereinbarung (§ 28 Abs 2 Satz 2):** nur gültig, soweit für den Lehrling günstiger (kein Ausweichen auf Nichtgeregeltes).
@key p28/abs1
@key p28/abs2/satz1
@key p28/abs2/satz2 -/
def lehrlingsVereinbarungGueltig (guenstiger : Wertung) : Wertung := guenstiger

/-- **Außerkrafttreten (§ 28 Abs 3 Satz 1 und 2):** Kollektivverträge (außer nach § 18 Abs 4) setzen es außer Kraft, Satzungen nur, wenn sie das Lehrlingseinkommen regeln.
@key p28/abs3/satz1
@key p28/abs3/satz2 -/
def lehrlingseinkommenVerdraengt (a : Abloeser) (regeltLehrlingseinkommen : Bool) : Bool :=
  match a with
  | .kollektivvertrag abs4 => !abs4
  | .satzung abs4 => !abs4 && regeltLehrlingseinkommen

/-! ## Sätze -/

/-- Antrag, der alle Voraussetzungen erfüllt (nur Beispiel). -/
def musterAntrag : Satzungsantrag := ⟨true, true, ja, ja, ja, false, false, nein⟩

/-- **Satz (Satzung, kumulativ):** Fehlt eine Voraussetzung, keine Satzung; ein Vereinsvertrag nie; bei einem Vertrag nach Abs 4 schadet fehlende Gleichartigkeit nicht. -/
theorem arbvg_satzung_voraussetzungen :
    satzungsfaehig musterAntrag = ja ∧ satzungsfaehig { musterAntrag with vereinsVertrag := true } = nein ∧
    satzungsfaehig { musterAntrag with kundgemachtUndInGeltung := false } = nein ∧
    satzungsfaehig { musterAntrag with ueberwiegendeBedeutung := nein } = nein ∧
    satzungsfaehig { musterAntrag with gleichartig := nein } = nein ∧
    satzungsfaehig { musterAntrag with gleichartig := nein, abs4Vertrag := true } = ja ∧
    satzungsfaehig { musterAntrag with nichtSchonErfasst := offen } = offen ∧
    satzungsfaehig { musterAntrag with zusammenhangZerrissen := ja } = nein := by decide

/-- **Satz (Abs-4-Vertrag):** Alle drei Merkmale sind nötig. -/
theorem arbvg_abs4_vertrag :
    istAbs4Vertrag true true true = true ∧ istAbs4Vertrag false true true = false ∧ istAbs4Vertrag true false true = false ∧
    istAbs4Vertrag true true false = false := by decide

/-- **Satz (freie Dienstnehmer):** Ein Vertrag nur für Arbeitsverhältnisse darf für sie nur beim Entgelt und Auslagenersatz gesatzt werden, seit 1. 1. 2026. -/
theorem arbvg_satzung_freie :
    satzbarFuerFreie ⟨2026, 1, 1⟩ true .mindestentgelt = ja ∧ satzbarFuerFreie ⟨2026, 1, 1⟩ true .auslagenersatz = ja ∧
    satzbarFuerFreie ⟨2026, 1, 1⟩ true .sonstiges = nein ∧ satzbarFuerFreie ⟨2025, 12, 31⟩ true .mindestentgelt = offen ∧
    satzbarFuerFreie ⟨2026, 1, 1⟩ false .sonstiges = offen ∧ entgeltFreie 1500 80 = 120000 := by decide

/-- **Satz (Vorrang des Kollektivvertrags):** Ein gewöhnlicher Vertrag verdrängt die Satzung, ein Abs-4-Vertrag nicht. -/
theorem arbvg_satzung_verdraengt :
    satzungVerdraengt ja false = ja ∧ satzungVerdraengt ja true = nein ∧ satzungVerdraengt nein false = nein ∧ satzungWirkt false ja = nein ∧
    satzungWirkt true offen = offen := by decide

/-- **Satz (Verfahren):** Jeder der vier Schritte ist nötig, ebenso jede der vier Festsetzungen. -/
theorem arbvg_satzung_verfahren :
    verfahrenEingehalten true true true true = true ∧ verfahrenEingehalten true true true false = false ∧
    verfahrenEingehalten true true false true = false ∧ erklaerungVollstaendig true true true false = false ∧
    erklaerungVollstaendig true true true true = true := by decide

/-- **Satz (Mindestlohntarif):** Nur ohne Kammer oder Berufsvereinigung mit Mitgliedschaft und ohne Satzung; die nur bestehende Berufsvereinigung lässt es offen. -/
theorem arbvg_mindestlohntarif_zulaessig :
    mindestlohntarifZulaessig true .keine false = ja ∧ mindestlohntarifZulaessig true .keine true = nein ∧
    mindestlohntarifZulaessig false .keine false = nein ∧ mindestlohntarifZulaessig true .koerperschaft false = nein ∧
    mindestlohntarifZulaessig true .berufsvereinigungMitMitgliedschaft false = nein ∧
    mindestlohntarifZulaessig true .berufsvereinigungOhneMitgliedschaft false = offen := by decide

/-- **Satz (Niveau, Grenze):** Genau auf dem Niveau liegt nicht darunter. -/
theorem arbvg_niveau_grenze :
    niveauZusaetzlichZuBedenken 1799 1800 = true ∧ niveauZusaetzlichZuBedenken 1800 1800 = false := by decide

/-- **Satz (Mindestlohntarif und Sondervereinbarung):** ungünstiger und geregelt gilt nicht, ungeregelt oder günstiger schon; ein Vertrag nach Abs 4 verdrängt den Tarif nicht. -/
theorem arbvg_mindestlohntarif_wirkung :
    mltSondervereinbarungGueltig nein ja = nein ∧ mltSondervereinbarungGueltig nein nein = ja ∧
    mltVerdraengt (.kollektivvertrag false) ja = ja ∧ mltVerdraengt (.kollektivvertrag true) ja = nein ∧ mltVerdraengt (.satzung true) ja = nein ∧
    mltVerdraengt (.satzung false) offen = offen := by decide

/-- **Satz (Nachwirkung des Tarifs):** Sie braucht die Erfassung davor und endet mit neuer Regelung oder Einzelvereinbarung. -/
theorem arbvg_tarif_nachwirkung :
    tarifNachwirkt true false false = true ∧ tarifNachwirkt false false false = false ∧ tarifNachwirkt true true false = false ∧
    tarifNachwirkt true false true = false := by decide

/-- **Satz (Raum und Antrag):** Ein Teil eines Landes reicht nicht; der Antrag braucht alle vier Merkmale und die Festsetzung die Anhörung. -/
theorem arbvg_raum_antrag :
    raumZulaessig (.laender 1) = true ∧ raumZulaessig (.laender 0) = false ∧ raumZulaessig .teilEinesLandes = false ∧ raumZulaessig .bundesgebiet = true ∧
    antragOrdnungsgemaess true true true false = false ∧ antragOrdnungsgemaess true true true true = true ∧
    festsetzungVollstaendig false true true true = false ∧ festsetzungVollstaendig true true true true = true := by decide

/-- **Satz (Lehrlingseinkommen):** ohne Antrag oder mit wirksamem Vertrag nicht; ein Vertrag nach § 18 Abs 4 hindert nicht; Maßstab verwandte Berufe, sonst Ortsgebrauch. -/
theorem arbvg_lehrlingseinkommen :
    lehrlingseinkommenFestzusetzen true nein false = ja ∧ lehrlingseinkommenFestzusetzen true ja false = nein ∧
    lehrlingseinkommenFestzusetzen true ja true = ja ∧ lehrlingseinkommenFestzusetzen false nein false = nein ∧
    hoehenMassstab true = .verwandteLehrberufe ∧ hoehenMassstab false = .ortsgebrauch := by decide

/-- **Satz (Wirkung des Lehrlingseinkommens):** nur günstiger weicht ab; eine Satzung ohne Regelung dazu verdrängt es nicht. -/
theorem arbvg_lehrling_wirkung :
    lehrlingsVereinbarungGueltig nein = nein ∧ lehrlingsVereinbarungGueltig ja = ja ∧ lehrlingseinkommenWirkt true ja = ja ∧
    lehrlingseinkommenWirkt false ja = nein ∧ lehrlingseinkommenVerdraengt (.satzung false) false = false ∧
    lehrlingseinkommenVerdraengt (.satzung false) true = true ∧ lehrlingseinkommenVerdraengt (.kollektivvertrag false) false = true ∧
    lehrlingseinkommenVerdraengt (.kollektivvertrag true) false = false := by decide

end AustrianLawLean.ArbVG.SatzungMindestlohntarif18
