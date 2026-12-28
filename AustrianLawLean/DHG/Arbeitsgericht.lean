/-!
# Arbeitsrechtssachen und örtliche Zuständigkeit (§ 50 Abs 1 und § 4 Abs 1 ASGG)

Fassung: RIS, geltende Fassung am 9. Dezember 2026, CC BY 4.0. Arbeits- und Sozialgerichtsgesetz (Gesetzesnummer 10000813), § 4 (`NOR40214642`) und § 50 (`NOR40214644`). Eine Abfrage mit `--datum 2027-06-01` liefert für § 4 und § 50 dieselben
Dokumentnummern; geändert ist zum 1. Jänner 2027 nur § 7 ASGG (Sozialrechtssachen, `NOR40279872`; dort in `ASGG.Wohnsitzausland7`).

Dieses Modul gehört zu den Streitigkeiten, die aus dem Dienstnehmerhaftpflichtgesetz (`DHG.Haftung`, `DHG.Rueckgriff`, `DHG.Fristen`) und dem Bauarbeiter-Urlaubs- und Abfertigungsgesetz (`BUAG.Urlaub`, `BUAG.Abfertigung`) entstehen: Wohin gehört der Streit,
und welches Gericht ist örtlich zuständig? Das ASGG enthält in den gelesenen Bestimmungen (§§ 1, 2, 4, 7, 36 bis 44, 49, 50) keine Frist, die Zuständigkeit ist sein Gegenstand; Fristen stehen im DHG und BUAG (siehe `DHG.Fristen` und `BUAG.Abfertigung`).

Zitate:
* **§ 50 Abs 1 ASGG** (Auszug): „Arbeitsrechtssachen sind bürgerliche Rechtsstreitigkeiten 1. zwischen Arbeitgebern und Arbeitnehmern im Zusammenhang mit dem Arbeitsverhältnis oder mit dessen Anbahnung; […] 3. zwischen Arbeitnehmern im Zusammenhang mit der gemeinsamen Arbeit; […]
  5. über Ansprüche nach dem Bauarbeiter-Urlaubsgesetz 1972, BGBl. Nr. 414, zwischen der Urlaubskasse und Arbeitgebern oder Arbeitnehmern mit Ausnahme des im § 25 des Bauarbeiter-Urlaubsgesetzes 1972 geregelten Verfahrens; […]
  7. zwischen Arbeitnehmern und der Mitarbeitervorsorgekasse (MV-Kasse) oder gleichartigen Leistungsträgern im Zusammenhang mit gesetzlichen Abfertigungsansprüchen; […]“
* **§ 4 Abs 1 ASGG** (Auszug): „Für die im § 50 Abs. 1 genannten Rechtsstreitigkeiten ist nach Wahl des Klägers örtlich zuständig 1. in den Fällen der Z 1 bis 3 auch das Gericht, in dessen Sprengel a) der Arbeitnehmer seinen Wohnsitz oder gewöhnlichen Aufenthalt
  während des Arbeitsverhältnisses hat oder wo er ihn im Zeitpunkt der Beendigung des Arbeitsverhältnisses hatte, b) das Unternehmen seinen Sitz hat, c) regelmäßig wenigstens ein Teil der Arbeit zu leisten ist oder, sofern das Arbeitsverhältnis beendet ist, zuletzt zu leisten war,
  d) das Entgelt zu zahlen ist oder, sofern das Arbeitsverhältnis beendet ist, zuletzt zu zahlen war oder […]; […] 3. in den Fällen der Z 5 bis 7 nur das Gericht, in dessen Sprengel a) die Bauarbeiter-Urlaubs- und Abfertigungskasse, die Gehaltskasse, die Betriebliche Vorsorgekasse (BV-Kasse)
  oder der gleichartige Leistungsträger ihren Sitz oder b) der Kläger seinen Wohnsitz oder gewöhnlichen Aufenthalt hat; […]“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur "ASGG §50" --gericht Justiz --text` (die zehn ersten Rechtssätze) und `"ASGG §4"` (sieben Rechtssätze). Aus dem Wortlaut der Rechtssätze:
* **OGH RS0086019** (Norm ASGG § 50 Abs 1): »Die in § 50 Abs 1 ASGG aufgezählten Rechtsstreitigkeiten müssen jedoch, um Arbeitsrechtssachen im Sinne dieser Gesetzesstelle zu sein, bürgerliche Rechtsstreitigkeiten, also Streitigkeiten des Privatrechtes, sein; Streitigkeiten aus dem
  öffentlich-rechtlichen Dienstverhältnis von Beamten sind daher im Verwaltungsweg auszutragen.« Das Modell kennt diese Voraussetzung als Parameter (Feld buergerlicheRechtsstreitigkeit von `Streit`).
* **OGH RS0128408** (Norm ASGG § 4; nö LVBG § 1 Abs 4): »Das ASGG begründet mit § 4 eine besondere Zuständigkeitsordnung, die neben der allgemeinen Zuständigkeitsordnung der JN besteht. Die besonderen Gerichtsstände des § 4 Abs 1 Z 1 ASGG sind keine Zwangsgerichtsstände. Sie können neben den
  in der JN normierten Gerichtsständen (gleichrangig) in Anspruch genommen werden und werden nur durch gesetzliche Zwangsgerichtsstände verdrängt.« Im Modell tritt der allgemeine Gerichtsstand der JN als weiterer Anknüpfungspunkt hinzu (Feld allgemeinerGerichtsstand von `Anknuepfung`), nur nicht in den Fällen der Z 5 bis 7 („nur“).
* **OGH RS0085475** (Norm ASGG § 4 Abs 1 Z 1 lit a): »Der besondere Gerichtsstand nach § 4 Abs 1 Z 1 lit a ASGG nimmt auf die Interessen der Arbeitnehmer Bedacht und soll die Rechtsdurchsetzung in Arbeitsrechtssachen für Arbeitnehmer erleichtern.«

Zahlen: keine; kein Praxisfall.

## Annahmen (Lesart)

* **Auswahl:** Das Modul bildet nur die Ziffern 1, 3, 5 und 7 des § 50 Abs 1 und die Gerichtsstände der Z 1 bis 3 und 5 bis 7 des § 4 Abs 1 ab. Die Ziffern 2, 4, 5a, 6, 8 und 9, die Streitigkeiten nach Abs 2 (betriebsverfassungsrechtliche Streitigkeiten) und der Gerichtsstand der Z 2 und 4
  gehören nicht zum Paket; sie liefern `Einordnung.nichtModelliert` bzw. sind nicht abgebildet.
* **Sprengel:** Die Sprengel stehen als Nummern (Nat), das Modell kennt weder die Gerichtsorganisation noch das Arbeits- und Sozialgericht Wien (§ 2 Abs 2 ASGG). Welcher Sprengel zu welchem Ort gehört, ist Parameter.
* **Vergleich mit dem Wortlaut:** Die Urlaubskasse und das „Bauarbeiter-Urlaubsgesetz 1972“ in Z 5 sind die heutige Urlaubs- und Abfertigungskasse und das Bauarbeiter-Urlaubs- und Abfertigungsgesetz (Gesetzesnummer 10008275); § 4 Abs 1 Z 3 nennt die Bauarbeiter-Urlaubs- und Abfertigungskasse ausdrücklich. Das Modell liest Z 5 so, dass es das heutige BUAG meint (Lesart).

## Befunde

* Ein Streit zwischen Dienstgeber und Dienstnehmer um Ersatz nach dem DHG ist Arbeitsrechtssache nach Z 1 (`dhg_streit_arbeitsrechtssache`); das gilt ebenso für Rückgriff und Vergütung nach §§ 3 und 4 DHG, solange es um das Arbeitsverhältnis geht.
* Ein Streit des Arbeitnehmers gegen die Urlaubs- und Abfertigungskasse über Urlaubsentgelt oder Abfertigung ist Arbeitsrechtssache nach Z 5, das Verfahren der Zuschlagsvorschreibung nach § 25 BUAG nicht (`buak_streit_arbeitsrechtssache`, `zuschlagsverfahren_keine_arbeitsrechtssache`);
  der Streit des Arbeitgebers mit der Kasse um Zuschläge liegt also im Verwaltungsverfahren (Bezirksverwaltungsbehörde, nicht modelliert).
* Für Ansprüche gegen die Kasse ist nur der Sprengel der Kasse oder der Wohnsitz des Klägers zuständig, nicht der Arbeitsort (`kasse_nur_sitz_oder_wohnsitz`); bei Ansprüchen gegen den Arbeitgeber gibt es fünf Anknüpfungen (Wohnsitz des Arbeitnehmers, Unternehmenssitz, Arbeitsort,
  Zahlungsort, allgemeiner Gerichtsstand) und der Kläger wählt (`arbeitgeber_fuenf_wahlgerichtsstaende`).

## Nicht modelliert

* Die Gerichtsorganisation (§§ 2, 3 ASGG: Arbeits- und Sozialgericht Wien, Gerichtshöfe erster Instanz), die sachliche Zuständigkeit und der Instanzenzug (§§ 44, 46), Vertretung (§ 40), die besonderen Verfahrensbestimmungen (§ 39) und der Gerichtsstand bei Entsendung (§ 4 Abs 1 Z 1 lit e).
* Sozialrechtssachen (§§ 65 ff, § 7 ASGG; § 7 hat zum 1. Jänner 2027 eine neue Fassung `NOR40279872`; Ort der Klage in `ASGG.Zustaendigkeit` und `ASGG.Wohnsitzausland7`), betriebsverfassungsrechtliche Streitigkeiten (Abs 2), Streitigkeiten der Länder- und Gemeindebediensteten und der Beamten (RS0086019 trennt bürgerlich und öffentlich-rechtlich; die Einordnung ist Parameter).
* Fristen: Das ASGG enthält in den gelesenen Bestimmungen keine Frist zur Klageerhebung; die Fristen der ZPO gelten über § 2 Abs 1 ASGG und sind nicht modelliert.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 4, 50 ASGG (Arbeitsrechtssachen und Gerichtsstände für DHG- und BUAG-Streit), OGH RS0086019, RS0128408 | `dhg_streit_arbeitsrechtssache`, `buak_streit_arbeitsrechtssache`, `zuschlagsverfahren_keine_arbeitsrechtssache`, `oeffentlich_keine_arbeitsrechtssache`, `kasse_nur_sitz_oder_wohnsitz`, `arbeitgeber_fuenf_wahlgerichtsstaende`, `nichtModelliert_keine_aussage`

namespace AustrianLawLean.DHG.Arbeitsgericht

/-- Die Beteiligten eines Streits für § 50 Abs 1 ASGG. -/
inductive Partei where
  | arbeitgeber
  | arbeitnehmer
  /-- Urlaubs- und Abfertigungskasse (Bauarbeiter-Urlaubs- und Abfertigungskasse). -/
  | urlaubskasse
  /-- Mitarbeitervorsorgekasse oder gleichartiger Leistungsträger. -/
  | mvKasse
  /-- Jemand anderer (Dritte, Behörde). -/
  | sonstige
  deriving DecidableEq, Repr

/-- Ein Streit, soweit für § 50 Abs 1 ASGG von Belang. -/
structure Streit where
  /-- Wer klagt. -/
  klaeger : Partei
  /-- Wer geklagt wird. -/
  beklagter : Partei
  /-- Ob der Streit im Zusammenhang mit dem Arbeitsverhältnis steht (Z 1), mit der gemeinsamen Arbeit (Z 3), mit Ansprüchen nach dem BUAG (Z 5) bzw. mit gesetzlichen Abfertigungsansprüchen (Z 7). -/
  imZusammenhang : Bool
  /-- Ob es eine bürgerliche Rechtsstreitigkeit ist (RS0086019); Parameter. -/
  buergerlicheRechtsstreitigkeit : Bool
  /-- Ob es das Verfahren nach § 25 BUAG (Vorschreibung und Entrichtung der Zuschläge) ist, das § 50 Abs 1 Z 5 ausnimmt. -/
  zuschlagsverfahrenParagraph25 : Bool

/-- Die Einordnung eines Streits nach § 50 Abs 1. -/
inductive Einordnung where
  /-- Arbeitsrechtssache nach der Ziffer z des § 50 Abs 1 (1, 3, 5 oder 7). -/
  | arbeitsrechtssache (z : Nat)
  /-- Keine bürgerliche Rechtsstreitigkeit: nicht Sache der Arbeitsgerichte (RS0086019). -/
  | keineBuergerlicheRechtsstreitigkeit
  /-- Das Verfahren nach § 25 BUAG: von § 50 Abs 1 Z 5 ausgenommen. -/
  | ausgenommenZuschlagsverfahren
  /-- Keine der modellierten Ziffern trifft zu; ob eine andere Ziffer oder Abs 2 zutrifft, sagt das Modell nicht. -/
  | nichtModelliert
  deriving DecidableEq, Repr

/-- § 50 Abs 1 Z 1, 3, 5 und 7 ASGG: Die Einordnung. Zuerst die Voraussetzung „bürgerliche Rechtsstreitigkeit“ (Einleitungssatz, RS0086019), dann die Ziffern. -/
def einordnung (s : Streit) : Einordnung :=
  if !s.buergerlicheRechtsstreitigkeit then .keineBuergerlicheRechtsstreitigkeit
  else if s.klaeger = .urlaubskasse || s.beklagter = .urlaubskasse then
    if s.zuschlagsverfahrenParagraph25 then .ausgenommenZuschlagsverfahren
    else if s.imZusammenhang && (s.klaeger = .arbeitgeber || s.klaeger = .arbeitnehmer || s.beklagter = .arbeitgeber || s.beklagter = .arbeitnehmer) then .arbeitsrechtssache 5
    else .nichtModelliert
  else if (s.klaeger = .arbeitnehmer && s.beklagter = .mvKasse) || (s.klaeger = .mvKasse && s.beklagter = .arbeitnehmer) then
    if s.imZusammenhang then .arbeitsrechtssache 7 else .nichtModelliert
  else if (s.klaeger = .arbeitgeber && s.beklagter = .arbeitnehmer) || (s.klaeger = .arbeitnehmer && s.beklagter = .arbeitgeber) then
    if s.imZusammenhang then .arbeitsrechtssache 1 else .nichtModelliert
  else if s.klaeger = .arbeitnehmer && s.beklagter = .arbeitnehmer then
    if s.imZusammenhang then .arbeitsrechtssache 3 else .nichtModelliert
  else .nichtModelliert

/-- Die Anknüpfungspunkte des Streits als Nummern der Sprengel (§ 4 Abs 1). -/
structure Anknuepfung where
  /-- Lit a der Z 1 bis 3: Sprengel des Wohnsitzes oder gewöhnlichen Aufenthalts des Arbeitnehmers während des Arbeitsverhältnisses oder bei dessen Beendigung. -/
  wohnsitzArbeitnehmer : Nat
  /-- Lit b: Sprengel des Unternehmenssitzes. -/
  unternehmenssitz : Nat
  /-- Lit c: Sprengel, in dem regelmäßig wenigstens ein Teil der Arbeit zu leisten ist (zuletzt war). -/
  arbeitsort : Nat
  /-- Lit d: Sprengel, in dem das Entgelt zu zahlen ist (zuletzt war). -/
  zahlungsort : Nat
  /-- Der allgemeine Gerichtsstand der JN (RS0128408): neben den Gerichtsständen des § 4 gleichrangig. -/
  allgemeinerGerichtsstand : Nat
  /-- Z 3 lit a: Sprengel des Sitzes der Urlaubs- und Abfertigungskasse (der Gehaltskasse, der BV-Kasse). -/
  sitzKasse : Nat
  /-- Z 3 lit b: Sprengel des Wohnsitzes oder gewöhnlichen Aufenthalts des Klägers. -/
  wohnsitzKlaeger : Nat

/-- § 4 Abs 1 ASGG: Ob das Gericht im Sprengel `g` örtlich zuständig ist, wenn die Einordnung des Streits `e` ist. In den Fällen der Z 1 bis 3: auch jedes der Gerichte nach lit a bis d (und der allgemeine Gerichtsstand, RS0128408);
    in den Fällen der Z 5 bis 7: nur Sitz der Kasse oder Wohnsitz des Klägers. Sonst `none`: das Modell sagt nichts. -/
def zustaendig (e : Einordnung) (a : Anknuepfung) (g : Nat) : Option Bool :=
  match e with
  | .arbeitsrechtssache z =>
      if z = 1 || z = 3 then
        some (g == a.wohnsitzArbeitnehmer || g == a.unternehmenssitz || g == a.arbeitsort || g == a.zahlungsort || g == a.allgemeinerGerichtsstand)
      else if z = 5 || z = 7 then some (g == a.sitzKasse || g == a.wohnsitzKlaeger)
      else none
  | _ => none

/-! ### Sätze -/

/-- Befund (Z 1): Ein Streit zwischen Dienstgeber und Dienstnehmer im Zusammenhang mit dem Arbeitsverhältnis (etwa um Ersatz nach dem DHG) ist Arbeitsrechtssache nach Z 1, wenn er bürgerlich ist. (Definitionssatz, ausgewiesen: wertet die Definition aus, die Aussage steckt im Wortlaut und in der Definition.) -/
theorem dhg_streit_arbeitsrechtssache (s : Streit) (h1 : s.klaeger = .arbeitgeber) (h2 : s.beklagter = .arbeitnehmer) (h3 : s.imZusammenhang = true) (h4 : s.buergerlicheRechtsstreitigkeit = true) :
    einordnung s = .arbeitsrechtssache 1 := by
  simp [einordnung, h1, h2, h3, h4]

/-- Befund (Z 5): Ein Streit des Arbeitnehmers gegen die Urlaubs- und Abfertigungskasse um BUAG-Ansprüche (Urlaubsentgelt, Abfertigung) ist Arbeitsrechtssache nach Z 5, nicht aber das Zuschlagsverfahren nach § 25 BUAG. (Definitionssatz, ausgewiesen: wertet die Definition aus, die Aussage steckt im Wortlaut und in der Definition.) -/
theorem buak_streit_arbeitsrechtssache (s : Streit) (h1 : s.klaeger = .arbeitnehmer) (h2 : s.beklagter = .urlaubskasse) (h3 : s.imZusammenhang = true) (h4 : s.buergerlicheRechtsstreitigkeit = true)
    (h5 : s.zuschlagsverfahrenParagraph25 = false) : einordnung s = .arbeitsrechtssache 5 := by
  simp [einordnung, h1, h2, h3, h4, h5]

/-- Befund (Z 5 Ausnahme): Das Verfahren nach § 25 BUAG ist nie Arbeitsrechtssache nach Z 5. (Definitionssatz, ausgewiesen: wertet die Definition aus, die Aussage steckt im Wortlaut und in der Definition.) -/
theorem zuschlagsverfahren_keine_arbeitsrechtssache (s : Streit) (h1 : s.beklagter = .urlaubskasse ∨ s.klaeger = .urlaubskasse) (h4 : s.buergerlicheRechtsstreitigkeit = true)
    (h5 : s.zuschlagsverfahrenParagraph25 = true) : einordnung s = .ausgenommenZuschlagsverfahren := by
  rcases h1 with h1 | h1 <;> simp [einordnung, h1, h4, h5]

/-- Befund (RS0086019): Was nicht bürgerlich ist, ist nie Arbeitsrechtssache. (Definitionssatz, ausgewiesen: wertet die Definition aus, die Aussage steckt im Wortlaut und in der Definition.) -/
theorem oeffentlich_keine_arbeitsrechtssache (s : Streit) (h : s.buergerlicheRechtsstreitigkeit = false) : einordnung s = .keineBuergerlicheRechtsstreitigkeit := by
  simp [einordnung, h]

/-- Befund (§ 4 Abs 1 Z 3 „nur“): Bei Ansprüchen gegen die Kasse (Z 5) ist der Arbeitsort kein Gerichtsstand: Ist der Sprengel nicht der der Kasse und nicht der Wohnsitz des Klägers, ist das Gericht unzuständig, auch wenn es das Gericht des Arbeitsortes ist. (Definitionssatz, ausgewiesen: wertet die Definition aus, die Aussage steckt im Wortlaut und in der Definition.) -/
theorem kasse_nur_sitz_oder_wohnsitz (a : Anknuepfung) (g : Nat) (hk : g ≠ a.sitzKasse) (hw : g ≠ a.wohnsitzKlaeger) :
    zustaendig (.arbeitsrechtssache 5) a g = some false := by
  simp [zustaendig, hk, hw]

/-- Befund (§ 4 Abs 1 Z 1): Bei Ansprüchen aus dem Arbeitsverhältnis (Z 1) sind der Wohnsitz des Arbeitnehmers, der Unternehmenssitz, der Arbeitsort, der Zahlungsort und der allgemeine Gerichtsstand zuständig; keine dieser Anknüpfungen schließt eine andere aus. (Definitionssatz, ausgewiesen: wertet die Definition aus, die Aussage steckt im Wortlaut und in der Definition.) -/
theorem arbeitgeber_fuenf_wahlgerichtsstaende (a : Anknuepfung) :
    zustaendig (.arbeitsrechtssache 1) a a.wohnsitzArbeitnehmer = some true ∧ zustaendig (.arbeitsrechtssache 1) a a.unternehmenssitz = some true ∧
    zustaendig (.arbeitsrechtssache 1) a a.arbeitsort = some true ∧ zustaendig (.arbeitsrechtssache 1) a a.zahlungsort = some true ∧
    zustaendig (.arbeitsrechtssache 1) a a.allgemeinerGerichtsstand = some true := by
  simp [zustaendig]

/-- Befund: Außerhalb der modellierten Ziffern sagt das Modell nichts (`none`). (Definitionssatz, ausgewiesen: wertet die Definition aus, die Aussage steckt im Wortlaut und in der Definition.) -/
theorem nichtModelliert_keine_aussage (a : Anknuepfung) (g : Nat) : zustaendig .nichtModelliert a g = none := rfl

/-- Beispiele (Nicht-Leerheit): Ein Arbeiter wohnt im Sprengel 1, das Unternehmen hat seinen Sitz im Sprengel 2, gearbeitet wird im Sprengel 3, das Entgelt wird im Sprengel 2 gezahlt, der allgemeine Gerichtsstand des Beklagten ist 2;
    die Kasse sitzt im Sprengel 9. Für den Streit mit dem Dienstgeber sind die Sprengel 1, 2 und 3 zuständig, der Sprengel 4 nicht; für den Streit gegen die Kasse nur 1 (Wohnsitz) und 9 (Sitz der Kasse), der Arbeitsort 3 nicht. -/
theorem beispiele_zustaendigkeit :
    let a : Anknuepfung :=
      { wohnsitzArbeitnehmer := 1, unternehmenssitz := 2, arbeitsort := 3, zahlungsort := 2, allgemeinerGerichtsstand := 2, sitzKasse := 9, wohnsitzKlaeger := 1 }
    let dhg : Streit := { klaeger := .arbeitgeber, beklagter := .arbeitnehmer, imZusammenhang := true, buergerlicheRechtsstreitigkeit := true, zuschlagsverfahrenParagraph25 := false }
    let kasse : Streit := { klaeger := .arbeitnehmer, beklagter := .urlaubskasse, imZusammenhang := true, buergerlicheRechtsstreitigkeit := true, zuschlagsverfahrenParagraph25 := false }
    einordnung dhg = .arbeitsrechtssache 1 ∧ einordnung kasse = .arbeitsrechtssache 5 ∧
    zustaendig (einordnung dhg) a 1 = some true ∧ zustaendig (einordnung dhg) a 3 = some true ∧ zustaendig (einordnung dhg) a 4 = some false ∧
    zustaendig (einordnung kasse) a 1 = some true ∧ zustaendig (einordnung kasse) a 9 = some true ∧ zustaendig (einordnung kasse) a 3 = some false ∧
    einordnung { kasse with zuschlagsverfahrenParagraph25 := true } = .ausgenommenZuschlagsverfahren ∧
    einordnung { dhg with buergerlicheRechtsstreitigkeit := false } = .keineBuergerlicheRechtsstreitigkeit ∧
    einordnung { dhg with klaeger := .arbeitnehmer, beklagter := .arbeitgeber } = .arbeitsrechtssache 1 ∧
    einordnung { klaeger := .arbeitnehmer, beklagter := .arbeitnehmer, imZusammenhang := true, buergerlicheRechtsstreitigkeit := true, zuschlagsverfahrenParagraph25 := false } = .arbeitsrechtssache 3 ∧
    einordnung { klaeger := .arbeitnehmer, beklagter := .mvKasse, imZusammenhang := true, buergerlicheRechtsstreitigkeit := true, zuschlagsverfahrenParagraph25 := false } = .arbeitsrechtssache 7 ∧
    einordnung { dhg with imZusammenhang := false } = .nichtModelliert ∧
    zustaendig .nichtModelliert a 1 = none := by
  decide

end AustrianLawLean.DHG.Arbeitsgericht
