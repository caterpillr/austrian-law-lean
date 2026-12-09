import AustrianLawLean.ASVG.Pflichtversicherung

/-!
# Beamten-Kranken- und Unfallversicherung: Wer ist pflichtversichert, wer ausgenommen (§§ 1, 2, 3 B-KUVG)

Fassung: RIS, geltende Fassung am 9. Dezember 2026, CC BY 4.0. Beamten-Kranken- und Unfallversicherungsgesetz (B-KUVG), BGBl. Nr. 200/1967:
§ 1 (`NOR40276456`), § 2 (`NOR40264444`), § 3 (`NOR40264445`). Eine kundgemachte künftige Fassung dieser Paragraphen (Stand der Fassung vom 2. Jänner 2027
und vom 1. Jänner 2030 mit `tools/ris.py gesetz --datum` abgefragt) gibt es nicht.

Zitate:
* **§ 1 Abs 1 Eingang:** „In der Kranken- und Unfallversicherung sind, sofern nicht eine Ausnahme nach den §§ 2 oder 3 gegeben ist, versichert:“
* **§ 1 Abs 1 Z 1:** „die in einem öffentlich-rechtlichen Dienstverhältnis zum Bund, einem Bundesland, einem Gemeindeverband oder einer Gemeinde stehenden Dienstnehmer, soweit nicht
  nach ihren dienstrechtlichen Vorschriften der Entfall ihrer Dienstbezüge wegen Übernahme einer Funktion nach dem Bundesbezügegesetz, BGBl. I Nr. 64/1997, oder einem
  bezügerechtlichen Landesgesetz oder als Mitglied der Kommission der Europäischen Union oder wegen Ernennung zum Mitglied des Verfassungsgerichtshofes vorgesehen ist;“
* **§ 1 Abs 1 Z 7 lit a:** „solange sie ihren Wohnsitz im Inland haben, a) Personen, die auf Grund eines der in Z. 1 bis 5 bezeichneten Dienstverhältnisse einen Ruhe- oder Versorgungsbezug,
  einen Übergangsbeitrag, ein Versorgungsgeld oder einen Unterhaltsbezug im Sinne der Bestimmungen des Pensionsgesetzes 1965, BGBl. Nr. 340/1965, oder gleichartiger Bestimmungen erhalten,“
* **§ 1 Abs 1 Z 17 lit a sublit aa:** „Bedienstete des Bundes, aa) deren Dienstverhältnis nach dem Vertragsbedienstetengesetz 1948, BGBl. Nr. 86, nach Ablauf des 31. Dezember 1998 begründet wird“
* **§ 1 Abs 1 Z 17 lit b sublit aa:** „Bedienstete der Länder, Gemeindeverbände und Gemeinden, aa) deren Dienstverhältnis auf einer dem Vertragsbedienstetengesetz 1948 gleichartigen landesgesetzlichen
  Regelung beruht und nach Ablauf des 31. Dezember 2000 begründet wird“
* **§ 2 Abs 1 Z 2 Satz 1:** „Personen, denen im Erkrankungsfall Anspruch auf Leistungen zusteht, die den Leistungen der Krankenversicherung nach diesem Bundesgesetz mindestens gleichwertig sind, sofern
  dieser Anspruch auf einem der in § 1 Z 1 bis 23 bezeichneten Dienstverhältnisse, auf einer der dort bezeichneten Funktionen oder auf einem Anspruch auf eine Pensionsleistung der in § 1 Abs. 1 Z 7, 12 oder 18
  bezeichneten Art beruht.“
* **§ 2 Abs 1 Z 5:** „die in § 1 Abs. 1 Z 1 bis 5, 8 bis 11, 14 lit. a, 16, 17, 21, 22, 25 bis 28, 31 bis 33, 34 lit. a und b, 35, 37 und 39 bezeichneten Personen, wenn ihre Beitragsgrundlage oder die Summe ihrer
  Beitragsgrundlagen nach § 19 den im § 5 Abs. 2 ASVG genannten Betrag nicht übersteigen würden;“
* **§ 2 Abs 1 Z 8:** „die im § 1 Abs. 1 bezeichneten Personen, die Zivildienst im Sinne des Zivildienstgesetzes 1986, BGBl. Nr. 679, leisten.“
* **§ 2 Abs 3:** „Kein geringfügiges Beschäftigungsverhältnis nach Abs. 1 Z 5 liegt vor, wenn das im Kalendermonat gebührende Entgelt den in § 5 Abs. 2 ASVG genannten Betrag nur deshalb nicht übersteigt, weil
  infolge Arbeitsmangels im Betrieb die sonst übliche Zahl von Arbeitsstunden nicht erreicht wird (Kurzarbeit) oder die für mindestens einen Monat oder auf unbestimmte Zeit vereinbarte Beschäftigung im Lauf des
  betreffenden Kalendermonates begonnen oder geendet hat oder unterbrochen wurde.“
* **§ 3 Z 2 Satz 1:** „Personen, denen bei einem Dienstunfall oder einer Berufskrankheit Anspruch auf Leistungen zusteht, die den Leistungen der Unfallversicherung nach diesem Bundesgesetz mindestens
  gleichwertig sind, sofern dieser Anspruch auf einem der in § 1 bezeichneten Dienstverhältnisse oder auf einer der dort bezeichneten Funktionen beruht.“
* **§ 3 Z 3:** „Personen, die Anspruch auf eine Geldleistung der in § 1 Abs. 1 Z 7, 12, 14 lit. b, 18, 29, 30, 33, 34 lit. c und 36 bezeichneten Art haben, sowie die im § 2 Abs. 1 Z 8 bezeichneten Personen;“
* **§ 3 Z 5:** „Personen, die Kinderbetreuungsgeld nach dem Kinderbetreuungsgeldgesetz beziehen;“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur` zu `"B-KUVG §1"`, `"§2"` und `"§3"` beim Obersten Gerichtshof und beim Verwaltungsgerichtshof: keine Treffer.
Zu den Angehörigen (§ 56, andere Datei dieses Pakets) gibt es Rechtssätze. Das Modell wendet den Wortlaut an.

## Befunde

* **Ruhebezieher sind krankenversichert, aber nicht unfallversichert (`ruhegenuss_nicht_unfallversichert`):** Wer als Ruhegenussbezieher (§ 1 Abs 1 Z 7 lit a) im Inland wohnt, ist in der Krankenversicherung
  pflichtversichert; die Unfallversicherung schließt § 3 Z 3 für ihn aus.
* **Die Geringfügigkeit gilt nur für die Krankenversicherung (`geringfuegig_nur_krankenversicherung_ausgenommen`):** Ein Vertragsbediensteter, dessen Beitragsgrundlage die Grenze des § 5 Abs 2 ASVG nicht übersteigt, ist
  nach § 2 Abs 1 Z 5 von der Krankenversicherung ausgenommen, bleibt aber unfallversichert, denn § 3 kennt keine Geringfügigkeitsausnahme (`unfallausnahmen_ohne_beitragsgrundlage`).
* **Wer die Grenze nur durch Kurzarbeit oder Teilmonat nicht überschreitet, ist nicht geringfügig (`kurzarbeit_nicht_geringfuegig`):** § 2 Abs 3.

Als „ausgewiesen“ gekennzeichnete Befunde entfalten nur die Definition (`decide` oder Umformung der Definition); sie sind keine zusätzliche Aussage über das Gesetz. Mehr als die Definition zeigen: `geringfuegig_antiton` und die Beispiele.

**Annahmen und Lesarten:**
* Die Ausnahmegründe werden als Liste geführt, nicht als einer: Treffen mehrere zu, nennt das Modell alle (der Wortlaut ordnet sie nicht).
* Von den rund 40 Versichertengruppen des § 1 Abs 1 sind nur drei modelliert: Beamte (Z 1), Ruhe- und Versorgungsbezieher (Z 7 lit a) und Vertragsbedienstete (Z 17). Alle übrigen
  Gruppen liefern `nichtModelliert`.
* Bei Z 17 genügt dem Modell das Jahr der Begründung (Bund: ab 1999, übrige Dienstgeber: ab 2001); die gleichartige landesgesetzliche Regelung setzt es als gegeben voraus. Die weiteren Tatbestände der Z 17
  sind nicht modelliert: lit a sublit bb (öffentlich-rechtliches Dienstverhältnis des Bundes, auf das nach § 136b Abs 4 BDG 1979 die für Vertragsbedienstete geltenden sozialversicherungsrechtlichen Vorschriften anzuwenden sind),
  lit b sublit bb (gleichartige landesgesetzliche Regelung) und sublit cc (Landesvertragslehrpersonen nach LVG und LLVG, Dienstverhältnis nach 2000 begründet). `nichtErfasst` heißt für einen Vertragsbediensteten also
  nur: nicht nach sublit aa erfasst, und nicht: insgesamt nicht nach Z 17 versichert.
* Die Gleichwertigkeit des Krankenfürsorge- oder Unfallfürsorgeanspruchs (§ 2 Abs 1 Z 2, § 3 Z 2) ist ein Parameter; die Liste der Krankenfürsorgeeinrichtungen und die Entscheidung des
  Bundesministeriums sind nicht modelliert.
* Der Grenzwert nach § 5 Abs 2 ASVG ist ein Parameter in Cent (Beispiele: `ASVG.Pflichtversicherung.grenze2026`, 551,10 Euro).

## Nicht modelliert

* Alle anderen Gruppen des § 1 Abs 1 (Z 2 bis 6, 8 bis 16, 18 bis 39), Abs 2 bis 6, § 2 Abs 1 Z 4, 6, 7, Abs 2 (Wiener Lehrer), § 3 Z 1, 4, 6, § 4 (Einbeziehung im Verordnungsweg); Z 17 lit a sublit bb, lit b sublit bb und cc (siehe Annahmen).
* Der Satz in § 2 Abs 1 Z 2, dass die Gleichwertigkeit als gegeben anzunehmen ist, wenn die Leistungsansprüche auf einer landesgesetzlichen Regelung über Krankenfürsorge beruhen (ebenso § 3 Z 2 für die Unfallfürsorge): Das Modell nimmt die Gleichwertigkeit als Parameter.
* Beginn, Ende und Unterbrechung der Versicherung (§§ 5 bis 7), Formalversicherung (§ 8), Meldungen (§§ 11 bis 16).
* Zuständigkeit gegenüber anderen Trägern (ASVG, GSVG), Mehrfachversicherung.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.BKUVG.Pflichtversicherung

/-- Die modellierten Gruppen der Pflichtversicherten (§ 1 Abs 1). -/
inductive Gruppe where
  /-- Öffentlich-rechtlich Bedienstete (§ 1 Abs 1 Z 1). -/
  | beamter
  /-- Ruhe- und Versorgungsbezieher nach dem Pensionsgesetz 1965 oder gleichartig (§ 1 Abs 1 Z 7 lit a). -/
  | ruhegenussbezieher
  /-- Vertragsbedienstete (§ 1 Abs 1 Z 17). -/
  | vertragsbediensteter
  /-- Jede andere Gruppe des § 1 Abs 1 (nicht modelliert). -/
  | sonstige
  deriving DecidableEq, Repr

/-- Der Dienstgeber der Gruppe nach § 1 Abs 1 Z 17 lit a (Bund) oder lit b (Länder, Gemeindeverbände, Gemeinden). -/
inductive Dienstgeber where
  /-- Der Bund (§ 1 Abs 1 Z 17 lit a). -/
  | bund
  /-- Ein Land, ein Gemeindeverband oder eine Gemeinde (§ 1 Abs 1 Z 17 lit b). -/
  | landOderGemeinde
  deriving DecidableEq, Repr

/-- Sachverhalt einer Person (Eingabe des Aufrufers). -/
structure Person where
  /-- Zu welcher Gruppe des § 1 Abs 1 die Person gehört. -/
  gruppe : Gruppe
  /-- Dienstgeber (nur für Z 17 erheblich). -/
  dienstgeber : Dienstgeber := .bund
  /-- Kalenderjahr, in dem das Dienstverhältnis begründet wurde (nur für Z 17 erheblich). -/
  begruendetJahr : Nat := 2000
  /-- Wohnsitz im Inland (für Z 7 Voraussetzung: „solange sie ihren Wohnsitz im Inland haben“). -/
  wohnsitzInland : Bool := true
  /-- Entfall der Dienstbezüge wegen einer Funktion nach dem Bundesbezügegesetz oder einem Landesgesetz, wegen
      Mitgliedschaft in der Kommission der Europäischen Union oder wegen Ernennung zum Mitglied des Verfassungsgerichtshofes
      (Ausnahme in § 1 Abs 1 Z 1). -/
  bezuegeEntfallenWegenFunktion : Bool := false
  /-- Anspruch auf mindestens gleichwertige Leistungen im Erkrankungsfall (§ 2 Abs 1 Z 2). -/
  gleichwertigeKrankenfuersorge : Bool := false
  /-- Anspruch auf mindestens gleichwertige Leistungen bei Dienstunfall oder Berufskrankheit (§ 3 Z 2). -/
  gleichwertigeUnfallfuersorge : Bool := false
  /-- Die Person leistet Zivildienst (§ 2 Abs 1 Z 8, § 3 Z 3). -/
  zivildienst : Bool := false
  /-- Die Person bezieht Kinderbetreuungsgeld nach dem KBGG (§ 3 Z 5). -/
  kinderbetreuungsgeld : Bool := false
  /-- Beitragsgrundlage nach § 19 (bei mehreren Beschäftigungen deren Summe) im Kalendermonat in Cent. -/
  beitragsgrundlage : Nat := 0
  /-- Die Grenze wird nur wegen Kurzarbeit oder wegen Beginns, Endes oder Unterbrechung der Beschäftigung im Kalendermonat nicht überschritten
      (§ 2 Abs 3). -/
  kurzarbeitOderTeilmonat : Bool := false

/-- Gründe, aus denen die Krankenversicherung entfällt (§ 2 Abs 1, soweit modelliert). -/
inductive KvAusnahme where
  /-- § 2 Abs 1 Z 2: mindestens gleichwertiger Anspruch im Erkrankungsfall. -/
  | gleichwertigeKrankenfuersorge
  /-- § 2 Abs 1 Z 5: Beitragsgrundlage nicht über der Grenze des § 5 Abs 2 ASVG. -/
  | geringfuegig
  /-- § 2 Abs 1 Z 8: Zivildienst. -/
  | zivildienst
  deriving DecidableEq, Repr

/-- Gründe, aus denen die Unfallversicherung entfällt (§ 3, soweit modelliert). -/
inductive UvAusnahme where
  /-- § 3 Z 2: mindestens gleichwertiger Anspruch bei Dienstunfall oder Berufskrankheit. -/
  | gleichwertigeUnfallfuersorge
  /-- § 3 Z 3: Anspruch auf eine Geldleistung der in § 1 Abs 1 Z 7 bezeichneten Art (Ruhe- oder Versorgungsbezug). -/
  | geldleistungArtZ7
  /-- § 3 Z 3 zweiter Halbsatz: die in § 2 Abs 1 Z 8 bezeichneten Personen (Zivildienst). -/
  | zivildienst
  /-- § 3 Z 5: Bezug von Kinderbetreuungsgeld. -/
  | kinderbetreuungsgeld
  deriving DecidableEq, Repr

/-- Ergebnis der Prüfung für eine Versicherungssparte. Nicht erfasst und nicht modelliert sind eigene Ausgänge, nie „versichert“ oder „unversichert“. -/
inductive Ergebnis (α : Type) where
  /-- Die Person ist nach § 1 Abs 1 erfasst, und kein modellierter Ausnahmegrund trifft zu. -/
  | pflichtversichert
  /-- Die Person ist nach § 1 Abs 1 erfasst, aber mindestens ein Ausnahmegrund trifft zu (alle zutreffenden). -/
  | ausgenommen (gruende : List α)
  /-- Die Voraussetzungen des § 1 Abs 1 für die modellierte Gruppe sind nicht erfüllt (bei Vertragsbediensteten: nicht nach Z 17 lit a sublit aa beziehungsweise lit b sublit aa; die übrigen Sublit sind nicht modelliert). -/
  | nichtErfasst
  /-- Die Gruppe gehört nicht zu den modellierten. -/
  | nichtModelliert
  deriving DecidableEq, Repr

/-- § 1 Abs 1 Z 1, 7 lit a, 17 lit a und b: Erfüllt die Person die Voraussetzungen ihrer Gruppe? Für `sonstige` ist das Ergebnis `false` (der Aufrufer
    wertet vorher `Gruppe.sonstige` aus, siehe `krankenversicherung`). -/
def erfasst (p : Person) : Bool :=
  match p.gruppe with
  | .beamter => !p.bezuegeEntfallenWegenFunktion
  | .ruhegenussbezieher => p.wohnsitzInland
  | .vertragsbediensteter =>
      match p.dienstgeber with
      | .bund => decide (1999 ≤ p.begruendetJahr)
      | .landOderGemeinde => decide (2001 ≤ p.begruendetJahr)
  | .sonstige => false

/-- § 2 Abs 1 Z 5 mit Abs 3: Geringfügig ist die Beschäftigung der in Z 5 genannten Gruppen (hier Beamte und Vertragsbedienstete, nicht Ruhegenussbezieher), wenn die
    Beitragsgrundlage die Grenze `grenze` (Cent) nicht übersteigt und die Grenze nicht nur wegen Kurzarbeit oder Teilmonat unterschritten wird. -/
def geringfuegig (grenze : Nat) (p : Person) : Bool :=
  (p.gruppe == .beamter || p.gruppe == .vertragsbediensteter) && decide (p.beitragsgrundlage ≤ grenze) && !p.kurzarbeitOderTeilmonat

/-- § 2 Abs 1 Z 2, 5, 8: alle zutreffenden Ausnahmegründe der Krankenversicherung (in der Reihenfolge der Ziffern). -/
def kvAusnahmen (grenze : Nat) (p : Person) : List KvAusnahme :=
  (if p.gleichwertigeKrankenfuersorge then [KvAusnahme.gleichwertigeKrankenfuersorge] else []) ++
  (if geringfuegig grenze p then [KvAusnahme.geringfuegig] else []) ++
  (if p.zivildienst then [KvAusnahme.zivildienst] else [])

/-- § 3 Z 2, 3, 5: alle zutreffenden Ausnahmegründe der Unfallversicherung (in der Reihenfolge der Ziffern). Die Ausnahme der Z 3 für Ruhe- und
    Versorgungsbezieher trifft die Gruppe `ruhegenussbezieher`. -/
def uvAusnahmen (p : Person) : List UvAusnahme :=
  (if p.gleichwertigeUnfallfuersorge then [UvAusnahme.gleichwertigeUnfallfuersorge] else []) ++
  (if p.gruppe == .ruhegenussbezieher then [UvAusnahme.geldleistungArtZ7] else []) ++
  (if p.zivildienst then [UvAusnahme.zivildienst] else []) ++
  (if p.kinderbetreuungsgeld then [UvAusnahme.kinderbetreuungsgeld] else [])

/-- § 1 Abs 1 mit § 2: Krankenversicherung. `grenze` ist der Betrag nach § 5 Abs 2 ASVG in Cent. -/
def krankenversicherung (grenze : Nat) (p : Person) : Ergebnis KvAusnahme :=
  if p.gruppe = .sonstige then .nichtModelliert
  else if erfasst p = false then .nichtErfasst
  else match kvAusnahmen grenze p with
    | [] => .pflichtversichert
    | gs => .ausgenommen gs

/-- § 1 Abs 1 mit § 3: Unfallversicherung. -/
def unfallversicherung (p : Person) : Ergebnis UvAusnahme :=
  if p.gruppe = .sonstige then .nichtModelliert
  else if erfasst p = false then .nichtErfasst
  else match uvAusnahmen p with
    | [] => .pflichtversichert
    | gs => .ausgenommen gs

/-- Ausgewiesen (entfaltet die Definition): Bei einer modellierten, erfassten Person ist sie in der Krankenversicherung genau dann pflichtversichert,
    wenn kein Ausnahmegrund zutrifft (§ 1 Abs 1 Eingang: „sofern nicht eine Ausnahme nach den §§ 2 oder 3 gegeben ist“). -/
theorem kv_pflichtversichert_iff (grenze : Nat) (p : Person) (hg : p.gruppe ≠ .sonstige) (he : erfasst p = true) :
    krankenversicherung grenze p = .pflichtversichert ↔ kvAusnahmen grenze p = [] := by
  unfold krankenversicherung
  simp only [hg, he]
  cases h : kvAusnahmen grenze p <;> simp

/-- Befund (ausgewiesen: entfaltet die Definition): Der Ausnahmegrund der Geringfügigkeit wirkt nur in der Krankenversicherung. Die Liste der Ausnahmen der Unfallversicherung hängt von der
    Beitragsgrundlage nicht ab (§ 3 kennt keine Geringfügigkeitsausnahme). -/
theorem unfallausnahmen_ohne_beitragsgrundlage (p : Person) (b : Nat) :
    uvAusnahmen { p with beitragsgrundlage := b } = uvAusnahmen p := by
  rfl

/-- Befund (ausgewiesen: entfaltet die Definition): Ein Ruhe- oder Versorgungsbezieher mit Wohnsitz im Inland ist von der Unfallversicherung ausgenommen (§ 3 Z 3) und deshalb nie
    pflichtversichert in der Unfallversicherung. -/
theorem ruhegenuss_nicht_unfallversichert (p : Person) (hg : p.gruppe = .ruhegenussbezieher) (hw : p.wohnsitzInland = true) :
    UvAusnahme.geldleistungArtZ7 ∈ uvAusnahmen p ∧ unfallversicherung p ≠ .pflichtversichert := by
  have he : erfasst p = true := by simp [erfasst, hg, hw]
  constructor
  · simp [uvAusnahmen, hg]
  · unfold unfallversicherung
    simp only [hg, he]
    simp [uvAusnahmen]
    split <;> simp_all

/-- Befund: Die Geringfügigkeit ist antiton in der Beitragsgrundlage: Ist die Beschäftigung bei einer höheren Beitragsgrundlage geringfügig, dann auch bei einer niedrigeren
    (bei gleicher Grenze und gleichem Sachverhalt sonst). -/
theorem geringfuegig_antiton (grenze : Nat) (p : Person) (b : Nat) (h : b ≤ p.beitragsgrundlage)
    (hg : geringfuegig grenze p = true) : geringfuegig grenze { p with beitragsgrundlage := b } = true := by
  unfold geringfuegig at *
  simp only [Bool.and_eq_true, Bool.or_eq_true, decide_eq_true_eq, Bool.not_eq_true'] at hg ⊢
  obtain ⟨⟨hgr, hb⟩, hk⟩ := hg
  exact ⟨⟨hgr, by omega⟩, hk⟩

/-- Befund (ausgewiesen: entfaltet die Definition): Wer die Grenze nur wegen Kurzarbeit oder wegen eines Teilmonats nicht überschreitet, ist nicht geringfügig beschäftigt (§ 2 Abs 3). -/
theorem kurzarbeit_nicht_geringfuegig (grenze : Nat) (p : Person) (h : p.kurzarbeitOderTeilmonat = true) :
    geringfuegig grenze p = false := by
  simp [geringfuegig, h]

/-- Nicht-Leerheit der Geringfügigkeit: Ein Vertragsbediensteter des Bundes (Dienstverhältnis 2010 begründet) mit 400 Euro Beitragsgrundlage ist bei der Grenze
    `ASVG.Pflichtversicherung.grenze2026` (551,10 Euro) geringfügig beschäftigt. -/
theorem geringfuegig_nur_krankenversicherung_ausgenommen :
    krankenversicherung ASVG.Pflichtversicherung.grenze2026
      { gruppe := .vertragsbediensteter, begruendetJahr := 2010, beitragsgrundlage := 40000 } = .ausgenommen [.geringfuegig] ∧
    unfallversicherung { gruppe := .vertragsbediensteter, begruendetJahr := 2010, beitragsgrundlage := 40000 } = .pflichtversichert := by
  decide

/-- Beispiele: Jeder Ausgang der Entscheidung wird erreicht. Beamter ohne Besonderheit pflichtversichert; Beamter mit Funktion ohne Bezüge nicht erfasst;
    Vertragsbediensteter des Bundes, 1998 begründet, nicht erfasst; Beamter im Zivildienst und mit gleichwertiger Krankenfürsorge: beide Gründe;
    sonstige Gruppe nicht modelliert. -/
theorem ausgaenge_erreicht :
    krankenversicherung 55110 { gruppe := .beamter, beitragsgrundlage := 300000 } = .pflichtversichert ∧
    krankenversicherung 55110 { gruppe := .beamter, bezuegeEntfallenWegenFunktion := true } = .nichtErfasst ∧
    krankenversicherung 55110 { gruppe := .vertragsbediensteter, begruendetJahr := 1998, beitragsgrundlage := 300000 } = .nichtErfasst ∧
    krankenversicherung 55110 { gruppe := .beamter, beitragsgrundlage := 300000, gleichwertigeKrankenfuersorge := true, zivildienst := true } =
      .ausgenommen [.gleichwertigeKrankenfuersorge, .zivildienst] ∧
    krankenversicherung 55110 { gruppe := .sonstige } = .nichtModelliert := by
  decide

/-- Beispiel (Wohnsitz): Ein Ruhegenussbezieher mit Wohnsitz im Ausland ist nicht erfasst (§ 1 Abs 1 Z 7: „solange sie ihren Wohnsitz im Inland haben“);
    mit Wohnsitz im Inland ist er in der Krankenversicherung pflichtversichert, auch bei einer Pension von 200 Euro (Z 5 nennt Z 7 nicht). -/
theorem ruhegenuss_wohnsitz :
    krankenversicherung 55110 { gruppe := .ruhegenussbezieher, wohnsitzInland := false, beitragsgrundlage := 100000 } = .nichtErfasst ∧
    krankenversicherung 55110 { gruppe := .ruhegenussbezieher, beitragsgrundlage := 20000 } = .pflichtversichert := by
  decide

end AustrianLawLean.BKUVG.Pflichtversicherung
