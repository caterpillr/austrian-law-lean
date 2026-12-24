import AustrianLawLean.AktG.EinberufungFristen
import AustrianLawLean.GmbHG.Generalversammlung34

/-!
# Aktiengesellschaft: Jahresabschluss, Bericht des Aufsichtsrats und ordentliche Hauptversammlung (§§ 96 und 104 AktG)

Der Vorstand legt den **Jahresabschluss** (die Jahresrechnung) dem Aufsichtsrat vor; dieser prüft und berichtet der **Hauptversammlung**. **Feststellen** heißt,
den Abschluss verbindlich beschließen. Das Modul erfasst die Unterlagen, die Zweimonatsfrist, wer feststellt, die ordentliche Hauptversammlung mit ihrer
Tagesordnung, die Vertagung und die Verwendung des **Bilanzgewinns** (des ausgewiesenen, ausschüttbaren Gewinns). Die **Entlastung** ist die pauschale Billigung
der Geschäftsführung und ihrer Kontrolle durch die Hauptversammlung.

Fassung: RIS, geltende Fassung vom 24. Dezember 2026, CC BY 4.0, AktG (Gesetzesnummer `10002070`): § 96 (`NOR40275539`), § 104 (`NOR40275540`). Die Funktionen antworten ab dem 19. Februar 2026 (BGBl. I Nr. 6/2026), davor `none`.

Zitate:
* **§ 96 AktG:**
  * § 96 Abs 1 Satz 1: „Der Vorstand hat dem Aufsichtsrat vorzulegen:“
  * § 96 Abs 1 Z 1: „die in § 222 Abs. 1 UGB genannten Unterlagen;“
  * § 96 Abs 1 Z 2: „gegebenenfalls einen Vorschlag für die Gewinnverwendung;“
  * § 96 Abs 1 Z 3: „gegebenenfalls die in § 244 Abs. 1 UGB genannten Unterlagen;“
  * § 96 Abs 1 Z 4: „gegebenenfalls den konsolidierten Bericht über Zahlungen an staatliche Stellen (§ 267c UGB);“
  * § 96 Abs 1 Z 5: „gegebenenfalls den Ertragsteuerinformationsbericht (§ 4 CBCR-VG);“
  * § 96 Abs 1 Z 6: „gegebenenfalls eine Stellungnahme der Belegschaftsvertretung gemäß § 108 Abs. 5 ArbVG.“
  * § 96 Abs 1 Schlussteil: „Der Aufsichtsrat hat diese Unterlagen innerhalb von zwei Monaten nach Vorlage zu prüfen, sich gegenüber dem Vorstand darüber zu erklären und einen Bericht an die Hauptversammlung zu erstatten.“
  * § 96 Abs 2 Satz 1: „In dem Bericht hat der Aufsichtsrat mitzuteilen, in welcher Art und in welchem Umfang er die Geschäftsführung der Gesellschaft während des Geschäftsjahrs geprüft hat, welche Stelle die in Abs. 1 Z 1 und 3 bis 5 genannten Unterlagen geprüft hat und ob diese Prüfungen nach ihrem abschließenden Ergebnis zu wesentlichen Beanstandungen Anlaß gegeben haben.“
  * § 96 Abs 4: „Billigt der Aufsichtsrat den Jahresabschluss, so ist dieser festgestellt, wenn sich nicht Vorstand und Aufsichtsrat für eine Feststellung durch die Hauptversammlung entscheiden.“
* **§ 104 AktG:**
  * § 104 Abs 1: „Der Vorstand hat jährlich eine Hauptversammlung einzuberufen, die in den ersten acht Monaten des Geschäftsjahrs stattzufinden hat (ordentliche Hauptversammlung), und ihr die in § 96 Abs. 1 genannten Unterlagen und den vom Aufsichtsrat erstatteten Bericht vorzulegen.“
  * § 104 Abs 2 Satz 1: „Die Tagesordnung der ordentlichen Hauptversammlung hat zu enthalten:“
  * § 104 Abs 2 Z 1: „die Vorlage der Unterlagen gemäß Abs. 1 und allenfalls die Feststellung des Jahresabschlusses (Abs. 3);“
  * § 104 Abs 2 Z 2: „die Beschlussfassung über die Verwendung des Bilanzgewinns, wenn im Jahresabschluss ein solcher ausgewiesen ist (Gewinnverwendung, Abs. 4);“
  * § 104 Abs 2 Z 3: „die Beschlussfassung über die Entlastung der Mitglieder des Vorstands und der Mitglieder des Aufsichtsrats.“
  * § 104 Abs 2 Schlussteil Satz 1: „Die Verhandlung über diese Gegenstände ist unter einem durchzuführen.“
  * § 104 Abs 2 Schlussteil Satz 2: „Der Abschlussprüfer ist den Verhandlungen zuzuziehen.“
  * § 104 Abs 2 Schlussteil Satz 3: „Die Verhandlung ist zu vertagen, wenn dies die Hauptversammlung mit einfacher Stimmenmehrheit beschließt oder eine Minderheit verlangt, deren Anteile zusammen zehn vom Hundert des Grundkapitals erreichen.“
  * § 104 Abs 2 Schlussteil Satz 4: „Das Verlangen der Minderheit ist nur beachtlich, wenn sie bestimmte Posten des Jahresabschlusses bemängelt.“
  * § 104 Abs 2 Schlussteil Satz 5: „Wurde die Verhandlung bereits vertagt, so kann keine neuerliche Vertagung verlangt werden.“
  * § 104 Abs 2a Satz 1: „Die Tagesordnung der ordentlichen Hauptversammlung einer börsenotierten Gesellschaft hat zusätzlich zu enthalten:“
  * § 104 Abs 2a Z 1: „die Beschlussfassung über die Vergütungspolitik, wenn eine solche der Hauptversammlung vorzulegen ist;“
  * § 104 Abs 2a Z 2: „die Beschlussfassung über den Vergütungsbericht.“
  * § 104 Abs 3: „Die Hauptversammlung stellt den Jahresabschluss fest, wenn der Aufsichtsrat den Jahresabschluss nicht gebilligt hat oder sich Vorstand und Aufsichtsrat für eine Feststellung durch die Hauptversammlung entschieden haben.“
  * § 104 Abs 4 Satz 1: „Bei der Beschlussfassung über die Verwendung des Bilanzgewinns ist die Hauptversammlung an den vom Vorstand mit Billigung des Aufsichtsrats festgestellten Jahresabschluss gebunden.“
  * § 104 Abs 4 Satz 2: „Sie kann jedoch den Bilanzgewinn ganz oder teilweise von der Verteilung ausschließen, soweit sie auf Grund der Satzung hiezu ermächtigt ist.“
  * § 104 Abs 4 Satz 3: „Die Änderungen des Jahresabschlusses, die hierdurch nötig werden, hat der Vorstand vorzunehmen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfragen (24. Dezember 2026), `--gericht Justiz`, nur Rechtssätze: ‚AktG §96‘ keine Treffer, ‚AktG §104‘ drei:

* **OGH RS0122186** (3Ob59/07h, `ECLI:AT:OGH0002:2007:RS0122186`), zu § 104 Abs 4 (zum alten Wortlaut dieses Satzes; 2019 in 6Ob216/18k fortgeführt): »Die Hauptversammlung darf ohne satzungsmäßige Grundlage den Bilanzgewinn weder ganz noch teilweise von der Verteilung ausschließen, auch nicht im Wege eines Gewinnvortrags auf neue Rechnung.«
  Entspricht `ausschluss104` (ohne Ermächtigung `0`).
* **OGH RS0123705** (6Ob28/08y, `ECLI:AT:OGH0002:2008:RS0123705`), zu § 104 und § 118: »Durch die Erteilung der Entlastung billigt die Hauptversammlung für eine abgelaufene Periode pauschal die Geschäftsführung und ihre Kontrolle durch die dazu berufenen Gesellschaftsorgane.«
  Erklärt den Begriff; nicht gerechnet.
* **OGH RS0107912** (6Ob26/97k), Normenzeile § 104 Abs 4: betrifft die gesellschaftliche Treuepflicht bei Auflösungsrechten, nicht die hier gerechneten Sätze; nicht verwendet.

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* `vertagung104`: Satz 5 sagt, dass ‚keine neuerliche Vertagung verlangt werden‘ kann. Gelesen wird das auf das Verlangen der Minderheit; ein Beschluss der Mehrheit bleibt möglich.
* `tagesordnung104`: Ob die Vergütungspolitik der Hauptversammlung vorzulegen ist, regeln §§ 78a und 78b (Paket 3); hier ist es eine Eingabe.

## Befunde

* **Meistens stellt der Aufsichtsrat fest (`feststellung_beispiele96`):** Billigt er, ist der Abschluss festgestellt. Die Hauptversammlung stellt nur fest, wenn er nicht billigt oder wenn Vorstand und Aufsichtsrat beide wollen, dass sie es tut.
* **Zwei Monate Prüfungszeit (`pruefungsfrist_beispiele96`):** Endet die Frist an einem freien Tag, zählt der nächste Werktag.
* **Acht Monate für die ordentliche Versammlung (`achtmonate_beispiele104`):** Bei abweichendem Geschäftsjahr ab April also bis Ende November.
* **Die Minderheit von 10 % kann nur einmal vertagen lassen und muss Posten nennen (`vertagung_grenze104`).**
* **Ohne Ermächtigung in der Satzung darf der Gewinn nicht zurückbehalten werden (`gewinnverwendung_beispiele104`).**

**Annahmen:** (1) Die Billigung des Aufsichtsrats und die Entscheidungen beider Organe sind Eingaben. (2) Ein freier letzter Tag der Prüfungsfrist wird nach § 903 ABGB verschoben, weil es um Handlungen geht; der Umgang mit der Achtmonatsfrist ist wie bei der GmbH offen.

## Nicht modelliert

* Feststellung im Konzern, Nachtrag zum Jahresabschluss und frühere Fassungen der §§ 96 und 104.
* @nicht-modelliert p96/abs2/satz2: Bloße Anmerkung, dass Abs 3 aufgehoben ist.
* @nicht-modelliert p104/abs2/s1/satz1: Pflicht, die Gegenstände gemeinsam zu verhandeln; Ablaufregel ohne eigenes Ergebnis.
* @nicht-modelliert p104/abs2/s1/satz2: Pflicht, den Abschlussprüfer zuzuziehen.
* @nicht-modelliert p104/abs4/satz3: Pflicht des Vorstands, den Abschluss anzupassen.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 96, 104 AktG, OGH RS0122186, RS0123705 | `feststellung_beispiele96`, `achtmonate_beispiele104`, `vertagung_grenze104`, `gewinnverwendung_beispiele104`, `tagesordnung_beispiele104`

namespace AustrianLawLean.AktG.JahresabschlussFeststellung

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (Fristkalender Ende Regel argKalender)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)
open AustrianLawLean.AktG.EinberufungFristen (seitTag)

/-- Beginn der gelesenen Fassungen der §§ 96 und 104. -/
def fassung96 : Datum := ⟨2026, 2, 19⟩

/-! ## Vorlage und Prüfung durch den Aufsichtsrat (§ 96) -/

/-- Unterlagen des § 96 Abs 1. -/
inductive Unterlage96 where
  | unterlagen222Abs1
  | gewinnverwendungsvorschlag
  | unterlagen244Abs1
  | zahlungsbericht267c
  | ertragsteuerbericht
  | stellungnahmeBelegschaft
  deriving DecidableEq, Repr

/-- **§ 96 Abs 1:** Welche Unterlagen sind vorzulegen? Die erste immer, die übrigen ‚gegebenenfalls‘.
    * @key p96/abs1/satz1
    * @key p96/abs1/z1
    * @key p96/abs1/z2
    * @key p96/abs1/z3
    * @key p96/abs1/z4
    * @key p96/abs1/z5
    * @key p96/abs1/z6 -/
def vorzulegen96 (gewinnverwendung konzernunterlagen zahlungsbericht ertragsteuerbericht stellungnahme : Bool) : List Unterlage96 :=
  [.unterlagen222Abs1] ++ (if gewinnverwendung then [.gewinnverwendungsvorschlag] else []) ++ (if konzernunterlagen then [.unterlagen244Abs1] else [])
    ++ (if zahlungsbericht then [.zahlungsbericht267c] else []) ++ (if ertragsteuerbericht then [.ertragsteuerbericht] else [])
    ++ (if stellungnahme then [.stellungnahmeBelegschaft] else [])

/-- **§ 96 Abs 1:** Welche vorzulegenden Unterlagen fehlen (ab 19. Februar 2026)? -/
def fehlendeUnterlagen96 (tag : Datum) (gewinnverwendung konzernunterlagen zahlungsbericht ertragsteuerbericht stellungnahme : Bool)
    (vorgelegt : List Unterlage96) : Option (List Unterlage96) :=
  seitTag fassung96 tag ((vorzulegen96 gewinnverwendung konzernunterlagen zahlungsbericht ertragsteuerbericht stellungnahme).filter
    (fun u => !vorgelegt.contains u))

/-- **§ 96 Abs 1 Schlussteil:** Letzter Tag für Prüfung, Erklärung und Bericht: zwei Monate nach der Vorlage (§ 902 ABGB; freier Endtag verschoben, § 903).
    * @key p96/abs1/s1 -/
def pruefungsfristEnde96 (k : Fristkalender) (vorlage : Datum) : Option Ende :=
  seitTag fassung96 vorlage (Regel.zivilrecht.ende k (Datum.plusMonate vorlage 2).toTag)

/-- Angaben des Berichts an die Hauptversammlung (§ 96 Abs 2). -/
inductive Berichtsangabe96 where
  | artUndUmfangDerPruefungDerGeschaeftsfuehrung
  | stelleDerPruefungDerUnterlagen
  | wesentlicheBeanstandungen
  deriving DecidableEq, Repr

/-- **§ 96 Abs 2:** Was fehlt im Bericht des Aufsichtsrats?
    * @key p96/abs2/satz1 -/
def fehlendeBerichtsangaben96 (tag : Datum) (enthalten : List Berichtsangabe96) : Option (List Berichtsangabe96) :=
  seitTag fassung96 tag (([.artUndUmfangDerPruefungDerGeschaeftsfuehrung, .stelleDerPruefungDerUnterlagen, .wesentlicheBeanstandungen]
    : List Berichtsangabe96).filter (fun a => !enthalten.contains a))

/-! ## Wer stellt den Jahresabschluss fest (§ 96 Abs 4, § 104 Abs 3) -/

/-- Wer den Jahresabschluss feststellt. -/
inductive Feststeller where
  /-- Festgestellt durch die Billigung des Aufsichtsrats. -/
  | aufsichtsratBilligung
  /-- Die Hauptversammlung stellt fest. -/
  | hauptversammlung
  deriving DecidableEq, Repr

/-- **§ 96 Abs 4 und § 104 Abs 3:** Bei Billigung durch den Aufsichtsrat ist der Abschluss festgestellt, wenn sich nicht **beide** (Vorstand und
    Aufsichtsrat) für die Hauptversammlung entscheiden; sonst, ohne Billigung oder bei gemeinsamer Entscheidung, stellt die Hauptversammlung fest.
    * @key p96/abs4
    * @key p104/abs3 -/
def feststellung96 (tag : Datum) (aufsichtsratBilligt vorstandFuerHV aufsichtsratFuerHV : Bool) : Option Feststeller :=
  seitTag fassung96 tag (if aufsichtsratBilligt && !(vorstandFuerHV && aufsichtsratFuerHV) then .aufsichtsratBilligung else .hauptversammlung)

/-! ## Die ordentliche Hauptversammlung (§ 104) -/

/-- **§ 104 Abs 1:** Ist die ordentliche Hauptversammlung am Tag `versammlung` in den ersten acht Monaten des Geschäftsjahrs? Dieselbe Rechnung wie für die
    GmbH (`GmbHG.Generalversammlung34.achtMonateEnde35`): ob ein freier letzter Tag verschoben wird, ist offen. Vor Beginn des Geschäftsjahrs: keine Antwort.
    * @key p104/abs1 -/
def hauptversammlungRechtzeitig104 (k : Fristkalender) (beginnGeschaeftsjahr versammlung : Datum) : Option Wertung :=
  if Datum.lt versammlung fassung96 || versammlung.toTag < beginnGeschaeftsjahr.toTag then none
  else some ((AustrianLawLean.GmbHG.Generalversammlung34.achtMonateEnde35 k beginnGeschaeftsjahr).rechtzeitig versammlung.toTag)

/-- Punkte der Tagesordnung der ordentlichen Hauptversammlung. -/
inductive Punkt104 where
  | vorlageUnterlagen
  | feststellungJahresabschluss
  | gewinnverwendung
  | entlastung
  | verguetungspolitik
  | verguetungsbericht
  deriving DecidableEq, Repr

/-- **§ 104 Abs 2 und 2a:** Welche Punkte muss die Tagesordnung enthalten? Die Feststellung nur, wenn die Hauptversammlung feststellt, die Verwendung nur bei
    ausgewiesenem Bilanzgewinn, die Punkte zur Vergütung nur bei Börsenotierung.
    * @key p104/abs2/satz1
    * @key p104/abs2/z1
    * @key p104/abs2/z2
    * @key p104/abs2/z3
    * @key p104/abs2a/satz1
    * @key p104/abs2a/z1
    * @key p104/abs2a/z2 -/
def tagesordnung104 (feststeller : Feststeller) (bilanzgewinnAusgewiesen boersenotiert politikVorzulegen : Bool) : List Punkt104 :=
  [.vorlageUnterlagen] ++ (if feststeller = .hauptversammlung then [.feststellungJahresabschluss] else [])
    ++ (if bilanzgewinnAusgewiesen then [.gewinnverwendung] else []) ++ [.entlastung]
    ++ (if boersenotiert && politikVorzulegen then [.verguetungspolitik] else [])
    ++ (if boersenotiert then [.verguetungsbericht] else [])

/-- **§ 104 Abs 2 Schlussteil Satz 3 bis 5:** Muss oder darf die Verhandlung vertagt werden? Mit einfacher Mehrheit der Hauptversammlung ja. Die Minderheit
    (zusammen 10 % des Grundkapitals) nur, wenn sie bestimmte Posten bemängelt und noch nicht vertagt wurde.
    * @key p104/abs2/s1/satz3
    * @key p104/abs2/s1/satz4
    * @key p104/abs2/s1/satz5 -/
def vertagung104 (tag : Datum) (mehrheitBeschliesst minderheitVerlangt : Bool) (anteil grundkapital : Nat) (bestimmtePostenBemaengelt bereitsVertagt : Bool) :
    Option Ausgang :=
  seitTag fassung96 tag (
    if mehrheitBeschliesst then .besteht
    else if !minderheitVerlangt then .nichtGeregelt
    else if !bereitsVertagt && decide (0 < grundkapital) && decide (grundkapital ≤ 10 * anteil) && bestimmtePostenBemaengelt then .besteht
    else .ausgeschlossen)

/-- **§ 104 Abs 4 Satz 1:** Ist die Hauptversammlung bei der Gewinnverwendung an den vom Vorstand mit Billigung des Aufsichtsrats festgestellten Abschluss
    gebunden? Für einen anders festgestellten sagt der Satz nichts.
    * @key p104/abs4/satz1 -/
def bindung104 (tag : Datum) (feststeller : Feststeller) : Option Ausgang :=
  seitTag fassung96 tag (match feststeller with
    | .aufsichtsratBilligung => .besteht
    | .hauptversammlung => .nichtGeregelt)

/-- **§ 104 Abs 4 Satz 2:** Wie viel vom Bilanzgewinn (Cent) darf die Hauptversammlung höchstens von der Verteilung ausschließen? Nur bis zur Ermächtigung in
    der Satzung (`ermaechtigtBis`; ohne Ermächtigung `0`), nie mehr als der Bilanzgewinn und nie mehr als gewollt.
    * @key p104/abs4/satz2 -/
def ausschluss104 (tag : Datum) (bilanzgewinn gewollt ermaechtigtBis : Nat) : Option Nat :=
  seitTag fassung96 tag (min gewollt (min bilanzgewinn ermaechtigtBis))

/-! ## Sätze -/

/-- **Unterlagen und Bericht** (§ 96 Abs 1 und 2). -/
theorem unterlagen_beispiele96 :
    vorzulegen96 false false false false false = [.unterlagen222Abs1] ∧
    vorzulegen96 true true true true true = [.unterlagen222Abs1, .gewinnverwendungsvorschlag, .unterlagen244Abs1, .zahlungsbericht267c,
      .ertragsteuerbericht, .stellungnahmeBelegschaft] ∧
    fehlendeUnterlagen96 fassung96 true false false false false [.unterlagen222Abs1] = some [.gewinnverwendungsvorschlag] ∧
    fehlendeUnterlagen96 fassung96 false false false false false [.unterlagen222Abs1] = some [] ∧
    fehlendeUnterlagen96 ⟨2026, 2, 18⟩ true false false false false [] = none ∧
    fehlendeBerichtsangaben96 fassung96 [.wesentlicheBeanstandungen]
      = some [.artUndUmfangDerPruefungDerGeschaeftsfuehrung, .stelleDerPruefungDerUnterlagen] ∧
    fehlendeBerichtsangaben96 ⟨2026, 2, 18⟩ [] = none := by decide

/-- **Zwei Monate für die Prüfung:** Vorlage am 1. März 2027 gibt den 3. Mai 2027 (der 1. Mai ist ein Samstag und Feiertag); vor der Fassung keine Antwort. -/
theorem pruefungsfrist_beispiele96 :
    pruefungsfristEnde96 (argKalender .offen) ⟨2027, 3, 1⟩ = some (.am (Datum.toTag ⟨2027, 5, 3⟩)) ∧
    pruefungsfristEnde96 (argKalender .offen) ⟨2027, 3, 3⟩ = some (.am (Datum.toTag ⟨2027, 5, 3⟩)) ∧
    pruefungsfristEnde96 (argKalender .offen) ⟨2027, 4, 14⟩ = some (.am (Datum.toTag ⟨2027, 6, 14⟩)) ∧
    pruefungsfristEnde96 (argKalender .offen) ⟨2026, 2, 18⟩ = none := by decide

/-- **Wer stellt fest:** alle vier Fälle der Entscheidung bei Billigung und der Fall ohne Billigung. -/
theorem feststellung_beispiele96 :
    feststellung96 fassung96 true false false = some .aufsichtsratBilligung ∧
    feststellung96 fassung96 true true false = some .aufsichtsratBilligung ∧
    feststellung96 fassung96 true false true = some .aufsichtsratBilligung ∧
    feststellung96 fassung96 true true true = some .hauptversammlung ∧
    feststellung96 fassung96 false false false = some .hauptversammlung ∧
    feststellung96 ⟨2026, 2, 18⟩ true false false = none := by decide

/-- **Acht Monate:** Geschäftsjahr ab 1. April 2026: bis 30. November 2026 rechtzeitig, am 1. Dezember nicht; Versammlung vor Beginn: keine Antwort. -/
theorem achtmonate_beispiele104 :
    hauptversammlungRechtzeitig104 (argKalender .offen) ⟨2026, 4, 1⟩ ⟨2026, 11, 30⟩ = some .ja ∧
    hauptversammlungRechtzeitig104 (argKalender .offen) ⟨2026, 4, 1⟩ ⟨2026, 12, 1⟩ = some .nein ∧
    hauptversammlungRechtzeitig104 (argKalender .offen) ⟨2027, 1, 1⟩ ⟨2026, 12, 1⟩ = none ∧
    hauptversammlungRechtzeitig104 (argKalender .offen) ⟨2026, 1, 1⟩ ⟨2026, 2, 18⟩ = none := by decide

/-- **Tagesordnung:** Ohne Besonderheiten Vorlage und Entlastung; börsenotiert mit Bilanzgewinn und Feststellung alle sechs Punkte. -/
theorem tagesordnung_beispiele104 :
    tagesordnung104 .aufsichtsratBilligung false false false = [.vorlageUnterlagen, .entlastung] ∧
    tagesordnung104 .hauptversammlung true true true = [.vorlageUnterlagen, .feststellungJahresabschluss, .gewinnverwendung, .entlastung,
      .verguetungspolitik, .verguetungsbericht] ∧
    tagesordnung104 .aufsichtsratBilligung false false true = [.vorlageUnterlagen, .entlastung] ∧
    tagesordnung104 .aufsichtsratBilligung false true false = [.vorlageUnterlagen, .entlastung, .verguetungsbericht] := by decide

/-- **Vertagung:** genau 10 % mit bemängelten Posten genügt, ein Cent weniger nicht; nach einer Vertagung nicht mehr; die Mehrheit kann vertagen. -/
theorem vertagung_grenze104 :
    vertagung104 fassung96 false true 1000000 10000000 true false = some .besteht ∧
    vertagung104 fassung96 false true 999999 10000000 true false = some .ausgeschlossen ∧
    vertagung104 fassung96 false true 1000000 10000000 false false = some .ausgeschlossen ∧
    vertagung104 fassung96 false true 1000000 10000000 true true = some .ausgeschlossen ∧
    vertagung104 fassung96 false true 0 0 true false = some .ausgeschlossen ∧
    vertagung104 fassung96 true false 0 10000000 false true = some .besteht ∧
    vertagung104 fassung96 false false 9000000 10000000 true false = some .nichtGeregelt ∧
    vertagung104 ⟨2026, 2, 18⟩ true true 1 1 true false = none := by decide

/-- **Bindung und Ausschluss von der Verteilung** (§ 104 Abs 4): ohne Ermächtigung nichts. -/
theorem gewinnverwendung_beispiele104 :
    bindung104 fassung96 .aufsichtsratBilligung = some .besteht ∧ bindung104 fassung96 .hauptversammlung = some .nichtGeregelt ∧
    bindung104 ⟨2026, 2, 18⟩ .aufsichtsratBilligung = none ∧
    ausschluss104 fassung96 500000 500000 0 = some 0 ∧ ausschluss104 fassung96 500000 800000 1000000 = some 500000 ∧
    ausschluss104 fassung96 500000 300000 200000 = some 200000 ∧ ausschluss104 fassung96 500000 100000 200000 = some 100000 ∧
    ausschluss104 ⟨2026, 2, 18⟩ 5 5 5 = none := by decide

/-- **Der Ausschluss übersteigt nie den Bilanzgewinn** (§ 104 Abs 4 Satz 2). -/
theorem ausschluss_hoechstens104 (t : Datum) (g w e x : Nat) (h : ausschluss104 t g w e = some x) : x ≤ g ∧ x ≤ e := by
  simp only [ausschluss104, seitTag] at h
  split at h
  · exact absurd h (by simp)
  · injection h with h'; omega

/-- **Die Tagesordnung enthält die Feststellung genau dann, wenn die Hauptversammlung feststellt** (§ 104 Abs 2 Z 1 mit Abs 3). -/
theorem feststellung_in_tagesordnung_gdw104 (f : Feststeller) (a b c : Bool) :
    (tagesordnung104 f a b c).contains .feststellungJahresabschluss = true ↔ f = .hauptversammlung := by
  cases f <;> cases a <;> cases b <;> cases c <;> decide

/-- **Grenzen:** erster Tag der Fassung; Versammlung am Tag des Beginns; kleinstes Grundkapital. -/
theorem grenzen96 :
    feststellung96 ⟨2026, 2, 19⟩ true false false = some .aufsichtsratBilligung ∧
    hauptversammlungRechtzeitig104 (argKalender .offen) ⟨2026, 2, 19⟩ ⟨2026, 2, 19⟩ = some .ja ∧
    vertagung104 fassung96 false true 1 1 true false = some .besteht ∧
    fehlendeBerichtsangaben96 fassung96 []
      = some [.artUndUmfangDerPruefungDerGeschaeftsfuehrung, .stelleDerPruefungDerUnterlagen, .wesentlicheBeanstandungen] := by decide

end AustrianLawLean.AktG.JahresabschlussFeststellung
