import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.WertungSchnittstelle

/-!
# Volksanwaltschaft: Wer kann sich beschweren, was prüft sie? (Art 148a B-VG)

Fassung: RIS, geltende Fassungen am 13. Dezember 2026 (Bundes-Verfassungsgesetz, Gesetzesnummer 10000138; Volksanwaltschaftsgesetz 1982,
Gesetzesnummer 10000732). Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

**Art 148a Abs 1 B-VG** (`NOR40277962`, ab 12. 6. 2026): „Jedermann kann sich bei der Volksanwaltschaft wegen
behaupteter Missstände in der Verwaltung des Bundes einschließlich dessen Tätigkeit als Träger von Privatrechten, insbesondere wegen
einer behaupteten Verletzung in Menschenrechten, beschweren, sofern er von diesen Missständen betroffen ist und soweit ihm ein Rechtsmittel
nicht oder nicht mehr zur Verfügung steht. Jede solche Beschwerde ist von der Volksanwaltschaft zu prüfen. Dem Beschwerdeführer sind das
Ergebnis der Prüfung sowie die allenfalls getroffenen Veranlassungen mitzuteilen.“

**Art 148a Abs 2 B-VG** (`NOR40277962`): „Die Volksanwaltschaft ist berechtigt, von ihr vermutete Missstände in der Verwaltung des Bundes
einschließlich dessen Tätigkeit als Träger von Privatrechten, insbesondere von ihr vermutete Verletzungen in Menschenrechten, von Amts wegen
zu prüfen.“

**Art 148a Abs 4 B-VG** (`NOR40277962`): „Unbeschadet des Abs. 1 kann sich jedermann wegen behaupteter Säumnis eines Gerichtes mit der
Vornahme einer Verfahrenshandlung bei der Volksanwaltschaft beschweren, sofern er davon betroffen ist. Abs. 2 gilt sinngemäß.“

**§ 8 VAG** (`NOR40135048`, ab 1. 7. 2012): „Insoweit bei Behörden und Dienststellen Anbringen in einer anderen als der deutschen Sprache zulässig sind,
können auch Anbringen bei der Volksanwaltschaft in dieser Sprache eingebracht werden.“

**§ 10 VAG** (`NOR40135050`, ab 1. 7. 2012): „Eingaben an die Volksanwaltschaft und alle sonstigen Schriften, die zur Verwendung in einem Verfahren bei der
Volksanwaltschaft ausgestellt werden, sind von den Stempelgebühren befreit.“

## Rechtsprechung

Abgefragt am 13. 12. 2026: `ris.py judikatur "B-VG Art148a"` beim VfGH (7 Treffer, alle gelesen) und beim VwGH (20 Treffer, die ersten 20 gelesen).

* **VfGH KV1/91, 18. 12. 1992** (`ECLI:AT:VFGH:1992:KV1.1991`, VfSlg 13323): »Unter den Begriff der ‚Verwaltung des Bundes einschließlich dessen
  Tätigkeit als Träger von Privatrechten‘ (Art148a Abs1 und Abs2 B-VG) fällt nicht ‚die (privatwirtschaftliche) Tätigkeit vom Bund
  verschiedener Rechtsträger‘ (so etwa ‚der verstaatlichten Industrie oder der verstaatlichten Banken‘), die somit auch nicht der Kontrolle
  der Volksanwaltschaft unterliegen.« Das geht über den Wortlaut hinaus: Der Wortlaut sagt »Verwaltung des Bundes«; dass die Tätigkeit
  anderer Rechtsträger auch nicht darunterfällt, ist die Auslegung des VfGH (Rechtsprechungssatz `anderer_traeger_nicht_zustaendig`). Zum
  Tabak- und Glücksspielmonopol: »Die Verwaltung der bezogenen staatlichen Monopole erschöpft sich im wesentlichen in der Übertragung der
  Monopolausübung auf Konzessionäre und in der Ausübung eines bloßen Aufsichtsrechtes; die Geschäftsführung jener Rechtsträger, denen die
  Ausübung des Monopols übertragen wurde, läßt sich dem Art148a Abs1 und Abs2 B-VG jedoch nicht mehr unterstellen.« (Das Modell entscheidet
  nicht, wer in einem Fall »anderer Rechtsträger« ist; das ist die Einordnung des Aufrufers.)
* **VfGH KV1/95, 14. 6. 1995** (`ECLI:AT:VFGH:1995:KV1.1995`, VfSlg 14139): »Die Zuständigkeit der Volksanwaltschaft erstreckt sich auf die
  gesamte Verwaltungstätigkeit des Bundes, und zwar ohne Rücksicht darauf, ob es sich dabei um unmittelbare oder mittelbare, um hoheitliche
  oder nichthoheitliche Besorgung von Aufgaben handelt (VfSlg. 13.323/1992).« Und: »Art148a Abs2 B-VG ermächtigt also die
  Volksanwaltschaft jedenfalls auch zur Durchführung von Prüfungen, die über eine Beschwerde hinausgehen, sowie zur Prüfung von vermuteten
  Mißständen ohne jede Beschwerde; irgendeines ‚Anlaßfalles‘ bedarf es dazu nicht.« Zum Rechtsprechungssatz `hoheitlich_wie_privatrecht` und
  `von_amts_wegen_bundesverwaltung`.
* **VfGH B1669/95, 13. 6. 1995** (`ECLI:AT:VFGH:1995:B1669.1995`): wiederholt den Wortlaut des Art 148a Abs 1 (»Weiters kann sich jedermann gemäß Art148a Abs1 B-VG bei der Volksanwaltschaft wegen
  behaupteter Mißstände in der Verwaltung des Bundes beschweren, sofern er von diesen Mißständen betroffen ist und soweit ihm ein
  Rechtsmittel nicht oder nicht mehr zur Verfügung steht«) als Hinweis für das Untätigbleiben einer Fremdenpolizeibehörde; der Wortlaut wird bestätigt, nicht erweitert. Quelle, kein
  Rechtsprechungssatz.
* **VwGH Ro 2018/03/0009, 26. 6. 2019** (`ECLI:AT:VWGH:2019:RO2018030009.J02`): Die Volksanwaltschaft ist »ein Hilfsorgan des Nationalrates
  zur Kontrolle der Verwaltung«; ihre Kontrollakte sind »nicht als Verwaltungsakte anzusehen« und nicht bei den Gerichtshöfen des
  öffentlichen Rechts anfechtbar (Rechtsschutz nicht modelliert).
* Zur Auslegung von „Rechtsmittel nicht oder nicht mehr zur Verfügung“ fand sich keine Entscheidung; ob eines zur Verfügung steht, ist darum eine
  Wertung des Aufrufers (Feld `rechtsmittelVerfuegbar`).

## Befunde

* Für einen Missstand in der Bundesverwaltung besteht die Prüfpflicht (Art 148a Abs 1 Satz 2) genau dann, wenn die Person betroffen ist und ihr kein Rechtsmittel
  (mehr) zur Verfügung steht (`pruefpflicht_gdw`); beides sind **Wertungen**; solange der Grund offen ist, bleibt `pruefen` offen (`pruefen_offen_beispiel`), die
  Ja-nein-Antwort (`pruefpflichtW`) ist schon dann „nein“, wenn eine Voraussetzung feststehend fehlt (`rechtsmittel_schliesst_pflicht_aus`). Das gilt für hoheitliches und privatrechtliches Bundeshandeln gleich
  (`hoheitlich_wie_privatrecht`, VfGH KV1/95).
* Bei behaupteter Säumnis eines Gerichts genügt für die Beschwerde die Betroffenheit (Art 148a Abs 4 „Unbeschadet des Abs. 1“). Ob die Volksanwaltschaft sie
  prüfen **muss**, sagt Abs 4 nicht (Abs 1 Satz 2 spricht von den Beschwerden des Abs 1, Abs 4 verweist auf Abs 2, eine Befugnis): Das Modell gibt dafür einen
  eigenen Ausgang (`beschwerdeMoeglichPflichtNichtGeregelt`).
* Die Tätigkeit eines vom Bund verschiedenen Rechtsträgers (verstaatlichte Industrie, Konzessionäre) gehört nach VfGH KV1/91 nicht zur „Verwaltung des Bundes“
  im Sinn des Art 148a Abs 1 und 2 (`anderer_traeger_nicht_zustaendig`, `von_amts_wegen_sonst`); zu Abs 3 (Menschenrechtsschutz) sagt das Modell nichts.
* Wo keine Prüfpflicht besteht, darf die Volksanwaltschaft die Bundesverwaltung dennoch von Amts wegen prüfen (Art 148a Abs 2;
  `von_amts_wegen_bundesverwaltung`, VfGH KV1/95).

## Nicht modelliert

* Die Landesverwaltung: Art 148i B-VG (Zuständigkeit auf Grund der Erklärung eines Landes) ist nicht gelesen; das Modell liefert dafür
  ausdrücklich `landesverwaltungNichtModelliert`, nie „zuständig“ oder „nicht zuständig“.
* Was ein „Missstand“ ist, ob eine Maßnahme „Verwaltung des Bundes“ ist (Einordnung als Feld `gegenstand`), ob jemand „betroffen“ ist
  (Wertung), die teilweise Verfügbarkeit eines Rechtsmittels („soweit“: nur die Frage ganz oder gar nicht wird gerechnet) und die Prüfung selbst (Ergebnis, Veranlassungen, Mitteilung nach Abs 1 Satz 3; Empfehlungen nach Art 148c).
* Beschwerden über den Inhalt gerichtlicher Entscheidungen (Rechtsprechung): Art 148a nennt nur die Säumnis (Abs 4); das Modell hat dafür
  keinen Gegenstand und liefert über `sonstiger` die Antwort „nicht modelliert“.
* Art 148a Abs 3 (Menschenrechtsschutz, Kommissionen), Abs 5 (Petitionen), Abs 6 (Heimopferrenten); Form und Frist der Beschwerde (§ 5
  VAG verweist auf Teile des AVG), Sprache (§ 8 VAG) und Stempelgebührenfreiheit (§ 10 VAG; beide als Wortlaut oben, ohne Rechenregel).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Art 148a Abs 1, 2 und 4 B-VG | `pruefpflicht_gdw`, `rechtsmittel_schliesst_pflicht_aus`, `anderer_traeger_nicht_zustaendig`

namespace AustrianLawLean.VolksAG.Beschwerde

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.WertungSchnittstelle

/-- Worüber sich jemand beschwert (Einordnung durch den Aufrufer; Art 148a B-VG und Rechtsprechung des VfGH). -/
inductive Gegenstand where
  /-- Hoheitliche Verwaltung des Bundes (Art 148a Abs 1). -/
  | bundesHoheitlich
  /-- Tätigkeit des Bundes als Träger von Privatrechten (Art 148a Abs 1; nach VfGH KV1/95 gleich behandelt). -/
  | bundesPrivatrecht
  /-- Tätigkeit eines vom Bund verschiedenen Rechtsträgers (VfGH KV1/91: nicht Verwaltung des Bundes). -/
  | andererRechtstraeger
  /-- Behauptete Säumnis eines Gerichts mit einer Verfahrenshandlung (Art 148a Abs 4). -/
  | gerichtssaeumnis
  /-- Verwaltung eines Landes (Art 148i B-VG, nicht modelliert). -/
  | landesverwaltung
  /-- Alles andere (nicht modelliert). -/
  | sonstiger
  deriving DecidableEq, Repr

/-- Eine Beschwerde an die Volksanwaltschaft. Alle Felder sind Pflichtfelder (keine stillen Voreinstellungen). -/
structure Beschwerde where
  /-- Einordnung des Beschwerdegegenstands. -/
  gegenstand : Gegenstand
  /-- Der Beschwerdeführer ist von dem behaupteten Missstand betroffen (Abs 1 und 4; Wertung des Aufrufers). -/
  betroffen : Wertung
  /-- Ihm steht ein Rechtsmittel (noch) zur Verfügung (Abs 1; Wertung des Aufrufers). -/
  rechtsmittelVerfuegbar : Wertung
  deriving DecidableEq, Repr

/-- Antwort auf die Frage, ob die Volksanwaltschaft die Beschwerde prüfen muss. „Keine Pflicht“ heißt nicht „keine Prüfung“. -/
inductive Pruefung where
  /-- Art 148a Abs 1 Satz 2: „Jede solche Beschwerde ist von der Volksanwaltschaft zu prüfen.“ -/
  | mussGeprueftWerden
  /-- Art 148a Abs 4: Die Beschwerde wegen Säumnis eines Gerichts ist möglich; ob eine Prüfpflicht besteht, sagt Abs 4 nicht. -/
  | beschwerdeMoeglichPflichtNichtGeregelt
  /-- Der Beschwerdeführer ist nicht betroffen (Abs 1 und Abs 4). -/
  | keinePflichtNichtBetroffen
  /-- Ein Rechtsmittel steht (noch) zur Verfügung (Abs 1 „soweit“). -/
  | keinBeschwerderechtRechtsmittel
  /-- Kein Missstand „in der Verwaltung des Bundes“ im Sinn von VfGH KV1/91. -/
  | nichtZustaendigAndererRechtstraeger
  /-- Landesverwaltung: nicht modelliert (Art 148i B-VG). -/
  | landesverwaltungNichtModelliert
  /-- Nicht modelliert. -/
  | nichtModelliert
  /-- Eine Wertung (Betroffenheit, Rechtsmittel) ist offen und gibt den Ausschlag. -/
  | offen
  deriving DecidableEq, Repr

instance : Verfeinerbar Pruefung := Verfeinerbar.flach Pruefung.offen

/-- Art 148a Abs 1 und 4 B-VG mit VfGH KV1/91 und KV1/95: Muss die Volksanwaltschaft die Beschwerde prüfen? Bundesverwaltung (hoheitlich oder
    privatrechtlich): betroffen und kein Rechtsmittel (Abs 1). Der Ergebnistyp nennt den Grund und bleibt offen, solange der Grund offen ist;
    die Ja-nein-Antwort gibt `pruefpflichtW`. Gerichtssäumnis: Beschwerde bei Betroffenheit (Abs 4). -/
def pruefen (b : Beschwerde) : Pruefung :=
  match b.gegenstand with
  | .bundesHoheitlich | .bundesPrivatrecht =>
      match b.betroffen with
      | .nein => .keinePflichtNichtBetroffen
      | .offen => .offen
      | .ja =>
        match b.rechtsmittelVerfuegbar with
        | .ja => .keinBeschwerderechtRechtsmittel
        | .nein => .mussGeprueftWerden
        | .offen => .offen
  | .gerichtssaeumnis =>
      match b.betroffen with
      | .ja => .beschwerdeMoeglichPflichtNichtGeregelt
      | .nein => .keinePflichtNichtBetroffen
      | .offen => .offen
  | .andererRechtstraeger => .nichtZustaendigAndererRechtstraeger
  | .landesverwaltung => .landesverwaltungNichtModelliert
  | .sonstiger => .nichtModelliert

/-- Art 148a Abs 2 B-VG (auch Abs 4 Satz 2) mit VfGH KV1/95: Darf die Volksanwaltschaft den Gegenstand von Amts wegen prüfen? `some true`
    für Bundesverwaltung (hoheitlich und privatrechtlich) und gerichtliche Säumnis; `some false` für andere Rechtsträger
    (VfGH KV1/91); `none` für Landesverwaltung und Sonstiges (nicht modelliert). -/
def vonAmtsWegenPruefbar (g : Gegenstand) : Option Bool :=
  match g with
  | .bundesHoheitlich | .bundesPrivatrecht | .gerichtssaeumnis => some true
  | .andererRechtstraeger => some false
  | .landesverwaltung | .sonstiger => none

/-- Die praktische Antwort zur Prüfpflicht bei Bundesverwaltung (Art 148a Abs 1): betroffen und kein Rechtsmittel; eine feststehend fehlende
    Voraussetzung geht offenen vor. -/
def pruefpflichtW (betroffen rechtsmittelVerfuegbar : Wertung) : Wertung :=
  Wertung.und betroffen (Wertung.nicht rechtsmittelVerfuegbar)

/-- Beide Sichten stimmen im Ja überein. -/
theorem pruefpflichtW_ja_gdw (betroffen rm : Wertung) :
    pruefpflichtW betroffen rm = .ja ↔ pruefen ⟨.bundesHoheitlich, betroffen, rm⟩ = .mussGeprueftWerden := by
  cases betroffen <;> cases rm <;> simp [pruefen, pruefpflichtW, Wertung.und, Wertung.nicht]

/-- Art 148a Abs 1: Bei Bundesverwaltung besteht die Prüfpflicht genau dann, wenn die Betroffenheit feststeht und feststeht, dass kein
    Rechtsmittel (mehr) zur Verfügung steht. -/
theorem pruefpflicht_gdw (g : Gegenstand) (hg : g = .bundesHoheitlich ∨ g = .bundesPrivatrecht) (betroffen rm : Wertung) :
    pruefen ⟨g, betroffen, rm⟩ = .mussGeprueftWerden ↔ (betroffen = .ja ∧ rm = .nein) := by
  rcases hg with rfl | rfl <;> cases betroffen <;> cases rm <;> simp [pruefen]

/-- Steht fest, dass ein Rechtsmittel zur Verfügung steht, gibt es keine Prüfpflicht, auch wenn die Betroffenheit offen ist (Feststehend
    schlägt offen in der praktischen Antwort). -/
theorem rechtsmittel_schliesst_pflicht_aus (betroffen : Wertung) : pruefpflichtW betroffen .ja = .nein := by
  cases betroffen <;> rfl

/-- Werden die Wertungen entschieden, entscheidet sich das Ergebnis nur im Sinn der Verfeinerung. -/
theorem pruefen_monoton (g : Gegenstand) : Monoton (fun w : Wertung × Wertung => pruefen ⟨g, w.1, w.2⟩) := by
  rintro ⟨a, b⟩ ⟨a', b'⟩ ⟨h1, h2⟩
  have h1' : a = .offen ∨ a = a' := h1
  have h2' : b = .offen ∨ b = b' := h2
  show pruefen ⟨g, a, b⟩ = .offen ∨ pruefen ⟨g, a, b⟩ = pruefen ⟨g, a', b'⟩
  rcases h1' with rfl | rfl <;> rcases h2' with rfl | rfl <;> cases g <;>
    first
    | exact Or.inr rfl
    | exact Or.inl rfl
    | (cases a' <;> simp [pruefen])
    | (cases a <;> cases b' <;> simp [pruefen])

/-- Rechtsprechungssatz (VfGH KV1/95): Hoheitliche und nichthoheitliche Besorgung der Bundesverwaltung werden gleich behandelt. -/
theorem hoheitlich_wie_privatrecht (betroffen rm : Wertung) :
    pruefen ⟨.bundesHoheitlich, betroffen, rm⟩ = pruefen ⟨.bundesPrivatrecht, betroffen, rm⟩ := by
  cases betroffen <;> cases rm <;> rfl

/-- Art 148a Abs 4: Bei Gerichtssäumnis spielt ein offenes Rechtsmittel keine Rolle. -/
theorem saeumnis_ohne_rechtsmittelbedingung (betroffen rm rm' : Wertung) :
    pruefen ⟨.gerichtssaeumnis, betroffen, rm⟩ = pruefen ⟨.gerichtssaeumnis, betroffen, rm'⟩ := by
  cases betroffen <;> rfl

/-- Rechtsprechungssatz (VfGH KV1/91, zu Art 148a Abs 1 und 2): Die Tätigkeit eines vom Bund verschiedenen Rechtsträgers ist nicht
    Verwaltung des Bundes, bei jeder Betroffenheit und jedem Rechtsmittelstand. -/
theorem anderer_traeger_nicht_zustaendig (betroffen rm : Wertung) :
    pruefen ⟨.andererRechtstraeger, betroffen, rm⟩ = .nichtZustaendigAndererRechtstraeger := rfl

/-- Rechtsprechungssatz (VfGH KV1/95): Von Amts wegen darf die Volksanwaltschaft die Bundesverwaltung (hoheitlich wie privatrechtlich) und
    die Säumnis eines Gerichts auch ohne Beschwerde prüfen, unabhängig von Betroffenheit und Rechtsmittel (der Satz hängt nicht von
    der Beschwerde ab). -/
theorem von_amts_wegen_bundesverwaltung (g : Gegenstand)
    (hg : g = .bundesHoheitlich ∨ g = .bundesPrivatrecht ∨ g = .gerichtssaeumnis) :
    vonAmtsWegenPruefbar g = some true := by
  rcases hg with rfl | rfl | rfl <;> rfl

/-- Auch wo keine Prüfpflicht besteht (ein Rechtsmittel ist noch offen, oder die Person ist nicht betroffen), darf die Volksanwaltschaft
    die Bundesverwaltung von Amts wegen prüfen: Es besteht dann aber keine Pflicht gegenüber der Person (Beispiele). -/
theorem rechtsmittel_offen_aber_von_amts_wegen :
    pruefen ⟨.bundesHoheitlich, .ja, .ja⟩ = .keinBeschwerderechtRechtsmittel ∧
    pruefen ⟨.bundesHoheitlich, .nein, .nein⟩ = .keinePflichtNichtBetroffen ∧
    vonAmtsWegenPruefbar .bundesHoheitlich = some true := by
  decide

/-- Bei anderen Rechtsträgern (VfGH KV1/91) besteht auch das Recht von Amts wegen nicht, bei Landesverwaltung und Sonstigem ist es nicht
    modelliert (`none`, nicht „nein“). -/
theorem von_amts_wegen_sonst :
    vonAmtsWegenPruefbar .andererRechtstraeger = some false ∧
    vonAmtsWegenPruefbar .landesverwaltung = none ∧ vonAmtsWegenPruefbar .sonstiger = none := by
  decide

/-- Beispiele, jeder Ausgang erreicht: betroffen und Rechtsmittel abgelaufen: muss geprüft werden; Rechtsmittel noch offen: kein
    Beschwerderecht; nicht betroffen: keine Pflicht; Gerichtssäumnis: Beschwerde möglich, Pflicht nicht geregelt; Konzessionär: nicht
    zuständig; Landesverwaltung und Sonstiges: nicht modelliert; offene Betroffenheit: offen. -/
theorem pruefen_beispiele :
    pruefen ⟨.bundesHoheitlich, .ja, .nein⟩ = .mussGeprueftWerden ∧
    pruefen ⟨.bundesHoheitlich, .ja, .ja⟩ = .keinBeschwerderechtRechtsmittel ∧
    pruefen ⟨.bundesPrivatrecht, .nein, .nein⟩ = .keinePflichtNichtBetroffen ∧
    pruefen ⟨.gerichtssaeumnis, .ja, .ja⟩ = .beschwerdeMoeglichPflichtNichtGeregelt ∧
    pruefen ⟨.gerichtssaeumnis, .nein, .nein⟩ = .keinePflichtNichtBetroffen ∧
    pruefen ⟨.andererRechtstraeger, .ja, .nein⟩ = .nichtZustaendigAndererRechtstraeger ∧
    pruefen ⟨.landesverwaltung, .ja, .nein⟩ = .landesverwaltungNichtModelliert ∧
    pruefen ⟨.sonstiger, .ja, .nein⟩ = .nichtModelliert := by
  decide

/-- Offene Wertungen: Betroffenheit offen und Rechtsmittel abgelaufen: offen; Rechtsmittel offen beurteilt: offen. -/
theorem pruefen_offen_beispiel :
    pruefen ⟨.bundesHoheitlich, .offen, .nein⟩ = .offen ∧ pruefen ⟨.bundesHoheitlich, .ja, .offen⟩ = .offen ∧
    pruefen ⟨.gerichtssaeumnis, .offen, .nein⟩ = .offen := by
  decide

end AustrianLawLean.VolksAG.Beschwerde
