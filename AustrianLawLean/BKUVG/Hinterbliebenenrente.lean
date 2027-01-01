import AustrianLawLean.ASVG.HinterbliebeneUnfall214
import AustrianLawLean.BKUVG.Versehrtenrente
import AustrianLawLean.Grundlagen.Datum

/-!
# Beamten-Kranken- und Unfallversicherung: Hinterbliebenenleistungen aus der Unfallversicherung (§§ 111, 112, 115, 116 B-KUVG)

Fassung: Gesetzesnummer `10008215`. RIS, geltende Fassung am 1. Jänner 2027, CC BY 4.0. Beamten-Kranken- und Unfallversicherungsgesetz (B-KUVG):
§ 111 (`NOR40114677`), § 112 (`NOR12095598`), § 115 (`NOR12095601`), § 116 (`NOR12095602`). Personenkreis: nach diesem Gesetz Unfallversicherte; für § 1 Abs 1 Z 25 bis 37 gilt nach § 117 das ASVG.

Zitate:
* **§ 111 Abs 1 und 2:** „Wurde durch einen Dienstunfall oder eine Berufskrankheit der Tod des Versehrten verursacht, gebührt ein Teilersatz der Bestattungskosten aus der Unfallversicherung.“
  und „Der Teilersatz der Bestattungskosten gebührt in der Höhe der Bemessungsgrundlage.“
* **§ 111 Abs 3 Sätze 1 und 3:** „Der Betrag nach Abs. 2 wird an den gezahlt, der die Kosten der Bestattung getragen hat.“ und „Fehlen solche Berechtigte, so verbleibt der Überschuß der Versicherungsanstalt.“
* **§ 112 Abs 1:** „Wurde der Tod des (der) Versicherten durch einen Dienstunfall oder eine Berufskrankheit verursacht, so gebührt der Witwe (dem Witwer) bis zu ihrem (seinem) Tod oder ihrer (seiner)
  Wiederverheiratung eine Witwen(Witwer)rente von 20 vH der Bemessungsgrundlage.“
* **§ 112 Abs 2:** „Solange die im Abs. 1 bezeichnete anspruchsberechtigte Person durch Krankheit oder Gebrechen wenigstens die Hälfte ihrer Erwerbsfähigkeit verloren oder wenn die Witwe das 60.,
  der Witwer das 65. Lebensjahr vollendet hat, beträgt die Witwen(Witwer)rente 40 vH der Bemessungsgrundlage. Die Erhöhung der Witwen(Witwer)rente wegen Minderung der Erwerbsfähigkeit wird nur gewährt,
  wenn diese länger als drei Monate bestanden hat.“
* **§ 112 Abs 3:** „Der Witwe (Dem Witwer) des (der) Verstorbenen, die (der) sich wiederverehelicht hat, gebührt eine Abfertigung in der Höhe des 35-fachen der nach Abs. 1 zu bemessenden Witwen(Witwer)rente.“
* **§ 112 Abs 5:** „Das Wiederaufleben des Anspruches tritt mit der Auflösung oder Nichtigerklärung der letzten Ehe, frühestens jedoch zweieinhalb Jahre nach dem seinerzeitigen Erlöschen des Anspruches
  auf die Witwen(Witwer)rente ein.“
* **§ 115 Abs 2:** „Die Waisenrente beträgt für jedes einfach verwaiste Kind 20 v. H., für jedes doppelt verwaiste Kind 30 v. H. der Bemessungsgrundlage.“
* **§ 116:** „Die Hinterbliebenenrenten nach Empfängern von Versehrtenrenten dürfen zusammen das Ausmaß der Versehrtenrente (zuzüglich einer allfälligen Zusatzrente) nicht übersteigen.
  Alle Hinterbliebenenrenten dürfen zusammen 80. v. H. der Bemessungsgrundlage nicht übersteigen. Sie sind innerhalb des Höchstausmaßes verhältnismäßig zu kürzen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur "B-KUVG §111"`, `"B-KUVG §112"`, `"B-KUVG §115"`, `"B-KUVG §116"` beim Obersten Gerichtshof und beim Verwaltungsgerichtshof: Treffer nur zu § 115 (ein Rechtssatz des OGH); zu §§ 111, 112 und 116 keine.
* **OGH RS0084457 (ECLI:AT:OGH0002:1981:RS0084457), zu § 115 Abs 2 B-KUVG:** »Aus den in diesen Gesetzesstellen normierten höheren Sätzen für doppelt verwaiste Kinder, die auch dann zu gewähren sind, wenn der zweite Elternteil nicht sozialversichert war, ergibt sich, daß die Leistungen
  der Versicherungsträger zur Waisenversorgung nicht nur den Ausgleich des Entfalles des Arbeitseinkommens des getöteten Versicherten bezwecken, sondern schlechthin der erhöhten Hilfsbedürftigkeit verwaister Kinder Rechnung tragen sollen.« Das Modell fragt deshalb nicht, ob der zweite Elternteil sozialversichert war:
  Ob ein Kind doppelt verwaist ist, ist Eingabe von `waisenrente`.

## Befunde

* **Witwenrente 20 oder 40 v. H. (`witwenrente_zwanzig_oder_vierzig`):** Grundsätzlich 20 v. H. der Bemessungsgrundlage; 40 v. H. bei Verlust von mindestens der Hälfte der Erwerbsfähigkeit (nach länger als drei Monaten) oder mit 60 (Witwe) beziehungsweise 65 (Witwer) Jahren. Der Altersvorsprung der Witwe um fünf Jahre steht im Gesetz (`witwe_fuenf_jahre_frueher`).
* **Abfertigung bei Wiederverheiratung (`abfertigung_35_fache`):** das 35-fache der Rente nach Abs 1, also 7 Bemessungsgrundlagen; die erhöhte Rente nach Abs 2 zählt nicht.
* **Wiederaufleben frühestens nach zweieinhalb Jahren (`wiederaufleben_nach_30_monaten`):** Lesart des Zeitpunkts als Datum plus 30 Monate (Klemmregel), nicht gesetzlich geregelt.
* **Waisenrente 20 oder 30 v. H. (`waisenrente_einfach_doppelt`):** je Kind unter 18 Jahren.
* **Höchstausmaß (`kuerzung_innerhalb_hoechstausmass`, `kuerzung_nie_mehr`):** Alle Hinterbliebenenrenten zusammen höchstens 80 v. H. der Bemessungsgrundlage; sonst verhältnismäßig gekürzt. Die Kürzung erhöht keine einzelne Rente.
* **Teilersatz der Bestattungskosten (`bestattung_teilersatz`):** in der Höhe der Bemessungsgrundlage an den, der die Kosten getragen hat; ein Überschuss geht an bezugsberechtigte Angehörige oder verbleibt der Anstalt.

Als „ausgewiesen“ gekennzeichnete Befunde entfalten nur die Definition (`decide` oder Umformung der Definition); sie sind keine zusätzliche Aussage über das Gesetz. Mehr als die Definition zeigen: `kuerzung_nie_mehr`, `kuerzung_innerhalb_hoechstausmass`, `wiederaufleben_nicht_frueher` und die Beispiele.

**Annahmen und Lesarten:**
* Rundung: Die gekürzte Einzelrente wird auf Cent abgerundet (Lesart); der Wortlaut „verhältnismäßig“ sagt nichts zur Rundung. Dadurch kann die Summe der gekürzten Renten um wenige Cent unter dem Höchstausmaß bleiben.
* Das Höchstausmaß nach Satz 1 (Versehrtenrente samt Zusatzrente) wird nur geprüft, wenn ein Versehrtenrentenbezug vorlag (`versehrtenrente`); es gilt dann als zusätzliche Grenze neben 80 v. H.
* Die Bemessungsgrundlage ist Eingabe in Cent je Monat.
* Bestattungskosten: Das Modell rechnet den Überschuss als Differenz aus Teilersatz und tatsächlich getragenen Kosten, abgerundet auf null; die Reihenfolge der weiteren Berechtigten ist nicht modelliert.

## Nicht modelliert

* @nicht-modelliert 10008215/p111/abs5: Zuschuss zur Überführung oder Übernahme der Kosten liegt im Ermessen der Anstalt; sie ist eine Kann-Leistung ohne Anspruch.
* @nicht-modelliert 10008215/p112/abs6/satz3: Ermittlung des Einkommens aus einem land(forst)wirtschaftlichen Betrieb nach § 292 Abs 5 und 7 ASVG; die Einkünfte sind Eingabe.
* Renten der früheren Ehegatten, Eheschließung nach dem Versicherungsfall und eingetragene Partner (§§ 113 bis 114a, `BKUVG.UvHinterbliebene`).
* Erlöschen der Waisenrente und Ruhen.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 111, 112, 115, 116 B-KUVG (Bestattungskosten, Witwen(Witwer)rente, Waisenrente, Höchstausmaß) | `witwenrente_zwanzig_oder_vierzig`, `witwe_fuenf_jahre_frueher`, `erhoehung_braucht_drei_monate`, `abfertigung_35_fache`, `wiederaufleben_nach_30_monaten`, `waisenrente_einfach_doppelt`, `kuerzung_nie_mehr`, `kuerzung_innerhalb_hoechstausmass`, `bestattung_teilersatz`, `bkuvg_115_anspruch`, `bkuvg_111_rang`, `bkuvg_112_wiederaufleben`

namespace AustrianLawLean.BKUVG.Hinterbliebenenrente

open AustrianLawLean.Grundlagen

/-- Geschlecht der Witwe beziehungsweise des Witwers (für die Altersgrenze des § 112 Abs 2). -/
inductive Hinterbliebener where
  /-- Witwe: Altersgrenze 60 Jahre. -/
  | witwe
  /-- Witwer: Altersgrenze 65 Jahre. -/
  | witwer
  deriving DecidableEq, Repr

/-- § 112 Abs 2: Altersgrenze für die erhöhte Rente in Jahren (Witwe 60, Witwer 65). -/
def altersgrenze : Hinterbliebener → Nat
  | .witwe => 60
  | .witwer => 65

/-- § 112 Abs 1: die Witwen(Witwer)rente in Cent je Monat: 20 v. H. der Bemessungsgrundlage `bgl`, abgerundet (Lesart).
    @key p112/abs1 -/
def witwenrenteBasis (bgl : Nat) : Nat := bgl * 20 / 100

/-- § 112 Abs 2: Ist die erhöhte Rente von 40 v. H. zu gewähren? `alter` ganze Lebensjahre, `mdeHaelfte` Erwerbsfähigkeit um mindestens die Hälfte verloren,
    `laengerAlsDreiMonate` diese Minderung bestand länger als drei Monate (nur dann gilt die Erhöhung).
    @key p112/abs2/satz2 -/
def erhoeht (h : Hinterbliebener) (alter : Nat) (mdeHaelfte laengerAlsDreiMonate : Bool) : Bool :=
  decide (altersgrenze h ≤ alter) || (mdeHaelfte && laengerAlsDreiMonate)

/-- § 112 Abs 1 und 2: die laufende Witwen(Witwer)rente in Cent je Monat: 20 v. H., bei erhöhter Rente 40 v. H. der Bemessungsgrundlage (abgerundet, Lesart).
    @key p112/abs2/satz1 -/
def witwenrente (bgl : Nat) (h : Hinterbliebener) (alter : Nat) (mdeHaelfte laengerAlsDreiMonate : Bool) : Nat :=
  if erhoeht h alter mdeHaelfte laengerAlsDreiMonate then bgl * 40 / 100 else witwenrenteBasis bgl

/-- § 112 Abs 3: die Abfertigung bei Wiederverheiratung, das 35-fache der Rente nach Abs 1 (nicht der erhöhten Rente).
    @key p112/abs3 -/
def abfertigung (bgl : Nat) : Nat := 35 * witwenrenteBasis bgl

/-- Befund (ausgewiesen: entfaltet die Definition): Die Witwen(Witwer)rente beträgt 20 oder 40 v. H. der Bemessungsgrundlage. -/
theorem witwenrente_zwanzig_oder_vierzig (bgl : Nat) (h : Hinterbliebener) (alter : Nat) (a b : Bool) :
    witwenrente bgl h alter a b = bgl * 20 / 100 ∨ witwenrente bgl h alter a b = bgl * 40 / 100 := by
  unfold witwenrente witwenrenteBasis
  split <;> simp

/-- Befund: Die Witwe erreicht die Altersgrenze fünf Jahre früher als der Witwer: Eine 62-jährige Witwe hat die erhöhte Rente, ein 62-jähriger Witwer nicht (ohne Minderung der Erwerbsfähigkeit). -/
theorem witwe_fuenf_jahre_frueher :
    erhoeht .witwe 62 false false = true ∧ erhoeht .witwer 62 false false = false ∧ erhoeht .witwer 65 false false = true := by
  decide

/-- Befund (ausgewiesen: entfaltet die Definition): Die Erhöhung wegen Minderung der Erwerbsfähigkeit gilt nur, wenn diese länger als drei Monate bestand: Ohne diese Dauer bleibt es bei 20 v. H. -/
theorem erhoehung_braucht_drei_monate (bgl alter : Nat) (h : Hinterbliebener) (h' : alter < altersgrenze h) :
    witwenrente bgl h alter true false = witwenrenteBasis bgl := by
  have : erhoeht h alter true false = false := by
    simp [erhoeht]; omega
  simp [witwenrente, this]

/-- Befund (ausgewiesen: entfaltet die Definition): Die erhöhte Rente ist nie niedriger als die Grundrente. -/
theorem erhoeht_nie_weniger (bgl : Nat) (h : Hinterbliebener) (alter : Nat) (a b : Bool) :
    witwenrenteBasis bgl ≤ witwenrente bgl h alter a b := by
  unfold witwenrente witwenrenteBasis
  split <;> omega

/-- Befund: Die Abfertigung ist das 35-fache der Rente nach Abs 1, also (bis auf die Rundung) sieben Bemessungsgrundlagen: höchstens `7 * bgl`, und unter `7 * bgl` um höchstens `35` Cent. -/
theorem abfertigung_35_fache (bgl : Nat) :
    abfertigung bgl = 35 * witwenrenteBasis bgl ∧ abfertigung bgl ≤ 7 * bgl ∧ 7 * bgl < abfertigung bgl + 35 := by
  unfold abfertigung witwenrenteBasis
  refine ⟨rfl, ?_, ?_⟩ <;> omega

/-- § 112 Abs 5 (Lesart): frühester Zeitpunkt des Wiederauflebens: zweieinhalb Jahre (30 Monate) nach dem Erlöschen des Anspruchs (Klemmregel für den Monatsletzten).
    @key p112/abs5 -/
def wiederauflebenFruehestens (erloschen : Datum) : Datum := erloschen.plusMonate 30

/-- Befund: Das Wiederaufleben liegt immer 30 Monate nach dem Erlöschen oder später (Lesart: Datum plus 30 Monate): Beispiel Erlöschen am 31. Oktober 2024: frühestens 30. April 2027; am 29. Februar 2024: 29. August 2026. -/
theorem wiederaufleben_nach_30_monaten :
    wiederauflebenFruehestens ⟨2024, 10, 31⟩ = ⟨2027, 4, 30⟩ ∧ wiederauflebenFruehestens ⟨2024, 2, 29⟩ = ⟨2026, 8, 29⟩ := by
  decide +kernel

/-- Ist das Wiederaufleben am Tag `aufloesung` (Auflösung der letzten Ehe) schon wirksam? Der Anspruch lebt mit der Auflösung auf, frühestens zweieinhalb Jahre nach dem Erlöschen: der spätere der beiden Tage. -/
def wiederaufleben (erloschen aufloesung : Datum) : Datum :=
  if Datum.le (wiederauflebenFruehestens erloschen) aufloesung then aufloesung else wiederauflebenFruehestens erloschen

/-- Befund: Das Wiederaufleben tritt nie vor der Auflösung der Ehe und nie vor Ablauf der 30 Monate ein. -/
theorem wiederaufleben_nicht_frueher (erloschen aufloesung : Datum) :
    Datum.le aufloesung (wiederaufleben erloschen aufloesung) = true ∧
    Datum.le (wiederauflebenFruehestens erloschen) (wiederaufleben erloschen aufloesung) = true := by
  have hrefl : ∀ d : Datum, Datum.le d d = true := by
    intro d
    simp [Datum.le]
  unfold wiederaufleben
  by_cases h : Datum.le (wiederauflebenFruehestens erloschen) aufloesung = true
  · simp [h, hrefl]
  · have h' : Datum.le (wiederauflebenFruehestens erloschen) aufloesung = false := by simpa using h
    simp only [h', Bool.false_eq_true, ↓reduceIte]
    refine ⟨?_, hrefl _⟩
    simp [Datum.le] at h' ⊢
    omega

/-- § 115 Abs 2: die Waisenrente je Kind in Cent je Monat: 20 v. H. der Bemessungsgrundlage beim einfach verwaisten, 30 v. H. beim doppelt verwaisten Kind (abgerundet, Lesart).
    @key p115/abs2 -/
def waisenrente (bgl : Nat) (doppeltVerwaist : Bool) : Nat :=
  if doppeltVerwaist then bgl * 30 / 100 else bgl * 20 / 100

/-- Befund (ausgewiesen: entfaltet die Definition): Die Waisenrente beträgt für das einfach verwaiste Kind 20 v. H., für das doppelt verwaiste 30 v. H.; die doppelte Waise bekommt nie weniger. -/
theorem waisenrente_einfach_doppelt (bgl : Nat) :
    waisenrente bgl false = bgl * 20 / 100 ∧ waisenrente bgl true = bgl * 30 / 100 ∧ waisenrente bgl false ≤ waisenrente bgl true := by
  unfold waisenrente
  refine ⟨rfl, rfl, ?_⟩
  simp
  omega

/-- § 116: das Höchstausmaß in Cent: 80 v. H. der Bemessungsgrundlage `bgl`; bei Hinterbliebenen eines Versehrtenrentenbeziehers zusätzlich höchstens die Versehrtenrente samt Zusatzrente (`versehrtenrente`).
    @key p116/t1/satz1 @key p116/t1/satz2 -/
def hoechstausmass (bgl : Nat) (versehrtenrente : Option Nat) : Nat :=
  match versehrtenrente with
  | none => bgl * 80 / 100
  | some v => min (bgl * 80 / 100) v

/-- § 116 Satz 3: die einzelne Rente nach verhältnismäßiger Kürzung: Übersteigt die Summe `summe` aller Hinterbliebenenrenten das Höchstausmaß `hoechst`, wird jede Rente im Verhältnis `hoechst : summe` gekürzt (abgerundet, Lesart); sonst bleibt sie.
    @key p116/t1/satz3 -/
def gekuerzt (hoechst summe rente : Nat) : Nat :=
  if summe ≤ hoechst then rente else rente * hoechst / summe

/-- Befund: Die Kürzung erhöht keine Rente. -/
theorem kuerzung_nie_mehr (hoechst summe rente : Nat) : gekuerzt hoechst summe rente ≤ rente := by
  unfold gekuerzt
  split
  · exact Nat.le_refl _
  · rename_i h
    have : hoechst < summe := by omega
    calc rente * hoechst / summe ≤ rente * summe / summe := Nat.div_le_div_right (Nat.mul_le_mul_left _ (by omega))
      _ = rente := Nat.mul_div_cancel _ (by omega)

/-- Befund: Innerhalb des Höchstausmaßes bleibt jede Rente unverändert; übersteigt die Summe das Höchstausmaß, ist die Summe der gekürzten Renten (zwei Renten `a` und `b`) nie höher als das Höchstausmaß. -/
theorem kuerzung_innerhalb_hoechstausmass (hoechst a b : Nat) :
    (a + b ≤ hoechst → gekuerzt hoechst (a + b) a = a ∧ gekuerzt hoechst (a + b) b = b) ∧
    (hoechst < a + b → gekuerzt hoechst (a + b) a + gekuerzt hoechst (a + b) b ≤ hoechst) := by
  constructor
  · intro h
    simp [gekuerzt, h]
  · intro hlt'
    have h : ¬ (a + b ≤ hoechst) := by omega
    unfold gekuerzt
    simp only [h, ite_false]
    have hlt : 0 < a + b := by omega
    have h1 : (a + b) * (a * hoechst / (a + b)) ≤ a * hoechst := Nat.mul_div_le _ _
    have h2 : (a + b) * (b * hoechst / (a + b)) ≤ b * hoechst := Nat.mul_div_le _ _
    have h5 : (a + b) * hoechst = a * hoechst + b * hoechst := Nat.add_mul _ _ _
    generalize a * hoechst / (a + b) = x at *
    generalize b * hoechst / (a + b) = y at *
    have h3 : (a + b) * (x + y) ≤ (a + b) * hoechst := by
      rw [Nat.mul_add]
      omega
    exact Nat.le_of_mul_le_mul_left h3 hlt

/-- § 111 Abs 2: der Teilersatz der Bestattungskosten in Cent: in der Höhe der Bemessungsgrundlage.
    @key p111/abs2 -/
def teilersatzBestattung (bgl : Nat) : Nat := bgl

/-- § 111 Abs 3: Aufteilung: Der Träger der Bestattungskosten erhält höchstens seine tatsächlichen Kosten `kosten`, ein Überschuss geht an die bezugsberechtigten Angehörigen (oder bleibt der Anstalt).
    @key p111/abs3/satz1 -/
def anTraegerDerKosten (bgl kosten : Nat) : Nat := min (teilersatzBestattung bgl) kosten

/-- Der Überschuss nach Abs 3 Satz 2 und 3 in Cent. -/
def ueberschuss (bgl kosten : Nat) : Nat := teilersatzBestattung bgl - anTraegerDerKosten bgl kosten

/-- Befund: Träger und Überschuss zusammen ergeben genau den Teilersatz. -/
theorem bestattung_teilersatz (bgl kosten : Nat) :
    anTraegerDerKosten bgl kosten + ueberschuss bgl kosten = bgl := by
  unfold ueberschuss anTraegerDerKosten teilersatzBestattung
  omega

/-! ## Beispiele -/

/-- Beispiel (Rentenhöhen, Bemessungsgrundlage 3 000 Euro = 300 000 Cent): Witwenrente 60 000 (20 v. H.); mit 62 Jahren als Witwe 120 000 (40 v. H.); als Witwer mit 62 Jahren 60 000;
    Abfertigung 2 100 000 (21 000 Euro); Waisenrente einfach 60 000, doppelt 90 000. -/
theorem beispiel_hinterbliebene :
    witwenrente 300000 .witwe 50 false false = 60000 ∧ witwenrente 300000 .witwe 62 false false = 120000 ∧
    witwenrente 300000 .witwer 62 false false = 60000 ∧ witwenrente 300000 .witwer 50 true true = 120000 ∧
    abfertigung 300000 = 2100000 ∧ waisenrente 300000 false = 60000 ∧ waisenrente 300000 true = 90000 := by
  decide

/-- Beispiel (Kürzung, beide Ausgänge): Witwe (40 v. H. = 120 000) und zwei doppelt verwaiste Kinder (je 90 000) ergeben 300 000, über den 80 v. H. = 240 000: jede Rente wird auf 80 v. H. gekürzt (96 000 und 72 000 je Kind);
    bleibt die Summe unter dem Höchstausmaß, bleibt alles gleich. -/
theorem beispiel_kuerzung :
    hoechstausmass 300000 none = 240000 ∧
    gekuerzt 240000 300000 120000 = 96000 ∧ gekuerzt 240000 300000 90000 = 72000 ∧
    gekuerzt 240000 200000 120000 = 120000 ∧
    hoechstausmass 300000 (some 150000) = 150000 := by
  decide

/-- Beispiel (Bestattung, beide Ausgänge): Kosten 8 000 Euro bei Bemessungsgrundlage 3 000 Euro: Teilersatz 3 000 Euro an den Träger, kein Überschuss; Kosten 1 000 Euro: 1 000 Euro an den Träger, 2 000 Euro Überschuss. -/
theorem beispiel_bestattung :
    anTraegerDerKosten 300000 800000 = 300000 ∧ ueberschuss 300000 800000 = 0 ∧
    anTraegerDerKosten 300000 100000 = 100000 ∧ ueberschuss 300000 100000 = 200000 := by
  decide

/-! ## Anspruch bei Tod (§§ 111 Abs 1, 115 Abs 1) -/

/-- § 111 Abs 1: Teilersatz der Bestattungskosten, wenn der Tod durch einen Dienstunfall oder eine Berufskrankheit verursacht wurde (`some bgl` nach Abs 2); sonst `some 0`, `none` bei offenem Zusammenhang.
    @key p111/abs1 -/
def teilersatzBeiTod (todDurchVersicherungsfall : Grundlagen.Wertung.Wertung) (bgl : Nat) : Option Nat :=
  match todDurchVersicherungsfall with
  | .ja => some (teilersatzBestattung bgl)
  | .nein => some 0
  | .offen => none

/-- § 115 Abs 1: Waisenrente für die Kinder des § 105 Abs 2 Z 1 bis 4 (ohne Enkel), unter 18; ab 18 nach § 105 Abs 3 auf Antrag.
    @key p115/abs1 -/
def waisenAnspruch (todDurchVersicherungsfall : Grundlagen.Wertung.Wertung) (art : Versehrtenrente.KindArt) (h : Versehrtenrente.Hausgemeinschaft)
    (k : ASVG.Kindeseigenschaft.Kind) (antrag : Bool) (freiwilligendienst : Grundlagen.Wertung.Wertung) : Grundlagen.Wertung.Wertung :=
  if art = .enkel || !Versehrtenrente.giltAlsKind art h then .nein
  else Grundlagen.Wertung.Wertung.und todDurchVersicherungsfall (Versehrtenrente.kinderzuschussAlter k antrag freiwilligendienst)

/-- Befund: Enkel bekommen keine Waisenrente, Stiefkinder nur bei Hausgemeinschaft, Kinder unter 18 ohne Antrag. -/
theorem bkuvg_115_anspruch :
    waisenAnspruch .ja .kindOderWahlkind ⟨false, false, false, false, false⟩ (ASVG.Kindeseigenschaft.ohneGrund 17) false .nein = .ja ∧
    waisenAnspruch .ja .enkel ⟨true, false, false, true, true⟩ (ASVG.Kindeseigenschaft.ohneGrund 17) false .nein = .nein ∧
    waisenAnspruch .ja .stiefkind ⟨false, false, false, false, false⟩ (ASVG.Kindeseigenschaft.ohneGrund 17) false .nein = .nein ∧
    waisenAnspruch .ja .stiefkind ⟨true, false, false, false, false⟩ (ASVG.Kindeseigenschaft.ohneGrund 17) false .nein = .ja ∧
    waisenAnspruch .nein .kindOderWahlkind ⟨false, false, false, false, false⟩ (ASVG.Kindeseigenschaft.ohneGrund 17) false .nein = .nein ∧
    waisenAnspruch .offen .kindOderWahlkind ⟨false, false, false, false, false⟩ (ASVG.Kindeseigenschaft.ohneGrund 17) false .nein = .offen ∧
    waisenAnspruch .ja .kindOderWahlkind ⟨false, false, false, false, false⟩ (ASVG.Kindeseigenschaft.lernend 20) false .nein = .nein ∧
    waisenAnspruch .ja .kindOderWahlkind ⟨false, false, false, false, false⟩ (ASVG.Kindeseigenschaft.lernend 20) true .nein = .ja ∧
    teilersatzBeiTod .ja 300000 = some 300000 ∧ teilersatzBeiTod .nein 300000 = some 0 ∧ teilersatzBeiTod .offen 300000 = none := by decide

/-! ## Bestattung: Wer den Überschuss bekommt (§ 111 Abs 3 und 4) -/

/-- Personen des § 111 Abs 4 in der angeführten Reihenfolge. -/
inductive Angehoeriger where
  | partner
  | leiblichesKind
  | wahlkind
  | stiefkind
  | vater
  | mutter
  | geschwister
  deriving DecidableEq, Repr

/-- § 111 Abs 3 Satz 2 und Abs 4: der erste der Reihenfolge, der mit der verstorbenen Person in häuslicher Gemeinschaft lebte (`haushalt`).
    @key p111/abs3/satz2 -/
def ersterImHaushalt (haushalt : List Angehoeriger) : Option Angehoeriger :=
  [.partner, .leiblichesKind, .wahlkind, .stiefkind, .vater, .mutter, .geschwister].find? (fun a => a ∈ haushalt)

/-- Wer den Teilersatz oder den Überschuss bekommt. -/
inductive Empfaenger where
  | zahler
  | angehoeriger (a : Angehoeriger)
  | anstalt
  deriving DecidableEq, Repr

/-- § 111 Abs 3: Empfänger des Überschusses: der erste Berechtigte in häuslicher Gemeinschaft, sonst die Anstalt.
    @key p111/abs3/satz3 -/
def empfaengerUeberschuss (haushalt : List Angehoeriger) : Empfaenger :=
  match ersterImHaushalt haushalt with
  | some a => .angehoeriger a
  | none => .anstalt

/-- § 111 Abs 4: Haben andere als die Angehörigen die Kosten auf Grund Gesetz, Satzung oder Vertrag getragen, gebührt der Teilersatz zur Gänze den Angehörigen in häuslicher Gemeinschaft, sonst an den Zahler (Abs 3 Satz 1).
    @key p111/abs4 -/
def empfaengerBeiFremderPflicht (zahlerAusPflicht : Bool) (haushalt : List Angehoeriger) : Empfaenger :=
  if zahlerAusPflicht then (match ersterImHaushalt haushalt with | some a => .angehoeriger a | none => .zahler) else .zahler

/-- Befund: Der Überschuss geht in der Reihenfolge des Abs 4 an den Haushalt, sonst an die Anstalt; Vater vor Mutter. -/
theorem bkuvg_111_rang :
    empfaengerUeberschuss [.mutter, .vater] = .angehoeriger .vater ∧ empfaengerUeberschuss [.geschwister, .stiefkind] = .angehoeriger .stiefkind ∧
    empfaengerUeberschuss [.geschwister, .mutter] = .angehoeriger .mutter ∧ empfaengerUeberschuss [.stiefkind, .wahlkind] = .angehoeriger .wahlkind ∧
    empfaengerUeberschuss [.wahlkind, .leiblichesKind] = .angehoeriger .leiblichesKind ∧ empfaengerUeberschuss [.leiblichesKind, .partner] = .angehoeriger .partner ∧
    empfaengerUeberschuss [] = .anstalt ∧ empfaengerUeberschuss [.geschwister] = .angehoeriger .geschwister ∧ empfaengerBeiFremderPflicht true [.mutter] = .angehoeriger .mutter ∧
    empfaengerBeiFremderPflicht true [] = .zahler ∧ empfaengerBeiFremderPflicht false [.mutter] = .zahler := by decide

/-! ## Wiederaufleben und Anrechnung (§ 112 Abs 4, 6 und 7) -/

/-- Wie die neue Ehe endete. -/
inductive Aufloesung where
  | tod
  /-- Scheidung oder Aufhebung; `verschuldet`: allein oder überwiegend verschuldet. -/
  | scheidung (verschuldet : Grundlagen.Wertung.Wertung)
  /-- Nichtigerklärung; `schuldlos`: die Person ist als schuldlos anzusehen. -/
  | nichtig (schuldlos : Grundlagen.Wertung.Wertung)
  deriving DecidableEq, Repr

/-- § 112 Abs 4: Lebt die Rente wieder auf? Bei Nichtigerklärung ohne Schuldlosigkeit ist der Wortlaut mehrdeutig (Z 1 ‚nicht … geschieden oder aufgehoben‘ träfe zu, Z 2 nicht): `offen`.
    @key p112/abs4/satz1 @key p112/abs4/z1 @key p112/abs4/z2 -/
def lebtWiederAuf : Aufloesung → Grundlagen.Wertung.Wertung
  | .tod => .ja
  | .scheidung s => Grundlagen.Wertung.Wertung.nicht s
  | .nichtig s => if s = .ja then .ja else .offen

/-- § 112 Abs 6 Satz 1 und 2: Anzurechnender Betrag je Monat (Cent): ein Vierzehntel der jährlichen Unterhaltsleistungen samt den Einkünften, soweit sie den wiederaufgelebten Versorgungsbezug übersteigen (abgerundet).
    @key p112/abs6/satz1 @key p112/abs6/satz2 -/
def anrechnung (unterhaltJahr einkuenfteMonat versorgungsbezug : Nat) : Nat :=
  ASVG.HinterbliebeneUnfall214.anrechnung unterhaltJahr einkuenfteMonat versorgungsbezug

/-- § 112 Abs 6 Satz 4 und 5: Bei Kapitalabfindung ein Vierzehntel des Jahresertrags von 4 vH; ist das Kapital ohne vorsätzliches Verschulden untergegangen, entfällt die Anrechnung.
    @key p112/abs6/satz4 @key p112/abs6/satz5 -/
def anrechnungKapital (kapital : Nat) (ohneVorsatzUntergegangen : Bool) : Nat :=
  ASVG.HinterbliebeneUnfall214.anrechnungKapital kapital ohneVorsatzUntergegangen

/-- § 112 Abs 7: Ab wann wird angerechnet? Schon beim Wiederaufleben bezogen: ab dann; sonst ab dem folgenden Monatsbeginn.
    @key p112/abs7 -/
def anrechnungAb (aufleben grundEintritt : Datum) (bezogenBeiAufleben : Bool) : Datum :=
  ASVG.HinterbliebeneUnfall214.anrechnungAb aufleben grundEintritt bezogenBeiAufleben

/-- Befund: Die Rente lebt nach Tod oder schuldloser Auflösung auf; Unterhalt und Einkünfte über dem Versorgungsbezug werden angerechnet. -/
theorem bkuvg_112_wiederaufleben :
    lebtWiederAuf .tod = .ja ∧ lebtWiederAuf (.scheidung .nein) = .ja ∧ lebtWiederAuf (.scheidung .ja) = .nein ∧
    lebtWiederAuf (.scheidung .offen) = .offen ∧ lebtWiederAuf (.nichtig .ja) = .ja ∧ lebtWiederAuf (.nichtig .nein) = .offen ∧
    anrechnung 1680000 0 50000 = 70000 ∧ anrechnung 1680000 10000 200000 = 0 ∧ anrechnungKapital 35000000 false = 100000 ∧
    anrechnungKapital 35000000 true = 0 ∧ anrechnungAb ⟨2027, 3, 5⟩ ⟨2027, 5, 10⟩ false = ⟨2027, 6, 1⟩ ∧
    anrechnungAb ⟨2027, 3, 5⟩ ⟨2027, 5, 10⟩ true = ⟨2027, 3, 5⟩ := by decide

end AustrianLawLean.BKUVG.Hinterbliebenenrente
