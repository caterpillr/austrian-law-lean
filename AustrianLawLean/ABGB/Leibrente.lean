import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.MaterielleFrist

/-!
# Leibrente und Versorgungsanstalten (§§ 1284 bis 1287 ABGB)

Fassung: RIS, geltende Fassung vom 15. Dezember 2026, CC BY 4.0, Allgemeines bürgerliches Gesetzbuch (ABGB, Gesetzesnummer `10001622`), Neunundzwanzigstes Hauptstück, Abschnitte „Leibrente“ und „gesellschaftliche Versorgungsanstalten“:
§ 1284 (`NOR12019026`), § 1285 (`NOR12019027`), § 1286 (`NOR12019028`), § 1287 (`NOR12019029`). Der Begriff des Glücksvertrags und die Ausnahme von § 1268 für die Leibrente stehen in `ABGB.Gluecksvertrag`; die Gebühr für Leibrentenverträge steht in `GebG.Wettgebuehr` (Funktion `leibrenteGebuehr`), nicht hier.

Zitate:
* **§ 1284 ABGB:** „Wird jemanden für Geld, oder gegen eine für Geld geschätzte Sache auf die Lebensdauer einer gewissen Person eine bestimmte jährliche Entrichtung versprochen; so ist es ein Leibrentenvertrag.“
* **§ 1285 ABGB:** „Die Dauer der Leibrente kann von dem Leben des einen oder andern Theiles, oder auch eines Dritten abhängen. Sie wird im Zweifel vierteljährig vorhinein entrichtet; und nimmt in allen Fällen mit dem Leben desjenigen, auf dessen Kopf sie beruht, ihr Ende.“
* **§ 1286 ABGB:** „Weder die Gläubiger, noch die Kinder desjenigen, welcher sich eine Leibrente bedingt, sind berechtiget, den Vertrag umzustoßen. Doch steht den Erstern frey, ihre Befriedigung aus den Leibrenten zu suchen; den Letztern aber, die Hinterlegung eines entbehrlichen Theiles der Rente zu fordern, um sich den ihnen nach dem Gesetze gebührenden Unterhalt darauf versichern zu lassen.“
* **§ 1287 ABGB:** „Der Vertrag, wodurch vermittelst einer Einlage ein gemeinschaftlicher Versorgungsfond für die Mitglieder, ihre Gattinnen oder Waisen errichtet wird, ist aus der Natur und dem Zwecke einer solchen Anstalt, und den darüber festgesetzten Bedingungen, zu beurtheilen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfragen am 15. 12. 2026, jeweils Justiz, `ris.py judikatur "ABGB §<Nr>" --text --anzahl 10`: § 1284 (187 Treffer): nur die ersten zehn gelesen; § 1285 (2 Treffer) und § 1286 (2 Treffer): alle gelesen; § 1287 (0 Treffer). Nicht abgefragt: die übrigen 177 Treffer zu § 1284, VwGH und VfGH. Viele der gelesenen Rechtssätze betreffen das Ausgedinge und Übergabsverträge, nicht die Begriffsbestimmung.
* **§ 1284, OGH RS0012965** (`ECLI:AT:OGH0002:1954:RS0012965`, 20 Entscheidungen, zuletzt 2Ob204/25a, 18. 12. 2025): »Leibrentenvertrag: gemischte Schenkung (grundsätzlich).« **RS0012978** (`ECLI:AT:OGH0002:1984:RS0012978`, 36 Entscheidungen, zuletzt 2Ob58/26g, 23. 6. 2026): Wie weit eine Liegenschaftsübergabe als entgeltlich oder unentgeltlich zu werten ist, »muss nach den Umständen, insbesondere nach den Wertverhältnissen im Zeitpunkt des Vertragsabschlusses beurteilt werden«; als Gegenleistung sei nur eine aus dem Vermögen des Übernehmers erbrachte Leistung zu veranschlagen. **RS0019370** (13 Entscheidungen, zuletzt 2025): Den Bestand der Schenkungsabsicht habe zu beweisen, wer darauf seinen Anspruch gründet. Nicht modelliert.
* **§ 1284, OGH RS0122297** (`ECLI:AT:OGH0002:2007:RS0122297`, 2 Entscheidungen, zuletzt 5Ob28/25s, 30. 10. 2025): »Das Erlöschen des Bezugsrechts aus einem Leibrentenvertrag erfolgt mit dem Tod des Berechtigten und zu dessen Lebzeiten angefallene Beträge verjähren in drei Jahren«; Leibrenten könnten in ziffernmäßig bestimmter Höhe ohne Wertsicherung als Hypothek oder Reallast verbüchert werden. Das Modell führt nur die Verjährung (`angefalleneBetraegeVerjaehrt`, `verjaehrung_grenze`); im Gesetz steht die Frist in § 1480 ABGB (`NOR12019226`): Forderungen von rückständigen jährlichen Leistungen, insbesondere Renten, „erlöschen in drei Jahren“.
* **§ 1284, OGH RS0022423** (`ECLI:AT:OGH0002:1975:RS0022423`, 18 Entscheidungen, zuletzt 5Ob28/25s, 30. 10. 2025): Das Ausgedinge sei die auf einer Liegenschaft ruhende dingliche Verpflichtung zu Naturalleistungen, Geldleistungen und Arbeitsleistungen zum Zweck des Unterhalts des früheren Eigentümers. **RS0022521** (36 Entscheidungen, zuletzt 2025), **RS0022564**, **RS0022466** (Ablösung des Naturalausgedinges in Geld im „Unvergleichsfall“): gelesen, nicht modelliert. **RS0017994** (Hofübergabe, Pflichtteilserhöhung, AnerbenG) und **RS0010809** (Anfechtungstatbestand): gelesen, nicht modelliert.
* **§ 1285, OGH RS0015274** (`ECLI:AT:OGH0002:1957:RS0015274`, 1957): Das Fruchtgenussrecht akkresziere beim Tod eines Fruchtnießers dem anderen Mitberechtigten. **RS0025747** (1923): Gehen zwei selbständige Ausgedingsberechtigungen in ein gemeinsames Nutzungsrecht über, gehe das Nutzungsrecht des einen nach dessen Ableben nicht auf den anderen über. Beide betreffen nicht die Leibrente im Sinn des § 1285; nicht modelliert.
* **§ 1286, OGH RS0022410** (`ECLI:AT:OGH0002:1977:RS0022410`, 3 Entscheidungen, zuletzt 2Ob219/99s, 21. 10. 1999): Der aus dem Leibrentenvertrag Berechtigte habe grundsätzlich ein Rücktrittsrecht mit Wirkung ex nunc, wenn der andere Teil mangelhaft erfüllt. **RS0022404** (7 Entscheidungen, zuletzt 5Ob28/25s, 30. 10. 2025): Der Ausgedingsnehmer könne die Geldablöse des Naturalausgedinges auch für die Vergangenheit begehren. Nicht modelliert.

## Spannungen

Zu §§ 1284 bis 1287 stehen Wortlaut und die gelesene Rechtsprechung in keinem nachweisbaren Widerspruch; es gibt keine `###`-Einträge. Zum Ausschluss der Verkürzung über die Hälfte bei der Leibrente siehe `ABGB.Gluecksvertrag`.

**Wortlautfragen, die das Modell offenlässt:**
* § 1284 sagt „so ist es ein Leibrentenvertrag“; ob die Aufzählung der Merkmale zugleich ausschließt, dass andere Verträge Leibrentenverträge sind, sagt der Wortlaut nicht. Das Modell liest sie als Begriffsbestimmung (genau dann).
* § 1284 sagt „bestimmte jährliche Entrichtung“; ob auch Naturalleistungen genügen (Ausgedinge, RS0022423) oder nur Geld, sagt der Wortlaut nicht. Das Modell fragt nur, ob eine bestimmte jährliche Entrichtung versprochen ist.
* § 1284 sagt „für Geld, oder gegen eine für Geld geschätzte Sache“; wie die Gegenleistung zu bewerten ist (RS0012978), sagt der Wortlaut nicht.
* § 1285 sagt „im Zweifel vierteljährig vorhinein“; wann die Rate eines Vierteljahres fällig wird, in dem der Bezugsberechtigte stirbt, und ob sie ganz oder anteilig zusteht, sagt der Wortlaut nicht. Das Modell nimmt an, dass die Rate eines Vierteljahres, das der Bezugsberechtigte noch erlebte, bei dessen Beginn fällig wurde (siehe Annahmen).
* § 1285 sagt „auf dessen Kopf sie beruht“; wer das ist, wenn der Vertrag keine Person nennt, sagt der Wortlaut nicht. Das Modell nimmt die Bezugsperson als Eingabe.
* § 1286 sagt „entbehrlichen Theiles der Rente“ und „den ihnen nach dem Gesetze gebührenden Unterhalt“; was entbehrlich ist, sagt der Wortlaut nicht. Das Modell setzt den entbehrlichen Teil als Rente minus eigenen Bedarf und begrenzt die Hinterlegung durch den gebührenden Unterhalt (siehe Annahmen).
* § 1286 sagt „Gläubiger“ und „Kinder“; ob damit Gläubiger des Rentenberechtigten oder des Verpflichteten gemeint sind, sagt der Wortlaut nur im Nebensatz („desjenigen, welcher sich eine Leibrente bedingt“, also des Berechtigten).

## Befunde

* **§ 1284: Ein Vertrag, bei dem für Geld oder eine für Geld geschätzte Sache auf die Lebensdauer einer gewissen Person eine bestimmte jährliche Entrichtung versprochen wird, ist ein Leibrentenvertrag; fehlt eines der drei Merkmale, liegt nach dem Modell keiner vor (`leibrente_gdw`).**
* **§ 1285: Im Zweifel wird die Rente vierteljährlich vorhinein entrichtet, eine Vereinbarung geht vor (`zahlweise_im_zweifel`); die Rente endet, wenn die Bezugsperson stirbt, gleichgültig ob sie Berechtigter, Verpflichteter oder Dritter ist (`ende_bei_tod_der_bezugsperson`); der Tod einer anderen Person beendet sie nach § 1285 nicht (`tod_anderer_offen`).**
* **§ 1285: Die Raten bis zum Tod: im Vierteljahr des Todes sind alle Raten bis dahin fällig (`gezahlt_bis_tod`); ein volles Jahr gibt vier Raten (`vier_raten_im_jahr`); mehr Vierteljahre bedeuten nie weniger gezahlt (`gezahlt_monoton`).**
* **§ 1286: Weder Gläubiger noch Kinder dürfen den Vertrag umstoßen (`keiner_darf_umstossen`); Gläubiger dürfen Befriedigung aus der Rente suchen, Kinder die Hinterlegung eines entbehrlichen Teils fordern (`rechte_beispiele`); die Hinterlegung übersteigt weder den entbehrlichen Teil noch den Unterhalt (`hinterlegung_hoechstens`), und ist null, wenn nichts entbehrlich ist (`hinterlegung_null`).**
* **§ 1287: Nur zitiert.**

**Annahmen:** (1) Die Tatsachen (Merkmale, Beträge in ganzen Cent, Vierteljahre) sind Eingaben ohne Voreinstellung. (2) Die Rate je Vierteljahr ist Eingabe; dass vier Raten die Jahresrente ergeben, ist Voraussetzung der Rechnung, nicht Rechtsfolge (`vier_raten_im_jahr`). (3) Das Vierteljahr zählt ab null: Rate 0 wird beim Beginn des Vierteljahrs 0 fällig; stirbt die Bezugsperson im Vierteljahr `q`, sind die Raten 0 bis `q` fällig geworden. Stirbt sie genau am Fälligkeitstag, ist offen, ob die Rate noch fällig wurde; das Modell nimmt sie als fällig. (4) Der entbehrliche Teil der Rente ist Rente minus eigener Bedarf, nie negativ (natürliche Subtraktion); die Hinterlegung ist höchstens der gebührende Unterhalt. (5) „Verjähren in drei Jahren“ (RS0122297) rechnet das Modell in Kalendertagen ab der Fälligkeit jeder Rate. Eine Klage am letzten Tag ist rechtzeitig, erst am Tag danach ist verjährt. Fällt der letzte Tag auf einen Samstag, Sonntag oder Feiertag, ist die Klage am nächsten Werktag rechtzeitig (Sonntag und Feiertag: § 903 Satz 3 ABGB, `NOR12018627`, für Verjährungsfristen OGH RS0017550; auch Samstag: Art 5 EuFrÜb, `NOR12010626`; Rechnung in `Grundlagen.MaterielleFrist`); der Karfreitag bleibt `offen`. Ist eine Hemmung oder Unterbrechung behauptet, ist das Ergebnis nach dem Ende `offen`. Eine Klage wahrt die Frist nur, wenn sie gehörig fortgesetzt wird und Erfolg hat (§ 1497 ABGB, `NOR12019245`); das Modell setzt das voraus.

## Nicht modelliert

* § 1287: Begriffsbestimmung der gesellschaftlichen Versorgungsanstalt mit Verweis auf Natur und Zweck der Anstalt und ihre Bedingungen; keine zu berechnende Rechtsfolge, deshalb nur zitiert. Der Paragraph gilt dennoch als erfasst. Die Versorgungsanstalten im Einzelnen (Versicherungsaufsicht, Pensionskassen) liegen außerhalb dieses Pakets.
* Die Einordnung des Leibrentenvertrags als gemischte Schenkung (RS0012965), die Bewertung der Übergabsliegenschaft (RS0012978), die Beweislast der Schenkungsabsicht (RS0019370), das Rücktrittsrecht bei mangelhafter Erfüllung (RS0022410), das Ausgedinge samt Ablöse in Geld (RS0022423, RS0022521, RS0022564, RS0022466, RS0022404), die Verbücherung (RS0122297), Pflichtteilsrecht und Anfechtung (RS0017994, RS0010809).
* Die Verkürzung über die Hälfte bei der Leibrente (§ 1268, siehe `ABGB.Gluecksvertrag`) und die Gebühr (siehe `GebG.Wettgebuehr`).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 1284–1287 ABGB, OGH RS0122297 | `leibrente_gdw`, `zahlweise_im_zweifel`, `gezahlt_monoton`, `hinterlegung_hoechstens`

namespace AustrianLawLean.ABGB.Leibrente

open AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.Grundlagen.Fristende (Fristkalender argKalender)
open AustrianLawLean.Grundlagen.MaterielleFrist (inFristMitHemmung bis_zum_ende_mit_hemmung mit_hemmung_nie_abgelaufen)

/-! ## Begriff (§ 1284 ABGB) -/

/-- Die Merkmale des § 1284; keine Voreinstellungen. -/
structure Vertrag where
  /-- Die Gegenleistung ist Geld oder eine für Geld geschätzte Sache. -/
  gegenleistungGeldOderGeschaetzteSache : Bool
  /-- Die Dauer richtet sich nach der Lebensdauer einer gewissen Person. -/
  dauerAnLebenEinerPerson : Bool
  /-- Eine bestimmte jährliche Entrichtung ist versprochen. -/
  bestimmteJaehrlicheEntrichtung : Bool
  deriving DecidableEq, Repr

/-- § 1284: Wird jemandem für Geld oder gegen eine für Geld geschätzte Sache auf die Lebensdauer einer gewissen Person eine bestimmte jährliche Entrichtung versprochen, so ist es ein Leibrentenvertrag. -/
def istLeibrente (v : Vertrag) : Bool :=
  v.gegenleistungGeldOderGeschaetzteSache && v.dauerAnLebenEinerPerson && v.bestimmteJaehrlicheEntrichtung

/-- **Befund (§ 1284):** Ein Leibrentenvertrag liegt genau dann vor, wenn alle drei Merkmale erfüllt sind. -/
theorem leibrente_gdw (v : Vertrag) :
    istLeibrente v = true ↔
      (v.gegenleistungGeldOderGeschaetzteSache = true ∧ v.dauerAnLebenEinerPerson = true ∧ v.bestimmteJaehrlicheEntrichtung = true) := by
  simp only [istLeibrente, Bool.and_eq_true]
  exact and_assoc

/-! ## Dauer, Zahlweise, Ende (§ 1285 ABGB) -/

/-- Die Person, von deren Leben die Dauer abhängt. -/
inductive Person where
  /-- Der Berechtigte (Rentenempfänger). -/
  | berechtigter
  /-- Der Verpflichtete. -/
  | verpflichteter
  /-- Ein Dritter. -/
  | dritter
  deriving DecidableEq, Repr

/-- Zahlweise. -/
inductive Zahlweise where
  /-- Vierteljährlich vorhinein (§ 1285). -/
  | vierteljaehrigVorhinein
  /-- Monatlich vorhinein. -/
  | monatlichVorhinein
  /-- Jährlich nachhinein. -/
  | jaehrlichNachhinein
  deriving DecidableEq, Repr

/-- § 1285 Satz 2: Im Zweifel wird die Rente vierteljährig vorhinein entrichtet; eine Vereinbarung geht vor. -/
def zahlweise (vereinbart : Option Zahlweise) : Zahlweise :=
  match vereinbart with
  | none => .vierteljaehrigVorhinein
  | some z => z

/-- **Befund (§ 1285):** Ohne Vereinbarung gilt die vierteljährliche Zahlung vorhinein; eine Vereinbarung geht vor. -/
theorem zahlweise_im_zweifel (z : Zahlweise) :
    zahlweise none = .vierteljaehrigVorhinein ∧ zahlweise (some z) = z := by
  simp [zahlweise]

/-- § 1285: Die Rente nimmt in allen Fällen mit dem Leben desjenigen, auf dessen Kopf sie beruht, ihr Ende; der Tod einer anderen Person beendet sie nach dieser Vorschrift nicht (`offen`: andere Vorschriften können etwas anderes ergeben). -/
def endetMitTod (bezugsperson verstorben : Person) : Wertung :=
  if bezugsperson = verstorben then .ja else .offen

/-- **Befund (§ 1285):** Stirbt die Bezugsperson, endet die Rente, gleichgültig wer sie ist. -/
theorem ende_bei_tod_der_bezugsperson (p : Person) : endetMitTod p p = .ja := by
  simp [endetMitTod]

/-- **Befund (§ 1285):** Der Tod einer anderen Person beendet sie nach § 1285 nicht fest, sondern lässt es offen. -/
theorem tod_anderer_offen (b v : Person) (h : b ≠ v) : endetMitTod b v = .offen := by
  simp [endetMitTod, h]

/-- § 1285 Satz 2: Die bis zum Tod der Bezugsperson im Vierteljahr `q` (ab null gezählt) gezahlten Beträge in Cent: die Raten 0 bis `q`, je eine Rate (Cent) vorhinein. -/
def gezahlt (quartalsrate q : Nat) : Nat := quartalsrate * (q + 1)

/-- **Befund (§ 1285):** Stirbt die Bezugsperson im ersten Vierteljahr, ist genau eine Rate fällig geworden. -/
theorem gezahlt_bis_tod (r : Nat) : gezahlt r 0 = r := by
  simp [gezahlt]

/-- **Befund (§ 1285):** Ein volles Jahr hat vier Raten: Im vierten Vierteljahr (Nummer 3) sind vier Raten gezahlt, das ergibt bei Quartalsrate `r` genau die Jahresrente `4 * r`. -/
theorem vier_raten_im_jahr (r : Nat) : gezahlt r 3 = 4 * r := by
  simp [gezahlt]
  omega

/-- **Befund (§ 1285):** Je später die Bezugsperson stirbt, desto mehr (nie weniger) wurde gezahlt. -/
theorem gezahlt_monoton (r q q' : Nat) (h : q ≤ q') : gezahlt r q ≤ gezahlt r q' := by
  simp only [gezahlt]
  exact Nat.mul_le_mul_left r (Nat.succ_le_succ h)

/-- RS0122297, § 1480 ABGB: Ist ein zu Lebzeiten des Berechtigten angefallener Betrag verjährt, wenn er am Tag `klage` eingeklagt wird?
    Die drei Jahre laufen für jede Rate ab ihrer Fälligkeit (`faelligkeit`). Am letzten Tag `nein`, danach `ja`. -/
def angefalleneBetraegeVerjaehrt (k : Fristkalender) (faelligkeit klage : Grundlagen.Datum) (hemmungBehauptet : Bool) : Wertung :=
  (inFristMitHemmung k (faelligkeit.plusJahre 3) klage hemmungBehauptet).nicht

/-- **Befund (RS0122297):** Bis zum letzten Tag der drei Jahre, diesen eingeschlossen, ist der Betrag nicht verjährt. -/
theorem verjaehrung_grenze (k : Fristkalender) (faelligkeit klage : Grundlagen.Datum) (h : Bool)
    (hk : Grundlagen.Datum.le klage (faelligkeit.plusJahre 3) = true) :
    angefalleneBetraegeVerjaehrt k faelligkeit klage h = .nein := by
  rw [angefalleneBetraegeVerjaehrt, bis_zum_ende_mit_hemmung k _ klage h hk]; rfl

/-- **Befund (RS0122297):** Ist eine Hemmung oder Unterbrechung behauptet, meldet das Modell nie sicher „verjährt“. -/
theorem raten_mit_hemmung_nie_verjaehrt (k : Fristkalender) (faelligkeit klage : Grundlagen.Datum) :
    angefalleneBetraegeVerjaehrt k faelligkeit klage true ≠ .ja := by
  have h := mit_hemmung_nie_abgelaufen k (faelligkeit.plusJahre 3) klage
  unfold angefalleneBetraegeVerjaehrt
  cases hc : inFristMitHemmung k (faelligkeit.plusJahre 3) klage true <;> simp_all [Wertung.nicht]

/-- **Beispiele (RS0122297, Grenze beidseitig):** Rate fällig am 10. 6. 2024: Klage am Donnerstag, 10. 6. 2027, nicht verjährt, am 11. 6.
    verjährt, bei behaupteter Hemmung `offen`. Rate fällig am 14. 7. 2026, Ende am Samstag, 14. 7. 2029: am Montag, 16. 7., nicht verjährt, am
    17. 7. verjährt. Rate fällig am 26. 3. 2024, Ende am Karfreitag, 26. 3. 2027: am Dienstag nach Ostern `offen`.
    Rate fällig am 29. 2. 2024, Ende am Sonntag, 28. 2. 2027: am Montag, 1. 3., nicht verjährt, am 2. 3. verjährt. -/
theorem raten_verjaehrung_beispiele :
    angefalleneBetraegeVerjaehrt (argKalender .offen) ⟨2024, 6, 10⟩ ⟨2027, 6, 10⟩ false = .nein ∧
    angefalleneBetraegeVerjaehrt (argKalender .offen) ⟨2024, 6, 10⟩ ⟨2027, 6, 11⟩ false = .ja ∧
    angefalleneBetraegeVerjaehrt (argKalender .offen) ⟨2024, 6, 10⟩ ⟨2027, 6, 11⟩ true = .offen ∧
    angefalleneBetraegeVerjaehrt (argKalender .offen) ⟨2026, 7, 14⟩ ⟨2029, 7, 16⟩ false = .nein ∧
    angefalleneBetraegeVerjaehrt (argKalender .offen) ⟨2026, 7, 14⟩ ⟨2029, 7, 17⟩ false = .ja ∧
    angefalleneBetraegeVerjaehrt (argKalender .offen) ⟨2024, 3, 26⟩ ⟨2027, 3, 30⟩ false = .offen ∧
    angefalleneBetraegeVerjaehrt (argKalender .offen) ⟨2024, 2, 29⟩ ⟨2027, 3, 1⟩ false = .nein ∧
    angefalleneBetraegeVerjaehrt (argKalender .offen) ⟨2024, 2, 29⟩ ⟨2027, 3, 2⟩ false = .ja := by
  decide +kernel

/-! ## Gläubiger und Kinder (§ 1286 ABGB) -/

/-- Wer sich auf § 1286 beruft. -/
inductive Beteiligter where
  /-- Gläubiger desjenigen, der sich eine Leibrente bedingt. -/
  | glaeubiger
  /-- Kinder desjenigen, der sich eine Leibrente bedingt. -/
  | kind
  /-- Eine andere Person. -/
  | andere
  deriving DecidableEq, Repr

/-- Die Rechte nach § 1286; jede ist eine Wertung. -/
structure Rechte where
  /-- Das Recht, den Vertrag umzustoßen. -/
  vertragUmstossen : Wertung
  /-- Das Recht, Befriedigung aus den Leibrenten zu suchen. -/
  befriedigungAusRente : Wertung
  /-- Das Recht, die Hinterlegung eines entbehrlichen Teils der Rente zu fordern. -/
  hinterlegungFordern : Wertung
  deriving DecidableEq, Repr

/-- § 1286: Weder die Gläubiger noch die Kinder sind berechtigt, den Vertrag umzustoßen; den Gläubigern steht frei, Befriedigung aus den Leibrenten zu suchen, den Kindern, die Hinterlegung eines entbehrlichen Teils der Rente zu fordern. Für andere Personen sagt § 1286 nichts. -/
def rechte (b : Beteiligter) : Rechte :=
  match b with
  | .glaeubiger => ⟨.nein, .ja, .offen⟩
  | .kind => ⟨.nein, .offen, .ja⟩
  | .andere => ⟨.offen, .offen, .offen⟩

/-- **Befund (§ 1286 Satz 1):** Weder Gläubiger noch Kinder dürfen den Vertrag umstoßen. -/
theorem keiner_darf_umstossen :
    (rechte .glaeubiger).vertragUmstossen = .nein ∧ (rechte .kind).vertragUmstossen = .nein := by
  decide

/-- **Beispiel (§ 1286 Satz 2):** Die Gläubiger dürfen Befriedigung aus der Rente suchen, die Kinder die Hinterlegung fordern, jeweils nur diese; für andere Personen bleibt alles offen. -/
theorem rechte_beispiele :
    rechte .glaeubiger = ⟨.nein, .ja, .offen⟩ ∧ rechte .kind = ⟨.nein, .offen, .ja⟩ ∧
    rechte .andere = ⟨.offen, .offen, .offen⟩ := by
  decide

/-- § 1286 Satz 2: Die Hinterlegung (Cent): der entbehrliche Teil der Rente (Rente minus eigener Bedarf, nie negativ), höchstens der den Kindern gebührende Unterhalt. -/
def hinterlegung (rente eigenerBedarf gebuehrenderUnterhalt : Nat) : Nat :=
  min (rente - eigenerBedarf) gebuehrenderUnterhalt

/-- **Befund (§ 1286):** Die Hinterlegung übersteigt weder den entbehrlichen Teil der Rente noch den gebührenden Unterhalt. -/
theorem hinterlegung_hoechstens (r b u : Nat) :
    hinterlegung r b u ≤ r - b ∧ hinterlegung r b u ≤ u := by
  simp only [hinterlegung]
  omega

/-- **Befund (§ 1286):** Ist nichts entbehrlich (die Rente reicht nicht über den eigenen Bedarf), ist die Hinterlegung null. -/
theorem hinterlegung_null (r b u : Nat) (h : r ≤ b) : hinterlegung r b u = 0 := by
  simp only [hinterlegung]
  omega

/-- **Beispiel (§ 1286, Grenze beidseitig):** Rente 1 000, Bedarf 400, Unterhalt 600: genau 600; Unterhalt 601: nur 600 (entbehrlicher Teil); Unterhalt 599: 599. -/
theorem hinterlegung_beispiele :
    hinterlegung 1000 400 600 = 600 ∧ hinterlegung 1000 400 601 = 600 ∧ hinterlegung 1000 400 599 = 599 := by
  decide

end AustrianLawLean.ABGB.Leibrente
