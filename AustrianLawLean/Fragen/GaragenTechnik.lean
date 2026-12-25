import AustrianLawLean.WrGarG.Lage
import AustrianLawLean.WrGarG.Parkeinrichtungen
import AustrianLawLean.WrGarG.Lagerung
import AustrianLawLean.WrGarG.Tankstellen
import AustrianLawLean.WrGarG.AbgabeVerfahren

/-!
# Fragen: Wiener Garagengesetz 2008 (Lage, Parkeinrichtungen, Tankstellen, Ausgleichsabgabe)

Beispielfragen an die Module `WrGarG/Lage`, `WrGarG/Parkeinrichtungen`, `WrGarG/Lagerung`, `WrGarG/Tankstellen` und
`WrGarG/AbgabeVerfahren`. Die Antworten gelten im Modell (siehe Dateikopf der Module), in der heute geltenden Fassung, für
Vorhaben, für die kein bei einer Novelle anhängiges Verfahren läuft. Bestandsschutz für Altbewilligungen (§ 62) und andere
Vorschriften, etwa die Bauordnung für Wien, sind nicht geprüft. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.GaragenTechnik

open AustrianLawLean.Grundlagen AustrianLawLean.Grundlagen.Wertung

open AustrianLawLean.WrGarG.Lage in
/-- **Frage:** Darf ein 30 m² großes Carport im Wohngebiet (Bauklasse I) auf der seitlichen Abstandsfläche, die gärtnerisch zu
gestalten ist, nach der Ausnahme des § 4 Abs 3 des Wiener Garagengesetzes errichtet werden?
**Antwort:** Nein. Die Ausnahme reicht seit 14. Dezember 2023 nur bis 25 m² Nutzfläche. Vorher waren 50 m² möglich. -/
theorem frage_carport_dreissig_quadratmeter :
    ausnahmeAm ⟨2026, 12, 25⟩ false (musterKlein 30 .seitlicheAbstandsflaeche .offen .offen) = some .nein := by decide

open AustrianLawLean.WrGarG.Lage in
/-- **Frage:** Werden in Wien für Ein- und Ausfahrten eines Neubaus mit mehr als zwei Wohnungen, der kein Reihenhaus ist, die zwei öffentliche Parkplätze
kosten, mindestens sechs Stellplätze verlangt, wenn der Bebauungsplan nichts anderes festlegt?
**Antwort:** Ja, dreimal so viele wie untergehen. -/
theorem frage_verlorene_parkplaetze : mindestStellplaetze false none 2 = 6 := by decide

open AustrianLawLean.WrGarG.Parkeinrichtungen in
/-- **Frage:** Darf in Wien jemand als Ziviltechniker die Vorprüfung eines automatischen Parksystems durchführen?
**Antwort:** Nein, nicht als Ziviltechniker allein: Für die Vorprüfung nennt § 15 nur Aufzugsprüfer. Wer zugleich
Aufzugsprüfer ist, darf. -/
theorem frage_ziviltechniker_vorpruefung :
    darfPruefen .automatisch .vorpruefung .ziviltechnikerOderTechnischesBuero = false := by decide

open AustrianLawLean.WrGarG.Parkeinrichtungen in
/-- **Frage:** Braucht ein Austausch gleichartiger Bauteile eines Parklifts in Wien, der sonst nichts ändert, eine neue Anzeige?
**Antwort:** Nein. § 13 Abs 3 Z 2 nimmt den Austausch gleichartiger Bauteile von der Anzeige aus. -/
theorem frage_bauteiltausch :
    (schritte .nichtAutomatisch false (wesentlich ⟨false, false, false, false, false, 1000, 1000⟩) true).anzeige = false := by
  decide

open AustrianLawLean.WrGarG.Lagerung in
/-- **Frage:** Dürfen bei einer Tankstelle in Wien 50 Liter Heizöl (Gefahrenklasse III) in Kanistern zu 20 Litern im Keller
außerhalb eines Lagerraums stehen?
**Antwort:** Ja, nach der Ausnahme des § 32 Z 1 (bis 60 Liter, Behälter höchstens 20 Liter). Die Regel gilt nur für
Tankstellen, nicht für den Keller eines Wohnhauses. Andere Vorschriften sind nicht geprüft. -/
theorem frage_kanister_keller : innenZulaessig ⟨50, false, true, 20, false⟩ = .ja := by decide

open AustrianLawLean.WrGarG.Tankstellen in
/-- **Frage:** Muss in Wien der Motor beim Tanken an der Zapfsäule abgestellt sein?
**Antwort:** Ja, ebenso die Fremdheizung (§ 47). Bei laufendem Motor ist das Betanken nicht zulässig. -/
theorem frage_motor_beim_tanken : betankungZulaessig false true = false ∧ betankungZulaessig true false = false := by decide

open AustrianLawLean.WrGarG.AbgabeVerfahren in
/-- **Frage:** Der Bescheid über die Wiener Ausgleichsabgabe für Stellplätze wird am 24. November 2026 zugestellt. Ist die Abgabe bei Zahlung am
28. Dezember 2026 rechtzeitig?
**Antwort:** Ja. Der Monat endete am 24. Dezember; die Frist läuft nach § 108 Abs 3 BAO (hier als Verfahrensregel angewandt,
Lesart) bis Montag, 28. Dezember. -/
theorem frage_abgabe_weihnachten :
    entrichtetRechtzeitig ⟨2026, 11, 24⟩ ⟨2026, 11, 24⟩ ⟨2026, 12, 28⟩ = some true := by decide +kernel

open AustrianLawLean.WrGarG.AbgabeVerfahren in
/-- **Frage:** Eine Wiener Baubewilligung ist am 15. Mai 2026 erloschen. Kann die Erstattung der Ausgleichsabgabe noch am 1. Jänner
2029 geltend gemacht werden?
**Antwort:** Offen. ‚Bis zum Ablauf des dritten Kalenderjahres ab‘ dem Erlöschen kann den 31. Dezember 2028 oder 2029 meinen. -/
theorem frage_erstattung_frist :
    geltendMachungRechtzeitig ⟨2026, 1, 1⟩ ⟨2026, 5, 15⟩ ⟨2029, 1, 1⟩ = some .offen := by decide +kernel

end AustrianLawLean.Fragen.GaragenTechnik
