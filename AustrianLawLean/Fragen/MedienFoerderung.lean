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

/-- **Frage:** Kann eine Partei mit vier Abgeordneten im Nationalrat ihre Bildungseinrichtung als Förderungswerber bezeichnen
lassen? **Antwort:** Nein, nach § 1 Abs 1 Z 3 PubFG braucht die bezeichnende Partei mindestens fünf Abgeordnete (Klubstärke). -/
theorem frage_partei_vier_abgeordnete : AustrianLawLean.PubFG.Foerderung.bezeichnungMoeglich 4 = false := by decide

/-- **Frage:** Darf eine geförderte Bildungsstiftung eine Zuwendung von genau 150 Euro ohne Gegenleistung annehmen? **Antwort:**
Ja, nach § 5a Abs 3 Z 6 PubFG ist eine Einzelzuwendung bis 150 Euro keine Spende (Grenze je Zuwendung, siehe Modul); ab
150,01 Euro wäre sie eine Spende, die sie nicht annehmen darf. -/
theorem frage_spende_150_euro :
    AustrianLawLean.PubFG.Foerderung.istSpende (⟨15000, true, false⟩ : AustrianLawLean.PubFG.Foerderung.Zuwendung) = false ∧ AustrianLawLean.PubFG.Foerderung.darfAnnehmen true (⟨15000, true, false⟩ : AustrianLawLean.PubFG.Foerderung.Zuwendung) = some true ∧
    AustrianLawLean.PubFG.Foerderung.darfAnnehmen true (⟨15001, true, false⟩ : AustrianLawLean.PubFG.Foerderung.Zuwendung) = some false := by decide

/-- **Frage:** Kann der Bund eine im Jahr 2019 gewährte Förderung, die satzungswidrig verwendet wurde, noch im Jahr 2024
zurückfordern? **Antwort:** Ja, nach der Lesart des § 4 Abs 3 PubFG (Verjährung in fünf Jahren ab Ablauf des Gewährungsjahres,
fünftes Jahr noch erfasst); der Tag im Jahr 2024 ist nicht geprüft. Ohne Unterbrechung oder Hemmung nach § 209 BAO (die hier
nicht eingegeben sind) wäre es im Jahr 2025 nein. -/
theorem frage_rueckforderung_2024 :
    AustrianLawLean.PubFG.Foerderung.rueckforderungNochMoeglich 2019 ⟨2024, 6, 1⟩ = true ∧
    AustrianLawLean.PubFG.Foerderung.rueckforderungNochMoeglich 2019 ⟨2025, 1, 1⟩ = false := by decide

/-! ## Presse (PresseFG) -/

/-- **Frage:** Bekommt eine Tageszeitung mit 9 999 verkauften Exemplaren bundesweit Presseförderung, wenn sie in einem
Bundesland 5 000 verkauft? **Antwort:** Nein, nach § 2 Abs 1 Z 4 PresseFG braucht eine Tageszeitung bundesweit 10 000 oder
in einem Bundesland 6 000 Exemplare je Nummer; beides ist hier nicht erreicht. Ausnahme nur für Zeitungen in einer
Sprache der Volksgruppen (§ 2 Abs 2 PresseFG). -/
theorem frage_presse_auflage :
    AustrianLawLean.PresseFG.Foerderung.voraussetzungen { AustrianLawLean.PresseFG.Foerderung.beispielTag with auflage := 9999, bundeslandAuflage := 5000 } = AustrianLawLean.PresseFG.Foerderung.Ergebnis.ausgeschlossen := by decide

/-- **Frage:** Erhält der fünfte Titel desselben Verlegers noch Vertriebsförderung? **Antwort:** Ja, aber nur 20 vH des
gleichen Anteils (§ 6 Abs 2 PresseFG). Bei 1 000 000 Cent und vier Tageszeitungen sind das 50 000 Cent; ab dem sechsten Titel
gibt es nichts mehr. -/
theorem frage_presse_fuenfter_titel :
    AustrianLawLean.PresseFG.Foerderung.tagesBetrag 1000000 4 5 = some 50000 ∧ AustrianLawLean.PresseFG.Foerderung.tagesBetrag 1000000 4 6 = none := by decide

/-- **Frage:** Wie viel Wochenzeitungs-Förderung bekommt eine Wochenzeitung mit 2 000 Abonnementexemplaren je Nummer?
**Antwort:** Offen: Der Faktor des § 7 Abs 3 PresseFG lässt zwei Lesarten zu, die 28 000 bzw. 29 000 Milli-Euro je Nummer
ergeben. Der Text entscheidet nicht, welche gilt. -/
theorem frage_presse_wochen_offen :
    AustrianLawLean.PresseFG.Foerderung.wertWoche AustrianLawLean.PresseFG.Foerderung.Lesart.gesamtfaktor 2000 ≠ AustrianLawLean.PresseFG.Foerderung.wertWoche AustrianLawLean.PresseFG.Foerderung.Lesart.jePaket 2000 := by decide

/-! ## Politische Werbung (PolWerbG) -/

/-- **Frage:** Gilt die Strafnorm des § 6 PolWerbG für einen Verstoß, der sich am 31. Mai 2026 ereignet hat? **Antwort:** Nein,
§ 6 gilt nur für Sachverhalte, die sich nach dem 31. Mai 2026 ereignen (§ 11 Abs 1 PolWerbG). Ab 1. Juni 2026 gilt er. Ob ein
später festgestellter Folgeverstoß an derselben Anzeige ein eigenes Ereignis ist, ist nicht geregelt. -/
theorem frage_werbung_stichtag :
    strafeNachZeitpunkt 2026 5 31 = false ∧ strafeNachZeitpunkt 2026 6 1 = true := by decide

/-- **Frage:** Wie hoch kann die Geldstrafe für eine sehr große Online-Plattform sein, die die Archivierung politischer
Anzeigen nicht sicherstellt? **Antwort:** Ja, bis zu 500 000 Euro nach § 6 Abs 6 Z 2 PolWerbG; ein Herausgeber nach Z 1
bis zu 100 000 Euro. -/
theorem frage_werbung_plattform :
    hoechstbetragEuro Taeter.plattformAbs6Z23 false = 500000 ∧ hoechstbetragEuro Taeter.herausgeberAbs6Z1 false = 100000 := by
  decide

end AustrianLawLean.Fragen.MedienFoerderung
