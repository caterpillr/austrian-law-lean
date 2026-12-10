import AustrianLawLean.VZKG.Basiskonto
import AustrianLawLean.VZKG.Kontowechsel

/-!
# Fragen: Basiskonto und Kontowechsel

Beispielfragen an die Module von AP 70 (Verbraucherzahlungskontogesetz). Die Antworten gelten im Modell
(siehe Dateikopf der Module). Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Basiskonto

/-! ## Basiskonto: Anspruch und Ablehnung -/

open VZKG.Basiskonto in
/-- **Frage:** Mein Girokonto bei der Bank A ist wegen der Pfändung eines Gläubigers blockiert, ich kann
    damit nichts mehr überweisen. Die Bank B lehnt mein Basiskonto ab, weil ich ja schon ein Konto habe.
    Darf sie das? **Antwort:** Nein, ein bestehendes Konto ist nur dann ein Ablehnungsgrund, wenn man
    damit die Dienste des § 25 Abs 1 VZKG nutzen kann (§ 24 Abs 1 Z 1 VZKG); nach OGH RS0132480 ist das
    bei einem wegen Pfändung blockierten Konto nicht der Fall. -/
theorem frage_basiskonto_gepfaendetes_konto :
    ergebnis {} { bestehendesKonto := true, kontoErlaubtAlleDienste := false } = .mussEroeffnen := by
  decide

open VZKG.Basiskonto in
/-- **Frage:** Ich bin Asylwerber und habe noch keinen Aufenthaltstitel. Habe ich ein Recht auf ein
    Basiskonto bei einer österreichischen Bank? **Antwort:** Ja, das Recht steht nach § 23 Abs 2 VZKG
    auch einem Asylwerber zu (die Bank darf nur aus den Gründen des § 24 Abs 1 VZKG ablehnen). -/
theorem frage_basiskonto_asylwerber :
    ergebnis { rechtmaessigerAufenthaltEU := false, asylwerber := true } {} = .mussEroeffnen := by
  decide

open VZKG.Basiskonto in
/-- **Frage:** Die Bank hat meinen vollständigen Antrag auf ein Basiskonto vor elf Geschäftstagen
    bekommen und mir noch nicht geantwortet. Ist sie noch in der Frist? **Antwort:** Nein, sie muss
    spätestens zehn Geschäftstage nach Eingang des vollständigen Antrags eröffnen oder ablehnen (§ 23
    Abs 5 VZKG). -/
theorem frage_basiskonto_frist : entscheidungRechtzeitig 11 = false := by
  decide

/-! ## Basiskonto: Entgelt und Kündigung -/

open VZKG.Basiskonto in
/-- **Frage:** Meine Bank verlangt für das Basiskonto 150 Euro im Jahr. Ist das erlaubt, wenn ich nicht
    zu den besonders schutzbedürftigen Verbrauchern zähle? **Antwort:** Nein, im Gesetzestext liegt die
    Grenze bei 80 Euro pro Jahr (§ 26 Abs 1 VZKG); die Beträge ändern sich nach § 26 Abs 3 ab 1. 1. 2019 alle
    zwei Jahre mit dem VPI 2015, eine Kundmachung der neuen Beträge ist im Bundesgesetzblatt nicht auffindbar;
    die heutige Grenze liegt vermutlich höher und ist im Modell nicht festgestellt (Issue #57). -/
theorem frage_basiskonto_entgelt : entgeltZulaessig gesetzlich false 15000 = false := by
  decide

open VZKG.Basiskonto in
/-- **Frage:** Über mein Basiskonto lief 25 Monate lang keine einzige Zahlung. Darf die Bank den Vertrag
    kündigen, und wann wird die Kündigung wirksam, wenn sie mir im Monat 30 schreibt? **Antwort:** Ja,
    in mehr als 24 aufeinanderfolgenden Monaten ohne Zahlungsvorgang darf sie kündigen (§ 27 Abs 2 Z 2
    VZKG), die Kündigung wirkt aber frühestens zwei Monate nach der Mitteilung, also im Monat 32 (§ 27
    Abs 3 VZKG). -/
theorem frage_basiskonto_kuendigung :
    zahlungsvorgangGrund 25 = true ∧ wirksamAb (some .keinZahlungsvorgang) 30 = some 32 := by
  decide

/-! ## Kontowechsel -/

open VZKG.Kontowechsel in
/-- **Frage:** Beim Kontowechsel haben die Unterlagen der alten Bank am fünften Geschäftstag bei der neuen
    Bank angelangt. Kann ich verlangen, dass meine Daueraufträge schon am achten Geschäftstag laufen?
    **Antwort:** Nein, der Stichtag muss mindestens sechs Geschäftstage nach dem Erhalt der Unterlagen
    liegen, hier also am elften Geschäftstag oder später (§ 16 Abs 4 Z 3 VZKG). -/
theorem frage_kontowechsel_stichtag :
    stichtagZulaessig 5 8 = false ∧ stichtagZulaessig 5 11 = true := by
  decide

end AustrianLawLean.Fragen.Basiskonto
