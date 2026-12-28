import AustrianLawLean.TirGVBG.Vorrueckung
import AustrianLawLean.TirGVBG.Zulagen
import AustrianLawLean.TirGVBG.Anfall
import AustrianLawLean.TirGVBG.Fahrtkosten

/-!
# Fragen: Bezahlung im Tiroler Gemeindedienst (Vorrückung, Zulagen, Fahrtkosten)

Beispielfragen an die Module `TirGVBG/Vorrueckung`, `TirGVBG/Zulagen`, `TirGVBG/Anfall` und `TirGVBG/Fahrtkosten`.
Gemeint sind Vertragsbedienstete von Tiroler Gemeinden (außer Innsbruck) und Gemeindeverbänden nach dem G-VBG 2012 in der
am 27. Dezember 2026 geltenden Fassung; günstigere Sonderverträge bleiben außer Betracht. Keine Rechtsauskunft. Siehe
README.
-/

namespace AustrianLawLean.Fragen.TirGVBGBesoldung

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.TirGVBG

/-- **Frage:** Sie arbeiten in der Verwaltung oder im Handwerk bei einer Tiroler Gemeinde (Entlohnungsschema I oder II), und
    Ihr Vorrückungsstichtag ist der 1. April 2025. Rücken Sie schon am 1. Jänner 2027 in die zweite Stufe vor?
    **Antwort:** Nein, bei Tiroler Gemeinden nach unserer Lesart erst am 1. Juli 2027. Bei einem Stichtag am 31. März 2025 wäre es der 1. Jänner
    2027. Unbezahlter Karenzurlaub kann die Vorrückung verschieben. -/
theorem frage_vorrueckung_april :
    Vorrueckung.terminStufe ⟨2025, 4, 1⟩ 2 false = ⟨2027, 7, 1⟩ ∧
      Vorrueckung.terminStufe ⟨2025, 3, 31⟩ 2 false = ⟨2027, 1, 1⟩ := by decide +kernel

/-- **Frage:** Sie fangen am 1. September 2026 in der Verwaltung oder im Handwerk bei einer Tiroler Gemeinde (Entlohnungsschema
    I oder II) an und haben zehn Jahre in der Privatwirtschaft
    gearbeitet, die für Ihre Aufgabe nicht besonders wichtig waren. Werden alle zehn Jahre angerechnet? **Antwort:** Nein.
    Bei Tiroler Gemeinden zählen drei Jahre ganz und drei weitere Jahre zur Hälfte, zusammen viereinhalb Jahre. Dafür müssen Sie die Zeiten
    binnen drei Monaten nach der Belehrung mitteilen und binnen einem Jahr nachweisen. -/
theorem frage_vordienstzeiten :
    Vorrueckung.angerechnetHalbmonate false false ⟨2026, 9, 1⟩ 0 0 0 120 .nein false false = some 108 := by decide

/-- **Frage:** Sie haben nach dem 1. September 2026 bei einer Tiroler Gemeinde angefangen und nennen eine Vordienstzeit erst vier Monate nach der Belehrung darüber. Wird sie
    noch angerechnet? **Antwort:** Nein. Bei Tiroler Gemeinden muss die Zeit binnen drei Monaten mitgeteilt und binnen einem Jahr nachgewiesen
    werden. -/
theorem frage_vordienstzeit_zu_spaet :
    Vorrueckung.fristenGewahrt ⟨2026, 9, 1⟩ ⟨2026, 9, 1⟩ ⟨2027, 1, 4⟩ ⟨2027, 6, 1⟩ = some .nein := by decide +kernel

/-- **Frage:** Sie melden Ihrer Tiroler Gemeinde die Geburt Ihres Kindes erst sechs Wochen danach. Bekommen Sie die
    Kinderzulage trotzdem rückwirkend ab der Geburt? **Antwort:** Nein, bei Tiroler Gemeinden nicht, außer Sie weisen nach, dass Sie erst später davon
    erfahren haben; dann läuft der Monat ab der Kenntnis. Sonst gibt es die Zulage ab dem nächsten Monatsersten, bei einer
    Meldung an einem Monatsersten ab diesem Tag. -/
theorem frage_kinderzulage_verspaetet :
    Zulagen.kinderzulageAb ⟨2027, 3, 10⟩ ⟨2027, 3, 10⟩ ⟨2027, 4, 21⟩ = some ⟨2027, 5, 1⟩ ∧
      Zulagen.kinderzulageAb ⟨2027, 3, 10⟩ ⟨2027, 4, 1⟩ ⟨2027, 4, 21⟩ = some ⟨2027, 3, 1⟩ := by decide +kernel

/-- **Frage:** Sie und der andere Elternteil arbeiten beide bei einer Tiroler Gemeinde. Das Kind lebt nur bei Ihnen, der Anspruch
    des anderen ist älter. Bekommen Sie die Kinderzulage? **Antwort:** Ja, wenn für das Kind Familienbeihilfe bezogen wird
    (oder nur deshalb nicht, weil es eine gleichartige ausländische Beihilfe bekommt). Bei Tiroler Gemeinden zählt dann
    zuerst, in wessen Haushalt das Kind lebt. -/
theorem frage_kinderzulage_haushalt :
    Zulagen.kinderzulageGebuehrt ⟨2026, 1, 1⟩ false .eigen true false false 0 0 55155
        (some (⟨true, ⟨2025, 1, 1⟩, ⟨1990, 1, 1⟩⟩, ⟨false, ⟨2020, 1, 1⟩, ⟨1980, 1, 1⟩⟩)) = some true := by
  decide

/-- **Frage:** Sie pflegen in einem Altenheim einer Tiroler Gemeinde und machen im Schichtdienst einen Nachtdienst mit sechs
    Stunden Arbeit zwischen 22 und 6 Uhr. Bekommen Sie dafür eine Nachtdienstzulage? **Antwort:** Ja, bei Tiroler Gemeinden je Nachtdienst 1,25 Prozent des
    Monatsgehalts eines Tiroler Vertragsbediensteten im Schema Gesundheit und Sozialbetreuung, Klasse 12, Stufe 9. Unter sechs
    Stunden gibt es keine. -/
theorem frage_nachtdienst :
    Zulagen.nachtdienstzulage ⟨2026, 1, 1⟩ true false true 360 320000 = some 4000 ∧
      Zulagen.nachtdienstzulage ⟨2026, 1, 1⟩ true false true 359 320000 = some 0 := by decide +kernel

/-- **Frage:** Ihre Tiroler Gemeinde erstattet Ihnen das Jahresticket. Bekommen Sie zusätzlich den Fahrtkostenzuschuss?
    **Antwort:** Nein. Bei Tiroler Gemeinden gibt es für diese Zeit keinen Zuschuss. -/
theorem frage_ticket_und_zuschuss :
    Fahrtkosten.zuschuss ⟨2026, 1, 1⟩ true 9000 true 5000 1000 = some 0 := by decide +kernel

/-- **Frage:** Sie arbeiten bei einer Tiroler Gemeinde und wohnen genau zwei Kilometer von Ihrer Dienststelle entfernt. Steht Ihnen ein Fahrtkostenzuschuss zu?
    **Antwort:** Nein. Bei Tiroler Gemeinden muss die Strecke länger als zwei Kilometer sein. -/
theorem frage_zwei_kilometer : Fahrtkosten.anspruchsStrecke 2000 true = false := by decide

/-- **Frage:** Sie arbeiten bei einer Tiroler Gemeinde. Ihr Jahresticket gilt ab 15. März 2027, und Sie beantragen die Erstattung am 1. April. Ist das noch
    rechtzeitig? **Antwort:** Offen. Das Tiroler Gesetz sagt „bis zum Ablauf des ersten Kalendermonats der Gültigkeitsdauer“; ob
    damit der März oder der erste volle Monat April gemeint ist, ist nicht entschieden. Spätestens ab dem 1. April bekommen Sie die Erstattung
    jedenfalls. Für den März beantragen Sie sie besser bis 31. März. -/
theorem frage_ticket_frist : Fahrtkosten.ansuchenRechtzeitig ⟨2027, 3, 15⟩ ⟨2027, 4, 1⟩ = some .offen ∧
    Fahrtkosten.erstattungAbBeiVerspaetung ⟨2027, 4, 1⟩ = ⟨2027, 4, 1⟩ := by decide +kernel

/-- **Frage:** Sie arbeiten bei einer Tiroler Gemeinde und bekommen eine monatliche Pauschale, etwa für Überstunden. Sie sind
    seit drei Monaten ununterbrochen krank, ohne Dienstunfall. Läuft die Pauschale weiter? **Antwort:** Nein. Bei Tiroler Gemeinden ruht sie nach mehr als einem Monat Abwesenheit, Urlaub und Dienstunfall ausgenommen. -/
theorem frage_pauschale_krank :
    Anfall.nebengebuehrRuht false ⟨2026, 3, 10⟩ ⟨2026, 7, 10⟩ ⟨2026, 6, 10⟩ = some .ja := by decide +kernel

end AustrianLawLean.Fragen.TirGVBGBesoldung
