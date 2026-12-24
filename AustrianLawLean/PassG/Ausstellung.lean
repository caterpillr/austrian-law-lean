import AustrianLawLean.PassG.Versagung
import AustrianLawLean.Grundlagen.WertungSchnittstelle
import AustrianLawLean.StbG.Verlust
import AustrianLawLean.MeldeG.Meldepflicht
import AustrianLawLean.ABGB.Obsorge
import AustrianLawLean.ABGB.Geschaeftsfaehigkeit
import AustrianLawLean.AVG.Fristen
import AustrianLawLean.Grundlagen.FristendeWerktag

/-!
# Ausstellung von Reisepässen und Personalausweisen (§§ 4, 7, 8, 11, 12, 16, 17, 19 PassG)

Fassung: RIS, geltende Fassung am 5. Dezember 2026, CC BY 4.0. Passgesetz 1992 § 4 (`NOR40076252`),
§ 7 (`NOR40076269`), § 8 (`NOR40105904`), § 11 (`NOR40104177`), § 12 (`NOR40076275`), § 16
(`NOR40202664`), § 17 (`NOR40202665`), § 19 (`NOR40235254`); Passgesetz-Durchführungsverordnung § 5
(`NOR40236414`).

Zitate:
* **§ 4 PassG:** „Gewöhnliche Reisepässe, Dienstpässe und Diplomatenpässe dürfen nur für Personen
  ausgestellt werden, die die Staatsbürgerschaft besitzen.“
* **§ 7 PassG, Satz 1:** „Reisepässe werden auf Antrag oder, wenn der Reisepaß für einen
  Auslandsaufenthalt zur Besorgung von Angelegenheiten des Bundes, der Länder oder sonstiger
  öffentlich-rechtlicher Körperschaften benötigt wird, von Amts wegen ausgestellt.“
* **§ 8 Abs 1 PassG:** „Mündige Minderjährige können die Ausstellung eines Reisepasses selbst
  beantragen. Die Ausstellung bedarf in solchen Fällen der Zustimmung des gesetzlichen Vertreters;
  diese ist vom Antragsteller nachzuweisen und gilt für alle Verfahrenshandlungen.“
* **§ 8 Abs 2 PassG:** „Ein Antrag auf Ausstellung eines Reisepasses für den Minderjährigen bedarf
  der Genehmigung des Pflegschaftsgerichtes, wenn 1. Tatsachen die Annahme rechtfertigen, daß durch
  einen Auslandsaufenthalt des Minderjährigen sein Wohl beeinträchtigt wäre, oder 2. eine Person,
  der die Pflege und Erziehung des Minderjährigen zusteht, dem Antrag widerspricht.“
* **§ 8 Abs 4 PassG:** „[…] In den Fällen des Abs. 2 Z 2 ist der Nachweis des Rechts zur Pflege und
  Erziehung von der widersprechenden Person zu erbringen.“
* **§ 8 Abs 5 PassG:** „Für Minderjährige bis zur Vollendung des 12. Lebensjahres sind Reisepässe ohne
  Papillarlinienabdrücke auszustellen.“
* **§ 11 Abs 1 PassG:** „Gewöhnliche Reisepässe sind mit einer Gültigkeitsdauer von zehn Jahren,
  gerechnet ab dem Zeitpunkt der vollständigen Erfassung der Daten durch die Behörde, auszustellen,
  es sei denn, dass 1. der Paßwerber die Ausstellung eines Reisepasses für eine kürzere
  Gültigkeitsdauer beantragt oder 2. die Zustimmung des gesetzlichen Vertreters (§ 8 Abs. 1) nur
  für eine kürzere Gültigkeitsdauer erteilt wird oder 3. im Hinblick auf das Alter des Paßwerbers zu
  erwarten ist, daß das im Reisepaß anzubringende Lichtbild die Identität des Paßwerbers nur
  während eines kürzeren Zeitraumes zweifelsfrei erkennen läßt, oder 4. der Reisepaß als weiterer
  Reisepaß (§ 10) ausgestellt wird und bei Bedachtnahme auf den Reisegrund eine kürzere
  Gültigkeitsdauer ausreichend ist oder 5. der Reisepaß von Amts wegen ausgestellt wird und bei
  Bedachtnahme auf den Reisegrund eine kürzere Gültigkeitsdauer geboten ist.“
* **§ 11 Abs 2 PassG:** „Die Verlängerung der Gültigkeitsdauer gewöhnlicher Reisepässe ist
  unzulässig.“
* **§ 12 Abs 1 PassG:** „Dienstpässe und Diplomatenpässe können mit einer Gültigkeitsdauer von
  längstens fünf Jahren ausgestellt werden. Eine Verlängerung der Gültigkeitsdauer ist unzulässig.“
  Abs 2: „Auf die Ausstellung von Dienstpässen und Diplomatenpässen sind überdies die Bestimmungen
  des § 11 sinngemäß anzuwenden.“
* **§ 16 Abs 1 PassG** (Z 1 bis 3): „Amtshandlungen obliegen im Zusammenhang mit 1. gewöhnlichen
  Reisepässen im Inland den Bezirksverwaltungsbehörden, im Gebiet einer Gemeinde, für das die
  Landespolizeidirektion zugleich Sicherheitsbehörde erster Instanz ist, dem Bürgermeister, im
  Ausland den Vertretungsbehörden; 2. Dienstpässen dem Bundesminister für Inneres; 3.
  Diplomatenpässen dem Bundesminister für europäische und internationale Angelegenheiten.“
* **§ 16 Abs 2 PassG:** „Die örtliche Zuständigkeit richtet sich im Inland nach dem Hauptwohnsitz und
  in Ermangelung eines solchen nach dem Aufenthalt im Bundesgebiet. Beantragt eine Person eine
  passbehördliche Amtshandlung bei einer sachlich zuständigen Inlandsbehörde, in deren Sprengel sie
  sich aufhält, obliegt dieser die Amtshandlung.“
* **§ 17 Abs 1 PassG:** „Die Behörden haben über Anträge auf Ausstellung, Erweiterung des
  Geltungsbereiches und Änderung von gewöhnlichen Reisepässen binnen drei Monaten zu entscheiden,
  widrigenfalls gilt § 8 des Verwaltungsgerichtsverfahrensgesetzes – VwGVG, BGBl. I Nr. 161/2013.“
* **§ 19 Abs 1 PassG:** „Der Besitz eines Reisepasses schließt die Ausstellung eines
  Personalausweises, der Besitz eines Personalausweises die Ausstellung eines Reisepasses nicht
  aus.“ Abs 2 (Auszug): „[…] sind die diesbezüglichen, die gewöhnlichen Reisepässe betreffenden
  Bestimmungen dieses Bundesgesetzes […] anzuwenden […].“ Abs 5 (Satz 1): „Die Ausstellung, die
  Entziehung und die Einschränkung von Personalausweisen obliegt den Bezirksverwaltungsbehörden, im
  Gebiet einer Gemeinde, für das die Landespolizeidirektion zugleich Sicherheitsbehörde erster
  Instanz ist, dem Bürgermeister; die Ausstellung, die Entziehung und die Einschränkung der
  Gültigkeitsdauer auch den Vertretungsbehörden.“
* **§ 5 Abs 1 PassG-DV:** „Bei außerhalb aufrechter Ehe geborenen Minderjährigen hat der Vater die
  gemeinsame Obsorge durch 1. einen mit einem Rechtskraftvermerk versehenen Obsorgebeschluss, 2. eine
  mit einem Rechtswirksamkeitsvermerk versehene schriftliche Vereinbarung, 3. einen mit einem
  Rechtswirksamkeitsvermerk versehenen schriftlichen Vergleich oder 4. eine beurkundete
  Obsorgeerklärung nach § 67 Abs. 5 des Personenstandsgesetzes 2013 (PStG 2013), BGBl. I Nr. 16/2013,
  in der Fassung des Bundesgesetzes BGBl. I Nr. 104/2018, nachzuweisen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur "PassG §14" --gericht Vwgh` und `"PassG §15"` (siehe
`PassG/Versagung.lean`); zu §§ 4, 8, 11 und 17 PassG nicht gesondert abgefragt. Die
Entscheidungsfrist des § 17 Abs 1 verweist auf § 8 VwGVG (Säumnisbeschwerde), das Modell rechnet
nur die Frist.

## Befunde

* **Verlust der Staatsbürgerschaft bedeutet kein Pass (`fremde_staatsangehoerigkeit_kein_pass`):**
  Ein erwachsener Staatsbürger, der die fremde Staatsangehörigkeit auf Antrag erwirbt und dem die
  Beibehaltung nicht bewilligt wurde (StbG § 27), verliert die Staatsbürgerschaft und bekommt nach
  § 4 PassG keinen Pass mehr.
* **Widerspruch zählt nur, wer die Obsorge hat (`widerspruch_ohne_obsorge_keine_genehmigung`,
  `widerspruch_bei_gemeinsamer_obsorge`):** Widerspricht der Vater und ist nur die Mutter mit der
  Obsorge betraut, braucht der Passantrag für das Kind keine Genehmigung des Pflegschaftsgerichts
  (§ 8 Abs 2 Z 2); bei gemeinsamer Obsorge reicht schon der Widerspruch eines Elternteils.
* **Volljährige brauchen keine Zustimmung (`volljaehrig_ohne_vertreter`):** Das Ergebnis eines
  Volljährigen hängt nur von § 4 und § 14 ab (oder bleibt offen, `versagungsgrundOffen`).
* **Die Erforderlichkeit der Versagung ist eine Wertung (`pruefe_wie_bisher`, `pruefe_monoton`, `pruefe_exakt`,
  `pruefe_offen_beispiele`):** Bei beschränkter Freizügigkeit hängt die Versagung nach § 14 Abs 1 Z 2 daran, ob sie zur Erreichung
  des Ziels der Beschränkung erforderlich ist (`PassG/Versagung.lean`, Wertung, Voreinstellung `offen`). Bleibt sie offen und ist
  kein anderer Versagungsgrund festgestellt, ist das Ergebnis `versagungsgrundOffen`, nie `ausgestellt`; steht schon ohne Z 2 ein
  Versagungsgrund fest oder fehlt die Staatsbürgerschaft, schlägt das Feststehende das Offene.
* **Auch die Tragfähigkeit der Prognose ist eine Wertung (AP 209c, Gruppe 5, `pruefe_prognose_beispiele`):** Wer Tatsachen für einen Grund
  nach § 14 Abs 1 Z 3 bis 5 behauptet, entscheidet die Prognose ausdrücklich (`Versagungsfakten.prognoseTragfaehig`; früher stillschweigend
  `true`); bleibt sie offen, ist das Ergebnis ebenfalls `versagungsgrundOffen`, nie `ausgestellt`.
* **Zehn Jahre, bei Dienstpässen fünf (`gueltigkeit_hoechstens_zehn_jahre`,
  `dienstpass_hoechstens_fuenf_jahre`):** Keine Kürzung gibt zehn Jahre; jede Kürzung macht die Dauer
  nie länger. Eine Verlängerung gibt es nie (`verlaengerung_nie`).
* **Entscheidungsfrist (`frist_ende_marz`, `saeumig_erst_nach_fristende`):** Wer am 30. November
  2026 beantragt, hat die Frist bis zum Montag, 1. März 2027: Das Modell rechnet nach § 32 Abs 2 AVG (fehlt
  der Tag im letzten Monat, gilt dessen letzter Tag, hier Sonntag der 28. Februar) und verschiebt nach
  § 33 Abs 2 AVG auf den nächsten Werktag (Analogie, siehe `VwGVG.Beschwerde`).

**Annahmen:** (1) Alter in vollendeten Lebensjahren nach der zivilrechtlichen Regel (Stichtag:
Antragstag), mündig ab 14, volljährig ab 18 (ABGB § 21 Abs 2). (2) Die Obsorge wird nur als beide, nur
Mutter oder nur Vater erfasst (`ABGB/Obsorge.lean`), nicht als Teilobsorge für Pflege und
Erziehung. (3) Die Entscheidungsfrist des § 17 endet
an einem freien Tag erst am nächsten Werktag (§ 33 Abs 2 AVG, `fristEnde`).

## Nicht modelliert

* Die Gründe für kürzere Gültigkeit (Lichtbild und Alter: Parameter in Monaten; eine feste Zahl
  für Kinder steht nicht im Gesetz, § 11 Abs 1 Z 3 überlässt es der Prognose) und der Geltungsbereich
  (§ 13), weitere Pässe (§ 10), Pässe für bestimmte Anlassfälle (§ 4a), Dienstpass- und
  Diplomatenpass-Berechtigte (§§ 5 und 6), Expresspass (§ 17 Abs 2 und 3, Gebühren siehe
  `GebG/Reisedokumente.lean`).
* Nachweis der gesetzlichen Vertretung im Einzelnen (§ 8 Abs 4, PassG-DV § 5 nur zitiert), Teilobsorge,
  Pflegekinder, Genehmigungsverfahren, Verlust und Diebstahl, Meldepflicht nach § 10a Abs 2.
* Stichtag für § 8 Abs 5 („bis zur Vollendung des 12. Lebensjahres“): das Gesetz sagt nicht, ob
  Antrag oder Ausstellung zählt; das Modell nimmt das Alter am Antragstag. Ohne Rechtsprechung
  (nicht gefunden, nicht gesondert abgefragt).
* Fristhemmung, Wirkung der Säumnisbeschwerde, die Entscheidungspflicht
  für Personalausweise (§ 17 nennt nur Reisepässe; § 19 Abs 2 erklärt aber die Bestimmungen über
  die Ausstellung für anwendbar, ob auch § 17, ist nicht entschieden).
* § 19 Abs 4 (Geltungsbereich der Personalausweise: Staaten, die den Personalausweis anerkennen),
  Passersatz im Ausland.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 4, 7, 8, 11, 12, 16, 17, 19 PassG, PassG-DV § 5 | `fremde_staatsangehoerigkeit_kein_pass`, `widerspruch_ohne_obsorge_keine_genehmigung`, `gueltigkeit_hoechstens_zehn_jahre`, `frist_ende_marz`, `pruefe_wie_bisher`, `pruefe_exakt` (Ausgang `versagungsgrundOffen`)

namespace AustrianLawLean.PassG.Ausstellung

open PassG.Versagung ABGB.Obsorge ABGB.Geschaeftsfaehigkeit
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AVG.Fristen (Datum Datum.toTag plusMonate Tag tagNr)

/-! ## Staatsbürgerschaft (§ 4) -/

/-- § 4 PassG mit StbG § 27: Wer seine Staatsbürgerschaft durch den Erwerb einer fremden verliert
    (`some e` mit `verliert e`), besitzt sie nicht. Ohne Erwerb (`none`) bleibt sie bestehen. -/
def besitztStaatsbuergerschaft (e : Option StbG.Verlust.Erwerb) : Bool :=
  match e with
  | none => true
  | some w => !StbG.Verlust.verliert w

/-! ## Antrag und Minderjährige (§ 7, § 8) -/

/-- Elternteil (für den Widerspruch nach § 8 Abs 2 Z 2). -/
inductive Elternteil where
  | mutter
  | vater
  deriving DecidableEq, Repr

/-- Zusteht dem Elternteil die Pflege und Erziehung? Modellannahme: Wer mit der Obsorge betraut ist
    (`ABGB/Obsorge.lean`), dem steht Pflege und Erziehung zu. -/
def pflegeUndErziehung (o : Obsorge) (e : Elternteil) : Bool :=
  match o, e with
  | .beide, _ => true
  | .nurMutter, .mutter => true
  | .nurVater, .vater => true
  | _, _ => false

/-- Wer stellt den Antrag? Unmündige Minderjährige (unter 14) über den gesetzlichen Vertreter,
    mündige Minderjährige selbst mit Zustimmung (§ 8 Abs 1), Volljährige selbst. -/
inductive Antragsweg where
  | vertreter
  | selbstMitZustimmung
  | selbst
  deriving DecidableEq, Repr

/-- § 8 Abs 1 mit ABGB § 21 Abs 2: Antragsweg nach dem Alter. -/
def antragsweg (alter : Nat) : Antragsweg :=
  if unmuendig alter then .vertreter else if minderjaehrig alter then .selbstMitZustimmung else .selbst

/-- § 8 Abs 5: Minderjährige bis zur Vollendung des 12. Lebensjahres bekommen einen Reisepass ohne
    Papillarlinienabdrücke (Alter am Antragstag, siehe „Nicht modelliert“). -/
def ohnePapillarlinien (alter : Nat) : Bool := alter < 12

/-- Die Lage eines Antrags für einen Minderjährigen. -/
structure Minderjaehrigenantrag where
  /-- Alter in vollendeten Lebensjahren. -/
  alter : Nat
  /-- Wer ist mit der Obsorge betraut. -/
  obsorge : Obsorge
  /-- Wer widerspricht dem Antrag (§ 8 Abs 2 Z 2). -/
  widerspruch : Option Elternteil := none
  /-- § 8 Abs 2 Z 1: Tatsachen rechtfertigen die Annahme, das Wohl wäre beeinträchtigt. -/
  wohlBeeintraechtigt : Bool := false
  /-- § 8 Abs 1: Zustimmung des gesetzlichen Vertreters (nur bei mündigen Minderjährigen nötig). -/
  zustimmung : Bool := false
  /-- Das Pflegschaftsgericht hat genehmigt. -/
  genehmigt : Bool := false
  deriving DecidableEq, Repr

/-- § 8 Abs 2: Genehmigung des Pflegschaftsgerichts nötig, wenn das Wohl beeinträchtigt wäre oder
    eine Person, der die Pflege und Erziehung zusteht, widerspricht. -/
def genehmigungNoetig (a : Minderjaehrigenantrag) : Bool :=
  a.wohlBeeintraechtigt ||
    (match a.widerspruch with
     | none => false
     | some e => pflegeUndErziehung a.obsorge e)

/-- Befund: Widerspricht ein Elternteil, dem die Pflege und Erziehung nicht zusteht (hier der Vater
    bei alleiniger Obsorge der Mutter), braucht es ohne Wohlgefährdung keine Genehmigung
    (§ 8 Abs 2 Z 2). -/
theorem widerspruch_ohne_obsorge_keine_genehmigung :
    genehmigungNoetig { alter := 9, obsorge := .nurMutter, widerspruch := some .vater } = false := by
  decide

/-- Befund: Bei gemeinsamer Obsorge genügt der Widerspruch eines Elternteils. -/
theorem widerspruch_bei_gemeinsamer_obsorge (e : Elternteil) (alter : Nat) :
    genehmigungNoetig { alter := alter, obsorge := .beide, widerspruch := some e } = true := by
  cases e <;> simp [genehmigungNoetig, pflegeUndErziehung]

/-- Befund: Ohne Widerspruch und ohne Wohlgefährdung braucht der Antrag nie eine Genehmigung. -/
theorem ohne_widerspruch_keine_genehmigung (alter : Nat) (o : Obsorge) :
    genehmigungNoetig { alter := alter, obsorge := o } = false := by
  simp [genehmigungNoetig]

/-- Beispiele: Die vier Antragswege nach dem Alter. -/
example :
    antragsweg 9 = .vertreter ∧ antragsweg 13 = .vertreter ∧
    antragsweg 14 = .selbstMitZustimmung ∧ antragsweg 17 = .selbstMitZustimmung ∧
    antragsweg 18 = .selbst := by
  decide

/-! ## Ergebnis des Antrags (§§ 4, 8, 14) -/

/-- Ein Antrag auf Ausstellung eines Reisepasses (oder Personalausweises, § 19 Abs 2). -/
structure Antrag where
  /-- Alter am Antragstag in vollendeten Lebensjahren. -/
  alter : Nat
  /-- Besitzt der Passwerber die Staatsbürgerschaft (§ 4). -/
  staatsbuerger : Bool := true
  /-- Tatsachen zu § 14 Abs 1. -/
  fakten : Versagungsfakten := {}
  /-- § 14 Abs 2 mit § 4a Abs 1 Z 3: Der Reisepass dient nur der Einreise ins Bundesgebiet. -/
  nurEinreise : Bool := false
  /-- Angaben zu § 8 (nur bei Minderjährigen von Belang). -/
  obsorge : Obsorge := .beide
  widerspruch : Option Elternteil := none
  wohlBeeintraechtigt : Bool := false
  zustimmung : Bool := false
  genehmigt : Bool := false
  deriving DecidableEq, Repr

/-- Ergebnis der Prüfung. Alles außer `ausgestellt` heißt: Der Pass wird (noch) nicht ausgestellt. -/
inductive Ergebnis where
  /-- Alle Voraussetzungen erfüllt. -/
  | ausgestellt
  /-- § 4: keine Staatsbürgerschaft. -/
  | versagtKeineStaatsbuergerschaft
  /-- § 14 Abs 1: ein Versagungsgrund (Abs 2 Ausnahme beachtet). -/
  | versagtNachParagraph14
  /-- § 14 Abs 1 Z 2 oder Z 3 bis 5: Ob die Versagung wegen der beschränkten Freizügigkeit erforderlich ist (Z 2) oder ob die Prognose
      der Gründe Z 3 bis 5 trägt, ist nicht entschieden (Wertung), und kein anderer Versagungsgrund steht fest: Weder ausgestellt noch
      versagt. Mit `ja` ist es `versagtNachParagraph14`, mit `nein` entscheiden §§ 8 weiter. -/
  | versagungsgrundOffen
  /-- § 8 Abs 1: Zustimmung des gesetzlichen Vertreters fehlt (mündiger Minderjähriger). -/
  | zustimmungFehlt
  /-- § 8 Abs 2: Genehmigung des Pflegschaftsgerichts fehlt noch. -/
  | genehmigungFehlt
  deriving DecidableEq, Repr

/-- Prüfung in der Reihenfolge § 4, § 14, § 8 Abs 1, § 8 Abs 2. Bei offener Erforderlichkeit der Versagung (§ 14 Abs 1 Z 2) oder offener
    Prognose (Z 3 bis 5, mit Tatsachen für sie) ist das Ergebnis `versagungsgrundOffen` (nie `ausgestellt`), sofern nicht schon die
    Staatsbürgerschaft fehlt oder ein anderer Grund feststeht. -/
def pruefe (a : Antrag) : Ergebnis :=
  if !a.staatsbuerger then .versagtKeineStaatsbuergerschaft
  else match versagenMitAusnahmeW a.fakten a.nurEinreise with
    | .ja => .versagtNachParagraph14
    | .offen => .versagungsgrundOffen
    | .nein =>
      if minderjaehrig a.alter && !unmuendig a.alter && !a.zustimmung then .zustimmungFehlt
      else if minderjaehrig a.alter &&
          genehmigungNoetig { alter := a.alter, obsorge := a.obsorge, widerspruch := a.widerspruch,
                              wohlBeeintraechtigt := a.wohlBeeintraechtigt } && !a.genehmigt
        then .genehmigungFehlt
      else .ausgestellt

/-- Befund: Ausgestellt wird nur an Staatsbürger, und nur wenn kein Versagungsgrund (ohne Ausnahme
    für Einreisepässe) vorliegt. -/
theorem ausgestellt_setzt_voraus (a : Antrag) (h : pruefe a = .ausgestellt) :
    a.staatsbuerger = true ∧ versagenMitAusnahmeW a.fakten a.nurEinreise = .nein := by
  unfold pruefe at h
  cases hs : a.staatsbuerger
  · simp [hs] at h
  · simp only [hs] at h ⊢
    refine ⟨trivial, ?_⟩
    cases hv : versagenMitAusnahmeW a.fakten a.nurEinreise <;> simp [hv] at h ⊢

/-- Befund: Für Volljährige hängt das Ergebnis nur von § 4 und § 14 ab; es gibt weder Zustimmung noch
    Genehmigung. -/
theorem volljaehrig_ohne_vertreter (a : Antrag) (h : 18 ≤ a.alter) :
    pruefe a = .ausgestellt ∨ pruefe a = .versagtKeineStaatsbuergerschaft ∨
    pruefe a = .versagtNachParagraph14 ∨ pruefe a = .versagungsgrundOffen := by
  have h1 : minderjaehrig a.alter = false := by simp [minderjaehrig]; omega
  unfold pruefe
  simp [h1]
  cases hs : a.staatsbuerger <;> simp
  cases versagenMitAusnahmeW a.fakten a.nurEinreise <;> simp

/-- Befund (Anschluss an die Staatsbürgerschaft, StbG § 27): Ein Erwachsener, der auf Antrag eine
    fremde Staatsangehörigkeit erwirbt, ohne dass die Beibehaltung bewilligt ist, bekommt keinen
    Pass. -/
theorem fremde_staatsangehoerigkeit_kein_pass :
    let e : StbG.Verlust.Erwerb :=
      { willenserklaerung := true, beibehaltungBewilligt := false, vollHandlungsfaehig := true,
        vertreterWillenserklaerungVorErwerb := false, vertreterSindEltern := false,
        pflegschaftsgerichtGenehmigt := false, minderjaehrigAb14 := false, selbstZugestimmt := false }
    besitztStaatsbuergerschaft (some e) = false ∧
    pruefe { alter := 40, staatsbuerger := besitztStaatsbuergerschaft (some e) }
      = .versagtKeineStaatsbuergerschaft := by
  decide

/-- Beispiele: jeder Ausgang von `pruefe` wird erreicht (Kind mit Widerspruch beider Obsorge, mündiger
    Minderjähriger ohne Zustimmung, Identität ungeklärt, ohne Staatsbürgerschaft, alles in Ordnung). -/
example :
    pruefe { alter := 40 } = .ausgestellt ∧
    pruefe { alter := 40, staatsbuerger := false } = .versagtKeineStaatsbuergerschaft ∧
    pruefe { alter := 40, fakten := { identitaetNachgewiesen := false } } = .versagtNachParagraph14 ∧
    pruefe { alter := 15 } = .zustimmungFehlt ∧
    pruefe { alter := 15, zustimmung := true } = .ausgestellt ∧
    pruefe { alter := 9, widerspruch := some .vater } = .genehmigungFehlt ∧
    pruefe { alter := 9, widerspruch := some .vater, genehmigt := true } = .ausgestellt ∧
    pruefe { alter := 9, obsorge := .nurMutter, widerspruch := some .vater } = .ausgestellt := by
  decide

/-! ## Gültigkeitsdauer (§ 11, § 12) -/

/-- Kürzere Gültigkeit in Monaten nach den Gründen des § 11 Abs 1 Z 1 bis 5 (`none`: kein solcher
    Grund). -/
structure Kuerzung where
  /-- Z 1: auf Antrag des Passwerbers. -/
  antrag : Option Nat := none
  /-- Z 2: Zustimmung des gesetzlichen Vertreters nur für kürzere Dauer. -/
  zustimmung : Option Nat := none
  /-- Z 3: Lichtbild lässt die Identität wegen des Alters nur kürzer erkennen. -/
  lichtbild : Option Nat := none
  /-- Z 4: weiterer Reisepass (§ 10), kürzere Dauer ausreichend. -/
  weitererPass : Option Nat := none
  /-- Z 5: von Amts wegen ausgestellt, kürzere Dauer geboten. -/
  vonAmts : Option Nat := none
  deriving DecidableEq, Repr

/-- Hilfsfunktion: Höchstdauer `m`, gekürzt auf `o`, falls vorhanden. -/
def kuerze (m : Nat) (o : Option Nat) : Nat :=
  match o with
  | none => m
  | some x => min m x

theorem kuerze_le (m : Nat) (o : Option Nat) : kuerze m o ≤ m := by
  cases o <;> simp [kuerze] <;> omega

/-- § 11 Abs 1 Satz 1: Zehn Jahre (120 Monate), außer bei einer der kürzeren Dauern. -/
def gueltigkeitGewoehnlich (k : Kuerzung) : Nat :=
  kuerze (kuerze (kuerze (kuerze (kuerze 120 k.antrag) k.zustimmung) k.lichtbild) k.weitererPass)
    k.vonAmts

/-- Höchste Gültigkeitsdauer in Monaten: zehn Jahre, bei Dienst- und Diplomatenpässen fünf
    (§ 12 Abs 1). Für Personalausweise gelten die Regeln der Reisepässe sinngemäß (§ 19 Abs 2). -/
def hoechstdauer (art : Art) : Nat :=
  match art with
  | .dienstpass => 60
  | .diplomatenpass => 60
  | _ => 120

/-- Gültigkeitsdauer in Monaten nach § 11 und § 12. -/
def gueltigkeit (art : Art) (k : Kuerzung) : Nat := min (hoechstdauer art) (gueltigkeitGewoehnlich k)

/-- § 11 Abs 2, § 12 Abs 1 Satz 2 und § 19 Abs 2: Die Verlängerung der Gültigkeitsdauer ist
    unzulässig. -/
def verlaengerungZulaessig (_ : Art) : Bool := false

/-- Befund: Eine Verlängerung gibt es für keine Art von Reisedokument. -/
theorem verlaengerung_nie (a : Art) : verlaengerungZulaessig a = false := rfl

/-- Befund: Die Gültigkeit eines gewöhnlichen Reisepasses beträgt höchstens zehn Jahre, keine Kürzung
    nie weniger. -/
theorem gueltigkeit_hoechstens_zehn_jahre (k : Kuerzung) : gueltigkeitGewoehnlich k ≤ 120 := by
  unfold gueltigkeitGewoehnlich
  have h1 := kuerze_le 120 k.antrag
  have h2 := kuerze_le (kuerze 120 k.antrag) k.zustimmung
  have h3 := kuerze_le (kuerze (kuerze 120 k.antrag) k.zustimmung) k.lichtbild
  have h4 := kuerze_le (kuerze (kuerze (kuerze 120 k.antrag) k.zustimmung) k.lichtbild) k.weitererPass
  have h5 := kuerze_le
    (kuerze (kuerze (kuerze (kuerze 120 k.antrag) k.zustimmung) k.lichtbild) k.weitererPass) k.vonAmts
  omega

/-- Befund: Dienst- und Diplomatenpässe gelten höchstens fünf Jahre. -/
theorem dienstpass_hoechstens_fuenf_jahre (k : Kuerzung) :
    gueltigkeit .dienstpass k ≤ 60 ∧ gueltigkeit .diplomatenpass k ≤ 60 := by
  simp only [gueltigkeit, hoechstdauer]
  omega

/-- Befund: Eine Kürzung macht die Gültigkeit nie länger als ohne Kürzung. -/
theorem kuerzung_nie_laenger (art : Art) (k : Kuerzung) : gueltigkeit art k ≤ gueltigkeit art {} := by
  have h : gueltigkeitGewoehnlich {} = 120 := by decide
  simp only [gueltigkeit, h]
  have := gueltigkeit_hoechstens_zehn_jahre k
  omega

/-- Beispiele: zehn Jahre ohne Kürzung, fünf Jahre auf Antrag, ein Jahr bei Amts wegen; der
    Dienstpass höchstens fünf Jahre auch ohne Kürzung. -/
example :
    gueltigkeit .gewoehnlicherReisepass {} = 120 ∧
    gueltigkeit .gewoehnlicherReisepass { antrag := some 60 } = 60 ∧
    gueltigkeit .gewoehnlicherReisepass { vonAmts := some 12, antrag := some 60 } = 12 ∧
    gueltigkeit .dienstpass {} = 60 ∧
    gueltigkeit .diplomatenpass { lichtbild := some 24 } = 24 := by
  decide

/-- Letzter Gültigkeitstag: Die Dauer läuft ab der vollständigen Erfassung der Daten (§ 11 Abs 1),
    gerechnet wie ein Monatszeitraum (§ 32 Abs 2 AVG, vereinfachend: Ende am gleichen Tag des
    letzten Monats). -/
def ablaufdatum (erfassung : Datum) (art : Art) (k : Kuerzung) : Datum :=
  plusMonate erfassung (gueltigkeit art k)

/-- Beispiel: Erfassung am 5. Dezember 2026, zehn Jahre: Ablauf am 5. Dezember 2036. -/
example : ablaufdatum ⟨2026, 12, 5⟩ .gewoehnlicherReisepass {} = ⟨2036, 12, 5⟩ := by decide

/-! ## Zuständigkeit (§ 16, § 19 Abs 5) -/

/-- Die Behörden nach § 16 Abs 1 und § 19 Abs 5. -/
inductive Behoerde where
  | bezirksverwaltungsbehoerdeOderBuergermeister
  | vertretungsbehoerde
  | bundesministerInneres
  | bundesministerAeusseres
  deriving DecidableEq, Repr

/-- Sachliche Zuständigkeit für die Ausstellung (§ 16 Abs 1, § 19 Abs 5); `imAusland`: der Antrag wird
    im Ausland gestellt. -/
def sachlichZustaendig (art : Art) (imAusland : Bool) : Behoerde :=
  match art with
  | .dienstpass => .bundesministerInneres
  | .diplomatenpass => .bundesministerAeusseres
  | _ => if imAusland then .vertretungsbehoerde else .bezirksverwaltungsbehoerdeOderBuergermeister

/-- Ob eine Inlandsbehörde örtlich zuständig ist. -/
inductive Zustaendigkeit where
  | zustaendig
  | nichtZustaendig
  /-- Der Hauptwohnsitz ist nicht eindeutig (Gleichstand, `MeldeG`); das Modell weiß es nicht. -/
  | offen
  deriving DecidableEq, Repr

/-- § 16 Abs 2: Im Inland richtet sich die örtliche Zuständigkeit nach dem Hauptwohnsitz (§ 1 Abs 7
    MeldeG), in Ermangelung eines solchen nach dem Aufenthalt; wer bei einer sachlich zuständigen
    Inlandsbehörde beantragt, in deren Sprengel er sich aufhält, ist dort richtig. -/
def oertlichZustaendig (ws : List MeldeG.Meldepflicht.Wohnsitz) (sprengel : List Nat)
    (aufenthaltImSprengel : Bool) : Zustaendigkeit :=
  if aufenthaltImSprengel then .zustaendig
  else
    match MeldeG.Meldepflicht.hauptwohnsitz ws with
    | .eindeutig id => if sprengel.contains id then .zustaendig else .nichtZustaendig
    | .keiner => .nichtZustaendig
    | .gleichstand => .offen

/-- Befund: Ein Dienstpass wird nie von der Bezirksverwaltungsbehörde ausgestellt (§ 16 Abs 1 Z 2). -/
theorem dienstpass_nie_bezirk (imAusland : Bool) :
    sachlichZustaendig .dienstpass imAusland ≠ .bezirksverwaltungsbehoerdeOderBuergermeister := by
  simp [sachlichZustaendig]

/-- Befund: Wer im Sprengel einer sachlich zuständigen Behörde wohnt (Hauptwohnsitz) oder sich dort
    aufhält und dort beantragt, ist dort richtig. Beispiel: Hauptwohnsitz 1 im Sprengel [1, 2];
    Hauptwohnsitz 3 außerhalb; mit Aufenthalt im Sprengel trotzdem zuständig; Gleichstand: offen. -/
theorem oertliche_zustaendigkeit_beispiele :
    oertlichZustaendig [{ id := 1, mittelpunkt := true, naheverhaeltnis := 5 }] [1, 2] false
      = .zustaendig ∧
    oertlichZustaendig [{ id := 3, mittelpunkt := true, naheverhaeltnis := 5 }] [1, 2] false
      = .nichtZustaendig ∧
    oertlichZustaendig [{ id := 3, mittelpunkt := true, naheverhaeltnis := 5 }] [1, 2] true
      = .zustaendig ∧
    oertlichZustaendig [{ id := 1, mittelpunkt := true, naheverhaeltnis := 5 },
                        { id := 3, mittelpunkt := true, naheverhaeltnis := 5 }] [1, 2] false
      = .offen := by
  decide

/-! ## Entscheidungsfrist (§ 17 Abs 1) -/

/-- § 17 Abs 1: Entscheidungsfrist drei Monate. Ende nach § 32 Abs 2 AVG, bei freiem Endtag (Samstag,
    Sonntag, Feiertag, Karfreitag, seit 1. 3. 2013 auch 24. Dezember) nach § 33 Abs 2 AVG am nächsten Werktag (Feiertage jedes Jahres, `Grundlagen.Fristende.werktagAvg`; die Verschiebung auf die
    Entscheidungsfrist ist Analogie zu VwGH Fr 2025/20/0024, siehe `VwGVG.Beschwerde`). -/
def fristEnde (antrag : Datum) : Tag := AustrianLawLean.Grundlagen.Fristende.werktagAvg (plusMonate antrag 3).toTag

/-- Säumig ist die Behörde, wenn der Stichtag nach dem Fristende liegt; dann gilt § 8 VwGVG
    (Säumnisbeschwerde). -/
def saeumig (antrag : Datum) (stichtag : Tag) : Bool := decide (fristEnde antrag < stichtag)

/-- Befund: Beantragt am 30. November 2026, wäre der rechnerische Endtag Sonntag, der 28. Februar 2027;
    die Frist endet daher erst am Montag, dem 1. März 2027. -/
theorem frist_ende_marz : fristEnde ⟨2026, 11, 30⟩ = tagNr 2027 3 1 := by decide

/-- Befund: Säumig ist die Behörde erst am Tag nach dem (verschobenen) Fristende. -/
theorem saeumig_erst_nach_fristende :
    saeumig ⟨2026, 11, 30⟩ (tagNr 2027 3 1) = false ∧
    saeumig ⟨2026, 11, 30⟩ (tagNr 2027 3 2) = true := by
  decide

/-- Auch nach 2027 zählen die Feiertage: Beantragt am 1. Februar 2028, wäre der rechnerische Endtag der 1. Mai 2028 (Feiertag). -/
example : fristEnde ⟨2028, 2, 1⟩ = tagNr 2028 5 2 ∧ fristEnde ⟨2029, 9, 24⟩ = tagNr 2029 12 27 := by decide

/-- Vor März 2013 war der 24. Dezember nicht frei: Antrag am 24. September 2012, Fristende am Montag, 24. Dezember 2012. -/
example : fristEnde ⟨2012, 9, 24⟩ = tagNr 2012 12 24 := by decide

/-! ## Offene Wertung: Erforderlichkeit der Versagung (§ 14 Abs 1 Z 2) -/

/-- **Satz (Verhalten wie bisher):** Sind die Wertungen (Erforderlichkeit, Tragfähigkeit der Prognose) entschieden, rechnet `pruefe` wie
    die frühere Bool-Fassung (`versagungErforderlich` und `prognoseTragfaehig : Bool`, `ja` als `true`): zuerst § 4, dann § 14 (mit der
    Ausnahme des Abs 2), dann § 8. -/
theorem pruefe_wie_bisher (a : Antrag) (h : a.fakten.versagungErforderlich ≠ .offen)
    (hp : a.fakten.prognoseTragfaehig ≠ .offen) :
    pruefe a =
      if !a.staatsbuerger then .versagtKeineStaatsbuergerschaft
      else if (!(gruendeOhneZ2 a.fakten).isEmpty ||
          (a.fakten.freizuegigkeitBeschraenkt && decide (a.fakten.versagungErforderlich = .ja))) && !a.nurEinreise
        then .versagtNachParagraph14
      else if minderjaehrig a.alter && !unmuendig a.alter && !a.zustimmung then .zustimmungFehlt
      else if minderjaehrig a.alter &&
          genehmigungNoetig { alter := a.alter, obsorge := a.obsorge, widerspruch := a.widerspruch,
                              wohlBeeintraechtigt := a.wohlBeeintraechtigt } && !a.genehmigt
        then .genehmigungFehlt
      else .ausgestellt := by
  have hw := versagungsgrundW_wie_bisher a.fakten h hp
  unfold pruefe versagenMitAusnahmeW
  rw [hw]
  cases a.staatsbuerger <;> cases a.nurEinreise <;>
    cases (!(gruendeOhneZ2 a.fakten).isEmpty ||
      (a.fakten.freizuegigkeitBeschraenkt && decide (a.fakten.versagungErforderlich = .ja))) <;>
    simp [Wertung.und, Wertung.ofBool]

/-- **Satz (feststehend schlägt offen):** Fehlt die Staatsbürgerschaft, ist das Ergebnis `versagtKeineStaatsbuergerschaft`, auch bei
    offener Erforderlichkeit. Dient der Pass nur der Einreise (Abs 2), ist § 14 nie ein Grund und `versagungsgrundOffen` ausgeschlossen. -/
theorem pruefe_feststehend_schlaegt_offen (a : Antrag) :
    (a.staatsbuerger = false → pruefe a = .versagtKeineStaatsbuergerschaft) ∧
    (a.nurEinreise = true → pruefe a ≠ .versagungsgrundOffen) := by
  refine ⟨fun h => by simp [pruefe, h], fun h => ?_⟩
  have h1 : versagenMitAusnahmeW a.fakten a.nurEinreise = .nein := (ausnahme_nur_einreisepass a.fakten).1 ▸ (by rw [h])
  unfold pruefe
  cases a.staatsbuerger <;> simp [h1]
  split <;> (try split) <;> simp

/-- Der Antrag als Eingabe: `a'` verfeinert `a`, wenn es sich nur in den Wertungen `fakten.versagungErforderlich` und
    `fakten.prognoseTragfaehig` unterscheidet und diese verfeinert; entschieden heißt: keine von beiden ist `offen`. -/
instance : Grundlagen.WertungSchnittstelle.Verfeinerbar Antrag :=
  ⟨fun a a' => ∃ w v, a' = { a with fakten := { a.fakten with versagungErforderlich := w, prognoseTragfaehig := v } } ∧
      Wertung.Verfeinert a.fakten.versagungErforderlich w ∧ Wertung.Verfeinert a.fakten.prognoseTragfaehig v,
   fun a => a.fakten.versagungErforderlich ≠ .offen ∧ a.fakten.prognoseTragfaehig ≠ .offen⟩

/-- Das Ergebnis des Antrags als flacher Ergebnistyp mit dem Offen-Ausgang `Ergebnis.versagungsgrundOffen`. -/
instance : Grundlagen.WertungSchnittstelle.Verfeinerbar Ergebnis :=
  Grundlagen.WertungSchnittstelle.Verfeinerbar.flach Ergebnis.versagungsgrundOffen

/-- Hilfssatz: Die Versagungsprüfung des Antrags (Staatsbürgerschaft, § 14 mit Ausnahme) ist monoton und exakt (aus den Kombinatoren:
    `Exakt.ofBool_und`, `PassG.Versagung.versagenKern_exakt`, `Exakt.zerlegt`): Die beiden Wertungen gehen je einmal ein. -/
private theorem versagung_monoton_exakt :
    Grundlagen.WertungSchnittstelle.Monoton
      (fun a : Antrag => Wertung.und (Wertung.ofBool a.staatsbuerger) (versagenMitAusnahmeW a.fakten a.nurEinreise)) ∧
    Grundlagen.WertungSchnittstelle.Exakt
      (fun a : Antrag => Wertung.und (Wertung.ofBool a.staatsbuerger) (versagenMitAusnahmeW a.fakten a.nurEinreise)) := by
  have hfix : ∀ a a' : Antrag, Grundlagen.WertungSchnittstelle.Verfeinerbar.Verfeinert a a' →
      (fun c : Wertung × Wertung => Wertung.und (Wertung.ofBool a'.staatsbuerger) (versagenKern a'.fakten a'.nurEinreise c)) =
      (fun c : Wertung × Wertung => Wertung.und (Wertung.ofBool a.staatsbuerger) (versagenKern a.fakten a.nurEinreise c)) := by
    rintro a _ ⟨w, v, rfl, _, _⟩; rfl
  exact ⟨Grundlagen.WertungSchnittstelle.Monoton.zerlegt
      (g := fun (a : Antrag) (c : Wertung × Wertung) =>
        Wertung.und (Wertung.ofBool a.staatsbuerger) (versagenKern a.fakten a.nurEinreise c))
      (r := fun (a : Antrag) => (a.fakten.prognoseTragfaehig, a.fakten.versagungErforderlich))
      (fun a c c' h => Wertung.und_mono (Wertung.verfeinert_refl _) (versagenKern_monoton a.fakten a.nurEinreise c c' h))
      hfix (by rintro a _ ⟨w, v, rfl, hw, hv⟩; exact ⟨hv, hw⟩),
    Grundlagen.WertungSchnittstelle.Exakt.zerlegt
      (g := fun (a : Antrag) (c : Wertung × Wertung) =>
        Wertung.und (Wertung.ofBool a.staatsbuerger) (versagenKern a.fakten a.nurEinreise c))
      (r := fun (a : Antrag) => (a.fakten.prognoseTragfaehig, a.fakten.versagungErforderlich))
      (fun a => Grundlagen.WertungSchnittstelle.Exakt.ofBool_und _ (versagenKern_exakt a.fakten a.nurEinreise))
      hfix
      (by
        rintro a ⟨c1, c2⟩ ⟨h1, h2⟩
        exact ⟨{ a with fakten := { a.fakten with versagungErforderlich := c2, prognoseTragfaehig := c1 } },
          ⟨c2, c1, rfl, h2, h1⟩, rfl⟩)⟩

/-- **Satz (Monotonie und Exaktheit, `pruefe`, Schnittstelle):** Entscheidet man die Erforderlichkeit der Versagung und die Prognose, verfeinert sich das
    Ergebnis: `versagungsgrundOffen` darf sich entscheiden, Entschiedenes bleibt. Und es ist genau dann offen, wenn zwei Verfeinerungen
    verschieden ausgehen (`Grundlagen.WertungSchnittstelle.offen_gdw`): mit `ja` ist es `versagtNachParagraph14`, mit `nein` nie. Der
    Beweis folgt aus `Grundlagen.WertungSchnittstelle.flach_monoton_exakt`. -/
theorem pruefe_monoton_exakt :
    Grundlagen.WertungSchnittstelle.Monoton pruefe ∧ Grundlagen.WertungSchnittstelle.Exakt pruefe := by
  obtain ⟨hm, he⟩ := versagung_monoton_exakt
  exact Grundlagen.WertungSchnittstelle.flach_monoton_exakt Ergebnis.versagungsgrundOffen
    (fun a : Antrag => Wertung.und (Wertung.ofBool a.staatsbuerger) (versagenMitAusnahmeW a.fakten a.nurEinreise))
    (fun _ => .versagtNachParagraph14)
    (fun a => if !a.staatsbuerger then .versagtKeineStaatsbuergerschaft
      else if minderjaehrig a.alter && !unmuendig a.alter && !a.zustimmung then .zustimmungFehlt
      else if minderjaehrig a.alter &&
          genehmigungNoetig { alter := a.alter, obsorge := a.obsorge, widerspruch := a.widerspruch,
                              wohlBeeintraechtigt := a.wohlBeeintraechtigt } && !a.genehmigt
        then .genehmigungFehlt
      else .ausgestellt)
    (fun a => by
      unfold pruefe
      cases a.staatsbuerger <;> cases versagenMitAusnahmeW a.fakten a.nurEinreise <;> simp [Wertung.und, Wertung.ofBool])
    hm he (fun _ _ _ => rfl) (by rintro a _ ⟨w, v, rfl, _, _⟩; rfl)
    (fun _ => by simp) (fun a => by split <;> (try split) <;> (try split) <;> simp)
    (fun a _ => by split <;> (try split) <;> (try split) <;> simp)

/-- **Satz (Monotonie, `pruefe`):** Aus `pruefe_monoton_exakt`. -/
theorem pruefe_monoton : Grundlagen.WertungSchnittstelle.Monoton pruefe := pruefe_monoton_exakt.1

/-- **Satz (Exaktheit, `pruefe`):** Aus `pruefe_monoton_exakt`. -/
theorem pruefe_exakt : Grundlagen.WertungSchnittstelle.Exakt pruefe := pruefe_monoton_exakt.2

/-- **Satz (Vollständigkeit, `pruefe`, Schnittstelle):** Sind Erforderlichkeit und Prognose entschieden, ist das Ergebnis nie
    `versagungsgrundOffen`. -/
theorem pruefe_vollstaendig : Grundlagen.WertungSchnittstelle.Vollstaendig pruefe :=
  Grundlagen.WertungSchnittstelle.Exakt.vollstaendig
    (by rintro a _ ha ⟨w, v, rfl, hw, hv⟩
        rw [← Wertung.gleich_wenn_bestimmt hw ha.1, ← Wertung.gleich_wenn_bestimmt hv ha.2])
    pruefe_exakt

/-- Nicht-Leerheit von `Verfeinerbar.Entschieden` für `Antrag` (`pruefe_vollstaendig`). -/
example :
    let a : Antrag := { alter := 40,
                        fakten := { freizuegigkeitBeschraenkt := true, versagungErforderlich := .nein,
                                    prognoseTragfaehig := .nein } }
    Grundlagen.WertungSchnittstelle.Verfeinerbar.Entschieden a ∧
    Grundlagen.WertungSchnittstelle.Verfeinerbar.Entschieden (pruefe a) := by
  have h : Grundlagen.WertungSchnittstelle.Verfeinerbar.Entschieden
      ({ alter := 40,
         fakten := { freizuegigkeitBeschraenkt := true, versagungErforderlich := .nein,
                     prognoseTragfaehig := .nein } } : Antrag) := ⟨by decide, by decide⟩
  exact ⟨h, pruefe_vollstaendig _ h⟩

/-- **Beispiel (offene Wertung, AP 209c):** Bei beschränkter Freizügigkeit und offener Erforderlichkeit ist das Ergebnis
    `versagungsgrundOffen` (nicht `ausgestellt`), auch für ein Kind (die Genehmigungsfragen sind nachrangig). Mit `ja` wird
    nach § 14 versagt, mit `nein` entscheiden §§ 8. Fehlende Staatsbürgerschaft, ein Grund aus Tatsachen und der Einreisepass
    schlagen die offene Wertung. -/
theorem pruefe_offen_beispiele :
    pruefe { alter := 40, fakten := { freizuegigkeitBeschraenkt := true } } = .versagungsgrundOffen ∧
    pruefe { alter := 9, fakten := { freizuegigkeitBeschraenkt := true }, widerspruch := some .vater } = .versagungsgrundOffen ∧
    pruefe { alter := 40, fakten := { freizuegigkeitBeschraenkt := true, versagungErforderlich := .ja } } = .versagtNachParagraph14 ∧
    pruefe { alter := 40, fakten := { freizuegigkeitBeschraenkt := true, versagungErforderlich := .nein } } = .ausgestellt ∧
    pruefe { alter := 15, fakten := { freizuegigkeitBeschraenkt := true, versagungErforderlich := .nein } } = .zustimmungFehlt ∧
    pruefe { alter := 40, staatsbuerger := false, fakten := { freizuegigkeitBeschraenkt := true } }
      = .versagtKeineStaatsbuergerschaft ∧
    pruefe { alter := 40, fakten := { freizuegigkeitBeschraenkt := true, identitaetNachgewiesen := false } }
      = .versagtNachParagraph14 ∧
    pruefe { alter := 40, nurEinreise := true, fakten := { freizuegigkeitBeschraenkt := true } } = .ausgestellt := by
  decide

/-- **Beispiel (offene Prognose, AP 209c, Gruppe 5):** Mit Tatsachen für Z 3 bis 5 und der Voreinstellung (Prognose offen) ist das
    Ergebnis `versagungsgrundOffen` (nie `ausgestellt`); mit `ja` wird nach § 14 versagt, mit `nein` entscheiden §§ 8. Ohne Tatsachen
    für Z 3 bis 5 spielt die Prognose keine Rolle; der Einreisepass (Abs 2) und die fehlende Staatsbürgerschaft schlagen das Offene. -/
theorem pruefe_prognose_beispiele :
    pruefe { alter := 40, fakten := { z3Sonstige := true } } = .versagungsgrundOffen ∧
    pruefe { alter := 9, fakten := { z4Sicherheit := true }, widerspruch := some .vater } = .versagungsgrundOffen ∧
    pruefe { alter := 40, fakten := { z5Organisation := true, prognoseTragfaehig := .ja } } = .versagtNachParagraph14 ∧
    pruefe { alter := 40, fakten := { z3Sonstige := true, prognoseTragfaehig := .nein } } = .ausgestellt ∧
    pruefe { alter := 15, fakten := { z3Sonstige := true, prognoseTragfaehig := .nein } } = .zustimmungFehlt ∧
    pruefe { alter := 40, fakten := { prognoseTragfaehig := .offen } } = .ausgestellt ∧
    pruefe { alter := 40, nurEinreise := true, fakten := { z3Sonstige := true } } = .ausgestellt ∧
    pruefe { alter := 40, staatsbuerger := false, fakten := { z3Sonstige := true } } = .versagtKeineStaatsbuergerschaft ∧
    pruefe { alter := 40, fakten := { z3Sonstige := true, identitaetNachgewiesen := false } } = .versagtNachParagraph14 := by
  decide

end AustrianLawLean.PassG.Ausstellung
