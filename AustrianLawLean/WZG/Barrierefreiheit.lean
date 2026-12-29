import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Fristende

/-!
# Web-Zugänglichkeit: Ausnahmen nach Veröffentlichungsdatum, Anwendungsbeginn und Antwortfrist (WZG)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, geltende Fassung am 29. Dezember 2026 (Gesetzesnummer `20010727`, Kurzbezeichnung WZG, Web-Zugänglichkeits-Gesetz,
Umsetzung der Richtlinie (EU) 2016/2102). Die Fassung gilt seit 23. Juli 2019 (RIS); es gibt keine frühere Fassung. Dokumentnummern:
§ 2 (mit Abs 3) `NOR40216384`, § 3 `NOR40216385`, § 4 `NOR40216386`, § 10 `NOR40216392`.
Die Zitate unten stammen aus dem RIS-Text dieser Fassung.

Zitate (wörtlich):
* **§ 2 Abs 3 lit a WZG:** „vor dem 23. September 2018 veröffentlicht wurden“ (Bürodateien, deren Inhalte nicht für laufende
  Verwaltungsverfahren des Rechtsträgers erforderlich sind).
* **§ 2 Abs 3 lit b WZG:** „vor dem 23. September 2020 veröffentlicht wurden“ (aufgezeichnete zeitbasierte Medien).
* **§ 2 Abs 3 lit g WZG:** „die vor dem 23. September 2019 veröffentlicht wurden, bis diese Websites grundlegend überarbeitet werden“.
* **§ 2 Abs 3 lit i WZG:** Archive, die weder für laufende Verfahren benötigt noch „nach dem 23. September 2019 aktualisiert oder überarbeitet“ wurden.
* **§ 4 Abs 3 WZG** (Satz 1): „binnen zwei Monaten bekannt zu geben“.
* **§ 10 WZG** (Z 1 und 2): „Websites, die zu diesem Zeitpunkt noch nicht veröffentlicht wurden, ab dem 23. September 2019“ und
  „Websites, die zu diesem Zeitpunkt bereits veröffentlicht wurden, ab dem 23. September 2020“; Z 3: „mobile Anwendungen ab dem
  23. Juni 2021“.

## Lesarten

* **Kalenderdaten (§ 2 Abs 3, § 10):** Die Stichtage sind feste Kalendertage. „Vor dem 23. September 2018“ heißt: das Datum der
  Veröffentlichung liegt vor diesem Tag; „nach dem 23. September 2019“ heißt: das Datum der letzten Aktualisierung liegt nach
  diesem Tag. Am Stichtag selbst fällt der Inhalt nicht in die Ausnahme der Veröffentlichung „vor“ (Lesart der Wörter).
* **Zum Inkrafttreten bereits veröffentlicht (§ 10 Z 1 und 2):** Die Eingabe `vorInkrafttretenVeroeffentlicht` sagt, ob die Website
  zum Inkrafttreten (Tag der Kundmachung, § 10 Satz 1) schon veröffentlicht war. Das Modell rechnet den Tag der Kundmachung nicht.
* **Laufende Verwaltungsverfahren (§ 2 Abs 3 lit a und i):** `laufendBenoetigt` ist eine Tatsache, die der Rechtsträger beantwortet.
* **Unverhältnismäßige Belastung (§ 2 Abs 3 lit j):** Das Gesetz nennt Kriterien, aber keine Grenze. Die Wertung
  `unverhaeltnismaessig` hat keine Voreinstellung. `ja`: die Pflicht entfällt; `nein`: die Pflicht besteht; `offen`: die
  Pflicht ist offen.
* **Antwortfrist (§ 4 Abs 3):** „binnen zwei Monaten“ zählt Kalendermonate ab Eingang (`Datum.plusMonate`, am Monatsende geklemmt).
  Ob ein Tag am Wochenende oder Feiertag auf den nächsten Werktag rückt, sagt das Gesetz nicht: Es gilt weder § 33 AVG noch Art 5
  EuFrÜb ausdrücklich. Fällt das rechnerische Ende auf einen Samstag, Sonntag oder Feiertag, ist eine Antwort bis zum nächsten Werktag
  `offen` (`rechtzeitigMitOderOhneVerschiebung`), danach `nein`.
* **Frühjahr 2020:** Die Antwortfrist läuft gegenüber der Stelle außerhalb eines Gerichts- oder Verwaltungsverfahrens; ob die
  COVID-19-Gesetze sie dennoch verlängert haben, ist nicht geprüft. Berührt die Frist die Zeit vom 22. März bis 30. April 2020, ist eine
  Antwort bis 82 Tage nach dem rechnerischen Ende `offen` (weiteste Lesart: 40 Tage Aussetzung und sechs Wochen Nachlauf), danach `nein`.

## Modell

Die Tatsachen (Daten, `buerodatei`, `laufendBenoetigt`, `aufgezeichnet`, `live`, `geschlossen`, `grundlegendUeberarbeitet`,
`archiv`, `andereAusnahme`, `vorInkrafttretenVeroeffentlicht`) sind Pflichtfelder ohne Voreinstellung. Feststehende Ausnahmen aus den Daten gehen
vor der offenen Wertung der lit j: Steht eine Ausnahme aus Datum oder Art der Veröffentlichung fest, ist das Ergebnis `nein`, auch
wenn lit j offen ist.

§ 2 Abs 3 lit d (Online-Karten mit Navigationsinhalt), lit e (Inhalte Dritter), lit f (Kulturerbe) und lit h (Schulen, Kindergärten,
Kinderkrippen; außer Verwaltungsfunktionen) sind nicht einzeln geprüft: Der Aufrufer fasst sie in der Wertung `andereAusnahme` zusammen.

## Geltungsbeginn

Die Anforderungen gelten nach § 10 ab 23. September 2019 (Websites, die zum Inkrafttreten noch nicht veröffentlicht waren), ab
23. September 2020 (Websites, die schon veröffentlicht waren) und ab 23. Juni 2021 (mobile Anwendungen). Vor dem jeweiligen Tag gibt
`pflicht` das Ergebnis `nein`. Die Daten gelten für Prüfungen ab diesem Gesetz; für frühere Zeitpunkte gibt es keine Aussage.

## Nicht modelliert

* § 2 Abs 1 (Rechtsträger des Bundes und erfasste Einrichtungen): vorausgesetzt, nicht eingegeben; ein Rechtsträger außerhalb des Anwendungsbereichs wird nicht geprüft.
* § 2 Abs 1 Schlussteil (Ausnahme für öffentlich-rechtliche Rundfunkanstalten, Sendeauftrag): nicht modelliert.
* § 2 Abs 3 lit d, e, f, h: ihre Voraussetzungen werden nicht einzeln geprüft (Wertung `andereAusnahme`).
* § 3 Abs 2 (harmonisierte Normen als Vermutung): nicht modelliert; keine Rechnung.
* § 4 Abs 1 und 2 (Erklärung zur Barrierefreiheit, Veröffentlichung auf der Startseite): Form, nicht berechnet.
* § 5 (Überwachung, Bericht alle drei Jahre, Beschwerden, Kostenverrechnung, Zuständigkeit FFG nach Abs 2): nicht berechnet.
* § 6 (Datenschutz) und § 7 bis § 9 (Geschlechtsneutrale Bezeichnungen, Verweisungen, Vollziehung): ohne Rechnung.

## Quellen

* RIS, Fassung 29. 12. 2026 (`GF_20010727`, `.ris-cache`). Rechtsprechung: die Suche nach ‚Web-Zugänglichkeits-Gesetz‘ bei Vwgh,
  Lvwg und Vfgh findet keinen Rechtssatz zu diesem Gesetz; Justiz ist nicht abgefragt.
-/

-- Modultabelle: § 2 Abs 3 lit a bis c, g, i und j, § 4 Abs 3, § 10 WZG | `Inhalt.pflicht`, `antwortInFrist`

namespace AustrianLawLean.WZG

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- Die Gegenstände des Gesetzes: Websites und mobile Anwendungen (§ 2 Abs 1 und 2). -/
inductive Art where
  /-- Website (§ 10 Z 1 und 2). -/
  | website
  /-- Mobile Anwendung (§ 10 Z 3). -/
  | mobileApp
  deriving DecidableEq, Repr

/-- § 2 Abs 3 lit a: 23. September 2018 (Bürodateien). -/
def stichtag2018 : Datum := ⟨2018, 9, 23⟩

/-- § 2 Abs 3 lit g und i sowie § 10 Z 1: 23. September 2019. -/
def stichtag2019 : Datum := ⟨2019, 9, 23⟩

/-- § 2 Abs 3 lit b sowie § 10 Z 2: 23. September 2020. -/
def stichtag2020 : Datum := ⟨2020, 9, 23⟩

/-- § 10 Z 3: 23. Juni 2021 (mobile Anwendungen). -/
def stichtagApp : Datum := ⟨2021, 6, 23⟩

/-- Beginn der Anforderungen nach § 10. `vorInkraft` ist wahr, wenn die Website zum Inkrafttreten schon veröffentlicht war. -/
def anwendungsbeginn : Art → Bool → Datum
  | .website, false => stichtag2019
  | .website, true => stichtag2020
  | .mobileApp, _ => stichtagApp

/-- Ein Inhalt einer Website oder mobilen Anwendung mit den Tatsachen, nach denen § 2 Abs 3 fragt. -/
structure Inhalt where
  /-- Website oder mobile Anwendung. -/
  art : Art
  /-- Datum der Veröffentlichung des Inhalts. -/
  veroeffentlicht : Datum
  /-- Datum der letzten Aktualisierung oder Überarbeitung. -/
  letzteAenderung : Datum
  /-- Die Website war zum Inkrafttreten schon veröffentlicht (§ 10 Z 1 und 2). -/
  vorInkrafttretenVeroeffentlicht : Bool
  /-- Büroanwendungsformat (§ 2 Abs 3 lit a). -/
  buerodatei : Bool
  /-- Der Inhalt wird für laufende Verwaltungsverfahren des Rechtsträgers benötigt (lit a und i). -/
  laufendBenoetigt : Bool
  /-- Aufgezeichnetes zeitbasiertes Medium (lit b). -/
  aufgezeichnet : Bool
  /-- Live übertragenes zeitbasiertes Medium (lit c). -/
  live : Bool
  /-- Nur für eine geschlossene Gruppe, Extranet oder Intranet (lit g). -/
  geschlossen : Bool
  /-- Die Website ist grundlegend überarbeitet (lit g). -/
  grundlegendUeberarbeitet : Bool
  /-- Ausschließlich Archivinhalte (lit i). -/
  archiv : Bool
  /-- Eine andere Ausnahme nach lit d, e, f oder h (Tatsache als Wertung, ohne Voreinstellung). -/
  andereAusnahme : Wertung
  /-- Unverhältnismäßige Belastung (lit j): Wertung ohne Voreinstellung. -/
  unverhaeltnismaessig : Wertung

/-- Eine Ausnahme nach § 2 Abs 3 lit a, b, c, g oder i, die aus den Daten und Tatsachen des Inhalts feststeht. -/
def Inhalt.ausnahmeDatum (i : Inhalt) : Bool :=
  (i.buerodatei && Datum.lt i.veroeffentlicht stichtag2018 && !i.laufendBenoetigt)
  || (i.aufgezeichnet && Datum.lt i.veroeffentlicht stichtag2020)
  || i.live
  || (i.geschlossen && Datum.lt i.veroeffentlicht stichtag2019 && !i.grundlegendUeberarbeitet)
  || (i.archiv && Datum.le i.letzteAenderung stichtag2019 && !i.laufendBenoetigt)

/-- Die Pflicht nach § 3 am Tag `heute`: `nein`, wenn eine feststehende Ausnahme greift oder die Pflicht noch nicht gilt (§ 10);
    sonst folgt sie der Wertung der lit j (`ja` entfällt die Pflicht, `nein` besteht sie, `offen` ist offen). -/
def Inhalt.pflicht (i : Inhalt) (heute : Datum) : Wertung :=
  if i.ausnahmeDatum then .nein
  else if Datum.lt heute (anwendungsbeginn i.art i.vorInkrafttretenVeroeffentlicht) then .nein
  else match i.andereAusnahme, i.unverhaeltnismaessig with
    | .ja, _ => .nein
    | _, .ja => .nein
    | .nein, .nein => .ja
    | _, _ => .offen

/-- Beginn und Ende des Frühjahrs 2020 (COVID-19-Hemmung). Fundstelle im Repo: `Grundlagen/HemmungFruehjahr2020`; nicht im
    RIS-Text dieses Gesetzes, noch nicht am RIS geprüft. -/
def frueh2020Beginn : Datum := ⟨2020, 3, 22⟩
def frueh2020Ende : Datum := ⟨2020, 4, 30⟩

/-- § 4 Abs 3 Satz 1: Antwort „binnen zwei Monaten“ ab Eingang (`plusMonate`, Monatsende geklemmt). Bis zum Ende `ja`; an einem freien
    Endtag bis zum nächsten Werktag `offen`; im Frühjahr 2020 bis 82 Tage nach dem Ende `offen`; sonst `nein`. -/
def antwortInFrist (eingang antwort : Datum) : Wertung :=
  let ende := Datum.plusMonate eingang 2
  if Datum.le antwort ende then .ja
  else if Datum.le eingang frueh2020Ende && Datum.le frueh2020Beginn ende then
    (if Datum.le antwort (Datum.plusTage ende 82) then .offen else .nein)
  else AustrianLawLean.Grundlagen.Fristende.rechtzeitigMitOderOhneVerschiebung ende antwort

/-- Ausgewiesen (entfaltet nur die Definition): Ein Inhalt mit feststehender Ausnahme ist nicht pflichtig. -/
theorem pflicht_nein_bei_ausnahme (i : Inhalt) (heute : Datum) (h : i.ausnahmeDatum = true) :
    i.pflicht heute = .nein := by
  simp [Inhalt.pflicht, h]

/-- Ein Beispielinhalt: eine Website ohne Ausnahme, mit allen Tatsachen auf „nein“ und lit j auf „nein“ gesetzt. -/
def beispielInhalt (veroeffentlicht aenderung : Datum) : Inhalt :=
  { art := .website, veroeffentlicht := veroeffentlicht, letzteAenderung := aenderung,
    vorInkrafttretenVeroeffentlicht := false, buerodatei := false, laufendBenoetigt := false,
    aufgezeichnet := false, live := false, geschlossen := false, grundlegendUeberarbeitet := false,
    archiv := false, andereAusnahme := .nein, unverhaeltnismaessig := .nein }

/-- Beispiel: Die Stichtage sind scharf. Ein Archiv, zuletzt am 23. September 2019 geändert, ist ausgenommen; am 24. September
    2019 nicht mehr. -/
example : (({ beispielInhalt ⟨2019, 9, 1⟩ ⟨2019, 9, 23⟩ with archiv := true })).ausnahmeDatum = true := by decide
example : (({ beispielInhalt ⟨2019, 9, 1⟩ ⟨2019, 9, 24⟩ with archiv := true })).ausnahmeDatum = false := by decide

/-- Beispiel: Ein Intranet, veröffentlicht am 22. September 2019 und nicht überarbeitet, ist ausgenommen; am 23. September 2019
    veröffentlicht nicht. -/
example : (({ beispielInhalt ⟨2019, 9, 22⟩ ⟨2019, 9, 22⟩ with geschlossen := true })).ausnahmeDatum = true := by decide
example : (({ beispielInhalt ⟨2019, 9, 23⟩ ⟨2019, 9, 23⟩ with geschlossen := true })).ausnahmeDatum = false := by decide

/-- Beispiel: Bürodateien vor dem 23. September 2018 ohne laufende Verfahren sind ausgenommen; mit laufendem Verfahren nicht. -/
example : (({ beispielInhalt ⟨2018, 9, 22⟩ ⟨2018, 9, 22⟩ with buerodatei := true })).ausnahmeDatum = true := by decide
example : (({ beispielInhalt ⟨2018, 9, 22⟩ ⟨2018, 9, 22⟩ with buerodatei := true, laufendBenoetigt := true })).ausnahmeDatum = false := by
  decide

/-- Beispiel: Live übertragene Medien sind unabhängig vom Datum ausgenommen (lit c). -/
example : (({ beispielInhalt ⟨2026, 1, 1⟩ ⟨2026, 1, 1⟩ with live := true })).ausnahmeDatum = true := by decide

/-- Beispiel: Eine neue Website, veröffentlicht am 23. September 2019, ist ab dem 23. September 2019 pflichtig (lit j nein). Am 22.
    September 2019 war sie noch nicht pflichtig. -/
example : (beispielInhalt ⟨2019, 9, 23⟩ ⟨2019, 9, 23⟩).pflicht ⟨2026, 12, 29⟩ = .ja := by decide
example : (beispielInhalt ⟨2019, 9, 23⟩ ⟨2019, 9, 23⟩).pflicht ⟨2019, 9, 22⟩ = .nein := by decide

/-- Beispiel: Eine Website, die zum Inkrafttreten schon veröffentlicht war, ist erst ab dem 23. September 2020 pflichtig. -/
example : ({ beispielInhalt ⟨2019, 9, 1⟩ ⟨2019, 9, 1⟩ with vorInkrafttretenVeroeffentlicht := true }).pflicht ⟨2019, 12, 1⟩ = .nein := by
  decide
example : ({ beispielInhalt ⟨2019, 9, 1⟩ ⟨2019, 9, 1⟩ with vorInkrafttretenVeroeffentlicht := true }).pflicht ⟨2020, 9, 23⟩ = .ja := by
  decide

/-- Beispiel: Offene Unverhältnismäßigkeit (lit j) lässt die Pflicht offen; feststehende Ausnahme nicht. -/
example : (({ beispielInhalt ⟨2019, 9, 23⟩ ⟨2019, 9, 23⟩ with unverhaeltnismaessig := .offen })).pflicht ⟨2026, 12, 29⟩ = .offen := by
  decide
example : (({ beispielInhalt ⟨2019, 9, 22⟩ ⟨2019, 9, 22⟩ with geschlossen := true, unverhaeltnismaessig := .offen })).pflicht
    ⟨2026, 12, 29⟩ = .nein := by decide

/-- Beispiel: Zwei Monate ab dem 29. Dezember 2026 enden am 28. Februar 2027 (Monatsende geklemmt). Der 28. Februar 2027 ist ein
    Sonntag; ob die Frist auf den 1. März rückt, ist offen. Antwort am 28. Februar: `ja`; am 1. März: `offen`. -/
example : antwortInFrist ⟨2026, 12, 29⟩ ⟨2027, 2, 28⟩ = .ja := by decide
example : antwortInFrist ⟨2026, 12, 29⟩ ⟨2027, 3, 1⟩ = .offen := by decide +kernel

/-- Beispiel: Bürodatei am Stichtag 23. September 2018 ist nicht ausgenommen (lit a: „vor“ dem Stichtag). -/
example : (({ beispielInhalt ⟨2018, 9, 23⟩ ⟨2018, 9, 23⟩ with buerodatei := true })).ausnahmeDatum = false := by decide
/-- Beispiel: Aufgezeichnetes Medium vor dem 23. September 2020 ausgenommen, am Stichtag nicht. -/
example : (({ beispielInhalt ⟨2020, 9, 22⟩ ⟨2020, 9, 22⟩ with aufgezeichnet := true })).ausnahmeDatum = true := by decide
example : (({ beispielInhalt ⟨2020, 9, 23⟩ ⟨2020, 9, 23⟩ with aufgezeichnet := true })).ausnahmeDatum = false := by decide
/-- Beispiel: Mobile Anwendung: Anforderungen ab dem 23. Juni 2021 (§ 10 Z 3). -/
example : (({ beispielInhalt ⟨2019, 1, 1⟩ ⟨2019, 1, 1⟩ with art := .mobileApp })).pflicht ⟨2021, 6, 22⟩ = .nein := by decide
example : (({ beispielInhalt ⟨2019, 1, 1⟩ ⟨2019, 1, 1⟩ with art := .mobileApp })).pflicht ⟨2021, 6, 23⟩ = .ja := by decide
/-- Beispiel: Eine andere Ausnahme (lit d, e, f, h) schlägt die Pflicht; `offen` lässt sie offen. -/
example : (({ beispielInhalt ⟨2019, 10, 1⟩ ⟨2019, 10, 1⟩ with andereAusnahme := .ja })).pflicht ⟨2026, 12, 29⟩ = .nein := by decide
example : (({ beispielInhalt ⟨2019, 10, 1⟩ ⟨2019, 10, 1⟩ with andereAusnahme := .offen })).pflicht ⟨2026, 12, 29⟩ = .offen := by decide
/-- Beispiel: Endet die Frist an einem Werktag (Donnerstag, 4. März 2027), ist der Tag danach zu spät. Endet sie am Sonntag, 28.
    Februar 2027, ist der 2. März zu spät. -/
example : antwortInFrist ⟨2027, 1, 4⟩ ⟨2027, 3, 5⟩ = .nein := by decide +kernel
example : antwortInFrist ⟨2026, 12, 29⟩ ⟨2027, 3, 2⟩ = .nein := by decide +kernel
/-- Beispiel: Frühjahr 2020: bald nach dem Ende `offen`, Jahre später `nein`. -/
example : antwortInFrist ⟨2020, 3, 1⟩ ⟨2020, 6, 1⟩ = .offen := by decide +kernel
example : antwortInFrist ⟨2020, 3, 1⟩ ⟨2030, 1, 1⟩ = .nein := by decide +kernel

end AustrianLawLean.WZG
