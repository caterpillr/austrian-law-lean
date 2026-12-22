import AustrianLawLean.UGB.UmlaufvermoegenWertansaetze

/-!
# Wertansätze für das Umlaufvermögen (§§ 206 bis 209 UGB): Allaussagen statt Einzelwerte

Dieses Modul beweist Aussagen über `UGB.UmlaufvermoegenWertansaetze` für **alle** Eingaben (Beträge, Mengen, Preise, Wertungen), wo das Ausgangsmodul
einzelne Werte mit `decide` prüft. Es ändert keine Definition und fügt dem Gesetzestext nichts hinzu; Wortlaut, Dokumentnummern und Fassungsdatum
(geltende Fassung 16. Dezember 2026, §§ 206 bis 209 UGB, `NOR40167598`, `NOR40214162`, `NOR40167600`, `NOR40167601`) stehen im Kopf von `UGB.UmlaufvermoegenWertansaetze`.
Neue wörtliche Zitate enthält dieses Modul nicht.

Alle Sätze gelten für das **Modell**, nicht unmittelbar für den Gesetzestext. Was ein Satz über das Gesetz sagt, steht in seinem Docstring; Sätze, die nur eine Definition
entfalten, sind als „ausgewiesen“ gekennzeichnet.

## Rechtsprechung

Keine eigene Abfrage: Alle Sätze dieses Moduls sind Eigenschaften des Modells, keine Rechtsprechungssätze (Rechtsprechung des Ausgangsmoduls: siehe dort).

## Befunde

* **Niederstwertprinzip (`ansatz_le_kosten`, `abschreibungswert_le_kosten`, `abschreibungswert_le_markt`, `ansatz_nach_abschreibung`; `abschreibungswert_eq_kosten_oder_vergleichswert`, ausgewiesen):**
  Im Modell liegt der Wert nach § 207 nie über den Kosten und nie über dem maßgebenden Vergleichswert (Börsenkurs oder Marktpreis, ersatzweise beizulegender Wert) und ist gleich den Kosten oder gleich dem Vergleichswert (einschließendes Oder);
  wird er als Abschreibung von den Kosten abgezogen, ergibt § 206 Abs 1 genau diesen Wert. Die Obergrenze durch die Kosten ist eine Lesart: § 207 Satz 1 sagt für sich nur ‚niedrigerer Börsenkurs oder Marktpreis‘,
  die Grenze durch die Kosten folgt aus § 206 Abs 1 („Anschaffungs- oder Herstellungskosten, vermindert um Abschreibungen“). Der Wert ist in den Kosten, im Marktpreis und im beizulegenden Wert nicht fallend (`abschreibungswert_mono_kosten`, `abschreibungswert_mono_markt`, `abschreibungswert_mono_beizulegend`). Das Ausgangsmodul führt Börsenkurs und Marktpreis als einen Wert; § 207 Satz 1 spricht vom niedrigeren von beiden (Lesart: der Aufrufer übergibt den niedrigeren).
* **Wertaufholung (`zuschreibung_geschaeftswert_keine`, `zuschreibung_nein_keine`, `zuschreibung_offen_offen`, `zuschreibung_obergrenze`, `zuschreibung_ohne_werterhoehung`):**
  Beim Geschäfts(Firmen)wert gibt das Modell `keine` (keine Zuschreibungspflicht; § 208 Abs 2 sagt nur, dass Abs 1 dort nicht gilt, ein Verbot der Zuschreibung ist das nicht), was immer die Wertung zu den Gründen ist (feststehend schlägt offen); sonst `keine` bei `nein` und `offen` bei `offen` (Lesart: der Umkehrschluss ‚bestehen die Gründe fort, keine Pflicht‘ ist eine Lesart von Abs 1).
  Der Buchwert nach der Zuschreibung übersteigt die fortgeführten Kosten nie, wenn er sie vorher nicht überstieg. Beobachtung zum Modell: Liegt der beizulegende Wert nicht über dem Buchwert, antwortet das Modell `pflicht 0`
  (nicht `keine`); das ist dasselbe wirtschaftlich (Betrag null), aber ein anderer Konstruktor.
* **Ansatz von Vertriebskosten (§ 206 Abs 3; `vertriebskosten_ohne_kostenrechnung_nein`, `vertriebskosten_kurzer_auftrag_nein`, `vertriebskosten_dauer_mono`; `vertriebskosten_ja_gdw`, ausgewiesen):**
  `ja` (Ansatz möglich, Wahlrecht) genau dann, wenn alle vier Bedingungen des Modells feststehen (Lesart: „soweit“ als „wenn“ gelesen, die Aufzählung als abschließend; das Ausgangsmodul zählt die Bedingungen anders, Dauer, Ausnahmefall, Kostenrechnung, drohende Verluste); fehlt eine feststehend (keine verlässliche Kostenrechnung, Ausführung höchstens zwölf Monate), ist das Ergebnis `nein`, auch wenn die anderen Wertungen offen sind.
  Ein späteres Ende der Ausführung kann die Dauerbedingung nur erfüllen, nie beenden.
* **Festwert und Gruppenbewertung (§ 209; `festwert_ja_gdw`, `festwertAnpassung_none_gdw`, `festwertAnpassung_wert`, `gruppe_wertpapier_ja`, `gruppe_nein_gdw`):**
  Der Festwert ist im Modell genau dann zulässig, wenn alle vier Bedingungen `ja` sind (Lesart: die Aufzählung ist abschließend). Nach der Bestandsaufnahme ist der Festwert genau dann unbestimmt, wenn die Änderung offen ist und die Werte verschieden sind; sonst ist er der bisherige oder der neue Wert (das Modell setzt stets den ganzen neuen Wert; das „insoweit“ des Wortlauts, eine teilweise Anpassung, ist nicht modelliert).
  Lesart: die drei Gruppen des Abs 2 Satz 1 sind getrennte Möglichkeiten, Wertpapiere brauchen also keine Gleichartigkeit (Wortlautfrage ohne eigenen Rechtssatz). Für Wertpapiere ist die Gruppenbewertung zulässig, was immer die Wertungen zur Gleichartigkeit sind; `nein` genau dann, wenn keine der drei Gruppen in Betracht kommt (Gruppe 1 nur mit gleichartig und Finanzanlage-oder-Vorrat, Gruppe 3 nur mit beweglich).
* **Gewogener Durchschnitt (`durchschnitt_untergrenze`, `durchschnitt_obergrenze`, `durchschnitt_gleicher_preis`):** Menge mal Durchschnitt ist höchstens der Gesamtwert (auch für die leere Liste, dort ist der Durchschnitt die Ersatzzahl 0), und bei Gesamtmenge über null ist der Gesamtwert kleiner als Menge mal (Durchschnitt plus eins) (Hypothese `0 < gesamtMenge`, ebenso beim gleichen Preis):
  die Ganzzahldivision rundet im Modell nach unten, um weniger als eine Geldeinheit je Stück; bei gleichem Preis aller Zugänge ist der Durchschnitt dieser Preis. Die Rundung nach unten ist eine Lesart des Modells (der Text nennt keine Rundung).
* **Verbrauchsfolge (`endbestand_le_gesamtwert`, `endbestand_mono_menge`, `endbestand_gesamtbestand_fifo_lifo`, `fifo_lifo_fallende_preise`):** Der Endbestandswert übersteigt den Gesamtwert der Zugänge nie, wächst mit der Menge nicht
  fallend und ist bei Endbestand gleich der gesamten Menge für beide Folgen derselbe; zwischen beiden Folgen unterscheiden Preisbewegungen: bei steigenden Preisen bewertet FIFO höher (Beispiel im Ausgangsmodul), bei fallenden niedriger (`fifo_lifo_fallende_preise`, nur ein Zahlenbeispiel, kein Allsatz). Ein Endbestand über der Gesamtmenge wird nicht als unmögliche Eingabe abgefangen (das Modell bewertet dann den ganzen Bestand).

## Nicht modelliert

* Alles, was `UGB.UmlaufvermoegenWertansaetze` „Nicht modelliert“ nennt.
* Eine allgemeine Ordnung FIFO gegen LIFO bei monotonen Preisen (nur Beispiele); Schranken des gewogenen Durchschnitts durch kleinsten und größten Preis.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 206 bis 209 UGB (Allaussagen zu Niederstwert, Zuschreibung, Vertriebskosten, Festwert, Durchschnitt und Verbrauchsfolge) | `ansatz_nach_abschreibung`, `zuschreibung_obergrenze`, `vertriebskosten_ohne_kostenrechnung_nein`, `durchschnitt_untergrenze`, `endbestand_gesamtbestand_fifo_lifo`

namespace AustrianLawLean.UGB.UmlaufvermoegenWertansaetze

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-! ## § 206 und § 207: Niederstwert -/

/-- **Satz (ausgewiesen, folgt aus der Definition):** Der Ansatz nach Abschreibung liegt nie über den Kosten (§ 206 Abs 1). -/
theorem ansatz_le_kosten (kosten abschreibung : Nat) : ansatzUmlauf kosten abschreibung ≤ kosten := by
  unfold ansatzUmlauf; omega

/-- **Satz (Obergrenze Kosten):** Der Wert nach § 207 liegt nie über den Kosten (Lesart, siehe Kopf), für jeden Vergleichswert. (ausgewiesen: entfaltet die Definition). -/
theorem abschreibungswert_le_kosten (kosten : Nat) (m : Option Nat) (b : Nat) : umlaufAbschreibungswert kosten m b ≤ kosten := by
  unfold umlaufAbschreibungswert; cases m <;> simp <;> omega

/-- **Satz (Obergrenze Vergleichswert):** Der Wert nach § 207 liegt nie über dem maßgebenden Vergleichswert: dem Börsenkurs oder Marktpreis, wenn einer festzustellen ist, sonst dem beizulegenden Wert. (ausgewiesen: entfaltet die Definition). -/
theorem abschreibungswert_le_markt (kosten m b : Nat) :
    umlaufAbschreibungswert kosten (some m) b ≤ m ∧ umlaufAbschreibungswert kosten none b ≤ b := by
  unfold umlaufAbschreibungswert; simp; omega

/-- **Satz (nichts dazwischen):** Der Wert ist genau die Kosten oder der maßgebende Vergleichswert, kein dritter Betrag. (ausgewiesen: entfaltet die Definition). -/
theorem abschreibungswert_eq_kosten_oder_vergleichswert (kosten b : Nat) (m : Option Nat) :
    umlaufAbschreibungswert kosten m b = kosten ∨ umlaufAbschreibungswert kosten m b = m.getD b := by
  unfold umlaufAbschreibungswert; cases m <;> simp <;> omega

/-- **Satz (nicht fallend in den Kosten):** Höhere Kosten senken den Wert nie. -/
theorem abschreibungswert_mono_kosten (k k' : Nat) (m : Option Nat) (b : Nat) (h : k ≤ k') :
    umlaufAbschreibungswert k m b ≤ umlaufAbschreibungswert k' m b := by
  unfold umlaufAbschreibungswert; cases m <;> simp <;> omega

/-- **Satz (nicht fallend im beizulegenden Wert):** Ohne Börsenkurs oder Marktpreis senkt ein höherer beizulegender Wert den Wert nach § 207 Satz 2 nie. -/
theorem abschreibungswert_mono_beizulegend (k b b' : Nat) (h : b ≤ b') :
    umlaufAbschreibungswert k none b ≤ umlaufAbschreibungswert k none b' := by
  unfold umlaufAbschreibungswert; simp; omega

/-- **Satz (nicht fallend im Marktpreis):** Ein höherer Börsenkurs oder Marktpreis senkt den Wert nie. -/
theorem abschreibungswert_mono_markt (k m m' b : Nat) (h : m ≤ m') :
    umlaufAbschreibungswert k (some m) b ≤ umlaufAbschreibungswert k (some m') b := by
  unfold umlaufAbschreibungswert; simp; omega

/-- **Satz (§ 206 Abs 1 mit § 207):** Zieht man den Unterschiedsbetrag zwischen Kosten und Wert nach § 207 als Abschreibung ab, ergibt der Ansatz nach § 206 Abs 1 genau diesen Wert. -/
theorem ansatz_nach_abschreibung (kosten : Nat) (m : Option Nat) (b : Nat) :
    ansatzUmlauf kosten (kosten - umlaufAbschreibungswert kosten m b) = umlaufAbschreibungswert kosten m b := by
  have := abschreibungswert_le_kosten kosten m b
  unfold ansatzUmlauf; omega

/-- Beispiel: Kosten 1000, Marktpreis 800: Abschreibung 200, Ansatz 800; Marktpreis 1200: keine Abschreibung, Ansatz 1000; ohne Marktpreis, beizulegender Wert 700: Ansatz 700. -/
example :
    ansatzUmlauf 1000 (1000 - umlaufAbschreibungswert 1000 (some 800) 0) = 800 ∧
    ansatzUmlauf 1000 (1000 - umlaufAbschreibungswert 1000 (some 1200) 0) = 1000 ∧
    ansatzUmlauf 1000 (1000 - umlaufAbschreibungswert 1000 none 700) = 700 := by decide

/-! ## § 208: Wertaufholung -/

/-- **Satz (feststehend schlägt offen; ausgewiesen):** Beim Geschäfts(Firmen)wert gibt das Modell `keine` (keine Zuschreibungspflicht), gleich welche Wertung zu den Gründen vorliegt (auch `offen`). -/
theorem zuschreibung_geschaeftswert_keine (b k v : Nat) (w : Wertung) : zuschreibung b k v w true = .keine := by
  unfold zuschreibung; simp

/-- **Satz (ausgewiesen, Lesart):** Bestehen die Gründe der Abschreibung noch (`nein`), gibt das Modell keine Zuschreibung. -/
theorem zuschreibung_nein_keine (b k v : Nat) (g : Bool) : zuschreibung b k v .nein g = .keine := by
  unfold zuschreibung; cases g <;> simp

/-- **Satz:** Ist offen, ob die Gründe bestehen, ist die Zuschreibung (außer beim Geschäftswert) offen. -/
theorem zuschreibung_offen_offen (b k v : Nat) : zuschreibung b k v .offen false = .offen := by
  unfold zuschreibung; simp

/-- **Satz (Obergrenze der Zuschreibung):** Lag der Buchwert nicht über den fortgeführten Kosten, übersteigt der Buchwert nach der Zuschreibung diese Kosten nie, gleich wie hoch der beizulegende Wert ist
    (Lesart des Ausgangsmoduls: höchstens bis zu den fortgeführten Kosten). -/
theorem zuschreibung_obergrenze (b k v c : Nat) (g : Bool) (hb : b ≤ k) (h : zuschreibung b k v .ja g = .pflicht c) : b + c ≤ k := by
  unfold zuschreibung at h
  cases g <;> simp at h
  omega

/-- **Satz (auch der Betrag ist begrenzt durch die Werterhöhung):** Der Zuschreibungsbetrag übersteigt den Unterschied zwischen beizulegendem Wert und Buchwert nie. -/
theorem zuschreibung_hoechstens_werterhoehung (b k v c : Nat) (g : Bool) (h : zuschreibung b k v .ja g = .pflicht c) : c ≤ v - b := by
  unfold zuschreibung at h
  cases g <;> simp at h
  omega

/-- **Beobachtung zum Modell (ausgewiesen):** Liegt der beizulegende Wert nicht über dem Buchwert, ist die Zuschreibung bei feststehenden Gründen `pflicht 0`, nicht `keine`: Betrag null in beiden Fällen. -/
theorem zuschreibung_ohne_werterhoehung (b k v : Nat) (hv : v ≤ b) : zuschreibung b k v .ja false = .pflicht 0 := by
  unfold zuschreibung; simp; omega

/-- Beispiel: Buchwert 600, fortgeführte Kosten 1000, beizulegender Wert 1500: Zuschreibung 400, Buchwert danach 1000 (die Kosten); beizulegender Wert 500: Betrag null. -/
example : zuschreibung 600 1000 1500 .ja false = .pflicht 400 ∧ zuschreibung 600 1000 500 .ja false = .pflicht 0 := by decide

/-! ## § 206 Abs 3: Vertriebskosten im Auftragsfall -/

/-- **Satz (nur wenn alle vier):** `ja` genau dann, wenn die Ausführung über zwölf Monate dauert, der Ausnahmefall feststeht (`ja`), die Kostenrechnung verlässlich ist und feststeht, dass keine Verluste drohen. (ausgewiesen: entfaltet die Definition). -/
theorem vertriebskosten_ja_gdw (a : Auftrag) :
    vertriebskostenAnsetzbar a = .ja ↔
      (ueberZwoelfMonate a = true ∧ a.keinGetreuesBildOhneAnsatz = .ja ∧ a.verlaesslicheKostenrechnung = true ∧ a.verlusteDrohen = .nein) := by
  unfold vertriebskostenAnsetzbar
  rcases a with ⟨b, e, x, y, z⟩
  cases h : ueberZwoelfMonate ⟨b, e, x, y, z⟩ <;> cases x <;> cases y <;> cases z <;>
    simp [Wertung.und, Wertung.ofBool, Wertung.nicht]

/-- **Satz (feststehend schlägt offen):** Ohne verlässliche Kostenrechnung ist der Ansatz feststehend nicht möglich, auch wenn die anderen Wertungen offen sind. -/
theorem vertriebskosten_ohne_kostenrechnung_nein (a : Auftrag) (h : a.verlaesslicheKostenrechnung = false) : vertriebskostenAnsetzbar a = .nein := by
  unfold vertriebskostenAnsetzbar
  rcases a with ⟨b, e, x, y, z⟩
  simp only at h; subst h
  cases ueberZwoelfMonate ⟨b, e, x, false, z⟩ <;> cases x <;> cases z <;> simp [Wertung.und, Wertung.ofBool, Wertung.nicht]

/-- **Satz (feststehend schlägt offen):** Dauert die Ausführung höchstens zwölf Monate, ist der Ansatz feststehend nicht möglich, auch wenn die anderen Wertungen offen sind. -/
theorem vertriebskosten_kurzer_auftrag_nein (a : Auftrag) (h : ueberZwoelfMonate a = false) : vertriebskostenAnsetzbar a = .nein := by
  unfold vertriebskostenAnsetzbar
  rw [h]
  simp [Wertung.und, Wertung.ofBool]

/-- **Satz (Dauer nicht fallend):** Verschiebt man das Ende der Ausführung nach hinten, bleibt die Dauer über zwölf Monaten erhalten (gemessen in fortlaufenden Tagen). -/
theorem vertriebskosten_dauer_mono (a : Auftrag) (e' : Datum) (h : a.ende.toTag ≤ e'.toTag) (hu : ueberZwoelfMonate a = true) :
    ueberZwoelfMonate { a with ende := e' } = true := by
  unfold ueberZwoelfMonate at hu ⊢
  simp at hu ⊢; omega

/-- Beispiel: Der Beispielauftrag (1. 3. 2027 bis 1. 3. 2028) bleibt mit Ende 15. 3. 2028 über zwölf Monate. (Lesart des Ausgangsmoduls: Der Beginntag zählt mit.) -/
example : ueberZwoelfMonate { beispielAuftrag with ende := ⟨2028, 3, 15⟩ } = true :=
  vertriebskosten_dauer_mono beispielAuftrag ⟨2028, 3, 15⟩ (by decide +kernel) (by decide +kernel)

/-! ## § 209: Festwert und Gruppenbewertung -/

/-- **Satz (alle vier Bedingungen):** Der Festwert ist genau dann zulässig (`ja`), wenn die beiden Tatsachen gelten und beide Wertungen `ja` sind. (ausgewiesen: entfaltet die Definition). -/
theorem festwert_ja_gdw (s r : Bool) (g b : Wertung) :
    festwertZulaessig s r g b = .ja ↔ (s = true ∧ r = true ∧ g = .ja ∧ b = .ja) := by
  cases s <;> cases r <;> cases g <;> cases b <;> simp [festwertZulaessig, Wertung.und, Wertung.ofBool]

/-- **Satz (unbestimmt nur bei offenem Unterschied):** Der Festwert nach der Bestandsaufnahme ist genau dann unbestimmt (`none`), wenn die wesentliche Änderung offen ist und alter und neuer Wert verschieden sind. (ausgewiesen: entfaltet die Definition). -/
theorem festwertAnpassung_none_gdw (bisher neu : Nat) (w : Wertung) :
    festwertNachBestandsaufnahme bisher neu w = none ↔ (w = .offen ∧ bisher ≠ neu) := by
  cases w <;> simp [festwertNachBestandsaufnahme]

/-- **Satz (kein dritter Wert):** Ist der Festwert bestimmt, ist er der bisherige oder der neue Wert. -/
theorem festwertAnpassung_wert (bisher neu : Nat) (w : Wertung) (x : Nat) (h : festwertNachBestandsaufnahme bisher neu w = some x) :
    x = bisher ∨ x = neu := by
  cases w <;> simp [festwertNachBestandsaufnahme] at h
  · right; exact h.symm
  · left; exact h.symm
  · left; exact h.2.symm

/-- **Satz (feststehend schlägt offen):** Lesart: die drei Gruppen des Abs 2 Satz 1 sind getrennte Möglichkeiten, Wertpapiere brauchen also keine Gleichartigkeit (Wortlautfrage ohne eigenen Rechtssatz). Für Wertpapiere ist die Gruppenbewertung zulässig, was immer die Wertungen zu Gleichartigkeit und Gleichwertigkeit sind und gleich ob Finanzanlage oder beweglich. -/
theorem gruppe_wertpapier_ja (gleichartig gleichwertig : Wertung) (f bw : Bool) :
    gruppenbewertungZulaessig gleichartig gleichwertig f true bw = .ja := by
  cases gleichartig <;> cases gleichwertig <;> cases f <;> cases bw <;> decide

/-- **Satz (genau wenn keine Gruppe in Betracht kommt):** `nein` genau dann, wenn kein Wertpapier vorliegt, Gruppe 1 ausscheidet (weder Finanzanlage noch Vorrat, oder nicht gleichartig) und Gruppe 3 ausscheidet
    (nicht beweglich, oder weder gleichartig noch gleichwertig). -/
theorem gruppe_nein_gdw (gleichartig gleichwertig : Wertung) (f w bw : Bool) :
    gruppenbewertungZulaessig gleichartig gleichwertig f w bw = .nein ↔
      (w = false ∧ (f = false ∨ gleichartig = .nein) ∧ (bw = false ∨ (gleichartig = .nein ∧ gleichwertig = .nein))) := by
  cases gleichartig <;> cases gleichwertig <;> cases f <;> cases w <;> cases bw <;>
    simp [gruppenbewertungZulaessig, Wertung.und, Wertung.oder, Wertung.ofBool]

/-- Beispiel: Wertpapier, sonst nichts bekannt (alles offen): `ja`; eine bewegliche, weder gleichartige noch gleichwertige Sache: `nein`. -/
example : gruppenbewertungZulaessig .offen .offen false true false = .ja ∧ gruppenbewertungZulaessig .nein .nein false false true = .nein := by decide

/-! ## § 209 Abs 2: gewogener Durchschnitt und Verbrauchsfolge -/

/-- Summe der Werte (Menge mal Preis) der Zugänge. -/
def gesamtWert (zugaenge : List (Nat × Nat)) : Nat := (zugaenge.map fun z => z.1 * z.2).sum

/-- Summe der Mengen der Zugänge. -/
def gesamtMenge (zugaenge : List (Nat × Nat)) : Nat := (zugaenge.map fun z => z.1).sum

/-- Hilfssatz (ausgewiesen): Eine Summenfaltung ist der Anfangswert plus die Summe der Bildliste. -/
theorem foldl_add_summe (g : Nat × Nat → Nat) (l : List (Nat × Nat)) (a : Nat) :
    l.foldl (fun s z => s + g z) a = a + (l.map g).sum := by
  induction l generalizing a with
  | nil => simp
  | cons x xs ih => simp [ih]; omega

/-- **Satz (ausgewiesen):** Der gewogene Durchschnitt ist die Ganzzahldivision von Gesamtwert durch Gesamtmenge. -/
theorem gewogenerDurchschnitt_eq (z : List (Nat × Nat)) : gewogenerDurchschnitt z = gesamtWert z / gesamtMenge z := by
  unfold gewogenerDurchschnitt gesamtWert gesamtMenge
  rw [foldl_add_summe (fun z => z.1 * z.2), foldl_add_summe (fun z => z.1)]
  simp

/-- **Satz (Untergrenze des Gesamtwerts):** Menge mal Durchschnitt übersteigt den Gesamtwert nie (die Division rundet nach unten; Lesart des Modells). -/
theorem durchschnitt_untergrenze (z : List (Nat × Nat)) : gesamtMenge z * gewogenerDurchschnitt z ≤ gesamtWert z := by
  rw [gewogenerDurchschnitt_eq, Nat.mul_comm]; exact Nat.div_mul_le_self _ _

/-- **Satz (Obergrenze des Gesamtwerts):** Bei Gesamtmenge über null ist der Gesamtwert kleiner als Menge mal (Durchschnitt plus eins): Der Durchschnitt ist um weniger als eine Geldeinheit je Stück zu niedrig. -/
theorem durchschnitt_obergrenze (z : List (Nat × Nat)) (h : 0 < gesamtMenge z) : gesamtWert z < gesamtMenge z * (gewogenerDurchschnitt z + 1) := by
  rw [gewogenerDurchschnitt_eq]
  exact Nat.lt_mul_div_succ _ h

/-- Hilfssatz: Bei gleichem Preis `p` aller Zugänge ist der Gesamtwert Gesamtmenge mal `p`. -/
theorem gesamtWert_gleicher_preis (z : List (Nat × Nat)) (p : Nat) (h : ∀ x ∈ z, x.2 = p) : gesamtWert z = gesamtMenge z * p := by
  unfold gesamtWert gesamtMenge
  induction z with
  | nil => simp
  | cons x xs ih =>
    have hx := h x (by simp)
    have ih' := ih (fun y hy => h y (by simp [hy]))
    simp only [List.map_cons, List.sum_cons]
    rw [ih', hx, Nat.add_mul]

/-- **Satz (gleicher Preis):** Haben alle Zugänge denselben Preis `p` und ist die Gesamtmenge über null, ist der Durchschnitt `p`. -/
theorem durchschnitt_gleicher_preis (z : List (Nat × Nat)) (p : Nat) (h : ∀ x ∈ z, x.2 = p) (hm : 0 < gesamtMenge z) : gewogenerDurchschnitt z = p := by
  rw [gewogenerDurchschnitt_eq, gesamtWert_gleicher_preis z p h]
  exact Nat.mul_div_cancel_left p hm

/-- Beispiel: 10 Stück zu 100 und 30 Stück zu 200: Menge 40, Gesamtwert 7000, Durchschnitt 175, genau; 2 Stück zu 5 und 2 zu 8 haben Durchschnitt 6 bei Gesamtwert 26 (6 mal 4 = 24 ≤ 26 < 28). -/
example : gesamtMenge [(10, 100), (30, 200)] * gewogenerDurchschnitt [(10, 100), (30, 200)] = gesamtWert [(10, 100), (30, 200)] ∧
    gewogenerDurchschnitt [(2, 5), (2, 8)] = 6 ∧ gesamtWert [(2, 5), (2, 8)] = 26 := by decide

/-- **Satz (Obergrenze Gesamtwert):** Der Wert des Endbestands übersteigt den Wert aller Zugänge nie. -/
theorem endbestand_le_gesamtwert (z : List (Nat × Nat)) (m : Nat) : wertErsterEinheiten z m ≤ gesamtWert z := by
  unfold gesamtWert
  induction z generalizing m with
  | nil => simp [wertErsterEinheiten]
  | cons x xs ih =>
    obtain ⟨q, p⟩ := x
    simp only [wertErsterEinheiten, List.map_cons, List.sum_cons]
    have h1 : min q m * p ≤ q * p := Nat.mul_le_mul_right _ (Nat.min_le_left _ _)
    have h2 := ih (m - min q m)
    omega

/-- **Satz (nicht fallend in der Menge):** Ein größerer Endbestand hat nie einen kleineren Wert. -/
theorem endbestand_mono_menge (z : List (Nat × Nat)) (m m' : Nat) (h : m ≤ m') : wertErsterEinheiten z m ≤ wertErsterEinheiten z m' := by
  induction z generalizing m m' with
  | nil => simp [wertErsterEinheiten]
  | cons x xs ih =>
    obtain ⟨q, p⟩ := x
    simp only [wertErsterEinheiten]
    have h1 : min q m * p ≤ min q m' * p := Nat.mul_le_mul_right _ (by omega)
    have h2 := ih (m - min q m) (m' - min q m') (by omega)
    omega

/-- **Satz (ganzer Bestand):** Ist der Endbestand mindestens die gesamte Menge, ist sein Wert der Gesamtwert aller Zugänge. -/
theorem endbestand_ganz (z : List (Nat × Nat)) (m : Nat) (h : gesamtMenge z ≤ m) : wertErsterEinheiten z m = gesamtWert z := by
  unfold gesamtMenge at h
  unfold gesamtWert
  induction z generalizing m with
  | nil => simp [wertErsterEinheiten]
  | cons x xs ih =>
    obtain ⟨q, p⟩ := x
    simp only [List.map_cons, List.sum_cons] at h ⊢
    have hq : min q m = q := by omega
    simp only [wertErsterEinheiten, hq]
    rw [ih (m - q) (by omega)]

/-- **Satz (Gesamtbestand: beide Folgen gleich):** Ist der Endbestand die gesamte Menge (oder mehr), bewerten FIFO und LIFO ihn gleich, nämlich mit dem Gesamtwert aller Zugänge. -/
theorem endbestand_gesamtbestand_fifo_lifo (z : List (Nat × Nat)) (m : Nat) (h : gesamtMenge z ≤ m) :
    endbestandWert .fifo z m = endbestandWert .lifo z m := by
  have hr : gesamtMenge z.reverse = gesamtMenge z := by simp [gesamtMenge, List.map_reverse, List.sum_reverse]
  have hw : gesamtWert z.reverse = gesamtWert z := by simp [gesamtWert, List.map_reverse, List.sum_reverse]
  simp only [endbestandWert]
  rw [endbestand_ganz _ _ (by rw [hr]; exact h), endbestand_ganz _ _ h, hw]

/-- Beispiel: 10 Stück zu 100 und 30 Stück zu 200: Bei 40 Stück Endbestand 7000 nach beiden Folgen, bei 41 Stück ebenso. -/
example : endbestandWert .fifo [(10, 100), (30, 200)] 41 = 7000 ∧ endbestandWert .lifo [(10, 100), (30, 200)] 41 = 7000 :=
  ⟨by rw [endbestand_gesamtbestand_fifo_lifo _ 41 (by decide)]; decide, by decide⟩

/-- **Beispiel (Gegenstück bei fallenden Preisen, kein Allsatz):** Fallen die Preise (erst 200, dann 100), bewertet FIFO einen Endbestand von 15 Stück niedriger als LIFO: 10 mal 100 plus 5 mal 200 gegen 15 mal 200 (Beispiel, kein Allsatz). -/
theorem fifo_lifo_fallende_preise :
    endbestandWert .fifo [(30, 200), (10, 100)] 15 = 2000 ∧ endbestandWert .lifo [(30, 200), (10, 100)] 15 = 3000 ∧
    endbestandWert .fifo [(30, 200), (10, 100)] 15 < endbestandWert .lifo [(30, 200), (10, 100)] 15 := by decide

end AustrianLawLean.UGB.UmlaufvermoegenWertansaetze
