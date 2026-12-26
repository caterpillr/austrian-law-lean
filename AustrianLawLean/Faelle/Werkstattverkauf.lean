import AustrianLawLean.AVRAG.Konkurrenzklausel
import AustrianLawLean.AVRAG.Betriebsuebergang
import AustrianLawLean.AVRAG.Ausbildungskosten
import AustrianLawLean.AngG.Arbeitsvertrag

/-!
# Fall 2.11: Die Werkstatt wird verkauft

## Sachverhalt

Die Kfz-Werkstatt Huber in Linz wird am 1. November 2026 an Berger verkauft; Berger führt den Betrieb
am selben Standort mit denselben Kunden, Maschinen und Mitarbeitern weiter (kein Konkursverfahren,
Berger ist kein Gesamtrechtsnachfolger). Zwei Mitarbeiter sind betroffen.

**Daniel** ist Kfz-Mechatroniker und Arbeiter, seit acht Jahren im Betrieb. Er verdient 4 300 Euro brutto im
Monat (ohne Sonderzahlungen), netto 2 900 Euro. Sein bisheriger Kollektivvertrag zahlte ihm 3 000 Euro
für die Normalarbeitszeit; der Kollektivvertrag, der bei Berger gilt, sieht 2 900 Euro vor. Im Arbeitsvertrag
steht eine Konkurrenzklausel (sechs Monate, Kfz-Branche in Oberösterreich, unterschrieben als
Volljähriger). Zum Jahr 2025 hat ihm Huber ein Hochvolt-Zertifikat für 5 400 Euro bezahlt; vor dem Kurs
unterschrieb Daniel schriftlich, mit Betrag, dass er bei eigener Kündigung die Kosten aliquot über 36 Monate
ab Ende der Ausbildung (31. Dezember 2025) zurückzahlt. Daniel kündigt zum 31. Dezember 2026 selbst,
also zwölf Monate nach dem Ende der Ausbildung.

**Sabine** ist Werkstattleiterin und Angestellte, seit 24 Jahren im Betrieb (Eintritt 2002, also noch Abfertigung alt), 5 200 Euro brutto, netto
3 300 Euro. Auch sie hat eine Konkurrenzklausel (sechs Monate, Konventionalstrafe 20 000 Euro) und eine
betriebliche Pensionszusage von Huber. Berger lehnt die Pensionszusage durch rechtzeitigen Vorbehalt ab.
Berger kündigt Sabine zum 31. Dezember 2026 ohne eine Erklärung zur Entgeltzahlung während der Beschränkung;
sie selbst hat dazu keinen Anlass gegeben. Später würde eine Abfertigung fällig: Der fiktive Anspruch am
Übergangsstichtag betrug 15 600 Euro, entstanden sind 18 000 Euro; das geschieht zwei Monate nach dem Übergang. Die
Beträge sind frei gewählt.

Berger hat Daniel einen neuen Dienstzettel ausgestellt, der aber nur Hubers alte Anschrift als Arbeitgeber
nennt (also nicht Berger).

Welche Rechte und Pflichten haben Daniel und Sabine? Und wie wäre es, wenn Sabine selbst kündigt?

## Was der Fall zeigt

Ein Verkauf berührt drei Teile des Arbeitsvertragsrechts, die bisher getrennt standen: den
Betriebsübergang (§§ 3 bis 6 AVRAG), die Konkurrenzklausel (§ 2c AVRAG für Arbeiter, §§ 36, 37 AngG für
Angestellte) und den Ausbildungskostenrückersatz (§ 2d AVRAG), dazu den Dienstzettel aus
`AngG.Arbeitsvertrag`.

* **Berger tritt ein, und das Entgelt bleibt (`betriebsuebergang`):** Berger tritt in beide
  Arbeitsverhältnisse ein (§ 3 Abs 1). Der neue Kollektivvertrag zahlt weniger (2 900 statt
  3 000 Euro); Daniels kollektivvertragliches Entgelt für die Normalarbeitszeit bleibt bei 3 000 Euro
  (§ 4 Abs 2 Satz 1). Eine Verschlechterung durch Einzelvertrag wäre bis 12 Monate nach dem Übergang
  gesperrt (§ 4 Abs 1 Satz 2).
* **Sabines Pensionszusage und ihr Widerspruch (`sabine_pension`):** Berger ist kein Gesamtrechtsnachfolger
  und hat die Zusage durch Vorbehalt abgelehnt (§ 5 Abs 1 Satz 2). Daher kann Sabine dem Übergang binnen
  eines Monats ab der Ablehnung widersprechen (§ 3 Abs 4); nach zwei Monaten nicht mehr.
* **Die Konkurrenzklausel hängt am Verdienst, nicht an der Berufsgruppe (`daniel_klausel`,
  `sabine_klausel`):** Daniel (Arbeiter, § 2c AVRAG) und Sabine (Angestellte, § 36 AngG) werden nach derselben
  Regel geprüft. Daniels 4 300 Euro liegen unter der Grenze 2026 von 4 620 Euro (20 mal 231 Euro): seine Klausel
  ist unwirksam. Sabines 5 200 Euro liegen darüber: ihre Klausel ist wirksam.
* **Wer kündigt, entscheidet über die Geltendmachung (`sabine_geltendmachung`):** Kündigt Berger Sabine
  ohne Entgelterklärung und ohne ihr Verschulden, kann er die Klausel nicht geltend machen (§ 37 Abs 2 AngG);
  kündigt sie selbst, kann er (wirksame Klausel vorausgesetzt). Die Konventionalstrafe von 20 000 Euro
  wäre nur bis zu 19 800 Euro (6 mal 3 300 Euro) wirksam (§ 37 Abs 3 AngG).
* **Daniel zahlt die Ausbildung anteilig zurück (`daniel_ausbildung`):** 5 400 Euro mal 24 von 36
  Monaten, also 3 600 Euro (§ 2d AVRAG). Hätte Berger ihn gekündigt, wäre nichts zu zahlen
  (§ 2d Abs 4 Z 5).
* **Haftung des Veräußerers (`haftung_abfertigung`):** Für Sabines Abfertigung nach dem Übergang haftet Huber
  noch mit höchstens dem fiktiven Anspruch von 15 600 Euro (§ 6 Abs 2).
* **Der Dienstzettel (`dienstzettel_neuer_arbeitgeber`):** Er muss den neuen Arbeitgeber nennen (§ 2 Abs 2 Z 1
  AVRAG); das Modell von `AngG.Arbeitsvertrag` meldet ihn als mangelhaft, wenn Z 1 fehlt. Berger muss
  nach § 3 Abs 3 Satz 2 AVRAG die Änderung der Arbeitsbedingungen unverzüglich mitteilen.

## Verwendete Normen

RIS, Fassung vom 5. Dezember 2026, CC BY 4.0. Der Wortlaut steht in den importierten Modulen: AVRAG § 2c
(`NOR40177160`), § 2d (`NOR40177161`), § 3 (`NOR40118123`), § 4 (`NOR12107362`), § 5 (`NOR40062845`),
§ 6 (`NOR40033069`), § 2 (`NOR40260833`); AngG § 36 (`NOR40177169`), § 37 (`NOR40177170`); ASVG § 45
(`NOR12113450`). Judikatur: OGH RS0082749, RS0126635, RS0112978 (Betriebsübergang), RS0124682, RS0127499
(Ausbildungskosten), RS0029953 (Konkurrenzklausel).

## Nicht modelliert

* Ob wirklich ein Betriebsübergang vorliegt (hier angenommen), Kündigungsschutz und Kündigungsanfechtung,
  die Frage, ob die Kündigung durch Berger wegen des Übergangs unzulässig ist (Unionsrecht).
* Die Höchstbeitragsgrundlage für das Jahr der Beendigung ist die von 2026 (231 Euro je Kalendertag); das
  Nettomonatsentgelt wird eingesetzt, nicht berechnet. Das Mäßigungsrecht (§ 2e AVRAG) und die Auslegung
  der Klauseln.
* Die Kündigungsfrist von Berger gegenüber Sabine (§ 20 AngG: bei 24 Dienstjahren vier Monate) und die
  Lage der Daten (Kündigung zum 31. Dezember 2026, Übergang am 1. November 2026) werden nicht geprüft;
  die Daten sind frei gewählt.
* Berechnung der Abfertigung, Lohn- und Sozialdumping (LSD-BG), Weiterbildungszeit und Bildungsteilzeit
  (AVRAG §§ 11 ff, AP 59).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Fall 2.11: Betriebsübergang, Konkurrenzklausel und Ausbildungskosten in einer Werkstatt | `betriebsuebergang`, `daniel_klausel`, `sabine_geltendmachung`, `daniel_ausbildung`

namespace AustrianLawLean.Faelle.Werkstattverkauf

open AVRAG AngG.Arbeitsvertrag ASVG.Beitragsgrundlage

/-- Teil 1: Berger tritt als Erwerber ein (kein Konkurs), Daniels Kollektivvertragsentgelt bleibt
    bei 3 000 Euro (statt 2 900 Euro nach dem neuen Kollektivvertrag), und eine Verschlechterung durch
    Einzelvertrag ist im ersten Jahr gesperrt, danach nicht mehr durch § 4 Abs 1 Satz 2. -/
theorem betriebsuebergang :
    Betriebsuebergang.eintritt true .keines = .erwerberTrittEin ∧
    Betriebsuebergang.kvEntgeltNachUebergang 300000 290000 = 300000 ∧
    Betriebsuebergang.gesperrtNachAbs1Satz2 true ⟨2026, 11, 1⟩ ⟨2027, 2, 1⟩ = true ∧
    Betriebsuebergang.gesperrtNachAbs1Satz2 true ⟨2026, 11, 1⟩ ⟨2027, 12, 1⟩ = false := by
  decide

/-- Teil 2: Berger ist kein Gesamtrechtsnachfolger und hat durch Vorbehalt abgelehnt; Sabine kann binnen
    eines Monats widersprechen (Ablehnung am 10. März 2027, Widerspruch am selben Tag), am 10. Mai nicht mehr. Hätte Berger die
    Pensionszusage übernommen und den Bestandschutz, gäbe es keinen Widerspruch. -/
theorem sabine_pension :
    Betriebsuebergang.pensionszusage false true = .abgelehnt ∧
    Betriebsuebergang.widerspruchMoeglich (AustrianLawLean.Grundlagen.Fristende.argKalender) true false ⟨2027, 3, 10⟩ ⟨2027, 3, 10⟩ = .ja ∧
    Betriebsuebergang.widerspruchMoeglich (AustrianLawLean.Grundlagen.Fristende.argKalender) true false ⟨2027, 3, 10⟩ ⟨2027, 5, 10⟩ = .nein ∧
    Betriebsuebergang.widerspruchMoeglich (AustrianLawLean.Grundlagen.Fristende.argKalender) true true ⟨2027, 3, 10⟩ ⟨2027, 3, 10⟩ = .nein := by
  decide +kernel

/-- Daniels Klausel: Arbeiter (§ 2c AVRAG), volljährig, 6 Monate, im Geschäftszweig, 4 300 Euro; die Unbilligkeit ist
    ausdrücklich verneint (Annahme dieses Falls, eine Wertung). -/
def danielKlausel : Konkurrenzklausel.Klausel :=
  { grundlage := .avrag, minderjaehrigBeiAbschluss := false, dauerMonate := 6,
    imGeschaeftszweig := true, unbilligeErschwerung := .nein, entgeltLetzterMonat := 430000 }

/-- Sabines Klausel: Angestellte (§ 36 AngG), sonst gleich, 5 200 Euro. -/
def sabineKlausel : Konkurrenzklausel.Klausel :=
  { danielKlausel with grundlage := .angG, entgeltLetzterMonat := 520000 }

/-- Teil 3: Daniels Klausel liegt unter der Entgeltgrenze 2026 (4 620 Euro) und ist unwirksam; Sabines
    liegt darüber und ist wirksam. Mit 4 620 Euro wäre auch Daniel nicht gebunden, mit einem Cent mehr
    schon. -/
theorem daniel_klausel :
    Konkurrenzklausel.entgeltgrenze2026 = 462000 ∧
    Konkurrenzklausel.pruefe hbgTag2026 danielKlausel = .unwirksamEntgeltgrenze ∧
    Konkurrenzklausel.pruefe hbgTag2026 { danielKlausel with entgeltLetzterMonat := 462000 }
      = .unwirksamEntgeltgrenze ∧
    Konkurrenzklausel.pruefe hbgTag2026 { danielKlausel with entgeltLetzterMonat := 462001 }
      = .wirksam := by
  decide

theorem sabine_klausel :
    Konkurrenzklausel.pruefe hbgTag2026 sabineKlausel = .wirksam ∧
    Konkurrenzklausel.pruefe hbgTag2026 { sabineKlausel with grundlage := .avrag } = .wirksam := by
  decide

/-- Teil 4: Kündigt Berger Sabine ohne Verschulden und ohne Erklärung, kann er die Klausel nicht geltend
    machen; kündigt Sabine selbst (der Arbeitgeber gab keinen Anlass), kann er es; erklärt er die
    Entgeltzahlung, kann er es auch bei seiner Kündigung. Die Strafe von 20 000 Euro ist bei 3 300 Euro netto
    nur bis 19 800 Euro wirksam. -/
theorem sabine_geltendmachung :
    Konkurrenzklausel.kannGeltendMachen
      { agGabAnlass := false, agLoeste := true, anGabAnlass := false, agErklaertEntgelt := false }
      = false ∧
    Konkurrenzklausel.kannGeltendMachen
      { agGabAnlass := false, agLoeste := false, anGabAnlass := false, agErklaertEntgelt := false }
      = true ∧
    Konkurrenzklausel.kannGeltendMachen
      { agGabAnlass := false, agLoeste := true, anGabAnlass := false, agErklaertEntgelt := true }
      = true ∧
    Konkurrenzklausel.wirksameStrafe 330000 2000000 = 1980000 := by
  decide

/-- Daniels Ausbildungsvereinbarung: schriftlich vor dem Kurs mit Betrag, aliquot über 36 Monate,
    5 400 Euro. -/
def danielAusbildung : Ausbildungskosten.Vereinbarung :=
  { schriftlich := true, vorAusbildungMitHoehe := true, ausbildungskosten := true,
    minderjaehrig := false, zustimmungVertreter := false, aliquotVereinbart := true,
    bindungMonate := 36, besondererFall := false, kosten := 540000, freigestellt := false,
    fortgezahltesEntgelt := 0 }

/-- Teil 5: Bei eigener Kündigung nach 12 Monaten zahlt Daniel 3 600 Euro zurück; bei Kündigung durch den
    Arbeitgeber nichts; ohne Aliquotierung gar nichts. -/
theorem daniel_ausbildung :
    Ausbildungskosten.rueckersatz danielAusbildung .kuendigungDurchAN 12 = .betrag 360000 ∧
    Ausbildungskosten.rueckersatz danielAusbildung (.kuendigungDurchAG false) 12
      = .keiner .endeSchliesstAus ∧
    Ausbildungskosten.rueckersatz { danielAusbildung with aliquotVereinbart := false }
      .kuendigungDurchAN 12 = .keiner .nichtAliquot := by
  decide

/-- Teil 6: Huber haftet für Sabines später entstehende Abfertigung zwei Monate nach dem Übergang nur mit
    dem fiktiven Anspruch von 15 600 Euro (entstanden sind 18 000 Euro); nach sechs Jahren gar nicht. -/
theorem haftung_abfertigung :
    Betriebsuebergang.veraeussererHaftungAbfertigung ⟨2026, 11, 1⟩ ⟨2027, 1, 1⟩ 1560000 1800000 = 1560000 ∧
    Betriebsuebergang.veraeussererHaftungAbfertigung ⟨2026, 11, 1⟩ ⟨2032, 11, 1⟩ 1560000 1800000 = 0 := by
  decide

/-- Bergers Dienstzettel für Daniel: alle Pflichtangaben, nur die Angabe des Arbeitgebers (Z 1) nennt
    noch Huber, im Modell also „fehlt“. -/
def dienstzettelBerger : DienstzettelInhalt :=
  { z1Arbeitgeber := false, z2Arbeitnehmer := true, z3Beginn := true, istBefristet := false,
    z4EndeBeiBefristung := false, z5KuendigungUndVerfahren := true, z6ArbeitsortUndSitz := true,
    z7Einstufung := true, z8VerwendungUndBeschreibung := true, z9GrundgehaltBetragsmaessig := true,
    z9WeitereEntgeltUndFaelligkeit := true, z10Urlaubsausmass := true, z11Normalarbeitszeit := true,
    z12KollektivvertragUndAuflageraum := true, z13SvTraegerUndBvKasse := true,
    probezeitVereinbart := false, z14ProbezeitDauerUndBedingungen := false,
    fortbildungsAnspruchVorhanden := false, z15Fortbildung := false, auslandUeber1Monat := false,
    abs3AlleSechsAuslandsangaben := false }

/-- Teil 7: Der Dienstzettel ist wegen Z 1 mangelhaft; mit richtigem Arbeitgeber hätte er keinen Mangel.
    Daniels Kündigungsfrist als Arbeitnehmer wäre ein Monat, die des Arbeitgebers bei acht vollendeten
    Dienstjahren drei Monate (Anschluss an `AngG.Arbeitsvertrag`). -/
theorem dienstzettel_neuer_arbeitgeber :
    dienstzettelMaengel dienstzettelBerger = [.z1ArbeitgeberFehlt] ∧
    dienstzettelMaengel { dienstzettelBerger with z1Arbeitgeber := true } = [] ∧
    gesetzlicheAnFrist .arbeiter 8 = .monate 1 ∧
    gesetzlicheAgFrist .arbeiter 8 = .monate 3 := by
  decide

end AustrianLawLean.Faelle.Werkstattverkauf
