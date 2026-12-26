import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Kärntner Berg- und Schiführergesetz: Nachweise, Ende, Aussetzen, Fortbildung, Bergsteigerschule, Strafen

Fassung: RIS, Landesrecht Kärnten, K-BSFG, Gesetzesnummer `10000263` (Abruf 24. Dezember 2026). Dokumentnummern und Beginn der
verwendeten Fassung: § 5 `LKT40016769` (9. 8. 2022), § 6 `LKT40005330` (9. 3. 2010), § 10 `LKT40016772` (9. 8. 2022), § 11 `LKT40020834`
(23. 12. 2025), § 17 `LKT40016777` (9. 8. 2022), § 35 `LKT12004823` (9. 3. 2010), § 40 `LKT12004828` (9. 3. 2010), § 41 `LKT40019653`
(5. 7. 2024).

## Geltungsbeginn

Jede Funktion nimmt den maßgeblichen Tag und antwortet vor dem Beginn der jeweils verwendeten Fassung mit `none`.
Ohne Tag sind `darfAufgehoben`, `Uebertretung.erhoehbar` und `ersatzfreiheitsstrafeTage`; sie gelten nur zusammen mit den datierten
Funktionen. Frühere Fassungen sind anders: § 10 Abs 2 (`LKT12004811`) hatte bis 8. 8. 2022 nur lit a bis d; § 11 Abs 3 (`LKT40016773`) sperrte bis
22. 12. 2025 nur bei einer Aussetzung nach Abs 1, nicht auch nach Abs 1a. § 41 Abs 3 (`LKT40009195`) nannte vorher dieselben Beträge;
das Modell antwortet trotzdem erst ab der geltenden Fassung.

## Wortlaut

* **§ 5 Abs 3 Satz 2:** „Zur Beurteilung der erforderlichen Verlässlichkeit ist eine Strafregisterbescheinigung gemäß § 10 Abs. 1
  Strafregistergesetz 1968, BGBl. Nr. 277/1968 idF BGBl. I Nr. 105/2019, die nicht älter als drei Monate ist, vorzulegen.“
* **§ 6 Abs 1:** „Die körperliche und gesundheitliche Eignung ist durch Vorlage eines ärztlichen Zeugnisses nachzuweisen. Dieses Zeugnis
  darf nicht älter als drei Monate sein.“
* **§ 10 Abs 1 lit a:** „mit dem schriftlich erklärten Verzicht gegenüber der Bezirksverwaltungsbehörde; der Verzicht wird, sofern vom
  Verzichtenden nicht anderes bestimmt wird, mit dem Tage des Einlangens bei der Bezirksverwaltungsbehörde wirksam;“
* **§ 10 Abs 2 lit b:** „der Berg- und Schiführer wiederholt grob gegen Bestimmungen dieses Gesetzes verstößt;“
* **§ 10 Abs 2 lit e:** „der Berg- und Schiführer zu einer mit mehr als einjährigen Freiheitsstrafe bedrohten Handlung, die in
  unmittelbarem Zusammenhang mit der Tätigkeit als Berg- und Schiführer steht, verurteilt wurde;“
* **§ 10 Abs 2 lit f:** „wiederholte Verstöße gegen die Vorschriften dieses Gesetzes vorliegen;“
* **§ 10 Abs 2 lit g:** „mehr als fünf Jahre nach Eintritt des Aussetzens gemäß § 11 verstrichen sind;“
* **§ 11 Abs 1:** „Die Bezirksverwaltungsbehörde hat die Genehmigung zur Ausübung der Tätigkeit eines Berg- und Schiführers auszusetzen,
  wenn dieser in zwei aufeinanderfolgenden Jahren ohne Nachweis triftiger Gründe an Fortbildungskursen (§ 17) nicht teilgenommen hat.“
* **§ 11 Abs 3 Satz 1:** „Während einer Aussetzung nach Abs. 1 und Abs. 1a ist der Berg- und Schiführer nicht berechtigt, die in § 1
  Abs. 1 und 2 sowie in den §§ 35 und 37 umschriebenen Tätigkeiten auszuüben.“
* **§ 17 Abs 1 (Anfang):** „Jeder Berg- und Schiführer hat mindestens in Abständen von zwei Jahren Fortbildungskurse zu besuchen“
* **§ 35 lit b:** „ein Alter von mindestens 24 Jahren;“
* **§ 40 Abs 2 (Anfang):** „Hat der Bewilligungsinhaber die körperliche und gesundheitliche Eignung zur Ausübung der Tätigkeit eines
  Berg- und Schiführers oder im Falle des § 34 Abs. 1a eines Schluchtenführers verloren, so kann die Landesregierung von der
  Zurücknahme einer Bewilligung absehen“
* **§ 41 Abs 3:** „mit Geldstrafen bis zu 720 Euro zu bestrafen. Im Wiederholungsfall können Übertretungen der §§ 1, 20 Abs. 1, 27
  Abs. 1 und 34 Abs. 2 mit einer Geldstrafe bis zu 2200 Euro bestraft werden.“
* **§ 41 Abs 4:** „Eine Ersatzfreiheitsstrafe für den Fall der Uneinbringlichkeit der verhängten Geldstrafe ist nicht festzusetzen.“

* **§ 1 Abs 2 Tilgungsgesetz 1972 (`NOR40270719`):** „Mit der Tilgung einer Verurteilung erlöschen alle nachteiligen Folgen, die kraft
  Gesetzes mit der Verurteilung verbunden sind, soweit sie nicht in dem Verlust besonderer auf Wahl, Verleihung oder Ernennung beruhender
  Rechte bestehen.“
* **§ 1 Abs 4 Tilgungsgesetz 1972 (`NOR40270719`):** „Ist eine Verurteilung getilgt, so gilt der Verurteilte fortan als gerichtlich
  unbescholten, soweit dem nicht eine andere noch ungetilgte Verurteilung entgegensteht. Er ist nicht verpflichtet, die getilgte Verurteilung
  anzugeben.“

Quelle: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Suche im RIS am 24. 12. 2026 (Suchwort ‚Schiführergesetz‘, Justiz, Vwgh, Lvwg, Vfgh, Rechtssätze): zum Kärntner Gesetz kein Treffer. Entscheidungstexte dieses Gesetzes wurden am
22. und 23. 12. 2026 gesucht (siehe `KtnBSFG.Bergfuehrer`), ohne Entscheidung zu den hier modellierten Paragraphen. Kein Rechtssatz in diesem Modul.

## Befunde

* **§ 10 Abs 2 lit b ändert im Modell nichts am Ergebnis (`grob_ohne_wirkung`):** lit f verlangt die Entziehung schon bei wiederholten
  Verstößen, ohne dass sie grob sein müssen. Gelesen ist dabei „wiederholt grob gegen Bestimmungen dieses Gesetzes verstößt“ (lit b)
  als Unterfall von „wiederholte Verstöße“ (lit f).
* **Tilgung (`getilgt_kein_grund`):** § 10 Abs 2 lit e nennt keine Ausnahme, aber nach § 1 Abs 2 des Tilgungsgesetzes 1972 erlöschen mit
  der Tilgung die nachteiligen Folgen, die kraft Gesetzes mit der Verurteilung verbunden sind, und nach Abs 4 gilt der Verurteilte dann als
  gerichtlich unbescholten. Die getilgte Verurteilung ist darum im
  Modell kein Grund nach lit e (**Lesart**, dass die Entziehung eine solche Folge ist und die Ausnahme des § 1 Abs 2 für den Verlust
  besonderer auf Wahl, Verleihung oder Ernennung beruhender Rechte nicht greift; Gegenlesart: die Genehmigung ist eine Verleihung). Die beschränkte Auskunft ändert nichts: lit e nennt
  sie nicht.
* **Die Versicherungspflicht steht nicht unter Strafe:** § 41 Abs 1 und 2 nennen § 16 nicht (auch nicht § 17). Ein Verstoß gegen § 16
  führt zur Entziehung (§ 10 Abs 2 lit d). Die Aufzählung der Übertretungen in `Uebertretung` folgt Abs 1 und 2.
* **Wortlautfrage ohne eigenen Rechtssatz (nicht als Spannung geführt):** § 10 Abs 2 lit h verlangt die Entziehung, wenn „den
  erforderlichen Fortbildungslehrgang (§ 17) nicht besucht“ wird; § 11 Abs 1 verlangt nach zwei Jahren ohne triftige Gründe nur das
  Aussetzen, und lit g entzieht erst fünf Jahre danach. Ob lit h daneben schon vorher greift, sagt das Gesetz nicht; lit h ist darum
  eine Wertung des Aufrufers.
* **Fortbildungsabstand:** „in Abständen von zwei Jahren“ kann taggenau oder nach Kalenderjahren gezählt werden. `kursRechtzeitig` sagt
  `ja` bis zum zweiten Jahrestag, `nein` erst nach dem Ende des übernächsten Kalenderjahres, dazwischen `offen`.

## Nicht modelliert

* §§ 9, 13 bis 16, 18, 19 (Ausweis und Abzeichen, Pflichten bei Touren und Unfällen, Versicherungssumme): Verhaltenspflichten ohne
  Rechenregel; die Mindestversicherungssumme steht in einer Verordnung.
* §§ 20 bis 33 (Schluchtenführer, Bergwanderführer): §§ 20, 23, 27 und 30 in `KtnBSFG.Wanderfuehrer`, sonst nur als Tatbestände in § 41 Abs 2.
* §§ 38 und 39 (Pflichten und Überwachung der Bergsteigerschulen); §§ 34, 36 und 37 in `KtnBSFG.Schulen`.
* Die Übergangsbestimmung zu LGBl Nr 60/2001 (Anlage): bis 31. 12. 2001 galten Schillingbeträge; die verwendete Fassung des § 41 beginnt
  erst 2024.
* Verfolgungs- und Strafbarkeitsverjährung (§ 31 VStG) und das Günstigkeitsprinzip (§ 1 Abs 2 VStG).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 5, 6, 10, 11, 17, 35, 40, 41 Kärntner Berg- und Schiführergesetz | `grob_ohne_wirkung`, `strafrahmen_hoechstens`, `aussetzung_sperrt`, `ktn_nachweis_grenze`

namespace AustrianLawLean.KtnBSFG.Befugnis

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung

/-- `some antwort` ab dem Beginn der verwendeten Fassung, sonst `none`. -/
def ab {α : Type} (beginn tag : Datum) (antwort : α) : Option α :=
  if Datum.le beginn tag then some antwort else none

/-- Beginn der verwendeten Fassung von §§ 5, 10 und 17 (LGBl Nr 69/2022). -/
def geltungsbeginn2022 : Datum := ⟨2022, 8, 9⟩
/-- Beginn der verwendeten Fassung von § 11. -/
def geltungsbeginn11 : Datum := ⟨2025, 12, 23⟩
/-- Beginn der verwendeten Fassung von §§ 35 und 40. -/
def geltungsbeginn2010 : Datum := ⟨2010, 3, 9⟩
/-- Beginn der verwendeten Fassung von § 41. -/
def geltungsbeginn41 : Datum := ⟨2024, 7, 5⟩

/-! ## Nachweise (§ 5 Abs 3, § 6 Abs 1) -/

/-- Strafregisterbescheinigung oder ärztliches Zeugnis „nicht älter als drei Monate“: am maßgeblichen Vorlagetag liegt der dritte
    Monatstag nach der Ausstellung nicht vor diesem Tag (**Lesart**: genau drei Monate alt ist nicht älter). Vor der Fassung 2022: `none`. -/
def nachweisAktuell (ausgestellt vorlage : Datum) : Option Bool :=
  if Datum.lt vorlage ausgestellt then none else
  ab geltungsbeginn2022 vorlage (Datum.le vorlage (ausgestellt.plusMonate 3))

/-- Die Grenze von drei Monaten, beide Seiten, auch mit fehlendem Monatstag (30. November plus drei Monate ist der 28. Februar). -/
theorem ktn_nachweis_grenze :
    nachweisAktuell ⟨2026, 3, 10⟩ ⟨2026, 6, 10⟩ = some true ∧
    nachweisAktuell ⟨2026, 3, 10⟩ ⟨2026, 6, 11⟩ = some false ∧
    nachweisAktuell ⟨2025, 11, 30⟩ ⟨2026, 2, 28⟩ = some true ∧
    nachweisAktuell ⟨2025, 11, 30⟩ ⟨2026, 3, 1⟩ = some false ∧
    nachweisAktuell ⟨2022, 5, 9⟩ ⟨2022, 8, 8⟩ = none := by decide

/-! ## Ende der Genehmigung (§ 10) -/

/-- § 10 Abs 1 lit a: Tag, an dem der Verzicht wirkt. Bestimmt der Verzichtende nichts, ist es der Tag des Einlangens; einen späteren Tag
    kann er bestimmen. Ob er einen früheren bestimmen kann, lässt das Modell offen (`none`). -/
def verzichtWirksam (einlangen : Datum) (bestimmt : Option Datum) : Option Datum :=
  if Datum.le geltungsbeginn2022 einlangen then
    match bestimmt with
    | none => some einlangen
    | some d => if Datum.le einlangen d then some d else none
  else none

/-- Ohne Bestimmung wirkt der Verzicht am Tag des Einlangens, mit einer späteren Bestimmung an diesem Tag. -/
theorem ktn_verzicht_beispiele :
    verzichtWirksam ⟨2026, 4, 1⟩ none = some ⟨2026, 4, 1⟩ ∧
    verzichtWirksam ⟨2026, 4, 1⟩ (some ⟨2026, 12, 31⟩) = some ⟨2026, 12, 31⟩ ∧
    verzichtWirksam ⟨2026, 4, 1⟩ (some ⟨2026, 3, 31⟩) = none ∧
    verzichtWirksam ⟨2022, 8, 8⟩ none = none := by decide

/-- Umstände für die Entziehung nach § 10 Abs 2. Jedes Feld ist Pflicht. -/
structure Entzugslage where
  /-- Tag, an dem die Behörde entscheidet. -/
  tag : Datum
  /-- lit a: die persönlichen Voraussetzungen (§ 4) sind nicht oder nicht mehr erfüllt. -/
  voraussetzungFehlt : Wertung
  /-- lit b und f: es liegen wiederholte Verstöße gegen das Gesetz vor (Tatsache). -/
  wiederholt : Bool
  /-- lit b: die wiederholten Verstöße sind grob. -/
  grob : Wertung
  /-- lit c: Es zeigen sich Mängel in der fachlichen Befähigung oder der körperlichen Eignung, sodass „die körperliche Sicherheit geführter
      Personen nicht mehr gewährleistet erscheint“. -/
  sicherheitsmangel : Wertung
  /-- lit c verlangt, dass sie sich „im Rahmen der Fortbildungskurse“ zeigen. Ein anderswo gezeigter Mangel fällt nicht unter lit c, kann aber
      eine Voraussetzung nach lit a betreffen (`voraussetzungFehlt`). -/
  mangelImFortbildungskurs : Bool
  /-- lit d: die Versicherungspflicht (§ 16) wird nicht erfüllt. -/
  unversichert : Bool
  /-- lit e: verurteilt wegen einer mit mehr als einjähriger Freiheitsstrafe bedrohten Handlung in unmittelbarem Zusammenhang mit der
      Tätigkeit. -/
  verurteiltImZusammenhang : Bool
  /-- Die Verurteilung nach lit e ist getilgt (§ 1 Abs 2 Tilgungsgesetz 1972). -/
  getilgt : Bool
  /-- lit g: Beginn einer noch laufenden Aussetzung nach § 11, sonst `none`. -/
  ausgesetztSeit : Option Datum
  /-- lit h: der erforderliche Fortbildungslehrgang wurde nicht besucht oder nicht nachgewiesen (Wertung im Verhältnis zu § 11). -/
  fortbildungLitH : Wertung

/-- lit g: mehr als fünf Jahre seit Eintritt des Aussetzens (**Lesart**: am fünften Jahrestag noch nicht). -/
def fuenfJahreUeberschritten (l : Entzugslage) : Bool :=
  match l.ausgesetztSeit with
  | some d => Datum.lt (d.plusJahre 5) l.tag
  | none => false

/-- Die Tatsachen, die die Entziehung für sich allein verlangen (lit d, e, f, g). -/
def entzugFeststehend (l : Entzugslage) : Bool :=
  l.unversichert || (l.verurteiltImZusammenhang && !l.getilgt) || l.wiederholt || fuenfJahreUeberschritten l

/-- § 10 Abs 2: Hat die Behörde die Genehmigung zu entziehen? `ja`: sie muss; `nein`: kein Grund der lit a bis h; `offen`: es hängt an
    einer Wertung. Ein feststehender Grund schlägt jede offene Wertung. -/
def entzug (l : Entzugslage) : Option Wertung :=
  ab geltungsbeginn2022 l.tag <|
    if entzugFeststehend l then .ja
    else l.voraussetzungFehlt.oder <|
      (if l.mangelImFortbildungskurs then l.sicherheitsmangel else .nein).oder l.fortbildungLitH

/-- Eine Lage ohne jeden Grund. -/
def beispielLage : Entzugslage :=
  { tag := ⟨2026, 12, 1⟩
    voraussetzungFehlt := .nein
    wiederholt := false
    grob := .nein
    sicherheitsmangel := .nein
    mangelImFortbildungskurs := true
    unversichert := false
    verurteiltImZusammenhang := false
    getilgt := false
    ausgesetztSeit := none
    fortbildungLitH := .nein }

/-- Ohne Grund keine Entziehung; ein offener Sicherheitsmangel bleibt offen; ein feststehender Grund schlägt ihn. -/
theorem ktn_entzug_beispiele :
    entzug beispielLage = some .nein ∧
    entzug { beispielLage with sicherheitsmangel := .offen } = some .offen ∧
    entzug { beispielLage with sicherheitsmangel := .offen, unversichert := true } = some .ja ∧
    entzug { beispielLage with voraussetzungFehlt := .ja } = some .ja ∧
    entzug { beispielLage with sicherheitsmangel := .ja } = some .ja ∧
    entzug { beispielLage with sicherheitsmangel := .ja, mangelImFortbildungskurs := false } = some .nein ∧
    entzug { beispielLage with fortbildungLitH := .offen } = some .offen ∧
    entzug { beispielLage with verurteiltImZusammenhang := true } = some .ja ∧
    entzug { beispielLage with tag := ⟨2022, 8, 8⟩ } = none := by decide

/-- lit g, beide Seiten: am fünften Jahrestag sind fünf Jahre noch nicht überschritten, am Tag danach schon. -/
theorem ktn_fuenf_jahre_grenze :
    entzug { beispielLage with ausgesetztSeit := some ⟨2021, 12, 1⟩ } = some .nein ∧
    entzug { beispielLage with ausgesetztSeit := some ⟨2021, 11, 30⟩ } = some .ja := by decide

/-- Befund: Ob die wiederholten Verstöße grob sind, ändert das Ergebnis nie (lit f genügt). -/
theorem grob_ohne_wirkung (l : Entzugslage) (g g' : Wertung) :
    entzug { l with grob := g } = entzug { l with grob := g' } := by
  rfl

example : entzug { beispielLage with wiederholt := true, grob := .nein } =
    entzug { beispielLage with wiederholt := true, grob := .ja } := grob_ohne_wirkung { beispielLage with wiederholt := true } .nein .ja

/-- Eine getilgte Verurteilung ist kein Grund nach lit e. -/
theorem getilgt_kein_grund (l : Entzugslage) :
    entzug { l with verurteiltImZusammenhang := true, getilgt := true } =
      entzug { l with verurteiltImZusammenhang := false, getilgt := true } := by
  simp [entzug, entzugFeststehend, fuenfJahreUeberschritten]

example : entzug { beispielLage with verurteiltImZusammenhang := true, getilgt := true } = some .nein := by decide

/-- Allsatz: eine fehlende Versicherung verlangt ab der Fassung 2022 die Entziehung. -/
theorem unversichert_entzug (l : Entzugslage) (hg : Datum.le geltungsbeginn2022 l.tag = true) (h : l.unversichert = true) :
    entzug l = some .ja := by
  unfold entzug entzugFeststehend ab
  simp [hg, h]

example : entzug { beispielLage with unversichert := true } = some .ja :=
  unversichert_entzug _ (by decide) rfl

/-! ## Aussetzen (§ 11) -/

/-- Grund eines laufenden Aussetzens. -/
inductive Aussetzung where
  /-- § 11 Abs 1: von Amts wegen wegen versäumter Fortbildung. -/
  | amtlich
  /-- § 11 Abs 1a: vom Berg- und Schiführer angezeigt. -/
  | angezeigt
  deriving DecidableEq, Repr

/-- § 11 Abs 1: Hat die Behörde auszusetzen? Zwei aufeinanderfolgende Jahre ohne Teilnahme, ohne Nachweis triftiger Gründe. -/
def auszusetzen (tag : Datum) (zweiJahreVersaeumt triftigeGruendeNachgewiesen : Bool) : Option Bool :=
  ab geltungsbeginn11 tag (zweiJahreVersaeumt && !triftigeGruendeNachgewiesen)

/-- § 11 Abs 2 und Abs 1a: Darf die Aussetzung aufgehoben werden bzw. die Tätigkeit wieder aufgenommen werden? Die Funktion kennt keinen Tag. Eine amtliche Aussetzung darf erst nach dem Fortbildungskurs
    aufgehoben werden (`kursNachgeholt`); für das angezeigte Aussetzen genügt die angezeigte Wiederaufnahme. `false` heißt: noch nicht. -/
def darfAufgehoben (a : Aussetzung) (kursNachgeholt wiederaufnahmeAngezeigt : Bool) : Bool :=
  match a with
  | .amtlich => kursNachgeholt
  | .angezeigt => wiederaufnahmeAngezeigt

/-- § 11 Abs 3: Während einer Aussetzung beider Art besteht keine Berechtigung; ohne Aussetzung sagt § 11 nichts (`none`). -/
def sperre (tag : Datum) (a : Option Aussetzung) : Option Bool :=
  match a with
  | none => none
  | some _ => ab geltungsbeginn11 tag true

/-- Allsatz zu Abs 3: ab der Fassung 2025 sperrt jede Art der Aussetzung. -/
theorem aussetzung_sperrt (tag : Datum) (hg : Datum.le geltungsbeginn11 tag = true) (a : Aussetzung) :
    sperre tag (some a) = some true := by
  unfold sperre ab
  simp [hg]

example : sperre ⟨2026, 1, 2⟩ (some .angezeigt) = some true := aussetzung_sperrt _ (by decide) _

/-- Beispiele zu Abs 1 und Abs 2; am Tag vor der Fassung 2025 antworten Abs 1 und Abs 3 mit `none`. -/
theorem aussetzen_beispiele :
    auszusetzen ⟨2026, 2, 1⟩ true false = some true ∧
    auszusetzen ⟨2026, 2, 1⟩ true true = some false ∧
    auszusetzen ⟨2026, 2, 1⟩ false false = some false ∧
    auszusetzen ⟨2025, 12, 22⟩ true false = none ∧
    sperre ⟨2025, 12, 22⟩ (some .angezeigt) = none ∧
    darfAufgehoben .amtlich false true = false ∧
    darfAufgehoben .amtlich true false = true ∧
    darfAufgehoben .angezeigt false true = true ∧
    darfAufgehoben .angezeigt true false = false := by decide

/-! ## Fortbildung (§ 17 Abs 1) -/

/-- Ist der nächste Kurs noch „in Abständen von zwei Jahren“ besucht? `ja` bis zum zweiten Jahrestag, `nein` nach dem Ende des
    übernächsten Kalenderjahres, dazwischen offen (Zählweise ungeklärt). -/
def kursRechtzeitig (letzter naechster : Datum) : Option Wertung :=
  if Datum.lt naechster letzter then none else
  ab geltungsbeginn2022 naechster <|
    if Datum.le naechster (letzter.plusJahre 2) then .ja
    else if letzter.jahr + 2 < naechster.jahr then .nein
    else .offen

/-- Beide Grenzen des Fortbildungsabstands. -/
theorem ktn_kurs_grenzen :
    kursRechtzeitig ⟨2024, 5, 10⟩ ⟨2026, 5, 10⟩ = some .ja ∧
    kursRechtzeitig ⟨2024, 5, 10⟩ ⟨2026, 5, 11⟩ = some .offen ∧
    kursRechtzeitig ⟨2024, 5, 10⟩ ⟨2026, 12, 31⟩ = some .offen ∧
    kursRechtzeitig ⟨2024, 5, 10⟩ ⟨2027, 1, 1⟩ = some .nein ∧
    kursRechtzeitig ⟨2020, 5, 10⟩ ⟨2022, 8, 8⟩ = none := by decide

/-! ## Bergsteigerschule (§§ 35, 40) -/

/-- Antrag auf Bewilligung einer Bergsteigerschule (§ 35). -/
structure Schulantrag where
  /-- Tag der Entscheidung. -/
  tag : Datum
  /-- Geburtsdatum. -/
  geburt : Datum
  /-- lit a: die für den Unterricht notwendigen Kenntnisse der deutschen Sprache. -/
  sprache : Bool
  /-- lit c: Inhaber der Genehmigung als Berg- und Schiführer (bei Schluchtenunterricht: als Schluchtenführer). -/
  inhaber : Bool
  /-- lit c: nachgewiesene praktische Ausübung dieser Tätigkeit in vollendeten Monaten. -/
  praxisMonate : Nat

/-- § 35: `true` ab 24 Jahren, mit Sprache, Genehmigung und mindestens drei Jahren (36 Monaten) Praxis; dann ist die Bewilligung zu
    erteilen. -/
def schuleBewilligung (a : Schulantrag) : Option Bool :=
  ab geltungsbeginn2010 a.tag (a.sprache && Datum.le (a.geburt.plusJahre 24) a.tag && a.inhaber && 36 ≤ a.praxisMonate)

/-- Ein Antrag, der alle Voraussetzungen erfüllt. -/
def beispielSchulantrag : Schulantrag :=
  { tag := ⟨2026, 6, 15⟩, geburt := ⟨2002, 6, 15⟩, sprache := true, inhaber := true, praxisMonate := 36 }

/-- Alters- und Praxisgrenze, beide Seiten. -/
theorem schule_grenzen :
    schuleBewilligung beispielSchulantrag = some true ∧
    schuleBewilligung { beispielSchulantrag with geburt := ⟨2002, 6, 16⟩ } = some false ∧
    schuleBewilligung { beispielSchulantrag with praxisMonate := 35 } = some false ∧
    schuleBewilligung { beispielSchulantrag with inhaber := false } = some false ∧
    schuleBewilligung { beispielSchulantrag with sprache := false } = some false := by decide

/-- Folge eines Grundes nach § 40. -/
inductive Ruecknahme where
  /-- Die Bewilligung ist zurückzunehmen. -/
  | zurueckzunehmen
  /-- Die Landesregierung kann von der Zurücknahme absehen (§ 40 Abs 2). -/
  | absehenMoeglich
  /-- Kein Grund des § 40 Abs 1. -/
  | keinGrund
  deriving DecidableEq, Repr

/-- Die Gründe des § 40 Abs 1 und die Voraussetzungen des Abs 2. -/
structure Schullage where
  /-- Tag der Entscheidung. -/
  tag : Datum
  /-- § 40 Abs 2: die körperliche und gesundheitliche Eignung als Berg- und Schiführer oder Schluchtenführer ist verloren gegangen (sie ist
      keine eigene Voraussetzung des § 35, sondern steckt in der Genehmigung). -/
  eignungVerloren : Bool
  /-- lit a: eine andere Voraussetzung des § 35 fehlt. -/
  sonstigeVoraussetzungFehlt : Bool
  /-- lit b bis f: nicht persönlich geleitet, Mängel nicht behoben, ungeeignete Lehrkräfte, wiederholt bestraft oder nicht versichert (lit b ‚abgesehen von den Fällen des § 36 Abs. 2‘). -/
  andererGrund : Bool
  /-- Abs 2: ein entsprechend geeigneter Vertreter ist bestellt. -/
  geeigneterVertreter : Bool
  /-- Abs 2: die Schule kann im Übrigen weiterhin ohne nachteilige Auswirkungen geleitet werden. -/
  leitungOhneNachteil : Bool

/-- § 40: Abs 2 erlaubt das Absehen nur beim Verlust der Eignung und nur, wenn kein anderer Grund vorliegt. -/
def ruecknahme (l : Schullage) : Option Ruecknahme :=
  ab geltungsbeginn2010 l.tag <|
    if l.andererGrund || l.sonstigeVoraussetzungFehlt then .zurueckzunehmen
    else if l.eignungVerloren then
      (if l.geeigneterVertreter && l.leitungOhneNachteil then .absehenMoeglich else .zurueckzunehmen)
    else .keinGrund

/-- Die vier Ausgänge. -/
theorem ktn_ruecknahme_beispiele :
    ruecknahme ⟨⟨2026, 1, 1⟩, false, false, false, false, false⟩ = some .keinGrund ∧
    ruecknahme ⟨⟨2026, 1, 1⟩, true, false, false, true, true⟩ = some .absehenMoeglich ∧
    ruecknahme ⟨⟨2026, 1, 1⟩, true, false, false, true, false⟩ = some .zurueckzunehmen ∧
    ruecknahme ⟨⟨2026, 1, 1⟩, true, false, true, true, true⟩ = some .zurueckzunehmen ∧
    ruecknahme ⟨⟨2026, 1, 1⟩, false, true, false, true, true⟩ = some .zurueckzunehmen ∧
    ruecknahme ⟨⟨2010, 3, 8⟩, false, false, false, false, false⟩ = none := by decide

/-! ## Strafen (§ 41) -/

/-- Die in § 41 Abs 1 und 2 aufgezählten Übertretungen, nach Gruppen. § 16 (Versicherung) und § 17 (Fortbildung) fehlen dort. -/
inductive Uebertretung where
  /-- § 1 Abs 1: Führen bei Bergtouren ohne Berechtigung. -/
  | fuehrenBergtour
  /-- § 20 Abs 1: Führen bei Schluchtentouren ohne Berechtigung. -/
  | fuehrenSchluchtentour
  /-- § 27 Abs 1: Führen von Bergwanderungen ohne Berechtigung. -/
  | fuehrenBergwanderung
  /-- § 34 Abs 2: Bergsteigerschule ohne Bewilligung. -/
  | schuleOhneBewilligung
  /-- Jede andere in Abs 1 oder 2 genannte Pflicht (etwa §§ 4 Abs 1, 9 Abs 2, 11 Abs 3, 12 bis 15, 18). -/
  | sonstigePflicht
  deriving DecidableEq, Repr

/-- Für diese Übertretungen gilt im Wiederholungsfall der höhere Rahmen. -/
def Uebertretung.erhoehbar : Uebertretung → Bool
  | .sonstigePflicht => false
  | _ => true

/-- § 41 Abs 3: höchste Geldstrafe in Cent. Ist die Tat nach einer anderen Vorschrift strenger bedroht, gilt § 41 nicht (`none`), ebenso
    für Taten vor der verwendeten Fassung. -/
def strafrahmen (tattag : Datum) (u : Uebertretung) (wiederholung andereStrenger : Bool) : Option Nat :=
  if andereStrenger then none
  else ab geltungsbeginn41 tattag (if wiederholung && u.erhoehbar then 220000 else 72000)

/-- § 41 Abs 4: Eine Ersatzfreiheitsstrafe ist nicht festzusetzen (ausgewiesen: eine Konstante). -/
def ersatzfreiheitsstrafeTage : Nat := 0

/-- Die Beträge und beide Bedingungen der Erhöhung. -/
theorem ktn_strafrahmen_beispiele :
    strafrahmen ⟨2026, 1, 1⟩ .fuehrenBergtour false false = some 72000 ∧
    strafrahmen ⟨2026, 1, 1⟩ .fuehrenBergtour true false = some 220000 ∧
    strafrahmen ⟨2026, 1, 1⟩ .schuleOhneBewilligung true false = some 220000 ∧
    strafrahmen ⟨2026, 1, 1⟩ .sonstigePflicht true false = some 72000 ∧
    strafrahmen ⟨2026, 1, 1⟩ .fuehrenBergtour false true = none ∧
    strafrahmen ⟨2024, 7, 4⟩ .fuehrenBergtour false false = none ∧
    strafrahmen ⟨2024, 7, 5⟩ .fuehrenBergtour false false = some 72000 := by decide

/-- Kein Rahmen des § 41 übersteigt 2 200 Euro. -/
theorem strafrahmen_hoechstens (t : Datum) (u : Uebertretung) (w s : Bool) (b : Nat) (h : strafrahmen t u w s = some b) :
    b ≤ 220000 := by
  unfold strafrahmen ab at h
  split at h
  · cases h
  · split at h
    · injection h with h
      subst h
      split <;> omega
    · cases h

example : (72000 : Nat) ≤ 220000 :=
  strafrahmen_hoechstens ⟨2026, 1, 1⟩ .sonstigePflicht false false 72000 (by decide)

end AustrianLawLean.KtnBSFG.Befugnis
