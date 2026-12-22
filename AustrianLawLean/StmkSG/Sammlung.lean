import AustrianLawLean.Grundlagen.Wertung

/-!
# Steiermärkisches Sammlungsgesetz: Bewilligung, Sammler, Dienststellen und Strafen (§§ 1 bis 7, 10 StmkSG)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Landesrecht Steiermark, Fassung vom 22. Dezember 2026 (abgefragt über die Programmierschnittstelle), CC BY 4.0.
Steiermärkisches Sammlungsgesetz, LGBl. Nr. 82/1964, zuletzt geändert durch LGBl. Nr. 68/2025 (Gesetzesnummer `20000307`).
Dokumentnummern je Bestimmung in Klammern: § 1 (`LST40004918`), § 2 (`LST40004919`), § 3 (`LST40004920`), § 4 (`LST40004921`),
§ 5 (`LST40004922`), § 6 (`LST40004923`), § 7 (`LST40004924`), § 10 (`LST40004928`, Fassung LGBl. Nr. 18/2002).

Zitate (wörtlich, mit […] gekürzt):
* **§ 1** (`LST40004918`): „Öffentliche Sammlungen dürfen nur auf Grund einer dem Veranstalter nach diesem Gesetz erteilten
  Bewilligung durchgeführt werden. Diese Bewilligung ist nicht übertragbar.“
* **§ 2 Abs 1** (`LST40004919`): „Jede Aufforderung an eine Mehrzahl von Personen zur Leistung von Spenden, die a) an öffentlichen
  oder allgemein zugänglichen Orten oder b) von Haus zu Haus erfolgt, ist eine öffentliche Sammlung nach den Bestimmungen dieses
  Gesetzes.“
* **§ 3** (`LST40004920`): „Die Bestimmungen dieses Gesetzes finden keine Anwendung auf: 1. Sammlungen, deren Durchführung von der
  Bundesregierung oder von der Landesregierung angeordnet […] 5. herkömmliche Sammlungen in Betrieben, Anstalten und öffentlichen
  Dienststellen bei den dort Beschäftigten durch Betriebsangehörige oder Bedienstete; 6. die von den Teilnehmern einer geschlossenen
  Veranstaltung […] untereinander durchgeführten Sammlungen; 7. die Versendung von schriftlichen Aufforderungen zur Leistung von
  Spenden sowie Spendenaufrufe auf Plakaten, in der Presse, über den Film, das Fernsehen und den Rundfunk.“
* **§ 4** (`LST40004921`): „Öffentliche Sammlungen sind nur dann zu bewilligen, wenn a) ihr Ergebnis zur Förderung kultureller,
  gemeinnütziger oder wohltätiger Zwecke, für die ein hinreichendes öffentliches Bedürfnis besteht, bestimmt ist, b) der
  Sammlungsveranstalter der Behörde eine Aufstellung über die mutmaßlichen Sammlungskosten vorlegt und diese annehmen kann, daß die
  Sammlungskosten in einem angemessenen Verhältnis zu dem zu erwartenden Sammlungsergebnis stehen und c) der
  Sammlungsveranstalter Gewähr für die ordnungsgemäße Durchführung der Sammlung sowie für die zweckentsprechende und einwandfreie
  Verwendung des Sammlungsergebnisses bietet.“
* **§ 5 Abs 4** (`LST40004922`): „Sammler (Abs. 3) müssen das 12. Lebensjahr vollendet haben; vor Vollendung des 18. Lebensjahres
  dürfen sie nur tagsüber bei Straßensammlungen eingesetzt werden.“
* **§ 6** (`LST40004923`): „Vor Erteilung der Bewilligung darf eine Sammlung nicht öffentlich angekündigt werden.“
* **§ 7** (`LST40004924`): „Öffentliche Sammlungen in Dienststellen, Anstalten und Betrieben des Bundes, des Landes, der Gemeinden,
  bei anderen öffentlich-rechtlichen Körperschaften und in Schulen sind verboten.“
* **§ 10 Abs 1** (`LST40004928`): „Übertretung des § 1, § 5 Abs. 3, 4 und 5, § 6, § 7 und § 8 Abs. 2 werden von der
  Bezirksverwaltungsbehörde mit einer Geldstrafe bis zu 218 Euro oder mit Arrest bis zu zwei Wochen oder mit Verfall des
  Sammlungsergebnisses bestraft.“

Der Wortlaut des § 10 nennt § 8 Abs 2 und § 5 Abs 3 bis 5, nicht § 4 und nicht § 2. Die Strafe für eine Sammlung ohne Bewilligung
folgt daher aus § 1 in Verbindung mit § 10 Abs 1 (Übertretung des § 1).

## Rechtsprechung

Im RIS (Rechtssätze und Entscheidungstexte, Gerichte Vwgh, Vfgh, Lvwg) ist zu „Steiermärkisches Sammlungsgesetz“ kein Treffer
verzeichnet (Abfrage am 22. Dezember 2026).

Nachsuche am 22. Dezember 2026 (Suchwort ‚Sammlungsgesetz‘, nur Rechtssätze): Justiz ohne Treffer; VfGH 4. 10. 1967, G 5, 6/67
(ECLI:AT:VFGH:1967:G5.1967), und VwGH 28. 11. 1967, 1411/66 (ECLI:AT:VWGH:1967:1966001411.X01), betreffen das niederösterreichische
Sammlungsgesetz 1951 (Kompetenz beim Aufruf zum Warenkauf), keines der hier modellierten Gesetze. Entscheidungstexte nicht durchsucht.

## Befunde

* `verbotFrei_ohne_bewilligung_nein`: Eine öffentliche, nicht ausgenommene Sammlung ohne Bewilligung ist nicht zulässig.
* `ausnahme_ja`: Auf eine ausgenommene Sammlung findet das Gesetz keine Anwendung (§ 3 Z 1 bis 7), also auch nicht § 7 und § 6.
* `dienststelle_verboten_auch_bewilligt`: Eine nicht ausgenommene öffentliche Sammlung in einer Dienststelle ist auch mit Bewilligung verboten (§ 7).
  Das ist eine feste Regel des Gesetzes, keine Wertung.
* `sammler_unter_zwoelf_unzulaessig`: Wer noch nicht zwölf Jahre alt ist, darf nicht als Sammler eingesetzt werden (§ 5 Abs 4).
* `sammler_unter_achtzehn_nur_strasse_tags`: Zwischen zwölf und siebzehn Jahren nur bei Straßensammlungen am Tag.
* `eine_verneinung_genuegt`, `fehlender_zweck_nein`: § 4 sagt „nur dann … wenn“. Fehlt der Zweck oder die vorgelegte
  Kostenaufstellung oder ist eine Wertung verneint, wird nicht bewilligt; `ja` heißt nur „Voraussetzungen erfüllt“, nicht „muss
  bewilligt werden“.

## Nicht modelliert

* § 2 Abs 2 (Begriff der Spende) und Abs 3 (Feilbieten): in der Tatsache `oeffentlich` enthalten.
* § 4 lit b: Die Angemessenheit der Kosten ist eine Wertung (Feld `kostenVerhaeltnis`), nicht ausgerechnet.
* § 5 Abs 1 bis 3 und 5 (Formen der Sammlung, Auflagen, Sammellisten mit Nummern, Sammelbüchsen): nicht modelliert.
* § 8 (Einsicht, Rechnungslegung, Widerruf der Bewilligung) und § 9 (Zuständigkeit Landesregierung, Bezirksverwaltungsbehörde,
  Bürgermeister, Kundmachung): nicht modelliert.
* § 10 Abs 2 (Irreführung der Spender) und Abs 3 (Verwendung der Geldstrafen); in Abs 1 auch Arrest, Verfall und Kumulierung: nicht modelliert.
* § 10a (Übergangsbestimmung zur Novelle LGBl. Nr. 78/2005: Zuständigkeit und Instanzenzug anhängiger Verfahren), § 10b
  (Bezeichnungen), § 11 (Inkrafttreten; nach Abs 3 gelten für beim Inkrafttreten 1964 schon bewilligte Sammlungen nur die §§ 7
  und 8) und § 12 (Inkrafttreten der Novellen): nicht modelliert. Die Module bilden die Fassung vom 22. Dezember 2026 ab.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: §§ 1, 3, 4, 5, 6, 7, 10 StmkSG | `verbotFrei_ohne_bewilligung_nein`, `grenzen_altersgrenze`, `eine_verneinung_genuegt`


namespace AustrianLawLean.StmkSG.Sammlung

open AustrianLawLean.Grundlagen.Wertung

/-- Tatsachen über eine geplante oder durchgeführte Sammlung. Alle Felder sind Pflichtfelder ohne Voreinstellung. -/
structure Sammlung where
  /-- öffentliche Aufforderung im Sinne des § 2 Abs 1 (an eine Mehrzahl von Personen, an öffentlichen Orten oder von Haus zu Haus; auch das Feilbieten mit Erlöshinweis, § 2 Abs 3) -/
  oeffentlich : Bool
  /-- Ausnahme nach § 3 Z 1 bis 7 trifft zu -/
  ausgenommen : Bool
  /-- Bewilligung nach § 1 und § 4 liegt vor -/
  bewilligt : Bool
  /-- die Sammlung findet in einer Dienststelle, Anstalt, einem Betrieb des Bundes, des Landes, einer Gemeinde, bei einer anderen öffentlich-rechtlichen Körperschaft oder in einer Schule statt (§ 7) -/
  dienststelle : Bool

/-- Verbotsfreiheit einer Sammlung (`ja`: § 1, § 3 und § 7 stehen nicht entgegen, `nein`: verboten). Der Fall ‚nein‘ entsteht aus
    festen Tatsachen; eine Wertung kommt hier nicht vor. § 7 gilt auch bei Bewilligung. -/
def verbotFrei (s : Sammlung) : Wertung :=
  if !s.oeffentlich || s.ausgenommen then .ja
  else if s.dienststelle then .nein
  else if s.bewilligt then .ja
  else .nein

/-- § 1 Satz 1 in Verbindung mit § 10 Abs 1: eine Übertretung liegt vor, wenn eine öffentliche, nicht ausgenommene Sammlung
    ohne Bewilligung durchgeführt wird. -/
def uebertretungOhneBewilligung (s : Sammlung) : Bool :=
  s.oeffentlich && !s.ausgenommen && !s.bewilligt

/-- Befund `verbotFrei_ohne_bewilligung_nein`: Ohne Ausnahme, ohne Bewilligung und außerhalb einer Dienststelle ist die
    öffentliche Sammlung nicht zulässig (`nein`). -/
theorem verbotFrei_ohne_bewilligung_nein (s : Sammlung) (h1 : s.oeffentlich = true) (h2 : s.ausgenommen = false)
    (h3 : s.bewilligt = false) (h4 : s.dienststelle = false) : verbotFrei s = .nein := by
  simp [verbotFrei, h1, h2, h3, h4]

/-- Befund `ausnahme_ja`: Eine ausgenommene Sammlung steht dem Gesetz nicht entgegen, auch in einer Dienststelle (§ 3). -/
theorem ausnahme_ja (s : Sammlung) (h1 : s.ausgenommen = true) :
    verbotFrei s = .ja := by
  simp [verbotFrei, h1]

/-- Befund `dienststelle_verboten_auch_bewilligt`: Eine nicht ausgenommene öffentliche Sammlung in einer Dienststelle ist auch mit Bewilligung
    verboten (§ 7). -/
theorem dienststelle_verboten_auch_bewilligt (s : Sammlung) (h1 : s.oeffentlich = true) (h2 : s.ausgenommen = false)
    (h3 : s.dienststelle = true) : verbotFrei { s with bewilligt := true } = .nein := by
  simp [verbotFrei, h1, h2, h3]

/-- Ausgewiesen: Ohne Bewilligung ist eine Übertretung genau dann gegeben, wenn die Sammlung öffentlich und nicht ausgenommen ist.
    Dieser Satz gilt für die Tatbestände des § 1 und § 3, nicht für die Zusatzvorschriften (§ 5, § 6, § 7). -/
theorem uebertretung_genau_wenn (s : Sammlung) :
    uebertretungOhneBewilligung s = true ↔ (s.oeffentlich = true ∧ s.ausgenommen = false ∧ s.bewilligt = false) := by
  unfold uebertretungOhneBewilligung
  cases s.oeffentlich <;> cases s.ausgenommen <;> cases s.bewilligt <;> simp

/-- Beispiel für § 1: eine Straßensammlung ohne Bewilligung. -/
def beispielStrasseOhne : Sammlung := ⟨true, false, false, false⟩

/-- Beispiel für § 3 Z 5: Sammlung unter den Beschäftigten eines Betriebs. -/
def beispielBetriebsinterne : Sammlung := ⟨true, true, false, true⟩

example : verbotFrei beispielStrasseOhne = .nein ∧ uebertretungOhneBewilligung beispielStrasseOhne = true := by
  decide

example : verbotFrei beispielBetriebsinterne = .ja := by decide

/-! ## Sammler (§ 5 Abs 4) -/

/-- § 5 Abs 4: Sammler müssen das 12. Lebensjahr vollendet haben; vor Vollendung des 18. Lebensjahres nur tagsüber bei
    Straßensammlungen. `alter` in vollendeten Jahren (das Gesetz unterscheidet nur Vollendung), `strasse` und `tagsueber`
    sind Tatsachen. Lesart: „tagsüber“ ist eine Tatfrage des Einsatzes, nicht als Uhrzeit festgelegt. -/
def sammlerAltersOk (alter : Nat) (strasse tagsueber : Bool) : Bool :=
  if 18 ≤ alter then true else 12 ≤ alter && strasse && tagsueber

/-- Befund `sammler_unter_zwoelf_unzulaessig`: unter zwölf Jahren kein Einsatz als Sammler, egal wo und wann. -/
theorem sammler_unter_zwoelf_unzulaessig (alter : Nat) (h : alter < 12) (s t : Bool) :
    sammlerAltersOk alter s t = false := by
  unfold sammlerAltersOk
  have h1 : ¬ 18 ≤ alter := by omega
  have h2 : ¬ 12 ≤ alter := by omega
  simp [h1, h2]

/-- Befund `sammler_unter_achtzehn_nur_strasse_tags`: Zwischen zwölf und siebzehn nur bei Straßensammlungen am Tag. -/
theorem sammler_unter_achtzehn_nur_strasse_tags (alter : Nat) (h1 : 12 ≤ alter) (h2 : alter < 18) (s t : Bool) :
    sammlerAltersOk alter s t = (s && t) := by
  unfold sammlerAltersOk
  have h3 : ¬ 18 ≤ alter := by omega
  simp only [h3, ↓reduceIte]
  simp [h1]

/-- Grenzen des § 5 Abs 4 (vgl. Schwellen: der letzte Wert, der noch passt, und der erste, der nicht mehr passt):
    11 Jahre nie, 12 Jahre nur bei Straßensammlung am Tag, 17 Jahre ebenso, 18 Jahre ohne Einschränkung. -/
theorem grenzen_altersgrenze :
    sammlerAltersOk 11 true true = false ∧ sammlerAltersOk 12 true true = true ∧
    sammlerAltersOk 12 false true = false ∧ sammlerAltersOk 17 true false = false ∧
    sammlerAltersOk 17 true true = true ∧ sammlerAltersOk 18 false false = true := by
  decide

example : sammlerAltersOk 15 true true = true ∧ sammlerAltersOk 15 false true = false := by decide

/-! ## Erteilung der Bewilligung (§ 4 lit a bis c) -/

/-- Die drei Voraussetzungen des § 4 für die Erteilung einer öffentlichen Sammlung. Jede ist eine Wertung, die offen bleibt,
    solange der Aufrufer sie nicht entscheidet: das hinreichende öffentliche Bedürfnis (lit a), die Angemessenheit der Kosten
    (lit b) und die Gewähr (lit c). -/
structure Erteilung where
  /-- lit a: das Ergebnis ist zur Förderung kultureller, gemeinnütziger oder wohltätiger Zwecke bestimmt (Tatsache) -/
  zweck : Bool
  /-- lit b: der Veranstalter hat eine Aufstellung über die mutmaßlichen Sammlungskosten vorgelegt (Tatsache) -/
  aufstellungVorgelegt : Bool
  /-- lit a: hinreichendes öffentliches Bedürfnis (unbestimmter Rechtsbegriff) -/
  bedarf : Wertung := .offen
  /-- lit b: Kosten in angemessenem Verhältnis zum Sammlungsergebnis -/
  kostenVerhaeltnis : Wertung := .offen
  /-- lit c: Gewähr für ordnungsgemäße Durchführung und Verwendung -/
  gewaehr : Wertung := .offen

/-- § 4: „Öffentliche Sammlungen sind nur dann zu bewilligen, wenn“ lit a bis c vorliegen. Fehlt eine Tatsache oder ist eine Wertung
    verneint, ist das Ergebnis `nein`; `ja` heißt nur ‚Voraussetzungen erfüllt‘. -/
def Erteilung.ergebnis (e : Erteilung) : Wertung :=
  if !e.zweck || !e.aufstellungVorgelegt then .nein
  else Wertung.und e.bedarf (Wertung.und e.kostenVerhaeltnis e.gewaehr)

/-- Befund: ohne Entscheidung der Wertungen bleibt die Erteilung offen (nicht „ja“). -/
theorem erteilung_ohne_entscheidung_offen : (Erteilung.mk true true .offen .offen .offen).ergebnis = .offen := by
  decide

/-- Befund `eine_verneinung_genuegt`: eine einzige verneinte Wertung entscheidet, auch wenn die anderen offen sind. -/
theorem eine_verneinung_genuegt : (Erteilung.mk true true .nein .offen .offen).ergebnis = .nein ∧
    (Erteilung.mk true true .offen .nein .offen).ergebnis = .nein ∧ (Erteilung.mk true true .offen .offen .nein).ergebnis = .nein := by
  decide

/-- Befund `fehlender_zweck_nein`: ohne den Zweck oder ohne Kostenaufstellung wird nicht bewilligt, gleich wie die Wertungen
    ausfallen. -/
theorem fehlender_zweck_nein (e : Erteilung) (h : e.zweck = false ∨ e.aufstellungVorgelegt = false) : e.ergebnis = .nein := by
  unfold Erteilung.ergebnis
  rcases h with h | h <;> simp [h]

example : (Erteilung.mk false true .ja .ja .ja).ergebnis = .nein :=
  fehlender_zweck_nein _ (Or.inl rfl)

example : verbotFrei ⟨true, false, true, true⟩ = .nein := by decide

/-- Befund: alles bejaht ergibt `ja`; ein Offen bleibt offen. -/
theorem alle_bejaht_ja : (Erteilung.mk true true .ja .ja .ja).ergebnis = .ja ∧
    (Erteilung.mk true true .ja .offen .ja).ergebnis = .offen := by
  decide

/-! ## Ankündigung, Strafen -/

/-- § 6: vor Erteilung der Bewilligung darf eine Sammlung nicht öffentlich angekündigt werden. Auf ausgenommene Sammlungen findet
    das Gesetz keine Anwendung (§ 3), und ohne öffentliche Aufforderung liegt keine Sammlung im Sinne des § 2 vor. -/
def ankuendigungZulaessig (s : Sammlung) (angekuendigt : Bool) : Bool :=
  !angekuendigt || !s.oeffentlich || s.ausgenommen || s.bewilligt

/-- Befund `ankuendigung_vor_bewilligung_verboten`: eine nicht ausgenommene öffentliche Sammlung ohne Bewilligung darf nicht
    öffentlich angekündigt werden. -/
theorem ankuendigung_vor_bewilligung_verboten (s : Sammlung) (h1 : s.oeffentlich = true) (h2 : s.ausgenommen = false)
    (h3 : s.bewilligt = false) : ankuendigungZulaessig s true = false := by
  simp [ankuendigungZulaessig, h1, h2, h3]

example : ankuendigungZulaessig beispielStrasseOhne true = false ∧ ankuendigungZulaessig beispielStrasseOhne false = true ∧
    ankuendigungZulaessig ⟨true, true, false, false⟩ true = true := by
  decide

/-- § 10 Abs 1: Geldstrafe bis zu 218 Euro, in ganzen Cent. Die Strafe ist in der Fassung LGBl. Nr. 18/2002 festgesetzt und
    bis zur Kundmachung einer Änderung unverändert (Stand RIS 22. Dezember 2026). -/
def geldstrafeMaxCent : Nat := 21800

example : geldstrafeMaxCent = 21800 := rfl

end AustrianLawLean.StmkSG.Sammlung
