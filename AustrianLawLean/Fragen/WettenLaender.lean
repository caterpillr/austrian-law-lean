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

/-- **Frage:** Burgenland: Zahlen Sie bei 1 000 Heller Einsatz und 1 000 Heller Gewinn 50 Heller Gewinstgebühr?
    **Antwort:** Ja (§ 4, Anlage 1). Der Tarif rechnet in Heller, und das Gesetz nennt keine Umrechnung in Euro. -/
theorem frage_bgld_gewinstgebuehr :
    gewinstGebuehr 1000 1000 = some 50 := by
  decide

/-- **Frage:** Burgenland: Sind bei 1 001 Heller Gewinn auf 1 000 Heller Einsatz die 110 Heller des Tarifs zu zahlen?
    **Antwort:** Nein. Eine Anmerkung zum Tarif lässt höchstens 51 Heller zu (Anlage 1 Anmerkung 3). Welcher Betrag bis dahin gilt, ist offen. -/
theorem frage_bgld_stufengrenze :
    tarifBetrag 1001 10 = 110 ∧ gewinstDeckel 1001 1000 = some 51 ∧ gewinstGebuehr 1001 1000 = none := by
  decide

/-- **Frage:** Burgenland: Bleibt Ihr Gewinn von 20 Heller gebührenfrei?
    **Antwort:** Ja (Anlage 1 Anmerkung 1). -/
theorem frage_bgld_freigrenze :
    gewinstGebuehr 20 1000 = some 0 := by
  decide

/-- **Frage:** Burgenland: Kann Ihnen für schwere oder wiederholte Verstöße gegen die Geldwäschepflichten eine Strafe von einer Million Euro drohen?
    **Antwort:** Ja, wenn sich der Gewinn aus dem Verstoß nicht beziffern lässt. Das gilt für Taten ab dem 26. Mai 2020 (§ 11 Abs 2). -/
theorem frage_bgld_wettstrafe :
    BgldWettGebG.schwerHoechstbetrag ⟨2026, 12, 29⟩ none = some 1000000 := by
  decide

/-- **Frage:** Burgenland: Müssen Sie sich ausweisen, wenn Sie mit einer Wette 2 000,01 Euro gewinnen?
    **Antwort:** Ja, bei der Auszahlung (§ 2a Abs 7). -/
theorem frage_bgld_ausweis :
    ausweisBeiGewinn ⟨2026, 12, 29⟩ 200001 = some true := by
  decide

/-- **Frage:** Burgenland: Reicht es, wenn Sie als Buchmacher 47 Stunden vor der Veranstaltung anzeigen?
    **Antwort:** Nein. Die Anzeige muss spätestens 48 Stunden vorher bei der Finanzbehörde sein (§ 9 Abs 1). -/
theorem frage_bgld_anzeige :
    anzeigeRechtzeitig ⟨2026, 12, 29⟩ (47 * 60) = some false := by
  decide

/-! ## Niederösterreich -/

/-- **Frage:** Niederösterreich: Zahlen Sie die volle Monatsabgabe, wenn Ihr Wettterminal an 15 von 30 Tagen aufgestellt oder in Betrieb war?
    **Antwort:** Ja (§ 23 Abs 2). Die 226 Euro sind der Betrag, den das Rechtsinformationssystem für 2026 nennt. -/
theorem frage_noe_halber_monat :
    monatsAbgabeCent 22600 15 30 = some 22600 := by
  decide

/-- **Frage:** Niederösterreich: Was zahlen Sie für ein Terminal, das nur an 12 von 30 Tagen aufgestellt oder in Betrieb war?
    **Antwort:** Beim Betrag von 175 Euro sind es 70 Euro, nach dem Anteil der Kalendertage (§ 23 Abs 2). Ergibt die Teilung keine ganzen Cent, ist die Rundung offen. -/
theorem frage_noe_anteilig :
    monatsAbgabeCent 17500 12 30 = some 7000 ∧ monatsAbgabeCent 22600 14 30 = none := by
  decide

/-- **Frage:** Niederösterreich: Dürfen Sie die Abrechnung für März 2027 noch am 18. Mai 2027 vorlegen?
    **Antwort:** Ja, wenn die Feiertagsregel der Bundesabgabenordnung gilt, wovon wir ausgehen (§ 23 Abs 3, § 108 BAO). Der 15. Mai 2027 ist ein Samstag vor Pfingsten. -/
theorem frage_noe_abrechnung :
    abrechnungsFrist ⟨2027, 3, 1⟩ = some ⟨2027, 5, 18⟩ := by
  decide +kernel

/-- **Frage:** Niederösterreich: War die Wettterminalabgabe schon für 2020 zu zahlen?
    **Antwort:** Nein. Der Abschnitt gilt ab dem 1. Jänner 2021 (§ 30 Abs 2). -/
theorem frage_noe_abgabe_2020 :
    abgabeGilt ⟨2020, 12, 31⟩ = false ∧ abgabeGilt ⟨2021, 1, 1⟩ = true := by
  decide

/-- **Frage:** Niederösterreich: Dürfen Sie als Wettunternehmen 600 Euro auf eine einzige Wette annehmen?
    **Antwort:** Nein, mehr als 500 Euro je Wettabschluss sind verboten (§ 8 Abs 1 Z 2). -/
theorem frage_noe_einsatz :
    verbotenAlterOderEinsatz ⟨2026, 12, 29⟩ 30 60000 = some true := by
  decide

/-- **Frage:** Niederösterreich: Brauchen Sie am Wettterminal auch für 5 Euro Einsatz eine Wettkundenkarte?
    **Antwort:** Ja (§ 13 Abs 2). -/
theorem frage_noe_karte :
    karteNoetig ⟨2026, 12, 29⟩ true 500 = some true := by
  decide

/-! ## Kärnten -/

/-- **Frage:** Kärnten: Dürfen Sie um 3 Uhr früh an einem Wettterminal wetten?
    **Antwort:** Nein, von 2 bis 8 Uhr darf das Terminal keine Wetten ermöglichen (§ 9a Abs 4 Z 6). -/
theorem frage_krnt_nacht :
    terminalSperrzeit ⟨2026, 12, 29⟩ 180 = some true := by
  decide

/-- **Frage:** Kärnten: Wird Ihre Selbstsperre nach einem Jahr aufgehoben, wenn Sie es schriftlich verlangen?
    **Antwort:** Nein, frühestens nach zwei Jahren (§ 9b Abs 5). Auch danach ist eine Aufhebung nicht sicher. -/
theorem frage_krnt_selbstsperre :
    aufhebungMoeglich ⟨2027, 3, 1⟩ ⟨2028, 3, 1⟩ true = some .nein := by
  decide

/-- **Frage:** Kärnten: Genügt für Ihren festen Standort ein Kreditrahmen von genau 72 600 Euro?
    **Antwort:** Offen. Nach dem Wort „wenigstens“ ja, nach dem Wort „übersteigen“ nein (§ 5 Abs 1). -/
theorem frage_krnt_bankgarantie :
    betragReicht .festerStandort .wenigstens 72600 = true ∧ betragReicht .festerStandort .uebersteigen 72600 = false := by
  decide

/-- **Frage:** Kärnten: Gilt Ihre Tätigkeit an 14 Tagen mit neun Veranstaltungen im Jahr noch als vorübergehend?
    **Antwort:** Ja, wenn es genügt, eine der beiden Grenzen einzuhalten, und davon gehen wir aus (§ 1 Abs 4). Die nötige Berechtigung und die Anzeige vorab müssen dazukommen. -/
theorem frage_krnt_voruebergehend :
    voruebergehendAm ⟨2026, 12, 29⟩ 14 9 = some true := by
  decide

/-- **Frage:** Kärnten: Drohen Ihnen für einen nicht schweren, einmaligen Verstoß gegen die Geldwäschepflichten höchstens 22 000 Euro?
    **Antwort:** Ja (§ 12e Abs 1). -/
theorem frage_krnt_strafe :
    geldstrafeGeldwaescheAm ⟨2026, 12, 29⟩ = some 22000 := by
  decide

/-- **Frage:** Kärnten: Wie hoch kann die Strafe bei einem schweren Geldwäsche-Verstoß und 100 Euro Nutzen sein?
    **Antwort:** Offen: eine Million Euro oder 200 Euro, je nach Lesart des Gesetzes, wenn die verletzte Bestimmung in § 12e Abs 2 aufgezählt ist. Für nicht aufgezählte Bestimmungen bleibt es bei 22 000 Euro. -/
theorem frage_krnt_strafe_schwer :
    KrntTBWG.schwerHoechstbetrag ⟨2026, 12, 29⟩ true (some 100) = none ∧ KrntTBWG.schwerHoechstbetrag ⟨2026, 12, 29⟩ false (some 100) = some 22000 := by
  decide

end AustrianLawLean.Fragen.WettenLaender
