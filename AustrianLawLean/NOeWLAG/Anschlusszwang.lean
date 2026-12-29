import AustrianLawLean.Grundlagen.Datum

open AustrianLawLean.Grundlagen (Datum)

/-!
# NÖ Wasserleitungsanschlussgesetz: Anschlusszwang (§ 1 Abs 1, § 2 Abs 1)

Keine Rechtsauskunft. Siehe README.

Quelle: RIS, NÖ Wasserleitungsanschlußgesetz (Gesetzesnummer 20000582), Gesamtfassung abgerufen am 29. Dezember 2026.
Dokumente: § 1 `LNO40021104`, § 2 `LNO40021105`. Frühere Fassungen (1. Jänner 2015 bis 6. Dezember 2016): § 1 `LNO40004210`,
§ 2 `LNO40004211`.

## Geltungsbeginn

Die geltende Fassung gilt seit 7. Dezember 2016. Die frühere unterscheidet sich in § 2 Abs 1 nicht (in Abs 3 andere Fachleute
für den Befund), in § 1 Abs 1 nur im Verweis („folgender Bestimmungen“ statt „der §§ 2 und 2a“). `anschlusszwangAm` gilt daher
ab 1. Jänner 2015 (ältestes im RIS geführtes Datum); davor ist das Ergebnis `offen`.

## Wortlaut

**§ 1 Abs 1 NÖ WLAG:** „Der Wasserbedarf in Gebäuden mit Aufenthaltsräumen ist im Versorgungsbereich (§ 8 Abs. 2 Z 1) eines gemeinnützigen öffentlichen Wasserversorgungsunternehmens nach Maßgabe der §§ 2 und 2a ausschließlich aus dessen Wasserversorgungsanlage zu decken (Anschlußzwang).“

**§ 2 Abs 1 Z 3 NÖ WLAG:** „Liegenschaften, deren Grenze vom nächstgelegenen Wasserhauptrohrstrang mehr als 50 m entfernt ist“ (der Anschlusszwang besteht dort nicht).

## Lesarten

* „Der Anschlußzwang … besteht nicht für …“ ist eine Ausnahme vom Zwang: Die Ausnahme wirkt nach dem Wortlaut, die
  Feststellung durch Bescheid (§ 2 Abs 2) ist ein Verfahrensschritt und nicht modelliert. Das Modell fragt also nach dem
  Tatbestand, nicht nach dem Bescheid.
* Z 6 befreit nach dem Wortlaut nur „für den Wasserbedarf zu Betriebszwecken“: Die Frage wird je Bedarf gestellt (`bedarf`), für
  den Haushaltsbedarf wirkt Z 6 nicht. Z 5 befreit die genannten Anlagen nur, „soweit“ der Bedarf der anderen Liegenschaften
  sonst nicht gedeckt werden kann: Steht Z 5 fest und keine andere Ausnahme, ist das Ergebnis `nurSoweit`, nicht „kein Zwang“.
* Z 2 setzt voraus, dass auf die eigene Anlage § 4 Abs 2 nicht zutrifft (keine wirtschaftliche Bedrohung des Unternehmens);
  das ist die Eingabe `z2Bedrohung`.
* Die Ausnahmen Z 1, Z 2, Z 4, Z 5 und Z 6 enthalten Wertungen (‚Gesundheit nicht gefährden‘, ‚unverhältnismäßig hohe Kosten‘, ‚soweit … nicht gedeckt werden kann‘). Diese stehen als Eingabe je Ausnahme (`Option Bool`, `none` =
  nicht geklärt) und werden nicht vom Modell beurteilt. Ist eine Ausnahme ungeklärt und keine andere Ausnahme
  feststeht, ist das Ergebnis `offen`.
* „mehr als 50 m“ ist ein echter Grenzwert: Eine Entfernung von genau 50 m befreit nicht (Abstand in Zentimetern).

## Rechtsprechung

Abgefragt unter dem Gesetzesnamen bis 2016 (‚WasserleitungsanschlußG NÖ 1978‘): Vwgh 27 Treffer, Lvwg 36, Vfgh 1. Im
Zwischenspeicher liegen die Texte von 14 Einträgen; nur diese sind gelesen. Für die Kernbestimmungen § 1 und § 2 zwei Rechtssätze:

* LVwG Niederösterreich, 5. September 2020, LVwG-AV-213/001-2020, ECLI:AT:LVWGNI:2020:LVwG.AV.213.001.2020 (zu § 2): »Falls eine Ausnahme von der Anschlusspflicht gegeben ist, ist dies über Antrag mit Bescheid festzustellen«. Der Rechtssatz sagt nicht, ob die Ausnahme auch ohne Bescheid wirkt; dass sie das tut, ist die Lesart des Modells nach dem Wortlaut („besteht nicht“).
* VwGH Ro 2021/07/0001, 20. April 2021, ECLI:AT:VWGH:2021:RO2021070001.J03 (zu § 1 Abs 3, Fassung 1978, Wortlaut gleich der geltenden Fassung): »Ist der Zweck einer Wasserversorgungsanlage auf die Versorgung gemeindeeigener Objekte und Erfüllung schadenersatzrechtlicher Verpflichtungen beschränkt, so fehlt es am Kriterium der Öffentlichkeit«. Das Modell führt die Öffentlichkeit als Eingabe (`unternehmenGemeinnuetzigOeffentlich`) und entscheidet sie nicht selbst; eine Anlage, die nur eigene Objekte versorgt, fällt nach diesem Rechtssatz nicht unter das Gesetz (Eingabe `false`).

## Befunde

* `grenze_50m_zwang` und `grenze_50m_plus_1cm_befreit`: Genau 50 m ergibt Anschlusszwang, 50 m und ein Zentimeter nicht.
* `feststehend_schlaegt_offen_noeAnschluss`: Zum Beispiel ergeben 60 m „kein Zwang“, auch wenn die Ausnahme Z 1 ungeklärt ist.
* `ausnahme_wirkt_ohne_wertung`: Zum Beispiel befreit die feststehende Ausnahme Z 4, auch wenn Z 1 und Z 2 ungeklärt
  sind. Z 5 befreit nur „soweit“, Z 2 nur ohne Bedrohung des Unternehmens, Z 6 nur den Betriebsbedarf.
* `betriebsausnahme_nicht_fuer_haushalt`: Z 6 befreit den Haushaltsbedarf nicht.
* `besteht_nur_ohne_feststehende_ausnahme`: Ein Zwang besteht nur, wenn keine Ausnahme feststeht.

## Nicht modelliert

* § 1 Abs 2 und 3 (Gemeinnützigkeit, Öffentlichkeit eines Unternehmens): als Eingabe `unternehmenGemeinnuetzigOeffentlich`,
  nicht aus Gebühren und Aufwand berechnet.
* § 1 Abs 1 („Wasserbedarf … ausschließlich“): Der Zwang wird als Tatbestand gelesen; wie viel Wasser tatsächlich bezogen wird, ist nicht modelliert.
* § 2 Abs 2 bis 4 (Bescheid über das Nichtbestehen, Wasseruntersuchungsbefund, fünfjährige Vorlage des Befunds und Auflassung): Verfahren
  und Befund; die Wirkung des Befunds (Entscheidung nach § 3 bei Gesundheitsgefahr) ist nicht modelliert.
* § 3 (Auflassung), § 4 (Errichtung eigener Anlagen, Frist acht Wochen), § 5 (Versorgungspflicht), § 6 bis § 9
  (Pflichten, Wasserleitungsordnung, Einschränkungen), § 10 (Behörde: Gemeindeorgan oder Organ des Gemeindeverbandes,
  ohne Prüfung des Versorgungsgebiets), § 11 (eigener Wirkungsbereich): Verfahren und Pflichten, nicht modelliert.
* Die WC-Spülungen nach § 2a: `NOeWLAG/WCSpuelung.lean`.
* Die Strafen nach § 12: `NOeWLAG/Strafen.lean`.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: §§ 1, 2 NÖ WLAG | `grenze_50m_zwang`, `feststehend_schlaegt_offen_noeAnschluss`

namespace AustrianLawLean.NOeWLAG.Anschlusszwang

/-- Ergebnis der Prüfung, ob der Anschlusszwang nach § 1 Abs 1 besteht.
    `besteht`: alle Tatbestandsmerkmale erfüllt und keine Ausnahme nach § 2 Abs 1 geklärt.
    `nichtBesteht`: ein Tatbestandsmerkmal fehlt, die Entfernung ist über 50 m, oder eine Ausnahme steht fest.
    `nurSoweit`: nur Z 5 steht fest; der Zwang entfällt nach dem Wortlaut nur, „soweit“ der Bedarf der anderen sonst
    nicht gedeckt werden kann.
    `offen`: sonst, wenn eine Ausnahme-Wertung ungeklärt ist. -/
inductive Ergebnis where
  | besteht
  | nichtBesteht
  | nurSoweit
  | offen
  deriving DecidableEq, Repr

/-- § 2 Abs 1 Z 6: Der Wasserbedarf, um den es geht. -/
inductive Bedarf where
  | haushalt
  | betrieb
  deriving DecidableEq, Repr

/-- Tatsachen zu einer Liegenschaft. Jedes Feld ist Pflicht (keine stille Voreinstellung). -/
structure Liegenschaft where
  /-- § 1 Abs 1: Gebäude mit Aufenthaltsräumen. -/
  aufenthaltsraeume : Bool
  /-- § 1 Abs 1: im Versorgungsbereich (§ 8 Abs 2 Z 1) des Unternehmens. -/
  imVersorgungsbereich : Bool
  /-- § 1 Abs 2 und 3: gemeinnütziges, öffentliches Wasserversorgungsunternehmen. -/
  unternehmenGemeinnuetzigOeffentlich : Bool
  /-- § 2 Abs 1 Z 6: welcher Wasserbedarf gefragt ist. -/
  bedarf : Bedarf
  /-- § 2 Abs 1 Z 3: Abstand der Grenze vom nächstgelegenen Wasserhauptrohrstrang in Zentimetern. -/
  abstandCm : Nat
  /-- § 2 Abs 1 Z 1: im Zeitpunkt der Inbetriebnahme der öffentlichen Anlage bereits bestehende eigene Anlage, die den Bedarf
      deckt und deren Weiterbenutzung die Gesundheit nicht gefährden kann. -/
  z1 : Option Bool
  /-- § 2 Abs 1 Z 2: nach Inbetriebnahme genutzte eigene Anlage, die den Bedarf deckt und deren Benutzung die Gesundheit nicht
      gefährden kann. -/
  z2 : Option Bool
  /-- § 2 Abs 1 Z 2 iVm § 4 Abs 2: die eigene Anlage kann den Bestand des Unternehmens wirtschaftlich bedrohen. -/
  z2Bedrohung : Option Bool
  /-- § 2 Abs 1 Z 4: Anschluss technisch nicht möglich oder nur mit unverhältnismäßig hohen Kosten. -/
  z4 : Option Bool
  /-- § 2 Abs 1 Z 5: gewerbliche und industrielle Anlagen, Bergbauanlagen, landwirtschaftliche Betriebe, Anstalten einer
      Gebietskörperschaft, durch deren Belieferung der Bedarf der anderen nicht gedeckt werden kann. -/
  z5 : Option Bool
  /-- § 2 Abs 1 Z 6: die eigene Anlage für den Betriebsbedarf kann die Gesundheit nicht gefährden. -/
  z6 : Option Bool

namespace Liegenschaft

/-- Beispiel für alle Tatbestandsmerkmale erfüllt, keine Ausnahme; Entfernung als Parameter. -/
def muster (abstand : Nat) : Liegenschaft :=
  { aufenthaltsraeume := true, imVersorgungsbereich := true,
    unternehmenGemeinnuetzigOeffentlich := true, bedarf := .haushalt, abstandCm := abstand,
    z1 := some false, z2 := some false, z2Bedrohung := some false, z4 := some false, z5 := some false, z6 := some false }

end Liegenschaft

/-- § 2 Abs 1 Z 3: Grenze mehr als 50 m vom Hauptrohrstrang entfernt (5 000 cm). -/
def abstandBefreit (l : Liegenschaft) : Bool := decide (5000 < l.abstandCm)

/-- Kleene-Und: `some false` gewinnt, `some true` nur bei beiden Seiten `some true`, sonst ungeklärt. -/
def und3 : Option Bool → Option Bool → Option Bool
  | some false, _ => some false
  | _, some false => some false
  | some true, some true => some true
  | _, _ => none

/-- § 2 Abs 1 Z 2: gesundheitlich unbedenklich und keine wirtschaftliche Bedrohung nach § 4 Abs 2. -/
def z2Wirksam (l : Liegenschaft) : Option Bool := und3 l.z2 (l.z2Bedrohung.map (!·))

/-- § 2 Abs 1 Z 6: wirkt nur für den Bedarf zu Betriebszwecken. -/
def z6Wirksam (l : Liegenschaft) : Option Bool :=
  match l.bedarf with
  | .haushalt => some false
  | .betrieb => l.z6

/-- Die Ausnahmen, die den Zwang ganz aufheben (§ 2 Abs 1 Z 1, 2, 4 und, für den Betriebsbedarf, Z 6). -/
def ausnahmen (l : Liegenschaft) : List (Option Bool) := [l.z1, z2Wirksam l, l.z4, z6Wirksam l]

/-- § 1 Abs 1 mit § 2 Abs 1: Tatbestand, dann die feststehende Entfernung, dann die feststehenden Ausnahmen, dann
    die ungeklärten (auch Z 5), zuletzt Z 5 („soweit“). Feststehendes schlägt Ungeklärtes. -/
def anschlusszwang (l : Liegenschaft) : Ergebnis :=
  if !(l.aufenthaltsraeume && l.imVersorgungsbereich && l.unternehmenGemeinnuetzigOeffentlich) then .nichtBesteht
  else if abstandBefreit l then .nichtBesteht
  else if (ausnahmen l).any (· == some true) then .nichtBesteht
  else if (ausnahmen l).any (· == none) || l.z5 == none then .offen
  else if l.z5 == some true then .nurSoweit
  else .besteht

/-- Grenze: genau 50 m (5 000 cm) bleibt im Zwang, nicht befreit. -/
theorem grenze_50m_zwang : abstandBefreit (Liegenschaft.muster 5000) = false ∧
    anschlusszwang (Liegenschaft.muster 5000) = .besteht := by
  decide

/-- Grenze: 50 m und ein Zentimeter ist befreit. -/
theorem grenze_50m_plus_1cm_befreit : abstandBefreit (Liegenschaft.muster 5001) = true ∧
    anschlusszwang (Liegenschaft.muster 5001) = .nichtBesteht := by
  decide

/-- Feststehend schlägt offen: über 50 m, eine Wertung ungeklärt, Ergebnis „kein Zwang“. -/
theorem feststehend_schlaegt_offen_noeAnschluss :
    anschlusszwang { Liegenschaft.muster 6000 with z1 := none } = .nichtBesteht := by
  decide

/-- Ungeklärte Wertung, Entfernung im Rahmen: das Ergebnis ist offen. -/
theorem ungeklaert_offen_noeAnschluss :
    anschlusszwang { Liegenschaft.muster 4000 with z2 := none } = .offen := by
  decide

/-- Am Beispiel: Die feststehende Ausnahme Z 4 befreit, auch wenn Z 1 und Z 2 ungeklärt sind. -/
theorem ausnahme_wirkt_ohne_wertung :
    anschlusszwang { Liegenschaft.muster 4000 with z4 := some true, z1 := none, z2 := none } = .nichtBesteht := by
  decide

/-- Z 6 gilt nur für den Betriebsbedarf: für den Haushaltsbedarf bleibt der Zwang. -/
theorem betriebsausnahme_nicht_fuer_haushalt :
    anschlusszwang { Liegenschaft.muster 4000 with z6 := some true } = .besteht ∧
    anschlusszwang { Liegenschaft.muster 4000 with bedarf := .betrieb, z6 := some true } = .nichtBesteht := by
  decide

/-- Z 5 allein hebt den Zwang nur „soweit“ auf. -/
theorem z5_nur_soweit : anschlusszwang { Liegenschaft.muster 4000 with z5 := some true } = .nurSoweit := by
  decide

/-- Z 2: Eine wirtschaftliche Bedrohung des Unternehmens (§ 4 Abs 2) schließt die Ausnahme aus. -/
theorem z2_scheitert_an_bedrohung :
    anschlusszwang { Liegenschaft.muster 4000 with z2 := some true } = .nichtBesteht ∧
    anschlusszwang { Liegenschaft.muster 4000 with z2 := some true, z2Bedrohung := some true } = .besteht := by
  decide

/-- Fehlt der Tatbestand (Gebäude ohne Aufenthaltsräume), besteht kein Zwang, auch bei ungeklärten Ausnahmen. -/
theorem tatbestand_fehlt :
    anschlusszwang { Liegenschaft.muster 4000 with aufenthaltsraeume := false, z1 := none } = .nichtBesteht := by
  decide

/-- Ein Zwang besteht nur, wenn keine Ausnahme feststeht. -/
theorem besteht_nur_ohne_feststehende_ausnahme (l : Liegenschaft)
    (h : anschlusszwang l = .besteht) : (ausnahmen l).any (· == some true) = false := by
  unfold anschlusszwang at h
  split at h
  · cases h
  · split at h
    · cases h
    · split at h
      · cases h
      · rename_i hn
        exact Bool.eq_false_iff.mpr hn

/-- Beispiel: alle Ausnahmen verneint (`some false`), 3 Meter Abstand: der Zwang besteht. -/
example : anschlusszwang (Liegenschaft.muster 300) = .besteht := by decide

/-- Ältestes geprüftes Fassungsdatum, ab dem § 2 Abs 1 gleich lautet (1. Jänner 2015). -/
def fassungAb : Datum := ⟨2015, 1, 1⟩

/-- Ergebnis für einen Stichtag (Tag der Tat, des Antrags): vor dem 1. Jänner 2015 (ältestes im RIS geführtes Datum) ist
    es ungeklärt (`offen`); die verglichene frühere Fassung ab diesem Tag rechnet wie die geltende. -/
def anschlusszwangAm (stichtag : Datum) (l : Liegenschaft) : Ergebnis :=
  if Datum.le fassungAb stichtag then anschlusszwang l else .offen

example : anschlusszwangAm ⟨2014, 12, 31⟩ (Liegenschaft.muster 300) = .offen := by decide
example : anschlusszwangAm ⟨2026, 12, 29⟩ (Liegenschaft.muster 300) = .besteht := by decide

end AustrianLawLean.NOeWLAG.Anschlusszwang
