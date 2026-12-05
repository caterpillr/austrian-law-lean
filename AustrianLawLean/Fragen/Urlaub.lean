import AustrianLawLean.UrlG.Anspruch
import AustrianLawLean.UrlG.Ersatzleistung
import AustrianLawLean.AZG.Arbeitszeit
import AustrianLawLean.AZG.Ruhezeiten
import AustrianLawLean.ARG.Feiertage

/-!
# Fragen: Urlaub, Arbeitszeit und Feiertage

Beispielfragen an die Module von AP 44. Die Antworten gelten im Modell (siehe Dateikopf der
Module). Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Urlaub

/-! ## Mein Urlaub -/

open UrlG.Anspruch in
/-- **Frage:** Ich arbeite seit 18 Jahren im selben Betrieb, war davor fünf Jahre selbständig und habe vier
    Jahre die Oberstufe einer AHS besucht. Habe ich 36 statt 30 Werktage Urlaub?
    **Antwort:** Ja, im Modell kommen 84 Monate an angerechneten Zeiten dazu (fünf Jahre Selbständigkeit und
    von der Schulzeit zwei weitere Jahre, § 3 Abs 2 und 3 UrlG), zusammen mit den 18 Jahren sind das genau
    25 Jahre und damit 36 Werktage (§ 2 Abs 1 UrlG). Mit nur 17 Jahren im Betrieb blieben es 30. Wie die
    Höchstgrenzen des Abs 3 im Einzelnen zusammenwirken, ist eine Lesart des Modells. -/
theorem frage_urlaubsausmass_mit_vordienstzeiten :
    ausmass (dienstzeitMonate 216 { selbstaendig := [60], schule := 48 }) = 36 ∧
    ausmass (dienstzeitMonate 216 {}) = 30 ∧
    ausmass (dienstzeitMonate 204 { selbstaendig := [60], schule := 48 }) = 30 := by
  decide

open UrlG.Anspruch in
/-- **Frage:** Ich war in meinem zwölftägigen Urlaub nur drei Kalendertage krank. Bekomme ich diese Tage
    gutgeschrieben?
    **Antwort:** Nein, erst wenn die Erkrankung länger als drei Kalendertage dauert (§ 5 Abs 1 UrlG), und
    nur, wenn ich sie rechtzeitig melde und danach ein ärztliches Zeugnis vorlege (§ 5 Abs 3 UrlG). Dauert sie
    sieben Kalendertage mit fünf Werktagen (ein Feiertag ist dabei; sonst wären es sechs), gelten nur sieben der zwölf Urlaubstage als verbraucht. -/
theorem frage_krankheit_im_urlaub :
    urlaubstageAngerechnet 12 3 3 false false true = 12 ∧
    urlaubstageAngerechnet 12 5 7 false false true = 7 ∧
    urlaubstageAngerechnet 12 5 7 false false false = 12 := by
  decide

open UrlG.Ersatzleistung in
/-- **Frage:** Ich kündige selbst, mein Dienstverhältnis endet nach 182 von 365 Tagen des Urlaubsjahres. Ich
    habe 30 Werktage Urlaubsanspruch und davon 10 Werktage verbraucht; mein Tagessatz im Urlaub ist 100 Euro.
    Bekomme ich eine Ersatzleistung für nicht verbrauchten Urlaub?
    **Antwort:** Ja, nach § 10 Abs 1 UrlG gebührt auch bei Kündigung durch den Arbeitnehmer eine
    Ersatzleistung für den aliquoten Urlaub (30 mal 182/365 sind 14,96 Werktage, abzüglich 10 verbrauchter:
    495,89 Euro). Träte ich ohne wichtigen Grund vorzeitig aus, gäbe es nur noch 196,71 Euro, weil für die
    fünfte und sechste Woche nichts gebührt (§ 10 Abs 2 UrlG). -/
theorem frage_ersatzleistung :
    ersatzCent .kuendigungArbeitnehmer ⟨30, 182, 365, 10⟩ 10000 = 49589 ∧
    ersatzCent .unberechtigterAustritt ⟨30, 182, 365, 10⟩ 10000 = 19671 := by
  decide

/-! ## Arbeitszeit und Überstunden -/

open AZG.Arbeitszeit in
/-- **Frage:** Ich habe diese Woche von Montag bis Samstag 10, 11, 9, 8, 12 und 4 Stunden gearbeitet (54
    Stunden, vereinbart sind 8 Stunden täglich und 40 in der Woche). Wie viele Überstunden sind das, und
    darf ich selbst wählen, ob ich Geld oder Zeitausgleich bekomme?
    **Antwort:** Ja, für einen Teil: Es sind 14 Überstunden (§ 6 Abs 1 AZG), mit 18 Euro Stundenlohn 126 Euro
    Zuschlag (§ 10 Abs 1 AZG) oder 21 Stunden Zeitausgleich. Wählen darf man nur bei den 7 Stunden, die die
    Schwelle von zehn Stunden am Tag oder 50 in der Woche überschreiten (§ 10 Abs 4 AZG); für die übrigen
    gilt, was Kollektivvertrag, Betriebsvereinbarung oder Vereinbarung festlegen, sonst Geld. -/
theorem frage_ueberstunden_und_wahlrecht :
    ueberstunden 8 40 [10, 11, 9, 8, 12, 4, 0] = 14 ∧
    zuschlagCent 1800 14 = 12600 ∧ zeitausgleichMinuten 14 = 1260 ∧
    wahlrechtsStunden [10, 11, 9, 8, 12, 4, 0] = 7 := by
  decide

open AZG.Ruhezeiten in
/-- **Frage:** Ich arbeite acht Stunden am Tag und habe zwei Pausen zu je 15 Minuten statt einer halben
    Stunde. Reicht das?
    **Antwort:** Nein, nicht ohne Weiteres: Die Regel ist eine Pause von mindestens 30 Minuten (§ 11 Abs 1
    AZG). Zweimal 15 Minuten gehen nur, wenn es im Interesse der Arbeitnehmer liegt oder betrieblich
    notwendig ist (und ein Betriebsrat zustimmt); dann ist es zulässig. -/
theorem frage_pause :
    pausenOk 480 {} [15, 15] = false ∧
    pausenOk 480 { teilungImInteresse := true } [15, 15] = true ∧
    pausenOk 480 {} [30] = true := by
  decide

/-! ## Feiertage -/

open ARG.Feiertage in
/-- **Frage:** Ich muss am 8. Dezember 2026 (Dienstag) arbeiten. Bekomme ich mehr als an einem normalen
    Arbeitstag, und wie war das mit dem Nationalfeiertag 2025, der auf einen Sonntag fiel?
    **Antwort:** Ja, am 8. Dezember (Mariä Empfängnis) behält man das Entgelt für den Feiertag und bekommt
    das Entgelt für die geleistete Arbeit dazu, also bei 100 Euro Tagesentgelt 200 Euro (§ 9 Abs 1 und 5 ARG),
    außer es wird Zeitausgleich vereinbart. Am Sonntag, 26. Oktober 2025, hätte es für die Arbeit kein
    zusätzliches Feiertagsentgelt gegeben, weil dann keine Beschäftigung während der Feiertagsruhe vorliegt
    (§ 7 Abs 7 ARG, OGH RS0133338). -/
theorem frage_feiertagsarbeit :
    feiertagsentgelt ⟨2026, 12, 8⟩ 10000 10000 true false = some 20000 ∧
    feiertagsentgelt ⟨2026, 12, 8⟩ 10000 10000 true true = some 10000 ∧
    feiertagsentgelt ⟨2025, 10, 26⟩ 0 10000 true false = some 0 := by
  decide

end AustrianLawLean.Fragen.Urlaub
