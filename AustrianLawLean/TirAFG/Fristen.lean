import AustrianLawLean.Foerdertransparenz.Fristen

/-!
# Tiroler Arbeitnehmerförderungsgesetz (Gesetzesnummer 10000137): Löschung personenbezogener Daten nach Ende des Förderverfahrens

Fassung: Gesetzesnummer 10000137, RIS, Text in Kraft am 2. Januar 2027, § 12 (`LTI40041875`), seit 1. Januar 2019. Gelesen wurde außerdem die Fassung vom
1. Juni 2018 (`LTI40036956`, in Kraft 1. Januar 2015 bis 31. Dezember 2018): dort steht dieselbe Frist in § 12 Abs 4, nur verweist sie auf
„Daten nach Abs. 1“ statt auf Abs 2. Die Fassung 1992 bis 2014  ist nicht gelesen.

Wortlaut, auf den sich die Sätze stützen:
* § 12 Abs 4 (Fassung 2027): „längstens sieben Jahre nach der Beendigung des Förderverfahrens zu löschen, sofern diese nicht über diesen
  Zeitraum hinaus in anhängigen Verfahren benötigt werden oder sonstige Bestimmungen eine längere Aufbewahrungsdauer vorsehen“.

## Geltungsbeginn

Das Gesetz tritt nach § 15 am 1. Februar 1992 in Kraft; eine Übergangsregel für Förderverfahren gibt es in diesem Text nicht. Gelesen sind die
Fassung 2015 bis 2018 (`LTI40036956`) und die seit 2019 (`LTI40041875`); beide haben dieselbe Frist in § 12 Abs 4. Ob die Fassung 1992 bis 2014
für Förderverfahren, die vor 2015 endeten, eine andere Frist hat, ist nicht geprüft. Das Modell antwortet dort `offen`.

## Annahmen

* **Sieben Jahre, am Jahrestag.** Die Frist läuft ab dem Ende des Förderverfahrens; der Jahrestag gehört noch zum Zeitraum (gemeinsames Modul,
  `loeschpflichtFaellig`). Fällt der Jahrestag auf einen freien Tag, ist die Pflicht am Jahrestag und bis zum nächsten Werktag `offen`.
* **Ausnahme (Eingabe).** Anhängige Verfahren und sonstige Bestimmungen mit längerer Aufbewahrung gehen als eine Eingabe `ausnahme` ein; der
  Aufrufer fasst sie zusammen.
* **Ende des Verfahrens.** Der Text sagt nicht, wann ein Förderverfahren beendet ist; das Modell nimmt den Tag, den der Aufrufer als Ende angibt.
* **Ausnahmen.** `ausnahme` fasst die anhängigen Verfahren und die sonstigen Bestimmungen mit längerer Aufbewahrung zusammen; die Eingabe ist
  Sache des Aufrufers.

## Rechtsprechung

Suche im RIS nach dem Titel ‚Tiroler Arbeitnehmerförderungsgesetz‘ (Vwgh, Lvwg, Vfgh) ohne Treffer. Eine Suche je Bestimmung ist nicht
erfolgt. Zu diesem Gesetz gibt es im Modell deshalb keine Entscheidung.

## Befunde

* Nach dem Ende des Förderverfahrens müssen die personenbezogenen Daten nach § 12 Abs 2 spätestens nach sieben Jahren gelöscht sein, sofern keine
  der beiden Ausnahmen vorliegt. Am Jahrestag selbst stellt das Modell „offen“ fest (Annahme oben), nicht „nein“.

## Spannungen

Keine belegten Spannungen.

## Nicht modelliert

* § 1 bis § 5 (Ziele, Grundsätze, Förderungsempfänger, Arten der Förderung): Zweck und Begriffe, keine Frist.
* § 6 bis § 8 (Arbeitnehmerförderungsbeirat, Zusammensetzung, Geschäftsführung): Die Einberufung „binnen zwei Wochen“ (§ 8 Abs 1) und die
  Frist für die Stimmabgabe im Umlaufweg (§ 8 Abs 5) sind Pflichten des Vorsitzenden ohne Rechtsfolge im Gesetz; nicht gerechnet.
* § 9 (Ansuchen) und § 10 (Sicherstellung von Darlehen): keine Frist.
* § 11 (Widerruf einer Förderung „unverzüglich“): Wertung, keine Frist in Tagen.
* § 12 Abs 1 bis 3 und 5 (Verantwortlicher, Datenarten, statistische Verwendung, Identifikationsdaten): keine Frist.
* § 13 (Auskunftspflicht, Austausch personenbezogener Daten) und § 14 (Richtlinien): keine Frist.
* § 15 (Inkrafttreten 1. Februar 1992 und Übergangsrecht): nicht gerechnet; die Fassung ist oben genannt.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 12 Abs 4 TirAFG (Löschung personenbezogener Daten nach dem Förderverfahren) | `loeschungFoerderverfahren`

namespace AustrianLawLean.TirAFG.Fristen

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Foerdertransparenz.Fristen

/-- Löschung personenbezogener Daten nach dem Ende des Förderverfahrens `beendet`: sieben Jahre nach dem Ende, es sei denn, `ausnahme` (anhängiges
    Verfahren oder längere Aufbewahrung) liegt vor. `nein` heißt nur, dass die Höchstfrist nicht
    abgelaufen ist; eine frühere Löschung kann geboten sein. Für Verfahren, die vor 2015 endeten, `offen`: die frühere Fassung ist nicht gelesen.

@key 10000137/p12/abs4 -/
def loeschungFoerderverfahren (beendet heute : Datum) (ausnahme : Wertung) : Wertung :=
  if beendet.jahr < 2015 then .offen
  else loeschpflichtFaellig beendet heute 7 ausnahme

/-! ## Beispiele und Gegenbeispiele -/

/-- Nach einem Ende am 1. Juni 2026 ist die Frist sieben Jahre lang nicht abgelaufen; am Jahrestag (1. Juni 2033) `offen`, danach fällig. -/
example : loeschungFoerderverfahren ⟨2026, 6, 1⟩ ⟨2033, 5, 31⟩ .nein = .nein := by decide +kernel
example : loeschungFoerderverfahren ⟨2026, 6, 1⟩ ⟨2033, 6, 1⟩ .nein = .offen := by decide +kernel
example : loeschungFoerderverfahren ⟨2026, 6, 1⟩ ⟨2033, 6, 2⟩ .nein = .ja := by decide +kernel

/-- Ein anhängiges Verfahren oder eine längere Aufbewahrung (`ja`) hält die Daten über den Jahrestag hinaus; eine offene Ausnahme lässt die Frage offen. -/
example : loeschungFoerderverfahren ⟨2026, 6, 1⟩ ⟨2033, 6, 2⟩ .ja = .nein := by decide +kernel
example : loeschungFoerderverfahren ⟨2026, 6, 1⟩ ⟨2033, 6, 2⟩ .offen = .offen := by decide +kernel

/-- Ein Verfahren, das vor dem 1. Januar 2015 endete, gilt nach der nicht gelesenen früheren Fassung: `offen`, auch lange nach der Frist. -/
example : loeschungFoerderverfahren ⟨2014, 6, 1⟩ ⟨2030, 1, 1⟩ .nein = .offen := by decide +kernel

/-! ## Zuordnung der übrigen Stellen

@nicht-modelliert 10000137/p1: Ziele und Maßnahmen; Zweck.
@nicht-modelliert 10000137/p2: Gegenstand der Förderung; Begriff.
@nicht-modelliert 10000137/p3: Grundsätze der Förderung; Zweck.
@nicht-modelliert 10000137/p4: Förderungsempfänger; Begriff.
@nicht-modelliert 10000137/p5: Arten der Förderung; Darlehen nur in Förderaktionen (Abs 3) und Bürgschaften nur in Förderaktionen (Abs 4) sind Voraussetzungen der Art, keine Frist.
@nicht-modelliert 10000137/p6: Einrichtung und Aufgaben des Beirats; Zuständigkeit.
@nicht-modelliert 10000137/p7: Zusammensetzung und Bestellung des Beirats; Abs 2 ist eine Monatsfrist ab der Neuwahl der Landesregierung („innerhalb eines Monats“), mit der Folge der Bestellung ohne Vorschlag. Das Neuwahl-Datum steht nicht im Gesetz; die Frist ist in diesem Paket nicht gerechnet (offen, Folgearbeit). Abs 1 und 5 bis 10 ohne Frist.
@nicht-modelliert 10000137/p8: Geschäftsführung des Beirats. Abs 1 „binnen zwei Wochen“ (Einberufung auf Verlangen) und Abs 5 (Umlaufbeschluss: keine Stimmabgabe binnen der Frist gilt als Ablehnung) haben Fristen mit Rechtsfolge; die Frist des Abs 5 setzt der Vorsitzende, sie ist nicht im Gesetz. Nicht gerechnet, in diesem Paket nicht modelliert (Folgearbeit).
@nicht-modelliert 10000137/p9: Ansuchen; Form, keine Frist.
@nicht-modelliert 10000137/p10: Sicherstellung von Darlehen; keine Frist.
@nicht-modelliert 10000137/p11: Widerruf einer Förderung „unverzüglich“; Wertung ohne Tagesfrist.
@nicht-modelliert 10000137/p12/abs1: Verantwortlicher nach Art 4 Z 7 DSGVO; Zuständigkeit.
@nicht-modelliert 10000137/p12/abs2: Datenarten, die verarbeitet werden dürfen; keine Frist.
@nicht-modelliert 10000137/p12/abs3: Verarbeitung in anonymisierter Form zu statistischen Zwecken; keine Frist.
@nicht-modelliert 10000137/p12/abs5: Identifikationsdaten (Begriff); keine Frist.
@nicht-modelliert 10000137/p12/abs6: Erreichbarkeitsdaten (Begriff); keine Frist.
@nicht-modelliert 10000137/p12/abs7: Daten über soziale Verhältnisse (Begriff); keine Frist.
@nicht-modelliert 10000137/p13: Auskunftspflicht und Datenaustausch; keine Frist.
@nicht-modelliert 10000137/p14: Richtlinien der Landesregierung für die Förderung (§ 14); ein Auftrag zu Richtlinien, keine Frist.
@nicht-modelliert 10000137/p15: Inkrafttreten am 1. Februar 1992; nicht gerechnet.
-/

end AustrianLawLean.TirAFG.Fristen
