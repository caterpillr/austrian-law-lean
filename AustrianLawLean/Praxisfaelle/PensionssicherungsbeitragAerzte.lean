import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.StGG.Eigentum

/-!
# Praxisfall 32: Pensionssicherungsbeitrag im Wohlfahrtsfonds der Ärztekammer (VfGH E3591/2025, Ablehnung der Behandlung)

Ein Arzt wendet sich gegen die Höhe seiner Altersversorgungsleistungen und gegen Pensionssicherungsbeiträge, die nach § 109 Abs 8 des Ärztegesetzes 1998 und den §§ 25a und 26a der Satzung des Wohlfahrtsfonds der Ärztekammer für Tirol von Versorgungsleistungen einbehalten werden. Der VfGH **lehnt die Behandlung der Beschwerde ab** und tritt sie an den Verwaltungsgerichtshof ab.
**Das ist keine Sachentscheidung.** Der Fall rechnet nach, was das Modell (`StGG/Eigentum.lean`) mit den Wertungen ergibt, die der VfGH in der Begründung der Ablehnung nennt, und die Zahl der Entscheidung (Obergrenze 20 % der betroffenen Versorgungsleistung). Er sagt nicht, dass die Beiträge verfassungsmäßig sind: Die Ablehnung beruht darauf, dass die Beschwerde „keine hinreichende Aussicht auf Erfolg“ hat.

## Entscheidung

* **Gericht, Geschäftszahl, Datum:** VfGH E3591/2025, 29. 9. 2026 (ein Dienstag)
* **ECLI:** ECLI:AT:VFGH:2026:E3591.2025
* **RIS-Dokumentnummer:** JFT_20260929_25E03591_00 (Rechtssatz: JFR_20260929_25E03591_01)
* **Tragende Stelle (Volltext, Rn 6):** „[…] weil der mit den in Rede stehenden Vorschriften bewirkte Eingriff in erworbene Altersversorgungsleistungen keine hohe Intensität aufweist und im Hinblick auf das damit verfolgte Ziel (siehe §109 Abs8 ÄrzteG 1998) gerechtfertigt und verhältnismäßig ausgestaltet ist“ (mit Verweisen auf VfSlg 19.722/2012, 18.806/2009, 20.088/2016).
* **Spruch:** „Die Behandlung der Beschwerde wird abgelehnt.“ und „Die Beschwerde wird dem Verwaltungsgerichtshof zur Entscheidung abgetreten“.

## Sachverhalt

Nach der Begründung der Entscheidung (kein eigener Akt, nur die Wiedergabe): Die Beschwerde richtet sich gegen eine Entscheidung des Landesverwaltungsgerichts Tirol über die Höhe zustehender Altersversorgungsleistungen für Ärzte und rügt die Verletzung in den Rechten auf Unversehrtheit des Eigentums (Art 5 StGG, Art 1 des 1. ZP), auf Gleichheit (Art 7 Abs 1 B-VG, Art 2 StGG) und auf ein Verfahren vor dem gesetzlichen Richter
(Art 83 Abs 2 B-VG). Die Pensionssicherungsbeiträge nach den §§ 25a und 26a der Satzung (Fassung der Satzungsänderung vom 4. Dezember 2024) betreffen „Ergänzungsrente“ und „Individualrente“, die zur „Grundleistung“ hinzutreten, und sind „mit einer Höhe von maximal 20 % der betroffenen Versorgungsleistung gedeckelt“. Nach § 109 Abs 8 ÄrzteG 1998 darf der Pensionssicherungsbeitrag
„höchstens 20 vH der Pensionsleistung der jeweils betroffenen Gruppe betragen“ (Wortlaut RIS, `NOR40250637`; die weiteren Voraussetzungen des Abs 8 sind hier nicht nachgerechnet).

## Wertungen des Gerichts

* **Eigentumsbeschränkung:** Der VfGH spricht von einem „Eingriff in erworbene Altersversorgungsleistungen“ mit „keine hohe Intensität“, nicht von einer Enteignung. Das Modell setzt: kein Entzug des Eigentumsrechts, keine Vermögensverschiebung im Sinn einer Enteignung, keine Wirkung wie eine Entziehung (`nein`). **Annahme des Modells**: Der VfGH nimmt hier keine Einordnung als Beschränkung oder Enteignung vor.
* **Gesetz, Ziel, Verhältnismäßigkeit (Wertung des VfGH in der Begründung der Ablehnung):** Die Beiträge haben ihre Grundlage in § 109 Abs 8 und der Satzung; das verfolgte Ziel ist „gerechtfertigt“; die Ausgestaltung ist „verhältnismäßig“. Das Modell setzt die Grundlage und das öffentliche Interesse auf `ja` und verteilt die Gesamtwertung „verhältnismäßig“ auf die drei Teile (alle `ja`); der VfGH nennt die Teile nicht einzeln.
* **Entschädigung:** nicht Gegenstand (`offen`).

## Ergebnis

Spruch: Ablehnung der Behandlung, Abtretung an den Verwaltungsgerichtshof; **keine Entscheidung zur Sache**. Das Modell kommt mit den Wertungen aus der Begründung zu `gerechtfertigt` (`ergebnis_nach_e3591`); bei offenen Wertungen bleibt es `offen` (`ohne_wertungen_offen`). Die Zahl: Ein Beitrag im Rahmen des Deckels (höchstens 20 % der Versorgungsleistung)
(`deckel`); die Rechenregel gilt für den Höchstbetrag, nicht für die Frage, ob der Beitrag im Einzelfall verhältnismäßig ist.

## Verwendete Module

* `AustrianLawLean.StGG.Eigentum`: `pruefeEigentum`, `Eingriffsfall`, `Massnahme`
* `AustrianLawLean.Grundlagen.Datum`: `toTag`, `wochentag`

## Nicht nachgerechnet

* Die weiteren Voraussetzungen in § 109 Abs 8 (Unterdeckung durch zwei unabhängige Gutachten, kein Absenken des Beitrags in den letzten fünf Jahren, Höchstgrenze im Verhältnis zum nicht pensionswirksamen Beitrag), der Gleichheitssatz und der Vertrauensschutz nach § 80c ÄrzteG 1998, die Behördeneigenschaft des Verwaltungsausschusses, die Beitragspflicht der Kammerangehörigen nach § 109 Abs 1 und
  die Entscheidung VfSlg 19.722/2012 (nur zitiert).
* Wie der Verwaltungsgerichtshof entscheidet: nicht bekannt.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Praxisfaelle.PensionssicherungsbeitragAerzte

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.StGG.Eigentum

/-- Die Satzungsänderung (Mittwoch, 4. 12. 2024) und die Entscheidung (Dienstag, 29. 9. 2026): 664 Tage dazwischen. Grenzen: Der Tag vor der Entscheidung (28. 9.) liegt 663 Tage, der Tag danach (30. 9.) 665 Tage nach der Satzungsänderung. -/
theorem datum_und_wochentage :
    (Datum.mk 2024 12 4).wochentag = 2 ∧ (Datum.mk 2026 9 29).wochentag = 1 ∧
    (Datum.mk 2026 9 29).toTag - (Datum.mk 2024 12 4).toTag = 664 ∧
    (Datum.mk 2026 9 28).toTag - (Datum.mk 2024 12 4).toTag = 663 ∧ (Datum.mk 2026 9 30).toTag - (Datum.mk 2024 12 4).toTag = 665 := by
  decide

/-- Der Deckel nach § 109 Abs 8 und der Satzung: Der Beitrag (in Cent) beträgt höchstens 20 % der betroffenen Versorgungsleistung (in Cent). -/
def imDeckel (versorgungCent beitragCent : Nat) : Bool := decide (beitragCent * 100 ≤ versorgungCent * 20)

/-- Beispielrechnung (Annahme der Zahlen): Bei einer Versorgungsleistung von 1.500 € (150 000 Cent) ist der höchste zulässige Beitrag 300 € (30 000 Cent); 30 000 Cent sind im Deckel, 30 001 nicht. Auch 0 Cent sind im Deckel,
    und derselbe Beitrag ist bei einer höheren Leistung im Deckel (3.000 €), bei einer niedrigeren (1.499,99 €) nicht. -/
theorem deckel :
    imDeckel 150000 30000 = true ∧ imDeckel 150000 30001 = false ∧ imDeckel 150000 0 = true ∧
    imDeckel 300000 30001 = true ∧ imDeckel 149999 30000 = false := by
  decide

/-- Die Maßnahme nach der Annahme des Modells: eine Eigentumsbeschränkung (keine Enteignung). -/
def beitrag : Massnahme :=
  { eigentumsrechtEntzogen := .nein, vermoegensverschiebung := .nein, wirkungWieEntziehung := .nein }

/-- Der Sachverhalt mit den Wertungen aus der Begründung der Ablehnung: Grundlage `ja`, Ziel `ja`, verhältnismäßig `ja` (verteilt auf die drei Teile). Der Beschwerdeführer ist ein Arzt (natürliche Person); Art 5 StGG gilt für jedermann. -/
def sachverhaltE3591 : Eingriffsfall :=
  { massnahme := beitrag, eingriff := true, eigentumGeschuetzt := .ja, gesetzlicheGrundlage := .ja, oeffentlichesInteresse := .ja,
    wirtschaftlicheInteressenBeruecksichtigt := .ja, wirtschaftlichZumutbar := .ja, sonstigeAbwaegung := .ja }

/-- Das Ergebnis mit den Wertungen aus der Begründung: gerechtfertigt; die Entschädigung ist offen (nicht Gegenstand). Der Spruch lautet aber auf Ablehnung der Behandlung. -/
theorem ergebnis_nach_e3591 :
    pruefeEigentum sachverhaltE3591 =
      { einordnung := .eigentumsbeschraenkung, ergebnis := .gerechtfertigt, entschaedigung := .offen } := by
  decide

/-- Ohne die Wertungen des Gerichts (Voreinstellung) bleibt es offen: Das Modell entscheidet nicht über die Verhältnismäßigkeit der Beiträge. Fehlt die Grundlage, ist der Eingriff verletzt; fehlt das öffentliche Interesse, ebenfalls. -/
theorem ohne_wertungen_offen :
    (pruefeEigentum { massnahme := beitrag, eingriff := true, eigentumGeschuetzt := .ja, gesetzlicheGrundlage := .ja }).ergebnis = .offen .ziel ∧
    (pruefeEigentum { sachverhaltE3591 with gesetzlicheGrundlage := .nein }).ergebnis = .verletzt .keineGesetzlicheGrundlage ∧
    (pruefeEigentum { sachverhaltE3591 with oeffentlichesInteresse := .nein }).ergebnis = .verletzt .keinLegitimesZiel ∧
    (pruefeEigentum { sachverhaltE3591 with wirtschaftlichZumutbar := .offen }).ergebnis = .offen .verhaeltnismaessigkeit := by
  decide

end AustrianLawLean.Praxisfaelle.PensionssicherungsbeitragAerzte
