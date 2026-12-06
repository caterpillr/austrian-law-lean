import AustrianLawLean.MSchG.Mutterschutz

/-!
# Entlassungsschutz (§ 12 MSchG)

Fassung: RIS, geltende Fassung am 6. Dezember 2026, CC BY 4.0. Mutterschutzgesetz 1979 (MSchG,
Gesetzesnummer 10008464) § 12 (`NOR40178134`); zum Vergleich § 10 (`NOR40178133`, siehe
`MSchG/Mutterschutz`). Dieses Modul baut auf `MSchG/Mutterschutz` auf (`Lage`, `inSchutzfrist`,
`kuendigung`).

Zitate:
* **§ 12 Abs 1 MSchG:** „Dienstnehmerinnen können während der Schwangerschaft und bis zum Ablauf von vier
  Monaten nach der Entbindung rechtswirksam nur nach vorheriger Zustimmung des Gerichts entlassen werden.
  Ebenso darf eine Entlassung bis zum Ablauf von vier Wochen nach einer erfolgten Fehlgeburt nur nach
  vorheriger Zustimmung des Gerichts erfolgen.“
* **§ 12 Abs 2 MSchG:** „Das Gericht darf die Zustimmung zur Entlassung nur erteilen, wenn die
  Dienstnehmerin 1. die ihr auf Grund des Arbeitsverhältnisses obliegenden Pflichten schuldhaft gröblich
  verletzt, insbesondere wenn sie ohne einen rechtmäßigen Hinderungsgrund während einer den Umständen nach
  erheblichen Zeit die Arbeitsleistung unterläßt; 2. im Dienst untreu ist oder sich in ihrer Tätigkeit ohne
  Wissen des Dienstgebers von dritten Personen unberechtigt Vorteile zuwenden läßt; 3. ein Geschäfts- oder
  Betriebsgeheimnis verrät oder ohne Einwilligung des Dienstgebers ein der Verwendung im Betrieb (Haushalt)
  abträgliches Nebengeschäft betreibt; 4. sich Tätlichkeiten oder erhebliche Ehrverletzungen gegen den
  Dienstgeber, dessen im Betrieb (Haushalt) tätige oder anwesende Familienangehörige oder Dienstnehmer des
  Betriebes (Haushalts) zuschulden kommen läßt; 5. sich einer gerichtlich strafbaren Handlung, die nur
  vorsätzlich begangen werden kann und mit einer mehr als einjährigen Freiheitsstrafe bedroht ist, oder
  einer mit Bereicherungsvorsatz begangenen gerichtlich strafbaren Handlung schuldig macht.“
* **§ 12 Abs 3 MSchG:** „In den Fällen des Abs. 2 Z 1 und 4 ist der durch die Schwangerschaft bzw. durch
  die Entbindung oder Fehlgeburt der Dienstnehmerin bedingte außerordentliche Gemütszustand zu
  berücksichtigen.“
* **§ 12 Abs 4 MSchG:** „In den Fällen des Abs. 2 Z 4 und 5 kann die Entlassung der Dienstnehmerin gegen
  nachträgliche Einholung der Zustimmung des Gerichts ausgesprochen werden. Weist das Gericht die Klage auf
  Zustimmung zur Entlassung ab, so ist die Entlassung rechtsunwirksam.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 6. Dezember 2026 beim Gericht `Justiz`: `ris.py judikatur "MuttSchG §12"` (34 Treffer, alle
Rechtssätze im Wortlaut gelesen; unter dem Kurztitel „MSchG“ liefert das RIS das Markenschutzgesetz, die
Rechtssätze stehen unter dem alten Kurztitel „MuttSchG“) und `"MuttSchG §10"` (62 Treffer). Den
Entscheidungstext von 8ObA19/25i habe ich im RIS im Volltext gelesen.
* **OGH RS0070864:** „Abweichend von dem allgemeinen, außerhalb des besonderen Kündigungsschutzes und
  Entlassungsschutzes geltenden Grundsatz, daß auch eine ungerechtfertigte Entlassung das Arbeitsverhältnis
  beendet, ist eine Entlassung aus anderen als den in § 12 MuttSchG genannten Gründen unwirksam. Das
  Arbeitsverhältnis bleibt aufrecht. (§ 48 ASGG).“ (Das Modell kennt nur die Gründe des Abs 2.)
* **OGH RS0070716** (4Ob81/69 u. a.): „Für den Entlassungsschutz nach § 12 MuttSchG ist die objektive
  Tatsache der Schwangerschaft maßgebend; er tritt auch dann ein, wenn die Schwangerschaft dem Dienstgeber
  nicht bekannt war. Die Fristbestimmung des § 10 MuttSchG findet im Fall einer Entlassung keine
  Anwendung.“
* **OGH RS0070878** (4Ob145/61 u. a.): „Alle im § 12 Abs 1 MuttSchG taxativ aufgezählten Entlassungsgründe
  setzen ein Verschulden der Dienstnehmerin voraus.“ (Abs 1 meint die Gründe, die heute in Abs 2 stehen.)
* **OGH RS0122552** (9ObA102/06z): „Nach gerichtlicher Genehmigung ist die Entlassung unverzüglich
  auszusprechen. Ein Ausspruch fünf Wochen nach Rechtskraft des Urteils ist verspätet.“
* **OGH RS0101984** (8ObA2003/96h, 8ObS9/08v): siehe Spannungen.
* **OGH RS0111954** (8ObA78/99z, 8ObA306/99d, 8ObA19/25i): siehe Spannungen.
* **OGH RS0131679** (8ObA37/17z): Beruft sich der Dienstgeber auf einen Entlassungsgrund nach Abs 2 Z 4 oder
  5 und erhebt er fristgerecht die Zustimmungsklage, kann ihm „die Prüfung dieses Entlassungsgrundes nicht
  dadurch abgeschnitten werden, dass der Dienstnehmer von seinem Wahlrecht Gebrauch macht, die Entlassung
  gegen sich wirken zu lassen“. (Wahlrecht der Dienstnehmerin: nicht modelliert.)

## Spannungen

### Die Klage auf nachträgliche Zustimmung muss „ehebaldigst“ erhoben werden
**Art:** Analogie

**Wortlaut:** § 12 Abs 4 MSchG: „In den Fällen des Abs. 2 Z 4 und 5 kann die Entlassung der Dienstnehmerin
gegen nachträgliche Einholung der Zustimmung des Gerichts ausgesprochen werden.“ (`NOR40178134`) Eine Frist
nennt der Wortlaut nicht.

**Rechtsprechung:** OGH RS0111954 (8ObA78/99z, 8ObA306/99d, 8ObA19/25i): „Die Klage auf nachträgliche
Zustimmung zur Entlassung einer schwangeren Dienstnehmerin ist ehebaldigst einzubringen. Die Rechtsprechung
zur Notwendigkeit der ehebaldigsten Klagseinbringung zu § 122 ArbVG kann daher auf das MuttSchG übertragen
werden (Frist von 14 Tagen zu lang).“ Im Entscheidungstext 8ObA19/25i vom 30. 9. 2025 (Randzahl 7): Ein
bloßes Ersuchen um Rechtsauskunft „kann die nach § 12 Abs 4 MSchG geforderte unverzügliche Klageerhebung
nicht ersetzen“; die Zustimmungsklage vom 11. 11. 2024 war nach der Entlassung vom 3. 10. 2024 verspätet.

**Modell:** Das Modell folgt der Rechtsprechung: `Verfahren.klageUnverzueglich = false` macht die Entlassung
rechtsunwirksam. Nach dem bloßen Wortlaut wäre die Zustimmung noch möglich (`entlassungWortlaut`). Der
Unterschied: `verspaetete_klage_ne_wortlaut`. Eine Tagesgrenze nennt der OGH nicht (nur: 14 Tage sind zu
lang), daher ist „unverzüglich“ ein Parameter.

### Entlassungsschutz ohne Kenntnis des Dienstgebers, aber mit Mitteilungsobliegenheit
**Art:** Analogie

**Wortlaut:** § 12 Abs 1 MSchG kennt, anders als § 10 Abs 1 („es sei denn, daß dem Dienstgeber die
Schwangerschaft beziehungsweise Entbindung nicht bekannt ist“), keine Ausnahme für den Fall, dass der
Dienstgeber von der Schwangerschaft nichts weiß (`NOR40178134`, `NOR40178133`). Eine Mitteilungsfrist wie in
§ 10 Abs 2 gibt es in § 12 nicht.

**Rechtsprechung:** OGH RS0070716: „[…] er tritt auch dann ein, wenn die Schwangerschaft dem Dienstgeber
nicht bekannt war.“ Dagegen OGH RS0101984 (8ObA2003/96h, 8ObS9/08v): „Die entlassene Arbeitnehmerin trifft,
sofern ihre Schwangerschaft (Entbindung) dem Arbeitgeber nicht schon bekannt ist, eine
Mitteilungsobliegenheit analog zu § 10 Abs 2 MuttSchG.“ Im Entscheidungstext 8ObA2003/96h (im RIS im
Volltext gelesen) begründet der OGH die Analogie mit der Angleichung des Bestandschutzes und folgert, die
Arbeitnehmerin „ist nicht verpflichtet, sofort zu reagieren, sondern kann 5 Arbeitstage zuwarten“; die
Obliegenheit soll die Haftung des Arbeitgebers „für eine unwirksame Entlassungserklärung“ einschränken. Die
Entlassung einer Schwangeren, von der der Dienstgeber nichts wusste und die sich nicht binnen fünf
Arbeitstagen meldet, ist danach nicht rechtsunwirksam.

**Modell:** Das Modell folgt der Rechtsprechung: `Verfahren.kenntnis` und `Verfahren.nachgemeldet` wie bei
`Mutterschutz.kuendigung`; ohne Kenntnis und ohne Meldung binnen fünf Arbeitstagen gilt kein Entlassungsschutz
(`Entlassung.wirksamOhneKenntnis`). Nach einer Fehlgeburt gibt es die Ausnahme nicht (der Rechtssatz nennt nur
Schwangerschaft und Entbindung). Dass der Entlassungsschutz in diesem Fall ohne die Mitteilung entfällt, ist
die Rechtsfolge, die der Entscheidungstext zieht; im Rechtssatz steht sie nicht. Nach dem bloßen Wortlaut
(`entlassungWortlaut`) schützte § 12 immer: Unterschied `unwissender_dienstgeber`.

## Befunde

* **Entlassung nur mit Zustimmung (`entlassung_ohne_zustimmung_z1_3_unwirksam`):** In der Schwangerschaft,
  bis vier Monate nach der Entbindung und vier Wochen nach einer Fehlgeburt ist eine Entlassung wegen
  Pflichtverletzung (Z 1), Untreue (Z 2) oder Geheimnisverrats und Nebengeschäfts (Z 3) ohne vorherige
  Zustimmung des Gerichts rechtsunwirksam. Nur bei Tätlichkeiten (Z 4) und Straftaten (Z 5) darf der
  Dienstgeber zuerst entlassen und die Zustimmung nachträglich einholen (Abs 4; `schwebend_bei_z4`,
  `abweisung_macht_unwirksam`).
* **Ohne Grund nie wirksam (`ohne_grund_nie_wirksam`):** Ohne einen der fünf Gründe darf das Gericht nicht
  zustimmen; die Entlassung ist in der Schutzfrist nie wirksam (auch nicht mit vorgeblicher Zustimmung).
* **Kenntnis zählt wie bei der Kündigung (`unwissender_dienstgeber`):** Wusste der Dienstgeber nichts von
  der Schwangerschaft und wird sie nicht binnen fünf Arbeitstagen nach der Entlassung mitgeteilt, ist die
  Entlassung wirksam; wird sie mitgeteilt, gilt der volle Schutz (OGH RS0101984 analog § 10 Abs 2; RS0070716:
  auf die Kenntnis allein kommt es nicht an).
* **Verspätete Klage (`verspaetete_klage_unwirksam`):** Wer nach einer Entlassung wegen Z 4 oder Z 5 die
  Zustimmungsklage nicht unverzüglich erhebt, dessen Entlassung ist rechtsunwirksam (OGH RS0111954).
* **Dieselbe Schutzfrist wie bei der Kündigung (`gleiche_schutzfrist`):** Der Entlassungsschutz gilt in
  denselben Lagen wie der Kündigungsschutz nach § 10 Abs 1 und 1a (`Mutterschutz.inSchutzfrist`).

**Annahmen:** Das Gericht stimmt nur zu, wenn ein Grund nach Abs 2 vorliegt; ob er vorliegt, ist ein
Parameter (`Grund`). Die Entscheidung des Gerichts (`vorherZustimmung`, `nachtraeglich`) ist Eingabe; das
Modell sagt nicht, wie das Gericht entscheidet. Die Schutzfrist rechnet wie `Mutterschutz.inSchutzfrist`
(abgelaufene Monatsfristen nach § 902 Abs 2 ABGB); zum letzten Tag siehe `Schutzfristen.grenztag_stimmt`.

## Nicht modelliert

* Die Prüfung der Gründe im Einzelnen (OGH RS0070871: Z 1 wie § 27 Z 4 AngG; RS0070869: Untreue ohne
  Schaden; RS0070888: keine „Vertrauensunwürdigkeit“), der Gemütszustand nach Abs 3 (RS0070918: keine
  Prüfung von Amts wegen).
* Das Wahlrecht der Dienstnehmerin, die Entlassung gegen sich wirken zu lassen (RS0070860, RS0070823,
  RS0131679), und die daraus folgenden Ersatzansprüche; 
* Der Entlassungsschutz bei Karenz und Teilzeit (§ 15n), befristete Dienstverhältnisse (§ 10a), freie
  Dienstnehmerinnen (§ 10 Abs 8), die Entlassung durch die Dienstnehmerin (Austritt) und die einvernehmliche
  Auflösung (§ 10 Abs 7).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.MSchG.Entlassungsschutz

open Mutterschutz (Lage inSchutzfrist)

/-- Der Entlassungsgrund, auf den sich der Dienstgeber stützt (§ 12 Abs 2 Z 1 bis 5); `keiner` für jeden
    anderen Anlass (OGH RS0070864: Die Entlassung aus anderen Gründen ist unwirksam). -/
inductive Grund where
  /-- Z 1: schuldhafte gröbliche Pflichtverletzung. -/
  | pflichtverletzung
  /-- Z 2: Untreue im Dienst. -/
  | untreue
  /-- Z 3: Verrat von Geschäftsgeheimnissen oder abträgliches Nebengeschäft. -/
  | geheimnisverrat
  /-- Z 4: Tätlichkeiten oder erhebliche Ehrverletzungen. -/
  | taetlichkeit
  /-- Z 5: gerichtlich strafbare Handlung der genannten Art. -/
  | straftat
  /-- Kein Grund nach Abs 2. -/
  | keiner
  deriving DecidableEq, Repr

/-- § 12 Abs 2: Das Gericht darf nur bei einem der fünf Gründe zustimmen. -/
def zustimmungErteilbar : Grund → Bool
  | .keiner => false
  | _ => true

/-- § 12 Abs 4 Satz 1: Nur bei Z 4 und Z 5 darf zuerst entlassen und die Zustimmung nachträglich
    eingeholt werden. -/
def nachtraeglichMoeglich : Grund → Bool
  | .taetlichkeit => true
  | .straftat => true
  | _ => false

/-- Wie das gerichtliche Verfahren steht (Eingabe). -/
structure Verfahren where
  /-- Das Gericht hat der Entlassung vorher zugestimmt (Abs 1). -/
  vorherZustimmung : Bool := false
  /-- Nach Abs 4: `none` die Klage auf nachträgliche Zustimmung ist anhängig, `some true` das Gericht hat
      zugestimmt, `some false` es hat die Klage abgewiesen. -/
  nachtraeglich : Option Bool := none
  /-- Die Zustimmungsklage wurde unverzüglich („ehebaldigst“) erhoben (OGH RS0111954). -/
  klageUnverzueglich : Bool := true
  /-- Nach vorheriger Zustimmung wurde die Entlassung unverzüglich ausgesprochen (OGH RS0122552). -/
  entlassungUnverzueglich : Bool := true
  /-- Dem Dienstgeber ist die Schwangerschaft bzw. Entbindung bekannt (OGH RS0101984). -/
  kenntnis : Bool := true
  /-- Die Schwangerschaft bzw. Entbindung wurde binnen fünf Arbeitstagen nach Ausspruch der Entlassung
      mitgeteilt (OGH RS0101984, analog § 10 Abs 2). -/
  nachgemeldet : Bool := true
  deriving DecidableEq, Repr

/-- Ob die Lage eine Fehlgeburt ist (dann ohne die Kenntnis-Ausnahme, wie § 10 Abs 1a). -/
def istFehlgeburt : Lage → Bool
  | .nachFehlgeburt _ => true
  | _ => false

/-- Folge einer Entlassung durch den Dienstgeber nach § 12 MSchG. -/
inductive Entlassung where
  /-- Kein Entlassungsschutz nach § 12: andere Beschränkungen bleiben unberücksichtigt. -/
  | keinSonderschutz
  /-- Rechtsunwirksam (Abs 1, 4 Satz 2; OGH RS0070864). -/
  | rechtsunwirksam
  /-- Rechtswirksam, weil das Gericht vorher zugestimmt hat und die Entlassung unverzüglich ausgesprochen
      wurde (Abs 1). -/
  | wirksamMitVorherigerZustimmung
  /-- Rechtswirksam, weil der Dienstgeber nichts wusste und die Mitteilung nicht binnen fünf Arbeitstagen
      folgte (OGH RS0101984); andere Beschränkungen bleiben unberücksichtigt. -/
  | wirksamOhneKenntnis
  /-- Schwebend: Entlassung nach Abs 4 ausgesprochen, die Klage auf nachträgliche Zustimmung ist
      anhängig. -/
  | schwebend
  /-- Rechtswirksam, weil das Gericht nachträglich zugestimmt hat (Abs 4). -/
  | wirksamMitNachtraeglicherZustimmung
  deriving DecidableEq, Repr

/-- § 12 Abs 1 bis 4 MSchG mit OGH RS0111954 (Klage ehebaldigst) und RS0122552 (Entlassung nach der
    Zustimmung unverzüglich). `lage` wie bei der Kündigung (`Mutterschutz.Lage`); ohne Kenntnis des
    Dienstgebers und ohne Meldung binnen fünf Arbeitstagen gilt kein Schutz (OGH RS0101984); nach einer
    Fehlgeburt zählt die Kenntnis nicht. -/
def entlassung (lage : Lage) (grund : Grund) (v : Verfahren) : Entlassung :=
  if !inSchutzfrist lage then .keinSonderschutz
  else if !(istFehlgeburt lage || v.kenntnis || v.nachgemeldet) then .wirksamOhneKenntnis
  else if v.vorherZustimmung && zustimmungErteilbar grund && v.entlassungUnverzueglich then
    .wirksamMitVorherigerZustimmung
  else if nachtraeglichMoeglich grund && v.klageUnverzueglich then
    match v.nachtraeglich with
    | none => .schwebend
    | some true => .wirksamMitNachtraeglicherZustimmung
    | some false => .rechtsunwirksam
  else .rechtsunwirksam

/-- Dasselbe nach dem bloßen Wortlaut: ohne das Erfordernis, die Klage ehebaldigst zu erheben, und ohne
    die Mitteilungsobliegenheit. -/
def entlassungWortlaut (lage : Lage) (grund : Grund) (v : Verfahren) : Entlassung :=
  entlassung lage grund { v with klageUnverzueglich := true, kenntnis := true }

/-! ## Sätze -/

/-- Befund (Abs 1, 4): In der Schutzfrist ist eine Entlassung wegen Z 1, 2 oder 3 ohne vorherige
    Zustimmung des Gerichts rechtsunwirksam. -/
theorem entlassung_ohne_zustimmung_z1_3_unwirksam (l : Lage) (g : Grund) (v : Verfahren)
    (hl : inSchutzfrist l = true) (hg : g = .pflichtverletzung ∨ g = .untreue ∨ g = .geheimnisverrat)
    (hv : v.vorherZustimmung = false) (hk : v.kenntnis = true) : entlassung l g v = .rechtsunwirksam := by
  rcases hg with rfl | rfl | rfl <;> simp [entlassung, nachtraeglichMoeglich, hl, hv, hk]

/-- Befund (Abs 2): Ohne einen der Gründe des Abs 2 ist die Entlassung in der Schutzfrist rechtsunwirksam,
    auch wenn eine „Zustimmung“ behauptet wird (das Gericht darf sie nicht erteilen). -/
theorem ohne_grund_nie_wirksam (l : Lage) (v : Verfahren) (hl : inSchutzfrist l = true)
    (hk : v.kenntnis = true) : entlassung l .keiner v = .rechtsunwirksam := by
  simp [entlassung, zustimmungErteilbar, nachtraeglichMoeglich, hl, hk]

/-- Befund (Abs 4): Entlassung wegen Tätlichkeit mit rechtzeitiger Klage auf nachträgliche Zustimmung ist
    in der Schwebe, solange nicht entschieden ist. -/
theorem schwebend_bei_z4 (l : Lage) (hl : inSchutzfrist l = true) :
    entlassung l .taetlichkeit { nachtraeglich := none } = .schwebend := by
  simp [entlassung, nachtraeglichMoeglich, zustimmungErteilbar, hl]

/-- Befund (Abs 4 Satz 2): Weist das Gericht die Klage ab, ist die Entlassung rechtsunwirksam. -/
theorem abweisung_macht_unwirksam (l : Lage) (g : Grund) (hl : inSchutzfrist l = true) :
    entlassung l g { nachtraeglich := some false } = .rechtsunwirksam := by
  cases g <;> simp [entlassung, nachtraeglichMoeglich, zustimmungErteilbar, hl]

/-- Befund (OGH RS0111954): Wird die Zustimmungsklage nicht unverzüglich erhoben, ist die Entlassung
    rechtsunwirksam, auch wenn das Gericht später zustimmen würde. -/
theorem verspaetete_klage_unwirksam (l : Lage) (g : Grund) (hl : inSchutzfrist l = true) :
    entlassung l g { klageUnverzueglich := false } = .rechtsunwirksam := by
  cases g <;> simp [entlassung, nachtraeglichMoeglich, hl]

/-- Befund (Wortlaut gegen Rechtsprechung): Zustimmungsklage verspätet, Gericht stimmt zu. Nach dem
    bloßen Wortlaut wäre die Entlassung wirksam, nach OGH RS0111954 ist sie unwirksam. -/
theorem verspaetete_klage_ne_wortlaut :
    entlassungWortlaut .schwanger .taetlichkeit
        { nachtraeglich := some true, klageUnverzueglich := false } = .wirksamMitNachtraeglicherZustimmung ∧
    entlassung .schwanger .taetlichkeit
        { nachtraeglich := some true, klageUnverzueglich := false } = .rechtsunwirksam := by
  decide

/-- Befund (OGH RS0101984, RS0070716): Ein Dienstgeber, der von der Schwangerschaft nichts weiß, kann
    wirksam kündigen und entlassen, solange die Schwangerschaft nicht binnen fünf Arbeitstagen mitgeteilt
    wird; wird sie mitgeteilt, ist beides rechtsunwirksam. Nach dem bloßen Wortlaut schützte § 12 auch
    ohne Mitteilung. -/
theorem unwissender_dienstgeber :
    Mutterschutz.kuendigung .schwanger false false false = .wirksamOhneKenntnis ∧
    entlassung .schwanger .keiner { kenntnis := false, nachgemeldet := false } = .wirksamOhneKenntnis ∧
    entlassung .schwanger .pflichtverletzung { kenntnis := false, nachgemeldet := false }
      = .wirksamOhneKenntnis ∧
    entlassung .schwanger .pflichtverletzung { kenntnis := false } = .rechtsunwirksam ∧
    entlassungWortlaut .schwanger .pflichtverletzung { kenntnis := false, nachgemeldet := false }
      = .rechtsunwirksam := by
  decide

/-- Befund (Abs 1 und RS0101984): Nach einer Fehlgeburt gilt der Schutz auch ohne Kenntnis. -/
theorem fehlgeburt_ohne_kenntnis_geschuetzt (n : Nat) (h : n < 4) :
    entlassung (.nachFehlgeburt n) .pflichtverletzung { kenntnis := false, nachgemeldet := false }
      = .rechtsunwirksam := by
  simp [entlassung, istFehlgeburt, inSchutzfrist, h, nachtraeglichMoeglich]

/-- Befund: Der Entlassungsschutz gilt in denselben Lagen wie der Kündigungsschutz: schwanger, unter
    vier Monate nach der Entbindung, unter vier Wochen nach der Fehlgeburt. -/
theorem gleiche_schutzfrist (l : Lage) :
    (entlassung l .keiner {} = .keinSonderschutz ↔ inSchutzfrist l = false) := by
  cases h : inSchutzfrist l <;> simp [entlassung, nachtraeglichMoeglich, zustimmungErteilbar, h]

/-! ## Beispiele (Nicht-Leerheit): jeder Ausgang kommt vor -/

example :
    entlassung .sonst .pflichtverletzung {} = .keinSonderschutz ∧
    entlassung (.nachEntbindung 4) .straftat {} = .keinSonderschutz ∧
    entlassung (.nachEntbindung 3) .pflichtverletzung {} = .rechtsunwirksam ∧
    entlassung (.nachEntbindung 3) .untreue { vorherZustimmung := true } = .wirksamMitVorherigerZustimmung ∧
    entlassung (.nachEntbindung 3) .untreue { vorherZustimmung := true, entlassungUnverzueglich := false }
      = .rechtsunwirksam ∧
    entlassung .schwanger .taetlichkeit {} = .schwebend ∧
    entlassung .schwanger .straftat { nachtraeglich := some true } = .wirksamMitNachtraeglicherZustimmung ∧
    entlassung .schwanger .straftat { nachtraeglich := some false } = .rechtsunwirksam ∧
    entlassung (.nachFehlgeburt 3) .geheimnisverrat {} = .rechtsunwirksam ∧
    entlassung (.nachFehlgeburt 4) .geheimnisverrat {} = .keinSonderschutz ∧
    zustimmungErteilbar .keiner = false ∧ zustimmungErteilbar .taetlichkeit = true ∧
    nachtraeglichMoeglich .taetlichkeit = true ∧ nachtraeglichMoeglich .pflichtverletzung = false := by
  decide

end AustrianLawLean.MSchG.Entlassungsschutz
