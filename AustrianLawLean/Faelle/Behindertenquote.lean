import AustrianLawLean.BEinstG.Beschaeftigungspflicht
import AustrianLawLean.BEinstG.Kuendigung
import AustrianLawLean.BEinstG.Diskriminierung
import AustrianLawLean.AngG.Arbeitsvertrag
import AustrianLawLean.EStG.Belastung

/-!
# Fall 2.12: Die Metallbau Hofer GmbH und ihre Behindertenquote

## Sachverhalt

Die Metallbau Hofer GmbH beschäftigt im Dezember 2026 im Bundesgebiet 130 Dienstnehmer, darunter drei
behinderte Personen mit einem Grad der Behinderung von mindestens 50 vH, alle österreichische
Staatsbürger und nach dem Kollektivvertrag entlohnt: Sepp Aigner (52 Jahre, Grad 60 vH, seit sechs
Jahren im Betrieb, Angestellter), Maria Bauer (53 Jahre, Grad 70 vH) und Cem Yilmaz (30 Jahre, Grad
80 vH, überwiegend auf den Rollstuhl angewiesen). Dazu kommt der Lehrling Dora Lang (17 Jahre, Grad
50 vH, ebenfalls nach dem Kollektivvertrag entlohnt); Lehrlinge zählen nach § 4 Abs 1 lit a BEinstG nicht
zu den 130 Dienstnehmern.

Muss die Firma eine Ausgleichstaxe zahlen? Und was, wenn Cem und Dora gar nicht im Betrieb wären?
Dann soll Aigner wegen einer Umstrukturierung gekündigt werden: Was braucht die Firma dazu, und gilt
für ihn der Kündigungsschutz des Betriebsrats? Evi Gruber, seit zehn Monaten im Betrieb, Grad der
Behinderung 30 vH wegen einer dauerhaften Gelenkserkrankung (also nicht begünstigt), erhält am
2. Dezember 2026 (Tag 0) die Kündigung und meint, sie sei wegen ihrer Behinderung gekündigt worden.
Sie beantragt am Tag 10 die Schlichtung beim Sozialministeriumservice, die Bestätigung, dass keine
Einigung erzielt wurde, wird ihr am Tag 35 (6. Jänner 2027) zugestellt. Bis wann kann sie klagen?
Und was ändert sich, wenn ihr Kollege Franz Moser nach einem Arbeitsunfall im dritten Dienstmonat als
begünstigter Behinderter festgestellt wird und gekündigt werden soll?

## Was der Fall zeigt

Das Behinderteneinstellungsgesetz hat drei Teile, die hier zusammenkommen: die Beschäftigungspflicht
(§§ 1 bis 5, 9 BEinstG), den Kündigungsschutz (§ 8) und das Diskriminierungsverbot (§§ 7b ff).

* **Quote übererfüllt (`quote_uebererfuellt`):** Von 130 Dienstnehmern werden die drei begünstigten
  nicht eingerechnet (§ 4 Abs 3): (130 − 3) / 25 ergibt die Pflichtzahl 5. Der Lehrling Dora gehört nicht
  zu den 130 und wird nicht abgezogen. Aigner zählt einfach (mit 52 Jahren nur bei mindestens 70 vH
  doppelt), Bauer doppelt (über 50 Jahre und 70 vH), Cem doppelt (Rollstuhl) und Dora doppelt (unter
  19 Jahren, auch als begünstigter Lehrling nach § 5 Abs 1 mit § 2 Abs 3 anzurechnen): zusammen 7 für 5.
  Keine Ausgleichstaxe.
* **Ohne Cem und Dora (`variante_ohne_cem_und_dora`):** Es bleiben 129 Dienstnehmer, zwei begünstigte, die
  Pflichtzahl ist (129 − 2) / 25 = 5, angerechnet werden 3, es fehlen 2 Personen. Für 2026 sind das
  mit 485 Euro (Stufe 100 bis 399 Dienstnehmer) 970 Euro im Monat, über zwölf Monate 11 640 Euro.
  Für das Kalenderjahr 2027 gilt die Verordnung BGBl. II Nr. 360/2026 (kundgemacht am 4. Dezember 2026):
  501 Euro je Person und Monat, also 1 002 Euro im Monat und 12 024 Euro über zwölf Monate. Für 2028
  steht noch kein Betrag; das Modell rechnet nichts hoch (`none`).
* **Aigner ist geschützt (`aigner_kuendigung`):** Er ist seit mehr als vier Jahren im Betrieb (das
  Dienstverhältnis wurde nach 2010 begründet, sonst gälten nur sechs Monate, § 27 Abs 8), begünstigt und
  kein Betriebsratsmitglied, § 8 Abs 2 bis 4 gelten. Ohne vorherige Zustimmung des
  Behindertenausschusses ist die Kündigung rechtsunwirksam; § 105 ArbVG gilt für ihn nicht (§ 8 Abs 5).
  Die gesetzliche Kündigungsfrist von drei Monaten (§ 20 AngG) liegt über den vier Wochen des § 8 Abs 1.
* **Evi ist kein Fall für § 8, aber für § 7b (`evi_diskriminierung`):** Mit 30 vH ist Evi nicht begünstigt,
  außerdem ist sie noch keine vier Jahre im Betrieb: Es gibt keinen Zustimmungsvorbehalt. Das
  Diskriminierungsverbot gilt aber auch ohne festgestellten Grad (§ 7b Abs 4). Sie kann die Kündigung
  nach § 7f anfechten, muss aber binnen 14 Tagen das Schlichtungsverfahren einleiten (OGH RS0126582;
  hier am Tag 10, rechtzeitig) und kann nach der Bestätigung noch 14 Tage klagen, das ist bis Tag 49
  (20. Jänner 2027). Am Tag 50 wäre es zu spät; eine Einleitung erst am Tag 15 hätte alles verfristet.
  § 105 ArbVG bleibt daneben anwendbar (Fall 2.4).
* **Franz und der Arbeitsunfall (`franz_arbeitsunfall`):** Im dritten Dienstmonat festgestellt, wäre er
  ohne Arbeitsunfall noch nicht geschützt (Feststellung in den ersten sechs Monaten löst den Schutz
  nicht aus); als Folge eines Arbeitsunfalls ist er geschützt, aber die Zustimmung zur Kündigung ist dann
  nicht zu erteilen (§ 8 Abs 2 Satz 3).
* **Steuer und Begünstigung (`steuer_und_beguenstigung`):** Das Steuerrecht kennt den Freibetrag für
  Behinderte schon ab 25 vH (Evi: 124 Euro), das BEinstG die Begünstigung erst ab 50 vH (Aigner mit
  60 vH: 486 Euro Freibetrag).

## Verwendete Normen

RIS, geltende Fassung am 5. Dezember 2026, CC BY 4.0. Der Wortlaut steht in den importierten Modulen:
BEinstG § 1 (`NOR12116769`), § 2 (`NOR40149374`), § 4 (`NOR40066768`), § 5 (`NOR12096100`), § 9
(`NOR40124735`), § 3 (`NOR40066767`), § 7b (`NOR40151328`), § 7f (`NOR40151330`), § 7k (`NOR40157306`), § 8
(`NOR40232282`); Verordnung BGBl. II Nr. 280/2025 (`NOR40273186`, Ausgleichstaxe 2026); Verordnung
BGBl. II Nr. 360/2026 (Ausgleichstaxe 2027, Wortlaut im Modul `BEinstG.Beschaeftigungspflicht`); AngG § 20;
EStG § 35.

## Nicht modelliert

* Ob Evi tatsächlich wegen ihrer Behinderung gekündigt wurde (Glaubhaftmachung und Beweislast,
  § 7p), die Höhe der Entschädigung (§ 7f Abs 1, § 7j), die Sozialwidrigkeit nach § 105 ArbVG.
* Die Entscheidung des Behindertenausschusses über Aigners Kündigung (Zumutbarkeit, § 8 Abs 3 und 4),
  die Anhörung von Betriebsrat und Behindertenvertrauensperson (§ 12 Abs 1).
* Der Nachweis der Begünstigung durch Bescheid (§ 14), die Meldung (§ 16), die Vorschreibung der
  Ausgleichstaxe mit Bescheid und ihre Fälligkeit (§ 9 Abs 1, 3 bis 5), Prämien (§ 9a).
* Die Kündigung des Franz Moser in der Sache (der Fall zeigt nur den Zustimmungsausschluss).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Faelle.Behindertenquote

open BEinstG BEinstG.Beschaeftigungspflicht

/-- Sepp Aigner: 52 Jahre, Grad 60 vH. -/
def aigner : Beschaeftigter := { grad := 60, alter := 52 }

/-- Maria Bauer: 53 Jahre, Grad 70 vH. -/
def bauer : Beschaeftigter := { grad := 70, alter := 53 }

/-- Cem Yilmaz: 30 Jahre, Grad 80 vH, Rollstuhl. -/
def cem : Beschaeftigter := { grad := 80, alter := 30, rollstuhl := true }

/-- Dora Lang: 17 Jahre, Grad 50 vH, Lehrling (§ 2 Abs 3, nach § 4 Abs 1 lit a kein Dienstnehmer im Sinn
    der Pflichtzahl). -/
def dora : Beschaeftigter :=
  { grad := 50, alter := 17, ausbildung := true, ausbildungAbs3 := true, lehrling := true }

/-- Die Firma mit allen vieren: 130 Dienstnehmer ohne den Lehrling. -/
def firma : Betrieb := ⟨130, [aigner, bauer, cem, dora]⟩

/-- Die Firma ohne Cem und Dora: 129 Dienstnehmer (130 ohne Cem). -/
def firmaOhneCemUndDora : Betrieb := ⟨129, [aigner, bauer]⟩

/-- Teil 1: Von den 130 werden die drei begünstigten Dienstnehmer nicht eingerechnet (Dora ist nicht in
    den 130), Pflichtzahl 5. Angerechnet werden 1 + 2 + 2 + 2 = 7, es fehlt niemand, die Taxe 2026 ist 0. -/
theorem quote_uebererfuellt :
    aigner.beguenstigt = true ∧ bauer.beguenstigt = true ∧ cem.beguenstigt = true ∧
    dora.beguenstigt = true ∧
    aigner.anrechnung = 1 ∧ bauer.anrechnung = 2 ∧ cem.anrechnung = 2 ∧ dora.anrechnung = 2 ∧
    firma.pflichtzahl = 5 ∧ angerechnet firma.behinderte = 7 ∧ firma.fehlend = 0 ∧
    firma.stufe = .von100 ∧ taxeMonatCent 2026 firma = some 0 := by
  decide

/-- Teil 2: Ohne Cem und Dora: Pflichtzahl (129 − 2) / 25 = 5, angerechnet 3, es fehlen 2, Stufe 100
    bis 399, 2026 je 485 Euro: 970 Euro (97 000 Cent) im Monat, 11 640 Euro (1 164 000 Cent) im Jahr.
    Für 2027 je 501 Euro: 1 002 Euro (100 200 Cent) im Monat, 12 024 Euro (1 202 400 Cent) im Jahr; für
    2028 gibt das Modell keine Zahl. -/
theorem variante_ohne_cem_und_dora :
    firmaOhneCemUndDora.pflichtzahl = 5 ∧ angerechnet firmaOhneCemUndDora.behinderte = 3 ∧
    firmaOhneCemUndDora.fehlend = 2 ∧
    taxeMonatCent 2026 firmaOhneCemUndDora = some 97000 ∧
    taxeMonate 2026 (List.replicate 12 firmaOhneCemUndDora) = some 1164000 ∧
    taxeMonatCent 2027 firmaOhneCemUndDora = some 100200 ∧
    taxeMonate 2027 (List.replicate 12 firmaOhneCemUndDora) = some 1202400 ∧
    taxeMonatCent 2028 firmaOhneCemUndDora = none := by
  decide

/-- Aigners Dienstverhältnis: 72 Monate, begünstigt, schon vor Dienstbeginn festgestellt. -/
def aignerDv : Kuendigung.Dienstverhaeltnis :=
  { dauerMonate := 72, beguenstigt := true, feststellung := .vorDienstbeginn }

/-- Teil 3: Aigner ist seit mehr als vier Jahren im Betrieb: Der Schutz gilt. Ohne Zustimmung ist die
    Kündigung rechtsunwirksam, mit vorheriger Zustimmung liegt sie vor; § 105 ArbVG gilt nicht. Die
    gesetzliche Frist des Arbeitgebers (6 volle Dienstjahre: 3 Monate) liegt über den vier Wochen. -/
theorem aigner_kuendigung :
    aignerDv.schutz = true ∧
    Kuendigung.wirkung aignerDv .keine false = .rechtsunwirksam ∧
    Kuendigung.wirkung aignerDv .vorher false = .zustimmungLiegtVor ∧
    Kuendigung.arbVG105Anwendbar aignerDv = false ∧
    AngG.Arbeitsvertrag.gesetzlicheAgFrist .angestellter 6 = .monate 3 ∧
    Kuendigung.fristBeiBegruenstigten (AngG.Arbeitsvertrag.gesetzlicheAgFrist .angestellter 6)
      = .monate 3 := by
  decide

/-- Evis Dienstverhältnis: zehn Monate, nicht begünstigt (30 vH). -/
def eviDv : Kuendigung.Dienstverhaeltnis := { dauerMonate := 10, beguenstigt := false }

/-- Evis Verlauf: Zugang am Tag 0, Schlichtung am Tag 10, Bestätigung am Tag 35. -/
def eviVerlauf : Diskriminierung.Verlauf := { einleitung := some 10, bestaetigung := some 35 }

/-- Teil 4: Evi ist mit 30 vH nicht begünstigt, hat aber eine Behinderung nach § 3 (voraussichtlich
    mehr als sechs Monate) und ist durch § 7b geschützt. Ihre Kündigung ist nach § 7f anfechtbar
    (kein Zustimmungsverfahren), § 105 ArbVG bleibt anwendbar. Die Klage ist von Tag 35 bis Tag 49
    zulässig, am Tag 50 verfristet; bei Einleitung erst am Tag 15 wäre sie verfristet. -/
theorem evi_diskriminierung :
    ({ grad := 30, alter := 40 } : Beschaeftigter).beguenstigt = false ∧
    Diskriminierung.geschuetzt (Diskriminierung.behinderung 24 true) false = true ∧
    eviDv.schutz = false ∧
    Diskriminierung.weg .kuendigung true eviDv = .anfechtung ∧
    Kuendigung.arbVG105Anwendbar eviDv = true ∧
    Diskriminierung.klageStatus eviVerlauf 20 = .bestaetigungAbwarten ∧
    Diskriminierung.klageStatus eviVerlauf 35 = .zulaessig ∧
    Diskriminierung.klageStatus eviVerlauf 49 = .zulaessig ∧
    Diskriminierung.klageStatus eviVerlauf 50 = .verfristet ∧
    Diskriminierung.klageStatus { eviVerlauf with einleitung := some 15 } 40 = .verfristet := by
  decide

/-- Teil 5: Franz Moser, drei Monate im Dienst, im dritten Monat als begünstigt festgestellt: Ohne
    Arbeitsunfall kein Schutz (Feststellung in den ersten sechs Monaten); als Folge eines
    Arbeitsunfalls Schutz, aber die Zustimmung ist ausgeschlossen. -/
theorem franz_arbeitsunfall :
    let franz : Kuendigung.Dienstverhaeltnis :=
      { dauerMonate := 3, beguenstigt := true, feststellung := .imDienstverhaeltnis 2 }
    franz.schutz = false ∧
    Kuendigung.wirkung franz .keine false = .keinBesondererSchutz ∧
    ({ franz with arbeitsunfall := true } : Kuendigung.Dienstverhaeltnis).schutz = true ∧
    Kuendigung.wirkung { franz with arbeitsunfall := true } .vorher false
      = .zustimmungAusgeschlossen := by
  decide

/-- Teil 6: Der Freibetrag für Behinderte (§ 35 EStG) beginnt bei 25 vH, die Begünstigung nach § 2
    BEinstG erst bei 50 vH: Es gibt einen Grad mit Freibetrag, aber ohne Begünstigung. Aigners Freibetrag
    (60 vH) beträgt 486 Euro, Evis (30 vH) 124 Euro. -/
theorem steuer_und_beguenstigung :
    EStG.Belastung.freibetragEuro aigner.grad = 486 ∧
    EStG.Belastung.freibetragEuro 30 = 124 ∧
    (∃ g, 0 < EStG.Belastung.freibetragEuro g ∧
      ({ grad := g, alter := 40 } : Beschaeftigter).beguenstigt = false) := by
  refine ⟨by decide, by decide, 30, by decide, by decide⟩

end AustrianLawLean.Faelle.Behindertenquote
