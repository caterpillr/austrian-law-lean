import AustrianLawLean.Grundlagen.Sammlungsrecht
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

* **§ 11 Abs 3** (`LST40004930`): „Auf Sammlungen, die am Tage des Inkrafttretens dieses Gesetzes bereits bewilligt sind, finden nur
  die Bestimmungen der §§ 7 und 8 Anwendung.“
* **§ 12** (`LST40010261`): Die Änderung des § 5 Abs 4 gilt seit 10. 10. 1969, die des § 10 Abs 1 seit 1. 1. 2002.

## Stichtag

Jede Funktion bekommt den Tag des Sachverhalts und antwortet vor dem Geltungsbeginn der gebrauchten Fassungen nicht (`none`), laut den
RIS-Metadaten: Verbot, Erteilung und Ankündigung (§§ 1 bis 4, 6, 7) seit 7. 4. 1964, Sammleralter (§ 5) seit 10. 10. 1969,
Strafe und Übertretung (§ 10) seit 1. 1. 2002 (`StmkSG.Sammlung.geltungsbeginn`). Frühere Fassungen sind nicht modelliert.

Der Wortlaut des § 10 nennt § 8 Abs 2 und § 5 Abs 3 bis 5, nicht § 4 und nicht § 2. Die Strafe für eine Sammlung ohne Bewilligung
folgt daher aus § 1 in Verbindung mit § 10 Abs 1 (Übertretung des § 1).

## Rechtsprechung

Suche im RIS am 23. Dezember 2026: Suchwort ‚Sammlungsgesetz‘ in den Entscheidungstexten (Justiz, VfGH, VwGH, Landesverwaltungsgerichte) und
Norm ‚SammlungsG‘ (VfGH, VwGH, Landesverwaltungsgerichte; auch mit dem Zusatz jedes Landes). Zu diesem Gesetz ist keine Entscheidung verzeichnet. Weitere Treffer betreffen das niederösterreichische
und das oberösterreichische Gesetz, darunter VwGH 28. 11. 1967, 1411/66 (Kompetenz beim Aufruf zum Warenkauf); VfGH 4. 10. 1967, G 5, 6/67,
ist mit diesen Abfragen kein Treffer und wird nur im Rechtssatz zu 1411/66 zitiert.

## Befunde

* `stmk_ohne_bewilligung_nein`: Eine öffentliche, nicht ausgenommene Sammlung ohne Bewilligung ist nicht zulässig.
* `stmk_ausnahme_ja`: Auf eine ausgenommene Sammlung findet das Gesetz keine Anwendung (§ 3 Z 1 bis 7), also auch nicht § 7 und § 6.
* `stmk_dienststelle_verboten_auch_bewilligt`: Eine nicht ausgenommene öffentliche Sammlung in einer Dienststelle ist auch mit
  Bewilligung verboten (§ 7). Das ist eine feste Regel des Gesetzes, keine Wertung.
* `stmk_sammler_unter_zwoelf_unzulaessig`: Wer noch nicht zwölf Jahre alt ist, darf nicht als Sammler eingesetzt werden (§ 5 Abs 4).
* `stmk_sammler_unter_achtzehn_nur_strasse_tags`: Zwischen zwölf und siebzehn Jahren nur bei Straßensammlungen am Tag.
* `stmk_eine_verneinung_genuegt`, `stmk_fehlender_zweck_versagen`: § 4 sagt „nur dann zu bewilligen, wenn“. Fehlt der Zweck oder die
  vorgelegte Kostenaufstellung oder ist eine Wertung verneint, wird nicht bewilligt; liegt alles vor, heißt der Ausgang
  `voraussetzungenErfuellt`, nicht `zuErteilen`.

## Nicht modelliert

Ein Teil der folgenden Punkte (Ausnahmen im Einzelnen, Aufsicht, Strafen, Übergang) ist in `StmkSG.Pflichten` ergänzt; was dort
fehlt, steht in dessen Kopf.

* § 2 Abs 2 (Begriff der Spende) und Abs 3 (Feilbieten): in der Tatsache `oeffentlich` enthalten.
* Aufruf im Internet mit Kontonummer: § 3 Z 7 nimmt Versand, Plakat, Presse, Film, Fernsehen und Rundfunk aus, nennt aber weder
  Internet noch E-Mail. Ob ein solcher Aufruf bewilligungspflichtig ist, ist offen (`Grundlagen.Sammlungsrecht.netzaufrufBewilligungsfrei`);
  wer die Tatsachen `oeffentlich` und `ausgenommen` setzt, entscheidet diese Auslegungsfrage selbst.
* § 4 lit b: Die Angemessenheit der Kosten ist eine Wertung (Feld `kostenVerhaeltnis`), nicht ausgerechnet.
* § 5 Abs 1 bis 3 und 5 (Formen der Sammlung, Auflagen, Sammellisten mit Nummern, Sammelbüchsen): nicht modelliert.
* § 8 (Einsicht, Rechnungslegung, Widerruf der Bewilligung) und § 9 (Zuständigkeit Landesregierung, Bezirksverwaltungsbehörde,
  Bürgermeister, Kundmachung): nicht modelliert.
* § 10 Abs 2 (Irreführung der Spender) und Abs 3 (Verwendung der Geldstrafen); in Abs 1 auch Arrest, Verfall und Kumulierung: nicht modelliert.
* § 10a (Übergang zur Novelle LGBl. Nr. 78/2005: anhängige Verfahren, Instanzenzug), § 10b (Bezeichnungen) und § 11 Abs 3 (beim
  Inkrafttreten 1964 schon bewilligte Sammlungen): nicht modelliert.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: §§ 1, 3, 4, 5, 6, 7, 10 StmkSG | `stmk_ohne_bewilligung_nein`, `stmk_grenzen_altersgrenze`, `stmk_eine_verneinung_genuegt`


namespace AustrianLawLean.StmkSG.Sammlung

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Fristende
open AustrianLawLean.Grundlagen.Sammlungsrecht

/-- Wofür nach dem Geltungsbeginn gefragt wird; jede Gruppe benutzt andere Paragraphen. -/
inductive Gegenstand where
  | verbot
  | erteilung
  | ankuendigung
  | sammler
  | strafe
  deriving DecidableEq

/-- Geltungsbeginn der gebrauchten Fassungen (RIS-Metadaten): das späteste Inkrafttreten der Paragraphen der Gruppe
    (Verbot §§ 1, 2, 3, 7; Erteilung § 4; Ankündigung §§ 3, 6; Sammler § 5; Strafe und Übertretung § 10). -/
def geltungsbeginn : Gegenstand → Datum
  | .verbot => ⟨1964, 4, 7⟩
  | .erteilung => ⟨1964, 4, 7⟩
  | .ankuendigung => ⟨1964, 4, 7⟩
  | .sammler => ⟨1969, 10, 10⟩
  | .strafe => ⟨2002, 1, 1⟩

/-- Tatsachen über eine geplante oder durchgeführte Sammlung. Alle Felder sind Pflichtfelder ohne Voreinstellung. -/
structure Sammlung where
  /-- öffentliche Aufforderung im Sinne des § 2 Abs 1 (an eine Mehrzahl von Personen, an öffentlichen Orten oder von Haus zu Haus; auch das
      Feilbieten mit Erlöshinweis, § 2 Abs 3). Ob ein Aufruf im Internet oder mit Kontonummer darunter fällt, ist offen (Kopf). -/
  oeffentlich : Bool
  /-- Ausnahme nach § 3 Z 1 bis 7 trifft zu -/
  ausgenommen : Bool
  /-- Bewilligung nach § 1 und § 4 liegt vor -/
  bewilligt : Bool
  /-- die Sammlung findet in einer Dienststelle, Anstalt, einem Betrieb des Bundes, des Landes, einer Gemeinde, bei einer anderen öffentlich-rechtlichen Körperschaft oder in einer Schule statt (§ 7) -/
  dienststelle : Bool

/-- Die Regel der geltenden Fassung ohne Datum (`ja`: §§ 1, 3 und 7 stehen nicht entgegen, `nein`: verboten). § 7 gilt auch bei
    Bewilligung. -/
def verbotRegel (s : Sammlung) : Wertung :=
  if !s.oeffentlich || s.ausgenommen then .ja
  else if s.dienststelle then .nein
  else if s.bewilligt then .ja
  else .nein

/-- Verbotsfreiheit am Tag `tag`; vor dem Geltungsbeginn keine Antwort. -/
def verbotFrei (tag : Datum) (s : Sammlung) : Option Wertung :=
  abGeltung (geltungsbeginn .verbot) tag (verbotRegel s)

/-- § 1 Satz 1 in Verbindung mit § 10 Abs 1: eine Übertretung liegt vor, wenn eine öffentliche, nicht ausgenommene Sammlung
    ohne Bewilligung durchgeführt wird. -/
def uebertretungRegel (s : Sammlung) : Bool :=
  s.oeffentlich && !s.ausgenommen && !s.bewilligt

/-- Die Übertretung am Tag `tag` (§ 10 in der geltenden Fassung). -/
def uebertretungOhneBewilligung (tag : Datum) (s : Sammlung) : Option Bool :=
  abGeltung (geltungsbeginn .strafe) tag (uebertretungRegel s)

/-- Befund `stmk_ohne_bewilligung_nein`: Ohne Ausnahme, ohne Bewilligung und außerhalb einer Dienststelle ist die
    öffentliche Sammlung nicht zulässig (`nein`). -/
theorem stmk_ohne_bewilligung_nein (s : Sammlung) (h1 : s.oeffentlich = true) (h2 : s.ausgenommen = false)
    (h3 : s.bewilligt = false) (h4 : s.dienststelle = false) : verbotRegel s = .nein := by
  simp [verbotRegel, h1, h2, h3, h4]

/-- Befund `stmk_ausnahme_ja`: Eine ausgenommene Sammlung steht dem Gesetz nicht entgegen, auch in einer Dienststelle (§ 3). -/
theorem stmk_ausnahme_ja (s : Sammlung) (h1 : s.ausgenommen = true) : verbotRegel s = .ja := by
  simp [verbotRegel, h1]

/-- Befund `stmk_dienststelle_verboten_auch_bewilligt`: Eine nicht ausgenommene öffentliche Sammlung in einer Dienststelle ist auch
    mit Bewilligung verboten (§ 7). -/
theorem stmk_dienststelle_verboten_auch_bewilligt (s : Sammlung) (h1 : s.oeffentlich = true) (h2 : s.ausgenommen = false)
    (h3 : s.dienststelle = true) : verbotRegel { s with bewilligt := true } = .nein := by
  simp [verbotRegel, h1, h2, h3]

/-- Ausgewiesen: Ohne Bewilligung ist eine Übertretung genau dann gegeben, wenn die Sammlung öffentlich und nicht ausgenommen ist.
    Dieser Satz gilt für die Tatbestände des § 1 und § 3, nicht für die Zusatzvorschriften (§ 5, § 6, § 7). -/
theorem stmk_uebertretung_genau_wenn (s : Sammlung) :
    uebertretungRegel s = true ↔ (s.oeffentlich = true ∧ s.ausgenommen = false ∧ s.bewilligt = false) := by
  unfold uebertretungRegel
  cases s.oeffentlich <;> cases s.ausgenommen <;> cases s.bewilligt <;> simp

/-- Beispiel für § 1: eine Straßensammlung ohne Bewilligung. -/
def beispielStrasseOhne : Sammlung := ⟨true, false, false, false⟩

/-- Beispiel für § 3 Z 5: Sammlung unter den Beschäftigten eines Betriebs. -/
def beispielBetriebsinterne : Sammlung := ⟨true, true, false, true⟩

example : verbotFrei ⟨1964, 4, 7⟩ beispielStrasseOhne = some .nein ∧ verbotFrei ⟨1964, 4, 6⟩ beispielStrasseOhne = none ∧
    verbotFrei ⟨2027, 5, 3⟩ beispielBetriebsinterne = some .ja ∧
    verbotFrei ⟨2027, 5, 3⟩ ⟨true, false, true, true⟩ = some .nein ∧
    uebertretungOhneBewilligung ⟨2002, 1, 1⟩ beispielStrasseOhne = some true ∧
    uebertretungOhneBewilligung ⟨2001, 12, 31⟩ beispielStrasseOhne = none := by
  decide

/-! ## Sammler (§ 5 Abs 4) -/

/-- § 5 Abs 4: Sammler müssen das 12. Lebensjahr vollendet haben; vor Vollendung des 18. Lebensjahres nur tagsüber bei
    Straßensammlungen. `alter` in vollendeten Jahren (das Gesetz unterscheidet nur Vollendung), `strasse` und `tagsueber`
    sind Tatsachen. Lesart: „tagsüber“ ist eine Tatfrage des Einsatzes, nicht als Uhrzeit festgelegt. -/
def sammlerRegel (alter : Nat) (strasse tagsueber : Bool) : Bool :=
  if 18 ≤ alter then true else 12 ≤ alter && strasse && tagsueber

/-- Darf eine Person dieses Alters am Tag `tag` als Sammler eingesetzt werden? -/
def sammlerAltersOk (tag : Datum) (alter : Nat) (strasse tagsueber : Bool) : Option Bool :=
  abGeltung (geltungsbeginn .sammler) tag (sammlerRegel alter strasse tagsueber)

/-- Befund `stmk_sammler_unter_zwoelf_unzulaessig`: unter zwölf Jahren kein Einsatz als Sammler, egal wo und wann. -/
theorem stmk_sammler_unter_zwoelf_unzulaessig (alter : Nat) (h : alter < 12) (s t : Bool) :
    sammlerRegel alter s t = false := by
  unfold sammlerRegel
  have h1 : ¬ 18 ≤ alter := by omega
  have h2 : ¬ 12 ≤ alter := by omega
  simp [h1, h2]

/-- Befund `stmk_sammler_unter_achtzehn_nur_strasse_tags`: Zwischen zwölf und siebzehn nur bei Straßensammlungen am Tag. -/
theorem stmk_sammler_unter_achtzehn_nur_strasse_tags (alter : Nat) (h1 : 12 ≤ alter) (h2 : alter < 18) (s t : Bool) :
    sammlerRegel alter s t = (s && t) := by
  unfold sammlerRegel
  have h3 : ¬ 18 ≤ alter := by omega
  simp only [h3, ↓reduceIte]
  simp [h1]

/-- Grenzen des § 5 Abs 4: 11 Jahre nie, 12 Jahre nur bei Straßensammlung am Tag, 17 Jahre ebenso, 18 Jahre ohne Einschränkung. -/
theorem stmk_grenzen_altersgrenze :
    sammlerRegel 11 true true = false ∧ sammlerRegel 12 true true = true ∧
    sammlerRegel 12 false true = false ∧ sammlerRegel 17 true false = false ∧
    sammlerRegel 17 true true = true ∧ sammlerRegel 18 false false = true := by
  decide

example : sammlerAltersOk ⟨1969, 10, 10⟩ 15 true true = some true ∧ sammlerAltersOk ⟨1969, 10, 9⟩ 15 true true = none ∧
    sammlerAltersOk ⟨2027, 5, 3⟩ 15 false true = some false := by
  decide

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

/-- § 4: „Öffentliche Sammlungen sind nur dann zu bewilligen, wenn“ lit a bis c vorliegen: notwendige, nicht hinreichende
    Bedingungen. Fehlt eine, ist zu versagen; liegen alle vor, sind die Voraussetzungen erfüllt. -/
def Erteilung.regel (e : Erteilung) : Erteilungsausgang :=
  Erteilungsausgang.aus .voraussetzungenErfuellt
    (if !e.zweck || !e.aufstellungVorgelegt then .nein
     else Wertung.und e.bedarf (Wertung.und e.kostenVerhaeltnis e.gewaehr))

/-- Der Erteilungsausgang am Tag `tag`. -/
def Erteilung.ergebnis (tag : Datum) (e : Erteilung) : Option Erteilungsausgang :=
  abGeltung (geltungsbeginn .erteilung) tag e.regel

/-- Befund `stmk_eine_verneinung_genuegt`: eine einzige verneinte Wertung entscheidet, auch wenn die anderen offen sind. -/
theorem stmk_eine_verneinung_genuegt : (Erteilung.mk true true .nein .offen .offen).regel = .zuVersagen ∧
    (Erteilung.mk true true .offen .nein .offen).regel = .zuVersagen ∧
    (Erteilung.mk true true .offen .offen .nein).regel = .zuVersagen := by
  decide

/-- Befund `stmk_fehlender_zweck_versagen`: ohne den Zweck oder ohne Kostenaufstellung wird nicht bewilligt, gleich wie die
    Wertungen ausfallen. -/
theorem stmk_fehlender_zweck_versagen (e : Erteilung) (h : e.zweck = false ∨ e.aufstellungVorgelegt = false) :
    e.regel = .zuVersagen := by
  unfold Erteilung.regel
  rcases h with h | h <;> simp [h, Erteilungsausgang.aus]

/-- Befund `stmk_erteilung_nie_zwingend`: § 4 ordnet keine Erteilung an. -/
theorem stmk_erteilung_nie_zwingend (e : Erteilung) : e.regel ≠ .zuErteilen := by
  unfold Erteilung.regel Erteilungsausgang.aus
  split <;> simp

example : (Erteilung.mk true true .ja .ja .ja).ergebnis ⟨1964, 4, 7⟩ = some .voraussetzungenErfuellt ∧
    (Erteilung.mk true true .ja .ja .ja).ergebnis ⟨1964, 4, 6⟩ = none ∧
    (Erteilung.mk true true .ja .offen .ja).regel = .offen ∧ (Erteilung.mk false true .ja .ja .ja).regel = .zuVersagen := by
  decide

/-! ## Ankündigung, Strafen -/

/-- § 6: vor Erteilung der Bewilligung darf eine Sammlung nicht öffentlich angekündigt werden. Auf ausgenommene Sammlungen findet
    das Gesetz keine Anwendung (§ 3), und ohne öffentliche Aufforderung liegt keine Sammlung im Sinne des § 2 vor. -/
def ankuendigungRegel (s : Sammlung) (angekuendigt : Bool) : Bool :=
  !angekuendigt || !s.oeffentlich || s.ausgenommen || s.bewilligt

/-- Ist die Ankündigung am Tag `tag` zulässig? -/
def ankuendigungZulaessig (tag : Datum) (s : Sammlung) (angekuendigt : Bool) : Option Bool :=
  abGeltung (geltungsbeginn .ankuendigung) tag (ankuendigungRegel s angekuendigt)

/-- Befund `stmk_ankuendigung_vor_bewilligung_verboten`: eine nicht ausgenommene öffentliche Sammlung ohne Bewilligung darf nicht
    öffentlich angekündigt werden. -/
theorem stmk_ankuendigung_vor_bewilligung_verboten (s : Sammlung) (h1 : s.oeffentlich = true) (h2 : s.ausgenommen = false)
    (h3 : s.bewilligt = false) : ankuendigungRegel s true = false := by
  simp [ankuendigungRegel, h1, h2, h3]

example : ankuendigungZulaessig ⟨2027, 5, 3⟩ beispielStrasseOhne true = some false ∧
    ankuendigungZulaessig ⟨2027, 5, 3⟩ beispielStrasseOhne false = some true ∧
    ankuendigungZulaessig ⟨1964, 4, 6⟩ beispielStrasseOhne true = none ∧
    ankuendigungRegel ⟨true, true, false, false⟩ true = true := by
  decide

/-- § 10 Abs 1: Geldstrafe bis zu 218 Euro, in ganzen Cent (Fassung LGBl. Nr. 18/2002). -/
def geldstrafeMaxCent (tag : Datum) : Option Nat := abGeltung (geltungsbeginn .strafe) tag 21800

example : geldstrafeMaxCent ⟨2002, 1, 1⟩ = some 21800 ∧ geldstrafeMaxCent ⟨2001, 12, 31⟩ = none := by decide

/-- Die bewilligte Straßensammlung ist zulässig; das Verbot der Ankündigung gilt ab 7. April 1964. -/
theorem stmk_bewilligt_ja_und_ankuendigung_stichtag :
    verbotRegel ⟨true, false, true, false⟩ = .ja ∧
    ankuendigungZulaessig ⟨1964, 4, 7⟩ beispielStrasseOhne true = some false ∧
    ankuendigungZulaessig ⟨1964, 4, 6⟩ beispielStrasseOhne true = none := by
  decide

end AustrianLawLean.StmkSG.Sammlung
