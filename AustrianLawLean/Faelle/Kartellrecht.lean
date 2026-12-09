import AustrianLawLean.KartG.Marktbeherrschung
import AustrianLawLean.KartG.Zusammenschluss
import AustrianLawLean.KartG.Anmeldeschwellen
import AustrianLawLean.KartG.Pruefverfahren
import AustrianLawLean.KartG.Geldbusse
import AustrianLawLean.WettbG.Anmeldegebuehr

/-!
# Fall: Der Brauereikauf und das Durchführungsverbot

**Fiktiver Fall.** Alle Unternehmen, Personen und Zahlen sind frei erfunden; die Rechenregeln stammen aus den Modulen von AP 143. Keine Rechtsauskunft.

## Sachverhalt

Die „Alpenbräu AG“ (erfunden), ein Konzern mit 280 Millionen Euro Umsatz weltweit und 120 Millionen Euro im Inland im letzten Geschäftsjahr, hat einen Marktanteil von 35 % am relevanten Markt für Bier in der Region.
Am Dienstag, 5. Jänner 2027, erwirbt sie 60 % der Anteile an der „Tälerbräu GmbH“ (erfunden, bisher ohne Beteiligung der Alpenbräu), die 31 Millionen Euro Umsatz weltweit und 8 Millionen Euro im Inland erzielt. Die Anmeldung
langt am 5. Jänner 2027 bei der Bundeswettbewerbsbehörde ein, die Pauschalgebühr wird am Freitag, 8. Jänner 2027, entrichtet. Am Mittwoch, 20. Jänner 2027, begehrt die Alpenbräu die Verlängerung der Antragsfrist auf sechs Wochen.
Am Montag, 1. Februar 2027, übernimmt die Alpenbräu die Brauerei schon tatsächlich und stellt den Betrieb um. Ihr Gesamtumsatz im Vorjahr betrug 280 Millionen Euro.

Ist der Erwerb ein anmeldebedürftiger Zusammenschluss? Wie lange gilt das Durchführungsverbot? Wie hoch kann die Geldbuße für die vorzeitige Übernahme höchstens sein (bei einer Entscheidung im Jahr 2027)? Und wie wäre es, wenn das Zielunternehmen kleiner wäre, oder die
Amtsparteien die Prüfung beantragen?

## Was der Fall zeigt

* **Zusammenschluss (`erwerb_zusammenschluss`):** Der Erwerb von 60 % der Anteile an einer Gesellschaft, die Unternehmer ist, erfüllt zwei Tatbestände des § 7 Abs 1 Z 3 KartG: die 25-%-Schwelle und die 50-%-Schwelle.
* **Marktstellung (`alpenbraeu_vermutung`):** Mit 35 % Marktanteil liegt die Vermutung des § 4 Abs 2 Z 1 KartG vor: Die Alpenbräu trägt die Beweislast, dass sie nicht marktbeherrschend ist.
* **Anmeldepflicht (`anmeldung_pflicht`):** Die Umsätze erreichen alle Schwellen des § 9 Abs 1 KartG (311 Millionen weltweit, 128 Millionen im Inland, beide Unternehmen über 1 Million im Inland und über 5 Millionen weltweit). Die Ausnahme des
  Abs 2 greift nicht, weil beide Unternehmen im Inland mehr als 5 Millionen Euro haben. Wäre die Tälerbräu kleiner (25 Millionen weltweit, 4 Millionen im Inland), bestünde keine Anmeldepflicht (`anmeldung_kleineres_ziel`).
* **Frist (`pruefungsfrist_fall`):** Die Frist von vier Wochen beginnt erst mit der Vergebührung am 8. Jänner (nicht mit dem Einlangen am 5. Jänner) und endet am Freitag, 5. Februar 2027; auf das Begehren am 20. Jänner verlängert sie sich auf sechs Wochen, bis
  Freitag, 19. Februar 2027.
* **Durchführungsverbot (`durchfuehrung_fall`):** Am 1. Februar 2027 war die Durchführung verboten (Frist läuft). Frei ist sie erst am 20. Februar 2027 (Samstag; erster Tag nach Fristende), wenn kein Prüfungsantrag gestellt wird.
* **Geldbuße (`geldbusse_fall`):** Der Verstoß gegen das Durchführungsverbot ist nach § 29 Abs 1 Z 1 lit a KartG mit höchstens 10 % des Gesamtumsatzes des vorausgegangenen Geschäftsjahrs bedroht: 28 Millionen Euro, wenn das Kartellgericht noch 2027 entscheidet (maßgeblich ist das Geschäftsjahr vor der Entscheidung, OGH RS0134925; entscheidet es später, zählt der Umsatz des davor liegenden Jahres). Der Rahmen gilt auch bei bloßer
  Fahrlässigkeit; ohne Verschulden gibt es keine Geldbuße. Falsche Angaben in der Anmeldung selbst wären nur mit 1 % bedroht, 2,8 Millionen Euro.
* **Wenn die Amtsparteien die Prüfung beantragen (`pruefung_fall`):** Verstärkt der Zusammenschluss die marktbeherrschende Stellung und greift kein Rechtfertigungsgrund des § 12 Abs 2, ist er zu untersagen; mit Auflagen (etwa Verkauf einer Braustätte) wird er nicht
  untersagt, aber die Durchführung ist nur mit den Auflagen erlaubt.

## Verwendete Normen

RIS, geltende Fassung am 9. Dezember 2026, CC BY 4.0. Der Wortlaut steht in den importierten Modulen: KartG §§ 4, 7, 9, 11, 12, 14, 17, 22, 29 (`KartG.Marktbeherrschung`, `KartG.Zusammenschluss`, `KartG.Anmeldeschwellen`, `KartG.Pruefverfahren`,
`KartG.Geldbusse`); WettbG § 10a (`WettbG.Anmeldegebuehr`). Rechtsprechung steht in den Modulen (zu § 9 Abs 4 OGH RS0135347, zur Antragsfrist RS0121876, zum Geldbußenrahmen RS0134925).

## Nicht modelliert

* Die Entscheidung des Kartellgerichts über Untersagung oder Auflagen im Einzelnen (Prognose), die Bemessung der Geldbuße im Einzelfall (§ 30 KartG), der Nachweis, dass die Alpenbräu nicht marktbeherrschend ist, die Verjährung (§ 33 KartG), die Rechtsfolgen für
  den Kaufvertrag (§ 17 Abs 3 KartG: unwirksam, soweit er dem Durchführungsverbot widerspricht), die Auswirkungen auf die Kunden.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Faelle.Kartellrecht

open KartG
open AVG.Fristen (tagNr)
open KartG.Anmeldeschwellen (millionen)

/-- Die Alpenbräu: Umsatz weltweit 280 Millionen, Inland 120 Millionen. -/
def alpenbraeu : Anmeldeschwellen.Beteiligter := ⟨millionen 280, millionen 120, .keine⟩

/-- Die Tälerbräu: Umsatz weltweit 31 Millionen, Inland 8 Millionen. -/
def taelerbraeu : Anmeldeschwellen.Beteiligter := ⟨millionen 31, millionen 8, .keine⟩

/-- Der Erwerb von 60 % ohne Vorbeteiligung ist ein Zusammenschluss nach § 7 Abs 1 Z 3 KartG (beide Schwellen). -/
theorem erwerb_zusammenschluss :
    Zusammenschluss.tatbestaende { beteiligungVorher := 0, beteiligungNachher := 600 } = [.anteile25, .anteile50] ∧
    Zusammenschluss.istZusammenschluss { beteiligungVorher := 0, beteiligungNachher := 600 } = true := by
  decide

/-- Mit 35 % Marktanteil trifft die Alpenbräu die Beweislast, nicht marktbeherrschend zu sein (§ 4 Abs 2 Z 1 KartG). -/
theorem alpenbraeu_vermutung :
    Marktbeherrschung.vermutung ⟨350, 6, true, 750⟩ = [.z1] ∧
    Marktbeherrschung.beurteile ⟨350, 6, true, 750⟩ false .nichtErwiesen = .marktbeherrschend := by
  decide

/-- Anmeldepflicht nach § 9 Abs 1 KartG: Die Schwellen sind erreicht, die Ausnahme des Abs 2 greift nicht (zwei Unternehmen mit mehr als 5 Millionen im Inland). -/
theorem anmeldung_pflicht :
    Anmeldeschwellen.anmeldepflicht true .keiner [alpenbraeu, taelerbraeu] 0 false = .umsatzschwellen ∧
    Anmeldeschwellen.abs2Ausnahme .keiner [alpenbraeu, taelerbraeu] = false := by
  decide

/-- Wäre die Tälerbräu kleiner (25 Millionen weltweit, 4 Millionen im Inland), greift die Ausnahme des § 9 Abs 2 KartG: keine Anmeldepflicht (ohne Gegenleistung über 200 Millionen Euro). -/
theorem anmeldung_kleineres_ziel :
    Anmeldeschwellen.anmeldepflicht true .keiner [alpenbraeu, ⟨millionen 25, millionen 4, .keine⟩] (millionen 100) true = .keine := by
  decide

/-- Die Frist des § 11 Abs 1 KartG: Einlangen 5. Jänner 2027, Vergebührung 8. Jänner 2027: Beginn am 8. Jänner, vier Wochen bis Freitag, 5. Februar 2027; mit dem Begehren am 20. Jänner sechs Wochen bis Freitag, 19. Februar 2027. -/
theorem pruefungsfrist_fall :
    WettbG.Anmeldegebuehr.fristbeginn (tagNr 2027 1 5) (some (tagNr 2027 1 8)) = some (tagNr 2027 1 8) ∧
    Pruefverfahren.pruefungsfristEnde ⟨tagNr 2027 1 5, some (tagNr 2027 1 8), none, false, none, none⟩ = some (tagNr 2027 2 5) ∧
    Pruefverfahren.pruefungsfristEnde ⟨tagNr 2027 1 5, some (tagNr 2027 1 8), some (tagNr 2027 1 20), false, none, none⟩ = some (tagNr 2027 2 19) := by
  decide

/-- Durchführung am Montag, 1. Februar 2027: verboten; am Samstag, 20. Februar 2027 frei (ohne Prüfungsantrag), am 19. Februar 2027 (letzter Tag) noch nicht. -/
theorem durchfuehrung_fall :
    Pruefverfahren.durchfuehrung true ⟨tagNr 2027 2 1, some (tagNr 2027 2 19), false, false, none, false, false⟩ = .verboten ∧
    Pruefverfahren.durchfuehrung true ⟨tagNr 2027 2 19, some (tagNr 2027 2 19), false, false, none, false, false⟩ = .verboten ∧
    Pruefverfahren.durchfuehrung true ⟨tagNr 2027 2 20, some (tagNr 2027 2 19), false, false, none, false, false⟩ = .frei := by
  decide

/-- Geldbuße: Höchstens 28 Millionen Euro (10 % von 280 Millionen) für den Verstoß gegen das Durchführungsverbot, höchstens 2,8 Millionen Euro für falsche Angaben in der Anmeldung; ohne Verschulden gar keine. -/
theorem geldbusse_fall :
    Geldbusse.hoechstbetragCent .durchfuehrungsverbot (millionen 280) = millionen 28 ∧
    Geldbusse.pruefe .durchfuehrungsverbot .fahrlaessig (millionen 280) (millionen 28) = .imRahmen ∧
    Geldbusse.pruefe .durchfuehrungsverbot .fahrlaessig (millionen 280) (millionen 28 + 1) = .ueberHoechstbetrag ∧
    Geldbusse.pruefe .durchfuehrungsverbot .keines (millionen 280) (millionen 1) = .unzulaessig ∧
    Geldbusse.hoechstbetragCent .unrichtigeAnmeldung (millionen 280) = 280000000 := by
  decide

/-- Wenn die Amtsparteien die Prüfung beantragen: Die marktbeherrschende Stellung wird verstärkt, kein Rechtfertigungsgrund: Untersagung; mit Auflagen nicht untersagt; nach Rechtskraft darf der Zusammenschluss dann nur mit den Auflagen durchgeführt werden. -/
theorem pruefung_fall :
    Pruefverfahren.entscheide ⟨true, true, false, false, false, false, false, false⟩ = .untersagung ∧
    Pruefverfahren.entscheide ⟨true, true, false, false, false, false, false, true⟩ = .nichtUntersagtMitAuflagen ∧
    Pruefverfahren.durchfuehrung true ⟨tagNr 2027 6 1, some (tagNr 2027 2 19), false, true, some .nichtUntersagtMitAuflagen, true, false⟩ = .nurMitAuflagen := by
  decide

end AustrianLawLean.Faelle.Kartellrecht
