import AustrianLawLean.NTG.Tarif

/-!
# Fragen: Notariatstarif

Beispielfragen an die Module von AP Notariatstarifgesetz (`AustrianLawLean/NTG/Tarif.lean`). Die Antworten gelten im
Modell (siehe Dateikopf des Moduls): Beträge nach den Anmerkungen des RIS für Tätigkeiten, die nach dem 30. April 2023
bewirkt werden, Lesarten der Aufrundung und der abschließenden Fälle des § 4. Alle Beträge sind ohne Umsatzsteuer und
ohne Barauslagen: Diese sind nach § 10 gesondert zu ersetzen. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Notariatstarif

/-! ## Notariatsgebühren -/

open AustrianLawLean.NTG.Tarif in
/-- **Frage:** Ein Kaufvertrag über ein gebrauchtes Motorrad (zweiseitiges Rechtsgeschäft, Bemessungsgrundlage
1 500 Euro, ohne Erhöhung nach § 3 und ohne Fall des § 4) wird im Juni 2023 beim Notar errichtet. Beträgt die Wertgebühr
174,30 Euro?
**Antwort:** Ja, die Wertgebühr nach § 18 Abs 1 beträgt bei 1 500 Euro 174,30 Euro, zuzüglich Umsatzsteuer und
Barauslagen (§ 10). -/
theorem frage_kaufvertrag_wertgebuehr : wertgebuehr ⟨2023, 6, 1⟩ 150000 = some 17430 := by decide

open AustrianLawLean.NTG.Tarif in
/-- **Frage:** Die Partei bringt im Juni 2023 für die Errichtung eines Notariatsaktes zum Kaufvertrag über 1 500 Euro einen
endgültigen schriftlichen Entwurf mit, der abgesehen von den Zusätzen der Notariatsform nichts mehr zu ändern braucht.
Halbiert sich die Wertgebühr dann auf 87,20 Euro?
**Antwort:** Ja, nach § 4 Z 1 ermäßigt sich die Wertgebühr auf die Hälfte (174,30 Euro halbiert sind 87,15 Euro, nach § 11
auf volle 10 Cent aufgerundet 87,20 Euro), zuzüglich Umsatzsteuer und Barauslagen. -/
theorem frage_entwurf_halbiert : gebuehrNachErmaessigung ⟨2023, 6, 1⟩ mitEntwurf 150000 = some 8720 := by decide

open AustrianLawLean.NTG.Tarif in
/-- **Frage:** Ein zweiseitiges Rechtsgeschäft (kein Fall der §§ 19, 20 und 22) hat eine Bemessungsgrundlage von 70,01 Euro,
es gibt keinen Fall des § 4, und die Tätigkeit wird im Juni 2023 bewirkt. Ist die Wertgebühr dann 23,70 Euro und nicht mehr
12 Euro?
**Antwort:** Ja, über 70 Euro bis einschließlich 150 Euro beträgt die Wertgebühr 23,70 Euro (§ 18 Abs 1 Z 2), ohne
Umsatzsteuer und Barauslagen. -/
theorem frage_ueber_70_euro :
    wertgebuehr ⟨2023, 6, 1⟩ 7001 = some 2370 ∧ wertgebuehr ⟨2023, 6, 1⟩ 7000 = some 1200 := by decide

open AustrianLawLean.NTG.Tarif in
/-- **Frage:** Die Notarin oder der Notar braucht im Juni 2023 für eine Tätigkeit, für die eine einfache Zeitgebühr zu
entrichten ist (keine Vervielfachung nach § 28, kein Zuschlag nach § 3), 61 Minuten. Beträgt die Zeitgebühr 38,70 Euro?
**Antwort:** Ja, nach § 26 zählt jede angefangene halbe Stunde, also drei halbe Stunden zu je 12,90 Euro, zuzüglich
Umsatzsteuer und Barauslagen. -/
theorem frage_zeitgebuehr_61_minuten : zeitgebuehr ⟨2023, 6, 1⟩ 61 = some 3870 := by decide

end AustrianLawLean.Fragen.Notariatstarif
