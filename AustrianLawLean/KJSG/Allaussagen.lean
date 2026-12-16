import AustrianLawLean.KJSG.Querschnitt

/-!
# Kärntner Jugendschutzgesetz – K-JSG: Allaussagen (Alter, Ausgehzeiten, Stoffverbote, Aufsicht)

Ergänzt `KJSG.Querschnitt`, das die Regeln nur an einzelnen Werten prüft (`decide`) und einen
Allsatz (`ab_16_keine_ausgehzeit`) enthält. Hier stehen Aussagen für alle Alter, alle Uhrzeiten und
alle Stoffe. Keine Definition des Querschnitts wird geändert.

Fassung und Dokumentnummern wie in `KJSG.Querschnitt` (RIS, geltende Fassung am 3. Dezember 2026;
§ 8: LKT40008519, § 12: LKT40012420; der Wortlaut von § 4 steht dort).

§ 8 Abs 1 und 2 K-JSG: „(1) Der Aufenthalt an allgemein zugänglichen Orten, in Gastgewerbebetrieben,
Buschenschanken oder Vereinslokalen und der Besuch von öffentlichen Veranstaltungen sind
a) für Kinder in der Zeit von 23.00 Uhr bis 5.00 Uhr,
b) für Jugendliche bis zum vollendeten 16. Lebensjahr in der Zeit von 1.00 Uhr bis 5.00 Uhr
ohne Begleitung einer Aufsichtsperson verboten.
(2) Abs. 1 gilt nicht, wenn der Aufenthalt an allgemein zugänglichen Orten aus einem triftigen Grund
erforderlich ist.“

§ 12 Abs 1 K-JSG: „(1) Kindern und Jugendlichen bis zum vollendeten 16. Lebensjahr ist der Erwerb,
Besitz und Konsum von alkoholischen Getränken verboten.“

§ 12 Abs 2 K-JSG (Auszug): „Jedenfalls dürfen Jugendliche ab dem vollendeten 16. Lebensjahr
alkoholische Getränke nur bis zu einer Menge konsumieren, dass der Alkoholgehalt des Blutes weniger
als 0,5 g/l (0,5 Promille) oder der Alkoholgehalt der Atemluft weniger als 0,25 mg/l beträgt.“

§ 12 Abs 4 K-JSG (Auszug): „Dies gilt nicht, soweit dies über ärztliche Anordnung zu Heilzwecken
erfolgt.“

Quelle: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Befunde

Alle Befunde gelten für die Grundregeln des Querschnitts (Alter, Stoffart, Uhrzeit, Begleitung,
triftiger Grund), nicht für das ganze Gesetz.

* **Mit dem Alter wird nichts strenger (Lesart des Modells, gilt für jedes Alter):** Was einem
  älteren jungen Menschen verboten ist, ist es auch jedem jüngeren (`stoffVerboten_alter_antiton`,
  `abgabeVerboten_alter_antiton`); ein ausgehverbotener Aufenthalt bleibt es, wenn man ihn bei
  gleichen Umständen jünger denkt (`aufenthaltErlaubt_alter_monoton`). Bei den Stoffverboten folgt das
  aus dem Wortlaut der Altersgrenzen (§ 12 Abs 1 bis 3), bei den Ausgehzeiten aus der Schachtelung der
  Zeiträume (§ 8 Abs 1 lit a und b).
* **Die Abgabe folgt dem Konsumverbot ohne Heilzweck (Modellaussage über zwei Hilfsdefinitionen):** Das
  Modell verbietet die Abgabe (§ 12 Abs 5) genau dann, wenn `stoffVerboten` dem jungen Menschen ohne
  ärztliche Anordnung die Handlung verbietet (`abgabeVerboten_gdw_stoffVerboten`; gleiche Lücke bei der
  Promillegrenze, s. u.). Der Satz zeigt nur, dass die beiden Definitionen übereinstimmen. Der Wortlaut von Abs 5 knüpft an „nach dieser Bestimmung“
  verbotene Waren an; ob die Abgabe aufgrund ärztlicher Anordnung (etwa durch eine Apotheke)
  verboten bleibt, sagt er nicht: Das Modell lässt sie verboten (Lesart,
  `heilzweck_nur_rauschmittel`). In `stoffVerboten` sind Ort und Handlung ohne Einfluss, weil § 12 keine
  Ortsbeschränkung nennt (`stoffVerboten_ort_handlung_egal`); die Promillegrenze des Abs 2 Satz 2 trifft
  nur den Konsum und steht außerhalb dieser Funktion.
* **Die Promillegrenze fehlt in `stoffVerboten` (Grenze des Modells):** Für 16- und 17-Jährige ist
  Bier und Wein nach § 12 Abs 1 nicht verboten (`bierWein_verbot_gdw_unter_16`); die Grenze von
  0,5 Promille aus Abs 2 Satz 2 steht nur in `bierWeinKonsumMitPromilleErlaubt`. Wer nur
  `stoffVerboten` (oder darauf aufbauend `Jugendschutz.darf`) liest, erhält für einen 16-Jährigen mit
  0,5 Promille „nicht verboten“, obwohl Abs 2 Satz 2 es verbietet (`promille_luecke_stoffVerboten`).
  Eine Frage nach Kärnten muss deshalb beide Funktionen kennen.
* **Grenzminuten (Lesart, nicht Wortlaut):** Das Modell lässt für Kinder 23:00 Uhr und 5:00 Uhr
  sowie für 14- und 15-Jährige 1:00 Uhr und 5:00 Uhr als erlaubte Zeit zu (`Uhrzeit.zwischen`
  schließt beide Grenzen ein, siehe `Grundlagen.Uhrzeit`). Der Wortlaut verbietet den Aufenthalt „von
  23.00 Uhr bis 5.00 Uhr“; nach seinem Sinn wäre 23:00 Uhr bereits verboten. Die Sätze
  `grenzminuten_lesart_kind` und `grenzminuten_lesart_jugendlich` zeigen genau, welche Minuten im Modell
  erlaubt sind, und kennzeichnen sie als Lesart. Ob 5:00 Uhr bereits wieder erlaubt ist, entscheidet
  der Wortlaut ebenfalls nicht („bis 5.00 Uhr“).
* **Triftiger Grund (§ 8 Abs 2, Lesart):** Das Modell lässt ihn an einem allgemein zugänglichen Ort wirken,
  der keine öffentliche Veranstaltung ist, und bei einer Veranstaltung nicht (Abs 2 nennt nur „allgemein
  zugänglichen Orten“; bei einem Straßenfest, das beide Merkmale hat, ist das Modell strenger als der Wortlaut, denn dort ist es auch ein allgemein zugänglicher Ort: Lesart). Gastgewerbebetriebe,
  Buschenschanken und Vereinslokale (Abs 1) bildet das Modell über `allgemeinZugaenglich` ab; ein nicht
  öffentlich zugängliches Vereinslokal wäre im Modell „immer erlaubt“ (Grenze des Modells) (`grund_wirkungslos_bei_veranstaltung`,
  `grund_hilft_am_oeffentlichen_ort`).

## Nicht modelliert

* § 4 Abs 2: Dass die Aufsichtsperson minderjährig sein muss und ein noch nicht schulpflichtiges Kind
  nur von schulpflichtigen Aufsichtspersonen beaufsichtigt werden darf; das Modell kennt nur den
  Zwei-Jahres-Abstand (`ausnahmeAufsichtFuerKind`). Die „scharfe Grenze“ gilt daher nur für diese Funktion.
* Alles, was `KJSG.Querschnitt` nicht modelliert (Verheiratete und Präsenzdiener nach § 3 Abs 1,
  jugendgefährdende Betriebe § 8 Abs 3 bis 5, Strafen §§ 16, 17, Atemluftgrenze).
* Rechtsprechung: keine eigene. Zum K-JSG wurde in dieser Datei keine Entscheidung gesucht; die
  Sätze folgen dem Wortlaut und den Lesarten des Querschnitts.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 4, 8, 12 K-JSG (Allaussagen) | `stoffVerboten_alter_antiton`, `aufenthaltErlaubt_alter_monoton`, `promille_luecke_stoffVerboten`

namespace AustrianLawLean.KJSG

open Grundlagen

/-! ### § 12: Stoffverbote für alle Alter -/

/-- **Altersgrenze im Stoffverbot (§ 12 Abs 1 bis 4), für jedes Alter:** Ist einem älteren jungen
    Menschen eine Handlung mit einem Stoff verboten, dann auch jedem jüngeren. -/
theorem stoffVerboten_alter_antiton (a b : Nat) (hab : a ≤ b) (s : Stoff) (h : Handlung) (o : Ort)
    (m : Bool) (hb : stoffVerboten b s h o m = true) : stoffVerboten a s h o m = true := by
  cases s <;> simp [stoffVerboten, jung] at hb ⊢
  all_goals first | omega | (obtain ⟨h1, h2⟩ := hb; exact ⟨by omega, h2⟩)

/-- Dasselbe für das Abgabeverbot (§ 12 Abs 5). -/
theorem abgabeVerboten_alter_antiton (a b : Nat) (hab : a ≤ b) (s : Stoff) (o : Ort)
    (hb : abgabeVerboten b s o = true) : abgabeVerboten a s o = true := by
  cases s <;> simp [abgabeVerboten, jung] at hb ⊢ <;> omega

/-- Ab 18 Jahren ist in diesen beiden Funktionen nichts mehr verboten (§ 3 Abs 1: Erwachsene sind keine
    Jugendlichen; die Weitergabe nach Abs 3 ist nicht modelliert), und zwar für jeden Stoff, jede Handlung, jeden Ort und mit oder ohne ärztliche Anordnung. -/
theorem erwachsen_nichts_verboten (alter : Nat) (h18 : 18 ≤ alter) (s : Stoff) (h : Handlung)
    (o : Ort) (m : Bool) :
    stoffVerboten alter s h o m = false ∧ abgabeVerboten alter s o = false := by
  have : ¬ alter < 18 := by omega
  cases s <;> simp [stoffVerboten, abgabeVerboten, jung, this]

/-- **Keine Ortsbeschränkung, keine Handlungsunterscheidung (§ 12), für alle Orte und Handlungen:**
    In `stoffVerboten` hängt das Verbot von Alter, Stoff und ärztlicher Anordnung ab, von nichts sonst
    (die Promillegrenze nur für den Konsum steht außerhalb). Das verallgemeinert
    `privat_auch_verboten` (dort nur der private Raum). -/
theorem stoffVerboten_ort_handlung_egal (alter : Nat) (s : Stoff) (h h' : Handlung) (o o' : Ort)
    (m : Bool) : stoffVerboten alter s h o m = stoffVerboten alter s h' o' m := by
  simp [stoffVerboten]

/-- Dasselbe für die Abgabe: Der Ort ist ohne Einfluss. -/
theorem abgabeVerboten_ort_egal (alter : Nat) (s : Stoff) (o o' : Ort) :
    abgabeVerboten alter s o = abgabeVerboten alter s o' := by
  simp [abgabeVerboten]

/-- **Abgabeverbot gleich Konsumverbot ohne Heilzweck (Modellaussage, § 12 Abs 4 und 5):** Für jedes
    Alter, jeden Stoff und jeden Ort verbietet das Modell die Abgabe genau dann, wenn es dem jungen
    Menschen ohne ärztliche Anordnung die Handlung verbietet. -/
theorem abgabeVerboten_gdw_stoffVerboten (alter : Nat) (s : Stoff) (h : Handlung) (o : Ort) :
    abgabeVerboten alter s o = stoffVerboten alter s h o false := by
  cases s <;> simp [abgabeVerboten, stoffVerboten]

/-- Bei ärztlicher Anordnung zu Heilzwecken (§ 12 Abs 4 Satz 2) entfällt nur das Verbot für
    Rauschmittel. Die Abgabe bleibt im Modell verboten: Lesart, Abs 5 hat keine ausdrückliche
    Heilzweck-Ausnahme; ob die Abgabe auf ärztliche Anordnung trotz Abs 4 Satz 2 verboten bleibt,
    sagt der Wortlaut nicht (der zweite Teil des Satzes entfaltet nur die Definition `abgabeVerboten`). Für alle Alter unter 18 und alle Orte. -/
theorem heilzweck_nur_rauschmittel (alter : Nat) (hj : alter < 18) (s : Stoff) (h : Handlung) (o : Ort) :
    stoffVerboten alter s h o true = (if s = .rauschmittel then false else stoffVerboten alter s h o false) ∧
    (s = .rauschmittel → abgabeVerboten alter s o = true) := by
  have : jung alter = true := by simp [jung, hj]
  cases s <;> simp [stoffVerboten, abgabeVerboten, this]

/-- **Bier und Wein (§ 12 Abs 1), scharfe Grenze für jedes Alter:** Verboten genau bis zum vollendeten
    16. Lebensjahr, also genau für Alter 0 bis 15. -/
theorem bierWein_verbot_gdw_unter_16 (alter : Nat) (h : Handlung) (o : Ort) (m : Bool) :
    stoffVerboten alter .bierWein h o m = true ↔ alter < 16 := by
  simp [stoffVerboten, jung]
  omega

/-- **Spirituosen und Tabak (§ 12 Abs 2 Satz 1, Abs 3), scharfe Grenze für jedes Alter:** Verboten
    genau bis zur Volljährigkeit, für alle Alter 0 bis 17. -/
theorem spirituose_nikotin_verbot_gdw_unter_18 (alter : Nat) (h : Handlung) (o : Ort) (m : Bool)
    (s : Stoff) (hs : s = .spirituose ∨ s = .nikotin) :
    stoffVerboten alter s h o m = true ↔ alter < 18 := by
  rcases hs with rfl | rfl <;> simp [stoffVerboten, jung]

/-- Beispiele für die scharfen Grenzen: 15 gegen 16 bei Bier und Wein, 17 gegen 18 bei Spirituosen. -/
example :
    stoffVerboten 15 .bierWein .besitzen Ort.privat false = true ∧
    stoffVerboten 16 .bierWein .besitzen Ort.privat false = false ∧
    stoffVerboten 17 .spirituose .konsumieren Ort.privat false = true ∧
    stoffVerboten 18 .spirituose .konsumieren Ort.privat false = false := by decide

/-! ### § 12 Abs 2 Satz 2: die Promillegrenze und die Grenze des Modells -/

/-- Bier und Wein mit Promillegrenze (Lesart: Blutalkohol in Zehntelpromille, Grenze „weniger als
    0,5 g/l“): Bis 15 Jahre nie erlaubt, ab 18 immer, dazwischen genau unter 0,5 Promille. Für jedes
    Alter und jeden Blutalkoholwert. -/
theorem promille_gdw (alter bak : Nat) :
    bierWeinKonsumMitPromilleErlaubt alter bak = true ↔
      (18 ≤ alter ∨ (16 ≤ alter ∧ bak < 5)) := by
  simp [bierWeinKonsumMitPromilleErlaubt]

/-- Je mehr Alkohol im Blut, desto weniger ist erlaubt (für alle Alter und Werte). -/
theorem promille_antiton_bak (alter b1 b2 : Nat) (h : b1 ≤ b2)
    (he : bierWeinKonsumMitPromilleErlaubt alter b2 = true) :
    bierWeinKonsumMitPromilleErlaubt alter b1 = true := by
  simp [bierWeinKonsumMitPromilleErlaubt] at he ⊢
  omega

/-- Je älter, desto eher erlaubt (für alle Alter und Werte). -/
theorem promille_monoton_alter (a1 a2 bak : Nat) (h : a1 ≤ a2)
    (he : bierWeinKonsumMitPromilleErlaubt a1 bak = true) :
    bierWeinKonsumMitPromilleErlaubt a2 bak = true := by
  simp [bierWeinKonsumMitPromilleErlaubt] at he ⊢
  omega

/-- **Grenze des Modells (Gegenbeispiel):** Ein 16-Jähriger mit 0,5 Promille (5 Zehntelpromille)
    nimmt Bier: `stoffVerboten` meldet „nicht verboten“ (§ 12 Abs 1 verbietet nur bis 16), die
    Promillegrenze des Abs 2 Satz 2 verbietet es. Die beiden Funktionen zusammen ergeben die Antwort;
    `stoffVerboten` allein ist für 16- und 17-Jährige bei Bier und Wein nicht das ganze § 12. -/
theorem promille_luecke_stoffVerboten :
    stoffVerboten 16 .bierWein .konsumieren Ort.privat false = false ∧
    bierWeinKonsumMitPromilleErlaubt 16 5 = false := by
  decide

/-! ### § 8: Ausgehzeiten für alle Alter und Uhrzeiten -/

/-- Die erlaubte Zeit in Minuten seit Mitternacht (§ 8 Abs 1): Kinder 5:00 bis 23:00 Uhr (300 bis
    1380), 14- und 15-Jährige ab 5:00 Uhr oder bis 1:00 Uhr (≥ 300 oder ≤ 60), ab 16 jede Zeit.
    Beide Grenzen eingeschlossen (Lesart, siehe `Grundlagen.Uhrzeit`). Beschreibt `erlaubteZeit` für
    jedes Alter und jede Uhrzeit; Hilfssatz für die Monotonie (ausgewiesen). -/
theorem erlaubteZeit_gdw (a : Nat) (t : Uhrzeit) : erlaubteZeit a t = true ↔
    ((a < 14 ∧ 300 ≤ t.minute ∧ t.minute ≤ 1380) ∨
     (14 ≤ a ∧ a < 16 ∧ (300 ≤ t.minute ∨ t.minute ≤ 60)) ∨ 16 ≤ a) := by
  have e1 : (Uhrzeit.um 5 0).minute = 300 := rfl
  have e2 : (Uhrzeit.um 23 0).minute = 1380 := rfl
  have e3 : (Uhrzeit.um 1 0).minute = 60 := rfl
  by_cases h14 : a < 14
  · simp [erlaubteZeit, Uhrzeit.zwischen, e1, e2, h14]
    omega
  · by_cases h16 : a < 16
    · simp [erlaubteZeit, Uhrzeit.zwischen, e1, e3, h14, h16]
      omega
    · simp [erlaubteZeit, h16]
      omega

/-- **Mit dem Alter wird die erlaubte Zeit nicht kürzer, für alle Alter und Uhrzeiten (§ 8 Abs 1,
    Schachtelung der Zeiträume lit a in lit b):** Ist ein Zeitpunkt für das Alter `a` erlaubt, dann auch
    für jedes Alter `b ≥ a`. -/
theorem erlaubteZeit_alter_monoton (t : Uhrzeit) (a b : Nat) (hab : a ≤ b)
    (h : erlaubteZeit a t = true) : erlaubteZeit b t = true := by
  have h1 := t.gueltig
  rw [erlaubteZeit_gdw] at h ⊢
  omega

/-- Aufspaltung von `aufenthaltErlaubt` (§ 8 Abs 1 und 2): erlaubt, wenn der Ort nicht erfasst ist,
    die Zeit erlaubt ist, eine Aufsichtsperson dabei ist oder ein triftiger Grund an einem allgemein
    zugänglichen Ort, der keine Veranstaltung ist, vorliegt. Hilfssatz (ausgewiesen). -/
theorem aufenthaltErlaubt_gdw (x : Aufenthalt) : aufenthaltErlaubt x = true ↔
    (¬ (x.ort.allgemeinZugaenglich = true ∨ x.ort.oeffentlicheVeranstaltung = true) ∨
      erlaubteZeit x.alter x.zeit = true ∨
      (match x.begleitung with | some b => istAufsichtsperson b | none => false) = true ∨
      (x.ort.allgemeinZugaenglich = true ∧ x.ort.oeffentlicheVeranstaltung = false ∧
        x.rechtfertigenderGrund = true)) := by
  unfold aufenthaltErlaubt
  cases x.ort.allgemeinZugaenglich <;> cases x.ort.oeffentlicheVeranstaltung <;>
    cases x.rechtfertigenderGrund <;> simp <;> try exact Iff.rfl

/-- **Der Aufenthalt wird mit dem Alter nicht strenger beurteilt (§ 8 Abs 1 und 2), für alle
    Aufenthalte:** Ist der Aufenthalt bei gleichen Umständen (Ort, Uhrzeit, Begleitung, Grund) für das
    Alter `x.alter` erlaubt, dann auch für jedes Alter `b ≥ x.alter`. -/
theorem aufenthaltErlaubt_alter_monoton (x : Aufenthalt) (b : Nat) (hab : x.alter ≤ b)
    (h : aufenthaltErlaubt x = true) : aufenthaltErlaubt { x with alter := b } = true := by
  rw [aufenthaltErlaubt_gdw] at h ⊢
  rcases h with h | h | h | h
  · exact Or.inl h
  · exact Or.inr (Or.inl (erlaubteZeit_alter_monoton x.zeit x.alter b hab h))
  · exact Or.inr (Or.inr (Or.inl h))
  · exact Or.inr (Or.inr (Or.inr h))

/-- Ein Aufenthalt an einem Ort, der weder allgemein zugänglich noch eine öffentliche Veranstaltung
    ist (etwa zu Hause), ist für jedes Alter, jede Uhrzeit, mit und ohne Begleitung erlaubt (§ 8
    Abs 1 erfasst nur die genannten Orte). -/
theorem privat_aufenthalt_immer_erlaubt (x : Aufenthalt) (h1 : x.ort.allgemeinZugaenglich = false)
    (h2 : x.ort.oeffentlicheVeranstaltung = false) : aufenthaltErlaubt x = true := by
  simp [aufenthaltErlaubt, h1, h2]

/-- **Triftiger Grund (§ 8 Abs 2) bei einer öffentlichen Veranstaltung wirkungslos (Lesart zu „an
    allgemein zugänglichen Orten“; die Orte „allgemein zugänglich“ und „Veranstaltung“ trennt das Modell):** Ob ein Grund vorliegt, ändert nichts, für jeden Aufenthalt an einer
    öffentlichen Veranstaltung. -/
theorem grund_wirkungslos_bei_veranstaltung (x : Aufenthalt) (g : Bool)
    (hv : x.ort.oeffentlicheVeranstaltung = true) :
    aufenthaltErlaubt { x with rechtfertigenderGrund := g } =
      aufenthaltErlaubt { x with rechtfertigenderGrund := false } := by
  simp [aufenthaltErlaubt, hv]

/-- Der triftige Grund macht einen Aufenthalt an einem allgemein zugänglichen Ort, der keine
    öffentliche Veranstaltung ist, für jedes Alter und jede Uhrzeit erlaubt (§ 8 Abs 2). -/
theorem grund_hilft_am_oeffentlichen_ort (x : Aufenthalt) (ho : x.ort.allgemeinZugaenglich = true)
    (hv : x.ort.oeffentlicheVeranstaltung = false) :
    aufenthaltErlaubt { x with rechtfertigenderGrund := true } = true := by
  simp [aufenthaltErlaubt, ho, hv]

/-- **Grenzminuten, Kinder (Lesart):** Im Modell sind für Kinder 5:00 und 23:00 Uhr erlaubt (beide
    Grenzen eingeschlossen, `Uhrzeit.zwischen`), 4:59 und 23:01 Uhr nicht. Der Wortlaut „von 23.00 Uhr bis
    5.00 Uhr“ verbietet nach seinem Sinn schon 23:00 Uhr; das Modell weicht in dieser Minute davon ab (ob 5:00 Uhr
    schon wieder erlaubt ist, sagt der Wortlaut nicht), siehe `Grundlagen.Uhrzeit`. -/
theorem grenzminuten_lesart_kind :
    erlaubteZeit 13 (Uhrzeit.um 22 59) = true ∧ erlaubteZeit 13 (Uhrzeit.um 23 0) = true ∧
    erlaubteZeit 13 (Uhrzeit.um 23 1) = false ∧ erlaubteZeit 13 (Uhrzeit.um 4 59) = false ∧
    erlaubteZeit 13 (Uhrzeit.um 5 0) = true := by
  decide

/-- **Grenzminuten, 14- und 15-Jährige (Lesart):** erlaubt bis 1:00 Uhr einschließlich und ab 5:00 Uhr,
    1:01 bis 4:59 Uhr nicht. Derselbe Vorbehalt wie bei den Kindern. -/
theorem grenzminuten_lesart_jugendlich :
    erlaubteZeit 15 (Uhrzeit.um 1 0) = true ∧ erlaubteZeit 15 (Uhrzeit.um 1 1) = false ∧
    erlaubteZeit 15 (Uhrzeit.um 4 59) = false ∧ erlaubteZeit 15 (Uhrzeit.um 5 0) = true ∧
    erlaubteZeit 15 (Uhrzeit.um 23 59) = true := by
  decide

/-- Beispiel zu `aufenthaltErlaubt_alter_monoton`: Der Aufenthalt eines 13-Jährigen um 23:00 Uhr in der
    Straße ist im Modell erlaubt (Lesart der Grenzminute); mit 15 ist er es auch. -/
example :
    let x : Aufenthalt :=
      { alter := 13, ort := Ort.strasse, zeit := Uhrzeit.um 23 0, begleitung := none,
        rechtfertigenderGrund := false, behoerdlichBeschraenkt := false }
    aufenthaltErlaubt x = true ∧ aufenthaltErlaubt { x with alter := 15 } = true := by
  decide

/-! ### § 4: Aufsicht durch Minderjährige -/

/-- **Aufsicht durch Minderjährige (§ 4 Abs 2), scharfe Grenze für jedes Alter (nur für die
    Modellfunktion `ausnahmeAufsichtFuerKind`, die Minderjährigkeit und Schulpflicht der Aufsichtsperson
    nicht prüft; Hilfssatz, entfaltet die Definition):** Die Ausnahme greift im Modell genau, wenn ein begründeter Ausnahmefall vorliegt, das Kind unter 14 ist und die Aufsichtsperson
    mindestens zwei Jahre älter ist. -/
theorem ausnahmeAufsicht_gdw (k a : Nat) (b : Bool) :
    ausnahmeAufsichtFuerKind k a b = true ↔ (k < 14 ∧ b = true ∧ k + 2 ≤ a) := by
  simp [ausnahmeAufsichtFuerKind, Bool.and_eq_true, decide_eq_true_eq, and_assoc]

/-- Je älter die Aufsichtsperson, desto eher greift die Ausnahme im Modell (für alle Alter; über 18 hinaus ein Modellartefakt, Abs 2 gilt nur für Minderjährige). -/
theorem ausnahmeAufsicht_monoton (k a a' : Nat) (b : Bool) (h : a ≤ a')
    (he : ausnahmeAufsichtFuerKind k a b = true) : ausnahmeAufsichtFuerKind k a' b = true := by
  rw [ausnahmeAufsicht_gdw] at he ⊢
  obtain ⟨h1, h2, h3⟩ := he
  exact ⟨h1, h2, by omega⟩

/-- Die Aufsichtsperson nach Abs 2 ist stets älter als das Kind, für jeden Fall (Folge der
    Zwei-Jahres-Grenze). -/
theorem ausnahmeAufsicht_aelter (k a : Nat) (b : Bool)
    (he : ausnahmeAufsichtFuerKind k a b = true) : k < a := by
  rw [ausnahmeAufsicht_gdw] at he
  obtain ⟨h1, _, h3⟩ := he
  omega

/-- Beispiel: Ein 12-Jähriger darf im begründeten Ausnahmefall von einer 14-Jährigen beaufsichtigt
    werden, von einer 13-Jährigen nicht. -/
example :
    ausnahmeAufsichtFuerKind 12 14 true = true ∧ ausnahmeAufsichtFuerKind 12 13 true = false ∧
    ausnahmeAufsichtFuerKind 12 14 false = false := by decide

end AustrianLawLean.KJSG
