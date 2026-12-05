import AustrianLawLean.NOeKGG.Pflichtjahr

/-!
# Besuch im Pflichtjahr: Ausmaß, Fernbleiben, Beitragsfreiheit (§§ 19a, 23, 25, 18 NÖ KG 2006)

Fassung: RIS, Landesrecht Niederösterreich, geltende Fassung am 5. Dezember 2026 (CC BY 4.0). NÖ
Kindergartengesetz 2006 (Gesetzesnummer 20000776): § 19a (`LNO40064971`), § 23 (`LNO40073014`, seit
3. August 2024), § 25 (`LNO40064977`, seit 31. Dezember 2022), § 18 (`LNO40087828`, seit 26. Juni
2026). Das RIS führt keine amtliche Abkürzung; hier „NÖ KG 2006“. Spätere Fassungen dieser
Paragraphen sind mit `--datum 2028-09-02` nicht kundgemacht.

Zitate:
* **§ 19a Abs 5 NÖ KG 2006:** „Die zum Kindergartenbesuch verpflichteten Kinder haben den
  Kindergarten an mindestens vier Tagen der Woche für mindestens 20 Stunden, nach Möglichkeit im
  Rahmen der Bildungszeit, zu besuchen.“
* **§ 19a Abs 6:** „Während der Zeit nach Abs. 1 ist ein Fernbleiben vom Kindergarten nur im Fall
  einer gerechtfertigten Verhinderung des Kindes insbesondere bei - Erkrankung des Kindes oder der
  Eltern (Erziehungsberechtigten), - außergewöhnlichen Ereignissen, - urlaubsbedingter Abwesenheit
  (maximal fünf Wochen während der kindergartenpflichtigen Zeit) zulässig. Die Eltern
  (Erziehungsberechtigten) haben die Kindergartenleitung von jeder Verhinderung des Kindes zu
  benachrichtigen.“
* **§ 23 Abs 2 Satz 1 und 2:** „Die Bildungszeit beträgt von Montag bis Freitag täglich vier Stunden
  und ist grundsätzlich am Vormittag bis 12.00 Uhr festzulegen. In einem mehrgruppigen Kindergarten
  dürfen pro Kindergartengruppe unterschiedliche Bildungszeiten festgelegt werden.“
* **§ 25 Abs 1:** „Der Besuch des Kindergartens ist für Kindergartenkinder mit Ausnahme von
  Volksschulkindern in der Zeit von Montag bis Freitag, 7.00 Uhr bis 13.00 Uhr, kostenlos“
* **§ 25 Abs 2 Satz 1 und 2:** „Der Kindergartenerhalter hat für die Anwesenheit von Kindern vor
  7.00 Uhr und nach 13.00 Uhr sowie für die Anschaffung von Spiel- und Fördermaterial und die
  Verabreichung von Mahlzeiten einen höchstens kostendeckenden Beitrag von den Eltern
  (Erziehungsberechtigten) einzuheben, wobei auf die finanzielle Leistungsfähigkeit der für die
  Kinder Unterhaltspflichtigen Bedacht zu nehmen ist. Der Beitrag für die Anwesenheit in der
  Betreuungszeit hat monatlich mindestens 50 Euro zu betragen und ändert sich im Ausmaß des Index
  der Verbraucherpreise der Bundesanstalt Statistik Österreich, wobei Indexänderungen erst ab einer
  Erhöhung von mindestens 5 % zu berücksichtigen sind.“
* **§ 25 Abs 2 Satz 4:** „Eine Unterschreitung dieses Beitrages ist in sozialen Härtefällen
  zulässig.“
* **§ 25 Abs 5 Satz 1:** „Der Kindergartenerhalter darf die Aufnahme von Kindern, wenn sie die
  Voraussetzungen des § 18 Abs. 2 nicht erfüllen, von einer Verpflichtungserklärung der
  Hauptwohnsitzgemeinde des Kindes oder Dritter, z.B. Eltern (Erziehungsberechtigte) abhängig machen,
  für den Besuch des Kindergartens einen Beitrag zu leisten.“
* **§ 18 Abs 3 Satz 2:** „Eine Verpflichtung Dritter z. B. Eltern (Erziehungsberechtigte) gemäß § 25
  Abs. 5 zur Leistung eines Beitrages für den Kindergartenbesuch darf für Kinder gemäß § 19a Abs. 1
  nicht erfolgen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 5. Dezember 2026 beim VwGH (`"Kindergartengesetz"`, `"Kindergartengesetz §19a"`),
beim Lvwg (`"Kindergarten"`, `"Besuchspflicht Kindergarten"`) und beim VfGH (`"Kindergarten"`):
null Treffer (das Werkzeug kann nicht auf Niederösterreich einschränken). Keine Rechtsprechung
gefunden; alles hier ist Wortlaut.

## Befunde

* **Vier Tage mit der Bildungszeit allein reichen nicht (`vier_tage_bildungszeit_zu_wenig`):** Die
  Bildungszeit beträgt täglich vier Stunden von Montag bis Freitag (§ 23 Abs 2). Das Ausmaß des
  § 19a Abs 5 (mindestens vier Tage und mindestens 20 Stunden) ist damit nur an fünf Tagen im
  Rahmen der Bildungszeit zu erfüllen (5 mal 4 = 20 Stunden); an vier Tagen sind es 16 Stunden, der
  Rest muss in der Erziehungs- und Betreuungszeit liegen. Das Gesetz sagt dazu nur „nach Möglichkeit
  im Rahmen der Bildungszeit“.
* **Urlaub nur bis fünf Wochen (`urlaub_ueber_fuenf_wochen_nie_zulaessig`):** Urlaubsbedingtes
  Fernbleiben ist nach Abs 6 nur bei höchstens fünf Wochen gerechtfertigt; ein sonstiger Grund ist
  ein Parameter (die Aufzählung ist nicht abschließend, „insbesondere“).
* **Die Beitragsfreiheit gilt nicht nur im Pflichtjahr (`pflichtausmass_beitragsfrei_moeglich`,
  `werktage_7_bis_13_beitragsfrei`):** Nach § 25 Abs 1 ist der Besuch für Kindergartenkinder
  (außer Volksschulkindern) Montag bis Freitag von 7.00 bis 13.00 Uhr kostenlos, nicht nur im
  verpflichtenden Kindergartenjahr. Das Pflichtausmaß lässt sich ganz in dieser Zeit erfüllen. Für
  Zeiten davor und danach und am Wochenende fällt ein Beitrag an (Abs 2).
* **Für Pflichtkinder kein Dritt-Beitrag (`pflichtkind_kein_drittbeitrag`):** Auch wenn ein Kind
  die Aufnahmevoraussetzung des § 18 Abs 2 (Hauptwohnsitz in der Gemeinde) nicht erfüllt, darf für
  ein Kind nach § 19a Abs 1 keine Verpflichtungserklärung eines Dritten verlangt werden.

**Annahmen:** (1) Zeiten sind ganze Stunden (Uhrzeit 0 bis 24); Teilstunden sind nicht modelliert.
(2) „Stunden“ in § 19a Abs 5 sind Zeitstunden pro Woche (die Vereinbarung nach Art. 15a B-VG sagt
„pro Woche“, siehe `NOeKGG/Anschluss.lean`). (3) Die „50 Euro“ des § 25 Abs 2 Satz 2 sind der
Grundbetrag; die Indexanpassung (Verbraucherpreisindex, ab 5 % Änderung, auf volle Euro aufgerundet)
und der heute geltende Betrag sind nicht modelliert und nicht aus dem RIS gelesen.

## Nicht modelliert

* Wer den Beitrag in welcher Höhe schuldet (Abs 2 Satz 1 „höchstens kostendeckend“,
  Leistungsfähigkeit), Spiel- und Fördermaterial, Mahlzeiten, Änderungen der Inanspruchnahme (Abs 3),
  soziale Härtefälle über den Parameter hinaus.
* Kindergartenferien und schulfreie Tage (§ 22), Öffnungszeiten (§ 23 Abs 1), die tatsächliche
  Verteilung der Betreuungszeit.
* Was eine gerechtfertigte Verhinderung außerhalb der drei Beispiele ist (Parameter).
* Beitrag der Hauptwohnsitzgemeinde (§ 25 Abs 5 Satz 5 ff, Abs 6) und Kosten des Landes.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.NOeKGG.Besuch

/-! ## Ausmaß (§ 19a Abs 5, § 23 Abs 2) -/

/-- § 19a Abs 5: „an mindestens vier Tagen der Woche für mindestens 20 Stunden“. -/
def ausmassErfuellt (tage stunden : Nat) : Bool :=
  decide (4 ≤ tage ∧ 20 ≤ stunden)

/-- Die Bildungszeit nach § 23 Abs 2 Satz 1: täglich vier Stunden von Montag bis Freitag. -/
def bildungszeitStunden (tage : Nat) : Nat := 4 * tage

/-- Befund: Mit der Bildungszeit allein (täglich vier Stunden) ist das Ausmaß nur an fünf Tagen
    erfüllt, an vier Tagen fehlen vier Stunden. -/
theorem vier_tage_bildungszeit_zu_wenig :
    ausmassErfuellt 4 (bildungszeitStunden 4) = false ∧
    ausmassErfuellt 5 (bildungszeitStunden 5) = true ∧
    bildungszeitStunden 4 = 16 ∧ bildungszeitStunden 5 = 20 := by
  decide

/-- Hilfssatz: Das Ausmaß wächst mit beiden Größen. -/
theorem ausmass_monoton (t t' s s' : Nat) (ht : t ≤ t') (hs : s ≤ s')
    (h : ausmassErfuellt t s = true) : ausmassErfuellt t' s' = true := by
  simp only [ausmassErfuellt, decide_eq_true_eq] at h ⊢
  omega

/-! ## Fernbleiben (§ 19a Abs 6) -/

/-- Gründe für ein Fernbleiben nach § 19a Abs 6. -/
inductive Grund where
  /-- Erkrankung des Kindes. -/
  | erkrankungKind
  /-- Erkrankung der Eltern (Erziehungsberechtigten). -/
  | erkrankungEltern
  /-- Außergewöhnliche Ereignisse. -/
  | aussergewoehnlichesEreignis
  /-- Urlaubsbedingte Abwesenheit (maximal fünf Wochen während der kindergartenpflichtigen Zeit). -/
  | urlaub
  /-- Ein anderer Grund. Die Aufzählung ist nicht abschließend („insbesondere“); ob er
      rechtfertigt, ist ein Parameter (`anerkannt`). -/
  | sonstiger (anerkannt : Bool)
  /-- Kein Grund. -/
  | keiner
  deriving DecidableEq, Repr

/-- Das Fernbleiben eines Kindes. -/
structure Fernbleiben where
  grund : Grund
  /-- Urlaubswochen im Pflichtjahr einschließlich dieses Fernbleibens (nur für `.urlaub`). -/
  urlaubswochen : Nat := 0
  /-- Abs 6 Satz 2: Die Kindergartenleitung wurde von der Verhinderung benachrichtigt. -/
  benachrichtigt : Bool := true
  deriving DecidableEq, Repr

/-- § 19a Abs 6 Satz 1: Ist das Fernbleiben gerechtfertigt? -/
def gerechtfertigt (f : Fernbleiben) : Bool :=
  match f.grund with
  | .erkrankungKind => true
  | .erkrankungEltern => true
  | .aussergewoehnlichesEreignis => true
  | .urlaub => decide (f.urlaubswochen ≤ 5)
  | .sonstiger a => a
  | .keiner => false

/-- § 19a Abs 6: Das Fernbleiben ist ein Verstoß, wenn es nicht gerechtfertigt ist (Satz 1) oder
    die Kindergartenleitung nicht benachrichtigt wurde (Satz 2). -/
def verstoss (f : Fernbleiben) : Bool :=
  !gerechtfertigt f || !f.benachrichtigt

/-- Befund: Urlaub über fünf Wochen ist nie gerechtfertigt, auch nicht mit Benachrichtigung. -/
theorem urlaub_ueber_fuenf_wochen_nie_zulaessig (f : Fernbleiben) (hg : f.grund = .urlaub)
    (hw : 5 < f.urlaubswochen) : verstoss f = true := by
  simp [verstoss, gerechtfertigt, hg]
  omega

/-- Befund: Wurde die Kindergartenleitung nicht benachrichtigt, ist das Fernbleiben stets ein
    Verstoß, auch bei gerechtfertigtem Grund. -/
theorem benachrichtigung_noetig (f : Fernbleiben) (hb : f.benachrichtigt = false) :
    verstoss f = true := by
  simp [verstoss, hb]

/-- Beispiele: jeder Ausgang der Entscheidung wird erreicht. -/
example :
    verstoss { grund := .erkrankungKind } = false ∧
    verstoss { grund := .urlaub, urlaubswochen := 5 } = false ∧
    verstoss { grund := .urlaub, urlaubswochen := 6 } = true ∧
    verstoss { grund := .erkrankungEltern, benachrichtigt := false } = true ∧
    verstoss { grund := .sonstiger true } = false ∧
    verstoss { grund := .sonstiger false } = true ∧
    verstoss { grund := .keiner } = true := by
  decide

/-! ## Beitragsfreiheit (§ 25 Abs 1, 2, 5, § 18 Abs 3) -/

/-- Wochentage. -/
inductive Wochentag where
  | mo | di | mi | do | fr | sa | so
  deriving DecidableEq, Repr

/-- „von Montag bis Freitag“ (§ 25 Abs 1). -/
def Wochentag.werktag : Wochentag → Bool
  | .sa => false
  | .so => false
  | _ => true

/-- Ein Besuchstag mit ganzen Stunden (von, bis) der Anwesenheit. -/
structure Besuchstag where
  tag : Wochentag
  von : Nat
  bis : Nat
  deriving DecidableEq, Repr

/-- Anwesenheitsstunden eines Tages. -/
def Besuchstag.stunden (t : Besuchstag) : Nat := t.bis - t.von

/-- § 25 Abs 1: kostenlose Stunden eines Tages, nämlich Montag bis Freitag zwischen 7.00 und 13.00
    Uhr. -/
def Besuchstag.freiStunden (t : Besuchstag) : Nat :=
  if t.tag.werktag then min t.bis 13 - max t.von 7 else 0

/-- § 25 Abs 2 Satz 1: Anwesenheitsstunden vor 7.00 und nach 13.00 Uhr sowie am Wochenende, für die
    ein Beitrag eingehoben wird. -/
def Besuchstag.beitragsStunden (t : Besuchstag) : Nat := t.stunden - t.freiStunden

/-- Beitragspflichtige Stunden einer Woche für ein Kindergartenkind. Ein Volksschulkind ist von der
    Beitragsfreiheit ausgenommen (§ 25 Abs 1): alle Stunden zählen. -/
def beitragsStundenWoche (volksschulkind : Bool) (tage : List Besuchstag) : Nat :=
  if volksschulkind then (tage.map Besuchstag.stunden).sum
  else (tage.map Besuchstag.beitragsStunden).sum

/-- Befund: Liegt der Besuch an einem Werktag zwischen 7.00 und 13.00 Uhr, fällt kein Beitrag an. -/
theorem werktage_7_bis_13_beitragsfrei (t : Besuchstag) (hw : t.tag.werktag = true)
    (h1 : 7 ≤ t.von) (h2 : t.bis ≤ 13) : t.beitragsStunden = 0 := by
  simp only [Besuchstag.beitragsStunden, Besuchstag.stunden, Besuchstag.freiStunden, hw, ite_true]
  omega

/-- Befund: Das Pflichtausmaß (fünf Tage mit je vier Stunden, 8.00 bis 12.00 Uhr) ist erfüllt und
    ganz beitragsfrei, am Wochenende dagegen fällt für dieselben Stunden ein Beitrag an. -/
theorem pflichtausmass_beitragsfrei_moeglich :
    ausmassErfuellt 5 20 = true ∧
    beitragsStundenWoche false
      [⟨.mo, 8, 12⟩, ⟨.di, 8, 12⟩, ⟨.mi, 8, 12⟩, ⟨.do, 8, 12⟩, ⟨.fr, 8, 12⟩] = 0 ∧
    beitragsStundenWoche false [⟨.sa, 8, 12⟩] = 4 ∧
    beitragsStundenWoche false [⟨.mo, 6, 15⟩] = 3 ∧
    beitragsStundenWoche true [⟨.mo, 8, 12⟩] = 4 := by
  decide

/-- Hilfssatz: Es sind nie mehr Stunden frei als anwesend. -/
theorem frei_le_stunden (t : Besuchstag) : t.freiStunden ≤ t.stunden := by
  simp only [Besuchstag.freiStunden, Besuchstag.stunden]
  split <;> omega

/-- Befund: Keine Woche kostet mehr, als die Anwesenheit insgesamt dauert (die Beitragsstunden sind
    höchstens die Anwesenheitsstunden). -/
theorem beitragsstunden_le_anwesenheit (tage : List Besuchstag) :
    (tage.map Besuchstag.beitragsStunden).sum ≤ (tage.map Besuchstag.stunden).sum := by
  induction tage with
  | nil => simp
  | cons t ts ih =>
    simp only [List.map_cons, List.sum_cons]
    have : t.beitragsStunden ≤ t.stunden := by
      simp only [Besuchstag.beitragsStunden]
      omega
    omega

/-- § 25 Abs 2 Satz 2: Grundbetrag des monatlichen Beitrags für die Betreuungszeit in Cent
    („mindestens 50 Euro“), ohne Indexanpassung (Annahme 3). -/
def grundbetragCent : Nat := 5000

/-- § 25 Abs 2 Satz 2 und 4: Ist ein monatlicher Beitrag für die Betreuungszeit zulässig? Er muss
    mindestens der Grundbetrag sein, außer in sozialen Härtefällen. -/
def betreuungsbeitragZulaessig (beitragCent : Nat) (haertefall : Bool) : Bool :=
  haertefall || decide (grundbetragCent ≤ beitragCent)

/-- Die Verpflichtungserklärung eines Dritten für den Besuch (§ 25 Abs 5, § 18 Abs 3). -/
inductive Erklaerung where
  /-- Das Kind erfüllt § 18 Abs 2: keine Erklärung nötig. -/
  | nichtNoetig
  /-- Das Kind erfüllt § 18 Abs 2 nicht und ist nicht nach § 19a Abs 1 verpflichtet: der Erhalter
      darf die Aufnahme von einer Verpflichtungserklärung abhängig machen. -/
  | verlangbar
  /-- Das Kind ist nach § 19a Abs 1 verpflichtet: keine Verpflichtung Dritter (§ 18 Abs 3). -/
  | nichtVerlangbar
  deriving DecidableEq, Repr

/-- § 25 Abs 5 Satz 1 mit § 18 Abs 3 Satz 2. -/
def erklaerung (aufnahmeVoraussetzung pflichtkind : Bool) : Erklaerung :=
  if aufnahmeVoraussetzung then .nichtNoetig
  else if pflichtkind then .nichtVerlangbar
  else .verlangbar

/-- Befund: Für ein Pflichtkind darf nie eine Verpflichtungserklärung verlangt werden. -/
theorem pflichtkind_kein_drittbeitrag (a : Bool) : erklaerung a true ≠ .verlangbar := by
  cases a <;> simp [erklaerung]

/-- Beispiele: alle drei Ausgänge und beide Ausgänge des Beitrags. -/
example :
    erklaerung true false = .nichtNoetig ∧ erklaerung false false = .verlangbar ∧
    erklaerung false true = .nichtVerlangbar ∧
    betreuungsbeitragZulaessig 5000 false = true ∧ betreuungsbeitragZulaessig 4000 false = false ∧
    betreuungsbeitragZulaessig 0 true = true := by
  decide

end AustrianLawLean.NOeKGG.Besuch
