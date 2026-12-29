import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum

/-!
# Tiroler Patientenentschädigungsfonds-Gesetz: Aufgabe des Fonds, Schadenstag (§§ 2, 17 Abs 2)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, geltende Fassung am 29. Dezember 2026 (Gesetzesnummer `20000122`): § 2 (`LTI40053869`, seit 30. Dezember 2025),
§ 17 (`LTI40041796`, seit 1. Jänner 2019). Die Vorfassung des § 2 (`LTI40015487`, bis 29. Dezember 2025) ist nicht gelesen;
für Tage davor antwortet jede Funktion `offen`. Quelle: Rechtsinformationssystem des Bundes (RIS) bzw. Landesrecht Tirol,
CC BY 4.0.

**Kein Höchstbetrag und keine Antragsfrist im Gesetz.** Die Höchstleistung und die Voraussetzungen im Einzelnen stehen in den
Richtlinien der Landesregierung (§ 4). Das Modell kennt deshalb keine Grenze und keine Frist; die Höhe ist nicht modelliert.

**Fondskrankenanstalt (Verweis).** Der Begriff „Tiroler Fondskrankenanstalten“ ist in § 2 Abs 4 des Tiroler Gesundheitsfondsgesetzes
(LGBl. Nr. 2/2006) bestimmt, nicht in diesem Gesetz. Das Modell nimmt die Zugehörigkeit als Tatsache (`fondskrankenanstalt`).

## Geltungsbeginn

Das Gesetz tritt mit dem Ablauf des Tages der Kundmachung in Kraft (§ 17 Abs 1). Die Fassung des § 2 gilt laut RIS seit 30. Dezember 2025
(`LTI40053869`; die Vorfassung `LTI40015487` ist nicht gelesen), die des § 17 seit 1. Jänner 2019 (`LTI40041796`). Davor antworten die Funktionen mit Stichtag
`offen`. Die Übergangsregel des § 17 Abs 2 (Schäden nach dem 31. Dezember 2000) gilt für alle Fälle; sie steht in `schadenNachStichtag`.
Gelesen: §§ 2, 17 samt Anmerkungen.

Die Funktionen antworten ab dem 30. Dezember 2025 (`fassungStichtag2`) bzw. ab dem 1. Jänner 2019 (`fassungStichtag17`).

## Rechtsprechung

Suche nach dem Titel ‚Tiroler Patientenentschädigungsfonds-Gesetz‘ im RIS ergab keinen Rechtssatz (Stand 29. Dezember 2026).

## Befunde

* **Der Stichtag 31. Dezember 2000 steht im § 17 Abs 2 und gilt nur für Schäden**: Die Gewährung ist nur für Schäden
  zulässig, die nach dem 31. Dezember 2000 eingetreten sind (`schadenNachStichtag`). Ein früher eingetretener Schaden ist `nein`, nicht bloß „nicht geregelt“.
* **Die Voraussetzung nach § 2 Abs 1 ist eine Aufgabe, kein Anspruch** (`voraussetzung`): § 2 Abs 2 sagt ausdrücklich, dass auf
  Entschädigungsleistungen kein Rechtsanspruch besteht. `ja` heißt deshalb nur, dass die Aufgabe des Fonds den Fall erfasst.

## Nicht modelliert

* § 1: Errichtung des Fonds, Rechtspersönlichkeit.
* § 2 Abs 2: kein Rechtsanspruch auf Entschädigungsleistungen (Aussage über die Gewährung, kein Tatbestand).
* § 3: Mittel des Fonds, monatliche Überweisung der Träger bis Ende des Folgemonats (Abs 2).
* § 4: Entschädigungsrichtlinien der Landesregierung (Voraussetzungen, Höchstausmaß, Verfahren).
* § 5: Organe, Geschäftsstelle.
* § 6: Zusammensetzung der Entschädigungskommission (Amtsdauer vier Jahre).
* § 7: Aufgaben der Kommission (Entscheidung über Gewährung und Rückforderung, Budget).
* § 8: Aufgaben des Vorsitzes.
* § 9: Geschäftsgang, Umlaufbeschluss: ohne fristgerechte Stimme gilt das als Ablehnung (Abs 1, 2). Verfahrensregel mit Folge, noch nicht in diesem Paket.
* § 10: Entschädigungsbeauftragter (Prüfung der Anträge).
* § 11: Aufgaben des Entschädigungsbeauftragten.
* § 12: Geheimhaltung.
* § 13: Mitwirkungspflicht der Träger der Fondskrankenanstalten (Auskünfte, Kopien kostenlos).
* § 14: Aufsicht der Landesregierung; Rechnungsabschluss sechs Monate nach dem Kalenderjahr (Abs 3).
* § 15: Verarbeitung personenbezogener Daten; Aufbewahrung bis 30 Jahre (Abs 3).
* § 17 Abs 1: Inkrafttreten mit dem Tag der Kundmachung.

-/

-- Modultabelle: §§ 2, 17 Abs 2 Tiroler Patientenentschädigungsfonds-Gesetz (Aufgabe, Schadenstag) | `haftung_eindeutig_nicht_erfasst`

namespace AustrianLawLean.TirPatEG.Entschaedigung

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung

/-- Die Fassung des § 2 gilt ab dem 30. Dezember 2025 (`LTI40053869`); davor `offen`. -/
def fassungStichtag2 : Datum := ⟨2025, 12, 30⟩

/-- Die Fassung des § 17 gilt ab dem 1. Jänner 2019 (`LTI40041796`). -/
def fassungStichtag17 : Datum := ⟨2019, 1, 1⟩

/-- § 2 Abs 1: Aufgabe des Fonds ist die Entschädigung nach Schäden, die durch die Behandlung in Tiroler Fondskrankenanstalten
entstanden sind, und bei denen die Haftung des Rechtsträgers a) nicht eindeutig gegeben ist oder b) nicht gegeben ist, wenn es sich
um eine seltene, schwerwiegende Komplikation handelt und daraus ein erheblicher Schaden resultierte. `fondskrankenanstalt` ist
eine Tatsache (Verweis auf das Gesundheitsfondsgesetz), die Haftungsfragen sind Wertungen. `nein` bei fehlender Anstalt.
‚haftungNichtGegeben‘: die Haftung ist ‚nicht gegeben‘ (Z b). Stelle: § 2 Abs 1. -/
def voraussetzung (stichtag : Datum) (fondskrankenanstalt : Bool) (haftungUnklar haftungNichtGegeben seltenSchwerErheblich : Wertung) : Wertung :=
  if Datum.lt stichtag fassungStichtag2 then .offen
  else if fondskrankenanstalt then Wertung.oder haftungUnklar (Wertung.und haftungNichtGegeben seltenSchwerErheblich) else .nein

/-- § 17 Abs 2: Entschädigungsleistungen dürfen nur für Schäden gewährt werden, die nach dem 31. Dezember 2000 eingetreten sind.
`ja`: der Schadenstag steht nicht entgegen. `nein`: vor dem 1. Jänner 2001 eingetreten. Vor dem 1. Jänner 2019 `offen`.
Stelle: § 17 Abs 2. -/
def schadenNachStichtag (stichtag schaden : Datum) : Wertung :=
  if Datum.lt stichtag fassungStichtag17 then .offen
  else if Datum.lt ⟨2000, 12, 31⟩ schaden then .ja else .nein

/-! ## Beispiele und Sätze -/

/-- Ein Schaden am 31. Dezember 2000 ist nicht erfasst, am 1. Jänner 2001 schon. -/
example : schadenNachStichtag ⟨2026, 1, 1⟩ ⟨2000, 12, 31⟩ = .nein := by decide +kernel

example : schadenNachStichtag ⟨2026, 1, 1⟩ ⟨2001, 1, 1⟩ = .ja := by decide +kernel

/-- Vor dem Stichtag des § 17 nichts entschieden. -/
example : schadenNachStichtag ⟨2018, 12, 31⟩ ⟨2001, 1, 1⟩ = .offen := by decide +kernel

/-- Die Voraussetzung: ohne Fondskrankenanstalt `nein`, mit ihr hängt es an der Haftung. -/
example : voraussetzung ⟨2026, 1, 1⟩ false .ja .ja .ja = .nein := by decide +kernel

example : voraussetzung ⟨2026, 1, 1⟩ true .offen .offen .nein = .offen := by decide +kernel

example : voraussetzung ⟨2026, 1, 1⟩ true .nein .nein .nein = .nein := by decide +kernel

/-- Ein Schadensfall vor der Fassung des § 2 (vor dem 30. Dezember 2025) bleibt offen, auch bei `ja`. -/
example : voraussetzung ⟨2025, 12, 29⟩ true .ja .ja .nein = .offen := by decide +kernel

/-- Satz: Ist die Anstalt eine Fondskrankenanstalt, aber die Haftung eindeutig gegeben und keine seltene Komplikation, ist der
Fall nicht erfasst. -/
theorem haftung_eindeutig_nicht_erfasst (s : Datum) (hs : Datum.lt s fassungStichtag2 = false) :
    voraussetzung s true .nein .nein .nein = .nein := by
  unfold voraussetzung
  simp [hs, Wertung.oder, Wertung.und]

end AustrianLawLean.TirPatEG.Entschaedigung
