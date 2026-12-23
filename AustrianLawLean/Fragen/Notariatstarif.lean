import AustrianLawLean.NotTarif.Tarif

/-!
# Fragen: Notariatstarif

Beispielfragen an die Module von AP Notariatstarifgesetz (`AustrianLawLean/NotTarif/Tarif.lean`). Die Antworten gelten im
Modell (siehe Dateikopf des Moduls): Beträge nach den Anmerkungen des RIS (ab 1. Mai 2023), Lesarten der Aufrundung
und der abschließenden Fälle des § 4. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Notariatstarif

/-! ## Notariatsgebühren -/

open AustrianLawLean.NotTarif.Tarif in
/-- **Frage:** Ein Kaufvertrag über eine Wohnung (zweiseitiges Rechtsgeschäft, nicht land- oder forstwirtschaftlich, Bemessungsgrundlage
1 500 Euro, ohne Erhöhung nach § 3 und ohne Fall des § 4) wird beim Notar errichtet. Beträgt die Wertgebühr 174,30 Euro?
**Antwort:** Ja, die Wertgebühr nach § 18 Abs 1 beträgt bei 1 500 Euro 174,30 Euro. -/
theorem frage_kaufvertrag_wertgebuehr : wertgebuehr 150000 = 17430 := by decide

open AustrianLawLean.NotTarif.Tarif in
/-- **Frage:** Die Partei bringt für die Errichtung eines Notariatsaktes zum Kaufvertrag über 1 500 Euro einen endgültigen schriftlichen
Entwurf mit, der abgesehen von den Zusätzen der Notariatsform nichts mehr zu ändern braucht. Halbiert sich die Wertgebühr
dann auf 87,20 Euro?
**Antwort:** Ja, nach § 4 Z 1 ermäßigt sich die Wertgebühr auf die Hälfte, also auf 87,20 Euro. -/
theorem frage_entwurf_halbiert : gebuehrNachErmaessigung mitEntwurf 150000 = 8720 := by decide

open AustrianLawLean.NotTarif.Tarif in
/-- **Frage:** Ein zweiseitiges Rechtsgeschäft (kein Fall der §§ 19, 20 und 22) hat eine Bemessungsgrundlage von 70,01 Euro,
und es gibt keinen Fall des § 4. Ist die Wertgebühr dann 23,70 Euro und nicht mehr 12 Euro?
**Antwort:** Ja, über 70 Euro bis einschließlich 150 Euro beträgt die Wertgebühr 23,70 Euro (§ 18 Abs 1 Z 2). -/
theorem frage_ueber_70_euro : wertgebuehr 7001 = 2370 ∧ wertgebuehr 7000 = 1200 := by decide

open AustrianLawLean.NotTarif.Tarif in
/-- **Frage:** Die Notarin oder der Notar braucht für eine Tätigkeit, für die eine einfache Zeitgebühr zu entrichten ist (keine Vervielfachung
nach § 28, kein Zuschlag nach § 3), 61 Minuten.
Beträgt die Zeitgebühr 38,70 Euro?
**Antwort:** Ja, nach § 26 zählt jede angefangene halbe Stunde, also drei halbe Stunden zu je 12,90 Euro. -/
theorem frage_zeitgebuehr_61_minuten : zeitgebuehr 61 = 3870 := by decide

end AustrianLawLean.Fragen.Notariatstarif
