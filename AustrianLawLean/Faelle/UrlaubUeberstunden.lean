import AustrianLawLean.AngG.Arbeitsvertrag
import AustrianLawLean.UrlG.Anspruch
import AustrianLawLean.UrlG.Urlaubsentgelt
import AustrianLawLean.UrlG.Ersatzleistung
import AustrianLawLean.AZG.Arbeitszeit
import AustrianLawLean.AZG.Ruhezeiten
import AustrianLawLean.ARG.Wochenruhe
import AustrianLawLean.ARG.Feiertage

/-!
# Fall 2.9: Noras lange Woche im Lager und ihr Urlaub

## Sachverhalt

Nora Hofer (47) ist seit 1. Oktober 2008 Disponentin im Lager der Donau-Logistik GmbH in Linz (Betrieb mit
Betriebsrat; Urlaubsjahr ist das Arbeitsjahr von 1. Oktober bis 30. September). Davor war sie fünf Jahre
selbständig und hat vier Jahre die Oberstufe einer AHS besucht. Ihr Stundenlohn ist 18 Euro, ihr Tagessatz im
Urlaub 140 Euro. Vereinbart sind 8 Stunden täglich und 40 Stunden wöchentlich.

*Urlaub.* Im Oktober 2026 teilt Nora dem Arbeitgeber mit, dass sie im Jänner 2027 zwölf Werktage Urlaub
antreten will. Der Arbeitgeber ist nicht einverstanden; auch die Verhandlungen mit dem Betriebsrat bringen
nichts. Er klagt nicht. Nora möchte ihren Urlaub lieber in drei Blöcken zu je zwölf Werktagen nehmen. Im
Jänner erkrankt sie im Urlaub: sieben Kalendertage mit fünf Werktagen (ein Feiertag liegt dabei; sieben
Kalendertage ohne Feiertag enthalten sechs Werktage), sie meldet das rechtzeitig und legt
ein ärztliches Zeugnis vor. Aus dem Urlaubsjahr 2023/24 hat sie noch 8 Werktage Resturlaub, aus 2025/26 noch
4 Werktage; im Dezember 2026 hat ihr der Arbeitgeber nie ein Schreiben zum Verfall geschickt.

*Eine lange Woche.* In der Woche vom 23. bis 28. November 2026 arbeitet Nora von Montag bis Samstag 10, 11, 9,
8, 12 und 4 Stunden. Am Freitag endet ihr Dienst um 22 Uhr, am Samstag beginnt er um 6 Uhr und endet um 10
Uhr. Am Donnerstag macht sie in ihren acht Stunden nur eine Pause von 20 Minuten. Am Sonntag hilft sie noch
zwei Stunden (10 bis 12 Uhr) bei einer Inventur aus; am Montag beginnt sie um 6 Uhr.

*Ein Feiertag.* Am Dienstag, dem 8. Dezember 2026, muss Nora arbeiten.

*Das Ende.* Nora kündigt selbst und scheidet mit Ablauf des 31. März 2027 aus (182 Tage im Urlaubsjahr 2026/27).

Wie viele Werktage Urlaub hat sie, wann kann sie den Jänner-Urlaub durchsetzen, und was bedeutet die
Erkrankung? Was ist aus den Resten geworden, was bekommt sie zuletzt als Ersatzleistung, und wie viel, wenn
sie unberechtigt vorzeitig austräte? Wie viele Überstunden hat die Woche, was bekommt sie dafür und was darf
sie wählen? Waren Höchstgrenzen, Ruhezeit, Pause und Wochenendruhe in Ordnung, und was bekommt sie für den
8. Dezember?

## Was der Fall zeigt

Ein Arbeitsverhältnis berührt drei Gesetze und sieben Module: Urlaubsanspruch (`UrlG.Anspruch`),
Urlaubsentgelt (`UrlG.Urlaubsentgelt`), Ersatzleistung (`UrlG.Ersatzleistung`), Überstunden und Höchstgrenzen
(`AZG.Arbeitszeit`), Pausen und Ruhezeit (`AZG.Ruhezeiten`), Wochenendruhe und Ersatzruhe
(`ARG.Wochenruhe`) sowie Feiertage (`ARG.Feiertage`).

* **36 statt 30 Werktage (`nora_urlaub`):** Mit 18 Jahren im Betrieb, fünf Jahren Selbständigkeit und vier Jahren
  Oberstufe sind es nach dem Modell genau 300 Monate, also 25 Jahre: Das Ausmaß steigt auf 36 Werktage (§ 2
  Abs 1, § 3 Abs 2 und 3 UrlG; Lesart der Höchstgrenzen siehe `UrlG.Anspruch`). Der Jänner-Urlaub von zwölf
  Werktagen darf mit dem Betriebsrat angetreten werden, wenn der Arbeitgeber nicht sechs bis acht Wochen
  vorher klagt (§ 4 Abs 4 UrlG; mit einer Klage sieben Wochen vorher wäre es anders). Drei Blöcke zu zwölf sind
  nicht zulässig, zwei Teile (12 und 24) schon (§ 4 Abs 3 UrlG).
* **Krankheit im Urlaub (`nora_erkrankung`):** Bei sieben Kalendertagen werden nur sieben der zwölf Urlaubstage
  angerechnet, fünf bleiben (§ 5 Abs 1 UrlG); der Urlaubszeitraum verlängert sich nicht (OGH RS0077534, siehe
  `AngG.Arbeitsvertrag`). Das Urlaubsentgelt folgt dem Ausfallprinzip, regelmäßige Überstunden zählen mit
  (`nora_urlaubsentgelt`).
* **Die Reste (`nora_reste`):** Der Rest von 2023/24 ist im Dezember 2026 (die Frist endete am Mittwoch,
  30. September 2026) nach § 4 Abs 5 UrlG verjährt; weil der Arbeitgeber nie auf den Verfall hingewiesen hat, verjährt
  der unionsrechtlich gesicherte Teil (vier Wochen) aber nach OGH RS0134421 nicht
  (`AngG.Arbeitsvertrag.unionsrechtlicherUrlaubVerjaehrt`). Bei Ende im März 2027 ist der Rest von 2025/26
  (Frist bis 30. September 2028) auf jeden Fall noch nicht verjährt; der von 2023/24 nach § 4 Abs 5 schon, im Modell
  mit 4 Werktagen Ersatzleistung für Vorjahre. Weil der Arbeitgeber nie hingewiesen hat, gebührt aber auch der
  unionsrechtlich gesicherte ältere Rest als Ersatzleistung nach § 10 Abs 3 (OGH 8 ObA 23/23z, Rz 10 und 15;
  Annahme: alle 8 Werktage liegen innerhalb der vier Wochen Mindesturlaub): zusammen 12 Werktage Vorjahre
  (`nora_ersatzleistung`).
* **Die Ersatzleistung (`nora_ersatzleistung`):** Nach 182 von 365 Tagen sind 36 mal 182/365 = 17,95 Werktage
  aliquot; sieben als verbraucht angerechnete Tage abgezogen sind es 10,95 Werktage, also 1 533,09 Euro bei
  140 Euro Tagessatz. Beim unberechtigten vorzeitigen Austritt wäre die Basis nur 24 Werktage (§ 10 Abs 2
  UrlG, geltende Fassung, Lesart des Modells): 695,39 Euro. Die frühere Fassung hätte hier nichts gegeben
  (`UrlG.Ersatzleistung.austritt_neu_gegenueber_alt`).
* **Die Woche (`nora_woche`):** 54 Stunden, 14 Überstunden (größeres von 10 Tagesüberstunden und 14
  Wochenstunden über 40), 126 Euro Zuschlag oder 21 Stunden Zeitausgleich (§ 10 Abs 1 AZG, 90 Minuten je
  Stunde nach OGH RS0052428); Wahlrecht nur für 7 Stunden (§ 10 Abs 4 AZG). Die Höchstgrenzen (12 Stunden,
  60 Stunden) sind eingehalten (§ 9 AZG).
* **Ruhezeit, Pause, Wochenendruhe (`nora_ruhe`):** Die Ruhezeit von acht Stunden zwischen Freitag 22 Uhr und
  Samstag 6 Uhr ist unzulässig; selbst mit einer Kollektivvertragsklausel zur Verkürzung auf acht Stunden
  braucht es weitere Maßnahmen im Kollektivvertrag (§ 12 Abs 2 AZG). Die Pause von 20 Minuten bei acht Stunden
  genügt nur mit einer Verkürzung durch Betriebsvereinbarung (§ 11 Abs 5 AZG). Das Fenster von
  Samstag 10 Uhr bis Montag 6 Uhr (44 Stunden) wäre als Wochenendruhe lang genug, Arbeit bis 14 Uhr am
  Samstag wäre es nicht (§ 3 ARG; `wochenendruheOk` prüft nur dieses Fenster). Doch Nora arbeitet am Sonntag von
  10 bis 12 Uhr und unterbricht die Ruhe damit: Das ist nur zulässig, wenn eine Ausnahme nach §§ 10 bis 18 ARG
  greift (nicht modelliert), und begründet dann 120 Minuten Ersatzruhe in der folgenden Woche (§ 6 ARG).
  Ohne Ausnahme wäre die Sonntagsarbeit selbst ein Verstoß.
* **Der 8. Dezember (`nora_feiertag`):** Mariä Empfängnis ist ein Feiertag nach § 7 Abs 2 ARG; wer arbeitet,
  bekommt Feiertagsentgelt und Arbeitsentgelt: bei 140 Euro Tagesentgelt 280 Euro (§ 9 Abs 1 und 5 ARG), mit
  Zeitausgleich nur 140 Euro.

## Verwendete Normen

RIS, geltende Fassung am 4. Dezember 2026, CC BY 4.0. Der Wortlaut steht in den importierten Modulen: UrlG § 2
(`NOR40144614`), § 3 (`NOR40028855`), § 4 (`NOR40137145`), § 5 (`NOR12097974`), § 6 (`NOR12097975`), § 10
(`NOR40247600`); AZG § 3 (`NOR12095918`), § 6 (`NOR40090336`), § 9 (`NOR40206201`), § 10 (`NOR40206202`), § 11
(`NOR40196082`), § 12 (`NOR40206203`); ARG § 3 (`NOR40090346`), § 4 (`NOR12099991`), § 6 (`NOR12099993`), § 7
(`NOR40213419`), § 9 (`NOR40243257`).

## Nicht modelliert

* Die Kündigungsfrist und der Kündigungstermin (siehe Fall 2.4 und `AngG.Arbeitsvertrag`), die Ansprüche bei
  Beendigung außer der Urlaubsersatzleistung (Abfertigung, Sonderzahlungen), die Höhe des Krankengelds, der
  Kollektivvertrag der Branche (hier nur als Parameter), Meldepflichten und die Verjährung der Ersatzleistung selbst.
* Die Frage, ob die Überstunden angeordnet waren (OGH RS0051431), die Sonderregeln zur Durchrechnung und zu
  Gleitzeit, Strafen nach den §§ 26 ff AZG und §§ 27 ff ARG.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Fall 2.9: UrlG, AZG, ARG | `nora_urlaub`, `nora_ersatzleistung`, `nora_woche`, `nora_ruhe`, `nora_feiertag`

namespace AustrianLawLean.Faelle.UrlaubUeberstunden

open AngG.Arbeitsvertrag AVG.Fristen

/-- Noras Vordienstzeiten: fünf Jahre selbständig (60 Monate), vier Jahre Oberstufe (48 Monate). -/
def vordienst : UrlG.Anspruch.Anrechnung := { selbstaendig := [60], schule := 48 }

/-- Teil 1: Zu Beginn des Urlaubsjahres 2026/27 hat Nora 18 Jahre (216 Monate) im Betrieb; mit den
    angerechneten 84 Monaten sind es 300 Monate und das Ausmaß ist 36 Werktage (ohne Vordienstzeiten 30).
    Der Selbstantritt des Jänner-Urlaubs (Betriebsrat, 12 Werktage, mindestens drei Monate vorher, keine
    Einigung, keine Klage) ist möglich, mit einer Klage sieben Wochen vorher nicht; drei Teile zu 12 sind
    unzulässig, zwei (12 und 24) zulässig. -/
theorem nora_urlaub :
    vordienst.monate = 84 ∧
    UrlG.Anspruch.ausmass (UrlG.Anspruch.dienstzeitMonate 216 vordienst) = 36 ∧
    UrlG.Anspruch.ausmass 216 = 30 ∧
    UrlG.Anspruch.selbstantrittMoeglich true 12 3 true none = true ∧
    UrlG.Anspruch.selbstantrittMoeglich true 12 3 true (some 7) = false ∧
    UrlG.Anspruch.teilungZulaessig [12, 12, 12] = false ∧
    UrlG.Anspruch.teilungZulaessig [12, 24] = true := by
  decide

/-- Teil 2: Sieben Kalendertage Krankheit mit fünf Werktagen (Feiertag dabei) im zwölftägigen Urlaub: Nur sieben Tage gelten als
    verbraucht, fünf bleiben. Ohne Meldung und Zeugnis blieben alle zwölf angerechnet. -/
theorem nora_erkrankung :
    UrlG.Anspruch.urlaubstageAngerechnet 12 5 7 false false true = 7 ∧
    UrlG.Anspruch.urlaubstageAngerechnet 12 5 7 false false false = 12 ∧
    pruefeKrankheitImUrlaub 7 false false true = .unterbrochenKeineVerlaengerung := by
  decide

/-- Teil 3: Urlaubsentgelt im Jänner nach dem Ausfallprinzip: 2 700 Euro Grundentgelt und 300 Euro regelmäßige
    Überstundenentgelte ergeben 3 000 Euro; die ausnahmsweise geleisteten 80 Euro zählen nicht. -/
theorem nora_urlaubsentgelt :
    UrlG.Urlaubsentgelt.urlaubsentgelt (.ausfall 270000 30000 8000) = 300000 := by
  decide

/-- Teil 4: Die Reste. Der Rest von 2023/24 ist am 1. Dezember 2026 nach § 4 Abs 5 UrlG
    verjährt (die Frist endete am 30. September 2026; an diesem Tag war er es noch nicht); ohne Hinweis des Arbeitgebers verjährt der unionsrechtlich gesicherte Teil aber nach RS0134421
    nicht. Der Rest von 2025/26 ist auch am 31. März 2027 nicht verjährt. -/
theorem nora_reste :
    UrlG.Verjaehrung.verjaehrt (Grundlagen.Fristende.argKalender .offen) ⟨2024, 9, 30⟩ ⟨2026, 9, 30⟩ none false = .nein ∧
    UrlG.Verjaehrung.verjaehrt (Grundlagen.Fristende.argKalender .offen) ⟨2024, 9, 30⟩ ⟨2026, 12, 1⟩ none false = .ja ∧
    UrlG.Verjaehrung.verjaehrt (Grundlagen.Fristende.argKalender .offen) ⟨2026, 9, 30⟩ ⟨2027, 3, 31⟩ none false = .nein ∧
    unionsrechtlicherUrlaubVerjaehrt (Grundlagen.Fristende.argKalender .offen) ⟨2024, 9, 30⟩ ⟨2026, 12, 1⟩ none false false = .nein ∧
    unionsrechtlicherUrlaubVerjaehrt (Grundlagen.Fristende.argKalender .offen) ⟨2024, 9, 30⟩ ⟨2026, 12, 1⟩ none false true = .ja := by
  decide +kernel

/-- Noras Urlaubsjahr 2026/27 bei Ende am 31. März 2027: Ausmaß 36, 182 von 365 Tagen, sieben Werktage als
    verbraucht angerechnet. -/
def urlaubsjahr : UrlG.Ersatzleistung.Urlaubsjahr := ⟨36, 182, 365, 7⟩

/-- Teil 5: Ersatzleistung bei Kündigung durch Nora: (36 mal 182 minus 7 mal 365) mal 14 000 durch 365 =
    153 309 Cent (1 533,09 Euro); beim unberechtigten vorzeitigen Austritt (Basis 24 Werktage):
    69 539 Cent (695,39 Euro). Dazu gebühren 4 Werktage für den nicht verjährten Rest aus 2025/26 und,
    weil der Arbeitgeber nie auf die Verjährung hingewiesen hat, auch die 8 Werktage des nach § 4 Abs 5 verjährten
    Rests von 2023/24, soweit unionsrechtlich gesichert (OGH 8 ObA 23/23z; Annahme: alle 8), zusammen 12;
    mit Hinweis wären es nur 4. Eine Rückzahlung gibt es nicht, und nach dem
    Gesetz bis 31. Oktober 2022 hätte der unberechtigte Austritt nichts gegeben. -/
theorem nora_ersatzleistung :
    UrlG.Ersatzleistung.ersatzCent .kuendigungArbeitnehmer urlaubsjahr 14000 = 153309 ∧
    UrlG.Ersatzleistung.ersatzCent .unberechtigterAustritt urlaubsjahr 14000 = 69539 ∧
    UrlG.Ersatzleistung.vorjahreWerktage (Grundlagen.Fristende.argKalender .offen) [⟨⟨2026, 9, 30⟩, 4, none⟩, ⟨⟨2024, 9, 30⟩, 8, none⟩] ⟨2027, 3, 31⟩ false = some 4 ∧
    UrlG.Ersatzleistung.vorjahreWerktageUnion (Grundlagen.Fristende.argKalender .offen) [(⟨⟨2026, 9, 30⟩, 4, none⟩, 4), (⟨⟨2024, 9, 30⟩, 8, none⟩, 8)] ⟨2027, 3, 31⟩ false false = some 12 ∧
    UrlG.Ersatzleistung.vorjahreWerktageUnion (Grundlagen.Fristende.argKalender .offen) [(⟨⟨2026, 9, 30⟩, 4, none⟩, 4), (⟨⟨2024, 9, 30⟩, 8, none⟩, 8)] ⟨2027, 3, 31⟩ false true = some 4 ∧
    UrlG.Ersatzleistung.rueckzahlungCent .kuendigungArbeitnehmer urlaubsjahr 14000 = 0 ∧
    UrlG.Ersatzleistung.ersatzZaehlerAlt .unberechtigterAustritt urlaubsjahr = 0 := by
  decide +kernel

/-- Noras Arbeitswoche vom 23. bis 28. November 2026 (Montag bis Sonntag). -/
def woche : AZG.Arbeitszeit.Woche := [10, 11, 9, 8, 12, 4, 0]

/-- Teil 6: 54 Stunden, 14 Überstunden, 126 Euro Zuschlag bei 18 Euro Stundenlohn oder 1 260 Minuten Zeitausgleich;
    Wahlrecht für 7 Stunden; die Höchstgrenzen sind eingehalten. -/
theorem nora_woche :
    AZG.Arbeitszeit.summe woche = 54 ∧
    AZG.Arbeitszeit.normalarbeitszeitImGrundfall 8 40 false = true ∧
    AZG.Arbeitszeit.ueberstunden 8 40 woche = 14 ∧
    AZG.Arbeitszeit.zuschlagCent 1800 14 = 12600 ∧
    AZG.Arbeitszeit.zeitausgleichMinuten 14 = 1260 ∧
    AZG.Arbeitszeit.wahlrechtsStunden woche = 7 ∧
    AZG.Arbeitszeit.hoechstgrenzenVerstoesse woche = [] := by
  decide

/-- Teil 7: Die Ruhezeit von 8 Stunden ist unzulässig, auch bei Verkürzungsklausel ohne weitere Maßnahmen; mit
    weiteren Maßnahmen im Kollektivvertrag wäre sie verkürzt mit Ausgleich zulässig (drei Stunden Ausgleich binnen
    zehn Tagen). Die Pause von 20 Minuten genügt bei acht Stunden nur mit Verkürzung. Das Fenster der
    Wochenendruhe (Samstag 10 Uhr, Minute 600, bis Montag 6 Uhr, Minute 3 240: 2 640 Minuten) ist lang genug,
    mit Dienstende Samstag 14 Uhr (Minute 840) nicht. Die Sonntagsarbeit von 10 bis 12 Uhr (Minute 2 040 bis
    2 160) unterbricht diese Ruhe, ist also nur mit einer Ausnahme nach §§ 10 bis 18 ARG zulässig (nicht
    modelliert), und gibt dann 120 Minuten Ersatzruhe. -/
theorem nora_ruhe :
    AZG.Ruhezeiten.taeglicheRuhezeit 8 false false = .unzulaessig ∧
    AZG.Ruhezeiten.taeglicheRuhezeit 8 true false = .unzulaessig ∧
    AZG.Ruhezeiten.taeglicheRuhezeit 8 true true = .verkuerztMitAusgleich ∧
    AZG.Ruhezeiten.ausgleichStunden 8 = 3 ∧
    AZG.Ruhezeiten.pausenOk 480 {} [20] = false ∧
    AZG.Ruhezeiten.pausenOk 480 { verkuerzung := true } [20] = true ∧
    ARG.Wochenruhe.wochenendruheOk .allgemein 600 2640 = true ∧
    ARG.Wochenruhe.wochenendruheOk .allgemein 840 2400 = false ∧
    ARG.Wochenruhe.ersatzruheMinuten 3240 [(2040, 2160)] = 120 := by
  decide

/-- Teil 8: Der 8. Dezember 2026 ist ein Feiertag (Dienstag); die Arbeit zahlt mit 14 000 Cent Tagesentgelt doppelt
    (28 000 Cent), mit Zeitausgleich einfach (14 000). -/
theorem nora_feiertag :
    ARG.Feiertage.istFeiertag ⟨2026, 12, 8⟩ = true ∧
    ARG.Feiertage.istSonntag ⟨2026, 12, 8⟩ = false ∧
    ARG.Feiertage.feiertagsentgelt ⟨2026, 12, 8⟩ 14000 14000 true false = some 28000 ∧
    ARG.Feiertage.feiertagsentgelt ⟨2026, 12, 8⟩ 14000 14000 true true = some 14000 := by
  decide

end AustrianLawLean.Faelle.UrlaubUeberstunden
