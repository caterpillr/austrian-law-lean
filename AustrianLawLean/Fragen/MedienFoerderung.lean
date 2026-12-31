import AustrianLawLean.PubFG.Foerderung
import AustrianLawLean.PresseFG.Foerderung
import AustrianLawLean.PolWerbG.Strafen

/-!
# Fragen: Medienförderung und politische Werbung

Beispielfragen zu `PubFG.Foerderung` (Publizistikförderungsgesetz 1984), `PresseFG.Foerderung` (Presseförderungsgesetz 2004)
und `PolWerbG.Strafen` (Politische-Werbung-Gesetz). Die Antworten gelten im Modell; Annahmen und offene Punkte stehen im Kopf
der Module. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.MedienFoerderung

open AustrianLawLean.PolWerbG.Strafen

/-! ## Parteien und Publizistik (PubFG) -/

/-- **Frage:** Österreich: Kann eine Partei mit vier Abgeordneten im Nationalrat ihre Bildungseinrichtung als Förderungswerber bezeichnen
lassen? **Antwort:** Nein, die Partei braucht mindestens fünf Abgeordnete (§ 1 Abs 1 Z 3 PubFG). -/
theorem frage_partei_vier_abgeordnete : AustrianLawLean.PubFG.Foerderung.bezeichnungMoeglich 4 = false := by decide

/-- **Frage:** Darf eine geförderte Bildungsstiftung eine Zuwendung von genau 150 Euro ohne Gegenleistung annehmen? **Antwort:**
Ja, in Österreich ist eine einzelne Zuwendung bis 150 Euro keine Spende (§ 5a Abs 3 Z 6 PubFG). Die Grenze gilt für jede
Zuwendung für sich. Ab 150,01 Euro wäre es eine Spende, die die Stiftung nicht annehmen darf, wenn keine andere Ausnahme des
Gesetzes gilt. -/
theorem frage_spende_150_euro :
    AustrianLawLean.PubFG.Foerderung.istSpende ⟨15000, true, false⟩ = false ∧
    AustrianLawLean.PubFG.Foerderung.darfAnnehmen ⟨2026, 3, 3⟩ true ⟨15000, true, false⟩ = some true ∧
    AustrianLawLean.PubFG.Foerderung.darfAnnehmen ⟨2026, 3, 3⟩ true ⟨15001, true, false⟩ = some false := by decide

/-- **Frage:** Österreich: Kann der Bund eine 2019 gewährte, satzungswidrig verwendete Förderung einer Parteiakademie am 2. Jänner 2025 noch
zurückverlangen? **Antwort:** Das ist offen. Die fünf Jahre enden grundsätzlich mit dem 31. Dezember 2024, sie können sich
aber wegen des Frühjahrs 2020 um bis zu 40 Tage verlängert haben. Ab dem 11. Februar 2025 ist eine Rückforderung nur dann
ausgeschlossen, wenn keine Handlung der Behörde die Frist verlängert, unterbrochen oder gehemmt hat (§ 4 Abs 3 PubFG). -/
theorem frage_rueckforderung_2024 :
    AustrianLawLean.PubFG.Foerderung.rueckforderungNochMoeglich 2019 ⟨2024, 6, 1⟩ .ja = some .ja ∧
    AustrianLawLean.PubFG.Foerderung.rueckforderungNochMoeglich 2019 ⟨2025, 1, 2⟩ .ja = some .offen ∧
    AustrianLawLean.PubFG.Foerderung.rueckforderungNochMoeglich 2019 ⟨2025, 2, 11⟩ .ja = some .nein := by decide +kernel

/-! ## Presse (PresseFG) -/

/-- **Frage:** Österreich: Bekommt eine Tageszeitung mit 9 999 verkauften Exemplaren bundesweit Presseförderung, wenn sie in einem
Bundesland 5 000 verkauft? **Antwort:** Nein, eine Tageszeitung braucht bundesweit 10 000 oder in
einem Bundesland 6 000 verkaufte Exemplare je Ausgabe (§ 2 Abs 1 Z 4 PresseFG). Das erreicht sie nicht. Nur für Zeitungen in
einer Sprache der Volksgruppen gilt das nicht (§ 2 Abs 2 PresseFG). -/
theorem frage_presse_auflage :
    AustrianLawLean.PresseFG.Foerderung.voraussetzungen { AustrianLawLean.PresseFG.Foerderung.beispielTag with auflage := 9999, bundeslandAuflage := 5000 } = AustrianLawLean.PresseFG.Foerderung.Ergebnis.ausgeschlossen := by decide

/-- **Frage:** Österreich: Erhält der fünfte Titel desselben Verlegers noch Vertriebsförderung für Tageszeitungen? **Antwort:** Ja, aber nur
mit 20 Prozent des gleichen Anteils (§ 6 Abs 2 PresseFG). Stehen 10 000 Euro für acht förderwürdige Tageszeitungen bereit,
sind das 250 Euro. Ab dem sechsten Titel gibt es nichts mehr. -/
theorem frage_presse_fuenfter_titel :
    AustrianLawLean.PresseFG.Foerderung.tagesBetrag 1000000 8 5 = .betrag 25000 ∧
    AustrianLawLean.PresseFG.Foerderung.tagesBetrag 1000000 8 6 = .nichtGefoerdert := by decide

/-- **Frage:** Österreich: Steht fest, welchen Rechenwert eine Wochenzeitung mit 2 000 Abonnementexemplaren je Nummer hat?
**Antwort:** Nein, das ist offen. Die Rechenregel lässt sich auf zwei Arten verstehen, die 28 Euro oder 29 Euro je Ausgabe
ergeben (§ 7 Abs 3 PresseFG). Das ist nur ein Zwischenwert und nicht die ausgezahlte Förderung. -/
theorem frage_presse_wochen_offen :
    AustrianLawLean.PresseFG.Foerderung.wertWoche AustrianLawLean.PresseFG.Foerderung.Lesart.gesamtfaktor 2000 ≠ AustrianLawLean.PresseFG.Foerderung.wertWoche AustrianLawLean.PresseFG.Foerderung.Lesart.jePaket 2000 := by decide

/-- **Frage:** Österreich: Ist ein Ansuchen um Presseförderung für 2026, das am 1. April 2026 eingebracht wird, noch rechtzeitig? **Antwort:**
Nein, das Ansuchen ist in den ersten drei Monaten des Jahres einzubringen (§ 3 Abs 1 PresseFG). Der letzte Tag war Dienstag,
der 31. März 2026. -/
theorem frage_presse_april :
    AustrianLawLean.PresseFG.Foerderung.ansuchenFristgerecht 2026 ⟨2026, 4, 1⟩ = .nein := by decide +kernel

/-! ## Politische Werbung (PolWerbG) -/

/-- **Frage:** Österreich: Gilt die Strafnorm des § 6 PolWerbG für einen Verstoß, der sich am 31. Mai 2026 ereignet hat? **Antwort:** Nein, die Strafnorm
gilt erst für Ereignisse ab dem 1. Juni 2026 (§ 11 Abs 1 PolWerbG). Ob ein später festgestellter Folgeverstoß an derselben
Anzeige ein eigenes Ereignis ist, sagt das Gesetz nicht. -/
theorem frage_werbung_stichtag :
    strafeNachZeitpunkt ⟨2026, 5, 31⟩ = some false ∧ strafeNachZeitpunkt ⟨2026, 6, 1⟩ = some true := by decide

/-- **Frage:** Österreich: Kann eine sehr große Online-Plattform, die die Archivierung politischer Anzeigen nach § 6 Abs 6 Z 2 PolWerbG
nicht sicherstellt, mit mehr als 100 000 Euro bestraft werden? **Antwort:** Ja, bis zu 500 000 Euro, für Ereignisse
nach dem 31. Mai 2026 (§§ 6 Abs 6 Z 2, 11 Abs 1 PolWerbG). Ein gewöhnlicher Herausgeber, der seine Archivierungspflicht
für online veröffentlichte Anzeigen nach der EU-Verordnung verletzt, zahlt bis 20 000 Euro, bei Vorsatz bis 50 000 Euro
(§ 6 Abs 3 Z 7 PolWerbG). -/
theorem frage_werbung_plattform :
    hoechstbetragEuro Taeter.plattformAbs6Z23 false = 500000 ∧ hoechstbetragEuro Taeter.herausgeberAbs3 false = 20000 ∧
    hoechstbetragEuro Taeter.herausgeberAbs3 true = 50000 := by
  decide

end AustrianLawLean.Fragen.MedienFoerderung
