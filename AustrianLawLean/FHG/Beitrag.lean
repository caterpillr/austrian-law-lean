import AustrianLawLean.UG.Studienbeitrag

/-!
# Fachhochschulgesetz: Studienbeitrag und Kostenbeiträge (§ 2 Abs 2 und 4 FHG)

Fassung: RIS, Fachhochschulgesetz (Gesetzesnummer 10009895), § 2 (`NOR40278441`, gültig ab 2. Juli 2026), gelesen am 13.
Dezember 2026.

Zitate:
* **§ 2 Abs 2 FHG:** „Die Erhalter sind berechtigt, von ordentlichen Studierenden einen Studienbeitrag in Höhe von höchstens 363,36
  Euro je Semester einzuheben. Von Studierenden aus Drittstaaten, die nicht unter die Personengruppen gemäß der
  Personengruppenverordnung der zuständigen Bundesministerin oder des zuständigen Bundesministers fallen und die über eine
  Aufenthaltsberechtigung für Studierende gemäß § 64 Niederlassungs- und Aufenthaltsgesetz (NAG), BGBl. I Nr. 100/2005, verfügen,
  dürfen höchstens kostendeckende Beiträge eingehoben werden. Die betragliche Einschränkung des ersten Satzes gilt nicht für
  Bildungsaktivitäten von Erhaltern, die ausschließlich in Drittstaaten angeboten und durchgeführt werden.“
* **§ 2 Abs 4 FHG:** „Die Einhebung von pauschalierten Kostenbeiträgen für Materialien, Sachmittel und sonstige Serviceleistungen,
  die den laufenden, regulären Betrieb eines Studienganges betreffen, ist unzulässig. Darüber hinaus gehende, tatsächlich anfallende
  Kosten sind individuell zwischen Erhalter und Studierenden zu verrechnen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 13. 12. 2026: `ris.py judikatur "FHStG"` bei VwGH (25 Treffer, die zehn angesehenen betreffen §§ 3 bis 5, 10, 20, 21, 27),
VfGH (0 Treffer) und Justiz (2 Treffer zu § 18 FHStG). Keine Entscheidung betrifft § 2 Abs 2 oder Abs 4 FHG (Zählung der Fassung vor
2021 bei § 2 Abs 2: nicht eigens gesucht). Die Beträge der Vergangenheit sind nicht erhoben.

## Befunde

* **Der Höchstbetrag ist an der Grenze scharf (`grenze_hoechstbetrag`):** 363,36 Euro je Semester sind zulässig, 363,37 Euro nicht.
* **Derselbe Betrag wie im UG (`gleicher_betrag_wie_ug`, ausgewiesen):** Der Höchstbetrag von 36336 Cent stimmt mit dem Studienbeitrag
  nach § 91 UG im Modell (`UG.Studienbeitrag.beitragStandardCent`) überein; die beiden Bestimmungen stehen aber unabhängig nebeneinander,
  eine Verweisung zwischen ihnen gibt es nach dem Wortlaut nicht. Der Gleichlauf ist eine Beobachtung, keine gesetzliche Kopplung.
* **Drittstaaten: nur nach oben offen, nach Kosten begrenzt (`drittstaat_kostendeckend`):** Für die erfasste Gruppe gilt keine Betragsgrenze
  von 363,36 Euro, sondern die Grenze der Kostendeckung (Betrag höchstens Kosten je Semester). Die Kosten sind Eingabe.
* **Die Grenze des Satzes 1 gilt nicht für Bildungsaktivitäten ausschließlich in Drittstaaten (`ausschliesslichDrittstaat`):** Dann liefert das
  Modell `nichtGeregelt` (außer für die Drittstaatengruppe des Satzes 2: Satz 3 nimmt nur die Einschränkung „des ersten Satzes“ aus, dort bleibt die Kostendeckung), nicht `zulaessig`: Abs 2 sagt dazu nur, dass die Einschränkung nicht gilt, nicht, was stattdessen gilt.
* **Außerordentliche Studierende (`nichtGeregelt`):** Abs 2 nennt ordentliche Studierende; für außerordentliche (Hochschullehrgänge, einzelne
  Lehrveranstaltungen, § 4 Abs 3) regelt er nichts. Das Modell sagt `nichtGeregelt`, nie „zulässig“.
* **Pauschalierte Kostenbeiträge (`pauschaleUnzulaessig`):** Eine pauschalierte Einhebung für den regulären Betrieb ist unzulässig (Abs 4 Satz 1); Satz 2 (tatsächlich
  anfallende Mehrkosten individuell verrechnen) ist nicht modelliert.

## Nicht modelliert

* Die Personengruppenverordnung (wer unter die Personengruppen fällt, ist Eingabe `drittstaatOhnePersonengruppe`) und die Frage, ob eine
  Aufenthaltsberechtigung nach § 64 NAG vorliegt (`aufenthaltStudierende`, Eingabe).
* Was „kostendeckend“ im einzelnen heißt (Berechnung der Kosten je Semester); `kostenCent` ist Eingabe.
* Befreiungen und Ermäßigungen des Beitrags; Rückzahlung; der Beitrag nach dem HSG 2014 (siehe `HSG/Beitrag.lean`).
* Ob das „Kostendeckende“ Drittstaatenbeiträge zusätzlich zum Höchstbetrag zulässt oder nur für sie an dessen Stelle tritt (Satz 2 sagt
  „höchstens kostendeckende Beiträge“; das Modell setzt die Kostendeckung an die Stelle des Höchstbetrags, Lesung des Wortlauts).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.FHG.Beitrag

/-- Wer zahlt: nach § 4 Abs 2 und 3 FHG ordentliche oder außerordentliche Studierende. -/
inductive Studierende where
  /-- Fachhochschul-Bachelor- oder Masterstudiengang. -/
  | ordentlich
  /-- Hochschullehrgang oder einzelne Lehrveranstaltungen. -/
  | ausserordentlich
  deriving DecidableEq, Repr

/-- Ausgang der Prüfung eines Beitrags. -/
inductive Ergebnis where
  /-- Der Betrag liegt innerhalb der Grenze des § 2 Abs 2. -/
  | zulaessig
  /-- Der Betrag übersteigt die Grenze. -/
  | unzulaessig
  /-- Das Gesetz regelt diesen Fall hier nicht (außerordentliche Studierende; ausschließlich in Drittstaaten
      angebotene Bildungsaktivitäten). Nicht „zulässig“. -/
  | nichtGeregelt
  deriving DecidableEq, Repr

/-- § 2 Abs 2 Satz 1 FHG: Höchstbetrag je Semester in Cent (363,36 Euro). -/
def hoechstbetragCent : Nat := 36336

/-- Tatsachen zum Fall (alle Pflichtfelder, keine Voreinstellung). -/
structure Fall where
  /-- Ordentliche oder außerordentliche Studierende. -/
  studierende : Studierende
  /-- Die oder der Studierende ist Drittstaatsangehörige oder Drittstaatsangehöriger, fällt nicht unter die Personengruppen der
      Personengruppenverordnung (Eingabe) … -/
  drittstaatOhnePersonengruppe : Bool
  /-- … und verfügt über eine Aufenthaltsberechtigung für Studierende nach § 64 NAG. -/
  aufenthaltStudierende : Bool
  /-- Kosten je Semester in Cent (für die kostendeckende Grenze, Eingabe). -/
  kostenCent : Nat
  /-- Die Bildungsaktivität wird ausschließlich in Drittstaaten angeboten und durchgeführt (Satz 3). -/
  ausschliesslichDrittstaat : Bool
  deriving DecidableEq, Repr

/-- § 2 Abs 2 FHG: Prüfung des je Semester eingehobenen Beitrags `betragCent`. Reihenfolge: Satz 2 (Drittstaatsangehörige: Kostendeckung) vor Satz 3 (Ausnahme nur von der
    betraglichen Einschränkung „des ersten Satzes“, daher nicht von Satz 2) vor Satz 1. Außerordentliche Studierende nennt Abs 2 nicht (`nichtGeregelt`). -/
def pruefe (f : Fall) (betragCent : Nat) : Ergebnis :=
  match f.studierende with
  | .ausserordentlich => .nichtGeregelt
  | .ordentlich =>
    if f.drittstaatOhnePersonengruppe && f.aufenthaltStudierende then
      (if betragCent ≤ f.kostenCent then .zulaessig else .unzulaessig)
    else if f.ausschliesslichDrittstaat then .nichtGeregelt
    else
      (if betragCent ≤ hoechstbetragCent then .zulaessig else .unzulaessig)

/-- Ein Beispielfall: ordentliche Studierende aus dem EWR, im Inland. -/
def beispielInland : Fall where
  studierende := .ordentlich
  drittstaatOhnePersonengruppe := false
  aufenthaltStudierende := false
  kostenCent := 900000
  ausschliesslichDrittstaat := false

/-- Ein Beispielfall: ordentliche Studierende aus einem Drittstaat (nicht in der Personengruppenverordnung) mit
    Aufenthaltsberechtigung für Studierende; Kosten 9000 Euro je Semester. -/
def beispielDrittstaat : Fall := { beispielInland with drittstaatOhnePersonengruppe := true, aufenthaltStudierende := true }

/-- Grenze beidseitig (Satz 1): 363,36 Euro zulässig, 363,37 Euro nicht. -/
theorem grenze_hoechstbetrag :
    pruefe beispielInland 36336 = .zulaessig ∧ pruefe beispielInland 36337 = .unzulaessig := by decide

/-- Grenze beidseitig (Satz 2): Für die Drittstaatengruppe zählt die Kostendeckung: genau die Kosten sind zulässig, einen Cent mehr nicht. -/
theorem drittstaat_kostendeckend :
    pruefe beispielDrittstaat 900000 = .zulaessig ∧ pruefe beispielDrittstaat 900001 = .unzulaessig := by decide

/-- Ohne Aufenthaltsberechtigung für Studierende gilt die Gruppe nicht (Satz 2 verlangt beides): Dann bleibt es bei 363,36 Euro. -/
theorem drittstaat_ohne_aufenthalt :
    pruefe { beispielDrittstaat with aufenthaltStudierende := false } 36337 = .unzulaessig := by decide

/-- Außerordentliche Studierende und ausschließlich in Drittstaaten angebotene Aktivitäten: nicht geregelt, nie „zulässig“; die Drittstaatengruppe bleibt
    auch dann an die Kostendeckung gebunden (Satz 3 nennt nur „den ersten Satz“). -/
theorem nicht_geregelt_beispiele :
    pruefe { beispielInland with studierende := .ausserordentlich } 36337 = .nichtGeregelt ∧
    pruefe { beispielInland with ausschliesslichDrittstaat := true } 36337 = .nichtGeregelt ∧
    pruefe { beispielDrittstaat with ausschliesslichDrittstaat := true } 900001 = .unzulaessig := by decide

/-- Gleiche Zahl wie im UG (ausgewiesen: beide Definitionen nennen 36336; keine Verweisung im Gesetz). -/
theorem gleicher_betrag_wie_ug : hoechstbetragCent = AustrianLawLean.UG.Studienbeitrag.beitragStandardCent := rfl

/-- Satz: Für ordentliche Studierende ohne Besonderheit (nicht in der Drittstaatengruppe, nicht ausschließlich im Drittstaat)
    ist ein Betrag genau dann zulässig, wenn er höchstens 363,36 Euro beträgt. -/
theorem zulaessig_gdw_hoechstbetrag (f : Fall) (b : Nat) (h1 : f.studierende = .ordentlich)
    (h2 : f.ausschliesslichDrittstaat = false)
    (h3 : (f.drittstaatOhnePersonengruppe && f.aufenthaltStudierende) = false) :
    pruefe f b = .zulaessig ↔ b ≤ hoechstbetragCent := by
  simp [pruefe, h1, h2, h3]

/-- Monotonie: Was bei einem höheren Betrag zulässig ist, ist es bei einem niedrigeren auch. -/
theorem pruefe_mono (f : Fall) (b b' : Nat) (h : b ≤ b') (hz : pruefe f b' = .zulaessig) :
    pruefe f b = .zulaessig := by
  unfold pruefe at hz ⊢
  cases hs : f.studierende <;> simp [hs] at hz ⊢
  by_cases h2 : f.drittstaatOhnePersonengruppe = true ∧ f.aufenthaltStudierende = true
  · by_cases h3 : b' ≤ f.kostenCent
    · have hb : b ≤ f.kostenCent := by omega
      simp [h2, hb]
    · simp [h2, h3] at hz
  · by_cases h1 : f.ausschliesslichDrittstaat = true
    · simp [h1, h2] at hz
    · by_cases h3 : b' ≤ hoechstbetragCent
      · have hb : b ≤ hoechstbetragCent := by omega
        simp [h1, h2, hb]
      · simp [h1, h2, h3] at hz

/-- § 2 Abs 4 FHG: Ob ein Kostenbeitrag für den laufenden, regulären Betrieb eines Studienganges (Materialien, Sachmittel,
    Serviceleistungen) pauschaliert eingehoben wird: unzulässig. Satz 2 (individuelle Verrechnung der darüber hinausgehenden
    Kosten) ist nicht abgebildet. -/
def pauschaleUnzulaessig (pauschaliert regulaererBetrieb : Bool) : Bool :=
  pauschaliert && regulaererBetrieb

/-- Beispiele: Eine Pauschale für die laufende Kopierkarte ist unzulässig; eine individuelle Abrechnung der Exkursionskosten ist es nicht;
    eine pauschale Gebühr für einen Zusatzkurs außerhalb des regulären Betriebs ist von Abs 4 Satz 1 nicht erfasst (andere Bestimmungen
    nicht modelliert). -/
theorem pauschale_beispiele :
    pauschaleUnzulaessig true true = true ∧ pauschaleUnzulaessig false true = false ∧
    pauschaleUnzulaessig true false = false := by decide

end AustrianLawLean.FHG.Beitrag
