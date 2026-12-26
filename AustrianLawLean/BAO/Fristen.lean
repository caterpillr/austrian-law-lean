import AustrianLawLean.AVG.Fristen
import AustrianLawLean.ZustG.Zustellung

/-!
# Fristen im Abgabenverfahren (§§ 108, 109, 110 BAO)

Fassung: RIS, geltende Fassung am 5. Dezember 2026, CC BY 4.0. BAO § 108 (`NOR12043881`), § 109
(`NOR12043882`), § 110 (`NOR12043883`).

Zitate:
* **§ 108 Abs 1 BAO:** „Bei der Berechnung der Fristen, die nach Tagen bestimmt sind, wird der für den
  Beginn der Frist maßgebende Tag nicht mitgerechnet.“
* **§ 108 Abs 2 BAO:** „Nach Wochen, Monaten oder Jahren bestimmte Fristen enden mit dem Ablauf
  desjenigen Tages der letzten Woche oder des letzten Monates, der durch seine Benennung oder Zahl dem
  für den Beginn der Frist maßgebenden Tag entspricht. Fehlt dieser Tag in dem letzten Monat, so endet
  die Frist mit Ablauf des letzten Tages dieses Monates.“
* **§ 108 Abs 3 BAO:** „Beginn und Lauf einer Frist werden durch Samstage, Sonntage oder Feiertage nicht
  behindert. Fällt das Ende einer Frist auf einen Samstag, Sonntag, gesetzlichen Feiertag, Karfreitag
  oder 24. Dezember, so ist der nächste Tag, der nicht einer der vorgenannten Tage ist, als letzter Tag
  der Frist anzusehen.“
* **§ 108 Abs 4 BAO:** „Die Tage des Postenlaufes werden in die Frist nicht eingerechnet.“
* **§ 109 BAO:** „Wird der Lauf einer Frist durch eine behördliche Erledigung ausgelöst, so ist für den
  Beginn der Frist der Tag maßgebend, an dem die Erledigung bekanntgegeben worden ist (§ 97 Abs. 1).“
* **§ 110 Abs 1 BAO:** „Gesetzlich festgesetzte Fristen können, wenn nicht ausdrücklich anderes
  bestimmt ist, nicht geändert werden.“
* **§ 110 Abs 2 BAO:** „Von der Abgabenbehörde festgesetzte Fristen können verlängert werden.“ (Satz 2,
  Bedingungen wie eine Sicherheitsleistung, und Abs 3, kein abgesondertes Rechtsmittel gegen die
  Ablehnung, sind nicht modelliert.)

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfrage: `ris.py judikatur "BAO §108 Abs4" --gericht Vwgh` (48 Treffer, die ersten zehn gelesen).
* **VwGH Ra 2016/13/0039** (ECLI:AT:VWGH:2017:RA2016130039.L01): »Da gemäß § 108 Abs. 4 BAO die Tage des
  Postenlaufes nicht in die Beschwerdefrist eingerechnet werden, genügt es zwar, dass der
  Beschwerdeschriftsatz innerhalb der Frist der Post zur Beförderung an die Einbringungsstelle
  übergeben wird. Die Nichteinrechnung setzt jedoch voraus, dass das Schriftstück bei der
  Abgabenbehörde tatsächlich einlangt« (`Einbringung.einlangen`).
* **VwGH Ro 2024/16/0009** (ECLI:AT:VWGH:2025:RO2024160009.J10): »§ 108 Abs. 4 BAO gilt nicht, wenn oder
  soweit auf das Einlangen eines Anbringens bei der Abgabenbehörde abgestellt wird.« Das Modell hat
  dafür den Schalter `einlangenMassgeblich`. Dazu J08 desselben Beschlusses: „§ 108 Abs. 4 BAO regelt die
  Einrechnung der Tage des Postlaufs in Fristen, legt jedoch nicht das fristauslösende Ereignis fest.“
* **VwGH Ra 2023/13/0166** (ECLI:AT:VWGH:2024:RA2023130166.L01) zum Botendienst statt Zustelldienst: dort
  zur Revision (und zu § 33 Abs 3 AVG); eine Übertragung auf § 108 Abs 4 BAO wäre Analogie und ist nicht
  modelliert.

## Befunde

* **Die BAO rechnet Fristen wie das AVG (`bao_wie_avg`):** Tage, Wochen und Monate enden nach § 108 BAO
  genau wie nach den §§ 32 und 33 AVG (Fristbeginn, Monatsende, Verschieben auf den nächsten freien Tag).
  Das Modell nutzt deshalb dieselbe Rechnung (`AVG.Fristen`); der Satz hält fest, dass sie gleich ist.
* **Der Postenlauf ist in der BAO ohne Einschränkung auf verfahrensrechtliche Fristen geregelt:** § 108
  Abs 4 BAO kennt anders als § 33 Abs 3 AVG (Rechtsprechung dort: nur verfahrensrechtliche Fristen) keine
  Zustelldienst-Klausel im Wortlaut. Das Modell verlangt nur, dass das Schriftstück tatsächlich einlangt
  (`ohne_einlangen_nie_rechtzeitig`) und dass die Nichteinrechnung nie nachteilig ist
  (`postenlauf_nie_nachteilig`).
* **Das Verschieben ist monoton (`verschiebe_mono`):** Ein späterer rechnerischer Endtag führt nie zu
  einem früheren Fristende; damit bleibt jede Verlängerung der Rechnung eine Verlängerung der Frist.
* **Der Fristbeginn braucht eine Bekanntgabe (`ohne_bekanntgabe_kein_fristbeginn`):** Wird die Erledigung
  nicht zugestellt, läuft keine Frist (`fristbeginnErledigung`); bei Hinterlegung mit Abwesenheit
  beginnt sie erst mit dem späteren Tag (`hinterlegung_mit_abwesenheit_beispiel`).
* **Gesetzliche Fristen sind starr, behördliche beweglich (`gesetzlich_nur_mit_ausdruecklicher_regel`,
  `behoerdlich_stets_verlaengerbar`).**

**Annahmen:** Zeiten sind ganze Tage (Tag 0 ist der 1. Jänner 2000); Fristen laufen bis zum Ablauf des
Endtags. Welche Tage Feiertage sind, liefert der Aufrufer (`AVG.Fristen.Kalender`). Der Beginn einer
Monatsfrist wird aus der Tageszahl zurückgerechnet (`Grundlagen.Datum.ofTag`).

## Nicht modelliert

* Stunden und Uhrzeiten, Bedingungen der Fristverlängerung (§ 110 Abs 2 Satz 2), Wiedereinsetzung in den
  vorigen Stand, die Bekanntgabe selbst (§ 97, hier nur über `ZustG.Zustellung`), Zustellmängel und
  Heilung, mündliche Verkündung, Postenlauf bei einer Übergabe an einen Boten.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 108, 109, 110 BAO, VwGH Ra 2016/13/0039, Ro 2024/16/0009 | `bao_wie_avg`, `verschiebe_mono`, `postenlauf_nie_nachteilig`, `ohne_einlangen_nie_rechtzeitig`, `gesetzlich_nur_mit_ausdruecklicher_regel`

namespace AustrianLawLean.BAO.Fristen

open AustrianLawLean.AVG.Fristen
open AustrianLawLean.ZustG.Zustellung (Zustellung)

/-! ## Rückrechnung von der Tageszahl zum Datum

Die Umkehrung von `Datum.toTag` ist `Grundlagen.Datum.ofTag` (Weiterleitung `AVG.Fristen.Datum.ofTag`); sie ist
für jedes gültige Datum ab 2000 bewiesen (`Grundlagen.Datum.ofTag_toTag`, `Grundlagen.Datum.toTag_ofTag`). -/

set_option maxRecDepth 100000 in
/-- Die Umkehrung stimmt an den Beispieltagen (Jahreswechsel, Schalttag). -/
example :
    (Datum.ofTag (tagNr 2026 12 4)).toTag = tagNr 2026 12 4 ∧
    Datum.ofTag (tagNr 2026 12 4) = ⟨2026, 12, 4⟩ ∧
    Datum.ofTag (tagNr 2027 1 1) = ⟨2027, 1, 1⟩ ∧
    Datum.ofTag (tagNr 2028 2 29) = ⟨2028, 2, 29⟩ ∧
    Datum.ofTag (tagNr 2000 1 1) = ⟨2000, 1, 1⟩ := by
  decide

/-! ## Fristende (§ 108 Abs 1 bis 3) -/

/-- Die Art einer Frist nach § 108 Abs 1 und 2 BAO: nach Tagen, Wochen, Monaten oder Jahren bestimmt. -/
inductive Frist where
  /-- Nach Tagen bestimmte Frist (Abs 1). -/
  | tage (n : Nat)
  /-- Nach Wochen bestimmte Frist (Abs 2). -/
  | wochen (n : Nat)
  /-- Nach Monaten bestimmte Frist (Abs 2, mit Klemmung am Monatsende). -/
  | monate (n : Nat)
  /-- Nach Jahren bestimmte Frist (Abs 2). -/
  | jahre (n : Nat)
  deriving DecidableEq, Repr

/-- § 108 Abs 1 und 2 BAO: das rechnerische Fristende, wenn die Frist am Tag `beginn` (dem für den Beginn
    maßgebenden Tag, das ist nach § 109 der Tag der Bekanntgabe) beginnt. Bei Tagen wird der Beginntag
    nicht mitgerechnet; Wochen, Monate und Jahre enden an dem Tag, der dem Beginntag entspricht. -/
def rohEnde (f : Frist) (beginn : Datum) : Tag :=
  match f with
  | .tage n => beginn.toTag + n
  | .wochen n => beginn.toTag + 7 * n
  | .monate n => (plusMonate beginn n).toTag
  | .jahre n => (plusJahre beginn n).toTag

/-- § 108 Abs 3 BAO: Fällt das rechnerische Ende auf einen Samstag, Sonntag, gesetzlichen Feiertag,
    Karfreitag oder 24. Dezember, ist der nächste andere Tag der letzte Tag der Frist. -/
def fristEnde (k : Kalender) (f : Frist) (beginn : Datum) : Tag :=
  verschiebe k maxVerschiebung (rohEnde f beginn)

/-- Befund: Die Rechnung des § 108 BAO ist die der §§ 32 und 33 AVG: Tage, Wochen und Monate enden
    gleich (das Modell benutzt in beiden Fällen dieselben Bausteine). -/
theorem bao_wie_avg (k : Kalender) (d : Datum) (n : Nat) :
    fristEnde k (.tage n) d = AVG.Fristen.fristEndeTage k d.toTag n ∧
    fristEnde k (.wochen n) d = AVG.Fristen.fristEndeWochen k d.toTag n ∧
    fristEnde k (.monate n) d = AVG.Fristen.fristEndeMonate k d n := by
  exact ⟨rfl, rfl, rfl⟩

/-- Hilfssatz: Ist `b` kein freier Tag und `a ≤ b`, so geht das Verschieben von `a` nie über `b` hinaus. -/
theorem verschiebe_le_werktag (k : Kalender) (b : Nat) (hb : frei k b = false) :
    ∀ (n a : Nat), a ≤ b → verschiebe k n a ≤ b := by
  intro n
  induction n with
  | zero => intro a ha; simpa [verschiebe] using ha
  | succ n ih =>
    intro a ha
    by_cases h : frei k a = true
    · have hne : a ≠ b := by
        intro hab; subst hab; rw [hb] at h; exact absurd h (by simp)
      have := ih (a + 1) (by omega)
      simpa [verschiebe, h] using this
    · simpa [verschiebe, h] using ha

/-- Befund: Das Verschieben ist monoton: ein späterer rechnerischer Endtag führt nie zu einem früheren
    Fristende. -/
theorem verschiebe_mono (k : Kalender) :
    ∀ (n a b : Nat), a ≤ b → verschiebe k n a ≤ verschiebe k n b := by
  intro n
  induction n with
  | zero => intro a b h; simpa [verschiebe] using h
  | succ n ih =>
    intro a b hab
    by_cases ha : frei k a = true
    · by_cases hb : frei k b = true
      · have := ih (a + 1) (b + 1) (by omega)
        simpa [verschiebe, ha, hb] using this
      · have hbf : frei k b = false := by simpa using hb
        have hne : a ≠ b := by
          intro h; subst h; exact hb ha
        have := verschiebe_le_werktag k b hbf n (a + 1) (by omega)
        simpa [verschiebe, ha, hb] using this
    · by_cases hb : frei k b = true
      · have := verschiebe_nie_frueher k n (b + 1)
        have e1 : verschiebe k (n + 1) a = a := by simp [verschiebe, ha]
        have e2 : verschiebe k (n + 1) b = verschiebe k n (b + 1) := by simp [verschiebe, hb]
        rw [e1, e2]
        exact Nat.le_trans hab (Nat.le_trans (Nat.le_succ b) this)
      · simpa [verschiebe, ha, hb] using hab

/-- Das Fristende liegt nie vor dem rechnerischen Ende. -/
theorem fristEnde_ge_rohEnde (k : Kalender) (f : Frist) (d : Datum) :
    rohEnde f d ≤ fristEnde k f d :=
  verschiebe_nie_frueher k maxVerschiebung _

/-- Beispiele (Kalender 2026/27): Beginn Freitag 4. Dezember 2026. Ein Monat: Montag 4. Jänner 2027
    (kein Feiertag, kein Wochenende). Vier Wochen: Freitag 1. Jänner 2027 (Neujahr), also Montag
    4. Jänner. Beginn Donnerstag 3. Dezember: ein Monat gäbe Sonntag 3. Jänner, also Montag 4. Jänner;
    vier Wochen gäbe Donnerstag 31. Dezember 2026 (kein freier Tag). -/
theorem fristende_beispiele :
    fristEnde kalender2026 (.monate 1) ⟨2026, 12, 4⟩ = tagNr 2027 1 4 ∧
    fristEnde kalender2026 (.wochen 4) ⟨2026, 12, 4⟩ = tagNr 2027 1 4 ∧
    fristEnde kalender2026 (.monate 1) ⟨2026, 12, 3⟩ = tagNr 2027 1 4 ∧
    fristEnde kalender2026 (.wochen 4) ⟨2026, 12, 3⟩ = tagNr 2026 12 31 ∧
    fristEnde kalender2026 (.tage 14) ⟨2026, 12, 4⟩ = tagNr 2026 12 18 ∧
    fristEnde kalender2026 (.monate 1) ⟨2026, 11, 25⟩ = tagNr 2026 12 28 := by
  decide

/-! ## Postenlauf (§ 108 Abs 4) -/

/-- Eine Einbringung bei der Behörde. -/
structure Einbringung where
  /-- Tag der Übergabe an die Post (Beginn des Postenlaufs). -/
  uebergabe : Tag
  /-- Tag des Einlangens bei der Behörde; `none`: das Schriftstück ist nie eingelangt. -/
  einlangen : Option Tag
  deriving Repr

/-- Ergebnis der Prüfung, ob eine Einbringung innerhalb der Frist erfolgt ist. -/
inductive Rechtzeitig where
  /-- Innerhalb der Frist. -/
  | rechtzeitig
  /-- Nach dem Fristende. -/
  | verspaetet
  /-- Nie eingelangt: nach Ra 2016/13/0039 setzt die Nichteinrechnung des Postenlaufs das Einlangen
      voraus; es liegt keine Einbringung vor. -/
  | nichtEingelangt
  deriving DecidableEq, Repr

/-- § 108 Abs 4 BAO. Ist das Einlangen maßgeblich (VwGH Ro 2024/16/0009), zählt der Tag des Einlangens;
    sonst werden die Tage des Postenlaufes nicht eingerechnet, es zählt also die Übergabe an die Post,
    vorausgesetzt, das Schriftstück langt tatsächlich ein. -/
def rechtzeitig (ende : Tag) (e : Einbringung) (einlangenMassgeblich : Bool) : Rechtzeitig :=
  match e.einlangen with
  | none => .nichtEingelangt
  | some t =>
    if einlangenMassgeblich then (if t ≤ ende then .rechtzeitig else .verspaetet)
    else (if e.uebergabe ≤ ende then .rechtzeitig else .verspaetet)

/-- Befund: Der Postenlauf ist nie nachteilig: Was binnen der Frist eingelangt ist, wurde auch binnen der
    Frist der Post übergeben (die Übergabe liegt nie nach dem Einlangen). -/
theorem postenlauf_nie_nachteilig (ende : Tag) (e : Einbringung) (t : Tag) (he : e.einlangen = some t)
    (h : e.uebergabe ≤ t) (hr : rechtzeitig ende e true = .rechtzeitig) :
    rechtzeitig ende e false = .rechtzeitig := by
  simp only [rechtzeitig, he] at hr ⊢
  by_cases h1 : t ≤ ende
  · have : e.uebergabe ≤ ende := Nat.le_trans h h1
    simp [this]
  · simp [h1] at hr

/-- Befund (Ra 2016/13/0039): Was nie eingelangt ist, ist nie rechtzeitig. -/
theorem ohne_einlangen_nie_rechtzeitig (ende u : Tag) (b : Bool) :
    rechtzeitig ende { uebergabe := u, einlangen := none } b = .nichtEingelangt := by
  simp [rechtzeitig]

/-- Nicht-Leerheit, alle drei Ausgänge und beide Schalterstellungen. Fristende Montag 4. Jänner 2027:
    Zur Post gegeben am 4. Jänner, eingelangt am 6. Jänner: bei Postenlauf rechtzeitig, bei Maßgeblichkeit
    des Einlangens verspätet; nie eingelangt: `nichtEingelangt`. -/
theorem postenlauf_beispiele :
    let ende := tagNr 2027 1 4
    let e : Einbringung := { uebergabe := tagNr 2027 1 4, einlangen := some (tagNr 2027 1 6) }
    rechtzeitig ende e false = .rechtzeitig ∧
    rechtzeitig ende e true = .verspaetet ∧
    rechtzeitig ende { uebergabe := tagNr 2027 1 4, einlangen := none } false = .nichtEingelangt ∧
    rechtzeitig ende { uebergabe := tagNr 2027 1 5, einlangen := some (tagNr 2027 1 7) } false
      = .verspaetet := by
  decide

/-! ## Fristbeginn bei Erledigungen (§ 109) -/

/-- § 109 BAO: Beginn der Frist ist der Tag der Bekanntgabe; ohne Bekanntgabe (nicht zugestellt) läuft
    keine Frist (`none`). Die Bekanntgabe schriftlicher Erledigungen erfolgt durch Zustellung (§ 97
    Abs 1 lit a, nicht zitiert; mündliche Verkündung ist nicht modelliert). Auch `nochNichtZugestellt`
    (Abwesenheit dauert an, § 17 Abs 3 Satz 4 ZustG) heißt hier: die Frist läuft (noch) nicht.
    @key 10003940/p109/t1 -/
def fristbeginnErledigung : Zustellung → Option Tag
  | .zugestellt t => some t
  | .nichtZugestellt => none
  | .nochNichtZugestellt => none

/-- Befund: Ohne Bekanntgabe kein Fristbeginn. -/
theorem ohne_bekanntgabe_kein_fristbeginn : fristbeginnErledigung .nichtZugestellt = none := rfl

/-- Befund: Solange die Zustellung noch nicht bewirkt ist (Abwesenheit dauert an), beginnt keine Frist. -/
theorem noch_nicht_zugestellt_kein_fristbeginn : fristbeginnErledigung .nochNichtZugestellt = none := rfl

/-- Befund: Mit der Zustellung am Tag `t` beginnt die Frist an diesem Tag. -/
theorem zustellung_ist_fristbeginn (t : Tag) : fristbeginnErledigung (.zugestellt t) = some t := rfl

/-- Anwendung mit `ZustG`: Der Bescheid wird am Freitag 4. Dezember 2026 hinterlegt, die Empfängerin ist
    bis Samstag 12. Dezember abwesend; die Zustellung wird am Montag 14. Dezember wirksam
    (`ZustG.Zustellung.zustellungHinterlegung`), erst von da an läuft die Frist (ein Monat endet
    am 14. Jänner 2027). Ohne Abwesenheit gilt der 4. Dezember als Zustelltag (Frist bis 4. Jänner). -/
theorem hinterlegung_mit_abwesenheit_beispiel :
    let h : ZustG.Zustellung.Hinterlegung :=
      { beginn := tagNr 2026 12 4, rueckkehr := .zurueckAm (tagNr 2026 12 12) }
    let h0 : ZustG.Zustellung.Hinterlegung := { beginn := tagNr 2026 12 4, rueckkehr := .keine }
    (fristbeginnErledigung (ZustG.Zustellung.zustellungHinterlegung kalender2026 h)).map
        (fun t => fristEnde kalender2026 (.monate 1) (Datum.ofTag t)) = some (tagNr 2027 1 14) ∧
    (fristbeginnErledigung (ZustG.Zustellung.zustellungHinterlegung kalender2026 h0)).map
        (fun t => fristEnde kalender2026 (.monate 1) (Datum.ofTag t)) = some (tagNr 2027 1 4) := by
  decide

/-! ## Gesetzliche und behördliche Fristen (§ 110) -/

/-- Wer die Frist festgesetzt hat. -/
inductive Herkunft where
  /-- Im Gesetz festgesetzt (§ 110 Abs 1). -/
  | gesetzlich
  /-- Von der Abgabenbehörde festgesetzt (§ 110 Abs 2). -/
  | behoerdlich
  deriving DecidableEq, Repr

/-- § 110 Abs 1 und 2 BAO: Kann die Frist verlängert (geändert) werden? Gesetzliche Fristen nur, wenn die
    Abgabenvorschrift ausdrücklich anderes bestimmt (`ausdruecklichAnderes`, etwa § 245 Abs 3 BAO für die
    Beschwerdefrist); behördliche Fristen können verlängert werden (ob die Behörde es tut, ist ihr
    überlassen und nicht modelliert).
    @key 10003940/p110/abs1
    @key 10003940/p110/abs2/satz1
    @nicht-modelliert 10003940/p110/abs2/satz2: Bedingungen der Verlängerung (Sicherheitsleistung) nach Maßgabe der Abgabenvorschriften -/
def verlaengerbar : Herkunft → Bool → Bool
  | .gesetzlich, ausdruecklichAnderes => ausdruecklichAnderes
  | .behoerdlich, _ => true

/-- Befund: Eine gesetzliche Frist ist nur bei ausdrücklicher Regel verlängerbar. -/
theorem gesetzlich_nur_mit_ausdruecklicher_regel (b : Bool) :
    verlaengerbar .gesetzlich b = true ↔ b = true := by
  simp [verlaengerbar]

/-- Befund: Eine behördlich festgesetzte Frist ist stets verlängerbar. -/
theorem behoerdlich_stets_verlaengerbar (b : Bool) : verlaengerbar .behoerdlich b = true := rfl

/-- Beispiele für alle Ausgänge. -/
example :
    verlaengerbar .gesetzlich false = false ∧ verlaengerbar .gesetzlich true = true ∧
    verlaengerbar .behoerdlich false = true := by
  decide

/-- Die Entscheidung über einen Antrag auf Fristverlängerung. -/
inductive Verlaengerungsentscheidung where
  | ablehnung
  | bewilligung
  deriving DecidableEq, Repr

/-- § 110 Abs 3 BAO: Gegen die Ablehnung ist kein abgesondertes Rechtsmittel zulässig (`some false`). Zur Bewilligung sagt Abs 3
    nichts (`none`).
    @key 10003940/p110/abs3 -/
def abgesondertesRechtsmittel110 : Verlaengerungsentscheidung → Option Bool
  | .ablehnung => some false
  | .bewilligung => none

example : abgesondertesRechtsmittel110 .ablehnung = some false ∧ abgesondertesRechtsmittel110 .bewilligung = none := by decide

end AustrianLawLean.BAO.Fristen
