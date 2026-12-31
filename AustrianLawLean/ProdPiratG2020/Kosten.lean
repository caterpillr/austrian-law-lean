import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Produktpirateriegesetz 2020: Einverständnis, Einziehung, Kosten und Inkrafttreten (§§ 3, 4, 5, 8 Abs 1)

Das Produktpirateriegesetz 2020 (Gesetzesnummer 20010791) führt die EU-Produktpiraterie-Verordnung (EU) Nr. 608/2013
(im Gesetz „EU-Produktpiraterie-Verordnung 2014“) für Österreich durch. Es betrifft Waren, die Zollbehörden wegen
Verdachts auf Verletzung geistigen Eigentums zurückhalten. Die Verordnung selbst (Antrag, Art 5, 17, 18, 24)
ist nicht gelesen; das Modul nimmt ihre Voraussetzungen als Eingaben. Gelesen sind Art 23 und 26 (Fristen für die Antwort auf die
Zurückhaltung; `widerspruchsfristArbeitstage`), Fassung aus CELLAR, abgerufen am 31. Dezember 2026.

Fassung: RIS, Dokumentnummern je Paragraph in Kraft am 29. Dezember 2026: § 1 `NOR40218969`, § 2 `NOR40218970`,
§ 3 `NOR40218971`, § 4 `NOR40218972`, § 5 `NOR40218973`, § 6 `NOR40218974`, § 7 `NOR40218975`, § 8 `NOR40218976`;
alle seit 1. Juli 2020, ohne frühere Fassung.

Zitat (Wortlaut in Kraft):
* **§ 3:** „gilt dies als Einverständnis zur Vernichtung der Waren“, wenn weder der Anmelder noch der Besitzer der Waren eine
  Zustimmung übermittelt oder fristgerecht einen Widerspruch übermittelt haben.
* **§ 4:** Eine Sicherheit „unterliegt an Stelle der Waren der Einziehung, wenn in einem Verfahren … festgestellt wird“, dass eines der
  Rechte verletzt ist (Geschmacksmuster, Patent, Gebrauchsmuster, Topografie eines Halbleitererzeugnisses, Sortenschutzrecht).
* **§ 5 Abs 1:** „gilt dies nur dann, wenn ein Antrag auf Tätigwerden nach Art. 5 Abs. 3 der EU-Produktpiraterie-Verordnung 2014 gestellt wird“
  (Fälle des Art. 18 Abs. 1).
* **§ 5 Abs 3:** „kann Abstand genommen werden, wenn der behördliche Verwaltungsaufwand außer Verhältnis zur Höhe der festzusetzenden Kosten steht“.
* **§ 8 Abs 1:** „Dieses Bundesgesetz tritt am 1. Juli 2020 in Kraft.“

Lesarten (nicht im Wortlaut entschieden):
* **Frist in Arbeitstagen.** Art 23 Abs 1 Buchst c (zehn Arbeitstage, bei verderblichen Waren drei) und Art 26 Abs 5 und 6 (Kleinsendungen,
  zehn Arbeitstage) zählen ab der Mitteilung über die Aussetzung oder Zurückhaltung. Wie Arbeitstage gezählt werden (VO (EWG, Euratom)
  Nr. 1182/71), ist nicht gelesen; das Modell gibt nur die Anzahl, nicht das Ende.
* **„weder … noch … oder fristgerecht“ in § 3.** Die Fiktion setzt voraus, dass weder der Anmelder noch der Besitzer eine Zustimmung
  übermittelt hat und keiner von beiden fristgerecht widersprochen hat. Ein verspäteter Widerspruch verhindert die Fiktion nicht. Die Frist
  steht in der EU-Verordnung (Art 23 Abs 1 bzw. 26 Abs 3) und ist als Eingabe `widerspruchFristgerecht` angenommen.
  Solange die Frist läuft, greift die Fiktion noch nicht (`fristLaeuft`).
* **Vorgänge vor dem 1. Juli 2020.** Eine Übergangsbestimmung hat das Gesetz nicht. Ob § 5 Kosten erfasst, die aus einer Zurückhaltung
  vor dem Inkrafttreten stammen, ist offen (Eingabe `zurueckgehaltenVorInkrafttreten`).
* **„wenn“ in § 4.** Die Einziehung der Sicherheit setzt die festgestellte Verletzung voraus. Ob sie ohne Feststellung ausgeschlossen
  ist, sagt der Text nicht: ohne Feststellung ist das Ergebnis `offen`, nie `nein`.
* **Kosten nach § 5 Abs 1.** Der Ersatz trifft den Inhaber der Entscheidung, die dem Antrag stattgibt. Die Kosten sind nur ab dem Zeitpunkt
  der Zurückhaltung oder der Aussetzung der Überlassung zu ersetzen; das Modell liest das als notwendige Bedingung.
* **Abs 3 als Befugnis.** „kann … Abstand genommen werden“ ist eine Befugnis der Behörde, keine Pflicht zum Absehen: liegt das Missverhältnis vor,
  ist der Ersatz `ermessen`, nicht `keinErsatz`.

Rechtsprechung: Abfragen am 29. Dezember 2026. Titel ‚Produktpirateriegesetz‘ ohne Treffer; ‚PPG 2020 § 5‘ ohne Treffer; ‚Produktpiraterie Kosten Zollbehörde‘ mit drei Treffern, die nicht einschlägig sind: OGH 4 Ob 173/00w (2000) prüft die Verordnung (EG) Nr. 3295/94 und damit das frühere Recht, nicht dieses Gesetz (nicht übernommen); VwGH Ro 2017/15/0022 betrifft die Einfuhrumsatzsteuer; VfGH A 13/07 betrifft das Markenrecht und die Warenverkehrsfreiheit. ‚Produktpiraterie Sicherheit frühzeitige Überlassung Einziehung‘ und ‚Produktpiraterie-Verordnung Vernichtung Zustimmung‘ ohne Treffer, ebenso ‚Zollrecht Verwaltungsabgaben Zolllager § 104 ZollR-DG‘.

## Geltungsbeginn

Das Gesetz tritt am 1. Juli 2020 in Kraft (§ 8 Abs 1) und hat keine Übergangsbestimmung; das Produktpirateriegesetz 2004 tritt damit außer
Kraft (§ 8 Abs 2) und ist nicht gelesen. `inKraft` sagt nur, ob dieses Gesetz an einem Tag schon in Kraft ist. Für die Kosten aus einer
Zurückhaltung vor diesem Tag gibt `kostenersatz` `offen`.

## Befunde

* Vor dem 1. Juli 2020 ist dieses Gesetz nicht in Kraft (`inKraft`, Beispiel 30. Juni 2020 und 1. Juli 2020).
* Ersatz der Kosten gibt es nie vor der Zurückhaltung (`ppg_ersatz_nur_ab_zurueckhaltung`). Im Fall des Art 18 Abs 1 der Verordnung
  gibt es ohne Antrag nach Art 5 Abs 3 keinen Ersatz nach § 5 Abs 1 (Beispiel).
* Das Modell zieht die Sicherheit (§ 4) nur bei festgestellter Verletzung ein (`ppg_einziehung_nur_mit_feststellung`); ohne
  Feststellung ist das Ergebnis `offen`, nicht `nein`.

## Nicht modelliert

* Die Verwaltungsabgaben selbst (§ 104 ZollR-DG): Höhe nicht gelesen; `lagerabgabe` sagt, wer sie trägt, und ob die Absehensbefugnis greift.
* Die Verordnung (EU) Nr. 608/2013 im Übrigen: Antrag, Bestätigung des Rechteinhabers und Klage nach Art 23, die Bedingungen des Art 26
  Abs 1, Art 24 Abs 2 Buchst a. Nur die Eingaben der Anwendung werden angenommen.
* Das Zollrecht als Auffang (§ 1 Abs 2 mit § 2 Abs 1 ZollR-DG) und die Zolldienststelle (§ 2): Organisation.
* Vollziehung (§ 6) und der jährliche Bericht an den Nationalrat (§ 7 Abs 2): ohne Rechtsfolge für Betroffene.
* Das Außerkrafttreten des Produktpirateriegesetzes 2004 (§ 8 Abs 2): nicht gelesen.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: §§ 3, 4, 5, 8 Abs 1 Produktpirateriegesetz 2020 (Einverständnis, Einziehung, Kosten, Inkrafttreten) | `kostenersatz`, `einziehungFolge`

namespace AustrianLawLean.ProdPiratG2020.Kosten

open Grundlagen.Wertung Grundlagen.Wertung.Wertung

/-- Inkrafttreten nach § 8 Abs 1: 1. Juli 2020.
    @key 20010791/p8/abs1 -/
def inkrafttreten : Grundlagen.Datum := ⟨2020, 7, 1⟩

/-- Ist dieses Gesetz am Tag `d` in Kraft? Nur die Frage nach diesem Gesetz; das frühere Recht ist nicht gelesen. -/
def inKraft (d : Grundlagen.Datum) : Bool := Grundlagen.Datum.le inkrafttreten d

/-- Nach welchem Artikel die Waren behandelt werden. -/
inductive Zollverfahren where
  /-- Art 23 der Verordnung; `verderblich`: verderbliche Waren. -/
  | allgemein (verderblich : Bool)
  /-- Art 26: Kleinsendungen (nur nicht verderbliche Waren, auf Antrag des Rechteinhabers). -/
  | kleinsendung
  deriving DecidableEq, Repr

/-- Arbeitstage nach der Mitteilung, in denen Anmelder oder Besitzer zustimmen oder widersprechen können (Art 23 Abs 1 Buchst c, Art 26
    Abs 5 und 6 VO (EU) Nr. 608/2013). -/
def widerspruchsfristArbeitstage : Zollverfahren → Nat
  | .allgemein true => 3
  | .allgemein false => 10
  | .kleinsendung => 10

/-- Ergebnis der Vernichtungsfiktion nach § 3. Ohne Mitteilung nach Art 23 Abs 1 oder 26 Abs 3 der Verordnung greift § 3 nicht. -/
inductive Einverstaendnis where
  /-- Gilt als Einverständnis zur Vernichtung. -/
  | einverstanden
  /-- Eine Zustimmung oder ein fristgerechter Widerspruch liegt vor: die Fiktion greift nicht. -/
  | nichtFiktiv
  /-- Keine Mitteilung: § 3 ist nicht anwendbar. -/
  | nichtAnwendbar
  /-- Die Frist läuft noch: die Fiktion ist noch nicht eingetreten. -/
  | fristLaeuft
  deriving DecidableEq, Repr

/-- § 3 mit der Mitteilung, dem Ablauf der Frist nach Art 23 Abs 1 bzw. 26 Abs 3 der Verordnung und der Frage, ob eine Zustimmung oder
    ein fristgerechter Widerspruch von Anmelder oder Besitzer vorliegt.
    @key 20010791/p3 -/
def vernichtungFiktion (mitteilung fristAbgelaufen zustimmungEingegangen widerspruchFristgerecht : Bool) : Einverstaendnis :=
  if !mitteilung then .nichtAnwendbar
  else if zustimmungEingegangen || widerspruchFristgerecht then .nichtFiktiv
  else if !fristAbgelaufen then .fristLaeuft
  else .einverstanden

/-- Eingaben zu § 4: Sicherheit geleistet, Verletzung festgestellt, verletztes Recht unter den genannten (Geschmacksmuster, Patent,
    Gebrauchsmuster, Topografie, Sortenschutz). -/
structure Sicherheit where
  /-- Eine Sicherheit nach Art 24 Abs 2 Buchst a der Verordnung ist geleistet. -/
  sicherheitGeleistet : Bool
  /-- In einem Verfahren ist festgestellt, dass das Recht verletzt ist. -/
  verletzungFestgestellt : Bool
  /-- Das verletzte Recht ist eines der in § 4 genannten Rechte. -/
  rechtsartGenannt : Bool
  deriving Repr

/-- Ergebnis für die Sicherheit nach § 4. -/
inductive Einziehung where
  /-- Die Sicherheit unterliegt der Einziehung. -/
  | einziehung
  /-- Keine Sicherheit geleistet: § 4 hat nichts zu regeln. -/
  | keineSicherheit
  /-- Das Recht ist nicht unter den genannten: der Text regelt den Fall nicht (nicht „erlaubt“). -/
  | nichtGeregelt
  /-- Die Feststellung der Verletzung fehlt noch: die Frage bleibt offen. -/
  | offen
  deriving DecidableEq, Repr

/-- § 4: die Sicherheit wird eingezogen, wenn in einem Verfahren die Verletzung festgestellt wird.
    @key 20010791/p4 -/
def Sicherheit.einziehungFolge (s : Sicherheit) : Einziehung :=
  if !s.sicherheitGeleistet then .keineSicherheit
  else if !s.rechtsartGenannt then .nichtGeregelt
  else if s.verletzungFestgestellt then .einziehung
  else .offen

/-- Gründe, aus denen die Kosten nach § 5 Abs 1 entstehen (Art 18 Abs 1 mit der Sonderbedingung, sonst die übrigen Fälle).
    @nicht-modelliert 20010791/p1/abs1: Gegenstand und Durchführung der Verordnung (EU) Nr. 608/2013
    @nicht-modelliert 20010791/p1/abs2: Verweis auf das Zollrecht (§ 2 Abs 1 ZollR-DG), subsidiär, ohne eigene Regel
    @nicht-modelliert 20010791/p2: Einrichtung der zuständigen Zolldienststelle (Organisation)
    @nicht-modelliert 20010791/p6: Vollziehung durch die Bundesminister
    @nicht-modelliert 20010791/p7/abs1: Verweis auf die jeweils geltende Fassung der Verordnung
    @nicht-modelliert 20010791/p7/abs2: jährlicher Bericht an den Nationalrat ohne Rechtsfolge für Betroffene
    @nicht-modelliert 20010791/p8/abs2: Außerkrafttreten des Produktpirateriegesetzes 2004 (nicht gelesen) -/
structure Kosten where
  /-- Der Adressat ist Inhaber der Entscheidung, die einem Antrag auf Tätigwerden stattgibt. -/
  inhaber : Bool
  /-- Die Kosten sind ab der Zurückhaltung oder der Aussetzung der Überlassung entstanden. -/
  abZurueckhaltung : Bool
  /-- Die Kosten sind dem Bund oder einer im Auftrag des Bundes handelnden Partei entstanden (Art 17, 18, 19, 23, 26 nach § 5 Abs 1). -/
  kostenFallenAnBund : Bool
  /-- Die Kosten beruhen auf Art 18 Abs 1 der Verordnung. -/
  art18 : Bool
  /-- Es ist ein Antrag nach Art 5 Abs 3 der Verordnung gestellt. -/
  antragArt5Abs3 : Bool
  /-- Der behördliche Verwaltungsaufwand steht außer Verhältnis zur Höhe der Kosten (§ 5 Abs 3). Unbekannt ist `offen`. -/
  aufwandUnverhaeltnismaessig : Wertung
  /-- Die Zurückhaltung oder Aussetzung der Überlassung war vor dem 1. Juli 2020. -/
  zurueckgehaltenVorInkrafttreten : Bool
  deriving Repr

/-- Ergebnis für den Kostenersatz nach § 5 Abs 1 und 3. -/
inductive Ersatz where
  /-- Der Inhaber hat die Kosten zu ersetzen. -/
  | ersatzPflicht
  /-- Keine Ersatzpflicht nach diesem Paragraphen. -/
  | keinErsatz
  /-- Die Behörde kann vom Ersatz absehen (§ 5 Abs 3): Ermessen. -/
  | ermessen
  /-- Der Adressat ist nicht der Inhaber der Entscheidung: § 5 Abs 1 trifft ihn nicht. -/
  | nichtAdressat
  /-- Der Verwaltungsaufwand ist nicht entschieden, oder die Zurückhaltung war vor dem Inkrafttreten. -/
  | offen
  deriving DecidableEq, Repr

/-- § 5 Abs 1 und 3: Kostenersatz beim Inhaber der Entscheidung ab der Zurückhaltung; im Fall des Art 18 Abs 1 nur mit Antrag nach
    Art 5 Abs 3; bei einem außer Verhältnis stehenden Aufwand kann die Behörde absehen.
    @key 20010791/p5/abs1
    @key 20010791/p5/abs3 -/
def kostenersatz (k : Kosten) : Ersatz :=
  if !k.inhaber then .nichtAdressat
  else if !k.abZurueckhaltung then .keinErsatz
  else if !k.kostenFallenAnBund then .keinErsatz
  else if k.art18 && !k.antragArt5Abs3 then .keinErsatz
  else if k.zurueckgehaltenVorInkrafttreten then .offen
  else match k.aufwandUnverhaeltnismaessig with
    | ja => .ermessen
    | nein => .ersatzPflicht
    | offen => .offen

/-- Ergebnis für die Verwaltungsabgaben nach § 5 Abs 2. -/
inductive Lagerabgabe where
  /-- Der Inhaber hat die Abgaben nach § 104 ZollR-DG zu entrichten. -/
  | pflicht
  /-- Die Behörde kann vom Ersatz absehen (§ 5 Abs 3): Ermessen. -/
  | ermessen
  /-- Der Aufwand ist nicht entschieden. -/
  | offen
  /-- Der Fall des § 5 Abs 2 liegt nicht vor: der Text regelt ihn nicht. -/
  | nichtGeregelt
  /-- Der Adressat ist nicht der Inhaber. -/
  | nichtAdressat
  deriving DecidableEq, Repr

/-- § 5 Abs 2: Lagerung in einem öffentlichen Zoll- oder Verwahrungslager der Zollbehörde, in Durchführung einer Maßnahme nach Abs 1.
    Nach § 5 Abs 3 gilt die Absehensbefugnis auch für Abs 2. Höhe der Abgaben nicht gelesen.
    @key 20010791/p5/abs2 -/
def lagerabgabe (inhaber inDurchfuehrung zollLager : Bool) (aufwand : Wertung) : Lagerabgabe :=
  if !inhaber then .nichtAdressat
  else if !(inDurchfuehrung && zollLager) then .nichtGeregelt
  else match aufwand with
    | ja => .ermessen
    | nein => .pflicht
    | offen => .offen

/-- Ein Beispiel: Inhaber, ab der Zurückhaltung, kein Art-18-Fall, Aufwand nicht außer Verhältnis. -/
def musterKosten : Kosten :=
  { inhaber := true, abZurueckhaltung := true, kostenFallenAnBund := true, art18 := false, antragArt5Abs3 := false,
    aufwandUnverhaeltnismaessig := nein, zurueckgehaltenVorInkrafttreten := false }

example : widerspruchsfristArbeitstage (.allgemein false) = 10 ∧ widerspruchsfristArbeitstage (.allgemein true) = 3 ∧
    widerspruchsfristArbeitstage .kleinsendung = 10 := by decide
example : inKraft ⟨2020, 6, 30⟩ = false := rfl
example : inKraft ⟨2020, 7, 1⟩ = true := rfl
example : vernichtungFiktion true true false false = .einverstanden := rfl
example : vernichtungFiktion true false false false = .fristLaeuft := rfl
example : vernichtungFiktion true true false true = .nichtFiktiv := rfl
example : vernichtungFiktion false true false false = .nichtAnwendbar := rfl
example : kostenersatz { musterKosten with zurueckgehaltenVorInkrafttreten := true } = .offen := rfl
example : (Sicherheit.einziehungFolge ⟨true, false, true⟩) = .offen := rfl
example : (Sicherheit.einziehungFolge ⟨true, true, true⟩) = .einziehung := rfl
example : (Sicherheit.einziehungFolge ⟨true, true, false⟩) = .nichtGeregelt := rfl
example : kostenersatz musterKosten = .ersatzPflicht := rfl
example : kostenersatz { musterKosten with art18 := true } = .keinErsatz := rfl
example : kostenersatz { musterKosten with art18 := true, antragArt5Abs3 := true } = .ersatzPflicht := rfl
example : kostenersatz { musterKosten with aufwandUnverhaeltnismaessig := ja } = .ermessen := rfl
example : kostenersatz { musterKosten with aufwandUnverhaeltnismaessig := offen } = .offen := rfl
example : kostenersatz { musterKosten with abZurueckhaltung := false } = .keinErsatz := rfl
example : kostenersatz { musterKosten with kostenFallenAnBund := false } = .keinErsatz := rfl
example : lagerabgabe true true true nein = .pflicht := rfl
example : lagerabgabe true true true ja = .ermessen := rfl
example : lagerabgabe true false true nein = .nichtGeregelt := rfl

/-- Vor der Zurückhaltung gibt es keinen Ersatz nach § 5 Abs 1 (notwendige Bedingung „ab dem Zeitpunkt“). -/
theorem ppg_ersatz_nur_ab_zurueckhaltung (k : Kosten) (h : kostenersatz k = .ersatzPflicht) : k.abZurueckhaltung = true := by
  cases hz : k.abZurueckhaltung
  · unfold kostenersatz at h
    split at h
    · simp at h
    · simp [hz] at h
  · rfl

/-- Ohne festgestellte Verletzung wird die Sicherheit nie eingezogen. -/
theorem ppg_einziehung_nur_mit_feststellung (s : Sicherheit) (h : s.einziehungFolge = .einziehung) :
    s.verletzungFestgestellt = true := by
  unfold Sicherheit.einziehungFolge at h
  cases hs : s.sicherheitGeleistet <;> cases hr : s.rechtsartGenannt <;> cases hv : s.verletzungFestgestellt <;> simp_all

end AustrianLawLean.ProdPiratG2020.Kosten
