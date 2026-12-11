import AustrianLawLean.Grundlagen.Lebensalter
import AustrianLawLean.GlBG.Tatbestaende
import AustrianLawLean.GlBG.Rechtsfolgen

/-!
# Praxisfall 18: Ausschlusskriterium „Vollendung des 55. Lebensjahres“ bei der Besetzung einer Vertragsarztstelle

Der OGH bestätigt, dass ein Ausschlusskriterium, nach dem die Bewerbung eines Arztes ab dem vollendeten 55. Lebensjahr nicht berücksichtigt wird, nach § 17 Abs 1 iVm § 20 Abs 3 GlBG eine Altersdiskriminierung ist, weil das bloße Abstellen auf das Alter ein untaugliches Mittel zur Zielerreichung ist. Das Modell kommt zum selben Ergebnis (verboten), und zwar nur mit der einen Wertung, die das Gericht trifft.

## Entscheidung

* **Gericht, Geschäftszahl, Datum:** OGH 6 Ob 246/10k, 18. 7. 2011 (Urteil, der Revision wird nicht Folge gegeben)
* **ECLI:** ECLI:AT:OGH0002:2011:0060OB00246.10K.0718.000
* **RIS-Dokumentnummer:** JJT_20110718_OGH0002_0060OB00246_10K0000_000
* **Angewandter Rechtssatz:** RS0127102 (zwei Entscheidungen: 6 Ob 246/10k, 1 Ob 195/14d; ECLI:AT:OGH0002:2011:RS0127102): „Ein Ausschlusskriterium, wonach eine Bewerbung nicht zu berücksichtigen sei, wenn der Bewerber das 55. Lebensjahr vollendet habe, stellt eine Altersdiskriminierung dar.“
* **Tragende Stellen (RIS-Volltext):** „Das bloße Abstellen auf das Alter stellt somit ein untaugliches Mittel zur obgenannten Zielerreichung dar.“ Und (im Absatz zum Vorabentscheidungsersuchen nach Art 6 der Richtlinie 2000/78): „Eine mögliche Rechtfertigung der Höchstaltersgrenze wird von der Beklagten damit nicht schlüssig dargelegt.“ Der OGH hält die Begründung des Berufungsgerichts für zutreffend (§ 510 Abs 3 zweiter Satz ZPO); das Berufungsgericht nennt die Altersausschlussklausel „nicht gerechtfertigt“ und das Ziel „finanzielles Gleichgewicht“ nicht nachvollziehbar. Die Revisionswerberin hatte geltend gemacht, die Altersgrenze verstoße nicht „gegen § 17 Abs 1 iVm § 20 Abs 3 und 4 GlBG in richtlinienkonformer Auslegung“.

## Sachverhalt

Der Kläger (Person A), geboren am 23. 12. 1951, ist Arzt für Allgemeinmedizin und seit 1. 1. 1993 Vertragsarzt der Beklagten (eines Sozialversicherungsträgers) mit unbefristetem Vertrag. Eine Vertragsarztstelle wurde für das Besetzungsdatum 1. 10. 2009 ausgeschrieben. Nach Punkt IV Z 1 lit d der Auswahlrichtlinie wird eine Bewerbung nicht berücksichtigt, wenn zum Besetzungszeitpunkt der Bewerber das 55. Lebensjahr vollendet hat (Ausnahme nur im Einvernehmen von Ärztekammer und Kasse). Der Kläger begehrte, der Beklagten diese Anwendung des Ausschlusskriteriums zu untersagen; das Berufungsgericht gab dem Hauptbegehren statt.

## Wertungen des Gerichts

* **Behandlung:** Die Ungleichbehandlung älterer Bewerber ist nach den Worten des Berufungsgerichts von der Beklagten „zugestanden“; der Kläger fällt nach dem Wortlaut der Richtlinie unter das Kriterium. Im Modell stehen `vergleichbar`, `wenigerGuenstig` und `aufGrundDesMerkmals` auf `ja` (nicht je ausdrücklich gewertet).
* **Zusammenhang mit einem Arbeitsverhältnis:** Das Gericht wendet § 17 Abs 1 GlBG an und erörtert nicht, ob die Bewerbung um eine Vertragsarztstelle „im Zusammenhang mit einem Arbeitsverhältnis“ steht. Im Modell ist `zusammenhang := .ja` die **Annahme des Gerichts**, nicht dessen Wertung.
* **Rechtfertigung (§ 20 Abs 3):** Das Mittel (bloßes Abstellen auf das Alter) ist zur Zielerreichung ungeeignet; damit ist die Voraussetzung „Mittel angemessen und erforderlich“ verneint (`mittelErforderlich := .nein`). Zum Ziel äußern sich beide Instanzen: Das Berufungsgericht hält das Ziel „finanzielles Gleichgewicht“ für nicht nachvollziehbar, der OGH sieht für einen Schutz vor unrentablen Investitionen keine öffentlichen Interessen erkennbar und den Zusammenhang zwischen Altersgrenze und Ziel durch kein Tatsachensubstrat belegt. Ob ein legitimes Ziel vorliegt und die Ungleichbehandlung objektiv und angemessen ist, hat der OGH nicht als eigene Wertung im Sinn der Stufen des Modells getroffen, sondern die Rechtfertigung insgesamt als nicht schlüssig dargelegt und das Mittel als ungeeignet bezeichnet; beide Stufen bleiben im Modell `offen` (die Äußerungen zum Ziel sind Begründungselemente, keine abgegrenzte Wertung der Stufe). Das Ergebnis folgt trotzdem, weil `nein` die Verbindung der drei Voraussetzungen entscheidet.

## Ergebnis

Spruch: Der Revision wird nicht Folge gegeben; es bleibt bei der Stattgebung des Unterlassungsbegehrens. Das Modell kommt zum selben Ergebnis für den Tatbestand: `verboten`, unmittelbare Diskriminierung wegen des Alters bei der Begründung (`tatbestand_wie_entschieden`). **Übereinstimmend** (für den Tatbestand; der Unterlassungsanspruch ist nicht modelliert).

## Verwendete Module

* `AustrianLawLean.GlBG.Tatbestaende`: `Sachverhalt`, `pruefe`, `Ausnahme.alter`
* `AustrianLawLean.GlBG.Rechtsfolgen`: `beweislast`
* `AustrianLawLean.Grundlagen.Lebensalter`: `vollendetAmAnfang`, `vollendetNachAblauf`

## Nicht nachgerechnet

* Der Unterlassungsanspruch und die Wiederholungsgefahr (das Modell kennt nur Ersatzansprüche und die Beweislast).
* Ob der Beklagten die Rechtfertigung obliegt: Das Berufungsgericht verweist darauf (§ 26 Abs 12 Satz 2 GlBG); im Modell `Rechtsfolgen.beweislast` mit glaubhaft gemachter Diskriminierung und misslungenem Beweis der Beklagten (`beweislast_wie_entschieden`).
* Die Frage, ob ein Vertragsarzt in einem Arbeitsverhältnis steht (siehe oben, Annahme), die Charta der Grundrechte der Europäischen Union und die Richtlinie 2000/78/EG (das Gericht legt sie richtlinienkonform aus), die zeitliche Anwendbarkeit.
* Die Berechnung des Alters an der Grenze (Vollendung mit Beginn oder mit Ablauf des Geburtstags): Der Kläger hat die Grenze mehr als zwei Jahre vor dem Besetzungsdatum überschritten, beide Lesarten ergeben dasselbe (`ausschlusskriterium_erfuellt`).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Praxisfaelle.GlBGAlter55

open AustrianLawLean.GlBG.Tatbestaende
open AustrianLawLean.GlBG.Rechtsfolgen (beweislast Ausgang)

/-- Der Kläger ist am 23. 12. 1951 geboren. -/
def geboren : Grundlagen.Datum := ⟨1951, 12, 23⟩

/-- Das Besetzungsdatum der Vertragsarztstelle: 1. 10. 2009. -/
def besetzung : Grundlagen.Datum := ⟨2009, 10, 1⟩

/-- Der Sachverhalt, wie ihn das Gericht gewertet hat: unmittelbare Diskriminierung wegen des Alters bei der Begründung; die Rechtfertigung scheitert am untauglichen Mittel. -/
def sachverhalt : Sachverhalt :=
  { merkmal := .alter, bereich := .begruendung, form := .unmittelbar, zusammenhang := .ja,
    vergleichbar := .ja, wenigerGuenstig := .ja, aufGrundDesMerkmals := .ja,
    ausnahme := .alter .offen .offen .nein }

/-- **Frage:** Trifft das Ausschlusskriterium „Vollendung des 55. Lebensjahres“ den Kläger (geboren 23. 12. 1951) beim Besetzungsdatum 1. 10. 2009? **Antwort:** Ja, nach beiden Lesarten der Vollendung (mit Beginn oder mit Ablauf des 55. Geburtstags, `Grundlagen.Lebensalter`): Der 55. Geburtstag war der 23. 12. 2006, mehr als zwei Jahre vor dem Besetzungsdatum; ein Tag vor dem Geburtstag wäre es noch nicht vollendet (Gegenstück, nicht Teil der Entscheidung). -/
theorem ausschlusskriterium_erfuellt :
    Grundlagen.Datum.vollendetAmAnfang geboren besetzung 55 = true ∧ Grundlagen.Datum.vollendetNachAblauf geboren besetzung 55 = true ∧
    Grundlagen.Datum.vollendetAmAnfang geboren ⟨2006, 12, 22⟩ 55 = false := by
  decide

/-- **Frage:** Ist die Anwendung des Ausschlusskriteriums auf den Kläger nach dem Modell eine verbotene unmittelbare Diskriminierung wegen des Alters, wenn das Mittel zur Zielerreichung ungeeignet ist? **Antwort:** Ja, die Prüfung ergibt `verboten`, so wie der OGH (6 Ob 246/10k) und der Rechtssatz RS0127102 es sehen; ob das Ziel legitim und die Ungleichbehandlung objektiv angemessen ist, bleibt offen, entscheidet aber nichts, weil die dritte Voraussetzung verneint ist. -/
theorem tatbestand_wie_entschieden : pruefe sachverhalt = .verboten .unmittelbar := by
  decide

/-- **Frage:** Wäre das Ergebnis dasselbe, wenn nichts über die Eignung des Mittels feststünde? **Antwort:** Nein, dann bleibt die Rechtfertigung offen (Gegenstück, vom Gericht nicht entschieden: es hängt an der Wertung der Eignung). -/
theorem gegenstueck_ohne_wertung_der_eignung :
    pruefe { sachverhalt with ausnahme := .alter .offen .offen .offen } = .offen .rechtfertigung := by
  decide

/-- **Frage:** Ist die Diskriminierung nach der Beweislastregel festgestellt, wenn der Kläger sie glaubhaft macht und der Beklagten der Beweis einer Rechtfertigung nicht gelingt? **Antwort:** Ja, die Regel ergibt `festgestellt` (so das Berufungsgericht mit Verweis auf § 26 Abs 12 Satz 2 GlBG; die Wertungen der Glaubhaftmachung und des misslungenen Beweises sind die der Entscheidung, nicht eigens festgestellte Parameter). -/
theorem beweislast_wie_entschieden : beweislast .ja .nein = Ausgang.festgestellt := by
  decide

end AustrianLawLean.Praxisfaelle.GlBGAlter55
