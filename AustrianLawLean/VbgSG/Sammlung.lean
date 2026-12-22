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

## Rechtsprechung

Suche im RIS am 23. Dezember 2026: Suchwort ‚Sammlungsgesetz‘ in den Entscheidungstexten (Justiz, VfGH, VwGH, Landesverwaltungsgerichte) und
Norm ‚SammlungsG‘ (VfGH, VwGH, Landesverwaltungsgerichte; auch mit dem Zusatz jedes Landes). Weitere Treffer betreffen das niederösterreichische
und das oberösterreichische Gesetz, darunter VfGH 4. 10. 1967, G 5, 6/67, und VwGH 28. 11. 1967, 1411/66 (Kompetenz beim Aufruf zum Warenkauf).

* **VwGH 16. 1. 1968, 0266/67** (ECLI:AT:VWGH:1968:1967000266.X02, zu § 2 lit b des Vorarlberger Sammlungsgesetzes 1948, also zu einer früheren Fassung): Zum
  Vertrieb von Waren gehört jede mit dem Absatz zusammenhängende Maßnahme, auch das Ausfüllen eines Bestellscheins. Der geltende § 2 lit b nennt den
  Kauf und die Bestellung von Waren selbst.
* Ebenda (ECLI:AT:VWGH:1968:1967000266.X01): Die Anwendung auf den Vertrieb periodischer Druckschriften ist nicht verfassungswidrig.

## Befunde

* `ohne_bewilligung_verboten`: Eine öffentliche Sammlung ohne Bewilligung und ohne Ausnahme nach § 3 ist verboten (§ 1 Abs 1, § 9 Abs 1 lit a).
* `auslandsbezug_bewilligungspflichtig`: Auch eine Sammlung außerhalb des Landes braucht die Bewilligung, wenn sie vom Land aus
  veranlasst und geleitet wird (§ 1 Abs 2). Die Tatsache ‚vom Land aus veranlasst und geleitet‘ ist Eingabe.
* `erteilung_nur_bei_allen_ja`: Die Erteilung ist eine Kann-Vorschrift („kann erteilt werden, wenn“). `ja` im Modell heißt nur, dass
  alle drei Voraussetzungen bejaht sind; eine Pflicht zur Erteilung entsteht daraus nicht. Die Befugnis, trotz erfüllter
  Voraussetzungen nicht zu erteilen, ist nicht ausgerechnet.
* `ankuendigung_vor_bewilligung_verboten`: Vor der Bewilligung ist die öffentliche Ankündigung einer bewilligungspflichtigen
  Sammlung unzulässig (§ 4 Abs 2).
* `mindestalter_vierzehn`: Die Bewilligung hat die Vorgabe „mindestens das 14. Lebensjahr vollendet“ zu enthalten (§ 5 Abs 2 lit c).
  Die Funktion bildet nur den Vergleich der Altersjahre ab; die Regel für die Sammlerin selbst steht in der Bewilligung.

## Nicht modelliert

* § 2 lit a und b im Einzelnen (Begriffe „Verpflichtung“, „unmittelbare Einwirkung“): als Tatsache „öffentlich“ zusammengefasst.
* § 3 Abs 1 lit a bis k im Einzelnen (mit ihren Bedingungen, etwa Schulgebäude in lit c, Eintrittsgeld in lit h, Allgemeinheit des Aufrufs in lit j): als Tatsache
  „ausgenommen“ zusammengefasst.
* § 3 Abs 2 (die Bestimmungen über das Betteln bleiben unberührt): nicht modelliert.
* § 5 (außer Abs 2 lit c): Zuständigkeit, Inhalt der Bewilligung, Anordnungen und Untersagung nach Abs 3 (`bewilligt` meint eine
  aufrechte Bewilligung), Vorlage nach Abs 4: nicht modelliert.
* § 6 (Rechenschaft), § 7 (Einsicht, Verwaltung durch Verwalter) und § 8 (eigener Wirkungsbereich): nicht modelliert.
* § 9 Abs 1 lit b bis d, Abs 3 (Versuch), Abs 4 (Verfall und Geldstrafe an seiner Stelle): nicht modelliert.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: §§ 1, 3, 4, 5, 9 VbgSG | `auslandsbezug_bewilligungspflichtig`, `mindestalter_vierzehn`, `erteilung_nur_bei_allen_ja`


namespace AustrianLawLean.VbgSG.Sammlung

open AustrianLawLean.Grundlagen.Wertung

/-- Tatsachen über eine Sammlung. Pflichtfelder, ohne Voreinstellung. -/
structure Sammlung where
  /-- öffentliche Sammlung nach § 2 lit a oder b -/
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
def bewilligungspflichtig (s : Sammlung) : Bool :=
  s.oeffentlich && !s.ausgenommen && (s.imLand || s.vomLandAusVeranlasstUndGeleitet)

/-- Verbotsfreiheit nach § 1 und § 3: `ja`, wenn das Gesetz nicht entgegensteht (nicht öffentlich, ausgenommen, nicht im Land
    veranlasst, oder bewilligt); `nein`, wenn eine bewilligungspflichtige Sammlung ohne Bewilligung vorliegt. -/
def verbotFrei (s : Sammlung) : Wertung :=
  if bewilligungspflichtig s then (if s.bewilligt then .ja else .nein) else .ja

/-- Befund `ohne_bewilligung_verboten`: eine bewilligungspflichtige Sammlung ohne Bewilligung ist verboten. -/
theorem ohne_bewilligung_verboten (s : Sammlung) (h : bewilligungspflichtig s = true) (hb : s.bewilligt = false) :
    verbotFrei s = .nein := by
  simp [verbotFrei, h, hb]

/-- Befund `auslandsbezug_bewilligungspflichtig`: eine öffentliche, nicht ausgenommene Sammlung außerhalb des Landes, vom Land aus
    veranlasst und geleitet, braucht die Bewilligung (die Gegenrichtung zeigt `fremd_nicht_bewilligungspflichtig`). -/
theorem auslandsbezug_bewilligungspflichtig (s : Sammlung) (h1 : s.oeffentlich = true) (h2 : s.ausgenommen = false)
    (h3 : s.imLand = false) (h4 : s.vomLandAusVeranlasstUndGeleitet = true) : bewilligungspflichtig s = true := by
  simp [bewilligungspflichtig, h1, h2, h3, h4]

/-- Befund: Eine Sammlung außerhalb des Landes, die nicht vom Land aus veranlasst und geleitet wird, ist nicht bewilligungspflichtig. -/
theorem fremd_nicht_bewilligungspflichtig : bewilligungspflichtig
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

/-- Ergebnis der Erteilung: `ja` nur, wenn alle drei Voraussetzungen bejaht sind; ein `nein` bei einer genügt. Die Befugnis, auch
    bei erfüllten Voraussetzungen nicht zu erteilen, ist nicht ausgerechnet: `ja` heißt „Voraussetzungen erfüllt“, nicht „muss erteilt
    werden“. -/
def Erteilung.ergebnis (e : Erteilung) : Wertung :=
  Wertung.und e.beduerfnis (Wertung.und e.gewaehr e.ruecksichten)

/-- Befund `erteilung_nur_bei_allen_ja`: `ja` genau dann, wenn alle drei Voraussetzungen bejaht sind. -/
theorem erteilung_nur_bei_allen_ja (e : Erteilung) :
    e.ergebnis = .ja ↔ e.beduerfnis = .ja ∧ e.gewaehr = .ja ∧ e.ruecksichten = .ja := by
  cases e with
  | mk a b c => cases a <;> cases b <;> cases c <;> decide

example : (Erteilung.mk .ja .nein .ja).ergebnis = .nein ∧ (Erteilung.mk .ja .ja .nein).ergebnis = .nein ∧
    (Erteilung.mk .ja .offen .ja).ergebnis = .offen ∧ (Erteilung.mk .ja .ja .ja).ergebnis = .ja := by
  decide

/-- § 4 Abs 2: Vor Erteilung der Bewilligung ist die öffentliche Ankündigung unzulässig. Für nicht bewilligungspflichtige
    Sammlungen gilt das nicht. -/
def ankuendigungZulaessig (s : Sammlung) (angekuendigt : Bool) : Bool :=
  !angekuendigt || !bewilligungspflichtig s || s.bewilligt

/-- Befund `ankuendigung_vor_bewilligung_verboten`. -/
theorem ankuendigung_vor_bewilligung_verboten (s : Sammlung) (h : bewilligungspflichtig s = true) (hb : s.bewilligt = false) :
    ankuendigungZulaessig s true = false := by
  simp [ankuendigungZulaessig, h, hb]

example : ankuendigungZulaessig ⟨true, false, true, false, false⟩ true = false ∧
    ankuendigungZulaessig ⟨true, true, true, false, false⟩ true = true := by
  decide

/-- § 5 Abs 2 lit c: Die Bewilligung muss die Vorgabe „mindestens das 14. Lebensjahr vollendet“ enthalten. Vollendete Jahre
    (Nat). Ausgewiesen: die Funktion vergleicht nur das Alter. -/
def sammlerAlterVorgabeErfuellt (alter : Nat) : Bool := 14 ≤ alter

/-- Befund `mindestalter_vierzehn`: mit dreizehn Jahren ist die Vorgabe nicht erfüllt, mit vierzehn Jahren ja. -/
theorem mindestalter_vierzehn : sammlerAlterVorgabeErfuellt 13 = false ∧ sammlerAlterVorgabeErfuellt 14 = true := by
  decide

/-- § 9 Abs 2: Geldstrafe bis zu 700 Euro, in ganzen Cent (Stand RIS 22. Dezember 2026). -/
def geldstrafeMaxCent : Nat := 70000

/-- Beispiel: Straßensammlung in Bregenz ohne Bewilligung. -/
def beispielOhne : Sammlung := ⟨true, false, true, false, false⟩

/-- Beispiel: Sammlung im Land mit Bewilligung. -/
def beispielBewilligt : Sammlung := ⟨true, false, true, false, true⟩

example : verbotFrei beispielOhne = .nein ∧ verbotFrei beispielBewilligt = .ja := by decide

theorem geldstrafe_cent : geldstrafeMaxCent = 70000 := rfl

end AustrianLawLean.VbgSG.Sammlung
