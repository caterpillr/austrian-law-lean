import AustrianLawLean.MRG.Kuendigung

/-!
# Praxisfall 9: Aufkündigung wegen Mietzinsrückstands ohne Mahnung

Der OGH weist eine Aufkündigung nach § 30 Abs 2 Z 1 MRG ab, weil die Vermieterin die vorausgegangene Mahnung nicht behauptet hat; das Modell kommt zum selben Ergebnis.

## Entscheidung

* **Gericht, Geschäftszahl, Datum:** OGH 1 Ob 156/15w, 27. 8. 2015 (Beschluss, Zurückweisung der außerordentlichen Revision)
* **ECLI:** ECLI:AT:OGH0002:2015:0010OB00156.15W.0827.000
* **RIS-Dokumentnummer:** JJT_20150827_OGH0002_0010OB00156_15W0000_000
* **Angewandte Rechtssätze:** RS0070232 (neun Entscheidungen, darunter 1 Ob 566/87, 1 Ob 156/15w, 3 Ob 12/17m, 3 Ob 192/25v): „Beim Kündigungsgrund nach § 30 Abs 2 Z 1 MRG kommt es auf den Zeitpunkt der Zustellung der Aufkündigung an.“ RS0070229 (vier Entscheidungen, darunter 1 Ob 566/87, 1 Ob 156/15w, 4 Ob 75/21i): „Die Mahnung bezweckt, den Mieter nochmals auf die bereits eingetretene Fälligkeit seiner Mietzinsverbindlichkeit hinzuweisen und ihm durch Setzung oder Gewährung einer Nachfrist Gelegenheit zu geben, durch Bezahlung der Forderung die Gefahr der Aufkündigung abzuwenden.“ RS0070240 (1 Ob 566/87, 1 Ob 156/15w): „Die Mahnung kann nicht durch die Kündigung ersetzt werden.“
* **Tragende Stelle (RIS-Volltext):** „Der Kündigungsgrund der Nichtzahlung des Mietzinses (§ 30 Abs 2 Z 1 MRG) setzt - im Zeitpunkt der Zustellung der Aufkündigung (RIS-Justiz RS0070232; RS0070282) - voraus: a) einen noch bestehenden Rückstand an rechtswirksam vereinbartem oder gesetzlich vorgesehenem Mietzins, b) der mindestens seit acht Tagen fällig war und c) trotz Mahnung innerhalb der darin gesetzten oder wenigstens seither gewährten Nachfrist nicht entrichtet wurde.“ Und: „Die - für die Erfüllung des Kündigungstatbestands des § 30 Abs 2 Z 1 MRG - erforderliche Mahnung ist im vorliegenden Fall kein bloßer Formalakt.“

## Sachverhalt

Die Vermieterin kündigte der Mieterin gerichtlich auf, ausschließlich aus dem Grund des § 30 Abs 2 Z 1 MRG (Mietzinsrückstand). Die Aufkündigung wurde der Mieterin am 5. 11. 2013 zugestellt. Zu diesem Zeitpunkt bestand ein fälliger Mietzinsrückstand. Die Vermieterin hat nicht behauptet und nicht nachgewiesen, wann sie den Rückstand vor der Zustellung gemahnt hat; die „Aufstellung per 27. 10. 2013“ ist keine Mahnung, und eine Mietzinsklage wurde erst 2014 eingebracht, also nach der Aufkündigung. Eine ausdrückliche Leistungsverweigerung der Mieterin steht nicht fest.

## Wertungen des Gerichts

* Die Mahnung ist Tatbestandsmerkmal (Punkte 2 und 3 der Begründung) und hier kein bloßer Formalakt: Das Gericht verneint, dass sie entbehrlich war. Im Modell ist das der Parameter `mahnungNachFaelligkeit := false`.
* **Unterschied zwischen „nicht gemahnt“ und „Mahnung nicht behauptet“:** Das Gericht stellt nicht fest, dass nie gemahnt wurde. Es beurteilt, dass die Vermieterin die Mahnung nach § 33 Abs 1 Satz 4 MRG als Teil des Kündigungstatbestands hätte behaupten und beweisen müssen und das nicht getan hat (Punkt 1 bis 3). Das Modell setzt deshalb `mahnungNachFaelligkeit := false` für „Tatbestandsmerkmal nicht dargetan“; die Behauptungs- und Beweislast selbst ist nicht modelliert.
* Die Höhe des Rückstands, seine Fälligkeitsdauer und die übliche Zahlungsfrist stellt die Entscheidung nicht in Zahlen fest. Der Satz gilt deshalb für alle Werte dieser Parameter.
* Zum groben Verschulden am Rückstand (§ 33 Abs 2 MRG) und zur Zahlung vor Schluss der Verhandlung sagt die Entscheidung nichts. Das Modell lässt das grobe Verschulden `offen` und setzt `zahltVorSchluss := false`; beides ist ohne Mahnung unerheblich, weil Z 1 gar nicht vorliegt und die Kündigung deshalb nicht begründet ist.

## Ergebnis

Spruch: Die außerordentliche Revision der Vermieterin wird zurückgewiesen, weil die Beurteilung der Vorinstanzen, die Vermieterin habe kein schlüssiges Vorbringen zum Kündigungstatbestand des § 30 Abs 2 Z 1 MRG erstattet, nicht zu beanstanden ist (Punkt 3 der Begründung). Modell: Der einzige angeführte Grund, Z 1, liegt ohne Mahnung nicht vor, die Aufkündigung ist nicht begründet (`Ausgang.nichtBegruendet`). Übereinstimmung. Das Gegenstück (dieselbe Lage mit rechtzeitiger Mahnung und zwölf Tagen Rückstand) endet in der wirksamen Kündigung.

## Verwendete Module

* `AustrianLawLean.MRG.Kuendigung`: `Lage`, `liegtVor`, `ausgang`, `Ausgang`

## Nicht nachgerechnet

* Der Zeitpunkt der Zustellung (RS0070232): Das Modell kennt nur die Merkmale zum Zeitpunkt der Aufkündigung als Eingabe.
* Wann eine Mahnung zugeht (empfangsbedürftige Erklärung, § 862a ABGB), dass sie eine vor der Aufkündigung zugestellte Mietzinsklage ersetzen kann (RS0021216 laut Entscheidung), und die Frage, ob der Rückstand rechtswirksam vereinbarten Mietzins betrifft.
* Das Verbesserungsverfahren nach den §§ 182, 182a ZPO, die Manuduktionspflicht und die Zulässigkeit der Revision.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Praxisfaelle.KuendigungMahnung

open AustrianLawLean.MRG.Kuendigung

/-- Die Lage nach den Feststellungen: ein Rückstand (die Zahl der Tage und die übliche Frist sind offen und werden
    als beliebig eingesetzt), keine Mahnung nach Eintritt der Fälligkeit. -/
def ohneMahnung (rueckstandTage ueblicheFristTage : Nat) : Lage :=
  { mahnungNachFaelligkeit := false, rueckstandTage := rueckstandTage, ueblicheFristTage := ueblicheFristTage }

/-- Gegenstück: dieselbe Lage mit einer Mahnung nach Eintritt der Fälligkeit, zwölf Tage Rückstand, keine übliche Zahlungsfrist. -/
def mitMahnung : Lage :=
  { mahnungNachFaelligkeit := true, rueckstandTage := 12, ueblicheFristTage := 0 }

/-- **Frage:** Die Vermieterin kündigt nur wegen Mietzinsrückstands (Z 1) auf und hat die Mieterin vorher nicht gemahnt; der Rückstand ist fällig. Ist die Aufkündigung begründet? **Antwort:** Nein, ohne Mahnung liegt Z 1 nicht vor, die Kündigung ist nicht begründet, gleich wie hoch der Rückstand ist und wie lange er schon fällig ist (so entschieden: OGH 1 Ob 156/15w; das Modell kommt zum selben Ergebnis; `grobesVerschulden` und die nicht angeführten Gründe bleiben `offen`). -/
theorem ohne_mahnung_wie_entschieden (r f : Nat) :
    ausgang (ohneMahnung r f) [Grund.z1] .offen false = Ausgang.nichtBegruendet := by
  simp [ausgang, andererAngefuehrterGrund, liegtVor, ohneMahnung, Grundlagen.Wertung.Wertung.ofBool]

/-- **Frage:** Die Vermieterin hat die Mieterin nach Eintritt der Fälligkeit gemahnt, der Rückstand besteht seit zwölf Tagen und die Mieterin zahlt nicht. Ist die Aufkündigung wegen Z 1 begründet? **Antwort:** Ja, mit Mahnung und mehr als acht Tagen Rückstand liegt Z 1 vor und die Kündigung ist wirksam (Gegenstück zur Entscheidung 1 Ob 156/15w, die ausdrücklich acht Tage und Mahnung verlangt). Hinweis: Im Aufruf ist `grobesVerschulden := .nein` gesetzt, bleibt aber wegen fehlender Zahlung (`zahltVorSchluss := false`) ohne Einfluss auf das Ergebnis. -/
theorem mit_mahnung_gegenstueck :
    ausgang mitMahnung [Grund.z1] .nein false = Ausgang.kuendigungWirksam := by
  decide

end AustrianLawLean.Praxisfaelle.KuendigungMahnung
