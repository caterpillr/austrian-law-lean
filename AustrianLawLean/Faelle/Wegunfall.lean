import AustrianLawLean.ASVG.Arbeitsunfall
import AustrianLawLean.ASVG.Versehrtenrente
import AustrianLawLean.ASVG.Dienstgeberhaftung

/-!
# Fall 2.17: Selma stürzt auf dem Weg zum Kindergarten

## Sachverhalt

Selma Gruber ist Angestellte in einem Linzer Büro, damit Dienstnehmerin und in der Kranken-, Unfall-
und Pensionsversicherung pflichtversichert (§ 4 Abs 1 Z 1 ASVG). Ihre Bemessungsgrundlage für die Unfallversicherung beträgt
36 000 Euro im Jahr (3 600 000 Cent; die Höchstgrenze nach § 178 Abs 2 ASVG liegt darüber). Am
Montag früh bringt sie ihren vierjährigen Sohn Jonas, für den sie die Aufsichtspflicht hat, mit dem
Rad zum Kindergarten, einen kleinen Umweg abseits des direkten Wegs, und will von dort ins Büro
weiterfahren. Auf dem Weg zum Kindergarten stürzt sie und bricht sich das Handgelenk. Die
Minderung ihrer Erwerbsfähigkeit beträgt auch sechs Monate nach dem Unfall noch 30 Prozent.

Ist das ein Arbeitsunfall? Was ändert sich, wenn sie (a) auf dem Heimweg zum Einkaufen in die
Gegenrichtung fährt, (b) im Vorbeifahren kurz an einem Kiosk eine Zeitung kauft, (c) ihre Nichte
statt Jonas begleitet, (d) im Homeoffice stürzt? Welche Versehrtenrente gebührt? Und was gilt, wenn
der Unfall im Büro geschieht, weil der Chef eine Sicherheitsvorschrift grob fahrlässig missachtet hat,
und dabei auch ihre Brille (300 Euro) zerbricht?

## Was der Fall zeigt

* **Kinderweg (`selma_kindergarten`):** Der Weg zum Kindergarten ist als Teil des Wegs zur
  Arbeitsstätte nach § 175 Abs 2 Z 10 ASVG versichert, weil Selma die Aufsichtspflicht für Jonas
  hat. Dass der kleine Umweg das nicht beseitigt, ist eine **Lesart**: Z 10 schützt den Weg „mit dem Zweck“,
  das Kind zu bringen, und der Umweg dient diesem Zweck; im Modell ist die Einordnung (`stueck :=
  .kinderbringen`) Eingabe; ein Rechtssatz speziell zum Umweg bei Z 10 ist hier nicht belegt.
  Nach RS0085024 ist auch das Abholen vor dem Arbeitsantritt und die Fahrt vom Kindergarten zur
  Wohnung geschützt.
* **Varianten, in denen der Schutz entfällt (`variante_einkauf`, `variante_nichte`,
  `variante_wohnung_im_haus`):** Der Einkauf in der Gegenrichtung ist ein eindeutig abtrennbares
  privates Wegstück (RS0084858, RS0114906): kein Schutz. Begleitet Selma ihre Nichte ohne
  Aufsichtspflicht, entfällt Z 10. Wohnt sie im selben Gebäude, in dem sie arbeitet, gibt es
  keinen Arbeitsweg (RS0084866).
* **Kurzer Halt bleibt geschützt (`variante_kiosk`):** Das Einschieben einer unwesentlichen privaten
  Besorgung „quasi im Vorübergehen“ lässt den Schutz bestehen (RS0124749). Ob eine Unterbrechung
  geringfügig ist, ist Tatfrage und im Modell Eingabe.
* **Verbotswidrig (`variante_verbotswidrig`):** Fuhr Selma bei Rot über die Kreuzung, bleibt der
  Unfall ein Arbeitsunfall (§ 175 Abs 6).
* **Homeoffice (`variante_homeoffice`):** Stürzt Selma im Homeoffice auf dem Weg zum Drucker, ist das
  nach Abs 1a ein Arbeitsunfall (ausschließlich dienstliche Handlungstendenz, RS0133633); stürzt sie
  beim Wäscheaufhängen in der Arbeitspause, nicht.
* **Rente (`selma_rente`, `variante_rente_zu_gering`, `variante_rente_zu_kurz`):** Bei 30 Prozent
  über sechs Monate gibt es eine Versehrtenrente (§ 203 Abs 1) von 30/100 der Vollrente (66⅔ Prozent
  der Bemessungsgrundlage): 720 000 Cent im Jahr, also 60 000 Cent (600 Euro) im Monat im
  Durchschnitt. Bei 15 Prozent oder nur drei Monaten Dauer nichts. Die Auszahlung in Teilbeträgen
  (Monatsrente, Vierzehnmal) ist nicht modelliert.
* **Krankengeld (Hinweis zu Fall 2.16):** Wie das Krankengeld der Krankenversicherung bei einem
  Arbeitsunfall mit den Leistungen der Unfallversicherung zusammenspielt, ist nicht modelliert.
  `ASVG/Krankengeld.lean` setzt Arbeitsunfähigkeit „infolge Krankheit“ voraus (§ 138 Abs 1); die
  Entgeltfortzahlung bei Arbeitsunfall (§ 2 Abs 5 EFZG, § 8 Abs 2a AngG: acht Wochen, nach 15 Jahren
  zehn, keine halben Wochen) ist in `EFZG/Krankenstand.lean` abgebildet.
* **Chef grob fahrlässig (`selma_chef_grob`, `selma_chef_vorsatz`):** Verursacht der Dienstgeber
  einen Arbeitsunfall mit Verletzung grob fahrlässig, haftet er nicht auf Schmerzengeld (§ 333
  Abs 1 ASVG, RS0031306); nur bei Vorsatz, dann mit Abzug der Unfallversicherungsleistungen (hier
  Beispielwerte).
* **Brille (`selma_brille`):** Der Sachschaden bleibt bei den allgemeinen Regeln.
* **Firmenwagen (`selma_firmenwagen`):** Wird Selma im Firmenwagen des Chefs verletzt, gilt § 333
  Abs 1 nicht (Abs 3); er haftet bis zur Versicherungssumme der Haftpflichtversicherung.

## Verwendete Normen

RIS, geltende Fassung am 5. Dezember 2026, CC BY 4.0. Der Wortlaut steht in den importierten Modulen:
ASVG § 175 (`NOR40264390`), § 176 (`NOR40264349`), § 177 (`NOR40260727`), § 178 (`NOR40190891`),
§ 203 (`NOR40121022`), § 205 (`NOR12093698`), § 333 (`NOR12093871`).

## Nicht modelliert

* Beweislast und Unfallanzeige, Einordnung der Wegstücke durch das Gericht, Zeiten (Wege am Montag
  früh: Zeitlicher Zusammenhang), die übrigen Wege des § 175 Abs 2 (etwa Arztwege).
* Bemessungsgrundlage im Einzelnen (§§ 178 ff), Auszahlung der Rente, Integritätsabgeltung, Rückgriff
  des Trägers der Unfallversicherung gegen Dritte (etwa gegen einen Autofahrer, der Selma anfährt;
  Schadenersatz gegen Zweitschädiger bleibt nach RS0017545 möglich).
* Der Betrag der Höchstbeitragsgrundlage und Beträge der Unfallheilbehandlung.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Faelle.Wegunfall

open ASVG.Arbeitsunfall ASVG.Versehrtenrente ASVG.Dienstgeberhaftung

/-- Selma bringt Jonas (Aufsichtspflicht) zum Kindergarten, Weg Teil des Arbeitswegs: Arbeitsunfall
    nach § 175 Abs 2 Z 10. -/
theorem selma_kindergarten :
    wegGeschuetzt { stueck := .kinderbringen, aufsichtspflicht := true } = true := by
  decide

/-- Variante (a): Einkauf in der Gegenrichtung ist ein abtrennbares privates Wegstück. -/
theorem variante_einkauf :
    wegGeschuetzt { stueck := .eigenwirtschaftlich } = false := by
  decide

/-- Variante (c): Die Nichte begleitet Selma ohne Aufsichtspflicht. -/
theorem variante_nichte :
    wegGeschuetzt { stueck := .kinderbringen, aufsichtspflicht := false } = false := by
  decide

/-- Wohnung und Arbeitsstätte im selben Gebäude: kein Arbeitsweg (RS0084866). -/
theorem variante_wohnung_im_haus :
    wegGeschuetzt { stueck := .arbeitsweg, wohnungImArbeitsgebaeude := true } = false := by
  decide

/-- Variante (b): kurzer Halt am Kiosk im Vorübergehen. -/
theorem variante_kiosk :
    wegGeschuetzt { stueck := .geringfuegigeUnterbrechung } = true := by
  decide

/-- Verbotswidriges Fahren (Rot) ändert nichts: Selma bleibt geschützt (§ 175 Abs 6). -/
theorem variante_verbotswidrig :
    wegGeschuetzt { stueck := .kinderbringen, aufsichtspflicht := true, verbotswidrig := true }
      = true := by
  decide

/-- Variante (d): Homeoffice, Handlungstendenz ausschließlich dienstlich (Drucker) ja, Wäsche nein;
    Selma arbeitet in der eigenen Wohnung (Telearbeit im engeren Sinn). -/
theorem variante_homeoffice :
    telearbeitUnfall true true = true ∧ telearbeitUnfall true false = false ∧
    engerenSinn .eigeneWohnung false = true := by
  decide

/-- Rente: 30 Prozent über sechs Monate geben Anspruch, 720 000 Cent im Jahr, das ist 30/100 der
    Vollrente (2 400 000 Cent). -/
theorem selma_rente :
    anspruch false 30 6 = true ∧ jahresrente 3600000 30 = 720000 ∧
    vollrente 3600000 = 2400000 ∧ 720000 * 100 = 30 * 2400000 := by
  decide

/-- Variante: nur 15 Prozent Minderung: keine Rente. -/
theorem variante_rente_zu_gering : anspruch false 15 6 = false := by decide

/-- Variante: 30 Prozent, aber nur drei Monate: keine Rente (nicht über drei Monate hinaus). -/
theorem variante_rente_zu_kurz : anspruch false 30 3 = false := by decide

/-- Der Chef missachtet die Sicherheitsvorschrift grob fahrlässig: kein Ersatz des Körperschadens
    (auch kein Schmerzengeld). -/
theorem selma_chef_grob :
    ergebnis { schaden := .koerper, arbeitsunfallOderBK := true, schaediger := .dienstgeber,
               verschulden := .grob } 800000 0 0 = .keinErsatz := by
  decide

/-- Hätte der Chef vorsätzlich verursacht: Ersatz von 800 000 Cent Schaden abzüglich 200 000 Cent
    Leistungen der Unfallversicherung (Beispielwerte). -/
theorem selma_chef_vorsatz :
    ergebnis { schaden := .koerper, arbeitsunfallOderBK := true, schaediger := .dienstgeber,
               verschulden := .vorsatz } 800000 200000 0 = .ersatzNachAbzugUV 600000 := by
  decide

/-- Die Brille (300 Euro) ist Sachschaden: allgemeine Regeln. -/
theorem selma_brille :
    ergebnis { schaden := .sache, arbeitsunfallOderBK := true, schaediger := .dienstgeber,
               verschulden := .grob } 30000 0 0 = .allgemeineRegeln none := by
  decide

/-- Firmenwagen des Chefs (Verkehrsmittel mit erhöhter Haftpflicht, Versicherungssumme 70 000 000
    Cent als Beispiel), Chef grob fahrlässig: Haftung bis zur Versicherungssumme. -/
theorem selma_firmenwagen :
    ergebnis { schaden := .koerper, arbeitsunfallOderBK := true, schaediger := .dienstgeber,
               verschulden := .grob, verkehrsmittelErhoehteHaftpflicht := true } 800000 0 70000000
      = .allgemeineRegeln (some 70000000) := by
  decide

end AustrianLawLean.Faelle.Wegunfall
