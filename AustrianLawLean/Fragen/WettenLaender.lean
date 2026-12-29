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
(Fassung am 29. Dezember 2026, siehe die Köpfe der Module). Jede Antwort beginnt mit Ja, Nein oder Offen.
Die Beträge der Abgabe in Niederösterreich sind Eingaben (Anmerkungen des RIS, nicht gegen die Kundmachung geprüft).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.WettenLaender

open AustrianLawLean.BgldWettGebG AustrianLawLean.NOeWettG AustrianLawLean.KrntTBWG

/-! ## Burgenland -/

/-- **Ja** (Burgenland, § 4 und Anlage 1): Bei 1 000 Heller Gewinn auf 1 000 Heller Einsatz beträgt die Gewinstgebühr
    50 Heller. Keine Umrechnung in Euro (das Gesetz regelt sie nicht). -/
example : gewinstGebuehr 1000 1000 = some 50 := by decide

/-- **Nein** (Burgenland, Anlage 1 Anmerkung 3): Bei 1 001 Heller Gewinn auf 1 000 Heller Einsatz sind nicht die 110 Heller
    des Tarifs zu zahlen, Anmerkung 3 lässt höchstens 51 zu. Welcher Betrag bis 51 gilt, ist offen (Anmerkung 2). -/
example : tarifBetrag 1001 10 = 110 ∧ gewinstDeckel 1001 1000 = some 51 ∧ gewinstGebuehr 1001 1000 = none := by decide

/-- **Ja** (Burgenland, Anlage 1 Anmerkung 1): Bis 20 Heller Gewinn fällt keine Gewinnstgebühr an. -/
example : gewinstGebuehr 20 1000 = some 0 := by decide

/-- **Ja** (Burgenland, § 11 Abs 2), für Taten ab dem 26. Mai 2020: Ist der Gewinn nicht zu beziffern, beträgt die
    Höchststrafe bei einer schweren Übertretung der §§ 2a bis 2h eine Million Euro. Annahme: die Wertung „schwerwiegend,
    wiederholt oder systematisch“ ist erfüllt. -/
example : AustrianLawLean.BgldWettGebG.schwerHoechstbetrag { jahr := 2026, monat := 12, tag := 29 } none = some 1000000 := by decide

/-- **Ja** (Burgenland, § 2a Abs 7): Wer mit einer Wette 2 000,01 Euro gewinnt, muss sich bei der Auszahlung ausweisen. -/
example : ausweisBeiGewinn ⟨2026, 12, 29⟩ 200001 = some true := by decide

/-- **Nein** (Burgenland, § 9 Abs 1): 47 Stunden vor der Veranstaltung ist die Anzeige des Buchmachers zu spät. -/
example : anzeigeRechtzeitig ⟨2026, 12, 29⟩ (47 * 60) = some false := by decide

/-! ## Niederösterreich -/

/-- **Ja** (NÖ, § 23 Abs 2): Ein Wettterminal, das in einem Monat mit 30 Tagen an 15 Tagen in Betrieb war, wird für den
    ganzen Monat abgerechnet. Mit dem Betrag 226 Euro (Anmerkung des RIS zu 2026) sind es 22 600 Cent. -/
example : monatsAbgabeCent 22600 15 30 = some 22600 := by decide

/-- **Nein** (NÖ, § 23 Abs 2): An 14 Tagen eines Monats mit 30 Tagen ist die volle Abgabe nicht fällig, nur der
    anteilige Teil (14/30). Im Modell abgeschnitten auf 10 546 Cent; die Rundung ist offen. -/
example : monatsAbgabeCent 22600 14 30 = some 10546 := by decide

/-- **Ja** (NÖ, § 23 Abs 3 mit § 108 Abs 3 BAO): Die Abrechnung für März 2027 darf noch am 18. Mai 2027 vorgelegt
    werden, weil der 15. Mai ein Samstag ist und darauf Pfingstmontag folgt. -/
example : abrechnungsFrist { jahr := 2027, monat := 3, tag := 1 } = some { jahr := 2027, monat := 5, tag := 18 } := by
  decide +kernel

/-- **Ja** (NÖ, § 30 Abs 2): Die Wettterminalabgabe gilt ab dem 1. Jänner 2021, nicht davor. -/
example : abgabeGilt { jahr := 2021, monat := 1, tag := 1 } = true := by decide

/-- **Nein** (NÖ, § 8 Abs 1 Z 2): 600 Euro auf eine einzige Wette darf der Wettunternehmer nicht annehmen. -/
example : verbotenAlterOderEinsatz ⟨2026, 12, 29⟩ 30 60000 = some true := by decide

/-- **Ja** (NÖ, § 13 Abs 2): Am Wettterminal braucht auch ein Einsatz von 5 Euro die Wettkundenkarte. -/
example : karteNoetig ⟨2026, 12, 29⟩ true 500 = some true := by decide

/-! ## Kärnten -/

/-- **Ja** (Kärnten, § 9a Abs 4 Z 6): Um 3 Uhr früh darf am Wettterminal nicht gewettet werden. -/
example : terminalSperrzeit ⟨2026, 12, 29⟩ 180 = some true := by decide

/-- **Nein** (Kärnten, § 9b Abs 5): Ein Jahr nach der Selbstsperre kann sie auch auf schriftliches Verlangen nicht
    aufgehoben werden. -/
example : aufhebungMoeglich ⟨2027, 3, 1⟩ ⟨2028, 3, 1⟩ true = some .nein := by decide

/-- **Offen** (Kärnten, § 5 Abs 1): Reicht eine Bankbestätigung über genau 72 600 Euro für einen festen Standort?
    „Wenigstens“ sagt ja, „übersteigen“ sagt nein. Das Gesetz entscheidet es nicht. -/
example : reicht .festerStandort .wenigstens 72600 = true ∧ reicht .festerStandort .uebersteigen 72600 = false := by
  decide

/-- **Ja** (Kärnten, § 1 Abs 4): Eine Tätigkeit von höchstens zwei Wochen (Lesart: 14 Kalendertage) ist vorübergehend,
    auch an mehr als drei Veranstaltungen. Annahme: die Befugnis nach § 1 Abs 3 liegt vor und die Anzeige ist erstattet;
    ob „im Kalenderjahr“ auch die Zeitgrenze betrifft, ist eine offene Lesart und hier nicht berücksichtigt. -/
example : voruebergehendAm ⟨2026, 12, 29⟩ 14 9 = some true := by decide

/-- **Ja** (Kärnten, § 12e Abs 1), wenn die Verletzung nicht schwerwiegend, wiederholt oder systematisch ist: Die
    Geldstrafe beträgt höchstens 22 000 Euro. Bei schweren Fällen gilt Abs 2 (siehe die nächste Frage). -/
example : geldstrafeGeldwaescheAm ⟨2026, 12, 29⟩ = some 22000 := by decide

/-- **Offen** (Kärnten, § 12e Abs 2): Wie hoch ist die Höchststrafe bei einer schweren Geldwäsche-Pflichtverletzung
    einer gelisteten Bestimmung mit einem Nutzen von 100 Euro? Lesart M: eine Million Euro. Lesart N: 200 Euro. Das Gesetz entscheidet es nicht. -/
example : AustrianLawLean.KrntTBWG.schwerHoechstbetrag { jahr := 2026, monat := 12, tag := 29 } true (some 100) = none := by
  decide

end AustrianLawLean.Fragen.WettenLaender
