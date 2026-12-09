import AustrianLawLean.Grundlagen.Datum

/-!
# E-GovG: Recht auf elektronischen Verkehr, Teilnahme von Unternehmen an der elektronischen Zustellung, Vorlage elektronischer Akten (§§ 1a, 1b, 21 E-GovG)

Fassung: RIS, geltende Fassung am 9. Dezember 2026, CC BY 4.0. E-Government-Gesetz (E-GovG, BGBl. I Nr. 10/2004, zuletzt geändert durch BGBl. I Nr. 117/2024,
Gesetzesnummer 20003230): § 1a (`NOR40263220`), § 1b (`NOR40229656`), § 21 (`NOR40192213`). Eine Abfrage der Paragraphenliste mit den Fassungsdaten
2. Jänner 2027 und 1. Jänner 2030 liefert dieselben Dokumentnummern; eine kundgemachte künftige Fassung gibt es nicht.

Zitate:
* **§ 1a Abs 1 E-GovG (Satz 1 und 2):** „Jedermann hat in den Angelegenheiten, die in Gesetzgebung Bundessache sind, das Recht auf elektronischen Verkehr mit den Gerichten und Verwaltungsbehörden.
  Ausgenommen sind Angelegenheiten, die nicht geeignet sind, elektronisch besorgt zu werden.“
* **§ 1a Abs 3 E-GovG:** „Sofern durch Bundesgesetz nichts anderes geregelt ist, ist neben der Möglichkeit des elektronischen Verkehrs zumindest eine andere Kommunikationsart für den Verkehr mit der jeweiligen
  Stelle vorzusehen. Benachteiligungen von Personen auf Grund der Wahl dieser anderen Kommunikationsart sind unzulässig. Maßnahmen zur Förderung des elektronischen Verkehrs stellen keine Benachteiligung in
  diesem Sinne dar.“
* **§ 1b E-GovG:** „(1) Unternehmen im Sinne des § 3 Z 20 des Bundesgesetzes über die Bundesstatistik (Bundesstatistikgesetz 2000), BGBl. I Nr. 163/1999, haben an der elektronischen Zustellung teilzunehmen.
  (2) Die Teilnahme an der elektronischen Zustellung ist dann unzumutbar, wenn das Unternehmen nicht über die dazu erforderlichen technischen Voraussetzungen oder über keinen Internet-Anschluss verfügt.
  (3) Die Teilnahme ist längstens bis 31. Dezember 2019 auch unzumutbar, wenn das Unternehmen noch nicht Teilnehmer des Unternehmensserviceportals ist sowie bei Fehlen elektronischer Adressen zur Verständigung
  im Sinne des Zustellgesetzes. (4) Unternehmen können der Teilnahme an der elektronischen Zustellung widersprechen. Dieser Widerspruch verliert mit 1. Jänner 2020 seine Wirksamkeit, ausgenommen für
  Unternehmen, die wegen Unterschreiten der Umsatzgrenze nicht zur Abgabe von Umsatzsteuervoranmeldungen verpflichtet sind.“
* **§ 21 Abs 3 E-GovG:** „Hat die Behörde, der der elektronische Akt vorzulegen ist, einen elektronischen Zustelldienst mit der Entgegennahme von Sendungen für die Behörde betraut, kann die Aktenvorlage,
  insbesondere wenn sie nachweisbar sein soll, auch über diesen Zustelldienst erfolgen. Die Bestimmungen des 3. Abschnitts des Zustellgesetzes gelten diesfalls sinngemäß mit der Maßgabe, dass die Vorlage mit dem
  auf die elektronische Absendung der Verständigung von der Bereitstellung folgenden Tag bewirkt wird.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

* **VwGH Ro 2022/03/0041, Rechtssatz** (20. 9. 2022, `ECLI:AT:VWGH:2022:RO2022030041.J03`; Normen: E-GovG 2004 § 1, § 1a, § 2 Z 7, § 5 Abs 1): „Die Annahme, das E-GovG 2004 und die StRegBehV 2009 würden den elektronischen
  Verkehr mit öffentlichen Stellen stillschweigend nur für natürliche Personen ab dem vollendeten 14. Lebensjahr vorsehen, lässt sich weder mit dem Wortlaut noch mit dem Zweck der Normen in Einklang bringen. Dass das E-GovG 2004
  und die StRegBehV 2009 die Teilnahme von geschäftsunfähigen minderjährigen Personen am elektronischen Verkehr mit öffentlichen Stellen generell ausnehmen und insoweit auch keine Vertretung durch ihre gesetzlichen Vertreter
  ermöglichen wollten, kann den einschlägigen Normen, insbesondere jenen über die Stellvertretung, nicht entnommen werden. Dies stünde auch mit dem gesetzlich verfolgten Zweck, grundsätzlich jeder natürlichen Personen die
  Wahlfreiheit der elektronischen Kommunikation im behördlichen Verfahren zu eröffnen, im Widerspruch (vgl. dazu etwa § 1 E-GovG 2004 und die Begriffsdefinition von "Betroffener" nach § 2 Z 7 E-GovG 2004: "jede natürliche Person";
  siehe auch den - wenngleich erst am 1. Jänner 2020 in Kraft getretenen, aber die schon davor vorhandene Zielsetzung erkennbar umschreibenden - § 1a E-GovG 2004, der "jedermann" das Recht zum elektronischen Verkehr mit den
  Gerichten und Verwaltungsbehörden in den dort genannten Angelegenheiten einräumt).“
* Abgefragt: `ris.py judikatur "E-GovG 2004 §1b"` und `"E-GovG 2004 §21"` (VwGH, VfGH, BVwG): je 0 Treffer. Keine Rechtsprechung zu § 1b und § 21.

## Befunde

* **Seit 1. Jänner 2020 verpflichtet die Teilnahme alle Unternehmen, außer bei Unzumutbarkeit und kleinen Umsatzsteuerpflichtigen mit Widerspruch (`teilnahme_2026_pflicht`, `widerspruch_nur_kleine_unternehmen`):** Das
  Widerspruchsrecht des Abs 4 gilt nur für Unternehmen, die wegen Unterschreitens der Umsatzgrenze keine Umsatzsteuervoranmeldungen abgeben müssen; für alle anderen ist es weggefallen. Die Unzumutbarkeit nach Abs 2
  (keine technischen Voraussetzungen oder kein Internet-Anschluss) bleibt (`teilnahme_unzumutbar`).
* **Die Vorlage über den Zustelldienst wirkt am Tag nach der Absendung der Verständigung (`vorlage_naechster_tag`, `vorlage_am_letzten_tag_zu_spaet`):** Wird eine Aktenvorlage am letzten Tag einer Frist abgesendet, ist sie
  nach dem Wortlaut erst am Tag danach bewirkt; wer fristgerecht vorlegen will, sendet spätestens am Vortag ab.
* **Eine andere Kommunikationsart muss es neben dem elektronischen Verkehr geben (`wahlfreiheit_verlangt_andere_art`):** Nur ein Bundesgesetz kann das anders regeln.
* **Das Recht auf elektronischen Verkehr hängt nicht am Alter (Rechtssatz Ro 2022/03/0041):** Der VwGH nimmt Minderjährige unter 14 nicht vom elektronischen Verkehr aus (Vertretung möglich); das Mindestalter der Registrierung des E-ID (`EGovG.Identifikation`)
  ist davon zu trennen. Das Modell prüft keine Altersgrenze für den elektronischen Verkehr.

**Annahmen und Lesarten (Issue-Kandidaten, keine Rechtsprechung):**
* **Der Wegfall des Widerspruchs „mit 1. Jänner 2020“** gilt ab Beginn dieses Tages (Datumsvergleich `Datum.le`); der 31. Dezember 2019 ist der letzte Tag der Wirksamkeit.
* **Wer wegen der Umsatzgrenze keine Voranmeldungen abgeben muss,** ist ein Wahrheitswert (`unterUmsatzgrenze`), keine Berechnung (die Grenze steht im UStG, § 21 Abs 1 UStG 1994, hier nicht modelliert).
* **Abs 3 (Übergang bis 31. Dezember 2019)** ist für den Stichtag 9. Dezember 2026 ohne Wirkung und nur der Vollständigkeit halber modelliert.
* **§ 21 Abs 3 (Fristen):** Welche Frist für die Vorlage gilt, ordnet ein anderes Gesetz an; das Modell prüft nur die Folge des Wortlauts (Vorlage am Tag nach Absendung).

## Nicht modelliert

* Die Pflicht des Verantwortlichen des öffentlichen Bereichs (§ 1c), die Teilnahme von Nichtunternehmen, die Zustellung selbst (Zustellgesetz, 3. Abschnitt), der Zustelldienst (§ 21 Abs 3 als Wahlmöglichkeit), Standardformate (§ 21 Abs 1 und 2).
* Die Bekanntmachung technischer Voraussetzungen (§ 1a Abs 2) und die Sonderregel für Personen in Freiheitsentzug (§ 1a Abs 1 Satz 3).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.EGovG.Verkehr

open AustrianLawLean.Grundlagen

/-! ## Teilnahme von Unternehmen an der elektronischen Zustellung (§ 1b) -/

/-- Ausgang der Prüfung, ob ein Unternehmen an der elektronischen Zustellung teilnehmen muss. -/
inductive Teilnahme where
  /-- Teilnahmepflicht (Abs 1). -/
  | pflicht
  /-- Kein Unternehmen im Sinne des § 3 Z 20 Bundesstatistikgesetz 2000. -/
  | keinUnternehmen
  /-- Unzumutbar nach Abs 2 (keine technischen Voraussetzungen oder kein Internet-Anschluss). -/
  | unzumutbar
  /-- Unzumutbar nach Abs 3 (nur bis 31. Dezember 2019). -/
  | unzumutbarUebergang
  /-- Das Unternehmen hat der Teilnahme (wirksam) widersprochen (Abs 4). -/
  | widerspruch
  deriving DecidableEq, Repr

/-- Sachverhalt der Teilnahmepflicht. Es gibt keine Voreinstellung. -/
structure Unternehmen where
  /-- Unternehmen im Sinne des § 3 Z 20 Bundesstatistikgesetz 2000. -/
  unternehmen : Bool
  /-- Verfügt über die erforderlichen technischen Voraussetzungen. -/
  technischeVoraussetzungen : Bool
  /-- Verfügt über einen Internet-Anschluss. -/
  internetAnschluss : Bool
  /-- Teilnehmer des Unternehmensserviceportals (Abs 3). -/
  uspTeilnehmer : Bool
  /-- Es fehlen elektronische Adressen zur Verständigung im Sinne des Zustellgesetzes (Abs 3). -/
  adressenFehlen : Bool
  /-- Das Unternehmen hat der Teilnahme widersprochen (Abs 4). -/
  widerspruch : Bool
  /-- Nicht zur Abgabe von Umsatzsteuervoranmeldungen verpflichtet wegen Unterschreitens der Umsatzgrenze (Abs 4). -/
  unterUmsatzgrenze : Bool
  deriving Repr

/-- Letzter Tag der Übergangsunzumutbarkeit und der Wirksamkeit jedes Widerspruchs: 31. Dezember 2019. -/
def uebergangEnde : Datum := ⟨2019, 12, 31⟩

/-- § 1b: Muss das Unternehmen am Stichtag an der elektronischen Zustellung teilnehmen? Die Unzumutbarkeit nach Abs 2 geht vor, dann Abs 3 (bis 31. Dezember 2019), dann der Widerspruch (bis
    31. Dezember 2019 für alle, danach nur für Unternehmen unter der Umsatzgrenze). -/
def teilnahme (u : Unternehmen) (stichtag : Datum) : Teilnahme :=
  if !u.unternehmen then .keinUnternehmen
  else if !u.technischeVoraussetzungen || !u.internetAnschluss then .unzumutbar
  else if Datum.le stichtag uebergangEnde && (!u.uspTeilnehmer || u.adressenFehlen) then .unzumutbarUebergang
  else if u.widerspruch && (Datum.le stichtag uebergangEnde || u.unterUmsatzgrenze) then .widerspruch
  else .pflicht

/-- Am 9. Dezember 2026 muss ein Unternehmen mit technischen Voraussetzungen und Internet teilnehmen, auch wenn es widersprochen hat, sofern es nicht unter der Umsatzgrenze liegt. -/
theorem teilnahme_2026_pflicht :
    teilnahme ⟨true, true, true, true, false, true, false⟩ ⟨2026, 12, 9⟩ = .pflicht := by
  decide

/-- Ein Widerspruch wirkt 2026 nur für Unternehmen unter der Umsatzgrenze. -/
theorem widerspruch_nur_kleine_unternehmen :
    teilnahme ⟨true, true, true, true, false, true, true⟩ ⟨2026, 12, 9⟩ = .widerspruch := by
  decide

/-- Ohne Internet-Anschluss ist die Teilnahme unzumutbar (Abs 2). -/
theorem teilnahme_unzumutbar :
    teilnahme ⟨true, true, false, true, false, false, false⟩ ⟨2026, 12, 9⟩ = .unzumutbar := by
  decide

/-- Der Widerspruch ist nach 2019 nie mehr wirksam, wenn das Unternehmen nicht unter der Umsatzgrenze liegt (ausgewiesen: entfaltet Abs 4). -/
theorem widerspruch_unwirksam_nach_2019 (u : Unternehmen) (d : Datum) (hd : Datum.le d uebergangEnde = false)
    (hu : u.unterUmsatzgrenze = false) : teilnahme u d ≠ .widerspruch := by
  unfold teilnahme
  split <;> simp_all
  split <;> simp_all

/-! ## Vorlage elektronischer Akten über den Zustelldienst (§ 21 Abs 3) -/

/-- Die Vorlage wird mit dem auf die elektronische Absendung der Verständigung von der Bereitstellung folgenden Tag bewirkt. -/
def vorlageBewirktAm (absendung : Datum) : Datum := Datum.folgetag absendung

/-- Die Vorlage ist rechtzeitig, wenn der Tag der Bewirkung nicht nach dem letzten Tag der Frist liegt (die Frist selbst folgt aus einem anderen Gesetz). -/
def vorlageRechtzeitig (fristEnde absendung : Datum) : Bool := Datum.le (vorlageBewirktAm absendung) fristEnde

/-- Beispiel: Absendung am 31. Dezember 2026 bewirkt die Vorlage am 1. Jänner 2027. -/
theorem vorlage_naechster_tag : vorlageBewirktAm ⟨2026, 12, 31⟩ = ⟨2027, 1, 1⟩ := by
  decide +kernel

/-- Absendung am letzten Tag der Frist (15. Jänner 2027): Die Vorlage ist erst am 16. Jänner bewirkt, also zu spät; am Vortag abgesendet ist sie rechtzeitig. -/
theorem vorlage_am_letzten_tag_zu_spaet :
    vorlageRechtzeitig ⟨2027, 1, 15⟩ ⟨2027, 1, 15⟩ = false ∧ vorlageRechtzeitig ⟨2027, 1, 15⟩ ⟨2027, 1, 14⟩ = true := by
  decide +kernel

/-! ## Wahlfreiheit der Kommunikationsart (§ 1a Abs 3) -/

/-- Mindestens eine andere Kommunikationsart neben dem elektronischen Verkehr, sofern kein Bundesgesetz etwas anderes regelt. -/
def wahlfreiheitErfuellt (bundesgesetzRegeltAnders : Bool) (andereArten : Nat) : Bool :=
  bundesgesetzRegeltAnders || decide (1 ≤ andereArten)

/-- Ohne anderslautendes Bundesgesetz genügt der rein elektronische Verkehr nicht. -/
theorem wahlfreiheit_verlangt_andere_art : wahlfreiheitErfuellt false 0 = false ∧ wahlfreiheitErfuellt false 1 = true := by
  decide

end AustrianLawLean.EGovG.Verkehr
