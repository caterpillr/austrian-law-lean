import AustrianLawLean.Grundlagen.Wertung

/-!
# Salzburger Sammlungsgesetz 1969: Bewilligung, Anzeige, Zuständigkeit, Sperren, Verbote und Strafen (§§ 1 bis 5, 7, 8, 10 SbgSG)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Landesrecht Salzburg, Fassung vom 22. Dezember 2026 (abgefragt über die Programmierschnittstelle), CC BY 4.0.
Salzburger Sammlungsgesetz 1969, LGBl. Nr. 107/1969, zuletzt geändert durch LGBl. Nr. 46/2001 (Gesetzesnummer `10000178`).
Die Bestimmungen stehen im RIS in Fassungen je Paragraph; die Fassung nach der Wiederverlautbarung 1969 gilt mit den Änderungen
LGBl. Nr. 13/1979, 16/1999 und 46/2001 (§ 11). Dokumentnummern: § 1 (`LSB12002052`), § 2 (`LSB12002053`), § 3 (`LSB12014003`),
§ 4 (`LSB12002055`), § 5 (`LSB12002056`), § 6 (`LSB12002057`), § 7 (`LSB12002058`), § 8 (`LSB12002059`), § 10 (`LSB40002350`, Fassung LGBl. Nr. 46/2001).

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
* **§ 5** (`LSB12002056`): „Einer behördlichen Bewilligung bedürfen Sammlungen nicht, wenn sie in Versammlungen, die auf
  namentlich geladene Gäste beschränkt sind, unter diesen vorgenommen werden.“
* **§ 6 Abs 3** (`LSB12002057`): „Das Sammeln unter Berufung auf eine Befürwortung amtlicher Empfehlungen ist unzulässig.“
* **§ 7 Abs 1** (`LSB12002058`): „Während der Dauer einer von der Bundes- oder der Landesregierung oder einer
  Bezirksverwaltungsbehörde angeordneten Sammlung dürfen in dem für die Sammlung bestimmten Sammelgebiet keine öffentlichen
  Sammlungen bewilligt oder abgehalten werden.“ Abs 3: Die Landesregierung kann auch für andere öffentliche Veranstaltungen die
  Bewilligung oder Abhaltung ausschließen.
* **§ 7 Abs 2** (`LSB12002058`): „Während der Dauer der Salzburger Festspiele dürfen in der Stadt Salzburg keine öffentlichen
  Sammlungen bewilligt oder abgehalten werden.“ § 7 Abs 4 (ebenda): Ausnahme durch die Landesregierung über Ansuchen; „Der Bescheid
  ersetzt eine Bewilligung gemäß § 4.“
* **§ 8 Abs 3** (`LSB12002059`): „Das Aufsuchen von Schulen, Ämtern und Behörden, ihrer Anstalten und von Betriebs- und
  Arbeitsstätten zur Vornahme von Sammlungen ist unzulässig.“
* **§ 10 Abs 1** (`LSB40002350`): „[…] sind, sofern die Handlung nicht nach § 3b des Salzburger Landes-Polizeistrafgesetzes, LGBl.
  Nr. 58/1975, strafbar ist, von der Bezirksverwaltungsbehörde mit einer Geldstrafe bis zu 220 € oder mit einer Arreststrafe bis zu
  vier Wochen zu bestrafen.“ § 10 Abs 2: „Der gleichen Strafe unterliegt der Versuch einer Übertretung.“

## Rechtsprechung

Suche im RIS am 23. Dezember 2026: Suchwort ‚Sammlungsgesetz‘ in den Entscheidungstexten (Justiz, VfGH, VwGH, Landesverwaltungsgerichte) und
Norm ‚SammlungsG‘ (VfGH, VwGH, Landesverwaltungsgerichte; auch mit dem Zusatz jedes Landes). Zu diesem Gesetz ist keine Entscheidung verzeichnet. Weitere Treffer betreffen das niederösterreichische
und das oberösterreichische Gesetz, darunter VfGH 4. 10. 1967, G 5, 6/67, und VwGH 28. 11. 1967, 1411/66 (Kompetenz beim Aufruf zum Warenkauf).

## Befunde

* `anzeige_grenze_vierzehn`: § 3 Abs 2 verlangt die Anzeige zwei Wochen vor Beginn. Gezählt werden vierzehn Tage (Lesart). Fällt
  der so bestimmte letzte Tag auf einen Samstag, Sonntag oder Feiertag, lässt das Modell die Tage bis zum nächsten Werktag offen:
  der Text ordnet für eine Frist, die zurückgerechnet wird, keine Verschiebung an (§ 33 Abs 2 AVG verschiebt nur Fristenden).
* `bewilligung_ohne_glaubhaftmachung_nein`: Ist das Erfordernis des § 1 nicht glaubhaft gemacht (§ 4 Abs 2), gibt das Modell
  `nein`. Lesart: der Text ordnet keine Versagung an, erlaubt die Sammlung aber nur bei diesem Erfordernis (§ 1).
* `sperre_ohne_ausnahme_nein`: Für eine nicht ausgenommene Sammlung gilt: Während einer angeordneten Sammlung im Sammelgebiet und während der Festspiele in der Stadt Salzburg
  ist eine öffentliche Sammlung ohne Bescheid nach § 7 Abs 4 verboten, auch mit Bewilligung. Der Bescheid ersetzt die Bewilligung.
* `aufsuchen_auch_bewilligt_nein`, `ausschluss_auch_bewilligt_nein`: Bei nicht ausgenommenen Sammlungen sind das Aufsuchen von Schulen, Ämtern, Behörden und Betriebsstätten
  (§ 8 Abs 3) und eine Sammlung entgegen einem Ausschluss nach § 7 Abs 3 auch mit Bewilligung verboten.
* `geschlossener_kreis_folgt_paragraph1`: Wo § 5 von der Bewilligung befreit, bleibt § 1 als Grenze; ob die Sammlung dann erlaubt ist, hängt
  an dieser Wertung.
* `ausnahme_ja`, `anzeige_versaeumt_offen`: Eine Sammlung nach § 3 Abs 1 steht dem Gesetz nicht entgegen. Wurde die Anzeige nach Abs 2 (Z 3 und 5,
  offener Personenkreis) versäumt, ist das eine Übertretung (§ 10 Abs 1); ob auch die Sammlung selbst verboten ist, sagt der Text nicht (`offen`).

## Nicht modelliert

* § 1 bei bewilligten Sammlungen: die Behörde hat ihn bei der Bewilligung geprüft; das Modell prüft ihn dort nicht noch einmal.
* § 2 Abs 3 (Zeitungsaufrufe, Vereinsaufforderungen, Betriebsangehörige): in der Tatsache `oeffentlich` enthalten.
* § 3 Abs 1 Z 1 bis 6 im Einzelnen: als Tatsache `ausgenommen` zusammengefasst.
* § 3 Abs 2 lit a bis c (wo anzuzeigen ist): nicht modelliert.
* § 4 Abs 3 und § 7 bei der Erteilung: `bewilligungErgebnis` prüft die Sperren des § 7 nicht.
* § 6 (Formen, Gebiet, Tage; Abs 3 Sammeln unter Berufung auf amtliche Empfehlungen): nicht modelliert. Eine Sammlung, die gegen
  Abs 3 verstößt, erscheint im Modell als zulässig.
* § 8 Abs 1 und 2 (Ausweise, Vorkehrungen), § 9 (Abrechnung, Belege) und § 10 Abs 1 (Verfall, Arrest, Vorrang des § 3b des
  Landes-Polizeistrafgesetzes), Abs 2 (Versuch): nicht modelliert.
* § 11 (Inkrafttreten der Änderungen 1979, 1999 und 2002): nicht modelliert; das Modul bildet die Fassung vom 22. Dezember 2026 ab.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: §§ 1, 3, 4, 5, 7, 8 Abs 3, 10 SbgSG | `anzeige_grenze_vierzehn`, `sperre_ohne_ausnahme_nein`, `aufsuchen_auch_bewilligt_nein`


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
  /-- Ausnahme nach § 3 Abs 1 Z 1 bis 6 (Bundes- oder Landesregierung, Schulen, Parteien, Kirchen, Rettungsorganisationen, Wanderzirkus) -/
  ausgenommen : Bool
  /-- Bewilligungsbescheid nach § 4 liegt vor -/
  bewilligt : Bool
  /-- angeordnete Sammlung läuft und dies ist ihr Sammelgebiet (§ 7 Abs 1), oder Stadt Salzburg während der Festspiele (Abs 2) -/
  sperre : Bool
  /-- Ausnahme-Bescheid der Landesregierung nach § 7 Abs 4 liegt vor -/
  sperreAusnahme : Bool
  /-- die Landesregierung hat für diese Zeit und diesen Ort Sammlungen ausgeschlossen (§ 7 Abs 3) -/
  ausgeschlossen : Bool
  /-- zum Sammeln werden Schulen, Ämter, Behörden, ihre Anstalten oder Betriebs- und Arbeitsstätten aufgesucht (§ 8 Abs 3) -/
  aufsuchen : Bool
  /-- in einer auf namentlich geladene Gäste beschränkten Versammlung unter diesen (§ 5) -/
  geschlossenerKreis : Bool
  /-- § 3 Abs 2: eine Sammlung nach Abs 1 Z 3 oder 5 ohne beschränkten Personenkreis, die nicht rechtzeitig angezeigt wurde -/
  anzeigeVersaeumt : Bool
  /-- § 1: wohltätiger, gemeinnütziger oder kultureller Zweck, der auf öffentliche Sammlungen angewiesen ist (Wertung) -/
  paragraph1 : Wertung := .offen

/-- Verbotsfreiheit einer Sammlung (`ja`: die §§ 1, 3, 4, 5, 7 und 8 Abs 3 stehen nicht entgegen, `nein`: verboten). § 3 Abs 1 nimmt aus
    dem Gesetz aus; die Anzeige nach § 3 Abs 2 bleibt für Z 3 und 5 Pflicht (versäumt: `offen`). Die Verbote der §§ 7 und 8 Abs 3 gelten auch bei Bewilligung. Der Bescheid nach § 7 Abs 4 hebt nur die
    Sperre nach Abs 1 und 2 auf und ersetzt dann die Bewilligung. Im geschlossenen Kreis braucht es keine Bewilligung (§ 5); dort
    entscheidet § 1. -/
def verbotFrei (s : Sammlung) : Wertung :=
  if !s.oeffentlich then .ja
  else if s.ausgenommen then (if s.anzeigeVersaeumt then .offen else .ja)
  else if s.aufsuchen || s.ausgeschlossen || (s.sperre && !s.sperreAusnahme) then .nein
  else if s.bewilligt || (s.sperre && s.sperreAusnahme) then .ja
  else if s.geschlossenerKreis then s.paragraph1
  else .nein

/-- Die Zuständigkeit nach § 4 Abs 3 (Bereich der Sammlung und Zweck). `bereichGemeinde` und `bereichBezirk` sind Tatsachen
    über den örtlichen Bereich; `ortsinteresse` ist die Tatsache, dass sich das Interesse nur auf die Gemeinde beschränkt. Was
    in der Gemeinde bleibt, bleibt auch im Bezirk. -/
def zustaendigkeit (bereichGemeinde bereichBezirk ortsinteresse : Bool) : Behoerde :=
  if bereichGemeinde && ortsinteresse then .buergermeister
  else if bereichGemeinde || bereichBezirk then .bezirk
  else .landesregierung

/-- Befund `zustaendigkeit_gemeinde_nur_mit_ortsinteresse`: Der Bürgermeister ist genau dann zuständig, wenn der Bereich nicht über
    die Gemeinde hinausreicht und das Interesse nur örtlich ist. -/
theorem zustaendigkeit_gemeinde_nur_mit_ortsinteresse (g b o : Bool) :
    zustaendigkeit g b o = .buergermeister ↔ g = true ∧ o = true := by
  cases g <;> cases b <;> cases o <;> decide

example : zustaendigkeit true true true = .buergermeister ∧ zustaendigkeit true true false = .bezirk ∧
    zustaendigkeit true false false = .bezirk := by decide

/-- Befund: Ein Bereich über den Bezirk hinaus fällt immer an die Landesregierung. -/
theorem ueber_bezirk_landesregierung (o : Bool) : zustaendigkeit false false o = .landesregierung := by
  simp [zustaendigkeit]

/-- § 3 Abs 2: Anzeige „zwei Wochen vor ihrem Beginn“, in Tagen gezählt (Lesart: 14). `verschiebung` ist die Zahl der Tage vom
    letzten so bestimmten Tag bis zum nächsten Werktag (0, wenn er selbst ein Werktag ist); in diesem Bereich ist offen, ob die
    Anzeige noch genügt. -/
def anzeigeRechtzeitig (tageVorBeginn verschiebung : Nat) : Wertung :=
  if 14 ≤ tageVorBeginn then .ja
  else if 14 ≤ tageVorBeginn + verschiebung then .offen
  else .nein

/-- Befund `anzeige_grenze_vierzehn`: 14 Tage genügen, 13 an einem Werktag nicht; fällt der 14. Tag auf einen Sonntag
    (`verschiebung` 1), ist der 13. offen. -/
theorem anzeige_grenze_vierzehn : anzeigeRechtzeitig 14 0 = .ja ∧ anzeigeRechtzeitig 13 0 = .nein ∧
    anzeigeRechtzeitig 13 1 = .offen ∧ anzeigeRechtzeitig 12 1 = .nein := by
  decide

/-- § 4 Abs 1 und 2 (die Sperren des § 7 sind hier nicht geprüft): ohne glaubhaft gemachtes Erfordernis kein `ja`; das Ermessen ist eine Wertung. -/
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

/-- Beispiel: eine Straßensammlung in Salzburg ohne Bewilligung. -/
def beispielOhne : Sammlung := ⟨true, false, false, false, false, false, false, false, false, .offen⟩

/-- Beispiel: bewilligte Sammlung in der Stadt Salzburg während der Festspiele ohne Bescheid nach § 7 Abs 4. -/
def beispielFestspiele : Sammlung := ⟨true, false, true, true, false, false, false, false, false, .offen⟩

example : verbotFrei beispielOhne = .nein ∧ verbotFrei beispielFestspiele = .nein := by decide

example : verbotFrei { beispielFestspiele with sperreAusnahme := true, bewilligt := false } = .ja := by decide

/-- Befund `sperre_ohne_ausnahme_nein`: Während einer Sperre nach § 7 Abs 1 oder 2 ist eine öffentliche Sammlung ohne Bescheid nach
    Abs 4 verboten, auch mit Bewilligung. -/
theorem sperre_ohne_ausnahme_nein (s : Sammlung) (h1 : s.oeffentlich = true) (h2 : s.ausgenommen = false)
    (h3 : s.sperre = true) (h4 : s.sperreAusnahme = false) : verbotFrei s = .nein := by
  simp [verbotFrei, h1, h2, h3, h4]

/-- Befund `aufsuchen_auch_bewilligt_nein`: Das Aufsuchen nach § 8 Abs 3 ist auch mit Bewilligung verboten. -/
theorem aufsuchen_auch_bewilligt_nein (s : Sammlung) (h1 : s.oeffentlich = true) (h2 : s.ausgenommen = false)
    (h3 : s.aufsuchen = true) : verbotFrei s = .nein := by
  simp [verbotFrei, h1, h2, h3]

example : verbotFrei { beispielOhne with bewilligt := true, aufsuchen := true } = .nein :=
  aufsuchen_auch_bewilligt_nein _ rfl rfl rfl

/-- Befund `ausschluss_auch_bewilligt_nein`: Ein Ausschluss nach § 7 Abs 3 gilt trotz Bewilligung und trotz Bescheid nach Abs 4. -/
theorem ausschluss_auch_bewilligt_nein (s : Sammlung) (h1 : s.oeffentlich = true) (h2 : s.ausgenommen = false)
    (h3 : s.ausgeschlossen = true) : verbotFrei s = .nein := by
  simp [verbotFrei, h1, h2, h3]

example : verbotFrei { beispielFestspiele with sperreAusnahme := true, ausgeschlossen := true } = .nein :=
  ausschluss_auch_bewilligt_nein _ rfl rfl rfl

/-- Befund `geschlossener_kreis_folgt_paragraph1`: Unter namentlich geladenen Gästen braucht es ohne Sperre und ohne Aufsuchen
    keine Bewilligung; das Ergebnis ist die Wertung des § 1. -/
theorem geschlossener_kreis_folgt_paragraph1 (w : Wertung) :
    verbotFrei { beispielOhne with geschlossenerKreis := true, paragraph1 := w } = w := by
  cases w <;> decide

/-- Befund `ausnahme_ja`: Eine Sammlung nach § 3 Abs 1, bei der keine Anzeige versäumt wurde, steht dem Gesetz nicht entgegen. -/
theorem ausnahme_ja (s : Sammlung) (h : s.ausgenommen = true) (ha : s.anzeigeVersaeumt = false) : verbotFrei s = .ja := by
  simp [verbotFrei, h, ha]

example : verbotFrei { beispielFestspiele with ausgenommen := true } = .ja := ausnahme_ja _ rfl rfl

/-- Befund `anzeige_versaeumt_offen`: Die versäumte Anzeige nach § 3 Abs 2 ist eine Übertretung (§ 10 Abs 1). Ob die Sammlung selbst dadurch
    verboten ist, sagt der Text nicht. -/
theorem anzeige_versaeumt_offen (s : Sammlung) (h1 : s.oeffentlich = true) (h2 : s.ausgenommen = true)
    (h3 : s.anzeigeVersaeumt = true) : verbotFrei s = .offen := by
  simp [verbotFrei, h1, h2, h3]

example : verbotFrei { beispielOhne with ausgenommen := true, anzeigeVersaeumt := true } = .offen :=
  anzeige_versaeumt_offen _ rfl rfl rfl

end AustrianLawLean.SbgSG.Sammlung
