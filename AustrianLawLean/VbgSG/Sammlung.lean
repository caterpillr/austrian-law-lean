import AustrianLawLean.Grundlagen.Sammlungsrecht
import AustrianLawLean.Grundlagen.Wertung

/-!
# Vorarlberger Sammlungsgesetz: Bewilligung, Auslandsbezug, Erteilung, Mindestalter und Strafen (§§ 1 bis 5, 9 VbgSG)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Landesrecht Vorarlberg, Fassung vom 22. Dezember 2026 (abgefragt über die Programmierschnittstelle), CC BY 4.0.
Sammlungsgesetz, LGBl. Nr. 48/1969, zuletzt geändert durch LGBl. Nr. 62/2013 (Gesetzesnummer `20000262`).
Dokumentnummern je Bestimmung in Klammern: § 1 (`LVB40003570`), § 2 (`LVB40003575`), § 3 (`LVB40003576`), § 4 (`LVB40003577`),
§ 5 (`LVB40003578`), § 9 (`LVB40003579`, Fassung LGBl. Nr. 58/2001 und 62/2013).

Zitate (wörtlich, mit […] gekürzt):
* **§ 1 Abs 1** (`LVB40003570`): „Öffentliche Sammlungen sind nur mit behördlicher Bewilligung gestattet.“
* **§ 1 Abs 2** (`LVB40003570`): „Dieser Bewilligung bedarf auch, wer eine öffentliche Sammlung außerhalb des Geltungsbereiches dieses
  Gesetzes durchführen will, wenn er sie vom Geltungsbereich dieses Gesetzes aus veranlasst und leitet.“
* **§ 2** (`LVB40003575`, Fassung LGBl. Nr. 57/1993): „Als öffentliche Sammlung im Sinne dieses Gesetzes gilt a) die an eine Mehrheit von
  Personen gerichtete Aufforderung zu Geld- oder Sachleistungen, für welche keine gesetzliche, satzungsmäßige oder vertragliche
  Verpflichtung gegeben ist […] b) die durch unmittelbare Einwirkung von Person zu Person erfolgende Aufforderung zum Kauf von Waren
  oder zur Bestellung von Waren oder Dienstleistungen mit dem Hinweis, dass der Ertrag ganz oder teilweise zu gemeinnützigen oder
  mildtätigen Zwecken verwendet wird […].“
* **§ 3 Abs 1** (`LVB40003576`): „Den Bestimmungen dieses Gesetzes unterliegen nicht a) Sammlungen, die für kirchliche Zwecke von einer
  gesetzlich anerkannten Kirche […] b) Sammlungen, die vom Bund, vom Land oder von einer Gemeinde veranstaltet werden, c) Sammlungen,
  die von Angehörigen einer Schule innerhalb des Schulgebäudes veranstaltet werden, d) […] g) Sammlungen, die durch Versenden von
  schriftlichen Aufforderungen oder durch Aufrufe auf Plakaten, in der Presse, über Film oder Rundfunk durchgeführt werden […].“
* **§ 3 Abs 1 lit i bis k** (`LVB40003576`): „i) die übliche Anwerbung unterstützender Mitglieder durch Vereine, j) Aufforderungen zu
  Spenden, solange sie ganz allgemein gehalten sind, also insbesondere keine näheren Angaben über die zur Entgegennahme der
  Spenden bestimmte Stelle enthalten, k) das Betteln.“
* **§ 4 Abs 1 und 2** (`LVB40003577`): „Die Bewilligung gemäß § 1 kann erteilt werden, wenn für die Sammlung ein hinreichendes öffentliches
  Bedürfnis vorliegt, ihre ordnungsmäßige Durchführung und die bestimmungsmäßige Verwendung ihres Ertrages gewährleistet ist und
  Rücksichten auf das Ansehen des Landes, den Tourismus, die Leistungsfähigkeit der Bevölkerung u.dgl. nicht dagegen stehen. (2) Die
  öffentliche Ankündigung einer Sammlung ist vor Erteilung der behördlichen Bewilligung unzulässig.“
* **§ 5 Abs 2 lit c** (`LVB40003578`): „Die Bewilligung hat schriftlich zu erfolgen und insbesondere festzulegen: […] c) die Vorgabe, dass
  die mit der Sammlung betrauten Personen mindestens das 14. Lebensjahr vollendet haben müssen […].“
* **§ 9 Abs 1 und 2** (`LVB40003579`, Fassung LGBl. Nr. 58/2001, 62/2013): „Eine Übertretung begeht, wer a) entgegen den Bestimmungen
  dieses Gesetzes eine öffentliche Sammlung durchführt oder den Bestimmungen des § 4 Abs. 2, § 5 Abs. 4 oder § 6 oder der erteilten
  Sammlungsbewilligung zuwiderhandelt […] (2) Übertretungen nach Abs. 1 sind von der Bezirkshauptmannschaft mit einer Geldstrafe bis zu
  700 Euro zu bestrafen.“
* **§ 9 Abs 4** (ebenda): „Der Ertrag einer nicht bewilligten Sammlung oder ein bestimmungswidrig verwendeter Sammlungsertrag sind für
  verfallen zu erklären.“

## Stichtag

Jede Funktion bekommt den Tag des Sachverhalts und antwortet vor dem 11. 12. 2013 nicht (`none`, `VbgSG.Sammlung.geltungsbeginn`): das späteste
Inkrafttreten der gebrauchten Paragraphen (§§ 3, 4, 5, 9 laut RIS-Metadaten, § 2 seit 3. 9. 1993, § 1 seit 22. 10. 1969).

## Rechtsprechung

Suche im RIS am 23. Dezember 2026: Suchwort ‚Sammlungsgesetz‘ in den Entscheidungstexten (Justiz, VfGH, VwGH, Landesverwaltungsgerichte) und
Norm ‚SammlungsG‘ (VfGH, VwGH, Landesverwaltungsgerichte; auch mit dem Zusatz jedes Landes). Weitere Treffer betreffen das niederösterreichische
und das oberösterreichische Gesetz, darunter VwGH 28. 11. 1967, 1411/66 (Kompetenz beim Aufruf zum Warenkauf); VfGH 4. 10. 1967, G 5, 6/67,
ist mit diesen Abfragen kein Treffer und wird nur im Rechtssatz zu 1411/66 zitiert.

* **VwGH 16. 1. 1968, 0266/67** (ECLI:AT:VWGH:1968:1967000266.X02, zu § 2 lit b des Vorarlberger Sammlungsgesetzes 1948, also zu einer früheren Fassung): Zum
  Vertrieb von Waren gehört jede mit dem Absatz zusammenhängende Maßnahme, auch das Ausfüllen eines Bestellscheins. Der geltende § 2 lit b nennt den
  Kauf und die Bestellung von Waren selbst.
* Ebenda (ECLI:AT:VWGH:1968:1967000266.X01): Die Anwendung auf den Vertrieb periodischer Druckschriften ist nicht verfassungswidrig.

## Befunde

* `vbg_ohne_bewilligung_verboten`: Eine öffentliche Sammlung ohne Bewilligung und ohne Ausnahme nach § 3 ist verboten (§ 1 Abs 1, § 9 Abs 1 lit a).
* `vbg_auslandsbezug_bewilligungspflichtig`: Auch eine Sammlung außerhalb des Landes braucht die Bewilligung, wenn sie vom Land aus
  veranlasst und geleitet wird (§ 1 Abs 2). Die Tatsache ‚vom Land aus veranlasst und geleitet‘ ist Eingabe.
* `vbg_erteilung_nur_bei_allen_ja`: Die Erteilung ist eine Kann-Vorschrift („kann erteilt werden, wenn“). Liegen alle drei
  Voraussetzungen vor, heißt der Ausgang `voraussetzungenErfuellt`, nie `zuErteilen`; die Befugnis, trotzdem nicht zu erteilen,
  ist nicht ausgerechnet.
* `vbg_ankuendigung_vor_bewilligung_verboten`: Vor der Bewilligung ist die öffentliche Ankündigung einer bewilligungspflichtigen
  Sammlung unzulässig (§ 4 Abs 2).
* `vbg_mindestalter_vierzehn`: Die Bewilligung hat die Vorgabe „mindestens das 14. Lebensjahr vollendet“ zu enthalten (§ 5 Abs 2 lit c).
  Die Funktion bildet nur den Vergleich der Altersjahre ab; die Regel für die Sammlerin selbst steht in der Bewilligung.

## Nicht modelliert

Ein Teil der folgenden Punkte (Ausnahmen im Einzelnen, Aufsicht, Strafen, Übergang) ist in `VbgSG.Pflichten` ergänzt; was dort
fehlt, steht in dessen Kopf.

* § 2 lit a und b im Einzelnen (Begriffe „Verpflichtung“, „unmittelbare Einwirkung“): als Tatsache „öffentlich“ zusammengefasst.
* § 3 Abs 1 lit a bis k im Einzelnen (mit ihren Bedingungen, etwa Schulgebäude in lit c, Eintrittsgeld in lit h, Allgemeinheit des Aufrufs in lit j): als Tatsache
  „ausgenommen“ zusammengefasst.
* Aufruf im Internet mit Kontonummer: § 3 Abs 1 lit g nimmt Versand, Plakat, Presse, Film und Rundfunk aus, nennt aber weder
  Internet noch E-Mail; lit j nimmt nur ganz allgemein gehaltene Aufrufe ohne Angabe der Empfangsstelle aus. Ob ein Aufruf im Netz
  mit Kontonummer bewilligungspflichtig ist, ist offen (`Grundlagen.Sammlungsrecht.netzaufrufBewilligungsfrei`); wer
  `oeffentlich` und `ausgenommen` setzt, entscheidet diese Auslegungsfrage selbst.
* § 3 Abs 2 (die Bestimmungen über das Betteln bleiben unberührt): nicht modelliert.
* § 5 (außer Abs 2 lit c): Zuständigkeit, Inhalt der Bewilligung, Anordnungen und Untersagung nach Abs 3 (`bewilligt` meint eine
  aufrechte Bewilligung), Vorlage nach Abs 4: nicht modelliert.
* § 6 (Rechenschaft), § 7 (Einsicht, Verwaltung durch Verwalter) und § 8 (eigener Wirkungsbereich): nicht modelliert.
* § 9 Abs 1 lit b bis d, Abs 3 (Versuch), Abs 4 (Verfall und Geldstrafe an seiner Stelle): nicht modelliert.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: §§ 1, 3, 4, 5, 9 VbgSG | `vbg_auslandsbezug_bewilligungspflichtig`, `vbg_mindestalter_vierzehn`, `vbg_erteilung_nur_bei_allen_ja`


namespace AustrianLawLean.VbgSG.Sammlung

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Fristende
open AustrianLawLean.Grundlagen.Sammlungsrecht

/-- Geltungsbeginn: 11. 12. 2013, das späteste Inkrafttreten der gebrauchten Paragraphen (§§ 3, 4, 5, 9; RIS-Metadaten). -/
def geltungsbeginn : Datum := ⟨2013, 12, 11⟩

/-- Tatsachen über eine Sammlung. Pflichtfelder, ohne Voreinstellung. -/
structure Sammlung where
  /-- öffentliche Sammlung nach § 2 lit a oder b. Ob ein Aufruf im Internet mit Kontonummer darunter fällt, ist offen (Kopf). -/
  oeffentlich : Bool
  /-- Ausnahme nach § 3 Abs 1 (kirchlich, Bund, Land, Gemeinde, Schule, Teilnehmer, Vereinsmitglieder, Betrieb, Hausbewohner,
      schriftlich oder über Medien, Spenden bei Veranstaltungen, Anwerbung unterstützender Mitglieder, ganz allgemein gehaltene
      Spendenaufrufe, Betteln; § 3 Abs 1 lit a bis k) -/
  ausgenommen : Bool
  /-- im Land veranstaltet (§ 1 Abs 1) -/
  imLand : Bool
  /-- außerhalb des Landes, aber vom Land aus veranlasst und geleitet (§ 1 Abs 2) -/
  vomLandAusVeranlasstUndGeleitet : Bool
  /-- Bewilligung nach § 5 liegt vor -/
  bewilligt : Bool

/-- Bewilligungspflicht nach § 1 Abs 1 und 2. -/
def pflichtRegel (s : Sammlung) : Bool :=
  s.oeffentlich && !s.ausgenommen && (s.imLand || s.vomLandAusVeranlasstUndGeleitet)

/-- Die Bewilligungspflicht am Tag `tag`. -/
def bewilligungspflichtig (tag : Datum) (s : Sammlung) : Option Bool := abGeltung geltungsbeginn tag (pflichtRegel s)

/-- Die Regel ohne Datum: `ja`, wenn das Gesetz nicht entgegensteht (nicht öffentlich, ausgenommen, nicht im Land veranlasst,
    oder bewilligt); `nein`, wenn eine bewilligungspflichtige Sammlung ohne Bewilligung vorliegt. -/
def verbotRegel (s : Sammlung) : Wertung :=
  if pflichtRegel s then (if s.bewilligt then .ja else .nein) else .ja

/-- Verbotsfreiheit am Tag `tag`; vor dem Geltungsbeginn keine Antwort. -/
def verbotFrei (tag : Datum) (s : Sammlung) : Option Wertung := abGeltung geltungsbeginn tag (verbotRegel s)

/-- Befund `vbg_ohne_bewilligung_verboten`: eine bewilligungspflichtige Sammlung ohne Bewilligung ist verboten. -/
theorem vbg_ohne_bewilligung_verboten (s : Sammlung) (h : pflichtRegel s = true) (hb : s.bewilligt = false) :
    verbotRegel s = .nein := by
  simp [verbotRegel, h, hb]

/-- Befund `vbg_auslandsbezug_bewilligungspflichtig`: eine öffentliche, nicht ausgenommene Sammlung außerhalb des Landes, vom Land
    aus veranlasst und geleitet, braucht die Bewilligung (die Gegenrichtung zeigt `vbg_fremd_nicht_bewilligungspflichtig`). -/
theorem vbg_auslandsbezug_bewilligungspflichtig (s : Sammlung) (h1 : s.oeffentlich = true) (h2 : s.ausgenommen = false)
    (h3 : s.imLand = false) (h4 : s.vomLandAusVeranlasstUndGeleitet = true) : pflichtRegel s = true := by
  simp [pflichtRegel, h1, h2, h3, h4]

/-- Befund: Eine Sammlung außerhalb des Landes, die nicht vom Land aus veranlasst und geleitet wird, ist nicht
    bewilligungspflichtig. -/
theorem vbg_fremd_nicht_bewilligungspflichtig : pflichtRegel
    { oeffentlich := true, ausgenommen := false, imLand := false, vomLandAusVeranlasstUndGeleitet := false, bewilligt := false } =
    false := by
  decide

/-- § 4 Abs 1: Erteilung „kann erteilt werden, wenn“: Die drei Voraussetzungen sind Wertungen. Eine Befugnis, keine Pflicht. -/
structure Erteilung where
  /-- hinreichendes öffentliches Bedürfnis (Wertung) -/
  beduerfnis : Wertung := .offen
  /-- ordnungsmäßige Durchführung und Verwendung gewährleistet (Wertung) -/
  gewaehr : Wertung := .offen
  /-- Rücksichten auf Ansehen, Tourismus, Leistungsfähigkeit stehen nicht entgegen (Wertung) -/
  ruecksichten : Wertung := .offen

/-- Fehlt eine Voraussetzung, ist nicht zu erteilen (die Befugnis hängt an ihnen); liegen alle vor, sind sie erfüllt. -/
def Erteilung.regel (e : Erteilung) : Erteilungsausgang :=
  Erteilungsausgang.aus .voraussetzungenErfuellt (Wertung.und e.beduerfnis (Wertung.und e.gewaehr e.ruecksichten))

/-- Der Erteilungsausgang am Tag `tag`. -/
def Erteilung.ergebnis (tag : Datum) (e : Erteilung) : Option Erteilungsausgang := abGeltung geltungsbeginn tag e.regel

/-- Befund `vbg_erteilung_nur_bei_allen_ja`: Die Voraussetzungen sind genau dann erfüllt, wenn alle drei bejaht sind. -/
theorem vbg_erteilung_nur_bei_allen_ja (e : Erteilung) :
    e.regel = .voraussetzungenErfuellt ↔ e.beduerfnis = .ja ∧ e.gewaehr = .ja ∧ e.ruecksichten = .ja := by
  cases e with
  | mk a b c => cases a <;> cases b <;> cases c <;> decide

example : (Erteilung.mk .ja .nein .ja).regel = .zuVersagen ∧ (Erteilung.mk .ja .ja .nein).regel = .zuVersagen ∧
    (Erteilung.mk .ja .offen .ja).regel = .offen ∧
    (Erteilung.mk .ja .ja .ja).ergebnis ⟨2013, 12, 11⟩ = some .voraussetzungenErfuellt ∧
    (Erteilung.mk .ja .ja .ja).ergebnis ⟨2013, 12, 10⟩ = none := by
  decide

/-- § 4 Abs 2: Vor Erteilung der Bewilligung ist die öffentliche Ankündigung unzulässig. Für nicht bewilligungspflichtige
    Sammlungen gilt das nicht. -/
def ankuendigungRegel (s : Sammlung) (angekuendigt : Bool) : Bool :=
  !angekuendigt || !pflichtRegel s || s.bewilligt

/-- Ist die Ankündigung am Tag `tag` zulässig? -/
def ankuendigungZulaessig (tag : Datum) (s : Sammlung) (angekuendigt : Bool) : Option Bool :=
  abGeltung geltungsbeginn tag (ankuendigungRegel s angekuendigt)

/-- Befund `vbg_ankuendigung_vor_bewilligung_verboten`. -/
theorem vbg_ankuendigung_vor_bewilligung_verboten (s : Sammlung) (h : pflichtRegel s = true) (hb : s.bewilligt = false) :
    ankuendigungRegel s true = false := by
  simp [ankuendigungRegel, h, hb]

example : ankuendigungZulaessig ⟨2013, 12, 11⟩ ⟨true, false, true, false, false⟩ true = some false ∧
    ankuendigungZulaessig ⟨2013, 12, 10⟩ ⟨true, false, true, false, false⟩ true = none ∧
    ankuendigungRegel ⟨true, true, true, false, false⟩ true = true := by
  decide

/-- § 5 Abs 2 lit c: Die Bewilligung muss die Vorgabe „mindestens das 14. Lebensjahr vollendet“ enthalten. Vollendete Jahre
    (Nat). Ausgewiesen: die Funktion vergleicht nur das Alter. -/
def alterRegel (alter : Nat) : Bool := 14 ≤ alter

/-- Erfüllt das Alter die Vorgabe der am Tag `tag` erteilten Bewilligung? -/
def sammlerAlterVorgabeErfuellt (tag : Datum) (alter : Nat) : Option Bool := abGeltung geltungsbeginn tag (alterRegel alter)

/-- Befund `vbg_mindestalter_vierzehn`: mit dreizehn Jahren ist die Vorgabe nicht erfüllt, mit vierzehn Jahren ja. -/
theorem vbg_mindestalter_vierzehn : alterRegel 13 = false ∧ alterRegel 14 = true := by
  decide

/-- § 9 Abs 2: Geldstrafe bis zu 700 Euro, in ganzen Cent. -/
def geldstrafeMaxCent (tag : Datum) : Option Nat := abGeltung geltungsbeginn tag 70000

/-- Beispiel: Straßensammlung in Bregenz ohne Bewilligung. -/
def beispielOhne : Sammlung := ⟨true, false, true, false, false⟩

/-- Beispiel: Sammlung im Land mit Bewilligung. -/
def beispielBewilligt : Sammlung := ⟨true, false, true, false, true⟩

example : verbotFrei ⟨2013, 12, 11⟩ beispielOhne = some .nein ∧ verbotFrei ⟨2013, 12, 10⟩ beispielOhne = none ∧
    verbotRegel beispielBewilligt = .ja ∧ bewilligungspflichtig ⟨2027, 5, 3⟩ beispielOhne = some true ∧
    sammlerAlterVorgabeErfuellt ⟨2027, 5, 3⟩ 14 = some true ∧
    geldstrafeMaxCent ⟨2013, 12, 11⟩ = some 70000 ∧ geldstrafeMaxCent ⟨2013, 12, 10⟩ = none := by
  decide

/-- Eine nicht öffentliche Sammlung ist ohne Bewilligung zulässig. -/
theorem vbg_nicht_oeffentlich_ja : verbotRegel ⟨false, false, true, false, false⟩ = .ja := by
  decide

end AustrianLawLean.VbgSG.Sammlung
