import AustrianLawLean.ASVG.Beitragsgrundlage

/-!
# Wohnbauförderungsbeitrag: Bundesgesetz und Tarife der Länder (WFBG 2018, Tarifgesetze)

Fassung: RIS, geltende Fassung am 7. Dezember 2026, CC BY 4.0. Wohnbauförderungsbeitragsgesetz 2018 (WFBG 2018, BGBl. I Nr. 144/2017):
§ 1 (`NOR40198320`), § 2 (`NOR40218260`); beide Paragraphen lauten im RIS ab 1. Jänner 2027 gleich. Tarife der Länder (Landesrecht
im RIS): Burgenland (`LBG40019740`), Kärnten (`LKT40020911`), Niederösterreich (`LNO40026145`),
Oberösterreich (`LOO40019013`), Salzburg (`LSB40020354`), Steiermark (`LST40022557`), Tirol (`LTI40042083`), Vorarlberg
(`LVB40033348`), Wien (`LWI40017920`). Der Tarif für **Vorarlberg** steht nicht in einem eigenen Tarifgesetz, sondern im 7. Abschnitt
des Vorarlberger Wohnbauförderungsgesetzes (§ 24, Fassung LGBl. Nr. 13/2018); die Titelsuche nach „Wohnbauförderungsbeitrag“ findet ihn
nicht (Review AP 121). **Keine Vollständigkeitsbehauptung** (GitHub-Issue 119): Gelesen ist je Land das Tarifgesetz; ob daneben Sondertarife
bestehen, ist nicht geprüft. Zu den Fassungen ab 2027 wurde nur das Bundesgesetz verglichen (gleichlautend); Vorarlberg § 24 lautet im RIS
mit Stichtag 1. Jänner 2027 gleich, die übrigen Landesgesetze sind im Stand vom 7. Dezember 2026 gelesen.

Zitate:
* **§ 1 Abs 1 WFBG 2018:** „Der Pflicht zur Entrichtung des Wohnbauförderungsbeitrags unterliegen: 1. Dienstnehmer: Personen,
  die auf Grund eines privat- oder öffentlich-rechtlichen Dienstverhältnisses oder als Heimarbeiter beschäftigt sind und Anspruch
  auf Entgelt haben; 2. Dienstgeber: Dienstgeber und Auftraggeber, soweit deren Dienstnehmer bzw. Heimarbeiter beitragspflichtig
  sind.“
* **§ 1 Abs 2 Z 1 und 5 WFBG 2018:** „Ausgenommen von der Abgabenpflicht sind: 1. Lehrlinge;“ und „5. Dienstnehmer, die wegen
  Geringfügigkeit der Beschäftigung im Sinne des § 5 Abs. 1 Z 2 und Abs. 2 ASVG von der gesetzlichen Krankenversicherung oder,
  soweit eine solche nicht in Betracht kommt, von der gesetzlichen Pensionsversicherung ausgenommen sind;“ Z 2: „Dienstnehmer, die
  in Betrieben der Land- und Forstwirtschaft beschäftigt sind und für die das Landarbeitsgesetz 1984, BGBl. Nr. 287/1984, gilt“.
* **§ 2 Abs 1 WFBG 2018:** „Bemessungsgrundlage ist 1. für abgabepflichtige Dienstnehmer, die in der Krankenversicherung
  pflichtversichert oder gemäß § 2 des Beamten-Kranken- und Unfallversicherungsgesetzes – B-KUVG, BGBl. Nr. 200/1967, von der
  Versicherungspflicht ausgenommen sind, die allgemeine Beitragsgrundlage in der Krankenversicherung, 2. für Dienstnehmer, die zwar
  nicht in der Krankenversicherung, jedoch in der Pensionsversicherung pflichtversichert sind, die allgemeine Beitragsgrundlage in
  der Pensionsversicherung. Die Bemessungsgrundlage ist je Dienstverhältnis mit der jeweiligen Höchstbeitragsgrundlage in der
  Krankenversicherung nach dem Allgemeinen Sozialversicherungsgesetz, BGBl. Nr. 189/1955, begrenzt.“
* **§ 2 Abs 2 und 3 WFBG 2018:** „Die Höhe des Tarifs für Dienstnehmer und Dienstgeber bleibt der landesgesetzlichen Regelung
  vorbehalten, wobei der Tarif vom Landesgesetzgeber für alle Abgabepflichtigen einheitlich zu regeln ist und unterjährige sowie
  rückwirkende Tarifänderungen unzulässig sind.“ Und: „Der Dienstgeber hat für jeden von ihm beschäftigten abgabepflichtigen
  Dienstnehmer eine Abgabe in gleicher Höhe zu leisten.“
* **Burgenland, § 1 Burgenländisches Wohnbauförderungsbeitragstarifgesetz (`LBG40019740`):** „Die Höhe des Tarifs des
  Wohnbauförderungsbeitrages für Dienstnehmer und Dienstgeber im Burgenland beträgt je 0,5 % der Bemessungsgrundlage gemäß § 2 Abs. 1
  des Wohnbauförderungsbeitragsgesetzes 2018, BGBl. I Nr. 144/2017.“
* **Kärnten, § 3 K-WZG (`LKT40020911`):** „Die Höhe des Wohnbauförderungsbeitrags im Bundesland Kärnten beträgt für Dienstgeber und
  Dienstnehmer (§ 1 Abs. 1 des Wohnbauförderungsbeitragsgesetzes 2018, BGBl. I Nr. 144/2017, zuletzt in der Fassung BGBl. I
  Nr. 103/2019) jeweils 5 vT der Bemessungsgrundlage gemäß § 2 des Wohnbauförderungsbeitragsgesetzes 2018.“
* **Niederösterreich, § 1 NÖ Wohnbauförderungsbeitragstarifgesetz (`LNO40026145`):** „Die Höhe des Tarifs des Wohnbauförderungsbeitrages
  gemäß § 2 Abs. 2 des Bundesgesetzes über die Einhebung eines Wohnbauförderungsbeitrages (Wohnbauförderungsbeitragsgesetz 2018)
  beträgt für Abgabepflichtige in Niederösterreich 0,5%.“
* **Oberösterreich, § 1 Oö. Wohnbauförderungsbeitragsgesetz (`LOO40019013`):** „Die Höhe des Tarifs des Wohnbauförderungsbeitrags wird
  einheitlich mit 0,5 % der Bemessungsgrundlage gemäß § 2 Abs. 2 des Wohnbauförderungsbeitragsgesetzes 2018, BGBl. I Nr. 144/2017,
  festgelegt.“
* **Salzburg, § 1 Gesetz über die Festsetzung der Höhe des Wohnbauförderungsbeitrags (`LSB40020354`):** „Die Höhe des Tarifs des
  Wohnbauförderungsbeitrags wird einheitlich mit 0,5 % der Bemessungsgrundlage gemäß § 2 Abs 1 des Wohnbauförderungsbeitragsgesetzes
  2018, BGBl I Nr 144/2017, festgelegt.“
* **Steiermark, § 1 Gesetz über die Höhe des Tarifs des Wohnbauförderungsbeitrags (`LST40022557`):** „Die Höhe des Tarifs des
  Wohnbauförderungsbeitrags für Dienstnehmerinnen/Dienstnehmer und Dienstgeberinnen/Dienstgeber wird mit 0,5 % der Bemessungsgrundlage
  gemäß § 2 Abs. 1 des Wohnbaufördungerungsbeitragsgesetzes 2018 festgelegt.“
* **Tirol, § 1 Tiroler Wohnbauförderungsbeitragsgesetz (`LTI40042083`):** „Die Höhe des Tarifs wird einheitlich mit 0,5 % der
  Bemessungsgrundlage gemäß § 2 Abs. 1 des Wohnbauförderungsbeitragsgesetzes 2018, BGBl. I Nr. 144/2017, festgelegt.“
* **Vorarlberg, § 24 Vorarlberger Wohnbauförderungsgesetz (`LVB40033348`, 7. Abschnitt „Wohnbauförderungsbeitrag, Tarif“):** „Der Tarif für
  Dienstnehmer und Dienstgeber beträgt 0,5 %. Im Übrigen gilt für die Erhebung und Verwaltung des Wohnbauförderungsbeitrags die einschlägige
  Regelung des Bundes.“
* **Wien, § 1 Abs 1 Wiener Wohnbauförderungsbeitragstarif 2018 (`LWI40017920`):** „Die Höhe des Tarifs des Wohnbauförderungsbeitrags in Wien
  beträgt für Dienstnehmerinnen bzw. Dienstnehmer und Dienstgeberinnen bzw. Dienstgeber (§ 1 Wohnbauförderungsbeitragsgesetz 2018,
  BGBl. I Nr. 144/2017) jeweils 0,75 % der Bemessungsgrundlage gemäß § 2 Wohnbauförderungsbeitragsgesetz 2018.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfrage `ris.py judikatur "WFBG 2018" --gericht Vwgh` und `--gericht Vfgh`: je 0 Treffer. Keine Entscheidung gelesen. Der
Wohnbauförderungsbeitrag wird von den Trägern der Krankenversicherung eingehoben (§ 4 WFBG 2018, nicht modelliert).

## Spannungen

Keine aus Rechtsprechung oder Materialien belegt. Eine Unstimmigkeit im Wortlaut ändert das Modell nicht:
Niederösterreich, Oberösterreich, Burgenland, Salzburg, Steiermark und Tirol verweisen teils auf § 2 Abs 1, teils auf § 2 Abs 2 des
Bundesgesetzes (Abs 1 enthält die Bemessungsgrundlage, Abs 2 den Tarifvorbehalt); gemeint ist in allen Fällen die Bemessungsgrundlage
nach Abs 1 (Lesart).

## Befunde

* **Acht Länder verlangen 0,5 Prozent, Wien 0,75 Prozent (`tarif_beispiele`, `wien_hoeher`):** Burgenland, Kärnten (5 vT), Niederösterreich,
  Oberösterreich, Salzburg, Steiermark, Tirol und Vorarlberg je 0,5 Prozent für Dienstnehmer und Dienstgeber, Wien je 0,75 Prozent. Bei 3 000 Euro
  Bemessungsgrundlage sind das 15,00 Euro je Seite, in Wien 22,50 Euro; auf der Höchstbeitragsgrundlage (6 930 Euro, 2026) 34,65 Euro und 51,97
  Euro (`hoechst_wien`). Der Tarif für Vorarlberg steht im Wohnbauförderungsgesetz des Landes (`vorarlberg_tarif`).
* **Dienstnehmer und Dienstgeber zahlen gleich viel (Modell: ein Tarif je Land, `tarif`):** § 2 Abs 3 verlangt vom Dienstgeber eine Abgabe in gleicher Höhe; der Dienstnehmer
  trägt seinen Teil über den Abzug vom Entgelt (§ 3).
* **Selbständige, Lehrlinge und Geringfügige zahlen nicht (`selbstaendig_frei`, `ausnahmen_frei`; Definitionssätze, ausgewiesen):** Abgabepflichtig sind nur Dienstnehmer und ihre
  Dienstgeber. Selbständige nach dem GSVG und dem BSVG sind keine Dienstnehmer und tragen den Wohnbauförderungsbeitrag nicht (Befund aus dem
  Wortlaut von § 1 Abs 1). Lehrlinge, Dienstnehmer in Betrieben der Land- und Forstwirtschaft nach dem Landarbeitsgesetz,
  geringfügig Beschäftigte und Dienstnehmer mit Exterritorialität sind ausgenommen (§ 1 Abs 2 Z 1, 2, 5, 6).
* **Die Bemessungsgrundlage ist je Dienstverhältnis gedeckelt (`bemessung_gedeckelt`):** höchstens die Höchstbeitragsgrundlage in der Krankenversicherung;
  bei zwei Dienstverhältnissen mit je 5 000 Euro (2026) jeweils 5 000 Euro, zusammen 10 000 Euro Bemessungsgrundlage (wie `ASVG.Beitragsgrundlage.zwei_jobs_je_einzeln`).

**Annahmen:** (1) Beträge in Cent, Tarife in Hundertstel Prozent (Basispunkten); 5 vT (Tausendstel) sind 0,5 Prozent. (2) Der Beitrag wird auf Cent
abgerundet; der Normtext regelt die Rundung nicht (Annahme). (3) Die Bemessungsgrundlage ist das laufende Entgelt bis zur Höchstbeitragsgrundlage
(30 mal tägliche Höchstbeitragsgrundlage) nach § 2 Abs 1 (ohne Sonderzahlungen, Annahme). (4) Die Tarife sind die Werte im RIS am 7. Dezember 2026; die
Abgabenhoheit nach § 2 Abs 4 (Ort der Beschäftigung, Zuständigkeit des Krankenversicherungsträgers) ist Eingabe (`Land`).

## Nicht modelliert

* Die Abgrenzung der Abgabenhoheit der Länder (§ 2 Abs 4 bis 6), Einhebung, Abfuhr und Vergütung an die Träger
  (§ 4: 0,7 Prozent der eingehobenen Abgabe), die Haftung des Dienstgebers (§ 3), Sonderzahlungen, die Verwendung des Aufkommens (zweckgebunden in einzelnen Ländern).
* Die weiteren Länderabgaben, die FAG 2024 § 16 erwähnt (Jagd- und Fischereiabgaben, Mautabgaben): Issue 119.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.WFBG.Wohnbaufoerderungsbeitrag

open AustrianLawLean.ASVG

/-- Das Land der Abgabenhoheit (§ 2 Abs 4 WFBG 2018), nach dem Ort der Beschäftigung. -/
inductive Land where
  /-- Burgenland. -/
  | burgenland
  /-- Kärnten. -/
  | kaernten
  /-- Niederösterreich. -/
  | niederoesterreich
  /-- Oberösterreich. -/
  | oberoesterreich
  /-- Salzburg. -/
  | salzburg
  /-- Steiermark. -/
  | steiermark
  /-- Tirol. -/
  | tirol
  /-- Vorarlberg: Tarif in § 24 des Wohnbauförderungsgesetzes des Landes. -/
  | vorarlberg
  /-- Wien. -/
  | wien
  deriving DecidableEq, Repr

/-- Der Tarif in Hundertstel Prozent (je Dienstnehmer und Dienstgeber) nach dem Landesrecht im RIS; `none` hieße „Tarif nicht
    gelesen“ (derzeit hat jedes Land einen gelesenen Tarif). Definition, die die gelesenen Werte einsetzt. -/
def tarif : Land → Option Nat
  | .burgenland => some 50
  | .kaernten => some 50
  | .niederoesterreich => some 50
  | .oberoesterreich => some 50
  | .salzburg => some 50
  | .steiermark => some 50
  | .tirol => some 50
  | .vorarlberg => some 50
  | .wien => some 75

/-- Wer ist abgabepflichtig (§ 1 WFBG 2018)? Nur Dienstnehmer; Ausnahmen nach § 1 Abs 2 sind Eingaben. -/
structure Person where
  /-- Dienstnehmer oder Heimarbeiter mit Entgeltanspruch (§ 1 Abs 1 Z 1); Selbständige sind es nicht. -/
  dienstnehmer : Bool
  /-- Lehrling (§ 1 Abs 2 Z 1). -/
  lehrling : Bool := false
  /-- In einem Betrieb der Land- und Forstwirtschaft nach dem Landarbeitsgesetz (Z 2). -/
  landwirtschaft : Bool := false
  /-- Geringfügig beschäftigt (Z 5). -/
  geringfuegig : Bool := false
  /-- Mit Exterritorialität oder von der Lohnsteuer befreit nach Z 6. -/
  exterritorial : Bool := false
  deriving DecidableEq, Repr

/-- Abgabepflichtig sind Dienstnehmer, die keine Ausnahme nach § 1 Abs 2 Z 1, 2, 5 oder 6 trifft (Z 3 und 4 nicht
    modelliert). -/
def abgabepflichtig (p : Person) : Bool :=
  p.dienstnehmer && !p.lehrling && !p.landwirtschaft && !p.geringfuegig && !p.exterritorial

/-- Die Bemessungsgrundlage eines Dienstverhältnisses (§ 2 Abs 1) in Cent: das laufende Entgelt, höchstens die
    Höchstbeitragsgrundlage (30 mal `hbgTag`). -/
def bemessung (hbgTag laufend : Nat) : Nat :=
  ASVG.Beitragsgrundlage.beitragsgrundlageMonat hbgTag { laufend := laufend }

/-- Der Beitrag einer Seite (Dienstnehmer oder Dienstgeber) in Cent aus der Bemessungsgrundlage `bgl` im Land `l`,
    abgerundet (Annahme); `none` für Länder ohne gelesenen Tarif (derzeit keines). -/
def beitrag (l : Land) (bgl : Nat) : Option Nat := (tarif l).map (fun bp => bgl * bp / 10000)

/-- Befund (Definitionssatz, ausgewiesen: gibt die gelesenen Tarife wieder, die Aussage steht im Landesrecht): Acht Länder 0,5 Prozent,
    Wien 0,75 Prozent. -/
theorem tarif_beispiele :
    tarif .burgenland = some 50 ∧ tarif .kaernten = some 50 ∧ tarif .niederoesterreich = some 50 ∧
    tarif .oberoesterreich = some 50 ∧ tarif .salzburg = some 50 ∧ tarif .steiermark = some 50 ∧
    tarif .tirol = some 50 ∧ tarif .vorarlberg = some 50 ∧ tarif .wien = some 75 := by
  decide

/-- Befund: Wien verlangt mehr als jedes andere Land: 0,75 gegenüber 0,5 Prozent, bei 3 000 Euro 22,50 gegenüber 15,00 Euro je
    Seite. -/
theorem wien_hoeher :
    (∀ l : Land, l ≠ .wien → tarif l = some 50) ∧
    beitrag .wien 300000 = some 2250 ∧ beitrag .tirol 300000 = some 1500 := by
  refine ⟨?_, by decide, by decide⟩
  intro l hw
  cases l <;> simp_all [tarif]

/-- Befund: Auf der Höchstbeitragsgrundlage eines Monats (6 930 Euro, 2026) zahlt jede Seite in Wien 51,97 Euro, in den
    anderen Ländern 34,65 Euro (Beispiel Oberösterreich). -/
theorem hoechst_wien :
    beitrag .wien (bemessung ASVG.Beitragsgrundlage.hbgTag2026 1000000) = some 5197 ∧
    beitrag .oberoesterreich (bemessung ASVG.Beitragsgrundlage.hbgTag2026 1000000) = some 3465 := by
  decide

/-- Befund: Vorarlberg verlangt 0,5 Prozent (§ 24 Vorarlberger Wohnbauförderungsgesetz): bei 3 000 Euro 15,00 Euro je Seite. -/
theorem vorarlberg_tarif : tarif .vorarlberg = some 50 ∧ beitrag .vorarlberg 300000 = some 1500 := by
  decide

/-- Befund (Definitionssatz, ausgewiesen: wertet `abgabepflichtig` aus, die Aussage steht in § 1 Abs 1): Selbständige sind keine
    Dienstnehmer und nicht abgabepflichtig. -/
theorem selbstaendig_frei : abgabepflichtig { dienstnehmer := false } = false := by
  decide

/-- Befund (Definitionssatz, ausgewiesen: wertet `abgabepflichtig` aus, die Aussage steht in § 1 Abs 2): Lehrlinge, Dienstnehmer in
    Land- und Forstwirtschaft nach dem Landarbeitsgesetz, geringfügig Beschäftigte und Exterritoriale sind ausgenommen; ein
    gewöhnlicher Dienstnehmer ist abgabepflichtig. -/
theorem ausnahmen_frei :
    abgabepflichtig { dienstnehmer := true, lehrling := true } = false ∧
    abgabepflichtig { dienstnehmer := true, landwirtschaft := true } = false ∧
    abgabepflichtig { dienstnehmer := true, geringfuegig := true } = false ∧
    abgabepflichtig { dienstnehmer := true, exterritorial := true } = false ∧
    abgabepflichtig { dienstnehmer := true } = true := by
  decide

/-- Befund: Die Bemessungsgrundlage ist je Dienstverhältnis gedeckelt: bei zwei Dienstverhältnissen mit je 5 000 Euro im
    Monat (2026) 5 000 Euro je Dienstverhältnis; über 6 930 Euro wird gedeckelt. -/
theorem bemessung_gedeckelt :
    bemessung ASVG.Beitragsgrundlage.hbgTag2026 500000 = 500000 ∧
    bemessung ASVG.Beitragsgrundlage.hbgTag2026 800000 = 693000 := by
  decide

/-- Beispiel (Nicht-Leerheit): Ein Angestellter in Wien mit 3 000 Euro im Monat: Dienstnehmer und Dienstgeber zahlen je
    22,50 Euro; in Tirol 15,00 Euro. -/
example :
    beitrag .wien (bemessung ASVG.Beitragsgrundlage.hbgTag2026 300000) = some 2250 ∧
    beitrag .tirol (bemessung ASVG.Beitragsgrundlage.hbgTag2026 300000) = some 1500 := by
  decide

end AustrianLawLean.WFBG.Wohnbaufoerderungsbeitrag
