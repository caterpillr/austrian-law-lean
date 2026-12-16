import AustrianLawLean.Grundlagen.Lebensalter

/-!
# Fragen: Wann ändert sich das Lebensalter? (§§ 902, 903 ABGB)

Beispielfragen an das Modul `Grundlagen.Lebensalter`. Die Antworten gelten im Modell (Kalendertage, gültige Daten,
Lebensalter nach der zivilrechtlichen Regel „ab Beginn des Geburtstags“ nach § 903 Satz 1 ABGB; die Ablaufregel
nach OGH RS0103987 ist als solche genannt). Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Lebensalter

open AustrianLawLean.Grundlagen Datum

/-- **Frage:** Ich bin am 29. Februar 2008 geboren. Bin ich am 28. Februar 2026 schon 18, obwohl es in diesem Jahr keinen
29. Februar gibt?
**Antwort:** Ja. Nach § 902 Abs 2 ABGB endet die Frist am letzten Tag des Monats, wenn der entsprechende Tag fehlt; im Modell gilt
das Lebensalter am 28. Februar 2026 als 18 und am Tag davor als 17. Annahmen: zivilrechtliche Regel (§ 903 Satz 1 ABGB), § 902 Abs 2 ABGB (dem Wortlaut nach für Fristen) wird auf das Lebensalter
übertragen (Analogie), ein anderes Gesetz ordnet nichts anderes an. Das Lebensalter wechselt für jedes gültige Geburtsdatum genau am Geburtstag
(`lebensalter_am_geburtstag`, `lebensalter_wechselpunkt`). -/
theorem frage_schalttagskind :
    lebensalter ⟨2008, 2, 29⟩ ⟨2026, 2, 27⟩ = 17 ∧ lebensalter ⟨2008, 2, 29⟩ ⟨2026, 2, 28⟩ = 18 ∧
    (∀ n : Nat, lebensalter ⟨2008, 2, 29⟩ (geburtstag ⟨2008, 2, 29⟩ n) = n) :=
  ⟨by decide, by decide, fun n => lebensalter_am_geburtstag ⟨2008, 2, 29⟩ n (by decide)⟩

/-- **Frage:** Kann jemand von einem Tag auf den nächsten zwei Jahre älter werden, etwa über einen Jahreswechsel?
**Antwort:** Nein. Für jedes gültige Geburtsdatum und jeden gültigen Stichtag ab der Geburt steigt das Lebensalter von einem
Tag auf den Folgetag um höchstens ein Jahr (`lebensalter_hoechstens_ein_jahr_je_tag`); Beispiel: von 31. Dezember 2026 auf
1. Januar 2027 bei Geburt am 1. Januar 2010 von 16 auf 17. Annahmen: zivilrechtliche Regel, gültige Kalenderdaten. -/
theorem frage_zwei_jahre_an_einem_tag :
    (∀ geb s : Datum, geb.gueltig = true → s.gueltig = true → le geb s = true →
      lebensalter geb (folgetag s) ≤ lebensalter geb s + 1) ∧
    lebensalter ⟨2010, 1, 1⟩ ⟨2026, 12, 31⟩ = 16 ∧ lebensalter ⟨2010, 1, 1⟩ (folgetag ⟨2026, 12, 31⟩) = 17 :=
  ⟨fun geb s hg hs hle => lebensalter_hoechstens_ein_jahr_je_tag geb s hg hs hle, by decide, by decide⟩

/-- **Frage:** Eine Person ist am 15. Mai 2012 geboren. Ist sie am 15. Mai 2026 strafmündig im Sinn der Rechtsprechung zum JGG (OGH RS0103987)?
**Antwort:** Nein, erst am 16. Mai 2026: Dort beginnt die Strafmündigkeit mit dem Ende des Tages des 14. Geburtstags. Im Modell ist das
genau der Folgetag des 14. Geburtstags (`nach_ablauf_gdw_folgetag`), während das Lebensalter am 15. Mai 2026 zivilrechtlich schon 14 ist.
Annahmen: Anwendung von RS0103987 (JGG) auf diesen Stichtag, gültige Daten; für § 4 Abs 1 VStG und für Pflichten „bis zur Vollendung“ siehe die Spannungen im Kopf von `Grundlagen.Lebensalter`. -/
theorem frage_strafmuendig_folgetag :
    vollendetNachAblauf ⟨2012, 5, 15⟩ ⟨2026, 5, 15⟩ 14 = false ∧
    vollendetNachAblauf ⟨2012, 5, 15⟩ ⟨2026, 5, 16⟩ 14 = true ∧
    lebensalter ⟨2012, 5, 15⟩ ⟨2026, 5, 15⟩ = 14 ∧
    (vollendetNachAblauf ⟨2012, 5, 15⟩ ⟨2026, 5, 16⟩ 14 = true ↔
      le (folgetag (geburtstag ⟨2012, 5, 15⟩ 14)) ⟨2026, 5, 16⟩ = true) :=
  ⟨by decide, by decide, by decide, nach_ablauf_gdw_folgetag _ _ 14 (by decide) (by decide)⟩

end AustrianLawLean.Fragen.Lebensalter
