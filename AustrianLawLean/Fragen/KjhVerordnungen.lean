import AustrianLawLean.BgldKJHEV.Einrichtungen
import AustrianLawLean.TirKJHEV.Voraussetzungen

/-!
# Fragen: Kinder- und Jugendhilfeeinrichtungen in Burgenland und Tirol

Beispielfragen an die Module `BgldKJHEV.Einrichtungen` und `TirKJHEV.Voraussetzungen`. Die Antworten gelten im Modell
(Fassung in Kraft am 31. Dezember 2026; Geltungsbeginn und Lesarten stehen im Kopf der Module).
Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.KjhVerordnungen

open AustrianLawLean.BgldKJHEV
open AustrianLawLean.TirKJHEV
open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- **Frage:** Ein stationäres Kinderheim in Burgenland mit sozialpädagogischer Ausrichtung möchte eine Gruppe mit
    13 Kindern führen. Ist das ohne Zusatzgenehmigung erlaubt?
    **Antwort:** Nein. Die Gruppe darf höchstens zwölf betreute Personen haben (§ 15 Abs 1 Bgld. KJHEV). Nur mit
    Zustimmung der Landesregierung in besonders zu begründenden Fällen ist mehr zulässig (§ 15 Abs 4). -/
theorem frage_bgld_gruppe_dreizehn :
    gruppe ⟨2026, 1, 1⟩ .sozialpaedagogisch .stationaer 13 .nein = .unzulaessig ∧
    gruppe ⟨2026, 1, 1⟩ .sozialpaedagogisch .stationaer 13 .ja = .mitZustimmung ∧
    gruppe ⟨2026, 1, 1⟩ .sozialpaedagogisch .stationaer 12 .nein = .zulaessig := by
  decide

/-- **Frage:** Genügen in Burgenland sieben Vollzeitkräfte für eine stationäre sozialpädagogische Gruppe mit zwölf
    Kindern?
    **Antwort:** Nein. Nach § 13 Abs 1 braucht es für zwölf Personen 12 : 1,75 = 48/7 VZÄ in der Betreuung; dazu
    kommen die Leitung und die Biografie- und Elternarbeit mit je einer halben Stelle (§ 13 Abs 6 und 7). Das sind
    zusammen 7 6/7 VZÄ, also mehr als sieben. -/
theorem frage_bgld_personal_zwoelf :
    gesamtVZAEStationaer ⟨2026, 1, 1⟩ .sozialpaedagogisch 12 = some (48 / 7 + 1) ∧
    decide ((7 : Rat) < 48 / 7 + 1) = true := by
  decide +kernel

/-- **Frage:** Eine neue Fachkraft in Burgenland beginnt am 1. März 2027. Darf sie am 31. März 2027 schon
    hauptverantwortlich Dienst machen?
    **Antwort:** Nein. Nach § 14 Abs 6 muss sie zuerst eine einmonatige Einschulungszeit absolvieren; hauptverantwortlich
    darf sie erst ab dem 1. April 2027 arbeiten, wenn der Monat vollendet ist. -/
theorem frage_bgld_einschulung :
    hauptverantwortlichAb ⟨2027, 3, 1⟩ = some ⟨2027, 4, 1⟩ ∧
    Datum.lt ⟨2027, 3, 31⟩ ⟨2027, 4, 1⟩ = true := by
  decide +kernel

/-- **Frage:** Darf eine Tiroler Krisen- und Übergangseinrichtung vier Personen in Ausbildung als Nachtdienst einsetzen,
    wenn sie kein eigenes Nachtdienstteam hat?
    **Antwort:** Nein. Höchstens drei Personen in Ausbildung dürfen herangezogen werden (§ 6 Abs 5). Mehr ist nur mit
    einem eigenen Nachtdienstteam mit ständiger Rufbereitschaft zulässig; der Einsatz in der fallführenden Bezugsbetreuung
    ist ganz unzulässig. Für den Nachtdienst gilt außerdem: nur mit zwei Dritteln der Ausbildung und mit Rufbereitschaft. -/
theorem frage_tir_ausbildung_nacht :
    ausbildungsEinsatz ⟨2026, 1, 1⟩ 4 (1 / 5) .nachtdienst true true false .ja = .nein ∧
    ausbildungsEinsatz ⟨2026, 1, 1⟩ 4 (1 / 5) .nachtdienst true true true .ja = .ja ∧
    ausbildungsEinsatz ⟨2026, 1, 1⟩ 4 (1 / 5) .nachtdienst false true true .ja = .nein ∧
    ausbildungsEinsatz ⟨2026, 1, 1⟩ 1 (1 / 5) .bezugsbetreuung true true true .ja = .nein := by
  decide +kernel

/-- **Frage:** Eine Tiroler Einrichtung zeigt am 31. Jänner 2026 an, dass sie am 30. Juli 2026 schließen will. Muss sie bis
    dahin weiterbetrieben werden?
    **Antwort:** Ja, ohne Zustimmung der Landesregierung: die Einrichtung ist bis zum Ende der sechsmonatigen Frist weiter zu
    betreiben (§ 12 Abs 2). Am 31. Juli 2026 endet diese Pflicht. -/
theorem frage_tir_einstellung :
    weiterbetriebPflicht ⟨2026, 1, 31⟩ ⟨2026, 7, 30⟩ .nein = .ja ∧
    weiterbetriebPflicht ⟨2026, 1, 31⟩ ⟨2026, 7, 31⟩ .nein = .nein := by
  decide +kernel

end AustrianLawLean.Fragen.KjhVerordnungen
