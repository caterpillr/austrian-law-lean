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
150,01 Euro wäre sie eine Spende, die sie nicht annehmen darf, sofern keine andere Ausnahme des § 5a Abs 3 greift. -/
theorem frage_spende_150_euro :
    AustrianLawLean.PubFG.Foerderung.istSpende ⟨15000, true, false⟩ = false ∧
    AustrianLawLean.PubFG.Foerderung.darfAnnehmen ⟨2026, 3, 3⟩ true ⟨15000, true, false⟩ = some true ∧
    AustrianLawLean.PubFG.Foerderung.darfAnnehmen ⟨2026, 3, 3⟩ true ⟨15001, true, false⟩ = some false := by decide

/-- **Frage:** Kann der Bund eine 2019 gewährte, satzungswidrig verwendete Förderung am 2. Jänner 2025 noch zurückverlangen?
**Antwort:** Offen. Die fünf Jahre des § 4 Abs 3 PubFG enden nach der Lesart mit dem 31. Dezember 2024 (am 1. Juni 2024 also
ja), doch die Frist lief im Frühjahr 2020: Ist sie um bis zu 40 Tage gehemmt (§ 2 1. COVID-19-JuBG), geht es länger. Ab dem
11. Februar 2025 nein, jeweils ohne Unterbrechung oder Hemmung nach § 209 BAO, die nicht eingegeben sind. -/
theorem frage_rueckforderung_2024 :
    AustrianLawLean.PubFG.Foerderung.rueckforderungNochMoeglich 2019 ⟨2024, 6, 1⟩ = some .ja ∧
    AustrianLawLean.PubFG.Foerderung.rueckforderungNochMoeglich 2019 ⟨2025, 1, 2⟩ = some .offen ∧
    AustrianLawLean.PubFG.Foerderung.rueckforderungNochMoeglich 2019 ⟨2025, 2, 11⟩ = some .nein := by decide +kernel

/-! ## Presse (PresseFG) -/

/-- **Frage:** Bekommt eine Tageszeitung mit 9 999 verkauften Exemplaren bundesweit Presseförderung, wenn sie in einem
Bundesland 5 000 verkauft? **Antwort:** Nein, nach § 2 Abs 1 Z 4 PresseFG braucht eine Tageszeitung bundesweit 10 000 oder
in einem Bundesland 6 000 Exemplare je Nummer; beides ist hier nicht erreicht. Ausnahme nur für Zeitungen in einer
Sprache der Volksgruppen (§ 2 Abs 2 PresseFG). -/
theorem frage_presse_auflage :
    AustrianLawLean.PresseFG.Foerderung.voraussetzungen { AustrianLawLean.PresseFG.Foerderung.beispielTag with auflage := 9999, bundeslandAuflage := 5000 } = AustrianLawLean.PresseFG.Foerderung.Ergebnis.ausgeschlossen := by decide

/-- **Frage:** Erhält der fünfte Titel desselben Verlegers noch Vertriebsförderung für Tageszeitungen? **Antwort:** Ja, aber
nur 20 vH des gleichen Anteils (§ 6 Abs 2 PresseFG). Bei 1 000 000 Cent und acht förderungswürdigen Tageszeitungen sind das
25 000 Cent; ab dem sechsten Titel gibt es nichts mehr. Lesart: Gekürzte Beträge werden nicht umverteilt. -/
theorem frage_presse_fuenfter_titel :
    AustrianLawLean.PresseFG.Foerderung.tagesBetrag 1000000 8 5 = .betrag 25000 ∧
    AustrianLawLean.PresseFG.Foerderung.tagesBetrag 1000000 8 6 = .nichtGefoerdert := by decide

/-- **Frage:** Steht fest, welchen Rechenwert eine Wochenzeitung mit 2 000 Abonnementexemplaren je Nummer hat?
**Antwort:** Offen: Der Faktor des § 7 Abs 3 PresseFG lässt zwei Lesarten zu, die 28 000 bzw. 29 000 Milli-Euro je Nummer
ergeben. Das ist ein Rechenwert vor der Zahl der Nummern, dem Verteilungsschlüssel und der Kürzung nach § 7 Abs 2, nicht die
ausgezahlte Förderung. -/
theorem frage_presse_wochen_offen :
    AustrianLawLean.PresseFG.Foerderung.wertWoche AustrianLawLean.PresseFG.Foerderung.Lesart.gesamtfaktor 2000 ≠ AustrianLawLean.PresseFG.Foerderung.wertWoche AustrianLawLean.PresseFG.Foerderung.Lesart.jePaket 2000 := by decide

/-- **Frage:** Ist ein Ansuchen um Presseförderung für 2026, das am 1. April 2026 einlangt, noch rechtzeitig? **Antwort:**
Nein, nach § 3 Abs 1 PresseFG sind Ansuchen innerhalb der ersten drei Monate des Kalenderjahres einzubringen; der 31. März
2026 ist ein Dienstag. -/
theorem frage_presse_april :
    AustrianLawLean.PresseFG.Foerderung.ansuchenFristgerecht 2026 ⟨2026, 4, 1⟩ = .nein := by decide +kernel

/-! ## Politische Werbung (PolWerbG) -/

/-- **Frage:** Gilt die Strafnorm des § 6 PolWerbG für einen Verstoß, der sich am 31. Mai 2026 ereignet hat? **Antwort:** Nein,
§ 6 gilt nur für Sachverhalte, die sich nach dem 31. Mai 2026 ereignen (§ 11 Abs 1 PolWerbG). Ab 1. Juni 2026 gilt er. Ob ein
später festgestellter Folgeverstoß an derselben Anzeige ein eigenes Ereignis ist, ist nicht geregelt. -/
theorem frage_werbung_stichtag :
    strafeNachZeitpunkt 2026 5 31 = false ∧ strafeNachZeitpunkt 2026 6 1 = true := by decide

/-- **Frage:** Kann eine sehr große Online-Plattform, die die Archivierung politischer Anzeigen nach § 6 Abs 6 Z 2 PolWerbG
nicht sicherstellt, mit mehr als 100 000 Euro bestraft werden? **Antwort:** Ja, bis zu 500 000 Euro (§ 6 Abs 6 Z 2 PolWerbG), für Ereignisse nach dem 31. Mai 2026 (§ 11 Abs 1).
Ein gewöhnlicher Herausgeber, der der Archivierungspflicht des Art 13 Abs 4 der Verordnung (EU) 2024/900 für über einen
Online-Dienst veröffentlichte Anzeigen nicht nachkommt, fällt unter § 6 Abs 3 Z 7 PolWerbG (bis 20 000
Euro bei Fahrlässigkeit, bis 50 000 Euro bei Vorsatz). -/
theorem frage_werbung_plattform :
    hoechstbetragEuro Taeter.plattformAbs6Z23 false = 500000 ∧ hoechstbetragEuro Taeter.herausgeberAbs3 false = 20000 ∧
    hoechstbetragEuro Taeter.herausgeberAbs3 true = 50000 := by
  decide

end AustrianLawLean.Fragen.MedienFoerderung
