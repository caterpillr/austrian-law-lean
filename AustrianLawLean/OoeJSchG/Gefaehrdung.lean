import AustrianLawLean.OoeJSchG.Querschnitt
import AustrianLawLean.Grundlagen.Datum

/-!
# Oö. Jugendschutzgesetz 2001: jugendgefährdende Medien, Gegenstände und Dienstleistungen (§§ 9, 12, 13)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Landesrecht Oberösterreich, Gesetzesnummer 20000130, Fassung in Kraft am 31. Dezember 2026. § 9 `LOO40013925` (seit
1. November 2013), § 12 `LOO40024479`, § 13 `LOO40024480` (seit 15. Dezember 2023), § 2 `LOO40027111`. Das Gesetz tritt nach § 15
Abs 4 mit Ablauf des 31. Dezember 2028 außer Kraft. (CC BY 4.0)

Zitate (wörtlich, gekürzt mit …):
* **§ 9 Abs 1** (LOO40013925): „Inhalte von Medien … und Datenträgern sowie Gegenstände und Dienstleistungen, die Jugendliche in ihrer Entwicklung gefährden können, dürfen diesen nicht angeboten, vorgeführt, an diese weitergegeben oder sonst zugänglich gemacht werden. Eine Gefährdung ist insbesondere anzunehmen, wenn sie 1. kriminelle Handlungen von menschenverachtender Brutalität oder Gewaltdarstellungen verherrlichen oder 2. Menschen aus Gründen der ethnischen Zugehörigkeit, … diskriminieren oder 3. pornographische Darstellungen beinhalten.“
* **§ 9 Abs 3** (LOO40013925): „Wer … anbietet, vorführt, weitergibt oder zugänglich macht, hat durch geeignete Vorkehrungen … sicherzustellen, dass Jugendliche davon ausgeschlossen sind.“
* **§ 9 Abs 3a** (LOO40013925): „Jugendlichen ist der Erwerb, Besitz und Gebrauch von Medien, Datenträgern und Gegenständen sowie die Inanspruchnahme von Dienstleistungen gemäß Abs. 2 verboten.“
* **§ 12 Abs 1** (LOO40024479, Auszug): „… mit einer Geldstrafe bis zu 7.000 Euro und im Fall der Uneinbringlichkeit mit einer Ersatzfreiheitsstrafe bis zu sechs Wochen zu bestrafen, wer als Erwachsener … 4. gegen ein Verbot des § 9 Abs. 1 verstößt, 5. es unterlässt, Vorkehrungen gemäß § 9 Abs. 3 zu treffen.“ Abs 4: „Der Versuch ist strafbar.“
* **§ 13 Abs 1** (LOO40024480, Auszug): „Eine Verwaltungsübertretung begeht, wer als Jugendlicher … 8. gegen ein Verbot des § 9 Abs. 3a verstößt.“ Abs 1a: „Eine Verwaltungsübertretung wegen Erwerbs oder Besitzes gemäß Abs. 1 liegt nicht vor, wenn der Erwerb oder Besitz Folge eines Testkaufs gemäß § 6 ist.“
* **§ 13 Abs 8** (LOO40024480, Auszug): „… ist der Jugendliche nach Abs. 1 mit einer Geldstrafe bis zu 200 Euro, bei erschwerenden Umständen bis zu 300 Euro zu bestrafen. … Eine Ersatzfreiheitsstrafe darf nicht verhängt werden.“

## Lesarten

* **§ 9 Abs 3a** verbietet Erwerb, Besitz und Gebrauch nur für das, was die Landesregierung nach Abs 2 mit Verordnung als
  jugendgefährdend bezeichnet hat (Verordnung über aggressionsfördernde Spielapparate, `OoeSpielV/Aggression.lean`).
* **„insbesondere“** (§ 9 Abs 1): Außer den drei Fällen kann etwas gefährdend sein; liegt keiner vor, ist es `offen`.
* **Geldstrafe für Jugendliche** (§ 13 Abs 8): erst, wenn die soziale Leistung nach Abs 4 nicht in Frage kommt oder scheitert;
  vorher kann die Behörde nach Abs 2 absehen. Der Betrag ist deshalb nur eine Obergrenze.

* **Unter 14** (§ 4 Abs 1 VStG): Wer zur Tatzeit das 14. Lebensjahr noch nicht zurückgelegt hat, ist nicht strafbar. Das Verbot des § 9
  Abs 3a gilt trotzdem. Zwischen 14 und 18 fehlt die Zurechnung, wenn die nötige Reife aus besonderen Gründen fehlt (§ 4 Abs 2 VStG);
  gerechnet wird der Regelfall mit dieser Reife.

## Nicht modelliert

* Ersatzfreiheitsstrafe und Verfall (§ 13 Abs 9), Bescheid und Mitteilungen.

## Stellen ohne eigene Rechnung

@nicht-modelliert 20000130/p9@LOO40013925/abs2/satz1-2: Verordnungsermächtigung
@nicht-modelliert 20000130/p9@LOO40013925/abs1/s1/satz1-2: Änderungsvermerk
@nicht-modelliert 20000130/p9@LOO40013925/abs3/satz3: Änderungsvermerk
@nicht-modelliert 20000130/p9@LOO40013925/abs3a/satz2: Änderungsvermerk
@nicht-modelliert 20000130/p12@LOO40024479/abs1/s1/satz1-2: Änderungsvermerk
@nicht-modelliert 20000130/p12@LOO40024479/abs2/satz2-3: Änderungsvermerk
@nicht-modelliert 20000130/p12@LOO40024479/abs3/satz1-2: entfallen
@nicht-modelliert 20000130/p13@LOO40024480/abs1/satz1: Einleitungssatz, die Fälle stehen bei den Ziffern
@nicht-modelliert 20000130/p13@LOO40024480/abs1/s1/satz1-2: Änderungsvermerk
@nicht-modelliert 20000130/p13@LOO40024480/abs1a/satz2-3: Änderungsvermerk
@nicht-modelliert 20000130/p13@LOO40024480/abs8/satz5-6: Änderungsvermerk
@nicht-modelliert 20000130/p9@LOO40013925/abs3/satz2: Bescheid im Einzelfall
@nicht-modelliert 20000130/p12@LOO40024479/abs1/z1: Sorgfaltspflichten des § 4
@nicht-modelliert 20000130/p12@LOO40024479/abs1/z2: Pflichten des § 4 Abs 3
@nicht-modelliert 20000130/p12@LOO40024479/abs1/z3: Alkohol und Tabak, § 8 Abs 2
@nicht-modelliert 20000130/p12@LOO40024479/abs2/satz1: Ausnahme zum Alterscheck bei Alkohol und Tabak
@nicht-modelliert 20000130/p12@LOO40024479/abs5: Mitteilung an die Gewerbebehörde
@nicht-modelliert 20000130/p13@LOO40024480/abs1/z1-7: Verstöße gegen andere Verbote
@nicht-modelliert 20000130/p13@LOO40024480/abs2: Absehen vom Verfahren (Ermessen)
@nicht-modelliert 20000130/p13@LOO40024480/abs3: § 12 Abs 2 sinngemäß
@nicht-modelliert 20000130/p13@LOO40024480/abs4: soziale Leistung
@nicht-modelliert 20000130/p13@LOO40024480/abs5: Unfallfolgen bei sozialer Leistung
@nicht-modelliert 20000130/p13@LOO40024480/abs6: Rentenhöhe
@nicht-modelliert 20000130/p13@LOO40024480/abs7: Rentenantrag und Forderungsübergang
@nicht-modelliert 20000130/p13@LOO40024480/abs9: Verfall und Vernichtung
@nicht-modelliert 20000130/p13@LOO40024480/abs10: keine Strafverfügungen
-/
-- Modultabelle: §§ 9, 12 Abs 1 und 4, 13 Abs 1 Z 8, 1a und 8 Oö. JSchG 2001 | `jugendliche_erwerb_verboten`, `anbieten_nur_an_erwachsene`

namespace AustrianLawLean.OoeJSchG.Gefaehrdung

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.OoeJSchG (jung)

/-- § 9 in der Fassung seit 1. November 2013. -/
def ab9 : Datum := ⟨2013, 11, 1⟩

/-- Außerkrafttreten des Gesetzes mit Ablauf des 31. Dezember 2028 (§ 15 Abs 4). -/
def bis2028 : Datum := ⟨2028, 12, 31⟩

/-- Ob die Bestimmungen am Stichtag anzuwenden sind (sonst rechnet das Modell nicht). -/
def gilt (tag : Datum) : Bool := Datum.le ab9 tag && Datum.le tag bis2028

/-- § 9 Abs 1 Satz 2: verherrlicht Gewalt oder Brutalität (Z 1), diskriminiert (Z 2) oder ist pornographisch (Z 3): gefährdend;
sonst `offen` („insbesondere“).
    @key 20000130/p9/abs1/satz2
    @key 20000130/p9/abs1/z1
    @key 20000130/p9/abs1/z2
    @key 20000130/p9/abs1/z3 -/
def gefaehrdend (verherrlichtGewalt diskriminiert pornographisch : Wertung) : Wertung :=
  match oder verherrlichtGewalt (oder diskriminiert pornographisch) with
  | ja => ja
  | _ => offen

/-- § 9 Abs 1 Satz 1: Darf es einer Person im Alter `alter` nicht angeboten, vorgeführt, weitergegeben oder sonst zugänglich gemacht
werden? `ja` = verboten. Außerhalb der Geltung `offen`.
    @key 20000130/p9/abs1/satz1
    @key 20000130/p9/abs3/satz1 -/
def angebotVerboten (tag : Datum) (gefaehrdet : Wertung) (alter : Nat) : Wertung :=
  if gilt tag then und (ofBool (jung alter)) gefaehrdet else offen

/-- § 9 Abs 3a: Ist einer Person im Alter `alter` Erwerb, Besitz und Gebrauch verboten? `verordnet` sagt, ob die Sache nach Abs 2
von der Landesregierung als jugendgefährdend bezeichnet ist.
    @key 20000130/p9/abs3a/satz1 -/
def erwerbBesitzGebrauchVerboten (tag : Datum) (verordnet : Wertung) (alter : Nat) : Wertung :=
  if gilt tag then und (ofBool (jung alter)) verordnet else offen

/-- § 12 Abs 1: Höchstbetrag der Geldstrafe für Erwachsene in Cent. -/
def erwachsenerHoechststrafeCent : Nat := 700000

/-- § 12 Abs 1: Höchstdauer der Ersatzfreiheitsstrafe in Wochen. -/
def ersatzfreiheitsstrafeWochen : Nat := 6

/-- § 12 Abs 1 Z 4 und 5, Abs 4: Begeht ein Erwachsener eine Übertretung, weil er gefährdendes Material Jugendlichen zugänglich macht
(oder das versucht) oder die Vorkehrungen nach § 9 Abs 3 unterlässt?
    @key 20000130/p12/abs1/satz1
    @key 20000130/p12/abs1/z4
    @key 20000130/p12/abs1/z5
    @key 20000130/p12/abs4 -/
def erwachsenerStrafbar (tag : Datum) (alter : Nat) (angebotenOderVersucht : Bool) (vorkehrungenUnterlassen : Wertung)
    (gefaehrdet : Wertung) : Wertung :=
  if gilt tag then
    und (ofBool (!jung alter)) (und gefaehrdet (oder (ofBool angebotenOderVersucht) vorkehrungenUnterlassen))
  else offen

/-- § 13 Abs 1 Z 8 und Abs 1a mit § 4 Abs 1 VStG: Begeht der Jugendliche eine strafbare Verwaltungsübertretung? Ein Erwerb oder
Besitz, der Folge eines Testkaufs ist, ist keine; der Gebrauch wird nicht ausgenommen. Unter 14 ist niemand strafbar.
    @key 20000130/p13/abs1/z8
    @key 20000130/p13/abs1a/satz1 -/
def jugendlicherUebertretung (tag : Datum) (verordnet : Wertung) (alter : Nat) (nurErwerbOderBesitz testkauf : Bool) : Wertung :=
  if gilt tag then
    if alter < 14 || (nurErwerbOderBesitz && testkauf) then nein else erwerbBesitzGebrauchVerboten tag verordnet alter
  else offen

/-- § 13 Abs 8: Höchste Geldstrafe für Jugendliche in Cent.
    @key 20000130/p13/abs8/satz1
    @key 20000130/p13/abs8/satz2-4 -/
def jugendHoechststrafeCent (erschwerend : Bool) : Nat := if erschwerend then 30000 else 20000

/-- Ein Erwerbsverbot für Jugendliche gilt nur für Verordnetes und nur unter 18. -/
theorem jugendliche_erwerb_verboten :
    erwerbBesitzGebrauchVerboten ⟨2026, 12, 31⟩ ja 17 = ja ∧ erwerbBesitzGebrauchVerboten ⟨2026, 12, 31⟩ ja 18 = nein ∧
      erwerbBesitzGebrauchVerboten ⟨2026, 12, 31⟩ nein 12 = nein ∧ erwerbBesitzGebrauchVerboten ⟨2026, 12, 31⟩ offen 12 = offen := by
  decide

/-- Das Angebotsverbot erfasst nur Jugendliche; die drei Fälle sind „insbesondere“: liegt keiner vor, ist es offen. -/
theorem anbieten_nur_an_erwachsene :
    angebotVerboten ⟨2026, 12, 31⟩ ja 17 = ja ∧ angebotVerboten ⟨2026, 12, 31⟩ ja 18 = nein ∧ gefaehrdend ja nein nein = ja ∧
      gefaehrdend nein ja nein = ja ∧ gefaehrdend nein nein ja = ja ∧ gefaehrdend nein nein nein = offen := by decide

/-- Erwachsene: Zugänglichmachen oder unterlassene Vorkehrungen sind strafbar; Jugendliche trifft § 12 nicht; ohne beides nicht. -/
theorem erwachsene_strafbar :
    erwachsenerStrafbar ⟨2026, 12, 31⟩ 18 true nein ja = ja ∧ erwachsenerStrafbar ⟨2026, 12, 31⟩ 18 false ja ja = ja ∧
      erwachsenerStrafbar ⟨2026, 12, 31⟩ 18 false nein ja = nein ∧ erwachsenerStrafbar ⟨2026, 12, 31⟩ 17 true ja ja = nein ∧
      erwachsenerHoechststrafeCent = 700000 ∧ ersatzfreiheitsstrafeWochen = 6 := by decide

/-- Jugendliche: strafbar erst ab 14, das Verbot gilt auch davor; Testkauf schützt Erwerb und Besitz, nicht den Gebrauch; Höchststrafe 200, erschwerend 300 Euro. -/
theorem jugendliche_strafbar :
    jugendlicherUebertretung ⟨2026, 12, 31⟩ ja 16 true true = nein ∧ jugendlicherUebertretung ⟨2026, 12, 31⟩ ja 16 false true = ja ∧
      jugendlicherUebertretung ⟨2026, 12, 31⟩ ja 16 true false = ja ∧ jugendlicherUebertretung ⟨2026, 12, 31⟩ ja 18 false false = nein ∧
      jugendlicherUebertretung ⟨2026, 12, 31⟩ ja 13 false false = nein ∧ jugendlicherUebertretung ⟨2026, 12, 31⟩ ja 14 false false = ja ∧
      erwerbBesitzGebrauchVerboten ⟨2026, 12, 31⟩ ja 13 = ja ∧
      jugendHoechststrafeCent false = 20000 ∧ jugendHoechststrafeCent true = 30000 := by decide

/-- Vor dem 1. November 2013 und nach dem 31. Dezember 2028 rechnet das Modell nicht; die Randtage gelten. -/
theorem geltung_randtage :
    erwerbBesitzGebrauchVerboten ⟨2013, 10, 31⟩ ja 16 = offen ∧ erwerbBesitzGebrauchVerboten ⟨2013, 11, 1⟩ ja 16 = ja ∧
      erwerbBesitzGebrauchVerboten ⟨2028, 12, 31⟩ ja 16 = ja ∧ erwerbBesitzGebrauchVerboten ⟨2029, 1, 1⟩ ja 16 = offen ∧
      angebotVerboten ⟨2029, 1, 1⟩ ja 16 = offen ∧ erwachsenerStrafbar ⟨2029, 1, 1⟩ 30 true nein ja = offen ∧
      jugendlicherUebertretung ⟨2029, 1, 1⟩ ja 16 false false = offen := by decide

end AustrianLawLean.OoeJSchG.Gefaehrdung
