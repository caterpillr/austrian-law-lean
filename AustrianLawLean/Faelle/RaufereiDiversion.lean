import AustrianLawLean.StGB.Delikte
import AustrianLawLean.StPO.Diversion
import AustrianLawLean.StPO.Haft
import AustrianLawLean.StPO.Rechte
import AustrianLawLean.StPO.Beendigung

/-!
# Fall 6.5: Nach der Rauferei: Festnahme, Diversion und der verletzte Lukas

## Sachverhalt

Jonas (19, Student, wohnt seit Jahren bei seinen Eltern in Graz) streitet nach einem Fußballabend vor
einem Lokal mit Lukas. Er schlägt ihm mit der Faust ins Gesicht; Lukas erleidet einen Nasenbeinbruch,
der erst nach 30 Tagen verheilt ist (Misshandlungsvorsatz, § 83 Abs 2, § 84 Abs 1 StGB). Die Polizei
betritt Jonas unmittelbar nach der Tat. Sie nimmt ihn fest, belehrt ihn über den Gegenstand des Verdachts
und seine Rechte und fragt, ob er einen Verteidiger beiziehen will; Jonas erklärt, darauf zu
verzichten. Die Staatsanwaltschaft hält Fluchtgefahr für denkbar, beantragt aber keine
Untersuchungshaft. Jonas ist nicht vorbestraft, bereut die Tat, entschuldigt sich und will den
Schaden gutmachen. Lukas verlangt 1500 Euro Schmerzengeld und erklärt sich als Privatbeteiligter.
Jonas verdient nebenbei so viel, dass ein Tagessatz 40 Euro wäre; die Kosten eines Verfahrens würden
250 Euro betragen.

Was durfte die Polizei? Gibt es Untersuchungshaft? Welche Rechte hat Lukas? Kann die
Staatsanwaltschaft die Anklage ersparen (Diversion), und was wäre die Obergrenze des Geldbetrags? Was
geschieht, wenn Jonas nicht zahlt, und was, wenn die Tat schwerer wäre oder es zu einem Urteil kommt?

## Was der Fall zeigt

Das Strafverfahren berührt vier Module: Festnahme und Untersuchungshaft (`StPO.Haft`), Rechte der
Beteiligten (`StPO.Rechte`), Einstellung und Diversion (`StPO.Beendigung`, `StPO.Diversion`) und die
Strafdrohung aus dem Strafgesetzbuch (`StGB.Delikte`).

* **Die Tat ist ein Vergehen bis 3 Jahre:** Die Strafdrohung folgt aus dem StGB-Modul
  (`jonas_strafdrohung`): 30 Tage Heilungsdauer sind eine schwere Körperverletzung (§ 84 Abs 1), bei
  Misshandlungsvorsatz bis 3 Jahre.
* **Festnahme ja, Untersuchungshaft nein:** Auf frischer Tat betreten ist die Festnahme zulässig
  (§ 170 Abs 1 Z 1). Für die Untersuchungshaft fehlt der Haftgrund: Bei einem Höchstmaß bis fünf
  Jahre, geordneten Lebensverhältnissen und festem Wohnsitz im Inland ist Fluchtgefahr nicht
  anzunehmen (§ 173 Abs 3 Satz 1; `jonas_festnahme_und_haft`). Fehlte der Antrag der Staatsanwaltschaft,
  wäre sie ohnehin unzulässig.
* **Verzicht auf den Verteidiger gilt nur bei der Polizei:** Der Verzicht des § 59 Abs 1 gilt für die
  Anhaltung durch die Kriminalpolizei; käme Jonas in eine Justizanstalt, wäre die Beiziehung wieder zu
  ermöglichen (`jonas_verteidiger`).
* **Lukas ist Opfer und, nach Erklärung, Privatbeteiligter:** Er hat die Opferrechte des § 66, etwa
  Akteneinsicht, und mit der Erklärung auch die fünf Rechte des § 67 Abs 6, darunter die Berufung wegen
  der privatrechtlichen Ansprüche (`lukas_rechte`). Ohne Erklärung hätte er diese nicht.
* **Diversion statt Anklage:** Höchstens fünf Jahre bedroht, keine schwere Schuld, kein Tod, kein
  Amtsdelikt: Die Voraussetzungen des § 198 Abs 2 sind erfüllt; die Staatsanwaltschaft hat
  nach dem 11. Hauptstück vorzugehen, wenn eine Bestrafung nicht geboten erscheint. Die Einstellung
  wegen Geringfügigkeit (§ 191) greift nicht, weil der Störwert der Tat (Nasenbeinbruch) nicht gering ist;
  deshalb bleibt die Diversion (`jonas_diversion`). Der Geldbetrag dürfte höchstens 180 Tagessätze
  zu 40 Euro plus 250 Euro Kosten, also 7450 Euro betragen; die Schadensgutmachung kommt dazu
  (`jonas_geldbetrag`).
* **Schwere Schuld sperrt, Nichtzahlung setzt fort:** Hielte man die Schuld für schwer, ginge das
  Verfahren weiter. Zahlt Jonas nicht (rechtzeitig), ist das Verfahren fortzusetzen, außer aus
  besonderen Gründen vertretbar (§ 205 Abs 2 Z 1, Abs 3); nach dem endgültigen Rücktritt nur mehr
  unter den Voraussetzungen der ordentlichen Wiederaufnahme (`jonas_nichtzahlung`).
* **Variante Urteil:** Käme es zu einem Urteil des Landesgerichts, wären Nichtigkeitsbeschwerde und
  Berufung binnen drei Tagen anzumelden, die Ausführungsfrist beträgt dann vier Wochen
  (`jonas_rechtsmittel`).

## Verwendete Normen

RIS, geltende Fassung am 4. Dezember 2026, CC BY 4.0. Der Wortlaut steht in den importierten
Modulen: StPO § 49 (`NOR40267158`), § 50 (`NOR40181022`), § 58 (`NOR40221668`), § 59
(`NOR40261194`), § 65 (`NOR40181026`), § 66 (`NOR40267162`), § 67 (`NOR40229378`), § 170
(`NOR40258338`), § 173 (`NOR40281254`), § 174 (`NOR40267187`), § 175 (`NOR40189439`), § 190
(`NOR40267188`), § 191 (`NOR40092941`), §§ 198 bis 205 (`NOR40189442`, `NOR40189463`,
`NOR40092944`, `NOR40092945`, `NOR40050661`, `NOR40092946`, `NOR40173771`, `NOR40164029`), § 284
(`NOR40267192`), § 294 (`NOR40267194`), § 466 (`NOR40267205`).

## Nicht modelliert

* Ob Jonas schuldig ist, ob die Schuld schwer ist (§ 32 StGB) und ob eine Bestrafung aus spezial- oder
  generalpräventiven Gründen geboten erscheint (hier angenommen: nein; Parameter).
* Welche Diversionsvariante die Staatsanwaltschaft wählt (Ermessen), die Höhe des Geldbetrags im
  Einzelnen, der Pauschalkostenbeitrag (§ 388), die Information des Opfers und des Beschuldigten
  (§§ 206, 207) und die Zustimmung des Opfers beim Tatausgleich (§ 204 Abs 2).
* Zuständigkeit (Bezirks- oder Landesgericht, Einzelrichter), Anklage, Hauptverhandlung, Höhe des
  Schmerzengeldes, Wertung des „dringenden Tatverdachts“ und der Haftgründe im Einzelnen.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Faelle.RaufereiDiversion

open StGB.AllgemeinerTeil StGB.Delikte StPO

/-- Jonas’ Tat: Körperverletzung mit Misshandlungsvorsatz, 30 Tage Heilungsdauer. -/
def jonasTat : Koerperverletzung :=
  { schuld := .misshandlungsvorsatz, heilungsdauerTage := 30, anSichSchwer := false,
    geschuetzteBerufsgruppe := false, beamterZeugeSachverstaendiger := false,
    qualifikation84Abs5 := false, opferAngehoeriger := false, taeterGesundheitsberuf := false,
    groessereZahlMenschen := false }

/-- Teil 0: 30 Tage sind eine schwere Körperverletzung (§ 84 Abs 1 StGB), bei Misshandlungsvorsatz bis
    drei Jahre, ein Vergehen. Das Höchstmaß liegt über sechs Monaten, aber nicht über fünf Jahren. -/
theorem jonas_strafdrohung :
    istSchwereKv jonasTat = true ∧ strafrahmenKv jonasTat = .freiheitsstrafeMonate 0 36 ∧
    deliktsart true (strafrahmenKv jonasTat) = .vergehen ∧
    Diversion.hoechstmassUeber (strafrahmenKv jonasTat) 6 = true ∧
    Diversion.hoechstmassUeber (strafrahmenKv jonasTat) 60 = false := by
  decide

/-- Teil 1: Auf frischer Tat betreten, deshalb zulässige Festnahme (§ 170 Abs 1 Z 1). Die
    Untersuchungshaft scheitert am Haftgrund: Die Staatsanwaltschaft „sieht“ Fluchtgefahr, aber bei
    Höchstmaß bis fünf Jahre, geordneten Verhältnissen und festem Wohnsitz im Inland ist sie nicht
    anzunehmen (§ 173 Abs 3). Wäre Jonas ohne Wohnsitz im Inland, bliebe die Fluchtgefahr (dann wäre die
    Untersuchungshaft bei Antrag zulässig, wenn alle übrigen Voraussetzungen vorliegen). -/
theorem jonas_festnahme_und_haft :
    Haft.festnahme { drohung := strafrahmenKv jonasTat, frischeTat := true } = .zulaessig ∧
    Haft.pruefeUhaft { drohung := strafrahmenKv jonasTat, fluchtgefahr := true,
                       geordneteVerhaeltnisse := true, festerWohnsitzInland := true }
      = .unzulaessig .keinHaftgrund ∧
    Haft.pruefeUhaft { drohung := strafrahmenKv jonasTat, fluchtgefahr := true,
                       geordneteVerhaeltnisse := true }
      = .zulaessig := by
  decide

/-- Teil 1b: Jonas verzichtet bei der Polizei ausdrücklich auf einen Verteidiger; das gilt nur bis zur
    Einlieferung in die Justizanstalt (§ 59 Abs 1). Eine Beschränkung des Kontakts ist ohne unbedingt
    notwendige sofortige Ermittlung nicht zulässig (§ 59 Abs 2). -/
theorem jonas_verteidiger :
    Rechte.verteidigerZuErmoeglichen { verzichtErklaert := true } = false ∧
    Rechte.verteidigerZuErmoeglichen { verzichtErklaert := true, eingeliefert := true } = true ∧
    Rechte.kontaktBeschraenkbar {} = false ∧
    Rechte.belehrung false = .sofortErteilen := by
  decide

/-- Lukas vor seiner Erklärung. -/
def lukas : Rechte.Betroffener :=
  { gewaltDrohungSexuellAbhaengigkeit := true, schadenOderBeeintraechtigung := true }

/-- Teil 2: Lukas ist Opfer (§ 65 Z 1 lit a, c) und hat die Opferrechte, etwa Akteneinsicht; erst mit
    der wirksamen Erklärung ist er Privatbeteiligter (§ 65 Z 2) und kann Berufung wegen seiner
    privatrechtlichen Ansprüche erheben (§ 67 Abs 6 Z 5). Seine Erklärung ist vor dem Schluss des
    Beweisverfahrens mit Bezifferung (1500 Euro) rechtzeitig. -/
theorem lukas_rechte :
    Rechte.istOpfer lukas = true ∧ Rechte.istPrivatbeteiligter lukas = false ∧
    Rechte.hatRecht lukas .akteneinsicht = true ∧
    Rechte.hatRecht lukas .berufungPrivatrechtlich = false ∧
    Rechte.istPrivatbeteiligter { lukas with erklaerungWirksam := true } = true ∧
    Rechte.hatRecht { lukas with erklaerungWirksam := true } .berufungPrivatrechtlich = true ∧
    Rechte.zurueckweisung false .ermittlungsverfahren true = none := by
  decide

/-- Der Fall aus Sicht des § 198 StPO: Bestrafung nicht geboten, schwere Schuld nicht gegeben. -/
def jonasDiversion : Diversion.Fall :=
  { drohung := strafrahmenKv jonasTat }

/-- Teil 3: Nach §§ 190, 191, 198 StPO: Kein Einstellungsgrund, Geringfügigkeit scheitert am
    Störwert; die Diversion ist geboten. Bei schwerer Schuld oder bei Bestrafungsbedürfnis nicht. -/
theorem jonas_diversion :
    Diversion.ergebnis jonasDiversion = .diversionGeboten ∧
    Beendigung.ausgang {} false false jonasDiversion = .diversion ∧
    Beendigung.ausgang {} true false jonasDiversion = .einstellung191 ∧
    Diversion.ergebnis { jonasDiversion with schwereSchuld := true } = .unzulaessig ∧
    Diversion.ergebnis { jonasDiversion with bestrafungGeboten := true } = .bestrafungGeboten ∧
    Beendigung.ausgang {} false false { jonasDiversion with schwereSchuld := true }
      = .weiterVerfolgung := by
  decide

/-- Teil 3b: Obergrenze des Geldbetrags: 180 Tagessätze zu 40 Euro plus 250 Euro Kosten sind 7450 Euro
    (§ 200 Abs 2); 1200 Euro sind zulässig, 8000 nicht. Zahlung binnen 14 Tagen; gemeinnützige
    Leistungen höchstens 240 Stunden; Probezeit ein bis zwei Jahre. -/
theorem jonas_geldbetrag :
    Diversion.geldbetragHoechstCent 4000 25000 = 745000 ∧
    Diversion.geldbetragZulaessig 120000 4000 25000 = true ∧
    Diversion.geldbetragZulaessig 800000 4000 25000 = false ∧
    Diversion.zahlungRechtzeitig 14 = true ∧ Diversion.zahlungRechtzeitig 15 = false ∧
    Diversion.gemeinnuetzigZulaessig 8 40 240 = true ∧
    Diversion.probezeitZulaessig 12 = true ∧ Diversion.probezeitZulaessig 36 = false := by
  decide

/-- Teil 3c: Zahlt Jonas nicht rechtzeitig, ist das Verfahren fortzusetzen (§ 205 Abs 2 Z 1), es sei
    denn, besondere Gründe machen das Absehen vertretbar (Abs 3). Nach dem endgültigen Rücktritt gibt
    es keine Fortsetzung mehr, nur die ordentliche Wiederaufnahme (Abs 1). Ein neues Verfahren wegen
    einer anderen Tat führt erst mit der Anklage zur Fortsetzung. -/
theorem jonas_nichtzahlung :
    Diversion.fortsetzung { leistungFehlt := true } = .fortsetzen ∧
    Diversion.fortsetzung { leistungFehlt := true, absehenVertretbar := true } = .absehenMoeglich ∧
    Diversion.fortsetzung { endgueltigZurueckgetreten := true, leistungFehlt := true }
      = .nurWiederaufnahme ∧
    Diversion.fortsetzung { neuesVerfahren := true } = .keineFortsetzung ∧
    Diversion.fortsetzung { neuesVerfahren := true, neueAnklage := true } = .fortsetzen := by
  decide

/-- Teil 4: Variante mit Urteil des Landesgerichts am Tag 0 in Anwesenheit von Jonas: Anmeldung der
    Berufung am dritten Tag ist rechtzeitig, am vierten nicht (§ 294 Abs 1 mit § 284 Abs 1); die
    Anmeldung hat aufschiebende Wirkung, außer er erklärt, die Strafe antreten zu wollen. Die
    Ausführung ist vier Wochen nach der Anmeldung fällig (§ 294 Abs 2), bei späterer Zustellung der
    Urteilsabschrift (Tag 10) vier Wochen danach. Haftfristen gibt es nach der Anklage nicht mehr
    (§ 175 Abs 5). -/
theorem jonas_rechtsmittel :
    Beendigung.anmeldungRechtzeitig .landesgericht .berufung true 0 0 3 = some true ∧
    Beendigung.anmeldungRechtzeitig .landesgericht .berufung true 0 0 4 = some false ∧
    Beendigung.aufschiebend .landesgericht .berufung false = some true ∧
    Beendigung.aufschiebend .landesgericht .berufung true = some false ∧
    Beendigung.ausfuehrungsfristEnde 3 none = 31 ∧
    Beendigung.ausfuehrungsfristEnde 3 (some 10) = 38 ∧
    Haft.wirksamkeit true 1 = .unbegrenztNachAnklage ∧
    Haft.wirksamkeit false 0 = .begrenzt (.tage 14) := by
  decide

end AustrianLawLean.Faelle.RaufereiDiversion
