import AustrianLawLean.Grundlagen.Lebensalter
import AustrianLawLean.Grundlagen.Wertung

/-!
# Tiroler Schischulgesetz 1995: Voraussetzungen der Schischulbewilligung (§ 5 Abs 2, 3, 3a, 4, 6)

Fassung: RIS, Landesrecht Tirol, geltende Fassung vom 13. Dezember 2026, Gesetz LGBl. Nr. 15/1995, zuletzt geändert durch LGBl. Nr. 22/2026
(Gesetzesnummer 10000183). Dokumentnummer: § 5 `LTI40049729` (gültig seit 2023-11-18).

* **§ 5 Abs 2 TSchischG:** „Die Bezirksverwaltungsbehörde hat einer Person auf ihren Antrag die Schischulbewilligung zu erteilen, wenn sie a) volljährig
  und im Hinblick auf den Betrieb einer Schischule entscheidungsfähig ist, b) Begünstigter im Sinn des Abs. 2a ist, c) verläßlich, körperlich und
  geistig geeignet und fachlich befähigt ist, d) ausreichend haftpflichtversichert ist, e) über ein nach Lage und Größe zur Gewährleistung eines
  ordnungsgemäßen Schischulbetriebes geeignetes Schischulbüro und über einen entsprechend geeigneten Sammelplatz im betreffenden Schischulgebiet
  verfügt, f) noch keine Schischulbewilligung in Tirol besitzt und g) im Fall der Fremdsprachigkeit über die im Interesse der Sicherheit der Gäste
  unbedingt erforderlichen Kenntnisse der deutschen Sprache verfügt, und wenn der Name der Schischule den Erfordernissen nach Abs. 9 entspricht.“
* **§ 5 Abs 3 und 3a TSchischG:** „Das Erfordernis nach Abs. 2 lit. b entfällt, wenn der Antragsteller nachweist, daß österreichische Staatsbürger in
  seinem Heimatstaat, sofern dort der Betrieb einer Schischule möglich ist, bei der Aufnahme und der Ausübung einer solchen Tätigkeit keinen anderen
  wie immer gearteten Beschränkungen unterliegen als die Angehörigen dieses Staates.“ „Die Erfordernisse nach Abs. 2 lit. e entfallen, wenn
  Schiunterricht ausschließlich durch den Schischulinhaber erteilt werden soll.“
* **§ 5 Abs 4 Satz 1 TSchischG:** „Als nicht verläßlich sind Personen anzusehen, die wegen einer vorsätzlichen, mit mehr als einjähriger
  Freiheitsstrafe bedrohten Handlung oder wegen einer strafbaren Handlung gegen fremdes Vermögen oder gegen die Sittlichkeit von einem Gericht
  verurteilt worden sind, es sei denn, daß die Verurteilung getilgt ist oder der Beschränkung über die Erteilung von Auskünften aus dem
  Strafregister nach den tilgungsrechtlichen Vorschriften oder vergleichbaren Vorschriften eines anderen Staates unterliegt.“
* **§ 5 Abs 6 TSchischG (Satz 1 und 2):** „Die fachliche Befähigung für den Betrieb einer Schischule ist durch das Zeugnis über die erfolgreiche
  Ablegung der Diplomschilehrerprüfung im Sinn des § 22 Abs. 1 erster Satz, der Schiführerprüfung im Sinn des § 24 Abs. 1 erster Satz, der
  Snowboardlehrerprüfung (§ 28), der Langlauflehrerprüfung (§ 32) und der Unternehmerprüfung (§ 33) sowie durch eine Bestätigung des Tiroler
  Schilehrerverbandes über eine mindestens fünfundzwanzigwöchige Tätigkeit als Diplomschilehrer an einer inländischen Schischule oder einer
  Sportanstalt des Bundes nachzuweisen. Wurde die Diplomschilehrerprüfung, die Schiführerprüfung, die Snowboardlehrerprüfung oder die
  Langlauflehrerprüfung mehr als fünf Jahre vor der Einbringung des Antrages abgelegt, so ist überdies die Bestätigung über die Teilnahme an einer
  entsprechenden Fortbildungsveranstaltung nach § 40 vorzulegen.“

Quelle: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfrage `ris.py judikatur "Tiroler Schischulgesetz"` bei VfGH, OGH (Justiz) und VwGH: 0 Treffer; beim Landesverwaltungsgericht Tirol ein Treffer
zu § 5 und § 57 (siehe `TSchischG.Vorbehalt`: dort steht, was es zu § 5 Abs 1 sagt; das Gericht legte § 5 Abs 2 lit a in der Fassung
„eigenberechtigt“ zugrunde, die heutige Fassung lautet „volljährig und im Hinblick auf den Betrieb einer Schischule entscheidungsfähig“).
Kein Rechtsprechungssatz in diesem Modul (13. 12. 2026).

## Befunde

* **Ein einziges feststehendes Fehlen genügt, die Bewilligung zu versagen, auch wenn anderes offen ist
  (`feststehender_mangel_schlaegt_offen`):** Die Voraussetzungen des Abs 2 lit a bis g sind ein Allsatz; fehlt eine sicher, ist `erteilung` `nein`.
  Erteilt wird nur, wenn jede feststeht (`erteilung_ja_gdw_alle_ja`).
* **Die Regelfälle der Unverlässlichkeit sind berechenbar (`verlaesslich`, nur Abs 4 Satz 1):** Nicht verlässlich ist, wer (vorsätzliche Handlung mit mehr als einem Jahr Strafdrohung
  oder Vermögens- oder Sittlichkeitsdelikt) verurteilt wurde, es sei denn die Verurteilung ist getilgt oder beschränkt
  (`getilgte_verurteilung_schadet_nicht`, `ungetilgte_vermoegensstraftat_unverlaesslich`). Liegt kein solcher Fall vor, ist die
  Verlässlichkeit damit nicht bejaht: Sie bleibt eine Wertung des Aufrufers (`Antrag.verlaesslichSonst`), deren `offen` die Erteilung offen lässt
  (`ohne_regelfall_bleibt_verlaesslichkeit_wertung`).
* **Die Fortbildung wird nach fünf Jahren Pflicht (`fortbildung_grenze_beidseitig`):** Eine Prüfung vom 1. März 2020 verlangt bei einem Antrag
  am 1. März 2025 noch keine Fortbildungsbestätigung („mehr als fünf Jahre“), am 2. März 2025 schon (Lesart: gerechnet über den Jahrestag,
  `Datum.plusJahre`).
* **Fünfundzwanzig Wochen genau (`taetigkeit_grenze_beidseitig`):** 24 Wochen Tätigkeit als Diplomschilehrer genügen nicht, 25 schon.
* **Wer allein unterrichtet, braucht kein Büro (`allein_kein_buero_noetig`):** Abs 3a nimmt die lit e aus dem Allsatz.

## Nicht modelliert

* Die Spartenschischulen (Abs 6a bis 6c), der Name im Einzelnen (Abs 9) und das Alter der Unterlagen (Abs 10) stehen in `TSchischG/Sparte.lean`.
  Nicht modelliert: die Anerkennung ausländischer Qualifikationen und Tätigkeiten (Abs 6 Satz 3, Abs 7), der Kreis der
  Begünstigten selbst (Abs 2a) und die Prüfung der Dokumente (Abs 4 Satz 2 bis 5, Abs 5, Abs 8). `Antrag.beguenstigt` und `Antrag.gegenseitigkeitNachgewiesen` sind Tatsachen der Eingabe.
* Ob die Prüfungen (§§ 22, 24, 28, 32, 33) im Einzelnen erfolgreich waren: das Modell nimmt `Option Datum` (Datum der erfolgreichen Ablegung).
* **Verlässlichkeit:** Abs 4 Satz 1 nennt Fälle, in denen jemand „als nicht verläßlich“ anzusehen ist; ob diese Aufzählung abschließend ist, sagt der
  Wortlaut nicht. `verlaesslich` prüft nur diese Regelfälle; liegt keiner vor, entscheidet die Wertung `Antrag.verlaesslichSonst` (andere Gründe
  der Unverlässlichkeit, nicht modelliert).
* `Befaehigung.fortbildungBestaetigt` ist ein einziges Bool für „eine entsprechende Fortbildungsveranstaltung“ (Annahme: eine Bestätigung genügt für alle alten Prüfungen); `Antrag.haftpflicht` heißt „ausreichend“ nach der Mindestversicherungssumme der Verordnung nach § 8 Abs 6, nicht geprüft.
* Bescheid, Verfahren und Name der Schischule außerhalb des Bool-Felds `nameEntspricht` (Abs 9) und die Verhältnisse nach der Erteilung
  (§ 6 bis § 11).
* Wer eine anerkannte EU-Befähigung hat (Abs 6 Satz 3), wird hier nicht geprüft; für ihn ist das Modell nicht gedacht (Lücke, kein „nein“).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 5 Abs 2, 3, 3a, 4, 6 Tiroler Schischulgesetz 1995 | `feststehender_mangel_schlaegt_offen`, `erteilung_ja_gdw_alle_ja`, `fortbildung_grenze_beidseitig`, `taetigkeit_grenze_beidseitig`, `allein_kein_buero_noetig`

namespace AustrianLawLean.TSchischG.Bewilligung

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung

/-! ## Verlässlichkeit (§ 5 Abs 4 Satz 1) -/

/-- Eine gerichtliche Verurteilung im Sinn des § 5 Abs 4 Satz 1: die Merkmale, auf die es ankommt. -/
structure Verurteilung where
  /-- Vorsätzliche, mit mehr als einjähriger Freiheitsstrafe bedrohte Handlung. -/
  vorsaetzlichMehrAlsEinJahrBedroht : Bool
  /-- Strafbare Handlung gegen fremdes Vermögen. -/
  gegenFremdesVermoegen : Bool
  /-- Strafbare Handlung gegen die Sittlichkeit. -/
  gegenSittlichkeit : Bool
  /-- Die Verurteilung ist getilgt oder unterliegt der Beschränkung der Strafregisterauskunft nach den tilgungsrechtlichen Vorschriften. -/
  getilgtOderBeschraenkt : Bool
  deriving DecidableEq, Repr

/-- § 5 Abs 4 Satz 1: verlässlich ist, wer nicht (wegen einer der genannten Taten verurteilt und die Verurteilung weder getilgt noch
    beschränkt) ist. Mehrere Verurteilungen: jede einzelne zählt. -/
def verlaesslich (verurteilungen : List Verurteilung) : Bool :=
  verurteilungen.all fun v =>
    !((v.vorsaetzlichMehrAlsEinJahrBedroht || v.gegenFremdesVermoegen || v.gegenSittlichkeit) && !v.getilgtOderBeschraenkt)

/-- **Satz (§ 5 Abs 4 Satz 1, Ausnahme):** Eine getilgte (oder beschränkte) Verurteilung macht nie unverlässlich, welche Tat auch zugrunde liegt. -/
theorem getilgte_verurteilung_schadet_nicht (a b c : Bool) : verlaesslich [⟨a, b, c, true⟩] = true := by
  simp [verlaesslich]

/-- **Satz (§ 5 Abs 4 Satz 1):** Eine ungetilgte Verurteilung wegen einer Vermögensstraftat macht unverlässlich. -/
theorem ungetilgte_vermoegensstraftat_unverlaesslich (a c : Bool) : verlaesslich [⟨a, true, c, false⟩] = false := by
  simp [verlaesslich]

/-! ## Fachliche Befähigung (§ 5 Abs 6) -/

/-- § 5 Abs 6 Satz 1 und 2: die Nachweise für die fachliche Befähigung zum Betrieb einer Schischule (Tatsachen). -/
structure Befaehigung where
  /-- Diplomschilehrerprüfung nach § 22: Datum der erfolgreichen Ablegung. -/
  diplomschilehrer : Option Datum
  /-- Schiführerprüfung nach § 24: Datum der erfolgreichen Ablegung. -/
  schifuehrer : Option Datum
  /-- Snowboardlehrerprüfung nach § 28: Datum der erfolgreichen Ablegung. -/
  snowboardlehrer : Option Datum
  /-- Langlauflehrerprüfung nach § 32: Datum der erfolgreichen Ablegung. -/
  langlauflehrer : Option Datum
  /-- Unternehmerprüfung nach § 33 erfolgreich abgelegt. -/
  unternehmer : Bool
  /-- Bestätigte Wochen der Tätigkeit als Diplomschilehrer an einer inländischen Schischule oder Sportanstalt des Bundes. -/
  wochenAlsDiplomschilehrer : Nat
  /-- Bestätigung über die Teilnahme an einer Fortbildungsveranstaltung nach § 40 liegt vor. -/
  fortbildungBestaetigt : Bool
  deriving DecidableEq, Repr

/-- § 5 Abs 6 Satz 2: Ist eine der vier genannten Prüfungen mehr als fünf Jahre vor der Einbringung des Antrags abgelegt? **Lesart:** Die fünf
    Jahre enden am Jahrestag (`Datum.plusJahre`); „mehr als“ heißt: der Antrag liegt nach diesem Jahrestag. -/
def fortbildungErforderlich (b : Befaehigung) (antrag : Datum) : Bool :=
  [b.diplomschilehrer, b.schifuehrer, b.snowboardlehrer, b.langlauflehrer].any fun o =>
    match o with
    | none => false
    | some d => Datum.lt (Datum.plusJahre d 5) antrag

/-- § 5 Abs 6 Satz 1 und 2: Ist die fachliche Befähigung nachgewiesen? Alle fünf Prüfungen, mindestens 25 Wochen Tätigkeit als Diplomschilehrer
    und, wo die Prüfung mehr als fünf Jahre zurückliegt, die Fortbildungsbestätigung. -/
def befaehigt (b : Befaehigung) (antrag : Datum) : Bool :=
  b.diplomschilehrer.isSome && b.schifuehrer.isSome && b.snowboardlehrer.isSome && b.langlauflehrer.isSome && b.unternehmer &&
  decide (25 ≤ b.wochenAlsDiplomschilehrer) && (!fortbildungErforderlich b antrag || b.fortbildungBestaetigt)

/-- **Satz (§ 5 Abs 6 Satz 1, Grenze beidseitig):** 24 Wochen Tätigkeit genügen nicht, 25 genügen (bei sonst vollständigen Nachweisen ohne Fortbildung nötig). -/
theorem taetigkeit_grenze_beidseitig :
    befaehigt ⟨some ⟨2026, 1, 10⟩, some ⟨2026, 1, 11⟩, some ⟨2026, 1, 12⟩, some ⟨2026, 1, 13⟩, true, 24, false⟩ ⟨2026, 12, 1⟩ = false ∧
    befaehigt ⟨some ⟨2026, 1, 10⟩, some ⟨2026, 1, 11⟩, some ⟨2026, 1, 12⟩, some ⟨2026, 1, 13⟩, true, 25, false⟩ ⟨2026, 12, 1⟩ = true := by decide

/-- **Satz (§ 5 Abs 6 Satz 2, Grenze beidseitig, Lesart):** Prüfungen am 1. März 2020: Antrag am 1. März 2025 braucht noch keine Fortbildung,
    am 2. März 2025 schon. -/
theorem fortbildung_grenze_beidseitig :
    fortbildungErforderlich ⟨some ⟨2020, 3, 1⟩, none, none, none, false, 0, false⟩ ⟨2025, 3, 1⟩ = false ∧
    fortbildungErforderlich ⟨some ⟨2020, 3, 1⟩, none, none, none, false, 0, false⟩ ⟨2025, 3, 2⟩ = true := by decide

/-- **Satz (§ 5 Abs 6 Satz 2):** Fehlt bei einer mehr als fünf Jahre alten Prüfung die Fortbildungsbestätigung, ist die Befähigung nicht
    nachgewiesen; mit der Bestätigung ist sie es. -/
theorem fortbildung_noetig_aber_fehlt :
    befaehigt ⟨some ⟨2020, 3, 1⟩, some ⟨2024, 1, 11⟩, some ⟨2024, 1, 12⟩, some ⟨2024, 1, 13⟩, true, 25, false⟩ ⟨2025, 3, 2⟩ = false ∧
    befaehigt ⟨some ⟨2020, 3, 1⟩, some ⟨2024, 1, 11⟩, some ⟨2024, 1, 12⟩, some ⟨2024, 1, 13⟩, true, 25, true⟩ ⟨2025, 3, 2⟩ = true := by decide

/-! ## Die Voraussetzungen im Ganzen (§ 5 Abs 2) -/

/-- Die Voraussetzungen des Abs 2 (lit a bis g und die Namensvorgabe des Abs 9), einzeln benannt. -/
inductive Voraussetzung where
  | volljaehrig
  | entscheidungsfaehig
  | beguenstigt
  | verlaesslich
  | geeignet
  | fachlichBefaehigt
  | haftpflichtversichert
  | bueroUndSammelplatz
  | nochKeineBewilligung
  | deutschkenntnisse
  | nameZulaessig
  deriving DecidableEq, Repr

/-- Ein Antrag auf Erteilung einer Schischulbewilligung (ohne Spartenschischule). Alle Felder sind Pflichtfelder. -/
structure Antrag where
  /-- Geburtsdatum der antragstellenden Person. -/
  geburt : Datum
  /-- Tag der Einbringung des Antrags. -/
  antragstag : Datum
  /-- lit a: „im Hinblick auf den Betrieb einer Schischule entscheidungsfähig“ (Wertung). -/
  entscheidungsfaehig : Wertung
  /-- lit b: Begünstigter im Sinn des Abs 2a (Tatsache; der Kreis selbst steht nicht im Modell). -/
  beguenstigt : Bool
  /-- Abs 3: Gegenseitigkeit nachgewiesen (nur von Belang, wenn nicht begünstigt). -/
  gegenseitigkeitNachgewiesen : Bool
  /-- Abs 4: Verurteilungen, die das Strafregister zeigt. -/
  verurteilungen : List Verurteilung
  /-- lit c: verlässlich, soweit kein Regelfall des Abs 4 Satz 1 vorliegt (Wertung; andere Gründe der Unverlässlichkeit prüft das Modell
      nicht). -/
  verlaesslichSonst : Wertung
  /-- lit c: körperlich und geistig geeignet (Wertung auf Grundlage des ärztlichen Zeugnisses, Abs 5). -/
  geeignet : Wertung
  /-- lit c, Abs 6: die Nachweise der fachlichen Befähigung. -/
  befaehigung : Befaehigung
  /-- lit d: ausreichend haftpflichtversichert (Nachweis nach Abs 8). -/
  haftpflicht : Bool
  /-- lit e: Schischulbüro nach Lage und Größe und Sammelplatz geeignet (Wertung). -/
  bueroGeeignet : Wertung
  /-- Abs 3a: Schiunterricht soll ausschließlich durch den Inhaber erteilt werden. -/
  nurInhaberUnterrichtet : Bool
  /-- lit f: besitzt bereits eine Schischulbewilligung in Tirol. -/
  besitztBereitsBewilligung : Bool
  /-- lit g: fremdsprachig. -/
  fremdsprachig : Bool
  /-- lit g: ausreichende Deutschkenntnisse (Wertung; nur bei Fremdsprachigkeit von Belang). -/
  deutschAusreichend : Wertung
  /-- Abs 9: Name der Schischule entspricht den Erfordernissen (Tatsache). -/
  nameEntspricht : Bool
  deriving DecidableEq, Repr

/-- § 5 Abs 2 mit Abs 3, 3a und 9: jede Voraussetzung mit ihrem Stand. Die Verlässlichkeit ist `nein`, wenn ein Regelfall des Abs 4 Satz 1
    vorliegt, sonst die Wertung `verlaesslichSonst`. **Lesart:** „volljährig“ nach der zivilrechtlichen Regel
    (`Datum.vollendetAmAnfang`, 18. Lebensjahr am Tag des Geburtstags vollendet). -/
def voraussetzungen (a : Antrag) : List (Voraussetzung × Wertung) :=
  [ (.volljaehrig, Wertung.ofBool (Datum.vollendetAmAnfang a.geburt a.antragstag 18)),
    (.entscheidungsfaehig, a.entscheidungsfaehig),
    (.beguenstigt, Wertung.ofBool (a.beguenstigt || a.gegenseitigkeitNachgewiesen)),
    (.verlaesslich, if verlaesslich a.verurteilungen then a.verlaesslichSonst else .nein),
    (.geeignet, a.geeignet),
    (.fachlichBefaehigt, Wertung.ofBool (befaehigt a.befaehigung a.antragstag)),
    (.haftpflichtversichert, Wertung.ofBool a.haftpflicht),
    (.bueroUndSammelplatz, if a.nurInhaberUnterrichtet then .ja else a.bueroGeeignet),
    (.nochKeineBewilligung, Wertung.ofBool (!a.besitztBereitsBewilligung)),
    (.deutschkenntnisse, if a.fremdsprachig then a.deutschAusreichend else .ja),
    (.nameZulaessig, Wertung.ofBool a.nameEntspricht) ]

/-- Kleene-Konjunktion einer Liste von Wertungen (Allsatz). -/
def alle : List (Voraussetzung × Wertung) → Wertung
  | [] => .ja
  | x :: xs => Wertung.und x.2 (alle xs)

/-- § 5 Abs 2: Ist die Bewilligung zu erteilen? `ja`: alle Voraussetzungen stehen fest (die Verlässlichkeit über die Regelfälle des Abs 4
    Satz 1 hinaus nur, wenn der Aufrufer sie mit `verlaesslichSonst` bejaht). `nein`: mindestens eine fehlt sicher. `offen`: keine fehlt
    sicher, aber eine ist nicht entschieden. -/
def erteilung (a : Antrag) : Wertung := alle (voraussetzungen a)

/-- **Satz (§ 5 Abs 2, feststehend schlägt offen):** Fehlt eine Voraussetzung sicher, ist die Erteilung `nein`, wie die anderen Wertungen auch
    stehen. -/
theorem feststehender_mangel_schlaegt_offen (l : List (Voraussetzung × Wertung)) (h : ∃ x ∈ l, x.2 = .nein) : alle l = .nein := by
  induction l with
  | nil => simp at h
  | cons y ys ih =>
    obtain ⟨x, hx, hn⟩ := h
    rcases List.mem_cons.mp hx with rfl | hx'
    · simp [alle, hn, Wertung.und]
    · have := ih ⟨x, hx', hn⟩
      simp only [alle, this]
      cases y.2 <;> rfl

/-- **Satz (§ 5 Abs 2):** Die Bewilligung ist nur zu erteilen, wenn jede einzelne Voraussetzung feststeht (`ja`). -/
theorem erteilung_ja_gdw_alle_ja (l : List (Voraussetzung × Wertung)) : alle l = .ja ↔ ∀ x ∈ l, x.2 = .ja := by
  induction l with
  | nil => simp [alle]
  | cons y ys ih =>
    simp only [alle, List.mem_cons, forall_eq_or_imp, ← ih]
    cases y.2 <;> cases alle ys <;> simp [Wertung.und]

/-- **Satz (§ 5 Abs 3a):** Soll der Schiunterricht ausschließlich der Inhaber erteilen, steht die Voraussetzung „Büro und Sammelplatz“ fest, wie
    auch immer die Wertung ausfällt. -/
theorem allein_kein_buero_noetig (a : Antrag) (h : a.nurInhaberUnterrichtet = true) :
    (Voraussetzung.bueroUndSammelplatz, Wertung.ja) ∈ voraussetzungen a := by
  simp [voraussetzungen, h]

/-- Ein vollständig und eindeutig erfüllter Antrag (Beispiel): volljährig, begünstigt, unbescholten und (Annahme des Beispiels) auch sonst
    verlässlich, geeignet, befähigt, versichert,
    Büro geeignet, nicht fremdsprachig, Name zulässig. -/
def beispielAntrag : Antrag :=
  { geburt := ⟨1990, 5, 20⟩, antragstag := ⟨2026, 12, 1⟩, entscheidungsfaehig := .ja, beguenstigt := true, gegenseitigkeitNachgewiesen := false,
    verurteilungen := [], verlaesslichSonst := .ja, geeignet := .ja,
    befaehigung := ⟨some ⟨2026, 1, 10⟩, some ⟨2026, 1, 11⟩, some ⟨2026, 1, 12⟩, some ⟨2026, 1, 13⟩, true, 25, false⟩,
    haftpflicht := true, bueroGeeignet := .ja, nurInhaberUnterrichtet := false, besitztBereitsBewilligung := false,
    fremdsprachig := false, deutschAusreichend := .nein, nameEntspricht := true }

/-- Beispiele für jeden Ausgang der Erteilung: `ja` (alles erfüllt, die Verlässlichkeit als Annahme des Beispiels bejaht), `nein` (bereits eine Bewilligung in Tirol; auch bei offener Eignung), `offen`
    (Eignung offen, sonst alles erfüllt). Und die Volljährigkeitsgrenze: am Tag des 18. Geburtstags erfüllt, am Vortag nicht. -/
theorem erteilung_alle_ausgaenge :
    erteilung beispielAntrag = .ja ∧
    erteilung { beispielAntrag with besitztBereitsBewilligung := true, geeignet := .offen } = .nein ∧
    erteilung { beispielAntrag with geeignet := .offen } = .offen ∧
    erteilung { beispielAntrag with geburt := ⟨2008, 12, 1⟩ } = .ja ∧
    erteilung { beispielAntrag with geburt := ⟨2008, 12, 2⟩ } = .nein := by decide

/-- **Satz (§ 5 Abs 4 Satz 1, Lücke ehrlich offen):** Liegt kein Regelfall der Unverlässlichkeit vor und ist die übrige Verlässlichkeit nicht
    entschieden, ist die Erteilung bei sonst erfüllten Voraussetzungen `offen`, nicht `ja`; ein ungetilgtes Vermögensdelikt ergibt `nein`, auch wenn
    die Wertung `ja` lautet. -/
theorem ohne_regelfall_bleibt_verlaesslichkeit_wertung :
    erteilung { beispielAntrag with verlaesslichSonst := .offen } = .offen ∧
    erteilung { beispielAntrag with verurteilungen := [⟨false, true, false, false⟩] } = .nein := by decide

end AustrianLawLean.TSchischG.Bewilligung
