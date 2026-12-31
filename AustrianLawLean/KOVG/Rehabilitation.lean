import AustrianLawLean.KOVG.Fassungen
import AustrianLawLean.KOVG.Frist
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum

/-!
# Berufliche und soziale Maßnahmen für Kriegsbeschädigte (§§ 8, 21, 22, 22a und 22b KOVG 1957)

Fassung: RIS, geltende Fassung am 28. Dezember 2026, CC BY 4.0. Kriegsopferversorgungsgesetz 1957 (KOVG), BGBl.
Nr. 152/1957, Gesetzesnummer `10008166`: § 8 (`NOR12113128`), § 21 (`NOR40035571`),
§ 22 (`NOR40210393`), § 22a (`NOR40019701`), § 22b (`NOR40019702`).

## Geltungsbeginn

Die Regeln dieses Moduls sind die der heutigen Fassungen: § 8 seit 1. 1. 1998, § 21 seit 1. 1. 2003, § 22 seit 1. 1. 2020, §§ 22a und 22b seit
1. 1. 2002 (davor Beträge in Schilling). Für einen Stichtag davor antworten
die Funktionen auf `…Am` mit `none` (`KOVG.Fassungen.gilt`); die übrigen Funktionen prüfen keinen Tag.

Zitate:
* **§ 8 Abs 2 KOVG:** „Die Einschätzung nach Abs. 1 ist lediglich für die Zeit bis zum Ende des Monates vorzunehmen, in dem
  männliche Beschädigte das 65. und weibliche Beschädigte das 60. Lebensjahr vollenden.“
* **§ 21 Abs 4 KOVG:** „Für die Dauer der beruflichen Ausbildung gebührt dem Beschädigten, wenn er durch sie an der Ausübung
  einer ihm zumutbaren Erwerbstätigkeit gehindert ist, an Stelle der ihm zuerkannten Beschädigtenrente die Grundrente und
  Zusatzrente für Erwerbsunfähige.“
* **§ 21 Abs 4 Satz 2 KOVG:** „Jugendlichen Beschädigten, denen nach dem Austritt aus der Pflichtschulausbildung eine
  berufliche Ausbildung gemäß Abs. 1 bewilligt wird, ist auf deren Dauer die Grundrente bis zur Vollendung des 16.
  Lebensjahres auf 50 v. H., sodann bis zur Vollendung des 18. Lebensjahres auf 80 v. H. der Grundrente und Zusatzrente für
  Erwerbsunfähige zu erhöhen.“
* **§ 22 Abs 1 Satz 3 KOVG:** „Soll die berufliche Ausbildung mindestens fünf Monate dauern, so ist der Beschädigte auch nach
  den Vorschriften des Arbeitslosenversicherungsgesetzes 1977, BGBl. Nr. 609, in der Arbeitslosenversicherung pflichtversichert,
  wenn er nicht bereits auf Grund der Vorschriften des Arbeitslosenversicherungsgesetzes 1977 der
  Arbeitslosenversicherungspflicht unterliegt.“

## Lesarten

* **Vollendung eines Lebensjahres** (§§ 8 Abs 2, 21 Abs 4): wie im Repositorium (`Grundlagen/Lebensalter.lean`, VwGH
  95/08/0240) mit Ablauf des Tages vor dem Geburtstag. Wer an einem Monatsersten geboren ist, vollendet es im Vormonat.
* **§ 21 Abs 4 Satz 2** ist als Sonderregel für Jugendliche gelesen, die an die Stelle von Satz 1 tritt; „zu erhöhen“ als
  Anheben auf den Anteil an der Summe aus Grundrente und Zusatzrente für Erwerbsunfähige, nie unter die zuerkannte Rente. Ab dem
  18. Geburtstag gilt Satz 1.
* **Zuerkannte Zusatzrente** (§ 21 Abs 4 Satz 2): Nach dem Wortlaut ist „die Grundrente“ zu erhöhen; dann käme eine
  zuerkannte Zusatzrente dazu. Liest man den Satz als Vergleich der ganzen Rente, gebührt nur der höhere Betrag. Beides ist
  vertretbar; die Funktion antwortet nur, wo die Lesarten übereinstimmen (`kovg_jugend_offen`).

## Rechtsprechung

Abfrage Justiz, VwGH (je Paragraph) und VfGH (§§ 26, 28, 29) nach der Norm ‚KOVG‘, 28. 12. 2026, RIS-Webseite. Zu §§ 22a und 22b keine Treffer beim VwGH; zu § 21 sechs Treffer, zu § 8
327 (nur die Liste, nicht gelesen): Rechtsprechung zu § 8 ist nicht ausgewertet. Keine Entscheidung eingearbeitet.

## Nicht modelliert

* § 8 Abs 1: Wie die Minderung nach dem Beruf eingeschätzt wird (Berufskunde, ohne Verdienstverhältnisse): Eingabe.
* @nicht-modelliert 10008166/p21/abs2: Berufsberatungsgutachten des Arbeitsmarktservice (Verfahren).
* @nicht-modelliert 10008166/p21/abs3: Dauer nach dem Ausbildungsziel und Pflicht zur Mitwirkung.
* @nicht-modelliert 10008166/p21/abs6: Ersatz der unvermeidlichen Reisekosten (`KOVG.Orthopaedie` zu § 49).
* @nicht-modelliert 10008166/p22/abs4: kein Kranken- und Wochengeld aus der Versicherung nach Abs 1 (ohne Rechenregel).
* @nicht-modelliert 10008166/p22/abs1/satz2: Zugehörigkeit zu den Arten der Pensionsversicherung (Verweis auf das ASVG).
* @nicht-modelliert 10008166/p22/abs1/satz4: Ansprüche für die Folgen der Dienstbeschädigung bleiben unberührt (keine Rechenregel).
* @nicht-modelliert 10008166/p22/abs2: zuständiger Versicherungsträger.
* @nicht-modelliert 10008166/p22/abs3: Verweis auf ASVG und AlVG.
* @nicht-modelliert 10008166/p22/abs5: Beiträge zur Gänze vom Bund, Beitragsgrundlage nach § 44 Abs 6 lit a ASVG (nicht
  gerechnet).
* § 22a: Wie hoch der Zuschuss im Einzelfall ausfällt (Ermessen, wirtschaftliche Verhältnisse).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 8, 21, 22, 22a, 22b KOVG, Ausbildung, Versicherung und Zuschüsse | `kovg_jugend_mindestens`, `kovg_zuschuss_ohne_voraussetzung`
namespace AustrianLawLean.KOVG.Rehabilitation

open AustrianLawLean.Grundlagen AustrianLawLean.Grundlagen.Wertung

/-! ## Berufsbezogene Einschätzung (§ 8) -/

/-- Der erste Tag, an dem das Lebensjahr `jahre` nicht mehr läuft: der Tag vor dem Geburtstag ist der letzte (Lesart). -/
def vollendung (geburt : Datum) (jahre : Nat) : Datum := Datum.vortag (Datum.plusJahre geburt jahre)

/-- § 8 Abs 2 KOVG: Wird die berufsbezogene Einschätzung für den Monat `jahr`/`monat` noch vorgenommen? Bis zum Ende des
Monats, in dem Männer das 65. und Frauen das 60. Lebensjahr vollenden.
@key 10008166/p8/abs2 -/
def berufsbezogenImMonat (geburt : Datum) (maennlich : Bool) (jahr monat : Nat) : Bool :=
  let v := vollendung geburt (if maennlich then 65 else 60)
  decide (jahr * 12 + monat ≤ v.jahr * 12 + v.monat)

/-- § 8 Abs 1 KOVG: Ist die Minderung nach dem früheren oder zumutbaren Beruf höher als die allgemeine nach § 7, so wird nach
dem Beruf eingeschätzt, aber nur bis zur Altersgrenze des Abs 2. Die beiden Werte sind Eingaben in vH.
@key 10008166/p8/abs1 -/
def einschaetzung (allgemein beruf : Nat) (geburt : Datum) (maennlich : Bool) (jahr monat : Nat) : Nat :=
  if berufsbezogenImMonat geburt maennlich jahr monat then max allgemein beruf else allgemein

/-- § 8: nie weniger als die allgemeine Einschätzung nach § 7. -/
theorem kovg_beruf_nie_schlechter (a b : Nat) (g : Datum) (m : Bool) (j mo : Nat) : a ≤ einschaetzung a b g m j mo := by
  unfold einschaetzung
  split
  · exact Nat.le_max_left a b
  · exact Nat.le_refl a

example : (50 : Nat) ≤ einschaetzung 50 70 ⟨1962, 5, 10⟩ true 2026 12 := kovg_beruf_nie_schlechter _ _ _ _ _ _

/-- § 8 Abs 2: die Grenze. Ein am 10. Mai 1962 geborener Mann vollendet das 65. Lebensjahr im Mai 2027; wer am 1. Mai
geboren ist, schon im April. Frauen: fünf Jahre früher. -/
theorem kovg_beruf_grenze :
    einschaetzung 50 70 ⟨1962, 5, 10⟩ true 2027 5 = 70 ∧ einschaetzung 50 70 ⟨1962, 5, 10⟩ true 2027 6 = 50 ∧
    einschaetzung 50 70 ⟨1962, 5, 1⟩ true 2027 4 = 70 ∧ einschaetzung 50 70 ⟨1962, 5, 1⟩ true 2027 5 = 50 ∧
    einschaetzung 50 70 ⟨1967, 5, 10⟩ false 2027 5 = 70 ∧ einschaetzung 50 70 ⟨1967, 5, 10⟩ false 2027 6 = 50 ∧
    einschaetzung 80 70 ⟨1967, 5, 10⟩ false 2027 5 = 80 := by decide +kernel

/-! ## Berufliche Ausbildung (§ 21) -/

/-- § 21 Abs 1 KOVG: Anspruch auf unentgeltliche Ausbildung, wenn der Beschädigte wegen der Dienstbeschädigung eine begonnene
Ausbildung nicht fortsetzen oder seinen bisherigen oder einen zumutbaren anderen Beruf nicht ausüben kann.
@key 10008166/p21/abs1 -/
def ausbildungAnspruch (ausbildungNichtFortsetzbar berufNichtAusuebbar : Wertung) : Wertung :=
  Wertung.oder ausbildungNichtFortsetzbar berufNichtAusuebbar

/-- § 21 Abs 1: Schon eine der beiden Voraussetzungen genügt. -/
theorem kovg_ausbildung_eine_genuegt (b : Wertung) : ausbildungAnspruch .ja b = .ja ∧ ausbildungAnspruch b .ja = .ja := by
  cases b <;> decide

example : ausbildungAnspruch .ja .nein = .ja := (kovg_ausbildung_eine_genuegt .nein).1

/-- § 21 Abs 4 Satz 2, erste Lesart (Wortlaut ‚die Grundrente … zu erhöhen‘): Nur die Grundrente wird auf den Anteil
angehoben, eine zuerkannte Zusatzrente kommt dazu. Beträge in Cent je Monat; `anteil`: 50 oder 80 v. H. der Grundrente und
Zusatzrente für Erwerbsunfähige. -/
def jugendNurGrundrente (grundrente zusatzrente anteil : Nat) : Nat := max grundrente anteil + zusatzrente

/-- § 21 Abs 4 Satz 2, zweite Lesart: Die ganze zuerkannte Rente wird mit dem Anteil verglichen, der höhere Betrag gebührt. -/
def jugendGanzeRente (grundrente zusatzrente anteil : Nat) : Nat := max (grundrente + zusatzrente) anteil

/-- § 21 Abs 4 Satz 1 und 2 KOVG: Die Rente in Cent je Monat während der Ausbildung. `grundrente` und `zusatzrente`: die
zuerkannte Beschädigtenrente, getrennt; `euRente`: Grundrente und Zusatzrente für Erwerbsunfähige zusammen; `alterJahre`:
vollendete Lebensjahre; `jugendlichNachPflichtschule`: die Ausbildung wurde nach dem Austritt aus der Pflichtschule bewilligt.
Für diese Jugendlichen unter 18 nimmt das Modell Satz 2 als Sonderregel anstelle von Satz 1 (**Lesart**;
`kovg_jugend_lesart` zeigt den Unterschied). Ob Satz 2 nur die Grundrente anhebt oder die ganze Rente vergleicht, ist offen:
`none`, wenn die beiden Lesarten verschieden ausgehen (`kovg_jugend_offen`).
@key 10008166/p21/abs4 -/
def renteWaehrendAusbildung (gehindert jugendlichNachPflichtschule : Bool) (alterJahre grundrente zusatzrente euRente : Nat) :
    Option Nat :=
  if jugendlichNachPflichtschule && decide (alterJahre < 18) then
    let anteil := euRente * (if alterJahre < 16 then 50 else 80) / 100
    if jugendNurGrundrente grundrente zusatzrente anteil = jugendGanzeRente grundrente zusatzrente anteil then
      some (jugendGanzeRente grundrente zusatzrente anteil)
    else none
  else if gehindert then some euRente
  else some (grundrente + zusatzrente)

/-- § 21 Abs 4 Satz 2: Die Lesarten weichen ab genau dann, wenn eine Zusatzrente zuerkannt ist und die Grundrente unter dem
Anteil liegt. -/
theorem kovg_jugend_offen (g : Bool) (a gr z eu : Nat) (ha : a < 18) :
    renteWaehrendAusbildung g true a gr z eu = none ↔ 0 < z ∧ gr < eu * (if a < 16 then 50 else 80) / 100 := by
  unfold renteWaehrendAusbildung jugendNurGrundrente jugendGanzeRente
  simp only [Bool.true_and, ha, decide_true, ite_true]
  generalize eu * (if a < 16 then 50 else 80) / 100 = s
  split
  · constructor
    · intro h; cases h
    · intro h; omega
  · constructor
    · intro _; omega
    · intro _; rfl

/-- § 21 Abs 4 Satz 2: Jede ausgegebene Rente Jugendlicher ist mindestens die zuerkannte. -/
theorem kovg_jugend_mindestens (g : Bool) (a gr z eu r : Nat) (ha : a < 18)
    (h : renteWaehrendAusbildung g true a gr z eu = some r) : gr + z ≤ r := by
  unfold renteWaehrendAusbildung jugendGanzeRente at h
  simp only [Bool.true_and, ha, decide_true, ite_true] at h
  generalize eu * (if a < 16 then 50 else 80) / 100 = s at h
  split at h
  · cases h
    exact Nat.le_max_left _ _
  · cases h

example : 30000 + 0 ≤ 50000 := kovg_jugend_mindestens false 15 30000 0 100000 50000 (by decide) (by decide)

/-- § 21 Abs 4: Die Lesart am Beispiel: Ein gehinderter Fünfzehnjähriger bekommt im Modell die Hälfte nach Satz 2, nicht die
volle Rente für Erwerbsunfähige nach Satz 1. -/
theorem kovg_jugend_lesart :
    renteWaehrendAusbildung true true 15 30000 0 100000 = some 50000 ∧
    renteWaehrendAusbildung true false 15 30000 0 100000 = some 100000 := by
  decide

/-- § 21 Abs 4 Satz 2: Beispiele. Mit 300 Euro Grundrente, 200 Euro Zusatzrente und 1 000 Euro Rente für Erwerbsunfähige gibt
die eine Lesart 700 Euro, die andere 500 Euro. -/
example : jugendNurGrundrente 30000 20000 50000 = 70000 ∧ jugendGanzeRente 30000 20000 50000 = 50000 ∧
    renteWaehrendAusbildung false true 15 30000 20000 100000 = none ∧
    renteWaehrendAusbildung false true 15 60000 20000 100000 = some 80000 ∧
    renteWaehrendAusbildung false true 17 80000 20000 100000 = some 100000 := by decide

/-- § 21 Abs 4: die Grenzen 16 und 18; ohne Hinderung bleibt die zuerkannte Rente. -/
theorem kovg_ausbildungsrente_grenzen :
    renteWaehrendAusbildung true true 16 30000 0 100000 = some 80000 ∧
    renteWaehrendAusbildung true true 17 90000 0 100000 = some 90000 ∧
    renteWaehrendAusbildung true true 18 30000 0 100000 = some 100000 ∧
    renteWaehrendAusbildung false false 40 30000 20000 100000 = some 50000 ∧
    renteWaehrendAusbildung true false 40 30000 20000 100000 = some 100000 := by decide

/-- § 21 Abs 5 Satz 2 KOVG: Entgelt aus dem Ausbildungsbetrieb wird auf die Gebührnisse nach Abs 4 angerechnet.
@key 10008166/p21/abs5 -/
def auszahlungNachAnrechnung (gebuehrnisseCent entgeltCent : Nat) : Nat := gebuehrnisseCent - entgeltCent

/-- § 21 Abs 5: Mehr Entgelt ergibt nie eine höhere Auszahlung; ab Deckung bleibt nichts. -/
theorem kovg_anrechnung_monoton (g e₁ e₂ : Nat) (h : e₁ ≤ e₂) :
    auszahlungNachAnrechnung g e₂ ≤ auszahlungNachAnrechnung g e₁ ∧ (g ≤ e₂ → auszahlungNachAnrechnung g e₂ = 0) := by
  unfold auszahlungNachAnrechnung; omega

example : auszahlungNachAnrechnung 100000 60000 ≤ auszahlungNachAnrechnung 100000 20000 :=
  (kovg_anrechnung_monoton 100000 20000 60000 (by decide)).1

/-! ## Versicherung während der Ausbildung (§ 22) -/

/-- Die Zweige der Versicherung nach § 22 Abs 1. -/
inductive Zweig where
  | kranken
  | pension
  | unfall
  | arbeitslosen
  deriving DecidableEq, Repr

/-- § 22 Abs 1 KOVG: Begründet die Ausbildung in diesem Zweig eine Pflichtversicherung nach dem KOVG? Nicht, soweit schon
auf Grund anderer Vorschriften eine besteht (`schonVersichert`). In der Arbeitslosenversicherung nur, wenn die Ausbildung
mindestens fünf Monate dauern soll (`geplantMonate`).
@key 10008166/p22/abs1/satz1
@key 10008166/p22/abs1/satz3 -/
def pflichtversichert (z : Zweig) (schonVersichert : Bool) (geplantMonate : Nat) : Bool :=
  !schonVersichert && (z != .arbeitslosen || decide (5 ≤ geplantMonate))

/-- § 22 Abs 1: vier Monate reichen für die Arbeitslosenversicherung nicht, fünf schon; die anderen Zweige hängen nicht an der
Dauer. -/
theorem kovg_alv_fuenf_monate :
    pflichtversichert .arbeitslosen false 4 = false ∧ pflichtversichert .arbeitslosen false 5 = true ∧
    pflichtversichert .kranken false 1 = true ∧ pflichtversichert .pension true 12 = false := by decide

/-! ## Zuschüsse (§§ 22a, 22b): Ermessen mit Höchstgrenzen -/

/-- Die fünf Zuschüsse der §§ 22a und 22b. Die Behörde „kann“ sie gewähren. -/
inductive Zuschuss where
  /-- § 22a Z 1: an den Beschädigten bis zum vollen betriebsüblichen Entgelt, längstens vier Jahre. -/
  | einarbeitungBeschaedigter
  /-- § 22a Z 2: an den Dienstgeber, der das volle Entgelt zahlt, längstens vier Jahre. -/
  | einarbeitungDienstgeber
  /-- § 22a Z 3: zur Gründung einer selbständigen Erwerbstätigkeit, bis 7 267,28 Euro. -/
  | gruendung
  /-- § 22b Z 1: zur Lenkerberechtigung, bis 508,71 Euro. -/
  | lenkerberechtigung
  /-- § 22b Z 2: zur Wohnungsadaptierung bei Rollstuhlgebrauch, bis 10 900,93 Euro. -/
  | wohnung
  deriving DecidableEq, Repr

/-- Die betragsmäßige Höchstgrenze in Cent, soweit das Gesetz eine nennt.
@key 10008166/p22a/t1
@key 10008166/p22b/t1 -/
def hoechstbetragCent : Zuschuss → Option Nat
  | .gruendung => some 726728
  | .lenkerberechtigung => some 50871
  | .wohnung => some 1090093
  | .einarbeitungBeschaedigter => none
  | .einarbeitungDienstgeber => none

/-- Die Höchstdauer in Monaten (§ 22a Z 1 und 2: „längstens aber für vier Jahre“). -/
def hoechstdauerMonate : Zuschuss → Option Nat
  | .einarbeitungBeschaedigter => some 48
  | .einarbeitungDienstgeber => some 48
  | _ => none

/-- Die Antwort zu einem begehrten Zuschuss: ausgeschlossen oder im Ermessen der Behörde; nie ein Anspruch. -/
inductive Zusage where
  | ausgeschlossen
  | ermessen
  deriving DecidableEq, Repr

/-- §§ 22a, 22b KOVG: Ein Zuschuss scheidet aus, wenn seine Voraussetzung fehlt (`voraussetzung`, die Tatsachen der jeweiligen
Ziffer), der begehrte Betrag über der Höchstgrenze oder die begehrte Dauer über vier Jahren liegt; sonst entscheidet die Behörde.
@key 10008166/p22a/z1
@key 10008166/p22a/z2
@key 10008166/p22a/z3
@key 10008166/p22b/z1
@key 10008166/p22b/z2 -/
def zusage (z : Zuschuss) (voraussetzung : Bool) (betragCent dauerMonate : Nat) : Zusage :=
  if !voraussetzung then .ausgeschlossen
  else if (match hoechstbetragCent z with | some h => decide (h < betragCent) | none => false) then .ausgeschlossen
  else if (match hoechstdauerMonate z with | some d => decide (d < dauerMonate) | none => false) then .ausgeschlossen
  else .ermessen

/-- §§ 22a, 22b: Die Höchstgrenzen auf den Cent und den Monat; `ausgeschlossen` heißt nur, dass so viel nicht gewährt werden
kann. -/
theorem kovg_zuschuss_grenzen :
    zusage .lenkerberechtigung true 50871 0 = .ermessen ∧ zusage .lenkerberechtigung true 50872 0 = .ausgeschlossen ∧
    zusage .wohnung true 1090093 0 = .ermessen ∧ zusage .wohnung true 1090094 0 = .ausgeschlossen ∧
    zusage .gruendung true 726728 0 = .ermessen ∧ zusage .gruendung true 726729 0 = .ausgeschlossen ∧
    zusage .einarbeitungDienstgeber true 100000 48 = .ermessen ∧ zusage .einarbeitungBeschaedigter true 100000 49 = .ausgeschlossen ∧
    zusage .wohnung false 1 0 = .ausgeschlossen := by decide

/-- §§ 22a, 22b: Ohne die Voraussetzung der Ziffer gibt es nichts. -/
theorem kovg_zuschuss_ohne_voraussetzung (z : Zuschuss) (b d : Nat) : zusage z false b d = .ausgeschlossen := rfl

example : zusage .gruendung false 1 0 = .ausgeschlossen := kovg_zuschuss_ohne_voraussetzung _ _ _

/-! ## Zum Stichtag -/

/-- § 8: `einschaetzung` zum Stichtag (Tag, für den gefragt wird): `none`, wenn der Stichtag oder der gefragte Monat vor der
heutigen Fassung liegt. -/
def einschaetzungAm (stichtag : Grundlagen.Datum) (allgemein beruf : Nat) (geburt : Datum) (maennlich : Bool) (jahr monat : Nat) : Option Nat :=
  if Datum.lt ⟨jahr, monat, 1⟩ (Fassungen.seit .p8) then none
  else Fassungen.gilt .p8 stichtag (einschaetzung allgemein beruf geburt maennlich jahr monat)

example : einschaetzungAm ⟨1997, 12, 31⟩ 40 60 ⟨1970, 5, 5⟩ true 1997 12 = none := by decide

/-- § 21 Abs 4: `renteWaehrendAusbildung` zum Stichtag (Tag, für den gefragt wird): `none` vor der heutigen Fassung,
`some none`, wenn die beiden Lesarten des Satzes 2 verschieden ausgehen. -/
def renteWaehrendAusbildungAm (stichtag : Grundlagen.Datum) (gehindert jugendlichNachPflichtschule : Bool)
    (alterJahre grundrente zusatzrente euRente : Nat) : Option (Option Nat) :=
  Fassungen.gilt .p21 stichtag
    (renteWaehrendAusbildung gehindert jugendlichNachPflichtschule alterJahre grundrente zusatzrente euRente)

example : renteWaehrendAusbildungAm ⟨2002, 12, 31⟩ true false 40 30000 0 100000 = none ∧
    renteWaehrendAusbildungAm ⟨2003, 1, 1⟩ false true 15 30000 20000 100000 = some none ∧
    renteWaehrendAusbildungAm ⟨2003, 1, 1⟩ true false 40 30000 0 100000 = some (some 100000) := by decide

/-- § 22 Abs 1: `pflichtversichert` zum Stichtag (Tag, für den gefragt wird): `none` vor der heutigen Fassung. -/
def pflichtversichertAm (stichtag : Grundlagen.Datum) (z : Zweig) (schonVersichert : Bool) (geplantMonate : Nat) : Option Bool :=
  Fassungen.gilt .p22 stichtag (pflichtversichert z schonVersichert geplantMonate)

example : pflichtversichertAm ⟨2019, 12, 31⟩ .arbeitslosen false 5 = none := by decide

/-- §§ 22a, 22b: `zusage` zum Stichtag (Tag, für den gefragt wird): `none` vor der heutigen Fassung. -/
def zusageAm (stichtag : Grundlagen.Datum) (z : Zuschuss) (voraussetzung : Bool) (betragCent dauerMonate : Nat) : Option Zusage :=
  Fassungen.gilt .p22a stichtag (zusage z voraussetzung betragCent dauerMonate)

end AustrianLawLean.KOVG.Rehabilitation
