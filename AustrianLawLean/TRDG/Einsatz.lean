import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.WertungSchnittstelle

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

Keine. Abfragen am 14. Dezember 2026 (`ris.py judikatur`) mit den Suchbegriffen Tiroler Rettungsdienstgesetz und
Rettungsdienst bei Vfgh, Vwgh und Lvwg: jeweils 0 Treffer.

## Befunde

* **Die Notfallrettung hat Vorrang vor dem Krankentransport** (`notfall_vorrang`; ausgewiesen, folgt aus `leistung`): Ist
  jemand Notfallpatient (Gefahr bejaht), ist die Leistung Notfallrettung, gleichgültig, ob ein Arzt den Transport für
  notwendig hält oder ob er intensivpflichtig ist.
* **Ist die Gefahr offen, ist die Einordnung offen** (`gefahr_offen_ist_offen`, `leistung_monoton_gefahr`): Notfallrettung und
  Krankentransport schließen einander aus; ob die Person ein Notfallpatient ist, entscheidet daher, welcher Leistungsbegriff
  gilt, und das Modell entscheidet die Gefahr nicht. Wird die Gefahr entschieden, ändert das nie ein schon entschiedenes
  Ergebnis.
* **Notfallrettung und qualifizierter Krankentransport schließen einander aus** (`krankentransport_nie_notfall`; ausgewiesen):
  Ein
  Transport nach § 2 Abs 2 setzt voraus, dass die Person kein Notfallpatient ist; das folgt aus dem Wortlaut („die keine
  Notfallpatienten sind“).
* **Die Intensiv-Ausnahme betrifft nur den Krankentransport** (`intensiv_ausnahme`; ausgewiesen): Ein fachärztlich begleiteter
  Intensivpatient ohne Notfall fällt nicht unter § 2 Abs 2; das Modell kennt nur § 2 Abs 1 und 2 und sagt daher
  `keinLeistungsbegriff` im Sinn dieser beiden Absätze, nicht ‚unter keine Bestimmung des Gesetzes‘. Ein Notfallpatient
  bleibt Notfallrettung (`notfall_vorrang`).
* **Der Krankentransport verlangt Begleitung und Rettungsmittel** (`krankentransport_braucht_begleitung`,
  `krankentransport_braucht_rettungsmittel`; ausgewiesen): Ein ärztlich notwendiger Transport mit Taxi oder Fahrtendienst
  fällt nicht unter § 2 Abs 2 (das Modell prüft die beiden Felder getrennt).

## Annahmen und Lesarten

* **Wertung:** Die Gefahr nach § 2 Abs 1 lit a („Lebensgefahr oder die Gefahr schwerer gesundheitlicher Schäden“, „wenn sie
  nicht unverzüglich … erhalten“) ist ein unbestimmter Rechtsbegriff und steht als `Wertung` im Feld `gefahrOhneVersorgung`
  (Voreinstellung gibt es nicht; `offen` ist darstellbar). Das Modell bewertet sie nicht.
* **Lesart:** „Ärzten und/oder Sanitätern“ und „Rettungsfahrzeugen oder Hubschraubern“ sind zwei Merkmale; sie stehen in zwei
  Feldern (`begleitetAerzteSanitaeter`, `rettungsfahrzeugOderHubschrauber`), beide Tatfragen.
* **Lesart:** „Aufgrund ärztlicher Beurteilung notwendig“ ist ein Feld (`aerztlichNotwendig`), das die Tatfrage, ob eine
  ärztliche Beurteilung vorliegt, die den Transport für notwendig erklärt, beantwortet. Das Modell prüft nicht, ob die Beurteilung
  richtig ist.
* **Anwendung:** Das Ergebnis `keinLeistungsbegriff` heißt nicht, dass der Transport verboten ist. Es heißt nur, dass er nicht
  unter § 2 Abs 1 oder 2 fällt; wie er dann zu behandeln ist, regelt das Gesetz nicht (siehe Nicht modelliert).

## Nicht modelliert

* Ob die Begleitung und das Rettungsmittel tatsächlich gestellt werden, ist eine Tatfrage (Felder `begleitetAerzteSanitaeter`
  und `rettungsfahrzeugOderHubschrauber`); die Ausgestaltung der Sanitäter nach dem Sanitätergesetz ist nicht modelliert.
* § 2 Abs 3 bis 11 (Rettungseinrichtung, Flugrettung, Meldung, Disponierung, Alarmierung, Bergrettung, Höhlenrettung,
  Wasserrettung): Definitionen ohne eigene Rechtsfolge im Modell.
* Die Verträge nach § 3 und § 4 (Vergabe, Mindestinhalte, Frist von der Alarmierung bis zum Ausrücken): vertragliche Regeln,
  keine Eigenschaft einer einzelnen Person.
* Bei offener Gefahr steht manchmal schon fest, dass der Einsatz unter Abs 1 oder Abs 2 fällt (wenn `krankentransportMoeglich`); das
  Ergebnis `offen` trägt diesen Grund nicht, und eine Sicht darauf sowie ein Exaktheitssatz (`WertungSchnittstelle.Exakt`) fehlen.
* Der Gefahrenbegriff selbst (Lebensgefahr, schwere Schäden): im Modell eine Wertung als Eingabe; die ärztliche Beurteilung
  ist eine Tatfrage, ebenfalls Eingabe.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 2 Abs 1 und 2 TRDG (Notfallrettung, qualifizierter Krankentransport; Gefahr als Wertung) | `gefahr_offen_ist_offen`, `leistung_monoton_gefahr`, `krankentransport_braucht_rettungsmittel`

namespace AustrianLawLean.TRDG.Einsatz

open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.WertungSchnittstelle

/-- Tatsachen und Wertungen über eine Person, die Hilfe braucht. Alle Felder sind Pflichtfelder; es gibt keine
    Voreinstellung. -/
structure Person where
  /-- § 2 Abs 1 lit a: Lebensgefahr oder Gefahr schwerer gesundheitlicher Schäden, wenn die Person nicht unverzüglich die
      erforderliche medizinische Versorgung erhält (unbestimmter Rechtsbegriff: Wertung). -/
  gefahrOhneVersorgung : Wertung
  /-- § 2 Abs 2: aufgrund ärztlicher Beurteilung notwendiger Transport (Tatfrage). -/
  aerztlichNotwendig : Bool
  /-- § 2 Abs 2, Ausnahme: fachärztlich begleiteter Intensivpatient (Tatfrage). -/
  intensivFachaerztlichBegleitet : Bool
  /-- § 2 Abs 2: Transport unter Begleitung von Ärzten und/oder Sanitätern im Sinn des Sanitätergesetzes (Tatfrage). -/
  begleitetAerzteSanitaeter : Bool
  /-- § 2 Abs 2: Transport mit Rettungsfahrzeugen oder Hubschraubern, nicht mit Taxi oder Fahrtendienst (Tatfrage). -/
  rettungsfahrzeugOderHubschrauber : Bool
  deriving Repr, DecidableEq

/-- Der Leistungsbegriff, unter den der Einsatz fällt. `offen`: Das hängt an der offenen Gefahrenwertung. -/
inductive Leistung
  | notfallrettung
  | qualifizierterKrankentransport
  | keinLeistungsbegriff
  | offen
  deriving Repr, DecidableEq

/-- Die Voraussetzungen des qualifizierten Krankentransports außer „keine Notfallpatienten“ (§ 2 Abs 2): ärztlich
    notwendig, Begleitung, Rettungsfahrzeug oder Hubschrauber, keine fachärztlich begleiteten Intensivpatienten. -/
def Person.krankentransportMoeglich (p : Person) : Bool :=
  p.aerztlichNotwendig && !p.intensivFachaerztlichBegleitet && p.begleitetAerzteSanitaeter &&
    p.rettungsfahrzeugOderHubschrauber

/-- Einordnung nach § 2 Abs 1 und 2: Notfallrettung hat Vorrang. Der qualifizierte Krankentransport setzt voraus, dass die
    Person kein Notfallpatient ist (Gefahr verneint) und die Voraussetzungen von `krankentransportMoeglich` vorliegen. Ist
    die Gefahr offen, ist die Einordnung offen: Feststehend ist nichts, was einen der beiden Ausgänge ausschließt (der
    Notfall wäre Notfallrettung, sonst entscheidet `krankentransportMoeglich`; der Unterschied zwischen den beiden
    Verfeinerungen besteht in jedem Fall). -/
def leistung (p : Person) : Leistung :=
  match p.gefahrOhneVersorgung with
  | .ja => .notfallrettung
  | .offen => .offen
  | .nein => if p.krankentransportMoeglich then .qualifizierterKrankentransport else .keinLeistungsbegriff

/-- Vorrang (§ 2 Abs 1 vor Abs 2), ausgewiesen (folgt aus `leistung`): Ein Notfallpatient ist immer Notfallrettung, egal was
    die übrigen Felder sagen. -/
theorem notfall_vorrang (p : Person) (h : p.gefahrOhneVersorgung = .ja) : leistung p = .notfallrettung := by
  unfold leistung
  rw [h]

/-- Ausgewiesen (folgt aus `leistung`): Der qualifizierte Krankentransport betrifft nie einen Notfallpatienten (§ 2 Abs 2:
    „die keine Notfallpatienten sind“); die Gefahr ist dann verneint. -/
theorem krankentransport_nie_notfall (p : Person) (h : leistung p = .qualifizierterKrankentransport) :
    p.gefahrOhneVersorgung = .nein := by
  unfold leistung at h
  cases hg : p.gefahrOhneVersorgung <;> simp_all

/-- Ausgewiesen (folgt aus `leistung`), § 2 Abs 2: Ein qualifizierter Krankentransport setzt die Begleitung durch Ärzte
    und/oder Sanitäter voraus. -/
theorem krankentransport_braucht_begleitung (p : Person)
    (h : leistung p = .qualifizierterKrankentransport) : p.begleitetAerzteSanitaeter = true := by
  unfold leistung at h
  cases hg : p.gefahrOhneVersorgung <;> simp_all [Person.krankentransportMoeglich]

/-- Ausgewiesen (folgt aus `leistung`), § 2 Abs 2: Ein qualifizierter Krankentransport setzt Rettungsfahrzeug oder
    Hubschrauber voraus; Taxi oder Fahrtendienst genügen nicht. -/
theorem krankentransport_braucht_rettungsmittel (p : Person)
    (h : leistung p = .qualifizierterKrankentransport) : p.rettungsfahrzeugOderHubschrauber = true := by
  unfold leistung at h
  cases hg : p.gefahrOhneVersorgung <;> simp_all [Person.krankentransportMoeglich]

/-- Ausgewiesen (folgt aus `leistung`), § 2 Abs 2 letzter Halbsatz: Ein fachärztlich begleiteter Intensivpatient ohne
    Notfall ist kein qualifizierter Krankentransport im Sinn dieser beiden Absätze. -/
theorem intensiv_ausnahme (p : Person) (hn : p.gefahrOhneVersorgung = .nein)
    (hi : p.intensivFachaerztlichBegleitet = true) : leistung p = .keinLeistungsbegriff := by
  unfold leistung
  simp [hn, Person.krankentransportMoeglich, hi]

/-- Ist die Gefahr offen, ist die Einordnung offen, welche Werte die übrigen Felder auch haben. -/
theorem gefahr_offen_ist_offen (p : Person) (h : p.gefahrOhneVersorgung = .offen) : leistung p = .offen := by
  unfold leistung
  rw [h]

/-- Die Einordnung ist flach: `offen` und die drei entschiedenen Ergebnisse (Schnittstelle der Offen-Ausgänge). -/
instance : Verfeinerbar Leistung := Verfeinerbar.flach Leistung.offen

/-- **Monotonie:** Wird die Gefahrenwertung entschieden (verfeinert), ändert das nie ein schon entschiedenes Ergebnis;
    `offen` wird höchstens zu einem entschiedenen Ergebnis. Die übrigen Felder bleiben fest. -/
theorem leistung_monoton_gefahr (p : Person) :
    Monoton (fun g : Wertung => leistung { p with gefahrOhneVersorgung := g }) := by
  intro a a' h
  cases a <;> cases a' <;> simp_all [leistung, Verfeinerbar.Verfeinert, Wertung.Verfeinert]

/-- Beispiel (Notfall): Lebensgefahr ohne sofortige Versorgung; der Notfall gilt auch dann, wenn kein Arzt den Transport
    bestellt hat. -/
example : leistung ⟨.ja, false, false, false, false⟩ = .notfallrettung := by decide

/-- Beispiel (Krankentransport): kein Notfall, ärztlich notwendiger Transport, kein Intensivpatient, Begleitung und
    Rettungsfahrzeug. -/
example : leistung ⟨.nein, true, false, true, true⟩ = .qualifizierterKrankentransport := by decide

/-- Beispiel (kein Krankentransport ohne Rettungsfahrzeug): ärztlich notwendig, begleitet, aber mit dem Taxi. -/
example : leistung ⟨.nein, true, false, true, false⟩ = .keinLeistungsbegriff := by decide

/-- Beispiel (kein Krankentransport ohne Begleitung): ärztlich notwendig, Rettungsfahrzeug, aber ohne Arzt oder Sanitäter. -/
example : leistung ⟨.nein, true, false, false, true⟩ = .keinLeistungsbegriff := by decide

/-- Beispiel (kein Leistungsbegriff): ärztlich notwendiger Transport eines fachärztlich begleiteten Intensivpatienten ohne
    Notfall. -/
example : leistung ⟨.nein, true, true, true, true⟩ = .keinLeistungsbegriff := by decide

/-- Beispiel (ohne ärztliche Beurteilung): Begleitung und Rettungsfahrzeug, aber keine ärztliche Beurteilung der Notwendigkeit. -/
example : leistung ⟨.nein, false, false, true, true⟩ = .keinLeistungsbegriff := by decide

/-- Beispiel (kein Leistungsbegriff): kein Notfall und keine ärztliche Beurteilung. -/
example : leistung ⟨.nein, false, false, false, false⟩ = .keinLeistungsbegriff := by decide

/-- Beispiel für den Vorrang: Notfall trotz Intensivbegleitung. -/
example : leistung ⟨.ja, true, true, true, true⟩ = .notfallrettung := by decide

/-- Beispiel (offen): Ob Lebensgefahr besteht, ist nicht entschieden; der Transport wäre je nach Antwort Notfallrettung oder
    qualifizierter Krankentransport, die Einordnung ist offen. -/
example : leistung ⟨.offen, true, false, true, true⟩ = .offen := by decide

/-- Beispiel für die Verfeinerung desselben Falls: Wird die Gefahr verneint, entsteht der Krankentransport, wird sie bejaht,
    die Notfallrettung (zwei verschiedene entschiedene Ausgänge). -/
example : leistung ⟨.nein, true, false, true, true⟩ ≠ leistung ⟨.ja, true, false, true, true⟩ := by decide

end AustrianLawLean.TRDG.Einsatz
