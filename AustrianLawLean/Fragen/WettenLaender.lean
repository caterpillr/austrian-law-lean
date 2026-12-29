import AustrianLawLean.BgldWettGebG.Gebuehren
import AustrianLawLean.BgldWettGebG.Strafen
import AustrianLawLean.NOeWettG.Wettterminalabgabe
import AustrianLawLean.NOeWettG.Strafen
import AustrianLawLean.KrntTBWG.Bewilligung
import AustrianLawLean.KrntTBWG.Strafen
import AustrianLawLean.BgldWettGebG.Sorgfalt
import AustrianLawLean.NOeWettG.Wettschutz
import AustrianLawLean.KrntTBWG.Wettschutz

/-!
# Fragen: Wettunternehmer in Burgenland, Niederösterreich und Kärnten

Beispielfragen an die Module `BgldWettGebG`, `NOeWettG` und `KrntTBWG`. Die Antworten gelten im Modell
(Fassung am 29. Dezember 2026, siehe die Köpfe der Module). Jede Antwort beginnt mit Ja, Nein, Offen oder dem Betrag.
Die Beträge der Abgabe in Niederösterreich sind Eingaben (Anmerkungen des RIS, nicht gegen die Kundmachung geprüft).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.WettenLaender

open AustrianLawLean.BgldWettGebG AustrianLawLean.NOeWettG AustrianLawLean.KrntTBWG

/-! ## Burgenland -/

/-- **Frage:** Burgenland: Fällt bei 1 000 Heller Gewinn auf 1 000 Heller Einsatz eine Gewinstgebühr von 50 Heller an?
    **Antwort:** Ja (§ 4, Anlage 1). Das Gesetz regelt keine Umrechnung in Euro. -/
theorem frage_bgld_gewinstgebuehr :
    gewinstGebuehr 1000 1000 = some 50 := by
  decide

/-- **Frage:** Burgenland: Sind bei 1 001 Heller Gewinn auf 1 000 Heller Einsatz die 110 Heller des Tarifs zu zahlen?
    **Antwort:** Nein. Anlage 1 Anmerkung 3 lässt höchstens 51 Heller zu; welcher Betrag bis dahin gilt, ist offen. -/
theorem frage_bgld_stufengrenze :
    tarifBetrag 1001 10 = 110 ∧ gewinstDeckel 1001 1000 = some 51 ∧ gewinstGebuehr 1001 1000 = none := by
  decide

/-- **Frage:** Burgenland: Bleibt ein Gewinn von 20 Heller gebührenfrei?
    **Antwort:** Ja (Anlage 1 Anmerkung 1). -/
theorem frage_bgld_freigrenze :
    gewinstGebuehr 20 1000 = some 0 := by
  decide

/-- **Frage:** Burgenland: Kann eine schwerwiegende, wiederholte oder systematische Übertretung der §§ 2a bis 2h eine Million Euro kosten?
    **Antwort:** Ja, wenn sich der Gewinn nicht beziffern lässt, für Taten ab dem 26. Mai 2020 (§ 11 Abs 2). -/
theorem frage_bgld_strafe :
    BgldWettGebG.schwerHoechstbetrag ⟨2026, 12, 29⟩ none = some 1000000 := by
  decide

/-- **Frage:** Burgenland: Muss sich ausweisen, wer mit einer Wette 2 000,01 Euro gewinnt?
    **Antwort:** Ja, bei der Auszahlung (§ 2a Abs 7). -/
theorem frage_bgld_ausweis :
    ausweisBeiGewinn ⟨2026, 12, 29⟩ 200001 = some true := by
  decide

/-- **Frage:** Burgenland: Genügt es, die Veranstaltung 47 Stunden vorher anzuzeigen?
    **Antwort:** Nein, die Anzeige muss spätestens 48 Stunden vorher erstattet sein (§ 9 Abs 1). -/
theorem frage_bgld_anzeige :
    anzeigeRechtzeitig ⟨2026, 12, 29⟩ (47 * 60) = some false := by
  decide

/-! ## Niederösterreich -/

/-- **Frage:** NÖ: Ist die volle Monatsabgabe fällig, wenn ein Wettterminal an 15 von 30 Tagen aufgestellt oder in Betrieb war?
    **Antwort:** Ja (§ 23 Abs 2). Die 226 Euro sind der Betrag der RIS-Anmerkung für 2026. -/
theorem frage_noe_halber_monat :
    monatsAbgabeCent 22600 15 30 = some 22600 := by
  decide

/-- **Frage:** NÖ: Was kostet ein Terminal, das nur an 12 von 30 Tagen aufgestellt oder in Betrieb war, beim Betrag von 175 Euro?
    **Antwort:** 70 Euro, den Anteil der Kalendertage (§ 23 Abs 2). Geht die Teilung nicht in Cent auf, ist die Rundung offen. -/
theorem frage_noe_anteilig :
    monatsAbgabeCent 17500 12 30 = some 7000 ∧ monatsAbgabeCent 22600 14 30 = none := by
  decide

/-- **Frage:** NÖ: Darf die Abrechnung für März 2027 noch am 18. Mai 2027 vorgelegt werden?
    **Antwort:** Ja, nach der Lesart, dass § 108 Abs 3 BAO gilt: Der 15. Mai ist ein Samstag vor Pfingsten (§ 23 Abs 3). -/
theorem frage_noe_abrechnung :
    abrechnungsFrist ⟨2027, 3, 1⟩ = some ⟨2027, 5, 18⟩ := by
  decide +kernel

/-- **Frage:** NÖ: War die Wettterminalabgabe schon für 2020 zu zahlen?
    **Antwort:** Nein, der Abschnitt gilt ab dem 1. Jänner 2021 (§ 30 Abs 2). -/
theorem frage_noe_abgabe_2020 :
    abgabeGilt ⟨2020, 12, 31⟩ = false ∧ abgabeGilt ⟨2021, 1, 1⟩ = true := by
  decide

/-- **Frage:** NÖ: Darf der Wettunternehmer 600 Euro auf eine einzige Wette annehmen?
    **Antwort:** Nein (§ 8 Abs 1 Z 2). -/
theorem frage_noe_einsatz :
    verbotenAlterOderEinsatz ⟨2026, 12, 29⟩ 30 60000 = some true := by
  decide

/-- **Frage:** NÖ: Braucht man am Wettterminal auch für 5 Euro Einsatz eine Wettkundenkarte?
    **Antwort:** Ja (§ 13 Abs 2). -/
theorem frage_noe_karte :
    karteNoetig ⟨2026, 12, 29⟩ true 500 = some true := by
  decide

/-! ## Kärnten -/

/-- **Frage:** Kärnten: Darf um 3 Uhr früh am Wettterminal gewettet werden?
    **Antwort:** Nein, von 2 bis 8 Uhr ist das nicht zu ermöglichen (§ 9a Abs 4 Z 6). -/
theorem frage_krnt_nacht :
    terminalSperrzeit ⟨2026, 12, 29⟩ 180 = some true := by
  decide

/-- **Frage:** Kärnten: Kann eine Selbstsperre nach einem Jahr auf schriftliches Verlangen aufgehoben werden?
    **Antwort:** Nein, frühestens nach zwei Jahren (§ 9b Abs 5). -/
theorem frage_krnt_selbstsperre :
    aufhebungMoeglich ⟨2027, 3, 1⟩ ⟨2028, 3, 1⟩ true = some .nein := by
  decide

/-- **Frage:** Kärnten: Genügt für einen festen Standort ein Kreditrahmen von genau 72 600 Euro?
    **Antwort:** Offen: Nach „wenigstens“ ja, nach „übersteigen“ nein (§ 5 Abs 1). -/
theorem frage_krnt_bankgarantie :
    betragReicht .festerStandort .wenigstens 72600 = true ∧ betragReicht .festerStandort .uebersteigen 72600 = false := by
  decide

/-- **Frage:** Kärnten: Ist eine Tätigkeit von 14 Tagen mit neun Veranstaltungen noch vorübergehend?
    **Antwort:** Ja, nach der Lesart des Modells: Es genügt, dass eine der beiden Grenzen eingehalten ist; der Aufrufer zählt die Tage und Veranstaltungen des Kalenderjahres. Die Befugnis nach § 1 Abs 3 und die Anzeige sind vorausgesetzt. -/
theorem frage_krnt_voruebergehend :
    voruebergehendAm ⟨2026, 12, 29⟩ 14 9 = some true := by
  decide

/-- **Frage:** Kärnten: Ist die Strafe für eine Verletzung der Geldwäschepflichten, die nicht schwerwiegend, wiederholt oder systematisch ist, mit 22 000 Euro begrenzt?
    **Antwort:** Ja (§ 12e Abs 1). -/
theorem frage_krnt_strafe :
    geldstrafeGeldwaescheAm ⟨2026, 12, 29⟩ = some 22000 := by
  decide

/-- **Frage:** Kärnten: Wie hoch ist die Höchststrafe für einen schweren Verstoß gegen eine in § 12e Abs 2 aufgezählte Bestimmung bei 100 Euro Nutzen?
    **Antwort:** Offen: eine Million Euro oder 200 Euro, je nach Lesart. Für nicht aufgezählte Bestimmungen bleibt es bei 22 000 Euro. -/
theorem frage_krnt_strafe_schwer :
    KrntTBWG.schwerHoechstbetrag ⟨2026, 12, 29⟩ true (some 100) = none ∧ KrntTBWG.schwerHoechstbetrag ⟨2026, 12, 29⟩ false (some 100) = some 22000 := by
  decide

end AustrianLawLean.Fragen.WettenLaender
