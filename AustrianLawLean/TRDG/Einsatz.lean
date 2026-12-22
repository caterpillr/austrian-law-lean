/-!
# Leistungsbegriffe des öffentlichen Rettungsdienstes in Tirol (§ 2 Abs 1 und 2 TRDG)

Fassung: RIS, geltende Fassung am 14. Dezember 2026 (Tiroler Rettungsdienstgesetz 2009, LGBl. Nr. 69/2009, zuletzt
geändert durch LGBl. Nr. 35/2025). Dokumentnummer: § 2 (`LTI40027185`).

Zitate:
* **§ 2 Abs 1 TRDG:** „Die Notfallrettung umfasst: a) die medizinische Erstversorgung von Verletzten, Kranken oder sonst
  Hilfsbedürftigen, bei denen Lebensgefahr oder die Gefahr schwerer gesundheitlicher Schäden besteht, wenn sie nicht
  unverzüglich die erforderliche medizinische Versorgung erhalten (Notfallpatienten), b) die Herstellung ihrer
  Transportfähigkeit und c) ihren Transport unter fachgerechter medizinischer Betreuung mit dafür besonders
  ausgestatteten Rettungsfahrzeugen oder Hubschraubern in eine für die weitere medizinische Versorgung geeignete
  Behandlungseinrichtung.“
* **§ 2 Abs 2 TRDG:** „Der qualifizierte Krankentransport umfasst den aufgrund ärztlicher Beurteilung notwendigen
  Transport von Verletzten, Kranken oder sonst Hilfsbedürftigen, die keine Notfallpatienten sind, unter Begleitung von
  Ärzten und/oder Sanitätern im Sinn des Sanitätergesetzes […] mit Rettungsfahrzeugen oder Hubschraubern; davon
  ausgenommen ist der Transport von fachärztlich begleiteten Intensivpatienten.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfragen am 22. 12. 2026 (`ris.py judikatur`, nur Rechtssätze) mit den Normen `RettungsdienstG Tir 2009`, `RettungsG Tir`
und `TRDG` bei Vwgh, Vfgh, Lvwg und Justiz. Zu den hier modellierten Bestimmungen wurde keine Aussage gefunden. Gefunden
wurden: VwGH 2. 7. 2024, Ro 2021/08/0011 (`ECLI:AT:VWGH:2024:RO2021080011.J05` und `.J07`, zu § 3 TRDG und der Ausnahme
vom Entgeltbegriff für Notärzte nach § 49 Abs 3 Z 26a ASVG) und VfGH 20. 6. 2018, G117/2017
(`ECLI:AT:VFGH:2018:G117.2017`, Antrag zu Bestimmungen des TRDG mangels Präjudizialität zurückgewiesen). Beide
entscheiden nichts, was das Modell rechnet. Zwei ältere Entscheidungen betreffen das Vorgängergesetz und sind nicht
ausgewertet.

## Befunde

* **Die Notfallrettung hat Vorrang vor dem Krankentransport** (`notfall_vorrang``, ausgewiesen): Ist jemand Notfallpatient, ist die
  Leistung Notfallrettung, gleichgültig, ob ein Arzt den Transport für notwendig hält oder ob er intensivpflichtig ist.
* **Notfallrettung und qualifizierter Krankentransport schließen einander aus** (`krankentransport_nie_notfall``, ausgewiesen): Ein
  Transport nach § 2 Abs 2 setzt voraus, dass die Person kein Notfallpatient ist; das folgt aus dem Wortlaut („die keine
  Notfallpatienten sind“).
* **Die Intensiv-Ausnahme betrifft nur den Krankentransport** (`intensiv_ausnahme``, ausgewiesen): Ein fachärztlich begleiteter
  Intensivpatient ohne Notfall fällt unter keinen Leistungsbegriff dieses Gesetzes; ein Notfallpatient bleibt
  Notfallrettung (`notfall_vorrang``, ausgewiesen).
* **Der Krankentransport verlangt die Begleitung mit Rettungsmitteln** (`krankentransport_braucht_begleitung`): Ein ärztlich
  notwendiger Transport mit Taxi oder Fahrtendienst fällt nicht unter § 2 Abs 2 (das Modell prüft nur das Feld).

## Annahmen und Lesarten

* **Lesart:** Die Gefahr nach § 2 Abs 1 lit a („wenn sie nicht unverzüglich … erhalten“) wird als Tatfrage im Feld
  `gefahrOhneVersorgung` geführt: Das Feld ist wahr, wenn ohne unverzügliche Versorgung Lebensgefahr oder die Gefahr schwerer
  gesundheitlicher Schäden bestünde. Das Modell bewertet sie nicht; das Rettungspersonal oder der Arzt stellt sie fest.
* **Lesart:** „Aufgrund ärztlicher Beurteilung notwendig“ ist ein Feld (`aerztlichNotwendig`), das die Tatfrage, ob eine
  ärztliche Beurteilung vorliegt, die den Transport für notwendig erklärt, beantwortet. Das Modell prüft nicht, ob die Beurteilung
  richtig ist.
* **Anwendung:** Das Ergebnis `keinLeistungsbegriff` heißt nicht, dass der Transport verboten ist. Es heißt nur, dass er nicht
  unter § 2 Abs 1 oder 2 fällt; wie er dann zu behandeln ist, regelt das Gesetz nicht (siehe Nicht modelliert).

## Nicht modelliert

* Ob die Begleitung und das Rettungsmittel tatsächlich gestellt werden, ist eine Tatfrage (Feld `begleitetMitRettungsmittel`).
* § 2 Abs 3 bis 11 (Rettungseinrichtung, Flugrettung, Meldung, Disponierung, Alarmierung, Bergrettung, Höhlenrettung,
  Wasserrettung): Definitionen ohne eigene Rechtsfolge im Modell.
* Die Verträge nach § 3 und § 4 (Vergabe, Mindestinhalte, Frist von der Alarmierung bis zum Ausrücken): vertragliche Regeln,
  keine Eigenschaft einer einzelnen Person.
* Der Gefahrenbegriff selbst (Lebensgefahr, schwere Schäden) und die ärztliche Beurteilung: Tatfragen, im Modell Eingaben.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 2 Abs 1 und 2 TRDG (Notfallrettung, qualifizierter Krankentransport; Gefahr als Tatfrage) | `notfall_vorrang`, `krankentransport_nie_notfall`, `intensiv_ausnahme`

namespace AustrianLawLean.TRDG.Einsatz

/-- Tatsachen über eine Person, die Hilfe braucht. Alle Felder sind Pflichtfelder; es gibt keine Voreinstellung. -/
structure Person where
  /-- § 2 Abs 1 lit a: Lebensgefahr oder Gefahr schwerer gesundheitlicher Schäden, wenn die Person nicht unverzüglich die
      erforderliche medizinische Versorgung erhält (Lesart, Tatfrage). -/
  gefahrOhneVersorgung : Bool
  /-- § 2 Abs 2: aufgrund ärztlicher Beurteilung notwendiger Transport (Tatfrage). -/
  aerztlichNotwendig : Bool
  /-- § 2 Abs 2, Ausnahme: fachärztlich begleiteter Intensivpatient (Tatfrage). -/
  intensivFachaerztlichBegleitet : Bool
  /-- § 2 Abs 2: Transport unter Begleitung von Ärzten und/oder Sanitätern mit Rettungsfahrzeugen oder Hubschraubern
      (Tatfrage: die Ausführung, nicht die Wahl eines Taxis oder Fahrtendienstes). -/
  begleitetMitRettungsmittel : Bool
  deriving Repr, DecidableEq

/-- Die Person ist ein Notfallpatient im Sinn des § 2 Abs 1 lit a. -/
def Person.notfallpatient (p : Person) : Bool := p.gefahrOhneVersorgung

/-- Der Leistungsbegriff, unter den der Einsatz fällt. -/
inductive Leistung
  | notfallrettung
  | qualifizierterKrankentransport
  | keinLeistungsbegriff
  deriving Repr, DecidableEq

/-- Einordnung nach § 2 Abs 1 und 2: Notfallrettung hat Vorrang. Der qualifizierte Krankentransport setzt voraus, dass die
    Person kein Notfallpatient ist, dass eine ärztliche Beurteilung die Fahrt für notwendig hält, dass die Begleitung mit
    Rettungsmitteln stattfindet und dass die Ausnahme für fachärztlich begleitete Intensivpatienten nicht greift. -/
def leistung (p : Person) : Leistung :=
  if p.notfallpatient then .notfallrettung
  else if p.aerztlichNotwendig && !p.intensivFachaerztlichBegleitet && p.begleitetMitRettungsmittel then
    .qualifizierterKrankentransport
  else .keinLeistungsbegriff

/-- Vorrang (§ 2 Abs 1 vor Abs 2): Ein Notfallpatient ist immer Notfallrettung, egal was die übrigen Felder sagen. -/
theorem notfall_vorrang (p : Person) (h : p.notfallpatient = true) : leistung p = .notfallrettung := by
  unfold leistung
  simp [h]

/-- Der qualifizierte Krankentransport betrifft nie einen Notfallpatienten (§ 2 Abs 2: „die keine Notfallpatienten sind“). -/
theorem krankentransport_nie_notfall (p : Person) (h : leistung p = .qualifizierterKrankentransport) :
    p.notfallpatient = false := by
  unfold leistung at h
  cases hn : p.notfallpatient
  · rfl
  · simp [hn] at h

/-- § 2 Abs 2: Ein qualifizierter Krankentransport setzt die Begleitung mit Rettungsmitteln voraus; ohne sie ist der Transport
    kein Leistungsbegriff dieses Gesetzes. -/
theorem krankentransport_braucht_begleitung (p : Person)
    (h : leistung p = .qualifizierterKrankentransport) : p.begleitetMitRettungsmittel = true := by
  unfold leistung at h
  by_cases hn : p.notfallpatient = true
  · simp [hn] at h
  · by_cases hb : p.begleitetMitRettungsmittel = true
    · exact hb
    · simp [hn, hb] at h

/-- Die Intensiv-Ausnahme des § 2 Abs 2 nimmt einen Transport aus dem Krankentransport, nicht aus der Notfallrettung
    heraus: Ein fachärztlich begleiteter Intensivpatient ohne Notfall ist kein Krankentransport. -/
theorem intensiv_ausnahme (p : Person) (hn : p.notfallpatient = false)
    (hi : p.intensivFachaerztlichBegleitet = true) : leistung p = .keinLeistungsbegriff := by
  unfold leistung
  simp [hn, hi]

/-- Beispiel (Notfall): Lebensgefahr ohne sofortige Versorgung; der Notfall gilt auch dann, wenn kein Arzt den Transport
    bestellt hat. -/
example : leistung ⟨true, false, false, false⟩ = .notfallrettung := by decide

/-- Beispiel (Krankentransport): kein Notfall, ärztlich notwendiger Transport, kein Intensivpatient. -/
example : leistung ⟨false, true, false, true⟩ = .qualifizierterKrankentransport := by decide

/-- Beispiel (kein Krankentransport ohne Rettungsmittel): ärztlich notwendig, kein Intensivpatient, aber ein Taxi statt
    Rettungsfahrzeug. -/
example : leistung ⟨false, true, false, false⟩ = .keinLeistungsbegriff := by decide

/-- Beispiel (kein Leistungsbegriff): ärztlich notwendiger Transport eines fachärztlich begleiteten Intensivpatienten ohne
    Notfall. -/
example : leistung ⟨false, true, true, true⟩ = .keinLeistungsbegriff := by decide

/-- Beispiel (kein Leistungsbegriff): kein Notfall und keine ärztliche Beurteilung. -/
example : leistung ⟨false, false, false, false⟩ = .keinLeistungsbegriff := by decide

/-- Beispiel für den Vorrang: Notfall trotz Intensivbegleitung. -/
example : leistung ⟨true, true, true, true⟩ = .notfallrettung := by decide

end AustrianLawLean.TRDG.Einsatz
