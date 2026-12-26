import AustrianLawLean.GesAusG.Abfindung

/-!
# Fragen: Ausschluss von Gesellschaftern

Beispielfragen an die Module zum Gesellschafter-Ausschlussgesetz. Die Antworten gelten im Modell (siehe Dateikopf der Module). Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Gesellschafterausschluss

open AustrianLawLean.Grundlagen.Fristende (argKalender)
open AustrianLawLean.ZPO.UebergangRegel (kt)

open AustrianLawLean.GesAusG.Voraussetzungen in
/-- **Frage:** Mir gehören 5 Prozent einer GmbH, einem anderen 95 Prozent. Kann er mich hinauswerfen, obwohl ich nichts falsch gemacht habe? **Antwort:** Ja, gegen eine angemessene Abfindung in Geld (§ 1 GesAusG). Einen Grund braucht er nicht.
    Anders ist es vor allem, wenn der Gesellschaftsvertrag den Ausschluss verbietet oder eine höhere Quote verlangt, die er nicht erreicht. Auch Fehler beim Ablauf können den Beschluss zu Fall bringen. -/
theorem frage_ausschluss_ohne_grund :
    ausschlussMoeglich ⟨2026, 3, 2⟩ .nichts true 95 0 100 = some .besteht ∧ ausschlussMoeglich ⟨2026, 3, 2⟩ .verboten true 95 0 100 = some .ausgeschlossen ∧
    ausschlussMoeglich ⟨2026, 3, 2⟩ (.quote 98 100) true 95 0 100 = some .ausgeschlossen ∧ GesAusG.Abfindung.klageMoeglich .rechtsprechung .anfechtung .keineRechtfertigung = .nein ∧
    GesAusG.Abfindung.klageMoeglich .rechtsprechung .anfechtung .aufsichtsratFehlt = .ja := by
  decide

open AustrianLawLean.GesAusG.Voraussetzungen in
/-- **Frage:** Wir sind zu viert in einer GmbH. Drei von uns haben je 30 Prozent. Können wir den vierten gemeinsam ausschließen? **Antwort:** Nein. Die neun Zehntel müssen einem allein gehören (§ 1 Abs 2 GesAusG).
    Anteile anderer zählen nur mit, wenn es Unternehmen desselben Konzerns sind, und das seit mindestens einem Jahr. -/
theorem frage_ausschluss_gemeinsam :
    ausschlussMoeglich ⟨2026, 3, 2⟩ .nichts true (anteileMitVerbundenen 30 []) 0 100 = some .ausgeschlossen ∧
    ausschlussMoeglich ⟨2026, 3, 2⟩ .nichts true (anteileMitVerbundenen 30 [(30, false), (30, false)]) 0 100 = some .ausgeschlossen ∧
    ausschlussMoeglich ⟨2026, 3, 2⟩ .nichts true (anteileMitVerbundenen 30 [(30, true), (30, true)]) 0 100 = some .besteht := by
  decide

open AustrianLawLean.GesAusG.Abfindung in
/-- **Frage:** Ich wurde aus einer AG ausgeschlossen, und die Abfindung ist mir zu niedrig. Was kann ich tun? **Antwort:** Sie können bei Gericht die Überprüfung beantragen, auch wenn Sie zugestimmt haben (§ 6 GesAusG).
    Der Antrag muss in einem Monat ab der Eintragung bei Gericht sein: Bei Eintragung am 2. März 2026 ist das der 2. April 2026. Hat schon ein anderer einen Antrag gestellt, geht es vielleicht auch später noch, sicher ist das nicht. Den Beschluss selbst können Sie wegen der Höhe nicht anfechten. -/
theorem frage_ausschluss_preis :
    antragUeberpruefung (.gesellschafter true) false = .besteht ∧ ueberpruefungRechtzeitig (argKalender .offen) (kt 2026 3 2) none none (kt 2026 4 2) (kt 2026 4 2) true = some .ja ∧
    ueberpruefungRechtzeitig (argKalender .offen) (kt 2026 3 2) none none (kt 2026 4 3) (kt 2026 4 3) true = some .nein ∧
    ueberpruefungRechtzeitig (argKalender .offen) (kt 2026 3 2) none (some (kt 2026 5 4)) (kt 2026 6 2) (kt 2026 6 2) true = some .offen ∧ klageMoeglich .rechtsprechung .anfechtung .abfindungZuNiedrig = .nein := by
  decide +kernel

open AustrianLawLean.GesAusG.Abfindung in
/-- **Frage:** Wann bekomme ich nach dem Ausschluss mein Geld? **Antwort:** Zwei Monate nach der Eintragung im Firmenbuch, bei Eintragung am 4. März 2026 also am 4. Mai 2026 (§ 2 Abs 2 GesAusG). Fällt der Tag auf einen Sonntag oder Feiertag, darf auch erst am nächsten Werktag gezahlt werden. Zinsen gibt es ab dem Tag nach dem Beschluss.
    Haben Sie Aktienurkunden, müssen Sie diese dafür übergeben. Nach weiteren drei Jahren ist der Anspruch in der Regel verjährt. -/
theorem frage_ausschluss_geld :
    faelligkeit ⟨2026, 3, 4⟩ = ⟨2026, 5, 4⟩ ∧ letzterZahltag (argKalender .offen) ⟨2026, 3, 4⟩ = .am (Grundlagen.Datum.mk 2026 5 4).toTag ∧ letzterZahltag (argKalender .offen) ⟨2026, 3, 3⟩ = .am (Grundlagen.Datum.mk 2026 5 4).toTag ∧
    zinsen 10000000 300 ⟨2026, 2, 2⟩ ⟨2026, 3, 4⟩ = some 124657 ∧ auszahlen true true true false = false ∧ auszahlen true true true true = true ∧
    verjaehrt (argKalender .offen) ⟨2026, 2, 2⟩ ⟨2026, 3, 4⟩ none ⟨2029, 5, 4⟩ false = some .nein ∧ verjaehrt (argKalender .offen) ⟨2026, 2, 2⟩ ⟨2026, 3, 4⟩ none ⟨2029, 5, 5⟩ false = some .ja := by
  decide +kernel

open AustrianLawLean.GesAusG.Vorbereitung in
/-- **Frage:** Woher weiß ich, dass der Hauptgesellschafter die Abfindung überhaupt zahlen kann? **Antwort:** Er muss das ganze Geld schon vor der Einladung zur Versammlung bei einem Treuhänder hinterlegen (§ 2 Abs 3 GesAusG). Statt Geld genügt eine Bankgarantie.
    Hat er seinen Sitz außerhalb des EWR, braucht es dazu eine Garantie über weitere 50 Prozent. Das alles entfällt nur, wenn alle Gesellschafter verzichten. -/
theorem frage_ausschluss_sicherheit :
    sicherungGenuegt false true 10000000 (kt 2026 3 1) (kt 2026 3 2) (kt 2026 7 1) (.geld 10000000) = .ja ∧ sicherungGenuegt false true 10000000 (kt 2026 3 3) (kt 2026 3 2) (kt 2026 7 1) (.geld 10000000) = .nein ∧
    sicherungGenuegt false true 10000000 (kt 2026 3 1) (kt 2026 3 2) (kt 2026 7 1) (.garantie 10000000 (kt 2026 7 1) true 1820000000) = .ja ∧
    zusatzgarantie false false 10000000 (kt 2026 5 4) 5000000 (kt 2026 7 4) true = true ∧ zusatzgarantie false false 10000000 (kt 2026 5 4) 0 (kt 2026 7 4) true = false ∧
    sicherungGenuegt true true 10000000 (kt 2026 3 3) (kt 2026 3 2) (kt 2026 7 1) (.geld 0) = .ja ∧ zusatzgarantie true false 10000000 (kt 2026 5 4) 0 (kt 2026 7 4) true = true := by
  decide

end AustrianLawLean.Fragen.Gesellschafterausschluss
