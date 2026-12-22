import AustrianLawLean.Grundlagen.Wertung

/-!
# Salzburger Sammlungsgesetz 1969: Bewilligung, Anzeige, Zuständigkeit, Festspielsperre und Strafen (§§ 1 bis 10 SbgSG)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Landesrecht Salzburg, Fassung vom 22. Dezember 2026 (abgefragt über die Programmierschnittstelle), CC BY 4.0.
Salzburger Sammlungsgesetz 1969, LGBl. Nr. 107/1969, zuletzt geändert durch LGBl. Nr. 46/2001 (Gesetzesnummer `10000178`).
Die Bestimmungen stehen im RIS in Fassungen je Paragraph; die Fassung nach der Wiederverlautbarung 1969 gilt mit den Änderungen
LGBl. Nr. 13/1979, 16/1999 und 46/2001 (§ 11). Dokumentnummern: § 1 (`LSB12002052`), § 2 (`LSB12002053`), § 3 (`LSB12014003`),
§ 4 (`LSB12002055`), § 6 (`LSB12002057`), § 7 (`LSB12002058`), § 8 (`LSB12002059`), § 10 (`LSB40002350`, Fassung LGBl. Nr. 46/2001).

Zitate (wörtlich, mit […] gekürzt):
* **§ 1** (`LSB12002052`): „Öffentliche Sammlungen sind nur zu wohltätigen, gemeinnützigen oder kulturellen Zwecken und nur dann
  statthaft, wenn die Erfüllung dieser Zwecke auf öffentliche Sammlungen angewiesen ist.“
* **§ 3 Abs 2** (`LSB12014003`): „Sammlungen der im Abs. 1 Z. 3 und 5 angeführten Art, die nicht auf einen bestimmten Personenkreis
  beschränkt sind, sind zwei Wochen vor ihrem Beginn anzuzeigen […]“
* **§ 4 Abs 1** (`LSB12002055`): „Die Veranstaltung einer öffentlichen Sammlung bedarf einer behördlichen Bewilligung
  (Bewilligungsbescheid). Sie wird nach freiem Ermessen der Behörde erteilt und ist nicht übertragbar; ein Anspruch auf die
  Erteilung der Bewilligung besteht nicht.“
* **§ 4 Abs 2** (`LSB12002055`): „[…] im Gesuch ist das im § 1 bezeichnete Erfordernis glaubhaft zu machen.“
* **§ 4 Abs 3** (`LSB12002055`): Zuständig sind a) der Bürgermeister, wenn der Zweck eine Angelegenheit betrifft, bezüglich der sich
  das Interesse nur auf die in der Gemeinde verkörperte örtliche Gemeinschaft beschränkt und wenn der Bereich der Sammlung nicht über
  das Gebiet der Gemeinde hinausreicht, b) die Bezirksverwaltungsbehörde, wenn der Bereich nicht über einen politischen Bezirk
  hinausreicht, ohne dass der Tatbestand der lit. a gegeben ist, c) die Landesregierung, wenn sich der Bereich über einen
  politischen Bezirk hinaus erstreckt.
* **§ 6 Abs 3** (`LSB12002057`): „Das Sammeln unter Berufung auf eine Befürwortung amtlicher Empfehlungen ist unzulässig.“
* **§ 7 Abs 2** (`LSB12002058`): „Während der Dauer der Salzburger Festspiele dürfen in der Stadt Salzburg keine öffentlichen
  Sammlungen bewilligt oder abgehalten werden.“ § 7 Abs 4 (ebenda): Ausnahme durch die Landesregierung über Ansuchen; „Der Bescheid
  ersetzt eine Bewilligung gemäß § 4.“
* **§ 8 Abs 3** (`LSB12002059`): „Das Aufsuchen von Schulen, Ämtern und Behörden, ihrer Anstalten und von Betriebs- und
  Arbeitsstätten zur Vornahme von Sammlungen ist unzulässig.“
* **§ 10 Abs 1** (`LSB40002350`): „[…] sind, sofern die Handlung nicht nach § 3b des Salzburger Landes-Polizeistrafgesetzes, LGBl.
  Nr. 58/1975, strafbar ist, von der Bezirksverwaltungsbehörde mit einer Geldstrafe bis zu 220 € oder mit einer Arreststrafe bis zu
  vier Wochen zu bestrafen.“ § 10 Abs 2: „Der gleichen Strafe unterliegt der Versuch einer Übertretung.“

## Rechtsprechung

Im RIS ist zu „Salzburger Sammlungsgesetz 1969“ kein Treffer in Rechtssätzen oder Entscheidungstexten der Gerichte Vwgh, Lvwg und
Vfgh verzeichnet (Abfrage am 22. Dezember 2026). Justiz wurde nicht mit dieser Norm abgefragt, da kein Zivilrechtsbezug erwartet wird.

## Befunde

* `anzeige_grenze_vierzehn`: Die Anzeige nach § 3 Abs 2 ist rechtzeitig, wenn sie mindestens vierzehn Tage vor Beginn erfolgt. Die
  Rechnung in Tagen ist eine Lesart: der Text sagt „zwei Wochen“, nicht „vierzehn Tage“. Die Zählweise am Wochenende oder Feiertag ist
  offen (keine Fristverschiebung modelliert).
* `bewilligung_ohne_glaubhaftmachung_nein`: Ohne glaubhaft gemachtes Erfordernis (§ 4 Abs 2) gibt es kein „ja“, auch wenn das Ermessen
  günstig wäre. Das Modell führt das Ermessen als Wertung, nicht als Tatsache.
* `festspielsperre_ohne_ausnahme_nein`: In der Stadt Salzburg während der Festspiele ist eine öffentliche Sammlung ohne Bescheid nach
  § 7 Abs 4 unzulässig, auch wenn sie sonst bewilligt wäre.
* `zustaendigkeit_gemeinde_nur_mit_ortsinteresse`: Die Behörde folgt dem Bereich der Sammlung (§ 4 Abs 3); der Bürgermeister nur bei reinem Gemeindebezug mit Ortsinteresse.
* `ausnahme_ja`: Eine Sammlung nach § 3 Abs 1 braucht keine Bewilligung nach § 4.

## Nicht modelliert

* § 1 (Angewiesenheit auf öffentliche Sammlungen) ist als Wertung bei der Bewilligung nicht eingesetzt; kein Feld für die Angewiesenheit.
* § 2 Abs 3 (Ausnahmen vom Begriff des öffentlichen Sammelns, Zeitungsaufrufe, Vereinsaufforderungen): nur als Tatsache aufgenommen.
* § 3 Abs 1 Z 1 bis 6 im Einzelnen: als Tatsache „ausgenommen“ zusammengefasst; die Einzeltatbestände (etwa Z 5 Rettungsorganisationen
  nach dem Salzburger Rettungsgesetz) sind nicht ausgerechnet.
* § 5 (Sammlungen ohne Bewilligung im geschlossenen Kreis), § 6 Abs 1 und 2 (Formen, Gebiet, Tage) und § 9 (Abrechnung, Belege):
  nicht modelliert.
* § 7 Abs 1 und 3 (Sperre bei behördlich angeordneter Sammlung, Ausschluss anderer Veranstaltungen): nicht modelliert.
* § 8 Abs 1 und 2 (Ausweise, Vorkehrungen) und § 10 Abs 1 Subsidiarität zum Landes-Polizeistrafgesetz: als Tatsache, nicht als Recht
  des Landes-Polizeistrafgesetzes.
* § 6 Abs 3 (Befürwortung amtlicher Empfehlungen) und § 8 Abs 3 (Aufsuchen von Schulen, Ämtern, Betriebsstätten): zitiert, aber nicht als
  Verbotstatbestand modelliert. Eine Sammlung, die dagegen verstößt, erscheint im Modell als zulässig, solange die übrigen Tatsachen passen.
* § 11 (Inkrafttreten einzelner Änderungen 1979, 1999 und 2002; im RIS als Bestimmung nicht eindeutig abrufbar): nicht modelliert.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: §§ 1, 3 Abs 2, 4, 7, 10 SbgSG | `anzeige_grenze_vierzehn`, `festspielsperre_ohne_ausnahme_nein`, `bewilligung_folgt_ermessen`


namespace AustrianLawLean.SbgSG.Sammlung

open AustrianLawLean.Grundlagen.Wertung

/-- Die Behörde nach § 4 Abs 3 (a Bürgermeister, b Bezirksverwaltungsbehörde, c Landesregierung). -/
inductive Behoerde where
  | buergermeister
  | bezirk
  | landesregierung
  deriving DecidableEq

/-- Tatsachen über eine geplante oder durchgeführte Sammlung. Pflichtfelder, ohne Voreinstellung. -/
structure Sammlung where
  /-- öffentliche Sammlung nach § 2 Abs 1 und 2 -/
  oeffentlich : Bool
  /-- Ausnahme nach § 3 Abs 1 Z 1 bis 6 (Landesregierung, Schulen, Parteien, Kirchen, Rettungsorganisationen, Wanderzirkus) -/
  ausgenommen : Bool
  /-- Bewilligungsbescheid nach § 4 liegt vor (bzw. Bescheid nach § 7 Abs 4) -/
  bewilligt : Bool
  /-- Tatsache: Sammlung in der Stadt Salzburg während der Festspiele (§ 7 Abs 2) -/
  festspielSperre : Bool
  /-- Ausnahme-Bescheid der Landesregierung nach § 7 Abs 4 liegt vor -/
  festspielAusnahme : Bool

/-- Verbotsfreiheit einer Sammlung nach (`ja`: dieses Gesetz steht nicht entgegen, `nein`: verboten) nach § 1, § 3, § 4 und § 7. Die Festspielsperre gilt auch bei Bewilligung, solange kein Bescheid nach
    § 7 Abs 4 vorliegt. Eine Wertung kommt hier nicht vor. -/
def verbotFrei (s : Sammlung) : Wertung :=
  if !s.oeffentlich || s.ausgenommen then .ja
  else if s.festspielSperre && !s.festspielAusnahme then .nein
  else if s.bewilligt || s.festspielAusnahme then .ja
  else .nein

/-- Die Zuständigkeit nach § 4 Abs 3 (Bereich der Sammlung und Zweck). `bereichGemeinde` und `bereichBezirk` sind Tatsachen
    über den örtlichen Bereich; `ortsinteresse` ist die Tatsache, dass sich das Interesse nur auf die Gemeinde beschränkt. -/
def zustaendigkeit (bereichGemeinde bereichBezirk ortsinteresse : Bool) : Behoerde :=
  if bereichGemeinde && ortsinteresse then .buergermeister
  else if bereichBezirk then .bezirk
  else .landesregierung

/-- Befund `zustaendigkeit_gemeinde_nur_mit_ortsinteresse`: Nur bei reinem Gemeindebezug mit Ortsinteresse ist der Bürgermeister zuständig. -/
theorem zustaendigkeit_gemeinde_nur_mit_ortsinteresse :
    (∀ b : Bool, zustaendigkeit true b false ≠ .buergermeister) ∧ zustaendigkeit true true true = .buergermeister := by
  refine ⟨fun b => ?_, by decide⟩
  cases b <;> decide

/-- Befund: Ein Bereich über den Bezirk hinaus fällt immer an die Landesregierung. -/
theorem ueber_bezirk_landesregierung (o : Bool) : zustaendigkeit false false o = .landesregierung := by
  simp [zustaendigkeit]

/-- § 3 Abs 2: Anzeige „zwei Wochen vor ihrem Beginn“, hier in Tagen gezählt (Lesart). -/
def anzeigeRechtzeitig (tageVorBeginn : Nat) : Bool := 14 ≤ tageVorBeginn

/-- Befund `anzeige_grenze_vierzehn`: der letzte nicht mehr rechtzeitige Tag ist 13, der erste rechtzeitige 14. -/
theorem anzeige_grenze_vierzehn : anzeigeRechtzeitig 13 = false ∧ anzeigeRechtzeitig 14 = true := by
  decide

/-- § 4 Abs 1 und 2: ohne glaubhaft gemachtes Erfordernis kein `ja`; das Ermessen ist eine Wertung. -/
def bewilligungErgebnis (glaubhaft : Bool) (ermessen : Wertung) : Wertung :=
  if glaubhaft then ermessen else .nein

/-- Befund `bewilligung_ohne_glaubhaftmachung_nein`: Ohne Glaubhaftmachung ist das Ergebnis `nein`, gleich wie das Ermessen ausfällt. -/
theorem bewilligung_ohne_glaubhaftmachung_nein (w : Wertung) : bewilligungErgebnis false w = .nein := by
  simp [bewilligungErgebnis]

/-- Befund: Mit Glaubhaftmachung folgt das Ergebnis dem Ermessen. Offen bleibt offen. -/
theorem bewilligung_folgt_ermessen : bewilligungErgebnis true .offen = .offen ∧ bewilligungErgebnis true .ja = .ja := by
  decide

/-- § 10 Abs 1: Geldstrafe bis zu 220 Euro, in ganzen Cent (Stand RIS 22. Dezember 2026). -/
def geldstrafeMaxCent : Nat := 22000

/-- Beispiel: eine Straßensammlung in Salzburg ohne Bewilligung (keine Ausnahme, keine Festspielsperre). -/
def beispielOhne : Sammlung := ⟨true, false, false, false, false⟩

/-- Beispiel: Sammlung in der Stadt Salzburg während der Festspiele, auch mit Bewilligung, ohne Bescheid nach § 7 Abs 4. -/
def beispielFestspiele : Sammlung := ⟨true, false, true, true, false⟩

example : verbotFrei beispielOhne = .nein ∧ verbotFrei beispielFestspiele = .nein := by decide

example : verbotFrei { beispielFestspiele with festspielAusnahme := true } = .ja := by decide

/-- Befund `festspielsperre_ohne_ausnahme_nein`: Eine öffentliche Sammlung während der Festspiele in der Stadt ist ohne Bescheid
    nach § 7 Abs 4 nicht zulässig, auch mit Bewilligung. -/
theorem festspielsperre_ohne_ausnahme_nein (s : Sammlung) (h1 : s.oeffentlich = true) (h2 : s.ausgenommen = false)
    (h3 : s.festspielSperre = true) (h4 : s.festspielAusnahme = false) : verbotFrei s = .nein := by
  simp [verbotFrei, h1, h2, h3, h4]

/-- Befund `ausnahme_ja`: Eine Sammlung nach § 3 Abs 1 braucht keine Bewilligung und ist nicht durch § 7 gesperrt. -/
theorem ausnahme_ja (s : Sammlung) (h : s.ausgenommen = true) : verbotFrei s = .ja := by
  simp [verbotFrei, h]

/-- Befund: Die Ausgänge sind nur `ja` oder `nein`; das Gesetz kennt in § 3 bis § 7 keine offene Wertung im Ergebnis. -/
theorem verbotFrei_nie_offen (s : Sammlung) : verbotFrei s ≠ .offen := by
  unfold verbotFrei
  split <;> (try split) <;> (try split) <;> simp

theorem geldstrafe_cent : geldstrafeMaxCent = 22000 := rfl

end AustrianLawLean.SbgSG.Sammlung
