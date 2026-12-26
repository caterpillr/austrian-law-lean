import AustrianLawLean.VZKG.Basiskonto
import AustrianLawLean.VZKG.Kontowechsel

/-!
# Fall 4.10: Das Basiskonto nach der Pfändung

## Sachverhalt

Dragana, Reinigungskraft in Linz mit rechtmäßigem Aufenthalt in Österreich, hat ein Girokonto bei der
Bank A. Weil sie Schulden hat, hat ein Gläubiger dieses Konto gepfändet; sie kann damit keine
Überweisungen mehr ausführen. Am Montag stellt sie bei der Bank B einen vollständigen Antrag auf ein
Zahlungskonto mit grundlegenden Funktionen (Basiskonto). Die Bank B lehnt ab: Dragana habe ja schon ein
Konto. Sie antwortet außerdem erst am zwölften Geschäftstag nach dem Eingang des Antrags und nennt für
das Konto ein Jahresentgelt von 150 Euro.

Später, nachdem die Bank B das Konto doch eröffnet hat, über das Konto aber 26 Monate lang keine
Zahlung gelaufen ist, kündigt sie im Monat 30. Draganas Bruder Goran, der Asylwerber ist, möchte auch
ein Basiskonto. Und Dragana will von einem anderen Konto auf das Basiskonto wechseln: Die Ermächtigung
erteilt sie am Tag 0, die Bank B fordert am Tag 2 die Unterlagen an, die alte Bank schickt sie am Tag 7.

Durfte die Bank B ablehnen, war sie rechtzeitig, ist das Entgelt zulässig? Wie ist es bei der
Kündigung? Und wann darf der Kontowechsel frühestens wirken?

## Was der Fall zeigt

* **Gepfändetes Altkonto, kein Ablehnungsgrund:** Ein Konto, das die Dienste des § 25 Abs 1 VZKG nicht
  ermöglicht, hindert das Basiskonto nicht (§ 24 Abs 1 Z 1 VZKG, OGH RS0132480). Die Bank B hätte
  eröffnen müssen (`dragana_basiskonto`); ihre Antwort nach zwölf Geschäftstagen war außerdem zu spät
  (§ 23 Abs 5 VZKG, `dragana_basiskonto`).
* **Entgelt:** 150 Euro liegen über den 80 Euro des Gesetzestextes (§ 26 Abs 1 VZKG); 80 Euro
  wären zulässig, für schutzbedürftige Verbraucher aber nur 40 Euro (`dragana_entgelt`). Die
  Beträge des Gesetzestextes ändern sich nach § 26 Abs 3 VZKG ab 1. 1. 2019 alle zwei Jahre mit dem VPI 2015;
  eine Kundmachung der neuen Beträge ist im Bundesgesetzblatt nicht auffindbar, die heutigen Grenzen sind daher
  im Modell nicht festgestellt (Issue #57, teilweise; siehe
  `VZKG/Basiskonto.lean`). Das Beispiel wählt 150 Euro, damit es auch bei einer Valorisierung von rund einem
  Drittel zu viel bliebe.
* **Kündigung:** Mehr als 24 Monate ohne Zahlungsvorgang ist ein Kündigungsgrund (§ 27 Abs 2 Z 2); die
  Kündigung im Monat 30 wirkt frühestens im Monat 32 (§ 27 Abs 3). Ohne Grund wäre sie unzulässig
  (`dragana_kuendigung`). Hat Dragana das Konto wiederholt für den Betrieb ihres Unternehmens genutzt,
  wäre das ein eigener Grund (Z 7), den das Modell mit der Unternehmereigenschaft nach KSchG § 1
  verknüpft.
* **Asylwerber:** Goran hat dasselbe Recht (§ 23 Abs 2 VZKG, `goran_asylwerber`).
* **Kontowechsel:** Mit Aufforderung am Tag 2 und Absendung am Tag 7 darf der Stichtag frühestens am
  Tag 13 liegen; mehr als 13 Tage nach der Ermächtigung braucht der Wechsel bei eingehaltenen Fristen
  nie (`dragana_kontowechsel`).
* **Strafe:** Eine Bank, die ohne Ablehnungsgrund verweigert, riskiert bis 30 000 Euro Geldstrafe der
  FMA, ein überhöhtes Entgelt bis 10 000 Euro (§ 32 Abs 2 VZKG, `dragana_strafrahmen`).

## Verwendete Normen

RIS, Fassung vom 5. Dezember 2026, CC BY 4.0. Der Wortlaut steht in den importierten Modulen:
VZKG § 23 (`NOR40266413`), § 24 (`NOR40189950`), § 25 (`NOR40181601`), § 26 (`NOR40181602`), § 27
(`NOR40200922`), § 32 (`NOR40200923`); Kontowechsel: § 16 (`NOR40181592`), § 17 (`NOR40200919`), § 18
(`NOR40181594`); KSchG § 1 (`NOR12041200`); OGH RS0132480.

## Nicht modelliert

* Ob Draganas Konto bei der Bank A tatsächlich die Dienste nicht mehr ermöglicht, ist Annahme des
  Sachverhalts (Parameter). Der Pfändungsschutz auf Konten nach der EO und die Schuldenregulierung nach
  der IO (siehe `EO/Existenzminimum.lean` und `IO/Schuldenregulierung.lean`) sind nicht verbunden.
* Ob jemand zu den schutzbedürftigen Verbrauchern zählt (Verordnung nach § 26 Abs 2: BGBl. II
  Nr. 255/2016, im Modell `Basiskonto.Schutzgruppen`; hier nicht angewandt), die Valorisierung der Beträge, Beschwerde bei der FMA, Schadenersatz (§ 21), Informationen
  und Begründung nach §§ 24 Abs 3, 27 Abs 4.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Fall 4.10: Das Basiskonto nach der Pfändung | `dragana_basiskonto`, `dragana_kuendigung`, `dragana_kontowechsel`

namespace AustrianLawLean.Faelle.Basiskonto

open VZKG

/-- Dragana als Antragstellerin: Verbraucherin mit rechtmäßigem Aufenthalt. -/
def dragana : Basiskonto.Antragsteller := {}

/-- Ihre Lage: Konto bei Bank A besteht, ist aber gepfändet und ermöglicht die Dienste nicht. -/
def lage : Basiskonto.Lage := { bestehendesKonto := true, kontoErlaubtAlleDienste := false }

/-- Teil 1: Die Bank B muss eröffnen, der Ablehnungsgrund nach § 24 Abs 1 Z 1 liegt nicht vor; die
    Entscheidung nach zwölf Geschäftstagen ist außerdem zu spät. Wäre das Konto der Bank A in
    Ordnung, dürfte die Bank B ablehnen. -/
theorem dragana_basiskonto :
    Basiskonto.ergebnis dragana lage = .mussEroeffnen ∧
    Basiskonto.entscheidungRechtzeitig 12 = false ∧
    Basiskonto.ergebnis dragana { bestehendesKonto := true } = .darfAblehnen := by
  decide

/-- Teil 2: 150 Euro sind zu viel, 80 Euro zulässig; für Schutzbedürftige sind 90 Euro zu viel, 40 Euro
    zulässig (Beträge des Gesetzestextes, nicht valorisiert). -/
theorem dragana_entgelt :
    Basiskonto.entgeltZulaessig Basiskonto.gesetzlich false 15000 = false ∧
    Basiskonto.entgeltZulaessig Basiskonto.gesetzlich false 8000 = true ∧
    Basiskonto.entgeltZulaessig Basiskonto.gesetzlich true 9000 = false ∧
    Basiskonto.entgeltZulaessig Basiskonto.gesetzlich true 4000 = true := by
  decide

/-- Teil 3: 26 Monate ohne Zahlungsvorgang (15. 3. 2027 bis 15. 5. 2029) tragen die Kündigung im Monat 30; sie wirkt ab Monat 32. Aus
    Z 1 wäre sie sofort wirksam, ohne Grund unzulässig. Zwei unternehmerische Nutzungen wären „wiederholt“
    (Z 7), eine nicht. -/
theorem dragana_kuendigung :
    Basiskonto.zahlungsvorgangGrund ⟨2027, 3, 15⟩ ⟨2029, 5, 15⟩ = .ja ∧
    Basiskonto.wirksamAb (some .keinZahlungsvorgang) 30 = some 32 ∧
    Basiskonto.wirksamAb (some .rechtswidrigeNutzung) 30 = some 30 ∧
    Basiskonto.wirksamAb none 30 = none ∧
    Basiskonto.wiederholtUnternehmerisch
      [{ dauerhafteOrganisation := true, geschaeftGehoertZumBetrieb := true },
       { dauerhafteOrganisation := true, geschaeftGehoertZumBetrieb := true }] = true ∧
    Basiskonto.wiederholtUnternehmerisch
      [{ dauerhafteOrganisation := true, geschaeftGehoertZumBetrieb := true }] = false := by
  decide

/-- Teil 4: Goran, Asylwerber ohne Aufenthaltstitel, hat das Recht ebenfalls; ohne irgendeinen der Tatbestände
    des § 23 Abs 1 und 2 gibt es nach dem Modell kein Recht. -/
theorem goran_asylwerber :
    Basiskonto.ergebnis { rechtmaessigerAufenthaltEU := false, asylwerber := true } {} = .mussEroeffnen ∧
    Basiskonto.ergebnis { rechtmaessigerAufenthaltEU := false } {} = .keinRechtNachModell := by
  decide

/-- Teil 5: Ermächtigung am Tag 0, Aufforderung am Tag 2, Absendung am Tag 7: alle Fristen sind
    eingehalten; der Stichtag darf frühestens am Tag 13 liegen, und mit dem Stichtag am Tag 13 liegt er
    im 13-Tage-Rahmen. -/
theorem dragana_kontowechsel :
    Kontowechsel.aufforderungRechtzeitig 0 2 = true ∧
    Kontowechsel.uebermittlungRechtzeitig 2 7 = true ∧
    Kontowechsel.stichtagZulaessig 7 12 = false ∧
    Kontowechsel.stichtagZulaessig 7 13 = true ∧
    7 + 6 ≤ 0 + 13 := by
  decide

/-- Teil 6: Strafrahmen nach § 32 Abs 2 VZKG: Verweigerung bis 30 000 Euro, überhöhtes Entgelt bis
    10 000 Euro. -/
theorem dragana_strafrahmen :
    Basiskonto.Verstoss.verweigerung.hoechststrafeCent = 3000000 ∧
    Basiskonto.Verstoss.ueberhoehtesEntgelt.hoechststrafeCent = 1000000 := by
  decide

end AustrianLawLean.Faelle.Basiskonto
