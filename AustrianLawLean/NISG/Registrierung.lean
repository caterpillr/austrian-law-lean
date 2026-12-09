import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.NISG.Einstufung

/-!
# NISG 2026: Registrierung, Änderungsmitteilung, Selbstdeklaration, Nachweis und Inkrafttreten (§§ 29, 33, 51 NISG 2026)

Fassung: RIS, geltende Fassung am 9. Dezember 2026, CC BY 4.0. Netz- und Informationssystemsicherheitsgesetz 2026 (NISG 2026, BGBl. I Nr. 94/2025,
Gesetzesnummer 20013065): § 29 (`NOR40273890`), § 33 (`NOR40273894`), § 51 (`NOR40273912`). Eine Abfrage der Paragraphenliste mit den Fassungsdaten
2. Jänner 2027 und 1. Jänner 2030 liefert dieselben Dokumentnummern; eine kundgemachte künftige Fassung gibt es nicht.

Zitate:
* **§ 29 Abs 2 NISG 2026 (Einleitung):** „Die in Abs. 1 genannten Einrichtungen haben sich bei der Cybersicherheitsbehörde zu registrieren und dieser im elektronischen
  Weg folgende Angaben über einen sicheren Kommunikationskanal strukturiert zu übermitteln: 1. den Namen der Einrichtung; 2. die Anschrift und aktuelle Kontaktdaten
  sowie gegebenenfalls den gemäß § 28 Abs. 4 benannten Vertreter; 3. den Sektor oder die Sektoren, den Teilsektor oder die Teilsektoren und die Art oder Arten der
  Einrichtung gemäß Anlage 1 oder 2 ; 4. die Mitgliedstaaten der Europäischen Union, in denen sie Dienste erbringt; 5. gegebenenfalls die IP-Adressbereiche der
  Einrichtung; 6. die Anschrift der Hauptniederlassung der Einrichtung und ihrer sonstigen Niederlassungen in der Europäischen Union oder, falls sie nicht in der
  Europäischen Union niedergelassen ist, die Anschrift ihres gemäß § 28 Abs. 4 benannten Vertreters; 7. Informationen zu den in § 25 angeführten Schwellenwerten und
  darüber, ob es sich um eine wesentliche oder wichtige Einrichtung handelt.“
* **§ 29 Abs 3 NISG 2026:** „Die Registrierung gemäß Abs. 2 hat innerhalb von drei Monaten ab Inkrafttreten dieses Bundesgesetzes zu erfolgen. Einrichtungen, die erst nach
  diesem Zeitpunkt als wesentliche oder wichtige Einrichtungen gelten oder erst nach diesem Zeitpunkt Domänennamen-Registrierungsdienste erbringen, haben sich ehestmöglich,
  in jedem Fall aber innerhalb von drei Monaten ab Erfüllung der jeweiligen Voraussetzungen, zu registrieren.“
* **§ 29 Abs 4 NISG 2026:** „Die in Abs. 1 genannten Einrichtungen haben der Cybersicherheitsbehörde Änderungen der Angaben 1. gemäß Abs. 2 Z 1 bis 5 ehestmöglich, in
  jedem Fall aber innerhalb von zwei Wochen ab dem Tag der Änderung, und 2. gemäß Abs. 2 Z 6 und 7 ehestmöglich, in jedem Fall aber innerhalb von drei Monaten ab dem
  Tag der Änderung, mitzuteilen.“
* **§ 33 Abs 1 NISG 2026:** „Wesentliche und wichtige Einrichtungen haben innerhalb von zwölf Monaten nach Eintritt der Registrierungspflicht gemäß § 29 Abs. 2 der
  Cybersicherheitsbehörde Informationen hinsichtlich umgesetzter Risikomanagementmaßnahmen gemäß § 32, insbesondere betreffend die genutzten Netz- und
  Informationssysteme und die Sicherheit der Lieferketten sowie die Ergebnisse der durchgeführten Risikoanalyse, nach den Vorgaben der Cybersicherheitsbehörde in
  strukturierter Form zu übermitteln (Selbstdeklaration).“
* **§ 33 Abs 2 NISG 2026:** „Wesentliche und wichtige Einrichtungen haben innerhalb von zwei Jahren nach Aufforderung durch die Cybersicherheitsbehörde die technische,
  operative und organisatorische Umsetzung der Risikomanagementmaßnamen gemäß § 32 durch eine von einer unabhängigen Stelle nach den Vorgaben der Cybersicherheitsbehörde
  sowie auf Basis der von der jeweiligen Einrichtung durchgeführten Risikoanalyse oder einer aufgrund sonstiger Risikoabwägungen durchgeführten Prüfung, die nicht
  länger als zwei Jahre zurückliegt, nachzuweisen, wobei der Nachweis der operativen sowie organisatorischen Umsetzung auch durch einschlägige gültige Zertifikate
  möglich ist. Davon abweichend haben wesentliche Einrichtungen die operative sowie organisatorische Umsetzung der Risikomanagementmaßnahmen innerhalb von zwei Monaten
  nach Aufforderung durch die Cybersicherheitsbehörde nachzuweisen. Für Aufforderungen in Bezug auf wichtige Einrichtungen gilt § 38 Abs. 2 sinngemäß. Die erstmalige
  Aufforderung kann frühestens nach Ablauf von zwei Jahren ab Inkrafttreten dieses Bundesgesetzes erfolgen.“
* **§ 33 Abs 5 NISG 2026:** „Wesentliche und wichtige Einrichtungen haben der Cybersicherheitsbehörde geplante Prüfungen durch unabhängige Stellen spätestens einen Monat
  im Voraus nach den Vorgaben der Cybersicherheitsbehörde durch Übermittlung eines Prüfplans, aus dem die Einzelheiten der beabsichtigten Prüfung hervorgehen,
  bekannt zu geben.“
* **§ 51 Abs 2 NISG 2026 (Anfang):** „Nach Ablauf von neun Monaten nach der Kundmachung dieses Bundesgesetzes mit dem nächstfolgenden Monatsersten treten das
  Inhaltsverzeichnis, die Hauptstückbezeichnungen, die Hauptstücküberschriften, die Abschnittsbezeichnungen, die Abschnittsüberschriften, die Paragraphenüberschriften,
  die §§ 2 bis 45, § 46 Abs. 1 sowie die §§ 47 bis 50 sowie die Anlagen 1 und 2 in Kraft.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur "NISG" --gericht Vwgh` und `--gericht Vfgh` (je 0 Treffer; das Gesetz gilt erst seit 1. Oktober 2026). Keine Rechtsprechung.
Zur Fristberechnung steht im NISG nichts; für Fristen nach Monaten und Wochen siehe `Grundlagen.Datum` und `Grundlagen.Lebensalter` (§ 902 Abs 2 ABGB, vom NISG nicht angeordnet).

## Befunde

* **Das Gesetz tritt am 1. Oktober 2026 in Kraft (`inkrafttreten_ist_1_10_2026`):** Kundmachung (Ausgabe des BGBl. I Nr. 94/2025) am 23. Dezember 2025 (laut Kopfzeile des
  Bundesgesetzblatts; die Verfassungsbestimmung des § 51 gilt im RIS ab dem Tag danach, dem 24. Dezember 2025), nach neun Monaten (Ablauf des 23. September 2026) mit dem nächstfolgenden
  Monatsersten, also dem 1. Oktober 2026 (`ris.py gesetz` listet alle anderen Paragraphen ab diesem Tag). Der Tag der Ausgabe ändert das Ergebnis nicht: Mit dem 24. Dezember 2025 als
  Ausgangstag ergäbe sich derselbe Monatserste.
* **Wer schon vor Inkrafttreten erfasst war, registriert sich bis zum Ablauf des 1. Jänner 2027, sicherheitshalber bis zum Ablauf des 31. Dezember 2026
  (`registrierung_bestand`):** Das Gesetz sagt „innerhalb von drei Monaten ab Inkrafttreten“; ob der Tag des Inkrafttretens mitzählt, sagt es nicht (**Lesart**, siehe Annahmen). Der
  1. Jänner 2027 ist ein Feiertag (Freitag), der 2. und 3. Jänner sind Wochenende; eine Verschiebung des Fristendes auf den nächsten Werktag (Montag, 4. Jänner 2027, wie nach § 32 Abs 2 AVG oder § 903 ABGB)
  ordnet das NISG nicht an, das Modell rechnet sie nicht (offene Frage, Issue-Kandidat).
* **Wer erst später wesentlich oder wichtig wird, hat drei Monate ab diesem Tag (`registrierung_spaeter`):** Das ist eine eigene Frist je Einrichtung, nicht der Termin des Inkrafttretens.
* **Änderungen: zwei Wochen oder drei Monate je nach Angabe (`aenderung_name_zwei_wochen`, `aenderung_hauptniederlassung_drei_monate`):** Name, Anschrift, Sektor, Mitgliedstaaten und IP-Adressbereiche
  (Z 1 bis 5) sind binnen zwei Wochen mitzuteilen, Hauptniederlassung und Schwellenwerte (Z 6 und 7) binnen drei Monaten.
* **Nachweis binnen zwei Monaten nur bei wesentlichen Einrichtungen (`nachweis_wesentlich_operativ`, `nachweis_wichtig_zwei_jahre`):** Für die operative und organisatorische Umsetzung gilt bei wesentlichen
  Einrichtungen eine Frist von zwei Monaten nach der Aufforderung, sonst zwei Jahre; die erste Aufforderung kann frühestens nach Ablauf von zwei Jahren ab Inkrafttreten kommen
  (`fruehesteAufforderung`, Lesart: 2. Oktober 2028).

**Annahmen und Lesarten (Issue-Kandidaten, keine Rechtsprechung):**
* **Fristende nach Monaten und Wochen:** Das NISG nennt keine Fristberechnung. Das Modell rechnet in Anlehnung an § 902 Abs 2 ABGB (nicht angeordnet): Eine Frist nach Monaten endet mit Ablauf des Tages, der dem
  Tag des Ereignisses nach seiner Zahl entspricht, fehlt dieser, mit dem letzten Tag des Monats (`Grundlagen.Datum.plusMonate`); zwei Wochen sind 14 Tage (`Grundlagen.Datum.plusTage`). Eine Verschiebung auf den
  nächsten Werktag (wie in § 32 Abs 2 AVG) kennt das NISG nicht. Für das Inkrafttreten (Beginn des Tages) gibt `registrierungBisVorsichtig` den Tag davor, falls der Tag des Inkrafttretens mitzählt.
* **Nächstfolgender Monatserster (§ 51 Abs 2, Wortlaut: „mit dem nächstfolgenden Monatsersten“):** nach Ablauf des Tages, der neun Monate nach der Kundmachung liegt, der erste Tag des folgenden Monats (`ersterNachMonaten`).
* **„Eintritt der Registrierungspflicht“ (§ 33 Abs 1)** ist der Tag, ab dem die Pflicht nach § 29 Abs 3 besteht (Inkrafttreten, oder der Tag, an dem die Einrichtung wesentlich oder wichtig wird), nicht der Tag der tatsächlichen Registrierung.
* **„Frühestens nach Ablauf von zwei Jahren ab Inkrafttreten“ (§ 33 Abs 2 letzter Satz):** der Tag nach Ablauf des Tages, der zwei Jahre nach Inkrafttreten liegt.
* **„Spätestens einen Monat im Voraus“ (§ 33 Abs 5):** Der Prüfplan ist rechtzeitig, wenn der Tag, der einen Monat nach der Übermittlung liegt, nicht nach dem Prüfungsbeginn liegt.
* Das Modell prüft nur die Frist; ob die Einrichtung schuldhaft säumig war (§ 5 VStG) und welche Strafe folgt, steht in `NISG.Strafen`.

## Nicht modelliert

* Der Inhalt der Registrierung (§ 29 Abs 2 Z 1 bis 7 als Angaben, nicht als Daten), das Register (Abs 1, Überprüfung alle zwei Jahre), die Weiterleitung an die ENISA (Abs 5), die Kontaktstelle (Abs 6).
* Die Risikomanagementmaßnahmen (§ 32: zehn Mindestinhalte, Verhältnismäßigkeit), Governance und Schulung (§ 31), die Aufforderung nach § 38 Abs 2 bei wichtigen Einrichtungen
  (Voraussetzung `NISG.Aufsicht`), Kosten der Prüfung (§ 33 Abs 4), Prüfbericht (Abs 3).
* Die Übergangsbestimmungen des § 51 Abs 4 bis 9 (Bescheide nach altem NISG, nationales CSIRT, qualifizierte Stellen) und Abs 1 (Verfassungsbestimmung, § 1 und § 46 Abs 2).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.NISG.Registrierung

open AustrianLawLean.Grundlagen
open AustrianLawLean.NISG.Einstufung (Einstufung)

/-! ## Inkrafttreten (§ 51 Abs 2) -/

/-- Der nächstfolgende Monatserster nach Ablauf von `monate` Monaten nach der Kundmachung (§ 51 Abs 2: „Nach Ablauf von neun Monaten nach der Kundmachung dieses
    Bundesgesetzes mit dem nächstfolgenden Monatsersten“). Der Ablauf wird nach `Grundlagen.Datum.plusMonate` gerechnet (Lesart, siehe Kopf). -/
def ersterNachMonaten (kundmachung : Datum) (monate : Nat) : Datum :=
  let ablauf := Datum.plusMonate kundmachung monate
  if ablauf.monat = 12 then ⟨ablauf.jahr + 1, 1, 1⟩ else ⟨ablauf.jahr, ablauf.monat + 1, 1⟩

/-- Kundmachung des NISG 2026 (BGBl. I Nr. 94/2025): Ausgabe am 23. Dezember 2025 (Kopfzeile des Bundesgesetzblatts; im RIS gilt die Verfassungsbestimmung § 51 ab dem Tag danach, dem 24. Dezember 2025). -/
def kundmachungNisg2026 : Datum := ⟨2025, 12, 23⟩

/-- Inkrafttreten der §§ 2 bis 45 des NISG 2026 nach § 51 Abs 2: neun Monate nach der Kundmachung, mit dem nächstfolgenden Monatsersten. -/
def inkrafttretenNisg2026 : Datum := ersterNachMonaten kundmachungNisg2026 9

/-- Das Ergebnis stimmt mit der Gültigkeitsangabe des RIS überein: alle Paragraphen außer § 51 gelten ab 1. Oktober 2026. -/
theorem inkrafttreten_ist_1_10_2026 : inkrafttretenNisg2026 = ⟨2026, 10, 1⟩ := by
  decide

/-- Das Inkrafttreten liegt immer auf einem Monatsersten (Hilfssatz zu § 51 Abs 2). -/
theorem ersterNachMonaten_ist_monatserster (k : Datum) (n : Nat) : (ersterNachMonaten k n).tag = 1 := by
  unfold ersterNachMonaten
  dsimp only
  split <;> rfl

/-- Das Inkrafttreten liegt nach dem Ablauf der neun Monate, nie vorher (Hilfssatz zu § 51 Abs 2: „Nach Ablauf“). -/
theorem ersterNachMonaten_nach_ablauf (k : Datum) (n : Nat) :
    Datum.lt (Datum.plusMonate k n) (ersterNachMonaten k n) = true := by
  unfold ersterNachMonaten
  dsimp only
  split
  · simp [Datum.lt]
  · simp [Datum.lt]

/-! ## Registrierung (§ 29 Abs 3) -/

/-- Tag, ab dem die Registrierungspflicht besteht (§ 29 Abs 3): der Tag des Inkrafttretens, oder, wenn die Einrichtung erst später wesentlich oder wichtig wird
    oder Domänennamen-Registrierungsdienste erbringt (Parameter voraussetzungErfuellt), dieser spätere Tag. -/
def pflichtBeginn (inkrafttreten voraussetzungErfuellt : Datum) : Datum :=
  if Datum.le voraussetzungErfuellt inkrafttreten then inkrafttreten else voraussetzungErfuellt

/-- § 29 Abs 3: Letzter Tag der Registrierung, drei Monate nach dem Beginn der Pflicht (Lesart: Frist nach Monaten in Anlehnung an § 902 Abs 2 ABGB). -/
def registrierungBis (pflichtbeginn : Datum) : Datum := Datum.plusMonate pflichtbeginn 3

/-- § 29 Abs 3, vorsichtige Lesart: Zählt der Tag des Beginns mit (so beim Inkrafttreten zu Beginn des Tages), endet die Frist einen Tag früher. Kein Gesetzeswert;
    wer sicher sein will, registriert bis zu diesem Tag. -/
def registrierungBisVorsichtig (pflichtbeginn : Datum) : Datum := Datum.vortag (registrierungBis pflichtbeginn)

/-- Beispiel (§ 29 Abs 3 Satz 1): Wer schon am 1. Oktober 2026 wesentlich oder wichtig war, registriert sich bis 1. Jänner 2027 (Ablauf), sicherheitshalber bis 31. Dezember 2026. -/
theorem registrierung_bestand :
    registrierungBis (pflichtBeginn inkrafttretenNisg2026 ⟨2026, 5, 3⟩) = ⟨2027, 1, 1⟩
      ∧ registrierungBisVorsichtig (pflichtBeginn inkrafttretenNisg2026 ⟨2026, 5, 3⟩) = ⟨2026, 12, 31⟩ := by
  decide

/-- Beispiel (§ 29 Abs 3 Satz 2): Wer erst am 15. März 2027 wesentlich oder wichtig wird (etwa mit der 50. Mitarbeiterin), registriert sich bis 15. Juni 2027; wer am
    30. November 2026 wird, bis 28. Februar 2027 (Klemmregel). -/
theorem registrierung_spaeter :
    registrierungBis (pflichtBeginn inkrafttretenNisg2026 ⟨2027, 3, 15⟩) = ⟨2027, 6, 15⟩
      ∧ registrierungBis (pflichtBeginn inkrafttretenNisg2026 ⟨2026, 11, 30⟩) = ⟨2027, 2, 28⟩ := by
  decide

/-- Die Pflicht beginnt nie vor dem Inkrafttreten (§ 29 Abs 3 Satz 1: die Frist läuft „ab Inkrafttreten“). -/
theorem pflichtBeginn_nicht_vor_inkrafttreten (i v : Datum) : Datum.le i (pflichtBeginn i v) = true := by
  unfold pflichtBeginn
  split
  · simp [Datum.le]
  · rename_i h
    simp only [Datum.le, Bool.or_eq_true, Bool.and_eq_true, decide_eq_true_eq, beq_iff_eq] at h ⊢
    omega

/-- Die Pflicht beginnt nie vor dem Tag, an dem die Voraussetzungen erfüllt sind (§ 29 Abs 3 Satz 2). -/
theorem pflichtBeginn_nicht_vor_voraussetzung (i v : Datum) : Datum.le v (pflichtBeginn i v) = true := by
  unfold pflichtBeginn
  split
  · assumption
  · simp [Datum.le]

/-! ## Änderungen (§ 29 Abs 4) -/

/-- Die Angaben der Registrierung nach § 29 Abs 2 Z 1 bis 7. -/
inductive Angabe where
  /-- Name der Einrichtung (Z 1). -/
  | name
  /-- Anschrift, Kontaktdaten und gegebenenfalls Vertreter (Z 2). -/
  | anschriftKontakt
  /-- Sektor, Teilsektor und Art nach Anlage 1 oder 2 (Z 3). -/
  | sektor
  /-- Mitgliedstaaten, in denen die Einrichtung Dienste erbringt (Z 4). -/
  | mitgliedstaaten
  /-- IP-Adressbereiche (Z 5). -/
  | ipAdressbereiche
  /-- Anschrift der Hauptniederlassung und der sonstigen Niederlassungen (Z 6). -/
  | hauptniederlassung
  /-- Schwellenwerte nach § 25 und Einstufung als wesentlich oder wichtig (Z 7). -/
  | schwellenwerte
  deriving DecidableEq, Repr

/-- § 29 Abs 4: Letzter Tag der Mitteilung einer Änderung, die am Tag `aenderung` eintritt: bei Z 1 bis 5 zwei Wochen, bei Z 6 und 7 drei Monate „ab dem Tag der Änderung“
    (Lesart: 14 Tage beziehungsweise drei Monate nach dem Tag der Änderung, siehe Kopf). -/
def aenderungBis : Angabe → Datum → Datum
  | .hauptniederlassung, d => Datum.plusMonate d 3
  | .schwellenwerte, d => Datum.plusMonate d 3
  | _, d => Datum.plusTage d 14

/-- Beispiel (Abs 4 Z 1): Der Name ändert sich am 10. Februar 2027: Mitteilung bis 24. Februar 2027. -/
theorem aenderung_name_zwei_wochen : aenderungBis .name ⟨2027, 2, 10⟩ = ⟨2027, 2, 24⟩ := by
  decide +kernel

/-- Beispiel (Abs 4 Z 2): Die Hauptniederlassung wird am 30. November 2026 verlegt: Mitteilung bis 28. Februar 2027 (Klemmregel). -/
theorem aenderung_hauptniederlassung_drei_monate :
    aenderungBis .hauptniederlassung ⟨2026, 11, 30⟩ = ⟨2027, 2, 28⟩ := by
  decide

/-! ## Selbstdeklaration und Nachweis (§ 33) -/

/-- § 33 Abs 1: Letzter Tag der Selbstdeklaration, zwölf Monate nach Eintritt der Registrierungspflicht (Lesart: Frist nach Monaten wie oben). -/
def selbstdeklarationBis (pflichtbeginn : Datum) : Datum := Datum.plusMonate pflichtbeginn 12

/-- Beispiel: Für Einrichtungen, die schon am Inkrafttreten erfasst sind, endet die Registrierungsfrist (drei Monate) vor der Frist der Selbstdeklaration (zwölf Monate): Die Registrierung ist früher zu erledigen. -/
theorem selbstdeklaration_nach_registrierung :
    Datum.lt (registrierungBis inkrafttretenNisg2026) (selbstdeklarationBis inkrafttretenNisg2026) = true := by
  decide

/-- Der Nachweis der Umsetzung der Risikomanagementmaßnahmen nach § 33 Abs 2. -/
inductive Nachweis where
  /-- Die technische, operative und organisatorische Umsetzung, durch eine unabhängige Stelle (Abs 2 Satz 1). -/
  | durchUnabhaengigeStelle
  /-- Nur die operative und organisatorische Umsetzung (Abs 2 Satz 2, bei wesentlichen Einrichtungen). -/
  | operativOrganisatorisch
  deriving DecidableEq, Repr

/-- § 33 Abs 2: Letzter Tag für den Nachweis nach einer Aufforderung am Tag `aufforderung`. Wesentliche Einrichtungen: operativ und organisatorisch zwei Monate, sonst zwei Jahre;
    wichtige Einrichtungen: zwei Jahre (der Satz 2 nennt nur wesentliche). Für nicht erfasste Einrichtungen gibt es keine Frist (`none`). -/
def nachweisBis (e : Einstufung) (n : Nachweis) (aufforderung : Datum) : Option Datum :=
  match e, n with
  | .wesentlich, .operativOrganisatorisch => some (Datum.plusMonate aufforderung 2)
  | .wesentlich, .durchUnabhaengigeStelle => some (Datum.plusJahre aufforderung 2)
  | .wichtig, _ => some (Datum.plusJahre aufforderung 2)
  | .nichtErfasst, _ => none

/-- Frühester Tag der ersten Aufforderung (§ 33 Abs 2 letzter Satz: „frühestens nach Ablauf von zwei Jahren ab Inkrafttreten“): der Tag nach dem Tag, der zwei Jahre nach dem
    Inkrafttreten liegt (Lesart). -/
def fruehesteAufforderung (inkrafttreten : Datum) : Datum := Datum.folgetag (Datum.plusJahre inkrafttreten 2)

/-- Beispiel (Abs 2): Aufforderung am 15. März 2029: wesentliche Einrichtung operativ bis 15. Mai 2029, technisch bis 15. März 2031. -/
theorem nachweis_wesentlich_operativ :
    nachweisBis .wesentlich .operativOrganisatorisch ⟨2029, 3, 15⟩ = some ⟨2029, 5, 15⟩
      ∧ nachweisBis .wesentlich .durchUnabhaengigeStelle ⟨2029, 3, 15⟩ = some ⟨2031, 3, 15⟩ := by
  decide

/-- Beispiel (Abs 2): Eine wichtige Einrichtung hat in beiden Fällen zwei Jahre; eine nicht erfasste Einrichtung keine Frist. -/
theorem nachweis_wichtig_zwei_jahre :
    nachweisBis .wichtig .operativOrganisatorisch ⟨2029, 3, 15⟩ = some ⟨2031, 3, 15⟩
      ∧ nachweisBis .wichtig .durchUnabhaengigeStelle ⟨2029, 3, 15⟩ = some ⟨2031, 3, 15⟩
      ∧ nachweisBis .nichtErfasst .operativOrganisatorisch ⟨2029, 3, 15⟩ = none := by
  decide

/-- Beispiel: Die erste Aufforderung kann nach NISG-Inkrafttreten am 1. Oktober 2026 frühestens am 2. Oktober 2028 ergehen (Lesart). -/
theorem fruehesteAufforderung_nisg2026 : fruehesteAufforderung inkrafttretenNisg2026 = ⟨2028, 10, 2⟩ := by
  decide

/-- Beispiel (Abs 5): Ein Prüfplan, der am 10. Jänner 2029 übermittelt wird, ist für eine Prüfung ab 10. Februar 2029 rechtzeitig, für eine Prüfung ab 9. Februar 2029 nicht. -/
def pruefplanRechtzeitig (uebermittelt pruefungsbeginn : Datum) : Bool :=
  Datum.le (Datum.plusMonate uebermittelt 1) pruefungsbeginn

/-- Beispiel zu `pruefplanRechtzeitig` (§ 33 Abs 5). -/
theorem pruefplan_einen_monat :
    pruefplanRechtzeitig ⟨2029, 1, 10⟩ ⟨2029, 2, 10⟩ = true ∧ pruefplanRechtzeitig ⟨2029, 1, 10⟩ ⟨2029, 2, 9⟩ = false := by
  decide

/-! ## Prüfung einer Frist -/

/-- Ergebnis der Prüfung einer Frist: rechtzeitig, oder um so viele Tage verspätet. Es sagt nichts über Verschulden und Strafe (siehe `NISG.Strafen`). -/
inductive Frist where
  /-- Am letzten Tag oder früher. -/
  | rechtzeitig
  /-- Um die angegebene Zahl von Tagen nach dem letzten Tag. -/
  | verspaetet (tage : Nat)
  deriving DecidableEq, Repr

/-- Prüft, ob eine Handlung am Tag `vorgenommen` die Frist mit dem letzten Tag `frist` einhält. -/
def pruefeFrist (frist vorgenommen : Datum) : Frist :=
  if Datum.le vorgenommen frist then .rechtzeitig else .verspaetet (vorgenommen.toTag - frist.toTag)

/-- Die Frist ist genau dann eingehalten, wenn der Tag der Handlung nicht nach dem letzten Tag liegt (Hilfssatz). -/
theorem rechtzeitig_iff (frist vorgenommen : Datum) :
    pruefeFrist frist vorgenommen = .rechtzeitig ↔ Datum.le vorgenommen frist = true := by
  unfold pruefeFrist
  split <;> simp_all

/-- Beispiel: Die Registrierung eines Bestandsunternehmens am 1. Jänner 2027 ist (nach der Lesart des Ablaufs am 1. Jänner) rechtzeitig, am 4. Jänner 2027 um drei Tage verspätet (ohne Verschiebung auf den Werktag, siehe Befunde). -/
theorem registrierung_pruefung :
    pruefeFrist (registrierungBis inkrafttretenNisg2026) ⟨2027, 1, 1⟩ = .rechtzeitig
      ∧ pruefeFrist (registrierungBis inkrafttretenNisg2026) ⟨2027, 1, 4⟩ = .verspaetet 3 := by
  decide

end AustrianLawLean.NISG.Registrierung
