import AustrianLawLean.StmkFischG.Fischerkarte

/-!
# Steiermärkisches Fischereigesetz 2000: Schonzeiten, Mindestfanglängen, Verfall (§§ 12, 26, 26a)

Fassung: RIS, geltende Fassung am 13. Dezember 2026 (CC BY 4.0). Steiermärkisches Fischereigesetz 2000,
Gesetzesnummer 20000870: § 12 (`LST40033148`), § 26 (`LST40035346`), § 26a (`LST40016607`). Verordnung der Steiermärkischen
Landesregierung vom 11. Dezember 2000 über die Schonzeiten und Mindestfanglängen von Wassertieren, LGBl. Nr. 81/2000,
Gesetzesnummer 20000321: § 1 (`LST40005553`), § 2 (`LST40005554`), in Kraft seit 28. Dezember 2000.

Zitate:
* **§ 12 Abs 1 Satz 1 und 3:** „Für bestimmte Wassertiere sind von der Landesregierung unter Bedachtnahme auf die natürliche
  Fortpflanzung Schonzeiten und Mindestfanglängen nach Anhörung des Fischereibeirates und des Landesfischereiverbandes durch
  Verordnung festzusetzen.“ und „Innerhalb der Schonzeit dürfen geschonte Wassertiere weder gezielt befischt noch entnommen
  werden.“
* **§ 12 Abs 2 (Auszug):** „Die Bezirksverwaltungsbehörde kann bei Gefährdung oder zur Wiederherstellung des natürlichen
  Bestandes an Wassertieren (§ 6 Abs. 1) oder zu wissenschaftlichen Zwecken nach Anhörung des Fischereibeirates die nach Abs. 1
  festgelegten Maßnahmen für den gesamten politischen Bezirk oder einzelne Fischwässer verlängern, aufheben oder sonst
  abändern.“
* **Verordnung § 1 (Auszug der Tabelle, Zeilen Hecht bis Regenbogenforelle, wörtlich):** „Hecht von 1. 1. bis 15. 5. 40 cm“,
  „Zander von 1. 3. bis 31. 5 40 cm“, „Äsche von 15. 2. bis 15. 6. 32 cm“, „Huchen von 1. 3. bis 30. 6. 85 cm“,
  „Nase von 15. 3. bis 31. 5. 30 cm“, „Barbe von 1. 4. bis 30. 6. 30 cm“, „Brachse von 1. 4. bis 30. 5. 25 cm“,
  „Wels von 15. 4. bis 30. 6. 70 cm“, „Karpfen (in Fließgewässern) von 15. 5. bis 30. 6. 35 cm“, „Schleie von 1. 5. bis 30. 6.
  25 cm“, „Aalrute von 1. 1. bis 15. 3. 35 cm“, „Bachforelle von 16. 9. bis 15. 3. 23 cm“, „Seeforelle von 16. 9. bis 15. 3.
  50 cm“, „Bachsaibling von 16. 9. bis 15. 3. 23 cm“, „Regenbogenforelle von 1. 1. bis 15. 3. 23 cm“, „Barsch von 1. 4. bis
  30. 6. –“, „Bitterling ganzjährig“, „Aitel – _“.
* **Verordnung § 2 Satz 1:** „Bei der Feststellung der Mindestfanglänge ist von der Kopfspitze bis zum Ende der ausgestreckten
  Schwanzflosse auszugehen.“
* **§ 26 Abs 1 lit h, Abs 2 und 3:** „Eine Verwaltungsübertretung begeht, wer … h) gegen die Entnahmeverbote betreffend
  Schonzeiten und Mindestfanglängen gemäß § 12 Abs. 1 verstößt, …“, „Der Versuch ist strafbar.“ und „Verwaltungsübertretungen
  gemäß Abs. 1 und 2 sind von der Bezirksverwaltungsbehörde mit Geldstrafe bis zu Euro 2.200,– zu bestrafen.“
* **§ 26a Abs 1 Z 1 bis 3:** „Die Strafe des Verfalls von Wassertieren, Angelgeräten oder anderen zum Fischen dienenden
  Gegenständen ist von der Behörde auszusprechen, wenn eine Person 1. fischt, ohne im Besitz einer Fischerkarte, einer
  Fischergastkarte oder eines Erlaubnisscheines zu sein, 2. verbotene Fangarten, -mittel oder -vorrichtungen an- oder verwendet
  oder 3. die Schonvorschriften verletzt.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Lesarten und Anwendungen (im Modell gekennzeichnet)

* **Mindestfanglänge erreicht (Lesart):** Die Verordnung nennt „40 cm“ als Mindestfanglänge. Das Modell entnimmt ein Tier
  genau dann als untermaßig, wenn seine Länge **kleiner** ist (ein Tier von genau 40 cm erreicht die Mindestfanglänge).
* **Entnahme (Lesart des Modells):** § 26 Abs 1 lit h nennt „Entnahmeverbote betreffend Schonzeiten und Mindestfanglängen“;
  das Modell liest daraus: Die Entnahme ist nach der Verordnung verboten, wenn das Tier in der Schonzeit gefangen wurde
  (§ 12 Abs 1 Satz 3) oder die Mindestfanglänge nicht erreicht. Für untermaßige Tiere sagt § 12 Abs 1 nur, dass Mindestfanglängen
  durch Verordnung festzusetzen sind; dass das Unterschreiten die Entnahme verbietet, folgt aus lit h.
* **Wrap-around der Schonzeit:** Die Salmoniden-Schonzeit „von 16. 9. bis 15. 3.“ reicht über den Jahreswechsel; das Modell
  prüft den Tag im Jahr (Monat und Tag), nicht das Datum.
* **Kein Verbot ist keine Erlaubnis:** `Entnahme.keinVerbotNachVerordnung` heißt nur, dass die Verordnung die Entnahme nicht
  verbietet. Andere Vorschriften (Erlaubnisschein nach § 11, Fangbeschränkungen des § 14, Abweichungen nach § 12 Abs 2 durch die
  Bezirksverwaltungsbehörde für einen Bezirk oder ein Fischwasser) bleiben unberührt.

## Rechtsprechung

Abgefragt: `ris.py judikatur --suchworte "Fischereigesetz Steiermark" --gericht Vwgh` (2 Treffer, nur § 9 und das Gesetz 1964:
siehe `Fischerkarte`), bei `Justiz` 0 Treffer; „Schonzeit“ führte nicht zu einer Entscheidung zu § 12. Keine Rechtsprechung
zitiert.

## Befunde

* **Gleiche Herbst-Schonzeit für drei Salmoniden (`salmoniden_schonzeit_gleich`):** Bachforelle, Seeforelle und Bachsaibling sind
  genau vom 16. 9. bis 15. 3. geschont; nur ihre Mindestfanglängen unterscheiden sich (23, 50 und 23 cm).
* **Die Regenbogenforelle hat die Schonzeit nur im Frühjahr (`regenbogenforelle_schonzeit_nur_fruehjahr`):** vom 1. 1. bis
  15. 3.; im Herbst, in dem die drei anderen geschont sind, gilt für sie nach der Verordnung kein Entnahmeverbot (nur das
  Mindestmaß von 23 cm). Im Modell: `regenbogenforelle_herbst_nicht_geschont`.
* **Genaue Tage (`schonzeit_grenzen`):** Hecht: am 15. 5. noch geschont, am 16. 5. nicht; Bachforelle: am 15. 3. geschont, am
  16. 3. nicht, am 15. 9. nicht, am 16. 9. wieder geschont.
* **Entnahme (`entnahme_erlaubt_gdw`):** Nach der Verordnung ist die Entnahme genau dann nicht verboten, wenn das Tier nicht in
  der Schonzeit gefangen wurde und die Mindestfanglänge erreicht (für Arten mit Mindestfanglänge).
* **Verfall muss ausgesprochen werden (`verfall_auszusprechen`):** § 26a
  Abs 1 schreibt vor, dass die Behörde den Verfall ausspricht, wenn einer der drei Fälle vorliegt (Wortlaut „ist … auszusprechen“).

## Nicht modelliert

* Die übrigen Zeilen der Tabelle (Aitel mit „–“, Koppe, Zingel, Schied, Schneider, Schmerle, Hasel, Rotauge, Strömer, Güster,
  Nerfling, Rußnase, Sichling, Zobel, Zope, Sterlet, Karausche, Laube, Ellritze, Gründlinge, Rotfeder, Seesaibling („28 cm/–“,
  Doppelangabe), Kaulbarsch, Steinbeißer, Neunaugen, Krebse mit der Weibchen-Regel, Muscheln und die ganzjährig geschützten
  Arten außer dem Bitterling), Karpfen in stehenden Gewässern (nicht in der Tabelle).
* Abweichungen nach § 12 Abs 2 (Verlängerung, Aufhebung, Änderung für einen Bezirk oder ein Fischwasser), das Verbot des
  gezielten Befischens in der Schonzeit als eigener Tatbestand (hier nur die Entnahme), der Besatz (§ 6), verbotene Fangmittel
  (§ 13), Fischpässe und Netze (§ 14), der Elektrofischfang (§ 15), Verwaltungsübertretungen außer § 26 Abs 1 lit e und h.
* Verschulden, Strafzumessung und Verjährung.
* Wechselwirkung § 9 Abs 1 Satz 3 und § 26a Abs 1 Z 1: Nach dem Wortlaut der Z 1 („fischt, ohne im Besitz einer Fischerkarte … zu sein“) könnte auch ein begleiteter Fischer unter 14 ohne Karte erfasst sein; `verfallAuszusprechen` nimmt die Tatsachen als Eingaben und entscheidet das nicht.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 12, 26, 26a Stmk. FischG 2000, Schonzeiten-Verordnung LGBl. Nr. 81/2000 | `entnahme_erlaubt_gdw`, `schonzeit_grenzen`, `bachforelle_schonzeit_gdw`, `salmoniden_schonzeit_gleich`, `regenbogenforelle_schonzeit_nur_fruehjahr`, `verfall_auszusprechen`

namespace AustrianLawLean.StmkFischG.Fangregeln

/-- Ein Tag im Jahr (Monat und Tag), ohne Jahr. -/
structure Tagesmarke where
  monat : Nat
  tag : Nat
  deriving DecidableEq, Repr

/-- Zahl zur Ordnung der Tage im Jahr: `monat * 100 + tag`. -/
def Tagesmarke.zahl (t : Tagesmarke) : Nat := t.monat * 100 + t.tag

/-- Zeitraum der Schonzeit „von … bis …“ (beide Tage eingeschlossen). Reicht `von` hinter `bis`, geht der Zeitraum über den
    Jahreswechsel („von 16. 9. bis 15. 3.“). -/
structure Schonzeit where
  von : Tagesmarke
  bis : Tagesmarke
  deriving DecidableEq, Repr

/-- Liegt der Tag `t` in der Schonzeit? -/
def Schonzeit.enthaelt (s : Schonzeit) (t : Tagesmarke) : Bool :=
  if s.von.zahl ≤ s.bis.zahl then s.von.zahl ≤ t.zahl && t.zahl ≤ s.bis.zahl
  else s.von.zahl ≤ t.zahl || t.zahl ≤ s.bis.zahl

/-- Welche Schonzeit die Verordnung festsetzt. -/
inductive Schutz where
  /-- Ein Zeitraum „von … bis …“. -/
  | zeitraum (s : Schonzeit)
  /-- „ganzjährig“. -/
  | ganzjaehrig
  /-- „–“: keine Schonzeit festgesetzt. -/
  | keine
  deriving DecidableEq, Repr

/-- Die Arten der Tabelle, die das Modell enthält (siehe „Nicht modelliert“). -/
inductive Art where
  | hecht | zander | aesche | huchen | nase | barbe | brachse | wels | karpfenInFliessgewaessern | schleie
  | aalrute | bachforelle | seeforelle | bachsaibling | regenbogenforelle | barsch | bitterling | aitel
  deriving DecidableEq, Repr

/-- Schonzeit nach § 1 der Verordnung. -/
def schutz : Art → Schutz
  | .hecht => .zeitraum ⟨⟨1, 1⟩, ⟨5, 15⟩⟩
  | .zander => .zeitraum ⟨⟨3, 1⟩, ⟨5, 31⟩⟩
  | .aesche => .zeitraum ⟨⟨2, 15⟩, ⟨6, 15⟩⟩
  | .huchen => .zeitraum ⟨⟨3, 1⟩, ⟨6, 30⟩⟩
  | .nase => .zeitraum ⟨⟨3, 15⟩, ⟨5, 31⟩⟩
  | .barbe => .zeitraum ⟨⟨4, 1⟩, ⟨6, 30⟩⟩
  | .brachse => .zeitraum ⟨⟨4, 1⟩, ⟨5, 30⟩⟩
  | .wels => .zeitraum ⟨⟨4, 15⟩, ⟨6, 30⟩⟩
  | .karpfenInFliessgewaessern => .zeitraum ⟨⟨5, 15⟩, ⟨6, 30⟩⟩
  | .schleie => .zeitraum ⟨⟨5, 1⟩, ⟨6, 30⟩⟩
  | .aalrute => .zeitraum ⟨⟨1, 1⟩, ⟨3, 15⟩⟩
  | .bachforelle => .zeitraum ⟨⟨9, 16⟩, ⟨3, 15⟩⟩
  | .seeforelle => .zeitraum ⟨⟨9, 16⟩, ⟨3, 15⟩⟩
  | .bachsaibling => .zeitraum ⟨⟨9, 16⟩, ⟨3, 15⟩⟩
  | .regenbogenforelle => .zeitraum ⟨⟨1, 1⟩, ⟨3, 15⟩⟩
  | .barsch => .zeitraum ⟨⟨4, 1⟩, ⟨6, 30⟩⟩
  | .bitterling => .ganzjaehrig
  | .aitel => .keine

/-- Mindestfanglänge in Zentimeter nach § 1 der Verordnung; `none`: keine festgesetzt („–“ oder leer). -/
def mindestfanglaengeCm : Art → Option Nat
  | .hecht => some 40
  | .zander => some 40
  | .aesche => some 32
  | .huchen => some 85
  | .nase => some 30
  | .barbe => some 30
  | .brachse => some 25
  | .wels => some 70
  | .karpfenInFliessgewaessern => some 35
  | .schleie => some 25
  | .aalrute => some 35
  | .bachforelle => some 23
  | .seeforelle => some 50
  | .bachsaibling => some 23
  | .regenbogenforelle => some 23
  | .barsch => none
  | .bitterling => none
  | .aitel => none

/-- Ist die Art am Tag `t` geschont? -/
def geschont (a : Art) (t : Tagesmarke) : Bool :=
  match schutz a with
  | .zeitraum s => s.enthaelt t
  | .ganzjaehrig => true
  | .keine => false

/-- Ein gefangenes Tier. `laengeMm`: Länge von der Kopfspitze bis zum Ende der ausgestreckten Schwanzflosse in Millimeter
    (Verordnung § 2). -/
structure Fang where
  art : Art
  tag : Tagesmarke
  laengeMm : Nat
  deriving DecidableEq, Repr

/-- Ausgang der Prüfung nach der Verordnung. -/
inductive Entnahme where
  /-- Die Verordnung verbietet die Entnahme nicht (andere Vorschriften bleiben unberührt, siehe Dateikopf). -/
  | keinVerbotNachVerordnung
  /-- Verboten: Fang in der Schonzeit (§ 12 Abs 1 Satz 3). -/
  | verbotenSchonzeit
  /-- Verboten: Mindestfanglänge nicht erreicht (§ 12 Abs 1 Satz 1, § 26 Abs 1 lit h; Lesart). -/
  | verbotenMindestfanglaenge
  /-- Verboten aus beiden Gründen. -/
  | verbotenBeides
  deriving DecidableEq, Repr

/-- Ist die Mindestfanglänge nicht erreicht? (Lesart: kleiner als die Mindestfanglänge, Millimeter gegen Zentimeter.) -/
def untermassig (f : Fang) : Bool :=
  match mindestfanglaengeCm f.art with
  | some cm => f.laengeMm < cm * 10
  | none => false

/-- § 12 Abs 1 mit der Verordnung (§ 1 und § 2): Entnahme nach der Verordnung. -/
def entnahme (f : Fang) : Entnahme :=
  match geschont f.art f.tag, untermassig f with
  | false, false => .keinVerbotNachVerordnung
  | true, false => .verbotenSchonzeit
  | false, true => .verbotenMindestfanglaenge
  | true, true => .verbotenBeides

/-- **Satz:** Nach der Verordnung ist die Entnahme genau dann nicht verboten, wenn das Tier nicht in der Schonzeit gefangen
    wurde und nicht untermaßig ist (für alle Arten und alle Fänge der Tabelle). -/
theorem entnahme_erlaubt_gdw (f : Fang) :
    entnahme f = .keinVerbotNachVerordnung ↔ geschont f.art f.tag = false ∧ untermassig f = false := by
  unfold entnahme
  cases geschont f.art f.tag <;> cases untermassig f <;> simp

/-- Beispiel zu `entnahme_erlaubt_gdw`, alle vier Ausgänge: Hecht am 20. 6. mit 45 cm (kein Verbot), am 20. 6. mit 39,9 cm
    (untermaßig), am 10. 3. mit 45 cm (Schonzeit), am 10. 3. mit 30 cm (beides). -/
example :
    entnahme ⟨.hecht, ⟨6, 20⟩, 450⟩ = .keinVerbotNachVerordnung ∧
    entnahme ⟨.hecht, ⟨6, 20⟩, 399⟩ = .verbotenMindestfanglaenge ∧
    entnahme ⟨.hecht, ⟨3, 10⟩, 450⟩ = .verbotenSchonzeit ∧
    entnahme ⟨.hecht, ⟨3, 10⟩, 300⟩ = .verbotenBeides := by
  decide

/-- Grenzfall der Mindestfanglänge (beide Seiten, Lesart): Ein Hecht von genau 40 cm ist nicht untermaßig, einer von
    399 mm schon. -/
example : untermassig ⟨.hecht, ⟨6, 20⟩, 400⟩ = false ∧ untermassig ⟨.hecht, ⟨6, 20⟩, 399⟩ = true := by decide

/-- **Satz (Grenzen für alle Arten der Tabelle):** Der erste und der letzte Tag jeder Schonzeit sind geschont, und bei jeder Art mit
    Mindestfanglänge ist ein Tier mit genau dieser Länge nicht untermaßig, eines mit einem Millimeter weniger schon. -/
theorem tabelle_grenzen (a : Art) (t : Tagesmarke) :
    (∀ s, schutz a = .zeitraum s → s.enthaelt s.von = true ∧ s.enthaelt s.bis = true) ∧
    (∀ cm, mindestfanglaengeCm a = some cm → untermassig ⟨a, t, cm * 10⟩ = false ∧ untermassig ⟨a, t, cm * 10 - 1⟩ = true) := by
  refine ⟨?_, ?_⟩
  · cases a <;> intro s hs <;> simp [schutz] at hs <;> subst hs <;> decide
  · cases a <;> intro cm hx <;> simp [mindestfanglaengeCm] at hx <;> subst hx <;> simp [untermassig, mindestfanglaengeCm]

/-- Eine Art ohne Mindestfanglänge (Aitel: „–“) ist nie untermaßig, auch nicht mit 1 mm. -/
theorem aitel_nie_untermassig (f : Fang) (h : f.art = .aitel) : untermassig f = false := by
  simp [untermassig, h, mindestfanglaengeCm]

/-- Beispiel zu `aitel_nie_untermassig` und `entnahme`: Ein Aitel von 1 mm: kein Verbot nach der Verordnung (andere
    Vorschriften, etwa der Tierschutz, bleiben unberührt). Beim ganzjährig geschonten Bitterling ist jede Entnahme
    verboten. -/
example : entnahme ⟨.aitel, ⟨7, 1⟩, 1⟩ = .keinVerbotNachVerordnung ∧
    entnahme ⟨.bitterling, ⟨7, 1⟩, 100⟩ = .verbotenSchonzeit := by decide

/-- **Satz (Grenzen der Schonzeit):** Für den Hecht (1. 1. bis 15. 5.) sind der 1. 1., der 15. 5., aber nicht der 16. 5. und
    nicht der 31. 12. geschont (31. 12. ist nicht in der Schonzeit, weil sie am 1. 1. beginnt); für die Bachforelle
    (16. 9. bis 15. 3.) sind der 15. 3., der 16. 9. und der 31. 12. geschont, der 16. 3. und der 15. 9. nicht. -/
theorem schonzeit_grenzen :
    geschont .hecht ⟨1, 1⟩ = true ∧ geschont .hecht ⟨5, 15⟩ = true ∧ geschont .hecht ⟨5, 16⟩ = false ∧
    geschont .hecht ⟨12, 31⟩ = false ∧
    geschont .bachforelle ⟨3, 15⟩ = true ∧ geschont .bachforelle ⟨3, 16⟩ = false ∧
    geschont .bachforelle ⟨9, 15⟩ = false ∧ geschont .bachforelle ⟨9, 16⟩ = true ∧
    geschont .bachforelle ⟨12, 31⟩ = true ∧ geschont .bachforelle ⟨1, 1⟩ = true := by
  decide

/-- **Satz (Schonzeit über den Jahreswechsel):** Die Salmoniden-Schonzeit `16. 9.` bis `15. 3.` gilt für alle Tage im
    Jahr genau dann, wenn der Tag bis 15. 3. oder ab 16. 9. liegt (für alle Tagesmarken). -/
theorem bachforelle_schonzeit_gdw (t : Tagesmarke) :
    geschont .bachforelle t = true ↔ t.zahl ≤ 315 ∨ 916 ≤ t.zahl := by
  have h1 : (⟨9, 16⟩ : Tagesmarke).zahl = 916 := rfl
  have h2 : (⟨3, 15⟩ : Tagesmarke).zahl = 315 := rfl
  simp only [geschont, schutz, Schonzeit.enthaelt, h1, h2]
  by_cases a : t.zahl ≤ 315 <;> by_cases b : 916 ≤ t.zahl <;> simp [a, b]

/-- **Befund:** Bachforelle, Seeforelle und Bachsaibling haben für jeden Tag dieselbe Schonzeit. Nur die Mindestfanglängen
    unterscheiden sich: 23, 50 und 23 cm. -/
theorem salmoniden_schonzeit_gleich (t : Tagesmarke) :
    geschont .seeforelle t = geschont .bachforelle t ∧ geschont .bachsaibling t = geschont .bachforelle t ∧
    mindestfanglaengeCm .seeforelle = some 50 ∧ mindestfanglaengeCm .bachforelle = some 23 := by
  simp [geschont, schutz, mindestfanglaengeCm]

/-- **Befund:** Die Schonzeit der Regenbogenforelle endet am 15. 3. und beginnt nicht im Herbst: Sie ist an einem Tag im
    Jahr (Zahl `t.zahl ≥ 101`, also ab dem 1. 1.) genau dann geschont, wenn er bis zum 15. 3. liegt. -/
theorem regenbogenforelle_schonzeit_nur_fruehjahr (t : Tagesmarke) (h : 101 ≤ t.zahl) :
    geschont .regenbogenforelle t = true ↔ t.zahl ≤ 315 := by
  have h1 : (⟨1, 1⟩ : Tagesmarke).zahl = 101 := rfl
  have h2 : (⟨3, 15⟩ : Tagesmarke).zahl = 315 := rfl
  simp only [geschont, schutz, Schonzeit.enthaelt, h1, h2]
  by_cases a : t.zahl ≤ 315 <;> simp [a, h]

/-- Beispiel zu den beiden Sätzen: Am 1. 10. ist die Bachforelle geschont, die Regenbogenforelle nicht; am 20. 2. sind beide
    geschont. -/
example : geschont .bachforelle ⟨10, 1⟩ = true ∧ geschont .regenbogenforelle ⟨10, 1⟩ = false ∧
    geschont .bachforelle ⟨2, 20⟩ = true ∧ geschont .regenbogenforelle ⟨2, 20⟩ = true := by decide

/-! ## Strafen und Verfall (§ 26, § 26a) -/

/-- Die Verstöße dieses Pakets (`Fischerkarte` und `Fangregeln`). -/
inductive Verstoss where
  /-- § 26 Abs 1 lit e: Fischfang ohne öffentliche Berechtigung. -/
  | ohneBerechtigung
  /-- § 26 Abs 1 lit h: Entnahme entgegen Schonzeit oder Mindestfanglänge. -/
  | entnahmeVerbot
  deriving DecidableEq, Repr

/-- § 26 Abs 3: Höchststrafe in Cent. Für alle Übertretungen des Abs 1 und den Versuch gilt derselbe Rahmen: 2 200 Euro
    (ausgewiesen: die Funktion ist konstant). -/
def hoechststrafeCent (_ : Verstoss) : Nat := Fischerkarte.hoechststrafeCent

/-- **Ausgewiesen (entfaltet die Definition):** Beide Verstöße haben dieselbe Höchststrafe von 2 200 Euro. -/
theorem hoechststrafe_einheitlich (v w : Verstoss) :
    hoechststrafeCent v = hoechststrafeCent w ∧ hoechststrafeCent v = 220000 := ⟨rfl, rfl⟩

/-- § 26a Abs 1: Muss die Behörde den Verfall von Wassertieren, Angelgeräten oder anderen Gegenständen aussprechen? Z 1:
    Fischen ohne Fischerkarte, Fischergastkarte oder Erlaubnisschein; Z 2: verbotene Fangarten, -mittel oder -vorrichtungen;
    Z 3: Verletzung der Schonvorschriften. -/
def verfallAuszusprechen (ohneKarteOderErlaubnis verbotenesFangmittel schonvorschriftVerletzt : Bool) : Bool :=
  ohneKarteOderErlaubnis || verbotenesFangmittel || schonvorschriftVerletzt

/-- **Ausgewiesen (entfaltet die Definition, ein ODER):** Der Verfall ist auszusprechen genau dann, wenn einer der drei Fälle vorliegt; sonst nicht (aus § 26a Abs 1
    folgt nicht, dass er bei anderen Verstößen unzulässig wäre: Abs 1 nennt nur die Fälle, in denen er auszusprechen ist). -/
theorem verfall_auszusprechen (a b c : Bool) :
    verfallAuszusprechen a b c = true ↔ a = true ∨ b = true ∨ c = true := by
  simp [verfallAuszusprechen, or_assoc]

/-- Beispiel: Wer in der Schonzeit einen Hecht entnimmt (Schonvorschrift verletzt, Karte vorhanden, kein verbotenes
    Fangmittel), dessen Fang verfällt; wer alles einhält, nicht. -/
example : verfallAuszusprechen false false true = true ∧ verfallAuszusprechen false false false = false := by decide

end AustrianLawLean.StmkFischG.Fangregeln
